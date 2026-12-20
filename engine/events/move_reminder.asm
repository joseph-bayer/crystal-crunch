; The Blackthorn Move Reminder: he teaches a party mon a level-up move it has reached and doesn't
; know, its own species' or an earlier evolution's, for free. Egg, TM/HM and tutor moves aren't
; offered.

MoveReminder:
	ld hl, .IntroText
	call PrintText
	call YesNoBox
	jr c, .declined
	ld hl, .AskWhichMonText
	call PrintText
	farcall SelectMonFromParty
	jr c, .declined
	ld a, [wCurPartySpecies]
	cp EGG
	jr z, .egg
	call BuildMoveReminderList
	ld a, [wMoveReminderMoveCount]
	and a
	jr z, .nothing
	ld hl, .AskWhichMoveText
	call PrintText
	call ChooseMoveReminderMove
	jr c, .declined
	ld a, [wMenuSelection]
	call GetMoveReminderMoveID
	ld [wPutativeTMHMMove], a
	ld [wNamedObjectIndex], a
	call GetMoveName
	call CopyName1 ; LearnMove names the move from wStringBuffer2
	ld hl, .AskTeachText
	call PrintText
	call YesNoBox
	jr c, .declined
	predef LearnMove
	ld a, b
	and a
	jr z, .declined
	ld hl, .DoneText
	jmp PrintText

.egg
	ld hl, .EggText
	jmp PrintText

.nothing
	ld hl, .NothingText
	call PrintText
.declined
	ld hl, .NoComeAgainText
	jmp PrintText

.IntroText:
	text_far _DeleterIntroText
	text_end

.AskWhichMonText:
	text_far _DeleterAskWhichMonText
	text_end

.EggText:
	text_far _DeleterEggText
	text_end

.NothingText:
	text_far _MoveReminderNothingText
	text_end

.AskWhichMoveText:
	text_far _DeleterAskWhichMoveText
	text_end

.AskTeachText:
	text_far _AskDeleteMoveText
	text_end

.DoneText:
	text_far _DeleterForgotMoveText
	text_end

.NoComeAgainText:
	text_far _DeleterNoComeAgainText
	text_end

BuildMoveReminderList:
; Lists in wMoveReminderMoves, ScrollingMenu's way, the level-up moves the party mon wCurPartyMon
; has reached and doesn't know: its own species', then each earlier stage's back to the first, at
; or below its level, each once, up to MAX_MOVE_REMINDER_MOVES. Their indexes are in
; wMoveReminderMoveIndexes, in the same places.
	xor a
	ld [wMoveReminderMoveCount], a
	dec a
	ld [wMoveReminderMoves], a
	ld a, MON_LEVEL
	call GetPartyParamLocation
	ld a, [hl]
	ld [wMoveReminderLevel], a
	ld a, MON_SPECIES
	call GetPartyParamLocation
	ld a, [hl]
	call GetPokemonIndexFromID
.stage_loop
	push hl
	call .AddStageMoves
	pop hl
	call .GetPreEvolution
	jr nc, .stage_loop
	ret

.AddStageMoves:
; Adds species hl's level-up moves the mon has reached.
	ld b, h
	ld c, l
	ld hl, EvosAttacksPointers
	ld a, BANK(EvosAttacksPointers)
	call LoadDoubleIndirectPointer
.skip_evolutions
	ld a, b
	call GetFarByte ; its method, or 0 at the end
	inc hl
	and a
	jr z, .move_loop
	call .SkipEvolutionRow
	jr .skip_evolutions

.move_loop
	ld a, b
	call GetFarByte ; its level, or 0 at the end
	inc hl
	and a
	ret z
	ld c, a
	ld a, [wMoveReminderLevel]
	cp c
	jr c, .not_reached
	ld a, b
	call GetFarByte
	ld e, a
	inc hl
	ld a, b
	call GetFarByte
	ld d, a
	inc hl
	push hl
	push bc
	call .AddMove
	pop bc
	pop hl
	jr .move_loop

.not_reached
	inc hl
	inc hl
	jr .move_loop

.AddMove:
; Adds move index de, unless the list is full, the mon knows it or it's listed already.
	ld a, [wMoveReminderMoveCount]
	cp MAX_MOVE_REMINDER_MOVES
	ret nc
	ld a, MON_MOVES
	call GetPartyParamLocation
	ld b, NUM_MOVES
.known_loop
	ld a, [hli]
	and a
	jr z, .known_next
	push hl
	call GetMoveIndexFromID
	ld a, l
	cp e
	jr nz, .not_known
	ld a, h
	cp d
	jr nz, .not_known
	pop hl
	ret

.not_known
	pop hl
.known_next
	dec b
	jr nz, .known_loop

	ld hl, wMoveReminderMoveIndexes
	ld a, [wMoveReminderMoveCount]
	and a
	jr z, .add
	ld b, a
.listed_loop
	ld a, [hli]
	cp e
	jr nz, .listed_next
	ld a, [hl]
	cp d
	ret z
.listed_next
	inc hl
	dec b
	jr nz, .listed_loop

.add
; hl is just past the listed indexes
	ld a, e
	ld [hli], a
	ld [hl], d
	ld hl, wMoveReminderMoveCount
	ld a, [hl]
	inc [hl]
	ld c, a
	ld b, 0
	ld hl, wMoveReminderMoves
	add hl, bc
	ld [hli], a
	ld [hl], -1
	ret

.GetPreEvolution:
; hl = a species index. Returns hl = the species that evolves into it, or carry if none does.
	ld d, h
	ld e, l
	ld bc, 1
.species_loop
	push bc
	ld hl, EvosAttacksPointers
	ld a, BANK(EvosAttacksPointers)
	call LoadDoubleIndirectPointer
.evo_loop
	ld a, b
	call GetFarByte ; its method, or 0 at the end
	inc hl
	and a
	jr z, .next_species
	call .SkipEvolutionParameters
	ld a, b
	call GetFarByte
	inc hl
	ld c, a
	ld a, b
	call GetFarByte
	inc hl
	cp d
	jr nz, .evo_loop
	ld a, c
	cp e
	jr nz, .evo_loop
	pop hl
	and a
	ret

.next_species
	pop bc
	inc bc
	ld a, c
	cp LOW(NUM_POKEMON + 1)
	jr nz, .species_loop
	ld a, b
	cp HIGH(NUM_POKEMON + 1)
	jr nz, .species_loop
	scf
	ret

.SkipEvolutionRow:
; a = an evolution's method, hl = just past it. Returns hl past the row.
	call .SkipEvolutionParameters
	inc hl ; its species
	inc hl
	ret

.SkipEvolutionParameters:
; a = an evolution's method, hl = just past it. Returns hl past its parameters: one byte for every
; method but those that take two, an item or a level and a stat comparison.
	cp EVOLVE_LEVEL
	jr z, .one_parameter
	cp EVOLVE_HAPPINESS
	jr z, .one_parameter
	inc hl
.one_parameter
	inc hl
	ret

GetMoveReminderMoveID:
; a = a place in the list. Returns a = its move's ID.
	ld l, a
	ld h, 0
	add hl, hl
	ld bc, wMoveReminderMoveIndexes
	add hl, bc
	ld a, [hli]
	ld h, [hl]
	ld l, a
	jmp GetMoveIDFromIndex

ChooseMoveReminderMove:
; Lets the player pick from wMoveReminderMoves, above the text box. Returns carry if cancelled,
; else the move's place in the list in [wMenuSelection].
; InitScrollingMenu draws the list's frame one tile outside its menu box, where the box's own
; backup doesn't reach, so the whole screen is backed up first and brought back afterwards.
	ld hl, .ScreenBackupHeader
	call LoadMenuHeader
	ld hl, .MenuHeader
	call LoadMenuHeader
	call InitScrollingMenu
	call UpdateSprites
	xor a
	ld [wMenuScrollPosition], a
	call ScrollingMenu
	call ExitMenu
	call CloseWindow
	ld a, [wMenuJoypad]
	cp PAD_B
	jr z, .cancel
	and a
	ret

.cancel
	scf
	ret

.ScreenBackupHeader:
	db MENU_BACKUP_TILES ; flags
	menu_coords 0, 0, SCREEN_WIDTH - 1, SCREEN_HEIGHT - 1
	dw NULL
	db 1 ; default option

.MenuHeader:
; The frame goes around this, at 5, 0 to 19, 11, just above the text box
	db MENU_BACKUP_TILES ; flags
	menu_coords 6, 1, SCREEN_WIDTH - 2, 10
	dw .MenuData
	db 1 ; default option

.MenuData:
	db SCROLLINGMENU_DISPLAY_ARROWS ; flags
	db 5, 0 ; rows, columns
	db SCROLLINGMENU_ITEMS_NORMAL ; item format
	dbw 0, wMoveReminderMoveCount
	dba .PlaceMoveName
	dba NULL
	dba NULL

.PlaceMoveName:
	push de
	ld a, [wMenuSelection]
	call GetMoveReminderMoveID
	ld [wNamedObjectIndex], a
	call GetMoveName
	pop hl
	jmp PlaceString
