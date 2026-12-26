DrawKrisPackGFX:
	ld hl, PackFGFXPointers
	add hl, de
	add hl, de
	ld a, [hli]
	ld d, [hl]
	ld e, a
	ld hl, vTiles2 tile $50
	lb bc, BANK(PackFGFX), 15
	jmp Request2bpp

PackFGFXPointers:
; entries correspond to *_POCKET constants
	table_width 2
	dw PackFGFX + (15 tiles) * 1 ; ITEM_POCKET
	dw PackFGFX + (15 tiles) * 3 ; BALL_POCKET
	dw PackFGFX + (15 tiles) * 0 ; KEY_ITEM_POCKET
	dw PackFGFX + (15 tiles) * 2 ; TM_HM_POCKET
	dw PackFGFX + (15 tiles) * 4 ; BERRY_POCKET
	assert_table_length NUM_POCKETS

PackFGFX:
INCBIN "gfx/pack/pack_f.2bpp"
