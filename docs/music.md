# Music and sound effect format

Worked out from the disassembly (banks `$1d` and `$1f`) and checked three ways:

* `tools/music.py` decodes every song statically, following the data the way
  `UpdateMusic` does;
* `tools/music.py verify` runs the ROM's own sound code (a small SM83 interpreter
  inside it calls `1d:4006` then `1f:4006` once per frame, like
  `UpdateSound`) for each song and compares the bytes the code reads with the
  static decoder. For all 30 songs the two sets are identical (apart from the
  hurry tables, which that run doesn't switch on; a second run with
  `wMusicHurry` set reads exactly the predicted hurry entries);
* an mGBA probe run (`tools/tracer/probe`, title screen and menu music)
  read nothing in banks `$1d`/`$1f` outside the reported ranges.

```
python3 tools/music.py baserom.gbc list           # every song id: header, channels, tempo table, length
python3 tools/music.py baserom.gbc dump 62        # one song: header, section lists, sections, notes
python3 tools/music.py baserom.gbc ranges         # ROM ranges read as music/SFX data (start, end exclusive, label)
python3 tools/music.py baserom.gbc sfx            # every sound effect, frame by frame (also: sfx 45, sfx 3:45)
python3 tools/music.py baserom.gbc verify         # static decoder vs. the ROM's own engine code
```

Song ids are hex. Lengths are in frames (59.73 per second).

## Engine overview

All music code *and all music data* live in bank `$1d`; nothing is read
from any other bank. Sound effects are bank `$1f`. Once per frame
`UpdateSound` (`00:0f13`) switches to bank `$1d` and calls `SoundEngineFrame`
(`1d:4006`), then switches to `$1f` and calls `SFXEngineFrame` (`1f:4006`),
which also clears all requests.

* The game asks for a song by writing its id to `wMusicRequest`. Valid ids
  are `$62`–`$7f`; `$ff` stops the music; anything else is ignored.
* `StartMusic` does nothing if the same song is already playing, except for
  `$63`, `$65` and `$68`, which restart. `wMusicID` keeps the id,
  `wPrevMusicID` the previous one, `wMusicPlaying` holds id − `$40`.
* `StopMusic` normally silences everything (`1d:4da2`). Song `$6d` (album)
  is only paused: `wPausedMusic` = `$2d`, and a later request for `$6d`
  resumes it where it was instead of restarting it.
* If sound effect `$6e` is requested while song `$77` plays, the engine
  requests `$7d` again if that was the previous song, else stops the music.
* `UpdateMusic` steps channels 1–4 (square 1, square 2, wave, noise), each
  with a 16-byte block at `wDE10`/`wDE20`/`wDE30`/`wDE40`.

### Hurry mode

When the level timer reaches 100 `UpdateTimer` requests `$71`. Starting `$71`
sets `wMusicHurry` (`wDED0`) and remembers what to go back to in `wDED5`:

* if the previous song was `$62`: the offset of square 2's place in its
  section list (`wDE20` − `$30`, see `GetMusic62ResumeOffset`);
* otherwise the previous song id.

While `wMusicHurry` is set, every length byte is looked up in a faster table
chosen by `wMusicID` instead of the song's own: `$68` and `$7e` use
`1d:4d17`, `$65` uses `1d:4d80`, anything else `1d:4d08`. `$71` itself always
plays from `1d:4d08` (its header's table is never read).

Every other song start reads one byte of `MusicHurryFlags` (`1d:421a`, index
id − `$62`); if it is 0 hurry mode is switched off. The flag is 1 for `$62`,
`$63`, `$65`, `$66`, `$68`, `$72` and `$7e` (and `$71`, whose byte is never
read). `SetLevelTime`/`SetVsCourseTime` (bank `$04`) clear it at level start.

When `$71` reaches its end-of-song entry:

* a saved id ≥ `$62` is simply requested again (it restarts, hurried if flagged);
* otherwise song `$62` is rebuilt by hand (`1d:4603`): section-list pointers
  `1d:5132` + offset for square 2, + `$22` square 1, + `$44` wave, + `$64`
  noise (song `$62`'s four lists are laid out in parallel), so the song
  continues with the section *after* the one that was playing (an offset of
  `$1c`, the last section, wraps to the loop start). Transpose 0, default
  lengths, envelope `$67`, duty `$80`, wave `1d:557f` at level `$21`.

### Panning

`StartMusic` copies the first 6 bytes of `1d:4267` to `wDE55`.. (it loads a
song number into `a` but never uses it as an index). The first byte is 1,
which tells `UpdateMusicPanning` to do nothing; NR51 stays `$ff`. The other
378 bytes of that table (`01 00 ff ff 00 00` repeated) are never read.

## Song table

`MusicHeaderPointers` (`1d:40a2`) has one word per id `$41`–`$7f` (index
id − `$41`). Only `$62`–`$7f` can be started; ids `$41`–`$61` all point at
song `$62`'s header.

## Song header

11 bytes:

| Byte | Meaning |
| --- | --- |
| 0 | Transpose, signed, in note-byte units (2 per semitone; `$18` = one octave). Added to every square/wave note. Stored in `wDE00` |
| 1–2 | Pointer to the note length table (`wDE01`) |
| 3–4 | Square 1 section list |
| 5–6 | Square 2 section list |
| 7–8 | Wave section list |
| 9–10 | Noise section list |

A channel whose list pointer has a high byte of 0 (`$0000`) is not played.
Songs `$63`, `$67` and `$7a` have complete noise parts in the ROM
(`1d:559a`, `1d:5973`, `1d:735a`) that their headers leave disabled.

## Section lists

A list of words, read from the start when the song begins:

| Word | Meaning |
| --- | --- |
| `$00xx` | End of the song: the music stops (for `$71`, see hurry mode). Checked on the high byte only |
| `$ffxx` | Jump: the next word is the new list position (used to loop) |
| other | Address of a section to play next |

The first entry is always taken as a section, without the checks.
The song stops as soon as *any* channel reaches an end entry; channels
later in the same frame are not updated. Only `$71` ends this way: every
other jingle loops a silent section forever, usually `1d:5000` or `1d:500a`
(`a5 01 01 01 01 01 01 01 01 00`).

## Sections

A byte stream ending with `$00`. The engine reads one command after another
until it reaches a note, which sets the channel's timer; the next byte is
read when the timer runs out.

| Byte | Bytes | Meaning |
| --- | --- | --- |
| `$00` | 1 | End of section: go to the next section list entry |
| `$01` | 1 | Rest (square/wave). On noise it is drum `$01` (silent) |
| `$02`–`$90` (even) | 1 | Note, using the current length |
| `$97` | 1 | Pitch bend on: from the next note on, the frequency falls by `$20` every frame of every note (restarts at each note) |
| `$98` | 1 | Pitch bend off |
| `$99 xx` | 2 | Rest envelope: square 1 → `wDE80`, square 2 → `wDE81`; ignored (but skipped) on wave/noise |
| `$9a xx` | 2 | Master volume: NR50 = xx & `$77` |
| `$9b nn` | 2 | Loop start: repeat what follows nn times (nn = 0 would mean 128) |
| `$9c` | 1 | Loop end |
| `$9d a b c` | 4 | Instrument (see below) |
| `$a0`–`$af` `nn` | 2 | Length: low nibble indexes the length table, then nn is played as a note at once (it is never taken as a command) |

Any other byte is played as a note too (no song uses one). The dispatcher
(`MusicReadCommand`, `1d:4767`) checks for `$00`, `$9d`, `$9b`, `$9c`, `$97`, `$98`, `$9a`, `$99`,
then the `$ax` range, in that order.

Loops: `$9b` saves the address after its count (`ch+$0c`) and puts the
count in the low 7 bits of the channel flags (`ch+$0f`, bit 7 belongs to the
sound effects). `$9c` decrements it and jumps back while it is non-zero. There
is one loop per channel, so loops can't be nested (no song nests them), but a
loop may span `$9c` in a later section. Counts used: 2–44.

### Note lengths

A note's length in frames is `table[low nibble]` from the header's table
(index `$f` would read the next table's first byte; no song uses it). The
length stays in force for following bare notes, across sections and loops.
A length of 0 would wrap to 256 frames.

The tables are 15 bytes. The shared ones sit together in `1d:4cf9`–`1d:4d8e`;
later songs carry their own, with `$6f` filling the slots they don't use:

| Table | 0 1 2 3 4 5 6 7 8 9 a b c d e | Used by |
| --- | --- | --- |
| `1d:4d08` | 1 3 6 12 24 48 9 18 36 2 4 8 1 1 8 | `$65`, `$71`; hurry for `$62 $63 $66 $72` |
| `1d:4d17` | 2 4 8 16 32 64 12 24 48 2 5 3 1 1 96 | `$64 $66 $67 $6b $6c`; hurry for `$68 $7e` |
| `1d:4d26` | 3 5 10 20 40 80 15 30 60 2 8 13 14 1 120 | `$68 $69` |
| `1d:4d35` | 3 6 12 24 48 96 18 36 72 3 8 16 2 4 144 | `$6a` |
| `1d:4d62` | 2 4 9 18 36 72 12 27 54 2 6 12 1 1 108 | `$62 $63 $72` (`MusicDefaultNoteLengths`) |
| `1d:4d80` | 1 2 3 6 16 32 5 9 24 1 2 4 2 2 2 | hurry for `$65` |
| own tables | | `$6d`–`$70`, `$73`–`$7f` (address = header + 11) |

`1d:4cf9`, `1d:4d44`, `1d:4d53` and `1d:4d71` are unused tables of the same
shape. Index 3 is the quarter note in most songs.

The engine also derives a value from each length and the instrument
(½ or ¾ of it, minimum 2) and stores it in `wDE07`+channel; nothing reads it.

### Pitch

`MusicNoteFrequencies` (`1d:4c2f`) has one word per even note byte: the
11-bit GB frequency, NRx3 then NRx4. The index is note byte + transpose.
`$02` = C2 … `$90` = B7 on a square channel (all within a few cents);
the wave channel plays the same register values one octave lower, so the
same byte is C1–B6 there (`dump` prints the pitch actually heard). Note
bytes used: `$02`–`$90`.

### Noise

On the noise channel the note byte is a byte offset into `MusicNoiseDrums`
(`1d:4cc1`); five bytes are copied to `wDE46`:

| Byte | Use |
| --- | --- |
| 0 | NR42 |
| 1 | if non-zero, bytes 1:0 are a pointer and NR42 = the byte there (no drum does this) |
| 2 | NR41 |
| 3 | NR43 |
| 4 | NR44 (bit 7 forced on) |

The records start at offsets 1, 6, 11 … 51. Songs use four:

| Note | NR42 NR41 NR43 NR44 | |
| --- | --- | --- |
| `$01` | `08 00 00 c0` | silent (volume 0): the noise "rest" |
| `$1a` | `56 2b 05 c0` | |
| `$29` | `61 3a 05 c0` | |
| `$2e` | `81 3a 37 c0` | |

Noise note `$ff` would instead start a short built-in noise hit
(`UpdateMusicNoiseHit`, registers at `1d:408b`/`1d:4090`); no song uses it.
Transpose doesn't apply to noise.

## Instruments (`$9d a b c`)

`a b c` go to `ch+6`, `ch+7`, `ch+8` and are used on every following note.

**Squares** (channels 1, 2):

* `b` = 0: `a` is the NRx2 envelope byte for every note.
* `b` ≠ 0: `b:a` points to a **volume envelope table**. Each note starts
  with NRx2 = `table[0]`; on later frames of the note
  (`UpdateMusicVolumeEnvelopes`) `table[k]`, k = frames since the note
  started, is written to NRx2 and the note retriggered, unless the byte is 0
  or k ≥ `$30`. Tables are 48 bytes, mostly zeros: e.g. `1d:5c7e` =
  `72 00 00 00 00 00 00 22 …` (start at volume 7, drop to volume 2 after 7
  frames). 18 tables, all used by one or two songs.
* `c` is written to NRx1: bits 6–7 duty (`$80` = 50%, `$40` = 25%, `$00` =
  12.5%). The low nibble selects a **pitch effect** (also on wave):

| Low nibble | Effect (`UpdateMusicPitchEffects`) |
| --- | --- |
| 0 | none |
| 1 | vibrato from the 24th frame of a note |
| 2 | vibrato from the 8th frame |
| 3–`$f` | every frame the frequency is set to note − 1 (a slight detune; song `$6e` square 1, `$83`, against the same line on square 2) |

The vibrato adds `MusicVibratoTable` (`1d:4bd2`, 20 big-endian words: 0 0 +1
+1 +2 +2 0 0 −1 −1 −2 −2 0 +1 +2 +1 0 −1 −2 −1), one per frame, cycling.
Pitch bend (`$97`) is applied after it.

**Wave** (channel 3): `b:a` = 16-byte wave pattern, copied to `$ff30` at
once (unless a sound effect owns the channel; it is copied again when the
effect lets go, `wWaveReloadPending`). `c` is written to NR32: bits 5–6 output level
(`$20` = 100%), low nibble = pitch effect as above (`$21`, vibrato, is the
usual wave instrument), bit 7 = drop to 50% when 6 frames of a note are
left (unused). 17 wave patterns; `1d:557f` is shared by 14 songs.

**Noise**: `$9d` is accepted but the drum record overwrites it.

### Notes, rests and retriggering

* Square note: NRx1 = `c`, NRx2 = envelope, NRx3/NRx4 = frequency with the
  trigger bit, every note.
* Wave note: frequency only (no trigger) unless the channel had stopped, in
  which case NR30 is switched off/on and the channel triggered. NR32 = `c`.
* Rests on the squares: the first rest after a note retriggers the
  same pitch with NRx2 = the rest envelope (`$99`), default `$11` (volume 1,
  quickly fading out) after every song start; `$99 00` leaves the note
  ringing. Later rests write nothing. While resting the envelope table and
  pitch effects stop.
* Rests on the wave channel: NR32 = `$40` (50%) for one frame, then 0.
* Sound effects own a channel by setting bit 7 of its flags (`ch+$0f`): the
  music keeps time but writes nothing there until the effect ends.

### Channel block (`wDE10` + `$10` × (channel − 1))

| Offset | Meaning |
| --- | --- |
| 0–1 | Position in the section list (high byte 0 = channel off) |
| 2 | Frames left in the current note |
| 3 | Current note length |
| 4–5 | Data pointer |
| 6–8 | Instrument bytes `a b c` (noise: drum NR42/pointer/NR41) |
| 9–10 | Note frequency (noise: NR43, NR44) |
| `$0b` | Rest state: 0 note, 1 first rest, 2 later rests (wave: counts 2→3, then mute) |
| `$0c`–`$0d` | Loop start address |
| `$0e` | Frames since the note started (envelope index); bumped for channels 1–3 |
| `$0f` | Bit 7: owned by a sound effect; bits 0–6: loop counter |

Other music RAM: `wDE00` transpose, `wDE01` length table, `wDE80`/`wDE81`
rest envelopes, `wDE9E`/`wDED9` dead wave effects, `wDEA4` last frequency written per channel, `wDEB0` vibrato
counters (2 bytes per channel), `wDEB6` pitch bend flag and "started" byte
per channel, `wDED2` bits 0/1 = square 1/2 has played a note.

## Leftovers

* **Unreachable command handlers.** The dispatcher only knows the commands
  above, but bank `$1d` still has handlers that end the same way (step the
  pointer, read the next command): `MusicCmdSetNoteLengths` (`1d:46b0`,
  2-byte length table pointer), `1d:46c4` (set transpose),
  `MusicCmdLockSquare2SFX` (`1d:4ac1`) and `1d:4acc` (unlock), `1d:4acf`/`1d:4ada`
  (wave volume step effect `wDE9E` on/off) and `1d:4bfa` (second wave volume
  effect `wDED9` on). The step routines for those wave effects
  (`1d:4ae0`, `1d:4c05`) are still called but never active.
* `1d:4000`/`1d:4003` are a jump vector (`1d:4009`: old init: clear
  `$de00`–`$deff`, NR52/NR50/NR51; `1d:4da2`: stop) and `1d:4198`–`1d:41b6`
  (`StartMusicOldIdRanges`) is skipped code that handled old id ranges. No caller found.
* `1d:7f9e`: 30 words, one per song `$62`–`$7f`, equal to the size of each
  song's data block (`$046a` = `$558f` − `$5125` …). Nothing reads it.
* `1d:4d8f`–`1d:4d95` (7 bytes) are unexplained; `1d:4d96` is the
  silent square 1 list of song `$63` and `1d:4d9c` its section
  (`9b 20 ae 01 9c 00`).

## What `ranges` reports

Every byte listed is read by the engine at some point while that song (or
effect) plays: header pointer, hurry flag, header, section-list words
(including the jump targets), section bytes, the length table entries
actually indexed (and the hurry table entries for flagged songs), the note
frequency words actually used, drum records, wave patterns and the envelope
and vibrato bytes the notes are long enough to reach. Bytes that exist but
are never read (padding in envelope tables, `$6f` filler in length tables,
disabled noise parts, the panning table tail) are left out.

Totals: 12 122 bytes in bank `$1d` for the 30 songs, 5 468 bytes in bank
`$1f` for the sound effects (pointer tables, register blocks, note lists,
wave patterns, `SoundInitRegs`).

The song data block runs from `1d:5000` to `1d:7f9d`; most songs keep
header, lists, envelopes, wave patterns, length table and sections together,
in id order except `$6c` (`1d:578d`, inside `$66`'s area), `$71` and `$72`
(`1d:5014`/`1d:5094`, before `$62`).

## Sound effects (bank `$1f`)

Effects are code, not data: each id has a start routine and an update
routine (tables per queue, 1-based, `SoundTablePointer`). The update
routine runs every frame, counts the step timer down (`wSFX1Timer` …) and
moves to the next step (`wSFX1Step` …). The data they use comes in a few
shapes:

| Shape | Size | Read by |
| --- | --- | --- |
| Square 1 registers | NR10 NR11 NR12 NR13 NR14 + timer (6) | `SetSquare1Regs` (`SetSquare1RegsSkipZero`: 0 = leave) |
| Square 2 registers | NR21–NR24 + timer (5) | `SetSquare2Regs`, `SetSquare2RegsSkipZero` |
| Wave registers | NR30–NR34 + timer (6) | `SetWaveRegs` |
| Noise registers | NR41–NR44 + timer (5) | `SetNoiseRegs` |
| Frequency only | NRx3 NRx4 + timer (3) | `SetSquare2FreqRegs`, `1f:4471` (square 1) |
| Step tables | word per step → one of the above | `SoundTablePointer` |
| Frequency lists | word per step/frame | slides (`LoadSFXSlideFreq`), arpeggios |
| Wave patterns | 16 | `LoadWavePatternSilenced` |

Queues and ids (`hSFXnRequest` → `wSFXQueuen`):

| Queue | Channel | Ids |
| --- | --- | --- |
| 1 | square 1 | `$42`–`$78` effects; `$80` end the current effect; `$81` silence; `$82`–`$a6` a plain note from `SFXNoteFreqs` (C4 upwards, NR10 `$08`, NR11 `$80`, NR12 `$d2`) |
| 2 | square 2 | `$01`–`$04` (partners started by queue-1 effects), `$24`–`$3d` |
| 3 | noise / wave | `$3e`–`$48` |

Lower ids on each queue point at a default routine and are dropped.
Priorities (`wSFX1Priority` …) decide which new effect may cut in.
Starting an effect sets bit 7 of the music channel's flags; ending it
writes the queue's restore registers (`Square1RestoreRegs`,
`Square2RestoreRegs`, `NoiseRestoreRegs`, `1f:4833` for wave) and clears the
bit. Some effects stop all sound first (`StopMusicAndSFX`) or pause/resume
the song (`$4d`/`$4e`, `$5b`/`$5c`).

`tools/music.py sfx` runs each of the 135 accepted ids alone from a silent engine
through the ROM's own code and prints the register writes per frame (with
the note heard) and the data bytes read. Effects that depend on other state
(`$2a` and noise `$47` step through a list one call at a time, `$6d` is
skipped while song `$62` plays, `$77` checks square-2 effect `$25`) show
their first call from a clean state.

## Song ids

Named from the code that requests them; "song $xx" where the use isn't clear.

| Id | Header | Name | Requested by |
| --- | --- | --- | --- |
| `$62` | `1d:5125` | Overworld | `PlayAreaMusic` via `AreaTypeMusic` (`04:4939`): area types 0 (overground), 3 (treetops), 5 (bridge); `UpdateStarPower` restores it (`wAreaMusic`) |
| `$63` | `1d:558f` | Underground | `AreaTypeMusic` type 1 |
| `$64` | `1d:563c` | Flagpole / course clear | flagpole sequence (`ClearObjectsForFlagpole`, `07:4e79`; request at `Jump_07_5083`) |
| `$65` | `1d:56e1` | Starman | star collected (bank `$02`, `02:4da4`, VS `02:4dd5`); `PlayAreaMusic` also gives it to areas `$26 $27 $2a $2d` (*SMB*) and `$39 $3c $3f $42 $50` (*For Super Players*), the coin-heaven bonus areas |
| `$66` | `1d:57c9` | Underwater | `AreaTypeMusic` type 2 |
| `$67` | `1d:594a` | Player death | `wPlayerDeathTimer` countdowns (`03:4866`, VS `03:4a3b`) |
| `$68` | `1d:59dd` | Castle | `AreaTypeMusic` type 4; `RaceCourseMusic` (`07:42cc`) courses 4 and 8 |
| `$69` | `1d:5ac6` | Game over | `LoadGameOverScreen` (`09:465d`) |
| `$6a` | `1d:5b35` | World 8 castle end (princess) | `CastleEndCountdown` (`03:540b`), the substate only world 8 reaches (`AdvanceToNextLevel`) |
| `$6b` | `1d:5bc0` | Castle clear | castle end sequence after Bowser's bridge (`03:5039`, step 3 of `JumpTable_03_4e75`) |
| `$6c` | `1d:578d` | Super Players title | `SuperPlayersTitle` (`09:5ae9`) |
| `$6d` | `1d:5d49` | Album | `AlbumScreen` (`0a:4ea4`); pauses instead of stopping |
| `$6e` | `1d:5ef4` | Congratulations screen | `CongratulationsScreen` (`04:681b`) |
| `$6f` | `1d:669f` | Ending scene | `EndingScene` (`06:59ae`) |
| `$70` | `1d:6840` | Challenge miss | `ChallengeMissScreen` (`06:590e`) |
| `$71` | `1d:5014` | Hurry up | `UpdateTimer` when the time reaches 100 |
| `$72` | `1d:5094` | Pipe intro | `StartAreaTimeAndMusic` for areas `$34`/`$62` (the pipe-intro scene) |
| `$73` | `1d:68ce` | Toy Box sub-menu | `ToyBoxScreen` substate 4, A pressed (`14:4593`) |
| `$74` | `1d:6990` | Challenge results (2) | `ChallengeResults`, A pressed (`11:6c80`) |
| `$75` | `1d:6a7f` | File select | `FileSelect` (`11:42c2`), Challenge screen (`11:5811`), `ToyBoxScreen` (`14:4118`) |
| `$76` | `1d:6bb4` | Title screen | `TitleScreen` (`09:4396`) |
| `$77` | `1d:6da1` | Name entry | `LoadNameEntryScreen` (`09:50f1`), `PrintCheckCancel` (printing, `15:5bef`) |
| `$78` | `1d:70a4` | Challenge results | `LoadChallengeResultsScreen` (`11:684e`) |
| `$79` | `1d:723c` | song $79 (VS result 0) | `LoadVsResultScreen` (`13:6520`, music per outcome in `Data_13_4000`) outcome 0; `FortunePlayResultEffect` result 4 |
| `$7a` | `1d:7328` | song $7a (VS win tally) | `LoadVsResultScreen` outcome 3 (outcome 2, draw, stops the music) |
| `$7b` | `1d:7411` | song $7b (VS result 1) | `LoadVsResultScreen` outcome 1; `FortunePlayResultEffect` result 0 |
| `$7c` | `1d:7587` | VS course select | `LoadVsCourseSelect` (`0b:575e`) |
| `$7d` | `1d:77ef` | Main menu | `MainMenu` (`11:4cb9`), `RankingTrade` (IR, bank `$06`), Toy Box calendar (`14:573c`); also returned to from `$77` by effect `$6e` |
| `$7e` | `1d:7abd` | VS race | `RaceCourseMusic` courses 1–3, 5–7 |
| `$7f` | `1d:7d7c` | Fortune teller / Mystery Room | Toy Box roulette screen (`RouletteInit`, `14:4fbd`), `MysteryRoom` (`15:635d`) |

Lengths (`list`): `$71` ends after 168 frames; jingles that loop silence:
`$64` 320, `$67` 128, `$69` 240, `$6b` 364, `$6e` 5664, `$6f` 870, `$70` 120,
`$72` 145, `$73` 120, `$74` 168, `$76` 541, `$79` 274, `$7a` 240, `$7b` 225
frames. The rest loop (e.g. `$62`: 145-frame intro, then 5184 frames).

## Unknowns

* Whether VS outcome 0/1 means "player 1 wins"/"player 2 wins" or
  "you win"/"you lose" (songs `$79`, `$7b`).
* The 7 bytes at `1d:4d8f` and the 49 bytes at `1f:4101` (before
  `SFXNoteFreqs`) are not read by any sound code.
* The effects of the dead wave commands (`wDE9E`, `wDED9`) are described
  from their step routines only; no data turns them on.
