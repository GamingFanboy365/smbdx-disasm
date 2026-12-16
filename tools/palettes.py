#!/usr/bin/env python3
"""CGB colour palette tables of Super Mario Bros. Deluxe (USA, Europe).

usage: python3 -I tools/palettes.py ROM list
       python3 -I tools/palettes.py ROM dump [LABEL | bank:addr]
       python3 -I tools/palettes.py ROM ranges [--all]
       python3 -I tools/palettes.py ROM areas

  list    every colour table (bank:addr, size, palettes, label, user), then
          the palette index / pointer tables that select from them
  dump    every palette of every table, or of one table (by label or by any
          bank:addr inside it): RGB555 words and 8-bit #rrggbb
  ranges  start end (exclusive) label as hex file offsets of the colour data;
          --all adds the index / pointer tables
  areas   palette set picked for every area of both games

regions(rom) returns [(start, end_exclusive, label)] of the colour data only
(the index / pointer tables are left out; index_regions() lists those).

Colours are little-endian RGB555 words: bits 0-4 red, 5-9 green, 10-14 blue.
A palette is 4 colours (8 bytes); LoadPalettes (00:0f28) copies 128 bytes,
8 BG palettes then 8 OBJ palettes.

Every entry below comes from the code that reads it; the count is the one the
code's index range or copy length implies (see docs/palettes.md).
"""
import sys

# (bank, addr, count, entry_size, label, note)
# entry_size: bytes per indexed entry (8 = one palette, 64 = a set of 8
# palettes, 128 = 8 BG + 8 OBJ palettes, 56 = 7 BG palettes, 2 or 4 = single
# colours). count * entry_size bytes are claimed as colour data.
TABLES = [
    (0x04, 0x4000, 16, 64, 'AreaBGPalettes',
     'LoadAreaPalettes: BG set = AreaPaletteIndexes/LostAreaPaletteIndexes[wArea] * 16; also RouletteCoursePalettes far pointers'),
    (0x04, 0x44e8, 16, 64, 'AreaObjPalettes',
     'LoadAreaObjPalettes: OBJ set, same index as the BG set'),
    (0x04, 0x66e2, 1, 64, 'CongratsPalettes',
     'StoreCongratsTargetPalettes: fade target (WRAM 7) of the Congratulations screen'),
    (0x09, 0x40f5, 2, 8, 'TitleObjPalettes',
     'LoadTitleScreen: OBJ palettes 0-1 (16-byte loop)'),
    (0x09, 0x50a7, 1, 64, 'RankingScreenPalettes',
     'LoadRankingScreen, LoadNameEntryScreen (LoadPalettes; its OBJ half is the code at 09:50e7)'),
    (0x09, 0x5364, 4, 2, 'NameEntryLetterColours',
     'name entry: BG palette 0 colour 1 = entry wNameEntryColour (0-3)'),
    (0x09, 0x5aa9, 1, 64, 'SuperPlayersTitlePalettes',
     'LoadSuperPlayersTitleGfx: 32 colours written straight to rBCPD'),
    (0x0a, 0x4000, 1, 128, 'AlbumPalettes',
     'Album page screen (AlbumScreen substate 0, LoadPalettes)'),
    (0x0a, 0x5bf9, 5, 8, 'AlbumCursorPalettes',
     'Album: OBJ palette 0, frame-counter cycle through AlbumCursorPalettePtrs'),
    (0x0a, 0x636f, 1, 64, 'AlbumPictureObjPalettes',
     'Album picture view: OBJ palettes'),
    (0x0a, 0x63af, 31, 64, 'AlbumPicturePalettes',
     'Album picture view: BG palettes 0-6 of picture wAlbumPicture (31 pictures); palette 7 always from picture 0 '
     '(0a:63e7). Pictures 0-4 are also the ending pictures (EndingPalettePtrs, 128-byte loads)'),
    (0x0a, 0x70cb, 1, 128, 'AlbumOverlayPalettes',
     'Album substate 9 (overlay map screen, AlbumLoadOverlayMap)'),
    (0x0a, 0x7316, 1, 128, 'AlbumMemoryPalettes',
     'Album substate 11 ("Mario\'s Memory" message page)'),
    (0x0b, 0x419a, 16, 8, 'PlayerPaletteColours',
     'LoadPlayerPalette/LoadStarPalette/LoadPowerUpFlashPalette: colours 1-3 of a palette chosen by '
     'PlayerPaletteOffsets/StarPaletteOffsets (2 Mario, 6 Luigi, 10 fire Mario, 14 fire Luigi, 0-7 star '
     'cycle; 8, 9, 11-13, 15 are unused $7de0 filler)'),
    (0x0b, 0x5365, 1, 8, 'BowserObjPalette',
     'LoadBowserPalette: OBJ palette 7'),
    (0x0b, 0x5672, 1, 64, 'VsCourseSelectBGPalettes',
     'VS course select (LoadPalettes)'),
    (0x0b, 0x56b2, 1, 64, 'VsCourseSelectObjPalettes',
     'VS course select (LoadPalettes OBJ half, then LoadObjPalettes)'),
    (0x0b, 0x5f7f, 4, 8, 'BooPalettes',
     'LoadBooPalette: OBJ palette 3 = Boo level 0-3 of the You vs Boo course'),
    (0x0b, 0x62b3, 4, 2, 'CycledPaletteColours',
     'CyclePaletteColour: BG palette 1 colour 1, step 0-3'),
    (0x0e, 0x5ad0, 1, 128, 'ChallengeMenuPalettes',
     'LoadChallengeMenu (LoadPalettes); RankingRecords reads its first 56 bytes. Lies inside the gfx region 0e:4000-7000'),
    (0x11, 0x5805, 1, 4, 'ChallengeMeterColours1',
     'SetChallengeMeterColours: BG palette 1 colours 1-2 (meter >= $2e)'),
    (0x11, 0x5809, 1, 4, 'ChallengeMeterColours2',
     'SetChallengeMeterColours (meter >= $5b)'),
    (0x11, 0x580d, 1, 4, 'ChallengeMeterColours3',
     'SetChallengeMeterColours (meter >= $88)'),
    (0x11, 0x5c40, 1, 128, 'WorldMapPalettes',
     'LoadWorldMapScreen, LoadLevelSelect'),
    (0x13, 0x511c, 1, 128, 'VsMarioLosesPalettes',
     'LoadVsResultScreen via VsResultPalettePtrs: wVsResultSide 1, wVsOutcome 0 ("Mario Loses!"); '
     'first 128 bytes of an S-CG-CAD palette file (13:511c-533c)'),
    (0x13, 0x551c, 1, 128, 'VsMarioWinsPalettes',
     'VS result: side 1, outcome 1 ("Mario Wins!"); S-CG-CAD file 13:551c-573c'),
    (0x13, 0x591c, 1, 128, 'VsDrawPalettes',
     'VS result: outcome 2 and 3, both sides (draw / time up); S-CG-CAD file 13:591c-5b3c'),
    (0x13, 0x5d1c, 1, 128, 'VsLuigiLosesPalettes',
     'VS result: side 0, outcome 0 ("Luigi Loses!"); S-CG-CAD file 13:5d1c-5f3c'),
    (0x13, 0x611c, 1, 128, 'VsLuigiWinsPalettes',
     'VS result: side 0, outcome 1 ("Luigi Wins!"); S-CG-CAD file 13:611c-633c'),
    (0x14, 0x4037, 1, 128, 'ToyBoxPalettes',
     'Toy Box menu (LoadPalettes)'),
    (0x14, 0x42f3, 1, 128, 'FortunePalettes',
     'Toy Box fortune screen (LoadPalettes); BG palette 2 colours 1-3 rotate while shuffling'),
    (0x14, 0x4694, 3, 56, 'FortuneResultPalettes',
     'fortune result: BG palettes 0-6 via FortunePalettePtrs[result 0-4]'),
    (0x14, 0x4b7d, 1, 128, 'RoulettePalettes',
     'Toy Box course roulette (LoadPalettes): BG all black, OBJ = start of an S-CG-CAD palette file'),
    (0x14, 0x5317, 1, 128, 'CalendarPalettes',
     'Calendar screen (LoadPalettes)'),
    (0x14, 0x633c, 1, 128, 'CalendarMemoPalettes',
     'Calendar memo page (128-byte CopyBytes)'),
    (0x14, 0x6af6, 1, 128, 'RankingTablePalettes',
     'Ranking table (128-byte CopyBytes)'),
    (0x14, 0x7447, 4, 4, 'ScoreGaugeColours',
     'RankingRecordsDrawScoreGauge: BG palette 1 colours 1-2 by total score'),
    (0x15, 0x4e21, 1, 128, 'MessageEntryPalettes',
     'message entry keyboard screen (LoadPalettes)'),
    (0x15, 0x636a, 1, 128, 'MysteryRoomPalettes',
     'Mystery Room (LoadPalettes)'),
    (0x15, 0x6984, 1, 128, 'MysteryRoomItemPalettes',
     'Mystery Room item preview (LoadPalettes)'),
    (0x15, 0x6a04, 4, 56, 'CustomOpeningPalettes',
     'BG palettes 0-6 via CustomOpeningPalettePtrs: Mystery Room item 7 design 0-3, LoadCustomOpeningScreen wCustomOpening 1-4'),
    (0x18, 0x7750, 4, 64, 'TitlePaletteSets',
     'title: set wTitlePaletteSet (0-3) -> BG, whole set or palette wTitlePaletteIndex (0-5); set 0 (+1) is the fade target'),
    (0x18, 0x7850, 1, 64, 'OpeningLogoPalettes',
     'LoadOpeningLogo (LoadPalettes; its OBJ half is tilemap bytes at 18:7890)'),
    (0x19, 0x75a0, 1, 128, 'MainMenuPalettes',
     'LoadMainMenu (LoadPalettes)'),
    (0x19, 0x7620, 1, 64, 'FileSelectPalettes',
     'LoadFileSelect (LoadPalettes; its OBJ half is tilemap bytes at 19:7660)'),
    (0x1a, 0x75a0, 1, 128, 'ChallengeResultsPalettes',
     'LoadChallengeResultsScreen, levels x-1 to x-3'),
    (0x1a, 0x7620, 1, 128, 'ChallengeResultsCastlePalettes',
     'LoadChallengeResultsScreen, x-4 levels'),
    (0x1b, 0x72d0, 1, 128, 'RankingTradePalettes',
     'LoadRankingTrade (LoadPalettes)'),
    (0x1c, 0x75a0, 1, 64, 'ChallengeMissPalettes',
     'ChallengeMissScreen BG (LoadPalettes from 1c:75a0; the OBJ half is YoshiHatchPalettes)'),
    (0x1c, 0x75e0, 1, 64, 'YoshiHatchPalettes',
     'YoshiHatchScreen BG (LoadPalettes from 1c:75e0; its OBJ half is gfx at 1c:7620); OBJ palettes of the Miss screen'),
    (0x20, 0x7b40, 2, 128, 'EndingTargetPalettes',
     'EndingScene: wPlayerCharacter * 128, loaded into WRAM 7 as the fade target'),
]

# Tables that select palettes (indexes, offsets, pointers) but hold no colours.
# (bank, addr, size in bytes, label, note)
INDEX_TABLES = [
    (0x04, 0x4400, 0x42, 'AreaPaletteIndexes',
     'Super Mario Bros.: per area $00-$41, set * 4 (x 16 = offset into AreaBGPalettes/AreaObjPalettes)'),
    (0x04, 0x4442, 0x64, 'LostAreaPaletteIndexes',
     'For Super Players: per area $00-$63, same encoding'),
    (0x06, 0x59de, 0x0f, 'EndingPalettePtrs',
     'far pointers (dw addr, db bank) per wEndingType 1-5 -> AlbumPicturePalettes pictures 0-4, 128-byte loads'),
    (0x0a, 0x5c21, 0x10, 'AlbumCursorPalettePtrs',
     '8 pointers into AlbumCursorPalettes, (hFrameCounter >> 1) & $0e'),
    (0x0b, 0x421a, 0x04, 'PlayerPaletteOffsets',
     'Mario, fire Mario, Luigi, fire Luigi: byte offset of colour 1 in PlayerPaletteColours'),
    (0x0b, 0x42e4, 0x08, 'StarPaletteOffsets',
     'star cycle steps 0-3 (Mario), 4-7 (Luigi); fire players run on into PowerUpFlashOffsets'),
    (0x0b, 0x42ec, 0x08, 'PowerUpFlashOffsets',
     'fire-flower flash steps (Mario 0-3, Luigi 4-7); also the fire half of the star cycle'),
    (0x13, 0x402c, 0x10, 'VsResultPalettePtrs',
     '8 pointers, index VsResultSideOffsets[wVsResultSide ^ 1] (0 or 8) + wVsOutcome * 2, into the bank $13 VS result palettes'),
    (0x14, 0x473c, 0x0a, 'FortunePalettePtrs',
     'pointers per fortune result 0-4 into FortuneResultPalettes'),
    (0x14, 0x5202, 0x60, 'RouletteCoursePalettes',
     'far pointers per course (world * 4 + level) into AreaBGPalettes (bank $04)'),
    (0x14, 0x5e03, 0x0a, 'CalendarStampPalettes',
     'BG attribute palette number per calendar stamp 0-9 (not colours)'),
    (0x15, 0x6ae4, 0x08, 'CustomOpeningPalettePtrs',
     'pointers per opening design 0-3 into CustomOpeningPalettes'),
]

# Area naming for the 'areas' command (see docs/levels.md).
SMB_AREA_COUNT = 0x42      # entries in AreaPaletteIndexes (areas $42-$49 read past it)
LOST_AREA_COUNT = 0x64
_LOST_WORLDS = '123456789ABCD'


def off(bank, addr):
    return addr if bank == 0 else bank * 0x4000 + (addr - 0x4000)


def table_size(t):
    return t[2] * t[3]


def regions(rom=None):
    """[(start, end_exclusive, label)] file offsets of every palette colour range."""
    out = [(off(b, a), off(b, a) + n * s, label) for b, a, n, s, label, _ in TABLES]
    return sorted(out)


def index_regions(rom=None):
    return sorted((off(b, a), off(b, a) + n, label) for b, a, n, label, _ in INDEX_TABLES)


def colour(rom, o):
    return rom[o] | rom[o + 1] << 8


def rgb8(c):
    r, g, b = c & 31, c >> 5 & 31, c >> 10 & 31
    return '#%02x%02x%02x' % tuple(v << 3 | v >> 2 for v in (r, g, b))


def find_table(spec):
    for t in TABLES:
        if t[4].lower() == spec.lower():
            return t
    if ':' in spec:
        b, a = spec.split(':')
        o = off(int(b, 16), int(a.lstrip('$'), 16))
        for t in TABLES:
            s = off(t[0], t[1])
            if s <= o < s + table_size(t):
                return t
    return None


def cmd_list(rom):
    total = 0
    print('%-8s %6s %5s  %-31s %s' % ('bank:addr', 'bytes', 'pals', 'label', 'user'))
    for b, a, n, s, label, note in TABLES:
        size = n * s
        total += size
        pals = '%d' % (size // 8) if s % 8 == 0 else '%dc' % (size // 2)
        print('%02x:%04x %6d %5s  %-31s %s' % (b, a, size, pals, label, note))
    print('%d tables, %d bytes of colours ("c" = loose colours, not whole palettes)' % (len(TABLES), total))
    print()
    print('palette index / pointer tables (no colours):')
    for b, a, n, label, note in INDEX_TABLES:
        print('%02x:%04x %6d        %-31s %s' % (b, a, n, label, note))


def dump_table(rom, t):
    b, a, n, s, label, note = t
    o = off(b, a)
    print('%s  %02x:%04x  %d bytes  (%s)' % (label, b, a, n * s, note))
    if s % 8 == 0:
        per = s // 8
        for i in range(n * per):
            p = o + i * 8
            cols = [colour(rom, p + 2 * k) for k in range(4)]
            j = i % per
            if s == 128:      # 8 BG then 8 OBJ palettes, as LoadPalettes copies them
                j = ('BG%d' if j < 8 else 'OBJ%d') % (j % 8)
            if per == 1:
                idx = '%d' % i
            elif n > 1:
                idx = '%d.%s' % (i // per, j)
            else:
                idx = '%s' % j
            print('  %-6s %02x:%04x  %s   %s' % (idx, b, a + i * 8, ' '.join('%04x' % c for c in cols),
                                             ' '.join(rgb8(c) for c in cols)))
    else:
        per = s // 2
        for i in range(n):
            p = o + i * s
            cols = [colour(rom, p + 2 * k) for k in range(per)]
            print('  %-6d %02x:%04x  %s   %s' % (i, b, a + i * s, ' '.join('%04x' % c for c in cols),
                                             ' '.join(rgb8(c) for c in cols)))
    print()


def cmd_dump(rom, spec=None):
    if spec is None:
        for t in TABLES:
            dump_table(rom, t)
        return
    t = find_table(spec)
    if t is None:
        sys.exit('no palette table %s' % spec)
    dump_table(rom, t)


def cmd_ranges(rom, all_=False):
    rs = regions(rom)
    if all_:
        rs = sorted(rs + index_regions(rom))
    for s, e, label in rs:
        print('%06x %06x %s' % (s, e, label))


def area_name(lost, area):
    if area < 0x20:
        return '%s-%d' % (_LOST_WORLDS[area // 4], area % 4 + 1)
    if lost:
        if area < 0x34:
            return '%s-%d' % (_LOST_WORLDS[area // 4], area % 4 + 1)
        return {0x62: 'pipe intro', 0x63: 'exit room'}.get(area, 'sub-area')
    if area == 0x20:
        return 'test level'
    if area < 0x34:
        return 'bonus / warp room'
    if area == 0x34:
        return 'pipe intro'
    if area < 0x3a:
        return 'exit room / 8-4 part'
    return 'VS course'


def cmd_areas(rom):
    for lost, (b, a, n, label, _) in ((0, INDEX_TABLES[0]), (1, INDEX_TABLES[1])):
        print('%s (%s, %02x:%04x):' % ('For Super Players' if lost else 'Super Mario Bros.', label, b, a))
        o = off(b, a)
        for area in range(n):
            v = rom[o + area]
            print('  area $%02x %-20s index $%02x  set %2d  BG 04:%04x  OBJ 04:%04x' % (
                area, area_name(lost, area), v, v // 4, 0x4000 + v * 16, 0x44e8 + v * 16))
        print()


def main(argv):
    if len(argv) < 3:
        sys.exit(__doc__)
    with open(argv[1], 'rb') as f:
        rom = f.read()
    cmd = argv[2]
    if cmd == 'list':
        cmd_list(rom)
    elif cmd == 'dump':
        cmd_dump(rom, argv[3] if len(argv) > 3 else None)
    elif cmd == 'ranges':
        cmd_ranges(rom, '--all' in argv[3:])
    elif cmd == 'areas':
        cmd_areas(rom)
    else:
        sys.exit(__doc__)


if __name__ == '__main__':
    main(sys.argv)
