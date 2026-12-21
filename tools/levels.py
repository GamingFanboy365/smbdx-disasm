"""Level data reader for Super Mario Bros. Deluxe (see docs/levels.md).

usage:
  levels.py ROM list [smb|lost]            one line per area
  levels.py ROM dump smb|lost INDEX        header, warps, objects and enemies
  levels.py ROM map smb|lost INDEX [--challenge] [--vs]
                                           the metatile map the game builds
  levels.py ROM check smb|lost INDEX DUMP [--challenge] [--vs]
                                           compare that map with WRAM banks 6-7
                                           of a tools/tracer/probe dump

INDEX is hex (an area number) or W-L (e.g. 1-1, or A-4 for the Lost Levels).

The map is built by replaying the game's own drawing routines (home bank
$3168-$3592 and $37C6-$38BC) step by step, including their quirks: a
count of 0 means 256 where the game uses a do-while loop, objects carry
on into the next screen when they run off the right edge, and so on.
"""
import os
import sys

BANK = 0x4000

# --- where things are ------------------------------------------------------

GAMES = {
    # area pointer table (dw addr, db bank per area), number of entries
    'smb': {'areas': (0x10, 0x6d02), 'count': 0x4a,
            # enemy list pointer tables (bank, addr, entries): first and second quest.
            # Areas past the end ($42-$49, the unused copies of the last You vs Boo
            # course) would read garbage pointers.
            'enemies': [(0x05, 0x5217, 0x42), (0x05, 0x6687, 0x3a)],
            'overlay': (0x12, 0x4b21), 'overlay_count': 0x3a},
    'lost': {'areas': (0x0d, 0x7bb7), 'count': 0x64,
             'enemies': [(0x12, 0x6b14, 0x64)],
             'overlay': None, 'overlay_count': 0},
}
METATILES = (0x12, 0x4000)       # 8 bytes per metatile: (attr, tile) x 4, TL TR BL BR
METATILE_COUNT = 0x9e
TEMPLATES = 0x3e9f               # home bank, object tile templates ($3E9F-$3EDE)
TEMPLATES_END = 0x3edf
VS_FIRST = 0x3a                  # smb areas $3A+ are You vs Boo courses (extra header byte)
TSHIFT = 0                       # how far this release moved the templates (see select)
SCORE_TARGETS = (0x11, 0x6f84)   # ChallengeScoreTargets: 3 bytes per level, points / 10

# Where the other releases keep the tables above, by tools/versions.py key.
# Anything not listed is where USA, Europe keeps it.  Taken from the .sym
# files that `make us1 us2 jp jp1` write.
MOVED = {
    'us1': {'score': (0x11, 0x6fdb)},
    'us2': {'score': (0x11, 0x6fdb), 'templates': 0x3eb8},
    'jp':  {'score': (0x11, 0x71d4), 'templates': 0x3eb2, 'areas': (0x10, 0x6cff),
            'enemies': [(0x05, 0x521d), (0x05, 0x668d)], 'lost_enemies': (0x12, 0x6b1c),
            'overlay': (0x12, 0x4b29), 'metatiles': 0x9f},
}
MOVED['jp1'] = dict(MOVED['jp'], templates=0x3ecb)
_BASE = None


def select(rom):
    """Point the tables at the ones of the release `rom` is (identified by
    its SHA-1; an unknown ROM is read as USA, Europe).  Returns the key."""
    global GAMES, SPECIALS, TEMPLATES, TEMPLATES_END, TSHIFT, SCORE_TARGETS, METATILE_COUNT, _BASE
    sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
    import versions
    if _BASE is None:
        _BASE = (GAMES, SPECIALS, TEMPLATES, TEMPLATES_END, SCORE_TARGETS, METATILE_COUNT)
    GAMES, SPECIALS, TEMPLATES, TEMPLATES_END, SCORE_TARGETS, METATILE_COUNT = _BASE
    key = (versions.identify(rom) or ('us',))[0]
    m = MOVED.get(key, {})
    TSHIFT = m.get('templates', TEMPLATES) - TEMPLATES
    TEMPLATES, TEMPLATES_END = TEMPLATES + TSHIFT, TEMPLATES_END + TSHIFT
    SPECIALS = [(n, a + TSHIFT, w) for n, a, w in SPECIALS]
    SCORE_TARGETS = m.get('score', SCORE_TARGETS)
    METATILE_COUNT = m.get('metatiles', METATILE_COUNT)   # Japan adds $9e
    g = {k: dict(v) for k, v in GAMES.items()}
    if 'areas' in m:
        g['smb']['areas'] = m['areas']
    if 'enemies' in m:
        g['smb']['enemies'] = [(b, a, n) for (b, a), (_, _, n) in zip(m['enemies'], g['smb']['enemies'])]
        g['smb']['overlay'] = m['overlay']
        b, a = m['lost_enemies']
        g['lost']['enemies'] = [(b, a, g['lost']['enemies'][0][2])]
    GAMES = g
    return key

# special objects ($80 | n): name, template address, what the parameter means
SPECIALS = [
    ('pipe',            0x3e9f, 'height'),   # 0
    ('cloud',           0x3eae, 'width'),    # 1
    ('bush',            0x3eb4, 'width'),    # 2
    ('hill',            0x3eb7, 'trim'),     # 3
    ('sideways_pipe',   0x3ea7, 'length'),   # 4
    ('pipe_joint',      0x3eab, 'height'),   # 5
    ('treetop',         0x3ec6, 'width'),    # 6
    ('enterable_pipe',  0x3ea3, 'height'),   # 7
    ('tall_tree',       0x3eca, None),       # 8
    ('short_tree',      0x3ecd, None),       # 9
    ('bill_blaster',    0x3ecf, None),       # 10
    ('pulley_rope',     0x3ed1, 'width'),    # 11
    ('mushroom_top',    0x3ed4, 'width'),    # 12
    ('mushroom_stem',   0x3ed7, None),       # 13
    ('castle_pillar',   0x3ed9, None),       # 14 Challenge castle end (overlay only)
    ('castle_door',     0x3edc, None),       # 15 Challenge castle end (overlay only)
]

# Names for the type byte of enemy-list entries (the game's object types).
ENEMY_NAMES = {
    0x02: 'red Koopa Troopa', 0x03: 'green Koopa Troopa', 0x04: 'Goomba',
    0x09: 'goal flag',
    0x0f: 'Fire Bar', 0x10: 'Fire Bar (reverse)', 0x11: 'long Fire Bar',
    0x12: 'long Fire Bar (reverse)', 0x13: 'fast Fire Bar', 0x14: 'fast Fire Bar (reverse)',
    0x15: 'fast long Fire Bar', 0x16: 'fast long Fire Bar (reverse)',
    0x17: 'Hammer Bro', 0x19: 'Piranha Plant', 0x1a: 'Bowser', 0x1c: 'Toad / Peach',
    0x1f: 'Podoboo', 0x22: 'flying Cheep-Cheep spawner', 0x24: 'Bullet Bill launcher',
    0x26: 'red Paratroopa (vertical)', 0x27: 'red Paratroopa (vertical)',
    0x29: 'green Paratroopa (hopping)', 0x2b: 'green Paratroopa (horizontal)',
    0x2c: 'Blooper', 0x2d: 'spring', 0x2e: 'Lakitu', 0x31: 'Buzzy Beetle',
    0x32: 'Bowser flame spawner', 0x33: 'water current', 0x34: 'Warp Zone text',
    0x36: 'Bullet Bill spawner', 0x37: 'maze check', 0x38: 'Cheep-Cheep spawner',
    0x39: 'camera trigger', 0x3a: 'camera trigger', 0x3b: 'camera trigger',
    0x3c: 'flagpole wall', 0x42: 'race countdown', 0x47: 'upside-down Piranha Plant',
    0x49: 'Koopa group', 0x4a: 'Goomba group', 0x4b: 'Koopa group', 0x4c: 'Goomba group',
    0x4d: 'high-jump spring', 0x4e: 'red Paratroopa pair', 0x4f: 'red Paratroopa trio',
    0x50: 'lift generator (up)', 0x51: 'lift generator (down)',
    0x52: 'castle lift generator (up)', 0x53: 'castle lift generator (down)',
    0x54: 'narrow lift generator (up)', 0x55: 'narrow lift generator (down)',
    0x56: 'elevator lift', 0x57: 'castle elevator lift', 0x64: 'narrow elevator lift',
    0x58: 'up-and-down lift', 0x59: 'side-to-side lift', 0x5a: 'lift that moves right when ridden',
    0x5b: 'falling lift', 0x5c: 'short up-and-down lift', 0x5d: 'short side-to-side lift',
    0x5e: 'short falling lift', 0x5f: 'short lift that moves right when ridden',
    0x60: 'balance lift (left)', 0x61: 'balance lift (right)',
    0x62: 'short balance lift (left)', 0x63: 'short balance lift (right)',
}

AREA_TYPES = {0: 'overground', 1: 'underground', 2: 'underwater', 3: 'treetops',
              4: 'castle', 5: 'bridge'}
WARP_MODES = {0: 'drop in', 1: 'rise from pipe', 2: 'climb in on vine'}
LOST_WORLDS = '123456789ABCD'


def off(bank, addr):
    return addr if bank == 0 else bank * BANK + addr - BANK


def word(rom, o):
    return rom[o] | rom[o + 1] << 8


def area_name(game, i):
    worlds = 8 if game == 'smb' else 13
    if i < worlds * 4:
        w = (LOST_WORLDS if game == 'lost' else '12345678')[i // 4]
        return '{}-{}'.format(w, i % 4 + 1)
    if game == 'smb' and i >= VS_FIRST:
        return 'vs-boo'
    return 'sub-area'


def parse_index(game, s):
    if '-' in s:
        w, l = s.upper().split('-')
        return LOST_WORLDS.index(w) * 4 + int(l) - 1
    return int(s, 16)


def area_location(rom, game, i):
    t = off(*GAMES[game]['areas'])
    return rom[t + 3 * i + 2], word(rom, t + 3 * i)


# --- area data --------------------------------------------------------------

class Area:
    """One area's data as stored in the ROM.

    header: last (screens - 1), fill metatile, flags (start row << 4 | type),
    and for You vs Boo courses one more byte (stored in wC3A2).
    warps: up to 4 records of 4 bytes, ended by $ff.
    screens: last lists of 3-byte objects, each ended by $ff."""

    def __init__(self, rom, start, vs=False):
        self.start = start
        p = start
        self.last, self.fill, self.flags = rom[p], rom[p + 1], rom[p + 2]
        p += 3
        self.vs_byte = None
        if vs:
            self.vs_byte = rom[p]
            p += 1
        self.warps = []
        while rom[p] != 0xff:
            self.warps.append(bytes(rom[p:p + 4]))
            p += 4
        self.screens = []
        objs = []
        remaining = self.last
        while True:
            p += 1
            c = rom[p]
            if c == 0xff:
                self.screens.append(objs)
                objs = []
                remaining = (remaining - 1) & 0xff
                if remaining == 0:
                    break
                continue
            objs.append(bytes(rom[p:p + 3]))
            p += 2
        self.end = p + 1

    @property
    def start_row(self):
        return self.flags >> 4

    @property
    def type(self):
        return self.flags & 0x0f


def read_area(rom, game, i):
    bank, addr = area_location(rom, game, i)
    return Area(rom, off(bank, addr), vs=(game == 'smb' and i >= VS_FIRST))


def warp_fields(w):
    return {'area': w[0], 'screen': w[1], 'x': w[2] & 0x0f, 'y': w[2] >> 4,
            'from_screen': w[3] >> 4, 'mode': w[3] & 0x0f}


def describe(cmd, pos, param):
    """Readable form of one object."""
    where = 'x={:x} y={:x}'.format(pos & 0x0f, pos >> 4)
    if cmd & 0x80:
        n = cmd & 0x7f
        name, _, what = SPECIALS[n] if n < len(SPECIALS) else ('special_{:02x}'.format(n), 0, 'param')
        return '{:<16} {}'.format(name, where) + (' {}={}'.format(what, param) if what else '')
    run = cmd & 0x3f
    kind = 'column' if cmd & 0x40 else 'row'
    return '{:<16} {} metatile=${:02x} count={}'.format(kind, where, param, run)


# --- the game's drawing routines --------------------------------------------

class Wram:
    """WRAM as the level routines see it: banks 6 and 7 at $D000-$DFFF.
    Writes that land anywhere else are kept in .stray."""

    def __init__(self):
        self.bank = {6: bytearray([3]) * 0x1000, 7: bytearray([3]) * 0x1000}
        self.svbk = 6
        self.stray = []

    def __setitem__(self, a, v):
        a &= 0xffff
        if 0xd000 <= a < 0xe000 and self.svbk in self.bank:
            self.bank[self.svbk][a - 0xd000] = v
        else:
            self.stray.append((self.svbk, a, v))

    def grid(self, screens):
        """rows x columns of metatiles for the first `screens` screens."""
        rows = []
        for r in range(16):
            row = []
            for s in range(screens):
                b = self.bank[6 + s // 16]
                row.extend(b[(s % 16) * 256 + r * 16:(s % 16) * 256 + r * 16 + 16])
            rows.append(row)
        return rows


class Drawer:
    """A literal port of the object routines; hl/de/b/c are 8/16-bit as on the CPU."""

    def __init__(self, rom, wram):
        self.rom, self.w = rom, wram
        self.screen = 0          # hFFA2
        self.row_pos = 0         # hFFA4

    def place(self, pos):                        # Call_3568
        self.row_pos = pos
        return (0xd000 + (self.screen & 0x0f) * 0x100 + pos) & 0xffff

    def down(self, hl, v):                       # Call_357c
        self.w[hl] = v
        return (hl + 0x10) & 0xffff

    @staticmethod
    def wrap(hl):                                # Call_3587
        return (hl + 0xf0) & 0xffff if hl & 0x0f == 0 else hl

    def right(self, hl, v):                      # ld [hli], a / call Call_3587
        self.w[hl] = v
        return self.wrap((hl + 1) & 0xffff)

    def special(self, n, pos, param):
        rom, t = self.rom, None
        hl = self.place(pos)
        if n in (0, 7):                          # Call_32cf / Call_3310: pipes
            t = SPECIALS[n][1]
            de = t
            b = 2
            while True:
                hl = self.down(hl, rom[de]); de += 1
                c = param
                while c != 0:
                    hl = self.down(hl, rom[de]); c = (c - 1) & 0xff
                b -= 1
                if b == 0:
                    return
                hl = self.wrap((hl + 1) & 0xffff)
                c = (0x10 - ((param + 1) & 0xff)) & 0xff
                c = ((c << 4) | (c >> 4)) & 0xff
                hl = (hl + (0xff00 | c)) & 0xffff
                de += 1
        if n == 4:                               # Call_3324: sideways pipe
            de = 0x3ea7 + TSHIFT
            b = 0
            while True:
                hl = self.down(hl, rom[de]); de += 1
                self.w[hl] = rom[de]; de += 1
                if param == b:
                    return
                b = (b + 1) & 0xff
                if b != 1:
                    de -= 2
                hl = self.wrap((hl + 0xfff0 + 1) & 0xffff)
        if n == 5:                               # Call_335a: pipe joint
            de = 0x3eab + TSHIFT
            b = param
            while True:
                hl = self.down(hl, rom[de]); b = (b - 1) & 0xff
                if b == 0:
                    break
            de += 1
            hl = self.down(hl, rom[de]); de += 1
            self.w[hl] = rom[de]
            return
        if n == 1:                               # Call_337a: cloud
            de = 0x3eae + TSHIFT
            hl = self.down(hl, rom[de]); de += 1
            self.w[hl] = rom[de]; de += 1
            hl = self.wrap((hl + 0xfff0 + 1) & 0xffff)
            b = param
            while True:
                for _ in range(2):
                    hl = self.down(hl, rom[de]); de += 1
                hl = self.wrap((hl + 0xffe0 + 1) & 0xffff)
                b = (b - 1) & 0xff
                if b == 0:
                    break
                de -= 2
            hl = self.down(hl, rom[de]); de += 1
            self.w[hl] = rom[de]
            return
        if n in (2, 12):                         # Call_33c0 bush / Call_351c mushroom top
            de = SPECIALS[n][1]
            hl = self.right(hl, rom[de]); de += 1
            b = param
            if n == 12:
                hl = self.right(hl, rom[de]); b = (b - 1) & 0xff
                if b == 0:
                    de += 1
                    self.w[hl] = rom[de]
                    return
            while True:
                hl = self.right(hl, rom[de]); b = (b - 1) & 0xff
                if b == 0:
                    break
            de += 1
            self.w[hl] = rom[de]
            return
        if n == 3:                               # Call_33e8: hill
            de = 0x3eb7 + TSHIFT
            if (pos >> 4) >= 0x0d:
                de += 3 * ((param + 1) & 0xff)
                b = (3 - param) & 0xff
                while True:
                    for _ in range(2):
                        hl = self.down(hl, rom[de]); de += 1
                    b = (b - 1) & 0xff
                    if b == 0:
                        return
                    de += 1
                    hl = self.wrap((hl + 0xffe0 + 1) & 0xffff)
            de += 3 * param
            b = (5 - param) & 0xff
            while True:
                for _ in range(3):
                    hl = self.down(hl, rom[de]); de += 1
                b = (b - 1) & 0xff
                if b == 0:
                    return
                hl = self.wrap((hl + 0xffd0 + 1) & 0xffff)
        if n == 6:                               # Call_345b: treetop
            depth = (0x0f - (pos >> 4)) & 0xff
            de = 0x3ec6 + TSHIFT
            hl = self.right(hl, rom[de]); de += 1
            b = param
            while True:
                hl = self.down(hl, rom[de]); de += 1
                c = depth
                while c != 0:
                    hl = self.down(hl, rom[de]); c = (c - 1) & 0xff
                hl = self.wrap((hl + 1) & 0xffff)
                c = (0x10 - ((depth + 1) & 0xff)) & 0xff
                c = ((c << 4) | (c >> 4)) & 0xff
                hl = (hl + (0xff00 | c)) & 0xffff
                b = (b - 1) & 0xff
                if b == 0:
                    break
                de -= 1
            de += 1
            self.w[hl] = rom[de]
            return
        if n in (8, 14, 15):                     # Call_34b0 and the overlay's 3-tall columns
            de = SPECIALS[n][1]
            for _ in range(3):
                hl = self.down(hl, rom[de]); de += 1
            return
        if n in (9, 10):                         # Call_34ca / Call_34e1
            de = SPECIALS[n][1]
            hl = self.down(hl, rom[de]); de += 1
            self.w[hl] = rom[de]
            return
        if n == 11:                              # Call_34f8: pulley rope
            de = 0x3ed1 + TSHIFT
            hl = self.right(hl, rom[de]); de += 1
            b = param
            while True:
                hl = self.right(hl, rom[de]); b = (b - 1) & 0xff
                if b == 0:
                    break
            de += 1
            self.w[hl] = rom[de]
            return
        if n == 13:                              # Call_3545: mushroom stem
            b = (0x0f - (pos >> 4)) & 0xff
            de = 0x3ed7 + TSHIFT
            hl = self.down(hl, rom[de]); de += 1
            while b != 0:
                hl = self.down(hl, rom[de]); b = (b - 1) & 0xff
            return
        raise ValueError('special object {:02x} has no routine'.format(n))


def build_map(rom, game, i, challenge=False, vs=False):
    """Replay the loader (Call_316b + Call_319e, then Call_37c6 in challenge
    mode).  Returns (rows, wram) where rows is 16 lists of metatile numbers."""
    area = read_area(rom, game, i)
    vs = vs or (game == 'smb' and i >= VS_FIRST)
    w = Wram()
    dr = Drawer(rom, w)
    screens = area.last + 1
    # bottom row of every screen is the fill metatile
    for s in range(screens):
        w.svbk = 6 + s // 16
        for x in range(16):
            w[0xd000 + (s % 16) * 0x100 + 0xf0 + x] = area.fill
    # objects
    w.svbk = 6
    dr.screen = 0
    for objs in area.screens:
        for cmd, pos, param in objs:
            draw_object(dr, cmd, pos, param, overlay=False)
        dr.screen += 1
        if dr.screen == 0x10:
            w.svbk += 1
    # markers in the top row (the game writes these after the objects)
    col = 2 if vs else 4
    for s in range(screens):
        w.svbk = 6 + s // 16
        base = 0xd000 + (s % 16) * 0x100 + col
        if challenge:
            for k, v in enumerate((0x71, 0x71, 0x71, 0x93)):
                w[base + k] = v
        else:
            w[base] = 0x70
    if challenge and game == 'smb':
        draw_overlay(rom, dr, i, area.last)
    return w.grid(screens), w


def draw_object(dr, cmd, pos, param, overlay):
    if cmd & 0x80:
        dr.special(cmd & 0x7f, pos, param)
        return
    hl = dr.place(pos)
    b = cmd & 0x3f
    if overlay and b == 0:
        b = 0x100                                # do-while loops in Call_37c6
    while b:
        hl = dr.down(hl, param) if cmd & 0x40 else dr.right(hl, param)
        b -= 1


def overlay_location(rom, i):
    g = GAMES['smb']
    if i >= g['overlay_count']:
        return None
    return off(g['overlay'][0], word(rom, off(*g['overlay']) + 2 * i))


def read_overlay(rom, i, last):
    """Challenge-mode additions: `last` screen lists of 3-byte objects."""
    p = overlay_location(rom, i)
    if p is None:
        return None, []
    screens, objs = [], []
    while len(screens) < last:
        if rom[p] == 0xff:
            screens.append(objs)
            objs = []
            p += 1
            continue
        objs.append(bytes(rom[p:p + 3]))
        p += 3
    return p, screens


def draw_overlay(rom, dr, i, last):
    end, screens = read_overlay(rom, i, last)
    dr.w.svbk = 6
    dr.screen = 0
    for objs in screens:
        for cmd, pos, param in objs:
            draw_object(dr, cmd, pos, param, overlay=True)
        dr.screen += 1
        if dr.screen == 0x10:
            dr.w.svbk = 7


# --- enemies ----------------------------------------------------------------

def enemy_list(rom, table, i):
    """Entries are three big-endian words: y (metatile row), x (metatile
    column across the whole area) and the object type; $ff ends the list."""
    bank, addr, count = table
    if i >= count:
        return None, None, []
    p = word(rom, off(bank, addr) + 2 * i)
    if not 0x4000 <= p < 0x8000:
        return None, None, []
    start = o = off(bank, p)
    out = []
    while rom[o] != 0xff:
        y = rom[o] << 8 | rom[o + 1]
        x = rom[o + 2] << 8 | rom[o + 3]
        t = rom[o + 4] << 8 | rom[o + 5]
        out.append((x, y, t))
        o += 6
    return start, o + 1, out


# --- regions for the progress tracker ---------------------------------------

def regions(rom):
    spans = []
    mt = off(*METATILES)
    spans.append((mt, mt + 8 * METATILE_COUNT, 'metatiles'))
    spans.append((TEMPLATES, TEMPLATES_END, 'object templates'))
    for game, g in GAMES.items():
        t = off(*g['areas'])
        spans.append((t, t + 3 * g['count'], game + ' area pointers'))
        for i in range(g['count']):
            a = read_area(rom, game, i)
            spans.append((a.start, a.end, '{} area {:02x}'.format(game, i)))
            for table in g['enemies']:
                s, e, _ = enemy_list(rom, table, i)
                if s is not None:
                    spans.append((s, e, '{} enemies {:02x}'.format(game, i)))
        for bank, addr, n in g['enemies']:
            t = off(bank, addr)
            spans.append((t, t + 2 * n, game + ' enemy pointers'))
        if g['overlay']:
            t = off(*g['overlay'])
            spans.append((t, t + 2 * g['overlay_count'], 'challenge overlay pointers'))
            for i in range(g['overlay_count']):
                a = read_area(rom, game, i)
                s = overlay_location(rom, i)
                e, _ = read_overlay(rom, i, a.last)
                spans.append((s, e, 'challenge overlay {:02x}'.format(i)))
    return spans


# --- command line -----------------------------------------------------------

def cmd_list(rom, games):
    for game in games:
        for i in range(GAMES[game]['count']):
            a = read_area(rom, game, i)
            bank, addr = area_location(rom, game, i)
            print('{} {:02x} {:<8} ${:02x}:{:04x} screens={:2d} type={:<11} fill=${:02x} warps={}'.format(
                game, i, area_name(game, i), bank, addr, a.last + 1,
                AREA_TYPES.get(a.type, str(a.type)), a.fill, len(a.warps)))


def cmd_dump(rom, game, i):
    a = read_area(rom, game, i)
    bank, addr = area_location(rom, game, i)
    print('; {} area ${:02x} ({}) at ${:02x}:{:04x}'.format(game, i, area_name(game, i), bank, addr))
    print('header   screens={} fill=${:02x} start_row={} type={} ({})'.format(
        a.last + 1, a.fill, a.start_row, a.type, AREA_TYPES.get(a.type, '?'))
          + ('' if a.vs_byte is None else ' vs_byte={}'.format(a.vs_byte)))
    for w in a.warps:
        f = warp_fields(w)
        print('warp     from_screen={from_screen} -> area=${area:02x} screen={screen} x={x} y={y} '
              'mode={mode}'.format(**f) + ' ({})'.format(WARP_MODES.get(f['mode'], '?')))
    for s, objs in enumerate(a.screens):
        print('screen {}'.format(s))
        for cmd, pos, param in objs:
            print('  {:<50} ; {:02x} {:02x} {:02x}'.format(describe(cmd, pos, param), cmd, pos, param))
    if game == 'smb' and overlay_location(rom, i) is not None:
        _, screens = read_overlay(rom, i, a.last)
        if any(screens):
            print('; challenge-mode overlay')
            for s, objs in enumerate(screens):
                for cmd, pos, param in objs:
                    print('  screen {:<2} {:<40} ; {:02x} {:02x} {:02x}'.format(
                        s, describe(cmd, pos, param), cmd, pos, param))
    for q, table in enumerate(GAMES[game]['enemies']):
        s, e, ents = enemy_list(rom, table, i)
        label = 'enemies' if len(GAMES[game]['enemies']) == 1 else ('enemies (first quest)', 'enemies (second quest)')[q]
        print('; {}'.format(label) + ('' if s is not None else ': no list'))
        for x, y, t in ents:
            print('  x={:3d} (screen {:2d} col {:x}) y={:2d} type=${:02x} {}'.format(
                x, x >> 4, x & 15, y, t, ENEMY_NAMES.get(t, '')).rstrip())


def cmd_map(rom, game, i, challenge, vs):
    rows, w = build_map(rom, game, i, challenge, vs)
    for r in rows:
        print(' '.join('{:02x}'.format(v) for v in r))
    if w.stray:
        print('; {} writes outside banks 6-7 $D000-$DFFF'.format(len(w.stray)))


def cmd_check(rom, game, i, dump, challenge, vs):
    d = open(dump, 'rb').read()
    rows, _ = build_map(rom, game, i, challenge, vs)
    screens = len(rows[0]) // 16
    bad = 0
    for r in range(16):
        for c in range(screens * 16):
            s = c // 16
            v = d[(6 + s // 16) * 0x1000 + (s % 16) * 256 + r * 16 + c % 16]
            if v != rows[r][c]:
                if bad < 10:
                    print('row {:x} col {:3d}: game ${:02x}, levels.py ${:02x}'.format(r, c, v, rows[r][c]))
                bad += 1
    print('{} {:02x}: {} of {} metatiles differ'.format(game, i, bad, 16 * 16 * screens))
    return bad


def main(argv):
    if len(argv) < 3:
        print(__doc__)
        return 1
    rom = open(argv[1], 'rb').read()
    select(rom)
    flags = [a for a in argv[3:] if a.startswith('--')]
    args = [a for a in argv[3:] if not a.startswith('--')]
    challenge, vs = '--challenge' in flags, '--vs' in flags
    cmd = argv[2]
    if cmd == 'list':
        cmd_list(rom, args or ['smb', 'lost'])
    elif cmd == 'dump':
        cmd_dump(rom, args[0], parse_index(args[0], args[1]))
    elif cmd == 'map':
        cmd_map(rom, args[0], parse_index(args[0], args[1]), challenge, vs)
    elif cmd == 'check':
        return 1 if cmd_check(rom, args[0], parse_index(args[0], args[1]), args[2], challenge, vs) else 0
    else:
        print(__doc__)
        return 1
    return 0


if __name__ == '__main__':
    sys.exit(main(sys.argv))
