#!/usr/bin/env python3
"""List the parts of the ROM that are not yet labelled or decoded, with the
code that reads them.

usage: gaps.py baserom.gbc [--reads reads.bin[.gz]] [--min N] [--all]

Runs the same analysis as `make disasm` (tools/disasm.py with the traces in
tools/trace/) and the progress tracker (tools/progress.py), then prints:
  * per bank, how many bytes are unlabelled and how many data bytes are not
    in a decoded format;
  * every undecoded run of at least --min bytes (default 16), largest first,
    with the routines that read it, from the data-read trace
    (tools/trace/reads.bin.gz by default; TRACER_READS in the tracer), as
    "reader <- call site" with the number of bytes each one read.
Reader names come from smbdx.sym when it exists (after `make`), else from
tools/symbols.txt.  "never read" means no trace has seen the game read the
run: unreached content, leftovers, or data read only in unexplored modes.
--all prints every run instead of the 200 largest.
"""
import collections
import gzip
import os
import struct
import sys

HERE = os.path.dirname(os.path.abspath(__file__))
sys.path.insert(0, HERE)
import disasm  # noqa: E402
import palettes  # noqa: E402
import progress  # noqa: E402


def opener(p):
    return gzip.open if p.endswith('.gz') else open


def analyse(rom):
    syms = disasm.load_symbols(os.path.join(HERE, 'symbols.txt'))
    d = disasm.Disassembler(rom, syms)
    with opener(os.path.join(HERE, 'trace', 'smbdx.cdl.gz'))(os.path.join(HERE, 'trace', 'smbdx.cdl.gz'), 'rb') as f:
        cdl = f.read()
    for i, v in enumerate(cdl[:len(rom)]):
        if v:
            d.executed[i] = 1
    entries = [(0x100, 'Jump'), (0x150, 'Jump')]
    entries += [(disasm.rom_off(b, a), 'Func') for b, a in disasm.CODE_ENTRIES]
    entries += [(v, 'Call') for v in (0x00, 0x08, 0x10, 0x18, 0x40, 0x48, 0x50, 0x58, 0x60)]
    d.analyze(entries)
    gpath = os.path.join(HERE, 'trace', 'gfx.map.gz')
    with gzip.open(gpath) as f:
        gmap = bytearray(f.read()[:len(rom)])
    disasm.add_datamap_tiles(rom, gmap)
    d.not_gfx = [(s, e) for s, e, _ in palettes.regions(rom)] + disasm.datamap_not_tiles()
    regions = d.compute_external(gmap)
    fill = progress.fill_map(rom)
    decoded = bytearray(len(rom))
    for s, e, k in regions:
        if k == 'gfx':
            decoded[s:e] = b'\1' * (e - s)
    for s, e, _ in progress.decoder_regions(rom):
        decoded[s:e] = b'\1' * (e - s)
    unk = bytearray(len(rom))
    und = bytearray(len(rom))
    for i in range(len(rom)):
        k = d.kind[i]
        c = k in (disasm.CODE, disasm.CODE_CONT)
        h = 0x100 <= i < 0x150
        if not (c or h or k == disasm.DATA or decoded[i] or (fill[i] and not c)):
            unk[i] = 1
        if not (c or h or fill[i]) and not decoded[i]:
            und[i] = 1
    return unk, und


def load_names():
    """sorted [(rom offset, name)] of code labels"""
    names = []
    sym = os.path.join(HERE, '..', 'smbdx.sym')
    path = sym if os.path.exists(sym) else os.path.join(HERE, 'symbols.txt')
    for line in open(path):
        line = line.split(';')[0].split()
        if len(line) < 2 or ':' not in line[0]:
            continue
        b, a = line[0].split(':')
        try:
            b, a = int(b, 16), int(a, 16)
        except ValueError:
            continue
        if a >= 0x8000 or '.' in line[1]:
            continue
        names.append((disasm.rom_off(b, a) if a >= 0x4000 else a, line[1]))
    names.sort()
    return names


def where(names, off):
    import bisect
    k = bisect.bisect_right(names, (off, '\uffff')) - 1
    if k < 0:
        return '${:06x}'.format(off)
    o, n = names[k]
    return n if o == off else '{}+{}'.format(n, off - o)


def fmt(off):
    b = off >> 14
    return '{:02x}:{:04x}'.format(b, (off & 0x3fff) + (0x4000 if b else 0))


def runs(m):
    out, i = [], 0
    while i < len(m):
        if m[i]:
            j = i
            while j < len(m) and m[j]:
                j += 1
            out.append((i, j))
            i = j
        else:
            i += 1
    return out


def main(argv):
    args = argv[1:]
    reads_path = os.path.join(HERE, 'trace', 'reads.bin.gz')
    minimum, show_all = 16, '--all' in args
    args = [a for a in args if a != '--all']
    if '--reads' in args:
        k = args.index('--reads')
        reads_path = args[k + 1]
        del args[k:k + 2]
    if '--min' in args:
        k = args.index('--min')
        minimum = int(args[k + 1])
        del args[k:k + 2]
    if not args:
        sys.exit(__doc__)
    rom = open(args[0], 'rb').read()
    unk, und = analyse(rom)
    reads = None
    if os.path.exists(reads_path):
        with opener(reads_path)(reads_path, 'rb') as f:
            data = f.read()
        reads = struct.unpack('<%di' % (len(data) // 4), data)
    names = load_names()
    print('bank  unlabelled  undecoded')
    for b in range(len(rom) // 0x4000):
        s = slice(b * 0x4000, (b + 1) * 0x4000)
        u, v = sum(unk[s]), sum(und[s])
        if u or v:
            print('{:02x}    {:6d}      {:6d}'.format(b, u, v))
    print('total {:,} unlabelled, {:,} undecoded\n'.format(sum(unk), sum(und)))
    rs = [r for r in runs(und) if r[1] - r[0] >= minimum]
    rs.sort(key=lambda r: r[0] - r[1])
    if not show_all:
        rs = rs[:200]
    for s, e in rs:
        who = collections.Counter()
        if reads:
            for i in range(s, e):
                r, c = reads[2 * i] - 1, reads[2 * i + 1] - 1
                if r < 0:
                    continue
                n = where(names, r) if r < 0x7f000000 else 'RAM ${:04x}'.format(r & 0xffff)
                if c >= 0:
                    n += ' <- ' + where(names, c)
                who[n] += 1
        readers = ', '.join('{} ({})'.format(n, c) for n, c in who.most_common(3)) or 'never read'
        print('{}-{} {:6d} {:<10} {}'.format(fmt(s), fmt(e - 1)[3:], e - s,
                                             'unlabelled' if unk[s] else 'data', readers))
    return 0


if __name__ == '__main__':
    sys.exit(main(sys.argv))
