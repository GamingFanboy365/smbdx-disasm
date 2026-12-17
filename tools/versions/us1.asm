; Super Mario Bros. Deluxe (USA, Europe) (Rev 1): what differs from the
; original USA, Europe release.  Each PATCH gives a range of the original ROM
; (end exclusive; an empty range is an insertion) and the Rev 1 source that
; takes its place.  tools/disasm.py wraps it in IF DEF(_US1) ... ELSE ... ENDC.
; Code after a change moves, and every reference to it is a label, so the
; addresses that change with it need no patch.  See docs/versions.md.

; ---- Challenge: Album pictures for all red coins, scores and eggs --------
; SumChallengeTotalScore, which adds up the 32 levels' best scores, also
; recounts how many levels have all 5 red coins, the score goal and the
; Yoshi egg, from each level's saved record.

PATCH 11:53ad 11:53ad ; clear the three counts with the total
	ld [wChallengeRedCoinLevels], a
	ld [wChallengeScoreLevels], a
	ld [wChallengeEggLevels], a
ENDPATCH

PATCH 11:53db 11:53db ; add this level to them
	ld a, [wChallengeScoreGoalMet]
	ld b, a
	ld a, [wChallengeScoreLevels]
	add a, b
	ld [wChallengeScoreLevels], a
	ld a, [wChallengeHasEgg]
	ld b, a
	ld a, [wChallengeEggLevels]
	add a, b
	ld [wChallengeEggLevels], a
	ld a, [wChallengeRedCoins]
	cp $05
	jr c, .notAllRedCoins
	ld hl, wChallengeRedCoinLevels
	inc [hl]
.notAllRedCoins:
ENDPATCH

; After the Challenge results are saved, a count that reached all 32 levels
; unlocks its Album picture (wAlbumUnlocked2 bit 4 red coins, 3 scores,
; 2 eggs), before the global save data is written.
PATCH 11:6ca5 11:6ca5
	ld a, [wChallengeRedCoinLevels]
	cp $20
	jr c, .notAllRedCoins
	ld a, [wAlbumUnlocked2]
	or $10
	ld [wAlbumUnlocked2], a
.notAllRedCoins:
	ld a, [wChallengeScoreLevels]
	cp $20
	jr c, .notAllScores
	ld a, [wAlbumUnlocked2]
	or $08
	ld [wAlbumUnlocked2], a
.notAllScores:
	ld a, [wChallengeEggLevels]
	cp $20
	jr c, .notAllEggs
	ld a, [wAlbumUnlocked2]
	or $04
	ld [wAlbumUnlocked2], a
.notAllEggs:
ENDPATCH

PATCH 11:7fa9 11:8000 ; the 87 bytes added above come out of the free space
ENDPATCH

; ---- Game Boy Printer: report a missing printer -------------------------

PATCH 15:57d4 15:57d4 ; set the error code before starting to print
	call PrinterSetErrorCode
ENDPATCH

PATCH 15:5853 15:5853 ; no printer answered ($81 comes before its status)
	ld a, [wPrinterKeepAlive]
	cp $81
	jr nz, PrinterNotConnected
ENDPATCH

PATCH 15:5885 15:5886
	ret

PrinterNotConnected:
	ld a, $01 ; error code 1: no printer
	ld [wPrinterErrorCode], a
ENDPATCH

PATCH 15:7ff1 15:8000 ; the 15 bytes added above come out of the free space
ENDPATCH

; Bank $07, ResetRankingTable: code that never runs (it follows
; `ld a, $00 / and a / jr z`) would write a 4-digit hex number into the
; ranking names, apparently a build stamp: $4421 in the original, $2717 here.
PATCH 07:59b1 07:59b3
	ld a, $27
ENDPATCH
PATCH 07:59bb 07:59bd
	ld a, $27
ENDPATCH
PATCH 07:59c3 07:59c5
	ld a, $17
ENDPATCH
PATCH 07:59cd 07:59cf
	ld a, $17
ENDPATCH
