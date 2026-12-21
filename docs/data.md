# Menu, picture and table data

`tools/datamap.txt` lists the data regions that the level, text, music and
palette decoders don't cover: the screens and pictures of the menus, Album,
Toy Box, Mystery Room, printer, title and ending screens, the gameplay tables
(collision, hitboxes, scores, camera triggers, water currents, red coins,
timers), the sound-effect tables, the demo inputs, and the small tables and
pointer tables that all this code reads. Bytes nothing reads any more are
listed too, as `unused`, with what they look like. The Japanese releases keep a map of their
own, `tools/versions/jp.datamap.txt`, for the data they copy from their ROM (formats `level`
and `music` there point at the level and sound decoders; see
[versions.md](versions.md)). `tools/datamap.py` reads the list:

```bash
python3 -I tools/datamap.py baserom.gbc list
```

```bash
python3 -I tools/datamap.py baserom.gbc show RouletteCourseTilemaps
```

```bash
python3 -I tools/datamap.py baserom.gbc check
```

Each line of `datamap.txt` is

    BB:SSSS BB:EEEE FORMAT Name ; what it is -- the code that reads it

with the end address exclusive (`BB:8000` means the end of the bank). Every
entry was found by reading the code that loads or indexes the data, and its
size comes from that code: a copy length, a loop count, a table index range,
or the next pointer in a table. Entries marked `[medium confidence]` or
`[low confidence]` have an end or a purpose inferred from the bytes rather
than from a length in the code.

The disassembler uses the list in three ways:

* `tiles` regions are extracted as PNG files in `gfx/`, like the tiles the
  emulator trace saw copied to VRAM.
* `jumptable` regions bound the jump tables it follows, so the bytes after a
  table are not read as one more entry.
* Everything else stays as `db` lines in the sources or in `data/*.bin`; the
  map is what says what those bytes are.

## Formats

| Format | Layout |
| --- | --- |
| `tiles` | 2bpp tiles, 16 bytes each. Printer tile sets keep tiles `$80`-`$ff` first, then `$00`-`$7f`, matching the $8800 tile addressing. |
| `screen` | A 20x18 screen: 360 tile numbers, row by row, then 360 CGB attribute bytes. `ExpandScreenTilemap` (00:1570) and `CopyScreenTilemap` (00:0f56) read this layout. Several screens can follow each other (multi-page prints, the Roulette course previews). |
| `map:WxH` | W x H tile numbers, row by row. |
| `attrmap:WxH` | W x H attribute bytes (bit 7 priority, 6 Y flip, 5 X flip, 3 VRAM bank, 0-2 palette). |
| `tilemap:WxH` | A `map` immediately followed by its `attrmap`. |
| `palette` | CGB palettes: four little-endian RGB555 colours, 8 bytes each. |
| `farptrs` | 3-byte far pointers: `dw address`, `db bank`. |
| `ptrs` | 2-byte pointers into the same bank; `ptrs:BB` when the code switches to bank BB first. |
| `jumptable` | 2-byte code addresses indexed by a state number (`rst $00`). |
| `sprites` | Sprite lists: Y, X, tile, attributes, 4 bytes per sprite. |
| `farcall` | The 3-byte operand after `rst $10` (address, bank). |
| `ramcode` | Code copied to RAM and run there (the OAM DMA routine, run from HRAM). |
| `table` | A small fixed-size table; the description gives the entry layout. |
| `text` | Message text in the game's character code. |
| `inputs` | Recorded joypad input. |
| `unused` | Bytes nothing reads; the description says what they look like. |

## How the screens find their data

Most of these screens pick their data through far-pointer tables indexed by
a menu variable, so the emulator trace only sees the entries it happened to
open. Reading the tables statically reaches all of them:

* **Album (bank $0a):** 31 pictures (`wAlbumPicture`). Per picture there are
  far pointers to the view tiles (`0a:6bad`), the view screen (`0a:6c0a`),
  the printer tiles (`0a:6d49`) and the printer screens (`0a:6da6`). Pages 3
  and 4 hold two pictures split into four quarters each.
* **Toy Box (bank $14):** the Roulette's 32 course previews
  (`RouletteCourseTilemaps`, banks $26/$27), the fortune card screens in bank
  $23, the calendar and memo pages.
* **Mystery Room and printer (bank $15):** 8 items selected by
  `wMysteryRoomItem`, each with up to 15 designs (`wMysteryRoomDesign`);
  per-item tables of print tiles, preview tiles and screens spread over banks
  $1e, $22, $33-$3f. Multi-page designs chain several 20x18 screens and give
  the page count in a table next to the pointers. The banner item builds its
  letters from a large font: tile numbers in bank $3e and attributes in bank
  $33, 64 bytes per character.
* **Pop-up window (bank $15):** the print / edit window slid in over other
  screens, its sprite labels, the message keyboard (4 character sets of 7x32
  key codes and attributes) and the Game Boy Printer packet templates.
