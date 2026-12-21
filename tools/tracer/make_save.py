#!/usr/bin/env python3
"""Build an "everything unlocked" SRAM image for the tracer (TRACER_SRAM=...).

Layout (see bank $07 save code; every record is a 16-bit byte sum stored
little-endian right after it, with a "valid" byte = 1 inside the sum):

  $a100/$a140/$a180/$a1c0  file records, $19 bytes summed, valid at +$18,
                           sum at +$19.  +$00 current level (0-31),
                           +$01 game cleared, +$06 lives, +$07 flags,
                           +$08 highest level reached
  $a200  ranking tables     $ab bytes, valid $a2aa, sum $a2ab
  $a2ad  per-level records  $c1 bytes, valid $a36d, sum $a36e
           $a2ad + 3*lvl  best score (24-bit), $a30d + lvl  medal count (0-5)
           $a32d + lvl / $a34d + lvl  per-level flags
  $a370  global progress    $50 bytes, valid $a3be, sum $a3c0
           $a370-$a373  bitmap of the 32 levels cleared
           $a37b  flags,  $a37c-$a383  flag bytes, $a384  $38 bytes
  $a3f2  extra record       $31 bytes, valid $a422, sum $a423

The Japanese releases make two records longer: the file records sum $1d
bytes (valid at +$1c, sum at +$1d, the fields from +$0f on 4 bytes later)
and the extra record sums $41 (valid $a432, sum $a433).

usage: make_save.py [--jp] OUT.sav [TITLE]
  --jp   lay the save out for the Japanese releases
  TITLE  title-screen variant chosen after beating the game ($a3bf, 0 = default)
"""
import sys

SRAM = 0x2000
BASE = 0xa000


def checksum(buf, start, length, valid_at, sum_at):
    buf[valid_at - BASE] = 1
    s = sum(buf[start - BASE:start - BASE + length]) & 0xffff
    buf[sum_at - BASE] = s & 0xff
    buf[sum_at - BASE + 1] = s >> 8


def main():
    jp = '--jp' in sys.argv
    if jp:
        sys.argv.remove('--jp')
    file_len, extra_len, extra_valid = (0x1d, 0x41, 0xa432) if jp else (0x19, 0x31, 0xa422)
    sav = bytearray(SRAM)
    # three save files, all with the game beaten, parked at different worlds
    for slot, level in enumerate((0x1f, 0x10, 0x1c)):
        r = 0xa100 + slot * 0x40
        sav[r + 0x00 - BASE] = level     # current level
        sav[r + 0x01 - BASE] = 1         # game cleared
        sav[r + 0x06 - BASE] = 5         # lives
        sav[r + 0x07 - BASE] = 0x03      # flags (as set by the game on clear)
        sav[r + 0x08 - BASE] = 0x1f      # highest level reached
        checksum(sav, r, file_len, r + file_len - 1, r + file_len)
    # ranking tables: empty but valid
    checksum(sav, 0xa200, 0xab, 0xa2aa, 0xa2ab)
    # per-level records: 30,000 points and all medals on every level
    for lvl in range(32):
        score = 30000
        o = 0xa2ad + 3 * lvl - BASE
        sav[o:o + 3] = score.to_bytes(3, 'little')
        sav[0xa30d + lvl - BASE] = 5
        sav[0xa32d + lvl - BASE] = 1
        sav[0xa34d + lvl - BASE] = 1
    checksum(sav, 0xa2ad, 0xc1, 0xa36d, 0xa36e)
    # global progress: every level cleared, flag bytes set
    for i in range(4):
        sav[0xa370 + i - BASE] = 0xff
    sav[0xa37b - BASE] = 0xff
    sav[0xa3bf - BASE] = int(sys.argv[2]) if len(sys.argv) > 2 else 0
    for i in range(8):
        sav[0xa37c + i - BASE] = 0xff
    checksum(sav, 0xa370, 0x50, 0xa3be, 0xa3c0)
    checksum(sav, 0xa3f2, extra_len, extra_valid, extra_valid + 1)
    with open(sys.argv[1], 'wb') as f:
        f.write(sav)


if __name__ == '__main__':
    main()
