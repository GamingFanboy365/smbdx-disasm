#!/usr/bin/env python3
"""Extract the game's graphics and bulk data from your own ROM.

usage: extract.py baserom.gbc layout.txt

For every region listed in layout.txt (written by tools/disasm.py):
  gfx  -> gfx/<name>.png   2bpp tiles as grayscale PNG, 16 tiles per row
                           (white = colour 0); the build converts it back
                           with rgbgfx, so you can edit it
  bin  -> data/<name>.bin  raw bytes (level data, tilemaps, ...)

Existing files are never overwritten, so your edits are kept.
"""
import os
import sys

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import gfx  # noqa: E402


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
            if not os.path.exists(path):
                os.makedirs('gfx', exist_ok=True)
                gfx.write_png(path, gfx.tiles_to_pixels(data))
                made += 1
        else:
            path = os.path.join('data', name + '.bin')
            if not os.path.exists(path):
                os.makedirs('data', exist_ok=True)
                with open(path, 'wb') as f:
                    f.write(data)
                made += 1
    print('extracted {} files'.format(made))


if __name__ == '__main__':
    main()
