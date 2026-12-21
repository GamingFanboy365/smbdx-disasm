Super Mario Bros. Deluxe (Japan) graphics, from baserom-jp.gbc and the traces
in tools/trace/jp.* (make graphics-jp). Same layout as the USA, Europe export.

pictures/  Album pictures (kana titles), ending backgrounds, roulette previews,
           drawn straight from the ROM.
sheets/    every tile set, in the colours the game was seen drawing each tile
           with. Japan's own traces give most colours. A tile they never saw
           takes the colours USA, Europe was seen using for it, but only when
           the tile sits in a stretch the two ROMs share byte for byte;
           index.txt says how many per sheet. Where both traces saw a tile they
           agree 98% of the time; the rest are tiles shown with more than one
           palette. Printer-only tiles are in four greys (their real look);
           tiles never seen anywhere stay grey.
sprites/   assembled sprites per object, the player and each screen.
screens/   whole screens per game state (menus, Mystery Room, Album, results,
           endings).
levels/    every level area drawn whole.
