#!/usr/bin/env python3
"""Merge tracer outputs into the compressed files kept in tools/trace/.

usage: merge.py KIND OUT.gz IN...
  KIND = cdl | gfx   byte maps, OR-ed together
  KIND = pal         palette observations, counts summed
"""
import gzip
import struct
import sys
from collections import Counter


def read(path):
    op = gzip.open if path.endswith('.gz') else open
    with op(path, 'rb') as f:
        return f.read()


def main():
    kind, out, ins = sys.argv[1], sys.argv[2], sys.argv[3:]
    if kind in ('cdl', 'gfx'):
        acc = bytearray()
        for p in ins:
            d = read(p)
            if len(acc) < len(d):
                acc.extend(bytes(len(d) - len(acc)))
            for i, v in enumerate(d):
                acc[i] |= v
        data = bytes(acc)
    elif kind == 'pal':
        c = Counter()
        for p in ins:
            for tile, obj, pal, count, _ in struct.iter_unpack('<iIQII', read(p)):
                c[(tile, obj, pal)] += count
        data = b''.join(struct.pack('<iIQII', t, o, p, n, 0) for (t, o, p), n in sorted(c.items()))
    else:
        sys.exit('unknown kind ' + kind)
    with gzip.GzipFile(out, 'wb', mtime=0) as g:
        g.write(data)


if __name__ == '__main__':
    main()
