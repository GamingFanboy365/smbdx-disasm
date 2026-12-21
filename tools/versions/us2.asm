; Super Mario Bros. Deluxe (USA, Europe) (Rev 2), also sold as Europe
; (Rev 2): what differs from the original release.  Rev 2 has all of Rev 1's
; changes (tools/versions/us1.asm) plus the ones below.  See
; docs/versions.md.
BASED_ON us1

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

; The 25 bytes come out of the zero padding at the end of the home bank.
PATCH 00:3fe7 00:4000
ENDPATCH
