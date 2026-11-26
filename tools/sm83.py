"""SM83 (Game Boy CPU) opcode tables for the disassembler.

Each entry: (mnemonic_template, length, flow)
  template placeholders:  {n8} immediate byte, {n16} immediate word,
                          {a16} absolute address word, {a8} ldh offset,
                          {e8} relative jump target, {s8} signed byte (sp+e8)
  flow: None (falls through), 'jp', 'jpc' (conditional jp), 'jr', 'jrc',
        'call', 'callc', 'ret', 'retc', 'reti', 'rst', 'jphl', 'stop'
"""

R8 = ['b', 'c', 'd', 'e', 'h', 'l', '[hl]', 'a']
R16 = ['bc', 'de', 'hl', 'sp']
R16S = ['bc', 'de', 'hl', 'af']
CC = ['nz', 'z', 'nc', 'c']
ALU = ['add a,', 'adc a,', 'sub', 'sbc a,', 'and', 'xor', 'or', 'cp']
ROT = ['rlc', 'rrc', 'rl', 'rr', 'sla', 'sra', 'swap', 'srl']

OPS = {}
CB = {}


def _build():
    o = OPS
    o[0x00] = ('nop', 1, None)
    o[0x08] = ('ld [{a16}], sp', 3, None)
    o[0x10] = ('stop', 2, 'stop')
    o[0x18] = ('jr {e8}', 2, 'jr')
    for i, c in enumerate(CC):
        o[0x20 + i * 8] = ('jr %s, {e8}' % c, 2, 'jrc')
    for i, r in enumerate(R16):
        o[0x01 + i * 16] = ('ld %s, {n16}' % r, 3, None)
        o[0x09 + i * 16] = ('add hl, %s' % r, 1, None)
        o[0x03 + i * 16] = ('inc %s' % r, 1, None)
        o[0x0b + i * 16] = ('dec %s' % r, 1, None)
    o[0x02] = ('ld [bc], a', 1, None)
    o[0x12] = ('ld [de], a', 1, None)
    o[0x22] = ('ld [hli], a', 1, None)
    o[0x32] = ('ld [hld], a', 1, None)
    o[0x0a] = ('ld a, [bc]', 1, None)
    o[0x1a] = ('ld a, [de]', 1, None)
    o[0x2a] = ('ld a, [hli]', 1, None)
    o[0x3a] = ('ld a, [hld]', 1, None)
    for i, r in enumerate(R8):
        o[0x04 + i * 8] = ('inc %s' % r, 1, None)
        o[0x05 + i * 8] = ('dec %s' % r, 1, None)
        o[0x06 + i * 8] = ('ld %s, {n8}' % r, 2, None)
    for i, m in enumerate(['rlca', 'rrca', 'rla', 'rra', 'daa', 'cpl', 'scf', 'ccf']):
        o[0x07 + i * 8] = (m, 1, None)
    for d in range(8):
        for s in range(8):
            op = 0x40 + d * 8 + s
            if op == 0x76:
                o[op] = ('halt', 1, None)
            else:
                o[op] = ('ld %s, %s' % (R8[d], R8[s]), 1, None)
    for i, m in enumerate(ALU):
        for s in range(8):
            o[0x80 + i * 8 + s] = ('%s %s' % (m, R8[s]), 1, None)
        o[0xc6 + i * 8] = ('%s {n8}' % m, 2, None)
    for i, c in enumerate(CC):
        o[0xc0 + i * 8] = ('ret %s' % c, 1, 'retc')
        o[0xc2 + i * 8] = ('jp %s, {a16}' % c, 3, 'jpc')
        o[0xc4 + i * 8] = ('call %s, {a16}' % c, 3, 'callc')
    for i, r in enumerate(R16S):
        o[0xc1 + i * 16] = ('pop %s' % r, 1, None)
        o[0xc5 + i * 16] = ('push %s' % r, 1, None)
    for i in range(8):
        o[0xc7 + i * 8] = ('rst ${:02x}'.format(i * 8), 1, 'rst')
    o[0xc3] = ('jp {a16}', 3, 'jp')
    o[0xc9] = ('ret', 1, 'ret')
    o[0xd9] = ('reti', 1, 'reti')
    o[0xcd] = ('call {a16}', 3, 'call')
    o[0xe0] = ('ldh [{a8}], a', 2, None)
    o[0xf0] = ('ldh a, [{a8}]', 2, None)
    o[0xe2] = ('ldh [c], a', 1, None)
    o[0xf2] = ('ldh a, [c]', 1, None)
    o[0xe8] = ('add sp, {s8}', 2, None)
    o[0xf8] = ('ld hl, sp{s8p}', 2, None)
    o[0xe9] = ('jp hl', 1, 'jphl')
    o[0xf9] = ('ld sp, hl', 1, None)
    o[0xea] = ('ld [{a16}], a', 3, None)
    o[0xfa] = ('ld a, [{a16}]', 3, None)
    o[0xf3] = ('di', 1, None)
    o[0xfb] = ('ei', 1, None)
    o[0xcb] = (None, 2, None)  # prefix
    # CB table
    for i, m in enumerate(ROT):
        for s in range(8):
            CB[i * 8 + s] = '%s %s' % (m, R8[s])
    for b in range(8):
        for s in range(8):
            CB[0x40 + b * 8 + s] = 'bit %d, %s' % (b, R8[s])
            CB[0x80 + b * 8 + s] = 'res %d, %s' % (b, R8[s])
            CB[0xc0 + b * 8 + s] = 'set %d, %s' % (b, R8[s])


_build()
# 0xd3 0xdb 0xdd 0xe3 0xe4 0xeb 0xec 0xed 0xf4 0xfc 0xfd are illegal
ILLEGAL = {0xd3, 0xdb, 0xdd, 0xe3, 0xe4, 0xeb, 0xec, 0xed, 0xf4, 0xfc, 0xfd}
