; Disassembled from Super Mario Bros. Deluxe (USA, Europe)
SECTION "ROM Bank $08", ROMX[$4000], BANK[$08]


Func_08_4000:
	ld de, $0000
Jump_08_4003:
	ld a, e
	cp c
	jr z, Jump_08_4021
	ld hl, wD000
	add hl, de
	ld a, [hl]
	and a
	jr z, Jump_08_4021
	ld hl, wD00F
	add hl, de
	ld a, [hl]
	cp $22
	jr nz, Jump_08_4021
	ld hl, wD11D
	add hl, bc
	ld a, $01
	ld [hl], a
	jr Jump_08_4035
Jump_08_4021:
	inc e
	ld a, e
	cp $0f
	jr nz, Jump_08_4003
	ld a, [wC162]
	ld [wC185], a
	ld a, [wC182]
	or $04
	ld [wC182], a
Jump_08_4035:
	ret
Data_08_4036:
	db $10, $60, $20, $48

Func_08_403a:
	call Call_25cb
	jp c, Jump_08_40bf
	ld hl, wD11D
	add hl, bc
	ld a, [hl]
	and a
	jp nz, Jump_08_40bf
	xor a
	ldh [hFF97], a
	ld e, a
	ld d, a
Jump_08_404e:
	ld hl, wD000
	add hl, de
	ld a, [hl]
	and a
	jr z, Jump_08_4077
	ld hl, wD00F
	add hl, de
	ld a, [hl]
	cp $22
	jr nz, Jump_08_4077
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
	jr nz, Jump_08_4077
	ld hl, hFF97
	inc [hl]
Jump_08_4077:
	inc e
	ld a, e
	cp $0f
	jr nz, Jump_08_404e
	ldh a, [hFF97]
	cp $02
	jr z, Jump_08_40bf
	call Call_10e4
	ld hl, wD02D
	add hl, bc
	push hl
	ld hl, wD01E
	add hl, bc
	ldh a, [hFFA7]
	sub [hl]
	pop hl
	ldh a, [hFFA8]
	sbc a, [hl]
	bit 7, a
	jp nz, Jump_08_40bf
	ld hl, wD096
	add hl, bc
	ld a, [hl]
	and a
	jp nz, Jump_08_40be
	push hl
	ldh a, [hFFBC]
	srl a
	srl a
	and $03
	ld e, a
	ld d, $00
	ld hl, Data_08_4036
	add hl, de
	ld a, [hl]
	pop hl
	ld [hl], a
	push bc
	push hl
	call Call_08_40ec
	pop hl
	pop bc
Jump_08_40be:
	dec [hl]
Jump_08_40bf:
	ret
Data_08_40c0:
	db $90, $40, $50, $90, $40, $60, $60, $80, $2c, $4c, $8c, $ac, $80, $50, $a0, $78
Data_08_40d0:
	db $70, $20, $30, $70, $20, $40, $40, $60, $10, $30, $70, $90, $60, $30, $80, $58
Data_08_40e0:
	db $0e, $05, $06, $0e, $1e, $22, $12, $0e, $20, $24, $1a, $16

Call_08_40ec:
	xor a
	ldh [hFF97], a
	ld de, $000e
Jump_08_40f2:
	ld hl, wD00F
	add hl, de
	ld a, [hl]
	cp $23
	jr nz, Jump_08_40ff
	ld hl, hFF97
	inc [hl]
Jump_08_40ff:
	dec e
	bit 7, e
	jr z, Jump_08_40f2
	ld e, $02
	ld a, [wC163]
	cp $1f
	jr z, Jump_08_4113
	inc e
	cp $06
	jr z, Jump_08_4113
	inc e
Jump_08_4113:
	ldh a, [hFF97]
	cp e
	ret nc
	ld a, $23
	call Call_26be
	jp c, Jump_08_41c5
	push de
	ldh a, [hFFBC]
	and $03
	ldh [hFF97], a
	ldh [hFF98], a
	ld c, $00
	ldh a, [hFFAB]
	cp $00
	jr z, Jump_08_413e
	ld c, $04
	bit 7, a
	jr z, Jump_08_4138
	cpl
	inc a
Jump_08_4138:
	cp $19
	jr c, Jump_08_413e
	sla c
Jump_08_413e:
	ldh a, [hFF97]
	add a, c
	ldh [hFF97], a
	ldh a, [hFF98]
	add a, c
	ld e, a
	ld d, $00
	ld hl, Data_08_40e0
	add hl, de
	ld a, [hl]
	ldh [hFFA5], a
	ld a, $00
	ldh [hFFA2], a
	ldh a, [hFFAB]
	and a
	jr nz, Jump_08_4169
	ldh a, [hFF97]
	and $02
	jr z, Jump_08_4169
	ldh a, [hFFA5]
	cpl
	inc a
	ldh [hFFA5], a
	ld a, $01
	ldh [hFFA2], a
Jump_08_4169:
	ldh a, [hFF97]
	and $0f
	ld e, a
	ld d, $00
	and $02
	jr z, Jump_08_4183
	ld hl, Data_08_40c0
	add hl, de
	ldh a, [hFFA7]
	add a, [hl]
	ldh [hFFA3], a
	ldh a, [hFFA8]
	adc a, $00
	jr Jump_08_4190
Jump_08_4183:
	ld hl, Data_08_40d0
	add hl, de
	ldh a, [hFFA7]
	sub [hl]
	ldh [hFFA3], a
	ldh a, [hFFA8]
	sbc a, $00
Jump_08_4190:
	ldh [hFFA4], a
	pop de
	ld hl, wD195
	add hl, de
	ldh a, [hFFA2]
	ld [hl], a
	ld hl, wD01E
	add hl, de
	ldh a, [hFFA3]
	ld [hl], a
	ld hl, wD02D
	add hl, de
	ldh a, [hFFA4]
	ld [hl], a
	ld hl, wD05A
	add hl, de
	ldh a, [hFFA5]
	ld [hl], a
	ld hl, wD03C
	add hl, de
	ld [hl], $00
	ld hl, wD04B
	add hl, de
	ld [hl], $01
	ld hl, wD069
	add hl, de
	ld [hl], $c9
	ld a, $4f
	ldh [hFFF2], a
Jump_08_41c5:
	ret
Data_08_41c6:
	db $4a, $06, $4c, $06, $4e, $06, $4c, $06, $4c, $26, $4a, $26, $4c, $26, $4e, $26

Func_08_41d6:
	call Call_25cb
	jp c, Jump_08_428d
	call Call_2920
	jp c, Jump_08_428d
	ld hl, wD069
	add hl, bc
	ld a, [hl]
	bit 7, a
	jr nz, Jump_08_4201
	ld hl, wD04B
	add hl, bc
	ld a, [hl]
	cp $01
	jr nz, Jump_08_4201
	ld a, $00
	ld hl, wD000
	add hl, bc
	ld [hl], a
	ld hl, wD00F
	add hl, bc
	ld [hl], a
	ret
Jump_08_4201:
	ldh a, [hFrameCounter]
	and $01
	jr nz, Jump_08_420f
	ld hl, wD069
	add hl, bc
	ld a, [hl]
	add a, $01
	ld [hl], a
Jump_08_420f:
	call Call_1a3d
	call Call_1a79
	call Call_1d21
	jr nc, Jump_08_4279
	ld e, a
	ld a, [wC1DA]
	ld hl, wC1DB
	or [hl]
	jr nz, Jump_08_426a
	ld a, e
	cp $02
	jr z, Jump_08_4262
	ld hl, wD069
	add hl, bc
	ld a, [hl]
	bit 7, a
	jr nz, Jump_08_423b
	ld a, e
	and a
	jr z, Jump_08_4262
	call Call_2189
	jr nc, Jump_08_4262
Jump_08_423b:
	ld a, $00
	ld hl, wD05A
	add hl, bc
	ld [hl], a
	ld hl, wD069
	add hl, bc
	ld [hl], a
	inc a
	ld hl, wD1A4
	add hl, bc
	ld [hl], a
	ld hl, wD000
	add hl, bc
	ld a, $03
	ld [hl], a
	call Call_25f8
	ld a, $01
	call Call_2e90
	ld hl, wC42B
	set 6, [hl]
	ret
Jump_08_4262:
	ld a, $08
	rst $10
	dwb Call_0b_4074
	jr Jump_08_4279
Jump_08_426a:
	ld hl, wD000
	add hl, bc
	ld a, $03
	ld [hl], a
	call Call_1965
	ld hl, wC42B
	set 6, [hl]
Jump_08_4279:
	ld hl, wD096
	add hl, bc
	ld a, [hl]
	dec [hl]
	and a
	jr nz, Jump_08_428d
	ld [hl], $04
	ld hl, wD177
	add hl, bc
	ld a, [hl]
	inc a
	and $01
	ld [hl], a
Jump_08_428d:
	ld hl, wD177
	add hl, bc
	ld a, [hl]
	sla a
	sla a
	ld e, a
	ld d, $00
	ld hl, wD195
	add hl, bc
	ld a, [hl]
	sla a
	sla a
	sla a
	ld l, a
	ld h, $00
	add hl, de
	ld de, Data_08_41c6
	add hl, de
	call Call_27bd
	ret

Func_08_42b0:
	call Call_10e4
	and $1f
	add a, $20
	ld hl, wD096
	add hl, bc
	ld [hl], a
	call Call_08_42c8
	ret nc
	ld a, $01
	ldh [hFFA6], a
	call Call_08_43b7
	ret

Call_08_42c8:
	ld a, [wD2F9]
	bit 7, a
	jr z, Jump_08_42da
	bit 0, a
	ld hl, wD2F9
	ld [hl], $00
	jr nz, Jump_08_432f
	jr Jump_08_432d
Jump_08_42da:
	ld hl, wD02D
	add hl, bc
	ld a, [hl]
	and $0f
	or $d0
	ld d, a
	ld hl, wD01E
	add hl, bc
	ld a, [hl]
	swap a
	ldh [hFF97], a
	ld hl, wD03C
	add hl, bc
	ld a, [hl]
	ld hl, hFF97
	or [hl]
	ld l, a
	ld h, d
	push hl
	ld e, $02
	ld hl, wD02D
	add hl, bc
	ld a, [hl]
	and $f0
	jr z, Jump_08_4306
	ld e, $03
Jump_08_4306:
	ld a, e
	ldh [rSVBK], a
	pop hl
Jump_08_430a:
	ld a, l
	add a, $10
	ld l, a
	and $f0
	jr z, Jump_08_432a
	ld a, [hl]
	cp $24
	jr nz, Jump_08_430a
	xor a
	ldh [rSVBK], a
	ld hl, wD2F9
	ld [hl], $80
	ldh a, [hFrameCounter]
	and $01
	jr z, Jump_08_432f
	ld hl, wD2F9
	set 0, [hl]
Jump_08_432a:
	xor a
	ldh [rSVBK], a
Jump_08_432d:
	scf
	ret
Jump_08_432f:
	scf
	ccf
	ret
Data_08_4332:
	db $0f, $07

Func_08_4334:
	call Call_25cb
	jp c, Jump_08_43eb
	call Call_2920
	jp c, Jump_08_43eb
	ld a, [wD2F8]
	and a
	ld e, a
	ld d, $00
	ld hl, Data_08_4332
	add hl, de
	call Call_10e4
	and [hl]
	cp $03
	ret nc
	ld hl, wD096
	add hl, bc
	ld a, [hl]
	and a
	jr z, Jump_08_435d
	dec a
	ld [hl], a
	ret
Jump_08_435d:
	call Call_10e4
	and $1f
	add a, $20
	ld hl, wD096
	add hl, bc
	ld [hl], a
	ldh a, [hFFA7]
	add a, $08
	ldh [hFF97], a
	ldh a, [hFFA8]
	adc a, $00
	ldh [hFF98], a
	ld hl, wD02D
	add hl, bc
	push hl
	ld hl, wD01E
	add hl, bc
	ld a, [hl]
	add a, $08
	ldh [hFF99], a
	pop hl
	ld a, [hl]
	adc a, $00
	ldh [hFF9A], a
	ld hl, hFF99
	ldh a, [hFF97]
	sub [hl]
	ldh [hFF97], a
	ld hl, hFF9A
	ldh a, [hFF98]
	sbc a, [hl]
	ldh [hFF98], a
	bit 7, a
	jr z, Jump_08_43aa
	ldh a, [hFF97]
	xor $ff
	inc a
	ldh [hFF97], a
	ldh a, [hFF98]
	xor $ff
	ldh [hFF98], a
Jump_08_43aa:
	and a
	jr nz, Jump_08_43b4
	ldh a, [hFF97]
	cp $29
	jr nc, Jump_08_43b4
	ret
Jump_08_43b4:
	xor a
	ldh [hFFA6], a

Call_08_43b7:
	ld de, $0000
	ld hl, wD02D
	add hl, bc
	ld a, [hl]
	ldh [hFF98], a
	ld hl, wD01E
	add hl, bc
	ld a, [hl]
	ldh [hFF97], a
	ld hl, hFFA7
	sub [hl]
	ld hl, hFFA8
	ldh a, [hFF98]
	sbc a, [hl]
	bit 7, a
	jr z, Jump_08_43d7
	inc e
Jump_08_43d7:
	ld a, e
	ldh [hFF9B], a
	ld hl, wD03C
	add hl, bc
	ld a, [hl]
	ldh [hFF99], a
	ld hl, wD04B
	add hl, bc
	ld a, [hl]
	ldh [hFF9A], a
	call Call_08_43ee
Jump_08_43eb:
	ret
Data_08_43ec:
	db $f0, $10

Call_08_43ee:
	ldh a, [hFFA6]
	and a
	jr nz, Jump_08_441d

Call_08_43f3:
	ld a, $00
	ld [wD2E4], a
	ld de, $0000
Jump_08_43fb:
	ld hl, wD000
	add hl, de
	ld a, [hl]
	and a
	jr z, Jump_08_4410
	ld hl, wD00F
	add hl, de
	ld a, [hl]
	cp $25
	jr nz, Jump_08_4410
	ld hl, wD2E4
	inc [hl]
Jump_08_4410:
	inc e
	ld a, e
	cp $0f
	jr nz, Jump_08_43fb
	ld a, [wD2E4]
	cp $02
	jr nc, Jump_08_4468
Jump_08_441d:
	ld a, $25
	call Call_26be
	jr c, Jump_08_4468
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
	ld hl, wD04B
	add hl, de
	ldh a, [hFF9A]
	ld [hl], a
	ld hl, wD1B3
	add hl, de
	ldh a, [hFF97]
	ld [hl], a
	ld hl, wD1C2
	add hl, de
	ldh a, [hFF98]
	ld [hl], a
	ld hl, wD195
	add hl, de
	ldh a, [hFF9B]
	ld [hl], a
	push de
	ld e, a
	ld d, $00
	ld hl, Data_08_43ec
	add hl, de
	pop de
	ld a, [hl]
	ld hl, wD05A
	add hl, de
	ld [hl], a
	ld a, $4b
	ldh [hFFF2], a
Jump_08_4468:
	ret
Data_08_4469:
	db $58, $29, $56, $29, $56, $09, $58, $09, $58, $a9, $56, $a9, $56, $89, $58, $89

Func_08_4479:
	call Call_25cb
	jp c, Jump_08_4491
	call Call_2920
	jp c, Jump_08_4491
	call Call_29da
	call Call_1a3d
	call Call_1a79
	call Call_08_44fb
Jump_08_4491:
	ld de, $0000
	ld hl, wD11D
	add hl, bc
	ld a, [hl]
	and a
	jr nz, Jump_08_44e6
	ld hl, wD1B3
	add hl, bc
	ld a, [hl]
	ldh [hFF97], a
	ld hl, wD1C2
	add hl, bc
	ld a, [hl]
	ldh [hFF98], a
	ld hl, wD02D
	add hl, bc
	push hl
	ld hl, wD01E
	add hl, bc
	ldh a, [hFF97]
	sub [hl]
	ldh [hFF97], a
	pop hl
	ldh a, [hFF98]
	sbc a, [hl]
	ldh [hFF98], a
	bit 7, a
	jr z, Jump_08_44cf
	ldh a, [hFF97]
	xor $ff
	inc a
	ldh [hFF97], a
	ldh a, [hFF98]
	xor $ff
	ldh [hFF98], a
Jump_08_44cf:
	ldh a, [hFF98]
	and a
	jr nz, Jump_08_44e6
	ldh a, [hFF97]
	cp $10
	jr nc, Jump_08_44e6
	ld hl, wD186
	add hl, bc
	ld a, [hl]
	cp $01
	jr z, Jump_08_44e6
	ld de, $0008
Jump_08_44e6:
	ld hl, wD195
	add hl, bc
	ld a, [hl]
	sla a
	sla a
	ld l, a
	ld h, $00
	add hl, de
	ld de, Data_08_4469
	add hl, de
	call Call_27bd
	ret

Call_08_44fb:
	ld hl, wD186
	add hl, bc
	ld a, [hl]
	rst $00
JumpTable_08_4501:
	dw Jump_08_4505
	dw Jump_08_4569
Jump_08_4505:
	call Call_1d21
	jr nc, Jump_08_4568
	ld e, a
	ld a, [wC1DA]
	ld hl, wC1DB
	or [hl]
	jr nz, Jump_08_4538
	ld a, e
	cp $01
	jr nz, Jump_08_452a
	call Call_2189
	jr nc, Jump_08_452a
	call Call_25f8
	ld a, $00
	ld hl, wD05A
	add hl, bc
	ld [hl], a
	jr Jump_08_454f
Jump_08_452a:
	ldh a, [hFrameCounter]
	srl a
	jr nc, Jump_08_4568
	ld a, $08
	rst $10
	dwb Call_0b_4074
	jr Jump_08_4568
Jump_08_4538:
	ld e, $12
	call Call_2fef
	jr c, Jump_08_4541
	ld e, $ee
Jump_08_4541:
	ld hl, wD05A
	add hl, bc
	ld a, e
	ld [hl], a
	ld hl, wD069
	add hl, bc
	ld [hl], $cc
	jr Jump_08_4555
Jump_08_454f:
	xor a
	ld hl, wD069
	add hl, bc
	ld [hl], a
Jump_08_4555:
	ld a, $01
	call Call_2e90
	ld hl, wD186
	add hl, bc
	inc [hl]
	ld a, $45
	ldh [hFFF2], a
	ld hl, wC42B
	set 4, [hl]
Jump_08_4568:
	ret
Jump_08_4569:
	ld hl, wD069
	add hl, bc
	ld a, $04
	add a, [hl]
	bit 7, a
	jr nz, Jump_08_457a
	cp $40
	jr c, Jump_08_457a
	ld a, $40
Jump_08_457a:
	ld [hl], a
	ret
Data_08_457c:
	db $00, $00, $00, $00, $00, $00

Call_08_4582:
	ld hl, wD00F
	add hl, bc
	ld a, [hl]
	sub $26
	ld hl, wD0FF
	add hl, bc
	ld [hl], a
	push af
	cp $05
	jr z, Jump_08_4597
	cp $03
	jr nz, Jump_08_45a0
Jump_08_4597:
	and $01
	swap a
	ld hl, wD0F0
	add hl, bc
	ld [hl], a
Jump_08_45a0:
	pop af
	push af
	and $0e
	srl a
	ld hl, wD186
	add hl, bc
	ld [hl], a
	pop af
	ld e, a
	ld d, $00
	ld hl, Data_08_457c
	add hl, de
	ld a, [hl]
	ld hl, wD02D
	add hl, bc
	push hl
	ld hl, wD01E
	add hl, bc
	add a, [hl]
	ld [hl], a
	pop hl
	ld a, [hl]
	adc a, $00
	ld [hl], a
	call Call_08_45c8
	ret

Call_08_45c8:
	ld hl, wD186
	add hl, bc
	ld a, [hl]
	rst $00
JumpTable_08_45ce:
	dw Jump_08_45d4
	dw Jump_08_45e5
	dw Jump_08_45ec
Jump_08_45d4:
	ld hl, wD11D
	add hl, bc
	ld [hl], $01
	ld hl, wD03C
	add hl, bc
	ld a, [hl]
	ld hl, wD1D1
	add hl, bc
	ld [hl], a
	ret
Jump_08_45e5:
	ld hl, wD05A
	add hl, bc
	ld [hl], $f8
	ret
Jump_08_45ec:
	ret
Data_08_45ed:
	db $3a, $26, $5c, $2e, $40, $26, $60, $2e, $5c, $0e, $3a, $06, $60, $0e, $40, $06
	db $3a, $27, $5c, $2f, $40, $27, $60, $2f, $5c, $0f, $3a, $07, $60, $0f, $40, $07
Data_08_460d:
	db $3c, $26, $5a, $2e, $42, $26, $5e, $2e, $5a, $0e, $3c, $06, $5e, $0e, $42, $06
	db $3c, $27, $5a, $2f, $42, $27, $5e, $2f, $5a, $0f, $3c, $07, $5e, $0f, $42, $07

Func_08_462d:
	call Call_25cb
	jp c, Jump_08_4659
	call Call_2920
	jp c, Jump_08_4659
	call Call_29fc
	call Call_1a3d
	call Call_1a79
	call Call_08_46b1
	ld hl, wD096
	add hl, bc
	ld a, [hl]
	dec [hl]
	and a
	jr nz, Jump_08_4659
	ld [hl], $08
	ld hl, wD177
	add hl, bc
	ld a, [hl]
	inc a
	and $01
	ld [hl], a
Jump_08_4659:
	ld hl, wD177
	add hl, bc
	ld a, [hl]
	sla a
	sla a
	ldh [hFF97], a
	ld hl, wD0F0
	add hl, bc
	ld e, [hl]
	ld d, $00
	ld hl, wD195
	add hl, bc
	ld a, [hl]
	sla a
	sla a
	sla a
	ld l, a
	ld h, $00
	add hl, de
	ldh a, [hFF97]
	ld e, a
	add hl, de
	push hl
	ld de, Data_08_45ed
	add hl, de
	call Call_27bd
	ld hl, wD01E
	add hl, bc
	ld a, [hl]
	ldh [hFF98], a
	ld hl, wD02D
	add hl, bc
	ld a, [hl]
	ldh [hFF99], a
	ld hl, wD04B
	add hl, bc
	push hl
	ld hl, wD03C
	add hl, bc
	ld a, [hl]
	sub $10
	ldh [hFF97], a
	pop hl
	ld a, [hl]
	sbc a, $00
	ldh [hFF9B], a
	pop hl
	ld de, Data_08_460d
	add hl, de
	call Call_2769
	ret

Call_08_46b1:
	ld hl, wD186
	add hl, bc
	ld a, [hl]
	rst $00
JumpTable_08_46b7:
	dw Jump_08_46c3
	dw Jump_08_47c6
	dw Jump_08_4890
Data_08_46bd:
	db $02, $02, $02, $03, $02, $03
Jump_08_46c3:
	ld hl, wD11D
	add hl, bc
	ld a, [hl]
	bit 7, a
	jr nz, Jump_08_46f5
	ld hl, wD069
	add hl, bc
	add a, [hl]
	bit 7, a
	jr nz, Jump_08_46e9
	cp $10
	jr c, Jump_08_46eb
	ld hl, wD1D1
	add hl, bc
	ld a, [hl]
	add a, $60
	ld hl, wD03C
	add hl, bc
	cp [hl]
	ld a, $10
	jr c, Jump_08_4712
Jump_08_46e9:
	jr Jump_08_471d
Jump_08_46eb:
	ld e, a
	ldh a, [hFrameCounter]
	and $07
	jr nz, Jump_08_4722
	ld a, e
	jr Jump_08_471d
Jump_08_46f5:
	ld hl, wD069
	add hl, bc
	add a, [hl]
	bit 7, a
	jr z, Jump_08_471d
	cp $f1
	jr nc, Jump_08_46eb
	ld hl, wD1D1
	add hl, bc
	ld a, [hl]
	add a, $08
	ld hl, wD03C
	add hl, bc
	cp [hl]
	ld a, $f0
	jr c, Jump_08_471d
Jump_08_4712:
	push af
	ld hl, wD11D
	add hl, bc
	ld a, [hl]
	xor $ff
	inc a
	ld [hl], a
	pop af
Jump_08_471d:
	ld hl, wD069
	add hl, bc
	ld [hl], a
Jump_08_4722:
	call Call_1d21
	jr nc, Jump_08_476c
	ld e, a
	ld a, [wC1DA]
	ld hl, wC1DB
	or [hl]
	jr nz, Jump_08_4762
	ldh a, [hFFC2]
	and $0f
	cp $02
	jr z, Jump_08_4754
	ld a, e
	cp $02
	jr z, Jump_08_4754
	ld hl, wD069
	add hl, bc
	ld a, [hl]
	bit 7, a
	jr nz, Jump_08_4750
	ld a, e
	and a
	jr z, Jump_08_4754
	call Call_2189
	jr nc, Jump_08_4754
Jump_08_4750:
	call Call_08_476d
	ret
Jump_08_4754:
	ldh a, [hFrameCounter]
	srl a
	jr nc, Jump_08_476c
	ld a, $08
	rst $10
	dwb Call_0b_4074
	jr Jump_08_476c
Jump_08_4762:
	ld hl, wD000
	add hl, bc
	ld a, $03
	ld [hl], a
	call Call_1965
Jump_08_476c:
	ret

Call_08_476d:
	call Call_2fef
	ld a, $08
	jr c, Jump_08_4776
	ld a, $f8
Jump_08_4776:
	ld hl, wD05A
	add hl, bc
	ld [hl], a
	xor a
	ld hl, wD069
	add hl, bc
	ld [hl], a
	ld hl, wD177
	add hl, bc
	ld [hl], a
	ld hl, wD11D
	add hl, bc
	ld [hl], a
	ld hl, wD168
	add hl, bc
	ld [hl], a
	ld hl, wD186
	add hl, bc
	ld [hl], a
	ld hl, wD0FF
	add hl, bc
	ld e, [hl]
	ld d, $00
	ld hl, Data_08_46bd
	add hl, de
	ld a, [hl]
	ld hl, wD00F
	add hl, bc
	ld [hl], a
	ld hl, Data_08_47c0
	add hl, de
	ld a, [hl]
	ld hl, wD0E1
	add hl, bc
	ld [hl], a
	ld hl, wD20D
	add hl, bc
	ld [hl], $08
	call Call_25f8
	call Call_2e64
	call Call_2707
	ret
Data_08_47c0:
	db $00, $00, $00, $01, $00, $01
Jump_08_47c6:
	ld hl, wD069
	add hl, bc
	ld a, [hl]
	add a, $02
	bit 7, a
	jr nz, Jump_08_47d7
	cp $20
	jr c, Jump_08_47d7
	ld a, $20
Jump_08_47d7:
	ld [hl], a
	call Call_1d21
	jp nc, Jump_08_481a
	ld e, a
	ld a, [wC1DA]
	ld hl, wC1DB
	or [hl]
	jr nz, Jump_08_4810
	ld a, e
	cp $02
	jr z, Jump_08_47fa
	ld a, e
	and a
	jr z, Jump_08_47fa
	call Call_2189
	jr nc, Jump_08_47fa
	call Call_08_476d
	ret
Jump_08_47fa:
	ldh a, [hFrameCounter]
	srl a
	jr nc, Jump_08_481a
	push bc
	ld a, $08
	rst $10
	dwb Call_0b_4074
	pop bc
	call Call_26a8
	call Call_3000
	jr Jump_08_481a
Jump_08_4810:
	ld hl, wD000
	add hl, bc
	ld a, $03
	ld [hl], a
	call Call_1965
Jump_08_481a:
	ld hl, wD23A
	add hl, bc
	ld a, [hl]
	and a
	jr z, Jump_08_4825
	dec [hl]
	jr Jump_08_4850
Jump_08_4825:
	call Call_218b
	jr nc, Jump_08_4850
	ld hl, wD00F
	add hl, de
	ld a, [hl]
	cp $2e
	jr z, Jump_08_4850
	ld hl, wD05A
	add hl, bc
	ld a, [hl]
	xor $ff
	inc a
	ld [hl], a
	ld hl, wD23A
	add hl, bc
	ld [hl], $10
	ld de, $0000
	bit 7, a
	jr nz, Jump_08_484a
	inc e
Jump_08_484a:
	ld hl, wD195
	add hl, bc
	ld a, e
	ld [hl], a
Jump_08_4850:
	ld e, $00
	ld hl, wD05A
	add hl, bc
	ld a, [hl]
	bit 7, a
	jr nz, Jump_08_485d
	ld e, $10
Jump_08_485d:
	ld a, e
	ldh [hFFA3], a
	ld a, $0c
	ldh [hFFA4], a
	call Call_1c71
	jr nc, Jump_08_4880
	ld hl, wD05A
	add hl, bc
	ld a, [hl]
	xor $ff
	inc a
	ld [hl], a
	ld de, $0000
	bit 7, a
	jr nz, Jump_08_487a
	inc e
Jump_08_487a:
	ld hl, wD195
	add hl, bc
	ld a, e
	ld [hl], a
Jump_08_4880:
	call Call_1bcf
	ldh a, [hFFA5]
	and $03
	jr z, Jump_08_488f
	ld hl, wD069
	add hl, bc
	ld [hl], $cc
Jump_08_488f:
	ret
Jump_08_4890:
	call Call_1d21
	jp nc, Jump_08_48d1
	ld e, a
	ld a, [wC1DA]
	ld hl, wC1DB
	or [hl]
	jr nz, Jump_08_48c7
	ldh a, [hFFC2]
	and $0f
	cp $02
	jr z, Jump_08_48b9
	ld a, e
	cp $02
	jr z, Jump_08_48b9
	and a
	jr z, Jump_08_48b9
	call Call_2189
	jr nc, Jump_08_48b9
	call Call_08_476d
	ret
Jump_08_48b9:
	ldh a, [hFrameCounter]
	srl a
	jr nc, Jump_08_48d1
	ld a, $08
	rst $10
	dwb Call_0b_4074
	jr Jump_08_48d1
Jump_08_48c7:
	ld hl, wD000
	add hl, bc
	ld a, $03
	ld [hl], a
	call Call_1965
Jump_08_48d1:
	ld de, $0001
	ldh a, [hFrameCounter]
	and $03
	jr nz, Jump_08_48f3
	ldh a, [hFrameCounter]
	and $40
	jr nz, Jump_08_48e3
	ld de, rIE
Jump_08_48e3:
	ld hl, wD04B
	add hl, bc
	push hl
	ld a, e
	ld hl, wD03C
	add hl, bc
	add a, [hl]
	ld [hl], a
	pop hl
	ld a, [hl]
	adc a, d
	ld [hl], a
Jump_08_48f3:
	ldh a, [hFrameCounter]
	and $03
	jr nz, Jump_08_4949
	ld hl, wD0D2
	add hl, bc
	ld a, [hl]
	and $01
	jr nz, Jump_08_490e
	ld hl, wD11D
	add hl, bc
	ld a, [hl]
	cp $12
	jr nc, Jump_08_4919
	inc [hl]
	jr Jump_08_492c
Jump_08_490e:
	ld hl, wD11D
	add hl, bc
	ld a, [hl]
	and a
	jr z, Jump_08_4919
	dec [hl]
	jr Jump_08_492c
Jump_08_4919:
	ld hl, wD0D2
	add hl, bc
	inc [hl]
	ld a, [hl]
	and $01
	jr nz, Jump_08_492c
	ld hl, wD195
	add hl, bc
	ld a, [hl]
	inc a
	and $01
	ld [hl], a
Jump_08_492c:
	ld hl, wD11D
	add hl, bc
	ld a, [hl]
	ldh [hFF97], a
	ld hl, wD195
	add hl, bc
	ld a, [hl]
	and a
	jr nz, Jump_08_4942
	ldh a, [hFF97]
	xor $ff
	inc a
	ldh [hFF97], a
Jump_08_4942:
	ld hl, wD05A
	add hl, bc
	ldh a, [hFF97]
	ld [hl], a
Jump_08_4949:
	ret

Func_08_494a:
	ret
Data_08_494b:
	db $3f, $03
Data_08_494d:
	db $26, $09, $26, $29, $2a, $09, $2a, $29
Data_08_4955:
	db $28, $09, $28, $29

Func_08_4959:
	call Call_25cb
	jp c, Jump_08_49e9
	call Call_2920
	jp c, Jump_08_49e9
	call Call_10e4
	ld a, [wC166]
	ld e, a
	ld d, $00
	ld hl, Data_08_494b
	add hl, de
	ldh a, [hFFBC]
	and [hl]
	and a
	jr nz, Jump_08_49a8
	ld a, c
	srl a
	jr nc, Jump_08_498a
	ld a, [wC162]
	cp $53
	jr z, Jump_08_498a
	ld a, [wC1C3]
	ld e, a
	jr Jump_08_49a2
Jump_08_498a:
	ld e, $02
	ld hl, wD02D
	add hl, bc
	push hl
	ld hl, wD01E
	add hl, bc
	ldh a, [hFFA7]
	sub [hl]
	pop hl
	ldh a, [hFFA8]
	sbc a, [hl]
	bit 7, a
	jr z, Jump_08_49a2
	ld e, $00
Jump_08_49a2:
	ld hl, wD195
	add hl, bc
	ld a, e
	ld [hl], a
Jump_08_49a8:
	call Call_08_4a2a
	ld hl, wD03C
	add hl, bc
	push hl
	ld a, [hl]
	ld hl, wD069
	add hl, bc
	sub [hl]
	pop hl
	cp $40
	jr c, Jump_08_49bc
	ld [hl], a
Jump_08_49bc:
	ld hl, wD05A
	add hl, bc
	ld a, [hl]
	ld e, a
	ld hl, wD02D
	add hl, bc
	push hl
	ld hl, wD195
	add hl, bc
	ld a, [hl]
	and a
	jr z, Jump_08_49dd
	ld hl, wD01E
	add hl, bc
	ld a, [hl]
	add a, e
	ld [hl], a
	pop hl
	ld a, [hl]
	adc a, $00
	ld [hl], a
	jr Jump_08_49e9
Jump_08_49dd:
	ld hl, wD01E
	add hl, bc
	ld a, [hl]
	sub e
	ld [hl], a
	pop hl
	ld a, [hl]
	sbc a, $00
	ld [hl], a
Jump_08_49e9:
	ld hl, wD177
	add hl, bc
	ld a, [hl]
	push af
	sla a
	sla a
	ld e, a
	ld d, $00
	ld hl, Data_08_494d
	add hl, de
	call Call_27bd
	pop af
	and a
	jr nz, Jump_08_4a29
	ld hl, wD01E
	add hl, bc
	ld a, [hl]
	ldh [hFF98], a
	ld hl, wD02D
	add hl, bc
	ld a, [hl]
	ldh [hFF99], a
	ld hl, wD04B
	add hl, bc
	push hl
	ld hl, wD03C
	add hl, bc
	ld a, [hl]
	add a, $10
	ldh [hFF97], a
	pop hl
	ld a, [hl]
	adc a, $00
	ldh [hFF9B], a
	ld hl, Data_08_4955
	call Call_2769
Jump_08_4a29:
	ret

Call_08_4a2a:
	ld a, [wC1C5]
	ld [wD2E4], a
	ld a, $00
	ld [wC1C5], a
	call Call_1d21
	ld e, a
	ld a, [wD2E4]
	ld [wC1C5], a
	jr nc, Jump_08_4a9a
	ld a, [wC1DA]
	ld hl, wC1DB
	or [hl]
	jr nz, Jump_08_4a8a
	ldh a, [hFFC2]
	and $0f
	cp $02
	jr z, Jump_08_4a7c
	ld a, e
	cp $02
	jr z, Jump_08_4a7c
	and a
	jr z, Jump_08_4a7c
	xor a
	ld hl, wD05A
	add hl, bc
	ld [hl], a
	ld hl, wD069
	add hl, bc
	ld [hl], a
	inc a
	ld hl, wD1A4
	add hl, bc
	ld [hl], a
	ld hl, wD000
	add hl, bc
	ld a, $03
	ld [hl], a
	call Call_25f8
	ld a, $05
	call Call_2e90
	jr Jump_08_4a94
Jump_08_4a7c:
	ldh a, [hFrameCounter]
	srl a
	jr nc, Jump_08_4a9a
	ld a, $08
	rst $10
	dwb Call_0b_4074
	jr Jump_08_4a9a
Jump_08_4a8a:
	ld hl, wD000
	add hl, bc
	ld a, $03
	ld [hl], a
	call Call_1965
Jump_08_4a94:
	ld hl, wC42A
	set 0, [hl]
	ret
Jump_08_4a9a:
	ldh a, [hFrameCounter]
	and $07
	ldh [hFF97], a
	ld hl, wD186
	add hl, bc
	ld a, [hl]
	bit 1, a
	jr nz, Jump_08_4ae9
	bit 0, a
	jr nz, Jump_08_4ac8
	ldh a, [hFF97]
	and a
	jr nz, Jump_08_4ac7
	ld hl, wD069
	add hl, bc
	ld a, [hl]
	inc a
	ld [hl], a
	ld hl, wD05A
	add hl, bc
	ld [hl], a
	cp $02
	jr c, Jump_08_4ac7
	ld hl, wD186
	add hl, bc
	inc [hl]
Jump_08_4ac7:
	ret
Jump_08_4ac8:
	ldh a, [hFF97]
	and a
	jr nz, Jump_08_4ae8
	ld hl, wD069
	add hl, bc
	ld a, [hl]
	sub $01
	ld [hl], a
	ld hl, wD05A
	add hl, bc
	ld [hl], a
	and a
	jr nz, Jump_08_4ae8
	ld hl, wD186
	add hl, bc
	inc [hl]
	ld hl, wD096
	add hl, bc
	ld [hl], $20
Jump_08_4ae8:
	ret
Jump_08_4ae9:
	ld hl, wD096
	add hl, bc
	ld a, [hl]
	and a
	jr z, Jump_08_4b0a
	dec [hl]
	cp $1a
	jr nz, Jump_08_4afe
	ld hl, wD177
	add hl, bc
	ld [hl], $01
	jr Jump_08_4b1e
Jump_08_4afe:
	cp $04
	jr z, Jump_08_4b04
	jr nc, Jump_08_4b1e
Jump_08_4b04:
	ld hl, wD177
	add hl, bc
	ld [hl], $00
Jump_08_4b0a:
	ld hl, wD03C
	add hl, bc
	ld a, [hl]
	add a, $10
	ld hl, hFFA9
	cp [hl]
	jr c, Jump_08_4b1e
	ld hl, wD186
	add hl, bc
	ld [hl], $00
	ret
Jump_08_4b1e:
	ldh a, [hFF97]
	srl a
	jr c, Jump_08_4b29
	ld hl, wD03C
	add hl, bc
	inc [hl]
Jump_08_4b29:
	ret

Func_08_4b2a:
	ld de, $0000
	ld a, e
	ldh [hFF97], a
Jump_08_4b30:
	ld hl, wD000
	add hl, de
	ld a, [hl]
	and a
	jr z, Jump_08_4b46
	ld hl, wD00F
	add hl, de
	ld a, [hl]
	cp $2e
	jr nz, Jump_08_4b46
	ldh a, [hFF97]
	inc a
	ldh [hFF97], a
Jump_08_4b46:
	inc e
	ld a, e
	cp $0f
	jr nz, Jump_08_4b30
	ldh a, [hFF97]
	cp $02
	jr z, Jump_08_4b88
	ld hl, wD03C
	add hl, bc
	ld a, $08
	add a, [hl]
	ld [hl], a
	ld hl, wD1D1
	add hl, bc
	ld [hl], a
	ld a, c
	ld [wD2F2], a
	ld a, [wC162]
	ld [wC183], a
	ld a, [wC182]
	or $01
	ld [wC182], a
	ld a, [wC160]
	and a
	jr z, Jump_08_4b84
	ld a, [wC163]
	cp $1e
	jr nz, Jump_08_4b84
	ld hl, wD0A5
	add hl, bc
	ld [hl], $70
Jump_08_4b84:
	call Call_08_4dd6
	ret
Jump_08_4b88:
	ld hl, wD14A
	add hl, bc
	ld [hl], $01
	ld a, c
	ld [wD2F3], a
	ld a, [wC162]
	cp $1d
	jr nz, Jump_08_4b9e
	ld a, $00
	ld [wC182], a
Jump_08_4b9e:
	ld hl, wD2A3
	add hl, bc
	ld [hl], $01
	ret

Func_08_4ba5:
	ld hl, wD14A
	add hl, bc
	ld a, [hl]
	and a
	jr z, Jump_08_4bcf
	ld hl, wD02D
	add hl, bc
	push hl
	ld hl, wD01E
	add hl, bc
	ldh a, [hFFA7]
	sub [hl]
	pop hl
	ldh a, [hFFA8]
	sbc a, [hl]
	bit 7, a
	jr nz, Jump_08_4c02
	ld a, [wD2F2]
	ld e, a
	ld d, $00
	ld hl, wD0FF
	add hl, de
	ld [hl], $01
	jr Jump_08_4c02
Jump_08_4bcf:
	call Call_25cb
	jp c, Jump_08_4bff
	ld hl, wD0FF
	add hl, bc
	ld a, [hl]
	and a
	jr z, Jump_08_4bf6
	call Call_2920
	jp nc, Jump_08_4bf6
	ld a, [wD2F3]
	ld e, a
	ld d, $00
	ld a, d
	ld hl, wD00F
	add hl, de
	ld [hl], a
	ld hl, wD000
	add hl, de
	ld [hl], a
	jr Jump_08_4c02
Jump_08_4bf6:
	call Call_1a3d
	call Call_1a79
	call Call_08_4c03
Jump_08_4bff:
	call Call_08_4c13
Jump_08_4c02:
	ret

Call_08_4c03:
	ld hl, wD186
	add hl, bc
	ld a, [hl]
	rst $00
JumpTable_08_4c09:
	dw Jump_08_4c25
	dw Jump_08_4d49
	dw Jump_08_4d7f
	dw Jump_08_4dd2
	dw Jump_08_4d3d

Call_08_4c13:
	ld hl, wD186
	add hl, bc
	ld a, [hl]
	rst $00
JumpTable_08_4c19:
	dw Jump_08_4eb0
	dw Jump_08_4f02
	dw Jump_08_4f30
	dw Jump_08_4eb0
	dw Jump_08_4f02
Data_08_4c23:
	db $15, $21
Jump_08_4c25:
	call Call_08_4dd6
	ld hl, wD0FF
	add hl, bc
	ld a, [hl]
	and a
	jr z, Jump_08_4c3a
	ld hl, wD11D
	add hl, bc
	ld [hl], $00
	ld a, $15
	jr Jump_08_4c3d
Jump_08_4c3a:
	call Call_08_4e04
Jump_08_4c3d:
	ld hl, wD05A
	add hl, bc
	ld [hl], a
	push hl
	ld hl, wD11D
	add hl, bc
	ld a, [hl]
	pop hl
	ld e, $00
	bit 0, a
	jr nz, Jump_08_4c55
	inc e
	ld a, [hl]
	xor $ff
	inc a
	ld [hl], a
Jump_08_4c55:
	ld hl, wD195
	add hl, bc
	ld a, e
	ld [hl], a
	ld hl, wD0FF
	add hl, bc
	ld a, [hl]
	and a
	jr z, Jump_08_4c6b
	ld hl, wD177
	add hl, bc
	ld a, [hl]
	and a
	jr nz, Jump_08_4cc8
Jump_08_4c6b:
	ld hl, wD0A5
	add hl, bc
	ld a, [hl]
	dec [hl]
	cp $70
	jr z, Jump_08_4c83
	and a
	jr nz, Jump_08_4cc8
	ld a, $78
	ld [hl], a
	ld hl, wD177
	add hl, bc
	ld [hl], $01
	jr Jump_08_4cc8
Jump_08_4c83:
	ld de, $0000
	ld a, e
	ldh [hFF97], a
Jump_08_4c89:
	ld hl, wD000
	add hl, de
	ld a, [hl]
	and a
	jr z, Jump_08_4cab
	ld hl, wD00F
	add hl, de
	ld a, [hl]
	cp $19
	jr z, Jump_08_4ca6
	cp $47
	jr z, Jump_08_4ca6
	cp $2f
	jr z, Jump_08_4ca6
	cp $30
	jr nz, Jump_08_4cab
Jump_08_4ca6:
	ldh a, [hFF97]
	inc a
	ldh [hFF97], a
Jump_08_4cab:
	inc e
	ld a, e
	cp $0f
	jr nz, Jump_08_4c89
	ldh a, [hFF97]
	cp $04
	jr c, Jump_08_4cbf
	ld hl, wD0A5
	add hl, bc
	ld [hl], $78
	jr Jump_08_4cc8
Jump_08_4cbf:
	ld hl, wD177
	add hl, bc
	ld [hl], $00
	call Call_08_4f35
Jump_08_4cc8:
	ld hl, wD177
	add hl, bc
	ld a, [hl]
	ld e, a
	ld d, $00
	ld hl, Data_08_4c23
	add hl, de
	ld a, [hl]
	ld hl, wD285
	add hl, bc
	ld [hl], a
	call Call_1d21
	jr nc, Jump_08_4d16
	ld e, a
	ld a, [wC1DA]
	ld hl, wC1DB
	or [hl]
	jr nz, Jump_08_4d07
	ld a, e
	cp $01
	jr z, Jump_08_4cf7
	ldh a, [hFFAC]
	and a
	jr z, Jump_08_4d10
	bit 7, a
	jr nz, Jump_08_4d10
Jump_08_4cf7:
	call Call_2189
	jr nc, Jump_08_4d10
	call Call_08_4d17
	call Call_25f8
	call Call_2e64
	jr Jump_08_4d16
Jump_08_4d07:
	ld a, $01
	call Call_2e90
	call Call_08_4d1a
	ret
Jump_08_4d10:
	ld a, $08
	rst $10
	dwb Call_0b_4074
Jump_08_4d16:
	ret

Call_08_4d17:
	xor a
	jr Jump_08_4d1c

Call_08_4d1a:
	ld a, $dc
Jump_08_4d1c:
	ld hl, wD069
	add hl, bc
	ld [hl], a
	ld hl, wD05A
	add hl, bc
	ld [hl], $00
	ld hl, wD1A4
	add hl, bc
	ld [hl], $01
	ld hl, wD186
	add hl, bc
	ld [hl], $01
	ld a, $45
	ldh [hFFF2], a
	ld hl, wC42B
	set 7, [hl]
	ret
Jump_08_4d3d:
	ld hl, wD186
	add hl, bc
	ld [hl], $01
	ld hl, wD1A4
	add hl, bc
	ld [hl], $01
Jump_08_4d49:
	ld hl, wD069
	add hl, bc
	ld a, [hl]
	add a, $02
	bit 7, a
	jr nz, Jump_08_4d5a
	cp $30
	jr c, Jump_08_4d5a
	ld a, $30
Jump_08_4d5a:
	ld [hl], a
	ld hl, wD04B
	add hl, bc
	ld a, [hl]
	cp $01
	jr z, Jump_08_4d6d
	ld hl, wD03C
	add hl, bc
	ld a, [hl]
	cp $f0
	jr c, Jump_08_4d7e
Jump_08_4d6d:
	ld hl, wD186
	add hl, bc
	inc [hl]
	ld hl, wD0B4
	add hl, bc
	ld [hl], $84
	ld hl, wD0C3
	add hl, bc
	ld [hl], $03
Jump_08_4d7e:
	ret
Jump_08_4d7f:
	ld hl, wD0FF
	add hl, bc
	ld a, [hl]
	and a
	jr nz, Jump_08_4d7e
	ld hl, wD0B4
	add hl, bc
	ld a, [hl]
	dec [hl]
	and a
	jr nz, Jump_08_4dd1
	ld hl, wD0C3
	add hl, bc
	ld a, [hl]
	dec [hl]
	and a
	jr nz, Jump_08_4dd1
	ld a, $00
	ld hl, wD186
	add hl, bc
	ld [hl], a
	ld hl, wD069
	add hl, bc
	ld [hl], a
	ld hl, wD1A4
	add hl, bc
	ld [hl], a
	ld hl, wD02D
	add hl, bc
	push hl
	ld hl, wD01E
	add hl, bc
	ldh a, [hFFB8]
	add a, $b0
	ld [hl], a
	pop hl
	ldh a, [hFFB9]
	adc a, $00
	ld [hl], a
	ld hl, wD1D1
	add hl, bc
	ld a, [hl]
	ld hl, wD03C
	add hl, bc
	ld [hl], a
	ld hl, wD04B
	add hl, bc
	ld [hl], $00
	call Call_08_4dd6
Jump_08_4dd1:
	ret
Jump_08_4dd2:
	call Call_08_4dd6
	ret

Call_08_4dd6:
	ld a, [wC160]
	and a
	jr z, Jump_08_4de7
	ld a, [wC163]
	cp $1e
	jr nz, Jump_08_4de7
	ld a, $89
	jr Jump_08_4dfb
Jump_08_4de7:
	ld hl, hFFBA
	ld a, $70
	sub [hl]
	cp $21
	jr c, Jump_08_4df3
	ld a, $21
Jump_08_4df3:
	ldh [hFF97], a
	ld hl, hFF97
	ld a, $69
	sub [hl]
Jump_08_4dfb:
	ld hl, wD03C
	add hl, bc
	ld [hl], a
	ret
Data_08_4e01:
	db $15, $30, $40

Call_08_4e04:
	ld de, $0000
	ld hl, wD02D
	add hl, bc
	push hl
	ld hl, wD01E
	add hl, bc
	ld a, [hl]
	ld hl, hFFA7
	sub [hl]
	ldh [hFF97], a
	pop hl
	ld a, [hl]
	ld hl, hFFA8
	sbc a, [hl]
	bit 7, a
	jr z, Jump_08_4e29
	ldh a, [hFF97]
	xor $ff
	inc a
	ldh [hFF97], a
	inc e
Jump_08_4e29:
	ldh a, [hFF97]
	cp $3c
	jr c, Jump_08_4e4e
	ld a, $3c
	ldh [hFF97], a
	ld hl, wD11D
	add hl, bc
	ld a, [hl]
	cp e
	jr z, Jump_08_4e4e
	and a
	jr z, Jump_08_4e48
	ld hl, wD05A
	add hl, bc
	dec [hl]
	ld a, [hl]
	cp $00
	jr nz, Jump_08_4e9b
Jump_08_4e48:
	ld hl, wD11D
	add hl, bc
	ld a, e
	ld [hl], a
Jump_08_4e4e:
	ldh a, [hFF97]
	and $3c
	srl a
	srl a
	ldh [hFF97], a
	ld de, $0000
	ldh a, [hFFAB]
	and a
	jr z, Jump_08_4e84
	bit 7, a
	jr nz, Jump_08_4e84
	ld a, [wC1D6]
	and a
	jr z, Jump_08_4e84
	inc e
	ldh a, [hFFAB]
	cp $19
	jr c, Jump_08_4e79
	ld a, [wC1D6]
	cp $02
	jr c, Jump_08_4e79
	inc e
Jump_08_4e79:
	ld hl, wD11D
	add hl, bc
	ld a, [hl]
	and a
	jr nz, Jump_08_4e84
	ld de, $0000
Jump_08_4e84:
	ld hl, Data_08_4e01
	add hl, de
	ld a, [hl]
	ldh [hFF98], a
	ldh a, [hFF97]
	ld e, a
Jump_08_4e8e:
	ldh a, [hFF98]
	dec a
	ldh [hFF98], a
	dec e
	ld a, e
	bit 7, a
	jr z, Jump_08_4e8e
	ldh a, [hFF98]
Jump_08_4e9b:
	ret
Data_08_4e9c:
	db $40, $0f, $42, $0f, $42, $2f, $40, $2f, $46, $0f, $46, $2f, $46, $0f, $46, $2f
Data_08_4eac:
	db $44, $0f, $44, $2f
Jump_08_4eb0:
	ld hl, wD177
	add hl, bc
	ld e, [hl]
	sla e
	sla e
	sla e
	ld d, $00
	ld hl, wD195
	add hl, bc
	ld a, [hl]
	sla a
	sla a
	ld l, a
	ld h, $00
	add hl, de
	ld de, Data_08_4e9c
	add hl, de
	call Call_27bd
	ld hl, wD01E
	add hl, bc
	ld a, [hl]
	ldh [hFF98], a
	ld hl, wD02D
	add hl, bc
	ld a, [hl]
	ldh [hFF99], a
	ld hl, wD04B
	add hl, bc
	push hl
	ld hl, wD03C
	add hl, bc
	ld a, [hl]
	add a, $10
	ldh [hFF97], a
	pop hl
	ld a, [hl]
	adc a, $00
	ldh [hFF9B], a
	ld hl, Data_08_4eac
	call Call_2769
	ret
Data_08_4efa:
	db $44, $4f, $44, $6f
Data_08_4efe:
	db $40, $4f, $42, $4f
Jump_08_4f02:
	ld hl, Data_08_4efa
	call Call_27bd
	ld hl, wD01E
	add hl, bc
	ld a, [hl]
	ldh [hFF98], a
	ld hl, wD02D
	add hl, bc
	ld a, [hl]
	ldh [hFF99], a
	ld hl, wD04B
	add hl, bc
	push hl
	ld hl, wD03C
	add hl, bc
	ld a, [hl]
	add a, $10
	ldh [hFF97], a
	pop hl
	ld a, [hl]
	adc a, $00
	ldh [hFF9B], a
	ld hl, Data_08_4efe
	call Call_2769
Jump_08_4f30:
	ret
Data_08_4f31:
	db $e0, $dc, $d8, $d4

Call_08_4f35:
	ld hl, wD01E
	add hl, bc
	ld a, [hl]
	ldh [hFF97], a
	ld hl, wD02D
	add hl, bc
	ld a, [hl]
	ldh [hFF98], a
	ld hl, wD04B
	add hl, bc
	ld a, [hl]
	ldh [hFF9A], a
	ld de, $0000
	ld hl, wD03C
	add hl, bc
	ld a, [hl]
	ldh [hFF99], a
	cp $50
	jr c, Jump_08_4f63
	inc e
	cp $58
	jr c, Jump_08_4f63
	inc e
	cp $60
	jr c, Jump_08_4f63
	inc e
Jump_08_4f63:
	ld hl, Data_08_4f31
	add hl, de
	ld a, [hl]
	ldh [hFF9B], a
	push bc
	ld a, $2f
	call Call_26be
	jr c, Jump_08_4f9f
	ld hl, wD069
	add hl, de
	ldh a, [hFF9B]
	ld [hl], a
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
	ld hl, wD04B
	add hl, de
	ldh a, [hFF9A]
	ld [hl], a
	ld hl, wD0A5
	add hl, de
	ld [hl], $08
	ld a, $4f
	ldh [hFFF2], a
Jump_08_4f9f:
	pop bc
	ret
Data_08_4fa1:
	db $50, $0e, $50, $6e, $52, $0e, $52, $6e

Func_08_4fa9:
	call Call_25cb
	jp c, Jump_08_4fe7
	call Call_2920
	jp c, Jump_08_4fe7
	call Call_29fc
	ld hl, wD069
	add hl, bc
	ld a, [hl]
	add a, $02
	bit 7, a
	jr nz, Jump_08_4fc9
	cp $20
	jr c, Jump_08_4fc9
	ld a, $20
Jump_08_4fc9:
	ld [hl], a
	call Call_1a3d
	call Call_1a79
	call Call_08_4ffa
	ld hl, wD096
	add hl, bc
	ld a, [hl]
	dec [hl]
	and a
	jr nz, Jump_08_4fe7
	ld [hl], $04
	ld hl, wD177
	add hl, bc
	ld a, [hl]
	inc a
	and $01
	ld [hl], a
Jump_08_4fe7:
	ld hl, wD177
	add hl, bc
	ld e, [hl]
	sla e
	sla e
	ld d, $00
	ld hl, Data_08_4fa1
	add hl, de
	call Call_27bd
	ret

Call_08_4ffa:
	call Call_1d21
	jr nc, Jump_08_5020
	ld a, [wC1DA]
	ld hl, wC1DB
	or [hl]
	jr nz, Jump_08_5016
	ldh a, [hFrameCounter]
	srl a
	jr nc, Jump_08_5020
	ld a, $08
	rst $10
	dwb Call_0b_4074
	jr Jump_08_5020
Jump_08_5016:
	ld hl, wD000
	add hl, bc
	ld a, $03
	ld [hl], a
	call Call_1965
Jump_08_5020:
	ld hl, wD0A5
	add hl, bc
	ld a, [hl]
	dec [hl]
	and a
	jr nz, Jump_08_502b
	ld [hl], $00
Jump_08_502b:
	ld e, $00
	ld hl, wD05A
	add hl, bc
	ld a, [hl]
	bit 7, a
	jr nz, Jump_08_5038
	ld e, $10
Jump_08_5038:
	ld a, e
	ldh [hFFA3], a
	ld a, $08
	ldh [hFFA4], a
	call Call_1c71
	jr nc, Jump_08_504d
	ld hl, wD05A
	add hl, bc
	ld a, [hl]
	xor $ff
	inc a
	ld [hl], a
Jump_08_504d:
	call Call_1bcf
	ldh a, [hFFA5]
	and $03
	jr z, Jump_08_507c
	call Call_2fef
	ld a, $f8
	jr c, Jump_08_505f
	ld a, $08
Jump_08_505f:
	ld hl, wD05A
	add hl, bc
	ld [hl], a
	ld hl, wD00F
	add hl, bc
	ld [hl], $30
	ld hl, wD294
	add hl, bc
	ld [hl], $3c
	ld hl, wD2A3
	add hl, bc
	ld [hl], $2c
	ld hl, wD2B2
	add hl, bc
	ld [hl], $11
Jump_08_507c:
	ret
	db $c9
Data_08_507e:
	db $4a, $2e, $48, $2e, $4e, $2e, $4c, $2e, $48, $0e, $4a, $0e, $4c, $0e, $4e, $0e
	db $4a, $6e, $48, $6e, $4a, $6e, $48, $6e, $48, $4e, $4a, $4e, $48, $4e, $4a, $4e

Func_08_509e:
	call Call_25cb
	jp c, Jump_08_50f2
	call Call_2920
	jp c, Jump_08_50f2
	call Call_29da
	ld hl, wD186
	add hl, bc
	ld a, [hl]
	cp $02
	jr nz, Jump_08_50c3
	dec [hl]
	ld hl, wD069
	add hl, bc
	ld [hl], $cc
	ld hl, wD1A4
	add hl, bc
	ld [hl], $01
Jump_08_50c3:
	ld hl, wD069
	add hl, bc
	ld a, [hl]
	add a, $04
	bit 7, a
	jr nz, Jump_08_50d4
	cp $30
	jr c, Jump_08_50d4
	ld a, $30
Jump_08_50d4:
	ld [hl], a
	call Call_1a3d
	call Call_1a79
	call Call_08_5124
	ld hl, wD096
	add hl, bc
	ld a, [hl]
	dec [hl]
	and a
	jr nz, Jump_08_50f2
	ld [hl], $07
	ld hl, wD177
	add hl, bc
	ld a, [hl]
	inc a
	and $01
	ld [hl], a
Jump_08_50f2:
	ld d, $00
	ld hl, wD186
	add hl, bc
	ld a, [hl]
	cp $03
	jr nz, Jump_08_50ff
	ld a, $00
Jump_08_50ff:
	swap a
	ld e, a
	ld hl, wD05A
	add hl, bc
	ld a, [hl]
	bit 7, a
	jr nz, Jump_08_510f
	ld a, e
	add a, $08
	ld e, a
Jump_08_510f:
	ld hl, wD177
	add hl, bc
	ld a, [hl]
	sla a
	sla a
	ld l, a
	ld h, $00
	add hl, de
	ld de, Data_08_507e
	add hl, de
	call Call_27bd
	ret

Call_08_5124:
	ld hl, wD186
	add hl, bc
	ld a, [hl]
	rst $00
JumpTable_08_512a:
	dw Jump_08_5132
	dw Jump_08_51a9
	dw Jump_08_51a9
	dw Jump_08_51aa
Jump_08_5132:
	call Call_1d21
	jr nc, Jump_08_5160
	ld a, [wC1DA]
	ld hl, wC1DB
	or [hl]
	jr nz, Jump_08_5151
	ldh a, [hFrameCounter]
	srl a
	jr nc, Jump_08_5160
	ld a, $08
	rst $10
	dwb Call_0b_4074
	call Call_3000
	jr Jump_08_5160
Jump_08_5151:
	ld hl, wD000
	add hl, bc
	ld a, $03
	ld [hl], a
	call Call_1965
	ld hl, wC42B
	set 2, [hl]
Jump_08_5160:
	call Call_2597
	ld e, $00
	ld hl, wD05A
	add hl, bc
	ld a, [hl]
	bit 7, a
	jr nz, Jump_08_5170
	ld e, $10
Jump_08_5170:
	ld a, e
	ldh [hFFA3], a
	ld a, $08
	ldh [hFFA4], a
	call Call_1c71
	jr nc, Jump_08_5185
	ld hl, wD05A
	add hl, bc
	ld a, [hl]
	xor $ff
	inc a
	ld [hl], a
Jump_08_5185:
	call Call_1bcf
	ld hl, wD1EF
	add hl, bc
	ld a, [hl]
	cp $01
	jr nz, Jump_08_51a9
	call Call_2fef
	ld a, $f8
	jr c, Jump_08_519a
	ld a, $08
Jump_08_519a:
	ld hl, wD05A
	add hl, bc
	ld [hl], a
	ldh a, [hFrameCounter]
	and $03
	jr nz, Jump_08_51a9
	ld a, [hl]
	cpl
	inc a
	ld [hl], a
Jump_08_51a9:
	ret
Jump_08_51aa:
	ld hl, wD186
	add hl, bc
	ld [hl], $00
	ret
Data_08_51b1:
	db $00, $0c
Data_08_51b3:
	db $00, $00, $f4, $ff

Call_08_51b7:
	ld a, [wC1A8]
	cp $02
	jr nz, Jump_08_51e5
	ld de, $0000
Jump_08_51c1:
	ld hl, wD000
	add hl, de
	ld a, [hl]
	and a
	jr z, Jump_08_51dd
	ld hl, wD00F
	add hl, de
	ld a, [hl]
	cp $35
	jr nz, Jump_08_51dd
	ld hl, wD159
	add hl, de
	ld a, [wC366]
	cp [hl]
	jr nz, Jump_08_51dd
	rst $18
Jump_08_51dd:
	inc e
	ld a, e
	cp $0f
	jr nz, Jump_08_51c1
	jr Jump_08_520d
Jump_08_51e5:
	xor a
	ldh [hFF97], a
	ld de, $0000
Jump_08_51eb:
	ld hl, wD000
	add hl, de
	ld a, [hl]
	and a
	jr z, Jump_08_5201
	ld hl, wD00F
	add hl, de
	ld a, [hl]
	cp $35
	jr nz, Jump_08_5201
	ldh a, [hFF97]
	inc a
	ldh [hFF97], a
Jump_08_5201:
	inc e
	ld a, e
	cp $0f
	jr nz, Jump_08_51eb
	ldh a, [hFF97]
	cp $03
	jr nc, Jump_08_5278
Jump_08_520d:
	ldh a, [hFFA9]
	cp $38
	jr c, Jump_08_5278
	ld a, $35
	call Call_26be
	jr c, Jump_08_5278
	ld a, [wC1C3]
	srl a
	ld c, a
	ld b, $00
	ld hl, Data_08_51b1
	add hl, bc
	ldh a, [hFFA7]
	add a, [hl]
	ldh [hFF97], a
	ldh a, [hFFA8]
	adc a, $00
	ld hl, wD02D
	add hl, de
	ld [hl], a
	ld hl, wD01E
	add hl, de
	ldh a, [hFF97]
	ld [hl], a
	ld bc, $0000
	ld a, [wC1DD]
	and a
	jr nz, Jump_08_5248
	ld a, [wC1C5]
	ld c, a
Jump_08_5248:
	sla c
	ld hl, Data_08_51b3
	add hl, bc
	ldh a, [hFFA9]
	add a, [hl]
	ldh [hFF97], a
	inc hl
	ldh a, [hFFAA]
	adc a, [hl]
	ld hl, wD04B
	add hl, de
	ld [hl], a
	ld hl, wD03C
	add hl, de
	ldh a, [hFF97]
	ld [hl], a
	ld hl, wD069
	add hl, de
	ld [hl], $f4
	ld a, [wC1A8]
	cp $02
	jr nz, Jump_08_5278
	ld hl, wD159
	add hl, de
	ld a, [wC366]
	ld [hl], a
Jump_08_5278:
	rst $18
Data_08_5279:
	db $26, $06

Func_08_527b:
	call Call_25cb
	jp c, Jump_08_528d
	call Call_2920
	jp c, Jump_08_528d
	call Call_1a79
	call Call_08_52a9
Jump_08_528d:
	ld hl, wD177
	add hl, bc
	ld a, [hl]
	ldh [hFF97], a
	ld hl, wD03C
	add hl, bc
	ld a, [hl]
	push af
	push hl
	ldh a, [hFF97]
	add a, [hl]
	ld [hl], a
	ld hl, Data_08_5279
	call Call_2893
	pop hl
	pop af
	ld [hl], a
	ret

Call_08_52a9:
	ld hl, wD096
	add hl, bc
	ld a, [hl]
	dec [hl]
	and a
	jr nz, Jump_08_52bd
	ld [hl], $02
	ld hl, wD177
	add hl, bc
	ld a, [hl]
	inc a
	and $01
	ld [hl], a
Jump_08_52bd:
	ld hl, wD03C
	add hl, bc
	ld a, [hl]
	cp $38
	jr nc, Jump_08_52d1
	xor a
	ld hl, wD000
	add hl, bc
	ld [hl], a
	ld hl, wD00F
	add hl, bc
	ld [hl], a
Jump_08_52d1:
	ret

Func_08_52d2:
	ld a, $00
	ldh [hFF97], a
	ld de, $0000
Jump_08_52d9:
	ld hl, wD000
	add hl, de
	ld a, [hl]
	and a
	jr z, Jump_08_52ee
	ld hl, wD00F
	add hl, de
	ld a, [hl]
	cp $36
	jr nz, Jump_08_52ee
	ld hl, hFF97
	inc [hl]
Jump_08_52ee:
	inc e
	ld a, e
	cp $0f
	jr nz, Jump_08_52d9
	ldh a, [hFF97]
	cp $02
	jr nc, Jump_08_530e
	ld a, c
	ld [wD2F2], a
	ld a, [wC162]
	ld [wC184], a
	ld a, [wC182]
	or $02
	ld [wC182], a
	jr Jump_08_532c
Jump_08_530e:
	ld hl, wD000
	add hl, bc
	ld [hl], $00
	ld hl, wD00F
	add hl, bc
	ld [hl], $00
	ld a, [wD2F2]
	ld e, a
	ld d, $00
	ld hl, wD000
	add hl, de
	ld [hl], $00
	ld hl, wD00F
	add hl, de
	ld [hl], $00
Jump_08_532c:
	ret
Data_08_532d:
	db $40, $60, $80, $a0, $c0, $40, $c0, $60

Func_08_5335:
	call Call_25cb
	jp c, Jump_08_5370
	ld hl, wD096
	add hl, bc
	ld a, [hl]
	dec [hl]
	and a
	jr nz, Jump_08_5370
	ld [hl], $c0
	call Call_10e4
	and $07
	ld e, a
	ld d, $00
	ldh a, [hFFB8]
	add a, $b0
	ldh [hFF97], a
	ldh a, [hFFB9]
	adc a, $00
	ldh [hFF98], a
	ld hl, Data_08_532d
	add hl, de
	ld a, [hl]
	ldh [hFF99], a
	ld a, $00
	ldh [hFF9A], a
	ldh [hFF9B], a
	call Call_08_43f3
	ld hl, wD11D
	add hl, de
	ld [hl], $01
Jump_08_5370:
	ret
Data_08_5371:
	db $06, $02, $00, $04, $03, $35, $08, $09, $0a, $0c, $0e, $10, $11, $12, $14, $15
	db $16, $18, $1a, $1c, $1d, $1e, $07, $27, $26, $2d, $2a, $13, $17, $1b, $0f, $1f
	db $37, $0b, $40, $42, $44, $45, $46, $47, $48, $4a, $4b, $4c, $4d, $4e, $50, $51
	db $53, $54, $56, $57, $58, $5a, $5b, $5c, $5d, $5e, $86, $8b, $8f, $94, $a3, $70
	db $06, $40, $0d, $c0, $03, $f0, $08, $c0, $05, $b0, $0b, $d0, $01, $70, $03, $e0
	db $0b, $50, $06, $b0, $00, $d0, $0b, $a0, $05, $60, $0c, $80, $03, $d0, $04, $90
	db $06, $d0, $08, $60, $0d, $50, $07, $a0, $08, $c0, $0b, $00, $02, $40, $04, $50
	db $05, $90, $05, $b0, $07, $30, $09, $b0, $09, $d0, $0a, $d0, $0b, $c0, $03, $f0
	db $08, $40, $02, $90, $02, $00, $0b, $80, $03, $70, $05, $d0, $07, $50, $0c, $d0
	db $0c, $00, $02, $50, $05, $a0, $05, $d0, $06, $d0, $09, $00, $04, $60, $05, $80
	db $08, $80, $09, $80, $0a, $70, $06, $40, $0d, $f0, $09, $d0, $0b, $50, $11, $c0
	db $16, $10, $01, $70, $01, $e0, $01, $e0, $0c, $10, $04, $80, $07, $f0, $0c, $00
	db $06, $d0, $04, $00, $05, $d0, $03, $d0, $04, $00, $05, $d0, $03, $00, $06, $50
	db $06, $d0, $09, $d0, $04, $a0, $08, $f0, $05, $50, $06, $c0, $05, $40, $04, $80
	db $02, $00, $02, $f0, $06, $00, $08, $10, $0b, $b0, $02, $e0, $09, $50, $04, $d0
	db $0d, $e0, $0b, $b0, $0f, $50, $0a, $50, $01, $00, $03, $60, $05, $f0, $0a, $d0
	db $01, $60, $04, $e0, $0a, $10, $01, $d0, $04, $20, $09, $c0, $0b, $50, $0c, $00
	db $0b, $40, $0a, $00, $16, $c0, $05, $a0, $05, $f0, $09, $00, $05, $10, $0b, $40
	db $0b, $90, $0e, $e0, $0c, $80, $00, $d0, $04, $70, $06, $e0, $08, $d0, $03, $40
	db $06, $00, $0c, $e0, $02, $50, $0a, $40, $0e, $00, $13, $70, $00, $a0, $01, $e0
	db $07, $00, $0c, $70, $0b, $e0, $0c, $90, $06, $c0, $0c, $40, $06, $80, $06, $00
	db $01, $a0, $03, $10, $01, $00, $07, $01, $07, $02, $06, $03, $04, $07, $0f, $07
	db $07, $09, $07, $07, $0f, $0f, $07, $07, $0f, $07, $07, $0f, $0f, $0f, $0f, $0f
	db $0f, $0f, $0f, $07, $01, $07, $10, $0f, $07, $0f, $0f, $0f, $0f, $07, $0f, $0f
	db $0f, $0f, $07, $0f, $0f, $0f, $0f, $07, $00, $07, $0d, $0e, $07, $07, $0f, $0f
	db $0f, $07, $0f, $0f, $07, $08, $0a, $0b, $0c, $0a, $0b, $0c, $05, $0f, $0f, $0f
	db $0f, $0f, $0f, $0f, $0f, $0f, $0f, $0f, $0f, $07, $0f, $07, $0f, $07, $0f, $07
	db $07, $0f, $0f, $0f, $07, $0f, $0f, $07, $0f, $0f, $0f, $07, $07, $07, $0f, $07
	db $0f, $0f, $0f, $0f, $0f, $0f, $07, $07, $0f, $0f, $0f, $0f, $0f, $0f, $07, $0f
	db $0f, $0f, $07, $0f, $0f, $0f, $0f, $0f, $07, $0f, $07, $07, $07, $07, $0f, $07
Data_08_5551:
	db $b0, $53, $b4, $53, $b8, $53, $bc, $53, $c2, $53, $c4, $53, $c6, $53, $ca, $53
	db $cc, $53, $d4, $53, $d6, $53, $da, $53, $dc, $53, $ee, $53, $f2, $53, $f8, $53
	db $02, $54, $0c, $54, $16, $54, $1a, $54, $22, $54, $2a, $54, $30, $54, $32, $54
	db $36, $54, $38, $54, $3c, $54, $3e, $54, $40, $54, $42, $54, $44, $54, $4c, $54
	db $4e, $54, $52, $54, $56, $54, $5a, $54, $5e, $54, $62, $54, $66, $54, $68, $54
	db $6a, $54, $70, $54, $76, $54, $7c, $54, $7e, $54, $80, $54, $82, $54, $86, $54
	db $88, $54, $8c, $54, $94, $54, $96, $54, $9e, $54, $a4, $54, $ac, $54, $b4, $54
	db $b8, $54, $ba, $54, $bc, $54, $be, $54, $c0, $54, $c2, $54, $c4, $54
Data_08_55cf:
	db $04, $00, $04, $00, $04, $00, $06, $00, $02, $00, $02, $00, $04, $00, $02, $00
	db $08, $00, $02, $00, $04, $00, $02, $00, $12, $00, $04, $00, $06, $00, $0a, $00
	db $0a, $00, $0a, $00, $04, $00, $08, $00, $08, $00, $06, $00, $02, $00, $04, $00
	db $02, $00, $04, $00, $02, $00, $02, $00, $02, $00, $02, $00, $08, $00, $02, $00
	db $04, $00, $04, $00, $04, $00, $04, $00, $04, $00, $04, $00, $02, $00, $02, $00
	db $06, $00, $06, $00, $06, $00, $02, $00, $02, $00, $02, $00, $04, $00, $02, $00
	db $04, $00, $08, $00, $02, $00, $08, $00, $06, $00, $08, $00, $08, $00, $04, $00
	db $02, $00, $02, $00, $02, $00, $02, $00, $02, $00, $02, $00, $02, $00
Data_08_564d:
	db $c6, $54, $c8, $54, $ca, $54, $cc, $54, $cf, $54, $d0, $54, $d1, $54, $d3, $54
	db $d4, $54, $d8, $54, $d9, $54, $db, $54, $dc, $54, $e5, $54, $e7, $54, $ea, $54
	db $ef, $54, $f4, $54, $f9, $54, $fb, $54, $ff, $54, $03, $55, $06, $55, $07, $55
	db $09, $55, $0a, $55, $0c, $55, $0d, $55, $0e, $55, $0f, $55, $10, $55, $14, $55
	db $15, $55, $17, $55, $19, $55, $1b, $55, $1d, $55, $1f, $55, $21, $55, $22, $55
	db $23, $55, $26, $55, $29, $55, $2c, $55, $2d, $55, $2e, $55, $2f, $55, $31, $55
	db $32, $55, $34, $55, $38, $55, $39, $55, $3d, $55, $40, $55, $44, $55, $48, $55
	db $4a, $55, $4b, $55, $4c, $55, $4d, $55, $4e, $55, $4f, $55, $50, $55

Func_08_56cb:
	ld a, [wC162]
	ldh [hFF97], a
	ld a, [wC160]
	and a
	jr z, Jump_08_56dc
	ldh a, [hFF97]
	add a, $40
	ldh [hFF97], a
Jump_08_56dc:
	ld de, $0000
Jump_08_56df:
	ld hl, Data_08_5371
	add hl, de
	ldh a, [hFF97]
	cp [hl]
	jr z, Jump_08_56f2
	inc e
	ld a, e
	cp $3f
	jr nz, Jump_08_56df
Jump_08_56ee:
	call Call_29ef
	ret
Jump_08_56f2:
	sla e
	ld a, e
	ld [wD2E4], a
	ld a, d
	ld [wD2E5], a
	ld hl, Data_08_5551
	add hl, de
	ld a, [hli]
	ldh [hFF97], a
	ld a, [hli]
	ldh [hFF98], a
	ld hl, Data_08_55cf
	add hl, de
	ld a, [hli]
	ldh [hFF99], a
	ld a, [hli]
	ldh [hFF9A], a
	ld hl, wD01E
	add hl, bc
	ld a, [hl]
	ldh [hFF9B], a
	ld hl, wD02D
	add hl, bc
	ld a, [hl]
	ldh [hFF9C], a
	ld de, $0000
Jump_08_5721:
	ldh a, [hFF97]
	ld l, a
	ldh a, [hFF98]
	ld h, a
	add hl, de
	ldh a, [hFF9B]
	cp [hl]
	jr nz, Jump_08_5733
	inc hl
	ldh a, [hFF9C]
	cp [hl]
	jr z, Jump_08_5741
Jump_08_5733:
	inc de
	inc de
	ldh a, [hFF9A]
	cp d
	jr nz, Jump_08_5721
	ldh a, [hFF99]
	cp e
	jr nz, Jump_08_5721
	jr Jump_08_56ee
Jump_08_5741:
	push de
	ld a, [wD2E4]
	ld e, a
	ld a, [wD2E5]
	ld d, a
	ld hl, Data_08_564d
	add hl, de
	ld a, [hli]
	ld e, a
	ld a, [hl]
	ld h, a
	ld l, e
	pop de
	srl d
	rr e
	add hl, de
	ld a, [hl]
	ld hl, wD285
	add hl, bc
	ld [hl], a
	ld hl, wD00F
	add hl, bc
	ld a, [hl]
	sub $39
	ld hl, wD186
	add hl, bc
	ld [hl], a
	ret

Func_08_576c:
	call Call_2920
	jp c, Jump_08_57ff
	call Call_08_584b
	jr c, Jump_08_5780
	ld hl, wD11D
	add hl, bc
	ld [hl], $00
	jp Jump_08_57ff
Jump_08_5780:
	ld hl, wD11D
	add hl, bc
	ld a, [hl]
	and a
	jr nz, Jump_08_57ff
	ld a, [wC26B]
	and a
	jr nz, Jump_08_5794
	ld a, [wC1D8]
	and a
	jr z, Jump_08_57ff
Jump_08_5794:
	ld hl, wD186
	add hl, bc
	ld a, [hl]
	cp $02
	jr z, Jump_08_5800
	ld a, [wC28D]
	and a
	jr nz, Jump_08_57ff
	ld a, [wC25F]
	and a
	jr nz, Jump_08_57ff
	ld hl, hFFBA
	ld a, [hl]
	cp $38
	jr c, Jump_08_57ff
	cp $71
	jr nc, Jump_08_57ff
	ldh a, [hFFA9]
	sub [hl]
	ld e, a
	ld hl, hFFBB
	ldh a, [hFFAA]
	sbc a, [hl]
	ld d, a
	ld hl, wD186
	add hl, bc
	ld a, [hl]
	and a
	jr nz, Jump_08_57d9
	bit 7, d
	jr z, Jump_08_57d1
	ld a, e
	cp $ee
	jr c, Jump_08_57ff
Jump_08_57d1:
	xor a
	ld [wC1FA], a
	ld a, $01
	jr Jump_08_57f6
Jump_08_57d9:
	ld a, d
	and a
	jr z, Jump_08_57e4
	ld a, e
	cp $ec
	jr c, Jump_08_57ff
	jr Jump_08_57e9
Jump_08_57e4:
	ld a, e
	cp $71
	jr nc, Jump_08_57ff
Jump_08_57e9:
	ldh a, [hFFBA]
	cp $70
	jr z, Jump_08_57f4
	ld a, $01
	ld [wC1FA], a
Jump_08_57f4:
	ld a, $02
Jump_08_57f6:
	ld [wC28D], a
	ld hl, wD11D
	add hl, bc
	ld [hl], $01
Jump_08_57ff:
	ret
Jump_08_5800:
	ld a, [wC1E7]
	and a
	jr nz, Jump_08_5828
	ld hl, hFFB8
	ldh a, [hFFB9]
	or [hl]
	jr z, Jump_08_5828
	ld hl, hFFB8
	ldh a, [hFFA7]
	sub [hl]
	cp $03
	jr c, Jump_08_5828
	ld a, $03
	ld [wC1E7], a
	ld a, $00
	ld [wC1E9], a
	ld hl, wD11D
	add hl, bc
	ld [hl], $01
Jump_08_5828:
	ret
Data_08_5829:
	db $18, $0f, $18, $0f, $18, $0f, $18, $0f, $18, $0f, $18, $0f, $10, $08, $10, $08
	db $18, $0f, $18, $0f, $18, $0f, $18, $0f, $18, $0f, $18, $0f, $18, $0f, $18, $0f
	db $10, $0f

Call_08_584b:
	ld a, [wC1C1]
	cp $11
	jp z, Jump_08_57ff
	ld hl, wD285
	add hl, bc
	ld a, [hl]
	sla a
	ld e, a
	ld d, $00
	ld hl, Data_08_5829
	add hl, de
	ld a, [hli]
	ldh [hFF97], a
	ld a, [hli]
	ld [wD2D8], a
	ld hl, wD02D
	add hl, bc
	ld e, [hl]
	ldh a, [hFF97]
	ld hl, wD01E
	add hl, bc
	add a, [hl]
	ld [wD2D4], a
	ld a, $00
	adc a, e
	ld [wD2D5], a
	ldh a, [hFFA7]
	add a, $08
	ldh [hFF9B], a
	ldh a, [hFFA8]
	adc a, $00
	ldh [hFF9C], a
	ld hl, wD2D4
	ldh a, [hFF9B]
	sub [hl]
	ldh [hFFA0], a
	ld hl, wD2D5
	ldh a, [hFF9C]
	sbc a, [hl]
	bit 7, a
	jr z, Jump_08_58a9
	xor $ff
	ld e, a
	ldh a, [hFFA0]
	xor $ff
	add a, $01
	ldh [hFFA0], a
	ld a, e
	adc a, $00
Jump_08_58a9:
	and a
	jp nz, Jump_08_58ce
	ld a, [wD2D8]
	add a, $06
	ld hl, hFFA0
	cp [hl]
	jr c, Jump_08_58ce
	ld hl, wD04B
	add hl, bc
	push hl
	ld hl, wD03C
	add hl, bc
	ldh a, [hFFA9]
	sub [hl]
	pop hl
	ldh a, [hFFAA]
	sbc a, [hl]
	bit 7, a
	jr z, Jump_08_58ce
	scf
	ret
Jump_08_58ce:
	scf
	ccf
	ret
	db $21, $4b, $d0, $09, $e5, $21, $3c, $d0, $09, $3e, $10, $86, $77, $e1, $7e, $ce
	db $00, $77, $c9

Func_08_58e4:
	call Call_2920
	jp c, Jump_08_5903
	call Call_1d21
	jr nc, Jump_08_5903
	ld a, [wC1CA]
	ldh [hFFA7], a
	ld a, [wC1CB]
	ldh [hFFA8], a
	ld a, [wC27B]
	ldh [hFFB8], a
	ld a, [wC27C]
	ldh [hFFB9], a
Jump_08_5903:
	ret

Func_08_5904:
	ld hl, wD00F
	add hl, bc
	ld a, [hl]
	sub $4e
	or $02
	ld e, a
	ld d, $00
Jump_08_5910:
	push de
	ld a, $26
	call Call_26be
	jr c, Jump_08_5956
	push bc
	push de
	ld hl, wD03C
	add hl, bc
	ld a, [hl]
	ld hl, wD03C
	add hl, de
	ld [hl], a
	ld b, d
	ld c, e
	call Call_08_4582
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
	add a, $20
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
	pop de
	dec e
	jr nz, Jump_08_5910
	jr Jump_08_5957
Jump_08_5956:
	pop de
Jump_08_5957:
	call Call_29ef
	ret

Func_08_595b:
	ld hl, wD00F
	add hl, bc
	ld a, [hl]
	sub $0f
	push af
	and $01
	ld hl, wD195
	add hl, bc
	ld [hl], a
	pop af
	push af
	and $02
	srl a
	ld hl, wD11D
	add hl, bc
	ld [hl], a
	ld hl, wD02D
	add hl, bc
	push hl
	ld hl, wD01E
	add hl, bc
	ld a, [hl]
	add a, $04
	ld [hl], a
	pop hl
	ld a, [hl]
	adc a, $00
	ld [hl], a
	ld hl, wD03C
	add hl, bc
	ld a, [hl]
	add a, $05
	ld [hl], a
	ld hl, wD05A
	add hl, bc
	pop af
	and $04
	jr nz, Jump_08_599c
	ld a, $28
	jr Jump_08_599e
Jump_08_599c:
	ld a, $38
Jump_08_599e:
	ld [hl], a
	ret
Data_08_59a0:
	db $04, $0a

Func_08_59a2:
	call Call_25cb
	jp c, Jump_08_59d7
	call Call_2920
	jp c, Jump_08_5a31
	ld hl, wD02D
	add hl, bc
	ld d, [hl]
	ld hl, wD01E
	add hl, bc
	ld e, [hl]
	ldh a, [hFFB9]
	ld h, a
	ldh a, [hFFB8]
	sub e
	ld e, a
	ld a, h
	sbc a, d
	and a
	jr nz, Jump_08_59cf
	ld a, e
	cp $70
	jr c, Jump_08_59cf
	call Call_29ef
	jp Jump_08_5a31
Jump_08_59cf:
	ld hl, wD05A
	add hl, bc
	ld a, [hl]
	call Call_08_5a32
Jump_08_59d7:
	ld hl, wD096
	add hl, bc
	ld a, [hl]
	and a
	jr nz, Jump_08_59ec
	ld [hl], $02
	ld hl, wD0D2
	add hl, bc
	ld a, [hl]
	inc a
	and $03
	ld [hl], a
	jr Jump_08_59ed
Jump_08_59ec:
	dec [hl]
Jump_08_59ed:
	ld hl, wD0D2
	add hl, bc
	ld e, [hl]
	sla e
	ld d, $00
	ld hl, Data_08_5b2e
	add hl, de
	call Call_2893
	call Call_1d21
	jr nc, Jump_08_5a0e
	ldh a, [hFrameCounter]
	srl a
	jr nc, Jump_08_5a0e
	ld a, $08
	rst $10
	dwb Call_0b_4074
Jump_08_5a0e:
	ld hl, wD11D
	add hl, bc
	ld e, [hl]
	ld d, $00
	ld hl, Data_08_59a0
	add hl, de
	ld a, [hl]
	ld [wD2E4], a
	ld de, $0000
Jump_08_5a20:
	push de
	call Call_08_5ad8
	pop de
	push de
	call Call_08_5b36
	pop de
	inc e
	ld a, [wD2E4]
	cp e
	jr nc, Jump_08_5a20
Jump_08_5a31:
	ret

Call_08_5a32:
	ldh [hFF97], a
	ld hl, wD14A
	add hl, bc
	push hl
	ld hl, wD195
	add hl, bc
	ld a, [hl]
	and a
	jr nz, Jump_08_5a51
	ld hl, wD078
	add hl, bc
	ldh a, [hFF97]
	add a, [hl]
	ld [hl], a
	pop hl
	ld a, [hl]
	adc a, $00
	and $1f
	ld [hl], a
	ret
Jump_08_5a51:
	ld hl, wD078
	add hl, bc
	ld a, [hl]
	push hl
	ld hl, hFF97
	sub [hl]
	pop hl
	ld [hl], a
	pop hl
	ld a, [hl]
	sbc a, $00
	and $1f
	ld [hl], a
	ret
Data_08_5a65:
	db $00, $01, $03, $04, $05, $06, $07, $07, $08, $00, $03, $06, $09, $0b, $0d, $0e
	db $0f, $10, $00, $04, $09, $0d, $10, $13, $16, $17, $18, $00, $06, $0c, $12, $16
	db $1a, $1d, $1f, $20, $00, $07, $0f, $16, $1c, $21, $25, $27, $28, $00, $09, $12
	db $1b, $21, $27, $2c, $2f, $30, $00, $0b, $15, $1f, $27, $2e, $33, $37, $38, $00
	db $0c, $18, $24, $2d, $35, $3b, $3e, $40, $00, $0e, $1b, $28, $32, $3b, $42, $46
	db $48, $00, $0f, $1f, $2d, $38, $42, $4a, $4e, $50, $00, $11, $22, $31, $3e, $49
	db $51, $56, $58
Data_08_5ac8:
	db $01, $03, $02, $00
Data_08_5acc:
	db $00, $09, $12, $1b, $24, $2d, $36, $3f, $48, $51, $5a, $63

Call_08_5ad8:
	ld hl, wD14A
	add hl, bc
	ld a, [hl]
	push af
	and $0f
	cp $09
	jr c, Jump_08_5ae7
	xor $0f
	inc a
Jump_08_5ae7:
	push de
	ldh [hFF9F], a
	ld hl, Data_08_5acc
	add hl, de
	ld e, [hl]
	ld d, $00
	ld hl, Data_08_5a65
	add hl, de
	ldh a, [hFF9F]
	ld e, a
	add hl, de
	ld a, [hl]
	ldh [hFF9F], a
	pop de
	pop af
	push af
	add a, $08
	and $0f
	cp $09
	jr c, Jump_08_5b0a
	xor $0f
	inc a
Jump_08_5b0a:
	ldh [hFFA0], a
	ld hl, Data_08_5acc
	add hl, de
	ld e, [hl]
	ld d, $00
	ld hl, Data_08_5a65
	add hl, de
	ldh a, [hFFA0]
	ld e, a
	add hl, de
	ld a, [hl]
	ldh [hFFA0], a
	ld hl, Data_08_5ac8
	pop af
	srl a
	srl a
	srl a
	ld e, a
	add hl, de
	ld a, [hl]
	ldh [hFFA1], a
	ret
Data_08_5b2e:
	db $5c, $06, $5e, $06, $c2, $06, $c4, $06

Call_08_5b36:
	ld hl, hFFA1
	srl [hl]
	jr nc, Jump_08_5b44
	ldh a, [hFF9F]
	xor $ff
	inc a
	ldh [hFF9F], a
Jump_08_5b44:
	srl [hl]
	jr nc, Jump_08_5b4f
	ldh a, [hFFA0]
	xor $ff
	inc a
	ldh [hFFA0], a
Jump_08_5b4f:
	ld hl, hFF99
	xor a
	ld [hl], a
	ldh a, [hFF9F]
	ldh [hFF98], a
	bit 7, a
	jr z, Jump_08_5b5d
	dec [hl]
Jump_08_5b5d:
	ld hl, wD02D
	add hl, bc
	ld e, [hl]
	ld hl, wD01E
	add hl, bc
	ldh a, [hFF98]
	add a, [hl]
	ldh [hFF98], a
	ldh a, [hFF99]
	adc a, e
	ldh [hFF99], a
	ld hl, wD04B
	add hl, bc
	ld e, [hl]
	ld hl, wD03C
	add hl, bc
	ldh a, [hFFA0]
	add a, [hl]
	ldh [hFF97], a
	ld a, $00
	adc a, e
	ldh [hFFA6], a
	ldh a, [hFF98]
	push af
	ldh a, [hFF99]
	push af
	ldh a, [hFF97]
	push af
	ld hl, wD0D2
	add hl, bc
	ld e, [hl]
	sla e
	ld d, $00
	ld hl, Data_08_5b2e
	add hl, de
	ld a, [hli]
	ldh [hFF9F], a
	ld a, [hl]
	ldh [hFFA0], a
	ldh a, [hFF97]
	ld hl, hFFBA
	add a, $10
	sub [hl]
	ldh [hFF97], a
	call Call_2879
	ld hl, wD03C
	add hl, bc
	ld a, [hl]
	ld [wD2E2], a
	pop af
	ld [hl], a
	ld hl, wD02D
	add hl, bc
	ld a, [hl]
	ld [wD2E1], a
	pop af
	ld [hl], a
	ld hl, wD01E
	add hl, bc
	ld a, [hl]
	ld [wD2E0], a
	pop af
	ld [hl], a
	call Call_1d21
	jr nc, Jump_08_5bdb
	ldh a, [hFrameCounter]
	srl a
	jr nc, Jump_08_5bdb
	ld a, $08
	rst $10
	dwb Call_0b_4074
Jump_08_5bdb:
	ld hl, wD01E
	add hl, bc
	ld a, [wD2E0]
	ld [hl], a
	ld hl, wD02D
	add hl, bc
	ld a, [wD2E1]
	ld [hl], a
	ld hl, wD03C
	add hl, bc
	ld a, [wD2E2]
	ld [hl], a
	ret
	db $21, $ff, $d0, $09, $36, $01

Func_08_5bfa:
	ret

Call_08_5bfb:
	ld de, $0000
Jump_08_5bfe:
	ld hl, wD000
	add hl, de
	ld a, [hl]
	and a
	jr z, Jump_08_5c55
	ld hl, wD00F
	add hl, de
	ld a, [hl]
	cp $4d
	jr z, Jump_08_5c13
	cp $2d
	jr nz, Jump_08_5c55
Jump_08_5c13:
	ldh a, [hFFA7]
	and $f0
	ldh [hFF97], a
	ld hl, wD02D
	add hl, de
	push hl
	ld hl, wD01E
	add hl, de
	ldh a, [hFF97]
	sub [hl]
	ldh [hFF97], a
	pop hl
	ldh a, [hFFA8]
	sbc a, [hl]
	ldh [hFF98], a
	bit 7, a
	jr z, Jump_08_5c3d
	ldh a, [hFF97]
	cpl
	inc a
	ldh [hFF97], a
	ldh a, [hFF98]
	xor $ff
	ldh [hFF98], a
Jump_08_5c3d:
	ldh a, [hFF98]
	and a
	jr nz, Jump_08_5c55
	ldh a, [hFF97]
	cp $11
	jr nc, Jump_08_5c55
	ld hl, wD14A
	add hl, de
	ld [hl], $01
	ld hl, wD13B
	add hl, de
	ld [hl], $00
	rst $18
Jump_08_5c55:
	inc de
	ld a, e
	cp $0f
	jr nz, Jump_08_5bfe
	rst $18
Data_08_5c5c:
	db $1e, $0e, $1e, $2e, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00
Data_08_5c6c:
	db $20, $0e, $20, $2e, $22, $0e, $22, $2e, $62, $0e, $62, $2e, $22, $0e, $22, $2e
Data_08_5c7c:
	db $1e, $0f, $1e, $2f, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00
Data_08_5c8c:
	db $20, $0f, $20, $2f, $22, $0f, $22, $2f, $62, $0f, $62, $2f, $22, $0f, $22, $2f
Data_08_5c9c:
	db $00, $00, $f8, $ff, $00, $00, $f8, $ff
Data_08_5ca4:
	db $a0, $86, $80
Data_08_5ca7:
	db $69, $68, $6b, $6a

Func_08_5cab:
	call Call_25cb
	jp c, Jump_08_5cba
	call Call_2920
	jp c, Jump_08_5cba
	call Call_08_5d37
Jump_08_5cba:
	ld hl, wD177
	add hl, bc
	ld a, [hl]
	sla a
	sla a
	ld e, a
	ld d, $00
	cp $00
	jr nz, Jump_08_5ce1
	ld hl, wD0FF
	add hl, bc
	ld a, [hl]
	and a
	jr z, Jump_08_5cd8
	ld hl, Data_08_5c7c
	add hl, de
	jr Jump_08_5cdc
Jump_08_5cd8:
	ld hl, Data_08_5c5c
	add hl, de
Jump_08_5cdc:
	push de
	call Call_27bd
	pop de
Jump_08_5ce1:
	push de
	ld hl, wD177
	add hl, bc
	ld a, [hl]
	sla a
	ld e, a
	ld d, $00
	ld hl, Data_08_5c9c
	add hl, de
	ld a, [hli]
	add a, $10
	ldh [hFF97], a
	ld a, [hl]
	adc a, $00
	ldh [hFF9B], a
	pop de
	ld hl, wD04B
	add hl, bc
	push hl
	ld hl, wD03C
	add hl, bc
	ldh a, [hFF97]
	add a, [hl]
	ldh [hFF97], a
	pop hl
	ldh a, [hFF9B]
	adc a, [hl]
	ldh [hFF9B], a
	ld hl, wD01E
	add hl, bc
	ld a, [hl]
	ldh [hFF98], a
	ld hl, wD02D
	add hl, bc
	ld a, [hl]
	ldh [hFF99], a
	ld hl, wD0FF
	add hl, bc
	ld a, [hl]
	and a
	jr z, Jump_08_5d2b
	ld hl, Data_08_5c8c
	add hl, de
	jr Jump_08_5d2f
Jump_08_5d2b:
	ld hl, Data_08_5c6c
	add hl, de
Jump_08_5d2f:
	call Call_2769
	ret
Data_08_5d33:
	db $00, $04, $04, $04

Call_08_5d37:
	ld hl, wD14A
	add hl, bc
	ld a, [hl]
	and a
	jp z, Jump_08_5e45
	ld a, [wC1CA]
	ldh [hFFA7], a
	ld a, [wC1CB]
	ldh [hFFA8], a
	ld a, [wC27B]
	ldh [hFFB8], a
	ld a, [wC27C]
	ldh [hFFB9], a
	xor a
	ld [wC1FA], a
	ld a, [wC1CC]
	ldh [hFFA9], a
	ld a, [wC1CD]
	ldh [hFFAA], a
	ld hl, wD177
	add hl, bc
	ld a, [hl]
	cp $02
	jr z, Jump_08_5d7d
	and $02
	jr nz, Jump_08_5d77
	ldh a, [hFFA9]
	inc a
	inc a
	ldh [hFFA9], a
	jr Jump_08_5d7d
Jump_08_5d77:
	ldh a, [hFFA9]
	dec a
	dec a
	ldh [hFFA9], a
Jump_08_5d7d:
	ld hl, wD177
	add hl, bc
	ld a, [hl]
	cp $02
	jr c, Jump_08_5d94
	ldh a, [hJoypadPressed]
	bit 0, a
	jr z, Jump_08_5d94
	push hl
	ld hl, wD13B
	add hl, bc
	ld [hl], $01
	pop hl
Jump_08_5d94:
	ld hl, wD096
	add hl, bc
	ld a, [hl]
	and a
	jr z, Jump_08_5d9e
	dec [hl]
	ret
Jump_08_5d9e:
	push hl
	ld hl, wD177
	add hl, bc
	ld a, [hl]
	inc a
	and $03
	ld [hl], a
	ld e, a
	ld d, $00
	ld hl, Data_08_5d33
	add hl, de
	ld a, [hl]
	pop hl
	ld [hl], a
	ld hl, wD177
	add hl, bc
	ld a, [hl]
	and a
	jp nz, Jump_08_5e45
	ld hl, wD14A
	add hl, bc
	ld [hl], $00
	call Call_08_5e4a
	ld hl, wD13B
	add hl, bc
	ld e, [hl]
	ld d, $00
	ld hl, wD0FF
	add hl, bc
	ld a, [hl]
	and a
	jr z, Jump_08_5dd7
	ld a, e
	and a
	jr nz, Jump_08_5de5
Jump_08_5dd7:
	ld hl, Data_08_5ca4
	add hl, de
	ld a, [hl]
	ldh [hFFAC], a
	ld a, $0f
	ld [wC1C1], a
	jr Jump_08_5df6
Jump_08_5de5:
	push de
	ld de, $0002
	ld hl, Data_08_5ca4
	add hl, de
	ld a, [hl]
	ldh [hFFAC], a
	ld a, $16
	ld [wC1C1], a
	pop de
Jump_08_5df6:
	xor a
	ld [wC1C7], a
	ld [wC1FB], a
	ld [wC1FC], a
	ld a, [wC1F0]
	bit 7, a
	jr z, Jump_08_5e09
	cpl
	inc a
Jump_08_5e09:
	cp $0c
	jr nc, Jump_08_5e10
	xor a
	jr Jump_08_5e13
Jump_08_5e10:
	ld a, [wC1F0]
Jump_08_5e13:
	ldh [hFFAB], a
	and a
	jr nz, Jump_08_5e1c
	xor a
	ld [wC1C2], a
Jump_08_5e1c:
	ld hl, wD11D
	add hl, bc
	ld [hl], $01
	ldh a, [hJoypadHeld]
	and $c0
	jr z, Jump_08_5e2d
	ld a, $02
	ld [wC1C2], a
Jump_08_5e2d:
	ld a, [wC1C5]
	sla a
	ld l, a
	ld h, $00
	add hl, de
	ld de, Data_08_5ca7
	add hl, de
	ld a, [hl]
	ldh [hFFF2], a
	ld de, $0008
	ld a, $01
	call Call_10b2
Jump_08_5e45:
	scf
	ret
	db $37, $3f, $c9

Call_08_5e4a:
	ld hl, wD01E
	add hl, bc
	ld a, [hl]
	ldh [hFF97], a
	ld hl, wD02D
	add hl, bc
	ld d, [hl]
	ld hl, wD03C
	add hl, bc
	ld a, [hl]
	ldh [hFF99], a
	ld e, $06
	ld a, d
	cp $10
	jr c, Jump_08_5e66
	ld e, $07
Jump_08_5e66:
	ld a, e
	ldh [rSVBK], a
	ld a, d
	and $0f
	ld d, a
	ld e, $00
	ld hl, wD000
	add hl, de
	ld d, $00
	ldh a, [hFF99]
	ld e, a
	add hl, de
	ld d, $00
	ldh a, [hFF97]
	swap a
	ld e, a
	ld d, $00
	add hl, de
	ld [hl], $95
	xor a
	ldh [rSVBK], a
	ret
Data_08_5e89:
	db $0f, $0f, $1b, $1b, $1f, $36, $37, $52, $59, $5f, $93, $4b, $4b, $57, $57
Data_08_5e98:
	db $04, $08, $03, $07, $06, $03, $03, $04, $04, $04, $03, $02, $06, $02, $06
Data_08_5ea7:
	db $00, $00, $01, $01, $00, $00, $00, $00, $00, $00, $00, $02, $02, $02, $02
Data_08_5eb6:
	db $00, $04, $00, $00, $00, $08, $00, $04, $00, $05, $00, $01, $00, $09, $00, $05
	db $00, $06, $00, $02, $00, $04, $00, $00, $00, $04, $00, $00, $00, $04, $00, $00
	db $00, $04, $00, $00, $00, $04, $00, $00, $00, $04, $00, $00, $00, $04, $00, $00
	db $00, $08, $00, $04, $00, $04, $00, $00, $00, $09, $00, $05

Func_08_5ef2:
	ld a, [wC162]
	ldh [hFF99], a
	ld a, [wC160]
	and a
	jr z, Jump_08_5f03
	ldh a, [hFF99]
	add a, $40
	ldh [hFF99], a
Jump_08_5f03:
	ld hl, wD02D
	add hl, bc
	ld a, [hl]
	ldh [hFF97], a
	ld de, $0000
Jump_08_5f0d:
	ld hl, Data_08_5e89
	add hl, de
	ldh a, [hFF99]
	cp [hl]
	jr nz, Jump_08_5f1f
	ld hl, Data_08_5e98
	add hl, de
	ldh a, [hFF97]
	cp [hl]
	jr z, Jump_08_5f29
Jump_08_5f1f:
	inc e
	ld a, $0f
	cp e
	jr nz, Jump_08_5f0d
	call Call_29ef
	ret
Jump_08_5f29:
	ld hl, wD11D
	add hl, bc
	ld a, e
	ld [hl], a
	ld hl, Data_08_5ea7
	add hl, de
	ld a, [hl]
	ld hl, wD186
	add hl, bc
	ld [hl], a
	ld a, e
	cp $0e
	jr z, Jump_08_5f6f

Call_08_5f3e:
	push bc
	sla e
	sla e
	ld hl, Data_08_5eb6
	add hl, de
	ld a, [hli]
	ld e, a
	ld a, [hli]
	ld d, a
	ld a, [hli]
	ld c, a
	ld b, [hl]
	xor a
	ldh [hFF97], a
	ld a, $06
	ldh [rSVBK], a
Jump_08_5f55:
	ld hl, wD000
	add hl, de
	ld a, [hl]
	ld hl, wD000
	add hl, bc
	ld [hl], a
	inc de
	inc bc
	ldh a, [hFF97]
	add a, $01
	ldh [hFF97], a
	and a
	jr nz, Jump_08_5f55
	ld a, $00
	ldh [rSVBK], a
	pop bc
Jump_08_5f6f:
	ret
Data_08_5f70:
	db $40, $b0, $00, $00, $00, $00, $00, $00, $00, $00, $d0, $00, $00, $00, $00
Data_08_5f7f:
	db $00, $04, $01, $05, $02, $00, $00, $00, $00, $00, $00, $00, $04, $00, $05
Data_08_5f8e:
	db $20, $04, $20, $08, $20, $05, $20, $09, $20, $06, $20, $04, $20, $04, $20, $04
	db $20, $04, $20, $04, $10, $04, $20, $04, $20, $08, $20, $04, $20, $09

Func_08_5fac:
	call Call_08_5fb0
	ret

Call_08_5fb0:
	ld hl, wD186
	add hl, bc
	ld a, [hl]
	rst $00
JumpTable_08_5fb6:
	dw Jump_08_5fbc
	dw Jump_08_6137
	dw Jump_08_61f2
Jump_08_5fbc:
	ld hl, wD11D
	add hl, bc
	ld e, [hl]
	ld d, $00
	sla e
	ld hl, Data_08_5f8e
	add hl, de
	ld a, [hli]
	ldh [hFF97], a
	ld a, e
	cp $14
	jr nz, Jump_08_5fe2
	ldh a, [hFFB9]
	cp [hl]
	jp nz, Jump_08_60bb
	ld hl, hFF97
	ldh a, [hFFB8]
	cp [hl]
	jp c, Jump_08_60bb
	jr Jump_08_5ff1
Jump_08_5fe2:
	ldh a, [hFFB9]
	cp [hl]
	jp nz, Jump_08_60bb
	ld hl, hFF97
	ldh a, [hFFB8]
	cp [hl]
	jp c, Jump_08_60bb
Jump_08_5ff1:
	srl e
	ld hl, Data_08_5f70
	add hl, de
	ld a, [hl]
	ldh [hFF97], a
	add a, $24
	ldh [hFF98], a
	ld hl, hFF97
	ldh a, [hFFA9]
	cp [hl]
	jr c, Jump_08_601d
	ld hl, hFF98
	cp [hl]
	jr nc, Jump_08_601d
	ld a, $2f
	ldh [hFFF3], a
Jump_08_6010:
	ld hl, wD000
	add hl, bc
	ld [hl], $00
	ld hl, wD00F
	add hl, bc
	ld [hl], $00
	ret
Jump_08_601d:
	ld a, [wC162]
	ldh [hFF97], a
	ld a, [wC160]
	and a
	jr z, Jump_08_602e
	ldh a, [hFF97]
	add a, $40
	ldh [hFF97], a
Jump_08_602e:
	ldh a, [hFF97]
	cp $5f
	jr z, Jump_08_603c
	cp $93
	jr z, Jump_08_603c
	cp $0f
	jr nz, Jump_08_6040
Jump_08_603c:
	ld a, $30
	ldh [hFFF3], a
Jump_08_6040:
	call Call_08_60bc
	ldh a, [hFFA8]
	ldh [hFF97], a
	ld hl, wD11D
	add hl, bc
	ld e, [hl]
	ld d, $00
	ld hl, Data_08_5f7f
	add hl, de
	ld a, [hl]
	ldh [hFFC4], a
	ldh [hFFB9], a
	ldh [hFFA8], a
	ld [wC1EE], a
	ld hl, hFFA8
	ldh a, [hFF97]
	sub [hl]
	ldh [hFF97], a
	ldh a, [hFFB8]
	add a, $b0
	ld e, a
	ldh a, [hFFB9]
	adc a, $00
	ld d, a
	srl d
	rr e
	srl d
	rr e
	srl d
	rr e
	srl d
	rr e
	ld a, e
	ld [wD2D2], a
	ld a, d
	ld [wD2D3], a
	ld de, $0000
Jump_08_6089:
	ld hl, wD000
	add hl, de
	ld a, [hl]
	and a
	jr z, Jump_08_60b2
	ld hl, wD02D
	add hl, de
	ld a, [hl]
	push hl
	ld hl, hFF97
	sub [hl]
	pop hl
	ld [hl], a
	ld hl, wD00F
	add hl, de
	ld a, [hl]
	cp $5f
	jr z, Jump_08_60aa
	cp $32
	jr nz, Jump_08_60b2
Jump_08_60aa:
	ld [hl], $00
	ld hl, wD000
	add hl, de
	ld [hl], $00
Jump_08_60b2:
	inc e
	ld a, $0f
	cp e
	jr nz, Jump_08_6089
	jp Jump_08_6010
Jump_08_60bb:
	ret

Call_08_60bc:
	push bc
	ld hl, wD11D
	add hl, bc
	ld c, $26
	ld de, $0270
	ld a, [hl]
	cp $08
	jr z, Jump_08_60f5
	ld c, $75
	ld de, $01ac
	cp $09
	jr z, Jump_08_60f5
	ld b, $76
	ld c, $01
	ld de, $02b0
	cp $0a
	jr z, Jump_08_6103
	cp $0c
	jr nz, Jump_08_611d
	ld a, $06
	ldh [rSVBK], a
	ld hl, wD6B0
	ld a, $3e
	ld [hli], a
	ld [hli], a
	ld [hli], a
	ld [hl], a
	xor a
	ldh [rSVBK], a
	jr Jump_08_611d
Jump_08_60f5:
	ld a, $06
	ldh [rSVBK], a
	ld hl, wD000
	add hl, de
	ld [hl], c
	xor a
	ldh [rSVBK], a
	jr Jump_08_611d
Jump_08_6103:
	ld a, $06
	ldh [rSVBK], a
	ld hl, wD000
	add hl, de
	ld a, c
	ld [hli], a
	ld [hli], a
	ld [hl], b
	inc hl
	ld [hl], a
	ld de, $03a0
	ld hl, wD000
	add hl, de
	ld [hl], $75
	xor a
	ldh [rSVBK], a
Jump_08_611d:
	pop bc
	ret
Data_08_611f:
	db $b0, $80, $40, $00, $40, $80, $40, $00
Data_08_6127:
	db $00, $03, $00, $04, $00, $05, $00, $00, $00, $07, $00, $08, $00, $09, $00, $00
Jump_08_6137:
	ld hl, wD0E1
	add hl, bc
	ld a, [hl]
	and a
	jr nz, Jump_08_61a9
	ld hl, wD11D
	add hl, bc
	ld a, [hl]
	sub $02
	ld e, a
	ld d, $00
	sla e
	sla e
	sla e
	ld hl, wD0D2
	add hl, bc
	ld a, [hl]
	sla a
	ld l, a
	ld h, $00
	add hl, de
	ld a, l
	ldh [hFF97], a
	ld de, Data_08_6127
	add hl, de
	ldh a, [hFFA7]
	sub [hl]
	inc hl
	ldh a, [hFFA8]
	sbc a, [hl]
	bit 7, a
	jr nz, Jump_08_61d9
	ldh a, [hFF97]
	srl a
	ld e, a
	ld d, $00
	ld hl, Data_08_611f
	add hl, de
	ld a, [hl]
	ldh [hFF97], a
	add a, $24
	ldh [hFF98], a
	ld hl, hFF97
	ldh a, [hFFA9]
	cp [hl]
	jr c, Jump_08_619e
	ld hl, hFF98
	cp [hl]
	jr nc, Jump_08_619e
	ld a, $2f
	ldh [hFFF3], a
	ld hl, wD0D2
	add hl, bc
	inc [hl]
	ld a, [hl]
	cp $03
	jr nz, Jump_08_619d
	call Call_29ef
Jump_08_619d:
	ret
Jump_08_619e:
	ld hl, wD0E1
	add hl, bc
	ld [hl], $01
	ld a, $30
	ldh [hFFF3], a
	ret
Jump_08_61a9:
	ld hl, wD11D
	add hl, bc
	ld e, [hl]
	ld d, $00
	sla e
	ld hl, Data_08_5f8e
	add hl, de
	ld a, [hli]
	ldh [hFF97], a
	ldh a, [hFFB9]
	cp [hl]
	jp nz, Jump_08_61d9
	ld hl, hFF97
	ldh a, [hFFB8]
	cp [hl]
	jp c, Jump_08_61d9
	ld a, e
	srl a
	cp $0e
	jr nz, Jump_08_61d6
	push de
	srl e
	call Call_08_5f3e
	pop de
Jump_08_61d6:
	jp Jump_08_601d
Jump_08_61d9:
	ret
Data_08_61da:
	db $b0, $b0, $40, $40, $b0, $40, $b0, $b0
Data_08_61e2:
	db $00, $02, $f0, $03, $f0, $06, $00, $08, $10, $02, $e0, $04, $20, $06, $10, $09
Jump_08_61f2:
	ld hl, wD0E1
	add hl, bc
	ld a, [hl]
	and a
	jr nz, Jump_08_61a9
	ld hl, wD11D
	add hl, bc
	ld a, [hl]
	sub $0b
	ld e, a
	ld d, $00
	sla e
	sla e
	ld hl, wD0D2
	add hl, bc
	ld a, [hl]
	sla a
	ld l, a
	ld h, $00
	add hl, de
	ld a, l
	ldh [hFF97], a
	ld de, Data_08_61e2
	add hl, de
	ldh a, [hFFA7]
	sub [hl]
	inc hl
	ldh a, [hFFA8]
	sbc a, [hl]
	bit 7, a
	jr nz, Jump_08_6262
	ldh a, [hFF97]
	srl a
	ld e, a
	ld d, $00
	ld hl, Data_08_61da
	add hl, de
	ld a, [hl]
	ldh [hFF97], a
	add a, $24
	ldh [hFF98], a
	ld hl, hFF97
	ldh a, [hFFA9]
	cp [hl]
	jr c, Jump_08_6257
	ld hl, hFF98
	cp [hl]
	jr nc, Jump_08_6257
	ld a, $2f
	ldh [hFFF3], a
	ld hl, wD0D2
	add hl, bc
	inc [hl]
	ld a, [hl]
	cp $02
	jr nz, Jump_08_6256
	call Call_29ef
Jump_08_6256:
	ret
Jump_08_6257:
	ld hl, wD0E1
	add hl, bc
	ld [hl], $01
	ld a, $30
	ldh [hFFF3], a
	ret
Jump_08_6262:
	ret
	db $fa, $83, $c2, $a7, $28, $0b, $af, $21, $00, $d0, $09, $77, $21, $0f, $d0, $09
	db $77, $c9

Func_08_6275:
	call Call_25cb
	ret c
	ld hl, wD02D
	add hl, bc
	push hl
	ld hl, wD01E
	add hl, bc
	ldh a, [hFFA7]
	sub [hl]
	pop hl
	ldh a, [hFFA8]
	sbc a, [hl]
	bit 7, a
	ret nz
	ld hl, wD11D
	add hl, bc
	ld a, [hl]
	and a
	ret nz
	ld [hl], $01
	call Call_08_646d
	call Call_08_63ad
	ld de, $0000
Jump_08_629e:
	ld hl, wD000
	add hl, de
	ld a, [hl]
	and a
	jr z, Jump_08_62b7
	ld hl, wD00F
	add hl, de
	ld a, [hl]
	cp $19
	jr nz, Jump_08_62b7
	ld [hl], $00
	ld hl, wD000
	add hl, de
	ld [hl], $00
Jump_08_62b7:
	inc e
	ld a, e
	cp $0f
	jr nz, Jump_08_629e
	ret
	db $9a, $09, $0a, $00, $f0, $00, $de, $00, $e5, $00, $dc, $00, $e8, $00, $e6, $00
	db $de, $00, $f4, $00, $ed, $00, $e8, $9a, $49, $0a, $00, $f0, $00, $da, $00, $eb
	db $00, $e9, $00, $f4, $00, $f3, $00, $e8, $00, $e7, $00, $de, $00, $fb, $00, $9a
	db $0b, $0a, $00, $f0, $00, $de, $00, $e5, $00, $dc, $00, $e8, $00, $e6, $00, $de
	db $00, $f4, $00, $ed, $00, $e8, $9a, $4b, $0a, $00, $f0, $00, $da, $00, $eb, $00
	db $e9, $00, $f4, $00, $f3, $00, $e8, $00, $e7, $00, $de, $00, $fb, $00, $9a, $a4
	db $01, $00, $d4, $9a, $ad, $01, $00, $d3, $9a, $b5, $01, $00, $d2, $00, $9a, $a4
	db $01, $00, $d8, $9a, $ad, $01, $00, $d7, $9a, $b5, $01, $00, $d6, $00, $9a, $ad
	db $01, $00, $d5, $00, $9a, $af, $01, $00, $d2, $00, $9a, $ad, $01, $00, $d3, $00
	db $9a, $ad, $01, $00, $d4, $00, $9a, $ad, $01, $00, $d1, $00, $9a, $ad, $01, $00
	db $d6, $00, $9a, $ad, $01, $00, $d7, $00, $9a, $ad, $01, $00, $d8, $00, $9a, $ad
	db $01, $00, $d5, $00
Data_08_6372:
	db $1c, $63, $2c, $63, $3c, $63
Data_08_6378:
	db $42, $63, $48, $63, $4e, $63, $54, $63, $5a, $63, $60, $63, $66, $63, $6c, $63
Data_08_6388:
	db $10, $00, $10, $00, $06, $00
Data_08_638e:
	db $06, $00, $06, $00, $06, $00, $06, $00, $06, $00, $06, $00, $06, $00, $06, $00
Data_08_639e:
	db $be, $62, $ed, $62
Data_08_63a2:
	db $00, $00, $00
Data_08_63a5:
	db $01, $00, $00, $00, $00, $00, $00, $00

Call_08_63ad:
	ld a, [wC160]
	and a
	jr nz, Jump_08_63b8
	ld hl, Data_08_63a2
	jr Jump_08_63bb
Jump_08_63b8:
	ld hl, Data_08_63a5
Jump_08_63bb:
	ld a, [wD2E6]
	ld e, a
	ld d, $00
	add hl, de
	ld a, [hl]
	sla a
	ld e, a
	ld hl, Data_08_639e
	add hl, de
	ld e, [hl]
	inc hl
	ld d, [hl]
	ld l, e
	ld h, d
	ld de, wDF01
	ld bc, $002f
	call Call_1441
	ld a, [wD2E6]
	sla a
	ld e, a
	ld d, $00
	ld a, [wC160]
	and a
	jr nz, Jump_08_63f2
	ld hl, Data_08_6388
	add hl, de
	ld a, [hl]
	ldh [hFF97], a
	ld hl, Data_08_6372
	jr Jump_08_63fc
Jump_08_63f2:
	ld hl, Data_08_638e
	add hl, de
	ld a, [hl]
	ldh [hFF97], a
	ld hl, Data_08_6378
Jump_08_63fc:
	add hl, de
	ld a, [hli]
	ld e, a
	ld d, [hl]
	ld l, e
	ld h, d
	ld de, $0000
Jump_08_6405:
	ld a, [hli]
	push hl
	ld hl, wDF2F
	add hl, de
	ld [hl], a
	pop hl
	inc e
	ldh a, [hFF97]
	cp e
	jr nz, Jump_08_6405
	ret
Data_08_6414:
	db $5d, $5e, $5f, $60, $61, $9d, $62, $63, $64, $65, $66, $67
Data_08_6420:
	db $6a, $69, $68, $00, $6e, $6d, $6c, $00, $00, $6b, $00, $00
Data_08_642c:
	db $00, $68, $00, $00, $00, $69, $00, $00, $00, $6a, $00, $00, $00, $9c, $00, $00
	db $00, $6c, $00, $00, $00, $6d, $00, $00, $00, $6e, $00, $00, $00, $6b, $00, $00
Data_08_644c:
	db $01, $30, $0d
Data_08_644f:
	db $01, $35, $36, $08, $43, $11, $44, $4d
Data_08_6457:
	db $c0, $ff, $c0, $ff, $c0, $ff
Data_08_645d:
	db $d0, $ff, $c0, $ff, $c0, $ff, $c0, $ff, $c0, $ff, $c0, $ff, $c0, $ff, $c0, $ff

Call_08_646d:
	push bc
	ld a, [wC160]
	and a
	jr nz, Jump_08_648a
	ld hl, Data_08_644c
	ld de, $0000
Jump_08_647a:
	ld a, [wC162]
	cp [hl]
	jr z, Jump_08_64a0
	inc hl
	inc e
	ld a, e
	cp $03
	jr nz, Jump_08_647a
	jp Jump_08_6595
Jump_08_648a:
	ld hl, Data_08_644f
	ld de, $0000
Jump_08_6490:
	ld a, [wC162]
	cp [hl]
	jr z, Jump_08_64a0
	inc hl
	inc e
	ld a, e
	cp $08
	jr nz, Jump_08_6490
	jp Jump_08_6595
Jump_08_64a0:
	ld a, e
	ld [wD2E6], a
	ld hl, Data_08_6457
	ld a, [wC160]
	and a
	jr z, Jump_08_64b0
	ld hl, Data_08_645d
Jump_08_64b0:
	sla e
	add hl, de
	ld a, [hli]
	ldh [hFF97], a
	ld a, [hl]
	ldh [hFF98], a
	ld hl, wD02D
	add hl, bc
	push hl
	ld hl, wD01E
	add hl, bc
	ldh a, [hFF97]
	add a, [hl]
	ldh [hFFA5], a
	ld [wD2E4], a
	pop hl
	ldh a, [hFF98]
	adc a, [hl]
	ldh [hFFA6], a
	ld [wD2E5], a
	ld hl, wD03C
	add hl, bc
	ld a, [hl]
	add a, $50
	ldh [hFF98], a
	ld a, $06
	ldh [rSVBK], a
	ld bc, $0000
Jump_08_64e3:
	ld hl, Data_08_6414
	add hl, bc
	ld a, [hl]
	ldh [hFFA3], a
	ldh a, [hFFA6]
	ld d, a
	ld e, $00
	ld hl, wD000
	add hl, de
	ld d, $00
	ldh a, [hFF98]
	ld e, a
	add hl, de
	ldh a, [hFFA5]
	swap a
	ld e, a
	add hl, de
	ldh a, [hFFA3]
	ld [hli], a
	ldh a, [hFFA5]
	add a, $10
	ldh [hFFA5], a
	ldh a, [hFFA6]
	adc a, $00
	ldh [hFFA6], a
	ld a, c
	cp $05
	jr nz, Jump_08_651f
	ldh a, [hFFA5]
	sub $60
	ldh [hFFA5], a
	ldh a, [hFF98]
	add a, $10
	ldh [hFF98], a
Jump_08_651f:
	inc c
	ld a, c
	cp $0c
	jr nz, Jump_08_64e3
	ld a, $00
	ldh [rSVBK], a
	ld b, $00
	ld a, [wD2E6]
	ld c, a
	sla c
	sla c
	ld a, $02
	ldh [hFFA1], a
	ld a, [wD2E4]
	sub $20
	ldh [hFFA5], a
	ld a, [wD2E5]
	ldh [hFFA6], a
	ldh a, [hFF98]
	add a, $10
	ldh [hFF98], a
Jump_08_6549:
	ld a, [wC160]
	and a
	jr nz, Jump_08_6554
	ld hl, Data_08_6420
	jr Jump_08_6557
Jump_08_6554:
	ld hl, Data_08_642c
Jump_08_6557:
	add hl, bc
	ld a, [hl]
	ldh [hFFA3], a
	and a
	jr z, Jump_08_657e
	ld a, $06
	ldh [rSVBK], a
	ldh a, [hFFA6]
	ld d, a
	ld e, $00
	ld hl, wD000
	add hl, de
	ld d, $00
	ldh a, [hFF98]
	ld e, a
	add hl, de
	ldh a, [hFFA5]
	swap a
	ld e, a
	add hl, de
	ldh a, [hFFA3]
	ld [hl], a
	ld a, $00
	ldh [rSVBK], a
Jump_08_657e:
	ldh a, [hFFA5]
	add a, $40
	ldh [hFFA5], a
	ldh a, [hFFA6]
	adc a, $00
	ldh [hFFA6], a
	inc c
	inc c
	ldh a, [hFFA1]
	dec a
	ldh [hFFA1], a
	bit 7, a
	jr z, Jump_08_6549
Jump_08_6595:
	pop bc
	ret
	ds 6761, $00
