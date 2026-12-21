#!/usr/bin/env python3
"""Draw the game's full-screen pictures in their real colours, straight from
the ROM: the Album pictures, the ending backgrounds and the Roulette course
previews.  (The Mystery Room designs and the VS and Challenge results are
drawn from the traces instead, by tools/screens.py.)

usage: python3 -I tools/pictures.py baserom.gbc OUTDIR [--pals FILE] [FAMILY ...]

Each family is drawn the way its loader in the game builds the screen: the
same tile copies into VRAM, the same tilemap and attribute copies, the same
palette copies (see the routine named in each loader below and
docs/data.md).  A small VRAM model holds both tile banks, the 32x32
background map with its attributes and the 8 BG palettes; a picture is the
160x144 view at scroll (0, 0), or the whole map where the game scrolls it.

Each family was checked against the game running in an emulator: the
pictures match it pixel for pixel, apart from the sprites the game draws on
top (Yoshi and the egg on the Roulette, the characters in the ending).

--pals FILE also writes the palette every ROM tile is drawn with, in the
tracer's TRACER_PALS format, so tools/gfx.py can colour the tile sheets with
it (many of these tiles are never reached by the traces in tools/trace/).

Output: OUTDIR/FAMILY/name.png and OUTDIR/index.txt.
"""
import os
import struct
import sys
import zlib

BANK = 0x4000


def off(b, a):
    return a if a < 0x4000 else b * BANK + (a - 0x4000)


def w16(rom, o):
    return rom[o] | rom[o + 1] << 8


def far(rom, o):
    """dw address, db bank -> file offset"""
    return off(rom[o + 2], w16(rom, o))


def rgb555(v):
    r, g, b = v & 31, (v >> 5) & 31, (v >> 10) & 31
    return ((r << 3) | (r >> 2), (g << 3) | (g >> 2), (b << 3) | (b >> 2))


class Screen:
    """VRAM, background map and palettes, as far as a picture needs them."""

    def __init__(self, rom):
        self.rom = rom
        self.vram = [bytearray(0x2000), bytearray(0x2000)]   # $8000-$9fff, banks 0 and 1
        self.prov = [[-1] * 0x2000, [-1] * 0x2000]           # ROM offset of each VRAM byte
        self.pals = [[(255, 255, 255)] * 4 for _ in range(8)]
        self.raw = [0] * 8                                   # the same palettes as 4 x rgb555
        self.seen = {}                                       # (tile offset, raw palette) -> pixels
        self.signed = True          # LCDC bit 4 clear: tiles $00-$7f at $9000

    def copy(self, src, dst, n, bank=0):
        """ROM file offset -> VRAM address (like CopyBytesFromBank)."""
        v = self.vram[bank]
        v[dst - 0x8000:dst - 0x8000 + n] = self.rom[src:src + n]
        self.prov[bank][dst - 0x8000:dst - 0x8000 + n] = range(src, src + n)

    def put(self, data, dst, bank=0):
        v = self.vram[bank]
        v[dst - 0x8000:dst - 0x8000 + len(data)] = data
        self.prov[bank][dst - 0x8000:dst - 0x8000 + len(data)] = [-1] * len(data)

    def screen_tilemap(self, src, dst=0x9800, w=20, h=18):
        """CopyScreenTilemap: w*h tile numbers then w*h attributes, rows of 32."""
        rom = self.rom
        for y in range(h):
            for x in range(w):
                self.vram[0][dst - 0x8000 + y * 32 + x] = rom[src + y * w + x]
                self.vram[1][dst - 0x8000 + y * 32 + x] = rom[src + w * h + y * w + x]

    def palettes(self, src, first=0, count=8):
        for p in range(count):
            self.pals[first + p] = [rgb555(w16(self.rom, src + p * 8 + 2 * c)) for c in range(4)]
            self.raw[first + p] = sum(w16(self.rom, src + p * 8 + 2 * c) << (16 * c) for c in range(4))

    def tile_addr(self, t):
        if self.signed and t < 0x80:
            return 0x9000 + t * 16
        return 0x8000 + t * 16

    def origin(self, bank, addr):
        """ROM offset of the 16 bytes of the tile at addr, or -1."""
        p = self.prov[bank][addr - 0x8000:addr - 0x8000 + 16]
        return p[0] if p[0] >= 0 and p == list(range(p[0], p[0] + 16)) else -1

    def render(self, map_addr=0x9800, w=160, h=144, scx=0, scy=0):
        rows = []
        for cy in range((scy & 7) and h // 8 + 1 or h // 8):
            for cx in range((scx & 7) and w // 8 + 1 or w // 8):
                cell = map_addr - 0x8000 + (((scy >> 3) + cy) & 31) * 32 + (((scx >> 3) + cx) & 31)
                a = self.vram[1][cell]
                o = self.origin((a >> 3) & 1, self.tile_addr(self.vram[0][cell]))
                if o >= 0:
                    key = (o, self.raw[a & 7])
                    self.seen[key] = self.seen.get(key, 0) + 64
        for y in range(h):
            row = []
            my = (y + scy) & 255
            for x in range(w):
                mx = (x + scx) & 255
                cell = map_addr - 0x8000 + (my // 8) * 32 + mx // 8
                t = self.vram[0][cell]
                a = self.vram[1][cell]
                bank = (a >> 3) & 1
                ty = my & 7
                tx = mx & 7
                if a & 0x40:
                    ty = 7 - ty
                if a & 0x20:
                    tx = 7 - tx
                o = self.tile_addr(t) - 0x8000 + ty * 2
                lo, hi = self.vram[bank][o], self.vram[bank][o + 1]
                c = ((lo >> (7 - tx)) & 1) | (((hi >> (7 - tx)) & 1) << 1)
                row.append(self.pals[a & 7][c])
            rows.append(row)
        return rows


def write_png(path, rows):
    h, w = len(rows), len(rows[0])
    raw = b''.join(b'\0' + bytes(v for px in r for v in px) for r in rows)

    def chunk(t, d):
        return struct.pack('>I', len(d)) + t + d + struct.pack('>I', zlib.crc32(t + d) & 0xffffffff)
    with open(path, 'wb') as f:
        f.write(b'\x89PNG\r\n\x1a\n' + chunk(b'IHDR', struct.pack('>IIBBBBB', w, h, 8, 2, 0, 0, 0)) +
                chunk(b'IDAT', zlib.compress(raw, 9)) + chunk(b'IEND', b''))


# ---- loaders ---------------------------------------------------------------

def album(rom):
    """AlbumLoadPictureView (0a:6c67): view tiles (AlbumPictureTilesPtrs
    0a:6bad, length 0a:6b6f) to $8800, the view tilemap (0a:6c0a) with
    CopyScreenTilemap, BG palettes 0-6 from AlbumPicturePalettes (0a:63af +
    64 * picture), palette 7 from AlbumFramePalette (0a:63e7).  Pictures
    23-26 and 27-30 are the four quarters of two big pictures and share one
    view; each view is drawn once."""
    views = []
    for n in range(31):
        s = Screen(rom)
        length = w16(rom, off(0x0a, 0x6b6f) + 2 * n)
        s.copy(far(rom, off(0x0a, 0x6bad) + 3 * n), 0x8800, length)
        s.screen_tilemap(far(rom, off(0x0a, 0x6c0a) + 3 * n))
        s.palettes(off(0x0a, 0x63af) + 64 * n, 0, 7)
        s.palettes(off(0x0a, 0x63e7), 7, 1)
        rows = s.render()
        if views and views[-1][2] == rows:
            views[-1][1] = n
        else:
            views.append([n, n, rows, s])
    for first, last, rows, s in views:
        name = '%02d' % first if first == last else '%02d-%02d' % (first, last)
        yield name + '_picture', rows, s


def ending(rom):
    """Ending scene setup (06:59ed): the award picture's tiles
    (EndingTilePtrs 06:59cf by wEndingType, $800 bytes) to $8800 in VRAM
    bank 0, the character's tiles (20:4000 Mario, 20:5800 Luigi, $1800
    bytes) to $8000 in VRAM bank 1, two 20x18 screens from bank $20 at
    $9800 and $99c0 (the second overlaps the first's last 4 rows), and
    EndingTargetPalettes (20:7b40 + $80 * character), the palettes the
    scene fades in to.  The camera then scrolls down the 32-row map; the
    whole 160x256 map is drawn here."""
    maps = {0: (0x4000, 0x7000), 1: (0x5800, 0x75a0)}
    for ch, who in ((0, 'mario'), (1, 'luigi')):
        # the award tiles at $8800 are not used by these maps: VBlank job 3
        # (VBlankDrawEndingPictureRow) later draws the award screen itself
        # (the Album's pictures 0-4) row by row, so one award is enough here
        for t in range(1):
            s = Screen(rom)
            s.copy(far(rom, off(*ADDR['EndingTilePtrs']) + 3 * t), 0x8800, 0x800)
            tiles, tmap = maps[ch]
            s.screen_tilemap(off(0x20, tmap), 0x9800)
            s.screen_tilemap(off(0x20, tmap + 0x2d0), 0x99c0)
            s.copy(off(0x20, tiles), 0x8000, 0x1800, bank=1)
            s.palettes(off(0x20, 0x7b40) + 0x80 * ch)
            yield who, s.render(h=256), s


def roulette(rom):
    """Toy Box course Roulette (RouletteInit 14:4fbd, RouletteShowCourse
    14:5262): tiles 25:7000 ($800 bytes) to $8000 and 17:6000 ($1000) to
    $8800; the course's 20x18 screen (RouletteCourseTilemaps 14:51a2,
    ExpandScreenTilemap) and its 64 bytes of BG palettes
    (RouletteCoursePalettes 14:5202, the area's palette set)."""
    for n in range(32):
        s = Screen(rom)
        s.copy(off(0x25, 0x7000), 0x8000, 0x800)
        s.copy(off(0x17, 0x6000), 0x8800, 0x1000)
        s.screen_tilemap(far(rom, off(*ADDR['RouletteCourseTilemaps']) + 3 * n))
        s.palettes(far(rom, off(*ADDR['RouletteCoursePalettes']) + 3 * n))
        yield 'course_%d-%d' % (n // 4 + 1, n % 4 + 1), s.render(), s


FAMILIES = {
    'roulette': roulette,
    'album': album,
    'ending': ending,
}


# Tables that moved in other releases (tools/versions.py keys); select()
# picks the set for the ROM being read.
ADDRS = {
    'us': {'EndingTilePtrs': (0x06, 0x59cf), 'RouletteCourseTilemaps': (0x14, 0x51a2),
           'RouletteCoursePalettes': (0x14, 0x5202)},
    'jp': {'EndingTilePtrs': (0x06, 0x5b17), 'RouletteCourseTilemaps': (0x14, 0x51b1),
           'RouletteCoursePalettes': (0x14, 0x5211)},
}
ADDRS['us1'] = ADDRS['us2'] = ADDRS['us']
ADDRS['jp1'] = ADDRS['jp']
ADDR = ADDRS['us']


def select(rom):
    global ADDR
    sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
    import versions
    key = (versions.identify(rom) or ('us',))[0]
    ADDR = ADDRS.get(key, ADDRS['us'])
    return key


def main(argv):
    args = argv[1:]
    pal_out = None
    if '--pals' in args:
        k = args.index('--pals')
        pal_out = args[k + 1]
        del args[k:k + 2]
    if len(args) < 2:
        sys.exit(__doc__)
    rom = open(args[0], 'rb').read()
    select(rom)
    out = args[1]
    fams = args[2:] or list(FAMILIES)
    index = []
    seen = {}
    for fam in fams:
        d = os.path.join(out, fam)
        os.makedirs(d, exist_ok=True)
        n = 0
        for name, rows, scr in FAMILIES[fam](rom):
            write_png(os.path.join(d, name + '.png'), rows)
            index.append('%s/%s.png' % (fam, name))
            for k, v in scr.seen.items():
                seen[k] = seen.get(k, 0) + v
            n += 1
        print('%s: %d pictures' % (fam, n))
    with open(os.path.join(out, 'index.txt'), 'w') as f:
        f.write('\n'.join(index) + '\n')
    if pal_out:
        # same records as the tracer's TRACER_PALS: tile, is_obj, palette, count, pad
        with open(pal_out, 'wb') as f:
            for (tile, pal), count in sorted(seen.items()):
                f.write(struct.pack('<iIQII', tile, 0, pal, count, 0))
        print('%d tile palettes -> %s' % (len(seen), pal_out))


if __name__ == '__main__':
    main(sys.argv)
