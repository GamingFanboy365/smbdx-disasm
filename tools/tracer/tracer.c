/*
 * Coverage-guided code tracer for the disassembly, built on libmgba.
 *
 * Plays the game headlessly with random input, branching from save states
 * that discovered new code, and records every ROM address the CPU fetches an
 * opcode from (with the ROMX bank mapped at the time).
 *
 * Output: a ROM-sized bitmap, one byte per ROM offset, 1 = executed opcode.
 *
 * Requires mGBA with a small hook added to src/sm83/sm83.c; build.sh adds it.
 *
 * usage: tracer ROM OUT.cdl [ITERATIONS] [FRAMES_PER_ITERATION] [SEED]
 *
 * Optional environment variables:
 *   TRACER_GFX=file   map ROM bytes copied into VRAM (tiles / tilemaps)
 *   TRACER_PALS=file  record the CGB palette each ROM tile is drawn with
 *                     (needs TRACER_GFX)
 *   TRACER_SHOTS=dir  save a PPM screenshot whenever something new is found
 *   TRACER_SRAM=file  start from this SRAM image (see make_save.py)
 *   TRACER_SPRITES=file  record assembled sprites (needs TRACER_GFX): each
 *                     group of OAM entries one owner drew in a frame, with
 *                     the ROM origin of its tiles and its colours (see below)
 *   TRACER_SCREENS=file  record whole screens (needs TRACER_GFX): per game
 *                     state, the background and window maps with the ROM
 *                     origin of every tile, attributes and BG palettes
 *   TRACER_READS=file  for every ROM byte read as data, two int32: the ROM
 *                     offset + 1 of the instruction that read it and of the
 *                     call site that led there (0 = never / unknown)
 *   TRACER_CODEBANKS=02,03,...  ROMX banks that may hold code although the
 *                     input trace has none there yet (first trace of a ROM)
 *   TRACER_ADDRS=RunObjects=1833,DrawPlayerSprites=03:74a5,wCurrentObject=c428,...
 *                     where another release keeps what the sprite and screen
 *                     recorders watch (also wObjectType, wPlayerSpriteSet,
 *                     hGameState); defaults are USA, Europe's
 *   TRACER_STATES=file   a list of save-state files (one per line) to start
 *                     from as well, e.g. one per level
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

/* sprite recorder state (see observeSprites) */
static int gSprites;
struct Owner { char kind; int16_t arg, slot; };
static struct Owner gOamOwner[40];
static void ownerNow(struct SM83Core* cpu, struct Owner* o);

/* Palette observations (TRACER_PALS=out.pal): which CGB palette each ROM
 * tile was actually drawn with.  Open-addressing table of
 * (rom tile offset, 4 RGB555 colours, is-sprite) -> frames seen. */
struct PalEntry { int32_t tile; uint32_t obj; uint64_t pal; uint32_t count; uint32_t pad; };
#define PAL_SLOTS (1 << 20)
static struct PalEntry* gPals;
static long gPalUsed;

#define PAL_DEAD 0xFFFFFFFFu
static int gIter = -1;
static void palRecord(int32_t tile, uint64_t pal, uint32_t obj, uint32_t count) {
	uint64_t h = ((uint64_t) tile * 0x9E3779B97F4A7C15ULL) ^ (pal * 0xC2B2AE3D27D4EB4FULL) ^ obj;
	size_t i = (h >> 20) & (PAL_SLOTS - 1);
	while (gPals[i].count) {
		if (gPals[i].tile == tile && gPals[i].pal == pal && gPals[i].obj == obj) {
			if (gPals[i].pad == PAL_DEAD) { gPals[i].pad = (uint32_t) gIter + 1; gPals[i].count = count; ++gNew; }
			else gPals[i].count += count;
			return;
		}
		i = (i + 1) & (PAL_SLOTS - 1);
	}
	if (gPalUsed >= PAL_SLOTS * 3 / 4) return;
	gPals[i].tile = tile; gPals[i].pal = pal; gPals[i].obj = obj; gPals[i].count = count;
	gPals[i].pad = (uint32_t) gIter + 1;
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
	for (size_t i = 0; i < PAL_SLOTS; ++i) {
		if (!gPals[i].count || gPals[i].pad == PAL_DEAD) continue;
		struct PalEntry e = gPals[i];
		e.pad = 0;
		fwrite(&e, sizeof(e), 1, f);
	}
	fclose(f);
}

static uint16_t gCurPC;     /* PC of the instruction being run */
static int gCurBank;        /* ROM bank mapped while it runs */
static int32_t* gReadBy;    /* TRACER_READS: per ROM byte, reader + 1 and caller + 1 */
static struct SM83Core* gCpu;
static int32_t readerId(void) {
	if (gCurPC < 0x4000) return gCurPC + 1;
	if (gCurPC < 0x8000) return gCurBank * 0x4000 + (gCurPC - 0x4000) + 1;
	return 0x7F000000 | gCurPC; /* code in RAM (e.g. the OAM DMA routine in HRAM) */
}
/* The call site that led here: the first word on the stack that is a ROM
 * return address right after a CALL (or RST) the trace has seen executed.
 * Shared helpers such as CopyBytes read most data, so the caller says more
 * about whose data it is than the reader does. */
static int32_t callerId(void) {
	if (!gCpu) return 0;
	uint16_t sp = gCpu->sp;
	for (int k = 0; k < 12; ++k, sp += 2) {
		if (sp < 0xC000 || sp >= 0xFFFE) break;
		uint16_t r;
		if (sp >= 0xFF80) r = gGB->memory.hram[sp - 0xFF80] | gGB->memory.hram[sp + 1 - 0xFF80] << 8;
		else {
			int w = sp < 0xD000 ? sp - 0xC000 : (gGB->memory.wramCurrentBank ? gGB->memory.wramCurrentBank : 1) * 0x1000 + (sp - 0xD000);
			int w1 = (sp + 1) < 0xD000 ? sp + 1 - 0xC000 : (gGB->memory.wramCurrentBank ? gGB->memory.wramCurrentBank : 1) * 0x1000 + (sp + 1 - 0xD000);
			if (sp >= 0xE000) break;
			r = gGB->memory.wram[w] | gGB->memory.wram[w1] << 8;
		}
		if (r < 3 || r >= 0x8000) continue;
		for (int b = -1; b < 512; ++b) {
			/* try the current bank first, then any bank with an executed call there */
			int bank = b < 0 ? gCurBank : b;
			if (b >= 0 && bank == gCurBank) continue;
			size_t base = r < 0x4000 ? 0 : (size_t) bank * 0x4000 - 0x4000;
			if (r < 0x4000 && b >= 0) break;
			size_t o3 = base + r - 3, o1 = base + r - 1;
			if (o1 >= gRomSize) break;
			const uint8_t* rom = gGB->memory.rom;
			uint8_t op3 = rom[o3], op1 = rom[o1];
			if (gCdl[o3] && (op3 == 0xCD || op3 == 0xC4 || op3 == 0xCC || op3 == 0xD4 || op3 == 0xDC)) return (int32_t) o3 + 1;
			if (gCdl[o1] && (op1 & 0xC7) == 0xC7) return (int32_t) o1 + 1;
		}
	}
	return 0;
}
static void noteRead(int32_t romOff) {
	if (gReadBy && romOff >= 0 && (size_t) romOff < gRomSize && !gReadBy[2 * romOff]) {
		gReadBy[2 * romOff] = readerId();
		gReadBy[2 * romOff + 1] = callerId();
	}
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
	if (a < 0x8000) noteRead(prov);
	return origLoad8(cpu, a);
}

static void gfxStore8(struct SM83Core* cpu, uint16_t a, int8_t v) {
	int32_t prov = (gInsn - gLastLoadInsn <= 3) ? gLastProv : -1;
	int w = wramIndex(a);
	if (gSprites && a >= 0xC000 && a < 0xC0A0) ownerNow(cpu, &gOamOwner[(a - 0xC000) >> 2]);
	if (a == 0xFF55) {
		/* HDMA/GDMA: the hardware copies without going through the CPU, so
		 * carry the origin of each source byte over to VRAM here */
		const uint8_t* io = gGB->memory.io;
		uint16_t src = (uint16_t) ((io[0x51] << 8 | io[0x52]) & 0xFFF0);
		uint16_t dst = (uint16_t) (0x8000 | ((io[0x53] << 8 | io[0x54]) & 0x1FF0));
		int len = (((uint8_t) v & 0x7F) + 1) * 16;
		int vbank = gGB->video.vramCurrentBank;
		for (int i = 0; i < len && dst + i < 0xA000; ++i) {
			uint16_t s = (uint16_t) (src + i);
			int32_t p = -1;
			if (s < 0x4000) p = s;
			else if (s < 0x8000) p = gGB->memory.currentBank * 0x4000 + (s - 0x4000);
			if (s < 0x8000) noteRead(p);
			else { int sw = wramIndex(s); if (sw >= 0) p = gWramProv[sw]; }
			gVramProv[vbank * 0x2000 + (dst + i - 0x8000)] = p;
			if (p >= 0 && (size_t) p < gRomSize) {
				uint8_t kind = dst + i < 0x9800 ? 1 : 2;
				if ((gGfx[p] | kind) != gGfx[p]) { gGfx[p] |= kind; ++gNew; }
			}
		}
	}
	if (a >= 0x8000 && a < 0xA000) gVramProv[gGB->video.vramCurrentBank * 0x2000 + (a - 0x8000)] = prov;
	if (w >= 0) gWramProv[w] = prov;
	else if (a >= 0x8000 && a < 0xA000 && prov >= 0 && (size_t) prov < gRomSize) {
		uint8_t kind = a < 0x9800 ? 1 : 2;
		if ((gGfx[prov] | kind) != gGfx[prov]) { gGfx[prov] |= kind; ++gNew; }
	}
	origStore8(cpu, a, v);
}

/* Sprite recorder (TRACER_SPRITES=out.txt).  Every write to wShadowOAM is
 * credited to an owner: the player while DrawPlayerSprites runs, the object
 * type in slot wCurrentObject while RunObjects runs, otherwise the screen
 * (hGameState).  At the end of each frame the visible entries are grouped by
 * owner; a group whose tiles all come straight from ROM is recorded once, as
 * text: "kind arg tall count|y,x,tile0,tile1,attr,palette;..." with y/x
 * relative to the group's top-left corner, tile0/tile1 ROM offsets (tile1 is
 * the lower half of an 8x16 sprite, -1 otherwise), attr the OAM attribute and
 * palette the four RGB555 colours of its OBJ palette.  Kinds: P (arg = sprite
 * set wPlayerSpriteSet), O (arg = object type), S (arg = hGameState; screen
 * sprites are grouped by the address of the instruction that wrote them, which
 * is not recorded). */
/* USA, Europe addresses; TRACER_ADDRS overrides them for other releases */
static unsigned RUN_OBJECTS = 0x1831, DRAW_PLAYER_BANK = 0x03, DRAW_PLAYER = 0x7384,
       W_CURRENT_OBJECT = 0xc414, W_OBJECT_TYPE = 0xd00f, W_PLAYER_SPRITE_SET = 0xc363,
       H_GAME_STATE = 0xffb5;
static void parseAddrs(const char* s) {
	struct { const char* k; unsigned* v; } keys[] = {
		{"RunObjects", &RUN_OBJECTS}, {"DrawPlayerSprites", &DRAW_PLAYER},
		{"wCurrentObject", &W_CURRENT_OBJECT}, {"wObjectType", &W_OBJECT_TYPE},
		{"wPlayerSpriteSet", &W_PLAYER_SPRITE_SET}, {"hGameState", &H_GAME_STATE} };
	while (s && *s) {
		const char* eq = strchr(s, '=');
		if (!eq) break;
		char* e;
		unsigned v = strtoul(eq + 1, &e, 16);
		if (*e == ':') {                 /* BB:AAAA */
			if (eq - s == 17 && !strncmp(s, "DrawPlayerSprites", 17)) DRAW_PLAYER_BANK = v;
			v = strtoul(e + 1, &e, 16);
		}
		for (size_t i = 0; i < sizeof keys / sizeof *keys; ++i)
			if ((size_t) (eq - s) == strlen(keys[i].k) && !strncmp(s, keys[i].k, eq - s)) *keys[i].v = v;
		s = *e ? e + 1 : e;
	}
}
static int gObjScopeSP = -1, gPlayerScopeSP = -1;
#define SPR_SLOTS (1 << 18)
struct SprEntry { uint64_t hash; char* text; uint32_t count; int32_t iter; int dead; };
static struct SprEntry* gSpr;
static long gSprCount;

static uint8_t wramByte(uint16_t a, int bank) {
	if (a < 0xD000) return gGB->memory.wram[a - 0xC000];
	return gGB->memory.wram[bank * 0x1000 + (a - 0xD000)];
}

static uint64_t fnv(const char* t) {
	uint64_t h = 1469598103934665603ULL;
	for (; *t; ++t) { h ^= (uint8_t) *t; h *= 1099511628211ULL; }
	return h;
}

static void sprRecord(const char* text, uint32_t count) {
	uint64_t h = fnv(text);
	size_t i = h & (SPR_SLOTS - 1);
	while (gSpr[i].text) {
		if (gSpr[i].hash == h && !strcmp(gSpr[i].text, text)) {
			if (gSpr[i].dead) { gSpr[i].dead = 0; gSpr[i].iter = gIter; gSpr[i].count = count; ++gNew; }
			else gSpr[i].count += count;
			return;
		}
		i = (i + 1) & (SPR_SLOTS - 1);
	}
	if (gSprCount >= SPR_SLOTS / 2) return;
	gSpr[i].hash = h; gSpr[i].text = strdup(text); gSpr[i].count = count;
	gSpr[i].iter = gIter; gSpr[i].dead = 0;
	++gSprCount; ++gNew;
}

static void ownerNow(struct SM83Core* cpu, struct Owner* o) {
	if (gPlayerScopeSP >= 0 && cpu->sp <= gPlayerScopeSP) {
		o->kind = 'P'; o->arg = wramByte(W_PLAYER_SPRITE_SET, 1); o->slot = 0;
	} else if (gObjScopeSP >= 0 && cpu->sp <= gObjScopeSP) {
		int slot = wramByte(W_CURRENT_OBJECT, 1);
		o->kind = 'O'; o->slot = (int16_t) slot;
		o->arg = slot < 15 ? wramByte(W_OBJECT_TYPE + slot, 1) : -1;
	} else {
		/* screen sprites: split by the instruction that wrote them */
		o->kind = 'S'; o->arg = gGB->memory.hram[H_GAME_STATE - 0xFF80]; o->slot = (int16_t) gCurPC;
	}
}

/* A sprite tile's ROM origin, checked against what VRAM actually holds.  The
 * origin tracking can go stale (tiles built by code rather than copied), so
 * when the bytes differ the tile is looked up by content instead; -1 if the
 * exact 16 bytes are nowhere in the ROM. */
#define ROMIDX_SLOTS (1 << 21)
static int32_t* gRomIdx;
static uint64_t tileHash(const uint8_t* b) {
	uint64_t h = 1469598103934665603ULL;
	for (int i = 0; i < 16; ++i) { h ^= b[i]; h *= 1099511628211ULL; }
	return h;
}
static int32_t romFind(const uint8_t* b) {
	const uint8_t* rom = gGB->memory.rom;
	if (!gRomIdx) {
		gRomIdx = malloc(sizeof(int32_t) * ROMIDX_SLOTS);
		memset(gRomIdx, 0xFF, sizeof(int32_t) * ROMIDX_SLOTS);
		for (size_t o = 0; o + 16 <= gRomSize; ++o) {
			size_t i = tileHash(rom + o) & (ROMIDX_SLOTS - 1);
			while (gRomIdx[i] >= 0) {
				if (!memcmp(rom + gRomIdx[i], rom + o, 16)) break;
				i = (i + 1) & (ROMIDX_SLOTS - 1);
			}
			if (gRomIdx[i] < 0) gRomIdx[i] = (int32_t) o;
		}
	}
	size_t i = tileHash(b) & (ROMIDX_SLOTS - 1);
	while (gRomIdx[i] >= 0) {
		if (!memcmp(rom + gRomIdx[i], b, 16)) return gRomIdx[i];
		i = (i + 1) & (ROMIDX_SLOTS - 1);
	}
	return -1;
}
/* VRAM provenance is not part of a save state: after loading one, drop the
 * origin of every tile whose bytes no longer match the ROM there, so a tile
 * is never credited to where an earlier run's tile came from. */
static void forgetStaleVram(void) {
	const uint8_t* vram = (const uint8_t*) gGB->video.vram;
	for (int bank = 0; bank < 2; ++bank)
		for (int t = 0; t < 384; ++t) {
			int32_t* v = &gVramProv[bank * 0x2000 + t * 16];
			int ok = 1;
			for (int i = 0; i < 16 && ok; ++i)
				if (v[i] >= 0 && ((size_t) v[i] >= gRomSize || gGB->memory.rom[v[i]] != vram[bank * 0x2000 + t * 16 + i])) ok = 0;
			if (!ok) for (int i = 0; i < 16; ++i) v[i] = -1;
		}
}

static int32_t spriteTile(int bank, uint16_t addr) {
	const uint8_t* v = (const uint8_t*) gGB->video.vram + bank * 0x2000 + (addr - 0x8000);
	int32_t o = tileOrigin(bank, addr);
	if (o >= 0 && (size_t) o + 16 <= gRomSize && !memcmp((const uint8_t*) gGB->memory.rom + o, v, 16)) return o;
	return romFind(v);
}

static void observeSprites(void) {
	const uint8_t* io = gGB->memory.io;
	uint8_t lcdc = io[0x40];
	if (!(lcdc & 0x80) || !(lcdc & 0x02)) return;
	int tall = (lcdc & 0x04) ? 1 : 0;
	const uint8_t* oam = gGB->memory.wram; /* wShadowOAM = $c000 */
	char done[40] = { 0 };
	for (int i = 0; i < 40; ++i) {
		if (done[i]) continue;
		struct Owner o = gOamOwner[i];
		if (!o.kind) continue;
		int idx[40], n = 0, ok = 1, minx = 255, miny = 255;
		for (int j = i; j < 40; ++j) {
			if (done[j] || gOamOwner[j].kind != o.kind || gOamOwner[j].arg != o.arg ||
			    gOamOwner[j].slot != o.slot) continue;
			done[j] = 1;
			int y = oam[j * 4], x = oam[j * 4 + 1];
			if (y == 0 || y >= 160 || x == 0 || x >= 168) continue;
			idx[n++] = j;
			if (x < minx) minx = x;
			if (y < miny) miny = y;
		}
		if (!n) continue;
		char text[40 * 64 + 64];
		int len = snprintf(text, sizeof(text), "%c %d %d|", o.kind, o.arg, tall);
		for (int k = 0; k < n && ok; ++k) {
			const uint8_t* e = &oam[idx[k] * 4];
			int bank = (e[3] >> 3) & 1;
			uint8_t t = tall ? (e[2] & 0xFE) : e[2];
			int32_t t0 = spriteTile(bank, 0x8000 + t * 16);
			int32_t t1 = tall ? spriteTile(bank, 0x8000 + (t + 1) * 16) : -1;
			if (t0 < 0 || (tall && t1 < 0)) { ok = 0; break; }
			len += snprintf(text + len, sizeof(text) - len, "%d,%d,%x,%x,%02x,%016llx;",
				e[0] - miny, e[1] - minx, (unsigned) t0, (unsigned) t1, e[3],
				(unsigned long long) cgbPalette(8 + (e[3] & 7)));
		}
		if (ok) sprRecord(text, 1);
	}
}

/* Screen recorder (TRACER_SCREENS=out.txt).  Every 4th frame, outside level
 * play, the whole background map (32x32) and, when shown, the window map are
 * recorded for the current game state: per cell the ROM offset of its tile
 * (checked against VRAM like sprite tiles; "-" when the bytes are nowhere in
 * the ROM) and its attribute, plus the 8 BG palettes and the scroll and window
 * positions.  Only the layout is recorded; the pixels are read from the ROM
 * when drawing (tools/screens.py).  Line format:
 *   state count scx scy lcdc wx wy|pal0,...,pal7|bg cells|window cells
 * with cells "offset.attr" separated by spaces. */
#define SCR_SLOTS (1 << 14)
/* most frequent screens kept per state: 24, more for the picture galleries
 * (Mystery Room, Album, VS and Challenge results), where every picture is a
 * different screen; up to 4 times as many are tracked while recording */
static int scrKeep(int state) {
	switch (state) {
	case 0x41: return 160;
	case 0x2c: return 96;
	case 0x20: case 0x21: case 0x25: case 0x26: return 48;
	default: return 24;
	}
}
#define SCR_PER_STATE(st) (scrKeep(st) < 32 ? 128 : 4 * scrKeep(st))
struct ScrEntry { uint64_t hash; char* text; uint32_t count; int32_t iter; int dead; int state, scx, scy; };
static struct ScrEntry* gScr;
static int gScrPerState[256];
static long gFrameNo;

static int skipScreenState(int st) {
	/* level play and demos are covered by the level maps */
	return st == 0x0b || st == 0x0d || st == 0x36 || st == 0x3c || st == 0x3e;
}

static void scrRecord(int state, int scx, int scy, const char* text, uint32_t count) {
	uint64_t h = fnv(text) ^ ((uint64_t) state * 0x9E3779B97F4A7C15ULL);
	size_t i = h & (SCR_SLOTS - 1);
	while (gScr[i].text) {
		if (gScr[i].hash == h && gScr[i].state == state && !strcmp(gScr[i].text, text)) {
			if (gScr[i].dead) { gScr[i].dead = 0; gScr[i].iter = gIter; gScr[i].count = count; ++gNew; }
			else gScr[i].count += count;
			return;
		}
		i = (i + 1) & (SCR_SLOTS - 1);
	}
	if (gScrPerState[state & 255] >= SCR_PER_STATE(state & 255)) return;
	++gScrPerState[state & 255];
	gScr[i].hash = h; gScr[i].text = strdup(text); gScr[i].count = count;
	gScr[i].iter = gIter; gScr[i].dead = 0; gScr[i].state = state; gScr[i].scx = scx; gScr[i].scy = scy;
	++gNew;
}

static int mapCells(char* out, size_t room, uint16_t map, uint8_t lcdc, int32_t cache[2][384]) {
	const uint8_t* vram = (const uint8_t*) gGB->video.vram;
	int len = 0;
	for (int c = 0; c < 1024; ++c) {
		uint8_t idx = vram[map - 0x8000 + c], attr = vram[0x2000 + map - 0x8000 + c];
		int bank = (attr >> 3) & 1;
		int t = (lcdc & 0x10) ? idx : (idx < 0x80 ? 0x100 + idx : idx);
		if (cache[bank][t] == -2) cache[bank][t] = spriteTile(bank, (uint16_t) (0x8000 + t * 16));
		int32_t o = cache[bank][t];
		if (o >= 0) len += snprintf(out + len, room - len, "%x.%02x ", (unsigned) o, attr & 0xF7);
		else len += snprintf(out + len, room - len, "-.%02x ", attr & 0xF7);
	}
	return len;
}

static void observeScreen(void) {
	if ((++gFrameNo & 3) != 0) return;
	const uint8_t* io = gGB->memory.io;
	uint8_t lcdc = io[0x40];
	if (!(lcdc & 0x80)) return;
	int state = gGB->memory.hram[H_GAME_STATE - 0xFF80];
	if (skipScreenState(state)) return;
	static char text[2 * 1024 * 16 + 512];
	static int32_t cache[2][384];
	for (int b = 0; b < 2; ++b) for (int t = 0; t < 384; ++t) cache[b][t] = -2;
	int wy = io[0x4A], wx = io[0x4B];
	int win = (lcdc & 0x20) && wy < 144 && wx < 167;
	int len = snprintf(text, sizeof(text), "%02x %d %d|", lcdc & 0x21, win ? wx : 0, win ? wy : 0);
	for (int p = 0; p < 8; ++p)
		len += snprintf(text + len, sizeof(text) - len, "%016llx%s", (unsigned long long) cgbPalette(p), p < 7 ? "," : "|");
	len += mapCells(text + len, sizeof(text) - len, (lcdc & 0x08) ? 0x9C00 : 0x9800, lcdc, cache);
	text[len++] = '|';
	if (win) len += mapCells(text + len, sizeof(text) - len, (lcdc & 0x40) ? 0x9C00 : 0x9800, lcdc, cache);
	text[len] = 0;
	scrRecord(state, io[0x43], io[0x42], text, 1);
}

static int scrCmp(const void* a, const void* b) {
	const struct ScrEntry* x = *(const struct ScrEntry* const*) a;
	const struct ScrEntry* y = *(const struct ScrEntry* const*) b;
	if (x->state != y->state) return x->state - y->state;
	return x->count < y->count ? 1 : x->count > y->count ? -1 : 0;
}

static void saveScreens(const char* path) {
	FILE* f = fopen(path, "w");
	if (!f) return;
	static struct ScrEntry* list[SCR_SLOTS];
	int n = 0;
	for (size_t i = 0; i < SCR_SLOTS; ++i) if (gScr[i].text && !gScr[i].dead) list[n++] = &gScr[i];
	qsort(list, n, sizeof(list[0]), scrCmp);
	int last = -1, kept = 0;
	for (int i = 0; i < n; ++i) {
		if (list[i]->state != last) { last = list[i]->state; kept = 0; }
		if (kept++ >= scrKeep(list[i]->state)) continue;
		fprintf(f, "%02x %u %d %d %s\n", list[i]->state, list[i]->count, list[i]->scx, list[i]->scy, list[i]->text);
	}
	fclose(f);
}

static void loadScreens(const char* path) {
	FILE* f = fopen(path, "r");
	if (!f) return;
	static char line[2 * 1024 * 16 + 1024];
	long saved = gNew;
	while (fgets(line, sizeof(line), f)) {
		line[strcspn(line, "\n")] = 0;
		int state, scx, scy, used = 0;
		unsigned count;
		if (sscanf(line, "%x %u %d %d %n", &state, &count, &scx, &scy, &used) != 4 || !used) continue;
		scrRecord(state, scx, scy, line + used, count);
	}
	gNew = saved;
	fclose(f);
}

static void loadSprites(const char* path) {
	FILE* f = fopen(path, "r");
	if (!f) return;
	static char line[40 * 64 + 128];
	long saved = gNew;
	while (fgets(line, sizeof(line), f)) {
		char* bar = strchr(line, '|');
		if (!bar) continue;
		char kind; int arg, tall; unsigned count;
		if (sscanf(line, "%c %d %d %u", &kind, &arg, &tall, &count) != 4) continue;
		line[strcspn(line, "\n")] = 0;
		char text[40 * 64 + 64];
		snprintf(text, sizeof(text), "%c %d %d|%s", kind, arg, tall, bar + 1);
		sprRecord(text, count);
	}
	gNew = saved;
	fclose(f);
}

static void saveSprites(const char* path) {
	FILE* f = fopen(path, "w");
	if (!f) return;
	for (size_t i = 0; i < SPR_SLOTS; ++i) {
		if (!gSpr[i].text || gSpr[i].dead) continue;
		char* bar = strchr(gSpr[i].text, '|');
		fprintf(f, "%.*s %u%s\n", (int) (bar - gSpr[i].text), gSpr[i].text, gSpr[i].count, bar);
	}
	fclose(f);
}

/* Crash detection.  The random player sometimes drives the game into a crash
 * and garbage then runs as code.  An iteration that crashes is thrown away
 * (its code, graphics, palette and sprite records are rolled back), so traces
 * only hold what the game does when it works.  A crash is: running the RST $38
 * vector, an undefined opcode, code in VRAM/SRAM/echo RAM, or an opcode fetch
 * from the middle of an instruction already seen (or a new instruction whose
 * operands cover an opcode already seen), or code in a switchable bank the
 * existing trace has never seen code in (a jump through a bad pointer). */
static int gCrash;
static uint8_t* gInterior; /* 1 = operand byte of a known instruction, 2 = allowed overlap */
static uint8_t gCodeBank[512]; /* ROM banks the existing trace has code in */
static int insnLen(const uint8_t* b) {
	switch (b[0]) {
	case 0x01: case 0x11: case 0x21: case 0x31: case 0x08: case 0xC2: case 0xC3: case 0xCA:
	case 0xD2: case 0xDA: case 0xC4: case 0xCC: case 0xCD: case 0xD4: case 0xDC: case 0xEA: case 0xFA:
		return 3;
	case 0x06: case 0x0E: case 0x16: case 0x1E: case 0x26: case 0x2E: case 0x36: case 0x3E:
	case 0x18: case 0x20: case 0x28: case 0x30: case 0x38: case 0xC6: case 0xCE: case 0xD6:
	case 0xDE: case 0xE6: case 0xEE: case 0xF6: case 0xFE: case 0xE0: case 0xF0: case 0xE8:
	case 0xF8: case 0xCB: case 0x10:
		return 2;
	default:
		return 1;
	}
}
static int badOpcode(uint8_t o) {
	return o == 0xD3 || o == 0xDB || o == 0xDD || o == 0xE3 || o == 0xE4 || o == 0xEB ||
	       o == 0xEC || o == 0xED || o == 0xF4 || o == 0xFC || o == 0xFD;
}
/* mark the operands of the instruction at ROM offset off; 1 if they cover a known opcode */
static int markInterior(size_t off) {
	const uint8_t* rom = gGB->memory.rom;
	int len = insnLen(rom + off), clash = 0;
	for (int i = 1; i < len && off + i < gRomSize && ((off + i) & 0x3FFF); ++i) {
		if (gCdl[off + i] && gInterior[off + i] != 2) clash = 1;
		if (!gInterior[off + i]) gInterior[off + i] = 1;
	}
	return clash;
}

static void hook(struct SM83Core* cpu, uint16_t pc) {
	(void) cpu;
	++gInsn;
	gCurPC = pc;
	gCpu = cpu;
	gCurBank = gGB->memory.currentBank;
	if (gSprites) {
		if (pc == RUN_OBJECTS) gObjScopeSP = cpu->sp;
		else if (pc == DRAW_PLAYER && gGB->memory.currentBank == DRAW_PLAYER_BANK) gPlayerScopeSP = cpu->sp;
		if (gObjScopeSP >= 0 && cpu->sp > gObjScopeSP) gObjScopeSP = -1;
		if (gPlayerScopeSP >= 0 && cpu->sp > gPlayerScopeSP) gPlayerScopeSP = -1;
	}
	size_t off;
	if (pc < 0x4000) {
		off = pc;
	} else if (pc < 0x8000) {
		off = (size_t) gGB->memory.currentBank * 0x4000 + (pc - 0x4000);
	} else {
		if ((pc >= 0x8000 && pc < 0xC000) || (pc >= 0xE000 && pc < 0xFF80)) gCrash = 1;
		return;
	}
	if (pc == 0x0038 || off >= gRomSize) { gCrash = 1; return; }
	if (badOpcode(gGB->memory.rom[off]) || gInterior[off] == 1) { gCrash = 1; return; }
	if (pc >= 0x4000 && !gCodeBank[(off >> 14) & 511]) { gCrash = 1; return; }
	if (!gCdl[off]) {
		gCdl[off] = 1;
		++gNew;
		if (markInterior(off)) gCrash = 1;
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
	if (in) { if (fread(gCdl, 1, gRomSize, in)) {} fclose(in); }
	/* operand bytes of every known instruction; where the existing trace
	 * already has an opcode inside another instruction's operands (a deliberate
	 * overlap), that byte stays allowed */
	gInterior = calloc(gRomSize, 1);
	for (size_t o = 0; o < gRomSize; ++o) if (gCdl[o]) { markInterior(o); gCodeBank[(o >> 14) & 511] = 1; }
	/* TRACER_CODEBANKS=02,03,...: banks allowed to hold code even before this
	 * trace has seen any there (for a first trace of another version) */
	parseAddrs(getenv("TRACER_ADDRS"));
	const char* cb = getenv("TRACER_CODEBANKS");
	for (char* e; cb && *cb; cb = *e ? e + 1 : e) gCodeBank[strtoul(cb, &e, 16) & 511] = 1;
	int overlaps = 0;
	for (size_t o = 0; o < gRomSize; ++o) if (gCdl[o] && gInterior[o] == 1) { gInterior[o] = 2; ++overlaps; }
	fprintf(stderr, "%d known overlapping instructions\n", overlaps);
	uint8_t* cdlSnap = malloc(gRomSize);
	uint8_t* interiorSnap = malloc(gRomSize);
	uint8_t* gfxSnap = malloc(gRomSize);
	int crashes = 0;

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
	const char* sprPath = getenv("TRACER_SPRITES");
	if (sprPath && gfxPath) {
		gSprites = 1;
		gSpr = calloc(SPR_SLOTS, sizeof(*gSpr));
		loadSprites(sprPath);
	}
	const char* scrPath = getenv("TRACER_SCREENS");
	if (scrPath && gfxPath) {
		gScr = calloc(SCR_SLOTS, sizeof(*gScr));
		loadScreens(scrPath);
	}
	const char* readsPath = getenv("TRACER_READS");
	int32_t* readsSnap = 0;
	if (readsPath && gfxPath) {
		gReadBy = calloc(2 * gRomSize, sizeof(int32_t));
		readsSnap = malloc(2 * gRomSize * sizeof(int32_t));
		FILE* rf = fopen(readsPath, "rb");
		if (rf) { if (fread(gReadBy, sizeof(int32_t), 2 * gRomSize, rf)) {} fclose(rf); }
	}
	size_t ssize = core->stateSize(core);
	/* room for every listed starting state, plus 256 found while exploring */
	int maxStates = 256;
	const char* statesList = getenv("TRACER_STATES");
	if (statesList) {
		FILE* sl = fopen(statesList, "r");
		char line[1024];
		while (sl && fgets(line, sizeof(line), sl)) ++maxStates;
		if (sl) fclose(sl);
	}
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

	/* extra starting points: save states listed in TRACER_STATES */
	const char* statesPath = getenv("TRACER_STATES");
	if (statesPath) {
		FILE* sl = fopen(statesPath, "r");
		char sp[1024];
		while (sl && fgets(sp, sizeof(sp), sl) && nstates < maxStates) {
			sp[strcspn(sp, "\r\n")] = 0;
			if (!sp[0]) continue;
			FILE* sf = fopen(sp, "rb");
			if (!sf) continue;
			void* data = malloc(ssize);
			size_t got = fread(data, 1, ssize, sf);
			fclose(sf);
			if (got != ssize) { free(data); continue; }
			pool[nstates].data = data;
			pool[nstates].score = 1;
			++nstates;
		}
		if (sl) fclose(sl);
		fprintf(stderr, "%d starting states\n", nstates);
	}

	long total = 0;
	for (size_t i = 0; i < gRomSize; ++i) total += gCdl[i];
	for (int it = 0; it < iterations; ++it) {
		/* pick a state, biased toward recent productive ones */
		int pick = (rnd() % 3 == 0) ? (int) (rnd() % nstates) : nstates - 1 - (int) (rnd() % (nstates < 8 ? nstates : 8));
		core->loadState(core, pool[pick].data);
		forgetStaleVram();
		gIter = it;
		gCrash = 0;
		memcpy(cdlSnap, gCdl, gRomSize);
		memcpy(interiorSnap, gInterior, gRomSize);
		if (gGfx) memcpy(gfxSnap, gGfx, gRomSize);
		if (gReadBy) memcpy(readsSnap, gReadBy, 2 * gRomSize * sizeof(int32_t));
		if (gfxPath) { gGB->cpu->memory.load8 = gfxLoad8; gGB->cpu->memory.store8 = gfxStore8; }
		gNew = 0;
		uint32_t keys = 0;
		int hold = 0;
		for (int f = 0; f < frames; ++f) {
			if (--hold <= 0) { keys = randomKeys(); hold = 1 + rnd() % 30; }
			core->setKeys(core, keys);
			core->runFrame(core);
			if (gPals && gGfx) observeFrame();
			if (gCrash) break;
			if (gSprites) observeSprites();
			if (gScr) observeScreen();
		}
		if (gCrash) {
			/* throw away everything this iteration recorded */
			memcpy(gCdl, cdlSnap, gRomSize);
			memcpy(gInterior, interiorSnap, gRomSize);
			if (gGfx) memcpy(gGfx, gfxSnap, gRomSize);
			if (gPals)
				for (size_t i = 0; i < PAL_SLOTS; ++i)
					if (gPals[i].count && gPals[i].pad == (uint32_t) it + 1) gPals[i].pad = PAL_DEAD;
			if (gSprites)
				for (size_t i = 0; i < SPR_SLOTS; ++i)
					if (gSpr[i].text && gSpr[i].iter == it) gSpr[i].dead = 1;
			if (gScr)
				for (size_t i = 0; i < SCR_SLOTS; ++i)
					if (gScr[i].text && gScr[i].iter == it) gScr[i].dead = 1;
			if (gReadBy) memcpy(gReadBy, readsSnap, 2 * gRomSize * sizeof(int32_t));
			++crashes;
			gNew = 0;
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
			if (gSprites) saveSprites(sprPath);
			if (gScr) saveScreens(scrPath);
			if (gReadBy) { FILE* rf = fopen(readsPath, "wb"); if (rf) { fwrite(gReadBy, sizeof(int32_t), 2 * gRomSize, rf); fclose(rf); } }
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
	if (gSprites) saveSprites(sprPath);
	if (gScr) saveScreens(scrPath);
	if (gReadBy) { FILE* rf = fopen(readsPath, "wb"); if (rf) { fwrite(gReadBy, sizeof(int32_t), 2 * gRomSize, rf); fclose(rf); } }
	fprintf(stderr, "done: %ld executed opcode addresses, %d crashed iterations discarded\n", total, crashes);
	core->deinit(core);
	return 0;
}
