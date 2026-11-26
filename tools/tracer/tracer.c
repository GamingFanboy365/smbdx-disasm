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

static void hook(struct SM83Core* cpu, uint16_t pc) {
	(void) cpu;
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
	gCdl = calloc(gRomSize, 1);

	/* merge an existing trace so runs accumulate */
	FILE* in = fopen(argv[2], "rb");
	if (in) { fread(gCdl, 1, gRomSize, in); fclose(in); }

	SM83TraceHook = hook;
	size_t ssize = core->stateSize(core);
	int maxStates = 256;
	struct State* pool = calloc(maxStates, sizeof(*pool));
	int nstates = 0;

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
		gNew = 0;
		uint32_t keys = 0;
		int hold = 0;
		for (int f = 0; f < frames; ++f) {
			if (--hold <= 0) { keys = randomKeys(); hold = 1 + rnd() % 30; }
			core->setKeys(core, keys);
			core->runFrame(core);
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
		}
	}
	FILE* out = fopen(argv[2], "wb");
	fwrite(gCdl, 1, gRomSize, out);
	fclose(out);
	fprintf(stderr, "done: %ld executed opcode addresses\n", total);
	core->deinit(core);
	return 0;
}
