#!/usr/bin/env python3
"""Draw the game's sprites as the game assembles them, in their real colours.

usage: sprites.py baserom.gbc OUTDIR [sprites.txt[.gz] ...] [--scale N] [--max N]

--max is the most frames kept per owner (default 256), --scale enlarges.

The input comes from the tracer (TRACER_SPRITES=..., see tools/tracer/tracer.c):
every group of OAM entries that one owner drew in one frame, with the ROM
offset of each sprite's tile(s), its OAM attribute and its OBJ palette.  Only
the layout is recorded; the pixels are read from your ROM here.

Owners:
  P  the player, by sprite set (wPlayerSpriteSet)
  O  an object, by object type (names from tools/levels.py)
  S  other sprites on a screen, by game state (names from tools/symbols.txt)

Output:
  OUTDIR/player/set_XX/NNN.png            one PNG per distinct frame
  OUTDIR/objects/TT_name/NNN.png
  OUTDIR/screens/SS_name/NNN.png
  OUTDIR/.../sheet.png                    all frames of that folder, 16 per row
  OUTDIR/index.txt                        every folder: frames, times seen

Frames are ordered by how often they were seen.  A frame that is part of a
bigger frame of the same owner (an object half off screen) is left out.
Colour 0 is transparent.  Run it again after more tracing or decoding: the
output only gets more complete.
"""
import collections
import gzip
import os
import re
import sys

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import gfx  # noqa: E402

HERE = os.path.dirname(os.path.abspath(__file__))


def load_groups(paths):
    """(kind, arg) -> Counter{frame: count}; a frame is a tuple of sprites
    (y, x, tile0, tile1, attr, palette) plus the tall flag."""
    owners = collections.defaultdict(collections.Counter)
    for p in paths:
        op = gzip.open if p.endswith('.gz') else open
        with op(p, 'rt') as f:
            for line in f:
                head, _, body = line.rstrip('\n').partition('|')
                parts = head.split()
                if len(parts) != 4 or not body:
                    continue
                kind, arg, tall, count = parts[0], int(parts[1]), int(parts[2]), int(parts[3])
                spr = []
                for s in body.rstrip(';').split(';'):
                    y, x, t0, t1, attr, pal = s.split(',')
                    spr.append((int(y), int(x), int(t0, 16),
                                int(t1, 16) if t1 not in ('ffffffff', '-1') else -1,
                                int(attr, 16), int(pal, 16)))
                owners[(kind, arg)][(tall, tuple(spr))] += count
    return owners


def is_part(small, big):
    """True if every sprite of small appears in big at one common offset."""
    if len(small[1]) >= len(big[1]) or small[0] != big[0]:
        return False
    bset = set(big[1])
    s0 = small[1][0]
    for b in big[1]:
        if b[2:] != s0[2:]:
            continue
        dy, dx = b[0] - s0[0], b[1] - s0[1]
        if all((s[0] + dy, s[1] + dx) + s[2:] in bset for s in small[1]):
            return True
    return False


def draw(rom, frame, scale=1):
    tall, spr = frame
    h = 16 if tall else 8
    W = max(s[1] for s in spr) + 8
    H = max(s[0] for s in spr) + h
    canvas = [[(0, 0, 0, 0)] * W for _ in range(H)]
    # lower OAM index wins: draw the last entry first
    for y0, x0, t0, t1, attr, pal in reversed(spr):
        cols = [gfx.rgb555((pal >> (16 * i)) & 0x7fff) for i in range(4)]
        tiles = [t0, t1] if tall else [t0]
        if attr & 0x40 and tall:
            tiles.reverse()
        for k, t in enumerate(tiles):
            data = rom[t:t + 16]
            for row in range(8):
                lo, hi = data[row * 2], data[row * 2 + 1]
                yy = row if not attr & 0x40 else 7 - row
                for col in range(8):
                    bit = 7 - col
                    c = ((hi >> bit) & 1) << 1 | ((lo >> bit) & 1)
                    if not c:
                        continue
                    xx = col if not attr & 0x20 else 7 - col
                    canvas[y0 + k * 8 + yy][x0 + xx] = cols[c]
    if scale > 1:
        canvas = [[p for p in row for _ in range(scale)] for row in canvas for _ in range(scale)]
    return canvas


def sheet(images, gap=4, per_row=16):
    """All frames in rows of per_row, top-aligned."""
    rows = [images[i:i + per_row] for i in range(0, len(images), per_row)]
    W = max(sum(len(im[0]) for im in r) + gap * (len(r) + 1) for r in rows)
    heights = [max(len(im) for im in r) for r in rows]
    H = sum(heights) + gap * (len(rows) + 1)
    out = [[(0, 0, 0, 0)] * W for _ in range(H)]
    y = gap
    for r, h in zip(rows, heights):
        x = gap
        for im in r:
            for yy, row in enumerate(im):
                out[y + yy][x:x + len(row)] = row
            x += len(im[0]) + gap
        y += h + gap
    return out


def load_symbols(rom=None):
    """(bank, address) -> name, from tools/symbols.txt; for another release
    (`rom` given), from the smbdx_KEY.sym that `make KEY` writes, if there."""
    syms = {}
    path = os.path.join(HERE, 'symbols.txt')
    if rom is not None:
        import versions
        key = (versions.identify(rom) or ('us',))[0]
        alt = os.path.join(HERE, '..', 'smbdx_{}.sym'.format(key))
        if key != 'us':
            if not os.path.exists(alt):
                sys.exit('{} is missing: run `make {}` first for its names'.format(alt, key))
            path = alt
    for line in open(path):
        m = re.match(r'([0-9a-f]{2}):([0-9a-f]{4})\s+(\S+)', line)
        if m:
            syms[(int(m.group(1), 16), int(m.group(2), 16))] = m.group(3)
    return syms


OBJECT_UPDATE_TABLE = (0x06, 0x6462)   # far pointer per object type 1-100


def object_names(rom, syms):
    """Object type -> name: the level reader's name, else the name of the
    type's update routine (UpdateBulletBillShot -> BulletBillShot)."""
    names = {}
    b, a = next(((b, a) for (b, a), n in syms.items() if n == 'ObjectUpdatePointers'),
                OBJECT_UPDATE_TABLE)
    base = b * 0x4000 + a - 0x4000
    for t in range(1, 101):
        p = base + 3 * (t - 1)
        addr, bank = rom[p] | rom[p + 1] << 8, rom[p + 2]
        n = syms.get((bank if addr >= 0x4000 else 0, addr))
        if n:
            names[t] = n[6:] if n.startswith('Update') else n
    # type 0 is an empty slot: sprites drawn after an object removed itself
    names[0] = 'empty_slot'
    try:
        import levels
        names.update(levels.ENEMY_NAMES)
    except Exception:
        pass
    return names


def state_names(rom, syms):
    """hGameState -> handler name, from GameStateJumptable."""
    table = next((a for (b, a), n in syms.items() if b == 0 and n == 'GameStateJumptable'), None)
    names = {}
    if table is not None:
        for i in range(0x42):
            a = rom[table + 2 * i] | rom[table + 2 * i + 1] << 8
            n = syms.get((0, a))
            if n:
                names[i] = n[len('GameState_'):] if n.startswith('GameState_') else n
    return names


def slug(s):
    return re.sub(r'[^A-Za-z0-9]+', '_', s).strip('_')


def main(argv):
    args = argv[1:]
    scale, limit = 1, 256
    if '--scale' in args:
        k = args.index('--scale')
        scale = int(args[k + 1])
        del args[k:k + 2]
    if '--max' in args:
        k = args.index('--max')
        limit = int(args[k + 1])
        del args[k:k + 2]
    if len(args) < 2:
        print(__doc__)
        return 1
    rom = open(args[0], 'rb').read()
    outdir = args[1]
    paths = args[2:] or [os.path.join(HERE, 'trace', 'sprites.txt.gz')]
    owners = load_groups(paths)
    syms = load_symbols(rom)
    onames = object_names(rom, syms)
    snames = state_names(rom, syms)
    index = []
    for (kind, arg) in sorted(owners):
        frames = owners[(kind, arg)]
        order = [f for f, _ in frames.most_common()]
        keep = []
        for f in order:
            if any(is_part(f, g) for g in order if g is not f):
                continue
            keep.append(f)
            if len(keep) >= limit:
                break
        if kind == 'P':
            sub = os.path.join('player', 'set_{:02x}'.format(arg))
        elif kind == 'O':
            sub = os.path.join('objects', '{:02x}_{}'.format(arg, slug(onames.get(arg, 'type'))))
        else:
            sub = os.path.join('screens', '{:02x}_{}'.format(arg, slug(snames.get(arg, 'state'))))
        d = os.path.join(outdir, sub)
        os.makedirs(d, exist_ok=True)
        images = []
        for n, f in enumerate(keep):
            im = draw(rom, f, scale)
            images.append(im)
            gfx.write_png_rgba(os.path.join(d, '{:03d}.png'.format(n)), im)
        gfx.write_png_rgba(os.path.join(d, 'sheet.png'), sheet(images, 4 * scale))
        seen = sum(frames.values())
        index.append('{}  {} frames (of {} recorded), seen {} times'.format(
            sub, len(keep), len(frames), seen))
    with open(os.path.join(outdir, 'index.txt'), 'w') as f:
        f.write('\n'.join(index) + '\n')
    print('{} owners, {} frames'.format(len(index), sum(
        int(l.split()[1]) for l in index)))
    return 0


if __name__ == '__main__':
    sys.exit(main(sys.argv))
