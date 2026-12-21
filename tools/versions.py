#!/usr/bin/env python3
"""The other releases of Super Mario Bros. Deluxe, compared with the one this
disassembly builds (USA, Europe).

usage: versions.py identify ROM...
       versions.py diff OTHER.gbc [--base baserom.gbc] [--sym smbdx.sym]
       versions.py progress [--readme README.md]

identify  names each ROM by its SHA-1 (see VERSIONS).
diff      aligns OTHER against the base ROM bank by bank and lists what
          changed: ranges of the base that were replaced, removed or had
          bytes inserted, named by the nearest label in smbdx.sym, and how
          far the unchanged code and data around them moved.
progress  measures every version whose ROM is in the repository root
          (baserom-us1.gbc and so on, see VERSIONS) and, with --readme,
          rewrites the version tracker in README.md between its markers.

How the alignment works: each bank of the other ROM is compared with the same
bank of the base.  Runs of 16 bytes that occur exactly once in both banks are
anchors; the longest chain of anchors in the same order on both sides is kept,
each anchor is grown into the longest identical stretch around it, and the
gaps between stretches are aligned again with shorter anchors and finally
with difflib.  Identical stretches shorter than 8 bytes are not counted as
shared.  A byte is "shared" when it lies in such a stretch, so the existing
disassembly already covers it, even if it moved.
"""
import difflib
import hashlib
import os
import re
import sys

BANK = 0x4000

# key, release name, SHA-1, file the build expects in the repository root.
# Releases that are byte-identical under two names share one entry.
VERSIONS = [
    ('us', 'USA, Europe', 'f84f26f22751b58ed57bd332274e18131660729a', 'baserom.gbc'),
    ('us1', 'USA, Europe (Rev 1)', '07295cd60ae44183ebecb013930727e0404169d5', 'baserom-us1.gbc'),
    ('us2', 'USA, Europe (Rev 2) / Europe (Rev 2)', '254f2254e9d54e2501e3e4ebe09491e03573a6a4',
     'baserom-us2.gbc'),
    ('jp', 'Japan (NP)', '94466f48d8b4f811608ce8641de5f82315cd60b5', 'baserom-jp.gbc'),
    ('jp1', 'Japan (Rev 1) (NP) / Japan (En) (Rev 1) (NP)', 'e61d564e1ff19eb4b7c62a6cd96214f2bca4b01d',
     'baserom-jp1.gbc'),
]
BY_SHA1 = {v[2]: v for v in VERSIONS}
MIN_SHARED = 8


def identify(data):
    return BY_SHA1.get(hashlib.sha1(data).hexdigest())


# ---- alignment -------------------------------------------------------------

def _unique(seq, k):
    seen = {}
    for i in range(len(seq) - k + 1):
        s = seq[i:i + k]
        seen[s] = -1 if s in seen else i
    return {s: i for s, i in seen.items() if i >= 0}


def _chain(pairs):
    """Longest chain of (i, j) increasing in both (pairs sorted by i)."""
    import bisect
    tails, tail_idx, prev = [], [], [-1] * len(pairs)
    for n, (_, j) in enumerate(pairs):
        k = bisect.bisect_left(tails, j)
        if k == len(tails):
            tails.append(j)
            tail_idx.append(n)
        else:
            tails[k] = j
            tail_idx[k] = n
        prev[n] = tail_idx[k - 1] if k else -1
    out, n = [], tail_idx[-1] if tail_idx else -1
    while n >= 0:
        out.append(pairs[n])
        n = prev[n]
    return out[::-1]


def _blocks(x, y, x0, y0, k):
    """Identical stretches (i, j, size) between x and y, offsets added."""
    if not x or not y:
        return []
    if k < 4 or (len(x) <= 1024 and len(y) <= 1024):
        m = difflib.SequenceMatcher(None, x, y, autojunk=False)
        return [(x0 + a, y0 + b, n) for a, b, n in m.get_matching_blocks() if n]
    ux, uy = _unique(x, k), _unique(y, k)
    pairs = sorted((i, uy[s]) for s, i in ux.items() if s in uy)
    anchors = _chain(pairs)
    if not anchors:
        return _blocks(x, y, x0, y0, k // 2)
    out = []
    ci = cj = 0        # everything before (ci, cj) is settled
    for i, j in anchors:
        if i < ci or j < cj or (out and i - out[-1][0] + x0 == j - out[-1][1] + y0
                                and i < out[-1][0] - x0 + out[-1][2]):
            continue
        a, b = i, j
        while a > ci and b > cj and x[a - 1] == y[b - 1]:
            a -= 1
            b -= 1
        e, f = i, j
        while e < len(x) and f < len(y) and x[e] == y[f]:
            e += 1
            f += 1
        out.extend(_blocks(x[ci:a], y[cj:b], x0 + ci, y0 + cj, k // 2))
        out.append((x0 + a, y0 + b, e - a))
        ci, cj = e, f
    out.extend(_blocks(x[ci:], y[cj:], x0 + ci, y0 + cj, k // 2))
    return out


def align(base, other):
    """Per bank: list of identical stretches (base offset, other offset, size),
    only those of at least MIN_SHARED bytes."""
    result = {}
    for bank in range(len(base) // BANK):
        x = base[bank * BANK:(bank + 1) * BANK]
        y = other[bank * BANK:(bank + 1) * BANK]
        if x == y:
            result[bank] = [(bank * BANK, bank * BANK, BANK)]
            continue
        blocks = _blocks(x, y, bank * BANK, bank * BANK, 16)
        result[bank] = [b for b in blocks if b[2] >= MIN_SHARED]
    return result


def changes(blocks, bank):
    """Gaps between identical stretches: (base start, base end, other start, other end)."""
    lo = hi = bank * BANK
    out = []
    pa, pb = lo, lo
    for a, b, n in blocks + [(lo + BANK, lo + BANK, 0)]:
        if a > pa or b > pb:
            out.append((pa, a, pb, b))
        pa, pb = a + n, b + n
    return out


# ---- reporting -------------------------------------------------------------

def load_sym(path):
    labels = []
    if path and os.path.exists(path):
        for line in open(path):
            m = re.match(r'([0-9a-f]{2}):([0-9a-f]{4}) (\S+)', line, re.I)
            if m and '.' not in m.group(3):
                b, a = int(m.group(1), 16), int(m.group(2), 16)
                if a < 0x8000:
                    labels.append((b * BANK + a - (BANK if b else 0), m.group(3)))
    labels.sort()
    return labels


def name_at(labels, off):
    import bisect
    k = bisect.bisect_right(labels, (off, '\xff')) - 1
    if k < 0:
        return '?'
    o, n = labels[k]
    return n if o == off else '%s+$%x' % (n, off - o)


def addr(off):
    b = off // BANK
    return '%02x:%04x' % (b, off % BANK + (BANK if b else 0))


def measure(base, other):
    al = align(base, other)
    shared = sum(n for blocks in al.values() for _, _, n in blocks)
    banks = sorted(b for b, blocks in al.items() if blocks != [(b * BANK, b * BANK, BANK)])
    return al, shared, banks


def cmd_identify(paths):
    for p in paths:
        v = identify(open(p, 'rb').read())
        print('%s: %s' % (p, '%s (%s), build file %s' % (v[1], v[0], v[3]) if v else 'unknown ROM'))


def cmd_diff(other_path, base_path, sym_path):
    base, other = open(base_path, 'rb').read(), open(other_path, 'rb').read()
    v = identify(other)
    labels = load_sym(sym_path)
    al, shared, banks = measure(base, other)
    print('%s against %s' % (v[1] if v else other_path, identify(base)[1] if identify(base) else base_path))
    print('shared: %d of %d bytes (%.1f%%); banks with changes: %s' % (
        shared, len(base), 100 * shared / len(base), ' '.join('%02x' % b for b in banks) or 'none'))
    for bank in banks:
        ch = changes(al[bank], bank)
        print('\nbank %02x: %d changes, %d base bytes replaced or removed, %d bytes in their place' % (
            bank, len(ch), sum(e - s for s, e, _, _ in ch), sum(f - t for _, _, t, f in ch)))
        for s, e, t, f in ch:
            shift = (t - s)
            kind = 'inserted' if s == e else 'removed' if t == f else 'changed'
            print('  %s-%s  %-8s %5d -> %-5d  shift %+d  %s' % (
                addr(s), addr(max(s, e - 1)), kind, e - s, f - t, shift, name_at(labels, s)))


START, END = '<!-- versions:start -->', '<!-- versions:end -->'


def version_map(key):
    """A release's data map (tools/versions/KEY.datamap.txt, in its own ROM's
    addresses), or its parent's moved by the ROM lines of KEY.asm, or []."""
    sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
    import datamap
    here = os.path.join(os.path.dirname(os.path.abspath(__file__)), 'versions')
    own = os.path.join(here, key + '.datamap.txt')
    if os.path.exists(own):
        return datamap.load(own)
    asm = os.path.join(here, key + '.asm')
    if not os.path.exists(asm):
        return []
    parent, shifts = None, []
    for line in open(asm):
        f = line.split()
        if f[:1] == ['BASED_ON']:
            parent = f[1]
        elif f[:1] == ['ROM']:
            a, b = (datamap.off(*datamap.parse_ba(x)) for x in f[1:3])
            shifts.append((a, b, int(f[3])))
    out = []
    for r in version_map(parent) if parent else []:
        r = dict(r)
        for a, b, d in shifts:
            if a <= r['start'] < b:
                r['start'] += d
                r['end'] += d
        out.append(r)
    return out


def decoded(key, root):
    """(covered, total) bytes of a release's own data (layout-KEY.txt) that
    its data map describes, or None if it copies no data from its ROM."""
    import datamap
    layout = os.path.join(root, 'layout-%s.txt' % key)
    if not os.path.exists(layout):
        return None
    ranges = datamap.version_ranges(layout)
    if not ranges:
        return None
    return datamap.covered(version_map(key), ranges)


def cmd_progress(readme):
    root = os.path.join(os.path.dirname(os.path.abspath(__file__)), '..')
    base = open(os.path.join(root, 'baserom.gbc'), 'rb').read()
    rows = ['| Version | ROM file | Shared with USA, Europe | Version-specific bytes | '
            'Disassembled | Data copied from its ROM, decoded | Builds |',
            '| --- | --- | --- | --- | --- | --- | --- |']
    rows.append('| %s | `baserom.gbc` | – | – | 100.0%% | – | yes (`smbdx.gbc`) |' % VERSIONS[0][1])
    for key, name, sha1, fname in VERSIONS[1:]:
        p = os.path.join(root, fname)
        if not os.path.exists(p):
            rows.append('| %s | `%s` | not measured (ROM not present) | – | – | – | not yet |' % (name, fname))
            continue
        other = open(p, 'rb').read()
        if hashlib.sha1(other).hexdigest() != sha1:
            sys.exit('%s is not %s' % (fname, name))
        _, shared, banks = measure(base, other)
        own = len(other) - shared
        built = os.path.join(root, 'smbdx_%s.gbc' % key)
        patches = os.path.join(root, 'tools', 'versions', key + '.asm')
        if os.path.exists(built) and hashlib.sha1(open(built, 'rb').read()).hexdigest() == sha1:
            done, builds = '%d of %d (100.0%%)' % (own, own), 'yes (`make %s`)' % key
        elif os.path.exists(patches):
            n = sum(1 for l in open(patches) if l.startswith('PATCH '))
            done, builds = 'started (%d patches)' % n, 'not yet'
        else:
            done, builds = '0 of %d (0.0%%)' % own, 'not yet'
        dc = decoded(key, root)
        dtext = 'none copied' if dc is None else '%d of %d (%.1f%%)' % (dc[0], dc[1], 100 * dc[0] / dc[1])
        rows.append('| %s | `%s` | %.1f%% (%d banks differ) | %d | %s | %s | %s |' % (
            name, fname, 100 * shared / len(other), len(banks), own, done, dtext, builds))
        print('%s: shared %.1f%%, %d version-specific bytes in %d banks' % (
            name, 100 * shared / len(other), own, len(banks)))
    block = '\n'.join(rows)
    if readme:
        text = open(readme).read()
        a, b = text.index(START) + len(START), text.index(END)
        open(readme, 'w').write(text[:a] + '\n' + block + '\n' + text[b:])
    else:
        print(block)


def main(argv):
    if len(argv) < 2:
        sys.exit(__doc__)
    args = argv[2:]

    def opt(name, default=None):
        if name in args:
            k = args.index(name)
            v = args[k + 1]
            del args[k:k + 2]
            return v
        return default
    if argv[1] == 'identify':
        cmd_identify(args)
    elif argv[1] == 'diff':
        base = opt('--base', 'baserom.gbc')
        sym = opt('--sym', 'smbdx.sym')
        cmd_diff(args[0], base, sym)
    elif argv[1] == 'progress':
        cmd_progress(opt('--readme'))
    else:
        sys.exit(__doc__)


if __name__ == '__main__':
    main(sys.argv)
