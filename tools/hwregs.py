"""Game Boy / Game Boy Color hardware register names (hardware.inc style)."""
REGS = {
    0xff00: 'rP1', 0xff01: 'rSB', 0xff02: 'rSC', 0xff04: 'rDIV', 0xff05: 'rTIMA',
    0xff06: 'rTMA', 0xff07: 'rTAC', 0xff0f: 'rIF',
    0xff10: 'rNR10', 0xff11: 'rNR11', 0xff12: 'rNR12', 0xff13: 'rNR13', 0xff14: 'rNR14',
    0xff16: 'rNR21', 0xff17: 'rNR22', 0xff18: 'rNR23', 0xff19: 'rNR24',
    0xff1a: 'rNR30', 0xff1b: 'rNR31', 0xff1c: 'rNR32', 0xff1d: 'rNR33', 0xff1e: 'rNR34',
    0xff20: 'rNR41', 0xff21: 'rNR42', 0xff22: 'rNR43', 0xff23: 'rNR44',
    0xff24: 'rNR50', 0xff25: 'rNR51', 0xff26: 'rNR52',
    0xff40: 'rLCDC', 0xff41: 'rSTAT', 0xff42: 'rSCY', 0xff43: 'rSCX', 0xff44: 'rLY',
    0xff45: 'rLYC', 0xff46: 'rDMA', 0xff47: 'rBGP', 0xff48: 'rOBP0', 0xff49: 'rOBP1',
    0xff4a: 'rWY', 0xff4b: 'rWX', 0xff4d: 'rKEY1', 0xff4f: 'rVBK',
    0xff51: 'rHDMA1', 0xff52: 'rHDMA2', 0xff53: 'rHDMA3', 0xff54: 'rHDMA4', 0xff55: 'rHDMA5',
    0xff56: 'rRP', 0xff68: 'rBCPS', 0xff69: 'rBCPD', 0xff6a: 'rOCPS', 0xff6b: 'rOCPD',
    0xff70: 'rSVBK', 0xff76: 'rPCM12', 0xff77: 'rPCM34', 0xffff: 'rIE',
}
for i in range(16):
    REGS[0xff30 + i] = '_AUD3WAVERAM + {}'.format(i) if i else '_AUD3WAVERAM'


def include_file():
    lines = ['; Hardware registers (subset of hardware.inc)', '']
    lines.append('DEF _AUD3WAVERAM EQU $ff30')
    for v, n in sorted(REGS.items()):
        if n.startswith('_AUD3'):
            continue
        lines.append('DEF {:<8} EQU ${:04x}'.format(n, v))
    lines += ['', '; MBC5 (the game writes the ROM bank to $2100)', 'DEF rROMB EQU $2100', 'DEF MBC5_ROMB_LO EQU $2000', 'DEF MBC5_ROMB_HI EQU $3000',
              'DEF MBC5_SRAM_ENABLE EQU $0000', 'DEF MBC5_SRAMB EQU $4000', '']
    return '\n'.join(lines)
