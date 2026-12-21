#!/usr/bin/env python3
"""Tracing disassembler for Super Mario Bros. Deluxe (GBC).

Usage: disasm.py baserom.gbc OUTDIR [trace.cdl[.gz] ...] [--gfx gfx.map[.gz]]

Generates RGBDS sources that reassemble into a byte-identical ROM.

How it works
------------
* Code is found by recursive traversal starting at the RST/interrupt vectors
  and the entry point, following jp/jr/call/ret.
* The game's RST helpers are understood:
    rst $00  JumpTable      inline `dw` table indexed by A (no return)
    rst $08  FarJumpTable   inline `dw addr / db bank` table indexed by A
    rst $10  FarCall        inline `dw addr / db bank`, returns after it
    rst $18  FarRet         returns from a FarCall (no fallthrough)
* The currently mapped ROMX bank is tracked through `ld a, N` followed by
  `call Bankswitch` (rom0 $10de) or `ld [$2000-$3fff], a`, so calls from
  ROM0 into $4000-$7fff resolve to the right bank when possible.
* Everything that is not reached as code is emitted as data (`db`/`ds`).

Nothing about the output's correctness depends on the tracing being right:
every byte is re-emitted exactly, so a mis-traced region still rebuilds.
"""
import os
import sys
from collections import defaultdict, deque

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from sm83 import OPS, CB, ILLEGAL  # noqa: E402
import hwregs  # noqa: E402

BANK_SIZE = 0x4000
BANKSWITCH = 0x10de          # ld a, N / call Bankswitch
HEADER = range(0x104, 0x150)
# Tables of far pointers (dw address, db bank) to code, kept in data where the
# code reaches them with a computed jump.  (bank, address, entries)
FAR_CODE_TABLES = [
    (0x06, 0x6336, 100),    # object init routine per object type 1-100
    (0x06, 0x6462, 100),    # object update routine per object type 1-100
]

# `ld rr, n16` instructions whose operand is a number (a negative step), not
# an address, although it looks like one: (bank, address of the instruction)
NUMBER_OPERANDS = {
    (0x14, 0x58e4), (0x14, 0x58f0), (0x14, 0x58fc),   # calendar steps -1, -10, -100
    (0x08, 0x48e0), (0x14, 0x5e32), (0x1d, 0x4a36),   # -1
}

# Jump tables whose end the tracer can't see (data follows at once):
# (bank, address of the first entry) -> number of entries
JUMP_TABLE_LENGTHS = {
    (0x14, 0x4003): 26,     # Toy Box sub-states; palettes follow
}

# Code nothing reaches (unused routines) that would otherwise be read as data
CODE_ENTRIES = [
    (0x15, 0x5f14),         # PrinterTrySendEmptyData
    (0x15, 0x5d92),         # unreachable tail after scf/ret in PrinterCheckPacketDone
    (0x15, 0x60b1),         # unreachable ret after jp PrinterSetupPacket
    (0x15, 0x6315),         # unreachable serial reset after ret
    (0x09, 0x4639),         # unreferenced joypad B check after DebugEraseSaveData
    (0x11, 0x57b9),         # unreferenced Challenge menu setup
    (0x0b, 0x5ec9),         # unreachable tail after a ret in the Boo race dialogue
    (0x04, 0x69d5),         # unreachable tail after CongratulationsScreen's ret
    (0x02, 0x489f),         # unreached far-call stub
    (0x02, 0x5cc0),         # dead jr after an unconditional jr
    (0x03, 0x5d37),         # dead code after ld a, $09 / jr (copy at 03:64ca)
    (0x03, 0x64ca),
    (0x06, 0x5043),         # unreferenced link init and debug hex display code
    (0x06, 0x507c),
    (0x06, 0x5083),
    (0x06, 0x5455),         # unreferenced: sets bit 0 of wD8B0
    (0x08, 0x507d),         # extra ret after a ret
    (0x08, 0x5e47),         # unreferenced scf / ccf / ret
    (0x00, 0x1049),         # rumble motor update, cut off by the ret at UpdateRumble
    (0x00, 0x10b3),         # rumble start, cut off by the ret at StartRumble
    (0x00, 0x15b7),         # unreferenced: copies a 10-column block of a screen tilemap
    (0x00, 0x2166),         # dead code after an unconditional jr
    (0x00, 0x23fa),
    (0x00, 0x2b83),
    (0x00, 0x3a1f),         # stray ret after LoadTilesetBothBanks
    (0x04, 0x4a43),         # unused music request fragments
    (0x04, 0x4a5b),
    (0x04, 0x4f4f),         # unreferenced pause-menu strip routine
    (0x1f, 0x4003),         # sound bank vector: stop
    (0x1f, 0x41a4),         # unreferenced skip-zero register writers (wave, noise)
    (0x1f, 0x41ad),
    (0x1f, 0x440e),         # unreferenced priority entry points
    (0x1f, 0x4772),
    (0x1f, 0x47b3),         # unreferenced noise frequency writer
    (0x1f, 0x6259),         # unreachable ret
    (0x1f, 0x687a),         # unreferenced SFX work decrement helpers, one per byte
    (0x1f, 0x6880),
    (0x1f, 0x6886),
    (0x1f, 0x688c),
    (0x1f, 0x689d),         # second entry of LoadSFXSlideFreq
    (0x1f, 0x68b0),         # unreferenced frequency-slide helpers
    (0x1f, 0x68c1),
    (0x1f, 0x68cb),
    (0x1f, 0x68f1),
    (0x1d, 0x4009),         # MusicInitUnused (vector at 1d:4000)
    (0x1d, 0x4058),         # MusicDisableUpdates
    (0x1d, 0x4198),         # StartMusicOldIdRanges (jumped over)
    (0x1d, 0x46c4),         # music command handlers the dispatcher no longer knows
    (0x1d, 0x4acc),
    (0x1d, 0x4acf),
    (0x1d, 0x4ada),
    (0x1d, 0x4bfa),
]

# Tables of pointers to data, found by reading the code that indexes them:
# (bank, address, entries, 'near' (dw, same bank) or 'far' (dw address, db bank)).
# Entries that don't hold a usable ROM pointer stay as bytes.
DATA_POINTER_TABLES = [
    (0x00, 0x144a, 18, 'far'),     # VRAMStripLists (list 0 is in RAM)
    (0x06, 0x59cf, 5, 'far'),      # ending scene tiles per wEndingType
    (0x06, 0x59de, 5, 'far'),      # ending scene palettes per wEndingType
    (0x09, 0x4362, 16, 'near'),    # title screen sprite lists
    (0x0a, 0x6bad, 31, 'far'),     # album picture tiles
    (0x0a, 0x6c0a, 31, 'far'),     # album picture tilemaps
    (0x0a, 0x6d49, 31, 'far'),     # album picture print tiles
    (0x0a, 0x6da6, 31, 'far'),     # album picture print tilemaps
    (0x08, 0x639e, 2, 'near'),     # WarpZoneTextPointers
    (0x11, 0x45f7, 3, 'near'),     # file labels per wSaveFile
    (0x11, 0x5054, 4, 'near'),     # main menu sprite frames
    (0x11, 0x612a, 32, 'near'),    # WorldMapPathYPointers
    (0x11, 0x616a, 32, 'near'),    # WorldMapPathXPointers
    (0x11, 0x6deb, 3, 'near'),     # ResultsGoalBanners
    (0x11, 0x6df1, 3, 'near'),     # ResultsGoalBannersAlt
    (0x14, 0x51a2, 32, 'far'),     # RouletteCourseTilemaps
    (0x14, 0x5202, 32, 'far'),     # RouletteCoursePalettes
    (0x14, 0x5e0d, 10, 'near'),    # CalendarStampTilePtrs
    (0x15, 0x4237, 9, 'near'),     # pop-up window layouts per wPopupContext
    (0x15, 0x4e19, 4, 'near'),     # KeyboardPointers
    (0x15, 0x6bd5, 5, 'far'),      # Mystery Room design tiles per wMysteryRoomDesign
    (0x15, 0x6e1d, 5, 'far'),      # Mystery Room design tilemaps
    (0x02, 0x56b0, 3, 'near'),     # sprite pairs
    (0x03, 0x72fc, 2, 'near'),     # per wPlayerBig
    (0x07, 0x5f05, 8, 'near'),     # save-RAM message slots
    (0x0a, 0x4e90, 5, 'near'),     # album page tilemaps
    (0x0a, 0x4e9a, 5, ('near', 0x21)),  # album page data in bank $21
    (0x0a, 0x5648, 5, 'near'),
    (0x0a, 0x5b86, 20, 'near'),    # album sprite lists
    (0x0a, 0x5bae, 4, 'near'),     # animation frames by hFrameCounter
    (0x0a, 0x5c21, 8, 'near'),     # OBJ palettes
    (0x0a, 0x7262, 3, 'near'),
    (0x14, 0x43e6, 3, 'near'),     # window tilemaps
    (0x14, 0x43fc, 3, 'near'),
    (0x14, 0x4566, 4, 'near'),     # sprite frames by hFrameCounter
    (0x14, 0x473c, 5, 'near'),     # BG palettes
    (0x14, 0x5833, 5, 'near'),     # sprite lists
    (0x15, 0x6ae4, 4, 'near'),     # BG palettes
    (0x15, 0x6e90, 5, ('near', 0x3b)),   # BannerDesignStripPtrs
    (0x15, 0x71ce, 13, ('near', 0x3f)),  # Mystery Room item 2 screen tilemaps in bank $3f
]

# Home-bank routines that read from a bank given by the caller:
# address -> (where the bank comes from: 'a' or wCopyBank, pointer register).
# A `ld rr, n16` feeding one of these points into that bank, not the caller's.
FAR_ARG_ROUTINES = {
    0x0f28: ('a', 'de'),     # LoadPalettes
    0x0f3f: ('a', 'de'),     # LoadObjPalettes
    0x0f56: ('a', 'hl'),     # CopyScreenTilemap
    0x0fa6: ('a', 'bc'),     # StartHDMA
    0x0fbd: ('a', 'hl'),     # CopyTilemapToScreenBuffer
    0x1432: ('copy', 'hl'),  # CopyBytesFromBank
    0x1570: ('copy', 'hl'),  # ExpandScreenTilemap
    0x1596: ('copy', 'de'),  # CopyTileBlock18x4
}
COPY_BANK = 0xc415           # wCopyBank

# `ld rr, n16` operands that point into another bank where the code is too
# tangled for resolve_far_args: (bank, address of the instruction) -> bank
OPERAND_BANKS = {
    (0x09, 0x43f8): 0x18,    # title shimmer palette sets, copied from bank $18
    (0x0a, 0x4f6a): 0x21,    # Album frame tiles (wCopyBank $21 set earlier)
    (0x0a, 0x5e85): 0x21,    # Album page-0 thumbnails, HDMA from bank $21
    (0x0a, 0x51f6): 0x17,    # Album placeholder thumbnails in bank $17
    (0x0a, 0x5208): 0x17,
    (0x0a, 0x5273): 0x17,
    (0x0a, 0x5285): 0x17,
    (0x0a, 0x52f7): 0x17,
    (0x0a, 0x5309): 0x17,
    (0x0a, 0x718c): 0x25,    # MessageFont + character * 16
    (0x0a, 0x748a): 0x25,
    (0x15, 0x6cb3): 0x25,
    (0x15, 0x6f29): 0x3e,    # banner big font: tile numbers in bank $3e
    (0x15, 0x6fa8): 0x3e,
    (0x15, 0x784a): 0x3e,
    (0x15, 0x78e4): 0x3e,
    (0x06, 0x5a21): 0x20,    # ending pictures in bank $20 (tiles, then tilemaps)
    (0x06, 0x5a25): 0x20,
    (0x06, 0x5a2e): 0x20,
    (0x06, 0x5a71): 0x20,
    (0x11, 0x5d99): 0x0e,    # world map screens in bank $0e
    (0x11, 0x6867): 0x1a,    # Challenge results palettes and screens in bank $1a
    (0x11, 0x686c): 0x1a,
    (0x11, 0x6888): 0x1a,
    (0x11, 0x688d): 0x1a,
    (0x14, 0x6129): 0x3a,    # blank calendar digit tile, read with wCopyBank $3a
}

# Instructions that change a register pair (other than `ld rr, n16`), by pair.
PAIR_WRITERS = {
    'hl': {0x22, 0x2a, 0x32, 0x3a, 0x23, 0x2b, 0x09, 0x19, 0x29, 0x39, 0xe1, 0x26, 0x2e, 0xf8} |
          set(range(0x60, 0x70)),
    'de': {0x13, 0x1b, 0xd1, 0x16, 0x1e} | set(range(0x50, 0x60)),
    'bc': {0x03, 0x0b, 0xc1, 0x06, 0x0e} | set(range(0x40, 0x50)),
}
PAIR_LOAD = {'hl': 0x21, 'de': 0x11, 'bc': 0x01}

# Tables of near pointers (dw address, same bank) to code, reached the same way.
NEAR_CODE_TABLES = [
    (0x1f, 0x41c2, 0x78),   # sound effect queue 1: start routine per id
    (0x1f, 0x42b2, 0x78),   # sound effect queue 1: update routine per id
    (0x1f, 0x4509, 0x3d),   # sound effect queue 2: start
    (0x1f, 0x4583, 0x3d),   # sound effect queue 2: update
    (0x1f, 0x4617, 0x48),   # sound effect queue 3: start
    (0x1f, 0x46a7, 0x48),   # sound effect queue 3: update
]

UNKNOWN, CODE, CODE_CONT, DATA = 0, 1, 2, 3


def add_datamap_tiles(rom, gmap):
    """Mark the 2bpp tile ranges of tools/datamap.txt as graphics, like the
    tiles the trace saw copied to VRAM."""
    import datamap
    for s, e, _ in datamap.tile_regions(rom):
        for i in range(s, e):
            gmap[i] |= 1


def datamap_not_tiles():
    """tools/datamap.txt regions that hold no tiles (tilemaps, tables...)."""
    import datamap
    return [(r['start'], r['end']) for r in datamap.load() if r['format'] != 'tiles']


def rom_off(bank, addr):
    if addr < 0x4000:
        return addr
    return bank * BANK_SIZE + (addr - 0x4000)


def off_bank(off):
    return off // BANK_SIZE


def off_addr(off):
    return off if off < BANK_SIZE else 0x4000 + (off % BANK_SIZE)


# Instructions that leave A untouched (used for `ld a, N ... call Bankswitch`)
def writes_a(op, cbop, text):
    if op == 0xcb:
        return CB[cbop].endswith(' a') and not CB[cbop].startswith('bit')
    if op in (0xcd, 0xc4, 0xcc, 0xd4, 0xdc) or (op & 0xc7) == 0xc7:
        return True  # calls / rst: unknown
    t = text
    if t.startswith(('ld a,', 'ldh a,', 'inc a', 'dec a', 'pop af', 'daa', 'cpl',
                     'rlca', 'rrca', 'rla', 'rra')):
        return True
    for m in ('add a,', 'adc a,', 'sub', 'sbc a,', 'and', 'xor', 'or'):
        if t.startswith(m):
            return True
    return False


class Disassembler:
    def __init__(self, rom, symbols):
        self.rom = rom
        self.nbanks = len(rom) // BANK_SIZE
        self.kind = bytearray(len(rom))
        self.insn = {}            # off -> (len, target_off or None, ctx)
        self.labels = {}          # off -> label type (Call/Jump/Data/...)
        self.units = {}           # off -> (len, kind, payload) for data structures
        self.visited = set()
        self.work = deque()
        self.tables = deque()     # (pos, ctx, entry_size, index)
        self.symbols = symbols
        self.ram_refs = set()
        self.ptr_refs = {}        # insn off -> target off (ld rr,n16 pointers)
        # jump table lengths from tools/datamap.txt (start offset -> entries)
        import datamap
        self.datamap_data = bytearray(len(rom))   # non-code regions of the map
        for r in datamap.load():
            if r['format'] not in ('tiles',):
                self.datamap_data[r['start']:r['end']] = b'\x01' * (r['end'] - r['start'])
        self.datamap_jt = {r['start']: (r['end'] - r['start']) // 2 for r in datamap.load()
                           if r['format'] == 'jumptable'}
        self.copy_jobs = []       # (start, end, format, routine) read by copy routines
        self.executed = bytearray(len(rom))  # from emulator trace (tools/tracer)
        self.auto_names = {}      # off -> name a decoder gave a data label

    # ------------------------------------------------------------ tracing
    def add_label(self, off, typ):
        old = self.labels.get(off)
        prio = {'Func': 2, 'Call': 3, 'Jump': 2, 'JumpTable': 4, 'FarJumpTable': 4, 'Data': 1}
        if old is None or prio.get(typ, 0) > prio.get(old, 0):
            self.labels[off] = typ

    def resolve(self, cur_off, addr, ctx):
        """Return ROM offset for `addr` as seen from code at cur_off, or None."""
        if addr < 0x4000:
            return addr
        if addr < 0x8000:
            b = off_bank(cur_off)
            if b != 0:
                return rom_off(b, addr)
            if ctx is not None and 1 <= ctx < self.nbanks:
                return rom_off(ctx, addr)
        return None

    def push(self, off, ctx, typ):
        if off is None:
            return
        self.add_label(off, typ)
        self.work.append((off, ctx))

    def code_ok(self, off):
        k = self.kind[off]
        return k in (UNKNOWN, CODE)

    def run(self):
        while self.work:
            off, ctx = self.work.popleft()
            key = (off, ctx) if off < BANK_SIZE else off
            if key in self.visited:
                continue
            self.visited.add(key)
            self.trace(off, ctx)

    def trace(self, off, ctx):
        rom = self.rom
        a_val = None
        start = off
        while True:
            if off >= len(rom) or off in HEADER:
                return
            k = self.kind[off]
            if k == CODE:
                if off >= BANK_SIZE:
                    if off != start:
                        return
                else:
                    if (off, ctx) in self.visited and off != start:
                        return
                    self.visited.add((off, ctx))
            elif k != UNKNOWN:
                return
            op = rom[off]
            if op in ILLEGAL:
                return
            if op == 0xcb:
                ln, text, flow = 2, CB[rom[off + 1]], None
            else:
                text, ln, flow = OPS[op]
            end = off + ln
            bank_end = (off_bank(off) + 1) * BANK_SIZE
            if end > bank_end:
                return
            for i in range(1, ln):
                if self.executed[off + i]:
                    return  # operand byte is a real opcode: mis-decode
            for i in range(1, ln):
                if self.kind[off + i] not in (UNKNOWN, CODE_CONT) or \
                        (self.kind[off + i] == CODE_CONT and self.kind[off] != CODE):
                    return
            if op == 0x10 and rom[off + 1] != 0:
                return
            already = self.kind[off] == CODE
            self.kind[off] = CODE
            for i in range(1, ln):
                self.kind[off + i] = CODE_CONT

            addr = off_addr(off)
            target = None
            if ln == 3:
                v = rom[off + 1] | rom[off + 2] << 8
            elif ln == 2:
                v = rom[off + 1]
            if flow in ('jp', 'jpc', 'call', 'callc'):
                target = self.resolve(off, v, ctx)
            elif flow in ('jr', 'jrc'):
                rel = v - 256 if v > 127 else v
                target = off + 2 + rel
                if off_bank(target) != off_bank(off) and off >= BANK_SIZE:
                    target = None
                if target is not None and off_addr(target) >= 0x8000:
                    target = None
            if not already or off not in self.insn:
                self.insn[off] = (ln, target, ctx)

            # pointer operands in ld rr, n16
            if op in (0x01, 0x11, 0x21, 0x31) and 0x4000 <= v < 0x8000:
                t = self.resolve(off, v, ctx)
                if t is not None:
                    self.ptr_refs[off] = t

            new_ctx = ctx
            # bank switching
            if op == 0xcd and v == BANKSWITCH:
                new_ctx = a_val
            elif op == 0xea and 0x2000 <= v < 0x4000:
                new_ctx = a_val

            # track A
            if op == 0x3e:
                a_val = rom[off + 1]
            elif op == 0xaf:
                a_val = 0
            elif writes_a(op, rom[off + 1] if op == 0xcb else 0, text):
                a_val = None

            nxt = end
            if flow is None:
                pass
            elif flow == 'jp':
                self.push(target, ctx, 'Jump')
                return
            elif flow == 'jr':
                self.push(target, ctx, 'Jump')
                return
            elif flow in ('jpc', 'jrc'):
                self.push(target, ctx, 'Jump')
            elif flow in ('call', 'callc'):
                if target is not None:
                    self.push(target, ctx if v >= 0x4000 or off < BANK_SIZE else
                              (off_bank(off) if off >= BANK_SIZE else ctx), 'Call')
            elif flow in ('ret', 'reti', 'jphl', 'stop'):
                if flow == 'stop':
                    pass
                else:
                    return
            elif flow == 'retc':
                pass
            elif flow == 'rst':
                n = op & 0x38
                if n == 0x00:
                    self.tables.append([end, ctx, 2, 0])
                    return
                if n == 0x08:
                    self.tables.append([end, ctx, 3, 0])
                    return
                if n == 0x10:
                    if not self.far_entry(end, ctx, 'Call', inline=True):
                        return
                    nxt = end + 3
                elif n == 0x18:
                    return
                else:
                    return
            ctx = new_ctx
            off = nxt
            if off_bank(off) != off_bank(off - 1):
                return

    def far_valid(self, pos):
        if pos + 3 > (off_bank(pos) + 1) * BANK_SIZE:
            return None
        rom = self.rom
        addr = rom[pos] | rom[pos + 1] << 8
        bank = rom[pos + 2]
        if addr < 0x4000:
            return None if addr < 0x150 else addr
        if addr >= 0x8000 or not (1 <= bank < self.nbanks):
            return None
        return rom_off(bank, addr)

    def target_ok(self, t):
        if t is None or t in HEADER:
            return False
        if self.kind[t] not in (UNKNOWN, CODE):
            return False
        if self.rom[t] in ILLEGAL:
            return False
        return True

    def far_entry(self, pos, ctx, typ, inline=False):
        t = self.far_valid(pos)
        for i in range(3):
            if self.kind[pos + i] != UNKNOWN or self.executed[pos + i]:
                return False
        if not self.target_ok(t):
            return False
        for i in range(3):
            self.kind[pos + i] = DATA
        self.units[pos] = (3, 'far', t)
        self.push(t, off_bank(t) if t >= BANK_SIZE else None, typ)
        return True

    def near_entry(self, pos, bank, typ):
        for i in range(2):
            if self.kind[pos + i] != UNKNOWN or self.executed[pos + i]:
                return False
        addr = self.rom[pos] | self.rom[pos + 1] << 8
        t = self.resolve(pos, addr, bank)
        if not self.target_ok(t):
            return False
        for i in range(2):
            self.kind[pos + i] = DATA
        self.units[pos] = (2, 'ptr', t)
        self.push(t, bank, typ)
        return True

    def step_table(self, tab):
        """Try to take one more entry from a jump table. Returns False when done."""
        pos, ctx, es, idx = tab
        p = pos + idx * es
        if idx >= 256 or p + es > (off_bank(p) + 1) * BANK_SIZE:
            return False
        if idx >= JUMP_TABLE_LENGTHS.get((off_bank(pos), off_addr(pos)),
                                         self.datamap_jt.get(pos, 256)):
            return False
        for i in range(es):
            if self.kind[p + i] != UNKNOWN or self.executed[p + i]:
                return False
        if idx > 0 and p in self.labels:
            return False
        rom = self.rom
        if es == 2:
            addr = rom[p] | rom[p + 1] << 8
            if addr < 0x150 and addr not in (0, 8, 0x10, 0x18, 0x40, 0x48, 0x50, 0x58, 0x60):
                return False
            t = self.resolve(p, addr, ctx)
        else:
            t = self.far_valid(p)
        if not self.target_ok(t):
            return False
        if pos <= t < p + es:
            return False
        if idx == 0:
            self.add_label(pos, 'JumpTable' if es == 2 else 'FarJumpTable')
        for i in range(es):
            self.kind[p + i] = DATA
        self.units[p] = (es, 'ptr' if es == 2 else 'far', t)
        tctx = ctx if es == 2 else (off_bank(t) if t >= BANK_SIZE else None)
        self.push(t, tctx, 'Jump')
        tab[3] += 1
        return True

    def run_tables(self):
        while self.tables:
            cur, self.tables = self.tables, deque()
            nxt = deque()
            for tab in cur:
                if self.step_table(tab):
                    self.run()
                    nxt.append(tab)
            self.tables.extend(nxt)

    def analyze(self, entries):
        for off, typ in entries:
            self.push(off, None, typ)
        for bank, addr, n in FAR_CODE_TABLES:
            base = rom_off(bank, addr)
            for i in range(n):
                self.far_entry(base + 3 * i, None, 'Func')
        for bank, addr, n in NEAR_CODE_TABLES:
            base = rom_off(bank, addr)
            for i in range(n):
                self.near_entry(base + 2 * i, bank, 'Func')
        self.run()
        self.run_tables()
        # Seeds from the emulator trace: executed code that static tracing
        # could not reach (computed jumps, pointer tables in data, ...).
        for off in range(len(self.rom)):
            if self.executed[off] and self.kind[off] == UNKNOWN:
                self.push(off, None, 'Func')
                self.run()
                self.run_tables()
        # Speculative pass: in banks that clearly hold code, try gaps that
        # follow a terminating instruction.  Accept a gap only if it decodes
        # cleanly up to a terminator and calls/jumps somewhere already known.
        while self.speculate():
            self.run()
            self.run_tables()
        self.resolve_far_args()
        # data labels from pointer operands
        for ioff, t in self.ptr_refs.items():
            if self.kind[t] in (UNKNOWN, CODE) or t in self.units:
                self.add_label(t, 'Data')

    @staticmethod
    def writes_a_op(op, text):
        if op == 0xcb:
            return False
        if op in (0xf1, 0x27, 0x2f, 0x07, 0x0f, 0x17, 0x1f):
            return True
        return text.startswith(('ld a,', 'ldh a,', 'add a', 'adc a', 'sub ', 'sbc a', 'and ',
                                'xor ', 'or ', 'inc a', 'dec a'))

    def resolve_far_args(self):
        """Point `ld rr, n16` operands that feed a FAR_ARG_ROUTINES call at
        the bank the caller passes (ld a, N / ld [wCopyBank], a), when that
        is found in the straight-line code just before the call."""
        import bisect
        rom = self.rom
        order = sorted(self.insn)
        for off in order:
            op = rom[off]
            if op not in (0xcd, 0xc3) or self.kind[off] != CODE:
                continue
            dest = rom[off + 1] | rom[off + 2] << 8
            if dest not in FAR_ARG_ROUTINES:
                continue
            src, pair = FAR_ARG_ROUTINES[dest]
            ld_off = None          # the ld rr, n16
            pair_done = False
            want_a = src == 'a'    # looking for the instruction that sets a
            bank = None
            cur = off
            i = bisect.bisect_left(order, off)
            i0 = i
            for _ in range(24):
                if cur in self.labels and cur != off:
                    break          # control can arrive here from elsewhere
                i -= 1
                if i < 0:
                    break
                prev = order[i]
                if prev + self.insn[prev][0] != cur or self.kind[prev] != CODE:
                    break
                pop = rom[prev]
                text, ln, flow = OPS[pop] if pop != 0xcb else ('cb', 2, None)
                if flow in ('jp', 'jr', 'ret', 'reti', 'call', 'rst') or pop in (0xc9, 0xd9, 0xe9):
                    break
                if not pair_done:
                    if pop == PAIR_LOAD[pair]:
                        ld_off = prev
                        pair_done = True
                    elif pop in PAIR_WRITERS[pair]:
                        break
                if src == 'copy' and not want_a and pop == 0xea and \
                        (rom[prev + 1] | rom[prev + 2] << 8) == COPY_BANK:
                    want_a = True
                elif want_a and self.writes_a_op(pop, text):
                    if pop == 0x3e:
                        bank = rom[prev + 1]
                    want_a = False
                    if not pair_done and bank is None:
                        break
                if pair_done and not want_a:
                    break
                cur = prev
            if ld_off is None or bank is None or not (1 <= bank < self.nbanks):
                continue
            v = rom[ld_off + 1] | rom[ld_off + 2] << 8
            if not (0x4000 <= v < 0x8000):
                continue
            self.ptr_refs[ld_off] = rom_off(bank, v)
            self.note_copy_job(order, i0, dest, rom_off(bank, v))
        # `ld a, N / ld [wCopyBank], a` followed closely by `ld rr, n16`:
        # the pointer is in bank N whatever routine it is passed to later.
        for off in order:
            if rom[off] != 0xea or self.kind[off] != CODE or \
                    (rom[off + 1] | rom[off + 2] << 8) != COPY_BANK:
                continue
            i = bisect.bisect_left(order, off)
            if i == 0 or order[i - 1] + 2 != off or rom[order[i - 1]] != 0x3e:
                continue
            bank = rom[order[i - 1] + 1]
            if not (1 <= bank < self.nbanks):
                continue
            cur = off + 3
            for _ in range(4):
                if cur not in self.insn or self.kind[cur] != CODE:
                    break
                if cur in self.labels and cur != off + 3:
                    break
                op = rom[cur]
                if op in (0x21, 0x11, 0x01):
                    v = rom[cur + 1] | rom[cur + 2] << 8
                    if 0x4000 <= v < 0x8000:
                        self.ptr_refs[cur] = rom_off(bank, v)
                flow = OPS[op][2] if op != 0xcb else None
                if flow in ('jp', 'jr', 'ret', 'reti', 'call', 'rst') or op in (0xc9, 0xd9, 0xe9, 0xea):
                    break
                cur += self.insn[cur][0]
        for (b, a), bank in OPERAND_BANKS.items():
            o = rom_off(b, a)
            v = rom[o + 1] | rom[o + 2] << 8
            self.ptr_refs[o] = rom_off(bank, v)

    def const_pair(self, order, i, pair):
        """Value of `ld <pair>, n16` in the straight-line code before order[i]
        (a call), or None if the pair is changed some other way or control
        can arrive from elsewhere first."""
        rom = self.rom
        cur = order[i]
        for _ in range(24):
            if cur in self.labels and cur != order[i]:
                return None
            i -= 1
            if i < 0:
                return None
            prev = order[i]
            if prev + self.insn[prev][0] != cur or self.kind[prev] != CODE:
                return None
            pop = rom[prev]
            flow = OPS[pop][2] if pop != 0xcb else None
            if flow in ('jp', 'jr', 'ret', 'reti', 'call', 'rst') or pop in (0xc9, 0xd9, 0xe9):
                return None
            if pop == PAIR_LOAD[pair]:
                return rom[prev + 1] | rom[prev + 2] << 8
            if pop in PAIR_WRITERS[pair]:
                return None
            cur = prev
        return None

    def note_copy_job(self, order, i, routine, src):
        """Record what a copy routine called with a constant source reads:
        (start, end, format, routine address) in self.copy_jobs."""
        fmt = n = None
        if routine in (0x0f56, 0x1570, 0x0fbd):
            fmt, n = 'tilemap20x18', 720
        elif routine == 0x0f28:
            fmt, n = 'palette', 128
        elif routine == 0x0f3f:
            fmt, n = 'palette', 64
        elif routine == 0x1596:
            fmt, n = 'tilemap18x4', 72
        elif routine == 0x0fa6:
            hl = self.const_pair(order, i, 'hl')
            de = self.const_pair(order, i, 'de')
            if hl is not None:
                n = ((hl & 0x7f) + 1) * 16
                fmt = 'tiles2bpp' if de is None or de < 0x9800 else 'vram'
        elif routine == 0x1432:
            bc = self.const_pair(order, i, 'bc')
            de = self.const_pair(order, i, 'de')
            if bc is not None and 0 < bc <= 0x4000:
                n = bc
                if de is not None and 0x8000 <= de < 0x9800:
                    fmt = 'tiles2bpp'
                elif de is not None and 0x9800 <= de < 0xa000:
                    fmt = 'bgmap'
                else:
                    fmt = 'bytes'
        if fmt is None:
            return
        end = min(src + n, (off_bank(src) + 1) * BANK_SIZE)
        self.copy_jobs.append((src, end, fmt, routine))

    def add_data_pointers(self, ptrs):
        """Turn pointers that sit inside data into dw/dwb lines with labels.

        ptrs: (file offset, 'near' or 'far').  Near pointers point into the
        pointer's own bank (or the home bank); far ones are dw address, db bank.
        Pointers inside data that stays out of the sources (INCBINs) are left
        alone, and so is anything that points into the middle of an
        instruction."""
        ext_at = getattr(self, 'ext_at', {})
        ram = self.symbols.get('ram', {})
        added = 0
        for pos, typ in ptrs:
            bank = None
            if isinstance(typ, tuple):          # ('near', bank): into another bank
                typ, bank = typ
            n = 3 if typ == 'far' else 2
            if any(self.kind[pos + i] != UNKNOWN or (pos + i) in ext_at or
                   self.executed[pos + i] for i in range(n)):
                continue
            addr = self.rom[pos] | self.rom[pos + 1] << 8
            if 0xa000 <= addr < 0xe000 and addr in ram:
                # a named RAM or save-RAM address
                for i in range(n):
                    self.kind[pos + i] = DATA
                self.units[pos] = (n, 'ram', addr)
                added += 1
                continue
            if typ == 'far':
                t = self.far_valid(pos)
            elif bank is not None:
                t = rom_off(bank, addr) if 0x4000 <= addr < 0x8000 else None
            else:
                t = self.resolve(pos, addr, None) if addr >= 0x150 else None
            if t is None or t in HEADER:
                continue
            k = self.kind[t]
            if k == CODE_CONT or (k == DATA and t not in self.units):
                continue
            if k == CODE and t not in self.insn:
                continue
            for i in range(n):
                self.kind[pos + i] = DATA
            self.units[pos] = (n, 'ptr' if n == 2 else 'far', t)
            self.add_label(t, 'Data')
            added += 1
        return added

    def add_home_table_refs(self):
        """`ld hl, n16` / `ld de, n16` with a home-bank address ($0150-$3fff)
        that points at unclaimed data: a table in ROM0, which is always mapped, so the
        address is unambiguous.  Written as a label so it moves with the code
        (the other versions).  Returns how many were added."""
        ext_at = getattr(self, 'ext_at', {})
        added = 0
        for off, (ln, target, ctx) in self.insn.items():
            if ln != 3 or self.rom[off] not in (0x11, 0x21) or off in self.ptr_refs:
                continue
            v = self.rom[off + 1] | self.rom[off + 2] << 8
            if not 0x150 <= v < BANK_SIZE or (off_bank(off), off_addr(off)) in NUMBER_OPERANDS:
                continue
            # only unclaimed data: an offset added to a pointer (ld de, $0240 /
            # add hl, de) can look like an address of code or a jump table
            if self.kind[v] != UNKNOWN or v in ext_at:
                continue
            self.ptr_refs[off] = v
            self.add_label(v, 'Data')
            added += 1
        return added

    def prev_terminal(self, off):
        """True if the code instruction ending right before `off` never falls through."""
        for ln in (1, 2, 3):
            p = off - ln
            if p >= 0 and self.kind[p] == CODE and p in self.insn and self.insn[p][0] == ln:
                op = self.rom[p]
                return op in (0xc9, 0xd9, 0xc3, 0x18, 0xe9, 0xdf)
        return False

    def build_opcode_model(self):
        """Log-likelihood ratio per opcode: known code vs. bytes in data-only banks."""
        import math
        code = [1] * 256
        data = [1] * 256
        per = defaultdict(int)
        for off in self.insn:
            code[self.rom[off]] += 1
            per[off_bank(off)] += 1
        for b in range(1, self.nbanks):
            if per[b] == 0:
                for x in self.rom[b * BANK_SIZE:(b + 1) * BANK_SIZE]:
                    data[x] += 1
        tc, td = sum(code), sum(data)
        self.llr = [math.log(code[i] / tc) - math.log(data[i] / td) for i in range(256)]

    def speculate(self):
        if not hasattr(self, 'llr'):
            self.build_opcode_model()
        found = False
        per = defaultdict(int)
        for off in self.insn:
            per[off_bank(off)] += 1
        code_banks = {b for b, n in per.items() if n >= 300}
        for b in sorted(code_banks):
            lo, hi = b * BANK_SIZE, (b + 1) * BANK_SIZE
            off = lo
            while off < hi:
                if self.kind[off] != UNKNOWN:
                    off += 1
                    continue
                min_len = 3 if self.prev_terminal(off) else 8
                start = self.spec_ok(off, hi, min_len)
                if start is not None:
                    self.push(start, None, 'Func')
                    self.run()
                    self.run_tables()
                    if self.kind[start] == CODE:
                        found = True
                    else:
                        del self.labels[start]
                off += 1
        return found

    def spec_ok(self, off, hi, min_len=3):
        """Decode a candidate block. Returns the chosen start offset or None."""
        rom = self.rom
        insns = []  # (offset, has_known_ref)
        while off < hi:
            if len(insns) >= 160:
                return None
            if self.kind[off] != UNKNOWN or self.datamap_data[off]:
                return None
            op = rom[off]
            if op in ILLEGAL or op in (0xff, 0x10, 0x76) or \
                    ((op & 0xc7) == 0xc7 and op not in (0xc7, 0xcf, 0xd7, 0xdf)):
                return None
            if op == 0xcb:
                ln, flow = 2, None
            else:
                _, ln, flow = OPS[op]
            if off + ln > hi:
                return None
            for i in range(1, ln):
                if self.kind[off + i] != UNKNOWN or self.executed[off + i]:
                    return None
            ref = False
            if flow in ('call', 'callc', 'jp', 'jpc'):
                v = rom[off + 1] | rom[off + 2] << 8
                t = self.resolve(off, v, None)
                if t is None:
                    return None
                if self.kind[t] == CODE and t in self.labels:
                    ref = True
                elif self.kind[t] != UNKNOWN:
                    return None
            if flow in ('jr', 'jrc'):
                v = rom[off + 1]
                t = off + 2 + (v - 256 if v > 127 else v)
                if off_bank(t) != off_bank(off) or self.kind[t] in (DATA, CODE_CONT):
                    return None
            if flow == 'rst' and op != 0xdf:
                return None
            insns.append((off, ref))
            if flow in ('ret', 'reti', 'jp', 'jr', 'jphl') or op == 0xdf:
                break
            off += ln
        else:
            return None
        # Drop the least code-like prefix (max-suffix of per-insn LLR).
        scores = [self.llr[rom[o]] for o, _ in insns]
        best_k, best, acc = 0, None, 0.0
        suffix = [0.0] * (len(scores) + 1)
        for i in range(len(scores) - 1, -1, -1):
            suffix[i] = suffix[i + 1] + scores[i]
        for k in range(len(scores)):
            if best is None or suffix[k] > best:
                best, best_k = suffix[k], k
        kept = insns[best_k:]
        if best_k > 0:
            min_len = max(min_len, 3)
        if len(kept) < min_len or not any(r for _, r in kept):
            return None
        if best < 2.0 * len(kept) ** 0.5:
            return None
        return kept[0][0]

    # ------------------------------------------------------------ output
    def label_name(self, off):
        if off in self.symbols:
            return self.symbols[off]
        if off in self.auto_names:
            return self.auto_names[off]
        typ = self.labels[off]
        b, a = off_bank(off), off_addr(off)
        if b == 0:
            return '{}_{:04x}'.format(typ, a)
        return '{}_{:02x}_{:04x}'.format(typ, b, a)

    def compute_emittable(self):
        """Offsets where a line (and therefore a label) can start."""
        em = set()
        # a ROM symbol inside unlabelled data still gets its label
        for off in self.symbols:
            if isinstance(off, int) and off not in self.labels and \
                    (self.kind[off] == UNKNOWN or off in self.units):
                self.labels[off] = 'Data'
        for off in self.labels:
            k = self.kind[off]
            if k == CODE or k == UNKNOWN:
                em.add(off)
            elif k == DATA and off in self.units:
                em.add(off)
        self.emittable = em

    def ref(self, toff, fallback):
        if toff is not None and toff in self.emittable:
            return self.label_name(toff)
        return fallback

    def ram_name(self, v):
        if v == 0x2100:
            return 'rROMB'
        if v in hwregs.REGS:
            return hwregs.REGS[v]
        if 0xc000 <= v < 0xe000 or 0xa000 <= v < 0xc000 or 0xff80 <= v < 0xffff:
            self.ram_refs.add(v)
            return self.ram_label(v)
        return None

    def ram_label(self, v):
        if v in self.symbols.get('ram', {}):
            return self.symbols['ram'][v]
        p = 'w' if v >= 0xc000 and v < 0xe000 else ('s' if v < 0xc000 else 'h')
        return '{}{:04X}'.format(p, v)

    def is_number_operand(self, off, v):
        """`ld rr, $ffxx` that is a negative number: listed in NUMBER_OPERANDS,
        or followed at once by `add hl, rr`."""
        if v < 0xff00:
            return False
        if (off_bank(off), off_addr(off)) in NUMBER_OPERANDS:
            return True
        nxt = off + 3
        if nxt < len(self.rom) and self.kind[nxt] == CODE:
            op = self.rom[off]
            add = {0x01: 0x09, 0x11: 0x19, 0x21: None}.get(op)
            n = self.rom[nxt]
            if op == 0x21:
                return n in (0x09, 0x19, 0x39)
            return n == add
        return False

    def fmt_insn(self, off):
        rom = self.rom
        op = rom[off]
        if op == 0xcb:
            return CB[rom[off + 1]]
        text, ln, flow = OPS[op]
        ln2, target, ctx = self.insn[off]
        ov = getattr(self, 'operands', {}).get(off)
        if ov is not None:
            kind, t = ov
            name = self.label_name(t)
            expr = {'lo': 'LOW({})', 'hi': 'HIGH({})', 'addr': '{}'}[kind].format(name)
            for f in ('{n8}', '{n16}', '{a16}'):
                if f in text:
                    return text.replace(f, expr)
            raise SystemExit('operands.txt: no address operand at %02x:%04x' % (off_bank(off), off_addr(off)))
        if ln == 3:
            v = rom[off + 1] | rom[off + 2] << 8
            num = '${:04x}'.format(v)
            if '{a16}' in text:
                if flow in ('jp', 'jpc', 'call', 'callc'):
                    s = self.ref(target, num)
                else:
                    s = self.ram_name(v) or num
                return text.replace('{a16}', s)
            # n16
            s = num
            if off in self.ptr_refs:
                s = self.ref(self.ptr_refs[off], num)
            elif op in (0x01, 0x11, 0x21, 0x31) and self.is_number_operand(off, v):
                s = num
            elif op in (0x01, 0x11, 0x21, 0x31):
                s = self.ram_name(v) if v >= 0xa000 else None
                if s is None and v < 0x8000:
                    # a named ROM table in the home bank or this bank
                    t = v if v < BANK_SIZE else off_bank(off) * BANK_SIZE + v - BANK_SIZE
                    if t in self.symbols and t in self.emittable and \
                            self.kind[t] != CODE and v >= 0x150 and \
                            (v < BANK_SIZE or off >= BANK_SIZE):
                        s = self.label_name(t)
                s = s or num
            return text.replace('{n16}', s)
        if ln == 2:
            v = rom[off + 1]
            if '{e8}' in text:
                rel = v - 256 if v > 127 else v
                fb = '@ + {}'.format(rel + 2) if rel + 2 >= 0 else '@ - {}'.format(-(rel + 2))
                return text.replace('{e8}', self.ref(target, fb))
            if '{a8}' in text:
                a = 0xff00 | v
                return text.replace('{a8}', self.ram_name(a) or '${:04x}'.format(a))
            if '{s8p}' in text:
                rel = v - 256 if v > 127 else v
                return 'ld hl, sp + {}'.format(rel) if rel >= 0 else 'ld hl, sp - {}'.format(-rel)
            if '{s8}' in text:
                rel = v - 256 if v > 127 else v
                return text.replace('{s8}', str(rel))
            if op == 0x10:
                return 'stop'
            return text.replace('{n8}', '${:02x}'.format(v))
        return text

    def compute_external(self, gfxmap):
        """Decide which data regions stay out of the committed sources.

        Returns a list of (start, end, kind) with kind 'gfx' (2bpp tiles seen
        being loaded into VRAM, extracted as PNG) or 'bin' (other bulk data:
        everything in banks without code, e.g. level data, plus tile-like
        blocks inside code banks), extracted as raw binary.  Small tables in
        code banks stay in the sources as db."""
        import gfx as gfxmod
        rom = self.rom
        n = len(rom)
        code_banks = {off_bank(o) for o in self.insn}
        taken = bytearray(n)
        regions = []

        # pointer tables in code banks stay in the sources as dw lines, so
        # the code and data they point at can move (other releases)
        for s, e in getattr(self, 'keep_in_source', ()):
            if off_bank(s) in code_banks:
                taken[s:e] = b'\x01' * (e - s)

        def free(i):
            return self.kind[i] == UNKNOWN and not taken[i] and not (0x100 <= i < 0x150)

        # known non-graphics data that the trace saw copied to VRAM next to tiles
        not_gfx = bytearray(n)
        for s, e in getattr(self, 'not_gfx', ()):
            not_gfx[s:e] = b'\x01' * (e - s)

        # graphics seen in VRAM
        i = 0
        while i < n:
            if gfxmap[i] & 1 and free(i) and not not_gfx[i] and i >= 0x150:
                j = i
                bank_end = (off_bank(i) + 1) * BANK_SIZE
                while j < bank_end and gfxmap[j] & 1 and free(j) and not not_gfx[j]:
                    j += 1
                j = i + (j - i) // 16 * 16
                if j > i:
                    regions.append((i, j, 'gfx'))
                    for k in range(i, j):
                        taken[k] = 1
                i = max(j, i + 1)
            else:
                i += 1

        def is_fill(i):
            v = rom[i]
            if v not in (0, 0xff):
                return False
            a = i
            while a > 0 and rom[a - 1] == v and i - a < 64:
                a -= 1
            b = i
            while b < n and rom[b] == v and b - a < 64:
                b += 1
            return b - a >= 64

        for b in range(1, self.nbanks):
            lo, hi = b * BANK_SIZE, (b + 1) * BANK_SIZE
            i = lo
            while i < hi:
                if not free(i) or is_fill(i):
                    i += 1
                    continue
                j = i
                while j < hi and free(j) and not is_fill(j):
                    j += 1
                big = (j - i) >= 128 and gfxmod.tile_score(rom[i:j]) < 2.6
                if b not in code_banks or big:
                    regions.append((i, j, 'bin'))
                    for k in range(i, j):
                        taken[k] = 1
                i = j
        regions.sort()
        self.external = regions
        self.ext_at = {}
        for r in regions:
            for k in range(r[0], r[1]):
                self.ext_at[k] = r
        return regions

    @staticmethod
    def ext_name(r):
        b = off_bank(r[0])
        return 'bank_{:02x}_{:04x}'.format(b, off_addr(r[0]))

    def ext_path(self, r):
        if r[2] == 'gfx':
            return 'gfx/{}.2bpp'.format(self.ext_name(r))
        return 'data/{}.bin'.format(self.ext_name(r))

    def emit_span(self, out, start, end):
        """Emit [start, end) as db/ds, or INCBIN slices of external files."""
        i = start
        ext_at = getattr(self, 'ext_at', {})
        while i < end:
            r = ext_at.get(i)
            if r:
                j = min(end, r[1])
                if i == r[0] and j == r[1]:
                    out.append('\tINCBIN "{}"'.format(self.ext_path(r)))
                else:
                    out.append('\tINCBIN "{}", ${:x}, ${:x}'.format(self.ext_path(r), i - r[0], j - i))
                i = j
            else:
                j = i
                while j < end and j not in ext_at:
                    j += 1
                self.emit_data(out, i, j)
                i = j

    def emit_data(self, out, start, end):
        rom = self.rom
        i = start
        while i < end:
            # run-length for long runs of one value
            j = i
            while j < end and rom[j] == rom[i]:
                j += 1
            if j - i >= 16:
                out.append('\tds {}, ${:02x}'.format(j - i, rom[i]))
                i = j
                continue
            # collect up to 16 bytes, stopping before a long run
            k = i
            line = []
            while k < end and len(line) < 16:
                r = k
                while r < end and rom[r] == rom[k]:
                    r += 1
                if r - k >= 16:
                    break
                line.append(rom[k])
                k += 1
            out.append('\tdb ' + ', '.join('${:02x}'.format(b) for b in line))
            i = k

    def emit_bank(self, b):
        start = b * BANK_SIZE
        end = start + BANK_SIZE
        out = []
        rom = self.rom
        off = start
        patches = getattr(self, 'patches', {})
        bounds = {q[k] for alts in patches.values() for q in alts for k in ('start', 'end')}
        open_ends = []
        done = set()
        if b == 0:
            out.append('SECTION "ROM0", ROM0[$0000]')
        else:
            out.append('SECTION "ROM Bank ${:02x}", ROMX[$4000], BANK[${:02x}]'.format(b, b))
        out.append('')
        while off < end:
            while open_ends and off >= open_ends[-1]:
                if off != open_ends[-1]:
                    raise SystemExit('patch ending at %s is not on an instruction boundary' % hex(open_ends[-1]))
                out.append('ENDC')
                open_ends.pop()
            if b == 0 and off == 0x104:
                out.append('')
                out.append('\t; Cartridge header')
                out.append('\tds $30, $00 ; Nintendo logo, written by rgbfix -v')
                out.append('\t; title, flags and checksums (rgbfix -v recomputes the checksums)')
                alts = patches.get(0x134)
                if alts:
                    for i, p in enumerate(alts):
                        if p['end'] != 0x150:
                            raise SystemExit('%s: a header patch must cover 00:0134-00:0150' % p['where'])
                        out.append(('IF ' if i == 0 else 'ELIF ') + patch_cond(p))
                        out.extend(p['lines'])
                    out.append('ELSE')
                self.emit_data(out, 0x134, 0x150)
                if alts:
                    out.append('ENDC')
                out.append('')
                off = 0x150
                continue
            alts = patches.get(off) if off not in done else None
            lab = self.label_name(off) + ':' if off in self.labels and off in self.emittable else None
            # a patch that places this label itself (somewhere else in its
            # body): the label then goes in each branch, not before the IF
            own = bool(lab and alts and any(lab in p['lines'] for p in alts))
            if lab and not own:
                if self.kind[off] == CODE and self.labels[off] in ('Call', 'Func') or \
                        off in self.symbols:
                    out.append('')
                out.append(lab)
            if alts:
                done.add(off)
                # longest first, so a shorter one nests inside its base source
                for pend in sorted({q['end'] for q in alts}, reverse=True):
                    for i, p in enumerate(q for q in alts if q['end'] == pend):
                        out.append(('IF ' if i == 0 else 'ELIF ') + patch_cond(p))
                        out.extend(p['lines'] if not own or lab in p['lines'] else [lab] + p['lines'])
                    if pend == off:
                        if own and max(q['end'] for q in alts) == off:
                            out += ['ELSE', lab]
                        out.append('ENDC')
                    else:
                        out.append('ELSE')
                        open_ends.append(pend)
                if own and max(q['end'] for q in alts) != off:
                    out.append(lab)
                if off >= end:
                    break
            k = self.kind[off]
            if k == CODE:
                ln = self.insn[off][0]
                out.append('\t' + self.fmt_insn(off))
                off += ln
            elif k == DATA and off in self.units:
                ln, typ, t = self.units[off]
                a = rom[off] | rom[off + 1] << 8
                num = '${:04x}'.format(a)
                if typ == 'ram':
                    out.append('\tdw ' + self.ram_name(t))
                    if ln == 3:
                        out.append('\tdb ${:02x}'.format(rom[off + 2]))
                elif typ == 'ptr':
                    out.append('\tdw ' + self.ref(t, num))
                else:
                    name = self.ref(t, None)
                    if name is not None and t >= BANK_SIZE:
                        out.append('\tdwb {}'.format(name))
                    else:
                        out.append('\tdw {}'.format(name or num))
                        out.append('\tdb ${:02x}'.format(rom[off + 2]))
                off += ln
            else:
                e = off + 1
                while e < end and self.kind[e] in (UNKNOWN, CODE_CONT) and \
                        not (e in self.labels and e in self.emittable) and \
                        not (b == 0 and e == 0x104) and e not in bounds:
                    e += 1
                self.emit_span(out, off, e)
                off = e
        out.extend('ENDC' for _ in open_ends)
        return out

    def emit_ram(self):
        sections = [
            ('SRAM', 'SRAM[$a000]', 0xa000, 0xc000),
            ('WRAM0', 'WRAM0[$c000]', 0xc000, 0xd000),
            ('WRAMX', 'WRAMX[$d000], BANK[1]', 0xd000, 0xe000),
            ('HRAM', 'HRAM[$ff80]', 0xff80, 0xffff),
        ]
        out = []
        refs = sorted(self.ram_refs | set(self.symbols.get('ram', {}).keys()))
        # versions whose RAM is laid out differently get their addresses as
        # constants; the others share the sections below
        maps = {}
        for key, m in sorted(RAM_MAPS.items()):
            maps.setdefault(tuple(m), []).append(key)
        for i, (m, keys) in enumerate(maps.items()):
            out.append(('IF ' if i == 0 else 'ELIF ') +
                       ' || '.join('DEF(_{})'.format(k) for k in keys))
            out.append('; RAM as laid out in {} (tools/versions/{}.asm)'.format(
                ', '.join(keys), keys[0].lower()))
            for v in refs:
                if v in hwregs.REGS or not (0xa000 <= v < 0xe000 or 0xff80 <= v < 0xffff):
                    continue
                shift = next((k for a, b, k in m if a <= v < b), 0)
                out.append('DEF {} EQU ${:04x}'.format(self.ram_label(v), v + shift))
            own = RAM_NAMES.get(keys[0], [])
            if own:
                out.append('; RAM only {} has'.format(', '.join(keys)))
                out.extend('DEF {} EQU ${:04x}'.format(n, a) for a, n in sorted(own))
        if maps:
            out.append('ELSE')
        for name, spec, lo, hi in sections:
            vs = [v for v in refs if lo <= v < hi and v not in hwregs.REGS]
            out.append('SECTION "{}", {}'.format(name, spec))
            out.append('')
            cur = lo
            for v in vs:
                if v > cur:
                    out.append('\tds {}'.format(v - cur))
                out.append('{}:: ; {:04x}'.format(self.ram_label(v), v))
                cur = v
            out.append('')
        if maps:
            out.append('ENDC')
        return out


def load_patches(here):
    """Version patches, tools/versions/KEY.asm: blocks of the form
        PATCH BB:SSSS BB:EEEE ; what changed
        <that version's source for base ROM range [SSSS, EEEE)>
        ENDPATCH
    The range is in the base ROM (USA, Europe); an empty range is an
    insertion.  A file may start with `BASED_ON other`: that version also
    has all of the other's patches, except where it has its own patch at
    the same address.  Returns {start: [patch, ...]}, each patch with a set
    of version keys; the alternatives at one address share their range and
    are emitted as IF DEF(_A) || DEF(_B) ... ELIF ... ELSE <base> ENDC."""
    vdir = os.path.join(here, 'versions')
    files, based = {}, {}
    if not os.path.isdir(vdir):
        return {}
    for fn in sorted(os.listdir(vdir)):
        if not fn.endswith('.asm'):
            continue
        key = fn[:-4].upper()
        mine = files[key] = {}
        cur = None
        for n, line in enumerate(open(os.path.join(vdir, fn)), 1):
            t = line.rstrip('\n')
            if t.startswith('BASED_ON '):
                based[key] = t.split()[1].upper()
            elif t.startswith('RAM ') and cur is None:
                # RAM $start $end shift: that version's RAM is moved by shift there
                f = t.split(';')[0].split()
                RAM_MAPS.setdefault(key, []).append((int(f[1][1:], 16), int(f[2][1:], 16), int(f[3])))
            elif t.startswith('RAMNAME ') and cur is None:
                # RAMNAME $address name: RAM only that version has
                f = t.split(';')[0].split()
                RAM_NAMES.setdefault(key, []).append((int(f[1][1:], 16), f[2]))
            elif t.startswith('ROM ') and cur is None:
                # ROM BB:SSSS BB:EEEE shift: bytes of the BASED_ON version's ROM
                # there are shift bytes later in this one (for its VINCBINs)
                f = t.split(';')[0].split()
                a = rom_off(int(f[1][:2], 16), int(f[1][3:], 16))
                b = rom_off(int(f[2][:2], 16), int(f[2][3:], 16) - 1) + 1
                ROM_SHIFTS.setdefault(key, []).append((a, b, int(f[3])))
            elif t.startswith('PATCH '):
                a, b = t.split(';')[0].split()[1:3]
                start = rom_off(int(a[:2], 16), int(a[3:], 16))
                ea = int(b[3:], 16)       # exclusive, so it may be $4000/$8000
                end = start if b == a else rom_off(int(b[:2], 16), ea - 1) + 1
                cur = {'start': start, 'end': end, 'keys': {key}, 'lines': [],
                       'where': '%s:%d' % (fn, n), 'vdata': [], 'owner': key}
            elif t.startswith('ENDPATCH'):
                if cur['start'] in mine:
                    raise SystemExit('%s: a patch already starts at that address' % cur['where'])
                mine[cur['start']] = cur
                cur = None
            elif cur is not None:
                f = t.split(';')[0].split()
                if f and f[0] == 'VINCBIN':
                    # bytes of this version's own ROM, extracted at build time
                    ra = rom_off(int(f[1][:2], 16), int(f[1][3:], 16))
                    rb = rom_off(int(f[2][:2], 16), int(f[2][3:], 16) - 1) + 1
                    # the build names the version's own directory (-D VDATA=key)
                    name = 'bank_{}_{}'.format(f[1][:2], f[1][3:])
                    cur['vdata'].append((name, ra, rb))
                    t = '\tINCBIN "data/{{VDATA}}/{}.bin"'.format(name)
                cur['lines'].append(t)

    def chain(key):
        seen = []
        while key in based:
            key = based[key]
            if key in seen or key not in files:
                raise SystemExit('BASED_ON: unknown or circular version %s' % key)
            seen.append(key)
        return seen
    for key in files:
        for parent in chain(key):
            if key not in RAM_MAPS and parent in RAM_MAPS:
                RAM_MAPS[key] = RAM_MAPS[parent]
            if key not in RAM_NAMES and parent in RAM_NAMES:
                RAM_NAMES[key] = RAM_NAMES[parent]
            nearer = [key] + chain(key)[:chain(key).index(parent)]
            for start, p in files[parent].items():
                if not any(q['start'] < max(p['end'], p['start'] + 1) and
                           p['start'] < max(q['end'], q['start'] + 1)
                           for k in nearer for q in files[k].values()):
                    p['keys'].add(key)
    # what each version extracts from its own ROM: its own VINCBINs, and those
    # of the patches it inherits, moved by its ROM lines
    for key in files:
        for owner in [key] + chain(key):
            path = ([key] + chain(key))[:([key] + chain(key)).index(owner)]
            for p in files[owner].values():
                if key not in p['keys']:
                    continue
                for name, ra, rb in p['vdata']:
                    for k in reversed(path):
                        k_shift = next((n for a, b, n in ROM_SHIFTS.get(k, []) if a <= ra < b), 0)
                        ra, rb = ra + k_shift, rb + k_shift
                    VERSION_DATA.setdefault(key.lower(), {})['{}/{}'.format(key.lower(), name)] = (ra, rb)
    patches = {}
    for key in sorted(files):
        for start, p in files[key].items():
            alts = patches.setdefault(start, [])
            same = [q for q in alts if q['lines'] == p['lines'] and q['end'] == p['end']]
            if same:
                same[0]['keys'] |= p['keys']
                continue
            alts.append(p)
    # ranges at different addresses may nest (one inside the other's base
    # source) but not partly overlap
    stack = []
    for p in sorted((q for alts in patches.values() for q in alts),
                    key=lambda q: (q['start'], -q['end'])):
        start = p['start']
        while stack and start >= stack[-1]['end'] and not (
                start == stack[-1]['end'] == stack[-1]['start']):
            stack.pop()
        if stack and p['end'] > stack[-1]['end']:
            raise SystemExit('%s partly overlaps %s' % (p['where'], stack[-1]['where']))
        if p['end'] > p['start']:
            stack.append(p)
    return patches


VERSION_DATA = {}   # key -> {name: (start, end) in that version's ROM}
RAM_MAPS = {}       # key -> [(start, end, shift)]: where that version's RAM differs
RAM_NAMES = {}      # key -> [(address, name)]: RAM only that version has
ROM_SHIFTS = {}     # key -> [(start, end, shift)]: where its parent's ROM bytes moved


def patch_cond(p):
    return ' || '.join('DEF(_{})'.format(k) for k in sorted(p['keys']))


def load_operands(here, d):
    """tools/operands.txt: instruction operands and data words that hold a
    ROM address the disassembler can't see as one, written as a label so the
    source still assembles when that address moves (the other versions):
        BB:AAAA lo BB:TTTT    ; the n8 operand at BB:AAAA is LOW(label at BB:TTTT)
        BB:AAAA hi BB:TTTT    ;                              HIGH(...)
        BB:AAAA addr BB:TTTT  ; the n16/a16 operand is the label
        BB:AAAA ptr           ; the data word at BB:AAAA is a pointer (dw label)
    """
    path = os.path.join(here, 'operands.txt')
    ops, ptrs = {}, []
    if not os.path.exists(path):
        return ops, ptrs
    for n, line in enumerate(open(path), 1):
        f = line.split(';')[0].split()
        if not f:
            continue
        a = rom_off(int(f[0][:2], 16), int(f[0][3:], 16))
        if f[1] == 'ptr':
            ptrs.append((a, 'near'))
            continue
        if f[1] not in ('lo', 'hi', 'addr'):
            raise SystemExit('operands.txt:%d: unknown kind %s' % (n, f[1]))
        t = rom_off(int(f[2][:2], 16), int(f[2][3:], 16))
        if a not in d.insn:
            raise SystemExit('operands.txt:%d: no instruction at %s' % (n, f[0]))
        ops[a] = (f[1], t)
        d.add_label(t, 'Data')
    return ops, ptrs


def load_symbols(path):
    syms = {'ram': {}}
    if not os.path.exists(path):
        return syms
    for line in open(path):
        line = line.split(';')[0].strip()
        if not line:
            continue
        loc, name = line.split()
        if ':' in loc:
            b, a = loc.split(':')
            b, a = int(b, 16), int(a, 16)
            if a >= 0x8000:
                syms['ram'][a] = name
            else:
                syms[rom_off(b, a)] = name
    return syms


def write_version_layouts(outdir):
    for key, files in sorted(VERSION_DATA.items()):
        with open(os.path.join(outdir, 'layout-{}.txt'.format(key)), 'w') as f:
            f.write('# Generated by tools/disasm.py from tools/versions/{}.asm: regions of\n'
                    '# baserom-{}.gbc that version uses in place of the original\n'.format(key, key))
            for name, (a, b) in sorted(VERSION_DATA[key].items()):
                f.write('bin {} {:06x} {:06x}\n'.format(name, a, b))


def write_layout(outdir, d, regions):
    """layout.txt: regions extract.py pulls from baserom.gbc.
    layout.mk: the files the build needs, and rgbgfx trim counts."""
    gfx, data = [], []
    with open(os.path.join(outdir, 'layout.txt'), 'w') as f:
        f.write('# Generated by tools/disasm.py: kind  name  rom_start  rom_end (exclusive)\n')
        for r in regions:
            f.write('{} {} {:06x} {:06x}\n'.format(r[2], d.ext_name(r), r[0], r[1]))
            (gfx if r[2] == 'gfx' else data).append(r)
    with open(os.path.join(outdir, 'layout.mk'), 'w') as f:
        f.write('# Generated by tools/disasm.py\n')
        f.write('GFX := \\\n' + ''.join('\tgfx/{}.2bpp \\\n'.format(d.ext_name(r)) for r in gfx) + '\n')
        f.write('DATA := \\\n' + ''.join('\tdata/{}.bin \\\n'.format(d.ext_name(r)) for r in data) + '\n')
        for key, files in sorted(VERSION_DATA.items()):
            f.write('DATA_{} := \\\n'.format(key) + ''.join(
                '\tdata/{}.bin \\\n'.format(n) for n in sorted(files)) + '\n')
            f.write('$(DATA_{0}): | .extracted-{0}\n'.format(key))
        for r in gfx:
            tiles = (r[1] - r[0]) // 16
            pad = (-tiles) % 16
            if pad:
                f.write('gfx/{}.2bpp: TRIM := {}\n'.format(d.ext_name(r), pad))


def main():
    rom = open(sys.argv[1], 'rb').read()
    outdir = sys.argv[2]
    here = os.path.dirname(os.path.abspath(__file__))
    syms = load_symbols(os.path.join(here, 'symbols.txt'))
    d = Disassembler(rom, syms)
    d.patches = load_patches(here)
    args = sys.argv[3:]
    gfx_path = None
    if '--gfx' in args:
        k = args.index('--gfx')
        gfx_path = args[k + 1]
        args = args[:k] + args[k + 2:]
    for path in args:
        import gzip
        opener = gzip.open if path.endswith('.gz') else open
        with opener(path, 'rb') as f:
            cdl = f.read()
        for i, v in enumerate(cdl[:len(rom)]):
            if v:
                d.executed[i] = 1
    entries = [(0x100, 'Jump'), (0x150, 'Jump')]
    entries += [(rom_off(b, a), 'Func') for b, a in CODE_ENTRIES]
    for v in (0x00, 0x08, 0x10, 0x18, 0x40, 0x48, 0x50, 0x58, 0x60):
        entries.append((v, 'Call'))
    d.analyze(entries)
    stats = None
    regions = None
    if gfx_path:
        import gzip
        opener = gzip.open if gfx_path.endswith('.gz') else open
        with opener(gfx_path, 'rb') as f:
            gmap = bytearray(f.read()[:len(rom)])
        import palettes
        import datamap
        add_datamap_tiles(rom, gmap)
        d.not_gfx = [(s, e) for s, e, _ in palettes.regions(rom)] + datamap_not_tiles()
        d.keep_in_source = [(rom_off(b, a), rom_off(b, a) + n * (3 if t == 'far' else 2))
                            for b, a, n, t in DATA_POINTER_TABLES]
        d.keep_in_source += [(s, e) for s, e, _ in datamap.pointer_tables(rom)]
        regions = d.compute_external(gmap)
    # pointers inside data: tables read by the code, and the decoders' formats
    for bank, addr, n, typ in DATA_POINTER_TABLES:
        size = 3 if typ == 'far' else 2
        base = rom_off(bank, addr)
        d.add_data_pointers([(base + size * i, typ) for i in range(n)])
    import progress
    for name in progress.DECODERS:
        mod = __import__(name)
        if hasattr(mod, 'pointers'):
            d.add_data_pointers(mod.pointers(rom))
        if hasattr(mod, 'pointer_labels'):
            taken = {v for k, v in d.symbols.items() if isinstance(k, int)}
            for off, n in mod.pointer_labels(rom).items():
                if off in d.labels and off not in d.symbols and n not in taken:
                    d.auto_names[off] = n
    d.add_home_table_refs()
    d.operands, op_ptrs = load_operands(here, d)
    if d.add_data_pointers(op_ptrs) != len(op_ptrs):
        raise SystemExit('operands.txt: a ptr entry is not a pointer in unclaimed data')
    d.compute_emittable()
    for a, (kind, t) in d.operands.items():
        if t not in d.emittable:
            raise SystemExit('operands.txt: %02x:%04x points into the middle of a line' % (off_bank(t), off_addr(t)))
    if regions is not None:
        write_layout(outdir, d, regions)
        write_version_layouts(outdir)
        readme = os.path.join(outdir, 'README.md')
        if os.path.exists(readme):
            import progress
            stats = progress.compute(d, regions)

    if os.environ.get('DISASM_DUMP'):
        # for tools that compare versions: what each byte is, and the labels
        import pickle
        with open(os.environ['DISASM_DUMP'], 'wb') as f:
            pickle.dump({'kind': bytes(d.kind), 'insn': {o: v[0] for o, v in d.insn.items()},
                         'labels': {o: d.label_name(o) for o in d.labels if o in d.emittable},
                         'units': dict(d.units),
                         'ramnames': {v: d.ram_label(v) for v in d.ram_refs | set(d.symbols.get('ram', {}))},
                         # (where, target, how) for every label use in the source
                         'refs': [(o, v[1], 'insn') for o, v in d.insn.items()
                                  if v[1] is not None and OPS[d.rom[o]][2] in
                                  ('jp', 'jpc', 'call', 'callc', 'jr', 'jrc')] +
                                 [(o, t, 'ptr') for o, t in d.ptr_refs.items()] +
                                 [(o, u[2], 'unit') for o, u in d.units.items() if u[1] in ('ptr', 'far')] +
                                 [(o, t, k) for o, (k, t) in d.operands.items()]}, f)
    os.makedirs(os.path.join(outdir, 'src'), exist_ok=True)
    bank_files = []
    for b in range(d.nbanks):
        fn = 'home.asm' if b == 0 else 'bank_{:02x}.asm'.format(b)
        lines = d.emit_bank(b)
        with open(os.path.join(outdir, 'src', fn), 'w') as f:
            f.write('; Generated by tools/disasm.py from Super Mario Bros. Deluxe (USA, Europe).\n')
            f.write('; Graphics and bulk data are INCBINed from files that `make` extracts\n')
            f.write('; from your own baserom.gbc (see layout.txt).\n')
            f.write('\n'.join(lines) + '\n')
        bank_files.append(fn)
    with open(os.path.join(outdir, 'src', 'ram.asm'), 'w') as f:
        f.write('; RAM addresses referenced by the code (auto-generated names)\n\n')
        f.write('\n'.join(d.emit_ram()) + '\n')

    if stats is not None:
        # RAM names are counted once the code has been written out, since
        # that is when the RAM references are collected.
        ram_names = d.symbols.get('ram', {})
        stats['ram'] = len(d.ram_refs)
        stats['ram_named'] = sum(1 for v in d.ram_refs if v in ram_names)
        progress.update_readme(readme, stats)
        print('progress: labelled {:.1f}%, named {:.1f}%, RAM {:.1f}%, decoded {:.1f}%'.format(
            progress.pct(stats['known'], stats['rom']),
            progress.pct(stats['named'], stats['routines']),
            progress.pct(stats['ram_named'], stats['ram']),
            progress.pct(stats['data_decoded'], stats['data'])))

    code = sum(1 for k in d.kind if k in (CODE, CODE_CONT))
    data = sum(1 for k in d.kind if k == DATA)
    print('code bytes: {} ({:.1f}%), table bytes: {}, labels: {}'.format(
        code, 100.0 * code / len(rom), data, len(d.labels)))
    per = defaultdict(int)
    for i, k in enumerate(d.kind):
        if k in (CODE, CODE_CONT):
            per[off_bank(i)] += 1
    print(' '.join('{:02x}:{}'.format(b, per[b]) for b in range(d.nbanks)))


if __name__ == '__main__':
    main()
