# Level format

Everything here was worked out from the disassembly and checked in an emulator:
`tools/levels.py` rebuilds every area's metatile map and enemy map from the ROM
and compares it with what the game itself writes to WRAM. All 151 normal areas,
every Challenge-mode overlay, all 16 VS courses and every enemy list match.

```
python3 tools/levels.py baserom.gbc list              # every area, both games
python3 tools/levels.py baserom.gbc dump smb 1-1      # header, warps, objects, enemies
python3 tools/levels.py baserom.gbc dump lost 9-1     # Lost Levels ("For Super Players")
python3 tools/levels.py baserom.gbc map smb 4-2       # metatile map as hex
python3 tools/levels.py baserom.gbc map smb 1-1 --challenge
```

An index can be given as `W-L` (`1-1`, `A-3`) or as a hex area number (`2f`).

## Areas

The game works in *areas*: each level is one main area plus any number of
bonus rooms, Warp Zone rooms and sections it links to through warp records.

| | Area pointers | Count | Selected when |
| --- | --- | --- | --- |
| *Super Mario Bros.* | `AreaPointers` (`$10:6d02`) | `$4a` | `wLostLevels` = 0 |
| *For Super Players* | `LostAreaPointers` (`$0d:7bb7`) | `$64` | `wLostLevels` ≠ 0 |

Each entry is a 3-byte far pointer (`dw address`, `db bank`), indexed by
`wArea`. For a level, the index is `(world − 1) × 4 + (level − 1)`.

*Super Mario Bros.*:

| Areas | Contents |
| --- | --- |
| `$00`–`$1f` | Levels 1-1 to 8-4. Five reuse an earlier level's data: 5-3 = 1-3, 5-4 = 2-4, 6-4 = 1-4, 7-2 = 2-2, 7-3 = 2-3 |
| `$20` | A test level that no normal path reaches (after 8-4) |
| `$21`–`$33` | Bonus rooms, cloud bonus stages and the 4-2 Warp Zone |
| `$34` | The pipe-intro scene shown before underground and underwater levels |
| `$35`–`$39` | The generic exit room and the four parts of 8-4 |
| `$3a`–`$41` | You vs Boo / VS Game courses |
| `$42`–`$49` | Placeholders that point at course `$41`'s data |

*For Super Players*: `$00`–`$1f` are worlds 1–8, `$20`–`$33` are worlds
9 and A–D (present but unfinished and unreachable), `$34`–`$61` are sub-areas,
`$62` is the pipe-intro scene and `$63` the exit room.

`CheckPipeIntro` (`$04:514d`) decides which levels start with the pipe intro.

### Header

| Byte | Meaning |
| --- | --- |
| 0 | Last screen. The area is (byte + 1) screens wide; there are `byte` object lists |
| 1 | Fill metatile, drawn on the bottom row (row 15) of every screen |
| 2 | `start row << 4 \| area type` (stored in `hAreaFlags`) |
| (3) | VS courses only: one extra byte, stored to `wC3A2` |

Area types: 0 overground, 1 underground, 2 underwater, 3 treetops, 4 castle,
5 bridge. The VS byte is read only while `wGameMode` is 2 (VS Game) or 7
(You vs Boo); `levels.py` assumes it for *Super Mario Bros.* areas `$3a` and up.

### Warp records

After the header come up to four 4-byte warp records, ended by `$ff`. They
are copied to `wWarpRecords` and used by `TakeWarp` (`$03:769f`) when the
player enters a pipe, climbs a vine or reaches the end of a room.

| Byte | Meaning |
| --- | --- |
| 0 | Destination area |
| 1 | Destination screen |
| 2 | `y << 4 \| x` where the player appears |
| 3 | `source screen << 4 \| mode`: the screen the record belongs to; mode 0 drop in, 1 rise out of a pipe, 2 walk out of a sideways pipe |

### Objects

Then one object list per screen. Each object is three bytes, and `$ff` ends a
screen:

```
[command] [y << 4 | x] [parameter]
```

| Command | Object |
| --- | --- |
| `$00`–`$3f` | Horizontal run of `command & $3f` copies of metatile `parameter` |
| `$40`–`$7f` | Vertical run of `command & $3f` copies of metatile `parameter` |
| `$80 + n` | Special object `n`, drawn from a template in the home bank (`$3e9f`–`$3ede`) |

| n | Special object | Parameter |
| --- | --- | --- |
| 0 | Pipe | Height |
| 1 | Cloud | Width |
| 2 | Bush | Width |
| 3 | Hill | Trims the shape; a hill on row `$d` or lower is the short form |
| 4 | Sideways pipe | Length |
| 5 | Pipe joint | Height |
| 6 | Treetop | Width |
| 7 | Enterable pipe | Height |
| 8 | Tall tree | – |
| 9 | Short tree | – |
| 10 | Bill Blaster | – |
| 11 | Pulley rope | Width |
| 12 | Mushroom platform | Width |
| 13 | Mushroom stem | – |
| 14 | Castle pillar (Challenge overlay only) | – |
| 15 | Castle door (Challenge overlay only) | – |

Objects that run past the bottom or right edge wrap onto the next screen
(`WrapToNextScreen`), exactly as the game draws them.

### The map in memory

`LoadArea` clears WRAM banks 6 and 7 to metatile `$03` (empty sky) and draws the
objects there: 256 bytes per screen at `$d000`, `row × 16 + column`, screens 0–15
in bank 6 and the rest in bank 7. After drawing, it writes a marker in row 0 of
every screen: metatile `$70` at column 4, or `$71 $71 $71 $93` at columns 4–7 in
Challenge mode (column 2 onwards in VS). `DrawMapToBG` (`$3593`) turns the map
into background tiles through the metatile table.

### Metatiles

`Metatiles` (`$12:4000`) holds `$9e` entries of 8 bytes: attribute and tile
for the top-left, top-right, bottom-left and bottom-right 8×8 tiles.

## Challenge-mode overlay

In Challenge mode (`wChallengeMode` ≠ 0) a second object list is drawn on top of
the area: `ChallengeOverlayPointers` (`$12:4b21`, `$3a` entries, same index as the
area). It uses the same object commands, but its draw loops count down before
testing, so a count of 0 draws 256. It adds the red coins, the blocks hiding red coins and
the Yoshi Egg, and the Challenge castle ending (special objects 14 and 15). Some overlays share their final bytes.

## Enemy lists

| Game | Pointers | Count |
| --- | --- | --- |
| *Super Mario Bros.*, first quest | `EnemyPointers` (`$05:5217`) | `$42` |
| *Super Mario Bros.*, second quest | `EnemyPointersSecondQuest` (`$05:6687`) | `$3a` |
| *For Super Players* | `LostEnemyPointers` (`$12:6b14`) | `$64` |

Each list is a run of 6-byte entries ended by `$ff`: three big-endian words for
the row, the column across the whole area (screen × 16 + column) and the object
type. The high bytes of row and type are always 0. `LoadEnemies` (`$2a18`) copies
them into a map in WRAM banks 2 and 3 laid out like the metatile map, and
`SpawnEnemyColumn` spawns each column as it scrolls into view. In the second
quest, type `$04` (Goomba) is replaced by `$31` (Buzzy Beetle) as it loads.

Known types (the rest are still unidentified; `dump` prints them as hex):

| Type | Object | Type | Object |
| --- | --- | --- | --- |
| `$02` | Red Koopa Troopa | `$24` | Bullet Bill |
| `$03` | Green Koopa Troopa | `$26`, `$27` | Red Paratroopa (flies up and down) |
| `$04` | Goomba | `$29` | Green Paratroopa (hops) |
| `$09` | Goal flag | `$2b` | Green Paratroopa (flies across) |
| `$0f`, `$10` | Fire Bar | `$2c` | Blooper |
| `$11` | Long Fire Bar | `$2d` | Spring |
| `$13`, `$14` | Fast Fire Bar | `$2e` | Lakitu |
| `$17` | Hammer Bro | `$31` | Buzzy Beetle |
| `$19` | Piranha Plant | `$32` | Bowser's flame (spawner) |
| `$1a` | Bowser | `$34` | Warp Zone text |
| `$1c` | Toad / Peach | `$36` | Bullet Bill spawner |
| `$1f` | Podoboo | `$38` | Cheep-Cheep spawner |
| `$22` | Flying Cheep-Cheep spawner | `$42` | VS race countdown |
| `$49`, `$4b` | Group of Koopa Troopas | `$4a`, `$4c` | Group of Goombas |

## Quirks

- *For Super Players* area `$05` runs 4 bytes into area `$06`'s data.
- Five *Super Mario Bros.* levels reuse another level's area data (see above); `list`
  shows the shared addresses.
- *Super Mario Bros.* areas `$42`–`$49` all point at the last You vs Boo course.
