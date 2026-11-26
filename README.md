# Super Mario Bros. Deluxe disassembly

A disassembly of **Super Mario Bros. Deluxe (USA, Europe)** for the Game Boy Color
that rebuilds into a byte-identical ROM:

    smbdx.gbc  sha1: f84f26f22751b58ed57bd332274e18131660729a

The ROM is a 1 MiB, CGB-only MBC5 + RAM + battery cartridge with 64 ROM banks.
No ROM is included in this repository.

## Building

Requires [RGBDS](https://rgbds.gbdev.io) **0.9.x** and `make`.

```bash
make
```

This assembles `main.asm`, links `smbdx.gbc`, fixes the header with `rgbfix`, and
checks the SHA1 against the original.

## Layout

| Path | Contents |
| --- | --- |
| `main.asm` | Includes everything in bank order |
| `src/home.asm` | ROM0: vectors, header, main loop, interrupts, RST helpers |
| `src/bank_XX.asm` | ROMX banks `$01`–`$3f` |
| `src/ram.asm` | WRAM/SRAM/HRAM addresses referenced by the code |
| `include/hardware.inc` | Hardware register names (`rLCDC`, `rROMB`, …) |
| `include/macros.inc` | `dwb` (a 3-byte far pointer: `dw addr` + `db BANK(addr)`) |
| `tools/` | The disassembler and the code-coverage tracer that produced `src/` |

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

This is an **automatic first pass**:

* About 112 KB of code has been identified and disassembled, with about 6,400 labels.
  Everything else is emitted as `db`/`ds` data. Because every byte is reproduced
  exactly, any part that is classified wrongly still rebuilds correctly.
* Label names are mechanical: `Call_BB_AAAA` (call target), `Jump_BB_AAAA` (jump target),
  `Func_BB_AAAA` (code found by tracing or speculation, with no direct reference),
  `Data_BB_AAAA` (pointer operand), `JumpTable_BB_AAAA`, and `wXXXX`/`hXXXX`/`sXXXX` for RAM.
  A handful of core routines and variables have real names (see `tools/symbols.txt`).
* Graphics and level data are not split out into files yet.

Good next steps are naming routines and RAM, splitting graphics into `.png` + `rgbgfx`,
documenting the level format (banks `$0c`–`$10`, `$32`, …), and turning raw
pointers inside data into labels.

## How `src/` was generated

`tools/disasm.py` is a recursive-traversal disassembler that knows this game's
RST helpers and tracks the mapped ROMX bank through `ld a, N` / `call Bankswitch`.
Three sources feed it:

1. **Static tracing** from the entry point, RST and interrupt vectors, including jump tables.
2. **Emulator trace** (`tools/trace/smbdx.cdl.gz`): every ROM address the CPU fetched an
   opcode from while the game was played by a coverage-guided random player. The player is
   `tools/tracer/`, built on a patched libmgba. The trace also stops static tracing from
   misreading real code as table data.
3. **Speculation** for unreached functions inside code banks. A candidate must decode cleanly,
   call or jump to known code, and look like code under an opcode-frequency model learned from
   already-known code. The model is also used to trim leading data bytes.

To regenerate (this overwrites `src/`, so do it only before hand-editing):

```bash
cp /path/to/rom.gbc baserom.gbc
make disasm && make
```

To extend the emulator trace (for example after reaching new game modes), build the tracer
against an mGBA source tree and merge its output:

```bash
tools/tracer/build.sh /path/to/mgba
tools/tracer/tracer baserom.gbc new.cdl 2000 900
```

`tracer` adds to an existing `.cdl` file if one is given. `tools/disasm.py` accepts any number of
trace files after the output directory. Set `TRACER_SHOTS=dir` to save a screenshot each time new
code is found.
