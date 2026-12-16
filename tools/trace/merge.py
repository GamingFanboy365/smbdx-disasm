#!/usr/bin/env python3
"""Merge tracer outputs into the compressed files kept in tools/trace/.

usage: merge.py KIND OUT.gz IN...
  KIND = cdl | gfx   byte maps, OR-ed together
  KIND = pal         palette observations, counts summed
  KIND = spr         sprite groups (TRACER_SPRITES text), counts summed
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
    elif kind == 'spr':
        c = Counter()
        for p in ins:
            for line in read(p).decode().splitlines():
                head, bar, body = line.partition('|')
                parts = head.split()
                if not bar or len(parts) != 4:
                    continue
                c[(' '.join(parts[:3]), body)] += int(parts[3])
        data = ''.join('{} {}|{}\n'.format(h, n, b) for (h, b), n in sorted(c.items())).encode()
    else:
        sys.exit('unknown kind ' + kind)
    with gzip.GzipFile(out, 'wb', mtime=0) as g:
        g.write(data)


if __name__ == '__main__':
    main()
