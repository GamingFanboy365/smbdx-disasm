#!/usr/bin/env python3
"""Super Mario Bros. Deluxe (GBC) music and sound effect decoder.

usage:
  python3 music.py ROM list             every song id: header, channels, length
  python3 music.py ROM dump ID          readable listing of one song (ID in hex, e.g. 62)
  python3 music.py ROM ranges           ROM byte ranges read as music/SFX data:
                                        start end(exclusive) label, hex file offsets
  python3 music.py ROM sfx [ID|Q:ID...] sound effects, run through the ROM's own
                                        effect code; per-frame register writes
                                        (Q = queue 1-3, e.g. 3:45)
  python3 music.py ROM verify           run every song through the ROM's own engine
                                        code and compare the bytes it reads with
                                        what the static decoder reports

Music: bank $1d (engine and all song data).  Sound effects: bank $1f.
Python 3 standard library only; reads nothing but the ROM.
"""
import math
import signal
import sys

MUSIC_BANK = 0x1D
SFX_BANK = 0x1F

# --- engine addresses (bank $1d) ---------------------------------------------
SOUND_ENGINE_FRAME = 0x4006      # 1d:4006, called once per frame
UPDATE_NOISE_HIT_ON = 0x408B     # 4 NR41-44 bytes + timer, music noise note $ff
MUSIC_HEADER_POINTERS = 0x40A2   # word per song id $41-$7f (index id - $41)
HURRY_FLAGS = 0x421A             # byte per song id $62-$7f: keeps the hurry tempo
PANNING_INIT = 0x4267            # first 6 bytes copied to wDE55.. on every start
VIBRATO_TABLE = 0x4BD2           # 20 big-endian words added to the frequency
NOTE_FREQS = 0x4C2F              # word per note byte (NR13, NR14)
NOISE_DRUMS = 0x4CC1             # 5 bytes at drums + note byte
HURRY_LEN_DEFAULT = 0x4D08
HURRY_LEN_68_7E = 0x4D17
HURRY_LEN_65 = 0x4D80
DEFAULT_LENGTHS = 0x4D62
SONG62_LISTS = 0x5132            # used by the $71 "hurry" resume code
SONG62_WAVE = 0x557F

# --- SFX engine (bank $1f) -----------------------------------------------------
INIT_SOUND = 0x4000
SFX_ENGINE_FRAME = 0x4006
STOP_MUSIC_AND_SFX = 0x68FB

# WRAM
W_MUSIC_REQUEST = 0xDE68
W_MUSIC_PLAYING = 0xDE69
W_SFX_QUEUE = {1: 0xDE60, 2: 0xDE70, 3: 0xDE78}
W_SFX_PLAYING = {1: 0xDE61, 2: 0xDE71, 3: 0xDE79}

FIRST_SONG, LAST_SONG = 0x62, 0x7F

# Names only where the requesting code makes the use clear (see music.md).
SONG_NAMES = {
    0x62: 'overworld (area types 0/3/5)',
    0x63: 'underground (area type 1)',
    0x64: 'flagpole / course clear',
    0x65: 'starman (also coin-heaven areas)',
    0x66: 'underwater (area type 2)',
    0x67: 'player death',
    0x68: 'castle (area type 4; VS race courses 4, 8)',
    0x69: 'game over',
    0x6a: 'world 8 castle end (princess)',
    0x6b: 'castle clear (Bowser defeated)',
    0x6c: 'Super Players title',
    0x6d: 'album',
    0x6e: 'congratulations screen',
    0x6f: 'ending scene',
    0x70: 'Challenge miss screen',
    0x71: 'hurry up (time 100)',
    0x72: 'pipe intro scene',
    0x73: 'Toy Box sub-menu (A pressed)',
    0x74: 'Challenge results (A pressed)',
    0x75: 'file select / Toy Box / Challenge menu',
    0x76: 'title screen',
    0x77: 'name entry / printing',
    0x78: 'Challenge results screen',
    0x79: 'VS result 0 / fortune result 4',
    0x7a: 'VS result 3 (win tally)',
    0x7b: 'VS result 1 / fortune result 0',
    0x7c: 'VS course select',
    0x7d: 'main menu / IR trade / calendar',
    0x7e: 'VS race course',
    0x7f: 'fortune teller / Mystery Room',
}

CH_NAMES = {1: 'square 1', 2: 'square 2', 3: 'wave', 4: 'noise'}
NOTE_NAMES = ['C', 'C#', 'D', 'D#', 'E', 'F', 'F#', 'G', 'G#', 'A', 'A#', 'B']


class Rom:
    def __init__(self, data):
        self.data = data

    def off(self, bank, addr):
        if addr < 0x4000:
            return addr
        return bank * 0x4000 + (addr - 0x4000)

    def byte(self, bank, addr):
        return self.data[self.off(bank, addr)]

    def word(self, bank, addr):
        return self.byte(bank, addr) | self.byte(bank, addr + 1) << 8


def freq_name(freq, wave=False):
    """Note name for an 11-bit GB frequency (wave channel: one octave lower)."""
    freq &= 0x7FF
    if freq >= 2048:
        return '?'
    hz = (65536 if wave else 131072) / (2048 - freq)
    n = 12 * math.log2(hz / 440.0) + 69
    r = round(n)
    cents = (n - r) * 100
    s = '%s%d' % (NOTE_NAMES[r % 12], r // 12 - 1)
    if abs(cents) > 30:
        s += '%+dc' % cents
    return s


# =============================================================================
# SM83 interpreter: just enough of a Game Boy to run the sound code.
# Data reads from ROM (not opcode/operand fetches) are recorded.
# =============================================================================
class CPU:
    def __init__(self, rom):
        self.rom = rom.data
        self.bank = 1
        self.mem = bytearray(0x10000)
        self.r = [0] * 8          # b c d e h l (unused) a
        self.f = 0
        self.sp = 0xFFFE
        self.pc = 0
        self.reads = {}           # rom offset -> count
        self.table_ptrs = set()   # rom offsets of words read by SoundTablePointer
        self.recording = True
        self.io = []              # (addr, value) writes to $ff10-$ff3f
        self.halted = False

    # memory --------------------------------------------------------------
    def rd(self, a):
        if a < 0x8000:
            off = a if a < 0x4000 else self.bank * 0x4000 + a - 0x4000
            if self.recording:
                self.reads[off] = self.reads.get(off, 0) + 1
                if self.pc == SOUND_TABLE_POINTER_READ + 1 and self.bank == SFX_BANK:
                    self.table_ptrs.add(off)
            return self.rom[off]
        return self.mem[a]

    def wr(self, a, v):
        v &= 0xFF
        if a < 0x8000:
            if 0x2000 <= a < 0x3000:
                self.bank = v
            return
        self.mem[a] = v
        if 0xFF10 <= a < 0xFF40:
            self.io.append((a, v))

    def fetch(self):
        pc = self.pc
        if pc < 0x4000:
            v = self.rom[pc]
        elif pc < 0x8000:
            v = self.rom[self.bank * 0x4000 + pc - 0x4000]
        else:
            v = self.mem[pc]
        self.pc = (pc + 1) & 0xFFFF
        return v

    def fetch16(self):
        lo = self.fetch()
        return lo | self.fetch() << 8

    def push(self, v):
        self.sp = (self.sp - 2) & 0xFFFF
        self.mem[self.sp] = v & 0xFF
        self.mem[(self.sp + 1) & 0xFFFF] = v >> 8

    def pop(self):
        v = self.mem[self.sp] | self.mem[(self.sp + 1) & 0xFFFF] << 8
        self.sp = (self.sp + 2) & 0xFFFF
        return v

    # registers -------------------------------------------------------------
    def hl(self):
        return self.r[4] << 8 | self.r[5]

    def set_hl(self, v):
        self.r[4] = (v >> 8) & 0xFF
        self.r[5] = v & 0xFF

    def get8(self, i):
        if i == 6:
            return self.rd(self.hl())
        return self.r[i]

    def set8(self, i, v):
        if i == 6:
            self.wr(self.hl(), v)
        else:
            self.r[i] = v & 0xFF

    def get16(self, i):  # bc de hl sp
        if i == 3:
            return self.sp
        return self.r[2 * i] << 8 | self.r[2 * i + 1]

    def set16(self, i, v):
        v &= 0xFFFF
        if i == 3:
            self.sp = v
        else:
            self.r[2 * i] = v >> 8
            self.r[2 * i + 1] = v & 0xFF

    def cond(self, cc):
        f = self.f
        if cc == 0:
            return not f & 0x80
        if cc == 1:
            return bool(f & 0x80)
        if cc == 2:
            return not f & 0x10
        return bool(f & 0x10)

    # ALU -------------------------------------------------------------------
    def alu(self, op, v):
        a = self.r[7]
        c = 1 if self.f & 0x10 else 0
        if op == 0 or op == 1:          # add / adc
            cy = c if op == 1 else 0
            res = a + v + cy
            f = (0x20 if (a & 0xF) + (v & 0xF) + cy > 0xF else 0) | (0x10 if res > 0xFF else 0)
            res &= 0xFF
            self.r[7] = res
        elif op in (2, 3, 7):           # sub / sbc / cp
            cy = c if op == 3 else 0
            res = a - v - cy
            f = 0x40 | (0x20 if (a & 0xF) < (v & 0xF) + cy else 0) | (0x10 if res < 0 else 0)
            res &= 0xFF
            if op != 7:
                self.r[7] = res
        elif op == 4:
            res = a & v
            f = 0x20
            self.r[7] = res
        elif op == 5:
            res = a ^ v
            f = 0
            self.r[7] = res
        else:
            res = a | v
            f = 0
            self.r[7] = res
        if res == 0:
            f |= 0x80
        self.f = f

    def cb(self):
        op = self.fetch()
        i = op & 7
        v = self.get8(i)
        g = op >> 6
        if g == 0:
            k = (op >> 3) & 7
            c = 1 if self.f & 0x10 else 0
            if k == 0:
                co = v >> 7
                v = ((v << 1) | co) & 0xFF
            elif k == 1:
                co = v & 1
                v = (v >> 1) | (co << 7)
            elif k == 2:
                co = v >> 7
                v = ((v << 1) | c) & 0xFF
            elif k == 3:
                co = v & 1
                v = (v >> 1) | (c << 7)
            elif k == 4:
                co = v >> 7
                v = (v << 1) & 0xFF
            elif k == 5:
                co = v & 1
                v = (v >> 1) | (v & 0x80)
            elif k == 6:
                co = 0
                v = ((v << 4) | (v >> 4)) & 0xFF
            else:
                co = v & 1
                v >>= 1
            self.f = (0x80 if v == 0 else 0) | (0x10 if co else 0)
            self.set8(i, v)
        elif g == 1:
            bit = (op >> 3) & 7
            self.f = (self.f & 0x10) | 0x20 | (0 if v >> bit & 1 else 0x80)
        elif g == 2:
            self.set8(i, v & ~(1 << ((op >> 3) & 7)))
        else:
            self.set8(i, v | (1 << ((op >> 3) & 7)))

    def step(self):
        op = self.fetch()
        r = self.r
        if 0x40 <= op < 0x80:
            if op == 0x76:
                self.halted = True
                return
            self.set8((op >> 3) & 7, self.get8(op & 7))
            return
        if 0x80 <= op < 0xC0:
            self.alu((op >> 3) & 7, self.get8(op & 7))
            return
        x = op >> 6
        y = (op >> 3) & 7
        z = op & 7
        if x == 0:
            if z == 0:
                if op == 0x00:
                    return
                if op == 0x08:
                    a = self.fetch16()
                    self.wr(a, self.sp & 0xFF)
                    self.wr(a + 1, self.sp >> 8)
                    return
                if op == 0x10:
                    self.fetch()
                    return
                e = self.fetch()
                if e > 127:
                    e -= 256
                if op == 0x18 or self.cond(y - 4):
                    self.pc = (self.pc + e) & 0xFFFF
                return
            if z == 1:
                if y & 1:
                    hl = self.hl()
                    v = self.get16(y >> 1)
                    s = hl + v
                    self.f = (self.f & 0x80) | (0x20 if (hl & 0xFFF) + (v & 0xFFF) > 0xFFF else 0) | (0x10 if s > 0xFFFF else 0)
                    self.set_hl(s)
                else:
                    self.set16(y >> 1, self.fetch16())
                return
            if z == 2:
                p = y >> 1
                if p == 0:
                    a = self.get16(0)
                elif p == 1:
                    a = self.get16(1)
                else:
                    a = self.hl()
                    self.set_hl(a + 1 if p == 2 else a - 1)
                if y & 1:
                    r[7] = self.rd(a)
                else:
                    self.wr(a, r[7])
                return
            if z == 3:
                v = self.get16(y >> 1)
                self.set16(y >> 1, v - 1 if y & 1 else v + 1)
                return
            if z == 4 or z == 5:
                v = self.get8(y)
                if z == 4:
                    n = (v + 1) & 0xFF
                    self.f = (self.f & 0x10) | (0x80 if n == 0 else 0) | (0x20 if (v & 0xF) == 0xF else 0)
                else:
                    n = (v - 1) & 0xFF
                    self.f = (self.f & 0x10) | 0x40 | (0x80 if n == 0 else 0) | (0x20 if (v & 0xF) == 0 else 0)
                self.set8(y, n)
                return
            if z == 6:
                self.set8(y, self.fetch())
                return
            # z == 7
            a = r[7]
            c = 1 if self.f & 0x10 else 0
            if y == 0:
                co = a >> 7
                r[7] = ((a << 1) | co) & 0xFF
                self.f = co << 4
            elif y == 1:
                co = a & 1
                r[7] = (a >> 1) | (co << 7)
                self.f = co << 4
            elif y == 2:
                co = a >> 7
                r[7] = ((a << 1) | c) & 0xFF
                self.f = co << 4
            elif y == 3:
                co = a & 1
                r[7] = (a >> 1) | (c << 7)
                self.f = co << 4
            elif y == 4:  # daa
                f = self.f
                if not f & 0x40:
                    if f & 0x10 or a > 0x99:
                        a += 0x60
                        f |= 0x10
                    if f & 0x20 or (a & 0xF) > 9:
                        a += 6
                else:
                    if f & 0x10:
                        a -= 0x60
                    if f & 0x20:
                        a -= 6
                a &= 0xFF
                r[7] = a
                self.f = (f & 0x50) | (0x80 if a == 0 else 0)
            elif y == 5:
                r[7] = a ^ 0xFF
                self.f |= 0x60
            elif y == 6:
                self.f = (self.f & 0x80) | 0x10
            else:
                self.f = (self.f & 0x80) | (0 if self.f & 0x10 else 0x10)
            return
        # x == 3
        if z == 0:
            if y < 4:
                if self.cond(y):
                    self.pc = self.pop()
            elif y == 4:
                self.wr(0xFF00 + self.fetch(), r[7])
            elif y == 6:
                r[7] = self.rd(0xFF00 + self.fetch())
            else:
                e = self.fetch()
                if e > 127:
                    e -= 256
                sp = self.sp
                self.f = (0x20 if (sp & 0xF) + (e & 0xF) > 0xF else 0) | (0x10 if (sp & 0xFF) + (e & 0xFF) > 0xFF else 0)
                if y == 5:
                    self.sp = (sp + e) & 0xFFFF
                else:
                    self.set_hl(sp + e)
            return
        if z == 1:
            if y & 1 == 0:
                v = self.pop()
                p = y >> 1
                if p == 3:
                    r[7] = v >> 8
                    self.f = v & 0xF0
                else:
                    self.set16(p, v)
            elif y == 1:
                self.pc = self.pop()
            elif y == 3:
                self.pc = self.pop()
            elif y == 5:
                self.pc = self.hl()
            elif y == 7:
                self.sp = self.hl()
            return
        if z == 2:
            if y < 4:
                a = self.fetch16()
                if self.cond(y):
                    self.pc = a
            elif y == 4:
                self.wr(0xFF00 + r[1], r[7])
            elif y == 6:
                r[7] = self.rd(0xFF00 + r[1])
            elif y == 5:
                self.wr(self.fetch16(), r[7])
            else:
                r[7] = self.rd(self.fetch16())
            return
        if z == 3:
            if y == 0:
                self.pc = self.fetch16()
            elif y == 1:
                self.cb()
            return  # di / ei
        if z == 4:
            a = self.fetch16()
            if self.cond(y):
                self.push(self.pc)
                self.pc = a
            return
        if z == 5:
            if y & 1 == 0:
                p = y >> 1
                if p == 3:
                    self.push(r[7] << 8 | self.f)
                else:
                    self.push(self.get16(p))
            else:
                a = self.fetch16()
                self.push(self.pc)
                self.pc = a
            return
        if z == 6:
            self.alu(y, self.fetch())
            return
        self.push(self.pc)
        self.pc = y * 8

    def call(self, bank, addr, limit=2000000):
        self.bank = bank
        self.sp = 0xFFF0
        self.push(0x0000)
        self.pc = addr
        n = 0
        while self.pc != 0x0000:
            self.step()
            n += 1
            if n > limit or self.halted:
                raise RuntimeError('runaway at %02x:%04x' % (self.bank, self.pc))


class SoundMachine:
    """The ROM's sound code driven the way the game's UpdateSound does."""

    def __init__(self, rom):
        self.cpu = CPU(rom)
        self.cpu.recording = False
        self.cpu.call(SFX_BANK, INIT_SOUND)
        self.cpu.recording = True
        self.cpu.reads.clear()

    def frame(self):
        """One UpdateSound; returns the register writes of the SFX engine."""
        c = self.cpu
        c.io = []
        c.call(MUSIC_BANK, SOUND_ENGINE_FRAME)
        c.io = []
        c.call(SFX_BANK, SFX_ENGINE_FRAME)
        return c.io


# =============================================================================
# Static music decoder
# =============================================================================
class Op:
    __slots__ = ('addr', 'size', 'kind', 'args')

    def __init__(self, addr, size, kind, args=()):
        self.addr = addr
        self.size = size
        self.kind = kind
        self.args = args


def parse_section(rom, addr):
    """Decode one section byte stream (ends with $00) the way UpdateMusic reads it."""
    ops = []
    a = addr
    while True:
        b = rom.byte(MUSIC_BANK, a)
        if b == 0x00:
            ops.append(Op(a, 1, 'end'))
            return ops
        if b == 0x97:
            ops.append(Op(a, 1, 'bend_on'))
            a += 1
        elif b == 0x98:
            ops.append(Op(a, 1, 'bend_off'))
            a += 1
        elif b in (0x99, 0x9A, 0x9B):
            kind = {0x99: 'rest_env', 0x9A: 'volume', 0x9B: 'loop'}[b]
            ops.append(Op(a, 2, kind, (rom.byte(MUSIC_BANK, a + 1),)))
            a += 2
        elif b == 0x9C:
            ops.append(Op(a, 1, 'loop_end'))
            a += 1
        elif b == 0x9D:
            ops.append(Op(a, 4, 'instr', tuple(rom.byte(MUSIC_BANK, a + i) for i in (1, 2, 3))))
            a += 4
        elif b & 0xF0 == 0xA0:
            # a length byte is always followed directly by a note byte
            ops.append(Op(a, 2, 'note', (rom.byte(MUSIC_BANK, a + 1), b & 0x0F)))
            a += 2
        else:
            ops.append(Op(a, 1, 'note', (b, None)))
            a += 1
        if a - addr > 0x2000:
            raise ValueError('section at %04x does not end' % addr)


class Song:
    def __init__(self, rom, sid):
        self.rom = rom
        self.id = sid
        self.hdr_ptr_addr = MUSIC_HEADER_POINTERS + 2 * (sid - 0x41)
        self.header = rom.word(MUSIC_BANK, self.hdr_ptr_addr)
        h = self.header
        t = rom.byte(MUSIC_BANK, h)
        self.transpose = t - 256 if t > 127 else t
        self.len_table = rom.word(MUSIC_BANK, h + 1)
        self.lists = [rom.word(MUSIC_BANK, h + 3 + 2 * i) for i in range(4)]
        self.hurry_flag = None if sid == 0x71 else rom.byte(MUSIC_BANK, HURRY_FLAGS + sid - 0x62)
        # length table used while wDED0 (set by $71) is on
        if sid == 0x71 or self.hurry_flag:
            self.hurry_table = {0x68: HURRY_LEN_68_7E, 0x7E: HURRY_LEN_68_7E,
                                0x65: HURRY_LEN_65}.get(sid, HURRY_LEN_DEFAULT)
        else:
            self.hurry_table = None
        # $71 starts with wDED0 = 1, so its own table is never used
        self.eff_table = self.hurry_table if sid == 0x71 else self.len_table
        self.channels = [ChannelWalk(self, ch) for ch in range(1, 5)]
        self.simulate()

    def active(self):
        return [c for c in self.channels if c.active]

    def simulate(self):
        """Second pass: replay every channel over a horizon long enough to see
        every state, recording the ROM bytes the engine reads."""
        act = self.active()
        ends = [(c.end_time, c.ch) for c in act if c.end_time is not None]
        if ends:
            self.stop = min(ends)            # (frame, channel) that stops the song
            horizon = self.stop[0]
        else:
            self.stop = None
            starts = [c.loop_start or 0 for c in act]
            lens = [c.loop_len for c in act if c.loop_len]
            per = 1
            for x in lens:
                per = per * x // math.gcd(per, x)
            horizon = max(starts) + min(per, 400000) + 2 * max(lens or [0]) + 1
        self.horizon = horizon
        for c in act:
            c.replay(horizon, self.stop)
        # square 2's envelope table is also read one frame late (index = note
        # length) by square 1's update, when square 1 is mid-note on that frame
        c1, c2 = self.channels[0], self.channels[1]
        if c1.active and c2.active:
            busy = c1.midnote_frames(horizon)
            for t0, ln, ptr in c2.env_notes:
                f = t0 + ln
                if ln < 0x30 and f < horizon and busy[f]:
                    if self.stop is None or (f, 1) < self.stop:
                        c2.mark(ptr + ln, 1, 'envelope table')


class ChannelWalk:
    """Follow one channel's section list and sections like the engine does."""

    def __init__(self, song, ch):
        self.song = song
        self.ch = ch
        self.rom = song.rom
        self.list_addr = song.lists[ch - 1]
        self.active = (self.list_addr >> 8) != 0
        self.reads = {}
        self.entries = []          # (entry addr, kind, value)
        self.sections = []         # section addresses in first-seen order
        self.end_time = None       # frame at which a $0000 entry is read (song stops)
        self.loop_start = None     # frame at which the looped part starts
        self.loop_len = None
        self.loop_silent = False
        self.last_sound = 0        # end of the last non-rest note of the first pass
        self.warnings = []
        self.notes = []            # replay: (t, length, note byte)
        self.env_notes = []        # replay: square notes with an envelope table
        self.entry_len = {}        # section -> note lengths in force when entered
        if self.active:
            self.first_pass()

    def mark(self, addr, n, label):
        for i in range(n):
            self.reads.setdefault(addr + i, label)

    def tables(self):
        s = self.song
        t = [s.eff_table]
        if s.hurry_table and s.hurry_table != s.eff_table:
            t.append(s.hurry_table)
        return t

    def run(self, on_entry, on_op, stop_check):
        """Generic walk: section list + sections, with the engine's rules.
        on_entry(pos, kind, value); on_op(op, t, state) -> duration; stop_check(t, pos, state)."""
        rom = self.rom
        st = {'len': None, 'env': None, 'duty': None, 'wave': None, 'loop_addr': None,
              'loop_count': 0}
        pos = self.list_addr
        t = 0
        sec = rom.word(MUSIC_BANK, pos)          # first entry taken unchecked
        on_entry(pos, 'section', sec, t)
        steps = 0
        while True:
            steps += 1
            if steps > 200000:
                self.warnings.append('walk did not settle')
                return t
            if stop_check(t, pos, st):
                return t
            ops = parse_section(rom, sec)
            index = {op.addr: i for i, op in enumerate(ops)}
            i = 0
            guard = 0
            while True:
                guard += 1
                if guard > 100000:
                    self.warnings.append('runaway loop in %04x' % sec)
                    break
                op = ops[i]
                k = op.kind
                d = on_op(op, t, st, sec)
                if d is None:
                    return t
                if k == 'end':
                    break
                if k == 'instr':
                    lo, hi, duty = op.args
                    if self.ch == 3:
                        st['wave'] = hi << 8 | lo
                    else:
                        st['env'] = (lo, hi)
                    st['duty'] = duty
                elif k == 'loop':
                    if st['loop_count'] & 0x7F:
                        self.warnings.append('loop started inside a loop at %04x' % op.addr)
                    st['loop_addr'] = op.addr + 2
                    st['loop_count'] = op.args[0] if op.args[0] else 0x80
                elif k == 'loop_end':
                    st['loop_count'] = (st['loop_count'] - 1) & 0xFF
                    if st['loop_count'] & 0x7F:
                        i = index[st['loop_addr']]
                        continue
                elif k == 'note':
                    n, li = op.args
                    if li is not None:
                        st['len'] = rom.byte(MUSIC_BANK, self.song.eff_table + li)
                    ln = st['len'] or 256
                    t += ln
                i += 1
            # end of section: next list entry
            pos += 2
            while True:
                w = rom.word(MUSIC_BANK, pos)
                if w >> 8 == 0:
                    on_entry(pos, 'end', w, t)
                    return t
                if w >> 8 == 0xFF:
                    target = rom.word(MUSIC_BANK, pos + 2)
                    if on_entry(pos, 'jump', target, t) is False:
                        return t
                    pos = target
                    continue
                on_entry(pos, 'section', w, t)
                sec = w
                break

    def first_pass(self):
        seen_entries = set()
        first_time_at = {}
        visited = set()
        info = {'first': True, 'last_sound': 0, 'loop_sound': False}

        def on_entry(pos, kind, val, t):
            if pos not in seen_entries:
                seen_entries.add(pos)
                self.entries.append((pos, kind, val))
            if kind == 'section':
                if val not in self.sections:
                    self.sections.append(val)
                info['pending'] = val
                if info['first']:
                    first_time_at.setdefault(pos, t)
            elif kind == 'end' and info['first']:
                self.end_time = t
            elif kind == 'jump' and info['first'] and val in first_time_at:
                self.loop_start = first_time_at[val]
                self.loop_len = t - self.loop_start
                info['first'] = False

        def on_op(op, t, st, sec):
            if info.get('pending') == sec:
                self.entry_len.setdefault(sec, set()).add(st['len'])
                info['pending'] = None
            if op.kind == 'note' and info['first']:
                n = op.args[0]
                if n != 0x01 and not (self.ch == 4 and n == 0x01):
                    if t >= (self.loop_start or 0):
                        pass
                    info['last_sound'] = t
                    info['sound_notes'] = info.get('sound_notes', []) + [t]
            return 0

        def stop_check(t, pos, st):
            key = (pos, st['len'], st['env'], st['duty'], st['wave'])
            if key in visited:
                return True
            visited.add(key)
            return False

        self.run(on_entry, on_op, stop_check)
        sounds = info.get('sound_notes', [])
        self.last_sound = max(sounds) if sounds else 0
        if self.loop_len:
            ls = self.loop_start
            self.loop_silent = not any(ls <= x < ls + self.loop_len for x in sounds)

    def replay(self, horizon, stop):
        """Walk again up to the horizon, marking each byte the engine reads."""
        song = self.song
        ch = self.ch
        tables = self.tables()

        def ok(frame, chorder=None):
            if stop is None:
                return frame < horizon
            return (frame, chorder if chorder is not None else ch) <= stop

        def on_entry(pos, kind, val, t):
            if not ok(t):
                return False
            self.mark(pos, 2, 'list')
            if kind == 'jump':
                self.mark(pos + 2, 2, 'list')
            return None

        def on_op(op, t, st, sec):
            if not ok(t):
                return None
            self.mark(op.addr, op.size, 'section %04x' % sec)
            if op.kind == 'instr' and ch == 3:
                lo, hi, duty = op.args
                self.mark(hi << 8 | lo, 16, 'wave pattern')
            if op.kind != 'note':
                return 0
            n, li = op.args
            if li is not None:
                for tab in tables:
                    self.mark(tab + li, 1, 'length table %04x' % tab)
            ln = st['len'] if li is None else self.rom.byte(MUSIC_BANK, song.eff_table + li)
            if ln is None and 'no length' not in ' '.join(self.warnings):
                self.warnings.append('no length before the first note: uses the previous song\'s')
            ln = ln or 256
            self.notes.append((t, ln, n))
            self.note_reads(n, ln, st, t, ok)
            return 0

        def stop_check(t, pos, st):
            return not ok(t)

        self.run(on_entry, on_op, stop_check)

    def midnote_frames(self, horizon):
        busy = bytearray(horizon + 1)
        for t, ln, n in self.notes:
            if n == 0x01:
                continue
            for f in range(t + 1, min(t + ln, horizon + 1)):
                busy[f] = 1
        return busy

    def note_reads(self, n, ln, st, t, ok):
        ch = self.ch
        song = self.song
        if ch == 4:
            if n == 0xFF:
                self.mark(UPDATE_NOISE_HIT_ON, 5, 'noise hit regs')
            else:
                self.mark(NOISE_DRUMS + n, 5, 'noise drum')
                if self.rom.byte(MUSIC_BANK, NOISE_DRUMS + n + 1):
                    self.warnings.append('drum %02x uses an envelope pointer' % n)
            return
        env = st['env']
        if ch in (1, 2) and env and env[1]:
            # 48ff reads table[0] for notes and rests alike
            ptr = env[1] << 8 | env[0]
            self.mark(ptr, 1, 'envelope table')
            if n != 0x01:
                for k in range(1, min(ln, 0x30)):
                    if ok(t + k):
                        self.mark(ptr + k, 1, 'envelope table')
                if ch == 2:
                    self.env_notes.append((t, ln, ptr))
        if n == 0x01:
            return
        idx = (n + song.transpose) & 0xFFFF
        self.mark(NOTE_FREQS + idx, 2, 'note frequencies')
        fx = (st['duty'] or 0) & 0x0F
        if fx in (1, 2):
            v = 0x10 if fx == 2 else 0x00
            on = False
            for k in range(1, ln):
                v += 1
                if v == 0x19:
                    on = True
                elif v == 0x2D:
                    v = 0x19
                if on and ok(t + k):
                    self.mark(VIBRATO_TABLE + 2 * (v - 0x19), 2, 'vibrato table')


# --- formatting ---------------------------------------------------------------
def note_text(song, ch, n):
    rom = song.rom
    if ch == 4:
        if n == 0xFF:
            return 'HIT'
        if n == 0x01:
            return 'drum01(silent)'
        return 'drum%02x' % n
    if n == 0x01:
        return 'rest'
    idx = n + song.transpose
    freq = rom.word(MUSIC_BANK, NOTE_FREQS + idx)
    return freq_name(freq, wave=(ch == 3))


def instr_text(ch, args):
    lo, hi, c = args
    fx = c & 0x0F
    fxs = {0: '', 1: ' vibrato(after 24f)', 2: ' vibrato(after 8f)'}.get(fx, ' detune(-1)')
    if ch == 3:
        lvl = {0: 'mute', 1: '100%', 2: '50%', 3: '25%'}[(c >> 5) & 3]
        s = 'WAVE pattern=%04x level=%s' % (hi << 8 | lo, lvl)
        if c & 0x80:
            s += ' staccato(50%% with 6f left)'
        return s + fxs
    if ch == 4:
        return 'INSTR %02x %02x %02x (overwritten by every drum)' % (lo, hi, c)
    duty = ['12.5%', '25%', '50%', '75%'][c >> 6]
    if hi:
        env = 'env_table=%04x' % (hi << 8 | lo)
    else:
        env = 'env=%02x(vol %d %s %d)' % (lo, lo >> 4, 'up' if lo & 8 else 'down', lo & 7)
    return 'INSTR %s duty=%s%s' % (env, duty, fxs)


def song_name(sid):
    return SONG_NAMES.get(sid, 'song $%02x' % sid)


def fmt_frames(t):
    return '%d frames (%.1f s)' % (t, t / 59.73)


def song_summary(song):
    act = song.active()
    ends = [c.end_time for c in act if c.end_time is not None]
    if ends:
        return 'ends after %s' % fmt_frames(min(ends))
    loops = [(c.loop_start, c.loop_len) for c in act if c.loop_len]
    if loops and all(c.loop_silent for c in act):
        snd = max(c.loop_start for c in act)
        return 'jingle: %d frames (%.1f s), then loops silence' % (snd, snd / 59.73)
    if loops:
        intro = max(l[0] for l in loops)
        per = max(l[1] for l in loops)
        return 'loops: intro %d + loop %d frames (%.1f s)' % (intro, per, (intro + per) / 59.73)
    return '?'


def cmd_list(rom):
    print('id   header   rom      ch  tr   lengths  length                                    name')
    for sid in range(FIRST_SONG, LAST_SONG + 1):
        s = Song(rom, sid)
        chs = ''.join(str(c.ch) if c.active else '-' for c in s.channels)
        print('$%02x  1d:%04x  %06x  %s %+4d  %04x%s  %-40s  %s' % (
            sid, s.header, rom.off(MUSIC_BANK, s.header), chs, s.transpose, s.eff_table,
            '*' if s.hurry_table and sid != 0x71 else ' ', song_summary(s), song_name(sid)))
    print('(* = switches to a faster length table after the hurry jingle $71)')


def cmd_dump(rom, sid):
    s = Song(rom, sid)
    print('song $%02x  %s' % (sid, song_name(sid)))
    print('  header 1d:%04x (rom %06x), pointer at 1d:%04x' % (s.header, rom.off(MUSIC_BANK, s.header), s.hdr_ptr_addr))
    print('  transpose %+d (note bytes %+d = %+d semitones)' % (s.transpose, s.transpose, s.transpose // 2))
    print('  length table 1d:%04x: %s' % (s.len_table, ' '.join(
        '%x=%d' % (i, rom.byte(MUSIC_BANK, s.len_table + i)) for i in range(15))))
    if sid == 0x71:
        print('  (never used: $71 always runs with the hurry table 1d:%04x)' % s.hurry_table)
    elif s.hurry_table:
        print('  hurry table 1d:%04x (after jingle $71): %s' % (s.hurry_table, ' '.join(
            '%x=%d' % (i, rom.byte(MUSIC_BANK, s.hurry_table + i)) for i in range(15))))
    print('  %s' % song_summary(s))
    if sid == 0x71:
        print('  at its end the engine resumes song $62 just after the section that was playing'
              ' (or restarts the previous song)')
    for c in s.channels:
        print()
        if not c.active:
            print('channel %d (%s): unused' % (c.ch, CH_NAMES[c.ch]))
            continue
        print('channel %d (%s): section list 1d:%04x' % (c.ch, CH_NAMES[c.ch], c.list_addr))
        if c.end_time is not None:
            print('  stops the song after %s' % fmt_frames(c.end_time))
        elif c.loop_len is not None:
            print('  first pass: intro %d frames, then loops every %d frames' % (c.loop_start, c.loop_len))
        for w in c.warnings:
            print('  WARNING: %s' % w)
        for a, kind, v in sorted(c.entries):
            if kind == 'section':
                print('  1d:%04x  section %04x' % (a, v))
            elif kind == 'jump':
                print('  1d:%04x  ffff %04x  -> jump to list entry 1d:%04x' % (a, v, v))
            else:
                print('  1d:%04x  %04x  end of song' % (a, v))
        tables = [s.eff_table]
        for sec in c.sections:
            print('  section 1d:%04x:' % sec)
            depth = 0
            el = set(x for x in c.entry_len.get(sec, ()) if x is not None)
            curlen = next(iter(el)) if len(el) == 1 else None
            ops = parse_section(rom, sec)
            first_note = next((o for o in ops if o.kind == 'note'), None)
            if len(el) > 1 and first_note is not None and first_note.args[1] is None:
                print('    (entered with different note lengths: %s)' % sorted(el))
            for op in ops:
                raw = ' '.join('%02x' % rom.byte(MUSIC_BANK, op.addr + i) for i in range(op.size))
                ind = '    ' + '  ' * depth
                k = op.kind
                if k == 'note':
                    n, li = op.args
                    if li is not None:
                        curlen = rom.byte(MUSIC_BANK, s.eff_table + li)
                    lt = '%s' % curlen if curlen is not None else '?'
                    txt = '%-8s %s' % (note_text(s, c.ch, n), lt)
                elif k == 'end':
                    txt = 'END'
                elif k == 'instr':
                    txt = instr_text(c.ch, op.args)
                elif k == 'loop':
                    txt = 'LOOP %d {' % op.args[0]
                elif k == 'loop_end':
                    depth = max(0, depth - 1)
                    ind = '    ' + '  ' * depth
                    txt = '} LOOP_END'
                elif k == 'rest_env':
                    v = op.args[0]
                    if c.ch not in (1, 2):
                        txt = 'REST_ENV %02x (ignored on this channel)' % v
                    elif v:
                        txt = 'REST_ENV %02x (a rest after a note retriggers with NRx2=%02x)' % (v, v)
                    else:
                        txt = 'REST_ENV 00 (rests let the note ring on)'
                elif k == 'volume':
                    txt = 'VOLUME NR50=%02x' % (op.args[0] & 0x77)
                elif k == 'bend_on':
                    txt = 'BEND_ON (pitch falls $20 per frame)'
                elif k == 'bend_off':
                    txt = 'BEND_OFF'
                print('%s%04x  %-12s %s' % (ind, op.addr, raw, txt))
                if k == 'loop':
                    depth += 1


# --- ranges --------------------------------------------------------------------
def music_reads(rom):
    """addr -> label for every bank $1d byte the music engine reads as data."""
    reads = {}

    def mark(a, n, label):
        for i in range(n):
            reads.setdefault(a + i, label)

    mark(PANNING_INIT, 6, 'music: panning init (only these 6 bytes are read)')
    for sid in range(FIRST_SONG, LAST_SONG + 1):
        s = Song(rom, sid)
        mark(s.hdr_ptr_addr, 2, 'music: MusicHeaderPointers')
        if sid != 0x71:
            mark(HURRY_FLAGS + sid - 0x62, 1, 'music: hurry flags')
        mark(s.header, 11, 'song $%02x header' % sid)
        for c in s.channels:
            for a, lab in sorted(c.reads.items()):
                if lab in ('list',):
                    lab = 'song $%02x ch%d section list' % (sid, c.ch)
                elif lab.startswith('section'):
                    lab = 'song $%02x %s' % (sid, lab)
                else:
                    lab = 'music: ' + lab
                reads.setdefault(a, lab)
    return reads


def coalesce(reads, bank):
    out = []
    for a in sorted(reads):
        lab = reads[a]
        off = bank * 0x4000 + a - 0x4000
        if out and out[-1][1] == off and out[-1][2] == lab:
            out[-1][1] = off + 1
        else:
            out.append([off, off + 1, lab])
    return out


def regions(rom):
    """ROM spans read as music or sound effect data, for tools/progress.py."""
    r = Rom(bytes(rom))
    rows = coalesce(music_reads(r), MUSIC_BANK)
    rows += coalesce(sfx_reads(r)[0], SFX_BANK)
    return [(s, e, lab) for s, e, lab in sorted(rows)]


def pointers(rom):
    """File offsets of the near pointers (same bank) inside the music data, for
    tools/disasm.py: the header table, each header's length table and section
    lists, section-list entries and jump targets, and the envelope-table or
    wave-pattern pointers of instrument commands."""
    r = Rom(bytes(rom))
    out = set()

    def at(addr):
        out.add(r.off(MUSIC_BANK, addr))

    for sid in range(0x41, LAST_SONG + 1):
        at(MUSIC_HEADER_POINTERS + 2 * (sid - 0x41))
    for sid in range(FIRST_SONG, LAST_SONG + 1):
        s = Song(r, sid)
        at(s.header + 1)
        for i, lst in enumerate(s.lists):
            if lst >> 8:
                at(s.header + 3 + 2 * i)
        for c in s.channels:
            for pos, kind, val in c.entries:
                if kind == 'section':
                    at(pos)
                elif kind == 'jump':
                    at(pos + 2)
            for sec in c.sections:
                for op in parse_section(r, sec):
                    if op.kind != 'instr':
                        continue
                    lo, hi, _ = op.args
                    if c.ch == 3 or (c.ch in (1, 2) and hi):
                        at(op.addr + 1)
    out |= sfx_table_pointers(r)
    return [(o, "near") for o in sorted(out)]


def pointer_labels(rom):
    """Readable names for the targets of pointers(), for tools/disasm.py
    (tools/symbols.txt names win over these)."""
    r = Rom(bytes(rom))
    names = {}
    chname = {1: 'Square1', 2: 'Square2', 3: 'Wave', 4: 'Noise'}

    def name(addr, n):
        off = r.off(MUSIC_BANK, addr)
        if off not in names and n not in names.values():
            names[off] = n

    for sid in range(FIRST_SONG, LAST_SONG + 1):
        s = Song(r, sid)
        base = 'Song%02X' % sid
        name(s.header, base + 'Header')
        if s.len_table == s.header + 11:
            name(s.len_table, base + 'NoteLengths')
        for c in s.channels:
            if not c.active:
                continue
            ch = chname[c.ch]
            name(c.list_addr, '%s%sList' % (base, ch))
            for pos, kind, val in c.entries:
                if kind == 'jump' and val != c.list_addr:
                    name(val, '%s%sLoop' % (base, ch))
            for i, sec in enumerate(c.sections):
                name(sec, '%s%sSection%d' % (base, ch, i + 1))
                for op in parse_section(r, sec):
                    if op.kind != 'instr':
                        continue
                    lo, hi, _ = op.args
                    ptr = hi << 8 | lo
                    if c.ch == 3:
                        name(ptr, 'MusicWave_%04x' % ptr)
                    elif c.ch in (1, 2) and hi:
                        name(ptr, 'MusicEnvelope_%04x' % ptr)
    sfx_names = {}
    sfx_table_pointers(r, sfx_names)
    used = set(names.values())
    for off, n in sfx_names.items():
        if off not in names and n not in used:
            names[off] = n
            used.add(n)
    return names


def cmd_ranges(rom):
    rows = coalesce(music_reads(rom), MUSIC_BANK)
    rows += coalesce(sfx_reads(rom)[0], SFX_BANK)
    for s, e, lab in sorted(rows):
        print('%06x %06x %s' % (s, e, lab))


# =============================================================================
# Sound effects: run the effect code of bank $1f
# =============================================================================
SFX_NAMES = {0x485a: 'SFX32Arpeggio', 0x48b5: 'SFX33Wobble', 0x4908: 'SFX5FTrill', 0x4939: 'SmallJump', 0x495d: 'SFX43Thud', 0x4991: 'Select', 0x49c2: 'Kick', 0x49e6: 'SFX46LongSweep', 0x49fc: 'SFX47Beep', 0x4a0f: 'SFX48OctaveRun', 0x4a48: 'SFX49FallingTrill', 0x4a84: 'SFX4ASweepNote', 0x4a97: 'BulletBill', 0x4ae0: 'BigJump', 0x4b04: 'Pause', 0x4b22: 'Unpause', 0x4b2e: 'SFX60BlipEcho', 0x4b87: 'SFX61Jingle', 0x4cc8: 'SFX62Trill', 0x4d18: 'SFX01Trill', 0x4d5e: 'SFX63FallingBlip', 0x4d8f: 'CountdownBeep', 0x4db3: 'CountdownGo', 0x4dd7: 'SFX66Trill', 0x4e2d: 'SFX02Trill', 0x4e78: 'SFX67Arpeggio', 0x4ee1: 'SmallSpringLong', 0x4f42: 'SmallSpring', 0x4f8b: 'BigSpringLong', 0x4fec: 'BigSpring', 0x5035: 'SFX6CRisingFade', 0x5076: 'SFX6DTick', 0x50a0: 'SFX6ESparkle', 0x510e: 'SFX03Sparkle', 0x516d: 'SFX6FMelody', 0x51fb: 'Noise40Hit', 0x520d: 'SFX70Chime', 0x522d: 'Noise3EHit', 0x524f: 'SFX71FallingWobble', 0x530b: 'SFX72RisingTriad', 0x5344: 'SFX73Warble', 0x53c7: 'SmallSkid', 0x5408: 'BigSkid', 0x5449: 'SFX76Arpeggio', 0x5552: 'SFX04Arpeggio', 0x5636: 'SFX77RisingSlide', 0x567f: 'SFX78Melody', 0x5762: 'Coin', 0x5782: 'Pipe', 0x581c: 'SFX26RisingFifths', 0x58af: 'SFX27LongRisingFifths', 0x5908: 'PowerUp', 0x5964: 'OneUp', 0x59a7: 'MazeChime', 0x59ea: 'Buzzer', 0x5a27: 'SFX31DoubleChime', 0x5a5c: 'Noise41Rattle', 0x5aea: 'BowserFlame', 0x5b18: 'SFX4FFallingSweep', 0x5b2b: 'SFX50RisingSteps', 0x5b94: 'SFX51Warble', 0x5c0d: 'SFX52RisingTone', 0x5c26: 'SFX53LowPulse', 0x5c8f: 'SFX54RisingRun', 0x5cfb: 'SFX55FallingSteps', 0x5d64: 'SFX56DiveAndRise', 0x5e65: 'SFX57Sequence', 0x5e89: 'SFX58FallingNotes', 0x5f23: 'SFX59RisingOctaves', 0x5fa4: 'SFX5AShortNote', 0x5fb7: 'SFX5BSilenceAll', 0x5fe4: 'SFX5CResumeMusic', 0x5ff0: 'SFX5DRisingSparkle', 0x6053: 'SFX5EFallingScale', 0x60dc: 'SFX2ANoteSequence', 0x611b: 'SFX2BBlip', 0x6144: 'SFX2CRisingScale', 0x61a4: 'SFX2DFallingBuzz', 0x6224: 'SFX2EAlternating', 0x624d: 'SFX34Alias', 0x6253: 'SFX35Alias', 0x625a: 'SFX36RisingArpeggio', 0x62a4: 'SFX37Trill', 0x62fc: 'SFX38Chime', 0x634c: 'SFX39Tone', 0x639c: 'SFX3ATone', 0x63ec: 'SFX3BTone', 0x6467: 'SFX3CFanfare', 0x6506: 'SFX3DTicking', 0x6570: 'Noise3FTick', 0x658d: 'Wave43Bass', 0x6613: 'Wave44', 0x663c: 'Wave45Melody', 0x6700: 'Noise46Sweep', 0x674c: 'Noise47Stepped', 0x67c3: 'Noise48Burst'}

SOUND_TABLE_POINTER_READ = 0x683F   # `ld c, [hl]` in SoundTablePointer (1f:6838)
SFX1_START = 0x41C2
SFX2_START = 0x4509
SFX3_START = 0x4617
SFX_NOTE_FREQS = 0x4132
SFX_TABLES = [(0x41C2, 0xF0, 'SFX1StartPointers'), (0x42B2, 0xF0, 'SFX1UpdatePointers'),
              (0x4509, 0x7A, 'SFX2StartPointers'), (0x4583, 0x7A, 'SFX2UpdatePointers'),
              (0x4617, 0x90, 'SFX3StartPointers'), (0x46A7, 0x90, 'SFX3UpdatePointers'),
              (0x4033, 0x2D, 'SoundInitRegs')]

# effect ids the queue code accepts
SFX_IDS = ([(1, i) for i in range(0x42, 0x79)] + [(1, i) for i in range(0x80, 0xA7)] +
           [(2, i) for i in list(range(0x01, 0x05)) + list(range(0x24, 0x3E))] +
           [(3, i) for i in range(0x3E, 0x49)])

REG_NAMES = {0xFF10: 'NR10', 0xFF11: 'NR11', 0xFF12: 'NR12', 0xFF13: 'NR13', 0xFF14: 'NR14',
             0xFF16: 'NR21', 0xFF17: 'NR22', 0xFF18: 'NR23', 0xFF19: 'NR24',
             0xFF1A: 'NR30', 0xFF1B: 'NR31', 0xFF1C: 'NR32', 0xFF1D: 'NR33', 0xFF1E: 'NR34',
             0xFF20: 'NR41', 0xFF21: 'NR42', 0xFF22: 'NR43', 0xFF23: 'NR44',
             0xFF24: 'NR50', 0xFF25: 'NR51', 0xFF26: 'NR52'}


def sfx_start_routine(rom, q, sid):
    base = {1: SFX1_START, 2: SFX2_START, 3: SFX3_START}[q]
    return rom.word(SFX_BANK, base + 2 * (sid - 1))


def sfx_label(rom, q, sid):
    if q == 1 and sid >= 0x80:
        if sid == 0x80:
            return 'end square-1 effect'
        if sid == 0x81:
            return 'silence square 1'
        return 'note %s' % freq_name(rom.word(SFX_BANK, SFX_NOTE_FREQS + 2 * (sid - 0x82)))
    a = sfx_start_routine(rom, q, sid)
    return SFX_NAMES.get(a, 'start %04x' % a)


def run_sfx(rom, q, sid, max_frames=1500):
    """Start one effect from a quiet engine; returns (frames, reads)."""
    m = SoundMachine(rom)
    c = m.cpu
    c.mem[W_SFX_QUEUE[q]] = sid
    frames = []
    for f in range(max_frames):
        frames.append(m.frame())
        busy = any(c.mem[W_SFX_PLAYING[k]] for k in (1, 2, 3))
        if not busy and f > 0:
            break
    return frames, dict(c.reads)


def sfx_table_pointers(rom, names=None):
    """File offsets of the step-table words the effects look up through
    SoundTablePointer that point at register blocks in bank $1f.  If names is
    a dict, it is filled with readable labels for the tables and blocks."""
    out = set()
    for q, sid in SFX_IDS:
        m = SoundMachine(rom)
        c = m.cpu
        c.mem[W_SFX_QUEUE[q]] = sid
        for f in range(1500):
            m.frame()
            if not any(c.mem[W_SFX_PLAYING[k]] for k in (1, 2, 3)) and f > 0:
                break
        # some tables hold values (frequencies), not pointers: keep a word
        # only if the effect then read data at the address it holds
        words = []
        for off in sorted(c.table_ptrs):
            v = rom.data[off] | rom.data[off + 1] << 8
            if 0x4000 <= v < 0x8000 and rom.off(SFX_BANK, v) in c.reads:
                out.add(off)
                words.append((off, v))
        if names is None or not words or q == 1 and sid >= 0x80:
            continue
        name = sfx_label(rom, q, sid)
        base = name if name.startswith('SFX') else name + 'SFX'
        if not base[0].isalpha() or ' ' in base:
            continue
        # contiguous words form one table
        tables = []
        for off, v in words:
            if tables and off == tables[-1][-1][0] + 2:
                tables[-1].append((off, v))
            else:
                tables.append([(off, v)])
        for ti, tab in enumerate(tables):
            suffix = 'ABCDEFGH'[ti] if len(tables) > 1 else ''
            names.setdefault(tab[0][0], base + 'Steps' + suffix)
            for k, (off, v) in enumerate(tab):
                names.setdefault(rom.off(SFX_BANK, v), '%s%sStep%d' % (base, suffix, k + 1))
    return out


def sfx_reads(rom):
    reads = {}
    listing = []
    # InitSound's register list
    c = CPU(rom)
    c.call(SFX_BANK, INIT_SOUND)
    for off in c.reads:
        if off // 0x4000 == SFX_BANK:
            reads.setdefault(0x4000 + off % 0x4000, 'sound: SoundInitRegs (InitSound)')
    for q, sid in SFX_IDS:
        frames, rd = run_sfx(rom, q, sid)
        lab = 'sfx q%d $%02x %s' % (q, sid, sfx_label(rom, q, sid))
        for off in sorted(rd):
            if off // 0x4000 != SFX_BANK:
                continue
            a = 0x4000 + off % 0x4000
            for base, n, name in SFX_TABLES:
                if base <= a < base + n:
                    reads.setdefault(a, 'sfx: ' + name)
                    break
            else:
                reads.setdefault(a, lab)
        listing.append((q, sid, frames))
    return reads, listing


def frame_text(writes):
    regs = {}
    order = []
    for a, v in writes:
        if a not in regs:
            order.append(a)
        regs[a] = v
    parts = []
    wave = ''.join('%02x' % regs[a] for a in range(0xFF30, 0xFF40) if a in regs)
    for a in order:
        if 0xFF30 <= a < 0xFF40:
            if a == min(x for x in order if 0xFF30 <= x < 0xFF40):
                parts.append('WAVERAM=' + wave)
            continue
        parts.append('%s=%02x' % (REG_NAMES.get(a, '%04x' % a), regs[a]))
    notes = []
    for lo, hi, ch in ((0xFF13, 0xFF14, 'sq1'), (0xFF18, 0xFF19, 'sq2'), (0xFF1D, 0xFF1E, 'wave')):
        if lo in regs or hi in regs:
            if lo in regs and hi in regs:
                notes.append('%s %s' % (ch, freq_name(regs[lo] | (regs[hi] & 7) << 8, wave=(ch == 'wave'))))
    return ' '.join(parts) + ('   [' + ', '.join(notes) + ']' if notes else '')


def cmd_sfx(rom, ids):
    want = None
    if ids:
        want = set()
        for x in ids:
            if ':' in x:
                qq, ii = x.split(':')
                want.add((int(qq), int(ii, 16)))
            else:
                want.update((qq, int(x, 16)) for qq in (1, 2, 3))
    for q, sid in SFX_IDS:
        if want is not None and (q, sid) not in want:
            continue
        frames, rd = run_sfx(rom, q, sid)
        extra = ''
        if not (q == 1 and sid >= 0x80):
            base = {1: SFX1_START, 2: SFX2_START, 3: SFX3_START}[q]
            st = rom.word(SFX_BANK, base + 2 * (sid - 1))
            up = rom.word(SFX_BANK, base + 0xF0 * (q == 1) + 0x7A * (q == 2) + 0x90 * (q == 3) + 2 * (sid - 1))
            extra = '  start 1f:%04x update 1f:%04x' % (st, up)
        print('queue %d effect $%02x  %s  (%d frames)%s' % (q, sid, sfx_label(rom, q, sid), len(frames), extra))
        data = sorted(0x4000 + o % 0x4000 for o in rd if o // 0x4000 == SFX_BANK)
        if data:
            spans = coalesce({a: '' for a in data}, SFX_BANK)
            print('  data read: ' + ', '.join('1f:%04x-%04x' % (0x4000 + s % 0x4000, 0x4000 + e % 0x4000 - 1)
                                              for s, e, _ in spans))
        for f, w in enumerate(frames):
            if w:
                print('  f%-4d %s' % (f, frame_text(w)))
        print()


# =============================================================================
# verify: dynamic run of the music engine vs. the static walk
# =============================================================================
def cmd_verify(rom):
    static = music_reads(rom)
    total_dyn = set()
    bad = 0
    for sid in range(FIRST_SONG, LAST_SONG + 1):
        s = Song(rom, sid)
        act = s.active()
        ends = [c.end_time for c in act if c.end_time is not None]
        if ends:
            n = min(ends) + 1
        else:
            n = max((c.loop_start or 0) + 2 * (c.loop_len or 0) for c in act) + 4
        n = min(n, 30000)
        m = SoundMachine(rom)
        c = m.cpu
        c.mem[W_MUSIC_REQUEST] = sid
        stopped = None
        for f in range(n):
            m.frame()
            if c.mem[W_MUSIC_PLAYING] == 0 and stopped is None:
                stopped = f
        dyn = set(0x4000 + o % 0x4000 for o in c.reads if o // 0x4000 == MUSIC_BANK)
        if sid == 0x71:
            # the resume of song $62 runs into song $62's data: keep only $71's own
            pass
        total_dyn |= dyn
        mine = set()
        for ch in s.channels:
            mine |= set(ch.reads)
        mine |= set(range(s.header, s.header + 11))
        missing = sorted(a for a in mine if a not in dyn)
        print('$%02x %-40s frames %-6d stop@%s  static %5d  engine-read %5d  static-not-read %d' % (
            sid, song_name(sid), n, stopped, len(mine), len(dyn), len(missing)))
        if missing:
            bad += 1
            print('     not read by engine: ' + ' '.join('%04x' % a for a in missing[:40]))
    extra = sorted(a for a in total_dyn if a not in static and a >= 0x4000)
    print('engine reads not in static ranges: %d' % len(extra))
    spans = coalesce({a: '' for a in extra}, MUSIC_BANK)
    for s_, e_, _ in spans:
        print('   1d:%04x-1d:%04x' % (0x4000 + s_ % 0x4000, 0x4000 + e_ % 0x4000 - 1))


def main(argv):
    if hasattr(signal, 'SIGPIPE'):
        signal.signal(signal.SIGPIPE, signal.SIG_DFL)
    if len(argv) < 3:
        print(__doc__)
        return 1
    rom = Rom(open(argv[1], 'rb').read())
    cmd = argv[2]
    if cmd == 'list':
        cmd_list(rom)
    elif cmd == 'dump':
        cmd_dump(rom, int(argv[3], 16))
    elif cmd == 'ranges':
        cmd_ranges(rom)
    elif cmd == 'sfx':
        cmd_sfx(rom, argv[3:])
    elif cmd == 'verify':
        cmd_verify(rom)
    else:
        print(__doc__)
        return 1
    return 0


if __name__ == '__main__':
    sys.exit(main(sys.argv))
