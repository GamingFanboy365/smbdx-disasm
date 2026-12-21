#!/usr/bin/env python3
"""Write the per-level wiki pages (wiki/pages/World_*.wiki) from the ROM.

usage: wiki_levels.py baserom.gbc [OUTDIR]       (default wiki/pages)

For each of the 32 levels of the original game and of For Super Players it
counts the main area's enemies and features from the level data, the
Challenge additions from the Challenge overlay, and reads the time limit
and the Challenge score goal from their tables.  The pages hold counts
only, no level data.  `make wiki` runs it; edit this script, not the pages.
"""
import collections
import os
import sys

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import levels  # noqa: E402

BANK = 0x4000
TIME_TABLES = {'smb': (0x04, 0x493f), 'lost': (0x04, 0x497f)}   # LevelTimeLimits, Lost...
SCORE_TARGETS = (0x11, 0x6f84)          # ChallengeScoreTargets: 3 bytes per level, points / 10
FIRST_SUBAREA = {'smb': 0x21, 'lost': 0x34}

KIND = {0: 'an outdoor level', 1: 'an underground level', 2: 'an underwater level',
        3: 'an outdoor level of tree platforms', 4: 'a castle',
        5: 'an outdoor level of bridges'}
KIND_SHORT = {0: 'outdoor', 1: 'underground', 2: 'underwater', 3: 'tree platforms',
              4: 'castle', 5: 'bridges'}

# metatiles counted as features: (id, text, link).  What each block holds is
# from BumpableBlockMetatiles / BlockItemKinds ($02:4407, $02:48a3).
FEATURES = [
    (0x26, '? blocks with a power-up', 'Question Block'),
    (0x01, '? blocks with a coin', 'Question Block'),
    (0x3e, 'hidden coin blocks', 'Brick Block'),
    (0x3f, 'hidden 1-up blocks', '1-up Mushroom'),
    (0x74, 'hidden power-up blocks', 'Question Block'),
    (0x24, 'multi-coin bricks', 'Brick Block'),
    (0x25, 'bricks with a Starman', 'Starman'),
    (0x40, 'bricks with a power-up', 'Brick Block'),
    (0x41, 'bricks with a 1-up', '1-up Mushroom'),
    (0x55, 'bricks with a vine', 'Vine'),
    (0x76, '? blocks with a Poison Mushroom', 'Poison Mushroom'),
    (0x96, 'bricks with a Poison Mushroom', 'Poison Mushroom'),
    (0x75, 'hidden Poison Mushroom blocks', 'Poison Mushroom'),
    (0x27, 'coins', 'Coin'),
]
CHALLENGE = [
    ((0x56,), 'red coins in the open'),
    ((0x77,), 'red coins in ? blocks'),
    ((0x78, 0x7a), 'red coins in bricks'),
    ((0x79,), 'red coins in hidden blocks'),
]
EGG = (0x7e, 0x7f)

# how each enemy entry is listed: name -> (link, singular, plural); a plural of
# None lists it without a count (spawners that make enemies all level long).
# Lifts, springs and markers (goal flag, camera triggers ...) are not listed.
FB = ('Fire Bar', 'Fire Bar', 'Fire Bars')
LFB = ('Fire Bar', 'long Fire Bar', 'long Fire Bars')
SHOW = {
    'Goomba': ('Goomba', 'Goomba', 'Goombas'),
    'Goomba group': ('Goomba', 'group of Goombas', 'groups of Goombas'),
    'Buzzy Beetle': ('Buzzy Beetle', 'Buzzy Beetle', 'Buzzy Beetles'),
    'green Koopa Troopa': ('Koopa Troopa', 'green Koopa Troopa', 'green Koopa Troopas'),
    'red Koopa Troopa': ('Koopa Troopa', 'red Koopa Troopa', 'red Koopa Troopas'),
    'Koopa group': ('Koopa Troopa', 'group of Koopa Troopas', 'groups of Koopa Troopas'),
    'green Paratroopa (hopping)': ('Koopa Paratroopa', 'hopping green Koopa Paratroopa',
                                   'hopping green Koopa Paratroopas'),
    'green Paratroopa (horizontal)': ('Koopa Paratroopa', 'green Koopa Paratroopa flying '
                                      'back and forth', 'green Koopa Paratroopas flying '
                                      'back and forth'),
    'red Paratroopa (vertical)': ('Koopa Paratroopa', 'red Koopa Paratroopa flying up and '
                                  'down', 'red Koopa Paratroopas flying up and down'),
    'red Paratroopa pair': ('Koopa Paratroopa', 'pair of red Koopa Paratroopas',
                            'pairs of red Koopa Paratroopas'),
    'red Paratroopa trio': ('Koopa Paratroopa', 'trio of red Koopa Paratroopas',
                            'trios of red Koopa Paratroopas'),
    'Piranha Plant': ('Piranha Plant', 'Piranha Plant', 'Piranha Plants'),
    'upside-down Piranha Plant': ('Piranha Plant', 'upside-down Piranha Plant',
                                  'upside-down Piranha Plants'),
    'Hammer Bro': ('Hammer Bro', 'Hammer Bro', 'Hammer Bros'),
    'Lakitu': ('Lakitu', 'Lakitu', 'Lakitus'),
    'Blooper': ('Blooper', 'Blooper', 'Bloopers'),
    'Podoboo': ('Podoboo', 'Podoboo', 'Podoboos'),
    'Bowser': ('Bowser', 'Bowser', 'Bowsers'),
    'Fire Bar': FB, 'Fire Bar (reverse)': FB, 'fast Fire Bar': FB, 'fast Fire Bar (reverse)': FB,
    'long Fire Bar': LFB, 'long Fire Bar (reverse)': LFB, 'fast long Fire Bar': LFB,
    'fast long Fire Bar (reverse)': LFB,
    'Bullet Bill launcher': ('Bullet Bill', 'Bullet Bills from Bill Blasters', None),
    'Bullet Bill spawner': ('Bullet Bill', 'Bullet Bills from off screen', None),
    'flying Cheep-Cheep spawner': ('Cheep Cheep', 'leaping Cheep Cheeps', None),
    'Cheep-Cheep spawner': ('Cheep Cheep', 'swimming Cheep Cheeps', None),
}
LIFTS = {n for n in levels.ENEMY_NAMES.values() if 'lift' in n}


def word(rom, o):
    return rom[o] | rom[o + 1] << 8


def level_name(game, i):
    w = levels.LOST_WORLDS[i // 4] if game == 'lost' else str(i // 4 + 1)
    return '{}-{}'.format(w, i % 4 + 1)


def title(game, i):
    t = 'World ' + level_name(game, i)
    return t + ' (Super Players)' if game == 'lost' else t


def count_specials(area, n):
    return sum(1 for objs in area.screens for cmd, pos, param in objs if cmd == 0x80 | n)


def enemies(rom, game, i, quest=0):
    table = levels.GAMES[game]['enemies'][quest]
    _, _, ents = levels.enemy_list(rom, table, i)
    # in the second quest the spawner turns every Goomba ($04) into a Buzzy Beetle ($31)
    types = [0x31 if quest and t == 0x04 else t for x, y, t in ents]
    return collections.Counter(levels.ENEMY_NAMES.get(t, '${:02x}'.format(t)) for t in types), \
        collections.Counter(t for x, y, t in ents)


def enemy_lines(c):
    merged = collections.Counter()
    for name, n in c.items():
        if name in SHOW:
            merged[SHOW[name]] += n
    out = []
    for (link, one, many), n in sorted(merged.items(), key=lambda kv: (-kv[1], kv[0][1])):
        label = one if many is None else '{} {}'.format(n, one if n == 1 else many)
        out.append('* [[{}|{}]]'.format(link, label))
    return out


def page(rom, game, i):
    area = levels.read_area(rom, game, i)
    grid, _ = levels.build_map(rom, game, i)
    tiles = collections.Counter(v for row in grid for v in row)
    name, t = level_name(game, i), title(game, i)
    world = name.split('-')[0]
    tb, ta = TIME_TABLES[game]
    time = word(rom, levels.off(tb, ta) + 2 * i)
    en, ids = enemies(rom, game, i)
    game_link = "''[[Super Mario Bros. Deluxe]]''" if game == 'smb' else \
        "[[For Super Players]] in ''[[Super Mario Bros. Deluxe]]''"

    L = ["'''{}''' is the {} level of world {} in {}, {}.".format(
        t, ['first', 'second', 'third', 'fourth'][i % 4], world, game_link, KIND[area.type]), '']
    L.append('The [[Time limit]] starts at {}. The level is {} screens long.'.format(
        time, area.last + 1))
    L.append('')

    L.append('== Enemies ==')
    L.extend(enemy_lines(en) or ['* none'])
    if game == 'smb':
        en2, _ = enemies(rom, game, i, 1)
        if en2 != en:
            L.append('')
            L.append('In the [[Second quest]] the enemies are:')
            L.extend(enemy_lines(en2) or ['* none'])
    L.append('')

    L.append('== Features ==')
    for mt, text, link in FEATURES:
        if tiles[mt]:
            L.append('* [[{}|{}]]: {}'.format(link, text, tiles[mt]))
    pipes, entry = count_specials(area, 0), count_specials(area, 7)
    side = count_specials(area, 4)
    if entry:
        L.append('* [[Pipe|pipes]] that can be entered: {}'.format(entry))
    if pipes:
        L.append('* other vertical pipes: {}'.format(pipes))
    if side:
        L.append('* sideways pipes: {}'.format(side))
    lifts = sum(n for k, n in en.items() if k in LIFTS)
    if lifts:
        L.append('* [[Lift|lifts]]: {}'.format(lifts))
    springs = en['spring'] + en['high-jump spring']
    if springs:
        L.append('* [[Springboard|springboards]]: {}'.format(springs))
    if count_specials(area, 10):
        L.append('* Bill Blasters: {}'.format(count_specials(area, 10)))
    subs = sorted({w[0] for w in area.warps if w[0] >= FIRST_SUBAREA[game]})
    if subs:
        L.append('* other areas reached from it (bonus rooms and the like): {}'.format(len(subs)))
    if tiles[0x20]:
        L.append('* the [[Flagpole]] at the end')
    if tiles[0x54]:
        L.append('* the [[Bridge and axe|axe]] at the end')
    L.append('')

    if game == 'smb':
        cgrid, _ = levels.build_map(rom, game, i, challenge=True)
        ct = collections.Counter(v for row in cgrid for v in row)
        goal = rom[levels.off(*SCORE_TARGETS) + 3 * i] | rom[levels.off(*SCORE_TARGETS) + 3 * i + 1] << 8 | \
            rom[levels.off(*SCORE_TARGETS) + 3 * i + 2] << 16
        L.append('== In Challenge mode ==')
        L.append('In [[Challenge mode]] the level has these additions:')
        for ids_, text in CHALLENGE:
            n = sum(ct[m] - tiles[m] for m in ids_)
            if n:
                L.append('* [[Red coin|{}]]: {}'.format(text, n))
        if any(ct[m] for m in EGG):
            L.append('* a hidden [[Yoshi Egg]]')
        L.append('* score goal: {:,}'.format(goal * 10))
        L.append('')

    L.append('Counts cover the level\'s main area, not its bonus rooms. Groups of enemies '
             'count once each.')
    L.append('')
    L.append('== See also ==')
    L.append('* [[{}/Technical]]'.format(t))
    L.append('* [[List of levels]]')
    L.append('')
    L.append('[[Category:Super Mario Bros. Deluxe levels]]')

    bank, addr = levels.area_location(rom, game, i)
    T = ['Technical details for [[{}]].'.format(t), '']
    T.append('* Area index <code>${:02x}</code> in the {} area table <code>{}</code> '
             '(<code>{:02x}:{:04x}</code>); its data is at <code>{:02x}:{:04x}</code>.'.format(
                 i, 'original' if game == 'smb' else 'For Super Players',
                 'AreaPointers' if game == 'smb' else 'LostAreaPointers',
                 *levels.GAMES[game]['areas'], bank, addr))
    T.append('* Header: {} screens, fill metatile <code>${:02x}</code>, start row {}, type {} '
             '({}).'.format(area.last + 1, area.fill, area.start_row, area.type,
                             KIND_SHORT[area.type]))
    tname = 'LevelTimeLimits' if game == 'smb' else 'LostLevelTimeLimits'
    T.append('* Time limit {} from <code>{}</code> (<code>{:02x}:{:04x}</code>), read by '
             '<code>SetLevelTime</code>.'.format(time, tname, tb, ta + 2 * i))
    objs = collections.Counter()
    for scr in area.screens:
        for cmd, pos, param in scr:
            objs['special {}'.format(cmd & 0x7f) if cmd & 0x80 else
                 ('row' if cmd < 0x40 else 'column')] += 1
    T.append('* Objects: ' + ', '.join('{}×{}'.format(k, v) for k, v in sorted(objs.items())) + '.')
    T.append('* Enemy entries by type: ' + ', '.join(
        '<code>${:02x}</code>×{}'.format(k, v) for k, v in sorted(ids.items())) + '.')
    if area.warps:
        T.append('* Warps: ' + '; '.join(
            'from screen {} to area <code>${:02x}</code>'.format(w[3] >> 4, w[0])
            for w in area.warps) + '.')
    if game == 'smb':
        T.append('* Challenge score goal {:,} (stored as {} at <code>ChallengeScoreTargets</code> '
                 '+ {}; scores are kept in tens).'.format(goal * 10, goal, 3 * i))
    T.append('')
    T.append('[[Category:Super Mario Bros. Deluxe technical]]')
    return t, L, T, area, time


def main(argv):
    if len(argv) < 2:
        print(__doc__)
        return 1
    rom = open(argv[1], 'rb').read()
    out = argv[2] if len(argv) > 2 else 'wiki/pages'
    os.makedirs(out, exist_ok=True)
    rows = {'smb': [], 'lost': []}
    for game in ('smb', 'lost'):
        for i in range(32):
            t, L, T, area, time = page(rom, game, i)
            fn = t.replace(' ', '_').replace('/', '__')
            open(os.path.join(out, fn + '.wiki'), 'w').write('\n'.join(L) + '\n')
            open(os.path.join(out, fn + '__Technical.wiki'), 'w').write('\n'.join(T) + '\n')
            rows[game].append((t, level_name(game, i), KIND_SHORT[area.type], time, area.last + 1))
    L = ["The levels of ''[[Super Mario Bros. Deluxe]]'': the 32 of the original game, "
         "played in Original 1985, [[Challenge mode]] and the [[Second quest]], and the 32 "
         "of [[For Super Players]]. See [[Levels]] for how levels are built.", '']
    for game, head in (('smb', 'Original 1985'), ('lost', 'For Super Players')):
        L.append('== {} =='.format(head))
        L.append('{| class="wikitable"')
        L.append('! Level !! Kind !! Time !! Screens')
        for t, n, k, time, scr in rows[game]:
            L.append('|-')
            L.append('| [[{}|{}]] || {} || {} || {}'.format(t, n, k, time, scr))
        L.append('|}')
        L.append('')
    L.append('[[Category:Super Mario Bros. Deluxe levels]]')
    open(os.path.join(out, 'List_of_levels.wiki'), 'w').write('\n'.join(L) + '\n')
    print('wrote {} pages to {}'.format(2 * 64 + 1, out))
    return 0


if __name__ == '__main__':
    sys.exit(main(sys.argv))
