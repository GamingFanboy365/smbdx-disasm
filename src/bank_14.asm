; Disassembled from Super Mario Bros. Deluxe (USA, Europe)
SECTION "ROM Bank $14", ROMX[$4000], BANK[$14]


Call_14_4000:
	ldh a, [hFFB6]
	rst $00
JumpTable_14_4003:
	dw Jump_14_40b7
	dw Jump_14_4110
	dw Jump_14_41d4
	dw Jump_14_4373
	dw Jump_14_4584
	dw Jump_14_48c7
	dw Jump_14_4ae4
	dw Jump_14_4b37
	dw Jump_14_4b6c
	dw Jump_14_5667
	dw Jump_14_593f
	dw Jump_14_5a5f
	dw Jump_14_5667
	dw Jump_14_5c58
	dw Jump_14_5a5f
	dw Jump_14_668c
	dw Jump_14_6850
	dw Jump_14_691c
	dw Jump_14_668c
	dw Jump_14_6a37
	dw Jump_14_691c
	dw Jump_14_4fbd
	dw Jump_14_50b5
	dw Call_14_5110
	dw Jump_14_5262
	dw Jump_14_52d4
Data_14_4037:
	dw Jump_14_63ff
	dw Jump_14_7fff
	dw Jump_1097
	dw Jump_016b
	dw Jump_14_63ff
	dw Jump_323e
	dw Jump_1097
	dw Rst00
	dw Jump_14_7fff
	dw Jump_14_50fa
	dw Jump_14_7d0d
	dw Jump_1c07
	dw Jump_14_63ff
	db $1b, $00, $15, $58, $00, $00, $ff, $7f, $be, $02, $5d, $01, $0b, $30, $7e, $02
	db $7c, $01, $db, $00, $13, $00, $dd, $03, $72, $03, $10, $02, $6b, $01, $ff, $63
	db $df, $02, $ba, $4c, $07, $1c, $ff, $63, $ff, $7f, $00, $02, $00, $00, $ff, $63
	db $ff, $7f, $ef, $3d, $00, $00, $e0, $7d, $e0, $7d, $e0, $7d, $e0, $7d, $e0, $7d
	db $e0, $7d, $e0, $7d, $e0, $7d, $e0, $7d, $e0, $7d, $e0, $7d, $e0, $7d, $e0, $7d
	db $e0, $7d, $e0, $7d, $e0, $7d, $ff, $63, $ff, $7f, $bc, $02, $19, $00, $ff, $7f
	db $ff, $22, $d3, $04, $00, $00
Jump_14_40b7:
	call DisableLCD
	xor a
	ldh [rIE], a
	ldh [hFF93], a
	ld hl, wD000
	ld bc, $0dff
	call ClearMemory
	ld a, $14
	rst $10
	dwb Call_07_56d9
	ld a, [wC191]
	ld [wC4F9], a
	xor a
	ld [wC163], a
Jump_14_40d8:
	ld a, $14
	rst $10
	dwb Call_07_5b10
	ld a, [wC194]
	and a
	jr nz, Jump_14_40ef
	ld a, [wC163]
	inc a
	and $1f
	ld [wC163], a
	jr nz, Jump_14_40d8
Jump_14_40ef:
	ld [wC4FA], a
	ld hl, wD905
	ld [hl], $cf
	inc hl
	ld [hl], $07
	ld a, $04
	ld [wD907], a
	ld [wD909], a
	ld a, $04
	ld [wD90D], a
	xor a
	ld [wC41D], a
	call Call_14_4189
	jr Jump_14_4118
Jump_14_4110:
	call Call_1258
	xor a
	ldh [rIE], a
	ldh [hFF93], a
Jump_14_4118:
	ld a, $75
	ld [wDE68], a
	ld a, $22
	ld [wC415], a
	ld hl, Call_14_4000
	ld de, $8000
	ld bc, $1800
	ld a, $14
	call Call_1432
	ld a, $22
	ld [wC415], a
	ld hl, Data_14_5800
	ld a, $14
	call Call_1570
	ld a, $14
	ld b, $14
	ld de, Data_14_4037
	call Call_0f28
	ld a, $90
	ld [wC178], a
	xor a
	ldh [hFFB8], a
	ldh [hFFB9], a
	ldh [hFFBA], a
	ldh [hFFBB], a
	ld [wC177], a
	ld [wC4EC], a
	ld a, $01
	ldh [rVBK], a
	ld hl, wD240
	ld de, $9800
	ld bc, $0240
	call Call_1441
	xor a
	ldh [rVBK], a
	ld hl, wD000
	ld de, $9800
	ld bc, $0240
	call Call_1441
	ld a, $02
	ld [wC0C1], a
	ld a, $01
	ldh [rIE], a
	ldh [hFF93], a
	ld a, $e7
	ldh [rLCDC], a

Call_14_4189:
	ld hl, hFFB6
	inc [hl]
	ret
Data_14_418e:
	db $09, $03, $ff, $15
Data_14_4192:
	db $03, $04, $05, $06, $01, $ff, $03, $ff, $00, $02
Data_14_419c:
	db $58, $18, $00, $00, $58, $20, $02, $00
Data_14_41a4:
	db $78, $2c, $10, $01, $78, $34, $12, $01, $78, $3c, $14, $01, $88, $2c, $16, $01
	db $88, $34, $18, $01, $88, $3c, $1a, $01
Data_14_41bc:
	db $70, $6c, $04, $00, $70, $74, $06, $00, $70, $7c, $08, $00, $80, $6c, $0a, $00
	db $80, $74, $0c, $00, $80, $7c, $0e, $00
Jump_14_41d4:
	ldh a, [hJoypadPressed]
	bit 1, a
	jr z, Jump_14_41eb
	ld a, $18
	ldh [hGameState], a
	xor a
	ldh [hFFB6], a
	ld [wC0C1], a
	ld a, $63
	ldh [hFFF2], a
	jp Jump_14_4286
Jump_14_41eb:
	bit 0, a
	jr z, Jump_14_4219
	ld a, [wC41D]
	sla a
	ld c, a
	ld a, [wC41E]
	or c
	ld c, a
	ld b, $00
	ld hl, Data_14_4192
	add hl, bc
	ld a, [hl]
	ld [wC432], a
	ld hl, Data_14_418e
	add hl, bc
	ld a, [hl]
	cp $ff
	jr nz, Jump_14_4212
	ld a, $41
	ldh [hGameState], a
	xor a
Jump_14_4212:
	ldh [hFFB6], a
	call Call_10a9
	jr Jump_14_4286
Jump_14_4219:
	ldh a, [hJoypadPressed]
	and $30
	jr z, Jump_14_424a
	ld a, [wC41E]
	xor $01
	ld [wC41E], a
	ld c, a
	ld b, $00
	ld a, [wC41D]
	and a
	jr z, Jump_14_4244
	ld hl, wC4F9
	add hl, bc
	ld a, [hl]
	and a
	jr nz, Jump_14_4244
	ld a, c
	xor $01
	ld [wC41E], a
	ld a, $30
	ldh [hFFF3], a
	jr Jump_14_4286
Jump_14_4244:
	ld a, $47
	ldh [hFFF2], a
	jr Jump_14_4286
Jump_14_424a:
	ldh a, [hJoypadPressed]
	and $c0
	jr z, Jump_14_4286
	ld a, [wC41D]
	xor $01
	ld [wC41D], a
	jr z, Jump_14_4282
	ld hl, wC4F9
	ld a, [wC41E]
	ld c, a
	ld b, $00
	add hl, bc
	ld a, [hl]
	and a
	jr nz, Jump_14_427e
	ld a, c
	xor $01
	ld c, a
	ld hl, wC4F9
	add hl, bc
	ld a, [hl]
	and a
	jr nz, Jump_14_427e
	xor a
	ld [wC41D], a
	ld a, $30
	ldh [hFFF3], a
	jr Jump_14_4286
Jump_14_427e:
	ld a, c
	ld [wC41E], a
Jump_14_4282:
	ld a, $47
	ldh [hFFF2], a
Jump_14_4286:
	ld hl, wC000
	ld a, [wC41D]
	ld c, a
	sla a
	sla a
	sla a
	add a, c
	sla a
	sla a
	ld c, a
	ld a, [wC41E]
	sla a
	sla a
	swap a
	ld b, a
	ld de, Data_14_419c
	ld a, $02
	ldh [hFF97], a
Jump_14_42aa:
	ld a, [de]
	add a, c
	ld [hli], a
	inc de
	ld a, [de]
	add a, b
	ld [hli], a
	inc de
	ld a, [de]
	ld [hli], a
	inc de
	ld a, [de]
	ld [hli], a
	inc de
	ldh a, [hFF97]
	dec a
	ldh [hFF97], a
	jr nz, Jump_14_42aa
	ld a, [wC4FA]
	and a
	jr z, Jump_14_42d9
	ld b, $06
	ld de, Data_14_41bc
Jump_14_42ca:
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
	dec b
	jr nz, Jump_14_42ca
Jump_14_42d9:
	ld a, [wC4F9]
	and a
	ret z
	ld b, $06
	ld de, Data_14_41a4
Jump_14_42e3:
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
	dec b
	jr nz, Jump_14_42e3
	ret
Data_14_42f3:
	db $9f, $4b, $ff, $1c, $bf, $02, $00, $00, $06, $00, $d3, $04, $ff, $22, $ff, $7f
	db $9f, $4b, $8c, $31, $1d, $2c, $0d, $30, $9f, $4b, $8c, $31, $da, $04, $01, $00
	db $9f, $4b, $c0, $01, $60, $03, $01, $08, $9f, $4b, $da, $04, $93, $1d, $01, $00
	db $9f, $4b, $1f, $30, $1f, $30, $1f, $30, $ff, $7f, $d3, $04, $ff, $22, $00, $00
	db $e0, $7d, $bf, $72, $bf, $3c, $d3, $04, $e0, $7d, $ff, $7f, $2d, $7d, $00, $00
	db $e0, $7d, $5f, $02, $1f, $00, $00, $00, $e0, $7d, $ff, $7f, $a6, $02, $1d, $00
	db $e0, $7d, $ff, $7f, $bc, $02, $19, $00, $e0, $7d, $ff, $7f, $a6, $02, $20, $01
	db $e0, $7d, $ff, $7f, $bc, $02, $19, $00, $ff, $7f, $ff, $22, $d3, $04, $00, $00
Jump_14_4373:
	call DisableLCD
	xor a
	ldh [rIE], a
	ldh [hFF93], a
	ld a, $ff
	ld [wDE68], a
	ld a, $23
	ld [wC415], a
	ld hl, Call_14_4000
	ld de, $8000
	ld bc, $1800
	ld a, $14
	call Call_1432
	ld a, $01
	ldh [rVBK], a
	ld hl, $7400
	ld de, $9800
	ld bc, $0400
	ld a, $14
	call Call_1432
	xor a
	ldh [rVBK], a
	ld hl, Data_14_7000
	ld de, $9800
	ld bc, $0400
	ld a, $14
	call Call_1432
	ld a, $14
	ld b, $14
	ld de, Data_14_42f3
	call Call_0f28
	ld a, $00
	ld [wC4EC], a
	call Call_14_4412
	ld a, $fc
	ldh [hFFB8], a
	xor a
	ldh [hFFB9], a
	ldh [hFFBA], a
	ldh [hFFBB], a
	ld [wD90E], a
	ld [wD90D], a
	ld a, $01
	ldh [rIE], a
	ldh [hFF93], a
	ld a, $e7
	ldh [rLCDC], a
	jp Call_14_4189
Data_14_43e6:
	db $80, $7a, $c0, $79, $c0, $79
Data_14_43ec:
	db $20, $7a, $40, $7b, $a0, $7b, $e0, $7a, $a0, $7b, $a0, $7b, $00, $7c
Data_14_43fa:
	db $60, $7c
Data_14_43fc:
	db $80, $7d, $c0, $7c, $c0, $7c
Data_14_4402:
	db $20, $7d, $40, $7e, $a0, $7e, $e0, $7d, $a0, $7e, $a0, $7e, $00, $7f
Data_14_4410:
	db $60, $7f

Call_14_4412:
	ld a, $01
	ldh [rVBK], a
	ld a, $25
	ld bc, Data_14_5800
	ld de, $8000
	ld h, $14
	ld l, $7f
	call Call_0fa6
	ld a, $25
	ld bc, Data_14_6000
	ld de, $8800
	ld h, $14
	ld l, $7f
	call Call_0fa6
	ld a, $25
	ld bc, $6800
	ld de, $9000
	ld h, $14
	ld l, $7f
	call Call_0fa6
	ld a, $31
	ld [wC415], a
	ld a, $01
	ldh [rVBK], a
	ld a, [wC4EC]
	and a
	jr z, Jump_14_4459
	dec a
	sla a
	add a, $0c
	jr Jump_14_445e
Jump_14_4459:
	ld a, [wC432]
	sla a
Jump_14_445e:
	ld c, a
	ld b, $00
	push bc
	ld hl, Data_14_43fc
	add hl, bc
	ld a, [hli]
	ld h, [hl]
	ld l, a
	ld de, $9c00
	ld bc, $0060
	ld a, $14
	call Call_1432
	xor a
	ldh [rVBK], a
	pop bc
	ld hl, Data_14_43e6
	add hl, bc
	ld a, [hli]
	ld h, [hl]
	ld l, a
	ld de, $9c00
	ld bc, $0060
	ld a, $14
	call Call_1432
	ld a, $90
	ld [wC178], a
	xor a
	ld [wC177], a
	ret
Data_14_4494:
	db $ff, $01
Data_14_4496:
	db $00, $02, $04, $00
Data_14_449a:
	db $08, $3c, $08, $3c, $30, $12, $30, $64, $60, $24, $60, $54, $10, $08, $00, $00
	db $10, $10, $02, $00, $10, $18, $02, $20, $10, $20, $02, $00, $10, $28, $06, $60
	db $20, $08, $04, $00, $20, $28, $04, $60, $30, $08, $06, $00, $30, $10, $02, $60
	db $30, $18, $02, $40, $30, $20, $02, $60, $30, $28, $00, $60, $10, $08, $10, $00
	db $10, $10, $0c, $00, $10, $18, $0a, $00, $10, $20, $0c, $00, $10, $28, $10, $20
	db $20, $08, $12, $00, $20, $28, $12, $20, $30, $08, $10, $40, $30, $10, $0c, $40
	db $30, $18, $0a, $40, $30, $20, $0c, $40, $30, $28, $10, $60, $10, $08, $06, $40
	db $10, $10, $02, $20, $10, $18, $02, $00, $10, $20, $02, $20, $10, $28, $00, $20
	db $20, $08, $04, $40, $20, $28, $04, $20, $30, $08, $00, $40, $30, $10, $02, $40
	db $30, $18, $02, $60, $30, $20, $02, $40, $30, $28, $06, $20, $10, $08, $08, $00
	db $10, $10, $0a, $00, $10, $18, $0c, $00, $10, $20, $0a, $00, $10, $28, $08, $20
	db $20, $08, $0e, $00, $20, $28, $0e, $20, $30, $08, $08, $40, $30, $10, $0a, $40
	db $30, $18, $0c, $40, $30, $20, $0a, $40, $30, $28, $08, $60
Data_14_4566:
	db $a6, $44, $d6, $44, $06, $45, $36, $45, $bf, $3c, $bc, $02, $d3, $04
Data_14_4574:
	db $00, $01, $02, $02, $01
Data_14_4579:
	db $00, $01, $01, $00, $00
Data_14_457e:
	db $00, $00, $04, $01, $03, $02
Jump_14_4584:
	ldh a, [hJoypadPressed]
	bit 1, a
	jr z, Jump_14_4593
	ld a, $63
	ldh [hFFF2], a
	ld a, $01
	ldh [hFFB6], a
	ret
Jump_14_4593:
	bit 0, a
	jr z, Jump_14_45a7
	ld a, $73
	ld [wDE68], a
	ld a, $a0
	ld [wD901], a
	call Call_10ad
	jp Call_14_4189
Jump_14_45a7:
	bit 2, a
	jr z, Jump_14_45d0
	ld a, [wC4FE]
	inc a
	cp $05
	jr nz, Jump_14_45b4
	xor a
Jump_14_45b4:
	ld [wC4FE], a
	ld c, a
	ld b, $00
	ld hl, Data_14_4574
	add hl, bc
	ld a, [hl]
	ld [wD90E], a
	ld hl, Data_14_4579
	add hl, bc
	ld a, [hl]
	ld [wD90D], a
	ld a, $47
	ldh [hFFF2], a
	jr Jump_14_464e
Jump_14_45d0:
	ldh a, [hJoypadPressed]
	and $30
	jr z, Jump_14_4608
	and $10
	swap a
	ld c, a
	ld b, $00
	ld a, [wD90E]
	and a
	jr nz, Jump_14_45ee
	inc a
	ld [wD90E], a
	ld a, c
	ld [wD90D], a
	jp Jump_14_4635
Jump_14_45ee:
	ld a, [wD90D]
	cp c
	jr nz, Jump_14_4601
	ld a, [wD90E]
	cp $02
	jr nz, Jump_14_464e
	dec a
	ld [wD90E], a
	jr Jump_14_4635
Jump_14_4601:
	ld a, c
	ld [wD90D], a
	jp Jump_14_4635
Jump_14_4608:
	ldh a, [hJoypadPressed]
	and $c0
	jr z, Jump_14_464e
	and $80
	rlc a
	ld c, a
	ld b, $00
	ld hl, Data_14_4496
	add hl, bc
	ld a, [wD90E]
	cp [hl]
	jr z, Jump_14_464e
	cp $00
	jr nz, Jump_14_462a
	ld a, $02
	ld [wD90E], a
	jr Jump_14_4635
Jump_14_462a:
	ld hl, Data_14_4494
	add hl, bc
	ld a, [wD90E]
	add a, [hl]
	ld [wD90E], a
Jump_14_4635:
	ld a, [wD90E]
	sla a
	ld c, a
	ld a, [wD90D]
	add a, c
	ld c, a
	ld b, $00
	ld hl, Data_14_457e
	add hl, bc
	ld a, [hl]
	ld [wC4FE], a
	ld a, $47
	ldh [hFFF2], a
Jump_14_464e:
	ld a, [wD90E]
	sla a
	ld c, a
	ld a, [wD90D]
	or c
	sla a
	ld c, a
	ld b, $00
	ld hl, Data_14_449a
	add hl, bc
	ld a, [hli]
	ldh [hFF97], a
	ld a, [hl]
	ldh [hFF98], a
	ld hl, Data_14_4566
	ldh a, [hFrameCounter]
	srl a
	and $06
	ld c, a
	ld b, $00
	add hl, bc
	ld a, [hli]
	ld h, [hl]
	ld l, a
	ld de, wC000
	ld c, $0c
Jump_14_467c:
	ldh a, [hFF97]
	add a, [hl]
	ld [de], a
	inc hl
	inc de
	ldh a, [hFF98]
	add a, [hl]
	ld [de], a
	inc hl
	inc de
	ld a, [hli]
	ld [de], a
	inc de
	ld a, [hli]
	ld [de], a
	inc de
	dec c
	jr nz, Jump_14_467c
	jp Jump_161d
	db $ff, $7f, $ff, $03, $1f, $0b, $00, $00, $ff, $7b, $cc, $7d, $1f, $0b, $00, $00
	db $cc, $7d, $ff, $03, $1f, $0b, $00, $00, $ff, $7f, $13, $00, $bf, $02, $00, $00
	db $ff, $7b, $ff, $1c, $ff, $03, $00, $00, $ff, $7b, $00, $7c, $ff, $03, $00, $00
	db $ff, $7b, $ff, $1c, $1f, $0b, $00, $00, $ff, $7f, $ff, $1c, $bf, $02, $00, $00
	db $ff, $7f, $20, $12, $9f, $01, $00, $00, $20, $12, $ff, $7f, $9f, $01, $00, $00
	db $ff, $7f, $13, $00, $9f, $01, $00, $00, $ff, $7f, $20, $12, $9f, $01, $00, $00
	db $ff, $7f, $ff, $03, $9f, $01, $00, $00, $ff, $7f, $20, $12, $bf, $02, $00, $00
	db $ff, $7f, $ff, $1c, $bf, $02, $00, $00, $ff, $7f, $0e, $00, $bf, $02, $00, $00
	db $ff, $7f, $a1, $7c, $bf, $02, $00, $00, $ff, $7f, $13, $00, $bf, $02, $00, $00
	db $ff, $7f, $20, $12, $bf, $02, $00, $00, $ff, $7f, $0e, $00, $16, $44, $00, $00
	db $ff, $7f, $00, $00, $00, $00, $00, $00
Data_14_473c:
	db $94, $46, $04, $47, $04, $47, $04, $47, $cc, $46
Data_14_4746:
	db $04, $04, $04, $04, $04, $04, $04, $04, $04, $00, $00, $00, $00, $00, $01, $01
	db $00, $00, $05, $04, $04, $05
	ds 21, $00
	db $01, $01, $00, $00, $00, $00, $00, $02, $06, $06, $02, $00, $00, $00, $00, $01
	db $06, $06, $01, $01, $00, $04, $04, $04, $04, $04, $04, $04, $04, $00
	ds 22, $03
	db $01, $02, $01, $01, $02, $02, $01, $01, $02, $01, $01, $01, $01, $01, $01, $01
	db $01, $00, $03, $03, $03, $03, $03, $03, $04
	ds 24, $03
	db $00, $04, $04, $04, $04, $04, $04, $00, $00, $04, $04, $04, $04, $04, $04, $00
	db $00, $04, $04, $02, $02, $04, $04, $00, $00, $04, $01, $02, $02, $01, $04, $00
	db $00, $04, $04, $03, $01, $00, $04, $00, $04, $04
Data_14_4800:
	db $04, $03, $03, $04, $04, $00, $00, $04, $04, $04, $04, $00, $00, $00
	ds 16, $05
	ds 24, $04
	db $00, $04, $04, $04, $04, $04, $04, $00, $04, $04, $04, $04, $04, $04, $04, $00
	db $00, $00, $00, $04, $04, $04, $04, $04, $00, $00, $00, $00, $04, $04, $04, $04
	db $00, $03, $00, $00, $00, $00, $00, $00, $00, $00, $03, $03, $03, $03, $03, $00
	db $04, $04, $04, $04, $04, $04, $04, $04, $05, $05
Data_14_4870:
	db $01, $01, $05, $07, $06, $06, $05, $05, $01, $05, $05, $05, $06, $06, $05, $05
	db $01, $01, $05, $05, $06, $06, $07, $01, $01, $01, $01, $07, $06, $06, $07, $07
	db $07, $07, $07, $07, $06, $06, $07, $07, $07, $07, $07, $07, $06, $06, $00, $07
	db $07, $07, $07, $07, $06, $06, $00, $07, $07, $07, $07, $00, $06, $06
Data_14_48ae:
	db $00, $58, $c0, $5e, $80, $65, $40, $6c, $00, $73
Data_14_48b8:
	db $60, $5b, $20, $62, $e0, $68, $a0, $6f, $60, $76, $00, $20, $60, $a0
Data_14_48c6:
	db $e0
Jump_14_48c7:
	ld a, [wD901]
	and a
	jr z, Jump_14_4905
	dec a
	ld [wD901], a
	and $07
	jp nz, Jump_14_464e
	ld a, [wDF92]
	ld b, a
	ld a, [wDF93]
	ld c, a
	ld a, [wDF96]
	ld [wDF92], a
	ld a, [wDF97]
	ld [wDF93], a
	ld a, [wDF94]
	ld [wDF96], a
	ld a, [wDF95]
	ld [wDF97], a
	ld a, b
	ld [wDF94], a
	ld a, c
	ld [wDF95], a
	ld a, $01
	ldh [hFFC0], a
	jp Jump_14_464e
Jump_14_4905:
	call DisableLCD
	xor a
	ldh [rIE], a
	ldh [hFF93], a
	ld a, $23
	ld [wC415], a
	call Call_10e4
	ld b, $04
	ld hl, Data_14_48c6
Jump_14_491a:
	cp [hl]
	jr nc, Jump_14_4921
	dec hl
	dec b
	jr nz, Jump_14_491a
Jump_14_4921:
	ld a, b
	ldh [hFF97], a
	ld b, a
	ld c, $00
	sla a
	sla a
	sla a
	add a, b
	srl a
	rr c
	ld b, a
	push bc
	ld hl, Data_14_5800
	add hl, bc
	ld de, $9300
	ld bc, $0480
	ld a, $14
	call Call_1432
	ld a, $02
	ldh [rSVBK], a
	ld hl, $8800
	ld de, wD800
	ld bc, $0800
	call Call_1441
	ld de, wD000
	ld bc, $0800
	call Call_1441
	pop bc
	ld a, $28
	ld [wC415], a
	ld hl, Data_14_61c0
	add hl, bc
	ld de, wD300
	ld bc, $0480
	ld a, $14
	call Call_1432
	ld a, $00
	ldh [rSVBK], a
	ld a, $23
	ld [wC415], a
	ld hl, Data_14_7800
	ld de, wD000
	ld bc, $0240
	ld a, $14
	call Call_1432
	ld hl, Data_14_7c00
	ld de, wD240
	ld bc, $0240
	ld a, $14
	call Call_1432
	ldh a, [hFF97]
	sla a
	ld c, a
	ld b, $00
	ld hl, Data_14_473c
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
	ldh a, [hFF97]
	ld c, a
	sla a
	sla a
	sla a
	add a, c
	ld b, $00
	sla a
	rl b
	sla a
	rl b
	sla a
	rl b
	ld c, a
	ld hl, Data_14_4746
	add hl, bc
	ld de, wD286
	call Call_14_4ace
	call Call_10e4
	ld c, a
	ld b, $00
	sla a
	rl b
	add a, c
	ld c, a
	ld a, b
	adc a, $00
	ld b, a
	sla c
	rl b
	sla c
	rl b
	ld a, b
	ld c, a
	ld b, $00
	sla a
	sla a
	sla a
	add a, c
	sla a
	rl b
	sla a
	rl b
	sla a
	rl b
	ld c, a
	ld a, $31
	ld [wC415], a
	ldh a, [hFF97]
	sla a
	ld e, a
	ld d, $00
	push bc
	push de
	ld hl, Data_14_48ae
	add hl, de
	ld a, [hli]
	add a, c
	ld e, a
	ld a, [hl]
	adc a, b
	ld d, a
	ld hl, wD1A1
	ld a, $14
	call Call_1596
	pop de
	pop bc
	ld hl, Data_14_48b8
	add hl, de
	ld a, [hli]
	add a, c
	ld e, a
	ld a, [hl]
	adc a, b
	ld d, a
	ld hl, wD3E1
	ld a, $14
	call Call_1596
	ld a, $01
	ldh [rVBK], a
	ld hl, wD240
	ld de, $9800
	ld bc, $0240
	call Call_1441
	xor a
	ldh [rVBK], a
	ld hl, wD000
	ld de, $9800
	ld bc, $0240
	call Call_1441
	call Call_14_4a8e
	ld a, $01
	ld [wCDF3], a
	ld a, $00
	ld [wD913], a
	ld a, $d0
	ld [wD914], a
	ld a, $02
	ld [wD915], a
	ld a, $09
	ld [wCDF4], a
	xor a
	ldh [hFFB8], a
	ldh [hFFB9], a
	ldh [hFFBA], a
	ldh [hFFBB], a
	ld a, $09
	ldh [rIE], a
	ldh [hFF93], a
	ldh a, [rLCDC]
	set 7, a
	ldh [rLCDC], a
	jp Call_14_4189

Call_14_4a8e:
	ldh a, [hFF97]
	rst $00
JumpTable_14_4a91:
	dw Jump_14_4a9b
	dw Jump_14_4ab6
	dw Jump_14_4abb
	dw Jump_14_4ac0
	dw Jump_14_4ac8
Jump_14_4a9b:
	ld a, $7b
	ld [wDE68], a
	ld a, [wC1B2]
	and a
	ret nz
	ld a, $01
	ld [wC1B2], a
	ld a, $90
	ld [wC4E6], a
	xor a
	ld [wC4E7], a
	jp Call_14_4189
Jump_14_4ab6:
	ld a, $24
	ldh [hFFF3], a
	ret
Jump_14_4abb:
	ld a, $24
	ldh [hFFF3], a
	ret
Jump_14_4ac0:
	xor a
	ldh [hFFF2], a
	ld a, $30
	ldh [hFFF3], a
	ret
Jump_14_4ac8:
	ld a, $79
	ld [wDE68], a
	ret

Call_14_4ace:
	ld b, $09
Jump_14_4ad0:
	ld c, $08
Jump_14_4ad2:
	ld a, [hli]
	ld [de], a
	inc de
	dec c
	jr nz, Jump_14_4ad2
	ld a, e
	add a, $18
	ld e, a
	ld a, d
	adc a, $00
	ld d, a
	dec b
	jr nz, Jump_14_4ad0
	ret
Jump_14_4ae4:
	ldh a, [hJoypadPressed]
	bit 1, a
	jr z, Jump_14_4af3
	ld a, $63
	ldh [hFFF2], a
	ld a, $01
	ldh [hFFB6], a
	ret
Jump_14_4af3:
	bit 0, a
	jr z, Jump_14_4b12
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
	ld [wC418], a
	jp Call_10ad
Jump_14_4b12:
	ret
Data_14_4b13:
	db $18, $68, $20, $02, $10, $70, $22, $02, $20, $70, $24, $02, $18, $78, $26, $02
	db $28, $78, $28, $02, $18, $80, $2a, $02, $28, $80, $2c, $02, $18, $88, $2e, $02
	db $28, $88, $30, $02
Jump_14_4b37:
	ld a, [wC4E6]
	sub $02
	ld [wC4E6], a
	cp $3c
	jr nz, Jump_14_4b4f
	ld a, $29
	ldh [hFFF3], a
	ld a, $f0
	ld [wC4E8], a
	call Call_14_4189
Jump_14_4b4f:
	ld hl, wC000
	ld de, Data_14_4b13
	ld c, $09
	ld a, [wC4E6]
	ld b, a
Jump_14_4b5b:
	ld a, [de]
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
	dec c
	jr nz, Jump_14_4b5b
	ret
Jump_14_4b6c:
	ld a, [wC4E8]
	dec a
	ld [wC4E8], a
	jr nz, Jump_14_4b7a
	ld a, $06
	ldh [hFFB6], a
	ret
Jump_14_4b7a:
	jp Jump_14_4b4f
Data_14_4b7d:
	ds 66, $00
	db $4a, $29, $b5, $56, $ff, $7f, $00, $00, $e7, $02, $00, $00, $ff, $7f, $00, $00
	db $4a, $29, $b5, $56, $ff, $7f, $00, $00, $4a, $29, $b5, $56, $ff, $7f, $00, $00
	db $4a, $29, $b5, $56, $ff, $7f, $00, $00, $4a, $29, $b5, $56, $ff, $7f, $00, $00
	db $4a, $29, $b5, $56, $ff, $7f, $a6, $50, $9f, $3f, $da, $25, $00, $00, $ff, $7f
	db $f0, $00, $ff, $7f, $ff, $7f, $ff, $7f, $f0, $00, $ff, $7f, $ff, $7f, $ff, $7f
	db $f0, $00, $ff, $7f, $ff, $7f, $ff, $7f, $f0, $00, $ff, $7f, $ff, $7f, $ff, $7f
	db $f0, $00, $ff, $7f, $ff, $7f, $ff, $7f, $f0, $00, $ff, $7f, $ff, $7f, $ff, $7f
	db $f0, $00, $ff, $7f, $ff, $7f, $ff, $7f, $f0, $00, $ff, $7f, $ff, $7f, $ff, $7f
	db $f0, $00, $ff, $7f, $ff, $7f, $ff, $7f, $f0, $00, $ff, $7f, $ff, $7f, $00, $00
	db $00, $00, $ff, $7f, $ff, $7f, $00, $00, $00, $00, $ff, $7f, $ff, $7f, $00, $00
	db $00, $00, $ff, $7f, $ff, $7f, $00, $00, $00, $00, $ff, $7f, $ff, $7f, $00, $00
	db $00, $00, $ff, $7f, $ff, $7f, $00, $00, $00, $00, $ff, $7f, $ff, $7f, $00, $00
	db $00, $00, $ff, $7f, $ff, $7f, $00, $00, $00, $00, $ff, $7f, $ff, $7f, $00, $00
	db $00, $00, $ff, $7f, $ff, $7f, $00, $00, $00, $00, $ff, $7f, $ff, $7f, $00, $00
	db $00, $00, $ff, $7f, $ff, $7f, $00, $00, $00, $00, $ff, $7f, $ff, $7f, $00, $00
	db $00, $00, $ff, $7f, $ff, $7f, $00, $00, $00, $00, $ff, $7f, $ff, $7f, $ff, $7f
	db $ff, $7f, $ff, $7f, $ff, $7f, $ff, $7f, $ff, $7f, $ff, $7f, $ff, $7f, $ff, $7f
	db $ff, $7f, $ff, $7f, $ff, $7f, $ff, $7f, $ff, $7f, $ff, $7f, $ff, $7f, $ff, $7f
	db $ff, $7f, $ff, $7f, $ff, $7f, $ff, $7f, $ff, $7f, $ff, $7f, $ff, $7f, $ff, $7f
	db $ff, $7f, $ff, $7f, $ff, $7f, $ff, $7f, $ff, $7f, $ff, $7f, $ff, $7f, $ff, $7f
	db $ff, $7f, $ff, $7f, $ff, $7f, $ff, $7f, $ff, $7f, $ff, $7f, $ff, $7f, $ff, $7f
	db $ff, $7f, $ff, $7f, $ff, $7f, $ff, $7f, $ff, $7f, $ff, $7f, $ff, $7f, $ff, $7f
	db $ff, $7f, $ff, $7f, $ff, $7f, $ff, $7f, $ff, $7f, $ff, $7f, $ff, $7f, $ff, $7f
	db $ff, $7f, $ff, $7f, $ff, $7f, $ff, $7f, $ff, $7f, $ff, $7f, $ff, $7f, $ff, $7f
	db $ff, $7f, $ff, $7f, $ff, $7f, $ff, $7f, $ff, $7f, $ff, $7f, $ff, $7f, $ff, $7f
	db $ff, $7f, $ff, $7f, $ff, $7f, $ff, $7f, $ff, $7f, $ff, $7f, $ff, $7f, $ff, $7f
	db $ff, $7f, $ff, $7f, $ff, $7f, $ff, $7f, $ff, $7f, $ff, $7f, $ff, $7f, $ff, $7f
	db $ff, $7f, $ff, $7f, $ff, $7f, $ff, $7f, $ff, $7f, $ff, $7f, $ff, $7f, $ff, $7f
	db $ff, $7f, $ff, $7f, $ff, $7f, $ff, $7f, $ff, $7f, $ff, $7f, $ff, $7f, $ff, $7f
	db $ff, $7f, $ff, $7f, $ff, $7f, $ff, $7f, $ff, $7f, $ff, $7f, $ff, $7f, $ff, $7f
	db $ff, $7f, $ff, $7f, $ff, $7f, $ff, $7f, $ff, $7f, $ff, $7f, $ff, $7f, $ff, $7f
	db $ff, $7f, $ff, $7f, $ff, $7f, $ff, $7f, $ff, $7f, $ff, $7f, $ff, $7f, $4e, $41
	db $4b, $31, $39, $38, $39, $20, $53, $2d, $43, $47, $2d, $43, $41, $44, $56, $65
	db $72, $31, $2e, $32, $33, $20, $39, $30, $31, $32, $32, $36, $20, $20
	ds 480, $00
Jump_14_4fbd:
	call Call_1258
	xor a
	ldh [rIE], a
	ldh [hFF93], a
	xor a
	ldh [rVBK], a
	ld a, $25
	ld [wC415], a
	ld hl, Data_14_7000
	ld de, $8000
	ld bc, $0800
	ld a, $14
	call Call_1432
	ld a, $17
	ld [wC415], a
	ld hl, Data_14_6000
	ld de, $8800
	ld bc, $1000
	ld a, $14
	call Call_1432
	ld a, $14
	ld b, $14
	ld de, Data_14_4b7d
	call Call_0f28
	xor a
	ld [wD912], a
	ld a, [$5014]
	ld [wD90C], a
	ld a, $7f
	ld [wDE68], a
	ld a, $01
	ldh [rIE], a
	ldh [hFF93], a
	ld a, $e3
	ldh [rLCDC], a
	jp Call_14_4189
Data_14_5014:
	db $01, $02, $04, $08, $10, $20, $40, $80, $3c
Data_14_501d:
	db $18, $28, $10, $00, $18, $30, $11, $00, $18, $38, $12, $00, $18, $40, $13, $00
	db $18, $50, $15, $00, $18, $58, $16, $00, $18, $68, $19, $00, $18, $70, $1a, $00
	db $18, $78, $1b, $00, $18, $80, $1c, $00, $28, $48, $34, $00, $28, $58, $36, $00
Data_14_504d:
	db $80, $08, $20, $01, $80, $10, $21, $01, $88, $08, $30, $01, $88, $10, $31, $01
	db $88, $18, $32, $01, $90, $08, $40, $01, $90, $10, $41, $01, $90, $18, $42, $01
	db $90, $20, $43, $01, $98, $08, $50, $01, $98, $10, $51, $01, $98, $18, $52, $01
	db $98, $20, $53, $01, $80, $98, $2e, $01, $80, $a0, $2f, $01, $88, $90, $3d, $01
	db $88, $98, $3e, $01, $88, $a0, $3f, $01, $90, $88, $4c, $01, $90, $90, $4d, $01
	db $90, $98, $4e, $01, $90, $a0, $4f, $01, $98, $88, $5c, $01, $98, $90, $5d, $01
	db $98, $98, $5e, $01, $98, $a0, $5f, $01
Jump_14_50b5:
	call Call_14_5110
	ldh a, [hJoypadPressed]
	bit 1, a
	jr z, Jump_14_50c7
	ld a, $01
	ldh [hFFB6], a
	ld a, $63
	ldh [hFFF2], a
	ret
Jump_14_50c7:
	bit 0, a
	jr z, Jump_14_50d8
	ld a, [wD912]
	inc a
	ld [wD912], a
	call Call_10a9
	call Call_14_4189
Jump_14_50d8:
	ld de, wC000
	ld a, $28
	ld [de], a
	inc de
	ld a, $50
	ld [de], a
	inc de
	ld a, [wD910]
	ld [de], a
	inc de
	xor a
	ld [de], a
	inc de
	ld a, $28
	ld [de], a
	inc de
	ld a, $60
	ld [de], a
	inc de
	ld a, [wD911]
	ld [de], a
	inc de
	xor a
	ld [de], a
Jump_14_50fa:
	inc de
	ld hl, Data_14_501d
	ld b, $26
Jump_14_5100:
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
	dec b
	jr nz, Jump_14_5100
	ret

Call_14_5110:
	ld a, [wD90C]
	dec a
	ld [wD90C], a
	jp nz, Jump_14_519f
	ld a, $47
	ldh [hFFF2], a
Jump_14_511e:
	call Call_10e4
	and $07
	ld c, a
	call Call_10e4
	and $03
	ld b, a
	ld a, [wD911]
	cp b
	jr nz, Jump_14_5136
	ld a, [wD910]
	cp c
	jr z, Jump_14_511e
Jump_14_5136:
	ld a, c
	ld [wD910], a
	ld a, b
	ld [wD911], a
	ldh a, [hFFB6]
	cp $16
	jr z, Jump_14_5191
	ld a, [wD912]
	inc a
	ld [wD912], a
	cp $08
	jp nz, Jump_14_5191
	ld a, [wD910]
	sla a
	sla a
	ld c, a
	ld a, [wD911]
	add a, c
	ld [wC163], a
Jump_14_515f:
	ld a, $14
	rst $10
	dwb Call_07_5b10
	ld a, [wC194]
	and a
	jr z, Jump_14_517d
	call Call_10e4
	and $03
	jr z, Jump_14_517d
	ld a, [wC163]
	inc a
	and $1f
	ld [wC163], a
	jr Jump_14_515f
Jump_14_517d:
	ld a, [wC163]
	ld c, a
	and $03
	ld [wD911], a
	ld a, c
	srl a
	srl a
	ld [wD910], a
	call Call_14_4189
Jump_14_5191:
	ld a, [wD912]
	ld c, a
	ld b, $00
	ld hl, Data_14_5014
	add hl, bc
	ld a, [hl]
	ld [wD90C], a
Jump_14_519f:
	jp Jump_14_50d8
Data_14_51a2:
	db $00, $40, $26, $d0, $42, $26, $a0, $45, $26, $70, $48, $26, $40, $4b, $26, $10
	db $4e, $26, $e0, $50, $26, $b0, $53, $26, $80, $56, $26, $50, $59, $26, $20, $5c
	db $26, $f0, $5e, $26, $c0, $61, $26, $90, $64, $26, $60, $67, $26, $30, $6a, $26
	db $00, $6d, $26, $d0, $6f, $26, $a0, $72, $26, $70, $75, $26, $40, $78, $26, $10
	db $7b, $26, $00, $40, $27, $d0, $42, $27, $a0, $45, $27, $70, $48, $27, $40, $4b
	db $27, $10, $4e, $27, $e0, $50, $27, $b0, $53, $27, $80, $56, $27, $50, $59, $27
Data_14_5202:
	db $00, $40, $04, $40, $40, $04, $00, $40, $04, $c0, $40, $04, $00, $40, $04, $80
	db $40, $04, $00, $40, $04, $c0, $40, $04, $00, $41, $04, $00, $41, $04, $80, $41
	db $04, $c0, $40, $04, $00, $40, $04, $40, $40, $04, $40, $43, $04, $c0, $40, $04
	db $40, $41, $04, $40, $41, $04, $00, $40, $04, $c0, $40, $04, $80, $41, $04, $80
	db $41, $04, $c0, $41, $04, $c0, $40, $04, $40, $41, $04, $80, $40, $04, $00, $40
	db $04, $c0, $40, $04, $00, $40, $04, $00, $40, $04, $00, $40, $04, $80, $43, $04
Jump_14_5262:
	ld a, [wD90C]
	dec a
	ld [wD90C], a
	jp nz, Jump_14_50d8
	ld a, [wD911]
	ld c, a
	ld a, [wD910]
	sla a
	sla a
	add a, c
	ld c, a
	sla a
	add a, c
	ld c, a
	ld b, $00
	push bc
	ld hl, Data_14_51a2
	add hl, bc
	ld c, [hl]
	inc hl
	ld b, [hl]
	inc hl
	ld a, [hl]
	ld [wC415], a
	ld l, c
	ld h, b
	ld a, $14
	call Call_1570
	ld a, $01
	ld [wC423], a
	ld a, $00
	ld [wC425], a
	ld a, $d0
	ld [wC426], a
	ld a, $40
	ld [wC427], a
	ld a, $d2
	ld [wC428], a
	pop bc
	ld hl, Data_14_5202
	add hl, bc
	ld c, [hl]
	inc hl
	ld b, [hl]
	inc hl
	ld a, [hl]
	ld [wC415], a
	ld l, c
	ld h, b
	ld de, wDF80
	ld bc, $0040
	ld a, $14
	call Call_1432
	ld a, $01
	ldh [hFFC0], a
	ld a, $70
	ldh [hFFF2], a
	call Call_14_5306
	jp Call_14_4189
Jump_14_52d4:
	ldh a, [hJoypadPressed]
	bit 1, a
	jr z, Jump_14_52e3
	ld a, $01
	ldh [hFFB6], a
	ld a, $63
	ldh [hFFF2], a
	ret
Jump_14_52e3:
	bit 0, a
	jr z, Call_14_5306
	ld b, $40
	ld hl, wDF80
	xor a
Jump_14_52ed:
	ld [hli], a
	dec b
	jr nz, Jump_14_52ed
	ld a, $01
	ldh [hFFC0], a
	xor a
	ld [wD912], a
	ld a, [$5014]
	ld [wD90C], a
	call Call_10a9
	ld a, $16
	ldh [hFFB6], a

Call_14_5306:
	ld hl, Data_14_504d
	ld de, wC000
	ld b, $1a
	jp Jump_14_5100

Func_14_5311:
	ld a, $14
	call Call_0f0a
	ret
Data_14_5317:
	db $ff, $7f, $ff, $03, $1f, $00, $00, $00, $ff, $7f, $7f, $4e, $ad, $00, $17, $00
	db $ff, $7f, $ff, $03, $c6, $7c, $00, $00, $bf, $36, $c0, $02, $ad, $00, $00, $00
	db $bf, $36, $15, $00, $ad, $00, $00, $00, $ff, $7f, $d4, $7e, $40, $03, $00, $74
	db $ff, $7f, $b3, $4e, $ad, $00, $00, $00, $ff, $7f, $d3, $04, $ff, $22, $00, $00
	db $ff, $7f, $01, $68, $4a, $6b, $00, $00, $ff, $7f, $10, $42, $4a, $29, $00, $00
	db $ff, $7f, $10, $42, $4a, $29, $00, $00, $ff, $7f, $10, $42, $4a, $29, $00, $00
	db $ff, $7f, $10, $42, $4a, $29, $00, $00, $ff, $7f, $10, $42, $4a, $29, $00, $00
	db $e0, $7d, $ff, $7f, $bc, $02, $19, $00, $ff, $7f, $ff, $22, $d3, $04, $00, $00
Data_14_5397:
	db $e0, $e1, $e2, $92, $93, $93, $93, $93, $93, $93, $93, $93, $95, $93, $93, $93
	db $94, $ec, $ed, $ee, $e3, $e4, $e5, $a7, $04, $05, $24, $25, $24, $25, $24, $25
	db $96, $40, $41, $42, $97, $ef, $f0, $f1, $e6, $e7, $e8, $a7, $06, $07, $26, $27
	db $26, $27, $26, $27, $a6, $43, $44, $45, $97, $f2, $f3, $f4, $e9, $ea, $eb, $a2
	db $a3, $a3, $a3, $a3, $a3, $a3, $a3, $a3, $a5, $a3, $a3, $a3, $a4, $f5, $f6, $f7
	db $dd, $dd, $91, $dc, $dc, $91, $dc, $dc, $91, $dc, $dc, $91, $dc, $dc, $91, $dc
	db $dc, $91, $dd, $dd, $ce, $cf, $a0, $d0, $d1, $a0, $d2, $d3, $a0, $d4, $d5, $a0
	db $d6, $d7, $a0, $d8, $d9, $a0, $da, $db, $a1, $a1, $90, $a1, $a1, $90, $a1, $a1
	db $90, $a1, $a1, $90, $a1, $a1, $90, $a1, $2e, $90, $a1, $30, $de, $de, $a0, $de
	db $de, $a0, $de, $de, $a0, $de, $de, $a0, $de, $de, $a0, $de, $2f, $a0, $de, $31
	db $a1, $32, $90, $a1, $34, $90, $a1, $36, $90, $a1, $38, $90, $a1, $3a, $90, $a1
	db $3c, $90, $a1, $3e, $de, $33, $a0, $de, $35, $a0, $de, $37, $a0, $de, $39, $a0
	db $de, $3b, $a0, $de, $3d, $a0, $de, $3f, $2e, $2c, $90, $2e, $2e, $90, $2e, $30
	db $90, $2e, $32, $90, $2e, $34, $90, $2e, $36, $90, $2e, $38, $2f, $2d, $a0, $2f
	db $2f, $a0, $2f, $31, $a0, $2f, $33, $a0, $2f, $35, $a0, $2f, $37, $a0, $2f, $39
	db $2e, $3a, $90, $2e, $3c, $90, $2e, $3e, $90, $30, $2c, $90, $30, $2e, $90, $30
	db $30, $90, $30, $32, $2f, $3b, $a0, $2f, $3d, $a0, $2f, $3f, $a0, $31, $2d, $a0
	db $31, $2f, $a0, $31, $31, $a0, $31, $33, $30, $34, $90, $30, $36, $90, $30, $38
	db $90, $30, $3a, $90, $30, $3c, $90, $30, $3e, $90, $32, $2c, $31, $35, $a0, $31
	db $37, $a0, $31, $39, $a0, $31, $3b, $a0, $31, $3d, $a0, $31, $3f, $a0, $33, $2d
	db $32, $2e, $90, $a1, $a1, $90, $a1, $a1, $90, $a1, $a1, $90, $a1, $a1, $90, $a1
	db $a1, $90, $a1, $a1, $33, $2f, $a0, $de, $de, $a0, $de, $de, $a0, $de, $de, $a0
	db $de, $de, $a0, $de, $de, $a0, $de, $de, $06, $04, $04
	ds 16, $03
	db $06, $04, $04, $04, $03, $06, $06, $06, $06, $06, $06, $06, $06, $03, $06, $06
	db $06, $03, $03, $03, $03, $04, $04, $04, $03, $06, $06, $06, $06, $06, $06, $06
	db $06, $03, $06, $06, $06, $03, $03, $03, $03, $06, $04, $04
	ds 16, $03
	db $06, $01, $01, $01, $06, $06, $06, $06, $06, $06, $06, $06, $06, $06, $06, $06
	db $06, $06, $05, $05, $05, $01, $01, $41, $06, $06, $46, $06, $06, $46, $06, $06
	db $46, $06, $06, $46, $06, $06, $45, $05, $05, $01, $01, $01, $06, $06, $06, $06
	db $06, $06, $06, $06, $06, $06, $06, $06, $06, $06, $05, $05, $05, $01, $01, $01
	db $06, $06, $06, $06, $06, $06, $06, $06, $06, $06, $06, $06, $06, $06, $05, $02
	db $05, $01, $01, $01, $06, $06, $06, $06, $06, $06, $06, $06, $06, $06, $06, $06
	db $06, $06, $05, $05, $05, $01, $01, $01, $06, $02, $06, $06, $06, $06, $06, $06
	db $06, $06, $06, $06, $06, $06, $05, $05, $05, $01, $01, $01, $06, $06, $06, $06
	db $06, $06, $06, $06, $06, $06, $06, $06, $06, $06, $05, $05, $05, $01, $01, $01
	db $06, $06, $06, $06, $06, $06, $06, $06, $06, $06, $02, $06, $06, $06, $05, $05
	db $05, $01, $01, $01, $06, $06, $06, $06, $06, $06, $06, $06, $06, $06, $06, $06
	db $06, $06, $05, $05, $05, $01, $01, $01, $06, $06, $06, $06, $06, $06, $06, $06
	db $06, $06, $06, $06, $06, $06, $05, $05, $05, $01, $01, $01, $06, $06, $06, $06
	db $06, $06, $06, $06, $06, $06, $06, $06, $06, $06, $05, $05, $05, $01, $01, $01
	db $06, $06, $06, $06, $06, $06, $06, $06, $06, $06, $06, $06, $06, $06, $05, $05
	db $05, $01, $01, $01, $06, $06, $06, $06, $06, $06, $06, $06, $06, $06, $06, $06
	db $06, $06, $05, $05, $05, $01, $01, $01, $06, $06, $06, $06, $06, $06, $06, $06
	db $06, $06, $06, $06, $06, $06, $05, $05, $05
Jump_14_5667:
	call DisableLCD
	xor a
	ldh [rIE], a
	ldh [hFF93], a
	xor a
	ldh [rVBK], a
	ld a, $24
	ld bc, Call_14_4000
	ld de, $8000
	ld h, $14
	ld l, $7f
	call Call_0fa6
	ld a, $24
	ld bc, Data_14_4800
	ld de, $8800
	ld h, $14
	ld l, $7f
	call Call_0fa6
	ld a, $24
	ld bc, $5000
	ld de, $9000
	ld h, $14
	ld l, $7f
	call Call_0fa6
	ld a, $24
	ld [wC415], a
	ld a, $02
	ldh [rSVBK], a
	ld hl, $5000
	ld de, wD000
	ld bc, $0800
	ld a, $14
	call Call_1432
	ld hl, Data_14_4800
	ld bc, $0800
	ld a, $14
	call Call_1432
	xor a
	ldh [rSVBK], a
	ld a, $14
	ld b, $14
	ld de, Data_14_5317
	call Call_0f28
	call Call_0e29
	ld hl, Data_14_5397
	ld a, $14
	ld [wC415], a
	ld a, $14
	call Call_1570
	ld a, $01
	ldh [rVBK], a
	ld de, $9800
	ld hl, wD240
	ld bc, $0240
	call Call_1441
	xor a
	ldh [rVBK], a
	ld de, $9800
	ld hl, wD000
	ld bc, $0240
	call Call_1441
	ld a, $14
	rst $10
	dwb Call_07_56d9
	xor a
	ld [wC4EC], a
	ld a, $03
	ld [wC432], a
	call Call_14_4412
	xor a
	ldh [hFFB8], a
	ldh [hFFB9], a
	ldh [hFFBA], a
	ldh [hFFBB], a
	ld [wD929], a
	ld [wD975], a
	ld [wD976], a
	dec a
	ld [wD928], a
	call Call_14_57d3
	call Call_14_5d0c
	call Call_14_5f36
	call Call_14_5ef1
	ldh a, [hFFB6]
	cp $0c
	jr z, Jump_14_573c
	ld a, $01
	ld [wD908], a
Jump_14_573c:
	ld a, $14
	ld [wD92B], a
	ld a, $01
	ld [wCDF3], a
	ld a, $00
	ld [wD913], a
	ld a, $d0
	ld [wD914], a
	ld a, $02
	ld [wD915], a
	ld a, $09
	ld [wCDF4], a
	ld a, $04
	ld [wD90D], a
	ld a, $7d
	ld [wDE68], a
	ld a, $09
	ldh [rIE], a
	ldh [hFF93], a
	ld a, $e7
	ldh [rLCDC], a

Call_14_576e:
	ld hl, hFFB6
	inc [hl]
	ret
Jump_14_5773:
	ld a, $47
	ldh [hFFF2], a
	ld a, [wD928]
	ldh [hFF97], a
	xor a
	ld b, a
	ld e, a
Jump_14_577f:
	inc e
	ldh a, [hFF97]
	inc a
	cp $0e
	jr nz, Jump_14_57a5
	ld [wD928], a
	ld a, e
	cp $0f
	jp nz, Jump_14_5797
	xor a
	ldh [hFFF2], a
	ld a, $30
	ldh [hFFF3], a
Jump_14_5797:
	ld hl, wD92D
	ld a, [hli]
	ld [wD906], a
	ld a, [hli]
	ld [wD905], a
	ld a, [hl]
	jr Jump_14_57ca
Jump_14_57a5:
	cp $0f
	jr nz, Jump_14_57aa
	xor a
Jump_14_57aa:
	ldh [hFF97], a
	sla a
	sla a
	ld c, a
	ld hl, wC43B
	add hl, bc
	ld a, [hl]
	and a
	jr z, Jump_14_577f
	dec hl
	dec hl
	ldh a, [hFF97]
	ld [wD928], a
	ld a, [hli]
	ld [wD906], a
	ld a, [hli]
	ld [wD905], a
	ld a, [hl]
	dec a
Jump_14_57ca:
	ld [wD907], a
	call Call_14_576e
	jp Jump_14_5842

Call_14_57d3:
	ld a, [wD906]
	ld [wD92D], a
	ld a, [wD905]
	ld [wD92E], a
	ld a, [wD907]
	ld [wD92F], a
	ld a, [wD908]
	ld [wD930], a
	ret
	db $10, $28, $00, $10, $30, $02, $20, $28, $04, $20, $30, $06, $ff, $10, $38, $00
	db $10, $40, $02, $20
Data_14_5800:
	db $38, $04, $20, $40, $06, $ff, $10, $48, $00, $10, $50, $02, $20, $48, $04, $20
	db $50, $06, $ff, $10, $58, $00, $10, $60, $02, $20, $58, $04, $20, $60, $06, $ff
	db $10, $70, $08, $10, $78, $0a, $10, $80, $0c, $20, $70, $0e, $20, $78, $10, $20
	db $80, $12, $ff
Data_14_5833:
	db $ec, $57, $f9, $57, $06, $58, $13, $58, $20, $58
Data_14_583d:
	db $2c, $3c, $4c, $5c, $78
Jump_14_5842:
	ld hl, wD975
	inc [hl]
	ld a, [hl]
	cp $0a
	jr c, Jump_14_5855
	xor a
	ld [hl], a
	ld a, [wD976]
	xor $01
	ld [wD976], a
Jump_14_5855:
	ld a, [wD976]
	and a
	jr nz, Jump_14_587e
	ld a, [wD90D]
	sla a
	ld c, a
	ld b, $00
	ld hl, Data_14_5833
	add hl, bc
	ld a, [hli]
	ld h, [hl]
	ld l, a
	ld de, wC010
Jump_14_586d:
	ld a, [hli]
	bit 7, a
Data_14_5870:
	ret nz
	ld [de], a
	inc de
	ld a, [hli]
	ld [de], a
	inc de
	ld a, [hli]
	ld [de], a
	inc de
	xor a
	ld [de], a
	inc de
	jr Jump_14_586d
Jump_14_587e:
	ld a, [wD90D]
	ld c, a
	ld b, $00
	ld hl, Data_14_583d
	add hl, bc
	ld a, $10
	ld [wC010], a
	ld a, $20
	ld [wC014], a
	ld a, [hl]
	ld [wC011], a
	ld [wC015], a
	ld a, $18
	ld [wC012], a
	ld a, $1a
	ld [wC016], a
	xor a
	ld [wC013], a
	ld [wC017], a
	ret

Call_14_58ab:
	ld hl, wD907
	inc [hl]
	ld a, c
	and a
	jr z, Jump_14_58b5
	dec [hl]
	dec [hl]
Jump_14_58b5:
	ld a, [hl]
	bit 7, a
	jr z, Jump_14_58c7
	ld [hl], $00
	ld a, [wD905]
	cp $01
	ret z
	ld a, $0b
	ld [hl], a
	jr Jump_14_58dd
Jump_14_58c7:
	cp $0c
	ret nz
	xor a
	ld [hl], a
	ld a, [wD906]
	cp $0b
	jr c, Jump_14_58dd
	ld a, [wD905]
	cp $b8
	jr c, Jump_14_58dd
	ld [hl], $0b
	ret
Jump_14_58dd:
	ld de, $0001
	ld a, c
	and a
	jr z, Jump_14_590b
	ld de, rIE
	jr Jump_14_590b
Jump_14_58e9:
	ld de, $000a
	ld a, c
	and a
	jr z, Jump_14_590b
	ld de, hFFF6
	jr Jump_14_590b
Jump_14_58f5:
	ld de, $0064
	ld a, c
	and a
	jr z, Jump_14_590b
	ld de, hFF9C
	jr Jump_14_590b
Jump_14_5901:
	ld de, $03e8
	ld a, c
	and a
	jr z, Jump_14_590b
	ld de, $fc18
Jump_14_590b:
	ld a, [wD905]
	ld l, a
	ld a, [wD906]
	ld h, a
	add hl, de
	ld a, h
	or l
	ret z
	ld de, $0bb8
	ld a, d
	cp h
	ret c
	jr nz, Jump_14_5922
	ld a, e
	cp l
	ret c
Jump_14_5922:
	ld a, l
	ld [wD905], a
	ld a, h
	ld [wD906], a
	ret

Call_14_592b:
	ld a, [wD90D]
	rst $00
JumpTable_14_592f:
	dw Jump_14_5901
	dw Jump_14_58f5
	dw Jump_14_58e9
	dw Jump_14_58dd
	dw Call_14_58ab
Data_14_5939:
	dw Jump_01ff
Data_14_593b:
	db $ff, $05
Data_14_593d:
	db $04, $00
Jump_14_593f:
	ld a, [wD92A]
	ld c, a
	ld hl, wD92B
	dec [hl]
	ld a, [hl]
	and a
	jr nz, Jump_14_5972
	xor a
	ld [wD95F], a
	ld a, [wD928]
	bit 7, a
	jr nz, Jump_14_595f
	cp $0e
	jr nc, Jump_14_595f
	ld a, $01
	ld [wD95F], a
Jump_14_595f:
	ld a, $1e
	ld [hl], a
	ld a, [wD92A]
	xor $01
	ld [wD92A], a
	call Call_14_5ebd
	ld a, $01
	ld [wC423], a
Jump_14_5972:
	ldh a, [hJoypadPressed]
	bit 2, a
	jp nz, Jump_14_5773
	ldh a, [hJoypadPressed]
	bit 1, a
	jr z, Jump_14_598a
	ld a, $63
	ldh [hFFF2], a
	ld a, $01
	ldh [hFFB6], a
	jp Jump_14_5842
Jump_14_598a:
	bit 0, a
	jr z, Jump_14_59d0
	xor a
	ld [wD92A], a
	call Call_14_5ebd
	ld a, $01
	ld [wC423], a
	xor a
	ld [wD95E], a
	ld a, [wD92C]
	ld [wD95D], a
	ld a, $01
	ld [wD908], a
	ld a, $31
	ldh [hFFF3], a
	ldh a, [hGameState]
	ld [wC416], a
	ldh a, [hFFB6]
	ld [wC417], a
	ld hl, wC43B
	ld c, $00
	ld a, c
	ld [wD928], a
	ld a, $2e
	ldh [hGameState], a
	xor a
	ldh [hFFB6], a
	ld [wC418], a
	call Call_10ad
	jp Jump_14_5842
Jump_14_59d0:
	ldh a, [hJoypadPressed]
	ld c, a
	and $c0
	jr nz, Jump_14_59ec
	ldh a, [hJoypadHeld]
	ld c, a
	and $c0
	jp z, Jump_14_5a01
	ld a, [wD90C]
	and a
	jr z, Jump_14_59ec
	dec a
	ld [wD90C], a
	jp Jump_14_5842
Jump_14_59ec:
	ld a, c
	and $80
	rlca
	ld c, a
	call Call_14_592b
	ld a, $47
	ldh [hFFF2], a
	call Call_14_57d3
	call Call_14_576e
	jp Jump_14_5842
Jump_14_5a01:
	ldh a, [hJoypadPressed]
	and $30
	jr z, Jump_14_5a29
	and $10
	swap a
	ld c, a
	ld b, $00
	ld hl, Data_14_5939
	add hl, bc
	ld a, [wD90D]
	add a, [hl]
	ld hl, Data_14_593b
	add hl, bc
	cp [hl]
	jr nz, Jump_14_5a22
	ld hl, Data_14_593d
	add hl, bc
	ld a, [hl]
Jump_14_5a22:
	ld [wD90D], a
	ld a, $47
	ldh [hFFF2], a
Jump_14_5a29:
	jp Jump_14_5842
	db $00, $03, $03, $06, $01, $04, $06, $02, $05, $00, $03, $05, $00, $03, $04, $00
	db $02, $05, $00, $03, $06, $01, $04, $06
Data_14_5a44:
	db $00, $01, $02, $03, $04, $05, $06, $06, $00, $01, $02, $03, $04, $05
Data_14_5a52:
	db $31, $28, $31, $30, $31, $30, $31, $31, $30, $31, $30, $31, $29
Jump_14_5a5f:
	call Call_14_5d0c
	call Call_14_5f36
	ld a, $01
	ld [wC423], a
	ldh a, [hFFB6]
	cp $0b
	jr nz, Jump_14_5a77
	ld a, $0a
	ldh [hFFB6], a
	jp Jump_14_5842
Jump_14_5a77:
	ld a, [wD95E]
	and a
	jr nz, Jump_14_5aaa
	ld a, [wD92C]
	ld c, a
	ld b, $00
Jump_14_5a83:
	ld hl, wD933
	add hl, bc
	ld a, [hl]
	and a
	jr z, Jump_14_5a8e
	inc bc
	jr Jump_14_5a83
Jump_14_5a8e:
	dec c
	ld a, c
Jump_14_5a90:
	sub $07
	jr c, Jump_14_5a97
	inc b
	jr Jump_14_5a90
Jump_14_5a97:
	add a, $07
	ld [wD95D], a
	ld a, b
	ld [wD95E], a
	ld a, c
	ld b, $00
	ld hl, wD933
	add hl, bc
	ld a, [hl]
	jr Jump_14_5ab6
Jump_14_5aaa:
	xor a
	ld [wD95E], a
	ld a, [wD92C]
	ld [wD95D], a
	ld a, $01
Jump_14_5ab6:
	ld [wD908], a
	ld a, $0d
	ldh [hFFB6], a
	ret
Data_14_5abe:
	db $00, $18, $30, $48, $60, $78, $90
Data_14_5ac5:
	db $00, $00, $01, $02, $01

Call_14_5aca:
	ld hl, wD975
	inc [hl]
	ld a, [hl]
	cp $04
	jr c, Jump_14_5ae1
	xor a
	ld [hl], a
	ld a, [wD976]
	inc a
	cp $05
	jr c, Jump_14_5ade
	xor a
Jump_14_5ade:
	ld [wD976], a
Jump_14_5ae1:
	ld a, [wD976]
	ld c, a
	ld b, $00
	ld hl, Data_14_5ac5
	add hl, bc
	ld e, [hl]
	ld a, [wD95E]
	and $0f
	swap a
	add a, $3a
	sub e
	ld [wC000], a
	ld [wC004], a
	ld [wC008], a
	ld [wC00C], a
	add a, $0d
	add a, e
	add a, e
	ld [wC010], a
	ld [wC014], a
	ld [wC018], a
	ld [wC01C], a
	ld hl, Data_14_5abe
	ld a, [wD95D]
	ld c, a
	add hl, bc
	ld a, [hl]
	sub e
	ld [wC001], a
	ld [wC011], a
	add a, $08
	ld [wC005], a
	ld [wC015], a
	add a, $08
	add a, e
	add a, e
	ld [wC009], a
	ld [wC019], a
	add a, $08
	ld [wC00D], a
	ld [wC01D], a
	ld a, $14
	ld [wC002], a
	ld [wC012], a
	ld [wC00E], a
	ld [wC01E], a
	ld a, $16
	ld [wC006], a
	ld [wC016], a
	ld [wC00A], a
	ld [wC01A], a
	xor a
	ld [wC003], a
	ld [wC007], a
	or $20
	ld [wC00B], a
	ld [wC00F], a
	ld a, $40
	ld [wC013], a
	ld [wC017], a
	or $20
	ld [wC01B], a
	ld [wC01F], a
	ret

Call_14_5b78:
	ld a, [wD95E]
	ld bc, $0007
	ld hl, $0000
Jump_14_5b81:
	and a
	jr z, Jump_14_5b88
	add hl, bc
	dec a
	jr Jump_14_5b81
Jump_14_5b88:
	ld a, [wD95D]
	ld c, a
	add hl, bc
	ld bc, wD933
	add hl, bc
	ld a, [hl]
	ld [wD908], a
	ret

Call_14_5b96:
	ld a, $47
	ldh [hFFF2], a
	ldh a, [hFF97]
	ld de, wD95D
	bit 4, a
	jr z, Jump_14_5bcc
	ld a, [de]
	inc a
	cp $07
	jr nz, Jump_14_5bb6
	ld a, [wD95E]
	inc a
	cp $06
	jr nz, Jump_14_5bb2
	xor a
Jump_14_5bb2:
	ld [wD95E], a
	xor a
Jump_14_5bb6:
	ld [de], a
	call Call_14_5b78
	and a
	ret nz
	ld c, $00
	call Call_14_58ab
	ld a, $47
	ldh [hFFF2], a
	call Call_14_57d3
	call Call_14_576e
	ret
Jump_14_5bcc:
	bit 5, a
	jr z, Jump_14_5bfb
	ld a, [de]
	dec a
	bit 7, a
	jr z, Jump_14_5be5
	ld a, [wD95E]
	dec a
	bit 7, a
	jr z, Jump_14_5be0
	ld a, $05
Jump_14_5be0:
	ld [wD95E], a
	ld a, $06
Jump_14_5be5:
	ld [de], a
	call Call_14_5b78
	and a
	ret nz
	ld c, $01
	call Call_14_58ab
	ld a, $47
	ldh [hFFF2], a
	call Call_14_57d3
	call Call_14_576e
	ret
Jump_14_5bfb:
	ld de, wD95E
	bit 6, a
	jr z, Jump_14_5c12
Jump_14_5c02:
	ld a, [de]
	dec a
	bit 7, a
	jr z, Jump_14_5c0a
	ld a, $05
Jump_14_5c0a:
	ld [de], a
	call Call_14_5b78
	and a
	jr z, Jump_14_5c02
	ret
Jump_14_5c12:
	bit 7, a
	ret z
Jump_14_5c15:
	ld a, [de]
	inc a
	cp $06
	jr nz, Jump_14_5c1c
	xor a
Jump_14_5c1c:
	ld [de], a
	call Call_14_5b78
	and a
	jr z, Jump_14_5c15
	ret

Call_14_5c24:
	ld hl, wC439
	ld c, $0e
Jump_14_5c29:
	ld a, [wD906]
	cp [hl]
	jr nz, Jump_14_5c4e
	inc hl
	ld a, [wD905]
	cp [hl]
	jr nz, Jump_14_5c4f
	inc hl
	ld a, [wD907]
	inc a
	cp [hl]
	jr nz, Jump_14_5c50
	inc hl
	ld a, [wD908]
	cp [hl]
	jr nz, Jump_14_5c51
	ld a, $0e
	sub c
	ld [wD928], a
	ld c, $00
	ret
Jump_14_5c4e:
	inc hl
Jump_14_5c4f:
	inc hl
Jump_14_5c50:
	inc hl
Jump_14_5c51:
	inc hl
	dec c
	jr nz, Jump_14_5c29
	ld c, $ff
	ret
Jump_14_5c58:
	call Call_14_5aca
	ldh a, [hJoypadPressed]
	bit 1, a
	jr z, Jump_14_5c8f
	ld a, $63
	ldh [hFFF2], a
	ld a, $0a
	ldh [hFFB6], a
	ld hl, Data_14_4402
	ld a, [hli]
	ld [wD973], a
	ld a, [hl]
	ld [wD974], a
	ld hl, Data_14_43ec
	ld a, [hli]
	ld [wD971], a
	ld a, [hl]
	ld [wD972], a
	xor a
	ld [wD90C], a
	ld [wD976], a
	ld [wC4EC], a
	ld a, $03
	ld [wC432], a
	ret
Jump_14_5c8f:
	bit 0, a
	jr z, Jump_14_5ce2
	call Call_14_57d3
	ldh a, [hGameState]
	ld [wC416], a
	ldh a, [hFFB6]
	ld [wC417], a
	call Call_14_5c24
	ld a, c
	and a
	jr nz, Jump_14_5cd9
	ld a, $31
	ldh [hFFF3], a
	ld a, $2e
	ldh [hGameState], a
	xor a
	ldh [hFFB6], a
	ld [wC418], a
	ld a, $05
	ld [wC4EC], a
	ld a, $08
	ld [wC432], a
	ld hl, Data_14_4410
	ld a, [hli]
	ld [wD973], a
	ld a, [hl]
	ld [wD974], a
	ld hl, Data_14_43fa
	ld a, [hli]
	ld [wD971], a
	ld a, [hl]
	ld [wD972], a
	call Call_10ad
	ret
Jump_14_5cd9:
	ld a, $44
	ldh [hFFF2], a
	ld a, $0f
	ldh [hFFB6], a
	ret
Jump_14_5ce2:
	ldh a, [hJoypadHeld]
	ldh [hFF97], a
	ld hl, wD90C
	ldh a, [hJoypadPressed]
	and $f0
	jr nz, Jump_14_5cfe
	ldh a, [hJoypadHeld]
	and $f0
	jr z, Jump_14_5d05
	dec [hl]
	ld a, [hl]
	and a
	jr nz, Jump_14_5d05
	ld a, $07
	jr Jump_14_5d00
Jump_14_5cfe:
	ld a, $0c
Jump_14_5d00:
	ld [hl], a
	call Call_14_5b96
	ret
Jump_14_5d05:
	ret
Data_14_5d06:
	db $e8, $03, $64, $00, $0a, $00

Call_14_5d0c:
	ld hl, Data_14_5d06
	ld de, hFF9A
	ld a, [wD905]
	ldh [hFF97], a
	ld a, [wD906]
	ldh [hFF98], a
Jump_14_5d1c:
	ld c, [hl]
	inc hl
	ld b, [hl]
	inc hl
	xor a
	ldh [hFF99], a
Jump_14_5d23:
	ldh a, [hFF98]
	cp b
	jr c, Jump_14_5d3e
	ldh a, [hFF97]
	jr nz, Jump_14_5d2f
	cp c
	jr c, Jump_14_5d3e
Jump_14_5d2f:
	sub c
	ldh [hFF97], a
	ldh a, [hFF98]
	sbc a, b
	ldh [hFF98], a
	ldh a, [hFF99]
	inc a
	ldh [hFF99], a
	jr Jump_14_5d23
Jump_14_5d3e:
	ldh a, [hFF99]
	ld [de], a
	inc de
	ld a, l
	cp $0c
	jr nz, Jump_14_5d1c
	ldh a, [hFF97]
	ld [de], a
	ld hl, wD024
	ld de, wD044
	ld bc, hFF9A
	xor a
	ldh [hFF97], a
Jump_14_5d56:
	ld a, [bc]
	and a
	jr nz, Jump_14_5d69
	ldh a, [hFF97]
	and a
	jr nz, Jump_14_5d69
	ld a, $df
	ld [hli], a
	ld [hli], a
	ld [de], a
	inc de
	ld [de], a
	inc de
	jr Jump_14_5d7b
Jump_14_5d69:
	ld a, $01
	ldh [hFF97], a
	ld a, [bc]
	sla a
	sla a
	ld [hli], a
	inc a
	ld [hli], a
	inc a
	ld [de], a
	inc de
	inc a
	ld [de], a
	inc de
Jump_14_5d7b:
	inc bc
	ld a, c
	cp $9e
	jr nz, Jump_14_5d56
	ld hl, wD02D
	ld b, $03
	ld a, [wD907]
	ld b, a
	sla a
	add a, b
	sla a
	add a, $40
	ld [hli], a
	inc a
	ld [hli], a
	inc a
	ld [hl], a
	inc a
	ld hl, wD04D
	ld [hli], a
	inc a
	ld [hli], a
	inc a
	ld [hl], a
	ret

Call_14_5da0:
	ld bc, $0020
	bit 7, a
	jr z, Jump_14_5db0
	ld a, $a1
	ld [hl], a
	ld a, $de
	add hl, bc
	ld [hl], a
	jr Jump_14_5db8
Jump_14_5db0:
	sla a
	add a, $2c
	ld [hl], a
	inc a
	add hl, bc
	ld [hl], a
Jump_14_5db8:
	ld e, $01
	ld bc, $0220
	add hl, bc
	ld a, l
	and $1f
	and a
	jr z, Jump_14_5dd4
	cp $01
	jr z, Jump_14_5dd4
	ld e, $05
	cp $12
	jr z, Jump_14_5dd4
	cp $13
	jr z, Jump_14_5dd4
	ld e, $06
Jump_14_5dd4:
	ld [hl], e
	ld bc, $0020
	add hl, bc
	ld [hl], e
	ret
	db $bc, $bd, $cc, $cd, $b0, $b1, $c0, $c1, $b4, $b5, $c4, $c5, $b6, $b7, $c6, $c7
	db $b8, $b9, $c8, $c9, $ba, $bb, $ca, $cb, $88, $89, $98, $99, $8a, $8b, $9a, $9b
	db $b2, $b3, $c2, $c3, $9e, $9f, $ae, $af
Data_14_5e03:
	db $00, $00, $00, $00, $00, $02, $02, $02, $00, $00
Data_14_5e0d:
	db $db, $5d, $df, $5d, $e3, $5d, $e7, $5d, $eb, $5d, $ef, $5d, $f3, $5d, $f7, $5d
	db $fb, $5d, $ff, $5d

Call_14_5e21:
	push af
	ld c, $ff
	ld a, [hl]
Jump_14_5e25:
	inc c
	sub $0a
	jr nc, Jump_14_5e25
	add a, $0a
	ldh [hFF9C], a
	ld a, c
	ldh [hFF9D], a
	pop af
	ld bc, rIE
Jump_14_5e35:
	inc bc
	sub $07
	jr nc, Jump_14_5e35
	add a, $07
	sla c
	rl b
	sla c
	rl b
	sla c
	rl b
	sla c
	rl b
	sla c
	rl b
	sla c
	rl b
	ld hl, wD0C0
	add hl, bc
	ld c, a
	sla a
	add a, c
	ld c, a
	ld b, $00
	add hl, bc
	ld a, [wD928]
	sla a
	sla a
	cp e
	jr nz, Jump_14_5e84
	ld a, [wD92A]
	and a
	jr z, Jump_14_5e84
	ldh a, [hFF9D]
	and a
	jr nz, Jump_14_5e77
	or $80
Jump_14_5e77:
	push hl
	call Call_14_5da0
	pop hl
	inc hl
	ldh a, [hFF9C]
	call Call_14_5da0
	jr Jump_14_5ebc
Jump_14_5e84:
	push hl
	srl e
	srl e
	ld hl, wD960
	add hl, de
	ld e, [hl]
	ld hl, Data_14_5e03
	add hl, de
	ld a, [hl]
	ldh [hFF9C], a
	sla e
	ld hl, Data_14_5e0d
	add hl, de
	ld a, [hli]
	ld e, a
	ld d, [hl]
	pop hl
	ld a, [de]
Data_14_5ea0:
	ld [hli], a
	inc de
	ld a, [de]
	ld [hli], a
	inc de
	ld bc, $001e
	add hl, bc
	ld a, [de]
	ld [hli], a
	inc de
	ld a, [de]
	ld [hl], a
	ld bc, $021f
	add hl, bc
	ldh a, [hFF9C]
	ld [hli], a
	ld [hl], a
	ld bc, $001f
	add hl, bc
	ld [hli], a
	ld [hl], a
Jump_14_5ebc:
	ret

Call_14_5ebd:
	xor a
	ld e, a
	ld d, a
Jump_14_5ec0:
	ld hl, wC439
	add hl, de
	ld a, [wD906]
	cp [hl]
	jr nz, Jump_14_5ee6
	inc hl
	ld a, [wD905]
	cp [hl]
	jr nz, Jump_14_5ee6
	inc hl
	ld a, [wD907]
	inc a
	cp [hl]
	jr nz, Jump_14_5ee6
	inc hl
	push bc
	push de
	ld a, [wD92C]
	add a, [hl]
	dec a
	call Call_14_5e21
	pop de
	pop bc
Jump_14_5ee6:
	inc de
	inc de
	inc de
	inc de
	ld a, [$0038]
	cp e
	jr c, Jump_14_5ec0
	ret

Call_14_5ef1:
	ld a, $01
	ld [wC423], a
	ld a, $00
	ld [wC425], a
	ld a, $d0
	ld [wC426], a
	ld a, $40
	ld [wC427], a
	ld a, $d2
	ld [wC428], a
	ret

Call_14_5f0b:
	ld hl, wD933
	xor a
	ld b, $2a
Jump_14_5f11:
	ld [hli], a
	dec b
	jr nz, Jump_14_5f11
	ld hl, wD933
	ld a, [wD92C]
	ld c, a
	ld b, $00
	add hl, bc
	ld a, [wD932]
	ld b, a
	ld c, $00
	ld d, $01
Jump_14_5f27:
	inc c
	ld [hl], d
	ld a, c
	and $0f
	cp $0a
	jr nc, Jump_14_5f32
	inc hl
	inc d
Jump_14_5f32:
	dec b
	jr nz, Jump_14_5f27
	ret

Call_14_5f36:
	xor a
	ld [wD909], a
	ld [wD92A], a
	ld a, [wD905]
	ld e, a
	ld a, [wD906]
	ld d, a
	ld b, $00
Jump_14_5f47:
	ld a, d
	and a
	ld a, e
	jr nz, Jump_14_5f50
	cp $64
	jr c, Jump_14_5f5b
Jump_14_5f50:
	sub $64
	ld e, a
	ld a, d
	sbc a, $00
	ld d, a
	inc b
	jp Jump_14_5f47
Jump_14_5f5b:
	ld a, e
	and a
	jr nz, Jump_14_5f66
	ld a, b
	and $03
	jr z, Jump_14_5f6a
	jr Jump_14_5f6f
Jump_14_5f66:
	and $03
	jr nz, Jump_14_5f6f
Jump_14_5f6a:
	ld a, $01
	ld [wD909], a
Jump_14_5f6f:
	ld a, e
	srl a
	srl a
	add a, e
	ld e, a
	ld a, b
	srl a
	srl a
	ld c, a
	xor a
	inc b
Jump_14_5f7e:
	dec b
	jr z, Jump_14_5f8b
	add a, $05
	cp $07
	jr c, Jump_14_5f7e
	sub $07
	jr Jump_14_5f7e
Jump_14_5f8b:
	add a, e
	add a, c
	ld e, a
	ld d, $00
	ld a, [wD909]
	and a
	ld a, [wD907]
	jr z, Jump_14_5f9b
	add a, $0c
Jump_14_5f9b:
	add a, $2c
	ld l, a
	ld a, $5a
	adc a, $00
	ld h, a
	ld a, [hl]
	add a, e
Jump_14_5fa5:
	cp $07
	jr c, Jump_14_5fad
	sub $07
	jr Jump_14_5fa5
Jump_14_5fad:
	ld c, a
	ld b, $00
	ld a, [wD909]
	and a
	jr z, Jump_14_5fba
	ld a, c
	add a, $07
	ld c, a
Jump_14_5fba:
	ld hl, Data_14_5a44
	add hl, bc
	ld e, [hl]
	ld a, e
	ld [wD92C], a
	ld a, [wD907]
	ld c, a
	ld b, $00
	cp $01
	jr nz, Jump_14_5fd7
	ld a, [wD909]
	and a
	jr z, Jump_14_5fd7
	ld a, c
	add a, $0b
	ld c, a
Jump_14_5fd7:
	ld hl, Data_14_5a52
	add hl, bc
	ld a, [hl]
	ldh [hFF98], a
	ld [wD932], a
	xor a
	ldh [hFF97], a
	ld hl, wD0C0
	ld bc, wD0E0
	ld d, $01
Jump_14_5fec:
	ldh a, [hFF97]
	cp e
	jr z, Jump_14_6009
	ld a, $a1
	ld [hli], a
	ld [hli], a
	ld a, $90
	ld [hli], a
	ld a, $de
	ld [bc], a
	inc bc
	ld [bc], a
	inc bc
	ld a, $a0
Data_14_6000:
	ld [bc], a
	inc bc
	ldh a, [hFF97]
	inc a
	ldh [hFF97], a
	jr Jump_14_5fec
Jump_14_6009:
	ld a, d
	swap a
	and $0f
	sla a
	add a, $2c
	ld [hl], a
	inc a
	ld [bc], a
	cp $2d
	jr nz, Jump_14_601f
	ld a, $a1
	ld [hl], a
	ld a, $de
	ld [bc], a
Jump_14_601f:
	inc hl
	inc bc
	ld a, d
	and $0f
	sla a
	add a, $2c
	ld [hli], a
	inc hl
	inc a
	ld [bc], a
	inc bc
	inc bc
	ld a, d
	inc a
	daa
	ld d, a
	ldh a, [hFF98]
	cp d
	jr c, Jump_14_6075
	ld a, e
	inc a
	ld e, a
	cp $07
	jp nz, Jump_14_6009
Jump_14_603f:
	xor a
	ld e, a
	ld a, c
	and $e0
	add a, $40
	ld c, a
	ld a, b
	adc a, $00
	ld b, a
	ld a, l
	and $e0
	add a, $40
	ld l, a
	ld a, h
	adc a, $00
	ld h, a
	cp $d2
	jr nz, Jump_14_605e
	ld a, l
	cp $40
	jr z, Jump_14_607d
Jump_14_605e:
	ldh a, [hFF98]
	cp d
	jp nc, Jump_14_6009
Jump_14_6064:
	ld a, $a1
	ld [hli], a
	ld [hli], a
	ld a, $90
	ld [hli], a
	ld a, $de
	ld [bc], a
	inc bc
	ld [bc], a
	inc bc
	ld a, $a0
	ld [bc], a
	inc bc
Jump_14_6075:
	inc e
	ld a, e
	cp $07
	jr nz, Jump_14_6064
	jr Jump_14_603f
Jump_14_607d:
	ld a, $07
	ld [wD90C], a
	ld hl, wD2C0
	ld bc, wD3A0
	ld de, $0000
Jump_14_608b:
	ld a, e
	and $1f
	jr z, Jump_14_60a0
	cp $01
	jr z, Jump_14_60a0
	cp $12
	jr z, Jump_14_60a4
	cp $13
	jr z, Jump_14_60a4
	ld a, $06
	jr Jump_14_60a8
Jump_14_60a0:
	ld a, $01
	jr Jump_14_60a8
Jump_14_60a4:
	ld a, $05
	jr Jump_14_60a8
Jump_14_60a8:
	ld [hli], a
	ld [bc], a
	inc bc
	inc de
	ld a, $e0
	cp e
	jr nz, Jump_14_608b
	call Call_14_5ebd
	call Call_14_5f0b
	ret

Call_14_60b8:
	ld hl, wD000
	ld de, wD240
	ld bc, $0240
Jump_14_60c1:
	ld a, $64
	ld [hli], a
	xor a
	ld [de], a
	inc de
	dec bc
	ld a, c
	or b
	jr nz, Jump_14_60c1
	ld hl, wD000
	ld de, Data_14_63bc
	ld bc, $0000
Jump_14_60d5:
	ld a, [de]
	ld [hli], a
	inc de
	inc c
	ld a, c
	cp $14
	jr nz, Jump_14_60d5
	push de
	ld de, $000c
	add hl, de
	pop de
	ld c, $00
	inc b
	ld a, b
	cp $12
	jr nz, Jump_14_60d5
	ld hl, wD240
	ld de, Data_14_6524
	ld bc, $0000
Jump_14_60f5:
	ld a, [de]
	ld [hli], a
	inc de
	inc c
	ld a, c
	cp $14
	jr nz, Jump_14_60f5
	push de
	ld de, $000c
	add hl, de
	pop de
	ld c, $00
	inc b
	ld a, b
	cp $12
	jr nz, Jump_14_60f5
	ldh a, [hFFB6]
	cp $12
	jr z, Jump_14_6118
	ld a, [wD928]
	cp $0e
	ret c
Jump_14_6118:
	ld hl, wD021
	ld de, wD041
	ld c, $12
	ld a, $40
Jump_14_6122:
	ld [hli], a
	ld [de], a
	inc de
	dec c
	jr nz, Jump_14_6122
	ret

Call_14_6129:
	ld hl, Data_14_5ea0
	bit 0, c
	jr nz, Jump_14_613b
	push de
	swap a
	ld e, a
	ld d, $00
	ld hl, $5b70
	add hl, de
	pop de
Jump_14_613b:
	ld a, $02
	ldh [rSVBK], a
	push bc
	ld bc, $0010
	ld a, $14
	call Call_1432
	pop bc
	xor a
	ldh [rSVBK], a
	ret

Call_14_614d:
	ld a, $3a
	ld [wC415], a
	xor a
	ldh [hFFA3], a
	ld a, [wD906]
	ldh [hFFA4], a
	ld a, [wD905]
	ldh [hFFA5], a
	ld hl, hFF97
	call Call_3d54
	ld c, $00
	ldh a, [hFF99]
	and $0f
	jr nz, Jump_14_616e
	inc c
Jump_14_616e:
	ld de, wDF00
	call Call_14_6129
	ldh a, [hFF9A]
	and $0f
	jr z, Jump_14_617c
	ld c, $00
Jump_14_617c:
	ld de, wDF10
	call Call_14_6129
	ldh a, [hFF9B]
	and $0f
	jr z, Jump_14_618a
	ld c, $00
Jump_14_618a:
	ld de, wDF20
	call Call_14_6129
	ld c, $00
	ldh a, [hFF9C]
	and $0f
	ld de, wDF30
	call Call_14_6129
	xor a
	ldh [hFFA4], a
	ldh [hFFA3], a
	ld a, [wD907]
	inc a
	ldh [hFFA5], a
	ld hl, hFF97
	call Call_3d54
	ld c, $00
	ldh a, [hFF9B]
	and $0f
	jr nz, Jump_14_61b6
	inc c
Jump_14_61b6:
	ld de, wDF40
	call Call_14_6129
	ld c, $00
	ldh a, [hFF9C]
Data_14_61c0:
	and $0f
	ld de, wDF50
	call Call_14_6129
	xor a
	ldh [hFFA4], a
	ldh [hFFA3], a
	ld a, [wD908]
	ldh [hFFA5], a
	ld hl, hFF97
	call Call_3d54
	ld c, $00
	ldh a, [hFF9B]
	and $0f
	jr nz, Jump_14_61e1
	inc c
Jump_14_61e1:
	ld de, wDF60
	call Call_14_6129
	ld c, $00
	ldh a, [hFF9C]
	and $0f
	ld de, wDF70
	call Call_14_6129
	ret
Data_14_61f4:
	db $0c, $01, $00, $01, $08, $01, $14, $01, $18, $01, $1c, $02, $20, $02, $24, $02
	db $04, $01, $10, $01

Call_14_6208:
	ld d, $00
	ld a, [wD96E]
	bit 7, a
	jr z, Jump_14_6212
	xor a
Jump_14_6212:
	cp $0a
	jr c, Jump_14_6217
	xor a
Jump_14_6217:
	ld [wD96E], a
	sla a
	ld e, a
	ld hl, Data_14_61f4
	add hl, de
	ld a, [hli]
	ldh [hFF97], a
	ld a, [hl]
	ldh [hFF98], a
	ld de, wD083
	ld hl, $0240
	add hl, de
	ld c, l
	ld b, h
	ldh a, [hFF97]
	ld [de], a
	inc de
	inc a
	ld [de], a
	inc a
	ld hl, $001f
	add hl, de
	ld [hli], a
	inc a
	ld [hl], a
	ldh a, [hFF98]
	ld [bc], a
	inc bc
	ld [bc], a
	ld hl, $001f
	add hl, bc
	ld [hli], a
	ld [hl], a
	ret

Call_14_624a:
	ld a, [wD928]
	push af
	cp $0e
	jr c, Jump_14_6256
	xor a
	ld [wD928], a
Jump_14_6256:
	ld a, $14
	rst $10
	dwb Call_07_5e6d
	pop af
	ld [wD928], a
	ld a, $25
	ld [wC415], a
	ld bc, wC471
	ld de, wD800
	ld a, e
	ldh [hFF97], a
	ld a, d
	ldh [hFF98], a
	ld l, $6c
Jump_14_6273:
	push bc
	push hl
	ldh a, [hFF97]
	ld e, a
	ldh a, [hFF98]
	ld d, a
	ld hl, $0010
	add hl, de
	ld a, l
	ldh [hFF97], a
	ld a, h
	ldh [hFF98], a
	ld a, [bc]
	xor $80
	ld b, $00
	sla a
	rl b
	sla a
	rl b
	sla a
	rl b
	sla a
	rl b
	ld c, a
	ld hl, Data_14_4800
	add hl, bc
	ld bc, $0010
	ld a, $02
	ldh [rSVBK], a
	ld a, $14
	call Call_1432
	xor a
	ldh [rSVBK], a
	pop hl
	pop bc
	inc bc
	dec l
	jr nz, Jump_14_6273
	ld a, $01
	ld [wC424], a
	ld hl, wC4ED
	ld a, $00
	ld [hli], a
	ld a, $d8
	ld [hli], a
	xor a
	ld [hl], a
	ld hl, wC4F0
	ld a, $00
	ld [hli], a
	ld a, $88
	ld [hl], a
	ld a, $77
	ld [wC4F2], a
	ld a, $02
	ld [wC4F4], a
	ret

Call_14_62d8:
	xor a
	ld [wD928], a
	ld b, a
	dec a
	ld c, a
	ld hl, wC439
Jump_14_62e2:
	inc c
	ld a, c
	cp $0e
	jr z, Jump_14_6318
	ld a, [wD906]
	cp [hl]
	jr nz, Jump_14_6312
	inc hl
	ld a, [wD905]
	cp [hl]
	jr nz, Jump_14_6313
	inc hl
	ld a, [wD907]
	inc a
	cp [hl]
	jr nz, Jump_14_6314
	inc hl
	ld a, [wD908]
	cp [hl]
	inc hl
	jr nz, Jump_14_62e2
	ld hl, wD960
	add hl, bc
	ld a, [hl]
	ld [wD96E], a
	ld a, c
	ld [wD928], a
	ret
Jump_14_6312:
	inc hl
Jump_14_6313:
	inc hl
Jump_14_6314:
	inc hl
	inc hl
	jr Jump_14_62e2
Jump_14_6318:
	xor a
	ld [wD96E], a
	ld b, a
	dec a
	ld c, a
	ld hl, wC43B
Jump_14_6322:
	inc c
	ld a, c
	cp $0e
	jr z, Jump_14_6332
	ld a, [hl]
	and a
	jr z, Jump_14_6337
	inc hl
	inc hl
	inc hl
	inc hl
	jr Jump_14_6322
Jump_14_6332:
	ld a, $ff
	ld [wD96E], a
Jump_14_6337:
	ld a, c
	ld [wD928], a
	ret
Data_14_633c:
	db $42, $11, $02, $4f, $42, $11, $ff, $7f, $ff, $7f, $ff, $03, $1f, $00, $00, $00
	db $ff, $7f, $ff, $03, $c6, $7c, $00, $00, $be, $63, $7f, $33, $d4, $15, $42, $11
	db $be, $63, $ee, $7d, $e3, $7c, $00, $00, $be, $63, $ff, $22, $d3, $04, $00, $00
	db $00, $00, $00, $00, $00, $00, $00, $00, $ff, $7f, $d3, $04, $ff, $22, $00, $00
	db $ff, $7f, $ff, $03, $1f, $00, $00, $00, $ff, $7f, $b5, $56, $6b, $2d, $00, $00
	db $ff, $7f, $b5, $56, $6b, $2d, $00, $00, $ff, $7f, $b5, $56, $6b, $2d, $00, $00
	db $ff, $7f, $b5, $56, $6b, $2d, $00, $00, $ff, $7f, $b5, $56, $6b, $2d, $00, $00
	db $e0, $7d, $ff, $7f, $bc, $02, $19, $00, $ff, $7f, $ff, $22, $d3, $04, $00, $00
Data_14_63bc:
	db $42
	ds 18, $41
	db $42, $43
Data_14_63d1:
	db $3d, $3c, $3c, $3c, $3d, $44, $45, $46, $47, $48, $49, $4a, $4b, $3d, $3c, $3c
	db $3c, $3d, $43, $43
Data_14_63e5:
	db $3d, $3c, $3c, $3c, $3d, $54, $55, $56, $57, $58, $59, $5a, $5b, $3d, $3c, $3c
	db $3c, $3d, $43, $43, $40, $28, $29, $29, $2a, $40
Jump_14_63ff:
	ld b, b
	ld b, b
	ld b, b
	ld b, b
	ld b, b
	ld b, b
	ld b, b
	ld b, b
	ld b, b
	ld b, b
	ld b, b
	ld b, b
	ld b, e
	ld b, e
	ld b, b
	dec hl
	nop
	ld bc, $402c
	ld b, b
	ld b, b
	ld b, b
	ld b, b
	ld b, b
	ld b, b
	ld b, b
	ld b, b
	ld b, b
	ld b, b
	ld b, b
	ld b, b
	ld b, e
	ld b, e
	ld b, b
	dec hl
	ld [bc], a
	inc bc
	inc l
	ld b, b
	ld b, b
	ldh a, [hFFF1]
	ldh a, [c]
	di
	ld d, e
	db $f4, $f5, $53, $f6, $f7, $40, $43, $43, $40, $2d, $2e, $2e, $2f, $3b, $3a, $3a
	db $3a, $3a, $3a, $3a, $3a, $3a, $3a, $3a, $3a, $3b, $43, $43
	ds 18, $40
	db $43, $51
	ds 18, $50
	db $51, $52, $81, $83, $85, $87, $89, $8b, $8d, $8f, $91, $93, $95, $97, $99, $9b
	db $9d, $9f, $a1, $a3, $52, $52, $80, $82, $84, $86, $88, $8a, $8c, $8e, $90, $92
	db $94, $96, $98, $9a, $9c, $9e, $a0, $a2, $52, $52, $a5, $a7, $a9, $ab, $ad, $af
	db $b1, $b3, $b5, $b7, $b9, $bb, $bd, $bf, $c1, $c3, $c5, $c7, $52, $52, $a4, $a6
	db $a8, $aa, $ac, $ae, $b0, $b2, $b4, $b6, $b8, $ba, $bc, $be, $c0, $c2, $c4, $c6
	db $52, $52, $c9, $cb, $cd, $cf, $d1, $d3, $d5, $d7, $d9, $db, $dd, $df, $e1, $e3
	db $e5, $e7, $e9, $eb, $52, $52, $c8, $ca, $cc, $ce, $d0, $d2, $d4, $d6, $d8, $da
	db $dc, $de, $e0, $e2, $e4, $e6, $e8, $ea, $52, $52
	ds 18, $63
	db $52, $51
	ds 18, $50
	db $51, $42
	ds 18, $41
	db $42
Data_14_6524:
	db $23
	ds 19, $03
	db $23, $24, $04, $04, $04, $04, $04, $04, $04, $04, $04, $04, $04, $04, $24, $04
	db $04, $04, $04, $03, $23, $64, $44, $44, $44, $44, $04, $04, $04, $04, $04, $04
	db $04, $04, $64, $44, $44, $44, $44, $03, $23, $04, $05, $05, $05, $05, $04, $04
	db $04, $04, $04, $04, $04, $04, $04, $04, $04, $04, $04, $03, $23, $04, $05, $01
	db $01, $05, $04, $04, $04, $04, $04, $04, $04, $04, $04, $04, $04, $04, $04, $03
	db $23, $04, $05, $01, $01, $05, $04, $04, $04, $04, $04, $04, $04, $04, $04, $04
	db $04, $04, $04, $03, $23, $04, $05, $05, $05, $05, $24, $04, $04, $04, $04, $04
	db $04, $04, $04, $04, $04, $04, $04, $03, $23
	ds 18, $04
	db $03, $23
	ds 19, $03
	db $23
	ds 18, $00
	db $03, $23
	ds 18, $00
	db $03, $23
	ds 18, $00
	db $03, $23
	ds 18, $00
	db $03, $23
	ds 18, $00
	db $03, $23
	ds 18, $00
	db $03, $23
	ds 18, $00
	db $03, $63
	ds 19, $43
	db $63
	ds 19, $43
Jump_14_668c:
	call DisableLCD
	xor a
	ldh [rIE], a
	ldh [hFF93], a
	ld a, $14
	rst $10
	dwb Call_07_56d9
	call Call_14_62d8
	ld a, [wD96E]
	cp $ff
	jr nz, Jump_14_66bd
	ld a, [wC43A]
	ld [wD905], a
	ld a, [wC439]
	ld [wD906], a
	ld a, [wC43B]
	dec a
	ld [wD907], a
	ld a, [wC43C]
	ld [wD908], a
Jump_14_66bd:
	ld hl, wD960
	ld a, [wD928]
	ld c, a
	ld b, $00
	add hl, bc
	ld a, [hl]
	ld [wD96E], a
	call Call_14_60b8
	call Call_14_614d
	call Call_14_6208
	ld a, $01
	ldh [rVBK], a
	ld a, $00
	ld bc, wD240
	ld de, $9800
	ld h, $14
	ld l, $23
	call Call_0fa6
	xor a
	ldh [rVBK], a
	ld a, $00
	ld bc, wD000
	ld de, $9800
	ld h, $14
	ld l, $23
	call Call_0fa6
	ld a, $3a
	ld bc, Data_14_4870
	ld de, $8000
	ld h, $14
	ld l, $7f
	call Call_0fa6
	ld a, $3a
	ld bc, Data_14_5870
	ld de, $9000
	ld h, $14
	ld l, $7f
	call Call_0fa6
	ld a, $3a
	ld [wC415], a
	ld a, $02
	ldh [rSVBK], a
	ld hl, Data_14_5870
	ld de, wD000
	ld bc, $0800
	ld a, $14
	call Call_1432
	xor a
	ldh [rSVBK], a
	call Call_14_624a
	xor a
	ld [wC424], a
	ld a, $02
	ldh [rSVBK], a
	xor a
	ld bc, wD800
	ld de, $8800
	ld h, $14
	ld l, $7f
	call Call_0fa6
	xor a
	ldh [rSVBK], a
	ld hl, Data_14_633c
	ld de, wDF80
	ld bc, $0080
	call Call_1441
	ld a, $01
	ldh [hFFC0], a
	call Call_0e29
	ld a, $02
	ld [wC4EC], a
	ld a, [wD928]
	cp $0e
	jr nz, Jump_14_6771
	ld a, $04
	ld [wC4EC], a
Jump_14_6771:
	call Call_14_4412
	ld a, $01
	ld [wCDF3], a
	ld a, $00
	ld [wD913], a
	ld a, $d0
	ld [wD914], a
	ld a, $02
	ld [wD915], a
	ld a, $09
	ld [wCDF4], a
	xor a
	ldh [hFFB8], a
	ldh [hFFB9], a
	ldh [hFFBA], a
	ldh [hFFBB], a
	ld [wD92A], a
	ld [wD929], a
	ld [wD970], a
	ld [wD96F], a
	ld a, $14
	ld [wD92B], a
	ld a, $02
	ld [wC0C1], a
	ld a, $09
	ldh [rIE], a
	ldh [hFF93], a
	ld a, $e7
	ldh [rLCDC], a
	ldh a, [hFFB6]
	cp $12
	jr z, Jump_14_67c3
	ld a, [wD928]
	cp $0e
	jr c, Jump_14_67cf
Jump_14_67c3:
	ld a, $30
	ldh [hFFF3], a
	xor a
	ld [wD928], a
	ld a, $13
	jr Jump_14_67d1
Jump_14_67cf:
	ld a, $10
Jump_14_67d1:
	ldh [hFFB6], a
	ret

Call_14_67d4:
	ld a, [wD92A]
	ld c, a
	ld hl, wD92B
	dec [hl]
	ld a, [hl]
	and a
	jr nz, Jump_14_67eb
	ld a, $1e
	ld [hl], a
	ld a, [wD92A]
	xor $01
	ld [wD92A], a
Jump_14_67eb:
	ld a, c
	and a
	ret z
	ldh a, [hFFB6]
	cp $13
	jr c, Jump_14_6818
	ld a, $34
	ld [wC000], a
	ld [wC004], a
	ld a, $3e
	ld [wC001], a
	ld a, $9a
	ld [wC005], a
	xor a
	ld [wC002], a
	ld [wC006], a
	ld a, $20
	ld [wC003], a
	ld a, $00
	ld [wC007], a
	ret
Jump_14_6818:
	ld a, $30
	ld [wC000], a
	ld [wC004], a
	ld a, $10
	ld [wC001], a
	ld a, $38
	ld [wC005], a
	xor a
	ld [wC002], a
	ld [wC006], a
	ld a, $25
	ld [wC003], a
	ld a, $05
	ld [wC007], a
	ret

Call_14_683c:
	ld a, $63
	ldh [hFFF2], a
	ld a, $09
	ldh [hFFB6], a
	ld a, $03
	ld [wC432], a
	ld a, $14
	rst $10
	dwb Call_07_57ef
	ret
Jump_14_6850:
	ld a, $90
	ld [wC178], a
	ld hl, wD960
	ld a, [wD928]
	ld c, a
	ld b, $00
	add hl, bc
	ld a, [wD96E]
	ld [hl], a
	ld hl, wC439
	sla c
	sla c
	add hl, bc
	ld a, [wD906]
	ld [hli], a
	ld a, [wD905]
	ld [hli], a
	ld a, [wD907]
	inc a
	ld [hli], a
	ld a, [wD908]
	ld [hli], a
	call Call_14_67d4
	ldh a, [hJoypadPressed]
	and $34
	jr z, Jump_14_68cf
	ld b, $01
	and $14
	jr nz, Jump_14_688d
	dec b
	dec b
Jump_14_688d:
	ld a, $47
	ldh [hFFF2], a
	ld a, $01
	ld [wD92A], a
	ld a, $20
	ld [wD92B], a
	ld a, [wD96E]
	add a, b
	bit 7, a
	jr z, Jump_14_68a5
	ld a, $09
Jump_14_68a5:
	cp $0a
	jr c, Jump_14_68aa
	xor a
Jump_14_68aa:
	ld [wD96E], a
	cp $09
	jr nz, Jump_14_68bc
	ld a, [wC429]
	and $f8
	cp $f8
	jr z, Jump_14_68c7
	jr Jump_14_688d
Jump_14_68bc:
	cp $08
	jr c, Jump_14_68c7
	ld a, [wC429]
	and $f8
	jr z, Jump_14_688d
Jump_14_68c7:
	call Call_14_6208
	ld hl, hFFB6
	inc [hl]
	ret
Jump_14_68cf:
	ldh a, [hJoypadPressed]
	bit 1, a
	jr z, Jump_14_68e4
	call Call_14_683c
	ld a, $0c
	ldh [hFFB6], a
	xor a
	ldh [hFFF2], a
	ld a, $3d
	ldh [hFFF3], a
	ret
Jump_14_68e4:
	and $01
	ret z
	call Call_14_68eb
	ret

Call_14_68eb:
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
	ld [wC418], a
	ld a, $06
	ld [wC432], a
	ld a, $e7
	ldh [rLCDC], a
	call Call_10ad
	ld a, $14
	rst $10
	dwb Call_07_57ef
	ld a, $14
	rst $10
	dwb Call_07_5e6d
	ret
Jump_14_691c:
	call Call_14_5ef1
	ldh a, [hFFB6]
	cp $13
	jr c, Jump_14_6928
	call Call_14_6930
Jump_14_6928:
	call Call_14_67d4
	ld hl, hFFB6
	dec [hl]
	ret

Call_14_6930:
	ld a, [wD970]
	ld e, a
	ld hl, wD96F
	inc [hl]
	ld a, [hl]
	bit 5, a
	jr z, Jump_14_6940
	dec e
	jr Jump_14_6941
Jump_14_6940:
	inc e
Jump_14_6941:
	and $02
	jr z, Jump_14_6949
	ld a, e
	ld [wD970], a
Jump_14_6949:
	ld a, [wD970]
	add a, $18
	ld [wC008], a
	ld [wC00C], a
	ld [wC010], a
	ld [wC014], a
	ld [wC018], a
	ld [wC01C], a
	ld [wC020], a
	ld [wC024], a
	ld [wC028], a
	ld a, $30
	ld [wC009], a
	add a, $08
	ld [wC00D], a
	add a, $08
	ld [wC011], a
	add a, $08
	ld [wC015], a
	add a, $08
	ld [wC019], a
	add a, $10
	ld [wC01D], a
	add a, $08
	ld [wC021], a
	add a, $08
	ld [wC025], a
	add a, $08
	ld [wC029], a
	ld a, $04
	ld [wC00A], a
	inc a
	inc a
	ld [wC00E], a
	inc a
	inc a
	ld [wC012], a
	inc a
	inc a
	ld [wC016], a
	inc a
	inc a
	ld [wC01A], a
	inc a
	inc a
	ld [wC01E], a
	inc a
	inc a
	ld [wC022], a
	inc a
	inc a
	ld [wC026], a
	inc a
	inc a
	ld [wC02A], a
	ld a, $06
	ld [wC00B], a
	ld [wC00F], a
	ld [wC013], a
	ld [wC017], a
	ld [wC01B], a
	ld [wC01F], a
	ld [wC023], a
	ld [wC027], a
	ld [wC02B], a
	ret

Call_14_69e1:
	push af
	ld b, $00
	ld hl, wD960
	ld c, a
	add hl, bc
	ld a, [hl]
	ld [wD96E], a
	pop af
	sla a
	sla a
	ld c, a
	ld hl, wC439
	add hl, bc
	ld a, [hli]
	ld [wD906], a
	ld a, [hli]
	ld [wD905], a
	ld a, [hli]
	dec a
	ld [wD907], a
	ld a, [hli]
	ld [wD908], a
	ret

Call_14_6a09:
	ld hl, wD021
	ld de, wD041
	ld c, $12
	ld a, $40
Jump_14_6a13:
	ld [hli], a
	ld [de], a
	inc de
	dec c
	jr nz, Jump_14_6a13
	ret

Call_14_6a1a:
	ld hl, wD021
	ld de, Data_14_63d1
	ld c, $12
Jump_14_6a22:
	ld a, [de]
	ld [hli], a
	inc de
	dec c
	jr nz, Jump_14_6a22
	ld hl, wD041
	ld de, Data_14_63e5
	ld c, $12
Jump_14_6a30:
	ld a, [de]
	ld [hli], a
	inc de
	dec c
	jr nz, Jump_14_6a30
	ret
Jump_14_6a37:
	ld a, $90
	ld [wC178], a
	call Call_14_6930
	call Call_14_67d4
	ldh a, [hJoypadPressed]
	and $30
	jr z, Jump_14_6a8d
	ld b, $01
	bit 4, a
	jr nz, Jump_14_6a50
	dec b
	dec b
Jump_14_6a50:
	ld de, $0000
	ld a, $47
	ldh [hFFF2], a
Jump_14_6a57:
	ld a, [wD928]
	add a, b
	bit 7, a
	jr z, Jump_14_6a61
	ld a, $0d
Jump_14_6a61:
	cp $0e
	jr c, Jump_14_6a66
	xor a
Jump_14_6a66:
	ld [wD928], a
	ld e, a
	sla e
	sla e
	ld hl, wC43B
	add hl, de
	ld a, [hl]
	and a
	jr z, Jump_14_6a57
	ld a, [wD928]
	call Call_14_69e1
	call Call_14_614d
	call Call_14_624a
	call Call_14_6208
	call Call_14_6a09
	ld hl, hFFB6
	inc [hl]
	ret
Jump_14_6a8d:
	ldh a, [hJoypadPressed]
	bit 1, a
	jr z, Jump_14_6a98
	call Call_14_683c
	jr Jump_14_6aa7
Jump_14_6a98:
	bit 0, a
	jr z, Jump_14_6abe
	call Call_14_6a1a
	call Call_14_68eb
	ld a, $07
	ld [wC432], a
Jump_14_6aa7:
	ld a, [wD92D]
	ld [wD906], a
	ld a, [wD92E]
	ld [wD905], a
	ld a, [wD92F]
	ld [wD907], a
	ld a, $00
	ld a, [wD908]
Jump_14_6abe:
	ret

Call_14_6abf:
	ldh a, [hFFB6]
	rst $00
JumpTable_14_6ac2:
	dw Jump_14_6b76
	dw Jump_14_6ba1
	dw Jump_14_7123
	dw Jump_14_724f
	dw Jump_14_7123
	dw Jump_14_6ba1
	dw Jump_14_7213

Call_14_6ad0:
	ld a, $01
	ldh [rVBK], a
	ld a, $00
	ld bc, wD240
	ld de, $9800
	ld h, $14
	ld l, $23
	call Call_0fa6
	xor a
	ldh [rVBK], a
	ld a, $00
	ld bc, wD000
	ld de, $9800
	ld h, $14
	ld l, $23
	call Call_0fa6
	ret
Data_14_6af6:
	db $00, $00, $00, $00, $00, $00, $ff, $7f, $00, $00, $00, $00, $00, $00, $1f, $00
	db $00, $00, $00, $00, $00, $00, $e0, $03, $00, $00, $00, $00, $00, $00, $00, $7c
	db $9f, $63, $98, $3a, $d2, $25, $00, $00, $00, $00, $00, $00, $00, $00, $ff, $7f
	db $00, $00, $98, $3a, $d2, $25, $9f, $63, $ff, $7f, $d3, $04, $ff, $22, $00, $00
	db $00, $00, $ff, $7f, $ff, $7f, $ff, $7f, $ff, $7f, $ff, $7f, $ff, $7f, $ff, $7f
	db $ff, $7f, $ff, $7f, $ff, $7f, $ff, $7f, $9f, $63, $9f, $62, $ff, $10, $b5, $08
	db $3f, $2b, $ff, $7f, $ff, $7f, $ff, $7f, $ff, $7f, $ff, $7f, $ff, $7f, $ff, $7f
	db $e0, $7d, $ff, $7f, $bc, $02, $19, $00, $ff, $7f, $ff, $22, $d3, $04, $00, $00
Jump_14_6b76:
	ld a, $ff
	ld [wDE68], a
	call Call_1258
	xor a
	ldh [rIE], a
	ldh [hFF93], a
	call Call_128d
	ld hl, wD000
	ld bc, $0dff
	call ClearMemory
	ld a, $14
	rst $10
	dwb Call_07_56d9
	xor a
	ld [wC432], a
	ld [wC4EC], a
	call Call_14_6c52
	jr Jump_14_6ba9
Jump_14_6ba1:
	call Call_1258
	xor a
	ldh [rIE], a
	ldh [hFF93], a
Jump_14_6ba9:
	xor a
	ld [wC418], a
	ld [wC4EC], a
	call Call_14_4412
	ld a, $31
	ld bc, Call_14_4000
	ld de, $8000
	ld h, $14
	ld l, $7f
	call Call_0fa6
	ld a, $31
	ld bc, Data_14_4800
	ld de, $8800
	ld h, $14
	ld l, $7f
	call Call_0fa6
	ld a, $31
	ld bc, $5000
	ld de, $9000
	ld h, $14
	ld l, $7f
	call Call_0fa6
	ld a, $02
	ldh [rSVBK], a
	ld hl, $9000
	ld de, wD000
	ld bc, $0800
	call Call_1441
	ld hl, $8800
	ld bc, $0800
	call Call_1441
	xor a
	ldh [rSVBK], a
	call Call_14_6ef2
	call Call_14_6ad0
	ld hl, Data_14_6af6
	ld de, wDF80
	ld bc, $0080
	call Call_1441
	ld a, $01
	ldh [hFFC0], a
	call Call_0e29
	xor a
	ldh [hFFB8], a
	ldh [hFFB9], a
	ldh [hFFBA], a
	ldh [hFFBB], a
	ld [wD90C], a
	ld a, $02
	ld [wC0C1], a
	ld a, $01
	ld [wCDF3], a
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
	ld a, $14
	ld [wD92B], a
	xor a
	ld [wD92A], a

Call_14_6c52:
	ld hl, hFFB6
	inc [hl]
	ret
Data_14_6c57:
	db $f4, $f4, $f4, $f4, $f4, $00, $01, $02, $03, $04, $05, $06, $07, $08, $09, $f4
	db $f4, $f4, $f4, $f4
Data_14_6c6b:
	db $f4, $f4, $f4, $f4, $f4, $10, $11, $12, $13, $14, $15, $16, $17, $18, $19, $f4
	db $f4, $f4, $f4, $f4
Data_14_6c7f:
	db $00, $00, $00, $00, $00, $05, $05, $05, $05, $05, $05, $05, $05, $05, $05, $00
	db $00, $00, $00, $00
Data_14_6c93:
	db $33, $1d, $1d, $1d, $1d, $1d, $1d, $33, $f4, $f4, $f4, $f4, $f4, $f4, $f4, $f4
	db $f4, $f4, $f4, $f4
Data_14_6ca7:
	db $f5, $32, $22, $32, $45, $45, $f5, $20, $0f, $0f, $0f, $0f, $0f, $0f, $0f, $0f
	db $0f, $0f, $0f, $0f
Data_14_6cbb:
	db $22, $32, $45, $32, $32, $55, $24, $25, $21, $1f, $1f, $1f, $1f, $1f, $1f, $1f
	db $1f, $1f, $0e, $23
Data_14_6ccf:
	db $f5, $45, $1e, $45, $32, $22, $34, $35, $20, $1f, $1f, $1f, $1f, $1f, $1f, $1f
	db $1f, $21, $f5, $f5
Data_14_6ce3:
	db $26, $06, $06, $06, $06, $06, $06, $06, $00, $00, $00, $00, $00, $00, $00, $00
	db $00, $00, $00, $00
Data_14_6cf7:
	db $04, $24
	ds 18, $04
Data_14_6d0b:
	db $04, $44, $04, $64, $04, $04, $04, $04, $24, $04, $04, $04, $04, $04, $04, $04
	db $04, $04, $04, $04
Data_14_6d1f:
	db $04, $04, $04, $04, $64, $04, $04, $04, $04, $04, $04, $04, $04, $04, $04, $04
	db $04, $04, $04, $04

Call_14_6d33:
	ld c, $14
Jump_14_6d35:
	ld a, [de]
	ld [hli], a
	inc de
	dec c
	jr nz, Jump_14_6d35
	ret
Data_14_6d3c:
	db $00, $80, $00, $40, $00, $20, $00, $10, $00, $08, $00, $04, $00, $02, $00, $01
	db $80, $00, $40, $00

Call_14_6d50:
	push bc
	push de
	push hl
	ld de, hFF9F
	ld hl, wD962
	ld a, b
	and a
	jr z, Jump_14_6d81
	xor a
	ldh [rSVBK], a
	sla c
	ld b, $00
	ld hl, Data_14_6d3c
	add hl, bc
	ld a, [wD931]
	or [hl]
	ld [wD931], a
	inc hl
	ld a, [wD932]
	or [hl]
	ld [wD932], a
	ld a, $07
	ldh [rSVBK], a
	ld de, hFFA0
	ld hl, wD8B8
Jump_14_6d81:
	ld a, [de]
	ld c, a
	push bc
	push hl
	ld de, $000c
Jump_14_6d88:
	ld a, c
	and a
	jr z, Jump_14_6d90
	add hl, de
	dec c
	jr Jump_14_6d88
Jump_14_6d90:
	ldh a, [hFF97]
	ld e, a
	ldh a, [hFF98]
	ld d, a
	ld c, $0c
Jump_14_6d98:
	ld a, [hli]
	ld [de], a
	inc de
	dec c
	jr nz, Jump_14_6d98
	ld a, e
	ldh [hFF97], a
	ld a, d
	ldh [hFF98], a
	pop hl
	pop bc
	push bc
	push hl
	ld de, $0078
	add hl, de
	ld de, $0003
Jump_14_6daf:
	ld a, c
	and a
	jr z, Jump_14_6db7
	add hl, de
	dec c
	jr Jump_14_6daf
Jump_14_6db7:
	ldh a, [hFF99]
	ld e, a
	ldh a, [hFF9A]
	ld d, a
	ld a, [hli]
	ld [de], a
	inc de
	ld a, [hli]
	ld [de], a
	inc de
	ld a, [hli]
	ld [de], a
	inc de
	ld a, e
	ldh [hFF99], a
	ld a, d
	ldh [hFF9A], a
	pop hl
	pop bc
	push bc
	push hl
	ld de, $0096
	add hl, de
Jump_14_6dd4:
	ld a, c
	and a
	jr z, Jump_14_6ddc
	inc hl
	dec c
	jr Jump_14_6dd4
Jump_14_6ddc:
	ldh a, [hFF9B]
	ld e, a
	ldh a, [hFF9C]
	ld d, a
	ld a, [hli]
	ld [de], a
	inc de
	ld a, e
	ldh [hFF9B], a
	ld a, d
	ldh [hFF9C], a
	pop hl
	pop bc
	ld de, $00a0
	add hl, de
Jump_14_6df1:
	ld a, c
	and a
	jr z, Jump_14_6df9
	inc hl
	dec c
	jr Jump_14_6df1
Jump_14_6df9:
	ldh a, [hFF9D]
	ld e, a
	ldh a, [hFF9E]
	ld d, a
	ld a, [hli]
	ld [de], a
	inc de
	ld a, e
	ldh [hFF9D], a
	ld a, d
	ldh [hFF9E], a
	pop hl
	pop de
	pop bc
	ret
Data_14_6e0c:
	db $ec, $da, $ef, $de, $f4, $ed, $e1, $de, $ec, $de, $f4, $ec, $dc, $e8, $eb, $de
	db $ec, $fe

Call_14_6e1e:
	ld hl, $9c00
	ld a, $01
	ldh [rVBK], a
Jump_14_6e25:
	xor a
	ld [hli], a
	ld a, l
	and a
	jr nz, Jump_14_6e25
	xor a
	ldh [rVBK], a
	ld hl, $9c00
Jump_14_6e31:
	ld a, $f4
	ld [hli], a
	ld a, l
	and $7f
	jr nz, Jump_14_6e31
	ld c, $12
	ld de, Data_14_6e0c
	ld hl, $9c02
Jump_14_6e41:
	ld a, [de]
	ld [hli], a
	inc de
	dec c
	jr nz, Jump_14_6e41
	ld hl, $9c29
	ld a, $e7
	ld [hli], a
	ld a, $e8
	ld [hl], a
	ld hl, $9c49
	ld a, $f2
	ld [hli], a
	ld a, $de
	ld [hli], a
	ld a, $ec
	ld [hl], a
	ld a, $74
	ld [wC178], a
	ret

Call_14_6e62:
	call Call_14_6e1e
	ld hl, hFF97
	ld bc, wD800
	ld [hl], c
	inc hl
	ld [hl], b
	inc hl
	ld bc, wD878
	ld [hl], c
	inc hl
	ld [hl], b
	inc hl
	ld bc, wD896
	ld [hl], c
	inc hl
	ld [hl], b
	inc hl
	ld bc, wD8A0
	ld [hl], c
	inc hl
	ld [hl], b
	inc hl
	xor a
	ld [wD928], a
	dec a
	ld [hli], a
	ld [hl], a
	ld hl, wD9DC
	ld de, wD932
	ld c, $00
	ld a, $07
	ldh [rSVBK], a
Jump_14_6e97:
	ld b, $00
	ld a, [de]
	cp [hl]
	jr nz, Jump_14_6eb7
	dec de
	dec hl
	ld a, [de]
	cp [hl]
	jr nz, Jump_14_6ebb
	dec de
	dec hl
	ld a, [de]
	cp [hl]
	jr nz, Jump_14_6ec1
	ldh a, [hFF9F]
	inc a
	ldh [hFF9F], a
	inc de
	inc de
	inc hl
	inc hl
	inc hl
	inc hl
	inc hl
	jr Jump_14_6edb
Jump_14_6eb7:
	jr nc, Jump_14_6ed1
	jr Jump_14_6ec7
Jump_14_6ebb:
	inc de
	inc hl
	jr nc, Jump_14_6ed1
	jr Jump_14_6ec7
Jump_14_6ec1:
	inc de
	inc de
	inc hl
	inc hl
	jr nc, Jump_14_6ed1
Jump_14_6ec7:
	ldh a, [hFF9F]
	inc a
	ldh [hFF9F], a
	inc hl
	inc hl
	inc hl
	jr Jump_14_6edb
Jump_14_6ed1:
	ldh a, [hFFA0]
	inc a
	ldh [hFFA0], a
	inc de
	inc de
	inc de
	ld b, $01
Jump_14_6edb:
	call Call_14_6d50
	inc c
	ld a, c
	cp $0a
	jr nz, Jump_14_6e97
	xor a
	ldh [rSVBK], a
	ret
	db $c4, $c6, $70, $72, $74, $76, $78, $7a, $7c, $c2

Call_14_6ef2:
	ld bc, $0240
	ld hl, wD000
	ld de, wD240
Jump_14_6efb:
	ld a, $f4
	ld [hli], a
	xor a
	ld [de], a
	inc de
	dec bc
	ld a, b
	or c
	jr nz, Jump_14_6efb
	ld de, Data_14_6c57
	ld hl, wD020
	call Call_14_6d33
	ld de, Data_14_6c6b
	ld hl, wD040
	call Call_14_6d33
	ld de, Data_14_6c7f
	ld hl, wD260
	call Call_14_6d33
	ld de, Data_14_6c7f
	ld hl, wD280
	call Call_14_6d33
	ld de, Data_14_6c93
	ld hl, wD1C0
	call Call_14_6d33
	ld de, Data_14_6ca7
	ld hl, wD1E0
	call Call_14_6d33
	ld de, Data_14_6cbb
	ld hl, wD200
	call Call_14_6d33
	ld de, Data_14_6ccf
	ld hl, wD220
	call Call_14_6d33
	ld de, Data_14_6ce3
	ld hl, wD400
	call Call_14_6d33
	ld de, Data_14_6cf7
	ld hl, wD420
	call Call_14_6d33
	ld de, Data_14_6d0b
	ld hl, wD440
	call Call_14_6d33
	ld de, Data_14_6d1f
	ld hl, wD460
	call Call_14_6d33
	call Call_1558
	ld a, $14
	rst $10
	dwb Call_07_588c
	xor a
	ld [wD931], a
	ld [wD932], a
	ldh a, [hFFB6]
	cp $05
	call z, Call_14_6e62

Call_14_6f89:
	ld hl, wD080
	ld de, wD2C0
	xor a
	ldh [hFF9B], a
Jump_14_6f92:
	ldh a, [hFF9B]
	add a, $e8
	ld c, a
	ld a, $6e
	adc a, $00
	ld b, a
	ld a, [bc]
	ld [hli], a
	inc a
	ld [hli], a
	ldh a, [hFF9B]
	cp $03
	ld a, $00
	jr nc, Jump_14_6fa9
	inc a
Jump_14_6fa9:
	ld [de], a
	inc de
	ld [de], a
	inc de
	push hl
	push de
	call Call_14_7053
	ld de, wD922
	call Call_3dfb
	pop de
	pop hl
	call Call_14_70d3
	ld bc, wD916
	ld a, $06
	ldh [hFF9C], a
Jump_14_6fc4:
	ld a, [bc]
	and $03
	ld [de], a
	inc bc
	inc de
	ld a, [bc]
	ld [hli], a
	inc bc
	ldh a, [hFF9C]
	dec a
	ldh [hFF9C], a
	jr nz, Jump_14_6fc4
	inc hl
	inc de
	ld a, [wD925]
	swap a
	and $0f
	add a, $d1
	ld [hli], a
	inc de
	ld a, $f8
	ld [hli], a
	inc de
	ld a, [wD925]
	and $0f
	add a, $d1
	ld [hli], a
	inc de
	ld a, [wD926]
	and a
	jr z, Jump_14_6ffb
	push hl
	dec hl
	dec hl
	ld a, $cd
	ld [hl], a
	pop hl
Jump_14_6ffb:
	ld bc, $000c
	add hl, bc
	ld a, e
Data_14_7000:
	add a, c
	ld e, a
	ld a, d
	adc a, b
	ld d, a
	ldh a, [hFF9B]
	inc a
	ldh [hFF9B], a
	cp $0a
	jp nz, Jump_14_6f92
	ret

Call_14_7010:
	ld hl, rSVBK
Jump_14_7013:
	ld [hl], $07
	ld a, [bc]
	inc bc
	ld [hl], $00
	ld [de], a
	inc de
	ldh a, [hFF9C]
	dec a
	ldh [hFF9C], a
	jr nz, Jump_14_7013
	ret
Data_14_7023:
	db $00, $01, $02, $03, $10, $11, $12, $13, $20, $21, $22, $23, $30, $31, $32, $33
	db $40, $41, $42, $43, $50, $51, $52, $53, $60, $61, $62, $63, $70, $71, $72, $73
	db $80, $81, $82, $83, $90, $91, $92, $93, $a0, $a1, $a2, $a3, $b0, $b1, $b2, $b3

Call_14_7053:
	ldh a, [hFF9B]
	sla a
	sla a
	ld c, a
	sla a
	add a, c
	ld c, a
	ld b, $00
	ld hl, wD800
	add hl, bc
	ld c, l
	ld b, h
	ld de, wD916
	ld a, $0c
	ldh [hFF9C], a
	call Call_14_7010
	ldh a, [hFF9B]
	ld c, a
	sla a
	add a, c
	ld c, a
	ld b, $00
	ld hl, wD878
	add hl, bc
	ld c, l
	ld b, h
	ld de, wD922
	ld a, $03
	ldh [hFF9C], a
	call Call_14_7010
	ldh a, [hFF9B]
	ld c, a
	sla a
	add a, c
	ld c, a
	ld b, $00
	ld hl, wD878
	add hl, bc
	ld c, l
	ld b, h
	ld de, wD925
	ld a, $03
	ldh [hFF9C], a
	call Call_14_7010
	ldh a, [hFF9B]
	ld c, a
	ld b, $00
	ld hl, wD896
	add hl, bc
	ld e, l
	ld d, h
	ld hl, rSVBK
	ld [hl], $07
	ld a, [de]
	ld [hl], $00
	ld c, a
	ld hl, Data_14_7023
	add hl, bc
	ld a, [hl]
	ld [wD925], a
	ldh a, [hFF9B]
	ld c, a
	ld hl, wD8A0
	add hl, bc
	ld e, l
	ld d, h
	ld hl, rSVBK
	ld [hl], $07
	ld a, [de]
	ld [hl], $00
	ld [wD926], a
	ret

Call_14_70d3:
	ld a, $06
	ldh [hFF9F], a
	ld bc, wC34F
Jump_14_70da:
	ld a, [bc]
	ld [hli], a
	xor a
	ld [de], a
	inc de
	inc bc
	ldh a, [hFF9F]
	dec a
	ldh [hFF9F], a
	jr nz, Jump_14_70da
	ld a, $d0
	ld [hli], a
	xor a
	ld [de], a
	inc hl
	inc de
	inc de
	ret

Call_14_70f0:
	ld hl, wD92B
	dec [hl]
	ld a, [hl]
	and a
	jr nz, Jump_14_7103
	ld a, $1e
	ld [hl], a
	ld a, [wD92A]
	xor $01
	ld [wD92A], a
Jump_14_7103:
	ld a, [wD92A]
	and a
	ret nz
	ld hl, wC000
	ld a, $18
	ld [hli], a
	ld b, $23
	ld c, $08
	ldh a, [hFFB6]
	cp $02
	jr nz, Jump_14_711c
	ld b, $03
	ld c, $98
Jump_14_711c:
	ld a, c
	ld [hli], a
	ld a, $00
	ld [hli], a
	ld [hl], b
	ret
Jump_14_7123:
	call Call_14_70f0
	ldh a, [hJoypadPressed]
	bit 1, a
	jr z, Jump_14_713b
	ld a, $18
	ldh [hGameState], a
	xor a
	ldh [hFFB6], a
	ld [wC0C1], a
	ld a, $63
	ldh [hFFF2], a
	ret
Jump_14_713b:
	ldh a, [hFFB6]
	cp $02
	jr nz, Jump_14_716d
	ldh a, [hJoypadPressed]
	bit 0, a
	jr z, Jump_14_7163
	xor a
	ld [wC418], a
Jump_14_714b:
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
Jump_14_7163:
	ldh a, [hJoypadPressed]
	and $10
	jr z, Jump_14_7190
	ld a, $03
	jr Jump_14_7175
Jump_14_716d:
	ldh a, [hJoypadPressed]
	and $20
	jr z, Jump_14_7183
	ld a, $01
Jump_14_7175:
	ldh [hFFB6], a
	ld a, [wC432]
	xor $01
	ld [wC432], a
	ld a, $47
	ldh [hFFF2], a
Jump_14_7183:
	ldh a, [hJoypadPressed]
	bit 0, a
	jr z, Jump_14_7190
	ld a, $01
	ld [wC418], a
	jr Jump_14_714b
Jump_14_7190:
	ret

Call_14_7191:
	xor a
	ld c, a
	ld b, a
Jump_14_7194:
	ld hl, Data_14_6d3c
	add hl, bc
	add hl, bc
	ld a, [wD931]
	and [hl]
	jr nz, Jump_14_71a6
	inc hl
	ld a, [wD932]
	and [hl]
	jr z, Jump_14_71bc
Jump_14_71a6:
	ld d, $00
	ld a, c
	swap a
	sla a
	ld e, a
	rl d
	ld hl, wD080
	add hl, de
	ld a, $f4
	ld e, $20
Jump_14_71b8:
	ld [hli], a
	dec e
	jr nz, Jump_14_71b8
Jump_14_71bc:
	inc c
	ld a, c
	cp $0a
	jr nz, Jump_14_7194
	ret

Call_14_71c3:
	ld hl, wD92B
	dec [hl]
	ld a, [hl]
	and a
	ret nz
	ld a, $1e
	ld [hl], a
	ld a, [wD92A]
	xor $01
	ld [wD92A], a
	and a
	jr nz, Jump_14_71dd
	call Call_14_6f89
	jr Jump_14_71e0
Jump_14_71dd:
	call Call_14_7191
Jump_14_71e0:
	ld a, $01
	ld [wC423], a
	ld a, $00
	ld [wC425], a
	ld a, $d0
	ld [wC426], a
	ld a, $40
	ld [wC427], a
	ld a, $d2
	ld [wC428], a
	ret

Call_14_71fa:
	ld hl, wC000
	ld a, [wD928]
	sla a
	sla a
	sla a
	add a, $8c
	ld [hli], a
	ld a, $40
	ld [hli], a
	ld a, $b4
	ld [hli], a
	ld a, $04
	ld [hl], a
	ret
Jump_14_7213:
	call Call_14_71c3
	call Call_14_71fa
	ldh a, [hJoypadPressed]
	bit 1, a
	jr z, Jump_14_7225
	ld a, $63
	ldh [hFFF2], a
	jr Jump_14_724b
Jump_14_7225:
	and $c4
	jr z, Jump_14_7236
	ld a, $47
	ldh [hFFF2], a
	ld a, [wD928]
	xor $01
	ld [wD928], a
	ret
Jump_14_7236:
	ldh a, [hJoypadPressed]
	and $01
	ret z
	ld a, [wD928]
	and a
	jr z, Jump_14_724b
	ld a, $44
	ldh [hFFF2], a
	ld a, $14
	rst $10
	dwb Call_07_59ea
Jump_14_724b:
	xor a
	ldh [hFFB6], a
	ret
Jump_14_724f:
	call Call_1258
	xor a
	ldh [rIE], a
	ldh [hFF93], a
	ld a, $01
	ld [wC418], a
	ld [wC4EC], a
	call Call_14_4412
	ld a, $31
	ld bc, Call_14_4000
	ld de, $8000
	ld h, $14
	ld l, $7f
	call Call_0fa6
	ld a, $0e
	ld bc, Data_14_4800
	ld de, $8800
	ld h, $14
	ld l, $7f
	call Call_0fa6
	ld a, $0e
	ld bc, $5000
	ld de, $9000
	ld h, $14
	ld l, $7f
	call Call_0fa6
	ld a, $02
	ldh [rSVBK], a
	ld hl, $9000
	ld de, wD000
	ld bc, $0800
	call Call_1441
	ld hl, $8800
	ld bc, $0800
	call Call_1441
	xor a
	ldh [rSVBK], a
	ld a, $0e
	ld [wC415], a
	ld hl, Data_14_5800
	ld a, $14
	call Call_1570
	ld hl, wD014
	ld b, $12
	ld a, $f4
Jump_14_72bf:
	ld c, $0c
Jump_14_72c1:
	ld [hli], a
	dec c
	jr nz, Jump_14_72c1
	ld de, $0014
	add hl, de
	dec b
	jr nz, Jump_14_72bf
	call Call_14_7358
	call Call_14_6ad0
	ld a, $0e
	ld [wC415], a
	ld hl, $5ad0
	ld de, wDF80
	ld bc, $0038
	ld a, $14
	call Call_1432
	ld a, $01
	ldh [hFFC0], a
	call Call_0e29
	xor a
	ldh [hFFB9], a
	ldh [hFFBB], a
	ld a, $01
	ld [wC177], a
	ld a, $fc
	ldh [hFFB8], a
	ld a, $fe
	ldh [hFFBA], a
	call Call_14_741a
	ld a, $09
	ldh [rIE], a
	ldh [hFF93], a
	ldh a, [rLCDC]
	or $a0
	ldh [rLCDC], a
	jp Call_14_6c52
Data_14_7310:
	db $02, $00, $06, $00, $0a, $00, $0e, $00, $42, $00, $46, $00, $4a, $00, $4e, $00
	db $82, $00, $86, $00, $8a, $00, $8e, $00, $c2, $00, $c6, $00, $ca, $00, $ce, $00
	db $02, $01, $06, $01, $0a, $01, $0e, $01, $42, $01, $46, $01, $4a, $01, $4e, $01
	db $82, $01, $86, $01, $8a, $01, $8e, $01, $c2, $01, $c6, $01, $ca, $01, $ce, $01
	db $01, $02, $04, $08, $10, $20, $40, $80

Call_14_7358:
	xor a
	ld [wC163], a
Jump_14_735c:
	ld a, $14
	rst $10
	dwb Call_07_5b10
	ld a, [wC163]
	and $03
	ld c, a
	ld b, $00
	ld hl, wC18E
	add hl, bc
	ld a, [wC163]
	srl a
	srl a
	add a, $50
	ld e, a
	ld a, $73
	adc a, $00
	ld d, a
	ld a, [de]
	and [hl]
	jr z, Jump_14_73ff
	ld a, [wC163]
	sla a
	ld c, a
	ld b, $00
	ld hl, Data_14_7310
	add hl, bc
	ld a, [hli]
	add a, $40
	ld e, a
	ld a, [hld]
	adc a, $d2
	ld d, a
	ld a, [hli]
	add a, $00
	ld c, a
	ld a, [hl]
	adc a, $d0
	ld b, a
	ld hl, $0020
	add hl, bc
	ld a, [bc]
	sub $10
	ld [bc], a
	inc bc
	ld a, [bc]
	sub $10
	ld [bc], a
	inc bc
	ld a, [bc]
	sub $10
	ld [bc], a
	ld a, $04
	ld [de], a
	inc de
	ld [de], a
	inc de
	ld [de], a
	ld a, e
	add a, $1e
	ld e, a
	ld a, d
	adc a, $00
	ld d, a
	ld a, [wC189]
	cp $05
	jr nc, Jump_14_73ce
	ld a, $71
	ld [hli], a
	ld a, $04
	ld [de], a
	inc de
	jr Jump_14_73d5
Jump_14_73ce:
	ld a, $72
	ld [hli], a
	ld a, $06
	ld [de], a
	inc de
Jump_14_73d5:
	ld a, [wC18D]
	and a
	jr nz, Jump_14_73e4
	ld a, $71
	ld [hli], a
	ld a, $04
	ld [de], a
	inc de
	jr Jump_14_73eb
Jump_14_73e4:
	ld a, $62
	ld [hli], a
	ld a, $05
	ld [de], a
	inc de
Jump_14_73eb:
	ld a, [wC194]
	and a
	jr nz, Jump_14_73f9
	ld a, $71
	ld [hl], a
	ld a, $04
	ld [de], a
	jr Jump_14_73ff
Jump_14_73f9:
	ld a, $61
	ld [hli], a
	ld a, $04
	ld [de], a
Jump_14_73ff:
	ld a, [wC163]
	inc a
	and $1f
	ld [wC163], a
	jp nz, Jump_14_735c
	ld hl, wD20F
	ld a, $d0
	ld [hli], a
	ld [hli], a
	ld [hl], a
	ld a, $14
	rst $10
	dwb Call_07_5b10
	ret

Call_14_741a:
	call Call_14_7457
	ld de, wC1A1
	call Call_3dfb
	ld hl, wD20C
	ld de, wC34F
	ld b, $06
Jump_14_742b:
	ld a, [de]
	ld [hli], a
	inc de
	dec b
	jr nz, Jump_14_742b
	ld hl, wC425
	ld a, $00
	ld [hli], a
	ld a, $d0
	ld [hli], a
	ld bc, wD240
	ld a, c
	ld [hli], a
	ld a, b
	ld [hli], a
	ld a, $01
	ld [wC423], a
	ret
Data_14_7447:
	db $8b, $3f, $82, $26
Data_14_744b:
	db $ff, $07, $1f, $06
Data_14_744f:
	db $1f, $62, $5f, $18
Data_14_7453:
	db $0f, $7f, $2d, $7d

Call_14_7457:
	ld hl, wC1A1
	ld a, [hli]
	cp [hl]
	ret z
	ld hl, wC1A1
	xor a
	ld a, [hli]
	ld e, a
	ld a, [hli]
	ld d, a
	ld a, [hl]
	ld l, a
	xor a
	ld c, a
	ld b, a
Jump_14_746a:
	inc bc
	ld a, c
	cp $09
	jr nc, Jump_14_7479
	ld a, e
	sub $84
	ld e, a
	ld a, d
	sbc a, $03
	jr Jump_14_7480
Jump_14_7479:
	ld a, e
	sub $52
	ld e, a
	ld a, d
	sbc a, $03
Jump_14_7480:
	ld d, a
	jr nc, Jump_14_746a
	ld a, l
	and a
	jr z, Jump_14_748a
	dec l
	jr Jump_14_746a
Jump_14_748a:
	push bc
	ld hl, wD221
	srl c
	srl c
	srl c
	ld a, c
	and a
	jr z, Jump_14_749e
	ld a, $ab
Jump_14_749a:
	ld [hli], a
	dec c
	jr nz, Jump_14_749a
Jump_14_749e:
	pop bc
	ld e, c
	ld a, c
	and $07
	add a, $a3
	ld [hl], a
	ld hl, Data_14_7447
	ld a, e
	cp $2d
	jr c, Jump_14_74bf
	ld hl, Data_14_744b
	cp $5a
	jr c, Jump_14_74bf
	ld hl, Data_14_744f
	cp $87
	jr c, Jump_14_74bf
	ld hl, Data_14_7453
Jump_14_74bf:
	ld c, $04
	ld de, wDF8A
Jump_14_74c4:
	ld a, [hli]
	ld [de], a
	inc de
	dec c
	jr nz, Jump_14_74c4
	ld hl, wC1A3
	ld a, $01
	cp [hl]
	jr z, Jump_14_74d6
	jr c, Jump_14_74e8
	jr Jump_14_74f5
Jump_14_74d6:
	dec hl
	ld a, $c5
	cp [hl]
	jr z, Jump_14_74e0
	jr c, Jump_14_74e8
	jr Jump_14_74f5
Jump_14_74e0:
	dec hl
	ld a, $20
	cp [hl]
	jr z, Jump_14_74e8
	jr nc, Jump_14_74f5
Jump_14_74e8:
	ld hl, wD232
	ld a, $af
	ld [hl], a
	ld de, $0240
	add hl, de
	ld a, $06
	ld [hl], a
Jump_14_74f5:
	ld a, $01
	ldh [hFFC0], a
	ret
	ds 774, $00
Data_14_7800:
	ds 1024, $00
Data_14_7c00:
	ds 269, $00
Jump_14_7d0d:
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
Jump_14_7fff:
	nop
