"""On-screen text reader for Super Mario Bros. Deluxe (see text.md).

usage:
  text.py ROM dump      every text block: location, format, decoded text
  text.py ROM ranges    the ROM byte ranges decoded, one per line:
                        start end (file offsets, hex, end exclusive) label

ROM may be the original or either Japanese release (recognised by the
header's destination code), whose text sits elsewhere and adds kana fonts.

The game has no single text engine. Text is stored as BG tile numbers, so
the "encoding" is whatever font tileset the screen has loaded, and the same
byte can be a different character on another screen. Each block below names
the font it is drawn with. The formats are:

  strips    tile strip lists for DrawVRAMStrips (home $14aa): records of
            VRAM address (hi, lo), mode << 6 | length, then (attr, tile)
            pairs (modes 0 and 2) or one pair (modes 1 and 3); a 0 ends it
  tiles     plain tile numbers, `width` per line
  pairs     (attr, tile) pairs, `width` per line
  screen    a CopyScreenTilemap / ExpandScreenTilemap screen: 18 rows of
            20 tiles, then 18 rows of 20 attributes (attr bit 3 = VRAM bank)
  screen32  18 rows of 32 tiles, no attributes (the CGB-only screen)
  credits   staff roll lines, 20 tiles each
  fortune   Toy Box fortune cards: 2 lines, each a mark row above a text row,
            18 tiles per row
  message   108-byte messages: 3 lines of 18 (character, mark) byte pairs
  keyboard  message-entry keyboard: 7 rows of 32 key characters
"""
import re
import sys
import unicodedata

BANK = 0x4000


def off(bank, addr):
    return addr if bank == 0 else bank * BANK + (addr - BANK)


def loc(o):
    b = o // BANK
    return '{:02x}:{:04x}'.format(b, o if b == 0 else BANK + o % BANK)


# --- fonts -------------------------------------------------------------------
# A font maps a tile number (or message byte) to text. Tiles a font does not
# know print as '·' (frames, pictures and other non-text tiles).

DIGITS = '0123456789'
UPPER = 'ABCDEFGHIJKLMNOPQRSTUVWXYZ'
LOWER = 'abcdefghijklmnopqrstuvwxyz'


def run(start, chars):
    return {start + i: c for i, c in enumerate(chars)}


def font(*parts):
    f = {}
    for p in parts:
        f.update(p)
    return f


# The main font: 0-9 at $d0, A-Z at $da, blank $f4. It is in the level
# tileset (bank $01, also used by the continue/save, game-over and link-error
# screens), in VRAM bank 1 of the file-select tilesets ($17, $19), in the
# ranking tileset ($1b, also copied to bank $31) and in the world-map tileset
# ($0e, also $1a). Only the punctuation around it differs.
MAIN = font(run(0xd0, DIGITS + UPPER), {0xf4: ' ', 0xf5: ' ', 0xf6: ' ', 0xf7: ' ',
                                         0xf8: '-', 0xf9: '×'})
# ($f4-$f7 are solid tiles in colours 0-3; screens use one of them as blank)
F_LEVEL = font(MAIN, {0xca: '▶', 0xcc: '?', 0xcd: '★', 0xce: '.', 0xcf: "'",
                      0xfb: '!', 0xfc: ','})
F_RANK = font(MAIN, {0xc9: ',', 0xca: '□', 0xcb: '←', 0xcc: '▶', 0xcd: '★',
                     0xce: '.', 0xcf: "'", 0xfa: '♥', 0xfb: '!', 0xfc: '/',
                     0xfd: '_', 0xfe: '×'})
F_RANK31 = font(F_RANK, {0xfe: '?'})            # bank $31 copy: $fe is '?'
F_MAP = font(MAIN, {0xf5: ' ', 0xfb: '!', 0xfc: '/', 0xfd: '★', 0xfe: '×'})
# Pause window letters, VRAM bank 1 of the level tileset (only the letters
# the window needs).
F_PAUSE = font(run(0x50, DIGITS), {0x5a: 'A', 0x5b: 'C', 0x5c: 'D', 0x5d: 'E',
                                   0x5e: 'I', 0x5f: 'L', 0x69: '/', 0x6a: 'N',
                                   0x6b: 'O', 0x6c: 'R', 0x6d: 'S', 0x6e: 'T',
                                   0x6f: 'U', 0x7a: 'V', 0x7b: 'W', 0x7c: 'Y',
                                   0x7d: '-', 0xfa: ' ', 0xf4: ' '})
# VRAM bank 1 of the ranking tileset $1b: the main font moved down by $50,
# plus lower case at $d0.
F_LOWER = font(run(0x80, DIGITS + UPPER), {0xa4: ' ', 0xa8: '-', 0xa9: '×',
               0xaa: '♥', 0xab: '!', 0xac: '/', 0xad: '_'}, run(0xd0, LOWER))
# Staff roll (CongratsTiles, 04:52e2, loaded at $8800). $a9-$be are the big
# two-row title letters, $c0-$ff the Nintendo logo.
F_CREDITS = font(run(0x80, DIGITS + UPPER), {0xa4: '*', 0xa5: '-', 0xa6: '.',
                 0xa8: '!', 0xbf: ' '}, {t: '▒' for t in range(0xa9, 0xbf)},
                 {t: '▓' for t in range(0xc0, 0x100)})
# CGB-only screen (tiles 1b:7750 at $8800): same letters as F_LOWER's upper
# case, plus bold logo letters.
F_CGB = font(run(0x80, DIGITS + UPPER), {0xa4: '!', 0xa5: '×', 0xa6: '-',
             0xa7: '.', 0xa8: "'", 0xa9: '★', 0xaa: ' ', 0xac: '®'},
             run(0xb0, 'GAMEBOYSUPERMARI'), {0xc0: '™', 0xc1: ''},
             run(0xc7, 'OBTHESDELX'))
# Small font in the You vs Boo / VS course-select tileset $17.
F_SMALL = font(run(0xe0, 'RASGOHSTYN?E▶'), {0xc0: ' ', 0xd3: '|', 0xf4: ' '})
# Toy Box fortunes (tileset bank $23 at $8000).
F_FORTUNE = font(run(0xc0, UPPER + LOWER[:25]), {0xf3: '&', 0xf4: '·', 0xf5: ',',
                 0xf6: '.', 0xf7: '?', 0xf8: '!', 0xf9: 'z', 0xfa: '-',
                 0xfb: "'", 0xfc: '"', 0xfd: ':', 0xfe: ';', 0xff: '&',
                 0x1d: ' '})

# Message font (bank $25, $4800 + (byte ^ $80) * 16): user messages, Album
# captions and calendar memos. Byte $00 is blank.
F_MSG = font(
    {0: ' '}, run(0x01, DIGITS), run(0x0b, UPPER), run(0x25, LOWER),
    run(0x3f, 'あいうえおかきくけこさしすせそたちつてとなにぬねのはひふへほ'
              'まみむめもやゆよらりるれろわをんぁぃぅぇぉっゃゅょ'),
    run(0x76, 'アイウエオカキクケコサシスセソタチツテトナニヌネノハヒフヘホ'
              'マミムメモヤユヨラリルレロワヲンァィゥェォッャュョ'),
    run(0xad, '+-×÷=%&αβ↑↓←→@_☺/~✉♪♥年月日$¥€’”!?;:,.'),
    run(0xd0, '・‥「」。、()<>〜♩♫mL'),
    # keyboard-only keys: mark keys and commands
    # (MessageEntryKeyFlags: mark keys $e6-$ed; bit 7 = command key, low
    # nibble = command: 0 charset, 1 melody mark on the previous note,
    # 2 new line, 3 cursor right, 4 end, 5 clear)
    {0xe6: '[´]', 0xe8: '[¨]', 0xea: '[゛]', 0xec: '[゜]', 0xf3: '[charset]',
     0xf4: '[clear]', 0xf5: '[♯]', 0xf6: '[↑]', 0xf7: '[↓]', 0xf8: '[♯↑]',
     0xf9: '[♯↓]', 0xfb: '[newline]', 0xfc: '[right]', 0xfd: '[end]',
     0xfe: '[end]'})
# Second byte of a message pair: a mark drawn above the character. The
# entry screen stores the mark key + 1.
# Melody notes (A-G) take the melody keys themselves ($f5-$f9) as marks.
MSG_MARKS = {0xe7: '\u0301', 0xe9: '\u0308', 0xeb: '\u3099', 0xed: '\u309a',
             0xf5: '♯', 0xf6: '↑', 0xf7: '↓', 0xf8: '♯↑', 0xf9: '♯↓'}


def text(f, data):
    return ''.join(f.get(b, '·') for b in data)


# --- where things are ----------------------------------------------------------

# Strip lists: (bank, addr, font, label). Several lists have later entry
# points that skip their first records; only the full lists are listed.
STRIPS = [
    # Castle endings (table at 03:52f1, lengths 03:5315, first entry per
    # world and player 03:5339): three messages, one after another.
    (0x03, 0x513e, F_LEVEL, 'castle ending, Luigi, worlds 1-7: line 1'),
    (0x03, 0x5162, F_LEVEL, 'castle ending, Luigi, world 8: line 1'),
    (0x03, 0x5186, F_LEVEL, 'castle ending, Mario, worlds 1-7: line 1'),
    (0x03, 0x51aa, F_LEVEL, 'castle ending, worlds 1-7: line 2'),
    (0x03, 0x51d4, F_LEVEL, 'castle ending, worlds 1-7: line 3'),
    (0x03, 0x51fc, F_LEVEL, 'castle ending, world 8 (second quest, Lost Levels): line 1'),
    (0x03, 0x521c, F_LEVEL, 'castle ending, world 8 (second quest, Lost Levels): line 2'),
    (0x03, 0x523a, F_LEVEL, 'castle ending, world 8 (second quest, Lost Levels): line 3'),
    (0x03, 0x525e, F_LEVEL, 'castle ending, Mario, world 8: line 1'),
    (0x03, 0x5282, F_LEVEL, 'castle ending, world 8 (first quest): line 2'),
    (0x03, 0x52ac, F_LEVEL, 'castle ending, world 8 (first quest): line 3'),
    (0x04, 0x4e10, F_PAUSE, 'ChallengePauseStrips'),
    (0x04, 0x4f2f, F_PAUSE, 'PauseMenuAfterSaveStrips'),
    (0x06, 0x4a79, F_LEVEL, 'LinkErrorScreenStrips'),
    (0x06, 0x5623, F_LOWER, 'ranking trade (IR) prompt'),
    (0x06, 0x58fc, F_LEVEL, 'unreferenced strip'),
    (0x08, 0x62be, F_LEVEL, 'Warp Zone message'),
    (0x08, 0x62ed, F_LEVEL, 'Warp Zone message (two columns right; first Lost Levels Warp Zone)'),
    (0x09, 0x4647, F_LEVEL, 'GAME OVER (strip list 1)'),
    (0x09, 0x47bc, F_LEVEL, 'TIME UP'),
    (0x0b, 0x5e52, F_SMALL, 'BooResetDialogStrips'),
    (0x11, 0x4000, F_LEVEL, 'ContinueQuestionStrips (strip list 10)'),
    (0x11, 0x410c, F_LEVEL, 'SaveQuestionStrips'),
    (0x11, 0x45a3, F_LEVEL, 'file label template (BuildFileLevelStrip)'),
    (0x11, 0x46e5, F_LEVEL, 'file select copy/clear menu (strip lists 9 and 4)'),
    (0x11, 0x470a, F_LEVEL, 'file select copy chosen (strip list 5)'),
    (0x11, 0x471d, F_LEVEL, 'file select clear chosen (strip list 6)'),
    (0x11, 0x4732, F_LEVEL, 'file select erase question (strip lists 8 and 7)'),
    (0x11, 0x6702, F_MAP, 'Challenge results: heading'),
    (0x11, 0x673e, F_MAP, 'Challenge results: red coins'),
    (0x11, 0x677a, F_MAP, 'Challenge results: none'),
    (0x11, 0x6788, F_MAP, 'Challenge results: score'),
    (0x11, 0x6ea0, F_MAP, 'LevelSelectStrips'),
]

# Plain tile strings: (bank, addr, length, width, font, label)
TILES = [
    (0x09, 0x52fe, 0x60, 16, F_RANK, 'name entry: character under each cursor position'),
    (0x11, 0x464a, 4, 4, F_LEVEL, 'file label "new" (AppendFileNewLabel)'),
    (0x14, 0x6e0c, 18, 18, F_RANK31, 'ranking table save prompt (RankingTableDrawSavePrompt)'),
]

# (attr, tile) pairs: (bank, addr, count, width, font, label)
PAIRS = [
    (0x07, 0x58ed, 60, 6, F_RANK, 'DefaultRankingTable: the 10 default names'),
]

# Screens: (bank, addr, font for VRAM bank 0, font for VRAM bank 1, label)
SCREENS = [(0x0e, 0x5800, F_MAP, F_MAP, 'Challenge level grid')]
SCREENS += [(0x0e, 0x5b50 + i * 0x2d0, F_MAP, F_MAP, 'world map {}'.format(i + 1))
            for i in range(8)]
SCREENS += [
    (0x0f, 0x5800, F_LEVEL, F_PAUSE, 'pause window'),
    (0x0f, 0x5ad0, F_LEVEL, F_PAUSE, 'Challenge pause window'),
    (0x09, 0x4daf, F_RANK, F_LOWER, 'name entry screen'),
    (0x19, 0x72d0, {}, F_LEVEL, 'file select screen'),
    (0x1a, 0x7000, F_MAP, F_MAP, 'Challenge results screen'),
    (0x1a, 0x72d0, F_MAP, F_MAP, 'Challenge results screen (castle)'),
]
SCREENS32 = [(0x1b, 0x7d50, F_CGB, 'CGB-only screen')]

CREDITS = (0x04, 0x5ae2, 64)                    # CongratsTextLines, 64 lines
FORTUNES = [(0x31, a) for a in (0x5800, 0x5ec0, 0x6580, 0x6c40, 0x7300)]
FORTUNE_NAMES = ['result 0 (best)', 'result 1', 'result 2', 'result 3', 'result 4 (worst)']
MESSAGES = (0x0b, 0x62f0, 44)                   # SRAMDefaultTable
KEYBOARDS = [(0x15, a, n) for a, n in ((0x4719, 'Latin'), (0x48d9, 'symbols'),
                                       (0x4a99, 'hiragana'), (0x4c59, 'katakana'))]
BOTTOM_KEYS = (0x15, 0x51c9, 20)                # MessageEntryBottomKeys


# --- the Japanese releases ---------------------------------------------------------
# Japan (NP) and Japan (Rev 1) keep most of the strips and screens above (in
# English) but at other addresses, given here as base address -> Japanese
# address in the same bank.  Rev 1 only moves the home bank, so both use it.
# The save question is gone (the continue screen offers SAVE instead).
JP_AT = {
    (0x03, 0x513e): 0x5204,
    (0x03, 0x5162): 0x5228,
    (0x03, 0x5186): 0x524c,
    (0x03, 0x51aa): 0x5270,
    (0x03, 0x51d4): 0x529a,
    (0x03, 0x51fc): 0x52c2,
    (0x03, 0x521c): 0x52e2,
    (0x03, 0x523a): 0x5300,
    (0x03, 0x525e): 0x5324,
    (0x03, 0x5282): 0x5348,
    (0x03, 0x52ac): 0x5372,
    (0x04, 0x4e10): 0x4e59,
    (0x04, 0x4f2f): 0x4fed,
    (0x06, 0x4a79): 0x4bc2,
    (0x06, 0x5623): 0x576c,
    (0x06, 0x58fc): 0x5a44,
    (0x08, 0x62be): 0x633a,
    (0x08, 0x62ed): 0x6369,
    (0x09, 0x4647): 0x4647,
    (0x09, 0x47bc): 0x47bf,
    (0x0b, 0x5e52): 0x5ef7,
    (0x11, 0x4000): 0x4000,
    (0x11, 0x45a3): 0x46af,
    (0x11, 0x46e5): 0x47f1,
    (0x11, 0x470a): 0x4816,
    (0x11, 0x471d): 0x4829,
    (0x11, 0x4732): 0x483e,
    (0x11, 0x6702): 0x68b1,
    (0x11, 0x673e): 0x68ed,
    (0x11, 0x677a): 0x6929,
    (0x11, 0x6788): 0x6937,
    (0x11, 0x6ea0): 0x70f3,
    (0x09, 0x52fe): 0x530b,
    (0x11, 0x464a): 0x4756,
    (0x14, 0x6e0c): 0x6f79,
    (0x07, 0x58ed): 0x5924,
    (0x0e, 0x5800): 0x5800,
    (0x0e, 0x5b50): 0x5b50,
    (0x0e, 0x5e20): 0x5e20,
    (0x0e, 0x60f0): 0x60f0,
    (0x0e, 0x63c0): 0x63c0,
    (0x0e, 0x6690): 0x6690,
    (0x0e, 0x6960): 0x6960,
    (0x0e, 0x6c30): 0x6c30,
    (0x0e, 0x6f00): 0x6f00,
    (0x0f, 0x5800): 0x5800,
    (0x0f, 0x5ad0): 0x5ad0,
    (0x09, 0x4daf): 0x4dbc,
    (0x19, 0x72d0): 0x72d0,
    (0x1a, 0x7000): 0x7000,
    (0x1a, 0x72d0): 0x72d0,
    (0x1b, 0x7d50): 0x7d50,
    (0x04, 0x5ae2): 0x5b9e,
    (0x0b, 0x62f0): 0x637d,
    (0x15, 0x51c9): 0x52b7,
    (0x15, 0x4719): 0x47df,
    (0x15, 0x48d9): 0x499f,
    (0x15, 0x4a99): 0x4b5f,
    (0x15, 0x4c59): 0x4d1f,
}

# The fortune font of the Japanese releases (bank $23 tiles; the cards use
# the $8800 tile mode, so $00-$7f are the tiles at $9000).  Hiragana from
# $c0 in the usual order, katakana and a few letters where the cards need
# them.  In the mark row $09 is the dakuten and $fe the handakuten.
HIRAGANA = ('あいうえおかきくけこさしすせそたちつてとなにぬねのはひふへほまみむめもやゆよらりるれろわをん'
            'ぁぃぅぇぉっゃゅょ')
KATAKANA = ('アイウエオカキクケコサシスセソタチツテトナニヌネノハヒフヘホマミムメモヤユヨラリルレロワヲン'
            'ァィゥェォッャュョ')
F_FORTUNE_JP = font(run(0xc0, HIRAGANA), run(0x00, 'クッハファノヤーホ゛ールコインヨシウラスツアカキレトマネ?'),
                    run(0xf7, '3VSGAME'), {0x1d: ' ', 0x7f: ' ', 0xff: '。',
                     0xab: 'ア', 0xac: 'ソ', 0xad: 'ャ', 0xae: 'ム', 0xaf: 'オ',
                     0xbb: 'ワ', 0xbc: 'チ', 0xbd: 'ケ', 0xbe: 'ヒ'})
JP_FORTUNE_MARKS = {0x09: '\u3099', 0xfe: '\u309a'}

# Japan's pause letters add K, ! and a cursor, and have a star where the
# original has '/'.  The infrared trade prompt is a picture of one kana
# sentence in tiles $80-$92 (tileset $1b, VRAM bank 1).
F_PAUSE_JP = font(F_PAUSE, {0x66: 'K', 0x67: '!', 0x69: '★', 0x7e: '▶'})
F_TRADE_JP = font(run(0x80, 'じゅんびができたらAボタンをおしてね。'), {0xa4: ' '})
JP_FONTS = {(0x04, 0x4e10): F_PAUSE_JP, (0x04, 0x4f2f): F_PAUSE_JP,
            (0x06, 0x5623): F_TRADE_JP, (0x0f, 0x5800): F_PAUSE_JP,
            (0x0f, 0x5ad0): F_PAUSE_JP}
JP_FORTUNE_POINTERS = (0x14, 0x48bd)            # 5 results, bank $31


def is_japanese(rom):
    return rom[0x14a] == 0x00                   # destination code: Japan


# --- readers -----------------------------------------------------------------------

def read_strips(rom, o):
    """Records (vram, mode, count, [(attr, tile)]) up to the 0 that ends the list."""
    recs = []
    while rom[o] != 0:
        vram = rom[o] << 8 | rom[o + 1]
        mode, n = rom[o + 2] >> 6, rom[o + 2] & 0x3f
        o += 3
        size = 2 * n if mode in (0, 2) else 2
        d = rom[o:o + size]
        o += size
        recs.append((vram, mode, n, [(d[i], d[i + 1]) for i in range(0, size, 2)]))
    return recs, o + 1


def strip_text(f, mode, n, pairs):
    t = text(f, [p[1] for p in pairs])
    if mode in (1, 3):
        t = t * n if len(t) == 1 else t
    return t


def screen_rows(rom, o, f0, f1, width=20, rows=18):
    out = []
    for r in range(rows):
        tl = rom[o + r * width:o + (r + 1) * width]
        at = rom[o + (rows + r) * width:o + (rows + r + 1) * width]
        line = ''
        for t, a in zip(tl, at):
            c = (f1 if a & 8 else f0).get(t, '·')
            if a & 0x20:                        # X flip turns an arrow round
                c = {'←': '→', '→': '←'}.get(c, c)
            line += c
        out.append(line)
    return out


def worth_showing(line):
    return sum(c.isalnum() for c in line) >= 2


def message_lines(rec):
    lines = []
    for l in range(3):
        s = ''
        for i in range(18):
            c, m = rec[l * 36 + 2 * i], rec[l * 36 + 2 * i + 1]
            s += F_MSG.get(c, '{%02x}' % c)
            if m:
                s += MSG_MARKS.get(m, '{%02x}' % m)
        s = unicodedata.normalize('NFC', s)
        s = re.sub('(?<=[ぁ-ゖァ-ヺー])-', 'ー', s)   # after kana, '-' is the long vowel
        lines.append(s.rstrip())
    return lines


def fortune_line(marks, chars, jp=False):
    s = ''
    f = F_FORTUNE_JP if jp else F_FORTUNE
    for m, c in zip(marks, chars):
        ch = f.get(c, '{%02x}' % c)
        if jp and m in JP_FORTUNE_MARKS:        # dakuten / handakuten above
            ch = unicodedata.normalize('NFC', ch + JP_FORTUNE_MARKS[m])
        elif m == 0xf5 and not jp:              # comma drawn high: apostrophe
            ch = "'" + ch
        elif m != 0x1d:
            ch = '{%02x}' % m + ch
        s += ch
    return s.rstrip()


# --- blocks --------------------------------------------------------------------------
# Each block yields (start, end, label, format, [lines]).

def blocks(rom):
    jp = is_japanese(rom)

    def at(b, a):
        """File offset of the block at base address b:a in this ROM, or None."""
        if not jp:
            return off(b, a)
        return off(b, JP_AT[b, a]) if (b, a) in JP_AT else None

    for b, a, f, label in STRIPS:
        o = at(b, a)
        if o is None:
            continue
        if jp:
            f = JP_FONTS.get((b, a), f)
        recs, end = read_strips(rom, o)
        lines = ['${:04x} {}'.format(v, strip_text(f, m, n, p)) for v, m, n, p in recs]
        yield o, end, label, 'strips', lines

    for b, a, n, w, f, label in TILES:
        o = at(b, a)
        d = rom[o:o + n]
        yield o, o + n, label, 'tiles', [text(f, d[i:i + w]) for i in range(0, n, w)]

    for b, a, n, w, f, label in PAIRS:
        o = at(b, a)
        d = rom[o + 1:o + 2 * n:2]
        yield o, o + 2 * n, label, 'pairs', [text(f, d[i:i + w]) for i in range(0, n, w)]

    for b, a, f0, f1, label in SCREENS:
        o = at(b, a)
        if jp and f1 is F_PAUSE:
            f1 = JP_FONTS.get((b, a), f1)
        rows = screen_rows(rom, o, f0, f1)
        lines = ['row {:2d} {}'.format(r, l.rstrip()) for r, l in enumerate(rows)
                 if worth_showing(l)]
        yield o, o + 720, label, 'screen', lines

    for b, a, f, label in SCREENS32:
        o = at(b, a)
        lines = []
        for r in range(18):
            l = text(f, rom[o + r * 32:o + r * 32 + 20])
            if worth_showing(l):
                lines.append('row {:2d} {}'.format(r, l.rstrip()))
        yield o, o + 18 * 32, label, 'screen32', lines

    b, a, n = CREDITS
    o = at(b, a)
    lines = []
    for i in range(n):
        l = text(F_CREDITS, rom[o + i * 20:o + i * 20 + 20]).strip()
        if l:
            lines.append('{:2d} {}'.format(i, l))
    yield o, o + 20 * n, 'CongratsTextLines (staff roll)', 'credits', lines

    fortunes = FORTUNES
    if jp:                                      # the cards moved: use the game's pointers
        p = off(*JP_FORTUNE_POINTERS)
        fortunes = [(0x31, rom[p + 2 * i] | rom[p + 2 * i + 1] << 8) for i in range(5)]
    for (b, a), name in zip(fortunes, FORTUNE_NAMES):
        o = off(b, a)
        lines = []
        for c in range(12):
            card = rom[o + c * 72:o + c * 72 + 72]
            row = [card[r * 18:r * 18 + 18] for r in range(4)]
            lines.append('{:2d} {} / {}'.format(c, fortune_line(row[0], row[1], jp).strip(),
                                               fortune_line(row[2], row[3], jp).strip()))
        yield o, o + 12 * 72, 'fortunes, ' + name, 'fortune', lines

    b, a, n = MESSAGES
    o = at(b, a)
    lines = []
    for i in range(n):
        rec = rom[o + i * 108:o + i * 108 + 108]
        kind = 'album' if i < 30 else 'memo'
        lines.append('{:2d} {:5} {}'.format(i, kind, ' / '.join(message_lines(rec))))
    yield o, o + n * 108, 'SRAMDefaultTable (Album captions, calendar memos)', 'message', lines

    for b, a, name in KEYBOARDS:
        o = at(b, a)
        lines = []
        for r in range(0, 7, 2):
            row = rom[o + r * 32:o + r * 32 + 20]
            lines.append(''.join(F_MSG.get(c, '{%02x}' % c) if c != 0xff else '·'
                                 for c in row))
        yield o, o + 7 * 32, 'message keyboard: ' + name, 'keyboard', lines

    b, a, n = BOTTOM_KEYS
    o = at(b, a)
    yield o, o + n, 'MessageEntryBottomKeys', 'keyboard', [
        ' '.join(F_MSG.get(c, '{%02x}' % c) for c in rom[o:o + n] if c != 0xff)]


def regions(rom):
    """ROM spans decoded as text, for tools/progress.py. Whole screens are left
    out: they are mostly pictures, with a few words among them."""
    return [(start, end, label) for start, end, label, fmt, lines in blocks(rom)
            if fmt not in ('screen', 'screen32')]


def cmd_dump(rom):
    total = 0
    n = 0
    for start, end, label, fmt, lines in sorted(blocks(rom)):
        print('{} ({:06x}-{:06x}, {} bytes) {}: {}'.format(
            loc(start), start, end, end - start, fmt, label))
        for l in lines:
            print('    ' + l)
        total += end - start
        n += 1
    print('{} blocks, {} bytes'.format(n, total))


def cmd_ranges(rom):
    for start, end, label, fmt, lines in sorted(blocks(rom)):
        print('{:06x} {:06x} {}'.format(start, end, label))


def main(argv):
    if len(argv) < 3 or argv[2] not in ('dump', 'ranges'):
        print(__doc__)
        return 1
    rom = open(argv[1], 'rb').read()
    if argv[2] == 'dump':
        cmd_dump(rom)
    else:
        cmd_ranges(rom)
    return 0


if __name__ == '__main__':
    sys.exit(main(sys.argv))
