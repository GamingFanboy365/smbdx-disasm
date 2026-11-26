; Disassembled from Super Mario Bros. Deluxe (USA, Europe)
SECTION "ROM0", ROM0[$0000]


Rst00:
	jp JumpTable
	db $00, $00, $00, $00, $00

Rst08:
	jp FarJumpTable
	db $00, $00, $00, $00, $00

Rst10:
	jp FarCall
	db $00, $00, $00, $00, $00

Rst18:
	jp FarRet
	ds 37, $00

VBlankVector:
	jp VBlankInterrupt
	db $00, $00, $00, $00, $00

LCDStatVector:
	jp LCDStatInterrupt
	db $00, $00, $00, $00, $00

TimerVector:
	jp TimerInterrupt
	db $00, $00, $00, $00, $00

SerialVector:
	jp SerialInterrupt
	db $00, $00, $00, $00, $00

JoypadVector:
	reti
	ds 159, $00

Boot:
	nop
	jp Start

	; Cartridge header (logo, title, flags, checksums)
	db $ce, $ed, $66, $66, $cc, $0d, $00, $0b, $03, $73, $00, $83, $00, $0c, $00, $0d
	db $00, $08, $11, $1f, $88, $89, $00, $0e, $dc, $cc, $6e, $e6, $dd, $dd, $d9, $99
	db $bb, $bb, $67, $63, $6e, $0e, $ec, $cc, $dd, $dc, $99, $9f, $bb, $b9, $33, $3e
	db $4d, $41, $52, $49, $4f, $20, $44, $45, $4c, $55, $58, $41, $48, $59, $45, $c0
	db $30, $31, $00, $1b, $05, $02, $01, $33, $00, $2f, $bf, $df


Start:
	cp $11
	jr nz, Jump_0168
	ldh a, [rKEY1]
	bit 7, a
	jr nz, Jump_0167
	ld a, $30
	ldh [rP1], a
	ld a, $81
	ldh [rKEY1], a
	xor a
	ldh [rIE], a
	stop
Jump_0167:
	xor a
Jump_0168:
	ld [wNotCGB], a
Jump_016b:
	call DisableLCD
	ld sp, wCFFF
	ld a, $0b
	call Bankswitch
	call Call_0b_6074
	ld a, $06
	call Bankswitch
	call Call_06_4b33
	ld a, $09
	ldh [rIE], a
	ldh [hFF93], a
	ld a, $00
	ldh [rIF], a
	ld a, $87
	ldh [rLCDC], a
	ld a, $1f
	ld [rROMB], a
	call Call_1f_4000
	ld a, $10
	ldh [hFFB4], a
	ld a, $00
	ld [wDA78], a
	ld a, [wNotCGB]
	and a
	jr z, Jump_01aa
	ld a, $37
	ldh [hGameState], a
Jump_01aa:
	ei

MainLoop:
	call ReadJoypad
	ld a, $04
	call Bankswitch
	call Call_04_492a
	ld hl, hFrameCounter
	inc [hl]
	ldh a, [hGameState]
	cp $23
	jr z, Jump_01ea
	cp $25
	jr z, Jump_01ea
	cp $27
	jr z, Jump_01ea
	cp $24
	jr z, Jump_01ea
	cp $26
	jr z, Jump_01ea
	cp $28
	jr z, Jump_01ea
	ld a, [wNotCGB]
	and a
	jr nz, Jump_01ea
	ld a, $00
	and a
	jr z, Jump_01ea
	ldh a, [hJoypadHeld]
	and $0f
	cp $0f
	jr nz, Jump_01ea
	jp Jump_0167
Jump_01ea:
	ld a, [wC1B1]
	and a
	jr z, Jump_01f3
	jp Jump_0167
Jump_01f3:
	call RunGameState
	call Call_1048
	call Call_1101
	call UpdateSound
Jump_01ff:
	ld a, $07
Jump_0201:
	call Bankswitch
Jump_0204:
	call Call_07_4000
	ld a, [wC1A8]
	cp $02
	jr nz, Jump_0256
	ldh a, [hGameState]
	cp $23
	jr c, Jump_0256
	xor a
	ldh [hVBlankFlag], a
Jump_0217:
	ldh a, [hVBlankFlag]
	and a
	jr z, Jump_0217
	ld hl, $8000
	ld a, [wDA69]
	cp $01
	jp nz, MainLoop
	ld a, [wDA6D]
	cp $01
	jp nz, MainLoop
Jump_022f:
	dec hl
	ld a, l
	or h
	jp z, Jump_0249
	ld a, [wDA70]
	and a
	jp nz, MainLoop
	ld a, [wDA6B]
	and a
	jr z, Jump_022f
	xor a
	ld [wDA6B], a
	jp MainLoop
Jump_0249:
	ld a, $06
	call Bankswitch
	ld b, $01
	call Call_06_5156
	jp MainLoop
Jump_0256:
	xor a
	ldh [hVBlankFlag], a
	halt
	nop
Jump_025b:
	ldh a, [hVBlankFlag]
	and a
	jr z, Jump_025b
	jp MainLoop

RunGameState:
	ldh a, [hGameState]
	rst $00

GameStateJumptable:
	dw Jump_09c5
	dw Jump_09d6
	dw Jump_09e7
	dw Jump_09f8
	dw Jump_38bd
	dw Jump_38f8
	dw Jump_02ea
	dw Jump_38bd
	dw Jump_38f8
	dw Jump_02ea
	dw Jump_02ea
	dw Jump_0418
	dw Jump_09bc
	dw Jump_0473
	dw Jump_0a09
	dw Jump_0a12
	dw Jump_0a1b
	dw Jump_0a24
	dw Jump_0a2d
	dw Jump_0a36
	dw Jump_0a3f
	dw Jump_0a60
	dw Jump_0aa7
	dw Jump_0ab0
	dw Jump_0ae8
	dw Jump_0b05
	dw Jump_0b16
	dw Jump_0b1f
	dw Jump_0b4d
	dw Jump_0b28
	dw Jump_0b44
	dw Jump_0b90
	dw Jump_0b56
	dw Jump_0b87
	dw Jump_0b99
	dw Jump_04e5
	dw Jump_05fb
	dw Jump_0ba2
	dw Jump_0bd4
	dw Jump_069b
	dw Jump_06c0
	dw Jump_0a69
	dw Jump_0a7a
	dw Jump_0a83
	dw Jump_0a8c
	dw Jump_0a95
	dw Jump_0a9e
	dw Jump_0bf2
	dw Jump_0bfb
	dw Jump_39c2
	dw Jump_39cb
	dw Jump_06f4
	dw Jump_0705
	dw Jump_070e
	dw Jump_0784
	dw Jump_0c0d
	dw Jump_0c15
	dw Jump_0c1d
	dw Jump_0c04
	dw Jump_07fe
	dw Jump_0879
	dw Jump_08b1
	dw Jump_0974
	dw Jump_099e
	dw Jump_09b3
	dw Jump_0c25
Jump_02ea:
	ld a, [$0003]
	and a
	jr z, Jump_02f5
	ld a, $20
	ld [wC162], a
Jump_02f5:
	ld a, $0b
	call Bankswitch
	call Call_0b_61ac
	call Call_03a4
	call Call_036b
	ld l, $34
	ld a, [wC160]
	and a
	jr z, Jump_030d
	ld l, $62
Jump_030d:
	ld a, [wC162]
	cp l
	jr nz, Jump_031d
	ld a, $10
	ld [wC1C1], a
	ld a, $01
	ld [wC1F3], a
Jump_031d:
	ld hl, wD2F8
	ld [hl], $00
	ld a, [wC166]
	and a
	jr nz, Jump_032f
	ld a, [wC163]
	cp $12
	jr c, Jump_0330
Jump_032f:
	inc [hl]
Jump_0330:
	ldh a, [hFFB8]
	ld [wC175], a
	ldh a, [hFFBA]
	ld [wC176], a
	xor a
	ldh [rSCX], a
	ldh [rSCY], a
	ld a, $07
	ldh [rLYC], a
	ld a, $03
	call Bankswitch
	call Call_03_7376
	ld a, $04
	call Bankswitch
	call Call_04_44a6
	ld a, $01
	ld [wC0C4], a
	ld a, $03
	ldh [rIE], a
	ld a, $87
	ldh [rLCDC], a
	call Call_04_49e7
	call Call_3a80
	ld a, $0b
	ldh [hGameState], a
	ret

Call_036b:
	ldh a, [hFFC2]
	and $0f
	cp $01
	jr z, Jump_0377
	cp $04
	jr nz, Jump_038e
Jump_0377:
	ld a, $01
	ld [rROMB], a
	ld a, $00
	ldh [rVBK], a
	ld hl, Data_01_4830
	ld de, $8800
	ld bc, $0030
	call Call_1441
	jr Jump_03a3
Jump_038e:
	ld a, $01
	ld [rROMB], a
	ld a, $00
	ldh [rVBK], a
	ld hl, Data_01_4800
	ld de, $8800
	ld bc, $0030
	call Call_1441
Jump_03a3:
	ret

Call_03a4:
	ldh a, [hGameState]
	sub $06
	srl a
	rst $00
JumpTable_03ab:
	dw Call_03b1
	dw Jump_03e5
	dw Call_03b1

Call_03b1:
	ld a, $03
	call Bankswitch
	call Call_03_71c5
	call Call_03_4a86
	ld a, $04
	call Bankswitch
	call Call_04_514d
	call Call_375a
	ld a, [wC283]
	and a
	jr z, Jump_03d0
	call Call_37ae
Jump_03d0:
	call Call_2a18
	call Call_3593
	ld a, $03
	call Bankswitch
	ld a, [wC1EF]
	and a
	jr z, Jump_0414
	call Call_03_71a9
	ret
Jump_03e5:
	ld a, $03
	call Bankswitch
	ld a, $00
	ld [wC182], a
	ld [wC1B3], a
	call Call_03_71c9
	ld a, $04
	call Bankswitch
	call Call_04_514d
	call Call_375a
	ld a, [wC283]
	and a
	jr z, Jump_0409
	call Call_37ae
Jump_0409:
	call Call_2a18
	call Call_3593
	ld a, $03
	call Bankswitch
Jump_0414:
	call Call_03_7178
	ret
Jump_0418:
	ldh a, [hJoypadPressed]
	and $08
	jr z, Jump_0434
	ld a, [wC1F3]
	and a
	jr nz, Jump_0434
	xor a
	ld [wC168], a
	ld [wC174], a
	ld a, $0c
	ldh [hGameState], a
	ld a, $4d
	ldh [hFFF2], a
	ret
Jump_0434:
	ldh a, [hGameState]
	cp $24
	jp z, Jump_0445
	ldh a, [hFFB8]
	ld [wC175], a
	ldh a, [hFFBA]
	ld [wC176], a
Jump_0445:
	ld a, $03
	call Bankswitch
	call Call_03_41c2
	call Call_03_5a3c
	call Call_1831
	ld a, $03
	call Bankswitch
	call Call_03_7376
	call Call_03_7863
	call Call_2c88
	call Call_3643
	call Call_3ab0
	call Call_3aff
	ld a, $0b
	call Bankswitch
	call Call_0b_62bf
	ret
Jump_0473:
	ldh a, [hFFB8]
	ld [wC175], a
	ldh a, [hFFBA]
	ld [wC176], a
	call DisableLCD
	ld a, $00
	ldh [rIE], a
	ld a, $03
	call Bankswitch
	call Call_03_71c9
	ld a, $00
	ld [wC174], a
	ld a, $0b
	ldh [hGameState], a
	call Call_03_769f
	ld a, [wC181]
	push af
	call Call_375a
	pop af
	ld [wC181], a
	ld a, [wC283]
	and a
	jr z, Jump_04ac
	call Call_37ae
Jump_04ac:
	call Call_2a18
	ld a, $04
	call Bankswitch
	call Call_04_44a6
	call Call_3593
	call Call_036b
	ld a, $03
	call Bankswitch
	call Call_03_7376
	ldh a, [hFFB8]
	ld [wC175], a
	ldh a, [hFFBA]
	ld [wC176], a
	ld a, $01
	ld [wC0C4], a
	ld a, $03
	ldh [rIE], a
	ld a, $87
	ldh [rLCDC], a
	ld a, $04
	call Bankswitch
	call Call_04_49f5
	ret
Jump_04e5:
	ld a, $01
	ld [wC0C1], a
	call Call_04ee
	ret

Call_04ee:
	ld a, [wC168]
	rst $00
JumpTable_04f2:
	dw Call_0529
	dw Jump_0536
	dw Jump_05c2
	dw Jump_05d3
Jump_04fa:
	ld a, [wDA6A]
	cp $01
	jr z, Jump_0506
	ld a, $01
	ld [wDA78], a
Jump_0506:
	ld a, $06
	call Bankswitch
	call Call_06_4dbe
	cp $01
	jr z, Jump_0528
	cp $02
	jp z, Jump_0528
	ld a, [wC168]
	inc a
	ld [wC168], a
	ld a, $0b
	call Bankswitch
	call Call_0b_572e
	jr Jump_0528
Jump_0528:
	ret

Call_0529:
	xor a
	ld [wDA78], a
	ld a, $06
	call Bankswitch
	call Call_06_4e88
	ret
Jump_0536:
	ld a, $0b
	call Bankswitch
	call Call_0b_6204
	call Call_03b1
	call Call_036b
	xor a
	ld [wC1F2], a
	ld a, $03
	call Bankswitch
	call Call_03_71c5
	call Call_03_77df
	call Call_03_77e4
	ld a, $0b
	call Bankswitch
	call Call_0b_604d
	ld a, $04
	call Bankswitch
	call Call_04_44a6
	ld a, $0b
	call Bankswitch
	call Call_0b_42b8
	ld a, $07
	call Bankswitch
	ld d, $00
	call Call_07_40f4
	ld a, $03
	call Bankswitch
	call Call_03_4033
	call Call_03_7981
	ldh a, [hFFC2]
	and $0f
	cp $02
	jr nz, Jump_0593
	ld a, $08
	ld [wC50A], a
	ld [wC58A], a
Jump_0593:
	xor a
	ld [wD977], a
	ldh [rSB], a
	ld [wD9A7], a
	inc a
	ld [wC0C4], a
	ld a, $87
	ldh [rLCDC], a
	ldh a, [rIE]
	or $0f
	ldh [rIE], a
	ld a, $04
	call Bankswitch
	call Call_04_4a94
	call Call_3a80
	ld a, $82
	ldh [rSC], a
	xor a
	ld [wC181], a
	ld hl, wC168
	inc [hl]
	ret
Jump_05c2:
	ld a, $03
	call Bankswitch
	call Call_03_4033

Call_05ca:
	ld a, $06
	call Bankswitch
	call Call_06_4f29
	ret
Jump_05d3:
	ld a, $06
	call Bankswitch
	call Call_06_4fbf
	ld a, $03
	call Bankswitch
	call Call_03_4033
	ld a, [wC168]
	and a
	jr nz, Jump_05f1
	ld a, $ff
	ld [wDE68], a
	ld [wC36F], a
Jump_05f1:
	ret

Call_05f2:
	ld a, $06
	call Bankswitch
	call Call_06_4fbf
	ret
Jump_05fb:
	ld a, $06
	call Bankswitch
	call Call_06_4b87
	and a
	jr nz, Jump_067d
	call Call_067e
	ldh a, [hFFB8]
	ld [wC175], a
	ldh a, [hFFBA]
	ld [wC176], a
	ld a, [wC38D]
	and a
	jr nz, Jump_061f
	xor a
	ld [wC168], a
	jr Jump_064e
Jump_061f:
	ld a, [wC168]
	and a
	jr z, Jump_062f
Jump_0625:
	ld a, $04
	call Bankswitch
	call Call_04_4ac3
	jr Jump_067d
Jump_062f:
	ld hl, wDA76
	ld a, [wDA77]
	or [hl]
	and $08
	jr z, Jump_064e
	ld hl, wC5BB
	ld a, [wC53B]
	or [hl]
	and a
	jr nz, Jump_064e
	ld a, $4d
	ldh [hFFF2], a
	ld hl, wC168
	inc [hl]
	jr Jump_0625
Jump_064e:
	ldh a, [hFrameCounter]
	push af
	ld a, [wDA79]
	ldh [hFrameCounter], a
	ld a, $03
	call Bankswitch
	call Call_03_4033
	call Call_1831
	ld a, $03
	call Bankswitch
	call Call_03_7863
	pop af
	ldh [hFrameCounter], a
	call Call_3643
	call Call_3ab0
	call Call_3bbb
	ld a, $0b
	call Bankswitch
	call Call_0b_62bf
Jump_067d:
	ret

Call_067e:
	ld a, $00
	and a
	ret z
	ld a, [wDA74]
	and $0f
	cp $0f
	jr nz, Jump_068e
	jp Jump_0167
Jump_068e:
	ld a, [wDA75]
	and $0f
	cp $0f
	jr nz, Jump_069a
	jp Jump_0167
Jump_069a:
	ret
Jump_069b:
	call Call_069f
	ret

Call_069f:
	ld a, [wC168]
	rst $00
JumpTable_06a3:
	dw Jump_04fa
	dw Call_0529
	dw Jump_06ad
	dw Jump_06af
	dw Jump_06b4
Jump_06ad:
	jr Jump_06fc
Jump_06af:
	call Call_05ca
	jr Jump_06b7
Jump_06b4:
	call Call_05f2
Jump_06b7:
	ld a, $0b
	call Bankswitch
	call Call_0b_5d0a
	ret
Jump_06c0:
	ld a, [wC168]
	rst $00
JumpTable_06c4:
	dw Jump_06dd
	dw Jump_06c8
Jump_06c8:
	ld a, [wC168]
	push af
	call Call_0529
	ld hl, wC168
	pop af
	cp [hl]
	jr z, Jump_06dc
	ld [hl], $01
	ld a, $23
	ldh [hGameState], a
Jump_06dc:
	ret
Jump_06dd:
	ld a, $06
	call Bankswitch
	call Call_06_4b87
	and a
	jr nz, Jump_06f3
	call Call_067e
	ld a, $0b
	call Bankswitch
	call Call_0b_5a4d
Jump_06f3:
	ret
Jump_06f4:
	ld a, $07
	call Bankswitch
	call Call_07_5c36
Jump_06fc:
	ld a, $0b
	call Bankswitch
	call Call_0b_575e
	ret
Jump_0705:
	ld a, $0b
	call Bankswitch
	call Call_0b_5a4d
	ret
Jump_070e:
	ld a, $0b
	call Bankswitch
	call Call_0b_6204
	ld a, $0b
	call Bankswitch
	call Call_0b_401f
	ld a, $07
	call Bankswitch
	call Call_07_5c36
	call Call_03b1
	call Call_036b
	xor a
	ld [wC1F2], a
	ld a, $04
	call Bankswitch
	call Call_04_44a6
	call Call_04_4a94
	ld a, $07
	call Bankswitch
	ld d, $00
	call Call_07_40f4
	ld a, $0b
	call Bankswitch
	call Call_0b_5fa3
	ld a, $03
	call Bankswitch
	call Call_03_41c2
	call Call_03_7981
	call Call_0e29
	ld a, $01
	ld [wC0C4], a
	ld a, $87
	ldh [rLCDC], a
	ldh a, [rIE]
	or $03
	ldh [rIE], a
	call Call_3a80
	xor a
	ld [wC181], a
	ld [wC3ED], a
	ld [wC3EE], a
	ld hl, hGameState
	inc [hl]
	ld a, $ff
	ld [wDE68], a
	ld [wC36F], a
	ret
Jump_0784:
	ldh a, [hFFB8]
	ld [wC175], a
	ldh a, [hFFBA]
	ld [wC176], a
	ld a, [wC38D]
	and a
	jr nz, Jump_079a
	xor a
	ld [wC168], a
	jr Jump_07d3
Jump_079a:
	ld a, [wC168]
	and a
	jr z, Jump_07aa
Jump_07a0:
	ld a, $04
	call Bankswitch
	call Call_04_4ac3
	jr Jump_07fd
Jump_07aa:
	ldh a, [hJoypadPressed]
	and $08
	jr z, Jump_07c0
	ld a, [wC1F3]
	and a
	jr nz, Jump_07c0
	ld a, $4d
	ldh [hFFF2], a
	ld hl, wC168
	inc [hl]
	jr Jump_07a0
Jump_07c0:
	ld a, $03
	call Bankswitch
	call Call_03_41c2
	call Call_03_79ad
	ld a, $0b
	call Bankswitch
	call Call_0b_4000
Jump_07d3:
	ld a, $03
	call Bankswitch
	call Call_03_5a3c
	call Call_1831
	ld a, $03
	call Bankswitch
	call Call_03_7376
	call Call_03_7863
	call Call_2c88
	call Call_3643
	call Call_3ab0
	call Call_3bbb
	ld a, $0b
	call Bankswitch
	call Call_0b_62bf
Jump_07fd:
	ret
Jump_07fe:
	ld a, $06
	call Bankswitch
	call Call_06_4cf8
	xor a
	ld [wC162], a
	ld [wC163], a
	ld [wC1EF], a
	ld [wC182], a
	ld [wC1B3], a
	ld [wC183], a
	ld [wC184], a
	ld [wC185], a
	ld [wC186], a
	ld [wC410], a
	ld [wC1CE], a
	ld [wC1C5], a
	ld [wC166], a
	ld a, $0b
	call Bankswitch
	call Call_0b_61ac
	call Call_03b1
	call Call_036b
	ld a, $03
	call Bankswitch
	call Call_03_7376
	ld a, $04
	call Bankswitch
	call Call_04_44a6
	ld a, $01
	ld [wC170], a
	ld a, $01
	ld [wC0C4], a
	ld a, $03
	ldh [rIE], a
	ld a, $87
	ldh [rLCDC], a
	call Call_04_49e7
	call Call_3a80
	ld a, $0b
	call Bankswitch
	call Call_0b_4383
	ld a, $ff
	ld [wDE68], a
	ld [wC36F], a
	ld hl, hGameState
	inc [hl]
	ret
Jump_0879:
	ldh a, [hFFB8]
	ld [wC175], a
	ldh a, [hFFBA]
	ld [wC176], a
	ld a, $03
	call Bankswitch
	call Call_03_4000
	call Call_03_5a3c
	call Call_1831
	ld a, $03
	call Bankswitch
	call Call_03_7376
	call Call_03_7863
	call Call_2c88
	call Call_3643
	call Call_3ab0
	call Call_3aff
	ld a, $0b
	call Bankswitch
	call Call_0b_62bf
	ret
Jump_08b1:
	ld a, $06
	call Bankswitch
	call Call_06_4cf8
	ld a, $3a
	ld [wC162], a
	ld [wC163], a
	xor a
	ld [wC3E7], a
	ld [wC38D], a
	ld [wC182], a
	ld [wC1B3], a
	ld [wC183], a
	ld [wC184], a
	ld [wC185], a
	ld [wC186], a
	ld [wC410], a
	inc a
	ld [wDA6A], a
	ld a, $02
	ld [wC1A8], a
	ld a, $01
	ld [wC0C1], a
	ld a, $0b
	call Bankswitch
	call Call_0b_4383
	ld a, $0b
	call Bankswitch
	call Call_0b_6204
	call Call_03b1
	call Call_036b
	xor a
	ld [wC1F2], a
	ld [wC1CE], a
	ld [wC1C5], a
	ld a, $03
	call Bankswitch
	call Call_03_71c5
	call Call_03_77df
	call Call_03_77e4
	ld a, $04
	call Bankswitch
	call Call_04_44a6
	ld a, $0b
	call Bankswitch
	call Call_0b_42b1
	ld a, $07
	call Bankswitch
	ld d, $00
	call Call_07_40f4
	ld a, $03
	call Bankswitch
	call Call_03_4011
	call Call_03_7981
	ld a, $01
	ld [wC170], a
	ld [wC0C4], a
	ld a, $87
	ldh [rLCDC], a
	ld a, $03
	ldh [rIE], a
	ld a, $04
	call Bankswitch
	call Call_04_49e7
	call Call_04_4a94
	call Call_3a80
	xor a
	ld [wC181], a
	ld [wC1EF], a
	ldh [hFFB8], a
	ldh [hFFB9], a
	ld hl, hGameState
	inc [hl]
	ld a, $ff
	ld [wDE68], a
	ld [wC36F], a
	ret
Jump_0974:
	ldh a, [hFFB8]
	ld [wC175], a
	ldh a, [hFFBA]
	ld [wC176], a
	ld a, $03
	call Bankswitch
	call Call_03_4011
	call Call_1831
	call Call_2c88
	call Call_3643
	call Call_3ab0
	call Call_3bbb
	ld a, $0b
	call Bankswitch
	call Call_0b_62bf
	ret
Jump_099e:
	ld a, $06
	call Bankswitch
	call Call_06_4cf8
	xor a
	ld [wC410], a
	ld a, $09
	call Bankswitch
	call Call_09_4b5e
	ret
Jump_09b3:
	ld a, $09
	call Bankswitch
	call Call_09_4d63
	ret
Jump_09bc:
	ld a, $04
	call Bankswitch
	call Call_04_4bf7
	ret
Jump_09c5:
	ld a, $09
	call Bankswitch
	call Call_09_4000
	ld a, $06
	call Bankswitch
	call Call_06_4d0c
	ret
Jump_09d6:
	ld a, $09
	call Bankswitch
	call Call_09_40a8
	ld a, $06
	call Bankswitch
	call Call_06_4d0c
	ret
Jump_09e7:
	ld a, $09
	call Bankswitch
	call Call_09_4105
	ld a, $06
	call Bankswitch
	call Call_06_4d0c
	ret
Jump_09f8:
	ld a, $09
	call Bankswitch
	call Call_09_4396
	ld a, $06
	call Bankswitch
	call Call_06_4d0c
	ret
Jump_0a09:
	ld a, $09
	call Bankswitch
	call Call_09_465d
	ret
Jump_0a12:
	ld a, $09
	call Bankswitch
	call Call_09_476b
	ret
Jump_0a1b:
	ld a, $09
	call Bankswitch
	call Call_09_47ce
	ret
Jump_0a24:
	ld a, $09
	call Bankswitch
	call Call_09_481f
	ret
Jump_0a2d:
	ld a, $09
	call Bankswitch
	call Call_09_4b7b
	ret
Jump_0a36:
	ld a, $09
	call Bankswitch
	call Call_09_4bc8
	ret
Jump_0a3f:
	ld a, $09
	call Bankswitch
	call Call_09_50e7
	ld a, [wC356]
	cp $0a
	jr c, Jump_0a57
	ld a, $00
	ldh [hFFB6], a
	ld a, $1a
	ldh [hGameState], a
	ret
Jump_0a57:
	ld a, $09
	call Bankswitch
	call Call_09_50f1
	ret
Jump_0a60:
	ld a, $09
	call Bankswitch
	call Call_09_5370
	ret
Jump_0a69:
	ld a, [wC168]
	rst $00
JumpTable_0a6d:
	dw Jump_0bb4
	dw Jump_0a71
Jump_0a71:
	ld a, $06
	call Bankswitch
	call Call_06_4aa0
	ret
Jump_0a7a:
	ld a, $06
	call Bankswitch
	call Call_06_4b28
	ret
Jump_0a83:
	ld a, $14
	call Bankswitch
	call Call_14_6abf
	ret
Jump_0a8c:
	ld a, $0a
	call Bankswitch
	call Call_0a_4ea4
	ret
Jump_0a95:
	ld a, $14
	call Bankswitch
	call Call_14_4000
	ret
Jump_0a9e:
	ld a, $15
	call Bankswitch
	call Call_15_4000
	ret
Jump_0aa7:
	ld a, $11
	call Bankswitch
	call Call_11_4200
	ret
Jump_0ab0:
	ld a, $11
	call Bankswitch
	call Call_11_42c2
	ldh a, [hFFB6]
	cp $01
	jr z, Jump_0ae7
	cp $08
	jr z, Jump_0ae7
	cp $0a
	jr z, Jump_0ae7
	ld a, [wC1C5]
	push af
	ld a, [wC1CE]
	push af
	ld a, $00
	ld [wC1CE], a
	inc a
	ld [wC1C5], a
	ld a, $03
	call Bankswitch
	call Call_03_7376
	pop af
	ld [wC1CE], a
	pop af
	ld [wC1C5], a
Jump_0ae7:
	ret
Jump_0ae8:
	ld a, $00
	ldh [rSVBK], a
	ld a, $06
	call Bankswitch
	call Call_06_4b33
	ld a, $11
	call Bankswitch
	call Call_11_4b60
	ld a, $06
	call Bankswitch
	call Call_06_4d0c
	ret
Jump_0b05:
	ld a, $11
	call Bankswitch
	call Call_11_4cb9
	ld a, $06
	call Bankswitch
	call Call_06_4d0c
	ret
Jump_0b16:
	ld a, $11
	call Bankswitch
	call Call_11_4026
	ret
Jump_0b1f:
	ld a, $11
	call Bankswitch
	call Call_11_407e
	ret
Jump_0b28:
	call DisableLCD
	ld a, $00
	ldh [rIE], a
	ld a, $11
	call Bankswitch
	call Call_11_52d2
	ld a, $01
	ldh [rIE], a
	ld a, $87
	ldh [rLCDC], a
	ld hl, hGameState
	inc [hl]
	ret
Jump_0b44:
	ld a, $11
	call Bankswitch
	call Call_11_54c6
	ret
Jump_0b4d:
	ld a, $06
	call Bankswitch
	call Call_06_59ae
	ret
Jump_0b56:
	call DisableLCD
	ld a, $00
	ldh [rIE], a
	ld a, $04
	call Bankswitch
	call Call_04_48e8
	ld a, $00
	ldh [hFFB6], a
Jump_0b69:
	ld a, $11
	call Bankswitch
	call Call_11_684e
	call Call_14aa
	ldh a, [hFFB6]
	cp $03
	jr c, Jump_0b69
	ld a, $01
	ldh [rIE], a
	ld a, $87
	ldh [rLCDC], a
	ld hl, hGameState
	inc [hl]
	ret
Jump_0b87:
	ld a, $11
	call Bankswitch
	call Call_11_68f5
	ret
Jump_0b90:
	ld a, $11
	call Bankswitch
	call Call_11_6e2f
	ret
Jump_0b99:
	ld a, $06
	call Bankswitch
	call Call_06_590e
	ret
Jump_0ba2:
	call Call_0ba6
	ret

Call_0ba6:
	ld a, [wC168]
	rst $00
JumpTable_0baa:
	dw Jump_0bb4
	dw Jump_0bc2
	dw Jump_0bcb
	dw Call_05ca
	dw Call_05f2
Jump_0bb4:
	ld a, $00
	ld [wDA78], a
	ld a, $06
	call Bankswitch
	call Call_06_4e88
	ret
Jump_0bc2:
	ld a, $13
	call Bankswitch
	call Call_13_6520
	ret
Jump_0bcb:
	ld a, $13
	call Bankswitch
	call Call_13_66d9
	ret
Jump_0bd4:
	ld a, [wC1A8]
	cp $07
	jr z, Jump_0be9
	ld a, $06
	call Bankswitch
	call Call_06_4b87
	and a
	jr nz, Jump_0bf1
	call Call_067e
Jump_0be9:
	ld a, $13
	call Bankswitch
	call Call_13_685a
Jump_0bf1:
	ret
Jump_0bf2:
	ld a, $06
	call Bankswitch
	call Call_06_555a
	ret
Jump_0bfb:
	ld a, $06
	call Bankswitch
	call Call_06_5616
	ret
Jump_0c04:
	ld a, $06
	call Bankswitch
	call Call_06_5c84
	ret
Jump_0c0d:
	ld a, $09
	call Bankswitch
	jp Jump_09_55db
Jump_0c15:
	ld a, $09
	call Bankswitch
	jp Jump_09_5ae9
Jump_0c1d:
	ld a, $04
	call Bankswitch
	jp Jump_04_681b
Jump_0c25:
	ld a, $15
	call Bankswitch
	jp Jump_15_635d

VBlankInterrupt:
	push af
	push bc
	push de
	push hl
	di
	ldh a, [hVBlankFlag]
	and a
	jp nz, Jump_0cc0
	ld a, [wC0C1]
	cp $01
	jp z, Jump_0cd8
	cp $02
	jp z, Jump_0d2f
	cp $03
	jp z, Jump_0cc6
	cp $04
	jp z, Jump_0cd2
	ldh a, [hGameState]
	cp $37
	jr z, Jump_0cbc
	ld a, [wC0C4]
	and a
	jr nz, Jump_0c65
	ldh a, [hFFB8]
	ldh [rSCX], a
	ldh a, [hFFBA]
	ldh [rSCY], a
	jr Jump_0c8d
Jump_0c65:
	ld a, [wC410]
	and a
	jr z, Jump_0c83
	ld a, $00
	ldh [rSCX], a
	ldh a, [hFFBA]
	ldh [rSCY], a
	xor a
	ld [wC40B], a
	ld a, $50
	ldh [rLYC], a
	ld a, [wC40E]
	ld [wC175], a
	jr Jump_0c8d
Jump_0c83:
	ld a, $00
	ldh [rSCX], a
	ldh [rSCY], a
	ld a, $07
	ldh [rLYC], a
Jump_0c8d:
	ld a, [wC178]
	ldh [rWY], a
	ld a, [wC177]
	ldh [rWX], a
	ld a, [wC1A8]
	cp $07
	jr nz, Jump_0ca1
	call Call_13cb
Jump_0ca1:
	call Call_3d1b
	call Call_0e29
	call Call_0e4f
	call Call_0ebe
	call Call_14aa
	call Call_12cc
	call $ff80
	call Call_1368
	call Call_1334
Jump_0cbc:
	ld a, $01
	ldh [hVBlankFlag], a
Jump_0cc0:
	ei
	pop hl
	pop de
	pop bc
	pop af
	reti
Jump_0cc6:
	call Call_1677
	call Call_0e29
	call Call_14aa
	jp Jump_0cbc
Jump_0cd2:
	call Call_162d
	jp Jump_0cbc
Jump_0cd8:
	ld a, [wC0C4]
	and a
	jr nz, Jump_0ce8
	ldh a, [hFFB8]
	ldh [rSCX], a
	ldh a, [hFFBA]
	ldh [rSCY], a
	jr Jump_0d03
Jump_0ce8:
	ld a, $00
	ldh [rSCX], a
	ldh [rSCY], a
	ld a, $07
	ldh [rLYC], a
	ldh a, [hGameState]
	cp $24
	jp nz, Jump_0d03
	ldh a, [hFFB8]
	ld [wC175], a
	ldh a, [hFFBA]
	ld [wC176], a
Jump_0d03:
	ld a, [wC178]
	ldh [rWY], a
	ld a, [wC177]
	ldh [rWX], a
	call Call_13cb
	call Call_3d1b
	call Call_0e29
	call Call_0e4f
	call Call_0ebe
	call Call_14aa
	call Call_1368
	call Call_12f5
	call $ff80
	ld a, $01
	ldh [hVBlankFlag], a
	jp Jump_0cc0
Jump_0d2f:
	call $ff80
	ld a, [wC423]
	and a
	jr z, Jump_0d69
	ld hl, rHDMA1
	ld a, $01
	ldh [rVBK], a
	ld a, [wC428]
	ld [hli], a
	ld a, [wC427]
	ld [hli], a
	ld a, $18
	ld [hli], a
	xor a
	ld [hli], a
	ld a, $23
	ld [hl], a
	xor a
	ldh [rVBK], a
	ld hl, rHDMA1
	ld a, [wC426]
	ld [hli], a
	ld a, [wC425]
	ld [hli], a
	ld a, $18
	ld [hli], a
	xor a
	ld [hli], a
	ld a, $23
	ld [hl], a
	xor a
	ld [wC423], a
Jump_0d69:
	ld a, [wC424]
	and a
	jr z, Jump_0d97
	ld a, [wC4F4]
	ldh [rSVBK], a
	ld a, [wC4EF]
	ld [rROMB], a
	ld hl, rHDMA1
	ld a, [wC4EE]
	ld [hli], a
	ld a, [wC4ED]
	ld [hli], a
	ld a, [wC4F1]
	ld [hli], a
	ld a, [wC4F0]
	ld [hli], a
	ld a, [wC4F2]
	ld [hl], a
	xor a
	ldh [rSVBK], a
	ld [wC424], a
Jump_0d97:
	ld hl, wD971
	ld a, [hli]
	and [hl]
	jr z, Jump_0ddd
	ld a, $31
	ld [rROMB], a
	ld hl, rHDMA1
	ld a, $01
	ldh [rVBK], a
	ld a, [wD974]
	ld [hli], a
	ld a, [wD973]
	ld [hli], a
	ld a, $1c
	ld [hli], a
	xor a
	ld [hli], a
	ld a, $05
	ld [hl], a
	xor a
	ldh [rVBK], a
	ld hl, rHDMA1
	ld a, [wD972]
	ld [hli], a
	ld a, [wD971]
	ld [hli], a
	ld a, $1c
	ld [hli], a
	xor a
	ld [hli], a
	ld a, $05
	ld [hl], a
	xor a
	ld [wD971], a
	ld [wD972], a
	ld [wD973], a
	ld [wD974], a
Jump_0ddd:
	call Call_0e02
	ld a, $15
	ld [rROMB], a
	call Call_15_6165
	ldh a, [hROMBank]
	ld [rROMB], a
	ldh a, [hFFB8]
	ldh [rSCX], a
	ldh a, [hFFBA]
	ldh [rSCY], a
	ld a, [wC178]
	ldh [rWY], a
	ld a, [wC177]
Jump_0dfd:
	ldh [rWX], a
	jp Jump_0cbc

Call_0e02:
	ldh a, [hFFC0]
	and a
	ret z
	xor a
	ldh [hFFC0], a
	ld a, $80
	ldh [rBCPS], a
	ldh [rOCPS], a
	ld e, $20
	ld hl, wDF80
Jump_0e14:
	ld a, [hli]
	ldh [rBCPD], a
	ld a, [hli]
Jump_0e18:
	ldh [rBCPD], a
	dec e
	jr nz, Jump_0e14
	ld e, $20
Jump_0e1f:
	ld a, [hli]
	ldh [rOCPD], a
	ld a, [hli]
	ldh [rOCPD], a
	dec e
	jr nz, Jump_0e1f
	ret

Call_0e29:
	ld hl, hFFC0
	ld a, [hl]
	and a
	ret z
	ld [hl], $00
	ld a, $80
	ldh [rBCPS], a
	ldh [rOCPS], a
	ld de, $0000
Jump_0e3a:
	ld hl, wDF80
	add hl, de
	ld a, [hl]
	ldh [rBCPD], a
	ld hl, wDFC0
	add hl, de
	ld a, [hl]
	ldh [rOCPD], a
	inc e
	ld a, e
	cp $40
	jr nz, Jump_0e3a
	ret

Call_0e4f:
	ld hl, wC179
	ld a, [hl]
	and a
	jr z, Jump_0ea0
	ld a, [hl]
	bit 0, a
	jr z, Jump_0e82
	ld b, $a0
	ld de, $0020
	ld c, $28
	ld hl, wC1A8
	ld a, [hl]
	cp $07
	jr z, Jump_0e6e
	cp $02
	jr nz, Jump_0e73
Jump_0e6e:
	ld b, $98
	ld de, $0018
Jump_0e73:
	ld a, b
	ldh [rOCPS], a
Jump_0e76:
	ld hl, wDFC0
	add hl, de
	ld a, [hl]
	ldh [rOCPD], a
	inc e
	ld a, e
	cp c
	jr nz, Jump_0e76
Jump_0e82:
	ld hl, wC179
	ld a, [hl]
	ld [hl], $00
	bit 1, a
	jr z, Jump_0ea0
	ld de, $0038
	ld a, $b8
	ldh [rOCPS], a
Jump_0e93:
	ld hl, wDFC0
	add hl, de
	ld a, [hl]
	ldh [rOCPD], a
	inc e
	ld a, e
	cp $40
	jr nz, Jump_0e93
Jump_0ea0:
	ld hl, wC3AA
	ld a, [hl]
	and a
	ret z
	ld [hl], $00
	ld a, $8a
	ldh [rBCPS], a
	ld de, $000a
	ld c, $0c
Jump_0eb1:
	ld hl, wDF80
	add hl, de
	ld a, [hl]
	ldh [rBCPD], a
	inc e
	ld a, e
	cp c
	jr nz, Jump_0eb1
	ret

Call_0ebe:
	ld a, [wC172]
	and a
	jp z, Jump_0ecd
	call Call_0ece
	ld a, $00
	ld [wC172], a
Jump_0ecd:
	ret

Call_0ece:
	dec a
	rst $00
JumpTable_0ed0:
	dw Call_128d
	dw Jump_3729
	dw Jump_3e2f

LCDStatInterrupt:
	di
	push af
	push hl
	push de
	ld a, [wC0C4]
	and a
	jr z, Jump_0f05
	ld a, [wC175]
	ldh [rSCX], a
	ld a, [wC176]
	ldh [rSCY], a
	ld a, [wC410]
	and a
	jr z, Jump_0f05
	ld a, [wC40B]
	and a
	jr nz, Jump_0f05
	ld [wC175], a
	inc a
	ld [wC40B], a
	ld a, $80
	ldh [rLYC], a
	ld a, $44
	ldh [rSTAT], a
Jump_0f05:
	pop de
	pop hl
	pop af
	ei
	reti

Call_0f0a:
	push af
	call UpdateSound
	pop af
	ld [rROMB], a
	ret

UpdateSound:
	ld a, $1d
	ldh [hROMBank], a
	ld [rROMB], a
	call Call_1d_4006
	ld a, $1f
	ldh [hROMBank], a
	ld [rROMB], a
	call Call_1f_4006
	ret

Call_0f28:
	ld [rROMB], a
	ld hl, wDF80
	ld c, $80
Jump_0f30:
	ld a, [de]
	ld [hli], a
	inc de
	dec c
	jr nz, Jump_0f30
	ld a, $01
	ldh [hFFC0], a
	ld a, b
	ld [rROMB], a
	ret

Call_0f3f:
	ld [rROMB], a
	ld hl, wDFC0
	ld c, $40
Jump_0f47:
	ld a, [de]
	ld [hli], a
	inc de
	dec c
	jr nz, Jump_0f47
	ld a, $01
	ldh [hFFC0], a
	ld a, b
	ld [rROMB], a
	ret

Call_0f56:
	ld [rROMB], a
	push bc
	ld b, $00
	ld c, $12
	push de
Jump_0f5f:
	push bc
	push hl
	push de
	ld bc, $0014
	call Call_1441
	pop hl
	ld bc, $0020
	add hl, bc
	ld e, l
	ld d, h
	pop hl
	ld bc, $0014
	add hl, bc
	pop bc
	inc b
	ld a, b
	cp c
	jr nz, Jump_0f5f
	pop de
	ld b, $00
	ld c, $12
	ld a, $01
	ldh [rVBK], a
Jump_0f83:
	push bc
	push hl
	push de
	ld bc, $0014
	call Call_1441
	pop hl
	ld bc, $0020
	add hl, bc
	ld e, l
	ld d, h
	pop hl
	ld bc, $0014
	add hl, bc
	pop bc
	inc b
	ld a, b
	cp c
	jr nz, Jump_0f83
	xor a
	ldh [rVBK], a
	pop af
	ld [rROMB], a
	ret

Call_0fa6:
	ld [rROMB], a
	ld a, b
	ldh [rHDMA1], a
	ld a, c
	ldh [rHDMA2], a
	ld a, d
	ldh [rHDMA3], a
	ld a, e
	ldh [rHDMA4], a
	ld a, l
	ldh [rHDMA5], a
	ld a, h
	ld [rROMB], a
	ret

Func_0fbd:
	ld [rROMB], a
	push bc
	ld bc, $02d0
	ld de, wD000
	call Call_1441
	pop af
	ld [rROMB], a
	ret

Call_0fcf:
	push af
	ld a, $14
	ldh [hROMBank], a
	ld [rROMB], a
	call Call_14_4412
	pop af
	ldh [hROMBank], a
	ld [rROMB], a
	ret
	db $00, $01, $01, $00

Call_0fe5:
	ld a, [wDA6A]
	xor $01
	sla a
	add a, e
	ld e, a
	ld d, $00
	ld hl, $0fe1
	add hl, de
	ld a, [hl]
	ret

Call_0ff6:
	swap a
	sla a
	sla a
	ld e, a
	ld d, $00
	ld hl, sA100
	add hl, de
	call Call_1025
	ldh a, [hFF97]
	ld hl, sA119
	add hl, de
	cp [hl]
	jr nz, Jump_1022
	inc hl
	ldh a, [hFF98]
	cp [hl]
	jr nz, Jump_1022
	ld hl, sA118
	add hl, de
	ld a, [hl]
	cp $01
	jr nz, Jump_1022
	ld a, $00
	scf
	ret
Jump_1022:
	scf
	ccf
	ret

Call_1025:
	ld a, $19

Call_1027:
	ld c, a
	xor a
	ldh [hFF97], a
	ldh [hFF98], a
	ld b, a
Jump_102e:
	ldh a, [hFF97]
	add a, [hl]
	ldh [hFF97], a
	ldh a, [hFF98]
	adc a, $00
	ldh [hFF98], a
	inc hl
	inc b
	ld a, b
	cp c
	jr nz, Jump_102e
	ret
	db $00, $00, $01, $02, $01, $01, $02, $01

Call_1048:
	ret
	db $21, $72, $c3, $fa, $71, $c3, $b6, $a7, $28, $47, $fa, $71, $c3, $5f, $fa, $72
	db $c3, $57, $1b, $7b, $ea, $71, $c3, $7a, $ea, $72, $c3, $fa, $70, $c3, $a7, $28
	db $3e, $fa, $73, $c3, $3d, $cb, $7f, $20, $23, $fa, $74, $c3, $3c, $e6, $01, $ea
	db $74, $c3, $5f, $16, $00, $cb, $27, $cb, $27, $cb, $27, $ea, $00, $41, $fa, $70
	db $c3, $cb, $27, $6f, $26, $00, $19, $11, $40, $10, $19, $7e, $ea, $73
Jump_1097:
	jp Jump_0e18
	db $fa, $74, $c3, $a7, $28, $08, $3e, $00, $ea, $74, $c3, $ea, $00, $41, $c9

Call_10a9:
	ld a, $44
	ldh [hFFF2], a

Call_10ad:
	ld a, $03
	ld de, $0008

Call_10b2:
	ret
	db $ea, $70, $c3, $fa, $81, $c3, $a7, $20, $21, $f0, $b5, $fe, $3c, $28, $1b, $fe
	db $3e, $28, $17, $7b, $ea, $71, $c3, $7a, $ea, $72, $c3, $3e, $01, $ea, $74, $c3
	db $3e, $08, $ea, $00, $41, $3e, $02, $ea, $73, $c3, $c9

Bankswitch:
	ldh [hROMBank], a
	ld [rROMB], a
	ret

Call_10e4:
	push hl
	ld a, [wC1A8]
	cp $02
	jr z, Jump_10fb
	ldh a, [hFrameCounter]
	ld hl, hFFBC
	add a, [hl]
	ld hl, rLY
	add a, [hl]
	rrca
	ldh [hFFBC], a
	pop hl
	ret
Jump_10fb:
	ldh a, [hFrameCounter]
	ldh [hFFBC], a
	pop hl
	ret

Call_1101:
	ld a, [wC28B]
	and a
	jr z, Jump_1123
	ld a, $00
	ld [wC28B], a
	ld a, $00
	ldh [hFFF2], a
	ldh [hFFF3], a
	ldh [hFFF4], a
	ld [wDE68], a
	ld a, $1f
	ld [rROMB], a
	call Call_1f_4000
	ld a, $10
	ldh [hFFB4], a
Jump_1123:
	ret

Call_1124:
	push af
	sla e
	rl d
	sla e
	rl d
	sla e
	rl d
	ld a, $12
	ld [rROMB], a
	ld hl, Data_12_4000
	add hl, de
	ld a, h
	ldh [hFF99], a
	ld a, l
	ldh [hFF9A], a
	ld a, $98
	ld b, a
	ld a, $00
	ld h, a
	ld d, a
	ld c, a
	ldh a, [hFF98]
	and $f0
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
	ld a, $00
	ld d, a
	add hl, de
	push hl
	ldh a, [hFF99]
	ld h, a
	ldh a, [hFF9A]
	ld l, a
	ld a, [hli]
	ld d, a
	ld a, [hli]
	ld e, a
	ld a, [hli]
	ldh [hFF9B], a
	ld a, [hli]
	ldh [hFF9C], a
	ld a, h
	ldh [hFF99], a
	ld a, l
	ldh [hFF9A], a
	pop hl
	call Call_11b6
	push hl
	ld a, $00
	ld h, a
	ld a, $20
	ld l, a
	add hl, bc
	ld b, h
	ld c, l
	ldh a, [hFF99]
	ld h, a
	ldh a, [hFF9A]
	ld l, a
	ld a, [hli]
	ld d, a
	ld a, [hli]
	ld e, a
	ld a, [hli]
	ldh [hFF9B], a
	ld a, [hl]
	ldh [hFF9C], a
	pop hl
	call Call_11b6
	ld a, $00
	ld [hl], a
	ld hl, wDF00
	ld a, $0e
	add a, [hl]
	ld [hl], a
	pop af
	ld [rROMB], a
	ret

Call_11b6:
	ld a, b
	ld [hli], a
	ld a, c
	ld [hli], a
	ld a, $02
	ld [hli], a
	ld a, d
	ld [hli], a
	ld a, e
	ld [hli], a
	ldh a, [hFF9B]
	ld [hli], a
	ldh a, [hFF9C]
	ld [hli], a
	ret

ReadJoypad:
	ld a, $20
	ldh [rP1], a
	ldh a, [rP1]
	ldh a, [rP1]
	cpl
	and $0f
	swap a
	ld b, a
	ld a, $10
	ldh [rP1], a
	ldh a, [rP1]
	ldh a, [rP1]
	ldh a, [rP1]
	ldh a, [rP1]
	ldh a, [rP1]
	ldh a, [rP1]
	cpl
	and $0f
	or b
	ld c, a
	ldh a, [hJoypadHeld]
	xor c
	and c
	ldh [hJoypadPressed], a
	ld a, c
	ldh [hJoypadHeld], a
	ld a, $30
	ldh [rP1], a
	ret

Call_11f9:
	ld c, $80
	ld b, $0a
	ld hl, $1207
Jump_1200:
	ld a, [hli]
	ldh [c], a
	inc c
	dec b
	jr nz, Jump_1200
	ret
	db $3e, $c0, $e0, $46, $3e, $28, $3d, $20, $fd, $c9

JumpTable:
	ld e, a
	ld d, $00
	sla e
	rl d
	pop hl
	add hl, de
	ld e, [hl]
	inc hl
	ld d, [hl]
	push de
	pop hl
	jp hl

FarJumpTable:
	ld e, a
	ld d, $00
	ld l, a
	ld h, $00
	sla e
	rl d
	add hl, de
	ld d, h
	ld e, l
	pop hl
	add hl, de
	ld e, [hl]
	inc hl
	ld d, [hl]
	inc hl
	ld a, [hl]
	ld [rROMB], a
	ldh [hROMBank], a
	push de
	pop hl
	jp hl

FarCall:
	ldh [hFarCallReturnBank], a
	pop hl
	ld e, [hl]
	inc hl
	ld d, [hl]
	inc hl
	ld a, [hl]
	ld [rROMB], a
	ldh [hROMBank], a
	inc hl
	push hl
	push de
	pop hl
	jp hl

FarRet:
	pop hl
	pop hl
	ldh a, [hFarCallReturnBank]
	ld [rROMB], a
	ldh [hROMBank], a
	jp hl

Call_1258:
	ldh a, [hROMBank]
	push af
	ld a, $ff
	ld [wDE68], a
	call UpdateSound
	call DisableLCD
	pop af
	ldh [hROMBank], a
	ld [rROMB], a
	ret

DisableLCD:
	ldh a, [rIE]
	ldh [hSavedIE], a
	res 0, a
Jump_1273:
	ldh a, [rLY]
	cp $91
	jr nz, Jump_1273
	ldh a, [rLCDC]
	and $7f
	ldh [rLCDC], a
	ldh a, [hSavedIE]
	ldh [rIE], a
	ret

ClearMemory:
	ld a, $00
	ld [hli], a
	dec bc
	ld a, c
	or b
	jr nz, ClearMemory
	ret

Call_128d:
	ld hl, $9bff
	ld bc, $0400
	ld a, $01
	ldh [rVBK], a
Jump_1297:
	xor a
	ld [hld], a
	dec bc
	ld a, b
	or c
	jr nz, Jump_1297
	ld hl, $9fff
	ld bc, $0400
Jump_12a4:
	ld a, $06
	ld [hld], a
	dec bc
	ld a, b
	or c
	jr nz, Jump_12a4
	ld hl, $9bff
	ld bc, $0400
	xor a
	ldh [rVBK], a
Jump_12b5:
	ld a, $f4
	ld [hld], a
	dec bc
	ld a, b
	or c
	jr nz, Jump_12b5
	ld hl, $9fff
	ld bc, $0400
Jump_12c3:
	ld a, $f7
	ld [hld], a
	dec bc
	ld a, b
	or c
	jr nz, Jump_12c3
	ret

Call_12cc:
	ld a, $01
	ld [rROMB], a
	ldh a, [rVBK]
	push af
	ld a, $01
	ldh [rVBK], a
	ldh a, [hFFB0]
	ldh [rHDMA1], a
	ldh a, [hFFAF]
	ldh [rHDMA2], a
	ld a, $80
	ldh [rHDMA3], a
	ld a, $00
	ldh [rHDMA4], a
	ld a, $07
	ldh [rHDMA5], a
	pop af
	ldh [rVBK], a
	ldh a, [hROMBank]
	ld [rROMB], a
	ret

Call_12f5:
	ld a, $01
	ld [rROMB], a
	ldh a, [rVBK]
	push af
	ld a, $01
	ldh [rVBK], a
	ldh a, [hFFB0]
	ldh [rHDMA1], a
	ldh a, [hFFAF]
	ldh [rHDMA2], a
	ld a, $80
	ldh [rHDMA3], a
	ld a, $00
	ldh [rHDMA4], a
	ld a, $07
	ldh [rHDMA5], a
	ld a, [wC365]
	ldh [rHDMA1], a
	ld a, [wC364]
	ldh [rHDMA2], a
	ld a, $80
	ldh [rHDMA3], a
	ld a, $80
	ldh [rHDMA4], a
	ld a, $07
	ldh [rHDMA5], a
	pop af
	ldh [rVBK], a
	ldh a, [hROMBank]
	ld [rROMB], a
	ret

Call_1334:
	ld hl, wC376
	ld a, [hl]
	and a
	jr z, Jump_1367
	ld [hl], $00
	ld a, $0f
	ld [rROMB], a
	ldh a, [rVBK]
	push af
	ld a, $01
	ldh [rVBK], a
	ld a, [wC378]
	ldh [rHDMA1], a
	ld a, [wC377]
	ldh [rHDMA2], a
	ld a, $88
	ldh [rHDMA3], a
	ld a, $00
	ldh [rHDMA4], a
	ld a, $03
	ldh [rHDMA5], a
	pop af
	ldh [rVBK], a
	ldh a, [hROMBank]
	ld [rROMB], a
Jump_1367:
	ret

Call_1368:
	ld hl, wC379
	ld a, [hl]
	and a
	jr z, Jump_1399
	ld [hl], $00
	ld a, $0f
	ld [rROMB], a
	ldh a, [rVBK]
	push af
	xor a
	ldh [rVBK], a
	ld a, [wC37B]
	ldh [rHDMA1], a
	ld a, [wC37A]
	ldh [rHDMA2], a
	ld a, $93
	ldh [rHDMA3], a
	ld a, $80
	ldh [rHDMA4], a
	xor a
	ldh [rHDMA5], a
	pop af
	ldh [rVBK], a
	ldh a, [hROMBank]
	ld [rROMB], a
Jump_1399:
	ld hl, wC37D
	ld a, [hl]
	and a
	jr z, Jump_13ca
	ld [hl], $00
	ld a, $0f
	ld [rROMB], a
	ldh a, [rVBK]
	push af
	xor a
	ldh [rVBK], a
	ld a, [wC37F]
	ldh [rHDMA1], a
	ld a, [wC37E]
	ldh [rHDMA2], a
	ld a, $93
	ldh [rHDMA3], a
	ld a, $f0
	ldh [rHDMA4], a
	xor a
	ldh [rHDMA5], a
	pop af
	ldh [rVBK], a
	ldh a, [hROMBank]
	ld [rROMB], a
Jump_13ca:
	ret

Call_13cb:
	ld hl, wC376
	ld a, [hl]
	and a
	jr z, Jump_13fe
	ld [hl], $00
	ld a, $0f
	ld [rROMB], a
	ldh a, [rVBK]
	push af
	ld a, $01
	ldh [rVBK], a
	ld a, [wC378]
	ldh [rHDMA1], a
	ld a, [wC377]
	ldh [rHDMA2], a
	ld a, $88
	ldh [rHDMA3], a
	ld a, $00
	ldh [rHDMA4], a
	ld a, $0b
	ldh [rHDMA5], a
	pop af
	ldh [rVBK], a
	ldh a, [hROMBank]
	ld [rROMB], a
Jump_13fe:
	ld hl, wC388
	ld a, [hl]
	and a
	jr z, Jump_1431
	ld [hl], $00
	ld a, $0f
	ld [rROMB], a
	ldh a, [rVBK]
	push af
	ld a, $01
	ldh [rVBK], a
	ld a, [wC387]
	ldh [rHDMA1], a
	ld a, [wC386]
	ldh [rHDMA2], a
	ld a, $88
	ldh [rHDMA3], a
	ld a, $c0
	ldh [rHDMA4], a
	ld a, $03
	ldh [rHDMA5], a
	pop af
	ldh [rVBK], a
	ldh a, [hROMBank]
	ld [rROMB], a
Jump_1431:
	ret

Call_1432:
	push af
	ld a, [wC415]
	ld [rROMB], a
	call Call_1441
	pop af
	ld [rROMB], a
	ret

Call_1441:
	ld a, [hli]
	ld [de], a
	inc de
	dec bc
	ld a, b
	or c
	jr nz, Call_1441
	ret
	db $01, $df, $00, $47, $46, $09, $da, $55, $09, $b2, $4a, $04, $ea, $46, $11, $0a
	db $47, $11, $1d, $47, $11, $53, $47, $11, $32, $47, $11, $e5, $46, $11, $00, $40
	db $11, $79, $4a, $06, $e4, $50, $11, $62, $51, $11, $e0, $51, $11, $23, $51, $11
	db $a1, $51, $11, $0f, $52, $11

Call_1480:
	push af
	call Call_14aa
	pop af
	call Bankswitch
	ret
Jump_1489:
	inc de
	ld h, a
	ld a, [de]
	ld l, a
	inc de
	ld a, [de]
	inc de
	call Call_14cd
	ld a, [de]
	cp $00
	jr nz, Jump_1489
	ld a, [wC171]
	and a
	jr nz, Jump_14a5
	xor a
	ld [wDF00], a
	ld [wDF01], a
Jump_14a5:
	xor a
	ld [wC171], a
	ret

Call_14aa:
	ld hl, $144a
	ld d, $00
	ld a, [wC171]
	ld e, a
	sla a
	add a, e
	ld e, a
	add hl, de
	ld e, [hl]
	inc hl
	ld d, [hl]
	inc hl
	ld a, [hl]
	ld [rROMB], a
	ld a, [de]
	cp $00
	jr nz, Jump_1489
	xor a
	ld [wDF00], a
	ld [wDF01], a
	ret

Call_14cd:
	push af
	and $3f
	ld b, a
	pop af
	rlca
	rlca
	and $03
	jr z, Jump_14e0
	dec a
	jr z, Jump_14fe
	dec a
	jr z, Jump_1522
	jr Jump_1539
Jump_14e0:
	ld a, $01
	ldh [rVBK], a
	ld a, [de]
	ld [hl], a
	inc de
	xor a
	ldh [rVBK], a
	ld a, [de]
	ld [hli], a
	ld a, l
	and $1f
	jr nz, Jump_14f9
	ld a, l
	sub $20
	ld l, a
	ld a, h
	sbc a, $00
	ld h, a
Jump_14f9:
	inc de
	dec b
	jr nz, Jump_14e0
	ret
Jump_14fe:
	ld a, [de]
	ldh [hFF97], a
	inc de
	ld a, [de]
	ld c, a
	inc de
Jump_1505:
	ld a, $01
	ldh [rVBK], a
	ldh a, [hFF97]
	ld [hl], a
	xor a
	ldh [rVBK], a
	ld a, c
	ld [hli], a
	ld a, l
	and $1f
	jr nz, Jump_151e
	ld a, l
	sub $20
	ld l, a
	ld a, h
	sbc a, $00
	ld h, a
Jump_151e:
	dec b
	jr nz, Jump_1505
	ret
Jump_1522:
	ld a, $01
	ldh [rVBK], a
	ld a, [de]
	ld [hl], a
	inc de
	xor a
	ldh [rVBK], a
	ld a, [de]
	ld [hl], a
	inc de
	ld a, b
	ld bc, $0020
	add hl, bc
	ld b, a
	dec b
	jr nz, Jump_1522
	ret
Jump_1539:
	ld a, [de]
	ldh [hFF97], a
	inc de
	ld a, [de]
	ldh [hFF98], a
	inc de
Jump_1541:
	ld a, $01
	ldh [rVBK], a
	ldh a, [hFF97]
	ld [hl], a
	xor a
	ldh [rVBK], a
	ldh a, [hFF98]
	ld [hl], a
	ld a, b
	ld bc, $0020
	add hl, bc
	ld b, a
	dec b
	jr nz, Jump_1541
	ret

Call_1558:
	ld a, $07
	ld [rROMB], a
	call Call_07_58b4
	jr c, Jump_1565
	call Call_07_5997
Jump_1565:
	ldh a, [hROMBank]
	ld [rROMB], a
	ret

Call_156b:
	ld bc, wD480
	jr Jump_1573

Call_1570:
	ld bc, wD000
Jump_1573:
	push af
	ld a, [wC415]
	ld [rROMB], a
	ld d, $24
Jump_157c:
	ld a, [hli]
	ld [bc], a
	inc bc
	ld a, c
	and $1f
	cp $14
	jr nz, Jump_157c
Jump_1586:
	xor a
	ld [bc], a
	inc bc
	ld a, c
	and $1f
	jr nz, Jump_1586
	dec d
	jr nz, Jump_157c
	pop af
	ld [rROMB], a
	ret

Call_1596:
	push af
	ld a, [wC415]
	ld [rROMB], a
	ld c, $04
Jump_159f:
	ld b, $12
Jump_15a1:
	ld a, [de]
	ld [hli], a
	inc de
	dec b
	jr nz, Jump_15a1
	ld a, l
	add a, $0e
	ld l, a
	ld a, h
	adc a, $00
	ld h, a
	dec c
	jr nz, Jump_159f
	pop af
	ld [rROMB], a
	ret
	db $f5, $fa, $15, $c4, $ea, $00, $21, $3e, $0a, $e0, $9a, $d5, $1a, $22, $7b, $c6
	db $68, $5f, $7a, $ce, $01, $57, $1a, $02, $03, $d1, $13, $f0, $9a, $3d, $e0, $9a
	db $20, $e9, $7b, $c6, $0a, $5f, $7a, $ce, $00, $57, $7d, $c6, $16, $6f, $7c, $ce
	db $00, $67, $79, $c6, $16, $4f, $78, $ce, $00, $47, $f0, $99, $3d, $e0, $99, $20
	db $c6, $f1, $ea, $00, $21, $c9

Call_15fd:
	push af
	ld a, $15
	ldh [hROMBank], a
	ld [rROMB], a
	call Call_15_76f9
	pop af
	ldh [hROMBank], a
	ld [rROMB], a
	ret

Call_160f:
	push af
	ld a, $15
	ld [rROMB], a
	call Call_15_7a3b
	pop af
	ld [rROMB], a
	ret
Jump_161d:
	ld a, $0a
	ldh [hROMBank], a
	ld [rROMB], a
	jp Jump_0a_5cc4
	db $85, $99, $c5, $99, $e8, $99

Call_162d:
	ldh a, [hFFA6]
	and a
	ret z
	ldh a, [hFF98]
	ld l, a
	ldh a, [hFF97]
	cp l
	jr z, Jump_165b
	ld bc, $1627
	ld h, $00
	sla l
	add hl, bc
	ld d, h
	ld e, l
	ld a, [de]
	inc de
	ld l, a
	ld a, [de]
	ld h, a
	ld [hl], $ff
	ld h, $00
	ldh a, [hFF97]
	sla a
	ld l, a
	add hl, bc
	ld d, h
	ld e, l
	ld a, [de]
	inc de
	ld l, a
	ld a, [de]
	ld h, a
	ld [hl], $24
Jump_165b:
	ldh a, [hFF99]
	and a
	jr nz, Jump_1661
	ret
Jump_1661:
	ld hl, $99ec
	ld a, [wC3F1]
	and $03
	inc a
	ld [hl], a
	dec hl
	dec hl
	ld a, [wC3F1]
	srl a
	srl a
	inc a
	ld [hl], a
	ret

Call_1677:
	xor a
	ldh [rSCX], a
	ld a, [wC3F2]
	ldh [rSCY], a
	ld a, [wC3F4]
	and a
	ret nz
	ld a, $01
	ldh [rVBK], a
	ld a, [wC3F6]
	ld l, a
	ld a, [wC3F7]
	ld h, a
	push hl
	ld de, $0600
	add hl, de
	ld a, [wC3F9]
	ld e, a
	ld a, [wC3FA]
	ld d, a
	ld bc, $0020
	ld a, [wC3F8]
	ld [wC415], a
	ld a, $00
	push bc
	push de
	call Call_1432
	pop de
	pop bc
	pop hl
	xor a
	ldh [rVBK], a
	ld a, [wC3F8]
	ld [wC415], a
	ld a, $00
	call Call_1432
	ld a, $08
	ld [wC3F4], a
	ret

Call_16c4:
	ld b, a
	ld a, [wCDE2]
	bit 4, a
	jp nz, Jump_1736
	ld a, [wCDF3]
	bit 7, a
	jr z, Jump_16d8
	push de
	ld de, wCDE3
Jump_16d8:
	ld a, d
	ldh [hFF97], a
	ld a, e
	ldh [hFF98], a
	ld a, b
	call Call_1771
	ldh [rSVBK], a
	ld c, $10
	ld a, [wCDE2]
	and $60
	ld b, a
	jr nz, Jump_16f7
Jump_16ee:
	ld a, [hli]
	ld [de], a
	inc de
	dec c
	jr nz, Jump_16ee
	jp Jump_1721
Jump_16f7:
	ld a, [hli]
	bit 6, b
	jr z, Jump_1718
	push hl
	push af
	ld a, c
	dec a
	xor $01
	ld l, a
	ldh a, [hFF98]
	add a, l
	ld l, a
	ldh a, [hFF97]
	adc a, $00
	ld h, a
	pop af
	bit 5, b
	jr z, Jump_1714
	call Call_173f
Jump_1714:
	ld [hl], a
	pop hl
	jr Jump_171c
Jump_1718:
	call Call_173f
	ld [de], a
Jump_171c:
	inc de
	dec c
	jp nz, Jump_16f7
Jump_1721:
	ld a, [wCDF3]
	bit 7, a
	jr z, Jump_172c
	pop de
	call Call_1756
Jump_172c:
	ld a, $01
	ldh [rSVBK], a
	ld a, $15
	ld [rROMB], a
	ret
Jump_1736:
	ld c, $10
	xor a
Jump_1739:
	ld [de], a
	inc de
	dec c
	jr nz, Jump_1739
	ret

Call_173f:
	cp $00
	ret z
	cp $66
	ret z
	cp $99
	ret z
	cp $ff
	ret z
	push bc
	ld b, a
	ld a, $01
Jump_174f:
	srl b
	rla
	jr nc, Jump_174f
	pop bc
	ret

Call_1756:
	ld b, $08
Jump_1758:
	ld hl, wCDE3
	ld c, $80
Jump_175d:
	sla [hl]
	rra
	inc hl
	sla [hl]
	rr c
	inc hl
	jr nc, Jump_175d
	ld [de], a
	inc de
	ld a, c
	ld [de], a
	inc de
	dec b
	jr nz, Jump_1758
	ret

Call_1771:
	push de
	ld h, $00
	ld l, a
	ld c, $04
	call Call_1802
	ld hl, wD000
	add hl, de
	pop de
	ld a, [wD915]
	ret

Call_1783:
	ld a, [wCDF3]
	ld c, $06
	ld hl, $0000
	bit 7, a
	jr z, Jump_1794
	ld c, $01
	ld hl, $0220
Jump_1794:
	push hl
	ld a, [wCDE0]
	ld h, $00
	ld l, a
	call Call_1802
	pop hl
	add hl, de
	ld a, [wD914]
	ld d, a
	ld a, [wD913]
	ld e, a
	add hl, de
	ret

Call_17aa:
	ld a, [wCDF3]
	bit 7, a
	jr z, Jump_17c8
	ld a, c
	cp $28
	jr z, Jump_17c2
	cp $15
	jr z, Jump_17c2
	cp $14
	jr z, Jump_17c2
	cp $01
	jr nz, Jump_17c8
Jump_17c2:
	ld a, $10
	ld [wCDE2], a
	ret
Jump_17c8:
	push bc
	push de
	push hl
	ld d, c
	ld bc, $0240
	add hl, bc
	ld a, [hl]
	ld [wCDE2], a
	pop hl
	ld a, [wCDF3]
	bit 7, a
	jp nz, Jump_17ed
	ld a, [hli]
	ld b, a
	ld a, d
	dec a
	cp $14
	jr nz, Jump_17e9
	ld de, $000c
	add hl, de
Jump_17e9:
	ld a, b
	pop de
	pop bc
	ret
Jump_17ed:
	ld a, [hl]
	ld bc, hFFE0
	add hl, bc
	ld b, a
	ld a, d
	dec a
	cp $15
	jr nz, Jump_17fe
	ld de, $0240
	add hl, de
	inc hl
Jump_17fe:
	ld a, b
	pop de
	pop bc
	ret

Call_1802:
	push af
	push bc
	ld a, h
Jump_1805:
	sla a
	sla l
	adc a, $00
	dec c
	jr nz, Jump_1805
	ld d, a
	ld e, l
	pop bc
	pop af
	ret

Call_1813:
	push af
	ld a, $15
	ld [rROMB], a
	call Call_15_631a
	pop af
	ld [rROMB], a
	ret
	db $28, $70, $60, $80, $30, $50, $40, $90, $60, $70, $38, $80, $60, $50, $40, $90

Call_1831:
	xor a
	ld [wC26B], a
	ld [wC1F5], a
	ld [wC1F6], a
	ld [wD2F4], a
	ld hl, $1829
	ld a, [wC1A8]
	cp $07
	jr z, Jump_187f
	cp $02
	jr z, Jump_187f
	ld a, $02
	ld [rROMB], a
	ld bc, $0000
Jump_1854:
	ld hl, wD00F
	add hl, bc
	ld a, [hl]
	cp $58
	jr c, Jump_1876
	cp $65
	jr nc, Jump_1876
	call Call_02_741e
	jr nc, Jump_1876
	cp $01
	jr nz, Jump_1876
	ld a, [wC27D]
	ldh [hFFBA], a
	ld a, [wC27E]
	ldh [hFFBB], a
	jr Jump_187c
Jump_1876:
	inc c
	ld a, c
	cp $0f
	jr nz, Jump_1854
Jump_187c:
	ld hl, $1821
Jump_187f:
	ldh a, [hFrameCounter]
	and $07
	ld e, a
	ld d, $00
	add hl, de
	ld a, [hl]
	ldh [hFFC1], a
	ld a, d
	ld [wC414], a
Jump_188e:
	ld a, [wC414]
	ld c, a
	ld b, $00
	ld hl, wD000
	add hl, bc
	ld a, [hl]
	and a
	jp z, Jump_18a0
	call Call_18b0
Jump_18a0:
	ld a, [wC414]
	inc a
	ld [wC414], a
	cp $0f
	jp nz, Jump_188e
	call Call_25fd
	ret

Call_18b0:
	ld hl, wD000
	add hl, bc
	ld a, [hl]
	dec a
	rst $00
JumpTable_18b7:
	dw Jump_18c6
	dw Jump_191a
	dw Jump_19de
	db $02, $03, $31, $26, $27, $28, $29, $2a, $2b
Jump_18c6:
	ld hl, wD000
	add hl, bc
	inc [hl]
	ld a, [wC283]
	and a
	jr z, Jump_18f0
	ld de, $0000
Jump_18d4:
	ld hl, $18bd
	add hl, de
	push hl
	ld hl, wD00F
	add hl, bc
	ld a, [hl]
	pop hl
	cp [hl]
	jr nz, Jump_18ea
	ld hl, wD10E
	add hl, bc
	ld [hl], $80
	jr Jump_18f0
Jump_18ea:
	inc e
	ld a, e
	cp $09
	jr nz, Jump_18d4
Jump_18f0:
	ld a, $06
	ld [rROMB], a
	ld hl, wD00F
	add hl, bc
	ld e, [hl]
	dec e
	ld d, $00
	ld hl, Data_06_6336
Jump_1900:
	push hl
	ld l, e
	ld h, $00
	sla e
	rl d
	add hl, de
	ld d, h
	ld e, l
	pop hl
	add hl, de
	ld e, [hl]
	inc hl
	ld d, [hl]
Jump_1910:
	inc hl
	ld a, [hl]
	ld [rROMB], a
	ldh [hROMBank], a
	push de
	pop hl
	jp hl
Jump_191a:
	ld a, $06
	ld [rROMB], a
	ld hl, wD00F
	add hl, bc
	ld e, [hl]
	dec e
	ld d, $00
	ld hl, Data_06_6462
	jr Jump_1900

Call_192c:
	ld hl, wD2B2
	add hl, bc
	ld a, [hl]
	and $0f
	cp $00
	jr z, Jump_1964
	push de
	dec a
	sla a
	sla a
	add a, $03
	ld e, a
	ld d, $00
	ld hl, $2f1e
	add hl, de
	ld a, [hl]
	cp $00
	jr z, Jump_1963
	dec a
	ldh [hFF9B], a
	sla a
	ld e, a
	ld hl, $2f4b
	add hl, de
	ld a, [hli]
	ldh [hFF97], a
	ld a, [hl]
	ldh [hFF98], a
	push bc
	call Call_2e30
	call Call_2ed7
	pop bc
Jump_1963:
	pop de
Jump_1964:
	ret

Call_1965:
	ld a, $45
	ldh [hFFF2], a
	push de
	ld de, $0008
	ld a, $03
	call Call_10b2
	pop de
	ld hl, wD2B2
	add hl, bc
	ld a, [hl]
	and $0f
	cp $00
	jr z, Jump_19a5
	push de
	dec a
	ld e, a
	ld d, $00
	ld hl, $2f42
	add hl, de
	ld a, [hl]
	cp $00
	jr z, Jump_19a4
	dec a
	ldh [hFF9B], a
	sla a
	ld e, a
	ld hl, $2f4b
	add hl, de
	ld a, [hli]
	ldh [hFF97], a
	ld a, [hl]
	ldh [hFF98], a
	push bc
	call Call_2e30
	call Call_2ed7
	pop bc
Jump_19a4:
	pop de
Jump_19a5:
	ld a, $12
	ldh [hFF97], a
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
	jr nz, Call_19c1
	ld a, $ee
	ldh [hFF97], a

Call_19c1:
	ldh a, [hFF97]
	ld hl, wD05A
	add hl, bc
	ld [hl], a
	ld hl, wD069
	add hl, bc
	ld [hl], $cc
	ld hl, wD000
	add hl, bc
	ld [hl], $03
	ld hl, wD1A4
	add hl, bc
	ld [hl], $01
	ret
	db $04, $01, $02
Jump_19de:
	ld de, $0000
	ld hl, wD00F
	add hl, bc
	ld a, [hl]
	cp $2c
	jr z, Jump_19f9
	cp $23
	jr z, Jump_19f8
	cp $05
	jr c, Jump_19fa
	cp $09
	jr nc, Jump_19fa
	jr Jump_19f9
Jump_19f8:
	inc e
Jump_19f9:
	inc e
Jump_19fa:
	ld hl, $19db
	add hl, de
	ld a, [hl]
	ld hl, wD069
	add hl, bc
	add a, [hl]
	bit 7, a
	jr nz, Jump_1a0f
	cp $40
	jp c, Jump_1a0f
	ld a, $40
Jump_1a0f:
	ld [hl], a
	call Call_1a3d
	call Call_1a79
	ld a, $e0
	call Call_29da
	ld a, $05
	call Bankswitch
	ld hl, wD00F
	add hl, bc
	ld a, [hl]
	sla a
	ld e, a
	ld d, $00
	ld hl, Data_05_6727
	add hl, de
	ld a, [hli]
	ld e, a
	ld a, [hl]
	ld d, a
	ld l, e
	ld h, d
	call Call_27bd
	ld a, $00
	call Bankswitch
	ret

Call_1a3d:
	ld hl, wD05A
	add hl, bc
	ld a, [hl]
	and a
	jp z, Jump_1a78
	ld a, [hl]
	push af
	ld hl, wD078
	add hl, bc
	pop af
	ld e, a
	swap a
	and $f0
	add a, [hl]
	ld [hl], a
	push af
	ld d, $00
	ld a, e
	swap a
	and $0f
	bit 3, a
	jp z, Jump_1a64
	or $f0
	dec d
Jump_1a64:
	ldh [hFF97], a
	ld hl, wD01E
	add hl, bc
	pop af
	ldh a, [hFF97]
	adc a, [hl]
	ld [hl], a
	push af
	ld hl, wD02D
	add hl, bc
	pop af
	ld a, [hl]
	adc a, d
	ld [hl], a
Jump_1a78:
	ret

Call_1a79:
	ld hl, wD069
	add hl, bc
	ld a, [hl]
	and a
	jp z, Jump_1ab2
	ld a, [hl]
	ld hl, wD087
	add hl, bc
	ld e, a
	swap a
	and $f0
	add a, [hl]
	ld [hl], a
	push af
	ld d, $00
	ld a, e
	swap a
	and $0f
	bit 3, a
	jp z, Jump_1a9e
	or $f0
	dec d
Jump_1a9e:
	ldh [hFF97], a
	ld hl, wD03C
	add hl, bc
	pop af
	ldh a, [hFF97]
	adc a, [hl]
	ld [hl], a
	push af
	ld hl, wD04B
	add hl, bc
	pop af
	ld a, [hl]
	adc a, d
	ld [hl], a
Jump_1ab2:
	ret
	db $01, $01, $01, $00, $01, $01, $01, $01, $01, $00, $00, $00, $00, $00, $00, $00
	db $00, $00, $00, $00, $00, $00, $00, $00, $01, $00, $00, $00, $00, $00, $00, $00
	db $01, $01, $01, $01, $01, $01, $01, $00, $01, $01, $01, $01, $01, $01, $01, $01
	db $00, $00, $01, $01, $01, $00, $01, $00, $00, $01, $00, $00, $00, $01, $00, $00
	db $01, $01, $00, $01, $00, $00, $01, $01, $00, $00, $00, $00, $00, $00, $01, $01
	db $01, $01, $00, $00, $00, $01
	ds 25, $00
	db $01, $00, $00, $00, $00, $00, $00, $01, $01, $01, $01, $01, $01, $02, $03, $01
	db $00, $01, $01, $00, $01, $01, $00, $01, $01, $01, $01, $01, $00, $01, $01, $01
	db $00, $00, $00, $00, $00, $00, $01, $01, $01, $01, $01, $01
	ds 103, $00
	db $07, $09, $04, $0c, $04, $04, $06, $0a, $08, $18, $08, $08, $00, $00, $10, $10
	db $10, $10, $08, $08, $18, $18, $20, $20, $10, $10

Call_1bcf:
	push bc
	ld hl, wD1EF
	add hl, bc
	ld a, [hl]
	ldh [hFFA6], a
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
	ld hl, wD276
	add hl, bc
	ld a, [hl]
	ldh [hFF9A], a
	ld a, $00
	ldh [hFFA5], a
	ld e, a
	ld d, a
	inc a
	ldh [hFF9F], a
Jump_1bfc:
	ld b, $00
	ldh a, [hFF9A]
	ld c, a
	sla c
	ld hl, $1bb3
	add hl, bc
Jump_1c07:
	add hl, de
	ldh a, [hFF97]
	add a, [hl]
	push af
	and $f0
	swap a
	ldh [hFF9B], a
	ld hl, wD2C1
	add hl, de
	ld [hl], a
	ld hl, hFF98
	pop af
	ld a, $00
	adc a, [hl]
	ldh [hFF9C], a
	ld hl, $1bc1
	add hl, bc
	add hl, de
	ldh a, [hFF99]
	add a, [hl]
	push de
	call Call_1cc0
	pop de
	ld hl, hFF9F
Jump_1c30:
	sla [hl]
	inc e
	ld a, e
	cp $02
	jp nz, Jump_1bfc
	pop bc
	ld hl, wD1EF
	add hl, bc
	ld [hl], $00
	ldh a, [hFFA5]
	and $03
	jr z, Jump_1c70
	inc [hl]
	ldh a, [hFFA6]
	and a
	jr z, Jump_1c4d
	inc [hl]
Jump_1c4d:
	ld hl, wD03C
	add hl, bc
	ld a, [wD2C9]
	and $0f
	xor $ff
	inc a
	add a, [hl]
	ld [hl], a
	ld hl, wD000
	add hl, bc
	ld a, [hl]
	cp $03
	jr z, Jump_1c70
	ld a, $00
	ld hl, wD069
	add hl, bc
	ld [hl], a
	ld hl, wD087
	add hl, bc
	ld [hl], a
Jump_1c70:
	ret

Call_1c71:
	push bc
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
	ld de, $0000
	ld a, $00
	ldh [hFFA5], a
	inc a
	ldh [hFF9F], a
	ld hl, hFFA3
	ldh a, [hFF97]
	add a, [hl]
	ld hl, wD2C1
	ld [hl], a
	push af
	and $f0
	swap a
	ldh [hFF9B], a
	ld hl, hFF98
	pop af
	ld a, $00
	adc a, [hl]
	ldh [hFF9C], a
	ld hl, hFFA4
	ldh a, [hFF99]
	add a, [hl]
	call Call_1cc0
	pop bc
	ldh a, [hFFA5]
	and a
	jp z, Jump_1cbd
	scf
	ret
Jump_1cbd:
	scf
	ccf
	ret

Call_1cc0:
	push af
	ld hl, wD2C9
	add hl, de
	ld [hl], a
	pop af
	and $f0
	ld c, a
	ld b, $00
	ldh a, [hFF9C]
	cp $10
	jr c, Jump_1cd6
	ld a, $07
	jr Jump_1cd8
Jump_1cd6:
	ld a, $06
Jump_1cd8:
	ldh [rSVBK], a
	ld hl, wD000
	add hl, bc
	ldh a, [hFF9B]
	ld c, a
	ld b, $00
	add hl, bc
	ldh a, [hFF9C]
	and $0f
	ld b, a
	ld c, $00
	add hl, bc
	ld c, [hl]
	ld b, $00
	ld hl, $1ab3
	add hl, bc
	ld a, [hl]
	push af
	ld a, $00
	ldh [rSVBK], a
	pop af
	rst $00
JumpTable_1cfb:
	dw Jump_1d0a
	dw Jump_1d03
	dw Jump_1d0b
	dw Jump_1d12
Jump_1d03:
	ld hl, hFFA5
	ldh a, [hFF9F]
	or [hl]
	ld [hl], a
Jump_1d0a:
	ret
Jump_1d0b:
	ld a, [wC375]
	and a
	jr nz, Jump_1d03
	ret
Jump_1d12:
	ld a, [wC375]
	and a
	jr z, Jump_1d03
	ret
	db $1a, $14, $06, $0c, $14, $08, $00, $80

Call_1d21:
	ld a, [wC1A8]
	cp $02
	jr nz, Call_1d55
	ld a, [wDA6A]
	xor $01
	ld [wD2F5], a
	ld e, a
	ld d, $00
	ld hl, $1d1f
	add hl, de
	ld e, [hl]
	call Call_1f75
	call Call_1d55
	jr c, Jump_1d54
	ld a, [wDA6A]
	ld [wD2F5], a
	ld e, a
	ld d, $00
	ld hl, $1d1f
	add hl, de
	ld e, [hl]
	call Call_1f75
	call Call_1d55
Jump_1d54:
	ret

Call_1d55:
	ld hl, wD20D
	add hl, bc
	ld a, [hl]
	and a
	jr z, Jump_1d61
	dec [hl]
	jp Jump_1f72
Jump_1d61:
	ld a, [wC1C1]
	cp $11
	jp z, Jump_1f72
	ld a, [wC1D5]
	and a
	jr z, Jump_1d83
	ld hl, wD00F
	add hl, bc
	ld a, [hl]
	cp $0c
	jr z, Jump_1d83
	cp $3f
	jr z, Jump_1d83
	ldh a, [hFFAC]
	sla a
	jp c, Jump_1f72
Jump_1d83:
	ld hl, wD285
	add hl, bc
	ld a, [hl]
	sla a
	sla a
	ld e, a
	ld d, $00
	ld hl, $2f63
	add hl, de
	ld a, [hli]
	ldh [hFF97], a
	ld a, [hli]
	ldh [hFF99], a
	ld a, [hli]
	ldh [hFF98], a
	ld a, [hl]
	ldh [hFF9A], a

Call_1d9f:
	ld a, [wC1C2]
	cp $0b
	jr nz, Jump_1dab
	ld de, $0000
	jr Jump_1db1
Jump_1dab:
	ld a, [wC1C5]
	ld e, a
	ld d, $00
Jump_1db1:
	ldh a, [hFFA9]
	ld hl, $1d19
	add hl, de
	add a, [hl]
	ld [wC23B], a
	ldh a, [hFFAA]
	adc a, $00
	ld [wC23C], a
	ld hl, $1d1b
	add hl, de
	ld a, [hl]
	ld [wC23D], a
	ld hl, wD02D
	add hl, bc
	ld a, [hl]
	ld e, a
	ldh a, [hFF97]
	ld hl, wD01E
	add hl, bc
	add a, [hl]
	ld [wD2D4], a
	ld a, $00
	adc a, e
	ld [wD2D5], a
	ld hl, wD04B
	add hl, bc
	ld a, [hl]
	ld e, a
	ld hl, wD03C
	add hl, bc
	ld a, [hl]
	ld hl, hFF98
	add a, [hl]
	ld [wD2D6], a
	ld a, $00
	adc a, e
	ld [wD2D7], a
	ld a, [wC23B]
	ld hl, wD2D6
	sub [hl]
	ldh [hFF9F], a
	ld hl, wD2D7
	ld a, [wC23C]
	sbc a, [hl]
	bit 7, a
	jr z, Jump_1e18
	cpl
	ld e, a
	ldh a, [hFF9F]
	cpl
	add a, $01
	ldh [hFF9F], a
	ld a, e
	adc a, $00
Jump_1e18:
	and a
	jp nz, Jump_1f72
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
	jr z, Jump_1e46
	cpl
	ld e, a
	ldh a, [hFFA0]
	cpl
	add a, $01
	ldh [hFFA0], a
	ld a, e
	adc a, $00
Jump_1e46:
	and a
	jp nz, Jump_1f72
	ld hl, wC23D
	ldh a, [hFF9A]
	add a, [hl]
	ld hl, hFF9F
	cp [hl]
	jp c, Jump_1f72
	ldh a, [hFF99]
	add a, $06
	ld hl, hFFA0
	cp [hl]
	jp c, Jump_1f72
	ld hl, wD00F
	add hl, bc
	ld a, [hl]
	cp $26
	jr z, Jump_1e9a
	cp $27
	jr z, Jump_1e9a
	cp $28
	jr z, Jump_1e9a
	cp $29
	jr z, Jump_1e9a
	cp $2a
	jr z, Jump_1ea0
	cp $2b
	jr z, Jump_1ea0
	cp $44
	jr z, Jump_1ea0
	cp $25
	jr z, Jump_1e9a
	cp $23
	jr z, Jump_1e9a
	cp $0d
	jr z, Jump_1e9a
	cp $2c
	jr z, Jump_1ea0
	ldh a, [hFFAC]
	bit 7, a
	jp nz, Jump_1f6d
Jump_1e9a:
	ld a, [wC1D8]
	and a
	jr nz, Jump_1f0b
Jump_1ea0:
	ldh a, [hFFA9]
	add a, $20
	ld [wD2EE], a
	ldh a, [hFFAA]
	adc a, $00
	ld [wD2EF], a
	ld a, [wD2D6]
	ld [wD2F0], a
	ld a, [wD2D7]
	ld [wD2F1], a
	ld hl, wD00F
	add hl, bc
	ld a, [hl]
	cp $26
	jr z, Jump_1ed7
	cp $27
	jr z, Jump_1ed7
	cp $28
	jr z, Jump_1ed7
	cp $29
	jr z, Jump_1ed7
	cp $2a
	jr z, Jump_1ed7
	cp $2b
	jr nz, Jump_1ee7
Jump_1ed7:
	ld a, [wD2D6]
	add a, $03
	ld [wD2F0], a
	ld a, [wD2D7]
	adc a, $00
	ld [wD2F1], a
Jump_1ee7:
	ld de, $0001
	ld hl, wD2F0
	ld a, [wD2EE]
	sub [hl]
	ld hl, wD2F1
	ld a, [wD2EF]
	sbc a, [hl]
	bit 7, a
	jr nz, Jump_1f6f
	ld hl, wD00F
	add hl, bc
	ld a, [hl]
	cp $04
	jr nz, Jump_1f0b
	ldh a, [hFFAC]
	bit 7, a
	jr z, Jump_1f6f
Jump_1f0b:
	ld hl, hFF9A
	ld a, [wD2D6]
	add a, [hl]
	ld [wD2EC], a
	ld a, [wD2D7]
	adc a, $00
	ld [wD2ED], a
	ld a, [wC1DD]
	and a
	jr z, Jump_1f28
	ld de, $0000
	jr Jump_1f2e
Jump_1f28:
	ld a, [wC1C5]
	ld e, a
	ld d, $00
Jump_1f2e:
	ldh a, [hFFA9]
	ld hl, $1d1d
	add hl, de
	add a, [hl]
	ld [wD2EE], a
	ldh a, [hFFAA]
	adc a, $00
	ld [wD2EF], a
	ld hl, wD2EC
	ld a, [wD2EE]
	sub [hl]
	ldh [hFF97], a
	ld hl, wD2ED
	ld a, [wD2EF]
	sbc a, [hl]
	bit 7, a
	jr z, Jump_1f59
	ldh a, [hFF97]
	cpl
	inc a
	ldh [hFF97], a
Jump_1f59:
	ldh a, [hFFAC]
	bit 7, a
	jr z, Jump_1f68
	ld de, $0002
	ldh a, [hFF97]
	cp $06
	jr c, Jump_1f6f
Jump_1f68:
	ld de, $0000
	jr Jump_1f6f
Jump_1f6d:
	ld e, $00
Jump_1f6f:
	ld a, e
	scf
	ret
Jump_1f72:
	scf
	ccf
	ret

Call_1f75:
	ld hl, wC501
	add hl, de
	ld a, [hl]
	ldh [hFFA7], a
	ld hl, wC502
	add hl, de
	ld a, [hl]
	ldh [hFFA8], a
	ld hl, wC503
	add hl, de
	ld a, [hl]
	ldh [hFFA9], a
	ld hl, wC504
	add hl, de
	ld a, [hl]
	ldh [hFFAA], a
	ld hl, wC509
	add hl, de
	ld a, [hl]
	ld [wC1C1], a
	ld hl, wC50D
	add hl, de
	ld a, [hl]
	ld [wC1C5], a
	ld hl, wC525
	add hl, de
	ld a, [hl]
	ld [wC1DD], a
	ld hl, wC520
	add hl, de
	ld a, [hl]
	ld [wC1D8], a
	ld hl, wC506
	add hl, de
	ld a, [hl]
	ldh [hFFAC], a
	ld hl, wC51D
	add hl, de
	ld a, [hl]
	ld [wC1D5], a
	ld hl, wC50A
	add hl, de
	ld a, [hl]
	ld [wC1C2], a
	ret

Call_1fc9:
	ld hl, wD20D
	add hl, bc
	ld a, [hl]
	and a
	jr z, Jump_1fd5
	dec [hl]
	jp Jump_2186
Jump_1fd5:
	ld a, [wC1C1]
	cp $11
	jp z, Jump_2186
	ld hl, wD285
	add hl, bc
	ld a, [hl]
	sla a
	sla a
	ld e, a
	ld d, $00
	ld hl, $2f63
	add hl, de
	ld a, [hli]
	ldh [hFF97], a
	ld a, [hli]
	ldh [hFF99], a
	ld a, [hli]
	ldh [hFF98], a
	ld a, [hl]
	ldh [hFF9A], a
	ld a, [wC1DD]
	and a
	jr z, Jump_2004
	ld de, $0000
	jr Jump_200a
Jump_2004:
	ld a, [wC1C5]
	ld e, a
	ld d, $00
Jump_200a:
	ldh a, [hFFA9]
	ld hl, $1d19
	add hl, de
	add a, [hl]
	ld [wC23B], a
	ldh a, [hFFAA]
	adc a, $00
	ld [wC23C], a
	ld hl, $1d1b
	add hl, de
	ld a, [hl]
	ld [wC23D], a
	ld hl, wD02D
	add hl, bc
	ld a, [hl]
	ld e, a
	ldh a, [hFF97]
	ld hl, wD01E
	add hl, bc
	add a, [hl]
	ld [wD2D4], a
	ld a, $00
	adc a, e
	ld [wD2D5], a
	ld hl, wD04B
	add hl, bc
	ld a, [hl]
	ld e, a
	ld hl, wD03C
	add hl, bc
	ld a, [hl]
	ld hl, hFF98
	add a, [hl]
	ld [wD2D6], a
	ld a, $00
	adc a, e
	ld [wD2D7], a
	ld a, [wC23B]
	ld hl, wD2D6
	sub [hl]
	ldh [hFF9F], a
	ld hl, wD2D7
	ld a, [wC23C]
	sbc a, [hl]
	bit 7, a
	jr z, Jump_2073
	xor $ff
	ld e, a
	ldh a, [hFF9F]
	xor $ff
	add a, $01
	ldh [hFF9F], a
	ld a, e
	adc a, $00
Jump_2073:
	and a
	jp nz, Jump_2186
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
	jr z, Jump_20a3
	xor $ff
	ld e, a
	ldh a, [hFFA0]
	xor $ff
	add a, $01
	ldh [hFFA0], a
	ld a, e
	adc a, $00
Jump_20a3:
	and a
	jp nz, Jump_2186
	ld hl, wC23D
	ldh a, [hFF9A]
	add a, [hl]
	ld hl, hFF9F
	cp [hl]
	jp c, Jump_2186
	ldh a, [hFF99]
	add a, $06
	ld hl, hFFA0
	cp [hl]
	jp c, Jump_2186
	ld hl, hFF9A
	ld a, [wD2D6]
	sub [hl]
	ld [wD2EC], a
	ld a, [wD2D7]
	sbc a, $00
	ld [wD2ED], a
	ldh a, [hFFA9]
	add a, $20
	ld [wD2EE], a
	ldh a, [hFFAA]
	adc a, $00
	ld [wD2EF], a
	ld hl, wD2EC
	ld a, [wD2EE]
	sub [hl]
	ldh [hFF97], a
	ld hl, wD2ED
	ld a, [wD2EF]
	sbc a, [hl]
	bit 7, a
	jr z, Jump_20fa
	ldh a, [hFF97]
	xor $ff
	inc a
	ldh [hFF97], a
Jump_20fa:
	ld de, $0001
	ldh a, [hFF97]
	cp $04
	jp c, Jump_2183
	ld hl, hFF9A
	ld a, [wD2D6]
	add a, [hl]
	ld [wD2EC], a
	ld a, [wD2D7]
	adc a, $00
	ld [wD2ED], a
	ld a, [wC1DD]
	and a
	jr z, Jump_2121
	ld de, $0000
	jr Jump_2127
Jump_2121:
	ld a, [wC1C5]
	ld e, a
	ld d, $00
Jump_2127:
	ldh a, [hFFA9]
	ld hl, $1d1d
	add hl, de
	add a, [hl]
	ld [wD2EE], a
	ldh a, [hFFAA]
	adc a, $00
	ld [wD2EF], a
	ld hl, wD2EC
	ld a, [wD2EE]
	sub [hl]
	ldh [hFF97], a
	ld hl, wD2ED
	ld a, [wD2EF]
	sbc a, [hl]
	bit 7, a
	jr z, Jump_2152
	ldh a, [hFF97]
	cpl
	inc a
	ldh [hFF97], a
Jump_2152:
	ldh a, [hFFAC]
	bit 7, a
	jr z, Jump_2161
	ld de, $0002
	ldh a, [hFF97]
	cp $06
	jr c, Jump_2183
Jump_2161:
	ld de, $0000
	jr Jump_2183
	db $11, $00, $00, $fa, $d8, $c1, $a7, $20, $14, $1c, $21, $d6, $d2, $fa, $3b, $c2
	db $96, $21, $d7, $d2, $fa, $3c, $c2, $9e, $cb, $7f, $20, $01, $1c
Jump_2183:
	ld a, e
	scf
	ret
Jump_2186:
	scf
	ccf
	ret

Call_2189:
	scf
	ret

Call_218b:
	push bc
	ld hl, wD22B
	add hl, bc
	ld a, [hl]
	and a
	jp z, Jump_219f
	ld hl, wD22B
	add hl, bc
	ld a, [hl]
	xor a
	ld [hl], a
	jp Jump_237b
Jump_219f:
	ld hl, wD2A3
	add hl, bc
	ld a, [hl]
	bit 0, a
	jr z, Jump_21b7
	ld hl, wD00F
	add hl, bc
	ld a, [hl]
	cp $0d
	jp z, Jump_21b7
	cp $0e
	jp nz, Jump_23b4
Jump_21b7:
	ld hl, wD05A
	add hl, bc
	ld a, [hl]
	ldh [hFFA6], a
	ld hl, wD285
	add hl, bc
	ld a, [hl]
	sla a
	sla a
	ld e, a
	ld d, $00
	ld hl, $2f63
	add hl, de
	ld a, [hli]
	ldh [hFF97], a
	ld a, [hli]
	ld [wD2D8], a
	ld a, [hli]
	ldh [hFF98], a
	ld a, [hl]
	ld [wD2D9], a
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
	ld hl, wD03C
	add hl, bc
	ld a, [hl]
	ld hl, hFF98
	add a, [hl]
	ld [wD2D6], a
	ld hl, wD294
	add hl, bc
	ld a, [hl]
	ld [wD2EB], a
	ld bc, $0000
Jump_2208:
	ld hl, wD000
	add hl, bc
	ld a, [hl]
	and a
	jp z, Jump_23ad
	ld a, [wC414]
	cp c
	jp z, Jump_23ad
	ld hl, wD1A4
	add hl, bc
	ld a, [hl]
	cp $01
	jp z, Jump_23ad
	ld a, [wC414]
	ld e, a
	ld d, $00
	ld hl, wD00F
	add hl, de
	ld a, [hl]
	cp $0c
	jr nz, Jump_223d
	ld hl, wD00F
	add hl, bc
	ld a, [hl]
	cp $01
	jr z, Jump_227d
	jp Jump_23ad
Jump_223d:
	ld hl, wD2A3
	add hl, bc
	ld a, [hl]
	bit 0, a
	jp nz, Jump_23ad
	ld hl, wD00F
	add hl, de
	ld a, [hl]
	cp $0d
	jr z, Jump_227d
	cp $01
	jr z, Jump_227d
	cp $0e
	jr z, Jump_227d
	cp $1d
	jr z, Jump_227d
	ld hl, wD249
	add hl, de
	ld a, [hl]
	and a
	jr nz, Jump_227d
	ld hl, wD249
	add hl, bc
	ld a, [hl]
	and a
	jr nz, Jump_227d
	ld hl, wD05A
	add hl, bc
	ld a, [hl]
	and a
	jr z, Jump_227d
	ld hl, hFFA6
	xor [hl]
	bit 7, a
	jp z, Jump_23ad
Jump_227d:
	ld hl, wD285
	add hl, bc
	ld a, [hl]
	sla a
	sla a
	ld e, a
	ld d, $00
	ld hl, $2f63
	add hl, de
	ld a, [hli]
	ldh [hFF97], a
	ld a, [hli]
	ld [wD2DE], a
	ld a, [hli]
	ldh [hFF98], a
	ld a, [hl]
	ld [wD2DF], a
	ld hl, wD02D
	add hl, bc
	ld e, [hl]
	ldh a, [hFF97]
	ld hl, wD01E
	add hl, bc
	add a, [hl]
	ld [wD2DA], a
	ld a, $00
	adc a, e
	ld [wD2DB], a
	ld hl, wD03C
	add hl, bc
	ld a, [hl]
	ld hl, hFF98
	add a, [hl]
	ld [wD2DC], a
	ld hl, wD2D6
	ld a, [wD2DC]
	sub [hl]
	bit 7, a
	jr z, Jump_22ca
	xor $ff
	inc a
Jump_22ca:
	ldh [hFF97], a
	ld hl, wD2DA
	ld a, [wD2D4]
	sub [hl]
	ldh [hFF98], a
	ld hl, wD2DB
	ld a, [wD2D5]
	sbc a, [hl]
	ldh [hFF99], a
	bit 7, a
	jr z, Jump_22f2
	cpl
	ldh [hFF99], a
	ldh a, [hFF98]
	cpl
	add a, $01
	ldh [hFF98], a
	ldh a, [hFF99]
	adc a, $00
	ldh [hFF99], a
Jump_22f2:
	and a
	jp nz, Jump_23ad
	ld hl, wD2DF
	ld a, [wD2D9]
	add a, [hl]
	ld hl, hFF97
	cp [hl]
	jp c, Jump_23ad
	ld hl, wD2DE
	ld a, [wD2D8]
	add a, [hl]
	ld hl, hFF98
	cp [hl]
	jp c, Jump_23ad
	ld hl, wD249
	add hl, bc
	ld a, [hl]
	and a
	jr nz, Jump_237b
	ld hl, wD00F
	add hl, bc
	ld a, [hl]
	cp $01
	jr z, Jump_237b
	cp $1d
	jr z, Jump_237b
	ld a, [wC414]
	ld e, a
	ld d, $00
	ld hl, wD249
	add hl, de
	ld a, [hl]
	and a
	jr nz, Jump_237b
	ld hl, wD00F
	add hl, de
	ld a, [hl]
	cp $0d
	jr z, Jump_237b
	cp $01
	jr z, Jump_237b
	cp $0e
	jr z, Jump_237b
	cp $1d
	jr z, Jump_237b
	ld hl, wD01E
	add hl, bc
	ld a, [hl]
	ld hl, wD01E
	add hl, de
	cp [hl]
	jr nz, Jump_2362
	ld hl, wD02D
	add hl, bc
	ld a, [hl]
	ld hl, wD02D
	add hl, de
	cp [hl]
	jr z, Jump_23ad
Jump_2362:
	ld hl, wD05A
	add hl, bc
	ld a, [hl]
	and a
	jp z, Jump_237b
	bit 7, a
	jr z, Jump_2376
	call Call_23b8
	jr nc, Jump_23ad
	jr Jump_237b
Jump_2376:
	call Call_23d9
	jr nc, Jump_23ad
Jump_237b:
	ld hl, wD00F
	add hl, bc
	ld a, [hl]
	cp $25
	jr z, Jump_239e
	cp $19
	jr z, Jump_239e
	cp $47
	jr z, Jump_239e
	cp $0c
	jr nz, Jump_2397
	ld a, [wD2EB]
	and $02
	jr z, Jump_23ad
Jump_2397:
	ld de, $0000
	ld e, c
	pop bc
Jump_239c:
	scf
	ret
Jump_239e:
	ld d, $00
	ld e, c
	pop bc
	ld hl, wD00F
	add hl, bc
	ld a, [hl]
	cp $0d
	jr z, Jump_239c
	push bc
	ld c, e
Jump_23ad:
	inc c
	ld a, c
	cp $0f
	jp nz, Jump_2208
Jump_23b4:
	pop bc
	scf
	ccf
	ret

Call_23b8:
	ld hl, wD2D5
	ld a, [wD2DB]
	sub [hl]
	jr c, Jump_2437
	ld hl, wD2D4
	ld a, [wD2DA]
	sub [hl]
	jr nc, Jump_242e
	ld hl, wD2D5
	ld a, [hl]
	adc a, $00
	ld [hl], a
	ld a, [wD2DB]
	sub [hl]
	jr c, Jump_2437
	jr Jump_242e

Call_23d9:
	ld hl, wD2DB
	ld a, [wD2D5]
	sub [hl]
	jr c, Jump_2437
	ld hl, wD2DA
	ld a, [wD2D4]
	sub [hl]
	jr nc, Jump_242e
	ld hl, wD2DB
	ld a, [hl]
	adc a, $00
	ld [hl], a
	ld a, [wD2D5]
	sub [hl]
	jr c, Jump_2437
	jr Jump_242e
	db $21, $2d, $d0, $19, $7e, $21, $2d, $d0, $09, $be, $28, $04, $38, $1a, $18, $0c

Func_240a:
	ld hl, wD01E
	add hl, de
	ld a, [hl]
	ld hl, wD01E
	add hl, bc
	cp [hl]
	jr c, Jump_2422
	ld hl, wD05A
	add hl, de
	ld a, [hl]
	bit 7, a
	jr z, Jump_23ad
	jp Jump_237b
Jump_2422:
	ld hl, wD05A
	add hl, de
	ld a, [hl]
	bit 7, a
	jr nz, Jump_23ad
	jp Jump_237b
Jump_242e:
	ld hl, wD22B
	add hl, bc
	ld a, [hl]
	ld [hl], $01
	scf
	ret
Jump_2437:
	scf
	ccf
	ret

Call_243a:
	push bc
	ld hl, wD22B
	add hl, bc
	ld a, [hl]
	and a
	jr z, Jump_244d
	ld hl, wD22B
	add hl, bc
	ld a, [hl]
	xor a
	ld [hl], a
	jp Jump_255e
Jump_244d:
	ld hl, wD2A3
	add hl, bc
	ld a, [hl]
	bit 0, a
	jr z, Jump_2456
Jump_2456:
	ld hl, wD05A
	add hl, bc
	ld a, [hl]
	ldh [hFFA6], a
	ld hl, wD285
	add hl, bc
	ld a, [hl]
	sla a
	sla a
	ld e, a
	ld d, $00
	ld hl, $2f63
	add hl, de
	ld a, [hli]
	ldh [hFF97], a
	ld a, [hli]
	ld [wD2D8], a
	ld a, [hli]
	ldh [hFF98], a
	ld a, [hl]
	ld [wD2D9], a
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
	ld hl, wD03C
	add hl, bc
	ld a, [hl]
	ld hl, hFF98
	add a, [hl]
	ld [wD2D6], a
	ld hl, wD294
	add hl, bc
	ld a, [hl]
	ld [wD2EB], a
	ld bc, $0000
Jump_24a7:
	ld hl, wD000
	add hl, bc
	ld a, [hl]
	and a
	jp z, Jump_258c
	ld a, [wC414]
	cp c
	jp z, Jump_258c
	ld hl, wD1A4
	add hl, bc
	ld a, [hl]
	cp $01
	jp z, Jump_258c
	ld hl, wD2A3
	add hl, bc
	ld a, [hl]
	bit 0, a
	jp nz, Jump_258c
	ld hl, wD285
	add hl, bc
	ld e, [hl]
	sla e
	sla e
	ld d, $00
	ld hl, $2f63
	add hl, de
	ld a, [hli]
	ldh [hFF97], a
	ld a, [hli]
	ld [wD2DE], a
	ld a, [hli]
	ldh [hFF98], a
	ld a, [hl]
	ld [wD2DF], a
	ld hl, wD02D
	add hl, bc
	ld e, [hl]
	ldh a, [hFF97]
	ld hl, wD01E
	add hl, bc
	add a, [hl]
	ld [wD2DA], a
	ld a, $00
	adc a, e
	ld [wD2DB], a
	ld hl, wD03C
	add hl, bc
	ld a, [hl]
	ld hl, hFF98
	add a, [hl]
	ld [wD2DC], a
	ld hl, wD2D6
	ld a, [wD2DC]
	sub [hl]
	bit 7, a
	jr z, Jump_2516
	cpl
	inc a
Jump_2516:
	ldh [hFF97], a
	ld hl, wD2DA
	ld a, [wD2D4]
	sub [hl]
	ldh [hFF98], a
	ld hl, wD2DB
	ld a, [wD2D5]
	sbc a, [hl]
	ldh [hFF99], a
	bit 7, a
	jr z, Jump_253e
	cpl
	ldh [hFF99], a
	ldh a, [hFF98]
	cpl
	add a, $01
	ldh [hFF98], a
	ldh a, [hFF99]
	adc a, $00
	ldh [hFF99], a
Jump_253e:
	and a
	jp nz, Jump_258c
	ld hl, wD2DF
	ld a, [wD2D9]
	add a, [hl]
	ld hl, hFF97
	cp [hl]
	jp c, Jump_258c
	ld hl, wD2DE
	ld a, [wD2D8]
	add a, [hl]
	ld hl, hFF98
	cp [hl]
	jp c, Jump_258c
Jump_255e:
	ld hl, wD00F
	add hl, bc
	ld a, [hl]
	cp $19
	jr z, Jump_257d
	cp $47
	jr z, Jump_257d
	cp $0c
	jr nz, Jump_2576
	ld a, [wD2EB]
	and $02
	jr z, Jump_258c
Jump_2576:
	ld de, $0000
	ld e, c
	pop bc
Jump_257b:
	scf
	ret
Jump_257d:
	ld d, $00
	ld e, c
	pop bc
	ld hl, wD00F
	add hl, bc
	ld a, [hl]
	cp $0d
	jr z, Jump_257b
	push bc
	ld c, e
Jump_258c:
	inc c
	ld a, c
	cp $0f
	jp nz, Jump_24a7
	pop bc
	scf
	ccf
	ret

Call_2597:
	call Call_218b
	jr nc, Jump_25c4
	ld hl, wD1EF
	add hl, bc
	ld a, [hl]
	and a
	jp nz, Jump_25ab
	ld hl, wD1FE
	add hl, bc
	ld [hl], $01
Jump_25ab:
	ld hl, wD1FE
	add hl, de
	ld a, [hl]
	and a
	jr nz, Jump_25ca
	ld hl, wD1FE
	add hl, bc
	ld a, [hl]
	and a
	jr nz, Jump_25ca
	ld hl, wD05A
	add hl, bc
	ld a, [hl]
	xor $ff
	inc a
	ld [hl], a
Jump_25c4:
	ld hl, wD1FE
	add hl, bc
	ld [hl], $00
Jump_25ca:
	ret

Call_25cb:
	ld a, [wC1A8]
	cp $02
	jr z, Jump_25f3
	ld a, [wC174]
	and a
	jr nz, Jump_25f6
	ld a, [wC1C1]
	cp $07
	jr z, Jump_25f6
	cp $06
	jr z, Jump_25f6
	cp $09
	jr z, Jump_25f6
	cp $03
	jr z, Jump_25f6
	cp $04
	jr z, Jump_25f6
	cp $0b
	jr z, Jump_25f6
Jump_25f3:
	scf
	ccf
	ret
Jump_25f6:
	scf
	ret

Call_25f8:
	ld hl, wD2F4
	inc [hl]
	ret

Call_25fd:
	ld a, [wD2F4]
	and a
	jp z, Jump_26a7
	ld a, [wC1A8]
	cp $02
	jr z, Jump_2646
	ld a, [wC1C1]
	cp $03
	ret z
	cp $07
	ret z
	cp $06
	ret z
	cp $09
	ret z
	ld a, $13
	ld [wC1C1], a
	xor a
	ld [wC1C7], a
	ld [wC200], a
	ldh [hFFAE], a
	ld a, $b6
	ldh [hFFAC], a
	ld a, $00
	ld [wC203], a
	ld a, $0a
	ld [wC204], a
	ld a, $00
	ld [wC205], a
	ld a, $0a
	ld [wC206], a
	ld a, $44
	ldh [hFFF2], a
	jr Jump_269f
Jump_2646:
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
	cp $07
	ret z
	cp $06
	ret z
	cp $09
	ret z
	ld [hl], $13
	ld hl, wC50F
	add hl, de
	ld [hl], $00
	ld hl, wC508
	add hl, de
	ld [hl], $00
	ld hl, wC548
	add hl, de
	ld [hl], $00
	ld hl, wC506
	add hl, de
	ld [hl], $b6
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
	ld a, $44
	ldh [hFFF2], a
	ld a, e
	and a
	jr nz, Jump_26a7
Jump_269f:
	ld de, $0008
	ld a, $03
	call Call_10b2
Jump_26a7:
	ret

Call_26a8:
	ld a, [wC1C1]
	cp $06
	jr z, Jump_26b3
	cp $03
	jr nz, Jump_26b9
Jump_26b3:
	ld hl, wD20D
	add hl, bc
	ld [hl], $08
Jump_26b9:
	ret

Call_26ba:
	push bc
	push af
	jr Jump_26d5

Call_26be:
	push bc
	push af
	ld de, $0000
Jump_26c3:
	ld hl, wD000
	add hl, de
	ld a, [hl]
	and a
	jr z, Jump_26d5
	inc e
	ld a, e
	cp $0f
	jr nz, Jump_26c3
	pop af
	pop bc
	scf
	ret
Jump_26d5:
	ld hl, wD000
	add hl, de
	ld a, $02
	ld [hl], a
	ld hl, wD00F
	add hl, de
	pop af
	ld [hl], a
	ld hl, wD05A
	add hl, de
	push de
	ld de, $000f
	ld c, $2a
	ld a, $00
Jump_26ee:
	ld [hl], a
	add hl, de
	dec c
	jr nz, Jump_26ee
	pop de
	ld a, $00
	ld hl, wD04B
	add hl, de
	ld [hl], a
	ld hl, wD20D
	add hl, de
	ld [hl], a
	call Call_2723
	pop bc
	scf
	ccf
	ret

Call_2707:
	push bc
	ld d, b
	ld e, c

Func_270a:
	call Call_2723
	pop bc
	ld hl, wD13B
	add hl, bc
	ld [hl], $02
	ld hl, wD10E
	add hl, bc
	ld a, [hl]
	and $80
	or $03
	ld [hl], a
	xor a
	ld [wC1DE], a
	ret

Call_2723:
	ld hl, wD00F
	add hl, de
	ld c, [hl]
	ld b, $00
	ldh a, [hROMBank]
	push af
	ld a, $05
	call Bankswitch
	ld hl, Data_05_67f1
	add hl, bc
	ld a, [hl]
	ld hl, wD276
	add hl, de
	ld [hl], a
	ld hl, Data_05_6856
	add hl, bc
	ld a, [hl]
	ld hl, wD285
	add hl, de
	ld [hl], a
	ld hl, Data_05_68bb
	add hl, bc
	ld a, [hl]
	ld hl, wD294
	add hl, de
	ld [hl], a
	ld hl, Data_05_6920
	add hl, bc
	ld a, [hl]
	ld hl, wD2A3
	add hl, de
	ld [hl], a
	ld hl, Data_05_6985
	add hl, bc
	ld a, [hl]
	ld hl, wD2B2
	add hl, de
	ld [hl], a
	pop af
	call Bankswitch
	ret

Call_2769:
	ld a, [hli]
	ldh [hFF9F], a
	ld a, [hli]
	ldh [hFFA0], a
	ld a, [hli]
	ldh [hFFA1], a
	ld a, [hl]
	ldh [hFFA2], a
	ld hl, wD2B2
	add hl, bc
	ld a, [hl]
	swap a
	and $0f
	ld e, a
	ldh a, [hFF97]
	ld hl, hFFBA
	add a, e
	sub [hl]
	ldh [hFF97], a
	ldh a, [hFF9B]
	ld hl, hFFBB
	sbc a, [hl]
	ldh [hFF9B], a
	ldh a, [hFF97]
	add a, $10
	ldh [hFF97], a
	ldh a, [hFF9B]
	adc a, $00
	and a
	jp nz, Jump_2860
	ldh a, [hFF99]
	ld e, a
	ldh a, [hFF98]
	add a, $08
	ldh [hFF98], a
	ldh a, [hFF99]
	adc a, $00
	ld e, a
	ld hl, hFFB8
	ldh a, [hFF98]
	sub [hl]
	ldh [hFF98], a
	ld hl, hFFB9
	ld a, e
	sbc a, [hl]
	ldh [hFF99], a
	jr Jump_2824

Call_27bd:
	ld a, [hli]
	ldh [hFF9F], a
	ld a, [hli]
	ldh [hFFA0], a
	ld a, [hli]
	ldh [hFFA1], a
	ld a, [hl]
	ldh [hFFA2], a
	ld hl, wD2B2
	add hl, bc
	ld a, [hl]
	swap a
	and $0f
	ld d, a
	ld hl, wD04B
	add hl, bc
	ld a, [hl]
	ld e, a
	ld hl, wD03C
	add hl, bc
	ld a, [hl]
	add a, d
	add a, $10
	ldh [hFF97], a
	ld a, e
	adc a, $00
	ldh [hFFA6], a
	ld hl, hFFBA
	ldh a, [hFF97]
	sub [hl]
	ldh [hFF97], a
	ld hl, hFFBB
	ldh a, [hFFA6]
	sbc a, [hl]
	and a
	jr nz, Jump_2860
	ld hl, wD02D
	add hl, bc
	ld e, [hl]
	ld hl, wD01E
	add hl, bc
	ld a, [hl]
	add a, $08
	ldh [hFF98], a
	ld a, $00
	adc a, e
	ld e, a
	ld hl, wD00F
	add hl, bc
	ld a, [hl]
	cp $1e
	ld a, e
	jr z, Jump_2822
	ld hl, hFFB8
	ldh a, [hFF98]
	sub [hl]
	ldh [hFF98], a
	ld hl, hFFB9
	ld a, e
	sbc a, [hl]
Jump_2822:
	ldh [hFF99], a
Jump_2824:
	ld hl, hFF99
	ldh a, [hFF98]
	add a, $10
	ld e, a
	ld a, $00
	adc a, [hl]
	and a
	jr nz, Jump_2860
	ld a, e
	cp $b8
	jr nc, Jump_2860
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
	ldh a, [hFF97]
	ld [hli], a
	ldh a, [hFF98]
	add a, $08
	ld [hli], a
	ldh a, [hFFA1]
	ld [hli], a
	ldh a, [hFFA2]
	ld [hl], a
	call Call_28fd
Jump_2860:
	ret

Call_2861:
	ld a, [hli]
	ldh [hFF9F], a
	ld a, [hl]
	ldh [hFFA0], a
	ldh a, [hFF97]
	ld hl, hFFBA
	add a, $10
	sub [hl]
	ldh [hFF97], a
	ld hl, hFFBB
	ldh a, [hFFA6]
	sbc a, [hl]
	and a
	ret nz

Call_2879:
	ldh a, [hFF98]
	add a, $08
	ld e, a
	ldh a, [hFF99]
	adc a, $00
	ld d, a
	ld a, e
	ld hl, hFFB8
	sub [hl]
	ldh [hFF98], a
	ld a, d
	ld hl, hFFB9
	sbc a, [hl]
	ldh [hFF99], a
	jr Jump_28d1

Call_2893:
	ld a, [hli]
	ldh [hFF9F], a
	ld a, [hl]
	ldh [hFFA0], a
	ld hl, wD03C
	add hl, bc
	ld a, [hl]
	ld hl, hFFBA
	sub [hl]
	add a, $10
	ldh [hFF97], a
	ld hl, wD02D
	add hl, bc
	ld d, [hl]
	ld hl, wD01E
	add hl, bc
	ld a, [hl]
	add a, $08
	ldh [hFF98], a
	ld e, a
	ld a, d
	adc a, $00
	ld d, a
	ld hl, wD00F
	add hl, bc
	ld a, [hl]
	cp $1e
	ld a, d
	jr z, Jump_28cf
	ld hl, hFFB8
	ld a, e
	sub [hl]
	ldh [hFF98], a
	ld hl, hFFB9
	ld a, d
	sbc a, [hl]
Jump_28cf:
	ldh [hFF99], a
Jump_28d1:
	ld hl, hFF99
	ldh a, [hFF98]
	add a, $10
	ld e, a
	ld a, $00
	adc a, [hl]
	and a
	jr nz, Jump_28fc
	ld a, e
	cp $b8
	jr nc, Jump_28fc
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
Jump_28fc:
	ret

Call_28fd:
	ldh a, [hFFC1]
	add a, $04
	cp $a0
	jr c, Jump_2916
	ld a, [wC1A8]
	cp $07
	jr z, Jump_2910
	cp $02
	jr nz, Jump_2914
Jump_2910:
	ld a, $38
	jr Jump_2916
Jump_2914:
	ld a, $28
Jump_2916:
	ldh [hFFC1], a
	ld hl, wC000
	ld e, a
	ld d, $00
	add hl, de
	ret

Call_2920:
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
	sub $80
	ldh [hFF98], a
	ld a, [wC1EE]
	sbc a, $00
	ldh [hFF99], a
	ld a, [wC1A8]
	cp $07
	jr z, Jump_296a
	cp $02
	jr z, Jump_2979
	ld hl, hFF98
	ld a, e
	sub [hl]
	ld e, a
	ld hl, hFF99
	ld a, d
	sbc a, [hl]
	bit 7, a
	jr nz, Jump_2962
	cp $01
	jr c, Jump_2967
	ld a, e
	cp $80
	jr c, Jump_2967
Jump_2962:
	call Call_29ef
	scf
	ret
Jump_2967:
	scf
	ccf
	ret
Jump_296a:
	ld hl, wC535
	ld a, [hli]
	sub $80
	ldh [hFF9A], a
	ld a, [hl]
	sbc a, $00
	ldh [hFF9B], a
	jr Jump_299e
Jump_2979:
	bit 7, d
	jr nz, Jump_2962
	ld hl, wC3E9
	ld a, [hli]
	sub $80
	ldh [hFF98], a
	ld a, [hl]
	sbc a, $00
	ldh [hFF99], a
	ld hl, wC5B5
	ld a, [hli]
	sub $80
	ldh [hFF9A], a
	ld a, [hl]
	sbc a, $00
	ldh [hFF9B], a
	ld a, [wDA6A]
	cp $01
	jr nz, Jump_29bc
Jump_299e:
	ld hl, hFF98
	ld a, e
	sub [hl]
	ld hl, hFF99
	ld a, d
	sbc a, [hl]
	bit 7, a
	jr z, Jump_2967
	ld hl, hFF9A
	ld a, e
	sub [hl]
	ld hl, hFF9B
	ld a, d
	sbc a, [hl]
	bit 7, a
	jr z, Jump_2967
	jr Jump_2962
Jump_29bc:
	ld hl, hFF9A
	ld a, e
	sub [hl]
	ld hl, hFF9B
	ld a, d
	sbc a, [hl]
	bit 7, a
	jr z, Jump_2967
	ld hl, hFF98
	ld a, e
	sub [hl]
	ld hl, hFF99
	ld a, d
	sbc a, [hl]
	bit 7, a
	jr z, Jump_2967
	jr Jump_2962

Call_29da:
	ld hl, wD04B
	add hl, bc
	ld a, [hl]
	ld d, a
	ld hl, wD03C
	add hl, bc
	ld a, [hl]
	add a, $08
	ld e, a
	ld a, d
	adc a, $00
	cp $01
	jr nz, Jump_29fb

Call_29ef:
	ld hl, wD000
	add hl, bc
	ld [hl], $00
	ld hl, wD00F
	add hl, bc
	ld [hl], $00
Jump_29fb:
	ret

Call_29fc:
	ld hl, wD03C
	add hl, bc
	ld a, [hl]
	add a, $08
	ld e, a
	ld a, $00
	adc a, $00
	cp $01
	jr z, Jump_2a11
	ld a, e
	cp $fc
	jr c, Jump_2a13
Jump_2a11:
	jr Call_29ef
Jump_2a13:
	ret
	db $2e, $36, $22, $38

Call_2a18:
	ld de, $0000
	ld a, $00
	ld [wD2D2], a
	ld [wD2D3], a
Jump_2a23:
	ld a, $00
	ld hl, wD000
	add hl, de
	ld [hl], a
	ld hl, wD00F
	add hl, de
	ld [hl], a
	inc e
	ld a, e
	cp $0f
	jr nz, Jump_2a23
	ld a, $02
	call Call_2b9d
	ld a, $03
	call Call_2b9d
	ld a, [wC1A8]
	cp $07
	jr nz, Jump_2a51
	xor a
	ldh [rSVBK], a
	ld a, $07
	call Bankswitch
	call Call_07_50b0
Jump_2a51:
	ld a, $12
	call Bankswitch
	ld hl, Data_12_6b14
	ld a, [wC160]
	and a
	jr nz, Jump_2a70
	ld a, $05
	call Bankswitch
	ld hl, Data_05_6687
	ld a, [wC166]
	and a
	jr nz, Jump_2a70
	ld hl, Data_05_5217
Jump_2a70:
	ld a, [wC162]
	sla a
	ld e, a
	ld d, $00
	add hl, de
	ld a, [hli]
	ld e, a
	ld h, [hl]
	ld l, e
Jump_2a7d:
	ld a, [hli]
	cp $ff
	jr z, Jump_2acb
	ld a, [hli]
	ldh [hFF97], a
	ld a, [hli]
	ldh [hFF9A], a
	ld a, [hli]
	ldh [hFF98], a
	inc hl
	ld a, [hli]
	ldh [hFF99], a
	push hl
	ld c, $02
	ldh a, [hFF9A]
	and $0f
	and a
	jr z, Jump_2a9b
	ld c, $03
Jump_2a9b:
	ld a, c
	ldh [rSVBK], a
	ldh a, [hFF97]
	and $7f
	swap a
	ld c, a
	ld b, $00
	ldh a, [hFF98]
	and $f0
	swap a
	ld d, a
	ld e, $00
	ldh a, [hFF98]
	and $0f
	ld l, a
	ld h, $00
	add hl, de
	add hl, bc
	push hl
	ld de, wD000
	add hl, de
	ldh a, [hFF99]
	ld [hl], a
	pop hl
	ld a, [wC283]
	and a
	jr z, Jump_2ac8
Jump_2ac8:
	pop hl
	jr Jump_2a7d
Jump_2acb:
	xor a
	ldh [rSVBK], a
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
	ldh a, [hFFB9]
	and a
	jr z, Jump_2b00
	ldh a, [hFFB8]
	add a, $a0
	ld e, a
	ldh a, [hFFB9]
	adc a, $00
	jr Jump_2b05
Jump_2b00:
	ldh a, [hFFB8]
	ld e, a
	ldh a, [hFFB9]
Jump_2b05:
	ld d, a
	srl d
	rr e
	srl d
	rr e
	srl d
	rr e
	srl d
	rr e
Jump_2b16:
	push de
	sla e
	rl d
	sla e
	rl d
	sla e
	rl d
	sla e
	rl d
	ld a, d
	ldh [hFFA4], a
	ld a, e
	ldh [hFFA5], a
	ld a, $00
	ldh [hFFA6], a
	pop de
	push de
	call Call_2ce2
	pop de
	ld a, $01
	add a, e
	ld e, a
	ld a, $00
	adc a, d
	ld d, a
	ld a, [wD2D2]
	sub e
	ld a, [wD2D3]
	sbc a, d
	bit 7, a
	jr z, Jump_2b16
	ldh a, [hFFB9]
	and a
	ret z
	call Call_2bae
	ld bc, $0000
	ld a, [wC182]
	ldh [hFF97], a
Jump_2b5a:
	ldh a, [hFF97]
	srl a
	ldh [hFF97], a
	jr nc, Jump_2b96
	ld hl, wC183
	add hl, bc
	ld a, [wC162]
	cp [hl]
	jr nz, Jump_2b96
	ld hl, $2a14
	add hl, bc
	ld a, [hl]
	call Call_26be
	jr c, Jump_2b96
	ld hl, wD000
	add hl, de
	ld [hl], $01
	push bc
	call Call_2be1
	pop bc
	jr Jump_2b96
	db $21, $1e, $d0, $19, $36, $00, $21, $2d, $d0, $19, $f0, $b9, $77, $21, $3c, $d0
	db $19, $36, $40
Jump_2b96:
	inc c
	ld a, c
	cp $04
	jr nz, Jump_2b5a
	ret

Call_2b9d:
	ldh [rSVBK], a
	ld hl, wD000
	ld de, $1000
Jump_2ba5:
	ld a, $00
	ld [hli], a
	dec de
	ld a, e
	or d
	jr nz, Jump_2ba5
	ret

Call_2bae:
	ld a, [wC182]
	bit 0, a
	jr nz, Jump_2bba
	bit 2, a
	jr nz, Jump_2bd0
	ret
Jump_2bba:
	ld a, [wC160]
	and a
	ret z
	ld a, [wC162]
	cp $0c
	jr nz, Jump_2bcb
	ldh a, [hFFB9]
	cp $0a
	ret nz
Jump_2bcb:
	xor a
	ld [wC182], a
	ret
Jump_2bd0:
	ld a, [wC160]
	and a
	ret z
	ld a, [wC162]
	cp $18
	jr z, Jump_2bcb
	cp $1f
	jr z, Jump_2bcb
	ret

Call_2be1:
	ld a, [wC182]
	bit 0, a
	jr nz, Jump_2bf3
	bit 2, a
	jr nz, Jump_2c2b
	ret
	db $20, $07, $50, $0c, $50, $08
Jump_2bf3:
	ld a, [wC160]
	and a
	jr nz, Jump_2c0e
	ld a, [wC162]
	cp $14
	jr z, Jump_2c06
	ldh a, [hFFB9]
	cp $0a
	jr z, Jump_2c0a
Jump_2c06:
	ld c, $00
	jr Jump_2c10
Jump_2c0a:
	ld c, $02
	jr Jump_2c10
Jump_2c0e:
	ld c, $04
Jump_2c10:
	ld b, $00
	ld hl, $2bed
	add hl, bc
	ld a, [hli]
	push hl
	ld hl, wD01E
	add hl, de
	ld [hl], a
	pop hl
	ld a, [hl]
	ld hl, wD02D
	add hl, de
	ld [hl], a
	ret
	db $ac, $d7, $ac, $d7, $ac, $d8
Jump_2c2b:
	ld a, [wC160]
	and a
	jr nz, Jump_2c43
	call Call_2c52
	ld a, [wC162]
	cp $06
	jr nz, Jump_2c3f
	ld c, $00
	jr Jump_2c73
Jump_2c3f:
	ld c, $02
	jr Jump_2c73
Jump_2c43:
	ld a, [wC162]
	cp $06
	ret z
	push af
	call Call_2c52
	pop af
	ld c, $04
	jr Jump_2c73

Call_2c52:
	push de
	ld de, $0000
	ld hl, wD00F
Jump_2c59:
	ld a, [hli]
	cp $22
	jr z, Jump_2c66
	inc d
	ld a, d
	cp $10
	jr nz, Jump_2c59
	jr Jump_2c71
Jump_2c66:
	xor a
	ld hl, wD00F
	add hl, de
	ld [hl], a
	ld hl, wD000
	add hl, de
	ld [hl], a
Jump_2c71:
	pop de
	ret
Jump_2c73:
	ld b, $00
	ld hl, $2c25
	add hl, bc
	ld a, [hli]
	push af
	ld h, [hl]
	pop af
	ld l, a
	ld a, $02
	ldh [rSVBK], a
	ld [hl], $22
	xor a
	ldh [rSVBK], a
	ret

Call_2c88:
	ldh a, [hFFB9]
	ld d, a
	ldh a, [hFFB8]
	add a, $b0
	ld e, a
	ld a, $00
	adc a, d
	ld d, a
	srl d
	rr e
	srl d
	rr e
	srl d
	rr e
	srl d
	rr e
	ld a, [wD2D2]
	sub e
	ld a, [wD2D3]
	sbc a, d
	bit 7, a
	jr z, Jump_2ce1
	ld a, [wD2D2]
	add a, $01
	ld [wD2D2], a
	ld e, a
	ld a, [wD2D3]
	adc a, $00
	ld [wD2D3], a
	ld d, a
	push de
	sla e
	rl d
	sla e
	rl d
	sla e
	rl d
	sla e
	rl d
	ld a, d
	ldh [hFFA4], a
	ld a, e
	ldh [hFFA5], a
	ld a, $00
	ldh [hFFA6], a
	pop de
	call Call_2ce2
Jump_2ce1:
	ret

Call_2ce2:
	ld b, $02
	ld a, d
	and a
	jr z, Jump_2cea
	ld b, $03
Jump_2cea:
	ld a, b
	ldh [rSVBK], a
	ld a, e
	and $f0
	swap a
	ld d, a
	ld a, e
	and $0f
	ld e, a
	ld hl, wD000
	add hl, de
	ld c, $10
Jump_2cfd:
	ld a, [hl]
	and a
	jr z, Jump_2d3c
	push hl
	push bc
	ld e, [hl]
	ld a, $00
	ldh [rSVBK], a
	ld a, [wC166]
	and a
	jr z, Jump_2d15
	ld a, e
	cp $04
	jr nz, Jump_2d15
	ld e, $31
Jump_2d15:
	ld a, e
	call Call_26be
	jr c, Jump_2d37
	ld a, $01
	ld hl, wD000
	add hl, de
	ld [hl], a
	ldh a, [hFFA5]
	ld hl, wD01E
	add hl, de
	ld [hl], a
	ldh a, [hFFA4]
	ld hl, wD02D
	add hl, de
	ld [hl], a
	ldh a, [hFFA6]
	ld hl, wD03C
	add hl, de
	ld [hl], a
Jump_2d37:
	pop bc
	pop hl
	ld a, b
	ldh [rSVBK], a
Jump_2d3c:
	ldh a, [hFFA6]
	add a, $10
	ldh [hFFA6], a
	ld de, $0010
	add hl, de
	dec c
	jr nz, Jump_2cfd
	ld a, $00
	ldh [rSVBK], a
	ret

Call_2d4e:
	ld a, [wC283]
	and a
	jr nz, Jump_2d61
	ld a, [wC17F]
	inc a
	cp $80
	jr nz, Jump_2d5e
	ld a, $7f
Jump_2d5e:
	ld [wC17F], a
Jump_2d61:
	ld a, $29
	ldh [hFFF3], a
	ret

Call_2d66:
	ld a, $24
	ldh [hFFF3], a
	ld a, [wC1A8]
	cp $02
	jr z, Jump_2d86
	cp $07
	jr z, Jump_2d86
	ld a, [wC1F2]
	inc a
	cp $64
	jr nz, Jump_2d82
	call Call_2d4e
	ld a, $00
Jump_2d82:
	ld [wC1F2], a
	ret
Jump_2d86:
	ld hl, wC1F2
	inc [hl]
	ld a, [hl]
	cp $63
	jr c, Jump_2d91
	ld [hl], $63
Jump_2d91:
	ret
	db $38, $39, $3a, $3b, $3c, $03, $03, $03, $03, $01

Call_2d9c:
	call Call_2ddc
	jr Jump_2da4

Call_2da1:
	call Call_2de0
Jump_2da4:
	push bc
	ld a, [wD30A]
	and $1f
	ld c, a
	ld de, $0000
Jump_2dae:
	srl c
	jr nc, Jump_2db3
	inc e
Jump_2db3:
	dec d
	ld a, d
	cp $05
	jr nz, Jump_2dae
	ld d, $00
	dec e
	ld hl, $2d92
	add hl, de
	ld a, [hl]
	ldh [hFFF3], a
	ld hl, $2d97
	add hl, de
	ld a, [hl]
	ld de, $0008
	call Call_10b2
	ld hl, wC188
	inc [hl]
	pop bc
	ret
	db $01, $02, $04, $08, $10, $20, $40, $80

Call_2ddc:
	push bc
	push de
	jr Jump_2de5

Call_2de0:
	push bc
	push de
	ld de, $0004
Jump_2de5:
	ld a, [wD30A]
	ld [wD30B], a
	ld hl, wC221
	add hl, de
	ld a, [hl]
	and $f0
	swap a
	ldh [hFF97], a
	ld hl, wC229
	add hl, de
	ld a, [hl]
	ldh [hFF98], a
	ld e, $00
Jump_2dff:
	ld hl, wD30C
	add hl, de
	ldh a, [hFF98]
	cp [hl]
	jr nz, Jump_2e27
	ld hl, wD31C
	add hl, de
	ld a, [hl]
	and $0f
	ld hl, hFF97
	cp [hl]
	jr nz, Jump_2e27
	ld hl, $2dd4
	add hl, de
	ld a, [wD30A]
	or [hl]
	ld [wD30A], a
	ld a, $70
	ld [wD32C], a
	jr Jump_2e2d
Jump_2e27:
	inc e
	ld a, e
	cp $05
	jr nz, Jump_2dff
Jump_2e2d:
	pop de
	pop bc
	ret

Call_2e30:
	ld hl, wC17A
	ldh a, [hFF97]
	add a, [hl]
	ld [hli], a
	ldh a, [hFF98]
	adc a, [hl]
	ld [hli], a
	ld a, $00
	adc a, [hl]
	ld [hl], a
	cp $0f
	jr z, Jump_2e47
	jr nc, Jump_2e57
	jr Jump_2e63
Jump_2e47:
	dec hl
	ld a, [hld]
	cp $42
	jr z, Jump_2e52
	jr nc, Jump_2e57
	jp Jump_2e63
Jump_2e52:
	ld a, [hl]
	cp $3f
	jr c, Jump_2e63
Jump_2e57:
	ld hl, wC17A
	ld a, $3f
	ld [hli], a
	ld a, $42
	ld [hli], a
	ld a, $0f
	ld [hl], a
Jump_2e63:
	ret

Call_2e64:
	ld a, [wD2F4]
	cp $02
	jr nz, Jump_2e6e
	call Call_2ec0
Jump_2e6e:
	call Call_2ec0
	jr nc, Call_2e90

Call_2e73:
	ld hl, wD2B2
	add hl, bc
	ld a, [hl]
	and $0f
	ret z
	dec a
	sla a
	sla a
	ld e, a
	ld d, $00
	ld hl, $2f1e
	add hl, de
	ld de, $0000
	add hl, de
	ld a, [hl]
	cp $00
	ret z
	dec a

Call_2e90:
	ldh [hFF9B], a
	cp $0a
	jr z, Jump_2eb9
	sla a
	ld e, a
	ld d, $00
	ld hl, $2f4b
	add hl, de
	ld a, [hli]
	ldh [hFF97], a
	ld a, [hl]
	ldh [hFF98], a
	call Call_2e30
	call Call_2ed7
	ld a, [wD2F4]
	cp $02
	ret nz
	ld hl, wC1DE
	ld a, [hl]
	and a
	ret z
	dec [hl]
	ret
Jump_2eb9:
	call Call_2ed7
	call Call_2d4e
	ret

Call_2ec0:
	ld a, [wC1DE]
	inc a
	cp $0a
	jr c, Jump_2eca
	ld a, $0a
Jump_2eca:
	ld [wC1DE], a
	cp $01
	jr z, Jump_2ed5
	dec a
	scf
	ccf
	ret
Jump_2ed5:
	scf
	ret

Call_2ed7:
	ld hl, wD01E
	add hl, bc
	ld a, [hl]
	ldh [hFF97], a
Func_2ede:
	db $21
Jump_2edf:
	dec l
	ret nc
	add hl, bc
	ld a, [hl]
	ldh [hFF98], a
	ld hl, wD03C
	add hl, bc
	ld a, [hl]
	ldh [hFF99], a
	ldh a, [hROMBank]
	push af
	ld a, $02
	call Bankswitch
	call Call_02_76b3
	pop af
	call Bankswitch
	ret
	db $64, $0a

Call_2efe:
	ld bc, $0000
Jump_2f01:
	ld hl, $2efc
	add hl, bc
Jump_2f05:
	ld a, e
	sub [hl]
	ld a, d
	sbc a, $00
	bit 7, a
	jr nz, Jump_2f17
	ld a, e
	sub [hl]
	ld e, a
	ld a, d
	sbc a, $00
	ld d, a
	jr Jump_2f05
Jump_2f17:
	inc bc
	ld a, c
	cp $02
	jr nz, Jump_2f01
	ret
	db $01, $03, $02, $02, $03, $00, $02, $02, $01, $00, $01, $01, $06, $00, $06, $06
	db $05, $00, $00, $02, $01, $00, $00, $02, $06, $00, $00, $02, $01, $03, $02, $00
	db $00, $00, $00, $02, $02, $02, $01, $06, $02, $02, $02, $02, $02, $0a, $00, $14
	db $00, $28, $00, $32, $00, $50, $00, $64, $00, $c8, $00, $90, $01, $f4, $01, $20
	db $03, $00, $00, $e8, $03, $00, $00, $00, $00, $08, $07, $fe, $02, $08, $06, $07
	db $06, $08, $05, $09, $03, $08, $05, $08, $05, $04, $04, $04, $04, $04, $01, $05
	db $01, $08, $04, $10, $0c, $08, $05, $08, $06, $08, $05, $10, $06, $08, $08, $0a
	db $08, $0c, $06, $06, $02, $18, $18, $0e, $04, $08, $05, $08, $05, $08, $05, $08
	db $05, $08, $05, $08, $05, $08, $06, $07, $06, $08, $06, $08, $08, $08, $07, $0c
	db $0c, $08, $07, $10, $08, $08, $07, $14, $04, $08, $04, $0a, $04, $08, $05, $09
	db $03, $0c, $0c, $0e, $04, $10, $10, $0e, $04, $18, $0f, $00, $20, $08, $05, $09
	db $03, $10, $10, $10, $10, $08, $07, $08, $08, $08, $05, $10, $0c, $10, $08, $12
	db $08, $18, $08, $0a, $08, $10, $08, $12, $08, $08, $04, $0c, $02, $10, $08, $12
	db $08

Call_2fef:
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
	ret

Call_3000:
	ld a, [wC1C5]
	and a
	jr nz, Jump_300b
	ld a, [wC1D5]
	and a
	ret nz
Jump_300b:
	call Call_2fef
	jr c, Jump_3020
	ld hl, wD195
	add hl, bc
	ld [hl], $01
	ld hl, wD05A
	add hl, bc
	ld a, [hl]
	bit 7, a
	ret z
	jr Jump_302e
Jump_3020:
	xor a
	ld hl, wD195
	add hl, bc
	ld [hl], a
	ld hl, wD05A
	add hl, bc
	ld a, [hl]
	bit 7, a
	ret nz
Jump_302e:
	cpl
	inc a
	ld [hl], a
	ret

TimerInterrupt:
	push af
	ld a, $02
	ldh [rTAC], a
	ld a, $60
	ldh [rTIMA], a
	ld a, $83
	ldh [rSC], a
	pop af
	reti

SerialInterrupt:
	push af
	push bc
	push de
	push hl
	ldh a, [rSVBK]
	push af
	ld a, $00
	ldh [rSVBK], a
	ld a, [wC0C1]
	cp $02
	jr nz, Jump_3068
	ld a, $15
	ld [rROMB], a
	call Call_15_6156
	ldh a, [hROMBank]
	ld [rROMB], a
	pop af
	ldh [rSVBK], a
	pop hl
	pop de
	pop bc
	pop af
	reti
Jump_3068:
	ld a, [wDA69]
	and a
	jr nz, Jump_30ba
	ldh a, [rSB]
	ld [wD9A7], a
	cp $fe
	jp z, Jump_30b3
	cp $dd
	jp z, Jump_30b3
	cp $fc
	jp z, Jump_30b3
	cp $dc
	jp z, Jump_30b3
	cp $fb
	jp z, Jump_30b3
	cp $db
	jp z, Jump_30b3
	cp $fa
	jp z, Jump_30b3
	cp $da
	jp z, Jump_30b3
	cp $01
	jp z, Jump_30b3
	ld a, $dd
	ldh [rSB], a
	ld a, $00
	ld [wD9A7], a
	ld bc, $00ff
	ld a, $82
	ldh [rSC], a
	jp Jump_3163
Jump_30b3:
	ld a, $82
	ldh [rSC], a
	jp Jump_3163
Jump_30ba:
	ld a, [wDA6D]
	and a
	jp z, Jump_313a
	ld a, [wDA68]
	ld c, a
	ld b, $00
	ld hl, wD9A7
	add hl, bc
	dec hl
	ldh a, [rSB]
	ld [hl], a
	ld hl, wD977
	add hl, bc
	ld a, [hl]
	ldh [rSB], a
	ld a, [wDA67]
	ld b, a
	dec b
	ld a, [wDA68]
	cp b
	jp z, Jump_311d
	ld a, [wDA68]
	and $01
	jp z, Jump_3103
	ld a, [wDA6A]
	and a
	jp z, Jump_30fc
	ld a, $60
	ldh [rTIMA], a
	ld a, $06
	ldh [rTAC], a
	jp Jump_315c
Jump_30fc:
	ld a, $82
	ldh [rSC], a
	jp Jump_315c
Jump_3103:
	ld a, [wDA6A]
	cp $01
	jp z, Jump_3116
	ld a, $60
	ldh [rTIMA], a
	ld a, $06
	ldh [rTAC], a
	jp Jump_315c
Jump_3116:
	ld a, $82
	ldh [rSC], a
	jp Jump_315c
Jump_311d:
	ld a, $01
	ld [wDA6B], a
	xor a
	ld [wDA68], a
	ld a, [wDA6A]
	and a
	jp nz, Jump_3163
	ldh a, [rIE]
	and $13
	ldh [rIE], a
	ld a, $82
	ldh [rSC], a
	jp Jump_3163
Jump_313a:
	ldh a, [rSB]
	ld [wD9A7], a
	ld a, [wD977]
	ldh [rSB], a
	ld a, $01
	ld [wDA6B], a
	ld a, [wDA6A]
	and a
	jp nz, Jump_3163
	ld a, $82
	ldh [rSC], a
	ld a, $01
	ld [wDA6B], a
	jp Jump_3163
Jump_315c:
	ld a, [wDA68]
	inc a
	ld [wDA68], a
Jump_3163:
	pop af
	ldh [rSVBK], a
	pop hl
	pop de
	pop bc
	pop af
	reti

Call_316b:
	ld a, $06
	ldh [rSVBK], a
	ld b, $02
Jump_3171:
	push bc
	ld hl, wD000
	ld bc, $1000
Jump_3178:
	ld a, $03
	ld [hli], a
	dec bc
	ld a, b
	or c
	jr nz, Jump_3178
	ld hl, rSVBK
	inc [hl]
	pop bc
	dec b
	jr nz, Jump_3171
	ld a, $00
	ldh [rSVBK], a
	ld de, $000c
Jump_318f:
	ld hl, wD2FA
	add hl, de
	ld [hl], $ff
	dec e
	dec e
	dec e
	dec e
	ld a, e
	and a
	jr nz, Jump_318f
	ret

Call_319e:
	ld a, $00
	ldh [hFFA2], a
	ld a, [de]
	ld [wC161], a
	ldh [hFFA1], a
	ld a, $06
	ldh [rSVBK], a
	inc de
	ld hl, wD0F0
	ld b, $00
Jump_31b2:
	ld c, $10
Jump_31b4:
	ld a, [de]
	ld [hli], a
	dec c
	jr nz, Jump_31b4
	push bc
	ld bc, $00f0
	add hl, bc
	pop bc
	inc b
	ld a, b
	cp $10
	jr nz, Jump_31cc
	ldh a, [rSVBK]
	inc a
	ldh [rSVBK], a
	ld h, $d0
Jump_31cc:
	ld a, [wC161]
	cp b
	jp nc, Jump_31b2
	inc de
	ld a, [de]
	ldh [hFFC2], a
	ld a, [wC1A8]
	cp $07
	jr z, Jump_31e2
	cp $02
	jr nz, Jump_31ea
Jump_31e2:
	xor a
	ldh [rSVBK], a
	inc de
	ld a, [de]
	ld [wC3A2], a
Jump_31ea:
	ld a, $00
	ldh [rSVBK], a
	ld hl, wD2FA
	inc de
Jump_31f2:
	ld a, [de]
	cp $ff
	jr z, Jump_3201
	ld b, $04
Jump_31f9:
	ld a, [de]
	ld [hli], a
	inc de
	dec b
	jr nz, Jump_31f9
	jr Jump_31f2
Jump_3201:
	ld a, $06
	ldh [rSVBK], a
Jump_3205:
	inc de
	ld a, [de]
	cp $ff
	jr nz, Jump_326d
	ldh a, [hFFA1]
	dec a
	ldh [hFFA1], a
	jr nz, Jump_325b
	ld a, $06
	ldh [rSVBK], a
	ld b, $00
	ld hl, wD004
	ld a, [wC1A8]
	cp $02
	jr z, Jump_3229
	ld a, [wC1A8]
	cp $07
	jr nz, Jump_322b
Jump_3229:
	dec hl
	dec hl
Jump_322b:
	ld a, [wC283]
	cp $01
	jr z, Jump_3237
	ld a, $70
	ld [hl], a
	jr Jump_3242
Jump_3237:
	ld a, $71
	ld [hli], a
	ld [hli], a
	ld [hli], a
	ld a, $93
Jump_323e:
	ld [hl], a
	dec hl
	dec hl
	dec hl
Jump_3242:
	inc h
	inc b
	ld a, b
	cp $10
	jr nz, Jump_3250
	ldh a, [rSVBK]
	inc a
	ldh [rSVBK], a
	ld h, $d0
Jump_3250:
	ld a, [wC161]
	cp b
	jr nc, Jump_322b
	ld a, $00
	ldh [rSVBK], a
	ret
Jump_325b:
	ldh a, [hFFA2]
	inc a
	ldh [hFFA2], a
	cp $10
	jr nz, Jump_3205
	ldh a, [rSVBK]
	inc a
	ldh [rSVBK], a
	ld h, $d0
	jr Jump_3205
Jump_326d:
	ldh [hFFA3], a
	push de
	bit 7, a
	jr nz, Jump_327a
	bit 6, a
	jr nz, Jump_32b2
	jr Jump_329b
Jump_327a:
	ldh a, [hFFA3]
	and $7f
	rst $00
JumpTable_327f:
	dw Jump_32c8
	dw Jump_3373
	dw Jump_33b9
	dw Jump_33e1
	dw Jump_331d
	dw Jump_3353
	dw Jump_3454
	dw Jump_3309
	dw Jump_34a9
	dw Jump_34c3
	dw Jump_34da
	dw Jump_34f1
	dw Jump_3515
	dw Jump_353e
Jump_329b:
	pop de
	call Call_3568
	inc de
	ldh a, [hFFA3]
	and $3f
	ld b, a
Jump_32a5:
	ld a, b
	and a
	jp z, Jump_3205
	ld a, [de]
	ld [hli], a
	call Call_3587
	dec b
	jr Jump_32a5
Jump_32b2:
	pop de
	call Call_3568
	inc de
	ldh a, [hFFA3]
	and $3f
	ld b, a
Jump_32bc:
	ld a, b
	and a
	jp z, Jump_3205
	call Call_357c
	dec b
	jp Jump_32bc
Jump_32c8:
	pop de
	call Call_32cf
	jp Jump_3205

Call_32cf:
	call Call_3568
	inc de
	ld a, [de]
	ldh [hFFA6], a
	push de
	ld de, $3e9f
Jump_32da:
	ld b, $02
Jump_32dc:
	call Call_357c
	inc de
	ldh a, [hFFA6]
	ld c, a
Jump_32e3:
	ld a, c
	cp $00
	jr z, Jump_32ee
	call Call_357c
	dec c
	jr Jump_32e3
Jump_32ee:
	dec b
	jr z, Jump_3307
	push bc
	inc hl
	call Call_3587
	ldh a, [hFFA6]
	inc a
	ld c, a
	ld a, $10
	sub c
	ld c, a
	swap c
	ld b, $ff
	add hl, bc
	pop bc
	inc de
	jr Jump_32dc
Jump_3307:
	pop de
	ret
Jump_3309:
	pop de
	call Call_3310
	jp Jump_3205

Call_3310:
	call Call_3568
	inc de
	ld a, [de]
	ldh [hFFA6], a
	push de
	ld de, $3ea3
	jr Jump_32da
Jump_331d:
	pop de
	call Call_3324
	jp Jump_3205

Call_3324:
	call Call_3568
	inc de
	ld a, [de]
	ldh [hFFA5], a
	push de
	ld de, $3ea7
	ld b, $00
Jump_3331:
	call Call_357c
	inc de
	ld a, [de]
	ld [hl], a
	inc de
	ldh a, [hFFA5]
	cp b
	jr z, Jump_3351
	inc b
	ld a, b
	cp $01
	jr z, Jump_3345
	dec de
	dec de
Jump_3345:
	push bc
	ld bc, hFFF0
	add hl, bc
	inc hl
	call Call_3587
	pop bc
	jr Jump_3331
Jump_3351:
	pop de
	ret
Jump_3353:
	pop de
	call Call_335a
	jp Jump_3205

Call_335a:
	call Call_3568
	inc de
	ld a, [de]
	ld b, a
	push de
	ld de, $3eab
Jump_3364:
	call Call_357c
	dec b
	jr nz, Jump_3364
	inc de
	call Call_357c
	inc de
	ld a, [de]
	ld [hl], a
	pop de
	ret
Jump_3373:
	pop de
	call Call_337a
	jp Jump_3205

Call_337a:
	call Call_3568
	inc de
	ld a, [de]
	ldh [hFFA5], a
	push de
	ld de, $3eae
	call Call_357c
	inc de
	ld a, [de]
	ld [hl], a
	inc de
	ld bc, hFFF0
	add hl, bc
	inc hl
	call Call_3587
	ldh a, [hFFA5]
	ld b, a
Jump_3397:
	ld c, $02
Jump_3399:
	call Call_357c
	inc de
	dec c
	jr nz, Jump_3399
	push bc
	ld bc, hFFE0
	add hl, bc
	inc hl
	call Call_3587
	pop bc
	dec b
	jr z, Jump_33b1
	dec de
	dec de
	jr Jump_3397
Jump_33b1:
	call Call_357c
	inc de
	ld a, [de]
	ld [hl], a
	pop de
	ret
Jump_33b9:
	pop de
	call Call_33c0
	jp Jump_3205

Call_33c0:
	call Call_3568
	inc de
	ld a, [de]
	ldh [hFFA5], a
	push de
	ld de, $3eb4
	ld a, [de]
	ld [hli], a
	call Call_3587
	inc de
	ldh a, [hFFA5]
	ld b, a
Jump_33d4:
	ld a, [de]
	ld [hli], a
	call Call_3587
	dec b
	jr nz, Jump_33d4
	inc de
	ld a, [de]
	ld [hl], a
	pop de
	ret
Jump_33e1:
	pop de
	call Call_33e8
	jp Jump_3205

Call_33e8:
	call Call_3568
	inc de
	ld a, [de]
	ldh [hFFA5], a
	push de
	ld de, $3eb7
	ldh a, [hFFA4]
	and $f0
	swap a
	cp $0d
	jr c, Jump_342a
	ldh a, [hFFA5]
	inc a
	ld c, a
	sla a
	add a, c
	add a, e
	ld e, a
	ld a, d
	adc a, $00
	ld d, a
	ldh a, [hFFA5]
	ld b, a
	ld a, $03
	sub b
	ld b, a
Jump_3411:
	ld c, $02
Jump_3413:
	call Call_357c
	inc de
	dec c
	jr nz, Jump_3413
	dec b
	jr z, Jump_3452
	inc de
	push bc
	ld bc, hFFE0
	add hl, bc
	inc hl
	call Call_3587
	pop bc
	jr Jump_3411
Jump_342a:
	ldh a, [hFFA5]
	ld c, a
	sla a
	add a, c
	add a, e
	ld e, a
	ld a, d
	adc a, $00
	ld d, a
	ld a, $05
	sub c
	ld b, a
Jump_343a:
	ld c, $03
Jump_343c:
	call Call_357c
	inc de
	dec c
	jr nz, Jump_343c
	dec b
	jr z, Jump_3452
	push bc
	ld bc, hFFD0
	add hl, bc
	inc hl
	call Call_3587
	pop bc
	jr Jump_343a
Jump_3452:
	pop de
	ret
Jump_3454:
	pop de
	call Call_345b
	jp Jump_3205

Call_345b:
	call Call_3568
	inc de
	ld a, [de]
	ldh [hFFA5], a
	push de
	ldh a, [hFFA4]
	and $f0
	swap a
	ld b, a
	ld a, $0f
	sub b
	ldh [hFFA4], a
	ld de, $3ec6
	ld a, [de]
	ld [hli], a
	call Call_3587
	inc de
	ldh a, [hFFA5]
	ld b, a
Jump_347b:
	call Call_357c
	inc de
	ldh a, [hFFA4]
	ld c, a
	and c
Jump_3483:
	jr z, Jump_348b
	call Call_357c
	dec c
	jr Jump_3483
Jump_348b:
	push bc
	inc hl
	call Call_3587
	ldh a, [hFFA4]
	inc a
	ld c, a
	ld a, $10
	sub c
	ld c, a
	swap c
	ld b, $ff
	add hl, bc
	pop bc
	dec b
	jr z, Jump_34a4
	dec de
	jr Jump_347b
Jump_34a4:
	inc de
	ld a, [de]
	ld [hl], a
	pop de
	ret
Jump_34a9:
	pop de
	call Call_34b0
	jp Jump_3205

Call_34b0:
	call Call_3568
	inc de
	push de
	ld de, $3eca
	ld b, $03
Jump_34ba:
	call Call_357c
	inc de
	dec b
	jr nz, Jump_34ba
	pop de
	ret
Jump_34c3:
	pop de
	call Call_34ca
	jp Jump_3205

Call_34ca:
	call Call_3568
	inc de
	push de
	ld de, $3ecd
	call Call_357c
	inc de
	ld a, [de]
	ld [hl], a
	pop de
	ret
Jump_34da:
	pop de
	call Call_34e1
	jp Jump_3205

Call_34e1:
	call Call_3568
	inc de
	push de
	ld de, $3ecf
	call Call_357c
	inc de
	ld a, [de]
	ld [hl], a
	pop de
	ret
Jump_34f1:
	pop de
	call Call_34f8
	jp Jump_3205

Call_34f8:
	call Call_3568
	inc de
	ld a, [de]
	ld b, a
	push de
	ld de, $3ed1
	ld a, [de]
	ld [hli], a
	inc de
	call Call_3587
Jump_3508:
	ld a, [de]
	ld [hli], a
	call Call_3587
	dec b
	jr nz, Jump_3508
	inc de
	ld a, [de]
	ld [hl], a
	pop de
	ret
Jump_3515:
	pop de
	call Call_351c
	jp Jump_3205

Call_351c:
	call Call_3568
	inc de
	ld a, [de]
	ldh [hFFA5], a
	push de
	ld de, $3ed4
	ld a, [de]
	ld [hli], a
	call Call_3587
	inc de
	ldh a, [hFFA5]
	ld b, a
	ld a, [de]
	ld [hli], a
	call Call_3587
	dec b
	jp nz, Jump_33d4
	inc de
	ld a, [de]
	ld [hl], a
	pop de
	ret
Jump_353e:
	pop de
	call Call_3545
	jp Jump_3205

Call_3545:
	call Call_3568
	inc de
	push de
	ldh a, [hFFA4]
	and $f0
	swap a
	ld b, a
	ld a, $0f
	sub b
	ld b, a
	ld de, $3ed7
	call Call_357c
	inc de
	ld a, b
	and a
Jump_355e:
	jr z, Jump_3566
	call Call_357c
	dec b
	jr Jump_355e
Jump_3566:
	pop de
	ret

Call_3568:
	ld hl, wD000
	ldh a, [hFFA2]
	and $0f
	ld b, a
	ld c, $00
	add hl, bc
	inc de
	ld a, [de]
	ldh [hFFA4], a
	ld c, a
	ld b, $00
	add hl, bc
	ret

Call_357c:
	ld a, [de]
	ld [hl], a
	ld a, l
	add a, $10
	ld l, a
	ld a, h
	adc a, $00
	ld h, a
	ret

Call_3587:
	ld a, l
	and $0f
	jr nz, Jump_3592
	push bc
	ld bc, $00f0
	add hl, bc
	pop bc
Jump_3592:
	ret

Call_3593:
	ld a, $06
	ldh [rSVBK], a
	ld hl, $9800
	ld de, wD000
	ldh a, [hFFB9]
	and a
	jr z, Jump_35b6
	cp $11
	jr c, Jump_35af
	ldh a, [rSVBK]
	inc a
	ldh [rSVBK], a
	ldh a, [hFFB9]
	and $0f
Jump_35af:
	add a, d
	ld d, a
	dec d
	ld e, $0e
	ld l, $1c
Jump_35b6:
	ld a, $10
	ldh [hFFA6], a
Jump_35ba:
	ld a, $10
	ldh [hFFA5], a
Jump_35be:
	push de
	push hl
	ld a, $12
	call Bankswitch
	ld hl, Data_12_4000
	ld a, [de]
	ld c, a
	cp $3f
	jr nz, Jump_35d8
	ld a, [wC1B3]
	and a
	jr z, Jump_35d8
	ld a, $03
	ld [de], a
	ld c, a
Jump_35d8:
	ld b, $00
	sla c
	rl b
	sla c
	rl b
	sla c
	rl b
	add hl, bc
	push hl
	pop de
	pop hl
	ld b, $02
Jump_35ec:
	ld c, $02
Jump_35ee:
	ld a, $01
	ldh [rVBK], a
	ld a, [de]
	ld [hl], a
	inc de
	xor a
	ldh [rVBK], a
	ld a, [de]
	ld [hli], a
	inc de
	dec c
	jr nz, Jump_35ee
	push bc
	ld bc, $001e
	add hl, bc
	pop bc
	dec b
	jr nz, Jump_35ec
	pop de
	ld a, e
	add a, $10
	ld e, a
	ld a, d
	adc a, $00
	ld d, a
	ldh a, [hFFA5]
	dec a
	ldh [hFFA5], a
	jr nz, Jump_35be
	ld h, $98
	ld a, l
	add a, $02
	and $1f
	ld l, a
	dec d
	inc e
	ld a, e
	cp $10
	jr c, Jump_3636
	and $0f
	ld e, a
	inc d
	ld a, d
	cp $e0
	jr c, Jump_3636
	ldh a, [rSVBK]
	inc a
	ldh [rSVBK], a
	ld d, $d0
Jump_3636:
	ldh a, [hFFA6]
	dec a
	ldh [hFFA6], a
	jp nz, Jump_35ba
	ld a, $00
	ldh [rSVBK], a
	ret

Call_3643:
	ldh a, [hFFB9]
	ld b, a
	ldh a, [hFFC4]
	cp b
	jr c, Jump_365e
	jr z, Jump_364f
	jr Jump_367b
Jump_364f:
	ldh a, [hFFC5]
	ld b, a
	ldh a, [hFFB8]
	and $f8
	cp b
	jr c, Jump_367b
	jr z, Jump_365d
	jr Jump_365e
Jump_365d:
	ret
Jump_365e:
	ldh a, [hFFB9]
	ldh [hFFC4], a
	ld b, a
	ldh a, [hFFB8]
	and $f8
	ldh [hFFC5], a
	bit 3, a
	jr z, Jump_3671
	ld a, $01
	ldh [hFFC8], a
Jump_3671:
	ldh a, [hFFC5]
	and $f0
	swap a
	add a, $0c
	jr Jump_3697
Jump_367b:
	ldh a, [hFFB9]
	ldh [hFFC4], a
	dec a
	ld b, a
	ldh a, [hFFB8]
	and $f8
	ldh [hFFC5], a
	bit 3, a
	jr z, Jump_368f
	ld a, $01
	ldh [hFFC8], a
Jump_368f:
	ldh a, [hFFC5]
	and $f0
	swap a
	add a, $0f
Jump_3697:
	cp $10
	jr c, Jump_36a2
	and $0f
	ldh [hFFC7], a
	inc b
	jr Jump_36a4
Jump_36a2:
	ldh [hFFC7], a
Jump_36a4:
	ld c, $00
	ld hl, wD000
	add hl, bc
	call Call_36b9
	ld a, $02
	ld [wC172], a
	ldh a, [hFFC7]
	sla a
	ldh [hFFC7], a
	ret

Call_36b9:
	ld a, $06
	ldh [rSVBK], a
	ld a, h
	cp $e0
	jr c, Jump_36ca
	sub $10
	ld h, a
	ldh a, [rSVBK]
	inc a
	ldh [rSVBK], a
Jump_36ca:
	ldh a, [hFFC7]
	add a, l
	ld l, a
	ld de, wC120
	ld a, $12
	ld [rROMB], a
	ld a, $10
	ldh [hFFA2], a
Jump_36da:
	push hl
	ld a, [hl]
	ld c, a
	cp $3f
	jr nz, Jump_36eb
	ld a, [wC1B3]
	and a
	jr z, Jump_36eb
	ld a, $03
	ld [hl], a
	ld c, a
Jump_36eb:
	ld b, $00
	sla c
	rl b
	sla c
	rl b
	sla c
	rl b
	ld hl, Data_12_4000
	add hl, bc
	ldh a, [hFFC8]
	sla a
	ld c, a
	ld b, $00
	add hl, bc
	ld a, $02
	ldh [hFFA3], a
Jump_3709:
	ld a, [hli]
	ld [de], a
	inc de
	ld a, [hli]
	ld [de], a
	inc de
	inc hl
	inc hl
	ldh a, [hFFA3]
	dec a
	ldh [hFFA3], a
	jr nz, Jump_3709
	pop hl
	ld a, l
	add a, $10
	ld l, a
	ldh a, [hFFA2]
	dec a
Jump_3720:
	ldh [hFFA2], a
	jr nz, Jump_36da
	ld a, $00
	ldh [rSVBK], a
	ret
Jump_3729:
	ld de, wC130
	ld hl, $9900
	ldh a, [hFFC7]
	ld c, a
	ldh a, [hFFC8]
	add a, c
	ld c, a
	ld b, $00
	add hl, bc
	ld b, $03
Jump_373b:
	ld c, $08
Jump_373d:
	ld a, $01
	ldh [rVBK], a
	ld a, [de]
	ld [hl], a
	inc de
	xor a
	ldh [rVBK], a
	ld a, [de]
	ld [hl], a
	inc de
	ld a, l
	add a, $20
	ld l, a
	dec c
	jr nz, Jump_373d
	inc h
	dec b
	jr nz, Jump_373b
	ld a, $00
	ldh [hFFC8], a
	ret

Call_375a:
	call Call_316b
	ld a, [wC162]
	ld c, a
	ld b, $00
	ld l, c
	ld h, b
	sla c
	rl b
	add hl, bc
	ld c, l
	ld b, h
	ld a, [wC160]
	and a
	jr nz, Jump_377c
	ld a, $10
	call Bankswitch
	ld hl, Data_10_6d02
	jr Jump_3784
Jump_377c:
	ld a, $0d
	call Bankswitch
	ld hl, Data_0d_7bb7
Jump_3784:
	add hl, bc
	ld e, [hl]
	inc hl
	ld d, [hl]
	inc hl
	ld a, [hl]
	call Bankswitch
	call Call_319e
	ld a, $00
	ldh [hFFC8], a
	ldh a, [hFFB8]
	ldh [hFFC5], a
	ldh a, [hFFB9]
	ldh [hFFC4], a
	ldh [hFFC9], a
	ldh [hFFCA], a
	ld a, $80
	ldh [hFFCB], a
	ld a, $0d
	ldh [hFFC7], a
	ld a, $01
	ld [wC181], a
	ret

Call_37ae:
	ld a, [wC162]
	sla a
	ld c, a
	ld b, $00
	ld a, $12
	call Bankswitch
	ld hl, Data_12_4b21
	add hl, bc
	ld e, [hl]
	inc hl
	ld d, [hl]
	call Call_37c6
	ret

Call_37c6:
	ld a, $00
	ldh [hFFA2], a
	ld a, $06
	ldh [rSVBK], a
Jump_37ce:
	ld a, [de]
	cp $ff
	jp z, Jump_38a2
	ldh [hFFA3], a
	push de
	bit 7, a
	jr nz, Jump_3807
	bit 6, a
	jr nz, Jump_37f4
	pop de
	call Call_3568
	inc de
	ldh a, [hFFA3]
	and $3f
	ld b, a
Jump_37e9:
	ld a, [de]
	ld [hli], a
	call Call_3587
	dec b
	jr nz, Jump_37e9
	jp Jump_389e
Jump_37f4:
	pop de
	call Call_3568
	inc de
	ldh a, [hFFA3]
	and $3f
	ld b, a
Jump_37fe:
	call Call_357c
	dec b
	jr nz, Jump_37fe
	jp Jump_389e
Jump_3807:
	ldh a, [hFFA3]
	and $7f
	rst $00
JumpTable_380c:
	dw Jump_382c
	dw Jump_3832
	dw Jump_3838
	dw Jump_383e
	dw Jump_3844
	dw Jump_384a
	dw Jump_3850
	dw Jump_3856
	dw Jump_385c
	dw Jump_3862
	dw Jump_3868
	dw Jump_386e
	dw Jump_3874
	dw Jump_387a
	dw Jump_3880
	dw Jump_388b
Jump_382c:
	pop de
	call Call_32cf
	jr Jump_389e
Jump_3832:
	pop de
	call Call_337a
	jr Jump_389e
Jump_3838:
	pop de
	call Call_33c0
	jr Jump_389e
Jump_383e:
	pop de
	call Call_33e8
	jr Jump_389e
Jump_3844:
	pop de
	call Call_3324
	jr Jump_389e
Jump_384a:
	pop de
	call Call_335a
	jr Jump_389e
Jump_3850:
	pop de
	call Call_345b
	jr Jump_389e
Jump_3856:
	pop de
	call Call_3310
	jr Jump_389e
Jump_385c:
	pop de
	call Call_34b0
	jr Jump_389e
Jump_3862:
	pop de
	call Call_34ca
	jr Jump_389e
Jump_3868:
	pop de
	call Call_34e1
	jr Jump_389e
Jump_386e:
	pop de
	call Call_34f8
	jr Jump_389e
Jump_3874:
	pop de
	call Call_351c
	jr Jump_389e
Jump_387a:
	pop de
	call Call_3545
	jr Jump_389e
Jump_3880:
	pop de
	call Call_3568
	inc de
	push de
	ld de, $3ed9
	jr Jump_3894
Jump_388b:
	pop de
	call Call_3568
	inc de
	push de
	ld de, $3edc
Jump_3894:
	ld b, $03
Jump_3896:
	call Call_357c
	inc de
	dec b
	jr nz, Jump_3896
	pop de
Jump_389e:
	inc de
	jp Jump_37ce
Jump_38a2:
	inc de
	ldh a, [hFFA2]
	inc a
	ldh [hFFA2], a
	ld b, a
	cp $10
	jr nz, Jump_38b1
	ld a, $07
	ldh [rSVBK], a
Jump_38b1:
	ld a, [wC161]
	cp b
	jp nz, Jump_37ce
	ld a, $00
	ldh [rSVBK], a
	ret
Jump_38bd:
	call DisableLCD
	ld a, $00
	ldh [rIE], a
	ldh a, [hFFB8]
	ld [wC175], a
	ldh a, [hFFBA]
	ld [wC176], a
	ld a, $00
	ldh [hFFB6], a
Jump_38d2:
	ld a, $11
	call Bankswitch
	call Call_11_5cd6
	call Call_14aa
	ldh a, [hFFB6]
	cp $05
	jr c, Jump_38d2
	xor a
	ldh [hFFB6], a
	ld a, $03
	ldh [rIE], a
	ld a, $87
	ldh [rLCDC], a
	ld a, $ff
	ld [wDE68], a
	ld hl, hGameState
	inc [hl]
	ret
Jump_38f8:
	ld a, [wC283]
	cp $01
	jr z, Jump_390e
	ld a, [wC1B7]
	and $01
	jr nz, Jump_390e
	ld a, $04
	call Bankswitch
	call Call_04_5096
Jump_390e:
	ld a, $11
	call Bankswitch
	call Call_11_61ad
	ld a, [wC283]
	cp $01
	jr z, Jump_396c
	ldh a, [hJoypadPressed]
	and $08
	jr nz, Jump_392f
	ld a, [wC1B8]
	and a
	ret z
	ldh a, [hJoypadPressed]
	and $01
	jr nz, Jump_3949
	ret
Jump_392f:
	ld a, [wC1B7]
	and $01
	jr z, Jump_3949
	ld a, [wC1AF]
	ld [wC1CE], a
	ld hl, wC163
	inc [hl]
	xor a
	ld [wC1B7], a
	ld a, $04
	ldh [hGameState], a
	ret
Jump_3949:
	ld a, $02
	ld [wC1B7], a
	ld a, $01
	ld [wC1B8], a
	ld a, [wC163]
	ld [wC162], a
	ld a, $03
	ld de, $0008
	call Call_10b2
	ld a, [wC1AF]
	ld [wC1CE], a
	ld hl, hGameState
	inc [hl]
	ret
Jump_396c:
	ldh a, [hJoypadPressed]
	and $0b
	ret z
	ldh a, [hJoypadPressed]
	and $09
	jr nz, Jump_397c
	ld a, $1d
	ldh [hGameState], a
	ret
Jump_397c:
	ld a, $03
	ld de, $0008
	call Call_10b2
	ld a, [wC163]
	sla a
	ld c, a
	ld b, $00
	ld a, $12
	call Bankswitch
	ld hl, Data_12_4cd5
	add hl, bc
	ld e, [hl]
	inc hl
	ld d, [hl]
	ld bc, $0000
Jump_399b:
	ld hl, wD30C
	add hl, bc
	ld a, [de]
	ld [hl], a
	inc de
	ld hl, wD31C
	add hl, bc
	ld a, [de]
	ld [hl], a
	inc de
	inc c
	ld a, c
	cp $05
	jr c, Jump_399b
	ld a, $00
	ld [wC188], a
	ld [wD30A], a
	ld [wC193], a
	ld [wC1B3], a
	ld a, $0a
	ldh [hGameState], a
	ret
Jump_39c2:
	ld a, $11
	call Bankswitch
	call Call_11_6ebb
	ret
Jump_39cb:
	ld a, $11
	call Bankswitch
	call Call_11_6f24
	ld a, $04
	call Bankswitch
	call Call_04_5096
	ldh a, [hJoypadPressed]
	and $01
	jr nz, Jump_39e2
	ret
Jump_39e2:
	ld a, $03
	ld de, $0008
	call Call_10b2
	ld a, [wC162]
	ld [wC163], a
	ld a, $06
	ldh [hGameState], a
	ret

Call_39f5:
	call Bankswitch
	push bc
	ld hl, $4000
	ld de, $8000
	ld bc, $1800
	call Call_1441
	ld a, $01
	ldh [rVBK], a
	ld hl, $5800
	ld de, $8000
	ld bc, $1800
	call Call_1441
	ld a, $00
	ldh [rVBK], a
	pop bc
	ld a, b
	call Bankswitch
	ret
	db $c9, $f4, $f4, $f4, $f4, $f4, $f4, $f4, $d0, $f4, $fe, $f9, $d0, $d0, $f4, $f4
	db $f4, $7a
	ds 22, $f4
	db $d0, $f4, $77, $77, $77, $77, $77, $f4, $f4, $7a
	ds 20, $f4
	db $fe, $f9, $d0, $d0, $f4, $7a
	ds 21, $f4

Call_3a80:
	ld a, [wC1A8]
	cp $02
	jr z, Jump_3a9c
	cp $07
	jr z, Jump_3a9c
	ld a, [wC283]
	cp $01
	jr z, Jump_3a97
	ld de, $3a20
	jr Jump_3a9f
Jump_3a97:
	ld de, $3a40
	jr Jump_3a9f
Jump_3a9c:
	ld de, $3a60
Jump_3a9f:
	ld hl, wC100
	ld b, $20
Jump_3aa4:
	ld a, [de]
	ld [hli], a
	inc de
	dec b
	jr nz, Jump_3aa4
	ld a, $00
	ld [wC180], a
	ret

Call_3ab0:
	ld a, [wC181]
	and a
	ret z
	ld a, [wC180]
	inc a
	ld [wC180], a
	cp $18
	ret c
	ld a, $00
	ld [wC180], a
	ld a, [wC17E]
	and a
	jr nz, Jump_3ad8
	ld a, [wC17D]
	cp $64
	jr nz, Jump_3ad8
	ld a, $71
	ld [wDE68], a
	jr Jump_3af4
Jump_3ad8:
	ld a, [wC17D]
	ld e, a
	ld a, [wC17E]
	or e
	jr nz, Jump_3af4
	ld a, $00
	ld [wC181], a
	ld a, $49
	ldh [hFFF2], a
	ld a, $0b
	call Bankswitch
	call Call_0b_4027
	ret
Jump_3af4:
	ld hl, wC17D
	ld e, [hl]
	inc hl
	ld d, [hl]
	dec de
	ld [hl], d
	dec hl
	ld [hl], e
	ret

Call_3aff:
	call Call_3cef
	ld a, [wC283]
	cp $01
	jr z, Jump_3b3c
	ld hl, wC10B
	call Call_3d04
	ld a, [wC170]
	and a
	jr nz, Jump_3b33
	ld a, [wC160]
	and a
	jr nz, Jump_3b24
	ld a, [wC162]
	cp $34
	jr z, Jump_3b33
	jr Jump_3b2b
Jump_3b24:
	ld a, [wC162]
	cp $62
	jr z, Jump_3b33
Jump_3b2b:
	ld hl, wC111
	call Call_3d0d
	jr Jump_3b3b
Jump_3b33:
	ld hl, wC111
	ld a, $f4
	ld [hli], a
	ld [hli], a
	ld [hl], a
Jump_3b3b:
	ret
Jump_3b3c:
	ld a, [wD32C]
	cp $00
	jr z, Jump_3b85
	cp $70
	jr nz, Jump_3b4f
	ld a, [wD30A]
	ld c, a
	ld d, $78
	jr Jump_3b70
Jump_3b4f:
	and $0f
	jr nz, Jump_3b7e
	ld a, [wD30A]
	cp $1f
	jr nz, Jump_3b5d
	ld c, a
	jr Jump_3b63
Jump_3b5d:
	ld b, a
	ld a, [wD30B]
	xor b
	ld c, a
Jump_3b63:
	ld a, [wD32C]
	bit 4, a
	jr nz, Jump_3b6e
	ld d, $77
	jr Jump_3b70
Jump_3b6e:
	ld d, $78
Jump_3b70:
	ld hl, wC109
	ld b, $05
Jump_3b75:
	rrc c
	jr nc, Jump_3b7a
	ld [hl], d
Jump_3b7a:
	inc hl
	dec b
	jr nz, Jump_3b75
Jump_3b7e:
	ld a, [wD32C]
	dec a
	ld [wD32C], a
Jump_3b85:
	ld a, [wC193]
	and a
	jr z, Jump_3b90
	ld a, $79
	ld [wC10E], a
Jump_3b90:
	ld a, [wC170]
	and a
	jr nz, Jump_3ba4
	ld a, [wC162]
	cp $34
	jr z, Jump_3ba4
	ld hl, wC111
	call Call_3d0d
	ret
Jump_3ba4:
	ld hl, wC111
	ld a, $f4
	ld [hli], a
	ld [hli], a
	ld [hl], a
	ret
	db $24, $12, $10, $24, $16, $14, $04, $10, $12, $04, $14, $16, $9e, $9c

Call_3bbb:
	ld hl, wC107
	call Call_3d04
	ld a, [wC170]
	and a
	jr nz, Jump_3bcd
	ld hl, wC10B
	call Call_3d0d
Jump_3bcd:
	ld a, [wC1A8]
	cp $07
	jr z, Jump_3bd9
	ld hl, wC581
	jr Jump_3bdc
Jump_3bd9:
	ld hl, wC3B0
Jump_3bdc:
	ldh a, [hFFB9]
	ld b, a
	ldh a, [hFFB8]
	ld c, a
	ld a, [hli]
	add a, $10
	ld e, a
	ld a, [hl]
	adc a, $00
	ld d, a
	ld a, e
	sub c
	ld e, a
	ld a, d
	sbc a, b
	cp $01
	jr nc, Jump_3bf9
	ld a, e
	cp $b0
	jr nc, Jump_3bf9
	ret
Jump_3bf9:
	dec hl
	ld a, [wC1A8]
	cp $07
	jr z, Jump_3c06
	ld bc, wC501
	jr Jump_3c09
Jump_3c06:
	ld bc, hFFA7
Jump_3c09:
	ld a, [bc]
	inc bc
	ld e, a
	ld a, [hli]
	sub e
	ld e, a
	ld a, [bc]
	ld d, a
	ld b, $00
	ld a, [hl]
	sbc a, d
	ld d, a
	jr c, Jump_3c2f
Jump_3c18:
	inc b
	ld a, e
	sub $40
	ld e, a
	ld a, d
	sbc a, $00
	ld d, a
	jr nc, Jump_3c18
	ld a, b
	cp $2b
	jr c, Jump_3c2a
	ld a, $2b
Jump_3c2a:
	add a, $78
	ld b, a
	jr Jump_3c4e
Jump_3c2f:
	ld a, d
	xor $ff
	ld d, a
	ld a, e
	xor $ff
	ld e, a
	inc de
Jump_3c38:
	inc b
	ld a, e
	sub $40
	ld e, a
	ld a, d
	sbc a, $00
	ld d, a
	jr nc, Jump_3c38
	ld a, b
	cp $23
	jr c, Jump_3c4a
	ld b, $23
Jump_3c4a:
	ld a, $20
	sub b
	ld b, a
Jump_3c4e:
	ld a, [wC1A8]
	cp $07
	jr z, Jump_3c77
	ld a, [wC589]
	cp $03
	jr z, Jump_3ccd
	cp $04
	jr z, Jump_3ccd
	cp $11
	jr z, Jump_3ccd
	cp $01
	jr z, Jump_3c83
	ld a, [wC58A]
	cp $01
	jr z, Jump_3c7d
	cp $09
	jr z, Jump_3c7d
	cp $0e
	jr z, Jump_3c7d
Jump_3c77:
	ld a, $10
	ldh [hFF97], a
	jr Jump_3c87
Jump_3c7d:
	ld a, $11
	ldh [hFF97], a
	jr Jump_3c87
Jump_3c83:
	ld a, $0f
	ldh [hFF97], a
Jump_3c87:
	push bc
	ld a, [wC58B]
	ld c, a
	ld a, [wC58D]
	add a, c
	ld c, a
	sla a
	add a, c
	ld c, a
	ld b, $00
	ld hl, $3bad
	add hl, bc
	pop bc
	ld c, [hl]
	inc hl
	ld e, l
	ld d, h
	ld a, [wDA6A]
	cpl
	inc a
	add a, c
	ld c, a
	ld a, [wC1A8]
	cp $07
	jr nz, Jump_3cb3
	ld de, $3bb9
	ld c, $23
Jump_3cb3:
	ld hl, wC030
	ldh a, [hFF97]
	ld [hli], a
	ld [hl], b
	inc hl
	ld a, [de]
	ld [hli], a
	inc de
	ld [hl], c
	inc hl
	ld a, b
	add a, $08
	ld b, a
	ldh a, [hFF97]
	ld [hli], a
	ld [hl], b
	inc hl
	ld a, [de]
	ld [hli], a
	ld [hl], c
	ret
Jump_3ccd:
	ld a, b
	add a, $04
	ld b, a
	ld a, [wDA6A]
	cpl
	inc a
	add a, $04
	ld c, a
	ld a, [wC58B]
	xor $02
	swap a
	or c
	ld c, a
	ld hl, wC030
	ld [hl], $10
	inc hl
	ld [hl], b
	inc hl
	ld [hl], $18
	inc hl
	ld [hl], c
	ret

Call_3cef:
	ld de, wC17A
	call Call_3dfb
	ld de, wC34F
	ld hl, wC101
	ld b, $06
Jump_3cfd:
	ld a, [de]
	ld [hli], a
	inc de
	dec b
	jr nz, Jump_3cfd
	ret

Call_3d04:
	ld a, [wC1F2]
	ldh [hFFA5], a
	call Call_3de4
	ret

Call_3d0d:
	ld a, [wC17D]
	ldh [hFFA5], a
	ld a, [wC17E]
	ldh [hFFA4], a
	call Call_3dc5
	ret

Call_3d1b:
	ldh a, [hGameState]
	cp $01
	ret z
	cp $04
	ret z
	cp $17
	ret z
	cp $2d
	ret z
	cp $2c
	ret z
	cp $1c
	ret z
	cp $14
	ret z
	cp $1a
	ret z
	cp $18
	ret z
	cp $38
	ret z
	xor a
	ldh [rVBK], a
	ld de, wC100
	ld a, d
	ldh [rHDMA1], a
	ld a, e
	ldh [rHDMA2], a
	ld a, $98
	ldh [rHDMA3], a
	ld a, $00
	ldh [rHDMA4], a
	ld a, $01
	ldh [rHDMA5], a
	ret

Call_3d54:
	ldh a, [hFFA5]
	ld e, a
	ldh a, [hFFA4]
	ld d, a
	ldh a, [hFFA3]
	ld c, a
	ld b, $00
Jump_3d5f:
	ld a, e
	sub $a0
	ld e, a
	ld a, d
	sbc a, $86
	ld d, a
	ld a, c
	sbc a, $01
	ld c, a
	jr c, Jump_3d79
	ld a, e
	ldh [hFFA5], a
	ld a, d
	ldh [hFFA4], a
	ld a, c
	ldh [hFFA3], a
	inc b
	jr Jump_3d5f
Jump_3d79:
	ld a, b
	add a, $d0
	ld [hli], a
	ldh a, [hFFA5]
	ld e, a
	ldh a, [hFFA4]
	ld d, a
	ldh a, [hFFA3]
	ld c, a
	ld b, $00
Jump_3d88:
	ld a, e
	sub $10
	ld e, a
	ld a, d
	sbc a, $27
	ld d, a
	ld a, c
	sbc a, $00
	ld c, a
	jr c, Jump_3da2
	ld a, e
	ldh [hFFA5], a
	ld a, d
	ldh [hFFA4], a
	ld a, c
	ldh [hFFA3], a
	inc b
	jr Jump_3d88
Jump_3da2:
	ld a, b
	add a, $d0
	ld [hli], a
	ldh a, [hFFA5]
	ld e, a
	ldh a, [hFFA4]
	ld d, a
	ld b, $00
Jump_3dae:
	ld a, e
	sub $e8
	ld e, a
	ld a, d
	sbc a, $03
	ld d, a
	jr c, Jump_3dc1
	ld a, e
	ldh [hFFA5], a
	ld a, d
	ldh [hFFA4], a
	inc b
	jr Jump_3dae
Jump_3dc1:
	ld a, b
	add a, $d0
	ld [hli], a

Call_3dc5:
	ldh a, [hFFA5]
	ld e, a
	ldh a, [hFFA4]
	ld d, a
	ld b, $00
Jump_3dcd:
	ld a, e
	sub $64
	ld e, a
	ld a, d
	sbc a, $00
	ld d, a
	jr c, Jump_3de0
	ld a, e
	ldh [hFFA5], a
	ld a, d
	ldh [hFFA4], a
	inc b
	jr Jump_3dcd
Jump_3de0:
	ld a, b
	add a, $d0
	ld [hli], a

Call_3de4:
	ldh a, [hFFA5]
	ld b, $00
Jump_3de8:
	sub $0a
	jr c, Jump_3df1
	ldh [hFFA5], a
	inc b
	jr Jump_3de8
Jump_3df1:
	ld a, b
	add a, $d0
	ld [hli], a
	ldh a, [hFFA5]
	add a, $d0
	ld [hl], a
	ret

Call_3dfb:
	ld a, [de]
	ldh [hFFA5], a
	inc de
	ld a, [de]
	ldh [hFFA4], a
	inc de
	ld a, [de]
	ldh [hFFA3], a
	ld hl, wC34F
	call Call_3d54
	inc hl
	ld [hl], $d0
	ld hl, wC34F
	ld b, $06
Jump_3e14:
	ld a, [hl]
	cp $d0
	jr nz, Jump_3e1f
	ld [hl], $f4
	inc hl
	dec b
	jr nz, Jump_3e14
Jump_3e1f:
	ret
	db $b0, $7b, $22, $20, $5c, $27, $f0, $5e, $27, $c0, $61, $27, $90, $64, $27
Jump_3e2f:
	ld a, $01
	ldh [rVBK], a
	ldh a, [hFFC4]
	and $f0
	swap a
	or $90
	ld d, a
	ldh a, [hFFC4]
	and $0f
	swap a
	ld e, a
	push de
	ld a, [wC1B0]
	dec a
	ld c, a
	sla a
	add a, c
	ld c, a
	ld b, $00
	ld hl, $3e20
	add hl, bc
	ld c, [hl]
	inc hl
	ld b, [hl]
	inc hl
	ld a, [hl]
	ld [rROMB], a
	ld a, [wC164]
	ld l, a
	ld a, [wC165]
	ld h, a
	add hl, bc
	push hl
	ld bc, $0014
	call Call_1441
	xor a
	ldh [rVBK], a
	pop hl
	ld bc, $fe98
	add hl, bc
	pop de
	ld bc, $0014
	call Call_1441
	ld a, [wC164]
	ld l, a
	ld a, [wC165]
	ld h, a
	ld de, hFFEC
	add hl, de
	ld a, l
	ld [wC164], a
	ld a, h
	ld [wC165], a
	ldh a, [hFFC4]
	sub $02
	cp $80
	jr nc, Jump_3e98
	ld a, $be
Jump_3e98:
	ldh [hFFC4], a
	xor a
	ld [wC172], a
	ret
	db $05, $07, $06, $08, $22, $07, $23, $08, $28, $29, $2a, $2b, $07, $2c, $2d, $09
	db $0c, $0a, $0d, $0b, $0e, $0f, $10, $11, $03, $03, $13, $03, $13, $14, $12, $14
	db $15, $03, $17, $16, $03, $03, $17, $32, $33, $35, $34, $48, $49, $4b, $4a, $4b
	db $46, $47, $44, $4d, $45, $4f, $50, $51, $52, $53, $90, $91, $92, $8f, $94, $94
	ds 289, $00
