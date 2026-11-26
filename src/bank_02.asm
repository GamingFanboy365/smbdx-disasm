; Disassembled from Super Mario Bros. Deluxe (USA, Europe)
SECTION "ROM Bank $02", ROMX[$4000], BANK[$02]


Func_02_4000:
	ret
Data_02_4001:
	db $00, $00, $06, $00
Data_02_4005:
	db $c0, $40

Call_02_4007:
	xor a
	ldh [hFF97], a
	ld bc, $0000
Jump_02_400d:
	ld hl, wD000
	add hl, bc
	ld a, [hl]
	and a
	jr z, Jump_02_4023
	ld hl, wD00F
	add hl, bc
	ld a, [hl]
	cp $0d
	jr nz, Jump_02_4023
	ldh a, [hFF97]
	inc a
	ldh [hFF97], a
Jump_02_4023:
	inc c
	ld a, c
	cp $0f
	jr nz, Jump_02_400d
	ldh a, [hFF97]
	cp $02
	jp nc, Jump_02_40a5

Call_02_4030:
	ld a, $0d
	call Call_26be
	jr c, Jump_02_40a5
	ld a, e
	and $01
	ldh [hFF99], a
	ld a, [wC1C3]
	ld c, a
	ld b, $00
	ld hl, Data_02_4001
	add hl, bc
	ldh a, [hFFA7]
	add a, [hl]
	ldh [hFF97], a
	inc hl
	ldh a, [hFFA8]
	adc a, [hl]
	ldh [hFF98], a
	ld hl, hFF97
	ldh a, [hFF99]
	add a, [hl]
	ld [hl], a
	ld hl, hFF98
	ld a, $00
	adc a, [hl]
	ld [hl], a
	ld hl, wD01E
	add hl, de
	ldh a, [hFF97]
	ld [hl], a
	ld hl, wD02D
	add hl, de
	ldh a, [hFF98]
	ld [hl], a
	ld hl, wD04B
	add hl, de
	push hl
	ld hl, wD03C
	add hl, de
	ldh a, [hFFA9]
	add a, $05
	ld [hl], a
	pop hl
	ldh a, [hFFAA]
	adc a, $00
	ld [hl], a
	ld a, [wC1C3]
	srl a
	ld c, a
	ld b, $00
	ld hl, Data_02_4005
	add hl, bc
	ld a, [hl]
	ld hl, wD05A
	add hl, de
	ld [hl], a
	ld hl, wD069
	add hl, de
	ld [hl], $40
	ld hl, wD0FF
	add hl, de
	ld a, [wC366]
	ld [hl], a
	ld a, $48
	ldh [hFFF2], a
Jump_02_40a5:
	rst $18

Func_02_40a6:
	call Call_25cb
	jp c, Jump_02_40c5
	call Call_2920
	jp c, Jump_02_40c5
	call Call_29da
	ld hl, wD186
	add hl, bc
	ld a, [hl]
	and a
	jr z, Jump_02_40c2
	call Call_02_4359
	jr Jump_02_40c5
Jump_02_40c2:
	call Call_02_4183
Jump_02_40c5:
	ld hl, wD186
	add hl, bc
	ld a, [hl]
	and a
	jr z, Jump_02_40d2
	call Call_02_43ef
	jr Jump_02_40d5
Jump_02_40d2:
	call Call_02_4383
Jump_02_40d5:
	ret

Call_02_40d6:
	ld hl, wD195
	add hl, de
	ld a, [hl]
	jr nz, Jump_02_4127
	ld hl, wD285
	add hl, de
	ld [hl], $1e
	push de
	ld a, [wC1A8]
	cp $02
	jr nz, Jump_02_40f6
	ld hl, wD285
	add hl, de
	ld [hl], $22
	call Call_243a
	jr Jump_02_40f9
Jump_02_40f6:
	call Call_218b
Jump_02_40f9:
	pop hl
	rl a
	ldh [hFF97], a
	ld a, l
	ldh [hFF98], a
	ldh a, [hFF97]
	and $01
	jr nz, Jump_02_416f
	ld a, [wC1A8]
	cp $02
	jr z, Jump_02_416f
	ld d, $00
	ldh a, [hFF98]
	ld e, a
	ld hl, wD285
	add hl, de
	ld [hl], $0a
	push de
	call Call_218b
	pop hl
	rl a
	ldh [hFF97], a
	ld a, l
	ldh [hFF98], a
	jr Jump_02_416f
Jump_02_4127:
	ld hl, wD285
	add hl, de
	ld [hl], $1f
	push de
	ld a, [wC1A8]
	cp $02
	jr nz, Jump_02_4140
	ld hl, wD285
	add hl, de
	ld [hl], $22
	call Call_243a
	jr Jump_02_4143
Jump_02_4140:
	call Call_218b
Jump_02_4143:
	pop hl
	rl a
	ldh [hFF97], a
	ld a, l
	ldh [hFF98], a
	ldh a, [hFF97]
	and $01
	jr nz, Jump_02_416f
	ld a, [wC1A8]
	cp $02
	jr z, Jump_02_416f
	ld d, $00
	ldh a, [hFF98]
	ld e, a
	ld hl, wD285
	add hl, de
	ld [hl], $20
	push de
	call Call_218b
	pop hl
	rl a
	ldh [hFF97], a
	ld a, l
	ldh [hFF98], a
Jump_02_416f:
	ldh a, [hFF98]
	ld c, a
	ld b, $00
	ld hl, wD285
	add hl, bc
	ld [hl], $0a
	ld a, [wC414]
	ld c, a
	ldh a, [hFF97]
	srl a
	ret

Call_02_4183:
	call Call_1a3d
	call Call_1a79
	ld hl, wD069
	add hl, bc
	ld a, $05
	add a, [hl]
	bit 7, a
	jr nz, Jump_02_419b
	cp $30
	jp c, Jump_02_419b
	ld a, $30
Jump_02_419b:
	ld [hl], a
	ld a, $02
	rst $10
	dwb Call_07_4155
	ld hl, wD04B
	add hl, bc
	ld a, [hl]
	bit 7, a
	jp nz, Jump_02_42d6
	ld de, $0000
	ld hl, wD00F
Jump_02_41b2:
	ld a, [hli]
	cp $1a
	jr nz, Jump_02_41bf
	call Call_02_40d6
	jp nc, Jump_02_42d6
	jr Jump_02_41d7
Jump_02_41bf:
	inc e
	ld a, e
	cp $0f
	jr nz, Jump_02_41b2
	ld a, [wC1A8]
	cp $02
	jr nz, Jump_02_41d1
	call Call_243a
	jr Jump_02_41d4
Jump_02_41d1:
	call Call_218b
Jump_02_41d4:
	jp nc, Jump_02_42d6
Jump_02_41d7:
	ld hl, wD04B
	add hl, de
	ld a, [hl]
	and a
	jp nz, Jump_02_42d6
	ld hl, wD1A4
	add hl, de
	ld a, [hl]
	and a
	jp nz, Jump_02_42d6
	xor a
	ldh [hFFA6], a
	ld hl, wD2A3
	add hl, de
	ld a, [hl]
	bit 1, a
	jp nz, Jump_02_42c4
	bit 2, a
	jp z, Jump_02_42d6
	bit 3, a
	jr z, Jump_02_420c
	and $f0
	swap a
	ld hl, wD186
	add hl, de
	ld [hl], a
	ld a, $01
	ldh [hFFA6], a
Jump_02_420c:
	ld hl, wD00F
	add hl, de
	ld a, [hl]
	cp $2e
	jr z, Jump_02_4225
	cp $2c
	jr z, Jump_02_4225
	cp $23
	jr z, Jump_02_4225
	cp $05
	jr c, Jump_02_4228
	cp $09
	jr nc, Jump_02_4228
Jump_02_4225:
	xor a
	jr Jump_02_4237
Jump_02_4228:
	ld a, $12
	ldh [hFF97], a
	ld hl, wD05A
	add hl, bc
	ld a, [hl]
	bit 7, a
	jr z, Jump_02_4239
	ld a, $ee
Jump_02_4237:
	ldh [hFF97], a
Jump_02_4239:
	ld hl, wD05A
	add hl, de
	ldh a, [hFF97]
	ld [hl], a
	ldh a, [hFFA6]
	and a
	jr z, Jump_02_4256
	ld hl, wD00F
	add hl, de
	ld a, [hl]
	cp $17
	jr nz, Jump_02_427f
	ld hl, wD069
	add hl, de
	ld [hl], $ce
	jr Jump_02_427f
Jump_02_4256:
	push de
	push bc
	ld c, e
	ld b, d
	call Call_19c1
	pop bc
	pop de
	ld hl, wD00F
	add hl, de
	ld a, [hl]
	cp $2c
	jr z, Jump_02_4274
	cp $23
	jr z, Jump_02_4278
	cp $05
	jr c, Jump_02_427f
	cp $09
	jr nc, Jump_02_427f
Jump_02_4274:
	ld a, $ec
	jr Jump_02_427a
Jump_02_4278:
	ld a, $d4
Jump_02_427a:
	ld hl, wD069
	add hl, de
	ld [hl], a
Jump_02_427f:
	ld hl, wD2B2
	add hl, de
	ld a, [hl]
	and $0f
	cp $00
	jr z, Jump_02_42ec
	push bc
	dec a
	ld c, a
	ld b, $00
	sla c
	sla c
	ld hl, $2f1e
	add hl, bc
	ld bc, $0003
	add hl, bc
	ld a, [hl]
	cp $00
	jr z, Jump_02_42c1
	dec a
	ldh [hFF9B], a
	sla a
	ld c, a
	ld b, $00
	ld hl, $2f4b
	add hl, bc
	ld a, [hli]
	ldh [hFF97], a
	ld a, [hl]
	ldh [hFF98], a
	call Call_2e30
	ld c, e
	ld b, d
	call Call_2ed7
	ld a, $45
	ldh [hFFF2], a
	call Call_02_7c62
Jump_02_42c1:
	pop bc
	jr Jump_02_42ec
Jump_02_42c4:
	ld hl, wD00F
	add hl, de
	ld a, [hl]
	cp $25
	jr z, Jump_02_42ec
	cp $31
	jr z, Jump_02_42ec
	xor a
	ldh [hFF97], a
	jr Jump_02_42f0
Jump_02_42d6:
	ld hl, wD04B
	add hl, bc
	ld a, [hl]
	bit 7, a
	jr nz, Jump_02_432a
	ld a, $04
	ldh [hFFA3], a
	ld a, $04
	ldh [hFFA4], a
	call Call_1c71
	jr nc, Jump_02_432a
Jump_02_42ec:
	ld a, $01
	ldh [hFF97], a
Jump_02_42f0:
	ld hl, wD186
	add hl, bc
	inc [hl]
	ld hl, wD177
	add hl, bc
	ld [hl], $00
	ld hl, wD096
	add hl, bc
	ld [hl], $02
	ld hl, wD05A
	add hl, bc
	ld a, [hl]
	bit 7, a
	jr z, Jump_02_431c
	ld hl, wD02D
	add hl, bc
	push hl
	ld hl, wD01E
	add hl, bc
	ld a, [hl]
	sub $06
	ld [hl], a
	pop hl
	ld a, [hl]
	sbc a, $00
	ld [hl], a
Jump_02_431c:
	ldh a, [hFF97]
	and a
	ret z
	ldh a, [hFFF2]
	cp $45
	ret z
	ld a, $43
	ldh [hFFF2], a
	ret
Jump_02_432a:
	call Call_1bcf
	ldh a, [hFFA5]
	and $01
	jr z, Jump_02_434a
	ld hl, wD03C
	add hl, bc
	ld a, [hl]
	and $f8
	ld [hl], a
	ld hl, wD069
	add hl, bc
	ld [hl], $d8
	call Call_10e4
	and $01
	jr z, Jump_02_434a
	ld [hl], $e0
Jump_02_434a:
	ldh a, [hFrameCounter]
	and $03
	ret nz
	ld hl, wD177
	add hl, bc
	ld a, [hl]
	inc a
	and $03
	ld [hl], a
	ret

Call_02_4359:
	ld hl, wD096
	add hl, bc
	ld a, [hl]
	dec a
	ld [hl], a
	jr nz, Jump_02_437a
	ld [hl], $02
	ld hl, wD177
	add hl, bc
	ld a, [hl]
	inc a
	ld [hl], a
	cp $03
	jr nz, Jump_02_437a
	xor a
	ld hl, wD000
	add hl, bc
	ld [hl], a
	ld hl, wD00F
	add hl, bc
	ld [hl], a
Jump_02_437a:
	ret
Data_02_437b:
	db $5c, $06, $5e, $06, $5c, $66, $5e, $66

Call_02_4383:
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
	ld d, $00
	ld hl, wD177
	add hl, bc
	ld a, [hl]
	ld e, a
	sla e
	and $02
	jr nz, Jump_02_43b1
	ld hl, wD03C
	add hl, bc
	ld a, [hl]
	ldh [hFF97], a
	pop hl
	ld a, [hl]
	ldh [hFF9B], a
	jr Jump_02_43c0
Jump_02_43b1:
	ld hl, wD03C
	add hl, bc
	ld a, [hl]
	sub $08
	ldh [hFF97], a
	pop hl
	ld a, [hl]
	sbc a, $00
	ldh [hFF9B], a
Jump_02_43c0:
	ldh a, [hFF97]
	add a, $10
	ldh [hFFA5], a
	ldh a, [hFF9B]
	adc a, $00
	ldh [hFFA6], a
	ld hl, hFFBA
	ldh a, [hFFA5]
	sub [hl]
	ld hl, hFFBB
	ldh a, [hFFA6]
	sbc a, [hl]
	bit 7, a
	ret nz
	ld hl, Data_02_437b
	add hl, de
	call Call_2861
	ret
Data_02_43e3:
	db $20, $06, $20, $26, $1e, $06, $1e, $26, $1c, $06, $1c, $26

Call_02_43ef:
	ld hl, wD177
	add hl, bc
	ld a, [hl]
	cp $03
	jr z, Jump_02_4406
	sla a
	sla a
	ld e, a
	ld d, $00
	ld hl, Data_02_43e3
	add hl, de
	call Call_27bd
Jump_02_4406:
	ret
Data_02_4407:
	db $01, $26, $04, $25, $40, $3f, $41, $55, $3e, $77, $78, $79, $7e, $7f, $76, $74
	db $75, $96
Data_02_4419:
	db $00, $00, $04, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00
	db $00, $00

Call_02_442b:
	ld a, $01
	call Call_26be
	jr nc, Jump_02_444e
	ld de, $0000
	ld hl, wD00F
Jump_02_4438:
	ld a, [hli]
	cp $1e
	jr nz, Jump_02_4446
	inc e
	ld a, e
	cp $0f
	jr nz, Jump_02_4438
	jp Jump_02_44e6
Jump_02_4446:
	ld hl, wD000
	add hl, de
	ld [hl], $00
	jr Call_02_442b
Jump_02_444e:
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
	ld hl, wD12C
	add hl, de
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
	ld hl, wD069
	add hl, de
	ld [hl], $e0
	ld hl, wD195
	add hl, de
	ld a, [wC366]
	ld [hl], a
	ld bc, $0000
Jump_02_449b:
	ld hl, Data_02_4407
	add hl, bc
	ldh a, [hFF9B]
	cp [hl]
	jr z, Jump_02_44ac
	inc c
	ld a, c
	cp $12
	jr nz, Jump_02_449b
	ld c, $00
Jump_02_44ac:
	ld hl, Data_02_4419
	add hl, bc
	ld a, [hl]
	ld hl, wD177
	add hl, de
	ld [hl], a
	ld hl, wD186
	add hl, de
	ld a, c
	ld [hl], a
	ld a, [hl]
	cp $02
	jr nz, Jump_02_44c7
	ld a, $43
	ldh [hFFF2], a
	jr Jump_02_44e6
Jump_02_44c7:
	ld a, [hl]
	cp $08
	jr z, Jump_02_44db
	cp $09
	jr z, Jump_02_44e6
	cp $0a
	jr z, Jump_02_44e6
	cp $0b
	jr z, Jump_02_44e6
	and a
	jr nz, Jump_02_44e6
Jump_02_44db:
	xor a
	ldh [hFF9B], a
	push de
	call Call_02_4797
	call Call_2d66
	pop de
Jump_02_44e6:
	rst $18
Data_02_44e7:
	db $88, $01, $8a, $01, $80, $01, $82, $01, $88, $07, $8a, $07
Data_02_44f3:
	db $f0, $10

Func_02_44f5:
	call Call_25cb
	jp c, Jump_02_45bd
	call Call_02_45df
	call Call_02_4775
	jp nc, Jump_02_45bd
	xor a
	ld hl, wD000
	add hl, bc
	ld [hl], a
	ld hl, wD00F
	add hl, bc
	ld [hl], a
	ld hl, wD01E
	add hl, bc
	ld a, [hl]
	ldh [hFF97], a
	ld hl, wD03C
	add hl, bc
	ld a, [hl]
	ldh [hFF98], a
	ld hl, wD02D
	add hl, bc
	ld a, [hl]
	ldh [hFF99], a
	ld hl, wD13B
	add hl, bc
	ld a, [hl]
	ld [wD2E8], a
	ld hl, wD14A
	add hl, bc
	ld a, [hl]
	ld [wD2E9], a
	ld hl, wD0FF
	add hl, bc
	ld a, [hl]
	ld [wD2EA], a
	ld hl, wD186
	add hl, bc
	ld a, [hl]
	push af
	call Call_02_470c
	pop af
	ldh [hFFA6], a
	ld de, $0002
	ldh a, [hFFC2]
	and $0f
	cp $01
	jr z, Jump_02_4557
	cp $04
	jr nz, Jump_02_4592
Jump_02_4557:
	ldh a, [hFFA6]
	cp $03
	jr z, Jump_02_458d
	cp $04
	jr z, Jump_02_458d
	cp $05
	jr z, Jump_02_458d
	cp $06
	jr z, Jump_02_458d
	cp $07
	jr z, Jump_02_458d
	cp $08
	jr z, Jump_02_458d
	cp $0a
	jr z, Jump_02_458d
	cp $0b
	jr z, Jump_02_458d
	cp $0c
	jr z, Jump_02_458d
	cp $0d
	jr z, Jump_02_458d
	cp $0f
	jr z, Jump_02_458d
	cp $11
	jr z, Jump_02_458d
	cp $10
	jr nz, Jump_02_4592
Jump_02_458d:
	ld de, $008c
	jr Jump_02_459d
Jump_02_4592:
	ld hl, wD177
	add hl, bc
	ld a, [hl]
	and a
	jr z, Jump_02_45b2
	ld de, $0004
Jump_02_459d:
	ld a, [wD2EA]
	ldh [hFFA6], a
	ld a, [wD2E8]
	ld l, a
	ld a, [wD2E9]
	ld h, a
	ldh a, [hFFA6]
	ldh [rSVBK], a
	ld [hl], e
	xor a
	ldh [rSVBK], a
Jump_02_45b2:
	call Call_02_46d7
	jr c, Jump_02_45bc
	ld a, $02
	call Call_1124
Jump_02_45bc:
	ret
Jump_02_45bd:
	ld hl, wD177
	add hl, bc
	ld a, [hl]
	ld e, a
	ld d, $00
	and a
	jr nz, Jump_02_45d7
	ldh a, [hFFC2]
	and $0f
	cp $01
	jr z, Jump_02_45d4
	cp $04
	jr nz, Jump_02_45d7
Jump_02_45d4:
	ld de, $0008
Jump_02_45d7:
	ld hl, Data_02_44e7
	add hl, de
	call Call_27bd
	ret

Call_02_45df:
	call Call_218b
	ret nc
	ld hl, wD00F
	add hl, de
	ld a, [hl]
	cp $17
	jr z, Jump_02_45f7
	cp $04
	jr nz, Jump_02_45fc
	ld hl, wC42A
	set 1, [hl]
	jr Jump_02_45fc
Jump_02_45f7:
	ld hl, wC42B
	set 5, [hl]
Jump_02_45fc:
	call Call_02_4686
	ret c
	ld hl, wD294
	add hl, de
	ld a, [hl]
	bit 2, a
	ret z
	push af
	ld hl, wD069
	add hl, de
	ld [hl], $cc
	push bc
	ld hl, wD02D
	add hl, bc
	push hl
	ld hl, wD01E
	add hl, bc
	ld a, [hl]
	add a, $08
	ld c, a
	pop hl
	ld a, $00
	adc a, [hl]
	ld b, a
	ld hl, wD02D
	add hl, de
	push hl
	ld hl, wD01E
	add hl, de
	ld a, [hl]
	add a, $08
	ldh [hFF97], a
	pop hl
	ld a, $00
	adc a, [hl]
	ldh [hFF98], a
	ldh a, [hFF97]
	sub c
	ldh a, [hFF98]
	sbc a, b
	ld c, $01
	bit 7, a
	jr z, Jump_02_4643
	dec c
Jump_02_4643:
	ld b, $00
	ld hl, Data_02_44f3
	add hl, bc
	ld a, [hl]
	ld hl, wD05A
	add hl, de
	ld [hl], a
	pop bc
	pop af
	bit 3, a
	jr nz, Jump_02_4663
	ld hl, wD000
	add hl, de
	ld [hl], $03
	ld hl, wD1A4
	add hl, de
	ld [hl], $01
	jr Jump_02_467a
Jump_02_4663:
	swap a
	and $0f
	ld hl, wD186
	add hl, de
	ld [hl], a
	ld hl, wD11D
	add hl, de
	ld [hl], a
	ld hl, wD00F
	add hl, de
	ld a, [hl]
	cp $30
	jr z, Jump_02_467e
Jump_02_467a:
	ld a, $45
	ldh [hFFF2], a
Jump_02_467e:
	push bc
	ld c, e
	ld b, d
	call Call_2e73
	pop bc
	ret

Call_02_4686:
	ld hl, wD00F
	add hl, de
	ld a, [hl]
	cp $30
	jr nz, Jump_02_469a
	ld hl, wD069
	add hl, de
	ld a, [hl]
	bit 7, a
	jr nz, Jump_02_46d2
	jr Jump_02_46d4
Jump_02_469a:
	cp $02
	jr z, Jump_02_46b2
	cp $03
	jr z, Jump_02_46b2
	cp $31
	jr nz, Jump_02_46d4
	ld hl, wC42B
	set 1, [hl]
	ld hl, wD186
	add hl, de
	ld a, [hl]
	jr Jump_02_46ce
Jump_02_46b2:
	ld hl, wC42B
	set 3, [hl]
	ld hl, wD186
	add hl, de
	ld a, [hl]
	cp $00
	jr nz, Jump_02_46ce
	ld hl, wD258
	add hl, de
	ld [hl], $01
	ld hl, wD096
	add hl, de
	ld [hl], $07
	jr Jump_02_46d4
Jump_02_46ce:
	cp $03
	jr nz, Jump_02_46d4
Jump_02_46d2:
	scf
	ret
Jump_02_46d4:
	scf
	ccf
	ret

Call_02_46d7:
	ld hl, wD01E
	add hl, bc
	ld a, [hl]
	ldh [hFF97], a
	ld hl, wD03C
	add hl, bc
	ld a, [hl]
	ldh [hFF98], a
	ld hl, wD02D
	add hl, bc
	ld a, [hl]
	ldh [hFF99], a
	ld hl, hFFB8
	ldh a, [hFF97]
	sub [hl]
	ldh [hFF9D], a
	ld hl, hFFB9
	ldh a, [hFF99]
	sbc a, [hl]
	ldh [hFF9E], a
	ldh a, [hFF9D]
	add a, $28
	ldh a, [hFF9E]
	adc a, $00
	and a
	jr nz, Jump_02_470a
	scf
	ccf
	ret
Jump_02_470a:
	scf
	ret

Call_02_470c:
	ld hl, wD186
	add hl, bc
	ld a, [hl]
	cp $01
	jr z, Jump_02_471d
	cp $03
	jr z, Jump_02_471d
	cp $04
	jr nz, Jump_02_474b
Jump_02_471d:
	ld de, $0000
Jump_02_4720:
	ld hl, wD000
	add hl, de
	ld a, [hl]
	and a
	jr z, Jump_02_4745
	ld hl, wD00F
	add hl, de
	ld a, [hl]
	cp $0c
	jr nz, Jump_02_4745
	ld hl, wD11D
	add hl, de
	ld a, [hl]
	cp $03
	jr nc, Jump_02_4745
	xor a
	ld hl, wD000
	add hl, de
	ld [hl], a
	ld hl, wD00F
	add hl, de
	ld [hl], a
Jump_02_4745:
	inc de
	ld a, e
	cp $0f
	jr nz, Jump_02_4720
Jump_02_474b:
	ld hl, wD186
	add hl, bc
	ld a, [hl]
	rst $00
JumpTable_02_4751:
	dw Func_02_4000
	dw Call_02_48b5
	dw Func_02_4000
	dw Call_02_48b5
	dw Call_02_48b5
	dw Call_02_48b5
	dw Call_02_48b5
	dw Call_02_779f
	dw Func_02_4000
	dw Call_02_48b5
	dw Call_02_48b5
	dw Call_02_48b5
	dw Call_02_48b5
	dw Call_02_48b5
	dw Call_02_48b5
	dw Call_02_48b5
	dw Call_02_48b5
	dw Call_02_48b5

Call_02_4775:
	ld hl, wD12C
	add hl, bc
	ld a, [hl]
	ld hl, wD03C
	add hl, bc
	cp [hl]
	push af
	ld hl, wD069
	add hl, bc
	ld a, $04
	add a, [hl]
	bit 7, a
	jr nz, Jump_02_4791
	cp $10
	jr nc, Jump_02_4791
	ld a, $10
Jump_02_4791:
	ld [hl], a
	call Call_1a79
	pop af
	ret

Call_02_4797:
	ld a, $0b
	call Call_26be
	jr c, Jump_02_47f2
	ldh a, [hFF97]
	add a, $04
	push af
	ldh a, [hFF98]
	add a, $00
	ld hl, wD02D
	add hl, de
	ld [hl], a
	pop af
	ld hl, wD01E
	add hl, de
	ld [hl], a
	ld hl, wD03C
	add hl, de
	ldh a, [hFF99]
	add a, $f0
	ld [hl], a
	ld hl, wD1D1
	add hl, de
	ld [hl], a
	ld hl, wD069
	add hl, de
	ld [hl], $b8
	ld hl, wD096
	add hl, de
	ld [hl], $01
	ld hl, wD0A5
	add hl, de
	ld [hl], $1b
	ld hl, wD11D
	add hl, de
	ldh a, [hFF9B]
	ld [hl], a
	cp $02
	jr z, Jump_02_47f2
	ld a, [wC1A8]
	cp $07
	jr z, Jump_02_47f2
	cp $02
	jr z, Jump_02_47f2
	ld a, $14
	ldh [hFF97], a
	xor a
	ldh [hFF98], a
	call Call_2e30
Jump_02_47f2:
	ret

Call_02_47f3:
	call Call_02_4797
	rst $18
Data_02_47f7:
	db $54, $06, $5a, $06, $58, $06, $56, $06, $54, $05, $5a, $05, $58, $05, $56, $05
	db $54, $05, $5a, $05, $58, $05, $56, $05

Func_02_480f:
	ld hl, wD069
	add hl, bc
	ld a, [hl]
	add a, $05
	bit 7, a
	jr nz, Jump_02_4820
	cp $30
	jr c, Jump_02_4820
	ld a, $30
Jump_02_4820:
	ld [hl], a
	call Call_1a79
	ld hl, wD0A5
	add hl, bc
	ld a, [hl]
	dec [hl]
	and a
	jr nz, Jump_02_486b
	ld hl, wD000
	add hl, bc
	ld [hl], a
	ld hl, wD00F
	add hl, bc
	ld [hl], a
	ld hl, wD11D
	add hl, bc
	ld a, [hl]
	cp $02
	jr z, Jump_02_486a
	ld a, [wC1A8]
	cp $07
	jr z, Jump_02_486a
	cp $02
	jr z, Jump_02_486a
	ld hl, wD01E
	add hl, bc
	ld a, [hl]
	ldh [hFF97], a
	ld hl, wD02D
	add hl, bc
	ld a, [hl]
	ldh [hFF98], a
	ld hl, wD1D1
	add hl, bc
	ld a, [hl]
	ldh [hFF99], a
	ld a, $01
	ldh [hFF9B], a
	ld a, $02
	rst $10
	dwb Call_02_76af
Jump_02_486a:
	ret
Jump_02_486b:
	ld hl, wD096
	add hl, bc
	ld a, [hl]
	dec [hl]
	and a
	jr nz, Jump_02_487f
	ld [hl], $01
	ld hl, wD0D2
	add hl, bc
	ld a, [hl]
	inc a
	and $03
	ld [hl], a
Jump_02_487f:
	ld hl, wD0D2
	add hl, bc
	ld e, [hl]
	sla e
	ld d, $00
	ld hl, wD11D
	add hl, bc
	ld a, [hl]
	sla a
	sla a
	sla a
	ld l, a
	ld h, $00
	add hl, de
	ld de, Data_02_47f7
	add hl, de
	call Call_2893
	ret
	db $cd, $6b, $48, $df
Data_02_48a3:
	db $00, $00, $00, $02, $00, $03, $03, $00, $00, $06, $06, $06, $04, $04, $05, $00
	db $05, $05

Call_02_48b5:
	ld hl, wD1B3
	add hl, bc
	ld a, [hl]
	ldh [hFF9B], a
	ld hl, wD186
	add hl, bc
	ld a, [hl]
	ldh [hFF9C], a
	ld hl, wD195
	add hl, bc
	ld a, [hl]
	ldh [hFF9D], a
	ld hl, wD13B
	add hl, bc
	ld a, [hl]
	ld [wD2E4], a
	ld hl, wD14A
	add hl, bc
	ld a, [hl]
	ld [wD2E5], a
	ld hl, wD0FF
	add hl, bc
	ld a, [hl]
	ld [wD2E6], a
	ld a, $0c
	call Call_26be
	jp c, Jump_02_4982
	ld a, $26
	ldh [hFFF3], a
	ld hl, wD01E
	add hl, de
	ldh a, [hFF97]
	ld [hl], a
	ld hl, wD02D
	add hl, de
	ldh a, [hFF99]
	ld [hl], a
	ld hl, wD03C
	add hl, de
	ldh a, [hFF98]
	sub $05
	ld [hl], a
	add a, $ef
	ld hl, wD1D1
	add hl, de
	ld [hl], a
	ld hl, wD069
	add hl, de
	ld [hl], $fc
	ld hl, wD12C
	add hl, de
	ldh a, [hFF9B]
	ld [hl], a
	ld hl, wD13B
	add hl, de
	ld a, [wD2E4]
	ld [hl], a
	ld hl, wD14A
	add hl, de
	ld a, [wD2E5]
	ld [hl], a
	ld hl, wD0FF
	add hl, de
	ld a, [wD2E6]
	ld [hl], a
	ld a, [wC1A8]
	cp $02
	jr nz, Jump_02_494e
	push de
	ldh a, [hFF9D]
	swap a
	sla a
	sla a
	sla a
	ld e, a
	ld d, $00
	ld hl, wC50D
	add hl, de
	ld a, [hl]
	pop de
	jr Jump_02_4951
Jump_02_494e:
	ld a, [wC1C5]
Jump_02_4951:
	ld hl, wD11D
	add hl, de
	ld [hl], a
	push de
	ldh a, [hFF9C]
	ld e, a
	ld d, $00
	ld hl, Data_02_48a3
	add hl, de
	pop de
	ld a, [hl]
	cp $00
	jr z, Jump_02_4982
	ld hl, wD11D
	add hl, de
	ld [hl], a
	cp $02
	jr z, Jump_02_4978
	cp $03
	ret nz
	ld hl, wC429
	set 1, [hl]
	ret
Jump_02_4978:
	ld a, [wC1A8]
	cp $02
	jr nz, Jump_02_4982
	call Call_02_4983
Jump_02_4982:
	ret

Call_02_4983:
	push de
	ldh a, [hFF9D]
	swap a
	sla a
	sla a
	sla a
	ld e, a
	ld d, $00
	ld hl, wC501
	add hl, de
	ld a, [hl]
	ldh [hFF97], a
	ld hl, wC502
	add hl, de
	ld a, [hl]
	ldh [hFF98], a
	ld a, e
	xor $80
	ld e, a
	ld hl, wC501
	add hl, de
	ld a, [hl]
	ldh [hFF99], a
	ld hl, wC502
	add hl, de
	ld a, [hl]
	ldh [hFF9A], a
	ld hl, hFF99
	ldh a, [hFF97]
	sub [hl]
	ldh [hFF97], a
	ld hl, hFF9A
	ldh a, [hFF98]
	sbc a, [hl]
	bit 7, a
	jr nz, Jump_02_49e3
	and a
	jr nz, Jump_02_49cc
	ldh a, [hFF98]
	cp $80
	jr c, Jump_02_49e3
Jump_02_49cc:
	ld a, [wDA79]
	and $03
	jr z, Jump_02_49e3
	ld a, e
	xor $80
	ld e, a
	ld hl, wC50D
	add hl, de
	ld a, [hl]
	pop de
	ld hl, wD11D
	add hl, de
	ld [hl], a
	ret
Jump_02_49e3:
	pop de
	ret
Data_02_49e5:
	db $2a, $86, $2c, $86, $2a, $06, $2c, $06, $2e, $87, $2e, $a7, $2e, $07, $2e, $27
	db $64, $87, $64, $a7, $64, $07, $64, $27, $2a, $87, $2c, $87, $2a, $07, $2c, $07
	db $90, $88, $92, $88, $90, $08, $92, $08, $24, $8a, $24, $aa, $24, $0a, $24, $2a
	db $80, $8d, $82, $8d, $80, $0d, $82, $0d

Func_02_4a1d:
	call Call_25cb
	jp c, Jump_02_4a3d
	call Call_2920
	jp c, Jump_02_4a68
	call Call_29da
	ld hl, wD00F
	add hl, bc
	ld a, [hl]
	push af
	call Call_02_4a69
	pop de
	ld hl, wD00F
	add hl, bc
	ld a, [hl]
	cp d
	ret nz
Jump_02_4a3d:
	ld hl, wD11D
	add hl, bc
	ld a, [hl]
	cp $01
	jr z, Jump_02_4ab7
	cp $02
	jr z, Jump_02_4abc
	ldh [hFF97], a
	ld e, [hl]
	sla e
	sla e
	sla e
	ld d, $00
	ld hl, wD186
	add hl, bc
	ld a, [hl]
	and a
	jr z, Jump_02_4a61
	ld a, e
	add a, $04
	ld e, a
Jump_02_4a61:
	ld hl, Data_02_49e5
	add hl, de
	call Call_27bd
Jump_02_4a68:
	ret

Call_02_4a69:
	ld hl, wD186
	add hl, bc
	ld a, [hl]
	rst $00
JumpTable_02_4a6f:
	dw Jump_02_4ae9
	dw Jump_02_4b49
	dw Jump_02_4c2b
	dw Jump_02_4c2f
Data_02_4a77:
	db $2e, $87, $2e, $a7, $2e, $82, $2e, $a2, $72, $82, $72, $a2, $74, $82, $74, $a2
	db $2e, $07, $2e, $27, $2e, $02, $2e, $22, $72, $02, $72, $22, $74, $02, $74, $22
Data_02_4a97:
	db $64, $86, $64, $a6, $64, $87, $64, $a7, $64, $84, $64, $a4, $64, $81, $64, $a1
	db $64, $06, $64, $26, $64, $07, $64, $27, $64, $04, $64, $24, $64, $01, $64, $21
Jump_02_4ab7:
	ld hl, Data_02_4a77
	jr Jump_02_4abf
Jump_02_4abc:
	ld hl, Data_02_4a97
Jump_02_4abf:
	push hl
	ld de, $0000
	ld hl, wD186
	add hl, bc
	ld a, [hl]
	and a
	jr z, Jump_02_4acd
	ld e, $10
Jump_02_4acd:
	pop hl
	add hl, de
	ldh a, [hFrameCounter]
	and $06
	sla a
	ld e, a
	add hl, de
	call Call_27bd
	ret
Data_02_4adb:
	db $f0, $10, $00, $00, $ef, $11, $f0, $10, $f0, $10, $f0, $10, $00, $00
Jump_02_4ae9:
	call Call_1a79
	call Call_02_4c87
	ld hl, wD1D1
	add hl, bc
	ld a, [hl]
	ld hl, wD03C
	add hl, bc
	cp [hl]
	jr c, Jump_02_4b48
	ld [hl], a
	ld hl, wD11D
	add hl, bc
	ld a, [hl]
	cp $01
	jr z, Jump_02_4b42
	cp $04
	jr z, Jump_02_4b42
	cp $06
	jr z, Jump_02_4b42
	sla a
	ld e, a
	ld d, $00
	inc e
	ld hl, Data_02_4adb
	add hl, de
	ld a, [hl]
	ld hl, wD05A
	add hl, bc
	ld [hl], a
	xor a
	ld hl, wD069
	add hl, bc
	ld [hl], a
	ld hl, wD087
	add hl, bc
	ld [hl], a
	ld hl, wD11D
	add hl, bc
	ld a, [hl]
	cp $03
	jr z, Jump_02_4b35
	cp $02
	jr z, Jump_02_4b3b
Jump_02_4b35:
	ld hl, wD186
	add hl, bc
	jr Jump_02_4b47
Jump_02_4b3b:
	ld hl, wD186
	add hl, bc
	inc [hl]
	jr Jump_02_4b46
Jump_02_4b42:
	ld hl, wD186
	add hl, bc
Jump_02_4b46:
	inc [hl]
Jump_02_4b47:
	inc [hl]
Jump_02_4b48:
	ret
Jump_02_4b49:
	ld e, $06
	ld hl, wD14A
	add hl, bc
	ld a, [hl]
	and a
	jr z, Jump_02_4b55
	ld e, $04
Jump_02_4b55:
	ld hl, wD069
	add hl, bc
	ld a, e
	add a, [hl]
	bit 7, a
	jr nz, Jump_02_4b65
	cp $38
	jr c, Jump_02_4b65
	ld a, $38
Jump_02_4b65:
	ld [hl], a
	call Call_1a3d
	call Call_1a79
	call Call_02_4c87
	jr nc, Jump_02_4b72
	ret
Jump_02_4b72:
	call Call_218b
	jr nc, Jump_02_4bde
	ld hl, wD00F
	add hl, de
	ld a, [hl]
	cp $2d
	jr z, Jump_02_4bd6
	cp $01
	jr nz, Jump_02_4bde
	ld hl, wD069
	add hl, bc
	ld a, [hl]
	bit 7, a
	jr nz, Jump_02_4bde
	ld [hl], $cc
	ld hl, wD14A
	add hl, bc
	ld [hl], $01
	ld hl, wD02D
	add hl, de
	push hl
	ld hl, wD01E
	add hl, de
	ld a, [hl]
	add a, $08
	ld e, a
	pop hl
	ld a, $00
	adc a, [hl]
	ld d, a
	ld hl, wD02D
	add hl, bc
	push hl
	ld hl, wD01E
	add hl, bc
	ld a, [hl]
	add a, $08
	ldh [hFF97], a
	pop hl
	ld a, $00
	adc a, [hl]
	ldh [hFF98], a
	ldh a, [hFF97]
	sub e
	ldh a, [hFF98]
	sbc a, d
	ld e, $01
	bit 7, a
	jr z, Jump_02_4bc8
	dec e
Jump_02_4bc8:
	ld d, $00
	ld hl, Data_02_4adb
	add hl, de
	ld a, [hl]
	ld hl, wD05A
	add hl, bc
	ld [hl], a
	jr Jump_02_4bde
Jump_02_4bd6:
	ld hl, wD05A
	add hl, bc
	ld a, [hl]
	cpl
	inc a
	ld [hl], a
Jump_02_4bde:
	ld hl, wD069
	add hl, bc
	ld a, [hl]
	bit 7, a
	jr nz, Jump_02_4bf6
	call Call_1bcf
	ldh a, [hFFA5]
	and $03
	jr z, Jump_02_4bf6
	ld hl, wD14A
	add hl, bc
	ld [hl], $00
Jump_02_4bf6:
	ld hl, wD05A
	add hl, bc
	ld a, [wC163]
	cp $01
	jr nz, Jump_02_4c0c
	ld e, $00
	ld a, [hl]
	bit 7, a
	jr nz, Jump_02_4c15
	ld e, $0f
	jr Jump_02_4c15
Jump_02_4c0c:
	ld e, $01
	ld a, [hl]
	bit 7, a
	jr nz, Jump_02_4c15
	ld e, $0f
Jump_02_4c15:
	ld a, e
	ldh [hFFA3], a
	ld a, $0c
	ldh [hFFA4], a
	call Call_1c71
	jr nc, Jump_02_4c2a
	ld hl, wD05A
	add hl, bc
	ld a, [hl]
	xor $ff
	inc a
	ld [hl], a
Jump_02_4c2a:
	ret
Jump_02_4c2b:
	call Call_02_4c87
	ret
Jump_02_4c2f:
	ld hl, wD087
	add hl, bc
	ld a, [hl]
	add a, $6b
	ld [hl], a
	push af
	ld hl, wD069
	add hl, bc
	ld a, [hl]
	pop af
	ld a, [hl]
	adc a, $01
	cp $10
	jp nc, Jump_02_4c48
	ld a, $10
Jump_02_4c48:
	ld [hl], a
	call Call_1a3d
	call Call_1a79
	call Call_02_4c87
	jr nc, Jump_02_4c55
	ret
Jump_02_4c55:
	ld e, $00
	ld hl, wD05A
	add hl, bc
	ld a, [hl]
	bit 7, a
	jr nz, Jump_02_4c62
	ld e, $10
Jump_02_4c62:
	ld a, e
	ldh [hFFA3], a
	ld a, $08
	ldh [hFFA4], a
	call Call_1c71
	jr nc, Jump_02_4c77
	ld hl, wD05A
	add hl, bc
	ld a, [hl]
	xor $ff
	inc a
	ld [hl], a
Jump_02_4c77:
	call Call_1bcf
	ldh a, [hFFA5]
	and $03
	jr z, Jump_02_4c86
	ld hl, wD069
	add hl, bc
	ld [hl], $d4
Jump_02_4c86:
	ret

Call_02_4c87:
	ld hl, wD186
	add hl, bc
	ld a, [hl]
	and a
	jr nz, Jump_02_4c9d
	ld hl, wD1D1
	add hl, bc
	ld a, [hl]
	add a, $0c
	ld hl, wD03C
	add hl, bc
	cp [hl]
	jr c, Jump_02_4cb8
Jump_02_4c9d:
	call Call_1d21
	jr nc, Jump_02_4cb8
	call Call_02_4cbb
	jr c, Jump_02_4cb8
	ld hl, wD000
	add hl, bc
	ld [hl], $00
	ld hl, wD00F
	add hl, bc
	ld [hl], $00
	call Call_02_4ce2
	scf
	ret
Jump_02_4cb8:
	scf
	ccf
	ret

Call_02_4cbb:
	ld a, [wC1A8]
	cp $02
	jr nz, Jump_02_4cdf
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
	cp $07
	jr z, Jump_02_4cdd
	cp $09
	jr nz, Jump_02_4cdf
Jump_02_4cdd:
	scf
	ret
Jump_02_4cdf:
	scf
	ccf
	ret

Call_02_4ce2:
	ld hl, wD11D
	add hl, bc
	ld a, [hl]
	rst $00
JumpTable_02_4ce8:
	dw Jump_02_4cf6
	dw Jump_02_4cf6
	dw Jump_02_4da4
	dw Jump_02_4e01
	dw Jump_02_4e33
	dw Jump_02_4e58
	dw Jump_02_4e68
Jump_02_4cf6:
	ld a, $02
	rst $10
	dwb Call_03_70e4
	ld a, [wC1A8]
	cp $07
	jr z, Jump_02_4d2c
	cp $02
	jr z, Jump_02_4d45
	ld de, $0040
	ld a, $01
	call Call_10b2
Jump_02_4d0f:
	ld a, [wC1A8]
	cp $07
	jr z, Jump_02_4d2b
	cp $02
	jr z, Jump_02_4d2b
	ld a, $64
	ldh [hFF97], a
	xor a
	ldh [hFF98], a
	call Call_2e30
	ld a, $05
	ldh [hFF9B], a
	call Call_2ed7
Jump_02_4d2b:
	ret
Jump_02_4d2c:
	ld a, [wC1C1]
	cp $07
	jr z, Jump_02_4d0f
	cp $09
	jr z, Jump_02_4d0f
	ld a, [wC1F8]
	add a, $05
	ld [wC1F8], a
	xor a
	ld [wC1F9], a
	jr Jump_02_4d7c
Jump_02_4d45:
	ld a, [wD2F5]
	and a
	jr nz, Jump_02_4d53
	ld de, $0040
	ld a, $01
	call Call_10b2
Jump_02_4d53:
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
	cp $07
	jr z, Jump_02_4d0f
	cp $09
	jr z, Jump_02_4d0f
	ld hl, wC541
	add hl, de
	ld [hl], $00
	ld hl, wC540
	add hl, de
	ld a, [hl]
	add a, $05
	ld [hl], a
Jump_02_4d7c:
	ld hl, wD01E
	add hl, bc
	ld a, [hl]
	ldh [hFF97], a
	ld hl, wD02D
	add hl, bc
	ld a, [hl]
	ldh [hFF98], a
	ld hl, wD03C
	add hl, bc
	ld a, [hl]
	ldh [hFF99], a
	ld a, $02
	ldh [hFF9B], a
	call Call_02_4797
	ld hl, wD03C
	add hl, de
	ld a, [hl]
	dec a
	ld hl, wD1D1
	add hl, de
	ld [hl], a
	ret
Jump_02_4da4:
	ld a, [wC1A8]
	cp $02
	jr z, Jump_02_4dd5
	xor a
	ld [wC1DA], a
	ld a, $03
	ld [wC1DB], a
	ld a, $65
	ld [wDE68], a
	ld de, $0008
	ld a, $01
	call Call_10b2
	ld a, $64
	ldh [hFF97], a
	xor a
	ldh [hFF98], a
	ld a, $05
	ldh [hFF9B], a
	push bc
	call Call_2e30
	call Call_2ed7
	pop bc
	ret
Jump_02_4dd5:
	ld a, [wD2F5]
	swap a
	sla a
	sla a
	sla a
	ld e, a
	ld d, $00
	ld hl, wC522
	add hl, de
	ld [hl], $00
	ld hl, wC523
	add hl, de
	ld [hl], $03
	ld a, $65
	ld [wDE68], a
	ld a, e
	and a
	jr nz, Jump_02_4e00
	ld de, $0008
	ld a, $01
	call Call_10b2
Jump_02_4e00:
	ret
Jump_02_4e01:
	ld a, [wC283]
	and a
	jr nz, Jump_02_4e13
	call Call_2d4e
	ld a, $0a
	ldh [hFF9B], a
	call Call_2ed7
	jr Jump_02_4e2a
Jump_02_4e13:
	ld a, $c8
	ldh [hFF97], a
	xor a
	ldh [hFF98], a
	ld a, $06
	ldh [hFF9B], a
	push bc
	call Call_2e30
	call Call_2ed7
	pop bc
	ld a, $28
	ldh [hFFF3], a
Jump_02_4e2a:
	ld de, $0008
	ld a, $01
	call Call_10b2
	ret
Jump_02_4e33:
	ld a, $01
	ld [wC193], a
	ld a, $62
	ldh [hFFF2], a
	ld de, $0008
	ld a, $01
	call Call_10b2
	ld a, $c8
	ldh [hFF97], a
	xor a
	ldh [hFF98], a
	ld a, $06
	ldh [hFF9B], a
	push bc
	call Call_2e30
	call Call_2ed7
	pop bc
	ret
Jump_02_4e58:
	ld a, [wC1DA]
	ld hl, wC1DB
	or [hl]
	and a
	ret nz
	ld a, $02
	rst $10
	dwb Call_0b_4074
	ret
Jump_02_4e68:
	ld hl, wD01E
	add hl, bc
	ld a, [hl]
	ld [wC221], a
	ld hl, wD02D
	add hl, bc
	ld a, [hl]
	ld [wC229], a
	ld de, $0000
	call Call_2d9c
	ld a, $14
	ldh [hFF97], a
	xor a
	ldh [hFF98], a
	call Call_2e30
	ret

Call_02_4e89:
	call Call_02_4e8d
	rst $18

Call_02_4e8d:
	ld e, $01
	ld hl, wD00F
	add hl, bc
	ld a, [hl]
	cp $03
	jr z, Jump_02_4e9d
	cp $31
	jr nz, Jump_02_4ea3
	inc e
Jump_02_4e9d:
	ld hl, wD0E1
	add hl, bc
	ld a, e
	ld [hl], a
Jump_02_4ea3:
	ld a, [wC166]
	sla a
	ld e, a
	ld d, $00
	ld hl, Data_02_4ed7
	add hl, de
	ld a, [hl]
	ld hl, wD05A
	add hl, bc
	ld [hl], a
	ld hl, wD168
	add hl, bc
	ld [hl], $00
	ld hl, wD13B
	add hl, bc
	ld [hl], $02
	ld hl, wD10E
	add hl, bc
	ld a, [hl]
	and $80
	or $03
	ld [hl], a
	ld a, [wC1A8]
	cp $02
	jr nz, Jump_02_4ed6
	ld a, [hl]
	cpl
	inc a
	ld [hl], a
Jump_02_4ed6:
	ret
Data_02_4ed7:
	db $f8, $08, $f4, $0c
Data_02_4edb:
	db $40, $40, $40, $40

Func_02_4edf:
	call Call_25cb
	jp c, Jump_02_4f26
	ld a, [wC1D8]
	and a
	jr z, Jump_02_4ef1
	ld hl, wD0FF
	add hl, bc
	ld [hl], $02
Jump_02_4ef1:
	ld hl, wD186
	add hl, bc
	push hl
	ld e, [hl]
	ld d, $00
	ld hl, Data_02_4edb
	add hl, de
	ld a, [hl]
	ld e, a
	pop hl
	ld a, [hl]
	cp $02
	jr nz, Jump_02_4f0c
	ld hl, wD069
	add hl, bc
	ld a, e
	jr Jump_02_4f1c
Jump_02_4f0c:
	ld hl, wD069
	add hl, bc
	ld a, $04
	add a, [hl]
	bit 7, a
	jr nz, Jump_02_4f1c
	cp e
	jp c, Jump_02_4f1c
	ld a, e
Jump_02_4f1c:
	ld [hl], a
	call Call_1a3d
	call Call_1a79
	call Call_02_4f2a
Jump_02_4f26:
	call Call_02_4f38
	ret

Call_02_4f2a:
	ld hl, wD186
	add hl, bc
	ld a, [hl]
	rst $00
JumpTable_02_4f30:
	dw Jump_02_4f46
	dw Jump_02_50f1
	dw Jump_02_524e
	dw Jump_02_546f

Call_02_4f38:
	ld hl, wD186
	add hl, bc
	ld a, [hl]
	rst $00
JumpTable_02_4f3e:
	dw Jump_02_55b3
	dw Jump_02_56b6
	dw Jump_02_56cd
	dw Jump_02_56cd
Jump_02_4f46:
	call Call_2920
	jp c, Jump_02_50e6
	call Call_29da
	call Call_1d21
	jp nc, Jump_02_4ff4
	ld e, a
	ld a, [wC1DA]
	ld hl, wC1DB
	or [hl]
	jr nz, Jump_02_4fd5
	ldh a, [hFFC2]
	and $0f
	cp $02
	jr z, Jump_02_4fca
	ld a, e
	cp $02
	jr z, Jump_02_4fca
	and a
	jr z, Jump_02_4fca
	call Call_2189
	jr nc, Jump_02_4fca
	ld hl, wD20D
	add hl, bc
	ld [hl], $08
	ld hl, wD186
	add hl, bc
	inc [hl]
	ld hl, wD0FF
	add hl, bc
	ld [hl], $02
	xor a
	ld hl, wD177
	add hl, bc
	ld [hl], a
	ld hl, wD05A
	add hl, bc
	ld [hl], a
	ld hl, wD159
	add hl, bc
	ld [hl], a
	ld hl, wD096
	add hl, bc
	ld [hl], $02
	ld hl, wD0A5
	add hl, bc
	ld [hl], $4a
	ld hl, wD0B4
	add hl, bc
	ld [hl], $01
	ld hl, wD0C3
	add hl, bc
	ld [hl], $02
	call Call_25f8
	call Call_2e64
	ld hl, wD00F
	add hl, bc
	ld a, [hl]
	cp $31
	jr z, Jump_02_4fc3
	ld hl, wC42B
	set 3, [hl]
	jr Jump_02_4ff4
Jump_02_4fc3:
	ld hl, wC42B
	set 1, [hl]
	jr Jump_02_4ff4
Jump_02_4fca:
	ld a, $02
	rst $10
	dwb Call_0b_4074
	call Call_3000
	jr Jump_02_4ff4
Jump_02_4fd5:
	ld hl, wD000
	add hl, bc
	ld a, $03
	ld [hl], a
	call Call_1965
	ld hl, wD00F
	add hl, bc
	ld a, [hl]
	cp $31
	jr z, Jump_02_4fee
	ld hl, wC42B
	set 3, [hl]
	ret
Jump_02_4fee:
	ld hl, wC42B
	set 1, [hl]
	ret
Jump_02_4ff4:
	call Call_218b
	jr nc, Jump_02_5051
	ld d, $00
	ld hl, wD00F
	add hl, de
	ld a, [hl]
	cp $23
	jr z, Jump_02_5051
	cp $0d
	jr z, Jump_02_5051
	cp $02
	jr z, Jump_02_5014
	cp $03
	jr z, Jump_02_5014
	cp $31
	jr nz, Jump_02_5049
Jump_02_5014:
	ld hl, wD186
	add hl, de
	ld a, [hl]
	cp $02
	jr z, Jump_02_5051
	cp $01
	jr nz, Jump_02_5049
	ld hl, wD168
	add hl, bc
	ld a, [hl]
	and a
	jr nz, Jump_02_5051
	ld hl, wD01E
	add hl, de
	ld e, l
	ld d, h
	ld hl, wD01E
	add hl, bc
	ld a, [de]
	cp [hl]
	jr nc, Jump_02_503a
	ld a, [hl]
	ld l, e
	ld h, d
Jump_02_503a:
	sub [hl]
	ld hl, wD168
	add hl, bc
	cp $0c
	jr nc, Jump_02_5047
	ld [hl], $01
	jr Jump_02_5049
Jump_02_5047:
	ld [hl], $00
Jump_02_5049:
	ld hl, wD05A
	add hl, bc
	ld a, [hl]
	cpl
	inc a
	ld [hl], a
Jump_02_5051:
	ld e, $00
	ld hl, wD05A
	add hl, bc
	ld a, [hl]
	bit 7, a
	jr nz, Jump_02_505e
	ld e, $10
Jump_02_505e:
	ld a, e
	ldh [hFFA3], a
	ld a, $08
	ldh [hFFA4], a
	call Call_1c71
	jr nc, Jump_02_5073
	ld hl, wD05A
	add hl, bc
	ld a, [hl]
	xor $ff
	inc a
	ld [hl], a
Jump_02_5073:
	call Call_1bcf
	ld hl, wD186
	add hl, bc
	ld a, [hl]
	cp $01
	ret z
	ld hl, wD1EF
	add hl, bc
	ld a, [hl]
	cp $01
	jr nz, Jump_02_50a5
	call Call_2fef
	push af
	ld a, [wC166]
	sla a
	ld e, a
	ld d, $00
	ld hl, Data_02_4ed7
	add hl, de
	ld e, [hl]
	pop af
	ld a, e
	jr c, Jump_02_509e
	cpl
	inc a
Jump_02_509e:
	ld hl, wD05A
	add hl, bc
	ld [hl], a
	jr Jump_02_50d0
Jump_02_50a5:
	ld hl, wD0E1
	add hl, bc
	ld a, [hl]
	and a
	jr nz, Jump_02_50ca
	ldh a, [hFFA5]
	and $03
	jr z, Jump_02_50ca
	cp $03
	jr z, Jump_02_50ca
	ld hl, wD12C
	add hl, bc
	ld a, [hl]
	ld hl, wD05A
	add hl, bc
	cp [hl]
	jr z, Jump_02_50d0
	ld a, [hl]
	xor $ff
	inc a
	ld [hl], a
	jr Jump_02_50cb
Jump_02_50ca:
	xor a
Jump_02_50cb:
	ld hl, wD12C
	add hl, bc
	ld [hl], a
Jump_02_50d0:
	ld hl, wD096
	add hl, bc
	ld a, [hl]
	dec a
	ld [hl], a
	bit 7, a
	jr z, Jump_02_50e6
	ld [hl], $07
	ld hl, wD177
	add hl, bc
	ld a, [hl]
	inc a
	and $01
	ld [hl], a
Jump_02_50e6:
	ret
Data_02_50e7:
	db $30, $d0
Data_02_50e9:
	db $02, $02, $02, $03, $03, $05, $09, $09
Jump_02_50f1:
	call Call_29da
	ld hl, wD0C3
	add hl, bc
	ld a, [hl]
	and a
	jr z, Jump_02_50fd
	dec [hl]
Jump_02_50fd:
	ld hl, wD0A5
	add hl, bc
	ld a, [hl]
	dec [hl]
	and a
	jr nz, Jump_02_515b
	ld hl, wD0B4
	add hl, bc
	ld a, [hl]
	dec [hl]
	and a
	jr nz, Jump_02_515b
	ld [hl], $00
	ld hl, wD0A5
	add hl, bc
	ld [hl], $00
	ld hl, wD186
	add hl, bc
	ld [hl], $00
	ld hl, wD11D
	add hl, bc
	ld [hl], $00
	ld hl, wD13B
	add hl, bc
	ld [hl], $02
	ld hl, wD258
	add hl, bc
	ld [hl], $00
	ld e, $00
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
	jr nz, Jump_02_5146
	inc e
Jump_02_5146:
	ld a, [wC166]
	sla a
	or e
	ld e, a
	ld d, $00
	ld hl, Data_02_4ed7
	add hl, de
	ld a, [hl]
	ld hl, wD05A
	add hl, bc
	ld [hl], a
	jr Jump_02_515b
Jump_02_515b:
	call Call_2920
	jp c, Jump_02_524d
	call Call_1d21
	jp nc, Jump_02_521a
	ld e, a
	ld a, [wC1DA]
	ld hl, wC1DB
	or [hl]
	jr z, Jump_02_517c
	call Call_1965
	ld hl, wC42B
	set 3, [hl]
	jp Jump_02_521a
Jump_02_517c:
	ld hl, wD0C3
	add hl, bc
	ld a, [hl]
	and a
	jp nz, Jump_02_521a
	call Call_2189
	jp nc, Jump_02_521a
	ld hl, wD1EF
	add hl, bc
	ld a, [hl]
	and a
	jp z, Jump_02_521a
	call Call_02_5525
	ld a, [wC1D8]
	and a
	jr nz, Jump_02_51b4
	ld hl, wD10E
	add hl, bc
	ld a, [hl]
	bit 7, a
	jp nz, Jump_02_51e3
	ld a, [wC1DE]
	inc a
	inc a
	cp $0a
	jr c, Jump_02_520a
	ld a, $0a
	jr Jump_02_520a
Jump_02_51b4:
	ld hl, wD159
	add hl, bc
	ld a, [hl]
	and a
	jr z, Jump_02_51d6
	inc a
	srl a
	and $07
	push bc
	ld c, a
	ld b, $00
	ld hl, Data_02_50e9
	add hl, bc
	ld a, [hl]
	pop bc
	ld hl, wD0FF
	add hl, bc
	ld [hl], a
	ld hl, wD159
	add hl, bc
	xor a
	ld [hl], a
Jump_02_51d6:
	ld hl, wD10E
	add hl, bc
	ld a, [hl]
	bit 7, a
	jr z, Jump_02_5205
	bit 6, a
	jr z, Jump_02_5205
Jump_02_51e3:
	and $bf
	ld [hl], a
	and $3f
	push af
	call Call_2e90
	pop af
	cp $09
	jr c, Jump_02_521a
	ld e, $04
	ld hl, wD05A
	add hl, bc
	ld a, [hl]
	bit 7, a
	jr z, Jump_02_51fe
	ld e, $fc
Jump_02_51fe:
	ld a, e
	ldh [hFF97], a
	call Call_19c1
	ret
Jump_02_5205:
	ld hl, wD0FF
	add hl, bc
	ld a, [hl]
Jump_02_520a:
	call Call_2e90
	ld hl, wD0FF
	add hl, bc
	ld a, [hl]
	inc a
	cp $0a
	jr c, Jump_02_5219
	ld a, $0a
Jump_02_5219:
	ld [hl], a
Jump_02_521a:
	call Call_1bcf
	ld hl, wD0B4
	add hl, bc
	ld a, [hl]
	and a
	jr nz, Jump_02_524d
	ld hl, wD0A5
	add hl, bc
	ld a, [hl]
	cp $53
	jr nc, Jump_02_524d
	ld hl, wD258
	add hl, bc
	ld [hl], $01
	ld hl, wD096
	add hl, bc
	ld a, [hl]
	dec [hl]
	and a
	jr nz, Jump_02_524d
	ld [hl], $07
	ld hl, wD159
	add hl, bc
	inc [hl]
	ld hl, wD177
	add hl, bc
	ld a, [hl]
	inc a
	and $01
	ld [hl], a
Jump_02_524d:
	ret
Jump_02_524e:
	call Call_2920
	jp c, Jump_02_524d
	call Call_29da
	ld hl, wD14A
	add hl, bc
	ld a, [hl]
	and a
	jr z, Jump_02_5260
	dec [hl]
Jump_02_5260:
	ld hl, wD0C3
	add hl, bc
	ld a, [hl]
	bit 7, a
	jr nz, Jump_02_526a
	inc [hl]
Jump_02_526a:
	ld hl, wD0A5
	add hl, bc
	ld a, [hl]
	and a
	jr z, Jump_02_5273
	dec [hl]
Jump_02_5273:
	call Call_1d21
	jr c, Jump_02_5281
	ld hl, wD21C
	add hl, bc
	ld [hl], $00
	jp Jump_02_5353
Jump_02_5281:
	ld e, a
	ld hl, wD21C
	add hl, bc
	ld a, [hl]
	and a
	jp nz, Jump_02_5353
	ld a, [wC1DA]
	ld hl, wC1DB
	or [hl]
	jp nz, Jump_02_5344
	ld a, e
	cp $02
	jp z, Jump_02_532e
	ld a, [wC1D8]
	and a
	jp nz, Jump_02_532e
	ld hl, wD0A5
	add hl, bc
	ld a, [hl]
	and a
	jp nz, Jump_02_5353
	ld hl, wD0C3
	add hl, bc
	ld a, [hl]
	cp $07
	jr nc, Jump_02_52d3
	ld hl, wD10E
	add hl, bc
	ld a, [hl]
	bit 7, a
	jr z, Jump_02_52d7
	ld e, a
	ld hl, wD03C
	add hl, bc
	ld a, [hl]
	cp $e0
	jr nc, Jump_02_52d7
	ld a, e
	inc a
	ld hl, wD10E
	add hl, bc
	ld [hl], a
	or $40
	ld [hl], a
	jr Jump_02_52d7
Jump_02_52d3:
	ld a, e
	and a
	jr z, Jump_02_532e
Jump_02_52d7:
	ld hl, wD0C3
	add hl, bc
	ld a, [hl]
	cp $10
	jr c, Jump_02_52e4
	xor a
	call Call_2e90
Jump_02_52e4:
	ld hl, wD186
	add hl, bc
	ld [hl], $01
	ld hl, wD0A5
	add hl, bc
	ld [hl], $4a
	ld hl, wD0B4
	add hl, bc
	ld [hl], $01
	ld hl, wD0C3
	add hl, bc
	ld [hl], $08
	ld hl, wD177
	add hl, bc
	ld [hl], $00
	ld hl, wD05A
	add hl, bc
	ld [hl], $00
	ld hl, wD249
	add hl, bc
	ld [hl], $00
	ld a, $01
	ld [wC1C1], a
	xor a
	ld [wC1C7], a
	ld a, $98
	ldh [hFFAC], a
	ld a, $44
	ldh [hFFF2], a
	ld a, [wC1DE]
	inc a
	cp $0a
	jr c, Jump_02_5329
	ld a, $0a
Jump_02_5329:
	ld [wC1DE], a
	jr Jump_02_5353
Jump_02_532e:
	ld hl, wD14A
	add hl, bc
	ld a, [hl]
	and a
	jr nz, Jump_02_5353
	ldh a, [hFrameCounter]
	srl a
	jr nc, Jump_02_5353
	ld a, $02
	rst $10
	dwb Call_0b_4074
	jr Jump_02_5353
Jump_02_5344:
	ld hl, wD000
	add hl, bc
	ld a, $03
	ld [hl], a
	call Call_1965
	ld hl, wC42B
	set 3, [hl]
Jump_02_5353:
	call Call_218b
	jp nc, Jump_02_5446
	ld hl, wD00F
	add hl, de
	ld a, [hl]
	cp $02
	jr z, Jump_02_536a
	cp $03
	jr z, Jump_02_536a
	cp $31
	jr nz, Jump_02_53b5
Jump_02_536a:
	ld hl, wD186
	add hl, de
	ld a, [hl]
	cp $02
	jr nz, Jump_02_53b5
	ld hl, wD000
	add hl, bc
	ld [hl], $03
	ld hl, wD000
	add hl, de
	ld [hl], $03
	ld hl, wD1A4
	add hl, bc
	ld [hl], $01
	ld hl, wD069
	add hl, bc
	ld [hl], $e8
	ld hl, wD05A
	add hl, bc
	ld a, [hl]
	bit 7, a
	ld [hl], $10
	jr z, Jump_02_5398
	ld [hl], $f0
Jump_02_5398:
	push bc
	ld b, d
	ld c, e
	ld hl, wD13B
	add hl, bc
	ld a, [hl]
	inc a
	cp $0a
	jr c, Jump_02_53a7
	ld a, $0a
Jump_02_53a7:
	push de
	call Call_2e90
	pop de
	pop bc
	ld hl, wD13B
	add hl, bc
	ld a, $01
	jr Jump_02_53f8
Jump_02_53b5:
	ld hl, wD294
	add hl, de
	ld a, [hl]
	bit 0, a
	jr z, Jump_02_53c8
	ld hl, wD05A
	add hl, bc
	ld a, [hl]
	cpl
	inc a
	ld [hl], a
	jr Jump_02_5446
Jump_02_53c8:
	ld hl, wD2A3
	add hl, de
	ld a, [hl]
	bit 3, a
	jr z, Jump_02_53dc
	and $f0
	swap a
	ld hl, wD186
	add hl, de
	ld [hl], a
	jr Jump_02_53e2
Jump_02_53dc:
	ld hl, wD000
	add hl, de
	ld [hl], $03
Jump_02_53e2:
	ld hl, wD13B
	add hl, bc
	ld a, [hl]
	inc a
	cp $0a
	jr c, Jump_02_53f8
	ld a, [wC283]
	and a
	jr nz, Jump_02_53f6
	ld a, $0a
	jr Jump_02_53f8
Jump_02_53f6:
	ld a, $0b
Jump_02_53f8:
	ld [hl], a
	push de
	call Call_2e90
	pop de
	ld hl, wD1A4
	add hl, de
	ld [hl], $01
	ld hl, wD00F
	add hl, de
	ld a, [hl]
	cp $2e
	jr z, Jump_02_5411
	cp $23
	jr nz, Jump_02_5420
Jump_02_5411:
	ld a, $dc
	ld hl, wD069
	add hl, de
	ld [hl], a
	xor a
	ld hl, wD05A
	add hl, de
	ld [hl], a
	jr Jump_02_543f
Jump_02_5420:
	ld a, $cc
	ld hl, wD069
	add hl, de
	ld [hl], a
	ld a, $45
	ldh [hFFF2], a
	ld hl, wD05A
	add hl, bc
	ld a, [hl]
	bit 7, a
	jr nz, Jump_02_5438
	ld a, $12
	jr Jump_02_543a
Jump_02_5438:
	ld a, $ee
Jump_02_543a:
	ld hl, wD05A
	add hl, de
	ld [hl], a
Jump_02_543f:
	push bc
	ld b, d
	ld c, e
	call Call_02_7c62
	pop bc
Jump_02_5446:
	ld e, $00
	ld hl, wD05A
	add hl, bc
	ld a, [hl]
	bit 7, a
	jr nz, Jump_02_5453
	ld e, $0f
Jump_02_5453:
	ld a, e
	ldh [hFFA3], a
	ld a, $08
	ldh [hFFA4], a
	call Call_1c71
	jr nc, Jump_02_546b
	ld a, $43
	ldh [hFFF2], a
	ld hl, wD05A
	add hl, bc
	ld a, [hl]
	cpl
	inc a
	ld [hl], a
Jump_02_546b:
	call Call_1bcf
	ret
Jump_02_546f:
	call Call_1d21
	jr nc, Jump_02_54c0
	ld e, a
	ld a, [wC1DA]
	ld hl, wC1DB
	or [hl]
	jr nz, Jump_02_54bd
	call Call_02_5525
	ld hl, wD00F
	add hl, bc
	ld a, [hl]
	cp $02
	jr z, Jump_02_5492
	cp $03
	jr z, Jump_02_5492
	cp $31
	jr nz, Jump_02_54a8
Jump_02_5492:
	ld a, $09
	ldh [hFF9B], a
	ld a, $20
	ldh [hFF97], a
	ld a, $03
	ldh [hFF98], a
	push bc
	call Call_2e30
	call Call_2ed7
	pop bc
	jr Jump_02_54c0
Jump_02_54a8:
	ld hl, wD0FF
	add hl, bc
	push hl
	ld a, [hl]
	call Call_2e90
	pop hl
	ld a, [hl]
	inc a
	cp $0a
	jr c, Jump_02_54ba
	ld a, $0a
Jump_02_54ba:
	ld [hl], a
	jr Jump_02_54c0
Jump_02_54bd:
	call Call_1965
Jump_02_54c0:
	ld e, $00
	ld hl, wD05A
	add hl, bc
	ld a, [hl]
	bit 7, a
	jr nz, Jump_02_54cd
	ld e, $10
Jump_02_54cd:
	ld a, e
	ldh [hFFA3], a
	ld a, $08
	ldh [hFFA4], a
	call Call_1c71
	jr nc, Jump_02_54e2
	ld hl, wD05A
	add hl, bc
	ld a, [hl]
	xor $ff
	inc a
	ld [hl], a
Jump_02_54e2:
	call Call_1bcf
	ldh a, [hFFA5]
	and $03
	jr z, Jump_02_550c
	xor a
	ld hl, wD05A
	add hl, bc
	ld [hl], a
	ld hl, wD177
	add hl, bc
	ld [hl], a
	ld hl, wD258
	add hl, bc
	ld [hl], a
	ld hl, wD096
	ld [hl], $02
	ld hl, wD186
	add hl, bc
	ld [hl], $01
	ld hl, wD0A5
	add hl, bc
	ld [hl], $e0
Jump_02_550c:
	ld hl, wD258
	add hl, bc
	ld a, [hl]
	and a
	ret z
	ld hl, wD096
	add hl, bc
	dec [hl]
	ret nz
	ld [hl], $07
	ld hl, wD177
	add hl, bc
	ld a, [hl]
	inc a
	and $01
	ld [hl], a
	ret

Call_02_5525:
	ld hl, wD186
	add hl, bc
	ld [hl], $02
	ld hl, wD21C
	add hl, bc
	ld [hl], $01
	ld hl, wD249
	add hl, bc
	ld [hl], $01
	ld de, $0000
	ld hl, hFF9B
	ld a, [wD2D4]
	sub [hl]
	ld hl, hFF9C
	ld a, [wD2D5]
	sbc a, [hl]
	bit 7, a
	jr z, Jump_02_554d
	inc e
Jump_02_554d:
	ld hl, Data_02_50e7
	add hl, de
	ld a, [hl]
	ld hl, wD05A
	add hl, bc
	ld [hl], a
	xor a
	ld hl, wD078
	add hl, bc
	ld [hl], a
	ld hl, wD0C3
	add hl, bc
	ld [hl], a
	ld hl, wD0A5
	add hl, bc
	ld [hl], $04
	ld hl, wD14A
	add hl, bc
	ld [hl], $08
	ld a, $45
	ldh [hFFF2], a
	ret
Data_02_5573:
	db $3a, $26, $38, $26, $40, $26, $3e, $26, $38, $06, $3a, $06, $3e, $06, $40, $06
	db $3a, $27, $38, $27, $40, $27, $3e, $27, $38, $07, $3a, $07, $3e, $07, $40, $07
	db $38, $29, $36, $29, $3c, $29, $3a, $29, $36, $09, $38, $09, $3a, $09, $3c, $09
Data_02_55a3:
	db $3c, $26, $42, $26, $3c, $06, $42, $06, $3c, $27, $42, $27, $3c, $07, $42, $07
Jump_02_55b3:
	ld hl, wD177
	add hl, bc
	ld a, [hl]
	ldh [hFF97], a
	ld hl, wD0E1
	add hl, bc
	ld a, [hl]
	swap a
	ldh [hFF98], a
	ld hl, wD05A
	add hl, bc
	ld a, [hl]
	ld hl, $0000
	bit 7, a
	jr nz, Jump_02_55d1
	ld l, $08
Jump_02_55d1:
	push hl
	ldh a, [hFF97]
	ld e, a
	sla e
	sla e
	ld d, $00
	add hl, de
	ldh a, [hFF98]
	ld e, a
	add hl, de
	ld de, Data_02_5573
	add hl, de
	call Call_27bd
	ld hl, wD0E1
	add hl, bc
	ld a, [hl]
	cp $02
	jr nz, Jump_02_55f4
	pop hl
	jp Jump_02_567f
Jump_02_55f4:
	ldh [hFF98], a
	ld hl, wD177
	add hl, bc
	ld a, [hl]
	ldh [hFF97], a
	pop hl
	ld a, l
	ldh [hFF9A], a
	srl l
	ldh a, [hFF97]
	sla a
	ld e, a
	ld d, $00
	add hl, de
	ldh a, [hFF98]
	swap a
	srl a
	ld e, a
	add hl, de
	ld de, Data_02_55a3
	add hl, de
	ld a, [hli]
	ldh [hFF9F], a
	ld a, [hl]
	ldh [hFFA0], a
	ld hl, wD03C
	add hl, bc
	ld a, [hl]
	ld hl, hFFBA
	sub [hl]
	add a, $01
	ldh [hFF97], a
	ld hl, wD02D
	add hl, bc
	ld a, [hl]
	ld d, a
	ld hl, wD01E
	add hl, bc
	ld a, [hl]
	add a, $08
	ld e, a
	ld a, $00
	adc a, d
	ld d, a
	ld a, e
	ld hl, hFFB8
	sub [hl]
	ldh [hFF98], a
	ld hl, hFFB9
	ld a, d
	sbc a, [hl]
	ldh [hFF99], a
	ld hl, hFF99
	ldh a, [hFF98]
	add a, $20
	ld e, a
	ld a, $00
	adc a, [hl]
	and a
	jr nz, Jump_02_567f
	ld hl, hFF9A
	ldh a, [hFF98]
	add a, [hl]
	ldh [hFF98], a
	ld hl, hFF99
	ld a, $00
	adc a, [hl]
	ld [hl], a
	ld hl, wC000
	ldh a, [hFFC1]
	ld e, a
	ld d, $00
	add hl, de
	ldh a, [hFF97]
	ld [hli], a
	ldh a, [hFF98]
	ld [hli], a
	ldh a, [hFF9F]
	ld [hli], a
	ldh a, [hFFA0]
	ld [hl], a
	call Call_28fd
Jump_02_567f:
	ret
	db $44, $46, $44, $66, $44, $06, $44, $26, $46, $46, $46, $66, $46, $06, $46, $26
	db $44, $47, $44, $67, $44, $07, $44, $27, $46, $47, $46, $67, $46, $07, $46, $27
	db $3e, $49, $3e, $69, $3e, $09, $3e, $29, $3e, $49, $3e, $69, $3e, $09, $3e, $29
Data_02_56b0:
	db $80, $56, $90, $56, $a0, $56
Jump_02_56b6:
	ld hl, wD177
	add hl, bc
	ld a, [hl]
	and a
	jr z, Jump_02_56cd
	ld de, $0008
	ld hl, wD11D
	add hl, bc
	ld a, [hl]
	and a
	jr z, Jump_02_56da
	ld e, $0c
	jr Jump_02_56da
Jump_02_56cd:
	ld de, $0000
	ld hl, wD11D
	add hl, bc
	ld a, [hl]
	and a
	jr z, Jump_02_56da
	ld e, $04
Jump_02_56da:
	ld hl, wD00F
	add hl, bc
	ld a, [hl]
	cp $31
	jr z, Jump_02_56e7
	bit 2, e
	jr nz, Jump_02_5721
Jump_02_56e7:
	push de
	ld hl, wD01E
	add hl, bc
	ld a, [hl]
	ldh [hFF98], a
	ld hl, wD02D
	add hl, bc
	ld a, [hl]
	ldh [hFF99], a
	ld hl, wD03C
	add hl, bc
	ld e, [hl]
	ld hl, wD04B
	add hl, bc
	ld d, [hl]
	ld a, e
	add a, $02
	ldh [hFF97], a
	ld a, d
	adc a, $00
	ldh [hFF9B], a
	ld hl, wD0E1
	add hl, bc
	ld e, [hl]
	sla e
	ld d, $00
	ld hl, Data_02_56b0
	add hl, de
	ld a, [hli]
	ld d, [hl]
	ld l, a
	ld h, d
	pop de
	add hl, de
	call Call_2769
	ret
Jump_02_5721:
	push de
	ld hl, wD0E1
	add hl, bc
	ld e, [hl]
	sla e
	ld d, $00
	ld hl, Data_02_56b0
	add hl, de
	ld a, [hli]
	ld d, [hl]
	ld l, a
	ld h, d
	push hl
	ld hl, wD186
	add hl, bc
	ld a, [hl]
	cp $03
	jr nz, Jump_02_574d
	ld hl, wD177
	add hl, bc
	ld a, [hl]
	sla a
	sla a
	sla a
	pop hl
	add a, l
	ld l, a
	jr Jump_02_574e
Jump_02_574d:
	pop hl
Jump_02_574e:
	pop de
	add hl, de
	call Call_27bd
	ret

Call_02_5754:
	call Call_02_5758
	rst $18

Call_02_5758:
	ld hl, wD05A
	add hl, bc
	ld [hl], $f8
	xor a
	ld hl, wD186
	add hl, bc
	ld [hl], a
	ld hl, wD195
	add hl, bc
	ld [hl], a
	ld a, $02
	ld hl, wD276
	add hl, bc
	ld [hl], a
	inc a
	ld hl, wD285
	add hl, bc
	ld [hl], a
	ret

Func_02_5777:
	call Call_25cb
	jp c, Jump_02_5798
	call Call_29da
	ld hl, wD069
	add hl, bc
	ld a, $01
	add a, [hl]
	cp $20
	jp nc, Jump_02_578e
	ld a, $20
Jump_02_578e:
	ld [hl], a
	call Call_1a3d
	call Call_1a79
	call Call_02_579c
Jump_02_5798:
	call Call_02_57a6
	ret

Call_02_579c:
	ld hl, wD186
	add hl, bc
	ld a, [hl]
	rst $00
JumpTable_02_57a2:
	dw Jump_02_57b0
	dw Jump_02_585c

Call_02_57a6:
	ld hl, wD186
	add hl, bc
	ld a, [hl]
	rst $00
JumpTable_02_57ac:
	dw Jump_02_5875
	dw Jump_02_588d
Jump_02_57b0:
	call Call_2920
	jp c, Jump_02_585b
	call Call_1d21
	jr nc, Jump_02_5812
	ld e, a
	ld a, [wC1DA]
	ld hl, wC1DB
	or [hl]
	jr nz, Jump_02_5802
	ld a, e
	cp $02
	jr z, Jump_02_57f1
	and a
	jr z, Jump_02_57f1
	call Call_2189
	jr nc, Jump_02_57f1
	ld hl, wD186
	add hl, bc
	inc [hl]
	ld hl, wD1A4
	add hl, bc
	ld [hl], $02
	ld hl, wD05A
	add hl, bc
	ld [hl], $00
	ld hl, wD0A5
	add hl, bc
	ld [hl], $20
	call Call_25f8
	call Call_2e64
	jr Jump_02_580c
Jump_02_57f1:
	ldh a, [hFrameCounter]
	srl a
	jr nc, Jump_02_5812
	ld a, $02
	rst $10
	dwb Call_0b_4074
	call Call_3000
	jr Jump_02_5812
Jump_02_5802:
	ld hl, wD000
	add hl, bc
	ld a, $03
	ld [hl], a
	call Call_1965
Jump_02_580c:
	ld hl, wC42A
	set 1, [hl]
	ret
Jump_02_5812:
	call Call_218b
	jr nc, Jump_02_5820
	ld hl, wD05A
	add hl, bc
	ld a, [hl]
	xor $ff
	inc a
	ld [hl], a
Jump_02_5820:
	ld e, $00
	ld hl, wD05A
	add hl, bc
	ld a, [hl]
	bit 7, a
	jr nz, Jump_02_582d
	ld e, $10
Jump_02_582d:
	ld a, e
	ldh [hFFA3], a
	ld a, $08
	ldh [hFFA4], a
	call Call_1c71
	jr nc, Jump_02_5842
	ld hl, wD05A
	add hl, bc
	ld a, [hl]
	xor $ff
	inc a
	ld [hl], a
Jump_02_5842:
	call Call_1bcf
	ld hl, wD096
	add hl, bc
	ld a, [hl]
	dec a
	ld [hl], a
	bit 7, a
	jr z, Jump_02_585b
	ld [hl], $07
	ld hl, wD177
	add hl, bc
	ld a, [hl]
	inc a
	and $01
	ld [hl], a
Jump_02_585b:
	ret
Jump_02_585c:
	ld hl, wD0A5
	add hl, bc
	ld a, [hl]
	and a
	jr z, Jump_02_5869
	dec [hl]
	call Call_1bcf
	ret
Jump_02_5869:
	call Call_29ef
	ret
Data_02_586d:
	db $34, $01, $36, $01, $36, $21, $34, $21
Jump_02_5875:
	ld hl, wD177
	add hl, bc
	ld a, [hl]
	ld d, $00
	ld e, a
	sla e
	sla e
	ld hl, Data_02_586d
	add hl, de
	call Call_27bd
	ret
Data_02_5889:
	db $48, $41, $48, $61
Jump_02_588d:
	ld hl, Data_02_5889
	call Call_27bd
	ret

Call_02_5894:
	ld a, $0e
	call Call_26be
	jr nc, Jump_02_58b6
	ld de, $0000
	ld hl, wD00F
Jump_02_58a1:
	ld a, [hli]
	cp $1e
	jr nz, Jump_02_58ae
	inc e
	ld a, e
	cp $0f
	jr nz, Jump_02_58a1
	jr Jump_02_58fc
Jump_02_58ae:
	ld hl, wD000
	add hl, de
	ld [hl], $00
	jr Call_02_5894
Jump_02_58b6:
	ld hl, wD1B3
	add hl, de
	ldh a, [hFF97]
	add a, $08
	ld [hl], a
	ldh a, [hFF98]
	adc a, $00
	ld hl, wD1C2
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
	add a, $08
	ld hl, wD1D1
	add hl, de
	ld [hl], a
	ld hl, wD05A
	add hl, de
	ld [hl], $f6
	ld hl, wD069
	add hl, de
	ld [hl], $d0
	ld hl, wD11D
	add hl, de
	ld [hl], $d8
	ld hl, wD0A5
	add hl, de
	ld [hl], $01
Jump_02_58fc:
	rst $18
Data_02_58fd:
	db $60, $01, $62, $01, $62, $21, $60, $21

Func_02_5905:
	call Call_25cb
	jp c, Jump_02_59dd
	ld hl, wD069
	add hl, bc
	ld a, $02
	add a, [hl]
	cp $30
	jr nc, Jump_02_5918
	ld a, $30
Jump_02_5918:
	ld [hl], a
	ld hl, wD11D
	add hl, bc
	ld a, $02
	add a, [hl]
	cp $20
	jr nc, Jump_02_5926
	ld a, $20
Jump_02_5926:
	ld [hl], a
	ld hl, wD0A5
	add hl, bc
	ld a, [hl]
	and a
	jr z, Jump_02_5940
	dec [hl]
	ld hl, wD03C
	add hl, bc
	ld a, [hl]
	push hl
	push af
	add a, $fe
	ld [hl], a
	call Call_02_45df
	pop af
	pop hl
	ld [hl], a
Jump_02_5940:
	call Call_1a3d
	call Call_1a79
	call Call_29fc
	ld hl, wD069
	add hl, bc
	ld a, [hl]
	ldh [hFF99], a
	push hl
	ld hl, wD11D
	add hl, bc
	ld a, [hl]
	pop hl
	ld [hl], a
	ld hl, wD087
	add hl, bc
	ld a, [hl]
	ldh [hFF9A], a
	push hl
	ld hl, wD12C
	add hl, bc
	ld a, [hl]
	pop hl
	ld [hl], a
	ld hl, wD03C
	add hl, bc
	ld a, [hl]
	ldh [hFF9B], a
	push hl
	ld hl, wD1D1
	add hl, bc
	ld a, [hl]
	pop hl
	ld [hl], a
	ld hl, wD04B
	add hl, bc
	ld a, [hl]
	ldh [hFF9C], a
	push hl
	ld hl, wD1E0
	add hl, bc
	ld a, [hl]
	pop hl
	ld [hl], a
	call Call_1a79
	ld hl, wD069
	add hl, bc
	ld a, [hl]
	push hl
	ld hl, wD11D
	add hl, bc
	ld [hl], a
	pop hl
	ldh a, [hFF99]
	ld [hl], a
	ld hl, wD087
	add hl, bc
	ld a, [hl]
	push hl
	ld hl, wD12C
	add hl, bc
	ld [hl], a
	pop hl
	ldh a, [hFF9A]
	ld [hl], a
	ld hl, wD03C
	add hl, bc
	ld a, [hl]
	push hl
	ld hl, wD1D1
	add hl, bc
	ld [hl], a
	pop hl
	ldh a, [hFF9B]
	ld [hl], a
	ld hl, wD04B
	add hl, bc
	ld a, [hl]
	push hl
	ld hl, wD1E0
	add hl, bc
	ld [hl], a
	pop hl
	ldh a, [hFF9C]
	ld [hl], a
	ld hl, wD096
	add hl, bc
	ld a, [hl]
	cp $00
	jr z, Jump_02_59ce
	dec [hl]
Jump_02_59ce:
	ld a, [hl]
	and a
	jr nz, Jump_02_59dd
	ld [hl], $02
	ld hl, wD177
	add hl, bc
	ld a, [hl]
	inc a
	and $03
	ld [hl], a
Jump_02_59dd:
	ld hl, wD177
	add hl, bc
	ld a, [hl]
	sla a
	ld e, a
	ld d, $00
	ld hl, Data_02_58fd
	add hl, de
	push hl
	call Call_2893
	ld hl, wD1B3
	add hl, bc
	ld a, [hl]
	ld e, a
	ld hl, wD1C2
	add hl, bc
	ld a, [hl]
	ld d, a
	ld hl, wD01E
	add hl, bc
	ld a, e
	sub [hl]
	ldh [hFF98], a
	push af
	ld hl, wD02D
	add hl, bc
	pop af
	ld a, d
	sbc a, [hl]
	ldh [hFF99], a
	ldh a, [hFF98]
	add a, e
	ld e, a
	ldh a, [hFF99]
	adc a, d
	ld d, a
	ld a, e
	add a, $f8
	ldh [hFF98], a
	ld [wD2E4], a
	ld a, d
	adc a, $ff
	ldh [hFF99], a
	ld [wD2E5], a
	ld hl, wD03C
	add hl, bc
	ld a, [hl]
	ldh [hFF97], a
	ld hl, wD04B
	add hl, bc
	ld a, [hl]
	ldh [hFFA6], a
	pop hl
	push hl
	call Call_2861
	ld hl, wD01E
	add hl, bc
	ld a, [hl]
	ldh [hFF98], a
	ld hl, wD02D
	add hl, bc
	ld a, [hl]
	ldh [hFF99], a
	ld hl, wD1D1
	add hl, bc
	ld a, [hl]
	ldh [hFF97], a
	ld hl, wD1E0
	add hl, bc
	ld a, [hl]
	ldh [hFFA6], a
	pop hl
	push hl
	call Call_2861
	ld a, [wD2E4]
	ldh [hFF98], a
	ld a, [wD2E5]
	ldh [hFF99], a
	ld hl, wD1D1
	add hl, bc
	ld a, [hl]
	ldh [hFF97], a
	ld hl, wD1E0
	add hl, bc
	ld a, [hl]
	ldh [hFFA6], a
	pop hl
	call Call_2861
	ret
Data_02_5a76:
	db $80, $0a, $90, $06

Func_02_5a7a:
	ld e, $00
	ld hl, wD03C
	add hl, bc
	ld a, [hl]
	add a, $08
	ld [hl], a
	cp $60
	jr c, Jump_02_5a8e
	inc e
	cp $a0
	jr c, Jump_02_5a8e
	inc e
Jump_02_5a8e:
	ld hl, wD12C
	add hl, bc
	ld a, e
	ld [hl], a
	ld hl, wD01E
	add hl, bc
	ld a, [hl]
	ld hl, wD1B3
	add hl, bc
	ld [hl], a
	ld hl, wD02D
	add hl, bc
	ld a, [hl]
	push hl
	ld hl, wD1C2
	add hl, bc
	ld [hl], a
	ld hl, wD01E
	add hl, bc
	ld a, [hl]
	sub $0c
	ldh [hFF97], a
	pop hl
	ld a, [hl]
	sbc a, $00
	ld hl, wD1E0
	add hl, bc
	ld [hl], a
	ldh a, [hFF97]
	ld hl, wD1D1
	add hl, bc
	ld [hl], a
	ld a, [wC160]
	and a
	jr z, Jump_02_5acf
	ld a, [wC163]
	cp $18
	jr nc, Jump_02_5aea
Jump_02_5acf:
	ld a, [wD2F8]
	sla a
	ld e, a
	ld d, $00
	ld hl, Data_02_5a76
	add hl, de
	ld a, [hli]
	push hl
	ld hl, wD0C3
	add hl, bc
	ld [hl], a
	pop hl
	ld a, [hl]
	ld hl, wD13B
	add hl, bc
	ld [hl], a
	ret
Jump_02_5aea:
	ldh a, [hFrameCounter]
	and $3c
	add a, $78
	ld hl, wD0B4
	add hl, bc
	ld [hl], a
	ld hl, wD186
	add hl, bc
	ld [hl], $02
	ret
Data_02_5afc:
	db $02, $03, $02

Func_02_5aff:
	call Call_25cb
	jp c, Jump_02_5b2b
	ld hl, wD186
	add hl, bc
	ld e, [hl]
	ld d, $00
	ld hl, Data_02_5afc
	add hl, de
	ld a, [hl]
	ld hl, wD069
	add hl, bc
	add a, [hl]
	bit 7, a
	jr nz, Jump_02_5b21
	cp $40
	jp c, Jump_02_5b21
	ld a, $40
Jump_02_5b21:
	ld [hl], a
	call Call_1a3d
	call Call_1a79
	call Call_02_5b2f
Jump_02_5b2b:
	call Call_02_5d9f
	ret

Call_02_5b2f:
	ld hl, wD186
	add hl, bc
	ld a, [hl]
	rst $00
JumpTable_02_5b35:
	dw Jump_02_5b3f
	dw Jump_02_5d44
	dw Jump_02_5b3f
Data_02_5b3b:
	dw Jump_1c30
Data_02_5b3d:
	dw Jump_3720
Jump_02_5b3f:
	call Call_2920
	jp c, Jump_02_5d43
	call Call_29da
	ld hl, wD186
	add hl, bc
	ld a, [hl]
	cp $02
	jr z, Jump_02_5b6d
	ld hl, wD0C3
	add hl, bc
	dec [hl]
	jr nz, Jump_02_5b6d
	ld hl, wD13B
	add hl, bc
	dec [hl]
	bit 7, [hl]
	jr z, Jump_02_5b6d
	ld hl, wD186
	add hl, bc
	ld [hl], $02
	ld hl, wD0E1
	add hl, bc
	ld [hl], $00
Jump_02_5b6d:
	ld e, $fc
	ldh a, [hFrameCounter]
	and $40
	jr nz, Jump_02_5b77
	ld e, $04
Jump_02_5b77:
	ld hl, wD05A
	add hl, bc
	ld [hl], e
	ld e, $01
	call Call_2fef
	jr nc, Jump_02_5b93
	dec e
	ld hl, wD186
	add hl, bc
	ld a, [hl]
	cp $02
	jr nz, Jump_02_5b93
	ld hl, wD05A
	add hl, bc
	ld [hl], $f8
Jump_02_5b93:
	ld hl, wD195
	add hl, bc
	ld [hl], e
	call Call_1d21
	jr nc, Jump_02_5c01
	ld e, a
	ld a, [wC1DA]
	ld hl, wC1DB
	or [hl]
	jr nz, Jump_02_5be8
	ld a, e
	cp $02
	jr z, Jump_02_5be0
	and a
	jr z, Jump_02_5be0
	call Call_2189
	jr nc, Jump_02_5be0
	xor a
	ld hl, wD0E1
	add hl, bc
	ld [hl], a
	ld hl, wD05A
	add hl, bc
	ld [hl], a
	ld hl, wD069
	add hl, bc
	ld [hl], a
	ld hl, wD186
	add hl, bc
	ld [hl], $01
	ld hl, wD195
	add hl, bc
	ld a, [hl]
	xor $01
	ld [hl], a
	call Call_25f8
	ld a, $05
	call Call_2e90
	ld hl, wC42B
	set 5, [hl]
	ret
Jump_02_5be0:
	ld a, $02
	rst $10
	dwb Call_0b_4074
	jr Jump_02_5c01
Jump_02_5be8:
	ld hl, wD186
	add hl, bc
	ld [hl], $01
	ld hl, wD000
	add hl, bc
	ld a, [hl]
	push af
	push hl
	call Call_1965
	pop hl
	pop af
	ld [hl], a
	ld hl, wC42B
	set 5, [hl]
	ret
Jump_02_5c01:
	ld hl, wD05A
	add hl, bc
	ld a, [hl]
	cp $f8
	jr nz, Jump_02_5c49
	ld hl, wD0E1
	add hl, bc
	ld a, [hl]
	and a
	jr nz, Jump_02_5c49
	ld hl, wD02D
	add hl, bc
	ld a, [hl]
	push af
	ld hl, wD01E
	add hl, bc
	ld a, [hl]
	push af
	sub $10
	ld [hl], a
	push af
	ld hl, wD02D
	add hl, bc
	pop af
	ld a, [hl]
	sbc a, $00
	ld [hl], a
	ld hl, hFFA3
	xor a
	ld [hli], a
	ld [hl], $08
	call Call_1c71
	jr nc, Jump_02_5c3d
	ld hl, wD0B4
	add hl, bc
	ld [hl], $00
Jump_02_5c3d:
	pop af
	ld hl, wD01E
	add hl, bc
	ld [hl], a
	pop af
	ld hl, wD02D
	add hl, bc
	ld [hl], a
Jump_02_5c49:
	ld hl, wD0D2
	add hl, bc
	ld a, [hl]
	and a
	jr z, Jump_02_5c55
	dec [hl]
	jp Jump_02_5d2e
Jump_02_5c55:
	call Call_1bcf
	ldh a, [hFFA5]
	and $03
	jr z, Jump_02_5c64
	ld hl, wD0E1
	add hl, bc
	ld [hl], $00
Jump_02_5c64:
	ld hl, wD0B4
	add hl, bc
	ld a, [hl]
	and a
	jr z, Jump_02_5cc2
	dec [hl]
	ld hl, wD0A5
	add hl, bc
	ld a, [hl]
	dec [hl]
	cp $0c
	jr z, Jump_02_5c9b
	and a
	jp nz, Jump_02_5d2e
	ld hl, wD11D
	add hl, bc
	ld a, [hl]
	and a
	jr z, Jump_02_5c88
	ld [hl], $00
	call Call_02_5ef4
Jump_02_5c88:
	ld a, [wD2F8]
	ld e, a
	ld d, $00
	ld hl, Data_02_5b3b
	add hl, de
	ld a, [hl]
	ld hl, wD0A5
	add hl, bc
	ld [hl], a
	jp Jump_02_5d2e
Jump_02_5c9b:
	call Call_10e4
	bit 3, a
	jr nz, Jump_02_5ca6
	and $07
	jr Jump_02_5cad
Jump_02_5ca6:
	and $0b
	cp $0b
	jr nz, Jump_02_5cad
	dec a
Jump_02_5cad:
	ld e, a
	ld d, $00
	ld hl, wD000
	add hl, de
	ld a, [hl]
	and a
	jr nz, Jump_02_5d2e
	ld hl, wD11D
	add hl, bc
	ld [hl], $01
	jr Jump_02_5d2e
	db $18, $6c
Jump_02_5cc2:
	ld hl, wD1EF
	add hl, bc
	ld a, [hl]
	and a
	jr z, Jump_02_5d2e
	call Call_10e4
	xor a
	ldh [hFF97], a
	ld e, $bc
	ld hl, wD03C
	add hl, bc
	ld a, [hl]
	cp $a0
	jr nc, Jump_02_5cf2
	ld d, a
	ld a, $01
	ldh [hFF97], a
	ld e, $e8
	ld a, d
	cp $98
	jr c, Jump_02_5cf2
	xor a
	ldh [hFF97], a
	ldh a, [hFFBC]
	and $01
	jr nz, Jump_02_5cf2
	ld e, $bc
Jump_02_5cf2:
	ld hl, wD069
	add hl, bc
	ld [hl], e
	ldh a, [hFFBC]
	and $01
	ld hl, hFF97
	and [hl]
	ld e, a
	ld a, [wD2F8]
	and a
	jr nz, Jump_02_5d07
	ld e, a
Jump_02_5d07:
	ld a, e
	and a
	jr z, Jump_02_5d10
	call Call_10e4
	and $01
Jump_02_5d10:
	ld e, a
	ld d, $00
	ld hl, Data_02_5b3d
	add hl, de
	ld a, [hl]
	ld hl, wD0D2
	add hl, bc
	ld [hl], a
	ldh a, [hFFBC]
	and $1f
	or $c0
	ld hl, wD0B4
	add hl, bc
	ld [hl], a
	ld hl, wD0E1
	add hl, bc
	ld [hl], $01
Jump_02_5d2e:
	ld hl, wD096
	add hl, bc
	dec [hl]
	ld a, [hl]
	bit 7, a
	jr z, Jump_02_5d43
	ld [hl], $07
	ld hl, wD177
	add hl, bc
	ld a, [hl]
	inc a
	and $01
	ld [hl], a
Jump_02_5d43:
	ret
Jump_02_5d44:
	ld hl, wD1A4
	add hl, bc
	ld [hl], $01
	ld hl, wD0E1
	add hl, bc
	ld [hl], $00
	call Call_29da
	call Call_2920
	ret
Data_02_5d57:
	db $92, $27, $90, $27
Data_02_5d5b:
	db $96, $27, $94, $27, $9a, $27, $98, $27, $9a, $27, $98, $27, $90, $07, $92, $07
	db $94, $07, $96, $07, $98, $07, $9a, $07, $98, $07, $9a, $07
Data_02_5d77:
	db $a6, $27, $a4, $27, $a2, $27, $a0, $27, $a4, $07, $a6, $07, $a0, $07, $a2, $07
Data_02_5d87:
	db $a0, $47, $a2, $47, $a2, $67, $a0, $67
Data_02_5d8f:
	db $94, $47, $96, $47, $96, $67, $94, $67, $08, $00
Data_02_5d99:
	db $66, $41, $66, $61
Data_02_5d9d:
	db $05, $03

Call_02_5d9f:
	ld hl, wD186
	add hl, bc
	ld a, [hl]
	rst $00
JumpTable_02_5da5:
	dw Jump_02_5dab
	dw Call_02_5ea0
	dw Jump_02_5dab
Jump_02_5dab:
	ld d, $00
	ld hl, wD11D
	add hl, bc
	ld a, [hl]
	and a
	jr z, Jump_02_5df3
	ld hl, wD03C
	add hl, bc
	ld a, [hl]
	sub $09
	ldh [hFF97], a
	ld hl, wD04B
	add hl, bc
	ld a, [hl]
	ldh [hFFA6], a
	ld hl, wD01E
	add hl, bc
	ld a, [hl]
	ldh [hFF98], a
	ld hl, wD02D
	add hl, bc
	ld a, [hl]
	ldh [hFF99], a
	ld hl, wD195
	add hl, bc
	ld a, [hl]
	ld e, a
	ld hl, Data_02_5d9d
	add hl, de
	ld a, [hl]
	ld hl, hFF98
	add a, [hl]
	ldh [hFF98], a
	ldh a, [hFF99]
	adc a, $00
	ldh [hFF99], a
	sla e
	ld hl, Data_02_5d99
	add hl, de
	call Call_2861
Jump_02_5df3:
	ld hl, wD069
	add hl, bc
	ld a, [hl]
	and a
	jr z, Jump_02_5e3e
	ld hl, wD11D
	add hl, bc
	ld a, [hl]
	and a
	jr nz, Jump_02_5e43
	ld hl, wD195
	add hl, bc
	ld a, [hl]
	swap a
	ld e, a
	ld d, $00
	ld hl, Data_02_5d5b
	add hl, de
	call Call_27bd
	ld hl, wD03C
	add hl, bc
	ld a, [hl]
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
	ld hl, wD195
	add hl, bc
	ld a, [hl]
	sla a
	sla a
	sla a
	add a, $04
	ld e, a
	jr Jump_02_5e96
Jump_02_5e3e:
	ld hl, wD11D
	add hl, bc
	ld a, [hl]
Jump_02_5e43:
	sla a
	sla a
	sla a
	ld e, a
	ld hl, wD195
	add hl, bc
	ld a, [hl]
	swap a
	add a, e
	ld e, a
	ld hl, wD177
	add hl, bc
	ld a, [hl]
	sla a
	sla a
	add a, e
	ld e, a
	ld hl, Data_02_5d57
	add hl, de
	call Call_27bd
	ld hl, wD03C
	add hl, bc
	ld a, [hl]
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
	ld hl, wD195
	add hl, bc
	ld a, [hl]
	sla a
	sla a
	sla a
	ld e, a
	ld hl, wD177
	add hl, bc
	ld a, [hl]
	sla a
	sla a
	add a, e
	ld e, a
Jump_02_5e96:
	ld d, $00
	ld hl, Data_02_5d77
	add hl, de
	call Call_2769
	ret

Call_02_5ea0:
	ld hl, wD03C
	add hl, bc
	ld a, [hl]
	sub $08
	ldh [hFF97], a
	xor a
	ldh [hFF9B], a
	ld hl, wD01E
	add hl, bc
	add a, [hl]
	ldh [hFF98], a
	ld hl, wD02D
	add hl, bc
	ld a, [hl]
	ldh [hFF99], a
	ld d, $00
	ld hl, wD195
	add hl, bc
	ld a, [hl]
	sla a
	sla a
	ld e, a
	ld hl, Data_02_5d87
	add hl, de
	call Call_2769
	ld hl, wD03C
	add hl, bc
	ld a, [hl]
	push af
	add a, $08
	ld [hl], a
	ld d, $00
	ld hl, wD195
	add hl, bc
	ld a, [hl]
	sla a
	sla a
	ld e, a
	ld hl, Data_02_5d8f
	add hl, de
	call Call_27bd
	pop af
	ld hl, wD03C
	add hl, bc
	ld [hl], a
	ret
Data_02_5ef0:
	db $f0, $10
Data_02_5ef2:
	db $e0, $e8

Call_02_5ef4:
	push bc
	ld a, $18
	call Call_26be
	jr c, Jump_02_5f64
	pop bc
	push de
	ld hl, wD195
	add hl, bc
	ld a, [hl]
	ld hl, wD195
	add hl, de
	ld [hl], a
	ld e, a
	ld d, $00
	ld hl, Data_02_5ef0
	add hl, de
	ld a, [hl]
	pop de
	ld hl, wD05A
	add hl, de
	ld [hl], a
	push de
	ld de, $0000
	ldh a, [hFrameCounter]
	and $03
	jr nz, Jump_02_5f21
	inc e
Jump_02_5f21:
	ld hl, Data_02_5ef2
	add hl, de
	ld a, [hl]
	pop de
	ld hl, wD069
	add hl, de
	ld [hl], a
	ld hl, wD03C
	add hl, bc
	ld a, [hl]
	sub $06
	ld hl, wD03C
	add hl, de
	ld [hl], a
	push de
	ld hl, wD195
	add hl, bc
	ld a, [hl]
	ld e, a
	ld d, $00
	ld hl, Data_02_5d9d
	add hl, de
	ld a, [hl]
	pop de
	ld hl, wD02D
	add hl, bc
	push hl
	ld hl, wD01E
	add hl, bc
	add a, [hl]
	ldh [hFF97], a
	pop hl
	ld a, $00
	adc a, [hl]
	ld hl, wD02D
	add hl, de
	ld [hl], a
	ld hl, wD01E
	add hl, de
	ldh a, [hFF97]
	ld [hl], a
	ret
Jump_02_5f64:
	pop bc
	ret

Func_02_5f66:
	call Call_25cb
	jp c, Jump_02_5f97
	ld hl, wD0C3
	add hl, bc
	ld a, [hl]
	dec [hl]
	and a
	jr z, Jump_02_5f7a
	call Call_02_695e
	jr Jump_02_5f97
Jump_02_5f7a:
	ld [hl], $00
	ld hl, wD069
	add hl, bc
	ld a, $01
	add a, [hl]
	bit 7, a
	jr nz, Jump_02_5f8d
	cp $30
	jr c, Jump_02_5f8d
	ld a, $30
Jump_02_5f8d:
	ld [hl], a
	call Call_1a3d
	call Call_1a79
	call Call_02_5f9b
Jump_02_5f97:
	call Call_02_5ffd
	ret

Call_02_5f9b:
	call Call_2920
	jr c, Jump_02_5fdc
	call Call_29fc
	call Call_1d21
	jr nc, Jump_02_5fc8
	ld a, [wC1DA]
	ld hl, wC1DB
	or [hl]
	jr z, Jump_02_5fbb
	ld hl, wD05A
	add hl, bc
	ld a, [hl]
	cpl
	inc a
	ld [hl], a
	jr Jump_02_5fc8
Jump_02_5fbb:
	ldh a, [hFrameCounter]
	srl a
	jr nc, Jump_02_5fc8
	ld a, $02
	rst $10
	dwb Call_0b_4074
	ret
Jump_02_5fc8:
	ld hl, wD096
	add hl, bc
	ld a, [hl]
	dec [hl]
	and a
	jr nz, Jump_02_5fdc
	ld [hl], $03
	ld hl, wD177
	add hl, bc
	ld a, [hl]
	inc a
	and $03
	ld [hl], a
Jump_02_5fdc:
	ret
Data_02_5fdd:
	db $66, $41, $66, $21, $66, $61, $66, $01
Data_02_5fe5:
	db $68, $01, $6a, $01, $6a, $61, $68, $61, $6a, $21, $68, $21, $68, $41, $6a, $41
Data_02_5ff5:
	db $04, $00, $fc, $ff, $04, $00, $fc, $ff

Call_02_5ffd:
	ld hl, wD177
	add hl, bc
	ld a, [hl]
	bit 0, a
	jr nz, Jump_02_6045
	ld hl, wD02D
	add hl, bc
	push hl
	ld hl, wD01E
	add hl, bc
	ld a, $04
	add a, [hl]
	ldh [hFF98], a
	pop hl
	ld a, $00
	adc a, [hl]
	ldh [hFF99], a
	ld hl, wD03C
	add hl, bc
	ld a, [hl]
	ldh [hFF97], a
	ld hl, wD04B
	add hl, bc
	ld a, [hl]
	ldh [hFFA6], a
	ld hl, wD177
	add hl, bc
	ld a, [hl]
	and $02
	ld e, a
	ld d, $00
	ld hl, wD195
	add hl, bc
	ld a, [hl]
	sla a
	sla a
	add a, e
	ld e, a
	ld hl, Data_02_5fdd
	add hl, de
	call Call_2861
	ret
Jump_02_6045:
	ld hl, wD04B
	add hl, bc
	ld a, [hl]
	ld [wD2E5], a
	push hl
	ld hl, wD03C
	add hl, bc
	ld a, [hl]
	ld [wD2E4], a
	push hl
	ld hl, wD177
	add hl, bc
	ld a, [hl]
	and $fe
	ld e, a
	ld d, $00
	ld hl, wD195
	add hl, bc
	ld a, [hl]
	sla a
	sla a
	add a, e
	ld e, a
	ld hl, Data_02_5ff5
	add hl, de
	ld a, [hli]
	ldh [hFF97], a
	ld a, [hl]
	ldh [hFF98], a
	ld hl, wD04B
	add hl, bc
	push hl
	ld hl, wD03C
	add hl, bc
	ldh a, [hFF97]
	add a, [hl]
	ld [hl], a
	ldh a, [hFF98]
	pop hl
	adc a, [hl]
	ld [hl], a
	sla e
	ld hl, Data_02_5fe5
	add hl, de
	call Call_27bd
	pop hl
	ld a, [wD2E4]
	ld [hl], a
	pop hl
	ld a, [wD2E5]
	ld [hl], a
	ret
Data_02_609c:
	db $0b, $0d, $03

Func_02_609f:
	ld a, [wC1A8]
	cp $07
	jr z, Jump_02_6115
	cp $02
	jr z, Jump_02_6115
	ld a, [wC283]
	and a
	jr z, Jump_02_60dc
	ld de, $0000
	ld a, [wC162]
	cp $01
	jr z, Jump_02_60c4
	inc e
	cp $0d
	jr z, Jump_02_60c4
	inc e
	cp $30
	jr nz, Jump_02_60dc
Jump_02_60c4:
	ld hl, Data_02_609c
	add hl, de
	ld a, [hl]
	ld hl, wD02D
	add hl, bc
	cp [hl]
	jr nz, Jump_02_60dc
	xor a
	ld hl, wD000
	add hl, bc
	ld [hl], a
	ld hl, wD00F
	add hl, bc
	ld [hl], a
	ret
Jump_02_60dc:
	ld hl, wD02D
Jump_02_60df:
	add hl, bc
	push hl
	ld hl, wD01E
	add hl, bc
	ld a, [hl]
	add a, $08
	ld [hl], a
	pop hl
	ld a, [hl]
	adc a, $00
	ld [hl], a
	ld hl, wD03C
	add hl, bc
	ld a, [hl]
	ld hl, wD1B3
	add hl, bc
	ld [hl], a
	add a, $e8
	ld hl, wD1D1
	add hl, bc
	ld [hl], a
	ld a, [wC160]
	and a
	jr z, Jump_02_6111
	ld a, [wC163]
	cp $0c
	jr c, Jump_02_6110
	ld a, $08
	jr Jump_02_6111
Jump_02_6110:
	xor a
Jump_02_6111:
	ld [wD2F7], a
	ret
Jump_02_6115:
	ld a, [wC36B]
	ld d, a
	and $f0
	ld e, a
	ld a, d
	and $0f
	sla a
	sla a
	add a, e
	ld e, a
	ld d, $00
	ld hl, Data_02_614e
	add hl, de
	push hl
	ld hl, wD01E
	add hl, bc
	ld a, [hl]
	swap a
	and $0f
	sub $06
	ld e, a
	ld d, $00
	sla e
	pop hl
	add hl, de
	ld a, [hli]
	ld e, a
	ld a, [hl]
	ld d, a
	ld hl, wD01E
	add hl, bc
	ld [hl], e
	ld hl, wD02D
	add hl, bc
	ld [hl], d
	jr Jump_02_60dc
Data_02_614e:
	db $00, $0d, $00, $00, $00, $07, $00, $00, $d0, $06, $40, $08, $00, $00, $00, $00
	db $d0, $09, $10, $0a, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00

Func_02_616e:
	call Call_25cb
	jp c, Jump_02_61dc
	call Call_2920
	jp c, Jump_02_61dc
	call Call_1a79
	ld hl, wD186
	add hl, bc
	ld a, [hl]
	and a
	jr z, Jump_02_61c5
	ld a, [wC1A8]
	cp $02
	jr z, Jump_02_619d
	call Call_1d21
	jr nc, Jump_02_61c5
	ld a, [wC1DA]
	ld hl, wC1DB
	or [hl]
	and a
	jr nz, Jump_02_61b2
	jr Jump_02_61a4
Jump_02_619d:
	call Call_02_61e0
	jr c, Jump_02_61b2
	jr Jump_02_61c5
Jump_02_61a4:
	ldh a, [hFrameCounter]
	srl a
	jr nc, Jump_02_61c5
	ld a, $02
	rst $10
	dwb Call_0b_4074
	jr Jump_02_61c5
Jump_02_61b2:
	ld a, $45
	ldh [hFFF2], a
	call Call_192c
	ld hl, wD000
	add hl, bc
	ld [hl], $00
	ld hl, wD00F
	add hl, bc
	ld [hl], $00
Jump_02_61c5:
	call Call_02_6259
	ld hl, wD096
	add hl, bc
	ld a, [hl]
	dec [hl]
	and a
	jr nz, Jump_02_61dc
	ld [hl], $07
	ld hl, wD177
	add hl, bc
	ld a, [hl]
	inc a
	and $01
	ld [hl], a
Jump_02_61dc:
	call Call_02_63b9
	ret

Call_02_61e0:
	xor a
	ld [wD2E7], a
	ld e, a
	call Call_0fe5
	ld [wD2F5], a
	ld e, a
	ld d, $00
	ld hl, $1d1f
	add hl, de
	ld e, [hl]
	call Call_1f75
	call Call_1d55
	jr nc, Jump_02_620d
	call Call_02_6244
	and a
	jr nz, Jump_02_6209
	ld a, $02
	rst $10
	dwb Call_0b_4074
	jr Jump_02_620d
Jump_02_6209:
	ld hl, wD2E7
	inc [hl]
Jump_02_620d:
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
	jr nc, Jump_02_6238
	call Call_02_6244
	cp $00
	jr nz, Jump_02_6234
	ld a, $02
	rst $10
	dwb Call_0b_4074
	jr Jump_02_6238
Jump_02_6234:
	ld hl, wD2E7
	inc [hl]
Jump_02_6238:
	ld hl, wD2E7
	ld a, [hl]
	and a
	jr z, Jump_02_6241
	scf
	ret
Jump_02_6241:
	scf
	ccf
	ret

Call_02_6244:
	ld a, [wD2F5]
	swap a
	sla a
	sla a
	sla a
	ld e, a
	ld d, $00
	ld hl, wC522
	add hl, de
	ld a, [hli]
	or [hl]
	ret

Call_02_6259:
	ld hl, wD186
	add hl, bc
	ld a, [hl]
	rst $00
JumpTable_02_625f:
	dw Jump_02_6269
	dw Jump_02_6336
	dw Jump_02_635b
	dw Jump_02_6379
	dw Jump_02_639d
Jump_02_6269:
	ld hl, wD0A5
	add hl, bc
	ld a, [hl]
	dec [hl]
	and a
	ret nz
	ld hl, hFFA6
	ld e, $19
	ld a, [wD2F7]
	and a
	jr z, Jump_02_627e
	ld e, $13
Jump_02_627e:
	ld [hl], e
	ld a, [wC1A8]
	cp $02
	jr z, Jump_02_6299
	ldh a, [hFFA7]
	add a, $08
	ldh [hFF97], a
	ldh a, [hFFA8]
	adc a, $00
	ldh [hFF98], a
	call Call_02_62ef
	jr nc, Jump_02_62b4
	jr Jump_02_62ad
Jump_02_6299:
	ld e, $00
	call Call_02_62c9
	call Call_02_62ef
	jr c, Jump_02_62ad
	ld e, $01
	call Call_02_62c9
	call Call_02_62ef
	jr nc, Jump_02_62b4
Jump_02_62ad:
	ld hl, wD0A5
	add hl, bc
	inc [hl]
	jr Jump_02_62c8
Jump_02_62b4:
	ld hl, wD186
	add hl, bc
	inc [hl]
	ld e, $f8
	ld hl, wD069
	add hl, bc
	ld a, [wD2F7]
	and a
	jr z, Jump_02_62c7
	ld e, $f0
Jump_02_62c7:
	ld [hl], e
Jump_02_62c8:
	ret

Call_02_62c9:
	call Call_0fe5
	ld [wD2F5], a
	swap a
	sla a
	sla a
	sla a
	ld e, a
	ld d, $00
	ld hl, wC502
	add hl, de
	push hl
	ld hl, wC501
	add hl, de
	ld a, [hl]
	add a, $08
	ldh [hFF97], a
	pop hl
	ld a, [hl]
	adc a, $00
	ldh [hFF98], a
	ret

Call_02_62ef:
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
	jr z, Jump_02_6324
	ldh a, [hFF97]
	xor $ff
	inc a
	ldh [hFF97], a
	ldh a, [hFF98]
	xor $ff
	ldh [hFF98], a
Jump_02_6324:
	ldh a, [hFF98]
	and a
	jr nz, Jump_02_6333
	ld hl, hFFA6
	ldh a, [hFF97]
	cp [hl]
	jr nc, Jump_02_6333
	scf
	ret
Jump_02_6333:
	scf
	ccf
	ret
Jump_02_6336:
	ld hl, wD03C
	add hl, bc
	ld a, [hl]
	ld hl, wD1D1
	add hl, bc
	cp [hl]
	jr nc, Jump_02_635a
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
	ld a, $40
	ld [hl], a
Jump_02_635a:
	ret
Jump_02_635b:
	ld hl, wD0A5
	add hl, bc
	ld a, [hl]
	dec [hl]
	and a
	jr nz, Jump_02_6378
	ld e, $08
	ld hl, wD069
	add hl, bc
	ld a, [wD2F7]
	and a
	jr z, Jump_02_6372
	ld e, $10
Jump_02_6372:
	ld [hl], e
	ld hl, wD186
	add hl, bc
	inc [hl]
Jump_02_6378:
	ret
Jump_02_6379:
	ld hl, wD03C
	add hl, bc
	ld a, [hl]
	ld hl, wD1B3
	add hl, bc
	cp [hl]
	jr c, Jump_02_639c
	ld a, [hl]
	ld hl, wD03C
	add hl, bc
	ld [hl], a
	xor a
	ld hl, wD069
	add hl, bc
	ld [hl], a
	ld hl, wD186
	add hl, bc
	ld [hl], a
	ld hl, wD0A5
	add hl, bc
	ld [hl], $40
Jump_02_639c:
	ret
Jump_02_639d:
	call Call_29ef
	ret
Data_02_63a1:
	db $7e, $87, $7e, $a7, $7c, $87, $7c, $a7, $7e, $86, $7e, $a6, $7c, $86, $7c, $a6
Data_02_63b1:
	db $22, $87, $22, $a7, $22, $86, $22, $a6

Call_02_63b9:
	ld hl, wD186
	add hl, bc
	ld a, [hl]
	and a
	jr z, Jump_02_63f4
	ld hl, wD177
	add hl, bc
	ld a, [hl]
	sla a
	sla a
	ld hl, wD2F7
	add a, [hl]
	ld e, a
	ld d, $00
	ld hl, Data_02_63a1
	add hl, de
	call Call_27bd
	ld hl, wD03C
	add hl, bc
	ld a, [hl]
	push hl
	push af
	add a, $10
	ld [hl], a
	ld a, [wD2F7]
	srl a
	ld e, a
	ld d, $00
	ld hl, Data_02_63b1
	add hl, de
	call Call_27bd
	pop af
	pop hl
	ld [hl], a
Jump_02_63f4:
	ret
Data_02_63f5:
	db $00, $00, $00, $00, $00, $00, $90, $0d, $00, $00, $00, $00, $00, $00, $90, $0e

Func_02_6405:
	ld a, $02
	rst $10
	dwb Call_0b_536d
	ld a, [wC1A8]
	cp $07
	jr z, Jump_02_6416
	cp $02
	jr nz, Jump_02_6430
Jump_02_6416:
	ld a, [wC162]
	sub $3a
	sla a
	ld e, a
	ld d, $00
	ld hl, Data_02_63f5
	add hl, de
	ld a, [hli]
	ld e, [hl]
	ld hl, wD01E
	add hl, bc
	ld [hl], a
	ld hl, wD02D
	add hl, bc
	ld [hl], e
Jump_02_6430:
	ld hl, wD05A
	add hl, bc
	ld [hl], $fc
	ld hl, wD13B
	add hl, bc
	ld [hl], $00
	ld hl, wD0C3
	add hl, bc
	ld [hl], $df
	ld hl, wD02D
	add hl, bc
	push hl
	ld hl, wD01E
	add hl, bc
	ld a, [hl]
	ldh [hFF99], a
	add a, $b0
	ldh [hFF97], a
	pop hl
	ld a, [hl]
	ldh [hFF9A], a
	adc a, $ff
	ldh [hFF98], a
	ld hl, wD1B3
	add hl, bc
	ldh a, [hFF97]
	ld [hl], a
	ld hl, wD1C2
	add hl, bc
	ldh a, [hFF98]
	ld [hl], a
	ld hl, wD1D1
	add hl, bc
	ldh a, [hFF99]
	ld [hl], a
	ld hl, wD1E0
	add hl, bc
	ldh a, [hFF9A]
	ld [hl], a
	ld hl, wD03C
	add hl, bc
	ld a, [hl]
	ld hl, wD0F0
	add hl, bc
	ld [hl], a
	call Call_10e4
	and $03
	ld e, a
	ld d, $00
	ld hl, Data_02_6524
	add hl, de
	ld a, [hl]
	ld hl, wD0B4
	add hl, bc
	ld [hl], a
	xor a
	ld [wC268], a
	ld [wD2F6], a
	ld hl, wD168
	add hl, bc
	ld [hl], a
	ld a, $14
	ld hl, wD159
	add hl, bc
	ld [hl], a
	ld hl, wD0D2
	add hl, bc
	ld [hl], $01
	ret

Func_02_64ac:
	call Call_25cb
	jp c, Jump_02_64f0
	ld a, [wC268]
	and a
	jr z, Jump_02_64bd
	call Call_02_64f7
	jr Jump_02_64f0
Jump_02_64bd:
	call Call_29da
	call Call_2920
	jp c, Jump_02_64f0
	ld hl, wD069
	add hl, bc
	ld a, [hl]
	inc a
	bit 7, a
	jr nz, Jump_02_64d6
	cp $20
	jr c, Jump_02_64d6
	ld a, $20
Jump_02_64d6:
	ld [hl], a
	ld hl, wD195
	add hl, bc
	ld a, [hl]
	and a
	jr nz, Jump_02_64e7
	ld hl, wD0D2
	add hl, bc
	ld a, [hl]
	and a
	jr z, Jump_02_64ea
Jump_02_64e7:
	call Call_1a3d
Jump_02_64ea:
	call Call_1a79
	call Call_02_6500
Jump_02_64f0:
	call Call_02_650e
	ret
	db $02, $01, $06

Call_02_64f7:
	ldh a, [hFrameCounter]
	and $03
	ret nz
	call Call_02_679e
	ret

Call_02_6500:
	ld hl, wD186
	add hl, bc
	ld a, [hl]
	rst $00
JumpTable_02_6506:
	dw Jump_02_6528
	dw Func_02_4000
	dw Jump_02_69ae
	dw Func_02_4000

Call_02_650e:
	ld hl, wD186
	add hl, bc
	ld a, [hl]
	rst $00
JumpTable_02_6514:
	dw Jump_02_6a69
	dw Jump_02_6a69
	dw Jump_02_6a69
	dw Jump_02_6b8b
Data_02_651c:
	dw Jump_02_60df
	db $df, $df, $df, $60, $60, $df
Data_02_6524:
	db $21, $41, $11, $31
Jump_02_6528:
	call Call_02_682f
	ld hl, wD195
	add hl, bc
	ld a, [hl]
	and a
	jp nz, Jump_02_6626
	ld hl, wD01E
	add hl, bc
	ld a, [hl]
	ldh [hFF97], a
	ld hl, wD02D
	add hl, bc
	ld a, [hl]
	ldh [hFF98], a
	ld hl, wD168
	add hl, bc
	ld a, [hl]
	ld e, a
	ld d, $00
	ld hl, wD05A
	add hl, bc
	ld a, [hl]
	bit 7, a
	jr z, Jump_02_656f
	ld hl, wD1C2
	add hl, bc
	push hl
	ld hl, wD1B3
	add hl, bc
	ld a, [hl]
	add a, e
	ld e, a
	pop hl
	ld a, [hl]
	adc a, d
	ld d, a
	ldh a, [hFF97]
	sub e
	ldh a, [hFF98]
	sbc a, d
	bit 7, a
	jr z, Jump_02_65a3
	jr Jump_02_6589
Jump_02_656f:
	ld hl, wD1E0
	add hl, bc
	push hl
	ld hl, wD1D1
	add hl, bc
	ld a, [hl]
	sub e
	ld e, a
	pop hl
	ld a, [hl]
	sbc a, d
	ld d, a
	ldh a, [hFF97]
	sub e
	ldh a, [hFF98]
	sbc a, d
	bit 7, a
	jr nz, Jump_02_65a3
Jump_02_6589:
	ld hl, wD05A
	add hl, bc
	ld a, [hl]
	bit 7, a
	jr nz, Jump_02_6596
	ld a, $fc
	jr Jump_02_6598
Jump_02_6596:
	ld a, $04
Jump_02_6598:
	ld [hl], a
	call Call_10e4
	and $30
	ld hl, wD168
	add hl, bc
	ld [hl], a
Jump_02_65a3:
	ld a, [wC1A8]
	cp $02
	jr z, Jump_02_65b5
	cp $07
	jr nz, Jump_02_65bc
	call Call_02_68a2
	jr nc, Jump_02_6626
	jr Jump_02_65cb
Jump_02_65b5:
	call Call_02_68c6
	jr nc, Jump_02_6626
	jr Jump_02_65cb
Jump_02_65bc:
	ld a, [wC163]
	srl a
	srl a
	cp $07
	jr z, Jump_02_65cb
	cp $05
	jr nc, Jump_02_6614
Jump_02_65cb:
	ld hl, wD0C3
	add hl, bc
	ld a, [hl]
	dec [hl]
	cp $20
	jr z, Jump_02_6600
	and a
	jr nz, Jump_02_6606
	push hl
	ld hl, wD159
	add hl, bc
	ld a, [hl]
	inc a
	and $07
	ld [hl], a
	ld e, a
	ld d, $00
	ld hl, Data_02_651c
	add hl, de
	ld a, [wC163]
	cp $10
	ld a, [hl]
	jr c, Jump_02_65f3
	sub $10
Jump_02_65f3:
	pop hl
	ld [hl], a
	ld hl, wD0D2
	add hl, bc
	ld [hl], $01
	call Call_02_6cba
	jr Jump_02_6606
Jump_02_6600:
	ld hl, wD0D2
	add hl, bc
	ld [hl], $00
Jump_02_6606:
	ld a, [wC1A8]
	cp $02
	jr z, Jump_02_6626
	ld a, [wC163]
	cp $1c
	jr c, Jump_02_6626
Jump_02_6614:
	ld hl, wD14A
	add hl, bc
	ld a, [hl]
	and a
	jr z, Jump_02_6626
	dec [hl]
	ldh a, [hFrameCounter]
	and $03
	jr nz, Jump_02_6626
	call Call_02_68fd
Jump_02_6626:
	ld hl, wD195
	add hl, bc
	ld a, [hl]
	and a
	jp nz, Jump_02_663b
	ld hl, wD05A
	add hl, bc
	ld a, [hl]
	bit 7, a
	jr nz, Jump_02_664a
	ld a, $04
	ld [hl], a
Jump_02_663b:
	ld hl, wD01E
	add hl, bc
	ld a, [hl]
	cp $b0
	jr c, Jump_02_664a
	ld hl, wD05A
	add hl, bc
	ld [hl], $00
Jump_02_664a:
	ld a, [wC1A8]
	cp $02
	jr nz, Jump_02_6657
	call Call_02_67b8
	jp Jump_02_66ed
Jump_02_6657:
	ld hl, wD01E
	add hl, bc
	ld a, [hl]
	push af
	ld hl, wD02D
	add hl, bc
	ld a, [hl]
	push af
	ld hl, wD03C
	add hl, bc
	ld a, [hl]
	push af
	ld hl, wD195
	add hl, bc
	ld a, [hl]
	and a
	jr nz, Jump_02_669b
	call Call_1d21
	rl e
	bit 0, e
	jr nz, Jump_02_66cb
	ld hl, wD01E
	add hl, bc
	ld a, [hl]
	add a, $08
	ld [hl], a
	push af
	ld hl, wD02D
	add hl, bc
	pop af
	ld a, [hl]
	adc a, $00
	ld [hl], a
	ld hl, wD03C
	add hl, bc
	ld a, [hl]
	add a, $08
	ld [hl], a
	call Call_1d21
	rl e
	jr Jump_02_66cb
Jump_02_669b:
	ld hl, wD03C
	add hl, bc
	ld a, [hl]
	sub $08
	ld [hl], a
	call Call_1d21
	rl e
	bit 0, e
	jr nz, Jump_02_66cb
	ld hl, wD01E
	add hl, bc
	ld a, [hl]
	add a, $08
	ld [hl], a
	push af
	ld hl, wD02D
	add hl, bc
	pop af
	ld a, [hl]
	adc a, $00
	ld [hl], a
	ld hl, wD03C
	add hl, bc
	ld a, [hl]
	add a, $10
	ld [hl], a
	call Call_1d21
	rl e
Jump_02_66cb:
	ld hl, wD03C
	add hl, bc
	pop af
	ld [hl], a
	ld hl, wD02D
	add hl, bc
	pop af
	ld [hl], a
	ld hl, wD01E
	add hl, bc
	pop af
	ld [hl], a
	bit 0, e
	jr z, Jump_02_66ed
	ldh a, [hFrameCounter]
	srl a
	jr nc, Jump_02_66ed
	ld a, $02
	rst $10
	dwb Call_0b_4074
Jump_02_66ed:
	ld hl, wD069
	add hl, bc
	ld a, [hl]
	bit 7, a
	jp nz, Jump_02_6777
	ld hl, wD03C
	add hl, bc
	ld a, [hl]
	cp $a0
	jr c, Jump_02_6777
	call Call_1bcf
	ldh a, [hFFA5]
	and $03
	jr z, Jump_02_6777
	ld hl, wD13B
	add hl, bc
	ld a, [hl]
	and a
	jr nz, Jump_02_6734
	ld [hl], $01
	ld hl, wD02D
	add hl, bc
	ld a, [hl]
	ldh [hFF98], a
	ld hl, wD01E
	add hl, bc
	ld a, [hl]
	ld hl, hFFB8
	sub [hl]
	ldh a, [hFF98]
	ld hl, hFFB9
	sbc a, [hl]
	and a
	jr nz, Jump_02_6734
	ld de, $000c
	ld a, $01
	call Call_10b2
Jump_02_6734:
	ld hl, wD195
	add hl, bc
	ld a, [hl]
	and a
	jr nz, Jump_02_6777
	ld hl, wD0B4
	add hl, bc
	ld a, [hl]
	dec [hl]
	and a
	jr nz, Jump_02_6777
	ld a, [wC1A8]
	cp $02
	jr nz, Jump_02_6755
	ld a, [wDA79]
	and $1f
	add a, $20
	jr Jump_02_6764
Jump_02_6755:
	call Call_10e4
	and $03
	ld e, a
	ld d, $00
	push hl
	ld hl, Data_02_6524
	add hl, de
	ld a, [hl]
	pop hl
Jump_02_6764:
	ld [hl], a
	ld hl, wD069
	add hl, bc
	ld [hl], $de
	ld hl, wD14A
	add hl, bc
	ld [hl], $40
	ld hl, wD13B
	add hl, bc
	ld [hl], $00
Jump_02_6777:
	ld hl, wD0D2
	add hl, bc
	ld a, [hl]
	and a
	jr nz, Jump_02_6788
	ld hl, wD177
	add hl, bc
	ld a, [hl]
	and a
	jr z, Call_02_679e
	ret
Jump_02_6788:
	ld hl, wD0A5
	add hl, bc
	ld a, [hl]
	dec [hl]
	and a
	ret nz
	ld [hl], $20
	push hl
	ld hl, wD195
	add hl, bc
	ld a, [hl]
	pop hl
	and a
	jr z, Call_02_679e
	ld [hl], $10

Call_02_679e:
	ld hl, wD177
	add hl, bc
	ld a, [hl]
	inc a
	and $01
	ld [hl], a
	ret
	db $00, $00, $00, $00, $00, $00, $00, $00
Data_02_67b0:
	db $08, $00, $f8, $ff
Data_02_67b4:
	db $08, $00, $08, $00

Call_02_67b8:
	ld hl, wD01E
	add hl, bc
	ld a, [hl]
	push af
	ld hl, wD02D
	add hl, bc
	ld a, [hl]
	push af
	ld hl, wD03C
	add hl, bc
	ld a, [hl]
	push af
	ld hl, wD195
	add hl, bc
	ld e, [hl]
	sla e
	ld d, $00
	ld hl, Data_02_67b0
	add hl, de
	ld a, [hli]
	ldh [hFF97], a
	ld a, [hl]
	ldh [hFF98], a
	ld hl, Data_02_67b4
	add hl, de
	ld a, [hli]
	ldh [hFF99], a
	ld a, [hl]
	ldh [hFF9A], a
	ld hl, wD285
	add hl, bc
	ld [hl], $22
	call Call_02_6806
	call Call_02_61e0
	ld hl, wD03C
	add hl, bc
	pop af
	ld [hl], a
	ld hl, wD02D
	add hl, bc
	pop af
	ld [hl], a
	ld hl, wD01E
	add hl, bc
	pop af
	ld [hl], a
	ret

Call_02_6806:
	ld hl, wD02D
	add hl, bc
	ld e, l
	ld d, h
	ld hl, wD01E
	add hl, bc
	ldh a, [hFF97]
	add a, [hl]
	ld [hl], a
	ld l, e
	ld h, d
	ldh a, [hFF98]
	adc a, [hl]
	ld [hl], a
	ld hl, wD04B
	add hl, bc
	ld e, l
	ld d, h
	ld hl, wD03C
	add hl, bc
	ldh a, [hFF99]
	add a, [hl]
	ld [hl], a
	ld l, e
	ld h, d
	ldh a, [hFF9A]
	adc a, [hl]
	ld [hl], a
	ret

Call_02_682f:
	ld a, [wC1A8]
	cp $02
	ret z
	ld d, $00
	ld hl, wD195
	add hl, bc
	ld a, [hl]
	and a
	jr z, Jump_02_6841
	ld d, $08
Jump_02_6841:
	ld e, $00
	ld hl, wD02D
	add hl, bc
	push hl
	ld hl, wD01E
	add hl, bc
	ldh a, [hFFA7]
	add a, d
	sub [hl]
	pop hl
	ldh a, [hFFA8]
	sbc a, [hl]
	bit 7, a
	jr nz, Jump_02_6867
	ld hl, wD03C
	add hl, bc
	ld a, [hl]
	cp $a0
	ret c
	inc e
	ld hl, wD0D2
	add hl, bc
	ld [hl], $01
Jump_02_6867:
	ld hl, wD195
	add hl, bc
	ld a, [hl]
	cp e
	jr z, Jump_02_688d
	ld a, e
	ld [hl], a
	ld hl, wD0C3
	add hl, bc
	ld [hl], $40
	and a
	jr z, Jump_02_688d
	ld hl, wD02D
	add hl, bc
	push hl
	ld hl, wD01E
	add hl, bc
	ld a, [hl]
	sub $10
	ld [hl], a
	pop hl
	ld a, [hl]
	sbc a, $00
	ld [hl], a
	ld a, e
Jump_02_688d:
	and a
	jr z, Jump_02_68a1
	ld hl, wD05A
	add hl, bc
	ld a, $08
	ld [hl], a
	call Call_10e4
	and $30
	ld hl, wD168
	add hl, bc
	ld [hl], a
Jump_02_68a1:
	ret

Call_02_68a2:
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
	ldh a, [hFF98]
	ld hl, hFFA8
	sbc a, [hl]
	bit 7, a
	jr nz, Jump_02_68c1
	and a
	jr nz, Jump_02_68c3
Jump_02_68c1:
	scf
	ret
Jump_02_68c3:
	scf
	ccf
	ret

Call_02_68c6:
	ld hl, wD02D
	add hl, bc
	ld a, [hl]
	ldh [hFF98], a
	ld hl, wD01E
	add hl, bc
	ld a, [hl]
	ldh [hFF97], a
	ld hl, wC501
	sub [hl]
	ldh a, [hFF98]
	ld hl, wC502
	sbc a, [hl]
	bit 7, a
	jr nz, Jump_02_68f8
	and a
	jr z, Jump_02_68f8
	ld hl, wC581
	ldh a, [hFF97]
	sub [hl]
	ld hl, wC582
	ldh a, [hFF98]
	sbc a, [hl]
	bit 7, a
	jr nz, Jump_02_68f8
	and a
	jr nz, Jump_02_68fa
Jump_02_68f8:
	scf
	ret
Jump_02_68fa:
	scf
	ccf
	ret

Call_02_68fd:
	call Call_10e4
	bit 3, a
	jr nz, Jump_02_6908
	and $07
	jr Jump_02_690f
Jump_02_6908:
	and $0b
	cp $0b
	jr nz, Jump_02_690f
	dec a
Jump_02_690f:
	ld e, a
	ld d, $00
	ld hl, wD000
	add hl, de
	ld a, [hl]
	and a
	ret nz
	call Call_02_6981
	ld a, $18
	call Call_26ba
	ld hl, Data_02_5ef0
	ld a, [hl]
	ld hl, wD05A
	add hl, de
	ld [hl], a
	ld hl, wD069
	add hl, de
	ld [hl], $e0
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
	ld hl, wD0C3
	add hl, de
	ld [hl], $08
	ld hl, wD14A
	add hl, de
	ld a, c
	ld [hl], a
	ld hl, wD11D
	add hl, de
	ld [hl], $01
	ret

Call_02_695e:
	push bc
	ld hl, wD14A
	add hl, bc
	ld a, [hl]
	ld c, a
	ld b, $00
	call Call_02_6981
	pop bc
	ld hl, wD01E
	add hl, bc
	ldh a, [hFF97]
	ld [hl], a
	ld hl, wD02D
	add hl, bc
	ldh a, [hFF98]
	ld [hl], a
	ld hl, wD03C
	add hl, bc
	ldh a, [hFF99]
	ld [hl], a
	ret

Call_02_6981:
	ld hl, wD02D
	add hl, bc
	push hl
	ld hl, wD01E
	add hl, bc
	ld a, $04
	add a, [hl]
	ldh [hFF97], a
	pop hl
	ld a, $00
	adc a, [hl]
	ldh [hFF98], a
	ld hl, wD03C
	add hl, bc
	ld a, [hl]
	sub $08
	ldh [hFF99], a
	ret
Data_02_699f:
	db $f0, $f0, $f0, $f0, $ee, $e4, $f0, $e0
Data_02_69a7:
	db $80, $40, $20, $10, $08, $04, $02
Jump_02_69ae:
	ld hl, wD0FF
	add hl, bc
	inc [hl]
	ld a, [hl]
	cp $05
	jr nz, Jump_02_6a28
	ld e, $f0
	ld a, [wC1A8]
	cp $07
	jr z, Jump_02_69d4
	cp $02
	jr z, Jump_02_69d4
	ld a, [wC163]
	srl a
	srl a
	ld e, a
	ld d, $00
	ld hl, Data_02_699f
	add hl, de
	ld e, [hl]
Jump_02_69d4:
	ld a, [wC160]
	and a
	jr z, Jump_02_69e7
	ld a, [wC162]
	cp $54
	jr nz, Jump_02_69e7
	ldh a, [hFFB9]
	cp $04
	jr c, Jump_02_6a08
Jump_02_69e7:
	ld a, [wC163]
	and $fc
	jr nz, Jump_02_69f5
	ld hl, wC42B
	set 0, [hl]
	jr Jump_02_6a08
Jump_02_69f5:
	srl a
	srl a
	dec a
	ld e, a
	ld d, $00
	ld hl, Data_02_69a7
	add hl, de
	ld a, [wC42C]
	or [hl]
	ld [wC42C], a
Jump_02_6a08:
	ld hl, wD186
	add hl, bc
	inc [hl]
	ld hl, wD05A
	add hl, bc
	ld [hl], $00
	ld hl, wD069
	add hl, bc
	ld [hl], e
	ld hl, wD1A4
	add hl, bc
	ld [hl], $01
	ld a, $4a
	ldh [hFFF2], a
	ld a, $08
	call Call_2e90
	ret
Jump_02_6a28:
	ld hl, wD186
	add hl, bc
	ld [hl], $00
	jp Jump_02_6528
Data_02_6a31:
	db $70, $0f, $72, $0f, $74, $0f, $76, $0f, $7e, $0f, $10, $0f, $12, $0f, $14, $0f
	db $76, $2f, $74, $2f, $72, $2f, $70, $2f, $14, $2f, $12, $2f, $10, $2f, $7e, $2f
Data_02_6a51:
	db $78, $0f, $78, $2f
Data_02_6a55:
	db $7a, $0f, $7c, $0f, $16, $0f, $18, $0f, $7c, $2f, $7a, $2f, $18, $2f, $16, $2f
Data_02_6a65:
	db $08, $10
Data_02_6a67:
	db $10, $00
Jump_02_6a69:
	ld hl, wD195
	add hl, bc
	ld a, [hl]
	swap a
	ld e, a
	ld d, $00
	ld hl, wD0D2
	add hl, bc
	ld a, [hl]
	sla a
	sla a
	sla a
	ld l, a
	ld h, $00
	add hl, de
	ld e, l
	ld d, h
	push de
	ld hl, Data_02_6a31
	add hl, de
	call Call_27bd
	ld hl, wD03C
	add hl, bc
	ld a, [hl]
	ldh [hFF97], a
	xor a
	ldh [hFF9B], a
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
	add a, $00
	ldh [hFF99], a
	pop de
	ld hl, $0004
	add hl, de
	ld e, l
	ld d, h
	ld hl, Data_02_6a31
	add hl, de
	call Call_2769
	ld hl, wD03C
	add hl, bc
	ld a, [hl]
	add a, $10
	ldh [hFF97], a
	ld hl, wD195
	add hl, bc
	ld a, [hl]
	ld e, a
	ld d, $00
	ld hl, Data_02_6a65
	add hl, de
	ld a, [hl]
	ld hl, wD02D
	add hl, bc
	push hl
	ld hl, wD01E
	add hl, bc
	add a, [hl]
	ldh [hFF98], a
	pop hl
	ld a, [hl]
	add a, $00
	ldh [hFF99], a
	ld hl, wD195
	add hl, bc
	ld a, [hl]
	sla a
	ld e, a
	ld d, $00
	ld hl, Data_02_6a51
	add hl, de
	call Call_2861
	ld hl, wD03C
	add hl, bc
	ld a, [hl]
	add a, $10
	ldh [hFF97], a
	xor a
	ldh [hFF9B], a
	ld hl, wD195
	add hl, bc
	ld a, [hl]
	ld e, a
	ld d, $00
	ld hl, Data_02_6a67
	add hl, de
	ld a, [hl]
	ld hl, wD02D
	add hl, bc
	push hl
	ld hl, wD01E
	add hl, bc
	add a, [hl]
	ldh [hFF98], a
	pop hl
	ld a, [hl]
	add a, $00
	ldh [hFF99], a
	ld hl, wD195
	add hl, bc
	ld a, [hl]
	sla a
	sla a
	sla a
	ld e, a
	ld d, $00
	ld hl, wD177
	add hl, bc
	ld a, [hl]
	sla a
	sla a
	ld l, a
	ld h, $00
	add hl, de
	ld de, Data_02_6a55
	add hl, de
	call Call_2769
	ret
Data_02_6b3f:
	db $36, $61, $34, $61, $44, $07, $44, $27, $3e, $09, $3e, $29, $4a, $6e, $48, $6e
	db $00, $00, $00, $00, $2a, $49, $2a, $69, $00, $00, $00, $00, $00, $00, $00, $00
	db $4a, $47, $4c, $47, $58, $69, $56, $69
Data_02_6b67:
	db $44, $4f, $44, $6f
Data_02_6b6b:
	db $42, $6f, $40, $6f
Data_02_6b6f:
	db $78, $4f, $78, $6f
Data_02_6b73:
	db $7a, $4f, $7c, $4f, $7c, $6f, $7a, $6f
Data_02_6b7b:
	db $70, $4f, $72, $4f, $76, $6f, $74, $6f
Data_02_6b83:
	db $74, $4f, $76, $4f, $72, $6f, $70, $6f
Jump_02_6b8b:
	ld a, [wC1A8]
	cp $07
	jr z, Jump_02_6b96
	cp $02
	jr nz, Jump_02_6ba3
Jump_02_6b96:
	ld e, $20
	ld a, [wC162]
	cp $3d
	jr z, Jump_02_6bb5
	ld e, $24
	jr Jump_02_6bb5
Jump_02_6ba3:
	ld a, [wC163]
	and $fc
	cp $10
	jr z, Jump_02_6bbf
	cp $18
	jr z, Jump_02_6bee
	cp $1c
	jr z, Jump_02_6bf8
	ld e, a
Jump_02_6bb5:
	ld d, $00
	ld hl, Data_02_6b3f
	add hl, de
	call Call_27bd
	ret
Jump_02_6bbf:
	ld hl, Data_02_6b67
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
	ld hl, Data_02_6b6b
	call Call_2769
	ret
Jump_02_6bee:
	ld hl, wD195
	add hl, bc
	ld [hl], $01
	call Call_02_5ea0
	ret
Jump_02_6bf8:
	ld hl, wD01E
	add hl, bc
	ld a, [hl]
	ld [wD2E4], a
	ld hl, wD02D
	add hl, bc
	ld a, [hl]
	ld [wD2E5], a
	ld hl, wD03C
	add hl, bc
	ld a, [hl]
	ld [wD2E6], a
	ld hl, wD04B
	add hl, bc
	ld a, [hl]
	ld [wD2E7], a
	ld hl, wD195
	add hl, bc
	ld e, [hl]
	ld d, $00
	push de
	ld hl, Data_02_6a65
	add hl, de
	ld a, [wD2E4]
	add a, [hl]
	ldh [hFF98], a
	ld a, [wD2E5]
	adc a, $00
	ldh [hFF99], a
	ld a, [wD2E6]
	ldh [hFF97], a
	ld a, [wD2E7]
	ldh [hFFA6], a
	sla e
	ld hl, Data_02_6b6f
	add hl, de
	call Call_2861
	pop de
	ld hl, Data_02_6a67
	add hl, de
	ld a, [wD2E4]
	add a, [hl]
	ldh [hFF98], a
	ld a, [wD2E5]
	adc a, $00
	ldh [hFF99], a
	ld a, [wD2E6]
	ldh [hFF97], a
	ld a, [wD2E7]
	ldh [hFF9B], a
	sla e
	sla e
	push de
	ld hl, Data_02_6b73
	add hl, de
	call Call_2769
	ld a, [wD2E4]
	ldh [hFF98], a
	ld a, [wD2E5]
	ldh [hFF99], a
	ld a, [wD2E6]
	add a, $10
	ldh [hFF97], a
	ld a, [wD2E7]
	adc a, $00
	ldh [hFF9B], a
	pop de
	push de
	ld hl, Data_02_6b7b
	add hl, de
	call Call_2769
	ld a, [wD2E4]
	add a, $10
	ldh [hFF98], a
	ld a, [wD2E5]
	adc a, $00
	ldh [hFF99], a
	ld a, [wD2E6]
	add a, $10
	ldh [hFF97], a
	ld a, [wD2E7]
	adc a, $00
	ldh [hFF9B], a
	pop de
	ld hl, Data_02_6b83
	add hl, de
	call Call_2769
	ret
Data_02_6cb2:
	db $14, $00, $f0, $14, $00, $f0, $14, $00

Call_02_6cba:
	call Call_02_6d4b
	ret nc
	ld a, $1b
	call Call_26be
	jr c, Jump_02_6d37
	ld hl, wD02D
	add hl, bc
	push hl
	ld hl, wD01E
	add hl, bc
	ld a, [hl]
	add a, $e8
	ldh [hFF97], a
	pop hl
	ld a, $ff
	adc a, [hl]
	ldh [hFF98], a
	ld hl, wD03C
	add hl, bc
	ld a, [hl]
	add a, $08
	ld hl, wD03C
	add hl, de
	ld [hl], a
	ld hl, wD01E
	add hl, de
	ldh a, [hFF97]
	ld [hl], a
	ld hl, wD1B3
	add hl, de
	ld [hl], a
	ld hl, wD02D
	add hl, de
	ldh a, [hFF98]
	ld [hl], a
	ld hl, wD1C2
	add hl, de
	ld [hl], a
	ld hl, wD0F0
	add hl, bc
	ld a, [hl]
	ld [wD2E4], a
	push bc
	ldh a, [hFrameCounter]
	and $07
	ld c, a
	ld b, $00
	ld hl, Data_02_6cb2
	add hl, bc
	ld a, [wD2E4]
	add a, [hl]
	ld hl, wD1D1
	add hl, de
	ld [hl], a
	pop bc
	ld hl, wD03C
	add hl, de
	cp [hl]
	jr c, Jump_02_6d26
	ld a, $10
	jr Jump_02_6d28
Jump_02_6d26:
	ld a, $f0
Jump_02_6d28:
	ld hl, wD069
	add hl, de
	ld [hl], a
	ld hl, wD05A
	add hl, de
	ld [hl], $ec
	ld a, $42
	ldh [hFFF4], a
Jump_02_6d37:
	ret

Func_02_6d38:
	ld hl, wD05A
	add hl, bc
	ld [hl], $f0
	ld a, $42
	ldh [hFFF4], a
	ld de, $0008
	ld a, $01
	call Call_10b2
	ret

Call_02_6d4b:
	ld d, $0f
	ld e, $00
	ld hl, wD00F
Jump_02_6d52:
	ld a, [hli]
	cp $1b
	jr nz, Jump_02_6d58
	inc e
Jump_02_6d58:
	dec d
	jr nz, Jump_02_6d52
	ld a, [wC1A8]
	cp $02
	jr nz, Jump_02_6d66
	ld a, e
	cp $01
	ret
Jump_02_6d66:
	ld a, e
	cp $02
	ret

Func_02_6d6a:
	call Call_25cb
	jp c, Jump_02_6d83
	call Call_2920
	jr c, Jump_02_6d97
	call Call_02_6df9
	jr c, Jump_02_6d97
	call Call_1a3d
	call Call_1a79
	call Call_02_6d9b
Jump_02_6d83:
	ld hl, wD096
	add hl, bc
	ld a, [hl]
	dec [hl]
	and a
	jr nz, Jump_02_6d97
	ld [hl], $02
	ld hl, wD177
	add hl, bc
	ld a, [hl]
	inc a
	and $01
	ld [hl], a
Jump_02_6d97:
	call Call_02_6e55
	ret

Call_02_6d9b:
	ld a, [wC1A8]
	cp $02
	jr z, Jump_02_6dbe
	call Call_1d21
	jr nc, Jump_02_6dc1
	ld a, [wC1DA]
	ld hl, wC1DB
	or [hl]
	jr nz, Jump_02_6dc1
	ldh a, [hFrameCounter]
	srl a
	jr nc, Jump_02_6dc1
	ld a, $02
	rst $10
	dwb Call_0b_4074
	jr Jump_02_6dc1
Jump_02_6dbe:
	call Call_02_61e0
Jump_02_6dc1:
	ld hl, wD1D1
	add hl, bc
	ld a, [hl]
	ldh [hFF97], a
	ld hl, wD03C
	add hl, bc
	ld a, [hl]
	ldh [hFF98], a
	ld hl, wD069
	add hl, bc
	ld a, [hl]
	and a
	ret z
	ld a, [hl]
	bit 7, a
	jr nz, Jump_02_6de4
	ld hl, hFF98
	ldh a, [hFF97]
	cp [hl]
	ret nc
	jr Jump_02_6deb
Jump_02_6de4:
	ld hl, hFF98
	ldh a, [hFF97]
	cp [hl]
	ret c
Jump_02_6deb:
	ld hl, wD03C
	add hl, bc
	ldh a, [hFF97]
	ld [hl], a
	ld hl, wD069
	add hl, bc
	ld [hl], $00
	ret

Call_02_6df9:
	ld a, [wC1A8]
	cp $07
	jr z, Jump_02_6e04
	cp $02
	jr nz, Jump_02_6e2e
Jump_02_6e04:
	ld hl, wD01E
	add hl, bc
	ld e, [hl]
	ld hl, wD02D
	add hl, bc
	ld d, [hl]
	ld hl, wD1C2
	add hl, bc
	push hl
	ld hl, wD1B3
	add hl, bc
	ld a, [hl]
	sub e
	ld e, a
	pop hl
	ld a, [hl]
	sbc a, d
	ld d, a
	and a
	jr z, Jump_02_6e2e
	xor a
	ld hl, wD000
	add hl, bc
	ld [hl], a
	ld hl, wD00F
	add hl, bc
	ld [hl], a
	scf
	ret
Jump_02_6e2e:
	scf
	ccf
	ret
Data_02_6e31:
	db $6c, $06, $6e, $06, $70, $06, $00, $00, $6c, $46, $6e, $46, $70, $46, $00, $00
	db $70, $26, $6e, $26, $6c, $26, $00, $00, $70, $66, $6e, $66, $6c, $66, $00, $00
Data_02_6e51:
	db $00, $00, $f8, $ff

Call_02_6e55:
	ld hl, wD01E
	add hl, bc
	ld a, [hl]
	ld [wD2E0], a
	ldh [hFF98], a
	ld hl, wD02D
	add hl, bc
	ld a, [hl]
	ld [wD2E1], a
	ldh [hFF99], a
	ld hl, wD177
	add hl, bc
	ld a, [hl]
	sla a
	ld e, a
	ld d, $00
	ld hl, Data_02_6e51
	add hl, de
	ld a, [hli]
	ldh [hFF97], a
	ld a, [hl]
	ldh [hFFA6], a
	ld hl, wD04B
	add hl, bc
	ld e, [hl]
	ld hl, wD03C
	add hl, bc
	ldh a, [hFF97]
	add a, [hl]
	ldh [hFF97], a
	ld [wD2E2], a
	ldh a, [hFFA6]
	adc a, e
	ldh [hFFA6], a
	ld [wD2E3], a
	ld d, $00
	ld hl, wD195
	add hl, bc
	ld a, [hl]
	swap a
	ld e, a
	ld hl, wD177
	add hl, bc
	ld a, [hl]
	sla a
	sla a
	sla a
	ld l, a
	ld h, $00
	add hl, de
	ld de, Data_02_6e31
	add hl, de
	push hl
	call Call_2861
	ld a, [wD2E0]
	add a, $08
	ldh [hFF98], a
	ld [wD2E0], a
	ld a, [wD2E1]
	adc a, $00
	ldh [hFF99], a
	ld [wD2E1], a
	ld a, [wD2E2]
	ldh [hFF97], a
	ld a, [wD2E3]
	ldh [hFFA6], a
	pop hl
	inc hl
	inc hl
	push hl
	call Call_2861
	ld a, [wD2E0]
	add a, $08
	ldh [hFF98], a
	ld a, [wD2E1]
	adc a, $00
	ldh [hFF99], a
	ld a, [wD2E2]
	ldh [hFF97], a
	ld a, [wD2E3]
	ldh [hFFA6], a
	pop hl
	inc hl
	inc hl
	call Call_2861
	ret
	db $70, $80, $08, $08, $0c, $0c, $08, $08, $21, $0f, $d0, $09, $7e, $d6, $50, $21
	db $1d, $d1, $09, $77, $5f, $16, $00, $21, $fd, $6e, $19, $7e, $e0, $97, $21, $2d
	db $d0, $09, $e5, $21, $1e, $d0, $09, $f0, $97, $86, $77, $e1, $7e, $ce, $00, $77
	db $21, $1d, $d1, $09, $7e, $e6, $01, $5f, $16, $00, $d5, $21, $fb, $6e, $19, $7e
	db $e0, $97, $af, $e0, $9b, $21, $1e, $d0, $09, $7e, $e0, $98, $21, $2d, $d0, $09
	db $7e, $e0, $99, $d1, $21, $5c, $6f, $19, $7e, $e0, $9a, $18, $59
Data_02_6f58:
	db $00, $01, $f0, $ff

Func_02_6f5c:
	ldh a, [rNR10]
	call Call_25cb
	jp c, Jump_02_6fe7
	call Call_2920
	jp c, Jump_02_6fe7
	ld hl, wD096
	add hl, bc
	ld a, [hl]
	dec [hl]
	and a
	jr nz, Jump_02_6fe7
	ld [hl], $80
	ld a, [wC162]
	cp $31
	jr z, Jump_02_6f80
	cp $32
	jr nz, Jump_02_6f82
Jump_02_6f80:
	ld [hl], $e0
Jump_02_6f82:
	ld hl, wD11D
	add hl, bc
	ld a, [hl]
	and $01
	sla a
	ld e, a
	ld d, $00
	push de
	ld hl, Data_02_6f58
	add hl, de
	ld a, [hli]
	ldh [hFF97], a
	ld a, [hl]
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
	srl e
	ld hl, Func_02_6f5c
	add hl, de
	ld a, [hl]
	ldh [hFF9A], a
	ld hl, wD11D
	add hl, bc
	ld a, [hl]
	bit 2, a
	jr nz, Jump_02_6fd7
	bit 1, a
	jr nz, Jump_02_6fc5
	ld a, $56
	call Call_02_6fe8
	jr Jump_02_6fe7
Jump_02_6fc5:
	ld a, $57
	call Call_02_6fe8
	ld a, e
	cp $0f
	jr z, Jump_02_6fe7
	ld hl, wD186
	add hl, de
	ld [hl], $01
	jr Jump_02_6fe7
Jump_02_6fd7:
	ld a, $64
	call Call_02_6fe8
	ld a, e
	cp $0f
	jr z, Jump_02_6fe7
	ld hl, wD186
	add hl, de
	ld [hl], $0a
Jump_02_6fe7:
	ret

Call_02_6fe8:
	push bc
	call Call_26be
	pop bc
	jr c, Jump_02_6fe7
	ld hl, wD03C
	add hl, de
	ldh a, [hFF97]
	ld [hl], a
	ld hl, wD04B
	add hl, de
	ldh a, [hFF9B]
	ld [hl], a
	ld hl, wD01E
	add hl, de
	ldh a, [hFF98]
	ld [hl], a
	ld hl, wD02D
	add hl, de
	ldh a, [hFF99]
	ld [hl], a
	ld hl, wD069
	add hl, de
	ldh a, [hFF9A]
	ld [hl], a
	ret
Data_02_7013:
	db $00, $00, $00, $00, $10, $00, $00, $00, $00, $00, $00, $00, $10, $00, $00, $00
	db $00, $00, $00, $00, $00, $00
Data_02_7029:
	db $00, $00, $00, $00, $00, $00, $08, $00, $05, $00, $08, $00, $00, $00, $08, $00
	db $08, $00, $05, $00, $00, $00
Data_02_703f:
	db $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01

Func_02_704a:
	ld hl, wD00F
	add hl, bc
	ld a, [hl]
	sub $56
	ld hl, wD186
	add hl, bc
	ld [hl], a
	ld e, a
	ld d, $00
	ld hl, Data_02_703f
	add hl, de
	ld a, [hl]
	ld hl, wD11D
	add hl, bc
	ld [hl], a
	sla e
	ld hl, Data_02_7013
	add hl, de
	ld a, [hli]
	ldh [hFF97], a
	ld a, [hl]
	ldh [hFF98], a
	ld hl, Data_02_7029
	add hl, de
	ld a, [hli]
	ldh [hFF99], a
	ld a, [hl]
	ldh [hFF9A], a
	ld a, [wC160]
	and a
	jr z, Jump_02_708e
	ld a, e
	cp $08
	jr z, Jump_02_7088
	cp $12
	jr nz, Jump_02_708e
Jump_02_7088:
	ldh a, [hFF99]
	add a, $03
	ldh [hFF99], a
Jump_02_708e:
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
	ld hl, wD04B
	add hl, bc
	push hl
	ld hl, wD03C
	add hl, bc
	ldh a, [hFF99]
	add a, [hl]
	ld [hl], a
	pop hl
	ldh a, [hFF9A]
	adc a, [hl]
	ld [hl], a
	ld hl, wD03C
	add hl, bc
	ld a, [hl]
	ld hl, wD1D1
	add hl, bc
	ld [hl], a
	ld hl, wD01E
	add hl, bc
	ld a, [hl]
	ld hl, wD1B3
	add hl, bc
	ld [hl], a
	ld hl, wD02D
	add hl, bc
	ld a, [hl]
	ld hl, wD1C2
	add hl, bc
	ld [hl], a
	ret

Func_02_70d1:
	call Call_25cb
	jp c, Jump_02_713d
	ld hl, wD13B
	add hl, bc
	ld a, [hl]
	ld [wD2E5], a
	ld hl, wD186
	add hl, bc
	ld a, [hl]
	cp $00
	jr z, Jump_02_70f4
	cp $03
	jr z, Jump_02_70fa
	call Call_2920
	jp c, Jump_02_713d
	jr Jump_02_70fa
Jump_02_70f4:
	call Call_2920
	jp c, Jump_02_713d
Jump_02_70fa:
	xor a
	ld [wD2E4], a
	ld hl, wD01E
	add hl, bc
	ld a, [hl]
	ld [wD2E0], a
	ld hl, wD03C
	add hl, bc
	ld a, [hl]
	ld [wD2E2], a
	ld hl, wD069
	add hl, bc
	ld a, [hl]
	bit 7, a
	jr z, Jump_02_711a
	call Call_02_745c
Jump_02_711a:
	call Call_1a3d
	call Call_1a79
	call Call_02_7141
	ldh a, [hFFAC]
	bit 7, a
	jr nz, Jump_02_713d
	ld a, [wD2E4]
	and a
	jr nz, Jump_02_713d
	ld a, [wD2E5]
	and a
	jr z, Jump_02_713d
	xor a
	ldh [hFFAC], a
	ldh [hFFAE], a
	ld [wC200], a
Jump_02_713d:
	call Call_02_715d
	ret

Call_02_7141:
	ld hl, wD186
	add hl, bc
	ld a, [hl]
	rst $00
JumpTable_02_7147:
	dw Jump_02_7256
	dw Jump_02_7256
	dw Jump_02_72ba
	dw Jump_02_7311
	dw Jump_02_73a8
	dw Jump_02_73d6
	dw Jump_02_72ba
	dw Jump_02_7311
	dw Jump_02_73d6
	dw Jump_02_73a8
	dw Jump_02_7256

Call_02_715d:
	ld hl, wD186
	add hl, bc
	ld a, [hl]
	cp $01
	jp z, Jump_02_722e
	cp $06
	jp nc, Call_02_71ef
	jr Call_02_7181
Data_02_716e:
	db $2c, $0e, $2c, $0e, $28, $06, $28, $06
Data_02_7176:
	db $00, $00, $00, $00, $04, $00, $00, $00, $00, $04, $00

Call_02_7181:
	ld hl, wD186
	add hl, bc
	ld a, [hl]
	ld e, a
	ld d, $00
	ld hl, Data_02_7176
	add hl, de
	ld a, [hl]
	ld e, a
	push de
	ld hl, Data_02_716e
	add hl, de
	call Call_27bd
	ld hl, wD03C
	add hl, bc
	ld a, [hl]
	ldh [hFF97], a
	ld [wD2E2], a
	ld hl, wD04B
	add hl, bc
	ld a, [hl]
	ldh [hFF9B], a
	ld [wD2E3], a
	ld hl, wD02D
	add hl, bc
	push hl
	ld hl, wD01E
	add hl, bc
	ld a, [hl]
	add a, $10
	ldh [hFF98], a
	ld [wD2E0], a
	pop hl
	ld a, [hl]
	adc a, $00
	ldh [hFF99], a
	ld [wD2E1], a
	pop de
	push de
	ld hl, Data_02_716e
	add hl, de
	call Call_2769
	ld a, [wD2E2]
	ldh [hFF97], a
	ld a, [wD2E3]
	ldh [hFF9B], a
	ld a, [wD2E0]
	add a, $10
	ldh [hFF98], a
	ld a, [wD2E1]
	adc a, $00
	ldh [hFF99], a
	pop de
	ld hl, Data_02_716e
	add hl, de
	call Call_2769
	ret

Call_02_71ef:
	ld hl, wD186
	add hl, bc
	ld e, [hl]
	ld d, $00
	ld hl, Data_02_7176
	add hl, de
	ld e, [hl]
	push de
	ld hl, Data_02_716e
	add hl, de
	call Call_27bd
	ld hl, wD03C
	add hl, bc
	ld a, [hl]
	ldh [hFF97], a
	ld hl, wD04B
	add hl, bc
	ld a, [hl]
	ldh [hFF9B], a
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
	pop de
	ld hl, Data_02_716e
	add hl, de
	call Call_2769
	ret
Jump_02_722e:
	ld hl, Data_02_716e
	call Call_27bd
	ld hl, wD03C
	add hl, bc
	ld a, [hl]
	ldh [hFF97], a
	ld hl, wD02D
	add hl, bc
	ld d, [hl]
	ld hl, wD01E
	add hl, bc
	ld e, [hl]
	ld hl, $0010
	add hl, de
	ld a, l
	ldh [hFF98], a
	ld a, h
	ldh [hFF99], a
	ld hl, Data_02_716e
	call Call_2861
	ret
Jump_02_7256:
	ld hl, wD04B
	add hl, bc
	push hl
	ld hl, wD069
	add hl, bc
	ld a, [hl]
	pop hl
	bit 7, a
	jr nz, Jump_02_7275
	ld a, [hl]
	cp $01
	jr nz, Call_02_7290
	ld hl, wD03C
	add hl, bc
	ld a, [hl]
	cp $08
	jr c, Call_02_7290
	jr Jump_02_7283
Jump_02_7275:
	ld a, [hl]
	cp $ff
	jr z, Jump_02_7283
	ld hl, wD03C
	add hl, bc
	ld a, [hl]
	cp $20
	jr nc, Call_02_7290
Jump_02_7283:
	ld hl, wD000
	add hl, bc
	ld [hl], $00
	ld hl, wD00F
	add hl, bc
	ld [hl], $00
	ret

Call_02_7290:
	call Call_02_745c
	ld a, [wD2E4]
	and a
	jr z, Jump_02_72b9
	ld hl, wD01E
	add hl, bc
	ld a, [hl]
	ld hl, wD2E0
	sub [hl]
	ld [wC1D6], a
	ld hl, wD03C
	add hl, bc
	ld a, [hl]
	ld hl, wD2E2
	sub [hl]
	ld [wC1D7], a
	push bc
	ld a, $02
	rst $10
	dwb Call_03_74c7
	pop bc
Jump_02_72b9:
	ret
Jump_02_72ba:
	ld hl, wD195
	add hl, bc
	ld a, [hl]
	ld hl, wD069
	add hl, bc
	and a
	jr nz, Jump_02_72ec
	ldh a, [hFrameCounter]
	and $03
	jr nz, Jump_02_72cd
	inc [hl]
Jump_02_72cd:
	ld a, [hl]
	bit 7, a
	jr nz, Jump_02_72e9
	cp $10
	jr c, Jump_02_72d9
	ld a, $10
	ld [hl], a
Jump_02_72d9:
	ld hl, wD03C
	add hl, bc
	ld a, [hl]
	cp $d0
	jr c, Jump_02_72e9
	ld hl, wD195
	add hl, bc
	ld a, $01
	ld [hl], a
Jump_02_72e9:
	jp Call_02_7290
Jump_02_72ec:
	ldh a, [hFrameCounter]
	and $03
	jr nz, Jump_02_72f3
	dec [hl]
Jump_02_72f3:
	ld a, [hl]
	bit 7, a
	jr z, Jump_02_730e
	cp $f0
	jr nc, Jump_02_72ff
	ld a, $f0
	ld [hl], a
Jump_02_72ff:
	ld hl, wD03C
	add hl, bc
	ld a, [hl]
	cp $a0
	jr nc, Jump_02_730e
	ld hl, wD195
	add hl, bc
	xor a
	ld [hl], a
Jump_02_730e:
	jp Call_02_7290
Jump_02_7311:
	ld hl, wD11D
	add hl, bc
	ld a, [hl]
	bit 7, a
	jr nz, Jump_02_7355
	ld hl, wD05A
	add hl, bc
	add a, [hl]
	bit 7, a
	jr nz, Jump_02_7353
	cp $0e
	jr c, Jump_02_7353
	ld hl, wD1C2
	add hl, bc
	ld a, [hl]
	ldh [hFF98], a
	ld hl, wD1B3
	add hl, bc
	ld a, [hl]
	add a, $18
	ldh [hFF97], a
	ldh a, [hFF98]
	adc a, $00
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
	ld a, $0e
	jr nz, Jump_02_738e
Jump_02_7353:
	jr Jump_02_7399
Jump_02_7355:
	ld hl, wD05A
	add hl, bc
	add a, [hl]
	bit 7, a
	jr z, Jump_02_7399
	cp $f2
	jr nc, Jump_02_7399
	ld hl, wD1C2
	add hl, bc
	ld a, [hl]
	ldh [hFF98], a
	ld hl, wD1B3
	add hl, bc
	ld a, [hl]
	add a, $10
	ldh [hFF97], a
	ldh a, [hFF98]
	adc a, $00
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
	ld a, $f2
	jr nz, Jump_02_7399
Jump_02_738e:
	push af
	ld hl, wD11D
	add hl, bc
	ld a, [hl]
	xor $ff
	inc a
	ld [hl], a
	pop af
Jump_02_7399:
	ld e, a
	ldh a, [hFrameCounter]
	and $03
	jr nz, Jump_02_73a5
	ld hl, wD05A
	add hl, bc
	ld [hl], e
Jump_02_73a5:
	jp Call_02_7290
Jump_02_73a8:
	call Call_02_7290
	ld hl, wD02D
	ld a, [wC161]
	cp [hl]
	jr nz, Jump_02_73b7
	call Call_29ef
Jump_02_73b7:
	ld hl, wD12C
	add hl, bc
	ld a, [hl]
	and a
	jr nz, Jump_02_73c7
	ld a, [wC26B]
	and a
	jr z, Jump_02_73d5
	ld [hl], $01
Jump_02_73c7:
	ld hl, wD05A
	add hl, bc
	ld a, [hl]
	add a, $01
	cp $10
	jr c, Jump_02_73d4
	ld a, $10
Jump_02_73d4:
	ld [hl], a
Jump_02_73d5:
	ret
Jump_02_73d6:
	ldh a, [hFFAC]
	push af
	call Call_02_7290
	pop af
	ld l, a
	ldh a, [hFFAC]
	cp $20
	jr z, Jump_02_73e7
	ld a, l
	ldh [hFFAC], a
Jump_02_73e7:
	ld hl, wD13B
	add hl, bc
	ld a, [hl]
	ld hl, wD096
	add hl, bc
	and a
	jr nz, Jump_02_740f
	ld a, [hl]
	dec [hl]
	and a
	jr z, Jump_02_73ff
	ld a, $01
	ld [wC26B], a
	jr Jump_02_7411
Jump_02_73ff:
	ld [hl], $00
	ld hl, wD069
	add hl, bc
	ld [hl], $00
	ld hl, wD087
	add hl, bc
	ld [hl], $00
	jr Jump_02_741d
Jump_02_740f:
	ld [hl], $04
Jump_02_7411:
	ld hl, wD069
	add hl, bc
	ld a, [hl]
	cp $20
	jr nc, Jump_02_741d
	add a, $04
	ld [hl], a
Jump_02_741d:
	ret

Call_02_741e:
	ld e, $00
	ld hl, wD00F
	add hl, bc
	ld a, [hl]
	cp $5a
	jr z, Jump_02_742d
	cp $5f
	jr nz, Jump_02_7440
Jump_02_742d:
	ld a, [wC1C5]
	and a
	jr z, Jump_02_7440
	ldh a, [hFFAB]
	bit 7, a
	jr z, Jump_02_743b
	cpl
	inc a
Jump_02_743b:
	cp $24
	jr c, Jump_02_7440
	inc e
Jump_02_7440:
	push de
	call Call_1fc9
	pop de
	ret
Data_02_7446:
	db $18, $19
	ds 20, $18

Call_02_745c:
	ld a, [wD2E4]
	and a
	jp nz, Jump_02_74d8
	ld hl, wD13B
	add hl, bc
	ld [hl], $00
	call Call_02_741e
	jp nc, Jump_02_755f
	cp $01
	jr z, Jump_02_74d8
	cp $02
	jr z, Jump_02_74a4
	ld a, e
	and a
	jr z, Jump_02_748c
	ld hl, wD01E
	add hl, bc
	ldh a, [hFFA7]
	sub [hl]
	cp $2c
	jp c, Jump_02_755f
	cp $f4
	jp c, Jump_02_755f
Jump_02_748c:
	nop
	ld a, [wC1CA]
	ldh [hFFA7], a
	ld a, [wC1CB]
	ldh [hFFA8], a
	ld a, [wC27B]
	ldh [hFFB8], a
	ld a, [wC27C]
	ldh [hFFB9], a
	jp Jump_02_755f
Jump_02_74a4:
	ld a, e
	and a
	jp nz, Jump_02_755f
	ldh a, [hFFAC]
	bit 7, a
	jp z, Jump_02_755f
	ld a, $20
	ldh [hFFAC], a
	ld a, [wC27D]
	ldh [hFFBA], a
	ld a, [wC27E]
	ldh [hFFBB], a
	ld a, [wC1CC]
	ldh [hFFA9], a
	ld a, [wC1CD]
	ldh [hFFAA], a
	ldh a, [hFFC2]
	and $0f
	cp $02
	jp nz, Jump_02_755f
	ld a, $10
	ldh [hFFAC], a
	jp Jump_02_755f
Jump_02_74d8:
	ldh a, [hFFAC]
	bit 7, a
	jp nz, Jump_02_755f
	xor a
	ld [wC1FA], a
	ld a, $01
	ld [wC26B], a
	ld [wD2E4], a
	ld hl, wD13B
	add hl, bc
	ld [hl], a
	ld a, [wC1C1]
	cp $16
	jr z, Jump_02_74fb
	cp $0f
	jr nz, Jump_02_7500
Jump_02_74fb:
	ld a, $00
	ld [wC1C1], a
Jump_02_7500:
	ld a, [wC27D]
	ldh [hFFBA], a
	ld a, [wC27E]
	ldh [hFFBB], a
	ld hl, wD186
	add hl, bc
	ld a, [hl]
	sla a
	ld e, a
	ld d, $00
	ld hl, wD069
	add hl, bc
	ld a, [hl]
	bit 7, a
	jr z, Jump_02_751e
	inc e
Jump_02_751e:
	ld hl, Data_02_7446
	add hl, de
	ld a, [hl]
	ldh [hFF97], a
	ld hl, wD04B
	add hl, bc
	push hl
	ld hl, wD03C
	add hl, bc
	ld a, [hl]
	ld hl, hFF97
	sub [hl]
	ldh [hFFA9], a
	pop hl
	ld a, [hl]
	sbc a, $00
	ldh [hFFAA], a
	xor a
	ldh [hFF98], a
	ld hl, wD01E
	add hl, bc
	ld a, [hl]
	ld hl, wD2E0
	sub [hl]
	ldh [hFF97], a
	bit 7, a
	jr z, Jump_02_7551
	ld a, $ff
	ldh [hFF98], a
Jump_02_7551:
	ld hl, hFFA7
	ldh a, [hFF97]
	add a, [hl]
	ld [hl], a
	ld hl, hFFA8
	ldh a, [hFF98]
	adc a, [hl]
	ld [hl], a
Jump_02_755f:
	ret

Call_02_7560:
	ld a, $1d
	call Call_26be
	jr c, Jump_02_75d1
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
	ld hl, wD12C
	add hl, de
	ld [hl], a
	ld hl, wD0FF
	add hl, de
	ldh a, [hFF9F]
	ld [hl], a
	ld hl, wD13B
	add hl, de
	ldh a, [hFF9D]
	ld [hl], a
	ld hl, wD14A
	add hl, de
	ldh a, [hFF9E]
	ld [hl], a
	ld hl, wD069
	add hl, de
	ld [hl], $e0
	ld hl, wD177
	add hl, de
	ldh a, [hFFA3]
	sla a
	sla a
	ld [hl], a
	ld hl, wD159
	add hl, de
	ld a, [wD2E4]
	ld [hl], a
	ld hl, wD186
	add hl, de
	ld a, [wD2E5]
	ld [hl], a
	ld a, [wD2E4]
	ldh [hFF9B], a
	and a
	jr nz, Jump_02_75d1
	push de
	call Call_02_4797
	pop de
Jump_02_75d1:
	rst $18
Data_02_75d2:
	db $80, $01, $82, $01, $88, $01, $8a, $01, $80, $01, $82, $01, $88, $07, $8a, $07
Data_02_75e2:
	db $24, $7a

Func_02_75e4:
	call Call_25cb
	jp c, Jump_02_7696
	call Call_02_45df
	call Call_02_4775
	jp nc, Jump_02_7696
	ld hl, wD159
	add hl, bc
	ld a, [hl]
	and a
	jr z, Jump_02_761f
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
	ld hl, wD186
	add hl, bc
	ld a, [hl]
	push af
	push hl
	ld [hl], $09
	call Call_02_48b5
	pop hl
	pop af
	ld [hl], a
Jump_02_761f:
	xor a
	ld hl, wD000
	add hl, bc
	ld [hl], a
	ld hl, wD00F
	add hl, bc
	ld [hl], a
	ld hl, wD01E
	add hl, bc
	ld a, [hl]
	ldh [hFF97], a
	ld hl, wD03C
	add hl, bc
	ld a, [hl]
	ldh [hFF98], a
	ld hl, wD02D
	add hl, bc
	ld a, [hl]
	ldh [hFF99], a
	ld de, $0002
	ldh a, [hFFC2]
	and $0f
	cp $01
	jr nz, Jump_02_7657
	ld de, $008c
	ld hl, wD177
	add hl, bc
	ld a, [hl]
	and a
	jr nz, Jump_02_766d
	jr Jump_02_765f
Jump_02_7657:
	ld hl, wD177
	add hl, bc
	ld a, [hl]
	and a
	jr nz, Jump_02_768b
Jump_02_765f:
	ld hl, wD186
	add hl, bc
	ld e, [hl]
	ld d, $00
	ld hl, Data_02_75e2
	add hl, de
	ld e, [hl]
	ld d, $00
Jump_02_766d:
	push de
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
	pop de
	ldh a, [hFFA6]
	ldh [rSVBK], a
	ld [hl], e
	xor a
	ldh [rSVBK], a
Jump_02_768b:
	call Call_02_46d7
	jr c, Jump_02_7695
	ld a, $02
	call Call_1124
Jump_02_7695:
	ret
Jump_02_7696:
	ld hl, wD177
	add hl, bc
	ld e, [hl]
	ld d, $00
	ldh a, [hFFC2]
	and $0f
	cp $01
	jr nz, Jump_02_76a7
	set 3, e
Jump_02_76a7:
	ld hl, Data_02_75d2
	add hl, de
	call Call_27bd
	ret

Call_02_76af:
	call Call_02_76b3
	rst $18

Call_02_76b3:
	ld a, [wC1A8]
	cp $07
	jr z, Jump_02_76f9
	cp $02
	jr z, Jump_02_76f9
	ld a, $1e
	call Call_26be
	jr c, Jump_02_76f9
	ld hl, wD01E
	add hl, de
	push hl
	ld hl, hFFB8
	ldh a, [hFF97]
	sub [hl]
	pop hl
	ld [hl], a
	ld hl, hFFB9
	ldh a, [hFF98]
	sbc a, [hl]
	ld hl, wD02D
	add hl, de
	ld [hl], a
	ld hl, wD03C
	add hl, de
	ldh a, [hFF99]
	sub $18
	ld [hl], a
	ld hl, wD177
	add hl, de
	ldh a, [hFF9B]
	ld [hl], a
	ld hl, wD069
	add hl, de
	ld [hl], $f0
	ld hl, wD096
	add hl, de
	ld [hl], $30
Jump_02_76f9:
	ret
Data_02_76fa:
	db $b0, $00, $ba, $00, $b2, $00, $ba, $00, $b4, $00, $ba, $00, $b6, $00, $ba, $00
	db $b8, $00, $ba, $00, $b0, $00, $bc, $00, $b2, $00, $bc, $00, $b4, $00, $bc, $00
	db $b6, $00, $bc, $00, $b8, $00, $bc, $00, $be, $00, $c0, $00, $b0, $00, $bc, $00
Data_02_772a:
	db $ba, $00

Func_02_772c:
	call Call_1a79
	ld hl, wD096
	add hl, bc
	ld a, [hl]
	sub $01
	ld [hl], a
	jr nz, Jump_02_7746
	ld hl, wD000
	add hl, bc
	ld [hl], $00
	ld hl, wD00F
	add hl, bc
	ld [hl], $00
	ret
Jump_02_7746:
	ld hl, wD03C
	add hl, bc
	ld a, [hl]
	push af
	ld hl, hFFBA
	cp [hl]
	jr nc, Jump_02_7759
	ldh a, [hFFBA]
	ld hl, wD03C
	add hl, bc
	ld [hl], a
Jump_02_7759:
	ld hl, wD177
	add hl, bc
	ld a, [hl]
	push af
	sla a
	sla a
	ld e, a
	ld d, $00
	ld hl, Data_02_76fa
	add hl, de
	call Call_27bd
	pop af
	cp $0b
	jr nz, Jump_02_7798
	ld hl, wD02D
	add hl, bc
	push hl
	ld a, [hl]
	push af
	ld e, a
	ld hl, wD01E
	add hl, bc
	push hl
	ld a, [hl]
	push af
	add a, $10
	ld [hl], a
	ld a, $00
	adc a, e
	ld hl, wD02D
	add hl, bc
	ld [hl], a
	ld hl, Data_02_772a
	call Call_2893
	pop af
	pop hl
	ld [hl], a
	pop af
	pop hl
	ld [hl], a
Jump_02_7798:
	pop af
	ld hl, wD03C
	add hl, bc
	ld [hl], a
	ret

Call_02_779f:
	push bc
	ld a, $20
	call Call_26be
	jr c, Jump_02_7804
	ld a, $27
	ldh [hFFF3], a
	ld hl, wD01E
	add hl, de
	ldh a, [hFF97]
	ld [hl], a
	ld hl, wD02D
	add hl, de
	ldh a, [hFF99]
	ld [hl], a
	ld hl, wD03C
	add hl, de
	ldh a, [hFF98]
	and a
	jr z, Jump_02_77c4
	sub $05
Jump_02_77c4:
	ld [hl], a
	ld hl, wD1D1
	add hl, de
	ld [hl], a
	ld hl, wD069
	add hl, de
	ld [hl], $f8
	ld hl, wC429
	set 0, [hl]
	ld a, [wC28D]
	and a
	jr nz, Jump_02_7804
	ld a, [wC25F]
	and a
	jr nz, Jump_02_7804
	ld hl, hFFBA
	ld a, [hl]
	cp $38
	jr c, Jump_02_7804
	cp $70
	jr nc, Jump_02_7804
	ldh a, [hFFA9]
	sub [hl]
	ld e, a
	ld hl, hFFBB
	ldh a, [hFFAA]
	sbc a, [hl]
	and a
	jr z, Jump_02_77ff
	ld a, e
	cp $ee
	jr c, Jump_02_7804
Jump_02_77ff:
	ld a, $01
	ld [wC28D], a
Jump_02_7804:
	pop bc
	ret

Call_02_7806:
	ldh a, [hFFA7]
	add a, $0a
	ldh [hFF97], a
	ldh a, [hFFA8]
	adc a, $00
	ldh [hFF99], a
	ldh a, [hFFA9]
	ldh [hFF98], a
	call Call_02_779f
	ldh a, [hFFAA]
	ld hl, wD04B
	add hl, de
	ld [hl], a
	ld hl, wD1E0
	add hl, de
	ld [hl], a
	ld hl, wD186
	add hl, de
	ld a, $02
	ld [hl], a
	rst $18
Data_02_782d:
	db $2e, $8f, $30, $8f
Data_02_7831:
	db $32, $8f, $34, $8f

Func_02_7835:
	call Call_25cb
	jp c, Jump_02_783e
	call Call_02_78ac
Jump_02_783e:
	ld hl, Data_02_782d
	call Call_27bd
	ld hl, wD1E0
	add hl, bc
	ld a, [hl]
	ld e, a
	ld hl, wD04B
	add hl, bc
	ld a, [hl]
	ld [wD2E3], a
	ld hl, wD03C
	add hl, bc
	ld a, [hl]
	ld [wD2E2], a
	push hl
	ld hl, wD1D1
	add hl, bc
	ld a, [hl]
	pop hl
	sub [hl]
	ld [wD2E4], a
	ld hl, wD2E3
	ld a, e
	sbc a, [hl]
	ld [wD2E5], a
Jump_02_786d:
	ld a, [wD2E4]
	sub $10
	ld [wD2E4], a
	ld a, [wD2E5]
	sbc a, $00
	ld [wD2E5], a
	bit 7, a
	jr nz, Jump_02_78ab
	ld a, [wD2E2]
	add a, $10
	ld [wD2E2], a
	ldh [hFF97], a
	ld a, [wD2E3]
	adc a, $00
	ld [wD2E3], a
	ldh [hFF9B], a
	ld hl, wD01E
	add hl, bc
	ld a, [hl]
	ldh [hFF98], a
	ld hl, wD02D
	add hl, bc
	ld a, [hl]
	ldh [hFF99], a
	ld hl, Data_02_7831
	call Call_2769
	jr Jump_02_786d
Jump_02_78ab:
	ret

Call_02_78ac:
	ld hl, wD186
	add hl, bc
	ld a, [hl]
	rst $00
JumpTable_02_78b2:
	dw Jump_02_78ba
	dw Jump_02_78f5
	dw Jump_02_78ba
	dw Jump_02_79da
Jump_02_78ba:
	call Call_1a79
	ld hl, wD186
	add hl, bc
	ld a, [hl]
	and a
	jr z, Jump_02_78df
	ld hl, wD04B
	add hl, bc
	ld a, [hl]
	and a
	ret nz
	ld hl, wD03C
	add hl, bc
	ld a, [hl]
	cp $b0
	jr nc, Jump_02_78de
	ld hl, wD186
	add hl, bc
	inc [hl]
	ld hl, wC1D3
	inc [hl]
Jump_02_78de:
	ret
Jump_02_78df:
	ld hl, wD04B
	add hl, bc
	ld a, [hl]
	and a
	jr z, Jump_02_78f5
	ld hl, wD03C
	add hl, bc
	ld a, [hl]
	cp $f8
	jr nc, Jump_02_78f5
	ld hl, wD186
	add hl, bc
	inc [hl]
Jump_02_78f5:
	ld hl, wD04B
	add hl, bc
	ld a, [hl]
	ld [wD2E3], a
	push hl
	ld hl, wD03C
	add hl, bc
	ld a, [hl]
	ld [wD2E2], a
	add a, $10
	ld [hl], a
	pop hl
	ld a, [hl]
	adc a, $00
	ld [hl], a
	ld hl, wD03C
	add hl, bc
	push hl
	ld hl, wD1D1
	add hl, bc
	ld a, [hl]
	pop hl
	sub [hl]
	cp $e0
	jr nc, Jump_02_792f
	srl a
	ldh [hFF98], a
	ldh [hFF9A], a
	ld a, $07
	ldh [hFF97], a
	ld a, $02
	ldh [hFF99], a
	call Call_1d9f
Jump_02_792f:
	push af
	ld hl, wD03C
	add hl, bc
	ld a, [wD2E2]
	ld [hl], a
	ld hl, wD04B
	add hl, bc
	ld a, [wD2E3]
	ld [hl], a
	pop af
	jr c, Jump_02_7953
	ld a, [wC1E4]
	and a
	jr z, Jump_02_794e
	ld a, $02
	ld [wC1C2], a
Jump_02_794e:
	xor a
	ld [wC1E4], a
	ret
Jump_02_7953:
	ld a, [wC1E4]
	and a
	ret nz
	ld a, [wC1C1]
	cp $0c
	ret z
	ld a, $0c
	ld [wC1C1], a
	ld a, $07
	ld [wC1C2], a
	ldh a, [hFFAB]
	ld e, a
	xor a
	ldh [hFFAB], a
	inc a
	ld [wC1E4], a
	ld a, e
	and a
	jr z, Jump_02_797c
	bit 7, e
	jr z, Jump_02_79a1
	jr Jump_02_7983
Jump_02_797c:
	ld a, [wC1FD]
	bit 7, a
	jr z, Jump_02_79a1
Jump_02_7983:
	ld hl, hFFB8
	ldh a, [hFFA7]
	sub [hl]
	cp $18
	jr nc, Jump_02_79a1
	ld hl, wD02D
	add hl, bc
	push hl
	ld hl, wD01E
	add hl, bc
	ld a, [hl]
	adc a, $07
	ldh [hFFA7], a
	pop hl
	ld a, [hl]
	adc a, $00
	ldh [hFFA8], a
Jump_02_79a1:
	ld hl, wD02D
	add hl, bc
	push hl
	ld hl, wD01E
	add hl, bc
	ld a, [hl]
	add a, $08
	ldh [hFF97], a
	pop hl
	ld a, [hl]
	adc a, $00
	ldh [hFF98], a
	ldh a, [hFFA7]
	add a, $08
	ldh [hFF99], a
	ldh a, [hFFA8]
	adc a, $00
	ldh [hFF9A], a
	ld e, $00
	ld hl, hFF99
	ldh a, [hFF97]
	sub [hl]
	ld hl, hFF9A
	ldh a, [hFF98]
	sbc a, [hl]
	bit 7, a
	jr nz, Jump_02_79d5
	inc e
	inc e
Jump_02_79d5:
	ld a, e
	ld [wC1C3], a
	ret
Jump_02_79da:
	ld a, [wC1C1]
	cp $0e
	jr z, Jump_02_79e8
	ld a, $01
	ld hl, wD186
	add hl, bc
	ld [hl], a
Jump_02_79e8:
	ret
	db $c9
Data_02_79ea:
	db $a0, $80, $a0, $90

Func_02_79ee:
	call Call_25cb
	jp c, Jump_02_7a73
	ld de, $0000
Jump_02_79f7:
	ld a, e
	cp c
	jr z, Jump_02_7a19
	ld hl, wD000
	add hl, de
	ld a, [hl]
	and a
	jr z, Jump_02_7a19
	ld hl, wD00F
	add hl, de
	ld a, [hl]
	cp $1a
	jr nz, Jump_02_7a19
	ld hl, wD000
	add hl, bc
	ld [hl], $00
	ld hl, wD00F
	add hl, bc
	ld [hl], $00
	ret
Jump_02_7a19:
	inc e
	ld a, e
	cp $0f
	jr nz, Jump_02_79f7
	ld hl, wD096
	add hl, bc
	ld a, [hl]
	dec [hl]
	and a
	jr nz, Jump_02_7a73
	ld [hl], $f0
	ld a, $1b
	call Call_26be
	jr c, Jump_02_7a73
	push de
	ld de, $0008
	ld a, $01
	call Call_10b2
	pop de
	ld hl, wD05A
	add hl, de
	ld [hl], $f0
	ld hl, wD02D
	add hl, de
	push hl
	ld hl, wD01E
	add hl, de
	ldh a, [hFFB8]
	add a, $a0
	ld [hl], a
	pop hl
	ldh a, [hFFB9]
	adc a, $00
	ld [hl], a
	push de
	call Call_10e4
	and $03
	ld e, a
	ld d, $00
	ld hl, Data_02_79ea
	add hl, de
	ld a, [hl]
	pop de
	ld hl, wD03C
	add hl, de
	ld [hl], a
	ld hl, wD04B
	add hl, de
	ld [hl], $00
	ld a, $42
	ldh [hFFF4], a
Jump_02_7a73:
	ret
	db $df, $c9, $cd, $82, $7a, $df, $00, $40, $40, $40, $80, $40, $c0, $40, $fa, $6a
	db $da, $ee, $01, $cb, $27, $cb, $27, $5f, $fa, $75, $c3, $cb, $27, $83, $5f, $16
	db $00, $21, $7a, $7a, $19, $2a, $e0, $97, $7e, $e0, $98, $21, $77, $c3, $f0, $97
	db $22, $f0, $98, $77, $3e, $01, $ea, $76, $c3, $c9

Call_02_7aae:
	ld a, $3e
	call Call_26be
	jp c, Jump_02_7af8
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
	ld hl, wD12C
	add hl, de
	ld [hl], a
	ld hl, wD069
	add hl, de
	ld [hl], $ea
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
Jump_02_7af8:
	rst $18
Data_02_7af9:
	db $84, $01, $86, $01

Func_02_7afd:
	call Call_25cb
	jp c, Jump_02_7b69
	call Call_02_45df
	call Call_02_4775
	jr nc, Jump_02_7b69
	xor a
	ld hl, wD000
	add hl, bc
	ld [hl], a
	ld hl, wD00F
	add hl, bc
	ld [hl], a
	ld hl, wD01E
	add hl, bc
	ld a, [hl]
	ldh [hFF97], a
	ld hl, wD03C
	add hl, bc
	ld a, [hl]
	ldh [hFF98], a
	ld hl, wD02D
	add hl, bc
	ld a, [hl]
	ldh [hFF99], a
	call Call_02_7b7c
	jr c, Jump_02_7b30
Jump_02_7b30:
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
	ld a, $81
	ld [hl], a
	ld a, $00
	ldh [rSVBK], a
	ld hl, hFFB8
	ldh a, [hFF97]
	sub [hl]
	ldh [hFF9D], a
	ld hl, hFFB9
	ldh a, [hFF99]
	sbc a, [hl]
	and a
	jr nz, Jump_02_7b68
	ld de, $0081
	ld a, $02
	call Call_1124
Jump_02_7b68:
	ret
Jump_02_7b69:
	ld hl, wD177
	add hl, bc
	ld e, [hl]
	sla e
	sla e
	ld d, $00
	ld hl, Data_02_7af9
	add hl, de
	call Call_27bd
	ret

Call_02_7b7c:
	ld de, $0000
Jump_02_7b7f:
	ld hl, wD000
	add hl, de
	ld a, [hl]
	and a
	jr z, Jump_02_7b90
	ld hl, wD00F
	add hl, de
	ld a, [hl]
	cp $3f
	jr z, Jump_02_7b9c
Jump_02_7b90:
	inc e
	ld a, e
	cp $0f
	jr nz, Jump_02_7b7f
	xor a
	ldh [hFF9B], a
	scf
	ccf
	ret
Jump_02_7b9c:
	scf
	ret

Func_02_7b9e:
	ld a, $3f
	call Call_26be
	jp c, Jump_02_7bd3
	ld a, $26
	ldh [hFFF3], a
	ld hl, wD01E
	add hl, de
	ldh a, [hFF97]
	ld [hl], a
	ld hl, wD02D
	add hl, de
	ldh a, [hFF99]
	ld [hl], a
	ld hl, wD03C
	add hl, de
	ldh a, [hFF98]
	ld [hl], a
	add a, $f0
	ld hl, wD1D1
	add hl, de
	ld [hl], a
	ld hl, wD069
	add hl, de
	ld [hl], $fc
	ld hl, wD11D
	add hl, de
	ldh a, [hFF9B]
	ld [hl], a
Jump_02_7bd3:
	ret

Func_02_7bd4:
	call Call_25cb
	jp c, Jump_02_7be3
	call Call_2920
	jp c, Jump_02_7c06
	call Call_02_7c07
Jump_02_7be3:
	ld hl, wD11D
	add hl, bc
	ld a, [hl]
	ldh [hFF97], a
	ld e, [hl]
	sla e
	sla e
	sla e
	ld d, $00
	ld hl, wD186
	add hl, bc
	ld a, [hl]
	and a
	jr z, Jump_02_7bff
	ld a, e
	add a, $04
	ld e, a
Jump_02_7bff:
	ld hl, Data_02_49e5
	add hl, de
	call Call_27bd
Jump_02_7c06:
	ret

Call_02_7c07:
	ld hl, wD186
	add hl, bc
	ld a, [hl]
	rst $00
JumpTable_02_7c0d:
	dw Jump_02_7c11
	dw Jump_02_7c2a
Jump_02_7c11:
	call Call_1a79
	call Call_02_4c87
	ld hl, wD1D1
	add hl, bc
	ld a, [hl]
	ld hl, wD03C
	add hl, bc
	cp [hl]
	jr c, Jump_02_7c29
	ld [hl], a
	ld hl, wD186
	add hl, bc
	inc [hl]
Jump_02_7c29:
	ret
Jump_02_7c2a:
	call Call_02_4c87
	ret
Data_02_7c2e:
	db $2c, $2e, $05, $06, $07, $08, $02, $03, $30, $04, $31, $17, $23
Data_02_7c3b:
	db $2a, $c4, $2b, $c4, $2b, $c4, $2b, $c4, $2b, $c4, $2b, $c4, $2b, $c4, $2b, $c4
	db $2b, $c4, $2a, $c4, $2b, $c4, $2b, $c4, $2b, $c4
Data_02_7c55:
	db $01, $80, $40, $40, $40, $40, $08, $08, $04, $02, $02, $20, $40

Call_02_7c62:
	push bc
	push de
	ld de, $0000
	ld hl, wD00F
	add hl, bc
	ld a, [hl]
	ld hl, Data_02_7c2e
Jump_02_7c6f:
	cp [hl]
	jr z, Jump_02_7c7d
	ld c, a
	inc hl
	inc e
	ld a, e
	cp $0d
	ld a, c
	jr nz, Jump_02_7c6f
	jr Jump_02_7c8f
Jump_02_7c7d:
	ld hl, Data_02_7c55
	add hl, de
	ld c, [hl]
	sla e
	ld hl, Data_02_7c3b
	add hl, de
	ld a, [hli]
	ld e, a
	ld h, [hl]
	ld l, e
	ld a, [hl]
	or c
	ld [hl], a
Jump_02_7c8f:
	pop de
	pop bc
	ret
	db $00, $00, $08, $08, $00, $00, $06, $06, $21, $4b, $d0, $09, $e5, $21, $3c, $d0
	db $09, $7e, $c6, $08, $77, $5f, $e1, $7e, $ce, $00, $77, $21, $d1, $d1, $09, $73
	db $21, $e0, $d1, $09, $73, $21, $0f, $d0, $09, $7e, $d6, $60, $21, $ff, $d0, $09
	db $77, $5f, $16, $00, $21, $96, $7c, $19, $7e, $21, $86, $d1, $09, $77, $21, $92
	db $7c, $19, $7e, $21, $2d, $d0, $09, $e5, $21, $1e, $d0, $09, $86, $77, $e1, $3e
	db $00, $8e, $77, $21, $0e, $d1, $09, $fa, $ab, $c3, $77, $3c, $ea, $ab, $c3, $c9
Data_02_7cf2:
	db $18, $10, $10, $08, $cd, $cb, $25

Func_02_7cf9:
	jp c, Jump_02_7de0
	call Call_02_7fc0
	jp c, Jump_02_7de0
	call Call_29da
	xor a
	ld [wD2E4], a
	ld hl, wD01E
	add hl, bc
	ld a, [hl]
	ld [wD2E0], a
	ld hl, wD03C
	add hl, bc
	ld a, [hl]
	ld [wD2E2], a
	ld hl, wD069
	add hl, bc
	ld a, [hl]
	bit 7, a
	jr z, Jump_02_7d25
	call Call_02_745c
Jump_02_7d25:
	call Call_1a79
	call Call_02_7e03
	ld hl, wD195
	add hl, bc
	ld a, [hl]
	and a
	jp nz, Jump_02_7de0
	ld hl, wD0FF
	add hl, bc
	ld e, [hl]
	ld d, $00
	ld hl, Data_02_7cf2
	add hl, de
	ld a, [hl]
	ld hl, wD02D
	add hl, bc
	push hl
	ld hl, wD01E
	add hl, bc
	add a, [hl]
	ldh [hFF97], a
	pop hl
	ld a, $00
	adc a, [hl]
	ldh [hFF9B], a
	ld hl, wD069
	add hl, bc
	ld a, [hl]
	cp $00
	jp z, Jump_02_7de0
	bit 7, a
	jr z, Jump_02_7da3
	ld hl, wD1D1
	add hl, bc
	ld a, [hl]
	sub $08
	ldh [hFFA6], a
	ld hl, wD03C
	add hl, bc
	sub [hl]
	and a
	jp z, Jump_02_7de0
	bit 7, a
	jp nz, Jump_02_7de0
	ld hl, wD1D1
	add hl, bc
	ld a, [hl]
	ldh [hFF98], a
	ldh a, [hFFA6]
	ld [hl], a
	ld hl, wD1E0
	add hl, bc
	ld a, [hl]
	sub $08
	ld [hl], a
	ld a, $00
	ldh [hFF99], a
	ld a, $f4
	ldh [hFF9A], a
	ldh [hFF9D], a
	ld a, $03
	ldh [hFF9C], a
	ldh a, [hFF98]
	and $08
	jr z, Jump_02_7ddd
	ld a, $72
	ldh [hFF9C], a
	jr Jump_02_7ddd
Jump_02_7da3:
	ld hl, wD1E0
	add hl, bc
	ld a, [hl]
	ld hl, wD03C
	add hl, bc
	sub [hl]
	and a
	jr z, Jump_02_7db4
	bit 7, a
	jr z, Jump_02_7de0
Jump_02_7db4:
	ld hl, wD1E0
	add hl, bc
	ld a, [hl]
	add a, $08
	ld [hl], a
	ldh [hFF98], a
	ld hl, wD1D1
	add hl, bc
	add a, $08
	ld [hl], a
	ld a, $03
	ldh [hFF99], a
	ld a, $16
	ldh [hFF9A], a
	inc a
	ldh [hFF9D], a
	ld e, $72
	ldh a, [hFF98]
	and $08
	jr z, Jump_02_7dda
	ld e, $5b
Jump_02_7dda:
	ld a, e
	ldh [hFF9C], a
Jump_02_7ddd:
	call Call_02_7f2e
Jump_02_7de0:
	ld hl, wD04B
	add hl, bc
	ld a, [hl]
	and a
	jr nz, Jump_02_7df3
	ld hl, wD03C
	add hl, bc
	ld a, [hl]
	cp $49
	jr nc, Jump_02_7df3
	ld [hl], $49
Jump_02_7df3:
	ld hl, wD186
	add hl, bc
	ld a, [hl]
	and a
	jr nz, Jump_02_7dff
	call Call_02_7181
	ret
Jump_02_7dff:
	call Call_02_71ef
	ret

Call_02_7e03:
	ld hl, wD195
	add hl, bc
	ld a, [hl]
	rst $00
JumpTable_02_7e09:
	dw Jump_02_7e0d
	dw Jump_02_7ebc
Jump_02_7e0d:
	call Call_02_7290
	ld hl, wD13B
	add hl, bc
	ld a, [hl]
	and a
	jr nz, Jump_02_7e50
	ld hl, wD0C3
	add hl, bc
	ld [hl], $00
	call Call_02_7ed2
	jp c, Jump_02_7ebb
	ld hl, wD14A
	add hl, bc
	ld e, [hl]
	ld d, $00
	ld hl, wD13B
	add hl, de
	ld a, [hl]
	and a
	jr nz, Jump_02_7e43
	ld hl, wD069
	add hl, bc
	ld a, [hl]
	bit 7, a
	jr nz, Jump_02_7e50
	and a
	jp z, Jump_02_7ebb
	add a, $ff
	ld [hl], a
Jump_02_7e43:
	ld hl, wD03C
	add hl, de
	ld a, [hl]
	cp $49
	jr nc, Jump_02_7ebb
	ld [hl], $49
	jr Jump_02_7ebb
Jump_02_7e50:
	call Call_02_7ed2
	ld hl, wD14A
	add hl, bc
	ld e, [hl]
	ld d, $00
	ldh a, [hFrameCounter]
	and $03
	jr nz, Jump_02_7e79
	ld hl, wD069
	add hl, bc
	ld a, [hl]
	add a, $01
	bit 7, a
	jr nz, Jump_02_7e71
	cp $10
	jr c, Jump_02_7e71
	ld a, $10
Jump_02_7e71:
	ld [hl], a
	cpl
	inc a
	ld hl, wD069
	add hl, de
	ld [hl], a
Jump_02_7e79:
	ld hl, wD03C
	add hl, de
	ld a, [hl]
	cp $49
	jr z, Jump_02_7e84
	jr nc, Jump_02_7ebb
Jump_02_7e84:
	ld [hl], $49
	ld hl, wD069
	add hl, bc
	ld [hl], $00
	ld hl, wD069
	add hl, de
	ld [hl], $00
	ld hl, wD087
	add hl, bc
	ld [hl], $00
	ld hl, wD087
	add hl, de
	ld [hl], $00
	ld hl, wD0C3
	add hl, bc
	inc [hl]
	ld a, [hl]
	cp $02
	jr c, Jump_02_7ebb
	ld [hl], $00
	ld hl, wD195
	add hl, bc
	ld [hl], $01
	ld hl, wD195
	add hl, de
	ld [hl], $01
	ld a, $05
	call Call_2e90
Jump_02_7ebb:
	ret
Jump_02_7ebc:
	call Call_02_7290
	ld hl, wD069
	add hl, bc
	ld a, [hl]
	add a, $01
	bit 7, a
	jr nz, Jump_02_7ed0
	cp $20
	jr c, Jump_02_7ed0
	ld a, $20
Jump_02_7ed0:
	ld [hl], a
	ret

Call_02_7ed2:
	ld hl, wD10E
	add hl, bc
	ld a, [hl]
	and $fe
	ld [wD2E6], a
	ld de, $0000
Jump_02_7edf:
	ld a, c
	cp e
	jr z, Jump_02_7f22
	ld hl, wD000
	add hl, de
	ld a, [hl]
	and a
	jp z, Jump_02_7f22
	ld hl, wD00F
	add hl, de
	ld a, [hl]
	cp $61
	jr z, Jump_02_7f01
	cp $60
	jr z, Jump_02_7f01
	cp $63
	jr z, Jump_02_7f01
	cp $62
	jr nz, Jump_02_7f22
Jump_02_7f01:
	ld hl, wD10E
	add hl, de
	ld a, [hl]
	and $fe
	ld hl, wD2E6
	cp [hl]
	jr nz, Jump_02_7f22
	ld hl, wD069
	add hl, bc
	ld a, [hl]
	ld hl, wD069
	add hl, de
	xor $ff
	inc a
	ld [hl], a
	ld hl, wD14A
	add hl, bc
	ld [hl], e
	jr Jump_02_7f2b
Jump_02_7f22:
	inc e
	ld a, e
	cp $0f
	jp nz, Jump_02_7edf
	scf
	ret
Jump_02_7f2b:
	scf
	ccf
	ret

Call_02_7f2e:
	push bc
	ld hl, hFFB8
	ldh a, [hFF97]
	sub [hl]
	ld e, a
	ld hl, hFFB9
	ldh a, [hFF9B]
	sbc a, [hl]
	ld d, a
	ld a, e
	add a, $30
	ld e, a
	ld a, d
	adc a, $00
	cp $00
	jr z, Jump_02_7f51
	cp $01
	jr nz, Jump_02_7f98
	ld a, e
	cp $11
	jr nc, Jump_02_7f98
Jump_02_7f51:
	ld bc, $9800
	xor a
	ld h, a
	ld d, a
	ldh a, [hFF98]
	and $f8
	ld l, a
	sla l
	rl h
	sla l
	rl h
	ldh a, [hFF97]
	and $f0
	ld e, a
	srl e
	srl e
	srl e
	add hl, de
	add hl, bc
	ld b, h
	ld c, l
	ld hl, wDF00
	ld a, [hl]
	inc a
	ld e, a
	ld d, $00
	add hl, de
	ld a, b
	ld [hli], a
	ld a, c
	ld [hli], a
	ld a, $02
	ld [hli], a
	ldh a, [hFF99]
	ld [hli], a
	ldh a, [hFF9A]
	ld [hli], a
	ldh a, [hFF99]
	ld [hli], a
	ldh a, [hFF9D]
	ld [hli], a
	ld [hl], $00
	ld hl, wDF00
	ld a, $07
	add a, [hl]
	ld [hl], a
Jump_02_7f98:
	ld a, $06
	ldh [rSVBK], a
	ldh a, [hFF9B]
	and $0f
	ld b, a
	ld c, $00
	ld hl, wD000
	add hl, bc
	ldh a, [hFF98]
	and $f0
	ld c, a
	ld b, $00
	add hl, bc
	ldh a, [hFF97]
	and $f0
	swap a
	ld c, a
	add hl, bc
	ldh a, [hFF9C]
	ld [hl], a
	ld a, $00
	ldh [rSVBK], a
	pop bc
	ret

Call_02_7fc0:
	ld hl, wD02D
	add hl, bc
	ld d, [hl]
	ld hl, wD01E
	add hl, bc
	ld a, [hl]
	add a, $08
	ld e, a
	ld a, $00
	adc a, d
	ld d, a
	ld a, [wC1ED]
	sub $f0
	ldh [hFF98], a
	ld a, [wC1EE]
	sbc a, $00
	ldh [hFF99], a
	ld hl, hFF98
	ld a, e
	sub [hl]
	ld e, a
	ld hl, hFF99
	ld a, d
	sbc a, [hl]
	bit 7, a
	jr nz, Jump_02_7ff7
	cp $01
	jr c, Jump_02_7ffc
	ld a, e
	cp $f0
	jr c, Jump_02_7ffc
Jump_02_7ff7:
	call Call_29ef
	scf
	ret
Jump_02_7ffc:
	scf
	ccf
	ret
	db $00
