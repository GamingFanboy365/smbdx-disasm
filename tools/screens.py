#!/usr/bin/env python3
"""Draw the game's screens (title, menus, world map, ...) as the game builds
them, in their real colours.

usage: screens.py baserom.gbc OUTDIR [screens.txt[.gz] ...] [--max N]

The input comes from the tracer (TRACER_SCREENS=..., see
tools/tracer/tracer.c): for each game state, the background map (32x32
tiles) and the window map with the ROM offset of every tile, each cell's
attribute, the BG palettes and the scroll and window positions.  Only the
layout is recorded; the pixels are read from your ROM here.  Level play is
left out (see levelmaps.py).

Output, per game state (names from tools/symbols.txt):
  OUTDIR/SS_name/NNN.png       what was on screen: 160x144, the background
                               at its scroll position with the window on top
  OUTDIR/SS_name/NNN_map.png   the whole 256x256 background map
  OUTDIR/SS_name/NNN_win.png   the whole window map, when one was shown
  OUTDIR/index.txt             every screen with how often it was seen
Screens are ordered by how often they were seen; at most --max per state
(default 8).  The picture galleries (Mystery Room, Album, Challenge and VS
results) get one screen per picture instead.  Sprites are not drawn here (see sprites.py).  A tile the
tracer could not find in the ROM byte for byte is drawn as a grey hatch.
"""
import collections
import gzip
import os
import sys

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import gfx  # noqa: E402
import sprites  # noqa: E402

HATCH = [[(96, 96, 96, 255) if (x + y) % 4 == 0 else (160, 160, 160, 255) for x in range(8)] for y in range(8)]


def rgb555(v):
    r, g, b = v & 31, (v >> 5) & 31, (v >> 10) & 31
    return ((r << 3) | (r >> 2), (g << 3) | (g >> 2), (b << 3) | (b >> 2), 255)


def load(paths):
    """state -> Counter{(scx, scy, lcdc, wx, wy, pals, bg, win): count}"""
    states = collections.defaultdict(collections.Counter)
    for p in paths:
        op = gzip.open if p.endswith('.gz') else open
        with op(p, 'rt') as f:
            for line in f:
                head, _, rest = line.rstrip('\n').partition('|')
                parts = head.split()
                if len(parts) != 7:
                    continue
                state, count, scx, scy = int(parts[0], 16), int(parts[1]), int(parts[2]), int(parts[3])
                lcdc, wx, wy = int(parts[4], 16), int(parts[5]), int(parts[6])
                pals, bg, win = rest.split('|')
                key = (lcdc, wx, wy, pals, bg, win)
                states[state][key] += count
                states[state].setdefault(('scroll',) + key, (scx, scy))
    return states


def tile_pixels(rom, o):
    t = rom[o:o + 16]
    return [[((t[2 * y] >> (7 - x)) & 1) | (((t[2 * y + 1] >> (7 - x)) & 1) << 1)
             for x in range(8)] for y in range(8)]


def draw_map(rom, cells, pals, cache):
    img = [[(0, 0, 0, 255)] * 256 for _ in range(256)]
    for c, cell in enumerate(cells):
        o, attr = cell.split('.')
        attr = int(attr, 16)
        x0, y0 = (c % 32) * 8, (c // 32) * 8
        if o == '-':
            for y in range(8):
                img[y0 + y][x0:x0 + 8] = HATCH[y]
            continue
        o = int(o, 16)
        if o not in cache:
            cache[o] = tile_pixels(rom, o)
        px, pal = cache[o], pals[attr & 7]
        for y in range(8):
            sy = 7 - y if attr & 0x40 else y
            row = px[sy]
            line = img[y0 + y]
            for x in range(8):
                line[x0 + x] = pal[row[7 - x if attr & 0x20 else x]]
    return img


# picture galleries (Mystery Room, Album, Challenge and VS results): every
# picture is its own screen, so all of them are drawn, not just --max
GALLERIES = {0x41: 160, 0x2c: 96, 0x20: 48, 0x21: 48, 0x25: 48, 0x26: 48}


def near(a, b):
    """True if two images of the same size differ in fewer than 1% of pixels."""
    if len(a) != len(b):
        return False
    limit, diff = len(a) * len(a[0]) // 100, 0
    for ra, rb in zip(a, b):
        if ra != rb:
            diff += sum(1 for x, y in zip(ra, rb) if x != y)
            if diff >= limit:
                return False
    return True


def view(bg, win, scx, scy, wx, wy):
    out = [[bg[(scy + y) & 255][(scx + x) & 255] for x in range(160)] for y in range(144)]
    if win is not None:
        for y in range(wy, 144):
            for x in range(max(wx - 7, 0), 160):
                out[y][x] = win[y - wy][x - (wx - 7)]
    return out


def main(argv):
    args = argv[1:]
    limit = 8
    if '--max' in args:
        k = args.index('--max')
        limit = int(args[k + 1])
        del args[k:k + 2]
    if len(args) < 2:
        print(__doc__)
        return 1
    rom = open(args[0], 'rb').read()
    out = args[1]
    here = os.path.dirname(os.path.abspath(__file__))
    paths = args[2:] or [os.path.join(here, 'trace', 'screens.txt.gz')]
    states = load(paths)
    names = sprites.state_names(rom, sprites.load_symbols(rom))
    cache = {}
    index = []
    total = 0
    for state in sorted(states):
        c = states[state]
        shots = sorted(((n, k) for k, n in c.items() if k[0] != 'scroll'), key=lambda t: -t[0])
        if state in GALLERIES:
            shots = shots[:GALLERIES[state]]
        else:
            shots = shots[:limit]
        d = os.path.join(out, '{:02x}_{}'.format(state, sprites.slug(names.get(state, 'state'))))
        os.makedirs(d, exist_ok=True)
        kept = []
        i = -1
        for n, key in shots:
            lcdc, wx, wy, pals, bg, win = key
            scx, scy = c[('scroll',) + key]
            pals = [[rgb555((int(p, 16) >> (16 * k)) & 0x7fff) for k in range(4)] for p in pals.split(',')]
            bgimg = draw_map(rom, bg.split(), pals, cache)
            winimg = draw_map(rom, win.split(), pals, cache) if win.strip() else None
            shown = view(bgimg, winimg, scx, scy, wx, wy)
            if state in GALLERIES:
                # one screen per picture: skip a screen that one already drawn
                # would show (scrolled to the same place) but for a blinking
                # arrow or cursor
                if any(near(shown, view(kb, kw, scx, scy, wx, wy)) for kb, kw in kept):
                    continue
                kept.append((bgimg, winimg))
            i += 1
            gfx.write_png_rgba(os.path.join(d, '{:03d}_map.png'.format(i)), bgimg)
            if winimg:
                gfx.write_png_rgba(os.path.join(d, '{:03d}_win.png'.format(i)), winimg)
            gfx.write_png_rgba(os.path.join(d, '{:03d}.png'.format(i)), shown)
            unknown = (bg + ' ' + win).count('-.')
            index.append('{}/{:03d}.png  seen {} times{}'.format(
                os.path.basename(d), i, n, ', {} tiles not found in the ROM'.format(unknown) if unknown else ''))
            total += 1
    with open(os.path.join(out, 'index.txt'), 'w') as f:
        f.write('\n'.join(index) + '\n')
    print('{} screens in {} game states'.format(total, len(states)))
    return 0


if __name__ == '__main__':
    sys.exit(main(sys.argv))
