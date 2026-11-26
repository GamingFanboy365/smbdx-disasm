; Disassembled from Super Mario Bros. Deluxe (USA, Europe)
SECTION "ROM Bank $1d", ROMX[$4000], BANK[$1d]

	db $c3, $09, $40, $c3, $a2, $4d

Call_1d_4006:
	jp Jump_1d_401e
	db $21, $00, $de, $36, $00, $2c, $20, $fb, $3e, $80, $e0, $26, $3e, $77, $e0, $24
	db $3e, $ff, $e0, $25, $c9
Jump_1d_401e:
	ld a, [wDE60]
	ld hl, wDE68
	or [hl]
	ld hl, wDE70
	or [hl]
	ld hl, wDE78
	or [hl]
	call nz, Call_1d_4fff
	ld a, [wDE60]
	cp $6e
	jr nz, Jump_1d_404a
	ld a, [wDE69]
	cp $37
	jr nz, Jump_1d_404a
	ld a, [wDECB]
	cp $7d
	jr z, Jump_1d_4047
	ld a, $ff
Jump_1d_4047:
	ld [wDE68], a
Jump_1d_404a:
	ld hl, wDE68
	ld a, [hl]
	and a
	jr nz, Jump_1d_405d
Jump_1d_4051:
	xor a
	ldh [rNR31], a
	call Call_1d_4745
	ret
	db $af, $ea, $ce, $de, $c9
Jump_1d_405d:
	call Call_1d_4192
	jr Jump_1d_4051

Call_1d_4062:
	ld de, wDE93
	ld hl, wDE78
	ld a, [hli]
	cp $01
	jr z, Jump_1d_4073
	ld a, [hl]
	cp $01
	jr z, Jump_1d_407e
	ret
Jump_1d_4073:
	ld a, $01
	ld [wDE79], a
	ld hl, Data_1d_408b
	jp Jump_1d_4095
Jump_1d_407e:
	ld a, [de]
	dec a
	ld [de], a
	ret nz
	xor a
	ld [wDE79], a
	ld hl, Data_1d_4090
	jr Jump_1d_4095
Data_1d_408b:
	db $3b, $80, $07, $c0, $02
Data_1d_4090:
	db $00, $42, $02, $c0, $04
Jump_1d_4095:
	ld b, $04
	ld c, $20
Jump_1d_4099:
	ld a, [hli]
	ldh [c], a
	inc c
	dec b
	jr nz, Jump_1d_4099
	ld a, [hl]
	ld [de], a
	ret
Data_1d_40a2:
	db $25, $51, $25, $51, $25, $51, $25, $51, $25, $51, $25, $51, $25, $51, $25, $51
	db $25, $51, $25, $51, $25, $51, $25, $51, $25, $51, $25, $51, $25, $51, $25, $51
	db $25, $51, $25, $51, $25, $51, $25, $51, $25, $51, $25, $51, $25, $51, $25, $51
	db $25, $51, $25, $51, $25, $51, $25, $51, $25, $51, $25, $51, $25, $51, $25, $51
	db $25, $51, $25, $51, $8f, $55, $3c, $56, $e1, $56, $c9, $57, $4a, $59, $dd, $59
	db $c6, $5a, $35, $5b, $c0, $5b, $8d, $57, $49, $5d, $f4, $5e, $9f, $66, $40, $68
	db $14, $50, $94, $50, $ce, $68, $90, $69, $7f, $6a, $b4, $6b, $a1, $6d, $a4, $70
	db $3c, $72, $28, $73, $11, $74, $87, $75, $ef, $77, $bd, $7a, $7c, $7d

Call_1d_4120:
	inc e
	dec a
	sla a
	ld c, a
	ld b, $00
	add hl, bc
	ld c, [hl]
	inc hl
	ld b, [hl]
	ld l, c
	ld h, b
	ld a, h
	ret

Call_1d_412f:
	push bc
	ld c, $30
Jump_1d_4132:
	ld a, [hli]
	ldh [c], a
	inc c
	ld a, c
	cp $40
	jr nz, Jump_1d_4132
	pop bc
	ret

Call_1d_413c:
	xor a
	ld [wDE79], a
	ld [wDE4F], a
	ld [wDE98], a
	ld [wDE93], a
	ld [wDEC9], a
	ld [wDEA3], a
	ld a, $08
	ldh [rNR42], a
	ld a, $80
	ldh [rNR44], a
	ret

Call_1d_4158:
	ld a, [wDE69]
	and a
	ret z
	ld a, [wDECA]
	ld [wDECB], a
	ld a, $ff
	ld [wDECA], a
	ld a, [wDE69]
	cp $2d
	jr z, Jump_1d_4172
	jp Jump_1d_4da2
Jump_1d_4172:
	ld [wDED1], a
	xor a
	ld [wDE69], a
	ld [wDED2], a
	ldh [rNR32], a
	ld a, $11
	ldh [rNR22], a
	ldh [rNR42], a
	ld a, $80
	ldh [rNR24], a
	ldh [rNR44], a
	ret
Jump_1d_418b:
	ld a, [wDED1]
	ld [wDE69], a
	ret

Call_1d_4192:
	cp $ff
	jr z, Call_1d_4158
	jr Jump_1d_41b7
	db $fe, $11, $30, $03, $c3, $4e, $42, $fe, $21, $30, $03, $c3, $58, $40, $fe, $31
	db $30, $03, $c3, $58, $40, $fe, $41, $d2, $b7, $41, $c6, $e0, $c3, $4e, $42
Jump_1d_41b7:
	cp $62
	jp c, Jump_1d_41c1
	cp $80
	jp c, Jump_1d_41c6
Jump_1d_41c1:
	xor a
	ld [wDE68], a
	ret
Jump_1d_41c6:
	ld b, a
	ld a, [wDE69]
	add a, $40
	cp [hl]
	jr nz, Jump_1d_41dd
	cp $63
	jr z, Jump_1d_41dd
	cp $65
	jr z, Jump_1d_41dd
	cp $68
	jr z, Jump_1d_41dd
	jr Jump_1d_41c1
Jump_1d_41dd:
	ld a, [hl]
	cp $6d
	jr nz, Jump_1d_41ea
	ld a, [wDED1]
	cp $2d
	jp z, Jump_1d_418b
Jump_1d_41ea:
	ld a, [wDECA]
	ld [wDECB], a
	ld a, [hli]
	ld [wDECA], a
	ld [hl], a
	xor a
	ld [wDED2], a
	ld a, b
	add a, $c0
	cp $31
	jr nz, Jump_1d_4238
	ld b, a
	ld a, $01
	ld [wDED0], a
	ld a, [wDECB]
	cp $62
	call z, Call_1d_4214
	ld [wDED5], a
	ld a, b
	jr Jump_1d_424e

Call_1d_4214:
	ld a, [wDE20]
	sub $30
	ret
Data_1d_421a:
	db $01, $01, $00, $01, $01, $00, $01, $00, $00, $00, $00, $00, $00, $00, $00, $01
	db $01, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $01, $00
Jump_1d_4238:
	ld b, a
	sub $22
	ld hl, Data_1d_421a
	ld e, a
	ld d, $00
	add hl, de
	ld a, [hl]
	and a
	jr nz, Jump_1d_424a
	xor a
	ld [wDED0], a
Jump_1d_424a:
	ld a, b
	ld hl, wDE69
Jump_1d_424e:
	dec hl
	ld [hli], a
	ld b, a
	ld a, $01
	ld [wDECE], a
	ld a, b
	ld [hl], a
	ld b, a
	ld hl, Data_1d_40a2
	and $7f
	call Call_1d_4120
	call Call_1d_446d
	jp Jump_1d_4411
Data_1d_4267:
	db $01, $00, $ff, $ff, $00, $00, $01, $00, $ff, $ff, $00, $00, $01, $00, $ff, $ff
	db $00, $00, $01, $00, $ff, $ff, $00, $00, $01, $00, $ff, $ff, $00, $00, $01, $00
	db $ff, $ff, $00, $00, $01, $00, $ff, $ff, $00, $00, $01, $00, $ff, $ff, $00, $00
	db $01, $00, $ff, $ff, $00, $00, $01, $00, $ff, $ff, $00, $00, $01, $00, $ff, $ff
	db $00, $00, $01, $00, $ff, $ff, $00, $00, $01, $00, $ff, $ff, $00, $00, $01, $00
	db $ff, $ff, $00, $00, $01, $00, $ff, $ff, $00, $00, $01, $00, $ff, $ff, $00, $00
	db $01, $00, $ff, $ff, $00, $00, $01, $00, $ff, $ff, $00, $00, $01, $00, $ff, $ff
	db $00, $00, $01, $00, $ff, $ff, $00, $00, $01, $00, $ff, $ff, $00, $00, $01, $00
	db $ff, $ff, $00, $00, $01, $00, $ff, $ff, $00, $00, $01, $00, $ff, $ff, $00, $00
	db $01, $00, $ff, $ff, $00, $00, $01, $00, $ff, $ff, $00, $00, $01, $00, $ff, $ff
	db $00, $00, $01, $00, $ff, $ff, $00, $00, $01, $00, $ff, $ff, $00, $00, $01, $00
	db $ff, $ff, $00, $00, $01, $00, $ff, $ff, $00, $00, $01, $00, $ff, $ff, $00, $00
	db $01, $00, $ff, $ff, $00, $00, $01, $00, $ff, $ff, $00, $00, $01, $00, $ff, $ff
	db $00, $00, $01, $00, $ff, $ff, $00, $00, $01, $00, $ff, $ff, $00, $00, $01, $00
	db $ff, $ff, $00, $00, $01, $00, $ff, $ff, $00, $00, $01, $00, $ff, $ff, $00, $00
	db $01, $00, $ff, $ff, $00, $00, $01, $00, $ff, $ff, $00, $00, $01, $00, $ff, $ff
	db $00, $00, $01, $00, $ff, $ff, $00, $00, $01, $00, $ff, $ff, $00, $00, $01, $00
	db $ff, $ff, $00, $00, $01, $00, $ff, $ff, $00, $00, $01, $00, $ff, $ff, $00, $00
	db $01, $00, $ff, $ff, $00, $00, $01, $00, $ff, $ff, $00, $00, $01, $00, $ff, $ff
	db $00, $00, $01, $00, $ff, $ff, $00, $00, $01, $00, $ff, $ff, $00, $00, $01, $00
	db $ff, $ff, $00, $00, $01, $00, $ff, $ff, $00, $00, $01, $00, $ff, $ff, $00, $00
	db $01, $00, $ff, $ff, $00, $00, $01, $00, $ff, $ff, $00, $00, $01, $00, $ff, $ff
	db $00, $00, $01, $00, $ff, $ff, $00, $00, $01, $00, $ff, $ff, $00, $00, $01, $00
	db $ff, $ff, $00, $00, $01, $00, $ff, $ff, $00, $00, $01, $00, $ff, $ff, $00, $00
Jump_1d_43e7:
	ld a, [wDEE7]
	and a
	jp z, Jump_1d_4960
	xor a
	ldh [rNR30], a
	ld [wDEE7], a
	push hl
	ld a, [wDE36]
	ld l, a
	ld a, [wDE37]
	ld h, a
	push bc
	ld c, $30
Jump_1d_4400:
	ld a, [hli]
	ldh [c], a
	inc c
	ld a, c
	cp $40
	jr nz, Jump_1d_4400
	ld a, $80
	ldh [rNR30], a
	pop bc
	pop hl
	jp Jump_1d_4960
Jump_1d_4411:
	ld a, [wDE69]
	ld hl, Data_1d_4267
	ld bc, wDE55
	ld a, [hli]
	ld [bc], a
	inc c
	xor a
	ld [bc], a
	inc c
	ld a, [hli]
	ld [bc], a
	inc c
	xor a
	ld [bc], a
	inc c
	ld a, [hli]
	ld [bc], a
	ldh [rNR51], a
	inc c
	ld a, [hli]
	ld [bc], a
	inc c
	ld a, [hli]
	ld [bc], a
	inc c
	ld a, [hli]
	ld [bc], a
	ret

Call_1d_4434:
	ld hl, wDE55
	ld a, [hli]
	cp $01
	ret z
	inc [hl]
	ld a, [hli]
	cp [hl]
	ret nz
	dec l
	ld [hl], $00
	inc l
	inc l
	inc [hl]
	ld a, [hli]
	and $03
	ld c, l
	ld b, h
	and a
	jr z, Jump_1d_4458
	inc c
	cp $01
	jr z, Jump_1d_4458
	inc c
	cp $02
	jr z, Jump_1d_4458
	inc c
Jump_1d_4458:
	ld a, [bc]
	ldh [rNR51], a
	ret

Call_1d_445c:
	ld a, [hli]
	ld c, a
	ld a, [hl]
	ld b, a
	ld a, [bc]
	ld [de], a
	inc e
	inc bc
	ld a, [bc]
	ld [de], a
	ret

Call_1d_4467:
	ld a, [hli]
	ld [de], a
	inc e
	ld a, [hli]
	ld [de], a
	ret

Call_1d_446d:
	ld a, [wDE79]
	cp $05
	jr z, Jump_1d_448f
	cp $0c
	jr z, Jump_1d_448f
	cp $1a
	jr z, Jump_1d_448f
	cp $24
	jr z, Jump_1d_448f
	cp $2a
	jr z, Jump_1d_448f
	cp $2e
	jr z, Jump_1d_448f
	cp $3f
	jr z, Jump_1d_448f
	call Call_1d_413c
Jump_1d_448f:
	call Call_1d_4dd0
	ld de, wDE00
	ld b, $00
	ld a, [hli]
	ld [de], a
	inc e
	call Call_1d_4467
	ld de, wDE10
	call Call_1d_4467
	ld de, wDE20
	call Call_1d_4467
	ld de, wDE30
	call Call_1d_4467
	ld de, wDE40
	call Call_1d_4467

Call_1d_44b5:
	ld hl, wDE10
	ld de, wDE14
	call Call_1d_445c
	ld hl, wDE20
	ld de, wDE24
	call Call_1d_445c
	ld hl, wDE30
	ld de, wDE34
	call Call_1d_445c
	ld hl, wDE40
	ld de, wDE44
	call Call_1d_445c
	ld bc, $0410
	ld hl, wDE12
Jump_1d_44df:
	ld [hl], $01
	ld a, c
	add a, l
	ld l, a
	dec b
	jr nz, Jump_1d_44df
	xor a
	ld [wDE1E], a
	ld [wDE2E], a
	ld [wDE3E], a
	ret
Jump_1d_44f2:
	push hl
	ld a, e
	ld [wDE36], a
	ld a, d
	ld [wDE37], a
	ld a, [wDE3F]
	bit 7, a
	jr nz, Jump_1d_4511
	ldh a, [rNR30]
	bit 7, a
	jr z, Jump_1d_450b
	xor a
	ldh [rNR30], a
Jump_1d_450b:
	xor a
	ld l, e
	ld h, d
	call Call_1d_412f
Jump_1d_4511:
	pop hl
	jr Jump_1d_453e
Jump_1d_4514:
	call Call_1d_4544
	call Call_1d_4559
	ld e, a
	call Call_1d_4544
	call Call_1d_4559
	ld d, a
	call Call_1d_4544
	call Call_1d_4559
	ld c, a
	inc l
	inc l
	ld [hl], e
	inc l
	ld [hl], d
	inc l
	ld [hl], c
	dec l
	dec l
	dec l
	dec l
	push hl
	ld hl, wDE50
	ld a, [hl]
	pop hl
	cp $03
	jr z, Jump_1d_44f2
Jump_1d_453e:
	call Call_1d_4544
	jp Jump_1d_4767

Call_1d_4544:
	push de
	ld a, [hli]
	ld e, a
	ld a, [hld]
	ld d, a
	inc de
Jump_1d_454a:
	ld a, e
	ld [hli], a
	ld a, d
	ld [hld], a
	pop de
	ret

Call_1d_4550:
	push de
	ld a, [hli]
	ld e, a
	ld a, [hld]
	ld d, a
	inc de
	inc de
	jr Jump_1d_454a

Call_1d_4559:
	ld a, [hli]
	ld c, a
	ld a, [hld]
	ld b, a
	ld a, [bc]
	ld b, a
	ret
Jump_1d_4560:
	pop hl
	jr Jump_1d_45b3
Jump_1d_4563:
	ld a, [wDE50]
	cp $03
	jr nz, Jump_1d_4599
	ld a, [wDE3B]
	and a
	jr z, Jump_1d_4589
	cp $03
	jr z, Jump_1d_4589
	inc a
	ld [wDE3B], a
	ld a, [wDE3F]
	bit 7, a
	jr nz, Jump_1d_4589
	ld a, [wDE3B]
	cp $03
	jr nz, Jump_1d_4589
	xor a
	ldh [rNR32], a
Jump_1d_4589:
	ld a, [wDE38]
	bit 7, a
	jr z, Jump_1d_4599
	ld a, [hl]
	cp $06
	jr nz, Jump_1d_4599
	ld a, $40
	ldh [rNR32], a
Jump_1d_4599:
	push hl
	ld a, l
	add a, $09
	ld l, a
	ld a, [hl]
	and a
	jr nz, Jump_1d_4560
	ld a, l
	add a, $04
	ld l, a
	bit 7, [hl]
	jr nz, Jump_1d_4560
	pop hl
	call Call_1d_49b8
	push hl
	call Call_1d_4a41
	pop hl
Jump_1d_45b3:
	dec l
	dec l
	jp Jump_1d_4998
Jump_1d_45b8:
	dec l
	dec l
	dec l
	dec l
	call Call_1d_4550
Jump_1d_45bf:
	ld a, l
	add a, $04
	ld e, a
	ld d, h
	call Call_1d_445c
	cp $00
	jr z, Jump_1d_45ea
	cp $ff
	jr z, Jump_1d_45d3
	inc l
	jp Jump_1d_4765
Jump_1d_45d3:
	dec l
	push hl
	call Call_1d_4550
	call Call_1d_4559
	ld e, a
	call Call_1d_4544
	call Call_1d_4559
	ld d, a
	pop hl
	ld a, e
	ld [hli], a
	ld a, d
	ld [hld], a
	jr Jump_1d_45bf
Jump_1d_45ea:
	ld a, [wDE69]
	cp $31
	jp nz, Jump_1d_46a7
	ld a, [wDED5]
	cp $62
	jr c, Jump_1d_4603
	ld [wDE68], a
	xor a
	ld [wDECE], a
	jp Jump_1d_401e
Jump_1d_4603:
	push af
	call Call_1d_4158
	pop af
	cp $1c
	jr nz, Jump_1d_460e
	ld a, $02
Jump_1d_460e:
	ld hl, Data_1d_5132
	ld e, a
	ld d, $00
	add hl, de
	ld de, wDE20
	call Call_1d_46a1
	ld de, $0022
	add hl, de
	ld de, wDE10
	call Call_1d_46a1
	ld de, $0022
	add hl, de
	ld de, wDE30
	call Call_1d_46a1
	ld de, $0020
	add hl, de
	ld de, wDE40
	call Call_1d_46a1
	xor a
	ld [wDE00], a
	ld hl, Data_1d_4d62
	ld de, wDE01
	call Call_1d_46a1
	call Call_1d_44b5
	ld hl, $0067
	ld de, wDE16
	call Call_1d_46a1
	ld de, wDE26
	call Call_1d_46a1
	ld hl, Data_1d_557f
	ld de, wDE36
	call Call_1d_46a1
	ld a, $80
	ld [wDE18], a
	ld [wDE28], a
	ld a, $21
	ld [wDE38], a
	ld hl, $0000
	ld de, wDE1C
	call Call_1d_46a1
	ld de, wDE2C
	call Call_1d_46a1
	ld de, wDE3C
	call Call_1d_46a1
	ld de, wDE4C
	call Call_1d_46a1
	xor a
	ld [wDE1B], a
	ld [wDE2B], a
	ld [wDE3B], a
	ld [wDE4B], a
	ld a, $22
	ld [wDE69], a
	ld a, $62
	ld [wDECA], a
	ret

Call_1d_46a1:
	ld a, l
	ld [de], a
	inc de
	ld a, h
	ld [de], a
	ret
Jump_1d_46a7:
	ld hl, wDE69
	ld [hl], $00
	call Call_1d_4158
	ret

Func_1d_46b0:
	call Call_1d_4544
	call Call_1d_4559
	ld [wDE01], a
	call Call_1d_4544
	call Call_1d_4559
	ld [wDE02], a
	jr Jump_1d_46cd
	db $cd, $44, $45, $cd, $59, $45, $ea, $00, $de
Jump_1d_46cd:
	call Call_1d_4544
	jp Jump_1d_4767
Jump_1d_46d3:
	call Call_1d_4544
	call Call_1d_4559
	push hl
	ld a, l
	add a, $0b
	ld l, a
	ld c, [hl]
	ld a, b
	or c
	ld [hl], a
	ld b, h
	ld c, l
	dec c
	dec c
	pop hl
	ld a, [hli]
	ld e, a
	ld a, [hld]
	ld d, a
	inc de
	ld a, e
	ld [hli], a
	ld a, d
	ld [hld], a
	ld a, d
	ld [bc], a
	dec c
	ld a, e
	ld [bc], a
	jr Jump_1d_4767
Jump_1d_46f7:
	push hl
	ld a, l
	add a, $0b
	ld l, a
	ld a, [hl]
	dec [hl]
	ld a, [hl]
	and $7f
	jr z, Jump_1d_4710
	ld b, h
	ld c, l
	dec c
	dec c
	dec c
	pop hl
	ld a, [bc]
	ld [hli], a
	inc c
	ld a, [bc]
	ld [hld], a
	jr Jump_1d_4767
Jump_1d_4710:
	pop hl
	jr Jump_1d_46cd
Jump_1d_4713:
	call Call_1d_4544
	call Call_1d_4559
	and $77
	ldh [rNR50], a
	call Call_1d_4544
	jr Jump_1d_4767
Jump_1d_4722:
	call Call_1d_4544
	call Call_1d_4559
	ld b, a
	ld a, [wDE50]
	cp $01
	jr z, Jump_1d_4739
	cp $02
	jr z, Jump_1d_473f
Jump_1d_4734:
	call Call_1d_4544
	jr Jump_1d_4767
Jump_1d_4739:
	ld a, b
	ld [wDE80], a
	jr Jump_1d_4734
Jump_1d_473f:
	ld a, b
	ld [wDE81], a
	jr Jump_1d_4734

Call_1d_4745:
	ld hl, wDE69
	ld a, [hl]
	and a
	ret z
	ld a, [wDECE]
	and a
	ret z
	call Call_1d_4434
	ld a, $01
	ld [wDE50], a
	ld hl, wDE10
Jump_1d_475b:
	inc l
	ld a, [hli]
	and a
	jp z, Jump_1d_45b3
	dec [hl]
	jp nz, Jump_1d_4563
Jump_1d_4765:
	inc l
	inc l
Jump_1d_4767:
	call Call_1d_4559
	cp $00
	jp z, Jump_1d_45b8
	cp $9d
	jp z, Jump_1d_4514
	cp $9b
	jp z, Jump_1d_46d3
	cp $9c
	jp z, Jump_1d_46f7
	cp $97
	jp z, Jump_1d_4b16
	cp $98
	jp z, Jump_1d_4b25
	cp $9a
	jp z, Jump_1d_4713
	cp $99
	jp z, Jump_1d_4722
	and $f0
	cp $a0
	jr nz, Jump_1d_480c
	ld a, b
	and $0f
	ld c, a
	ld b, $00
	push hl
	ld de, wDE01
	ld a, [de]
	ld l, a
	inc e
	ld a, [de]
	ld h, a
	ld a, [wDED0]
	and a
	jr z, Jump_1d_47ce
	ld a, [wDECA]
	cp $68
	jr z, Jump_1d_47c1
	cp $65
	jr z, Jump_1d_47cb
	cp $7e
	jr z, Jump_1d_47c6
	ld hl, Data_1d_4d08
	jr Jump_1d_47ce
Jump_1d_47c1:
	ld hl, Data_1d_4d17
	jr Jump_1d_47ce
Jump_1d_47c6:
	ld hl, Data_1d_4d17
	jr Jump_1d_47ce
Jump_1d_47cb:
	ld hl, Data_1d_4d80
Jump_1d_47ce:
	add hl, bc
	ld a, [hl]
	pop hl
	push hl
	ld d, a
	inc l
	inc l
	inc l
	ld a, [hl]
	and $f0
	jr nz, Jump_1d_47de
	ld a, d
	jr Jump_1d_4803
Jump_1d_47de:
	ld e, a
	ld a, d
	push af
	srl a
	sla e
	jr c, Jump_1d_47ef
	ld d, a
	srl a
	sla e
	jr c, Jump_1d_47ef
	add a, d
Jump_1d_47ef:
	ld c, a
	and a
	jr nz, Jump_1d_47f5
	ld c, $02
Jump_1d_47f5:
	ld de, wDE50
	ld a, [de]
	dec a
	ld e, a
	ld d, $00
	ld hl, wDE07
	add hl, de
	ld [hl], c
	pop af
Jump_1d_4803:
	pop hl
	dec l
	ld [hli], a
	call Call_1d_4544
	call Call_1d_4559
Jump_1d_480c:
	ld a, [wDE50]
	cp $04
	jr z, Jump_1d_484b
	push de
	ld de, wDEB0
	call Call_1d_4b65
	xor a
	ld [de], a
	inc e
	ld [de], a
	ld de, wDEB6
	call Call_1d_4b65
	inc e
	xor a
	ld [de], a
	ld a, [wDE50]
	cp $03
	jr nz, Jump_1d_484a
	ld de, wDE9E
	ld a, [de]
	and a
	jr z, Jump_1d_483c
	ld a, $01
	ld [de], a
	xor a
	ld [wDE9F], a
Jump_1d_483c:
	ld de, wDED9
	ld a, [de]
	and a
	jr z, Jump_1d_484a
	ld a, $01
	ld [de], a
	xor a
	ld [wDEDA], a
Jump_1d_484a:
	pop de
Jump_1d_484b:
	ld c, b
	ld b, $00
	call Call_1d_4544
	ld a, [wDE50]
	cp $04
	jp z, Jump_1d_4891
	push hl
	ld a, l
	add a, $05
	ld l, a
	ld e, l
	ld d, h
	inc l
	inc l
	ld a, c
	cp $01
	jr z, Jump_1d_4888
	ld [hl], $00
	ld a, [wDE00]
	and a
	jr z, Jump_1d_487b
	ld l, a
	ld h, $00
	bit 7, l
	jr z, Jump_1d_4878
	ld h, $ff
Jump_1d_4878:
	add hl, bc
	ld b, h
	ld c, l
Jump_1d_487b:
	ld hl, Data_1d_4c2f
	add hl, bc
	ld a, [hli]
	ld [de], a
	inc e
	ld a, [hl]
	ld [de], a
	pop hl
	jp Jump_1d_48c2
Jump_1d_4888:
	ld a, [hl]
	and a
	jr nz, Jump_1d_488e
	ld [hl], $01
Jump_1d_488e:
	pop hl
	jr Jump_1d_48c2
Jump_1d_4891:
	push hl
	ld a, c
	cp $ff
	jr z, Jump_1d_48af
	ld de, wDE46
	ld hl, Data_1d_4cc1
	add hl, bc
Jump_1d_489e:
	ld a, [hli]
	ld [de], a
	inc e
	ld a, e
	cp $4b
	jr nz, Jump_1d_489e
	ld c, $20
	ld hl, wDE44
	ld b, $00
	jr Jump_1d_48ff
Jump_1d_48af:
	ld a, [wDE4F]
	bit 7, a
	jp nz, Jump_1d_4993
	ld a, $01
	ld [wDE78], a
	call Call_1d_4062
	jp Jump_1d_4993
Jump_1d_48c2:
	push hl
	ld b, $00
	ld a, [wDE50]
	cp $01
	jr z, Jump_1d_48fc
	cp $02
	jr z, Jump_1d_48f8
	ld c, $1a
	ld a, [wDE3F]
	bit 7, a
	jr nz, Jump_1d_48ed
	ldh a, [c]
	bit 7, a
	jr z, Jump_1d_48e8
	ldh a, [rNR52]
	bit 3, a
	jr z, Jump_1d_48e6
	jr Jump_1d_48ed
Jump_1d_48e6:
	xor a
	ldh [c], a
Jump_1d_48e8:
	ld a, $80
	ldh [c], a
	ldh [rNR34], a
Jump_1d_48ed:
	inc c
	inc l
	inc l
	inc l
	inc l
	ld a, [hli]
	ld e, a
	ld d, $00
	jr Jump_1d_4910
Jump_1d_48f8:
	ld c, $16
	jr Jump_1d_48ff
Jump_1d_48fc:
	ld c, $10
	inc c
Jump_1d_48ff:
	inc l
	inc l
	ld a, [hli]
	ld e, a
	ld a, [hl]
	and a
	jr z, Jump_1d_490d
	push hl
	ld a, [hld]
	ld l, [hl]
	ld h, a
	ld e, [hl]
	pop hl
Jump_1d_490d:
	inc l
	ld a, [hli]
	ld d, a
Jump_1d_4910:
	push hl
	inc l
	inc l
	ld a, [hli]
	and a
	jr z, Jump_1d_494d
	cp $01
	jr nz, Jump_1d_4946
	dec hl
	ld [hl], $02
	inc hl
	ld a, [wDE50]
	cp $03
	jr z, Jump_1d_4949
	cp $02
	jr z, Jump_1d_4936
	ld a, [wDED2]
	bit 0, a
	jr z, Jump_1d_4946
	ld a, [wDE80]
	jr Jump_1d_4940
Jump_1d_4936:
	ld a, [wDED2]
	bit 1, a
	jr z, Jump_1d_4946
	ld a, [wDE81]
Jump_1d_4940:
	and a
	jr z, Jump_1d_4946
	ld e, a
	jr Jump_1d_494d
Jump_1d_4946:
	pop hl
	jr Jump_1d_4993
Jump_1d_4949:
	ld e, $40
	jr Jump_1d_494d
Jump_1d_494d:
	inc l
	inc l
	ld [hl], $00
	inc l
	ld a, [hl]
	pop hl
	bit 7, a
	jr nz, Jump_1d_4993
	ld a, [wDE50]
	cp $03
	jp z, Jump_1d_43e7
Jump_1d_4960:
	ld a, d
	or b
	ldh [c], a
	inc c
	ld a, e
	ldh [c], a
	inc c
	ld a, [hli]
	ldh [c], a
	ld a, [wDE50]
	cp $01
	jr z, Jump_1d_4986
	cp $02
	jr z, Jump_1d_497c
	cp $03
	jr nz, Jump_1d_498e
	inc c
	ld a, [hl]
	jr Jump_1d_4992
Jump_1d_497c:
	ld a, [wDED2]
	set 1, a
	ld [wDED2], a
	jr Jump_1d_498e
Jump_1d_4986:
	ld a, [wDED2]
	set 0, a
	ld [wDED2], a
Jump_1d_498e:
	inc c
	ld a, [hl]
	or $80
Jump_1d_4992:
	ldh [c], a
Jump_1d_4993:
	pop hl
	dec l
	ld a, [hld]
	ld [hld], a
	dec l
Jump_1d_4998:
	ld de, wDE50
	ld a, [de]
	cp $04
	jr z, Jump_1d_49a9
	inc a
	ld [de], a
	ld a, $10
	add a, l
	ld l, a
	jp Jump_1d_475b
Jump_1d_49a9:
	ld hl, wDE1E
	inc [hl]
	ld hl, wDE2E
	inc [hl]
	ld hl, wDE3E
	inc [hl]
	ret
Jump_1d_49b6:
	pop hl
	ret

Call_1d_49b8:
	push hl
	ld a, l
	add a, $06
	ld l, a
	ld a, [hl]
	and $0f
	jr z, Jump_1d_49da
	ld [wDE51], a
	ld a, [wDE50]
	ld c, $13
	cp $01
	jr z, Jump_1d_4a1c
	ld c, $18
	cp $02
	jr z, Jump_1d_4a1c
	ld c, $1d
	cp $03
	jr z, Jump_1d_4a1c
Jump_1d_49da:
	ld a, [wDE50]
	cp $04
	jp z, Jump_1d_49b6
	ld de, wDEB6
	call Call_1d_4b65
	ld a, [de]
	and a
	jp z, Jump_1d_4a03
	ld a, [wDE50]
	ld c, $13
	cp $01
	jp z, Jump_1d_4b2e
	ld c, $18
	cp $02
	jp z, Jump_1d_4b2e
	ld c, $1d
	jp Jump_1d_4b2e
Jump_1d_4a03:
	ld a, [wDE50]
	cp $03
	jp nz, Jump_1d_49b6
	ld a, [wDE9E]
	and a
	jp nz, Jump_1d_4ae0
	ld a, [wDED9]
	and a
	jp nz, Jump_1d_4c05
	jp Jump_1d_49b6
Jump_1d_4a1c:
	inc l
	ld a, [hli]
	ld e, a
	ld a, [hl]
	and $0f
	ld d, a
	push de
	ld a, l
	add a, $04
	ld l, a
	ld b, [hl]
	ld a, [wDE51]
	cp $01
	jp z, Jump_1d_4b8d
	cp $02
	jp z, Jump_1d_4b7b
	ld hl, rIE
	pop de
	add hl, de
	call Call_1d_4b54
	jp Jump_1d_49da

Call_1d_4a41:
	ld a, [wDE1B]
	and a
	jr nz, Jump_1d_4a85
	ld a, [wDE17]
	and a
	jr z, Jump_1d_4a85
	ld a, [wDED2]
	bit 0, a
	jr z, Jump_1d_4a85
	ld a, [wDE1F]
	bit 7, a
	jr nz, Jump_1d_4a85
	ld a, [wDE16]
	ld l, a
	ld a, [wDE17]
	ld h, a
	ld a, [wDE1E]
	and a
	jr z, Jump_1d_4a85
	cp $30
	jr nc, Jump_1d_4a85
	ld e, a
	ld d, $00
	add hl, de
	ld a, [hl]
	and a
	jr z, Jump_1d_4a85
	ldh [rNR12], a
	ld a, [wDE19]
	ldh [rNR13], a
	ld a, [wDE1A]
	or $80
	ldh [rNR14], a
	jr Jump_1d_4a85
Jump_1d_4a85:
	ld a, [wDE2B]
	and a
	ret nz
	ld a, [wDE27]
	and a
	ret z
	ld a, [wDED2]
	bit 1, a
	ret z
	ld a, [wDE2F]
	bit 7, a
	ret nz
	ld a, [wDE26]
	ld l, a
	ld a, [wDE27]
	ld h, a
	ld a, [wDE2E]
	and a
	ret z
	cp $30
	ret nc
	ld e, a
	ld d, $00
	add hl, de
	ld a, [hl]
	and a
	ret z
	ldh [rNR22], a
	ld a, [wDE29]
	ldh [rNR23], a
	ld a, [wDE2A]
	or $80
	ldh [rNR24], a
	ret

Func_1d_4ac1:
	ld a, $01
	ld [wDECD], a
	call Call_1d_4544
	jp Jump_1d_4767
	db $af, $18, $f4, $3e, $01, $ea, $9e, $de, $cd, $44, $45, $c3, $67, $47, $af, $ea
	db $9e, $de, $18, $f1
Jump_1d_4ae0:
	cp $02
	jp z, Jump_1d_49b6
	ld bc, wDE9F
	call Call_1d_4b12
	ld c, $1c
	ld b, $40
	cp $03
	jr z, Jump_1d_4b0d
	ld b, $60
	cp $05
	jr z, Jump_1d_4b0d
	cp $0a
	jr z, Jump_1d_4b0d
	ld b, $00
	cp $07
	jr z, Jump_1d_4b0d
	cp $0d
	jp nz, Jump_1d_49b6
	ld a, $02
	ld [wDE9E], a
Jump_1d_4b0d:
	ld a, b
	ldh [c], a
	jp Jump_1d_49b6

Call_1d_4b12:
	ld a, [bc]
	inc a
	ld [bc], a
	ret
Jump_1d_4b16:
	ld de, wDEB6
	call Call_1d_4b65
	ld a, $01
Jump_1d_4b1e:
	ld [de], a
	call Call_1d_4544
	jp Jump_1d_4767
Jump_1d_4b25:
	ld de, wDEB6
	call Call_1d_4b65
	xor a
	jr Jump_1d_4b1e
Jump_1d_4b2e:
	inc e
	ld a, [de]
	and a
	jr nz, Jump_1d_4b44
	inc a
	ld [de], a
	pop hl
	push hl
	call Call_1d_4b49
Jump_1d_4b3a:
	ld hl, hFFE0
	add hl, de
	call Call_1d_4b54
	jp Jump_1d_49b6
Jump_1d_4b44:
	call Call_1d_4b6e
	jr Jump_1d_4b3a

Call_1d_4b49:
	ld a, $07
	add a, l
	ld l, a
	ld a, [hli]
	ld e, a
	ld a, [hl]
	and $0f
	ld d, a
	ret

Call_1d_4b54:
	ld de, wDEA4
	call Call_1d_4b65
	ld a, l
	ldh [c], a
	ld [de], a
	inc c
	inc e
	ld a, h
	and $0f
	ldh [c], a
	ld [de], a
	ret

Call_1d_4b65:
	ld a, [wDE50]
	dec a
	sla a
	add a, e
	ld e, a
	ret

Call_1d_4b6e:
	ld de, wDEA4
	call Call_1d_4b65
	ld a, [de]
	ld l, a
	inc e
	ld a, [de]
	ld d, a
	ld e, l
	ret
Jump_1d_4b7b:
	pop de
	ld de, wDEB0
	call Call_1d_4b65
	ld a, [de]
	and a
	jr nz, Jump_1d_4b88
	ld a, $10
Jump_1d_4b88:
	inc a
	ld [de], a
	inc e
	jr Jump_1d_4b98
Jump_1d_4b8d:
	pop de
	ld de, wDEB0
	call Call_1d_4b65
	ld a, [de]
	inc a
	ld [de], a
	inc e
Jump_1d_4b98:
	cp $19
	jr z, Jump_1d_4bcd
	cp $2d
	jr z, Jump_1d_4bc6
	ld a, [de]
	and a
	jp z, Jump_1d_49da
Jump_1d_4ba5:
	dec e
	ld a, [de]
	sub $19
	sla a
	ld l, a
	ld h, $00
	ld de, Data_1d_4bd2
	add hl, de
	ld a, [hli]
	ld d, a
	ld a, [hl]
	ld e, a
	pop hl
	push hl
	push de
	call Call_1d_4b49
	ld h, d
	ld l, e
	pop de
	add hl, de
	call Call_1d_4b54
	jp Jump_1d_49da
Jump_1d_4bc6:
	dec e
	ld a, $19
	ld [de], a
	inc e
	jr Jump_1d_4ba5
Jump_1d_4bcd:
	ld a, $01
	ld [de], a
	jr Jump_1d_4ba5
Data_1d_4bd2:
	db $00, $00, $00, $00, $00, $01, $00, $01, $00, $02, $00, $02, $00, $00, $00, $00
	db $ff, $ff, $ff, $ff, $ff, $fe, $ff, $fe, $00, $00, $00, $01, $00, $02, $00, $01
	db $00, $00, $ff, $ff, $ff, $fe, $ff, $ff, $3e, $01, $ea, $d9, $de, $cd, $44, $45
	db $c3, $67, $47
Jump_1d_4c05:
	cp $02
	jp z, Jump_1d_49b6
	ld bc, wDEDA
	call Call_1d_4b12
	ld c, $1c
	ld b, $60
	cp $03
	jp z, Jump_1d_4b0d
	ld b, $40
	cp $05
	jp z, Jump_1d_4b0d
	ld b, $20
	cp $06
	jp nz, Jump_1d_49b6
	ld a, $02
	ld [wDED9], a
	jp Jump_1d_4b0d
Data_1d_4c2f:
	db $00, $0f, $2c, $00, $9c, $00, $06, $01, $6b, $01, $c9, $01, $23, $02, $77, $02
	db $c6, $02, $12, $03, $56, $03, $9b, $03, $da, $03, $16, $04, $4e, $04, $83, $04
	db $b5, $04, $e5, $04, $11, $05, $3b, $05, $63, $05, $89, $05, $ac, $05, $ce, $05
	db $ed, $05, $0a, $06, $27, $06, $42, $06, $5b, $06, $72, $06, $89, $06, $9e, $06
	db $b2, $06, $c4, $06, $d6, $06, $e7, $06, $f7, $06, $06, $07, $14, $07, $21, $07
	db $2d, $07, $39, $07, $44, $07, $4f, $07, $59, $07, $62, $07, $6b, $07, $74, $07
	db $7b, $07, $83, $07, $8a, $07, $90, $07, $97, $07, $9d, $07, $a2, $07, $a7, $07
	db $ac, $07, $b1, $07, $b6, $07, $ba, $07, $be, $07, $c1, $07, $c5, $07, $c8, $07
	db $cb, $07, $ce, $07, $d1, $07, $d4, $07, $d6, $07, $d9, $07, $db, $07, $dd, $07
	db $df, $07
Data_1d_4cc1:
	db $00, $08, $00, $00, $00, $c0, $09, $00, $38, $34, $c0, $88, $00, $2b, $05, $c0
	db $86, $00, $13, $10, $c0, $43, $00, $20, $40, $80, $56, $00, $2b, $05, $c0, $91
	db $00, $39, $05, $c0, $f2, $00, $00, $18, $80, $61, $00, $3a, $05, $c0, $81, $00
	db $3a, $37, $c0, $57, $00, $00, $60, $80, $02, $04, $08, $10, $20, $40, $01, $18
	db $30, $02, $06, $0e, $1e, $16, $0c
Data_1d_4d08:
	db $01, $03, $06, $0c, $18, $30, $09, $12, $24, $02, $04, $08, $01, $01, $08
Data_1d_4d17:
	db $02, $04, $08, $10, $20, $40, $0c, $18, $30, $02, $05, $03, $01, $01, $60, $03
	db $05, $0a, $14, $28, $50, $0f, $1e, $3c, $02, $08, $0d, $0e, $01, $78, $03, $06
	db $0c, $18, $30, $60, $12, $24, $48, $03, $08, $10, $02, $04, $90, $03, $07, $0e
	db $1c, $38, $70, $15, $2a, $54, $04, $09, $12, $02, $01, $a8, $04, $08, $10, $20
	db $40, $80, $18, $30, $60, $04, $02, $01, $01, $00, $c0
Data_1d_4d62:
	db $02, $04, $09, $12, $24, $48, $0c, $1b, $36, $02, $06, $0c, $01, $01, $6c, $04
	db $08, $0b, $16, $2c, $50, $0f, $21, $3c, $02, $09, $10, $02, $01, $78
Data_1d_4d80:
	db $01, $02, $03, $06, $10, $20, $05, $09, $18, $01, $02, $04, $02, $02, $02, $10
	db $32, $22, $47, $81, $20, $00, $9c, $4d, $ff, $ff, $96, $4d, $9b, $20, $ae, $01
	db $9c, $00
Jump_1d_4da2:
	xor a
	ld [wDE79], a
	ld [wDE4F], a
	ld [wDE98], a
	ld [wDE93], a
	ld [wDEC9], a
	ld [wDEA3], a
	ld [wDEE5], a
	ld a, $08
	ldh [rNR42], a
	ld a, $80
	ldh [rNR44], a
	ld a, $ff
	ldh [rNR51], a
	ld a, $01
	ld [wDE55], a
	xor a
	ld [wDE68], a
	ld [wDE69], a

Call_1d_4dd0:
	xor a
	ld [wDE61], a
	ld [wDE71], a
	ld [wDE1F], a
	ld [wDE2F], a
	ld [wDE3F], a
	ld [wDE9E], a
	ld [wDE9F], a
	ld [wDED9], a
	ld [wDEDA], a
	ld [wDEB6], a
	ld [wDEB7], a
	ld [wDEB8], a
	ld [wDEB9], a
	ld [wDEBA], a
	ld [wDEBB], a
	ld [wDE94], a
	ld [wDE95], a
	ld [wDE96], a
	ld [wDE90], a
	ld [wDE91], a
	ld [wDE92], a
	ld [wDEC6], a
	ld [wDEC7], a
	ld [wDEC8], a
	ld [wDEA0], a
	ld [wDEA1], a
	ld [wDEA2], a
	ld [wDECD], a
	ld [wDED6], a
	ld [wDED7], a
	ld [wDED8], a
	ld [wDEDC], a
	ld [wDEE7], a
	ld [wDEE2], a
	ld [wDEE3], a
	ld [wDEE4], a
	xor a
	ld [wDED1], a
	ld [wDED3], a
	ld a, $11
	ld [wDE80], a
	ld [wDE81], a
	ld a, $77
	ldh [rNR50], a
	ld a, $08
	ldh [rNR12], a
	ldh [rNR22], a
	ld a, $80
	ldh [rNR14], a
	ldh [rNR24], a
	ld a, $08
	ldh [rNR10], a
	xor a
	ldh [rNR32], a
	ret
	ds 411, $00

Call_1d_4fff:
	ret
	db $a5, $01, $01, $01, $01, $01, $01, $01, $01, $00, $a5, $01, $01, $01, $01, $01
	db $01, $01, $01, $00, $00, $08, $4d, $25, $50, $1f, $50, $2b, $50, $00, $00, $31
	db $50, $40, $50, $00, $00, $36, $50, $5b, $50, $00, $00, $3b, $50, $79, $50, $00
	db $00, $9d, $67, $00, $80, $00, $9d, $67, $00, $80, $00, $9d, $7f, $55, $21, $00
	db $a2, $3a, $4e, $01, $4e, $4e, $01, $a2, $3c, $50, $01, $50, $50, $01, $a2, $3e
	db $52, $01, $52, $52, $01, $a2, $54, $01, $a5, $54, $00, $a2, $22, $a3, $42, $a2
	db $42, $a3, $42, $a2, $24, $a3, $44, $a2, $44, $a3, $44, $a2, $26, $a3, $46, $a2
	db $46, $a3, $46, $a2, $48, $01, $a5, $48, $00, $a2, $48, $60, $01, $60, $60, $01
	db $a2, $4a, $62, $01, $62, $62, $01, $a2, $4c, $64, $01, $64, $64, $01, $a2, $40
	db $01, $a5, $40, $00, $00, $62, $4d, $a9, $50, $9f, $50, $b3, $50, $bd, $50, $c5
	db $50, $da, $50, $00, $50, $ff, $ff, $a3, $50, $cc, $50, $eb, $50, $00, $50, $ff
	db $ff, $ad, $50, $d3, $50, $ff, $50, $00, $50, $ff, $ff, $b7, $50, $12, $51, $0a
	db $50, $ff, $ff, $bf, $50, $9d, $7e, $5c, $80, $ac, $01, $00, $9d, $7e, $5c, $80
	db $ac, $01, $00, $9d, $7f, $55, $21, $ac, $01, $00, $a2, $52, $52, $01, $52, $01
	db $4a, $52, $01, $a2, $58, $01, $a3, $01, $01, $01, $00, $a2, $3e, $3e, $01, $3e
	db $01, $3e, $3e, $01, $a2, $48, $01, $a3, $01, $a2, $40, $01, $01, $01, $00, $a2
	db $36, $36, $01, $36, $01, $36, $36, $01, $a2, $58, $01, $01, $01, $40, $01, $01
	db $01, $00, $a3, $1a, $a2, $29, $a3, $1a, $a2, $29, $a3, $1a, $a7, $1a, $a3, $1a
	db $a2, $29, $29, $29, $00, $00, $62, $4d, $52, $51, $30, $51, $74, $51, $96, $51
	db $b6, $51
Data_1d_5132:
	db $cf, $51, $e0, $51, $e0, $51, $13, $52, $13, $52, $5a, $52, $cf, $51, $e0, $51
	db $e0, $51, $8a, $52, $8a, $52, $5a, $52, $cf, $51, $8a, $52, $ff, $ff, $34, $51
	db $bf, $51, $fa, $52, $0e, $53, $0e, $53, $41, $53, $41, $53, $88, $53, $fa, $52
	db $0e, $53, $0e, $53, $b8, $53, $b8, $53, $88, $53, $fa, $52, $b8, $53, $ff, $ff
	db $56, $51, $c8, $51, $2a, $54, $3d, $54, $3d, $54, $62, $54, $62, $54, $ab, $54
	db $2a, $54, $3d, $54, $3d, $54, $e2, $54, $e2, $54, $ab, $54, $2a, $54, $e2, $54
	db $ff, $ff, $78, $51, $2b, $55, $3e, $55, $3e, $55, $4e, $55, $4e, $55, $5e, $55
	db $2b, $55, $3e, $55, $3e, $55, $74, $55, $74, $55, $5e, $55, $2b, $55, $74, $55
	db $ff, $ff, $98, $51, $9d, $7e, $5c, $80, $99, $00, $ac, $01, $00, $9d, $7e, $5c
	db $80, $99, $00, $ac, $01, $00, $9d, $7f, $55, $21, $ac, $01, $00, $a2, $52, $52
	db $01, $52, $01, $4a, $52, $01, $a2, $58, $01, $a3, $01, $01, $01, $00, $a2, $4a
	db $01, $01, $40, $01, $01, $3a, $01, $a2, $01, $44, $01, $48, $01, $46, $44, $01
	db $a2, $40, $a0, $01, $ad, $01, $a2, $52, $a0, $01, $ad, $01, $a2, $58, $a0, $01
	db $ad, $01, $a2, $5c, $01, $54, $58, $a2, $01, $52, $01, $4a, $4e, $48, $01, $01
	db $00, $a2, $01, $01, $58, $56, $54, $50, $01, $52, $a2, $01, $42, $44, $4a, $01
	db $44, $4a, $4e, $a2, $01, $01, $58, $56, $54, $50, $01, $52, $a2, $01, $62, $01
	db $62, $62, $01, $01, $01, $a2, $01, $01, $58, $56, $54, $50, $01, $52, $a2, $01
	db $42, $44, $4a, $01, $44, $4a, $4e, $a2, $01, $01, $50, $01, $01, $4e, $01, $01
	db $a2, $4a, $01, $a3, $01, $01, $01, $00, $a2, $4a, $4a, $01, $4a, $01, $4a, $4e
	db $01, $a2, $52, $4a, $01, $44, $40, $01, $01, $01, $a2, $4a, $4a, $01, $4a, $01
	db $4a, $4e, $52, $a5, $01, $a2, $4a, $4a, $01, $4a, $01, $4a, $4e, $01, $a2, $52
	db $4a, $01, $44, $40, $01, $01, $01, $00, $a2, $52, $4a, $01, $40, $01, $01, $42
	db $01, $a2, $44, $54, $01, $54, $44, $01, $01, $01, $a2, $48, $a0, $01, $ad, $01
	db $a2, $5c, $a0, $01, $ad, $01, $a2, $5c, $a0, $01, $ad, $01, $a2, $5c, $a0, $01
	db $ad, $01, $a2, $58, $a0, $01, $ad, $01, $a2, $54, $a0, $01, $ad, $01, $a2, $52
	db $4a, $01, $44, $40, $01, $01, $01, $a2, $52, $4a, $01, $40, $01, $01, $42, $01
	db $a2, $44, $54, $01, $54, $44, $01, $01, $01, $a2, $48, $54, $01, $54, $a2, $54
	db $a0, $01, $ad, $01, $a2, $52, $a0, $01, $ad, $01, $a2, $4e, $a0, $01, $ad, $01
	db $a2, $4a, $01, $a3, $01, $01, $01, $00, $a2, $3e, $3e, $01, $3e, $01, $3e, $3e
	db $01, $a2, $48, $01, $a3, $01, $a2, $40, $01, $01, $01, $00, $a2, $3a, $01, $01
	db $32, $01, $01, $28, $01, $a2, $01, $32, $01, $36, $01, $34, $32, $01, $a2, $32
	db $a0, $01, $ad, $01, $a2, $40, $a0, $01, $ad, $01, $a2, $48, $a0, $01, $ad, $01
	db $a2, $4a, $01, $44, $48, $a2, $01, $44, $01, $3a, $3c, $36, $01, $01, $00, $a2
	db $01, $01, $52, $50, $4e, $48, $01, $4a, $a2, $01, $3a, $3c, $40, $01, $32, $3a
	db $3c, $a2, $01, $01, $52, $50, $4e, $48, $01, $4a, $a2, $01, $54, $01, $54, $54
	db $01, $01, $01, $a2, $01, $01, $52, $50, $4e, $48, $01, $4a, $a2, $01, $3a, $3c
	db $40, $01, $32, $3a, $3c, $a2, $01, $01, $42, $01, $01, $3c, $01, $01, $a2, $3a
	db $01, $a3, $01, $01, $01, $00, $a2, $42, $42, $01, $42, $01, $42, $46, $01, $a2
	db $40, $3a, $01, $3a, $32, $01, $01, $01, $a2, $42, $42, $01, $42, $01, $42, $46
	db $40, $a5, $01, $a2, $42, $42, $01, $42, $01, $42, $46, $01, $a2, $4a, $40, $01
	db $3a, $32, $01, $01, $01, $00, $a2, $4a, $44, $01, $3a, $01, $01, $3a, $01, $a2
	db $3c, $4a, $01, $4a, $3c, $01, $01, $01, $a2, $40, $a0, $01, $ad, $01, $a2, $54
	db $a0, $01, $ad, $01, $a2, $54, $a0, $01, $ad, $01, $a2, $54, $a0, $01, $ad, $01
	db $a2, $52, $a0, $01, $ad, $01, $a2, $4e, $a0, $01, $ad, $01, $a2, $4a, $44, $01
	db $3c, $3a, $01, $01, $01, $a2, $4a, $44, $01, $3a, $01, $01, $3a, $01, $a2, $3c
	db $4a, $01, $4a, $3c, $01, $01, $01, $a2, $40, $4e, $01, $4e, $a2, $4e, $a0, $01
	db $ad, $01, $a2, $4a, $a0, $01, $ad, $01, $a2, $48, $a0, $01, $ad, $01, $a2, $40
	db $3a, $01, $3a, $32, $01, $01, $01, $00, $a2, $36, $36, $01, $36, $01, $36, $36
	db $01, $a2, $58, $01, $01, $01, $40, $01, $01, $01, $00, $a2, $40, $01, $01, $3a
	db $01, $01, $32, $01, $a2, $01, $3c, $01, $40, $01, $3e, $3c, $01, $ab, $3a, $4a
	db $52, $a2, $54, $01, $4e, $52, $a2, $01, $4a, $01, $44, $48, $40, $01, $01, $00
	db $a2, $32, $01, $01, $40, $01, $01, $4a, $01, $a2, $3c, $01, $01, $4a, $4a, $01
	db $3c, $01, $a2, $32, $01, $01, $3a, $01, $01, $40, $4a, $a2, $01, $70, $01, $70
	db $70, $01, $40, $01, $a2, $32, $01, $01, $40, $01, $01, $4a, $01, $a2, $3c, $01
	db $01, $4a, $4a, $01, $3c, $01, $a2, $32, $01, $42, $01, $01, $46, $01, $01, $a2
	db $4a, $01, $01, $40, $40, $01, $32, $01, $00, $a2, $2a, $01, $01, $38, $01, $01
	db $42, $01, $a2, $40, $01, $01, $32, $01, $01, $28, $01, $a2, $2a, $01, $01, $38
	db $01, $01, $42, $01, $a2, $40, $01, $01, $32, $01, $01, $28, $01, $a2, $2a, $01
	db $01, $38, $01, $01, $42, $01, $a2, $40, $01, $01, $32, $01, $01, $28, $01, $00
	db $a2, $32, $01, $01, $3e, $40, $01, $4a, $01, $a2, $3c, $01, $3c, $01, $4a, $4a
	db $3c, $01, $a2, $36, $01, $01, $3c, $40, $01, $48, $01, $a2, $40, $01, $40, $01
	db $4a, $4a, $40, $01, $a2, $32, $01, $01, $3e, $40, $01, $4a, $01, $a2, $3c, $01
	db $3c, $01, $4a, $4a, $3c, $01, $a2, $40, $01, $01, $40, $ab, $40, $44, $48, $a2
	db $4a, $01, $40, $01, $32, $01, $01, $01, $00, $a3, $1a, $a2, $29, $a3, $1a, $a2
	db $29, $a3, $1a, $a7, $1a, $a3, $1a, $a2, $29, $29, $29, $00, $9b, $04, $a3, $2e
	db $ab, $29, $aa, $29, $a3, $1a, $ab, $29, $aa, $29, $9c, $00, $9b, $08, $a3, $2e
	db $ab, $29, $aa, $29, $a3, $1a, $ab, $29, $aa, $29, $9c, $00, $9b, $03, $a3, $1a
	db $a2, $29, $a3, $1a, $a2, $29, $a3, $1a, $a7, $1a, $a3, $1a, $a2, $29, $29, $29
	db $9c, $00, $9b, $08, $a7, $29, $a2, $29, $a3, $1a, $29, $9c, $00
Data_1d_557f:
	db $48, $cc, $cc, $cc, $cc, $cc, $cc, $cc, $84, $00, $00, $00, $00, $00, $00, $00
	db $00, $62, $4d, $96, $4d, $a0, $55, $aa, $55, $00, $00, $b4, $55, $ff, $ff, $a2
	db $55, $b7, $55, $c3, $55, $fa, $55, $ff, $ff, $ac, $55, $be, $55, $c3, $55, $29
	db $56, $ff, $ff, $ac, $55, $9d, $83, $00, $9d, $ae, $5c, $80, $99, $00, $00, $9d
	db $7f, $55, $21, $00, $a2, $32, $4a, $2c, $44, $2e, $46, $a8, $01, $a2, $32, $4a
	db $2c, $44, $2e, $46, $a8, $01, $a2, $24, $3c, $1e, $36, $20, $38, $a8, $01, $a2
	db $24, $3c, $1e, $36, $20, $38, $a4, $01, $aa, $38, $36, $34, $a2, $32, $01, $38
	db $01, $36, $01, $2a, $01, $a2, $28, $01, $34, $01, $00, $aa, $32, $3e, $3c, $3a
	db $46, $44, $a2, $42, $a0, $01, $ad, $01, $a2, $38, $a0, $01, $ad, $01, $a2, $30
	db $a0, $01, $ad, $01, $a2, $2e, $a0, $01, $ad, $01, $a2, $2c, $a0, $01, $ad, $01
	db $a2, $2a, $a0, $01, $ad, $01, $a8, $01, $01, $00, $aa, $32, $3e, $3c, $3a, $46
	db $44, $ab, $42, $38, $30, $ab, $2e, $2c, $2a, $a8, $01, $01, $00, $00, $17, $4d
	db $47, $56, $51, $56, $5b, $56, $00, $00, $65, $56, $74, $56, $00, $50, $ff, $ff
	db $4b, $56, $6a, $56, $95, $56, $00, $50, $ff, $ff, $55, $56, $6f, $56, $b9, $56
	db $00, $50, $ff, $ff, $5f, $56, $9d, $77, $00, $80, $00, $9d, $77, $00, $80, $00
	db $9d, $7f, $55, $21, $00, $a2, $01, $22, $28, $32, $3a, $40, $a7, $4a, $40, $a2
	db $01, $20, $2a, $32, $38, $42, $a7, $4a, $42, $a2, $01, $24, $2e, $36, $3c, $46
	db $a7, $4e, $4e, $a4, $62, $00, $a2, $28, $32, $3a, $40, $4a, $52, $a7, $58, $52
	db $a2, $2a, $32, $38, $42, $4a, $50, $a7, $5a, $50, $a2, $2e, $36, $3c, $46, $4e
	db $54, $a7, $5e, $a2, $5e, $5e, $5e, $a4, $52, $00, $a2, $01, $01, $01, $32, $3a
	db $40, $a7, $52, $a6, $4a, $01, $a6, $01, $01, $a2, $32, $38, $42, $a7, $50, $a6
	db $4a, $01, $a2, $01, $01, $01, $36, $3c, $46, $a7, $54, $a2, $4e, $4e, $4e, $a4
	db $4a, $00, $00, $08, $4d, $f4, $56, $ec, $56, $fc, $56, $04, $57, $0a, $57, $19
	db $57, $ff, $ff, $ee, $56, $0f, $57, $34, $57, $ff, $ff, $f6, $56, $14, $57, $53
	db $57, $ff, $ff, $fe, $56, $80, $57, $ff, $ff, $04, $57, $9d, $72, $00, $80, $00
	db $9d, $72, $00, $80, $00, $9d, $7f, $55, $21, $00, $a3, $4a, $4a, $4a, $a2, $01
	db $4a, $01, $a7, $4a, $a3, $4a, $4a, $a3, $48, $48, $48, $a2, $01, $48, $01, $a7
	db $48, $a3, $48, $48, $00, $a3, $3c, $3c, $3c, $a2, $36, $a3, $3c, $3c, $a2, $36
	db $3c, $36, $a3, $3c, $a3, $3a, $3a, $3a, $a2, $32, $a3, $3a, $3a, $a2, $32, $3a
	db $32, $a3, $3a, $00, $a3, $36, $01, $a6, $44, $ae, $01, $ac, $01, $a6, $4e, $ae
	db $01, $ac, $01, $a2, $01, $01, $44, $01, $4e, $01, $a3, $32, $01, $a6, $40, $ae
	db $01, $ac, $01, $a6, $4a, $ae, $01, $ac, $01, $a2, $01, $01, $40, $01, $4a, $01
	db $00, $a3, $2e, $ab, $29, $aa, $29, $a3, $1a, $ab, $29, $aa, $29, $00, $18, $17
	db $4d, $a0, $57, $98, $57, $a8, $57, $b0, $57, $b6, $57, $01, $58, $ff, $ff, $9a
	db $57, $bd, $57, $70, $58, $ff, $ff, $a2, $57, $c4, $57, $c5, $58, $ff, $ff, $aa
	db $57, $3e, $59, $ff, $ff, $b0, $57, $9d, $c4, $5e, $80, $99, $27, $00, $9d, $c4
	db $5e, $80, $99, $27, $00, $9d, $7f, $55, $21, $00, $00, $17, $4d, $dc, $57, $d4
	db $57, $e4, $57, $ec, $57, $f2, $57, $01, $58, $ff, $ff, $d6, $57, $f7, $57, $70
	db $58, $ff, $ff, $de, $57, $fc, $57, $c5, $58, $ff, $ff, $e6, $57, $3e, $59, $ff
	db $ff, $ec, $57, $9d, $de, $5c, $80, $00, $9d, $de, $5c, $80, $00, $9d, $7f, $55
	db $21, $00, $a3, $36, $3a, $3e, $a3, $40, $44, $46, $a2, $48, $48, $48, $01, $48
	db $01, $a4, $48, $a3, $40, $a8, $52, $a8, $50, $a8, $52, $a2, $01, $40, $44, $48
	db $4a, $4e, $a8, $52, $a4, $50, $a3, $54, $a5, $52, $a7, $01, $a2, $40, $a8, $4e
	db $a8, $4c, $a8, $4e, $a2, $01, $40, $44, $48, $4a, $4c, $a8, $4e, $a4, $40, $a3
	db $54, $a5, $52, $a7, $01, $a2, $40, $a8, $58, $a8, $58, $a8, $58, $a3, $58, $a2
	db $5c, $01, $01, $58, $a8, $54, $a8, $54, $a8, $54, $a3, $54, $a2, $58, $01, $01
	db $54, $a8, $52, $a3, $44, $48, $54, $a2, $52, $52, $a7, $52, $a2, $48, $a8, $4a
	db $00, $a3, $01, $34, $32, $a3, $30, $32, $34, $a2, $36, $36, $36, $01, $3a, $01
	db $a8, $3c, $a8, $40, $a8, $3e, $a8, $40, $a8, $01, $a8, $40, $a4, $3e, $a3, $44
	db $a5, $40, $a4, $01, $a8, $3c, $a8, $3a, $a8, $3c, $a8, $01, $a8, $3c, $a4, $30
	db $a3, $44, $a5, $40, $a4, $01, $a8, $52, $a8, $4e, $a8, $4c, $a8, $01, $a8, $4e
	db $a8, $4c, $a8, $4a, $a8, $01, $a8, $4a, $a3, $3c, $40, $48, $a2, $48, $48, $a7
	db $48, $a2, $3c, $a8, $3a, $00, $a5, $01, $01, $a3, $40, $a8, $40, $a3, $32, $40
	db $4a, $a3, $30, $40, $48, $a3, $32, $40, $4a, $a3, $3a, $40, $4a, $a3, $32, $40
	db $4a, $a3, $30, $40, $48, $a3, $32, $40, $4a, $a3, $3a, $40, $4a, $a3, $36, $40
	db $48, $a3, $34, $3e, $46, $a3, $36, $40, $48, $a3, $30, $40, $48, $a3, $36, $40
	db $48, $a3, $30, $40, $48, $a3, $32, $40, $4a, $a3, $28, $40, $4a, $a3, $32, $40
	db $52, $a3, $30, $40, $4e, $a3, $2e, $40, $4c, $a3, $34, $40, $52, $a3, $36, $44
	db $54, $a3, $34, $44, $54, $a3, $32, $44, $54, $a3, $30, $40, $54, $a3, $32, $40
	db $52, $a3, $28, $40, $40, $a2, $3c, $3c, $a7, $3c, $a2, $30, $a8, $32, $00, $a3
	db $01, $29, $1a, $a3, $01, $a2, $29, $29, $a3, $1a, $00, $00, $17, $4d, $5f, $59
	db $55, $59, $69, $59, $00, $00, $7b, $59, $8a, $59, $00, $50, $ff, $ff, $59, $59
	db $80, $59, $a1, $59, $00, $50, $ff, $ff, $63, $59, $85, $59, $ba, $59, $00, $50
	db $ff, $ff, $6d, $59, $d5, $59, $00, $50, $ff, $ff, $75, $59, $9d, $92, $00, $80
	db $00, $9d, $a2, $00, $80, $00, $9d, $7f, $55, $21, $00, $a2, $48, $54, $01, $54
	db $a2, $54, $ab, $01, $a2, $52, $ab, $01, $a2, $4e, $a0, $01, $a2, $4a, $01, $a8
	db $01, $00, $97, $a2, $40, $4e, $01, $4e, $a2, $4e, $ab, $01, $a2, $4a, $ab, $01
	db $a2, $48, $a0, $01, $a2, $40, $3a, $01, $3a, $32, $00, $a2, $40, $01, $01, $40
	db $a2, $40, $ab, $01, $a2, $44, $ab, $01, $a2, $48, $a0, $01, $a2, $4a, $01, $40
	db $01, $32, $01, $01, $01, $00, $a7, $29, $a2, $29, $a3, $1a, $29, $00, $00, $26
	db $4d, $f0, $59, $e8, $59, $f8, $59, $00, $00, $00, $5a, $11, $5a, $ff, $ff, $ea
	db $59, $05, $5a, $7e, $5a, $ff, $ff, $f2, $59, $0c, $5a, $b5, $5a, $ff, $ff, $fa
	db $59, $9d, $71, $00, $80, $00, $9d, $71, $00, $80, $a1, $01, $00, $9d, $7f, $55
	db $21, $00, $a1, $40, $46, $40, $44, $40, $42, $40, $44, $a1, $40, $46, $40, $48
	db $40, $46, $40, $44, $a1, $40, $46, $40, $44, $40, $42, $40, $44, $a1, $40, $46
	db $40, $48, $40, $46, $40, $44, $a1, $3e, $44, $3e, $42, $3e, $44, $3e, $46, $a1
	db $3e, $44, $3e, $46, $3e, $44, $3e, $42, $a1, $3e, $44, $3e, $42, $3e, $44, $3e
	db $46, $a1, $3e, $44, $3e, $46, $3e, $44, $3e, $42, $a1, $46, $4e, $46, $50, $46
	db $4e, $46, $4c, $a1, $46, $4e, $46, $4c, $46, $4a, $46, $4c, $a1, $46, $4e, $46
	db $50, $46, $4e, $46, $4c, $a1, $46, $4e, $46, $4c, $46, $4a, $46, $4c, $00, $a2
	db $4e, $4c, $4a, $4c, $4e, $50, $4e, $4c, $a2, $4e, $4c, $4a, $4c, $4e, $50, $4e
	db $4c, $a2, $4c, $4a, $4c, $4e, $4c, $4e, $4c, $4a, $a2, $4c, $4a, $4c, $4e, $4c
	db $4e, $4c, $4a, $a2, $54, $56, $54, $52, $54, $52, $50, $52, $a2, $54, $56, $54
	db $52, $54, $52, $50, $52, $00, $a5, $38, $a4, $36, $3e, $a5, $3c, $a4, $3a, $46
	db $a4, $44, $3a, $a4, $38, $3a, $00, $00, $26, $4d, $db, $5a, $d1, $5a, $e5, $5a
	db $00, $00, $ef, $5a, $fe, $5a, $00, $50, $ff, $ff, $d5, $5a, $f4, $5a, $13, $5b
	db $00, $50, $ff, $ff, $df, $5a, $f9, $5a, $25, $5b, $00, $50, $ff, $ff, $e9, $5a
	db $9d, $de, $5c, $80, $00, $9d, $de, $5c, $80, $00, $9d, $7f, $55, $21, $00, $a2
	db $4a, $01, $01, $40, $01, $01, $a3, $3a, $ab, $44, $48, $ac, $44, $a3, $42, $46
	db $42, $a8, $40, $00, $a2, $3a, $01, $01, $32, $a3, $01, $28, $a4, $3c, $a8, $3c
	db $a2, $3a, $36, $a4, $3a, $00, $a2, $40, $01, $01, $3a, $01, $01, $a3, $32, $a4
	db $3c, $a8, $34, $a8, $32, $00, $00, $35, $4d, $4a, $5b, $40, $5b, $54, $5b, $00
	db $00, $5e, $5b, $6d, $5b, $72, $5b, $ff, $ff, $44, $5b, $63, $5b, $8d, $5b, $90
	db $5b, $ff, $ff, $4e, $5b, $68, $5b, $a8, $5b, $ab, $5b, $ff, $ff, $58, $5b, $9d
	db $77, $00, $80, $00, $9d, $77, $00, $80, $00, $9d, $7f, $55, $21, $00, $aa, $40
	db $3e, $40, $00, $a4, $3a, $a3, $3c, $3e, $a4, $40, $a3, $4a, $ab, $52, $aa, $52
	db $a3, $4e, $52, $54, $48, $a4, $4e, $a3, $4a, $aa, $40, $3e, $40, $00, $a3, $01
	db $00, $a4, $28, $a3, $2c, $2e, $a4, $30, $a3, $3a, $ab, $40, $aa, $40, $a3, $3c
	db $40, $44, $36, $a4, $3c, $a3, $3a, $01, $00, $a3, $30, $00, $a4, $32, $a3, $36
	db $38, $a3, $3a, $32, $44, $40, $a3, $3c, $3a, $36, $3c, $a3, $40, $28, $32, $30
	db $00, $00, $17, $4d, $d5, $5b, $cb, $5b, $df, $5b, $00, $00, $e9, $5b, $f8, $5b
	db $00, $50, $ff, $ff, $cf, $5b, $ee, $5b, $1a, $5c, $00, $50, $ff, $ff, $d9, $5b
	db $f3, $5b, $51, $5c, $00, $50, $ff, $ff, $e3, $5b, $9d, $0e, $5d, $80, $00, $9d
	db $0e, $5d, $80, $00, $9d, $7f, $55, $21, $00, $a2, $4a, $40, $3a, $4a, $40, $3a
	db $a8, $4a, $a2, $4c, $42, $3c, $4c, $42, $3c, $a8, $4c, $a2, $50, $46, $40, $50
	db $46, $40, $a7, $50, $a6, $54, $54, $54, $a5, $58, $00, $a2, $3a, $32, $28, $3a
	db $32, $28, $a2, $3a, $a1, $3a, $3a, $a2, $3a, $3a, $3a, $3a, $a2, $3c, $34, $2a
	db $3c, $34, $2a, $a2, $3c, $a1, $3c, $3c, $a2, $3c, $3c, $3c, $3c, $a2, $40, $38
	db $2e, $40, $38, $2e, $a2, $40, $a1, $40, $40, $a2, $40, $a6, $44, $44, $44, $a5
	db $48, $00, $a8, $32, $a2, $32, $a1, $32, $32, $a2, $32, $32, $32, $32, $a8, $34
	db $a2, $34, $a1, $34, $34, $a2, $34, $34, $34, $34, $a2, $46, $40, $38, $46, $40
	db $38, $a2, $46, $a1, $46, $46, $a2, $46, $a6, $4a, $4a, $4a, $a5, $4e, $00, $72
	db $00, $00, $00, $00, $00, $00, $22
	ds 40, $00
	db $72, $00, $00, $00, $00, $00, $00, $25
	ds 40, $00
	db $5f, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00
	db $66
	ds 30, $00
	db $18, $c1, $00, $88
	ds 48, $00
	db $96, $4d, $96, $4d, $96, $4d, $00, $00, $00, $90, $66, $54, $5d, $66, $5d, $78
	db $5d, $8a, $5d, $90, $5d, $97, $5d, $97, $5d, $a8, $5d, $97, $5d, $b9, $5d, $c5
	db $5d, $ff, $ff, $54, $5d, $cd, $5d, $d4, $5d, $d4, $5d, $e9, $5d, $d4, $5d, $fe
	db $5d, $20, $5e, $ff, $ff, $66, $5d, $3a, $5e, $3f, $5e, $3f, $5e, $59, $5e, $3f
	db $5e, $73, $5e, $90, $5e, $ff, $ff, $7a, $5d, $aa, $5e, $ff, $ff, $8a, $5d, $9d
	db $74, $00, $00, $99, $17, $00, $9b, $03, $ab, $01, $01, $01, $3a, $01, $01, $9c
	db $01, $01, $3a, $01, $01, $01, $00, $9b, $03, $ab, $01, $01, $01, $38, $01, $01
	db $9c, $01, $01, $38, $01, $01, $01, $00, $9d, $a1, $00, $00, $a3, $01, $3c, $a4
	db $3c, $a5, $01, $00, $9b, $08, $ab, $28, $28, $28, $9c, $00, $9d, $74, $00, $00
	db $99, $17, $00, $9b, $03, $ab, $01, $01, $01, $46, $01, $01, $9c, $01, $01, $46
	db $aa, $44, $01, $46, $01, $40, $01, $00, $9b, $03, $ab, $01, $01, $01, $44, $01
	db $01, $9c, $01, $01, $44, $aa, $40, $01, $44, $01, $3c, $01, $00, $9d, $83, $00
	db $00, $ad, $01, $ab, $40, $ad, $48, $ab, $40, $ad, $48, $a2, $40, $01, $ab, $40
	db $46, $44, $40, $3c, $3a, $a3, $3c, $aa, $40, $3c, $ab, $3a, $ad, $01, $00, $ab
	db $01, $01, $32, $3a, $01, $32, $3c, $01, $32, $3e, $01, $32, $40, $46, $40, $46
	db $40, $46, $40, $3c, $3e, $40, $38, $3a, $00, $9d, $ad, $7a, $21, $00, $ab, $32
	db $01, $01, $01, $01, $32, $3a, $01, $01, $01, $01, $3a, $3c, $01, $01, $01, $01
	db $3e, $01, $01, $3e, $40, $01, $01, $00, $ab, $3c, $01, $01, $01, $01, $3c, $44
	db $01, $01, $01, $01, $44, $46, $01, $01, $01, $01, $48, $01, $01, $48, $4a, $01
	db $01, $00, $ab, $40, $01, $01, $4e, $01, $01, $40, $01, $3e, $01, $01, $3c, $01
	db $01, $3c, $01, $01, $4a, $ad, $3c, $aa, $40, $3c, $ab, $3a, $01, $01, $00, $ab
	db $01, $01, $32, $3a, $01, $32, $3c, $01, $32, $3e, $01, $32, $40, $46, $40, $46
	db $40, $46, $40, $3c, $3e, $40, $38, $3a, $00, $9b, $0b, $a3, $2e, $ad, $29, $ab
	db $29, $a3, $1a, $ad, $29, $ab, $29, $9c, $9b, $02, $ab, $2e, $1a, $2e, $1a, $2e
	db $1a, $9c, $00, $81, $00, $00, $00, $00, $00, $00, $00, $61, $00, $00, $00, $00
	db $00, $00, $00, $51, $00, $00, $00, $00, $00, $00, $00, $41, $00, $00, $00, $00
	db $00, $00, $00, $31, $00, $00, $00, $00, $00, $00, $00, $31, $00, $00, $00, $00
	db $00, $00, $28, $00, $ff, $5e, $0e, $5f, $16, $5f, $1e, $5f, $26, $5f, $03, $06
	db $0c, $18, $30, $60, $12, $24, $48, $6f, $04, $08, $08, $10, $6f, $2e, $5f, $00
	db $50, $ff, $ff, $10, $5f, $64, $61, $00, $50, $ff, $ff, $18, $5f, $2b, $64, $00
	db $50, $ff, $ff, $20, $5f, $44, $66, $0a, $50, $ff, $ff, $28, $5f, $9d, $72, $00
	db $83, $9b, $04, $a2, $4a, $4a, $4a, $a1, $36, $a2, $4a, $4a, $a1, $36, $4a, $36
	db $a2, $4a, $a2, $48, $48, $48, $a1, $32, $a2, $48, $48, $a1, $32, $48, $32, $a2
	db $48, $9c, $a2, $4a, $4a, $4a, $a1, $36, $a2, $48, $48, $a1, $36, $48, $36, $a2
	db $48, $a2, $4e, $4e, $4e, $a1, $3a, $a2, $4a, $4a, $a1, $3a, $4a, $3a, $a2, $4a
	db $a2, $4a, $4a, $4a, $a1, $36, $a2, $48, $48, $a1, $36, $48, $36, $a2, $48, $a2
	db $48, $48, $48, $a1, $32, $a2, $46, $46, $a1, $34, $46, $34, $a2, $46, $a2, $4a
	db $4a, $4a, $a1, $36, $a2, $48, $48, $a1, $36, $48, $36, $a2, $48, $a2, $4e, $4e
	db $4e, $a1, $3a, $a2, $4a, $4a, $a1, $3a, $4a, $3a, $a2, $4a, $a2, $4a, $4a, $4a
	db $a1, $36, $a2, $48, $48, $a1, $36, $48, $36, $a2, $48, $a2, $48, $48, $48, $a1
	db $36, $a2, $46, $46, $a1, $32, $46, $32, $a2, $46, $a2, $4a, $4a, $4a, $a1, $36
	db $a2, $48, $48, $a1, $36, $48, $36, $a2, $48, $a2, $48, $48, $48, $a1, $32, $a2
	db $44, $44, $a1, $32, $44, $32, $a2, $44, $a2, $44, $44, $44, $a1, $30, $a2, $42
	db $42, $a1, $30, $42, $30, $a2, $42, $a2, $40, $40, $40, $a1, $2c, $a2, $40, $40
	db $a1, $34, $40, $34, $a2, $40, $a2, $4a, $4a, $4a, $a1, $36, $a2, $48, $48, $a1
	db $36, $48, $36, $a2, $48, $a2, $4e, $4e, $4e, $a1, $3a, $a2, $4c, $4c, $a1, $3a
	db $4c, $3a, $a2, $4c, $a2, $4a, $4a, $4a, $a1, $36, $a2, $48, $48, $a1, $36, $48
	db $36, $a2, $48, $9b, $02, $a2, $48, $48, $48, $a1, $32, $a2, $48, $48, $a1, $32
	db $48, $32, $a2, $48, $a2, $46, $46, $46, $a1, $32, $a2, $46, $46, $a1, $32, $46
	db $34, $a2, $46, $9c, $a2, $52, $52, $52, $a1, $3c, $a2, $52, $52, $a1, $3c, $52
	db $3c, $a2, $52, $a2, $4e, $4e, $4e, $a1, $3c, $a2, $4e, $4e, $a1, $3c, $4e, $3c
	db $a2, $4e, $a2, $4e, $4e, $4e, $a1, $3a, $a2, $4e, $4e, $a1, $3a, $4e, $3a, $a2
	db $4e, $a2, $4c, $4c, $4c, $a1, $3a, $a2, $4c, $4c, $a1, $3a, $4c, $3a, $a2, $4c
	db $9b, $02, $a2, $4a, $4a, $4a, $a1, $36, $a2, $4a, $4a, $a1, $36, $4a, $36, $a2
	db $4a, $a2, $48, $48, $48, $a1, $36, $a2, $48, $48, $a1, $36, $48, $36, $a2, $48
	db $9c, $9b, $0c, $a2, $4a, $4a, $4a, $a1, $36, $a2, $4a, $4a, $a1, $36, $4a, $36
	db $a2, $4a, $a2, $48, $48, $48, $a1, $32, $a2, $48, $48, $a1, $32, $48, $32, $a2
	db $48, $9c, $00, $81, $00, $00, $00, $38, $00, $00, $00, $00, $00, $00, $00, $00
	db $00, $00, $00, $00, $00, $00, $00, $28
	ds 27, $00
	db $c1, $00, $00, $00, $00, $00, $38
	ds 40, $00
	db $28, $49, $00, $00, $00, $00, $38
	ds 21, $00
	db $38
	ds 19, $00
	db $28, $9d, $72, $00, $80, $a2, $3c, $3c, $a6, $3c, $a2, $3c, $a6, $3c, $a2, $3c
	db $3c, $a2, $3a, $3a, $a6, $3a, $a2, $3a, $a6, $3a, $a2, $3a, $3a, $a2, $3c, $3c
	db $a6, $3c, $a2, $3c, $a6, $3c, $a2, $3c, $3c, $a2, $3a, $3a, $a6, $3a, $a2, $3a
	db $a6, $3a, $9d, $d4, $60, $40, $99, $27, $aa, $52, $54, $58, $a0, $5c, $60, $62
	db $66, $ad, $01, $aa, $6a, $6a, $6a, $6a, $ab, $6a, $6a, $ad, $6a, $66, $62, $a1
	db $60, $01, $62, $60, $01, $58, $01, $a4, $52, $a1, $01, $a1, $01, $60, $5c, $01
	db $a0, $60, $60, $a1, $5c, $01, $60, $5c, $01, $a0, $60, $60, $a1, $5c, $01, $60
	db $5c, $01, $66, $01, $5c, $aa, $60, $60, $60, $a3, $60, $a1, $5c, $60, $5c, $aa
	db $60, $5c, $58, $54, $52, $4e, $9d, $04, $61, $00, $a6, $44, $48, $a2, $4a, $a6
	db $4e, $52, $a2, $54, $a6, $58, $52, $a2, $4e, $a3, $4a, $ab, $01, $4e, $52, $a6
	db $54, $4e, $a2, $4a, $a6, $48, $44, $a2, $48, $a8, $40, $a3, $01, $a6, $44, $48
	db $a2, $4a, $a6, $4e, $52, $a2, $54, $a3, $58, $a1, $52, $01, $a6, $5e, $a1, $01
	db $5c, $01, $58, $a6, $54, $a6, $52, $4e, $a2, $4a, $a6, $48, $44, $a2, $48, $a4
	db $4a, $a3, $01, $9d, $34, $61, $80, $aa, $48, $4a, $4e, $52, $54, $58, $ad, $5c
	db $58, $ab, $54, $52, $a3, $4e, $a2, $52, $54, $ad, $58, $54, $ab, $52, $4e, $a3
	db $4a, $a2, $4e, $52, $ad, $54, $52, $ab, $4e, $4a, $a2, $48, $42, $44, $48, $a6
	db $4a, $4e, $a3, $52, $a2, $01, $54, $58, $ad, $5c, $58, $ab, $54, $52, $a3, $4e
	db $a2, $52, $54, $a2, $01, $58, $a1, $01, $52, $01, $a2, $5e, $a1, $01, $5c, $01
	db $58, $a1, $54, $01, $a0, $54, $58, $a6, $5a, $58, $a2, $54, $a6, $52, $42, $a2
	db $44, $a5, $4e, $a7, $01, $a3, $01, $a6, $40, $44, $a5, $4e, $a7, $01, $a3, $01
	db $a6, $40, $44, $9d, $c4, $5e, $80, $ad, $01, $54, $5c, $6a, $66, $62, $a7, $5e
	db $62, $a3, $66, $a4, $58, $ad, $01, $5c, $5e, $a2, $01, $a1, $64, $a2, $01, $a6
	db $5e, $5c, $58, $a2, $54, $a2, $01, $52, $a1, $01, $52, $a2, $01, $a6, $52, $4e
	db $a2, $4a, $a2, $01, $52, $a1, $01, $52, $a2, $01, $a6, $52, $a1, $52, $a3, $01
	db $a2, $01, $52, $a1, $01, $52, $a2, $01, $a6, $52, $54, $a2, $58, $a2, $01, $52
	db $a1, $01, $52, $a2, $01, $a3, $52, $9d, $d4, $60, $40, $aa, $52, $54, $58, $a0
	db $5c, $60, $62, $66, $ad, $01, $aa, $6a, $6a, $6a, $6a, $ab, $6a, $6a, $ad, $6a
	db $66, $62, $a1, $60, $01, $62, $60, $01, $58, $01, $a4, $52, $a1, $01, $a1, $01
	db $60, $5c, $01, $a0, $60, $60, $a1, $5c, $01, $60, $5c, $01, $a0, $60, $60, $a1
	db $5c, $01, $60, $5c, $01, $66, $01, $5c, $aa, $60, $60, $60, $a3, $60, $a1, $5c
	db $60, $5c, $aa, $60, $5c, $58, $54, $52, $4e, $9d, $d4, $60, $40, $a1, $01, $01
	db $4e, $52, $01, $58, $01, $4e, $52, $01, $5c, $01, $4e, $52, $01, $60, $01, $4e
	db $52, $01, $62, $01, $4e, $52, $01, $66, $01, $4e, $52, $01, $6a, $01, $ad, $52
	db $6a, $6a, $a1, $52, $6a, $6a, $52, $6a, $6a, $52, $6a, $a2, $6a, $a1, $6c, $a4
	db $70, $a1, $01, $a3, $01, $a0, $01, $aa, $01, $a0, $6a, $70, $78, $ad, $7e, $7e
	db $a6, $7e, $7a, $78, $a1, $01, $7a, $01, $78, $70, $01, $a4, $6a, $a1, $01, $a0
	db $01, $01, $6a, $70, $a1, $78, $a2, $74, $a1, $78, $a2, $74, $a1, $78, $a2, $74
	db $a1, $78, $a2, $74, $a1, $78, $a2, $74, $a1, $66, $a4, $6a, $a7, $01, $9a, $66
	db $a1, $01, $01, $66, $6a, $01, $78, $74, $01, $66, $6a, $01, $78, $74, $01, $66
	db $6a, $9a, $55, $01, $78, $74, $01, $66, $6a, $01, $78, $74, $01, $66, $6a, $01
	db $78, $74, $01, $9a, $44, $66, $6a, $01, $78, $74, $01, $66, $6a, $01, $78, $74
	db $01, $66, $6a, $01, $78, $9a, $33, $a1, $74, $01, $a2, $78, $a1, $01, $a2, $7a
	db $a1, $01, $a2, $7e, $a1, $01, $a2, $82, $a1, $01, $a2, $84, $a1, $01, $a2, $88
	db $a1, $01, $a2, $8c, $a1, $01, $a4, $90, $a1, $01, $9a, $22, $a5, $01, $01, $9a
	db $11, $01, $01, $9a, $00, $01, $01, $00, $9d, $7f, $55, $21, $9b, $04, $a2, $36
	db $01, $ac, $44, $aa, $01, $a1, $01, $ac, $4e, $aa, $01, $a6, $01, $a1, $44, $01
	db $4e, $01, $a2, $32, $01, $ac, $40, $aa, $01, $a1, $01, $ac, $4a, $aa, $01, $a6
	db $01, $a1, $40, $01, $4a, $01, $9c, $a2, $36, $01, $ac, $44, $aa, $01, $a1, $01
	db $ac, $40, $aa, $01, $a6, $01, $a1, $48, $01, $40, $01, $a2, $3a, $01, $ac, $48
	db $aa, $01, $a1, $01, $ac, $44, $aa, $01, $a6, $01, $a1, $4a, $01, $44, $01, $a2
	db $36, $01, $ac, $44, $aa, $01, $a1, $01, $ac, $40, $aa, $01, $a6, $01, $a1, $48
	db $01, $40, $01, $a2, $32, $01, $ac, $40, $aa, $01, $a1, $01, $ac, $34, $aa, $01
	db $a6, $01, $a1, $46, $01, $34, $01, $a2, $36, $01, $ac, $44, $aa, $01, $a1, $01
	db $ac, $40, $aa, $01, $a6, $01, $a1, $48, $01, $40, $01, $a2, $3a, $01, $ac, $48
	db $aa, $01, $a1, $01, $ac, $44, $aa, $01, $a6, $01, $a1, $4a, $01, $44, $01, $a2
	db $36, $01, $ac, $44, $aa, $01, $a1, $01, $ac, $40, $aa, $01, $a6, $01, $a1, $48
	db $01, $40, $01, $a2, $32, $01, $ac, $4a, $aa, $01, $a1, $01, $ac, $40, $aa, $01
	db $a6, $01, $a1, $46, $01, $32, $01, $a2, $36, $01, $ac, $44, $aa, $01, $a1, $01
	db $ac, $40, $aa, $01, $a6, $01, $a1, $48, $01, $40, $01, $a2, $32, $01, $ac, $40
	db $aa, $01, $a1, $01, $ac, $3c, $aa, $01, $a6, $01, $a1, $44, $01, $3c, $01, $a2
	db $30, $01, $ac, $3c, $aa, $01, $a1, $01, $ac, $3a, $aa, $01, $a6, $01, $a1, $42
	db $01, $3a, $01, $a2, $2c, $01, $ac, $3a, $aa, $01, $a1, $01, $ac, $34, $aa, $01
	db $a6, $01, $a1, $44, $01, $34, $01, $a2, $36, $01, $ac, $44, $aa, $01, $a1, $01
	db $ac, $40, $aa, $01, $a6, $01, $a1, $48, $01, $40, $01, $a2, $3a, $01, $ac, $48
	db $aa, $01, $a1, $01, $ac, $44, $aa, $01, $a6, $01, $a1, $4c, $01, $44, $01, $a2
	db $36, $01, $ac, $44, $aa, $01, $a1, $01, $ac, $40, $aa, $01, $a6, $01, $a1, $48
	db $01, $40, $01, $9b, $04, $a2, $32, $01, $ac, $40, $aa, $01, $a1, $01, $ac, $4a
	db $aa, $01, $a6, $01, $a1, $40, $01, $4a, $01, $9c, $a2, $3c, $01, $ac, $4a, $aa
	db $01, $a1, $01, $ac, $54, $aa, $01, $a6, $01, $a1, $4a, $01, $54, $01, $a2, $46
	db $01, $ac, $54, $aa, $01, $a1, $01, $ac, $46, $aa, $01, $a6, $01, $a1, $3c, $01
	db $46, $01, $a2, $3a, $01, $ac, $48, $aa, $01, $a1, $01, $ac, $3a, $aa, $01, $a6
	db $01, $a1, $48, $01, $52, $01, $a2, $44, $01, $ac, $52, $aa, $01, $a1, $01, $ac
	db $44, $aa, $01, $a6, $01, $a1, $3a, $01, $44, $01, $9b, $02, $a2, $36, $01, $ac
	db $44, $aa, $01, $a1, $01, $ac, $4e, $aa, $01, $a6, $01, $a1, $44, $01, $4e, $01
	db $a2, $40, $01, $ac, $4e, $aa, $01, $a1, $01, $ac, $40, $aa, $01, $a6, $01, $a1
	db $36, $01, $40, $01, $9c, $9b, $0c, $a2, $36, $01, $ac, $44, $aa, $01, $a1, $01
	db $ac, $4e, $aa, $01, $a6, $01, $a1, $44, $01, $4e, $01, $a2, $32, $01, $ac, $40
	db $aa, $01, $a1, $01, $ac, $4a, $aa, $01, $a6, $01, $a1, $40, $01, $4a, $01, $9c
	db $00, $9b, $10, $a2, $2e, $ac, $29, $aa, $29, $a2, $1a, $ac, $29, $aa, $29, $9c
	db $9b, $10, $a2, $2e, $ac, $29, $aa, $29, $a2, $1a, $ac, $29, $aa, $29, $9c, $9b
	db $16, $a2, $2e, $ac, $29, $aa, $29, $a2, $1a, $ac, $29, $aa, $29, $9c, $9b, $10
	db $a2, $2e, $ac, $29, $aa, $29, $a2, $1a, $ac, $29, $aa, $29, $9c, $9b, $2c, $a2
	db $2e, $ac, $29, $aa, $29, $a2, $1a, $ac, $29, $aa, $29, $9c, $00, $03, $6f, $0f
	db $1e, $3c, $78, $6f, $6f, $5a, $6f, $05, $0a, $0a, $14, $f0, $00, $90, $66, $aa
	db $66, $b2, $66, $ba, $66, $c2, $66, $61, $67, $00, $50, $ff, $ff, $ac, $66, $fa
	db $66, $00, $50, $ff, $ff, $b4, $66, $dd, $67, $00, $50, $ff, $ff, $bc, $66, $02
	db $68, $0a, $50, $ff, $ff, $c4, $66, $c1, $00, $00, $00, $58
	ds 43, $00
	db $9d, $ca, $66, $80, $ad, $4a, $aa, $4a, $4a, $ab, $4a, $4a, $4a, $4a, $40, $4a
	db $52, $4a, $40, $ad, $52, $aa, $52, $52, $ab, $52, $52, $52, $52, $4a, $52, $58
	db $52, $4a, $ad, $54, $aa, $54, $54, $ab, $54, $54, $54, $ad, $58, $aa, $58, $58
	db $ab, $58, $58, $58, $ad, $5c, $aa, $5c, $5c, $ab, $5c, $5c, $5c, $ad, $60, $62
	db $66, $a4, $01, $a5, $6a, $9d, $78, $00, $80, $9b, $04, $a0, $6e, $6a, $6e, $6a
	db $6e, $6a, $6e, $6a, $6e, $6a, $9c, $9d, $a3, $00, $80, $ab, $6a, $ad, $01, $ad
	db $44, $ab, $44, $44, $ad, $44, $00, $9d, $ca, $66, $80, $a4, $3a, $ad, $01, $aa
	db $3a, $3a, $ab, $40, $3a, $32, $a4, $40, $ad, $01, $aa, $40, $40, $ab, $4a, $40
	db $3a, $ab, $3c, $3c, $3c, $ad, $3c, $aa, $3c, $3c, $ab, $3a, $3a, $3a, $ad, $3a
	db $aa, $3a, $3a, $ab, $3c, $3c, $3c, $ad, $3c, $aa, $3c, $3c, $ad, $40, $44, $48
	db $a4, $01, $9d, $b2, $00, $80, $ab, $44, $52, $4e, $4c, $44, $3a, $44, $3a, $36
	db $34, $2c, $22, $a3, $2c, $9d, $c8, $00, $80, $9b, $03, $aa, $22, $2c, $22, $2c
	db $22, $2c, $9c, $9d, $c3, $00, $80, $ab, $2c, $ad, $01, $ad, $2c, $ab, $2c, $2c
	db $ad, $2c, $00, $88, $88, $88, $88, $88, $88, $88, $88, $00, $00, $00, $00, $00
	db $00, $00, $00, $9d, $cd, $67, $21, $a4, $58, $ab, $01, $52, $58, $62, $58, $52
	db $a4, $62, $ab, $01, $58, $62, $6a, $62, $58, $a4, $66, $6a, $6c, $ad, $70, $74
	db $78, $a4, $01, $ae, $7c, $ab, $7c, $00, $9b, $02, $a3, $1a, $ab, $29, $29, $29
	db $ad, $2e, $aa, $29, $29, $ab, $29, $29, $29, $9c, $9b, $03, $ad, $1a, $aa, $29
	db $29, $ab, $2e, $29, $29, $9c, $9b, $03, $ab, $1a, $aa, $29, $29, $9c, $9b, $0a
	db $a0, $29, $29, $29, $29, $29, $29, $29, $29, $29, $29, $9c, $a3, $1a, $ad, $29
	db $ab, $29, $29, $ad, $29, $00, $0e, $4b, $68, $5a, $68, $62, $68, $6a, $68, $00
	db $00, $04, $07, $0e, $18, $50, $5c, $6f, $6f, $6f, $03, $6f, $6f, $6f, $6f, $6f
	db $72, $68, $00, $50, $ff, $ff, $5c, $68, $7f, $68, $00, $50, $ff, $ff, $64, $68
	db $b5, $68, $00, $50, $ff, $ff, $6c, $68, $9d, $58, $00, $80, $a5, $32, $9d, $47
	db $00, $80, $a3, $32, $00, $9d, $83, $00, $80, $a1, $32, $3a, $40, $44, $9d, $68
	db $00, $80, $a0, $4e, $44, $4e, $44, $4e, $44, $4e, $9d, $58, $00, $80, $44, $4e
	db $44, $4e, $9d, $48, $00, $80, $44, $4e, $44, $4e, $9d, $38, $00, $80, $44, $4e
	db $44, $4e, $9d, $28, $00, $80, $44, $4e, $44, $4e, $00, $9d, $be, $68, $20, $a1
	db $01, $a5, $52, $00, $55, $55, $55, $55, $55, $55, $55, $55, $00, $00, $00, $00
	db $00, $00, $00, $00, $00, $d9, $68, $e8, $68, $f0, $68, $f8, $68, $00, $69, $6f
	db $08, $0d, $1a, $6f, $6f, $05, $12, $6f, $6f, $6f, $6f, $6f, $6f, $6f, $08, $69
	db $00, $50, $ff, $ff, $ea, $68, $4a, $69, $00, $50, $ff, $ff, $f2, $68, $6c, $69
	db $00, $50, $ff, $ff, $fa, $68, $85, $69, $0a, $50, $ff, $ff, $02, $69, $9d, $1a
	db $69, $40, $99, $00, $a3, $40, $42, $a2, $44, $46, $a1, $48, $4a, $a3, $4c, $00
	db $b7, $00, $00, $27
	ds 44, $00
	db $9d, $1a, $69, $40, $99, $00, $a3, $4a, $4c, $a2, $4e, $50, $a1, $52, $54, $a3
	db $56, $00, $ee, $ee, $ee, $ee, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00
	db $00, $00, $9d, $5c, $69, $20, $a1, $1a, $a7, $01, $a1, $1c, $a7, $01, $a1, $1e
	db $a6, $01, $a1, $20, $a6, $01, $a1, $22, $24, $26, $00, $a3, $29, $29, $a2, $29
	db $29, $a1, $29, $29, $29, $00, $00, $9b, $69, $aa, $69, $b2, $69, $ba, $69, $c2
	db $69, $6f, $6f, $6f, $15, $2a, $6f, $6f, $6f, $6f, $6f, $6f, $07, $6f, $0e, $6f
	db $ca, $69, $00, $50, $ff, $ff, $ac, $69, $15, $6a, $00, $50, $ff, $ff, $b4, $69
	db $4e, $6a, $00, $50, $ff, $ff, $bc, $69, $6a, $6a, $0a, $50, $ff, $ff, $c4, $69
	db $9d, $b1, $00, $40, $ab, $3e, $01, $01, $3e, $01, $01, $40, $01, $01, $3c, $ab
	db $3a, $ad, $01, $a4, $01, $ad, $32, $01, $ab, $01, $00, $b1, $00, $00, $00, $38
	ds 43, $00
	db $9d, $e5, $69, $40, $ab, $5c, $ad, $5a, $ab, $5c, $ad, $60, $ab, $5c, $ad, $60
	db $ab, $58, $ab, $62, $01, $9d, $d1, $00, $80, $22, $24, $26, $28, $1a, $01, $01
	db $9d, $e5, $69, $40, $ad, $62, $ab, $01, $00, $7e, $ee, $ee, $ee, $ee, $ee, $ee
	db $ee, $70, $00, $00, $00, $00, $00, $00, $00, $9d, $3e, $6a, $20, $ab, $32, $1e
	db $01, $32, $28, $01, $3c, $28, $01, $36, $32, $01, $01, $01, $01, $01, $01, $01
	db $01, $1a, $01, $01, $00, $ab, $1a, $2e, $01, $1a, $2e, $01, $1a, $2e, $01, $1a
	db $a3, $1a, $ab, $29, $29, $29, $a3, $2e, $1a, $00, $e8, $8a, $6a, $99, $6a, $a1
	db $6a, $a9, $6a, $b1, $6a, $01, $6f, $6f, $15, $2a, $6f, $6f, $6f, $6f, $6f, $6f
	db $07, $6f, $0e, $6f, $2f, $6b, $34, $6b, $ff, $ff, $9b, $6a, $b7, $6a, $be, $6a
	db $ff, $ff, $a3, $6a, $85, $6b, $9a, $6b, $ff, $ff, $ab, $6a, $a2, $6b, $ff, $ff
	db $b1, $6a, $9d, $71, $00, $80, $a0, $01, $00, $ad, $4a, $ab, $52, $ad, $70, $ab
	db $4a, $ad, $52, $ab, $70, $ad, $4a, $ab, $52, $ad, $6e, $ab, $4a, $ad, $50, $a4
	db $6e, $ab, $01, $ad, $4a, $ab, $4e, $ad, $6c, $ab, $4a, $ad, $4e, $ab, $6c, $ad
	db $4a, $ab, $4e, $ad, $6a, $ab, $40, $ad, $4a, $a3, $6a, $ab, $58, $ad, $01, $ab
	db $58, $ad, $4a, $ab, $52, $ad, $70, $ab, $4a, $ad, $52, $ab, $70, $ad, $4a, $ab
	db $52, $ad, $6e, $ab, $4a, $ad, $50, $a4, $6e, $ab, $01, $ad, $4a, $ab, $4e, $ad
	db $6c, $ab, $4a, $ad, $4e, $ab, $6c, $ad, $4a, $ab, $4e, $ad, $6a, $ab, $4a, $ad
	db $4e, $a3, $4a, $ab, $62, $ad, $01, $ab, $62, $00, $9d, $71, $00, $80, $00, $a3
	db $01, $ad, $6a, $a3, $01, $ab, $6a, $a3, $01, $ad, $68, $a3, $01, $a4, $68, $ab
	db $01, $a3, $01, $ad, $66, $a3, $01, $ab, $66, $a3, $01, $ad, $62, $a3, $01, $a3
	db $62, $ab, $52, $ad, $01, $ab, $52, $a3, $01, $ad, $6a, $a3, $01, $ab, $6a, $a3
	db $01, $ad, $68, $a3, $01, $a4, $68, $ab, $01, $a3, $01, $ad, $66, $a3, $01, $ab
	db $66, $a3, $01, $ad, $62, $a3, $01, $a3, $40, $ab, $58, $ad, $01, $ab, $58, $00
	db $9d, $8a, $6b, $21, $00, $38, $bb, $bb, $bb, $bb, $bb, $bb, $bb, $83, $00, $00
	db $00, $00, $00, $00, $00, $9b, $20, $ad, $4a, $ab, $01, $9c, $00, $9b, $07, $a3
	db $2e, $ad, $29, $ab, $29, $9c, $ad, $2e, $ab, $29, $ad, $29, $ab, $29, $00, $00
	db $bf, $6b, $ce, $6b, $d6, $6b, $de, $6b, $e6, $6b, $6f, $05, $0a, $12, $24, $48
	db $4d, $18, $22, $17, $03, $06, $06, $0c, $90, $c3, $6c, $00, $50, $ff, $ff, $d0
	db $6b, $7e, $6c, $00, $50, $ff, $ff, $d8, $6b, $3d, $6d, $00, $50, $ff, $ff, $e0
	db $6b, $7b, $6d, $0a, $50, $ff, $ff, $e8, $6b, $d1, $00, $00, $00, $00, $00, $00
	db $00, $48
	ds 39, $00
	db $91, $00, $00, $00, $00, $00, $00, $00, $38
	ds 39, $00
	db $29, $00, $00, $00, $00, $38
	ds 41, $00
	db $28, $9d, $91, $00, $80, $a1, $58, $5c, $60, $66, $6c, $70, $78, $7e, $9d, $ee
	db $6b, $40, $ab, $62, $ad, $01, $01, $a7, $58, $ab, $52, $ad, $01, $01, $ab, $5c
	db $01, $01, $a3, $60, $ab, $5e, $ab, $5c, $01, $01, $ae, $58, $ab, $01, $ad, $01
	db $a3, $01, $ad, $5e, $ab, $60, $ad, $01, $ab, $62, $a4, $01, $9d, $4e, $6c, $80
	db $a2, $01, $58, $a5, $66, $00, $9d, $44, $00, $80, $ad, $01, $a1, $58, $5c, $60
	db $66, $54, $70, $78, $a9, $01, $9d, $1e, $6c, $40, $a7, $4a, $ab, $40, $ad, $01
	db $01, $ab, $4a, $01, $01, $a3, $4e, $ab, $4c, $ab, $4a, $01, $01, $a3, $01, $ab
	db $52, $54, $56, $ad, $58, $ab, $52, $ad, $4a, $ab, $40, $ab, $46, $44, $46, $44
	db $46, $44, $46, $44, $46, $44, $46, $44, $46, $ad, $01, $a3, $01, $a3, $54, $ad
	db $01, $ab, $52, $a4, $01, $9d, $4e, $6c, $80, $a1, $01, $a2, $52, $a6, $5c, $00
	db $6c, $cc, $cc, $cc, $cc, $cc, $cc, $cc, $60, $00, $00, $00, $00, $00, $00, $00
	db $24, $66, $66, $66, $66, $66, $66, $66, $42, $00, $00, $00, $00, $00, $00, $00
	db $9d, $2d, $6d, $21, $a8, $70, $ab, $01, $9d, $1d, $6d, $21, $ab, $40, $ad, $01
	db $01, $a7, $3a, $ab, $32, $ad, $01, $ad, $3c, $ab, $01, $28, $01, $a3, $40, $ab
	db $3e, $ab, $3c, $01, $01, $ae, $3a, $ab, $3a, $ad, $01, $a3, $01, $ad, $36, $ab
	db $34, $ad, $01, $ab, $32, $a4, $01, $9d, $2d, $6d, $21, $a6, $4a, $00, $a8, $01
	db $aa, $29, $29, $9b, $08, $a3, $2e, $ad, $29, $ab, $29, $9c, $a3, $1a, $ab, $29
	db $29, $29, $ad, $2e, $ab, $29, $ad, $29, $ab, $1a, $a4, $01, $a6, $01, $a1, $29
	db $29, $a3, $2e, $00, $f6, $ac, $6d, $bb, $6d, $c3, $6d, $cb, $6d, $d3, $6d, $6f
	db $6f, $6f, $1e, $3c, $78, $6f, $6f, $5a, $6f, $05, $0a, $0a, $14, $6f, $d9, $6d
	db $de, $6d, $ff, $ff, $bd, $6d, $9c, $6e, $a1, $6e, $ff, $ff, $c5, $6d, $5a, $6f
	db $6f, $6f, $ff, $ff, $cd, $6d, $32, $70, $ff, $ff, $d3, $6d, $9d, $74, $00, $80
	db $00, $a3, $01, $01, $01, $ab, $4a, $01, $01, $40, $01, $01, $4a, $01, $01, $40
	db $01, $01, $48, $01, $01, $40, $01, $01, $48, $01, $01, $3c, $01, $01, $44, $01
	db $01, $3a, $01, $01, $44, $01, $01, $3a, $01, $40, $ad, $01, $a3, $3c, $ab, $3c
	db $a3, $3a, $36, $ab, $3c, $01, $01, $32, $01, $01, $44, $01, $01, $32, $01, $01
	db $3a, $01, $01, $3a, $01, $01, $44, $01, $01, $3a, $01, $01, $4a, $01, $01, $3e
	db $01, $01, $44, $01, $01, $ad, $3e, $ab, $3c, $ad, $01, $ab, $28, $ad, $01, $ab
	db $28, $a3, $2c, $30, $ab, $4a, $01, $01, $40, $01, $01, $4a, $01, $01, $40, $01
	db $01, $48, $01, $01, $40, $01, $01, $48, $01, $ab, $52, $ad, $54, $ab, $5a, $ab
	db $44, $01, $5c, $3a, $01, $a3, $5c, $ab, $52, $ad, $5c, $a3, $58, $a3, $3c, $ab
	db $3c, $a3, $3a, $36, $ab, $54, $01, $01, $32, $01, $01, $5c, $01, $01, $32, $01
	db $01, $4a, $01, $01, $3a, $01, $01, $44, $01, $ab, $40, $ad, $44, $ab, $46, $a3
	db $3e, $01, $ad, $01, $ab, $36, $ad, $3c, $ab, $3a, $a5, $01, $a3, $01, $00, $9d
	db $94, $00, $80, $00, $a3, $48, $4a, $4e, $ad, $52, $ab, $50, $ad, $52, $ab, $50
	db $ad, $52, $ab, $58, $01, $01, $a3, $4e, $ab, $4c, $ad, $4e, $ab, $4c, $ad, $4e
	db $ab, $58, $a3, $01, $ad, $01, $ab, $4a, $ad, $01, $ab, $4a, $a3, $52, $ad, $4a
	db $a5, $46, $ab, $01, $a3, $44, $48, $4a, $44, $40, $ad, $52, $4a, $01, $a3, $01
	db $ad, $4e, $ab, $4c, $ad, $4e, $ab, $4c, $a3, $4e, $ad, $44, $a3, $48, $ab, $30
	db $01, $01, $30, $a3, $32, $36, $ad, $52, $ab, $50, $ad, $52, $ab, $50, $ad, $52
	db $ab, $58, $01, $01, $a3, $4e, $ab, $4c, $ad, $4e, $ab, $4c, $ad, $4e, $ab, $5a
	db $ad, $5c, $ab, $60, $ad, $01, $ab, $62, $ad, $01, $ab, $62, $ad, $62, $ab, $58
	db $ad, $62, $a5, $5e, $ab, $01, $a3, $5c, $60, $62, $5c, $ad, $58, $ab, $50, $ad
	db $4e, $a3, $4a, $ab, $30, $ad, $32, $ab, $34, $ad, $4e, $ab, $4c, $ad, $4e, $ab
	db $4c, $ad, $4e, $ab, $44, $ad, $48, $ad, $4a, $ab, $01, $32, $ad, $2c, $ab, $01
	db $ad, $28, $ab, $20, $ad, $1e, $ab, $01, $ab, $1a, $ad, $01, $00, $9d, $5f, $6f
	db $21, $00, $37, $aa, $aa, $aa, $aa, $aa, $aa, $aa, $73, $00, $00, $00, $00, $00
	db $00, $00, $ad, $40, $ab, $01, $ad, $44, $ab, $01, $ad, $48, $ab, $01, $ad, $4a
	db $ab, $01, $52, $ad, $01, $40, $ab, $01, $52, $ad, $01, $4e, $ab, $01, $54, $ad
	db $01, $40, $ab, $01, $a3, $42, $ab, $44, $01, $01, $4a, $ad, $01, $3a, $ab, $01
	db $4a, $01, $4a, $40, $01, $4e, $01, $01, $4e, $4a, $01, $46, $44, $01, $40, $ad
	db $3c, $ab, $01, $44, $ad, $01, $32, $ab, $01, $44, $ad, $01, $3a, $ab, $01, $4a
	db $ad, $01, $a3, $32, $ab, $36, $01, $3a, $ad, $36, $ab, $01, $4e, $ad, $01, $44
	db $ab, $01, $4e, $01, $40, $a5, $01, $ad, $4a, $ab, $01, $52, $ad, $01, $40, $ab
	db $01, $52, $ad, $01, $4e, $ab, $01, $54, $ad, $01, $40, $ab, $4e, $ab, $4a, $01
	db $48, $ad, $44, $ab, $01, $4a, $ad, $01, $3a, $ab, $01, $4a, $ad, $01, $ab, $40
	db $01, $4e, $01, $01, $4e, $4a, $01, $46, $44, $01, $40, $ad, $3c, $ab, $01, $44
	db $ad, $01, $32, $ab, $01, $44, $ad, $01, $3a, $ab, $01, $4a, $ad, $01, $32, $ab
	db $01, $a3, $50, $ab, $4e, $ad, $01, $01, $a3, $01, $ab, $3e, $ad, $40, $ab, $4a
	db $a5, $01, $a3, $01, $00, $a3, $01, $ad, $01, $ab, $29, $a3, $29, $9b, $03, $a3
	db $2e, $29, $2e, $29, $9c, $ad, $2e, $a3, $29, $ab, $2e, $ad, $29, $ab, $2e, $a3
	db $29, $9b, $03, $a3, $2e, $29, $2e, $29, $9c, $ad, $2e, $a3, $29, $ab, $2e, $a3
	db $29, $ab, $29, $29, $29, $a3, $2e, $29, $2e, $29, $a3, $2e, $29, $ad, $2e, $ab
	db $29, $29, $01, $29, $a3, $2e, $29, $2e, $29, $ad, $2e, $a3, $29, $ab, $2e, $ad
	db $29, $ab, $2e, $a3, $29, $a3, $2e, $29, $2e, $29, $2e, $ad, $29, $a3, $2e, $ab
	db $29, $29, $29, $29, $a3, $1a, $01, $ad, $01, $ab, $29, $ab, $29, $01, $29, $a3
	db $2e, $29, $2e, $29, $a3, $29, $00, $00, $af, $70, $be, $70, $c6, $70, $ce, $70
	db $d6, $70, $6f, $6f, $6f, $15, $2a, $6f, $6f, $6f, $6f, $6f, $6f, $07, $6f, $0e
	db $6f, $dc, $70, $e1, $70, $ff, $ff, $c0, $70, $03, $71, $38, $71, $ff, $ff, $c8
	db $70, $a3, $71, $b8, $71, $ff, $ff, $d0, $70, $fc, $71, $ff, $ff, $d6, $70, $9d
	db $91, $00, $40, $00, $9b, $10, $ab, $01, $01, $40, $9c, $9b, $04, $01, $01, $44
	db $9c, $9b, $04, $01, $01, $40, $9c, $9b, $04, $01, $01, $44, $9c, $ab, $48, $01
	db $01, $a3, $40, $a4, $3c, $00, $9d, $08, $71, $40, $00, $91, $00, $00, $00, $28
	ds 43, $00
	db $ad, $01, $ab, $52, $ad, $50, $ab, $52, $ad, $58, $ab, $52, $ad, $4a, $ab, $40
	db $ad, $01, $ab, $40, $ad, $44, $a3, $40, $01, $ab, $01, $ad, $01, $ab, $52, $ad
	db $50, $ab, $52, $ad, $58, $ab, $52, $ad, $4a, $ad, $58, $ab, $01, $ab, $58, $ad
	db $5c, $a3, $58, $01, $ab, $01, $ad, $01, $ab, $5c, $ad, $5a, $ab, $5c, $ad, $62
	db $a3, $5c, $ab, $01, $ad, $01, $ab, $58, $ad, $56, $ab, $58, $ad, $62, $a3, $58
	db $ab, $01, $ad, $01, $ab, $5c, $ad, $5a, $ab, $5c, $ad, $60, $ab, $5c, $ad, $60
	db $ab, $62, $ab, $66, $ad, $01, $a3, $60, $5c, $58, $00, $9d, $a8, $71, $20, $00
	db $4a, $ee, $ee, $ee, $ee, $ee, $ee, $ee, $a4, $00, $00, $00, $00, $00, $00, $00
	db $9b, $06, $ab, $32, $01, $3a, $28, $01, $3a, $9c, $32, $01, $3a, $32, $01, $3a
	db $2e, $01, $3a, $28, $01, $3a, $9b, $02, $24, $01, $3c, $32, $01, $3c, $9c, $9b
	db $02, $28, $01, $3a, $1a, $01, $22, $9c, $1e, $01, $3e, $1e, $01, $3e, $26, $01
	db $3e, $26, $01, $3e, $28, $01, $01, $ad, $28, $ab, $01, $ad, $2c, $ab, $01, $ad
	db $30, $ab, $01, $00, $9b, $02, $ab, $2e, $01, $1a, $2e, $01, $1a, $2e, $01, $1a
	db $2e, $01, $1a, $2e, $01, $1a, $2e, $01, $1a, $2e, $01, $1a, $ad, $1a, $ab, $2e
	db $9c, $9b, $02, $2e, $01, $1a, $2e, $01, $1a, $2e, $01, $1a, $ad, $1a, $ab, $2e
	db $9c, $ab, $2e, $01, $1a, $2e, $01, $1a, $2e, $01, $1a, $2e, $01, $1a, $a3, $1a
	db $2e, $01, $01, $00, $00, $47, $72, $56, $72, $5e, $72, $66, $72, $00, $00, $05
	db $6f, $6f, $18, $6f, $6c, $6f, $2e, $6f, $6f, $07, $08, $0e, $10, $6f, $6e, $72
	db $00, $50, $ff, $ff, $58, $72, $9f, $72, $00, $50, $ff, $ff, $60, $72, $f3, $72
	db $00, $50, $ff, $ff, $68, $72, $9d, $c3, $72, $80, $aa, $36, $38, $3a, $3c, $3e
	db $40, $ac, $42, $aa, $01, $ac, $40, $aa, $01, $ac, $3e, $aa, $01, $ac, $3c, $aa
	db $01, $ab, $3a, $01, $01, $ad, $30, $ab, $01, $ab, $01, $ad, $28, $a0, $2e, $28
	db $2e, $28, $2e, $28, $a7, $2e, $00, $9d, $c3, $72, $80, $aa, $3c, $3e, $40, $42
	db $44, $46, $aa, $48, $ac, $01, $aa, $46, $ac, $01, $aa, $44, $ac, $01, $aa, $42
	db $ac, $01, $ab, $40, $01, $01, $ad, $3c, $a5, $3a, $00, $69, $00, $00, $87
	ds 34, $00
	db $27, $00, $00, $00, $00, $00, $00, $00, $00, $00, $9d, $18, $73, $21, $aa, $36
	db $34, $32, $30, $2e, $2c, $aa, $2a, $01, $aa, $40, $ac, $01, $aa, $3e, $ac, $01
	db $aa, $3c, $ac, $01, $aa, $3a, $ab, $38, $01, $01, $ad, $34, $a5, $32, $00, $48
	db $cc, $cc, $cc, $cc, $cc, $cc, $cc, $84, $00, $00, $00, $00, $00, $00, $00, $00
	db $33, $73, $42, $73, $4a, $73, $52, $73, $00, $00, $00, $00, $0f, $1e, $3c, $1e
	db $00, $00, $32, $00, $05, $0a, $0a, $14, $1e, $b0, $73, $00, $50, $ff, $ff, $44
	db $73, $62, $73, $00, $50, $ff, $ff, $4c, $73, $ce, $73, $00, $50, $ff, $ff, $54
	db $73, $fe, $73, $00, $50, $ff, $ff, $5c, $73, $9d, $61, $00, $80, $a3, $01, $58
	db $ad, $01, $ab, $56, $a3, $58, $ad, $01, $ab, $58, $ad, $01, $ab, $58, $ad, $01
	db $9d, $80, $73, $80, $ae, $58, $00, $81, $00, $00, $00, $47
	ds 43, $00
	db $9d, $61, $00, $80, $a3, $01, $52, $ad, $01, $ab, $50, $a3, $52, $ad, $01, $ab
	db $54, $ad, $01, $ab, $54, $a3, $01, $9d, $80, $73, $80, $a5, $52, $00, $9d, $ee
	db $73, $20, $ab, $4a, $01, $ad, $40, $ab, $01, $48, $40, $01, $01, $01, $01, $01
	db $3c, $01, $3c, $ab, $40, $01, $40, $4a, $01, $01, $01, $01, $01, $00, $8f, $ff
	db $ff, $ff, $ff, $ff, $ff, $ff, $70, $00, $00, $00, $00, $00, $00, $00, $a3, $2e
	db $ad, $29, $ab, $2e, $a4, $2e, $ad, $2e, $ab, $29, $ad, $2e, $ab, $29, $a4, $2e
	db $00, $00, $1c, $74, $2b, $74, $33, $74, $3b, $74, $43, $74, $03, $06, $0c, $18
	db $30, $60, $12, $24, $48, $01, $04, $08, $08, $10, $90, $c9, $74, $00, $50, $ff
	db $ff, $2d, $74, $4b, $74, $00, $50, $ff, $ff, $35, $74, $09, $75, $00, $50, $ff
	db $ff, $3d, $74, $59, $75, $0a, $50, $ff, $ff, $45, $74, $9d, $68, $00, $80, $a1
	db $01, $40, $44, $48, $4a, $4e, $52, $54, $9d, $48, $00, $80, $a9, $7e, $7a, $7e
	db $7a, $7e, $7a, $a1, $01, $a9, $7e, $7a, $7e, $7a, $7e, $7a, $a9, $7e, $7a, $7e
	db $7a, $7e, $7a, $a9, $74, $70, $74, $70, $74, $70, $a9, $74, $70, $74, $70, $74
	db $70, $a1, $01, $a9, $7e, $7a, $7e, $7a, $7e, $7a, $a1, $01, $a9, $7e, $7a, $7e
	db $7a, $7e, $7a, $a1, $01, $a9, $7e, $7a, $7e, $7a, $7e, $7a, $a9, $74, $70, $74
	db $70, $74, $70, $a1, $01, $a9, $74, $70, $74, $70, $74, $70, $a1, $01, $9d, $72
	db $00, $40, $a1, $58, $5a, $01, $5c, $01, $5e, $01, $60, $ab, $62, $aa, $01, $a9
	db $01, $a0, $4a, $01, $4a, $01, $ab, $4a, $00, $9d, $68, $00, $80, $a1, $01, $3a
	db $3c, $40, $44, $48, $4a, $4e, $9d, $81, $00, $40, $a1, $74, $32, $3a, $28, $a1
	db $74, $3a, $28, $32, $a1, $74, $28, $32, $74, $a1, $74, $3a, $74, $74, $9d, $72
	db $00, $40, $a1, $52, $54, $01, $56, $01, $58, $01, $54, $ab, $52, $aa, $01, $a9
	db $01, $a0, $32, $01, $32, $01, $ab, $32, $00, $9d, $49, $75, $20, $a1, $28, $40
	db $3c, $36, $32, $30, $2c, $28, $a2, $1a, $a1, $01, $a0, $28, $01, $a2, $28, $a1
	db $01, $a0, $1a, $01, $a2, $1a, $a1, $01, $a0, $28, $01, $a1, $28, $01, $1a, $01
	db $a0, $28, $01, $a1, $28, $01, $24, $01, $22, $01, $1e, $ab, $1a, $aa, $01, $a9
	db $01, $a0, $32, $01, $32, $01, $ab, $32, $00, $4a, $ee, $ee, $ee, $ee, $ee, $ee
	db $ee, $a4, $00, $00, $00, $00, $00, $00, $00, $a1, $2e, $01, $01, $01, $2e, $01
	db $29, $29, $29, $29, $1a, $29, $29, $1a, $29, $29, $29, $29, $1a, $29, $29, $1a
	db $1a, $29, $a1, $2e, $1a, $01, $1a, $01, $1a, $01, $1a, $ab, $1a, $aa, $01, $a9
	db $01, $a1, $29, $29, $ab, $2e, $00, $00, $92, $75, $a1, $75, $a9, $75, $b1, $75
	db $b9, $75, $03, $06, $0c, $18, $30, $60, $12, $24, $40, $05, $04, $08, $08, $10
	db $90, $2f, $76, $45, $76, $ff, $ff, $a3, $75, $c1, $75, $e4, $75, $ff, $ff, $ab
	db $75, $98, $76, $be, $76, $ff, $ff, $b3, $75, $5f, $77, $72, $77, $ff, $ff, $bb
	db $75, $9d, $72, $00, $40, $a1, $54, $58, $62, $5e, $01, $58, $01, $54, $01, $52
	db $54, $52, $46, $4a, $01, $9d, $ff, $75, $80, $a0, $52, $54, $a5, $58, $01, $a4
	db $62, $a5, $58, $00, $a6, $58, $5a, $a5, $5c, $a2, $01, $a4, $01, $01, $66, $a5
	db $5c, $a6, $5c, $5a, $a5, $58, $a2, $01, $a4, $01, $01, $62, $a5, $58, $00, $34
	db $00, $00, $00, $3c, $00, $00, $00, $00, $00, $00, $00, $44, $00, $00, $00, $00
	db $00, $00, $00, $2c, $00, $00, $00, $00, $00, $00, $00, $34, $00, $00, $00, $00
	db $00, $00, $00, $1c, $00, $00, $00, $00, $00, $00, $00, $24, $00, $00, $17, $9d
	db $92, $00, $40, $a1, $3c, $40, $4a, $46, $01, $40, $01, $3c, $01, $3a, $3c, $3a
	db $2e, $32, $01, $01, $00, $9d, $81, $00, $40, $9b, $03, $a1, $3c, $32, $3c, $32
	db $3a, $28, $32, $3c, $32, $3c, $32, $3a, $28, $32, $3a, $32, $9c, $3c, $32, $3c
	db $32, $3a, $28, $32, $3c, $9d, $92, $00, $40, $a6, $3c, $3e, $a2, $40, $9d, $81
	db $00, $40, $9b, $03, $a1, $40, $36, $40, $36, $3e, $2c, $36, $40, $36, $40, $36
	db $3e, $2c, $36, $3e, $36, $9c, $40, $36, $40, $36, $3e, $2c, $36, $40, $9d, $92
	db $00, $40, $a6, $40, $3e, $a2, $3c, $00, $9d, $ae, $76, $20, $a1, $32, $2e, $28
	db $24, $01, $22, $01, $32, $01, $2e, $32, $2e, $3c, $3a, $01, $01, $00, $fe, $dc
	db $ba, $98, $76, $54, $32, $10, $00, $00, $00, $00, $00, $00, $00, $00, $a2, $1a
	db $a1, $32, $01, $a2, $1a, $a1, $32, $01, $a2, $1a, $a1, $32, $01, $a2, $1a, $a1
	db $32, $01, $a2, $1a, $a1, $32, $01, $a2, $1a, $a1, $32, $01, $a2, $1a, $a1, $32
	db $01, $a1, $1a, $32, $1a, $01, $a2, $1a, $a1, $32, $01, $a2, $1a, $a1, $32, $01
	db $a2, $1a, $a1, $32, $01, $a2, $1a, $a1, $32, $01, $a2, $1a, $a1, $32, $01, $a2
	db $1a, $a1, $32, $01, $a2, $1a, $a1, $32, $a2, $1c, $a1, $34, $a2, $1e, $a2, $1e
	db $a1, $36, $01, $a2, $1e, $a1, $36, $01, $a2, $1e, $a1, $36, $01, $a2, $1e, $a1
	db $36, $01, $a2, $1e, $a1, $36, $01, $a2, $1e, $a1, $36, $01, $a2, $1e, $a1, $36
	db $01, $a1, $1e, $36, $1e, $01, $a2, $1e, $a1, $36, $01, $a2, $1e, $a1, $36, $01
	db $a2, $1e, $a1, $36, $01, $a2, $1e, $a1, $36, $01, $a2, $1e, $a1, $36, $01, $a2
	db $1e, $a1, $36, $01, $a2, $1e, $a1, $36, $a2, $1c, $a1, $34, $a2, $1a, $00, $a2
	db $1a, $a1, $2e, $29, $01, $29, $01, $29, $01, $29, $01, $a6, $1a, $a1, $01, $a0
	db $2e, $2e, $a2, $29, $29, $a1, $1a, $a2, $01, $2e, $2e, $a1, $01, $a1, $1a, $a6
	db $01, $a2, $29, $29, $a1, $1a, $a2, $01, $2e, $2e, $a1, $29, $a6, $1a, $a0, $2e
	db $2e, $a2, $29, $29, $a1, $1a, $a2, $01, $2e, $2e, $a1, $01, $a1, $1a, $a6, $01
	db $a2, $29, $29, $a1, $1a, $a6, $01, $a1, $1a, $1a, $01, $1a, $1a, $01, $a2, $1a
	db $a2, $29, $29, $a1, $1a, $a2, $01, $2e, $2e, $a1, $01, $a1, $1a, $a6, $01, $a2
	db $29, $29, $a1, $1a, $a2, $01, $2e, $2e, $a1, $29, $a6, $1a, $a0, $2e, $2e, $a2
	db $29, $29, $a1, $1a, $a2, $01, $2e, $2e, $a1, $01, $a1, $1a, $a6, $01, $a2, $29
	db $29, $a1, $1a, $a6, $01, $a1, $1a, $1a, $01, $1a, $1a, $01, $a2, $1a, $00, $00
	db $fa, $77, $09, $78, $11, $78, $19, $78, $21, $78, $03, $09, $12, $24, $48, $90
	db $1b, $36, $6c, $05, $06, $0c, $0c, $18, $90, $29, $78, $38, $78, $ff, $ff, $0b
	db $78, $b1, $78, $c0, $78, $ff, $ff, $13, $78, $39, $79, $69, $79, $ff, $ff, $1b
	db $78, $35, $7a, $4b, $7a, $ff, $ff, $23, $78, $9d, $91, $00, $40, $a3, $40, $40
	db $44, $44, $40, $40, $40, $a2, $40, $00, $9b, $02, $a2, $01, $40, $ac, $01, $a0
	db $32, $3a, $ac, $40, $aa, $3a, $a2, $01, $44, $01, $44, $a2, $01, $40, $ac, $01
	db $a0, $30, $36, $ac, $40, $aa, $36, $a2, $01, $40, $01, $40, $9c, $a2, $01, $40
	db $ac, $01, $a0, $32, $3a, $ac, $40, $aa, $3a, $a2, $01, $44, $01, $44, $a2, $01
	db $40, $ac, $01, $a0, $30, $36, $ac, $40, $aa, $36, $a2, $40, $40, $48, $48, $9b
	db $03, $ab, $44, $44, $44, $44, $48, $01, $9c, $a2, $40, $3a, $01, $3a, $a2, $01
	db $40, $ac, $01, $a0, $32, $3a, $ac, $40, $aa, $3a, $a2, $01, $44, $01, $44, $a2
	db $01, $40, $ac, $01, $a0, $30, $36, $ac, $40, $aa, $36, $a2, $01, $40, $01, $40
	db $00, $9d, $91, $00, $40, $a3, $4a, $4a, $4a, $4a, $48, $48, $4a, $a2, $4a, $00
	db $9b, $02, $a2, $01, $4a, $ac, $01, $a0, $3a, $40, $ac, $4a, $aa, $40, $a2, $01
	db $4a, $01, $4a, $a2, $01, $48, $ac, $01, $a0, $36, $40, $ac, $48, $aa, $40, $a2
	db $01, $4a, $01, $4a, $9c, $a2, $01, $4a, $ac, $01, $a0, $3a, $40, $ac, $4a, $aa
	db $40, $a2, $01, $4a, $01, $4a, $a2, $01, $48, $ac, $01, $a0, $36, $40, $ac, $48
	db $aa, $40, $a2, $48, $48, $4e, $4e, $9b, $03, $ab, $4a, $4a, $4a, $4a, $36, $01
	db $9c, $a2, $4a, $40, $01, $40, $a2, $01, $4a, $ac, $01, $a0, $3a, $40, $ac, $4a
	db $aa, $40, $a2, $01, $4a, $01, $4a, $a2, $01, $48, $ac, $01, $a0, $36, $40, $ac
	db $48, $aa, $40, $a2, $01, $4a, $01, $4a, $00, $9d, $ad, $7a, $20, $aa, $32, $01
	db $32, $01, $01, $28, $2c, $01, $01, $a1, $3c, $01, $3a, $01, $3c, $a6, $01, $a2
	db $01, $aa, $40, $01, $40, $01, $01, $40, $3c, $01, $01, $a1, $3a, $01, $32, $01
	db $aa, $28, $01, $28, $ac, $2c, $aa, $28, $00, $a2, $01, $aa, $32, $01, $32, $01
	db $01, $28, $2c, $01, $01, $a1, $3c, $01, $3a, $01, $3c, $a6, $01, $a2, $01, $aa
	db $40, $01, $40, $01, $01, $40, $3c, $01, $01, $a1, $3a, $01, $32, $01, $aa, $32
	db $01, $40, $ac, $44, $aa, $48, $a2, $01, $aa, $4a, $ac, $01, $01, $a2, $40, $aa
	db $3a, $a1, $3c, $01, $3a, $01, $3c, $a6, $01, $a2, $01, $aa, $40, $01, $40, $01
	db $01, $40, $3c, $01, $01, $a1, $3a, $01, $aa, $32, $01, $28, $ac, $01, $aa, $28
	db $ac, $2c, $aa, $28, $a2, $01, $aa, $32, $01, $32, $01, $01, $28, $2c, $01, $01
	db $a1, $3c, $01, $3a, $01, $3c, $a6, $01, $a2, $01, $aa, $40, $01, $40, $01, $01
	db $40, $44, $01, $01, $a1, $40, $01, $40, $01, $3c, $01, $36, $01, $9b, $03, $aa
	db $24, $01, $3c, $01, $3c, $01, $3c, $01, $40, $01, $01, $01, $9c, $a1, $32, $01
	db $01, $28, $a2, $2c, $a1, $28, $01, $a2, $01, $aa, $32, $01, $32, $01, $01, $28
	db $2c, $01, $01, $a1, $3c, $01, $3a, $01, $3c, $a6, $01, $a2, $01, $aa, $40, $01
	db $40, $01, $01, $40, $3c, $01, $01, $a1, $3a, $01, $32, $01, $aa, $28, $01, $28
	db $ac, $2c, $aa, $28, $00, $a2, $01, $a3, $01, $01, $01, $a4, $01, $a2, $01, $ac
	db $01, $a0, $29, $29, $ac, $1a, $a2, $1a, $aa, $1a, $00, $a2, $29, $2e, $29, $2e
	db $29, $ac, $2e, $aa, $2e, $a2, $29, $2e, $a2, $29, $2e, $29, $2e, $29, $ac, $2e
	db $aa, $1a, $a2, $1a, $1a, $9b, $03, $a2, $29, $2e, $29, $1a, $29, $ac, $2e, $aa
	db $2e, $a2, $29, $1a, $9c, $a2, $29, $2e, $29, $1a, $a2, $29, $29, $29, $29, $9b
	db $02, $ab, $2e, $1a, $1a, $2e, $1a, $2e, $9c, $2e, $1a, $1a, $2e, $1a, $2e, $a2
	db $2e, $ac, $01, $a0, $29, $29, $ac, $1a, $a2, $1a, $aa, $1a, $9b, $02, $a2, $29
	db $2e, $29, $2e, $29, $ac, $2e, $aa, $2e, $a2, $29, $2e, $9c, $00, $8f, $ff, $ff
	db $ff, $ff, $ff, $ff, $ff, $70, $00, $00, $00, $00, $00, $00, $00, $00, $c8, $7a
	db $d8, $7a, $e0, $7a, $e8, $7a, $f0, $7a, $03, $06, $0c, $18, $30, $60, $12, $24
	db $48, $03, $04, $08, $0c, $18, $90, $10, $f8, $7a, $20, $7b, $ff, $ff, $da, $7a
	db $55, $7b, $81, $7b, $ff, $ff, $e2, $7a, $4e, $7c, $84, $7c, $ff, $ff, $ea, $7a
	db $0b, $7d, $23, $7d, $ff, $ff, $f2, $7a, $9d, $b2, $00, $80, $a1, $3a, $01, $01
	db $01, $01, $01, $38, $01, $36, $01, $01, $01, $01, $01, $34, $01, $32, $01, $01
	db $01, $a2, $32, $a1, $30, $01, $9d, $82, $00, $80, $a3, $01, $a2, $32, $30, $00
	db $9b, $08, $01, $32, $01, $32, $01, $32, $01, $32, $9c, $9b, $03, $01, $40, $01
	db $40, $01, $40, $01, $40, $01, $a1, $3c, $3a, $a2, $3c, $01, $a1, $3c, $3a, $a2
	db $3c, $01, $01, $9c, $40, $40, $36, $36, $3c, $3c, $32, $32, $01, $32, $01, $32
	db $01, $32, $01, $30, $00, $9d, $b1, $00, $40, $a1, $48, $32, $46, $32, $44, $32
	db $42, $32, $40, $32, $3e, $32, $3c, $32, $3a, $32, $38, $01, $2a, $01, $a2, $38
	db $a1, $36, $01, $9d, $91, $00, $40, $a1, $01, $28, $30, $1e, $24, $3c, $36, $28
	db $00, $a2, $3a, $3a, $a1, $32, $3a, $28, $32, $3a, $28, $a2, $32, $3a, $a1, $32
	db $28, $a2, $3a, $3a, $a1, $32, $3a, $28, $32, $3a, $28, $32, $40, $3a, $28, $36
	db $28, $a2, $3c, $3c, $a1, $32, $3c, $2c, $32, $3c, $2c, $a2, $32, $3c, $a1, $32
	db $3c, $a1, $42, $44, $44, $44, $a2, $4a, $a1, $32, $3c, $44, $32, $3c, $2c, $32
	db $3c, $2c, $32, $a2, $3a, $3a, $a1, $32, $3a, $28, $32, $3a, $28, $a2, $32, $3a
	db $a1, $32, $28, $a2, $3a, $3a, $a1, $32, $3a, $28, $32, $3a, $28, $32, $40, $3a
	db $28, $36, $28, $a2, $3c, $3c, $a1, $32, $3c, $2c, $32, $3c, $2c, $a2, $32, $3c
	db $a1, $32, $3c, $a1, $42, $44, $44, $44, $a2, $4a, $a1, $32, $3c, $44, $32, $3c
	db $2c, $32, $3c, $44, $4a, $9b, $03, $a1, $46, $48, $48, $46, $48, $48, $46, $48
	db $48, $46, $48, $48, $4e, $48, $40, $36, $a1, $3c, $44, $a2, $32, $3c, $a1, $32
	db $3c, $a2, $44, $a1, $32, $3c, $44, $4a, $44, $3c, $9c, $a1, $46, $48, $48, $48
	db $3e, $40, $40, $40, $42, $44, $44, $44, $3a, $3c, $3c, $3c, $a2, $3a, $3a, $a1
	db $32, $3a, $2c, $32, $a2, $40, $a1, $36, $40, $46, $48, $40, $36, $00, $9d, $74
	db $7c, $20, $a1, $32, $01, $01, $01, $01, $01, $30, $01, $2e, $01, $01, $01, $01
	db $01, $2c, $01, $2a, $01, $01, $01, $2a, $2a, $28, $01, $01, $01, $28, $01, $2c
	db $01, $30, $01, $00, $49, $dd, $dd, $dd, $dd, $dd, $dd, $dd, $94, $00, $00, $00
	db $00, $00, $00, $00, $a2, $32, $01, $28, $01, $32, $01, $28, $01, $32, $01, $28
	db $01, $a1, $32, $01, $32, $01, $36, $01, $3a, $01, $a2, $3c, $01, $32, $01, $3c
	db $01, $32, $01, $3c, $01, $32, $01, $a1, $3c, $01, $3a, $01, $38, $01, $36, $01
	db $a2, $32, $01, $28, $01, $32, $01, $28, $01, $32, $01, $28, $01, $a1, $32, $01
	db $32, $01, $36, $01, $3a, $01, $a2, $3c, $01, $32, $01, $3c, $01, $32, $01, $3c
	db $01, $32, $01, $a1, $3c, $01, $3a, $01, $3c, $01, $3e, $01, $9b, $03, $a2, $40
	db $01, $36, $01, $40, $01, $a3, $40, $a1, $3c, $01, $32, $01, $32, $01, $3c, $01
	db $32, $01, $32, $01, $3c, $01, $32, $01, $9c, $a2, $40, $01, $40, $01, $3c, $01
	db $3c, $01, $32, $01, $2c, $01, $36, $01, $28, $01, $00, $a2, $29, $01, $01, $29
	db $29, $01, $01, $29, $29, $01, $1a, $29, $a1, $29, $29, $1a, $01, $a2, $2e, $a1
	db $29, $29, $00, $9b, $03, $a2, $2e, $29, $1a, $29, $2e, $29, $1a, $29, $9c, $2e
	db $29, $1a, $29, $2e, $29, $a1, $2e, $2e, $a2, $1a, $9b, $03, $a2, $2e, $29, $1a
	db $29, $2e, $29, $1a, $29, $9c, $2e, $29, $1a, $29, $a1, $2e, $2e, $a2, $1a, $a1
	db $2e, $2e, $29, $29, $9b, $03, $a2, $2e, $1a, $2e, $1a, $2e, $1a, $2e, $1a, $2e
	db $1a, $1a, $2e, $1a, $1a, $2e, $1a, $9c, $2e, $29, $1a, $29, $2e, $29, $1a, $29
	db $2e, $29, $1a, $29, $2e, $29, $a1, $2e, $2e, $a2, $1a, $00, $0a, $87, $7d, $97
	db $7d, $9f, $7d, $a7, $7d, $af, $7d, $04, $09, $12, $24, $6f, $6f, $1b, $6f, $6f
	db $6f, $6f, $6f, $6f, $6f, $6f, $6f, $b7, $7d, $d2, $7d, $ff, $ff, $99, $7d, $d0
	db $7e, $f0, $7e, $ff, $ff, $a1, $7d, $2d, $7f, $4e, $7f, $ff, $ff, $a9, $7d, $7c
	db $7f, $89, $7f, $ff, $ff, $b1, $7d, $9d, $71, $00, $80, $a0, $3a, $42, $9d, $81
	db $00, $80, $a1, $48, $9d, $71, $00, $80, $3a, $42, $48, $9d, $81, $00, $80, $4e
	db $a6, $4e, $9d, $51, $00, $80, $a1, $74, $9d, $62, $00, $80, $01, $32, $9d, $51
	db $00, $80, $a1, $74, $9d, $62, $00, $80, $01, $32, $9d, $51, $00, $80, $a1, $74
	db $9d, $62, $00, $80, $01, $01, $32, $9d, $51, $00, $80, $a1, $74, $9d, $62, $00
	db $80, $32, $9d, $51, $00, $80, $a1, $74, $9d, $62, $00, $80, $36, $38, $3a, $9d
	db $51, $00, $80, $a1, $74, $9d, $62, $00, $80, $01, $32, $9d, $51, $00, $80, $a1
	db $74, $9d, $62, $00, $80, $01, $32, $9d, $51, $00, $80, $a1, $74, $9d, $62, $00
	db $80, $01, $01, $32, $9d, $51, $00, $80, $a1, $74, $9d, $62, $00, $80, $32, $9d
	db $51, $00, $80, $a1, $74, $9d, $62, $00, $80, $30, $38, $36, $9d, $51, $00, $80
	db $a1, $74, $9d, $62, $00, $80, $01, $30, $9d, $51, $00, $80, $a1, $74, $9d, $62
	db $00, $80, $01, $30, $9d, $51, $00, $80, $a1, $74, $9d, $62, $00, $80, $01, $01
	db $30, $9d, $51, $00, $80, $a1, $74, $9d, $62, $00, $80, $30, $9d, $51, $00, $80
	db $a1, $74, $9d, $62, $00, $80, $32, $34, $36, $9d, $51, $00, $80, $a1, $74, $9d
	db $62, $00, $80, $01, $30, $9d, $51, $00, $80, $a1, $74, $9d, $62, $00, $80, $01
	db $30, $9d, $51, $00, $80, $a1, $74, $9d, $62, $00, $80, $01, $01, $9d, $51, $00
	db $80, $a1, $74, $9d, $62, $00, $80, $01, $30, $9d, $51, $00, $80, $a1, $74, $9d
	db $62, $00, $80, $32, $9d, $51, $00, $80, $a1, $74, $9d, $62, $00, $80, $3a, $00
	db $9d, $71, $00, $80, $a0, $48, $4e, $9d, $81, $00, $80, $a1, $52, $9d, $71, $00
	db $80, $48, $4e, $52, $9d, $81, $00, $80, $5a, $a6, $5a, $9d, $62, $00, $80, $00
	db $a2, $44, $a1, $4a, $a2, $40, $4a, $3e, $4a, $a2, $3a, $a1, $3e, $40, $42, $a2
	db $44, $a1, $4a, $a2, $40, $4a, $3e, $4a, $a2, $3a, $a1, $38, $3a, $3e, $a2, $40
	db $a1, $48, $a2, $3e, $48, $3a, $48, $a2, $36, $a1, $3a, $3c, $3e, $a2, $40, $a1
	db $48, $a2, $3e, $48, $3a, $48, $a2, $36, $a1, $3a, $3e, $42, $00, $9d, $3e, $7f
	db $21, $a0, $01, $01, $a1, $48, $a6, $01, $a2, $3a, $a1, $01, $3a, $00, $12, $47
	db $9a, $bb, $bb, $bb, $bb, $bb, $a9, $74, $21, $00, $00, $00, $00, $00, $a6, $2c
	db $3a, $a3, $44, $a1, $44, $a6, $3a, $a2, $44, $a6, $2c, $3a, $a3, $44, $a1, $44
	db $a6, $3a, $a2, $44, $a6, $28, $36, $a3, $40, $a1, $40, $a6, $36, $a2, $40, $a6
	db $28, $36, $40, $a1, $28, $01, $36, $40, $01, $36, $01, $00, $a0, $29, $29, $a1
	db $1a, $01, $01, $29, $1a, $1a, $a2, $01, $00, $9b, $07, $a1, $2e, $29, $2e, $29
	db $29, $2e, $29, $29, $9c, $2e, $29, $2e, $29, $2e, $29, $29, $2e, $00, $6a, $04
	db $ad, $00, $a5, $00, $ac, $00, $81, $01, $93, $00, $e9, $00, $6f, $00, $8b, $00
	db $be, $00, $3c, $00, $7b, $01, $9c, $07, $a1, $01, $8e, $00, $80, $00, $91, $00
	db $c2, $00, $ef, $00, $35, $01, $ed, $01, $03, $03, $98, $01, $ec, $00, $e9, $00
	db $76, $01, $68, $02, $ce, $02, $bf, $02, $22, $02
	ds 38, $00
