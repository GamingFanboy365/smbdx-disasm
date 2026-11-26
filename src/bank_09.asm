; Disassembled from Super Mario Bros. Deluxe (USA, Europe)
SECTION "ROM Bank $09", ROMX[$4000], BANK[$09]


Call_09_4000:
	ld a, $00
	ldh [rIE], a
	inc a
	ldh [rSB], a
	call DisableLCD
	ld a, $09
	rst $10
	dwb Call_07_56d9
	ld a, [wC191]
	and $80
	jr z, Jump_09_401d
	ld a, [wC4FB]
	and a
	jr nz, Jump_09_406c
Jump_09_401d:
	ld a, $18
	ld b, $09
	call Call_39f5
	ld a, $18
	ld b, $09
	ld de, Data_09_7850
	call Call_0f28
	call Call_128d
	ld a, $18
	ld b, $09
	ld de, $99c0
	ld hl, Data_09_7480
	call Call_0f56
	ld a, $00
	ldh [hFFB6], a
	ld [wC1B4], a
	ldh [hFFB9], a
	ldh [hFFBB], a
	ld a, $04
	ldh [hFFB8], a
	ld a, $70
	ldh [hFFBA], a
	ld hl, wDF01
	ld [hl], $99
	inc hl
	ld [hl], $d4
	inc hl
	ld [hl], $d2
	inc hl
	ld [hl], $08
	inc hl
	ld [hl], $7f
	inc hl
	ld [hl], $00
	ld a, $09
	call Call_1480
	jr Jump_09_4096
Jump_09_406c:
	ld a, $07
	ld [wC500], a
	ld a, $09
	rst $10
	dwb Call_07_5f15
	ld a, $09
	rst $10
	dwb Call_15_7b13
	ld hl, wC471
	ld a, [hl]
	cp $c0
	jr z, Jump_09_408d
	cp $db
	jr z, Jump_09_408d
	cp $dc
	jr nz, Jump_09_4096
Jump_09_408d:
	ld a, $01
	ld [wC4F5], a
	ld a, $02
	ldh [hFFB6], a
Jump_09_4096:
	ld a, $09
	ldh [rIE], a
	ld a, $87
	ldh [rLCDC], a
	ld hl, hGameState
	inc [hl]
	ld a, $01
	ld [wDA6E], a
	ret

Call_09_40a8:
	ldh a, [hFFB6]
	rst $00
JumpTable_09_40ab:
	dw Jump_09_40b1
	dw Jump_09_40cb
	dw Jump_09_40e0
Jump_09_40b1:
	ld a, [wC164]
	dec a
	ld [wC164], a
	jr z, Jump_09_40c1
	ldh a, [hJoypadPressed]
	and $09
	jr nz, Jump_09_40c1
	ret
Jump_09_40c1:
	ld a, $20
	ld [wC1AD], a
	ld hl, hFFB6
	inc [hl]
	ret
Jump_09_40cb:
	ld a, $09
	rst $10
	dwb Call_04_51a4
	ld a, [wC1AD]
	dec a
	ld [wC1AD], a
	jr z, Jump_09_40db
	ret
Jump_09_40db:
	ld a, $02
	ldh [hGameState], a
	ret
Jump_09_40e0:
	ld a, $09
	call Call_160f
	ld a, [wC4F5]
	and a
	jr nz, Jump_09_40f4
	ld a, $20
	ld [wC1AD], a
	ld a, $01
	ldh [hFFB6], a
Jump_09_40f4:
	ret
Data_09_40f5:
	db $00, $00, $bf, $03, $55, $02, $0b, $09, $00, $00, $bf, $03, $ff, $7f, $00, $00

Call_09_4105:
	ld a, $01
	ldh [rSB], a
	call DisableLCD
	xor a
	ldh [rIE], a
	ld a, $18
	ld b, $09
	call Call_39f5
	ld a, $07
	ldh [rSVBK], a
	ld a, $18
	ld b, $09
	ld de, Data_09_7750
	call Call_0f28
	xor a
	ldh [rSVBK], a
	ld hl, wDF80
	ld b, $20
Jump_09_412c:
	ld [hl], $ff
	inc hl
	ld [hl], $7f
	inc hl
	dec b
	jr nz, Jump_09_412c
	ld hl, wDFC0
	ld de, Data_09_40f5
	ld b, $10
Jump_09_413d:
	ld a, [de]
	ld [hli], a
	inc de
	dec b
	jr nz, Jump_09_413d
	call Call_128d
	ld a, $01
	ldh [rVBK], a
	ld hl, Data_09_7240
	ld de, $99c0
	ld bc, $0240
	ld a, $18
	ld [wC415], a
	ld a, $09
	call Call_1432
	xor a
	ldh [rVBK], a
	ld hl, Data_09_7000
	ld de, $99c0
	ld bc, $0240
	ld a, $18
	ld [wC415], a
	ld a, $09
	call Call_1432
	xor a
	ld [wC0C4], a
	ld [wC1CE], a
	ld [wC1C5], a
	ld [wC174], a
	ld [wC168], a
	ldh [hFFB6], a
	ld [wC1A8], a
	ld [wC0C1], a
	ld [wC170], a
	ld [wC1F2], a
	ld [wC17A], a
	ld [wC17B], a
	ld [wC17C], a
	ld [wC187], a
	ld [wC162], a
	ld [wC163], a
	ld [wC362], a
	ld [wC35C], a
	ldh [hFFB8], a
	ldh [hFFB9], a
	ldh [hFFBB], a
	ld [wC175], a
	ld [wC178], a
	ld [wC177], a
	ld a, $70
	ldh [hFFBA], a
	ld [wC176], a
	ld a, $0a
	ld [wC356], a
	ld a, $01
	ld [wC381], a
	ld a, $20
	ld [wC1AD], a
	ld a, $09
	rst $10
	dwb Call_07_56d9
	ld a, $0b
	ldh [rIE], a
	ld a, $87
	ldh [rLCDC], a
	ld hl, hGameState
	inc [hl]
	ld a, $01
	ld [wDA6E], a
	ld [wC409], a
	ld [wC40A], a
	ld [wC0C4], a
	ld [wC410], a
	dec a
	ld [wC400], a
	ld [wC401], a
	ld [wC3FD], a
	ld [wC407], a
	ld [wC408], a
	ld [wC40B], a
	ld [wC40C], a
	ld [wC40E], a
	ld [wC40D], a
	ld [wC411], a
	ld a, $ff
	ld [wC40F], a
	ld a, $86
	ld [wC402], a
	ld a, $01
	ld [wC403], a
	ld a, $0a
	ld [wC3FF], a
	ld a, $10
	ld [wC3FE], a
	ld a, $44
	ldh [rSTAT], a
	ret
Data_09_422e:
	db $4f, $58, $10, $00, $4f, $60, $12, $00, $4f, $68, $14, $00, $4f, $70, $16, $00
	db $4f, $79, $18, $00, $4f, $81, $1a, $00, $4f, $93, $1c, $00, $5f, $58, $1e, $00
	db $5f, $60, $20, $00, $5f, $68, $22, $00, $5f, $70, $24, $00, $5f, $78, $26, $00
	db $5f, $80, $28, $00, $5f, $88, $2a, $00, $5f, $90, $2c, $00, $5f, $98, $2e, $00
	db $5f, $a0, $30, $00, $5f, $88, $40, $00, $5f, $88, $42, $00, $5f, $90, $44, $00
	db $5f, $90, $46, $00, $5f, $98, $48, $00, $5f, $98, $4a, $00, $5f, $90, $4c, $00
	db $5f, $88, $4e, $00, $5f, $80, $50, $00, $4f, $80, $52, $00, $5f, $78, $54, $00
	db $5f, $80, $56, $00, $5f, $78, $58, $00, $5f, $70, $5a, $00, $4f, $60, $5c, $00
	db $5f, $58, $5e, $00, $5f, $70, $60, $00, $4f, $60, $62, $00, $4f, $68, $64, $00
	db $5f, $68, $66, $00, $5f, $70, $68, $00, $5f, $60, $6a, $00, $5f, $60, $6c, $00
	db $4f, $68, $6e, $00, $28, $04, $ff, $22, $08, $27, $04, $ff, $20, $04, $22, $04
	db $23, $04, $26, $04, $ff, $08, $04, $20, $04, $22, $10, $ff, $02, $08, $08, $08
	db $1f, $0c, $ff, $00, $10, $07, $0c, $1e, $04, $ff, $00, $10, $07, $10, $1d, $04
	db $ff, $00, $10, $07, $10, $1a, $0c, $ff, $00, $18, $07, $14, $19, $04, $ff, $00
	db $18, $07, $18, $18, $04, $ff, $00, $18, $07, $18, $12, $04, $17, $04, $ff, $00
	db $18, $07, $18, $12, $04, $14, $04, $16, $04, $ff, $00, $18, $07, $18, $10, $04
	db $12, $04, $14, $08, $ff, $00, $34, $0f, $08, $12, $08, $ff, $00, $34, $0e, $10
	db $ff, $00, $48, $ff
Data_09_4342:
	db $4a, $69, $70, $00, $4a, $71, $70, $20, $4a, $69, $72, $00, $4a, $70, $72, $20
	db $4a, $69, $74, $00, $4a, $70, $74, $20, $4a, $69, $76, $00, $4a, $70, $76, $20
Data_09_4362:
	db $3f, $43, $3a, $43, $33, $43, $28, $43, $1d, $43, $14, $43, $0d, $43, $06, $43
	db $ff, $42, $f8, $42, $f1, $42, $ea, $42, $e3, $42, $da, $42, $d5, $42, $d2, $42
Data_09_4382:
	db $03, $02, $02, $04, $01, $06, $00, $04, $01, $04, $00, $04, $01, $04, $00, $04
	db $01, $04, $00, $04

Call_09_4396:
	ldh a, [hFFB6]
	rst $00
JumpTable_09_4399:
	dw Jump_09_439d
	dw Jump_09_43c9
Jump_09_439d:
	ld a, [wC1AD]
	dec a
	ld [wC1AD], a
	jr z, Jump_09_43b7
	ld a, $09
	rst $10
	dwb Call_04_5221
	ldh a, [hFrameCounter]
	and $01
	jr z, Jump_09_43b6
	ld hl, wC40E
	inc [hl]
Jump_09_43b6:
	ret
Jump_09_43b7:
	ld a, $76
	ld [wDE68], a
	ld hl, wC164
	ld [hl], $f0
	inc hl
	ld [hl], $04
	ld hl, hFFB6
	inc [hl]
	ret
Jump_09_43c9:
	ldh a, [hFrameCounter]
	and $01
	jr z, Jump_09_43d3
	ld hl, wC40E
	inc [hl]
Jump_09_43d3:
	ld a, [wC40C]
	and a
	jr nz, Jump_09_43e0
	ld a, [wC403]
	and a
	jp nz, Jump_09_443f
Jump_09_43e0:
	ld a, [wC40F]
	and a
	jr z, Jump_09_43ed
	dec a
	ld [wC40F], a
	jp Jump_09_443f
Jump_09_43ed:
	ld a, [wC407]
	ld h, $00
	ld l, a
	ld c, $06
	call Call_1802
	ld hl, Data_09_7750
	add hl, de
	ld de, wDF80
	ld bc, $0040
	ld a, [wC40C]
	and a
	jr nz, Jump_09_4420
	ld a, [wC408]
	sla a
	sla a
	sla a
	ld b, $00
	ld c, a
	add hl, bc
	push hl
	ld hl, wDF80
	add hl, bc
	ld d, h
	ld e, l
	pop hl
	ld bc, $0008
Jump_09_4420:
	ld a, $18
	ld [wC415], a
	ld a, $09
	call Call_1432
	ld a, $01
	ldh [hFFC0], a
	ld b, $02
	ld a, [wC40C]
	and a
	jr nz, Jump_09_4438
	ld b, $00
Jump_09_4438:
	ld a, b
	ld [wC40F], a
	call Call_09_453c
Jump_09_443f:
	ld a, [wC3FE]
	and a
	jr nz, Jump_09_44b5
	ld a, [wC402]
	and a
	jr z, Jump_09_4452
	dec a
	ld [wC402], a
	jp Jump_09_44b5
Jump_09_4452:
	ld a, [wC403]
	and a
	jr z, Jump_09_4464
	dec a
	ld [wC403], a
	ld a, $ff
	ld [wC402], a
	jp Jump_09_44b5
Jump_09_4464:
	ld a, [wC3FF]
	and a
	jr nz, Jump_09_4479
	ld [wC401], a
	ld a, $5a
	ld [wC402], a
	ld a, $0a
	ld [wC3FF], a
	jr Jump_09_44b5
Jump_09_4479:
	ld a, [wC401]
	and a
	jr nz, Jump_09_4497
	ld a, [wC3FF]
	dec a
	ld [wC3FF], a
	sla a
	ld b, $00
	ld c, a
	ld hl, Data_09_4382
	add hl, bc
	ld a, [hli]
	ld [wC404], a
	ld a, [hl]
	ld [wC401], a
Jump_09_4497:
	ld a, [wC404]
	sla a
	sla a
	sla a
	ld c, $08
	ld h, $00
	ld l, a
	ld de, Data_09_4342
	add hl, de
	ld d, h
	ld e, l
	ld hl, wC000
	call Call_09_45bb
	ld hl, wC401
	dec [hl]
Jump_09_44b5:
	ld a, [wC3FE]
	and a
	jr z, Jump_09_44c8
	ld b, a
	ld a, [wC3FD]
	and $01
	ld a, b
	jr nz, Jump_09_44c8
	dec a
	ld [wC3FE], a
Jump_09_44c8:
	sla a
	ld h, $00
	ld l, a
	ld de, Data_09_4362
	add hl, de
	ld e, [hl]
	inc hl
	ld d, [hl]
	ld hl, wC008
Jump_09_44d7:
	ld a, [de]
	inc de
	cp $ff
	jr z, Jump_09_44f9
	sla a
	sla a
	ld b, $00
	ld c, a
	push hl
	ld hl, Data_09_422e
	add hl, bc
	push hl
	pop bc
	pop hl
	ld a, [de]
	inc de
	push de
	ld d, a
Jump_09_44f0:
	ld a, [bc]
	ld [hli], a
	inc bc
	dec d
	jr nz, Jump_09_44f0
	pop de
	jr Jump_09_44d7
Jump_09_44f9:
	ld a, [wC3FD]
	xor $01
	ld [wC3FD], a
	ld hl, wC164
	ld a, [hli]
	ld c, a
	ld a, [hl]
	ld b, a
	or c
	jp nz, Jump_09_45c2
	ld a, [wC411]
	and a
	jp nz, Jump_09_45c6
	ld a, [wC1B4]
	cp $03
	jr z, Jump_09_452e
	cp $02
	jr z, Jump_09_4528
	cp $01
	jr z, Jump_09_452e
	ld a, $3b
	ldh [hGameState], a
	jr Jump_09_4532
Jump_09_4528:
	ld a, $3d
	ldh [hGameState], a
	jr Jump_09_4532
Jump_09_452e:
	ld a, $3f
	ldh [hGameState], a
Jump_09_4532:
	ld a, [wC1B4]
	inc a
	and $03
	ld [wC1B4], a
	ret

Call_09_453c:
	ld a, [wC409]
	ld b, a
	ld a, [wC407]
	add a, b
	cp $04
	jr nz, Jump_09_454e
	dec a
	dec a
	dec b
	dec b
	jr Jump_09_456f
Jump_09_454e:
	cp $ff
	jr nz, Jump_09_456f
	inc a
	inc a
	ld c, a
	inc b
	inc b
	ld a, [wC40C]
	and a
	jr nz, Jump_09_4562
	call Call_09_4577
	jr Jump_09_456f
Jump_09_4562:
	ld a, $01
	ld [wC409], a
	dec a
	ld [wC40F], a
	ld [wC407], a
	ld a, c
Jump_09_456f:
	ld [wC407], a
	ld a, b
	ld [wC409], a
	ret

Call_09_4577:
	push af
	push bc
	ld a, [wC40A]
	ld b, a
	ld a, [wC408]
	add a, b
	cp $06
	jr nz, Jump_09_458b
	dec a
	dec a
	dec b
	dec b
	jr Jump_09_45b1
Jump_09_458b:
	cp $ff
	jr nz, Jump_09_45b1
	inc a
	inc a
	ld c, a
	inc b
	inc b
	ld a, [wC40D]
	inc a
	ld [wC40D], a
	cp $03
	jr nz, Jump_09_45b0
	ld a, $3c
	ld [wC40F], a
	ld a, $01
	ld [wC40A], a
	dec a
	ld [wC40D], a
	ld [wC408], a
Jump_09_45b0:
	ld a, c
Jump_09_45b1:
	ld [wC408], a
	ld a, b
	ld [wC40A], a
	pop bc
	pop af
	ret

Call_09_45bb:
	ld a, [de]
	ld [hli], a
	inc de
	dec c
	jr nz, Call_09_45bb
	ret
Jump_09_45c2:
	dec bc
	ld [hl], b
	dec hl
	ld [hl], c
Jump_09_45c6:
	ld a, [wC411]
	and a
	jr nz, Jump_09_45ee
	ldh a, [hJoypadPressed]
	and $09
	jr z, Jump_09_460d
	call Call_10a9
	ld a, $76
	ldh [hFFF2], a
	ld a, $01
	ld [wC411], a
	ld [wC40C], a
	ld [wC40F], a
	dec a
	ld [wC40D], a
	ld a, $3f
	ld [wC412], a
	ret
Jump_09_45ee:
	ld a, [wC412]
	dec a
	ld [wC412], a
	jr nz, Jump_09_460c
	ld a, $01
	ldh [rSB], a
	ld a, $00
	ldh [rSC], a
	ld a, $00
	ld [wDA6E], a
	xor a
	ld [wC1B4], a
	ld a, $18
	ldh [hGameState], a
Jump_09_460c:
	ret
Jump_09_460d:
	ld a, $00
	cp $01
	ret nz
	ldh a, [hJoypadHeld]
	and $40
	ret z
	ldh a, [hJoypadPressed]
	and $02
	ret z
	ld a, $24
	ldh [hFFF3], a
	call Call_09_4624
	ret

Call_09_4624:
	ld hl, $0000
	ld [hl], $0a
	xor a
	ld [sA2AA], a
	ld hl, $0000
	ld [hl], $ff
	ld a, $09
	rst $10
	dwb Call_0b_75a6
	ret
	db $0e, $00, $f0, $8b, $cb, $4f, $28, $01, $0c, $79, $ea, $82, $c2, $c9, $9a, $a6
	db $09, $00, $e0, $00, $da, $00, $e6, $00, $de, $00, $f4, $00, $e8, $00, $ef, $00
	db $de, $00, $eb, $00

Call_09_465d:
	call DisableLCD
	ld a, $00
	ldh [rIE], a
	ldh [hFF93], a
	call Call_128d
	xor a
	ld [wC0C4], a
	ld [wC174], a
	ld [wC168], a
	ldh [hFFB6], a
	ldh [hFFB8], a
	ldh [hFFB9], a
	ldh [hFFBB], a
	ld a, $70
	ldh [hFFBA], a
	ld a, $01
	ld [wC171], a
	ld a, $09
	call Call_1480
	xor a
	ld hl, wDF80
	ld [hli], a
	ld [hl], a
	inc a
	ldh [hFFC0], a
	ld a, $80
	ld [wC285], a
	ld a, $00
	ld [wC286], a
	ld a, [wC160]
	and a
	jr z, Jump_09_46a7
	call Call_09_46fb
	jr Jump_09_46e9
Jump_09_46a7:
	ld a, [wC17C]
	and a
	jr nz, Jump_09_46bd
	ld a, [wC17B]
	cp $27
	jr c, Jump_09_46e3
	jr nz, Jump_09_46bd
	ld a, [wC17A]
	cp $10
	jr c, Jump_09_46e3
Jump_09_46bd:
	ld a, [wC192]
	or $02
	ld [wC192], a
	ld a, [wC17C]
	and a
	jr nz, Jump_09_46db
	ld a, [wC17B]
	cp $75
	jr c, Jump_09_46e3
	jr nz, Jump_09_46db
	ld a, [wC17A]
	cp $30
	jr c, Jump_09_46e3
Jump_09_46db:
	ld a, [wC192]
	or $01
	ld [wC192], a
Jump_09_46e3:
	ld a, $09
	rst $10
	dwb Call_07_57ef
Jump_09_46e9:
	ld a, $69
	ld [wDE68], a
	ld a, $01
	ldh [rIE], a
	ld a, $87
	ldh [rLCDC], a
	ld hl, hGameState
	inc [hl]
	ret

Call_09_46fb:
	ld hl, wC17C
	ld a, [wC16F]
	cp [hl]
	jr z, Jump_09_4708
	jr nc, Jump_09_4735
	jr c, Jump_09_4720
Jump_09_4708:
	ld hl, wC17B
	ld a, [wC16E]
	cp [hl]
	jr z, Jump_09_4715
	jr nc, Jump_09_4735
	jr c, Jump_09_4720
Jump_09_4715:
	ld hl, wC17A
	ld a, [wC16D]
	cp [hl]
	jr z, Jump_09_4735
	jr nc, Jump_09_4735
Jump_09_4720:
	ld hl, wC17A
	ld a, [hli]
	ld [wC16D], a
	ld a, [hli]
	ld [wC16E], a
	ld a, [hli]
	ld [wC16F], a
	ld a, $09
	rst $10
	dwb Call_07_5669
Jump_09_4735:
	ret

Call_09_4736:
	ld hl, wC17C
	ld a, [wC16F]
	cp [hl]
	jr z, Jump_09_4743
	jr nc, Jump_09_476a
	jr c, Jump_09_475b
Jump_09_4743:
	ld hl, wC17B
	ld a, [wC16E]
	cp [hl]
	jr z, Jump_09_4750
	jr nc, Jump_09_476a
	jr c, Jump_09_475b
Jump_09_4750:
	ld hl, wC17A
	ld a, [wC16D]
	cp [hl]
	jr z, Jump_09_476a
	jr nc, Jump_09_476a
Jump_09_475b:
	ld hl, wC17A
	ld a, [hli]
	ld [wC16D], a
	ld a, [hli]
	ld [wC16E], a
	ld a, [hli]
	ld [wC16F], a
Jump_09_476a:
	rst $18

Call_09_476b:
	ldh a, [hFFB6]
	rst $00
JumpTable_09_476e:
	dw Jump_09_4772
	dw Jump_09_4791
Jump_09_4772:
	ld hl, wC285
	ld a, [hl]
	dec [hl]
	and a
	jr nz, Jump_09_4790
	ld hl, wC286
	ld a, [hl]
	dec [hl]
	and a
	jr nz, Jump_09_4790
	ld a, $70
	ld [wC285], a
	ld a, $01
	ld [wC286], a
	ld hl, hFFB6
	inc [hl]
Jump_09_4790:
	ret
Jump_09_4791:
	ldh a, [hJoypadPressed]
	and $09
	jr nz, Jump_09_479f
	ld hl, wC285
	ld a, [hl]
	dec [hl]
	and a
	jr nz, Jump_09_47bb
Jump_09_479f:
	xor a
	ld [wC285], a
	ld [wC286], a
	ldh [hFFB6], a
	ld [wC283], a
	ld a, [wC160]
	and a
	jr nz, Jump_09_47b7
	ld a, $14
	ldh [hGameState], a
	jr Jump_09_47bb
Jump_09_47b7:
	ld a, $1a
	ldh [hGameState], a
Jump_09_47bb:
	ret
Data_09_47bc:
	db $9a, $a7, $07, $00, $ed, $00, $e2, $00, $e6, $00, $de, $00, $f4, $00, $ee, $00
	db $e9, $00

Call_09_47ce:
	ld a, $00
	ldh [rIE], a
	ldh [hFF93], a
	call DisableLCD
	call Call_128d
	ld a, $00
	ld [wC0C4], a
	ldh [hFFB6], a
	ldh [hFFB8], a
	ldh [hFFB9], a
	ldh [hFFBB], a
	ld a, $70
	ldh [hFFBA], a
	ld de, wDF01
	ld hl, Data_09_47bc
	ld bc, $0012
	call Call_1441
	ld a, $09
	call Call_1480
	ld a, $00
	ld hl, wDF80
	ld [hli], a
	ld [hl], a
	inc a
	ldh [hFFC0], a
	ld a, $40
	ld [wC285], a
	ld a, $00
	ld [wC286], a
	ld a, $01
	ldh [rIE], a
	ldh [hFF93], a
	ld a, $87
	ldh [rLCDC], a
	ld hl, hGameState
	inc [hl]
	ret

Call_09_481f:
	ldh a, [hFFB6]
	rst $00
JumpTable_09_4822:
	dw Jump_09_4826
	dw Jump_09_4845
Jump_09_4826:
	ld hl, wC285
	ld a, [hl]
	dec [hl]
	and a
	jr nz, Jump_09_4844
	ld hl, wC286
	ld a, [hl]
	dec [hl]
	and a
	jr nz, Jump_09_4844
	ld a, $e0
	ld [wC285], a
	ld a, $00
	ld [wC286], a
	ld hl, hFFB6
	inc [hl]
Jump_09_4844:
	ret
Jump_09_4845:
	ldh a, [hJoypadPressed]
	and $09
	jr nz, Jump_09_4853
	ld hl, wC285
	ld a, [hl]
	dec [hl]
	and a
	jr nz, Jump_09_488d
Jump_09_4853:
	ld a, $00
	ld [wC285], a
	ld [wC286], a
	ldh [hFFB6], a
	ld a, [wC283]
	and a
	jr z, Jump_09_4868
	ld a, $1d
	ldh [hGameState], a
	ret
Jump_09_4868:
	ld a, [wC17F]
	dec a
	ld [wC17F], a
	bit 7, a
	jr nz, Jump_09_4889
	and a
	jr z, Jump_09_4889
	ld a, $04
	ldh [hGameState], a
	ld a, [wC163]
	ld [wC162], a
	ld hl, wC164
	ld [hl], $ff
	inc hl
	ld [hl], $01
	ret
Jump_09_4889:
	ld a, $0e
	ldh [hGameState], a
Jump_09_488d:
	ret
Data_09_488e:
	ds 25, $f7
	db $00, $01, $02, $03, $04, $05, $06, $07, $50, $51, $f7, $f7, $f7, $f7, $f7, $f7
	db $f7, $f7, $f7, $f7, $10, $11, $12, $13, $14, $15, $16, $17, $60, $61
	ds 225, $f7
	db $33, $1d, $1d, $1d, $1d, $1d, $1d, $33, $f7, $f7, $f7, $f7, $f7, $f7, $f7, $f7
	db $f7, $f7, $f7, $f7, $f5, $32, $22, $32, $45, $45, $f5, $20, $0f, $0f, $0f, $0f
	db $0f, $0f, $0f, $0f, $0f, $0f, $0f, $0f, $22, $32, $45, $32, $32, $55, $24, $25
	db $21, $1f, $1f, $1f, $1f, $1f, $1f, $1f, $1f, $1f, $0e, $23, $f5, $45, $1e, $45
	db $32, $22, $34, $35, $20, $1f, $1f, $1f, $1f, $1f, $1f, $1f, $1f, $21, $f5, $f5
	ds 25, $00
	db $02, $02, $02, $02, $02, $02, $02, $02, $02, $02, $00, $00, $00, $00, $00, $00
	db $00, $00, $00, $00, $02, $02, $02, $02, $02, $02, $02, $02, $02, $02
	ds 225, $00
	db $21
	ds 20, $01
	db $21
	ds 19, $01
	db $41, $01, $61, $01, $01, $01, $01, $21, $01, $01, $01, $01, $01, $01, $01, $01
	db $01, $01, $01, $01, $01, $01, $01, $61, $01, $01, $01, $01, $01, $01, $01, $01
	db $01, $01, $01, $01, $01, $01, $01

Call_09_4b5e:
	call DisableLCD
	ld a, $00
	ldh [rIE], a
	ld [wC0C4], a
	ld a, $1b
	ld b, $09
	call Call_39f5
	ld a, $00
	ld [wC356], a
	ld a, $ff
	ld [wDE68], a
	jr Jump_09_4b82

Call_09_4b7b:
	call DisableLCD
	ld a, $00
	ldh [rIE], a
Jump_09_4b82:
	call Call_128d
	ld a, $00
	ld [wC162], a
	ldh [hFFB6], a
	ldh [hFFB8], a
	ldh [hFFB9], a
	ldh [hFFBB], a
	ld a, $70
	ldh [hFFBA], a
	ld a, $30
	ld [wC326], a
	ld a, $09
	ld [wC357], a
	ld a, $09
	ld b, a
	ld de, Data_09_50a7
	call Call_0f28
	ld a, $09
	ld b, a
	ld de, $99c0
	ld hl, Data_09_488e
	call Call_0f56
	ld a, $09
	rst $10
	dwb Call_07_588c
	ld a, $01
	ldh [rIE], a
	ld a, $87
	ldh [rLCDC], a
	ld hl, hGameState
	inc [hl]
	ret

Call_09_4bc8:
	ldh a, [hFFB6]
	rst $00
JumpTable_09_4bcb:
	dw Jump_09_4bd1
	dw Jump_09_4c1d
	dw Jump_09_4c0a
Jump_09_4bd1:
	ldh a, [hJoypadPressed]
	and $01
	jr z, Jump_09_4bdd
	ld a, $02
	ldh [hFFB6], a
	jr Jump_09_4c0a
Jump_09_4bdd:
	ld a, [wC326]
	dec a
	ld [wC326], a
	and $1f
	jp nz, Jump_09_4c09
	call Call_09_4d0c
	ld a, [wC356]
	ld b, a
	ld a, [wC357]
	cp b
	jr nz, Jump_09_4bfa
	ld a, $24
	ldh [hFFF3], a
Jump_09_4bfa:
	ld a, [wC357]
	dec a
	ld [wC357], a
	bit 7, a
	jr z, Jump_09_4c09
	ld hl, hFFB6
	inc [hl]
Jump_09_4c09:
	ret
Jump_09_4c0a:
	call Call_09_4d0c
	ld a, [wC357]
	dec a
	ld [wC357], a
	bit 7, a
	jr z, Jump_09_4c1c
	ld hl, hFFB6
	dec [hl]
Jump_09_4c1c:
	ret
Jump_09_4c1d:
	ldh a, [hFFA6]
	dec a
	ldh [hFFA6], a
	and $0f
	jr nz, Jump_09_4c3a
	ldh a, [hFFA6]
	bit 4, a
	jr nz, Jump_09_4c37
	ld a, [wC356]
	ld [wC357], a
	call Call_09_4d0c
	jr Jump_09_4c3a
Jump_09_4c37:
	call Call_09_4d3e
Jump_09_4c3a:
	ldh a, [hJoypadPressed]
	and $09
	jr z, Jump_09_4c5f
	call Call_10a9
	ld a, $0a
	ld [wC356], a
	ld a, $00
	ldh [hFFB6], a
	ld a, [wC362]
	and a
	jr z, Jump_09_4c5b
	ld a, $00
	ld [wC163], a
	inc a
	ld [wC166], a
Jump_09_4c5b:
	ld a, $1a
	ldh [hGameState], a
Jump_09_4c5f:
	ret

Call_09_4c60:
	ld hl, $0000
	ld [hl], $0a
	ld a, $07
	ldh [rSVBK], a
	ld hl, wD878
	ld b, $00
	ldh a, [hFFA0]
	ld c, a
	sla a
	add a, c
	ld c, a
	add hl, bc
	push hl
	pop de
	call Call_3dfb
	ld hl, Data_09_507f
	ldh a, [hFFA0]
	sla a
	sla a
	ld c, a
	ld b, $00
	add hl, bc
	ld e, l
	ld d, h
	ld b, $04
	ld hl, wC327
Jump_09_4c8f:
	ld a, [de]
	ld [hli], a
	inc de
	dec b
	jr nz, Jump_09_4c8f
	ld de, wC34F
	ld b, $06
Jump_09_4c9a:
	ld a, $04
	ld [hli], a
	ld a, [de]
	ld [hli], a
	inc de
	dec b
	jr nz, Jump_09_4c9a
	ld [hl], $04
	inc hl
	ld [hl], $d0
	inc hl
	ld [hl], $04
	inc hl
	ld [hl], $f4
	inc hl
	push hl
	ld hl, wD800
	ld b, $00
	ldh a, [hFFA0]
	sla a
	sla a
	ld c, a
	sla a
	add a, c
	ld c, a
	add hl, bc
	push hl
	pop de
	pop hl
	ld b, $0c
Jump_09_4cc6:
	ld a, [de]
	ld [hli], a
	inc de
	dec b
	jr nz, Jump_09_4cc6
	ld [hl], $04
	inc hl
	ld [hl], $f4
	inc hl
	push hl
	ld hl, wD8A0
	ld b, $00
	ldh a, [hFFA0]
	ld c, a
	add hl, bc
	ld a, [hl]
	and a
	jr nz, Jump_09_4ce4
	ld d, $f8
	jr Jump_09_4ce6
Jump_09_4ce4:
	ld d, $cd
Jump_09_4ce6:
	ld hl, wD896
	ld b, $00
	ldh a, [hFFA0]
	ld c, a
	add hl, bc
	ld a, [hl]
	srl a
	srl a
	add a, $d1
	ld b, a
	ld a, [hl]
	and $03
	add a, $d1
	ld c, a
	pop hl
	ld a, $04
	ld [hli], a
	ld [hl], b
	inc hl
	ld [hli], a
	ld [hl], d
	inc hl
	ld [hli], a
	ld [hl], c
	xor a
	ldh [rSVBK], a
	ret

Call_09_4d0c:
	ld a, [wC357]
	ldh [hFFA0], a
	call Call_09_4c60
	ld b, $00
	ld a, [wC357]
	swap a
	ld c, a
	sla c
	rl b
	ld hl, $9a40
	add hl, bc
	ld c, l
	ld b, h
	ld hl, wDF01
	ld [hl], b
	inc hl
	ld [hl], c
	inc hl
	ld [hl], $14
	inc hl
	ld de, wC327
	ld b, $28
Jump_09_4d35:
	ld a, [de]
	ld [hli], a
	inc de
	dec b
	jr nz, Jump_09_4d35
	ld [hl], $00
	ret

Call_09_4d3e:
	ld b, $00
	ld a, [wC356]
	swap a
	ld c, a
	sla c
	rl b
	ld hl, $9a40
	add hl, bc
	ld c, l
	ld b, h
	ld hl, wDF01
	ld [hl], b
	inc hl
	ld [hl], c
	inc hl
	ld [hl], $54
	inc hl
	ld [hl], $00
	inc hl
	ld [hl], $f4
	inc hl
	ld [hl], $00
	ret

Call_09_4d63:
	ldh a, [hFFB6]
	rst $00
JumpTable_09_4d66:
	dw Jump_09_4d6a
	dw Jump_09_4d94
Jump_09_4d6a:
	ldh a, [hJoypadPressed]
	and $0b
	jr nz, Jump_09_4da7
	ld a, [wC326]
	dec a
	ld [wC326], a
	and $1f
	ret nz
	call Call_09_4d0c
	ld a, [wC357]
	dec a
	ld [wC357], a
	bit 7, a
	ret z
	ld hl, wC164
	ld [hl], $ba
	inc hl
	ld [hl], $03
	ld hl, hFFB6
	inc [hl]
	ret
Jump_09_4d94:
	ld hl, wC164
	ld e, [hl]
	inc hl
	ld d, [hl]
	dec de
	ld [hl], d
	dec hl
	ld [hl], e
	ld a, d
	or e
	jr z, Jump_09_4da7
	ldh a, [hJoypadPressed]
	and $0b
	ret z
Jump_09_4da7:
	xor a
	ldh [hFFB6], a
	ld a, $02
	ldh [hGameState], a
	ret
Data_09_4daf:
	db $41
	ds 18, $40
	db $41, $42, $53, $08, $09, $0a, $0b, $26, $27, $43, $43, $44, $28, $29, $2a, $2b
	db $2c, $2d, $2e, $f7, $42, $42, $53, $18, $19, $1a, $1b, $36, $37, $43, $53, $54
	db $38, $39, $3a, $3b, $3c, $3d, $3e, $f7, $42, $42, $f7, $56, $57, $58, $f7, $f7
	db $f7, $5a, $5b, $5c, $f7, $f7, $f7, $5d, $5e, $5f, $f7, $f7, $42, $42
	ds 18, $f7
	db $42, $41
	ds 18, $40
	db $41
	ds 21, $f7
	db $da, $f7, $db, $f7, $dc, $f7, $dd, $f7, $de, $f7, $df, $f7, $e0, $f7, $e1, $f7
	db $e2, $f7, $e3
	ds 21, $f7
	db $e4, $f7, $e5, $f7, $e6, $f7, $e7, $f7, $e8, $f7, $e9, $f7, $ea, $f7, $eb, $f7
	db $ec, $f7, $ed
	ds 21, $f7
	db $ee, $f7, $ef, $f7, $f0, $f7, $f1, $f7, $f2, $f7, $f3, $f7, $ce, $f7, $cf, $f7
	db $f8
	ds 23, $f7
	db $d0, $f7, $d1, $f7, $d2, $f7, $d3, $f7, $d4, $f7, $d5, $f7, $d6, $f7, $d7, $f7
	db $d8, $f7, $d9
	ds 21, $f7
	db $cd, $f7, $fa, $f7, $fb, $f7, $fc, $f7, $f7, $f7, $f7, $f7, $f7, $f7, $f7, $f7
	db $f7, $f7, $f7
	ds 20, $40
	db $f7, $f7, $cb, $f7, $ca, $f7, $cb, $f7, $f7, $dc, $e8, $e5, $e8, $eb, $f7, $f7
	db $de, $e7, $dd, $f7, $21
	ds 19, $01
	db $61
	ds 17, $02
	db $00, $01, $61
	ds 17, $02
	db $00, $01, $61
	ds 18, $00
	db $01, $61
	ds 18, $00
	db $01, $61
	ds 19, $41
	ds 200, $00
	ds 20, $41
	db $00, $00, $04, $00, $04, $00, $24, $00, $00, $00, $00, $00, $00, $00, $00, $00
	db $04, $04, $04, $00
Data_09_507f:
	db $05, $c4, $05, $c5, $05, $c6, $05, $c7, $05, $70, $05, $71, $04, $72, $04, $73
	db $04, $74, $04, $75, $04, $76, $04, $77, $04, $78, $04, $79, $04, $7a, $04, $7b
	db $04, $7c, $04, $7d, $04, $c2, $04, $c3
Data_09_50a7:
	db $00, $00, $ff, $7f, $00, $00, $00, $00, $9f, $63, $98, $3a, $d2, $25, $00, $00
	db $00, $00, $00, $00, $00, $00, $ff, $7f, $00, $00, $00, $00, $00, $00, $00, $00
	db $00, $00, $ff, $7f, $00, $00, $00, $00, $00, $00, $1f, $00, $00, $00, $00, $00
	db $00, $00, $e0, $03, $00, $00, $00, $00, $00, $00, $00, $7c, $00, $00, $00, $00

Call_09_50e7:
	ld a, $09
	rst $10
	dwb Call_07_588c
	call Call_09_51d9
	ret

Call_09_50f1:
	call DisableLCD
	ld a, $00
	ldh [rIE], a
	ld a, $1b
	ld b, $09
	call Call_39f5
	call Call_128d
	ld a, $00
	ld [wC162], a
	ldh [hFFB6], a
	ld [wC28F], a
	ld [wC290], a
	ld [wC324], a
	ld [wC325], a
	ldh [hFFA3], a
	ldh [hFFA4], a
	ldh [hFFB8], a
	ldh [hFFB9], a
	ldh [hFFBB], a
	ld a, $70
	ldh [hFFBA], a
	ld a, $60
	ld [wC326], a
	ld a, $09
	ld b, a
	ld de, Data_09_50a7
	call Call_0f28
	ld hl, wDFC2
	ld [hl], $ff
	inc hl
	ld [hl], $7f
	ld a, $09
	ld b, a
	ld de, $99c0
	ld hl, Data_09_4daf
	call Call_0f56
	ld hl, wC291
	ld b, $06
Jump_09_514a:
	ld a, $04
	ld [hli], a
	ld a, $f4
	ld [hli], a
	dec b
	jr nz, Jump_09_514a
	ld a, [wC362]
	and a
	jr z, Jump_09_516a
	ld a, $1f
	ld [wC163], a
	ld a, [wC362]
	bit 7, a
	jr nz, Jump_09_516a
	ld a, $00
	ld [wC166], a
Jump_09_516a:
	ld de, wC17A
	call Call_3dfb
	ld a, [wC166]
	and a
	jr nz, Jump_09_517a
	ld c, $f8
	jr Jump_09_517c
Jump_09_517a:
	ld c, $cd
Jump_09_517c:
	ld a, [wC163]
	srl a
	srl a
	add a, $d1
	ld d, a
	ld a, [wC163]
	and $03
	add a, $d1
	ld e, a
	ld a, $04
	ld hl, wDF01
	ld [hl], $9a
	inc hl
	ld [hl], $41
	inc hl
	ld [hl], $0b
	inc hl
	ld [hli], a
	ld [hl], d
	inc hl
	ld [hli], a
	ld [hl], c
	inc hl
	ld [hli], a
	ld [hl], e
	inc hl
	ld [hli], a
	ld [hl], $f4
	inc hl
	ld de, wC34F
	ld b, $06
Jump_09_51ae:
	ld a, $04
	ld [hli], a
	ld a, [de]
	ld [hli], a
	inc de
	dec b
	jr nz, Jump_09_51ae
	ld [hl], $04
	inc hl
	ld [hl], $d0
	inc hl
	ld [hl], $00
	ld a, $09
	call Call_1480
	call Call_09_521a
	ld a, $77
	ld [wDE68], a
	ld a, $01
	ldh [rIE], a
	ld a, $87
	ldh [rLCDC], a
	ld hl, hGameState
	inc [hl]
	ret

Call_09_51d9:
	ld hl, $0000
	ld [hl], $0a
	ld a, $07
	ldh [rSVBK], a
	ld a, $0a
	ld [wC356], a
Jump_09_51e7:
	ld a, [wC356]
	dec a
	ld e, a
	sla a
	add a, e
	ld e, a
	ld d, $00
	ld hl, wD87A
	add hl, de
	ld de, wC17C
	ld c, $03
Jump_09_51fb:
	ld a, [hl]
	ld b, a
	ld a, [de]
	cp b
	jr c, Jump_09_5211
	jr nz, Jump_09_5208
	dec de
	dec hl
	dec c
	jr nz, Jump_09_51fb
Jump_09_5208:
	ld a, [wC356]
	dec a
	ld [wC356], a
	jr nz, Jump_09_51e7
Jump_09_5211:
	xor a
	ldh [rSVBK], a
	ld hl, $0000
	ld [hl], $ff
	ret

Call_09_521a:
	ld de, wC291
	ld hl, wC29D
	ld b, $0c
Jump_09_5222:
	ld a, [de]
	ld [hli], a
	inc de
	dec b
	jr nz, Jump_09_5222
	ld a, $07
	ldh [rSVBK], a
	ld de, wD800
	ld hl, wC2A9
	ld b, $78
Jump_09_5234:
	ld a, [de]
	ld [hli], a
	inc de
	dec b
	jr nz, Jump_09_5234
	xor a
	ldh [rSVBK], a
	ret
Data_09_523e:
	db $48, $48, $48, $48, $48, $48, $48, $48, $48, $48, $00, $00, $00, $00, $00, $00
	db $58, $58, $58, $58, $58, $58, $58, $58, $58, $58, $00, $00, $00, $00, $00, $00
	db $68, $68, $68, $68, $68, $68, $68, $68, $68, $68, $00, $00, $00, $00, $00, $00
	db $78, $78, $78, $78, $78, $78, $78, $78, $78, $78, $00, $00, $00, $00, $00, $00
	db $88, $88, $88, $88, $88, $88, $88, $88, $88, $88, $00, $00, $00, $00, $00, $00
	db $98, $98, $98, $98, $98, $98, $98, $98, $98, $98, $00, $00, $00, $00, $00, $00
Data_09_529e:
	db $08, $18, $28, $38, $48, $58, $68, $78, $88, $98, $00, $00, $00, $00, $00, $00
	db $08, $18, $28, $38, $48, $58, $68, $78, $88, $98, $00, $00, $00, $00, $00, $00
	db $08, $18, $28, $38, $48, $58, $68, $78, $88, $98, $00, $00, $00, $00, $00, $00
	db $08, $18, $28, $38, $48, $58, $68, $78, $88, $98, $00, $00, $00, $00, $00, $00
	db $08, $18, $28, $38, $48, $58, $68, $78, $88, $98, $00, $00, $00, $00, $00, $00
	db $10, $20, $30, $48, $48, $48, $80, $80, $80, $80, $00, $00, $00, $00, $00, $00
Data_09_52fe:
	db $da, $db, $dc, $dd, $de, $df, $e0, $e1, $e2, $e3, $00, $00, $00, $00, $00, $00
	db $e4, $e5, $e6, $e7, $e8, $e9, $ea, $eb, $ec, $ed, $00, $00, $00, $00, $00, $00
	db $ee, $ef, $f0, $f1, $f2, $f3, $ce, $c9, $f8, $f4, $00, $00, $00, $00, $00, $00
	db $d0, $d1, $d2, $d3, $d4, $d5, $d6, $d7, $d8, $d9, $00, $00, $00, $00, $00, $00
	db $cd, $fa, $fb, $fc, $f4, $f4, $f4, $f4, $f4, $f4, $00, $00, $00, $00, $00, $00
	db $00, $f4, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00
Data_09_535e:
	db $70, $78, $80, $88, $90, $98
Data_09_5364:
	db $ff, $7f, $1f, $00, $e0, $03, $00, $7c, $00, $00, $ff, $03

Call_09_5370:
	ldh a, [hFFB6]
	rst $00
JumpTable_09_5373:
	dw Jump_09_5377
	dw Jump_09_54e1
Jump_09_5377:
	call Call_09_54f9
	ld a, [wC28F]
	and $f0
	cp $f0
	jr nc, Jump_09_5391
	cp $60
	jr c, Jump_09_539b
	ld a, [wC28F]
	and $0f
	ld [wC28F], a
	jr Jump_09_539b
Jump_09_5391:
	ld a, [wC28F]
	and $0f
	or $50
	ld [wC28F], a
Jump_09_539b:
	ld a, [wC28F]
	ld c, a
	ld b, $00
	ld hl, Data_09_523e
	add hl, bc
	ld d, [hl]
	ld hl, Data_09_529e
	add hl, bc
	ld e, [hl]
	ld a, [wC290]
	ld c, a
	ld b, $00
	ld hl, Data_09_535e
	add hl, bc
	ld c, [hl]
	ld hl, wC000
	ld [hl], d
	inc hl
	ld [hl], e
	inc hl
	ld [hl], $b4
	inc hl
	ld [hl], $00
	ldh a, [hFFA6]
	dec a
	ldh [hFFA6], a
	bit 5, a
	jr z, Jump_09_53d6
	inc hl
	ld [hl], $30
	inc hl
	ld [hl], c
	inc hl
	ld [hl], $b6
	inc hl
	ld [hl], $00
Jump_09_53d6:
	ldh a, [hJoypadPressed]
	and $08
	jr z, Jump_09_53ea
Jump_09_53dc:
	ld a, $ff
	ld [wDE68], a
	ld a, $24
	ldh [hFFF3], a
	ld hl, hFFB6
	inc [hl]
	ret
Jump_09_53ea:
	ldh a, [hJoypadPressed]
	and $04
	jr z, Jump_09_5424
	ld a, $47
	ldh [hFFF2], a
	call Call_09_55a5
	ld a, [wC325]
	inc a
	cp $0b
	jr c, Jump_09_5401
	ld a, $00
Jump_09_5401:
	ld [wC325], a
	call Call_09_55ba
	ld a, [wC325]
	and a
	jr nz, Jump_09_5417
	xor a
	ld [wC290], a
	ld [wC28F], a
	jp Jump_09_54c7
Jump_09_5417:
	ld a, $05
	ld [wC290], a
	ld a, $56
	ld [wC28F], a
	jp Jump_09_54c7
Jump_09_5424:
	ldh a, [hJoypadPressed]
	and $02
	jp nz, Jump_09_54a9
	ldh a, [hJoypadPressed]
	and $01
	ret z
	ld a, [wC28F]
	cp $56
	jr nc, Jump_09_53dc
	cp $53
	jr nc, Jump_09_5484
	cp $52
	jr nc, Jump_09_54b8
	cp $51
	jr nc, Jump_09_5447
	cp $50
	jr nc, Jump_09_54a9
Jump_09_5447:
	ld a, $44
	ldh [hFFF2], a
	ld a, $00
	ld [wC325], a
	ld a, [wC290]
	sla a
	ld c, a
	ld b, $00
	ld hl, wC291
	add hl, bc
	ld a, [wC324]
	add a, $04
	ld [hli], a
	push hl
	ld a, [wC28F]
	ld c, a
	ld b, $00
	ld hl, Data_09_52fe
	add hl, bc
	ld a, [hl]
	pop hl
	ld [hl], a
	ld a, [wC290]
	cp $05
	jr c, Jump_09_547e
	ld a, $56
	ld [wC28F], a
	jr Jump_09_54c7
Jump_09_547e:
	inc a
	ld [wC290], a
	jr Jump_09_54c7
Jump_09_5484:
	ld a, $44
	ldh [hFFF2], a
	ld a, [wC324]
	inc a
	and $03
	ld [wC324], a
	sla a
	ld c, a
	ld b, $00
	ld hl, Data_09_5364
	add hl, bc
	ld e, l
	ld d, h
	ld hl, wDF82
	ld a, [de]
	ld [hli], a
	inc de
	ld a, [de]
	ld [hl], a
	ld a, $01
	ldh [hFFC0], a
	ret
Jump_09_54a9:
	ld a, $63
	ldh [hFFF2], a
	ld a, [wC290]
	cp $00
	ret z
	dec a
	ld [wC290], a
	ret
Jump_09_54b8:
	ld a, $44
	ldh [hFFF2], a
	ld a, [wC290]
	cp $05
	ret nc
	inc a
	ld [wC290], a
	ret
Jump_09_54c7:
	ld hl, wDF01
	ld [hl], $9a
	inc hl
	ld [hl], $4d
	inc hl
	ld [hl], $06
	inc hl
	ld de, wC291
	ld b, $0c
Jump_09_54d8:
	ld a, [de]
	ld [hli], a
	inc de
	dec b
	jr nz, Jump_09_54d8
	ld [hl], $00
	ret
Jump_09_54e1:
	ld a, [wC326]
	dec a
	ld [wC326], a
	jr nz, Jump_09_54f8
	ld a, $09
	rst $10
	dwb Call_07_5a04
	ld a, $00
	ldh [hFFB6], a
	ld a, $12
	ldh [hGameState], a
Jump_09_54f8:
	ret

Call_09_54f9:
	ldh a, [hJoypadHeld]
	ld c, a
	ld b, $04
Jump_09_54fe:
	rlc c
	jr c, Jump_09_550b
	dec b
	jr nz, Jump_09_54fe
	xor a
	ldh [hFFA3], a
	ldh [hFFA4], a
	ret
Jump_09_550b:
	ldh a, [hFFA3]
	cp $20
	jr nc, Jump_09_551b
	ldh a, [hFFA3]
	inc a
	ldh [hFFA3], a
	cp $01
	jr z, Jump_09_5525
	ret
Jump_09_551b:
	ldh a, [hFFA4]
	inc a
	ldh [hFFA4], a
	and $03
	jr z, Jump_09_5525
	ret
Jump_09_5525:
	ld a, $47
	ldh [hFFF2], a
	ld a, b
	cp $04
	jr z, Jump_09_553b
	cp $03
	jr z, Jump_09_5544
	cp $02
	jr z, Jump_09_554d
	cp $01
	jr z, Jump_09_5579
	ret
Jump_09_553b:
	ld a, [wC28F]
	add a, $10
	ld [wC28F], a
	ret
Jump_09_5544:
	ld a, [wC28F]
	sub $10
	ld [wC28F], a
	ret
Jump_09_554d:
	ld a, [wC28F]
	cp $56
	jr nc, Jump_09_556c
	cp $53
	jr nc, Jump_09_5573
	dec a
	ld [wC28F], a
	and $0f
	cp $0f
	jr nz, Jump_09_55a4
	ld a, [wC28F]
	add a, $0a
	ld [wC28F], a
	jr Jump_09_55a4
Jump_09_556c:
	ld a, $55
	ld [wC28F], a
	jr Jump_09_55a4
Jump_09_5573:
	ld a, $52
	ld [wC28F], a
	ret
Jump_09_5579:
	ld a, [wC28F]
	cp $56
	jr nc, Jump_09_5598
	cp $53
	jr nc, Jump_09_559f
	inc a
	ld [wC28F], a
	and $0f
	cp $0a
	jr c, Jump_09_55a4
	ld a, [wC28F]
	sub $0a
	ld [wC28F], a
	jr Jump_09_55a4
Jump_09_5598:
	ld a, $50
	ld [wC28F], a
	jr Jump_09_55a4
Jump_09_559f:
	ld a, $56
	ld [wC28F], a
Jump_09_55a4:
	ret

Call_09_55a5:
	ld a, [wC325]
	and a
	jr nz, Jump_09_55b9
	ld de, wC291
	ld hl, wC29D
	ld b, $0c
Jump_09_55b3:
	ld a, [de]
	ld [hli], a
	inc de
	dec b
	jr nz, Jump_09_55b3
Jump_09_55b9:
	ret

Call_09_55ba:
	ld a, [wC325]
	sla a
	sla a
	ld c, a
	sla a
	add a, c
	ld c, a
	ld b, $00
	ld hl, wC29D
	add hl, bc
	push hl
	pop de
	ld hl, wC291
	ld b, $0c
Jump_09_55d3:
	ld a, [de]
	ld [hli], a
	inc de
	dec b
	jr nz, Jump_09_55d3
	ret
	db $00
Jump_09_55db:
	ldh a, [hFFB6]
	rst $00
JumpTable_09_55de:
	dw Jump_09_55e2
	dw Jump_09_5628
Jump_09_55e2:
	call DisableLCD
	xor a
	ldh [rIE], a
	ldh [hFF93], a
	ldh [rSCY], a
	ld [wC0C1], a
	ld a, $e4
	ldh [rBGP], a
	ld hl, Data_09_7750
	ld de, $8800
	ld bc, $0600
	ld a, $1b
	ld [wC415], a
	ld a, $09
	call Call_1432
	ld hl, Data_09_7d50
	ld de, $9800
	ld bc, $0240
	ld a, $1b
	ld [wC415], a
	ld a, $09
	call Call_1432
	ld a, $01
	ldh [rIE], a
	ldh [hFF93], a
	ld a, $81
	ldh [rLCDC], a
	ld hl, hFFB6
	inc [hl]
	ret
Jump_09_5628:
	ret
Data_09_5629:
	db $ff, $ff, $80, $81, $82, $83, $84, $85, $86, $87, $88
	ds 23, $ff
	db $89, $8a, $8b, $8c, $8d, $8e, $8f, $90, $91
	ds 23, $ff
	db $92, $93, $94, $95, $96, $97, $98, $99, $9a, $ff, $ff, $ff, $ff, $ff, $ff, $ff
	db $26, $27, $ff, $ff, $ff, $ff, $ff, $ff, $ff, $ff, $ff, $ff, $ff, $ff, $ff, $ff
	db $9b, $9c, $9d, $9e, $9f, $a0, $a1, $a2, $a3, $a4, $a5, $a6, $a7, $a8, $a9, $aa
	db $ab, $ff, $ff, $ff, $ff, $ff, $ff, $ff, $ff, $ff, $ff, $ff, $ff, $ff, $ff, $ff
	db $ac, $ad, $ae, $af, $b0, $b1, $b2, $b3, $b4, $b5, $b6, $b7, $b8, $b9, $ba, $bb
	db $bc, $ff, $ff, $ff, $ff, $ff, $ff, $ff, $ff, $ff, $ff, $ff, $ff, $ff, $ff, $ff
	db $bd, $be, $bf, $c0, $c1, $c2, $c3, $c4, $c5, $c6, $c7, $c8, $c9, $ca, $cb, $cc
	db $cd, $ff, $ff, $ff, $ff, $ff, $ff, $ff, $ff, $ff, $ff, $ff, $ff, $ff, $ff, $ff
	db $ce, $cf, $d0, $d1, $d2, $d3, $d4, $d5, $d6, $d7, $d8, $d9, $da, $db, $dc, $dd
	db $de, $ff, $ff, $ff, $ff, $ff, $ff, $ff, $ff, $ff, $ff, $ff, $ff, $ff, $ff, $ff
	db $e0, $e1, $e2, $e3, $e4, $e5, $e6, $e7, $e8, $e9, $ea, $eb, $ec, $ed, $ff, $ee
	db $ef, $ff, $ff, $ff, $ff, $ff, $ff, $ff, $ff, $ff, $ff, $ff, $ff, $ff, $ff, $ff
	db $f0, $f1, $f2, $ff, $f3, $f4, $f5, $f6, $f2, $ff, $f5, $f7, $f8, $f9, $f6, $f2
	db $f3, $ff, $ff, $ff, $ff, $ff, $ff, $ff, $ff, $ff, $ff, $ff, $ff, $ff, $ff, $ff
	db $fa, $fb, $fc, $ff, $fb, $fb, $fa, $fd, $fc, $ff, $fa, $fd, $fc, $fe, $fd, $fc
	db $fb
	ds 84, $ff
	db $17, $0e, $20, $ff, $10, $0a, $16, $0e
	ds 54, $ff
	db $24, $ff, $0c, $18, $17, $1d, $12, $17, $1e, $0e
	ds 26, $ff
	db $20, $08, $25, $04
	ds 55, $ff
	db $1d, $18, $19, $ff, $25, $ff, $ff, $00, $00, $00, $00, $00, $00, $ff, $ff, $ff
	db $ff, $ff, $ff, $ff, $ff, $ff, $ff, $ff, $ff, $ff, $ff, $ff
Data_09_5869:
	ds 34, $00
	db $04, $04, $04, $04, $04, $04, $04, $04, $04
	ds 119, $00
	ds 16, $04
	ds 212, $00
	db $01, $01, $01, $01, $01, $01, $01, $01, $01, $01
	ds 22, $00
	db $01, $01, $01, $01, $01, $01, $01, $01, $01, $01
	ds 22, $00
	db $01, $01, $01, $01, $01, $01, $01, $01, $01, $01
	ds 22, $00
	db $01, $01, $00, $01, $01, $01, $01, $01, $01, $01
	ds 22, $00
	db $01, $01, $01, $01, $01, $01, $01, $01, $01, $01
	ds 20, $00
	db $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $00, $00, $00
	db $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00
Data_09_5aa9:
	db $ff, $07, $ff, $01, $14, $00, $00, $00, $ff, $73, $ff, $01, $00, $00, $00, $00
	db $00, $00, $4a, $29, $b5, $56, $ff, $73, $00, $00, $00, $00, $00, $00, $00, $00
	db $ff, $07, $3b, $01, $14
	ds 19, $00
	db $ff, $73, $ff, $01, $00, $00, $00, $00
Jump_09_5ae9:
	ldh a, [hFFB6]
	rst $00
JumpTable_09_5aec:
	dw Jump_09_5af4
	dw Jump_09_5b32
	dw Jump_09_5b4b
	dw Jump_09_5b58
Jump_09_5af4:
	call DisableLCD
	ld a, $ff
	ld [wDE68], a
	xor a
	ldh [rIE], a
	ldh [rSCY], a
	ld a, $04
	ldh [rSCX], a
	ld a, $09
	rst $10
	dwb Call_07_5485
	call Call_09_5cb9
	call Call_09_5d37
	ld a, $01
	ldh [rIE], a
	ldh [hFF97], a
	xor a
	ldh [hFF98], a
	ldh [hFF99], a
	ld [wC1B7], a
	ld a, $81
	ldh [rLCDC], a
	ld a, $04
	ld [wC0C1], a
	ld a, $14
	ld [wC40F], a
	ld hl, hFFB6
	inc [hl]
	ret
Jump_09_5b32:
	ld a, [wC40F]
	dec a
	ld [wC40F], a
	and a
	jr nz, Jump_09_5b4a
	ld a, $6c
	ld [wDE68], a
	ld a, $1e
	ld [wC40F], a
	ld hl, hFFB6
	inc [hl]
Jump_09_5b4a:
	ret
Jump_09_5b4b:
	ldh a, [hFF99]
	and a
	jr z, Jump_09_5b54
	call Call_09_5c00
	ret
Jump_09_5b54:
	call Call_09_5b66
	ret
Jump_09_5b58:
	ld a, [wC40F]
	dec a
	ld [wC40F], a
	jr nz, Jump_09_5b65
	ld a, $04
	ldh [hGameState], a
Jump_09_5b65:
	ret

Call_09_5b66:
	ldh a, [hJoypadPressed]
	ld b, a
	bit 2, a
	jr z, Jump_09_5b70
	jp Jump_09_5bef
Jump_09_5b70:
	and $09
	jp z, Jump_09_5bcb
	call Call_10a9
	xor a
	ld [wC1EF], a
	ldh a, [hFF97]
	and a
	jr nz, Jump_09_5ba7
	xor a
	ld [wC162], a
	ld [wC163], a
	ld [wC1A9], a
	ld [wC1AA], a
	ld [wC1AB], a
	ld [wC1AC], a
	ld a, [wC1B2]
	and a
	ld a, $05
	jr z, Jump_09_5b9e
	ld a, $0a
Jump_09_5b9e:
	ld [wC17F], a
	ld hl, hFFB6
	inc [hl]
	jr Jump_09_5bee
Jump_09_5ba7:
	ld a, $00
	and a
	jr nz, Jump_09_5bbe
	ld a, [wC169]
	and a
	jr nz, Jump_09_5bbe
	ld a, [wC163]
	ld [wC162], a
	ld hl, hFFB6
	inc [hl]
	jr Jump_09_5bee
Jump_09_5bbe:
	ldh a, [hFF97]
	ldh [hFF98], a
	ld a, $02
	ldh [hFF97], a
	dec a
	ldh [hFF99], a
	jr Jump_09_5bee
Jump_09_5bcb:
	bit 1, b
	jr z, Jump_09_5bd9
	ld a, $63
	ldh [hFFF2], a
	ld a, $18
	ldh [hGameState], a
	jr Jump_09_5bee
Jump_09_5bd9:
	ldh a, [hFFA6]
	and a
	jr z, Jump_09_5bee
	ld a, b
	ldh a, [hJoypadHeld]
	and $c0
	jr z, Jump_09_5bee
	ld a, b
	and $c0
	ld hl, Jump_09_5bef
	jp Jump_09_5c66
Jump_09_5bee:
	ret
Jump_09_5bef:
	ld a, $47
	ldh [hFFF2], a
	ldh a, [hFF97]
	ldh [hFF98], a
	xor $01
	ldh [hFF97], a
	ld a, $08
	ldh [hFF9B], a
	ret

Call_09_5c00:
	ldh a, [hJoypadPressed]
	ld b, a
	ldh a, [hJoypadHeld]
	bit 6, a
	jr z, Jump_09_5c11
	bit 6, b
	ld hl, Data_09_5c9b
	jp Jump_09_5c66
Jump_09_5c11:
	bit 7, a
	jr z, Jump_09_5c1d
	bit 7, b
	ld hl, Data_09_5ca4
	jp Jump_09_5c66
Jump_09_5c1d:
	bit 4, a
	jr z, Jump_09_5c29
	bit 4, b
	ld hl, Data_09_5c87
	jp Jump_09_5c66
Jump_09_5c29:
	bit 5, a
	jr z, Jump_09_5c35
	bit 5, b
	ld hl, Data_09_5c91
	jp Jump_09_5c66
Jump_09_5c35:
	ld a, b
	and $09
	jr z, Jump_09_5c50
	call Call_10a9
	xor a
	ld [wC1EF], a
	ld a, [wC3F1]
	ld [wC162], a
	ld [wC163], a
	ld hl, hFFB6
	inc [hl]
	jr Jump_09_5c65
Jump_09_5c50:
	bit 1, b
	jr z, Jump_09_5c65
	ld a, $63
	ldh [hFFF2], a
	ldh a, [hFF97]
	ldh [hFF98], a
	ld a, $01
	ldh [hFF97], a
	dec a
	ldh [hFF99], a
	jr Jump_09_5c65
Jump_09_5c65:
	ret
Jump_09_5c66:
	jr z, Jump_09_5c71
	ld a, $10
	ldh [hFF9A], a
	xor a
	ldh [hFF9B], a
	jr Jump_09_5c7b
Jump_09_5c71:
	ldh a, [hFF9A]
	and a
	jr z, Jump_09_5c7b
	dec a
	ldh [hFF9A], a
	jr Jump_09_5c86
Jump_09_5c7b:
	ldh a, [hFF9B]
	and a
	jr z, Jump_09_5c85
	dec a
	ldh [hFF9B], a
	jr Jump_09_5c86
Jump_09_5c85:
	jp hl
Jump_09_5c86:
	ret
Data_09_5c87:
	db $fa, $f1, $c3, $c6, $04, $e6, $1f, $c3, $ad, $5c
Data_09_5c91:
	db $fa, $f1, $c3, $d6, $04, $e6, $1f, $c3, $ad, $5c
Data_09_5c9b:
	db $fa, $f1, $c3, $3c, $e6, $1f, $c3, $ad, $5c
Data_09_5ca4:
	db $fa, $f1, $c3, $3d, $e6, $1f, $c3, $ad, $5c, $ea, $f1, $c3, $3e, $08, $e0, $9b
	db $3e, $47, $e0, $f2, $c9

Call_09_5cb9:
	ld hl, Data_09_5da0
	ld de, $8800
	ld bc, $1000
	ld a, $0f
	ld [wC415], a
	ld a, $09
	call Call_1432
	ld a, $01
	ldh [rVBK], a
	ld hl, Data_09_5869
	ld de, $9800
	ld bc, $0240
	call Call_1441
	xor a
	ldh [rVBK], a
	ld hl, Data_09_5629
	ld de, $9800
	ld bc, $0240
	call Call_1441
	ld hl, Data_09_5aa9
	ld b, $20
	ld a, $80
	ldh [rBCPS], a
Jump_09_5cf4:
	ld a, [hli]
	ldh [rBCPD], a
	ld a, [hli]
	ldh [rBCPD], a
	dec b
	jr nz, Jump_09_5cf4
	ret

Call_09_5cfe:
	xor a
	ld hl, $9a30
	ld [hl], a
	ld a, [wC16D]
	ldh [hFFA5], a
	ld a, [wC16E]
	ldh [hFFA4], a
	ld a, [wC16F]
	ldh [hFFA3], a
	ld hl, hFF97
	call Call_3d54
	ld de, $9a2f
	ld c, $06
Jump_09_5d1d:
	ld a, [hld]
	and $0f
	ld [de], a
	dec de
	dec c
	jr nz, Jump_09_5d1d
	ld hl, $9a2a
Jump_09_5d28:
	ld a, [hl]
	cp $ff
	jr z, Jump_09_5d30
	and a
	jr nz, Jump_09_5d36
Jump_09_5d30:
	ld a, $ff
	ld [hl], a
	inc hl
	jr Jump_09_5d28
Jump_09_5d36:
	ret

Call_09_5d37:
	xor a
	ldh [hFFA6], a
	ld a, $00
	and a
	jr nz, Jump_09_5d51
	ld hl, $0000
	ld [hl], $0a
	ld a, [wC16B]
	call Call_0ff6
	ld hl, $0000
	ld [hl], $ff
	jr nc, Jump_09_5d70
Jump_09_5d51:
	ld a, $01
	ldh [hFFA6], a
	call Call_09_5cfe
	ld de, $99ec
	ld a, [wC163]
	ld [wC3F1], a
	ld b, a
	and $03
	inc a
	ld [de], a
	dec de
	dec de
	srl b
	srl b
	inc b
	ld a, b
	ld [de], a
	ret
Jump_09_5d70:
	ld hl, $9a2a
	ld a, $ff
	ld [hli], a
	ld [hli], a
	ld a, $02
	ld [hli], a
	ld c, $04
	xor a
Jump_09_5d7d:
	ld [hli], a
	dec c
	jr nz, Jump_09_5d7d
	ld hl, $9985
	ld [hl], $24
	ld hl, $99c5
	ld de, $99e5
	ld c, $0a
	ld a, $ff
Jump_09_5d90:
	ld [hli], a
	ld [de], a
	inc de
	dec c
	jr nz, Jump_09_5d90
	ret
	db $00, $00, $00, $00, $00, $00, $00, $00, $00
Data_09_5da0:
	ds 4704, $00
Data_09_7000:
	ds 576, $00
Data_09_7240:
	ds 576, $00
Data_09_7480:
	ds 720, $00
Data_09_7750:
	ds 256, $00
Data_09_7850:
	ds 1280, $00
Data_09_7d50:
	ds 688, $00
