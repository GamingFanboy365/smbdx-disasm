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
.DEFAULT_GOAL := all

SOURCES := main.asm $(wildcard src/*.asm include/*.inc)
GFX_PNG := $(GFX:.2bpp=.png)

.PHONY: all compare extract clean tidy disasm graphics graphics-jp wiki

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

# ---- other releases (see docs/versions.md) -------------------------------
# The same sources build the other releases: tools/versions/KEY.asm holds
# what differs, assembled with -D _KEY.  Each needs its own ROM as
# baserom-KEY.gbc only to check the result (graphics and data still come
# from baserom.gbc).  `make us1` builds smbdx_us1.gbc and compares it.
SHA1_us1 := 07295cd60ae44183ebecb013930727e0404169d5
VERSION_us1 := 1
SHA1_us2 := 254f2254e9d54e2501e3e4ebe09491e03573a6a4
VERSION_us2 := 2
SHA1_jp := 94466f48d8b4f811608ce8641de5f82315cd60b5
VERSION_jp := 0
TITLE_jp := MARIO DELUXAHYJ
SHA1_jp1 := e61d564e1ff19eb4b7c62a6cd96214f2bca4b01d
VERSION_jp1 := 1
TITLE_jp1 := MARIO DELUXAHYJ
VERSIONS := us1 us2 jp jp1

# A version's own data (text, graphics, tables that differ), listed in
# layout-KEY.txt, is extracted from baserom-KEY.gbc into data/KEY/.
.extracted-%: baserom-%.gbc layout-%.txt tools/extract.py
	@echo "$(SHA1_$*)  baserom-$*.gbc" | sha1sum -c --quiet - || \
		{ echo "baserom-$*.gbc is not the expected ROM (see docs/versions.md)"; exit 1; }
	$(PYTHON) tools/extract.py baserom-$*.gbc layout-$*.txt
	@touch $@

.SECONDEXPANSION:
main_%.o: $(SOURCES) $(GFX) $(DATA) $$(DATA_$$*)
	$(RGBASM) -D _$(shell echo $* | tr a-z A-Z) -D VDATA=$* -o $@ main.asm

smbdx_%.gbc: main_%.o
	$(RGBLINK) -n $(@:.gbc=.sym) -m $(@:.gbc=.map) -o $@ $<
	$(RGBFIX) -v -C -k 01 -l 0x33 -m 0x1b -r 0x02 -n $(VERSION_$*) \
		-t "$(or $(TITLE_$*),MARIO DELUXAHYE)" $@

.PHONY: $(VERSIONS) versions
$(VERSIONS): %: smbdx_%.gbc
	@echo "$(SHA1_$*)  $<" | sha1sum -c -

# Build every version that has patches and whose ROM is present, then
# refresh the per-version table in README.md.
VERSION_KEYS := $(basename $(notdir $(wildcard tools/versions/*.asm)))
versions:
	@for k in $(VERSION_KEYS); do \
		if [ -f baserom-$$k.gbc ]; then $(MAKE) --no-print-directory $$k || exit 1; \
		else echo "baserom-$$k.gbc not present, skipping $$k"; fi; \
	done
	$(PYTHON) tools/versions.py progress --readme README.md

# Regenerate the per-level wiki pages (wiki/pages/World_*.wiki) from the ROM.
# With baserom-jp.gbc present, each level page also lists the Japanese releases' changes.
wiki: $(BASEROM)
	$(PYTHON) tools/wiki_levels.py $(BASEROM) $(if $(wildcard baserom-jp.gbc),--jp baserom-jp.gbc)

# Draft tools/versions/KEY.asm again from baserom.gbc and baserom-KEY.gbc
# with tools/mkpatch.py (Japan's patches are made this way; see
# docs/versions.md).  Then run `make disasm` and `make KEY`.
draft-%: $(BASEROM) baserom-%.gbc
	rm -rf .draft && mkdir .draft
	DISASM_DUMP=.draft/state.pkl $(PYTHON) tools/disasm.py $(BASEROM) .draft \
		tools/trace/smbdx.cdl.gz --gfx tools/trace/gfx.map.gz > /dev/null
	$(PYTHON) tools/mkpatch.py $(if $(wildcard tools/trace/$*.cdl.gz),--trace tools/trace/$*.cdl.gz) \
		$(if $(wildcard tools/versions/$*.code.txt),--code tools/versions/$*.code.txt) \
		$(if $(wildcard tools/versions/$*.labels.txt),--labels tools/versions/$*.labels.txt) \
		$(BASEROM) baserom-$*.gbc $* .draft/state.pkl \
		$(wildcard tools/versions/$*.extra.txt) > .draft/$*.asm
	mv .draft/$*.asm tools/versions/$*.asm
	rm -rf .draft

# ---- colour graphics export (view only; never committed) -----------------
# Tile sheets in the palettes the game was seen using, every sprite frame
# assembled from its pieces, every level area drawn whole, and the title,
# menu and other screens, and the full-screen pictures, built from your ROM and the traces in tools/trace/.  Output: graphics/ and graphics.zip.  Re-run it after the
# traces or decoders improve: the output only gets more complete.
graphics: $(BASEROM)
	@echo "$(SHA1)  $(BASEROM)" | sha1sum -c --quiet -
	rm -rf graphics graphics.zip
	$(PYTHON) tools/pictures.py $(BASEROM) graphics/pictures --pals graphics/.pictures.pal
	$(PYTHON) tools/gfx.py $(BASEROM) graphics/sheets tools/trace/gfx.map.gz \
		--code tools/trace/smbdx.cdl.gz --pals tools/trace/tiles.pal.gz graphics/.pictures.pal
	rm -f graphics/.pictures.pal
	$(PYTHON) tools/sprites.py $(BASEROM) graphics/sprites tools/trace/sprites.txt.gz
	$(PYTHON) tools/levelmaps.py $(BASEROM) graphics/levels
	$(PYTHON) tools/screens.py $(BASEROM) graphics/screens tools/trace/screens.txt.gz
	cd graphics && zip -qr ../graphics.zip .

# The same for Japan (NP), from baserom-jp.gbc and the tools/trace/jp.* traces
# (needs `make jp` first, for its names).  Output: graphics-jp/ and graphics-jp.zip.
JPT = tools/trace/jp
graphics-jp: baserom-jp.gbc smbdx_jp.sym
	@echo "$(SHA1_jp)  baserom-jp.gbc" | sha1sum -c --quiet -
	rm -rf graphics-jp graphics-jp.zip
	$(PYTHON) tools/pictures.py baserom-jp.gbc graphics-jp/pictures --pals graphics-jp/.pictures.pal
	$(PYTHON) tools/gfx.py baserom-jp.gbc graphics-jp/sheets $(JPT).gfx.map.gz \
		--code $(JPT).cdl.gz --pals $(JPT).tiles.pal.gz graphics-jp/.pictures.pal \
		--original-pals tools/trace/tiles.pal.gz
	rm -f graphics-jp/.pictures.pal
	$(PYTHON) tools/sprites.py baserom-jp.gbc graphics-jp/sprites $(JPT).sprites.txt.gz
	$(PYTHON) tools/levelmaps.py baserom-jp.gbc graphics-jp/levels
	$(PYTHON) tools/screens.py baserom-jp.gbc graphics-jp/screens $(JPT).screens.txt.gz
	cp tools/graphics-jp-readme.txt graphics-jp/README.txt
	cd graphics-jp && zip -qr ../graphics-jp.zip .

# ---- housekeeping --------------------------------------------------------
clean:
	rm -f main.o $(ROM) $(ROM:.gbc=.sym) $(ROM:.gbc=.map) $(GFX)
	rm -f main_*.o smbdx_*.gbc smbdx_*.sym smbdx_*.map

# also removes the extracted files (and any edits you made to them)
tidy: clean
	rm -rf gfx data .extracted .extracted-* .draft graphics graphics.zip graphics-jp graphics-jp.zip

# Regenerate src/, layout.txt and layout.mk from baserom.gbc with the current
# tools, names (tools/symbols.txt) and traces.  Overwrites src/.
disasm: $(BASEROM)
	$(PYTHON) tools/disasm.py $(BASEROM) . tools/trace/smbdx.cdl.gz --gfx tools/trace/gfx.map.gz
