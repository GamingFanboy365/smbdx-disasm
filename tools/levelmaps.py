#!/usr/bin/env python3
"""Draw every level area as one image, in its real colours.

usage: levelmaps.py baserom.gbc OUTDIR

Everything comes from your ROM, using the decoders in this directory:
  * the block layout: tools/levels.py rebuilds each area exactly as the
    game's loader does (Metatiles, 12:4000: four (attribute, tile) pairs);
  * the tiles: every level uses one tileset, bank $01 $4000-$57ff in VRAM
    bank 0 and $5800-$6fff in VRAM bank 1 (PrepareLevelScreen ->
    LoadTilesetBothBanks), with three tiles at $8800 replaced per area type
    (LoadAreaTypeTiles: 01:4830 underground and castle, 01:4800 elsewhere);
  * the colours: the area's BG palette set (tools/palettes.py: index table
    04:4400 / 04:4442, 64 bytes per set at 04:4000).

Animated tiles (water, lava, coins, ? blocks) are drawn in the frame the
tileset holds.  Enemies are not drawn: they are sprites (see sprites.py).

Output: OUTDIR/smb/AA_name.png, OUTDIR/lost/AA_name.png, and the Challenge
versions of the Super Mario Bros. areas in OUTDIR/challenge/ (red coins and
other Challenge blocks added).  One pixel per pixel, 16 metatiles high.
"""
import os
import sys

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import gfx  # noqa: E402
import levels  # noqa: E402
import palettes  # noqa: E402

TILESET_BANK = 0x01
TYPE_TILES = {1: 0x4830, 4: 0x4830}     # area type -> source of the 3 tiles at $8800
TYPE_TILES_DEFAULT = 0x4800
BG_SETS = 0x4000                        # bank $04: 64 bytes per palette set


def off(bank, addr):
    return bank * 0x4000 + addr - 0x4000


def rgb555(v):
    r, g, b = v & 31, (v >> 5) & 31, (v >> 10) & 31
    return ((r << 3) | (r >> 2), (g << 3) | (g >> 2), (b << 3) | (b >> 2), 255)


def vram_for(rom, area_type):
    """Two VRAM banks of tile data ($8000-$97ff each) as the level sees them."""
    b0 = bytearray(rom[off(TILESET_BANK, 0x4000):off(TILESET_BANK, 0x5800)])
    b1 = bytearray(rom[off(TILESET_BANK, 0x5800):off(TILESET_BANK, 0x7000)])
    src = off(TILESET_BANK, TYPE_TILES.get(area_type, TYPE_TILES_DEFAULT))
    b0[0x800:0x830] = rom[src:src + 0x30]
    return b0, b1


def tile_pixels(data, n):
    t = data[n * 16:n * 16 + 16]
    return [[((t[2 * y] >> (7 - x)) & 1) | (((t[2 * y + 1] >> (7 - x)) & 1) << 1)
             for x in range(8)] for y in range(8)]


def bg_palettes(rom, lost, area):
    table = palettes.INDEX_TABLES[lost]
    index = rom[off(table[0], table[1]) + area]
    base = off(0x04, BG_SETS) + (index // 4) * 64
    pals = []
    for p in range(8):
        cols = [rom[base + p * 8 + 2 * c] | rom[base + p * 8 + 2 * c + 1] << 8 for c in range(4)]
        pals.append([rgb555(c) for c in cols])
    return pals


def render(rom, game, area, challenge=False):
    a = levels.read_area(rom, game, area)
    rows, _ = levels.build_map(rom, game, area, challenge)
    vram = vram_for(rom, a.type)
    pals = bg_palettes(rom, 1 if game == 'lost' else 0, area)
    mt = off(*levels.METATILES)
    cache = {}

    def tile(bank, idx):
        if (bank, idx) not in cache:
            # levels use $8800 addressing: tiles $00-$7f at $9000, $80-$ff at $8800
            n = idx if idx >= 0x80 else 0x100 + idx
            cache[(bank, idx)] = tile_pixels(vram[bank], n)
        return cache[(bank, idx)]

    H, W = len(rows) * 16, len(rows[0]) * 16
    img = [[(0, 0, 0, 255)] * W for _ in range(H)]
    for r, row in enumerate(rows):
        for c, m in enumerate(row):
            e = mt + 8 * m
            for q in range(4):
                attr, idx = rom[e + 2 * q], rom[e + 2 * q + 1]
                px = tile((attr >> 3) & 1, idx)
                pal = pals[attr & 7]
                x0, y0 = c * 16 + (q & 1) * 8, r * 16 + (q >> 1) * 8
                for y in range(8):
                    sy = 7 - y if attr & 0x40 else y
                    line = img[y0 + y]
                    for x in range(8):
                        sx = 7 - x if attr & 0x20 else x
                        line[x0 + x] = pal[px[sy][sx]]
    return img


def main(argv):
    args = argv[1:]
    if len(args) < 2:
        sys.exit(__doc__)
    rom = open(args[0], 'rb').read()
    levels.select(rom)
    out = args[1]
    jobs = []
    for i in range(palettes.INDEX_TABLES[0][2]):     # $42-$49 are unused copies
        jobs.append(('smb', 'smb', i, False))
    for i in range(levels.GAMES['lost']['count']):
        jobs.append(('lost', 'lost', i, False))
    for i in range(levels.VS_FIRST):
        jobs.append(('challenge', 'smb', i, True))
    n = 0
    for sub, game, i, ch in jobs:
        img = render(rom, game, i, ch)
        d = os.path.join(out, sub)
        os.makedirs(d, exist_ok=True)
        name = levels.area_name(game, i).replace('-', '_')
        gfx.write_png_rgba(os.path.join(d, '{:02x}_{}.png'.format(i, name)), img)
        n += 1
    print('{} level images'.format(n))


if __name__ == '__main__':
    main(sys.argv)
