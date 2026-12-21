#!/usr/bin/env python3
"""Extract the game's graphics and bulk data from your own ROM.

usage: extract.py baserom.gbc layout.txt
       extract.py baserom-KEY.gbc layout-KEY.txt   (another version's own data)

For every region listed in layout.txt (written by tools/disasm.py):
  gfx  -> gfx/<name>.png   2bpp tiles as grayscale PNG, 16 tiles per row
                           (white = colour 0); the build converts it back
                           with rgbgfx, so you can edit it
  bin  -> data/<name>.bin  raw bytes (level data, tilemaps, ...)

Existing files are never overwritten, so your edits are kept, unless the
layout changed and a file no longer has the region's size: then the old file
is kept as <file>.bak and the region extracted again.
"""
import os
import sys

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import gfx  # noqa: E402


def png_tiles(path):
    """Number of 8x8 tiles in a PNG, from its IHDR (width, height)."""
    with open(path, 'rb') as f:
        head = f.read(24)
    w = int.from_bytes(head[16:20], 'big')
    h = int.from_bytes(head[20:24], 'big')
    return (w // 8) * (h // 8)


def stale(path, ok):
    """True if path is missing, or exists but fails ok(path) (moved to .bak)."""
    if not os.path.exists(path):
        return True
    if ok(path):
        return False
    os.replace(path, path + '.bak')
    print('{}: layout changed, re-extracted (old file kept as {}.bak)'.format(path, path))
    return True


def main():
    rom = open(sys.argv[1], 'rb').read()
    made = 0
    for line in open(sys.argv[2]):
        if not line.strip() or line.startswith('#'):
            continue
        kind, name, a, b = line.split()
        a, b = int(a, 16), int(b, 16)
        data = rom[a:b]
        if kind == 'gfx':
            path = os.path.join('gfx', name + '.png')
            tiles = (b - a) // 16
            if stale(path, lambda p: png_tiles(p) >= tiles > png_tiles(p) - 16):
                os.makedirs(os.path.dirname(path), exist_ok=True)
                gfx.write_png(path, gfx.tiles_to_pixels(data))
                made += 1
        else:
            path = os.path.join('data', name + '.bin')
            if stale(path, lambda p: os.path.getsize(p) == b - a):
                os.makedirs(os.path.dirname(path), exist_ok=True)
                with open(path, 'wb') as f:
                    f.write(data)
                made += 1
    print('extracted {} files'.format(made))


if __name__ == '__main__':
    main()
