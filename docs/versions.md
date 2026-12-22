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
  (`wChallengeRedCoinLevels`, `wChallengeScoreLevels`, `wChallengeEggLevels`). After a
  level's result is saved (`ChallengeResults`), a count of 32 unlocks the matching Album
  picture (`wAlbumUnlocked2` bits 4, 3 and 2). The original counts the same records when the
  Challenge menu loads, but sets those bits only as the menu draws the new goal mark that
  brings a count to 32.
* **Printer error.** After the first exchange of a print, if the keep-alive byte is not `$81`
  (something other than a printer answered) Rev 1 sets `wPrinterErrorCode` to 1 (no printer
  connected) and shows the error instead of carrying on; with nothing connected every release
  already shows that error. And where every printing step goes when the printer stops
  answering (`wPrinterStatus` `$ff`), Rev 1 calls `PrinterSetErrorCode` first; the original
  shows the notice with the error code as it was.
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
  * **Mystery Room.** Item 4 design 1 is a different picture (a disk-system mascot), item 2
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
  * **Sound.** Three new noise effects: `$3d`, played by the camera-look sound `$77` (looking
    up or down); `$49`, when records, saves, rankings, messages or calendar dates are erased
    and by the message writer's CLR key; and `$4a`, which nothing requests.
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
  * **8-4**, third part (area `$37`, the last before the water): in the second quest's enemy
    list the flying Cheep-Cheep spawners are at columns 28 and 41, as in the first quest's,
    instead of 31 and 61.
  * **The test level** (area `$20`, which no normal path reaches) gains a Piranha Plant in both
    quests' enemy lists.
  * **You vs Boo courses** `$3b` and `$3f` have some blocks moved or added.
  * **For Super Players:** 4-1 moves one Goomba, 5-1 raises one Koopa group by a tile, and the
    underwater sub-area `$4c` uses a new metatile, `$9e`, in place of `$2f` (the metatile table
    has one more entry, which moves `ChallengeOverlayPointers` 8 bytes later).
  * **Time limits** are unchanged.
  * **Checked in the running game:** `tools/levelcheck.py` compares the level tools with
    memory dumps from Japan's levels (every level at load, 1,106 waypoints, all eight You vs
    Boo courses), and finds the same results as for the original; see
    [levels.md](levels.md#checking-against-the-running-game).
* **Every other change in behaviour.** Each Japanese block in the code banks (`src/*.asm`,
  `IF DEF(_JP)`) was compared with the original, with moved addresses masked out. Most only
  follow something that moved. These are the ones that change what the game does:
  * **Mario's movement.**
    * Jumps go slightly higher. The take-off Y speed for |X speed| below `$1c` is `$c1`
      instead of `$c0` (`Data_03_5541`), but the new state-0 gravity below is added on the
      take-off frame, so the speed after it is `$c8.28` against `$c8.aa` (`$c3.28` against
      `$c4.aa` for a running jump). Measured in 1-1, small Mario holding A: 68 pixels against
      67 from a standstill, 80 against 76 at full run; a 4-frame tap is 23 in both.
    * Falling without having jumped (state 0) uses gravity `$07.28` instead of `$08.aa` per
      frame.
    * In the air, holding forward keeps accelerating Mario up to the running top speed `$28`,
      even without B (`AcceleratePlayerX`, with a new airborne flag at `$c3fd`). The original
      keeps whatever speed he left the ground with.
    * Swimming strokes clear the Y fractions. The stroke pictures last 3 frames each instead
      of 3, 3, 2, 2, 2, 2, the glide picture 5 instead of 3, and pictures `$10` and `$09` swap
      places (`Data_03_6311`). Several skid and landing frames are fixed.
    * Springs: a new flag at `$c3fe` is set while a spring is pressed under Mario; it blocks
      an ordinary jump and shows the standing frame, and the spring clears it at the end of
      its cycle.
    * A dying player's Y speed isn't reset by a head bump. Warp entry modes 0 (appear in
      place) and 1 (rise from a pipe) set the player facing right. In state `$14` (thrown by a
      spring block, `SpringBlockLaunchPlayer`) the player can turn in the air. The flagpole
      slide always ends on frame 7 (outside the VS Game, whose slide code is unchanged).
      Grabbing a vine within `$18` pixels of the screen's left edge moves the player to the
      vine's right as before, but no longer only when he is moving left.
  * **Objects and enemies.**
    * Bowser starts walking right and his walking range moves `$30` to match his new place.
      In VS, courses `$3d` and `$41` start him 32 pixels further left, and with the `$30` added
      by `InitBowser` his range there moves 16 pixels right. His flame spawns 8 pixels further
      right, with hitbox `$0b` narrowed (X offset `$0c` to `$06`, half-width 6 to 5), and its
      `ObjectProperties3` entry is `$03` instead of `$02`, so the player's fireballs pass
      through it. Defeating him with fireballs no longer unlocks Album pictures (see Challenge).
    * Bumped multi-coin and ten-coin bricks (type `$1d`) knock items above them like other
      bumped blocks; enemies were knocked in both releases. The bumped-block hitbox is
      narrower (half-width 3 instead of 7), which also applies to brick debris.
    * Brick debris starts faster with a new gravity; player fireballs above the top of the
      level skip their floor check, so they don't bounce there; a defeated object that is
      removed is no longer drawn for one more frame (the original draws the type-0 entry of
      `DefeatedObjectSpritePointers` on that frame).
    * The Goomba's code moved from bank `$02` to `$06` (it is no longer in bank `$02`): its
      squashed sprite is 1 pixel lower, the squashed state checks the floor before its timer,
      and after a stomp or Starman kill it still runs that frame's floor check and walk-frame
      timer.
    * Flying Cheep Cheep spawners: once two are passed, all are removed, so the fish stop for
      good (in the original they start again if the player goes back). Bullet Bill blasters
      are removed once X + 16 is at or behind the camera's furthest point, instead of X + 8
      behind that point less `$80`. `StopCarriedSpawners` and `PlaceCarriedSpawner` also
      change for areas `$37` (original) and `$1f` (For Super Players).
    * For Super Players 8-4's maze (area `$53`): going the wrong way deletes its lift instead
      of moving it back.
    * Piranha Plant score popups for fireball and Starman kills are 2 blocks lower (half a
      block higher for the upside-down kind). In Challenge mode, kicking a shell by landing on
      it in mid-air scores 400 instead of 500 (when `wPointsChain` is 0 and `wObjectVarD` is
      still `$83`).
    * Metatile `$9e` is solid (for the For Super Players room `$4c`), and 6-3 is exempt from
      the castle camera limit (it now has the castle area type, which also gives its bumped
      blocks the castle sprite and used-block metatile `$8c`).
  * **Saving.**
    * Continuing a file restores Mario's size and fire power, score and coins; the original
      saves them but resets them to 0 when loading.
    * Each file record has 4 more bytes (checksum over `$1d` bytes instead of `$19`). One holds
      the flag that hides metatile `$3f` (the hidden 1-up block) once it is bumped. Japan no
      longer clears that flag on the world map or in the state-9 level load, only at the end
      of a level (and in the level select when level or quest differ), so it survives a death
      and is kept with the file.
    * Beating the game saves the file small, without fire, with 0 coins, score 0 and 5 lives
      (10 with the fortune bonus). Save on the continue screen always writes 5 lives.
    * Starting from the level select keeps the saved progress only if both level and quest
      match; otherwise score, coins and lives are reset too.
    * The 100,000 and 300,000-point unlocks of You vs Boo and For Super Players are also
      checked when an Original 1985 level of worlds 1-7 is cleared (castle or flagpole) and on
      Save or Quit from the pause menu, not only at game over and the end of the game.
  * **Game over, continue and rankings.**
    * GAME OVER works out the ranking place first and lasts about 8.3 seconds instead of 4.0
      (a fixed 129 frames, then a skippable 369 instead of 113), and always goes to the
      continue screen, which shows a ranking banner.
    * The continue screen is one menu of three: continue, save and end (quit without
      saving). A score reaches the ranking only through Save: name entry follows when the
      score ranks, then the game returns to the continue menu.
    * After beating the game the ranking soft-resets as in the original, now directly from
      `GameState_LoadRankingFindPlace` and `RankingScreen`.
    * The ranking table and records page play music `$77`; the infrared ranking merge skips a
      received entry identical to one already there; six preset names differ.
  * **Menus.**
    * File select: Up on a file with a finished quest does what A does there, opening the
      level select (dead code in the original); Down starts at once, skipping it; Select moves
      the cursor too.
    * Copy and erase act on the file under the cursor when Start was pressed; copying an empty
      file erases the destination.
    * The main menu shows a two-sprite NEW label, its palette alternating every 8 frames,
      when an Album picture was unlocked but not yet viewed (flag `$c1b5`).
    * The Challenge pause menu has a third choice, retry; the VS pause retry waits 16 frames.
      B on the Challenge world map plays the back sound. The demo inputs differ.
  * **Challenge.** Eight Album pictures that the original unlocks by defeating Bowser with
    fireballs are unlocked instead by the red coins collected over all Challenge levels
    (`$c199`), one picture per 4 coins up to 32. The meter on the Challenge menu is 19 tiles
    long instead of 17 (full at 1,296,000 points), with its colour changes at `$24` and `$51`.
  * **VS and You vs Boo.**
    * The losing player in VS, frozen at the end (state `$15`), walks in place while the
      winner's bridge is being removed, past screen `$0d` or `$0e` on the two castle courses,
      and falls with the bridge (a new state `$17`) when it collapses.
    * You vs Boo keeps a new 16-byte record (`$c3e8`, saved at `$a422`), one word per course:
      the time left when the Boo was beaten, shown on the course select. The default Boo
      times are longer (by 512 frames on six courses, 576 on course 5 and 368 on course 8), so
      the default Boo is slower.
    * The race clock and the Boo stop when the level timer stops. Select past fire on the
      course select also switches between Mario and Luigi.
  * **Toy Box.**
    * Message entry reaches all four keyboards (the original's kana keyboards could never be
      shown), with new keys including a music row. Start plays the typed message as a melody
      once that feature is unlocked; opening message entry stops the music.
    * The melody player uses a new rest character and a repeat character that starts the tune
      again.
    * Calendar: a new memo view (sub-states `$15` and `$16`, with OK or Print), B on the stamp
      page cancels the change, and B on a newly made date resets its memo and deletes it as
      deleting a date always did; leaving a memo edit with B discards it (END saves);
      deleting a date plays sound `$49`; the first two preset dates are swapped.
    * Fortune: Up from row 2 goes to row 0. The Toy Box keeps its cursor row when re-entered.
      The Toy Box roulette moves from sub-states `$15`-`$19` to `$17`-`$1b`.
  * **Printing.** After printing from Album page 5, Japan goes back to where it was instead
    of to the main menu. A printer error stays on screen 20 frames after a button press.
  * **Fixes.** A test in the popup-window code during the screen refresh (`00:0d93`) uses `or`
    where the original uses `and`; every pointer it tests has two non-zero bytes, so both
    work. None of the four glitches on the wiki's Glitches page is fixed. The Peach-scene
    float sprite clears `hTemp15` first, which the original could leave set.
* **RAM layout.** Japan keeps its variables in a different place in 10 stretches of RAM (the
  `RAM` lines of `tools/versions/jp.asm`): for example the save data from `$a422` on sits 16
  bytes later, the work RAM from `$c1b5` to `$c35c` 1 byte later and from `$c3eb` to `$cb03` 20
  bytes later.
  * **Where the vote goes wrong.** `tools/mkpatch.py` finds these stretches from the RAM
    operands of code both releases share. Code that clears or walks a block that moved is the
    same bytes in both, but names the variable next door in Japan, so it votes for no move:
    for example `ResetPlayerState` clearing the multi-coin block, and the world-map marker,
    which Japan moves Y first and then X. `RAM` lines in `tools/versions/jp.extra.txt` fix
    those stretches by hand, and mkpatch patches each shared line whose operand then names a
    different variable in each release (42 of them).
  * **Variables only Japan has** are named by `NAME` lines in `jp.extra.txt` and defined only
    for the Japanese builds: `wChallengeRedCoinTotal` (`$c199`), `wAlbumPictureUnseen`
    (`$c1b5`), `wRankingReturnMode` (`$c35d`), `wBooCourseTimeLeft` (`$c3e8`, saved as
    `sBooCourseTimeLeft` at `$a422`), `wPlayerAirborneCached` (`$c3fd`), `wPlayerOnSpring`
    (`$c3fe`) and `sSaveFileHideMetatile3F` (`$a10f`). The last few addresses Japan uses in only one or two
    places are named too: the calendar memo's saved stamp and new-entry flag (`$da97`,
    `$da98`), the erase-rankings dialog's tile rows (`$d970`), OAM entry 11 for the memo
    cursor, the second VS record's three fraction fields, and offsets into the infrared,
    VRAM-update and palette buffers. No RAM operand in Japan's code is a bare number.
* **Text.** Most of the words in levels stay in English. The Japanese text is
  in the Album captions, the calendar memos, the Toy Box fortunes (with a
  kana font of their own) and the infrared trade prompt. `tools/text.py`
  reads them from either Japanese ROM: see [text.md](text.md).
* **Rev 1's changes are already there.** Japan has the Challenge recount and the Album
  pictures it unlocks, the printer error check and the build stamp `$2717` of USA, Europe
  (Rev 1), written slightly differently. So the Japanese release is at least as late as Rev 1.
* **Sound.** The sound engine changed too:
  * the wave pattern several songs share (`1d:557f`) is shifted by one sample;
  * one byte of song `$63`'s (the underground music) second square part (`1d:55bc`, a rest's envelope) is `$27` instead of `$00`;
  * the wave-channel effect queue accepts ids `$3d`–`$4a` instead of `$3e`–`$48`, with about
    450 bytes of new sound-effect code and data behind it;
  * `InitSound` stops the music and effects instead of starting over when the sound hardware
    is already on;
  * square-1 effect `$77` (looking up or down) no longer plays its rising slide: its start routine
    just queues noise effect `$3d` and returns, leaving the slide code unused.
* **Running out of time.** `KillPlayerTimeUp` throws the player up harder and holds the death
  pose longer: Y speed `$c8` and death timer `$30`, against `$e0` and `$18`, and zeroes the
  sub-pixel fractions.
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
