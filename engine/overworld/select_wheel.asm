; The Select wheel: a cross in the middle of the screen, over the map with no background. An icon in
; the center square, and one on each side for its direction: up the registered item, left the
; Pokégear's map card, right its radio card, down its phone card; greyed out if it can't be used.
; It stays up until a direction picks or B or SELECT closes it. Every sprite hides while it's up, so
; the icons are sprites, in sprite palettes of their own, over blank squares that supply their clear
; color 0. SelectMenu works out which slots can be used and acts on the pick.

; The icons' tiles go over font letters while the wheel is up ("a" to "t", which sprites can use
; too), each 2x2: top left, top right, bottom left, bottom right. The letters come back as it closes.
DEF SELECT_WHEEL_ICON_TILE EQU "a"
DEF SELECT_WHEEL_ICON_TILES EQU 4
; the slots' icons, then the center's
DEF SELECT_WHEEL_ICONS EQU NUM_SELECTWHEEL_SLOTS + 1

; the cross's center square, top left: the middle of the screen
DEF SELECT_WHEEL_X EQU SCREEN_WIDTH / 2 - 1
DEF SELECT_WHEEL_Y EQU SCREEN_HEIGHT / 2 - 1

SelectWheel::
; in: wSelectWheelSlots, 1 << SELECTWHEEL_* for each slot that can be used
; out: wSelectWheelChoice, the slot picked + 1, or 0 for none; the wheel closed
	call ClearWindowData
	ld de, SFX_MENU ; as the START menu opens
	call PlaySFX
	farcall ReanchorBGMap_NoOAMUpdate ; the map held in the window meanwhile
	call ClearSprites ; every one, the player too
	farcall LoadSelectWheelPals
	ld hl, vTiles2 tile " " ; the squares
	ld de, TextboxSpaceGFX
	lb bc, BANK(TextboxSpaceGFX), 1
	call Get1bppViaHDMA
	ld hl, vTiles1 tile (SELECT_WHEEL_ICON_TILE - $80)
	ld de, SelectWheelIconsGFX
	lb bc, BANK(SelectWheelIconsGFX), SELECT_WHEEL_ICONS * SELECT_WHEEL_ICON_TILES
	call Get2bppViaHDMA
	call .DrawSquares
	call HDMATransferTilemapAndAttrmap_Menu
	ld a, SCREEN_HEIGHT_PX ; the window off the screen, showing the map with the squares
	ldh [hWY], a
	call .PlaceIcons ; once their squares are up

.loop
	call DelayFrame
	call GetJoypad
	ldh a, [hJoyPressed]
	ld b, a
	and PAD_B | PAD_SELECT
	jr nz, .cancel
	ld c, SELECTWHEEL_KEY_ITEM
	bit B_PAD_UP, b
	jr nz, .direction
	ld c, SELECTWHEEL_MAP
	bit B_PAD_LEFT, b
	jr nz, .direction
	ld c, SELECTWHEEL_RADIO
	bit B_PAD_RIGHT, b
	jr nz, .direction
	ld c, SELECTWHEEL_PHONE
	bit B_PAD_DOWN, b
	jr z, .loop
.direction
	call .CanUse
	jr nz, .picked
	ld de, SFX_BUMP ; as walking into a wall
	call PlaySFX
	jr .loop

.picked
	call PlayClickSFX ; as choosing from the START menu
	ld a, c
	inc a
	jr .close

.cancel
	xor a
.close
	ld [wSelectWheelChoice], a
; The icons off the screen first, before their palettes and tiles go back. The letters go back before
; CloseText brings back the map and the sprites, whose tiles they share; the squares' text palette
; last, once the map covers them.
	call ClearSprites
	call DelayFrame
	farcall RestoreSelectWheelOBPals
	ld hl, vTiles1 tile (SELECT_WHEEL_ICON_TILE - $80)
	ld de, Font + (SELECT_WHEEL_ICON_TILE - $80) * TILE_1BPP_SIZE
	lb bc, BANK(Font), SELECT_WHEEL_ICONS * SELECT_WHEEL_ICON_TILES
	call Get1bppViaHDMA
	call CloseText
	farjp RestoreSelectWheelTextPal

.CanUse:
; nz if slot c can be used. Keeps c, de and hl.
	ld a, [wSelectWheelSlots]
	ld b, c
	inc b
.shift
	rrca
	dec b
	jr nz, .shift
	sbc a ; the slot's bit, from carry
	ret

.DrawSquares:
; the center and each slot's square, blank, in the text palette
	ld hl, .Squares
	ld c, NUM_SELECTWHEEL_SLOTS + 1
.square
	ld a, [hli]
	ld e, a
	ld a, [hli]
	push hl
	ld h, a
	ld l, e
	push bc
	ld a, " "
	call .Fill2x2
	ld de, wAttrmap - wTilemap
	add hl, de
	ld a, PAL_BG_TEXT
	call .Fill2x2
	pop bc
	pop hl
	dec c
	jr nz, .square
	ret

.Fill2x2:
; a in the 2x2 square at hl. Keeps hl.
	push hl
	ld [hli], a
	ld [hl], a
	ld bc, SCREEN_WIDTH - 1
	add hl, bc
	ld [hli], a
	ld [hl], a
	pop hl
	ret

.PlaceIcons:
; each slot's icon as four sprites over its square, greyed out if it can't be used, then the center's,
; which has no slot to be unusable, in the usable icons' colors
	assert SELECT_WHEEL_ICON_TILES == 4 && SELECT_WHEEL_ICON_TILE % SELECT_WHEEL_ICON_TILES == 0
	ld hl, wShadowOAM
	ld de, .IconSprites
	ld c, 0 ; the slot
.icon
	ld a, c
	cp NUM_SELECTWHEEL_SLOTS
	jr z, .usable ; the center
	call .CanUse
	ld b, SELECT_WHEEL_GRAY_OBPAL
	jr z, .got_pal
.usable
	ld b, SELECT_WHEEL_ICON_OBPAL
.got_pal
	push bc
	ld a, c
	add a
	add a ; SELECT_WHEEL_ICON_TILES
	add SELECT_WHEEL_ICON_TILE
	ld c, a ; the icon's first tile
.sprite
	ld a, [de] ; Y
	inc de
	ld [hli], a
	ld a, [de] ; X
	inc de
	ld [hli], a
	ld a, c ; tile
	ld [hli], a
	inc c
	ld a, b ; attributes
	ld [hli], a
	ld a, c
	and SELECT_WHEEL_ICON_TILES - 1
	jr nz, .sprite ; until the next icon's tiles
	pop bc
	inc c
	ld a, c
	cp SELECT_WHEEL_ICONS
	jr c, .icon
	ret

.Squares:
; the center, then the slots' in SELECTWHEEL_* order: each top left
	dwcoord SELECT_WHEEL_X,     SELECT_WHEEL_Y
	dwcoord SELECT_WHEEL_X,     SELECT_WHEEL_Y - 2 ; SELECTWHEEL_KEY_ITEM, up
	dwcoord SELECT_WHEEL_X - 2, SELECT_WHEEL_Y     ; SELECTWHEEL_MAP, left
	dwcoord SELECT_WHEEL_X + 2, SELECT_WHEEL_Y     ; SELECTWHEEL_RADIO, right
	dwcoord SELECT_WHEEL_X,     SELECT_WHEEL_Y + 2 ; SELECTWHEEL_PHONE, down
	assert @ - .Squares == (NUM_SELECTWHEEL_SLOTS + 1) * 2

MACRO select_wheel_icon
; an icon's four sprites, Y and X, over the square at tile x \1, y \2, in its tiles' order
	db (\2) * TILE_WIDTH + OAM_Y_OFS,     (\1) * TILE_WIDTH + OAM_X_OFS     ; top left
	db (\2) * TILE_WIDTH + OAM_Y_OFS,     (\1 + 1) * TILE_WIDTH + OAM_X_OFS ; top right
	db (\2 + 1) * TILE_WIDTH + OAM_Y_OFS, (\1) * TILE_WIDTH + OAM_X_OFS     ; bottom left
	db (\2 + 1) * TILE_WIDTH + OAM_Y_OFS, (\1 + 1) * TILE_WIDTH + OAM_X_OFS ; bottom right
ENDM

.IconSprites:
; entries correspond to SELECTWHEEL_* constants
	select_wheel_icon SELECT_WHEEL_X,     SELECT_WHEEL_Y - 2 ; SELECTWHEEL_KEY_ITEM, up
	select_wheel_icon SELECT_WHEEL_X - 2, SELECT_WHEEL_Y     ; SELECTWHEEL_MAP, left
	select_wheel_icon SELECT_WHEEL_X + 2, SELECT_WHEEL_Y     ; SELECTWHEEL_RADIO, right
	select_wheel_icon SELECT_WHEEL_X,     SELECT_WHEEL_Y + 2 ; SELECTWHEEL_PHONE, down
	select_wheel_icon SELECT_WHEEL_X,     SELECT_WHEEL_Y     ; the center
	assert @ - .IconSprites == SELECT_WHEEL_ICONS * SELECT_WHEEL_ICON_TILES * 2

SelectWheelIconsGFX:
; in SELECTWHEEL_* order: the key, then the Pokégear's map, radio and phone tab icons, copied from
; gfx/pokegear/pokegear.png; then the center's
INCBIN "gfx/pokegear/select_wheel_key.2bpp"
INCBIN "gfx/pokegear/select_wheel_icons.2bpp"
INCBIN "gfx/pokegear/select_wheel_center.2bpp"
	assert @ - SelectWheelIconsGFX == SELECT_WHEEL_ICONS * SELECT_WHEEL_ICON_TILES tiles
