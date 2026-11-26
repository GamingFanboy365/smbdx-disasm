; dwb: a 3-byte far pointer (address, bank) as used by rst FarCall/FarJumpTable
MACRO dwb
	dw \1
	db BANK(\1)
ENDM
