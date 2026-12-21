#!/usr/bin/env python3
"""Extract the game's 2bpp tile graphics to PNG.

usage: gfx.py baserom.gbc OUTDIR [gfx.map[.gz] ...] [--code trace.cdl[.gz] ...]
                                     [--pals tiles.pal[.gz] ...] [--all]

The gfx maps come from the tracer (TRACER_GFX=...): one byte per ROM offset,
bit 0 set when that byte was copied into VRAM tile memory ($8000-$97ff),
bit 1 when copied into the tilemap/attribute area ($9800-$9fff).

Output:
  OUTDIR/confirmed/bank_XX_AAAA.png   runs of bytes seen being loaded as tiles
  OUTDIR/unconfirmed/bank_XX_AAAA.png never seen loaded: the rest of each
                                      graphics bank, plus tile-like stretches
                                      of banks without code (may contain
                                      tilemaps or other non-tile data)
  OUTDIR/index.txt                    every PNG with its ROM range
--original-pals (another release only): tiles.pal of USA, Europe; a tile that
release's own trace never saw takes USA, Europe's colours when it lies in a
stretch the two ROMs share unchanged (index.txt says how many).

Without --pals, PNGs are 2-bit grayscale, 16 tiles wide (white = colour 0,
black = colour 3), the usual convention for `rgbgfx`.  Trailing padding tiles
are blank; the tile count is in index.txt (`rgbgfx -x N` drops them).

With --pals (from the tracer's TRACER_PALS), every tile is drawn with the CGB
palette the game was actually seen drawing that exact ROM tile with (the most
frequent one if several); sprite colour 0 is transparent.  Several --pals
files can be given (tools/pictures.py writes one for the pictures it draws).
Two kinds of tiles are never on a colour screen and are drawn in four grays,
which is their real look: the Game Boy Printer tile sets (sent to the printer
with palette $e4, see PRINTED) and the warning shown on a monochrome Game Boy
(MONOCHROME).  Other tiles never seen on screen stay grayscale too -- no
palette is guessed.  Sheets with no known palette at all are skipped unless
--all is given.
"""
import collections
import gzip
import os
import re
import struct
import sys
import zlib

BANK = 0x4000
TILE = 16
WIDTH_TILES = 16


def load_map(paths, size):
    m = bytearray(size)
    for p in paths:
        op = gzip.open if p.endswith('.gz') else open
        with op(p, 'rb') as f:
            d = f.read()
        for i, v in enumerate(d[:size]):
            m[i] |= v
    return m


def tiles_to_pixels(data):
    """Return rows of colour indices (0-3) for a 16-tile-wide sheet."""
    ntiles = (len(data) + TILE - 1) // TILE
    rows_t = (ntiles + WIDTH_TILES - 1) // WIDTH_TILES
    w, h = WIDTH_TILES * 8, rows_t * 8
    px = [[0] * w for _ in range(h)]
    for t in range(ntiles):
        tile = data[t * TILE:(t + 1) * TILE].ljust(TILE, b'\0')
        tx, ty = (t % WIDTH_TILES) * 8, (t // WIDTH_TILES) * 8
        for y in range(8):
            lo, hi = tile[y * 2], tile[y * 2 + 1]
            for x in range(8):
                bit = 7 - x
                px[ty + y][tx + x] = ((lo >> bit) & 1) | (((hi >> bit) & 1) << 1)
    return px


def pixels_to_tiles(px, ntiles):
    out = bytearray()
    for t in range(ntiles):
        tx, ty = (t % WIDTH_TILES) * 8, (t // WIDTH_TILES) * 8
        for y in range(8):
            lo = hi = 0
            for x in range(8):
                c = px[ty + y][tx + x]
                lo = (lo << 1) | (c & 1)
                hi = (hi << 1) | (c >> 1)
            out += bytes((lo, hi))
    return bytes(out)


def write_png(path, px):
    h, w = len(px), len(px[0])
    raw = bytearray()
    for row in px:
        raw.append(0)  # filter: none
        for x in range(0, w, 4):
            b = 0
            for i in range(4):
                b = (b << 2) | (3 - row[x + i])  # gray level: 3 = white = colour 0
            raw.append(b)

    def chunk(tag, body):
        c = struct.pack('>I', len(body)) + tag + body
        return c + struct.pack('>I', zlib.crc32(tag + body) & 0xffffffff)

    png = b'\x89PNG\r\n\x1a\n'
    png += chunk(b'IHDR', struct.pack('>IIBBBBB', w, h, 2, 0, 0, 0, 0))
    png += chunk(b'IDAT', zlib.compress(bytes(raw), 9))
    png += chunk(b'IEND', b'')
    with open(path, 'wb') as f:
        f.write(png)


def write_png_rgba(path, rows):
    """rows: list of lists of (r, g, b, a)."""
    h, w = len(rows), len(rows[0])
    raw = bytearray()
    for row in rows:
        raw.append(0)
        for px in row:
            raw += bytes(px)

    def chunk(tag, body):
        c = struct.pack('>I', len(body)) + tag + body
        return c + struct.pack('>I', zlib.crc32(tag + body) & 0xffffffff)

    png = b'\x89PNG\r\n\x1a\n'
    png += chunk(b'IHDR', struct.pack('>IIBBBBB', w, h, 8, 6, 0, 0, 0))
    png += chunk(b'IDAT', zlib.compress(bytes(raw), 9))
    png += chunk(b'IEND', b'')
    with open(path, 'wb') as f:
        f.write(png)


GRAY = [(255, 255, 255, 255), (170, 170, 170, 255), (85, 85, 85, 255), (0, 0, 0, 255)]


def rgb555(c):
    r, g, b = c & 31, (c >> 5) & 31, (c >> 10) & 31
    return ((r << 3) | (r >> 2), (g << 3) | (g >> 2), (b << 3) | (b >> 2), 255)


def load_pals(paths):
    """tile offset -> Counter{(pal64, is_obj): frames}"""
    obs = collections.defaultdict(collections.Counter)
    for p in paths:
        op = gzip.open if p.endswith('.gz') else open
        with op(p, 'rb') as f:
            d = f.read()
        for tile, obj, pal, count, _ in struct.iter_unpack('<iIQII', d):
            obs[tile][(pal, obj)] += count
    return obs


# Tile sets that only go to the Game Boy Printer (tools/datamap.txt names):
# the Album print sets, the fortune card prints and the Mystery Room items
# whose tiles are copied to the print buffer in WRAM and then overwritten on
# screen by their preview tiles (MysteryRoomLoadItemScreen 15:6aec).  The game
# prints with palette $e4 (15:5fff, wPrinterPalette), so white, light gray,
# dark gray and black are their real colours.
PRINTED = re.compile(r'Print|^MysteryRoomItem5Design[01]Tiles$')
# shown only on a monochrome Game Boy (BGP $e4), never in colour
MONOCHROME = {'CGBOnlyTiles'}


def map_regions(rom):
    """The data map's regions for this ROM: tools/datamap.txt for USA, Europe;
    for another release, those of its regions that release kept unchanged
    (moved to where they are in it; needs baserom.gbc beside it) plus its own
    data map (tools/versions/KEY.datamap.txt)."""
    import datamap
    import versions
    key = (versions.identify(rom) or ('us',))[0]
    if key == 'us':
        return datamap.load()
    base = open(os.path.join(os.path.dirname(os.path.abspath(__file__)), '..', 'baserom.gbc'), 'rb').read()
    blocks = versions.align(base, rom)
    out = []
    for r in datamap.load():
        for bs, ot, n in blocks.get(r['start'] // BANK, []):
            if bs <= r['start'] and r['end'] <= bs + n:
                r = dict(r, start=r['start'] - bs + ot, end=r['end'] - bs + ot)
                out.append(r)
                break
    return out + versions.version_map(key)


def borrow_pals(rom, obs, orig):
    """For another release: give a tile its own trace never saw the colours
    USA, Europe was seen drawing it with, when the tile lies in a stretch the
    two ROMs share unchanged (versions.align; baserom.gbc beside this tool's
    folder).  Adds to obs; returns the tile offsets given colours this way."""
    import versions
    base = open(os.path.join(os.path.dirname(os.path.abspath(__file__)), '..', 'baserom.gbc'), 'rb').read()
    import bisect
    keys = sorted(orig)
    out = set()
    for blocks in versions.align(base, rom).values():
        for bs, ot, n in blocks:
            for t in keys[bisect.bisect_left(keys, bs):bisect.bisect_left(keys, bs + n - TILE + 1)]:
                mine = t - bs + ot
                if not obs.get(mine):
                    obs[mine] = orig[t]
                    out.add(mine)
    return out


def tile_colours(obs, off):
    c = obs.get(off)
    if not c:
        return None
    (pal, obj), _ = c.most_common(1)[0]
    cols = [rgb555((pal >> (16 * i)) & 0x7fff) for i in range(4)]
    if obj:
        cols[0] = (0, 0, 0, 0)
    return cols


def read_png_pixels(path):
    """Minimal reader for the PNGs written above (verification only)."""
    d = open(path, 'rb').read()
    pos, idat, w, h = 8, b'', 0, 0
    while pos < len(d):
        n = struct.unpack('>I', d[pos:pos + 4])[0]
        tag = d[pos + 4:pos + 8]
        body = d[pos + 8:pos + 8 + n]
        if tag == b'IHDR':
            w, h = struct.unpack('>II', body[:8])
        elif tag == b'IDAT':
            idat += body
        pos += 12 + n
    raw = zlib.decompress(idat)
    stride = w // 4 + 1
    px = []
    for y in range(h):
        line = raw[y * stride + 1:(y + 1) * stride]
        row = []
        for b in line:
            for i in range(4):
                row.append(3 - ((b >> (6 - 2 * i)) & 3))
        px.append(row)
    return px


def runs(mask, lo, hi):
    """Maximal runs [a, b) within [lo, hi) where mask is true."""
    out, i = [], lo
    while i < hi:
        if mask(i):
            j = i
            while j < hi and mask(j):
                j += 1
            out.append((i, j))
            i = j
        else:
            i += 1
    return out


def tile_score(chunk):
    """Mean bit difference between adjacent rows of each tile.

    2bpp graphics are spatially coherent (about 0.3-2.5 here); code and
    level data look random (about 3.5-4)."""
    s = n = 0
    for t in range(0, len(chunk) - 15, 16):
        for y in range(7):
            s += bin(chunk[t + 2 * y] ^ chunk[t + 2 * y + 2]).count('1')
            s += bin(chunk[t + 2 * y + 1] ^ chunk[t + 2 * y + 3]).count('1')
            n += 2
    return s / n if n else 9.0


def trim_fill(rom, a, b):
    """Shrink [a, b) past leading/trailing runs of padding ($00/$ff)."""
    while b - a >= TILE and len(set(rom[b - TILE:b])) == 1 and rom[b - 1] in (0, 0xff):
        b -= TILE
    while b - a >= TILE and len(set(rom[a:a + TILE])) == 1 and rom[a] in (0, 0xff):
        a += TILE
    return a, b


def is_fill(rom, i, span=256):
    """True if i lies inside a run of >= span identical $00/$ff bytes."""
    v = rom[i]
    if v not in (0, 0xff):
        return False
    a = i
    while a > 0 and rom[a - 1] == v and i - a < span:
        a -= 1
    b = i
    while b < len(rom) and rom[b] == v and b - a < span:
        b += 1
    return b - a >= span


def name(off):
    b = off // BANK
    a = off if b == 0 else 0x4000 + off % BANK
    return 'bank_{:02x}_{:04x}'.format(b, a)


def main():
    rom = open(sys.argv[1], 'rb').read()
    outdir = sys.argv[2]
    args = sys.argv[3:]
    opts = {'--code': [], '--pals': [], '--original-pals': []}
    keep_all = '--all' in args
    args = [a for a in args if a != '--all']
    cur = None
    maps = []
    for a in args:
        if a in opts:
            cur = a
        elif cur:
            opts[cur].append(a)
        else:
            maps.append(a)
    args, code_paths = maps, opts['--code']
    obs = load_pals(opts['--pals']) if opts['--pals'] else None
    borrowed = set()
    if obs is not None and opts['--original-pals']:
        borrowed = borrow_pals(rom, obs, load_pals(opts['--original-pals']))
    gmap = load_map(args, len(rom))
    # tiles that tools/datamap.txt lists (loaded through pointer tables the
    # trace didn't reach) are graphics too; its other regions are not
    notgfx = bytearray(len(rom))
    gray_kind = {}      # tile offset -> 'printer' / 'monochrome'
    try:
        for r in map_regions(rom):
            if r['format'] == 'tiles':
                kind = ('printer' if PRINTED.search(r['name']) else
                        'monochrome' if r['name'] in MONOCHROME else None)
                if kind:
                    for t in range(r['start'], r['end'] - TILE + 1, TILE):
                        gray_kind[t] = kind
            for k in range(r['start'], r['end']):
                if r['format'] == 'tiles':
                    gmap[k] |= 1
                else:
                    gmap[k] &= ~1
                    notgfx[k] = 1
    except ImportError:
        pass
    # Bytes the CPU executed are code, never graphics (a few routines copy
    # from ROM0 to clear VRAM, which would otherwise show up here): drop any
    # traced tile run that overlaps executed code.
    code = load_map(code_paths, len(rom))
    i = 0
    while i < len(rom):
        if gmap[i] & 1:
            j = i
            while j < len(rom) and gmap[j] & 1:
                j += 1
            if any(code[i:j]):
                for k in range(i, j):
                    gmap[k] &= ~1
            i = j
        else:
            i += 1
    nb = len(rom) // BANK
    # Banks the disassembly found code in (src/bank_XX.asm), if available.
    code_banks = set()
    srcdir = os.path.join(os.path.dirname(os.path.abspath(__file__)), '..', 'src')
    for bank in range(1, nb):
        path = os.path.join(srcdir, 'bank_{:02x}.asm'.format(bank))
        if os.path.exists(path):
            with open(path) as f:
                insns = sum(1 for line in f if line.startswith('\t') and
                            not line.startswith(('\tdb', '\tds', '\tdw')))
            if insns >= 200:
                code_banks.add(bank)
    index = []

    def emit(sub, a, b):
        data = rom[a:b]
        ntiles = len(data) // TILE
        if ntiles == 0:
            return
        data = data[:ntiles * TILE]
        px = tiles_to_pixels(data)
        assert pixels_to_tiles(px, ntiles) == data
        seen = 0
        kinds = collections.Counter()
        if obs is not None:
            cols = [tile_colours(obs, a + t * TILE) for t in range(ntiles)]
            seen = sum(1 for c in cols if c)
            for t in range(ntiles):
                if not cols[t] and a + t * TILE in gray_kind:
                    cols[t] = GRAY
                    kinds[gray_kind[a + t * TILE]] += 1
            if not seen and not kinds and not keep_all:
                return
        os.makedirs(os.path.join(outdir, sub), exist_ok=True)
        path = os.path.join(outdir, sub, name(a) + '.png')
        if obs is None:
            write_png(path, px)
            assert pixels_to_tiles(read_png_pixels(path), ntiles) == data, path
            extra = ''
        else:
            rows = []
            for y, line in enumerate(px):
                row = []
                for x, c in enumerate(line):
                    t = (y // 8) * WIDTH_TILES + x // 8
                    pal = cols[t] if t < ntiles else None
                    row.append((pal or GRAY)[c] if t < ntiles else (0, 0, 0, 0))
                rows.append(row)
            write_png_rgba(path, rows)
            extra = ', {} with observed palette'.format(seen)
            nb_ = sum(1 for t in range(ntiles) if a + t * TILE in borrowed)
            if nb_:
                extra += ' ({} of them seen in USA, Europe)'.format(nb_)
            for kind, n in sorted(kinds.items()):
                extra += ', {} {} tiles (grays)'.format(n, kind)
        index.append('{}/{}.png  rom ${:06x}-${:06x}  {} tiles{}'.format(
            sub, name(a), a, a + ntiles * TILE - 1, ntiles, extra))

    confirmed = 0
    for bank in range(nb):
        lo, hi = bank * BANK, (bank + 1) * BANK
        tile_runs = runs(lambda i: gmap[i] & 1, lo, hi)
        if not tile_runs:
            # Never seen loaded: if the bank has no executed code, dump the
            # stretches that look like tiles (scored in 256-byte chunks).
            if any(code[lo:hi]) or bank in code_banks:
                continue
            scores = sorted(tile_score(rom[c:c + 1024]) for c in range(lo, hi, 1024)
                            if len(set(rom[c:c + 1024])) > 1)
            if not scores or scores[len(scores) // 2] >= 1.7:
                continue
            # Graphics bank: dump it, split only at long runs of padding.
            for a, b in runs(lambda i: not is_fill(rom, i) and not notgfx[i], lo, hi):
                a -= (a - lo) % TILE                 # snap to tile boundaries
                b = min(hi, b + (-(b - lo)) % TILE)
                a, b = trim_fill(rom, a, b)
                if b - a >= 64:
                    emit('unconfirmed', a, b)
            continue
        marked = sum(b - a for a, b in tile_runs)
        for a, b in tile_runs:
            emit('confirmed', a, b)
            confirmed += (b - a) // TILE
        # Banks that are mostly graphics: dump the gaps too, keeping the
        # 16-byte tile alignment of the neighbouring confirmed run.
        if marked >= BANK // 4:
            align = tile_runs[0][0] % TILE
            for a, b in runs(lambda i: not (gmap[i] & 1) and not notgfx[i], lo, hi):
                a2 = a + ((align - a) % TILE)
                a2, b2 = trim_fill(rom, a2, b)
                if b2 - a2 >= TILE:
                    emit('unconfirmed', a2, b2)

    with open(os.path.join(outdir, 'index.txt'), 'w') as f:
        f.write('\n'.join(index) + '\n')
    print('{} PNGs, {} confirmed tiles'.format(len(index), confirmed))


if __name__ == '__main__':
    main()
