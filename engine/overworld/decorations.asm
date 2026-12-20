InitDecorations:
	ld a, DECO_FEATHERY_BED
	ld [wDecoBed], a
	ld a, DECO_TOWN_MAP
	ld [wDecoPoster], a
	ret

_PlayerDecorationMenu:
	ld a, [wWhichIndexSet]
	push af
	ld hl, .MenuHeader
	call LoadMenuHeader
	xor a ; FALSE
	ld [wChangedDecorations], a
	ld a, $1 ; bed
	ld [wCurDecorationCategory], a
.top_loop
	ld a, [wCurDecorationCategory]
	ld [wMenuCursorPosition], a
	call .FindCategoriesWithOwnedDecos
	call DoNthMenu
	ld a, [wMenuCursorY]
	ld [wCurDecorationCategory], a
	jr c, .exit_menu
	ld a, [wMenuSelection]
	ld hl, .category_pointers
	call MenuJumptable
	jr nc, .top_loop

.exit_menu
	call ExitMenu
	pop af
	ld [wWhichIndexSet], a
	ld a, [wChangedDecorations]
	ld c, a
	ret

.MenuHeader:
	db MENU_BACKUP_TILES ; flags
	menu_coords 5, 0, SCREEN_WIDTH - 1, SCREEN_HEIGHT - 1
	dw .MenuData
	db 1 ; default option

.MenuData:
	db STATICMENU_CURSOR | STATICMENU_WRAP ; flags
	db 0 ; items
	dw wNumOwnedDecoCategories
	dw PlaceNthMenuStrings
	dw .category_pointers

.category_pointers:
	table_width 2 + 2
	dw DecoBedMenu,      .bed
	dw DecoCarpetMenu,   .carpet
	dw DecoPlantMenu,    .plant
	dw DecoPosterMenu,   .poster
	dw DecoConsoleMenu,  .game
	dw DecoOrnamentMenu, .ornament
	dw DecoBigDollMenu,  .big_doll
	dw DecoExitMenu,     .exit
	assert_table_length NUM_DECO_CATEGORIES + 1

.bed:      db "BED@"
.carpet:   db "CARPET@"
.plant:    db "PLANT@"
.poster:   db "POSTER@"
.game:     db "GAME CONSOLE@"
.ornament: db "ORNAMENT@"
.big_doll: db "BIG DOLL@"
.exit:     db "EXIT@"

.FindCategoriesWithOwnedDecos:
	xor a
	ld [wWhichIndexSet], a
	call .ClearStringBuffer2
	call .FindOwnedDecos
	ld a, 7
	call .AppendToStringBuffer2
	ld hl, wStringBuffer2
	ld de, wDecoNameBuffer
	ld bc, ITEM_NAME_LENGTH
	jmp CopyBytes

.ClearStringBuffer2:
	ld hl, wStringBuffer2
	xor a
	ld [hli], a
	ld bc, ITEM_NAME_LENGTH - 1
	ld a, -1
	jmp ByteFill

.AppendToStringBuffer2:
	ld hl, wStringBuffer2
	inc [hl]
	ld e, [hl]
	ld d, 0
	add hl, de
	ld [hl], a
	ret

.FindOwnedDecos:
	ld hl, .owned_pointers
.loop
	ld a, [hli]
	ld e, a
	ld a, [hli]
	ld d, a
	or e
	ret z
	push hl
	call _de_
	pop hl
	jr nc, .next
	ld a, [hl]
	push hl
	call .AppendToStringBuffer2
	pop hl
.next
	inc hl
	jr .loop

.owned_pointers:
	table_width 3
	dwb FindOwnedBeds,      0 ; bed
	dwb FindOwnedCarpets,   1 ; carpet
	dwb FindOwnedPlants,    2 ; plant
	dwb FindOwnedPosters,   3 ; poster
	dwb FindOwnedConsoles,  4 ; game console
	dwb FindOwnedOrnaments, 5 ; ornament
	dwb FindOwnedBigDolls,  6 ; big doll
	assert_table_length NUM_DECO_CATEGORIES
	dw 0 ; end

Deco_FillTempWithMinusOne:
	xor a
	ld hl, wNumOwnedDecoCategories
	ld [hli], a
	assert wNumOwnedDecoCategories + 1 == wOwnedDecoCategories
	ld a, -1
	ld bc, wOwnedDecoCategoriesEnd - wOwnedDecoCategories
	jmp ByteFill

CheckAllDecorationFlags:
.loop
	ld a, [hli]
	cp -1
	ret z
	push hl
	push af
	ld b, CHECK_FLAG
	call DecorationFlagAction
	ld a, c
	and a
	pop bc
	ld a, b
	call nz, AppendDecoIndex
	pop hl
	jr .loop

AppendDecoIndex:
	ld hl, wNumOwnedDecoCategories
	inc [hl]
	assert wNumOwnedDecoCategories + 1 == wOwnedDecoCategories
	ld e, [hl]
	ld d, 0
	add hl, de
	ld [hl], a
	ret

FindOwnedDecosInCategory:
	push bc
	push hl
	call Deco_FillTempWithMinusOne
	pop hl
	call CheckAllDecorationFlags
	pop bc
	ld a, [wNumOwnedDecoCategories]
	and a
	ret z

	ld a, c
	call AppendDecoIndex
	xor a
	call AppendDecoIndex
	scf
	ret

DecoBedMenu:
	call FindOwnedBeds
	call PopulateDecoCategoryMenu
	xor a
	ret

FindOwnedBeds:
	ld hl, .beds
	ld c, BEDS
	jr FindOwnedDecosInCategory

.beds:
	db DECO_FEATHERY_BED ; 2
	db DECO_PINK_BED ; 3
	db DECO_POLKADOT_BED ; 4
	db DECO_PIKACHU_BED ; 5
	db -1

DecoCarpetMenu:
	call FindOwnedCarpets
	call PopulateDecoCategoryMenu
	xor a
	ret

FindOwnedCarpets:
	ld hl, .carpets
	ld c, CARPETS
	jr FindOwnedDecosInCategory

.carpets:
	db DECO_RED_CARPET ; 7
	db DECO_BLUE_CARPET ; 8
	db DECO_YELLOW_CARPET ; 9
	db DECO_GREEN_CARPET ; a
	db -1

DecoPlantMenu:
	call FindOwnedPlants
	call PopulateDecoCategoryMenu
	xor a
	ret

FindOwnedPlants:
	ld hl, .plants
	ld c, PLANTS
	jr FindOwnedDecosInCategory

.plants:
	db DECO_MAGNAPLANT ; c
	db DECO_TROPICPLANT ; d
	db DECO_JUMBOPLANT ; e
	db -1

DecoPosterMenu:
	call FindOwnedPosters
	call PopulateDecoCategoryMenu
	xor a
	ret

FindOwnedPosters:
	ld hl, .posters
	ld c, POSTERS
	jr FindOwnedDecosInCategory

.posters:
	db DECO_TOWN_MAP ; 10
	db DECO_PIKACHU_POSTER ; 11
	db DECO_CLEFAIRY_POSTER ; 12
	db DECO_JIGGLYPUFF_POSTER ; 13
	db -1

DecoConsoleMenu:
	call FindOwnedConsoles
	call PopulateDecoCategoryMenu
	xor a
	ret

FindOwnedConsoles:
	ld hl, .consoles
	ld c, CONSOLES
	jr FindOwnedDecosInCategory

.consoles:
	db DECO_FAMICOM ; 15
	db DECO_SNES ; 16
	db DECO_N64 ; 17
	db DECO_VIRTUAL_BOY ; 18
	db -1

DecoOrnamentMenu:
	call FindOwnedOrnaments
	call PopulateDecoCategoryMenu
	xor a
	ret

FindOwnedOrnaments:
; the dolls owned, then the CRANE GAME PLUSH row once any plush is won
	call Deco_FillTempWithMinusOne
	ld hl, .ornaments
	call CheckAllDecorationFlags
	call AnyPlushWon
	jr z, .no_plushes
	ld a, DECO_PLUSHES
	call AppendDecoIndex
.no_plushes
	ld a, [wNumOwnedDecoCategories]
	and a
	ret z
	ld a, DOLLS
	call AppendDecoIndex
	xor a
	call AppendDecoIndex
	scf
	ret

.ornaments:
	db DECO_PIKACHU_DOLL ; 1e
	db DECO_SURF_PIKACHU_DOLL ; 1f
	db DECO_CLEFAIRY_DOLL ; 20
	db DECO_JIGGLYPUFF_DOLL ; 21
	db DECO_BULBASAUR_DOLL ; 22
	db DECO_CHARMANDER_DOLL ; 23
	db DECO_SQUIRTLE_DOLL ; 24
	db DECO_POLIWAG_DOLL ; 25
	db DECO_DIGLETT_DOLL ; 26
	db DECO_STARYU_DOLL ; 27
	db DECO_MAGIKARP_DOLL ; 28
	db DECO_ODDISH_DOLL ; 29
	db DECO_GENGAR_DOLL ; 2a
	db DECO_SHELLDER_DOLL ; 2b
	db DECO_GRIMER_DOLL ; 2c
	db DECO_VOLTORB_DOLL ; 2d
	db DECO_WEEDLE_DOLL ; 2e
	db DECO_UNOWN_DOLL ; 2f
	db DECO_GEODUDE_DOLL ; 30
	db DECO_MACHOP_DOLL ; 31
	db DECO_TENTACOOL_DOLL ; 32
	db DECO_GOLD_TROPHY_DOLL ; 33
	db DECO_SILVER_TROPHY_DOLL ; 34
	db -1

DecoBigDollMenu:
	call FindOwnedBigDolls
	call PopulateDecoCategoryMenu
	xor a
	ret

FindOwnedBigDolls:
	ld hl, .big_dolls
	ld c, BIG_DOLLS
	jmp FindOwnedDecosInCategory

.big_dolls:
	db DECO_BIG_SNORLAX_DOLL ; 1a
	db DECO_BIG_ONIX_DOLL ; 1b
	db DECO_BIG_LAPRAS_DOLL ; 1c
	db -1

DecoExitMenu:
	scf
	ret

PopulateDecoCategoryMenu:
	ld a, [wNumOwnedDecoCategories]
	and a
	jr z, .empty
	cp 8
	jr nc, .beyond_eight
	xor a
	ld [wWhichIndexSet], a
	ld hl, .NonscrollingMenuHeader
	call LoadMenuHeader
	call DoNthMenu
	call nc, DoDecorationAction2
	jmp ExitMenu

.beyond_eight
	ld hl, wNumOwnedDecoCategories
	ld e, [hl]
	dec [hl]
	assert wNumOwnedDecoCategories + 1 == wOwnedDecoCategories
	ld d, 0
	add hl, de
	ld [hl], -1
	call LoadStandardMenuHeader
	ld hl, .ScrollingMenuHeader
	call CopyMenuHeader
	xor a
	ldh [hBGMapMode], a
	call InitScrollingMenu
	xor a
	ld [wMenuScrollPosition], a
	call ScrollingMenu
	ld a, [wMenuJoypad]
	cp PAD_B
	call nz, DoDecorationAction2
	jmp ExitMenu

.empty
	ld hl, .NothingToChooseText
	jmp MenuTextboxBackup

.NothingToChooseText:
	text_far _NothingToChooseText
	text_end

.NonscrollingMenuHeader:
	db MENU_BACKUP_TILES ; flags
	menu_coords 0, 0, SCREEN_WIDTH - 1, SCREEN_HEIGHT - 1
	dw .NonscrollingMenuData
	db 1 ; default option

.NonscrollingMenuData:
	db STATICMENU_CURSOR | STATICMENU_WRAP ; flags
	db 0 ; items
	dw wDecoNameBuffer
	dw DecorationMenuFunction
	dw DecorationAttributes

.ScrollingMenuHeader:
	db MENU_BACKUP_TILES ; flags
	menu_coords 1, 1, SCREEN_WIDTH - 2, SCREEN_HEIGHT - 2
	dw .ScrollingMenuData
	db 1 ; default option

.ScrollingMenuData:
	db SCROLLINGMENU_DISPLAY_ARROWS ; flags
	db 8, 0 ; rows, columns
	db SCROLLINGMENU_ITEMS_NORMAL ; item format
	dbw 0, wNumOwnedDecoCategories
	dba DecorationMenuFunction
	dbw 0, NULL
	dbw 0, NULL

GetDecorationData:
	ld hl, DecorationAttributes
	ld bc, DECOATTR_STRUCT_LENGTH
	jmp AddNTimes

GetDecorationName:
	push hl
	call GetDecorationData
	call GetDecoName
	pop hl
	jmp CopyName2

DecorationMenuFunction:
	ld a, [wMenuSelection]
	push de
	call GetDecorationData
	call GetDecoName
	pop hl
	jmp PlaceString

DoDecorationAction2:
	ld a, [wMenuSelection]
	call GetDecorationData
	ld de, DECOATTR_ACTION
	add hl, de
	ld a, [hl]
	ld hl, .DecoActions
	jmp JumpTable

.DecoActions:
	table_width 2
	dw DecoAction_nothing
	dw DecoAction_setupbed
	dw DecoAction_putawaybed
	dw DecoAction_setupcarpet
	dw DecoAction_putawaycarpet
	dw DecoAction_setupplant
	dw DecoAction_putawayplant
	dw DecoAction_setupposter
	dw DecoAction_putawayposter
	dw DecoAction_setupconsole
	dw DecoAction_putawayconsole
	dw DecoAction_setupbigdoll
	dw DecoAction_putawaybigdoll
	dw DecoAction_setupornament
	dw DecoAction_putawayornament
	dw DecoAction_chooseplush
	assert_table_length NUM_DECO_ACTIONS + 1

GetDecorationFlag:
	call GetDecorationData
	ld de, DECOATTR_EVENT_FLAG
	add hl, de
	ld a, [hli]
	ld d, [hl]
	ld e, a
	ret

DecorationFlagAction:
	push bc
	call GetDecorationFlag
	pop bc
	jmp EventFlagAction

GetDecorationSprite:
	ld a, c
	call GetDecorationData
	ld de, DECOATTR_SPRITE
	add hl, de
	ld a, [hl]
	ld c, a
	ret

INCLUDE "data/decorations/attributes.asm"

INCLUDE "data/decorations/names.asm"

GetDecoName:
	ld a, [hli] ; DECOATTR_TYPE
	ld e, [hl] ; DECOATTR_NAME
	ld bc, wStringBuffer2
	push bc
	ld hl, .NameFunctions
	call JumpTable
	pop de
	ret

.NameFunctions:
	table_width 2
	dw DoNothing ; .invalid
	dw .plant
	dw .bed
	dw .carpet
	dw .poster
	dw .doll
	dw .bigdoll
	dw .plush
	assert_table_length NUM_DECO_TYPES + 1

.plant:
	ld a, e
	jr .getdeconame

.bed:
	call .plant
	ld a, _BED
	jr .getdeconame

.carpet:
	call .plant
	ld a, _CARPET
	jr .getdeconame

.poster:
	ld a, e
	call .getpokename
	ld a, _POSTER
	jr .getdeconame

.doll:
	ld a, e
	call .getpokename
	ld a, _DOLL
	jr .getdeconame

.bigdoll:
	push de
	ld a, BIG_
	call .getdeconame
	pop de
	ld a, e
	jr .getpokename ; not a fallthrough: the plushes' names sit in between

.plush:
; e = the side, 0 left or 1 right
	ld a, e
	add DECO_LEFT_PLUSH
	call GetPlushOnSide
	ld l, a
	ld h, 0
.plush_hl
; hl = the species index; bc = where the name goes
	call .getpokename_hl
	ld a, _PLUSH
	jr .getdeconame

.getpokename:
	push bc
	ld c, a
	ld b, 0
	ld hl, DecorationAttributePokemonNames
	add hl, bc
	add hl, bc
	ld a, [hli]
	ld h, [hl]
	ld l, a
	pop bc
.getpokename_hl
	push bc
	call GetPokemonIDFromIndex
	ld [wNamedObjectIndex], a
	call GetPokemonName
	pop bc
	jr .copy

.getdeconame:
	call ._getdeconame
	jr .copy

._getdeconame:
	push bc
	ld hl, DecorationNames
	call GetNthString
	ld d, h
	ld e, l
	pop bc
	ret

.copy:
	ld h, b
	ld l, c
	call CopyName2
	dec hl
	ld b, h
	ld c, l
	ret

DecoAction_nothing:
	scf
	ret

DecoAction_setupbed:
	ld hl, wDecoBed
	jr DecoAction_TrySetItUp

DecoAction_putawaybed:
	ld hl, wDecoBed
	jmp DecoAction_TryPutItAway

DecoAction_setupcarpet:
	ld hl, wDecoCarpet
	jr DecoAction_TrySetItUp

DecoAction_putawaycarpet:
	ld hl, wDecoCarpet
	jmp DecoAction_TryPutItAway

DecoAction_setupplant:
	ld hl, wDecoPlant
	jr DecoAction_TrySetItUp

DecoAction_putawayplant:
	ld hl, wDecoPlant
	jr DecoAction_TryPutItAway

DecoAction_setupposter:
	ld hl, wDecoPoster
	jr DecoAction_TrySetItUp

DecoAction_putawayposter:
	ld hl, wDecoPoster
	jr DecoAction_TryPutItAway

DecoAction_setupconsole:
	ld hl, wDecoConsole
	jr DecoAction_TrySetItUp

DecoAction_putawayconsole:
	ld hl, wDecoConsole
	jr DecoAction_TryPutItAway

DecoAction_setupbigdoll:
	ld hl, wDecoBigDoll
	jr DecoAction_TrySetItUp

DecoAction_putawaybigdoll:
	ld hl, wDecoBigDoll
	jr DecoAction_TryPutItAway

DecoAction_TrySetItUp:
	ld a, [hl]
	ld [wCurDecoration], a
	push hl
	call DecoAction_SetItUp
	jr c, .failed
	ld a, TRUE
	ld [wChangedDecorations], a
	pop hl
	ld a, [wMenuSelection]
	ld [hl], a
	xor a
	ret

.failed
	pop hl
	xor a
	ret

DecoAction_SetItUp:
; See if there's anything of the same type already out
	ld a, [wCurDecoration]
	and a
	jr z, .nothingthere
; See if that item is already out
	ld b, a
	ld a, [wMenuSelection]
	cp b
	jr z, .alreadythere
; Put away the item that's already out, and set up the new one
	ld a, [wMenuSelection]
	ld hl, wStringBuffer4
	call GetDecorationName
	ld a, [wCurDecoration]
	ld hl, wStringBuffer3
	call GetDecorationName
	ld hl, PutAwayAndSetUpText
	call MenuTextboxBackup
	xor a
	ret

.nothingthere
	ld a, [wMenuSelection]
	ld hl, wStringBuffer3
	call GetDecorationName
	ld hl, SetUpTheDecoText
	call MenuTextboxBackup
	xor a
	ret

.alreadythere
	ld hl, AlreadySetUpText
	call MenuTextboxBackup
	scf
	ret

DecoAction_TryPutItAway:
; If there is no item of that type already set, there is nothing to put away.
	ld a, [hl]
	ld [wCurDecoration], a
	xor a
	ld [hl], a
	ld a, [wCurDecoration]
	and a
	jr z, .nothingthere
; Put it away.
	ld a, TRUE
	ld [wChangedDecorations], a
	ld a, [wCurDecoration]
	ld [wMenuSelection], a
	ld hl, wStringBuffer3
	call GetDecorationName
	ld hl, PutAwayTheDecoText
	call MenuTextboxBackup
	xor a
	ret

.nothingthere
	ld hl, NothingToPutAwayText
	call MenuTextboxBackup
	xor a
	ret

DecoAction_setupornament:
	ld hl, WhichSidePutOnText
	call DecoAction_AskWhichSide
	jr c, .cancel
	call DecoAction_SetItUp_Ornament
	jr c, .cancel
	ld a, TRUE
	ld [wChangedDecorations], a
	jr DecoAction_FinishUp_Ornament

.cancel
	xor a
	ret

DecoAction_putawayornament:
	ld hl, WhichSidePutAwayText
	call DecoAction_AskWhichSide
	jr nc, .incave
	xor a
	ret

.incave
	call DecoAction_PutItAway_Ornament

DecoAction_FinishUp_Ornament:
	call QueryWhichSide
	ld a, [wSelectedDecoration]
	ld [hl], a
	ld a, [wOtherDecoration]
	ld [de], a
	xor a
	ret

DecoAction_SetItUp_Ornament:
	ld a, [wSelectedDecoration]
	and a
	jr z, .nothingthere
	ld b, a
	ld a, [wMenuSelection]
	cp b
	jr z, .failed
	ld a, b
	ld hl, wStringBuffer3
	call GetDecorationName
	ld a, [wMenuSelection]
	ld hl, wStringBuffer4
	call GetDecorationName
	ld a, [wMenuSelection]
	ld [wSelectedDecoration], a
	call .getwhichside
	ld hl, PutAwayAndSetUpText
	call MenuTextboxBackup
	xor a
	ret

.nothingthere
	ld a, [wMenuSelection]
	ld [wSelectedDecoration], a
	call .getwhichside
	ld a, [wMenuSelection]
	ld hl, wStringBuffer3
	call GetDecorationName
	ld hl, SetUpTheDecoText
	call MenuTextboxBackup
	xor a
	ret

.failed
	ld hl, AlreadySetUpText
	call MenuTextboxBackup
	scf
	ret

.getwhichside
	ld a, [wMenuSelection]
	ld b, a
	ld a, [wOtherDecoration]
	cp b
	ret nz
	xor a
	ld [wOtherDecoration], a
	ret

WhichSidePutOnText:
	text_far _WhichSidePutOnText
	text_end

DecoAction_PutItAway_Ornament:
	ld a, [wSelectedDecoration]
	and a
	jr z, .nothingthere
	ld hl, wStringBuffer3
	call GetDecorationName
	ld a, TRUE
	ld [wChangedDecorations], a
	xor a
	ld [wSelectedDecoration], a
	ld hl, PutAwayTheDecoText
	call MenuTextboxBackup
	xor a
	ret

.nothingthere
	ld hl, NothingToPutAwayText
	call MenuTextboxBackup
	xor a
	ret

WhichSidePutAwayText:
	text_far _WhichSidePutAwayText
	text_end

DecoAction_AskWhichSide:
	call MenuTextbox
	ld hl, DecoSideMenuHeader
	call GetMenu2
	call ExitMenu
	call CopyMenuData
	jr c, .nope
	ld a, [wMenuCursorY]
	cp 3 ; cancel
	jr z, .nope
	ld [wSelectedDecorationSide], a
	call QueryWhichSide
	ld a, [hl]
	ld [wSelectedDecoration], a
	ld a, [de]
	ld [wOtherDecoration], a
	xor a
	ret

.nope
	scf
	ret

; The preview's icon goes in one of two slots, in turn: OBJ tiles $00 with OBJ palette 0, or tiles
; PLUSH_PREVIEW_SLOT_B with palette 1. They're over map sprites' tiles and colors: the room reloads after.
DEF PLUSH_PREVIEW_SLOT_B EQU $08 ; an icon is 8 tiles (two frames)
DEF PLUSH_PREVIEW_Y    EQU 2 * TILE_WIDTH + 16 ; in the box right of the list
DEF PLUSH_PREVIEW_X    EQU 16 * TILE_WIDTH + 8

DecoAction_chooseplush:
; The list of plushes won, the one under the cursor shown in a box beside it; one chosen goes on a doll
; spot. The preview borrows a map sprite's tiles and palette, so the room reloads afterwards, as it
; does once anything is set up.
	call BuildPlushDecoList
	ld a, PLUSH_PREVIEW_SLOT_B ; so the first goes in the first slot
	ld [wPlushDecoSlot], a
	call LoadStandardMenuHeader
	ld hl, .MenuHeader
	call CopyMenuHeader
	xor a
	ldh [hBGMapMode], a
	call InitScrollingMenu
	call .PreviewBox
; The map's sprites stay as they are (hidden behind the menus) while the list is up, so the side
; question's boxes don't redraw them over the preview.
	ld hl, wStateFlags
	ld a, [hl]
	ld [wPlushDecoStateFlags], a
	res SPRITE_UPDATES_DISABLED_F, [hl]
	xor a
	ld [wMenuScrollPosition], a
	call ScrollingMenu
	ld a, [wMenuJoypad]
	cp PAD_B
	jr z, .done
	ld a, [wMenuSelection]
	cp -1
	jr z, .done
	ld [wPlushDecoSpecies], a
	call DecoAction_SetUpPlush
.done
	call HidePlushPreview
	ld a, [wPlushDecoStateFlags]
	and 1 << SPRITE_UPDATES_DISABLED_F
	ld hl, wStateFlags
	or [hl]
	ld [hl], a
	ld a, TRUE
	ld [wChangedDecorations], a
	call ExitMenu
	xor a
	ret

.PreviewBox:
; the box for the preview, right of the list and clear of the side menu (0-13), and blank around it
	hlcoord 13, 0
	lb bc, SCREEN_HEIGHT, 1
	call ClearBox
	hlcoord 14, 0
	lb bc, 4, 4
	call Textbox
	hlcoord 14, 6
	lb bc, SCREEN_HEIGHT - 6, SCREEN_WIDTH - 14
	call ClearBox
	hlcoord 13, 0, wAttrmap
	lb bc, SCREEN_HEIGHT, 1
	ld a, PAL_BG_TEXT
	call FillBoxWithByte
	hlcoord 14, 6, wAttrmap
	lb bc, SCREEN_HEIGHT - 6, SCREEN_WIDTH - 14
	ld a, PAL_BG_TEXT
	jmp FillBoxWithByte

.MenuHeader:
	db MENU_BACKUP_TILES ; flags
	menu_coords 1, 1, 11, SCREEN_HEIGHT - 2 ; the box is drawn a tile outside these: names are 10 letters
	dw .MenuData
	db 1 ; default option

.MenuData:
	db SCROLLINGMENU_DISPLAY_ARROWS | SCROLLINGMENU_ENABLE_FUNCTION3 ; flags
	db 8, 0 ; rows, columns
	db SCROLLINGMENU_ITEMS_NORMAL ; item format
	dbw 0, wPlushDecoList
	dba PlushDecoMenuFunction
	dbw 0, NULL
	dba PlushDecoPreview

PlushDecoMenuFunction:
; the species' name alone: the list is the plushes
	ld a, [wMenuSelection]
	push de
	ld l, a
	ld h, 0
	call GetPokemonIDFromIndex
	ld [wNamedObjectIndex], a
	call GetPokemonName
	pop hl
	rst PlaceString
	ret

PlushDecoPreview:
; The plush under the cursor, as it sits on the table: its icon in its own colors. Nothing on CANCEL.
; It loads into the slot not on screen, and the preview moves to it once its tiles and colors are
; both in, so no frame shows one plush's picture in another's colors.
	ld a, [wMenuSelection]
	cp -1
	jr z, HidePlushPreview
	ld l, a
	ld h, 0
	call GetPokemonIDFromIndex
	ld [wCurIcon], a
	xor a ; PLAIN_FORM
	ld [wForm], a
	ld [wPlushDecoForm], a
	ld a, [wPlushDecoSlot]
	xor PLUSH_PREVIEW_SLOT_B
	ld [wPlushDecoSlot], a
	farcall GetIcon_a ; done when it returns
	call .Palette
	ld e, a
	ld a, [wCurIcon]
	ld bc, wPlushDecoForm
	farcall LoadMonIconOBPal
	farcall ApplyOBPals
	ld a, TRUE
	ldh [hCGBPalUpdate], a
.wait_colors
	call DelayFrame
	ldh a, [hCGBPalUpdate]
	and a
	jr nz, .wait_colors
	call .Palette
	ld d, a
	ld a, [wPlushDecoSlot]
	ld e, a
	ld hl, wShadowOAM
	lb bc, PLUSH_PREVIEW_Y, PLUSH_PREVIEW_X
	call .Row
	lb bc, PLUSH_PREVIEW_Y + TILE_WIDTH, PLUSH_PREVIEW_X
.Row:
; two of the icon's tiles, e and e + 1, at y b and x c and c + 8, in OBJ palette d
	call .Sprite
	ld a, c
	add TILE_WIDTH
	ld c, a
.Sprite:
	ld a, b
	ld [hli], a
	ld a, c
	ld [hli], a
	ld a, e
	ld [hli], a
	inc e
	ld a, d
	ld [hli], a
	ret

.Palette:
; a = the OBJ palette of the slot in wPlushDecoSlot: 0 or 1
	assert PLUSH_PREVIEW_SLOT_B == 1 << 3
	ld a, [wPlushDecoSlot]
	rrca
	rrca
	rrca
	ret

HidePlushPreview:
	ld hl, wShadowOAM
	ld bc, 4 * OBJ_SIZE
	xor a
	jmp ByteFill

DecoAction_SetUpPlush:
; wPlushDecoSpecies onto the side the player picks. One already on the other side moves.
	ld hl, WhichSidePutOnText
	call DecoAction_AskWhichSide
	ret c
	assert DECO_RIGHT_PLUSH == DECO_LEFT_PLUSH + 1
	ld a, [wSelectedDecorationSide]
	dec a ; right side?
	ld a, DECO_RIGHT_PLUSH
	jr z, .got_deco
	dec a ; DECO_LEFT_PLUSH
.got_deco
	ld [wCurDecoration], a
; the same plush already here?
	ld b, a
	ld a, [wSelectedDecoration]
	cp b
	jr nz, .not_here
	call GetPlushOnSide
	ld b, a
	ld a, [wPlushDecoSpecies]
	cp b
	jr nz, .not_here
	ld hl, AlreadySetUpText
	jmp MenuTextboxBackup

.not_here
; on the other side, it moves
	ld a, [wOtherDecoration]
	cp DECO_LEFT_PLUSH
	jr c, .named
	call GetPlushOnSide
	ld b, a
	ld a, [wPlushDecoSpecies]
	cp b
	jr nz, .named
	xor a
	ld [wOtherDecoration], a
.named
	ld a, [wSelectedDecoration]
	and a
	jr z, .nothing_there
	ld hl, wStringBuffer3
	call GetDecorationName ; still the one it replaces
	ld hl, wStringBuffer4
	call .name
	ld hl, PutAwayAndSetUpText
	jr .set_up

.nothing_there
	ld hl, wStringBuffer3
	call .name
	ld hl, SetUpTheDecoText
.set_up
	call MenuTextboxBackup
	ld a, [wCurDecoration]
	ld [wSelectedDecoration], a
	sub DECO_LEFT_PLUSH
	ld e, a
	ld d, 0
	ld hl, wPlushesLeft
	add hl, de
	ldh a, [rWBK]
	push af
	ld a, BANK(wPlushesLeft)
	ldh [rWBK], a
	ld a, [wPlushDecoSpecies]
	ld [hl], a
	pop af
	ldh [rWBK], a
	ld a, TRUE
	ld [wChangedDecorations], a
	jmp DecoAction_FinishUp_Ornament

.name
; "<NAME> PLUSH" of wPlushDecoSpecies at hl
	push hl
	ld a, [wPlushDecoSpecies]
	ld l, a
	ld h, 0
	ld bc, wStringBuffer2
	call GetDecoName.plush_hl
	pop hl
	ld de, wStringBuffer2
	jmp CopyName2

GetPlushOnSide:
; a = DECO_LEFT_PLUSH or DECO_RIGHT_PLUSH -> a = the species index of the plush on that side
	sub DECO_LEFT_PLUSH
	ld e, a
	ld d, 0
	ld hl, wPlushesLeft
	add hl, de
	ld a, BANK(wPlushesLeft)
	jmp GetFarWRAMByte

AnyPlushWon:
; nz if any plush is won
	ldh a, [rWBK]
	push af
	ld a, BANK(wPlushesWon)
	ldh [rWBK], a
	ld hl, wPlushesWon
	ld c, (NUM_PLUSH_SPECIES + 7) / 8
	xor a
.loop
	or [hl]
	inc hl
	dec c
	jr nz, .loop
	ld b, a
	pop af
	ldh [rWBK], a
	ld a, b
	and a
	ret

BuildPlushDecoList:
; wPlushDecoList: how many plushes are won, their species indexes in order, -1
	ldh a, [rWBK]
	push af
	ld a, BANK(wPlushesWon)
	ldh [rWBK], a
	ld hl, wPlushesWon
	ld de, wPlushDecoList + 1
	lb bc, 0, 1 ; how many, the species
.byte
	ld a, [hli]
	push hl
	ld l, a
	ld h, 8 ; its bits
.bit
	srl l
	jr nc, .next
	ld a, c
	ld [de], a
	inc de
	inc b
.next
	inc c
	ld a, c
	cp NUM_PLUSH_SPECIES + 1
	jr nc, .done
	dec h
	jr nz, .bit
	pop hl
	jr .byte

.done
	pop hl
	ld a, -1
	ld [de], a
	ld a, b
	ld [wPlushDecoList], a
	pop af
	ldh [rWBK], a
	ret

QueryWhichSide:
	ld hl, wDecoRightOrnament
	ld de, wDecoLeftOrnament
	ld a, [wSelectedDecorationSide]
	dec a ; right side?
	ret z
	; left side, swap hl and de
	push hl
	ld h, d
	ld l, e
	pop de
	ret

DecoSideMenuHeader:
	db MENU_BACKUP_TILES ; flags
	menu_coords 0, 0, 13, 7
	dw .MenuData
	db 1 ; default option

.MenuData:
	db STATICMENU_CURSOR ; flags
	db 3 ; items
	db "RIGHT SIDE@"
	db "LEFT SIDE@"
	db "CANCEL@"

PutAwayTheDecoText:
	text_far _PutAwayTheDecoText
	text_end

NothingToPutAwayText:
	text_far _NothingToPutAwayText
	text_end

SetUpTheDecoText:
	text_far _SetUpTheDecoText
	text_end

PutAwayAndSetUpText:
	text_far _PutAwayAndSetUpText
	text_end

AlreadySetUpText:
	text_far _AlreadySetUpText
	text_end

GetDecorationName_c_de:
	ld a, c
	ld h, d
	ld l, e
	jmp GetDecorationName

DecorationFlagAction_c:
	ld a, c
	jmp DecorationFlagAction

GetDecorationName_c:
	ld a, c
	call GetDecorationID
	ld hl, wStringBuffer1
	push hl
	call GetDecorationName
	pop de
	ret

SetSpecificDecorationFlag:
	ld a, c
	call GetDecorationID
	ld b, SET_FLAG
	jmp DecorationFlagAction

GetDecorationID:
	push hl
	push de
	ld e, a
	ld d, 0
	ld hl, DecorationIDs
	add hl, de
	ld a, [hl]
	pop de
	pop hl
	ret

INCLUDE "data/decorations/decorations.asm"

DescribeDecoration::
	ld a, b
	ld hl, .Jumptable
	jmp JumpTable

.Jumptable:
; entries correspond to DECODESC_* constants
	table_width 2
	dw DecorationDesc_Poster
	dw DecorationDesc_LeftOrnament
	dw DecorationDesc_RightOrnament
	dw DecorationDesc_GiantOrnament
	dw DecorationDesc_Console
	assert_table_length NUM_DECODESCS

DecorationDesc_Poster:
	ld a, [wDecoPoster]
	ld hl, DecorationDesc_PosterPointers
	ld de, 3
	call IsInArray
	jr c, .nope
	ld de, DecorationDesc_NullPoster
	ld b, BANK(DecorationDesc_NullPoster)
	ret

.nope
	ld b, BANK(DecorationDesc_TownMapPoster)
	inc hl
	ld a, [hli]
	ld d, [hl]
	ld e, a
	ret

DecorationDesc_PosterPointers:
	dbw DECO_TOWN_MAP, DecorationDesc_TownMapPoster
	dbw DECO_PIKACHU_POSTER, DecorationDesc_PikachuPoster
	dbw DECO_CLEFAIRY_POSTER, DecorationDesc_ClefairyPoster
	dbw DECO_JIGGLYPUFF_POSTER, DecorationDesc_JigglypuffPoster
	db -1

DecorationDesc_TownMapPoster:
	opentext
	writetext .LookTownMapText
	waitbutton
	special OverworldTownMap
	closetext
	end

.LookTownMapText:
	text_far _LookTownMapText
	text_end

DecorationDesc_PikachuPoster:
	jumptext .LookPikachuPosterText

.LookPikachuPosterText:
	text_far _LookPikachuPosterText
	text_end

DecorationDesc_ClefairyPoster:
	jumptext .LookClefairyPosterText

.LookClefairyPosterText:
	text_far _LookClefairyPosterText
	text_end

DecorationDesc_JigglypuffPoster:
	jumptext .LookJigglypuffPosterText

.LookJigglypuffPosterText:
	text_far _LookJigglypuffPosterText
	text_end

DecorationDesc_NullPoster:
	end

DecorationDesc_LeftOrnament:
	ld a, [wDecoLeftOrnament]
	jr DecorationDesc_OrnamentOrConsole

DecorationDesc_RightOrnament:
	ld a, [wDecoRightOrnament]
	jr DecorationDesc_OrnamentOrConsole

DecorationDesc_Console:
	ld a, [wDecoConsole]
; fallthrough
DecorationDesc_OrnamentOrConsole:
	ld c, a
	ld de, wStringBuffer3
	call GetDecorationName_c_de
	ld b, BANK(.OrnamentConsoleScript)
	ld de, .OrnamentConsoleScript
	ret

.OrnamentConsoleScript:
	jumptext .LookAdorableDecoText

.LookAdorableDecoText:
	text_far _LookAdorableDecoText
	text_end

DecorationDesc_GiantOrnament:
	ld b, BANK(.BigDollScript)
	ld de, .BigDollScript
	ret

.BigDollScript:
	jumptext .LookGiantDecoText

.LookGiantDecoText:
	text_far _LookGiantDecoText
	text_end

ToggleMaptileDecorations:
	; tile coordinates work the same way as for changeblock
	lb de, 0, 4 ; bed coordinates
	ld a, [wDecoBed]
	call SetDecorationTile
	lb de, 7, 4 ; plant coordinates
	ld a, [wDecoPlant]
	call SetDecorationTile
	lb de, 6, 0 ; poster coordinates
	ld a, [wDecoPoster]
	call SetDecorationTile
	call SetPosterVisibility
	lb de, 0, 0 ; carpet top-left coordinates
	call PadCoords_de
	ld a, [wDecoCarpet]
	and a
	ret z
	call _GetDecorationSprite
	ld [hl], a
	push af
	lb de, 0, 2 ; carpet bottom-left coordinates
	call PadCoords_de
	pop af
	inc a
	ld [hli], a ; carpet bottom-left block
	inc a
	ld [hli], a ; carpet bottom-middle block
	dec a
	ld [hl], a ; carpet bottom-right block
	ret

SetPosterVisibility:
	ld b, SET_FLAG
	ld a, [wDecoPoster]
	and a
	jr nz, .ok
	ld b, RESET_FLAG

.ok
	ld de, EVENT_PLAYERS_ROOM_POSTER
	jmp EventFlagAction

SetDecorationTile:
	push af
	call PadCoords_de
	pop af
	and a
	ret z
	call _GetDecorationSprite
	ld [hl], a
	ret

ToggleDecorationsVisibility:
	ld de, EVENT_PLAYERS_HOUSE_2F_CONSOLE
	ld hl, wVariableSprites + SPRITE_CONSOLE - SPRITE_VARS
	ld a, [wDecoConsole]
	call ToggleDecorationVisibility
	ld de, EVENT_PLAYERS_HOUSE_2F_DOLL_1
	ld hl, wVariableSprites + SPRITE_DOLL_1 - SPRITE_VARS
	ld a, [wDecoLeftOrnament]
	call ToggleOrnamentVisibility
	ld de, EVENT_PLAYERS_HOUSE_2F_DOLL_2
	ld hl, wVariableSprites + SPRITE_DOLL_2 - SPRITE_VARS
	ld a, [wDecoRightOrnament]
	call ToggleOrnamentVisibility
	ld de, EVENT_PLAYERS_HOUSE_2F_BIG_DOLL
	ld hl, wVariableSprites + SPRITE_BIG_DOLL - SPRITE_VARS
	ld a, [wDecoBigDoll]
; fallthrough
ToggleDecorationVisibility:
	and a
	jr z, .hide
	call _GetDecorationSprite
	ld [hl], a
	ld b, RESET_FLAG
	jmp EventFlagAction

.hide
	ld b, SET_FLAG
	jmp EventFlagAction

ToggleOrnamentVisibility:
; a plush whose species is gone (its record didn't load) is nothing
	cp DECO_LEFT_PLUSH
	jr c, ToggleDecorationVisibility
	push de
	push hl
	push af
	call GetPlushOnSide
	and a
	pop bc
	ld a, b
	pop hl
	pop de
	jr nz, ToggleDecorationVisibility
	xor a
	jr ToggleDecorationVisibility

_GetDecorationSprite:
	ld c, a
	push de
	push hl
	call GetDecorationSprite
	pop hl
	pop de
	ld a, c
	ret

PadCoords_de:
; adjusts coordinates, the same way as Script_changeblock
	ld a, d
	add 4
	ld d, a
	ld a, e
	add 4
	ld e, a
	jmp GetBlockLocation
