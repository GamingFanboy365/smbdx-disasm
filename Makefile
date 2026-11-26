# Super Mario Bros. Deluxe (USA, Europe) disassembly
ROM     := smbdx.gbc
SHA1    := f84f26f22751b58ed57bd332274e18131660729a

RGBASM  ?= rgbasm
RGBLINK ?= rgblink
RGBFIX  ?= rgbfix

SOURCES := main.asm $(wildcard include/*.inc src/*.asm)

.PHONY: all compare clean

all: $(ROM) compare

main.o: $(SOURCES)
	$(RGBASM) -o $@ main.asm

$(ROM): main.o
	$(RGBLINK) -n $(ROM:.gbc=.sym) -m $(ROM:.gbc=.map) -o $@ $<
	$(RGBFIX) -v -C -k 01 -l 0x33 -m 0x1b -r 0x02 -t "MARIO DELUXAHYE" $@

compare: $(ROM)
	@echo "$(SHA1)  $(ROM)" | sha1sum -c -

clean:
	rm -f main.o $(ROM) $(ROM:.gbc=.sym) $(ROM:.gbc=.map)

# Regenerate src/ from a clean ROM. This OVERWRITES src/*.asm, so only use it
# before hand-editing starts (or to compare against tool improvements).
.PHONY: disasm
disasm:
	python3 tools/disasm.py baserom.gbc . tools/trace/smbdx.cdl.gz
