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

For the USA, Europe revisions the graphics and data all come from `baserom.gbc`, and the other
ROM is only used to check the result. The Japanese versions also need bytes of their own ROM
(their text, and the graphics it is drawn with): a patch can say `VINCBIN BB:SSSS BB:EEEE`,
and the build extracts that range of `baserom-KEY.gbc` into `data/KEY/`, which is never
committed. (The build passes the directory as `-D VDATA=KEY`, so the same `INCBIN` lines serve
a version built on another.) Each version's changes live in `tools/versions/KEY.asm` as `PATCH` blocks: a range of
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
by several versions is emitted as `IF DEF(_US1) || DEF(_US2)`. Patches may nest (a patch
inside a larger one of another version) but may not partly overlap.

A version whose RAM is laid out differently lists where its variables moved, as
`RAM $start $end shift` lines. `src/ram.asm` then gives that version every RAM name at its
own address with `DEF name EQU $addr`, so code that both versions share uses the right
address for each.

### Drafting a patch file from two ROMs

Rev 1's and Rev 2's patches are written by hand. Japan's are too many for that, so
`tools/mkpatch.py` drafts them from the two ROMs (`make draft-jp` regenerates
`tools/versions/jp.asm`):

* It aligns the two ROMs bank by bank. Each stretch that differs becomes a patch, widened to
  whole lines of the source. A stretch that only differs because an address moved is left
  out, since the label in the source moves by itself.
* Code is disassembled from the other ROM. Its operands are named from the source's labels
  and RAM names wherever the two ROMs agree on what they are. A jump to a place with no label
  gets one (`VJp_BB_AAAA`), so that Japan (Rev 1), which moves the home bank, can move it.
* Data becomes `db` lines, or `VINCBIN` for longer stretches. A plain `call` or `jp` to a
  named routine inside it is still written with the label.
* A stretch that mixes code and data (a routine Japan rewrote around a jump table or a far
  call) is split using a trace of the other ROM, `tools/trace/jp.cdl.gz`: the code it ran is
  disassembled, following branches inside the stretch, the operand of each `rst $10` becomes a
  far pointer and the table after each `rst $00` a list of `dw` addresses. Only real data is
  left as bytes. `tools/tracer/make_save.py --jp` makes the unlocked save that trace started
  from, and `TRACER_CODEBANKS` lets a first trace of a ROM run code in the banks the original
  keeps code in.
* A label of the source that falls inside a patch is put where the other ROM's code that uses
  it says it is.
* It works out the other version's RAM layout from the RAM operands of the code both share.
* `tools/versions/jp.code.txt` lists entry points of Japanese code the trace never ran (a
  routine reached only through a table, a jump the trace never took), so that it is
  disassembled too.
* `tools/versions/jp.labels.txt` places the few labels whose place the shared code gets wrong:
  where Japan grew or reordered a table, the shared reference points at a neighbour. Each line
  names the Japanese code that uses the label.
* `tools/versions/jp.extra.txt` lists 44 small ranges that look like moved addresses but are
  real changes (a different constant that happens to look like an address shift). They were
  found by building and comparing, and are patched anyway.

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

## Japan (NP)

**Builds byte-identically** (`make jp`). 89.8% of the ROM is shared with USA, Europe; the
other 10% is in 50 banks. `tools/versions/jp.asm` has about 1,350 patches, drafted by
`tools/mkpatch.py` as described above. These releases were sold through the Nintendo Power
cartridge-writing service.

* **Text and graphics.** Most of the difference is the Japanese text and the font and title
  graphics it needs. Those come from the Japanese ROM through `VINCBIN` (about 65 KB of the
  81 KB the patches hold). The
  code and tables around them moved to make room, which is why so many banks differ.
* **The data map.** `tools/versions/jp.datamap.txt` describes every byte Japan copies from its
  ROM, in the format of `tools/datamap.txt` but at Japanese addresses, each entry naming the
  Japanese code that reads it. Japan (Rev 1) uses it moved by its home-bank shift. Check it
  with `python3 -I tools/datamap.py baserom-jp.gbc --map tools/versions/jp.datamap.txt
  --layout layout-jp.txt check`. Besides the translated text and redrawn tiles, the map
  shows:
  * **Mystery Room.** Item 1 design 1 is a different picture (a disk-system mascot), item 2
    has a new design (14 in all), item 5 a fifth design, and item 6 drops its first design.
    Some designs have more print pages (item 1 design 2 has 9, design 4 has 4). The banner font
    gains 3 glyphs, so its mark glyphs start at `$e3` instead of `$e0`.
  * **Popup windows** moved from bank `$31` to `$34`, with 12 entries instead of 11.
  * **New screens.** A ranking banner on the continue screen (two more entries in
    `VRAMStripLists`, now 20), a dialog for resetting the Boo records, and one for erasing the
    rankings. The popup labels have 10 sprite lists instead of 8.
  * **Challenge.** 14 of the first 16 score goals are lower.
  * **Album.** Pictures 0-4 have their title lettering redrawn; picture 4 is one tile longer.
  * **Calendar.** The memo tiles have kana headings.
  * **Fortunes.** The card attribute blocks use a second palette for some characters.
  * **Sound.** Three new noise effects: one played by the look-down sound, one when records,
    saves, rankings or messages are erased, and one nothing requests.
  * **Freed space.** `0f:6da0-8000` and `31:73c0-8000` are zeros: their contents moved.
  * **Levels.** The level tables moved (`AreaPointers` `10:6cff`, enemy pointers `05:521d`,
    `05:668d`, `12:6b1c`, overlays `12:4b29`). `tools/levels.py`, `levelmaps.py` and
    `wiki_levels.py` recognise each release by its SHA-1 and read its own tables (`MOVED` in
    `levels.py`); see the level changes below.
* **Level changes.** Comparing every area of both games (`levels.py dump`, and the maps of
  `levelmaps.py`):
  * **Bowser** stands 3 tiles further left in every castle that has him: all eight
    *Super Mario Bros.* castles and the For Super Players ones (worlds 1-8, 9-3 and the
    sub-area `$54`).
  * **6-3** (area `$16`) has the castle area type instead of treetops, so it loads the castle
    tiles at `$8800` (`LoadAreaTypeTiles`). A new check in `PlayAreaMusic` keeps its overground
    music (`$62`) instead of the castle music the type would pick.
  * **8-1** loses one small cloud on its third screen.
  * **8-4**, second part (area `$37`): the flying Cheep-Cheep spawners are at columns 28 and 41
    instead of 31 and 61.
  * **The test level** (area `$20`, which no normal path reaches) gains a Piranha Plant in both
    quests' enemy lists.
  * **You vs Boo courses** `$3b` and `$3f` have some blocks moved or added.
  * **For Super Players:** 4-1 moves one Goomba, 5-1 raises one Koopa group by a tile, and the
    underwater sub-area `$4c` uses a new metatile, `$9e`, in place of `$2f` (the metatile table
    has one more entry, which moves `ChallengeOverlayPointers` 8 bytes later).
  * **Time limits** are unchanged.
* **RAM layout.** Japan keeps its variables in a different place in 19 stretches of RAM: for
  example the save data from `$a422` on sits 16 bytes later, and the work RAM from `$c3eb` to
  `$cb03` 20 bytes later. Japan also uses a few addresses the original leaves alone, such as `$c199`,
  where the Challenge recount adds up the red coins of every level.
* **Text.** Most of the words in levels stay in English. The Japanese text is
  in the Album captions, the calendar memos, the Toy Box fortunes (with a
  kana font of their own) and the infrared trade prompt. `tools/text.py`
  reads them from either Japanese ROM: see [text.md](text.md).
* **Rev 1's changes are already there.** Japan has the Challenge recount and the Album
  pictures it unlocks, the printer error check and the build stamp `$2717` of USA, Europe
  (Rev 1), written slightly differently. So the Japanese release is at least as late as Rev 1.
* **Sound.** The sound engine changed too:
  * the wave pattern several songs share (`1d:557f`) is shifted by one sample;
  * one byte of song `$63`'s second square part (`1d:55bc`, a rest's envelope) is `$27` instead of `$00`;
  * the wave-channel effect queue accepts ids `$3d`–`$4a` instead of `$3e`–`$48`, with about
    450 bytes of new sound-effect code and data behind it;
  * `InitSound` stops the music and effects instead of starting over when the sound hardware
    is already on.
* **Running out of time.** `KillPlayerTimeUp` throws the player up harder and holds the death
  pose longer: Y speed `$c8` and death timer `$30`, against `$e0` and `$18`.
* **Save signature.** The save check still looks for the same `XAHYE` signature as the other
  releases.

## Japan (Rev 1) (NP)

**Builds byte-identically** (`make jp1`). Its patch file starts with `BASED_ON jp` and adds only
the faster `UpdatePalettes` of USA, Europe (Rev 2), shared with `us2.asm`. As in Rev 2, the 25
extra bytes come out of the padding at the end of the home bank (which in Japan starts 19
bytes earlier), and every home-bank routine after it moves.

It extracts Japan's text and graphics from its own ROM into `data/jp1/`, so only
`baserom-jp1.gbc` is needed. The line `ROM 00:0e4a 00:4000 +25` in its patch file says that
from the end of `UpdatePalettes` on, Japan's bytes sit 25 bytes later in this ROM.
