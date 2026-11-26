; Disassembled from Super Mario Bros. Deluxe (USA, Europe)
SECTION "ROM Bank $07", ROMX[$4000], BANK[$07]


Call_07_4000:
	ldh a, [hFFF2]
	and a
	jr z, Jump_07_400b
	ld [wDE60], a
	xor a
	ldh [hFFF2], a
Jump_07_400b:
	ldh a, [hFFF3]
	and a
	jr z, Jump_07_4016
	ld [wDE70], a
	xor a
	ldh [hFFF3], a
Jump_07_4016:
	ldh a, [hFFF4]
	and a
	jr z, Jump_07_4021
	ld [wDE78], a
	xor a
	ldh [hFFF4], a
Jump_07_4021:
	ret

Call_07_4022:
	call Call_07_4026
	rst $18

Call_07_4026:
	ld a, $41
	call Call_26be
	jr c, Jump_07_4078
	ldh a, [hFF9B]
	and a
	jr nz, Jump_07_4069
	ld bc, $0004
	ld hl, wC221
	add hl, bc
	ld a, [hl]
	ld hl, wD1B3
	add hl, de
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
	ld hl, wD13B
	add hl, de
	ldh a, [hFF9D]
	ld [hl], a
	ld hl, wD14A
	add hl, de
	ldh a, [hFF9E]
	ld [hl], a
	ld hl, wD0FF
	add hl, de
	ldh a, [hFF9F]
	ld [hl], a
Jump_07_4069:
	ld hl, wD0E1
	add hl, de
	ldh a, [hFF9B]
	ld [hl], a
	ld a, [wC375]
	or $02
	ld [wC375], a
Jump_07_4078:
	ret

Func_07_4079:
	ld hl, wD096
	add hl, bc
	ld a, [hl]
	and a
	jr z, Jump_07_4084
	dec [hl]
	jr Jump_07_40d3
Jump_07_4084:
	ld [hl], $04
	ld hl, wD0D2
	add hl, bc
	inc [hl]
	ld a, [hl]
	cp $04
	jr c, Jump_07_40cf
	ld a, $00
	ld hl, wD000
	add hl, bc
	ld [hl], a
	ld hl, wD00F
	add hl, bc
	ld [hl], a
	ld hl, wD0E1
	add hl, bc
	ld a, [hl]
	and a
	jr nz, Jump_07_40c3
	ld hl, wD0FF
	add hl, bc
	ld a, [hl]
	ldh [hFFA6], a
	ld hl, wD13B
	add hl, bc
	ld a, [hl]
	ld e, a
	ld hl, wD14A
	add hl, bc
	ld a, [hl]
	ld h, a
	ld l, e
	ldh a, [hFFA6]
	ldh [rSVBK], a
	ld a, $84
	ld [hl], a
	ld a, $00
	ldh [rSVBK], a
Jump_07_40c3:
	ld a, [wC375]
	and $01
	xor $01
	ld [wC375], a
	ld a, $00
Jump_07_40cf:
	ld d, a
	call Call_07_411c
Jump_07_40d3:
	ret
Data_07_40d4:
	db $00, $40, $c0, $40, $80, $41, $40, $42, $00, $43, $c0, $43, $80, $44, $40, $45
	db $00, $50, $c0, $50, $80, $51, $40, $52, $00, $53, $c0, $53, $80, $54, $40, $55

Call_07_40f4:
	ld a, [wC1A8]
	cp $07
	jr nz, Jump_07_4104
	xor a
	ld [wC375], a
	ld [wC3E7], a
	jr Call_07_411c
Jump_07_4104:
	ld a, [wDA6A]
	xor $01
	and a
	jr nz, Jump_07_4114
	ld a, [wC3E7]
	ld [wC375], a
	jr Call_07_411c
Jump_07_4114:
	ld a, [wC3E7]
	xor $01
	ld [wC375], a

Call_07_411c:
	push bc
	ld bc, $0010
	ld a, [wC3A2]
	bit 1, a
	jr nz, Jump_07_4129
	ld c, $00
Jump_07_4129:
	ld a, [wDA6A]
	xor $01
	ld e, a
	ld a, [wC375]
	and $01
	xor e
	sla a
	sla a
	add a, d
	and $07
	sla a
	ld e, a
	ld d, $00
	ld hl, Data_07_40d4
	add hl, bc
	add hl, de
	ld a, [hli]
	ld [wC377], a
	ld a, [hl]
	ld [wC378], a
	ld a, $01
	ld [wC376], a
	pop bc
	ret

Call_07_4155:
	ld a, [wC1A8]
	cp $02
	jp nz, Jump_07_41a3
	ld e, $00
	call Call_0fe5
	ld [wD2F5], a
	ld hl, wD0FF
	add hl, bc
	cp [hl]
	jp z, Jump_07_4180
	ld e, a
	ld d, $00
	ld hl, $1d1f
	add hl, de
	ld e, [hl]
	call Call_1f75
	call Call_1d55
	jr nc, Jump_07_4180
	call Call_07_41a4
Jump_07_4180:
	ld e, $01
	call Call_0fe5
	ld [wD2F5], a
	ld hl, wD0FF
	add hl, bc
	cp [hl]
	jp z, Jump_07_41a3
	ld e, a
	ld d, $00
	ld hl, $1d1f
	add hl, de
	ld e, [hl]
	call Call_1f75
	call Call_1d55
	jr nc, Jump_07_41a3
	call Call_07_41a4
Jump_07_41a3:
	rst $18

Call_07_41a4:
	ld hl, wD0FF
	add hl, bc
	ld a, [wD2F5]
	swap a
	sla a
	sla a
	sla a
	ld e, a
	ld d, $00
	ld hl, wC509
	add hl, de
	ld a, [hl]
	cp $03
	ret z
	cp $06
	ret z
	cp $07
	ret z
	cp $05
	ret z
	cp $0a
	ret z
	cp $09
	ret z
	ldh a, [hFFC2]
	and $0f
	cp $02
	jr nz, Jump_07_4210
	ld hl, wC504
	add hl, de
	ld a, [hl]
	and a
	jr nz, Jump_07_41f4
	ld hl, wC503
	add hl, de
	ld a, [hl]
	cp $2c
	jr nc, Jump_07_41f4
	ld hl, wC506
	add hl, de
	ld a, [hl]
	bit 7, a
	jr z, Jump_07_41f4
	cp $f0
	jp c, Jump_07_42a1
Jump_07_41f4:
	ld hl, wC506
	add hl, de
	ld a, [hl]
	bit 7, a
	jr z, Jump_07_4208
	add a, $f0
	cp $d0
	jr nc, Jump_07_4205
	ld a, $d0
Jump_07_4205:
	ld [hl], a
	jr Jump_07_420a
Jump_07_4208:
	ld [hl], $f0
Jump_07_420a:
	ld a, $08
	ldh [hFF97], a
	jr Jump_07_4250
Jump_07_4210:
	ld [hl], $13
	ld hl, wC506
	add hl, de
	ld [hl], $b0
	ld hl, wC54B
	add hl, de
	ld [hl], $00
	ld hl, wC54C
	add hl, de
	ld [hl], $0a
	ld hl, wC54D
	add hl, de
	ld [hl], $00
	ld hl, wC54E
	add hl, de
	ld [hl], $0a
	ld hl, wC503
	add hl, de
	ld a, [hl]
	ldh [hFF97], a
	ld hl, wC504
	add hl, de
	ld a, [hl]
	ldh [hFF98], a
	ld hl, wC549
	add hl, de
	ldh a, [hFF97]
	ld [hl], a
	ld hl, wC54A
	add hl, de
	ldh a, [hFF98]
	ld [hl], a
	ld a, $04
	ldh [hFF97], a
Jump_07_4250:
	xor a
	ld hl, wC508
	add hl, de
	ld [hl], a
	ld hl, wC50F
	add hl, de
	ld [hl], a
	ld hl, wC548
	add hl, de
	ld [hl], a
	ld hl, wC545
	add hl, de
	ld [hl], a
	ld hl, wC507
	add hl, de
	ld [hl], a
	push de
	ldh a, [hFF97]
	ld e, a
	ld hl, wD05A
	add hl, bc
	ld a, [hl]
	bit 7, a
	jr z, Jump_07_427b
	ld a, e
	cpl
	inc a
	ld e, a
Jump_07_427b:
	ld a, e
	pop de
	ld hl, wC505
	add hl, de
	add a, [hl]
	ldh [hFF97], a
	add a, $40
	cp $80
	jr nc, Jump_07_4292
	ldh a, [hFF97]
	ld [hl], a
	ld hl, wC538
	add hl, de
	ld [hl], a
Jump_07_4292:
	xor a
	ld hl, wD000
	add hl, bc
	ld [hl], a
	ld hl, wD00F
	add hl, bc
	ld [hl], a
	ld a, $6c
	ldh [hFFF2], a
Jump_07_42a1:
	ret

Func_07_42a2:
	ld hl, wD01E
	add hl, bc
	ld [hl], $48
	ld hl, wD03C
	add hl, bc
	ldh a, [hFFBA]
	add a, $20
	ld [hl], a
	ld hl, wD096
	add hl, bc
	ld [hl], $20
	ret
Data_07_42b8:
	db $a4, $0e, $a6, $0e, $a0, $0e, $a2, $0e, $9c, $0e, $9e, $0e, $94, $0e, $96, $0e
	db $98, $0e, $9a, $0e
Data_07_42cc:
	db $7e, $7e, $7e, $68, $7e, $7e, $7e, $68

Func_07_42d4:
	ld hl, wD096
	add hl, bc
	ld a, [hl]
	and a
	jr z, Jump_07_42df
	dec [hl]
	jr Jump_07_432f
Jump_07_42df:
	ld [hl], $30
	ld hl, wD0D2
	add hl, bc
	inc [hl]
	ld a, [hl]
	cp $04
	jr nz, Jump_07_4301
	ld a, $65
	ldh [hFFF2], a
	ld a, $10
	ld [wC38D], a
	ld a, $01
	ld [wC181], a
	ld hl, wD096
	add hl, bc
	ld [hl], $18
	jr Jump_07_432f
Jump_07_4301:
	cp $05
	jr nz, Jump_07_432b
	ld a, $00
	ld hl, wD000
	add hl, bc
	ld [hl], a
	ld hl, wD00F
	add hl, bc
	ld [hl], a
	ldh a, [hGameState]
	cp $3e
	jr z, Jump_07_432a
	ld a, [wC162]
	sub $3a
	ld e, a
	ld d, $00
	ld hl, Data_07_42cc
	add hl, de
	ld a, [hl]
	ld [wDE68], a
	ld [wC36F], a
Jump_07_432a:
	ret
Jump_07_432b:
	ld a, $64
	ldh [hFFF2], a
Jump_07_432f:
	ld hl, wD0D2
	add hl, bc
	ld a, [hl]
	cp $00
	jr z, Jump_07_437b
	dec a
	sla a
	sla a
	ld e, a
	ld d, $00
	ld hl, Data_07_42b8
	add hl, de
	push hl
	call Call_27bd
	ld hl, wD0D2
	add hl, bc
	ld a, [hl]
	cp $04
	jr nz, Jump_07_437c
	ld hl, wD02D
	add hl, bc
	push hl
	ld hl, wD01E
	add hl, bc
	ld a, [hl]
	add a, $10
	ldh [hFF98], a
	pop hl
	ld a, [hl]
	adc a, $00
	ldh [hFF99], a
	ld hl, wD03C
	add hl, bc
	ld a, [hl]
	ldh [hFF97], a
	ld hl, wD04B
	add hl, bc
	ld a, [hl]
	ldh [hFF9B], a
	pop hl
	inc hl
	inc hl
	inc hl
	inc hl
	call Call_2769
Jump_07_437b:
	ret
Jump_07_437c:
	pop hl
	ret
	db $df, $11, $00, $00
Jump_07_4382:
	ld hl, wD000
	add hl, de
	ld a, [hl]
	and a
	jr z, Jump_07_43af
	ld hl, wD00F
	add hl, de
	ld a, [hl]
	cp $43
	jr nz, Jump_07_43af
	ld hl, wD11D
	add hl, de
	ldh a, [hFF9D]
	cp [hl]
	jr nz, Jump_07_43af
	ld hl, wD12C
	add hl, de
	ldh a, [hFF9E]
	cp [hl]
	jr nz, Jump_07_43af
	ld hl, wD13B
	add hl, de
	ldh a, [hFF9F]
	cp [hl]
	jr nz, Jump_07_43af
	rst $18
Jump_07_43af:
	inc e

Func_07_43b0:
	ld a, e
	cp $0f
	jr nz, Jump_07_4382
	ld a, $43
	call Call_26be
	jr c, Jump_07_43f2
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
	ld [hl], $00
	ld hl, wD11D
	add hl, de
	ldh a, [hFF9D]
	ld [hl], a
	ld hl, wD12C
	add hl, de
	ldh a, [hFF9E]
	ld [hl], a
	ld hl, wD13B
	add hl, de
	ldh a, [hFF9F]
	ld [hl], a
	ld hl, wD096
	add hl, de
	ld [hl], $40
Jump_07_43f2:
	rst $18

Func_07_43f3:
	call Call_25cb
	jr c, Jump_07_43fe
	call Call_29da
	call Call_07_43ff
Jump_07_43fe:
	ret

Call_07_43ff:
	ld hl, wD186
	add hl, bc
	ld a, [hl]
	rst $00
JumpTable_07_4405:
	dw Jump_07_4407
Jump_07_4407:
	ld hl, wD096
	add hl, bc
	ld a, [hl]
	and a
	jr z, Jump_07_4411
	dec [hl]
	ret
Jump_07_4411:
	ret

Call_07_4412:
	ld a, $44
	call Call_26be
	jr c, Jump_07_4449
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
	ld [hl], $00
	ld hl, wD13B
	add hl, de
	ldh a, [hFF9D]
	ld [hl], a
	ld hl, wD14A
	add hl, de
	ldh a, [hFF9E]
	ld [hl], a
	ld hl, wD0FF
	add hl, de
	ldh a, [hFF9F]
	ld [hl], a
Jump_07_4449:
	rst $18
Data_07_444a:
	db $b8, $08, $ba, $08

Func_07_444e:
	call Call_25cb
	jr c, Jump_07_4456
	call Call_07_445d
Jump_07_4456:
	ld hl, Data_07_444a
	call Call_27bd
	ret

Call_07_445d:
	ld hl, wD0D2
	add hl, bc
	inc [hl]
	ld a, [hl]
	cp $03
	jr nz, Jump_07_4477
	xor a
	ld hl, wD000
	add hl, bc
	ld [hl], a
	ld hl, wD00F
	add hl, bc
	ld [hl], a
	push bc
	call Call_07_45a7
	pop bc
Jump_07_4477:
	ld a, [wC1A8]
	cp $07
	jr nz, Jump_07_448a
	call Call_1d55
	jr nc, Jump_07_4489
	and a
	jr z, Jump_07_4489
	call Call_07_455a
Jump_07_4489:
	ret
Jump_07_448a:
	ld e, $00
	call Call_0fe5
	ld [wD2F5], a
	ld e, a
	ld d, $00
	ld hl, $1d1f
	add hl, de
	ld e, [hl]
	call Call_1f75
	call Call_1d55
	jr nc, Jump_07_44a5
	call Call_07_44c1
Jump_07_44a5:
	ld e, $01
	call Call_0fe5
	ld [wD2F5], a
	ld e, a
	ld d, $00
	ld hl, $1d1f
	add hl, de
	ld e, [hl]
	call Call_1f75
	call Call_1d55
	jr nc, Jump_07_44c0
	call Call_07_44c1
Jump_07_44c0:
	ret

Call_07_44c1:
	push af
	ld a, [wD2F5]
	swap a
	sla a
	sla a
	sla a
	ld e, a
	ld d, $00
	pop af
	cp $01
	jr z, Jump_07_44e6
	ld hl, wC514
	add hl, de
	ld a, [hl]
	ld hl, wC503
	add hl, de
	ld [hl], a
	ld hl, wC506
	add hl, de
	ld [hl], $00
	ret
Jump_07_44e6:
	ld hl, wC506
	add hl, de
	ld a, [hl]
	bit 7, a
	jr nz, Jump_07_450c
	ld hl, wC503
	add hl, de
	ld a, $18
	add a, [hl]
	ldh [hFF97], a
	ld hl, wD03C
	add hl, bc
	ld a, $04
	add a, [hl]
	ld hl, hFF97
	cp [hl]
	jr nc, Jump_07_450c
	ld hl, wC503
	add hl, de
	sub $18
	ld [hl], a
Jump_07_450c:
	ld hl, wD0D2
	add hl, bc
	ld a, [hl]
	cp $03
	jr nz, Jump_07_4559
	ld hl, wC509
	add hl, de
	ld a, [hl]
	cp $07
	jr z, Jump_07_4559
	cp $09
	jr z, Jump_07_4559
	ld [hl], $14
	ld hl, wC542
	add hl, de
	xor a
	ld [hl], a
	ld hl, wC506
	add hl, de
	ld [hl], $c6
	ld hl, wC50F
	add hl, de
	ld [hl], $10
	ld hl, wC505
	add hl, de
	ld a, [hl]
	ld hl, wC538
	add hl, de
	ld [hl], a
	ld a, $00
	ld hl, wC508
	add hl, de
	ld [hl], a
	ld a, [wD2F5]
	and a
	jr nz, Jump_07_4559
	ld a, $6c
	ldh [hFFF2], a
	ld de, $0008
	ld a, $01
	call Call_10b2
Jump_07_4559:
	ret

Call_07_455a:
	ldh a, [hFFAC]
	bit 7, a
	jr nz, Jump_07_4577
	ldh a, [hFFA9]
	add a, $18
	ldh [hFF97], a
	ld hl, wD03C
	add hl, bc
	ld a, $04
	add a, [hl]
	ld hl, hFF97
	cp [hl]
	jr nc, Jump_07_4577
	sub $18
	ldh [hFFA9], a
Jump_07_4577:
	ld hl, wD0D2
	add hl, bc
	ld a, [hl]
	cp $03
	jr nz, Jump_07_45a6
	xor a
	ld [wC1FA], a
	ld a, $14
	ld [wC1C1], a
	ld a, $c6
	ldh [hFFAC], a
	ld a, $10
	ld [wC1C7], a
	ldh a, [hFFAB]
	ld [wC1F0], a
	xor a
	ldh [hFFAE], a
	ld a, $6c
	ldh [hFFF2], a
	ld de, $0008
	ld a, $01
	call Call_10b2
Jump_07_45a6:
	ret

Call_07_45a7:
	ld hl, wD0FF
	add hl, bc
	ld a, [hl]
	ldh [hFFA6], a
	ld hl, wD13B
	add hl, bc
	ld a, [hl]
	ld e, a
	ld hl, wD14A
	add hl, bc
	ld a, [hl]
	ld h, a
	ld l, e
	ldh a, [hFFA6]
	ldh [rSVBK], a
	ld [hl], $8a
	xor a
	ldh [rSVBK], a
	ld hl, wD01E
	add hl, bc
	ld a, [hl]
	ldh [hFF97], a
	ld hl, wD02D
	add hl, bc
	ld a, [hl]
	ldh [hFF99], a
	ld hl, wD03C
	add hl, bc
	ld a, [hl]
	ldh [hFF98], a
	ld hl, hFFB8
	ldh a, [hFF97]
	sub [hl]
	ldh [hFF9D], a
	ld hl, hFFB9
	ldh a, [hFF99]
	sbc a, [hl]
	ldh [hFF9E], a
	ldh a, [hFF9D]
	add a, $30
	ldh a, [hFF9E]
	adc a, $00
	and a
	jr nz, Jump_07_45fc
	ld de, $008a
	ld a, $07
	call Call_1124
Jump_07_45fc:
	ret
	db $20, $04, $50, $08, $e0, $09, $50, $01, $b0, $01, $60, $02, $80, $02
Data_07_460b:
	db $40, $02, $50, $03, $60, $01, $10, $02, $80, $03, $20, $05, $90, $05, $60, $07
	db $f0, $08, $80, $09, $e0, $09, $90, $0a, $20, $02, $20, $03, $90, $03, $e0, $03
	db $70, $04, $90, $05, $c0, $05, $a0, $06, $b0, $07, $50, $08, $50, $09, $70, $0a
	db $00, $0b, $40, $0b, $30, $04, $10, $02, $60, $04
Data_07_4645:
	db $fd, $45, $03, $46, $0b, $46, $0f, $46, $23, $46, $3f, $46, $41, $46
Data_07_4653:
	db $06, $00, $08, $00, $04, $00, $14, $00, $1c, $00, $02, $00, $04, $00
Data_07_4661:
	db $05, $19, $11, $15, $3f, $3f, $49, $49, $55, $55, $7e, $7e, $87, $8c
Data_07_466f:
	db $d8, $ff, $38, $00, $b8, $ff, $58, $00, $c8, $ff, $48, $00, $e8, $ff, $38, $00
	db $e8, $ff, $38, $00, $e8, $ff, $08, $00, $f8, $ff, $18, $00, $b8, $ff, $58, $00
	db $a8, $ff, $68, $00, $e8, $ff, $28, $00, $e8, $ff, $28, $00, $c8, $ff, $38, $00
	db $d8, $ff, $28, $00, $c8, $ff, $28, $00, $98, $ff, $58, $00, $b8, $ff, $48, $00
	db $e8, $ff, $18, $00, $e8, $ff, $18, $00, $88, $ff, $78, $00, $e8, $ff, $28, $00
	db $b8, $ff, $38, $00, $e8, $ff, $18, $00, $d8, $ff, $28, $00, $d8, $ff, $38, $00
	db $e8, $ff, $18, $00, $e8, $ff, $18, $00, $d8, $ff, $28, $00, $e8, $ff, $28, $00
	db $e8, $ff, $18, $00, $f8, $ff, $08, $00, $d8, $ff, $38, $00, $a8, $ff, $28, $00
	db $e8, $ff, $18, $00, $c8, $ff, $28, $00, $e8, $ff, $28, $00, $e8, $ff, $28, $00
Data_07_46ff:
	db $00, $0c, $1c, $24, $4c, $84, $88

Func_07_4706:
	ld a, [wC163]
	ld e, a
	ld a, [wC160]
	and a
	jr z, Jump_07_4716
	ld a, [wC162]
	add a, $40
	ld e, a
Jump_07_4716:
	ld a, [wC1A8]
	cp $07
	jr z, Jump_07_4721
	cp $02
	jr nz, Jump_07_4746
Jump_07_4721:
	ld hl, wD01E
	add hl, bc
	ld a, [hl]
	swap a
	and $0f
	sub $05
	sla a
	ld e, a
	ld d, $00
	ld hl, Data_07_460b
	add hl, de
	ld e, [hl]
	inc hl
	ld d, [hl]
	ld hl, wD01E
	add hl, bc
	ld [hl], e
	ld hl, wD02D
	add hl, bc
	ld [hl], d
	ld a, [wC162]
	ld e, a
Jump_07_4746:
	ld a, e
	ldh [hFF97], a
	ld de, $0000
Jump_07_474c:
	ld hl, Data_07_4661
	add hl, de
	ldh a, [hFF97]
	cp [hl]
	jr z, Jump_07_4767
	inc e
	ld a, e
	cp $0e
	jr nz, Jump_07_474c
Jump_07_475b:
	xor a
	ld hl, wD000
	add hl, bc
	ld [hl], a
	ld hl, wD00F
	add hl, bc
	ld [hl], a
	ret
Jump_07_4767:
	ld hl, wD01E
	add hl, bc
	ld a, [hl]
	ldh [hFF97], a
	ld hl, wD02D
	add hl, bc
	ld a, [hl]
	ldh [hFF98], a
	ld a, e
	and $fe
	ld e, a
	ld hl, wD11D
	add hl, bc
	ld [hl], a
	ld hl, Data_07_4653
	add hl, de
	ld a, [hl]
	ldh [hFF99], a
	ld hl, Data_07_4645
	add hl, de
	ld a, [hli]
	ld e, a
	ld a, [hl]
	ld h, a
	ld l, e
	ld de, $0000
Jump_07_4791:
	ldh a, [hFF97]
	cp [hl]
	jr nz, Jump_07_479e
	inc hl
	ldh a, [hFF98]
	cp [hl]
	jr z, Jump_07_47a9
	jr Jump_07_479f
Jump_07_479e:
	inc hl
Jump_07_479f:
	inc hl
	inc e
	inc e
	ldh a, [hFF99]
	cp e
	jr nz, Jump_07_4791
	jr Jump_07_475b
Jump_07_47a9:
	ld a, e
	srl a
	ld hl, wD12C
	add hl, bc
	ld [hl], a
	ret
Data_07_47b2:
	db $08, $f8

Func_07_47b4:
	call Call_25cb
	jp c, Jump_07_483e
	ld a, [wC1A8]
	cp $02
	jr nz, Jump_07_4829
	ld e, $00
	call Call_07_483f
	ld hl, wC502
	add hl, de
	push hl
	ld hl, wC501
	add hl, de
	ld a, [hl]
	add a, $08
	ldh [hFF9D], a
	pop hl
	ld a, [hl]
	adc a, $00
	ldh [hFF9E], a
	call Call_07_485f
	jr nc, Jump_07_47f4
	ld hl, Data_07_47b2
	add hl, de
	ld a, [hl]
	push af
	call Call_07_4847
	pop af
	ld hl, wC53D
	add hl, de
	ld [hl], a
	ld hl, wC53E
	add hl, de
	ld [hl], $0c
Jump_07_47f4:
	ld e, $01
	call Call_07_483f
	ld hl, wC502
	add hl, de
	push hl
	ld hl, wC501
	add hl, de
	ld a, [hl]
	add a, $08
	ldh [hFF9D], a
	pop hl
	ld a, [hl]
	adc a, $00
	ldh [hFF9E], a
	call Call_07_485f
	jr nc, Jump_07_483e
	ld hl, Data_07_47b2
	add hl, de
	ld a, [hl]
	push af
	call Call_07_4847
	pop af
	ld hl, wC53D
	add hl, de
	ld [hl], a
	ld hl, wC53E
	add hl, de
	ld [hl], $08
	jr Jump_07_483e
Jump_07_4829:
	call Call_2920
	call Call_07_4853
	jr nc, Jump_07_483e
	ld hl, Data_07_47b2
	add hl, de
	ld a, [hl]
	ld [wC1F5], a
	ld a, $08
	ld [wC1F6], a
Jump_07_483e:
	ret

Call_07_483f:
	call Call_0fe5
	ld [wD2F5], a
	jr Jump_07_484a

Call_07_4847:
	ld a, [wD2F5]
Jump_07_484a:
	ld e, a
	ld d, $00
	ld hl, $1d1f
	add hl, de
	ld e, [hl]
	ret

Call_07_4853:
	ldh a, [hFFA7]
	add a, $08
	ldh [hFF9D], a
	ldh a, [hFFA8]
	adc a, $00
	ldh [hFF9E], a

Call_07_485f:
	ld hl, wD11D
	add hl, bc
	ld e, [hl]
	srl e
	ld d, $00
	ld hl, Data_07_46ff
	add hl, de
	ld e, [hl]
	ld hl, wD12C
	add hl, bc
	ld a, [hl]
	sla a
	sla a
	add a, e
	ld e, a
	ld hl, Data_07_466f
	add hl, de
	ld a, [hli]
	ldh [hFF97], a
	ld a, [hli]
	ldh [hFF98], a
	ld a, [hli]
	ldh [hFF99], a
	ld a, [hl]
	ldh [hFF9A], a
	ld hl, wD01E
	add hl, bc
	ld a, [hl]
	ldh [hFF9B], a
	ld hl, wD02D
	add hl, bc
	ld a, [hl]
	ldh [hFF9C], a
	ld hl, hFF97
	ldh a, [hFF9B]
	add a, [hl]
	ld [hli], a
	ldh a, [hFF9C]
	adc a, [hl]
	ld [hli], a
	ldh a, [hFF9B]
	add a, [hl]
	ld [hli], a
	ldh a, [hFF9C]
	adc a, [hl]
	ld [hl], a
	ld hl, hFF9D
	ldh a, [hFF97]
	sub [hl]
	ld hl, hFF9E
	ldh a, [hFF98]
	sbc a, [hl]
	bit 7, a
	jr z, Jump_07_48df
	ld hl, hFF9D
	ldh a, [hFF99]
	sub [hl]
	ld hl, hFF9E
	ldh a, [hFF9A]
	sbc a, [hl]
	bit 7, a
	jr nz, Jump_07_48df
	ld de, $0000
	ld hl, hFF9B
	ldh a, [hFF9D]
	sub [hl]
	ld hl, hFF9C
	ldh a, [hFF9E]
	sbc a, [hl]
	bit 7, a
	jr nz, Jump_07_48dd
	inc e
Jump_07_48dd:
	scf
	ret
Jump_07_48df:
	scf
	ccf
	ret

Call_07_48e2:
	ld a, $45
	call Call_26be
	jr c, Jump_07_48fb
	ld hl, wD11D
	add hl, de
	ld [hl], $e8
	ld hl, wD12C
	add hl, de
	ld [hl], $03
	ld hl, wD096
	add hl, de
	ld [hl], $40
Jump_07_48fb:
	rst $18
Data_07_48fc:
	db $18, $30, $d2, $09, $18, $38, $d0, $09, $18, $40, $d0, $09, $18, $48, $d0, $09
	db $18, $50, $d0, $09, $00, $10, $c0, $09, $00, $18, $ec, $09, $00, $20, $fc, $09
	db $00, $28, $ee, $09, $00, $30, $ec, $09, $00, $38, $e8, $09, $00, $40, $c2, $09
	db $00, $48, $c6, $09, $18, $00, $e6, $09, $18, $08, $d0, $09, $18, $10, $c4, $09
	db $18, $18, $c6, $01, $18, $20, $c8, $01, $d0, $d2, $d4, $d6, $d8, $da, $dc, $de
	db $e0, $e2, $cd, $e4, $49, $21, $1d, $d1, $09, $5e, $21, $2c, $d1, $09, $56, $cd
	db $45, $4a, $3e, $28, $e0, $9f, $3e, $38, $e0, $a1, $af, $ea, $e4, $d2, $c5, $11
	db $00, $00
Jump_07_496e:
	ld hl, Data_07_48fc
	add hl, de
	ld a, [hli]
	ldh [hFFA3], a
	ld a, [hli]
	ldh [hFFA4], a
	ld a, [hli]
	ldh [hFFA5], a
	ld a, [hli]
	ldh [hFFA6], a
	ld hl, hFFA3
	ldh a, [hFFA1]
	add a, [hl]
	ldh [hFFA3], a
	ld hl, hFFA4
	ldh a, [hFF9F]
	add a, [hl]
	ldh [hFFA4], a
	ld a, e
	cp $0d
	jr nc, Jump_07_49be
	push de
	srl e
	ld hl, hFF97
	add hl, de
	ld a, [hl]
	and a
	jr nz, Func_07_49ad
	ld a, [wD2E4]
	and a
	jr nz, Func_07_49ad
	ld a, $f4
	ldh [hFFA3], a
	xor a
	ldh [hFFA4], a
	jr Jump_07_49b2

Func_07_49ad:
	ld a, $01
	ld [wD2E4], a
Jump_07_49b2:
	ld hl, hFF97
	add hl, de
	ld a, [hl]
	sla a
	or $d0
	ldh [hFFA5], a
	pop de
Jump_07_49be:
	ld hl, wC000
	ldh a, [hFFC1]
	ld c, a
	ld b, $00
	add hl, bc
	ldh a, [hFFA3]
	ld [hli], a
	ldh a, [hFFA4]
	ld [hli], a
	ldh a, [hFFA5]
	ld [hli], a
	ldh a, [hFFA6]
	ld [hli], a
	push de
	call Call_28fd
	pop de
	inc de
	inc de
	inc de
	inc de
	ld a, e
	cp $48
	jp nz, Jump_07_496e
	pop bc
	ret
	db $21, $86, $d1, $09, $7e, $c7, $f0, $49, $ff, $49, $3e, $4a, $21, $96, $d0, $09
	db $7e, $35, $a7, $20, $05, $21, $86, $d1, $09, $34, $c9

Func_07_49ff:
	ld hl, wD0A5
	add hl, bc
	ld a, [hl]
	dec [hl]
	and a
	jr nz, Jump_07_4a0e
	ld [hl], $02
	ld a, $47
	ldh [hFFF2], a
Jump_07_4a0e:
	ld a, $14
	ldh [hFF97], a
	xor a
	ldh [hFF98], a
	call Call_2e30
	ld hl, wD11D
	add hl, bc
	ld e, [hl]
	ld hl, wD12C
	add hl, bc
	ld d, [hl]
	ld a, e
	sub $14
	ld e, a
	ld a, d
	sbc a, $00
	ld d, a
	ld hl, wD11D
	add hl, bc
	ld [hl], e
	ld hl, wD12C
	add hl, bc
	ld [hl], d
	ld a, e
	or d
	and a
	jr nz, Jump_07_4a3e
	ld hl, wD186
	add hl, bc
	inc [hl]
Jump_07_4a3e:
	ret
	db $e8, $03, $64, $00, $0a, $00, $c5, $af, $e0, $97, $e0, $99, $e0, $9b, $01, $00
	db $00, $21, $3f, $4a, $09, $7b, $96, $23, $7a, $9e, $cb, $7f, $20, $0f, $2b, $7b
	db $96, $5f, $23, $7a, $9e, $57, $21, $97, $ff, $09, $34, $18, $e4, $0c, $0c, $79
	db $fe, $06, $20, $dd, $7b, $e0, $9d, $c1, $c9
Data_07_4a78:
	db $40, $12, $40, $0f, $20, $0f, $00, $00, $60, $0f, $90, $0f, $60, $0f, $00, $00

Func_07_4a88:
	ld a, [wC1A8]
	cp $07
	jr z, Jump_07_4a93
	cp $02
	jr nz, Jump_07_4aaf
Jump_07_4a93:
	ld a, [wC162]
	sub $3a
	sla a
	ld e, a
	ld d, $00
	ld hl, Data_07_4a78
	add hl, de
	ld a, [hli]
	push af
	ld a, [hl]
	ld hl, wD02D
	add hl, bc
	ld [hl], a
	pop af
	ld hl, wD01E
	add hl, bc
	ld [hl], a
Jump_07_4aaf:
	ld hl, wD02D
	add hl, bc
	push hl
	ld a, [hl]
	ld d, a
	ld hl, wD01E
	add hl, bc
	ld a, [hl]
	add a, $09
	ld [hl], a
	pop hl
	ld a, $00
	adc a, [hl]
	ld [hl], a
	ld hl, wD03C
	add hl, bc
	ld a, [hl]
	add a, $80
	ld hl, wD1D1
	add hl, bc
	ld [hl], a
	ret
Data_07_4ad0:
	db $52, $27, $50, $27
Data_07_4ad4:
	db $84, $01, $84, $01
Data_07_4ad8:
	db $a8, $01, $aa, $01
Data_07_4adc:
	db $67, $67, $77, $00, $67, $67, $77, $00, $67, $67, $77, $00, $67, $67, $77, $00
	db $67, $67, $77, $00, $67, $67, $77, $00, $67, $67, $77, $00, $67, $67, $a7, $00
Data_07_4afc:
	db $67, $67, $67, $00, $57, $67, $77, $00, $67, $67, $77, $00, $67, $67, $77, $00
	db $67, $67, $77, $00, $67, $67, $67, $00, $67, $47, $77, $00, $67, $57, $67, $00

Func_07_4b1c:
	xor a
	ld [wC1FA], a
	ld [wC542], a
	call Call_07_4bed
	call Call_07_4bfc
	ld hl, wD02D
	add hl, bc
	ld a, [hl]
	ld [wD2E5], a
	push hl
	ld hl, wD01E
	add hl, bc
	ld a, [hl]
	ld [wD2E4], a
	add a, $ef
	ld [hl], a
	pop hl
	ld a, $ff
	adc a, [hl]
	ld [hl], a
	ld hl, Data_07_4ad0
	call Call_27bd
	ld hl, wD01E
	add hl, bc
	ld a, [wD2E4]
	ld [hl], a
	ld hl, wD02D
	add hl, bc
	ld a, [wD2E5]
	ld [hl], a
	ld a, [wC1A8]
	cp $07
	ret z
	cp $02
	ret z
	ldh a, [hFFC1]
	push af
	ld a, $00
	ldh [hFFC1], a
	ld a, [wC163]
	ld e, a
	ld d, $00
	ld hl, Data_07_4adc
	ld a, [wC160]
	and a
	jr z, Jump_07_4b7a
	ld hl, Data_07_4afc
Jump_07_4b7a:
	add hl, de
	ld a, [hl]
	ldh [hFF97], a
	ld hl, wD03C
	add hl, bc
	ld a, [hl]
	ld [wD2E2], a
	ld hl, wD01E
	add hl, bc
	ld a, [hl]
	ld [wD2E0], a
	ld hl, wD02D
	add hl, bc
	ld a, [hl]
	ld [wD2E1], a
	ld d, a
	push hl
	ld hl, wD01E
	add hl, bc
	ldh a, [hFF97]
	add a, [hl]
	ld [hl], a
	ld a, $00
	adc a, d
	pop hl
	ld [hl], a
	ld hl, wD1D1
	add hl, bc
	ld a, [hl]
	ld hl, wD03C
	add hl, bc
	ld [hl], a
	ld hl, Data_07_4ad4
	call Call_27bd
	ld hl, wD03C
	add hl, bc
	ld a, [hl]
	add a, $10
	ld [hl], a
	ld hl, Data_07_4ad4
	call Call_27bd
	ld hl, wD03C
	add hl, bc
	ld a, [hl]
	add a, $10
	ld [hl], a
	ld hl, Data_07_4ad8
	call Call_27bd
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
	pop af
	ldh [hFFC1], a
	ret

Call_07_4bed:
	ld hl, wD186
	add hl, bc
	ld a, [hl]
	rst $00
JumpTable_07_4bf3:
	dw Jump_07_4ca7
	dw Jump_07_4ea9
	dw Jump_07_5057
	dw Jump_07_4bfb
Jump_07_4bfb:
	ret

Call_07_4bfc:
	ld a, [wC1A8]
	cp $07
	jp z, Jump_07_4c66
	cp $02
	ret nz
	ld hl, wD186
	add hl, bc
	ld a, [hl]
	and a
	ret z
	push bc
	ld hl, wD12C
	add hl, bc
	ld a, [hl]
	xor $80
	ld e, a
	ld d, $00
	ld hl, wD02D
	add hl, bc
	ld a, [hl]
	ld hl, wD01E
	add hl, bc
	ld c, [hl]
	ld b, a
	ld hl, wC502
	add hl, de
	push hl
	ld hl, wC501
	add hl, de
	ld a, [hl]
	add a, $10
	ldh [hFF97], a
	pop hl
	ld a, [hl]
	adc a, $00
	ldh [hFF98], a
	ld hl, hFF97
	ld a, c
	sub [hl]
	ld hl, hFF98
	ld a, b
	sbc a, [hl]
	bit 7, a
	jr z, Jump_07_4c64
	ld hl, wC512
	add hl, de
	ld a, [hl]
	ldh [hFF97], a
	ld hl, wC513
	add hl, de
	ld a, [hl]
	ldh [hFF98], a
	ld hl, wC502
	add hl, de
	push hl
	ld hl, wC501
	add hl, de
	ldh a, [hFF97]
	ld [hl], a
	pop hl
	ldh a, [hFF98]
	ld [hl], a
Jump_07_4c64:
	pop bc
	ret
Jump_07_4c66:
	ld hl, wD186
	add hl, bc
	ld a, [hl]
	and a
	ret z
	ld a, [wC1C1]
	cp $05
	ret z
	cp $11
	ret z
	cp $04
	ret z
	ld hl, wD02D
	add hl, bc
	ld d, [hl]
	ld hl, wD01E
	add hl, bc
	ld e, [hl]
	ldh a, [hFFA7]
	add a, $10
	ldh [hFF97], a
	ldh a, [hFFA8]
	adc a, $00
	ldh [hFF98], a
	ld hl, hFF97
	ld a, e
	sub [hl]
	ld hl, hFF98
	ld a, d
	sbc a, [hl]
	bit 7, a
	ret z
	ld a, [wC1CA]
	ldh [hFFA7], a
	ld a, [wC1CB]
	ldh [hFFA8], a
	ret
Jump_07_4ca7:
	ld a, [wC1A8]
	cp $02
	jp z, Jump_07_4d44
	cp $07
	jp z, Jump_07_4dcc

Call_07_4cb4:
	ld hl, wD02D
	add hl, bc
	ld d, [hl]
	ld hl, wD01E
	add hl, bc
	ld e, [hl]
	ldh a, [hFFAA]
	bit 7, a
	jr nz, Jump_07_4ccc
	cp $01
	ret z
	ldh a, [hFFA9]
	cp $f0
	ret nc
Jump_07_4ccc:
	ldh a, [hFFA7]
	add a, $11
	ldh [hFF97], a
	ldh a, [hFFA8]
	adc a, $00
	ldh [hFF98], a
	ld hl, hFF97
	ld a, e
	sub [hl]
	ld hl, hFF98
	ld a, d
	sbc a, [hl]
	bit 7, a
	ret z
	ld hl, wD186
	add hl, bc
	inc [hl]
	ld a, $05
	ld [wC1C1], a
	ld a, $07
	ld [wC1C2], a
	ld a, $00
	ld [wC1D3], a
	ld [wC1DD], a
	ld [wC1E7], a
	inc a
	ld [wC1F3], a
	ld a, $02
	ld [wC1C3], a
	ld a, e
	add a, $f0
	ldh [hFFA7], a
	ld a, d
	adc a, $ff
	ldh [hFFA8], a
	ld a, $46
	ldh [hFFF2], a
	ld a, $00
	ld [wC181], a
	ldh a, [hFFAA]
	bit 7, a
	jr nz, Jump_07_4d27
	ldh a, [hFFA9]
	cp $20
	jr nc, Jump_07_4d2e
Jump_07_4d27:
	ld a, $20
	ldh [hFFA9], a
	xor a
	ldh [hFFAA], a
Jump_07_4d2e:
	ld hl, wD11D
	add hl, bc
	ldh a, [hFFA9]
	ld [hl], a
	call Call_07_4e79
	ld a, [wC1A8]
	cp $07
	ret nz
	ld a, $01
	ld [wC36A], a
	ret
Jump_07_4d44:
	ld e, $00
	call Call_07_4e41
	jr nc, Jump_07_4d52
	ld e, $01
	call Call_07_4e41
	jr c, Jump_07_4dcb
Jump_07_4d52:
	ld a, e
	sla a
	rl a
	xor $01
	ld [wC36A], a
	ld a, $46
	ldh [hFFF2], a
	xor a
	ld [wC181], a
	ld hl, wC509
	add hl, de
	ld [hl], $05
	ld hl, wC50A
	add hl, de
	ld [hl], $07
	xor a
	ld hl, wC51B
	add hl, de
	ld [hl], a
	ld hl, wC525
	add hl, de
	ld [hl], a
	ld hl, wC52F
	add hl, de
	ld [hl], a
	inc a
	ld hl, wC53B
	add hl, de
	ld [hl], a
	inc a
	ld hl, wC50B
	add hl, de
	ld [hl], a
	push de
	ld hl, wD02D
	add hl, bc
	ld d, [hl]
	ld hl, wD01E
	add hl, bc
	ld e, [hl]
	ld a, e
	add a, $f0
	ldh [hFF97], a
	ld a, d
	adc a, $ff
	ldh [hFF98], a
	pop de
	ld hl, wC501
	add hl, de
	ldh a, [hFF97]
	ld [hl], a
	ld hl, wC502
	add hl, de
	ldh a, [hFF98]
	ld [hl], a
	ld hl, wC503
	add hl, de
	ld a, [hl]
	cp $20
	jr nc, Jump_07_4dbb
	ld a, $20
Jump_07_4dbb:
	ld [hl], a
	ld hl, wD11D
	add hl, bc
	ld [hl], a
	ld hl, wD12C
	add hl, bc
	ld [hl], e
	ld hl, wD186
	add hl, bc
	inc [hl]
Jump_07_4dcb:
	ret
Jump_07_4dcc:
	ld a, [wC1A8]
	cp $07
	jr nz, Jump_07_4e40
	call Call_07_4cb4
	ld a, [wC1C1]
	cp $05
	jr nz, Jump_07_4de4
	ld a, $02
	ld [wD186], a
	jr Jump_07_4e40
Jump_07_4de4:
	ld hl, wD02D
	add hl, bc
	ld d, [hl]
	ld hl, wD01E
	add hl, bc
	ld e, [hl]
	ld a, [wC3B0]
	add a, $10
	ldh [hFF97], a
	ld a, [wC3B1]
	adc a, $00
	ldh [hFF98], a
	ld hl, hFF97
	ld a, e
	sub [hl]
	ld hl, hFF98
	ld a, d
	sbc a, [hl]
	bit 7, a
	jr z, Jump_07_4e40
	ld hl, wD186
	add hl, bc
	inc [hl]
	ld a, e
	add a, $f0
	ld [wD01E], a
	ld a, d
	adc a, $ff
	ld [wD02D], a
	ld a, $46
	ldh [hFFF2], a
	ld a, $00
	ld [wC181], a
	ld a, [wD03C]
	cp $20
	jr nc, Jump_07_4e30
	ld a, $20
	ld [wD03C], a
Jump_07_4e30:
	ld hl, wD11D
	add hl, bc
	ld a, [wD03C]
	ld [hl], a
	xor a
	ld [wC36A], a
	inc a
	ld [wD186], a
Jump_07_4e40:
	ret

Call_07_4e41:
	push bc
	ld hl, wD02D
	add hl, bc
	ld a, [hl]
	ld hl, wD01E
	add hl, bc
	ld c, [hl]
	ld b, a
	call Call_07_483f
	ld hl, wC502
	add hl, de
	push hl
	ld hl, wC501
	add hl, de
	ld a, [hl]
	add a, $10
	ldh [hFF97], a
	pop hl
	ld a, [hl]
	adc a, $00
	ldh [hFF98], a
	ld hl, hFF97
	ld a, c
	sub [hl]
	ld hl, hFF98
	ld a, b
	sbc a, [hl]
	bit 7, a
	jr nz, Jump_07_4e75
	pop bc
	scf
	ret
Jump_07_4e75:
	pop bc
	scf
	ccf
	ret

Call_07_4e79:
	ld de, $000e
Jump_07_4e7c:
	ld hl, wD00F
	add hl, de
	ld a, [hl]
	cp $46
	jr z, Jump_07_4e94
	cp $09
	jr z, Jump_07_4e94
	xor a
	ld hl, wD000
	add hl, de
	ld [hl], a
	ld hl, wD00F
	add hl, de
	ld [hl], a
Jump_07_4e94:
	dec e
	bit 7, e
	jr z, Jump_07_4e7c
	ret
Data_07_4e9a:
	db $f4, $01, $c8, $00, $50, $00, $28, $00, $0a, $00
Data_07_4ea4:
	db $08, $06, $04, $02, $00
Jump_07_4ea9:
	ld hl, wD069
	add hl, bc
	ld [hl], $20
	ld hl, wD03C
	add hl, bc
	ld a, [hl]
	ldh [hFF99], a
	push hl
	call Call_1a79
	pop hl
	ld e, $00
	ld a, [wC1A8]
	cp $02
	jp z, Jump_07_4fb3
	cp $07
	jp z, Jump_07_4f7f
Jump_07_4eca:
	ld a, [hl]
	cp $cc
	jr c, Jump_07_4ed4
	inc e
	ld [hl], $cc
	jr Jump_07_4ef4
Jump_07_4ed4:
	push af
	ldh a, [hFFA9]
	cp $c0
	jr z, Jump_07_4ef3
	ldh a, [hFrameCounter]
	and $03
	jr nz, Jump_07_4ef3
	ld d, $07
	ld a, [wC1C6]
	cp $07
	jr nz, Jump_07_4eec
	ld d, $0c
Jump_07_4eec:
	ld a, d
	ld [wC1C2], a
	ld [wC1C6], a
Jump_07_4ef3:
	pop af
Jump_07_4ef4:
	ld hl, hFF99
	sub [hl]
	ld [hl], a
	ldh a, [hFFA9]
	ld [wC1CC], a
	add a, [hl]
	cp $c0
	jr c, Jump_07_4f06
	inc e
	ld a, $c0
Jump_07_4f06:
	ldh [hFFA9], a
	ld hl, wC1CC
	sub [hl]
	ld [wC1D7], a
	ld a, [wC27D]
	ldh [hFFBA], a
	ld a, [wC27E]
	ldh [hFFBB], a
	push bc
	push de
	ld a, $07
	rst $10
	dwb Call_03_74c7
	pop de
	pop bc
	ld a, e
	cp $02
	jr nz, Jump_07_4f75
	ld hl, wD186
	add hl, bc
	inc [hl]
	ld hl, wD0A5
	add hl, bc
	ld [hl], $30
	ld a, [wC1A8]
	cp $07
	jr z, Jump_07_4f76
	ld de, $0000
	ld hl, wD11D
	add hl, bc
	ld a, [hl]
	cp $48
	jr c, Jump_07_4f5a
	inc de
	inc de
	cp $70
	jr c, Jump_07_4f5a
	inc de
	inc de
	cp $88
	jr c, Jump_07_4f5a
	inc de
	inc de
	cp $b0
	jr c, Jump_07_4f5a
	inc de
	inc de
Jump_07_4f5a:
	push de
	srl e
	ld hl, Data_07_4ea4
	add hl, de
	ld a, [hl]
	ldh [hFF9B], a
	pop de
	ld hl, Data_07_4e9a
	add hl, de
	ld a, [hli]
	ldh [hFF97], a
	ld a, [hl]
	ldh [hFF98], a
	call Call_2e30
	call Call_2ed7
Jump_07_4f75:
	ret
Jump_07_4f76:
	push bc
	ld a, $07
	rst $10
	dwb Call_07_5d06
	pop bc
	ret
Jump_07_4f7f:
	ld a, [wC1C1]
	cp $05
	jp z, Jump_07_4eca
	ld a, [hl]
	cp $d0
	jr c, Jump_07_4f8f
	inc e
	ld [hl], $d0
Jump_07_4f8f:
	ld hl, hFF99
	sub [hl]
	ld [hl], a
	ld a, [wD03C]
	add a, [hl]
	cp $d0
	jr c, Jump_07_4f9f
	inc e
	ld a, $d0
Jump_07_4f9f:
	ld [wD03C], a
	ld a, e
	cp $02
	jr nz, Jump_07_4fb2
	ld hl, wD186
	add hl, bc
	inc [hl]
	ld hl, wD0A5
	add hl, bc
	ld [hl], $30
Jump_07_4fb2:
	ret
Jump_07_4fb3:
	push hl
	ld hl, wD12C
	add hl, bc
	ld c, [hl]
	ld b, $00
	pop hl
	ld a, [hl]
	cp $d0
	jr c, Jump_07_4fc6
	inc e
	ld [hl], $d0
	jr Jump_07_4fee
Jump_07_4fc6:
	push af
	ld hl, wC503
	add hl, bc
	ld a, [hl]
	cp $c0
	jr z, Jump_07_4fed
	ldh a, [hFrameCounter]
	and $03
	jr nz, Jump_07_4fed
	ld d, $07
	ld hl, wC50E
	add hl, bc
	ld a, [hl]
	cp $07
	jr nz, Jump_07_4fe3
	ld d, $0c
Jump_07_4fe3:
	ld hl, wC50A
	add hl, bc
	ld [hl], d
	ld hl, wC50E
	add hl, bc
	ld [hl], d
Jump_07_4fed:
	pop af
Jump_07_4fee:
	ld hl, hFF99
	sub [hl]
	ld [hl], a
	push hl
	ld hl, wC503
	add hl, bc
	ld a, [hl]
	ld hl, wC514
	add hl, bc
	ld [hl], a
	pop hl
	add a, [hl]
	cp $c0
	jr c, Jump_07_5007
	inc e
	ld a, $c0
Jump_07_5007:
	ld hl, wC503
	add hl, bc
	ld [hl], a
	ld hl, wC514
	add hl, bc
	sub [hl]
	ld hl, wC51F
	add hl, bc
	ld [hl], a
	bit 7, c
	jr nz, Jump_07_5038
	xor a
	ld [wC366], a
	ld a, [wC27D]
	ldh [hFFBA], a
	ld a, [wC27E]
	ldh [hFFBB], a
	push bc
	push de
	ld a, $07
	rst $10
	dwb Call_03_7813
	ld a, $07
	rst $10
	dwb Call_03_74c7
	pop de
	pop bc
Jump_07_5038:
	ld a, e
	cp $02
	jr nz, Jump_07_5050
	ld a, [wC414]
	ld c, a
	ld b, $00
	ld a, $00
	ld [wC168], a
	inc a
	ld [wC0C3], a
	ld a, $25
	ldh [hGameState], a
Jump_07_5050:
	ld a, [wC414]
	ld c, a
	ld b, $00
	ret
Jump_07_5057:
	ld hl, wD0A5
	add hl, bc
	ld a, [hl]
	and a
	jr z, Jump_07_5061
	dec [hl]
	ret
Jump_07_5061:
	ld a, [wC1A8]
	cp $07
	jr z, Jump_07_5079
	cp $02
	jr nz, Jump_07_5083
	xor a
	ld [wC168], a
	inc a
	ld [wC0C3], a
	ld a, $25
	ldh [hGameState], a
	ret
Jump_07_5079:
	ld a, $01
	ld [wC168], a
	ld a, $25
	ldh [hGameState], a
	ret
Jump_07_5083:
	ld a, $00
	ld [wC1C3], a
	ldh a, [hFFA7]
	add a, $10
	ldh [hFFA7], a
	ldh a, [hFFA8]
	adc a, $00
	ldh [hFFA8], a
	ld hl, wD186
	add hl, bc
	inc [hl]
	ld hl, wC1D3
	inc [hl]
	ld a, $00
	ldh [hFFAC], a
	ld a, $08
	ldh [hFFAB], a
	ld a, $10
	ld [wC1D1], a
	ld a, $64
	ld [wDE68], a
	ret

Call_07_50b0:
	ld a, $46
	call Call_26be
	jr c, Jump_07_5119
	ld a, $20
	ld [wC3B0], a
	ld hl, wD01E
	add hl, de
	ld [hl], a
	push bc
	ld c, $80
	ld a, [wC162]
	cp $3d
	jr z, Jump_07_50d0
	cp $41
	jp nz, Jump_07_50d2
Jump_07_50d0:
	ld c, $90
Jump_07_50d2:
	ld a, c
	pop bc
	ld hl, wD03C
	add hl, de
	ld [hl], a
	ld hl, wD13B
	add hl, de
	ld [hl], a
	ld hl, wD0B4
	add hl, de
	ld [hl], $a0
	ld hl, wD0C3
	add hl, de
	ld [hl], $00
	xor a
	ld [wC3B1], a
	ld [wC3E6], a
	ld hl, wD02D
	add hl, de
	ld [hl], a
	ld hl, wD04B
	ld [hl], a
	ld hl, wD11D
	add hl, de
	ld [hl], a
	inc a
	ld hl, wD195
	add hl, de
	ld [hl], a
	ld hl, wD14A
	add hl, de
	ld [hl], a
	ld hl, wD177
	add hl, de
	ld [hl], a
	ld a, $07
	ld hl, wD069
	add hl, de
	ld [hl], a
	call Call_07_532f
Jump_07_5119:
	ret
	db $c9
Data_07_511b:
	db $76, $03, $78, $03, $78, $23, $76, $23, $8e, $23, $7a, $23, $7a, $03, $8e, $03

Func_07_512b:
	ld a, [wC38D]
	and a
	jr z, Jump_07_513a
	xor a
	ld hl, wD177
	add hl, bc
	ld [hl], a
	call Call_07_513e
Jump_07_513a:
	call Call_07_530b
	ret

Call_07_513e:
	ld hl, wD186
	add hl, bc
	ld a, [hl]
	rst $00
JumpTable_07_5144:
	dw Jump_07_5154
	dw Jump_07_530a
	dw Jump_07_5304
Data_07_514a:
	dw Jump_0dd0
	db $d0, $0e, $18, $00, $20, $00, $ff, $01
Jump_07_5154:
	push bc
	call Call_07_52b8
	pop bc
	ld a, [wC162]
	cp $3d
	jr z, Jump_07_5165
	cp $41
	jp nz, Jump_07_51a0
Jump_07_5165:
	sub $3a
	srl a
	srl a
	ld e, a
	ld d, $00
	sla e
	ld hl, Data_07_514a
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
	sub [hl]
	pop hl
	ldh a, [hFF98]
	sbc a, [hl]
	bit 7, a
	jr z, Jump_07_51a0
	ld hl, wD186
	add hl, bc
	ld [hl], $01
	xor a
	ld [wC168], a
	ld [wC36A], a
	ld a, $25
	ldh [hGameState], a
	ret
Jump_07_51a0:
	ldh a, [hFrameCounter]
	bit 0, a
	jp nz, Jump_07_51f2
	ld hl, wD14A
	add hl, bc
	ld a, [hl]
	and a
	jr nz, Jump_07_51d4
Jump_07_51af:
	ld hl, wD069
	add hl, bc
	ld a, [hl]
	add a, $01
	bit 7, a
	jr nz, Jump_07_51d2
	cp $07
	jr c, Jump_07_51d2
	ld hl, wD14A
	add hl, bc
	ld a, [hl]
	xor $01
	ld [hl], a
	ld hl, wD13B
	add hl, bc
	ld a, [hl]
	ld hl, wD03C
	add hl, bc
	ld [hl], a
	jr Jump_07_51d4
Jump_07_51d2:
	jr Jump_07_51ed
Jump_07_51d4:
	ld hl, wD069
	add hl, bc
	ld a, [hl]
	add a, $ff
	bit 7, a
	jr z, Jump_07_51ed
	cp $fa
	jr nc, Jump_07_51ed
	ld hl, wD14A
	add hl, bc
	ld a, [hl]
	xor $01
	ld [hl], a
	jr Jump_07_51af
Jump_07_51ed:
	ld hl, wD069
	add hl, bc
	ld [hl], a
Jump_07_51f2:
	ld a, [wC3B4]
	ldh [hFF97], a
	ld a, [wC3B5]
	ldh [hFF98], a
	ld hl, wD0F0
	add hl, bc
	ld e, [hl]
	push hl
	ld hl, wD0FF
	add hl, bc
	ld d, [hl]
	inc de
	ld [hl], d
	pop hl
	ld [hl], e
	ld hl, wC3B2
	ld a, [wC3AC]
	sub [hl]
	ldh [hFF99], a
	inc hl
	ld a, [wC3AD]
	sbc a, [hl]
	ldh [hFF9A], a
	cp d
	jr z, Jump_07_5222
	jr c, Jump_07_5229
	jr Jump_07_523a
Jump_07_5222:
	ldh a, [hFF99]
	cp e
	jr c, Jump_07_5229
	jr Jump_07_523a
Jump_07_5229:
	ld a, [wC3E6]
	and a
	jr nz, Jump_07_523f
	ld a, $01
	ld [wC3E6], a
	ld a, $73
	ldh [hFFF2], a
	jr Jump_07_523f
Jump_07_523a:
	call Call_07_5292
	jr nc, Jump_07_526c
Jump_07_523f:
	ld hl, wC3B3
	ld a, [wC3B2]
	or [hl]
	and a
	jr nz, Jump_07_5254
	ld hl, hFF98
	ldh a, [hFF97]
	or [hl]
	and a
	jr nz, Jump_07_526c
	jr Jump_07_5260
Jump_07_5254:
	ld a, [wC3B2]
	sub $01
	ld [wC3B2], a
	ld a, [hl]
	sbc a, $00
	ld [hl], a
Jump_07_5260:
	ldh a, [hFF97]
	add a, $01
	ldh [hFF97], a
	ldh a, [hFF98]
	adc a, $00
	ldh [hFF98], a
Jump_07_526c:
	ld hl, wD02D
	add hl, bc
	push hl
	ld hl, wD01E
	add hl, bc
	ldh a, [hFF97]
	add a, [hl]
	ld [hl], a
	pop hl
	ldh a, [hFF98]
	adc a, [hl]
	ld [hl], a
	call Call_1a79
	ld hl, wD01E
	add hl, bc
	ld a, [hl]
	ld [wC3B0], a
	ld hl, wD02D
	add hl, bc
	ld a, [hl]
	ld [wC3B1], a
	ret

Call_07_5292:
	ld hl, wD01E
	add hl, bc
	ld e, [hl]
	ld hl, wD02D
	add hl, bc
	ld d, [hl]
	ld a, $10
	add a, e
	ld e, a
	ld a, $00
	adc a, d
	ld d, a
	ld hl, hFFB8
	ld a, e
	sub [hl]
	ld e, a
	ld hl, hFFB9
	ld a, d
	sbc a, [hl]
	bit 7, a
	jr z, Jump_07_52b5
	scf
	ret
Jump_07_52b5:
	scf
	ccf
	ret

Call_07_52b8:
	ld a, [wC3A2]
	bit 0, a
	ret nz
	ld hl, wD0B4
	add hl, bc
	ld e, [hl]
	ld hl, wD0C3
	add hl, bc
	ld d, [hl]
	dec de
	ld [hl], d
	ld hl, wD0B4
	add hl, bc
	ld [hl], e
	ld a, d
	and a
	jr nz, Jump_07_52e2
	ld a, e
	cp $40
	jr nz, Jump_07_52e2
	ld a, [wC375]
	and a
	jr nz, Jump_07_52e2
	ld a, $73
	ldh [hFFF2], a
Jump_07_52e2:
	bit 7, d
	jr z, Jump_07_5303
	ld hl, wD0B4
	add hl, bc
	ld [hl], $f0
	ld hl, wD0C3
	add hl, bc
	ld [hl], $00
	ld a, [wC375]
	and a
	jr nz, Jump_07_5303
	ld a, $60
	ldh [hFFF2], a
	ld a, $01
	ldh [hFF9B], a
	call Call_07_4026
Jump_07_5303:
	ret
Jump_07_5304:
	ld hl, wD177
	add hl, bc
	ld [hl], $01
Jump_07_530a:
	ret

Call_07_530b:
	ld hl, wD195
	add hl, bc
	ld e, [hl]
	sla e
	sla e
	ld d, $00
	push de
	ld hl, wD177
	add hl, bc
	ld a, [hl]
	sla a
	sla a
	sla a
	ld l, a
	ld h, $00
	ld de, Data_07_511b
	add hl, de
	pop de
	add hl, de
	call Call_27bd
	ret

Call_07_532f:
	ld a, [wC36B]
	push af
	and $03
	ld e, a
	pop af
	and $f0
	swap a
	sla a
	sla a
	add a, e
	sla a
	ld e, a
	ld d, $00
	ld hl, wC3B6
	add hl, de
	ld a, [hli]
	sub $20
	ldh [hFF97], a
	ld a, [hl]
	sbc a, $00
	ldh [hFF98], a
	ld hl, wC3C6
	add hl, de
	ld a, [hli]
	ldh [hFF99], a
	ld [wC3AC], a
	ld a, [hl]
	ldh [hFF9A], a
	ld [wC3AD], a
	ld de, $0000
Jump_07_5366:
	ld hl, hFF99
	ldh a, [hFF97]
	sub [hl]
	ld hl, hFF9A
	ldh a, [hFF98]
	sbc a, [hl]
	bit 7, a
	jr nz, Jump_07_5389
	inc de
	ld hl, hFF99
	ldh a, [hFF97]
	sub [hl]
	ldh [hFF97], a
	ld hl, hFF9A
	ldh a, [hFF98]
	sbc a, [hl]
	ldh [hFF98], a
	jr Jump_07_5366
Jump_07_5389:
	ld a, e
	ld [wC3B4], a
	ld a, d
	ld [wC3B5], a
	ldh a, [hFF97]
	ld [wC3B2], a
	ldh a, [hFF98]
	ld [wC3B3], a
	ret

Call_07_539c:
	ld hl, $0000
	ld [hl], $0a
	ld de, $0324
Jump_07_53a4:
	ld hl, sA100
	add hl, de
	ld [hl], $00
	dec de
	ld a, e
	or d
	jr nz, Jump_07_53a4
	ld hl, sA100
	add hl, de
	ld [hl], $00
	ld hl, $0000
	ld [hl], $ff
	rst $18

Call_07_53bb:
	ld hl, $0000
	ld [hl], $0a
	ld a, $00
	ld [wC16B], a
	call Call_0ff6
	jr c, Jump_07_53d8
	ld e, $00
	ld hl, sA100
Jump_07_53cf:
	ld [hl], $00
	inc hl
	inc e
	ld a, e
	cp $40
	jr nz, Jump_07_53cf
Jump_07_53d8:
	ld a, $01
	ld [wC16B], a
	call Call_0ff6
	jr c, Jump_07_53f0
	ld e, $00
	ld hl, sA140
Jump_07_53e7:
	ld [hl], $00
	inc hl
	inc e
	ld a, e
	cp $40
	jr nz, Jump_07_53e7
Jump_07_53f0:
	ld a, $02
	ld [wC16B], a
	call Call_0ff6
	jr c, Jump_07_5408
	ld e, $00
	ld hl, sA180
Jump_07_53ff:
	ld [hl], $00
	inc hl
	inc e
	ld a, e
	cp $40
	jr nz, Jump_07_53ff
Jump_07_5408:
	ld a, $03
	ld [wC16B], a
	call Call_0ff6
	jr c, Jump_07_5420
	ld e, $00
	ld hl, sA1C0
Jump_07_5417:
	ld [hl], $00
	inc hl
	inc e
	ld a, e
	cp $40
	jr nz, Jump_07_5417
Jump_07_5420:
	call Call_07_57cd
	jp c, Jump_07_5434
	ld e, $00
	ld hl, sA370
Jump_07_542b:
	ld [hl], $00
	inc hl
	inc e
	ld a, e
	cp $52
	jr nz, Jump_07_542b
Jump_07_5434:
	ld hl, sA3F2
	ld a, $31
	call Call_1027
	ld hl, sA423
	ldh a, [hFF97]
	cp [hl]
	jr nz, Jump_07_5451
	inc hl
	ldh a, [hFF98]
	cp [hl]
	jr nz, Jump_07_5451
	ld a, [sA422]
	cp $01
	jr z, Jump_07_545f
Jump_07_5451:
	ld e, $00
	ld hl, sA3F2
Jump_07_5456:
	ld [hl], $00
	inc hl
	inc e
	ld a, e
	cp $33
	jr nz, Jump_07_5456
Jump_07_545f:
	call Call_07_58b4
	jr c, Jump_07_546e
	ld hl, sA200
	ld b, $ad
Jump_07_5469:
	xor a
	ld [hli], a
	dec b
	jr nz, Jump_07_5469
Jump_07_546e:
	call Call_07_5b61
	jr c, Jump_07_547d
	ld hl, sA2AD
	ld b, $c3
Jump_07_5478:
	xor a
	ld [hli], a
	dec b
	jr nz, Jump_07_5478
Jump_07_547d:
	ld hl, $0000
	ld [hl], $ff
	rst $18
Data_07_5483:
	db $05, $0a

Call_07_5485:
	ld hl, $0000
	ld [hl], $0a
	ld a, [wC16B]
	call Call_0ff6
	jr c, Jump_07_54fc
	xor a
	ld [wC163], a
	ld [wC162], a
	ld [wC166], a
	ld [wC169], a
	ld [wC16A], a
	ld [wC1EF], a
	ld [wC182], a
	ld [wC183], a
	ld [wC184], a
	ld [wC185], a
	ld [wC186], a
	ld [wC17A], a
	ld [wC17B], a
	ld [wC17C], a
	ld [wC1F2], a
	ld [wC1C5], a
	ld [wC1CE], a
	ld [wC287], a
	ld [wC288], a
	ld [wC289], a
	ld [wC28A], a
	ld [wC1A9], a
	ld [wC1AA], a
	ld [wC1AB], a
	ld [wC1AC], a
	ld [wC16F], a
	ld a, $d0
	ld [wC16D], a
	ld a, $07
	ld [wC16E], a
	ld a, [wC1B2]
	ld e, a
	ld d, $00
	ld hl, Data_07_5483
	add hl, de
	ld a, [hl]
	ld [wC17F], a
	jp Jump_07_557e
Jump_07_54fc:
	ld a, [wC16B]
	swap a
	sla a
	sla a
	ld e, a
	ld d, $00
	ld hl, sA100
	add hl, de
	ld a, [hl]
	ld [wC163], a
	ld [wC162], a
	ld hl, sA101
	add hl, de
	ld a, [hl]
	ld [wC166], a
	xor a
	ld [wC1C5], a
	ld [wC1CE], a
	xor a
	ld [wC17A], a
	ld [wC17B], a
	ld [wC17C], a
	ld [wC1F2], a
	ld hl, sA106
	add hl, de
	ld a, [hl]
	ld [wC17F], a
	ld hl, sA107
	add hl, de
	ld a, [hl]
	ld [wC169], a
	ld hl, sA108
	add hl, de
	ld a, [hl]
	ld [wC16A], a
	xor a
	ld [wC1EF], a
	ld [wC182], a
	ld [wC183], a
	ld [wC184], a
	ld [wC185], a
	ld [wC186], a
	ld hl, sA111
	add hl, de
	ld a, [hli]
	ld [wC1A9], a
	ld a, [hli]
	ld [wC1AA], a
	ld a, [hli]
	ld [wC1AB], a
	ld a, [hl]
	ld [wC1AC], a
	ld hl, sA115
	add hl, de
	ld a, [hli]
	ld [wC16D], a
	ld a, [hli]
	ld [wC16E], a
	ld a, [hli]
	ld [wC16F], a
Jump_07_557e:
	ld hl, $0000
	ld [hl], $ff
	rst $18

Call_07_5584:
	call Call_07_5588
	rst $18

Call_07_5588:
	ld a, [wC166]
	and a
	jr z, Jump_07_559b
	ld a, [wC16A]
	ld b, a
	ld a, [wC163]
	cp b
	jr c, Jump_07_559b
	ld [wC16A], a
Jump_07_559b:
	ld hl, $0000
	ld [hl], $0a
	ld a, [wC16B]
	swap a
	sla a
	sla a
	ld e, a
	ld d, $00
	ld hl, sA100
	add hl, de
	ld a, [wC163]
	ld [hl], a
	ld hl, sA101
	add hl, de
	ld a, [wC166]
	ld [hl], a
	ld hl, sA10F
	add hl, de
	ld a, [wC1C5]
	ld [hl], a
	ld hl, sA110
	add hl, de
	ld a, [wC1CE]
	ld [hl], a
	ld hl, sA102
	add hl, de
	ld a, [wC17A]
	ld [hl], a
	ld hl, sA103
	add hl, de
	ld a, [wC17B]
	ld [hl], a
	ld hl, sA104
	add hl, de
	ld a, [wC17C]
	ld [hl], a
	ld hl, sA105
	add hl, de
	ld a, [wC1F2]
	ld [hl], a
	ld hl, sA106
	add hl, de
	ld a, [wC17F]
	ld [hl], a
	ld hl, sA107
	add hl, de
	ld a, [wC169]
	ld [hl], a
	ld hl, sA108
	add hl, de
	ld a, [wC16A]
	ld [hl], a
	ld hl, sA109
	add hl, de
	ld a, [wC1EF]
	ld [hl], a
	ld hl, sA10A
	add hl, de
	ld a, [wC182]
	ld [hl], a
	ld hl, sA10B
	add hl, de
	ld a, [wC183]
	ld [hli], a
	ld a, [wC184]
	ld [hli], a
	ld a, [wC185]
	ld [hli], a
	ld a, [wC186]
	ld [hl], a
	ld hl, sA111
	add hl, de
	ld a, [wC1A9]
	ld [hli], a
	ld a, [wC1AA]
	ld [hli], a
	ld a, [wC1AB]
	ld [hli], a
	ld a, [wC1AC]
	ld [hl], a
	ld hl, sA115
	add hl, de
	ld a, [wC16D]
	ld [hli], a
	ld a, [wC16E]
	ld [hli], a
	ld a, [wC16F]
	ld [hl], a
	ld hl, sA118
	add hl, de
	ld [hl], $01
	ld hl, sA100
	add hl, de
	call Call_1025
	ld hl, sA119
	add hl, de
	ldh a, [hFF97]
	ld [hli], a
	ldh a, [hFF98]
	ld [hl], a
	ld hl, $0000
	ld [hl], $ff
	ret

Call_07_5669:
	ld hl, $0000
	ld [hl], $0a
	ld a, [wC16B]
	swap a
	sla a
	sla a
	ld e, a
	ld d, $00
	ld hl, sA115
	add hl, de
	ld a, [wC16D]
	ld [hli], a
	ld a, [wC16E]
	ld [hli], a
	ld a, [wC16F]
	ld [hl], a
	ld hl, sA100
	add hl, de
	call Call_1025
	ld hl, sA119
	add hl, de
	ldh a, [hFF97]
	ld [hli], a
	ldh a, [hFF98]
	ld [hl], a
	ld hl, $0000
	ld [hl], $ff
	rst $18
Data_07_56a1:
	db $07, $bf, $07, $0f, $07, $c5, $04, $15, $07, $c1, $09, $0d
	ds 44, $00

Call_07_56d9:
	ld hl, $0000
	ld [hl], $0a
	call Call_07_57cd
	jp c, Jump_07_575d
	xor a
	ld [wC18E], a
	ld [wC18F], a
	ld [wC190], a
	ld [wC191], a
	ld [wC1A1], a
	ld [wC1A2], a
	ld [wC1A3], a
	ld [wC192], a
	ld [wC42D], a
	ld [wC42E], a
	ld [wC42F], a
	ld [wC430], a
	ld [wC4FB], a
	ld [wC429], a
	ld [wC42A], a
	ld [wC42B], a
	ld [wC42C], a
	ld a, $00
	and a
	jr z, Jump_07_5731
	ld a, $ff
	ld [wC429], a
	ld a, $ff
	ld [wC42A], a
	ld a, $ff
	ld [wC42B], a
	ld a, $fe
	ld [wC42C], a
Jump_07_5731:
	ld hl, Data_07_56a1
	ld de, wC439
	ld c, $38
Jump_07_5739:
	ld a, [hli]
	ld [de], a
	inc de
	dec c
	jr nz, Jump_07_5739
	ld hl, wD960
	ld c, $09
	xor a
Jump_07_5745:
	ld [hli], a
	dec c
	jr nz, Jump_07_5745
	ld [hli], a
	ld [hli], a
	ld [hli], a
	ld [hli], a
	ld [hli], a
	ld [hli], a
	ld hl, wD960
	ld [hl], $00
	inc hl
	ld [hl], $01
	inc hl
	ld [hl], $05
	jp Jump_07_57f4
Jump_07_575d:
	ld hl, sA370
	ld a, [hli]
	ld [wC18E], a
	ld a, [hli]
	ld [wC18F], a
	ld a, [hli]
	ld [wC190], a
	ld a, [hli]
	ld [wC191], a
	ld a, [hli]
	ld [wC1A1], a
	ld a, [hli]
	ld [wC1A2], a
	ld a, [hl]
	ld [wC1A3], a
	ld a, [sA37B]
	ld [wC192], a
	ld a, [sA3BF]
	ld [wC4FB], a
	ld hl, sA37C
	ld a, [hli]
	ld [wC429], a
	ld a, [hli]
	ld [wC42A], a
	ld a, [hli]
	ld [wC42B], a
	ld a, [hli]
	ld [wC42C], a
	ld a, [hli]
	ld [wC42D], a
	ld a, [hli]
	ld [wC42E], a
	ld a, [hli]
	ld [wC42F], a
	ld a, [hl]
	ld [wC430], a
	ld hl, sA384
	ld de, wC439
	ld c, $38
Jump_07_57b3:
	ld a, [hli]
	ld [de], a
	inc de
	dec c
	jr nz, Jump_07_57b3
	ld hl, sB6B7
	ld de, wD960
	ld c, $0e
Jump_07_57c1:
	ld a, [hli]
	ld [de], a
	inc de
	dec c
	jr nz, Jump_07_57c1
	ld hl, $0000
	ld [hl], $ff
	rst $18

Call_07_57cd:
	ld hl, sA370
	ld a, $50
	call Call_1027
	ld hl, sA3C0
	ldh a, [hFF97]
	cp [hl]
	jr nz, Jump_07_57ec
	inc hl
	ldh a, [hFF98]
	cp [hl]
	jr nz, Jump_07_57ec
	ld a, [sA3BE]
	cp $01
	jr nz, Jump_07_57ec
	scf
	ret
Jump_07_57ec:
	scf
	ccf
	ret

Call_07_57ef:
	ld hl, $0000
	ld [hl], $0a
Jump_07_57f4:
	ld hl, sA370
	ld a, [wC18E]
	ld [hli], a
	ld a, [wC18F]
	ld [hli], a
	ld a, [wC190]
	ld [hli], a
	ld a, [wC191]
	ld [hli], a
	ld a, [wC1A1]
	ld [hli], a
	ld a, [wC1A2]
	ld [hli], a
	ld a, [wC1A3]
	ld [hl], a
	ld a, [wC192]
	ld [sA37B], a
	ld a, [wC4FB]
	ld [sA3BF], a
	ld hl, sA37C
	ld a, [wC429]
	ld [hli], a
	ld a, [wC42A]
	ld [hli], a
	ld a, [wC42B]
	ld [hli], a
	ld a, [wC42C]
	ld [hli], a
	ld a, [wC42D]
	ld [hli], a
	ld a, [wC42E]
	ld [hli], a
	ld a, [wC42F]
	ld [hli], a
	ld a, [wC430]
	ld [hl], a
	ld hl, sA384
	ld de, wC439
	ld c, $38
Jump_07_584a:
	ld a, [de]
	ld [hli], a
	inc de
	dec c
	jr nz, Jump_07_584a
	ld hl, sB6B7
	ld de, wD960
	ld c, $0e
Jump_07_5858:
	ld a, [de]
	ld [hli], a
	inc de
	dec c
	jr nz, Jump_07_5858
	call Call_07_5875
	ld hl, $0000
	ld [hl], $ff
	rst $18

Func_07_5867:
	ld hl, $0000
	ld [hl], $0a
	call Call_07_5875
	ld hl, $0000
	ld [hl], $ff
	rst $18

Call_07_5875:
	ld hl, sA3BE
	ld [hl], $01
	ld a, $50
	ld hl, sA370
	call Call_1027
	ld hl, sA3C0
	ldh a, [hFF97]
	ld [hli], a
	ldh a, [hFF98]
	ld [hl], a
	ret

Call_07_588c:
	ld hl, $0000
	ld [hl], $0a
	call Call_07_58b4
	jr c, Jump_07_5899
	call Call_07_5997
Jump_07_5899:
	ld a, $07
	ldh [rSVBK], a
	ld hl, wD800
	ld de, sA200
	ld b, $aa
Jump_07_58a5:
	ld a, [de]
	ld [hli], a
	inc de
	dec b
	jr nz, Jump_07_58a5
	xor a
	ldh [rSVBK], a
	ld hl, $0000
	ld [hl], $ff
	rst $18

Call_07_58b4:
	call Call_07_58d1
	ld a, [sA2AA]
	cp $01
	jr nz, Jump_07_58ce
	ldh a, [hFF97]
	ld hl, sA2AB
	cp [hl]
	jr nz, Jump_07_58ce
	inc hl
	ldh a, [hFF98]
	cp [hl]
	jr nz, Jump_07_58ce
	scf
	ret
Jump_07_58ce:
	scf
	ccf
	ret

Call_07_58d1:
	ld a, $ab
	ld b, a
	ld hl, sA200
	ld a, $00
	ldh [hFF97], a
	ldh [hFF98], a
Jump_07_58dd:
	ldh a, [hFF97]
	add a, [hl]
	ldh [hFF97], a
	ldh a, [hFF98]
	adc a, $00
	ldh [hFF98], a
	inc hl
	dec b
	jr nz, Jump_07_58dd
	ret
Data_07_58ed:
	db $06, $e5, $06, $ee, $06, $e2, $06, $e0, $06, $e2, $06, $f4, $04, $e9, $04, $de
	db $04, $da, $04, $dc, $04, $e1, $04, $f4, $05, $e6, $05, $da, $05, $eb, $05, $e2
	db $05, $e8, $05, $f4, $07, $db, $07, $e8, $07, $f0, $07, $ec, $07, $de, $07, $eb
	db $04, $db, $04, $e8, $04, $e8, $04, $f4, $04, $f4, $04, $f4, $06, $f2, $06, $e8
	db $06, $ec, $06, $e1, $06, $e2, $04, $f4, $04, $e5, $04, $da, $04, $e4, $04, $e2
	db $04, $ed, $04, $ee, $06, $ed, $06, $eb, $06, $e8, $06, $e8, $06, $e9, $06, $da
	db $05, $ed, $05, $e8, $05, $da, $05, $dd, $04, $f4, $04, $f4, $04, $e0, $04, $e8
	db $04, $e8, $04, $e6, $04, $db, $04, $da, $30, $75, $00, $a8, $61, $00, $20, $4e
	db $00, $98, $3a, $00, $10, $27, $00, $40, $1f, $00, $58, $1b, $00, $88, $13, $00
	db $a0, $0f, $00, $b8, $0b, $00, $13, $0f, $0b, $08, $05, $04, $03, $02, $02, $01
	db $00, $00, $00, $00, $00, $00, $00, $00, $00, $00

Call_07_5997:
	ld de, Data_07_58ed
	ld hl, sA200
	ld b, $aa
Jump_07_599f:
	ld a, [de]
	ld [hli], a
	inc de
	dec b
	jr nz, Jump_07_599f
	ld a, $00
	and a
	jr z, Jump_07_59d8
	ld hl, sA201
	ld [hl], $ef
	inc hl
	inc hl
	ld a, $44
	and $f0
	swap a
	add a, $d0
	ld [hli], a
	inc hl
	ld a, $44
	and $0f
	add a, $d0
	ld [hli], a
	inc hl
	ld a, $21
	and $f0
	swap a
	add a, $d0
	ld [hli], a
	inc hl
	ld a, $21
	and $0f
	add a, $d0
	ld [hli], a
	inc hl
	ld a, $f4
	ld [hl], a
Jump_07_59d8:
	ld a, $01
	ld [sA2AA], a
	call Call_07_58d1
	ld hl, sA2AB
	ldh a, [hFF97]
	ld [hli], a
	ldh a, [hFF98]
	ld [hl], a
	ret

Call_07_59ea:
	ld hl, $0000
	ld [hl], $0a
	ld a, $07
	ldh [rSVBK], a
	ld hl, wD800
	ld de, sA200
	ld b, $aa
Jump_07_59fb:
	ld a, [hli]
	ld [de], a
	inc de
	dec b
	jr nz, Jump_07_59fb
	jp Jump_07_5afb

Call_07_5a04:
	ld hl, $0000
	ld [hl], $0a
	ld de, wC291
	ld a, [wC356]
	sla a
	sla a
	ld c, a
	sla a
	add a, c
	ld c, a
	ld b, $00
	ld hl, sA200
	add hl, bc
	ld b, $0c
Jump_07_5a20:
	ld a, [de]
	ld [hli], a
	inc de
	dec b
	jr nz, Jump_07_5a20
	ld de, wC17A
	ld a, [wC356]
	ld c, a
	sla a
	add a, c
	ld c, a
	ld b, $00
	ld hl, sA278
	add hl, bc
	ld b, $03
Jump_07_5a39:
	ld a, [de]
	ld [hli], a
	inc de
	dec b
	jr nz, Jump_07_5a39
	ld a, [wC356]
	ld c, a
	ld b, $00
	ld hl, sA296
	add hl, bc
	ld a, [wC163]
	ld [hl], a
	ld a, [wC356]
	ld c, a
	ld b, $00
	ld hl, sA2A0
	add hl, bc
	ld a, [wC166]
	ld [hl], a
	ld a, $07
	ldh [rSVBK], a
	ld a, [wC356]
	sla a
	sla a
	ld c, a
	sla a
	add a, c
	ld c, a
	ld b, $00
	ld hl, wD800
	add hl, bc
	ld e, l
	ld d, h
	ld a, c
	add a, $0c
	ld c, a
	ld hl, sA200
	add hl, bc
	ld a, [wC356]
	ld c, a
Jump_07_5a7f:
	ld a, c
	cp $09
	jr nc, Jump_07_5a8f
	ld b, $0c
Jump_07_5a86:
	ld a, [de]
	ld [hli], a
	inc de
	dec b
	jr nz, Jump_07_5a86
	inc c
	jr Jump_07_5a7f
Jump_07_5a8f:
	ld a, [wC356]
	ld c, a
	sla a
	add a, c
	ld c, a
	ld b, $00
	ld hl, wD878
	add hl, bc
	ld e, l
	ld d, h
	ld a, c
	add a, $03
	ld c, a
	ld hl, sA278
	add hl, bc
	ld a, [wC356]
	ld c, a
Jump_07_5aab:
	ld a, c
	cp $09
	jr nc, Jump_07_5abb
	ld b, $03
Jump_07_5ab2:
	ld a, [de]
	ld [hli], a
	inc de
	dec b
	jr nz, Jump_07_5ab2
	inc c
	jr Jump_07_5aab
Jump_07_5abb:
	ld a, [wC356]
	ld c, a
	ld b, $00
	ld hl, wD896
	add hl, bc
	ld e, l
	ld d, h
	inc c
	ld hl, sA296
	add hl, bc
	ld a, [wC356]
	ld c, a
Jump_07_5ad0:
	ld a, c
	cp $09
	jr nc, Jump_07_5adb
	ld a, [de]
	ld [hli], a
	inc de
	inc c
	jr Jump_07_5ad0
Jump_07_5adb:
	ld a, [wC356]
	ld c, a
	ld b, $00
	ld hl, wD8A0
	add hl, bc
	ld e, l
	ld d, h
	inc c
	ld hl, sA2A0
	add hl, bc
	ld a, [wC356]
	ld c, a
Jump_07_5af0:
	ld a, c
	cp $09
	jr nc, Jump_07_5afb
	ld a, [de]
	ld [hli], a
	inc de
	inc c
	jr Jump_07_5af0
Jump_07_5afb:
	call Call_07_58d1
	ld hl, sA2AB
	ldh a, [hFF97]
	ld [hli], a
	ldh a, [hFF98]
	ld [hl], a
	xor a
	ldh [rSVBK], a
	ld hl, $0000
	ld [hl], $ff
	rst $18

Call_07_5b10:
	ld hl, $0000
	ld [hl], $0a
	call Call_07_5b61
	jr c, Jump_07_5b1d
	call Call_07_5b9b
Jump_07_5b1d:
	ld a, [wC163]
	ld e, a
	ld d, $00
	ld hl, sA30D
	add hl, de
	ld a, [hl]
	cp $05
	jr c, Jump_07_5b2e
	ld a, $05
Jump_07_5b2e:
	ld [wC189], a
	ld hl, sA32D
	add hl, de
	ld a, [hl]
	ld [wC194], a
	ld hl, sA34D
	add hl, de
	ld a, [hl]
	ld [wC18D], a
	ld a, [wC163]
	ld e, a
	sla a
	add a, e
	ld e, a
	ld d, $00
	ld hl, sA2AD
	add hl, de
	ld a, [hli]
	ld [wC18A], a
	ld a, [hli]
	ld [wC18B], a
	ld a, [hl]
	ld [wC18C], a
	ld hl, $0000
	ld [hl], $ff
	rst $18

Call_07_5b61:
	call Call_07_5b7f
	ld hl, sA36D
	ld a, [hl]
	cp $01
	jr nz, Jump_07_5b7c
	ld hl, sA36E
	ldh a, [hFF97]
	cp [hl]
	jr nz, Jump_07_5b7c
	inc hl
	ldh a, [hFF98]
	cp [hl]
	jr nz, Jump_07_5b7c
	scf
	ret
Jump_07_5b7c:
	scf
	ccf
	ret

Call_07_5b7f:
	ld a, $c1
	ld b, a
	ld hl, sA2AD
	ld a, $00
	ldh [hFF97], a
	ldh [hFF98], a
Jump_07_5b8b:
	ldh a, [hFF97]
	add a, [hl]
	ldh [hFF97], a
	ldh a, [hFF98]
	adc a, $00
	ldh [hFF98], a
	inc hl
	dec b
	jr nz, Jump_07_5b8b
	ret

Call_07_5b9b:
	ld hl, sA2AD
	ld b, $c0
Jump_07_5ba0:
	xor a
	ld [hli], a
	dec b
	jr nz, Jump_07_5ba0
	ld hl, sA36D
	ld [hl], $01
	call Call_07_5b7f
	ld hl, sA36E
	ldh a, [hFF97]
	ld [hli], a
	ldh a, [hFF98]
	ld [hl], a
	ret

Call_07_5bb7:
	ld a, [wC194]
	ld b, a
	ld a, [wC193]
	or b
	ld [wC194], a
	ld hl, $0000
	ld [hl], $0a
	ld a, [wC163]
	ld e, a
	ld d, $00
	ld hl, sA30D
	add hl, de
	ld a, [wC189]
	ld [hl], a
	ld hl, sA32D
	add hl, de
	ld a, [wC194]
	ld [hl], a
	ld hl, sA34D
	add hl, de
	ld a, [wC18D]
	ld [hl], a
	ld a, [wC163]
	ld e, a
	sla a
	add a, e
	ld e, a
	ld d, $00
	ld hl, sA2AD
	add hl, de
	ld a, [wC18A]
	ld [hli], a
	ld a, [wC18B]
	ld [hli], a
	ld a, [wC18C]
	ld [hl], a
	ld hl, sA36D
	ld [hl], $01
	call Call_07_5b7f
	ld hl, sA36E
	ldh a, [hFF97]
	ld [hli], a
	ldh a, [hFF98]
	ld [hl], a
	ld hl, $0000
	ld [hl], $ff
	rst $18
Data_07_5c16:
	db $39, $12, $39, $0f, $19, $0f, $c4, $0d, $59, $0f, $89, $0f, $59, $0f, $cc, $0e
Data_07_5c26:
	db $9a, $0c, $ce, $0b, $a8, $0b, $93, $0d, $2a, $0d, $80, $0d, $01, $0d, $11, $0e

Call_07_5c36:
	ld hl, $0000
	ld [hl], $0a
	ld hl, sA3F2
	ld a, $31
	call Call_1027
	ld hl, sA423
	ldh a, [hFF97]
	cp [hl]
	jr nz, Jump_07_5c58
	inc hl
	ldh a, [hFF98]
	cp [hl]
	jr nz, Jump_07_5c58
	ld a, [sA422]
	cp $01
	jr z, Jump_07_5c8f
Jump_07_5c58:
	ld de, $0000
Jump_07_5c5b:
	ld hl, Data_07_5c16
	add hl, de
	ld a, [hl]
	ld hl, wC3B6
	add hl, de
	ld [hl], a
	inc e
	ld a, e
	cp $10
	jr nz, Jump_07_5c5b
	ld de, $0000
Jump_07_5c6e:
	ld hl, Data_07_5c26
	add hl, de
	ld a, [hl]
	ld hl, wC3C6
	add hl, de
	ld [hl], a
	inc e
	ld a, e
	cp $10
	jr nz, Jump_07_5c6e
	ld de, $0000
Jump_07_5c81:
	xor a
	ld hl, wC3D6
	add hl, de
	ld [hl], a
	inc e
	ld a, e
	cp $10
	jr nz, Jump_07_5c81
	jr Jump_07_5cc8
Jump_07_5c8f:
	ld de, $0000
Jump_07_5c92:
	ld hl, sA3F2
	add hl, de
	ld a, [hl]
	ld hl, wC3B6
	add hl, de
	ld [hl], a
	inc e
	ld a, e
	cp $10
	jr nz, Jump_07_5c92
	ld de, $0000
Jump_07_5ca5:
	ld hl, sA402
	add hl, de
	ld a, [hl]
	ld hl, wC3C6
	add hl, de
	ld [hl], a
	inc e
	ld a, e
	cp $10
	jr nz, Jump_07_5ca5
	ld de, $0000
Jump_07_5cb8:
	ld hl, sA412
	add hl, de
	ld a, [hl]
	ld hl, wC3D6
	add hl, de
	ld [hl], a
	inc e
	ld a, e
	cp $10
	jr nz, Jump_07_5cb8
Jump_07_5cc8:
	ld hl, $0000
	ld [hl], $ff
	ret

Call_07_5cce:
	ld a, [wC36B]
	and $03
	ld e, a
	ld a, [wC36B]
	and $10
	srl a
	srl a
	add a, e
	sla a
	ld e, a
	ld d, $00
	ld hl, Data_07_5c16
	add hl, de
	ld a, [hli]
	ld b, [hl]
	ld hl, wC3B6
	add hl, de
	ld [hli], a
	ld [hl], b
	ld hl, Data_07_5c26
	add hl, de
	ld a, [hli]
	ld b, [hl]
	ld hl, wC3C6
	add hl, de
	ld [hli], a
	ld [hl], b
	ld hl, wC3D6
	add hl, de
	xor a
	ld [hli], a
	ld [hl], a
	call Call_07_5d36
	rst $18

Call_07_5d06:
	ld a, [wC36B]
	push af
	and $03
	ld e, a
	pop af
	and $f0
	swap a
	sla a
	sla a
	add a, e
	sla a
	ld e, a
	ld d, $00
	ld hl, wC3B6
	add hl, de
	ldh a, [hFFA7]
	ld [hli], a
	ldh a, [hFFA8]
	ld [hl], a
	ld hl, wC3C6
	add hl, de
	ld a, [wC3AE]
	ld [hli], a
	ld a, [wC3AF]
	ld [hl], a
	call Call_07_5d36
	rst $18

Call_07_5d36:
	ld hl, $0000
	ld [hl], $0a
	ld de, $0000
Jump_07_5d3e:
	ld hl, wC3B6
	add hl, de
	ld a, [hl]
	ld hl, sA3F2
	add hl, de
	ld [hl], a
	inc e
	ld a, e
	cp $10
	jr nz, Jump_07_5d3e
	ld de, $0000
Jump_07_5d51:
	ld hl, wC3C6
	add hl, de
	ld a, [hl]
	ld hl, sA402
	add hl, de
	ld [hl], a
	inc e
	ld a, e
	cp $10
	jr nz, Jump_07_5d51
	ld de, $0000
Jump_07_5d64:
	ld hl, wC3D6
	add hl, de
	ld a, [hl]
	ld hl, sA412
	add hl, de
	ld [hl], a
	inc e
	ld a, e
	cp $10
	jr nz, Jump_07_5d64
	ld hl, sA422
	ld [hl], $01
	ld hl, sA3F2
	ld a, $31
	call Call_1027
	ld hl, sA423
	ldh a, [hFF97]
	ld [hli], a
	ldh a, [hFF98]
	ld [hl], a
	ld hl, $0000
	ld [hl], $ff
	ret

Call_07_5d90:
	ld hl, $0000
	ld [hl], $0a
	ld a, [wD900]
	cp $03
	jr c, Jump_07_5db7
	sub $03
	ld c, a
	sla a
	add a, c
	sla a
	sla a
	add a, c
	sla a
	add a, c
	sla a
	sla a
	ld c, a
	ld b, $00
	ld hl, sADD9
	add hl, bc
	jr Jump_07_5ded
Jump_07_5db7:
	ld b, $00
	ld a, [wD90F]
	ld e, a
	sla a
	rl b
	add a, e
	ld c, a
	ld a, b
	adc a, $00
	ld b, a
	sla c
	rl b
	sla c
	rl b
	ld a, c
	add a, e
	ld c, a
	ld a, b
	adc a, $00
	ld b, a
	sla c
	rl b
	ld a, c
	add a, e
	ld c, a
	ld a, b
	adc a, $00
	ld b, a
	sla c
	rl b
	sla c
	rl b
	ld hl, sA425
	add hl, bc
Jump_07_5ded:
	ld de, wC471
	ld bc, $006c
	call Call_1441
	ld hl, $0000
	ld [hl], $ff
	rst $18

Call_07_5dfc:
	ld hl, $0000
	ld [hl], $0a
	ld a, [wD900]
	cp $03
	jr c, Jump_07_5e24
	sub $03
	ld c, a
	sla a
	add a, c
	sla a
	sla a
	add a, c
	sla a
	add a, c
	sla a
	sla a
	add a, $d9
	ld e, a
	ld a, $ad
	adc a, $00
	ld d, a
	jr Jump_07_5e5e
Jump_07_5e24:
	ld b, $00
	ld a, [wD90F]
	ld e, a
	sla a
	rl b
	add a, e
	ld c, a
	ld a, b
	adc a, $00
	ld b, a
	sla c
	rl b
	sla c
	rl b
	ld a, c
	add a, e
	ld c, a
	ld a, b
	adc a, $00
	ld b, a
	sla c
	rl b
	ld a, c
	add a, e
	ld c, a
	ld a, b
	adc a, $00
	ld b, a
	sla c
	rl b
	sla c
	rl b
	ld a, c
	add a, $25
	ld e, a
	ld a, $a4
	adc a, b
	ld d, a
Jump_07_5e5e:
	ld hl, wC471
	ld bc, $006c
	call Call_1441
	ld hl, $0000
	ld [hl], $ff
	rst $18

Call_07_5e6d:
	ld hl, $0000
	ld [hl], $0a
	ld b, $00
	ld a, [wD928]
	ld e, a
	sla a
	rl b
	add a, e
	ld c, a
	ld a, b
	adc a, $00
	ld b, a
	sla c
	rl b
	sla c
	rl b
	ld a, c
	add a, e
	ld c, a
	ld a, b
	adc a, $00
	ld b, a
	sla c
	rl b
	ld a, c
	add a, e
	ld c, a
	ld a, b
	adc a, $00
	ld b, a
	sla c
	rl b
	sla c
	rl b
	ld hl, sB0CD
	add hl, bc
	ld de, wC471
	ld bc, $006c
	call Call_1441
	ld hl, $0000
	ld [hl], $ff
	rst $18

Call_07_5eb7:
	ld hl, $0000
	ld [hl], $0a
	ld b, $00
	ld a, [wD928]
	ld e, a
	sla a
	rl b
	add a, e
	ld c, a
	ld a, b
	adc a, $00
	ld b, a
	sla c
	rl b
	sla c
	rl b
	ld a, c
	add a, e
	ld c, a
	ld a, b
	adc a, $00
	ld b, a
	sla c
	rl b
	ld a, c
	add a, e
	ld c, a
	ld a, b
	adc a, $00
	ld b, a
	sla c
	rl b
	sla c
	rl b
	ld a, c
	add a, $cd
	ld e, a
	ld a, $b0
	adc a, b
	ld d, a
	ld hl, wC471
	ld bc, $006c
	call Call_1441
	ld hl, $0000
	ld [hl], $ff
	rst $18
Data_07_5f05:
	db $1d, $af, $1d, $af, $1d, $af, $89, $af, $89, $af, $f5, $af, $f5, $af, $61, $b0

Call_07_5f15:
	ld a, $0a
	ld [$0000], a
	ld b, $00
	ld a, [wC500]
	sla a
	ld c, a
	ld hl, Data_07_5f05
	add hl, bc
	ld a, [hli]
	ld h, [hl]
	ld l, a
	ld bc, $006c
	ld de, wC471
	call Call_1441
	ld a, $ff
	ld [$0000], a
	rst $18

Call_07_5f38:
	ld a, $0a
	ld [$0000], a
	ld b, $00
	ld a, [wC500]
	sla a
	ld c, a
	ld hl, Data_07_5f05
	add hl, bc
	ld a, [hli]
	ld e, a
	ld d, [hl]
	ld bc, $006c
	ld hl, wC471
	call Call_1441
	ld hl, $0000
	ld [hl], $ff
	rst $18
	ds 8357, $00
