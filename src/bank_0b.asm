; Disassembled from Super Mario Bros. Deluxe (USA, Europe)
SECTION "ROM Bank $0b", ROMX[$4000], BANK[$0b]


Call_0b_4000:
	ld a, [wC1A8]
	cp $07
	jr nz, Jump_0b_401e
	ld a, [wC38D]
	and a
	jr z, Jump_0b_401e
	ld a, [wC1C1]
	cp $05
	jr z, Jump_0b_401e
	ld hl, wC3AE
	ld e, [hl]
	inc hl
	ld d, [hl]
	inc de
	ld [hl], d
	dec hl
	ld [hl], e
Jump_0b_401e:
	ret

Call_0b_401f:
	xor a
	ld [wC3AE], a
	ld [wC3AF], a
	ret

Call_0b_4027:
	ld a, [wC1A8]
	cp $02
	jr z, Jump_0b_4047
	ld a, $03
	ld [wC1C1], a
	ld a, $e0
	ldh [hFFAC], a
	ld a, $18
	ld [wC1CF], a
	xor a
	ldh [hFFAB], a
	ld [wC1C5], a
	inc a
	ld [wC1F3], a
	ret
Jump_0b_4047:
	ld a, $03
	ld [wC509], a
	ld [wC589], a
	ld a, $e0
	ld [wC506], a
	ld [wC586], a
	ld a, $18
	ld [wC517], a
	ld [wC597], a
	xor a
	ld [wC505], a
	ld [wC585], a
	ld [wC50D], a
	ld [wC58D], a
	inc a
	ld [wC53B], a
	ld [wC5BB], a
	ret

Call_0b_4074:
	ld a, [wC1A8]
	cp $02
	jp z, Jump_0b_40ff

Call_0b_407c:
	ld a, [wC1D5]
	and a
	jr nz, Jump_0b_40fe
	ld a, [wC1F3]
	and a
	jr nz, Jump_0b_40fe
	ld a, [wC1C1]
	cp $09
	jr z, Jump_0b_40fe
	cp $06
	jr z, Jump_0b_40fe
	cp $03
	jr z, Jump_0b_40fe
	cp $04
	jr z, Jump_0b_40fe
	cp $0b
	jr z, Jump_0b_40fe
	cp $08
	jr z, Jump_0b_40fe
	ld a, [wC1C5]
	and a
	jr z, Jump_0b_40d8
	xor a
	ld [wC1D4], a
	ld a, $06
	ld [wC1C1], a
	ld a, $04
	ld [wC1C4], a
	ld a, $a0
	ld [wC1D5], a
	ld a, [wC1CE]
	push af
	xor a
	ld [wC1CE], a
	call Call_0b_4222
	pop af
	ld [wC1CE], a
	ld a, $25
	ldh [hFFF3], a
	ld de, $0030
	ld a, $01
	call Call_10b2
	rst $18
Jump_0b_40d8:
	ld a, $03
	ld [wC1C1], a
	ld a, $c8
	ldh [hFFAC], a
	xor a
	ldh [hFFAE], a
	ld [wC200], a
	ldh [hFFAB], a
	ldh [hFFAD], a
	ld [wC1FD], a
	ld [wC181], a
	inc a
	ld [wC1F3], a
	ld a, $30
	ld [wC1CF], a
	ld a, $49
	ldh [hFFF2], a
Jump_0b_40fe:
	rst $18
Jump_0b_40ff:
	ld a, [wD2F5]
	swap a
	sla a
	sla a
	sla a
	ld e, a
	ld d, $00
	ld hl, wC51D
	add hl, de
	ld a, [hl]
	and a
	jp nz, Jump_0b_4199
	ld hl, wC53B
	add hl, de
	ld a, [hl]
	and a
	jr nz, Jump_0b_4199
	ld hl, wC509
	add hl, de
	ld a, [hl]
	cp $09
	jr z, Jump_0b_4199
	cp $06
	jr z, Jump_0b_4199
	cp $03
	jr z, Jump_0b_4199
	cp $04
	jr z, Jump_0b_4199
	cp $0b
	jr z, Jump_0b_4199
	ld hl, wC50D
	add hl, de
	ld a, [hl]
	and a
	jr z, Jump_0b_417d
	ld hl, wC51C
	add hl, de
	ld [hl], $00
	ld hl, wC509
	add hl, de
	ld [hl], $06
	ld hl, wC50C
	add hl, de
	ld [hl], $04
	ld hl, wC51D
	add hl, de
	ld [hl], $a0
	ld a, [wD2F5]
	ld [wC366], a
	ld a, [wC1CE]
	push af
	xor a
	ld [wC1CE], a
	call Call_0b_4222
	pop af
	ld [wC1CE], a
	ld a, $25
	ldh [hFFF3], a
	ld a, e
	and a
	jr nz, Jump_0b_4199
	ld de, $0030
	ld a, $01
	call Call_10b2
	rst $18
Jump_0b_417d:
	ld hl, wC509
	add hl, de
	ld [hl], $03
	ld hl, wC506
	add hl, de
	ld [hl], $c8
	ld hl, wC505
	add hl, de
	ld [hl], $00
	ld hl, wC517
	add hl, de
	ld [hl], $30
	ld a, $49
	ldh [hFFF2], a
Jump_0b_4199:
	rst $18
Data_0b_419a:
	db $e0, $7d, $ff, $7f, $df, $0a, $1b, $00, $e0, $7d, $ff, $7f, $df, $0a, $00, $0a
	db $e0, $7d, $df, $0a, $ae, $01, $1b, $00, $e0, $7d, $1f, $4f, $33, $01, $00, $00
	db $e0, $7d, $ff, $7f, $df, $0a, $00, $0a, $e0, $7d, $ff, $7f, $df, $0a, $1b, $00
	db $e0, $7d, $df, $0a, $ae, $01, $c0, $02, $e0, $7d, $1f, $4f, $33, $01, $00, $00
	db $e0, $7d, $e0, $7d, $e0, $7d, $e0, $7d, $e0, $7d, $e0, $7d, $e0, $7d, $e0, $7d
	db $e0, $7d, $df, $0a, $1b, $00, $9f, $5b, $e0, $7d, $e0, $7d, $e0, $7d, $e0, $7d
	db $e0, $7d, $e0, $7d, $e0, $7d, $e0, $7d, $e0, $7d, $e0, $7d, $e0, $7d, $e0, $7d
	db $e0, $7d, $df, $0a, $00, $0a, $ff, $7f, $e0, $7d, $e0, $7d, $e0, $7d, $e0, $7d
Data_0b_421a:
	db $12, $52, $32, $72

Call_0b_421e:
	call Call_0b_4222
	rst $18

Call_0b_4222:
	ld a, [wC1A8]
	cp $02
	jr z, Jump_0b_4260
	ld a, [wC383]
	sla a
	ld e, a
Jump_0b_422f:
	ld a, [wC1CE]
	add a, e
	ld e, a
	ld d, $00
	ld hl, Data_0b_421a
	add hl, de
Jump_0b_423a:
	ld a, [hl]
	ld l, a
	ld h, $00
	ld de, Data_0b_419a
	add hl, de
	ld a, [hli]
	ld [wDFE2], a
	ld a, [hli]
	ld [wDFE3], a
	ld a, [hli]
	ld [wDFE4], a
	ld a, [hli]
	ld [wDFE5], a
	ld a, [hli]
	ld [wDFE6], a
	ld a, [hl]
	ld [wDFE7], a
	ld hl, wC179
	set 0, [hl]
	ret
Jump_0b_4260:
	ld hl, wC366
	ld a, [wDA6A]
	xor $01
	xor [hl]
	jr nz, Call_0b_426f

Call_0b_426b:
	ld e, $00
	jr Jump_0b_422f

Call_0b_426f:
	ld e, $02
	ld a, [wC1CE]
	add a, e
	ld e, a
	ld d, $00
	ld hl, Data_0b_421a
	add hl, de
Jump_0b_427c:
	ld a, [hl]
	ld l, a
	ld h, $00
	ld de, Data_0b_419a
	add hl, de
	ld a, [hli]
	ld [wDFDA], a
	ld a, [hli]
	ld [wDFDB], a
	ld a, [hli]
	ld [wDFDC], a
	ld a, [hli]
	ld [wDFDD], a
	ld a, [hli]
	ld [wDFDE], a
	ld a, [hl]
	ld [wDFDF], a
	ld hl, wC179
	set 0, [hl]
	ret

Call_0b_42a2:
	call Call_0b_426b
	rst $18

Call_0b_42a6:
	call Call_0b_426f
	rst $18

Call_0b_42aa:
	call Call_0b_426b
	call Call_0b_426f
	rst $18

Call_0b_42b1:
	call Call_0b_426b
	call Call_0b_426f
	ret

Call_0b_42b8:
	ld a, [wDA6A]
	and a
	jr z, Jump_0b_42d1
	ld a, [wC516]
	ld [wC1CE], a
	call Call_0b_426b
	ld a, [wC596]
	ld [wC1CE], a
	call Call_0b_426f
	ret
Jump_0b_42d1:
	ld a, [wC516]
	ld [wC1CE], a
	call Call_0b_426f
	ld a, [wC596]
	ld [wC1CE], a
	call Call_0b_426b
	ret
Data_0b_42e4:
	db $02, $0a, $12, $1a, $22, $2a, $32, $3a
Data_0b_42ec:
	db $02, $0a, $52, $1a, $22, $2a, $72, $3a

Call_0b_42f4:
	call Call_0b_42f8
	rst $18

Call_0b_42f8:
	ld a, [wC1D4]
	and $03
	ld e, a
	ld d, $00
	ld a, [wC1A8]
	cp $02
	jr z, Jump_0b_4317
	ld a, [wC383]
	sla a
	sla a
	add a, e
	ld e, a
	ld hl, Data_0b_42ec
	add hl, de
	jp Jump_0b_423a
Jump_0b_4317:
	ld a, [wC366]
	and a
	jr z, Jump_0b_4325
	ld a, [wDA6A]
	and a
	jr z, Jump_0b_4338
	jr Jump_0b_432d
Jump_0b_4325:
	ld a, [wDA6A]
	xor $01
	and a
	jr z, Jump_0b_4338
Jump_0b_432d:
	ld a, $04
	add a, e
	ld e, a
	ld hl, Data_0b_42ec
	add hl, de
	jp Jump_0b_427c
Jump_0b_4338:
	ld hl, Data_0b_42ec
	add hl, de
	jp Jump_0b_423a

Call_0b_433f:
	call Call_0b_4343
	rst $18

Call_0b_4343:
	ld a, [wC1DC]
	ld e, a
	ld a, [wC1CE]
	sla a
	sla a
	sla a
	add a, e
	ld e, a
	ld d, $00
	ld a, [wC1A8]
	cp $02
	jr nz, Jump_0b_4368
	ld hl, wC366
	ld a, [wDA6A]
	xor $01
	xor [hl]
	jr nz, Jump_0b_4378
	jr Jump_0b_4371
Jump_0b_4368:
	ld a, [wC383]
	sla a
	sla a
	add a, e
	ld e, a
Jump_0b_4371:
	ld hl, Data_0b_42e4
	add hl, de
	jp Jump_0b_423a
Jump_0b_4378:
	ld a, $04
	add a, e
	ld e, a
	ld hl, Data_0b_42e4
	add hl, de
	jp Jump_0b_427c

Call_0b_4383:
	xor a
	ld [wC3EF], a
	ldh [hFrameCounter], a
	ld hl, wC3EB
	ld [hli], a
	ld [hl], a
	ret
Data_0b_438f:
	ds 42, $00
	db $10, $10
	ds 94, $12
	db $13, $13, $13, $13, $13, $13, $13, $13, $02, $00, $00, $00, $00, $00, $00, $00
	ds 27, $20
	ds 16, $00
	db $10, $10, $11, $11, $11, $11, $11, $11, $11, $11, $11, $11, $11, $11, $11, $01
	db $01, $01, $01, $01, $00, $00, $00, $00, $00, $00, $00, $00, $00, $10, $10, $10
	db $10, $10, $10, $10, $10, $10, $10, $11, $11, $11, $01, $01, $01, $01, $01, $01
	db $01, $01, $01, $00, $00, $00, $00, $00, $00
	ds 36, $20
	ds 31, $00
	ds 21, $10
	ds 87, $00
	db $02, $02, $02, $02, $02, $02, $02, $02
	ds 63, $12
	ds 19, $13
	ds 44, $12
	ds 24, $13
	ds 22, $12
	db $02, $02, $02, $02
	ds 35, $00
	db $01, $01
	ds 30, $11
	db $10, $10, $10, $10, $10, $10, $10, $10
	ds 42, $12
	db $02, $02, $02, $00, $00, $00, $00, $00, $00, $02, $03, $03, $03
	ds 28, $13
	ds 58, $12
	ds 24, $13
	ds 31, $12
	db $10, $10, $10, $00, $00, $00, $00, $00, $00, $00, $00, $00
	ds 16, $10
	db $00, $00, $00, $00, $10, $10, $10, $10, $10, $10, $10, $10, $00, $00, $00, $00
	db $01, $01, $01, $01, $01, $01, $01, $01, $01, $00, $00, $00, $00, $00, $00, $00
	db $00, $00, $00, $00, $00, $00, $01, $01, $01, $01, $01, $01, $01, $01
	ds 18, $00
	db $01, $01, $01, $01, $01
	ds 27, $21
	db $20, $20, $20, $20, $20, $00, $00, $00, $00
	ds 51, $20
	db $00, $00, $00, $00, $00, $00, $00, $00, $02, $02, $02, $02, $02, $02, $02, $02
	db $00, $00, $00, $00, $00, $02, $02, $02, $02, $02, $02, $02, $02, $00, $00, $00
	db $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $02, $02, $02, $02
	db $02, $02, $02, $00, $00, $00, $00, $00, $00, $00, $00, $00, $02
	ds 55, $12
	ds 16, $13
	db $ff, $ff, $ff, $ff, $ff, $ff, $ff, $ff, $00, $00, $00, $00, $00, $00, $00, $00
	db $ff, $ff, $ff, $ff, $ff, $ff, $ff, $ff, $00, $00, $00, $00, $00, $00, $00, $00
	db $ff, $ff, $ff, $ff, $ff, $ff, $ff, $bf, $00, $00, $42, $10, $00, $00, $00, $00
	db $ff, $ff, $ff, $ff, $ff, $ff, $ff, $ff, $00, $00, $00, $00, $00, $00, $10, $00
	db $ff, $ff, $ff, $ff, $ff, $ff, $ff, $ff, $00, $00, $00, $00, $00, $00, $00, $00

Call_0b_488f:
	ld a, [wC3EF]
	ld b, a
	ld hl, wC3EB
	ld e, [hl]
	inc hl
	ld d, [hl]
	ld hl, Data_0b_438f
	add hl, de
	ld a, [hl]
	ldh [hJoypadHeld], a
	ld [wC3EF], a
	ld c, a
	ld a, b
	xor c
	and c
	ldh [hJoypadPressed], a
Jump_0b_48a9:
	ld hl, wC3EB
	ld e, [hl]
	inc hl
	ld d, [hl]
	inc de
	ld [hl], d
	dec hl
	ld [hl], e
	ld a, d
	cp $04
	jr nz, Jump_0b_48c4
	ld a, e
	cp $b0
	jr c, Jump_0b_48c4
	ld a, $02
	ldh [hGameState], a
	xor a
	ldh [hFFB6], a
Jump_0b_48c4:
	rst $18
Data_0b_48c5:
	ds 25, $12
	db $13, $13, $13, $13, $13, $13, $13, $13, $13, $13, $13, $13
	ds 52, $12
	db $13, $13, $13, $13, $13, $13, $13, $13
	ds 21, $12
	db $13, $13, $13, $13, $13, $13, $13, $13, $13, $12, $12, $12, $12, $12, $12, $12
	db $12, $12, $12, $12, $12, $12, $02, $02, $02, $02, $02, $02, $02, $12, $12
	ds 17, $13
	ds 29, $12
	ds 19, $02
	db $12, $12, $12, $12, $12, $12, $12, $12, $12, $12, $12, $12, $03, $03, $03, $03
	db $03, $23, $23, $23, $23, $23, $23, $23, $23, $23, $22, $22, $22
	ds 17, $02
	db $03
	ds 36, $23
	ds 16, $02
	ds 63, $12
	db $02, $02, $02, $02, $02, $02, $02, $02, $02, $02, $02, $02, $02, $02, $02, $03
	db $03, $03, $03, $03, $03, $03, $03, $02, $02, $02, $02, $02, $02, $02, $02, $02
	db $02, $02, $22, $22, $22, $22, $22, $22, $22, $02, $02, $02, $02, $03, $03, $03
	db $03, $03, $03, $03, $03, $03, $02, $02, $02, $02, $02, $02, $02, $02, $02, $02
	db $02, $02, $02, $02, $02, $03, $03, $03, $03, $03, $03, $03, $03, $03, $03, $03
	db $03, $03, $03, $03
	ds 20, $23
	db $22, $22, $02, $02, $02, $02, $02, $02, $02, $02
	ds 20, $00
	db $02, $02, $02, $02, $20, $20, $20, $20, $20, $20, $20, $22, $22, $22, $22, $22
	db $22, $22, $20, $20, $20, $20, $22, $22, $22, $22, $22, $20, $20, $20, $20, $20
	db $22, $22, $02, $02, $02, $00, $10, $10, $10, $10, $10, $10, $12, $12, $12, $12
	db $12, $12, $10, $10, $10, $12, $12, $12, $12, $12, $12, $12, $12, $12, $12, $12
	db $12, $12, $10, $10, $10, $10, $12, $12, $12, $12, $12, $12, $10, $10, $10, $10
	db $12, $12, $12, $12, $12, $12, $12, $10, $10, $10, $12, $12, $12, $12, $12, $12
	db $12, $10, $10, $10, $10, $12, $12, $12, $12, $12, $12, $10, $10, $10, $10, $10
	db $12, $12, $12, $12, $12, $12, $10, $10, $10, $10, $10
	ds 27, $12
	db $13, $13, $13, $13, $13, $13, $13, $12, $12, $12, $12, $12, $12, $12, $12, $12
	db $10, $10, $10, $10, $10, $10, $10
	ds 22, $12
	ds 28, $13
	db $12, $12, $12, $12, $12, $12, $12, $12, $12, $12, $12, $12, $12, $10, $10, $10
	db $10
	ds 20, $12
	ds 27, $13
	db $12, $12, $02, $02, $02, $02, $00, $00, $00, $00, $00, $02, $02, $02, $02, $02
	db $12, $10, $10, $10, $10, $12, $12, $12, $12, $12, $12, $12, $12, $12, $12, $12
	db $12
	ds 31, $13
	ds 29, $12
	ds 25, $13
	ds 16, $12
	ds 36, $13
	ds 24, $12
	ds 29, $13
	ds 45, $12
	ds 39, $13
	ds 58, $12
	db $02, $02, $02, $02, $02, $02, $02, $02, $02, $02, $03, $03, $13, $13, $13, $13
	db $13, $13, $13, $13, $13, $13, $13, $13, $13, $13, $12, $12, $12, $12, $12, $12
	db $12, $12, $12, $12, $12, $12, $ff, $ff, $ff, $ff, $ff, $ff, $ff, $ff, $00, $00
	db $00, $00, $00, $00, $00, $00, $ff, $ff, $ff, $ff, $ff, $ff, $ff, $ff, $00, $00
	db $00, $00, $00, $00, $00, $00, $ff, $ff, $ff, $ff, $ff, $ff, $ff, $bf, $00, $00
	db $42, $10, $00, $00, $00, $00, $ff, $ff, $ff, $ff, $ff, $ff, $ff, $ff, $00, $00
	db $00, $00, $00, $00, $12, $00, $ff, $ff, $ff, $ff, $ff, $ff, $ff, $ff, $00, $00
	db $00, $00, $00, $00, $00, $00
Data_0b_4dc5:
	ds 36, $12
	db $13, $13, $13, $13, $13, $13, $03, $03, $03, $03, $02, $02, $02, $02, $02, $02
	db $02, $02, $02, $02, $02, $02, $02, $02, $02, $12, $12, $12, $12, $12, $12, $12
	db $12, $12, $12, $12, $13, $13, $13, $13, $13, $13, $13
	ds 32, $12
	db $13, $13, $13, $13, $13, $13
	ds 22, $12
	ds 19, $13
	db $12, $12, $12, $12, $12, $12, $12, $12, $12, $12, $12, $12, $12, $12, $02, $02
	db $02, $02, $02, $02, $02, $02, $02, $02, $02
	ds 28, $12
	db $13, $13, $13, $12, $12, $12, $12, $12, $12, $12, $12, $12, $12, $12, $12, $12
	db $12, $02, $02, $02, $02, $02, $02, $02, $02, $02, $02, $02, $02, $22, $22, $22
	db $22, $22, $22
	ds 18, $23
	ds 18, $22
	db $02, $02, $03, $03, $03, $03, $03, $03, $03, $03, $03, $03, $03, $03, $03, $03
	db $13, $13, $13, $13
	ds 22, $12
	db $02, $02, $02, $02, $02, $02, $02, $02, $22, $22, $22, $22, $22, $22, $22, $22
	db $02, $02, $02, $02, $02
	ds 21, $12
	db $02, $02
	ds 16, $22
	db $02, $03, $03, $03, $03, $03, $03, $03, $03, $03, $03, $03, $03, $03
	ds 18, $02
	db $12, $12, $12, $12, $12, $12, $12, $02, $02, $02, $02, $02, $02, $02, $02, $02
	db $02
	ds 17, $22
	db $03, $03, $03, $03, $03, $02, $02, $02, $02, $02, $02, $02, $02, $02
	ds 18, $12
	ds 16, $13
	ds 27, $12
	db $02, $02, $02, $02, $02, $02, $22, $22, $22, $22, $22, $22, $22, $22, $22, $22
	db $22, $22, $22, $23, $23, $03, $03, $03, $03, $02, $02, $02, $02, $02, $02, $02
	ds 28, $12
	db $02, $02, $02, $02, $02, $02, $02, $02, $02, $02, $02, $02
	ds 16, $22
	db $02, $02, $02, $02, $02, $02, $02, $12, $12, $12, $12, $12, $12, $13, $13, $13
	db $13, $13, $13, $13, $13, $13, $13, $13, $13, $13, $13
	ds 25, $12
	db $13, $13, $13, $13, $13, $13, $13, $13, $13, $13, $13, $12, $12, $12, $12, $12
	db $02, $02, $02, $02, $02, $02, $02, $02, $02, $02, $02
	ds 20, $12
	ds 26, $13
	ds 40, $12
	ds 31, $13
	ds 19, $12
	db $13, $13, $13, $13, $13, $13, $13, $13, $13, $13, $13, $13
	ds 23, $12
	ds 24, $13
	db $12, $12, $02, $02, $02, $02, $02, $02, $02, $02, $02, $02, $02, $02, $02, $03
	db $03
	ds 16, $13
	db $12, $12, $12, $12, $12, $12, $12, $12, $12, $12, $12, $12, $12, $13, $13, $13
	db $13, $13, $13, $13, $13, $13
	ds 51, $12
	db $02
	ds 22, $03
	db $13, $13, $13, $13, $13, $13, $13, $13, $13, $13, $13, $13
	ds 26, $12
	db $02, $02, $02, $02, $02, $02, $12, $12, $12, $12, $12, $13, $13, $13, $13, $13
	db $13, $13, $13, $13
	ds 30, $12
	ds 35, $13
	ds 24, $12
	db $13, $13, $13, $13, $13, $13, $13, $13, $13, $13, $13, $13, $13
	ds 24, $12
	db $ff, $ff, $ff, $ff, $ff, $ff, $ff, $ff, $00, $00, $00, $00, $00, $00, $00, $00
	db $ff, $ff, $ff, $ff, $ff, $ff, $ff, $ff, $00, $00, $00, $00, $00, $00, $00, $00
	db $ff, $ff, $ff, $ff, $ff, $ff, $ff, $bf, $00, $00, $42, $10, $00, $00, $00, $00
	db $ff, $ff, $ff, $ff, $ff, $ff, $ff, $ff, $00, $00, $00, $00, $00, $00, $12, $00
	db $ff, $ff, $ff, $ff, $ff, $ff, $ff, $ff, $00, $00, $00, $00, $00, $00, $00, $00

Call_0b_52c5:
	ld a, [wC38D]
	and a
	jp nz, Jump_0b_52cd
	rst $18
Jump_0b_52cd:
	ld a, [wC3EF]
	ld b, a
	ld hl, wC3EB
	ld e, [hl]
	inc hl
	ld d, [hl]
	ld hl, Data_0b_48c5
	add hl, de
	ld a, [hl]
	ld [wDA74], a
	ld [wC3EF], a
	ld c, a
	ld a, b
	xor c
	and c
	ld [wDA76], a
	ld a, [wC3F0]
	ld b, a
	ld hl, Data_0b_4dc5
	add hl, de
	ld a, [hl]
	ld [wDA75], a
	ld [wC3F0], a
	ld c, a
	ld a, b
	xor c
	and c
	ld [wDA77], a
	jp Jump_0b_48a9

Call_0b_5302:
	ld hl, wC3ED
	ld e, [hl]
	inc hl
	ld d, [hl]
	ld a, d
	cp $04
	jr nz, Jump_0b_5312
	ld a, e
	cp $b0
	jr nc, Jump_0b_5327
Jump_0b_5312:
	ld a, $04
	ldh [rSVBK], a
	ld hl, wD000
	add hl, de
	ldh a, [hJoypadHeld]
	ld [hl], a
	xor a
	ldh [rSVBK], a
	inc de
	ld hl, wC3ED
	ld [hl], e
	inc hl
	ld [hl], d
Jump_0b_5327:
	rst $18

Call_0b_5328:
	ld a, [wC366]
	srl a
	rr a
	xor $80
	ld c, a
	ld b, $00
	ld hl, wC509
	add hl, bc
	ld a, [hl]
	cp $0a
	jp z, Jump_0b_5360
	ld e, $00
	ld a, [wC366]
	and a
	jr nz, Jump_0b_5347
	inc e
Jump_0b_5347:
	ld a, e
	ld [wC36A], a
	ld hl, wC509
	add hl, bc
	ld [hl], $15
	xor a
	ld hl, wC505
	add hl, bc
	ld [hl], a
	ld hl, wC506
	add hl, bc
	ld [hl], a
	xor a
	ldh [hFFA6], a
	rst $18
Jump_0b_5360:
	ld a, $01
	ldh [hFFA6], a
	rst $18
Data_0b_5365:
	db $2b, $7f, $ff, $7f, $df, $0a, $00, $0a

Call_0b_536d:
	ld a, [wC160]
	and a
	jr z, Jump_0b_5383
	ld a, [wC163]
	cp $1f
	jr nz, Jump_0b_5383
	ld hl, wD02D
	add hl, bc
	ld a, [hl]
	cp $04
	jr c, Jump_0b_53a1
Jump_0b_5383:
	push bc
	ld bc, $0000
	ld de, $0038
Jump_0b_538a:
	ld hl, Data_0b_5365
	add hl, bc
	ld a, [hl]
	ld hl, wDFC0
	add hl, de
	ld [hl], a
	inc bc
	inc de
	ld a, e
	cp $40
	jr nz, Jump_0b_538a
	ld hl, wC179
	set 1, [hl]
	pop bc
Jump_0b_53a1:
	rst $18
Data_0b_53a2:
	ds 108, $be
	db $a0, $a1, $a2, $a3, $be, $be, $be, $be, $be, $be, $be, $be, $be, $be, $be, $be
	db $be, $be, $be, $a4, $a5, $a6, $a7, $a8, $be, $be, $be, $be, $be, $be, $be, $be
	db $be, $be, $be, $be, $be, $be, $be, $a9, $aa, $ab, $ac, $ad, $cd, $be, $be, $be
	db $be, $be, $be, $be, $be, $be, $be, $be, $be, $be, $be, $be, $ae, $af, $bd, $bf
	ds 29, $be
	db $8e, $85, $8d, $85, $8f, $85, $8d, $86, $8f, $85, $8d, $87, $8f, $85, $8d, $88
	db $9e, $be, $be, $be, $80, $91, $91, $91, $94, $91, $91, $91, $94, $91, $91, $91
	db $94, $91, $91, $91, $93, $be, $be, $be, $80, $86, $8d, $85, $84, $86, $8d, $86
	db $84, $86, $8d, $87, $84, $86, $8d, $88, $83, $be, $be, $be, $8e, $91, $91, $91
	db $82, $91, $91, $91, $82, $91, $91, $91, $82, $91, $91, $91, $9e
	ds 22, $be
	db $d1
	ds 17, $d2
	db $d1, $be, $d3, $ce, $c1, $c2, $ce, $ce, $ce, $c4, $c5, $c6, $ce, $ce, $ce, $c8
	db $c9, $ca, $ce, $ce, $d3, $be, $d1
	ds 17, $d2
	db $d1, $be
	ds 108, $00
	db $03, $03, $03, $03, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00
	db $00, $00, $00, $03, $03, $03, $03, $03, $00, $00, $00, $00, $00, $00, $00, $00
	db $00, $00, $00, $00, $00, $00, $00, $03, $03, $03, $03, $03, $03, $00, $00, $00
	db $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $03, $03, $03, $03
	ds 29, $00
	db $01, $04, $04, $04, $01, $04, $04, $04, $01, $04, $04, $04, $01, $04, $04, $04
	db $01, $00, $00, $00, $01, $05, $05, $05, $01, $05, $05, $05, $01, $05, $05, $05
	db $01, $05, $05, $05, $01, $00, $00, $00, $01, $04, $04, $04, $01, $04, $04, $04
	db $01, $04, $04, $04, $01, $04, $04, $04, $01, $00, $00, $00, $41, $05, $05, $05
	db $01, $05, $05, $05, $01, $05, $05, $05, $01, $05, $05, $05, $41
	ds 22, $00
	ds 18, $01
	db $21, $00, $01, $01, $06, $06, $01, $01, $01, $06, $06, $06, $01, $01, $01, $06
	db $06, $06, $01, $01, $21, $00
	ds 18, $41
	db $61, $00
Data_0b_5672:
	db $00, $00, $ff, $7f, $1f, $00, $00, $00, $9f, $3f, $4b, $03, $16, $0d, $00, $00
	db $09, $60, $00, $00, $00, $00, $00, $00, $ff, $7f, $2d, $7d, $16, $0d, $00, $00
	db $ff, $7f, $ff, $22, $00, $02, $00, $00, $ff, $7f, $ff, $22, $2d, $7d, $00, $00
	db $ff, $7f, $00, $00, $16, $0d, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00
Data_0b_56b2:
	db $09, $60, $ff, $7f, $1f, $00, $00, $00, $e0, $7d, $ff, $7f, $2d, $7d, $00, $00
	db $e0, $7d, $5f, $02, $1f, $00, $00, $00, $e0, $7d, $9c, $3e, $cb, $08, $20, $03
	db $e0, $7d, $9c, $3e, $cb, $08, $1d, $00, $e0, $7d, $ff, $7f, $a6, $02, $1d, $00
	db $e0, $7d, $ff, $7f, $bc, $02, $19, $00, $e0, $7d, $ff, $7f, $a6, $02, $20, $01
Data_0b_56f2:
	db $9a, $24, $0e, $01, $ce, $06, $b0, $06, $c3, $06, $c4, $06, $c5, $06, $c6, $01
	db $ce, $06, $b0, $06, $c7, $06, $c8, $06, $c9, $06, $ca, $01, $ce, $06, $b0, $00
Data_0b_5712:
	db $9a, $24, $0c, $01, $ce, $06, $b0, $06, $c3, $01, $ce, $01, $ce, $01, $ce, $06
	db $c4, $06, $c5, $06, $c6, $01, $ce, $06, $b0, $01, $ce, $00

Call_0b_572e:
	ld a, $00
	ld [wC38F], a
	ld [wC390], a
	ld [wC391], a
	ld [wC3E7], a
	ld hl, wC392
	ld e, $00
Jump_0b_5741:
	xor a
	ld [hli], a
	inc e
	ld a, e
	cp $10
	jr nz, Jump_0b_5741
	ld a, [wC1A8]
	cp $07
	jr z, Jump_0b_575d
	ld e, $00
	ld a, [wDA6A]
	and a
	jr nz, Jump_0b_5759
	inc e
Jump_0b_5759:
	ld a, e
	ld [wC3E7], a
Jump_0b_575d:
	rst $18

Call_0b_575e:
	call DisableLCD
	xor a
	ldh [rIE], a
	ldh [hFF93], a
	ldh [hFFB8], a
	ldh [hFFB9], a
	ldh [hFFBB], a
	ld [wC38E], a
	ld [wC3A3], a
	ldh [hFFB6], a
	ld [wC3A4], a
	ld a, $08
	ldh [hFFBA], a
	ld a, $fc
	ldh [hFFB8], a
	ld a, $ff
	ldh [hFFB9], a
	call Call_128d
	ld b, $0b
	ld a, $17
	call Call_39f5
	ld a, $0b
	ld b, a
	ld de, Data_0b_5672
	call Call_0f28
	ld a, $0b
	ld b, a
	ld de, Data_0b_56b2
	call Call_0f3f
	call Call_0b_600c
	ld a, [wC36C]
	ld [wC36D], a
	ld a, $0b
	rst $10
	dwb Call_0b_42aa
	ld a, $0b
	ld b, a
	ld de, $9820
	ld hl, Data_0b_53a2
	call Call_0f56
	ld a, $7c
	ld [wDE68], a
	ld a, [wC1A8]
	cp $07
	jr z, Jump_0b_57ea
	call Call_0b_5834
	ld a, $0b
	call Call_1480
	ld hl, wC168
	inc [hl]
	xor a
	ld [wC0C4], a
	ldh a, [rIE]
	or $0d
	ldh [rIE], a
	ld a, $87
	ldh [rLCDC], a
	ld a, $82
	ldh [rSC], a
	ld a, $01
	ld [wC0C1], a
	ret
Jump_0b_57ea:
	ld a, $0b
	rst $10
	dwb Call_0b_421e
	call Call_0b_58ad
	ld a, $0b
	call Call_1480
	call Call_0b_5fa3
	xor a
	ld [wD087], a
	ld [wD04B], a
	ld [wD02D], a
	ld [wD177], a
	ld [wD195], a
	inc a
	ld [wD11D], a
	ld a, $07
	ld [wD069], a
	ld a, $18
	ld [wD03C], a
	ld [wD12C], a
	ld a, $70
	ld [wD01E], a
	xor a
	ld [wC0C4], a
	ld hl, hGameState
	inc [hl]
	ldh a, [rIE]
	or $01
	ldh [rIE], a
	ld a, $87
	ldh [rLCDC], a
	ret

Call_0b_5834:
	ld hl, wDF01
	ld de, $0000
Jump_0b_583a:
	push hl
	ld hl, Data_0b_56f2
	add hl, de
	ld a, [hl]
	pop hl
	ld [hli], a
	inc e
	ld a, e
	cp $20
	jr nz, Jump_0b_583a
	dec a
	ld [wDF00], a
	ld a, [wC38F]
	call Call_0b_5906
	ld a, d
	cp $00
	jr z, Jump_0b_5861
	or $b0
	ld [wDF05], a
	ld a, $06
	ld [wDF04], a
Jump_0b_5861:
	ld a, e
	or $b0
	ld [wDF07], a
	ld a, $06
	ld [wDF06], a
	ld a, [wC390]
	call Call_0b_5906
	ld a, d
	cp $00
	jr z, Jump_0b_5881
	or $b0
	ld [wDF11], a
	ld a, $06
	ld [wDF10], a
Jump_0b_5881:
	ld a, e
	or $b0
	ld [wDF13], a
	ld a, $06
	ld [wDF12], a
	ld a, [wC391]
	call Call_0b_5906
	ld a, d
	cp $00
	jr z, Jump_0b_58a1
	or $b0
	ld [wDF1D], a
	ld a, $06
	ld [wDF1C], a
Jump_0b_58a1:
	ld a, e
	or $b0
	ld [wDF1F], a
	ld a, $06
	ld [wDF1E], a
	ret

Call_0b_58ad:
	ld hl, wDF01
	ld de, $0000
Jump_0b_58b3:
	push hl
	ld hl, Data_0b_5712
	add hl, de
	ld a, [hl]
	pop hl
	ld [hli], a
	inc e
	ld a, e
	cp $1c
	jr nz, Jump_0b_58b3
	dec a
	ld [wDF00], a
	ld a, [wC38F]
	call Call_0b_5906
	ld a, d
	cp $00
	jr z, Jump_0b_58da
	or $b0
	ld [wDF05], a
	ld a, $06
	ld [wDF04], a
Jump_0b_58da:
	ld a, e
	or $b0
	ld [wDF07], a
	ld a, $06
	ld [wDF06], a
	ld a, [wC390]
	call Call_0b_5906
	ld a, d
	cp $00
	jr z, Jump_0b_58fa
	or $b0
	ld [wDF17], a
	ld a, $06
	ld [wDF16], a
Jump_0b_58fa:
	ld a, e
	or $b0
	ld [wDF19], a
	ld a, $06
	ld [wDF18], a
	ret

Call_0b_5906:
	ld d, $00
Jump_0b_5908:
	cp $0a
	jr c, Jump_0b_5911
	sub $0a
	inc d
	jr Jump_0b_5908
Jump_0b_5911:
	ld e, a
	ret
Data_0b_5913:
	db $57, $67
Data_0b_5915:
	db $18, $38, $58, $78
Data_0b_5919:
	db $00, $00, $6e, $61, $00, $08, $6c, $61, $00, $10, $6a, $61, $00, $18, $68, $61
	db $10, $00, $66, $61, $10, $08, $64, $61, $10, $10, $62, $61, $10, $18, $60, $61
	db $00, $00, $76, $21, $00, $08, $74, $21, $00, $10, $72, $21, $00, $18, $70, $21
	db $10, $00, $76, $61, $10, $08, $74, $61, $10, $10, $72, $61, $10, $18, $70, $61
	db $00, $00, $66, $22, $00, $08, $64, $22, $00, $10, $62, $22, $00, $18, $60, $22
	db $10, $00, $6e, $22, $10, $08, $6c, $22, $10, $10, $6a, $22, $10, $18, $68, $22
	db $00, $00, $7c, $42, $00, $08, $7e, $42, $00, $10, $7e, $62, $00, $18, $7c, $62
	db $10, $00, $78, $42, $10, $08, $7a, $42, $10, $10, $7a, $62, $10, $18, $78, $62
	db $00, $00, $60, $06, $00, $08, $62, $06, $00, $10, $64, $06, $00, $18, $66, $06
	db $10, $00, $68, $06, $10, $08, $6a, $06, $10, $10, $6c, $06, $10, $18, $6e, $06
	db $00, $00, $70, $06, $00, $08, $72, $06, $00, $10, $74, $06, $00, $18, $76, $06
	db $10, $00, $70, $46, $10, $08, $72, $46, $10, $10, $74, $46, $10, $18, $76, $46
	db $00, $00, $68, $45, $00, $08, $6a, $45, $00, $10, $6c, $45, $00, $18, $6e, $45
	db $10, $00, $60, $45, $10, $08, $62, $45, $10, $10, $64, $45, $10, $18, $66, $45
	db $00, $00, $78, $07, $00, $08, $7a, $07, $00, $10, $7a, $27, $00, $18, $78, $27
	db $10, $00, $7c, $07, $10, $08, $7e, $07, $10, $10, $7e, $27, $10, $18, $7c, $27
Data_0b_5a19:
	db $18, $70
Data_0b_5a1b:
	db $0f, $17
Data_0b_5a1d:
	db $02, $00
Data_0b_5a1f:
	db $46, $0c, $30, $00, $46, $14, $32, $00, $46, $1c, $34, $00
Data_0b_5a2b:
	db $14, $6c
Data_0b_5a2d:
	db $46, $00, $36, $00, $46, $08, $38, $00, $46, $10, $3a, $00, $46, $18, $3c, $00
Data_0b_5a3d:
	db $1c, $78
Data_0b_5a3f:
	db $46, $00, $3e, $00, $46, $08, $48, $00, $46, $10, $48, $00
Data_0b_5a4b:
	db $18, $78

Call_0b_5a4d:
	ldh a, [hFFB6]
	rst $00
JumpTable_0b_5a50:
	dw Jump_0b_5a54
	dw Jump_0b_5ea7
Jump_0b_5a54:
	ld a, [wC1A8]
	cp $07
	jr nz, Jump_0b_5ab2
	ldh a, [hJoypadPressed]
	ld [wDA76], a
	xor a
	ld [wDA77], a
	inc a
	ld [wDA6A], a
	ldh a, [hFrameCounter]
	ld [wDA79], a
	ld hl, wDA76
	ld a, [wDA77]
	or [hl]
	bit 3, a
	jr z, Jump_0b_5a98
	ld a, $07
	ld [wC177], a
	ldh [rWX], a
	ld a, $90
	ld [wC178], a
	ldh [rWY], a
	ld a, $e7
	ldh [rLCDC], a
	ld a, $31
	ldh [hFFF3], a
	xor a
	ld [wC360], a
	inc a
	ldh [hFFB6], a
	jp Call_0b_5be3
Jump_0b_5a98:
	ld hl, wDA76
	ld a, [wDA77]
	or [hl]
	bit 1, a
	jr z, Jump_0b_5ab2
	ld a, $63
	ldh [hFFF2], a
	ld a, $18
	ldh [hGameState], a
	xor a
	ld [wC168], a
	jp Call_0b_5be3
Jump_0b_5ab2:
	ld hl, wDA76
	ld a, [wDA77]
	or [hl]
	and $01
	jr z, Jump_0b_5ae1
	ld a, [wC1A8]
	cp $07
	jr z, Jump_0b_5ad7
	ld a, $44
	ldh [hFFF2], a
	ld a, [wC168]
	inc a
	ld [wC168], a
	ld a, $01
	ld [wC0C3], a
	jp Call_0b_5be3
Jump_0b_5ad7:
	call Call_10a9
	ld hl, hGameState
	inc [hl]
	jp Call_0b_5be3
Jump_0b_5ae1:
	ld e, $00
	ld a, [wDA76]
	and $04
	jr z, Jump_0b_5b2e
	ld a, $45
	ldh [hFFF2], a
	inc e
	push de
	xor a
	ld [wC1CE], a
	ld a, [wC36C]
	inc a
	cp $03
	jr c, Jump_0b_5afd
	xor a
Jump_0b_5afd:
	ld [wC36C], a
	cp $02
	jr nz, Jump_0b_5b09
	ld a, $01
	ld [wC1CE], a
Jump_0b_5b09:
	ld a, [wC1A8]
	cp $07
	jr nz, Jump_0b_5b18
	ld a, $0b
	rst $10
	dwb Call_0b_421e
	jr Jump_0b_5b2d
Jump_0b_5b18:
	ld a, [wDA6A]
	cp $01
	jr nz, Jump_0b_5b27
	ld a, $0b
	rst $10
	dwb Call_0b_42a2
	jr Jump_0b_5b2d
Jump_0b_5b27:
	ld a, $0b
	rst $10
	dwb Call_0b_42a6
Jump_0b_5b2d:
	pop de
Jump_0b_5b2e:
	ld a, [wDA77]
	and $04
	jr z, Jump_0b_5b6a
	ld a, $45
	ldh [hFFF2], a
	inc e
	push de
	xor a
	ld [wC1CE], a
	ld a, [wC36D]
	inc a
	cp $03
	jr c, Jump_0b_5b48
	xor a
Jump_0b_5b48:
	ld [wC36D], a
	cp $02
	jr nz, Jump_0b_5b54
	ld a, $01
	ld [wC1CE], a
Jump_0b_5b54:
	ld a, [wDA6A]
	cp $00
	jr nz, Jump_0b_5b63
	ld a, $0b
	rst $10
	dwb Call_0b_42a2
	jr Jump_0b_5b69
Jump_0b_5b63:
	ld a, $0b
	rst $10
	dwb Call_0b_42a6
Jump_0b_5b69:
	pop de
Jump_0b_5b6a:
	ld a, e
	and a
	jr nz, Call_0b_5be3
	ld hl, wDA76
	ld a, [wDA77]
	or [hl]
	and $30
	jr z, Jump_0b_5b96
	ld e, $01
	bit 5, a
	jr z, Jump_0b_5b81
	ld e, $ff
Jump_0b_5b81:
	ld a, [wC36B]
	push af
	add a, e
	and $03
	ld e, a
	pop af
	and $f0
	or e
	ld [wC36B], a
	ld a, $47
	ldh [hFFF2], a
	jr Jump_0b_5bc2
Jump_0b_5b96:
	ld hl, wDA76
	ld a, [wDA77]
	or [hl]
	and $c0
	jr z, Call_0b_5be3
	ld e, $01
	bit 7, a
	jr nz, Jump_0b_5ba9
	ld e, $ff
Jump_0b_5ba9:
	ld a, [wC36B]
	push af
	and $f0
	swap a
	add a, e
	and $01
	swap a
	ld e, a
	pop af
	and $0f
	or e
	ld [wC36B], a
	ld a, $47
	ldh [hFFF2], a
Jump_0b_5bc2:
	call Call_0b_600c
	ld a, [wC36C]
	ld [wC36D], a
	ld a, [wC1A8]
	cp $07
	jr z, Jump_0b_5bda
	ld a, $0b
	rst $10
	dwb Call_0b_42aa
	jr Jump_0b_5be0
Jump_0b_5bda:
	ld a, $0b
	rst $10
	dwb Call_0b_421e
Jump_0b_5be0:
	call Call_0b_5fa3

Call_0b_5be3:
	ld hl, wC3A4
	inc [hl]
	ld a, [hl]
	and $0e
	srl a
	ld [wC3A3], a
	ld a, [wC36B]
	push af
	and $f0
	swap a
	ld e, a
	ld d, $00
	ld hl, Data_0b_5913
	add hl, de
	ld a, [hl]
	ldh [hFF97], a
	pop af
	and $0f
	ld e, a
	ld d, $00
	ld hl, Data_0b_5915
	add hl, de
	ld a, [hl]
	ldh [hFF98], a
	ld a, [wC3A3]
	swap a
	sla a
	ld c, a
	ld b, $00
	ld de, $0000
	ld hl, wC038
Jump_0b_5c1e:
	push hl
	ld hl, Data_0b_5919
	add hl, bc
	ld a, [hli]
	ldh [hFF9B], a
	ld a, [hli]
	ldh [hFF9C], a
	ld a, [hli]
	ldh [hFF9D], a
	ld a, [hli]
	ldh [hFF9E], a
	ld hl, hFF9B
	ldh a, [hFF97]
	add a, [hl]
	ld [hl], a
	ld hl, hFF9C
	ldh a, [hFF98]
	add a, [hl]
	ld [hl], a
	pop hl
	ldh a, [hFF9B]
	ld [hli], a
	ldh a, [hFF9C]
	ld [hli], a
	ldh a, [hFF9D]
	ld [hli], a
	ldh a, [hFF9E]
	ld [hli], a
	inc bc
	inc bc
	inc bc
	inc bc
	inc e
	ld a, e
	cp $08
	jr nz, Jump_0b_5c1e
	ld bc, $0000
	ld hl, wC058
Jump_0b_5c5a:
	push hl
	ld hl, Data_0b_5a1f
	add hl, bc
	ld a, [hli]
	ldh [hFF97], a
	ld a, [hli]
	ldh [hFF98], a
	ld a, [hli]
	ldh [hFF99], a
	ld a, [hli]
	ldh [hFF9A], a
	pop hl
	ldh a, [hFF97]
	ld [hli], a
	push hl
	ld a, [wDA6A]
	xor $01
	ld e, a
	ld d, $00
	ld hl, Data_0b_5a2b
	add hl, de
	ldh a, [hFF98]
	add a, [hl]
	pop hl
	ld [hli], a
	ldh a, [hFF99]
	ld [hli], a
	ldh a, [hFF9A]
	ld [hli], a
	ld a, c
	add a, $04
	ld c, a
	cp $0c
	jr nz, Jump_0b_5c5a
	ld a, [wC1A8]
	cp $07
	jr z, Jump_0b_5cd1
	ld bc, $0000
	ld hl, wC064
Jump_0b_5c9c:
	push hl
	ld hl, Data_0b_5a2d
	add hl, bc
	ld a, [hli]
	ldh [hFF97], a
	ld a, [hli]
	ldh [hFF98], a
	ld a, [hli]
	ldh [hFF99], a
	ld a, [hli]
	ldh [hFF9A], a
	pop hl
	ldh a, [hFF97]
	ld [hli], a
	push hl
	ld a, [wDA6A]
	ld e, a
	ld d, $00
	ld hl, Data_0b_5a3d
	add hl, de
	ldh a, [hFF98]
	add a, [hl]
	pop hl
	ld [hli], a
	ldh a, [hFF99]
	ld [hli], a
	ldh a, [hFF9A]
	ld [hli], a
	ld a, c
	add a, $04
	ld c, a
	cp $10
	jr nz, Jump_0b_5c9c
	jr Call_0b_5d0a
Jump_0b_5cd1:
	ld bc, $0000
	ld hl, wC064
Jump_0b_5cd7:
	push hl
	ld hl, Data_0b_5a3f
	add hl, bc
	ld a, [hli]
	ldh [hFF97], a
	ld a, [hli]
	ldh [hFF98], a
	ld a, [hli]
	ldh [hFF99], a
	ld a, [hli]
	ldh [hFF9A], a
	pop hl
	ldh a, [hFF97]
	ld [hli], a
	push hl
	ld a, [wDA6A]
	ld e, a
	ld d, $00
	ld hl, Data_0b_5a4b
	add hl, de
	ldh a, [hFF98]
	add a, [hl]
	pop hl
	ld [hli], a
	ldh a, [hFF99]
	ld [hli], a
	ldh a, [hFF9A]
	ld [hli], a
	ld a, c
	add a, $04
	ld c, a
	cp $10
	jr nz, Jump_0b_5cd7

Call_0b_5d0a:
	ld a, [wDA6A]
	xor $01
	ld e, a
	ld d, $00
	ld hl, Data_0b_5a19
	add hl, de
	ld a, [hl]
	ldh [hFFA7], a
	ld hl, Data_0b_5a1d
	add hl, de
	ld a, [hl]
	ld [wC1C3], a
	ld a, [wC36C]
	cp $02
	jr nz, Jump_0b_5d29
	dec a
Jump_0b_5d29:
	ld [wC1C5], a
	ld e, a
	ld hl, Data_0b_5a1b
	add hl, de
	ld a, [hl]
	ldh [hFFA9], a
	xor a
	ldh [hFFA8], a
	ldh [hFFAA], a
	ld [wC1E3], a
	ld [wC369], a
	ld [wC1C2], a
	ld [wC1D5], a
	ld a, [wDA6A]
	xor $01
	ldh [hFF97], a
	ld a, $0b
	rst $10
	dwb Call_03_7370
	ld a, [wC1A8]
	cp $07
	jr z, Call_0b_5dd1
	ld a, [wC36D]
	cp $02
	jr nz, Jump_0b_5d61
	dec a
Jump_0b_5d61:
	ld [wC1C5], a
	ld e, a
	ld d, $00
	ld hl, Data_0b_5a1b
	add hl, de
	ld a, [hl]
	ldh [hFFA9], a
	ld a, [wDA6A]
	ld e, a
	ld hl, Data_0b_5a19
	add hl, de
	ld a, [hl]
	ldh [hFFA7], a
	ld a, [wC1C3]
	xor $02
	ld [wC1C3], a
	xor a
	ld [wC1E3], a
	inc a
	ld [wC369], a
	ld a, [wDA6A]
	ldh [hFF97], a
	ld a, $0b
	rst $10
	dwb Call_03_7370
	ret
Data_0b_5d95:
	db $40, $03, $42, $03, $58, $03, $5a, $03, $5c, $03, $5e, $03, $46, $23, $44, $23
	db $50, $03, $52, $03, $54, $03, $56, $03, $4a, $03, $4c, $03
Data_0b_5db1:
	db $42, $23, $40, $23, $5a, $23, $58, $23, $5e, $23, $5c, $23, $44, $03, $46, $03
	db $52, $23, $50, $23, $56, $23, $54, $23, $4c, $23, $4a, $23

Call_0b_5dcd:
	call Call_0b_5dd1
	rst $18

Call_0b_5dd1:
	ldh a, [hFrameCounter]
	bit 0, a
	jr nz, Jump_0b_5e19
	ld a, [wD11D]
	and a
	jr nz, Jump_0b_5dff
Jump_0b_5ddd:
	ld a, [wD069]
	add a, $01
	bit 7, a
	jr nz, Jump_0b_5dfa
	cp $07
	jr c, Jump_0b_5dfa
	ld a, [wD11D]
	xor $01
	ld [wD11D], a
	ld a, [wD12C]
	ld [wD03C], a
	jr Jump_0b_5dff
Jump_0b_5dfa:
	ld [wD069], a
	jr Jump_0b_5e19
Jump_0b_5dff:
	ld a, [wD069]
	add a, $ff
	bit 7, a
	jr z, Jump_0b_5e16
	cp $fa
	jr nc, Jump_0b_5e16
	ld a, [wD11D]
	xor $01
	ld [wD11D], a
	jr Jump_0b_5ddd
Jump_0b_5e16:
	ld [wD069], a
Jump_0b_5e19:
	ld bc, $0000
	call Call_1a79
	ld a, [wD01E]
	ldh [hFF98], a
	ld a, [wD02D]
	ldh [hFF99], a
	ld a, [wD03C]
	ldh [hFF97], a
	ld a, [wD04B]
	ldh [hFF9B], a
	ld a, $28
	ldh [hFFC1], a
	ld hl, Data_0b_5d95
	ld a, [wD195]
	and a
	jr z, Jump_0b_5e43
	ld hl, Data_0b_5db1
Jump_0b_5e43:
	ld a, [wD177]
	sla a
	sla a
	ld e, a
	ld d, $00
	add hl, de
	call Call_2769
	ret
Data_0b_5e52:
	db $9a, $22, $0f, $01, $c0, $06, $eb, $06, $e0, $06, $e1, $06, $e2, $06, $eb, $01
	db $c0, $06, $e3, $06, $e5, $06, $e4, $06, $e2, $06, $e7, $06, $ea, $01, $c0, $01
	db $c0, $9a, $40, $13, $01, $d3, $01, $c0, $01, $c0, $01, $c0, $01, $c0, $06, $ec
	db $06, $e9, $06, $e4, $01, $c0, $06, $e8, $06, $eb, $06, $e6, $01, $c0, $01, $c0
	db $01, $c0, $01, $c0, $01, $c0, $01, $c0, $21, $d3
Data_0b_5e9c:
	db $9a, $45, $01, $06, $ec, $9a, $48, $01, $01, $c0, $00
Jump_0b_5ea7:
	call Call_0b_5be3
	ld a, [wC360]
	rst $00
JumpTable_0b_5eae:
	dw Jump_0b_5eb4
	dw Jump_0b_5edc
	dw Jump_0b_5f51
Jump_0b_5eb4:
	ld hl, Data_0b_5e52
	ld de, wDF01
	ld bc, $0055
	call Call_1441
	xor a
	ld [wC361], a
	ld hl, wC360
	inc [hl]
	ret
	db $fa, $78, $c1, $d6, $02, $fe, $79, $30, $06, $21, $60, $c3, $34, $3e, $78, $ea
	db $78, $c1, $c9
Jump_0b_5edc:
	ldh a, [hJoypadPressed]
	and $30
	jr z, Jump_0b_5f09
	ld a, $47
	ldh [hFFF2], a
	ld hl, Data_0b_5e9c
	ld de, wDF01
	ld bc, $000b
	call Call_1441
	ld a, [wC361]
	inc a
	and $01
	ld [wC361], a
	cp $01
	jr nz, Jump_0b_5f09
	ld hl, wDF02
	ld [hl], $48
	ld hl, wDF07
	ld [hl], $45
Jump_0b_5f09:
	ldh a, [hJoypadPressed]
	and $01
	jr z, Jump_0b_5f43
	ld a, [wC361]
	and a
	jr z, Jump_0b_5f48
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
	ld hl, wC3D6
	add hl, de
	xor a
	ld [hli], a
	ld [hl], a
	ld a, $0b
	rst $10
	dwb Call_07_5cce
	call Call_0b_5fa3
	ld a, $24
	ldh [hFFF3], a
	ld hl, wC360
	inc [hl]
	ret
Jump_0b_5f43:
	ldh a, [hJoypadPressed]
	and $0a
	ret z
Jump_0b_5f48:
	ld a, $31
	ldh [hFFF3], a
	ld hl, wC360
	inc [hl]
	ret
Jump_0b_5f51:
	call Call_0b_58ad
	ld hl, Data_0b_5f68
	ld de, wDF1C
	ld bc, $0017
	call Call_1441
	xor a
	ldh [hFFB6], a
	ld a, $87
	ldh [rLCDC], a
	ret
Data_0b_5f68:
	db $9a, $22, $02, $06, $c1, $06, $c2, $9a, $40, $01, $41, $d1, $9a, $41, $52, $41
	db $d2, $9a, $52, $01, $61, $d1, $00
Data_0b_5f7f:
	db $09, $60, $ff, $7f, $19, $00, $00, $34, $09, $60, $80, $2f, $19, $00, $20, $01
	db $09, $60, $5f, $51, $11, $00, $08, $20, $09, $60, $00, $34, $1f, $00, $fe, $03

Call_0b_5f9f:
	call Call_0b_5fa3
	rst $18

Call_0b_5fa3:
	ld a, [wC1A8]
	cp $07
	jr nz, Jump_0b_5ff1
	ld a, [wC36B]
	push af
	and $f0
	srl a
	ld e, a
	pop af
	and $0f
	sla a
	or e
	ld e, a
	ld d, $00
	ld hl, wC3D6
	add hl, de
	ld a, [hl]
	ld e, a
	sla e
	sla e
	sla e
	ld hl, Data_0b_5f7f
	add hl, de
	ld a, [hli]
	ld [wDFD8], a
	ld a, [hli]
	ld [wDFD9], a
	ld a, [hli]
	ld [wDFDA], a
	ld a, [hli]
	ld [wDFDB], a
	ld a, [hli]
	ld [wDFDC], a
	ld a, [hli]
	ld [wDFDD], a
	ld a, [hli]
	ld [wDFDE], a
	ld a, [hl]
	ld [wDFDF], a
	ld a, $01
	ld [wC179], a
Jump_0b_5ff1:
	ret
Data_0b_5ff2:
	db $00, $01, $02, $03, $04, $05, $06, $07
Data_0b_5ffa:
	db $00, $00, $00, $02, $00, $01, $02, $02

Call_0b_6002:
	call Call_0b_602d
	ld a, [wC36C]
	call Call_0b_601c
	rst $18

Call_0b_600c:
	call Call_0b_602d
	sub $3a
	ld e, a
	ld d, $00
	ld hl, Data_0b_5ffa
	add hl, de
	ld a, [hl]
	ld [wC36C], a

Call_0b_601c:
	ld e, $00
	cp $02
	jr nz, Jump_0b_6025
	inc e
	ld a, $01
Jump_0b_6025:
	ld [wC1C5], a
	ld a, e
	ld [wC1CE], a
	ret

Call_0b_602d:
	ld a, [wC36B]
	and $03
	ld e, a
	ld a, [wC36B]
	and $f0
	swap a
	sla a
	sla a
	add a, e
	ld e, a
	ld d, $00
	ld hl, Data_0b_5ff2
	add hl, de
	ld a, $3a
	add a, [hl]
	ld [wC162], a
	ret

Call_0b_604d:
	ld a, [wC36C]
	ld e, $00
	cp $02
	jr nz, Jump_0b_6059
	inc e
	ld a, $01
Jump_0b_6059:
	ld [wC50D], a
	ld a, e
	ld [wC516], a
	ld a, [wC36D]
	ld e, $00
	cp $02
	jr nz, Jump_0b_606c
	inc e
	ld a, $01
Jump_0b_606c:
	ld [wC58D], a
	ld a, e
	ld [wC596], a
	ret

Call_0b_6074:
	call Call_0b_6176
	call Call_11f9
	call Call_128d
	ld b, $a0
	ld a, $00
	ld hl, wC000
Jump_0b_6084:
	ld [hli], a
	dec b
	jr nz, Jump_0b_6084
	xor a
	ldh [rVBK], a
	ld [wC0C2], a
	ld [wC0C3], a
	ld [wC0C1], a
	ld [wC0C4], a
	ldh [hGameState], a
	ld [wC172], a
	ld [wC163], a
	ld [wC166], a
	ld [wC169], a
	ldh [hFFF2], a
	ldh [hFFF3], a
	ldh [hFFF4], a
	ld [wC17A], a
	ld [wC17B], a
	ld [wC17C], a
	ld [wC1F2], a
	ld [wC17F], a
	ld [wC180], a
	ld [wC287], a
	ld [wC288], a
	ld [wC289], a
	ld [wC28A], a
	ld [wC28B], a
	ld [wC28C], a
	ld [wC28E], a
	ld [wC16B], a
	ld [wC283], a
	ld [wC18E], a
	ld [wC18F], a
	ld [wC190], a
	ld [wC191], a
	ld [wC37C], a
	ld [wC380], a
	ld [wC1A8], a
	ld [wC376], a
	ld [wC375], a
	ld [wC164], a
	ld [wC1B2], a
	ld [wC1B1], a
	ld [$4100], a
	ld [wC170], a
	ld a, $ff
	ld [wDE68], a
	ld a, $e4
	ldh [rBGP], a
	ld a, $d8
	ldh [rOBP0], a
	ldh [rOBP1], a
	ld a, $44
	ldh [rSTAT], a
	xor a
	ldh [hFFB8], a
	ld [wC162], a
	ldh [hFFC3], a
	ld a, $0d
	ldh [hFFC2], a
	ld a, $0a
	ld [wC356], a
	ld a, $70
	ldh [hFFBA], a
	ld a, $0b
	rst $10
	dwb Call_0b_572e
	ld hl, $0000
	ld [hl], $0a
	ld hl, sB6C5
	ld a, [hli]
	cp $58
	jr nz, Jump_0b_6151
	ld a, [hli]
	cp $41
	jr nz, Jump_0b_6151
	ld a, [hli]
	cp $48
	jr nz, Jump_0b_6151
	ld a, [hli]
	cp $59
	jr nz, Jump_0b_6151
	ld a, [hl]
	cp $45
	jr z, Jump_0b_6167
Jump_0b_6151:
	ld hl, sB6C5
	ld [hl], $58
	inc hl
	ld [hl], $41
	inc hl
	ld [hl], $48
	inc hl
	ld [hl], $59
	inc hl
	ld [hl], $45
	ld hl, sB6B5
	ld [hl], $00
Jump_0b_6167:
	ld hl, $0000
	ld [hl], $ff
	call Call_0b_7580
	ld a, $0b
	rst $10
	dwb Call_07_53bb
	ret

Call_0b_6176:
	ld hl, hFF97
	ld bc, $0030
	call ClearMemory
	ld hl, wC100
	ld bc, $0e7f
	call ClearMemory
	ld hl, wD000
	ld bc, $0fff
	call ClearMemory
	ld a, $01
	ldh [rVBK], a
	ld hl, $9800
	ld bc, $07ff
	call ClearMemory
	ld a, $00
	ldh [rVBK], a
	ld hl, $9800
	ld bc, $07ff
	call ClearMemory
	ret

Call_0b_61ac:
	call DisableLCD
	ld a, $00
	ldh [rIE], a
	ldh [hFF93], a
	ld a, $01
	ld b, $0b
	call Call_39f5
	call Call_128d
	xor a
	ld [wC37C], a
	ld [wC380], a
	ld [wC3AA], a
	ld [wC3A8], a
	ld [wC3A9], a
	ld [wC174], a
	ldh [hFFB8], a
	ldh [hFFB9], a
	ldh [hFFBB], a
	ld [wC177], a
	ld [wC1F8], a
	ld [wC1F9], a
	ld [wC170], a
	ld [wC3ED], a
	ld [wC3EE], a
	ld a, $70
	ldh [hFFBA], a
	ld a, $90
	ld [wC178], a
	xor a
	ldh [hFrameCounter], a
	ld a, $0f
	ld b, $0b
	ld de, $9c00
	ld hl, $5800
	call Call_0f56
	ret

Call_0b_6204:
	call DisableLCD
	ld a, $00
	ldh [rIE], a
	ldh [hFF93], a
	ld a, $01
	ld b, $0b
	call Call_39f5
	xor a
	ld [wC166], a
	ld [wC170], a
	ld [wC3AA], a
	ld [wC3A8], a
	ld [wC3A9], a
	ld [wC3A6], a
	ld [wC3A7], a
	ld [wC1F8], a
	ld [wC1F9], a
	ld [wC1CE], a
	ld [wC1C5], a
	ld [wC174], a
	ld [wC375], a
	ld [wC384], a
	ld [wC385], a
	ld [wC37C], a
	ld [wC380], a
	ldh [hFFB8], a
	ld [wC367], a
	ldh [hFFB9], a
	ld [wC368], a
	ldh [hFFBB], a
	ld [wC177], a
	ld [wC1EF], a
	ld [wC182], a
	ld [wC1B3], a
	ld [wC1ED], a
	ld [wC1EE], a
	ld [wC283], a
	ld [wC38D], a
	ld [wC175], a
	ld a, $70
	ldh [hFFBA], a
	ld [wC176], a
	ld a, $90
	ld [wC178], a
	xor a
	ldh [hFrameCounter], a
	ld a, $0f
	ld b, $0b
	ld de, $9c00
	ld hl, $5ad0
	call Call_0f56
	ld a, $0b
	rst $10
	dwb Call_0b_6002
	ld a, [wC1A8]
	cp $07
	jr z, Jump_0b_62b2
	ldh a, [hGameState]
	cp $3d
	jr z, Jump_0b_62b2
	ld a, $0b
	rst $10
	dwb Call_07_56d9
	ld a, [wC42A]
	or $80
	ld [wC42A], a
	ld a, $0b
	rst $10
	dwb Call_07_57ef
Jump_0b_62b2:
	ret
Data_0b_62b3:
	db $ff, $22, $16, $0d, $ac, $0c, $16, $0d
Data_0b_62bb:
	db $10, $08, $08, $08

Call_0b_62bf:
	ld hl, wC3A9
	ld a, [hl]
	and a
	jr z, Jump_0b_62c8
	dec [hl]
	ret
Jump_0b_62c8:
	ld a, [wC3A8]
	inc a
	and $03
	ld [wC3A8], a
	ld e, a
	ld d, $00
	ld hl, Data_0b_62bb
	add hl, de
	ld a, [hl]
	ld [wC3A9], a
	sla e
	ld hl, Data_0b_62b3
	add hl, de
	ld a, [hli]
	ld [wDF8A], a
	ld a, [hl]
	ld [wDF8B], a
	ld a, $01
	ld [wC3AA], a
	ret
Data_0b_62f0:
	db $23, $00, $33, $00, $39, $00, $00, $00, $29, $00, $3c, $00, $27, $00, $29, $00
	db $29, $00, $28, $00, $29, $00, $28, $00, $00, $00, $38, $00, $2c, $00, $29, $00
	db $00, $00, $00, $00, $0d, $00, $2c, $00, $25, $00, $30, $00, $30, $00, $29, $00
	db $32, $00, $2b, $00, $29, $00, $00, $00, $1d, $00, $27, $00, $33, $00, $36, $00
	db $29
	ds 43, $00
	db $12, $00, $33, $00, $33, $00, $36, $00, $25, $00, $3d, $00, $ca, $00, $00, $00
	db $23, $00, $33, $00, $39, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00
	db $00, $00, $00, $00, $27, $00, $30, $00, $29, $00, $25, $00, $36, $00, $29, $00
	db $28, $00, $00, $00, $21, $00, $33, $00, $36, $00, $30, $00, $28, $00, $00, $00
	db $09, $00, $ae, $00, $05, $00, $ca
	ds 37, $00
	db $23, $00, $33, $00, $39, $00, $00, $00, $36, $00, $29, $00, $27, $00, $29, $00
	db $2d, $00, $3a, $00, $29, $00, $28, $00, $00, $00, $25, $00, $30, $00, $30, $00
	db $00, $00, $00, $00, $0d, $00, $2c, $00, $25, $00, $30, $00, $30, $00, $29, $00
	db $32, $00, $2b, $00, $29, $00, $00, $00, $17, $00, $29, $00, $28, $00, $25, $00
	db $30, $00, $37, $00, $ca
	ds 39, $00
	db $23, $00, $33, $00, $39, $00, $00, $00, $2a, $00, $2d, $00, $32, $00, $2d, $00
	db $37, $00, $2c, $00, $29, $00, $28, $00, $00, $00, $00, $00, $00, $00, $00, $00
	db $00, $00, $00, $00, $38, $00, $2c, $00, $29, $00, $00, $00, $1d, $00, $38, $00
	db $25, $00, $36, $00, $00, $00, $0d, $00, $33, $00, $39, $00, $36, $00, $37, $00
	db $29, $00, $37, $00, $ca
	ds 39, $00
	db $23, $00, $33, $00, $39, $00, $00, $00, $27, $00, $33, $00, $31, $00, $34, $00
	db $30, $00, $29, $00, $38, $00, $29, $00, $28, $00, $00, $00, $38, $00, $2c, $00
	db $29, $00, $00, $00, $0f, $00, $3c, $00, $38, $00, $36, $00, $25, $00, $00, $00
	db $0d, $00, $33, $00, $39, $00, $36, $00, $37, $00, $29, $00, $37, $00, $ca
	ds 45, $00
	db $0b, $00, $00, $00, $10, $00, $2d, $00, $36, $00, $29, $00, $3b, $00, $33, $00
	db $36, $00, $2f, $00, $37, $00, $00, $00, $1d, $00, $2c, $00, $33, $00, $3b, $00
	db $00, $00, $00, $00, $2e, $00, $39, $00, $37, $00, $38, $00, $00, $00, $2a, $00
	db $33, $00, $36, $00, $00, $00, $3d, $00, $33, $00, $39, $00, $ca
	ds 47, $00
	db $0b, $00, $30, $00, $30, $00, $00, $00, $36, $00, $2d, $00, $2b, $00, $2c, $00
	db $38, $00, $ca, $00, $00, $00, $23, $00, $33, $00, $39, $00, $00, $00, $2b, $00
	db $33, $00, $38, $00, $25, $00, $00, $00, $02, $00, $ae, $00, $39, $00, $34, $00
	db $00, $00, $17, $00, $39, $00, $37, $00, $2c, $00, $36, $00, $33, $00, $33, $00
	db $31, $00, $ca
	ds 41, $00
	db $23, $00, $33, $00, $39, $00, $00, $00, $2a, $00, $33, $00, $39, $00, $32, $00
	db $28, $00, $00, $00, $38, $00, $2c, $00, $29, $00, $00, $00, $00, $00, $00, $00
	db $00, $00, $00, $00, $0c, $00, $33, $00, $32, $00, $39, $00, $37, $00, $00, $00
	db $1d, $00, $38, $00, $25, $00, $2b, $00, $29, $00, $ca
	ds 49, $00
	db $23, $00, $33, $00, $39, $00, $00, $00, $34, $00, $30, $00, $25, $00, $3d, $00
	db $29, $00, $28, $00, $00, $00, $3d, $00, $33, $00, $39, $00, $36, $00, $00, $00
	db $00, $00, $00, $00, $2a, $00, $2d, $00, $36, $00, $37, $00, $38, $00, $00, $00
	db $20, $00, $1d, $00, $00, $00, $11, $00, $0b, $00, $17, $00, $0f, $00, $ca
	ds 45, $00
	db $23, $00, $33, $00, $39, $00, $c8, $00, $36, $00, $29, $00, $00, $00, $25, $00
	db $00, $00, $2c, $00, $29, $00, $36, $00, $33, $00, $ca, $00, $00, $00, $23, $00
	db $33, $00, $39, $00, $36, $00, $29, $00, $37, $00, $27, $00, $39, $00, $29, $00
	db $28, $00, $00, $00, $1a, $00, $29, $00, $25, $00, $27, $00, $2c, $00, $ca
	ds 45, $00
	db $23, $00, $33, $00, $39, $00, $00, $00, $38, $00, $36, $00, $25, $00, $28, $00
	db $29, $00, $28, $00, $00, $00, $12, $00, $2d, $00, $2b, $00, $2c, $00, $00, $00
	db $00, $00, $00, $00, $1d, $00, $27, $00, $33, $00, $36, $00, $29, $00, $37, $00
	db $ca, $00, $00, $00, $21, $00, $25, $00, $3d, $00, $00, $00, $38, $00, $33, $00
	db $00, $00, $2b, $00, $33, $00, $ca
	ds 37, $00
	db $11, $00, $33, $00, $33, $00, $28, $00, $00, $00, $2e, $00, $33, $00, $26, $00
	db $ca, $00, $00, $00, $23, $00, $33, $00, $39, $00, $00, $00, $2b, $00, $33, $00
	db $38, $00, $00, $00, $25, $00, $30, $00, $30, $00, $00, $00, $38, $00, $2c, $00
	db $29, $00, $00, $00, $1c, $00, $29, $00, $28, $00, $00, $00, $0d, $00, $33, $00
	db $2d, $00, $32, $00, $37, $00, $ca
	ds 37, $00
	db $23, $00, $33, $00, $39, $00, $00, $00, $2b, $00, $33, $00, $38, $00, $00, $00
	db $25, $00, $30, $00, $30, $00, $00, $00, $38, $00, $2c, $00, $29, $00, $00, $00
	db $00, $00, $00, $00, $12, $00, $2d, $00, $2b, $00, $2c, $00, $00, $00, $1d, $00
	db $27, $00, $33, $00, $36, $00, $29, $00, $00, $00, $17, $00, $29, $00, $28, $00
	db $25, $00, $30, $00, $37, $00, $ca
	ds 37, $00
	db $21, $00, $33, $00, $3b, $00, $ca, $00, $00, $00, $23, $00, $33, $00, $39, $00
	db $00, $00, $2a, $00, $33, $00, $39, $00, $32, $00, $28, $00, $00, $00, $25, $00
	db $30, $00, $30, $00, $38, $00, $2c, $00, $29, $00, $00, $00, $23, $00, $33, $00
	db $37, $00, $2c, $00, $2d, $00, $00, $00, $0f, $00, $2b, $00, $2b, $00, $37, $00
	db $ca
	ds 43, $00
	db $23, $00, $33, $00, $39, $00, $00, $00, $37, $00, $38, $00, $33, $00, $31, $00
	db $34, $00, $29, $00, $28, $00, $00, $00, $25, $00, $00, $00, $00, $00, $00, $00
	db $00, $00, $00, $00, $11, $00, $33, $00, $33, $00, $31, $00, $26, $00, $25, $00
	db $ca
	ds 59, $00
	db $21, $00, $25, $00, $3d, $00, $00, $00, $38, $00, $33, $00, $00, $00, $2b, $00
	db $33, $00, $ca, $00, $00, $00, $23, $00, $33, $00, $39, $00, $00, $00, $00, $00
	db $00, $00, $00, $00, $26, $00, $29, $00, $25, $00, $38, $00, $00, $00, $25, $00
	db $00, $00, $0c, $00, $30, $00, $33, $00, $33, $00, $26, $00, $29, $00, $36, $00
	db $ca
	ds 43, $00
	db $23, $00, $33, $00, $39, $00, $00, $00, $2f, $00, $32, $00, $33, $00, $27, $00
	db $2f, $00, $29, $00, $28, $00, $00, $00, $16, $00, $25, $00, $2f, $00, $2d, $00
	db $38, $00, $39, $00, $33, $00, $2a, $00, $2a, $00, $00, $00, $2c, $00, $2d, $00
	db $37, $00, $00, $00, $27, $00, $30, $00, $33, $00, $39, $00, $28, $00, $ca
	ds 45, $00
	db $23, $00, $33, $00, $39, $00, $00, $00, $26, $00, $29, $00, $25, $00, $38, $00
	db $00, $00, $25, $00, $00, $00, $0d, $00, $2c, $00, $29, $00, $29, $00, $34, $00
	db $ae, $00, $00, $00, $27, $00, $2c, $00, $29, $00, $29, $00, $34, $00, $ca, $00
	db $00, $00, $18, $00, $2d, $00, $27, $00, $29, $00, $00, $00, $3b, $00, $33, $00
	db $36, $00, $2f, $00, $ca
	ds 39, $00
	db $23, $00, $33, $00, $39, $00, $00, $00, $28, $00, $29, $00, $2a, $00, $29, $00
	db $25, $00, $38, $00, $29, $00, $28, $00, $00, $00, $38, $00, $2c, $00, $29, $00
	db $00, $00, $00, $00, $12, $00, $25, $00, $31, $00, $31, $00, $29, $00, $36, $00
	db $00, $00, $0c, $00, $36, $00, $33, $00, $37, $00, $ca
	ds 49, $00
	db $23, $00, $33, $00, $39, $00, $00, $00, $37, $00, $38, $00, $33, $00, $31, $00
	db $34, $00, $29, $00, $28, $00, $00, $00, $0c, $00, $39, $00, $30, $00, $30, $00
	db $29, $00, $38, $00, $0c, $00, $2d, $00, $30, $00, $30, $00, $ca, $00, $00, $00
	db $0b, $00, $30, $00, $30, $00, $00, $00, $36, $00, $2d, $00, $2b, $00, $2c, $00
	db $38, $00, $ca
	ds 41, $00
	db $11, $00, $36, $00, $29, $00, $25, $00, $38, $00, $ca, $00, $00, $00, $23, $00
	db $33, $00, $39, $00, $00, $00, $38, $00, $33, $00, $34, $00, $34, $00, $30, $00
	db $29, $00, $28, $00, $25, $00, $00, $00, $15, $00, $33, $00, $33, $00, $34, $00
	db $25, $00, $00, $00, $1e, $00, $36, $00, $33, $00, $33, $00, $34, $00, $25, $00
	db $ca
	ds 43, $00
	db $23, $00, $33, $00, $39, $00, $00, $00, $28, $00, $29, $00, $2a, $00, $29, $00
	db $25, $00, $38, $00, $29, $00, $28, $00, $00, $00, $25, $00, $00, $00, $00, $00
	db $00, $00, $00, $00, $1d, $00, $34, $00, $2d, $00, $32, $00, $3d, $00, $ca, $00
	db $00, $00, $23, $00, $2d, $00, $34, $00, $34, $00, $29, $00, $29, $00, $ca
	ds 45, $00
	db $11, $00, $33, $00, $33, $00, $28, $00, $00, $00, $2e, $00, $33, $00, $26, $00
	db $ca, $00, $00, $00, $23, $00, $33, $00, $39, $00, $00, $00, $26, $00, $29, $00
	db $25, $00, $38, $00, $25, $00, $00, $00, $0c, $00, $39, $00, $3e, $00, $3e, $00
	db $3d, $00, $00, $00, $0c, $00, $29, $00, $29, $00, $38, $00, $30, $00, $29, $00
	db $ca
	ds 43, $00
	db $23, $00, $33, $00, $39, $00, $00, $00, $26, $00, $30, $00, $25, $00, $3e, $00
	db $29, $00, $28, $00, $00, $00, $38, $00, $2c, $00, $29, $00, $00, $00, $00, $00
	db $00, $00, $00, $00, $2a, $00, $2d, $00, $36, $00, $37, $00, $38, $00, $00, $00
	db $05, $00, $00, $00, $0c, $00, $33, $00, $3b, $00, $37, $00, $29, $00, $36, $00
	db $37, $00, $ca
	ds 41, $00
	db $23, $00, $33, $00, $39, $00, $00, $00, $26, $00, $30, $00, $25, $00, $3e, $00
	db $29, $00, $28, $00, $00, $00, $38, $00, $2c, $00, $29, $00, $00, $00, $00, $00
	db $00, $00, $00, $00, $30, $00, $25, $00, $37, $00, $38, $00, $00, $00, $05, $00
	db $00, $00, $0c, $00, $33, $00, $3b, $00, $37, $00, $29, $00, $36, $00, $37, $00
	db $ca
	ds 47, $00
	db $0d, $00, $33, $00, $31, $00, $34, $00, $30, $00, $29, $00, $38, $00, $29, $00
	db $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $0b, $00, $30, $00, $26, $00
	db $39, $00, $31
	ds 69, $00
	db $17, $00, $0b, $00, $1c, $00, $13, $00, $19, $00, $00, $00, $0c, $00, $1c, $00
	db $19, $00, $1d, $00, $cf
	ds 87, $00
	db $17, $00, $0b, $00, $1c, $00, $13, $00, $19, $00, $ca
	ds 97, $00
	db $c0, $00, $0d, $f6, $0e, $f6, $0d, $f6, $0e, $f6, $0d, $f6, $dc, $00, $cf, $00
	db $0d, $00, $0b, $f5, $0b, $00, $c0, $00, $11, $00, $10, $00, $dc, $00, $10, $f7
	db $10, $f7, $cf, $00, $10, $f7, $10, $f7, $cf, $00, $db, $00, $10, $f7, $10, $f6
	ds 60, $00
	db $c0, $00, $11, $00, $10, $f5, $11, $00, $db, $00, $0f, $00, $cf, $00, $10, $00
	db $10, $f5, $11, $00, $cf, $00, $0d, $f6, $0f, $f6, $0e, $f6, $0f, $f6, $10, $f6
	db $0c, $00, $0e, $f6, $cf, $00, $0d, $f6
	ds 40, $00
	db $1e, $00, $2c, $00, $25, $00, $32, $00, $2f, $00, $00, $00, $3d, $00, $33, $00
	db $39, $00, $ca, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $0b, $00
	db $00, $00, $16, $00, $33, $00, $3a, $00, $29, $00, $30, $00, $3d, $00, $00, $00
	db $0e, $00, $25, $00, $3d
	ds 85, $00
	db $0b, $00, $00, $00, $1a, $00, $29, $00, $25, $00, $27, $00, $29, $00, $2a, $00
	db $39, $00, $30, $00, $00, $00, $0e, $00, $25, $00, $3d
	ds 81, $00
	db $1d, $00, $1f, $00, $1a, $00, $0f, $00, $1c, $00, $00, $00, $17, $00, $0b, $00
	db $1c, $00, $13, $00, $19, $00, $00, $00, $0c, $00, $1c, $00, $19, $00, $1d, $00
	db $cf, $00, $36, $00, $29, $00, $30, $00, $29, $00, $25, $00, $37, $00, $29, $00
	db $28, $00, $00, $00, $2d, $00, $32, $00, $00, $00, $2e, $00, $25, $00, $34, $00
	db $25, $00, $32
	ds 41, $00
	db $18, $00, $0f, $00, $21, $00, $00, $00, $0e, $00, $0b, $00, $1e, $00, $0f
	ds 93, $00
	db $18, $00, $0f, $00, $21, $00, $00, $00, $0e, $00, $0b, $00, $1e, $00, $0f
	ds 93, $00
	db $18, $00, $0f, $00, $21, $00, $00, $00, $0e, $00, $0b, $00, $1e, $00, $0f
	ds 93, $00
	db $18, $00, $0f, $00, $21, $00, $00, $00, $0e, $00, $0b, $00, $1e, $00, $0f
	ds 93, $00
	db $18, $00, $0f, $00, $21, $00, $00, $00, $0e, $00, $0b, $00, $1e, $00, $0f
	ds 93, $00
	db $18, $00, $0f, $00, $21, $00, $00, $00, $0e, $00, $0b, $00, $1e, $00, $0f
	ds 93, $00
	db $18, $00, $0f, $00, $21, $00, $00, $00, $0e, $00, $0b, $00, $1e, $00, $0f
	ds 93, $00
	db $18, $00, $0f, $00, $21, $00, $00, $00, $0e, $00, $0b, $00, $1e, $00, $0f
	ds 93, $00
	db $18, $00, $0f, $00, $21, $00, $00, $00, $0e, $00, $0b, $00, $1e, $00, $0f
	ds 93, $00
	db $18, $00, $0f, $00, $21, $00, $00, $00, $0e, $00, $0b, $00, $1e, $00, $0f
	ds 93, $00
	db $18, $00, $0f, $00, $21, $00, $00, $00, $0e, $00, $0b, $00, $1e, $00, $0f
	ds 91, $00

Call_0b_7580:
	ld hl, $0000
	ld [hl], $0a
	ld hl, sB6B5
	ld a, [hl]
	cp $01
	jr z, Jump_0b_75a0
	ld [hl], $01
	ld de, sA425
	ld hl, Data_0b_62f0
	ld bc, $1290
Jump_0b_7598:
	ld a, [hli]
	ld [de], a
	inc de
	dec bc
	ld a, b
	or c
	jr nz, Jump_0b_7598
Jump_0b_75a0:
	ld hl, $0000
	ld [hl], $ff
	ret

Call_0b_75a6:
	ld hl, $0000
	ld [hl], $0a
	xor a
	ld [sB6B5], a
	ld [sA37C], a
	ld hl, $0000
	ld [hl], $ff
	call Call_0b_7580
	rst $18
	ds 2629, $00
