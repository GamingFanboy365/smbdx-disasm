; Disassembled from Super Mario Bros. Deluxe (USA, Europe)
SECTION "ROM Bank $03", ROMX[$4000], BANK[$03]


Call_03_4000:
	ldh a, [hJoypadHeld]
	push af
	ldh a, [hJoypadPressed]
	push af
	ld a, $03
	rst $10
	dwb Call_0b_488f
	call Call_03_41c2
	jr Jump_03_4020

Call_03_4011:
	ldh a, [hJoypadHeld]
	push af
	ldh a, [hJoypadPressed]
	push af
	ld a, $03
	rst $10
	dwb Call_0b_52c5
	call Call_03_4033
Jump_03_4020:
	pop af
	ldh [hJoypadPressed], a
	pop af
	ldh [hJoypadHeld], a
	ldh a, [hJoypadPressed]
	and $0b
	ret z
	ld a, $02
	ldh [hGameState], a
	xor a
	ldh [hFFB6], a
	ret

Call_03_4033:
	ld a, [wC38D]
	and a
	jp z, Jump_03_4088
	ldh a, [hJoypadHeld]
	push af
	ldh a, [hJoypadPressed]
	push af
	ld a, [wC535]
	ld [wC3E9], a
	ld a, [wC536]
	ld [wC3EA], a
	ld a, [wDA6A]
	and a
	jr z, Jump_03_405a
	call Call_03_40c9
	call Call_03_40f9
	jr Jump_03_4060
Jump_03_405a:
	call Call_03_40f9
	call Call_03_40c9
Jump_03_4060:
	ld a, [wC53A]
	ld [wC1F2], a
	ld hl, wC1ED
	ld a, [wC535]
	ld [hli], a
	ld a, [wC536]
	ld [hl], a
	pop af
	ldh [hJoypadPressed], a
	pop af
	ldh [hJoypadHeld], a
	call Call_03_78f6
	xor a
	ld [wC53D], a
	ld [wC53E], a
	ld [wC5BD], a
	ld [wC5BE], a
	ret
Jump_03_4088:
	call Call_03_7817
	xor a
	ldh [hJoypadHeld], a
	ldh [hJoypadPressed], a
	ld [wC366], a
	call Call_03_421e
	call Call_03_5a3c
	xor a
	ld [wC369], a
	ld [wC1E3], a
	ld a, [wDA6A]
	xor $01
	call Call_03_737c
	call Call_03_781c
	xor a
	ldh [hJoypadHeld], a
	ldh [hJoypadPressed], a
	inc a
	ld [wC366], a
	ld a, $01
	ld [wC369], a
	ld [wC1E3], a
	ld a, [wDA6A]
	call Call_03_737c
	call Call_03_77e4
	call Call_03_7817
	ret

Call_03_40c9:
	call Call_03_7817
	ld a, [wDA74]
	ldh [hJoypadHeld], a
	ld a, [wDA76]
	ldh [hJoypadPressed], a
	xor a
	ld [wC366], a
	call Call_03_421e
	call Call_03_79ad
	call Call_03_4979
	call Call_03_5a3c
	xor a
	ld [wC369], a
	ld [wC1E3], a
	ld a, [wDA6A]
	xor $01
	call Call_03_737c
	call Call_03_77df
	ret

Call_03_40f9:
	ld a, [wDA6A]
	and a
	jr z, Jump_03_410f
	ldh a, [hFFB8]
	push af
	ldh a, [hFFB9]
	push af
	ld a, [wC27B]
	ldh [hFFB8], a
	ld a, [wC27C]
	ldh [hFFB9], a
Jump_03_410f:
	call Call_03_781c
	ld a, [wDA75]
	ldh [hJoypadHeld], a
	ld a, [wDA77]
	ldh [hJoypadPressed], a
	ld a, $01
	ld [wC366], a
	call Call_03_421e
	call Call_03_79ad
	call Call_03_4979
	ld a, [wDA6A]
	and a
	jr z, Jump_03_4136
	pop af
	ldh [hFFB9], a
	pop af
	ldh [hFFB8], a
Jump_03_4136:
	ld a, $01
	ld [wC369], a
	ld [wC1E3], a
	ld a, [wDA6A]
	call Call_03_737c
	call Call_03_77e4
	ret

Call_03_4148:
	ld a, [wC196]
	and a
	jr nz, Jump_03_4156
	ld a, $c0
	ldh [hFFA7], a
	ld a, $ff
	ldh [hFFA8], a
Jump_03_4156:
	rst $18

Call_03_4157:
	ldh a, [hFFB8]
	ld [wC27B], a
	ldh a, [hFFB9]
	ld [wC27C], a
	ldh a, [hFFBA]
	ld [wC27D], a
	ldh a, [hFFBB]
	ld [wC27E], a
	ldh a, [hFFA7]
	ld [wC1CA], a
	ldh a, [hFFA8]
	ld [wC1CB], a
	ldh a, [hFFA9]
	ld [wC1CC], a
	ldh a, [hFFAA]
	ld [wC1CD], a
	xor a
	ld [wC1D6], a
	ld [wC1D7], a
	ld [wC366], a
	ld hl, wC1E3
	ld [hl], $01
	ldh a, [hFFA8]
	and a
	jr nz, Jump_03_41a9
	ldh a, [hFFA7]
	cp $08
	jr c, Jump_03_41a9
	ld [hl], $00
	cp $30
	jr c, Jump_03_41a9
	ld a, $30
	ldh [hFFA7], a
	xor a
	ld [wC1C2], a
	jr Jump_03_41b7
Jump_03_41a9:
	ld a, $10
	ld [wC25E], a
	call Call_03_5680
	call Call_03_61df
	call Call_03_5a14
Jump_03_41b7:
	ld a, $a8
	ldh [hFFA9], a
	xor a
	ldh [hFFAA], a
	call Call_03_7376
	rst $18

Call_03_41c2:
	ld a, $03
	rst $10
	dwb Call_0b_5302
	xor a
	ld [wC366], a
	ld a, $00
	and a
	jr z, Call_03_421e
	ldh a, [hJoypadHeld]
	and $04
	jr z, Call_03_421e
	ldh a, [hJoypadPressed]
	and $03
	jr z, Call_03_421e
	and $01
	jr nz, Jump_03_4208
	xor a
	ld [wC1CE], a
	ld a, [wC167]
	inc a
	cp $03
	jr c, Jump_03_41ee
	xor a
Jump_03_41ee:
	ld [wC167], a
	ld [wC1C5], a
	cp $02
	jr nz, Jump_03_4200
	ld a, $01
	ld [wC1C5], a
	ld [wC1CE], a
Jump_03_4200:
	ld a, $03
	rst $10
	dwb Call_0b_421e
	jr Jump_03_421a
Jump_03_4208:
	ld a, [wC1C1]
	and a
	jr nz, Jump_03_4212
	ld a, $02
	jr Jump_03_4213
Jump_03_4212:
	xor a
Jump_03_4213:
	ld [wC1C1], a
	xor a
	ld [wC1F3], a
Jump_03_421a:
	ld a, $51
	ldh [hFFF2], a

Call_03_421e:
	ldh a, [hJoypadHeld]
	ld [wC25E], a
	ldh a, [hJoypadPressed]
	ld [wC1C8], a
	ld hl, wC1D5
	ld a, [hl]
	and a
	jr z, Jump_03_4230
	dec [hl]
Jump_03_4230:
	ldh a, [hFFB8]
	ld [wC27B], a
	ldh a, [hFFB9]
	ld [wC27C], a
	ldh a, [hFFBA]
	ld [wC27D], a
	ldh a, [hFFBB]
	ld [wC27E], a
	ldh a, [hFFA7]
	ld [wC1CA], a
	ldh a, [hFFA8]
	ld [wC1CB], a
	ldh a, [hFFA9]
	ld [wC1CC], a
	ldh a, [hFFAA]
	ld [wC1CD], a
	xor a
	ld [wC1D6], a
	ld [wC1D7], a
	call Call_03_574c
	call Call_03_6bdb
	call Call_03_42af
	call Call_03_427d
	call Call_03_7043
	ld a, [wC1A8]
	cp $07
	ret nz
	ld a, [wC38D]
	and a
	ret z
	call Call_03_78f6
	ret

Call_03_427d:
	ld a, [wC1C1]
	rst $00
JumpTable_03_4281:
	dw Jump_03_4365
	dw Jump_03_4572
	dw Jump_03_47fa
	dw Jump_03_483d
	dw Jump_03_489a
	dw Jump_03_4ad6
	dw Jump_03_4d75
	dw Jump_03_4de8
	dw Jump_03_74cb
	dw Jump_03_4e31
	dw Jump_03_4e71
	dw Jump_03_7524
	dw Jump_03_43c0
	dw Jump_03_447f
	dw Jump_03_449c
	dw Jump_03_4737
	dw Jump_03_47d4
	dw Jump_03_4a24
	dw Jump_03_47e6
	dw Jump_03_4572
	dw Jump_03_4737
	dw Jump_03_4e70
	dw Jump_03_46e5

Call_03_42af:
	ld a, [wC1DA]
	ld hl, wC1DB
	or [hl]
	ret z
	ld a, [wC1DA]
	ld l, a
	ld a, [wC1DB]
	ld h, a
	dec hl
	ld a, h
	ld [wC1DB], a
	ld a, l
	ld [wC1DA], a
	or h
	jr z, Call_03_4328
	ld a, h
	and a
	jr nz, Jump_03_4336
	ld a, l
	cp $18
	jr z, Call_03_4328
	cp $60
	jr nz, Jump_03_4336
	ld a, [wC1C1]
	cp $05
	jr z, Jump_03_4336
	cp $0a
	jr z, Jump_03_4336
	cp $11
	jr z, Jump_03_4336
	cp $04
	jr z, Jump_03_4336
	ld a, [wC1A8]
	cp $02
	jr nz, Jump_03_4320
	ld a, [wC366]
	xor $01
	swap a
	sla a
	sla a
	sla a
	ld e, a
	ld d, $00
	ld hl, wC509
	add hl, de
	ld a, [hl]
	cp $05
	jr z, Jump_03_4336
	cp $0a
	jr z, Jump_03_4336
	cp $11
	jr z, Jump_03_4336
	cp $04
	jr z, Jump_03_4336
	ld hl, wC522
	add hl, de
	ld a, [hl]
	inc hl
	or [hl]
	jr nz, Jump_03_4336
Jump_03_4320:
	ld a, [wC36F]
	ld [wDE68], a
	jr Jump_03_4336

Call_03_4328:
	xor a
	ld [wC1DA], a
	ld [wC1DB], a
	ld a, $02
	ld [wC1DC], a
	jr Jump_03_4358
Jump_03_4336:
	ld a, [wC1DB]
	and a
	jr nz, Jump_03_434a
	ld a, [wC1DA]
	cp $e0
	jr nc, Jump_03_434a
	ldh a, [hFrameCounter]
	and $03
	ret nz
	jr Jump_03_434f
Jump_03_434a:
	ldh a, [hFrameCounter]
	and $01
	ret nz
Jump_03_434f:
	ld a, [wC1DC]
	inc a
	and $03
	ld [wC1DC], a
Jump_03_4358:
	ld a, [wC1C1]
	cp $06
	ret z
	ld a, $03
	rst $10
	dwb Call_0b_433f
	ret
Jump_03_4365:
	ld hl, wC1DD
	ld a, [wC1C5]
	and a
	jr z, Jump_03_4379
	ld a, [wC25E]
	bit 7, a
	jr z, Jump_03_4379
	ld [hl], $01
	jr Jump_03_437b
Jump_03_4379:
	ld [hl], $00
Jump_03_437b:
	ldh a, [hFFC2]
	and $0f
	cp $02
	jr z, Jump_03_4396
	call Call_03_5548
	call Call_03_5615
	call Call_03_5680
	call Call_03_61df
	call Call_03_650f
	call Call_03_5a14
	ret
Jump_03_4396:
	call Call_03_55e7
	call Call_03_5615
	call Call_03_56ca
	call Call_03_61df
	call Call_03_650f
	call Call_03_5a14
	ld hl, wC20D
	inc [hl]
	ld a, [hl]
	cp $48
	jr c, Jump_03_43b9
	ld [hl], $00
	ld a, $03
	rst $10
	dwb Call_08_51b7
Jump_03_43b9:
	ret
Data_03_43ba:
	db $f0, $20
Data_03_43bc:
	db $10, $00, $f0, $ff
Jump_03_43c0:
	ld a, [wC1DD]
	and a
	jr nz, Jump_03_43cc
	ld a, [wC1E4]
	and a
	jr nz, Jump_03_43d1
Jump_03_43cc:
	xor a
	ld [wC1C1], a
	ret
Jump_03_43d1:
	ldh a, [hFFA9]
	cp $40
	jr nc, Jump_03_43e6
	ld a, $0e
	ld [wC1C1], a
	xor a
	ld [wC1D3], a
	ld [wC181], a
	jp Jump_03_449c
Jump_03_43e6:
	ld a, [wC1C8]
	and $30
	jr z, Jump_03_4440
	and $10
	jr z, Jump_03_43fb
	ld a, [wC1C3]
	and a
	jr nz, Jump_03_4415
	ld a, $10
	jr Jump_03_4403
Jump_03_43fb:
	ld a, [wC1C3]
	and a
	jr z, Jump_03_4415
	ld a, $20
Jump_03_4403:
	ld [wC1E5], a
	ld a, $0d
	ld [wC1C1], a
	ld a, $02
	ld [wC1C2], a
	xor a
	ldh [hFFAC], a
	jr Jump_03_4471
Jump_03_4415:
	ld a, [wC1C3]
	cp $02
	jr z, Jump_03_4426
	ld hl, hFFB8
	ldh a, [hFFA7]
	sub [hl]
	cp $18
	jr c, Jump_03_4440
Jump_03_4426:
	ld a, [wC1C3]
	xor $02
	ld [wC1C3], a
	ld e, a
	ld d, $00
	ld hl, Data_03_43bc
	add hl, de
	ldh a, [hFFA7]
	add a, [hl]
	ldh [hFFA7], a
	inc hl
	ldh a, [hFFA8]
	adc a, [hl]
	ldh [hFFA8], a
Jump_03_4440:
	xor a
	ldh [hFFAC], a
	ld de, $0000
	ld a, [wC25E]
	and $c0
	jr z, Jump_03_4471
	and $40
	jr nz, Jump_03_4452
	inc e
Jump_03_4452:
	ld hl, Data_03_43ba
	add hl, de
	ld a, [hl]
	ldh [hFFAC], a
	ldh a, [hFrameCounter]
	and $03
	jr nz, Jump_03_4471
	ld e, $07
	ld a, [wC1C6]
	cp $07
	jr nz, Jump_03_446a
	ld e, $0c
Jump_03_446a:
	ld a, e
	ld [wC1C2], a
	ld [wC1C6], a
Jump_03_4471:
	call Call_03_59e4
	call Call_03_650f
	call Call_03_5a14
	xor a
	ld [wC1D6], a
	ret
Jump_03_447f:
	ld a, [wC1E4]
	and a
	jr nz, Jump_03_4489
	ld [wC1C1], a
	ret
Jump_03_4489:
	ld a, [wC1E5]
	ld [wC25E], a
	call Call_03_5680
	call Call_03_61df
	call Call_03_650f
	call Call_03_5a14
	ret
Jump_03_449c:
	call Call_03_44a0
	ret

Call_03_44a0:
	ld a, [wC1D3]
	rst $00
JumpTable_03_44a4:
	dw Jump_03_44b0
	dw Jump_03_44ef
	dw Jump_03_44fc
	dw Jump_03_44fd
	dw Jump_03_451b
	dw Jump_03_453a
Jump_03_44b0:
	ldh a, [hFFAA]
	and a
	jr nz, Jump_03_44bb
	ld a, [wC1E4]
	and a
	jr z, Jump_03_44eb
Jump_03_44bb:
	ld hl, Data_03_43ba
	ld a, [hl]
	ldh [hFFAC], a
	call Call_03_59e4
	ldh a, [hFFAA]
	and a
	jr z, Jump_03_44d3
	ldh a, [hFFA9]
	cp $e0
	jr nc, Jump_03_44d3
	ld a, $0d
	ldh [hGameState], a
Jump_03_44d3:
	ldh a, [hFrameCounter]
	and $03
	jr nz, Jump_03_44eb
	ld e, $07
	ld a, [wC1C6]
	cp $07
	jr nz, Jump_03_44e4
	ld e, $0c
Jump_03_44e4:
	ld a, e
	ld [wC1C2], a
	ld [wC1C6], a
Jump_03_44eb:
	call Call_03_5a14
	ret
Jump_03_44ef:
	ld a, $03
	rst $10
	dwb Call_02_7806
	ld a, [wC1D3]
	inc a
	ld [wC1D3], a
Jump_03_44fc:
	ret
Jump_03_44fd:
	ld hl, Data_03_43ba
	ld a, [hl]
	ldh [hFFAC], a
	call Call_03_59e4
	ldh a, [hFFAA]
	and a
	jr nz, Jump_03_4519
	ldh a, [hFFA9]
	cp $c8
	jp nc, Jump_03_4519
	ld a, [wC1D3]
	inc a
	ld [wC1D3], a
Jump_03_4519:
	jr Jump_03_44d3
Jump_03_451b:
	xor a
	ld [wC1C3], a
	ld hl, Data_03_43bc
	ldh a, [hFFA7]
	add a, [hl]
	ldh [hFFA7], a
	inc hl
	ldh a, [hFFA8]
	adc a, [hl]
	ldh [hFFA8], a
	ld a, [wC1D3]
	inc a
	ld [wC1D3], a
	ld a, $10
	ld [wC1D1], a
	ret
Jump_03_453a:
	ld a, [wC1D1]
	dec a
	ld [wC1D1], a
	cp $00
	jr z, Jump_03_454b
	cp $08
	jr nc, Jump_03_4571
	jr Jump_03_4557
Jump_03_454b:
	xor a
	ld [wC1C1], a
	ld [wC170], a
	inc a
	ld [wC181], a
	ret
Jump_03_4557:
	xor a
	ld [wC1C2], a
	ld a, $10
	ld [wC25E], a
	ld a, $02
	ld [wC1C3], a
	call Call_03_5680
	call Call_03_61df
	call Call_03_650f
	call Call_03_5a14
Jump_03_4571:
	ret
Jump_03_4572:
	call Call_03_5615
	ld hl, wC1F7
	ld a, [hl]
	and a
	jr z, Jump_03_457d
	dec [hl]
Jump_03_457d:
	ld a, [wC1C1]
	cp $13
	jr z, Jump_03_45be
	ld a, [wC1DD]
	and a
	jr z, Jump_03_4591
	ld a, [wC1C2]
	cp $0b
	jr z, Jump_03_4596
Jump_03_4591:
	ld a, $04
	ld [wC1C2], a
Jump_03_4596:
	ldh a, [hFFAC]
	bit 7, a
	jr z, Jump_03_45be
	ld hl, hFFA9
	ld a, [wC201]
	sub [hl]
	cp $10
	jr c, Jump_03_45b7
	ld hl, wC1C7
	ld a, [hl]
	and a
	jr z, Jump_03_45be
	dec [hl]
	ld a, [wC25E]
	bit 0, a
	jp z, Jump_03_45bc
Jump_03_45b7:
	ld de, $0180
	jr Jump_03_45d2
Jump_03_45bc:
	xor a
	ld [hl], a
Jump_03_45be:
	ld a, [wC205]
	ld [wC203], a
	ld a, [wC206]
	ld [wC204], a
	ld a, [wC203]
	ld e, a
	ld a, [wC204]
	ld d, a
Jump_03_45d2:
	ld a, [wC200]
	add a, e
	ld [wC200], a
	ldh a, [hFFAC]
	adc a, d
	bit 7, a
	jr nz, Jump_03_45e6
	cp $40
	jr c, Jump_03_45e6
	ld a, $40
Jump_03_45e6:
	ldh [hFFAC], a
	ld a, [wC25E]
	and $30
	jp z, Jump_03_45f3
	call Call_03_577e
Jump_03_45f3:
	call Call_03_59b4
	call Call_03_59e4
	ld a, [wC26B]
	and a
	jr nz, Jump_03_4633
	ld a, [wC25E]
	push af
	call Call_03_650f
	pop af
	ld [wC25E], a
	ld a, [wC1C1]
	cp $0a
	jp z, Jump_03_464b
	cp $03
	jp z, Jump_03_464b
	cp $06
	jp z, Jump_03_464b
	ld a, [wC20F]
	and $03
	jp z, Jump_03_464b
	xor a
	ld [wC1FA], a
	ld a, [wC1C2]
	cp $04
	jr nz, Jump_03_4633
	xor a
	ld [wC1DD], a
Jump_03_4633:
	call Call_03_464f
	call Call_03_46aa
	ldh a, [hFFAC]
	bit 7, a
	jr nz, Jump_03_464b
	ld a, [wC1C1]
	cp $0b
	jr z, Jump_03_464b
	ld a, $00
	ld [wC1C1], a
Jump_03_464b:
	call Call_03_5a14
	ret

Call_03_464f:
	ld a, [wC25E]
	and $30
	ld d, a
	ld a, [wC1C3]
	srl a
	ld c, a
	ld b, $00
	ld hl, Data_03_577c
	add hl, bc
	ld e, $20
	ldh a, [hFFAB]
	cp $00
	ret z
	bit 7, a
	jr nz, Jump_03_466e
	ld e, $10
Jump_03_466e:
	ld a, e
	cp [hl]
	ret z
	ld a, d
	cp e
	jr nz, Jump_03_467a
	xor a
	ld [wC207], a
	ret
Jump_03_467a:
	ldh a, [hFFAB]
	bit 7, a
	jr z, Jump_03_4682
	cpl
	inc a
Jump_03_4682:
	cp $19
	ret c
	ld a, $03
	ld [wC1C2], a
	ld [wC1C6], a
	ld [wC207], a
	xor a
	ld [wC1FF], a
	ld e, $20
	ld d, $18
	ldh a, [hFFAB]
	bit 7, a
	jr z, Jump_03_46a2
	ld e, $10
	ld d, $e8
Jump_03_46a2:
	ld a, e
	ld [wC20A], a
	ld a, d
	ldh [hFFAB], a
	ret

Call_03_46aa:
	call Call_03_592b
	jr c, Jump_03_46d4
	ld a, [wC25E]
	bit 1, a
	jp z, Jump_03_46d4
	ld a, [wC1FF]
	and a
	jr z, Jump_03_46d4
	ld e, $28
	ldh a, [hFFAB]
	bit 7, a
	jr z, Jump_03_46c9
	cpl
	inc a
	ld e, $d8
Jump_03_46c9:
	cp $18
	jr nz, Jump_03_46d4
	ld a, e
	ldh [hFFAB], a
	xor a
	ld [wC207], a
Jump_03_46d4:
	ret
Data_03_46d5:
	db $a8, $a7, $a6, $a5, $a4, $a3, $a2, $a1, $a0, $bf, $be, $bd, $bc, $bb, $ba, $b9
Jump_03_46e5:
	call Call_03_5615
	ld a, [wC1FB]
	ld e, a
	ld a, [wC1FC]
	ld d, a
	or e
	jr z, Jump_03_46fe
	dec de
	ld a, e
	ld [wC1FB], a
	ld a, d
	ld [wC1FC], a
	jr Jump_03_4735
Jump_03_46fe:
	ld hl, hFFAC
	ld a, [hl]
	ldh [hFF97], a
	bit 7, a
	jr z, Jump_03_4710
	cp $90
	jr nc, Jump_03_4710
	ld a, $01
	jr Jump_03_4712
Jump_03_4710:
	ld a, $05
Jump_03_4712:
	add a, [hl]
	bit 7, a
	jr nz, Jump_03_471d
	cp $40
	jr c, Jump_03_471d
	ld a, $40
Jump_03_471d:
	ldh [hFFAC], a
	bit 7, a
	jr nz, Jump_03_4735
	ldh a, [hFF97]
	bit 7, a
	jr z, Jump_03_4735
	ld a, $2c
	ld [wC1FB], a
	xor a
	ldh [hFFAC], a
	inc a
	ld [wC1FC], a
Jump_03_4735:
	jr Jump_03_4794
Jump_03_4737:
	call Call_03_5615
	ld a, [wC1C1]
	cp $0f
	jr z, Jump_03_4765
	cp $13
	jr z, Jump_03_4771
	ld hl, wC1C7
	ld a, [hl]
	and a
	jp z, Jump_03_4765
	dec [hl]
	ld a, [wC1C8]
	and $01
	jp z, Jump_03_4765
	xor a
	ld [hl], a
	ld a, [wC1C7]
	ld e, a
	ld d, $00
	ld hl, Data_03_46d5
	add hl, de
	ld a, [hl]
	ldh [hFFAC], a
Jump_03_4765:
	ld hl, hFFAC
	ld a, [hl]
	bit 7, a
	jr z, Jump_03_477d
	cp $90
	jr nc, Jump_03_477d
Jump_03_4771:
	ld a, [wC200]
	add a, $00
	ld [wC200], a
	ld a, $01
	jr Jump_03_4787
Jump_03_477d:
	ld a, [wC200]
	add a, $80
	ld [wC200], a
	ld a, $05
Jump_03_4787:
	adc a, [hl]
	bit 7, a
	jr nz, Jump_03_4792
	cp $40
	jr c, Jump_03_4792
	ld a, $40
Jump_03_4792:
	ldh [hFFAC], a
Jump_03_4794:
	ld a, [wC25E]
	and $30
	jp z, Jump_03_479f
	call Call_03_577e
Jump_03_479f:
	call Call_03_59b4
	call Call_03_59e4
	call Call_03_650f
	ld a, [wC20F]
	and $03
	jp z, Jump_03_47d0
	ldh a, [hFFAC]
	bit 7, a
	jr nz, Jump_03_47d0
	ld a, [wC1C1]
	cp $06
	jr z, Jump_03_47d0
	cp $03
	jr z, Jump_03_47d0
	ld a, $00
	ld [wC1C1], a
	ld a, [wC1DD]
	and a
	jr nz, Jump_03_47d0
	xor a
	ld [wC1C2], a
Jump_03_47d0:
	call Call_03_5a14
	ret
Jump_03_47d4:
	ld a, $10
	ld [wC25E], a
	call Call_03_5680
	call Call_03_61df
	call Call_03_650f
	call Call_03_5a14
	ret
Jump_03_47e6:
	ld hl, wC1D1
	dec [hl]
	ld a, [hl]
	and a
	ret nz
	ld a, $0d
	ldh [hGameState], a
	ret
Data_03_47f2:
	db $00, $00, $c0, $40
Data_03_47f6:
	db $c0, $40, $00, $00
Jump_03_47fa:
	xor a
	ldh [hFFAB], a
	ldh [hFFAC], a
	ld a, [wC25E]
	and $c0
	jp z, Jump_03_4817
	ld d, $00
	ld e, d
	and $80
	jp z, Jump_03_4810
	inc e
Jump_03_4810:
	ld hl, Data_03_47f6
	add hl, de
	ld a, [hl]
	ldh [hFFAC], a
Jump_03_4817:
	ld a, [wC25E]
	and $30
	jp z, Jump_03_4830
	ld d, $00
	ld e, $02
	and $10
	jp z, Jump_03_4829
	inc e
Jump_03_4829:
	ld hl, Data_03_47f2
	add hl, de
	ld a, [hl]
	ldh [hFFAB], a
Jump_03_4830:
	call Call_03_59b4
	call Call_03_59e4
	call Call_03_644c
	call Call_03_5a14
	ret
Jump_03_483d:
	ld a, $05
	ld [wC1C2], a
	ld a, [wC1CE]
	push af
	xor a
	ld [wC1CE], a
	ld a, $03
	rst $10
	dwb Call_0b_421e
	pop af
	ld [wC1CE], a
	ld hl, wC1CF
	ld a, [hl]
	cp $00
	jr z, Jump_03_486b
	dec [hl]
	cp $08
	jr z, Jump_03_4866
	cp $1c
	jr c, Jump_03_486b
	ret
Jump_03_4866:
	ld a, $67
	ld [wDE68], a
Jump_03_486b:
	ld hl, hFFAC
	ld a, $02
	add a, [hl]
	bit 7, a
	jr nz, Jump_03_487b
	cp $38
	jr c, Jump_03_487b
	ld a, $38
Jump_03_487b:
	ld [hl], a
	call Call_03_59e4
	ldh a, [hFFAA]
	bit 7, a
	jr nz, Jump_03_4899
	cp $01
	jr z, Jump_03_488f
	ldh a, [hFFA9]
	cp $f0
	jr c, Jump_03_4899
Jump_03_488f:
	ld a, $04
	ld [wC1C1], a
	ld a, $78
	ld [wC1CF], a
Jump_03_4899:
	ret
Jump_03_489a:
	ld a, [wC1A8]
	cp $02
	jp z, Jump_03_4931
	ld hl, wC1CF
	ld a, [hl]
	and a
	jr nz, Jump_03_4922
	ld a, [wC162]
	ld d, a
	ld e, $35
	ld a, [wC160]
	and a
	jr z, Jump_03_48b7
	ld e, $63
Jump_03_48b7:
	ld a, e
	cp d
	jr z, Jump_03_48c6
	ld a, [wC162]
	cp $20
	jr c, Jump_03_48c6
	xor a
	ld [wC1EF], a
Jump_03_48c6:
	ld a, [wC1A8]
	cp $07
	jr z, Jump_03_4924
	ld hl, wC17D
	ld e, [hl]
	inc hl
	ld a, [hl]
	or e
	jr z, Jump_03_4911
	ld a, [wC17F]
	dec a
	ld [wC17F], a
	bit 7, a
	jr nz, Jump_03_48fa
	and a
	jr z, Jump_03_48fa
	ld a, $04
	ldh [hGameState], a
	ld a, [wC163]
	ld [wC162], a
	ld hl, wC164
	ld [hl], $ff
	inc hl
	ld [hl], $01
	ld a, $01
	jr Jump_03_4917
Jump_03_48fa:
	ld a, [wC283]
	and a
	jr nz, Jump_03_4907
	ld a, $0e
	ldh [hGameState], a
	xor a
	jr Jump_03_4917
Jump_03_4907:
	xor a
	ld [wC168], a
	ld a, $22
	ldh [hGameState], a
	jr Jump_03_4917
Jump_03_4911:
	ld a, $10
	ldh [hGameState], a
	ld a, $01
Jump_03_4917:
	ld [wC28E], a
	xor a
	ld [wC1CE], a
	ld [wC1C5], a
	ret
Jump_03_4922:
	dec [hl]
	ret
Jump_03_4924:
	xor a
	ld [wC36A], a
	inc a
	ld [wC168], a
	ld a, $25
	ldh [hGameState], a
	ret
Jump_03_4931:
	ld hl, wC1CF
	ld a, [hl]
	and a
	jr nz, Jump_03_4922
	ld a, [wC366]
	xor $01
	swap a
	sla a
	sla a
	sla a
	ld e, a
	ld d, $00
	ld a, $04
	ld hl, wC509
	add hl, de
	ld a, [hl]
	cp $03
	jr z, Jump_03_495b
	cp $04
	jr z, Jump_03_495b
	cp $11
	jr nz, Jump_03_495f
Jump_03_495b:
	ld e, $02
	jr Jump_03_4968
Jump_03_495f:
	ld e, $00
	ld a, [wC366]
	and a
	jr z, Jump_03_4968
	inc e
Jump_03_4968:
	ld a, e
	ld [wC36A], a
	xor a
	ld [wC168], a
	inc a
	ld [wC0C3], a
	ld a, $25
	ldh [hGameState], a
	ret

Call_03_4979:
	ld a, [wC1A8]
	cp $02
	ret nz
	ld a, [wC1C1]
	cp $03
	jr z, Jump_03_498d
	cp $11
	jr z, Jump_03_498d
	cp $04
	ret nz
Jump_03_498d:
	ld a, [wC3A6]
	and a
	ret nz
	ldh a, [hJoypadPressed]
	bit 0, a
	ret z
	ld a, [wC366]
	xor $01
	srl a
	rr a
	ld e, a
	ld d, $00
	ld hl, wC520
	add hl, de
	ld a, [hl]
	and a
	ret z
	ld hl, wC509
	add hl, de
	ld a, [hl]
	cp $03
	ret z
	cp $11
	ret z
	cp $04
	ret z
	cp $0a
	ret z
	cp $13
	ret z
	cp $07
	ret z
	cp $06
	ret z
	cp $09
	ret z
	cp $05
	ret z
	ld [hl], $13
	ld hl, wC506
	add hl, de
	ld [hl], $b6
	xor a
	ld hl, wC508
	add hl, de
	ld [hl], a
	ld hl, wC548
	add hl, de
	ld [hl], a
	ld hl, wC50F
	add hl, de
	ld [hl], a
	ld hl, wC503
	add hl, de
	ld a, [hl]
	ld hl, wC549
	add hl, de
	ld [hl], a
	ld hl, wC504
	add hl, de
	ld a, [hl]
	ld hl, wC54A
	add hl, de
	ld [hl], a
	xor a
	ld hl, wC54B
	add hl, de
	ld [hl], a
	ld hl, wC54D
	add hl, de
	ld [hl], a
	ld a, $0a
	ld hl, wC54C
	add hl, de
	ld [hl], a
	ld hl, wC54E
	add hl, de
	ld [hl], a
	ld de, $0010
	ld a, $03
	call Call_10b2
	ld a, $43
	ldh [hFFF2], a
	ld a, $01
	ld [wC3A6], a
	ld a, $05
	ld [wC3A7], a
	ret
Jump_03_4a24:
	ld hl, wC1CF
	ld a, [hl]
	dec [hl]
	cp $a0
	jr z, Jump_03_4a3b
	cp $c8
	jr z, Jump_03_4a41
	and a
	ret nz
	ld a, $04
	ld [wC1C1], a
	xor a
	ld [hl], a
	ret
Jump_03_4a3b:
	ld a, $67
	ld [wDE68], a
	ret
Jump_03_4a41:
	ld a, $49
	ldh [hFFF2], a
	ret
Data_03_4a46:
	db $05, $06, $04, $00, $06, $05, $07, $00, $06, $06, $04, $00, $06, $06, $04, $00
	db $06, $06, $04, $00, $06, $06, $06, $00, $06, $05, $07, $00, $00, $00, $00, $00
Data_03_4a66:
	db $06, $06, $06, $00, $08, $08, $06, $00, $06, $06, $07, $00, $07, $07, $06, $00
	db $0d, $06, $00, $00, $07, $07, $08, $00, $07, $00, $0b, $00, $00, $00, $00, $00

Call_03_4a86:
	ld a, [wC1EF]
	and a
	ret z
	ld hl, Data_03_4a46
	ld a, [wC160]
	and a
	jr z, Jump_03_4a97
	ld hl, Data_03_4a66
Jump_03_4a97:
	ld a, [wC163]
	ld e, a
	ld d, $00
	add hl, de
	ld a, [wC1EF]
	cp [hl]
	jr nc, Jump_03_4aaa
	xor a
	ld [wC182], a
	jr Jump_03_4ab2
Jump_03_4aaa:
	ld a, [hl]
	cp $00
	jr nz, Jump_03_4ab2
	ld [wC182], a
Jump_03_4ab2:
	ldh [hFFC4], a
	ldh [hFFB9], a
	ldh [hFFA8], a
	ld [wC1EE], a
	ld [wC1EF], a
	and a
	jr z, Jump_03_4ad1
	ld a, [wC1ED]
	add a, $60
	ld [wC1ED], a
	ld a, [wC1EE]
	adc a, $00
	ld [wC1EE], a
Jump_03_4ad1:
	ld a, $20
	ldh [hFFA7], a
	ret
Jump_03_4ad6:
	ld hl, wC20B
	ld e, [hl]
	inc hl
	ld d, [hl]
	inc de
	ld [hl], d
	dec hl
	ld [hl], e
	call Call_03_4ae4
	ret

Call_03_4ae4:
	ld a, [wC1D3]
	rst $00
JumpTable_03_4ae8:
	dw Jump_03_4b2d
	dw Jump_03_4af4
	dw Jump_03_4b6e
	dw Jump_03_4bc6
	dw Jump_03_4c4b
	dw Jump_03_4cac
Jump_03_4af4:
	ld hl, wC1D1
	ld a, [hl]
	and a
	jr z, Jump_03_4afe
	dec [hl]
	jr Jump_03_4b2a
Jump_03_4afe:
	ld a, $02
	ld [wC1C2], a
	ld hl, hFFAC
	ld a, $01
	add a, [hl]
	bit 7, a
	jr nz, Jump_03_4b13
	cp $30
	jr c, Jump_03_4b13
	ld a, $30
Jump_03_4b13:
	ld [hl], a
	call Call_03_59b4
	call Call_03_59e4
	call Call_03_650f
	ld a, [wC20F]
	and $03
	cp $03
	jr nz, Jump_03_4b2a
	ld hl, wC1D3
	inc [hl]
Jump_03_4b2a:
	call Call_03_5a14
Jump_03_4b2d:
	ret
Data_03_4b2e:
	db $b0, $b0, $d0, $00, $e0, $b0, $50, $00, $d0, $60, $f0, $00, $60, $b0, $a0, $00
	db $c0, $d0, $d0, $00, $00, $d0, $e0, $00, $80, $b0, $50, $00, $c0, $e0, $30, $00
Data_03_4b4e:
	db $10, $10, $f0, $00, $c0, $b0, $70, $00, $f0, $10, $00, $00, $c0, $50, $00, $00
	db $00, $10, $50, $00, $a0, $10, $f0, $00, $00, $60, $20, $00, $d0, $f0, $c0, $00
Jump_03_4b6e:
	ld a, $10
	ld [wC25E], a
	call Call_03_5680
	call Call_03_61df
	call Call_03_650f
	call Call_03_5a14
	ld a, [wC163]
	ld e, a
	ld d, $00
	ld hl, Data_03_4b2e
	ld a, [wC160]
	and a
	jr z, Jump_03_4b91
	ld hl, Data_03_4b4e
Jump_03_4b91:
	add hl, de
	ld d, [hl]
	ldh a, [hFFA7]
	and $f0
	cp d
	ret nz
	ld a, d
	ldh [hFFA7], a
	xor a
	ld [wC1C2], a
	ld [wC20B], a
	ld [wC20C], a
	ld hl, wC1D3
	inc [hl]
	ld a, $04
	ld [wC1D1], a
	ld hl, wC17D
	ld e, [hl]
	inc hl
	ld d, [hl]
	push de
	call Call_2efe
	ld hl, wC280
	ld [hl], e
	pop de
	ld a, e
	or d
	ret z
	ld a, $47
	ldh [hFFF2], a
	ret
Jump_03_4bc6:
	call Call_03_4c07
	jr c, Jump_03_4c06
	and a
	jr z, Jump_03_4bfa
	push de
	push hl
	xor a
	ld [wC27F], a
	ld a, $30
	ld [wC281], a
	ld a, $96
	ld [wC1D1], a
	ld hl, wC1D3
	inc [hl]
	ld a, [wC280]
	cp $01
	jr z, Jump_03_4bf2
	cp $03
	jr z, Jump_03_4bf2
	cp $06
	jr z, Jump_03_4bf2
	inc [hl]
Jump_03_4bf2:
	ld a, $03
	rst $10
	dwb Call_06_499f
	pop hl
	pop de
Jump_03_4bfa:
	ld [hl], d
	dec hl
	ld [hl], e
	ld a, c
	ldh [hFF97], a
	xor a
	ldh [hFF98], a
	call Call_2e30
Jump_03_4c06:
	ret

Call_03_4c07:
	ld hl, wC1D1
	dec [hl]
	ld a, [hl]
	and a
	jp nz, Jump_03_4c39
	ld [hl], $02
	ld hl, wC17D
	ld e, [hl]
	inc hl
	ld d, [hl]
	ld c, $00
	ld a, e
	or d
	jr z, Jump_03_4c34
	ld a, $47
	ldh [hFFF2], a
	dec de
	ld c, $05
	ld a, e
	or d
	jr z, Jump_03_4c34
	dec de
	ld c, $0a
	ld a, e
	or d
	jr z, Jump_03_4c34
	xor a
	scf
	ccf
	ret
Jump_03_4c34:
	ld a, $01
	scf
	ccf
	ret
Jump_03_4c39:
	scf
	ret
Data_03_4c3b:
	db $f0, $ff, $b0, $ff, $e0, $ff, $c0, $ff, $08, $00, $c0, $ff, $e0, $ff, $d0, $ff
Jump_03_4c4b:
	ld hl, wC281
	ld a, [hl]
	dec [hl]
	and a
	ret nz
	ld [hl], $20
	ld a, [wC27F]
	sla a
	sla a
	ld e, a
	ld d, $00
	ld hl, Data_03_4c3b
	add hl, de
	ldh a, [hFFA7]
	add a, [hl]
	ldh [hFF97], a
	inc hl
	ldh a, [hFFA8]
	adc a, [hl]
	ldh [hFF98], a
	inc hl
	ldh a, [hFFA9]
	add a, [hl]
	ldh [hFF99], a
	ld a, $03
	rst $10
	dwb Call_06_4a0f
	ld a, $32
	ldh [hFF97], a
	xor a
	ldh [hFF98], a
	call Call_2e30
	ld de, $0008
	ld a, $01
	call Call_10b2
	ld hl, wC27F
	ld a, [hl]
	inc a
	and $03
	ld [hl], a
	ld hl, wC280
	dec [hl]
	ld a, [hl]
	and a
	ret nz
	ld hl, wC429
	set 2, [hl]
	ld hl, wC1D3
	inc [hl]
	ret
Data_03_4ca4:
	db $01, $02, $04, $08, $10, $20, $40, $80
Jump_03_4cac:
	ld hl, wC1D1
	ld a, [hl]
	and a
	jr z, Jump_03_4cb5
	dec [hl]
	ret
Jump_03_4cb5:
	ld a, [wC20C]
	cp $01
	jr z, Jump_03_4cbf
	jr nc, Jump_03_4cc5
	ret
Jump_03_4cbf:
	ld a, [wC20B]
	cp $2c
	ret c
Jump_03_4cc5:
	xor a
	ld [wC28E], a
	ld [wC1EF], a
	ld [wC182], a
	ld [wC20B], a
	ld [wC20C], a
	ld a, [wC283]
	and a
	jr z, Jump_03_4ce0
	ld a, $20
	ldh [hGameState], a
	ret
Jump_03_4ce0:
	ld a, [wC160]
	and a
	jr nz, Jump_03_4cf1
	call Call_03_4d36
	ld a, $03
	rst $10
	dwb Call_07_57ef
	jr Jump_03_4cf4
Jump_03_4cf1:
	call Call_03_4d41
Jump_03_4cf4:
	ld a, [wC163]
	and $03
	cp $03
	jr nz, Jump_03_4d06
	ld a, $01
	ld [wC1B7], a
	ld a, $04
	jr Jump_03_4d0c
Jump_03_4d06:
	xor a
	ld [wC1B7], a
	ld a, $07
Jump_03_4d0c:
	ldh [hGameState], a
	ld hl, wC164
	ld [hl], $ff
	inc hl
	ld [hl], $01
	jr Call_03_4d26

Call_03_4d18:
	ld a, [wC160]
	and a
	jr nz, Jump_03_4d23
	call Call_03_4d36
	jr Call_03_4d26
Jump_03_4d23:
	call Call_03_4d41

Call_03_4d26:
	ld hl, wC163
	inc [hl]
	ld a, [hl]
	cp $20
	ret nz
	ld [hl], $00
	ld a, $01
	ld [wC166], a
	ret

Call_03_4d36:
	call Call_03_4d41
	ld hl, wC18E
	add hl, de
	ld a, c
	or [hl]
	ld [hl], a
	ret

Call_03_4d41:
	ld a, [wC163]
	push af
	srl a
	srl a
	ld e, a
	ld d, $00
	ld hl, Data_03_4ca4
	add hl, de
	ld c, [hl]
	pop af
	and $03
	ld e, a
	ld hl, wC1A9
	add hl, de
	ld a, c
	or [hl]
	ld [hl], a
	ret
Data_03_4d5d:
	db $04, $08, $08, $08, $08, $08, $08, $08, $08, $08, $08, $00
Data_03_4d69:
	db $01, $00, $01, $00, $01, $00, $01, $00, $01, $00, $01, $00
Jump_03_4d75:
	ld a, [wC1A8]
	cp $02
	jr z, Jump_03_4d80
	xor a
	ld [wC181], a
Jump_03_4d80:
	ld d, $00
	ld a, [wC1D4]
	ld e, a
	ld hl, wC1C4
	ld a, [hl]
	and a
	jr nz, Jump_03_4db6
	ld [hl], $04
	inc e
	ld a, e
	ld [wC1D4], a
	cp $0b
	jr nz, Jump_03_4db6
	xor a
	ld [wC1D4], a
	ld [wC1C1], a
	ld [wC1CE], a
	ld [wC1F7], a
	ld [wC1C2], a
	ld [wC1C5], a
	inc a
	ld [wC181], a
	ld a, $03
	rst $10
	dwb Call_0b_421e
	ret
Jump_03_4db6:
	dec [hl]
	ld hl, Data_03_4d5d
	add hl, de
	ld a, [hl]
	ld [wC1C2], a
	ld hl, Data_03_4d69
	add hl, de
	ld a, [hl]
	ld [wC1C5], a
	ret
Data_03_4dc8:
	db $00, $0f, $00, $0f, $00, $0f, $00, $00, $0f, $00, $00, $00, $00, $00, $00, $00
Data_03_4dd8:
	db $00, $01, $00, $01, $00, $01, $01, $00, $01, $01, $00, $01, $01, $01, $01, $01
Jump_03_4de8:
	ld a, [wC1A8]
	cp $02
	jr z, Jump_03_4df3
	xor a
	ld [wC181], a
Jump_03_4df3:
	ld d, $00
	ld a, [wC1D4]
	ld e, a
	ld hl, wC1C4
	ld a, [hl]
	and a
	jr nz, Jump_03_4e1f
	ld [hl], $04
	inc e
	ld a, e
	ld [wC1D4], a
	cp $0f
	jr nz, Jump_03_4e1f
	xor a
	ld [wC1D4], a
	ld a, [wC1D9]
	cp $01
	jr nz, Jump_03_4e17
	xor a
Jump_03_4e17:
	ld [wC1C1], a
	ld a, $01
	ld [wC181], a
Jump_03_4e1f:
	dec [hl]
	ld hl, Data_03_4dc8
	add hl, de
	ld a, [hl]
	ld [wC1C2], a
	ld hl, Data_03_4dd8
	add hl, de
	ld a, [hl]
	ld [wC1C5], a
	ret
Jump_03_4e31:
	ld a, [wC1A8]
	cp $02
	jr z, Jump_03_4e3c
	xor a
	ld [wC181], a
Jump_03_4e3c:
	ld d, $00
	ld a, [wC1D4]
	ld e, a
	ld hl, wC1C4
	ld a, [hl]
	and a
	jr nz, Jump_03_4e68
	ld [hl], $02
	inc e
	ld a, e
	ld [wC1D4], a
	cp $17
	jr nz, Jump_03_4e68
	ld a, [wC1D9]
	ld [wC1C1], a
	ld a, $01
	ld [wC1CE], a
	ld [wC181], a
	inc a
	ld [wC1D4], a
	jr Jump_03_4e69
Jump_03_4e68:
	dec [hl]
Jump_03_4e69:
	ld a, $03
	rst $10
	dwb Call_0b_42f4
	ret
Jump_03_4e70:
	ret
Jump_03_4e71:
	ld a, [wC1D3]
	rst $00
JumpTable_03_4e75:
	dw Jump_03_4e8d
	dw Jump_03_4efc
	dw Jump_03_4fa9
	dw Jump_03_5000
	dw Jump_03_5071
	dw Jump_03_50c3
	dw Jump_03_5349
	dw Jump_03_53cf
	dw Jump_03_53e6
	dw Call_03_540b
	dw Jump_03_5429
	dw Jump_03_542a
Jump_03_4e8d:
	xor a
	ld [wC28E], a
	ld [wD2F6], a
	ld de, $0000
Jump_03_4e97:
	ld hl, wD000
	add hl, de
	ld a, [hl]
	and a
	jr z, Jump_03_4edb
	ld hl, wD00F
	add hl, de
	ld a, [hl]
	cp $1a
	jr nz, Jump_03_4edb
	ld hl, wD186
	add hl, de
	ld a, [hl]
	cp $03
	jr z, Jump_03_4ee1
	call Call_03_6ca0
	jr c, Jump_03_4eca
	ld a, [wC265]
	ldh [hFF97], a
	ld a, [wC267]
	sub $10
	ldh [hFF98], a
	ld de, $0003
	ld a, $03
	call Call_1124
Jump_03_4eca:
	ld a, $04
	ld [wC269], a
	ld [wC268], a
	xor a
	ld [wC26A], a
	ld hl, wC1D3
	inc [hl]
	ret
Jump_03_4edb:
	inc e
	ld a, e
	cp $0f
	jr nz, Jump_03_4e97
Jump_03_4ee1:
	ld hl, wC1D3
	ld a, $04
	ld [hl], a
	ld a, $01
	ld [wD2F6], a
	ld a, [wC1A8]
	cp $02
	jp z, Jump_03_502b
	cp $07
	jp z, Jump_03_5030
	jp Jump_03_5039
Jump_03_4efc:
	ld hl, wC269
	dec [hl]
	ld a, [hl]
	and a
	ret nz
	ld [hl], $04
	ld a, $41
	ldh [hFFF4], a
	ld de, $0002
	ld a, $01
	call Call_10b2
	ld a, [wC1A8]
	cp $02
	jr z, Jump_03_4f3d
	ld a, [wC265]
	ldh [hFF97], a
	ld a, [wC267]
	ldh [hFF98], a
	ld de, $0003
	ld a, $03
	call Call_1124
	ld a, [wC265]
	sub $10
	ld [wC265], a
	ret nc
	ld a, $20
	ld [wC269], a
	ld hl, wC1D3
	inc [hl]
	ret
Jump_03_4f3d:
	ld a, [wC265]
	ldh [hFF97], a
	ld a, [wC267]
	ldh [hFF98], a
	call Call_03_6ca0
	jr c, Jump_03_4f54
	ld de, $0003
	ld a, $03
	call Call_1124
Jump_03_4f54:
	ld a, $06
	ldh [rSVBK], a
	ld a, [wC266]
	and $0f
	ld d, a
	ld e, $00
	ld hl, wD000
	add hl, de
	ld d, $00
	ld a, [wC267]
	and $f0
	ld e, a
	add hl, de
	ld a, [wC265]
	and $f0
	swap a
	ld e, a
	add hl, de
	ld [hl], $03
	xor a
	ldh [rSVBK], a
	ld a, [wC265]
	sub $10
	ld [wC265], a
	ld a, [wC266]
	sbc a, $00
	ld [wC266], a
	ld e, $0d
	ld a, [wC162]
	cp $3d
	jr z, Jump_03_4f96
	ld e, $0c
Jump_03_4f96:
	ld hl, wC26A
	inc [hl]
	ld a, [hl]
	cp e
	ret c
	xor a
	ld [hl], a
	ld a, $20
	ld [wC269], a
	ld hl, wC1D3
	inc [hl]
	ret
Jump_03_4fa9:
	ld hl, wC269
	dec [hl]
	ld a, [hl]
	and a
	jr nz, Jump_03_4fe7
	ld de, $0000
Jump_03_4fb4:
	ld hl, wD000
	add hl, de
	ld a, [hl]
	and a
	jr z, Jump_03_4fc5
	ld hl, wD00F
	add hl, de
	ld a, [hl]
	cp $1a
	jr z, Jump_03_4fcb
Jump_03_4fc5:
	inc e
	ld a, e
	cp $0f
	jr nz, Jump_03_4fb4
Jump_03_4fcb:
	ld hl, wD186
	add hl, de
	ld [hl], $01
	ld hl, wD069
	add hl, de
	xor a
	ld [hl], a
	ld hl, wD05A
	add hl, de
	ld [hl], a
	ld [wC268], a
	ld a, $4a
	ldh [hFFF2], a
	ld hl, wC1D3
	inc [hl]
Jump_03_4fe7:
	ret
Data_03_4fe8:
	db $95, $95, $95, $b5, $95, $95, $d5, $35, $96, $96, $96, $b6, $96, $96, $d6, $36
Data_03_4ff8:
	db $95, $95, $b5, $d5, $d5, $d5, $f5, $95
Jump_03_5000:
	ld de, $0000
Jump_03_5003:
	ld hl, wD000
	add hl, de
	ld a, [hl]
	and a
	jr z, Jump_03_5014
	ld hl, wD00F
	add hl, de
	ld a, [hl]
	cp $1a
	jr z, Jump_03_5070
Jump_03_5014:
	inc e
	ld a, e
	cp $0f
	jr nz, Jump_03_5003
	ld hl, wC1D3
	inc [hl]
	ld a, [wC1A8]
	cp $02
	jr z, Jump_03_502b
	cp $07
	jr z, Jump_03_5030
	jr Jump_03_5039
Jump_03_502b:
	ld a, $01
	ld [wC0C3], a
Jump_03_5030:
	xor a
	ld [wC168], a
	ld a, $25
	ldh [hGameState], a
	ret
Jump_03_5039:
	ld a, $6b
	ld [wDE68], a
	ld hl, Data_03_4fe8
	ld a, [wC160]
	and a
	jr z, Jump_03_504a
	ld hl, Data_03_4ff8
Jump_03_504a:
	ld a, [wC163]
	srl a
	srl a
	ld e, a
	ld d, $00
	add hl, de
	ld a, [wC283]
	and a
	jr z, Jump_03_505f
	ld de, $0008
	add hl, de
Jump_03_505f:
	ld a, [hl]
	ld e, a
	and $0f
	swap a
	ld [wC265], a
	ld a, e
	and $f0
	swap a
	ld [wC267], a
Jump_03_5070:
	ret
Jump_03_5071:
	ld a, $01
	ld [wC264], a
	ld a, $10
	ld [wC25E], a
	call Call_03_5680
	call Call_03_61df
	call Call_03_650f
	call Call_03_5a14
	ld hl, wC267
	ldh a, [hFFA8]
	cp [hl]
	jr nz, Jump_03_50a4
	ld hl, wC265
	ldh a, [hFFA7]
	cp [hl]
	jr c, Jump_03_50a4
	ld hl, wC1D3
	inc [hl]
	ld a, $10
	ld [wC269], a
	xor a
	ld [wC1C2], a
Jump_03_50a4:
	ld a, [wC161]
	dec a
	ld hl, hFFB9
	cp [hl]
	jr nz, Jump_03_50c2
	ldh a, [hFFB8]
	cp $04
	jr c, Jump_03_50c2
	xor a
	ld [wC1D6], a
	ld a, $04
	ldh [hFFB8], a
	ld a, [wC161]
	dec a
	ldh [hFFB9], a
Jump_03_50c2:
	ret
Jump_03_50c3:
	ld a, [wC161]
	dec a
	ld hl, hFFB9
	cp [hl]
	jr nz, Jump_03_50d3
	ldh a, [hFFB8]
	cp $04
	jr nc, Jump_03_50d9
Jump_03_50d3:
	ld a, $02
	ld [wC1D6], a
	ret
Jump_03_50d9:
	ld a, $04
	ldh [hFFB8], a
	ld a, [wC161]
	dec a
	ldh [hFFB9], a
	ld hl, wC269
	dec [hl]
	ld a, [hl]
	and a
	ret nz
	ld [hl], $20
	xor a
	ld [wC265], a
	ld hl, wC1D3
	inc [hl]
	ld a, [wC283]
	and a
	jr z, Jump_03_5102
	ld [hl], $07
	ld a, $30
	ld [wC1D1], a
	ret
Jump_03_5102:
	ld a, [wC163]
	srl a
	srl a
	cp $07
	jr z, Jump_03_5124
	call Call_03_540b
	ld a, [wC160]
	and a
	jr nz, Jump_03_5120
	call Call_03_4d36
	ld a, $03
	rst $10
	dwb Call_07_57ef
	ret
Jump_03_5120:
	call Call_03_4d41
	ret
Jump_03_5124:
	ld a, [wC163]
	push af
	ld a, [wC166]
	push af
	call Call_03_540b
	call Call_03_5513
	call Call_03_5457
	pop af
	ld [wC166], a
	pop af
	ld [wC163], a
	ret
	db $9a, $23, $10, $00, $ed, $00, $e1, $00, $da, $00, $e7, $00, $e4, $00, $f4, $00
	db $f2, $00, $e8, $00, $ee, $00, $fc, $00, $e5, $00, $ee, $00, $e2, $00, $e0, $00
	db $e2, $00, $fb, $00, $9a, $23, $10, $00, $ed, $00, $e1, $00, $da, $00, $e7, $00
	db $e4, $00, $f4, $00, $f2, $00, $e8, $00, $ee, $00, $fc, $00, $e5, $00, $ee, $00
	db $e2, $00, $e0, $00, $e2, $00, $fb, $00, $9a, $23, $10, $00, $ed, $00, $e1, $00
	db $da, $00, $e7, $00, $e4, $00, $f4, $00, $f2, $00, $e8, $00, $ee, $00, $fc, $00
	db $e6, $00, $da, $00, $eb, $00, $e2, $00, $e8, $00, $fb, $00, $9a, $81, $13, $00
	db $db, $00, $ee, $00, $ed, $00, $f4, $00, $e8, $00, $ee, $00, $eb, $00, $f4, $00
	db $e9, $00, $eb, $00, $e2, $00, $e7, $00, $dc, $00, $de, $00, $ec, $00, $ec, $00
	db $f4, $00, $e2, $00, $ec, $00, $9a, $c1, $12, $00, $e2, $00, $e7, $00, $f4, $00
	db $da, $00, $e7, $00, $e8, $00, $ed, $00, $e1, $00, $de, $00, $eb, $00, $f4, $00
	db $dc, $00, $da, $00, $ec, $00, $ed, $00, $e5, $00, $de, $00, $fb, $00, $9a, $24
	db $0e, $00, $f0, $00, $e8, $00, $f0, $00, $fb, $00, $f4, $00, $f2, $00, $e8, $00
	db $ee, $00, $f4, $00, $da, $00, $eb, $00, $de, $00, $f4, $00, $da, $00, $9a, $84
	db $0d, $00, $ec, $00, $ee, $00, $e9, $00, $de, $00, $eb, $00, $f4, $00, $e9, $00
	db $e5, $00, $da, $00, $f2, $00, $de, $00, $eb, $00, $fb, $00, $9a, $e3, $10, $00
	db $dc, $00, $e8, $00, $e7, $00, $e0, $00, $eb, $00, $da, $00, $ed, $00, $ee, $00
	db $e5, $00, $da, $00, $ed, $00, $e2, $00, $e8, $00, $e7, $00, $ec, $00, $fb, $00
	db $9a, $23, $10, $00, $ed, $00, $e1, $00, $da, $00, $e7, $00, $e4, $00, $f4, $00
	db $f2, $00, $e8, $00, $ee, $00, $fc, $00, $e6, $00, $da, $00, $eb, $00, $e2, $00
	db $e8, $00, $fb, $00, $9a, $81, $13, $00, $f2, $00, $e8, $00, $ee, $00, $eb, $00
	db $f4, $00, $ea, $00, $ee, $00, $de, $00, $ec, $00, $ed, $00, $f4, $00, $e2, $00
	db $ec, $00, $f4, $00, $e8, $00, $ef, $00, $de, $00, $eb, $00, $ce, $00, $9a, $c3
	db $0e, $00, $f0, $00, $de, $00, $f4, $00, $e9, $00, $eb, $00, $de, $00, $ec, $00
	db $de, $00, $e7, $00, $ed, $00, $f4, $00, $f2, $00, $e8, $00, $ee, $9b, $02, $11
	db $00, $f0, $00, $e2, $00, $ed, $00, $e1, $00, $f4, $00, $da, $00, $f4, $00, $e7
	db $00, $de, $00, $f0, $00, $f4, $00, $ea, $00, $ee, $00, $de, $00, $ec, $00, $ed
	db $00, $ce, $00
Data_03_52f1:
	db $3e, $51, $62, $51, $86, $51, $86, $51, $aa, $51, $d4, $51, $fc, $51, $1c, $52
	db $3a, $52, $5e, $52, $82, $52, $ac, $52, $3e, $51, $aa, $51, $d4, $51, $62, $51
	db $82, $52, $ac, $52
Data_03_5315:
	db $24, $00, $24, $00, $00, $00, $24, $00, $2a, $00, $28, $00, $20, $00, $1e, $00
	db $24, $00, $24, $00, $2a, $00, $45, $00, $24, $00, $2a, $00, $28, $00, $24, $00
	db $2a, $00, $45, $00
Data_03_5339:
	db $06, $06, $06, $06, $06, $06, $06, $12, $18, $18, $18, $18, $18, $18, $18, $1e
Jump_03_5349:
	ld hl, wC269
	dec [hl]
	ld a, [hl]
	and a
	jr z, Jump_03_5352
	ret
Jump_03_5352:
	ld [hl], $50
	ld a, [wC163]
	srl a
	srl a
	ld e, a
	ld d, $00
	ld a, [wC383]
	and a
	jr z, Jump_03_5368
	ld a, e
	add a, $08
	ld e, a
Jump_03_5368:
	ld hl, Data_03_5339
	add hl, de
	ld e, [hl]
	ld a, e
	cp $12
	jr z, Jump_03_5376
	cp $1e
	jr nz, Jump_03_5384
Jump_03_5376:
	ld a, [wC160]
	and a
	jr nz, Jump_03_5382
	ld a, [wC166]
	and a
	jr z, Jump_03_5384
Jump_03_5382:
	ld e, $0c
Jump_03_5384:
	ld a, [wC265]
	sla a
	ld l, a
	ld h, $00
	add hl, de
	ld e, l
	ld hl, Data_03_5315
	add hl, de
	ld c, [hl]
	ld hl, Data_03_52f1
	add hl, de
	ld e, [hl]
	inc hl
	ld d, [hl]
	ld h, d
	ld l, e
	ld de, $0000
Jump_03_539f:
	ld a, [hli]
	push hl
	ld hl, wDF01
	add hl, de
	ld [hl], a
	pop hl
	inc e
	ld a, e
	cp c
	jr nz, Jump_03_539f
	ld a, [wC265]
	inc a
	ld [wC265], a
	cp $03
	jr nz, Jump_03_53ce
	ld hl, wC1D3
	ld [hl], $08
	ld a, [wC163]
	srl a
	srl a
	cp $07
	jr nz, Jump_03_53c9
	ld [hl], $09
Jump_03_53c9:
	ld a, $f0
	ld [wC269], a
Jump_03_53ce:
	ret
Jump_03_53cf:
	call Call_03_4c07
	jr c, Jump_03_53e5
	and a
	jr z, Jump_03_53e2
	push hl
	ld a, $f0
	ld [wC269], a
	ld hl, wC1D3
	inc [hl]
	pop hl
Jump_03_53e2:
	jp Jump_03_4bfa
Jump_03_53e5:
	ret
Jump_03_53e6:
	ld hl, wC269
	dec [hl]
	ld a, [hl]
	and a
	ret nz
	xor a
	ld [wC28E], a
	ld [wC1EF], a
	ld [wC182], a
	ld [wC20B], a
	ld [wC20C], a
	ld a, [wC283]
	and a
	jr z, Jump_03_5408
	ld a, $20
	ldh [hGameState], a
	ret
Jump_03_5408:
	jp Jump_03_4cf4

Call_03_540b:
	ld hl, wC269
	ld a, [hl]
	cp $00
	jr z, Jump_03_541e
	cp $80
	jr nz, Jump_03_541c
	ld a, $6a
	ld [wDE68], a
Jump_03_541c:
	dec [hl]
	ret
Jump_03_541e:
	xor a
	ld [wC265], a
	ld [wC269], a
	ld hl, wC1D3
	inc [hl]
Jump_03_5429:
	ret
Jump_03_542a:
	ldh a, [hJoypadPressed]
	and $03
	ret z
	ld a, [wC283]
	and a
	jr nz, Jump_03_5438
	call Call_03_4d26
Jump_03_5438:
	xor a
	ldh [hFFB6], a
	ld [wC168], a
	ld a, $20
	ld [wC1AD], a
	ld a, $3a
	ldh [hGameState], a
	ld a, [wC283]
	and a
	ret nz
	xor a
	ld [wC1F2], a
	ld [wC1EF], a
	ld [wC182], a
	ret

Call_03_5457:
	ld hl, wC169
	set 0, [hl]
	ld hl, wC362
	ld a, [wC163]
	ld [hl], a
	ld a, [wC166]
	and a
	jr z, Jump_03_547b
	ld a, [wC169]
	or $03
	ld [wC169], a
	set 7, [hl]
	ld a, [wC429]
	or $10
	ld [wC429], a
Jump_03_547b:
	call Call_03_4d18
	ld a, [wC160]
	and a
	jr z, Jump_03_5494
	ld a, [wC429]
	or $08
	ld [wC429], a
	ld a, $03
	rst $10
	dwb Call_09_4736
	jr Jump_03_54e0
Jump_03_5494:
	ld a, [wC429]
	or $40
	ld [wC429], a
	ld a, [wC42A]
	or $40
	ld [wC42A], a
	ld a, [wC17C]
	and a
	jr nz, Jump_03_54ba
	ld a, [wC17B]
	cp $27
	jr c, Jump_03_54e0
	jr nz, Jump_03_54ba
	ld a, [wC17A]
	cp $10
	jr c, Jump_03_54e0
Jump_03_54ba:
	ld a, [wC192]
	or $02
	ld [wC192], a
	ld a, [wC17C]
	and a
	jr nz, Jump_03_54d8
	ld a, [wC17B]
	cp $75
	jr c, Jump_03_54e0
	jr nz, Jump_03_54d8
	ld a, [wC17A]
	cp $30
	jr c, Jump_03_54e0
Jump_03_54d8:
	ld a, [wC192]
	or $01
	ld [wC192], a
Jump_03_54e0:
	ld hl, wC17A
	ld a, [hli]
	ldh [hFFA1], a
	ld a, [hli]
	ldh [hFFA2], a
	ld a, [hl]
	ldh [hFFA3], a
	xor a
	ld [hld], a
	ld [hld], a
	ld [hl], a
	ld a, $03
	rst $10
	dwb Call_07_57ef
	ld a, [wC160]
	and a
	jr z, Jump_03_5500
	xor a
	ld [wC166], a
Jump_03_5500:
	ld a, $03
	rst $10
	dwb Call_07_5584
	ld hl, wC17A
	ldh a, [hFFA1]
	ld [hli], a
	ldh a, [hFFA2]
	ld [hli], a
	ldh a, [hFFA3]
	ld [hl], a
	ret

Call_03_5513:
	ld a, [wC160]
	and a
	jr nz, Jump_03_5527
	ld a, [wC166]
	and a
	jr nz, Jump_03_5523
	ld a, $02
	jr Jump_03_5529
Jump_03_5523:
	ld a, $04
	jr Jump_03_5529
Jump_03_5527:
	ld a, $05
Jump_03_5529:
	ld [wC1B0], a
	ret
Data_03_552d:
	db $80, $09, $80, $09, $80, $09, $80, $09, $80, $0a
Data_03_5537:
	db $00, $0a, $00, $0a, $00, $0a, $00, $0a, $c0, $09
Data_03_5541:
	db $c0, $c0, $c0, $c0, $bc
Data_03_5546:
	db $42, $4c

Call_03_5548:
	ld a, [wC26B]
	and a
	jr nz, Jump_03_5555
	ld a, [wC1D8]
	and a
	jp z, Jump_03_55e6
Jump_03_5555:
	ld a, [wC1C8]
	and $01
	jp z, Jump_03_55e6
	ld a, [wC1DD]
	and a
	jr z, Jump_03_556a
	ld a, [wC1C2]
	cp $0b
	jr z, Jump_03_556f
Jump_03_556a:
	ld a, $04
	ld [wC1C2], a
Jump_03_556f:
	ld a, $01
	ld [wC1C1], a
	xor a
	ldh [hFFAE], a
	ld [wC200], a
	ldh a, [hFFA9]
	ld [wC201], a
	ldh a, [hFFAA]
	ld [wC202], a
	ld a, $20
	ld [wC1C7], a
	ldh a, [hFFAB]
	ld [wC1F0], a
	bit 7, a
	jr z, Jump_03_5594
	cpl
	inc a
Jump_03_5594:
	ld [wC1FF], a
	ld a, [wC1C5]
	ld e, a
	ld d, $00
	ld hl, Data_03_5546
	add hl, de
	ld a, [hl]
	ldh [hFFF2], a
	ld de, $0000
	ldh a, [hFFAB]
	bit 7, a
	jr z, Jump_03_55af
	cpl
	inc a
Jump_03_55af:
	cp $09
	jr c, Jump_03_55c3
	inc e
	cp $10
	jr c, Jump_03_55c3
	inc e
	cp $19
	jr c, Jump_03_55c3
	inc e
	cp $1c
	jr c, Jump_03_55c3
	inc e
Jump_03_55c3:
	sla e
	ld hl, Data_03_552d
	add hl, de
	ld a, [hli]
	ld [wC203], a
	ld a, [hl]
	ld [wC204], a
	ld hl, Data_03_5537
	add hl, de
	ld a, [hli]
	ld [wC205], a
	ld a, [hl]
	ld [wC206], a
	srl e
	ld hl, Data_03_5541
	add hl, de
	ld a, [hl]
	ldh [hFFAC], a
Jump_03_55e6:
	ret

Call_03_55e7:
	ld hl, hFFAC
	ldh a, [hFFAA]
	and a
	jr nz, Jump_03_55fe
	ldh a, [hFFA9]
	cp $2c
	jr nc, Jump_03_55fe
	ld a, [hl]
	bit 7, a
	jr z, Jump_03_55fe
	cp $f0
	jr c, Jump_03_5614
Jump_03_55fe:
	ld a, [wC1C8]
	and $01
	jp z, Jump_03_5614
	ld a, $44
	ldh [hFFF2], a
	ld [hl], $ec
	ld a, [wC1F6]
	and a
	jr z, Jump_03_5614
	ld [hl], $e0
Jump_03_5614:
	ret

Call_03_5615:
	ld a, [wC1CE]
	and a
	jr z, Jump_03_5641
	ld a, [wC1DD]
	and a
	jr nz, Jump_03_5641
	ld a, [wC1C8]
	and $02
	jp z, Jump_03_5641
	ld a, [wC1A8]
	cp $02
	jr z, Jump_03_5642
	ld a, $03
	rst $10
	dwb Call_02_4007
	ldh a, [hFFF2]
	cp $48
	jr nz, Jump_03_5641
	ld a, $08
	ld [wC1F7], a
Jump_03_5641:
	ret
Jump_03_5642:
	ld de, $0000
Jump_03_5645:
	ld hl, wD000
	add hl, de
	ld a, [hl]
	and a
	jr z, Jump_03_5661
	ld hl, wD00F
	add hl, de
	ld a, [hl]
	cp $0d
	jr nz, Jump_03_5661
	ld a, [wC366]
	ld hl, wD10E
	add hl, de
	cp [hl]
	jr nz, Jump_03_5661
	ret
Jump_03_5661:
	inc de
	ld a, e
	cp $0f
	jr nz, Jump_03_5645
	ld a, $03
	rst $10
	dwb Call_02_4030
	ldh a, [hFFF2]
	cp $48
	ret nz
	ld hl, wD10E
	add hl, de
	ld a, [wC366]
	ld [hl], a
	ld a, $08
	ld [wC1F7], a
	ret

Call_03_5680:
	ld a, [wC25E]
	and $30
	jp z, Jump_03_5699
	ld a, [wC1DD]
	and a
	jr nz, Jump_03_5699
	ld a, [wC25E]
	and $30
	call Call_03_577e
	jp Jump_03_56a8
Jump_03_5699:
	ld a, [wC26B]
	and a
	jr nz, Jump_03_56a5
	ld a, [wC1D8]
	and a
	jr z, Jump_03_56a8
Jump_03_56a5:
	call Call_03_596c
Jump_03_56a8:
	call Call_03_59b4
	ld a, [wC200]
	add a, $aa
	ld [wC200], a
	ld a, $08
	ld hl, hFFAC
	adc a, [hl]
	bit 7, a
	jr nz, Jump_03_56c4
	cp $40
	jp c, Jump_03_56c4
	ld a, $40
Jump_03_56c4:
	ldh [hFFAC], a
	call Call_03_59e4
	ret

Call_03_56ca:
	ld hl, wC25E
	ld a, [hl]
	and $30
	jp z, Jump_03_56e1
	ld a, [wC1DD]
	and a
	jr z, Jump_03_56e9
	ld a, [wC1D8]
	and a
	jr nz, Jump_03_56fa
	jr Jump_03_56e9
Jump_03_56e1:
	ld a, [wC1D8]
	and a
	jr nz, Jump_03_56fa
	jr Jump_03_56fd
Jump_03_56e9:
	ld a, [hl]
	push af
	and $fd
	ld [hl], a
	and $30
	call Call_03_577e
	pop af
	ld [wC25E], a
	jp Jump_03_56fd
Jump_03_56fa:
	call Call_03_596c
Jump_03_56fd:
	ld hl, wC1F5
	ldh a, [hFFAB]
	push af
	add a, [hl]
	ldh [hFFAB], a
	call Call_03_59b4
	pop af
	ldh [hFFAB], a
	ld e, $28
	ldh a, [hFFAB]
	bit 7, a
	jr z, Jump_03_5716
	cpl
	inc a
Jump_03_5716:
	cp $08
	jr nc, Jump_03_571c
	ld e, $30
Jump_03_571c:
	ld bc, $0080
	ld a, [wC1F6]
	and a
	jr z, Jump_03_5728
	ld bc, $0180
Jump_03_5728:
	ld a, [wC200]
	add a, c
	ld [wC200], a
	ldh a, [hFFAC]
	adc a, b
	bit 7, a
	jr nz, Jump_03_573a
	cp e
	jr c, Jump_03_573a
	ld a, e
Jump_03_573a:
	ldh [hFFAC], a
	ldh a, [hFFAC]
	push af
	ld hl, wC1F6
	add a, [hl]
	ldh [hFFAC], a
	call Call_03_59e4
	pop af
	ldh [hFFAC], a
	ret

Call_03_574c:
	ld hl, wC1FE
	ld a, [hl]
	and a
	ret nz
	dec [hl]
	ret
Data_03_5754:
	db $e8, $18, $d8, $28, $f0, $10, $f4, $0c
Data_03_575c:
	db $e0, $20, $d0, $30, $f0, $10, $f4, $0c
Data_03_5764:
	db $34, $01, $98, $00, $d0, $00, $c0, $01
Data_03_576c:
	db $40, $01, $98, $00, $d0, $00, $c0, $01
Data_03_5774:
	db $e4, $00, $98, $00, $d0, $00, $10, $01
Data_03_577c:
	db $20, $10

Call_03_577e:
	push bc
	push af
	ld e, a
	ld d, $00
	call Call_03_5944
	jr c, Jump_03_57c2
	ld a, [wC1FF]
	and a
	jr z, Jump_03_57c2
	ld a, [wC207]
	and a
	jr z, Jump_03_57c2
	xor a
	ld [wC207], a
	ld c, $00
	ldh a, [hFFC2]
	and $0f
	cp $02
	jr z, Jump_03_57b0
	ldh a, [hFFAB]
	bit 7, a
	jr z, Jump_03_57aa
	cpl
	inc a
Jump_03_57aa:
	cp $19
	jr c, Jump_03_57b0
	ld c, $08
Jump_03_57b0:
	ld a, [wC25E]
	and $30
	jr z, Jump_03_57c2
	and $10
	jr nz, Jump_03_57bf
	ld a, c
	cpl
	inc a
	ld c, a
Jump_03_57bf:
	ld a, c
	ldh [hFFAB], a
Jump_03_57c2:
	call Call_03_5944
	jr nc, Jump_03_5809
	ld a, [wC25E]
	and $30
	jr nz, Jump_03_57d1
Jump_03_57ce:
	pop af
	pop bc
	ret
Jump_03_57d1:
	call Call_03_592b
	jr c, Jump_03_5800
	ld e, $20
	ldh a, [hFFAB]
	cp $00
	jr z, Jump_03_5800
	bit 7, a
	jr nz, Jump_03_57e4
	ld e, $10
Jump_03_57e4:
	ld a, [wC25E]
	and $30
	cp e
	jr nz, Jump_03_5800
	ld a, [wC1FF]
	and a
	jr z, Jump_03_5809
	ldh a, [hFFAB]
	bit 7, a
	jr z, Jump_03_57fa
	cpl
	inc a
Jump_03_57fa:
	cp $19
	jr nc, Jump_03_57ce
	jr Jump_03_5809
Jump_03_5800:
	ld a, d
	ld d, $00
	ld e, a
	ld hl, Data_03_576c
	jr Jump_03_586d
Jump_03_5809:
	ldh a, [hFFAB]
	bit 7, a
	jr z, Jump_03_5811
	cpl
	inc a
Jump_03_5811:
	ldh [hFFA5], a
	ld a, [wC1C1]
	cp $00
	jr z, Jump_03_5822
	ldh a, [hFFA5]
	cp $19
	jr nc, Jump_03_585b
	jr Jump_03_584f
Jump_03_5822:
	ldh a, [hFFC2]
	and $0f
	cp $02
	jr z, Jump_03_584f
	ld c, $20
	ldh a, [hFFAB]
	bit 7, a
	jr nz, Jump_03_5834
	ld c, $10
Jump_03_5834:
	ld a, e
	cp c
	jr nz, Jump_03_584f
	ld a, [wC25E]
	bit 1, a
	jp nz, Jump_03_5848
	ld a, [wC1FE]
	and a
	jr nz, Jump_03_585b
	jr Jump_03_584f
Jump_03_5848:
	ld a, $0a
	ld [wC1FE], a
	jr Jump_03_585b
Jump_03_584f:
	inc d
	inc d
	ld a, [wC1FF]
	and a
	jr nz, Jump_03_5859
	ld d, $04
Jump_03_5859:
	inc d
	inc d
Jump_03_585b:
	ld a, d
	ld d, $00
	ld e, a
	ld hl, Data_03_5764
	ldh a, [hFFC2]
	and $0f
	cp $02
	jr nz, Jump_03_586d
	ld hl, Data_03_5774
Jump_03_586d:
	add hl, de
	ld a, [hli]
	ldh [hFFA6], a
	ld a, [hl]
	ldh [hFFA4], a
	pop af
	pop bc
	ld de, $0000
	and $10
	jp z, Jump_03_587f
	inc e
Jump_03_587f:
	ldh a, [hFFC2]
	and $0f
	cp $02
	jr nz, Jump_03_5895
	ld a, [wC1D8]
	and a
	jr z, Jump_03_58bf
	ld a, e
	and $01
	or $04
	ld e, a
	jr Jump_03_58bf
Jump_03_5895:
	ld a, [wC1C1]
	cp $16
	jr z, Jump_03_58b2
	cp $0f
	jr z, Jump_03_58b2
	cp $01
	jr z, Jump_03_58b2
	cp $13
	jr z, Jump_03_58b2
	ld a, [wC25E]
	bit 1, a
	jp z, Jump_03_58b2
	inc e
	inc e
Jump_03_58b2:
	ld a, [wC1C1]
	cp $10
	jr nz, Jump_03_58bf
	ld a, e
	and $01
	or $06
	ld e, a
Jump_03_58bf:
	ld a, [wC1A8]
	cp $02
	jr nz, Jump_03_58d5
	ld hl, wC1DB
	ld a, [wC1DA]
	or [hl]
	and a
	jr z, Jump_03_58d5
	ld hl, Data_03_575c
	jr Jump_03_58d8
Jump_03_58d5:
	ld hl, Data_03_5754
Jump_03_58d8:
	add hl, de
	ldh a, [hFFA6]
	ld e, a
	ldh a, [hFFA4]
	ld d, a
	ld a, [wC25E]
	and $10
	jp z, Jump_03_5907
	ld a, [wC1FD]
	add a, e
	ld [wC1FD], a
	ldh a, [hFFAB]
	ldh [hFFA4], a
	adc a, d
	ldh [hFFAB], a
	bit 7, a
	ret nz
	cp [hl]
	ret c
	sub [hl]
	cp $03
	jp c, Jump_03_5927
	ldh a, [hFFA4]
	ldh [hFFAB], a
	jp Call_03_596c
Jump_03_5907:
	ld a, [wC1FD]
	sub e
	ld [wC1FD], a
	ldh a, [hFFAB]
	ldh [hFFA4], a
	sbc a, d
	ldh [hFFAB], a
	bit 7, a
	ret z
	cp [hl]
	ret nc
	sub [hl]
	cp $03
	jp c, Jump_03_5927
	ldh a, [hFFA4]
	ldh [hFFAB], a
	jp Call_03_596c
Jump_03_5927:
	ld a, [hl]
	ldh [hFFAB], a
	ret

Call_03_592b:
	ld a, [wC1C3]
	srl a
	ld c, a
	ld b, $00
	ld hl, Data_03_577c
	add hl, bc
	ld a, [wC25E]
	and $30
	cp [hl]
	jr nz, Jump_03_5942
	scf
	ccf
	ret
Jump_03_5942:
	scf
	ret

Call_03_5944:
	ld a, [wC1C1]
	cp $01
	jr z, Jump_03_5966
	cp $13
	jr z, Jump_03_5966
	ldh a, [hFFC2]
	and $0f
	cp $02
	jr z, Jump_03_5963
	ld a, [wC26B]
	and a
	jr nz, Jump_03_5963
	ld a, [wC1D8]
	and a
	jr z, Jump_03_5966
Jump_03_5963:
	scf
	ccf
	ret
Jump_03_5966:
	scf
	ret
Data_03_5968:
	db $20, $01, $00, $01

Call_03_596c:
	push hl
	push de
	ld de, $0000
	ld a, [wC1DD]
	and a
	jr z, Jump_03_5979
	inc e
	inc e
Jump_03_5979:
	ld hl, Data_03_5968
	add hl, de
	ld c, [hl]
	inc hl
	ld b, [hl]
	ldh a, [hFFAB]
	and a
	jr z, Jump_03_59b1
	bit 7, a
	jr nz, Jump_03_599d
	ld a, [wC1FD]
	sub c
	ld [wC1FD], a
	ldh a, [hFFAB]
	sbc a, b
	bit 7, a
	jr z, Jump_03_59af
	xor a
	ld [wC1FD], a
	jr Jump_03_59af
Jump_03_599d:
	ld a, [wC1FD]
	add a, c
	ld [wC1FD], a
	ldh a, [hFFAB]
	adc a, b
	bit 7, a
	jr nz, Jump_03_59af
	xor a
	ld [wC1FD], a
Jump_03_59af:
	ldh [hFFAB], a
Jump_03_59b1:
	pop de
	pop hl
	ret

Call_03_59b4:
	ldh a, [hFFAB]
	and a
	ret z
	ldh a, [hFFAB]
	swap a
	and $f0
	ld hl, hFFAD
	add a, [hl]
	ld [hl], a
	push af
	ld e, $00
	ldh a, [hFFAB]
	swap a
	and $0f
	bit 3, a
	jp z, Jump_03_59d4
	or $f0
	dec e
Jump_03_59d4:
	ld hl, hFFA7
	ldh [hFF97], a
	pop af
	ldh a, [hFF97]
	adc a, [hl]
	ld [hl], a
	ldh a, [hFFA8]
	adc a, e
	ldh [hFFA8], a
	ret

Call_03_59e4:
	ldh a, [hFFAC]
	and a
	ret z
	ldh a, [hFFAC]
	swap a
	and $f0
	ld hl, hFFAE
	add a, [hl]
	ld [hl], a
	push af
	ld e, $00
	ldh a, [hFFAC]
	swap a
	and $0f
	bit 3, a
	jp z, Jump_03_5a04
	or $f0
	dec e
Jump_03_5a04:
	ld hl, hFFA9
	ldh [hFF97], a
	pop af
	ldh a, [hFF97]
	adc a, [hl]
	ld [hl], a
	ldh a, [hFFAA]
	adc a, e
	ldh [hFFAA], a
	ret

Call_03_5a14:
	ldh a, [hFFA7]
	ld hl, wC1CA
	sub [hl]
	ld [wC1D6], a
	ldh a, [hFFA9]
	ld hl, wC1CC
	sub [hl]
	ld [wC1D7], a
	ret
Data_03_5a27:
	db $40, $40, $40, $40, $40, $40, $40, $40, $40, $40
Data_03_5a31:
	db $60, $40, $30
Data_03_5a34:
	db $58, $58, $48, $48, $58, $58, $48, $48

Call_03_5a3c:
	ldh a, [hGameState]
	cp $3b
	jp z, Jump_03_5b6f
	cp $3c
	jp z, Jump_03_5b6f
	cp $3d
	jp z, Jump_03_5b6f
	cp $3e
	jp z, Jump_03_5b6f
	ld a, [wC366]
	and a
	jp nz, Jump_03_5b12
	ld a, [wC1C1]
	cp $03
	jp z, Jump_03_5b6f
	cp $04
	jp z, Jump_03_5b6f
	ld a, [wC26B]
	and a
	jr nz, Jump_03_5a7f
	ld a, [wC1D8]
	and a
	jr nz, Jump_03_5a7f
	xor a
	ld [wC25F], a
	ld [wC262], a
	ld [wC261], a
	ld [wC263], a
Jump_03_5a7f:
	ld a, [wC25F]
	and a
	jp nz, Jump_03_5b12
	ld a, [wC26B]
	and a
	jr nz, Jump_03_5a93
	ld a, [wC1D8]
	and a
	jp z, Jump_03_5b12
Jump_03_5a93:
	ld hl, hFFBA
	ldh a, [hFFA9]
	sub [hl]
	ldh [hFF97], a
	ld hl, hFFBB
	ldh a, [hFFAA]
	sbc a, [hl]
	ldh [hFF98], a
	ldh a, [hJoypadPressed]
	bit 7, a
	jr z, Jump_03_5ada
	call Call_03_5f73
	jr c, Jump_03_5ada
	ldh a, [hFF98]
	and a
	jr nz, Jump_03_5b12
	ld a, $01
	ld [wC25F], a
	ld [wC1FA], a
	ldh a, [hFFC2]
	and $0f
	cp $02
	jr nz, Jump_03_5ac7
	xor a
	ld [wC1FA], a
Jump_03_5ac7:
	ld a, [wC1C1]
	cp $0b
	jr z, Jump_03_5b12
	ldh a, [hFFBA]
	cp $70
	jr z, Jump_03_5b12
	ld a, $77
	ldh [hFFF2], a
	jr Jump_03_5b12
Jump_03_5ada:
	ldh a, [hJoypadPressed]
	bit 6, a
	jr z, Jump_03_5b12
	call Call_03_5f73
	jr c, Jump_03_5b12
	xor a
	ld [wC1FA], a
	ldh a, [hFF98]
	and a
	jr z, Jump_03_5af6
	ldh a, [hFF97]
	cp $b0
	jr c, Jump_03_5b12
	jr Jump_03_5afc
Jump_03_5af6:
	ldh a, [hFF97]
	cp $70
	jr nc, Jump_03_5b12
Jump_03_5afc:
	ldh a, [hFFBA]
	cp $38
	jr z, Jump_03_5b12
	ld a, [wC1C1]
	cp $0b
	jr z, Jump_03_5b12
	ld a, $02
	ld [wC25F], a
	ld a, $77
	ldh [hFFF2], a
Jump_03_5b12:
	ldh a, [hJoypadPressed]
	and $04
	jr z, Jump_03_5b6f
	ld a, [wC1A8]
	cp $02
	jr z, Jump_03_5b6b
	cp $07
	jr z, Jump_03_5b6b
	call Call_03_5f73
	jr c, Jump_03_5b6f
	ld a, [wC1E7]
	and a
	jr nz, Jump_03_5b6f
	ld a, [wC1E8]
	and a
	jr z, Jump_03_5b43
	xor a
	ld [wC1E8], a
	ld a, $02
	ld [wC1E7], a
	ld a, $77
	ldh [hFFF2], a
	jr Jump_03_5b6f
Jump_03_5b43:
	ld hl, hFFB8
	ldh a, [hFFB9]
	or [hl]
	jr z, Jump_03_5b6b
	ld hl, hFFB8
	ldh a, [hFFA7]
	sub [hl]
	bit 7, a
	jr nz, Jump_03_5b6b
	cp $04
	jr c, Jump_03_5b6b
	ld a, $01
	ld [wC1E7], a
	ld [wC1E8], a
	dec a
	ld [wC1E9], a
	ld a, $77
	ldh [hFFF2], a
	jr Jump_03_5b6f
Jump_03_5b6b:
	ld a, $30
	ldh [hFFF3], a
Jump_03_5b6f:
	call Call_03_5f5d
	ld a, [wC1D6]
	ld b, a
	ld a, [wC1C1]
	cp $03
	jp z, Jump_03_5b89
	cp $04
	jp z, Jump_03_5b89
	call Call_03_6130
	call Call_03_5f8c
Jump_03_5b89:
	ld a, [wC1E8]
	and a
	jp nz, Jump_03_5c70
	ld hl, hFFA8
	ld a, b
	bit 7, a
	jp nz, Jump_03_5c15
	and a
	jp z, Jump_03_5da0
	call Call_03_5efa
	jr c, Jump_03_5bb8
	push hl
	ld a, [wC162]
	sub $3a
	ld e, a
	ld d, $00
	ld hl, Data_03_5a34
	add hl, de
	ld e, [hl]
	ld a, e
	sub $04
	ld d, a
	pop hl
	jp Jump_03_5bbf
Jump_03_5bb8:
	ld a, [wC1EB]
	ld e, a
	sub $04
	ld d, a
Jump_03_5bbf:
	ld a, [hl]
	and a
	jr nz, Jump_03_5be2
	ld a, [wC1CA]
	cp e
	jr nc, Jump_03_5be2
	ldh a, [hFFA7]
	cp e
	jp c, Jump_03_5da0
	jp z, Jump_03_5da0
	ld a, [wC1CA]
	cp e
	jp nc, Jump_03_5c70
	ld hl, hFFA7
	ld a, e
	sub [hl]
	ld b, a
	jp Jump_03_5c70
Jump_03_5be2:
	ld hl, hFFB8
	ldh a, [hFFA7]
	sub [hl]
	ldh [hFF97], a
	cp e
	jr c, Jump_03_5c02
	ld a, [wC1EC]
	bit 7, a
	jr nz, Jump_03_5bfa
	dec a
	ld [wC1EC], a
	jr nz, Jump_03_5c70
Jump_03_5bfa:
	ld a, $02
	ld [wC1EC], a
	inc b
	jr Jump_03_5c70
Jump_03_5c02:
	cp d
	jr nc, Jump_03_5c70
	ld a, [wC1E7]
	and a
	jr nz, Jump_03_5c70
	ld a, [wC1E9]
	cp $01
	jr z, Jump_03_5c70
	jp Jump_03_5da0
Jump_03_5c15:
	call Call_03_60ed
	jr nc, Jump_03_5c35
	ld a, [wC161]
	dec a
	dec a
	cp [hl]
	jr nz, Jump_03_5c4f
	ld a, [wC1CA]
	cp $40
	jr c, Jump_03_5c70
	ldh a, [hFFA7]
	cp $40
	jp nc, Jump_03_5da0
	sub $40
	ld b, a
	jr Jump_03_5c70
Jump_03_5c35:
	ld a, [wC161]
	dec a
	cp [hl]
	jr nz, Jump_03_5c4f
	ld a, [wC1CA]
	cp $b0
	jr c, Jump_03_5c70
	ldh a, [hFFA7]
	cp $b0
	jp nc, Jump_03_5da0
	sub $b0
	ld b, a
	jr Jump_03_5c70
Jump_03_5c4f:
	ld hl, hFFB8
	ldh a, [hFFA7]
	sub [hl]
	ldh [hFF97], a
	cp $58
	jr nc, Jump_03_5c70
	ld a, [wC1EC]
	bit 7, a
	jr nz, Jump_03_5c68
	dec a
	ld [wC1EC], a
	jr nz, Jump_03_5c70
Jump_03_5c68:
	ld a, $02
	ld [wC1EC], a
	ld a, b
	dec a
	ld b, a
Jump_03_5c70:
	ld e, $04
	ld a, b
	bit 7, a
	jr z, Jump_03_5c7b
	cpl
	inc a
	ld e, $fc
Jump_03_5c7b:
	cp $05
	jr c, Jump_03_5c80
	ld b, e
Jump_03_5c80:
	ld e, $00
	ld hl, hFFB8
	ld a, b
	bit 7, a
	jp z, Jump_03_5c8c
	dec e
Jump_03_5c8c:
	add a, [hl]
	ld [hl], a
	ldh a, [hFFB9]
	adc a, e
	ldh [hFFB9], a
	ld c, a
	push hl
	push bc
	ld hl, hFFB8
	ldh a, [hFFA7]
	sub [hl]
	ld hl, hFFB9
	ldh a, [hFFA8]
	sbc a, [hl]
	bit 7, a
	jr z, Jump_03_5cae
	ldh a, [hFFA7]
	ldh [hFFB8], a
	ldh a, [hFFA8]
	ldh [hFFB9], a
Jump_03_5cae:
	pop bc
	pop hl
	ld a, [wC1ED]
	sub [hl]
	ld a, [wC1EE]
	sbc a, c
	bit 7, a
	jr z, Jump_03_5cdb
	ld a, [hl]
	ld [wC1ED], a
	ldh a, [hFFB9]
	ld [wC1EE], a
	push hl
	ld hl, wC162
	ld a, [wC163]
	cp [hl]
	jr nz, Jump_03_5cda
	ld hl, wC1EF
	ldh a, [hFFB9]
	cp [hl]
	jr c, Jump_03_5cda
	ld [wC1EF], a
Jump_03_5cda:
	pop hl
Jump_03_5cdb:
	ld a, c
	cp $ff
	jr nz, Jump_03_5ce7
	xor a
	ldh [hFF97], a
	ldh [hFF98], a
	jr Jump_03_5d06
Jump_03_5ce7:
	bit 7, e
	jr z, Jump_03_5d18
	ld a, [wC1ED]
	sub $60
	ldh [hFF97], a
	ld a, [wC1EE]
	sbc a, $00
	ldh [hFF98], a
	ldh a, [hFFB9]
	ld c, a
	ldh a, [hFF97]
	sub [hl]
	ldh a, [hFF98]
	sbc a, c
	bit 7, a
	jr nz, Jump_03_5d18
Jump_03_5d06:
	ldh a, [hFF97]
	ldh [hFFB8], a
	ldh a, [hFF98]
	ldh [hFFB9], a
	xor a
	ld [wC1E9], a
	ld [wC1E7], a
	jp Jump_03_5da0
Jump_03_5d18:
	call Call_03_60ed
	jr nc, Jump_03_5d5a
	ld hl, hFFB9
	ld a, [wC161]
	dec a
	dec a
	cp [hl]
	jr nz, Jump_03_5da0
	ld a, [wC162]
	cp $41
	jr z, Jump_03_5d33
	ld a, $08
	jr Jump_03_5d41
Jump_03_5d33:
	ld a, $09
	jr Jump_03_5d41
	db $cb, $3f, $cb, $3f, $fe, $0e, $20, $02, $cb, $3f
Jump_03_5d41:
	ld e, a
	ld d, $00
	ld hl, Data_03_5a27
	add hl, de
	ld a, [hl]
	ld hl, hFFB8
	cp [hl]
	jr nc, Jump_03_5da0
	ldh [hFFB8], a
	xor a
	ld [wC1E9], a
	ld [wC1E7], a
	jr Jump_03_5da0
Jump_03_5d5a:
	ld hl, hFFB9
	ld a, [wC161]
	dec a
	cp [hl]
	jr nz, Jump_03_5da0
	ld a, [wC160]
	and a
	jr z, Jump_03_5d76
	ld de, $0001
	ld a, [wC162]
	cp $62
	jr z, Jump_03_5d87
	jr Jump_03_5d85
Jump_03_5d76:
	ld de, $0001
	ld a, [wC162]
	cp $34
	jr z, Jump_03_5d87
	inc e
	cp $18
	jr z, Jump_03_5d87
Jump_03_5d85:
	ld e, $00
Jump_03_5d87:
	ld hl, Data_03_5a31
	add hl, de
	ldh a, [hFFB8]
	cp [hl]
	jr c, Jump_03_5da0
	xor a
	ld [wC1E9], a
	ld [wC1E7], a
	ld a, [hl]
	ldh [hFFB8], a
	ld a, [wC161]
	dec a
	ldh [hFFB9], a
Jump_03_5da0:
	call Call_03_5ea9
	ldh a, [hFFAA]
	cp $ff
	ret z
	ld hl, hFFBA
	ldh a, [hFFA9]
	sub [hl]
	ld c, a
	ld a, [wC1D7]
	ld b, a
	call Call_03_6045
	call Call_03_6059
	call Call_03_5ffe
	ld a, [wC282]
	and a
	jr z, Jump_03_5dd0
	bit 7, b
	jr z, Jump_03_5dfb
	ldh a, [hFFA9]
	cp $20
	ret c
	cp $90
	ret nc
	jr Jump_03_5dfb
Jump_03_5dd0:
	ld hl, hFFBA
	ldh a, [hFFA9]
	sub [hl]
	ld hl, hFFBB
	ldh a, [hFFAA]
	sbc a, [hl]
	ldh [hFF98], a
	bit 7, b
	jr z, Jump_03_5def
	ldh a, [hFF98]
	and a
	jr nz, Jump_03_5dfb
	call Call_03_5fd1
	ld a, c
	cp e
	ret nc
	jr Jump_03_5dfb
Jump_03_5def:
	ldh a, [hFF98]
	and a
	ret nz
	ld a, c
	cp $50
	ret c
	xor a
	ld [wC260], a
Jump_03_5dfb:
	ld a, [wC1FA]
	and a
	jr z, Jump_03_5e04
	bit 7, b
	ret nz
Jump_03_5e04:
	ld e, $00
	ld a, b
	bit 7, a
	jp z, Jump_03_5e0d
	dec e
Jump_03_5e0d:
	ld hl, hFFBA
	add a, [hl]
	ld [hl], a
	ldh a, [hFFBB]
	adc a, e
	ldh [hFFBB], a
	ld a, [hl]
	cp $38
	jr nc, Jump_03_5e22
	ld a, $38
	ld [hli], a
	ld [hl], $00
	ret
Jump_03_5e22:
	ld a, [hl]
	cp $70
	ret c
	ld [hl], $70
	ret
Data_03_5e29:
	db $00, $00, $00, $00, $50, $09, $00, $00, $90, $0c, $00, $00, $d0, $0d, $00, $00
	db $80, $0c, $10, $0d, $70, $09, $00, $00, $10, $0e, $00, $00, $20, $09, $00, $00
	db $70, $0c, $80, $0c, $50, $09, $00, $00, $b0, $0b, $80, $0d, $00, $00, $00, $00
	db $00, $00, $00, $00, $d0, $0d, $00, $00, $70, $17, $90, $0d, $b0, $0d, $00, $00
Data_03_5e69:
	db $c0, $0b, $c0, $01, $70, $0a, $00, $00, $70, $0e, $60, $10, $f0, $0a, $00, $00
	db $a0, $0b, $c0, $01, $80, $0b, $00, $00, $70, $0c, $00, $0d, $80, $0b, $00, $00
	db $b0, $16, $c0, $01, $d0, $06, $00, $00, $50, $0f, $c0, $01, $70, $0d, $00, $00
	db $b0, $0c, $10, $07, $a0, $13, $00, $00, $80, $0d, $a0, $01, $40, $0d, $00, $00

Call_03_5ea9:
	ld a, [wC1A8]
	cp $02
	ret z
	cp $07
	ret z
	ld a, [wC1C1]
	cp $05
	ret nz
	ld hl, Data_03_5e29
	ld a, [wC160]
	and a
	jr z, Jump_03_5ec4
	ld hl, Data_03_5e69
Jump_03_5ec4:
	ld a, [wC163]
	sla a
	ld e, a
	ld d, $00
	add hl, de
	ld a, [hli]
	ldh [hFF97], a
	ld a, [hl]
	ldh [hFF98], a
	ld hl, hFF97
	or [hl]
	ret z
	ld hl, hFFB8
	ldh a, [hFF97]
	sub [hl]
	ldh [hFF99], a
	ld hl, hFFB9
	ldh a, [hFF98]
	sbc a, [hl]
	ldh [hFF9A], a
	bit 7, a
	jr nz, Jump_03_5ef1
	ld hl, hFF99
	or [hl]
	ret nz
Jump_03_5ef1:
	ldh a, [hFF97]
	ldh [hFFB8], a
	ldh a, [hFF98]
	ldh [hFFB9], a
	ret

Call_03_5efa:
	push hl
	push de
	ld a, [wC1A8]
	cp $07
	jp z, Jump_03_5f41
	cp $02
	jr nz, Jump_03_5f3d
	ld hl, wC581
	ld a, [wC501]
	sub [hl]
	ld e, a
	ld hl, wC582
	ld a, [wC502]
	sbc a, [hl]
	ld d, a
	ld a, [wC366]
	and a
	jr z, Jump_03_5f2c
	ld a, d
	bit 7, a
	jr z, Jump_03_5f3d
	and a
	jr nz, Jump_03_5f38
	ld a, e
	and a
	jr z, Jump_03_5f3d
	jr Jump_03_5f38
Jump_03_5f2c:
	ld a, d
	bit 7, a
	jr nz, Jump_03_5f3d
	and a
	jr nz, Jump_03_5f38
	ld a, e
	and a
	jr z, Jump_03_5f3d
Jump_03_5f38:
	pop de
	pop hl
	scf
	ccf
	ret
Jump_03_5f3d:
	pop de
	pop hl
	scf
	ret
Jump_03_5f41:
	ld hl, wC3B0
	ldh a, [hFFA7]
	sub [hl]
	ld e, a
	ld hl, wC3B1
	ldh a, [hFFA8]
	sbc a, [hl]
	ld d, a
	ld a, d
	bit 7, a
	jr nz, Jump_03_5f3d
	and a
	jr nz, Jump_03_5f38
	ld a, e
	and a
	jr z, Jump_03_5f3d
	jr Jump_03_5f38

Call_03_5f5d:
	ld a, $20
	ld [wC1EB], a
	ld a, [wC160]
	and a
	ret nz
	ld a, [wC162]
	cp $18
	ret nz
	ld a, $38
	ld [wC1EB], a
	ret

Call_03_5f73:
	ld a, [wC1F3]
	and a
	jr z, Jump_03_5f86
	ld a, [wC1C1]
	cp $11
	jr z, Jump_03_5f84
	cp $05
	jr z, Jump_03_5f84
Jump_03_5f84:
	scf
	ret
Jump_03_5f86:
	scf
	ccf
	ret
Data_03_5f89:
	db $02, $fe, $01

Call_03_5f8c:
	ld a, [wC1E7]
	cp $00
	ret z
	dec a
	rst $00
JumpTable_03_5f94:
	dw Jump_03_5f9a
	dw Jump_03_5fa6
	dw Jump_03_5f9a
Jump_03_5f9a:
	ld hl, hFFB8
	ldh a, [hFFA7]
	sub [hl]
	cp $03
	jr c, Jump_03_5fc4
	jr Jump_03_5fb5
Jump_03_5fa6:
	ld a, [wC1EB]
	sub $08
	ld e, a
	ld hl, hFFB8
	ldh a, [hFFA7]
	sub [hl]
	cp e
	jr nc, Jump_03_5fc4
Jump_03_5fb5:
	ld a, [wC1E7]
	dec a
	ld e, a
	ld d, $00
	ld hl, Data_03_5f89
	add hl, de
	ld a, [hl]
	add a, b
	ld b, a
	ret
Jump_03_5fc4:
	xor a
	ld [wC1E7], a
	ret
Data_03_5fc9:
	db $03, $0b, $17, $1b
Data_03_5fcd:
	db $02, $02, $02, $02

Call_03_5fd1:
	ld de, $0000
Jump_03_5fd4:
	ld hl, Data_03_5fc9
	add hl, de
	ld a, [wC162]
	cp [hl]
	jr z, Jump_03_5fe7
	inc e
	ld a, e
	cp $04
	jr nz, Jump_03_5fd4
	ld e, $08
	ret
Jump_03_5fe7:
	ld hl, Data_03_5fcd
	add hl, de
	ld e, [hl]
	ret

Call_03_5fed:
	ld hl, hFFBA
	ldh a, [hFFA9]
	sub [hl]
	ldh [hFF97], a
	ld hl, hFFBB
	ldh a, [hFFAA]
	sbc a, [hl]
	ldh [hFF98], a
	ret

Call_03_5ffe:
	ld a, [wC1A8]
	cp $02
	ret nz
	ld a, [wC3A6]
	and a
	ret z
	ld d, $ff
	ld e, $01
	ldh a, [hFFBA]
	cp $5c
	jr c, Jump_03_6017
	ld d, $01
	ld e, $ff
Jump_03_6017:
	ld a, [wC3A7]
	sub $01
	bit 7, a
	jr z, Jump_03_602d
	ld e, d
	cp $fa
	jr nc, Jump_03_602d
	xor a
	ld [wC3A6], a
	ld [wC3A7], a
	ret
Jump_03_602d:
	ld [wC3A7], a
	ldh a, [hFFBA]
	add a, e
	cp $70
	jr c, Jump_03_6039
	ld a, $70
Jump_03_6039:
	ldh [hFFBA], a
	cp $40
	ret nc
	ld a, b
	bit 7, a
	ret z
	ld b, $00
	ret

Call_03_6045:
	ld a, [wC260]
	and a
	ret z
	ld a, [wC260]
	sub $02
	ld [wC260], a
	ldh a, [hFFBA]
	sub $02
	ldh [hFFBA], a
	ret

Call_03_6059:
	ld a, [wC28D]
	cp $01
	jr z, Jump_03_6095
	cp $02
	jr z, Jump_03_606e
	ld a, [wC25F]
	cp $00
	ret z
	cp $01
	jr nz, Jump_03_6095
Jump_03_606e:
	call Call_03_5fed
	ldh a, [hFF98]
	bit 7, a
	jr z, Jump_03_607d
	ldh a, [hFF97]
	cp $ee
	jr c, Jump_03_608d
Jump_03_607d:
	ldh a, [hFFBA]
	add a, $02
	ldh [hFFBA], a
	ldh a, [hFFBB]
	adc a, $00
	ldh [hFFBB], a
	call Call_03_60c6
	ret
Jump_03_608d:
	xor a
	ld [wC25F], a
	ld [wC28D], a
	ret
Jump_03_6095:
	call Call_03_5fed
	ldh a, [hFF98]
	and a
	jr z, Jump_03_60a5
	ldh a, [hFF97]
	cp $b0
	jr c, Jump_03_60bb
	jr Jump_03_60ab
Jump_03_60a5:
	ldh a, [hFF97]
	cp $71
	jr nc, Jump_03_60bb
Jump_03_60ab:
	ldh a, [hFFBA]
	sub $02
	ldh [hFFBA], a
	ldh a, [hFFBB]
	sbc a, $00
	ldh [hFFBB], a
	call Call_03_60c6
	ret
Jump_03_60bb:
	xor a
	ld [wC25F], a
	ld [wC261], a
	ld [wC28D], a
	ret

Call_03_60c6:
	ldh a, [hFFBA]
	cp $38
	jr nc, Jump_03_60d3
	xor a
	ldh [hFFBB], a
	ld a, $38
	jr Jump_03_60da
Jump_03_60d3:
	ldh a, [hFFBA]
	cp $70
	ret c
	ld a, $70
Jump_03_60da:
	ldh [hFFBA], a
	xor a
	ld [wC25F], a
	ld [wC261], a
	ld [wC263], a
	ld [wC262], a
	ld [wC28D], a
	ret

Call_03_60ed:
	ld a, [wC160]
	and a
	jr z, Jump_03_6108
	ld a, [wC162]
	cp $1f
	jr z, Jump_03_612b
	cp $51
	jr z, Jump_03_612b
	cp $52
	jr z, Jump_03_612b
	cp $53
	jr z, Jump_03_612b
	jr Jump_03_611b
Jump_03_6108:
	ld a, [wC162]
	cp $1f
	jr z, Jump_03_612b
	cp $36
	jr z, Jump_03_612b
	cp $37
	jr z, Jump_03_612b
	cp $38
	jr z, Jump_03_612b
Jump_03_611b:
	ldh a, [hFFC2]
	and $0f
	cp $04
	jr nz, Jump_03_612b
	ld a, [wC264]
	and a
	jr nz, Jump_03_612b
	scf
	ret
Jump_03_612b:
	scf
	ccf
	ret
Data_03_612e:
	db $ff, $01

Call_03_6130:
	ld a, [wC1C1]
	cp $05
	ret z
	ld a, [wC1E8]
	and a
	ret nz
	ld hl, wC161
	ld a, [hl]
	dec a
	ldh [hFF97], a
	ld hl, hFF97
	ld a, [wC1A8]
	cp $02
	jr z, Jump_03_6154
	ld a, [wC1EB]
	cp $20
	jp nz, Jump_03_61cd
Jump_03_6154:
	ldh a, [hFFA8]
	cp $00
	jr z, Jump_03_6166
	cp [hl]
	jr nz, Jump_03_616f
	ldh a, [hFFA7]
	cp $b0
	jr c, Jump_03_6179
	jp Jump_03_61c8
Jump_03_6166:
	ldh a, [hFFA7]
	cp $20
	jp c, Jump_03_61c8
	jr Jump_03_6179
Jump_03_616f:
	ld a, [wC1E9]
	cp $00
	ret z
	cp $02
	jr z, Jump_03_61c8
Jump_03_6179:
	ld a, [wC1C3]
	and a
	jr nz, Jump_03_61c8
	ld hl, wC1C3
	ld a, [wC1EA]
	cp [hl]
	jr nz, Jump_03_61c8
	ld hl, wC1F4
	ldh a, [hJoypadHeld]
	and $30
	jr z, Jump_03_6194
	ld [hl], $00
	ret
Jump_03_6194:
	inc [hl]
	ld a, [hl]
	cp $20
	ret c
	ld [hl], $21
	ld hl, hFFB8
	ldh a, [hFFA7]
	sub [hl]
	cp $48
	jr nc, Jump_03_61c8
	sub $48
	bit 7, a
	jr z, Jump_03_61ad
	cpl
	inc a
Jump_03_61ad:
	cp $03
	jr c, Jump_03_61c8
	ldh a, [hFrameCounter]
	and $01
	ret nz
	ld a, [wC1E9]
	cp $00
	ret z
	dec a
	ld e, a
	ld d, $00
	ld hl, Data_03_612e
	add hl, de
	ld a, [hl]
	add a, b
	ld b, a
	ret
Jump_03_61c8:
	xor a
	ld [wC1E9], a
	ret
Jump_03_61cd:
	ld hl, wC1F4
	ld [hl], $00
	xor a
	ld [wC1E9], a
	ret
Data_03_61d7:
	db $00, $02
Data_03_61d9:
	db $02, $01, $06
Data_03_61dc:
	db $02, $04, $07

Call_03_61df:
	ldh a, [hFFC2]
	and $0f
	cp $02
	jp z, Jump_03_61f4
	ld a, [wC26B]
	and a
	jr nz, Jump_03_61f4
	ld a, [wC1D8]
	and a
	jr z, Jump_03_6229
Jump_03_61f4:
	ld a, [wC1C5]
	and a
	jr z, Jump_03_6200
	ld a, [wC1DD]
	and a
	jr nz, Jump_03_6229
Jump_03_6200:
	ld hl, wC1C3
	ld a, [wC25E]
	rlc a
	rlc a
	ld b, $02
	ld d, $00
	ld e, d
Jump_03_620f:
	rlc a
	jr nc, Jump_03_6225
	ld a, [wC1C3]
	ldh [hFF97], a
	ld hl, Data_03_61d7
	add hl, de
	ld a, [hl]
	ld [wC1C3], a
	call Call_03_6398
	jr Jump_03_6229
Jump_03_6225:
	inc e
	dec b
	jr nz, Jump_03_620f
Jump_03_6229:
	ldh a, [hFFC2]
	and $0f
	cp $02
	jp z, Jump_03_6321
	ld a, [wC1C1]
	cp $01
	ret z
Jump_03_6238:
	ld hl, wC25E
	ld a, [wC1C5]
	and a
	jr nz, Jump_03_6248
	ldh a, [hFFAB]
	and a
	jr nz, Jump_03_62ab
	jr Jump_03_6262
Jump_03_6248:
	ld a, [wC1F7]
	and a
	jr z, Jump_03_6255
	ld a, [wC1F7]
	dec a
	ld [wC1F7], a
Jump_03_6255:
	ld a, [wC1DD]
	and a
	jr nz, Jump_03_6267
	ldh a, [hFFAB]
	and a
	jr nz, Jump_03_62ab
	jr Jump_03_628f
Jump_03_6262:
	ld a, [hl]
	and $30
	jr nz, Jump_03_62ab
Jump_03_6267:
	ld a, [wC1C5]
	and a
	jr z, Jump_03_629f
	ld a, [wC26B]
	and a
	jr nz, Jump_03_6279
	ld a, [wC1D8]
	and a
	jr z, Jump_03_62ab
Jump_03_6279:
	ld a, [hl]
	and $30
	jr z, Jump_03_6285
	ldh a, [hFFAB]
	and a
	jr z, Jump_03_629f
	jr Jump_03_62ab
Jump_03_6285:
	ld a, $0b
	ld [wC1C2], a
	ld [wC1C6], a
	jr Jump_03_62a6
Jump_03_628f:
	ld a, [hl]
	and $30
	jr nz, Jump_03_62ab
	ld a, [wC26B]
	and a
	jr nz, Jump_03_629f
	ld a, [wC1D8]
	and a
	ret z
Jump_03_629f:
	xor a
	ld [wC1C2], a
	ld [wC1C6], a
Jump_03_62a6:
	xor a
	ld [wC1C4], a
	ret
Jump_03_62ab:
	ld a, [wC26B]
	and a
	jr nz, Jump_03_62b6
	ld a, [wC1D8]
	and a
	ret z
Jump_03_62b6:
	ldh a, [hFFAB]
	bit 7, a
	jr z, Jump_03_62be
	cpl
	inc a
Jump_03_62be:
	ld [wC1FF], a
	call Call_03_63be
	jr c, Jump_03_62a6
	ld de, $0000
	ld a, [wC1FF]
	cp $1c
	jr nc, Jump_03_62d6
	inc e
	cp $0e
	jr nc, Jump_03_62d6
	inc e
Jump_03_62d6:
	ld hl, Data_03_61dc
	add hl, de
	ld a, [wC1C4]
	dec a
	ld [wC1C4], a
	bit 7, a
	ret z
	ld a, [hl]
	ld [wC1C4], a
	ld a, [wC1C6]
	inc a
	cp $03
	jp c, Jump_03_62f2
	xor a
Jump_03_62f2:
	ld [wC1C6], a
	ld l, a
	ld h, $00
	ld de, Data_03_61d9
	add hl, de
	ld a, [hl]
	ld [wC1C2], a
	ret
Data_03_6301:
	db $08, $0e, $10, $09, $11, $0a, $00, $00, $08, $0e, $08, $0e, $08, $0e, $00, $00
Data_03_6311:
	db $02, $02, $01, $01, $01, $01, $00, $00, $02, $02, $02, $02, $02, $02, $00, $00
Jump_03_6321:
	ldh a, [hFFAB]
	bit 7, a
	jr z, Jump_03_6329
	cpl
	inc a
Jump_03_6329:
	ld [wC1FF], a
	ld a, [wC1C6]
	push af
	ld a, [wC1C2]
	push af
	call Call_03_63be
	pop af
	ld [wC1C2], a
	pop af
	ld [wC1C6], a
	ld a, [wC1F7]
	and a
	jr z, Jump_03_634c
	ld a, [wC1F7]
	dec a
	ld [wC1F7], a
Jump_03_634c:
	ld a, [wC1D8]
	and a
	jp nz, Jump_03_6238
	ld a, [wC1C4]
	dec a
	ld [wC1C4], a
	bit 7, a
	jp z, Jump_03_6389
	ld h, $00
	ld a, [wC1C6]
	and $07
	inc a
	cp $06
	jr c, Jump_03_636c
	xor a
Jump_03_636c:
	ld l, a
	ldh a, [hFFAC]
	cp $00
	jr z, Jump_03_637b
	cp $fb
	jr nc, Jump_03_637b
	bit 7, a
	jr nz, Jump_03_637d
Jump_03_637b:
	set 3, l
Jump_03_637d:
	ld a, l
	ld [wC1C6], a
	ld de, Data_03_6311
	add hl, de
	ld a, [hl]
	ld [wC1C4], a
Jump_03_6389:
	ld a, [wC1C6]
	ld l, a
	ld h, $00
	ld de, Data_03_6301
	add hl, de
	ld a, [hl]
	ld [wC1C2], a
	ret

Call_03_6398:
	ld hl, hFF97
	cp [hl]
	ret z
	ld a, [wC1E9]
	and a
	ret nz
	ld a, $01
	ld b, a
	ld hl, hFFB8
	ldh a, [hFFA7]
	sub [hl]
	cp $34
	jr c, Jump_03_63b3
	inc b
	cp $5c
	ret c
Jump_03_63b3:
	ld a, b
	ld [wC1E9], a
	ld a, [wC1C3]
	ld [wC1EA], a
	ret

Call_03_63be:
	ldh a, [hFFAB]
	bit 7, a
	jp z, Jump_03_63c7
	cpl
	inc a
Jump_03_63c7:
	cp $08
	jp c, Jump_03_6449
	ld a, [wC25E]
	and $30
	jr nz, Jump_03_63e3
	ld a, [wC1C6]
	cp $03
	jr nz, Jump_03_63e3
	ld a, [wC20A]
	bit 5, a
	jr z, Jump_03_63fc
	jr Jump_03_63ee
Jump_03_63e3:
	ld a, [wC25E]
	ld [wC20A], a
	bit 5, a
	jp z, Jump_03_63fc
Jump_03_63ee:
	ldh a, [hFFAB]
	bit 7, a
	jp z, Jump_03_640f
	xor a
	ld [wC207], a
	jp Jump_03_6449
Jump_03_63fc:
	bit 4, a
	jp z, Jump_03_6449
	ldh a, [hFFAB]
	bit 7, a
	jp nz, Jump_03_640f
	xor a
	ld [wC207], a
	jp Jump_03_6449
Jump_03_640f:
	ldh a, [hFFC2]
	and $0f
	cp $02
	jr z, Jump_03_6438
	ld a, [wC1C6]
	cp $03
	jr nz, Jump_03_6427
	ld hl, wC208
	inc [hl]
	ld a, [hl]
	cp $05
	jr c, Jump_03_6438
Jump_03_6427:
	xor a
	ld [wC208], a
	ld l, $74
	ld a, [wC1C5]
	and a
	jr z, Jump_03_6435
	ld l, $75
Jump_03_6435:
	ld a, l
	ldh [hFFF2], a
Jump_03_6438:
	ld a, $03
	ld [wC1C2], a
	ld [wC1C6], a
	ld [wC207], a
	xor a
	ld [wC1FF], a
	scf
	ret
Jump_03_6449:
	scf
	ccf
	ret

Call_03_644c:
	ldh a, [hFFC2]
	and $0f
	cp $02
	jr nz, Jump_03_6462
	ldh a, [hFFA9]
	cp $2c
	jr nc, Jump_03_6462
	ld a, $2c
	ldh [hFFA9], a
	ld a, $10
	ldh [hFFAC], a
Jump_03_6462:
	ldh a, [hFFA8]
	cp $ff
	jr nz, Jump_03_646f
	xor a
	ldh [hFFA7], a
	ldh [hFFA8], a
	jr Jump_03_64af
Jump_03_646f:
	ld a, [wC1ED]
	sub $60
	ldh [hFF97], a
	ld a, [wC1EE]
	sbc a, $00
	ldh [hFF98], a
	ld hl, hFF97
	ldh a, [hFFA7]
	sub [hl]
	ld hl, hFF98
	ldh a, [hFFA8]
	sbc a, [hl]
	bit 7, a
	jr z, Jump_03_6497
	ldh a, [hFF97]
	ldh [hFFA7], a
	ldh a, [hFF98]
	ldh [hFFA8], a
	jr Jump_03_64af
Jump_03_6497:
	ld hl, hFFA8
	ld a, [wC161]
	dec a
	ld c, a
	cp [hl]
	jr nz, Jump_03_64af
	ldh a, [hFFA7]
	cp $f0
	jr c, Jump_03_64af
	ld a, $f0
	ldh [hFFA7], a
	ld a, c
	ldh [hFFA8], a
Jump_03_64af:
	call Call_03_60ed
	ret nc
	ld a, [wC161]
	dec a
	dec a
	ld c, a
	cp [hl]
	ret nz
	ld a, [wC162]
	cp $41
	jr z, Jump_03_64c6
	ld a, $08
	jr Jump_03_64d4
Jump_03_64c6:
	ld a, $09
	jr Jump_03_64d4
	db $cb, $3f, $cb, $3f, $fe, $0e, $20, $02, $cb, $3f
Jump_03_64d4:
	ld e, a
	ld d, $00
	ld hl, Data_03_5a27
	add hl, de
	ld a, [hl]
	add a, $90
	ld hl, hFFA7
	cp [hl]
	ret nc
	ldh [hFFA7], a
	ret
	db $03, $0c, $02, $0d, $08, $20, $20, $18, $18, $14, $03, $0c, $02, $0d, $08, $02
	db $0d, $20, $20, $0e, $0e, $08, $18, $18
Data_03_64fe:
	db $01, $02, $04, $08, $10, $20, $40
Data_03_6505:
	db $e6, $64, $f0, $64
Data_03_6509:
	db $eb, $64, $f7, $64
Data_03_650d:
	db $05, $07

Call_03_650f:
	call Call_03_6516
	call Call_03_644c
	ret

Call_03_6516:
	xor a
	ld [wC20F], a
	ld [wC210], a
	ld [wC211], a
	ld [wC212], a
	ld [wC213], a
	ld [wC214], a
	ld [wC215], a
	ld [wC216], a
	ld [wC217], a
	ld [wC218], a
	ld [wC219], a
	ld [wC21A], a
	ld [wC21B], a
	ld [wC21C], a
	ld [wC21D], a
	ld [wC21E], a
	ld [wC21F], a
	ld [wC220], a
	ld d, $00
	ld a, [wC1C2]
	cp $0b
	jr nz, Jump_03_6559
	xor a
	jr Jump_03_655c
Jump_03_6559:
	ld a, [wC1C5]
Jump_03_655c:
	push af
	ld e, a
	ld hl, Data_03_650d
	add hl, de
	ld a, [hl]
	ld [wC23D], a
	pop af
	sla a
	ld e, a
	ld hl, Data_03_6505
	add hl, de
	ld a, [hli]
	ld [wC239], a
	ld a, [hl]
	ld [wC23A], a
	ld hl, Data_03_6509
	add hl, de
	ld a, [hli]
	ld [wC23B], a
	ld a, [hl]
	ld [wC23C], a
	ld de, $0000
Jump_03_6585:
	ld a, [wC239]
	ld l, a
	ld a, [wC23A]
	ld h, a
	add hl, de
	ld a, [hl]
	ld hl, hFFA7
	add a, [hl]
	ldh [hFF97], a
	ldh a, [hFFA8]
	adc a, $00
	ldh [hFF98], a
	ld hl, wC229
	add hl, de
	ld [hl], a
	ldh a, [hFF97]
	ld hl, wC221
	add hl, de
	ld [hl], a
	and $f0
	ldh [hFF97], a
	ld a, [wC23B]
	ld l, a
	ld a, [wC23C]
	ld h, a
	add hl, de
	ldh a, [hFFA9]
	add a, [hl]
	ldh [hFF99], a
	ldh a, [hFFAA]
	adc a, $00
	and a
	jr nz, Jump_03_65d7
	ld hl, wC231
	add hl, de
	ldh a, [hFF99]
	ld [hl], a
	and $f0
	ldh [hFF99], a
	ld hl, Data_03_64fe
	add hl, de
	ld a, [hl]
	ldh [hFF9B], a
	push de
	call Call_03_6e16
	pop de
Jump_03_65d7:
	ld hl, wC23D
	inc e
	ld a, e
	cp [hl]
	jp nz, Jump_03_6585
	ld a, [wC21C]
	and a
	jr z, Jump_03_6632
	ld a, [wC1D5]
	and a
	jr nz, Jump_03_6632
	ld a, [wC1DA]
	ld l, a
	ld a, [wC1DB]
	or l
	and a
	jr nz, Jump_03_65ff
	ld a, $03
	rst $10
	dwb Call_0b_407c
	jr Jump_03_6632
Jump_03_65ff:
	call Call_03_4328
	ld a, $a0
	ld [wC1D5], a
	ld a, [wC366]
	xor $01
	swap a
	sla a
	sla a
	sla a
	ld e, a
	ld d, $00
	ld hl, wC509
	add hl, de
	ld a, [hl]
	cp $05
	jr z, Jump_03_6632
	cp $0a
	jr z, Jump_03_6632
	cp $11
	jr z, Jump_03_6632
	cp $04
	jr z, Jump_03_6632
	ld a, [wC36F]
	ld [wDE68], a
Jump_03_6632:
	ld a, [wC213]
	and $0c
	jr z, Jump_03_667a
	ld a, [wC1C1]
	cp $01
	jr z, Jump_03_667a
	ld a, [wC20F]
	and $03
	jr z, Jump_03_667a
	ld a, [wC1D8]
	and a
	jr z, Jump_03_667a
	ld a, [wC25E]
	and $10
	jr z, Jump_03_667a
	ld a, $08
	ld [wC1C1], a
	xor a
	ld [wC1D3], a
	ld [wC181], a
	ldh a, [hFFA7]
	add a, $10
	ld [wC1E1], a
	ldh a, [hFFA8]
	adc a, $00
	ld [wC1E2], a
	ld a, $25
	ldh [hFFF3], a
	ld de, $0018
	ld a, $01
	call Call_10b2
Jump_03_667a:
	xor a
	ld [wC1E0], a
	xor a
	ld [wC1D8], a
	ld a, [wC26B]
	and a
	jp nz, Jump_03_6833
	ld a, [wC20F]
	and $03
	jr nz, Jump_03_669f
	ld a, [wC1C2]
	and a
	jp nz, Jump_03_6833
	ld a, $02
	ld [wC1C2], a
	jp Jump_03_6833
Jump_03_669f:
	xor a
	ld [wC1DE], a
	ldh a, [hFFAC]
	bit 7, a
	jp nz, Jump_03_6833
	ld a, [wC20F]
	and $03
	cp $03
	jr z, Jump_03_66c7
	ld a, [wC20F]
	and $6c
	jr z, Jump_03_66c7
	call Call_03_6ac3
	ld a, [wC231]
	and $0f
	cp $06
	jp nc, Jump_03_6833
Jump_03_66c7:
	ld hl, hFFA9
	ld a, [wC231]
	and $0f
	xor $ff
	inc a
	add a, [hl]
	ld [hl], a
	ld a, $01
	ld [wC1D8], a
	ld a, [wC217]
	and $01
	jr z, Jump_03_6713
	ld a, [wC218]
	and $02
	jr z, Jump_03_6713
	ld a, [wC25E]
	and $80
	jr z, Jump_03_6713
	ldh a, [hFFA9]
	add a, $20
	ld [wC1E1], a
	ld a, $0b
	ld [wC1C1], a
	xor a
	ld [wC1D3], a
	ld [wC181], a
	ld [wC25E], a
	ldh [hFFAB], a
	ld a, $25
	ldh [hFFF3], a
	ld de, $0018
	ld a, $01
	call Call_10b2
	ret
Jump_03_6713:
	xor a
	ld [wC25E], a
	ld a, [wC214]
	and $03
	jp z, Jump_03_67a6
	ld a, [wC1C1]
	cp $0a
	jp z, Jump_03_67a6
	ld a, [wC1A8]
	cp $07
	jr z, Jump_03_673f
	cp $02
	jr nz, Jump_03_674e
	ld a, $03
	rst $10
	dwb Call_0b_5328
	ldh a, [hFFA6]
	and a
	jr z, Jump_03_674e
	jr Jump_03_67a6
Jump_03_673f:
	ld a, $01
	ld [wC36A], a
	inc a
	ld [wD186], a
	ld a, $03
	rst $10
	dwb Call_07_5d06
Jump_03_674e:
	ld a, $0a
	ld [wC1C1], a
	xor a
	ld [wC1D3], a
	ld [wC181], a
	ld [wC1DD], a
	ldh [hFFAB], a
	ldh [hFFAD], a
	ld [wC1FD], a
	inc a
	ld [wC1F3], a
	ld de, $0001
	ld hl, wC229
	add hl, de
	push hl
	ld hl, wC221
	add hl, de
	ld a, [hl]
	ldh [hFF97], a
	sub $10
	ld [wC265], a
	pop hl
	ld a, [hl]
	sbc a, $00
	ld [wC266], a
	ld hl, wC231
	add hl, de
	ld a, [hl]
	ldh [hFF98], a
	add a, $20
	ld [wC267], a
	call Call_03_6ca0
	jr c, Jump_03_679c
	ld de, $0003
	ld a, $03
	call Call_1124
Jump_03_679c:
	ld de, $0002
	ld a, $03
	ldh [hFFA6], a
	call Call_03_6cf9
Jump_03_67a6:
	ld a, [wC1C1]
	cp $01
	jr z, Jump_03_67b5
	xor a
	ldh [hFFAC], a
	ldh [hFFAE], a
	ld [wC200], a
Jump_03_67b5:
	ld a, [wC21F]
	and $03
	jr z, Jump_03_6811
	ld de, $0000
	bit 0, a
	jr nz, Jump_03_67c4
	inc de
Jump_03_67c4:
	ld bc, $0003
	push de
	call Call_03_6cc2
	pop de
	push de
	sla e
	ld a, $03
	ldh [hFFA6], a
	call Call_03_6cf9
	pop de
	ld a, l
	ldh [hFF9D], a
	ld a, h
	ldh [hFF9E], a
	ld a, c
	ldh [hFF9F], a
	ld hl, wC221
	add hl, de
	ld a, [hl]
	and $f0
	ldh [hFF97], a
	ld hl, wC229
	add hl, de
	ld a, [hl]
	ldh [hFF98], a
	ld hl, wC231
	add hl, de
	ld a, [hl]
	and $f0
	ldh [hFF99], a
	ld hl, wC23E
	add hl, de
	ld a, [hl]
	ldh [hFF9B], a
	ld a, $03
	rst $10
	dwb Call_07_4412
	xor a
	ld [wC1D8], a
	ldh [hFFAC], a
	ldh [hFFAE], a
	ld [wC200], a
Jump_03_6811:
	ld a, [wC220]
	and $03
	jr z, Jump_03_6833
	ld de, $0000
	bit 0, a
	jr nz, Jump_03_6821
	inc e
	inc e
Jump_03_6821:
	ld a, $03
	ldh [hFFA6], a
	call Call_03_6cf9
	ldh a, [hFFAB]
	ld [wC1F0], a
	ld a, $03
	rst $10
	dwb Call_08_5bfb
Jump_03_6833:
	ld a, [wC20F]
	and $6c
	jr z, Jump_03_6894
	call Call_03_6aa0
	jr c, Jump_03_6894
	ldh a, [hFFAB]
	and a
	jr nz, Jump_03_684b
	ld a, [wC20F]
	and $6c
	jr Jump_03_6861
Jump_03_684b:
	ldh a, [hFFAB]
	bit 7, a
	jr z, Jump_03_685a
	ld a, [wC20F]
	and $24
	jr z, Jump_03_6894
	jr Jump_03_6861
Jump_03_685a:
	ld a, [wC20F]
	and $48
	jr z, Jump_03_6894
Jump_03_6861:
	call Call_03_6ac3
	ld a, b
	and a
	jp nz, Jump_03_6a4e
	ld a, [wC1C1]
	cp $01
	jr nz, Jump_03_6897
	ld a, [wC25E]
	and $30
	jr z, Jump_03_6897
	ld e, $20
	ld a, [wC1F0]
	bit 7, a
	jr nz, Jump_03_6882
	ld e, $10
Jump_03_6882:
	ld a, [wC25E]
	and $30
	cp e
	jr z, Jump_03_6897
	ld a, [wC1F0]
	cpl
	inc a
	ld [wC1F0], a
	jr Jump_03_6897
Jump_03_6894:
	call Call_03_6a4f
Jump_03_6897:
	ldh a, [hFFAC]
	bit 7, a
	jp z, Jump_03_69e6
	ld a, [wC215]
	and $10
	jr z, Jump_03_68ac
	ld a, [wC215]
	and $6c
	jr z, Jump_03_68bc
Jump_03_68ac:
	ld a, [wC20F]
	and $10
	jp z, Jump_03_69e6
	ld a, [wC211]
	and $10
	jp nz, Jump_03_69e6
Jump_03_68bc:
	xor a
	ldh [hFFAE], a
	ld [wC200], a
	ld [wC1C7], a
	ld a, $18
	ldh [hFFAC], a
	ld de, $0010
	ld a, $03
	call Call_10b2
	ld de, $0004
	ld hl, wC231
	add hl, de
	ld a, [hl]
	and $0f
	sub $10
	xor $ff
	inc a
	ld hl, hFFA9
	add a, [hl]
	ld [hl], a
	ld a, [wC21E]
	and $10
	jp nz, Jump_03_69dd
	ld a, [wC21B]
	and $10
	jp nz, Jump_03_69c5
	ld a, [wC215]
	and $10
	jr nz, Jump_03_6912
	ld a, [wC210]
	and $10
	jr nz, Jump_03_6912
	ld a, [wC21C]
	and $10
	jp nz, Jump_03_69e6
	ld a, $43
	ldh [hFFF2], a
	jp Jump_03_69e6
Jump_03_6912:
	ld a, $43
	ldh [hFFF2], a
	ld bc, $0003
	ld de, $0004
	push de
	call Call_03_6cc2
	pop de
	sla e
	ld a, $02
	ldh [hFFA6], a
	call Call_03_6cf9
	ld a, l
	ldh [hFF9D], a
	ld a, h
	ldh [hFF9E], a
	ld a, c
	ldh [hFF9F], a
	ld de, $0004
	ld hl, wC221
	add hl, de
	ld a, [hl]
	and $f0
	ldh [hFF97], a
	ld hl, wC229
	add hl, de
	ld a, [hl]
	ldh [hFF98], a
	ld hl, wC231
	add hl, de
	ld a, [hl]
	and $f0
	ldh [hFF99], a
	ld hl, wC23E
	add hl, de
	ld a, [hl]
	ldh [hFF9B], a
	ld a, [wC21D]
	and $10
	jr nz, Jump_03_69d5
	ld a, [wC216]
	and $10
	jr nz, Jump_03_6977
	ldh a, [hFF9B]
	cp $3f
	jr nz, Jump_03_696f
	ld a, $01
	ld [wC1B3], a
Jump_03_696f:
	ld a, $03
	rst $10
	dwb Call_02_442b
	jr Jump_03_69b7
Jump_03_6977:
	call Call_03_6b90
	ld a, e
	cp $06
	jr z, Jump_03_69b7
	xor a
	ld [wD2E5], a
	ld a, [wC21A]
	and $10
	jr z, Jump_03_69aa
	ld a, $01
	ld [wD2E5], a
	srl e
	ld hl, wC278
	add hl, de
	inc [hl]
	ld a, [hl]
	cp $0a
	jr nz, Jump_03_69aa
	ld a, $01
	ld [wD2E4], a
	ldh [hFFA3], a
	ld a, $03
	rst $10
	dwb Call_02_7560
	jr Jump_03_69b7
Jump_03_69aa:
	xor a
	ld [wD2E4], a
	ld a, $03
	rst $10
	dwb Call_02_7560
	call Call_2d66
Jump_03_69b7:
	ld a, [wC1C5]
	and a
	jr nz, Jump_03_69c1
	ld a, $02
	ldh [hFFAC], a
Jump_03_69c1:
	call Call_03_6c06
	ret
Jump_03_69c5:
	ld a, $60
	ldh [hFFF2], a
	ld a, $01
	ldh [hFF9B], a
	ld a, $03
	rst $10
	dwb Call_07_4022
	jr Jump_03_69b7
Jump_03_69d5:
	ld a, $03
	rst $10
	dwb Call_02_7aae
	jr Jump_03_69b7
Jump_03_69dd:
	ld a, $60
	ldh [hFFF2], a
	call Call_03_6b67
	jr Jump_03_69b7
Jump_03_69e6:
	ld a, [wC211]
	and $10
	jr z, Jump_03_6a4e
	ldh a, [hFFAC]
	bit 7, a
	jr z, Jump_03_6a4e
	xor a
	ldh [hFFAC], a
	ldh [hFFAE], a
	ld [wC200], a
	ld [wC1C7], a
	ld de, $0010
	ld a, $03
	call Call_10b2
	ld bc, $0003
	ld de, $0004
	push de
	call Call_03_6cc2
	pop de
	sla e
	ld a, $03
	ldh [hFFA6], a
	call Call_03_6cf9
	ld de, $0004
	ld hl, wC221
	add hl, de
	ld a, [hl]
	and $f0
	ldh [hFF97], a
	ld hl, wC229
	add hl, de
	ld a, [hl]
	ldh [hFF98], a
	ld hl, wC231
	add hl, de
	ld a, [hl]
	and $f0
	ldh [hFF99], a
	ld a, $03
	rst $10
	dwb Call_02_5894
	call Call_03_6c06
	ld a, $41
	ldh [hFFF4], a
	ld a, $05
	ldh [hFF97], a
	xor a
	ldh [hFF98], a
	call Call_2e30
	ret
Jump_03_6a4e:
	ret

Call_03_6a4f:
	ld a, [wC212]
	and $7c
	ret z
	ld de, $0002
	bit 2, a
	jr nz, Jump_03_6a6c
	inc e
	bit 3, a
	jr nz, Jump_03_6a6c
	inc e
	bit 4, a
	jr nz, Jump_03_6a6c
	inc e
	bit 5, a
	jr nz, Jump_03_6a6c
	inc e
Jump_03_6a6c:
	push de
	ld bc, $0003
	call Call_03_6cc2
	pop de
	push de
	sla e
	ld a, $03
	ldh [hFFA6], a
	call Call_03_6cf9
	pop de
	ld a, [wC219]
	and $7c
	jr nz, Jump_03_6a92
	call Call_2d66
	ld a, [wC3A5]
	inc a
	ld [wC3A5], a
	jr Jump_03_6a95
Jump_03_6a92:
	call Call_2d9c
Jump_03_6a95:
	ld a, $14
	ldh [hFF97], a
	xor a
	ldh [hFF98], a
	call Call_2e30
	ret

Call_03_6aa0:
	ld a, [wC20F]
	and $0c
	cp $0c
	jr z, Jump_03_6ab2
	ld a, [wC20F]
	and $60
	cp $60
	jr nz, Jump_03_6ac0
Jump_03_6ab2:
	ldh a, [hFFA7]
	add a, $01
	ldh [hFFA7], a
	ldh a, [hFFA8]
	adc a, $00
	ldh [hFFA8], a
	scf
	ret
Jump_03_6ac0:
	scf
	ccf
	ret

Call_03_6ac3:
	ld de, $0002
	bit 2, a
	jr nz, Jump_03_6ad5
	inc e
	bit 3, a
	jr nz, Jump_03_6ad5
	dec e
	bit 5, a
	jr nz, Jump_03_6ad5
	inc e
Jump_03_6ad5:
	ld hl, wC221
	add hl, de
	ld a, [hl]
	and $0f
	ldh [hFF97], a
	cpl
	inc a
	ldh [hFF98], a
	ld hl, hFF97
	ld a, $10
	sub [hl]
	ld [hl], a
	ld a, [wC20F]
	and $6c
	cp $24
	jr z, Jump_03_6b36
	cp $48
	jr z, Jump_03_6b36
	ld a, [wC1D8]
	and a
	jr nz, Jump_03_6b36
	ldh a, [hFFAC]
	bit 7, a
	jr z, Jump_03_6b36
	ld a, e
	sub $02
	ld c, a
	ld b, $00
	add hl, bc
	ld a, [hl]
	bit 7, a
	jr z, Jump_03_6b10
	cpl
	inc a
Jump_03_6b10:
	cp $04
	jr c, Jump_03_6b36
	ld a, [wC1CA]
	ldh [hFFA7], a
	ld a, [wC1CB]
	ldh [hFFA8], a
	ld hl, wC231
	add hl, de
	ld a, [hl]
	and $0f
	sub $10
	ldh [hFF98], a
	cpl
	inc a
	ldh [hFF97], a
	ld hl, hFFA9
	add a, [hl]
	ld [hl], a
	ld b, $01
	jr Jump_03_6b4d
Jump_03_6b36:
	ldh a, [hFF97]
	cp $03
	jr c, Jump_03_6b44
	ld a, $01
	ldh [hFF97], a
	ld a, $ff
	ldh [hFF98], a
Jump_03_6b44:
	xor a
	ldh [hFFAB], a
	ldh [hFFAD], a
	ld [wC1FD], a
	ld b, a
Jump_03_6b4d:
	ld c, $00
	ld a, e
	sub $02
	ld e, a
	ld hl, hFF97
	add hl, de
	ld a, [hl]
	bit 7, a
	jr z, Jump_03_6b5d
	dec c
Jump_03_6b5d:
	ld hl, hFFA7
	add a, [hl]
	ld [hl], a
	inc l
	ld a, [hl]
	adc a, c
	ld [hl], a
	ret

Call_03_6b67:
	ld a, [wC385]
	jr Jump_03_6b81
Jump_03_6b6c:
	ld a, [wDA6A]
	xor $01
	ld e, a
	ld d, $00
	ld hl, Data_03_78f4
	add hl, de
	ld e, [hl]
	ld a, c
	ld [wC385], a
	call Call_03_794c
	ret
Jump_03_6b81:
	ld c, $03
	ld hl, wC384
	ld [hl], $04
	cp $06
	jr c, Jump_03_6b6c
	ld c, $09
	jr Jump_03_6b6c

Call_03_6b90:
	xor a
	ldh [hFFA3], a
	ld de, $0000
Jump_03_6b96:
	ld hl, wC272
	add hl, de
	ld b, [hl]
	ld hl, wC273
	add hl, de
	ld a, [hl]
	or b
	and a
	jr z, Jump_03_6bbf
	ldh a, [hFF9E]
	cp [hl]
	jr nz, Jump_03_6bd3
	ldh a, [hFF9D]
	cp b
	jr nz, Jump_03_6bd3
	ld hl, wC26D
	add hl, de
	ld b, [hl]
	ld hl, wC26C
	add hl, de
	ld a, [hl]
	or b
	ret nz
	ld a, $01
	ldh [hFFA3], a
	ret
Jump_03_6bbf:
	ldh a, [hFF9E]
	ld [hl], a
	ldh a, [hFF9D]
	ld hl, wC272
	add hl, de
	ld [hl], a
	ld hl, wC26C
	add hl, de
	ld [hl], $ec
	inc hl
	ld [hl], $00
	ret
Jump_03_6bd3:
	inc e
	inc e
	ld a, e
	cp $06
	jr nz, Jump_03_6b96
	ret

Call_03_6bdb:
	ld a, [wC1A8]
	cp $02
	ret z
	ld de, $0000
Jump_03_6be4:
	ld hl, wC26C
	add hl, de
	ld b, [hl]
	ld hl, wC26D
	add hl, de
	ld a, [hl]
	or b
	jr z, Jump_03_6bfe
	push hl
	ld hl, wC26C
	add hl, de
	ld a, [hl]
	sub $01
	ld [hl], a
	pop hl
	jr nc, Jump_03_6bfe
	dec [hl]
Jump_03_6bfe:
	inc e
	inc e
	ld a, e
	cp $06
	jr nz, Jump_03_6be4
	ret

Call_03_6c06:
	ld de, $0004
	ld hl, wC229
	add hl, de
	ld a, [hl]
	ldh [hFF98], a
	ld hl, wC221
	add hl, de
	ld a, [hl]
	and $f0
	ldh [hFF97], a
	ld hl, wC231
	add hl, de
	ld a, [hl]
	and $f0
	sub $10
	ldh [hFF99], a
	call Call_03_7001
	ld e, $01
	cp $56
	jr z, Jump_03_6c32
	cp $27
	ret nz
	ld e, $00
Jump_03_6c32:
	push af
	ld a, e
	ldh [hFF9B], a
	ld hl, hFFA0
	ld a, [hli]
	ld e, a
	ld a, [hl]
	ld h, a
	ld l, e
	ldh a, [hFFA6]
	ldh [rSVBK], a
	ld [hl], $03
	ld a, $00
	ldh [rSVBK], a
	ldh a, [hFF99]
	add a, $10
	ldh [hFF99], a
	ld a, $03
	rst $10
	dwb Call_02_47f3
	ld de, $0004
	ld hl, wC221
	add hl, de
	ld a, [hl]
	ldh [hFF97], a
	ld hl, wC229
	add hl, de
	ld a, [hl]
	ldh [hFF9E], a
	ld hl, hFFB8
	ldh a, [hFF97]
	sub [hl]
	ldh [hFF9D], a
	ld hl, hFFB9
	ldh a, [hFF9E]
	sbc a, [hl]
	ldh [hFF9E], a
	ldh a, [hFF9D]
	add a, $28
	ldh a, [hFF9E]
	adc a, $00
	and a
	jr z, Jump_03_6c82
	jr Jump_03_6c91
Jump_03_6c82:
	ld hl, wC231
	add hl, de
	ld a, [hl]
	sub $10
	ldh [hFF98], a
	ld bc, $0003
	call Call_03_6cf1
Jump_03_6c91:
	pop af
	cp $27
	jr nz, Jump_03_6c9b
	call Call_2d66
	jr Jump_03_6c9f
Jump_03_6c9b:
	call Call_2da1
	ret
Jump_03_6c9f:
	ret

Call_03_6ca0:
	ld hl, hFFB8
	ld a, [wC265]
	sub [hl]
	ldh [hFFA3], a
	ld hl, hFFB9
	ld a, [wC266]
	sbc a, [hl]
	ldh [hFFA4], a
	ldh a, [hFFA3]
	add a, $30
	ldh a, [hFFA4]
	adc a, $00
	and a
	jr nz, Jump_03_6cc0
	scf
	ccf
	ret
Jump_03_6cc0:
	scf
	ret

Call_03_6cc2:
	ld hl, wC221
	add hl, de
	ld a, [hl]
	ldh [hFF97], a
	ld hl, wC229
	add hl, de
	ld a, [hl]
	ldh [hFF9E], a
	ld hl, hFFB8
	ldh a, [hFF97]
	sub [hl]
	ldh [hFF9D], a
	ld hl, hFFB9
	ldh a, [hFF9E]
	sbc a, [hl]
	ldh [hFF9E], a
	ldh a, [hFF9D]
	add a, $30
	ldh a, [hFF9E]
	adc a, $00
	and a
	ret nz
	ld hl, wC231
	add hl, de
	ld a, [hl]
	ldh [hFF98], a

Call_03_6cf1:
	ld d, b
	ld e, c
	ld a, $03
	call Call_1124
	ret

Call_03_6cf9:
	push de
	srl e
	ld hl, wC256
	add hl, de
	ld a, [hl]
	ld c, a
	pop de
	ld hl, wC246
	add hl, de
	ld a, [hli]
	ld e, a
	ld a, [hl]
	ld h, a
	ld l, e
	ld a, c
	ldh [rSVBK], a
	ldh a, [hFFA6]
	ld [hl], a
	xor a
	ldh [rSVBK], a
	ret
Data_03_6d16:
	db $01, $02, $01, $00, $03, $01, $01, $01, $01, $00, $00, $00, $00, $00, $00, $00
	db $00, $00, $00, $00, $00, $00, $00, $00, $01, $00, $00, $00, $00, $00, $00, $00
	db $00, $00, $09, $0a, $08, $02, $02, $04, $05, $05, $01, $01, $01, $01, $01, $01
	db $00, $00, $01, $01, $01, $00, $01, $00, $00, $01, $00, $01, $00, $01, $07, $07
	db $02, $02, $00, $01, $00, $00, $01, $01, $00, $00, $00, $00, $00, $00, $01, $01
	db $01, $01, $00, $00, $06, $02, $0b
	ds 24, $00
	db $01, $00, $00, $00, $00, $07, $07, $02, $02, $02, $07, $0c, $0d, $0e, $0f, $02
	db $07, $0d, $10, $11, $10, $0d, $0e, $0f, $12, $13, $01, $14, $15, $01, $01, $01
	db $00, $00, $00, $00, $00, $00, $16, $02, $05, $05, $01, $01
	ds 101, $00

Call_03_6e16:
	ld b, d
	ld c, e
	ld e, $06
	ldh a, [hFF98]
	cp $10
	jr c, Jump_03_6e22
	ld e, $07
Jump_03_6e22:
	ld a, e
	ldh [rSVBK], a
	ldh [hFFA6], a
	ldh a, [hFF98]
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
	ld a, [hl]
	ldh [hFF9F], a
	ld a, l
	ldh [hFFA0], a
	ld a, h
	ldh [hFFA1], a
	ld e, [hl]
	ld d, $00
	ld hl, Data_03_6d16
	add hl, de
	ld a, [hl]
	push af
	ld a, $00
	ldh [rSVBK], a
	ld hl, wC23E
	add hl, bc
	ldh a, [hFF9F]
	ld [hl], a
	ld hl, wC256
	add hl, bc
	ldh a, [hFFA6]
	ld [hl], a
	sla c
	ld hl, wC246
	add hl, bc
	ldh a, [hFFA0]
	ld [hli], a
	ldh a, [hFFA1]
	ld [hl], a
	ld a, c
	ldh [hFFA6], a
	pop af
	rst $00
JumpTable_03_6e77:
	dw Jump_03_6eac
	dw Jump_03_6ea5
	dw Jump_03_6ead
	dw Jump_03_6eca
	dw Jump_03_6ebb
	dw Jump_03_6ec2
	dw Jump_03_6eda
	dw Jump_03_6ee2
	dw Jump_03_6ef5
	dw Jump_03_6f03
	dw Jump_03_6f0b
	dw Jump_03_6eb5
	dw Jump_03_6eef
	dw Jump_03_6f13
	dw Jump_03_6f1c
	dw Jump_03_6f4b
	dw Jump_03_6f85
	dw Jump_03_6f8e
	dw Jump_03_6fa1
	dw Jump_03_6fb1
	dw Jump_03_6fba
	dw Jump_03_6fc3
	dw Jump_03_6ff8
Jump_03_6ea5:
	ld hl, wC20F

Call_03_6ea8:
	ldh a, [hFF9B]
	or [hl]
	ld [hl], a
Jump_03_6eac:
	ret
Jump_03_6ead:
	ld hl, wC210
	call Call_03_6ea8
	jr Jump_03_6ea5
Jump_03_6eb5:
	ld hl, wC219
	call Call_03_6ea8
Jump_03_6ebb:
	ld hl, wC212
	call Call_03_6ea8
	ret
Jump_03_6ec2:
	ld hl, wC213
	call Call_03_6ea8
	jr Jump_03_6ea5
Jump_03_6eca:
	ld a, [wC1C5]
	and a
	jr nz, Jump_03_6ed2
	jr Jump_03_6ead
Jump_03_6ed2:
	ld hl, wC211
	call Call_03_6ea8
	jr Jump_03_6ea5
Jump_03_6eda:
	ld hl, wC214
	call Call_03_6ea8
	jr Jump_03_6ea5
Jump_03_6ee2:
	ldh a, [hFF9F]
	cp $3f
	jr nz, Jump_03_6ee8
Jump_03_6ee8:
	ld hl, wC215
	call Call_03_6ea8
	ret
Jump_03_6eef:
	ld hl, wC21A
	call Call_03_6ea8
Jump_03_6ef5:
	ld hl, wC216
	call Call_03_6ea8
	ld hl, wC210
	call Call_03_6ea8
	jr Jump_03_6ea5
Jump_03_6f03:
	ld hl, wC217
	call Call_03_6ea8
	jr Jump_03_6ea5
Jump_03_6f0b:
	ld hl, wC218
	call Call_03_6ea8
	jr Jump_03_6ea5
Jump_03_6f13:
	ld hl, wC21B
	call Call_03_6ea8
	jp Jump_03_6ead
Jump_03_6f1c:
	ld a, [wC366]
	and a
	jr nz, Jump_03_6f40
	ld a, [wDA6A]
	xor $01
	and a
	jr z, Jump_03_6f35
Jump_03_6f2a:
	ld a, [wC375]
	bit 1, a
	jr nz, Jump_03_6f48
	and a
	jr nz, Jump_03_6f48
	ret
Jump_03_6f35:
	ld a, [wC375]
	bit 1, a
	jr nz, Jump_03_6f48
	and a
	jr z, Jump_03_6f48
	ret
Jump_03_6f40:
	ld a, [wDA6A]
	and a
	jr z, Jump_03_6f35
	jr Jump_03_6f2a
Jump_03_6f48:
	jp Jump_03_6ea5
Jump_03_6f4b:
	ld a, [wC366]
	and a
	jr nz, Jump_03_6f7d
	ld a, [wDA6A]
	xor $01
	and a
	jr z, Jump_03_6f66
Jump_03_6f59:
	ld a, [wC375]
	bit 1, a
	jr nz, Jump_03_6f48
	and a
	jp nz, Jump_03_6f7a
	jr Jump_03_6f71
Jump_03_6f66:
	ld a, [wC375]
	bit 1, a
	jr nz, Jump_03_6f48
	and a
	jp z, Jump_03_6f7a
Jump_03_6f71:
	ld hl, wC21C
	call Call_03_6ea8
	jp Jump_03_6ea5
Jump_03_6f7a:
	jp Jump_03_6ea5
Jump_03_6f7d:
	ld a, [wDA6A]
	and a
	jr z, Jump_03_6f66
	jr Jump_03_6f59
Jump_03_6f85:
	ld hl, wC21D
	call Call_03_6ea8
	jp Jump_03_6ead
Jump_03_6f8e:
	ldh a, [hFF9F]
	cp $3f
	jr nz, Jump_03_6f94
Jump_03_6f94:
	ld hl, wC215
	call Call_03_6ea8
	ld hl, wC21D
	call Call_03_6ea8
	ret
Jump_03_6fa1:
	ld a, [wC375]
	bit 1, a
	jr nz, Jump_03_6fae
	ld hl, wC21E
	call Call_03_6ea8
Jump_03_6fae:
	jp Jump_03_6ea5
Jump_03_6fb1:
	ld hl, wC21C
	call Call_03_6ea8
	jp Jump_03_6ea5
Jump_03_6fba:
	ld hl, wC21F
	call Call_03_6ea8
	jp Jump_03_6ea5
Jump_03_6fc3:
	ld a, [wC366]
	and a
	jr nz, Jump_03_6ff0
	ld a, [wDA6A]
	xor $01
	and a
	jr z, Jump_03_6fde
Jump_03_6fd1:
	ld a, [wC375]
	bit 1, a
	jr nz, Jump_03_6fed
	and a
	jp nz, Jump_03_6fec
	jr Jump_03_6fe9
Jump_03_6fde:
	ld a, [wC375]
	bit 1, a
	jr nz, Jump_03_6fed
	and a
	jp z, Jump_03_6fec
Jump_03_6fe9:
	jp Jump_03_6ea5
Jump_03_6fec:
	ret
Jump_03_6fed:
	jp Jump_03_6ea5
Jump_03_6ff0:
	ld a, [wDA6A]
	and a
	jr z, Jump_03_6fde
	jr Jump_03_6fd1
Jump_03_6ff8:
	ld hl, wC220
	call Call_03_6ea8
	jp Jump_03_6ea5

Call_03_7001:
	ld b, d
	ld c, e
	ld e, $06
	ldh a, [hFF98]
	cp $10
	jr c, Jump_03_700d
	ld e, $07
Jump_03_700d:
	ld a, e
	ldh [rSVBK], a
	ldh [hFFA6], a
	ldh a, [hFF98]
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
	ld a, [hl]
	push af
	ld a, $00
	ldh [rSVBK], a
	ld a, l
	ldh [hFFA0], a
	ld a, h
	ldh [hFFA1], a
	pop af
	ret
Data_03_703b:
	db $26, $27, $2a, $2d
Data_03_703f:
	db $29, $34, $29, $34

Call_03_7043:
	ld a, [wC1C1]
	cp $11
	ret z
	cp $04
	ret z
	cp $0e
	ret z
	cp $12
	ret z
	cp $03
	ret z
	call Call_03_70c2
	jr nc, Jump_03_7065
	ldh a, [hFFAA]
	cp $01
	ret nz
	ld a, [wC1E6]
	and a
	jr nz, Jump_03_7078
Jump_03_7065:
	ld a, $11
	ld [wC1C1], a
	ld a, $d0
	ld [wC1CF], a
	xor a
	ld [wC181], a
	inc a
	ld [wC1F3], a
	ret
Jump_03_7078:
	ld a, $12
	ld [wC1C1], a
	ld a, $96
	ld [wC1D1], a
	xor a
	ld [wC181], a
	ld a, [wC283]
	and a
	ret z
	ld a, [wC160]
	and a
	ret nz
	ld de, $0000
Jump_03_7093:
	ld hl, Data_03_703b
	add hl, de
	ld a, [wC162]
	cp [hl]
	jr z, Jump_03_70a5
	inc e
	ld a, e
	cp $04
	jr nz, Jump_03_7093
	jr Jump_03_70c1
Jump_03_70a5:
	ld hl, Data_03_703f
	add hl, de
	ld a, [wC3A5]
	cp [hl]
	jr c, Jump_03_70c1
	ld a, $67
	ldh [hFFF2], a
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	ld a, $03
	rst $10
	dwb Call_07_48e2
Jump_03_70c1:
	ret

Call_03_70c2:
	ldh a, [hFFC2]
	and $0f
	cp $02
	jr nz, Jump_03_70e2
	ld a, [wC1C5]
	and a
	jr nz, Jump_03_70d9
	ldh a, [hFFA9]
	cp $ee
	jr c, Jump_03_70e2
	scf
	ccf
	ret
Jump_03_70d9:
	ldh a, [hFFA9]
	cp $fd
	jr c, Jump_03_70e2
	scf
	ccf
	ret
Jump_03_70e2:
	scf
	ret

Call_03_70e4:
	ld a, [wC1A8]
	cp $02
	jr z, Jump_03_7122
	xor a
	ld [wC1D4], a
	ld a, $02
	ld [wC1C4], a
	ld a, $28
	ldh [hFFF3], a
	ld a, [wC1C5]
	and a
	jr nz, Jump_03_7110
	ld a, [wC1C2]
	ld [wC209], a
	ld a, [wC1C1]
	ld [wC1D9], a
	ld a, $07
	ld [wC1C1], a
	rst $18
Jump_03_7110:
	ld a, [wC1CE]
	and a
	jr nz, Jump_03_7121
	ld a, [wC1C1]
	ld [wC1D9], a
	ld a, $09
	ld [wC1C1], a
Jump_03_7121:
	rst $18
Jump_03_7122:
	ld a, [wD2F5]
	swap a
	sla a
	sla a
	sla a
	ld e, a
	ld d, $00
	ld hl, wC51C
	add hl, de
	ld [hl], $00
	ld hl, wC50C
	add hl, de
	ld [hl], $02
	ld a, $28
	ldh [hFFF3], a
	ld hl, wC50D
	add hl, de
	ld a, [hl]
	and a
	jr nz, Jump_03_7161
	ld hl, wC50A
	add hl, de
	ld a, [hl]
	ld hl, wC551
	add hl, de
	ld [hl], a
	ld hl, wC509
	add hl, de
	push hl
	ld a, [hl]
	ld hl, wC521
	add hl, de
	ld [hl], a
	pop hl
	ld [hl], $07
	rst $18
Jump_03_7161:
	ld hl, wC516
	add hl, de
	ld a, [hl]
	and a
	jr nz, Jump_03_7177
	ld hl, wC509
	add hl, de
	push hl
	ld a, [hl]
	ld hl, wC521
	add hl, de
	ld [hl], a
	pop hl
	ld [hl], $09
Jump_03_7177:
	rst $18

Call_03_7178:
	ld hl, hFFA7
	ld a, [wC1A8]
	cp $02
	jr z, Jump_03_719b
	ld a, [wC162]
	cp $20
	jr nc, Jump_03_719b
	and $03
	cp $03
	jr nz, Jump_03_719b
	ld a, $20
	ld [hli], a
	xor a
	ld [hli], a
	ld a, $70
	ld [hli], a
	ld [hl], $00
	jr Jump_03_71bf
Jump_03_719b:
	ld a, $20
	ld [hli], a
	xor a
	ld [hli], a
	ldh a, [hFFC2]
	and $f0
	ld [hli], a
	ld [hl], $00
	jr Jump_03_71bf

Call_03_71a9:
	ld hl, hFFA9
	ldh a, [hFFA8]
	and a
	jr z, Jump_03_71b8
	ld a, $d0
	ld [hli], a
	ld [hl], $00
	jr Jump_03_71bf
Jump_03_71b8:
	ldh a, [hFFC2]
	and $f0
	ld [hli], a
	ld [hl], $00
Jump_03_71bf:
	ld a, $02
	ld [wC1C3], a
	ret

Call_03_71c5:
	xor a
	ld [wC167], a

Call_03_71c9:
	xor a
	ld [wC1FE], a
	ld [wC1FF], a
	ld [wC1C9], a
	ld [wC1C1], a
	ld [wC1C2], a
	ld [wC1CF], a
	ld [wC1D0], a
	ld [wC1D4], a
	ld [wC1D5], a
	ldh [hFFAB], a
	ldh [hFFAC], a
	ldh [hFFAD], a
	ldh [hFFAE], a
	ld [wC200], a
	ld [wC1D3], a
	ld [wC1FD], a
	ld [wC1D8], a
	ld [wC1DA], a
	ld [wC1DB], a
	ld [wC1DC], a
	ld [wC1DD], a
	ld [wC1EC], a
	ld [wC1E9], a
	ld [wC1EA], a
	ld [wC1E7], a
	ld [wC25F], a
	ld [wC260], a
	ld [wC261], a
	ld [wC264], a
	ld [wC26B], a
	ld [wC26C], a
	ld [wC26D], a
	ld [wC26E], a
	ld [wC26F], a
	ld [wC270], a
	ld [wC271], a
	ld [wC272], a
	ld [wC273], a
	ld [wC274], a
	ld [wC275], a
	ld [wC276], a
	ld [wC277], a
	ld [wC278], a
	ld [wC279], a
	ld [wC27A], a
	ld [wC1DE], a
	ld [wC1E3], a
	ld [wC1E4], a
	ld [wC1E6], a
	ld [wC1F5], a
	ld [wC1F6], a
	ld [wC1ED], a
	ld [wC1EE], a
	ld [wC1F7], a
	ld [wC28D], a
	ld [wC1F3], a
	ld [wC1E8], a
	ld [wC36A], a
	ld [wC375], a
	ld [wC3AB], a
	ld [wC1FA], a
	ld [wC207], a
	ld [wC20A], a
	ld [wC1C6], a
	ld [wC20D], a
	ld [wC3E9], a
	ld [wC3EA], a
	ret
	db $00, $7c, $00, $7f, $c0, $7d, $40, $7c, $80, $7c, $00, $7e, $80, $7d, $40, $7e
	db $c0, $7c, $00, $7d, $40, $7d, $00, $7c, $80, $7e, $00, $82, $c0, $7e, $00, $77
	db $40, $7f, $40, $7d, $00, $70, $00, $74, $80, $73, $80, $70, $00, $71, $00, $7a
	db $00, $73, $00, $75, $80, $71, $00, $72, $80, $72, $80, $74, $80, $75, $00, $76
	db $80, $76, $00, $77, $00, $7a, $80, $7a
Data_03_72d8:
	db $00, $76, $00, $76, $00, $79, $80, $77, $00, $78, $00, $7a, $80, $78, $00, $75
	db $00, $76, $80, $79, $80, $79, $80, $74, $80, $75, $00, $76, $80, $79, $00, $77
	db $00, $76, $00, $76
Data_03_72fc:
	db $90, $72, $b4, $72, $10, $08, $00, $2c, $10, $00, $02, $2c, $10, $00, $00, $0c
	db $10, $08, $02, $0c, $10, $08, $08, $2b, $10, $00, $0a, $2b, $10, $00, $08, $0b
	db $10, $08, $0a, $0b, $00, $08, $00, $2c, $00, $00, $02, $2c, $10, $08, $04, $2c
	db $10, $00, $06, $2c, $00, $00, $00, $0c, $00, $08, $02, $0c, $10, $00, $04, $0c
	db $10, $08, $06, $0c, $00, $08, $08, $2b, $00, $00, $0a, $2b, $10, $08, $0c, $2b
	db $10, $00, $0e, $2b, $00, $00, $08, $0b, $00, $08, $0a, $0b, $10, $00, $0c, $0b
	db $10, $08, $0e, $0b
Data_03_7360:
	db $00, $73, $20, $73
Data_03_7364:
	db $08, $10
Data_03_7366:
	db $02, $04
Data_03_7368:
	db $18, $c0, $28, $c0
Data_03_736c:
	db $af, $ff, $64, $c3

Call_03_7370:
	ldh a, [hFF97]
	call Call_03_7384
	rst $18

Call_03_7376:
	xor a
	ld [wC369], a
	jr Call_03_7384

Call_03_737c:
	push af
	ld a, [wC1E3]
	ld [wC369], a
	pop af

Call_03_7384:
	ld [wC363], a
	ld a, [wC1D5]
	and $01
	jp nz, Jump_03_7460
	ldh a, [hFFA9]
	add a, $11
	ld e, a
	ldh a, [hFFAA]
	adc a, $00
	ld d, a
	ld hl, hFFBA
	ld a, e
	sub [hl]
	ldh [hFF98], a
	ld hl, hFFBB
	ld a, d
	sbc a, [hl]
	cp $00
	jr z, Jump_03_73b5
	cp $ff
	jp nz, Jump_03_7460
	ldh a, [hFF98]
	cp $c0
	jp c, Jump_03_7460
Jump_03_73b5:
	ld hl, hFFB8
	ldh a, [hFFA7]
	sub [hl]
	ldh [hFF99], a
	ld hl, hFFB9
	ldh a, [hFFA8]
	sbc a, [hl]
	ldh [hFF9A], a
	ldh a, [hFF99]
	add a, $08
	ldh [hFF97], a
	ldh a, [hFF9A]
	adc a, $00
	ld d, a
	ldh a, [hFF97]
	add a, $10
	ld e, a
	ld a, d
	adc a, $00
	and a
	jp nz, Jump_03_7460
	ld a, e
	cp $b8
	jp nc, Jump_03_7460
	ld a, [wC363]
	swap a
	ld c, a
	ld b, $00
	ld a, [wC1C3]
	ld e, a
	sla e
	sla e
	ld a, [wC1C5]
	and a
	jp z, Jump_03_73fd
	sla e
	sla c
Jump_03_73fd:
	ld l, e
	ld h, $00
	add hl, bc
	push hl
	ld hl, Data_03_7364
	ld a, [wC1C5]
	ld e, a
	ld d, $00
	add hl, de
	ld b, [hl]
	ld hl, Data_03_7360
	ld d, $00
	ld a, [wC1C5]
	sla a
	ld e, a
	add hl, de
	ld a, [hli]
	ld e, a
	ld d, [hl]
	pop hl
	add hl, de
	push hl
	ld a, [wC369]
	ld e, a
	sla e
	ld d, $00
	ld hl, Data_03_7368
	add hl, de
	ld a, [hli]
	ld e, a
	ld d, [hl]
	pop hl
	push de
Jump_03_7430:
	ld a, [hli]
	ld [de], a
	inc de
	dec b
	jr nz, Jump_03_7430
	ld hl, Data_03_7366
	ld a, [wC1C5]
	ld d, $00
	ld e, a
	add hl, de
	ld d, [hl]
	ld e, $00
	ld a, [wC1E3]
	and a
	jr z, Jump_03_744b
	ld e, $80
Jump_03_744b:
	ldh a, [hFF98]
	ld b, a
	ldh a, [hFF97]
	ld c, a
	pop hl
Jump_03_7452:
	ld a, [hl]
	add a, b
	ld [hli], a
	ld a, [hl]
	add a, c
	ld [hli], a
	inc hl
	ld a, [hl]
	or e
	ld [hli], a
	dec d
	jp nz, Jump_03_7452
Jump_03_7460:
	ld a, [wC1C5]
	and a
	jr z, Jump_03_7492
	ld a, [wC1F7]
	and a
	jr z, Jump_03_7492
	ld a, [wC1C2]
	cp $08
	jr z, Jump_03_7487
	cp $10
	jr z, Jump_03_7487
	cp $11
	jr z, Jump_03_7487
	cp $09
	jr z, Jump_03_7487
	cp $0a
	jr z, Jump_03_7487
	cp $0e
	jr nz, Jump_03_748d
Jump_03_7487:
	ldh a, [hJoypadHeld]
	and $30
	jr nz, Jump_03_7492
Jump_03_748d:
	ld hl, Data_03_72d8
	jr Jump_03_74a2
Jump_03_7492:
	ld hl, Data_03_72fc
	ld a, [wC1C5]
	sla a
	ld e, a
	ld d, $00
	add hl, de
	ld a, [hli]
	ld d, [hl]
	ld l, a
	ld h, d
Jump_03_74a2:
	ld a, [wC1C2]
	sla a
	ld e, a
	ld d, $00
	add hl, de
	ld a, [hli]
	ldh [hFF97], a
	ld a, [hl]
	ldh [hFF98], a
	ld a, [wC363]
	ld e, a
	sla e
	ld hl, Data_03_736c
	add hl, de
	ld e, [hl]
	inc hl
	ld d, [hl]
	ld l, e
	ld h, d
	ldh a, [hFF97]
	ld [hli], a
	ldh a, [hFF98]
	ld [hl], a
	ret

Call_03_74c7:
	call Call_03_5a3c
	rst $18
Jump_03_74cb:
	call Call_03_74cf
	ret

Call_03_74cf:
	ld a, [wC1D3]
	rst $00
JumpTable_03_74d3:
	dw Jump_03_74d7
	dw Jump_03_75e4
Jump_03_74d7:
	ld a, $01
	ld [wC1E3], a
	xor a
	ldh [hFFAC], a
	ldh [hFFAE], a
	ld [wC200], a
	ld [wC1DD], a
	ld a, $10
	ld [wC25E], a
	call Call_03_5680
	call Call_03_61df
	call Call_03_5a14
	ld hl, wC1E2
	ldh a, [hFFA8]
	cp [hl]
	jr nz, Jump_03_7553
	ld hl, wC1E1
	ldh a, [hFFA7]
	cp [hl]
	jr c, Jump_03_7553
	ld hl, wC1D1
	ld [hl], $24
	ld a, [wC162]
	ld d, a
	ld e, $34
	ld a, [wC160]
	and a
	jr z, Jump_03_7518
	ld e, $62
Jump_03_7518:
	ld a, d
	cp e
	jr nz, Jump_03_751e
	ld [hl], $96
Jump_03_751e:
	ld a, $01
	ld [wC1D3], a
	ret
Jump_03_7524:
	call Call_03_7528
	ret

Call_03_7528:
	ld a, [wC1D3]
	rst $00
JumpTable_03_752c:
	dw Jump_03_7532
	dw Jump_03_7554
	dw Jump_03_75e4
Jump_03_7532:
	ld a, $01
	ld [wC1E3], a
	ld a, $18
	ldh [hFFAC], a
	call Call_03_59e4
	call Call_03_5a14
	ld hl, wC1E1
	ldh a, [hFFA9]
	cp [hl]
	jr c, Jump_03_7553
	ld a, $24
	ld [wC1D1], a
	ld a, $02
	ld [wC1D3], a
Jump_03_7553:
	ret
Jump_03_7554:
	ld a, $01
	ld [wC1E3], a
	ld a, [wC1D1]
	cp $00
	jr z, Jump_03_7576
	dec a
	ld [wC1D1], a
	cp $01
	jr nz, Jump_03_75ad
	ld a, $25
	ldh [hFFF3], a
	ld de, $0020
	ld a, $01
	call Call_10b2
	jr Jump_03_75ad
Jump_03_7576:
	ld a, $f0
	ldh [hFFAC], a
	call Call_03_59e4
	call Call_03_5a14
	ld hl, wC1E1
	ldh a, [hFFA9]
	cp [hl]
	jr nc, Jump_03_75ad
	xor a
	ld [wC1F3], a
	ld [wC1D3], a
	ld [wC1C1], a
	ld [wC1E3], a
	ld [wC1D1], a
	ld [wC170], a
	ldh [hFFAC], a
	ldh [hFFAE], a
	ld [wC200], a
	ldh [hFFAB], a
	ldh [hFFAD], a
	ld [wC1FD], a
	inc a
	ld [wC181], a
Jump_03_75ad:
	ret
Data_03_75ae:
	db $01, $30, $0d
Data_03_75b1:
	db $10, $0b, $48, $0b, $88, $0b, $00, $00, $10, $03, $48, $03, $88, $03, $00, $00
	db $00, $0d
Data_03_75c3:
	db $0c, $08, $04, $00, $1c, $18, $14, $00, $10
Data_03_75cc:
	db $01, $35, $36, $08, $43, $11, $44, $4d
Data_03_75d4:
	db $0d, $03, $05, $0f, $01, $0c, $03, $01
Data_03_75dc:
	db $04, $08, $0c, $00, $14, $18, $1c, $10
Jump_03_75e4:
	ld a, [wC1D1]
	dec a
	ld [wC1D1], a
	jp nz, Jump_03_7688
	ld a, [wC283]
	and a
	jr nz, Jump_03_7613
	ld c, $03
	ld hl, Data_03_75ae
	ld a, [wC160]
	and a
	jr z, Jump_03_7604
	ld hl, Data_03_75cc
	ld c, $08
Jump_03_7604:
	ld de, $0000
Jump_03_7607:
	ld a, [wC162]
	cp [hl]
	jr z, Jump_03_7633
	inc hl
	inc e
	ld a, e
	cp c
	jr nz, Jump_03_7607
Jump_03_7613:
	ld l, $34
	ld a, [wC160]
	and a
	jr z, Jump_03_761d
	ld l, $62
Jump_03_761d:
	ld a, [wC162]
	cp l
	jr z, Jump_03_7628
	ld a, $0d
	ldh [hGameState], a
	ret
Jump_03_7628:
	ld a, [wC163]
	ld [wC162], a
	ld a, $09
	ldh [hGameState], a
	ret
Jump_03_7633:
	ld a, [wC160]
	and a
	jr nz, Jump_03_7689
	sla e
	sla e
	sla e
	ld hl, Data_03_75b1
	add hl, de
	inc hl
	ld a, [hli]
	ld c, a
	ldh a, [hFFA8]
	cp c
	jr nz, Jump_03_7613
	cp $0d
	jr z, Jump_03_7663
	ldh a, [hFFA7]
	sub [hl]
	bit 7, a
	jr nz, Jump_03_7663
	inc hl
	inc hl
	inc e
	inc e
	ldh a, [hFFA7]
	sub [hl]
	bit 7, a
	jr nz, Jump_03_7663
	inc e
	inc e
Jump_03_7663:
	srl e
	ld hl, Data_03_75c3
	add hl, de
	ld a, [hl]
	ld [wC163], a
Jump_03_766d:
	ld a, $07
	ldh [hGameState], a
	ld hl, wC164
	ld [hl], $ff
	inc hl
	ld [hl], $01
	xor a
	ld [wC28E], a
	ld [wC1B7], a
	ld [wC1EF], a
	ld a, $ff
	ld [wDE68], a
Jump_03_7688:
	ret
Jump_03_7689:
	ld hl, Data_03_75d4
	add hl, de
	ld a, [hl]
	ld c, a
	ldh a, [hFFA8]
	cp c
	jp nz, Jump_03_7613
	ld hl, Data_03_75dc
	add hl, de
	ld a, [hl]
	ld [wC163], a
	jr Jump_03_766d

Call_03_769f:
	ld a, [wC160]
	and a
	jr z, Jump_03_76ab
	ldh a, [hFFA8]
	and $f0
	jr nz, Jump_03_76ed
Jump_03_76ab:
	ld de, $000c
Jump_03_76ae:
	ld hl, wD2FA
	add hl, de
	ld a, [hl]
	cp $ff
	jr z, Jump_03_76c5
	inc hl
	inc hl
	inc hl
	ld a, [hl]
	ld hl, hFFA8
	and $f0
	swap a
	cp [hl]
	jr z, Jump_03_76f0
Jump_03_76c5:
	dec e
	dec e
	dec e
	dec e
	bit 7, e
	jr z, Jump_03_76ae
	ld de, $0000
	ld a, [wC283]
	and a
	jr z, Jump_03_76f0
	ld de, $0004
	ld a, [wC162]
	cp $01
	jr z, Jump_03_76f0
	ld de, $0008
	cp $0d
	jr nz, Jump_03_76ed
	ldh a, [hFFA8]
	cp $03
	jr nz, Jump_03_76f0
Jump_03_76ed:
	ld de, $0000
Jump_03_76f0:
	ld hl, wD2FA
	add hl, de
	ld a, [hli]
	ld [wC162], a
	ld a, [hli]
	ldh [hFFB9], a
	ldh [hFFA8], a
	ld [wC1EE], a
	xor a
	ldh [hFFB8], a
	ldh [hFFAA], a
	ld a, [hl]
	and $0f
	swap a
	ldh [hFFA7], a
	ld a, [hli]
	and $f0
	ldh [hFFA9], a
	call Call_03_7725
	ld a, [wC1ED]
	add a, $60
	ld [wC1ED], a
	ld a, [wC1EE]
	adc a, $00
	ld [wC1EE], a
	ret

Call_03_7725:
	ld a, [hl]
	and $0f
	rst $00
JumpTable_03_7729:
	dw Jump_03_772f
	dw Jump_03_7740
	dw Jump_03_7773
Jump_03_772f:
	ld a, [wC162]
	cp $15
	jr nz, Jump_03_773a
	ld a, $38
	ldh [hFFBA], a
Jump_03_773a:
	ld a, $01
	ld [wC181], a
	ret
Jump_03_7740:
	xor a
	ld [wC181], a
	inc a
	ld [wC170], a
	ld [wC1E3], a
	ld [wC1D3], a
	ld [wC1F3], a
	ld a, $0b
	ld [wC1C1], a
	ldh a, [hFFA9]
	sub $1d
	ld [wC1E1], a
	ld a, $40
	ld [wC1D1], a
	ldh a, [hFFA7]
	add a, $08
	ldh [hFFA7], a
	ldh a, [hFFA8]
	adc a, $00
	ldh [hFFA8], a
	ld a, $70
	ldh [hFFBA], a
	ret
Jump_03_7773:
	ld a, [wC163]
	ld e, a
	ld d, $00
	ld a, [wC160]
	and a
	jr z, Jump_03_7783
	ld a, e
	add a, $20
	ld e, a
Jump_03_7783:
	ld hl, Data_03_4a46
	add hl, de
	ld a, [hl]
	ld [wC1EF], a
	xor a
	ldh [hFFB8], a
	ldh [hFFB9], a
	ldh [hFFBB], a
	ld [wC3A5], a
	ld [wC181], a
	ldh [hFFA9], a
	inc a
	ld [wC170], a
	ld [wC1D3], a
	ld [wC1E6], a
	ldh [hFFAA], a
	ld a, $70
	ldh [hFFBA], a
	ld a, $0e
	ld [wC1C1], a
	ldh a, [hFFA7]
	sub $0a
	ldh [hFFA7], a
	ldh a, [hFFA8]
	sbc a, $00
	ldh [hFFA8], a
	ld a, $07
	ld [wC1C2], a
	ld a, $02
	ld [wC1C3], a
	ld a, [wC160]
	and a
	jr z, Jump_03_77de
	ld a, [wC162]
	cp $4f
	jr z, Jump_03_77da
	cp $44
	jr z, Jump_03_77da
	cp $35
	jr nz, Jump_03_77de
Jump_03_77da:
	xor a
	ld [wC1E6], a
Jump_03_77de:
	ret

Call_03_77df:
	ld hl, wC501
	jr Jump_03_77e7

Call_03_77e4:
	ld hl, wC581
Jump_03_77e7:
	ldh a, [hFFA7]
	ld [hli], a
	ldh a, [hFFA8]
	ld [hli], a
	ldh a, [hFFA9]
	ld [hli], a
	ldh a, [hFFAA]
	ld [hli], a
	ldh a, [hFFAB]
	ld [hli], a
	ldh a, [hFFAC]
	ld [hli], a
	ldh a, [hFFAD]
	ld [hli], a
	ldh a, [hFFAE]
	ld [hli], a
	ld de, $0000
Jump_03_7802:
	ld c, l
	ld b, h
	ld hl, wC1C1
	add hl, de
	ld a, [hl]
	ld l, c
	ld h, b
	ld [hli], a
	inc e
	ld a, e
	cp $4d
	jr nz, Jump_03_7802
	ret

Call_03_7813:
	call Call_03_7817
	rst $18

Call_03_7817:
	ld hl, wC501
	jr Jump_03_781f

Call_03_781c:
	ld hl, wC581
Jump_03_781f:
	ld a, [hli]
	ldh [hFFA7], a
	ld a, [hli]
	ldh [hFFA8], a
	ld a, [hli]
	ldh [hFFA9], a
	ld a, [hli]
	ldh [hFFAA], a
	ld a, [hli]
	ldh [hFFAB], a
	ld a, [hli]
	ldh [hFFAC], a
	ld a, [hli]
	ldh [hFFAD], a
	ld a, [hli]
	ldh [hFFAE], a
	ld de, $0000
Jump_03_783a:
	ld a, [hli]
	ld c, l
	ld b, h
	ld hl, wC1C1
	add hl, de
	ld [hl], a
	ld l, c
	ld h, b
	inc e
	ld a, e
	cp $4d
	jr nz, Jump_03_783a
	ret
Data_03_784b:
	db $00, $4b, $40, $4b, $80, $4b, $c0, $4b
Data_03_7853:
	db $40, $4c, $50, $4c, $60, $4c, $70, $4c
Data_03_785b:
	db $00, $4c, $10, $4c, $20, $4c, $30, $4c

Call_03_7863:
	ld a, [wC283]
	and a
	jr z, Jump_03_788f
	ldh a, [hFrameCounter]
	and $03
	and a
	jr nz, Jump_03_788f
	ld a, [wC385]
	inc a
	and $03
	ld [wC385], a
	sla a
	ld e, a
	ld d, $00
	ld hl, Data_03_784b
	add hl, de
	ld a, [hli]
	ld [wC377], a
	ld a, [hl]
	ld [wC378], a
	ld a, $01
	ld [wC376], a
Jump_03_788f:
	ldh a, [hFrameCounter]
	and $0f
	and a
	jr nz, Jump_03_78b5
	ld a, [wC380]
	inc a
	and $03
	ld [wC380], a
	sla a
	ld e, a
	ld d, $00
	ld hl, Data_03_785b
	add hl, de
	ld a, [hli]
	ld [wC37E], a
	ld a, [hl]
	ld [wC37F], a
	ld a, $01
	ld [wC37D], a
Jump_03_78b5:
	ldh a, [hFrameCounter]
	and $07
	and a
	jr nz, Jump_03_78db
	ld a, [wC37C]
	inc a
	and $03
	ld [wC37C], a
	sla a
	ld e, a
	ld d, $00
	ld hl, Data_03_7853
	add hl, de
	ld a, [hli]
	ld [wC37A], a
	ld a, [hl]
	ld [wC37B], a
	ld a, $01
	ld [wC379], a
Jump_03_78db:
	ret
Data_03_78dc:
	db $00, $48, $40, $48, $80, $48, $c0, $48, $00, $49, $40, $49, $80, $49, $c0, $49
	db $00, $4a, $40, $4a, $80, $4a, $c0, $4a
Data_03_78f4:
	db $00, $06

Call_03_78f6:
	ld a, [wC3A2]
	bit 0, a
	ret z
	ld hl, wC38D
	ld a, [hl]
	cp $01
	jr z, Jump_03_7906
	jr Jump_03_790d
Jump_03_7906:
	ld hl, wC384
	ld a, [hl]
	and a
	jr z, Jump_03_790f
Jump_03_790d:
	dec [hl]
	ret
Jump_03_790f:
	ld [hl], $3c
	push hl
	ld a, [wC3E7]
	ld e, a
	ld d, $00
	ld hl, Data_03_78f4
	add hl, de
	ld e, [hl]
	pop hl
	ld a, [wC385]
	inc a
	cp $0c
	jr c, Jump_03_7927
	xor a
Jump_03_7927:
	ld [wC385], a
	cp $00
	jr z, Call_03_794c
	cp $01
	jr z, Jump_03_7946
	cp $02
	jr z, Jump_03_7946
	cp $06
	jr z, Call_03_794c
	cp $07
	jr z, Jump_03_7946
	cp $08
	jr z, Jump_03_7946
	ld [hl], $04
	jr Call_03_794c
Jump_03_7946:
	push af
	ld a, $47
	ldh [hFFF2], a
	pop af

Call_03_794c:
	push af
	add a, e
	cp $0c
	jr c, Jump_03_7954
	sub $0c
Jump_03_7954:
	sla a
	ld e, a
	ld d, $00
	ld hl, Data_03_78dc
	add hl, de
	ld a, [hli]
	ld [wC386], a
	ld a, [hl]
	ld [wC387], a
	ld a, $01
	ld [wC388], a
	pop af
	cp $03
	jr z, Jump_03_7972
	cp $09
	ret nz
Jump_03_7972:
	ld a, $60
	ldh [hFFF2], a
	ld a, $01
	ldh [hFF9B], a
	ld a, $03
	rst $10
	dwb Call_07_4022
	ret

Call_03_7981:
	ld a, [wC3A2]
	bit 0, a
	jr nz, Jump_03_7989
	ret
Jump_03_7989:
	ld a, $3c
	ld [wC384], a
	ld a, [wC3E7]
	ld e, a
	ld d, $00
	ld hl, Data_03_78f4
	add hl, de
	ld e, [hl]
	sla e
	ld hl, Data_03_78dc
	add hl, de
	ld a, [hli]
	ld [wC386], a
	ld a, [hl]
	ld [wC387], a
	ld a, $01
	ld [wC388], a
	ret

Call_03_79ad:
	ld hl, wC1F8
	ld a, [hl]
	and a
	jr z, Jump_03_79cb
	ld a, [wC1F9]
	and a
	jr z, Jump_03_79c2
	ld a, [wC1F9]
	dec a
	ld [wC1F9], a
	ret
Jump_03_79c2:
	ld a, $08
	ld [wC1F9], a
	dec [hl]
	call Call_2d66
Jump_03_79cb:
	ret

Call_03_79cc:
	call Call_03_59e4
	rst $18
	ds 1584, $00
