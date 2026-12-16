#!/usr/bin/env python3
"""Merge tracer outputs into the compressed files kept in tools/trace/.

usage: merge.py KIND OUT.gz IN...
  KIND = cdl | gfx   byte maps, OR-ed together
  KIND = pal         palette observations, counts summed
  KIND = spr         sprite groups (TRACER_SPRITES text), counts summed
  KIND = scr         screens (TRACER_SCREENS text), counts summed, the most
                     frequent per game state kept
  KIND = rd          data-read map (TRACER_READS: reader and caller, int32
                     each, per ROM byte): the first input with a reader wins
"""
import gzip
import struct
import sys
from collections import Counter

# screens kept per game state (as tools/tracer/tracer.c scrKeep)
KEEP = {0x41: 160, 0x2c: 96, 0x20: 48, 0x21: 48, 0x25: 48, 0x26: 48}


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
    elif kind == 'scr':
        c, scroll = Counter(), {}
        for p in ins:
            for line in read(p).decode().splitlines():
                parts = line.split(' ', 4)
                if len(parts) != 5:
                    continue
                key = (int(parts[0], 16), parts[4])
                c[key] += int(parts[1])
                scroll.setdefault(key, (parts[2], parts[3]))
        by_state = {}
        for (st, body), n in c.items():
            by_state.setdefault(st, []).append((n, body))
        lines = []
        for st in sorted(by_state):
            for n, body in sorted(by_state[st], key=lambda t: (-t[0], t[1]))[:KEEP.get(st, 24)]:
                x, y = scroll[(st, body)]
                lines.append('{:02x} {} {} {} {}\n'.format(st, n, x, y, body))
        data = ''.join(lines).encode()
    elif kind == 'rd':
        acc = None
        for p in ins:
            d = read(p)
            v = struct.unpack('<%di' % (len(d) // 4), d)
            if acc is None:
                acc = list(v)
            else:
                for i in range(0, len(v), 2):
                    if v[i] and not acc[i]:
                        acc[i], acc[i + 1] = v[i], v[i + 1]
        data = struct.pack('<%di' % len(acc), *acc)
    else:
        sys.exit('unknown kind ' + kind)
    with gzip.GzipFile(out, 'wb', mtime=0) as g:
        g.write(data)


if __name__ == '__main__':
    main()
