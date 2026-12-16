/*
 * Scripted probe for reverse engineering, built on libmgba (see build.sh).
 *
 * Runs the game under a small command script and can record which ROM bytes
 * are read as data (not fetched as opcodes), and by which code, while it runs.
 *
 * usage: probe ROM SCRIPT
 *
 * Script commands, one per line ('#' starts a comment):
 *   sram FILE              load an SRAM image (before any frames run)
 *   loadstate FILE         restore a state saved with savestate
 *   savestate FILE
 *   hold KEYS FRAMES       hold keys (e.g. A+RIGHT, or -) for FRAMES frames
 *   tap KEYS [N] [GAP]     press KEYS for 4 frames then release for GAP
 *                          frames (default 40), N times (default 1)
 *   reads on|off           start/stop recording ROM data reads
 *   readlog FILE           write the recorded reads: "rom_offset pc_bank:pc count"
 *   writes on|off FILE     log every write to $C000-$DFFF / $FF80-$FFFE as
 *                          "frame pc_bank:pc addr value"
 *   shot FILE              screenshot as PPM
 *   dump FILE              WRAM (8 x 4 KiB), VRAM (2 x 8 KiB), HRAM, OAM, IO,
 *                          BG and OBJ palettes, concatenated (see below)
 *   watch ADDR             print the frame/pc whenever ADDR is written
 *   poke ADDR VALUE        write a byte (hex) through the CPU's memory map
 *   wpoke BANK ADDR VALUE  write a byte to WRAM bank BANK at ADDR ($D000-$DFFF)
 *   print TEXT
 *
 * dump layout: $0000 WRAM bank0..7 (32 KiB), $8000 VRAM bank0, $A000 VRAM
 * bank1, $C000 HRAM $FF80-$FFFF (128), $C080 OAM (160), $C120 IO (128),
 * $C1A0 palettes: 32 BG then 32 OBJ colours (u16 RGB555 each).
 */
#include <mgba/flags.h>
#include <mgba/core/core.h>
#include <mgba/internal/gb/gb.h>
#include <mgba/internal/sm83/sm83.h>
#include <mgba/core/log.h>
#include <stdio.h>
#include <stdarg.h>
#include <stdlib.h>
#include <string.h>

extern void (*SM83TraceHook)(struct SM83Core* cpu, uint16_t pc);

static struct mCore* gCore;
static struct GB* gGB;
static size_t gRomSize;
static unsigned gW, gH;
static mColor* gVideo;
static long gFrame;

/* reads: per ROM byte, the first reader (bank<<16 | pc) and a count */
static uint32_t* gReader;
static uint32_t* gReadCount;
static int gReads;
static uint16_t gPC;   /* PC of the current instruction */
static uint8_t gPCBank;

static FILE* gWriteLog;
static int gWatch = -1;

static uint8_t (*origLoad8)(struct SM83Core*, uint16_t);
static void (*origStore8)(struct SM83Core*, uint16_t, int8_t);

static void hook(struct SM83Core* cpu, uint16_t pc) {
	(void) cpu;
	gPC = pc;
	gPCBank = pc < 0x4000 ? 0 : gGB->memory.currentBank;
}

static uint8_t probeLoad8(struct SM83Core* cpu, uint16_t a) {
	if (gReads && a < 0x8000 && !(a >= gPC && a < gPC + 3)) {
		size_t off = a < 0x4000 ? a : (size_t) gGB->memory.currentBank * 0x4000 + (a - 0x4000);
		if (off < gRomSize) {
			if (!gReadCount[off]) gReader[off] = (uint32_t) gPCBank << 16 | gPC;
			++gReadCount[off];
		}
	}
	return origLoad8(cpu, a);
}

static void probeStore8(struct SM83Core* cpu, uint16_t a, int8_t v) {
	if (gWriteLog && ((a >= 0xC000 && a < 0xE000) || (a >= 0xFF80 && a < 0xFFFF))) {
		int wb = (a >= 0xD000 && a < 0xE000) ? (gGB->memory.wramCurrentBank ? gGB->memory.wramCurrentBank : 1) : 0;
		fprintf(gWriteLog, "%ld %02x:%04x %d:%04x %02x\n", gFrame, gPCBank, gPC, wb, a, (uint8_t) v);
	}
	if (a == gWatch)
		printf("frame %ld: %02x:%04x writes %02x to %04x\n", gFrame, gPCBank, gPC, (uint8_t) v, a);
	origStore8(cpu, a, v);
}

static void _quietLog(struct mLogger* logger, int category, enum mLogLevel level, const char* format, va_list args) {
	(void) logger; (void) category; (void) level; (void) format; (void) args;
}
static struct mLogger _quiet = { .log = _quietLog };

static uint32_t parseKeys(const char* s) {
	static const char* names[] = { "A", "B", "SELECT", "START", "RIGHT", "LEFT", "UP", "DOWN" };
	uint32_t k = 0;
	char buf[128];
	snprintf(buf, sizeof(buf), "%s", s);
	for (char* t = strtok(buf, "+"); t; t = strtok(NULL, "+"))
		for (int i = 0; i < 8; ++i)
			if (!strcmp(t, names[i])) k |= 1u << i;
	return k;
}

static void frame(uint32_t keys) {
	gCore->setKeys(gCore, keys);
	gCore->runFrame(gCore);
	/* a state load replaces the CPU's memory callbacks; put ours back */
	gGB->cpu->memory.load8 = probeLoad8;
	gGB->cpu->memory.store8 = probeStore8;
	++gFrame;
}

static void writeFile(const char* path, const void* data, size_t n) {
	FILE* f = fopen(path, "wb");
	if (!f) { perror(path); exit(1); }
	fwrite(data, 1, n, f);
	fclose(f);
}

static void dump(const char* path) {
	FILE* f = fopen(path, "wb");
	if (!f) { perror(path); exit(1); }
	fwrite(gGB->memory.wram, 1, 0x8000, f);
	fwrite(gGB->video.vram, 1, 0x4000, f);
	fwrite(gGB->memory.hram, 1, 0x7F, f);
	fputc(gGB->memory.ie, f);
	fwrite(gGB->video.oam.raw, 1, 160, f);
	fwrite(gGB->memory.io, 1, 128, f);
	fwrite(gGB->video.palette, 2, 64, f);
	fclose(f);
}

static void shot(const char* path) {
	FILE* ppm = fopen(path, "wb");
	if (!ppm) { perror(path); exit(1); }
	fprintf(ppm, "P6 %u %u 255\n", gW, gH);
	for (unsigned i = 0; i < gW * gH; ++i) {
		mColor c = gVideo[i]; /* 0x00BBGGRR */
		uint8_t rgb[3] = { c & 0xff, (c >> 8) & 0xff, (c >> 16) & 0xff };
		fwrite(rgb, 1, 3, ppm);
	}
	fclose(ppm);
}

int main(int argc, char** argv) {
	if (argc < 3) {
		fprintf(stderr, "usage: %s ROM SCRIPT\n", argv[0]);
		return 1;
	}
	mLogSetDefaultLogger(&_quiet);
	gCore = mCoreFind(argv[1]);
	if (!gCore) { fprintf(stderr, "no core\n"); return 1; }
	gCore->init(gCore);
	mCoreInitConfig(gCore, NULL);
	gCore->baseVideoSize(gCore, &gW, &gH);
	gVideo = calloc(gW * gH, sizeof(mColor));
	gCore->setVideoBuffer(gCore, gVideo, gW);
	if (!mCoreLoadFile(gCore, argv[1])) { fprintf(stderr, "load failed\n"); return 1; }
	gCore->reset(gCore);
	gGB = gCore->board;
	gRomSize = gGB->memory.romSize;
	gReader = calloc(gRomSize, sizeof(*gReader));
	gReadCount = calloc(gRomSize, sizeof(*gReadCount));
	origLoad8 = gGB->cpu->memory.load8;
	origStore8 = gGB->cpu->memory.store8;
	SM83TraceHook = hook;
	size_t ssize = gCore->stateSize(gCore);

	FILE* script = fopen(argv[2], "r");
	if (!script) { perror(argv[2]); return 1; }
	char line[512];
	while (fgets(line, sizeof(line), script)) {
		char* hash = strchr(line, '#');
		if (hash) *hash = 0;
		char cmd[64] = "", a1[256] = "", a2[256] = "", a3[64] = "";
		if (sscanf(line, "%63s %255s %255s %63s", cmd, a1, a2, a3) < 1) continue;
		if (!strcmp(cmd, "sram")) {
			FILE* f = fopen(a1, "rb");
			if (!f) { perror(a1); return 1; }
			fread(gGB->memory.sram, 1, gGB->sramSize, f);
			fclose(f);
		} else if (!strcmp(cmd, "savestate")) {
			void* st = malloc(ssize);
			gCore->saveState(gCore, st);
			writeFile(a1, st, ssize);
			free(st);
		} else if (!strcmp(cmd, "loadstate")) {
			void* st = malloc(ssize);
			FILE* f = fopen(a1, "rb");
			if (!f) { perror(a1); return 1; }
			fread(st, 1, ssize, f);
			fclose(f);
			gCore->loadState(gCore, st);
			free(st);
			gGB->cpu->memory.load8 = probeLoad8;
			gGB->cpu->memory.store8 = probeStore8;
		} else if (!strcmp(cmd, "hold")) {
			uint32_t k = strcmp(a1, "-") ? parseKeys(a1) : 0;
			for (int i = atoi(a2); i > 0; --i) frame(k);
		} else if (!strcmp(cmd, "tap")) {
			uint32_t k = parseKeys(a1);
			int n = *a2 ? atoi(a2) : 1, gap = *a3 ? atoi(a3) : 40;
			for (int j = 0; j < n; ++j) {
				for (int i = 0; i < 4; ++i) frame(k);
				for (int i = 0; i < gap; ++i) frame(0);
			}
		} else if (!strcmp(cmd, "reads")) {
			gReads = !strcmp(a1, "on");
		} else if (!strcmp(cmd, "readlog")) {
			FILE* f = fopen(a1, "w");
			if (!f) { perror(a1); return 1; }
			for (size_t i = 0; i < gRomSize; ++i)
				if (gReadCount[i])
					fprintf(f, "%06zx %02x:%04x %u\n", i, gReader[i] >> 16, gReader[i] & 0xffff, gReadCount[i]);
			fclose(f);
			memset(gReadCount, 0, gRomSize * sizeof(*gReadCount));
		} else if (!strcmp(cmd, "writes")) {
			if (gWriteLog) { fclose(gWriteLog); gWriteLog = NULL; }
			if (!strcmp(a1, "on")) {
				gWriteLog = fopen(a2, "w");
				if (!gWriteLog) { perror(a2); return 1; }
			}
		} else if (!strcmp(cmd, "shot")) {
			shot(a1);
		} else if (!strcmp(cmd, "dump")) {
			dump(a1);
		} else if (!strcmp(cmd, "watch")) {
			gWatch = (int) strtol(a1, NULL, 16);
		} else if (!strcmp(cmd, "poke")) {
			origStore8(gGB->cpu, (uint16_t) strtol(a1, NULL, 16), (int8_t) strtol(a2, NULL, 16));
		} else if (!strcmp(cmd, "wpoke")) {
			int bank = (int) strtol(a1, NULL, 16), addr = (int) strtol(a2, NULL, 16);
			gGB->memory.wram[bank * 0x1000 + (addr & 0xFFF)] = (uint8_t) strtol(a3, NULL, 16);
		} else if (!strcmp(cmd, "print")) {
			printf("frame %ld: %s %s\n", gFrame, a1, a2);
		} else {
			fprintf(stderr, "unknown command: %s\n", cmd);
			return 1;
		}
	}
	if (gWriteLog) fclose(gWriteLog);
	gCore->deinit(gCore);
	return 0;
}
