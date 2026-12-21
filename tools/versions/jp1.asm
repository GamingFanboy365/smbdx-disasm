; Super Mario Bros. Deluxe (Japan) (Rev 1) (NP), also sold as Japan (En) (Rev 1)
; (NP): Japan (NP) (tools/versions/jp.asm) plus the faster palette upload
; of USA, Europe (Rev 2).  See docs/versions.md.
BASED_ON jp

; ---- Faster palette upload -----------------------------------------------
; UpdatePalettes copies wBGPalettes and wObjPalettes to the hardware.  The
; original interleaves the two, one byte of each per loop with an index
; add; Rev 2 does BG then OBJ, 4 bytes per loop with ld a, [hli].  That
; makes the home bank 25 bytes longer, so every home-bank routine after it
; moves.
PATCH 00:0e37 00:0e4e
	ld hl, wBGPalettes
	ld de, $0000
.bgLoop:
	ld a, [hli]
	ldh [rBCPD], a
	ld a, [hli]
	ldh [rBCPD], a
	ld a, [hli]
	ldh [rBCPD], a
	ld a, [hli]
	ldh [rBCPD], a
	inc e
	ld a, e
	cp $10
	jr nz, .bgLoop
	ld hl, wObjPalettes
	ld de, $0000
.objLoop:
	ld a, [hli]
	ldh [rOCPD], a
	ld a, [hli]
	ldh [rOCPD], a
	ld a, [hli]
	ldh [rOCPD], a
	ld a, [hli]
	ldh [rOCPD], a
	inc e
	ld a, e
	cp $10
	jr nz, .objLoop
ENDPATCH

; The 25 bytes come out of the padding at the end of the home bank, after
; the 19 that Japan (NP) already used.
PATCH 00:3fd4 00:4000
ENDPATCH

; Japan's own bytes (the VINCBINs of jp.asm) are extracted from this
; version's ROM.  In Japan's ROM UpdatePalettes ends at $0e4a; after it, the
; home bank is 25 bytes later here.
ROM 00:0e4a 00:4000 +25
