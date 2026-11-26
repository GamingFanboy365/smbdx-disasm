; Disassembled from Super Mario Bros. Deluxe (USA, Europe)
SECTION "ROM Bank $06", ROMX[$4000], BANK[$06]


Func_06_4000:
	ld de, $0000
	ld a, e
	ld hl, wD12C
	add hl, bc
	ld [hl], a
Jump_06_4009:
	ld a, e
	cp c
	jr nc, Jump_06_4024
	ld hl, wD000
	add hl, de
	ld a, [hl]
	and a
	jr z, Jump_06_4024
	ld hl, wD00F
	add hl, de
	ld a, [hl]
	cp $38
	jr nz, Jump_06_4024
	ld hl, wD12C
	add hl, bc
	ld [hl], $01
Jump_06_4024:
	inc e
	ld a, e
	cp $0f
	jr nz, Jump_06_4009
	ld hl, wD096
	add hl, bc
	ld [hl], $20
	ld hl, wD11D
	add hl, bc
	ld [hl], $00
	ld a, [wC182]
	or $08
	ld [wC182], a
	ld a, [wC162]
	ld [wC186], a
	ret

Func_06_4045:
	ld hl, wD12C
	add hl, bc
	ld a, [hl]
	and a
	jr z, Jump_06_4096
	ld de, $0000
Jump_06_4050:
	ld a, e
	cp c
	jr nc, Jump_06_408f
	ld hl, wD000
	add hl, de
	ld a, [hl]
	and a
	jr z, Jump_06_408f
	ld hl, wD00F
	add hl, de
	ld a, [hl]
	cp $38
	jr nz, Jump_06_408f
	ld hl, wD02D
	add hl, de
	push hl
	ld hl, wD01E
	add hl, de
	ldh a, [hFFA7]
	sub [hl]
	pop hl
	ldh a, [hFFA8]
	sbc a, [hl]
	bit 7, a
	jr nz, Jump_06_408f
	ld a, $00
	ld hl, wD000
	add hl, de
	ld [hl], a
	ld hl, wD00F
	add hl, de
	ld [hl], a
	ld hl, wD000
	add hl, bc
	ld [hl], a
	ld hl, wD00F
	add hl, bc
	ld [hl], a
Jump_06_408f:
	inc e
	ld a, e
	cp $0f
	jr nz, Jump_06_4050
	ret
Jump_06_4096:
	ld hl, wD096
	add hl, bc
	ld a, [hl]
	dec [hl]
	and a
	jr nz, Jump_06_40d8
	ld [hl], $20
	ld de, $0000
	ld a, e
	ldh [hFFA5], a
Jump_06_40a7:
	ld hl, wD000
	add hl, de
	ld a, [hl]
	and a
	jr z, Jump_06_40c9
	ld hl, wD00F
	add hl, de
	ld a, [hl]
	cp $51
	jr z, Jump_06_40c4
	cp $05
	jr c, Jump_06_40c9
	cp $08
	jr c, Jump_06_40c4
	jr z, Jump_06_40c4
	jr Jump_06_40c9
Jump_06_40c4:
	ldh a, [hFFA5]
	inc a
	ldh [hFFA5], a
Jump_06_40c9:
	inc e
	ld a, e
	cp $0f
	jr nz, Jump_06_40a7
	ldh a, [hFFA5]
	cp $03
	jr nc, Jump_06_40d8
	call Call_06_40e9
Jump_06_40d8:
	ret
Data_06_40d9:
	db $70, $60, $c0, $80, $50, $90, $d0, $a0
Data_06_40e1:
	db $01, $02, $04, $08, $10, $20, $40, $80

Call_06_40e9:
	ld a, $05
	call Call_26be
	jp c, Jump_06_4196
	ldh a, [hFFB8]
	add a, $a0
	ldh [hFF97], a
	ldh a, [hFFB9]
	adc a, $00
	ld hl, wD02D
	add hl, de
	ld [hl], a
Data_06_4100:
	ld hl, wD01E
	add hl, de
	ldh a, [hFF97]
	ld [hl], a
	push de
	call Call_10e4
	ldh a, [hFFBC]
	ld e, a
Jump_06_410e:
	ld a, e
	inc a
	and $07
	ld e, a
	ld d, $00
	ld hl, Data_06_40e1
	add hl, de
	ld d, [hl]
	ld hl, wD11D
	add hl, bc
	ld a, [hl]
	and d
	jr nz, Jump_06_410e
	ld a, [hl]
	or d
	ld [hl], a
	cp $ff
	jr nz, Jump_06_412b
	ld [hl], $00
Jump_06_412b:
	ld d, $00
	ld hl, Data_06_40d9
	add hl, de
	ld a, [hl]
	pop de
	ld hl, wD03C
	add hl, de
	ld [hl], a
	ld hl, wD04B
	add hl, de
	ld [hl], $00
	push bc
	ld c, $00
	ld b, $00
	call Call_10e4
	ldh a, [hFFBC]
	cp $aa
	jr nc, Jump_06_414e
	ld c, $01
Jump_06_414e:
	ld a, [wC163]
	and $1c
	cp $04
	jr z, Jump_06_415c
	ld a, c
	cpl
	and $01
	ld c, a
Jump_06_415c:
	ld hl, wD0E1
	add hl, de
	ld [hl], c
	ld hl, wD00F
	add hl, de
	ld a, [hl]
	add a, c
	ld [hl], a
	ld hl, Data_06_4197
	add hl, bc
	ld a, [hl]
	pop bc
	ld hl, wD05A
	add hl, de
	ld [hl], a
	ld hl, wD069
	add hl, de
	ld [hl], $00
	ld a, e
	and $01
	ldh [hFFA6], a
	swap a
	ld hl, wD03C
	add hl, de
	add a, [hl]
	ld [hl], a
	ldh a, [hFFA6]
	sla a
	ld hl, wD00F
	add hl, de
	add a, [hl]
	ld [hl], a
	ld hl, wD12C
	add hl, de
	ld [hl], $ff
Jump_06_4196:
	ret
Data_06_4197:
	db $f8, $fc

Func_06_4199:
	call Call_25cb
	jp c, Jump_06_41a8
	call Call_1a3d
	call Call_1a79
	call Call_06_41ac
Jump_06_41a8:
	call Call_06_41b4
	ret

Call_06_41ac:
	ld hl, wD186
	add hl, bc
	ld a, [hl]
	rst $00
JumpTable_06_41b2:
	dw Jump_06_41bc

Call_06_41b4:
	ld hl, wD186
	add hl, bc
	ld a, [hl]
	rst $00
JumpTable_06_41ba:
	dw Jump_06_422a
Jump_06_41bc:
	call Call_2920
	jp c, Jump_06_4219
	call Call_1d21
	jr nc, Jump_06_41d3
	ldh a, [hFrameCounter]
	srl a
	jr nc, Jump_06_41d3
	ld a, $06
	rst $10
	dwb Call_0b_4074
Jump_06_41d3:
	ld hl, wD096
	add hl, bc
	ld a, [hl]
	dec a
	ld [hl], a
	bit 7, a
	jr z, Jump_06_41e9
	ld [hl], $07
	ld hl, wD177
	add hl, bc
	ld a, [hl]
	inc a
	and $01
	ld [hl], a
Jump_06_41e9:
	ld hl, wD00F
	add hl, bc
	ld a, [hl]
	cp $07
	jr c, Jump_06_4219
	ld hl, wD0A5
	add hl, bc
	dec [hl]
	ld a, [hl]
	bit 7, a
	jr z, Jump_06_4219
	ld [hl], $38
	ld hl, wD12C
	add hl, bc
	ld a, [hl]
	ld hl, wD069
	add hl, bc
	add a, [hl]
	ld [hl], a
	cp $fe
	jr nc, Jump_06_4219
	cp $03
	jr c, Jump_06_4219
	ld hl, wD12C
	add hl, bc
	ld a, [hl]
	cpl
	inc a
	ld [hl], a
Jump_06_4219:
	ret
Data_06_421a:
	db $4c, $26, $4a, $26, $4c, $26, $4e, $26, $4c, $27, $4a, $27, $4c, $27, $4e, $27
Jump_06_422a:
	ld hl, wD177
	add hl, bc
	ld a, [hl]
	ldh [hFF97], a
	ld hl, wD0E1
	add hl, bc
	ld a, [hl]
	ldh [hFF98], a
	ld hl, $0000
	ldh a, [hFF97]
	ld e, a
	sla e
	sla e
	ld d, $00
	add hl, de
	ldh a, [hFF98]
	ld e, a
	sla e
	sla e
	sla e
	add hl, de
	ld de, Data_06_421a
	add hl, de
	call Call_27bd
	ret
	db $c9

Func_06_4258:
	ld hl, wD069
	add hl, bc
	ld [hl], $c2
	ld hl, wD03C
	add hl, bc
	ld a, [hl]
	ld hl, wD1D1
	add hl, bc
	ld [hl], a
	ld hl, wD04B
	add hl, bc
	ld a, [hl]
	ld hl, wD1E0
	add hl, bc
	ld [hl], a
	ret

Func_06_4273:
	call Call_25cb
	jp c, Jump_06_4282
	call Call_1a3d
	call Call_1a79
	call Call_06_429b
Jump_06_4282:
	ld hl, wD096
	add hl, bc
	dec [hl]
	ld a, [hl]
	bit 7, a
	jr z, Jump_06_4297
	ld [hl], $08
	ld hl, wD177
	add hl, bc
	ld a, [hl]
	inc a
	and $01
	ld [hl], a
Jump_06_4297:
	call Call_06_42a5
	ret

Call_06_429b:
	ld hl, wD186
	add hl, bc
	ld a, [hl]
	rst $00
JumpTable_06_42a1:
	dw Jump_06_42af
	dw Jump_06_42e4

Call_06_42a5:
	ld hl, wD186
	add hl, bc
	ld a, [hl]
	rst $00
JumpTable_06_42ab:
	dw Jump_06_4324
	dw Jump_06_434b
Jump_06_42af:
	call Call_2920
	jp c, Jump_06_42e3
	call Call_1d21
	jr nc, Jump_06_42c6
	ldh a, [hFrameCounter]
	srl a
	jr nc, Jump_06_42c6
	ld a, $06
	rst $10
	dwb Call_0b_4074
Jump_06_42c6:
	ld hl, wD069
	add hl, bc
	inc [hl]
	ld hl, wD04B
	add hl, bc
	ld a, [hl]
	cp $01
	jr c, Jump_06_42e3
	ld hl, wD186
	add hl, bc
	inc [hl]
	call Call_10e4
	ldh a, [hFFBC]
	ld hl, wD0A5
	add hl, bc
	ld [hl], a
Jump_06_42e3:
	ret
Jump_06_42e4:
	ld hl, wD0A5
	add hl, bc
	dec [hl]
	jr nz, Jump_06_4313
	ld hl, wD186
	add hl, bc
	ld [hl], $00
	call Call_10e4
	ldh a, [hFFBC]
	and $0f
	add a, $c0
	ld hl, wD069
	add hl, bc
	ld [hl], a
	ld hl, wD1D1
	add hl, bc
	ld a, [hl]
	ld hl, wD03C
	add hl, bc
	ld [hl], a
	ld hl, wD1E0
	add hl, bc
	ld a, [hl]
	ld hl, wD04B
	add hl, bc
	ld [hl], a
Jump_06_4313:
	ret
Data_06_4314:
	db $1a, $06, $1b, $26, $1a, $05, $1b, $25, $1a, $46, $1b, $66, $1a, $45, $1b, $65
Jump_06_4324:
	ld hl, wD177
	add hl, bc
	ld a, [hl]
	ldh [hFF97], a
	ld hl, wD069
	add hl, bc
	ld a, [hl]
	ld hl, $0000
	bit 7, a
	jr nz, Jump_06_4339
	ld l, $08
Jump_06_4339:
	ldh a, [hFF97]
	ld e, a
	sla e
	sla e
	ld d, $00
	add hl, de
	ld de, Data_06_4314
	add hl, de
	call Call_27bd
	ret
Jump_06_434b:
	ret
	db $21, $2d, $d0, $09, $e5, $21, $1e, $d0, $09, $7e, $c6, $08, $77, $e1, $7e, $ce
	db $00, $77, $21, $3c, $d0, $09, $7e, $21, $b3, $d1, $09, $77, $c6, $18, $21, $d1
	db $d1, $09, $77, $21, $a5, $d0, $09, $3e, $10, $77, $c9, $cd, $cb, $25, $da, $d3
	db $43, $cd, $20, $29, $da, $d3, $43, $cd, $79, $1a, $21, $86, $d1, $09, $7e, $a7
	db $28, $2e, $cd, $21, $1d, $30, $29, $fa, $da, $c1, $21, $db, $c1, $b6, $20, $0e
	db $f0, $b7, $cb, $3f, $30, $1a, $3e, $06, $d7, $74, $40, $0b, $18

Func_06_43a9:
	ld [de], a
	ld a, $45
	ldh [hFFF2], a
	call Call_192c
	xor a
	ld hl, wD000
	add hl, bc
	ld [hl], a
	ld hl, wD00F
	add hl, bc
	ld [hl], a
	call Call_06_43d7
	ld hl, wD096
	add hl, bc
	ld a, [hl]
	dec [hl]
	and a
	jr nz, Jump_06_43d3
	ld [hl], $07
	ld hl, wD177
	add hl, bc
	ld a, [hl]
	inc a
	and $01
	ld [hl], a
Jump_06_43d3:
	call Call_06_4475
	ret

Call_06_43d7:
	ld hl, wD186
	add hl, bc
	ld a, [hl]
	rst $00
JumpTable_06_43dd:
	dw Jump_06_43e7
	dw Jump_06_43fd
	dw Jump_06_4422
	dw Jump_06_4438
	dw Jump_06_445d
Jump_06_43e7:
	ld hl, wD0A5
	add hl, bc
	ld a, [hl]
	dec [hl]
	and a
	jr nz, Jump_06_43fc
	ld hl, wD069
	add hl, bc
	ld a, $10
	ld [hl], a
	ld hl, wD186
	add hl, bc
	inc [hl]
Jump_06_43fc:
	ret
Jump_06_43fd:
	ld hl, wD03C
	add hl, bc
	ld a, [hl]
	ld hl, wD1D1
	add hl, bc
	cp [hl]
	jr c, Jump_06_4421
	ld a, [hl]
	ld hl, wD03C
	add hl, bc
	ld [hl], a
	ld hl, wD069
	add hl, bc
	ld [hl], $00
	ld hl, wD186
	add hl, bc
	inc [hl]
	ld hl, wD0A5
	add hl, bc
	ld a, $20
	ld [hl], a
Jump_06_4421:
	ret
Jump_06_4422:
	ld hl, wD0A5
	add hl, bc
	ld a, [hl]
	dec [hl]
	and a
	jr nz, Jump_06_4437
	ld hl, wD069
	add hl, bc
	ld a, $f0
	ld [hl], a
	ld hl, wD186
	add hl, bc
	inc [hl]
Jump_06_4437:
	ret
Jump_06_4438:
	ld hl, wD03C
	add hl, bc
	ld a, [hl]
	ld hl, wD1B3
	add hl, bc
	cp [hl]
	jr nc, Jump_06_445c
	ld a, [hl]
	ld hl, wD03C
	add hl, bc
	ld [hl], a
	ld a, $00
	ld hl, wD069
	add hl, bc
	ld [hl], a
	ld hl, wD186
	add hl, bc
	ld [hl], a
	ld hl, wD0A5
	add hl, bc
	ld [hl], $20
Jump_06_445c:
	ret
Jump_06_445d:
	call Call_29ef
	ret
Data_06_4461:
	db $7e, $c6, $7e, $e6, $7c, $c6, $7c, $e6, $7e, $46, $7e, $66, $7c, $46, $7c, $66
Data_06_4471:
	db $22, $c6, $22, $e6

Call_06_4475:
	ld hl, wD186
	add hl, bc
	ld a, [hl]
	and a
	jr z, Jump_06_44b5
	ld hl, Data_06_4471
	call Call_27bd
	ld hl, wD03C
	add hl, bc
	ld a, [hl]
	push hl
	push af
	add a, $10
	ld [hl], a
	ld hl, wD177
	add hl, bc
	ld a, [hl]
	sla a
	sla a
	ld e, a
	ld d, $00
	ld hl, wD1D1
	add hl, bc
	ld a, [hl]
	add a, $08
	ld hl, wD1D1
	add hl, bc
	sub [hl]
	jr nc, Jump_06_44ab
	ld a, e
	add a, $08
	ld e, a
Jump_06_44ab:
	ld hl, Data_06_4461
	add hl, de
	call Call_27bd
	pop af
	pop hl
	ld [hl], a
Jump_06_44b5:
	ret
	ds 16, $00
	db $fa, $83, $c2, $a7, $20, $53, $fa, $63, $c1, $fe, $1f, $28, $19, $21, $1e, $d0
	db $09, $7e, $c6, $04, $77, $f5, $21, $4b, $d0, $09, $f1, $7e, $ce, $00, $77, $21
	db $96, $d0, $09, $36, $0a, $c9, $21, $1e, $d0, $09, $fa, $65, $c2, $c6, $20, $77
	db $f5, $21, $2d, $d0, $09, $f1, $fa, $67, $c2, $ce, $00, $77, $21, $b3, $d1, $09
	db $fa, $65, $c2, $c6, $10, $77, $f5, $21, $c2, $d1, $09, $f1, $fa, $67, $c2, $ce
	db $00, $77, $21, $96, $d0, $09, $36, $17, $c9, $fa, $63, $c1, $e6, $fc, $cb, $3f
	db $5f, $16, $00, $21, $b6, $44, $19, $2a, $5f, $56, $21, $2d, $d0, $09, $e5, $21
	db $1e, $d0, $09, $7b, $86, $77, $e1, $7a, $8e, $77, $c9
Data_06_4541:
	db $1a, $0e, $1a, $2e, $1c, $0e, $1c, $2e, $6c, $0e, $6c, $2e, $6e, $0e, $6e, $2e
	db $64, $0e, $66, $0e, $68, $0e, $68, $2e
Data_06_4559:
	db $86, $00, $86, $00, $86, $00, $86, $00, $8c, $01, $8c, $01

Func_06_4565:
	ld a, [wC283]
	and a
	jr nz, Jump_06_45be
	ld a, [wC163]
	cp $1f
	jp z, Jump_06_4662
	ldh a, [hGameState]
	cp $3a
	jp z, Jump_06_4662
	ld de, $0000
	ld a, [wC1D3]
	cp $06
	jr c, Jump_06_458e
	call Call_06_4618
	ld d, $00
	ldh a, [hFrameCounter]
	and $08
	ld e, a
Jump_06_458e:
	push de
	ld hl, Data_06_4541
	add hl, de
	call Call_27bd
	pop de
	ld hl, wD03C
	add hl, bc
	ld a, [hl]
	add a, $10
	ldh [hFF97], a
	ld a, $00
	ldh [hFF9B], a
	ld hl, wD01E
	add hl, bc
	ld a, [hl]
	ldh [hFF98], a
	ld hl, wD02D
	add hl, bc
	ld a, [hl]
	ldh [hFF99], a
	ld a, $04
	add a, e
	ld e, a
	ld hl, Data_06_4541
	add hl, de
	call Call_2769
	ret
Jump_06_45be:
	ldh a, [hFFC1]
	push af
	xor a
	ldh [hFFC1], a
	ld hl, Data_06_4559
	call Call_27bd
	ld hl, wD03C
	add hl, bc
	ld a, [hl]
	add a, $0f
	ldh [hFF97], a
	ld a, $00
	ldh [hFF9B], a
	ld hl, wD01E
	add hl, bc
	ld a, [hl]
	ldh [hFF98], a
	ld hl, wD02D
	add hl, bc
	ld a, [hl]
	ldh [hFF99], a
	ld de, $0004
	ld hl, Data_06_4559
	add hl, de
	call Call_2769
	ld hl, wD03C
	add hl, bc
	ld a, [hl]
	add a, $1f
	ldh [hFF97], a
	ld a, $00
	ldh [hFF9B], a
	ld hl, wD01E
	add hl, bc
	ld a, [hl]
	ldh [hFF98], a
	ld hl, wD02D
	add hl, bc
	ld a, [hl]
	ldh [hFF99], a
	ld de, $0008
	ld hl, Data_06_4559
	add hl, de
	call Call_2769
	pop af
	ldh [hFFC1], a
	ret

Call_06_4618:
	ld hl, wD186
	add hl, bc
	ld a, [hl]
	rst $00
JumpTable_06_461e:
	dw Jump_06_4622
	dw Jump_06_4634
Jump_06_4622:
	ld hl, wD096
	add hl, bc
	dec [hl]
	ret nz
	ld hl, wD069
	add hl, bc
	ld [hl], $d0
	ld hl, wD186
	add hl, bc
	inc [hl]
	ret
Jump_06_4634:
	call Call_1a79
	ld hl, wD03C
	add hl, bc
	ld a, [hl]
	cp $d0
	jr c, Jump_06_464c
	ld [hl], $d0
	call Call_06_4655
	ld hl, wD186
	add hl, bc
	ld [hl], $00
	ret
Jump_06_464c:
	ld hl, wD069
	add hl, bc
	ld a, [hl]
	add a, $03
	ld [hl], a
	ret

Call_06_4655:
	call Call_10e4
	and $1f
	ld hl, wD096
	add hl, bc
	add a, $20
	ld [hl], a
	ret
Jump_06_4662:
	call Call_1a3d
	call Call_06_466c
	call Call_06_47ba
	ret

Call_06_466c:
	ld hl, wD186
	add hl, bc
	ld a, [hl]
	rst $00
JumpTable_06_4672:
	dw Jump_06_467e
	dw Jump_06_4694
	dw Jump_06_46b6
	dw Jump_06_46ca
	dw Jump_06_472e
	dw Jump_06_4769
Jump_06_467e:
	ld a, [wC1D3]
	cp $06
	ret c
	ld hl, wD096
	add hl, bc
	dec [hl]
	ret nz
	ld [hl], $c0
Jump_06_468c:
	ld hl, wD186
	add hl, bc
	inc [hl]
	ret
Data_06_4692:
	db $00, $01
Jump_06_4694:
	ld hl, wD096
	add hl, bc
	dec [hl]
	jr nz, Jump_06_469f
	ld [hl], $10
	jr Jump_06_468c
Jump_06_469f:
	ld a, [hl]
	and $08
	srl a
	srl a
	srl a
	ld e, a
	ld d, $00
	ld hl, Data_06_4692
	add hl, de
	ld a, [hl]
	ld hl, wD177
	add hl, bc
	ld [hl], a
	ret
Jump_06_46b6:
	ld hl, wD096
	add hl, bc
	dec [hl]
	ret nz
	ld [hl], $0a
	ld hl, wD05A
	add hl, bc
	ld [hl], $f6
	jr Jump_06_468c
Data_06_46c6:
	db $00, $06, $00, $07
Jump_06_46ca:
	ld hl, wD1C2
	add hl, bc
	ld e, [hl]
	ld hl, wD02D
	add hl, bc
	ld a, [hl]
	cp e
	jr nz, Jump_06_4709
	ld hl, wD1B3
	add hl, bc
	ld e, [hl]
	ld hl, wD01E
	add hl, bc
	ld a, [hl]
	cp e
	jr nc, Jump_06_4709
	xor a
	ld hl, wD05A
	add hl, bc
	ld [hl], a
	ld hl, wD0D2
	add hl, bc
	ld [hl], a
	ld hl, Data_06_4728
	ld a, [wC1C5]
	and a
	jr z, Jump_06_46fb
	ld hl, Data_06_472b
Jump_06_46fb:
	ld a, [hl]
	ld hl, wD177
	add hl, bc
	ld [hl], a
	ld hl, wD096
	add hl, bc
	ld [hl], $28
	jr Jump_06_468c
Jump_06_4709:
	ld hl, wD096
	add hl, bc
	dec [hl]
	ret nz
	ld [hl], $0a
	ld hl, wD0D2
	add hl, bc
	ld a, [hl]
	inc a
	and $03
	ld [hl], a
	ld e, a
	ld d, $00
	ld hl, Data_06_46c6
	add hl, de
	ld a, [hl]
	ld hl, wD177
	add hl, bc
	ld [hl], a
	ret
Data_06_4728:
	db $00, $04, $05
Data_06_472b:
	db $00, $02, $03
Jump_06_472e:
	ld hl, wD096
	add hl, bc
	dec [hl]
	ret nz
	ld [hl], $28
	ld hl, wD0D2
	add hl, bc
	inc [hl]
	ld a, [hl]
	push af
	cp $02
	jr nz, Jump_06_4744
	call Call_06_482c
Jump_06_4744:
	pop af
	cp $03
	jr z, Jump_06_4760
	ld e, a
	ld d, $00
	ld hl, Data_06_4728
	ld a, [wC1C5]
	and a
	jr z, Jump_06_4758
	ld hl, Data_06_472b
Jump_06_4758:
	add hl, de
	ld a, [hl]
	ld hl, wD177
	add hl, bc
	ld [hl], a
	ret
Jump_06_4760:
	ld hl, wD177
	add hl, bc
	ld [hl], $00
	jp Jump_06_468c
Jump_06_4769:
	ret
Data_06_476a:
	db $64, $0e, $66, $0e, $54, $0e, $6a, $0e, $54, $0e, $6a, $0e, $54, $0e, $6a, $0e
	db $54, $0e, $6a, $0e, $54, $0e, $6a, $0e, $64, $0e, $66, $0e, $64, $0e, $66, $0e
Data_06_478a:
	db $68, $0e, $68, $2e, $68, $0e, $68, $2e, $cc, $0e, $ce, $0e, $cc, $0e, $ce, $0e
	db $c8, $0e, $ca, $0e, $c8, $0e, $ca, $0e, $bc, $0e, $be, $0e, $be, $2e, $bc, $2e
Data_06_47aa:
	db $00, $00, $00, $01, $00, $01, $00, $00
Data_06_47b2:
	db $08, $08, $01, $01, $0a, $0a, $08, $08

Call_06_47ba:
	ld hl, wD177
	add hl, bc
	ld a, [hl]
	ld e, a
	ld d, $00
	push de
	ld hl, Data_06_47b2
	add hl, de
	ld e, [hl]
	ld hl, wD03C
	add hl, bc
	ld a, [hl]
	add a, e
	ldh [hFF97], a
	ld [wD2E4], a
	xor a
	ldh [hFF9B], a
	pop de
	ld hl, Data_06_47aa
	add hl, de
	ld e, [hl]
	ld hl, wD01E
	add hl, bc
	ld a, [hl]
	sub e
	ldh [hFF98], a
	ld [wD2E5], a
	push af
	ld hl, wD02D
	add hl, bc
	pop af
	ld a, [hl]
	sbc a, $00
	ldh [hFF99], a
	ld [wD2E6], a
	ld hl, wD177
	add hl, bc
	ld a, [hl]
	sla a
	sla a
	ld e, a
	ld d, $00
	push de
	ld hl, Data_06_476a
	add hl, de
	call Call_2769
	ld a, [wD2E4]
	add a, $10
	ldh [hFF97], a
	xor a
	ldh [hFF9B], a
	ld hl, wD01E
	add hl, bc
	ld a, [hl]
	ldh [hFF98], a
	ld hl, wD02D
	add hl, bc
	ld a, [hl]
	ldh [hFF99], a
	pop de
	ld hl, Data_06_478a
	add hl, de
	call Call_2769
	ret
Data_06_482a:
	db $d4, $cc

Call_06_482c:
	ld a, $48
	call Call_26be
	ret c
	ld hl, Data_06_482a
	ld a, [wC1C5]
	and a
	jr z, Jump_06_483c
	inc hl
Jump_06_483c:
	ld a, [hl]
	ld hl, wD03C
	add hl, de
	ld [hl], a
	ld hl, wD04B
	add hl, de
	ld [hl], $00
	ldh a, [hFFA7]
	add a, $0a
	push af
	ld hl, wD01E
	add hl, de
	ld [hl], a
	ld hl, wD1B3
	add hl, de
	ld [hl], a
	ld hl, hFFA8
	pop af
	ld a, [hl]
	adc a, $00
	ld hl, wD02D
	add hl, de
	ld [hl], a
	ld hl, wD1C2
	add hl, bc
	ld [hl], a
	ld hl, wD069
	add hl, de
	ld [hl], $fe
	ld hl, wD11D
	add hl, de
	ld [hl], $04
	ld hl, wD096
	add hl, de
	ld [hl], $78
	ret

Func_06_487b:
	call Call_1a3d
	call Call_1a79
	call Call_06_4888
	call Call_06_48d8
	ret

Call_06_4888:
	ld hl, wD096
	add hl, bc
	dec [hl]
	jr nz, Jump_06_4897
	call Call_29ef
	ld hl, wC1D3
	inc [hl]
	ret
Jump_06_4897:
	ld hl, wD11D
	add hl, bc
	ld a, [hl]
	bit 7, a
	jr nz, Jump_06_48b2
	ld hl, wD1B3
	add hl, bc
	ld a, [hl]
	add a, $04
	ld e, a
	ld hl, wD01E
	add hl, bc
	ld a, [hl]
	cp e
	jr c, Jump_06_48cb
	jr Jump_06_48c2
Jump_06_48b2:
	ld hl, wD1B3
	add hl, bc
	ld a, [hl]
	sub $03
	ld e, a
	ld hl, wD01E
	add hl, bc
	ld a, [hl]
	cp e
	jr nc, Jump_06_48cb
Jump_06_48c2:
	ld hl, wD11D
	add hl, bc
	ld a, [hl]
	xor $ff
	inc a
	ld [hl], a
Jump_06_48cb:
	ld hl, wD11D
	add hl, bc
	ld a, [hl]
	ld hl, wD05A
	add hl, bc
	ld [hl], a
	ret
Data_06_48d6:
	db $24, $06

Call_06_48d8:
	ld hl, wD03C
	add hl, bc
	ld a, [hl]
	ldh [hFF97], a
	ld hl, wD01E
	add hl, bc
	ld a, [hl]
	ldh [hFF98], a
	ld hl, wD02D
	add hl, bc
	ld a, [hl]
	ldh [hFF99], a
	ld hl, Data_06_48d6
	call Call_2861
	ret

Func_06_48f4:
	xor a
	ldh [hFF98], a
	ld de, $000e
Jump_06_48fa:
	ld hl, wD00F
	add hl, de
	ld a, [hl]
	and a
	jr z, Jump_06_4912
	cp $1e
	jr z, Jump_06_4912
	cp $49
	jr c, Jump_06_490e
	cp $4d
	jr c, Jump_06_4912
Jump_06_490e:
	ld hl, hFF98
	inc [hl]
Jump_06_4912:
	dec e
	jr nz, Jump_06_48fa
	ld hl, hFF98
	ld a, [hl]
	cp $05
	ret nc
	ld a, $05
	sub [hl]
	ld [hl], a
	ld hl, wD00F
	add hl, bc
	ld a, [hl]
	sub $49
	ld e, a
	and $01
	add a, $03
	ldh [hFF97], a
	ld a, e
	and $02
	srl a
	or $02
	ld e, a
	ld hl, hFF98
	ld a, [hl]
	sub e
	jr nc, Jump_06_493e
	ld e, [hl]
Jump_06_493e:
	ld d, $00
Jump_06_4940:
	push de
	ldh a, [hFF97]
	call Call_26be
	jr c, Jump_06_499a
	push bc
	push de
	ld b, d
	ld c, e
	ld hl, wD00F
	add hl, bc
	ld a, [hl]
	cp $03
	jr nz, Jump_06_495d
	ld a, $06
	rst $10
	dwb Call_02_4e89
	jr Jump_06_4963
Jump_06_495d:
	ld a, $06
	rst $10
	dwb Call_02_5754
Jump_06_4963:
	pop de
	pop bc
	ld hl, wD02D
	add hl, bc
	ld a, [hl]
	ld hl, wD02D
	add hl, de
	ld [hl], a
	ld hl, wD01E
	add hl, bc
	ld a, [hl]
	ld hl, wD01E
	add hl, de
	ld [hl], a
	add a, $18
	push af
	ld hl, wD01E
	add hl, bc
	ld [hl], a
	ld hl, wD02D
	add hl, bc
	pop af
	ld a, [hl]
	adc a, $00
	ld [hl], a
	ld hl, wD03C
	add hl, bc
	ld a, [hl]
	ld hl, wD03C
	add hl, de
	ld [hl], a
	pop de
	dec e
	jr nz, Jump_06_4940
	jr Jump_06_499b
Jump_06_499a:
	pop de
Jump_06_499b:
	call Call_29ef
	ret

Call_06_499f:
	ld a, $0a
	call Call_26be
	jr c, Jump_06_49db
	ldh a, [hFFA7]
	add a, $f0
	ldh [hFF97], a
	ldh a, [hFFA8]
	adc a, $ff
	ldh [hFF98], a
	ldh a, [hFFA9]
	add a, $d8
	ldh [hFF99], a
	ld hl, wD01E
	add hl, de
	ldh a, [hFF97]
	ld [hl], a
	ld hl, wD02D
	add hl, de
	ldh a, [hFF98]
	ld [hl], a
	ld hl, wD03C
	add hl, de
	ldh a, [hFF99]
	ld [hl], a
	add a, $e8
	ld hl, wD1D1
	add hl, de
	ld [hl], a
	ld hl, wD069
	add hl, de
	ld a, $f8
	ld [hl], a
Jump_06_49db:
	rst $18
Data_06_49dc:
	db $30, $86, $32, $86

Func_06_49e0:
	call Call_06_49ea
	ld hl, Data_06_49dc
	call Call_27bd
	ret

Call_06_49ea:
	ld hl, wD186
	add hl, bc
	ld a, [hl]
	rst $00
JumpTable_06_49f0:
	dw Jump_06_49f4
	dw Func_06_4000
Jump_06_49f4:
	call Call_1a79
	ld hl, wD03C
	add hl, bc
	ld a, [hl]
	ld d, h
	ld e, l
	ld hl, wD1D1
	add hl, bc
	cp [hl]
	jr nc, Jump_06_4a0e
	ld a, [hl]
	ld h, d
	ld l, e
	ld [hl], a
	ld hl, wD186
	add hl, bc
	inc [hl]
Jump_06_4a0e:
	ret

Call_06_4a0f:
	push bc
	ld a, $21
	call Call_26be
	jr c, Jump_06_4a36
	ld hl, wD01E
	add hl, de
	ldh a, [hFF97]
	ld [hl], a
	ld hl, wD02D
	add hl, de
	ldh a, [hFF98]
	ld [hl], a
	ld hl, wD03C
	add hl, de
	ldh a, [hFF99]
	ld [hl], a
	ld hl, wD096
	add hl, de
	ld [hl], $04
	ld a, $4b
	ldh [hFFF2], a
Jump_06_4a36:
	pop bc
	rst $18
Data_06_4a38:
	db $20, $06, $20, $26, $1e, $06, $1e, $26, $1c, $06, $1c, $26

Func_06_4a44:
	ld hl, wD096
	add hl, bc
	dec [hl]
	ld a, [hl]
	and a
	jr nz, Jump_06_4a66
	ld [hl], $04
	ld hl, wD177
	add hl, bc
	inc [hl]
	ld a, [hl]
	cp $03
	jr nz, Jump_06_4a66
	ld a, $00
	ld hl, wD000
	add hl, bc
	ld [hl], a
	ld hl, wD00F
	add hl, bc
	ld [hl], a
	ret
Jump_06_4a66:
	ld hl, wD177
	add hl, bc
	ld e, [hl]
	ld d, $00
	sla e
	sla e
	ld hl, Data_06_4a38
	add hl, de
	call Call_27bd
	ret
Data_06_4a79:
	db $9a, $a8, $05, $00, $de, $00, $eb, $00, $eb, $00, $e8, $00, $eb, $9a, $ea, $02
	db $00, $f4, $00, $f4, $9b, $28, $04, $00, $e6, $00, $e8, $00, $dd, $00, $de, $9b
	db $6a, $02, $00, $f4, $00, $f4, $00

Call_06_4aa0:
	call DisableLCD
	ld a, $00
	ldh [rIE], a
	ldh [hFF93], a
	ld a, $01
	ld b, $06
	call Call_39f5
	call Call_128d
	ld a, $00
	ldh [hFFB8], a
	ldh [hFFB9], a
	ldh [hFFBB], a
	ld a, $70
	ldh [hFFBA], a
	call Call_06_4ad1
	ld a, $01
	ldh [rIE], a
	ldh [hFF93], a
	ld a, $87
	ldh [rLCDC], a
	ld hl, hGameState
	inc [hl]
	ret

Call_06_4ad1:
	ld a, $00
	ld hl, wDF80
	ld [hli], a
	ld [hl], a
	inc a
	ldh [hFFC0], a
	ld de, wDF01
	ld hl, Data_06_4a79
	ld bc, $0027
	call Call_1441
	ld a, [wDA70]
	cp $01
	jp nz, Jump_06_4af8
	ld a, [wDA68]
	inc a
	add a, $10
	ld [wDA70], a
Jump_06_4af8:
	ld a, [wDA70]
	ld b, a
	and $f0
	swap a
	add a, $d0
	ld hl, wDF12
	ld [hli], a
	ld a, b
	and $0f
	add a, $d0
	inc hl
	ld [hl], a
	ld a, [wDA71]
	ld b, a
	and $f0
	swap a
	add a, $d0
	ld hl, wDF24
	ld [hli], a
	ld a, b
	and $0f
	add a, $d0
	inc hl
	ld [hl], a
	ld a, $06
	call Call_1480
	ret

Call_06_4b28:
	ldh a, [hJoypadPressed]
	and $08
	jr z, Jump_06_4b32
	ld a, $27
	ldh [hGameState], a
Jump_06_4b32:
	ret

Call_06_4b33:
	ld a, $01
	ldh [rSB], a
	ld a, $00
	ldh [rSC], a
	ld [wDA6E], a
	ld a, $60
	ldh [rTMA], a
	ldh [rTIMA], a
	ld a, $02
	ldh [rTAC], a
	ld a, $06
	ld [wDA67], a
	xor a
	ld [wDA69], a
	ld [wDA6A], a
	ld [wDA6B], a
	ld [wDA6C], a
	ld [wDA6D], a
	ld [wDA68], a
	ld [wDA6F], a
	ld [wDA70], a
	ld [wDA71], a
	ld [wDA73], a
	ld [wDA79], a
	ld [wDA7A], a
	ld [wDA7B], a
	ld [wDA7C], a
	ld [wDA7D], a
	ld hl, wD977
	ld b, $f0
	xor a
Jump_06_4b81:
	ld [hli], a
	dec b
	jp nz, Jump_06_4b81
	ret

Call_06_4b87:
	ld a, [wDA79]
	inc a
	ld [wDA79], a
	ld a, [wDA70]
	and a
	jp nz, Jump_06_4c2f
	ld b, $01
	ld a, [wDA7A]
	add a, b
	ld [wDA7A], a
	ld b, $00
	ld a, [wDA7B]
	adc a, b
	ld [wDA7B], a
	ld a, [wDA7C]
	adc a, b
	ld [wDA7C], a
	ld a, [wDA7D]
	adc a, b
	ld [wDA7D], a
	ld hl, wD978
	ld a, [wDA79]
	ld [hli], a
	ldh a, [hJoypadHeld]
	ld [hli], a
	ld a, [wC535]
	ld [hli], a
	ld a, [wC536]
	ld [hl], a
	ld hl, wD9A8
	ld de, wDA38
	ld a, [hli]
	ld [de], a
	inc de
	ld a, [hli]
	ld [de], a
	inc de
	ld a, [hli]
	ld [de], a
	inc de
	ld a, [hl]
	ld [de], a
	ld hl, wDA08
	ld de, wD9D8
	ld a, [hli]
	ld [de], a
	inc de
	ld a, [hl]
	ld [de], a
	ld hl, wDA08
	ld a, [wDA79]
	ld [hli], a
	ldh a, [hJoypadHeld]
	ld [hl], a
	ld hl, wDA39
	ld a, [hl]
	cp $ff
	jp z, Jump_06_4c2a
	ldh a, [hGameState]
	cp $26
	jp z, Jump_06_4c05
	cp $28
	jp z, Jump_06_4c05
	jp Jump_06_4c0f
Jump_06_4c05:
	ldh a, [hJoypadPressed]
	ld [wD979], a
	ldh a, [hJoypadPressed]
	ld [wDA09], a
Jump_06_4c0f:
	ld a, [wDA6A]
	and a
	jp z, Jump_06_4c21
	ld a, $60
	ldh [rTIMA], a
	ld a, $06
	ldh [rTAC], a
	jp Jump_06_4c65
Jump_06_4c21:
	ldh a, [rIE]
	or $0c
	ldh [rIE], a
	jp Jump_06_4c65
Jump_06_4c2a:
	ld b, $05
	call Call_06_5156
Jump_06_4c2f:
	ldh a, [hGameState]
	cp $26
	jp z, Jump_06_4c3e
	cp $28
	jp z, Jump_06_4c3e
	jp Jump_06_4c56
Jump_06_4c3e:
	ldh a, [hJoypadPressed]
	ld hl, wD9D9
	ld [hl], a
	xor a
	ld hl, wD9A8
	ld [hli], a
	ld [hli], a
	ld [hli], a
	ld [hl], a
	ld hl, wDA38
	ld [hli], a
	ld [hli], a
	ld [hli], a
	ld [hl], a
	jp Jump_06_4c65
Jump_06_4c56:
	ldh a, [hJoypadHeld]
	ld hl, wD9D9
	ld [hl], a
	xor a
	ld hl, wD9A9
	ld [hl], a
	ld hl, wDA39
	ld [hl], a
Jump_06_4c65:
	ld a, [wD9D8]
	ld b, a
	ld a, [wDA38]
	cp b
	jp z, Jump_06_4c75
	ld b, $03
	call Call_06_5156
Jump_06_4c75:
	ldh a, [hGameState]
	cp $26
	jp z, Jump_06_4c84
	cp $28
	jp z, Jump_06_4c84
	jp Jump_06_4c9b
Jump_06_4c84:
	ld hl, wD9D9
	ld a, [hl]
	ld [wDA74], a
	ld [wDA76], a
	ld hl, wDA39
	ld a, [hl]
	ld [wDA75], a
	ld [wDA77], a
	jp Jump_06_4cbf
Jump_06_4c9b:
	ld a, [wDA74]
	ld b, a
	ld hl, wD9D9
	ld a, [hl]
	ld [wDA74], a
	ld c, a
	ld a, b
	xor c
	and c
	ld [wDA76], a
	ld a, [wDA75]
	ld b, a
	ld hl, wDA39
	ld a, [hl]
	ld [wDA75], a
	ld c, a
	ld a, b
	xor c
	and c
	ld [wDA77], a
Jump_06_4cbf:
	ld hl, wDA3A
	ld a, [hli]
	ld c, a
	ld a, [hli]
	ld b, a
	ld hl, wC535
	ld de, $0080
	add hl, de
	ld [hl], c
	inc hl
	ld [hl], b
	ld a, $00
	ret

Call_06_4cd3:
	ld a, $fe
	ldh [rSB], a
	ld a, $03
	ldh [rSC], a
	ld a, $83
	ldh [rSC], a
	ld bc, $00ff
	call Call_06_503d
	ld a, $01
	ld [wDA73], a
	rst $18

Call_06_4ceb:
	ld a, $00
	ld [wDA6B], a
	ld [wDA69], a
	ld a, $01
	ldh [rIE], a
	rst $18

Call_06_4cf8:
	ldh a, [rIE]
	and $f3
	ldh [rIE], a
	ld a, $01
	ldh [rSB], a
	ld a, $00
	ldh [rSC], a
	ld a, $00
	ld [wDA6E], a
	ret

Call_06_4d0c:
	ld a, [wDA6E]
	and a
	jp z, Jump_06_4d49
	ld a, [wD9A7]
	cp $fe
	jr z, Jump_06_4d4f
	cp $dd
	jr z, Jump_06_4d5d
	ld a, $dd
	ldh [rSB], a
	ld a, $82
	ldh [rSC], a
	ld a, $00
	ld [wD9A7], a
	ld a, [wDA73]
	cp $01
	jp z, Jump_06_4d39
	cp $02
	jp z, Jump_06_4d3f
	ret
Jump_06_4d39:
	ld a, $02
	ld [wDA73], a
	ret
Jump_06_4d3f:
	ld a, $00
	ld [wDA73], a
	ld a, $30
	ldh [hFFF3], a
	ret
Jump_06_4d49:
	ld a, $01
	ld [wDA6E], a
	ret
Jump_06_4d4f:
	ld a, $00
	ldh [hVBlankFlag], a
	ld a, $30
	ld [wDA6C], a
	ld a, $00
	jp Jump_06_4d64
Jump_06_4d5d:
	ld a, $30
	ld [wDA6C], a
	ld a, $01
Jump_06_4d64:
	ld [wDA6A], a
	ld a, $01
	ld [wDA6B], a
	ld a, $01
	ld [wDA69], a
	ld a, $02
	ld [wC1A8], a
	call Call_10a9
	ldh a, [hGameState]
	cp $18
	jr z, Jump_06_4d8b
	cp $19
	jr z, Jump_06_4d8b
	cp $02
	jr z, Jump_06_4d8b
	cp $03
	jr nz, Jump_06_4d9d
Jump_06_4d8b:
	ld b, $20
	ld hl, wDF80
Jump_06_4d90:
	ld a, $ff
	ld [hli], a
	ld a, $7f
	ld [hli], a
	dec b
	jr nz, Jump_06_4d90
	ld a, $01
	ldh [hFFC0], a
Jump_06_4d9d:
	ld a, $27
	ldh [hGameState], a
	ld a, $00
	ld [wC168], a
	xor a
	ld b, $e0
	ld hl, wD977
Jump_06_4dac:
	ld [hli], a
	dec b
	jp nz, Jump_06_4dac
	xor a
	ld [wD9A7], a
	ld a, $00
	ldh [rSB], a
	ld a, $82
	ldh [rSC], a
	ret

Call_06_4dbe:
	ld a, [wDA6A]
	cp $01
	jp z, Jump_06_4e23
	ld a, [wD9A7]
	cp $da
	jp z, Jump_06_4e04
	and a
	jp z, Jump_06_4dd5
	jp Jump_06_4e78
Jump_06_4dd5:
	ld a, [wDA6C]
	cp $ff
	jp z, Jump_06_4e78
	cp $03
	jp nc, Jump_06_4df5
	dec a
	ld [wDA6C], a
	ld a, $fa
	ldh [rSB], a
	ld a, $03
	ldh [rSC], a
	ld a, $83
	ldh [rSC], a
	ld a, $01
	ret
Jump_06_4df5:
	dec a
	ld [wDA6C], a
	ld a, $fa
	ldh [rSB], a
	ld a, $82
	ldh [rSC], a
	ld a, $01
	ret
Jump_06_4e04:
	ld hl, wD977
	ld b, $f0
	xor a
Jump_06_4e0a:
	ld [hli], a
	dec b
	jp nz, Jump_06_4e0a
	xor a
	ldh [rSB], a
	ld a, $82
	ldh [rSC], a
	ld a, $01
	ld [wDA6D], a
	ld a, $01
	ld [wDA6B], a
	ld a, $00
	ret
Jump_06_4e23:
	ld a, [wD9A7]
	cp $fa
	jp z, Jump_06_4e4e
	and a
	jp z, Jump_06_4e32
	jp Jump_06_4e78
Jump_06_4e32:
	ld a, [wDA6C]
	cp $ff
	jp z, Jump_06_4e78
	dec a
	ld [wDA6C], a
	ld a, $00
	ld [wD9A7], a
	ld a, $da
	ldh [rSB], a
	ld a, $82
	ldh [rSC], a
	ld a, $01
	ret
Jump_06_4e4e:
	ld hl, wD977
	ld b, $f0
	xor a
Jump_06_4e54:
	ld [hli], a
	dec b
	jp nz, Jump_06_4e54
	ld a, $82
	ldh [rSC], a
	ldh a, [rIE]
	or $04
	ldh [rIE], a
	ld a, $60
	ldh [rTIMA], a
	ld a, $02
	ldh [rTAC], a
	ld a, $01
	ld [wDA6D], a
	ld a, $01
	ld [wDA6B], a
	ld a, $00
	ret
Jump_06_4e78:
	ld a, $30
	ldh [hFFF3], a
	ld a, $00
	ld [wC168], a
	ld a, $18
	ldh [hGameState], a
	ld a, $02
	ret

Call_06_4e88:
	ld a, $00
	ld [wDA6D], a
	ld [wDA69], a
	ld [wDA68], a
	ld bc, $0fff
	call Call_06_503d
	ld hl, $0020
	ld a, [wDA6A]
	cp $01
	jp z, Jump_06_4ed9
	ld a, $dc
	ldh [rSB], a
	ld a, $82
	ldh [rSC], a
	ld hl, wD977
	ld b, $f0
	xor a
Jump_06_4eb2:
	ld [hli], a
	dec b
	jp nz, Jump_06_4eb2
	ld [wDA74], a
	ld [wDA76], a
	ld [wDA75], a
	ld [wDA77], a
	ld a, $e0
	ld [wDA6C], a
	ld a, [wC168]
	inc a
	ld [wC168], a
	xor a
	ldh [rSB], a
	ld a, $82
	ldh [rSC], a
	jp Jump_06_4f23
Jump_06_4ed9:
	ld a, $fc
	ldh [rSB], a
	ld a, $03
	ldh [rSC], a
	ld a, $83
	ldh [rSC], a
	ld bc, $00ff
	call Call_06_503d
	ld a, h
	or l
	jp z, Jump_06_4ef9
	dec hl
	ld a, [wD9A7]
	cp $dc
	jp nz, Jump_06_4ed9
Jump_06_4ef9:
	ld hl, wD977
	ld b, $f0
	xor a
Jump_06_4eff:
	ld [hli], a
	dec b
	jp nz, Jump_06_4eff
	ld [wDA74], a
	ld [wDA76], a
	ld [wDA75], a
	ld [wDA77], a
	ld a, $e0
	ld [wDA6C], a
	ld a, [wC168]
	inc a
	ld [wC168], a
	xor a
	ldh [rSB], a
	ld a, $82
	ldh [rSC], a
Jump_06_4f23:
	ld a, $01
	ld [wDA6B], a
	ret

Call_06_4f29:
	ld a, $01
	ld [wDA69], a
	ld a, [wDA70]
	and a
	jp nz, Jump_06_4f6d
	ld a, [wDA6C]
	cp $ff
	jp z, Jump_06_4f74
	dec a
	ld [wDA6C], a
	ld a, [wDA6A]
	cp $01
	jp z, Jump_06_4f56
	ld a, [wD9A7]
	cp $fb
	jr z, Jump_06_4f9e
	ld a, $82
	ldh [rSC], a
	jr Jump_06_4f79
Jump_06_4f56:
	ld a, $fb
	ld [wD977], a
	ld a, $03
	ldh [rSC], a
	ld a, $83
	ldh [rSC], a
	ld a, [wD9A7]
	cp $db
	jr z, Jump_06_4f7a
	jp Jump_06_4f79
Jump_06_4f6d:
	ld hl, wC168
	inc [hl]
	jp Jump_06_4f79
Jump_06_4f74:
	ld b, $04
	call Call_06_5156
Jump_06_4f79:
	ret
Jump_06_4f7a:
	ld a, $06
	ld [wDA6C], a
	ld a, $01
	ld [wDA6B], a
	ld a, $00
	ld hl, wD9A7
	ld [hli], a
	ld [hl], a
	ld hl, wD977
	ld [hli], a
	ld [hl], a
	ldh [rSB], a
	ld a, $82
	ldh [rSC], a
	ld a, [wC168]
	inc a
	ld [wC168], a
	ret
Jump_06_4f9e:
	ld a, $03
	ld [wDA6C], a
	ld a, $00
	ld hl, wD9A7
	ld [hli], a
	ld [hl], a
	ld hl, wD977
	ld [hli], a
	ld [hl], a
	ld a, $db
	ldh [rSB], a
	ld a, $82
	ldh [rSC], a
	ld a, [wC168]
	inc a
	ld [wC168], a
	ret

Call_06_4fbf:
	ld a, [wDA70]
	and a
	jp nz, Jump_06_5032
	ldh a, [rIE]
	and $13
	ldh [rIE], a
	ldh a, [rIF]
	and $13
	ldh [rIF], a
	xor a
	ld [wDA79], a
	ld a, [wDA6C]
	and a
	jp z, Jump_06_4fea
	dec a
	ld [wDA6C], a
	ld a, $db
	ldh [rSB], a
	ld a, $82
	ldh [rSC], a
	ret
Jump_06_4fea:
	ld b, $f0
	xor a
	ld hl, wD977
Jump_06_4ff0:
	ld [hli], a
	dec b
	jp nz, Jump_06_4ff0
	ld a, $00
	ld [wDA74], a
	ld [wDA75], a
	ld [wDA76], a
	ld [wDA77], a
	ld a, $00
	ldh [rSB], a
	ld a, $82
	ldh [rSC], a
	ld a, $01
	ld [wDA6B], a
	xor a
	ld [wDA68], a
	ld a, $01
	ld [wDA6D], a
	ld a, $00
	ld [wC168], a
	ldh a, [hGameState]
	inc a
	ldh [hGameState], a
	ldh a, [rIF]
	and $13
	ldh [rIF], a
	ldh a, [rIE]
	or $0c
	ldh [rIE], a
	jp Jump_06_503c
Jump_06_5032:
	ld a, $00
	ld [wC168], a
	ldh a, [hGameState]
	inc a
	ldh [hGameState], a
Jump_06_503c:
	ret

Call_06_503d:
	dec bc
	ld a, b
	or c
	jr nz, Call_06_503d
	ret
	db $af, $ea, $69, $da, $ea, $6a, $da, $ea, $6b, $da, $ea, $6c, $da, $ea, $6d, $da
	db $ea, $68, $da, $21, $77, $d9, $06, $f0, $af, $22, $05, $c2, $5c, $50, $f0, $ff
	db $e6, $13, $e0, $ff, $f0, $0f, $e6, $13, $e0, $0f, $3e, $dd, $e0, $01, $3e, $82
	db $e0, $02, $f0, $0f, $e6, $13, $e0, $0f, $c9, $3e, $06, $d7, $d3, $4c, $06, $c9
	db $fa, $02, $c5, $47, $e6, $f0, $cb, $37, $c6, $d0, $ea, $00, $c1, $78, $e6, $0f
	db $c6, $d0, $ea, $01, $c1, $fa, $01, $c5, $47, $e6, $f0, $cb, $37, $c6, $d0, $ea
	db $02, $c1, $78, $e6, $0f, $c6, $d0, $ea, $03, $c1, $fa, $82, $c5, $47, $e6, $f0
	db $cb, $37, $c6, $d0, $ea, $04, $c1, $78, $e6, $0f, $c6, $d0, $ea, $05, $c1, $fa
	db $81, $c5, $47, $e6, $f0, $cb, $37, $c6, $d0, $ea, $06, $c1, $78, $e6, $0f, $c6
	db $d0, $ea, $07, $c1, $fa, $70, $da, $47, $e6, $f0, $cb, $37, $c6, $d0, $ea, $08
	db $c1, $78, $e6, $0f, $c6, $d0, $ea, $09, $c1, $fa, $72, $da, $47, $e6, $f0, $cb
	db $37, $c6, $d0, $ea, $0a, $c1, $78, $e6, $0f, $c6, $d0, $ea, $0b, $c1, $fa, $7d
	db $da, $47, $e6, $f0, $cb, $37, $c6, $d0, $ea, $0c, $c1, $78, $e6, $0f, $c6, $d0
	db $ea, $0d, $c1, $fa, $7c, $da, $47, $e6, $f0, $cb, $37, $c6, $d0, $ea, $0e, $c1
	db $78, $e6, $0f, $c6, $d0, $ea, $0f, $c1, $fa, $7b, $da, $47, $e6, $f0, $cb, $37
	db $c6, $d0, $ea, $10, $c1, $78, $e6, $0f, $c6, $d0, $ea, $11, $c1, $fa, $7a, $da
	db $47, $e6, $f0, $cb, $37, $c6, $d0, $ea, $12, $c1, $78, $e6, $0f, $c6, $d0, $ea
	db $13, $c1, $c9

Call_06_5156:
	ld a, [wDA70]
	push af
	ld a, b
	ld [wDA70], a
	ldh a, [hGameState]
	ld [wDA71], a
	ld a, [wDA39]
	ld [wDA72], a
	ldh a, [rIE]
	and $1b
	ldh [rIE], a
	ld a, $01
	ld [wDA6B], a
	ld hl, $1000
	ld a, $0a
	ld [hl], a
	pop af
	and a
	jp nz, Jump_06_5227
	ld hl, sA3C2
	ld a, $45
	ld [hli], a
	ld a, $52
	ld [hli], a
	ld a, $52
	ld [hli], a
	ld a, [wDA6A]
	ld [hli], a
	ld a, [wDA70]
	ld [hli], a
	ld a, [wDA71]
	ld [hli], a
	ld a, [wDA72]
	ld [hli], a
	ld a, [wDA79]
	ld [hli], a
	ldh a, [hJoypadHeld]
	ld [hli], a
	ld de, wD976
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
	ld a, [de]
	ld [hli], a
	inc de
	ld a, [de]
	ld [hli], a
	inc de
	ld a, [de]
	ld [hli], a
	ld de, wD9A6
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
	ld a, [de]
	ld [hli], a
	inc de
	ld a, [de]
	ld [hli], a
	inc de
	ld a, [de]
	ld [hli], a
	ld de, wDA36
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
	ld a, [de]
	ld [hli], a
	inc de
	ld a, [de]
	ld [hli], a
	inc de
	ld a, [de]
	ld [hli], a
	ld de, wD9D6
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
	ld a, [de]
	ld [hli], a
	inc de
	ld a, [de]
	ld [hli], a
	inc de
	ld a, [de]
	ld [hli], a
	ld a, [wC502]
	ld [hli], a
	ld a, [wC501]
	ld [hli], a
	ld a, [wC504]
	ld [hli], a
	ld a, [wC503]
	ld [hli], a
	ld a, [wC582]
	ld [hli], a
	ld a, [wC581]
	ld [hli], a
	ld a, [wC584]
	ld [hli], a
	ld a, [wC583]
	ld [hli], a
	ld a, $45
	ld [hli], a
	ld a, $4e
	ld [hli], a
	ld a, $44
	ld [hli], a
Jump_06_5227:
	ld hl, $1000
	ld a, $00
	ld [hl], a
	ld b, $f0
	xor a
	ld hl, wD977
Jump_06_5233:
	ld [hli], a
	dec b
	jp nz, Jump_06_5233
	ret

Call_06_5239:
	ld a, $c0
	ldh [rRP], a
	ld a, $ff
	ld [wD8B0], a
	xor a
	ld b, a
Jump_06_5244:
	inc a
	jr nz, Jump_06_5244
	inc b
	jr nz, Jump_06_5244
	ld hl, wD8B1
	ldh a, [rKEY1]
	bit 7, a
	jr z, Jump_06_5262
	ld [hl], $0e
	inc hl
	ld [hl], $12
	inc hl
	ld [hl], $08
	inc hl
	ld [hl], $0c
	inc hl
	ld [hl], $0c
	ret
Jump_06_5262:
	ld [hl], $06
	inc hl
	ld [hl], $08
	inc hl
	ld [hl], $02
	inc hl
	ld [hl], $04
	inc hl
	ld [hl], $05
	ret

Call_06_5271:
	inc d
	ret z
	ldh a, [c]
	bit 1, a
	jr z, Call_06_5271
	ret

Call_06_5279:
	inc d
	ret z
	ldh a, [c]
	bit 1, a
	jr nz, Call_06_5279
	ret

Call_06_5281:
	ld a, $c1
	ldh [c], a
Jump_06_5284:
	dec d
	jr nz, Jump_06_5284
	ret

Call_06_5288:
	ld a, $c0
	ldh [c], a
Jump_06_528b:
	dec d
	jr nz, Jump_06_528b
	ret

Call_06_528f:
	ld hl, rIE
	ld d, $00
	ld e, d
	ld a, $01
	ld [wD8AF], a
Jump_06_529a:
	push hl
	call ReadJoypad
	pop hl
	ldh a, [hJoypadPressed]
	bit 1, a
	jr z, Jump_06_52ab
	ld a, $ff
	ld [wD8B0], a
	ret
Jump_06_52ab:
	ld a, [wD8B7]
	cp $01
	jp z, Jump_06_532f
	cp $02
	jp z, Jump_06_52c8
	ldh a, [hJoypadPressed]
	bit 0, a
	jr nz, Jump_06_532f
	ld b, $02
	ld c, $56
	ldh a, [c]
	and b
	jr nz, Jump_06_529a
	jr Jump_06_52de
Jump_06_52c8:
	dec hl
	ld a, h
	or l
	jr z, Jump_06_52d8
	ld b, $02
	ld c, $56
	ldh a, [c]
	and b
	jp nz, Jump_06_529a
	jr Jump_06_52de
Jump_06_52d8:
	ld a, $04
	ld [wD8B0], a
	ret
Jump_06_52de:
	ld a, $02
	ld [wD8B7], a
	ld b, $1a
	ld c, $56
	ld d, $00
	ld e, d
	call Call_06_5279
	ld a, d
	and a
	jp z, Jump_06_544f
	ld d, e
	call Call_06_5271
	ld a, d
	and a
	jp z, Jump_06_544f
	call Call_06_5279
	ld a, d
	and a
	jp z, Jump_06_544f
	call Call_06_5271
	ld a, d
	and a
	jp z, Jump_06_544f
	cp $08
	jp c, Jump_06_544f
	cp $2a
	jp nc, Jump_06_544f
	ld a, $00
	ld [wD8B0], a
	ld d, b
	call Call_06_5288
	ld d, b
	call Call_06_5281
	ld d, b
	call Call_06_5288
	ld d, b
	call Call_06_5281
	ld d, b
	call Call_06_5288
	ret
Jump_06_532f:
	ld a, $01
	ld [wD8B7], a
	ld a, $02
	ld [wD8AF], a
	ld b, $1a
	ld c, $56
	ld d, b
	ld e, $00
	call Call_06_5288
	ld d, b
	call Call_06_5281
	ld d, b
	call Call_06_5288
	ld d, b
	call Call_06_5281
	ld d, b
	call Call_06_5288
	ld d, e
	call Call_06_5279
	ld a, d
	and a
	jp z, Jump_06_544f
	ld d, e
	call Call_06_5271
	ld a, d
	and a
	jp z, Jump_06_544f
	ld d, e
	call Call_06_5279
	ld a, d
	and a
	jp z, Jump_06_544f
	ld d, e
	call Call_06_5271
	ld a, d
	and a
	jp z, Jump_06_544f
	ld d, $1a
	call Call_06_5288
	ld a, $00
	ld [wD8B0], a
	ret

Call_06_5382:
	xor a
	ldh [rRP], a
	ld a, $ff
	ld [wD8B0], a
	ret

Call_06_538b:
	xor a
	ld [wD8AA], a
	ld [wD8AB], a
	push hl
	push bc
	ld hl, wD8AC
	ld a, $5a
	ld [hli], a
	ld [hl], b
	dec hl
	ld b, $02
	ld d, $1e
	call Call_06_5288
	call Call_06_53d7
	pop bc
	pop hl
	call Call_06_5554
	call Call_06_53d7
	ld a, [wD8AA]
	ld [wD8AC], a
	ld a, [wD8AB]
	ld [wD8AD], a
	ld hl, wD8AC
	ld b, $02
	call Call_06_53d7
	ld hl, wD8B0
	ld b, $01
	call Call_06_54c2
	ld a, [wD8AC]
	ld [wD8AA], a
	ld a, [wD8AD]
	ld [wD8AB], a
	ret

Call_06_53d7:
	ld c, $56
	ld d, $16
	call Call_06_5281
	ld d, $16
	call Call_06_5288
	ld a, b
	cpl
	ld b, a
Jump_06_53e6:
	inc b
	jr z, Jump_06_543b
	ld a, $08
	ld [wD8B6], a
	ld a, [hli]
	ld e, a
	ld a, [wD8AA]
	add a, e
	ld [wD8AA], a
	jr nc, Jump_06_5402
	ld a, [wD8AB]
	inc a
	ld [wD8AB], a
	jr Jump_06_5405
Jump_06_5402:
	call Call_06_5554
Jump_06_5405:
	ld a, e
	rlca
	ld e, a
	jr nc, Jump_06_541a
	ld a, [wD8B1]
	ld d, a
	call Call_06_5281
	ld a, [wD8B2]
	ld d, a
	call Call_06_5288
	jr Jump_06_5428
Jump_06_541a:
	ld a, [wD8B3]
	ld d, a
	call Call_06_5281
	ld a, [wD8B4]
	ld d, a
	call Call_06_5288
Jump_06_5428:
	ld a, [wD8B6]
	dec a
	ld [wD8B6], a
	jr z, Jump_06_5439
	call Call_06_5555
	call Call_06_5555
	jr Jump_06_5405
Jump_06_5439:
	jr Jump_06_53e6
Jump_06_543b:
	call Call_06_5554
	call Call_06_5554
	call Call_06_5555
	ld d, $16
	call Call_06_5281
	ld d, $16
	call Call_06_5288
	ret
Jump_06_544f:
	ld a, $02
	ld [wD8B0], a
	ret
	db $fa, $b0, $d8, $f6, $01, $ea, $b0, $d8, $c9
Jump_06_545e:
	ld a, [wD8B0]
	or $04
	ld [wD8B0], a
	ret

Call_06_5467:
	xor a
	ld [wD8AA], a
	ld [wD8AB], a
	push hl
	ld hl, wD8AC
	ld b, $02
	call Call_06_54c2
	ld a, [wD8AD]
	ld [wD8AE], a
	ld b, a
	pop hl
	ld a, [wD8AC]
	cp $5a
	jp nz, Jump_06_545e
	call Call_06_54c2
	ld a, [wD8AA]
	ld d, a
	ld a, [wD8AB]
	ld e, a
	push de
	ld hl, wD8AC
	ld b, $02
	call Call_06_54c2
	pop de
	ld hl, wD8AC
	ld a, [hli]
	xor d
	ld b, a
	ld a, [hl]
	xor e
	or b
	jr z, Jump_06_54af
	ld a, [wD8B0]
	or $01
	ld [wD8B0], a
Jump_06_54af:
	push de
	ld hl, wD8B0
	ld b, $01
	call Call_06_53d7
	pop de
	ld a, d
	ld [wD8AA], a
	ld a, e
	ld [wD8AB], a
	ret

Call_06_54c2:
	ld c, $56
	ld d, $00
	call Call_06_5279
	ld a, d
	or a
	jp z, Jump_06_544f
	ld d, $00
	call Call_06_5271
	ld a, d
	or a
	jp z, Jump_06_544f
	ld d, $00
	call Call_06_5279
	ld a, d
	or a
	jp z, Jump_06_544f
	call Call_06_5555
	call Call_06_5555
	push af
	pop af
	ld a, b
	cpl
	ld b, a
Jump_06_54ed:
	inc b
	jr z, Jump_06_553a
	ld a, $08
	ld [wD8B6], a
Jump_06_54f5:
	ld d, $00
	call Call_06_5271
	call Call_06_5279
	ld a, [wD8B5]
	cp d
	jr nc, Jump_06_5509
	ld a, e
	set 0, a
	ld e, a
	jr Jump_06_550d
Jump_06_5509:
	ld a, e
	res 0, a
	ld e, a
Jump_06_550d:
	ld a, [wD8B6]
	dec a
	ld [wD8B6], a
	jr z, Jump_06_5521
	ld a, e
	rlca
	ld e, a
	call Call_06_5555
	call Call_06_5555
	jr Jump_06_54f5
Jump_06_5521:
	ld a, e
	ld [hli], a
	ld a, [wD8AA]
	add a, e
	ld [wD8AA], a
	jr nc, Jump_06_5535
	ld a, [wD8AB]
	inc a
	ld [wD8AB], a
	jr Jump_06_5538
Jump_06_5535:
	call Call_06_5554
Jump_06_5538:
	jr Jump_06_54ed
Jump_06_553a:
	ld d, $00
	call Call_06_5271
	ld a, d
	and a
	jp z, Jump_06_544f
	ld d, $11
	call Call_06_5288
	ret

Call_06_554a:
	ld b, $00
	jp Call_06_538b

Call_06_554f:
	ld b, $00
	jp Call_06_5467

Call_06_5554:
	ret

Call_06_5555:
	jr z, Jump_06_5557
Jump_06_5557:
	jr nz, Jump_06_5559
Jump_06_5559:
	ret

Call_06_555a:
	ld a, [wC168]
	ldh a, [hFFB6]
	rst $00
JumpTable_06_5560:
	dw Jump_06_5566
	dw Jump_06_55e7
	dw Jump_06_55f9
Jump_06_5566:
	ld hl, Data_06_4100
	ld a, $00
	ld [hl], a
	ld hl, wC370
	ld [hli], a
	ld [hli], a
	ld [hli], a
	ld [hli], a
	ld [hli], a
	ld a, $00
	ldh [rIE], a
	ldh [hFF93], a
	call DisableLCD
	ld a, $1b
	ld b, $06
	call Call_39f5
	ld a, $1b
	ld b, $06
	ld de, Data_06_72d0
	call Call_0f28
	ld a, $1b
	ld b, $06
	ld de, $99c0
	ld hl, Data_06_7000
	call Call_0f56
	ld a, $00
	ldh [hFFB8], a
	ldh [hFFB9], a
	ldh [hFFBB], a
	ld a, $70
	ldh [hFFBA], a
	ld a, $06
	rst $10
	dwb Call_07_588c
	ld a, $07
	ldh [rSVBK], a
	ld de, wD800
	ld b, $aa
	ld hl, wD962
Jump_06_55b9:
	ld a, [de]
	inc de
	ld [hli], a
	dec b
	jp nz, Jump_06_55b9
	xor a
	ld b, $aa
	ld hl, wD8B8
Jump_06_55c6:
	ld [hli], a
	dec b
	jp nz, Jump_06_55c6
	xor a
	ld [wD8B0], a
	ld a, $01
	ldh [rIE], a
	ldh [hFF93], a
	ld a, $87
	ldh [rLCDC], a
	ld a, $00
	ldh [rSVBK], a
	ld hl, hFFB6
	inc [hl]
	ld a, $00
	ld [wC0C1], a
	ret
Jump_06_55e7:
	ld a, $07
	ldh [rSVBK], a
	ld a, $10
	ld [wDA0C], a
	ld a, $00
	ldh [rSVBK], a
	ld hl, hFFB6
	inc [hl]
	ret
Jump_06_55f9:
	ld a, $07
	ldh [rSVBK], a
	ld a, [wDA0C]
	ld b, a
	dec a
	ld [wDA0C], a
	ld a, $00
	ldh [rSVBK], a
	ld a, b
	and a
	jp nz, Jump_06_5615
	ld hl, hGameState
	inc [hl]
	xor a
	ldh [hFFB6], a
Jump_06_5615:
	ret

Call_06_5616:
	ldh a, [hFFB6]
	rst $00
JumpTable_06_5619:
	dw Jump_06_5672
	dw Jump_06_56e6
	dw Jump_06_5759
	dw Jump_06_5879
	dw Jump_06_58ce
Data_06_5623:
	db $9b, $a1, $12, $0a, $99, $0a, $e1, $0a, $d4, $0a, $e2, $0a, $e2, $0a, $a4, $0a
	db $e3, $0a, $d7, $0a, $d4, $0a, $a4, $0a, $8a, $0a, $a4, $0a, $8b, $0a, $e4, $0a
	db $e3, $0a, $e3, $0a, $de, $0a, $dd, $9b, $c1, $12, $0a, $e6, $0a, $d7, $0a, $d4
	db $0a, $dd, $0a, $a4, $0a, $e1, $0a, $d4, $0a, $d0, $0a, $d3, $0a, $e8, $0a, $a4
	db $0a, $a4, $0a, $a4, $0a, $a4, $0a, $a4, $0a, $a4, $0a, $a4, $0a, $a4, $00
Jump_06_5672:
	ld de, wDF01
	ld hl, Data_06_5623
	ld bc, $004f
	call Call_1441
	ld a, $ff
	ld [wDE68], a
	ld a, $07
	ldh [rSVBK], a
	xor a
	ld [wD8B7], a
	call Call_06_5239
	ld a, $00
	ldh [rSVBK], a
	ld hl, hFFB6
	inc [hl]
	ret
Data_06_5697:
	db $9b, $a1, $12, $0a, $a4, $0a, $a4, $0a, $a4, $0a, $a4, $0a, $a4, $0a, $a4, $0a
	db $a4, $0a, $a4, $0a, $a4, $0a, $a4, $0a, $a4, $0a, $a4, $0a, $a4, $0a, $a4, $0a
	db $a4, $0a, $a4, $0a, $a4, $0a, $a4, $9b, $c1, $12, $0a, $a4, $0a, $a4, $0a, $a4
	db $0a, $a4, $0a, $a4, $0a, $a4, $0a, $a4, $0a, $a4, $0a, $a4, $0a, $a4, $0a, $a4
	db $0a, $a4, $0a, $a4, $0a, $a4, $0a, $a4, $0a, $a4, $0a, $a4, $0a, $a4, $00
Jump_06_56e6:
	di
	ld a, $07
	ldh [rSVBK], a
	call Call_06_528f
	ld a, [wD8B0]
	cp $ff
	jr z, Jump_06_56fc
	cp $00
	jr z, Jump_06_5713
	jp Jump_06_572e
Jump_06_56fc:
	call Call_06_5382
	ld a, $7d
	ld [wDE68], a
	ld a, $02
	ld [wC0C1], a
	ld a, $2b
	ldh [hGameState], a
	xor a
	ldh [hFFB6], a
	jp Jump_06_5753
Jump_06_5713:
	call Call_06_5382
	ld a, $00
	ldh [rSVBK], a
	ld de, wDF01
	ld hl, Data_06_5697
	ld bc, $004f
	call Call_1441
	ldh a, [hFFB6]
	inc a
	ldh [hFFB6], a
	jp Jump_06_5753
Jump_06_572e:
	call Call_06_5382
	ld a, $20
	ld [wDA0C], a
	ld a, $00
	ldh [rSVBK], a
	ld de, wDF01
	ld hl, Data_06_5697
	ld bc, $004f
	call Call_1441
	ld a, $30
	ldh [hFFF3], a
	ldh a, [hFFB6]
	inc a
	inc a
	inc a
	ldh [hFFB6], a
	jr Jump_06_5753
Jump_06_5753:
	ld a, $00
	ldh [rSVBK], a
	ei
	ret
Jump_06_5759:
	di
	ld a, $07
	ldh [rSVBK], a
	call Call_06_5239
	ld a, [wD8B7]
	cp $01
	jp nz, Jump_06_5772
	ld hl, Func_06_4000
Jump_06_576c:
	dec hl
	ld a, h
	or l
	jp nz, Jump_06_576c
Jump_06_5772:
	call Call_06_528f
	ld a, [wD8B0]
	cp $ff
	jr z, Jump_06_5783
	cp $00
	jr z, Jump_06_5792
	jp Jump_06_583f
Jump_06_5783:
	ld a, $7d
	ld [wDE68], a
	ld a, $2b
	ldh [hGameState], a
	xor a
	ldh [hFFB6], a
	jp Jump_06_5853
Jump_06_5792:
	ld a, [wD8AF]
	cp $01
	jp z, Jump_06_57d6
	ld hl, wD962
	ld b, $aa
	call Call_06_538b
	ld a, [wD8B0]
	cp $00
	jp nz, Jump_06_583f
	call Call_06_554a
	ld a, [wD8B0]
	cp $00
	jp nz, Jump_06_583f
	ld a, $01
	ld [wD8AF], a
	ld hl, wD8B8
	call Call_06_5467
	ld a, [wD8B0]
	cp $00
	jp nz, Jump_06_583f
	call Call_06_554f
	ld a, [wD8B0]
	cp $00
	jp nz, Jump_06_583f
	jp Jump_06_580b
Jump_06_57d6:
	ld hl, wD8B8
	call Call_06_5467
	ld a, [wD8B0]
	cp $00
	jr nz, Jump_06_583f
	call Call_06_554f
	ld a, [wD8B0]
	cp $00
	jr nz, Jump_06_583f
	ld a, $02
	ld [wD8AF], a
	ld hl, wD962
	ld b, $aa
	call Call_06_538b
	ld a, [wD8B0]
	cp $00
	jr nz, Jump_06_583f
	call Call_06_554a
	ld a, [wD8B0]
	cp $00
	jr nz, Jump_06_583f
Jump_06_580b:
	call Call_06_5382
	ld a, $20
	ld [wDA0C], a
	ld a, $00
	ldh [rSVBK], a
	ld a, $06
	rst $10
	dwb Call_07_56d9
	ld a, [wC42A]
	or $20
	ld [wC42A], a
	ld a, $06
	rst $10
	dwb Call_07_57ef
	ld a, $07
	ldh [rSVBK], a
	ld a, $7d
	ld [wDE68], a
	ld a, $31
	ldh [hFFF3], a
	ldh a, [hFFB6]
	inc a
	ldh [hFFB6], a
	jr Jump_06_5853
Jump_06_583f:
	call Call_06_5382
	ld a, $20
	ld [wDA0C], a
	ld a, $30
	ldh [hFFF3], a
	ldh a, [hFFB6]
	inc a
	inc a
	ldh [hFFB6], a
	jr Jump_06_5853
Jump_06_5853:
	ld a, $00
	ldh [rSVBK], a
	ei
	ret
Data_06_5859:
	db $40, $48, $b2, $69, $40, $50, $b0, $69, $40, $58, $b0, $49, $40, $60, $b2, $49
	db $50, $48, $b2, $29, $50, $50, $b0, $29, $50, $58, $b0, $09, $50, $60, $b2, $09
Jump_06_5879:
	ld a, $07
	ldh [rSVBK], a
	ld a, [wDA0C]
	ld b, a
	dec a
	ld [wDA0C], a
	ld a, $00
	ldh [rSVBK], a
	ld a, b
	and a
	jp z, Jump_06_589f
	ld hl, wC000
	ld de, Data_06_5859
	ld b, $20
Jump_06_5896:
	ld a, [de]
	inc de
	ld [hli], a
	dec b
	jr nz, Jump_06_5896
	jp Jump_06_58ad
Jump_06_589f:
	ld a, $02
	ld [wC0C1], a
	ld a, [wC416]
	ldh [hGameState], a
	ld a, $05
	ldh [hFFB6], a
Jump_06_58ad:
	ret
Data_06_58ae:
	db $40, $48, $b6, $69, $40, $50, $b4, $69, $40, $58, $b4, $49, $40, $60, $b6, $49
	db $50, $48, $b6, $29, $50, $50, $b4, $29, $50, $58, $b4, $09, $50, $60, $b6, $09
Jump_06_58ce:
	ld a, $07
	ldh [rSVBK], a
	ld a, [wDA0C]
	ld b, a
	dec a
	ld [wDA0C], a
	ld a, $00
	ldh [rSVBK], a
	ld a, b
	and a
	jp z, Jump_06_58f3
	ld hl, wC000
	ld de, Data_06_58ae
	ld b, $20
Jump_06_58eb:
	ld a, [de]
	inc de
	ld [hli], a
	dec b
	jr nz, Jump_06_58eb
	jr Jump_06_58fb
Jump_06_58f3:
	ld a, $ff
	ld [wDE68], a
	xor a
	ldh [hFFB6], a
Jump_06_58fb:
	ret
	db $9a, $a7, $07, $00, $e6, $00, $e2, $00, $ec, $00, $ec, $00, $ce, $00, $ce, $00
	db $ce, $00

Call_06_590e:
	ld a, [wC168]
	rst $00
JumpTable_06_5912:
	dw Jump_06_5916
	dw Jump_06_596b
Jump_06_5916:
	call DisableLCD
	ld a, $00
	ldh [rIE], a
	ld a, $1c
	ld b, $06
	call Call_39f5
	ld a, $1c
	ld b, $06
	ld de, Data_06_75a0
	call Call_0f28
	call Call_128d
	ld a, $1c
	ld b, $06
	ld de, $99c0
	ld hl, Data_06_7000
	call Call_0f56
	ld a, $00
	ld [wC0C4], a
	ldh [hFFB6], a
	ldh [hFFB8], a
	ldh [hFFB9], a
	ldh [hFFBB], a
	ld a, $70
	ldh [hFFBA], a
	ld a, $40
	ld [wC285], a
	ld a, $00
	ld [wC286], a
	ld a, $70
	ld [wDE68], a
	ld a, $01
	ldh [rIE], a
	ld a, $87
	ldh [rLCDC], a
	ld hl, wC168
	inc [hl]
	ret
Jump_06_596b:
	ldh a, [hFFB6]
	rst $00
JumpTable_06_596e:
	dw Jump_06_5972
	dw Jump_06_5991
Jump_06_5972:
	ld hl, wC285
	ld a, [hl]
	dec [hl]
	and a
	jr nz, Jump_06_5990
	ld hl, wC286
	ld a, [hl]
	dec [hl]
	and a
	jr nz, Jump_06_5990
	ld a, $e0
	ld [wC285], a
	ld a, $00
	ld [wC286], a
	ld hl, hFFB6
	inc [hl]
Jump_06_5990:
	ret
Jump_06_5991:
	ldh a, [hJoypadPressed]
	and $09
	jr nz, Jump_06_599f
	ld hl, wC285
	ld a, [hl]
	dec [hl]
	and a
	jr nz, Jump_06_59ad
Jump_06_599f:
	ld a, $00
	ld [wC285], a
	ld [wC286], a
	ldh [hFFB6], a
	ld a, $1d
	ldh [hGameState], a
Jump_06_59ad:
	ret

Call_06_59ae:
	ld a, [wC168]
	rst $00
JumpTable_06_59b2:
	dw Jump_06_59ba
	dw Jump_06_59ed
	dw Jump_06_5ab9
	dw Jump_06_5adf
Jump_06_59ba:
	ld a, $06
	rst $10
	dwb Call_04_51a4
	ld a, [wC1AD]
	dec a
	ld [wC1AD], a
	jr z, Jump_06_59ca
	ret
Jump_06_59ca:
	ld hl, wC168
	inc [hl]
	ret
Data_06_59cf:
	db $00, $40, $29, $20, $44, $29, $20, $49, $29, $80, $4e, $29, $10, $54, $29
Data_06_59de:
	db $af, $63, $0a, $ef, $63, $0a, $2f, $64, $0a, $6f, $64, $0a, $af, $64, $0a
Jump_06_59ed:
	call DisableLCD
	ld a, $00
	ldh [rIE], a
	xor a
	ldh [rVBK], a
	ld a, [wC1B0]
	dec a
	ld c, a
	sla a
	add a, c
	ld c, a
	ld b, $00
	ld hl, Data_06_59cf
	add hl, bc
	ld e, [hl]
	inc hl
	ld d, [hl]
	inc hl
	ld a, [hl]
	ld [wC415], a
	ld l, e
	ld h, d
	ld de, $8800
	ld bc, $0800
	ld a, $06
	call Call_1432
	ld a, [wC383]
	and a
	jr nz, Jump_06_5a2a
	ld hl, Func_06_4000
	push hl
	ld hl, Data_06_7000
	jr Jump_06_5a31
Jump_06_5a2a:
	ld hl, $5800
	push hl
	ld hl, Data_06_75a0
Jump_06_5a31:
	push hl
	ld a, $20
	ld b, $06
	ld de, $9800
	call Call_0f56
	pop hl
	ld de, $02d0
	add hl, de
	ld a, $20
	ld b, $06
	ld de, $99c0
	call Call_0f56
	ld a, $01
	ldh [rVBK], a
	ld a, $20
	ld [wC415], a
	pop hl
	ld de, $8000
	ld bc, $1800
	ld a, $06
	call Call_1432
	xor a
	ldh [rVBK], a
	ld a, [wC383]
	sla a
	sla a
	sla a
	swap a
	ld e, a
	ld d, $00
	ld hl, Data_06_7b40
	add hl, de
	ld e, l
	ld d, h
	ld a, $07
	ldh [rSVBK], a
	ld a, $20
	ld b, $06
	call Call_0f28
	xor a
	ldh [rSVBK], a
	ld hl, wDF80
	ld b, $2c
Jump_06_5a8a:
	ld [hl], $ff
	inc hl
	ld [hl], $7f
	inc hl
	dec b
	jr nz, Jump_06_5a8a
	ld a, $00
	ld [wC0C4], a
	ldh [hFFB6], a
	ld [wC0C1], a
	ldh [hFFB8], a
	ldh [hFFB9], a
	ldh [hFFBB], a
	ld a, $70
	ldh [hFFBA], a
	ld a, $20
	ld [wC1AD], a
	ld a, $01
	ldh [rIE], a
	ld a, $87
	ldh [rLCDC], a
	ld hl, wC168
	inc [hl]
	ret
Jump_06_5ab9:
	call Call_06_5c52
	ld a, $06
	rst $10
	dwb Call_04_5221
	ld a, $06
	rst $10
	dwb Call_04_5237
	ld a, [wC1AD]
	dec a
	ld [wC1AD], a
	jr z, Jump_06_5ad2
	ret
Jump_06_5ad2:
	call Call_06_5c52
	ld a, $d0
	ld [wC326], a
	ld hl, wC168
	inc [hl]
	ret
Jump_06_5adf:
	ldh a, [hFFB6]
	rst $00
JumpTable_06_5ae2:
	dw Jump_06_5aec
	dw Jump_06_5b13
	dw Jump_06_5b62
	dw Jump_06_5bb2
	dw Jump_06_5bc4
Jump_06_5aec:
	call Call_06_5c52
	ld a, [wC326]
	cp $6d
	jr nz, Jump_06_5afb
	ld a, $6f
	ld [wDE68], a
Jump_06_5afb:
	ld a, [wC326]
	dec a
	ld [wC326], a
	ret nz
	ldh a, [hFFBA]
	dec a
	and $f8
	ldh [hFFC5], a
	ld a, $be
	ldh [hFFC4], a
	ld hl, hFFB6
	inc [hl]
	ret
Jump_06_5b13:
	ldh a, [hFFBA]
	dec a
	ldh [hFFBA], a
	cp $70
	jr nc, Jump_06_5b1f
	call Call_06_5c52
Jump_06_5b1f:
	ldh a, [hFFC5]
	ld b, a
	ldh a, [hFFBA]
	and $f8
	cp b
	jr z, Jump_06_5b4f
	ldh [hFFC5], a
	ld hl, wDF01
	ldh a, [hFFC4]
	and $f0
	swap a
	or $90
	ld [hli], a
	ldh a, [hFFC4]
	and $0f
	swap a
	ld [hli], a
	ld [hl], $54
	inc hl
	ld [hl], $08
	inc hl
	ld [hl], $80
	inc hl
	ld [hl], $00
	ldh a, [hFFC4]
	sub $02
	ldh [hFFC4], a
Jump_06_5b4f:
	ldh a, [hFFBA]
	cp $d8
	jr nz, Jump_06_5b61
	ld hl, wC164
	ld [hl], $bc
	inc hl
	ld [hl], $02
	ld hl, hFFB6
	inc [hl]
Jump_06_5b61:
	ret
Jump_06_5b62:
	ldh a, [hFFBA]
	dec a
	ldh [hFFBA], a
	cp $48
	jp c, Jump_06_5b9f
	cp $e0
	jp nc, Jump_06_5b9f
	cp $70
	jr nz, Jump_06_5b8e
	ld a, [wC1B0]
	dec a
	ld c, a
	sla a
	add a, c
	ld c, a
	ld b, $00
	ld hl, Data_06_59de
	add hl, bc
	ld e, [hl]
	inc hl
	ld d, [hl]
	inc hl
	ld a, [hl]
	ld b, $06
	call Call_0f28
Jump_06_5b8e:
	ldh a, [hFFC5]
	ld b, a
	ldh a, [hFFBA]
	and $f8
	cp b
	jr z, Jump_06_5b9f
	ldh [hFFC5], a
	ld a, $03
	ld [wC172], a
Jump_06_5b9f:
	ldh a, [hFFBA]
	cp $e0
	jr nz, Jump_06_5bb1
	ld hl, wC164
	ld [hl], $68
	inc hl
	ld [hl], $01
	ld hl, hFFB6
	inc [hl]
Jump_06_5bb1:
	ret
Jump_06_5bb2:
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
	ret nz
	ld hl, hFFB6
	inc [hl]
	ret
Jump_06_5bc4:
	ldh a, [hJoypadPressed]
	and $01
	ret z
	ld a, [wC1B0]
	cp $05
	jr z, Jump_06_5be9
	cp $04
	jr z, Jump_06_5bdc
	cp $02
	jr z, Jump_06_5bdc
	ld a, $1d
	jr Jump_06_5be0
Jump_06_5bdc:
	ld a, $14
	jr Jump_06_5be0
Jump_06_5be0:
	ldh [hGameState], a
	xor a
	ldh [hFFB6], a
	ld [wC1B0], a
	ret
Jump_06_5be9:
	ld a, $ff
	ld [wDE68], a
	ld a, $01
	ld [wC1B1], a
	ret
Data_06_5bf4:
	db $98, $50, $14, $28, $98, $58, $12, $28, $98, $60, $10, $28, $ab, $50, $1a, $28
	db $ab, $58, $18, $28, $ab, $60, $16, $28, $c8, $58, $1e, $28, $c8, $65, $1c, $29
	db $ff
Data_06_5c15:
	db $8b, $60, $12, $28, $8b, $68, $10, $28, $9b, $60, $18, $28, $9b, $68, $16, $28
	db $9b, $70, $14, $28, $b0, $60, $1e, $2a, $b8, $68, $1c, $29, $b8, $70, $1a, $29
	db $a0, $20, $2c, $29, $a0, $28, $28, $29, $a0, $30, $24, $29, $b0, $28, $2a, $29
	db $b0, $30, $26, $28, $a8, $38, $20, $29, $b8, $38, $22, $2a, $ff

Call_06_5c52:
	ld a, [wC383]
	and a
	jr nz, Jump_06_5c5d
	ld de, Data_06_5bf4
	jr Jump_06_5c60
Jump_06_5c5d:
	ld de, Data_06_5c15
Jump_06_5c60:
	ld hl, wC000
	ld b, $00
Jump_06_5c65:
	ld a, [de]
	cp $ff
	jr z, Jump_06_5c6f
	ld [hli], a
	inc de
	inc b
	jr Jump_06_5c65
Jump_06_5c6f:
	ldh a, [hFFBA]
	ld c, a
	ld de, $0004
	ld hl, wC000
	srl b
	srl b
Jump_06_5c7c:
	ld a, [hl]
	sub c
	ld [hl], a
	add hl, de
	dec b
	jr nz, Jump_06_5c7c
	ret

Call_06_5c84:
	ldh a, [hFFB6]
	rst $00
JumpTable_06_5c87:
	dw Jump_06_5c8f
	dw Jump_06_6280
	dw Jump_06_62eb
	dw Jump_06_62fe
Jump_06_5c8f:
	ld a, $06
	rst $10
	dwb Call_04_51a4
	ld a, [wC1AD]
	dec a
	ld [wC1AD], a
	ret nz
	ld a, [wC160]
	and a
	jr nz, Jump_06_5ca8
	ld hl, hFFB6
	inc [hl]
	ret
Jump_06_5ca8:
	xor a
	ldh [hFFB6], a
	ld a, $39
	ldh [hGameState], a
	ret
Data_06_5cb0:
	ds 32, $00
	db $7f, $7f, $0e, $0e, $0e, $0e, $0e, $0e, $0e, $0e, $0e, $0e, $0e, $0e, $0e, $0e
	db $dc, $dc, $1c, $1c, $1c, $1c, $1c, $1c, $1f, $1f, $1c, $1c, $1c, $1c, $1c, $1c
	db $00, $00, $00, $00, $00, $00, $00, $00, $c7, $c7, $ee, $ee, $ee, $ee, $ee, $ee
	db $07, $07, $07, $07, $07, $07, $07, $07, $c7, $c7, $e7, $e7, $e7, $e7, $e7, $e7
	db $f8, $f8, $00, $00, $00, $00, $00, $00, $03, $03, $fb, $fb, $03, $03, $03, $03
	db $00, $00, $00, $00, $00, $00, $00, $00, $f0, $f0, $b9, $b9, $bb, $bb, $bb, $bb
	db $1c, $1c, $1c, $1c, $1c, $1c, $1c, $1c, $1c, $1c, $fc, $fc, $9c, $9c, $9c, $9c
	ds 16, $00
	db $61, $61, $f3, $f3, $ff, $ff, $ed, $ed, $ed, $ed, $ed, $ed, $ed, $ed, $ed, $ed
	db $80, $80, $c0, $c0, $ce, $ce, $ce, $ce, $c0, $c0, $ce, $ce, $ce, $ce, $ce, $ce
	db $00, $00, $00, $00, $00, $00, $00, $00, $3e, $3e, $77, $77, $77, $77, $38, $38
	db $00, $00, $00, $00, $00, $00, $00, $00, $3e, $3e, $77, $77, $77, $77, $38, $38
	db $18, $18, $3c, $3c, $3c, $3c, $3c, $3c, $3c, $3c, $3c, $3c, $18, $18, $18, $18
	ds 48, $00
	db $0e, $0e, $0e, $0e, $0e, $0e, $0e, $0e, $0e, $0e, $00, $00, $00, $00, $00, $00
	db $1c, $1c, $1c, $1c, $1c, $1c, $1c, $1c, $1c, $1c, $00, $00, $00, $00, $00, $00
	db $ef, $ef, $ee, $ee, $ee, $ee, $ee, $ee, $e7, $e7, $00, $00, $00, $00, $00, $00
	db $e7, $e7, $07, $07, $e7, $e7, $e7, $e7, $c7, $c7, $00, $00, $00, $00, $00, $00
	db $03, $03, $03, $03, $03, $03, $03, $03, $fb, $fb, $00, $00, $00, $00, $00, $00
	db $bb, $bb, $bb, $bb, $bb, $bb, $bb, $bb, $bb, $bb, $00, $00, $00, $00, $00, $00
	db $9c, $9c, $9c, $9c, $9c, $9c, $9c, $9c, $fc, $fc
	ds 22, $00
	db $ed, $ed, $ed, $ed, $e1, $e1, $e1, $e1, $e1, $e1, $00, $00, $00, $00, $00, $00
	db $ce, $ce, $ce, $ce, $ce, $ce, $ce, $ce, $ce, $ce, $00, $00, $00, $00, $00, $00
	db $1c, $1c, $0e, $0e, $77, $77, $77, $77, $3e, $3e, $00, $00, $00, $00, $00, $00
	db $1c, $1c, $0e, $0e, $77, $77, $77, $77, $3e, $3e, $00, $00, $00, $00, $00, $00
	db $00, $00, $18, $18, $3c, $3c, $3c, $3c, $18, $18
	ds 278, $00
Data_06_5fb0:
	ds 166, $80
	db $82, $83, $84, $85, $86, $87, $88, $80, $80, $80, $80, $80, $80, $80, $80, $80
	db $80, $80, $80, $80, $92, $93, $94, $95, $96, $97, $98
	ds 167, $80
	ds 360, $00
Jump_06_6280:
	call DisableLCD
	ld a, $00
	ldh [rIE], a
	ld hl, Data_06_5cb0
	ld de, $8800
	ld bc, $0300
	call Call_1441
	ld a, $07
	ldh [rSVBK], a
	ld a, $00
	ld hl, wDF80
	ld b, $06
Jump_06_629e:
	ld [hli], a
	dec b
	jr nz, Jump_06_629e
	ld [hl], $ff
	inc hl
	ld [hl], $ff
	inc a
	ldh [hFFC0], a
	xor a
	ldh [rSVBK], a
	ld hl, wDF80
	ld b, $20
Jump_06_62b2:
	ld [hl], $ff
	inc hl
	ld [hl], $7f
	inc hl
	dec b
	jr nz, Jump_06_62b2
	call Call_128d
	ld a, $06
	ld b, a
	ld de, $99c0
	ld hl, Data_06_5fb0
	call Call_0f56
	ld a, $00
	ld [wC0C4], a
	ldh [hFFB8], a
	ldh [hFFB9], a
	ldh [hFFBB], a
	ld a, $70
	ldh [hFFBA], a
	ld a, $20
	ld [wC1AD], a
	ld a, $01
	ldh [rIE], a
	ld a, $87
	ldh [rLCDC], a
	ld hl, hFFB6
	inc [hl]
	ret
Jump_06_62eb:
	ld a, $06
	rst $10
	dwb Call_04_5221
	ld a, [wC1AD]
	dec a
	ld [wC1AD], a
	ret nz
	ld hl, hFFB6
	inc [hl]
	ret
Jump_06_62fe:
	ldh a, [hJoypadPressed]
	and $01
	ret z
	ld a, $00
	and a
	jr nz, Jump_06_6313
	ld a, [wC1B0]
	and a
	jr nz, Jump_06_6323
	ld a, $14
	ldh [hGameState], a
	ret
Jump_06_6313:
	ld a, [wC362]
	and $80
	jr nz, Jump_06_631e
	ld a, $02
	jr Jump_06_6320
Jump_06_631e:
	ld a, $04
Jump_06_6320:
	ld [wC1B0], a
Jump_06_6323:
	ld a, $ff
	ld [wDE68], a
	xor a
	ld [wC168], a
	ld a, $20
	ld [wC1AD], a
	ld a, $1c
	ldh [hGameState], a
	ret
Data_06_6336:
	db $00, $40, $02, $8d, $4e, $02, $8d, $4e, $02, $58, $57, $02, $e9, $40, $06, $e9
	db $40, $06, $e9, $40, $06, $e9, $40, $06, $88, $4a, $07, $00, $40, $02, $00, $40
	db $02, $00, $40, $02, $00, $40, $02, $00, $40, $02, $5b, $59, $08, $5b, $59, $08
	db $5b, $59, $08, $5b, $59, $08, $5b, $59, $08, $5b, $59, $08, $5b, $59, $08, $5b
	db $59, $08, $7a, $5a, $02, $f4, $5e, $02, $9f, $60, $02, $05, $64, $02, $38, $6d
	db $02, $c6, $44, $06, $00, $40, $02, $00, $40, $02, $58, $42, $06, $00, $40, $02
	db $00, $40, $02, $00, $40, $08, $00, $40, $02, $b0, $42, $08, $00, $40, $02, $82
	db $45, $08, $82, $45, $08, $82, $45, $08, $82, $45, $08, $82, $45, $08, $82, $45
	db $08, $4a, $49, $08, $fa, $5b, $08, $2a, $4b, $08, $00, $40, $02, $00, $40, $02
	db $8d, $4e, $02, $e9, $79, $02, $06, $47, $07, $63, $62, $08, $00, $40, $02, $d2
	db $52, $08, $f2, $5e, $08, $00, $40, $06, $cb, $56, $08, $cb, $56, $08, $cb, $56
	db $08, $d1, $58, $08, $00, $40, $02, $00, $40, $02, $00, $40, $02, $00, $40, $02
	db $00, $40, $02, $a2, $42, $07, $00, $40, $02, $00, $40, $02, $00, $40, $02, $1a
	db $51, $07, $4c, $43, $06, $00, $40, $02, $f4, $48, $06, $f4, $48, $06, $f4, $48
	db $06, $f4, $48, $06, $f4, $5b, $08, $04, $59, $08, $04, $59, $08, $03, $6f, $02
	db $03, $6f, $02, $03, $6f, $02, $03, $6f, $02, $03, $6f, $02, $03, $6f, $02, $4a
	db $70, $02, $4a, $70, $02, $4a, $70, $02, $4a, $70, $02, $4a, $70, $02, $4a, $70
	db $02, $4a, $70, $02, $4a, $70, $02, $4a, $70, $02, $4a, $70, $02, $9a, $7c, $02
	db $9a, $7c, $02, $9a, $7c, $02, $9a, $7c, $02, $4a, $70, $02
Data_06_6462:
	db $f5, $44, $02, $df, $4e, $02, $df, $4e, $02, $77, $57, $02, $99, $41, $06, $99
	db $41, $06, $99, $41, $06, $99, $41, $06, $1c, $4b, $07, $e0, $49, $06, $0f, $48
	db $02, $1d, $4a, $02, $a6, $40, $02, $05, $59, $02, $a2, $59, $08, $a2, $59, $08
	db $a2, $59, $08, $a2, $59, $08, $a2, $59, $08, $a2, $59, $08, $a2, $59, $08, $a2
	db $59, $08, $ff, $5a, $02, $66, $5f, $02, $6e, $61, $02, $ac, $64, $02, $6a, $6d
	db $02, $65, $45, $06, $e4, $75, $02, $2c, $77, $02, $73, $42, $06, $35, $78, $02
	db $44, $4a, $06, $3a, $40, $08, $d6, $41, $08, $34, $43, $08, $79, $44, $08, $2d
	db $46, $08, $2d, $46, $08, $2d, $46, $08, $2d, $46, $08, $2d, $46, $08, $2d, $46
	db $08, $59, $49, $08, $ab, $5c, $08, $a5, $4b, $08, $a9, $4f, $08, $9e, $50, $08
	db $df, $4e, $02, $ee, $79, $02, $b4, $47, $07, $75, $62, $08, $7b, $52, $08, $35
	db $53, $08, $ac, $5f, $08, $45, $40, $06, $6c, $57, $08, $6c, $57, $08, $6c, $57
	db $08, $e4, $58, $08, $75, $7a, $02, $fd, $7a, $02, $d4, $7b, $02, $8e, $65, $06
	db $79, $40, $07, $d4, $42, $07, $f3, $43, $07, $4e, $44, $07, $4e, $49, $07, $2b
	db $51, $07, $77, $43, $06, $7b, $48, $06, $00, $40, $02, $00, $40, $02, $00, $40
	db $02, $00, $40, $02, $ab, $5c, $08, $00, $40, $02, $00, $40, $02, $5e, $6f, $02
	db $5e, $6f, $02, $5e, $6f, $02, $5e, $6f, $02, $5e, $6f, $02, $5e, $6f, $02, $d1
	db $70, $02, $d1, $70, $02, $d1, $70, $02, $d1, $70, $02, $d1, $70, $02, $d1, $70
	db $02, $d1, $70, $02, $d1, $70, $02, $d1, $70, $02, $d1, $70, $02, $f6, $7c, $02
	db $f6, $7c, $02, $f6, $7c, $02, $f6, $7c, $02, $d1, $70, $02
	ds 2674, $00
Data_06_7000:
	ds 720, $00
Data_06_72d0:
	ds 720, $00
Data_06_75a0:
	ds 1440, $00
Data_06_7b40:
	ds 1216, $00
