	const_def 4
	const STATS_SCREEN_PLACE_FRONTPIC ; 4
	const STATS_SCREEN_ANIMATE_MON    ; 5
	const STATS_SCREEN_ANIMATE_EGG    ; 6

StatsScreenInit:
	ld hl, StatsScreenMain
	ldh a, [hMapAnims]
	push af
	xor a
	ldh [hMapAnims], a ; disable overworld tile animations
	ld a, [wBoxAlignment] ; whether sprite is to be mirrorred
	push af
	ld a, [wJumptableIndex]
	ld b, a
	ld a, [wStatsScreenFlags]
	ld c, a

	push bc
	push hl
	call ClearBGPalettes
	call ClearTilemap
	call UpdateSprites
	farcall StatsScreen_LoadFont
	pop hl
	call _hl_
	call ClearBGPalettes
	call ClearTilemap
	pop bc

	; restore old values
	ld a, b
	ld [wJumptableIndex], a
	ld a, c
	ld [wStatsScreenFlags], a
	pop af
	ld [wBoxAlignment], a
	pop af
	ldh [hMapAnims], a
	ret

StatsScreenMain:
	xor a
	ld [wJumptableIndex], a
	ld [wStatsScreenFlags], a
	and ~STAT_PAGE_MASK
	or PINK_PAGE ; first_page
	ld [wStatsScreenFlags], a

.loop
	ld a, [wJumptableIndex]
	and ~(1 << 7)
	ld hl, StatsScreenPointerTable
	call JumpTable
	call StatsScreen_WaitAnim
	ld a, [wJumptableIndex]
	bit JUMPTABLE_EXIT_F, a
	jr z, .loop
	ret

StatsScreenPointerTable:
	dw MonStatsInit       ; regular pokémon
	dw EggStatsInit       ; egg
	dw StatsScreenWaitCry
	dw EggStatsJoypad
	dw StatsScreen_LoadPage
	dw StatsScreenWaitCry
	dw MonStatsJoypad
	dw StatsScreen_Exit

StatsScreen_WaitAnim:
	ld hl, wStatsScreenFlags
	bit STATS_SCREEN_ANIMATE_EGG, [hl]
	jr nz, .try_anim
	bit STATS_SCREEN_ANIMATE_MON, [hl]
	jr nz, .finish
	jmp DelayFrame

.try_anim
	farcall SetUpPokeAnim
	jr nc, .finish
	ld hl, wStatsScreenFlags
	res STATS_SCREEN_ANIMATE_EGG, [hl]
.finish
	ld hl, wStatsScreenFlags
	res STATS_SCREEN_ANIMATE_MON, [hl]
	farjp HDMATransferTilemapToWRAMBank3

StatsScreen_SetJumptableIndex:
	ld a, [wJumptableIndex]
	and JUMPTABLE_EXIT
	or h
	ld [wJumptableIndex], a
	ret

StatsScreen_Exit:
	ld hl, wJumptableIndex
	set JUMPTABLE_EXIT_F, [hl]
	ret

MonStatsInit:
	ld hl, wStatsScreenFlags
	res STATS_SCREEN_ANIMATE_EGG, [hl]
	call ClearBGPalettes
	call ClearTilemap
	farcall HDMATransferTilemapToWRAMBank3
	call StatsScreen_CopyToTempMon
	ld a, [wCurPartySpecies]
	cp EGG
	jr z, .egg
	call StatsScreen_InitUpperHalf
	ld hl, wStatsScreenFlags
	set STATS_SCREEN_PLACE_FRONTPIC, [hl]
	ld h, 4
	jr StatsScreen_SetJumptableIndex

.egg
; The egg page draws its pic and animation from wForm: give it the egg's pattern.
	ld a, EGG
	ld hl, wTempMon
	call GetMonDrawForm
	ld [wForm], a
	ld h, 1
	jr StatsScreen_SetJumptableIndex

EggStatsInit:
	call EggStatsScreen
	ld hl, wJumptableIndex
	inc [hl]
	ret

EggStatsJoypad:
	call StatsScreen_GetJoypad
	bit B_PAD_A, a
	jr nz, .quit
if DEF(_DEBUG)
	cp PAD_START
	jr z, .hatch
endc
	and PAD_DOWN | PAD_UP | PAD_A | PAD_B
if DEF(_DEBUG)
	jmp StatsScreen_JoypadAction
else
	jr StatsScreen_JoypadAction ; no-optimize Stub jump
endc

.quit
	ld h, 7
	jr StatsScreen_SetJumptableIndex

if DEF(_DEBUG)
.hatch
	ld a, [wMonType]
	or a
	jr nz, .skip
	push bc
	push de
	push hl
	ld a, [wCurPartyMon]
	ld bc, PARTYMON_STRUCT_LENGTH
	ld hl, wPartyMon1Happiness
	rst AddNTimes
	ld a, 1 ; no-optimize *hl = N
	ld [hl], a
	ld [wTempMonHappiness], a
	ld a, 127
	ld [wStepCount], a
	ld de, .HatchSoonString
	hlcoord 8, 17
	rst PlaceString
	ld hl, wStatsScreenFlags
	set STATS_SCREEN_ANIMATE_MON, [hl]
	pop hl
	pop de
	pop bc
.skip
	xor a
if DEF(_DEBUG)
	jr StatsScreen_JoypadAction
else
	jmp StatsScreen_JoypadAction
endc

.HatchSoonString:
	db "▶HATCH SOON!@"
endc

StatsScreen_LoadPage:
	call StatsScreen_LoadGFX
	ld hl, wStatsScreenFlags
	res STATS_SCREEN_PLACE_FRONTPIC, [hl]
	ld hl, wJumptableIndex
	inc [hl]
	ret

MonStatsJoypad:
	call StatsScreen_GetJoypad
	jr nc, .next
	ld h, 0
if DEF(_DEBUG)
	jmp StatsScreen_SetJumptableIndex
else
	jr StatsScreen_SetJumptableIndex ; no-optimize Stub jump
endc

.next
	and PAD_CTRL_PAD | PAD_A | PAD_B
	jr StatsScreen_JoypadAction

StatsScreenWaitCry:
	call IsSFXPlaying
	ret nc
	ld hl, wJumptableIndex
	inc [hl]
	ret

StatsScreen_CopyToTempMon:
	ld a, [wMonType]
	cp BUFFERMON
	jr nz, .not_tempmon
	ld a, [wBufferMonSpecies]
	ld [wCurSpecies], a
	call GetBaseData
	ld hl, wBufferMon
	ld de, wTempMon
	ld bc, PARTYMON_STRUCT_LENGTH
	rst CopyBytes
	jr .done

.not_tempmon
	farcall CopyMonToTempMon
	ld a, [wCurPartySpecies]
	cp EGG
	jr z, .done
	ld a, [wMonType]
	cp BOXMON
	jr c, .done
	farcall CalcTempmonStats
.done
	and a
	ret

StatsScreen_GetJoypad:
	call GetJoypad
	ldh a, [hJoyPressed]
	and a
	ret

StatsScreen_JoypadAction:
	push af
	ld a, [wStatsScreenFlags]
	and STAT_PAGE_MASK
	ld c, a
	pop af
	bit B_PAD_B, a
	jmp nz, .b_button
	bit B_PAD_LEFT, a
	jr nz, .d_left
	bit B_PAD_RIGHT, a
	jr nz, .d_right
	bit B_PAD_A, a
	jr nz, .a_button
	bit B_PAD_UP, a
	jr nz, .d_up
	bit B_PAD_DOWN, a
	ret z
	ld a, [wMonType]
	cp BUFFERMON
	jr z, .next_storage
	cp BOXMON
	ret nc
	and a
	ld a, [wPartyCount]
	jr z, .next_mon
	ld a, [wOTPartyCount]
.next_mon
	ld b, a
	ld a, [wCurPartyMon]
	inc a
	cp b
	ret z
	ld [wCurPartyMon], a
	ld b, a
	ld a, [wMonType]
	and a
	jr nz, .load_mon
	ld a, b
	inc a
	ld [wPartyMenuCursor], a
	jr .load_mon

.d_up
	ld a, [wMonType]
	cp BUFFERMON
	jr z, .prev_storage
	ld a, [wCurPartyMon]
	and a
	ret z
	dec a
	ld [wCurPartyMon], a
	ld b, a
	ld a, [wMonType]
	and a
	jr nz, .load_mon
	ld a, b
	inc a
	ld [wPartyMenuCursor], a
	jr .load_mon

.a_button
	ld a, c
	cp GREEN_PAGE
	jmp z, StatsScreen_MoveDetails
	call StatsScreen_LastPage
	cp c
	jr z, .b_button
.d_right
	call StatsScreen_LastPage
	inc c
	cp c
	jr nc, .set_page
	ld c, PINK_PAGE ; first page
	jr .set_page

.d_left
	dec c
	jr nz, .set_page
	call StatsScreen_LastPage
	ld c, a
	jr .set_page

.prev_storage
	farcall PrevStorageBoxMon
	jr nz, .load_storage_mon
	ret

.set_page
	ld a, [wStatsScreenFlags]
	and ~STAT_PAGE_MASK
	or c
	ld [wStatsScreenFlags], a
	ld h, 4
	jmp StatsScreen_SetJumptableIndex

.next_storage
	farcall NextStorageBoxMon
	ret z
.load_storage_mon
	ld a, [wBufferMonAltSpecies]
	ld [wCurPartySpecies], a
	ld [wCurSpecies], a
.load_mon
	ld h, 0
	jmp StatsScreen_SetJumptableIndex

.b_button
	ld h, 7
	jmp StatsScreen_SetJumptableIndex

StatsScreen_InitUpperHalf:
	call .PlaceHPBar
	xor a
	ldh [hBGMapMode], a
	ld a, [wBaseSpecies]
	ld [wCurSpecies], a
	call GetPokemonIndexFromID
	ld a, h
	ld h, l
	ld l, a
	push hl
	ld hl, sp + 0
	ld d, h
	ld e, l
	hlcoord 8, 0
	ld a, "№"
	ld [hli], a
	ld a, "."
	ld [hli], a
	lb bc, PRINTNUM_LEADINGZEROS | 2, 3
	call PrintNum
	add sp, 2
	hlcoord 14, 0
	call PrintLevel
	ld hl, .NicknamePointers
	call GetNicknamePointer
	call CopyNickname
	hlcoord 8, 2
	rst PlaceString
	hlcoord 18, 0
	call .PlaceGenderChar
	hlcoord 9, 4
	ld a, "/"
	ld [hli], a
	ld a, [wBaseSpecies]
	ld [wNamedObjectIndex], a
	call GetPokemonName
	rst PlaceString
	call StatsScreen_PlaceHorizontalDivider
	call StatsScreen_PlacePageSwitchArrows
	call StatsScreen_PlaceShinyIcon
	call PlaceCaughtBall
	jmp PlaceCosmeticFormSymbol

.PlaceHPBar:
	ld hl, wTempMonHP
	ld a, [hli]
	ld b, a
	ld c, [hl]
	ld hl, wTempMonMaxHP
	ld a, [hli]
	ld d, a
	ld e, [hl]
	farcall ComputeHPBarPixels
	ld hl, wCurHPPal
	call SetHPPal
	ld b, SCGB_STATS_SCREEN_HP_PALS
	call GetSGBLayout
	jmp DelayFrame

.PlaceGenderChar:
	push hl
	farcall GetGender
	pop hl
	ret c
	ld a, "♂"
	jr nz, .got_gender
	ld a, "♀"
.got_gender
	ld [hl], a
	ret

.NicknamePointers:
	dw wPartyMonNicknames
	dw wOTPartyMonNicknames
	dw wBufferMonNickname ; unused
	dw wBufferMonNickname ; unused
	dw wBufferMonNickname ; unused
	dw wBufferMonNickname

StatsScreen_PlaceVerticalDivider: ; unreferenced
; The Japanese stats screen has a vertical divider.
	hlcoord 7, 0
	ld bc, SCREEN_WIDTH
	ld d, SCREEN_HEIGHT
.loop
	ld [hl], $31 ; vertical divider
	add hl, bc
	dec d
	jr nz, .loop
	ret

StatsScreen_PlaceHorizontalDivider:
	hlcoord 0, 7
	ld b, SCREEN_WIDTH
	ld a, $62 ; horizontal divider (empty HP/exp bar)
.loop
	ld [hli], a
	dec b
	jr nz, .loop
	ret

StatsScreen_PlacePageSwitchArrows:
	hlcoord 12, 6
	ld [hl], "◀"
	hlcoord 19, 6
	ld [hl], "▶"
	ret

StatsScreen_PlaceShinyIcon:
	ld bc, wTempMonForm
	farcall CheckShininess
	ret nc
	ld a, [wTempMonSpecies]
	farcall GetShinyIcon
	hlcoord 19, 0
	ld [hl], a
	ret

PlaceCaughtBall:
; The ball this Pokémon is in, at (8, 6): its own picture from caught_balls.png copied over tile $32,
; in its colours (palette 6, _CGB_StatsScreenHPPals). A number past the last ball shows the Poké
; Ball's picture.
	ld a, [wTempMon + MON_CAUGHTBALL]
	and CAUGHT_BALL_MASK
	cp NUM_CAUGHT_BALLS
	jr c, .got_ball
	ld a, CAUGHT_POKE_BALL
.got_ball
	swap a ; a tile's 16 bytes
	ld e, a
	ld d, 0
	ld hl, CaughtBallsGFX
	add hl, de
	ld d, h
	ld e, l
	ld hl, vTiles2 tile STATS_CAUGHT_BALL_TILE
	lb bc, BANK(CaughtBallsGFX), 1
	call Get2bpp
	hlcoord 8, 6
	ld [hl], STATS_CAUGHT_BALL_TILE

; Uncomment to debug ball type being assigned correctly
; 	; Convert ball type (0-11) to display character
; 	cp 10
; 	jr c, .single_digit
; 	cp 10
; 	jr z, .ten
; 	cp 11
; 	jr z, .eleven
; 	jr .unknown
	
; .single_digit:
; 	add "0"  ; Convert 0-9 to "0"-"9"
; 	jr .display
	
; .ten:
; 	ld a, "A"  ; Display 10 as A
; 	jr .display
	
; .eleven:
; 	ld a, "B"  ; Display 11 as B
; 	jr .display
	
; .unknown:
; 	ld a, "?"  ; Display unknown values as ?
	
; .display:
; 	ld [hl], a
	ret

PlaceCosmeticFormSymbol:
	ld a, [wTempMonSpecies]
	call GetPokemonIndexFromID
	; hl = Pokemon Index
	dec hl ; the table is 0 indexed
	add hl, hl ; mult by 2 for table_width 2

	ld de, CosmeticFormSymbols
	add hl, de
	ld a, BANK(CosmeticFormSymbols)
	call GetFarWord
	; hl now has a pointer to to form symbol table

	ld a, h
	or l

	ret z ; return if mon has no forms with symbols

	ld a, [wTempMonForm]
	and FORM_MASK

	ld d, 0
	ld e, a
	add hl, de
	ld a, BANK(CosmeticFormSymbols)
	call GetFarWord
	; hl now has form symbol tile or 0 if none

	ld a, l
	or l
	ret z ; return if no symbol for this form

	hlcoord 8, 4
	ld [hl], a
	
	ret

StatsScreen_LoadGFX:
	ld a, [wBaseSpecies]
	ld [wTempSpecies], a
	ld [wCurSpecies], a
	xor a
	ldh [hBGMapMode], a
	call .ClearBox
	call .PageTilemap
	call .LoadPals
	ld hl, wStatsScreenFlags
	bit STATS_SCREEN_PLACE_FRONTPIC, [hl]
	jmp z, SetDefaultBGPAndOBP
	jmp StatsScreen_PlaceFrontpic

.ClearBox:
	ld a, [wStatsScreenFlags]
	and STAT_PAGE_MASK
	ld c, a
	call StatsScreen_LoadPageIndicators
	hlcoord 0, 8
	lb bc, 10, 20
	jmp ClearBox

.LoadPals:
	ld a, [wStatsScreenFlags]
	and STAT_PAGE_MASK
	ld c, a
	farcall LoadStatsScreenPals
	call DelayFrame
	ld hl, wStatsScreenFlags
	set STATS_SCREEN_ANIMATE_MON, [hl]
	ret

.PageTilemap:
	ld a, [wStatsScreenFlags]
	and STAT_PAGE_MASK
	dec a
	ld hl, .Jumptable
	jmp JumpTable

.Jumptable:
; entries correspond to *_PAGE constants
	table_width 2
	dw LoadPinkPage
	dw LoadGreenPage
	dw LoadBluePage
	dw LoadPurplePage
	assert_table_length NUM_STAT_PAGES

LoadPinkPage:
	hlcoord 0, 9
	ld b, $0
	predef DrawPlayerHP
	hlcoord 8, 9
	ld [hl], $41 ; right HP/exp bar end cap
	ld de, .Status_Type
	hlcoord 0, 12
	rst PlaceString
	ld a, [wTempMonPokerusStatus]
	ld b, a
	and $f
	jr nz, .HasPokerus
	ld a, b
	and $f0
	jr z, .NotImmuneToPkrs
	hlcoord 8, 8
	ld [hl], "." ; Pokérus immunity dot
.NotImmuneToPkrs:
	ld a, [wMonType]
	cp BOXMON
	jr z, .StatusOK
	hlcoord 6, 13
	push hl
	ld de, wTempMonStatus
	predef PlaceStatusString
	pop hl
	jr nz, .done_status
	jr .StatusOK
.HasPokerus:
	ld de, .PkrsStr
	hlcoord 1, 13
	rst PlaceString
	jr .done_status
.StatusOK:
	ld de, .OK_str
	rst PlaceString
.done_status
	; an Unown is purely its Hidden Power type
	ld a, [wTempMonSpecies]
	farcall IsUnownID
	jr z, .unown_type
	hlcoord 1, 15
	predef PrintMonTypes
	jr .done_types

.unown_type
	ld hl, wTempMon
	farcall GetMonStructHiddenPowerType
	ld b, a
	hlcoord 1, 15
	predef PrintType
.done_types
	hlcoord 9, 8
	ld de, SCREEN_WIDTH
	ld b, 10
	ld a, $31 ; vertical divider
.vertical_divider
	ld [hl], a
	add hl, de
	dec b
	jr nz, .vertical_divider
	ld de, .ExpPointStr
	hlcoord 10, 9
	rst PlaceString
	hlcoord 17, 14
	call .PrintNextLevel
	hlcoord 13, 10
	lb bc, 3, 7
	ld de, wTempMonExp
	call PrintNum
	call .CalcExpToNextLevel
	hlcoord 13, 13
	lb bc, 3, 7
	ld de, wExpToNextLevel
	call PrintNum
	ld de, .LevelUpStr
	hlcoord 10, 12
	rst PlaceString
	ld de, .ToStr
	hlcoord 14, 14
	rst PlaceString
	hlcoord 11, 16
	ld a, [wTempMonLevel]
	ld b, a
	ld de, wTempMonExp + 2
	predef FillInExpBar
	hlcoord 10, 16
	ld [hl], $40 ; left exp bar end cap
	hlcoord 19, 16
	ld [hl], $41 ; right exp bar end cap
	ret

.PrintNextLevel:
	ld a, [wTempMonLevel]
	push af
	cp MAX_LEVEL
	jr z, .AtMaxLevel
	inc a
	ld [wTempMonLevel], a
.AtMaxLevel:
	call PrintLevel
	pop af
	ld [wTempMonLevel], a
	ret

.CalcExpToNextLevel:
	ld a, [wTempMonLevel]
	cp MAX_LEVEL
	jr z, .AlreadyAtMaxLevel
	inc a
	ld d, a
	farcall CalcExpAtLevel
	ld hl, wTempMonExp + 2
	ldh a, [hQuotient + 3]
	sub [hl]
	dec hl
	ld [wExpToNextLevel + 2], a
	ldh a, [hQuotient + 2]
	sbc [hl]
	dec hl
	ld [wExpToNextLevel + 1], a
	ldh a, [hQuotient + 1]
	sbc [hl]
	ld [wExpToNextLevel], a
	ret

.AlreadyAtMaxLevel:
	ld hl, wExpToNextLevel
	xor a
	ld [hli], a
	ld [hli], a
	ld [hl], a
	ret

.Status_Type:
	db   "STATUS/"
	next "TYPE/@"

.OK_str:
	db "OK @"

.ExpPointStr:
	db "EXP POINTS@"

.LevelUpStr:
	db "LEVEL UP@"

.ToStr:
	db "TO@"

.PkrsStr:
	db "#RUS@"

LoadGreenPage:
	ld de, .Item
	hlcoord 0, 8
	rst PlaceString
	call .GetItemName
	hlcoord 8, 8
	rst PlaceString
	ld de, .Move
	hlcoord 0, 10
	rst PlaceString
	jr StatsScreen_PlaceMoves

.GetItemName:
	ld de, .ThreeDashes
	ld a, [wTempMonItem]
	and a
	ret z
	ld [wNamedObjectIndex], a
	jmp GetItemName

.Item:
	db "ITEM@"

.ThreeDashes:
	db "---@"

.Move:
	db "MOVES@"

StatsScreen_PlaceMoves:
; The moves page's moves and their PP, from wTempMon.
	hlcoord 7, 10
	lb bc, 2 * NUM_MOVES, SCREEN_WIDTH - 7
	call ClearBox
	ld hl, wTempMonMoves
	ld de, wListMoves_MoveIndicesBuffer
	ld bc, NUM_MOVES
	rst CopyBytes
	hlcoord 8, 10
	ld a, SCREEN_WIDTH * 2
	ld [wListMovesLineSpacing], a
	predef ListMoves
	hlcoord 12, 11
	ld a, SCREEN_WIDTH * 2
	ld [wListMovesLineSpacing], a
	predef_jump ListMovePP

DEF DETAILS_ROWS EQU 7 ; the top half's rows the move details draw over

StatsScreen_MoveDetails:
; A on the moves page: a cursor on the moves, and the top half shows the move under it, its type,
; power, accuracy and description. A party Pokémon outside battle and link can reorder its moves: A
; marks a move and A on another swaps them. B drops the mark, or puts the page back as it was.
	ld de, SFX_READ_TEXT_2
	call PlaySFX
	call StatsScreen_SaveTopHalf
	; The pic's animation can leave its box's cells on VRAM bank 1, where the text's tiles aren't:
	; the top half's text all goes in the mon palette, from bank 0.
	hlcoord 0, 0, wAttrmap
	ld bc, DETAILS_ROWS * SCREEN_WIDTH
	ld a, $1 ; mon palette
	rst ByteFill
	farcall HDMATransferAttrmapToWRAMBank3
	ld a, 1
	ld [wMenuCursorY], a
	xor a
	ld [wSwappingMove], a
.redraw
	call StatsScreen_PlaceMoveCursor
	call StatsScreen_PlaceMoveDetails
	farcall HDMATransferTilemapToWRAMBank3
.loop
	call DelayFrame
	call StatsScreen_GetJoypad
	jr z, .loop
	bit B_PAD_B, a
	jr nz, .b_button
	bit B_PAD_A, a
	jr nz, .a_button
	bit B_PAD_UP, a
	jr nz, .up
	bit B_PAD_DOWN, a
	jr z, .loop
	ld a, [wNumMoves] ; the last move's place, counting from 0
	inc a
	ld b, a
	ld a, [wMenuCursorY]
	cp b
	jr nc, .loop
	inc a
	jr .moved

.up
	ld a, [wMenuCursorY]
	dec a
	jr z, .loop
.moved
	ld [wMenuCursorY], a
	jr .redraw

.a_button
	call StatsScreen_CanReorderMoves
	jr nz, .loop
	ld de, SFX_READ_TEXT_2
	call PlaySFX
	ld a, [wSwappingMove]
	and a
	jr nz, .swap
	ld a, [wMenuCursorY]
	ld [wSwappingMove], a
	jr .redraw

.swap
	ld hl, wMenuCursorY
	cp [hl]
	jr z, .drop_mark ; the same move twice
	call StatsScreen_SwapMoves
	ld de, SFX_SWITCH_POKEMON
	call PlaySFX
	call WaitSFX
	call StatsScreen_PlaceMoves
.drop_mark
	xor a
	ld [wSwappingMove], a
	jr .redraw

.b_button
	ld de, SFX_READ_TEXT_2
	call PlaySFX
	ld a, [wSwappingMove]
	and a
	jr nz, .drop_mark
	call StatsScreen_RestoreTopHalf
	call StatsScreen_PlaceMoves
	farcall HDMATransferTilemapToWRAMBank3
	farjp HDMATransferAttrmapToWRAMBank3

StatsScreen_SaveTopHalf:
; Keep the top half's tiles and attributes in wTempTilemap while the move details are drawn there.
	hlcoord 0, 0
	decoord 0, 0, wTempTilemap
	call .Copy
	hlcoord 0, 0, wAttrmap
.Copy:
	ldh a, [rWBK]
	push af
	ld a, BANK(wTempTilemap)
	ldh [rWBK], a
	ld bc, DETAILS_ROWS * SCREEN_WIDTH
	rst CopyBytes ; de ends where the attributes go
	pop af
	ldh [rWBK], a
	ret

StatsScreen_RestoreTopHalf:
; Put back what StatsScreen_SaveTopHalf kept.
	hlcoord 0, 0, wTempTilemap
	decoord 0, 0
	call .Copy
	decoord 0, 0, wAttrmap
.Copy:
	ldh a, [rWBK]
	push af
	ld a, BANK(wTempTilemap)
	ldh [rWBK], a
	ld bc, DETAILS_ROWS * SCREEN_WIDTH
	rst CopyBytes ; hl ends where the attributes are
	pop af
	ldh [rWBK], a
	ret

StatsScreen_CanReorderMoves:
; z if this Pokémon's moves may be reordered: a party Pokémon, outside battle and link
	ld a, [wMonType]
	and a ; PARTYMON
	ret nz
	ld a, [wBattleMode]
	and a
	ret nz
	ld a, [wLinkMode]
	and a
	ret

StatsScreen_PlaceMoveCursor:
; ▶ beside the move under the cursor, ▷ beside a move marked to swap
	hlcoord 7, 10
	ld bc, SCREEN_WIDTH * 2
	ld e, 0
.loop
	inc e
	ld a, [wMenuCursorY]
	cp e
	ld a, "▶"
	jr z, .place
	ld a, [wSwappingMove]
	cp e
	ld a, "▷"
	jr z, .place
	ld a, " "
.place
	ld [hl], a
	add hl, bc
	ld a, e
	cp NUM_MOVES
	jr c, .loop
	ret

StatsScreen_SwapMoves:
; Swap moves [wSwappingMove] and [wMenuCursorY] (counting from 1) and their PP, in the party Pokémon
; and in wTempMon.
	ld a, [wCurPartyMon]
	ld hl, wPartyMon1
	call GetPartyLocation
	call .Swap
	ld hl, wTempMon
.Swap:
	push hl
	ld bc, MON_MOVES
	add hl, bc
	call .SwapBytes
	pop hl
	ld bc, MON_PP
	add hl, bc
.SwapBytes:
	ld a, [wSwappingMove]
	dec a
	ld e, a
	ld d, 0
	push hl
	add hl, de
	ld d, h
	ld e, l
	pop hl
	ld a, [wMenuCursorY]
	dec a
	ld c, a
	ld b, 0
	add hl, bc
	ld a, [de]
	ld b, [hl]
	ld [hl], a
	ld a, b
	ld [de], a
	ret

StatsScreen_PlaceMoveDetails:
; The top half: the type, power, accuracy and description of the move under the cursor.
	hlcoord 0, 0
	lb bc, DETAILS_ROWS, SCREEN_WIDTH
	call ClearBox
	ld a, [wMenuCursorY]
	dec a
	ld c, a
	ld b, 0
	ld hl, wTempMonMoves
	add hl, bc
	ld a, [hl]
	ld [wCurSpecies], a
	ld de, .TypeString
	hlcoord 1, 0
	rst PlaceString
	hlcoord 6, 0
	farcall MoveScreen_PrintMoveType
	ld de, .PowerAccuracyString
	hlcoord 1, 2
	rst PlaceString
	ld a, [wCurSpecies]
	ld l, a
	ld a, MOVE_POWER
	call GetMoveAttribute
	farcall MoveScreen_HiddenPowerPower
	hlcoord 5, 2
	cp 2
	jr c, .no_power
	call .PrintNumber
	jr .accuracy

.no_power
	ld de, .NoneString
	rst PlaceString
.accuracy
	ld a, [wCurSpecies]
	ld l, a
	ld a, MOVE_EFFECT
	call GetMoveAttribute
	hlcoord 14, 2
	cp EFFECT_ALWAYS_HIT
	jr z, .never_misses
	ld a, [wCurSpecies]
	ld l, a
	ld a, MOVE_ACC
	call GetMoveAttribute
	call StatsScreen_AccuracyPercent
	hlcoord 14, 2
	call .PrintNumber
	jr .description

.never_misses
	ld de, .NoneString
	rst PlaceString
.description
	hlcoord 1, 4
	predef_jump PrintMoveDescription

.PrintNumber:
	ld [wTextDecimalByte], a
	ld de, wTextDecimalByte
	lb bc, 1, 3
	jmp PrintNum

.TypeString:
	db "TYPE/@"

.PowerAccuracyString:
	db "ATK/     ACC/@"

.NoneString:
	db "---@"

StatsScreen_AccuracyPercent:
; in: a = an accuracy out of 255, as the move data has it
; out: a = it as a percent, rounded
	ldh [hMultiplicand + 2], a
	xor a
	ldh [hMultiplicand], a
	ldh [hMultiplicand + 1], a
	ld a, 100
	ldh [hMultiplier], a
	call Multiply
	ldh a, [hProduct + 3]
	add $ff / 2
	ldh [hDividend + 3], a
	ldh a, [hProduct + 2]
	adc 0
	ldh [hDividend + 2], a
	ld a, $ff
	ldh [hDivisor], a
	ld b, 4
	call Divide
	ldh a, [hQuotient + 3]
	ret

LoadBluePage:
	call .PlaceOTInfo
	hlcoord 10, 8
	ld de, SCREEN_WIDTH
	ld b, 10
	ld a, $31 ; vertical divider
.vertical_divider
	ld [hl], a
	add hl, de
	dec b
	jr nz, .vertical_divider
if DEF(_DEBUG)
	ld de, .HappinessString
	hlcoord 0, 15
	rst PlaceString
	hlcoord 2, 16
	lb bc, 1, 3
	ld de, wTempMonHappiness
	call PrintNum
endc
	hlcoord 11, 8
	ld bc, 6
	predef_jump PrintTempMonStats

if DEF(_DEBUG)
.HappinessString:
	db "HAPPINESS@"
endc

.PlaceOTInfo:
	ld de, IDNoString
	hlcoord 0, 9
	rst PlaceString
	ld de, OTString
	hlcoord 0, 12
	rst PlaceString
	hlcoord 2, 10
	lb bc, PRINTNUM_LEADINGZEROS | 2, 5
	ld de, wTempMonID
	call PrintNum
	ld hl, .OTNamePointers
	call GetNicknamePointer
	call CopyNickname
	farcall CorrectNickErrors
	hlcoord 2, 13
	rst PlaceString
	ld a, [wTempMonCaughtGender]
	and a
	ret z
	cp $7f
	ret z
	and CAUGHT_GENDER_MASK
	ld a, "♂"
	jr z, .got_gender
	ld a, "♀"
.got_gender
	hlcoord 9, 13
	ld [hl], a
	ret

.OTNamePointers:
	dw wPartyMonOTs
	dw wOTPartyMonOTs
	dw wBufferMonOT ; unused
	dw wBufferMonOT ; unused
	dw wBufferMonOT ; unused
	dw wBufferMonOT

StatsScreen_LastPage:
; out: a = the last page: PURPLE_PAGE once the Hidden Power page is unlocked, else BLUE_PAGE
	push bc
	push de
	push hl
	ld de, EVENT_HIDDEN_POWER_PAGE_UNLOCKED
	ld b, CHECK_FLAG
	call EventFlagAction
	ld a, c
	and a
	ld a, BLUE_PAGE
	jr z, .done
	ld a, PURPLE_PAGE
.done
	pop hl
	pop de
	pop bc
	ret

LoadPurplePage:
; Hidden Power: its type, power and side, and a bar for its level.
	ld de, .HiddenPowerString
	hlcoord 0, 10
	rst PlaceString
	ld de, .TypeString
	hlcoord 0, 12
	rst PlaceString
	ld hl, wTempMon
	farcall GetMonStructHiddenPowerType
	ld b, a
	hlcoord 1, 13
	predef PrintType
	farcall StatsScreen_PlaceHiddenPowerDetails
	hlcoord 0, 15
	ld [hl], $40 ; left bar end cap
	hlcoord 9, 15
	ld [hl], $41 ; right bar end cap
	ld a, [wTempMonHPLevel]
	and HP_LEVEL_MASK
	hlcoord 1, 15
	; fallthrough

DrawHiddenPowerBar:
; Fill 8 tiles at hl left to right for a Hidden Power level, 0 empty to MAX_HP_LEVEL full, with the
; HP bar's left-filled tiles (the EXP bar fills right to left).
; in: a = the level
	assert MAX_HP_LEVEL == 15, "the bar's pixel maths expects levels 0-15"
	; pixels = (level * 17 + 3) / 4, 0 to 64: 4 or 5 per level
	ld b, a
	swap a ; * 16
	add b
	add 3
	rra ; the carry is the sum's 9th bit
	srl a
	ld e, a
	ld c, 8 ; tiles
.tile
	ld a, e
	sub TILE_WIDTH
	jr c, .last
	ld e, a
	ld a, $6a ; full bar
	ld [hli], a
	dec c
	jr nz, .tile
	ret

.last
	ld a, $62 ; empty bar
	add e ; a partial tile, or empty for 0
	ld [hli], a
	ld e, 0 ; any tiles after it are empty
	dec c
	jr nz, .tile
	ret

LoadPurplePage.HiddenPowerString:
	db "HIDDEN POWER@"

LoadPurplePage.TypeString:
	db "TYPE/@"

IDNoString:
	db "<ID>№.@"

OTString:
	db "OT/@"

StatsScreen_PlaceFrontpic:
	ld a, [wTempMonForm]
	ld [wForm], a
	call StatsScreen_GetAnimationParam
	jr c, .egg
	and a
	jr z, .no_cry
	jr .cry

.egg
	call .AnimateEgg
	jmp SetDefaultBGPAndOBP

.no_cry
	call .AnimateMon
	jmp SetDefaultBGPAndOBP

.cry
	call SetDefaultBGPAndOBP
	call .AnimateMon
	ld a, [wCurPartySpecies]
	jmp PlayMonCry2

.AnimateMon:
	ld hl, wStatsScreenFlags
	set STATS_SCREEN_ANIMATE_MON, [hl]
	ld a, [wCurPartySpecies]
	call GetPokemonIndexFromID
	ld a, l
	cp LOW(UNOWN)
	ld a, h
	hlcoord 0, 0
	jmp nz, PrepMonFrontpic
	if HIGH(UNOWN) == 0
		and a
	elif HIGH(UNOWN) == 1
		dec a
	else
		cp HIGH(UNOWN)
	endc
	jmp nz, PrepMonFrontpic
	xor a ; box alignment is 0 for unown
	ld [wBoxAlignment], a
	jmp _PrepMonFrontpic

.AnimateEgg:
	ld a, [wCurPartySpecies]
	push hl
	call GetPokemonIndexFromID
	ld a, l
	cp LOW(UNOWN)
	ld a, h
	pop hl
	jr nz, .not_unown_egg
	if HIGH(UNOWN) == 0
		and a
	elif HIGH(UNOWN) == 1
		dec a
	else
		cp HIGH(UNOWN)
	endc
	jr z, .unownegg
.not_unown_egg
	ld a, TRUE
	ld [wBoxAlignment], a
	jr .get_animation
.unownegg
	xor a
	ld [wBoxAlignment], a
	; fallthrough

.get_animation
	ld a, [wCurPartySpecies]
	call IsAPokemon
	ret c
	call StatsScreen_LoadTextboxSpaceGFX
	ld de, vTiles2 tile $00
	predef GetAnimatedFrontpic
	hlcoord 0, 0
	lb de, $0, ANIM_MON_MENU
	predef LoadMonAnimation
	ld hl, wStatsScreenFlags
	set STATS_SCREEN_ANIMATE_EGG, [hl]
	ret

StatsScreen_GetAnimationParam:
	ld a, [wMonType]
	ld hl, .Jumptable
	jmp JumpTable

.Jumptable:
	dw .PartyMon
	dw .OTPartyMon
	dw .BoxMon ; unused
	dw .Tempmon ; unused
	dw .Wildmon
	dw .Buffermon

.PartyMon:
	ld a, [wCurPartyMon]
	ld hl, wPartyMon1
	ld bc, PARTYMON_STRUCT_LENGTH
	rst AddNTimes
	ld b, h
	ld c, l
	jr .CheckEggFaintedFrzSlp

.OTPartyMon:
	xor a
	ret

.BoxMon:
.Buffermon
.Tempmon:
	ld bc, wTempMonSpecies
; fallthrough
.CheckEggFaintedFrzSlp:
	ld a, [wCurPartySpecies]
	cp EGG
	jr z, .egg
	call CheckFaintedFrzSlp
	jr c, .FaintedFrzSlp
.egg
	xor a
	scf
	ret

.Wildmon:
	ld a, $1
	and a
	ret

.FaintedFrzSlp:
	xor a
	ret

StatsScreen_LoadTextboxSpaceGFX:
	push hl
	push de
	push bc
	push af
	call DelayFrame
	ldh a, [rVBK]
	push af
	ld a, $1
	ldh [rVBK], a
	ld de, TextboxSpaceGFX
	lb bc, BANK(TextboxSpaceGFX), 1
	ld hl, vTiles2 tile " "
	call Get2bpp
	pop af
	ldh [rVBK], a
	jmp PopAFBCDEHL

EggStatsScreen:
	xor a
	ldh [hBGMapMode], a
	ld hl, wCurHPPal
	call SetHPPal
	ld b, SCGB_STATS_SCREEN_HP_PALS
	call GetSGBLayout
	call StatsScreen_PlaceHorizontalDivider
	ld de, EggString
	hlcoord 8, 1
	rst PlaceString
	ld de, IDNoString
	hlcoord 8, 3
	rst PlaceString
	ld de, OTString
	hlcoord 8, 5
	rst PlaceString
	ld de, FiveQMarkString
	hlcoord 11, 3
	rst PlaceString
	ld de, FiveQMarkString
	hlcoord 11, 5
	rst PlaceString
if DEF(_DEBUG)
	ld de, .PushStartString
	hlcoord 8, 17
	rst PlaceString
	jr .placed_push_start

.PushStartString:
	db "▶PUSH START.@"

.placed_push_start
endc
	ld a, [wTempMonHappiness] ; egg status (step cycles left)
	ld de, EggSoonString
	cp $2
	jr c, .picked ; picked if 0-1
	ld de, EggCloseString
	cp $4
	jr c, .picked ; picked if 2-3
	ld de, EggMoreTimeString
	cp $9 ; picked if 4-8
	jr c, .picked
	ld de, EggALotMoreTimeString ; picked if 9+
.picked
	hlcoord 1, 9
	rst PlaceString
	ld hl, wStatsScreenFlags
	set STATS_SCREEN_ANIMATE_MON, [hl]
	call SetDefaultBGPAndOBP
	call DelayFrame
	hlcoord 0, 0
	call PrepMonFrontpic
	farcall HDMATransferTilemapToWRAMBank3
	call StatsScreen_AnimateEgg

	ld a, [wTempMonHappiness]
	cp 2
	ret nc ; play sfx if 0-1
	ld de, SFX_2_BOOPS
	jmp PlaySFX

EggString:
	db "EGG@"

FiveQMarkString:
	db "?????@"

EggSoonString:
	db   "It's making sounds"
	next "inside. It's going"
	next "to hatch soon!@"

EggCloseString:
	db   "It moves around"
	next "inside sometimes."
	next "It must be close"
	next "to hatching.@"

EggMoreTimeString:
	db   "Wonder what's"
	next "inside? It needs"
	next "more time, though.@"

EggALotMoreTimeString:
	db   "This EGG needs a"
	next "lot more time to"
	next "hatch.@"

StatsScreen_AnimateEgg:
	call StatsScreen_GetAnimationParam
	ret nc
	ld a, [wTempMonHappiness]
	ld e, $7
	cp 2
	jr c, .animate ; 0-1 step cycles left = more active animation
	ld e, $8
	cp 4
	ret nc ; 2-3 = less active animation. 4+ = no animation
.animate
	push de
	ld a, $1
	ld [wBoxAlignment], a
	call StatsScreen_LoadTextboxSpaceGFX
	ld de, vTiles2 tile $00
	predef GetAnimatedFrontpic
	pop de
	hlcoord 0, 0
	ld d, $0
	predef LoadMonAnimation
	ld hl, wStatsScreenFlags
	set STATS_SCREEN_ANIMATE_EGG, [hl]
	ret

StatsScreen_LoadPageIndicators:
; A small square for every page, two columns apart and ending at column 17 (so the first is at 13,
; or 11 once the Hidden Power page is unlocked), and a large one for the current page.
; in: c = the current page
	call StatsScreen_LastPage
	ld b, a
	ld e, a
.small_square
	ld a, $36 ; first of 4 small square tiles
	call .square_for_page
	dec e
	jr nz, .small_square
	ld e, c
	ld a, $3a ; first of 4 large square tiles
	; fallthrough

.square_for_page
; in: a = the square's first tile, b = the last page, e = the page
	push bc
	push de
	push af
	ld a, b
	sub e
	add a
	cpl
	add 17 + 1 ; 17 - 2 * (last page - page)
	ld e, a
	ld d, 0
	hlcoord 0, 5
	add hl, de
	pop af
	call .load_square
	pop de
	pop bc
	ret

.load_square
	push bc
	ld [hli], a
	inc a
	ld [hld], a
	ld bc, SCREEN_WIDTH
	add hl, bc
	inc a
	ld [hli], a
	inc a
	ld [hl], a
	pop bc
	ret

CopyNickname:
	ld de, wStringBuffer1
	ld bc, MON_NAME_LENGTH
	push de
	rst CopyBytes
	pop de
	ret

GetNicknamePointer:
	ld a, [wMonType]
	add a
	ld c, a
	ld b, 0
	add hl, bc
	ld a, [hli]
	ld h, [hl]
	ld l, a
	ld a, [wMonType]
	cp BUFFERMON
	ret z
	ld a, [wCurPartyMon]
	jmp SkipNames

CheckFaintedFrzSlp:
	ld hl, MON_HP
	add hl, bc
	ld a, [hli]
	or [hl]
	jr z, .fainted_frz_slp
	ld hl, MON_STATUS
	add hl, bc
	ld a, [hl]
	and 1 << FRZ | SLP_MASK
	jr nz, .fainted_frz_slp
	and a
	ret

.fainted_frz_slp
	scf
	ret

CaughtBallsGFX:
; a picture for each ball, in caught-ball order (MASTER_BALL first)
INCBIN "gfx/stats/caught_balls.2bpp"
	assert @ - CaughtBallsGFX == NUM_CAUGHT_BALLS tiles
