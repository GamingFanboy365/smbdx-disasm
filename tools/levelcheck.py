#!/usr/bin/env python3
"""Check tools/levels.py and tools/levelmaps.py against the running game.

usage: levelcheck.py ROM DUMP...

Each DUMP is a memory dump the probe wrote in a level (tools/tracer/probe.c,
`dump FILE`).  For each one this reads which area is loaded (wLostLevels,
wArea, wChallengeMode at the release's own addresses), builds that area's
metatile map with levels.build_map and lines it up with the background map in
VRAM: the game draws the level into the 32-column map as a ring, level tile
column x in map column x mod 32, so the 32 consecutive level columns that
match best are the ones on screen.  It compares the game's own
metatile map of the whole area (WRAM banks 6 and 7, below row 0) with
levels.build_map, and then, over the columns on screen:

* the tile number and attributes of every background tile against the
  metatile table, and
* the pixels levelmaps.render draws against the pixels the dump's own VRAM
  tiles and BG palettes give (so the tileset and palettes are checked too).

Row 0 is skipped: the status bar is drawn there.  Colour 1 of BG palette 1
cycles (question blocks and coins shimmer), so it is not compared.  An
animated tile (question blocks, coins, water) is counted apart: its graphics
in VRAM differ from the tileset in the ROM.  A tile the player changed (a hit
block, a collected coin) or a block bouncing after a bump (drawn as a sprite
while its tiles are blank) differs by design; the report lists every other
differing tile.  A dump whose map matches no stretch of its area (outside a
level, or a level number past the end of the game) is reported as such.

In VS Game and You vs Boo (wGameMode 2 or 7) the area is built as a VS course
and only the map and the tile numbers are compared: levelmaps draws an area
the way a normal level shows it, and VS courses swap some tiles at run time.
"""
import os
import sys

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import levels           # noqa: E402
import levelmaps        # noqa: E402
import versions         # noqa: E402

VRAM0, VRAM1, IO, PALS = 0x8000, 0xA000, 0xC120, 0xC1A0

# WRAM addresses that say which area is loaded, per release (WRAM bank 0 is
# dump offset $0000 = $C000)
AREA_VARS = {
    'us': (0xc160, 0xc162, 0xc283), 'us1': (0xc160, 0xc162, 0xc283),
    'us2': (0xc160, 0xc162, 0xc283),
    'jp': (0xc160, 0xc162, 0xc284), 'jp1': (0xc160, 0xc162, 0xc284),
}
GAME_MODE = 0xc1a8      # wGameMode, the same in every release: 2 VS Game, 7 You vs Boo


def bg_from_dump(d):
    """[32][32] of (tile index, attribute) and the LCDC tile-data mode."""
    lcdc = d[IO + 0x40]
    base = 0x1c00 if lcdc & 0x08 else 0x1800
    cells = [[(d[VRAM0 + base + r * 32 + c], d[VRAM1 + base + r * 32 + c]) for c in range(32)]
             for r in range(32)]
    return cells, lcdc


def dump_tile(d, bank, idx, lcdc):
    n = idx if (lcdc & 0x10) or idx >= 0x80 else 0x100 + idx
    o = (VRAM1 if bank else VRAM0) + n * 16
    return levelmaps.tile_pixels(d[o:o + 16], 0)


def dump_pals(d):
    return [[levelmaps.rgb555(d[PALS + p * 8 + 2 * c] | d[PALS + p * 8 + 2 * c + 1] << 8)
             for c in range(4)] for p in range(8)]


def expected_cells(rom, rows):
    mt = levelmaps.off(*levels.METATILES)
    out = [[None] * (2 * len(rows[0])) for _ in range(2 * len(rows))]
    for r, row in enumerate(rows):
        for c, m in enumerate(row):
            e = mt + 8 * m
            for q in range(4):
                out[2 * r + (q >> 1)][2 * c + (q & 1)] = (rom[e + 2 * q + 1], rom[e + 2 * q])
    return out


def check(rom, key, path, maps):
    d = open(path, 'rb').read()
    lost_a, area_a, chal_a = AREA_VARS[key]
    lost, area, chal = d[lost_a - 0xc000], d[area_a - 0xc000], d[chal_a - 0xc000]
    vs = d[GAME_MODE - 0xc000] in (2, 7)
    game = 'lost' if lost else 'smb'
    try:
        a = levels.read_area(rom, game, area)
    except Exception:
        return None
    k = (game, area, bool(chal), vs)
    if k not in maps:
        rows, _ = levels.build_map(rom, game, area, bool(chal), vs)
        maps[k] = (rows, expected_cells(rom, rows), levelmaps.render(rom, game, area, bool(chal)),
                   levelmaps.vram_for(rom, a.type))
    rows, exp, img, vram = maps[k]
    if vs:
        # levelmaps draws the area as a normal level; the VS tiles differ
        img = None
    # the game's own metatile map of the whole area (LoadArea: WRAM banks 6
    # and 7, 256 bytes per screen); row 0 holds LoadArea's markers
    mdiff, mcmp = [], 0
    for c in range(len(rows[0])):
        scr = c // 16
        base = (0x6000 if scr < 16 else 0x7000) + (scr % 16) * 256 + c % 16
        for r in range(1, len(rows)):
            mcmp += 1
            if d[base + r * 16] != rows[r][c]:
                mdiff.append((c, r, rows[r][c], d[base + r * 16]))
    cells, lcdc = bg_from_dump(d)
    H, W = len(exp), len(exp[0])
    # line up: the level's tile rows sit at the top of the map; find the run of
    # 32 level columns whose cells match best
    best = None
    for s in range(0, max(1, W - 31)):
        score = 0
        for x in range(s, min(W, s + 32)):
            for r in range(min(H, 32)):
                if cells[r][x % 32] == exp[r][x]:
                    score += 1
        if best is None or score > best[0]:
            best = (score, s)
    score, s = best
    total = min(H, 32) * min(32, W - s)
    if score < total * 0.6:
        return (game, area, chal, s, None, score, total, [], mdiff, mcmp)
    # columns on screen: SCX gives the map column of the left edge
    scx = d[IO + 0x43]
    left = scx // 8
    # 20 columns, or 21 when the left one is cut: a column the camera hasn't
    # reached still holds the column 32 before it (the ring)
    on_screen = [(left + i) % 32 for i in range(21 if scx % 8 else 20)]
    pals = dump_pals(d)
    bad, cmp = [], 0
    for x in range(s, min(W, s + 32)):
        j = x % 32
        if j not in on_screen:
            continue
        for r in range(1, min(H, 32)):   # row 0 holds the status bar
            cmp += 1
            want, got = exp[r][x], cells[r][j]
            if want != got:
                bad.append((x, r, 'tile', want, got))
                continue
            if img is None:
                continue
            attr = got[1]
            bank = (attr >> 3) & 1
            px = dump_tile(d, bank, got[0], lcdc)
            pal = pals[attr & 7]
            same = True
            for y in range(8):
                sy = 7 - y if attr & 0x40 else y
                for xx in range(8):
                    sx = 7 - xx if attr & 0x20 else xx
                    c = px[sy][sx]
                    # BG palette 1 colour 1 is the cycling colour of question
                    # blocks and coins (CyclePaletteColour): any value is right
                    if attr & 7 == 1 and c == 1:
                        continue
                    if img[r * 8 + y][x * 8 + xx] != pal[c]:
                        same = False
                        break
                if not same:
                    break
            if not same:
                # animated tiles (question blocks, coins, water) are redrawn in
                # VRAM; levelmaps uses the tileset's frame from the ROM
                n = got[0] if got[0] >= 0x80 else 0x100 + got[0]
                o = (VRAM1 if bank else VRAM0) + n * 16
                rom_tile = vram[bank][n * 16:n * 16 + 16]
                bad.append((x, r, 'animated' if d[o:o + 16] != rom_tile else 'pixels', want, got))
    return (game, area, chal, s, cmp, score, total, bad, mdiff, mcmp)


def main(argv):
    if len(argv) < 3:
        sys.exit(__doc__)
    rom = open(argv[1], 'rb').read()
    key = (versions.identify(rom) or ('us',))[0]
    levels.select(rom)
    maps = {}
    for path in argv[2:]:
        res = check(rom, key, path, maps)
        name = os.path.basename(path)
        if res is None:
            print('{}  not in a level'.format(name))
            continue
        game, area, chal, s, cmp, score, total, bad, mdiff, mcmp = res
        where = '{} ${:02x}{}'.format(game, area, ' challenge' if chal else '')
        if cmp is None:
            print('{}  {}  no match ({} of {} tiles at best)'.format(name, where, score, total))
            continue
        print('{}  {}  map: {} metatiles, {} differ'.format(name, where, mcmp, len(mdiff)))
        for c, r, want, got in mdiff:
            print('    metatile col {:3d} row {:2d}  levels.py ${:02x}  game ${:02x}'.format(c, r, want, got))
        anim = sum(1 for b in bad if b[2] == 'animated')
        real = [b for b in bad if b[2] != 'animated']
        print('{}  {}  columns {}-{}  {} tiles on screen, {} differ{}'.format(
            name, where, s, s + 31, cmp, len(real),
            ' ({} more are animated tiles)'.format(anim) if anim else ''))
        for x, r, how, want, got in real:
            print('    col {:3d} row {:2d}  {:6s} map ${:02x}/{:02x}  game ${:02x}/{:02x}'.format(
                x, r, how, want[0], want[1], got[0], got[1]))


if __name__ == '__main__':
    main(sys.argv)
