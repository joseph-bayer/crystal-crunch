_GetEggDrawForm::
; The form byte to draw an egg with: the pattern its inner mon's species and form pick (from
; SpecialEggPatterns) plus the egg's own shiny bit. The stored byte is never changed.
; in: hl = the egg's party_struct
; out: a = the form byte; bc, de and hl preserved
	assert MON_SPECIES == 0
	assert EGG_PLAIN_PATTERN == 0
	assert NUM_EGG_PATTERNS - 1 <= FORM_MASK, "egg patterns must fit in FORM_MASK"
	push bc
	push de
	push hl
	ld bc, MON_FORM
	add hl, bc
	ld b, [hl] ; b = the stored form byte
	pop hl
	push hl
	ld a, [hl] ; the species inside
	call GetPokemonIndexFromID
	ld d, h
	ld e, l ; de = its 16-bit index
	ld hl, SpecialEggPatterns
.loop
	ld a, [hli]
	ld c, a
	or [hl]
	jr z, .got_pattern ; the end: a = EGG_PLAIN_PATTERN
	ld a, [hli]
	cp d
	jr nz, .next_species
	ld a, c
	cp e
	jr nz, .next_species
	ld a, [hli] ; the form this row is for
	cp EGG_PATTERN_ANY_FORM
	jr z, .found
	ld c, a
	ld a, b
	and FORM_MASK
	cp c
	jr nz, .next_form
.found
	ld a, [hl]
	jr .got_pattern

.next_species
	inc hl
.next_form
	inc hl
	jr .loop

.got_pattern
	ld c, a
	ld a, b
	and SHINY_MASK
	or c
	pop hl
	pop de
	pop bc
	ret

SpecialEggPatterns:
; Eggs drawn with a pattern of their own, by the inner mon's 16-bit species index and form
; (EGG_PATTERN_ANY_FORM for every form). The first matching row wins. Any other egg uses
; EGG_PLAIN_PATTERN. Each pattern needs a row in the EGG tables listed in adding_cosmetic_forms.md.
	dw ELEKID
	db EGG_PATTERN_ANY_FORM, EGG_ELEKID_PATTERN
	dw TOGEPI ; Elekid's pattern on a Togepi: its egg looks like an Elekid's
	db TOGEPI_ELEKID_FORM, EGG_ELEKID_PATTERN
	dw TOGEPI
	db EGG_PATTERN_ANY_FORM, EGG_TOGEPI_PATTERN
	dw PICHU
	db EGG_PATTERN_ANY_FORM, EGG_PICHU_PATTERN
	dw CLEFFA
	db EGG_PATTERN_ANY_FORM, EGG_CLEFFA_PATTERN
	dw IGGLYBUFF
	db EGG_PATTERN_ANY_FORM, EGG_IGGLYBUFF_PATTERN
	dw SMOOCHUM
	db EGG_PATTERN_ANY_FORM, EGG_SMOOCHUM_PATTERN
	dw MAGBY
	db EGG_PATTERN_ANY_FORM, EGG_MAGBY_PATTERN
	dw TYROGUE
	db EGG_PATTERN_ANY_FORM, EGG_TYROGUE_PATTERN
	dw 0 ; end
