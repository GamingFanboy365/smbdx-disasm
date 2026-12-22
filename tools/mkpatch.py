#!/usr/bin/env python3
"""Draft a version's patch file from the differences between two ROMs.

usage: DISASM_DUMP=state.pkl python3 tools/disasm.py baserom.gbc OUT ...   (once)
       mkpatch.py [--trace KEY.cdl.gz] [--code KEY.code.txt] [--labels KEY.labels.txt] baserom.gbc baserom-KEY.gbc KEY state.pkl [extra.txt] > tools/versions/KEY.asm
       (`make draft-KEY` does both, with tools/versions/KEY.extra.txt if there is one)

The ROMs are aligned bank by bank (tools/versions.py).  Each stretch that
differs becomes a PATCH, widened to whole lines of the generated source:

  * code is disassembled from the other ROM.  Its operands are named from
    the source's labels and RAM names where the two agree; a jump to a place
    with no label gets one (`VJp_BB_AAAA`), so a version built on this one
    can move it.  Other operands stay numbers, that version's own addresses;
  * a short stretch of data becomes `db` lines; a longer one, `VINCBIN`: the
    bytes are extracted from baserom-KEY.gbc at build time, never committed.
    A plain call or jump to a named routine inside it is written as a label;
  * a stretch of code that differs only in addresses that are labels in the
    source is left out, since the labels follow the moved code by themselves.

--trace gives a trace of the other ROM (tools/trace/KEY.cdl.gz, from
tools/tracer): where a stretch holds code the other version changed, the
code it ran is disassembled, with the far pointers and jump tables in it,
instead of being kept as bytes.  --code lists more entry points
(`BB:AAAA ; why`) of code the trace never ran, such as routines reached
only through a pointer table.  --labels gives the place (`Name BB:AAAA ;
why`) of labels inside a patch whose place the shared code gets wrong.

extra.txt lists base ROM ranges (`BB:SSSS BB:EEEE`) to patch even if they
look like moved addresses, found by building and comparing (see
docs/versions.md).  Build the result and compare; where a byte is still
wrong, add its range to extra.txt and draft again.  A line `RAM $start $end
+shift` (original addresses) fixes where this version's variables are when the
vote over shared code gets it wrong; shared lines whose RAM operand then names
another variable are patched by themselves.  `NAME name $address` names a
variable only this version has (at this version's address).
"""
import os
import pickle
import sys

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import disasm  # noqa: E402
import versions  # noqa: E402

BANK = 0x4000
CODE, CODE_CONT, DATA, UNKNOWN = disasm.CODE, disasm.CODE_CONT, disasm.DATA, disasm.UNKNOWN
ADDR_OPS = {0x01, 0x11, 0x21, 0x31, 0xc2, 0xc3, 0xc4, 0xca, 0xcc, 0xcd, 0xd2, 0xd4,
            0xda, 0xdc, 0xea, 0xfa, 0x08}
JR_OPS = {0x18, 0x20, 0x28, 0x30, 0x38}
BAD_OPS = {0xd3, 0xdb, 0xdd, 0xe3, 0xe4, 0xeb, 0xec, 0xed, 0xf4, 0xfc, 0xfd}


def addr(o):
    return '{:02x}:{:04x}'.format(o // BANK, o if o < BANK else o % BANK + BANK)


def bank_end_addr(o):
    """BB:AAAA for an exclusive end, which may be the end of its bank."""
    if o % BANK == 0 and o:
        b = o // BANK - 1
        return '{:02x}:{:04x}'.format(b, BANK if b == 0 else 2 * BANK)
    return addr(o)


def insn_text(rom, o, sym=None):
    """(text, length) of the instruction at o, or None if it can't be
    written back as the same bytes.  sym(kind, x) may name an operand:
    kind 'rom' with a ROM offset of this ROM, or 'ram' with an address."""
    sym = sym or (lambda kind, x: None)
    op = rom[o]
    if op in BAD_OPS:
        return None
    if op == 0xcb:
        return disasm.CB[rom[o + 1]], 2
    text, ln, flow = disasm.OPS[op]
    if op == 0x10:
        return ('stop', 2) if rom[o + 1] == 0 else None
    if ln == 1:
        return text, 1
    if ln == 2:
        v = rom[o + 1]
        if '{e8}' in text:
            rel = (v - 256 if v > 127 else v) + 2
            name = sym('rom', o + rel)
            return text.replace('{e8}', name or ('@ + {}'.format(rel) if rel >= 0 else '@ - {}'.format(-rel))), 2
        if '{a8}' in text:
            return text.replace('{a8}', sym('ram', 0xff00 | v) or '${:04x}'.format(0xff00 | v)), 2
        if '{s8p}' in text:
            rel = v - 256 if v > 127 else v
            return ('ld hl, sp + {}'.format(rel) if rel >= 0 else 'ld hl, sp - {}'.format(-rel)), 2
        if '{s8}' in text:
            return text.replace('{s8}', str(v - 256 if v > 127 else v)), 2
        return text.replace('{n8}', '${:02x}'.format(v)), 2
    v = rom[o + 1] | rom[o + 2] << 8
    name = None
    if 0xa000 <= v < 0xe000 or 0xff80 <= v < 0xffff:
        name = sym('ram', v)
    elif flow in ('jp', 'jpc', 'call', 'callc') and (v < BANK or BANK <= o and v < 0x8000):
        name = sym('rom', v if v < BANK else o - o % BANK + v - BANK)
    elif 0x150 <= v < BANK and op != 0x01:
        name = sym('rom', v)            # a home-bank table
    num = '${:04x}'.format(v)
    return text.replace('{a16}', name or num).replace('{n16}', name or num), 3


FLOW_OPS = (0xc3, 0xcd, 0xc2, 0xca, 0xd2, 0xda, 0xc4, 0xcc, 0xd4, 0xdc)


def db_lines(rom, a, b):
    out = []
    for i in range(a, b, 16):
        out.append('\tdb ' + ', '.join('${:02x}'.format(x) for x in rom[i:min(b, i + 16)]))
    return out


def code_lines(rom, a, b, sym=None):
    out, o = [], a
    while o < b:
        if rom[o] == 0xd7 and o + 4 <= b:
            # rst $10 (FarCall) is followed by its target: address, bank
            v, bank = rom[o + 1] | rom[o + 2] << 8, rom[o + 3]
            name = sym and 0x4000 <= v < 0x8000 and sym('rom', bank * BANK + v - BANK)
            out.append('\trst $10')
            out.append('\tdwb {}'.format(name) if name else
                       '\tdw ${:04x}\n\tdb ${:02x}'.format(v, bank))
            o += 4
            continue
        r = insn_text(rom, o, sym)
        if r is None or o + r[1] > b:
            return None
        out.append('\t' + r[0])
        o += r[1]
    return out


def mixed_lines(rom, a, b, executed, sym=None, raw=None):
    """Lines for a stretch holding both code and data, or None.  executed
    is the set of opcode offsets a trace of this ROM ran; from them the code
    is followed through fall-throughs and branches inside the stretch.  The
    operand of rst $10 (FarCall) and the table after rst $00 (JumpTable)
    are written as pointers; everything else stays bytes."""
    sym = sym or (lambda kind, x: None)
    starts = {}
    todo = [o for o in range(a, b) if o in executed]
    if not todo:
        return None
    tables = set()
    while todo:
        o = todo.pop()
        while a <= o < b and o not in starts:
            op = rom[o]
            if op == 0xd7:                      # rst $10: far pointer follows
                starts[o] = 4
                o += 4
                continue
            r = insn_text(rom, o, sym)
            if r is None or o + r[1] > b:
                return None
            starts[o] = r[1]
            text, ln, flow = disasm.OPS[op] if op != 0xcb else ('', 2, None)
            if op == 0xc7:                      # rst $00: jump table follows
                tables.add(o + 1)
                break
            if op in JR_OPS:
                v = rom[o + 1]
                todo.append(o + 2 + (v - 256 if v > 127 else v))
            elif op in FLOW_OPS:
                v = rom[o + 1] | rom[o + 2] << 8
                t = v if v < BANK else o - o % BANK + v - BANK
                if v < 0x8000 and (v < BANK) == (o < BANK):
                    todo.append(t)
            if flow in ('jp', 'jr', 'ret', 'reti') or op in (0xc3, 0x18, 0xc9, 0xd9, 0xe9):
                break
            o += ln
    # instructions must not overlap
    cover = {}
    for o, n in starts.items():
        for i in range(o, o + n):
            if i in cover:
                return None
            cover[i] = o
    out, o, run = [], a, a
    lo = BANK if a >= BANK else 0

    def flush(end):
        if end > run:
            out.extend(raw(run, end) if raw else db_lines(rom, run, end))
    while o < b:
        if o in starts:
            flush(o)
            if rom[o] == 0xd7:
                out.extend(code_lines(rom, o, o + 4, sym))
            else:
                out.append('\t' + insn_text(rom, o, sym)[0])
            o += starts[o]
            run = o
            if o in tables:
                while o + 2 <= b and o not in cover and o + 1 not in cover:
                    v = rom[o] | rom[o + 1] << 8
                    if not (lo <= v < lo + BANK):
                        break
                    t = v if v < BANK else o - o % BANK + v - BANK
                    out.append('\tdw ' + (sym('rom', t) or '${:04x}'.format(v)))
                    o += 2
                run = o
        else:
            o += 1
    flush(b)
    return out


def main():
    executed = set()
    if '--trace' in sys.argv:
        i = sys.argv.index('--trace')
        import gzip
        cdl = gzip.open(sys.argv[i + 1]).read()
        executed = {o for o, x in enumerate(cdl) if x}
        del sys.argv[i:i + 2]
    labels_file = None
    if '--labels' in sys.argv:
        i = sys.argv.index('--labels')
        labels_file = sys.argv[i + 1]
        del sys.argv[i:i + 2]
    if '--code' in sys.argv:
        # entry points of code the trace never ran (reached through tables)
        i = sys.argv.index('--code')
        for line in open(sys.argv[i + 1]):
            f = line.split(';')[0].split()
            if f:
                executed.add(disasm.rom_off(int(f[0][:2], 16), int(f[0][3:], 16)))
        del sys.argv[i:i + 2]
    base = open(sys.argv[1], 'rb').read()
    other = open(sys.argv[2], 'rb').read()
    key = sys.argv[3]
    st = pickle.load(open(sys.argv[4], 'rb'))
    extra = []
    ram_fixed = []
    own_names = {}                      # this version's address -> (name, why)
    if len(sys.argv) > 5:
        for line in open(sys.argv[5]):
            f = line.split(';')[0].split()
            if f and f[0] == 'NAME':
                own_names[int(f[2].lstrip('$'), 16)] = (f[1], line.split(';', 1)[1].strip() if ';' in line else '')
            elif f and f[0] == 'RAM':
                ram_fixed.append((int(f[1].lstrip('$'), 16), int(f[2].lstrip('$'), 16), int(f[3])))
            elif f:
                a = disasm.rom_off(int(f[0][:2], 16), int(f[0][3:], 16))
                b = disasm.rom_off(int(f[1][:2], 16), int(f[1][3:], 16) - 1) + 1
                extra.append((a, b))
    kind, insn, units = st['kind'], st['insn'], st['units']
    labels = st['labels']

    starts = {}
    for o, ln in insn.items():
        starts[o] = ln

    def boundary(o):
        if o % BANK == 0:
            return True
        if 0x100 < o < 0x150:
            return o == 0x104 or o == 0x134
        k = kind[o]
        if k == CODE:
            return o in starts
        if k == CODE_CONT:
            return False
        if k == DATA:
            return o in units
        # unclaimed bytes: a line can start anywhere, unless a data unit covers it
        return True

    def ins_start(o):
        while kind[o] == CODE_CONT:
            o -= 1
        return o

    al = versions.align(base, other)
    # map of base offset -> other offset inside shared blocks, for extra ranges
    gaps = []
    for b, blocks in sorted(al.items()):
        prev = (b * BANK, b * BANK)
        for s, t, n in blocks + [(b * BANK + BANK, b * BANK + BANK, 0)]:
            if (s, t) != prev:
                gaps.append([prev[0], s, prev[1], t, b])
            prev = (s + n, t + n)

    same_size = {}       # bank -> same-size gaps, which map one to one

    def to_other(o):
        b = o // BANK
        for s, t, n in al.get(b, []) + same_size.get(b, []):
            if s <= o <= s + n:
                return t + (o - s)
        return None

    unit_at = {}
    for o, u in units.items():
        for i in range(o, o + u[0]):
            unit_at[i] = (o, u)

    def relocation_only(s, e, t, f):
        if e - s != f - t:
            return False
        for i in range(s, e):
            if base[i] == other[t + i - s]:
                continue
            if i in unit_at:
                # a pointer in data written as a label (not a bank byte)
                o, u = unit_at[i]
                if u[1] in ('ptr', 'far') and i - o < 2:
                    continue
                return False
            if kind[i] not in (CODE, CODE_CONT):
                return False
            p = ins_start(i)
            op = base[p]
            if i == p or op == 0xcb:
                return False
            if not ((op in ADDR_OPS and starts.get(p) == 3) or op in JR_OPS or op in (0xe0, 0xf0)):
                return False
            if other[t + p - s] != op:
                return False
        return True

    for s, e, t, f, bank in gaps:
        if e - s == f - t and e > s:
            same_size.setdefault(bank, []).append((s, t, e - s))
    todo = []
    for s, e, t, f, bank in gaps:
        if relocation_only(s, e, t, f) and not any(a < e and s < b for a, b in extra):
            continue
        todo.append([s, e, t, f, bank])
    for a, b in extra:
        ta, tb = to_other(a), to_other(b)
        if ta is None or tb is None:
            sys.exit('extra range %s-%s is not inside shared code' % (addr(a), addr(b)))
        todo.append([a, b, ta, tb, a // BANK])
    # where this version's RAM variables are: from the RAM operands of code
    # (and RAM pointers in data) that both versions share
    pairs = {}
    for x, ln in insn.items():
        op = base[x]
        if op in (0xe0, 0xf0):
            v = 0xff00 | base[x + 1]
        elif ln == 3 and op in (0xea, 0xfa, 0x08, 0x01, 0x11, 0x21, 0x31):
            v = base[x + 1] | base[x + 2] << 8
        else:
            continue
        if not (0xa000 <= v < 0xe000 or 0xff80 <= v < 0xffff):
            continue
        x2 = to_other(x)
        if x2 is None or other[x2] != op:
            continue
        w = (0xff00 | other[x2 + 1]) if ln == 2 else other[x2 + 1] | other[x2 + 2] << 8
        pairs.setdefault(v, []).append(w)
    for o, u in units.items():
        if u[1] == 'ram':
            x2 = to_other(o)
            if x2 is not None:
                pairs.setdefault(u[2], []).append(other[x2] | other[x2 + 1] << 8)
    ram_shift = {}
    for v, ws in sorted(pairs.items()):
        w = max(set(ws), key=ws.count)
        ram_shift[v] = w - v
    # stretches checked by hand (`RAM $start $end +shift` in extra.txt): the
    # vote is wrong where shared code clears or walks a block that moved, so
    # that the same bytes name the variable next to the one they name here
    for a0, b0, k0 in ram_fixed:
        for v in range(a0, b0):
            ram_shift[v] = k0
    segs = []
    for v, k in sorted(ram_shift.items()):
        if segs and segs[-1][2] == k and (v < 0xc000) == (segs[-1][0] < 0xc000) and \
                (v >= 0xff00) == (segs[-1][0] >= 0xff00):
            segs[-1][1] = v + 1
        else:
            segs.append([v, v + 1, k])
    # stretch each run of one shift up to the next known address
    for a, b in zip(segs, segs[1:]):
        if (a[0] < 0xc000) == (b[0] < 0xc000) and (a[0] >= 0xff00) == (b[0] >= 0xff00):
            a[1] = b[0]
    def ram_fwd(v):
        return v + next((k for a, b, k in segs if a <= v < b), 0)

    def ram_back(w):
        # a stretch stretched up to its neighbour can map two addresses onto
        # one: prefer the one that has a name
        cands = [w - k for a, b, k in segs
                 if k and a + k <= w < b + k and ram_fwd(w - k) == w]
        if ram_fwd(w) == w:
            cands.append(w)
        named = [v for v in cands if v in ramnames]
        return (named or cands or [None])[0]

    # shared code whose RAM operand, with the shifts above, is a different
    # variable in each version (the same number where the block moved, or a
    # number that moved differently): patch it so each version names its own
    ram_lines = 0
    for x, ln in sorted(insn.items()):
        op = base[x]
        if op in (0xe0, 0xf0):
            v = 0xff00 | base[x + 1]
        elif ln == 3 and op in (0xea, 0xfa, 0x08, 0x01, 0x11, 0x21, 0x31):
            v = base[x + 1] | base[x + 2] << 8
        else:
            continue
        if not (0xa000 <= v < 0xe000 or 0xff80 <= v < 0xffff):
            continue
        x2 = to_other(x)
        if x2 is None or other[x2] != op:
            continue
        w = (0xff00 | other[x2 + 1]) if ln == 2 else other[x2 + 1] | other[x2 + 2] << 8
        if ram_fwd(v) != w and not any(g[0] <= x < g[1] for g in todo):
            todo.append([x, x + ln, x2, x2 + ln, x // BANK])
            ram_lines += 1
    if ram_lines:
        print('%d shared lines patched for RAM that moved under them' % ram_lines, file=sys.stderr)

    def other_target(x, tgt, how):
        x2 = to_other(x)
        if x2 is None:
            return None
        if how == 'unit':
            v = other[x2] | other[x2 + 1] << 8
        elif how in ('insn', 'ptr', 'addr'):
            op = other[x2]
            if op in JR_OPS:
                rel = other[x2 + 1]
                return x2 + 2 + (rel - 256 if rel > 127 else rel)
            if disasm.OPS[op] is None or disasm.OPS[op][1] != 3:
                return None
            v = other[x2 + 1] | other[x2 + 2] << 8
        else:
            return None
        return disasm.rom_off(tgt // BANK, v) if v >= 0x4000 else v

    # where the code that both versions share says each label is
    implied = {}
    for x, tgt, how in st.get('refs', []):
        if tgt in labels:
            v = other_target(x, tgt, how)
            if v is not None:
                implied.setdefault(tgt, []).append(v)
    implied = {k: max(set(v), key=v.count) for k, v in implied.items()}

    # widen to whole lines, then merge overlapping ranges
    for g in todo:
        s, e, t, f, bank = g
        s2 = s
        if s == (bank + 1) * BANK:
            s2 = s - 1                  # a difference at the very end of its bank
        while not boundary(s2):
            s2 -= 1
        if s2 == e and s2 in labels and s2 % BANK and implied.get(s2) == f:
            # an insertion right before a label that stays with the code
            # after it: take in the line before instead
            s2 -= 1
            while not boundary(s2):
                s2 -= 1
        e2 = e
        if e2 == s2 and kind[s2] == CODE_CONT:
            e2 += 1
        while not boundary(e2) or (e2 == s2 and e > s):
            e2 += 1
        g[:] = [s2, e2, t - (s - s2), f + (e2 - e), bank]
        if 0x104 <= s2 < 0x150:       # the header is one unit
            g[:] = [0x134, 0x150, 0x134, 0x150, 0]
    todo.sort()
    merged = []
    for g in todo:
        m = merged[-1] if merged else None
        if m and g[0] <= m[1] and g[4] == m[4]:
            if g[1] >= m[1]:
                m[1], m[3] = g[1], g[3]
        else:
            merged.append(g)

    out = ['; Super Mario Bros. Deluxe ({}): what differs from the original release.'.format(
        {k: n for k, n, _, _ in versions.VERSIONS}.get(key, key)),
           '; Generated by tools/mkpatch.py from the two ROMs (`make draft-{}`): see'.format(key),
           '; docs/versions.md.  Each PATCH gives a range of the original ROM and this',
           "; version's source in its place; VINCBIN is a range of this version's own ROM",
           '; that the build extracts from baserom-{}.gbc (never committed).'.format(key), '']
    # labels inside a replaced stretch that the rest of the source still
    # uses: find where that version puts them from the code that uses them
    import bisect
    real_m = list(merged)               # the patches with a body, by start
    starts_m = [m[0] for m in real_m]

    def in_patch(o):
        i = bisect.bisect_right(starts_m, o) - 1
        return i >= 0 and real_m[i][0] <= o < real_m[i][1]

    wanted = {}
    for x, tgt, how in st.get('refs', []):
        if tgt in labels and not in_patch(x) and in_patch(tgt):
            i = bisect.bisect_right(starts_m, tgt) - 1
            if real_m[i][0] < tgt:
                wanted.setdefault(tgt, []).append(other_target(x, tgt, how))
    placed = {}
    for tgt, cands in wanted.items():
        c = [v for v in cands if v is not None]
        if c:
            placed[tgt] = max(set(c), key=c.count)
    # labels whose place the shared code gets wrong (a table that grew or
    # was reordered), checked by hand: tools/versions/KEY.labels.txt
    overridden = set()
    for line in open(labels_file) if labels_file else []:
        f = line.split(';')[0].split()
        if f:
            want = disasm.rom_off(int(f[1][:2], 16), int(f[1][3:], 16))
            for o, n in labels.items():
                if n == f[0]:
                    placed[o] = want
                    wanted.setdefault(o, []).append(want)
                    overridden.add(o)

    def raw_body(seg_t, seg_f):
        if seg_f <= seg_t:
            return []
        if seg_f - seg_t >= 32:
            return ['VINCBIN {} {}'.format(addr(seg_t), bank_end_addr(seg_f))]
        return db_lines(other, seg_t, seg_f)

    def body_for(seg_t, seg_f, code_ok):
        if seg_f <= seg_t:
            return []
        if code_ok:
            lines = code_lines(other, seg_t, seg_f, sym)
            if lines is not None:
                return lines
        if any(o in executed for o in range(seg_t, seg_f)):
            lines = mixed_lines(other, seg_t, seg_f, executed, sym, raw_body)
            if lines is not None:
                return lines
        # data, or code that doesn't decode as a whole: still name the
        # home-bank calls and jumps in it, which move when the home bank does
        out, o, run = [], seg_t, seg_t
        while o + 3 <= seg_f:
            v = other[o + 1] | other[o + 2] << 8
            # only a plain call or jump to a routine the source names: data
            # that merely looks like a call must stay as it is
            name = other[o] in (0xc3, 0xcd) and 0x100 <= v < BANK and sym('rom', v)
            if name and not name.startswith(('Data', 'V')) and \
                    kind[from_other(v) if from_other(v) is not None else 0] == CODE:
                out += raw_body(run, o)
                out += ['\tdb ${:02x}'.format(other[o]), '\tdw ' + name]
                o += 3
                run = o
            else:
                o += 1
        return out + raw_body(run, seg_f)

    def from_other(o):
        b = o // BANK
        for blocks in (al.get(b, []) + same_size.get(b, []),):
            for s0, t0, n in blocks:
                if t0 <= o <= t0 + n:
                    return s0 + (o - t0)
        return None

    # labels whose place in this version is outside their own patch: in
    # another patch, or in shared code, where a 0-byte insertion holds them
    jstarts = sorted((m[2], m[3], i) for i, m in enumerate(merged))
    orig_index = {id(m): i for i, m in enumerate(merged)}
    extra_marks, label_inserts = {}, {}
    for tgt, pos in list(placed.items()):
        i = bisect.bisect_right(starts_m, tgt) - 1
        if real_m[i][2] <= pos <= real_m[i][3]:
            continue
        del placed[tgt]
        home = [j for a, b, j in jstarts if a <= pos <= b]
        if home:
            extra_marks.setdefault(home[0], {}).setdefault(pos, []).append(labels[tgt])
            continue
        y = from_other(pos)
        if y is not None and boundary(y) and not in_patch(y):
            label_inserts.setdefault(y, []).append(labels[tgt])
    for y, names in label_inserts.items():
        merged.append([y, y, None, None, y // BANK, names])
    merged.sort(key=lambda m: (m[0], m[1]))

    if any(k for _, _, k in segs):
        out.append('; RAM: where variables moved ($start $end shift, from the code both share)')
        for a, b, k in segs:
            if k:
                out.append('RAM ${:04x} ${:04x} {:+d}'.format(a, b, k))
        out.append('')
    if own_names:
        out.append('; RAM only this version has: name it in its code ($address name)')
        for a, (n, why) in sorted(own_names.items()):
            out.append('RAMNAME ${:04x} {}'.format(a, n) + (' ; ' + why if why else ''))
        out.append('')

    # name operands of the drafted code from the labels and RAM names of the
    # source, so they follow the code when a later version moves it
    at_pos = {}
    for tgt, pos in placed.items():
        at_pos.setdefault(pos, labels[tgt])
    for d in extra_marks.values():
        for pos, names in d.items():
            at_pos.setdefault(pos, names[0])
    for y, names in label_inserts.items():
        if to_other(y) is not None:
            at_pos.setdefault(to_other(y), names[0])
    ramnames = st.get('ramnames', {})

    def strictly_inside(y):
        i = bisect.bisect_right(starts_m, y) - 1
        return i >= 0 and real_m[i][0] < y < real_m[i][1]

    m_by_start = {}
    m_by_end = {}
    for m in merged:
        if m[2] is not None:
            m_by_start.setdefault(m[0], m)
            if m[1] > m[0]:             # an insertion is emitted after the label
                m_by_end[m[1]] = m

    def label_pos(y):
        """Where the label at base offset y ends up in this version."""
        if y in m_by_end:
            return m_by_end[y][3]       # emitted after the patch's ENDC
        if y in m_by_start:
            return m_by_start[y][2]     # emitted before its IF
        return to_other(y)

    def from_other_all(o):
        b = o // BANK
        return {s0 + (o - t0) for s0, t0, n in al.get(b, []) + same_size.get(b, [])
                if t0 <= o <= t0 + n}

    def sym(kind, x):
        if kind == 'ram':
            if x in own_names:
                return own_names[x][0]
            v = ram_back(x)
            return ramnames.get(v) if v is not None else None
        if x in at_pos:
            return at_pos[x]
        for y in sorted(from_other_all(x)):
            if y in labels and not strictly_inside(y) and label_pos(y) == x:
                return labels[y]
        return None

    # jumps in the drafted code to places that have no label: name the place
    # (in a patch body, or in shared code by a 0-byte patch), so the jump
    # moves with it in a version built on this one
    def flow_targets(t, f, code):
        o = t
        while o + 1 < f:
            op = other[o]
            if code and op == 0xd7:
                o += 4
                continue
            r = insn_text(other, o)
            if code and r is None:
                return
            n = r[1] if code else 1
            tgt = None
            if op in FLOW_OPS and o + 3 <= f:
                v = other[o + 1] | other[o + 2] << 8
                if v < BANK:
                    tgt = v if v >= 0x100 else None
                elif code and o >= BANK and v < 0x8000:
                    tgt = o - o % BANK + v - BANK
                if not code and tgt is not None and not (0x100 <= tgt < BANK):
                    tgt = None
            elif code and op in (0x18, 0x20, 0x28, 0x30, 0x38):
                v = other[o + 1]
                tgt = o + 2 + (v - 256 if v > 127 else v)
            if tgt is not None:
                yield tgt, code
            o += n

    new_inserts = {}
    for m in list(merged):
        if m[2] is None or m[0] == 0x134:
            continue
        s, e, t, f = m[:4]
        ncode = sum(1 for i in range(s, e) if kind[i] in (CODE, CODE_CONT))
        code = (e > s and ncode * 4 >= (e - s) * 3) or (e == s and kind[s % len(kind)] == CODE)
        if code and code_lines(other, t, f) is None:
            code = False
        if not code:
            continue
        for tgt, from_code in flow_targets(t, f, code):
            if tgt in at_pos or sym('rom', tgt) is not None:
                continue
            name = 'V{}_{}'.format(key.capitalize(), addr(tgt).replace(':', '_'))
            home = [j for a, b, j in jstarts if a <= tgt < b] or \
                [j for a, b, j in jstarts if a <= tgt <= b]
            if home:
                if not from_code:
                    continue            # a data body: only an existing label
                extra_marks.setdefault(home[0], {}).setdefault(tgt, []).append(name)
                at_pos[tgt] = name
                continue
            y = from_other(tgt)
            if y is None or not boundary(y) or in_patch(y) or (not from_code and kind[y] != CODE):
                continue
            new_inserts.setdefault(y, []).append(name)
            at_pos[tgt] = name
    for y, names in new_inserts.items():
        if y in label_inserts:
            label_inserts[y] += names
            continue
        m = [y, y, None, None, y // BANK, names]
        merged.append(m)
        label_inserts[y] = names
    merged.sort(key=lambda m: (m[0], m[1]))

    name_at = {n: o for o, n in labels.items()}
    nbytes, unplaced = 0, 0
    for m in merged:
        if m[2] is None:
            out.append('PATCH {} {} ; label only'.format(addr(m[0]), addr(m[0])))
            out += [n + ':' for n in m[5]]
            out.append('ENDPATCH')
            out.append('')
            continue
        s, e, t, f, bank = m
        nbytes += f - t
        out.append('PATCH {} {} ; {} -> {}-{} ({} -> {} bytes)'.format(
            addr(s), bank_end_addr(e), 'insert' if s == e else 'replace',
            bank_end_addr(t) if t == f else addr(t), bank_end_addr(f), e - s, f - t))
        ncode = sum(1 for i in range(s, e) if kind[i] in (CODE, CODE_CONT))
        is_code = (e > s and ncode * 4 >= (e - s) * 3) or (e == s and kind[s % len(kind)] == CODE)
        marks = {k: list(v) for k, v in extra_marks.get(orig_index[id(m)], {}).items()}
        for o in sorted(o for o in labels if s < o < e or (o == s and o in overridden)):
            if o in placed and t <= placed[o] <= f:
                marks.setdefault(placed[o], []).append(labels[o])
            elif o in wanted and not any(labels[o] in v for d in extra_marks.values() for v in d.values()) \
                    and not any(labels[o] in v for v in label_inserts.values()):
                unplaced += 1
                out.append('; label {} (was {}) not placed'.format(labels[o], addr(o)))
        if s == 0x134:
            out += db_lines(other, t, f)
        else:
            cuts = sorted(set([t, f] + list(marks)))
            # a patch that starts on a data label of the original starts as data
            seg_code = is_code and not (s in labels and kind[s] not in (CODE, CODE_CONT))
            for a, b in zip(cuts, cuts[1:] + [None]):
                out += [n + ':' for n in marks.get(a, [])]
                # a stretch that starts at a label the original has on data (or on
                # code) is written as data (or code), whatever most of the patch is
                ks = [kind[name_at[n]] for n in marks.get(a, []) if n in name_at]
                if ks:
                    seg_code = is_code if not is_code else all(k in (CODE, CODE_CONT) for k in ks)
                if b is not None:
                    out += body_for(a, b, seg_code)
        out.append('ENDPATCH')
        out.append('')
    print('\n'.join(out))
    sys.stderr.write('{} patches, {} bytes of {}; {} labels placed, {} not\n'.format(
        len(merged), nbytes, key, len(placed), unplaced))


if __name__ == '__main__':
    main()
