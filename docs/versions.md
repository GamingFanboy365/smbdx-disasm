# Versions

Super Mario Bros. Deluxe was released in five distinct ROMs. The disassembly is built from
**USA, Europe** (the original release); the others are described here as differences from it.
`tools/versions.py identify` names any of them, `tools/versions.py diff OTHER.gbc` lists what
changed, and `make versions` builds every version that has patches and refreshes the table in
the README.

| Key | Version | Header title | Dest. | Version byte | SHA-1 |
| --- | --- | --- | --- | --- | --- |
| `us` | USA, Europe | `MARIO DELUXAHYE` | `$01` | `$00` | `f84f26f22751b58ed57bd332274e18131660729a` |
| `us1` | USA, Europe (Rev 1) | `MARIO DELUXAHYE` | `$01` | `$01` | `07295cd60ae44183ebecb013930727e0404169d5` |
| `us2` | USA, Europe (Rev 2), also sold as Europe (Rev 2) | `MARIO DELUXAHYE` | `$01` | `$02` | `254f2254e9d54e2501e3e4ebe09491e03573a6a4` |
| `jp` | Japan (NP) | `MARIO DELUXAHYJ` | `$00` | `$00` | `94466f48d8b4f811608ce8641de5f82315cd60b5` |
| `jp1` | Japan (Rev 1) (NP), also sold as Japan (En) (Rev 1) (NP) | `MARIO DELUXAHYJ` | `$00` | `$01` | `e61d564e1ff19eb4b7c62a6cd96214f2bca4b01d` |

Two of the commonly circulated files are byte-identical to others: Europe (Rev 2) is the same
ROM as USA, Europe (Rev 2), and Japan (En) (Rev 1) (NP) the same as Japan (Rev 1) (NP).

## Building another version

Put that version's ROM in the repository root as `baserom-KEY.gbc` (for example
`baserom-us1.gbc`) next to `baserom.gbc`, then:

```bash
make us1
```

The graphics and data still come from `baserom.gbc`; the other ROM is only used to check the
result. Each version's changes live in `tools/versions/KEY.asm` as `PATCH` blocks: a range of
the original ROM and the source that replaces it. `tools/disasm.py` puts each one into the
generated sources as

```
IF DEF(_US1)
	<Rev 1 source>
ELSE
	<original source>
ENDC
```

and the Makefile assembles with `-D _US1`. Code after a change moves, and everything that
refers to it is a label, so those references need no patch. Addresses the disassembler can't
see as addresses by itself (a table's address built from two `ld a, n` halves, an absolute
load from ROM, a pointer inside data) are listed in `tools/operands.txt` and written as
`LOW(Label)`, `HIGH(Label)` or the label. `ld hl` / `ld de` with the address of a table in the
home bank are found automatically, since that bank is always mapped.

A version can build on another: a patch file that starts with `BASED_ON us1` gets all of
Rev 1's patches too, except where it has its own patch at the same address. A patch shared
by several versions is emitted as `IF DEF(_US1) || DEF(_US2)`.

## USA, Europe (Rev 1)

**Builds byte-identically** (`make us1`). 99.9% of the ROM is shared with the original; the
changes are in banks `$07`, `$11` and `$15` (bank `$00` differs only in the checksum, and
bank `$09` only where code moved).

* **Challenge Album pictures.** Rev 1 adds code to `SumChallengeTotalScore` (which adds up
  the best scores of the 32 Challenge levels) that also counts, from each level's saved
  record, how many levels have all 5 red coins, the score goal and the Yoshi egg
  (`wChallengeRedCoinLevels`, `wChallengeScoreLevels`, `wChallengeEggLevels`). Once a count
  reaches 32, the matching Album picture is unlocked (`wAlbumUnlocked2` bits 4, 3 and 2). In
  the original those pictures depend only on the counts kept while playing, so a save that
  had already finished the levels could miss them.
* **Printer error.** Before starting a print, Rev 1 calls `PrinterSetErrorCode`, and if the
  printer's keep-alive byte is not `$81` it sets `wPrinterErrorCode` to 1 (no printer
  connected) instead of carrying on.
* **Unused build stamp.** `ResetRankingTable` has code that never runs (it follows
  `ld a, $00 / and a / jr z`) which would write a 4-digit hex number into the ranking names:
  `$4421` in the original, `$2717` in Rev 1. It looks like a build number.
* **Free space.** The added code takes 87 bytes of the free space at the end of bank `$11` and
  15 bytes at the end of bank `$15`, so the banks stay the same size.

## USA, Europe (Rev 2)

**Builds byte-identically** (`make us2`). Its patch file, `tools/versions/us2.asm`, starts with
`BASED_ON us1`: Rev 2 has every Rev 1 change, plus one more.

* **Faster palette upload.** `UpdatePalettes`, which copies `wBGPalettes` and `wObjPalettes`
  to the hardware when they have changed, originally sends one byte of each per loop and
  works out both addresses again every time. Rev 2 sends the BG palettes and then the OBJ
  palettes, 4 bytes per loop, stepping through them with `ld a, [hli]`. That is far fewer
  instructions per frame in which the palettes change.
* The new loop is 25 bytes longer. Those bytes come out of the zero padding at the end of the
  home bank, and every home-bank routine after `UpdatePalettes` moves down by 25 bytes.

Measured against the original, Rev 2 looks like changes in 14 banks (99.5% shared), but
everything apart from those two changes and Rev 1's is a call or table address that moved.

## Japan (NP) and Japan (Rev 1) (NP)

Not disassembled yet. About 89.8% is shared with USA, Europe, with differences in 50 banks:
the Japanese text and the graphics it needs, and the code and data that moved around them.
These were released through the Nintendo Power cartridge-writing service.

Japan (Rev 1) differs from Japan (NP) in the same 14 banks, and the same way, as Rev 2 differs
from Rev 1: it has the same faster `UpdatePalettes`, adding the same 25 bytes to the home bank.
Whether the Japanese releases also have Rev 1's changes is not yet checked.
