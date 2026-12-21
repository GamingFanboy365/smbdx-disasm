#!/usr/bin/env python3
"""Map of the remaining data regions of Super Mario Bros. Deluxe (USA, Europe):
screen tilemaps, picture tiles, small tables and pointer tables that the menus,
Album, Toy Box, Mystery Room, printer and title screens read.

usage: python3 -I tools/datamap.py ROM [--map FILE] [--layout FILE] COMMAND ...

       python3 -I tools/datamap.py ROM list [FORMAT]
       python3 -I tools/datamap.py ROM show NAME|bank:addr
       python3 -I tools/datamap.py ROM check
       python3 -I tools/datamap.py ROM stats

  list   every region: bank:start-end (exclusive), format, name
  show   one region decoded by its format (see FORMATS)
  check  sanity checks: regions in bounds, no overlaps, pointer tables point
         at ROM addresses, sizes fit their format
  stats  bytes per format

  --map FILE     use another map: the other releases keep their own, for the
                 data they copy from their ROM (tools/versions/KEY.datamap.txt,
                 addresses in that release's ROM; see docs/versions.md)
  --layout FILE  with check: also report the bytes of that release's layout
                 file (layout-KEY.txt, its VINCBIN ranges) that no entry covers

The regions are listed in tools/datamap.txt, one per line:

    BB:SSSS BB:EEEE FORMAT Name ; what it is -- who reads it

with EEEE exclusive.  Every entry comes from reading the code that loads or
indexes the data (the reader is named after "--"); docs/data.md describes
the formats.

regions(rom) returns [(start, end_exclusive, name)] file offsets;
tile_regions() returns the 2bpp tile ranges, which the extractor writes as
PNG like the graphics seen in the trace.
"""
import os
import sys

HERE = os.path.dirname(os.path.abspath(__file__))
MAP = os.path.join(HERE, 'datamap.txt')
BANK = 0x4000

# FORMAT -> description (docs/data.md has the details)
FORMATS = {
    'tiles':    '2bpp tiles, 16 bytes each',
    'screen':   '20x18 screen tilemap: 360 tile numbers, then 360 attribute bytes (row by row)',
    'map':      'WxH tile numbers, row by row (map:WxH)',
    'attrmap':  'WxH CGB attribute bytes, row by row (attrmap:WxH)',
    'tilemap':  'WxH tile numbers followed by WxH attributes (tilemap:WxH)',
    'palette':  'CGB palettes, 4 little-endian RGB555 colours (8 bytes) each',
    'farptrs':  'far pointers: dw address, db bank',
    'ptrs':     'near pointers: dw address (same bank, or the bank in ptrs:BB)',
    'jumptable': 'dw code addresses indexed by a state number',
    'sprites':  'sprite lists: 4 bytes per sprite (Y, X, tile, attributes)',
    'table':    'small fixed-size table; the entry layout is in the description',
    'text':     'message text in the game\'s character code',
    'inputs':   'recorded joypad input',
    'farcall':  'inline operand of an rst $10 far call (dw address, db bank)',
    'ramcode':  'code copied to RAM and run there (disassemble it at its RAM address)',
    'packet':   'Game Boy Printer packet template',
    'unused':   'data nothing reads (left over); the description says what it looks like',
    'level':    'area, enemy or Challenge overlay data (docs/levels.md, tools/levels.py)',
    'music':    'song or sound-effect data (docs/music.md, tools/music.py)',
}


def off(b, a):
    return a if b == 0 else b * BANK + (a - 0x4000)


def parse_ba(t):
    b, a = t.split(':')
    return int(b, 16), int(a, 16)


def load(path=MAP):
    out = []
    for line in open(path):
        line = line.rstrip('\n')
        if not line.strip() or line.lstrip().startswith('#'):
            continue
        head, _, desc = line.partition(';')
        f = head.split()
        sb, sa = parse_ba(f[0])
        eb, ea = parse_ba(f[1])
        fmt, name = f[2], f[3]
        s = off(sb, sa)
        e = off(eb, ea) if ea != 0x8000 else (eb + 1) * BANK
        out.append({'start': s, 'end': e, 'format': fmt, 'name': name,
                    'desc': desc.strip()})
    return out


def regions(rom=None):
    return sorted((r['start'], r['end'], r['name']) for r in load())


def pointer_tables(rom=None):
    """(start, end, typ) of every ptrs / farptrs region: typ is 'near',
    ('near', bank) for ptrs:BB, or 'far'."""
    out = []
    for r in load():
        f = r['format']
        if f == 'farptrs':
            out.append((r['start'], r['end'], 'far'))
        elif f == 'ptrs':
            out.append((r['start'], r['end'], 'near'))
        elif f.startswith('ptrs:'):
            out.append((r['start'], r['end'], ('near', int(f[5:], 16))))
    return out


def pointers(rom=None):
    """Every pointer in the pointer tables: (file offset, typ), as
    tools/disasm.py add_data_pointers takes them."""
    out = []
    for s, e, typ in pointer_tables(rom):
        n = 3 if typ == 'far' else 2
        out += [(p, typ) for p in range(s, e - n + 1, n)]
    return out


def tile_regions(rom=None):
    return sorted((r['start'], r['end'], r['name']) for r in load()
                  if r['format'] == 'tiles')


def ba(o):
    return '%02x:%04x' % (o // BANK, o if o < BANK else 0x4000 + o % BANK)


def dims(fmt, default=(20, 18)):
    if ':' in fmt:
        w, h = fmt.split(':')[1].split('x')
        return int(w), int(h)
    return default


def show(rom, r):
    s, e, fmt = r['start'], r['end'], r['format']
    data = rom[s:e]
    base = fmt.split(':')[0]
    print('%s-%s %s %s (%d bytes)' % (ba(s), ba(e), fmt, r['name'], e - s))
    print('  ' + r['desc'])

    def grid(block, w, title):
        print(title)
        for y in range(0, len(block), w):
            print('  ' + ' '.join('%02x' % v for v in block[y:y + w]))

    if base in ('screen', 'tilemap', 'map', 'attrmap'):
        w, h = dims(fmt)
        n = w * h
        k = 0
        while k + n <= len(data):
            if base in ('screen', 'tilemap'):
                grid(data[k:k + n], w, ' tiles @%s' % ba(s + k))
                grid(data[k + n:k + 2 * n], w, ' attributes @%s' % ba(s + k + n))
                k += 2 * n
            else:
                grid(data[k:k + n], w, ' %s @%s' % ('tiles' if base == 'map' else 'attributes', ba(s + k)))
                k += n
        if k < len(data):
            grid(data[k:], w, ' rest')
    elif base == 'palette':
        for p in range(0, len(data) - 7, 8):
            cols = [data[p + 2 * i] | data[p + 2 * i + 1] << 8 for i in range(4)]
            print('  %s  ' % ba(s + p) + '  '.join(
                '%04x #%02x%02x%02x' % (c, (c & 31) * 255 // 31, (c >> 5 & 31) * 255 // 31,
                                         (c >> 10 & 31) * 255 // 31) for c in cols))
    elif base in ('farptrs', 'farcall'):
        for p in range(0, len(data) - 2, 3):
            a = data[p] | data[p + 1] << 8
            print('  %s  %02x:%04x' % (ba(s + p), data[p + 2], a))
    elif base in ('ptrs', 'jumptable'):
        bank = int(fmt.split(':')[1], 16) if ':' in fmt else s // BANK
        for p in range(0, len(data) - 1, 2):
            a = data[p] | data[p + 1] << 8
            print('  %s  %02x:%04x' % (ba(s + p), bank if a >= 0x4000 else 0, a))
    elif base == 'sprites':
        for p in range(0, len(data) - 3, 4):
            y, x, t, at = data[p:p + 4]
            print('  %s  y=%3d x=%3d tile=%02x attr=%02x' % (ba(s + p), y, x, t, at))
    elif base == 'tiles':
        print('  %d tiles; written as PNG by the extractor (gfx/)' % (len(data) // 16))
    else:
        for p in range(0, len(data), 16):
            print('  %s  ' % ba(s + p) + ' '.join('%02x' % v for v in data[p:p + 16]))


def check(rom, rs):
    bad = 0
    last = None
    for r in sorted(rs, key=lambda r: r['start']):
        s, e, fmt = r['start'], r['end'], r['format']
        base = fmt.split(':')[0]
        if base not in FORMATS:
            print('unknown format', fmt, r['name']); bad += 1
        if not (0 <= s < e <= len(rom)) or s // BANK != (e - 1) // BANK:
            print('bad range', ba(s), ba(e), r['name']); bad += 1
        if last and s < last['end']:
            print('overlap', last['name'], r['name']); bad += 1
        if base == 'tiles' and (e - s) % 16:
            print('tiles not a multiple of 16', r['name']); bad += 1
        if base == 'screen' and (e - s) % 720:
            print('screen not a multiple of 720', r['name']); bad += 1
        if base in ('map', 'attrmap', 'tilemap'):
            w, h = dims(fmt)
            n = w * h * (2 if base == 'tilemap' else 1)
            if (e - s) % n:
                print('map size', r['name'], e - s, n); bad += 1
        if base == 'palette' and (e - s) % 2:
            print('palette odd size', r['name']); bad += 1
        if base in ('farptrs', 'farcall'):
            for p in range(s, e - 2, 3):
                a = rom[p] | rom[p + 1] << 8
                if not (0x4000 <= a < 0x8000 or (rom[p + 2] == 0 and (a < 0x4000 or a >= 0xa000))) or rom[p + 2] >= len(rom) // BANK:
                    print('far pointer out of range', r['name'], ba(p)); bad += 1
                    break
        last = r if not last or r['end'] > last['end'] else last
    return bad


def version_ranges(layout):
    """(start, end) file offsets of a release's own data (the bin lines of
    its layout-KEY.txt, which hold the VINCBIN ranges)."""
    out = []
    for line in open(layout):
        f = line.split()
        if len(f) == 4 and f[0] == 'bin':
            out.append((int(f[2], 16), int(f[3], 16)))
    return out


def covered(rs, ranges):
    """(covered, total) bytes of ranges that some region covers."""
    cov = set()
    for r in rs:
        cov.update(range(r['start'], r['end']))
    total = sum(e - s for s, e in ranges)
    return sum(1 for s, e in ranges for o in range(s, e) if o in cov), total


def main():
    args = sys.argv[1:]

    def opt(name):
        if name in args:
            i = args.index(name)
            v = args[i + 1]
            del args[i:i + 2]
            return v
    path, layout = opt('--map') or MAP, opt('--layout')
    if len(args) < 2:
        sys.exit(__doc__)
    sys.argv = [sys.argv[0]] + args
    rom = open(sys.argv[1], 'rb').read()
    cmd = sys.argv[2]
    rs = load(path)
    if cmd == 'list':
        want = sys.argv[3] if len(sys.argv) > 3 else None
        for r in sorted(rs, key=lambda r: r['start']):
            if want and r['format'].split(':')[0] != want:
                continue
            print('%s-%s %-13s %s' % (ba(r['start']), ba(r['end']), r['format'], r['name']))
    elif cmd == 'show':
        key = sys.argv[3]
        hit = None
        if ':' in key:
            o = off(*parse_ba(key))
            hit = [r for r in rs if r['start'] <= o < r['end']]
        else:
            hit = [r for r in rs if r['name'] == key]
        if not hit:
            sys.exit('not found: ' + key)
        show(rom, hit[0])
    elif cmd == 'check':
        n = check(rom, rs)
        print('%d regions, %d problems' % (len(rs), n))
        if layout:
            vr = version_ranges(layout)
            c, t = covered(rs, vr)
            print('%d of %d bytes of %s covered' % (c, t, layout))
            cov = set()
            for r in rs:
                cov.update(range(r['start'], r['end']))
            for a, b in vr:
                o = a
                while o < b:
                    if o in cov:
                        o += 1
                        continue
                    j = o
                    while j < b and j not in cov:
                        j += 1
                    print('  not covered: %s-%s (%d)' % (ba(o), ba(j), j - o))
                    o = j
            n += t - c
        sys.exit(1 if n else 0)
    elif cmd == 'stats':
        from collections import Counter
        c = Counter()
        for r in rs:
            c[r['format'].split(':')[0]] += r['end'] - r['start']
        for k, v in c.most_common():
            print('%-10s %7d' % (k, v))
        print('%-10s %7d' % ('total', sum(c.values())))
    else:
        sys.exit(__doc__)


if __name__ == '__main__':
    main()
