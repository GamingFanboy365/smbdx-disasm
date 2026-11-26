; Disassembled from Super Mario Bros. Deluxe (USA, Europe)
SECTION "ROM Bank $15", ROMX[$4000], BANK[$15]


Call_15_4000:
	call Call_15_4004
	ret

Call_15_4004:
	ldh a, [hFFB6]
	rst $00
JumpTable_15_4007:
	dw Jump_15_4249
	dw Jump_15_4297
	dw Jump_15_4432
	dw Jump_15_4ea1
	dw Jump_15_4ffa
	dw Jump_15_57e2
	dw Jump_15_582f
	dw Jump_15_5830
	dw Jump_15_588f
	dw Jump_15_58eb
	dw Jump_15_5b11
	dw Jump_15_5b71
	dw Jump_15_5ccc
	dw Jump_15_5602
	dw Jump_15_560d
	dw Jump_15_5a90
	dw Jump_15_5abf
	dw Jump_15_5d0d
	dw Jump_15_5a6c
	dw Jump_15_593e
	dw Jump_15_59ca
	dw Jump_15_5a2e
	dw Jump_15_5986
	dw Jump_15_5a42
	dw Jump_1910
	db $00, $0f, $10, $21, $04, $0f, $10, $29, $08, $0f, $10, $31, $0c, $0f, $10, $39
	db $10, $0f, $10, $41, $14, $0f, $10, $49, $18, $0f, $10, $51, $1c, $0f, $20, $19
	db $02, $0f, $20, $21, $06, $0f, $20, $29, $0a, $0f, $20, $31, $0e, $0f, $20, $39
	db $12, $0f, $20, $41, $16, $0f, $20, $49, $1a, $0f, $20, $51, $1e, $0f, $10, $19
	db $00, $0f, $10, $21, $20, $0f, $10, $29, $24, $0f, $10, $31, $28, $0f, $10, $39
	db $2c, $0f, $10, $41, $30, $0f, $10, $49, $34, $0f, $10, $51, $1c, $0f, $20, $19
	db $02, $0f, $20, $21, $22, $0f, $20, $29, $26, $0f, $20, $31, $2a, $0f, $20, $39
	db $2e, $0f, $20, $41, $32, $0f, $20, $49, $36, $0f, $20, $51, $1e, $0f, $10, $19
	db $00, $0f, $10, $21, $b0, $0f, $10, $29, $b4, $0f, $10, $31, $b8, $0f, $10, $39
	db $bc, $0f, $10, $41, $c0, $0f, $10, $49, $c4, $0f, $10, $51, $1c, $0f, $20, $19
	db $02, $0f, $20, $21, $b2, $0f, $20, $29, $b6, $0f, $20, $31, $ba, $0f, $20, $39
	db $be, $0f, $20, $41, $c2, $0f, $20, $49, $c6, $0f, $20, $51, $1e, $0f
Data_15_40f7:
	db $10, $59, $00, $0f, $10, $61, $50, $0f, $10, $69, $54, $0f, $10, $71, $58, $0f
	db $10, $79, $5c, $0f, $10, $81, $60, $0f, $10, $89, $64, $0f, $10, $91, $1c, $0f
	db $20, $59, $02, $0f, $20, $61, $52, $0f, $20, $69, $56, $0f, $20, $71, $5a, $0f
	db $20, $79, $5e, $0f, $20, $81, $62, $0f, $20, $89, $66, $0f, $20, $91, $1e, $0f
	db $10, $19, $00, $0f, $10, $21, $68, $0f, $10, $29, $6c, $0f, $10, $31, $70, $0f
	db $10, $39, $74, $0f, $10, $41, $78, $0f, $10, $49, $7c, $0f, $10, $51, $1c, $0f
	db $20, $19, $02, $0f, $20, $21, $6a, $0f, $20, $29, $6e, $0f, $20, $31, $72, $0f
	db $20, $39, $76, $0f, $20, $41, $7a, $0f, $20, $49, $7e, $0f, $20, $51, $1e, $0f
	db $10, $19, $00, $0f, $10, $21, $80, $0f, $10, $29, $84, $0f, $10, $31, $88, $0f
	db $10, $39, $8c, $0f, $10, $41, $90, $0f, $10, $49, $94, $0f, $10, $51, $1c, $0f
	db $20, $19, $02, $0f, $20, $21, $82, $0f, $20, $29, $86, $0f, $20, $31, $8a, $0f
	db $20, $39, $8e, $0f, $20, $41, $92, $0f, $20, $49, $96, $0f, $20, $51, $1e, $0f
	db $10, $19, $00, $0f, $10, $21, $98, $0f, $10, $29, $9c, $0f, $10, $31, $a0, $0f
	db $10, $39, $a4, $0f, $10, $41, $a8, $0f, $10, $49, $ac, $0f, $10, $51, $1c, $0f
	db $20, $19, $02, $0f, $20, $21, $9a, $0f, $20, $29, $9e, $0f, $20, $31, $a2, $0f
	db $20, $39, $a6, $0f, $20, $41, $aa, $0f, $20, $49, $ae, $0f, $20, $51, $1e, $0f
Data_15_41f7:
	db $10, $59, $00, $0f, $10, $61, $98, $0f, $10, $69, $9c, $0f, $10, $71, $a0, $0f
	db $10, $79, $a4, $0f, $10, $81, $a8, $0f, $10, $89, $ac, $0f, $10, $91, $1c, $0f
	db $20, $59, $02, $0f, $20, $61, $9a, $0f, $20, $69, $9e, $0f, $20, $71, $a2, $0f
	db $20, $79, $a6, $0f, $20, $81, $aa, $0f, $20, $89, $ae, $0f, $20, $91, $1e, $0f
Data_15_4237:
	db $77, $40, $77, $40, $37, $41, $37, $40, $77, $41, $37, $41, $37, $41, $b7, $41
	db $b7, $40
Jump_15_4249:
	ld hl, wC178
	dec [hl]
	dec [hl]
	ld a, [hl]
	cp $78
	jr nz, Jump_15_4257
	ld hl, hFFB6
	inc [hl]
Jump_15_4257:
	ld a, [wC418]
	and a
	jr z, Jump_15_426e
	ld a, [wC432]
	cp $08
	jr nz, Jump_15_4269
	ld de, Data_15_41f7
	jr Jump_15_427d
Jump_15_4269:
	ld de, Data_15_40f7
	jr Jump_15_427d
Jump_15_426e:
	ld a, [wC432]
	sla a
	ld c, a
	ld b, $00
	ld hl, Data_15_4237
	add hl, bc
	ld e, [hl]
	inc hl
	ld d, [hl]
Jump_15_427d:
	ld hl, wC000
	ld a, [wC178]
	ld c, a
	ld b, $10
Jump_15_4286:
	ld a, [de]
	add a, c
	ld [hli], a
	inc de
	ld a, [de]
	ld [hli], a
	inc de
	ld a, [de]
	ld [hli], a
	inc de
	ld a, [de]
	ld [hli], a
	inc de
	dec b
	jr nz, Jump_15_4286
	ret
Jump_15_4297:
	ldh a, [hJoypadPressed]
	bit 1, a
	jr z, Jump_15_42a8
	ld a, $31
	ldh [hFFF3], a
	ld hl, hFFB6
	inc [hl]
	jp Jump_15_4257
Jump_15_42a8:
	bit 0, a
	jr z, Jump_15_42d3
	call Call_10a9
	ld a, [wC418]
	and a
	jr z, Jump_15_42cd
	ld a, [wC432]
	cp $08
	jr nz, Jump_15_42c2
	call Call_15_43c5
	jp Jump_15_4257
Jump_15_42c2:
	ld a, $05
	ldh [hFFB6], a
	ldh a, [rLCDC]
	res 5, a
	ldh [rLCDC], a
	ret
Jump_15_42cd:
	call Call_15_4307
	jp Jump_15_4257
Jump_15_42d3:
	and $30
	jr z, Jump_15_4304
	and $10
	swap a
	ld c, a
	cp $00
	jr nz, Jump_15_42ed
	ld a, [wC4EC]
	cp $01
	jr nz, Jump_15_42ed
	ld a, $30
	ldh [hFFF3], a
	jr Jump_15_4304
Jump_15_42ed:
	ld a, [wC418]
	cp c
	jr nz, Jump_15_42fc
	xor a
	ldh [hFFF2], a
	ld a, $30
	ldh [hFFF3], a
	jr Jump_15_4304
Jump_15_42fc:
	ld a, c
	ld [wC418], a
	ld a, $47
	ldh [hFFF2], a
Jump_15_4304:
	jp Jump_15_4257

Call_15_4307:
	ld a, [wC432]
	rst $00
JumpTable_15_430b:
	dw Jump_15_431d
	dw Jump_15_4325
	dw Jump_15_4326
	dw Jump_15_432b
	dw Jump_15_4423
	dw Jump_15_442d
	dw Jump_15_4350
	dw Call_15_43c5
	dw Jump_15_432b
Jump_15_431d:
	ld a, $2f
	ldh [hGameState], a
	xor a
	ldh [hFFB6], a
	ret
Jump_15_4325:
	ret
Jump_15_4326:
	ld a, $03
	ldh [hFFB6], a
	ret
Jump_15_432b:
	ld a, $44
	ldh [hFFF2], a
	ld a, $90
	ld [wC178], a
	ld a, $2d
	ldh [hGameState], a
	ld a, $0d
	ldh [hFFB6], a
	ld a, [wC432]
	cp $08
	ret nz
	ld a, $0f
	ldh [hFFB6], a
	ld a, [wC418]
	and a
	ret z
	ld a, $12
	ldh [hFFB6], a
	ret
Jump_15_4350:
	ld a, $2e
	ldh [hGameState], a
	ld a, $03
	ldh [hFFB6], a
	ret
Data_15_4359:
	db $00, $00, $18, $00, $0f, $00, $21, $00, $00, $00, $0e, $00, $0b, $00, $1e, $00
	db $0f
	ds 91, $00

Call_15_43c5:
	ld a, $3d
	ldh [hFFF3], a
	ld a, [wC416]
	ldh [hGameState], a
	ld a, $0c
	ldh [hFFB6], a
	ld a, $03
	ld [wC432], a
	ld b, $00
	ld hl, wD960
	ld a, [wD928]
	ld c, a
	add hl, bc
	xor a
	ld [hl], a
	sla c
	sla c
	ld hl, wC439
	add hl, bc
	xor a
	ld [hli], a
	ld [hli], a
	ld [hli], a
	ld [hli], a
	ld a, [wD92D]
	ld [wD906], a
	ld a, [wD92E]
	ld [wD905], a
	ld a, [wD92F]
	ld [wD907], a
	ld a, [wD930]
	ld [wD908], a
	ld a, $15
	rst $10
	dwb Call_07_57ef
	ld de, Data_15_4359
	ld hl, wC471
	ld c, $6c
Jump_15_4416:
	ld a, [de]
	ld [hli], a
	inc de
	dec c
	jr nz, Jump_15_4416
	ld a, $15
	rst $10
	dwb Call_07_5eb7
	ret
Jump_15_4423:
	ld a, [wC416]
	ldh [hGameState], a
	ld a, $03
	ldh [hFFB6], a
	ret
Jump_15_442d:
	ld a, $03
	ldh [hFFB6], a
	ret
Jump_15_4432:
	ld hl, wC178
	inc [hl]
	inc [hl]
	ld a, [hl]
	cp $90
	jr nz, Jump_15_4446
	ld a, [wC416]
	ldh [hGameState], a
	ld a, [wC417]
	ldh [hFFB6], a
Jump_15_4446:
	jp Jump_15_4257
Data_15_4449:
	db $f1
	ds 18, $f0
	db $f1, $e0
	ds 18, $00
	db $e0, $e0
	ds 18, $00
	db $e0, $e0
	ds 18, $00
	db $e0, $e0
	ds 18, $00
	db $e0, $e0
	ds 18, $00
	db $e0, $e0
	ds 18, $00
	db $e0, $f1
	ds 18, $f0
	db $f1
	ds 140, $ff
	db $f1
	ds 18, $f0
	db $f1, $e0, $00, $00, $00, $f6, $f7, $f5, $f8, $f9, $00, $fb, $00, $fc, $00, $f3
	db $f4, $00, $fd, $fe, $e0, $f1
	ds 18, $f0
	db $f1, $25
	ds 19, $05
	db $25
	ds 18, $01
	db $05, $25
	ds 18, $01
	db $05, $25
	ds 18, $01
	db $05, $25
	ds 18, $01
	db $05, $25
	ds 18, $01
	db $05, $25
	ds 18, $01
	db $05, $65
	ds 19, $45
	ds 140, $00
	db $25
	ds 19, $05
	db $25, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $03, $03
	db $01, $01, $01, $05, $65
	ds 19, $45
Data_15_4719:
	db $0b, $0c, $0d, $0e, $0f, $10, $11, $12, $13, $14, $15, $16, $17, $18, $19, $1a
	db $1b, $ff, $e6, $e8, $e3, $e3, $e3, $e3, $e3, $e3, $e3, $e3, $e3, $e3, $e3, $e3
	ds 20, $ff
	db $e3, $e3, $e3, $e3, $e3, $e3, $e3, $e3, $e3, $e3, $e3, $e3, $1c, $1d, $1e, $1f
	db $20, $21, $22, $23, $24, $00, $b4, $00, $b5, $ff, $ff, $ff, $ff, $ff, $ce, $cf
	db $e3, $e3, $e3, $e3, $e3, $e3, $e3, $e3, $e3, $e3, $e3, $e3
	ds 20, $ff
	db $e3, $e3, $e3, $e3, $e3, $e3, $e3, $e3, $e3, $e3, $e3, $e3, $25, $26, $27, $28
	db $29, $2a, $2b, $2c, $2d, $2e, $2f, $30, $31, $32, $33, $34, $35, $ff, $c8, $c9
	db $e3, $e3, $e3, $e3, $e3, $e3, $e3, $e3, $e3, $e3, $e3, $e3
	ds 20, $ff
	db $e3, $e3, $e3, $e3, $e3, $e3, $e3, $e3, $e3, $e3, $e3, $e3, $36, $37, $38, $39
	db $3a, $3b, $3c, $3d, $3e, $ff, $ff, $ff, $ff, $ff, $ff, $ff, $ff, $ff, $ca, $cb
	db $e3, $e3, $e3, $e3, $e3, $e3, $e3, $e3, $e3, $e3, $e3, $e3, $00, $00, $00, $00
	db $00, $00, $00
Data_15_4800:
	db $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $04, $04, $04
	db $04, $04, $04, $04, $04, $04, $04, $04, $04
	ds 20, $00
	db $04, $04, $04, $04, $04, $04, $04, $04, $04, $04, $04, $04
	ds 20, $00
	db $04, $04, $04, $04, $04, $04, $04, $04, $04, $04, $04, $04
	ds 20, $00
	db $04, $04, $04, $04, $04, $04, $04, $04, $04, $04, $04, $04
	ds 20, $00
	db $04, $04, $04, $04, $04, $04, $04, $04, $04, $04, $04, $04
	ds 20, $00
	db $04, $04, $04, $04, $04, $04, $04, $04, $04, $04, $04, $04
	ds 20, $00
	db $04, $04, $04, $04, $04, $04, $04, $04, $04, $04, $04, $04, $02, $03, $04, $05
	db $06, $07, $08, $09, $0a, $01, $d6, $d7, $d8, $d9, $ff, $ff, $ff, $ff, $cc, $cd
	db $e3, $e3, $e3, $e3, $e3, $e3, $e3, $e3, $e3, $e3, $e3, $e3
	ds 20, $ff
	db $e3, $e3, $e3, $e3, $e3, $e3, $e3, $e3, $e3, $e3, $e3, $e3, $ad, $ae, $af, $b0
	db $b1, $b2, $c5, $c6, $c7, $00, $b6, $b7, $b8, $b9, $00, $b3, $ff, $ff, $ff, $ff
	db $e3, $e3, $e3, $e3, $e3, $e3, $e3, $e3, $e3, $e3, $e3, $e3
	ds 20, $ff
	db $e3, $e3, $e3, $e3, $e3, $e3, $e3, $e3, $e3, $e3, $e3, $e3, $ba, $00, $bb, $00
	db $bc, $00, $bd, $00, $bf, $00, $c1, $00, $da, $00, $dd, $00, $de, $ff, $ff, $ff
	db $e3, $e3, $e3, $e3, $e3, $e3, $e3, $e3, $e3, $e3, $e3, $e3
	ds 20, $ff
	db $e3, $e3, $e3, $e3, $e3, $e3, $e3, $e3, $e3, $e3, $e3, $e3, $db, $c0, $dc
	ds 17, $ff
	db $e3, $e3, $e3, $e3, $e3, $e3, $e3, $e3, $e3, $e3, $e3, $e3
	ds 20, $00
	db $04, $04, $04, $04, $04, $04, $04, $04, $04, $04, $04, $04
	ds 20, $00
	db $04, $04, $04, $04, $04, $04, $04, $04, $04, $04, $04, $04
	ds 20, $00
	db $04, $04, $04, $04, $04, $04, $04, $04, $04, $04, $04, $04
	ds 20, $00
	db $04, $04, $04, $04, $04, $04, $04, $04, $04, $04, $04, $04
	ds 20, $00
	db $04, $04, $04, $04, $04, $04, $04, $04, $04, $04, $04, $04
	ds 20, $00
	db $04, $04, $04, $04, $04, $04, $04, $04, $04, $04, $04, $04
	ds 20, $00
	db $04, $04, $04, $04, $04, $04, $04, $04, $04, $04, $04, $04, $3f, $40, $41, $42
	db $43, $ff, $44, $45, $46, $47, $48, $ff, $49, $4a, $4b, $4c, $4d, $ff, $ea, $ec
	db $e3, $e3, $e3, $e3, $e3, $e3, $e3, $e3, $e3, $e3, $e3, $e3
	ds 20, $ff
	db $e3, $e3, $e3, $e3, $e3, $e3, $e3, $e3, $e3, $e3, $e3, $e3, $4e, $4f, $50, $51
	db $52, $ff, $53, $54, $55, $56, $57, $ff, $58, $59, $5a, $5b, $5c, $ff, $d4, $d5
	db $e3, $e3, $e3, $e3, $e3, $e3, $e3, $e3, $e3, $e3, $e3, $e3
	ds 20, $ff
	db $e3, $e3, $e3, $e3, $e3, $e3, $e3, $e3, $e3, $e3, $e3, $e3, $5d, $5e, $5f, $60
	db $61, $ff, $62, $00, $63, $00, $64, $ff, $65, $66, $67, $68, $69, $ff, $d0, $d1
	db $f5, $f5, $e3, $e3, $e3, $e3, $e3, $e3, $e3, $e3, $e3, $e3
	ds 20, $ff
	db $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $6a, $6b, $6c, $00
	db $72, $ff, $73, $00, $74, $00, $75, $ff, $6d, $6e, $6f, $70, $71, $ff, $d2, $d3
	ds 32, $00
	db $04, $04, $04, $04, $04, $04, $04, $04, $04, $04, $04, $04
	ds 20, $00
	db $04, $04, $04, $04, $01, $04, $04, $04, $04, $04, $04, $04
	ds 20, $00
	db $04, $04, $04, $04, $04, $04, $04, $04, $04, $04, $04, $04
	ds 20, $00
	db $04, $04, $04, $04, $04, $04, $04, $04, $04, $04, $04, $04
	ds 20, $00
	db $04, $04, $04, $04, $04, $04, $04, $04, $04, $04, $04, $04
	ds 64, $00
	db $76, $77, $78, $79, $7a, $ff, $7b, $7c, $7d, $7e, $7f, $ff, $80, $81, $82, $83
	db $84, $ff, $ea, $ec, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00
	ds 20, $ff
	db $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $85, $86, $87, $88
	db $89, $ff, $8a, $8b, $8c, $8d, $8e, $ff, $8f, $90, $91, $92, $93, $ff, $d4, $d5
	db $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00
	ds 20, $ff
	db $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $94, $95, $96, $97
	db $98, $ff, $99, $00, $9a, $00, $9b, $ff, $9c, $9d, $9e, $9f, $a0, $ff, $d0, $d1
	db $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00
	ds 20, $ff
	db $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $a1, $a2, $a3, $00
	db $a9, $ff, $aa, $00, $ab, $00, $ac, $ff, $a4, $a5, $a6, $a7, $a8, $ff, $d2, $d3
	ds 236, $00
Data_15_4e19:
	db $19, $47, $d9, $48, $99, $4a, $59, $4c
Data_15_4e21:
	db $00, $00, $4a, $7e, $80, $01, $ff, $7f, $da, $4f, $bc, $7f, $4a, $29, $00, $00
	db $4a, $7e, $bc, $7f, $ff, $7f, $00, $00, $ff, $7f, $94, $52, $4a, $29, $80, $01
	db $00, $00, $94, $52, $4a, $29, $ff, $7f, $ff, $7f, $94, $52, $ad, $35, $00, $00
	db $3d, $47, $98, $19, $0e, $00, $00, $00, $da, $4f, $5f, $36, $15, $00, $09, $00
	db $da, $4f, $ff, $7f, $80, $01, $00, $00, $da, $4f, $5f, $36, $9f, $0c, $00, $00
	db $4a, $7e, $ff, $7f, $ff, $7f, $00, $00, $ff, $7f, $94, $52, $ce, $39, $00, $00
	db $3d, $47, $98, $19, $0e, $00, $00, $00, $ff, $7f, $94, $52, $4a, $29, $00, $00
	db $ff, $7f, $94, $52, $4a, $29, $00, $00, $ff, $7f, $94, $52, $4a, $29, $00, $00
Jump_15_4ea1:
	call DisableLCD
	xor a
	ldh [rIE], a
	ldh [hFF93], a
	ld a, $25
	ld [wC415], a
	ld hl, Call_15_4000
	ld de, $8000
	ld bc, $1800
	ld a, $15
	call Call_1432
	ld a, $03
	ldh [rSVBK], a
	ld hl, $9000
	ld de, wD000
	ld bc, $0800
	call Call_1441
	ld hl, $8800
	ld bc, $0800
	call Call_1441
	ld a, $00
	ldh [rSVBK], a
	ld a, $15
	ld [wC415], a
	ld hl, Data_15_4449
	ld a, $15
	call Call_156b
	ld a, $15
	rst $10
	dwb Call_07_56d9
	ld a, [wC191]
	and $a0
	jr nz, Jump_15_4efd
	ld hl, wD684
	ld a, $ff
	ld [hli], a
	ld [hli], a
	ld [hli], a
	ld [hli], a
	ld [hli], a
Jump_15_4efd:
	ld hl, Data_15_4719
	ld de, wD580
	ld bc, $00e0
	call Call_1441
	ld de, wD7C0
	ld bc, $00e0
	call Call_1441
	call Call_15_4f81
	ld a, $01
	ldh [rVBK], a
	ld hl, wD6C0
	ld de, $9800
	ld bc, $0240
	call Call_1441
	xor a
	ldh [rVBK], a
	ld hl, wD480
	ld de, $9800
	ld bc, $0240
	call Call_1441
	ld a, $15
	ld b, $15
	ld de, Data_15_4e21
	call Call_0f28
	call Call_0e29
	xor a
	ld [wC419], a
	ld [wC41A], a
	ld [wC41B], a
	ld [wC41C], a
	ld [wC41F], a
	ld [wC422], a
	ld a, $01
	ld [wC431], a
	ld a, $30
	ld [wC4EA], a
	call Call_15_52dd
	xor a
	ldh [hFFB8], a
	ldh [hFFB9], a
	ldh [hFFBA], a
	ldh [hFFBB], a
	ld [wC177], a
	ld a, $90
	ld [wC178], a
	ld a, $01
	ldh [rIE], a
	ldh [hFF93], a
	ld a, $c3
	ldh [rLCDC], a
	ld hl, hFFB6
	inc [hl]
	ret

Call_15_4f81:
	ld a, [wC432]
	rst $00
JumpTable_15_4f85:
	dw Jump_15_4f97
	dw Jump_15_4f98
	dw Jump_15_4f99
	dw Jump_15_4fd2
	dw Jump_15_4fd9
	dw Jump_15_4fda
	dw Jump_15_4fd5
	dw Jump_15_4fd8
	dw Jump_15_4fd2
Jump_15_4f97:
	ret
Jump_15_4f98:
	ret
Jump_15_4f99:
	ld hl, wC472
	ld de, wD4A1
	ld c, $03
Jump_15_4fa1:
	ld b, $12
Jump_15_4fa3:
	ld a, [hli]
	ld [de], a
	inc hl
	inc de
	dec b
	jr nz, Jump_15_4fa3
	ld a, e
	add a, $2e
	ld e, a
	ld a, d
	adc a, $00
	ld d, a
	dec c
	jr nz, Jump_15_4fa1
	ld hl, wC471
	ld de, wD4C1
	ld c, $03
Jump_15_4fbd:
	ld b, $12
Jump_15_4fbf:
	ld a, [hli]
	ld [de], a
	inc hl
	inc de
	dec b
	jr nz, Jump_15_4fbf
	ld a, e
	add a, $2e
	ld e, a
	ld a, d
	adc a, $00
	ld d, a
	dec c
	jr nz, Jump_15_4fbd
	ret
Jump_15_4fd2:
	jp Jump_15_4f99
Jump_15_4fd5:
	jp Jump_15_4f99
Jump_15_4fd8:
	ret
Jump_15_4fd9:
	ret
Jump_15_4fda:
	jp Jump_15_4f99
Data_15_4fdd:
	db $ff, $01
Data_15_4fdf:
	db $ff, $14
Data_15_4fe1:
	db $ff, $05
Data_15_4fe3:
	db $13, $00
Data_15_4fe5:
	db $04, $00
Data_15_4fe7:
	db $10, $0d, $0b, $09, $08, $07, $06, $05, $03
Data_15_4ff0:
	db $11, $0e, $0c, $0a, $08, $07, $06, $05, $04, $01
Jump_15_4ffa:
	call Call_15_5168
	ld a, [wC4EB]
	bit 1, a
	jr z, Jump_15_5015
	xor a
	ld [wD90C], a
	ld a, $47
	ldh [hFFF2], a
	ld c, $00
	ld b, c
	call Call_15_54d8
	jp Jump_15_50db
Jump_15_5015:
	ldh a, [hJoypadPressed]
	bit 2, a
	jr z, Jump_15_5039
	ld a, [wC41F]
	inc a
	and $01
	ld [wC41F], a
	call Call_15_5191
	ld c, $01
	ld b, $00
	call Call_15_52dd
	cp $ff
	jr z, Jump_15_504b
	ld a, $47
	ldh [hFFF2], a
	jp Jump_15_50db
Jump_15_5039:
	ld b, $00
	ld a, [wC4EB]
	and $30
	jr z, Jump_15_506b
	and $10
	swap a
	ld c, a
	ld a, $47
	ldh [hFFF2], a
Jump_15_504b:
	ld hl, Data_15_4fdd
	add hl, bc
	ld a, [wC41A]
	add a, [hl]
	ld hl, Data_15_4fdf
	add hl, bc
	cp [hl]
	jr nz, Jump_15_505f
	ld hl, Data_15_4fe3
	add hl, bc
	ld a, [hl]
Jump_15_505f:
	ld [wC41A], a
	call Call_15_52dd
	cp $ff
	jr z, Jump_15_504b
	jr Jump_15_50ca
Jump_15_506b:
	ld a, [wC4EB]
	and $c0
	jr z, Jump_15_50ca
	and $80
	rlca
	ld c, a
	ld a, [wC419]
	cp $04
	jr nz, Jump_15_5088
	ld a, [wC41A]
	cp $11
	jr nz, Jump_15_5088
	inc a
	ld [wC41A], a
Jump_15_5088:
	ld hl, Data_15_4fdd
	add hl, bc
	ld a, [wC419]
	add a, [hl]
	ld hl, Data_15_4fe1
	add hl, bc
	cp [hl]
	jr nz, Jump_15_509c
	ld hl, Data_15_4fe5
	add hl, bc
	ld a, [hl]
Jump_15_509c:
	ld [wC419], a
	cp $04
	jr nz, Jump_15_50bf
	ld hl, Data_15_4fe7
	ld e, $00
Jump_15_50a8:
	ld a, [wC41A]
	cp [hl]
	jr nc, Jump_15_50b5
	inc hl
	inc e
	ld a, e
	cp $09
	jr nz, Jump_15_50a8
Jump_15_50b5:
	ld d, $00
	ld hl, Data_15_4ff0
	add hl, de
	ld a, [hl]
	ld [wC41A], a
Jump_15_50bf:
	call Call_15_52dd
	cp $ff
	jr z, Jump_15_5088
	ld a, $47
	ldh [hFFF2], a
Jump_15_50ca:
	ld a, [wC4EB]
	bit 0, a
	jr z, Jump_15_50db
	xor a
	ld [wD90C], a
	call Call_10ad
	call Call_15_5332
Jump_15_50db:
	ld a, [wC419]
	swap a
	add a, $48
	ld [wC000], a
	add a, $10
	ld [wC004], a
	ld a, [wC41A]
	sla a
	sla a
	sla a
	add a, $08
	ld [wC001], a
	ld [wC005], a
	ld a, $00
	ld [wC002], a
	ld a, $10
	ld [wC006], a
	ld a, $01
	ld [wC003], a
	ld [wC007], a
	ld a, $90
	ld [wC008], a
	ld [wC00C], a
	ld a, $10
	ld [wC009], a
	add a, $08
	ld [wC00D], a
	ld a, [wC41F]
	sla a
	add a, $20
	ld [wC00A], a
	inc a
	ld [wC00E], a
	ld a, $00
	ld [wC00B], a
	ld [wC00F], a
	ld a, [wC422]
	and a
	jr nz, Jump_15_5167
	ld a, [wD90C]
	inc a
	ld [wD90C], a
	and $10
	ret nz
	ld a, [wC41B]
	swap a
	add a, $21
	ld [wC010], a
	ld a, [wC41C]
	sla a
	sla a
	sla a
	add a, $10
	ld [wC011], a
	ld a, $bb
	ld [wC012], a
	ld a, $00
	ld [wC013], a
Jump_15_5167:
	ret

Call_15_5168:
	ldh a, [hJoypadPressed]
	and $f3
	ld [wC4EB], a
	ld a, $20
	jr nz, Jump_15_518d
	ld a, [wC4EA]
	and a
	jr z, Jump_15_517e
	dec a
	ld [wC4EA], a
	ret
Jump_15_517e:
	ld a, [wC422]
	and a
	ret nz
	ldh a, [hJoypadHeld]
	and $f3
	ld [wC4EB], a
	ret z
	ld a, $06
Jump_15_518d:
	ld [wC4EA], a
	ret

Call_15_5191:
	sla a
	ld c, a
	ld b, $00
	ld hl, Data_15_4e19
	add hl, bc
	ld a, [hli]
	ld h, [hl]
	ld l, a
	ld de, wD580
	ld bc, $00e0
	call Call_1441
	ld de, wD7C0
	ld bc, $00e0
	call Call_1441
	ld a, $01
	ld [wC423], a
	ld a, $80
	ld [wC425], a
	ld a, $d4
	ld [wC426], a
	ld a, $c0
	ld [wC427], a
	ld a, $d6
	ld [wC428], a
	ret
Data_15_51c9:
	db $ff, $f3, $ff, $ff, $f6, $f7, $f5, $f8, $f9, $ff, $fb, $ff, $fc, $ff, $f4, $ff
	db $ff, $fd, $ff, $ff
Data_15_51dd:
	db $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $0c, $04, $04, $04, $04
	db $04, $04, $04, $04, $04, $04, $04, $04, $04, $0c, $04, $04, $04, $04, $04, $0c
	db $04, $04, $04, $04, $04, $0c, $04, $04, $04, $04, $04, $04, $04, $04, $04, $04
	db $04, $04, $04, $0c, $04, $04, $04, $04, $04, $0c, $04, $04, $04, $04, $04, $00
	db $00, $00, $00, $00, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01
	db $01, $01, $01, $00, $00, $00, $00, $00, $03, $03, $03, $03, $03
	ds 30, $00
	db $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $00
	db $00, $00, $00, $00, $03, $03, $03, $03, $03
	ds 82, $00
	db $30, $30, $40, $40, $10, $10, $20, $20, $00, $00, $00, $00, $00, $80, $85, $81
	db $81, $81, $81, $81, $00, $82, $83, $84, $84, $00

Call_15_52dd:
	push bc
	ld a, [wC419]
	cp $04
	jr nz, Jump_15_5303
	ld b, $00
	ld a, [wC41A]
	ld c, a
	ld hl, Data_15_51c9
	add hl, bc
	ld a, [hl]
	sub $f5
	cp $05
	ld a, [hl]
	jr nc, Jump_15_531b
	ld a, [wC191]
	and $a0
	ld a, [hl]
	jr nz, Jump_15_531b
	ld a, $ff
	jr Jump_15_531b
Jump_15_5303:
	ld c, $00
	ld a, [wC419]
	srl a
	rr c
	srl a
	rr c
	ld b, a
	ld a, [wC41A]
	add a, c
	ld c, a
	ld hl, wD580
	add hl, bc
	ld a, [hl]
Jump_15_531b:
	ld [wC420], a
	ld c, a
	ld b, $00
	ld hl, Data_15_51dd
	add hl, bc
	ld a, [hl]
	ld [wC421], a
	ld a, [wC420]
	pop bc
	ret
Data_15_532e:
	db $01, $02, $04, $08

Call_15_5332:
	ld a, [wC421]
	bit 7, a
	jp nz, Jump_15_5429
	and $70
	jp z, Jump_15_53b2
	swap a
	dec a
	ld c, a
	ld b, $00
	ld hl, Data_15_532e
	add hl, bc
	ld a, [hl]
	ld e, a
	ld a, [wC41B]
	and a
	ld a, [wC41C]
	jr nz, Jump_15_535f
	and a
	jr nz, Jump_15_535f
Jump_15_5357:
	xor a
	ldh [hFFF2], a
	ld a, $30
	ldh [hFFF3], a
	ret
Jump_15_535f:
	dec a
	cp $ff
	jr nz, Jump_15_536d
	ld a, [wC41B]
	dec a
	ld [wC41B], a
	ld a, $11
Jump_15_536d:
	ld [wC41C], a
	ld c, $00
	ld a, [wC41B]
	srl a
	rr c
	srl a
	rr c
	ld b, a
	ld a, [wC41C]
	add a, c
	ld c, a
	ld hl, wD4A1
	add hl, bc
	ld a, l
	ldh [hFF97], a
	ld a, h
	ldh [hFF98], a
	ld bc, $0020
	add hl, bc
	ld a, [hl]
	ld c, a
	ld hl, Data_15_51dd
	add hl, bc
	ld a, [hl]
	and e
	jr nz, Jump_15_53a4
	xor a
	ldh [hFFF2], a
	ld a, $30
	ldh [hFFF3], a
	jr Jump_15_53fa
Jump_15_53a4:
	ldh a, [hFF97]
	ld l, a
	ldh a, [hFF98]
	ld h, a
	ld a, [wC420]
	inc a
	ld [hl], a
	jp Jump_15_53dd
Jump_15_53b2:
	ld a, [wC422]
	and a
	jr nz, Jump_15_5357
	ld c, $00
	ld a, [wC41B]
	srl a
	rr c
	srl a
	rr c
	ld b, a
	ld a, [wC41C]
	add a, c
	ld c, a
	ld hl, wD4A1
	add hl, bc
	xor a
	ld [hl], a
	ld a, l
	add a, $20
	ld l, a
	ld a, h
	adc a, $00
	ld h, a
	ld a, [wC420]
	ld [hl], a
Jump_15_53dd:
	ld a, $01
	ld [wC423], a
	ld a, $80
	ld [wC425], a
	ld a, $d4
	ld [wC426], a
	ld a, $c0
	ld [wC427], a
	ld a, $d6
	ld [wC428], a
	ld a, $48
	ldh [hFFF4], a
Jump_15_53fa:
	ld a, [wC41C]
	inc a
	cp $12
	jr nz, Jump_15_5425
	ld a, [wC41B]
	cp $02
	jr nz, Jump_15_5420
Jump_15_5409:
	ld a, $12
	ld [wC41C], a
	ld a, $01
	ld [wC422], a
	ld a, $11
	ld [wC41A], a
	ld a, $04
	ld [wC419], a
	jp Call_15_52dd
Jump_15_5420:
	inc a
	ld [wC41B], a
	xor a
Jump_15_5425:
	ld [wC41C], a
	ret
Jump_15_5429:
	ld a, [wC421]
	and $0f
	rst $00
JumpTable_15_542f:
	dw Jump_15_543b
	dw Jump_15_544b
	dw Jump_15_54a4
	dw Jump_15_54c3
	dw Jump_15_5514
	dw Jump_15_55c0
Jump_15_543b:
	ld a, $47
	ldh [hFFF2], a
	ld a, [wC41F]
	inc a
	and $01
	ld [wC41F], a
	jp Call_15_5191
Jump_15_544b:
	ld a, [wC41B]
	and a
	ld a, [wC41C]
	jr nz, Jump_15_5457
	and a
	jr z, Jump_15_5468
Jump_15_5457:
	dec a
	cp $ff
	jr nz, Jump_15_5465
	ld a, [wC41B]
	dec a
	ld [wC41B], a
	ld a, $11
Jump_15_5465:
	ld [wC41C], a
Jump_15_5468:
	ld c, $00
	ld a, [wC41B]
	srl a
	rr c
	srl a
	rr c
	ld b, a
	ld a, [wC41C]
	add a, c
	ld c, a
	ld hl, wD4A1
	add hl, bc
	ld a, l
	ldh [hFF97], a
	ld a, h
	ldh [hFF98], a
	ld bc, $0020
	add hl, bc
	ld a, [hl]
	sub $0b
	cp $07
	jr c, Jump_15_5497
	ld a, $30
	ldh [hFFF3], a
	jp Jump_15_53fa
Jump_15_5497:
	ldh a, [hFF97]
	ld l, a
	ldh a, [hFF98]
	ld h, a
	ld a, [wC420]
	ld [hl], a
	jp Jump_15_53dd
Jump_15_54a4:
	ld a, [wC41B]
	cp $02
	jr z, Jump_15_54b8
	inc a
	ld [wC41B], a
	xor a
	ld [wC41C], a
	ld a, $3d
	ldh [hFFF3], a
	ret
Jump_15_54b8:
	ld a, $30
	ldh [hFFF3], a
	ret
Data_15_54bd:
	db $ff, $12
Data_15_54bf:
	db $00, $02
Data_15_54c1:
	db $11, $00
Jump_15_54c3:
	ld bc, $0001
	ld a, [wC422]
	and a
	jr z, Jump_15_54dc
	ld a, c
	and a
	jr z, Call_15_54d8
	xor a
	ldh [hFFF2], a
	ld a, $30
	ldh [hFFF3], a
	ret

Call_15_54d8:
	xor a
	ld [wC422], a
Jump_15_54dc:
	ld hl, Data_15_4fdd
	add hl, bc
	ld a, [wC41C]
	add a, [hl]
	ld hl, Data_15_54bd
	add hl, bc
	cp [hl]
	jr nz, Jump_15_550c
	ld hl, Data_15_54bf
	add hl, bc
	ld a, [wC41B]
	cp [hl]
	jr nz, Jump_15_54fc
	ld a, c
	and a
	jr z, Jump_15_5514
	jp Jump_15_5409
Jump_15_54fc:
	ld hl, Data_15_4fdd
	add hl, bc
	ld a, [wC41B]
	add a, [hl]
	ld [wC41B], a
	ld hl, Data_15_54c1
	add hl, bc
	ld a, [hl]
Jump_15_550c:
	ld [wC41C], a
	ld a, $44
	ldh [hFFF2], a
	ret
Jump_15_5514:
	ld a, $3d
	ldh [hFFF3], a
	ld a, [wC432]
	rst $00
JumpTable_15_551c:
	dw Jump_15_552e
	dw Jump_15_552f
	dw Jump_15_5530
	dw Call_15_5588
	dw Jump_15_559f
	dw Jump_15_55a0
	dw Jump_15_55b3
	dw Jump_15_55b3
	dw Call_15_5588
Jump_15_552e:
	ret
Jump_15_552f:
	ret
Jump_15_5530:
	call Call_15_554f
	ld a, $15
	rst $10
	dwb Call_07_5dfc
	ld a, [wC416]
	ldh [hGameState], a
	ld a, [wD900]
	cp $05
	jr nz, Jump_15_554a
	ld a, $0b
	ldh [hFFB6], a
	ret
Jump_15_554a:
	ld a, $09
	ldh [hFFB6], a
	ret

Call_15_554f:
	ld hl, wD4A1
	ld de, wC472
	ld c, $03
Jump_15_5557:
	ld b, $12
Jump_15_5559:
	ld a, [hli]
	ld [de], a
	inc de
	inc de
	dec b
	jr nz, Jump_15_5559
	ld a, l
	add a, $2e
	ld l, a
	ld a, h
	adc a, $00
	ld h, a
	dec c
	jr nz, Jump_15_5557
	ld hl, wD4C1
	ld de, wC471
	ld c, $03
Jump_15_5573:
	ld b, $12
Jump_15_5575:
	ld a, [hli]
	ld [de], a
	inc de
	inc de
	dec b
	jr nz, Jump_15_5575
	ld a, l
	add a, $2e
	ld l, a
	ld a, h
	adc a, $00
	ld h, a
	dec c
	jr nz, Jump_15_5573
	ret

Call_15_5588:
	call Call_15_554f
	ld a, $15
	rst $10
	dwb Call_07_5eb7
	ld a, [wC416]
	ldh [hGameState], a
	ld a, $0f
	ldh [hFFB6], a
	xor a
	ld [wD90C], a
	ret
Jump_15_559f:
	ret
Jump_15_55a0:
	call Call_15_554f
	ld a, $15
	rst $10
	dwb Call_07_5f38
	ld a, [wC416]
	ldh [hGameState], a
	ld a, $03
Data_15_55b0:
	ldh [hFFB6], a
	ret
Jump_15_55b3:
	call Call_15_5588
	ldh a, [hJoypadPressed]
	bit 1, a
	ret nz
	ld a, $09
	ldh [hFFB6], a
	ret
Jump_15_55c0:
	ld hl, wD4A1
	ld c, $06
Jump_15_55c5:
	ld b, $12
	xor a
Jump_15_55c8:
	ld [hli], a
	dec b
	jr nz, Jump_15_55c8
	ld a, l
	adc a, $0e
	ld l, a
	ld a, h
	adc a, $00
	ld h, a
	dec c
	jr nz, Jump_15_55c5
	xor a
	ld [wC41B], a
	ld [wC41C], a
	ld [wC422], a
	ld [wD90C], a
	ld a, $01
	ld [wC423], a
	ld a, $80
	ld [wC425], a
	ld a, $d4
	ld [wC426], a
	ld a, $c0
	ld [wC427], a
	ld a, $d6
	ld [wC428], a
	ld a, $24
	ldh [hFFF3], a
	ret
Jump_15_5602:
	xor a
	ld [wCB5D], a
	xor a
	ld [wCDE1], a
	jp Jump_15_560d
Jump_15_560d:
	ld a, $09
	ld [wCDF4], a
	ld a, [wC432]
	rst $00
JumpTable_15_5616:
	dw Jump_15_5628
	dw Jump_15_563f
	dw Jump_15_5652
	dw Jump_15_56a6
	dw Jump_15_56d5
	dw Jump_15_56df
	dw Jump_15_56bd
	dw Jump_15_56bd
	dw Jump_15_56a6
Jump_15_5628:
	ld a, [wCDE1]
	and a
	jr nz, Jump_15_5638
	ld a, [wC416]
	ldh [hGameState], a
	ld a, $01
	ldh [hFFB6], a
	ret
Jump_15_5638:
	ld a, $07
	ldh [hFFB6], a
	jp Call_15_5bef
Jump_15_563f:
	ld a, [wCDE1]
	and a
	jr nz, Jump_15_564f
	ld a, [wC416]
	ldh [hGameState], a
	ld a, $03
	ldh [hFFB6], a
	ret
Jump_15_564f:
	jp Jump_15_5638
Jump_15_5652:
	ld a, [wC431]
	and a
	jr z, Jump_15_5676
	ld a, [wD900]
	cp $05
	jr nz, Jump_15_5668
	ld a, $18
	ldh [hGameState], a
	xor a
	ld [wC0C1], a
	ret
Jump_15_5668:
	ld a, [wC416]
	ldh [hGameState], a
	ld a, $09
	ldh [hFFB6], a
	xor a
	ld [wC431], a
	ret
Jump_15_5676:
	ld a, [wCDE1]
	and a
	jr z, Jump_15_568c
	cp $01
	jr nz, Jump_15_5686
Jump_15_5680:
	ld a, [wC4E1]
	ld [wCDF4], a
Jump_15_5686:
	call Call_15_5779
	jp Jump_15_5638
Jump_15_568c:
	ld a, [wD900]
	cp $05
	jr nz, Jump_15_569c
	ld a, $18
	ldh [hGameState], a
	xor a
	ld [wC0C1], a
	ret
Jump_15_569c:
	ld a, [wC416]
	ldh [hGameState], a
	ld a, $01
	ldh [hFFB6], a
	ret
Jump_15_56a6:
	ld a, [wCDE1]
	and a
	jr nz, Jump_15_56ba
	ld a, [wC416]
	ldh [hGameState], a
	ld a, $09
	ldh [hFFB6], a
	xor a
	ld [wC431], a
	ret
Jump_15_56ba:
	jp Jump_15_5638
Jump_15_56bd:
	ld a, [wCDE1]
	and a
	jr nz, Jump_15_56d2
	ld a, [wC416]
	ldh [hGameState], a
	ld a, [wC417]
	ldh [hFFB6], a
	xor a
	ld [wC431], a
	ret
Jump_15_56d2:
	jp Jump_15_5638
Jump_15_56d5:
	ld a, [wC416]
	ldh [hGameState], a
	ld a, $01
	ldh [hFFB6], a
	ret
Jump_15_56df:
	ld a, [wCDE1]
	and a
	jr nz, Jump_15_56f2
	ld a, $41
	ldh [hGameState], a
	ld a, $01
	ldh [hFFB6], a
	xor a
	ld [wC431], a
	ret
Jump_15_56f2:
	ld a, [wC500]
	rst $00
JumpTable_15_56f6:
	dw Jump_15_5706
	dw Jump_15_571e
	dw Jump_15_5749
	dw Jump_15_574a
	dw Jump_15_574b
	dw Jump_15_574c
	dw Jump_15_5777
	dw Jump_15_5778
Jump_15_5706:
	ld a, [wCDE1]
	cp $01
	jr nz, Jump_15_5716
	ld a, [wC4E1]
	and a
	jr z, Jump_15_5716
	ld [wCDF4], a
Jump_15_5716:
	ld a, $15
	call Call_15fd
	jp Jump_15_5638
Jump_15_571e:
	ld a, [wCDE1]
	cp $01
	jr nz, Jump_15_572b
	ld a, [wC4E1]
	ld [wCDF4], a
Jump_15_572b:
	ld a, [wC433]
	ld l, a
	ld a, [wC434]
	ld h, a
	ld a, [wC435]
	ld [wC415], a
	ld a, $15
	call Call_1570
	ld a, l
	ld [wC433], a
	ld a, h
	ld [wC434], a
	jp Jump_15_5638
Jump_15_5749:
	ret
Jump_15_574a:
	ret
Jump_15_574b:
	ret
Jump_15_574c:
	ld a, [wCDE1]
	cp $01
	jr nz, Jump_15_5759
	ld a, [wC4E1]
	ld [wCDF4], a
Jump_15_5759:
	ld a, [wC433]
	ld l, a
	ld a, [wC434]
	ld h, a
	ld a, [wC435]
	ld [wC415], a
	ld a, $15
	call Call_1570
	ld a, l
	ld [wC433], a
	ld a, h
	ld [wC434], a
	jp Jump_15_5638
Jump_15_5777:
	ret
Jump_15_5778:
	ret

Call_15_5779:
	ld a, [wC433]
	ld l, a
	ld a, [wC434]
	ld h, a
	ld a, [wC435]
	ld [wC415], a
	ld a, $15
	call Call_1570
	ld a, l
	ld [wC433], a
	ld a, h
	ld [wC434], a
	ld a, [wD927]
	cp $03
	ret nz
	ld a, [wC436]
	ld l, a
	ld a, [wC437]
	ld h, a
	ld a, [wC438]
	ld [wC415], a
	ld a, $02
	ldh [rSVBK], a
	ld de, wD800
	ld bc, $0800
	ld a, $15
	call Call_1432
	ld de, wD000
	ld bc, $0800
	ld a, $15
	call Call_1432
	ld a, $00
	ldh [rSVBK], a
	ld a, l
	ld [wC436], a
	ld a, h
	ld [wC437], a
	ret
Jump_15_57cf:
	ld a, $00
	ld [wCB03], a
	ld a, $0c
	ld [wCB5E], a
	ld hl, wC401
	inc [hl]
	ld a, $0b
	ldh [hFFB6], a
	ret
Jump_15_57e2:
	xor a
	ld [wCB05], a
	ld [wCB06], a
	ld [wCDE0], a
	ld [wC401], a
	ld [wCDF6], a
	ld [wCDF7], a
	ld a, $ff
	ld [wC40D], a
	ld a, $0f
	ld [wC3FE], a
	ld a, $01
	ld [wC3FF], a
	ld a, $01
	ld [wCB17], a
	ld a, $e4
	ld [wCB18], a
	ld a, $7f
	ld [wCB07], a
	ld a, [wCDF3]
	and $7f
	ld [wCDE1], a
	ld b, $10
	ld a, [wCDE1]
	cp $01
	jr nz, Jump_15_5826
	ld b, $13
Jump_15_5826:
	ld a, b
	ld [wCB16], a
	ld a, $07
	ldh [hFFB6], a
	ret
Jump_15_582f:
	ret
Jump_15_5830:
	ld a, [wCDF3]
	and $7f
	ld b, a
	ld a, [wCDE1]
	sub b
	ld [wC40F], a
	jr z, Jump_15_5848
	call Call_15_5bef
	ld a, [wCDF6]
	and a
	jr nz, Jump_15_5871
Jump_15_5848:
	call Call_15_5d21
	cp $f0
	jr z, Jump_15_5870
	cp $ff
	jr z, Jump_15_5886
	ld a, [wC40F]
	and a
	jr nz, Jump_15_5862
	call Call_15_5bef
	ld a, [wCDF6]
	and a
	jr nz, Jump_15_5871
Jump_15_5862:
	ldh a, [hFFB6]
	inc a
	ld [wCB5E], a
	xor a
	ld [wCB5F], a
	ld a, $0b
	ldh [hFFB6], a
Jump_15_5870:
	ret
Jump_15_5871:
	ld a, [wCDF7]
	and a
	jr z, Jump_15_587c
	ld a, $13
	ldh [hFFB6], a
	ret
Jump_15_587c:
	ld a, $3c
	ld [wC40D], a
	ld a, $12
	ldh [hFFB6], a
	ret
Jump_15_5886:
	ld a, $0c
	ldh [hFFB6], a
	ld hl, wC401
	inc [hl]
	ret
Jump_15_588f:
	call Call_15_5bef
	ld a, [wCDF6]
	and a
	jr nz, Jump_15_58d6
	ld a, [wCB05]
	cp $ff
	jp z, Jump_15_57cf
	ld a, [wCB0A]
	and a
	jr z, Jump_15_58b8
	ld a, [wCB03]
	cp $03
	jr z, Jump_15_58b8
	cp $01
	jr z, Jump_15_58b8
	cp $07
	jr z, Jump_15_58d5
	jp Jump_15_57cf
Jump_15_58b8:
	ld a, $01
	ld [wCB4E], a
	ld hl, wCB60
	ld a, [wCDE0]
	ld a, [wCDF4]
	call Call_15_5df6
	cp $ff
	jp z, Jump_15_57cf
	cp $f0
	ret z
	ld hl, hFFB6
	inc [hl]
Jump_15_58d5:
	ret
Jump_15_58d6:
	ld a, [wCDF7]
	and a
	jr z, Jump_15_58e1
	ld a, $13
	ldh [hFFB6], a
	ret
Jump_15_58e1:
	ld a, $3c
	ld [wC40D], a
	ld a, $12
	ldh [hFFB6], a
	ret
Jump_15_58eb:
	call Call_15_5bef
	ld a, [wCDF6]
	and a
	jr nz, Jump_15_5939
	ld a, [wCB05]
	cp $ff
	jp z, Jump_15_57cf
	ld a, [wCB0A]
	and a
	jr z, Jump_15_590f
	ld a, [wCB03]
	cp $02
	jr z, Jump_15_590f
	cp $01
	jr z, Jump_15_590f
	jr Jump_15_5938
Jump_15_590f:
	ld a, [wCB05]
	bit 1, a
	jr nz, Jump_15_5938
	call Call_15_5daf
	cp $ff
	jp z, Jump_15_57cf
	cp $f0
	ret z
	ld a, $01
	ld [wCDF7], a
	ld a, $03
	ld [wCB1A], a
	xor a
	ld [wCB5F], a
	ld a, $0b
	ldh [hFFB6], a
	ld a, $0a
	ld [wCB5E], a
Jump_15_5938:
	ret
Jump_15_5939:
	ld a, $0f
	ldh [hFFB6], a
	ret
Jump_15_593e:
	call Call_15_5bb5
	ld a, [wCB05]
	cp $ff
	jp z, Jump_15_57cf
	ld a, [wCB0A]
	and a
	jr z, Jump_15_595c
	ld a, [wCB03]
	cp $01
	jr z, Jump_15_595c
	cp $03
	jr z, Jump_15_595c
	jr Jump_15_597c
Jump_15_595c:
	call Call_15_5d3c
	cp $f0
	jr z, Jump_15_597c
	cp $ff
	jr z, Jump_15_597d
	xor a
	ld [wCB17], a
	ld a, $03
	ld [wCB16], a
	ld [wCB5F], a
	ld a, $15
	ldh [hFFB6], a
	ld a, $16
	ld [wCB5E], a
Jump_15_597c:
	ret
Jump_15_597d:
	ld a, $0c
	ldh [hFFB6], a
	ld hl, wC401
	inc [hl]
	ret
Jump_15_5986:
	call Call_15_5bb5
	ld a, [wCB05]
	cp $ff
	jp z, Jump_15_57cf
	ld a, [wCB0A]
	and a
	jr z, Jump_15_59a9
	ld a, [wCB03]
	cp $03
	jr z, Jump_15_59a9
	cp $01
	jr z, Jump_15_59a9
	cp $07
	jr z, Jump_15_59c9
	jp Jump_15_57cf
Jump_15_59a9:
	ld a, $01
	ld [wCB4E], a
	ld hl, wCB60
	ld a, [wCDE0]
	ld a, $00
	call Call_15_5df6
	cp $ff
	jp z, Jump_15_57cf
	cp $f0
	ret z
	xor a
	ld [wC411], a
	ld a, $14
	ldh [hFFB6], a
Jump_15_59c9:
	ret
Jump_15_59ca:
	call Call_15_5bb5
	ld a, [wC411]
	and a
	jr nz, Jump_15_5a05
	ld a, [wCB05]
	cp $ff
	jp z, Jump_15_57cf
	ld a, [wCB0A]
	and a
	jr z, Jump_15_59ee
	ld a, [wCB03]
	cp $01
	jr z, Jump_15_59ee
	cp $02
	jr z, Jump_15_59ee
	jr Jump_15_5a2d
Jump_15_59ee:
	ld a, [wCB05]
	bit 1, a
	jr nz, Jump_15_5a2d
	call Call_15_5daf
	cp $ff
	jp z, Jump_15_57cf
	cp $f0
	ret z
	ld a, $01
	ld [wC411], a
Jump_15_5a05:
	ld a, [wC40D]
	and a
	jr nz, Jump_15_5a2d
	ld a, $03
	ld [wCB1A], a
	xor a
	ld [wCB5F], a
	ld a, $15
	ldh [hFFB6], a
	ld a, $17
	ld [wCB5E], a
	xor a
	ld [wCDE0], a
	ld [wCB05], a
	ld [wCB06], a
	ld [wCB03], a
	ld [wCDE1], a
Jump_15_5a2d:
	ret
Jump_15_5a2e:
	call Call_15_5bb5
	ld hl, wCB5F
	inc [hl]
	ld a, [hl]
	cp $06
	jr c, Jump_15_5a41
	xor a
	ld [hl], a
	ld a, [wCB5E]
	ldh [hFFB6], a
Jump_15_5a41:
	ret
Jump_15_5a42:
	call Call_15_5bb5
	ld a, [wCB05]
	cp $ff
	jp z, Jump_15_57cf
	bit 3, a
	jp nz, Jump_15_5a6b
	bit 1, a
	jp nz, Jump_15_5a6b
	xor a
	ld [wCDE0], a
	ld [wCB05], a
	ld [wCB06], a
	ld [wCB03], a
	ld [wCDE1], a
	ld a, $0e
	ldh [hFFB6], a
Jump_15_5a6b:
	ret
Jump_15_5a6c:
	call Call_15_5bb5
	ld a, [wC40D]
	and a
	jr nz, Jump_15_5a8f
	xor a
	ld [wCDE0], a
	ld [wCB05], a
	ld [wCB06], a
	ld [wCB03], a
	ld [wCDE1], a
	ld [wCB0A], a
	ld [wCB08], a
	ld a, $0e
	ldh [hFFB6], a
Jump_15_5a8f:
	ret
Jump_15_5a90:
	call Call_15_5bb5
	ld a, [wCB05]
	cp $ff
	jp z, Jump_15_57cf
	ld a, [wCB0A]
	and a
	jr z, Jump_15_5aa3
	jr Jump_15_5abe
Jump_15_5aa3:
	call Call_15_5f42
	cp $ff
	jp z, Jump_15_57cf
	cp $f0
	ret z
	xor a
	ld [wCB17], a
	ld [wC411], a
	ld a, $03
	ld [wCB16], a
	ld a, $10
	ldh [hFFB6], a
Jump_15_5abe:
	ret
Jump_15_5abf:
	call Call_15_5bb5
	ld a, [wC411]
	and a
	jr nz, Jump_15_5af6
	ld a, [wCB05]
	cp $ff
	jp z, Jump_15_57cf
Data_15_5ad0:
	ld a, [wCB0A]
	and a
	jr z, Jump_15_5adf
	ld a, [wCB03]
	cp $02
	jr z, Jump_15_5adf
	jr Jump_15_5b10
Jump_15_5adf:
	ld a, [wCB05]
	bit 1, a
	jr nz, Jump_15_5b10
	call Call_15_5daf
	cp $ff
	jp z, Jump_15_57cf
	cp $f0
	ret z
	ld a, $01
	ld [wC411], a
Jump_15_5af6:
	ld a, [wC40D]
	and a
	jr nz, Jump_15_5b10
	xor a
	ld [wCDE0], a
	ld [wCB05], a
	ld [wCB06], a
	ld [wCB03], a
	ld [wCDE1], a
	ld a, $0e
	ldh [hFFB6], a
Jump_15_5b10:
	ret
Jump_15_5b11:
	call Call_15_5bef
	ld a, [wCDF6]
	and a
	jr nz, Jump_15_5b6c
	ld a, [wCB05]
	cp $ff
	jp z, Jump_15_57cf
	bit 3, a
	jp nz, Jump_15_5b6b
	bit 1, a
	jp nz, Jump_15_5b6b
	ld a, [wCDE1]
	dec a
	ld [wCDE1], a
	ld b, a
	cp $00
	jp z, Jump_15_5b51
	cp $01
	ld a, $00
	jr nz, Jump_15_5b41
	ld a, $03
Jump_15_5b41:
	ld [wCB16], a
	xor a
	ld [wCDE0], a
	ld [wCB05], a
	ld [wCB06], a
	ld [wCB03], a
Jump_15_5b51:
	ld a, b
	and a
	jr nz, Jump_15_5b63
	ld a, $6e
	ldh [hFFF2], a
	ld a, $3c
	ld [wC40F], a
	ld a, $11
	ldh [hFFB6], a
	ret
Jump_15_5b63:
	ld a, $0e
	ldh [hFFB6], a
	xor a
	ld [wCB03], a
Jump_15_5b6b:
	ret
Jump_15_5b6c:
	ld a, $0f
	ldh [hFFB6], a
	ret
Jump_15_5b71:
	call Call_15_5bef
	ld a, [wCDF6]
	and a
	jr nz, Jump_15_5b8b
	ld hl, wCB5F
	inc [hl]
	ld a, [hl]
	cp $06
	jr c, Jump_15_5b8a
	xor a
	ld [hl], a
	ld a, [wCB5E]
	ldh [hFFB6], a
Jump_15_5b8a:
	ret
Jump_15_5b8b:
	ld a, [wCDF7]
	and a
	jr z, Jump_15_5b96
	ld a, $13
	ldh [hFFB6], a
	ret
Jump_15_5b96:
	ld a, $3c
	ld [wC40D], a
	ld a, $12
	ldh [hFFB6], a
	ret
Data_15_5ba0:
	db $50, $40, $d0, $0e, $50, $48, $d2, $0e, $50, $50, $d4, $0e, $50, $58, $d6, $0e
	db $50, $60, $d8, $0e, $ff

Call_15_5bb5:
	ld a, [wC40D]
	and a
	jr z, Jump_15_5bbf
	dec a
	ld [wC40D], a
Jump_15_5bbf:
	ld de, Data_15_5ba0
	ld hl, wC000
Jump_15_5bc5:
	ld a, [de]
	cp $ff
	ret z
	ld [hli], a
	inc de
	ld a, [de]
	ld [hli], a
	inc de
	ld a, [de]
	ld [hli], a
	inc de
	ld a, [de]
	ld [hli], a
	inc de
	jr Jump_15_5bc5
Data_15_5bd6:
	db $50, $3e, $e0, $0e, $50, $46, $e2, $0e, $50, $4e, $e4, $0e, $50, $56, $e6, $0e
	db $53, $5e, $e8, $0e, $53, $66, $ea, $0e, $ff

Call_15_5bef:
	ld a, [wDE68]
	cp $77
	jr z, Jump_15_5bfb
	ld a, $77
	ld [wDE68], a
Jump_15_5bfb:
	ld a, [wCDF3]
	and $7f
	cp $01
	jr z, Jump_15_5c1c
	ldh a, [hJoypadPressed]
	and $02
	jr z, Jump_15_5c1c
	ld a, $ff
	ld [wC40D], a
	ld [wDE68], a
	ld a, $30
	ldh [hFFF3], a
	ld a, $01
	ld [wCDF6], a
	ret
Jump_15_5c1c:
	ld de, Data_15_5bd6
	ld hl, wC000
Jump_15_5c22:
	ld a, [de]
	cp $ff
	jr nz, Jump_15_5c4e
	ldh a, [hFrameCounter]
	and $01
	jr nz, Jump_15_5c4d
	ld a, [wC3FE]
	and a
	ld c, a
	jr nz, Jump_15_5c3b
	ld a, $01
	ld [wC3FF], a
	jr Jump_15_5c44
Jump_15_5c3b:
	cp $0f
	jr nz, Jump_15_5c44
	ld a, $ff
	ld [wC3FF], a
Jump_15_5c44:
	ld a, [wC3FF]
	add a, c
	and $0f
	ld [wC3FE], a
Jump_15_5c4d:
	ret
Jump_15_5c4e:
	ld b, a
	ld a, [wC3FE]
	add a, b
	ld [hli], a
	inc de
	ld a, [de]
	ld [hli], a
	inc de
	ld a, [de]
	ld [hli], a
	inc de
	ld a, [de]
	ld [hli], a
	inc de
	jr Jump_15_5c22
	db $50, $40, $ec, $0e, $50, $48, $ee, $0e, $50, $50, $f0, $0e, $50, $58, $f2, $0e
	db $50, $60, $f4, $0e, $50, $68, $f6, $0e, $ff, $50, $40, $ec, $0e, $50, $48, $ee
	db $0e, $50, $50, $f0, $0e, $50, $58, $f2, $0e, $50, $60, $f4, $0e, $50, $68, $f8
	db $0e, $ff, $50, $40, $ec, $0e, $50, $48, $ee, $0e, $50, $50, $f0, $0e, $50, $58
	db $f2, $0e, $50, $60, $f4, $0e, $50, $68, $fa, $0e, $ff, $50, $40, $ec, $0e, $50
	db $48, $ee, $0e, $50, $50, $f0, $0e, $50, $58, $f2, $0e, $50, $60, $f4, $0e, $50
	db $68, $fc, $0e, $ff, $60, $5c, $79, $5c, $92, $5c, $ab, $5c
Jump_15_5ccc:
	ldh a, [hJoypadPressed]
	and a
	jr z, Jump_15_5cd6
	ld a, $0d
	ldh [hFFB6], a
	ret
Jump_15_5cd6:
	ld a, [wC401]
	and a
	jr z, Jump_15_5ce9
	dec a
	ld [wC401], a
	ld a, $ff
	ld [wDE68], a
	ld a, $30
	ldh [hFFF3], a
Jump_15_5ce9:
	ld a, [wCB5D]
	sla a
	add a, $c4
	ld l, a
	ld a, $5c
	adc a, $00
	ld h, a
	ld e, [hl]
	inc hl
	ld d, [hl]
	ld hl, wC000
Jump_15_5cfc:
	ld a, [de]
	cp $ff
	ret z
	ld [hli], a
	inc de
	ld a, [de]
	ld [hli], a
	inc de
	ld a, [de]
	ld [hli], a
	inc de
	ld a, [de]
	ld [hli], a
	inc de
	jr Jump_15_5cfc
Jump_15_5d0d:
	ld a, [wC40F]
	and a
	jr z, Jump_15_5d18
	dec a
	ld [wC40F], a
	ret
Jump_15_5d18:
	ld a, $0e
	ldh [hFFB6], a
	xor a
	ld [wCB03], a
	ret

Call_15_5d21:
	ld a, [wCB0A]
	and a
	jr z, Jump_15_5d2b
	call Call_15_5d57
	ret nc
Jump_15_5d2b:
	ld a, [wCB2A]
	cp $01
	jr nz, Jump_15_5d36
	call Call_15_5d57
	ret nc
Jump_15_5d36:
	call Call_15_5ff2
	jp Jump_15_60b2

Call_15_5d3c:
	ld a, [wCB0A]
	and a
	jr z, Jump_15_5d46
	call Call_15_5d57
	ret nc
Jump_15_5d46:
	ld a, [wCB03]
	cp $03
	jr nz, Jump_15_5d51
	call Call_15_5d57
	ret nc
Jump_15_5d51:
	call Call_15_5ff2
	jp Jump_15_60b2

Call_15_5d57:
	ld a, [wCB08]
	cp $02
	jr c, Jump_15_5da1
	call Call_15_5da5
	jr nz, Jump_15_5da1
	xor a
	ld [wCB1A], a
	ld [wCB2A], a
	inc a
	ld [wCB03], a
	ld a, [wCB05]
	cp $ff
	jr z, Jump_15_5d97
	bit 0, a
	jr nz, Jump_15_5d90
	bit 1, a
	jr nz, Jump_15_5d90
	and $f0
	jr z, Jump_15_5d9f
	xor a
	ld [wCB03], a
	ld [wCB2A], a
	ld a, [wCB05]
	call Call_15_60ee
	jr Jump_15_5d9f
Jump_15_5d90:
	scf
	ret
	db $af, $ea, $2a, $cb, $3d
Jump_15_5d97:
	inc a
	ld [wCB03], a
	dec a
	call Call_15_60ee
Jump_15_5d9f:
	and a
	ret
Jump_15_5da1:
	xor a
	ld a, $f0
	ret

Call_15_5da5:
	ld hl, wCB08
	ld a, [hl]
	cp $03
	ret z
	inc a
	ld [hl], a
	ret

Call_15_5daf:
	ld a, [wCB03]
	cp $01
	jr z, Jump_15_5dc9
	cp $02
	jr z, Jump_15_5dc9
	cp $03
	jr z, Jump_15_5dc9
	cp $06
	jr z, Jump_15_5dc9
	and a
	ld a, $ff
	ret z
Jump_15_5dc6:
	ld a, $f0
	ret
Jump_15_5dc9:
	ld a, [wCB15]
	and a
	jr nz, Jump_15_5dc6
	ld a, [wCB0A]
	and a
	jr z, Jump_15_5dd9
	call Call_15_5d57
	ret nc
Jump_15_5dd9:
	ld a, [wCB2A]
	cp $05
	jr z, Jump_15_5de4
	cp $02
	jr nz, Jump_15_5de8
Jump_15_5de4:
	call Call_15_5d57
	ret nc
Jump_15_5de8:
	ld a, [wCB05]
	cp $ff
	jp z, Call_15_60ee
	call Call_15_5fff
	jp Jump_15_60b2

Call_15_5df6:
	ld c, a
	ld a, [wCB03]
	and a
	ld a, [wCB05]
	jp z, Call_15_60ee
	ld a, [wCB03]
	cp $01
	jr z, Jump_15_5e0f
	cp $03
	jr z, Jump_15_5e0f
	ld a, $f0
	ret
Jump_15_5e0f:
	ld a, [wCB0A]
	and a
	jr nz, Jump_15_5e5f
	ld a, c
	inc a
	ld [wCB2C], a
	ld a, [wCB05]
	cp $ff
	jp z, Call_15_60ee
	ld a, [wCB2C]
	cp $01
	jp z, Jump_15_5f04
	ld a, [wCB31]
	ld [wCB4D], a
	and a
	jr z, Jump_15_5e53
	ld a, [wCB2C]
	dec a
	dec a
	ld c, a
	ld b, $00
	push hl
	ld hl, wCB44
	add hl, bc
	ld a, [hl]
	ld [wCB4D], a
	sla c
	ld b, $00
	ld hl, wCB32
	add hl, bc
	ld a, [hli]
	ld b, [hl]
	pop hl
	ld c, a
	jp Jump_15_5e56
Jump_15_5e53:
	ld bc, $0280
Jump_15_5e56:
	call Call_15_6120
	call Call_15_6056
	jp Jump_15_60b2
Jump_15_5e5f:
	ld a, [wCB08]
	cp $02
	ld a, $f0
	jp c, Jump_15_5f03
	call Call_15_5da5
	ld a, $f0
	jp nz, Jump_15_5f03
	ld hl, wCB2C
	ld a, [wCB05]
	ld c, a
	and $f0
	ld a, c
	jp nz, Jump_15_5ef0
	bit 1, a
	jp nz, Jump_15_5ea2
	bit 0, a
	jp nz, Jump_15_5ea2
	ld a, [hl]
	and a
	ld a, [wCB05]
	jr z, Jump_15_5efa
	ld a, [hl]
	cp $01
	jp z, Jump_15_5f04
	dec [hl]
	ld a, [wCDE0]
	inc a
	ld [wCDE0], a
	ld a, [wCB05]
	jr z, Jump_15_5efa
Jump_15_5ea2:
	ld a, [hl]
	cp $01
	ld a, $f0
	jp z, Jump_15_5f03
	ld bc, $0280
	ld a, [wCB31]
	ld [wCB4D], a
	and a
	jr z, Jump_15_5ed3
	ld a, [wCB2C]
	dec a
	dec a
	ld c, a
	ld b, $00
	push hl
	ld hl, wCB44
	add hl, bc
	ld a, [hl]
	ld [wCB4D], a
	sla c
	ld b, $00
	ld hl, wCB32
	add hl, bc
	ld a, [hli]
	ld b, [hl]
	pop hl
	ld c, a
Jump_15_5ed3:
	ld a, [wCB05]
	bit 1, a
	jp nz, Jump_15_5ee5
	ld a, $60
	ld [wCB1F], a
	ld a, $cb
	ld [wCB20], a
Jump_15_5ee5:
	ld a, [wCB1F]
	ld l, a
	ld a, [wCB20]
	ld h, a
	jp Jump_15_5e56
Jump_15_5ef0:
	push af
	ld a, $01
	ld [wCB14], a
	pop af
	call Call_15_60ee
Jump_15_5efa:
	push af
	xor a
	ld [wCB28], a
	ld [wCB0A], a
	pop af
Jump_15_5f03:
	ret
Jump_15_5f04:
	ld a, [wCB4E]
	and a
	ld a, [wCB05]
	jr z, Jump_15_5efa
	dec [hl]
	call Call_15_60a4
	jp Jump_15_60b2
	db $fa, $03, $cb, $fe, $01, $28, $0f, $fe, $03, $28, $0b, $fe, $06, $28, $07, $a7
	db $3e, $ff, $c8, $3e

Func_15_5f28:
	ldh a, [hFFC9]
	ld a, [wCB0A]
	and a
	jr z, Jump_15_5f34
	call Call_15_5d57
	ret nc
Jump_15_5f34:
	ld a, [wCB05]
	cp $ff
	jp z, Call_15_60ee
	call Call_15_60a4
	jp Jump_15_60b2

Call_15_5f42:
	ld a, [wCB03]
	cp $01
	jr z, Jump_15_5f54
	cp $03
	jr z, Jump_15_5f54
	and a
	ld a, $ff
	ret z
	ld a, $f0
	ret
Jump_15_5f54:
	ld a, [wCB0A]
	and a
	jr z, Jump_15_5f5e
	call Call_15_5d57
	ret nc
Jump_15_5f5e:
	ld a, [wCB2A]
	cp $04
	jr nz, Jump_15_5f69
	call Call_15_5d57
	ret nc
Jump_15_5f69:
	ld a, [wCB05]
	cp $ff
	jp z, Call_15_60ee
	call Call_15_608a
	jp Jump_15_60b2

Call_15_5f77:
	ld a, [wCB03]
	cp $01
	jr z, Jump_15_5f89
	cp $03
	jr z, Jump_15_5f89
	and a
	ld a, $ff
	ret z
	ld a, $f0
	ret
Jump_15_5f89:
	ld a, [wCB0A]
	and a
	jr z, Jump_15_5f93
	call Call_15_5d57
	ret nc
Jump_15_5f93:
	ld a, [wCB05]
	cp $ff
	jp z, Call_15_60ee
	call Call_15_6097
	jp Jump_15_60b2

Call_15_5fa1:
	ld [wCB29], a
	ld a, d
	ld [wCB28], a
	ld a, l
	ld [wCB1B], a
	ld [wCB1D], a
	ld a, h
	ld [wCB1C], a
	ld [wCB1E], a
	ld a, c
	ld [wCB21], a
	ld [wCB23], a
	ld a, b
	ld [wCB22], a
	ld [wCB24], a
	xor a
	ld [wCB08], a
	call Call_15_633a
	ret
Data_15_5fcc:
	db $88, $33
Data_15_5fce:
	db $01, $00, $00, $00, $01, $00, $00, $00
Data_15_5fd6:
	db $02, $00, $04, $00
Data_15_5fda:
	db $04, $00, $00, $00, $04, $00, $00, $00
Data_15_5fe2:
	db $08, $00, $00, $00, $08, $00, $00, $00
Data_15_5fea:
	db $0f, $00, $00, $00, $0f, $00, $00, $00

Call_15_5ff2:
	ld a, $01
	ld d, $00
	ld hl, Data_15_5fce
	ld bc, $0008
	jp Call_15_5fa1

Call_15_5fff:
	ld a, $02
	ld d, $00
	ld hl, wCB4F
	ld bc, $000c
	call Call_15_5fa1
	ld hl, Data_15_5fd6
	ld de, wCB4F
	ld bc, $0004
	call Call_1441
	ld de, $0006
	ld a, [wCB17]
	ld [wCB53], a
	call Call_15_604f
	ld a, [wCB16]
	ld [wCB54], a
	call Call_15_604f
	ld a, [wCB18]
	ld [wCB55], a
	call Call_15_604f
	ld a, [wCB07]
	ld [wCB56], a
	call Call_15_604f
	ld a, e
	ld [wCB57], a
	ld a, d
	ld [wCB58], a
	xor a
	ld [wCB59], a
	ld [wCB5A], a
	ret

Call_15_604f:
	add a, e
	ld e, a
	ld a, d
	adc a, $00
	ld d, a
	ret

Call_15_6056:
	ld a, l
	ld [wCB1F], a
	ld a, h
	ld [wCB20], a
	ld a, c
	ld [wCB25], a
	ld a, b
	ld [wCB26], a
	push bc
	ld a, $03
	ld d, $01
	ld hl, wCB4F
	ld bc, $0004
	call Call_15_5fa1
	ld a, [$5fda]
	ld [wCB4F], a
	ld a, [wCB4D]
	ld [wCB50], a
	pop bc
	ld a, c
	ld [wCB51], a
	ld a, b
	ld [wCB52], a
	ret

Call_15_608a:
	ld a, $04
	ld d, $00
	ld hl, Data_15_5fe2
	ld bc, $0008
	jp Call_15_5fa1

Call_15_6097:
	ld a, $05
	ld d, $00
	ld hl, Data_15_5fea
	ld bc, $0008
	jp Call_15_5fa1

Call_15_60a4:
	ld a, $06
	ld d, $01
	ld hl, Data_15_5fda
	ld bc, $0008
	jp Call_15_5fa1
	db $c9
Jump_15_60b2:
	ld a, [wCB03]
	cp $01
	jr z, Jump_15_60c5
	and a
	jr nz, Jump_15_60c3
	ld a, [wCB29]
	cp $01
	jr z, Jump_15_60cf
Jump_15_60c3:
	scf
	ret
Jump_15_60c5:
	ld a, [wCB29]
	cp $01
	jr z, Jump_15_60c3
	ld [wCB03], a
Jump_15_60cf:
	xor a
	ld [wCB08], a
	ld [wCB2A], a
	ld a, $01
	ld [wCB12], a
	ld [wCB0A], a
	ld a, [$5fcc]
	ldh [rSB], a
	ld a, $01
	ldh [rSC], a
	ld a, $81
	ldh [rSC], a
	ld a, $f0
	ret

Call_15_60ee:
	push af
	ld a, [wCB05]
	cp $ff
	jr z, Jump_15_610e
	bit 7, a
	jr z, Jump_15_60fe
	ld a, $00
	jr Jump_15_611b
Jump_15_60fe:
	bit 6, a
	jr z, Jump_15_6106
	ld a, $03
	jr Jump_15_611b
Jump_15_6106:
	bit 5, a
	jr z, Jump_15_610e
	ld a, $02
	jr Jump_15_611b
Jump_15_610e:
	ld a, [wCB06]
	cp $81
	jr z, Jump_15_6119
	ld a, $01
	jr Jump_15_611b
Jump_15_6119:
	ld a, $01
Jump_15_611b:
	ld [wCB5D], a
	pop af
	ret

Call_15_6120:
	push af
	push hl
	push de
	push bc
	ld a, [wCDE0]
	rst $00
JumpTable_15_6128:
	dw Jump_15_613a
	dw Jump_15_613a
	dw Jump_15_613a
	dw Jump_15_613a
	dw Jump_15_613a
	dw Jump_15_613a
	dw Jump_15_613a
	dw Jump_15_613a
	dw Jump_15_613a
Jump_15_613a:
	di
	call Call_1783
	ld c, $28
	ld de, wCB60
Jump_15_6143:
	call Call_17aa
	push hl
	push bc
	call Call_16c4
	pop bc
	pop hl
	dec c
	jr nz, Jump_15_6143
	ei
	pop bc
	pop de
	pop hl
	pop af
	ret

Call_15_6156:
	ldh a, [rSC]
	bit 7, a
	jr nz, Jump_15_6164
	ld a, $01
	ld [wCB09], a
	call Call_15_6187
Jump_15_6164:
	ret

Call_15_6165:
	ld a, [wCB03]
	cp $01
	ret nz
	ld a, [wCB05]
	cp $ff
	ret z
	ld a, [wCB0A]
	and a
	ret nz
	ld hl, wCB1A
	inc [hl]
	ld a, [hl]
	cp $06
	ret c
	xor a
	ld [hl], a
	ld [wCB15], a
	call Call_15_5f77
	ret

Call_15_6187:
	ld a, [wCB14]
	and a
	jp nz, Jump_15_6314
	ld a, [wCB03]
	cp $07
	jp z, Jump_15_62ce
	ld a, [wCB0B]
	and a
	jr nz, Jump_15_61a0
	call Call_15_61bf
	ret
Jump_15_61a0:
	ld a, [wCB0C]
	and a
	jr z, Jump_15_61bb
	ld a, [wCB0D]
	and a
	jr z, Jump_15_61bb
	ld a, [wCB0E]
	cp $02
	jr z, Jump_15_61b7
	call Call_15_629d
	ret
Jump_15_61b7:
	call Call_15_62b4
	ret
Jump_15_61bb:
	call Call_15_61e4
	ret

Call_15_61bf:
	ld hl, wCB12
	ld c, [hl]
	inc [hl]
	ld b, $00
	ld hl, Data_15_5fcc
	add hl, bc
	ld a, [hl]
	ldh [rSB], a
	ld a, $01
	ldh [rSC], a
	ld a, $81
	ldh [rSC], a
	ld a, [wCB12]
	cp $02
	ret nz
	xor a
	ld [wCB12], a
	inc a
	ld [wCB0B], a
	ret

Call_15_61e4:
	ld a, [wCB12]
	ld c, a
	ld a, [wCB13]
	ld b, a
	ld a, [wCB1B]
	ld l, a
	ld a, [wCB1C]
	ld h, a
	add hl, bc
	ldh a, [rSB]
	ld [wCB27], a
	ld a, [hl]
	ldh [rSB], a
	ld l, a
	ld a, [wCB10]
	add a, l
	ld [wCB10], a
	ld a, [wCB11]
	adc a, $00
	ld [wCB11], a
	ld a, $01
	ldh [rSC], a
	ld a, $81
	ldh [rSC], a
	ld hl, wCB12
	inc [hl]
	jr nz, Jump_15_621d
	inc hl
	inc [hl]
Jump_15_621d:
	ld hl, wCB12
	ld a, [wCB21]
	cp [hl]
	jr nz, Jump_15_622d
	inc hl
	ld a, [wCB22]
	cp [hl]
	jr z, Jump_15_622e
Jump_15_622d:
	ret
Jump_15_622e:
	ld hl, wCB0C
	ld a, [hl]
	and a
	jr z, Jump_15_6238
	ld hl, wCB0D
Jump_15_6238:
	inc [hl]
	ld a, [wCB28]
	and a
	jr z, Jump_15_6271
	ld a, [wCB03]
	cp $06
	jr z, Jump_15_6271
	ld hl, wCB0D
	ld a, [hl]
	and a
	jr nz, Jump_15_626d
	xor a
	ld [wCB12], a
	ld [wCB13], a
	ld a, [wCB1F]
	ld [wCB1B], a
	ld a, [wCB20]
	ld [wCB1C], a
	ld a, [wCB25]
	ld [wCB21], a
	ld a, [wCB26]
	ld [wCB22], a
	ret
Jump_15_626d:
	call Call_15_6284
	ret
Jump_15_6271:
	ld a, [wCB27]
	ld [wCB06], a
Jump_15_6277:
	ld a, $07
	ld [wCB03], a
	ld a, $01
	ld [wCB08], a
	call Call_15_633a

Call_15_6284:
	ld a, [wCB23]
	ld [wCB21], a
	ld a, [wCB24]
	ld [wCB22], a
	ld a, [wCB1D]
	ld [wCB1B], a
	ld a, [wCB1E]
	ld [wCB1C], a
	ret

Call_15_629d:
	ld c, a
	ld b, $00
	ld hl, wCB10
	add hl, bc
	ld a, [hl]
	ldh [rSB], a
	ld a, $01
	ldh [rSC], a
	ld a, $81
	ldh [rSC], a
	ld hl, wCB0E
	inc [hl]
	ret

Call_15_62b4:
	ldh a, [rSB]
	ld [wCB06], a
	xor a
	ldh [rSB], a
	ld a, $01
	ldh [rSC], a
	ld a, $81
	ldh [rSC], a
	ld hl, wCB0F
	inc [hl]
	ld a, [hl]
	cp $02
	jr z, Jump_15_6277
	ret
Jump_15_62ce:
	ld a, [wCB29]
	ld [wCB2A], a
	ld a, [wCB05]
	ld [wCB2B], a
	ldh a, [rSB]
	ld [wCB05], a
	cp $ff
	jr nz, Jump_15_62ef
	ld a, $00
	ld [wCB0A], a
	ld [wCB03], a
	ld a, $02
	jr Jump_15_6307
Jump_15_62ef:
	bit 1, a
	jr z, Jump_15_62f8
	ld a, $01
	ld [wCB15], a
Jump_15_62f8:
	bit 4, a
	ld a, $00
	ld [wCB03], a
	ld a, $01
	jr nz, Jump_15_6306
	ld [wCB03], a
Jump_15_6306:
	inc a
Jump_15_6307:
	ld [wCB08], a
	ld a, [wCB28]
	and a
	jr nz, Jump_15_6314
	xor a
	ld [wCB0A], a
Jump_15_6314:
	ret
	db $af, $e0, $02, $e0, $01

Call_15_631a:
	xor a
	ldh [rSB], a
	ldh [rSC], a
	ld [wCB03], a
	ld [wCB04], a
	dec a
	ld [wCB05], a
	ld [wCB06], a
	call Call_15_6330
	ret

Call_15_6330:
	xor a
	ld [wCB08], a
	ld [wCB09], a
	ld [wCB0A], a

Call_15_633a:
	xor a
	ld [wCB0B], a
	ld [wCB0C], a
	ld [wCB0D], a
	ld [wCB0E], a
	ld [wCB0F], a
	ld [wCB10], a
	ld [wCB11], a
	ld [wCB12], a
	ld [wCB13], a
	ld [wCB14], a
	ld [wCB15], a
	ret
Jump_15_635d:
	ldh a, [hFFB6]
	rst $00
JumpTable_15_6360:
	dw Jump_15_63ea
	dw Jump_15_642a
	dw Jump_15_6855
	dw Jump_15_6aec
	dw Jump_15_7483
Data_15_636a:
	dw Jump_2edf
	dw Jump_0dfd
	db $30, $21, $c9, $04, $ff, $7f, $1f, $00, $df, $2e, $c9, $04, $ff, $7f, $f1, $50
	db $df, $2e, $c9, $04, $ff, $7f, $1f, $00, $30, $21, $c9, $04, $fd, $0d, $f1, $50
	db $df, $2e, $c9, $04, $30, $21, $f1, $50, $df, $2e, $c9, $04, $ff, $7f, $df, $7d
	db $df, $78, $c9, $04, $df, $7d, $9f, $02, $df, $42, $c9, $04, $ff, $7f, $9a, $6f
	db $b5, $56, $00, $00, $00, $03, $df, $2e, $3f, $03, $c9, $7d, $00, $03, $3f, $03
	db $9f, $08, $c9, $7d, $00, $03, $3f, $03, $df, $7d, $c9, $04, $00, $03, $ff, $7f
	db $df, $78, $c9, $04, $00, $03, $ff, $7f, $3f, $03, $c9, $7d, $00, $03, $ff, $7f
	db $a5, $64, $c9, $7d, $00, $03, $df, $2e, $ff, $7f, $c9, $7d
Jump_15_63ea:
	call Call_1258
	xor a
	ldh [rIE], a
	ldh [hFF93], a
	ld [wC4DF], a
	ld a, $15
	rst $10
	dwb Call_07_56d9
	ld c, $00
	ld b, $01
	ld hl, wC191
Jump_15_6402:
	ld a, [hl]
	and b
	jr nz, Jump_15_640d
	inc c
	sla b
	jr nz, Jump_15_6402
	ld c, $ff
Jump_15_640d:
	ld a, c
	ld [wC500], a
	ld b, $00
	ld hl, Data_15_66dd
	add hl, bc
	ld b, $00
Jump_15_6419:
	ld a, [hl]
	cp c
	jr z, Jump_15_6421
	inc hl
	inc b
	jr Jump_15_6419
Jump_15_6421:
	ld a, b
	ld [wC4FF], a
	call Call_15_647d
	jr Jump_15_6438
Jump_15_642a:
	call Call_1258
	xor a
	ldh [rIE], a
	ldh [hFF93], a
	ld a, $15
	rst $10
	dwb Call_07_56d9
Jump_15_6438:
	ld a, $3c
	ld [wC415], a
	ld hl, Call_15_4000
	ld de, $8000
	ld bc, $1700
	ld a, $15
	call Call_1432
	ld a, $3c
	ld b, $15
	ld de, $9800
	call Call_0f56
	call Call_15_6646
	ld a, $15
	ld b, $15
	ld de, Data_15_636a
	call Call_0f28
	call Call_0e29
	xor a
	ldh [hFFB8], a
	ldh [hFFB9], a
	ldh [hFFBA], a
	ldh [hFFBB], a
	ld a, $7f
	ld [wDE68], a
	ld a, $09
	ldh [rIE], a
	ldh [hFF93], a
	ld a, $c7
	ldh [rLCDC], a

Call_15_647d:
	ld hl, hFFB6
	inc [hl]
	ret
	db $9c, $9d, $9e, $9f, $ac, $ad, $ae, $af, $bc, $bd, $be, $bf, $cc, $cd, $ce, $cf
	db $7f, $dd, $de, $df, $90, $91, $92, $8a, $a0, $a1, $a2, $a3, $b0, $b1, $b2, $b3
	db $c0, $c1, $c2, $c3, $d0, $d1, $d2, $d3, $7f, $95, $96, $97, $a4, $a5, $a6, $a7
	db $b4, $b5, $b6, $b7, $80, $c5, $c6, $6c, $d4, $d5, $d6, $d7, $c4, $e4, $e5, $e6
	db $80, $f4, $f5, $f6, $80, $04, $05, $06, $88, $14, $15, $16, $7f, $7f, $7f, $26
	db $98, $99, $9a, $9b, $a8, $a9, $aa, $ab, $b8, $b9, $ba, $bb, $c8, $c9, $ca, $cb
	db $d8, $d9, $da, $db, $e7, $e8, $e9, $c4, $f7, $f8, $f9, $80, $07, $08, $09, $80
	db $17, $18, $19, $88, $27, $7f, $7f, $7f, $ea, $eb, $ec, $7f, $fa, $fb, $fc, $fd
	db $0a, $0b, $0c, $0d, $6c, $1b, $1c, $1d, $2a, $2b, $2c, $2d, $82, $83, $30, $31
	db $83, $81, $81, $83, $40, $41, $83, $83, $83, $81, $fe, $ff, $82, $82, $82, $83
	db $0e, $0f, $81, $81, $81, $81, $1e, $1f, $81, $83, $34, $35, $2e, $2f, $36, $37
	db $44, $45, $3e, $3f, $46, $47, $49, $32, $4e, $4f, $33, $4a, $59, $42, $5e, $5f
	db $43, $5a, $01, $01, $01, $00, $01, $01, $01, $00, $01, $01, $02, $00, $01, $02
	db $02, $00, $ff, $04, $00, $00, $03, $03, $03, $00, $03, $01, $01, $03, $03, $01
	db $01, $03, $00, $02, $02, $00, $00, $02, $02, $00, $ff, $03, $03, $03, $03, $03
	db $03, $03, $00, $01, $02, $03, $00, $05, $04, $00, $00, $02, $02, $00, $01, $01
	db $01, $01, $00, $01, $01, $01, $00, $01, $01, $01, $00, $05, $05, $02, $ff, $ff
	db $ff, $00, $01, $01, $01, $01, $01, $01, $01, $01, $00, $01, $01, $01
Data_15_65a0:
	db $00, $02, $04, $01, $00, $00, $00, $00, $01, $01, $01, $01, $01, $01, $01, $00
	db $01, $02, $01, $00, $00, $02, $02, $00, $00, $ff, $ff, $ff, $03, $03, $03, $ff
	db $03, $03, $03, $00, $03, $01, $01, $00, $00, $05, $05, $01, $00, $02, $02, $00
	db $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $07, $07
	db $00, $00, $00, $00, $07, $07, $00, $00, $00, $00, $06, $06, $00, $00, $07, $07
	db $06, $06, $07, $07, $06, $07, $06, $06, $07, $00, $06, $06, $06, $06, $06, $06
	db $06, $06, $06, $06, $06, $06
Data_15_6606:
	db $82, $64, $96, $64, $aa, $64, $be, $64, $d2, $64, $e6, $64, $fa, $64, $0e, $65
Data_15_6616:
	db $44, $65, $58, $65, $6c, $65, $80, $65, $94, $65, $a8, $65, $bc, $65, $d0, $65
Data_15_6626:
	db $00, $99, $48, $99, $44, $99, $cc, $98, $10, $99, $c4, $98, $4c, $99, $27, $98
Data_15_6636:
	db $05, $05, $05, $05, $05, $05, $05, $09
Data_15_663e:
	db $04, $04, $04, $04, $04, $04, $04, $06

Call_15_6646:
	ld a, $01
	ldh [hFF97], a
	xor a
	ldh [hFF98], a
Jump_15_664d:
	ldh a, [hFF97]
	ld hl, wC191
	and [hl]
	jr z, Jump_15_66cc
	ldh a, [hFF98]
	ld c, a
	ld b, $00
	ld hl, Data_15_6636
	add hl, bc
	ld a, [hl]
	ldh [hFF9A], a
	ld hl, Data_15_663e
	add hl, bc
	ld a, [hl]
	ldh [hFF99], a
	sla c
	ld hl, Data_15_6626
	add hl, bc
	ld e, [hl]
	inc hl
	ld d, [hl]
	ld hl, Data_15_6606
	add hl, bc
	ld a, [hli]
	ld h, [hl]
	ld l, a
	ldh a, [hFF9A]
	ld b, a
Jump_15_667b:
	ldh a, [hFF99]
	ld c, a
	push de
Jump_15_667f:
	ld a, [hli]
	cp $7f
	jr z, Jump_15_6685
	ld [de], a
Jump_15_6685:
	inc de
	dec c
	jr nz, Jump_15_667f
	pop de
	ld a, e
	add a, $20
	ld e, a
	ld a, d
	adc a, $00
	ld d, a
	dec b
	jr nz, Jump_15_667b
	ldh a, [hFF98]
	sla a
	ld c, a
	ld hl, Data_15_6626
	add hl, bc
	ld e, [hl]
	inc hl
	ld d, [hl]
	ld hl, Data_15_6616
	add hl, bc
	ld a, [hli]
	ld h, [hl]
	ld l, a
	ldh a, [hFF9A]
	ld b, a
	ld a, $01
	ldh [rVBK], a
Jump_15_66af:
	ldh a, [hFF99]
	ld c, a
	push de
Jump_15_66b3:
	ld a, [hli]
	cp $ff
	jr z, Jump_15_66b9
	ld [de], a
Jump_15_66b9:
	inc de
	dec c
	jr nz, Jump_15_66b3
	pop de
	ld a, e
	add a, $20
	ld e, a
	ld a, d
	adc a, $00
	ld d, a
	dec b
	jr nz, Jump_15_66af
	xor a
	ldh [rVBK], a
Jump_15_66cc:
	ldh a, [hFF97]
	sla a
	ldh [hFF97], a
	ldh a, [hFF98]
	inc a
	ldh [hFF98], a
	cp $08
	jp nz, Jump_15_664d
	ret
Data_15_66dd:
	db $00, $05, $07, $03, $04, $06, $01, $02
Data_15_66e5:
	db $05, $07, $03, $ff, $ff, $ff, $ff, $ff, $07, $05, $03, $00, $04, $ff, $ff, $ff
	db $05, $07, $03, $00, $04, $ff, $ff, $ff, $07, $ff, $ff, $ff, $ff, $ff, $ff, $ff
	db $03, $07, $05, $ff, $ff, $ff, $ff, $ff, $07, $ff, $ff, $ff, $ff, $ff, $ff, $ff
	db $03, $07, $05, $04, $00, $ff, $ff, $ff, $ff, $ff, $ff, $ff, $ff, $ff, $ff, $ff
Data_15_6725:
	db $02, $01, $06
	ds 21, $ff
	db $06, $01, $02, $04, $00, $ff, $ff, $ff, $06, $01, $02, $ff, $ff, $ff, $ff, $ff
	db $02, $01, $06, $00, $04, $ff, $ff, $ff, $ff, $ff, $ff, $ff, $ff, $ff, $ff, $ff
	db $01, $02, $06, $00, $04, $ff, $ff, $ff
Data_15_6765:
	db $ff, $ff, $ff, $ff, $ff, $ff, $ff, $ff, $02, $00, $06, $ff, $ff, $ff, $ff, $ff
	db $00, $ff, $ff, $ff, $ff, $ff, $ff, $ff, $07, $05, $00, $02, $01, $ff, $ff, $ff
	db $00, $03, $06, $07, $01, $05, $02, $ff, $00, $ff, $ff, $ff, $ff, $ff, $ff, $ff
	db $01, $02, $00, $05, $07, $ff, $ff, $ff, $05, $00, $02, $ff, $ff, $ff, $ff, $ff
Data_15_67a5:
	db $04, $05, $02, $07, $01, $03, $06, $ff, $06, $04, $03, $ff, $ff, $ff, $ff, $ff
	db $01, $06, $04, $03, $07, $ff, $ff, $ff, $04, $ff, $ff, $ff, $ff, $ff, $ff, $ff
	db $ff, $ff, $ff, $ff, $ff, $ff, $ff, $ff, $07, $03, $04, $06, $01, $ff, $ff, $ff
	db $04, $ff, $ff, $ff, $ff, $ff, $ff, $ff, $03, $04, $06, $ff, $ff, $ff, $ff, $ff
	db $01, $02, $04, $08, $10, $20, $40, $80
Data_15_67ed:
	db $10, $08, $04, $00, $10, $10, $06, $00
Data_15_67f5:
	db $30, $40, $40, $20, $30, $20, $40, $00
Data_15_67fd:
	db $08, $48, $25, $6c, $88, $24, $64, $48
Data_15_6805:
	db $18, $48, $14, $03, $18, $50, $1c, $02, $18, $58, $22, $02, $18, $60, $28, $03
	db $28, $48, $16, $03, $28, $50, $1e, $06, $28, $58, $24, $06, $28, $60, $2a, $03
	db $38, $48, $34, $04, $38, $60, $36, $04, $38, $48, $18, $03, $38, $50, $20, $01
	db $38, $58, $26, $01, $38, $60, $2c, $03, $48, $40, $10, $01, $48, $48, $1a, $07
	db $48, $60, $2e, $01, $48, $68, $30, $01, $58, $40, $12, $01, $58, $68, $32, $01
Jump_15_6855:
	ldh a, [hJoypadPressed]
	bit 1, a
	jr z, Jump_15_6868
	ld a, $63
	ldh [hFFF2], a
	ld a, $2d
	ldh [hGameState], a
	ld a, $01
	ldh [hFFB6], a
	ret
Jump_15_6868:
	ld a, [wC500]
	cp $ff
	jr nz, Jump_15_6884
	ldh a, [hJoypadPressed]
	and $f5
	jp z, Jump_15_6937
	and $01
	jr nz, Jump_15_687d
	call Call_10ad
Jump_15_687d:
	ld a, $30
	ldh [hFFF3], a
	jp Jump_15_6937
Jump_15_6884:
	ldh a, [hJoypadPressed]
	bit 0, a
	jr z, Jump_15_6893
	call Call_10a9
	call Call_15_647d
	jp Jump_15_6937
Jump_15_6893:
	bit 2, a
	jr z, Jump_15_68d6
	ld a, [wC4FF]
	ldh [hFF97], a
Jump_15_689c:
	ld a, [wC4FF]
	inc a
	and $07
	ld [wC4FF], a
	ld c, a
	ld b, $00
	ld hl, Data_15_66dd
	add hl, bc
	ld a, [hl]
	ld [wC500], a
	add a, $e5
	ld e, a
	ld a, $67
	adc a, $00
	ld d, a
	ld a, [de]
	ld e, a
	ld a, [wC191]
	and e
	jr z, Jump_15_689c
	ld a, [wC4FF]
	ld e, a
	ldh a, [hFF97]
	cp e
	jr z, Jump_15_6937
	ld d, $00
	ld hl, Data_15_66dd
	add hl, de
	ld a, [hl]
	ld [wC500], a
	jp Jump_15_692f
Jump_15_68d6:
	ld hl, Data_15_66e5
	bit 6, a
	jr nz, Jump_15_68f2
	ld hl, Data_15_6725
	bit 7, a
	jr nz, Jump_15_68f2
	ld hl, Data_15_6765
	bit 5, a
	jr nz, Jump_15_68f2
	ld hl, Data_15_67a5
	bit 4, a
	jr z, Jump_15_6937
Jump_15_68f2:
	ld a, [wC500]
	sla a
	sla a
	sla a
	ld c, a
	ld b, $00
	add hl, bc
	ld e, $00
Jump_15_6901:
	ld a, [hl]
	cp $ff
	jp z, Jump_15_6937
	add a, $e5
	ld e, a
	ld a, $67
	adc a, $00
	ld d, a
	ld a, [de]
	ld d, a
	ld a, [wC191]
	and d
	jr nz, Jump_15_691b
	inc hl
	inc c
	jr Jump_15_6901
Jump_15_691b:
	ld a, [hl]
	ld [wC500], a
	ld hl, Data_15_66dd
	ld c, $00
Jump_15_6924:
	cp [hl]
	jr z, Jump_15_692b
	inc hl
	inc c
	jr Jump_15_6924
Jump_15_692b:
	ld a, c
	ld [wC4FF], a
Jump_15_692f:
	xor a
	ld [wC4DF], a
	ld a, $47
	ldh [hFFF2], a
Jump_15_6937:
	ld a, [wC500]
	cp $ff
	ret z
	ld c, a
	ld b, $00
	ld hl, Data_15_67f5
	add hl, bc
	ld e, [hl]
	ld hl, Data_15_67fd
	add hl, bc
	ld d, [hl]
	ld a, $02
	ldh [hFF97], a
	ld bc, Data_15_67ed
	ld hl, wC000
Jump_15_6954:
	ld a, [bc]
	add a, e
	ld [hli], a
	inc bc
	ld a, [bc]
	add a, d
	ld [hli], a
	inc bc
	ld a, [bc]
	ld [hli], a
	inc bc
	ld a, [bc]
	ld [hli], a
	inc bc
	ldh a, [hFF97]
	dec a
	ldh [hFF97], a
	jr nz, Jump_15_6954
	ld a, [wC191]
	bit 7, a
	ret z
	ld de, Data_15_6805
	ld c, $14
Jump_15_6974:
	ld a, [de]
	ld [hli], a
	inc de
	ld a, [de]
	ld [hli], a
	inc de
	ld a, [de]
	ld [hli], a
	inc de
	ld a, [de]
	ld [hli], a
	inc de
	dec c
	jr nz, Jump_15_6974
	ret
Data_15_6984:
	db $ff, $7f, $b5, $56, $4a, $29, $00, $00, $ff, $7f, $b5, $56, $4a, $29, $00, $00
	db $ff, $7f, $b5, $56, $4a, $29, $00, $00, $ff, $7f, $b5, $56, $4a, $29, $00, $00
	db $ff, $7f, $b5, $56, $4a, $29, $00, $00, $ff, $7f, $b5, $56, $4a, $29, $00, $00
	db $ff, $7f, $b5, $56, $4a, $29, $00, $00, $ff, $7f, $d3, $04, $ff, $22, $00, $00
	db $ff, $7f, $ff, $7f, $b5, $56, $00, $00, $ff, $7f, $1e, $47, $df, $77, $ac, $38
	db $ff, $7f, $1e, $47, $3c, $04, $ac, $38, $ff, $7f, $3c, $04, $df, $77, $ac, $38
	db $ff, $7f, $ff, $7f, $e0, $03, $00, $01, $ff, $7f, $ff, $7f, $ff, $7f, $ff, $7f
	db $e0, $7d, $ff, $7f, $bc, $02, $19, $00, $ff, $7f, $ff, $22, $d3, $04, $00, $00
	db $9f, $63, $ff, $1c, $bf, $02, $00, $00, $06, $00, $d3, $04, $ff, $22, $ff, $7f
	db $9f, $63, $7f, $66, $ff, $48, $29, $04, $9f, $63, $3f, $3b, $7a, $26, $29, $04
	db $9f, $63, $36, $06, $2c, $04, $23, $04, $9f, $63, $75, $42, $b0, $2d, $29, $04
	db $5f, $33, $29, $04, $29, $04, $29, $04, $ff, $7f, $b5, $56, $4a, $29, $00, $00
	db $ff, $7f, $31, $6a, $29, $5d, $00, $2c, $ff, $7f, $b5, $56, $4a, $29, $00, $00
	db $ff, $7f, $b5, $56, $4a, $29, $00, $00, $ff, $7f, $b5, $56, $4a, $29, $00, $00
	db $ff, $7f, $b5, $56, $4a, $29, $00, $00, $ff, $7f, $b5, $56, $4a, $29, $00, $00
	db $ff, $7f, $ba, $3e, $94, $10, $00, $00, $ff, $7f, $16, $6f, $69, $5d, $00, $00
	db $ff, $7f, $1a, $03, $94, $10, $00, $00, $ff, $7f, $16, $6f, $94, $10, $00, $00
	db $69, $5d, $16, $6f, $94, $10, $00, $00, $ff, $7f, $16, $6f, $aa, $04, $00, $00
	db $ff, $7f, $ba, $3e, $f5, $01, $00, $00, $00, $00, $14, $00, $ff, $01, $ff, $07
	db $00, $00, $14, $00, $3b, $01, $ff, $07, $ff, $07, $ff, $01, $14, $00, $00, $00
	db $ff, $07, $ff, $01, $14, $00, $00, $00, $ff, $07, $ff, $01, $14, $00, $00, $00
	db $ff, $07, $ff, $01, $14, $00, $00, $00, $ff, $07, $ff, $01, $14, $00, $00, $00
Data_15_6ae4:
	db $04, $6a, $3c, $6a, $74, $6a, $ac, $6a
Jump_15_6aec:
	call Call_1258
	xor a
	ldh [rIE], a
	ldh [hFF93], a
	ld a, $3c
	ld [wC415], a
	ld hl, Call_15_4000
	ld de, $8000
	ld bc, $0800
	ld a, $15
	call Call_1432
	call Call_15_6baa
	ld a, $02
	ldh [rSVBK], a
	ld hl, $8800
	ld de, wD800
	ld bc, $0800
	call Call_1441
	ld de, wD000
	ld bc, $0800
	call Call_1441
	ld a, $00
	ldh [rSVBK], a
	call Call_15_6df6
	call Call_15_6e7c
	ld hl, wD000
	ld de, $9800
	ld bc, $0240
	call Call_1441
	ld a, $01
	ldh [rVBK], a
	ld de, $9800
	ld bc, $0240
	call Call_1441
	xor a
	ldh [rVBK], a
	call Call_15_73b2
	ld a, $15
	call Call_0fcf
	ld a, $15
	ld b, $15
	ld de, Data_15_6984
	call Call_0f28
	ld a, [wC500]
	cp $07
	jr nz, Jump_15_6b7a
	ld a, [wC4DF]
	sla a
	ld c, a
	ld b, $00
	ld hl, Data_15_6ae4
	add hl, bc
	ld a, [hli]
	ld h, [hl]
	ld l, a
	ld de, wDF80
	ld bc, $0038
	call Call_1441
Jump_15_6b7a:
	call Call_0e29
	xor a
	ldh [hFFB8], a
	ldh [hFFB9], a
	ldh [hFFBA], a
	ldh [hFFBB], a
	ld [wC4E9], a
	ld a, $00
	ld [wD913], a
	ld a, $d0
	ld [wD914], a
	ld a, $02
	ld [wD915], a
	ld a, $09
	ld [wCDF4], a
	ld a, $09
	ldh [rIE], a
	ldh [hFF93], a
	ld a, $e7
	ldh [rLCDC], a
	jp Call_15_647d

Call_15_6baa:
	ld a, [wC500]
	rst $00
JumpTable_15_6bae:
	dw Jump_15_6bbe
	dw Jump_15_6bee
	dw Jump_15_6c25
	dw Jump_15_6c5b
	dw Jump_15_6cf0
	dw Jump_15_6d3b
	dw Jump_15_6d7f
	dw Jump_15_6dab
Jump_15_6bbe:
	xor a
	ld [wC4EC], a
	ld a, $3c
	ld [wC415], a
	ld hl, Data_15_65a0
	ld de, $8800
	ld bc, $0e90
	ld a, $15
	jp Call_1432
Data_15_6bd5:
	db $d0, $59, $3c, $80, $6e, $3a, $30, $74, $3c, $80, $5f, $22, $80, $6e, $22, $d0
	db $0b, $40, $0e, $b0, $09, $00, $0f, $30, $0d
Jump_15_6bee:
	ld a, $01
	ld [wC4EC], a
	ld a, [wC4DF]
	ld c, a
	sla a
	add a, c
	ld c, a
	ld b, $00
	ld hl, Data_15_6bd5
	add hl, bc
	ld e, [hl]
	inc hl
	ld d, [hl]
	inc hl
	ld a, [hl]
	ld [wC415], a
	ld l, e
	ld h, d
	ld a, [wC4DF]
	sla a
	add a, $e4
	ld e, a
	ld a, $6b
	adc a, $00
	ld d, a
	ld a, [de]
	inc de
	ld c, a
	ld a, [de]
	ld b, a
	ld de, $8800
	ld a, $15
	jp Call_1432
Jump_15_6c25:
	ld a, $01
	ld [wC4EC], a
	ld a, $22
	ld [wC415], a
	ld hl, Data_15_5ad0
	ld de, $8800
	ld bc, $04b0
	ld a, $15
	jp Call_1432
Data_15_6c3d:
	db $00, $40, $1e, $e0, $40, $1e, $e0, $46, $1e, $c0, $4e, $1e, $60, $55, $1e, $f0
	db $5a, $1e, $20, $61, $1e, $80, $68, $1e, $b0, $6c, $1e, $40, $70, $1e
Jump_15_6c5b:
	xor a
	ld [wC4EC], a
	ld a, $02
	ld [wC4E0], a
	ld a, $15
	rst $10
	dwb Call_07_5f15
	ld a, [wC4DF]
	ld c, a
	sla a
	add a, c
	ld c, a
	ld b, $00
	ld hl, Data_15_6c3d
	add hl, bc
	ld a, [hli]
	ld e, a
	ld a, [hli]
	ld d, a
	ld a, [hl]
	ld [wC415], a
	ld l, e
	ld h, d
	ld de, $8800
	ld bc, $1000
	ld a, $15
	call Call_1432

Call_15_6c8d:
	ld hl, wC471
	ld de, $9100
	ld a, $6c
	ldh [hFF97], a
	ld a, $25
	ld [wC415], a
Jump_15_6c9c:
	ld b, $00
	ld a, [hli]
	xor $80
	push hl
	sla a
	rl b
	sla a
	rl b
	sla a
	rl b
	sla a
	rl b
	ld c, a
	ld hl, Data_15_4800
	add hl, bc
	ld bc, $0010
	ld a, $15
	call Call_1432
	pop hl
	ldh a, [hFF97]
	dec a
	ldh [hFF97], a
	jr nz, Jump_15_6c9c
	ret
Data_15_6cc8:
	db $00, $40, $34, $e0, $46, $34, $f0, $4c, $34, $b0, $54, $34, $40, $5b, $34, $10
	db $63, $34, $40, $68, $34, $e0, $6e, $34, $e0, $06, $10, $06, $c0, $07, $90, $06
	db $d0, $07, $30, $05, $a0, $06, $80, $05
Jump_15_6cf0:
	ld a, $01
	ld [wC4EC], a
	ld a, [wC4DF]
	ld c, a
	sla a
	add a, c
	ld c, a
	ld b, $00
	ld hl, Data_15_6cc8
	add hl, bc
	ld a, [hli]
	ld e, a
	ld a, [hli]
	ld d, a
	ld a, [hl]
	ld [wC415], a
	ld l, e
	ld h, d
	ld a, [wC4DF]
	sla a
	add a, $e0
	ld e, a
	ld a, $6c
	adc a, $00
	ld d, a
	ld a, [de]
	ld c, a
	inc de
	ld a, [de]
	ld b, a
	ld de, $8800
	ld a, $15
	jp Call_1432
Data_15_6d27:
	db $e0, $45, $3d, $90, $4e, $3d, $90, $4e, $3d, $90, $4e, $3d, $b0, $08, $20, $07
	db $20, $07, $20, $07
Jump_15_6d3b:
	xor a
	ld [wC4EC], a
	ld a, $04
	ld [wC4E0], a
	ld a, $15
	rst $10
	dwb Call_07_5f15
	ld a, [wC4DF]
	ld c, a
	sla a
	add a, c
	ld c, a
	ld b, $00
	ld hl, Data_15_6d27
	add hl, bc
	ld a, [hli]
	ld e, a
	ld a, [hli]
	ld d, a
	ld a, [hl]
	ld [wC415], a
	ld l, e
	ld h, d
	ld a, [wC4DF]
	sla a
	add a, $33
	ld e, a
	ld a, $6d
	adc a, $00
	ld d, a
	ld a, [de]
	ld c, a
	inc de
	ld a, [de]
	ld b, a
	ld de, $8800
	ld a, $15
	call Call_1432
	jp Call_15_6c8d
Jump_15_6d7f:
	ld a, $01
	ld [wC4EC], a
	ld a, $22
	ld [wC415], a
	ld hl, Data_15_5ad0
	ld de, $8800
	ld bc, $04b0
	ld a, $15
	jp Call_1432
Data_15_6d97:
	db $30, $49, $36, $00, $4f, $36, $20, $56, $36, $c0, $5d, $36, $d0, $05, $20, $07
	db $a0, $07, $60, $08
Jump_15_6dab:
	xor a
	ld [wC4EC], a
	ld a, $06
	ld [wC4E0], a
	ld a, $15
	rst $10
	dwb Call_07_5f15
	ld a, [wC4DF]
	ld c, a
	sla a
	add a, c
	ld c, a
	ld b, $00
	ld hl, Data_15_6d97
	add hl, bc
	ld a, [hli]
	ld e, a
	ld a, [hli]
	ld d, a
	ld a, [hl]
	ld [wC415], a
	ld l, e
	ld h, d
	ld a, [wC4DF]
	sla a
	add a, $a3
	ld e, a
	ld a, $6d
	adc a, $00
	ld d, a
	ld a, [de]
	ld c, a
	inc de
	ld a, [de]
	ld b, a
	ld de, $8800
	ld a, $15
	call Call_1432
	ld a, [wC4DF]
	inc a
	ld [wC4FB], a
	jp Call_15_6c8d

Call_15_6df6:
	ld a, [wC500]
	rst $00
JumpTable_15_6dfa:
	dw Jump_15_6e0a
	dw Jump_15_6e36
	dw Jump_15_6e68
	dw Jump_15_6e68
	dw Jump_15_6e68
	dw Jump_15_6e69
	dw Jump_15_6e68
	dw Jump_15_6e68
Jump_15_6e0a:
	ld a, $1c
	ld [wC415], a
	ld hl, Data_15_7620
	ld de, $8800
	ld bc, $07e0
	ld a, $15
	jp Call_1432
Data_15_6e1d:
	db $00, $40, $38, $20, $45, $38, $50, $4b, $38, $d0, $50, $38, $b0, $56, $38, $20
	db $05, $30, $06, $80, $05, $e0, $05, $20, $06
Jump_15_6e36:
	ld a, [wC4DF]
	ld c, a
	sla a
	add a, c
	ld c, a
	ld b, $00
	ld hl, Data_15_6e1d
	add hl, bc
	ld e, [hl]
	inc hl
	ld d, [hl]
	inc hl
	ld a, [hl]
	ld [wC415], a
	ld l, e
	ld h, d
	ld a, [wC4DF]
	sla a
	add a, $2c
	ld e, a
	ld a, $6e
	adc a, $00
	ld d, a
	ld a, [de]
	inc de
	ld c, a
	ld a, [de]
	ld b, a
	ld de, $8800
	ld a, $15
	jp Call_1432
Jump_15_6e68:
	ret
Jump_15_6e69:
	ld a, $3d
	ld [wC415], a
	ld hl, Data_15_55b0
	ld de, $8800
	ld bc, $0950
	ld a, $15
	jp Call_1432

Call_15_6e7c:
	ld a, [wC500]
	rst $00
JumpTable_15_6e80:
	dw Jump_15_6e9a
	dw Jump_15_7191
	dw Jump_15_71e8
	dw Jump_15_7238
	dw Jump_15_7286
	dw Jump_15_72d0
	dw Jump_15_734e
	dw Jump_15_7390
Data_15_6e90:
	dw Jump_15_5680
	db $50, $59, $20, $5c, $f0, $5e, $c0, $61
Jump_15_6e9a:
	ld a, $00
	ld [wC4E0], a
	ld a, $15
	rst $10
	dwb Call_07_5f15
	call Call_15_6ff9
	ld a, $40
	ld [wC427], a
	ld a, $d2
	ld [wC428], a
	ld a, $00
	ld [wC425], a
	ld a, $d0
	ld [wC426], a
	ld bc, $0240
	ld hl, wD000
	ld de, wD240
Jump_15_6ec5:
	ld a, $d2
	ld [hli], a
	ld a, $00
	ld [de], a
	inc de
	dec bc
	ld a, b
	or c
	jr nz, Jump_15_6ec5
	call Call_15_7078
	ld a, [wC4E5]
	and a
	ret z
	ld hl, wC471
	ld de, wD04A
	ld a, $4a
	ldh [hFFA5], a
	ld a, $d0
	ldh [hFFA6], a
	ld a, $8a
	ldh [hFFA3], a
	ld a, $d2
	ldh [hFFA4], a
	push hl
	ld a, $3e
	ld [wC415], a
	inc hl
	ld a, [hl]
	ld b, $00
	and a
	jr z, Jump_15_6f21
	cp $f5
	jr c, Jump_15_6f03
	xor a
	jr Jump_15_6f21
Jump_15_6f03:
	sub $e7
	srl a
	add a, $e0
	sla a
	rl b
	sla a
	rl b
	sla a
	rl b
	sla a
	rl b
	sla a
	rl b
	sla a
	rl b
Jump_15_6f21:
	add a, $28
	ld c, a
	ld a, b
	adc a, $00
	ld b, a
	push bc
	ld hl, Call_15_4000
	add hl, bc
	ldh a, [hFFA5]
	ld e, a
	ldh a, [hFFA6]
	ld d, a
	ld a, $03
	ldh [hFF98], a
Jump_15_6f37:
	ld bc, $0008
	ld a, $15
	call Call_1432
	ld a, e
	add a, $18
	ld e, a
	ld a, d
	adc a, $00
	ld d, a
	ldh a, [hFF98]
	dec a
	ldh [hFF98], a
	jr nz, Jump_15_6f37
	ld a, e
	ldh [hFFA5], a
	ld a, d
	ldh [hFFA6], a
	pop bc
	ld a, $33
	ld [wC415], a
	ld hl, Call_15_4000
	add hl, bc
	ldh a, [hFFA3]
	ld e, a
	ldh a, [hFFA4]
	ld d, a
	ld a, $03
	ldh [hFF98], a
Jump_15_6f68:
	ld bc, $0008
	ld a, $15
	call Call_1432
	ld a, e
	add a, $18
	ld e, a
	ld a, d
	adc a, $00
	ld d, a
	ldh a, [hFF98]
	dec a
	ldh [hFF98], a
	jr nz, Jump_15_6f68
	ld a, e
	ldh [hFFA3], a
	ld a, d
	ldh [hFFA4], a
	pop hl
	ld a, $3e
	ld [wC415], a
	ld a, [hl]
	ld b, $00
	sla a
	rl b
	sla a
	rl b
	sla a
	rl b
	sla a
	rl b
	sla a
	rl b
	sla a
	rl b
	ld c, a
	push bc
	ld hl, Call_15_4000
	add hl, bc
	ldh a, [hFFA5]
	ld e, a
	ldh a, [hFFA6]
	ld d, a
	ld a, $08
	ldh [hFF98], a
Jump_15_6fb6:
	ld bc, $0008
	ld a, $15
	call Call_1432
	ld a, e
	add a, $18
	ld e, a
	ld a, d
	adc a, $00
	ld d, a
	ldh a, [hFF98]
	dec a
	ldh [hFF98], a
	jr nz, Jump_15_6fb6
	ld a, $33
	ld [wC415], a
	pop bc
	ld hl, Call_15_4000
	add hl, bc
	ldh a, [hFFA3]
	ld e, a
	ldh a, [hFFA4]
	ld d, a
	ld a, $08
	ldh [hFF98], a
Jump_15_6fe1:
	ld bc, $0008
	ld a, $15
	call Call_1432
	ld a, e
	add a, $18
	ld e, a
	ld a, d
	adc a, $00
	ld d, a
	ldh a, [hFF98]
	dec a
	ldh [hFF98], a
	jr nz, Jump_15_6fe1
	ret

Call_15_6ff9:
	ld hl, wC4DB
	ld d, $00
	ld b, $36
Jump_15_7000:
	ld a, [hl]
	and a
	jr nz, Jump_15_700f
	dec hl
	dec hl
	dec b
	jr nz, Jump_15_7000
	xor a
	ld [wC4E5], a
	ld b, $00
Jump_15_700f:
	ld a, b
	ld [wC4E5], a
	ld e, $14
	ld a, b
	ld c, $00
	sla a
	rl c
	sla a
	rl c
	sla a
	rl c
	add a, e
	ld [wC4E1], a
	ld a, c
	adc a, $00
	ld [wC4E2], a
	ld b, $01
Jump_15_7030:
	ld a, [wC4E2]
	and a
	ld a, [wC4E1]
	jr nz, Jump_15_703d
	cp $12
	jr c, Jump_15_704d
Jump_15_703d:
	sub $12
	ld [wC4E1], a
	ld a, [wC4E2]
	sbc a, $00
	ld [wC4E2], a
	inc b
	jr Jump_15_7030
Jump_15_704d:
	ld a, $01
	ld [wC4E3], a
	xor a
	ld [wC4E4], a
	ld a, [wC4E1]
	inc a
	srl a
	ld [wC4E1], a
	jr nz, Jump_15_7062
	dec b
Jump_15_7062:
	ld a, [wC4E5]
	and a
	jr nz, Jump_15_7071
	xor a
	ld [wC4E3], a
	ld a, $08
	ld [wC4E4], a
Jump_15_7071:
	ld a, b
	or $80
	ld [wCDF3], a
	ret

Call_15_7078:
	ld a, $3b
	ld [wC415], a
	ld a, [wC4DF]
	sla a
	swap a
	add a, $90
	ld l, a
	ld a, $64
	adc a, $00
	ld h, a
	ld de, wD00A
	ld bc, $0008
	ld a, $15
	call Call_1432
	ld de, wD02A
	ld bc, $0008
	ld a, $15
	call Call_1432
	ld de, wD20A
	ld bc, $0008
	ld a, $15
	call Call_1432
	ld de, wD22A
	ld bc, $0008
	ld a, $15
	call Call_1432
	ld a, $3b
	ld [wC415], a
	ld a, [wC4DF]
	sla a
	swap a
	add a, $30
	ld l, a
	ld a, $65
	adc a, $00
	ld h, a
	ld de, wD24A
	ld bc, $0008
	ld a, $15
	call Call_1432
	ld de, wD26A
	ld bc, $0008
	ld a, $15
	call Call_1432
	ld de, wD44A
	ld bc, $0008
	ld a, $15
	call Call_1432
	ld de, wD46A
	ld bc, $0008
	ld a, $15
	call Call_1432
	ld a, [wC4DF]
	sla a
	ld c, a
	ld b, $00
	ld hl, Data_15_6e90
	add hl, bc
	ld a, [hli]
	ld h, [hl]
	ld l, a
	ld a, $3b
	ld [wC415], a
	ld de, wD000
	ld a, $24
	ldh [hFF97], a
Jump_15_7113:
	ld bc, $000a
	ld a, $15
	call Call_1432
	ld a, l
	add a, $0a
	ld l, a
	ld a, h
	adc a, $00
	ld h, a
	ld a, e
	add a, $16
	ld e, a
	ld a, d
	adc a, $00
	ld d, a
	ldh a, [hFF97]
	dec a
	ldh [hFF97], a
	jr nz, Jump_15_7113
	ld a, [wC4E5]
	and a
	ret nz
	ld a, [wC4DF]
	sla a
	ld c, a
	ld b, $00
	ld hl, Data_15_6e90
	add hl, bc
	ld a, [hli]
	ld h, [hl]
	add a, $0a
	ld l, a
	ld a, h
	adc a, $00
	ld h, a
	ld a, $3b
	ld [wC415], a
	ld de, wD00A
	ld a, $24
	ldh [hFF97], a
Jump_15_7158:
	ld bc, $000a
	ld a, $15
	call Call_1432
	ld a, l
	add a, $0a
	ld l, a
	ld a, h
	adc a, $00
	ld h, a
	ld a, e
	add a, $16
	ld e, a
	ld a, d
	adc a, $00
	ld d, a
	ldh a, [hFF97]
	dec a
	ldh [hFF97], a
	jr nz, Jump_15_7158
	ret
Data_15_7178:
	db $70, $60, $3a, $00, $40, $39, $a0, $6d, $0f, $40, $4b, $39, $c0, $61, $39
Data_15_7187:
	db $85, $01, $84, $02, $85, $03, $88, $04, $83, $04
Jump_15_7191:
	ld a, [wC4DF]
	sla a
	ld c, a
	ld b, $00
	ld hl, Data_15_7187
	add hl, bc
	ld a, [hli]
	ld [wCDF3], a
	ld a, [hl]
	ld [wC4E1], a
	ld a, [wC4DF]
	ld c, a
	sla a
	add a, c
	ld c, a
	ld b, $00
	ld hl, Data_15_7178
	add hl, bc
	ld a, [hli]
	ld e, a
	ld a, [hli]
	ld d, a
	ld a, [hl]
	ld [wC415], a
	ld [wC435], a
	ld l, e
	ld h, d
	ld a, $15
	call Call_1570
	ld a, l
	ld [wC433], a
	ld a, h
	ld [wC434], a
	ret
Data_15_71ce:
	db $00, $40, $d0, $42, $a0, $45, $70, $48, $40, $4b, $10, $4e, $e0, $50, $b0, $53
	db $80, $56, $50, $59, $20, $5c, $f0, $5e, $c0, $61
Jump_15_71e8:
	ld a, $01
	ld [wCDF3], a
	ld a, $40
	ld [wC427], a
	ld a, $d2
	ld [wC428], a
	ld a, $00
	ld [wC425], a
	ld a, $d0
	ld [wC426], a
Jump_15_7201:
	ld a, [wC4DF]
	sla a
	ld c, a
	ld b, $00
	ld a, $3f
	ld [wC415], a
	ld hl, Data_15_71ce
	add hl, bc
	ld a, [hli]
	ld h, [hl]
	ld l, a
	ld a, $15
	jp Call_1570
Data_15_721a:
	db $00, $40, $37, $d0, $42, $37, $a0, $45, $37, $70, $48, $37, $40, $4b, $37, $10
	db $4e, $37, $e0, $50, $37, $b0, $53, $37, $80, $56, $37, $50, $59, $37
Jump_15_7238:
	ld a, $01
	ld [wCDF3], a
	ld a, $40
	ld [wC427], a
	ld a, $d2
	ld [wC428], a
	ld a, $00
	ld [wC425], a
	ld a, $d0
	ld [wC426], a
	ld a, [wC4DF]
	ld c, a
	sla a
	add a, c
	ld c, a
	ld b, $00
	ld hl, Data_15_721a
	add hl, bc
	ld a, [hli]
	ld e, a
	ld a, [hli]
	ld d, a
	ld a, [hl]
	ld [wC415], a
	ld l, e
	ld h, d
	ld a, $15
	jp Call_1570
Data_15_726e:
	db $90, $64, $3f, $60, $67, $3f, $30, $6a, $3f, $00, $6d, $3f, $d0, $6f, $3f, $a0
	db $72, $3f, $70, $75, $3f, $40, $78, $3f
Jump_15_7286:
	ld a, $01
	ld [wCDF3], a
	ld a, $40
	ld [wC427], a
	ld a, $d2
	ld [wC428], a
	ld a, $00
	ld [wC425], a
	ld a, $d0
	ld [wC426], a
	ld a, [wC4DF]
	ld c, a
	sla a
	add a, c
	ld c, a
	ld b, $00
	ld hl, Data_15_726e
	add hl, bc
	ld a, [hli]
	ld e, a
	ld a, [hli]
	ld d, a
	ld a, [hl]
	ld [wC415], a
	ld l, e
	ld h, d
	ld a, $15
	jp Call_1570
Data_15_72bc:
	db $60, $67, $37, $a0, $72, $37, $00, $52, $35, $a0, $57, $35
Data_15_72c8:
	db $04, $03, $82, $09, $82, $09, $06, $09
Jump_15_72d0:
	ld a, [wC4DF]
	sla a
	ld c, a
	ld b, $00
	ld hl, Data_15_72c8
	add hl, bc
	ld a, [hli]
	ld [wCDF3], a
	ld a, [hl]
	ld [wC4E1], a
	ld a, $40
	ld [wC427], a
	ld a, $d2
	ld [wC428], a
	ld a, $00
	ld [wC425], a
	ld a, $d0
	ld [wC426], a
	ld a, [wC4DF]
	ld c, a
	sla a
	add a, c
	ld c, a
	ld b, $00
	ld hl, Data_15_72bc
	add hl, bc
	ld a, [hli]
	ld e, a
	ld a, [hli]
	ld d, a
	ld a, [hl]
	ld [wC415], a
	ld [wC435], a
	ld l, e
	ld h, d
	ld a, $15
	call Call_1570
	ld a, l
	ld [wC433], a
	ld a, h
	ld [wC434], a
	ret
Data_15_7321:
	db $30, $6a, $39, $00, $6d, $39, $d0, $6f, $39, $a0, $72, $39, $70, $75, $39, $40
	db $78, $39, $10, $7b, $39, $00, $40, $3b, $d0, $42, $3b, $a0, $45, $3b, $70, $48
	db $3b, $40, $4b, $3b, $10, $4e, $3b, $e0, $50, $3b, $b0, $53, $3b
Jump_15_734e:
	ld a, $01
	ld [wCDF3], a
	ld a, $40
	ld [wC427], a
	ld a, $d2
	ld [wC428], a
	ld a, $00
	ld [wC425], a
	ld a, $d0
	ld [wC426], a
Jump_15_7367:
	ld a, [wC4DF]
	ld c, a
	sla a
	add a, c
	ld c, a
	ld b, $00
	ld hl, Data_15_7321
	add hl, bc
	ld a, [hli]
	ld e, a
	ld a, [hli]
	ld d, a
	ld a, [hl]
	ld [wC415], a
	ld l, e
	ld h, d
	ld a, $15
	jp Call_1570
Data_15_7384:
	db $20, $5c, $37, $f0, $5e, $37, $c0, $61, $37, $90, $64, $37
Jump_15_7390:
	ld a, $01
	ld [wCDF3], a
	ld a, [wC4DF]
	ld c, a
	sla a
	add a, c
	ld c, a
	ld b, $00
	ld hl, Data_15_7384
	add hl, bc
	ld a, [hli]
	ld e, a
	ld a, [hli]
	ld d, a
	ld a, [hl]
	ld [wC415], a
	ld l, e
	ld h, d
	ld a, $15
	jp Call_1570

Call_15_73b2:
	ld a, [wC500]
	rst $00
JumpTable_15_73b6:
	dw Jump_15_73d5
	dw Jump_15_742e
	dw Jump_15_744e
	dw Jump_15_744e
	dw Jump_15_744e
	dw Jump_15_745b
	dw Jump_15_744e
	dw Jump_15_744e
Data_15_73c6:
	db $90, $78, $18, $60, $7b, $18, $60, $76, $19, $30, $79, $19, $00, $7c, $19
Jump_15_73d5:
	ld a, [wC4DF]
	ld c, a
	sla a
	add a, c
	ld c, a
	ld b, $00
	ld hl, Data_15_73c6
	add hl, bc
	ld a, [hli]
	ld e, a
	ld a, [hli]
	ld d, a
	ld a, [hl]
	ld [wC415], a
	ld l, e
	ld h, d
	ld a, $15
	call Call_156b
	ld a, $c0
	ld [wC427], a
	ld a, $d6
	ld [wC428], a
	ld a, $80
	ld [wC425], a
	ld a, $d4
	ld [wC426], a
	ld hl, wD480
	ld de, $9800
	ld bc, $0240
	call Call_1441
	ld a, $01
	ldh [rVBK], a
	ld de, $9800
	ld bc, $0240
	jp Call_1441
Data_15_741f:
	db $d0, $71, $0e, $a0, $74, $0e, $70, $77, $0e, $40, $7a, $0e, $10, $7d, $0e
Jump_15_742e:
	ld a, [wC4DF]
	ld c, a
	sla a
	add a, c
	ld c, a
	ld b, $00
	ld hl, Data_15_741f
	add hl, bc
	ld a, [hli]
	ld e, a
	ld a, [hli]
	ld d, a
	ld a, [hl]
	ld [wC415], a
	ld l, e
	ld h, d
	ld de, $9800
	ld b, $15
	jp Call_0f56
Jump_15_744e:
	ret
Data_15_744f:
	db $00, $5f, $3d, $d0, $61, $3d, $a0, $64, $3d, $70, $67, $3d
Jump_15_745b:
	ld a, [wC4DF]
	ld c, a
	sla a
	add a, c
	ld c, a
	ld b, $00
	ld hl, Data_15_744f
	add hl, bc
	ld a, [hli]
	ld e, a
	ld a, [hli]
	ld d, a
	ld a, [hl]
	ld [wC415], a
	ld l, e
	ld h, d
	ld de, $9800
	ld b, $15
	jp Call_0f56
Data_15_747b:
	db $54, $10, $08, $04, $54, $98, $08, $24
Jump_15_7483:
	call Call_15_7a3b
	ldh a, [hJoypadPressed]
	bit 1, a
	jr z, Jump_15_749d
	ld a, $63
	ldh [hFFF2], a
	ld a, $01
	ldh [hFFB6], a
	ld a, $15
	rst $10
	dwb Call_07_57ef
	jp Jump_15_74a0
Jump_15_749d:
	call Call_15_74c4
Jump_15_74a0:
	ld a, [wC4E9]
	inc a
	ld [wC4E9], a
	and $20
	ret nz
	ld hl, Data_15_747b
	ld de, wC000
	ld c, $02
Jump_15_74b2:
	ld a, [hli]
	ld [de], a
	inc de
	ld a, [hli]
	ld [de], a
	inc de
	ld a, [hli]
	ld [de], a
	inc de
	ld a, [hli]
	ld [de], a
	inc de
	dec c
	jr nz, Jump_15_74b2
	ret
Data_15_74c2:
	db $ff, $01

Call_15_74c4:
	ld a, [wC500]
	rst $00
JumpTable_15_74c8:
	dw Jump_15_74dc
	dw Jump_15_754d
	dw Jump_15_7589
	dw Jump_15_75cd
	dw Jump_15_7607
	dw Jump_15_7644
	dw Jump_15_767d
	dw Jump_15_76c0
Data_15_74d8:
	db $ff, $05
Data_15_74da:
	db $04, $00
Jump_15_74dc:
	ldh a, [hJoypadPressed]
	bit 0, a
	jr z, Jump_15_74fe
Jump_15_74e2:
	xor a
Jump_15_74e3:
	ld [wC418], a
	ld a, $31
	ldh [hFFF3], a
	ldh a, [hGameState]
	ld [wC416], a
	ldh a, [hFFB6]
	ld [wC417], a
	ld a, $2e
	ldh [hGameState], a
	xor a
	ldh [hFFB6], a
	jp Call_10ad
Jump_15_74fe:
	and $30
	ret z
	and $10
	swap a
	ld c, a
	ld b, $00
	ld hl, Data_15_74c2
	add hl, bc
	ld a, [wC4DF]
	add a, [hl]
	ld hl, Data_15_74d8
	add hl, bc
	cp [hl]
	jr nz, Jump_15_751c
	ld hl, Data_15_74da
	add hl, bc
	ld a, [hl]
Jump_15_751c:
	ld [wC4DF], a
	ld c, a
	sla a
	add a, c
	ld c, a
	ld b, $00
	ld hl, Data_15_73c6
	add hl, bc
	ld a, [hli]
	ld e, a
	ld a, [hli]
	ld d, a
	ld a, [hl]
	ld [wC415], a
	ld l, e
	ld h, d
	ld a, $15
	call Call_156b
	xor a
	ld [wC4E9], a
	ld a, $47
	ldh [hFFF2], a
	ld a, $01
	ld [wC423], a
	jp Call_15_7078
Data_15_7549:
	db $ff, $05
Data_15_754b:
	db $04, $00
Jump_15_754d:
	ldh a, [hJoypadPressed]
	bit 0, a
	jr z, Jump_15_7557
	ld a, $01
	jr Jump_15_74e3
Jump_15_7557:
	and $30
	ret z
	and $10
	swap a
	ld c, a
	ld b, $00
	ld hl, Data_15_74c2
	add hl, bc
	ld a, [wC4DF]
	add a, [hl]
	ld hl, Data_15_7549
	add hl, bc
	cp [hl]
	jr nz, Jump_15_7575
	ld hl, Data_15_754b
	add hl, bc
	ld a, [hl]
Jump_15_7575:
	ld [wC4DF], a
	xor a
	ld [wC4E9], a
	ld a, $47
	ldh [hFFF2], a
	ld a, $03
	ldh [hFFB6], a
	ret
Data_15_7585:
	db $ff, $0d
Data_15_7587:
	db $0c, $00
Jump_15_7589:
	ldh a, [hJoypadPressed]
	bit 0, a
	jr z, Jump_15_7594
	ld a, $01
	jp Jump_15_74e3
Jump_15_7594:
	ldh a, [hJoypadPressed]
	and $30
	ret z
	and $10
	swap a
	ld c, a
	ld b, $00
	ld hl, Data_15_74c2
	add hl, bc
	ld a, [wC4DF]
	add a, [hl]
	ld hl, Data_15_7585
	add hl, bc
	cp [hl]
	jr nz, Jump_15_75b4
	ld hl, Data_15_7587
	add hl, bc
	ld a, [hl]
Jump_15_75b4:
	ld [wC4DF], a
	xor a
	ld [wC4E9], a
	ld a, $47
	ldh [hFFF2], a
	ld a, $01
	ld [wC423], a
	jp Jump_15_7201
Data_15_75c7:
	db $ff, $01
Data_15_75c9:
	db $ff, $0a
Data_15_75cb:
	db $09, $00
Jump_15_75cd:
	ldh a, [hJoypadPressed]
	bit 0, a
	jp nz, Jump_15_74e2
	and $30
	jr z, Jump_15_7602
	and $10
	swap a
	ld c, a
	ld b, $00
	ld hl, Data_15_75c7
	add hl, bc
	ld a, [wC4DF]
	add a, [hl]
	ld hl, Data_15_75c9
	add hl, bc
	cp [hl]
	jr nz, Jump_15_75f3
	ld hl, Data_15_75cb
	add hl, bc
	ld a, [hl]
Jump_15_75f3:
	ld [wC4DF], a
	xor a
	ld [wC4E9], a
	ld a, $03
	ldh [hFFB6], a
	ld a, $47
	ldh [hFFF2], a
Jump_15_7602:
	ret
Data_15_7603:
	db $ff, $08
Data_15_7605:
	db $07, $00
Jump_15_7607:
	ldh a, [hJoypadPressed]
	bit 0, a
	jr z, Jump_15_7612
	ld a, $01
	jp Jump_15_74e3
Jump_15_7612:
	and $30
	ret z
	and $10
	swap a
	ld c, a
	ld b, $00
	ld hl, Data_15_75c7
	add hl, bc
Data_15_7620:
	ld a, [wC4DF]
	add a, [hl]
	ld hl, Data_15_7603
	add hl, bc
	cp [hl]
	jr nz, Jump_15_7630
	ld hl, Data_15_7605
	add hl, bc
	ld a, [hl]
Jump_15_7630:
	ld [wC4DF], a
	xor a
	ld [wC4E9], a
	ld a, $03
	ldh [hFFB6], a
	ld a, $47
	ldh [hFFF2], a
	ret
Data_15_7640:
	db $ff, $04
Data_15_7642:
	db $03, $00
Jump_15_7644:
	ldh a, [hJoypadPressed]
	bit 0, a
	jp nz, Jump_15_74e2
	and $30
	ret z
	and $10
	swap a
	ld c, a
	ld b, $00
	ld hl, Data_15_75c7
	add hl, bc
	ld a, [wC4DF]
	add a, [hl]
	ld hl, Data_15_7640
	add hl, bc
	cp [hl]
	jr nz, Jump_15_7669
	ld hl, Data_15_7642
	add hl, bc
	ld a, [hl]
Jump_15_7669:
	ld [wC4DF], a
	xor a
	ld [wC4E9], a
	ld a, $03
	ldh [hFFB6], a
	ld a, $47
	ldh [hFFF2], a
	ret
Data_15_7679:
	db $ff, $0f
Data_15_767b:
	db $0e, $00
Jump_15_767d:
	ldh a, [hJoypadPressed]
	bit 0, a
	jp z, Jump_15_7689
	ld a, $01
	jp Jump_15_74e3
Jump_15_7689:
	and $30
	ret z
	and $10
	swap a
	ld c, a
	ld b, $00
	ld hl, Data_15_75c7
	add hl, bc
	ld a, [wC4DF]
	add a, [hl]
	ld hl, Data_15_7679
	add hl, bc
	cp [hl]
	jr nz, Jump_15_76a7
	ld hl, Data_15_767b
	add hl, bc
	ld a, [hl]
Jump_15_76a7:
	ld [wC4DF], a
	xor a
	ld [wC4E9], a
	ld a, $47
	ldh [hFFF2], a
	ld a, $01
	ld [wC423], a
	jp Jump_15_7367
Data_15_76ba:
	db $ff, $01
Data_15_76bc:
	db $ff, $04
Data_15_76be:
	db $03, $00
Jump_15_76c0:
	ldh a, [hJoypadPressed]
	bit 0, a
	jp nz, Jump_15_74e2
	and $30
	ret z
	and $10
	swap a
	ld c, a
	ld b, $00
	ld hl, Data_15_76ba
	add hl, bc
	ld a, [wC4DF]
	add a, [hl]
	ld hl, Data_15_76bc
	add hl, bc
	cp [hl]
	jr nz, Jump_15_76e5
	ld hl, Data_15_76be
	add hl, bc
	ld a, [hl]
Jump_15_76e5:
	ld [wC4DF], a
	inc a
	ld [wC4FB], a
	xor a
	ld [wC4E9], a
	ld a, $03
	ldh [hFFB6], a
	ld a, $47
	ldh [hFFF2], a
	ret

Call_15_76f9:
	ld a, $3b
	ld [wC415], a
	ld a, [wC4DF]
	sla a
	swap a
	add a, $90
	ldh [hFFA5], a
	ld a, $64
	adc a, $00
	ldh [hFFA6], a
	ld a, [wC4DF]
	sla a
	swap a
	add a, $30
	ldh [hFFA3], a
	ld a, $65
	adc a, $00
	ldh [hFFA4], a
	ld de, wD000
	ld c, $02
Jump_15_7725:
	ld b, $03
Jump_15_7727:
	push bc
	ldh a, [hFFA5]
	ld l, a
	ldh a, [hFFA6]
	ld h, a
	ld bc, $0008
	ld a, $15
	call Call_1432
	push de
	ld a, e
	add a, $38
	ld e, a
	ld a, d
	adc a, $02
	ld d, a
	ldh a, [hFFA3]
	ld l, a
	ldh a, [hFFA4]
	ld h, a
	ld bc, $0008
	ld a, $15
	call Call_1432
	pop de
	pop bc
	dec b
	jr nz, Jump_15_7727
	ldh a, [hFFA5]
	add a, $08
	ldh [hFFA5], a
	ldh a, [hFFA6]
	adc a, $00
	ldh [hFFA6], a
	ldh a, [hFFA3]
	add a, $08
	ldh [hFFA3], a
	ldh a, [hFFA4]
	adc a, $00
	ldh [hFFA4], a
	ld a, e
	add a, $08
	ld e, a
	ld a, d
	adc a, $00
	ld d, a
	dec c
	jr nz, Jump_15_7725
	ld hl, wD1A0
	ld de, wD3E0
	ld c, $60
Jump_15_777d:
	ld a, $00
	ld [hli], a
	ld a, $d2
	ld [de], a
	inc de
	dec c
	jr nz, Jump_15_777d
	ld de, wD200
	ld c, $02
Jump_15_778c:
	ld b, $03
Jump_15_778e:
	push bc
	ldh a, [hFFA5]
	ld l, a
	ldh a, [hFFA6]
	ld h, a
	ld bc, $0008
	ld a, $15
	call Call_1432
	push de
	ld a, e
	add a, $38
	ld e, a
	ld a, d
	adc a, $02
	ld d, a
	ldh a, [hFFA3]
	ld l, a
	ldh a, [hFFA4]
	ld h, a
	ld bc, $0008
	ld a, $15
	call Call_1432
	pop de
	pop bc
	dec b
	jr nz, Jump_15_778e
	ldh a, [hFFA5]
	add a, $08
	ldh [hFFA5], a
	ldh a, [hFFA6]
	adc a, $00
	ldh [hFFA6], a
	ldh a, [hFFA3]
	add a, $08
	ldh [hFFA3], a
	ldh a, [hFFA4]
	adc a, $00
	ldh [hFFA4], a
	ld a, e
	add a, $08
	ld e, a
	ld a, d
	adc a, $00
	ld d, a
	dec c
	jr nz, Jump_15_778c
	xor a
	ldh [hFF97], a
Jump_15_77df:
	ldh a, [hFF97]
	ld e, a
	ld a, $40
	add a, e
	ldh [hFFA5], a
	ld a, $d0
	ldh [hFFA6], a
	ld a, $80
	add a, e
	ldh [hFFA3], a
	ld a, $d2
	ldh [hFFA4], a
	ld a, [wC4E3]
	ld e, a
	ld a, [wC4E5]
	cp e
	jp z, Jump_15_798d
	ld hl, wC471
	ld a, e
	sla a
	ld c, a
	ld b, $00
	add hl, bc
	ld a, [hli]
	ldh [hFF99], a
	ld a, [hl]
	ldh [hFF98], a
	ld a, $3e
	ld [wC415], a
	ld b, $00
	ldh a, [hFF98]
	and a
	jr z, Jump_15_7840
	cp $f5
	jr c, Jump_15_7822
	xor a
	jr Jump_15_7840
Jump_15_7822:
	sub $e7
	srl a
	add a, $e0
	sla a
	rl b
	sla a
	rl b
	sla a
	rl b
	sla a
	rl b
	sla a
	rl b
	sla a
	rl b
Jump_15_7840:
	add a, $28
	ld c, a
	ld a, [wC4E4]
	ld e, a
	add a, c
	ld c, a
	push bc
	ld hl, Call_15_4000
	add hl, bc
	ld a, $08
	sub e
	ldh [hFF9A], a
	ldh a, [hFFA5]
	ld e, a
	ldh a, [hFFA6]
	ld d, a
	ld a, $03
	ldh [hFF9B], a
Jump_15_785d:
	ldh a, [hFF9A]
	ld c, a
	ld b, $00
	ld a, $15
	call Call_1432
	ldh a, [hFFA5]
	add a, $20
	ldh [hFFA5], a
	ld e, a
	ldh a, [hFFA6]
	adc a, $00
	ldh [hFFA6], a
	ld d, a
	ld a, [wC4E4]
	add a, l
	ld l, a
	ld a, h
	adc a, $00
	ld h, a
	ldh a, [hFF9B]
	dec a
	ldh [hFF9B], a
	jr nz, Jump_15_785d
	ld a, $33
	ld [wC415], a
	pop bc
	ld hl, Call_15_4000
	add hl, bc
	ldh a, [hFFA3]
	ld e, a
	ldh a, [hFFA4]
	ld d, a
	ld a, $03
	ldh [hFF9B], a
Jump_15_7899:
	ldh a, [hFF9A]
	ld c, a
	ld b, $00
	ld a, $15
	call Call_1432
	ldh a, [hFFA3]
	add a, $20
	ldh [hFFA3], a
	ld e, a
	ldh a, [hFFA4]
	adc a, $00
	ldh [hFFA4], a
	ld d, a
	ld a, [wC4E4]
	add a, l
	ld l, a
	ld a, h
	adc a, $00
	ld h, a
	ldh a, [hFF9B]
	dec a
	ldh [hFF9B], a
	jr nz, Jump_15_7899
	ldh a, [hFF99]
	ld b, $00
	sla a
	rl b
	sla a
	rl b
	sla a
	rl b
	sla a
	rl b
	sla a
	rl b
	sla a
	rl b
	ld c, a
	ld a, [wC4E4]
	add a, c
	ld c, a
	push bc
	ld hl, Call_15_4000
	add hl, bc
	ld a, $3e
	ld [wC415], a
	ldh a, [hFFA5]
	ld e, a
	ldh a, [hFFA6]
	ld d, a
	ld a, $08
	ldh [hFF9B], a
Jump_15_78f7:
	ldh a, [hFF9A]
	ld c, a
	ld b, $00
	ld a, $15
	call Call_1432
	ldh a, [hFFA5]
	add a, $20
	ldh [hFFA5], a
	ld e, a
	ldh a, [hFFA6]
	adc a, $00
	ldh [hFFA6], a
	ld d, a
	ld a, [wC4E4]
	add a, l
	ld l, a
	ld a, h
	adc a, $00
	ld h, a
	ldh a, [hFF9B]
	dec a
	ldh [hFF9B], a
	jr nz, Jump_15_78f7
	ld a, $33
	ld [wC415], a
	pop bc
	ld hl, Call_15_4000
	add hl, bc
	ldh a, [hFFA3]
	ld e, a
	ldh a, [hFFA4]
	ld d, a
	ld a, $08
	ldh [hFF9B], a
Jump_15_7933:
	ldh a, [hFF9A]
	ld c, a
	ld b, $00
	ld a, $15
	call Call_1432
	ldh a, [hFFA3]
	add a, $20
	ldh [hFFA3], a
	ld e, a
	ldh a, [hFFA4]
	adc a, $00
	ldh [hFFA4], a
	ld d, a
	ld a, [wC4E4]
	add a, l
	ld l, a
	ld a, h
	adc a, $00
	ld h, a
	ldh a, [hFF9B]
	dec a
	ldh [hFF9B], a
	jr nz, Jump_15_7933
	ldh a, [hFF97]
	ld c, a
	ldh a, [hFF9A]
	add a, c
	ldh [hFF97], a
	cp $12
	jr c, Jump_15_797f
	sub $12
	ld e, a
	and a
	jr nz, Jump_15_7978
	ld [wC4E4], a
	ld a, [wC4E3]
	inc a
	ld [wC4E3], a
	ret
Jump_15_7978:
	ld a, $08
	sub e
	ld [wC4E4], a
	ret
Jump_15_797f:
	xor a
	ld [wC4E4], a
	ld a, [wC4E3]
	inc a
	ld [wC4E3], a
	jp Jump_15_77df
Jump_15_798d:
	ld a, $3b
	ld [wC415], a
	ld a, [wC4DF]
	sla a
	ld c, a
	ld b, $00
	ld hl, Data_15_6e90
	add hl, bc
	ld a, [hli]
	ld h, [hl]
	add a, $0a
	ld l, a
	ld a, h
	adc a, $00
	ld h, a
	ld a, [wC4E4]
	ld e, a
	ld a, $0a
	sub e
	ldh [hFF9A], a
	ld a, l
	add a, e
	ld l, a
	ld a, h
	adc a, $00
	ld h, a
	ldh a, [hFF97]
	ld c, a
	add a, $00
	ldh [hFFA5], a
	ld e, a
	ld a, $d0
	ldh [hFFA6], a
	ld d, a
	ld a, $40
	add a, c
	ldh [hFFA3], a
	ld a, $d2
	ldh [hFFA4], a
	ld a, $24
	ldh [hFF9B], a
Jump_15_79d1:
	ldh a, [hFF9A]
	ld c, a
	ld b, $00
	ld a, $15
	call Call_1432
	ldh a, [hFFA5]
	add a, $20
	ldh [hFFA5], a
	ld e, a
	ldh a, [hFFA6]
	adc a, $00
	ldh [hFFA6], a
	ld d, a
	ld a, [wC4E4]
	add a, $0a
	add a, l
	ld l, a
	ld a, h
	adc a, $00
	ld h, a
	ldh a, [hFF9B]
	dec a
	ldh [hFF9B], a
	jr nz, Jump_15_79d1
	ldh a, [hFF97]
	ld c, a
	ldh a, [hFF9A]
	add a, c
	ldh [hFF97], a
	cp $12
	jr c, Jump_15_7a14
	sub $12
	ld e, a
	and a
	jr z, Jump_15_7a10
	ld a, $0a
	sub e
Jump_15_7a10:
	ld [wC4E4], a
	ret
Jump_15_7a14:
	xor a
	ld [wC4E4], a
	ret
Data_15_7a19:
	db $c0, $db, $dc, $0c, $18, $06
Data_15_7a1f:
	db $0d, $0e, $0f, $10, $11, $0b, $0c, $cf, $82, $84, $86, $87, $89, $8b, $8d, $81
Data_15_7a2f:
	db $f5, $f6, $f7, $f8, $f9, $00, $0d, $18, $00, $19, $01, $0c

Call_15_7a3b:
	ld a, [wC191]
	and $a0
	ret z
	ld a, [wC4F5]
	and a
	jr z, Jump_15_7a5b
	ldh a, [hJoypadPressed]
	and a
	jr z, Jump_15_7a65
Jump_15_7a4c:
	ld a, $80
	ldh [hFFF2], a
Jump_15_7a50:
	xor a
	ld [wC4F5], a
	ld [wC4F6], a
	ld [wC4F8], a
	ret
Jump_15_7a5b:
	ldh a, [hJoypadPressed]
	bit 3, a
	ret z
	ld a, $01
	ld [wC4F5], a
Jump_15_7a65:
	ld a, [wC4F8]
	and a
	jr z, Jump_15_7a70
	dec a
	ld [wC4F8], a
	ret nz
Jump_15_7a70:
	ld a, [wC4F6]
	cp $36
	jr z, Jump_15_7a4c
	sla a
	ld c, a
	ld b, $00
	ld hl, wC471
	add hl, bc
	ld de, Data_15_7a19
	ld c, b
Jump_15_7a84:
	ld a, [de]
	cp [hl]
	jr z, Jump_15_7a97
	inc de
	inc c
	ld a, c
	cp $03
	jr nz, Jump_15_7a84
	ld a, [wC4F6]
	and a
	jr z, Jump_15_7a50
	jr Jump_15_7aad
Jump_15_7a97:
	ld a, $1c
	add a, c
	ld e, a
	ld a, $7a
	adc a, $00
	ld d, a
	ld a, [de]
	ld [wC4F7], a
	inc hl
	inc hl
	ld a, [wC4F6]
	inc a
	ld [wC4F6], a
Jump_15_7aad:
	ld de, Data_15_7a1f
	ld c, $00
Jump_15_7ab2:
	ld a, [de]
	cp [hl]
	jr z, Jump_15_7ad2
	inc de
	inc c
	ld a, c
	cp $08
	jr nz, Jump_15_7ab2
	jp Jump_15_7a4c
Jump_15_7ac0:
	ld a, $80
	ldh [hFFF2], a
	ld a, [wC4F7]
	ld [wC4F8], a
	ld a, [wC4F6]
	inc a
	ld [wC4F6], a
	ret
Jump_15_7ad2:
	ld a, $27
	add a, c
	ld e, a
	ld a, $7a
	adc a, $00
	ld d, a
	ld a, [de]
	cp $81
	jr z, Jump_15_7b03
	ldh [hFFF2], a
	inc hl
	ld de, Data_15_7a2f
	ld c, $00
Jump_15_7ae8:
	ld a, [de]
	cp [hl]
	jr z, Jump_15_7af5
	inc de
	inc c
	ld a, c
	cp $06
	jr nz, Jump_15_7ae8
	jr Jump_15_7ac0
Jump_15_7af5:
	ld a, $35
	add a, c
	ld e, a
	ld a, $7a
	adc a, $00
	ld d, a
	ldh a, [hFFF2]
	ld c, a
	ld a, [de]
	add a, c
Jump_15_7b03:
	ldh [hFFF2], a
	ld a, [wC4F7]
	ld [wC4F8], a
	ld a, [wC4F6]
	inc a
	ld [wC4F6], a
	ret

Call_15_7b13:
	ld a, [wC4FB]
	dec a
	ld c, a
	sla a
	add a, c
	ld c, a
	ld b, $00
	push bc
	ld hl, Data_15_6d97
	add hl, bc
	ld a, [hli]
	ld e, a
	ld a, [hli]
	ld d, a
	ld a, [hl]
	ld [wC415], a
	ld l, e
	ld h, d
	ld de, $8800
	ld bc, $1000
	ld a, $15
	call Call_1432
	call Call_15_6c8d
	pop bc
	ld hl, Data_15_7384
	add hl, bc
	ld a, [hli]
	ld e, a
	ld a, [hli]
	ld d, a
	ld a, [hli]
	ld [wC415], a
	ld l, e
	ld h, d
	ld de, $9800
	ld b, $15
	call Call_0f56
	ld a, [wC4FB]
	dec a
	sla a
	ld c, a
	ld b, $00
	ld hl, Data_15_6ae4
	add hl, bc
	ld a, [hli]
	ld h, [hl]
	ld l, a
	ld de, wDF80
	ld bc, $0038
	call Call_1441
	ld a, $01
	ldh [hFFC0], a
	call Call_0e29
	xor a
	ldh [hFFB6], a
	ld [wC1B4], a
	ldh [hFFB8], a
	ldh [hFFB9], a
	ldh [hFFBA], a
	ldh [hFFBB], a
	rst $18
	ds 1151, $00
