; Disassembled from Super Mario Bros. Deluxe (USA, Europe)
SECTION "ROM Bank $11", ROMX[$4000], BANK[$11]


Call_11_4000:
	sbc a, d
	and [hl]
	add hl, bc
	nop
	call c, $e800
	nop
	rst $20
	db $00, $ed, $00, $e2, $00, $e7, $00, $ee, $00, $de, $00, $cc, $9a, $e9, $03, $00
	db $f2, $00, $de, $00, $ec, $9b, $29, $02, $00, $e7, $00, $e8, $00

Call_11_4026:
	ld a, [wC362]
	and a
	jr z, Jump_11_4032
	ld a, $01
	ld [wC1B1], a
	ret
Jump_11_4032:
	call DisableLCD
	ld a, $00
	ldh [rIE], a
	ld a, $01
	ld b, $11
	call Call_39f5
	call Call_128d
	ld a, $00
	ldh [hFFB6], a
	ld [wC168], a
	ld [wC35B], a
	ldh [hFFB8], a
	ldh [hFFB9], a
	ldh [hFFBB], a
	ld a, $70
	ldh [hFFBA], a
	ld a, $00
	ld hl, wDF80
	ld [hli], a
	ld [hl], a
	inc a
	ldh [hFFC0], a
	ld a, $0a
	ld [wC171], a
	ld a, $11
	call Call_1480
	ld a, $01
	ldh [rIE], a
	ld a, $87
	ldh [rLCDC], a
	ld hl, hGameState
	inc [hl]
	ret
Data_11_4078:
	db $ca, $f4, $f4, $f4, $f4, $ca

Call_11_407e:
	ldh a, [hFFB6]
	rst $00
JumpTable_11_4081:
	dw Jump_11_4089
	dw Jump_11_40d4
	dw Jump_11_414e
	dw Jump_11_41b8
Jump_11_4089:
	ldh a, [hJoypadPressed]
	and $c0
	jr z, Jump_11_409c
	ld a, $47
	ldh [hFFF2], a
	ld a, [wC35B]
	inc a
	and $01
	ld [wC35B], a
Jump_11_409c:
	ld a, [wC35B]
	ld c, a
	sla a
	add a, c
	ld c, a
	ld b, $00
	ld hl, Data_11_4078
	add hl, bc
	ld e, l
	ld d, h
	ld hl, wDF01
	ld [hl], $9a
	inc hl
	ld [hl], $e8
	inc hl
	ld [hl], $83
	inc hl
	ld b, $03
Jump_11_40ba:
	ld [hl], $00
	inc hl
	ld a, [de]
	ld [hli], a
	inc de
	dec b
	jr nz, Jump_11_40ba
	ld [hl], $00
	ldh a, [hJoypadPressed]
	and $09
	jr z, Jump_11_40d3
	ld a, $44
	ldh [hFFF2], a
	ld hl, hFFB6
	inc [hl]
Jump_11_40d3:
	ret
Jump_11_40d4:
	ld a, [wC35B]
	and a
	jr nz, Jump_11_4136
	ld a, [wC1B2]
	and a
	jr nz, Jump_11_40e4
	ld a, $05
	jr Jump_11_40e6
Jump_11_40e4:
	ld a, $0a
Jump_11_40e6:
	ld [wC17F], a
	ld hl, wC17A
	ld a, $00
	ld [hli], a
	ld [hli], a
	ld [hl], a
	ld [wC1F2], a
	ld [wC1EF], a
	ld [wC182], a
	ld [wC1B3], a
	ldh [hFFB6], a
	ld hl, wC164
	ld [hl], $ff
	inc hl
	ld [hl], $01
	ld a, $04
	ldh [hGameState], a
	ret
Data_11_410c:
	db $9a, $a6, $09, $00, $ec, $00, $da, $00, $ef, $00, $de, $00, $cc, $00, $f4, $00
	db $f4, $00, $f4, $00, $f4, $9a, $e8, $04, $00, $ca, $00, $f2, $00, $de, $00, $ec
	db $9b, $28, $03, $00, $f4, $00, $e7, $00, $e8, $00
Jump_11_4136:
	ld de, Data_11_410c
	ld hl, wDF01
	ld b, $2a
Jump_11_413e:
	ld a, [de]
	ld [hli], a
	inc de
	dec b
	jr nz, Jump_11_413e
	ld a, $00
	ld [wC35B], a
	ld hl, hFFB6
	inc [hl]
	ret
Jump_11_414e:
	ldh a, [hJoypadPressed]
	and $c0
	jr z, Jump_11_4161
	ld a, $47
	ldh [hFFF2], a
	ld a, [wC35B]
	inc a
	and $01
	ld [wC35B], a
Jump_11_4161:
	ld a, [wC35B]
	ld c, a
	sla a
	add a, c
	ld c, a
	ld b, $00
	ld hl, Data_11_4078
	add hl, bc
	ld e, l
	ld d, h
	ld hl, wDF01
	ld [hl], $9a
	inc hl
	ld [hl], $e8
	inc hl
	ld [hl], $83
	inc hl
	ld b, $03
Jump_11_417f:
	ld [hl], $00
	inc hl
	ld a, [de]
	ld [hli], a
	inc de
	dec b
	jr nz, Jump_11_417f
	ld [hl], $00
	ldh a, [hJoypadPressed]
	and $02
	jr z, Jump_11_41a9
	ld a, $63
	ldh [hFFF2], a
	ld a, $01
	ld [wC35B], a
	ld a, $00
	ldh [hFFB6], a
	ld de, wDF01
	ld hl, Call_11_4000
	ld bc, $0026
	call Call_1441
Jump_11_41a9:
	ldh a, [hJoypadPressed]
	and $09
	jr z, Jump_11_41b7
	ld a, $44
	ldh [hFFF2], a
	ld hl, hFFB6
	inc [hl]
Jump_11_41b7:
	ret
Jump_11_41b8:
	ld a, [wC35B]
	and a
	jr z, Jump_11_41cd
	ld a, $00
	ldh [hFFB6], a
	ld a, [wC160]
	and a
	jr nz, Jump_11_41fb
	ld a, $18
	ldh [hGameState], a
	ret
Jump_11_41cd:
	ld hl, wC17A
	ld a, $00
	ld [hli], a
	ld [hli], a
	ld [hl], a
	ld a, $05
	ld [wC17F], a
	ld a, $00
	ld [wC1F2], a
	ld [wC1EF], a
	ld [wC182], a
	ld [wC1B3], a
	ldh [hFFB6], a
	ld a, $11
	rst $10
	dwb Call_07_5584
	ld a, [wC160]
	and a
	jr nz, Jump_11_41fb
	ld a, $18
	ldh [hGameState], a
	ret
Jump_11_41fb:
	ld a, $38
	ldh [hGameState], a
	ret

Call_11_4200:
	call DisableLCD
	ld a, $00
	ldh [rIE], a
	ld a, $19
	ld b, $11
	call Call_39f5
	ld a, $19
	ld b, $11
	ld de, Data_11_7620
	call Call_0f28
	call Call_128d
	ld a, $19
	ld b, $11
	ld de, $99c0
	ld hl, Data_11_72d0
	call Call_0f56
	ld a, $00
	ld [wC174], a
	ld [wC168], a
	ldh [hFFB6], a
	ld [wC1C2], a
	ld [wC1CE], a
	ld [wC1D5], a
	ld [wC16B], a
	ld [wC358], a
	ld [wC359], a
	ld [wC283], a
	ld [wC162], a
	ldh [hFFB8], a
	ldh [hFFB9], a
	ldh [hFFBB], a
	ld a, $70
	ldh [hFFBA], a
	ld a, $20
	ld [wC35E], a
	ld a, $01
	ld [wC35F], a
	ld a, $10
	ld [wC164], a
	ld a, $ff
	ld [wDE68], a
	ld a, $00
	ldh [hFFAA], a
	ldh [hFFA8], a
	ld a, $b0
	ldh [hFFA9], a
	ld a, $18
	ldh [hFFA7], a
	ld a, $02
	ld [wC1C3], a
	ld a, $01
	ld [wC1C5], a
	ld a, $11
	rst $10
	dwb Call_0b_421e
	ld a, $00
	ld [wC16B], a
Jump_11_428b:
	call Call_11_462f
	ld a, [wC16B]
	inc a
	ld [wC16B], a
	cp $03
	jr nz, Jump_11_428b
	ld a, $11
	call Call_1480
	xor a
	ld [wC16B], a
	ld a, $04
	ld [wC171], a
	ld a, $11
	call Call_1480
	ld a, $11
	rst $10
	dwb Call_07_56d9
	ld a, $01
	ldh [rIE], a
	ld a, $87
	ldh [rLCDC], a
	ld hl, hGameState
	inc [hl]
	ret
Data_11_42bf:
	db $18, $48, $78

Call_11_42c2:
	ld a, [wC164]
	cp $00
	jr z, Jump_11_42df
	dec a
	ld [wC164], a
	jr nz, Jump_11_42df
	ld a, [wC168]
	cp $02
	jr z, Jump_11_42df
	cp $03
	jr z, Jump_11_42df
	ld a, $75
	ld [wDE68], a
Jump_11_42df:
	ld a, [wC168]
	rst $00
JumpTable_11_42e3:
	dw Jump_11_42ed
	dw Jump_11_4399
	dw Jump_11_4531
	dw Jump_11_4559
	dw Jump_11_4770
Jump_11_42ed:
	ldh a, [hJoypadPressed]
	and $08
	jr z, Jump_11_4304
	ld a, $31
	ldh [hFFF3], a
	ld a, $20
	ldh [hFFA9], a
	xor a
	ldh [hFFB6], a
	ld a, $04
	ld [wC168], a
	ret
Jump_11_4304:
	ldh a, [hJoypadPressed]
	and $40
	jr z, Jump_11_4316
	ld a, $00
	and a
	jr z, Jump_11_4316
	ld a, $01
	ld [wC358], a
	jr Jump_11_431c
Jump_11_4316:
	ldh a, [hJoypadPressed]
	and $81
	jr z, Jump_11_4350
Jump_11_431c:
	ld a, $11
	rst $10
	dwb Call_07_5485
	ld a, [wC358]
	and a
	jr nz, Jump_11_4333
	ld a, [wC169]
	and a
	jr z, Jump_11_434e
	ld a, $01
	ld [wC358], a
Jump_11_4333:
	ld a, [wC162]
	ld [wC359], a
	ld a, $44
	ldh [hFFF2], a
	ld a, $a0
	ldh [hFFA9], a
	ld a, $04
	ld [wC1C2], a
	ld hl, wC168
	inc [hl]
	call Call_11_4507
	ret
Jump_11_434e:
	jr Jump_11_439f
Jump_11_4350:
	ldh a, [hJoypadPressed]
	bit 1, a
	jr z, Jump_11_4364
	ld a, $18
	ldh [hGameState], a
	ld a, $00
	ld [wC168], a
	ld a, $63
	ldh [hFFF2], a
	ret
Jump_11_4364:
	ldh a, [hJoypadPressed]
	and $30
	jr z, Jump_11_4398
	ld e, $01
	and $10
	jr nz, Jump_11_4372
	ld e, $ff
Jump_11_4372:
	ld a, [wC16B]
	add a, e
	bit 7, a
	jr z, Jump_11_437e
	ld a, $02
	jr Jump_11_4384
Jump_11_437e:
	cp $03
	jr c, Jump_11_4384
	ld a, $00
Jump_11_4384:
	ld [wC16B], a
	ld a, $47
	ldh [hFFF2], a
	ld a, [wC16B]
	ld e, a
	ld d, $00
	ld hl, Data_11_42bf
	add hl, de
	ld a, [hl]
	ldh [hFFA7], a
Jump_11_4398:
	ret
Jump_11_4399:
	ldh a, [hJoypadPressed]
	and $01
	jr z, Jump_11_43b6
Jump_11_439f:
	ld a, $b0
	ldh [hFFA9], a
	ld a, $00
	ldh [hFFAE], a
	ld a, $ff
	ld [wDE68], a
	ld a, $25
	ldh [hFFF3], a
	ld hl, wC168
	ld [hl], $02
	ret
Jump_11_43b6:
	ldh a, [hJoypadPressed]
	bit 1, a
	jr z, Jump_11_43d4
	call Call_11_462f
	ld hl, wC168
	ld [hl], $00
	ld a, $00
	ld [wC1C2], a
	ld [wC358], a
	ld a, $b0
	ldh [hFFA9], a
	call Call_10a9
	ret
Jump_11_43d4:
	xor a
	ldh [hFF9C], a
	ld b, $04
	ldh a, [hJoypadHeld]
	ld c, a
Jump_11_43dc:
	rlc c
	jr c, Jump_11_43f0
	dec b
	jr nz, Jump_11_43dc
	ld a, $20
	ld [wC35E], a
	ld a, $01
	ld [wC35F], a
	jp Jump_11_4530
Jump_11_43f0:
	ld a, [wC35E]
	cp $00
	jr z, Jump_11_4400
	dec a
	ld [wC35E], a
	cp $1f
	jp nz, Jump_11_4530
Jump_11_4400:
	ld a, [wC35F]
	dec a
	ld [wC35F], a
	and $07
	jp nz, Jump_11_4530
	ld a, b
	cp $04
	jp z, Jump_11_44b1
	cp $03
	jp z, Jump_11_44ad
	cp $02
	jr z, Jump_11_441f
	ld e, $04
	jr Jump_11_4421
Jump_11_441f:
	ld e, $fc
Jump_11_4421:
	ld hl, hFF9C
	ld a, [wC359]
	add a, e
	bit 7, a
	jr z, Jump_11_4433
	and $03
	add a, $1c
	inc [hl]
	jr Jump_11_4439
Jump_11_4433:
	cp $20
	jr c, Jump_11_4444
	and $03
Jump_11_4439:
	push af
	ld a, [wC166]
	inc a
	and $01
	ld [wC166], a
	pop af
Jump_11_4444:
	ld [wC359], a
	ld a, $47
	ldh [hFFF2], a
	ld a, $00
	and a
	jp nz, Call_11_4507
	ld a, [wC169]
	cp $03
	jp z, Call_11_4507
	ld a, [wC166]
	and a
	jp z, Call_11_4507
	ld a, [wC359]
	ld b, a
	ld a, [wC16A]
	cp b
	jp nc, Call_11_4507
	ldh a, [hFF9C]
	and a
	jr z, Jump_11_449f
	ld a, [wC16A]
	and $1c
	ld c, a
	ld a, [wC359]
	and $03
	ld b, a
	ld a, [wC16A]
	and $03
	cp b
	jr nc, Jump_11_4498
	ld a, c
	cp $00
	jr nz, Jump_11_4495
	ld a, $1c
	add a, b
	ld [wC359], a
	xor a
	ld [wC166], a
	jr Call_11_4507
Jump_11_4495:
	sub $04
	ld c, a
Jump_11_4498:
	ld a, c
	add a, b
	ld [wC359], a
	jr Call_11_4507
Jump_11_449f:
	xor a
	ld [wC166], a
	ld a, [wC359]
	and $03
	ld [wC359], a
	jr Call_11_4507
Jump_11_44ad:
	ld e, $01
	jr Jump_11_44b3
Jump_11_44b1:
	ld e, $ff
Jump_11_44b3:
	ld a, $47
	ldh [hFFF2], a
	ld a, [wC359]
	add a, e
	push af
	and $1f
	ld [wC359], a
	pop af
	cp $20
	jr c, Jump_11_44d7
	bit 7, a
	jr z, Jump_11_44ce
	ld a, $01
	ldh [hFF9C], a
Jump_11_44ce:
	ld a, [wC166]
	inc a
	and $01
	ld [wC166], a
Jump_11_44d7:
	ld a, $00
	and a
	jr nz, Call_11_4507
	ld a, [wC169]
	cp $03
	jr z, Call_11_4507
	ld a, [wC166]
	and a
	jr z, Call_11_4507
	ld a, [wC359]
	ld b, a
	ld a, [wC16A]
	cp b
	jr nc, Call_11_4507
	ldh a, [hFF9C]
	and a
	jr z, Jump_11_4500
	ld a, [wC16A]
	ld [wC359], a
	jr Call_11_4507
Jump_11_4500:
	xor a
	ld [wC166], a
	ld [wC359], a

Call_11_4507:
	ld a, [wC359]
	push af
	call Call_11_45b5
	pop af
	push af
	srl a
	srl a
	inc a
	or $d0
	ld hl, wDF07
	ld [hl], a
	pop af
	and $03
	inc a
	or $d0
	ld hl, wDF0B
	ld [hl], a
	ld a, [wC166]
	and a
	jr z, Jump_11_4530
	ld hl, wDF09
	ld [hl], $cd
Jump_11_4530:
	ret
Jump_11_4531:
	ld a, $0b
	ld [wC1C2], a
	ld a, $01
	ld [wC1E3], a
	ld a, $18
	ldh [hFFAC], a
	ld a, $11
	rst $10
	dwb Call_03_79cc
	ldh a, [hFFA9]
	cp $d0
	jr c, Jump_11_4558
	ld a, $d0
	ldh [hFFA9], a
	ld a, $40
	ld [wC284], a
	ld hl, wC168
	inc [hl]
Jump_11_4558:
	ret
Jump_11_4559:
	ld hl, wC284
	ld a, [hl]
	dec [hl]
	and a
	jr nz, Jump_11_45a2
	ld [hl], $00
	ld a, $04
	ldh [hGameState], a
	ld a, [wC166]
	push af
	ld a, $11
	rst $10
	dwb Call_07_5485
	pop af
	ldh [hFF97], a
	ld a, [wC358]
	and a
	jr z, Jump_11_45a2
	ld a, [wC359]
	ld hl, wC163
	cp [hl]
	jr z, Jump_11_4594
	ld a, $00
	ld [wC1EF], a
	ld [wC182], a
	ld [wC1B3], a
	ld [wC1C5], a
	ld [wC1CE], a
Jump_11_4594:
	ldh a, [hFF97]
	ld [wC166], a
	ld a, [wC359]
	ld [wC163], a
	ld [wC162], a
Jump_11_45a2:
	ret
Data_11_45a3:
	db $9a, $62, $04, $08, $f0, $08, $d1, $08, $f8, $08, $d1, $00
Data_11_45af:
	db $9a, $62, $9a, $68, $9a, $6e

Call_11_45b5:
	ld de, $0000
Jump_11_45b8:
	ld hl, Data_11_45a3
	add hl, de
	ld a, [hl]
	ld hl, wDF01
	add hl, de
	ld [hl], a
	inc e
	ld a, e
	cp $0c
	jr nz, Jump_11_45b8
	ld a, [wC16B]
	sla a
	ld e, a
	ld d, $00
	ld hl, Data_11_45af
	add hl, de
	ld b, [hl]
	inc hl
	ld c, [hl]
	ld hl, wDF01
	ld [hl], b
	inc hl
	ld [hl], c
	ld hl, wDF00
	ld a, [hl]
	add a, $0b
	ld [hl], a
	ret
	db $9a, $62, $44, $08, $f4, $00, $9a, $68, $44, $08, $f4, $00, $9a, $6e, $44, $08
	db $f4, $00
Data_11_45f7:
	db $e5, $45, $eb, $45, $f1, $45

Call_11_45fd:
	ld a, [wC16B]
	sla a
	ld e, a
	ld d, $00
	ld hl, Data_11_45f7
	add hl, de
	ld c, [hl]
	inc hl
	ld b, [hl]
	ld l, c
	ld h, b
	ld e, $00
	push hl
	ld hl, wDF00
	ld c, [hl]
	ld b, $00
	pop hl
Jump_11_4618:
	ld a, [hli]
	push hl
	ld hl, wDF01
	add hl, bc
	ld [hl], a
	pop hl
	inc e
	inc c
	ld a, e
	cp $06
	jr nz, Jump_11_4618
	ld hl, wDF00
	ld a, [hl]
	add a, $05
	ld [hl], a
	ret

Call_11_462f:
	ld hl, $0000
	ld [hl], $0a
	ld a, [wC16B]
	call Call_0ff6
	jr nc, Jump_11_4641
	call Call_11_4682
	jr Jump_11_4644
Jump_11_4641:
	call Call_11_464e
Jump_11_4644:
	ld hl, $0000
	ld [hl], $ff
	ret
Data_11_464a:
	db $e7, $de, $f0, $f4

Call_11_464e:
	ld a, [wC16B]
	sla a
	ld c, a
	sla a
	add a, c
	add a, $62
	ld c, a
	ld hl, wDF00
	ld e, [hl]
	inc e
	ld d, $00
	add hl, de
	ld [hl], $9a
	inc hl
	ld [hl], c
	inc hl
	ld [hl], $04
	inc hl
	ld de, Data_11_464a
	ld b, $04
Jump_11_466f:
	ld a, $08
	ld [hli], a
	ld a, [de]
	ld [hli], a
	inc de
	dec b
	jr nz, Jump_11_466f
	ld [hl], $00
	ld hl, wDF00
	ld a, [hl]
	add a, $0b
	ld [hl], a
	ret

Call_11_4682:
	ld a, [wC16B]
	sla a
	sla a
	swap a
	ld e, a
	ld d, $00
	ld hl, sA101
	add hl, de
	ld a, [hl]
	and a
	jr nz, Jump_11_469a
	ld b, $f8
	jr Jump_11_469c
Jump_11_469a:
	ld b, $cd
Jump_11_469c:
	ld hl, sA100
	add hl, de
	ld a, [hl]
	srl a
	srl a
	add a, $d1
	ld d, a
	ld a, [hl]
	and $03
	add a, $d1
	ld e, a
	ld a, [wC16B]
	sla a
	ld c, a
	sla a
	add a, c
	add a, $62
	ld c, a
	push de
	ld hl, wDF00
	ld e, [hl]
	inc e
	ld d, $00
	add hl, de
	pop de
	ld a, $08
	ld [hl], $9a
	inc hl
	ld [hl], c
	inc hl
	ld [hl], $04
	inc hl
	ld [hli], a
	ld [hl], $f0
	inc hl
	ld [hli], a
	ld [hl], d
	inc hl
	ld [hli], a
	ld [hl], b
	inc hl
	ld [hli], a
	ld [hl], e
	inc hl
	ld [hl], $00
	ld hl, wDF00
	ld a, [hl]
	add a, $0b
	ld [hl], a
	ret
Data_11_46e5:
	db $98, $01, $4f, $08, $f4
Data_11_46ea:
	db $98, $27, $04, $08, $dc, $08, $e8, $08, $e9, $08, $f2, $98, $47, $05, $08, $dc
	db $08, $e5, $08, $de, $08, $da, $08, $eb
Data_11_4702:
	db $98, $26, $82, $08, $ca, $08, $f4, $00, $98, $26, $05, $08, $f4, $08, $dc, $08
	db $e8, $08, $e9, $08, $f2, $98, $46, $46, $08, $f4, $00, $98, $26, $45, $08, $f4
	db $98, $46, $06, $08, $f4, $08, $dc, $08, $e5, $08, $de, $08, $da, $08, $eb, $00
	db $98, $01, $0f, $08, $de, $08, $eb, $08, $da, $08, $ec, $08, $de, $08, $f4, $08
	db $da, $08, $e5, $08, $e5, $08, $f4, $08, $dd, $08, $da, $08, $ed, $08, $da, $08
	db $cc, $98, $26, $05, $08, $ca, $08, $e7, $08, $e8, $08, $f4, $08, $f4, $98, $46
	db $06, $08, $f4, $08, $f2, $08, $de, $08, $ec, $08, $f4, $08, $f4, $00
Jump_11_4770:
	ldh a, [hFFB6]
	rst $00
JumpTable_11_4773:
	dw Jump_11_4b2c
	dw Jump_11_478c
	dw Jump_11_485e
	dw Jump_11_48cc
	dw Jump_11_48fc
	dw Jump_11_497a
	dw Jump_11_485e
	dw Jump_11_49d3
	dw Jump_11_4a27
	dw Jump_11_4b3f
	dw Jump_11_4a7f
Data_11_4789:
	dw Jump_0204
	db $01
Jump_11_478c:
	ldh a, [hJoypadHeld]
	and $04
	jr z, Jump_11_47aa
	ldh a, [hJoypadPressed]
	and $01
	jr z, Jump_11_47aa
	ld a, $44
	ldh [hFFF2], a
	ld a, $08
	ld [wC171], a
	xor a
	ld [wC1B6], a
	ld a, $08
	ldh [hFFB6], a
	ret
Jump_11_47aa:
	call Call_11_4a92
	ldh a, [hJoypadPressed]
	and $01
	jp z, Jump_11_484b
	ld a, [wC16B]
	push af
	ld hl, $0000
	ld [hl], $0a
	xor a
	ld [wC16B], a
	ld [wC35A], a
Jump_11_47c4:
	ld a, [wC16B]
	call Call_0ff6
	ld a, [wC35A]
	rl a
	ld [wC35A], a
	ld a, [wC16B]
	inc a
	ld [wC16B], a
	cp $03
	jr c, Jump_11_47c4
	ld hl, $0000
	ld [hl], $ff
	pop af
	ld [wC16B], a
	ld a, [wC35A]
	and $07
	jr nz, Jump_11_47f2
	ld a, $30
	ldh [hFFF3], a
	ret
Jump_11_47f2:
	ld a, $44
	ldh [hFFF2], a
	ld a, $b0
	ldh [hFFA9], a
	ld a, [wC16B]
	ld e, a
	ld d, $00
	ld hl, Data_11_4789
	add hl, de
	ld c, [hl]
	ld a, [wC35A]
	and c
	jr nz, Jump_11_4824
	ld e, $00
	ld b, $03
Jump_11_480f:
	ld hl, Data_11_4789
	add hl, de
	ld c, [hl]
	ld a, [wC35A]
	and c
	jr nz, Jump_11_4820
	dec b
	jr z, Jump_11_4820
	inc e
	jr Jump_11_480f
Jump_11_4820:
	ld a, e
	ld [wC16B], a
Jump_11_4824:
	ld a, [wC16B]
	ld e, a
	ld d, $00
	ld hl, Data_11_42bf
	add hl, de
	ld a, [hl]
	ldh [hFFA7], a
	ld a, [wC1B5]
	and a
	jr nz, Jump_11_4841
	ld a, $05
	ld [wC171], a
	ld a, $02
	ldh [hFFB6], a
	ret
Jump_11_4841:
	ld a, $06
	ld [wC171], a
	ld a, $06
	ldh [hFFB6], a
	ret
Jump_11_484b:
	ldh a, [hJoypadPressed]
	and $0a
	jr z, Jump_11_485d
	ld a, $31
	ldh [hFFF3], a
	ld a, $b0
	ldh [hFFA9], a
	ld a, $09
	ldh [hFFB6], a
Jump_11_485d:
	ret
Jump_11_485e:
	call Call_11_4ae8
	ldh a, [hJoypadPressed]
	and $01
	jr z, Jump_11_48a2
	ld a, [wC1B5]
	and a
	jr nz, Jump_11_4887
	ld a, $11
	rst $10
	dwb Call_07_5485
	call Call_11_462f
	call Call_11_45fd
	ld hl, wDF02
	ld a, [hl]
	sub $20
	ld [hl], a
	ld a, $10
	ld [wC326], a
	jr Jump_11_4890
Jump_11_4887:
	ld a, $07
	ld [wC171], a
	xor a
	ld [wC1B6], a
Jump_11_4890:
	ld a, $44
	ldh [hFFF2], a
	ld a, $a0
	ldh [hFFA9], a
	ld a, $04
	ld [wC1C2], a
	ld hl, hFFB6
	inc [hl]
	ret
Jump_11_48a2:
	ldh a, [hJoypadPressed]
	and $02
	ret z
	ld a, $63
	ldh [hFFF2], a
	ld de, wDF01
	ld hl, Data_11_46ea
	ld bc, $0020
	call Call_1441
	ld a, [wC1B5]
	and a
	jr z, Jump_11_48c7
	ld hl, wDF1D
	ld [hl], $f4
	ld hl, wDF1F
	ld [hl], $ca
Jump_11_48c7:
	ld a, $01
	ldh [hFFB6], a
	ret
Jump_11_48cc:
	ld a, [wC326]
	dec a
	ld [wC326], a
	ret nz
	ld a, [wC16B]
	ld [wC359], a
	inc a
	cp $03
	jr c, Jump_11_48e1
	ld a, $00
Jump_11_48e1:
	ld [wC16B], a
	ld e, a
	ld d, $00
	ld hl, Data_11_42bf
	add hl, de
	ld a, [hl]
	ldh [hFFA7], a
	ld a, $00
	ld [wC1C2], a
	ld a, $b0
	ldh [hFFA9], a
	ld hl, hFFB6
	inc [hl]
	ret
Jump_11_48fc:
	ldh a, [hJoypadPressed]
	and $30
	jr z, Jump_11_492b
	ld a, $47
	ldh [hFFF2], a
	ld a, [wC359]
	ld b, a
	ld a, [wC16B]
	inc a
	cp $03
	jr c, Jump_11_4914
	ld a, $00
Jump_11_4914:
	cp b
	jr nz, Jump_11_4918
	inc a
Jump_11_4918:
	cp $03
	jr c, Jump_11_491e
	ld a, $00
Jump_11_491e:
	ld [wC16B], a
	ld e, a
	ld d, $00
	ld hl, Data_11_42bf
	add hl, de
	ld a, [hl]
	ldh [hFFA7], a
Jump_11_492b:
	ldh a, [hJoypadPressed]
	and $03
	ret z
	ldh a, [hJoypadPressed]
	and $01
	jr z, Jump_11_4951
	ld a, $44
	ldh [hFFF2], a
	ld a, $07
	ld [wC171], a
	ld a, $a0
	ldh [hFFA9], a
	ld a, $04
	ld [wC1C2], a
	xor a
	ld [wC1B6], a
	ld hl, hFFB6
	inc [hl]
	ret
Jump_11_4951:
	ld a, [wC359]
	ld [wC16B], a
	call Call_11_462f
	call Call_11_45fd
	ld hl, wDF0D
	ld a, [hl]
	sub $20
	ld [hl], a
	ld a, [wC16B]
	ld e, a
	ld d, $00
	ld hl, Data_11_42bf
	add hl, de
	ld a, [hl]
	ldh [hFFA7], a
	ld a, $63
	ldh [hFFF2], a
	ld a, $02
	ldh [hFFB6], a
	ret
Jump_11_497a:
	call Call_11_4abd
	ldh a, [hJoypadPressed]
	and $03
	ret z
	ldh a, [hJoypadPressed]
	and $01
	jr z, Jump_11_49bc
	ld a, [wC1B6]
	and a
	jr z, Jump_11_49bc
	ld a, $11
	rst $10
	dwb Call_07_5584
	call Call_11_462f
	ld a, [wC16B]
	push af
	ld a, [wC359]
	ld [wC16B], a
	call Call_11_462f
	call Call_11_45fd
	ld hl, wDF18
	ld a, [hl]
	sub $20
	ld [hl], a
	pop af
	ld [wC16B], a
	ld a, $24
	ldh [hFFF3], a
	ld a, $09
	ldh [hFFB6], a
	jr Jump_11_49c9
Jump_11_49bc:
	ld a, $63
	ldh [hFFF2], a
	ld a, $04
	ldh [hFFB6], a
	ld a, $05
	ld [wC171], a
Jump_11_49c9:
	ld a, $00
	ld [wC1C2], a
	ld a, $b0
	ldh [hFFA9], a
	ret
Jump_11_49d3:
	call Call_11_4abd
	ldh a, [hJoypadPressed]
	and $03
	ret z
	ldh a, [hJoypadPressed]
	and $01
	jr z, Jump_11_4a10
	ld a, [wC1B6]
	and a
	jr z, Jump_11_4a10
	ld hl, $0000
	ld [hl], $0a
	ld a, [wC16B]
	sla a
	sla a
	swap a
	ld c, a
	ld b, $00
	ld hl, sA118
	add hl, bc
	ld [hl], $00
	ld hl, $0000
	ld [hl], $ff
	call Call_11_462f
	ld a, $24
	ldh [hFFF3], a
	ld a, $09
	ldh [hFFB6], a
	jr Jump_11_4a1d
Jump_11_4a10:
	ld a, $63
	ldh [hFFF2], a
	ld a, $06
	ldh [hFFB6], a
	ld a, $06
	ld [wC171], a
Jump_11_4a1d:
	ld a, $00
	ld [wC1C2], a
	ld a, $b0
	ldh [hFFA9], a
	ret
Jump_11_4a27:
	call Call_11_4abd
	ldh a, [hJoypadPressed]
	and $03
	ret z
	ldh a, [hJoypadPressed]
	and $01
	jr z, Jump_11_4a5a
	ld a, [wC1B6]
	and a
	jr z, Jump_11_4a5a
	ld a, $11
	rst $10
	dwb Call_07_539c
	ld a, $11
	rst $10
	dwb Call_0b_75a6
	ld a, $ff
	ld [wDE68], a
	ld a, $24
	ldh [hFFF3], a
	ld a, $20
	ld [wC326], a
	ld a, $0a
	ldh [hFFB6], a
	ret
Jump_11_4a5a:
	ld a, $63
	ldh [hFFF2], a
	ld de, wDF01
	ld hl, Data_11_46e5
	ld bc, $0025
	call Call_1441
	ld a, [wC1B5]
	and a
	jr z, Jump_11_4a7a
	ld hl, wDF22
	ld [hl], $f4
	ld hl, wDF24
	ld [hl], $ca
Jump_11_4a7a:
	ld a, $01
	ldh [hFFB6], a
	ret
Jump_11_4a7f:
	ld a, [wC326]
	dec a
	ld [wC326], a
	ret nz
	ld a, $ff
	ld [wDE68], a
	ld a, $01
	ld [wC1B1], a
	ret

Call_11_4a92:
	ldh a, [hJoypadPressed]
	and $c0
	jr z, Jump_11_4abc
	ld a, $47
	ldh [hFFF2], a
	ld de, wDF01
	ld hl, Data_11_4702
	ld bc, $0008
	call Call_1441
	ld a, [wC1B5]
	xor $01
	ld [wC1B5], a
	jr z, Jump_11_4abc
	ld hl, wDF05
	ld [hl], $f4
	ld hl, wDF07
	ld [hl], $ca
Jump_11_4abc:
	ret

Call_11_4abd:
	ldh a, [hJoypadPressed]
	and $c0
	jr z, Jump_11_4ae7
	ld a, $47
	ldh [hFFF2], a
	ld de, wDF01
	ld hl, Data_11_4702
	ld bc, $0008
	call Call_1441
	ld a, [wC1B6]
	xor $01
	ld [wC1B6], a
	jr z, Jump_11_4ae7
	ld hl, wDF05
	ld [hl], $f4
	ld hl, wDF07
	ld [hl], $ca
Jump_11_4ae7:
	ret

Call_11_4ae8:
	ldh a, [hJoypadPressed]
	and $30
	ret z
	ld a, $47
	ldh [hFFF2], a
Jump_11_4af1:
	ldh a, [hJoypadPressed]
	and $20
	jr nz, Jump_11_4b03
	ld a, [wC16B]
	inc a
	cp $03
	jr c, Jump_11_4b0d
	ld a, $00
	jr Jump_11_4b0d
Jump_11_4b03:
	ld a, [wC16B]
	dec a
	bit 7, a
	jr z, Jump_11_4b0d
	ld a, $02
Jump_11_4b0d:
	ld [wC16B], a
	ld e, a
	ld d, $00
	ld hl, Data_11_4789
	add hl, de
	ld c, [hl]
	ld a, [wC35A]
	and c
	jr z, Jump_11_4af1
	ld a, [wC16B]
	ld e, a
	ld d, $00
	ld hl, Data_11_42bf
	add hl, de
	ld a, [hl]
	ldh [hFFA7], a
	ret
Jump_11_4b2c:
	ldh a, [hFFBA]
	add a, $02
	ldh [hFFBA], a
	cp $90
	jr c, Jump_11_4b3e
	xor a
	ld [wC1B5], a
	ld hl, hFFB6
	inc [hl]
Jump_11_4b3e:
	ret
Jump_11_4b3f:
	ldh a, [hFFBA]
	sub $02
	ldh [hFFBA], a
	cp $71
	jr nc, Jump_11_4b5f
	ld de, wDF01
	ld hl, Data_11_46ea
	ld bc, $0020
	call Call_1441
	xor a
	ld [wC1B5], a
	ld [wC1B6], a
	ld [wC168], a
Jump_11_4b5f:
	ret

Call_11_4b60:
	ld a, $01
	ldh [rSB], a
	call DisableLCD
	ld a, $00
	ldh [rIE], a
	ld a, $19
	ld b, $11
	call Call_39f5
	ld a, $19
	ld b, $11
	ld de, Data_11_75a0
	call Call_0f28
	call Call_128d
	ld a, $19
	ld b, $11
	ld de, $99c0
	ld hl, Data_11_7000
	call Call_0f56
	ld a, $00
	and a
	jr z, Jump_11_4b96
	ld a, $03
	ld [wC192], a
Jump_11_4b96:
	ld a, [wC192]
	bit 0, a
	jr z, Jump_11_4ba3
	ld hl, Data_11_4c99
	call Call_11_4c39
Jump_11_4ba3:
	ld a, [wC192]
	bit 1, a
	jr z, Jump_11_4bb0
	ld hl, Data_11_4c9d
	call Call_11_4c39
Jump_11_4bb0:
	ld a, [wC192]
	and a
	jr z, Jump_11_4bbb
	ld a, $11
	call Call_1480
Jump_11_4bbb:
	xor a
	ld [wC410], a
	ld [wC0C4], a
	ld [wC28E], a
	ld [wC160], a
	ld [wC283], a
	ld [wC1B4], a
	ld [wC162], a
	ld [wC174], a
	ld [wC163], a
	ld [wC362], a
	ld [wC168], a
	ldh [hFFB6], a
	ld [wC16B], a
	ld [wC1B7], a
	ld [wC1A9], a
	ld [wC1AA], a
	ld [wC1AB], a
	ld [wC1AC], a
	ld [wC197], a
	ld [wC198], a
	ld [wC19C], a
	ld [wC19D], a
	ld [wC1A7], a
	ld [wC35C], a
	ld [wC36B], a
	ld [wC1B0], a
	ldh [hFFB8], a
	ldh [hFFB9], a
	ldh [hFFBB], a
	ld a, $70
	ldh [hFFBA], a
	ld a, $0a
	ld [wC356], a
	ld a, $10
	ld [wC164], a
	ld a, $ff
	ld [wDE68], a
	ld a, $00
	ld [wC0C1], a
	ld a, $09
	ldh [rIE], a
	ld a, $87
	ldh [rLCDC], a
	ld hl, hGameState
	inc [hl]
	ld a, $01
	ld [wDA6E], a
	ret

Call_11_4c39:
	ld a, [hli]
	ldh [hFF98], a
	ld b, [hl]
	inc hl
	ld d, [hl]
	inc hl
	ld e, [hl]
	push de
	ld hl, wDF00
	ld e, [hl]
	inc e
	ld d, $00
	add hl, de
	pop de
	ld a, $03
	ldh [hFF99], a
Jump_11_4c4f:
	ld [hl], d
	inc hl
	ld [hl], e
	inc hl
	ld [hl], $03
	inc hl
	ld c, $03
Jump_11_4c58:
	ldh a, [hFF98]
	ld [hli], a
	ld [hl], b
	inc hl
	ldh a, [hFF98]
	and $f0
	jr nz, Jump_11_4c66
	inc b
	jr Jump_11_4c67
Jump_11_4c66:
	dec b
Jump_11_4c67:
	dec c
	jr nz, Jump_11_4c58
	ld a, e
	add a, $20
	ld e, a
	ld a, d
	adc a, $00
	ld d, a
	ld a, b
	add a, $0d
	ld b, a
	ldh a, [hFF98]
	and $f0
	swap a
	sla a
	add a, b
	ld b, a
	ldh a, [hFF98]
	and $f0
	swap a
	add a, b
	ld b, a
	ldh a, [hFF99]
	dec a
	ldh [hFF99], a
	jr nz, Jump_11_4c4f
	ld [hl], $00
	ld hl, wDF00
	ld a, [hl]
	add a, $1b
	ld [hl], a
	ret
Data_11_4c99:
	db $21, $cf, $9a, $c3
Data_11_4c9d:
	db $02, $ca, $9a, $ce
Data_11_4ca1:
	db $9a, $c3, $43, $00, $82, $9a, $e3, $43, $00, $82, $9b, $03, $43, $00, $82, $00
Data_11_4cb1:
	db $20, $30, $40
Data_11_4cb4:
	db $20, $50, $80
Data_11_4cb7:
	db $11, $6a

Call_11_4cb9:
	ld a, [wC164]
	cp $00
	jr z, Jump_11_4ccb
	dec a
	ld [wC164], a
	jr nz, Jump_11_4ccb
	ld a, $7d
	ld [wDE68], a
Jump_11_4ccb:
	ld a, [wC168]
	rst $00
JumpTable_11_4ccf:
	dw Jump_11_4cd3
	dw Jump_11_4f32
Jump_11_4cd3:
	call Call_11_50c0
	ld a, [wC1A8]
	cp $07
	jr z, Jump_11_4cef
	cp $04
	jr nc, Jump_11_4cea
	cp $03
	jr z, Jump_11_4cef
	call Call_11_4dcc
	jr Jump_11_4cf2
Jump_11_4cea:
	call Call_11_4e3e
	jr Jump_11_4cf2
Jump_11_4cef:
	call Call_11_4ecf
Jump_11_4cf2:
	ld a, [wC1A8]
	cp $02
	jp nz, Jump_11_4d07
	ldh a, [hJoypadPressed]
	and $01
	jr z, Jump_11_4d07
	ld a, $11
	rst $10
	dwb Call_06_4cd3
	ret
Jump_11_4d07:
	ldh a, [hJoypadPressed]
	and $03
	ret z
	ld a, $01
	ldh [rSB], a
	ld a, $00
	ldh [rSC], a
	ld a, $00
	ld [wDA6E], a
	ldh a, [hJoypadPressed]
	and $01
	jr nz, Jump_11_4d28
	ld a, $63
	ldh [hFFF2], a
	ld a, $02
	ldh [hGameState], a
	ret
Jump_11_4d28:
	ld a, [wC1A8]
	cp $07
	jr z, Jump_11_4d98
	cp $06
	jp z, Jump_11_4dba
	cp $05
	jr z, Jump_11_4dac
	cp $04
	jr z, Jump_11_4da2
	cp $03
	jr z, Jump_11_4d7b
	cp $01
	jr z, Jump_11_4d4e
	ld a, $11
	rst $10
	dwb Call_06_4ceb
	ld a, $16
	jr Jump_11_4d74
Jump_11_4d4e:
	ld a, $11
	rst $10
	dwb Call_07_56d9
	ld a, [wC1A1]
	ld [wC1A4], a
	ld a, [wC1A2]
	ld [wC1A5], a
	ld a, [wC1A3]
	ld [wC1A6], a
	xor a
	ld [wC35C], a
	ld [wC195], a
	ld a, $01
	ld [wC283], a
	ld a, $1d
Jump_11_4d74:
	ldh [hGameState], a
	ld a, $44
	ldh [hFFF2], a
	ret
Jump_11_4d7b:
	ld a, $25
	ldh [hFFF3], a
	xor a
	ld [wC166], a
	ld [wC283], a
	ld [wC168], a
	inc a
	ld [wC160], a
	ld a, $03
	ld [wC16B], a
	ld a, $38
	ldh [hFFB6], a
	jr Jump_11_4dc2
Jump_11_4d98:
	ld a, $73
	ldh [hFFF2], a
	ld a, $33
	ldh [hFFB6], a
	jr Jump_11_4dc2
Jump_11_4da2:
	ld a, $6e
	ldh [hFFF2], a
	ld a, $2b
	ldh [hFFB6], a
	jr Jump_11_4dc2
Jump_11_4dac:
	xor a
	ld [wC413], a
	ld a, $46
	ldh [hFFF4], a
	ld a, $2c
	ldh [hFFB6], a
	jr Jump_11_4dc2
Jump_11_4dba:
	ld a, $6f
	ldh [hFFF2], a
	ld a, $2d
	ldh [hFFB6], a
Jump_11_4dc2:
	ld a, $3f
	ld [wC326], a
	ld hl, wC168
	inc [hl]
	ret

Call_11_4dcc:
	ld a, [wC1A8]
	ld b, a
	ld a, $0f
	add a, b
	ld [wC171], a
	ld a, [wC1A8]
	ld c, a
	ld b, $00
	ld hl, Data_11_4cb1
	add hl, bc
	ld a, [hl]
	ld hl, wC000
	ld [hli], a
	ld [hl], $11
	inc hl
	ld [hl], $08
	inc hl
	ld [hl], $03
	inc hl
	ld [hli], a
	ld [hl], $19
	inc hl
	ld [hl], $0a
	inc hl
	ld [hl], $03
	ldh a, [hJoypadPressed]
	and $c0
	ret z
	ld a, [wC1A8]
	ld b, a
	ld a, $0c
	add a, b
	ld [wC171], a
	ld a, $47
	ldh [hFFF2], a
	ldh a, [hJoypadPressed]
	and $80
	jr nz, Jump_11_4e1e
	ld a, [wC1A8]
	dec a
	and $03
	cp $03
	jr nz, Jump_11_4e3a
	ld a, $04
	jr Jump_11_4e3a
Jump_11_4e1e:
	ld a, [wC1A8]
	inc a
	and $03
	ld [wC1A8], a
	cp $03
	ret nz
	ld a, [wC192]
	bit 0, a
	ret nz
	bit 1, a
	jr nz, Jump_11_4e38
	ld a, $04
	jr Jump_11_4e3a
Jump_11_4e38:
	ld a, $07
Jump_11_4e3a:
	ld [wC1A8], a
	ret

Call_11_4e3e:
	ld a, [wC1A8]
	and $03
	ld c, a
	ld b, $00
	ld hl, Data_11_4cb4
	add hl, bc
	ld a, [hl]
	ld hl, wC000
	ld [hl], $6a
	inc hl
	ld [hli], a
	ld [hl], $0c
	inc hl
	ld [hl], $03
	inc hl
	ld [hl], $6a
	inc hl
	add a, $08
	ld [hli], a
	ld [hl], $0e
	inc hl
	ld [hl], $03
	ldh a, [hJoypadPressed]
	ld c, a
	ld b, $04
Jump_11_4e68:
	rlc c
	jr c, Jump_11_4e70
	dec b
	jr nz, Jump_11_4e68
	ret
Jump_11_4e70:
	ld a, $47
	ldh [hFFF2], a
	ld a, b
	cp $04
	jr z, Jump_11_4e99
	cp $03
	jr z, Jump_11_4e9d
	cp $02
	jr z, Jump_11_4e8d
	ld a, [wC1A8]
	inc a
	cp $07
	jr nz, Jump_11_4ecb
	ld a, $04
	jr Jump_11_4ecb
Jump_11_4e8d:
	ld a, [wC1A8]
	dec a
	cp $03
	jr nz, Jump_11_4ecb
	ld a, $06
	jr Jump_11_4ecb
Jump_11_4e99:
	ld a, $00
	jr Jump_11_4ecb
Jump_11_4e9d:
	ld a, [wC192]
	and a
	jr nz, Jump_11_4ea7
	ld a, $02
	jr Jump_11_4ecb
Jump_11_4ea7:
	ld a, [wC1A8]
	and $02
	sla a
	or $03
	ld [wC1A8], a
	cp $03
	jr nz, Jump_11_4ec1
	ld a, [wC192]
	bit 0, a
	ret nz
	ld a, $07
	jr Jump_11_4ecb
Jump_11_4ec1:
	ld a, [wC192]
	bit 1, a
	ret nz
	ld a, $03
	jr Jump_11_4ecb
Jump_11_4ecb:
	ld [wC1A8], a
	ret

Call_11_4ecf:
	ld a, [wC1A8]
	and $04
	srl a
	srl a
	ld c, a
	ld b, $00
	ld hl, Data_11_4cb7
	add hl, bc
	ld a, [hl]
	ld hl, wC000
	ld [hl], $55
	inc hl
	ld [hli], a
	ld [hl], $08
	inc hl
	ld [hl], $03
	inc hl
	ld [hl], $55
	inc hl
	add a, $08
	ld [hli], a
	ld [hl], $0a
	inc hl
	ld [hl], $03
	ldh a, [hJoypadPressed]
	ld c, a
	ld b, $04
Jump_11_4efd:
	rlc c
	jr c, Jump_11_4f05
	dec b
	jr nz, Jump_11_4efd
	ret
Jump_11_4f05:
	ld a, b
	cp $04
	jr z, Jump_11_4f1f
	cp $03
	jr z, Jump_11_4f1b
	ld a, [wC192]
	cp $03
	ret nz
	ld a, [wC1A8]
	xor $04
	jr Jump_11_4f2a
Jump_11_4f1b:
	ld a, $02
	jr Jump_11_4f2a
Jump_11_4f1f:
	ld a, [wC1A8]
	bit 2, a
	jr nz, Jump_11_4f29
	inc a
	jr Jump_11_4f2a
Jump_11_4f29:
	dec a
Jump_11_4f2a:
	ld [wC1A8], a
	ld a, $47
	ldh [hFFF2], a
	ret
Jump_11_4f32:
	ld a, [wC1A8]
	cp $06
	jp z, Jump_11_4fd6
	cp $05
	jp z, Jump_11_4fb9
	cp $04
	jr z, Jump_11_4f8c
	ld a, [wC326]
	and $03
	jr nz, Jump_11_4f87
	ld a, [wC326]
	bit 2, a
	jr nz, Jump_11_4f65
	ld a, [wC1A8]
	cp $03
	jr nz, Jump_11_4f5d
	ld hl, Data_11_4c99
	jr Jump_11_4f60
Jump_11_4f5d:
	ld hl, Data_11_4c9d
Jump_11_4f60:
	call Call_11_4c39
	jr Jump_11_4f87
Jump_11_4f65:
	ld hl, Data_11_4ca1
	ld de, wDF01
	ld bc, $0010
	call Call_1441
	ld a, [wC1A8]
	cp $03
	jr z, Jump_11_4f87
	ld hl, wDF02
	ld [hl], $ce
	ld hl, wDF07
	ld [hl], $ee
	ld hl, wDF0C
	ld [hl], $0e
Jump_11_4f87:
	call Call_11_50c0
	jr Jump_11_4fff
Jump_11_4f8c:
	ld a, [wC326]
	and $18
	srl a
	srl a
	ld c, a
	ld b, $00
	ld hl, Data_11_5054
	add hl, bc
	ld e, [hl]
	inc hl
	ld d, [hl]
	ld hl, wC010
	call Call_11_50dc
	ld de, Data_11_505c
	ld hl, wC028
	call Call_11_50dc
	ld de, Data_11_508e
	ld hl, wC040
	call Call_11_50dc
	jr Jump_11_4fff
Jump_11_4fb9:
	ld de, Data_11_5075
	ld hl, wC028
	call Call_11_50dc
	ld de, Data_11_5010
	ld hl, wC010
	call Call_11_50dc
	ld de, Data_11_508e
	ld hl, wC040
	call Call_11_50dc
	jr Jump_11_4fff
Jump_11_4fd6:
	ld a, [wC326]
	and $f0
	cp $20
	jr nz, Jump_11_4fe4
	ld de, Data_11_508e
	jr Jump_11_4fe7
Jump_11_4fe4:
	ld de, Data_11_50a7
Jump_11_4fe7:
	ld hl, wC040
	call Call_11_50dc
	ld de, Data_11_5010
	ld hl, wC010
	call Call_11_50dc
	ld de, Data_11_505c
	ld hl, wC028
	call Call_11_50dc
Jump_11_4fff:
	ld a, [wC326]
	dec a
	ld [wC326], a
	jr nz, Jump_11_500f
	ldh a, [hFFB6]
	ldh [hGameState], a
	xor a
	ldh [hFFB6], a
Jump_11_500f:
	ret
Data_11_5010:
	db $79, $1c, $10, $00, $79, $24, $12, $00, $79, $2c, $10, $20, $89, $1c, $14, $00
	db $89, $24, $16, $00, $89, $2c, $14, $20, $ff, $79, $20, $18, $00, $79, $28, $1a
	db $00, $89, $20, $1c, $00, $89, $28, $1e, $00, $ff, $79, $24, $20, $00, $89, $24
	db $22, $00, $ff, $79, $20, $1a, $20, $79, $28, $18, $20, $89, $20, $1e, $20, $89
	db $28, $1c, $20, $ff
Data_11_5054:
	db $43, $50, $3a, $50, $29, $50, $10, $50
Data_11_505c:
	db $77, $4d, $40, $01, $77, $55, $42, $01, $77, $5d, $44, $01, $87, $4d, $46, $01
	db $87, $55, $48, $01, $87, $5d, $4a, $01, $ff
Data_11_5075:
	db $77, $4e, $50, $01, $77, $56, $52, $01, $77, $5e, $54, $01, $87, $4e, $56, $01
	db $87, $56, $58, $01, $87, $5e, $5a, $01, $ff
Data_11_508e:
	db $78, $7d, $60, $02, $78, $85, $62, $02, $78, $8d, $60, $22, $88, $7d, $64, $02
	db $88, $85, $66, $02, $88, $8d, $64, $22, $ff
Data_11_50a7:
	db $78, $7d, $70, $02, $78, $85, $72, $02, $78, $8d, $70, $22, $88, $7d, $74, $02
	db $88, $85, $76, $02, $88, $8d, $74, $22, $ff

Call_11_50c0:
	ld de, Data_11_5010
	ld hl, wC010
	call Call_11_50dc
	ld de, Data_11_505c
	ld hl, wC028
	call Call_11_50dc
	ld de, Data_11_508e
	ld hl, wC040
	call Call_11_50dc
	ret

Call_11_50dc:
	ld a, [de]
	cp $ff
	ret z
	ld [hli], a
	inc de
	jr Call_11_50dc
	db $9a, $03, $0e, $00, $13, $00, $14, $00, $15, $00, $16, $00, $17, $00, $18, $00
	db $19, $00, $1a, $00, $1b, $00, $1c, $00, $69, $00, $20, $20, $70, $00, $70, $9a
	db $23, $0e, $00, $23, $00, $24, $00, $25, $00, $26, $00, $27, $00, $28, $00, $29
	db $00, $2a, $00, $2b, $00, $2c, $00, $65, $00, $66, $00, $67, $00, $68, $00, $9a
	db $03, $0e, $06, $84, $06, $85, $06, $86, $06, $87, $06, $88, $06, $89, $06, $8a
	db $06, $8b, $06, $8c, $06, $8d, $00, $59, $00, $20, $20, $70, $00, $70, $9a, $23
	db $0e, $06, $94, $06, $95, $06, $96, $06, $97, $06, $98, $06, $99, $06, $9a, $06
	db $9b, $06, $9c, $06, $9d, $06, $55, $06, $56, $06, $57, $06, $58, $00, $9a, $43
	db $0e, $00, $1d, $00, $1e, $00, $1f, $00, $30, $00, $31, $00, $32, $00, $33, $00
	db $34, $00, $35, $00, $36, $00, $37, $00, $38, $00, $39, $00, $3a, $9a, $63, $0e
	db $00, $2d, $00, $2e, $00, $2f, $00, $40, $00, $41, $00, $42, $00, $43, $00, $44
	db $00, $45, $00, $46, $00, $47, $00, $48, $00, $49, $00, $4a, $00, $9a, $43, $0e
	db $06, $a0, $06, $a1, $06, $a2, $06, $a3, $06, $a4, $06, $a5, $06, $a6, $06, $a7
	db $06, $a8, $06, $a9, $06, $aa, $06, $ab, $06, $ac, $06, $ad, $9a, $63, $0e, $06
	db $b0, $06, $b1, $06, $b2, $06, $b3, $06, $b4, $06, $b5, $06, $b6, $06, $b7, $06
	db $b8, $06, $b9, $06, $ba, $06, $bb, $06, $bc, $06, $bd, $00, $9a, $85, $0a, $00
	db $3b, $00, $3c, $00, $3d, $00, $3e, $00, $3f, $00, $50, $00, $51, $00, $52, $00
	db $53, $00, $54, $9a, $a5, $0a, $00, $4b, $00, $4c, $00, $4d, $00, $4e, $00, $4f
	db $00, $60, $00, $61, $00, $62, $00, $63, $00, $64, $00, $9a, $85, $0a, $06, $c0
	db $06, $c1, $06, $c2, $06, $c3, $06, $c4, $06, $c5, $06, $c6, $06, $c7, $06, $c8
	db $06, $c9, $9a, $a5, $0a, $06, $d0, $06, $d1, $06, $d2, $06, $d3, $06, $d4, $06
	db $d5, $06, $d6, $06, $d7, $06, $d8, $06, $d9, $00
Data_11_523e:
	db $6e, $62, $6c, $62, $6a, $62, $68, $62, $66, $62, $64, $62, $62, $62, $60, $62
	db $76, $22, $74, $22, $72, $22, $70, $22, $76, $62, $74, $62, $72, $62, $70, $62
	db $66, $23, $64, $23, $62, $23, $60, $23, $6e, $23, $6c, $23, $6a, $23, $68, $23
	db $0c, $43, $0e, $43, $0e, $63, $0c, $63, $08, $43, $0a, $43, $0a, $63, $08, $63
	db $60, $06, $62, $06, $64, $06, $66, $06, $68, $06, $6a, $06, $6c, $06, $6e, $06
	db $70, $06, $72, $06, $74, $06, $76, $06, $70, $46, $72, $46, $74, $46, $76, $46
	db $68, $45, $6a, $45, $6c, $45, $6e, $45, $60, $45, $62, $45, $64, $45, $66, $45
	db $08, $07, $0a, $07, $0a, $27, $08, $27, $0c, $07, $0e, $07, $0e, $27, $0c, $27
Data_11_52be:
	db $09, $19, $29, $39, $49, $59, $69, $79
Data_11_52c6:
	db $18, $38, $58, $78
Data_11_52ca:
	db $01, $02, $04, $08, $10, $20, $40, $80

Call_11_52d2:
	call Call_128d
	ld a, $0e
	ld b, $11
	call Call_39f5
	ld a, $00
	ld [wC0C4], a
	ld [wC162], a
	ld [wC163], a
	ld [wC1CE], a
	ld [wC1C5], a
	ld [wC28E], a
	ldh [hFFB6], a
	ld [wC168], a
	ldh [hFFB9], a
	ldh [hFFBB], a
	ld a, $fc
	ldh [hFFB8], a
	ld a, $6e
	ldh [hFFBA], a
	ld a, $50
	ld [wC326], a
	ld a, $20
	ld [wC35E], a
	ld a, $01
	ld [wC35F], a
	ld a, $10
	ld [wC164], a
	ld a, $ff
	ld [wDE68], a
	ld a, [wC197]
	and $e0
	jr nz, Jump_11_532b
	ld a, [wC1A7]
	and a
	jr nz, Jump_11_532b
	ld a, $01
	ldh [hFFB6], a
Jump_11_532b:
	ld a, $0e
	ld b, $11
	ld de, Data_11_5ad0
	call Call_0f28
	call Call_11_58c8
	ld hl, wD30C
	ld b, $20
Jump_11_533d:
	ld a, $00
	ld [hli], a
	dec b
	jr nz, Jump_11_533d
	ld a, [wC35C]
	ld [wC162], a
	ld [wC163], a
	call Call_11_543a
	ld a, b
	ld [wC35D], a
	cp $00
	jr z, Jump_11_535f
	call Call_11_5470
	ld a, $11
	call Call_1480
Jump_11_535f:
	call Call_11_5412
	ld a, $11
	call Call_1480
	ld a, [wC35D]
	cp $88
	jr nc, Jump_11_5383
	cp $5b
	jr nc, Jump_11_537c
	cp $2e
	ret c
	ld de, Data_11_5805
	call Call_11_54b6
	ret
Jump_11_537c:
	ld de, Data_11_5809
	call Call_11_54b6
	ret
Jump_11_5383:
	ld de, Data_11_580d
	call Call_11_54b6
	ld hl, wDF01
	ld [hl], $9b
	inc hl
	ld [hl], $f2
	inc hl
	ld [hl], $01
	inc hl
	ld [hl], $06
	inc hl
	ld [hl], $af
	inc hl
	ld [hl], $00
	ret

Call_11_539e:
	ld a, [wC163]
	ldh [hFFA5], a
	xor a
	ld [wC1A1], a
	ld [wC1A2], a
	ld [wC1A3], a
	ldh [hFFA6], a
Jump_11_53af:
	ldh a, [hFFA6]
	ld [wC163], a
	ld a, $11
	rst $10
	dwb Call_07_5b10
	ld a, [wC18A]
	ld b, a
	ld a, [wC1A1]
	add a, b
	ld [wC1A1], a
	ld a, [wC18B]
	ld b, a
	ld a, [wC1A2]
	adc a, b
	ld [wC1A2], a
	ld a, [wC18C]
	ld b, a
	ld a, [wC1A3]
	adc a, b
	ld [wC1A3], a
	ldh a, [hFFA6]
	inc a
	ldh [hFFA6], a
	cp $20
	jr c, Jump_11_53af
	ldh a, [hFFA5]
	ld [wC163], a
	ld a, [wC1A3]
	cp $0f
	jr c, Jump_11_5411
	jr nz, Jump_11_5402
	ld a, [wC1A2]
	cp $42
	jr c, Jump_11_5411
	jr nz, Jump_11_5402
	ld a, [wC1A1]
	cp $3f
	jr c, Jump_11_5411
Jump_11_5402:
	ld a, $3f
	ld [wC1A1], a
	ld a, $42
	ld [wC1A2], a
	ld a, $0f
	ld [wC1A3], a
Jump_11_5411:
	ret

Call_11_5412:
	ld de, wC1A4
	call Call_3dfb
	ld hl, wDF01
	ld [hl], $9b
	inc hl
	ld [hl], $cc
	inc hl
	ld [hl], $07
	inc hl
	ld de, wC34F
	ld b, $06
Jump_11_5429:
	xor a
	ld [hli], a
	ld a, [de]
	ld [hli], a
	inc de
	dec b
	jr nz, Jump_11_5429
	ld [hl], $00
	inc hl
	ld [hl], $d0
	inc hl
	ld [hl], $00
	ret

Call_11_543a:
	ld hl, wC1A4
	ld e, [hl]
	inc hl
	ld d, [hl]
	inc hl
	ld c, [hl]
	ld b, $00
Jump_11_5444:
	ld a, e
	sub $84
	ld e, a
	ld a, d
	sbc a, $03
	ld d, a
	ld a, c
	sbc a, $00
	ld c, a
	jr c, Jump_11_5469
	inc b
	ld a, b
	cp $08
	jr c, Jump_11_5444
Jump_11_5458:
	ld a, e
	sub $52
	ld e, a
	ld a, d
	sbc a, $03
	ld d, a
	ld a, c
	sbc a, $00
	ld c, a
	jr c, Jump_11_5469
	inc b
	jr Jump_11_5458
Jump_11_5469:
	ld a, b
	cp $88
	ret c
	ld b, $88
	ret

Call_11_5470:
	and $07
	ldh [hFF97], a
	add a, b
	srl b
	srl b
	srl b
	ld a, b
	cp $11
	jr c, Jump_11_5485
	ld b, $11
	xor a
	ldh [hFF97], a
Jump_11_5485:
	ld hl, wDF01
	ld [hl], $9b
	inc hl
	ld [hl], $e1
	inc hl
	ldh a, [hFF97]
	and a
	jr z, Jump_11_5497
	ld a, $01
	jr Jump_11_5498
Jump_11_5497:
	xor a
Jump_11_5498:
	add a, b
	ld [hli], a
Jump_11_549a:
	ld a, b
	and a
	jr z, Jump_11_54a7
	ld [hl], $01
	inc hl
	ld [hl], $ab
	inc hl
	dec b
	jr Jump_11_549a
Jump_11_54a7:
	ldh a, [hFF97]
	cp $00
	jr z, Jump_11_54b3
	add a, $a3
	ld [hl], $01
	inc hl
	ld [hli], a
Jump_11_54b3:
	ld [hl], $00
	ret

Call_11_54b6:
	ld hl, wDF8A
	ld b, $04
Jump_11_54bb:
	ld a, [de]
	ld [hli], a
	inc de
	dec b
	jr nz, Jump_11_54bb
	ld a, $01
	ldh [hFFC0], a
	ret

Call_11_54c6:
	ldh a, [hFFB6]
	rst $00
JumpTable_11_54c9:
	dw Jump_11_54cd
	dw Jump_11_5811
Jump_11_54cd:
	ld a, [wC168]
	rst $00
JumpTable_11_54d1:
	dw Jump_11_6cf1
	dw Jump_11_54f9
	dw Jump_11_6cf1
	dw Jump_11_5644
	dw Jump_11_6cf1
	dw Jump_11_569f
	dw Jump_11_6cf1
	dw Jump_11_554c
	dw Jump_11_6cf1
	dw Jump_11_5644
	dw Jump_11_6cf1
	dw Jump_11_559f
	dw Jump_11_6cf1
	dw Jump_11_5644
	dw Jump_11_6cf1
	dw Jump_11_55ec
	dw Jump_11_56b1
	dw Jump_11_6cf1
	dw Jump_11_5745
	dw Jump_11_57e9
Jump_11_54f9:
	ld a, [wC197]
	bit 7, a
	jr z, Jump_11_5546
	ld a, [wC197]
	res 7, a
	ld [wC197], a
	ld b, $06
	ld c, $72
	call Call_11_55fd
	ld a, [wC198]
	cp $20
	jr nc, Jump_11_551f
	ld a, [wC168]
	add a, $03
	ld [wC168], a
	ret
Jump_11_551f:
	ld a, [wC42A]
	or $10
	ld [wC42A], a
	ld a, $40
	ld [wC1AD], a
	ld a, $34
	ld [wC1AE], a
	ld hl, wDFB4
	ld c, [hl]
	inc hl
	ld b, [hl]
	ld a, $07
	ldh [rSVBK], a
	ld [hl], b
	dec hl
	ld [hl], c
	xor a
	ldh [rSVBK], a
	ld hl, wC168
	inc [hl]
	ret
Jump_11_5546:
	ld a, $05
	ld [wC168], a
	ret
Jump_11_554c:
	ld a, [wC197]
	bit 6, a
	jr z, Jump_11_5599
	ld a, [wC197]
	res 6, a
	ld [wC197], a
	ld b, $05
	ld c, $62
	call Call_11_55fd
	ld a, [wC19C]
	cp $20
	jr nc, Jump_11_5572
	ld a, [wC168]
	add a, $03
	ld [wC168], a
	ret
Jump_11_5572:
	ld a, [wC42A]
	or $08
	ld [wC42A], a
	ld a, $40
	ld [wC1AD], a
	ld a, $2c
	ld [wC1AE], a
	ld hl, wDFAC
	ld c, [hl]
	inc hl
	ld b, [hl]
	ld a, $07
	ldh [rSVBK], a
	ld [hl], b
	dec hl
	ld [hl], c
	xor a
	ldh [rSVBK], a
	ld hl, wC168
	inc [hl]
	ret
Jump_11_5599:
	ld a, $0b
	ld [wC168], a
	ret
Jump_11_559f:
	ld a, [wC197]
	bit 5, a
	jr z, Jump_11_55ec
	ld a, [wC197]
	res 5, a
	ld [wC197], a
	ld b, $04
	ld c, $61
	call Call_11_55fd
	ld a, [wC19D]
	cp $20
	jr nc, Jump_11_55c5
	ld a, [wC168]
	add a, $03
	ld [wC168], a
	ret
Jump_11_55c5:
	ld a, [wC42A]
	or $04
	ld [wC42A], a
	ld a, $40
	ld [wC1AD], a
	ld a, $24
	ld [wC1AE], a
	ld hl, wDFA4
	ld c, [hl]
	inc hl
	ld b, [hl]
	ld a, $07
	ldh [rSVBK], a
	ld [hl], b
	dec hl
	ld [hl], c
	xor a
	ldh [rSVBK], a
	ld hl, wC168
	inc [hl]
	ret
Jump_11_55ec:
	ld a, $01
	ld [wC164], a
	xor a
	ld [wC197], a
	ld [wC168], a
	ld hl, hFFB6
	inc [hl]
	ret

Call_11_55fd:
	ld a, [wC197]
	and $1c
	ld e, a
	and $f0
	swap a
	ld d, a
	ld a, e
	and $0f
	swap a
	ld e, a
	ld hl, $99e2
	add hl, de
	ld a, [wC197]
	and $03
	sla a
	sla a
	ld e, a
	ld a, [wC168]
	srl a
	srl a
	add a, e
	ld e, a
	ld d, $00
	add hl, de
	ld e, l
	ld d, h
	ld hl, wDF01
	ld [hl], d
	inc hl
	ld [hl], e
	inc hl
	ld [hl], $01
	inc hl
	ld [hl], b
	inc hl
	ld [hl], c
	inc hl
	ld [hl], $00
	ld a, $36
	ldh [hFFF3], a
	ld a, $40
	ld [wC326], a
	ret
Jump_11_5644:
	ld a, [wC1AD]
	dec a
	ld [wC1AD], a
	cp $20
	jr c, Jump_11_5656
	ld a, $11
	rst $10
	dwb Call_04_51a8
	ret
Jump_11_5656:
	ld a, $11
	rst $10
	dwb Call_04_5225
	ld a, [wC1AD]
	and a
	ret nz
	ld a, [wC198]
	cp $20
	jr c, Jump_11_5695
	ld a, [wC19C]
	cp $20
	jr c, Jump_11_5695
	ld a, [wC19D]
	cp $20
	jr c, Jump_11_5695
	ld a, [wC197]
	and $e0
	jr nz, Jump_11_5695
	ld a, [wC429]
	or $20
	ld [wC429], a
	ld a, $03
	ld [wC1B0], a
	ld a, $60
	ld [wC326], a
	ld a, $13
	ld [wC168], a
	ret
Jump_11_5695:
	ld a, $40
	ld [wC326], a
	ld hl, wC168
	inc [hl]
	ret
Jump_11_569f:
	ld a, [wC1A7]
	and a
	jr nz, Jump_11_56ab
	ld hl, wC168
	inc [hl]
	inc [hl]
	ret
Jump_11_56ab:
	ld a, $10
	ld [wC168], a
	ret
Jump_11_56b1:
	ldh a, [hJoypadPressed]
	and $01
	jr nz, Jump_11_56d9
	ld hl, wC1A4
	ld a, [hl]
	add a, $10
	ld [hli], a
	ld a, [hl]
	adc a, $00
	ld [hli], a
	ld a, [hl]
	adc a, $00
	ld [hl], a
	ld hl, wC1A3
	ld de, wC1A6
	ld c, $03
Jump_11_56ce:
	ld a, [de]
	cp [hl]
	jr c, Jump_11_56eb
	jr nz, Jump_11_56d9
	dec de
	dec hl
	dec c
	jr nz, Jump_11_56ce
Jump_11_56d9:
	ld a, [wC1A1]
	ld [wC1A4], a
	ld a, [wC1A2]
	ld [wC1A5], a
	ld a, [wC1A3]
	ld [wC1A6], a
Jump_11_56eb:
	ld a, $47
	ldh [hFFF2], a
	call Call_11_5412
	ld hl, wC1A3
	ld a, [wC1A6]
	cp [hl]
	ret nz
	dec hl
	ld a, [wC1A5]
	cp [hl]
	ret nz
	dec hl
	ld a, [wC1A4]
	cp [hl]
	ret nz
	ld a, [wC1A1]
	ld [wC1A4], a
	ld a, [wC1A2]
	ld [wC1A5], a
	ld a, [wC1A3]
	ld [wC1A6], a
	xor a
	ld [wC1A7], a
	ld a, $40
	ld [wC326], a
	ld a, [wC35D]
	cp $88
	jr nc, Jump_11_573f
	call Call_11_543a
	ld a, b
	cp $00
	jr z, Jump_11_573f
	ld a, [wC35D]
	cp b
	jr nc, Jump_11_573f
	ld a, b
	ld [wC164], a
	ld hl, wC168
	inc [hl]
	ret
Jump_11_573f:
	ld a, $06
	ld [wC168], a
	ret
Jump_11_5745:
	ld a, [wC326]
	dec a
	ld [wC326], a
	and $03
	ret nz
	ld a, $72
	ldh [hFFF2], a
	ld a, [wC35D]
	inc a
	ld [wC35D], a
	ld b, a
	call Call_11_5470
	ld a, [wC35D]
	ld b, a
	cp $2e
	jr z, Jump_11_5770
	cp $5b
	jr z, Jump_11_5775
	cp $88
	jr z, Jump_11_577a
	jr Jump_11_5784
Jump_11_5770:
	ld de, Data_11_5805
	jr Jump_11_577d
Jump_11_5775:
	ld de, Data_11_5809
	jr Jump_11_577d
Jump_11_577a:
	ld de, Data_11_580d
Jump_11_577d:
	call Call_11_54b6
	ld a, $67
	ldh [hFFF2], a
Jump_11_5784:
	ld a, [wC35D]
	ld b, a
	ld a, [wC164]
	cp b
	jr z, Jump_11_578f
	ret
Jump_11_578f:
	ld a, $40
	ld [wC326], a
	ld a, [wC35D]
	cp $88
	jr c, Jump_11_57b3
	ld a, [wC429]
	or $80
	ld [wC429], a
	ld a, $01
	ld [wC1B0], a
	ld a, $80
	ld [wC326], a
	ld a, $13
	ld [wC168], a
	ret
Jump_11_57b3:
	ld a, $06
	ld [wC168], a
	ret
	db $21, $01, $df, $36, $9b, $23, $36, $f2, $23, $36, $01, $23, $36, $06, $23, $36
	db $af, $23, $36, $00, $3e, $36, $e0, $f3, $fa, $29, $c4, $f6, $80, $ea, $29, $c4
	db $3e, $01, $ea, $b0, $c1, $3e, $80, $ea, $26, $c3, $3e, $13, $ea, $68, $c1, $c9
Jump_11_57e9:
	ld a, [wC326]
	dec a
	ld [wC326], a
	ret nz
	ld a, $11
	rst $10
	dwb Call_07_57ef
	xor a
	ld [wC168], a
	ld a, $20
	ld [wC1AD], a
Data_11_5800:
	ld a, $1c
	ldh [hGameState], a
	ret
Data_11_5805:
	db $ff, $07, $1f, $06
Data_11_5809:
	db $1f, $62, $5f, $18
Data_11_580d:
	db $0f, $7f, $2d, $7d
Jump_11_5811:
	ld a, [wC164]
	cp $00
	jr z, Jump_11_5823
	dec a
	ld [wC164], a
	jr nz, Jump_11_5823
	ld a, $75
	ld [wDE68], a
Jump_11_5823:
	ld a, $00
	and a
	jr z, Jump_11_5842
	ld a, [wC195]
	and a
	jr nz, Jump_11_5839
	ldh a, [hJoypadPressed]
	and $04
	jr z, Jump_11_5842
	ld a, $01
	ld [wC195], a
Jump_11_5839:
	ld a, $ff
	ld hl, wC18E
	ld [hli], a
	ld [hli], a
	ld [hli], a
	ld [hl], a
Jump_11_5842:
	ld a, [wC18E]
	and $01
	jr z, Jump_11_584c
	call Call_11_5a4d
Jump_11_584c:
	ldh a, [hJoypadPressed]
	and $03
	jp z, Jump_11_58c7
	ldh a, [hJoypadPressed]
	and $01
	jr nz, Jump_11_5866
	ld a, $00
	ldh [hFFB6], a
	ld a, $63
	ldh [hFFF2], a
	ld a, $18
	ldh [hGameState], a
	ret
Jump_11_5866:
	ld a, [wC18E]
	and $01
	jr nz, Jump_11_5872
	ld a, $30
	ldh [hFFF3], a
	ret
Jump_11_5872:
	ld a, [wC162]
	ld [wC163], a
	ld [wC35C], a
	ld a, $00
	ldh [hFFB6], a
	ld [wC1EF], a
	ld [wC182], a
	ld [wC1B3], a
	ld [wC166], a
	ld [wC17A], a
	ld [wC17B], a
	ld [wC17C], a
	ld [wC1F2], a
	ld [wC188], a
	ld [wD30A], a
	ld [wD30B], a
	ld [wD32C], a
	ld [wC196], a
	ld [wC197], a
	ld [wC19C], a
	ld [wC19D], a
	ld a, $01
	ld [wC17F], a
	ld [wC287], a
	ld [wC288], a
	ld [wC289], a
	ld [wC28A], a
	call Call_10a9
	ld a, $04
	ldh [hGameState], a
Jump_11_58c7:
	ret

Call_11_58c8:
	ld a, $07
	ldh [rSVBK], a
	ld a, $0e
	ld [wC415], a
	ld hl, Data_11_5800
	ld de, wDC00
	ld bc, $02d0
	ld a, $11
	call Call_1432
	ld de, wC18E
	ld a, $00
	ldh [hFFA6], a
Jump_11_58e6:
	ld a, [de]
	ld c, a
	ld a, $00
	ldh [hFFA5], a
Jump_11_58ec:
	rrc c
	jr nc, Jump_11_5939
	push de
	ldh a, [hFFA5]
	and $07
	swap a
	ld e, a
	srl e
	sla a
	add a, e
	ld e, a
	ld a, $00
	adc a, $00
	ld d, a
	ldh a, [hFFA6]
	sla a
	sla a
	add a, e
	ld e, a
	ld a, d
	adc a, $00
	ld d, a
	ld hl, wDD6A
	add hl, de
	ld a, $04
	ld [hli], a
	ld [hli], a
	ld [hl], a
	ld de, $0012
	add hl, de
	ld [hli], a
	ld [hli], a
	ld [hl], a
	ld de, $fe82
	add hl, de
	ld a, [hl]
	sub $10
	ld [hli], a
	ld a, [hl]
	sub $10
	ld [hli], a
	ld a, [hl]
	sub $10
	ld [hl], a
	ld de, $0012
	add hl, de
	ld a, $71
	ld [hli], a
	ld [hli], a
	ld [hl], a
	pop de
Jump_11_5939:
	ldh a, [hFFA5]
	inc a
	ldh [hFFA5], a
	cp $08
	jr c, Jump_11_58ec
	inc de
	ldh a, [hFFA6]
	inc a
	ldh [hFFA6], a
	cp $04
	jr c, Jump_11_58e6
	xor a
	ld [wC19C], a
	ld [wC19D], a
	ld [wC198], a
	ld a, $00
	ldh [hFFA6], a
Jump_11_595a:
	ldh a, [hFFA6]
	ld [wC163], a
	ld a, $11
	rst $10
	dwb Call_07_5b10
	ld a, [wC18D]
	ld b, a
	ld a, [wC19C]
	add a, b
	ld [wC19C], a
	ld a, [wC194]
	ld b, a
	ld a, [wC19D]
	add a, b
	ld [wC19D], a
	ld a, [wC189]
	cp $05
	jr c, Jump_11_59a3
	ld hl, wC198
	inc [hl]
	ld a, [wC197]
	and $1f
	ld b, a
	ldh a, [hFFA6]
	cp b
	jr nz, Jump_11_5998
	ld a, [wC197]
	and $80
	jr nz, Jump_11_59a3
Jump_11_5998:
	call Call_11_59fd
	ld [hl], $72
	ld de, $0168
	add hl, de
	ld [hl], $06
Jump_11_59a3:
	ld a, [wC18D]
	and a
	jr z, Jump_11_59c7
	ld a, [wC197]
	and $1f
	ld b, a
	ldh a, [hFFA6]
	cp b
	jr nz, Jump_11_59bb
	ld a, [wC197]
	and $40
	jr nz, Jump_11_59c7
Jump_11_59bb:
	call Call_11_59fd
	inc hl
	ld [hl], $62
	ld de, $0168
	add hl, de
	ld [hl], $05
Jump_11_59c7:
	ld a, [wC194]
	and a
	jr z, Jump_11_59ec
	ld a, [wC197]
	and $1f
	ld b, a
	ldh a, [hFFA6]
	cp b
	jr nz, Jump_11_59df
	ld a, [wC197]
	and $20
	jr nz, Jump_11_59ec
Jump_11_59df:
	call Call_11_59fd
	inc hl
	inc hl
	ld [hl], $61
	ld de, $0168
	add hl, de
	ld [hl], $04
Jump_11_59ec:
	ldh a, [hFFA6]
	inc a
	ldh [hFFA6], a
	cp $20
	jp c, Jump_11_595a
	call Call_11_5a22
	xor a
	ldh [rSVBK], a
	ret

Call_11_59fd:
	ldh a, [hFFA6]
	and $1c
	sla a
	ld e, a
	sla a
	sla a
	add a, e
	ld e, a
	ld a, $00
	adc a, $00
	ld d, a
	ldh a, [hFFA6]
	and $03
	sla a
	sla a
	add a, e
	ld e, a
	ld a, d
	add a, $00
	ld d, a
	ld hl, wDC16
	add hl, de
	ret

Call_11_5a22:
	ld de, wDC00
	xor a
	ldh [rVBK], a
	call Call_11_5a36
	ld a, $01
	ldh [rVBK], a
	call Call_11_5a36
	xor a
	ldh [rVBK], a
	ret

Call_11_5a36:
	ld hl, $99c0
	ld b, $12
Jump_11_5a3b:
	ld c, $14
Jump_11_5a3d:
	ld a, [de]
	ld [hli], a
	inc de
	dec c
	jr nz, Jump_11_5a3d
	push de
	ld de, $000c
	add hl, de
	pop de
	dec b
	jr nz, Jump_11_5a3b
	ret

Call_11_5a4d:
	ldh a, [hJoypadHeld]
	ld c, a
	ld b, $04
Jump_11_5a52:
	rlc c
	jr c, Jump_11_5a66
	dec b
	jr nz, Jump_11_5a52
	ld a, $20
	ld [wC35E], a
	ld a, $01
	ld [wC35F], a
	jp Jump_11_5aef
Jump_11_5a66:
	ld a, [wC35E]
	cp $00
	jr z, Jump_11_5a75
	dec a
	ld [wC35E], a
	cp $1f
	jr nz, Jump_11_5aef
Jump_11_5a75:
	ld a, [wC35F]
	dec a
	ld [wC35F], a
	and $07
	jr nz, Jump_11_5aef
	ld a, $47
	ldh [hFFF2], a
Jump_11_5a84:
	ld a, b
	cp $04
	jr z, Jump_11_5ab5
	cp $03
	jr z, Jump_11_5ac1
	cp $02
	jr z, Jump_11_5aa3
	ld a, [wC162]
	inc a
	and $03
	ld c, a
	ld a, [wC162]
	and $fc
	or c
	ld [wC162], a
	jr Jump_11_5acb
Jump_11_5aa3:
	ld a, [wC162]
	dec a
	and $03
	ld c, a
	ld a, [wC162]
	and $fc
	or c
	ld [wC162], a
	jr Jump_11_5acb
Jump_11_5ab5:
	ld a, [wC162]
	add a, $04
	and $1f
	ld [wC162], a
	jr Jump_11_5acb
Jump_11_5ac1:
	ld a, [wC162]
	sub $04
	and $1f
	ld [wC162], a
Jump_11_5acb:
	ld a, [wC283]
	cp $01
Data_11_5ad0:
	jr nz, Jump_11_5aef
	ld a, [wC162]
	srl a
	srl a
	ld e, a
	ld d, $00
	ld hl, Data_11_52ca
	add hl, de
	ld c, [hl]
	ld a, [wC162]
	and $03
	ld e, a
	ld hl, wC18E
	add hl, de
	ld a, [hl]
	and c
	jr z, Jump_11_5a84
Jump_11_5aef:
	ld a, [wC162]
	srl a
	srl a
	ld c, a
	ld b, $00
	ld hl, Data_11_52be
	add hl, bc
	ld d, [hl]
	ld a, [wC162]
	and $03
	ld c, a
	ld hl, Data_11_52c6
	add hl, bc
	ld e, [hl]
	ldh a, [hFrameCounter]
	and $0e
	sla a
	sla a
	sla a
	ld c, a
	ld hl, Data_11_523e
	add hl, bc
	ld c, l
	ld b, h
	ld hl, wC000
	ld a, $02
	ldh [hFF98], a
Jump_11_5b21:
	ld a, $04
	ldh [hFF99], a
	push de
Jump_11_5b26:
	ld [hl], d
	inc hl
	ld [hl], e
	inc hl
	ld a, [bc]
	ld [hli], a
	inc bc
	ld a, [bc]
	ld [hli], a
	inc bc
	ld a, e
	add a, $08
	ld e, a
	ldh a, [hFF99]
	dec a
	ldh [hFF99], a
	jr nz, Jump_11_5b26
	pop de
	ld a, d
	add a, $10
	ld d, a
	ldh a, [hFF98]
	dec a
	ldh [hFF98], a
	jr nz, Jump_11_5b21
	ret
Data_11_5b48:
	db $9b, $69, $05, $06, $f4, $06, $f4, $06
Data_11_5b50:
	db $f4, $06, $f4, $06, $f4, $9b, $a7, $0d, $00, $f4, $00, $f4, $00, $f4, $00, $f4
	db $00, $f4, $00, $f4, $00, $d0, $02, $fc, $02, $f4, $02, $f4, $02, $f4, $02, $f4
	db $02, $d0, $00
Data_11_5b73:
	db $99, $cb, $48, $00, $f4, $99, $eb, $48, $00, $f4, $9a, $0b, $48, $00, $f4, $9a
	db $2b, $48, $00, $f4, $9b, $61, $12, $00, $f4, $00, $f4, $00, $f4, $00, $f4, $00
	db $f4, $00, $f4, $00, $f4, $00, $f4, $00, $f4, $00, $f4, $00, $f4, $00, $f4, $00
	db $f4, $00, $50, $00, $51, $00, $52, $00, $53, $00, $54, $9b, $a1, $52, $00, $f4
	db $00
Data_11_5bb4:
	db $99, $ec, $06, $06, $80, $06, $81, $00, $82, $00, $83, $07, $84, $07, $85, $9a
	db $0c, $06, $06, $90, $06, $91, $00, $92, $00, $93, $07, $94, $07, $95, $00
Data_11_5bd3:
	db $9b, $8f, $04, $06, $4d, $06, $4d, $06, $4d, $06, $5d, $9b, $af, $04, $06, $4d
	db $06, $4d, $06, $4d, $06, $5d, $9b, $cf, $04, $06, $4d, $06, $4d, $06, $4d, $06
	db $5d, $9b, $ef, $04, $06, $4d, $06, $4d, $06, $4d, $06, $5d, $00
Data_11_5c00:
	db $9b, $6e, $45, $00, $f4, $99, $e2, $45, $00, $f4, $9a, $03, $43, $00, $f4, $00
Data_11_5c10:
	db $9a, $c1, $9a, $a6, $9a, $eb, $9a, $83, $9a, $8c, $9b, $0b, $9a, $c2, $9a, $e6
	db $9b, $0c, $9b, $03, $9b, $27, $9a, $cb, $9a, $e4, $9a, $65, $9a, $6c, $9a, $c1
	db $9a, $a6, $9a, $ab, $9a, $c2, $9a, $87, $9b, $0b, $9b, $0c, $9a, $c9, $9a, $86
Data_11_5c40:
	db $ff, $7f, $6f, $7e, $2d, $7d, $00, $00, $9f, $3f, $4b, $03, $16, $0d, $00, $00
	db $6f, $7e, $4b, $03, $2d, $7d, $00, $00, $ff, $7f, $2d, $7d, $16, $0d, $00, $00
	db $ff, $7f, $ff, $22, $00, $02, $00, $00, $ff, $7f, $ff, $22, $2d, $7d, $00, $00
	db $ff, $7f, $ff, $22, $1f, $00, $00, $00, $ff, $7f, $4b, $03, $00, $02, $00, $00
	db $00, $00, $ff, $7f, $94, $3a, $00, $00, $00, $00, $ff, $7f, $1f
	ds 51, $00
Data_11_5cc0:
	db $9b, $0a, $01, $05, $3e, $9b, $0e, $01, $05, $3e, $00
Data_11_5ccb:
	db $9b, $09, $01, $00, $1f, $9b, $0d, $01, $00, $1f, $00

Call_11_5cd6:
	ldh a, [hFFB6]
	rst $00
JumpTable_11_5cd9:
	dw Jump_11_5ce3
	dw Jump_11_5e1d
	dw Jump_11_5ed0
	dw Jump_11_5f2e
	dw Jump_11_5fdf
Jump_11_5ce3:
	ld a, [wC1B7]
	cp $01
	jr nz, Jump_11_5d17
	xor a
	ld [wC1B8], a
	ld hl, wC163
	dec [hl]
Jump_11_5cf2:
	call Call_11_66af
	ld hl, Data_11_6018
	add hl, de
	ld a, [hl]
	ld [wC1B9], a
	ld hl, Data_11_6038
	add hl, de
	ld a, [hl]
	ld [wC1BA], a
	xor a
	ld [wC1C0], a
	ld a, [wC163]
	cp $1d
	jr nz, Jump_11_5d65
	ld a, $01
	ld [wC1C0], a
	jr Jump_11_5d65
Jump_11_5d17:
	ld a, [wC283]
	and a
	jr nz, Jump_11_5cf2
	ld a, [wC1B7]
	and a
	jr nz, Jump_11_5cf2
	xor a
	ld [wC1B3], a
	ld [wC1B8], a
	call Call_11_66af
	sla e
	ld c, e
	ld b, d
	ld hl, Data_11_612a
	add hl, bc
	ld e, [hl]
	inc hl
	ld d, [hl]
	ld a, [de]
	ld [wC1B9], a
	inc de
	ld a, [de]
	ld [wC1BD], a
	ld hl, Data_11_616a
	add hl, bc
	ld e, [hl]
	inc hl
	ld d, [hl]
	ld a, [de]
	ld [wC1BA], a
	ld b, a
	inc de
	ld a, [de]
	ld [wC1BE], a
	cp b
	jr c, Jump_11_5d5b
	xor a
	ld [wC1C0], a
	jr Jump_11_5d60
Jump_11_5d5b:
	ld a, $01
	ld [wC1C0], a
Jump_11_5d60:
	ld a, $01
	ld [wC1BF], a
Jump_11_5d65:
	ld a, $0e
	ld b, $11
	call Call_39f5
	ld a, $11
	ld b, a
	ld de, Data_11_5c40
	call Call_0f28
	call Call_128d
	ld a, [wC163]
	srl a
	srl a
	and $07
	ld b, a
	ld a, [wC160]
	and a
	jr z, Jump_11_5d99
	ld a, b
	cp $07
	jr z, Jump_11_5d99
	cp $00
	jr z, Jump_11_5d99
	bit 0, b
	jr nz, Jump_11_5d98
	dec b
	jr Jump_11_5d99
Jump_11_5d98:
	inc b
Jump_11_5d99:
	ld hl, Data_11_5b50
	ld de, $02d0
Jump_11_5d9f:
	ld a, b
	cp $00
	jr z, Jump_11_5da8
	add hl, de
	dec b
	jr Jump_11_5d9f
Jump_11_5da8:
	ld a, $0e
	ld b, $11
	ld de, $99c0
	call Call_0f56
	ld a, [wC160]
	and a
	jr z, Jump_11_5dd8
	ld a, [wC163]
	and $1c
	cp $04
	jr z, Jump_11_5dc7
	cp $08
	jr z, Jump_11_5dcc
	jr Jump_11_5dd8
Jump_11_5dc7:
	ld hl, Data_11_5cc0
	jr Jump_11_5dcf
Jump_11_5dcc:
	ld hl, Data_11_5ccb
Jump_11_5dcf:
	ld de, wDF01
	ld bc, $000b
	call Call_1441
Jump_11_5dd8:
	ld a, $00
	ld [wC0C4], a
	ld [wC0C1], a
	ld [wC168], a
	ldh [hFFB8], a
	ldh [hFFB9], a
	ldh [hFFBB], a
	ld a, $70
	ldh [hFFBA], a
	ld a, [wC163]
	ld [wC162], a
	ld a, $fc
	ld [wC1BB], a
	ld a, $48
	ld [wC326], a
	ld a, $1f
	ld [wC164], a
	ld a, $11
	rst $10
	dwb Call_07_5b10
	ld a, [wC1CE]
	ld [wC1AF], a
	xor a
	ld [wC1CE], a
	ld a, $11
	rst $10
	dwb Call_0b_421e
	ld hl, hFFB6
	inc [hl]
	ret
Jump_11_5e1d:
	ld a, [wC163]
	and $03
	add a, $d1
	ld c, a
	ld a, [wC163]
	srl a
	srl a
	and $07
	add a, $d1
	ld b, a
	ld d, $f8
	ld a, [wC166]
	and a
	jr z, Jump_11_5e3b
	ld d, $fd
Jump_11_5e3b:
	ld hl, wDF01
	ld [hl], $9a
	inc hl
	ld [hl], $03
	inc hl
	ld [hl], $03
	inc hl
	xor a
	ld [hli], a
	ld [hl], b
	inc hl
	ld [hli], a
	ld [hl], d
	inc hl
	ld [hli], a
	ld [hl], c
	ld a, [wC283]
	cp $01
	jr z, Jump_11_5e69
	ld de, wDF0A
	ld hl, Data_11_5b73
	ld bc, $0041
	call Call_1441
	ld hl, hFFB6
	inc [hl]
	inc [hl]
	ret
Jump_11_5e69:
	ld de, wDF0A
	ld hl, Data_11_5b48
	ld bc, $002b
	call Call_1441
	ld a, [wC189]
	cp $00
	jr z, Jump_11_5e87
	ld b, a
	ld hl, wDF16
Jump_11_5e80:
	ld [hl], $2e
	dec hl
	dec hl
	dec b
	jr nz, Jump_11_5e80
Jump_11_5e87:
	ld a, [wC163]
	ld e, a
	sla a
	add a, e
	ld e, a
	ld d, $00
	ld hl, Data_11_6f84
	add hl, de
	ld a, [hli]
	ld [wC19E], a
	ld a, [hli]
	ld [wC19F], a
	ld a, [hl]
	ld [wC1A0], a
	ld de, wC18A
	call Call_3dfb
	ld hl, wDF1B
	ld de, wC34F
	ld b, $06
Jump_11_5eaf:
	ld a, [de]
	ld [hli], a
	inc hl
	inc de
	dec b
	jr nz, Jump_11_5eaf
	ld de, wC19E
	call Call_3dfb
	ld hl, wDF2B
	ld de, wC351
	ld b, $04
Jump_11_5ec4:
	ld a, [de]
	ld [hli], a
	inc hl
	inc de
	dec b
	jr nz, Jump_11_5ec4
	ld hl, hFFB6
	inc [hl]
	ret
Jump_11_5ed0:
	ld hl, wDF01
	ld de, Data_11_5bb4
	ld b, $1f
Jump_11_5ed8:
	ld a, [de]
	ld [hli], a
	inc de
	dec b
	jr nz, Jump_11_5ed8
	ld a, [wC189]
	cp $05
	jr c, Jump_11_5ef7
	ld hl, wDF05
	ld [hl], $46
	inc hl
	inc hl
	ld [hl], $47
	ld hl, wDF14
	ld [hl], $56
	inc hl
	inc hl
	ld [hl], $57
Jump_11_5ef7:
	ld a, [wC18D]
	and a
	jr z, Jump_11_5f0f
	ld hl, wDF09
	ld [hl], $48
	inc hl
	inc hl
	ld [hl], $49
	ld hl, wDF18
	ld [hl], $58
	inc hl
	inc hl
	ld [hl], $59
Jump_11_5f0f:
	ld a, [wC194]
	and a
	jr z, Jump_11_5f27
	ld hl, wDF0D
	ld [hl], $4a
	inc hl
	inc hl
	ld [hl], $4b
	ld hl, wDF1C
	ld [hl], $5a
	inc hl
	inc hl
	ld [hl], $5b
Jump_11_5f27:
	ld hl, hFFB6
	inc [hl]
	inc [hl]
	inc [hl]
	ret
Jump_11_5f2e:
	ld a, [wC1B7]
	cp $01
	jp nz, Jump_11_5f45
	ld de, wDF01
	ld hl, Data_11_5c00
	ld bc, $0010
	call Call_1441
	jp Jump_11_5fda
Jump_11_5f45:
	ld hl, Data_11_5bd3
	ld de, wDF01
	ld bc, $002d
	call Call_1441
	ld de, wC1A9
	ld a, $05
	ldh [hFFA2], a
	ld a, $04
	ldh [hFFA3], a
Jump_11_5f5c:
	ldh a, [hFFA2]
	ld c, a
	ld b, $00
	ld hl, wDF00
	add hl, bc
	ld a, [de]
	ld c, a
	push de
	ldh a, [hFFA5]
	ld e, a
	ldh a, [hFFA4]
	ld d, a
	ld a, [de]
	ld b, a
	pop de
	ld a, $04
	ldh [hFFA6], a
Jump_11_5f75:
	xor a
	ldh [hFFA1], a
	rrc c
	jr nc, Jump_11_5f80
	ld a, $10
	ldh [hFFA1], a
Jump_11_5f80:
	rrc c
	jr nc, Jump_11_5f89
	ldh a, [hFFA1]
	inc a
	ldh [hFFA1], a
Jump_11_5f89:
	ldh a, [hFFA1]
	cp $11
	jr z, Jump_11_5f99
	cp $01
	jr z, Jump_11_5f9d
	cp $10
	jr z, Jump_11_5fa1
	jr Jump_11_5fae
Jump_11_5f99:
	ld a, $8f
	jr Jump_11_5fa3
Jump_11_5f9d:
	ld a, $8e
	jr Jump_11_5fa3
Jump_11_5fa1:
	ld a, $8c
Jump_11_5fa3:
	ld [hl], a
	ldh a, [hFFA3]
	cp $01
	jr nz, Jump_11_5fae
	ld a, $10
	add a, [hl]
	ld [hl], a
Jump_11_5fae:
	push de
	ld de, $000b
	add hl, de
	pop de
	ldh a, [hFFA6]
	dec a
	ldh [hFFA6], a
	jp nz, Jump_11_5f75
	inc de
	push de
	ldh a, [hFFA5]
	ld e, a
	ldh a, [hFFA4]
	ld d, a
	inc de
	ld a, d
	ldh [hFFA4], a
	ld a, e
	ldh [hFFA5], a
	pop de
	ldh a, [hFFA2]
	add a, $02
	ldh [hFFA2], a
	ldh a, [hFFA3]
	dec a
	ldh [hFFA3], a
	jp nz, Jump_11_5f5c
Jump_11_5fda:
	ld hl, hFFB6
	inc [hl]
	ret
Jump_11_5fdf:
	call Call_11_66af
	ld a, e
	and $1c
	ld e, a
	srl a
	add a, e
	ld e, a
	ld d, $00
	ld hl, Data_11_5c10
	add hl, de
	ld e, l
	ld d, h
	ld a, [wC163]
	and $03
	ld b, a
	ld hl, wDF01
Jump_11_5ffb:
	ld a, b
	and a
	jr z, Jump_11_6011
	ld a, [de]
	ld [hli], a
	inc de
	ld a, [de]
	ld [hli], a
	inc de
	ld [hl], $01
	inc hl
	ld [hl], $06
	inc hl
	ld [hl], $1e
	inc hl
	dec b
	jr Jump_11_5ffb
Jump_11_6011:
	ld [hl], $00
	ld hl, hFFB6
	inc [hl]
	ret
Data_11_6018:
	db $48, $40, $50, $48, $38, $38, $58, $58, $48, $50, $58, $58, $58, $60, $48, $50
	db $50, $30, $30, $58, $48, $40, $40, $40, $48, $38, $58, $50, $58, $48, $38, $38
Data_11_6038:
	db $0c, $34, $5c, $88, $1c, $64, $5c, $80, $14, $34, $64, $88, $1c, $3c, $5c, $88
	db $24, $2c, $64, $78, $0c, $34, $5c, $88, $14, $3c, $5c, $88, $64, $4c, $34, $68
	db $48, $48, $48, $48, $40, $40, $50, $50, $50, $50, $48, $48, $40, $40, $38, $38
	db $38, $38, $58, $58, $58, $58, $48, $48, $48, $48, $50, $50, $50, $50, $58, $58
	db $58, $58, $48, $48, $58, $58, $58, $60, $60, $38, $48, $48, $48, $48, $50, $50
	db $48, $48, $50, $50, $50, $50, $48, $40, $40, $30, $30, $30, $30, $30, $30, $48
	db $48, $50, $58, $58, $48, $48, $48, $48, $40, $40, $40, $40, $40, $40, $48, $48
	db $48, $38, $38, $58, $58, $58, $58, $50, $50, $48, $48, $58, $58, $58, $58, $50
	db $48, $48, $48, $48, $40, $38, $38, $38, $38, $04, $0c, $0c, $1c, $24, $34, $2c
	db $5c, $5c, $74, $7c, $88, $04, $0c, $14, $1c, $1c, $64, $44, $5c, $5c, $80, $04
	db $14, $14, $1c, $24, $34, $34, $3c, $44, $64, $64, $88, $04, $0c, $1c, $1c, $2c
	db $34, $3c, $34, $44, $5c, $5c, $7c, $84, $88, $04, $0c, $14, $24, $24, $2c, $34
	db $2c, $24, $14, $2c, $2c, $64, $64, $8c, $74, $6c, $64, $6c, $78, $04, $0c, $0c
	db $1c, $24, $34, $34, $5c, $5c, $88, $04, $14, $14, $24, $3c, $44, $5c, $5c, $74
	db $7c, $88, $04, $14, $24, $64, $64, $6c, $74, $6c, $4c, $4c, $2c, $24, $2c, $34
	db $34, $68
Data_11_612a:
	db $58, $60, $5a, $60, $5e, $60, $60, $60, $64, $60, $68, $60, $6a, $60, $6c, $60
	db $6e, $60, $70, $60, $74, $60, $78, $60, $7a, $60, $7d, $60, $81, $60, $84, $60
	db $88, $60, $8c, $60, $93, $60, $95, $60, $9c, $60, $9e, $60, $a2, $60, $a4, $60
	db $a6, $60, $a8, $60, $ab, $60, $ad, $60, $b1, $60, $b5, $60, $ba, $60, $bf, $60
Data_11_616a:
	db $c1, $60, $c3, $60, $c7, $60, $c9, $60, $cd, $60, $d1, $60, $d3, $60, $d5, $60
	db $d7, $60, $d9, $60, $dd, $60, $e1, $60, $e3, $60, $e6, $60, $ea, $60, $ed, $60
	db $f1, $60, $f5, $60, $fc, $60, $fe, $60, $05, $61, $07, $61, $0b, $61, $0d, $61
	db $0f, $61, $11, $61, $14, $61, $16, $61, $1a, $61, $1e, $61, $23, $61, $28, $61
Data_11_61aa:
	db $44, $40, $48

Call_11_61ad:
	ld a, [wC1B7]
	and $01
	rst $00
JumpTable_11_61b3:
	dw Jump_11_61b7
	dw Jump_11_63cb
Jump_11_61b7:
	ldh a, [hJoypadPressed]
	and $04
	jr z, Jump_11_61cf
	ld a, $45
	ldh [hFFF2], a
	ld a, [wC383]
	xor $01
	ld [wC383], a
	ld a, $11
	rst $10
	dwb Call_0b_421e
Jump_11_61cf:
	call Call_11_6207
	ld a, [wC1C0]
	and a
	jr z, Jump_11_61f0
	ld hl, wC061
	ld a, [hl]
	add a, $08
	ld [hl], a
	ld hl, wC063
	ld [hl], $24
	ld hl, wC065
	ld a, [hl]
	sub $08
	ld [hl], a
	ld hl, wC067
	ld [hl], $24
Jump_11_61f0:
	ld a, [wC283]
	cp $01
	ret z
	call Call_11_62ef
	ld a, [wC1B7]
	and a
	ret nz
	ldh a, [hFrameCounter]
	and $01
	ret nz
	call Call_11_6252
	ret

Call_11_6207:
	ld a, [wC1B9]
	ld d, a
	ld a, [wC1BA]
	ld e, a
	ld a, [wC164]
	dec a
	ld [wC164], a
	cp $06
	jr nc, Jump_11_621f
	ld a, $1f
	ld [wC164], a
Jump_11_621f:
	and $1f
	cp $14
	jr nc, Jump_11_6231
	cp $0e
	jr nc, Jump_11_622d
	ld c, $02
	jr Jump_11_6233
Jump_11_622d:
	ld c, $01
	jr Jump_11_6233
Jump_11_6231:
	ld c, $00
Jump_11_6233:
	ld b, $00
	ld hl, Data_11_61aa
	add hl, bc
	ld b, [hl]
	ld hl, wC060
	ld c, $02
Jump_11_623f:
	ld [hl], d
	inc hl
	ld [hl], e
	inc hl
	ld [hl], b
	inc hl
	ld [hl], $04
	inc hl
	ld a, e
	add a, $08
	ld e, a
	inc b
	inc b
	dec c
	jr nz, Jump_11_623f
	ret

Call_11_6252:
	ld a, [wC1B9]
	ld b, a
	ld a, [wC1BD]
	cp b
	jr nz, Jump_11_62c2
	ld a, [wC1BA]
	ld b, a
	ld a, [wC1BE]
	cp b
	jr nz, Jump_11_62c2
	call Call_11_66af
	ld hl, Data_11_6018
	add hl, de
	ld a, [wC1B9]
	cp [hl]
	jr nz, Jump_11_6283
	ld hl, Data_11_6038
	add hl, de
	ld a, [wC1BA]
	cp [hl]
	jr nz, Jump_11_6283
	ld a, $01
	ld [wC1B8], a
	ret
Jump_11_6283:
	call Call_11_66af
	sla e
	ld c, e
	ld b, d
	ld hl, Data_11_612a
	add hl, bc
	ld e, [hl]
	inc hl
	ld d, [hl]
	ld hl, wC1BF
	inc [hl]
	ld a, [hl]
	ld l, a
	ld h, $00
	add hl, de
	ld a, [hl]
	ld [wC1BD], a
	ld hl, Data_11_616a
	add hl, bc
	ld e, [hl]
	inc hl
	ld d, [hl]
	ld a, [wC1BF]
	ld l, a
	ld h, $00
	add hl, de
	ld a, [wC1BE]
	ld b, a
	ld a, [hl]
	ld [wC1BE], a
	cp b
	jr c, Jump_11_62bd
	xor a
	ld [wC1C0], a
	jr Jump_11_62c2
Jump_11_62bd:
	ld a, $01
	ld [wC1C0], a
Jump_11_62c2:
	ld a, [wC1B9]
	ld b, a
	ld a, [wC1BD]
	cp b
	jr z, Jump_11_62d8
	jr nc, Jump_11_62d4
	ld hl, wC1B9
	dec [hl]
	jr Jump_11_62d8
Jump_11_62d4:
	ld hl, wC1B9
	inc [hl]
Jump_11_62d8:
	ld a, [wC1BA]
	ld b, a
	ld a, [wC1BE]
	cp b
	jr z, Jump_11_62ee
	jr nc, Jump_11_62ea
	ld hl, wC1BA
	dec [hl]
	jr Jump_11_62ee
Jump_11_62ea:
	ld hl, wC1BA
	inc [hl]
Jump_11_62ee:
	ret

Call_11_62ef:
	ldh a, [hFFA0]
	dec a
	ldh [hFFA0], a
	bit 5, a
	jp nz, Jump_11_6323
	ld hl, wC1A9
	ld a, [wC163]
	and $03
	ld c, a
	ld b, $00
	add hl, bc
	ld e, [hl]
	ld a, [wC163]
	srl a
	srl a
	ld c, a
	ld hl, Data_11_52ca
	add hl, bc
	ld a, [hl]
	and e
	jr z, Jump_11_6322
	ldh a, [hFFA0]
	and $1f
	cp $1f
	jr nz, Jump_11_6322
	ld a, $6d
	ldh [hFFF2], a
Jump_11_6322:
	ret
Jump_11_6323:
	ld hl, wC1A9
	ld a, [wC163]
	and $03
	ld c, a
	ld b, $00
	add hl, bc
	ld a, [hl]
	ldh [hFFA1], a
	ld a, [wC163]
	srl a
	srl a
	ld c, a
	and $01
	ldh [hFFA6], a
	ld hl, Data_11_52ca
	add hl, bc
	ld d, [hl]
	ldh a, [hFFA1]
	and d
	jr nz, Jump_11_6354
	ldh a, [hFFA0]
	and $1f
	cp $1f
	jr nz, Jump_11_6354
	ld a, $6d
	ldh [hFFF2], a
Jump_11_6354:
	res 0, c
	ld b, $00
	ld hl, Data_11_52ca
	add hl, bc
	ld d, [hl]
	ld e, $00
	ldh a, [hFFA1]
	and d
	jr z, Jump_11_6366
	ld e, $10
Jump_11_6366:
	inc hl
	ld d, [hl]
	ldh a, [hFFA1]
	and d
	jr z, Jump_11_636e
	inc e
Jump_11_636e:
	ldh a, [hFFA6]
	and a
	jr nz, Jump_11_6382
	ld a, e
	cp $10
	jr nc, Jump_11_637d
	or $10
	ld e, a
	jr Jump_11_638e
Jump_11_637d:
	and $0f
	ld e, a
	jr Jump_11_638e
Jump_11_6382:
	ld a, e
	and $0f
	jr nz, Jump_11_638a
	inc e
	jr Jump_11_638e
Jump_11_638a:
	ld a, e
	and $f0
	ld e, a
Jump_11_638e:
	ld a, [wC163]
	and $18
	add a, $80
	ld b, a
	ld a, [wC163]
	and $03
	sla a
	sla a
	sla a
	add a, $80
	ld c, a
	ld a, e
	cp $11
	jr z, Jump_11_63b5
	cp $01
	jr z, Jump_11_63b9
	cp $10
	jr z, Jump_11_63bd
	ld d, $20
	jr Jump_11_63bf
Jump_11_63b5:
	ld d, $2c
	jr Jump_11_63bf
Jump_11_63b9:
	ld d, $2a
	jr Jump_11_63bf
Jump_11_63bd:
	ld d, $28
Jump_11_63bf:
	ld hl, wC068
	ld [hl], b
	inc hl
	ld [hl], c
	inc hl
	ld [hl], d
	inc hl
	ld [hl], $01
	ret
Jump_11_63cb:
	ld a, [wC168]
	rst $00
JumpTable_11_63cf:
	dw Jump_11_63d7
	dw Jump_11_6430
	dw Jump_11_649e
	dw Jump_11_6537
Jump_11_63d7:
	ld a, [wC326]
	dec a
	ld [wC326], a
	cp $18
	jr nc, Jump_11_63fb
	and $03
	cp $03
	jr nz, Jump_11_63ec
	ld hl, wC1BB
	inc [hl]
Jump_11_63ec:
	ld hl, wC1B9
	ld a, [wC1BB]
	add a, [hl]
	ld [hl], a
	ld b, $4c
	call Call_11_6598
	jr Jump_11_6418
Jump_11_63fb:
	ld b, $10
	call Call_11_6598
	ld hl, wC061
	ld a, [hl]
	add a, $08
	ld [hl], a
	ld hl, wC063
	ld [hl], $24
	ld hl, wC065
	ld a, [hl]
	sub $08
	ld [hl], a
	ld hl, wC067
	ld [hl], $24
Jump_11_6418:
	ld a, [wC326]
	and a
	ret nz
	ld a, $43
	ldh [hFFF2], a
	ld a, $fe
	ld [wC1BB], a
	ld a, $28
	ld [wC326], a
	ld hl, wC168
	inc [hl]
	ret
Jump_11_6430:
	ld a, [wC326]
	dec a
	ld [wC326], a
	cp $13
	jr z, Jump_11_6443
	cp $12
	jr z, Jump_11_6443
	cp $00
	jr nz, Jump_11_6447
Jump_11_6443:
	ld a, $43
	ldh [hFFF2], a
Jump_11_6447:
	ld a, [wC326]
	ld b, a
	cp $20
	jr nc, Jump_11_645d
	cp $14
	jr nc, Jump_11_6465
	cp $0c
	jr nc, Jump_11_6459
	jr Jump_11_6465
Jump_11_6459:
	ld a, $13
	jr Jump_11_645f
Jump_11_645d:
	ld a, $27
Jump_11_645f:
	sub b
	inc a
	ld b, a
	call Call_11_65b6
Jump_11_6465:
	ld hl, wC1B9
	ld a, [wC1BB]
	add a, [hl]
	ld [hl], a
	ld b, $4c
	call Call_11_6598
	ld a, [wC326]
	and a
	jr z, Jump_11_648d
	and $03
	ret nz
	ld a, [wC1BB]
	cp $02
	jr nz, Jump_11_6488
	ld a, $fe
	ld [wC1BB], a
	ret
Jump_11_6488:
	inc a
	ld [wC1BB], a
	ret
Jump_11_648d:
	ld a, $50
	ld [wC326], a
	ld a, $fd
	ld [wC1BB], a
	ld a, $20
	ld hl, wC168
	inc [hl]
	ret
Jump_11_649e:
	ld a, [wC326]
	dec a
	ld [wC326], a
	cp $4f
	jr nz, Jump_11_64ad
	ld a, $43
	ldh [hFFF2], a
Jump_11_64ad:
	ld a, [wC326]
	cp $38
	jr c, Jump_11_6501
	and $03
	cp $03
	jr nz, Jump_11_64be
	ld hl, wC1BB
	inc [hl]
Jump_11_64be:
	ld a, [wC326]
	cp $48
	jr c, Jump_11_64cf
	and $07
	ld b, a
	ld a, $08
	sub b
	ld b, a
	call Call_11_65b6
Jump_11_64cf:
	call Call_11_66af
	ld hl, Data_11_6038
	add hl, de
	ld a, [hl]
	add a, $10
	ld e, a
	ld a, [wC326]
	and $01
	jr nz, Jump_11_64f5
	ld hl, wC1BA
	inc [hl]
	ld a, [wC326]
	bit 1, a
	jr z, Jump_11_64ed
	inc [hl]
Jump_11_64ed:
	ld a, [hl]
	cp e
	jr c, Jump_11_64f2
	ld a, e
Jump_11_64f2:
	ld [wC1BA], a
Jump_11_64f5:
	ld hl, wC1B9
	ld a, [wC1BB]
	add a, [hl]
	ld [hl], a
	ld b, $4c
	jr Jump_11_6522
Jump_11_6501:
	ld bc, Data_11_6619
	ld a, [wC326]
	cp $20
	jr nc, Jump_11_6520
	cp $18
	jr nc, Jump_11_6512
	ld bc, Data_11_6621
Jump_11_6512:
	call Call_11_6639
	ld a, [wC326]
	and $0f
	jr nz, Jump_11_6520
	ld a, $41
	ldh [hFFF4], a
Jump_11_6520:
	ld b, $10
Jump_11_6522:
	call Call_11_6598
	ld a, [wC326]
	and a
	ret nz
	call Call_11_6673
	ld a, $90
	ld [wC326], a
	ld hl, wC168
	inc [hl]
	ret
Jump_11_6537:
	ld a, [wC326]
	dec a
	ld [wC326], a
	cp $78
	jr nc, Jump_11_654b
	cp $60
	jr c, Jump_11_655c
	ld bc, Data_11_6631
	jr Jump_11_6559
Jump_11_654b:
	ld bc, Data_11_6629
	ld a, [wC326]
	and $0f
	jr nz, Jump_11_6559
	ld a, $41
	ldh [hFFF4], a
Jump_11_6559:
	call Call_11_6639
Jump_11_655c:
	ld b, $10
	call Call_11_6598
	ld a, [wC326]
	cp $28
	jr nc, Jump_11_6580
	ld hl, wC061
	ld a, [hl]
	add a, $08
	ld [hl], a
	ld hl, wC063
	ld [hl], $24
	ld hl, wC065
	ld a, [hl]
	sub $08
	ld [hl], a
	ld hl, wC067
	ld [hl], $24
Jump_11_6580:
	ld a, [wC326]
	and a
	ret nz
	ld a, [wC1AF]
	ld [wC1CE], a
	ld hl, wC163
	inc [hl]
	xor a
	ld [wC1B7], a
	ld a, $04
	ldh [hGameState], a
	ret

Call_11_6598:
	ld a, [wC1BA]
	ld e, a
	ld hl, wC060
	ld c, $02
Jump_11_65a1:
	ld a, [wC1B9]
	ld [hli], a
	ld [hl], e
	inc hl
	ld [hl], b
	inc hl
	ld [hl], $04
	inc hl
	inc b
	inc b
	ld a, e
	add a, $08
	ld e, a
	dec c
	jr nz, Jump_11_65a1
	ret

Call_11_65b6:
	call Call_11_66af
	ld hl, Data_11_6018
	add hl, de
	ld a, [hl]
	sub $04
	ld c, a
	ld hl, Data_11_6038
	add hl, de
	ld a, [hl]
	add a, $04
	ld e, a
	ld d, $7e
	ld a, b
	cp $05
	jr c, Jump_11_65d2
	ld d, $34
Jump_11_65d2:
	ld hl, wC06C
	ld a, c
	sub b
	ld [hli], a
	ld a, e
	sub b
	ld [hli], a
	ld [hl], d
	inc hl
	ld [hl], $00
	inc hl
	ld a, c
	sub b
	ld [hli], a
	ld a, e
	add a, b
	ld [hli], a
	ld [hl], d
	inc hl
	ld [hl], $00
	inc hl
	ld [hl], c
	inc hl
	sla b
	ld a, e
	sub b
	ld [hli], a
	ld [hl], d
	inc hl
	ld [hl], $00
	inc hl
	ld [hl], c
	inc hl
	ld a, e
	add a, b
	ld [hli], a
	srl b
	ld [hl], d
	inc hl
	ld [hl], $00
	inc hl
	ld a, c
	add a, b
	ld [hli], a
	ld a, e
	sub b
	ld [hli], a
	ld [hl], d
	inc hl
	ld [hl], $00
	inc hl
	ld a, c
	add a, b
	ld [hli], a
	ld a, e
	add a, b
	ld [hli], a
	ld [hl], d
	inc hl
	ld [hl], $00
	ret
Data_11_6619:
	db $14, $00, $16, $00, $18, $00, $1a, $00
Data_11_6621:
	db $1c, $00, $1e, $00, $30, $00, $32, $00
Data_11_6629:
	db $1a, $20, $18, $20, $16, $20, $14, $20
Data_11_6631:
	db $32, $20, $30, $20, $1e, $20, $1c, $20

Call_11_6639:
	call Call_11_66af
	ld hl, Data_11_6018
	add hl, de
	ld a, [hl]
	ldh [hFFA0], a
	ld hl, Data_11_6038
	add hl, de
	ld a, [hl]
	sub $08
	ld e, a
	ld hl, wC070
	ld d, $04
Jump_11_6650:
	ldh a, [hFFA0]
	ld [hli], a
	ld [hl], e
	inc hl
	ld a, [bc]
	ld [hli], a
	inc bc
	ld a, [bc]
	ld [hli], a
	inc bc
	ld a, e
	add a, $08
	ld e, a
	dec d
	jr nz, Jump_11_6650
	ret
Data_11_6663:
	db $9a, $b0, $9a, $ef, $9a, $f0, $9a, $d0, $9a, $ee, $9a, $90, $9a, $d0, $9a, $6c

Call_11_6673:
	call Call_11_66af
	ld a, e
	and $1c
	srl a
	ld e, a
	ld hl, Data_11_6663
	add hl, de
	ld a, [hli]
	ld d, a
	ld a, [hl]
	ld e, a
	ld c, $28
	ld hl, wDF01
	ld b, $02
Jump_11_668b:
	ld [hl], d
	inc hl
	ld [hl], e
	inc hl
	ld [hl], $02
	inc hl
	ld [hl], $01
	inc hl
	ld [hl], c
	inc c
	inc hl
	ld [hl], $01
	inc hl
	ld [hl], c
	inc hl
	ld a, c
	add a, $0f
	ld c, a
	ld a, e
	add a, $20
	ld e, a
	ld a, d
	adc a, $00
	ld d, a
	dec b
	jr nz, Jump_11_668b
	ld [hl], $00
	ret

Call_11_66af:
	ld a, [wC163]
	ld e, a
	ld a, [wC160]
	and a
	jr z, Jump_11_66d2
	ld a, e
	and $1c
	cp $1c
	jr z, Jump_11_66d2
	cp $00
	jr z, Jump_11_66d2
	bit 2, e
	jr nz, Jump_11_66ce
	ld a, e
	sub $04
	ld e, a
	jr Jump_11_66d2
Jump_11_66ce:
	ld a, e
	add a, $04
	ld e, a
Jump_11_66d2:
	ld d, $00
	ret
Data_11_66d5:
	db $99, $ec, $02, $06, $46, $06, $47, $9a, $0c, $02, $06, $56, $06, $57, $00
Data_11_66e4:
	db $99, $ee, $02, $00, $48, $00, $49, $9a, $0e, $02, $00, $58, $00, $59, $00
Data_11_66f3:
	db $99, $f0, $02, $07, $4a, $07, $4b, $9a, $10, $02, $07, $5a, $07, $5b, $00
Data_11_6702:
	db $9a, $67, $0c, $01, $2c, $01, $f2, $01, $e8, $01, $ee, $01, $eb, $00, $f5, $00
	db $f5, $00, $f5, $00, $f5, $00, $f5, $00, $f5, $21, $2c, $9a, $87, $0c, $01, $3c
	db $00, $f5, $00, $f5, $00, $f5, $01, $eb, $01, $de, $01, $ec, $01, $ee, $01, $e5
	db $01, $ed, $01, $ec, $21, $3c, $9a, $af, $01, $01, $2b, $00
Data_11_673e:
	db $9a, $67, $0c, $01, $2c, $01, $dc, $01, $e8, $01, $e2, $01, $e7, $01, $ec, $00
	db $f5, $00, $f5, $00, $f5, $00, $f5, $00, $f5, $21, $2c, $9a, $87, $0c, $01, $3c
	db $00, $f5, $00, $f5, $00, $f5, $00, $f5, $00, $f5, $00, $f5, $00, $f5, $00, $f5
	db $00, $f5, $00, $f5, $21, $3c, $9a, $af, $01, $01, $2b, $00
Data_11_677a:
	db $9a, $8d, $05, $00, $f5, $01, $e7, $01, $e8, $01, $e7, $01, $de, $00
Data_11_6788:
	db $9a, $67, $0c, $01, $2c, $01, $ec, $01, $dc, $01, $e8, $01, $eb, $01, $de, $00
	db $f5, $00, $f5, $00, $f5, $00, $f5, $00, $f5, $21, $2c, $9a, $87, $0c, $01, $3c
	db $00, $f5, $00, $f5, $00, $f5, $00, $f5, $00, $f5, $00, $f5, $00, $f5, $00, $f5
	db $00, $f5, $00, $f5, $21, $3c, $9a, $af, $01, $01, $2b, $00
Data_11_67c4:
	db $9a, $8b, $07, $00, $f5, $00, $f5, $00, $f5, $00, $f5, $00, $f5, $00, $f5, $01
	db $d0, $00
Data_11_67d6:
	db $9a, $67, $0c, $01, $09, $01, $08, $01, $09, $01, $08, $01, $05, $01, $06, $01
	db $07, $01, $08, $01, $09, $01, $08, $01, $09, $01, $08, $9a, $87, $0c, $01, $f7
	db $01, $f7, $01, $f7, $01, $f7, $01, $15, $01, $16, $01, $17, $01, $f7, $01, $f7
	db $01, $f7, $01, $f7, $01, $f7, $9a, $af, $01, $01, $0d, $00
Data_11_6812:
	db $9a, $67, $0c, $0b, $c1, $0b, $c2, $0b, $c3, $0b, $c4, $0b, $c5, $00, $f4, $00
	db $f4, $0b, $c0, $0b, $c1, $0b, $c2, $0b, $c3, $0b, $b0, $9a, $87, $0c, $0b, $b8
	db $0b, $b9, $0b, $ba, $0b, $bb, $0b, $bc, $0b, $bd, $09, $be, $2b, $b7, $0b, $b8
	db $0b, $b9, $0b, $ba, $0b, $c9, $9a, $af, $01, $0b, $04, $00

Call_11_684e:
	ldh a, [hFFB6]
	rst $00
JumpTable_11_6851:
	dw Jump_11_6857
	dw Jump_11_5e1d
	dw Jump_11_5ed0
Jump_11_6857:
	ld a, $1a
	ld b, $11
	call Call_39f5
	ld a, [wC163]
	and $03
	cp $03
	jr nz, Jump_11_686c
	ld de, Data_11_7620
	jr Jump_11_686f
Jump_11_686c:
	ld de, Data_11_75a0
Jump_11_686f:
	ld a, $1a
	ld b, $11
	call Call_0f28
	ld a, $11
	rst $10
	dwb Call_0b_421e
	call Call_128d
	ld a, [wC163]
	and $03
	cp $03
	jr nz, Jump_11_688d
	ld hl, Data_11_72d0
	jr Jump_11_6890
Jump_11_688d:
	ld hl, Data_11_7000
Jump_11_6890:
	ld a, $1a
	ld b, $11
	ld de, $99c0
	call Call_0f56
	ld a, [wC163]
	ld [wC162], a
	ld a, $60
	ld [wC326], a
	ld a, [wC196]
	ld [wC168], a
	xor a
	ld [wC0C4], a
	ld [wC290], a
	ld [wC325], a
	ldh [hFFB8], a
	ldh [hFFB9], a
	ldh [hFFBB], a
	ld a, $70
	ldh [hFFBA], a
	ld a, $4e
	ld [wC1B9], a
	ld a, $fd
	ld [wC1BB], a
	ld a, [wD30A]
	and $1f
	ld c, a
	ld b, $00
	ld d, $05
Jump_11_68d3:
	rrc c
	jr nc, Jump_11_68d8
	inc b
Jump_11_68d8:
	dec d
	jr nz, Jump_11_68d3
	ld a, b
	ld [wC188], a
	ld a, $11
	rst $10
	dwb Call_03_4148
	ld a, $11
	rst $10
	dwb Call_03_4157
	ld a, $78
	ld [wDE68], a
	ld hl, hFFB6
	inc [hl]
	ret

Call_11_68f5:
	ld a, $11
	rst $10
	dwb Call_03_4157
	call Call_11_6d60
	ld a, [wC168]
	cp $1a
	jr c, Jump_11_690e
	ld a, [wC193]
	and a
	jr z, Jump_11_690e
	call Call_11_6d15
Jump_11_690e:
	call Call_11_6df7
	ld a, [wC168]
	rst $00
JumpTable_11_6915:
	dw Jump_11_6d08
	dw Jump_11_6951
	dw Jump_11_6cf1
	dw Jump_11_6cb0
	dw Jump_11_6cf1
	dw Jump_11_6977
	dw Jump_11_6cf1
	dw Jump_11_699d
	dw Jump_11_6cf1
	dw Jump_11_69e2
	dw Jump_11_6cf1
	dw Jump_11_6a34
	dw Jump_11_6cf1
	dw Jump_11_6cb0
	dw Jump_11_6cf1
	dw Jump_11_6a63
	dw Jump_11_6cf1
	dw Jump_11_6a89
	dw Jump_11_6cf1
	dw Jump_11_6aba
	dw Jump_11_6cf1
	dw Jump_11_6b63
	dw Jump_11_6cf1
	dw Jump_11_6cb0
	dw Jump_11_6cf1
	dw Jump_11_6b85
	dw Jump_11_6cf1
	dw Jump_11_6c47
	dw Jump_11_6c80
	dw Jump_11_6c94
Jump_11_6951:
	ld hl, Data_11_6702
	ld de, wDF01
	ld bc, $003c
	call Call_1441
	ld a, [wC163]
	and $03
	cp $03
	jr nz, Jump_11_6969
	call Call_11_6cd4
Jump_11_6969:
	ld a, $5f
	ldh [hFFF2], a
	ld a, $80
	ld [wC326], a
	ld hl, wC168
	inc [hl]
	ret
Jump_11_6977:
	ld hl, Data_11_673e
	ld de, wDF01
	ld bc, $003c
	call Call_1441
	ld a, [wC163]
	and $03
	cp $03
	jr nz, Jump_11_698f
	call Call_11_6cd4
Jump_11_698f:
	ld a, $5f
	ldh [hFFF2], a
	ld a, $30
	ld [wC326], a
	ld hl, wC168
	inc [hl]
	ret
Jump_11_699d:
	ld hl, Data_11_677a
	ld de, wDF01
	ld bc, $000e
	call Call_1441
	ld a, [wC188]
	cp $00
	jr z, Jump_11_69d4
	cp $05
	jr c, Jump_11_69b9
	ld a, $05
	ld [wC188], a
Jump_11_69b9:
	ld b, a
	ld d, $3b
	ld e, $06
	ld hl, wDF0D
	ld c, $05
Jump_11_69c3:
	ld a, b
	cp $00
	jr nz, Jump_11_69cc
	ld d, $f5
	ld e, $00
Jump_11_69cc:
	ld [hl], d
	dec hl
	ld [hl], e
	dec hl
	dec b
	dec c
	jr nz, Jump_11_69c3
Jump_11_69d4:
	ld a, $5f
	ldh [hFFF2], a
	ld a, $40
	ld [wC326], a
	ld hl, wC168
	inc [hl]
	ret
Jump_11_69e2:
	ld a, [wC188]
	ld b, a
	ld a, [wC189]
	cp b
	jr nc, Jump_11_6a2a
	ld a, [wC188]
	ld [wC189], a
	cp $05
	jr c, Jump_11_6a00
	ld a, [wC163]
	and $1f
	or $80
	ld [wC197], a
Jump_11_6a00:
	ld hl, wDF01
	ld [hl], $9b
	inc hl
	ld [hl], $69
	inc hl
	ld [hl], $05
	inc hl
	ld d, $f4
	ld c, $05
	ld a, [wC189]
	ld b, a
Jump_11_6a14:
	ld a, b
	cp $05
	jr nz, Jump_11_6a1b
	ld d, $2e
Jump_11_6a1b:
	ld [hl], $06
	inc hl
	ld [hl], d
	inc hl
	inc b
	dec c
	jr nz, Jump_11_6a14
	ld [hl], $00
	ld a, $67
	ldh [hFFF2], a
Jump_11_6a2a:
	ld a, $40
	ld [wC326], a
	ld hl, wC168
	inc [hl]
	ret
Jump_11_6a34:
	ld a, [wC188]
	cp $05
	jr c, Jump_11_6a5d
	ld de, wDF01
	ld hl, Data_11_66d5
	ld bc, $000f
	call Call_1441
	ld a, $66
	ldh [hFFF2], a
	ld a, $00
	ld [wC325], a
	ld a, $70
	ld [wC290], a
	ld [wC326], a
	ld hl, wC168
	inc [hl]
	ret
Jump_11_6a5d:
	ld a, $0d
	ld [wC168], a
	ret
Jump_11_6a63:
	ld hl, Data_11_6788
	ld de, wDF01
	ld bc, $003c
	call Call_1441
	ld a, [wC163]
	and $03
	cp $03
	jr nz, Jump_11_6a7b
	call Call_11_6cd4
Jump_11_6a7b:
	ld a, $5f
	ldh [hFFF2], a
	ld a, $30
	ld [wC326], a
	ld hl, wC168
	inc [hl]
	ret
Jump_11_6a89:
	ld hl, Data_11_67c4
	ld de, wDF01
	ld bc, $0012
	call Call_1441
	ld de, wC17A
	call Call_3dfb
	ld hl, wDF04
	ld de, wC34F
	ld b, $06
Jump_11_6aa3:
	ld [hl], $01
	inc hl
	ld a, [de]
	ld [hli], a
	inc de
	dec b
	jr nz, Jump_11_6aa3
	ld a, $5f
	ldh [hFFF2], a
	ld a, $60
	ld [wC326], a
	ld hl, wC168
	inc [hl]
	ret
Jump_11_6aba:
	ld de, wC18C
	ld hl, wC17C
	ld c, $03
Jump_11_6ac2:
	ld a, [de]
	ld b, a
	ld a, [hl]
	cp b
	jp c, Jump_11_6b58
	jr nz, Jump_11_6ad0
	dec de
	dec hl
	dec c
	jr nz, Jump_11_6ac2
Jump_11_6ad0:
	ld a, [wC17A]
	ld [wC18A], a
	ld a, [wC17B]
	ld [wC18B], a
	ld a, [wC17C]
	ld [wC18C], a
	ld hl, wDF01
	ld [hl], $9b
	inc hl
	ld [hl], $a7
	inc hl
	ld [hl], $06
	inc hl
	ld de, wC34F
	ld b, $06
Jump_11_6af3:
	ld [hl], $00
	inc hl
	ld a, [de]
	ld [hli], a
	inc de
	dec b
	jr nz, Jump_11_6af3
	ld [hl], $00
	ld a, $67
	ldh [hFFF2], a
	ld a, [wC1A4]
	cp $3f
	jr nz, Jump_11_6b19
	ld a, [wC1A5]
	cp $42
	jr nz, Jump_11_6b19
	ld a, [wC1A6]
	cp $0f
	jr nz, Jump_11_6b19
	jr Jump_11_6b1e
Jump_11_6b19:
	ld a, $01
	ld [wC1A7], a
Jump_11_6b1e:
	ld a, [wC18D]
	and a
	jr nz, Jump_11_6b4e
	ld de, wC1A0
	ld hl, wC18C
	ld c, $03
Jump_11_6b2c:
	ld a, [de]
	ld b, a
	ld a, [hl]
	cp b
	jp c, Jump_11_6b58
	jr nz, Jump_11_6b3a
	dec de
	dec hl
	dec c
	jr nz, Jump_11_6b2c
Jump_11_6b3a:
	ld a, $01
	ld [wC18D], a
	ld a, [wC163]
	and $1f
	or $40
	ld b, a
	ld a, [wC197]
	or b
	ld [wC197], a
Jump_11_6b4e:
	ld a, $40
	ld [wC326], a
	ld hl, wC168
	inc [hl]
	ret
Jump_11_6b58:
	ld a, $20
	ld [wC326], a
	ld a, $16
	ld [wC168], a
	ret
Jump_11_6b63:
	ld de, wDF01
	ld hl, Data_11_66e4
	ld bc, $000f
	call Call_1441
	ld a, $66
	ldh [hFFF2], a
	ld a, $01
	ld [wC325], a
	ld a, $70
	ld [wC290], a
	ld [wC326], a
	ld hl, wC168
	inc [hl]
	ret
Jump_11_6b85:
	ld a, [wC193]
	and a
	jr nz, Jump_11_6b96
	ld a, $01
	ld [wC326], a
	ld a, $1c
	ld [wC168], a
	ret
Jump_11_6b96:
	ldh a, [hJoypadPressed]
	and $01
	jr z, Jump_11_6bab
	xor a
	ld [wC326], a
	ld a, $5c
	ld [wC1B9], a
	ld e, $54
	ld b, $58
	jr Jump_11_6c1a
Jump_11_6bab:
	ld e, $54
	ld b, $4c
	ld a, [wC326]
	dec a
	ld [wC326], a
	cp $f2
	jr nc, Jump_11_6bf3
	cp $b8
	jr nc, Jump_11_6c1a
	cp $40
	jr nc, Jump_11_6bdf
	cp $28
	jr nc, Jump_11_6bca
	ld b, $58
	jr Jump_11_6c1a
Jump_11_6bca:
	and $03
	cp $03
	jr nz, Jump_11_6bd4
	ld a, $47
	ldh [hFFF4], a
Jump_11_6bd4:
	ld a, [wC326]
	bit 2, a
	jr nz, Jump_11_6c1a
	inc e
	inc e
	jr Jump_11_6c1a
Jump_11_6bdf:
	and $0f
	cp $0f
	jr nz, Jump_11_6be9
	ld a, $47
	ldh [hFFF4], a
Jump_11_6be9:
	ld a, [wC326]
	bit 4, a
	jr nz, Jump_11_6c1a
	inc e
	jr Jump_11_6c1a
Jump_11_6bf3:
	ld a, [wC326]
	cp $ff
	jr nz, Jump_11_6bfe
	ld a, $4f
	ldh [hFFF2], a
Jump_11_6bfe:
	ld a, [wC326]
	and $0e
	ld c, a
	ld a, e
	sub c
	ld e, a
	ld a, [wC326]
	bit 0, a
	jr z, Jump_11_6c12
	ld hl, wC1BB
	inc [hl]
Jump_11_6c12:
	ld hl, wC1B9
	ld a, [wC1BB]
	add a, [hl]
	ld [hl], a
Jump_11_6c1a:
	ld hl, wC048
	ld c, $02
Jump_11_6c1f:
	ld a, [wC1B9]
	ld [hli], a
	ld [hl], e
	inc hl
	ld [hl], b
	inc hl
	ld [hl], $07
	inc hl
	ld a, e
	add a, $08
	ld e, a
	inc b
	inc b
	dec c
	jr nz, Jump_11_6c1f
	ld a, [wC326]
	and a
	jr z, Jump_11_6c3a
	ret
Jump_11_6c3a:
	ld a, $ff
	ld [wC326], a
	xor a
	ldh [hFFB6], a
	ld a, $1f
	ldh [hGameState], a
	ret
Jump_11_6c47:
	ld de, wDF01
	ld hl, Data_11_66f3
	ld bc, $000f
	call Call_1441
	ld a, $66
	ldh [hFFF2], a
	ld a, [wC194]
	and a
	jr nz, Jump_11_6c6c
	ld a, [wC163]
	and $1f
	or $20
	ld b, a
	ld a, [wC197]
	or b
	ld [wC197], a
Jump_11_6c6c:
	ld a, $02
	ld [wC325], a
	ld a, $70
	ld [wC290], a
	ld a, $80
	ld [wC326], a
	ld hl, wC168
	inc [hl]
	ret
Jump_11_6c80:
	ldh a, [hJoypadPressed]
	and $01
	ret z
	ld a, $74
	ld [wDE68], a
	ld a, $c0
	ld [wC326], a
	ld hl, wC168
	inc [hl]
	ret
Jump_11_6c94:
	ld a, [wC326]
	dec a
	ld [wC326], a
	ret nz
	ld a, $11
	rst $10
	dwb Call_07_5bb7
	call Call_11_539e
	ld a, $11
	rst $10
	dwb Call_07_57ef
	ld a, $1d
	ldh [hGameState], a
	ret
Jump_11_6cb0:
	ld a, [wC163]
	and $03
	cp $03
	jr nz, Jump_11_6cbe
	ld hl, Data_11_6812
	jr Jump_11_6cc1
Jump_11_6cbe:
	ld hl, Data_11_67d6
Jump_11_6cc1:
	ld de, wDF01
	ld bc, $003c
	call Call_1441
	ld a, $30
	ld [wC326], a
	ld hl, wC168
	inc [hl]
	ret

Call_11_6cd4:
	ld a, $0b
	ld hl, wDF04
	ld [hl], a
	ld hl, wDF1A
	ld [hli], a
	ld [hl], $2d
	ld hl, wDF1F
	ld [hl], a
	ld hl, wDF35
	ld [hli], a
	ld [hl], $3d
	ld hl, wDF3A
	ld [hli], a
	ld [hl], $2b
	ret
Jump_11_6cf1:
	ld a, [wC326]
	dec a
	ld [wC326], a
	jr z, Jump_11_6d03
	ldh a, [hJoypadPressed]
	and $01
	ret z
	xor a
	ld [wC326], a
Jump_11_6d03:
	ld hl, wC168
	inc [hl]
	ret
Jump_11_6d08:
	ld a, [wC326]
	dec a
	ld [wC326], a
	ret nz
	ld hl, wC168
	inc [hl]
	ret

Call_11_6d15:
	ld d, $54
	ld e, $53
	ld b, $50
	ld c, $05
	ld a, [wC164]
	dec a
	ld [wC164], a
	bit 4, a
	jr nz, Jump_11_6d30
	ld d, $4c
	ld e, $50
	ld b, $38
	ld c, $04
Jump_11_6d30:
	ld hl, wC048
	ld a, $02
	ldh [hFF97], a
Jump_11_6d37:
	ld [hl], d
	inc hl
	ld [hl], e
	inc hl
	ld [hl], b
	inc hl
	ld [hl], $07
	inc hl
	ld a, e
	add a, $08
	ld e, a
	inc b
	inc b
	ld [hl], d
	inc hl
	ld [hl], e
	inc hl
	ld [hl], b
	inc hl
	ld [hl], $05
	inc hl
	ld a, d
	add a, $10
	ld d, a
	ld a, e
	sub c
	ld e, a
	inc b
	inc b
	ldh a, [hFF97]
	dec a
	ldh [hFF97], a
	jr nz, Jump_11_6d37
	ret

Call_11_6d60:
	ld a, [wC168]
	cp $02
	jr z, Jump_11_6d79
	cp $06
	jr z, Jump_11_6d79
	cp $08
	jr z, Jump_11_6d79
	cp $10
	jr z, Jump_11_6d79
	cp $12
	jr z, Jump_11_6d79
	jr Jump_11_6d84
Jump_11_6d79:
	ld a, [wC326]
	bit 3, a
	jr z, Jump_11_6d84
	ld b, $10
	jr Jump_11_6d86
Jump_11_6d84:
	ld b, $5c
Jump_11_6d86:
	ld d, $48
	ld e, $88
	ld hl, wC030
	ld c, $02
Jump_11_6d8f:
	ld [hl], d
	inc hl
	ld [hl], e
	inc hl
	ld [hl], b
	inc hl
	ld [hl], $06
	inc hl
	ld a, e
	add a, $08
	ld e, a
	ld [hl], d
	inc hl
	ld [hl], e
	inc hl
	ld [hl], b
	inc hl
	ld [hl], $26
	inc hl
	ld a, d
	add a, $10
	ld d, a
	ld a, e
	sub $08
	ld e, a
	inc b
	inc b
	dec c
	jr nz, Jump_11_6d8f
	ld [hl], $55
	inc hl
	ld [hl], $8c
	inc hl
	ld [hl], $7c
	inc hl
	ld [hl], $00
	ret
	db $99, $ec, $02, $06, $80, $06, $81, $9a, $0c, $02, $06, $90, $06, $91, $00, $99
	db $ee, $02, $00, $82, $00, $83, $9a, $0e, $02, $00, $92, $00, $93, $00, $99, $f0
	db $02, $07, $84, $07, $85, $9a, $10, $02, $07, $94, $07, $95, $00
Data_11_6deb:
	db $d5, $66, $e4, $66, $f3, $66
Data_11_6df1:
	db $be, $6d, $cd, $6d, $dc, $6d

Call_11_6df7:
	ld a, [wC290]
	cp $00
	jr z, Jump_11_6e2e
	and $0f
	jr nz, Jump_11_6e27
	ld a, [wC290]
	bit 4, a
	jr nz, Jump_11_6e0e
	ld hl, Data_11_6df1
	jr Jump_11_6e11
Jump_11_6e0e:
	ld hl, Data_11_6deb
Jump_11_6e11:
	ld a, [wC325]
	sla a
	ld c, a
	ld b, $00
	add hl, bc
	ld c, [hl]
	inc hl
	ld h, [hl]
	ld l, c
	ld de, wDF01
	ld bc, $000f
	call Call_1441
Jump_11_6e27:
	ld a, [wC290]
	dec a
	ld [wC290], a
Jump_11_6e2e:
	ret

Call_11_6e2f:
	ldh a, [hFFB6]
	rst $00
JumpTable_11_6e32:
	dw Jump_11_6e36
	dw Jump_11_6e7d
Jump_11_6e36:
	call DisableLCD
	ld a, $00
	ldh [rIE], a
	ld a, $1c
	ld b, $11
	call Call_39f5
	ld a, $1c
	ld b, $11
	ld de, Data_11_75e0
	call Call_0f28
	ld a, $1c
	ld b, $11
	ld de, $99c0
	ld hl, Data_11_72d0
	call Call_0f56
	ld a, $00
	ldh [hFFB8], a
	ldh [hFFB9], a
	ldh [hFFBB], a
	ld a, $70
	ldh [hFFBA], a
	ld a, $80
	ld [wC326], a
	ld a, $61
	ldh [hFFF2], a
	ld a, $01
	ldh [rIE], a
	ld a, $87
	ldh [rLCDC], a
	ld hl, hFFB6
	inc [hl]
	ret
Jump_11_6e7d:
	ldh a, [hJoypadPressed]
	and $09
	jr nz, Jump_11_6e8d
	ld a, [wC326]
	dec a
	ld [wC326], a
	jr z, Jump_11_6e8d
	ret
Jump_11_6e8d:
	ld a, $01
	ld [wC326], a
	xor a
	ld [wC164], a
	ld a, $1a
	ld [wC196], a
	ld a, $20
	ldh [hGameState], a
	ret
Data_11_6ea0:
	db $9a, $66, $07, $00, $e6, $00, $da, $00, $eb, $00, $e2, $00, $e8, $00, $f4, $00
	db $d2
Data_11_6eb1:
	db $9a, $e8, $03, $00, $d1, $00, $f8, $00, $d1, $00

Call_11_6ebb:
	ldh a, [hFFB8]
	ld [wC175], a
	ldh a, [hFFBA]
	ld [wC176], a
	call DisableLCD
	ld a, $00
	ldh [rIE], a
	ld a, $0e
	ld b, $11
	call Call_39f5
	ld a, $11
	ld b, a
	ld de, Data_11_5c40
	call Call_0f28
	ld a, $11
	rst $10
	dwb Call_0b_421e
	call Call_128d
	ld a, $00
	ldh [hFFB8], a
	ldh [hFFB9], a
	ldh [hFFBB], a
	ld [wC162], a
	ld [wC1EF], a
	ld [wC182], a
	ld [wC1B3], a
	ld a, $01
	ldh [hFFA6], a
	ld a, $70
	ldh [hFFBA], a
	ld de, wDF01
	ld hl, Data_11_6ea0
	ld bc, $001b
	call Call_1441
	ld a, $11
	call Call_1480
	ld a, $03
	ldh [rIE], a
	ld a, $87
	ldh [rLCDC], a
	ld a, $ff
	ld [wDE68], a
	ld hl, hGameState
	inc [hl]
	ret

Call_11_6f24:
	ldh a, [hJoypadHeld]
	and $c0
	jr nz, Jump_11_6f2f
	ld a, $01
	ldh [hFFA6], a
	ret
Jump_11_6f2f:
	ldh a, [hFFA6]
	dec a
	ldh [hFFA6], a
	and $07
	jr nz, Jump_11_6f83
	ldh a, [hJoypadHeld]
	and $80
	jr nz, Jump_11_6f4f
	ld a, [wC162]
	inc a
	ld [wC162], a
	cp $34
	jr c, Jump_11_6f5f
	xor a
	ld [wC162], a
	jr Jump_11_6f5f
Jump_11_6f4f:
	ld a, [wC162]
	dec a
	ld [wC162], a
	cp $ff
	jr nz, Jump_11_6f5f
	ld a, $33
	ld [wC162], a
Jump_11_6f5f:
	ld de, wDF01
	ld hl, Data_11_6eb1
	ld bc, $000a
	call Call_1441
	ld a, [wC162]
	srl a
	srl a
	add a, $d1
	ld hl, wDF05
	ld [hl], a
	ld a, [wC162]
	and $03
	add a, $d1
	ld hl, wDF09
	ld [hl], a
Jump_11_6f83:
	ret
Data_11_6f84:
	db $80, $0c, $00, $d8, $0e, $00, $60, $09, $00, $14, $05, $00, $a0, $0f, $00, $c4
	db $09, $00, $fc, $08, $00, $78, $05, $00, $94, $11, $00, $34, $21, $00, $fc, $08
	db $00, $14, $05, $00, $80, $0c, $00, $e4, $0c, $00, $60, $09, $00, $a4, $06, $00
	db $40, $1f, $00, $10, $0e, $00, $fc, $08, $00, $14, $05, $00, $80, $0c, $00, $b8
	db $0b, $00, $34, $08, $00, $b0, $04, $00, $80, $0c, $00, $60, $09, $00, $f0, $0a
	db $00, $40, $06, $00, $a0, $0f, $00, $f0, $0a, $00, $f0, $0a, $00, $08, $07, $00
	db $c9
	ds 27, $00
Data_11_7000:
	ds 720, $00
Data_11_72d0:
	ds 720, $00
Data_11_75a0:
	ds 64, $00
Data_11_75e0:
	ds 64, $00
Data_11_7620:
	ds 2528, $00
