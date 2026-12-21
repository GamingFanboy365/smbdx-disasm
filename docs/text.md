# Text

Worked out from the disassembly and the ROM's own font graphics. Every block
listed here decodes to readable text with `tools/text.py`:

```
python3 tools/text.py baserom.gbc dump      # every block: location, format, text
python3 tools/text.py baserom.gbc ranges    # start end label, file offsets in hex
```

The game has no text engine and no common character set. Everything on screen
is background tiles, and text is stored as the tile numbers of whatever font
the screen has loaded. The same byte is a different character on different
screens. To decode a block you need to know which tileset is in VRAM when it
is drawn, and for tilemaps also the VRAM bank (attribute bit 3).

There are eight fonts. Only the message font has a real character set: one
byte per character, with marks, that the player can type.

## Fonts

### Main font

The main font has `0`–`9` at `$d0`–`$d9`, `A`–`Z` at `$da`–`$f3` and a blank at
`$f4`. `$f5`–`$f7` are solid tiles in colours 1–3, and a screen may use one of
them as its blank. `$f8` is `-` and `$f9` is `×`. `NumberToDigits` relies on
`$d0` = `0`. Several tilesets carry this font. The letters always sit at the
same place, but the punctuation around them differs:

| Tile | Level tileset `$01` | Ranking tileset `$1b` (`$31` copy) | Map tileset `$0e` / `$1a` |
| --- | --- | --- | --- |
| `$c9` | – | `,` | – |
| `$ca` | `▶` (cursor) | box | – |
| `$cb` | – | `←` (X-flipped: `→`) | – |
| `$cc` | `?` | `▶` | – |
| `$cd` | `★` (second-quest mark) | `★` | – |
| `$ce` | `.` | `.` | – |
| `$cf` | `'` | `'` | – |
| `$fa` | solid | `♥` | – |
| `$fb` | `!` | `!` | `!` |
| `$fc` | `,` | `/` | `/` |
| `$fd` | – | `_` | `★` |
| `$fe` | – | `×` (`$31`: `?`) | `×` |

The map tileset draws light letters on a dark background (colour 3).

Where the font lives:

* **Tileset `$01`.** `LoadTilesetBothBanks` copies bank `$01` `$4000`–`$57ff` to
  VRAM bank 0 for levels (`PrepareLevelScreen`), the continue and save
  questions, the link-error screen and the file screens. The castle endings,
  the Warp Zone message, GAME OVER and TIME UP are drawn over the level's
  VRAM, so they use it too.
* **VRAM bank 1 of tilesets `$17` and `$19`.** The same glyphs at the same
  numbers. File-select strips use attribute `$08` to reach them.
* **Tileset `$1b` (ranking, name entry) and bank `$31`.** `$31` is loaded by
  `RankingTable`.
* **Tileset `$0e` (world map, Challenge menu, level select) and `$1a`
  (Challenge results).**

### Lower-case font (VRAM bank 1 of tileset `$1b`)

This is the main font moved down by `$50`: `0`–`9` at `$80`, `A`–`Z` at `$8a`,
blank at `$a4`, `-` at `$a8`, `×` `♥` `!` `/` `_` at `$a9`–`$ad`. It adds
`a`–`z` at `$d0`–`$e9`. The infrared ranking-trade prompt uses it.

### Pause-window letters (VRAM bank 1 of tileset `$01`)

The pause window only has the letters it needs:

| Range | Characters |
| --- | --- |
| `$50`–`$59` | `0`–`9` |
| `$5a`–`$5f` | `A` `C` `D` `E` `I` `L` |
| `$69`–`$6f` | `/` `N` `O` `R` `S` `T` `U` |
| `$7a`–`$7d` | `V` `W` `Y` `-` |

`$fa` is the window's blank.

### Staff-roll font (`CongratsTiles`, `$04:52e2`, loaded at `$8800`)

`0`–`9` at `$80`, `A`–`Z` at `$8a`, then `*` `-` `.` at `$a4`–`$a6` and `!` at
`$a8`. `$bf` is blank. `$a9`–`$be` are the big two-row title letters and
`$c0`–`$ff` the Nintendo logo.

### CGB-only screen font (`$1b:7750`, `$600` bytes to `$8800`)

The same digits and capitals as the lower-case font (`$80`, `$8a`), with `!`
`×` `-` `.` `'` `★` at `$a4`–`$a9`, blank at `$aa` and `®` at `$ac`. Bold logo
letters fill `$b0`–`$d0` in the order the words need them (`$b0` = G, `$b7` =
S, …). The trademark sign spans `$c0`–`$c1`.

### Small font (tileset `$17`, VRAM bank 0)

This is only the letters of one dialog: `$e0`–`$ec` = `R A S G O H S T Y N ? E ▶`,
with `$c0` as blank. The You vs Boo reset question uses it.

### Fortune font (tileset bank `$23`, loaded at `$8000`)

| Range | Characters |
| --- | --- |
| `$c0`–`$d9` | `A`–`Z` |
| `$da`–`$f2` | `a`–`y` |
| `$f3` | `&` |
| `$f4` | `·` |
| `$f5`–`$f8` | `,` `.` `?` `!` |
| `$f9` | `z` |
| `$fa`–`$fe` | `-` `'` `"` `:` `;` |
| `$ff` | `&` |
| `$1d` | blank |

### Message font (bank `$25`)

User messages, Album captions and calendar memos use this font, and it is the
character set of the message-entry keyboard. `LoadMessageFontTiles`
(`$15:6c8d`) renders a message by copying, for each byte `b`, the tile at
`$25:4800 + (b xor $80) × 16`. So bytes `$80`–`$ff` are the tiles at
`$4800`–`$4fff`, and `$00`–`$7f` the tiles at `$5000`–`$57ff`.

| Bytes | Characters |
| --- | --- |
| `$00` | blank |
| `$01`–`$0a` | `0`–`9` |
| `$0b`–`$24` | `A`–`Z` |
| `$25`–`$3e` | `a`–`z` |
| `$3f`–`$75` | hiragana, あ … ん, then small ぁぃぅぇぉっゃゅょ |
| `$76`–`$ac` | katakana in the same order (ア … ン, small ァ … ョ) |
| `$ad`–`$bf` | `+ - × ÷ = % & α β ↑ ↓ ← → @ _`, face, `/ ~`, envelope |
| `$c0`–`$cf` | `♪ ♥ 年 月 日 $ ¥ €`, right single and double quote, `! ? ; : , .` |
| `$d0`–`$de` | `・ ‥ 「 」 。 、 ( ) < > 〜 ♩ ♫ m L` |
| `$df`–`$ff` | keyboard frame, mark and key tiles |

**Marks.** A message is 54 two-byte cells: character, then mark (`$00` =
none). The mark is drawn in the row above the character. The mark keys are
`$e6` (acute), `$e8` (diaeresis), `$ea` (dakuten) and `$ec` (handakuten).
`MessageEntryPressKey` stores the key + 1 (`$e7`, `$e9`, `$eb`, `$ed`), which
is the same mark tile drawn lower. A key may only mark characters whose
`MessageEntryKeyFlags` byte (one per character code) has that key's bit.
Melody notes (`A`–`G`) take the melody keys `$f5`–`$f9` (sharp, up, down,
sharp up, sharp down) as their mark; `PlayMessageAsMelody` plays them.

**Command keys.** In `MessageEntryKeyFlags`, bit 7 marks a command key. Its
low nibble picks the command: 0 switch charset (`$f3`), 1 melody mark
(`$f5`–`$f9`, only once the melody keys are unlocked), 2 new line (`$fb`),
3 cursor right (`$fc`), 4 end (`$fd`, `$fe`), 5 clear (`$f4`). `$ff` in a
keyboard map is a dead key.

## Formats

| Format | Layout | Read by |
| --- | --- | --- |
| Strip list | Records of VRAM address (high, low), `mode << 6 \| length`, data. A high byte of 0 ends the list. Modes 0 and 2 have `length` (attribute, tile) pairs; modes 1 and 3 have one pair, repeated. Modes 0 and 1 are rows, 2 and 3 are columns | `DrawVRAMStrips`, or copied into `wVRAMBuffer` |
| Screen | 18 rows of 20 tiles, then 18 rows of 20 attributes (720 bytes) | `CopyScreenTilemap`, `ExpandScreenTilemap` |
| Staff roll | 20 tiles per line, attributes `$600` bytes later | `SetCongratsLineSource`, `CongratsVBlankScrollRow` |
| Fortune card | 4 rows of 18 tiles: a mark row, then a text row, twice | `CopyTileBlock18x4` |
| Message | 3 lines of 18 (character, mark) pairs (108 bytes) | `LoadMessageFontTiles` |
| Keyboard | 7 rows of 32 key codes (text on rows 0, 2, 4, 6), then 7 rows of attributes | `MessageEntrySetCharset` |

Fortune cards have no apostrophe tile. A comma (`$f5`) in the mark row stands
for an apostrophe before the character under it. Commas in the text row are
real commas.

The staff roll copies 32 bytes per line, but lines are 20 bytes apart and
only 20 columns show. `CongratsLineOrder` (`$04:6722`) is the scroll script:
0 = blank line, otherwise a line number. The attributes for line *n* are at
`$04:60e2 + 20n`, because `CongratsVBlankScrollRow` adds `$600` to the
source.

## Where the text is

Addresses are `bank:address`; file offset = `bank × $4000 + address − $4000`.

### Strip lists (main font unless noted)

| Location | Bytes | Contents |
| --- | --- | --- |
| `$03:513e`–`$52f0` | `$1b3` | Castle endings: 11 lists of one or two strips (for example "THANK YOU"). Pointer table `$03:52f1` (18 words), copy lengths `$03:5315` (one per word, at even offsets), first message per world `$03:5339` (8 for Mario, then 8 for Luigi; world 8 in the second quest or the Lost Levels switches to entry 6). The first three pointers are never selected |
| `$04:4e10` | `$3f` | `ChallengePauseStrips` (pause letters: one word) |
| `$04:4f2f` | `$20` | `PauseMenuAfterSaveStrips` (pause letters: one word) |
| `$06:4a79` | `$27` | `LinkErrorScreenStrips`; `DrawLinkErrorCodes` adds the digits |
| `$06:5623` | `$4f` | Infrared ranking-trade prompt (lower-case font). `$06:5697` is the same strips filled with blanks |
| `$06:58fc` | `$12` | A "MISS" strip that nothing references |
| `$08:62be`, `$08:62ed` | `$2f` each | Warp Zone message, two positions. Pointers at `$08:639e`, choice per Warp Zone at `$08:63a2` (first game) and `$08:63a5` (Lost Levels). The pipe-number digit strips follow |
| `$09:4647` | `$16` | GAME OVER (`VRAMStripLists` entry 1) |
| `$09:47bc` | `$12` | TIME UP |
| `$0b:5e52` | `$55` | `BooResetDialogStrips` (small font); `$0b:5e9c` is its cursor tail |
| `$11:4000` | `$26` | `ContinueQuestionStrips` (`VRAMStripLists` entry 10) |
| `$11:410c` | `$2a` | `SaveQuestionStrips` |
| `$11:45a3` | `$0c` | File label template "W1-1" (`BuildFileLevelStrip`) |
| `$11:46e5`–`$476f` | `$8b` | File-select copy/clear dialogs. Four lists, with entry points at `46e5`, `46ea`, `4702`, `470a`, `471d`, `4732` and `4753` (`VRAMStripLists` entries 4–9) |
| `$11:6702`, `673e`, `677a`, `6788` | `$c2` | Challenge results captions (map tileset `$1a`) |
| `$11:6ea0` | `$1b` | `LevelSelectStrips` (map tileset `$0e`) |

### Tile strings and tables

| Location | Bytes | Contents |
| --- | --- | --- |
| `$07:58ed` | `$78` of `$aa` | `DefaultRankingTable`: ten 6-character names as (attribute, tile) pairs (ranking font). Then ten 3-byte scores, ten course bytes and ten zero bytes |
| `$09:52fe` | `$60` | Name entry: the character typed at each cursor position (6 rows of 16, `$00` = no key). `$09:523e` / `$09:529e` hold the cursor sprite Y / X |
| `$11:464a` | 4 | File label "NEW " (`AppendFileNewLabel`) |
| `$14:6e0c` | `$12` | Ranking-table save question (bank `$31` font, `$fe` = `?`) |
| `$15:4719`, `48d9`, `4a99`, `4c59` | `$1c0` each | Message keyboards: Latin, symbols, hiragana, katakana. Pointers at `$15:4e19` |
| `$15:51c9` | `$14` | `MessageEntryBottomKeys` |

### Screens with text

| Location | Tileset | Contents |
| --- | --- | --- |
| `$09:4daf` | `$1b` | Name entry: letter grid, COLOR, END |
| `$0e:5800` | `$0e` | Challenge level grid with the total-score caption (copied to WRAM `$dc00`) |
| `$0e:5b50` + `n × $2d0` | `$0e` | World maps 1–8 (WORLD, COINS, SCORE captions, chosen by `LoadWorldMapScreen`) |
| `$0f:5800`, `$0f:5ad0` | `$01` | Pause windows, normal and Challenge (pause letters in VRAM bank 1) |
| `$19:72d0` | `$19` | File select (level-label placeholders) |
| `$1a:7000`, `$1a:72d0` | `$1a` | Challenge results, castle and other levels |
| `$1b:7d50` | own | CGB-only warning: 18 rows of 32 tiles, no attributes |

Many other screens (title, menus, Toy Box, Album, calendar, VS) draw their
words as pictures, not with a font. `text.py` does not decode them.

### Staff roll, fortunes, messages

| Location | Bytes | Contents |
| --- | --- | --- |
| `$04:5ae2` | `$500` | `CongratsTextLines`: 64 lines. Lines 1–2 are the big title, 60–63 the logo, then zeros to `$600` and the attributes |
| `$31:5800`, `5ec0`, `6580`, `6c40`, `7300` | `$360` each | Toy Box fortunes: 12 cards for each of the 5 results. Each block is followed by its `$360` bytes of attributes. Pointers are `$14:48ae` (text) and `$14:48b8` (attributes); `Random` × 12 / 256 picks the card |
| `$0b:62f0` | `$1290` | `SRAMDefaultTable`: 44 messages. 0–29 are the Album captions (28–29 are melodies). 30–43 are the 14 calendar memos (three dated entries, then the default memo text) |

## Totals

`text.py` decodes 65 blocks, 24,219 bytes: 37 strip lists and tile strings,
16 screens (15 of 20×18 with attributes, plus the CGB-only screen), the staff
roll, 5 fortune blocks, the message table and 5 keyboard tables. The screens
are mostly pictures with a few words, so the progress table in the README
counts only the other blocks (12,843 bytes) as decoded text.

The tables above have names in `tools/symbols.txt` (for example
`CastleEndingStrips`, `WarpZoneTextStrips`, `FortuneCards`, `KeyboardLatin`,
`MessageFont`).

## The Japanese releases

`text.py` also reads Japan (NP) and Japan (Rev 1) (NP), which it recognises by
the header's destination code. The two give the same output, since Rev 1
only changes the home bank:

```
python3 tools/text.py baserom-jp.gbc dump
```

Most of the words a player sees in a level stay in English: the castle
messages, the Warp Zone message, GAME OVER and TIME UP, the continue screen
and the file screens. They are at other addresses (the table `JP_AT` in
`text.py`), and some changed:

* **Continue screen.** It offers CONTINUE, SAVE and END in one list, and the
  separate save question is gone.
* **You vs. Boo.** The reset dialog asks to erase the *ghost*: the Japanese
  release calls the mode You vs. Ghost.
* **Pause window.** Japan's pause letters add `K` (`$66`), `!` (`$67`) and a
  cursor (`$7e`), and have a star at `$69` where the original has `/`. The
  Challenge pause offers RETRY instead of END, and the pause menu after
  saving says OK!.
* **Default rankings.** The ten default names are the Japanese names of the
  characters, written in capitals.

The Japanese text is in three places:

* **Album captions and calendar memos** (`SRAMDefaultTable`, `$0b:637d`). They
  use the message font, which already has hiragana and katakana, so they
  decode with the same table. After a kana, `-` is written as the long-vowel
  mark `ー`.
* **Toy Box fortunes** (`FortuneCards`, `$31:5200`; pointers `$14:48bd`). The
  card format is the same as in the original, but the font is Japanese. It is
  in bank `$23`, and the cards use the `$8800` tile mode:

  | Tiles | Characters |
  | --- | --- |
  | `$c0`–`$f6` | hiragana, あ … ん, then small ぁぃぅぇぉっゃゅょ |
  | `$00`–`$1c` | ク ッ ハ フ ァ ノ ヤ ー ホ (`$09`, dakuten) ー ル コ イ ン ヨ シ ウ ラ ス ツ ア カ キ レ ト マ ネ ? |
  | `$ab`–`$af`, `$bb`–`$be` | ア ソ ャ ム オ, ワ チ ケ ヒ |
  | `$f7`–`$fd` | `3`, `V S G A M E` |
  | `$ff` | 。 |
  | `$1d`, `$7f` | blank |

  In the mark row, `$09` is the dakuten and `$fe` the handakuten, so that
  `$02` (ハ) under `$fe` reads パ. The katakana are only the ones the cards
  need.
* **Infrared ranking-trade prompt** (`$06:576c`). It is one sentence drawn as
  a picture, in tiles `$80`–`$92` of tileset `$1b` (VRAM bank 1), one kana
  per tile.

The other Japanese words (title screen, menus, Toy Box, Album headings) are
pictures, as they are in the original.

## Not decoded

* Text drawn as pictures, such as the title-screen and menu words, the
  WIN/LOSE/DRAW tiles in tileset `$17`, the Album and calendar headings, and
  the staff roll's big title. These have no character codes.
* The You vs Boo and VS screens in bank `$13`: their tilemaps are sequential
  picture tiles.
* Glyphs that no decoded text uses: in tileset `$01`, `$c0`–`$c8` (HUD
  pieces) and a few stray letter copies in VRAM bank 1 (`$c0`–`$c6`, `$fc`,
  `$fe`).
* `$06:5697`, the blank version of the trade prompt, and the Warp Zone pipe
  digits are not listed as text blocks.
