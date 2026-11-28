# Super Mario Bros. Deluxe (USA, Europe) disassembly
#
# Bring your own ROM: put it at baserom.gbc.  `make` checks it, generates
# src/ from it with tools/disasm.py, reassembles it and verifies the result.
ROM     := smbdx.gbc
BASEROM := baserom.gbc
SHA1    := f84f26f22751b58ed57bd332274e18131660729a

RGBASM  ?= rgbasm
RGBLINK ?= rgblink
RGBFIX  ?= rgbfix
PYTHON  ?= python3

DISASM_INPUTS := tools/disasm.py tools/sm83.py tools/hwregs.py tools/symbols.txt \
                 tools/trace/smbdx.cdl.gz

.PHONY: all compare clean distclean disasm

all: $(ROM) compare

# src/ is generated from your ROM and never committed (it is the game's own
# code and data).  Improve the disassembly through tools/ (e.g. names in
# tools/symbols.txt) and regenerate.
src/home.asm: $(BASEROM) $(DISASM_INPUTS)
	@echo "$(SHA1)  $(BASEROM)" | sha1sum -c --quiet - || \
		{ echo "$(BASEROM) is not Super Mario Bros. Deluxe (USA, Europe)"; exit 1; }
	$(PYTHON) tools/disasm.py $(BASEROM) . tools/trace/smbdx.cdl.gz

$(BASEROM):
	@echo "Missing $(BASEROM): copy your Super Mario Bros. Deluxe (USA, Europe) ROM there."
	@exit 1

disasm:
	rm -f src/home.asm
	$(MAKE) src/home.asm

main.o: main.asm src/home.asm $(wildcard include/*.inc)
	$(RGBASM) -o $@ main.asm

$(ROM): main.o
	$(RGBLINK) -n $(ROM:.gbc=.sym) -m $(ROM:.gbc=.map) -o $@ $<
	$(RGBFIX) -v -C -k 01 -l 0x33 -m 0x1b -r 0x02 -t "MARIO DELUXAHYE" $@

compare: $(ROM)
	@echo "$(SHA1)  $(ROM)" | sha1sum -c -

clean:
	rm -f main.o $(ROM) $(ROM:.gbc=.sym) $(ROM:.gbc=.map)

distclean: clean
	rm -rf src
