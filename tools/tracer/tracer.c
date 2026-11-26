/*
 * Coverage-guided code tracer for the disassembly, built on libmgba.
 *
 * Plays the game headlessly with random input, branching from save states
 * that discovered new code, and records every ROM address the CPU fetches an
 * opcode from (with the ROMX bank mapped at the time).
 *
 * Output: a ROM-sized bitmap, one byte per ROM offset, 1 = executed opcode.
 *
 * Requires mGBA built with the one-line hook in src/sm83/sm83.c (see
 * sm83-trace-hook.patch).
 *
 * usage: tracer ROM OUT.cdl [ITERATIONS] [FRAMES_PER_ITERATION] [SEED]
 *
 * Optional environment variables:
 *   TRACER_GFX=file   map ROM bytes copied into VRAM (tiles / tilemaps)
 *   TRACER_PALS=file  record the CGB palette each ROM tile is drawn with
 *                     (needs TRACER_GFX)
 *   TRACER_SHOTS=dir  save a PPM screenshot whenever something new is found
 *   TRACER_SRAM=file  start from this SRAM image (see make_save.py)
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

static struct GB* gGB;
static uint8_t* gCdl;
static size_t gRomSize;
static long gNew;

/* Graphics provenance (TRACER_GFX=out.map): which ROM bytes reach VRAM.
 * A load remembers where its byte came from (a ROM offset, or the origin of
 * a WRAM byte); a store within a few instructions propagates that origin to
 * WRAM or records it for VRAM.  Map values: 1 = tile data ($8000-$97ff),
 * 2 = tilemap/attributes ($9800-$9fff), 3 = both. */
static uint8_t* gGfx;
static int32_t* gWramProv; /* 8 banks x 4 KiB */
static int32_t gLastProv = -1;
static uint64_t gInsn, gLastLoadInsn;
static int32_t gVramProv[0x4000]; /* 2 VRAM banks x $2000, ROM origin per byte */

/* Palette observations (TRACER_PALS=out.pal): which CGB palette each ROM
 * tile was actually drawn with.  Open-addressing table of
 * (rom tile offset, 4 RGB555 colours, is-sprite) -> frames seen. */
struct PalEntry { int32_t tile; uint32_t obj; uint64_t pal; uint32_t count; uint32_t pad; };
#define PAL_SLOTS (1 << 20)
static struct PalEntry* gPals;
static long gPalUsed;

static void palRecord(int32_t tile, uint64_t pal, uint32_t obj, uint32_t count) {
	uint64_t h = ((uint64_t) tile * 0x9E3779B97F4A7C15ULL) ^ (pal * 0xC2B2AE3D27D4EB4FULL) ^ obj;
	size_t i = (h >> 20) & (PAL_SLOTS - 1);
	while (gPals[i].count) {
		if (gPals[i].tile == tile && gPals[i].pal == pal && gPals[i].obj == obj) {
			gPals[i].count += count;
			return;
		}
		i = (i + 1) & (PAL_SLOTS - 1);
	}
	if (gPalUsed >= PAL_SLOTS * 3 / 4) return;
	gPals[i].tile = tile; gPals[i].pal = pal; gPals[i].obj = obj; gPals[i].count = count;
	++gPalUsed;
	++gNew; /* a new tile/palette pairing counts as progress for the explorer */
}

/* ROM offset of the tile at VRAM bank/addr, if all 16 bytes came from consecutive ROM bytes */
static int32_t tileOrigin(int bank, uint16_t addr) {
	const int32_t* v = &gVramProv[bank * 0x2000 + (addr - 0x8000)];
	if (v[0] < 0) return -1;
	for (int i = 1; i < 16; ++i) if (v[i] != v[0] + i) return -1;
	return v[0];
}

static uint64_t cgbPalette(int index) { /* 0-7 BG, 8-15 OBJ */
	const uint16_t* p = &gGB->video.palette[index * 4];
	return (uint64_t) p[0] | (uint64_t) p[1] << 16 | (uint64_t) p[2] << 32 | (uint64_t) p[3] << 48;
}

static void observeMapTile(uint16_t mapAddr, uint8_t lcdc) {
	const uint8_t* vram = gGB->video.vram;
	uint8_t idx = vram[mapAddr - 0x8000];
	uint8_t attr = vram[0x2000 + mapAddr - 0x8000];
	uint16_t addr = (lcdc & 0x10) ? 0x8000 + idx * 16 : 0x9000 + (int8_t) idx * 16;
	int32_t t = tileOrigin((attr >> 3) & 1, addr);
	if (t >= 0) palRecord(t, cgbPalette(attr & 7), 0, 1);
}

static void observeFrame(void) {
	const uint8_t* io = gGB->memory.io;
	uint8_t lcdc = io[0x40];
	if (!(lcdc & 0x80)) return;
	uint16_t bgMap = (lcdc & 0x08) ? 0x9C00 : 0x9800;
	int scy = io[0x42], scx = io[0x43];
	for (int y = 0; y < 19; ++y)
		for (int x = 0; x < 21; ++x)
			observeMapTile(bgMap + (((scy >> 3) + y) & 31) * 32 + (((scx >> 3) + x) & 31), lcdc);
	int wy = io[0x4A], wx = io[0x4B] - 7;
	if ((lcdc & 0x20) && wy < 144 && wx < 160) {
		uint16_t winMap = (lcdc & 0x40) ? 0x9C00 : 0x9800;
		for (int y = 0; y <= (143 - wy) / 8; ++y)
			for (int x = 0; x <= (159 - (wx < 0 ? 0 : wx)) / 8 && x < 32; ++x)
				observeMapTile(winMap + y * 32 + x, lcdc);
	}
	if (lcdc & 0x02) {
		int tall = lcdc & 0x04;
		for (int i = 0; i < 40; ++i) {
			const struct GBObj* o = &gGB->video.oam.obj[i];
			if (o->y == 0 || o->y >= 160 || o->x == 0 || o->x >= 168) continue;
			int bank = (o->attr >> 3) & 1;
			uint64_t pal = cgbPalette(8 + (o->attr & 7));
			int n = tall ? 2 : 1;
			for (int k = 0; k < n; ++k) {
				uint8_t idx = tall ? (uint8_t) ((o->tile & 0xFE) + k) : o->tile;
				int32_t t = tileOrigin(bank, 0x8000 + idx * 16);
				if (t >= 0) palRecord(t, pal, 1, 1);
			}
		}
	}
}

static void savePals(const char* path) {
	FILE* f = fopen(path, "wb");
	if (!f) return;
	for (size_t i = 0; i < PAL_SLOTS; ++i)
		if (gPals[i].count) fwrite(&gPals[i], sizeof(gPals[i]), 1, f);
	fclose(f);
}

static uint8_t (*origLoad8)(struct SM83Core*, uint16_t);
static void (*origStore8)(struct SM83Core*, uint16_t, int8_t);

static int wramIndex(uint16_t a) {
	if (a >= 0xC000 && a < 0xD000) return a - 0xC000;
	if (a >= 0xD000 && a < 0xE000) {
		int bank = gGB->memory.wramCurrentBank;
		if (!bank) bank = 1;
		return bank * 0x1000 + (a - 0xD000);
	}
	return -1;
}

static uint8_t gfxLoad8(struct SM83Core* cpu, uint16_t a) {
	int32_t prov = -1;
	if (a < 0x4000) prov = a;
	else if (a < 0x8000) prov = gGB->memory.currentBank * 0x4000 + (a - 0x4000);
	else {
		int w = wramIndex(a);
		if (w >= 0) prov = gWramProv[w];
	}
	gLastProv = prov;
	gLastLoadInsn = gInsn;
	return origLoad8(cpu, a);
}

static void gfxStore8(struct SM83Core* cpu, uint16_t a, int8_t v) {
	int32_t prov = (gInsn - gLastLoadInsn <= 3) ? gLastProv : -1;
	int w = wramIndex(a);
	if (a >= 0x8000 && a < 0xA000) gVramProv[gGB->video.vramCurrentBank * 0x2000 + (a - 0x8000)] = prov;
	if (w >= 0) gWramProv[w] = prov;
	else if (a >= 0x8000 && a < 0xA000 && prov >= 0 && (size_t) prov < gRomSize) {
		uint8_t kind = a < 0x9800 ? 1 : 2;
		if ((gGfx[prov] | kind) != gGfx[prov]) { gGfx[prov] |= kind; ++gNew; }
	}
	origStore8(cpu, a, v);
}

static void hook(struct SM83Core* cpu, uint16_t pc) {
	(void) cpu;
	++gInsn;
	size_t off;
	if (pc < 0x4000) {
		off = pc;
	} else if (pc < 0x8000) {
		off = (size_t) gGB->memory.currentBank * 0x4000 + (pc - 0x4000);
	} else {
		return;
	}
	if (off < gRomSize && !gCdl[off]) {
		gCdl[off] = 1;
		++gNew;
	}
}

enum { K_A = 1, K_B = 2, K_SELECT = 4, K_START = 8, K_RIGHT = 16, K_LEFT = 32, K_UP = 64, K_DOWN = 128 };

static uint32_t rnd(void) {
	static uint64_t s = 88172645463325252ULL;
	s ^= s << 13; s ^= s >> 7; s ^= s << 17;
	return (uint32_t) s;
}

static uint32_t randomKeys(void) {
	uint32_t r = rnd() % 100;
	uint32_t k = 0;
	if (r < 35) k = K_RIGHT | ((rnd() & 1) ? K_A : 0) | ((rnd() & 1) ? K_B : 0); /* play forward */
	else if (r < 45) k = K_LEFT | ((rnd() & 1) ? K_A : 0);
	else if (r < 55) k = K_A;
	else if (r < 62) k = K_B;
	else if (r < 68) k = K_START;
	else if (r < 71) k = K_SELECT;
	else if (r < 78) k = K_UP;
	else if (r < 86) k = K_DOWN;
	else if (r < 92) k = 0;
	else k = rnd() & 0xff;
	return k;
}

struct State { void* data; long score; };

static void _quietLog(struct mLogger* logger, int category, enum mLogLevel level, const char* format, va_list args) {
	(void) logger; (void) category; (void) level; (void) format; (void) args;
}
static struct mLogger _quiet = { .log = _quietLog };

int main(int argc, char** argv) {
	if (argc < 3) {
		fprintf(stderr, "usage: %s ROM OUT.cdl [iterations] [frames] [seed]\n", argv[0]);
		return 1;
	}
	int iterations = argc > 3 ? atoi(argv[3]) : 2000;
	int frames = argc > 4 ? atoi(argv[4]) : 600;
	if (argc > 5) for (int i = atoi(argv[5]); i > 0; --i) rnd();

	mLogSetDefaultLogger(&_quiet);
	struct mCore* core = mCoreFind(argv[1]);
	if (!core) { fprintf(stderr, "no core\n"); return 1; }
	core->init(core);
	mCoreInitConfig(core, NULL);
	unsigned w, h;
	core->baseVideoSize(core, &w, &h);
	mColor* video = calloc(w * h, sizeof(mColor));
	core->setVideoBuffer(core, video, w);
	if (!mCoreLoadFile(core, argv[1])) { fprintf(stderr, "load failed\n"); return 1; }
	core->reset(core);
	gGB = core->board;
	gRomSize = gGB->memory.romSize;
	/* optional SRAM image (e.g. an unlocked save from make_save.py) */
	const char* sramPath = getenv("TRACER_SRAM");
	if (sramPath && gGB->memory.sram) {
		FILE* sf = fopen(sramPath, "rb");
		if (sf) {
			size_t n = fread(gGB->memory.sram, 1, gGB->sramSize, sf);
			fclose(sf);
			fprintf(stderr, "loaded %zu bytes of SRAM\n", n);
		}
	}
	gCdl = calloc(gRomSize, 1);

	/* merge an existing trace so runs accumulate */
	FILE* in = fopen(argv[2], "rb");
	if (in) { fread(gCdl, 1, gRomSize, in); fclose(in); }

	SM83TraceHook = hook;
	const char* palPath = getenv("TRACER_PALS");
	if (palPath) {
		gPals = calloc(PAL_SLOTS, sizeof(*gPals));
		FILE* pin = fopen(palPath, "rb");
		if (pin) {
			struct PalEntry e;
			long saved = gNew;
			while (fread(&e, sizeof(e), 1, pin) == 1) palRecord(e.tile, e.pal, e.obj, e.count);
			gNew = saved;
			fclose(pin);
		}
	}
	const char* gfxPath = getenv("TRACER_GFX");
	if (gfxPath) {
		gGfx = calloc(gRomSize, 1);
		gWramProv = malloc(sizeof(int32_t) * 0x8000);
		for (int i = 0; i < 0x8000; ++i) gWramProv[i] = -1;
		FILE* gin = fopen(gfxPath, "rb");
		if (gin) { fread(gGfx, 1, gRomSize, gin); fclose(gin); }
		for (int i = 0; i < 0x4000; ++i) gVramProv[i] = -1;
		origLoad8 = gGB->cpu->memory.load8;
		origStore8 = gGB->cpu->memory.store8;
	}
	size_t ssize = core->stateSize(core);
	int maxStates = 256;
	struct State* pool = calloc(maxStates, sizeof(*pool));
	int nstates = 0;

	if (gfxPath) { gGB->cpu->memory.load8 = gfxLoad8; gGB->cpu->memory.store8 = gfxStore8; }
	/* boot: get through the intro with plenty of Start/A presses */
	for (int f = 0; f < 1200; ++f) {
		core->setKeys(core, (f % 40) < 4 ? ((f / 40) & 1 ? K_A : K_START) : 0);
		core->runFrame(core);
	}
	pool[0].data = malloc(ssize);
	core->saveState(core, pool[0].data);
	pool[0].score = 1;
	nstates = 1;

	long total = 0;
	for (size_t i = 0; i < gRomSize; ++i) total += gCdl[i];
	for (int it = 0; it < iterations; ++it) {
		/* pick a state, biased toward recent productive ones */
		int pick = (rnd() % 3 == 0) ? (int) (rnd() % nstates) : nstates - 1 - (int) (rnd() % (nstates < 8 ? nstates : 8));
		core->loadState(core, pool[pick].data);
		if (gfxPath) { gGB->cpu->memory.load8 = gfxLoad8; gGB->cpu->memory.store8 = gfxStore8; }
		gNew = 0;
		uint32_t keys = 0;
		int hold = 0;
		for (int f = 0; f < frames; ++f) {
			if (--hold <= 0) { keys = randomKeys(); hold = 1 + rnd() % 30; }
			core->setKeys(core, keys);
			core->runFrame(core);
			if (gPals && gGfx) observeFrame();
		}
		if (gNew > 0) {
			total += gNew;
			struct State* s;
			if (nstates < maxStates) {
				s = &pool[nstates++];
				s->data = malloc(ssize);
			} else {
				/* replace a random older state */
				s = &pool[1 + rnd() % (maxStates - 1)];
			}
			core->saveState(core, s->data);
			s->score = gNew;
			fprintf(stderr, "iter %d: +%ld (total %ld, states %d)\n", it, gNew, total, nstates);
			const char* shots = getenv("TRACER_SHOTS");
			if (shots) {
				/* dump the frame as PPM for a quick look at what was reached */
				char name[512];
				snprintf(name, sizeof(name), "%s/iter%05d.ppm", shots, it);
				FILE* ppm = fopen(name, "wb");
				if (ppm) {
					fprintf(ppm, "P6 %u %u 255\n", w, h);
					for (unsigned i = 0; i < w * h; ++i) {
						mColor c = video[i];
						/* 32-bit native colour: 0x00BBGGRR */
						uint8_t rgb[3] = { c & 0xff, (c >> 8) & 0xff, (c >> 16) & 0xff };
						fwrite(rgb, 1, 3, ppm);
					}
					fclose(ppm);
				}
			}
		}
		if ((it & 63) == 63) {
			FILE* out = fopen(argv[2], "wb");
			fwrite(gCdl, 1, gRomSize, out);
			fclose(out);
			if (gfxPath) {
				FILE* g = fopen(gfxPath, "wb");
				fwrite(gGfx, 1, gRomSize, g);
				fclose(g);
			}
			if (gPals) savePals(palPath);
		}
	}
	FILE* out = fopen(argv[2], "wb");
	fwrite(gCdl, 1, gRomSize, out);
	fclose(out);
	if (gfxPath) {
		FILE* g = fopen(gfxPath, "wb");
		fwrite(gGfx, 1, gRomSize, g);
		fclose(g);
	}
	if (gPals) savePals(palPath);
	fprintf(stderr, "done: %ld executed opcode addresses\n", total);
	core->deinit(core);
	return 0;
}
