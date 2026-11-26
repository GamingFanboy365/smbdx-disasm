"""Quick linear disassembly: peek.py ROM BANK ADDR [COUNT]"""
import sys
sys.path.insert(0, __import__('os').path.dirname(__file__))
from sm83 import OPS, CB

def dis1(d, off, addr):
    op = d[off]
    if op == 0xcb:
        return CB[d[off + 1]], 2, None
    t, ln, fl = OPS.get(op, ('db ${:02x}'.format(op), 1, None))
    b = d[off + 1:off + ln]
    s = t
    if ln == 3:
        v = b[0] | b[1] << 8
        s = s.replace('{a16}', '${:04x}'.format(v)).replace('{n16}', '${:04x}'.format(v))
    elif ln == 2:
        v = b[0]
        sv = v - 256 if v > 127 else v
        s = (s.replace('{n8}', '${:02x}'.format(v)).replace('{a8}', '$ff{:02x}'.format(v))
             .replace('{e8}', '${:04x}'.format((addr + 2 + sv) & 0xffff))
             .replace('{s8p}', '{:+d}'.format(sv)).replace('{s8}', '{:d}'.format(sv)))
    return s, ln, fl

if __name__ == '__main__':
    d = open(sys.argv[1], 'rb').read()
    bank = int(sys.argv[2], 16); addr = int(sys.argv[3], 16)
    n = int(sys.argv[4]) if len(sys.argv) > 4 else 30
    for _ in range(n):
        off = addr if addr < 0x4000 else bank * 0x4000 + addr - 0x4000
        s, ln, fl = dis1(d, off, addr)
        print('{:02x}:{:04x}  {:<9} {}'.format(bank, addr, d[off:off+ln].hex(), s))
        addr += ln
