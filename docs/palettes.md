# Palettes

Worked out from the disassembly, then checked against the ROM, the emulator
explorer's palette trace (`tools/trace/tiles.pal.gz`) and probe read logs.
Every colour table listed here can be printed with `tools/palettes.py`:

```
python3 -I tools/palettes.py baserom.gbc list            # every table: address, size, palettes, user
python3 -I tools/palettes.py baserom.gbc dump            # every palette: RGB555 words and #rrggbb
python3 -I tools/palettes.py baserom.gbc dump BooPalettes   # one table (a label or any bank:addr inside it)
python3 -I tools/palettes.py baserom.gbc ranges          # start end label, file offsets in hex
python3 -I tools/palettes.py baserom.gbc ranges --all    # also the palette index / pointer tables
python3 -I tools/palettes.py baserom.gbc areas           # palette set of every area, both games
```

`regions(rom)` in the same file returns `(start, end, label)` for the colour
data only. The index and pointer tables that choose a palette hold no colours.
They are listed separately and returned by `index_regions(rom)`. `ranges --all`
prints both.

The game only uses CGB palettes. The CGB-only warning screen (`09:55e2`) sets
`rBGP` and never touches the colour palettes.

## Colour format

A colour is a little-endian 16-bit word: bits 0–4 red, 5–9 green, 10–14 blue,
each 0–31. Bit 15 is clear in every table listed here. A palette is four
colours (8 bytes), and colour 0 of an OBJ palette is transparent. A full set
is 8 palettes (64 bytes). Most screens store 128 bytes: 8 BG palettes and then
8 OBJ palettes, because that is what `LoadPalettes` copies. `dump` turns each
channel into 8 bits as `v << 3 | v >> 2`.

Many OBJ palettes use `$7de0` (bright blue) as colour 0. It never shows, so the
palette tools evidently used it as a placeholder. Unused OBJ slots are often
filled with it, or with `$03e0` (green) in `EndingTargetPalettes`.

## How palettes reach the hardware

### Buffers

All palette work happens in two WRAM buffers, and the hardware is written only
from them:

| Buffer | Address | Size |
| --- | --- | --- |
| `wBGPalettes` | `$df80` | 32 BG colours (8 palettes) |
| `wObjPalettes` | `$dfc0` | 32 OBJ colours (8 palettes) |

The same addresses in **WRAM bank 7** hold a second copy, the *fade target*
(see Fades). The code switches `rSVBK` to 7, writes palettes there with the
same labels, and switches back.

Code fills the buffers in four ways:

* `LoadPalettes` (`00:0f28`): `a` = ROM bank, `de` = source. It copies **128
  bytes** into `wBGPalettes`, then on into `wObjPalettes`, sets
  `hPalettesDirty` and restores bank `b`. Called with `rSVBK` = 7, it loads a
  fade target instead.
* `LoadObjPalettes` (`00:0f3f`): 64 bytes into `wObjPalettes` only.
* `CopyBytes` / `CopyBytesFromBank` with `de = wBGPalettes`, for 56-, 64- or
  128-byte copies (Album, fortune, roulette, calendar memo, ranking table,
  custom opening, `StoreCongratsTargetPalettes`).
* Small loops that write single colours (player, Boo, Bowser, colour cycles,
  see below).

### Upload

`hPalettesDirty` (`$ffc0`) asks for a full upload at the next VBlank:

* `UpdatePalettes` (`00:0e29`) clears the flag, sets `rBCPS` and `rOCPS` to
  `$80` (index 0, auto-increment) and writes the 64 BG bytes and the 64 OBJ bytes
  interleaved, one byte of each per step. It runs from VBlank modes 0 (normal),
  1 (VS) and 3 (Congratulations), and screens that load with the LCD off also
  call it directly.
* `UpdateAllPalettesFast` (`00:0e02`) does the same as 32 + 32 colour words. It
  is the VBlank mode 2 path (the HDMA screens: Album, Toy Box, calendar,
  ranking table, printing).
* VBlank mode 4 (Super Players title) uploads no palettes.
  `LoadSuperPlayersTitleGfx` writes its 32 BG colours straight to `rBCPD`
  while the LCD is off. This is the only direct palette write outside the
  upload routines.

### Partial updates

`UpdatePartialPalettes` (`00:0e4f`) runs after `UpdatePalettes` in VBlank modes
0 and 1. It uploads just a few palettes, so the in-level loaders do not have to
set `hPalettesDirty`:

| Flag | Uploads |
| --- | --- |
| `wObjPalettesDirty` bit 0 | OBJ palette 4 (player). If `wGameMode` is 2 (VS) or 7 (You vs Boo), OBJ palettes 3 and 4 |
| `wObjPalettesDirty` bit 1 | OBJ palette 7 (Bowser) |
| `wCyclePalPending` | BG palette 1 colour 1 (`$8a`: the cycling colour) |

`wObjPalettesDirty` is cleared after use. `LoadBooPalette` stores 1 into it
directly.

### Fades

Three helpers in bank `$04` change the colours in the bank-0 buffer:

* `BrightenColours` (`04:51bd`, through `FarBrightenBGPalettes` for all 32 BG
  colours or `FarBrightenBGColour` for one): every channel +1, saturating at
  31. Called 32 times, this fades anything to white.
* `FadeColoursToTarget` (`04:5249`, through `FarFadeBGPalettesToTarget`,
  `FarFadeBGColourToTarget` or `FarFadeObjColoursToTarget`): each channel
  above its target in WRAM 7 moves one step down towards it, and a channel at
  or below the target is set to it. The OBJ variant only does the first 12
  colours (OBJ palettes 0–2). This is the fade-in from white.
* `SetBGPalettesWhite` (`04:6a8a`): all 32 BG colours = `$7fff`.

How the screens use them:

| Screen | Out | In (target in WRAM 7) |
| --- | --- | --- |
| Opening logo → title | `FarBrightenBGPalettes`, `$20` frames | title: `TitlePaletteSets` set 0 (`LoadTitleScreen` loads 128 bytes from `18:7750` with `rSVBK` = 7), BG made white, `FarFadeBGPalettesToTarget` for `$20` frames |
| Congratulations | `FarBrightenBGPalettes` | `CongratsPalettes` via `StoreCongratsTargetPalettes`, `SetBGPalettesWhite` |
| Ending | `FarBrightenBGPalettes` | `EndingTargetPalettes` (by character), 44 BG + OBJ colours set white, then BG and the first 12 OBJ colours fade |
| After-castle text (`AfterCastleScreen`) | `FarBrightenBGPalettes` | substate 1 (`06:6280`): target BG palette 0 = black, black, black, `$ffff` (bit 15 set; the fade only looks at the channels); BG set white; `FarFadeBGPalettesToTarget` |
| Challenge menu goal | one colour (`wFadeColourOffset` = `$24`/`$2c`/`$34`: BG palette 4/5/6 colour 2) is saved to WRAM 7, brightened for `$20` frames, then faded back | |

The link-error, game-over, time-up and continue screens write `$0000` to BG
palette 0 colour 0 only. Other colours stay as they were.

### Loads longer than the table

`LoadPalettes` always copies 128 bytes. Four screens point it at a table that
holds only 64 bytes, so their OBJ palettes come from whatever follows. The
probe read logs show these are the only reads by `LoadPalettes` outside the
tables below:

| Screen | Source | OBJ half read from |
| --- | --- | --- |
| Ranking screen, name entry | `09:50a7` | the code of `LoadRankingFindPlace` (`09:50e7`); name entry then sets OBJ palette 0 colour 1 to white |
| Opening logo | `18:7850` | tilemap bytes `18:7890`–`78cf` |
| File select | `19:7620` | tilemap bytes `19:7660`–`769f` (the trace sees `$8f8f` as the player's colour 0, which is transparent) |
| Yoshi hatch | `1c:75e0` | the gfx at `1c:7620`–`765f` |

Ending pictures go the other way. `EndingPalettePtrs` points at the Album
picture tables, so each ending loads one picture's BG set plus the next
picture's set as OBJ palettes.

## Colour tables

51 tables, 8788 bytes. "BG+OBJ" means a 128-byte `LoadPalettes` block.

| Address | Bytes | Label | Contents | Used by |
| --- | --- | --- | --- | --- |
| `04:4000` | 1024 | `AreaBGPalettes` | 16 sets of 8 BG palettes | `LoadAreaPalettes`; also `RouletteCoursePalettes` |
| `04:44e8` | 1024 | `AreaObjPalettes` | 16 sets of 8 OBJ palettes | `LoadAreaObjPalettes` |
| `04:66e2` | 64 | `CongratsPalettes` | BG | `StoreCongratsTargetPalettes` (fade target) |
| `09:40f5` | 16 | `TitleObjPalettes` | OBJ palettes 0–1 | `LoadTitleScreen` |
| `09:50a7` | 64 | `RankingScreenPalettes` | BG | `LoadRankingScreen`, `LoadNameEntryScreen` |
| `09:5364` | 8 | `NameEntryLetterColours` | 4 colours: white, red, green, blue | name entry, BG palette 0 colour 1 = `wNameEntryColour` |
| `09:5aa9` | 64 | `SuperPlayersTitlePalettes` | BG | `LoadSuperPlayersTitleGfx` (straight to `rBCPD`) |
| `0a:4000` | 128 | `AlbumPalettes` | BG+OBJ | Album page screen |
| `0a:5bf9` | 40 | `AlbumCursorPalettes` | 5 OBJ palettes | Album: OBJ palette 0 by `AlbumCursorPalettePtrs[(hFrameCounter >> 1) & $0e]` |
| `0a:636f` | 64 | `AlbumPictureObjPalettes` | OBJ | Album picture view |
| `0a:63af` | 1984 | `AlbumPicturePalettes` | 31 sets of 8 BG palettes | picture view copies palettes 0–6 of picture `wAlbumPicture` and palette 7 of picture 0 (`0a:63e7`); pictures 0–4 are also the ending pictures |
| `0a:70cb` | 128 | `AlbumOverlayPalettes` | BG+OBJ | Album substate 9 (overlay maps) |
| `0a:7316` | 128 | `AlbumMemoryPalettes` | BG+OBJ | Album substate 11 (memory message page) |
| `0b:419a` | 128 | `PlayerPaletteColours` | 16 OBJ palettes | player, star and fire-flower loaders (see below) |
| `0b:5365` | 8 | `BowserObjPalette` | 1 OBJ palette | `LoadBowserPalette` → OBJ palette 7 |
| `0b:5672` | 64 | `VsCourseSelectBGPalettes` | BG | VS course select |
| `0b:56b2` | 64 | `VsCourseSelectObjPalettes` | OBJ | VS course select (the `LoadPalettes` OBJ half, then `LoadObjPalettes` again) |
| `0b:5f7f` | 32 | `BooPalettes` | 4 OBJ palettes | `LoadBooPalette`: OBJ palette 3 by the course's Boo level 0–3 |
| `0b:62b3` | 8 | `CycledPaletteColours` | 4 colours | `CyclePaletteColour` |
| `0e:5ad0` | 128 | `ChallengeMenuPalettes` | BG+OBJ | `LoadChallengeMenu`; `RankingRecords` copies the first 7 palettes |
| `11:5805` | 4 | `ChallengeMeterColours1` | 2 colours | `SetChallengeMeterColours` (meter ≥ `$2e`) |
| `11:5809` | 4 | `ChallengeMeterColours2` | 2 colours | meter ≥ `$5b` |
| `11:580d` | 4 | `ChallengeMeterColours3` | 2 colours | meter ≥ `$88` |
| `11:5c40` | 128 | `WorldMapPalettes` | BG+OBJ | world map, level select |
| `13:511c` | 128 | `VsMarioLosesPalettes` | BG+OBJ | VS result: Mario loses |
| `13:551c` | 128 | `VsMarioWinsPalettes` | BG+OBJ | VS result: Mario wins |
| `13:591c` | 128 | `VsDrawPalettes` | BG+OBJ | outcomes 2 and 3 (draw, time up) on both sides |
| `13:5d1c` | 128 | `VsLuigiLosesPalettes` | BG+OBJ | VS result: Luigi loses |
| `13:611c` | 128 | `VsLuigiWinsPalettes` | BG+OBJ | VS result: Luigi wins |
| `14:4037` | 128 | `ToyBoxPalettes` | BG+OBJ | Toy Box menu |
| `14:42f3` | 128 | `FortunePalettes` | BG+OBJ | fortune screen |
| `14:4694` | 168 | `FortuneResultPalettes` | 3 sets of 7 BG palettes | fortune result, through `FortunePalettePtrs` |
| `14:4b7d` | 128 | `RoulettePalettes` | 8 black BG palettes + OBJ | course roulette (BG is replaced per course) |
| `14:5317` | 128 | `CalendarPalettes` | BG+OBJ | calendar |
| `14:633c` | 128 | `CalendarMemoPalettes` | BG+OBJ | calendar memo page |
| `14:6af6` | 128 | `RankingTablePalettes` | BG+OBJ | ranking table |
| `14:7447` | 16 | `ScoreGaugeColours` | 4 × 2 colours | `RankingRecordsDrawScoreGauge`: BG palette 1 colours 1–2 |
| `15:4e21` | 128 | `MessageEntryPalettes` | BG+OBJ | message entry keyboard (`PrintPopup` substate 3) |
| `15:636a` | 128 | `MysteryRoomPalettes` | BG+OBJ | Mystery Room |
| `15:6984` | 128 | `MysteryRoomItemPalettes` | BG+OBJ | Mystery Room item preview |
| `15:6a04` | 224 | `CustomOpeningPalettes` | 4 sets of 7 BG palettes | item 7 preview (`wMysteryRoomDesign` 0–3) and `LoadCustomOpeningScreen` (`wCustomOpening` 1–4) |
| `18:7750` | 256 | `TitlePaletteSets` | 4 sets of 8 BG palettes | title fade-in and shimmer |
| `18:7850` | 64 | `OpeningLogoPalettes` | BG | `LoadOpeningLogo` |
| `19:75a0` | 128 | `MainMenuPalettes` | BG+OBJ | `LoadMainMenu` |
| `19:7620` | 64 | `FileSelectPalettes` | BG | `LoadFileSelect` |
| `1a:75a0` | 128 | `ChallengeResultsPalettes` | BG+OBJ | Challenge results, levels x-1 to x-3 |
| `1a:7620` | 128 | `ChallengeResultsCastlePalettes` | BG+OBJ | Challenge results, x-4 (`wLevel & 3 = 3`) |
| `1b:72d0` | 128 | `RankingTradePalettes` | BG+OBJ | `LoadRankingTrade` |
| `1c:75a0` | 64 | `ChallengeMissPalettes` | BG | `ChallengeMissScreen` |
| `1c:75e0` | 64 | `YoshiHatchPalettes` | BG | `YoshiHatchScreen`; also the Miss screen's OBJ palettes |
| `20:7b40` | 256 | `EndingTargetPalettes` | 2 × BG+OBJ | ending fade target, Mario then Luigi (`wPlayerCharacter × 128`) |

Where the count is not one, it comes from the code:

* **Area sets:** 16, because the index tables hold `$00`–`$3c` (set × 4)
  and the loader multiplies by 16.
* **Album pictures:** 31. The Album's tile and tilemap pointer tables
  (`0a:6b6f`, `0a:6bad`, `0a:6d49`, `0a:6da6`) all have 31 entries, and
  `AlbumPicturePalettes` ends exactly where `0a:6b6f` begins.
* **Album cursor:** 5 distinct targets of the 8 pointers.
* **Player colours:** the highest offset read is `$72` + 6.
* **Boo:** levels 0–3.
* **Colour cycle:** step `& 3`.
* **Fortune results:** 5 indexes into 3 distinct sets.
* **Custom openings:** designs 0–3, from the wrap values in
  `Data_15_76ba`–`76be`.
* **Title shimmer:** `wTitlePaletteSet` bounces between 0 and 3.
* **Ending targets:** `wPlayerCharacter` 0–1.

Palettes `18:7750`–`18:78d0` and `1c:75a0` / `1c:75e0` are read by code in other banks
through same-address labels (`Data_09_7750`, `Data_06_75a0`, `Data_11_75e0`,
…). Those labels currently sit in the calling bank's padding or unrelated
data.

## Palette index and pointer tables

These choose palettes but hold no colours. They are not in `regions()`.

| Address | Bytes | Label | Meaning |
| --- | --- | --- | --- |
| `04:4400` | 66 | `AreaPaletteIndexes` | *Super Mario Bros.*, per area `$00`–`$41` |
| `04:4442` | 100 | `LostAreaPaletteIndexes` | *For Super Players*, per area `$00`–`$63` |
| `06:59de` | 15 | `EndingPalettePtrs` | 5 far pointers by `wEndingType` − 1 → `0a:63af`, `63ef`, `642f`, `646f`, `64af` (Album pictures 0–4) |
| `0a:5c21` | 16 | `AlbumCursorPalettePtrs` | 8 pointers into `AlbumCursorPalettes` |
| `0b:421a` | 4 | `PlayerPaletteOffsets` | `$12`, `$52`, `$32`, `$72`: Mario, fire Mario, Luigi, fire Luigi |
| `0b:42e4` | 8 | `StarPaletteOffsets` | star cycle (see below) |
| `0b:42ec` | 8 | `PowerUpFlashOffsets` | fire-flower flash, and the fire half of the star cycle |
| `13:402c` | 16 | `VsResultPalettePtrs` | 8 pointers, index `VsResultSideOffsets[wVsResultSide ^ 1]` (0 or 8, `13:651e`) + `wVsOutcome × 2` |
| `14:473c` | 10 | `FortunePalettePtrs` | `4694`, `4704`, `4704`, `4704`, `46cc` by result 0–4 |
| `14:5202` | 96 | `RouletteCoursePalettes` | 32 far pointers (bank `$04`), world × 4 + level → an `AreaBGPalettes` set |
| `14:5e03` | 10 | `CalendarStampPalettes` | BG *attribute* palette number (0 or 2) per stamp |
| `15:6ae4` | 8 | `CustomOpeningPalettePtrs` | `6a04`, `6a3c`, `6a74`, `6aac` |

## Area palettes

`LoadAreaPalettes` (`04:44a6`) runs when an area is loaded. It reads one byte
from `AreaPaletteIndexes`, or from `LostAreaPaletteIndexes` when `wLostLevels`
is nonzero, indexed by `wArea`. It shifts the byte left by 4 and copies 64
bytes from `AreaBGPalettes` + that offset into `wBGPalettes`. Then it falls
into `LoadAreaObjPalettes` (`04:48e8`), which does the same from
`AreaObjPalettes` into `wObjPalettes` and finally far-calls
`FarLoadPlayerPalette`. So the index byte is the set number × 4, and both
games share the 16 sets. `RouletteCoursePalettes` copies the same BG sets for
the 32 *Super Mario Bros.* courses. Its pointers agree with
`AreaPaletteIndexes` `$00`–`$1f`.

`AreaPaletteIndexes` has 66 entries. *Super Mario Bros.* areas `$42`–`$49` (the
placeholders after the VS courses) would read into `LostAreaPaletteIndexes`.
That is harmless only because those areas are never loaded.

| Set | BG colour 0 | *Super Mario Bros.* areas | *For Super Players* areas |
| --- | --- | --- | --- |
| 0 | `$7e2d` sky | 1-1, 1-3, 2-1, 2-3, 4-1, 5-3, 7-3, 8-1, 8-2, 8-3; `$20`, `$26`, `$2a`, `$34` (pipe intro), `$35` | 1-1, 1-3, 4-1, 4-2, 4-3, 5-3, 6-1, 6-3, 9-1, 9-2, A-3, B-1, B-3; `$35`, `$39`, `$3c`, `$3f`, `$42`–`$44`, `$46`, `$4d`, `$50`, `$57`, `$59`, `$5a`, `$5c`, `$5e`, `$5f`, `$62`, `$63` |
| 1 | black (underground) | 1-2, 4-2; `$21`–`$25`, `$28`, `$29`, `$2b`, `$2c`, `$2e`, `$2f`, `$33` | 1-2, 5-2, A-2; `$34`, `$36`–`$38`, `$3a`, `$3b`, `$3d`, `$40`, `$41`, `$45`, `$48`–`$4a`, `$4e`, `$58`, `$5b`, `$5d`, `$60` |
| 2 | `$7d47` water | 2-2, 7-2; `$31`, `$32` | 3-2, 6-2, B-2; `$3e`, `$47`, `$4c`, `$55` |
| 3 | black (castle) | x-4 castles; `$36`, `$37`, `$39` | x-4 castles, 9-3, 9-4; `$52`–`$54`, `$61` |
| 4 | black | 3-1, 3-2; `$27` | 7-1, 7-2, C-1, C-2; `$4b`, `$56` |
| 5 | `$7e2d` sky | 5-1, 5-2, 7-1 | 3-1, 3-3, 5-1, 8-1, A-1, C-3, D-1–D-3; `$4f` |
| 6 | black | 3-3, 6-1, 6-2; `$2d` | 2-1, 2-2, 2-3 |
| 7 | black | 6-3 | 7-3 |
| 8 | `$7e2d` sky | VS `$3a`, `$3e` | – |
| 9 | black | VS `$3d`, `$41` | – |
| 10 | `$7d47` water | VS `$3f` | – |
| 11 | black | VS `$40` | – |
| 12 | black | VS `$3b` | – |
| 13 | `$7e2d` sky | 4-3; `$30`, VS `$3c` | 8-2, 8-3 |
| 14 | `$7d47` water | `$38` (8-4 part) | – |
| 15 | black | – | `$51` |

(`python3 -I tools/palettes.py baserom.gbc areas` lists every area. The level types
are in `docs/levels.md`.)

BG palette 6 (`0000 7fff 7d86 0000`) is the same in all 16 sets. Palette 5
(`… 7b5f 001f 0000`) differs only in colour 0. In the OBJ sets, palette 3 holds
Luigi's colours, palette 4 Mario's and palette 7 Bowser's (`BowserObjPalette`
equals OBJ palette 7 of the overworld sets). OBJ palette 0 of set 8 is a copy
of a BG palette (`7e2d 1bee 0222 0000`, BG set 0 palette 2). Whether that is
deliberate is not known.

## Player, star, fire and VS palettes

`PlayerPaletteColours` (`0b:419a`) is 16 OBJ palettes with colour 0 always
`$7de0`. The loaders copy only colours 1–3 (6 bytes, starting at an *offset of
colour 1*) into OBJ palette 4, or OBJ palette 3 for Luigi's slot in VS. The
transparent colour 0 is left as the area set has it. The palettes:

| Palette | Use |
| --- | --- |
| 0–3 | Mario's star cycle; 2 is normal Mario |
| 4–7 | Luigi's star cycle; 6 is normal Luigi |
| 10 | fire Mario |
| 14 | fire Luigi |
| 8, 9, 11–13, 15 | all `$7de0`, never read |

* `LoadPlayerPalette`: `PlayerPaletteOffsets[character × 2 + wPlayerFire]`. In
  VS (`wGameMode` 2) it loads Mario or Luigi by `wVsCurrentPlayer` and
  `wLinkMaster`. `LoadMarioObjPalette` writes palette 4 and
  `LoadLuigiObjPalette` palette 3. Both set `wObjPalettesDirty` bit 0.
  `LoadVsPlayerPalettes` loads both slots from the players' recorded fire
  flags.
* `LoadStarPalette`: index `wStarPaletteStep + wPlayerFire × 8 + character × 4`
  (VS: + 4 for Luigi's slot) into `StarPaletteOffsets`. With fire, the index
  runs past the 8-byte table into `PowerUpFlashOffsets`. That is why the fire
  cycle shows the fire palette (10 / 14) at step 2, where the plain cycle
  shows the normal one. `EndStarPower` leaves the step at 2.
* `LoadPowerUpFlashPalette`: `PowerUpFlashOffsets[wPowerUpAnimStep & 3 +
  character × 4]`, alternating star colours with the fire palette while the
  player grows into fire form.
* `LoadBooPalette` (You vs Boo only): `BooPalettes[wBooLevels[course]]` →
  all four colours of OBJ palette 3.
* `LoadBowserPalette`: `BowserObjPalette` → OBJ palette 7, flag bit 1. It is
  skipped in *For Super Players* 8-4 while the object is in the first four
  screens.

## Title screen

`LoadOpeningLogo` shows the logo with `OpeningLogoPalettes` and brightens it to
white. `LoadTitleScreen` puts set 0 of `TitlePaletteSets` (with set 1 as the
unused OBJ half) into WRAM 7, sets the BG to white, loads `TitleObjPalettes`
into OBJ palettes 0–1, and fades in.

The shimmer then copies one palette at a time from the four sets (64 bytes
each, `18:7750`, `7790`, `77d0`, `7810`). Each set has the same layout.
Palettes 0–5 are the colours of the logo letters, getting lighter from set 0
to set 3. Palettes 6 and 7 are the same in every set.

* `TitleNextPaletteSet` moves `wTitlePaletteSet` 0 → 3 → 0. After each step
  the title copies palette `wTitlePaletteIndex` of that set into
  `wBGPalettes`, so one letter colour flashes light and back.
* When the set returns to 0, `TitleNextPaletteIndex` moves to the next
  palette, bouncing 0 → 5 → 0. After three bounces (`wScreenTimer2`) the
  effect pauses for `$3c` frames.
* Pressing Start sets `wTitleFlashAll`. Every step then copies the whole
  64-byte set, so all letters flash together once, two frames per step.

## Other animated colours

* **Colour cycle:** `CyclePaletteColour` steps BG palette 1 colour 1 through
  `CycledPaletteColours` (`$22ff`, `$0d16`, `$0cac`, `$0d16`), holding each
  for `CycledPaletteDelays` (16, 8, 8, 8 frames). It uploads through
  `wCyclePalPending`. This is the most common observation in the palette
  trace, in every area set.
* **Fortune shuffle:** every 8 frames of `wFortuneShuffleTimer`, BG palette 2
  colours 1–3 rotate.
* **Challenge meter / score gauge:** `SetChallengeMeterColours` and
  `RankingRecordsDrawScoreGauge` write two colours into BG palette 1 colours
  1–2. `ScoreGaugeColours` entries 1–3 are equal to `ChallengeMeterColours1`–`3`.
* **Name entry:** pressing A on the colour key (cursor `$53`–`$55`) steps
  `wNameEntryColour`, and BG palette 0 colour 1 becomes white, red, green or
  blue. Each typed letter keeps its colour index (`wNameEntryColour + 4`).
* **Roulette:** each settled course copies 64 bytes from the
  `RouletteCoursePalettes` far pointer. Pressing A on the result clears all BG
  colours to black.

## S-CG-CAD palette files

Six blocks in the ROM end with a 32-byte ASCII signature naming a palette
editor (S-CG-CAD) and its version. They are `$220`-byte files saved by that
editor and included whole:

| File | Signature at | Game reads |
| --- | --- | --- |
| `13:511c`–`533c` | `13:531c` | `13:511c`–`519c` |
| `13:551c`–`573c` | `13:571c` | `13:551c`–`559c` |
| `13:591c`–`5b3c` | `13:5b1c` | `13:591c`–`599c` |
| `13:5d1c`–`5f3c` | `13:5f1c` | `13:5d1c`–`5d9c` |
| `13:611c`–`633c` | `13:631c` | `13:611c`–`619c` |
| `14:4bbd`–`4ddd` | `14:4dbd` | `14:4bbd`–`4bfd` (as OBJ, after 64 bytes of zeros) |

The first `$100` bytes of each file are 8-byte palettes, followed by `$100`
bytes that look like 8 palettes on a 32-byte stride, padded with `$7de0` or
`$7fff`. The game only reads the first 128 bytes (64 for the roulette). The
rest of each file, including the signature, is never read in any probe run.
Those bytes are left out of `regions()` (see Unknowns).

## Totals

51 colour tables, 8788 bytes: 1093 whole palettes plus 22 loose colours in the
six colour lists (`NameEntryLetterColours`, `CycledPaletteColours`, the three
`ChallengeMeterColours`, `ScoreGaugeColours`). 12 index and pointer tables,
357 bytes. The 16 area sets account for 2048 bytes and the 31 Album pictures for
1984.

## Unknowns

* **Unread parts of the S-CG-CAD files** (`13:519c`–`531c`,
  `13:559c`–`571c`, `13:599c`–`5b1c`, `13:5d9c`–`5f1c`, `13:619c`–`631c`,
  `14:4bfd`–`4dbd`) and their signatures. They are colour-like words, but
  the game never reads them. Without knowing the file format they can't be
  called palettes for certain, so `regions()` leaves them out.
* **`09:536c`–`536f`** (`0000 03ff`) follows `NameEntryLetterColours` in the
  same data block. Nothing references it.
* **OBJ palettes built from non-palette bytes** on the ranking/name-entry,
  opening-logo, file-select and Yoshi-hatch screens (see "Loads longer than
  the table"). These look like oversights. The screens either use no sprites
  in those palettes, or overwrite the colours that show.
* **`PlayerPaletteColours` 8, 9, 11–13, 15** are filler, and `EndingTargetPalettes`
  OBJ palettes 1–7 are mostly `$03e0` / `$034b` filler. Whether any sprite
  uses them is not known.
* **OBJ set 8, palette 0** holds BG-style colours. Nothing shows whether this is
  deliberate.
* **Area-set themes:** the descriptions above give only colour 0. Which theme
  (day, night, snow and so on) each set is meant for was not checked on
  screen, except set 0 in 1-1.
* **Graphics around `ChallengeMenuPalettes`** (`0e:5ad0`–`5b50`): the trace saw
  this block copied next to tiles, so it used to be extracted as graphics. The
  palette tables are now kept out of the graphics regions; whether all the
  bytes around it are real tiles was not checked.
