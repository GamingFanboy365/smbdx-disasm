# Wiki articles

MediaWiki wikitext about *Super Mario Bros. Deluxe* (Game Boy Color, 1999),
written from this project's own findings. Each article covers the subject
**as it is in this game only**.

Most subjects have two pages:

- **General**: what a player would want to know (what it is, how it
  behaves, points, where it shows up).
- **Technical**: how the program does it, with object ids, RAM addresses,
  routine names and tables. The names match `src/` and
  `tools/symbols.txt`; addresses are written `BB:AAAA` (bank and address).

Unless a page says otherwise, addresses are for the original
USA, Europe release. `docs/versions.md` lists what the other releases change.

## Files

`pages/<Title>.wiki` holds one page. A `__` in the file name stands for
`/` in the page title, so `pages/Goomba__Technical.wiki` is the subpage
`Goomba/Technical`. Spaces in titles are written as `_`.

To import, create each page under its title and paste the file's content,
or use your wiki's import tools with the same mapping.

## Level pages

The `World_W-L` pages (and `World_W-L_(Super_Players)` for the second game),
their `/Technical` subpages and `List_of_levels` are generated: `make wiki`
(or `python3 tools/wiki_levels.py baserom.gbc`) counts each level's blocks,
pipes, enemies and Challenge additions from your ROM and rewrites them.
Edit the generator, not the pages.

With `baserom-jp.gbc` next to `baserom.gbc`, `make wiki` also gives each
level that the Japanese releases change a "Differences between versions"
section (and a "Versions" section on its Technical page). The notes are
written by hand in the generator (`JP_NOTES`); the generator compares every
level in both ROMs and stops if a note is missing or no longer applies.
Without the Japanese ROM it writes the pages without those sections.

## Sources

Everything on the technical pages, and the game facts on the general
pages, can be checked against the disassembly in this repository. The
one exception is the `History` page, which gives release dates and
credits from Nintendo's public record; those cannot be checked in the
program and are marked as such.

The articles are CC0 like the rest of the repository. They contain no
graphics, music or data from the game, and quote no more of its text than
a word or two where a page needs to name something.
