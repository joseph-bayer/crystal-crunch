INCLUDE "engine/gfx/sgb_layouts.asm"

DEF SHINY_ATK_MASK EQU %0010
DEF SHINY_DEF_DV EQU 10
DEF SHINY_SPD_DV EQU 10
DEF SHINY_SPC_DV EQU 10

CheckShininess:
; Check if a mon is shiny by Form at bc.
; Return carry if shiny.

	ld a, [bc]
	and SHINY_MASK
	jr z, .not_shiny

; shiny
	scf
	ret

.not_shiny
	and a
	ret

Unused_CheckShininess:
; Return carry if the DVs at hl are all 10 or higher.

; Attack
	ld a, [hl]
	cp 10 << 4
	jr c, .not_shiny

; Defense
	ld a, [hli]
	and %1111
	cp 10
	jr c, .not_shiny

; Speed
	ld a, [hl]
	cp 10 << 4
	jr c, .not_shiny

; Special
	ld a, [hl]
	and %1111
	cp 10
	jr c, .not_shiny

; shiny
	scf
	ret

.not_shiny
	and a
	ret

InitPartyMenuPalettes:
	ld hl, PalPacket_PartyMenu + 1
	call CopyFourPalettes
	call InitPartyMenuOBPals
	call InitPartyMenuMonOBPals
	jmp WipeAttrmap

; SGB layout for SCGB_PARTY_MENU_HP_BARS
SGB_ApplyPartyMenuHPPals:
	ld hl, wHPPals
	ld a, [wSGBPals]
	ld e, a
	ld d, 0
	add hl, de
	ld e, l
	ld d, h
	ld a, [de]
	and a
	ld e, $5
	jr z, .okay
	dec a
	ld e, $a
	jr z, .okay
	ld e, $f
.okay
	push de
	ld hl, wSGBPals + 10
	ld bc, $6
	ld a, [wSGBPals]
	rst AddNTimes
	pop de
	ld [hl], e
	ret

LoadTrainerClassPaletteAsNthBGPal:
	ld a, [wTrainerClass]
	call GetTrainerPalettePointer
	ld a, e
	jr LoadNthMiddleBGPal

LoadMonPaletteAsNthBGPal:
	ld a, [wCurPartySpecies]
	call GetMonPalettePointer
	ld a, e
	bit 7, a
	jr z, LoadNthMiddleBGPal
	and $7f
	inc hl
	inc hl
	inc hl
	inc hl

LoadNthMiddleBGPal:
	push hl
	ld hl, wBGPals1
	ld de, 1 palettes
.loop
	and a
	jr z, .got_addr
	add hl, de
	dec a
	jr .loop

.got_addr
	ld e, l
	ld d, h
	pop hl
	jmp LoadPalette_White_Col1_Col2_Black

ApplyHPBarPals:
	ld a, [wWhichHPBar]
	and a
	jr z, .Enemy
	cp $1 ; no-optimize a == 1 (a is still needed for the cp $2 below)
	jr z, .Player
	cp $2
	jr z, .PartyMenu
	ret

.Enemy:
	ld de, wBGPals2 palette PAL_BATTLE_BG_ENEMY_HP color 1
	jr .okay

.Player:
	ld de, wBGPals2 palette PAL_BATTLE_BG_PLAYER_HP color 1

.okay
	ld l, c
	ld h, $0
	add hl, hl
	add hl, hl
	ld bc, HPBarPals
	add hl, bc
	ld bc, 4
	ld a, BANK(wBGPals2)
	call FarCopyWRAM
	ld a, TRUE
	ldh [hCGBPalUpdate], a
	ret

.PartyMenu:
	ld e, c
	inc e
	hlcoord 11, 1, wAttrmap
	ld bc, 2 * SCREEN_WIDTH
	ld a, [wCurPartyMon]
.loop
	and a
	jr z, .done
	add hl, bc
	dec a
	jr .loop

.done
	lb bc, 2, 8
	ld a, e
	jmp FillBoxCGB

LoadStatsScreenPals:
	call CheckCGB
	ret z
	ld hl, StatsScreenPals
	ld b, 0
	dec c
	add hl, bc
	add hl, bc
	ldh a, [rWBK]
	push af
	ld a, BANK(wBGPals1)
	ldh [rWBK], a
	ld a, [hli]
	ld [wBGPals1 palette 0], a
	ld [wBGPals1 palette 2], a
	ld a, [hl]
	ld [wBGPals1 palette 0 + 1], a
	ld [wBGPals1 palette 2 + 1], a
	; palette 2's bar colours: the EXP bar's, or the Hidden Power bar's on its page
	ld a, c
	cp PURPLE_PAGE - 1
	ld hl, ExpBarPalette
	jr nz, .got_bar_colors
	ld hl, HiddenPowerBarPalette
.got_bar_colors
	ld de, wBGPals1 palette 2 + 1 * COLOR_SIZE
	ld bc, 2 * COLOR_SIZE
	rst CopyBytes
	pop af
	ldh [rWBK], a
	call ApplyPals
	ld a, $1
	ret

LoadMailPalettes:
	ld l, e
	ld h, 0
	add hl, hl
	add hl, hl
	add hl, hl
	ld de, .MailPals
	add hl, de
	call CheckCGB
	jr nz, .cgb
	push hl
	ld hl, PalPacket_Pal01
	ld de, wSGBPals
	ld bc, PALPACKET_LENGTH
	rst CopyBytes
	pop hl
	inc hl
	inc hl
	ld a, [hli]
	ld [wSGBPals + 3], a
	ld a, [hli]
	ld [wSGBPals + 4], a
	ld a, [hli]
	ld [wSGBPals + 5], a
	ld a, [hl]
	ld [wSGBPals + 6], a
	ld hl, wSGBPals
	call PushSGBPals
	ld hl, BlkPacket_AllPal0
	jmp PushSGBPals

.cgb
	ld de, wBGPals1
	ld bc, 1 palettes
	ld a, BANK(wBGPals1)
	call FarCopyWRAM
	call ApplyPals
	call WipeAttrmap
	jmp ApplyAttrmap

.MailPals:
INCLUDE "gfx/mail/mail.pal"

INCLUDE "engine/gfx/cgb_layouts.asm"

CopyFourPalettes:
	ld de, wBGPals1
	ld c, 4

CopyPalettes:
.loop
	push bc
	ld a, [hli]
	push hl
	call GetPredefPal
	call LoadHLPaletteIntoDE
	pop hl
	inc hl
	pop bc
	dec c
	jr nz, .loop
	ret

GetPredefPal:
	ld l, a
	ld h, 0
	add hl, hl
	add hl, hl
	add hl, hl
	ld bc, PredefPals
	add hl, bc
	ret

LoadHLPaletteIntoDE:
	ld c, 1 palettes
LoadHLBytesIntoDE:
	ldh a, [rWBK]
	push af
	ld a, BANK(wOBPals1)
	ldh [rWBK], a
.loop
	ld a, [hli]
	ld [de], a
	inc de
	dec c
	jr nz, .loop
	pop af
	ldh [rWBK], a
	ret

LoadPalette_White_Col1_Col2_Black:
	ldh a, [rWBK]
	push af
	ld a, BANK(wBGPals1)
	ldh [rWBK], a

	ld a, LOW(PALRGB_WHITE)
	ld [de], a
	inc de
	ld a, HIGH(PALRGB_WHITE)
	ld [de], a
	inc de

	ld c, 2 * COLOR_SIZE
.loop
	ld a, [hli]
	ld [de], a
	inc de
	dec c
	jr nz, .loop

	xor a
	ld [de], a
	inc de
	ld [de], a
	inc de

	pop af
	ldh [rWBK], a
	ret

FillBoxCGB:
.row
	push bc
	push hl
.col
	ld [hli], a
	dec c
	jr nz, .col
	pop hl
	ld bc, SCREEN_WIDTH
	add hl, bc
	pop bc
	dec b
	jr nz, .row
	ret

ResetBGPals:
	push af
	push bc
	push de
	push hl

	ldh a, [rWBK]
	push af
	ld a, BANK(wBGPals1)
	ldh [rWBK], a

	ld hl, wBGPals1
	ld c, 1 palettes
.loop
	ld a, $ff
	ld [hli], a
	ld [hli], a
	ld [hli], a
	ld [hli], a
	xor a
	ld [hli], a
	ld [hli], a
	ld [hli], a
	ld [hli], a
	dec c
	jr nz, .loop

	pop af
	ldh [rWBK], a

	pop hl
	pop de
	pop bc
	pop af
	ret

WipeAttrmap:
	hlcoord 0, 0, wAttrmap
	ld bc, SCREEN_AREA
	xor a
	jmp ByteFill

ApplyPals:
	ld hl, wBGPals1
	ld de, wBGPals2
	ld bc, 16 palettes
	ld a, BANK(wGBCPalettes)
	jmp FarCopyWRAM

ApplyAttrmap:
	ldh a, [rLCDC]
	bit B_LCDC_ENABLE, a
	jr z, .UpdateVBank1
	ldh a, [hBGMapMode]
	push af
	ld a, $2
	ldh [hBGMapMode], a
	call DelayFrame
	call DelayFrame
	call DelayFrame
	call DelayFrame
	pop af
	ldh [hBGMapMode], a
	ret

.UpdateVBank1:
	hlcoord 0, 0, wAttrmap
	debgcoord 0, 0
	ld b, SCREEN_HEIGHT
	ld a, $1
	ldh [rVBK], a
.row
	ld c, SCREEN_WIDTH
.col
	ld a, [hli]
	ld [de], a
	inc de
	dec c
	jr nz, .col
	ld a, TILEMAP_WIDTH - SCREEN_WIDTH
	add e
	jr nc, .okay
	inc d
.okay
	ld e, a
	dec b
	jr nz, .row
	xor a
	ldh [rVBK], a
	ret

; CGB layout for SCGB_PARTY_MENU_HP_BARS
CGB_ApplyPartyMenuHPPals:
	ld hl, wHPPals
	ld a, [wSGBPals]
	ld e, a
	ld d, 0
	add hl, de
	ld e, l
	ld d, h
	ld a, [de]
	inc a
	ld e, a
	hlcoord 11, 2, wAttrmap
	ld bc, 2 * SCREEN_WIDTH
	ld a, [wSGBPals]
.loop
	and a
	jr z, .done
	add hl, bc
	dec a
	jr .loop
.done
	lb bc, 2, 8
	ld a, e
	jmp FillBoxCGB

InitPartyMenuOBPals:
	ld hl, PartyMenuOBPals
	ld de, wOBPals1
	ld bc, 8 palettes
	ld a, BANK(wOBPals1)
	jmp FarCopyWRAM

GetMonIconPaletteOrder::
; How this mon's two colors should be arranged into an icon palette.
; in: a = species ID, bc = address of its form byte
; out: a = ICON_PAL_*. Preserves bc, de, hl.
	push hl
	push de
	push bc
	push af
	ld a, [bc]
	and FORM_MASK
	ld b, a ; b = the form
	pop af ; a = the species
	push bc
	call GetPokemonIndexFromID
	pop bc
	ld d, h
	ld e, l ; de = the species index

; A form only appears here when it wants something different from its species, so this list stays
; short and a scan is cheaper than a second table indexed by every species.
	ld hl, IconPaletteOrderForms
.form_loop
	ld a, [hli]
	ld c, a ; the low byte of the entry's species
	or [hl]
	jr z, .by_species ; the terminator, 0
	ld a, [hli]
	cp d
	jr nz, .skip_form_entry
	ld a, c
	cp e
	jr nz, .skip_form_entry
	ld a, [hli]
	cp b
	jr z, .found
	inc hl ; step over the order
	jr .form_loop

.skip_form_entry
	inc hl ; step over the form
	inc hl ; and the order
	jr .form_loop

.by_species
; One byte per species, so index straight in. Eggs carry a negative index and land on the padding
; rows ahead of the label rather than off the front of the table.
	ld h, d
	ld l, e
	dec hl ; the table starts at species index 1
	ld de, IconPaletteOrders
	add hl, de
	ld a, BANK(IconPaletteOrders)
	call GetFarByte
	jr .got_order

.found
	ld a, [hl]
.got_order
	pop bc
	pop de
	pop hl
	ret

GetArrangedMonIconColors::
; The two colors an icon should draw with, after this mon's ICON_PAL_* arrangement is applied.
; in: a = species ID, bc = address of its form byte, its shiny bit included
; out: bc = the color for the light slot, de = the color for the dark slot
	push bc
	push af
	call GetMonIconPaletteOrder
	bit ICON_PAL_INK_F, a
	jr nz, .ink
	ld e, a
	pop af
	pop bc
	push de
	call GetMonNormalOrShinyPalettePointer ; hl = this mon's two colors
	pop de
	ld d, e ; d = the order, until the dark color needs the register

	push hl
	bit ICON_PAL_SWAP_F, d
	jr z, .light_at_hl
	inc hl
	inc hl
.light_at_hl
	ld a, [hli]
	ld c, a
	ld b, [hl]
	pop hl

	bit ICON_PAL_OFFWHITE_F, d
	jr z, .got_light
	ld bc, PALRGB_ICON_LIGHT
.got_light
	bit ICON_PAL_SWAP_F, d
	jr nz, .dark_at_hl ; swapped, so the dark slot wants color 1, still at hl
	inc hl
	inc hl
.dark_at_hl
	ld a, [hli]
	ld e, a
	ld d, [hl]
	ret

.ink
	pop af
	pop bc
	ld a, [bc]
	and SHINY_MASK
	ld de, PALRGB_ICON_INK
	jr z, .got_ink
	ld de, PALRGB_ICON_SHINY_INK
.got_ink
	ld bc, PALRGB_ICON_LIGHT
	ret

GetArrangedOverworldMonColors::
; GetArrangedMonIconColors for a wandering or following mon: the same, except that a shiny drawn
; in ICON_PAL_INK takes the overworld's darker navy.
; in: a = species ID, bc = address of its form byte, its shiny bit included
; out: bc = the color for the light slot, de = the color for the dark slot
	assert PALRGB_ICON_SHINY_INK != PALRGB_ICON_INK
	call GetArrangedMonIconColors
	ld a, e
	cp LOW(PALRGB_ICON_SHINY_INK)
	ret nz
	ld a, d
	cp HIGH(PALRGB_ICON_SHINY_INK)
	ret nz
	ld de, PALRGB_OW_SHINY_INK
	ret

GetShinyIcon::
; The icon a shiny mon shows: "<ALT_SHINY>" when it draws in its alternate colors, "⁂" otherwise.
; in: a = species ID, bc = address of its form byte (shiny)
; out: a = the icon's tile. Preserves bc, de and hl.
	push hl
	call GetMonNormalOrShinyPalettePointer
	ld a, l
	cp LOW(wAltShinyColors)
	jr nz, .ordinary
	ld a, h
	cp HIGH(wAltShinyColors)
	jr nz, .ordinary ; only an alternate shiny's colors come back in wAltShinyColors
	ld a, "<ALT_SHINY>"
	pop hl
	ret

.ordinary
	ld a, "⁂"
	pop hl
	ret

GetMonPicColors::
; The two colors a mon's pic draws with, in its palette's own order (no icon arrangement).
; in: a = species ID, bc = address of its form byte, its shiny bit included
; out: bc = color 1 (the light one), de = color 2 (the dark one)
	call GetMonNormalOrShinyPalettePointer ; hl = this mon's two colors
	ld a, [hli]
	ld c, a
	ld a, [hli]
	ld b, a
	ld a, [hli]
	ld e, a
	ld d, [hl]
	ret

LoadMonIconOBPal::
; Load one mon's own colors into one OBJ palette, bookended white and black.
; in: a = species ID, bc = address of its form byte, e = which OBJ palette (0-7)
	push de
	call GetArrangedMonIconColors ; bc = light, de = dark
	pop hl ; l = the palette to write

	ld a, l
	add a
	add a
	add a ; a palette is 8 bytes
	add LOW(wOBPals1)
	ld l, a
	adc HIGH(wOBPals1)
	sub l
	ld h, a
	; fallthrough

WriteIconPalette::
; Write white / the light color / the dark color / black to one palette.
; in: hl = destination, bc = the light color, de = the dark color
; Switches to the palette WRAM bank itself, so read any source out of another bank first.
	ldh a, [rWBK]
	push af
	ld a, BANK(wOBPals1)
	ldh [rWBK], a

	ld a, LOW(PALRGB_WHITE)
	ld [hli], a
	ld a, HIGH(PALRGB_WHITE)
	ld [hli], a
	ld a, c
	ld [hli], a
	ld a, b
	ld [hli], a
	ld a, e
	ld [hli], a
	ld a, d
	ld [hli], a
	xor a
	ld [hli], a
	ld [hl], a

	pop af
	ldh [rWBK], a
	ret

INCLUDE "data/pokemon/icon_palette_order.asm"

InitPartyMenuMonOBPals:
; Give each party slot the OBJ palette matching its own number, holding that mon's own two
; colors -- the same pair its battle sprite uses, form and shininess included. Icons then look
; like the mon rather than picking from eight shared colors.
; Run this after InitPartyMenuOBPals, which is what leaves palettes 6 and 7 sane.
	call LoadHeldItemOBPal

	ld a, [wPartyCount]
	and a
	ret z
	ld d, a ; how many slots to color
	ld e, 0 ; the slot being colored
.loop
	push de

	ld a, e
	add LOW(wPartySpecies)
	ld l, a
	adc HIGH(wPartySpecies)
	sub l
	ld h, a
	ld a, [hl]
	push af ; the species, EGG for an egg

	ld a, e
	ld hl, wPartyMon1
	call GetPartyLocation
	pop af
	push af
	call GetMonDrawForm ; an egg's pattern or the mon's own form, its shiny bit included
	ld [wForm], a
	ld bc, wForm
	pop af

	pop de
	push de
	call LoadMonIconOBPal ; e already names the palette this slot owns

	pop de
	inc e
	dec d
	jr nz, .loop
	ret

LoadHeldItemOBPal::
; The party menu's held-item red, in OBJ palette PARTY_MENU_ITEM_PAL. The Pokegear map's and the Fly
; map's GIFTS view mark their trainers with it too.
	ld hl, PartyMenuOBPals ; palette 0 is the red the held-item indicator wants
	ld de, wOBPals1 palette PARTY_MENU_ITEM_PAL
	ld bc, 1 palettes
	ld a, BANK(wOBPals1)
	jmp FarCopyWRAM

SetFirstOBJPalette::
; input: e must contain the offset of the selected palette from PartyMenuOBPals
	ld hl, PartyMenuOBPals
	ld d, 0
	add hl, de
	ld de, wOBPals1
	ld bc, 1 palettes
	ld a, BANK(wOBPals1)
	call FarCopyWRAM
	ld a, TRUE
	ldh [hCGBPalUpdate], a
	jmp ApplyPals

SetSecondOBJPalette::
; input: e must contain the offset of the selected palette from PartyMenuOBPals
	ld hl, PartyMenuOBPals
	ld d, 0
	add hl, de
	ld de, wOBPals1 palette 1
	ld bc, 1 palettes
	ld a, BANK(wOBPals1)
	call FarCopyWRAM
	ld a, TRUE
	ldh [hCGBPalUpdate], a
	jmp ApplyPals

GetBattlemonBackpicPalettePointer:
	push de
	farcall GetPartyMonForm
	ld c, l
	ld b, h
	ld a, [wTempBattleMonSpecies]
	call GetPlayerOrMonPalettePointer
	pop de
	ret

GetEnemyFrontpicPalettePointer:
	push de
	farcall GetEnemyMonForm
	ld c, l
	ld b, h
	ld a, [wTempEnemyMonSpecies]
	call GetFrontpicPalettePointer
	pop de
	ret

GetPlayerOrMonPalettePointer:
	and a
	jr nz, GetMonNormalOrShinyPalettePointer
	; the catching tutorial's Dude isn't the player
	ld a, [wBattleType]
	cp BATTLETYPE_TUTORIAL
	ld hl, PlayerPalette
	ret z
	farjp LoadPlayerPicColors

GetFrontpicPalettePointer:
	and a
	jr nz, GetMonNormalOrShinyPalettePointer
	ld a, [wTrainerClass]

GetTrainerPalettePointer:
	ld l, a
	ld h, 0
	add hl, hl
	add hl, hl
	ld bc, TrainerPalettes
	add hl, bc
	ret

BattleObjectPals:
INCLUDE "gfx/battle_anims/battle_anims.pal"

GetMonPalettePointer:
	call GetPokemonIndexFromID
	; palettes are 8 bytes each (2 normal colors, 2 shiny colors. Each color is 2 bytes)
	add hl, hl ; * 2
	add hl, hl ; * 4
	add hl, hl ; * 8
	ld bc, PokemonPalettes
	add hl, bc
	ret

GetMonNormalOrShinyPalettePointer:
; in: a = 8bit mon species id, bc = form address
; out: hl = the two colors this mon draws with: normal, shiny, or its alternate shiny. A form's
; colors are a copy in wFormColors and an alternate shiny's a copy in wAltShinyColors, each
; overwritten by the next lookup that needs it.
	push af
	call .NormalOrShiny
	pop af
	push af
	ld a, [bc]
	or ~(SHINY_MASK | ALT_SHINY_MASK)
	inc a ; zero only if both bits were set
	jr z, .alternate
	pop af
	ret

.alternate
; Its species' row in AltShinyPalettes, if it has one; otherwise the ordinary shiny colors stand.
	pop af
	push hl
	push bc
	push de
	call GetPokemonIndexFromID
	ld d, h
	ld e, l ; de = its species index
	ld hl, AltShinyPalettes
.alt_loop
	push hl
	ld a, BANK(AltShinyPalettes)
	call GetFarWord ; hl = this row's species index
	ld a, h
	or l
	jr z, .no_alternate ; the end
	ld a, h
	cp d
	jr nz, .next_alt
	ld a, l
	cp e
	jr z, .got_alternate
.next_alt
	pop hl
	ld bc, 2 + 2 * COLOR_SIZE
	add hl, bc
	jr .alt_loop

.got_alternate
; The table is in a bank of its own, so its colors are copied to where any bank can read them.
	pop hl
	inc hl
	inc hl
	ld de, wAltShinyColors
	ld bc, 2 * COLOR_SIZE
	ld a, BANK(AltShinyPalettes)
	call FarCopyBytes
	pop de
	pop bc
	pop af ; drop the shiny colors
	ld hl, wAltShinyColors
	ret

.no_alternate
	pop hl
	pop de
	pop bc
	pop hl
	ret

.NormalOrShiny:
	push af
	push de
	call GetPokemonIndexFromID
	; hl now contains the Pokemon index
	dec hl ; The palette form pointers table is 0-indexed, so decrement by 1
	add hl, hl ; multiply by 2 for table_width 2

	; Load the base address of the form pointer table
	ld de, CosmeticFormPalettePointersTable

	; HL = mon index * 4 + base address of form palette pointer table. It now points to the form palette pointer for this mon
	add hl, de
	ld a, BANK(CosmeticFormPalettePointersTable)
	call GetFarWord
	; hl now has pointer to form palette pointer table

	; Check if we got a null pointer (0) - means no cosmetic forms
	ld a, h
	or l
	jr nz, .has_cosmetic_form_with_alternate_palette

	; fallthrough
.is_formless_mon
	pop de
	pop af
	push bc
	call GetMonPalettePointer
	pop bc
	jr .done
.has_cosmetic_form_with_alternate_palette
	pop de
	pop af
	push bc
	push de
	ld d, h
	ld e, l

	ld a, [bc]
	and FORM_MASK
	ld l, a
	ld h, 0
	; palettes are 8 bytes each (2 normal colors, 2 shiny colors. Each color is 2 bytes)
	add hl, hl ; * 2
	add hl, hl ; * 4
	add hl, hl ; * 8
	add hl, de ; add base address of form palette table
; The per-form tables are in a bank of their own, so this form's row is copied to where any bank
; can read it.
	ld de, wFormColors
	ld bc, 2 * 2 * COLOR_SIZE
	ld a, BANK(CosmeticFormPalettes)
	call FarCopyBytes
	ld hl, wFormColors
	pop de
	pop bc

.done
	push hl
	call CheckShininess
	pop hl
	ret nc
rept 4
	inc hl
endr
	ret

PushSGBPals:
	ld a, [wJoypadDisable]
	push af
	set JOYPAD_DISABLE_SGB_TRANSFER_F, a
	ld [wJoypadDisable], a
	call _PushSGBPals
	pop af
	ld [wJoypadDisable], a
	ret

_PushSGBPals:
	ld a, [hl]
	and $7
	ret z
	ld b, a
.loop
	push bc
	xor a
	ldh [rJOYP], a
	ld a, $30
	ldh [rJOYP], a
	ld b, $10
.loop2
	ld e, $8
	ld a, [hli]
	ld d, a
.loop3
	bit 0, d
	ld a, $10
	jr nz, .okay
	ld a, $20
.okay
	ldh [rJOYP], a
	ld a, $30
	ldh [rJOYP], a
	rr d
	dec e
	jr nz, .loop3
	dec b
	jr nz, .loop2
	ld a, $20
	ldh [rJOYP], a
	ld a, $30
	ldh [rJOYP], a
	call SGBDelayCycles
	pop bc
	dec b
	jr nz, .loop
	ret

InitSGBBorder:
	call CheckCGB
	ret nz

; SGB/DMG only
	di
	ld a, [wJoypadDisable]
	push af
	set JOYPAD_DISABLE_SGB_TRANSFER_F, a
	ld [wJoypadDisable], a

	xor a
	ldh [rJOYP], a
	ldh [hSGB], a
	call PushSGBBorderPalsAndWait
	jr nc, .skip
	ld a, $1
	ldh [hSGB], a
	call _InitSGBBorderPals
	call SGBBorder_PushBGPals
	call SGBDelayCycles
	call SGB_ClearVRAM
	call PushSGBBorder
	call SGBDelayCycles
	call SGB_ClearVRAM
	ld hl, MaskEnCancelPacket
	call _PushSGBPals

.skip
	pop af
	ld [wJoypadDisable], a
	reti

InitCGBPals::
	call CheckCGB
	ret z

; CGB only
	ld a, BANK(vTiles3)
	ldh [rVBK], a
	ld hl, vTiles3
	ld bc, $200 tiles
	xor a
	rst ByteFill
	ld a, BANK(vTiles0)
	ldh [rVBK], a
	ld a, BGPI_AUTOINC
	ldh [rBGPI], a
	ld c, 4 * TILE_WIDTH
.bgpals_loop
	ld a, LOW(PALRGB_WHITE)
	ldh [rBGPD], a
	ld a, HIGH(PALRGB_WHITE)
	ldh [rBGPD], a
	dec c
	jr nz, .bgpals_loop
	ld a, OBPI_AUTOINC
	ldh [rOBPI], a
	ld c, 4 * TILE_WIDTH
.obpals_loop
	ld a, LOW(PALRGB_WHITE)
	ldh [rOBPD], a
	ld a, HIGH(PALRGB_WHITE)
	ldh [rOBPD], a
	dec c
	jr nz, .obpals_loop
	ldh a, [rWBK]
	push af
	ld a, BANK(wBGPals1)
	ldh [rWBK], a
	ld hl, wBGPals1
	call .LoadWhitePals
	ld hl, wBGPals2
	call .LoadWhitePals
	pop af
	ldh [rWBK], a
	ret

.LoadWhitePals:
	ld c, 4 * 16
.loop
	ld a, LOW(PALRGB_WHITE)
	ld [hli], a
	ld a, HIGH(PALRGB_WHITE)
	ld [hli], a
	dec c
	jr nz, .loop
	ret

_InitSGBBorderPals:
	ld hl, .PacketPointerTable
	ld c, 9
.loop
	push bc
	ld a, [hli]
	push hl
	ld h, [hl]
	ld l, a
	call _PushSGBPals
	pop hl
	inc hl
	pop bc
	dec c
	jr nz, .loop
	ret

.PacketPointerTable:
	dw MaskEnFreezePacket
	dw DataSndPacket1
	dw DataSndPacket2
	dw DataSndPacket3
	dw DataSndPacket4
	dw DataSndPacket5
	dw DataSndPacket6
	dw DataSndPacket7
	dw DataSndPacket8

PushSGBBorder:
	call .LoadSGBBorderPointers
	push de
	call SGBBorder_YetMorePalPushing
	pop hl
	jmp SGBBorder_MorePalPushing

.LoadSGBBorderPointers:
	ld hl, SGBBorderGFX
	ld de, SGBBorderMapAndPalettes
	ret

SGB_ClearVRAM:
	ld hl, STARTOF(VRAM)
	ld bc, SIZEOF(VRAM)
	xor a
	jmp ByteFill

PushSGBBorderPalsAndWait:
	ld hl, MltReq2Packet
	call _PushSGBPals
	call SGBDelayCycles
	ldh a, [rJOYP]
	or ~$3
	inc a
	jr nz, .carry
	ld a, $20
	ldh [rJOYP], a
	ldh a, [rJOYP]
	ldh a, [rJOYP]
	call SGBDelayCycles
	call SGBDelayCycles
	ld a, $30
	ldh [rJOYP], a
	call SGBDelayCycles
	call SGBDelayCycles
	ld a, $10
	ldh [rJOYP], a
rept 6
	ldh a, [rJOYP]
endr
	call SGBDelayCycles
	call SGBDelayCycles
	ld a, $30
	ldh [rJOYP], a
	ldh a, [rJOYP]
	ldh a, [rJOYP]
	ldh a, [rJOYP]
	call SGBDelayCycles
	call SGBDelayCycles
	ldh a, [rJOYP]
	or ~$3
	inc a
	jr nz, .carry
	call .FinalPush
	and a
	ret

.carry
	call .FinalPush
	scf
	ret

.FinalPush:
	ld hl, MltReq1Packet
	call _PushSGBPals
	vc_hook Unknown_network_reset ; Unknown why this hook is here, doesn't seem to be needed
	jmp SGBDelayCycles

SGBBorder_PushBGPals:
	call DisableLCD
	ld a, BGP_SGB_TRANSFER
	ldh [rBGP], a
	ld hl, PredefPals
	ld de, vTiles1
	ld bc, $100 tiles
	call CopyData
	call DrawDefaultTiles
	ld a, LCDC_DEFAULT
	ldh [rLCDC], a
	ld hl, PalTrnPacket
	call _PushSGBPals
	xor a
	ldh [rBGP], a
	ret

SGBBorder_MorePalPushing:
	call DisableLCD
	ld a, BGP_SGB_TRANSFER
	ldh [rBGP], a
	ld de, vTiles1
	ld bc, (6 + SCREEN_WIDTH + 6) * 5 * 2
	call CopyData
	ld b, SCREEN_HEIGHT
.loop
	push bc
	ld bc, 6 * 2
	call CopyData
	ld bc, SCREEN_WIDTH * 2
	call ClearBytes
	ld bc, 6 * 2
	call CopyData
	pop bc
	dec b
	jr nz, .loop
	ld bc, (6 + SCREEN_WIDTH + 6) * 5 * 2
	call CopyData
	ld bc, $100
	call ClearBytes
	ld bc, 16 palettes
	call CopyData
	call DrawDefaultTiles
	ld a, LCDC_DEFAULT
	ldh [rLCDC], a
	ld hl, PctTrnPacket
	call _PushSGBPals
	xor a
	ldh [rBGP], a
	ret

SGBBorder_YetMorePalPushing:
	call DisableLCD
	ld a, BGP_SGB_TRANSFER
	ldh [rBGP], a
	ld de, vTiles1
	ld b, $80
.loop
	push bc
	ld bc, 1 tiles
	call CopyData
	ld bc, 1 tiles
	call ClearBytes
	pop bc
	dec b
	jr nz, .loop
	call DrawDefaultTiles
	ld a, LCDC_DEFAULT
	ldh [rLCDC], a
	ld hl, ChrTrnPacket
	call _PushSGBPals
	xor a
	ldh [rBGP], a
	ret

CopyData:
; copy bc bytes of data from hl to de
.loop
	ld a, [hli]
	ld [de], a
	inc de
	dec bc
	ld a, c
	or b
	jr nz, .loop
	ret

ClearBytes:
; clear bc bytes of data starting from de
.loop
	xor a
	ld [de], a
	inc de
	dec bc
	ld a, c
	or b
	jr nz, .loop
	ret

DrawDefaultTiles:
; Draw 240 tiles (2/3 of the screen) from tiles in VRAM
	hlbgcoord 0, 0 ; BG Map 0
	ld de, TILEMAP_WIDTH - SCREEN_WIDTH
	ld a, $80 ; starting tile
	ld c, 12 + 1
.line
	ld b, 20
.tile
	ld [hli], a
	inc a
	dec b
	jr nz, .tile
; next line
	add hl, de
	dec c
	jr nz, .line
	ret

SGBDelayCycles:
	ld de, 7000
.wait
	nop ; no-optimize nops
	nop ; no-optimize nops
	nop ; no-optimize nops
	dec de
	ld a, d
	or e
	jr nz, .wait
	ret

INCLUDE "gfx/sgb/blk_packets.asm"
INCLUDE "gfx/sgb/pal_packets.asm"
INCLUDE "data/sgb_ctrl_packets.asm"

PredefPals:
	table_width PAL_SIZE
INCLUDE "gfx/sgb/predef.pal"
	assert_table_length NUM_PREDEF_PALS

SGBBorderMapAndPalettes:
; interleaved tile ids and palette ids, without the center 20x18 screen area
INCBIN "gfx/sgb/sgb_border.sgb.tilemap"
; four SGB palettes of 16 colors each; only the first 4 colors are used
INCLUDE "gfx/sgb/sgb_border.pal"

SGBBorderGFX:
INCBIN "gfx/sgb/sgb_border.2bpp"

HPBarPals:
INCLUDE "gfx/battle/hp_bar.pal"

ExpBarPalette:
INCLUDE "gfx/battle/exp_bar.pal"

HiddenPowerBarPalette:
INCLUDE "gfx/stats/hidden_power_bar.pal"

INCLUDE "data/pokemon/palettes.asm"

INCLUDE "data/trainers/palettes.asm"

; AltShinyPalettes has a section of its own (main.asm); GetMonNormalOrShinyPalettePointer copies a
; row's colors to wAltShinyColors.
; The master table, CosmeticFormPalettePointersTable, is read with GetFarWord and has a section of
; its own (main.asm). So do the per-form tables it points to, CosmeticFormPalettes;
; GetMonNormalOrShinyPalettePointer copies the row in use to wFormColors.

LoadMapPals:
	farcall LoadSpecialMapPalette
	jr c, .got_pals

	; Which palette group is based on whether we're outside or inside
	ld a, [wEnvironment]
	maskbits NUM_ENVIRONMENTS + 1
	ld e, a
	ld d, 0
	ld hl, EnvironmentColorsPointers
	add hl, de
	add hl, de
	ld a, [hli]
	ld h, [hl]
	ld l, a
	; Futher refine by time of day
	ld a, [wTimeOfDayPal]
	maskbits NUM_DAYTIMES
	add a
	add a
	add a
	ld e, a
	ld d, 0
	add hl, de
	ld e, l
	ld d, h
	ldh a, [rWBK]
	push af
	ld a, BANK(wBGPals1)
	ldh [rWBK], a
	ld hl, wBGPals1
	ld b, 8
.outer_loop
	ld a, [de] ; lookup index for TilesetBGPalette
	push de
	push hl
	ld l, a
	ld h, 0
	add hl, hl
	add hl, hl
	add hl, hl
	ld de, TilesetBGPalette
	add hl, de
	ld e, l
	ld d, h
	pop hl
	ld c, 1 palettes
.inner_loop
	ld a, [de]
	inc de
	ld [hli], a
	dec c
	jr nz, .inner_loop
	pop de
	inc de
	dec b
	jr nz, .outer_loop
	pop af
	ldh [rWBK], a

.got_pals
; Free the object palette slots so the next CheckForUsedObjPals (EnableDynPalUpdates) fetches every
; object's colors again, for this map's time of day and darkness. Their colors stay as they were
; until then: filled white, a palette push between the player's colors coming back and the next
; object's (a map connection's, say) showed the follower or an NPC white for a frame.
	farcall ClearSavedObjPals

	farcall LoadGameCornerTablePalette

; Tilesets with no roofs give the roof slot to PAL_BG_TREE_CORNER. Checked before the environment,
; since Forest maps are CAVE and never reach the roof write below.
	ld a, [wMapTileset]
	cp TILESET_FOREST
	jr z, .tree_corner
	cp TILESET_ISLANDS
	jr z, .tree_corner

	ld a, [wEnvironment]
	cp TOWN
	jr z, .outside
	cp ROUTE
	ret nz
.outside
	ld a, [wMapGroup]
	add a
	add a
	ld e, a
	ld d, 0
	ld hl, RoofPals
	add hl, de
	add hl, de
	add hl, de
	ld a, [wTimeOfDayPal]
	maskbits NUM_DAYTIMES
	cp NITE_F
	ld de, 4
	jr z, .nite
	jr c, .morn_day
; eve
	add hl, de
.nite
	add hl, de
.morn_day
	ld de, wBGPals1 palette PAL_BG_ROOF color 1
	ld bc, 4
	ld a, BANK(wBGPals1)
	jmp FarCopyWRAM

.tree_corner
; The whole slot becomes PAL_BG_TREE_CORNER for this time of day, and the roof write is skipped: it
; would clobber colors 1 and 2 of the tree palette on an outdoor map like the Islands.
	ld a, [wTimeOfDayPal]
	maskbits NUM_DAYTIMES
	ld hl, TreeCornerPals
	ld bc, 1 palettes
	rst AddNTimes
	ld de, wBGPals1 palette PAL_BG_TREE_CORNER
	ld bc, 1 palettes
	ld a, BANK(wBGPals1)
	call FarCopyWRAM

; Shipwreck Beach has no red tiles, so it gives the red slot to PAL_BG_SHIPWRECK
	ld a, [wMapGroup]
	cp GROUP_SHIPWRECK_BEACH
	jr nz, .not_shipwreck
	ld a, [wMapNumber]
	cp MAP_SHIPWRECK_BEACH
	jr nz, .not_shipwreck
	ld hl, ShipwreckBeachPals
	ld de, wBGPals1 palette PAL_BG_SHIPWRECK
	jr .map_slot

.not_shipwreck
; Viridian Forest has no water, so it gives the water slot to PAL_BG_VIRIDIAN_FOREST. Only this
; map: Ilex Forest, on the same tileset, keeps its blue pond.
	ld a, [wMapGroup]
	cp GROUP_VIRIDIAN_FOREST
	ret nz
	ld a, [wMapNumber]
	cp MAP_VIRIDIAN_FOREST
	ret nz
	ld hl, ViridianForestPals
	ld de, wBGPals1 palette PAL_BG_VIRIDIAN_FOREST
.map_slot
; hl = the map's four palettes, one per time of day; de = the slot it takes
	ld a, [wTimeOfDayPal]
	maskbits NUM_DAYTIMES
	ld bc, 1 palettes
	rst AddNTimes
	ld bc, 1 palettes
	ld a, BANK(wBGPals1)
	jmp FarCopyWRAM

INCLUDE "data/maps/environment_colors.asm"

PartyMenuBGPalette:
INCLUDE "gfx/stats/party_menu_bg.pal"

FollowerMarkBGPalette:
INCLUDE "gfx/stats/party_menu_follower_mark.pal"

BillsPC_ThemePals:
	table_width COLOR_SIZE * 4
INCLUDE "gfx/pc/themes.pal"
	assert_table_length NUM_BILLS_PC_THEMES

BillsPC_CursorPalette:
	; middle colors are set dynamically
	RGB 31,31,31, 31,31,31, 00,00,00, 00,00,00
BillsPC_PackPalette:
	RGB 31,31,31, 31,31,31, 07,19,07, 00,00,00
BillsPC_WhitePalette:
	RGB 31,31,31, 31,31,31, 31,31,31, 31,31,31
BillsPC_ItemPalette:
	RGB 31,31,31, 31,19,10, 31,07,01, 00,00,00

TilesetBGPalette:
INCLUDE "gfx/tilesets/bg_tiles.pal"

RoofPals:
	table_width COLOR_SIZE * 3 * 2
INCLUDE "gfx/tilesets/roofs.pal"
	assert_table_length NUM_MAP_GROUPS + 1

TreeCornerPals:
; PAL_BG_TREE_CORNER, one palette per time of day (see LoadMapPals)
	table_width 1 palettes
INCLUDE "gfx/tilesets/tree_corner.pal"
	assert_table_length NUM_DAYTIMES

ShipwreckBeachPals:
; PAL_BG_SHIPWRECK, one palette per time of day (see LoadMapPals)
	table_width 1 palettes
INCLUDE "gfx/tilesets/shipwreck_beach.pal"
	assert_table_length NUM_DAYTIMES

ViridianForestPals:
; PAL_BG_VIRIDIAN_FOREST, one palette per time of day (see LoadMapPals)
	table_width 1 palettes
INCLUDE "gfx/tilesets/viridian_forest.pal"
	assert_table_length NUM_DAYTIMES

DiplomaPalettes:
INCLUDE "gfx/diploma/diploma.pal"

PartyMenuOBPals:
INCLUDE "gfx/stats/party_menu_ob.pal"

UnusedGSTitleBGPals:
INCLUDE "gfx/title/unused_gs_bg.pal"

UnusedGSTitleOBPals:
INCLUDE "gfx/title/unused_gs_fg.pal"

MalePokegearPals:
INCLUDE "gfx/pokegear/pokegear.pal"

FemalePokegearPals:
INCLUDE "gfx/pokegear/pokegear_f.pal"

LoadSelectWheelPals::
; The Select wheel's colors, shown at once: the Pokégear's city palette, which its tab icons use, the
; boy's or the girl's, in the text palette (the cross's squares) and for the usable icons' sprites;
; its border's grays for the others'. wBGPals1 keeps the text palette, and wSelectWheelSavedOBPals
; the two sprite palettes, to put back after.
	ld hl, MalePokegearPals
	call IsPlayerFemale
	jr z, .got_pals
	ld hl, FemalePokegearPals
.got_pals
	ldh a, [rWBK]
	push af
	ld a, BANK(wOBPals2)
	ldh [rWBK], a
	assert BANK(wBGPals2) == BANK(wOBPals2)
	assert BANK(wSelectWheelSavedOBPals) == BANK(wOBPals2)
	assert SELECT_WHEEL_GRAY_OBPAL == SELECT_WHEEL_ICON_OBPAL + 1
	push hl
	ld hl, wOBPals2 palette SELECT_WHEEL_ICON_OBPAL
	ld de, wSelectWheelSavedOBPals
	ld bc, 2 palettes
	rst CopyBytes
	pop hl ; the border, palette 0
	ld de, wOBPals2 palette SELECT_WHEEL_GRAY_OBPAL
	ld bc, 1 palettes
	rst CopyBytes
	ld bc, 2 palettes ; on to palette 3, the city
	add hl, bc
	push hl
	ld de, wBGPals2 palette PAL_BG_TEXT
	ld bc, 1 palettes
	rst CopyBytes
	pop hl
	ld de, wOBPals2 palette SELECT_WHEEL_ICON_OBPAL
	ld bc, 1 palettes
	rst CopyBytes
	pop af
	ldh [rWBK], a
	jr _SelectWheelPalsUpdate

RestoreSelectWheelOBPals::
; Put back the sprite palettes LoadSelectWheelPals took.
	ld hl, wSelectWheelSavedOBPals
	ld de, wOBPals2 palette SELECT_WHEEL_ICON_OBPAL
	ld bc, 2 palettes
	jr _RestoreSelectWheelPals

RestoreSelectWheelTextPal::
; Put back the text palette LoadSelectWheelPals took.
	ld hl, wBGPals1 palette PAL_BG_TEXT
	ld de, wBGPals2 palette PAL_BG_TEXT
	ld bc, 1 palettes
_RestoreSelectWheelPals:
	ldh a, [rWBK]
	push af
	ld a, BANK(wBGPals2)
	ldh [rWBK], a
	rst CopyBytes
	pop af
	ldh [rWBK], a
_SelectWheelPalsUpdate:
	ld a, TRUE
	ldh [hCGBPalUpdate], a
	ret

BetaPokerPals:
INCLUDE "gfx/beta_poker/beta_poker.pal"

SlotMachinePals:
INCLUDE "gfx/slots/slots.pal"

ApplyTextboxTilemap::
; For SetUpTextbox: sends the screen with the box on it. With sprite updates off, ApplyTilemap sends
; tiles only, so a cell under the box keeps whatever colors it had until the box's own colors follow.
; Over the follower star on the sixth party slot, the box's border showed in the star's red until
; then: there, send tiles and colors together.
	assert TEXTBOX_X == 0 && TEXTBOX_Y == SCREEN_HEIGHT * 2 / 3 && TEXTBOX_HEIGHT == SCREEN_HEIGHT / 3
	ldh a, [hCGB]
	and a
	jmp z, ApplyTilemap
	ld a, [wSpriteUpdatesEnabled]
	and a
	jmp nz, ApplyTilemap
	ldh a, [rKEY1]
	bit B_SPD_DOUBLE, a
	jr z, .apart ; the tear-free copy is double speed's
	call IsFollowerMarkUnderTextbox
	jr nc, .apart
	ld a, 1 ; tiles, which the text printing needs after
	ldh [hBGMapMode], a
	ld b, 3 ; whatever palette update is pending
	farjp SafeCopyTilemapAtOnce

.apart
	call ApplyTilemap
; Then the box's colors: it fills the screen's bottom third, which one frame of attributes covers.
	ld a, 2 ; the bottom third
	ldh [hBGMapThird], a
	ld a, 2 ; attributes
	ldh [hBGMapMode], a
	call DelayFrame
	ld a, 1 ; back to tiles, which the text printing needs
	ldh [hBGMapMode], a
	ret

IsFollowerMarkUnderTextbox:
; carry if the screen shows the follower star's palette where the box's top row goes: the star of the
; sixth party slot, which sits on that row.
	assert FOLLOWER_MARK_Y + (PARTY_LENGTH - 1) * 2 == TEXTBOX_Y
	ldh a, [hBGMapAddress]
	ld l, a
	ldh a, [hBGMapAddress + 1]
	ld h, a
	ld de, TEXTBOX_Y * TILEMAP_WIDTH + FOLLOWER_MARK_X
	add hl, de
	di
	ld a, 1
	ldh [rVBK], a
.wait_vram
	ldh a, [rSTAT]
	and STAT_BUSY
	jr nz, .wait_vram
	ld b, [hl]
	xor a
	ldh [rVBK], a
	ei
	ld a, b
	and OAM_PALETTE
	cp FOLLOWER_MARK_PAL
	scf
	ret z
	and a
	ret
