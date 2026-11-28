# Super Mario Bros. Deluxe disassembly

Tools that disassemble **Super Mario Bros. Deluxe (USA, Europe)** for the Game Boy Color into
RGBDS sources that rebuild a byte-identical ROM:

    baserom.gbc / smbdx.gbc  sha1: f84f26f22751b58ed57bd332274e18131660729a

**Bring your own ROM.** This repository contains no game code, data or graphics. The
disassembly (`src/`) is generated on your machine from your own copy of the game and is
never committed.

## Building

Requires [RGBDS](https://rgbds.gbdev.io) **0.9.x**, Python 3 and `make`.

```bash
cp /path/to/your/rom.gbc baserom.gbc
make
```

`make` checks `baserom.gbc`'s SHA1 and generates `src/` with `tools/disasm.py`. It then
assembles `main.asm`, links and fixes `smbdx.gbc`, and verifies that it matches the original.
`make disasm` forces `src/` to be regenerated, and `make distclean` removes it.

The ROM is a 1 MiB, CGB-only MBC5 + RAM + battery cartridge with 64 ROM banks.

## Improving the disassembly

Because `src/` is generated, improvements go into the tools and the data they read, not into
`src/` by hand:

* **Names:** add `BANK:ADDR Name` lines (with `;` comments) to `tools/symbols.txt`. ROM addresses
  name routines and tables; addresses of $8000 and above name RAM variables.
* **Better analysis:** changes to `tools/disasm.py`, such as new jump-table idioms or data formats.
* **More coverage:** extra emulator traces merged into `tools/trace/` (see below).

Then run `make disasm && make` to regenerate and check that the build is still byte-identical.

## Layout

| Path | Contents |
| --- | --- |
| `main.asm` | Includes everything in bank order |
| `src/` | *Generated, not committed:* `home.asm` (ROM0), `bank_01.asm`–`bank_3f.asm`, `ram.asm` |
| `include/hardware.inc` | Hardware register names (`rLCDC`, `rROMB`, …) |
| `include/macros.inc` | `dwb` (a 3-byte far pointer: `dw addr` + `db BANK(addr)`) |
| `tools/` | The disassembler, graphics exporter, emulator tracer and save forger |
| `tools/symbols.txt` | Hand-assigned names for routines and RAM |
| `tools/trace/` | Emulator traces: executed code, graphics locations and observed tile palettes |

### Engine notes

| Routine | Meaning |
| --- | --- |
| `rst $00` → `JumpTable` | Jump to an inline `dw` table indexed by `a` |
| `rst $08` → `FarJumpTable` | Jump to an inline `dwb` (address and bank) table indexed by `a` |
| `rst $10` → `FarCall` | `a` = bank to come back to; followed by an inline `dwb` target |
| `rst $18` → `FarRet` | Return from a `FarCall`, restoring the saved bank |
| `Bankswitch` ($10de) | `a` = bank; writes `rROMB` ($2100) and `hROMBank` |
| `MainLoop` / `RunGameState` | One frame per loop; `hGameState` indexes `GameStateJumptable` |
| `UpdateSound` | Runs the sound engines in banks `$1d` and `$1f` |

Code lives mainly in banks `$00`, `$02`–`$04`, `$06`–`$0b`, `$11`, `$13`–`$15`, `$1d` and `$1f`.
Most other banks hold graphics (2bpp tiles), level data, palettes and text.

## Status

The generated disassembly is an **automatic first pass**:

* About 113 KB of code is identified and disassembled, with about 6,500 labels.
  Everything else is emitted as `db`/`ds` data. Because every byte is reproduced
  exactly, any part that is classified wrongly still rebuilds correctly.
* Label names are mechanical: `Call_BB_AAAA` (call target), `Jump_BB_AAAA` (jump target),
  `Func_BB_AAAA` (code found by tracing or speculation, with no direct reference),
  `Data_BB_AAAA` (pointer operand), `JumpTable_BB_AAAA`, and `wXXXX`/`hXXXX`/`sXXXX` for RAM.
  A handful of core routines and variables have real names (see `tools/symbols.txt`).
* Graphics stay as `db` data in `src/`. `tools/gfx.py` can export them to PNG locally (see
  below). Level data has not been split out yet.

Good next steps are naming routines and RAM, documenting the level format (banks `$0c`–`$10`, `$32`, …), and turning raw
pointers inside data into labels.

## How `src/` was generated

`tools/disasm.py` is a recursive-traversal disassembler that knows this game's
RST helpers and tracks the mapped ROMX bank through `ld a, N` / `call Bankswitch`.
Three sources feed it:

1. **Static tracing** from the entry point, RST and interrupt vectors, including jump tables.
2. **Emulator trace** (`tools/trace/smbdx.cdl.gz`): every ROM address the CPU fetched an
   opcode from while the game was played by a coverage-guided random player. The player is
   `tools/tracer/`, built on libmgba with a small hook that `build.sh` adds. The trace also stops static tracing from
   misreading real code as table data.
3. **Speculation** for unreached functions inside code banks. A candidate must decode cleanly,
   call or jump to known code, and look like code under an opcode-frequency model learned from
   already-known code. The model is also used to trim leading data bytes.

To extend the emulator trace (for example after reaching new game modes), build the tracer
against an [mGBA](https://mgba.io) source tree and merge its output:

```bash
tools/tracer/build.sh /path/to/mgba
tools/tracer/tracer baserom.gbc new.cdl 2000 900
python3 tools/trace/merge.py cdl tools/trace/smbdx.cdl.gz tools/trace/smbdx.cdl.gz new.cdl
```

To reach unlockable content, start the tracer from a forged "everything unlocked" save:

```bash
python3 tools/tracer/make_save.py unlocked.sav
TRACER_SRAM=unlocked.sav tools/tracer/tracer baserom.gbc new.cdl 2000 900
```

`make_save.py` documents the SRAM layout. There are four file records and four global records,
each protected by a 16-bit byte sum. The forged save beats every level, sets 30,000 points and
all medals per level (unlocking *Super Players* and *You vs Boo*), and leaves the rankings empty.

`tracer` adds to an existing `.cdl` file if one is given. `tools/disasm.py` accepts any number of
trace files after the output directory. Set `TRACER_SHOTS=dir` to save a screenshot each time new
code is found.

## Graphics

`tools/gfx.py` exports the 2bpp tile graphics to PNG, 16 tiles per row:

```bash
python3 tools/gfx.py baserom.gbc gfx tools/trace/gfx.map.gz \
    --code tools/trace/smbdx.cdl.gz --pals tools/trace/tiles.pal.gz
```

* **Which bytes are graphics:** `tools/trace/gfx.map.gz` records the ROM bytes that were
  seen being copied into VRAM tile memory while the game ran. The tracer follows copies
  through WRAM staging buffers and HDMA (`TRACER_GFX=...`).
* **Colours:** GBC tiles carry no palette; the game chooses one each time a tile is drawn.
  `tools/trace/tiles.pal.gz` records, frame by frame, which CGB palette every visible
  background, window and sprite tile was drawn with (`TRACER_PALS=...`). Each tile is drawn
  with its most frequent real palette, and sprite colour 0 is transparent. Tiles never seen
  on screen stay grayscale; no palette is guessed. Sheets with no observed tiles are skipped
  unless you pass `--all`.
* **Grayscale export:** without `--pals`, the output is plain 2-bit grayscale (colour 0
  white), ready for `rgbgfx`. Each PNG is checked to decode back to the exact ROM bytes.
  Adding `--all` also writes `gfx/unconfirmed/`: the rest of each graphics bank, plus banks
  without code whose data looks like tiles. Some of those sheets are tilemaps or tables.

The PNGs are the game's graphics, so they are never committed (`.gitignore` excludes `*.png`).

## License

The contents of this repository are dedicated to the public domain under
[CC0 1.0 Universal](https://creativecommons.org/publicdomain/zero/1.0/); see `LICENSE`.
This covers the tools, build files, names, documentation and trace data.

It does **not** cover Super Mario Bros. Deluxe itself. The game's code, data and graphics belong
to Nintendo. They are not included here, and the files the tools generate from your ROM
(`src/`, `smbdx.gbc`, exported PNGs) contain them. Don't redistribute those files.

The tracer links against [mGBA](https://mgba.io), which is licensed separately under MPL-2.0.
mGBA isn't included; `tools/tracer/build.sh` builds it from a source tree you provide.
