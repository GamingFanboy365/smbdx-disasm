; Disassembled from Super Mario Bros. Deluxe (USA, Europe)
SECTION "ROM Bank $1f", ROMX[$4000], BANK[$1f]


Call_1f_4000:
	jp Jump_1f_4009
	db $c3, $fb, $68

Call_1f_4006:
	jp Jump_1f_4060
Jump_1f_4009:
	ld hl, wDE00
Jump_1f_400c:
	ld [hl], $00
	inc l
	jr nz, Jump_1f_400c
	ld a, $80
	ldh [rNR52], a
	xor a
	ldh [rNR51], a
	ld a, $77
	ldh [rNR50], a
	ld hl, Data_1f_4033
Jump_1f_401f:
	ld a, [hli]
	and a
	jr z, Jump_1f_402e
	ld b, a
	ld a, [hli]
	ld c, a
Jump_1f_4026:
	ld a, [hli]
	ldh [c], a
	inc c
	dec b
	jr nz, Jump_1f_4026
	jr Jump_1f_401f
Jump_1f_402e:
	ld a, $ff
	ldh [rNR51], a
	ret
Data_1f_4033:
	db $10, $30
	ds 16, $00
	db $05, $10, $08, $c0, $00, $00, $80, $04, $16, $c0, $00, $00, $80, $05, $1a, $00
	db $00, $00, $00, $00, $04, $20, $00, $00, $00, $80, $00
Jump_1f_4060:
	call Call_1f_43a2
	call Call_1f_448c
	call Call_1f_4737
	xor a
	ld [wDE60], a
	ld [wDE68], a
	ld [wDE70], a
	ld [wDE78], a
	ret
	ds 138, $00
	db $0f, $2c, $00, $9c, $00, $06, $01, $6b, $01, $c9, $01, $23, $02, $77, $02, $c6
	db $02, $12, $03, $56, $03, $9b, $03, $da, $03, $16, $04, $4e, $04, $83, $04, $b5
	db $04, $e5, $04, $11, $05, $3b, $05, $63, $05, $89, $05, $ac, $05, $ce, $05, $ed
	db $05
Data_1f_4132:
	db $0a, $06, $27, $06, $42, $06, $5b, $06, $72, $06, $89, $06, $9e, $06, $b2, $06
	db $c4, $06, $d6, $06, $e7, $06, $f7, $06, $06, $07, $14, $07, $21, $07, $2d, $07
	db $39, $07, $44, $07, $4f, $07, $59, $07, $62, $07, $6b, $07, $74, $07, $7b, $07
	db $83, $07, $8a, $07, $90, $07, $97, $07, $9d, $07, $a2, $07, $a7, $07, $ac, $07
	db $b1, $07, $b6, $07, $ba, $07, $be, $07, $c1, $07, $c5, $07, $c8, $07, $cb, $07
	db $ce, $07, $d1, $07, $d4, $07, $d6, $07, $d9, $07, $db, $07, $dd, $07, $df, $07

Func_1f_4192:
	ld b, $05
	ld c, $10
	ld de, wDE90
	jr Jump_1f_41b6

Func_1f_419b:
	ld b, $04
	ld c, $16
	ld de, wDE92
	jr Jump_1f_41b6
	db $06, $05, $0e, $1a, $11, $93, $de, $18, $09, $06, $04, $0e, $20, $11, $93, $de
	db $18, $00
Jump_1f_41b6:
	ld a, [hli]
	and a
	jr z, Jump_1f_41bb
	ldh [c], a
Jump_1f_41bb:
	inc c
	dec b
	jr nz, Jump_1f_41b6
	ld a, [hl]
	ld [de], a
	ret
Data_1f_41c2:
	db $39, $49, $39, $49, $39, $49, $39, $49, $39, $49, $39, $49, $39, $49, $39, $49
	db $39, $49, $39, $49, $39, $49, $39, $49, $39, $49, $39, $49, $39, $49, $39, $49
	db $39, $49, $39, $49, $39, $49, $39, $49, $39, $49, $39, $49, $39, $49, $39, $49
	db $39, $49, $39, $49, $39, $49, $39, $49, $39, $49, $39, $49, $39, $49, $39, $49
	db $39, $49, $39, $49, $39, $49, $39, $49, $39, $49, $39, $49, $39, $49, $39, $49
	db $39, $49, $39, $49, $39, $49, $39, $49, $39, $49, $39, $49, $39, $49, $39, $49
	db $39, $49, $39, $49, $39, $49, $39, $49, $39, $49, $39, $49, $39, $49, $39, $49
	db $39, $49, $39, $49, $39, $49, $39, $49, $39, $49, $39, $49, $39, $49, $39, $49
	db $39, $49, $39, $49, $5d, $49, $91, $49, $c2, $49, $e6, $49, $fc, $49, $0f, $4a
	db $48, $4a, $84, $4a, $97, $4a, $e0, $4a, $04, $4b, $22, $4b, $18, $5b, $2b, $5b
	db $94, $5b, $0d, $5c, $26, $5c, $8f, $5c, $fb, $5c, $64, $5d, $65, $5e, $89, $5e
	db $23, $5f, $a4, $5f, $b7, $5f, $e4, $5f, $f0, $5f, $53, $60, $08, $49, $2e, $4b
	db $87, $4b, $c8, $4c, $5e, $4d, $8f, $4d, $b3, $4d, $d7, $4d, $78, $4e, $e1, $4e
	db $42, $4f, $8b, $4f, $ec, $4f, $35, $50, $76, $50, $a0, $50, $6d, $51, $0d, $52
	db $4f, $52, $0b, $53, $44, $53, $c7, $53, $08, $54, $49, $54, $36, $56, $7f, $56
Data_1f_42b2:
	db $3f, $49, $3f, $49, $3f, $49, $3f, $49, $3f, $49, $3f, $49, $3f, $49, $3f, $49
	db $3f, $49, $3f, $49, $3f, $49, $3f, $49, $3f, $49, $3f, $49, $3f, $49, $3f, $49
	db $3f, $49, $3f, $49, $3f, $49, $3f, $49, $3f, $49, $3f, $49, $3f, $49, $3f, $49
	db $3f, $49, $3f, $49, $3f, $49, $3f, $49, $3f, $49, $3f, $49, $3f, $49, $3f, $49
	db $3f, $49, $3f, $49, $3f, $49, $3f, $49, $3f, $49, $3f, $49, $3f, $49, $3f, $49
	db $3f, $49, $3f, $49, $3f, $49, $3f, $49, $3f, $49, $3f, $49, $3f, $49, $3f, $49
	db $3f, $49, $3f, $49, $3f, $49, $3f, $49, $3f, $49, $3f, $49, $3f, $49, $3f, $49
	db $3f, $49, $3f, $49, $3f, $49, $3f, $49, $3f, $49, $3f, $49, $3f, $49, $3f, $49
	db $3f, $49, $3f, $49, $63, $49, $97, $49, $c8, $49, $ef, $49, $02, $4a, $15, $4a
	db $51, $4a, $8a, $4a, $a0, $4a, $e6, $4a, $1f, $4b, $2b, $4b, $1e, $5b, $31, $5b
	db $9a, $5b, $13, $5c, $2c, $5c, $95, $5c, $01, $5d, $6a, $5d, $6b, $5e, $8f, $5e
	db $29, $5f, $aa, $5f, $cf, $5f, $ed, $5f, $f6, $5f, $59, $60, $0e, $49, $34, $4b
	db $cc, $4b, $d3, $4c, $64, $4d, $95, $4d, $b9, $4d, $e2, $4d, $7e, $4e, $e7, $4e
	db $48, $4f, $91, $4f, $f2, $4f, $3b, $50, $82, $50, $ab, $50, $78, $51, $18, $52
	db $58, $52, $11, $53, $4a, $53, $cd, $53, $0e, $54, $57, $54, $47, $56, $85, $56

Call_1f_43a2:
	ld hl, wDE60
	ld a, [hl]
	and a
	jr z, Jump_1f_43f9
	cp $80
	jp nc, Jump_1f_67f1
	cp $42
	jp c, Jump_1f_4485
	cp $79
	jp nc, Jump_1f_4485
	ld a, [wDEC6]
	and a
	jr z, Jump_1f_43f3
	cp $01
	jr z, Jump_1f_43db
	ld a, [hl]
	cp $4d
	jr z, Jump_1f_43f3
	cp $4e
	jr z, Jump_1f_43f3
	cp $56
	jr z, Jump_1f_43f3
	cp $5b
	jp c, Jump_1f_4485
	cp $5f
	jp nc, Jump_1f_4485
	jr Jump_1f_43f3
Jump_1f_43db:
	ld a, [hl]
	cp $4d
	jr z, Jump_1f_43f3
	cp $4e
	jr z, Jump_1f_43f3
	cp $53
	jp c, Jump_1f_4485
	cp $5f
	jp nc, Jump_1f_4485
	cp $57
	jp z, Jump_1f_4485
Jump_1f_43f3:
	ld a, [hl]
	ld hl, Data_1f_41c2
	jr Jump_1f_4400
Jump_1f_43f9:
	inc hl
	ld a, [hl]
	and a
	ret z
	ld hl, Data_1f_42b2
Jump_1f_4400:
	call Call_1f_6838
	ld de, wDE90
	ld bc, wDE94
	jp hl
	db $3e, $02, $18, $07, $3e, $01, $ea, $a0, $de

Call_1f_4413:
	ld a, $01
	ld [wDEC6], a
Jump_1f_4418:
	ld a, [wDE60]
	ld [wDE61], a
	xor a
	ld [wDE90], a
	ld [wDE94], a
	ld [wDEE2], a
	ld a, [wDE1F]
	set 7, a
	ld [wDE1F], a
	ld a, [wDED2]
	res 0, a
	ld [wDED2], a
	jp Call_1f_684d

Call_1f_443b:
	ld a, $11
	ldh [rNR12], a
	ld a, $80
	ldh [rNR14], a
	jr Jump_1f_444b

Call_1f_4445:
	ld hl, Data_1f_446b
	call Call_1f_684d
Jump_1f_444b:
	xor a
	ld [wDE61], a
	ld [wDE90], a
	ld [wDE94], a
	ld [wDEBC], a
	ld [wDEA0], a
	ld [wDEC6], a
	ld a, $08
	ldh [rNR10], a
	ld a, [wDE1F]
	res 7, a
	ld [wDE1F], a
	ret
Data_1f_446b:
	db $08, $3f, $08, $00, $c1, $01
Jump_1f_4471:
	ld b, $02
	ld c, $13
	ld de, wDE90
	jp Jump_1f_6871

Func_1f_447b:
	ld b, $02
	ld c, $18
	ld de, wDE92
	jp Jump_1f_6871
Jump_1f_4485:
	xor a
	ld [wDE60], a
	jp Call_1f_43a2

Call_1f_448c:
	ld hl, wDE70
	ld a, [hl]
	and a
	jr z, Jump_1f_44f3
	cp $05
	jr c, Jump_1f_44a1
	cp $24
	jp c, Jump_1f_4610
	cp $3e
	jp nc, Jump_1f_4610
Jump_1f_44a1:
	ld a, [wDEC8]
	and a
	jp z, Jump_1f_44da
	cp $01
	jr z, Jump_1f_44ca
	cp $02
	jr z, Jump_1f_44bd
	ld a, [hl]
	cp $2d
	jp c, Jump_1f_4610
	cp $2f
	jp nc, Jump_1f_4610
	jr Jump_1f_44ed
Jump_1f_44bd:
	ld a, [hl]
	cp $2c
	jp c, Jump_1f_4610
	cp $2f
	jp nc, Jump_1f_4610
	jr Jump_1f_44ed
Jump_1f_44ca:
	ld a, [hl]
	cp $25
	jp z, Jump_1f_44ed
	cp $2b
	jp c, Jump_1f_4610
	cp $2f
	jp nc, Jump_1f_4610
Jump_1f_44da:
	ld a, [hl]
	cp $24
	jr nz, Jump_1f_44ed
	ld a, [wDE71]
	cp $38
	jr c, Jump_1f_44ed
	cp $3d
	jr nc, Jump_1f_44ed
	jp Jump_1f_4610
Jump_1f_44ed:
	ld a, [hl]
	ld hl, Data_1f_4509
	jr Jump_1f_44fa
Jump_1f_44f3:
	inc hl
	ld a, [hl]
	and a
	ret z
	ld hl, Data_1f_4583
Jump_1f_44fa:
	call Call_1f_6838
	ld de, wDE92
	ld bc, wDE96
	ld a, [wDECD]
	and a
	ret nz
	jp hl
Data_1f_4509:
	db $18, $4d, $2d, $4e, $0e, $51, $52, $55, $62, $57, $62, $57, $62, $57, $62, $57
	db $62, $57, $62, $57, $62, $57, $62, $57, $62, $57, $62, $57, $62, $57, $62, $57
	db $62, $57, $62, $57, $62, $57, $62, $57, $62, $57, $62, $57, $62, $57, $62, $57
	db $62, $57, $62, $57, $62, $57, $62, $57, $62, $57, $62, $57, $62, $57, $62, $57
	db $62, $57, $62, $57, $62, $57, $62, $57, $82, $57, $1c, $58, $af, $58, $08, $59
	db $64, $59, $dc, $60, $1b, $61, $44, $61, $a4, $61, $24, $62, $a7, $59, $ea, $59
	db $27, $5a, $5a, $48, $b5, $48, $4d, $62, $53, $62, $5a, $62, $a4, $62, $fc, $62
	db $4c, $63, $9c, $63, $ec, $63, $67, $64, $06, $65
Data_1f_4583:
	db $1e, $4d, $33, $4e, $14, $51, $58, $55, $68, $57, $68, $57, $68, $57, $68, $57
	db $68, $57, $68, $57, $68, $57, $68, $57, $68, $57, $68, $57, $68, $57, $68, $57
	db $68, $57, $68, $57, $68, $57, $68, $57, $68, $57, $68, $57, $68, $57, $68, $57
	db $68, $57, $68, $57, $68, $57, $68, $57, $68, $57, $68, $57, $68, $57, $68, $57
	db $68, $57, $68, $57, $68, $57, $68, $57, $90, $57, $22, $58, $b5, $58, $0e, $59
	db $6a, $59, $05, $61, $21, $61, $4a, $61, $aa, $61, $2a, $62, $ad, $59, $f0, $59
	db $2d, $5a, $60, $48, $bb, $48, $50, $62, $56, $62, $60, $62, $ad, $62, $07, $63
	db $57, $63, $a7, $63, $f7, $63, $72, $64, $11, $65, $c5, $0e, $30, $2a, $e2, $0c
	db $79, $fe, $40, $20, $f8, $c1, $c9, $af, $e0, $1a, $c3, $fd, $45
Jump_1f_4610:
	xor a
	ld [wDE70], a
	jp Call_1f_448c
Data_1f_4617:
	db $5e, $47, $5e, $47, $5e, $47, $5e, $47, $5e, $47, $5e, $47, $5e, $47, $5e, $47
	db $5e, $47, $5e, $47, $5e, $47, $5e, $47, $5e, $47, $5e, $47, $5e, $47, $5e, $47
	db $5e, $47, $5e, $47, $5e, $47, $5e, $47, $5e, $47, $5e, $47, $5e, $47, $5e, $47
	db $5e, $47, $5e, $47, $5e, $47, $5e, $47, $5e, $47, $5e, $47, $5e, $47, $5e, $47
	db $5e, $47, $5e, $47, $5e, $47, $5e, $47, $5e, $47, $5e, $47, $5e, $47, $5e, $47
	db $5e, $47, $5e, $47, $5e, $47, $5e, $47, $5e, $47, $5e, $47, $5e, $47, $5e, $47
	db $5e, $47, $5e, $47, $5e, $47, $5e, $47, $5e, $47, $5e, $47, $5e, $47, $5e, $47
	db $5e, $47, $5e, $47, $5e, $47, $5e, $47, $5e, $47, $2d, $52, $70, $65, $fb, $51
	db $5c, $5a, $ea, $5a, $8d, $65, $13, $66, $3c, $66, $00, $67, $4c, $67, $c3, $67
Data_1f_46a7:
	db $5b, $47, $5b, $47, $5b, $47, $5b, $47, $5b, $47, $5b, $47, $5b, $47, $5b, $47
	db $5b, $47, $5b, $47, $5b, $47, $5b, $47, $5b, $47, $5b, $47, $5b, $47, $5b, $47
	db $5b, $47, $5b, $47, $5b, $47, $5b, $47, $5b, $47, $5b, $47, $5b, $47, $5b, $47
	db $5b, $47, $5b, $47, $5b, $47, $5b, $47, $5b, $47, $5b, $47, $5b, $47, $5b, $47
	db $5b, $47, $5b, $47, $5b, $47, $5b, $47, $5b, $47, $5b, $47, $5b, $47, $5b, $47
	db $5b, $47, $5b, $47, $5b, $47, $5b, $47, $5b, $47, $5b, $47, $5b, $47, $5b, $47
	db $5b, $47, $5b, $47, $5b, $47, $5b, $47, $5b, $47, $5b, $47, $5b, $47, $5b, $47
	db $5b, $47, $5b, $47, $5b, $47, $5b, $47, $5b, $47, $33, $52, $76, $65, $01, $52
	db $62, $5a, $f0, $5a, $b0, $65, $1f, $66, $48, $66, $06, $67, $bc, $67, $c9, $67

Call_1f_4737:
	ld hl, wDE78
	ld a, [hl]
	and a
	jr z, Jump_1f_4761
	cp $3e
	jp c, Jump_1f_47bd
	cp $49
	jp nc, Jump_1f_47bd
	ld a, [wDEC9]
	and a
	jp z, Jump_1f_4755
	ld a, [hl]
	cp $45
	jp nz, Jump_1f_47bd
Jump_1f_4755:
	ld a, [hl]
	ld hl, Data_1f_4617
	jr Jump_1f_4768
	db $c3, $95, $47, $21, $78, $de
Jump_1f_4761:
	inc hl
	ld a, [hl]
	and a
	ret z
	ld hl, Data_1f_46a7
Jump_1f_4768:
	call Call_1f_6838
	ld de, wDE93
	ld bc, wDE98
	jp hl
	db $3e, $01, $ea, $c9, $de

Func_1f_4777:
	ld a, [wDE78]
	ld [wDE79], a
	xor a
	ld [wDE93], a
	ld [wDE98], a
	ld a, [wDE4F]
	set 7, a
	ld [wDE4F], a
	jp Call_1f_6868

Call_1f_478f:
	ld hl, Data_1f_47ae
	call Call_1f_6868
Jump_1f_4795:
	xor a
	ld [wDE79], a
	ld [wDE93], a
	ld [wDE98], a
	ld [wDEBF], a
	ld [wDEC9], a
	ld a, [wDE4F]
	res 7, a
	ld [wDE4F], a
	ret
Data_1f_47ae:
	db $00, $08, $00, $80, $01, $06, $02, $0e, $22, $11, $93, $de, $c3, $71, $68
Jump_1f_47bd:
	xor a
	ld [wDE78], a
	jp Call_1f_4737
	db $3e, $02, $18, $0a, $3e, $03, $18, $06, $3e, $04, $18, $02

Func_1f_47d0:
	ld a, $01
	ld [wDEC8], a
Jump_1f_47d5:
	ld a, [wDE70]
	ld [wDE71], a
	ld a, [wDE2F]
	set 7, a
	ld [wDE2F], a
	xor a
	ld [wDE92], a
	ld [wDE96], a
	ld a, [wDED2]
	res 1, a
	ld [wDED2], a
	jp Call_1f_6856

Call_1f_47f5:
	ld hl, Data_1f_480e
	call Call_1f_6856
Jump_1f_47fb:
	xor a
	ld [wDE92], a
	ld [wDE96], a
	ld [wDE71], a
	ld [wDEC8], a
	ld hl, wDE2F
	res 7, [hl]
	ret
Data_1f_480e:
	db $3f, $08, $00, $c1, $01, $3e, $01

Func_1f_4815:
	ld [wDEC9], a
	call Call_1f_481e
	jp Call_1f_685f

Call_1f_481e:
	ld a, [wDE78]
	ld [wDE79], a
	xor a
	ld [wDE93], a
	ld [wDE98], a
	push hl
	ld hl, wDE3F
	set 7, [hl]
	pop hl
	ret
Data_1f_4833:
	db $00, $00, $00, $00, $00, $01
Jump_1f_4839:
	ld hl, Data_1f_4833
	call Call_1f_685f
	xor a
	ld [wDE79], a
	ld [wDE93], a
	ld [wDE98], a
	ld [wDEBF], a
	ld [wDEC9], a
	ld hl, wDE3F
	res 7, [hl]
	ld a, $01
	ld [wDEE7], a
	ret
	db $21, $b0, $48, $c3

Func_1f_485e:
	push de
	ld b, a
	call Call_1f_6845
	jp z, Call_1f_47f5
	cpl
	add a, $27
	ld d, $00
	srl a
	ret c
	cp $07
	jr nz, Jump_1f_487a
	ld a, $73
	ldh [rNR22], a
	ld a, $07
	ld d, $80
Jump_1f_487a:
	ld hl, Data_1f_488c
	call Call_1f_6838
	ld a, l
	ldh [rNR23], a
	ld a, h
	or d
	ldh [rNR24], a
	ld a, $80
	ldh [rNR21], a
	ret
Data_1f_488c:
	db $42, $06, $06, $07, $9e, $06, $39, $07, $d6, $06, $59, $07, $b2, $06, $f7, $06
	db $59, $07, $b2, $06, $f7, $06, $59, $07, $b2, $06, $f7, $06, $59, $07, $b2, $06
	db $f7, $06, $59, $07, $80, $98, $39, $87, $26, $21, $03, $49, $c3

Func_1f_48b9:
	push de
	ld b, a
	call Call_1f_6845
	jp z, Jump_1f_47fb
	cpl
	add a, $1f
	ld d, $00
	srl a
	ret c
	cp $09
	jr nz, Jump_1f_48d5
	ld a, $e1
	ldh [rNR22], a
	ld a, $09
	ld d, $80
Jump_1f_48d5:
	ld hl, Data_1f_48e7
	call Call_1f_6838
	ld a, l
	ldh [rNR23], a
	ld a, h
	or d
	ldh [rNR24], a
	ld a, $80
	ldh [rNR21], a
	ret
Data_1f_48e7:
	db $42, $06, $0a, $06, $ed, $05, $ac, $05, $63, $05, $89, $05, $ac, $05, $ce, $05
	db $ac, $05, $89, $05, $63, $05, $89, $05, $ac, $05, $ce, $05, $80, $a9, $72, $86
	db $1e, $21, $2d, $49, $c3, $18, $44

Func_1f_490e:
	call Call_1f_6845
	ret nz
	call Call_1f_6849
	cp $06
	jp z, Jump_1f_444b
	ld hl, Data_1f_4923
	call Call_1f_6838
	jp Call_1f_684d
Data_1f_4923:
	db $33, $49, $2d, $49, $33, $49, $2d, $49, $33, $49, $17, $b8, $81, $39, $c7, $04
	db $17, $b8, $81, $06, $c7, $04

Func_1f_4939:
	ld hl, Data_1f_4951
	jp Jump_1f_4418

Func_1f_493f:
	call Call_1f_6845
	ret nz
	call Call_1f_6849
	cp $02
	jp z, Jump_1f_444b
	ld hl, Data_1f_4957
	jp Call_1f_684d
Data_1f_4951:
	db $37, $80, $e1, $d6, $86, $03
Data_1f_4957:
	db $67, $40, $e2, $e7, $86, $23

Func_1f_495d:
	ld hl, Data_1f_498b
	jp Jump_1f_4418

Func_1f_4963:
	call Call_1f_6845
	jp z, Call_1f_443b
	cpl
	add a, $0b
	ld hl, Data_1f_4979
	call Call_1f_6838
	ld a, l
	ldh [rNR13], a
	ld a, h
	ldh [rNR14], a
	ret
Data_1f_4979:
	db $11, $05, $b5, $04, $4e, $04, $da, $03, $56, $03, $9b, $03, $da, $03, $16, $04
	db $4e, $04
Data_1f_498b:
	db $08, $80, $d8, $63, $85, $0a

Func_1f_4991:
	ld hl, Data_1f_49b0
	jp Jump_1f_4418

Func_1f_4997:
	call Call_1f_6845
	ret nz
	call Call_1f_6849
	cp $03
	jp z, Call_1f_443b
	ld hl, Data_1f_49ac
	call Call_1f_6838
	jp Call_1f_684d
Data_1f_49ac:
	db $b6, $49, $bc, $49
Data_1f_49b0:
	db $27, $a8, $49, $d6, $c6, $05, $27, $a8, $11, $d6, $c6, $02, $27, $a8, $49, $21
	db $c7, $06

Func_1f_49c2:
	ld hl, Data_1f_49da
	jp Jump_1f_4418

Func_1f_49c8:
	call Call_1f_6845
	ret nz
	call Call_1f_6849
	cp $02
	jp z, Jump_1f_444b
	ld hl, Data_1f_49e0
	jp Call_1f_684d
Data_1f_49da:
	db $44, $bb, $e8, $e7, $c6, $06
Data_1f_49e0:
	db $44, $bb, $e8, $44, $c7, $04

Func_1f_49e6:
	call Call_1f_68fb
	ld hl, Data_1f_49f6
	jp Jump_1f_4418

Func_1f_49ef:
	call Call_1f_6845
	ret nz
	jp Call_1f_4445
Data_1f_49f6:
	db $37, $80, $98, $89, $85, $3d

Func_1f_49fc:
	ld hl, Data_1f_4a09
	jp Jump_1f_4418

Func_1f_4a02:
	call Call_1f_6845
	ret nz
	jp z, Jump_1f_444b
Data_1f_4a09:
	ld [$9180], sp
	ld a, e
	add a, a
	db $10

Func_1f_4a0f:
	ld hl, Data_1f_4a30
	jp Jump_1f_4418

Func_1f_4a15:
	call Call_1f_6845
	ret nz
	call Call_1f_6849
	cp $04
	jp z, Call_1f_443b
	ld hl, Data_1f_4a2a
	call Call_1f_6838
	jp Call_1f_684d
Data_1f_4a2a:
	db $36, $4a, $3c, $4a, $42, $4a
Data_1f_4a30:
	db $08, $ba, $d8, $63, $c5, $01, $08, $ba, $d8, $b2, $c6, $01, $08, $ba, $d8, $59
	db $c7, $01, $08, $ba, $d8, $ac, $c7, $01

Func_1f_4a48:
	call Call_1f_68fb
	ld hl, Data_1f_4a6c
	jp Jump_1f_4418

Func_1f_4a51:
	call Call_1f_6845
	ret nz
	call Call_1f_6849
	cp $04
	jp z, Call_1f_4445
	ld hl, Data_1f_4a66
	call Call_1f_6838
	jp Call_1f_684d
Data_1f_4a66:
	db $72, $4a, $78, $4a, $7e, $4a
Data_1f_4a6c:
	db $1f, $b0, $f1, $d6, $c6, $03, $1f, $b0, $f1, $e7, $c6, $03, $1f, $b0, $f1, $f7
	db $c6, $03, $1f, $b0, $f1, $c4, $c6, $03, $21, $91, $4a, $c3, $18, $44, $cd, $45
	db $68, $c0, $c3, $45, $44, $1f, $80, $f8, $27, $86, $3a

Func_1f_4a97:
	ld hl, Data_1f_4ad4
	call Call_1f_6897
	jp Jump_1f_4418

Func_1f_4aa0:
	call Call_1f_6845
	jr nz, Jump_1f_4ab6
	call Call_1f_6849
	cp $02
	jp z, Call_1f_4445
	ld hl, Data_1f_4ada
	call Call_1f_6897
	jp Call_1f_684d
Jump_1f_4ab6:
	ld hl, hFF9C
	jp Jump_1f_4abc
Jump_1f_4abc:
	ld a, [wDEC0]
	ld e, a
	ld a, [wDEC1]
	ld d, a
	add hl, de
	ld a, l
	ld [wDEC0], a
	ldh [rNR13], a
	ld a, h
	and $07
	ldh [rNR14], a
	ld [wDEC1], a
	ret
Data_1f_4ad4:
	db $08, $80, $f8, $83, $84, $08
Data_1f_4ada:
	db $08, $80, $f8, $42, $86, $0e

Func_1f_4ae0:
	ld hl, Data_1f_4af8
	jp Jump_1f_4418

Func_1f_4ae6:
	call Call_1f_6845
	ret nz
	call Call_1f_6849
	cp $02
	jp z, Jump_1f_444b
	ld hl, Data_1f_4afe
	jp Call_1f_684d
Data_1f_4af8:
	db $37, $80, $e1, $42, $86, $03
Data_1f_4afe:
	db $47, $40, $e2, $4b, $86, $23

Func_1f_4b04:
	call Call_1f_47f5
	call Call_1f_478f
	ld a, [wDE69]
	and a
	jr z, Jump_1f_4b13
	ld [wDED1], a
Jump_1f_4b13:
	xor a
	ld [wDE69], a
	ld [wDED2], a
	ldh [rNR32], a
	jp Call_1f_443b
	db $c3, $4b, $44

Func_1f_4b22:
	ld a, [wDED1]
	and a
	jr z, Jump_1f_4b2b
	ld [wDE69], a
Jump_1f_4b2b:
	jp Jump_1f_444b

Func_1f_4b2e:
	ld hl, Data_1f_4b57
	jp Jump_1f_4418

Func_1f_4b34:
	call Call_1f_6845
	ret nz
	call Call_1f_6849
	cp $08
	jp z, Jump_1f_444b
	ld hl, Data_1f_4b49
	call Call_1f_6838
	jp Call_1f_684d
Data_1f_4b49:
	db $5d, $4b, $63, $4b, $69, $4b, $6f, $4b, $75, $4b, $7b, $4b, $81, $4b
Data_1f_4b57:
	db $1c, $80, $f7, $ac, $85, $04, $1c, $80, $11, $d6, $86, $01, $1c, $80, $f7, $ac
	db $85, $05, $17, $80, $c2, $06, $87, $03, $17, $80, $a2, $06, $87, $03, $17, $80
	db $72, $06, $87, $03, $17, $80, $42, $06, $87, $03, $17, $80, $22, $06, $87, $03

Func_1f_4b87:
	call Call_1f_68fb
	xor a
	ld [wDE95], a
	ld [wDE96], a
	ld [wDE98], a
	ld hl, Data_1f_4ba6
	call Call_1f_4413
	ld hl, Data_1f_4bac
	call Call_1f_6856
	ld hl, Data_1f_4bb7
	jp Call_1f_6868
Data_1f_4ba6:
	db $08, $40, $c2, $59, $87, $06
Data_1f_4bac:
	db $40, $c2, $2d, $87, $06, $00, $00, $20, $f8, $06, $3a
Data_1f_4bb7:
	db $00, $08, $00, $00, $3a, $00, $11, $22, $33, $44, $55, $66, $77, $88, $99, $aa
	db $bb, $cc, $dd, $ee, $ff

Func_1f_4bcc:
	call Call_1f_6845
	jr nz, Jump_1f_4be2
	call Call_1f_6849
	cp $13
	jp z, Jump_1f_444b
	ld hl, Data_1f_4c44
	call Call_1f_6838
	call Call_1f_684d
Jump_1f_4be2:
	ld de, wDE92
	call Call_1f_6845
	jr nz, Jump_1f_4bf9
	ld bc, wDE95
	call Call_1f_6849
	ld hl, Data_1f_4c0f
	call Call_1f_6838
	call Call_1f_6856
Jump_1f_4bf9:
	ld de, wDE93
	call Call_1f_6845
	ret nz
	ld bc, wDE98
	call Call_1f_6849
	ld hl, Data_1f_4c36
	call Call_1f_6838
	jp Call_1f_6868
Data_1f_4c0f:
	db $22, $4c, $1d, $4c, $27, $4c, $1d, $4c, $2c, $4c, $1d, $4c, $31, $4c, $40, $11
	db $2d, $87, $06, $40, $c2, $39, $87, $06, $40, $c2, $44, $87, $06, $40, $c2, $4f
	db $87, $06, $40, $c2, $59, $87, $ff
Data_1f_4c36:
	db $3a, $4c, $3f, $4c, $00, $71, $51, $80, $10, $00, $71, $51, $80, $ff
Data_1f_4c44:
	db $6e, $4c, $68, $4c, $74, $4c, $68, $4c, $7a, $4c, $68, $4c, $80, $4c, $86, $4c
Data_1f_4c54:
	db $8c, $4c, $92, $4c, $98, $4c, $9e, $4c, $a4, $4c, $aa, $4c, $b0, $4c, $b6, $4c
	db $bc, $4c, $c2, $4c, $08, $40, $11, $59, $87, $06, $08, $40, $c2, $62, $87, $06
	db $08, $40, $c2, $6b, $87, $06, $08, $40, $c2, $74, $87, $06, $08, $40, $c2, $7b
	db $87, $10
Data_1f_4c86:
	db $17, $00, $f8, $44, $87, $07, $08, $00, $08, $00, $8f, $09, $08, $00, $f8, $62
	db $87, $01, $08, $00, $e8, $5f, $87, $01, $08, $00, $d8, $5c, $87, $01, $08, $00
	db $c8, $59, $87, $01, $08, $00, $b8, $56, $87, $01, $08, $00, $a8, $53, $87, $01
	db $08, $00, $98, $50, $87, $01, $08, $00, $88, $4d, $87, $01, $08, $00, $11, $4d
	db $87, $03, $3e, $01, $ea, $70, $de, $21

Func_1f_4cce:
	ld a, [wC34C]
	inc de
	ld b, h
	call Call_1f_6845
	ret nz
	call Call_1f_6849
	cp $0a
	jp z, Jump_1f_444b
	ld hl, Data_1f_4ce8
	call Call_1f_6838
	jp Call_1f_684d
Data_1f_4ce8:
	db $00, $4d, $06, $4d, $0c, $4d, $fa, $4c, $00, $4d, $06, $4d, $0c, $4d, $fa, $4c
	db $12, $4d, $08, $80, $d1, $ac, $87, $01, $08, $80, $72, $ac, $87, $05, $08, $80
	db $c1, $a7, $87, $01, $08, $80, $72, $a7, $87, $05, $08, $80, $72, $ac, $87, $0e
	db $21, $45, $4d, $c3

Func_1f_4d1c:
	push de
	ld b, a
	call Call_1f_6845
	ret nz
	call Call_1f_6849
	cp $0a
	jp z, Jump_1f_47fb
	ld hl, Data_1f_4d33
	call Call_1f_6838
	jp Call_1f_6856
Data_1f_4d33:
	db $4a, $4d, $4f, $4d, $54, $4d, $45, $4d, $4a, $4d, $4f, $4d, $54, $4d, $45, $4d
	db $59, $4d, $80, $d1, $9d, $87, $01, $80, $72, $9d, $87, $05, $80, $f1, $97, $87
	db $01, $80, $72, $97, $87, $05, $80, $72, $9d, $87, $0e

Func_1f_4d5e:
	ld hl, Data_1f_4d7d
	jp Jump_1f_4418

Func_1f_4d64:
	call Call_1f_6845
	ret nz
	call Call_1f_6849
	cp $03
	jp z, Call_1f_443b
	ld hl, Data_1f_4d79
	call Call_1f_6838
	jp Call_1f_684d
Data_1f_4d79:
	db $83, $4d, $89, $4d
Data_1f_4d7d:
	db $2f, $a8, $49, $74, $c7, $05, $2f, $a8, $11, $74, $c7, $02, $2f, $a8, $49, $14
	db $c7, $06

Func_1f_4d8f:
	ld hl, Data_1f_4da7
	jp Jump_1f_4418

Func_1f_4d95:
	call Call_1f_6845
	ret nz
	call Call_1f_6849
	cp $02
	jp z, Jump_1f_444b
	ld hl, Data_1f_4dad
	jp Call_1f_684d
Data_1f_4da7:
	db $08, $40, $c7, $d6, $86, $05
Data_1f_4dad:
	db $08, $40, $62, $d6, $86, $0e

Func_1f_4db3:
	ld hl, Data_1f_4dcb
	jp Jump_1f_4418

Func_1f_4db9:
	call Call_1f_6845
	ret nz
	call Call_1f_6849
	cp $02
	jp z, Jump_1f_444b
	ld hl, Data_1f_4dd1
	jp Call_1f_684d
Data_1f_4dcb:
	db $08, $40, $e7, $6b, $87, $05
Data_1f_4dd1:
	db $08, $40, $87, $6b, $87, $38, $3e, $02

Func_1f_4dd9:
	ld [wDE70], a
	ld hl, Data_1f_4e09
	jp Jump_1f_4418

Func_1f_4de2:
	call Call_1f_6845
	ret nz
	call Call_1f_6849
	cp $0a
	jp z, Jump_1f_444b
	ld hl, Data_1f_4df7
	call Call_1f_6838
	jp Call_1f_684d
Data_1f_4df7:
	db $0f, $4e, $15, $4e, $1b, $4e, $09, $4e, $0f, $4e, $15, $4e, $1b, $4e, $21, $4e
	db $27, $4e
Data_1f_4e09:
	db $08, $80, $b1, $a2, $87, $01, $08, $80, $72, $a2, $87, $05, $08, $80, $b1, $ac
	db $87, $01, $08, $80, $72, $ac, $87, $05, $08, $80, $b1, $c1, $87, $01, $08, $80
	db $72, $c1, $87, $0e, $21, $5a, $4e, $c3

Func_1f_4e31:
	push de
	ld b, a
	call Call_1f_6845
	ret nz
	call Call_1f_6849
	cp $0a
	jp z, Jump_1f_47fb
	ld hl, Data_1f_4e48
	call Call_1f_6838
	jp Call_1f_6856
Data_1f_4e48:
	db $5f, $4e, $64, $4e, $69, $4e, $5a, $4e, $5f, $4e, $64, $4e, $69, $4e, $6e, $4e
	db $73, $4e, $80, $b1, $90, $87, $01, $80, $72, $90, $87, $05, $80, $b1, $9d, $87
	db $01, $80, $72, $9d, $87, $05, $80, $b1, $ac, $87, $01, $80, $72, $ac, $87, $0e
	db $21, $b1, $4e, $c3, $18, $44

Func_1f_4e7e:
	call Call_1f_6845
	ret nz
	call Call_1f_6849
	cp $10
	jp z, Jump_1f_444b
	ld hl, Data_1f_4e93
	call Call_1f_6838
	jp Call_1f_684d
Data_1f_4e93:
	db $b7, $4e, $bd, $4e, $c3, $4e, $c9, $4e, $b7, $4e, $bd, $4e, $c3, $4e, $c9, $4e
	db $cf, $4e, $bd, $4e, $c3, $4e, $c9, $4e, $cf, $4e, $d5, $4e, $db, $4e, $08, $bc
	db $c8, $59, $c7, $02, $08, $bc, $c8, $6b, $c7, $02, $08, $bc, $c8, $7b, $c7, $02
	db $08, $bc, $c8, $83, $c7, $02, $08, $bc, $c8, $90, $c7, $02, $08, $bc, $c8, $9d
	db $c7, $02, $08, $bc, $c8, $a2, $c7, $02, $08, $80, $c1, $ac, $87, $0f

Func_1f_4ee1:
	ld hl, Data_1f_4f0c
	jp Jump_1f_4418

Func_1f_4ee7:
	call Call_1f_6845
	ret nz
	call Call_1f_6849
	cp $09
	jp z, Jump_1f_444b
	ld hl, Data_1f_4efc
	call Call_1f_6838
	jp Call_1f_684d
Data_1f_4efc:
	db $12, $4f, $18, $4f, $1e, $4f, $24, $4f, $2a, $4f, $30, $4f, $36, $4f, $3c, $4f
Data_1f_4f0c:
	db $37, $a8, $d8, $d6, $c6, $02, $37, $70, $d8, $d6, $c6, $06, $2f, $74, $c2, $44
	db $c7, $06, $2f, $74, $a2, $44, $c7, $06, $2f, $74, $82, $44, $c7, $06, $2f, $74
	db $62, $44, $c7, $06, $2f, $74, $52, $44, $c7, $06, $2f, $74, $42, $44, $c7, $06
	db $2f, $74, $22, $44, $c7, $06

Func_1f_4f42:
	ld hl, Data_1f_4f67
	jp Jump_1f_4418

Func_1f_4f48:
	call Call_1f_6845
	ret nz
	call Call_1f_6849
	cp $06
	jp z, Jump_1f_444b
	ld hl, Data_1f_4f5d
	call Call_1f_6838
	jp Call_1f_684d
Data_1f_4f5d:
	db $6d, $4f, $73, $4f, $79, $4f, $7f, $4f, $85, $4f
Data_1f_4f67:
	db $37, $a8, $98, $d6, $c6, $02, $37, $74, $98, $d6, $c6, $05, $2f, $74, $82, $39
	db $c7, $06, $2f, $74, $62, $39, $c7, $06, $2f, $74, $42, $39, $c7, $06, $2f, $74
	db $22, $39, $c7, $06, $21, $b6, $4f, $c3, $18, $44

Func_1f_4f91:
	call Call_1f_6845
	ret nz
	call Call_1f_6849
	cp $09
	jp z, Jump_1f_444b
	ld hl, Data_1f_4fa6
	call Call_1f_6838
	jp Call_1f_684d
Data_1f_4fa6:
	db $bc, $4f, $c2, $4f, $c8, $4f, $ce, $4f, $d4, $4f, $da, $4f, $e0, $4f, $e6, $4f
	db $36, $a8, $f8, $42, $c6, $02, $36, $70, $f8, $42, $c6, $06, $2e, $74, $e2, $e7
	db $c6, $06, $2e, $74, $c2, $e7, $c6, $06, $2e, $74, $a2, $e7, $c6, $06, $2e, $74
	db $82, $e7, $c6, $06, $2e, $74, $62, $e7, $c6, $06, $2e, $74, $52, $e7, $c6, $06
	db $2e, $74, $22, $e7, $c6, $06, $21, $11, $50, $c3, $18, $44

Func_1f_4ff2:
	call Call_1f_6845
	ret nz
	call Call_1f_6849
	cp $06
	jp z, Jump_1f_444b
	ld hl, Data_1f_5007
	call Call_1f_6838
	jp Call_1f_684d
Data_1f_5007:
	db $17, $50, $1d, $50, $23, $50, $29, $50, $2f, $50, $36, $a8, $b8, $42, $c6, $02
	db $36, $74, $b8, $42, $c6, $05, $2e, $74, $a2, $d6, $c6, $06, $2e, $74, $82, $d6
	db $c6, $06, $2e, $74, $62, $d6, $c6, $06, $2e, $74, $42, $d6, $c6, $06

Func_1f_5035:
	ld hl, Data_1f_5058
	jp Jump_1f_4418

Func_1f_503b:
	call Call_1f_6845
	ret nz
	call Call_1f_6849
	cp $05
	jp z, Jump_1f_444b
	ld hl, Data_1f_5050
	call Call_1f_6838
	jp Call_1f_684d
Data_1f_5050:
	db $5e, $50, $64, $50, $6a, $50, $70, $50
Data_1f_5058:
	db $36, $a8, $f8, $63, $c4, $02, $36, $74, $c8, $42, $c6, $04, $2e, $74, $b2, $d6
	db $c6, $05, $2e, $74, $92, $d6, $c6, $05, $2e, $74, $72, $d6, $c6, $05

Func_1f_5076:
	ld a, [wDE69]
	cp $22
	ret z
	ld hl, Data_1f_5094
	jp Jump_1f_4418

Func_1f_5082:
	call Call_1f_6845
	ret nz
	call Call_1f_6849
	cp $02
	jp z, Jump_1f_444b
	ld hl, Data_1f_509a
	jp Call_1f_684d
Data_1f_5094:
	db $08, $b4, $78, $59, $c7, $02
Data_1f_509a:
	db $08, $80, $27, $59, $87, $0e

Func_1f_50a0:
	ld a, $03
	ld [wDE70], a
	ld hl, Data_1f_50d2
	jp Call_1f_4413

Func_1f_50ab:
	call Call_1f_6845
	ret nz
	call Call_1f_6849
	cp $0a
	jp z, Jump_1f_444b
	ld hl, Data_1f_50c0
	call Call_1f_6838
	jp Call_1f_684d
Data_1f_50c0:
	db $d8, $50, $de, $50, $e4, $50, $ea, $50, $f0, $50, $f6, $50, $fc, $50, $02, $51
	db $08, $51
Data_1f_50d2:
	db $08, $b8, $a1, $83, $c7, $03, $08, $b8, $91, $ac, $c7, $03, $08, $b8, $a1, $9d
	db $c7, $03, $08, $b8, $b1, $be, $c7, $03, $08, $b8, $c1, $ac, $c7, $03, $08, $b8
	db $a1, $c8, $c7, $03, $08, $b8, $91, $be, $c7, $03, $08, $b8, $81, $d4, $c7, $03
	db $08, $b8, $61, $cb, $c7, $03, $08, $b8, $41, $db, $c7, $03

Func_1f_510e:
	ld hl, Data_1f_513b
	jp Jump_1f_47d5

Func_1f_5114:
	call Call_1f_6845
	ret nz
	call Call_1f_6849
	cp $0a
	jp z, Jump_1f_47fb
	ld hl, Data_1f_5129
	call Call_1f_6838
	jp Call_1f_6856
Data_1f_5129:
	db $40, $51, $45, $51, $4a, $51, $4f, $51, $54, $51, $59, $51, $5e, $51, $63, $51
	db $68, $51
Data_1f_513b:
	db $90, $47, $83, $c7, $08, $a0, $38, $ac, $c7, $03, $a0, $48, $9d, $c7, $03, $a0
	db $58, $be, $c7, $03, $a0, $68, $ac, $c7, $03, $a0, $58, $c8, $c7, $03, $a0, $48
	db $be, $c7, $03, $a0, $38, $d4, $c7, $03, $a0, $28, $c8, $c7, $03, $a0, $18, $db
	db $c7, $03

Func_1f_516d:
	ld a, $40
	ld [wDE78], a
	ld hl, Data_1f_51a7
	jp Jump_1f_4418

Func_1f_5178:
	call Call_1f_6845
	ret nz
	call Call_1f_6849
	cp $0e
	jp z, Jump_1f_444b
	ld hl, Data_1f_518d
	call Call_1f_6838
	jp Func_1f_4192
Data_1f_518d:
	db $ad, $51, $b3, $51, $b9, $51, $bf, $51, $c5, $51, $cb, $51, $d1, $51, $d7, $51
	db $dd, $51, $e3, $51, $e9, $51, $ef, $51, $f5, $51
Data_1f_51a7:
	db $08, $80, $08, $2c, $80, $04, $1f, $a8, $a9, $59, $c7, $03, $08, $80, $77, $06
	db $87, $02, $00, $00, $00, $39, $07, $02, $00, $00, $00, $7b, $07, $02, $00, $00
	db $00, $59, $07, $02, $00, $00, $00, $39, $07, $02, $00, $00, $00, $59, $07, $02
	db $00, $00, $00, $90, $07, $02, $00, $00, $00, $7b, $07, $02, $00, $00, $00, $59
	db $07, $02, $00, $00, $00, $7b, $07, $02, $00, $00, $00, $90, $07, $02, $00, $00
	db $11, $90, $87, $01

Func_1f_51fb:
	ld hl, Data_1f_5208
	jp Func_1f_4777

Func_1f_5201:
	call Call_1f_6845
	ret nz
	jp Jump_1f_4795
Data_1f_5208:
	db $38, $99, $27, $c0, $05

Func_1f_520d:
	ld a, $3e
	ld [wDE78], a
	ld hl, Data_1f_4c86
	jp Jump_1f_4418

Func_1f_5218:
	call Call_1f_6845
	ret nz
	call Call_1f_6849
	cp $0b
	jp z, Jump_1f_444b
	ld hl, Data_1f_4c54
	call Call_1f_6838
	jp Call_1f_684d

Func_1f_522d:
	ld hl, Data_1f_5245
	jp Func_1f_4777

Func_1f_5233:
	call Call_1f_6845
	ret nz
	call Call_1f_6849
	cp $02
	jp z, Jump_1f_4795
	ld hl, Data_1f_524a
	jp Call_1f_6868
Data_1f_5245:
	db $00, $71, $51, $80, $10
Data_1f_524a:
	db $00, $71, $51, $80, $09, $cd, $fb, $68, $21, $93, $52, $c3, $18, $44

Func_1f_5258:
	call Call_1f_6845
	ret nz
	call Call_1f_6849
	cp $14
	jp z, Jump_1f_444b
	ld hl, Data_1f_526d
	call Call_1f_6838
	jp Func_1f_4192
Data_1f_526d:
	db $99, $52, $9f, $52, $a5, $52, $ab, $52, $b1, $52, $b7, $52, $bd, $52, $c3, $52
	db $c9, $52, $cf, $52, $d5, $52, $db, $52, $e1, $52, $e7, $52, $ed, $52, $f3, $52
	db $f9, $52, $ff, $52, $05, $53, $17, $a0, $d2, $ed, $c5, $0c, $17, $a0, $d2, $ce
	db $c5, $0d, $17, $a0, $d2, $ac, $c5, $0e, $17, $a0, $d2, $89, $c5, $0f, $57, $80
	db $d6, $63, $c5, $0e, $1f, $a4, $a6, $ac, $c5, $06, $16, $a4, $a6, $63, $c5, $06
	db $1e, $a4, $96, $0a, $c6, $06, $16, $a4, $96, $63, $c5, $06, $1e, $a4, $86, $0a
	db $c6, $06, $16, $a4, $86, $63, $c5, $06, $1e, $a4, $76, $0a, $c6, $06, $16, $a4
	db $76, $63, $c5, $06, $1e, $a4, $66, $0a, $c6, $06, $16, $a4, $66, $63, $c5, $06
	db $1e, $a4

Func_1f_52ef:
	ld d, [hl]
	ld a, [bc]
	add a, $06
	ld d, $a4
	ld b, [hl]
	ld h, e
	push bc
	ld b, $1e
	and h
	ld [hl], $0a
	add a, $06
	ld d, $a4
	ld h, $63
	push bc
	ld b, $1e
	and h
	ld d, $0a
	add a, $06
	ld hl, Data_1f_532c
	jp Jump_1f_4418

Func_1f_5311:
	call Call_1f_6845
	ret nz
	call Call_1f_6849
	cp $04
	jp z, Jump_1f_444b
	ld hl, Data_1f_5326
	call Call_1f_6838
	jp Func_1f_4192
Data_1f_5326:
	db $32, $53, $38, $53, $3e, $53
Data_1f_532c:
	db $08, $bd, $a1, $83, $c7, $02, $08, $80, $55, $83, $87, $01, $00, $80, $00, $9d
	db $07, $01, $00, $80, $00, $ac, $07, $1e

Func_1f_5344:
	ld hl, Data_1f_537f
	jp Jump_1f_4418

Func_1f_534a:
	call Call_1f_6845
	ret nz
	call Call_1f_6849
	cp $11
	jp z, Jump_1f_444b
	ld hl, Data_1f_535f
	call Call_1f_6838
	jp Func_1f_4192
Data_1f_535f:
	db $85, $53, $8b, $53, $91, $53, $97, $53, $7f, $53, $85, $53, $8b, $53, $91, $53
	db $97, $53, $9d, $53, $a3, $53, $a9, $53, $af, $53, $b5, $53, $bb, $53, $c1, $53
Data_1f_537f:
	db $1e, $38, $99, $a2, $c7, $04, $1e, $38, $f9, $a4, $c7, $04, $1e, $38, $d9, $a2
	db $c7, $04, $1e, $38, $f9, $9d, $c7, $04, $1e, $38, $99, $97, $c7, $04, $1e, $38
	db $89, $90, $c7, $04, $1e, $38, $79, $59, $c7, $04, $1e, $38, $49, $59, $c7, $04
	db $1e, $38, $39, $59, $c7, $04, $1e, $38, $29, $59, $c7, $04, $1e, $38, $19, $59
	db $c7, $04, $1e, $3c, $19, $59, $c7, $04

Func_1f_53c7:
	ld hl, Data_1f_53ea
	jp Jump_1f_4418

Func_1f_53cd:
	call Call_1f_6845
	ret nz
	call Call_1f_6849
	cp $05
	jp z, Call_1f_4445
	ld hl, Data_1f_53e2
	call Call_1f_6838
	jp Func_1f_4192
Data_1f_53e2:
	db $f0, $53, $f6, $53, $fc, $53, $02, $54
Data_1f_53ea:
	db $08, $80, $44, $83, $87, $01, $00, $00, $00, $74, $07, $01, $00, $00, $00, $6b
	db $07, $01, $00, $00, $00, $be, $07, $01, $00, $00, $00, $8a, $07, $01

Func_1f_5408:
	ld hl, Data_1f_542b
	jp Jump_1f_4418

Func_1f_540e:
	call Call_1f_6845
	ret nz
	call Call_1f_6849
	cp $05
	jp z, Call_1f_4445
	ld hl, Data_1f_5423
	call Call_1f_6838
	jp Func_1f_4192
Data_1f_5423:
	db $31, $54, $37, $54, $3d, $54, $43, $54
Data_1f_542b:
	db $08, $80, $44, $44, $87, $01, $00, $00, $00, $2d, $07, $01, $00, $00, $00, $21
	db $07, $01, $00, $00, $00, $39, $07, $01, $00, $00, $00, $4f, $07, $01

Func_1f_5449:
	call Call_1f_68fb
	ld a, $04
	ld [wDE70], a
	ld hl, Data_1f_54a4
	jp Call_1f_4413

Func_1f_5457:
	call Call_1f_6845
	ret nz
	call Call_1f_6849
	cp $1d
	jp z, Jump_1f_444b
	ld hl, Data_1f_546c
	call Call_1f_6838
	jp Call_1f_684d
Data_1f_546c:
	db $aa, $54, $b0, $54, $b6, $54, $bc, $54, $c2, $54, $c8, $54, $ce, $54, $d4, $54
	db $da, $54, $e0, $54, $e6, $54, $ec, $54, $f2, $54, $f8, $54, $fe, $54, $04, $55
	db $0a, $55, $10, $55, $16, $55, $1c, $55, $22, $55, $28, $55, $2e, $55, $34, $55
	db $3a, $55, $40, $55, $46, $55, $4c, $55
Data_1f_54a4:
	db $08, $b4, $b1, $59, $c7, $02, $08, $b4, $b1, $7b, $c7, $02, $08, $b4, $b1, $90
	db $c7, $02, $08, $b4, $b1, $a2, $c7, $02, $08, $b4, $b1, $7b, $c7, $02, $08, $b4
	db $b1, $90, $c7, $02, $08, $b4, $b1, $a2, $c7, $02, $08, $b4, $b1, $b6, $c7, $02
	db $08, $b4, $b1, $90, $c7, $02, $08, $b4, $b1, $a2, $c7, $02, $08, $b4, $b1, $b6
	db $c7, $02, $08, $b4, $b1, $c1, $c7, $02, $08, $b4, $b1, $ce, $c7, $02, $08, $b4
	db $81, $a2, $c7, $02, $08, $b4, $81, $b6, $c7, $02, $08, $b4, $81, $c1, $c7, $02
	db $08, $b4, $81, $ce, $c7, $02, $08, $b4, $61, $a2, $c7, $02, $08, $b4, $61, $b6
	db $c7, $02, $08, $b4, $61, $c1, $c7, $02, $08, $b4, $61, $ce, $c7, $02, $08, $b4
	db $41, $a2, $c7, $02, $08, $b4, $41, $b6, $c7, $02, $08, $b4, $41, $c1, $c7, $02
	db $08, $b4, $41, $ce, $c7, $02, $08, $b4, $21, $a2, $c7, $02, $08, $b4, $21, $b6
	db $c7, $02, $08, $b4, $21, $c1, $c7, $02, $08, $b4, $21, $ce, $c7, $02

Func_1f_5552:
	ld hl, Data_1f_55a5
	jp Jump_1f_47d5

Func_1f_5558:
	call Call_1f_6845
	ret nz
	call Call_1f_6849
	cp $1d
	jp z, Jump_1f_47fb
	ld hl, Data_1f_556d
	call Call_1f_6838
	jp Call_1f_6856
Data_1f_556d:
	db $aa, $55, $af, $55, $b4, $55, $b9, $55, $be, $55, $c3, $55, $c8, $55, $cd, $55
	db $d2, $55, $d7, $55, $dc, $55, $e1, $55, $e6, $55, $eb, $55, $f0, $55, $f5, $55
	db $fa, $55, $ff, $55, $04, $56, $09, $56, $0e, $56, $13, $56, $18, $56, $1d, $56
	db $22, $56, $27, $56, $2c, $56, $31, $56
Data_1f_55a5:
	db $b4, $59, $59, $c7, $03, $b4, $59, $7b, $c7, $02, $b4, $59, $90, $c7, $02, $b4
	db $59, $a2, $c7, $02, $b4, $59, $7b, $c7, $02, $b4, $59, $90, $c7, $02, $b4, $59
	db $a2, $c7, $02, $b4, $59, $b6, $c7, $02, $b4, $59, $90, $c7, $02, $b4, $59, $a2
	db $c7, $02, $b4, $59, $b6, $c7, $02, $b4, $59, $c1, $c7, $02, $b4, $59, $ce, $c7
	db $02, $b4, $39, $a2, $c7, $02, $b4, $39, $b6, $c7, $02, $b4, $39, $c1, $c7, $02
	db $b4, $39, $ce, $c7, $02, $b4, $29, $a2, $c7, $02, $b4, $29, $b6, $c7, $02, $b4
	db $29, $c1, $c7, $02, $b4, $29, $ce, $c7, $02, $b4, $19, $a2, $c7, $02, $b4, $19
	db $b6, $c7, $02, $b4, $19, $c1, $c7, $02, $b4, $19, $ce, $c7, $02, $b4, $09, $a2
	db $c7, $02, $b4, $09, $b6, $c7, $02, $b4, $09, $c1, $c7, $02, $b4, $09, $ce, $c7
	db $02

Func_1f_5636:
	ld a, [wDE70]
	cp $25
	jp z, Jump_1f_444b
	ld hl, Data_1f_566d
	call Call_1f_6897
	jp Jump_1f_4418

Func_1f_5647:
	call Call_1f_6845
	jr nz, Jump_1f_5664
	call Call_1f_6849
	cp $02
	jp z, Call_1f_443b
	ld hl, Data_1f_5660
	call Call_1f_6838
	call Call_1f_6897
	jp Call_1f_684d
Data_1f_5660:
	db $73, $56, $79, $56
Jump_1f_5664:
	ld a, [bc]
	and a
	ret z
	ld hl, $0007
	jp Jump_1f_4abc
Data_1f_566d:
	db $08, $a4, $59, $06, $c7, $05, $08, $80, $92, $06, $87, $0c, $08, $80, $27, $83
	db $87, $04, $21, $d2, $56, $c3, $18, $44

Func_1f_5685:
	call Call_1f_6845
	ret nz
	call Call_1f_6849
	cp $1d
	jp z, Jump_1f_444b
	ld hl, Data_1f_569a
	call Call_1f_6838
	jp Func_1f_4192
Data_1f_569a:
	db $d8, $56, $de, $56, $e4, $56, $ea, $56, $d2, $56, $d8, $56, $de, $56, $e4, $56
	db $ea, $56, $f0, $56, $f6, $56, $fc, $56, $02, $57, $08, $57, $0e, $57, $14, $57
	db $1a, $57, $20, $57, $26, $57, $2c, $57, $32, $57, $38, $57, $3e, $57, $44, $57
	db $4a, $57, $50, $57, $56, $57, $5c, $57, $08, $00, $1a, $9d, $87, $02, $00, $00
	db $00, $90, $07, $02, $00, $00, $00, $83, $07, $02, $00, $00, $00, $8a, $07, $02
	db $00, $00, $00, $90, $07, $02, $00, $00, $00, $83, $07, $02, $00, $00, $00, $74
	db $07, $02, $00, $00, $00, $7b, $07, $02, $00, $00, $82, $83, $87, $02, $00, $00
	db $00, $74, $07, $02, $00, $00, $00, $62, $07, $02, $00, $00, $00, $39, $07, $02
	db $00, $00, $00, $74, $07, $02, $00, $00, $00, $59, $07, $02, $00, $00, $00, $39
	db $07, $02, $00, $00, $00, $14, $07, $02, $00, $00, $42, $74, $87, $02, $00, $00
	db $00, $59, $07, $02, $00, $00, $00, $39, $07, $02, $00, $00, $00, $14, $07, $02
	db $00, $00, $22, $74, $87, $02, $00, $00, $00, $59, $07, $02, $00, $00, $00, $39
	db $07, $02, $00, $00, $00, $14, $07, $02

Func_1f_5762:
	ld hl, Data_1f_577a
	jp Jump_1f_47d5

Func_1f_5768:
	call Call_1f_6845
	ret nz
	call Call_1f_6849
	cp $02
	jp z, Jump_1f_47fb
	ld hl, Data_1f_577f
	jp Func_1f_447b
Data_1f_577a:
	db $80, $b4, $7b, $87, $05
Data_1f_577f:
	db $9d, $07, $30

Func_1f_5782:
	ld a, [wDE61]
	cp $77
	call z, Call_1f_443b
	ld hl, Data_1f_57ef
	jp Jump_1f_47d5

Func_1f_5790:
	call Call_1f_6845
	ret nz
	call Call_1f_6849
	cp $26
	jp z, Call_1f_47f5
	ld hl, Data_1f_57a5
	call Call_1f_6838
	jp Call_1f_6856
Data_1f_57a5:
	db $f4, $57, $f9, $57, $fe, $57, $ef, $57, $f4, $57, $f9, $57, $fe, $57, $03, $58
	db $08, $58, $0d, $58, $12, $58, $17, $58, $ef, $57, $f4, $57, $f9, $57, $fe, $57
	db $ef, $57, $f4, $57, $f9, $57, $fe, $57, $03, $58, $08, $58, $0d, $58, $12, $58
	db $17, $58, $ef, $57, $f4, $57, $f9, $57, $fe, $57, $ef, $57, $f4, $57, $f9, $57
	db $fe, $57, $03, $58, $08, $58, $0d, $58, $12, $58
Data_1f_57ef:
	db $80, $b8, $9d, $87, $01, $80, $b8, $6b, $87, $01, $80, $b8, $21, $87, $01, $80
	db $b8, $b2, $86, $01, $80, $b8, $0a, $86, $01, $80, $b8, $ac, $85, $01, $80, $b8
	db $e5, $84, $01, $80, $b8, $9b, $83, $01, $80, $11, $9b, $83, $04

Func_1f_581c:
	ld hl, Data_1f_585a
	jp Jump_1f_47d5

Func_1f_5822:
	call Call_1f_6845
	ret nz
	call Call_1f_6849
	cp $10
	jp z, Call_1f_47f5
	ld hl, Data_1f_5837
	call Call_1f_6838
	jp Call_1f_6856
Data_1f_5837:
	db $5a, $58, $6e, $58, $73, $58, $5f, $58, $5f, $58, $73, $58, $78, $58, $64, $58
	db $64, $58, $78, $58, $7d, $58, $69, $58, $69, $58, $7d, $58, $82, $58, $80, $08
	db $00, $86, $02
Data_1f_585a:
	db $80, $c8, $0a, $86, $02, $80, $c8, $27, $86, $02, $80, $c8, $42, $86, $02, $80
	db $c8, $5b, $86, $02, $80, $c8, $b2, $86, $02, $80, $c8, $c4, $86, $02, $80, $c8
	db $d6, $86, $02, $80, $c8, $e7, $86, $02, $80, $c8, $f7, $86, $02, $80, $c8, $72
	db $86, $02, $80, $c8, $89, $86, $02, $80, $c8, $9e, $86, $02, $80, $c8, $b2, $86
	db $02, $80, $c8, $06, $87, $02, $80, $c8, $14, $87, $02, $80, $c8, $21, $87, $02
	db $80, $c8, $2d, $87, $02, $21, $5a, $58, $c3

Func_1f_58b3:
	push de
	ld b, a
	call Call_1f_6845
	ret nz
	call Call_1f_6849
	cp $20
	jp z, Call_1f_47f5
	ld hl, Data_1f_58ca
	call Call_1f_6838
	jp Call_1f_6856
Data_1f_58ca:
	db $5a, $58, $6e, $58, $73, $58, $5f, $58, $5f, $58, $73, $58, $78, $58, $64, $58
	db $64, $58, $78, $58, $7d, $58, $69, $58, $69, $58, $7d, $58, $82, $58, $87, $58
	db $87, $58, $82, $58, $9b, $58, $8c, $58, $8c, $58, $9b, $58, $a0, $58, $91, $58
	db $91, $58, $a0, $58, $a5, $58, $96, $58, $96, $58, $a5, $58, $aa, $58

Func_1f_5908:
	ld hl, Data_1f_595f
	jp Jump_1f_47d5

Func_1f_590e:
	call Call_1f_6845
	jp z, Call_1f_47f5
	cpl
	add a, $37
	srl a
	ret c
	ld hl, Data_1f_592b
	call Call_1f_6838
	ld a, l
	ldh [rNR23], a
	ld a, h
	ldh [rNR24], a
	ld a, $40
	ldh [rNR21], a
	ret
Data_1f_592b:
	db $b2, $06, $06, $07, $39, $07, $59, $07, $83, $07, $59, $07, $c4, $06, $06, $07
	db $2d, $07, $62, $07, $2d, $07, $62, $07, $83, $07, $97, $07, $b1, $07, $97, $07
	db $e7, $06, $21, $07, $44, $07, $74, $07, $44, $07, $74, $07, $90, $07, $a2, $07
	db $ba, $07, $a2, $07
Data_1f_595f:
	db $40, $e8, $06, $87, $36

Func_1f_5964:
	ld hl, Data_1f_5989
	jp Func_1f_47d0

Func_1f_596a:
	call Call_1f_6845
	ret nz
	call Call_1f_6849
	cp $06
	jp z, Jump_1f_47fb
	ld hl, Data_1f_597f
	call Call_1f_6838
	jp Call_1f_6856
Data_1f_597f:
	db $8e, $59, $93, $59, $98, $59, $9d, $59, $a2, $59
Data_1f_5989:
	db $98, $f1, $9d, $c7, $08, $98, $f1, $ac, $c7, $08, $98, $f1, $ce, $c7, $08, $98
	db $f1, $c1, $c7, $08, $98, $f1, $c8, $c7, $08, $98, $f1, $d6, $c7, $08, $21, $cc
	db $59, $c3

Func_1f_59ab:
	push de
	ld b, a
	call Call_1f_6845
	ret nz
	call Call_1f_6849
	cp $06
	jp z, Jump_1f_47fb
	ld hl, Data_1f_59c2
	call Call_1f_6838
	jp Call_1f_6856
Data_1f_59c2:
	db $d1, $59, $d6, $59, $db, $59, $e0, $59, $e5, $59, $80, $a3, $9d, $87, $05, $80
	db $a3, $83, $87, $0c, $80, $63, $9d, $87, $05, $80, $63, $83, $87, $0c, $80, $43
	db $9d, $87, $05, $80, $43, $83, $87, $0c

Func_1f_59ea:
	ld hl, Data_1f_5a18
	jp Jump_1f_47d5

Func_1f_59f0:
	call Call_1f_6845
	jr nz, Jump_1f_5a06
	call Call_1f_6849
	cp $03
	jp z, Call_1f_47f5
	ld hl, Data_1f_5a14
	call Call_1f_6838
	jp Call_1f_6856
Jump_1f_5a06:
	and $01
	jr nz, Jump_1f_5a0f
	ld a, $12
	ldh [rNR23], a
	ret
Jump_1f_5a0f:
	ld a, $9b
	ldh [rNR23], a
	ret
Data_1f_5a14:
	db $1d, $5a, $22, $5a
Data_1f_5a18:
	db $00, $ff, $12, $83, $06, $00, $11, $12, $83, $03, $00, $ff, $12, $83, $14

Func_1f_5a27:
	ld hl, Data_1f_5a48
	jp Jump_1f_47d5

Func_1f_5a2d:
	call Call_1f_6845
	ret nz
	call Call_1f_6849
	cp $04
	jp z, Jump_1f_47fb
	ld hl, Data_1f_5a42
	call Call_1f_6838
	jp Call_1f_6856
Data_1f_5a42:
	db $4d, $5a, $52, $5a, $57, $5a
Data_1f_5a48:
	db $80, $f1, $9d, $87, $06, $80, $f1, $83, $87, $06, $80, $f1, $9d, $87, $06, $80
	db $f1, $83, $87, $18

Func_1f_5a5c:
	ld hl, Data_1f_5a9a
	jp Func_1f_4777

Func_1f_5a62:
	call Call_1f_6845
	ret nz
	call Call_1f_6849
	cp $10
	jp z, Call_1f_478f
	ld hl, Data_1f_5a77
	call Call_1f_6838
	jp Call_1f_6868
Data_1f_5a77:
	db $9f, $5a, $a4, $5a, $a9, $5a, $ae, $5a, $b3, $5a, $b8, $5a, $bd, $5a, $c2, $5a
	db $c7, $5a, $cc, $5a, $d1, $5a, $d6, $5a, $db, $5a, $e0, $5a, $e5, $5a, $3b, $08
	db $00, $c0, $02
Data_1f_5a9a:
	db $3b, $f8, $37, $c0, $02, $3b, $f8, $15, $c0, $02, $3b, $f8, $45, $c0, $02, $3b
	db $f8, $24, $c0, $02, $3b, $f8, $45, $c0, $02, $3b, $e8, $01, $c0, $02, $3b, $c8
	db $26, $c0, $02, $3b, $c8, $27, $c0, $02, $3b, $b8, $55, $c0, $02, $3b, $b8, $37
	db $c0, $02, $3b, $a8, $15, $c0, $02, $3b, $98, $34, $c0, $02, $3b, $98, $45, $c0
	db $02, $3b, $88, $47, $c0, $02, $3b, $78, $47, $c0, $02, $3b, $78, $01, $c0, $02
	db $21, $09, $5b, $c3

Func_1f_5aee:
	ld [hl], a
	ld b, a
	call Call_1f_6845
	ret nz
	call Call_1f_6849
	cp $03
	jp z, Call_1f_478f
	ld hl, Data_1f_5b05
	call Call_1f_6838
	jp Call_1f_6868
Data_1f_5b05:
	db $0e, $5b, $13, $5b, $00, $ab, $65, $80, $12, $00, $f8, $65, $80, $12, $00, $e4
	db $75, $80, $26

Func_1f_5b18:
	ld hl, Data_1f_5b25
	jp Jump_1f_4418

Func_1f_5b1e:
	call Call_1f_6845
	ret nz
	jp Jump_1f_444b
Data_1f_5b25:
	db $3f, $40, $b2, $d6, $86, $14, $21, $58, $5b, $c3, $18, $44

Func_1f_5b31:
	call Call_1f_6845
	ret nz
	call Call_1f_6849
	cp $0a
	jp z, Jump_1f_444b
	ld hl, Data_1f_5b46
	call Call_1f_6838
	jp Call_1f_684d
Data_1f_5b46:
	db $76, $5b, $5e, $5b, $7c, $5b, $64, $5b, $82, $5b, $6a, $5b, $88, $5b, $70, $5b
	db $8e, $5b, $08, $80, $91, $e5, $84, $02, $08, $80, $91, $3b, $85, $02, $08, $80
	db $91, $89, $85, $02, $08, $80, $91, $ce, $85, $02, $08, $80, $91, $0a, $86, $02
	db $08, $80, $21, $e5, $84, $02, $08, $80, $21, $3b, $85, $02, $08, $80, $21, $89
	db $85, $02, $08, $80, $21, $ce, $85, $02, $08, $80, $21, $0a, $86, $02, $21, $f5
	db $5b, $c3, $18, $44

Func_1f_5b9a:
	call Call_1f_6845
	ret nz
	call Call_1f_6849
	cp $24
	jp z, Call_1f_4445
	ld hl, Data_1f_5baf
	call Call_1f_6838
	jp Jump_1f_4471
Data_1f_5baf:
	db $fe, $5b, $01, $5c, $04, $5c, $07, $5c, $0a, $5c, $fb, $5b, $fe, $5b, $01, $5c
	db $04, $5c, $07, $5c, $0a, $5c, $fb, $5b, $fe, $5b, $01, $5c, $04, $5c, $07, $5c
	db $0a, $5c, $fb, $5b, $fe, $5b, $01, $5c, $04, $5c, $07, $5c, $0a, $5c, $fb, $5b
	db $fe, $5b, $01, $5c, $04, $5c, $07, $5c, $0a, $5c, $fb, $5b, $fe, $5b, $01, $5c
	db $04, $5c, $07, $5c, $0a, $5c, $08, $80, $88, $83, $87, $01, $83, $07, $01, $8a
	db $07, $01, $90, $07, $01, $97, $07, $01, $90, $07, $01, $8a, $07, $01, $21, $20
	db $5c, $c3, $18, $44, $cd, $45, $68, $ca, $4b, $44, $2f, $3c, $c6, $64, $e0, $13
	db $c9, $08, $40, $c2, $44, $87, $20, $21, $80, $5c, $c3

Func_1f_5c2a:
	inc de
	ld b, h
	call Call_1f_6845
	ret nz
	call Call_1f_6849
	cp $0e
	jp z, Jump_1f_444b
	push af
	ld hl, Data_1f_5c66
	call Call_1f_6838
	ld a, l
	ldh [rNR11], a
	pop af
	ld hl, Data_1f_5c4c
	call Call_1f_6838
	jp Jump_1f_4471
Data_1f_5c4c:
	db $86, $5c, $89, $5c, $8c, $5c, $89, $5c, $8c, $5c, $89, $5c, $8c, $5c, $89, $5c
	db $8c, $5c, $89, $5c, $8c, $5c, $89, $5c, $8c, $5c
Data_1f_5c66:
	db $80, $00, $40, $00, $80, $00, $40, $00, $80, $00, $40, $00, $80, $00, $40, $00
	db $80, $00, $40, $00, $80, $00, $40, $00, $80, $00, $08, $80, $a3, $7b, $87, $03
	db $9d, $07, $04, $9d, $07, $01, $9d, $07, $03, $21, $c8, $5c, $c3

Func_1f_5c93:
	inc de
	ld b, h
	call Call_1f_6845
	ret nz
	call Call_1f_6849
	cp $10
	jp z, Call_1f_443b
	ld hl, Data_1f_5caa
	call Call_1f_6838
	jp Jump_1f_4471
Data_1f_5caa:
	db $ce, $5c, $d1, $5c, $d4, $5c, $d7, $5c, $da, $5c, $dd, $5c, $e0, $5c, $e3, $5c
	db $e6, $5c, $e9, $5c, $ec, $5c, $ef, $5c, $f2, $5c, $f5, $5c, $f8, $5c, $08, $80
	db $a2, $72, $86, $01, $b2, $06, $01, $f7, $06, $01, $d6, $06, $01, $e7, $06, $01
	db $f7, $06, $01, $2d, $07, $01, $14, $07, $01, $21, $07, $01, $2d, $07, $01, $59
	db $07, $01, $44, $07, $01, $4f, $07, $01, $59, $07, $01, $7b, $07, $01, $6b, $07
	db $01, $21, $5e, $5d, $c3

Func_1f_5cff:
	inc de
	ld b, h
	call Call_1f_6845
	jp z, Call_1f_443b
	cpl
	add a, $1e
	ld d, $00
	cp $0f
	jr nz, Jump_1f_5d18
	ld a, $82
	ldh [rNR12], a
	ld a, $15
	ld d, $80
Jump_1f_5d18:
	ld hl, Data_1f_5d26
	call Call_1f_6838
	ld a, l
	ldh [rNR13], a
	ld a, h
	or d
	ldh [rNR14], a
	ret
Data_1f_5d26:
	db $f7, $06, $c4, $06, $d6, $06, $f7, $06, $d6, $06, $9e, $06, $b2, $06, $d6, $06
	db $b2, $06, $72, $06, $89, $06, $b2, $06, $89, $06, $42, $06, $5b, $06, $89, $06
	db $5b, $06, $0a, $06, $27, $06, $5b, $06, $27, $06, $ce, $05, $ed, $05, $27, $06
	db $ce, $05, $63, $05, $ac, $05, $ce, $05, $08, $80, $a8, $06, $87, $1d, $21, $5f
	db $5e, $c3, $0a, $44

Func_1f_5d6a:
	call Call_1f_6845
	jp z, Call_1f_443b
	cpl
	add a, $6a
	ld d, $00
	cp $61
	jr nz, Jump_1f_5d81
	ld a, $82
	ldh [rNR12], a
	ld a, $61
	ld d, $80
Jump_1f_5d81:
	ld hl, Data_1f_5d8f
	call Call_1f_6838
	ld a, l
	ldh [rNR13], a
	ld a, h
	or d
	ldh [rNR14], a
	ret
Data_1f_5d8f:
	db $4f, $07, $2d, $07, $39, $07, $44, $07, $2d, $07, $06, $07, $14, $07, $21, $07
	db $06, $07, $d6, $06, $e7, $06, $f7, $06, $d6, $06, $9e, $06, $b2, $06, $c4, $06
	db $9e, $06, $5b, $06, $72, $06, $89, $06, $5b, $06, $0a, $06, $27, $06, $42, $06
	db $0a, $06, $ac, $05, $ce, $05, $ed, $05, $ac, $05, $3b, $05, $63, $05, $ac, $05
	db $89, $05, $ed, $05, $0a, $06, $42, $06, $0a, $06, $ce, $05, $ed, $05, $0a, $06
	db $ce, $05, $89, $05, $ac, $05, $ce, $05, $89, $05, $3b, $05, $63, $05, $89, $05
	db $3b, $05, $e5, $04, $11, $05, $3b, $05, $e5, $04, $83, $04, $b5, $04, $e5, $04
	db $83, $04, $16, $04, $4e, $04, $83, $04, $16, $04, $9b, $03, $da, $03, $83, $04
	db $4e, $04, $e5, $04, $11, $05, $63, $05, $3b, $05, $ac, $05, $ce, $05, $0a, $06
	db $ed, $05, $42, $06, $5b, $06, $89, $06, $72, $06, $b2, $06, $c4, $06, $e7, $06
	db $d6, $06, $06, $07, $14, $07, $2d, $07, $21, $07, $44, $07, $4f, $07, $62, $07
	db $59, $07, $74, $07, $7b, $07, $8a, $07, $83, $07, $97, $07, $9d, $07, $a7, $07
	db $a2, $07, $b1, $07, $b6, $07, $be, $07, $ba, $07, $c5, $07, $c8, $07, $ce, $07
	db $08, $80, $a8, $59, $87, $69, $21, $7d, $5e, $c3, $18, $44, $cd, $45, $68, $c0
	db $cd, $49, $68, $fe, $02, $ca, $4b, $44, $21, $83, $5e, $c3, $4d, $68, $3f, $80
	db $58, $0a, $86, $05, $3f, $80, $83, $b2, $86, $17, $21, $c6, $5e, $c3

Func_1f_5e8d:
	inc de
	ld b, h
	call Call_1f_6845
	ret nz
	call Call_1f_6849
	cp $12
	jp z, Call_1f_443b
	ld hl, Data_1f_5ea4
	call Call_1f_6838
	jp Call_1f_684d
Data_1f_5ea4:
	db $cc, $5e, $d2, $5e, $d8, $5e, $de, $5e, $e4, $5e, $0b, $5f, $ea, $5e, $11, $5f
	db $f0, $5e, $17, $5f, $f6, $5e, $17, $5f, $fc, $5e, $1d, $5f, $02, $5f, $1d, $5f
	db $08, $5f, $2c, $80, $a8, $06, $87, $08, $2c, $80, $a8, $e7, $86, $08, $2c, $80
	db $a8, $9e, $86, $08, $2c, $80, $a8, $5b, $86, $08, $2b, $80, $a8, $5b, $86, $08
	db $2b, $80, $a8, $0a, $86, $07, $2b, $80, $a8, $89, $85, $06, $2b, $80, $a8, $e5
	db $84, $05, $2b, $80, $a8, $e5, $84, $05, $2b, $80, $a4, $9b, $83, $04, $2b, $80
	db $82, $9b, $83, $04, $2b, $80, $42, $2b, $80, $11, $0a, $85, $01, $2b, $80, $11
	db $0a, $85, $02, $2b, $80, $11, $0a, $85, $03, $2b, $80, $11, $0a, $85, $04, $21
	db $9e, $5f, $c3

Func_1f_5f27:
	inc de
	ld b, h
	call Call_1f_6845
	jp z, Call_1f_443b
	cpl
	add a, $29
	ld d, $00
	cp $16
	call z, Call_1f_5f47
	ld hl, Data_1f_5f50
	call Call_1f_6838
	ld a, l
	ldh [rNR13], a
	ld a, h
	or d
	ldh [rNR14], a
	ret

Call_1f_5f47:
	ld a, $92
	ldh [rNR12], a
	ld d, $80
	ld a, $16
	ret
Data_1f_5f50:
	db $83, $04, $42, $06, $42, $06, $83, $04, $63, $05, $b2, $06, $b2, $06, $63, $05
	db $0a, $06, $06, $07, $06, $07, $0a, $06, $89, $06, $44, $07, $44, $07, $89, $06
	db $e7, $06, $74, $07, $74, $07, $e7, $06, $2d, $07, $97, $07, $97, $07, $2d, $07
	db $62, $07, $b1, $07, $b1, $07, $62, $07, $8a, $07, $c5, $07, $c5, $07, $8a, $07
	db $a7, $07, $d4, $07, $d4, $07, $a7, $07, $be, $07, $df, $07, $df, $07, $08, $80
	db $a8, $56, $82, $28, $21, $b1, $5f, $c3, $13, $44, $cd, $45, $68, $c0, $c3, $4b
	db $44, $08, $80, $a3, $b2

Func_1f_5fb5:
	add a, [hl]
	inc e
	call Call_1f_47f5
	call Call_1f_478f
	ld a, [wDE69]
	ld [wDED1], a
	xor a
	ld [wDE69], a
	ld [wDED2], a
	ldh [rNR32], a
	jp Call_1f_443b
	db $c3, $4b, $44, $08, $80, $b3, $83, $87, $05, $08, $80, $b3, $59, $87, $05, $08
	db $80, $b3, $59, $87, $0a, $fa, $d1, $de, $ea, $69, $de, $c3, $4b, $44, $c3, $4b
	db $44, $21, $4d, $60, $c3, $0a, $44

Func_1f_5ff6:
	call Call_1f_6845
	jp z, Call_1f_4445
	cpl
	add a, $0e
	ld d, a
	ld hl, Data_1f_6035
	call Call_1f_6838
	ld a, l
	ldh [rNR12], a
	ld a, $27
	ldh [rNR10], a
	ld a, d
	ld hl, Data_1f_601d
	call Call_1f_6838
	ld a, l
	ldh [rNR13], a
	ld a, h
	or $80
	ldh [rNR14], a
	ret
Data_1f_601d:
	db $59, $07, $59, $07, $a2, $07, $83, $07, $ba, $07, $a2, $07, $cb, $07, $b6, $07
	db $d9, $07, $c8, $07, $e0, $07, $d6, $07
Data_1f_6035:
	db $c8, $00, $b8, $00, $a8, $00, $98, $00, $88, $00, $78, $00, $68, $00, $58, $00
	db $48, $00, $38, $00, $28, $00, $18, $00, $27, $80, $d8, $21, $87, $0d, $21, $88
	db $60, $c3, $0a, $44

Func_1f_6059:
	call Call_1f_6845
	ret nz
	call Call_1f_6849
	cp $0e
	jp z, Jump_1f_444b
	ld hl, Data_1f_606e
	call Call_1f_6838
	jp Call_1f_684d
Data_1f_606e:
	db $8e, $60, $94, $60, $9a, $60, $a0, $60, $a6, $60, $ac, $60, $b2, $60, $b8, $60
	db $be, $60, $c4, $60, $ca, $60, $d0, $60, $d6, $60, $16, $80, $b3, $f7, $86, $04
	db $16, $80, $b3, $e7, $86, $04, $16, $80, $b3, $d6, $86, $04, $16, $80, $b3, $b2
	db $86, $04, $16, $80, $b3, $9e, $86, $04, $16, $80, $b3, $89, $86, $04, $16, $80
	db $b3, $72, $86, $04, $16, $80, $b2, $5b, $86, $04, $16, $80, $a2, $27, $86, $04
	db $16, $80, $82, $0a, $86, $04, $16, $80, $62, $ed, $85, $04, $16, $80, $42, $ce
	db $85, $04, $16, $80, $22, $ac, $85, $04, $16, $80, $12, $63, $85, $04

Func_1f_60dc:
	ld a, [wDE71]
	cp $2a
	ret z
	ld a, [wDED3]
	inc a
	and $07
	ld [wDED3], a
	inc a
	ld hl, Data_1f_60f5
	call Call_1f_6838
	jp Jump_1f_47d5
Data_1f_60f5:
	db $0c, $61, $11, $61, $0c, $61, $11, $61, $0c, $61, $11, $61, $16, $61, $11, $61
	db $cd, $45, $68, $c0, $c3, $fb, $47, $b8, $52, $b2, $c6, $03, $b8, $52, $72, $c6
	db $03, $b8, $52, $0a, $c6, $03, $21, $3f, $61, $c3, $d0

Func_1f_6120:
	ld b, a
	call Call_1f_6845
	jp z, Call_1f_47f5
	cpl
	add a, $06
	ld hl, Data_1f_6137
	call Call_1f_6838
	ld a, l
	ldh [rNR23], a
	ld a, h
	ldh [rNR24], a
	ret
Data_1f_6137:
	db $74, $07, $6b, $07, $7b, $07, $8a, $07, $80, $91, $83, $87, $05, $21, $9f, $61
	db $c3, $c4

Func_1f_6149:
	ld b, a
	call Call_1f_6845
	jp z, Call_1f_47f5
	cpl
	add a, $11
	ld d, $00
	cp $0a
	jr z, Jump_1f_6167
	cp $02
	jr nz, Jump_1f_6173
	ld a, $88
	ldh [rNR22], a
	ld a, $02
	ld d, $80
	jr Jump_1f_6173
Jump_1f_6167:
	ld a, $80
	ldh [rNR21], a
	ld a, $71
	ldh [rNR22], a
	ld a, $0a
	ld d, $80
Jump_1f_6173:
	ld hl, Data_1f_6181
	call Call_1f_6838
	ld a, l
	ldh [rNR23], a
	ld a, h
	or d
	ldh [rNR24], a
	ret
Data_1f_6181:
	db $3b, $05, $89, $05, $ce, $05, $0a, $06, $42, $06, $72, $06, $b2, $06, $e7, $06
	db $06, $07, $21, $07, $39, $07, $59, $07, $6b, $07, $83, $07, $90, $07, $80, $88
	db $e5, $84, $10, $21, $e3, $61, $c3

Func_1f_61a8:
	ret z
	ld b, a
	call Call_1f_6845
	ret nz
	call Call_1f_6849
	cp $13
	jp z, Call_1f_47f5
	ld hl, Data_1f_61bf
	call Call_1f_6838
	jp Call_1f_6856
Data_1f_61bf:
	db $e8, $61, $ed, $61, $f2, $61, $f7, $61, $fc, $61, $1f, $62, $e3, $61, $e8, $61
	db $ed, $61, $f2, $61, $f7, $61, $fc, $61, $01, $62, $06, $62, $0b, $62, $10, $62
	db $15, $62, $1a, $62, $80, $f8, $16, $84, $01, $80, $f8, $da, $83, $01, $80, $e8
	db $9b, $83, $01, $80, $e8, $12, $83, $01, $80, $d8, $c6, $82, $01, $80, $d8, $92
	db $82, $01, $80, $c8, $77, $82, $01, $80, $b8, $c9, $81, $01, $80, $a8, $6b, $81
	db $01, $80, $98, $06, $81, $01, $80, $88, $bf, $80, $01, $80, $78, $9c, $80, $01
	db $80, $18, $77, $82, $01, $21, $d3, $5f, $c3, $cc

Func_1f_6229:
	ld b, a
	call Call_1f_6845
	ret nz
	call Call_1f_6849
	cp $08
	jp z, Jump_1f_47fb
	ld hl, Data_1f_623f
	call Call_1f_6838
	jp Call_1f_6856
Data_1f_623f:
	db $d9, $5f, $d3, $5f, $d9, $5f, $d3, $5f, $d9, $5f, $d3, $5f, $df, $5f, $c3, $ec
	db $63, $c3, $f7, $63, $c3, $67, $64, $c3, $72, $64, $c9, $21, $81, $62, $c3

Func_1f_625e:
	push de
	ld b, a
	call Call_1f_6845
	ret nz
	call Call_1f_6849
	cp $07
	jp z, Jump_1f_47fb
	ld hl, Data_1f_6275
	call Call_1f_6838
	jp Call_1f_6856
Data_1f_6275:
	db $86, $62, $8b, $62, $90, $62, $95, $62, $9a, $62, $9f, $62, $b4, $d1, $06, $c7
	db $04, $b4, $b1, $39, $c7, $04, $b4, $91, $59, $c7, $04, $b4, $71, $7b, $c7, $05
	db $b4, $61, $90, $c7, $05, $b4, $51, $a7, $c7, $06, $b4, $41, $b6, $c7, $05, $cd
	db $fb, $68, $21, $f7, $62, $c3

Func_1f_62ab:
	push de
	ld b, a
	call Call_1f_6845
	jp z, Jump_1f_47fb
	ld d, $00
	cpl
	add a, $2d
	cp $04
	jr z, Jump_1f_62df
	cp $07
	jr z, Jump_1f_62d5
	cp $24
	jr z, Jump_1f_62e9
Jump_1f_62c4:
	and $01
	inc a
	ld hl, Data_1f_62f3
	call Call_1f_6838
	ld a, l
	ldh [rNR23], a
	ld a, h
	or d
	ldh [rNR24], a
	ret
Jump_1f_62d5:
	ld d, a
	ld a, $c8
	ldh [rNR22], a
	ld a, d
	ld d, $80
	jr Jump_1f_62c4
Jump_1f_62df:
	ld d, a
	ld a, $11
	ldh [rNR22], a
	ld a, d
	ld d, $80
	jr Jump_1f_62c4
Jump_1f_62e9:
	ld d, a
	ld a, $17
	ldh [rNR22], a
	ld a, d
	ld d, $80
	jr Jump_1f_62c4
Data_1f_62f3:
	db $b6, $07, $be, $07, $40, $c8, $b6, $87, $2c

Func_1f_62fc:
	ld hl, Data_1f_6302
	jp Jump_1f_643c
Data_1f_6302:
	db $80, $f1, $f7, $86, $03

Func_1f_6307:
	ld hl, Data_1f_630d
	jp Jump_1f_643f
Data_1f_630d:
	db $1f, $63, $24, $63, $29, $63, $2e, $63, $33, $63, $38, $63, $3d, $63, $42, $63
	db $47, $63, $80, $51, $f7, $86, $02, $80, $f1, $39, $87, $03, $80, $51, $39, $87
	db $02, $80, $f1, $62, $87, $03, $80, $51, $62, $87, $02, $80, $f1, $39, $87, $03
	db $80, $51, $39, $87, $02, $80, $f1, $4f, $87, $04, $80, $84, $4f, $87, $20, $21
	db $52, $63, $c3, $3c, $64, $80, $f1, $14, $87, $03, $21, $5d, $63, $c3, $3f, $64
	db $6f, $63, $74, $63, $79, $63, $7e, $63, $83, $63, $88, $63, $8d, $63, $92, $63
	db $97, $63, $80, $51, $14, $87, $02, $80, $f1, $4f, $87, $03, $80, $51, $4f, $87
	db $02, $80, $f1, $74, $87, $03, $80, $51, $74, $87, $02, $80, $f1, $4f, $87, $03
	db $80, $51, $4f, $87, $02, $80, $f1, $62, $87, $04, $80, $84, $62, $87, $20, $21
	db $a2, $63, $c3, $3c, $64, $80, $f1, $2d, $87, $03, $21, $ad, $63, $c3, $3f, $64
	db $bf, $63, $c4, $63, $c9, $63, $ce, $63, $d3, $63, $d8, $63, $dd, $63, $e2, $63
	db $e7, $63, $80, $51, $2d, $87, $02, $80, $f1, $62, $87, $03, $80, $51, $62, $87
	db $02, $80, $f1, $83, $87, $03, $80, $51, $83, $87, $02, $80, $f1, $62, $87, $03
	db $80, $51, $62, $87, $02, $80, $f1, $74, $87, $04, $80, $84, $74, $87, $20, $21
	db $f2, $63, $c3, $3c, $64, $80, $f1, $44, $87, $03, $21, $fd, $63, $c3, $3f, $64
	db $0f, $64, $14, $64, $19, $64, $1e, $64, $23, $64, $28, $64, $2d, $64, $32, $64
	db $37, $64, $80, $51, $44, $87, $02, $80, $f1, $74, $87, $03, $80, $51, $74, $87
	db $02, $80, $f1, $90, $87, $03, $80, $51, $90, $87, $02, $80, $f1, $74, $87, $03
	db $80, $51, $74, $87, $02, $80, $f1, $83, $87, $04, $80, $84, $83, $87, $20
Jump_1f_643c:
	jp Jump_1f_47d5
Jump_1f_643f:
	call Call_1f_6845
	jr nz, Jump_1f_6452
	call Call_1f_6849
	cp $0a
	jp z, Jump_1f_47fb
	call Call_1f_6838
	jp Call_1f_6856
Jump_1f_6452:
	ld a, [bc]
	cp $09
	ret nz
	ld a, [de]
	and $03
	cp $03
	jr z, Jump_1f_6462
	ld a, $80
	ldh [rNR21], a
	ret
Jump_1f_6462:
	ld a, $40
	ldh [rNR21], a
	ret
	db $21, $6d, $64, $c3, $d5, $47, $80, $f1, $59, $87, $03

Func_1f_6472:
	call Call_1f_6845
	jr nz, Jump_1f_6488
	call Call_1f_6849
	cp $10
	jp z, Jump_1f_47fb
	ld hl, Data_1f_649d
	call Call_1f_6838
	jp Call_1f_6856
Jump_1f_6488:
	ld a, [bc]
	cp $0f
	ret nz
	ld a, [de]
	and $03
	cp $03
	jr z, Jump_1f_6498
	ld a, $80
	ldh [rNR21], a
	ret
Jump_1f_6498:
	ld a, $40
	ldh [rNR21], a
	ret
Data_1f_649d:
	db $bb, $64, $c0, $64, $c5, $64, $ca, $64, $cf, $64, $d4, $64, $d9, $64, $de, $64
	db $e3, $64, $e8, $64, $ed, $64, $f2, $64, $f7, $64, $fc, $64, $01, $65, $80, $51
	db $59, $87, $02, $80, $f1, $83, $87, $03, $80, $51, $83, $87, $02, $80, $f1, $9d
	db $87, $03, $80, $51, $9d, $87, $02, $80, $f1, $83, $87, $03, $80, $51, $83, $87
	db $02, $80, $f1, $90, $87, $04, $80, $51, $90, $87, $03, $80, $f1, $a7, $87, $04
	db $80, $51, $a7, $87, $03, $80, $f1, $b6, $87, $05, $80, $51, $b6, $87, $04, $80
	db $f2, $b1, $87, $04, $80, $a5, $b1, $87, $20

Func_1f_6506:
	ld a, $3f
	ld [wDE78], a
	ld hl, Data_1f_6552
	jp Jump_1f_47d5

Func_1f_6511:
	call Call_1f_6845
	ret nz
	call Call_1f_6849
	cp $25
	jp z, Jump_1f_47fb
	cp $10
	call nc, Call_1f_652b
	ld hl, Data_1f_6530
	call Call_1f_6838
	jp Func_1f_419b

Call_1f_652b:
	and $01
	add a, $10
	ret
Data_1f_6530:
	db $57, $65, $61, $65, $5c, $65, $61, $65, $66, $65, $61, $65, $66, $65, $61, $65
	db $66, $65, $61, $65, $66, $65, $61, $65, $66, $65, $61, $65, $6b, $65, $66, $65
	db $61, $65
Data_1f_6552:
	db $40, $08, $cb, $87, $05, $40, $d1, $cb, $87, $01, $40, $a2, $cb, $87, $01, $40
	db $00, $cc, $07, $01, $40, $00, $cb, $07, $01, $40, $37, $cb, $87, $01

Func_1f_6570:
	ld hl, Data_1f_6588
	jp Func_1f_4777

Func_1f_6576:
	call Call_1f_6845
	ret nz
	call Call_1f_6849
	cp $02
	jp z, Jump_1f_4795
	ld hl, Data_1f_6588
	jp Call_1f_6868
Data_1f_6588:
	db $34, $da, $37, $c0, $04, $fa, $79, $de, $fe, $43, $28, $0c, $21, $d0, $66, $cd
	db $0a, $46, $21, $0d, $66, $c3, $18, $48, $21, $0d, $66, $f0, $1a, $a7, $ca, $18
	db $48, $cd, $1e, $48, $3e

Func_1f_65ad:
	ld de, wC912
	xor a
	ldh [rNR31], a
	call Call_1f_6845
	jp z, Jump_1f_4839
	cpl
	add a, $12
	ld d, a
	cp $01
	jr z, Jump_1f_65e7
	cp $02
	jr z, Jump_1f_65e3
	cp $03
	jr z, Jump_1f_65df
	cp $0f
	jr z, Jump_1f_65e3
	cp $10
	jr z, Jump_1f_65e7
Jump_1f_65d1:
	ld a, d
	ld hl, Data_1f_65ed
	call Call_1f_6838
	ld a, l
	ldh [rNR33], a
	ld a, h
	ldh [rNR34], a
	ret
Jump_1f_65df:
	ld a, $20
	jr Jump_1f_65e9
Jump_1f_65e3:
	ld a, $40
	jr Jump_1f_65e9
Jump_1f_65e7:
	ld a, $60
Jump_1f_65e9:
	ldh [rNR32], a
	jr Jump_1f_65d1
Data_1f_65ed:
	db $4e, $04, $9c, $00, $4e, $04, $9c, $00, $4e, $04, $4e, $04, $4e, $04, $2c, $00
	db $83, $04, $83, $04, $06, $01, $b5, $04, $b5, $04, $e5, $04, $11, $05, $3b, $05
	db $80, $00, $00, $4e, $84, $0f, $21, $e0, $66, $cd, $0a, $46, $21, $26, $66, $c3
	db $18, $48, $cd, $45, $68, $c0, $c3, $39, $48, $80, $00, $20, $c2, $c7, $02, $00
	db $00, $00, $00, $00, $03, $69, $cf, $ff, $ff, $ff, $ff, $ff, $fc, $96, $30, $21
	db $f0, $66, $cd, $0a, $46, $21, $ca, $66, $c3, $13, $48

Func_1f_6648:
	xor a
	ldh [rNR31], a
	call Call_1f_6845
	ret nz
	call Call_1f_6849
	cp $16
	jp z, Jump_1f_4839
	dec a
	sla a
	inc a
	push af
	ld hl, Data_1f_6676
	call Call_1f_6838
	ld a, l
	ldh [rNR33], a
	ld a, h
	ldh [rNR34], a
	pop af
	inc a
	ld hl, Data_1f_6676
	call Call_1f_6838
	ld a, h
	ldh [rNR32], a
	ld a, l
	ld [de], a
	ret
Data_1f_6676:
	db $06, $07, $02, $60, $06, $07, $06, $20, $06, $07, $02, $60, $39, $07, $06, $20
	db $39, $07, $02, $60, $59, $07, $06, $20, $59, $07, $0a, $60, $39, $07, $06, $20
	db $39, $07, $02, $60, $59, $07, $02, $20, $59, $07, $02, $60, $62, $07, $02, $20
	db $62, $07, $02, $60, $6b, $07, $02, $20, $6b, $07, $02, $60, $74, $07, $02, $20
	db $74, $07, $02, $60, $7b, $07, $02, $20, $7b, $07, $02, $60, $83, $07, $0e, $20
	db $83, $07, $01, $60, $80, $00, $20, $06, $87, $06, $7e, $ee, $ee, $ee, $ee, $ee
	db $ee, $ee, $70, $00, $00, $00, $00, $00, $00, $00, $27, $99, $99, $99, $99, $99
	db $99, $99, $72, $00, $00, $00, $00, $00, $00, $00, $48, $cc, $cc, $cc, $cc, $cc
	db $cc, $cc, $84, $00, $00, $00, $00, $00, $00, $00

Func_1f_6700:
	ld hl, Data_1f_6747
	jp Func_1f_4777

Func_1f_6706:
	call Call_1f_6845
	jp z, Call_1f_478f
	ld d, $00
	cpl
	add a, $19
	cp $05
	call z, Call_1f_6728
	bit 0, a
	ret nz
	srl a
	ld hl, Data_1f_6731
	call Call_1f_6838
	ld a, l
	ldh [rNR43], a
	ld a, d
	ldh [rNR44], a
	ret

Call_1f_6728:
	ld d, a
	ld a, $87
	ldh [rNR42], a
	ld a, d
	ld d, $80
	ret
Data_1f_6731:
	db $34, $00, $24, $00, $27, $00, $55, $00, $45, $00, $34, $00, $45, $00, $37, $00
	db $47, $00, $45, $00, $55, $00
Data_1f_6747:
	db $00, $49, $26, $80, $18

Func_1f_674c:
	ld a, [wDED3]
	inc a
	cp $14
	jr c, Jump_1f_6756
	ld a, $14
Jump_1f_6756:
	ld [wDED3], a
	ld hl, Data_1f_6762
	call Call_1f_6838
	jp Func_1f_4777
Data_1f_6762:
	db $8a, $67, $8a, $67, $8f, $67, $8f, $67, $94, $67, $94, $67, $99, $67, $99, $67
	db $9e, $67, $9e, $67, $a8, $67, $a8, $67, $a3, $67, $a3, $67, $ad, $67, $ad, $67
	db $b2, $67, $b2, $67, $b7, $67, $b7, $67, $34, $f8, $55, $c0, $08, $34, $f8, $47
	db $c0, $08, $38, $f8, $45, $c0, $08, $38, $f8, $37, $c0, $08, $3c, $f8, $34, $c0
	db $08, $3c, $f8, $27, $c0, $08, $3c, $f8, $26, $c0, $08, $3c, $f8, $24, $c0, $08
	db $3c, $f8, $17, $c0, $08, $3c, $f8, $15, $c0, $08, $cd, $45, $68, $ca, $95, $47
	db $c9

Func_1f_67c3:
	ld hl, Data_1f_67e2
	jp Func_1f_4777

Func_1f_67c9:
	call Call_1f_6845
	ret nz
	call Call_1f_6849
	cp $03
	jp z, Jump_1f_4795
	ld hl, Data_1f_67de
	call Call_1f_6838
	jp Call_1f_6868
Data_1f_67de:
	db $e7, $67, $ec, $67
Data_1f_67e2:
	db $3c, $a9, $02, $c0, $01, $3c, $f1, $27, $c0, $06, $3c, $a9, $02, $c0, $02
Jump_1f_67f1:
	cp $a7
	jr nc, Jump_1f_6830
	ld a, [wDE60]
	cp $80
	jr z, Jump_1f_682d
	cp $81
	jr z, Jump_1f_681f
	sub $81
	ld hl, Data_1f_4132
	call Call_1f_6838
	ld c, l
	ld a, $80
	or h
	ld b, a
	ld hl, rNR10
	ld a, $08
	ld [hli], a
	ld a, $80
	ld [hli], a
	ld a, $d2
	ld [hli], a
	ld a, c
	ld [hli], a
	ld a, b
	ld [hl], a
	jr Jump_1f_6830
Jump_1f_681f:
	ld hl, rNR12
	ld a, $08
	ld [hli], a
	ld a, $00
	ld [hli], a
	ld a, $80
	ld [hl], a
	jr Jump_1f_6830
Jump_1f_682d:
	call Call_1f_4445
Jump_1f_6830:
	xor a
	ld [wDE60], a
	ld [wDE61], a
	ret

Call_1f_6838:
	dec a
	sla a
	ld c, a
	ld b, $00
	add hl, bc
	ld c, [hl]
	inc hl
	ld b, [hl]
	ld h, b
	ld l, c
	ret

Call_1f_6845:
	ld a, [de]
	dec a
	ld [de], a
	ret

Call_1f_6849:
	ld a, [bc]
	inc a
	ld [bc], a
	ret

Call_1f_684d:
	ld b, $05
	ld c, $10
	ld de, wDE90
	jr Jump_1f_6871

Call_1f_6856:
	ld b, $04
	ld c, $16
	ld de, wDE92
	jr Jump_1f_6871

Call_1f_685f:
	ld b, $05
	ld c, $1a
	ld de, wDE93
	jr Jump_1f_6871

Call_1f_6868:
	ld b, $04
	ld c, $20
	ld de, wDE93
	jr Jump_1f_6871
Jump_1f_6871:
	ld a, [hli]
	ldh [c], a
	inc c
	dec b
	jr nz, Jump_1f_6871
	ld a, [hl]
	ld [de], a
	ret
	db $d5, $11, $bc, $de, $18, $12, $d5, $11, $bd, $de, $18, $0c, $d5, $11, $be, $de
	db $18, $06, $d5, $11, $bf, $de, $18, $00, $cd, $45, $68, $d1, $c9

Call_1f_6897:
	push de
	ld de, wDEC0
	jr Jump_1f_68a1
	db $d5, $11, $c4, $de
Jump_1f_68a1:
	inc hl
	inc hl
	inc hl
	ld a, [hli]
	ld [de], a
	inc e
	ld a, [hld]
	and $0f
	ld [de], a
	dec hl
	dec hl
	dec hl
	pop de
	ret
	db $d5, $11, $c2, $de, $23, $23, $2a, $12, $1c, $3a, $e6, $0f, $12, $2b, $2b, $d1
	db $c9, $d5, $11, $c1, $de, $0a, $0e, $13, $c5, $18, $0a, $d5, $11, $c5, $de, $0a
	db $0e, $1d, $c5, $18, $00, $3d, $cb, $27, $4f, $06, $00, $09, $2a, $47, $7e, $4f
	db $1a, $1d, $67, $1a, $6f, $09, $c1, $7d, $e2, $12, $0c, $1c, $7c, $e2, $12, $d1
	db $c9, $d5, $11, $c3, $de, $0a, $0e, $18, $c5, $18, $da

Call_1f_68fb:
	ld a, $ff
	ldh [rNR51], a
	ld a, $03
	ld [wDE55], a
	xor a
	ld [wDE69], a
	xor a
	ld [wDE61], a
	ld [wDE71], a
	ld [wDE79], a
	ld [wDE1F], a
	ld [wDE2F], a
	ld [wDE3F], a
	ld [wDE4F], a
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
	ld [wDE98], a
	ld [wDE90], a
	ld [wDE91], a
	ld [wDE92], a
	ld [wDE93], a
	ld [wDEC6], a
	ld [wDEC7], a
	ld [wDEC8], a
	ld [wDEC9], a
	ld [wDEA0], a
	ld [wDEA1], a
	ld [wDEA2], a
	ld [wDEA3], a
	ld [wDECD], a
	ld [wDED6], a
	ld [wDED7], a
	ld [wDED8], a
	ld [wDEDC], a
	ld [wDEE7], a
	ld [wDEE2], a
	ld [wDEE3], a
	ld [wDEE4], a
	ld [wDEE5], a
	ld a, $08
	ldh [rNR12], a
	ldh [rNR22], a
	ldh [rNR42], a
	ldh [rNR10], a
	ld a, $80
	ldh [rNR14], a
	ldh [rNR24], a
	ldh [rNR44], a
	xor a
	ldh [rNR30], a
	ret
	ds 5728, $00
