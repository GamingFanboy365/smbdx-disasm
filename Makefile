# Super Mario Bros. Deluxe (USA, Europe) disassembly
#
# Bring your own ROM: put it at baserom.gbc.  The sources in src/ are
# committed, but the game's graphics and bulk data are not: `make` extracts
# them from baserom.gbc into gfx/ (editable PNGs) and data/ (raw binaries),
# converts them back, assembles everything and verifies the result.
ROM     := smbdx.gbc
BASEROM := baserom.gbc
SHA1    := f84f26f22751b58ed57bd332274e18131660729a

RGBASM  ?= rgbasm
RGBLINK ?= rgblink
RGBFIX  ?= rgbfix
RGBGFX  ?= rgbgfx
PYTHON  ?= python3

# GFX, DATA and per-file rgbgfx trim counts, written by tools/disasm.py
include layout.mk

SOURCES := main.asm $(wildcard src/*.asm include/*.inc)
GFX_PNG := $(GFX:.2bpp=.png)

.PHONY: all compare extract clean tidy disasm

all: $(ROM) compare

# ---- extraction from your ROM (never overwrites existing files) ----------
.extracted: $(BASEROM) layout.txt tools/extract.py
	@echo "$(SHA1)  $(BASEROM)" | sha1sum -c --quiet - || \
		{ echo "$(BASEROM) is not Super Mario Bros. Deluxe (USA, Europe)"; exit 1; }
	$(PYTHON) tools/extract.py $(BASEROM) layout.txt
	@touch $@

extract: .extracted

$(GFX_PNG) $(DATA): | .extracted

$(BASEROM):
	@echo "Missing $(BASEROM): copy your Super Mario Bros. Deluxe (USA, Europe) ROM there."
	@exit 1

# ---- graphics: PNG -> 2bpp (four grays, white = colour 0) ----------------
TRIM ?= 0
gfx/%.2bpp: gfx/%.png
	$(RGBGFX) -c '#ffffff,#aaaaaa,#555555,#000000' -x $(TRIM) -o $@ $<

# ---- assemble and link ---------------------------------------------------
main.o: $(SOURCES) $(GFX) $(DATA)
	$(RGBASM) -o $@ main.asm

$(ROM): main.o
	$(RGBLINK) -n $(ROM:.gbc=.sym) -m $(ROM:.gbc=.map) -o $@ $<
	$(RGBFIX) -v -C -k 01 -l 0x33 -m 0x1b -r 0x02 -t "MARIO DELUXAHYE" $@

compare: $(ROM)
	@echo "$(SHA1)  $(ROM)" | sha1sum -c -

# ---- housekeeping --------------------------------------------------------
clean:
	rm -f main.o $(ROM) $(ROM:.gbc=.sym) $(ROM:.gbc=.map) $(GFX)

# also removes the extracted files (and any edits you made to them)
tidy: clean
	rm -rf gfx data .extracted

# Regenerate src/, layout.txt and layout.mk from baserom.gbc with the current
# tools, names (tools/symbols.txt) and traces.  Overwrites src/.
disasm: $(BASEROM)
	$(PYTHON) tools/disasm.py $(BASEROM) . tools/trace/smbdx.cdl.gz --gfx tools/trace/gfx.map.gz
