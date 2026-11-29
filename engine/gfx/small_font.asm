; The small font: 4x8 characters, two to a tile (SMALL_FONT_* in constants/gfx_constants.asm).
; Blackjack draws its sidebar and title with it, with its own drawing code; the Pokégear draws its
; map card's names and the JUGGLER card's text with SmallFont_DrawLines.

SmallFontGFX::
INCBIN "gfx/blackjack/small_font.1bpp"
SmallFontGFXEnd::
	assert SmallFontGFXEnd - SmallFontGFX == SMALL_FONT_TILES * TILE_HEIGHT

SmallFont_Glyph::
; The small font's character for the normal font's character a: a space, a digit, a capital, the
; cursor, "?", "'", "." or "-"
	cp " "
	jr z, .space
	cp "-"
	jr z, .hyphen
	cp "▶"
	jr z, .cursor
	cp "?"
	jr z, .question
	cp "'"
	jr z, .apostrophe
	cp "."
	jr z, .period
	cp "0"
	jr nc, .digit
	sub "A" - SMALL_FONT_A
	ret

.cursor
	ld a, SMALL_FONT_CURSOR
	ret

.question
	ld a, SMALL_FONT_QUESTION
	ret

.apostrophe
	ld a, SMALL_FONT_APOSTROPHE
	ret

.period
	ld a, SMALL_FONT_PERIOD
	ret

.hyphen
	ld a, SMALL_FONT_HYPHEN
	ret

.digit
	sub "0" - SMALL_FONT_0
	ret

.space
	assert SMALL_FONT_SPACE == 0
	xor a
	ret

SmallFont_DrawLines::
; The text at de, b lines of it, into VRAM at hl (in the bank rVBK has), each line SMALL_FONT_LINE_TILES
; tiles after the last, two letters to a tile. A line ends at "@", which blanks the lines after it,
; or where the text breaks (<BSP> or <WBR>). c = 0 draws black on white, $ff white on black.
.line
	push bc
	push hl
	ld hl, wSmallFontGlyphs
	ld b, SMALL_FONT_LINE_TILES * 2
.glyph
	ld a, [de]
	cp "@"
	jr z, .space
	cp "<BSP>"
	jr z, .space
	cp "<WBR>"
	jr z, .space
	inc de
	call SmallFont_Glyph
	jr .got_glyph

.space
	xor a ; SMALL_FONT_SPACE
.got_glyph
	ld [hli], a
	dec b
	jr nz, .glyph
	ld a, [de]
	cp "@"
	jr z, .draw
	inc de ; past the break
.draw
	pop hl
	pop bc
	push bc
	push de
	push hl
	ld de, wSmallFontGlyphs
	ld hl, wSmallFontLine
	ld b, SMALL_FONT_LINE_TILES
.tile
	push bc
	ld b, 0 ; the row
.row
; the left letter's row in the high nibble, the right letter's in the low
	ld a, [de]
	call .GlyphRow
	push af
	inc de
	ld a, [de]
	dec de
	call .GlyphRow
	swap a
	ld b, a
	pop af
	or b
	xor c
	ld [hli], a
	; b was the row
	ld a, l
	sub LOW(wSmallFontLine)
	and TILE_HEIGHT - 1
	ld b, a
	jr nz, .row
	inc de
	inc de
	pop bc
	dec b
	jr nz, .tile
	pop hl
	push hl
	ld de, wSmallFontLine
	lb bc, BANK(@), SMALL_FONT_LINE_TILES
	call Get1bpp
	pop hl
	ld bc, SMALL_FONT_LINE_TILES tiles
	add hl, bc
	pop de
	pop bc
	dec b
	jr nz, .line
	ret

.GlyphRow:
; a = row b of the small font's letter a, in the high nibble. Keeps bc, de and hl.
	push hl
	push af
	srl a ; two letters to a tile
	add a
	add a
	add a
	add b
	add LOW(SmallFontGFX)
	ld l, a
	adc HIGH(SmallFontGFX)
	sub l
	ld h, a
	pop af
	bit 0, a
	ld a, [hl]
	jr z, .left_half
	swap a
.left_half
	and $f0
	pop hl
	ret
