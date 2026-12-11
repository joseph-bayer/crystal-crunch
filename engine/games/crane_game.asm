; The CRANE GAME: pay coins, the claw sweeps along the rail on its own, and A drops it onto the
; plushes riding the belt. A plush it takes goes down the chute and home, recorded in wPlushes. An
; item ball rides with them, a vitamin inside.

; the claw, in pixels on screen (its left and top edges; it's 16x16)
DEF CRANE_LEFT         EQU 24  ; the ends of its sweep
DEF CRANE_RIGHT        EQU 136
DEF CRANE_TOP          EQU 16  ; at rest, just under the rail
DEF CRANE_RAIL_Y       EQU 8   ; the trolley's top edge, on the rail
DEF CRANE_LOW          EQU 62  ; lowered onto the belt
DEF CRANE_CHUTE_X      EQU 8   ; over the chute
; the plushes, on the belt
DEF CRANE_SHELF_Y      EQU 72  ; their top edge on the belt
DEF CRANE_BELT_START   EQU 24  ; one comes out from behind the chute's wall here...
DEF CRANE_BELT_END     EQU 160 ; ...and goes back in behind the frame, gone by here
DEF CRANE_WALL_X       EQU 32  ; the chute's wall: a plush's column left of it isn't drawn
DEF CRANE_BELT_FIRST   EQU 56  ; the first one's left edge when the machine starts
DEF CRANE_BELT_GAP     EQU (CRANE_BELT_END - CRANE_BELT_START) / CRANE_SLOTS ; between them
DEF CRANE_BELT_FRAMES  EQU 2   ; frames a pixel
DEF CRANE_REACH_LEFT   EQU 40  ; the claw can take only a plush all out on the belt
DEF CRANE_REACH_RIGHT  EQU 136
DEF CRANE_HELD_OFFSET  EQU 10  ; a held one's top edge below the claw's
DEF CRANE_BALL_SINK    EQU 2   ; the item ball sits this much lower on the belt than a plush
DEF CRANE_DROP_SHIFT   EQU 4   ; one let go over the chute falls this far right of the claw, centered in it
	assert CRANE_BELT_FIRST + (CRANE_SLOTS - 1) * CRANE_BELT_GAP < CRANE_BELT_END
DEF CRANE_GRAB_REACH   EQU 7   ; the claw takes a plush whose left edge is this near its own, or nearer
DEF CRANE_CLOSE_FRAMES EQU 20
DEF CRANE_STEP         EQU 37  ; a pick's walk through the species (251 is prime: it meets them all)

; tiles
DEF CRANE_CLAW_OPEN    EQU $00 ; OBJ tiles (gfx/crane_game/claw.png): the claw open, then closed,
DEF CRANE_CLAW_SHUT    EQU $04 ; the cable, the trolley's two halves and a blank one
DEF CRANE_CABLE        EQU $08
DEF CRANE_TROLLEY      EQU $09
DEF NUM_CRANE_OBJ_TILES EQU 12
DEF CRANE_PLUSH_TILES  EQU $10 ; each stock slot's icon after it, 8 tiles apiece
DEF CRANE_CLAW_PAL     EQU CRANE_SLOTS ; each slot takes the OBJ palette of its number

; the BG: gfx/crane_game/screen.png, the whole screen (see "Graphics and palettes")
DEF CRANE_CABINET_HEIGHT EQU 12 ; the cabinet's rows from the top; the strip below them
DEF CRANE_SCREEN_TILES  EQU 126 ; its tiles at most, vTiles2 $00 on (the Makefile's crane_screen_tiles)
DEF CRANE_WHEEL_X       EQU 5  ; the belt's wheels: as the belt runs, every cell showing the tile here
DEF CRANE_WHEEL_Y       EQU 11 ; trades it with its turned drawing and back
DEF CRANE_WHEEL_TURNED  EQU CRANE_SCREEN_TILES ; the turned drawing (gfx/crane_game/wheels.png), in vTiles2 right after the screen's tiles
	assert CRANE_WHEEL_TURNED < " ", "the wheel's turned drawing must come before the font's space"
DEF CRANE_WHEEL_PIXELS  EQU 4  ; the belt's pixels between trades
; the strip under the cabinet (its art in screen.png): the prize bin under the tube, the CREDITS and
; TRIES counters, the mascot's window, and along the bottom the one row of text with the buttons
DEF CRANE_MASCOT_X      EQU 14 ; its window, a 5x5 frame of gfx/crane_game/clefairy.png
DEF CRANE_MASCOT_Y      EQU 12
DEF CRANE_MASCOT_SIZE   EQU 5
DEF CRANE_TEXT_Y        EQU SCREEN_HEIGHT - 1 ; the row of text: the small font, the buttons in it
DEF CRANE_COUNTERS_Y    EQU 14 ; the counters' lit digits, Ball's and the JUGGLER's
DEF CRANE_CREDITS_X     EQU 5  ; CREDITS: the coins, four digits
DEF CRANE_CREDITS_DIGITS EQU 4
DEF CRANE_LAMP_X        EQU 10 ; TRIES' lamp, lit while a credit has tries left
DEF CRANE_TRIES_X       EQU 11 ; TRIES: the credit's drops left, two digits
DEF CRANE_TRIES_DIGITS  EQU 2
DEF CRANE_BIN_X         EQU 1  ; the prize bin: a won plush falls through the tube into it and stays
DEF CRANE_BIN_Y         EQU 13 ; there until the next credit
DEF CRANE_BIN_SIZE      EQU 3
	assert CRANE_MASCOT_Y + CRANE_MASCOT_SIZE <= CRANE_TEXT_Y
	assert CRANE_CABINET_HEIGHT < CRANE_BIN_Y && CRANE_BIN_Y + CRANE_BIN_SIZE <= CRANE_TEXT_Y
; in pixels on screen: where a won plush settles in the bin, a few pixels off its floor
DEF CRANE_BIN_LEFT      EQU CRANE_CHUTE_X + CRANE_DROP_SHIFT
DEF CRANE_BIN_REST      EQU (CRANE_BIN_Y + CRANE_BIN_SIZE) * TILE_WIDTH - 2 * TILE_WIDTH - 2
	assert CRANE_BIN_LEFT >= CRANE_BIN_X * TILE_WIDTH && \
		CRANE_BIN_LEFT + 2 * TILE_WIDTH <= (CRANE_BIN_X + CRANE_BIN_SIZE) * TILE_WIDTH
DEF CRANE_BOUNCE_STEP   EQU 2  ; frames each of its bounce's heights shows
; the strip's tiles in VRAM bank 1 (BG_BANK1), where nothing else on this screen is
DEF CRANE_TEXT_TILES    EQU $00 ; the row of text
DEF CRANE_BUTTON_A      EQU CRANE_TEXT_TILES + SCREEN_WIDTH
DEF CRANE_BUTTON_B      EQU CRANE_BUTTON_A + 1
DEF CRANE_BLANK         EQU CRANE_BUTTON_B + 1 ; all paper, where a button isn't shown
DEF CRANE_DIGIT_TILES   EQU CRANE_BLANK + 1 ; 0-9, then every segment unlit
DEF CRANE_DIGIT_UNLIT   EQU 10
DEF CRANE_LAMP_LIT      EQU CRANE_DIGIT_TILES + CRANE_DIGIT_UNLIT + 1 ; the picture's lamp, then dark
DEF CRANE_LAMP_DARK     EQU CRANE_LAMP_LIT + 1
DEF NUM_CRANE_STRIP_TILES EQU CRANE_LAMP_DARK + 1
DEF CRANE_MASCOT_TILES  EQU $80 ; the mascot's tiles, each different one once (clefairy.tilemap)
	assert NUM_CRANE_STRIP_TILES <= CRANE_MASCOT_TILES
; BG palettes: the picture's from 0 (6 at most), then the counters' digits', then the mascot's,
; which the row of text shares. A plush behind the background shows only over colour 0: the build
; makes the bin's dark grey colour 0 of the bin's palette, and the strip's black colour 0 of the
; strip's (the Makefile's crane_palette_cells), so it passes behind the strip's other colours and
; shows in the bin. The lamp keeps the picture's palette for its cell, the strip's.
DEF CRANE_DIGITS_PAL    EQU 6
DEF CRANE_STRIP_PAL     EQU 7
DEF CRANE_DIGITS_ATTR   EQU CRANE_DIGITS_PAL | BG_BANK1
DEF CRANE_STRIP_ATTR    EQU CRANE_STRIP_PAL | BG_BANK1 ; the row of text, the mascot
; the buttons in a message: each sits in a tile of its own, on a whole tile of the row
DEF CRANE_A_BUTTON_CHAR EQU $01
DEF CRANE_B_BUTTON_CHAR EQU $02
DEF CRANE_NO_BUTTON     EQU -1
; the mascot's frames (idle 0-1, cheer 2-3, big cheer 4-5, slump 6) and how long each stays up
DEF CRANE_MASCOT_FRAMES EQU 7
DEF CRANE_MASCOT_STEP           EQU 16 ; idle: calm
DEF CRANE_MASCOT_CHEER_STEP     EQU 6  ; cheer: a quick hop
DEF CRANE_MASCOT_BIG_CHEER_STEP EQU 5  ; big cheer: the same hop, quicker

; wCraneMascot: how the mascot takes the last drop, until the next drop
	const_def
	const CRANE_MASCOT_IDLE      ; 0
	const CRANE_MASCOT_CHEER     ; 1: a plush or the ball won
	const CRANE_MASCOT_BIG_CHEER ; 2: the win that empties the belt
	const CRANE_MASCOT_SLUMP     ; 3: a miss
DEF NUM_CRANE_MASCOT_STATES EQU const_value

; wCraneBar: what A and B do while a message shows (the buttons themselves are in its text)
	const_def
	const CRANE_BAR_NONE ; 0
	const CRANE_BAR_PLAY ; 1: A plays, B quits
	const CRANE_BAR_DROP ; 2: A drops the claw
	const CRANE_BAR_OK   ; 3: A goes on
DEF NUM_CRANE_BARS EQU const_value

; wJumptableIndex
	const_def
	const CRANE_ASK      ; 0
	const CRANE_START    ; 1
	const CRANE_SWEEP    ; 2
	const CRANE_LOWER    ; 3
	const CRANE_GRAB     ; 4
	const CRANE_RAISE    ; 5
	const CRANE_CARRY    ; 6
	const CRANE_FALL     ; 7
	const CRANE_BOUNCE   ; 8
	const CRANE_WIN      ; 9
	const CRANE_MISS     ; 10
	const CRANE_NEXT     ; 11
	const CRANE_QUIT     ; 12

CraneGame::
; The special: like the other Game Corner games, only with coins and the Coin Case.
	ld hl, wCoins
	ld a, [hli]
	or [hl]
	jr z, .no_coins
	ld hl, COIN_CASE
	call GetItemIDFromIndex
	ld [wCurItem], a
	ld hl, wNumItems
	call CheckItem
	jr nc, .no_coin_case
	ld a, BANK(_CraneGame)
	ld hl, _CraneGame
	farjp StartGameCornerGame

.no_coins
	ld hl, .NoCoinsText
	jmp PrintText

.no_coin_case
	ld hl, .NoCoinCaseText
	jmp PrintText

.NoCoinsText:
	text_far _NoCoinsText
	text_end

.NoCoinCaseText:
	text_far _NoCoinCaseText
	text_end

_CraneGame:
; The screen's white from the fade already: nothing below waits on it for longer than it must.
	call ClearPalettes
	call ClearSprites
	ld de, MUSIC_NONE
	call PlayMusic
	call DelayFrame
	call DisableLCD
	call ClearTilemap ; with the LCD off, without waiting for the BG map
	call LoadStandardFont
	ld hl, CraneScreenGFX
	ld de, vTiles2 tile $00
	call Decompress
	ld hl, CraneWheelsGFX
	ld de, vTiles2 tile CRANE_WHEEL_TURNED
	ld bc, 1 tiles
	rst CopyBytes
	call Crane_DrawCabinet
	call Crane_LoadStripGFX
	ld hl, CraneClawGFX
	ld de, vTiles0 tile $00
	ld bc, NUM_CRANE_OBJ_TILES tiles
	rst CopyBytes
	ld a, CRANE_BELT_FRAMES
	ld [wCraneBeltTimer], a
	ld a, CRANE_WHEEL_PIXELS
	ld [wCraneWheelTimer], a
	xor a
	assert CRANE_MASCOT_IDLE == 0
	ld [wCraneMascot], a
	ld [wCraneMascotTime], a
	ld [wCraneDrops], a
	ld [wCraneBin], a
	ld a, -1
	ld [wCraneMascotLast], a
	ld [wCraneMascotFrame], a
	call Crane_FillStock
	call Crane_LoadBalls
	call Crane_DrawStrip
	call Crane_LoadWheels
	call Crane_LoadPals
	call Crane_AnimateMascot
	call EnableLCD
	call Crane_LoadPlushes
	call CopyTilemapAtOnce ; tiles and attributes in one frame
	ld a, 1 ; from now on, each frame refreshes the BG map's tiles
	ldh [hBGMapMode], a
; the colours only now: until the map above is in VRAM, the old one's tile ids show the new tiles
	farcall ApplyPals
	ld a, TRUE
	ldh [hCGBPalUpdate], a
	xor a
	ld [wJumptableIndex], a
	ld [wCraneHeld], a
	ld [wCraneClosed], a
	ld a, CRANE_CHUTE_X ; where every drop starts and ends
	ld [wCraneX], a
	ld a, CRANE_TOP
	ld [wCraneY], a
	call Crane_DrawSprites
	ld de, MUSIC_PUZZLE_PIKACHU
	call PlayMusic
.loop
	ld a, [wJumptableIndex]
	bit JUMPTABLE_EXIT_F, a
	jr nz, .leave
	call GetJoypad
	call .Run
	call Crane_Frame
	jr .loop

.leave
	call WaitSFX
	jmp ClearBGPalettes

.Run:
	jumptable .Jumptable, wJumptableIndex

.Jumptable:
; entries correspond to CRANE_* constants
	dw Crane_Ask
	dw Crane_Start
	dw Crane_Sweep
	dw Crane_Lower
	dw Crane_Grab
	dw Crane_Raise
	dw Crane_Carry
	dw Crane_Fall
	dw Crane_Bounce
	dw Crane_Win
	dw Crane_Miss
	dw Crane_Next
	dw Crane_Quit

Crane_Ask:
; Play? A credit is CRANE_COST coins for CRANE_DROPS drops. Nothing left on the belt: it's empty.
	call Crane_StockLeft
	jr z, .empty
	ld hl, CraneAskText
	ld a, CRANE_BAR_PLAY
	call Crane_Say
	call Crane_WaitButtons
	jr c, Crane_Quit
	ld hl, wCoins
	ld a, [hli]
	ld l, [hl]
	ld h, a
	ld de, -CRANE_COST
	add hl, de
	jr nc, .not_enough
	ld a, h
	ld [wCoins], a
	ld a, l
	ld [wCoins + 1], a
	ld de, SFX_TRANSACTION
	call PlaySFX
	ld a, CRANE_DROPS
	ld [wCraneDrops], a
	call Crane_DrawCounters
	ld a, CRANE_START
	ld [wJumptableIndex], a
	ret

.not_enough
	ld hl, CraneNotEnoughCoinsText
	jr .say_and_quit

.empty
	ld hl, CraneEmptyText
.say_and_quit
	call Crane_SayOK
	; fallthrough

Crane_Quit:
	ld hl, wJumptableIndex
	set JUMPTABLE_EXIT_F, [hl]
	ret

Crane_Start:
; A drop: the claw open over the chute, where the last one left it, heading right, and the last
; prize gone from the bin.
	xor a
	ld [wCraneBin], a
	ld [wCraneHeld], a
	ld [wCraneClosed], a
	ld [wCraneResult], a
	ld a, CRANE_CHUTE_X
	ld [wCraneX], a
	ld a, CRANE_TOP
	ld [wCraneY], a
	ld a, 1
	ld [wCraneDir], a
	assert CRANE_MASCOT_IDLE == 0
	xor a
	ld [wCraneMascot], a
	ld hl, CraneDropText
	ld a, CRANE_BAR_DROP
	call Crane_Say
	ld a, CRANE_SWEEP
	ld [wJumptableIndex], a
	ret

Crane_Sweep:
; In from over the chute, then back and forth along the rail until A drops it. A does nothing
; until it's on the rail's sweep.
	ld hl, wCraneX
	ld a, [hl]
	cp CRANE_LEFT
	jr c, .move
	ldh a, [hJoyPressed]
	and PAD_A
	jr nz, .drop
.move
	ld a, [wCraneDir]
	add [hl]
	ld [hl], a
	cp CRANE_RIGHT
	jr z, .turn
	cp CRANE_LEFT
	ret nz
	ld a, [wCraneDir]
	inc a
	ret nz ; heading right, in from the chute
.turn
	ld hl, wCraneDir
	xor a
	sub [hl]
	ld [hl], a
	ret

.drop
	ld de, SFX_STOP_SLOT
	call PlaySFX
	ld a, CRANE_LOWER
	ld [wJumptableIndex], a
	ret

Crane_Lower:
	ld hl, wCraneY
	inc [hl]
	ld a, [hl]
	cp CRANE_LOW
	ret nz
	add CRANE_HELD_OFFSET
	ld [wCranePlushY], a
	call Crane_Take
	ld a, TRUE
	ld [wCraneClosed], a
	ld de, SFX_POKEBALLS_PLACED_ON_TABLE
	call PlaySFX
	ld a, CRANE_CLOSE_FRAMES
	ld [wCraneTimer], a
	ld a, CRANE_GRAB
	ld [wJumptableIndex], a
	ret

Crane_Take:
; Touching down: does it take a plush? The nearest one in reach, if the claw is over it, or near
; enough. The belt doesn't wait: the plush must be there now. Every plush is as easy as any other.
	call Crane_NearestPlush ; c = its slot, b = how far off center; c = -1 for none
	ld a, b
	cp CRANE_GRAB_REACH + 1
	ret nc ; none, or too far off (none's distance is $ff)
	ld a, c
	inc a
	ld [wCraneHeld], a
	ret

Crane_Grab:
; Closed, a moment, then up, the mascot cheering if it took one and slumping if not.
	ld hl, wCraneTimer
	dec [hl]
	ret nz
	ld a, [wCraneHeld]
	and a
	ld a, CRANE_MASCOT_SLUMP
	jr z, .got_mascot
	ld a, CRANE_MASCOT_CHEER
.got_mascot
	ld [wCraneMascot], a
	ld a, CRANE_RAISE
	ld [wJumptableIndex], a
	ret

Crane_Raise:
; Up to the rail, carrying what it holds.
	ld hl, wCraneY
	dec [hl]
	ld a, [hl]
	add CRANE_HELD_OFFSET
	ld [wCranePlushY], a
	ld a, [hl]
	cp CRANE_TOP
	ret nz
	ld a, CRANE_CARRY
	ld [wJumptableIndex], a
	ret

Crane_Carry:
; Over to the chute, and open: what it holds falls in; holding nothing, it's a miss.
	ld hl, wCraneX
	dec [hl]
	ld a, [hl]
	cp CRANE_CHUTE_X
	ret nz
	xor a
	ld [wCraneClosed], a
	ld de, SFX_PUSH_BUTTON
	call PlaySFX
	ld a, [wCraneHeld]
	and a
	ld a, CRANE_FALL
	jr nz, .set
	ld a, CRANE_MISS
.set
	ld [wJumptableIndex], a
	ret

Crane_Fall:
; Down the tube into the bin.
	ld hl, wCranePlushY
	inc [hl]
	inc [hl]
	ld a, [hl]
	cp CRANE_BIN_REST
	ret c
	ld [hl], CRANE_BIN_REST
	xor a
	ld [wCraneTimer], a
	ld a, CRANE_BOUNCE
	ld [wJumptableIndex], a
	ret

Crane_Bounce:
; A small bounce off the bin's floor, then it settles.
	ld hl, wCraneTimer
	ld a, [hl]
	inc [hl]
	assert CRANE_BOUNCE_STEP == 2
	srl a
	ld e, a
	ld d, 0
	ld hl, .Heights
	add hl, de
	ld a, [hl]
	cp -1
	jr z, .settled
	cpl
	inc a
	add CRANE_BIN_REST
	ld [wCranePlushY], a
	ret

.settled
	ld a, CRANE_WIN
	ld [wJumptableIndex], a
	ret

.Heights:
; pixels over where it rests, CRANE_BOUNCE_STEP frames each
	db 1, 2, 3, 3, 2, 1, 0
	db -1

Crane_Win:
; The plush is won: off the belt for this visit, in the bin until the next credit, and recorded for
; good.
	ld a, [wCraneHeld]
	ld [wCraneResult], a
	ld [wCraneBin], a
	dec a
	ld c, a
	call Crane_SlotAddress
	ld de, CRANE_SLOT_WON
	add hl, de
	ld [hl], TRUE
	xor a
	ld [wCraneHeld], a
	push bc
	call Crane_StockLeft
	ld a, CRANE_MASCOT_BIG_CHEER ; the belt's empty
	jr z, .got_cheer
	ld a, CRANE_MASCOT_CHEER
.got_cheer
	ld [wCraneMascot], a
	pop bc
	call Crane_SlotAddress
	ld a, [hli]
	ld h, [hl]
	ld l, a
	assert HIGH(CRANE_BALL_INDEX) == $ff
	ld a, h
	inc a
	jr z, .ball
	push hl
	call Crane_SetPlush
	pop hl
	call GetPokemonIDFromIndex
	ld [wNamedObjectIndex], a
	call GetPokemonName
	ld de, SFX_1ST_PLACE
	call PlaySFX
	call Crane_NewMessage
	ld hl, wStringBuffer1
	call Crane_AddText
	ld hl, CraneWonText
	call Crane_AddText
	call Crane_ShowOK
.next
	ld a, CRANE_NEXT
	ld [wJumptableIndex], a
	ret

.ball
; a vitamin, at random; with no room for it, the ball stays in the machine
	push bc
.random
	call Random
	and %111
	cp NUM_CRANE_VITAMINS
	jr nc, .random
	add a
	ld e, a
	ld d, 0
	ld hl, CraneVitamins
	add hl, de
	ld a, [hli]
	ld h, [hl]
	ld l, a
	call GetItemIDFromIndex
	ld [wCurItem], a
	ld [wNamedObjectIndex], a
	call GetItemName
	ld a, 1
	ld [wItemQuantityChange], a
	ld hl, wNumItems
	call ReceiveItem
	pop bc
	jr nc, .no_room
	ldh a, [rWBK]
	push af
	assert BANK(wPlushesBallWon) == BANK(wPlushesToday)
	ld a, BANK(wPlushesToday)
	ldh [rWBK], a
	ld a, c
	cp CRANE_BALL_SLOT
	jr nz, .extra_ball
	ld a, TRUE
	ld [wPlushesBallWon], a
	jr .ball_recorded

.extra_ball
; one in a plush's place: won today in that slot's pick
	ld e, a
	ld d, 0
	ld hl, wPlushesToday
	add hl, de
	ld [hl], CRANE_TODAY_BALL_WON
.ball_recorded
	pop af
	ldh [rWBK], a
	ld de, SFX_ITEM
	call PlaySFX
	ld hl, CraneWonItemText
	call Crane_SayItem
	ld hl, CraneWonItemText2
	call Crane_AddText
	call Crane_ShowOK
	jr .next

.no_room
	call Crane_SlotAddress
	ld de, CRANE_SLOT_WON
	add hl, de
	xor a ; FALSE: back on the belt
	ld [hli], a
	ld [hl], CRANE_BELT_START ; CRANE_SLOT_X: from behind the chute's wall
	xor a ; nothing won after all
	ld [wCraneBin], a
	assert CRANE_MASCOT_IDLE == 0
	ld [wCraneMascot], a
	ld hl, CraneNoRoomText
	call Crane_SayItem
	ld hl, CraneNoRoomText2
	call Crane_AddText
	call Crane_ShowOK
	jmp .next

CraneVitamins:
	dw HP_UP
	dw PROTEIN
	dw IRON
	dw CARBOS
	dw CALCIUM
	dw ZINC
DEF NUM_CRANE_VITAMINS EQU (@ - CraneVitamins) / 2

Crane_Miss:
; Back over the chute, empty: the mascot slumping since the claw came up.
	ld de, SFX_WRONG
	call PlaySFX
	ld hl, CraneMissText
	call Crane_SayOK
	; fallthrough

Crane_Next:
; The credit's next drop, or ask again. Nothing left on the belt ends it.
	ld hl, wCraneDrops
	dec [hl]
	call Crane_DrawCounters
	ld a, [wCraneDrops]
	and a
	ld a, CRANE_ASK
	jr z, .set
	call Crane_StockLeft
	ld a, CRANE_ASK
	jr z, .set
	ld a, CRANE_START
.set
	ld [wJumptableIndex], a
	ret

Crane_Frame:
; A frame of the machine running: the belt, the sprites, the mascot.
	call Crane_MoveBelt
	call Crane_DrawSprites
	call Crane_AnimateMascot
	jmp DelayFrame

Crane_WaitButtons:
; Run the machine until A, or B where the bar shows it: carry for B.
.loop
	call Crane_Frame
	call GetJoypad
	ldh a, [hJoyPressed]
	bit B_PAD_A, a
	ret nz ; and nc
	bit B_PAD_B, a
	jr z, .loop
	ld a, [wCraneBar]
	cp CRANE_BAR_PLAY
	jr nz, .loop
	scf
	ret

Crane_SayItem:
; Text hl, then the item's name (wStringBuffer1): begins a message at wCraneMessage, de after it.
	call Crane_NewMessage
	call Crane_AddText
	ld hl, wStringBuffer1
	jr Crane_AddText

Crane_SayOK:
; Text hl (its (A) OK in it), and wait for A.
	call Crane_NewMessage
	call Crane_AddText
	; fallthrough

Crane_ShowOK:
; The message at wCraneMessage, up to de, and wait for A.
	ld a, CRANE_BAR_OK
	call Crane_Show
	jr Crane_WaitButtons

Crane_Say:
; Text hl along the bottom, and bar a: what A and B do while it shows.
	push af
	call Crane_NewMessage
	call Crane_AddText
	pop af
	; fallthrough

Crane_Show:
; The message at wCraneMessage, up to de, along the bottom row in the small font, the buttons it
; names in their tiles; bar a.
	push af
	ld a, "@"
	ld [de], a
	ld de, wCraneMessage
	ld hl, vTiles2 tile CRANE_TEXT_TILES
	ld b, 1
	ld a, SCREEN_WIDTH
	call Crane_SmallText
	hlcoord 0, CRANE_TEXT_Y
	ld a, CRANE_TEXT_TILES
.cell
	ld [hli], a
	inc a
	cp CRANE_TEXT_TILES + SCREEN_WIDTH
	jr nz, .cell
	ld a, [wCraneButtonCells]
	ld b, CRANE_BUTTON_A
	call .Button
	ld a, [wCraneButtonCells + 1]
	ld b, CRANE_BUTTON_B
	call .Button
	pop af
	ld [wCraneBar], a ; last, so a bar that's up has its message up
	ret

.Button:
; button tile b at the row's cell a, unless there's none
	cp CRANE_NO_BUTTON
	ret z
	hlcoord 0, CRANE_TEXT_Y
	add l
	ld l, a
	adc h
	sub l
	ld h, a
	ld [hl], b
	ret

Crane_SmallText:
; Text de, b lines of a tiles, into VRAM bank 1 at hl, black on the paper.
	ld [wSmallFontLineTiles], a
	ldh a, [hBGMapMode]
	push af
	xor a ; with VRAM bank 1 selected, the BG map refresh would write its tiles into the attributes
	ldh [hBGMapMode], a
	inc a
	ldh [rVBK], a
	ld c, 0
	farcall SmallFont_DrawLinesOfWidth
	xor a
	ldh [rVBK], a
	pop af
	ldh [hBGMapMode], a
	ret

Crane_NewMessage:
; de: a new message at wCraneMessage, after the row's margin, naming no buttons yet
	ld a, CRANE_NO_BUTTON
	ld [wCraneButtonCells], a
	ld [wCraneButtonCells + 1], a
	ld de, wCraneMessage
	ld a, " "
	ld [de], a
	inc de
	ret

Crane_AddText:
; Text hl, up to its "@", onto the message at de, in characters the small font has: capitals,
; digits, spaces, "?", "'", "." and "-" (lower case goes up, anything else a space). A button
; (CRANE_A_BUTTON_CHAR or CRANE_B_BUTTON_CHAR) takes the next whole tile.
.loop
	ld a, [hli]
	cp "@"
	ret z
	cp CRANE_A_BUTTON_CHAR
	jr z, .button_a
	cp CRANE_B_BUTTON_CHAR
	jr z, .button_b
	call .Char
	ld [de], a
	inc de
	jr .loop

.button_a
	ld bc, wCraneButtonCells
	jr .button

.button_b
	ld bc, wCraneButtonCells + 1
.button
	ld a, e
	sub LOW(wCraneMessage)
	bit 0, a
	jr z, .on_a_tile
	ld a, " " ; to the next tile
	ld [de], a
	inc de
	ld a, e
	sub LOW(wCraneMessage)
.on_a_tile
	srl a ; two letters to a tile
	ld [bc], a
	ld a, " " ; the button's tile, under it
	ld [de], a
	inc de
	ld [de], a
	inc de
	jr .loop

.Char:
	cp "0" ; the digits come last
	ret nc
	cp "A"
	jr c, .other
	cp "Z" + 1
	ret c
	cp "a"
	jr c, .other
	cp "z" + 1
	jr nc, .other
	sub "a" - "A"
	ret

.other
	cp "?"
	ret z
	cp "'"
	ret z
	cp "."
	ret z
	cp "-"
	ret z
	cp "!"
	ret z
	ld a, " "
	ret

Crane_AnimateMascot:
; A frame of the mascot's animation for wCraneMascot, starting over when it changes; a new frame
; goes into wTilemap, for the BG map refresh to send.
	ld a, [wCraneMascot]
	ld hl, wCraneMascotLast
	cp [hl]
	jr z, .walk
	ld [hl], a
.restart
	xor a
	ld [wCraneMascotTime], a
.walk
	ld a, [wCraneMascot]
	add a
	ld e, a
	ld d, 0
	ld hl, CraneMascotAnimations
	add hl, de
	ld a, [hli]
	ld h, [hl]
	ld l, a
	ld a, [wCraneMascotTime]
	ld c, a
.step
	ld a, [hli] ; the frame
	cp -1
	jr z, .restart ; round again
	ld b, a
	ld a, c
	sub [hl] ; how long it stays up
	inc hl
	jr c, .got_frame
	ld c, a
	jr .step

.got_frame
	ld hl, wCraneMascotTime
	inc [hl]
	ld a, b
	ld hl, wCraneMascotFrame
	cp [hl]
	ret z
	ld [hl], a
	ld hl, CraneMascotTilemap
	ld bc, CRANE_MASCOT_SIZE * CRANE_MASCOT_SIZE
	rst AddNTimes
	ld d, h
	ld e, l
	hlcoord CRANE_MASCOT_X, CRANE_MASCOT_Y
	ld b, CRANE_MASCOT_SIZE
.row
	ld c, CRANE_MASCOT_SIZE
.cell
	ld a, [de]
	inc de
	add CRANE_MASCOT_TILES
	ld [hli], a
	dec c
	jr nz, .cell
	ld a, l
	add SCREEN_WIDTH - CRANE_MASCOT_SIZE
	ld l, a
	adc h
	sub l
	ld h, a
	dec b
	jr nz, .row
	ret

CraneMascotAnimations:
; Each state's animation in clefairy.png's frames (idle 0-1, cheer 2-3, big cheer 4-5, slump 6):
; steps of a frame and how many frames it stays up, ending with -1, then round again
	table_width 2
	dw .Idle     ; CRANE_MASCOT_IDLE
	dw .Cheer    ; CRANE_MASCOT_CHEER
	dw .BigCheer ; CRANE_MASCOT_BIG_CHEER
	dw .Slump    ; CRANE_MASCOT_SLUMP
	assert_table_length NUM_CRANE_MASCOT_STATES

.Idle:
	db 0, CRANE_MASCOT_STEP * 2
	db 1, CRANE_MASCOT_STEP
	db -1

.Cheer:
; a hop, with idle's frames for the wind-up
	db 0, CRANE_MASCOT_CHEER_STEP * 2
	db 1, CRANE_MASCOT_CHEER_STEP * 2
	db 2, CRANE_MASCOT_CHEER_STEP
	db 3, CRANE_MASCOT_CHEER_STEP
	db 2, CRANE_MASCOT_CHEER_STEP
	db -1

.BigCheer:
; the cheer's hop with the very happy frames, quicker
	db 0, CRANE_MASCOT_BIG_CHEER_STEP * 2
	db 1, CRANE_MASCOT_BIG_CHEER_STEP * 2
	db 4, CRANE_MASCOT_BIG_CHEER_STEP
	db 5, CRANE_MASCOT_BIG_CHEER_STEP
	db 4, CRANE_MASCOT_BIG_CHEER_STEP
	db -1

.Slump:
	db 6, 1
	db -1

Crane_DrawCounters:
; CREDITS (the coins) and TRIES (the credit's drops left) in lit digits, a leading 0 unlit; TRIES'
; lamp lit while it has any. Into wTilemap, for the BG map refresh to send.
	ld a, [wCoins]
	ld d, a
	ld a, [wCoins + 1]
	ld e, a
	hlcoord CRANE_CREDITS_X, CRANE_COUNTERS_Y
	ld bc, .Thousands
	call .Number
	ld a, [wCraneDrops]
	ld e, a
	ld d, 0
	hlcoord CRANE_TRIES_X, CRANE_COUNTERS_Y
	ld bc, .Tens
	call .Number
	ld a, [wCraneDrops]
	and a
	ld a, CRANE_LAMP_DARK
	jr z, .got_lamp
	ld a, CRANE_LAMP_LIT
.got_lamp
	ldcoord_a CRANE_LAMP_X, CRANE_COUNTERS_Y
	ret

.Thousands:
	dw 1000, 100
.Tens:
	dw 10, 1
	dw 0
	assert (.Tens - .Thousands) / 2 + CRANE_TRIES_DIGITS == CRANE_CREDITS_DIGITS
	assert (@ - 2 - .Tens) / 2 == CRANE_TRIES_DIGITS

.Number:
; de in the cells at hl, a digit for each power of ten from bc on (to 1)
	ld a, TRUE
	ld [wCraneLeadingZero], a
.digit
	push hl
	ld a, [bc]
	inc bc
	ld l, a
	ld a, [bc]
	inc bc
	ld h, a
	push bc
	ld b, h
	ld c, l
	ld h, 0 ; the digit
.subtract
	ld a, e
	sub c
	ld l, a
	ld a, d
	sbc b
	jr c, .got_digit
	ld d, a
	ld e, l
	inc h
	jr .subtract

.got_digit
	ld a, c
	dec a
	or b
	jr z, .lit ; the ones: always lit
	ld a, h
	and a
	jr nz, .lit
	ld a, [wCraneLeadingZero]
	and a
	ld a, CRANE_DIGIT_UNLIT
	jr nz, .got_tile
.lit
	xor a
	ld [wCraneLeadingZero], a
	ld a, h
.got_tile
	add CRANE_DIGIT_TILES
	pop bc
	pop hl
	ld [hli], a
	ld a, [bc]
	and a
	jr nz, .digit
	ret

Crane_LoadStripGFX:
; The strip's tiles into VRAM bank 1, the LCD off and the picture's map in wTilemap: a blank row of
; text and a blank, the buttons, the digits, the picture's lamp lit and dark, the mascot.
	ld a, [wTilemap + CRANE_COUNTERS_Y * SCREEN_WIDTH + CRANE_LAMP_X]
	ld hl, vTiles2
	ld bc, 1 tiles
	rst AddNTimes
	ld de, wCraneMessage ; scratch
	ld bc, 1 tiles
	rst CopyBytes
	ld a, 1
	ldh [rVBK], a
	ld hl, vTiles2 tile CRANE_TEXT_TILES
	ld bc, (CRANE_BLANK + 1) tiles
	xor a
	rst ByteFill
	ld a, BANK(BlackjackButtonsGFX)
	ld hl, BlackjackButtonsGFX
	ld de, vTiles2 tile CRANE_BUTTON_A
	ld bc, 2 tiles
	call FarCopyBytes
	ld hl, CraneDigitsGFX
	ld de, vTiles2 tile CRANE_DIGIT_TILES
	ld bc, (CRANE_DIGIT_UNLIT + 1) tiles
	rst CopyBytes
	ld hl, wCraneMessage
	ld de, vTiles2 tile CRANE_LAMP_LIT
	ld bc, 1 tiles
	rst CopyBytes
; dark: its white (colour 3) the unlit red (colour 2)
	ld hl, wCraneMessage
	ld de, vTiles2 tile CRANE_LAMP_DARK
	ld b, TILE_HEIGHT
.lamp_row
	ld a, [hli] ; low bits
	ld c, [hl] ; high bits
	push af
	ld a, c
	cpl
	ld c, a
	pop af
	and c
	ld [de], a
	inc de
	ld a, [hli]
	ld [de], a
	inc de
	dec b
	jr nz, .lamp_row
	ld hl, CraneMascotGFX
	ld de, vTiles1 tile (CRANE_MASCOT_TILES - $80)
	ld bc, CraneMascotGFXEnd - CraneMascotGFX
	rst CopyBytes
	xor a
	ldh [rVBK], a
	ret

Crane_DrawCabinet:
; The screen's picture: its tilemap and attribute map are the whole screen, so they decompress
; straight into wTilemap and wAttrmap.
	xor a
	ldh [hBGMapMode], a
	ld hl, CraneScreenTilemap
	decoord 0, 0
	call Decompress
	ld hl, CraneScreenAttrmap
	decoord 0, 0, wAttrmap
	jmp Decompress

Crane_DrawStrip:
; The strip's cells over the picture, its tiles in VRAM: the lamp in its own palette, the counters
; in theirs, the row of text and the mascot's window in the strip's.
	ld a, [wAttrmap + CRANE_COUNTERS_Y * SCREEN_WIDTH + CRANE_LAMP_X]
	or BG_BANK1
	ldcoord_a CRANE_LAMP_X, CRANE_COUNTERS_Y, wAttrmap
	hlcoord CRANE_CREDITS_X, CRANE_COUNTERS_Y, wAttrmap
	ld bc, CRANE_CREDITS_DIGITS
	ld a, CRANE_DIGITS_ATTR
	rst ByteFill
	hlcoord CRANE_TRIES_X, CRANE_COUNTERS_Y, wAttrmap
	ld bc, CRANE_TRIES_DIGITS
	ld a, CRANE_DIGITS_ATTR
	rst ByteFill
	hlcoord 0, CRANE_TEXT_Y, wAttrmap
	ld bc, SCREEN_WIDTH
	ld a, CRANE_STRIP_ATTR
	rst ByteFill
	hlcoord CRANE_MASCOT_X, CRANE_MASCOT_Y, wAttrmap
	lb bc, CRANE_MASCOT_SIZE, CRANE_MASCOT_SIZE
	ld a, CRANE_STRIP_ATTR
	call FillBoxWithByte
	call Crane_DrawCounters
	call Crane_NewMessage
	xor a
	assert CRANE_BAR_NONE == 0
	jmp Crane_Show

Crane_LoadWheels:
; The wheel tile's id, from the picture's tilemap
	ld a, [wTilemap + CRANE_WHEEL_Y * SCREEN_WIDTH + CRANE_WHEEL_X]
	ld [wCraneWheelTile], a
	ret

Crane_LoadPals:
; The screen's palettes from the first, the digits' at CRANE_DIGITS_PAL and the mascot's at
; CRANE_STRIP_PAL, then the claw's, the mascot's too. Into wBGPals1 and wOBPals1 only: the screen
; stays white until ApplyPals, once its map is in VRAM.
	ld hl, CraneScreenPals
	ld de, wBGPals1
	call .CopyScreen
	ld hl, CraneMascotPal
	ld de, wBGPals1 palette CRANE_STRIP_PAL
	call .Copy
	ld hl, CraneDigitsPal
	ld de, wBGPals1 palette CRANE_DIGITS_PAL
	call .Copy
	ld hl, CraneMascotPal
	ld de, wOBPals1 palette CRANE_CLAW_PAL
.Copy:
	ld bc, 1 palettes
.FarCopy:
	ld a, BANK(wBGPals1)
	jmp FarCopyWRAM

.CopyScreen:
	ld bc, CraneScreenPalsEnd - CraneScreenPals
	jr .FarCopy

Crane_LoadPlushes:
; Each plush in stock: its icon into its slot's tiles and its own colors into its slot's palette. An
; item ball's slot gets the ball's colors (its drawing is in already: Crane_LoadBalls).
	ld c, 0
.loop
	push bc
	call Crane_SlotAddress
	ld a, [hli]
	ld e, a
	ld a, [hli]
	ld d, a
	assert HIGH(CRANE_BALL_INDEX) == $ff
	inc a
	jr z, .ball
	ld a, d
	or e
	jr z, .next
	xor a ; plain
	ld [wCraneForm], a
	ld [wForm], a
	ld h, d
	ld l, e
	call GetPokemonIDFromIndex
	ld [wCurIcon], a
	push af
	ld a, c
	add a
	add a
	add a
	add CRANE_PLUSH_TILES
	farcall GetIcon_a
	pop af
	pop bc
	push bc
	ld e, c
	ld bc, wCraneForm
	farcall LoadMonIconOBPal
	jr .next

.ball
	ld a, c
	ld hl, wOBPals1
	ld bc, 1 palettes
	rst AddNTimes
	ld d, h
	ld e, l
	ld hl, CraneBallPal
	ld bc, 1 palettes
	ld a, BANK(wOBPals1)
	call FarCopyWRAM
.next
	pop bc
	inc c
	ld a, c
	cp CRANE_SLOTS
	jr c, .loop
	farcall ApplyOBPals
	ld a, TRUE
	ldh [hCGBPalUpdate], a
	ret

Crane_LoadBalls:
; The item ball's drawing into the tiles of each slot holding one, the LCD off.
	ld c, 0
.loop
	push bc
	call Crane_SlotAddress
	inc hl
	ld a, [hl] ; its index's high byte
	assert HIGH(CRANE_BALL_INDEX) == $ff
	inc a
	jr nz, .next ; a plush
	ld a, c
	ld hl, vTiles0 tile CRANE_PLUSH_TILES
	ld bc, 8 tiles
	rst AddNTimes
	ld d, h
	ld e, l
	ld a, BANK(PokeBallSpriteGFX)
	ld hl, PokeBallSpriteGFX ; its first frame: the item ball
	ld bc, 4 tiles
	call FarCopyBytes
.next
	pop bc
	inc c
	ld a, c
	cp CRANE_SLOTS
	jr c, .loop
	ret

Crane_DrawSprites:
; The claw, its cable and its trolley on the rail, the plush it holds, and the plushes on the belt.
	call ClearSprites
	ld hl, wShadowOAM
	ld d, CRANE_CLAW_PAL
	ld a, [wCraneY]
	ld b, a
	ld a, [wCraneX]
	ld c, a
	ld a, [wCraneClosed]
	and a
	ld a, CRANE_CLAW_OPEN
	jr z, .got_claw
	ld a, CRANE_CLAW_SHUT
.got_claw
	call Crane_Icon
; the cable, from under the trolley down to the claw (which covers its end)
	ld a, c
	add 4
	ld c, a
	ld e, b
	ld b, CRANE_TOP
.cable
	ld a, b
	cp e
	jr nc, .trolley
	ld a, CRANE_CABLE
	call Crane_Sprite
	ld a, b
	add 8
	ld b, a
	jr .cable

.trolley
	ld a, c
	sub 4
	ld c, a
	ld b, CRANE_RAIL_Y
	ld a, CRANE_TROLLEY
	call Crane_Sprite
	ld a, c
	add 8
	ld c, a
	ld a, CRANE_TROLLEY + 1
	call Crane_Sprite
; the plush it holds
	ld a, [wCraneHeld]
	and a
	jr z, .bin
	dec a
	ld d, a
	ld a, [wCraneX]
	ld c, a
	ld a, [wJumptableIndex]
	cp CRANE_FALL
	jr c, .got_priority
	assert CRANE_BOUNCE == CRANE_FALL + 1 && CRANE_WIN == CRANE_BOUNCE + 1
	set B_OAM_PRIO, d ; down the tube and into the bin, there behind the strip but over its black
	ld a, c
	add CRANE_DROP_SHIFT
	ld c, a
.got_priority
	ld a, [wCranePlushY]
	ld b, a
	ld a, d
	and OAM_PALETTE
	add a
	add a
	add a
	add CRANE_PLUSH_TILES
	call Crane_Icon
.bin
; the last prize, in the bin
	ld a, [wCraneBin]
	and a
	jr z, .belt
	dec a
	ld d, a
	set B_OAM_PRIO, d
	add a
	add a
	add a
	add CRANE_PLUSH_TILES
	lb bc, CRANE_BIN_REST, CRANE_BIN_LEFT
	call Crane_Icon
.belt
	ld e, 0
.plush
	push hl
	ld c, e
	call Crane_SlotAddress
	ld a, [hli]
	or [hl]
	jr z, .no_plush ; an empty slot
	ld a, [hli] ; its index's high byte
	assert HIGH(CRANE_BALL_INDEX) == $ff
	inc a
	ld b, CRANE_SHELF_Y + CRANE_BALL_SINK ; an item ball
	jr z, .got_shelf
	ld b, CRANE_SHELF_Y
.got_shelf
	assert CRANE_SLOT_WON == CRANE_SLOT_INDEX + 2 && CRANE_SLOT_X == CRANE_SLOT_WON + 1
	ld a, [hli]
	and a
	jr nz, .no_plush ; won
	ld a, [wCraneHeld]
	dec a
	cp e
	jr z, .no_plush ; in the claw
	ld c, [hl]
	pop hl
	ld a, e
	or OAM_PRIO ; behind the chute's wall and the frame, going round
	ld d, a
	ld a, e
	add a
	add a
	add a
	add CRANE_PLUSH_TILES
	call Crane_BeltIcon
	jr .next_plush

.no_plush
	pop hl
.next_plush
	inc e
	ld a, e
	cp CRANE_SLOTS
	jr c, .plush
	ret

Crane_BeltIcon:
; Crane_Icon for a plush on the belt: a column left of the chute's wall isn't drawn, since the glass
; over the chute would show it.
	push bc
	call .Column
	inc a
	push af
	ld a, c
	add 8
	ld c, a
	pop af
	call .Column
	pop bc
	ret

.Column:
; tiles a (top) and a + 2 (bottom) at x c, unless c is left of the wall. Keeps a, bc, d and e.
	push bc
	push af
	ld a, c
	cp CRANE_WALL_X
	jr c, .done
	pop af
	push af
	call Crane_Sprite
	add 2
	push af
	ld a, b
	add 8
	ld b, a
	pop af
	call Crane_Sprite
.done
	pop af
	pop bc
	ret

Crane_MoveBelt:
; Every CRANE_BELT_FRAMES frames the belt moves a pixel right, and the plushes on it. One reaching the
; right end goes in behind the frame and comes out again from behind the chute's wall.
	ld hl, wCraneBeltTimer
	dec [hl]
	ret nz
	ld [hl], CRANE_BELT_FRAMES
	ld a, [wCraneHeld]
	ld d, a
	ld e, 0
.loop
	ld c, e
	call Crane_SlotAddress
	ld a, [hli]
	or [hl]
	jr z, .next ; an empty slot
	inc hl
	ld a, [hli]
	and a
	jr nz, .next ; won
	ld a, d
	dec a
	cp e
	jr z, .next ; in the claw
	inc [hl]
	ld a, [hl]
	cp CRANE_BELT_END
	jr c, .next
	ld [hl], CRANE_BELT_START
.next
	inc e
	ld a, e
	cp CRANE_SLOTS
	jr c, .loop
; the wheels: every CRANE_WHEEL_PIXELS pixels every cell showing the wheel tile shows its turned
; drawing instead, and every cell showing the turned drawing the wheel tile, sent with the tilemap
	ld hl, wCraneWheelTimer
	dec [hl]
	ret nz
	ld [hl], CRANE_WHEEL_PIXELS
	ld a, [wCraneWheelTile]
	ld d, a
	ld e, CRANE_WHEEL_TURNED
	hlcoord 0, 0
	ld bc, CRANE_CABINET_HEIGHT * SCREEN_WIDTH
.cell
	ld a, [hl]
	cp d
	jr z, .turn
	cp e
	jr nz, .next_cell
	ld [hl], d
	jr .next_cell

.turn
	ld [hl], e
.next_cell
	inc hl
	dec bc
	ld a, b
	or c
	jr nz, .cell
	ret

Crane_Icon:
; A 16x16 of tiles a, a+1 (top) and a+2, a+3 (bottom) at y b, x c on screen, palette d, into OAM at
; hl. Keeps bc, d and e.
	push bc
	call Crane_Sprite
	inc a
	push af
	ld a, c
	add 8
	ld c, a
	pop af
	call Crane_Sprite
	inc a
	push af
	ld a, c
	sub 8
	ld c, a
	ld a, b
	add 8
	ld b, a
	pop af
	call Crane_Sprite
	inc a
	push af
	ld a, c
	add 8
	ld c, a
	pop af
	call Crane_Sprite
	pop bc
	ret

Crane_Sprite:
; Tile a at y b, x c on screen, palette d, into OAM at hl, unless it's full. Keeps a, bc, d and e.
	push af
	ld a, l
	cp LOW(wShadowOAMEnd)
	jr nc, .full
	ld a, b
	add OAM_Y_OFS
	ld [hli], a
	ld a, c
	add OAM_X_OFS
	ld [hli], a
	pop af
	ld [hli], a
	push af
	ld a, d
	ld [hli], a
.full
	pop af
	ret

Crane_SlotAddress:
; hl = stock slot c's
	push bc
	ld hl, wCraneStock
	ld b, 0
	ld a, CRANE_SLOT_LENGTH
	rst AddNTimes
	pop bc
	ret

Crane_StockLeft:
; z if nothing is left on the belt
	ld c, 0
.loop
	call Crane_SlotAddress
	ld a, [hli]
	or [hl]
	jr z, .next
	ld de, CRANE_SLOT_WON - CRANE_SLOT_INDEX - 1
	add hl, de
	ld a, [hl]
	and a
	jr z, .found
.next
	inc c
	ld a, c
	cp CRANE_SLOTS
	jr c, .loop
	xor a
	ret

.found
	inc a ; nz
	ret

Crane_NearestPlush:
; c = the slot of the plush in reach nearest the claw, b = how far its left edge is from the claw's;
; c = -1 if none is in reach
	lb bc, $ff, $ff
	ld e, 0
.loop
	push bc
	ld c, e
	call Crane_SlotAddress
	pop bc
	ld a, [hli]
	or [hl]
	jr z, .next
	inc hl
	ld a, [hli] ; CRANE_SLOT_WON
	and a
	jr nz, .next
	ld a, [hl] ; CRANE_SLOT_X
	cp CRANE_REACH_LEFT
	jr c, .next
	cp CRANE_REACH_RIGHT + 1
	jr nc, .next
	ld d, a
	ld a, [wCraneX]
	sub d
	jr nc, .positive
	cpl
	inc a
.positive
	cp b
	jr nc, .next
	ld b, a
	ld c, e
.next
	inc e
	ld a, e
	cp CRANE_SLOTS
	jr c, .loop
	ret

Crane_FillStock:
; The day's stock: CRANE_STOCK plushes picked at random the first time the machine opens each day,
; from those not yet won, and kept with the record; a slot with no plush left for it holds an item
; ball instead. One won today stays gone until tomorrow, a ball too.
	call UpdateTime
	ld hl, wCraneStock
	ld bc, CRANE_SLOTS * CRANE_SLOT_LENGTH
	xor a
	rst ByteFill
	call Crane_TodaysPicks
	ld hl, wCraneStock
	ld e, CRANE_BELT_FIRST ; the next one's place on the belt
	ld c, CRANE_STOCK
.loop
	ld a, [hl] ; CRANE_SLOT_INDEX, set by Crane_TodaysPicks
	and a
	jr z, .ball_here ; no plush left for it
	cp CRANE_TODAY_BALL_WON
	jr z, .ball_here
	push bc
	push hl
	push de
	ld l, a
	ld h, 0
	call Crane_CheckPlush
	ld a, TRUE
	jr nz, .got_won ; won today
	xor a ; FALSE
.got_won
	pop de
	pop hl
	pop bc
	inc hl
	inc hl
	jr .won_and_x

.ball_here
; an item ball in its place, won today if the pick says so
	cp CRANE_TODAY_BALL_WON
	ld a, LOW(CRANE_BALL_INDEX)
	ld [hli], a
	ld a, HIGH(CRANE_BALL_INDEX)
	ld [hli], a
	ld a, TRUE
	jr z, .won_and_x
	xor a ; FALSE
.won_and_x
	ld [hli], a ; CRANE_SLOT_WON
	ld a, e
	ld [hli], a ; CRANE_SLOT_X
	assert CRANE_SLOT_WON == 2 && CRANE_SLOT_X == 3 && CRANE_SLOT_LENGTH == 4
	add CRANE_BELT_GAP
	ld e, a
	dec c
	jr nz, .loop
; the item ball after them, unless it's won today
	ld hl, wCraneStock + CRANE_BALL_SLOT * CRANE_SLOT_LENGTH
	ld a, LOW(CRANE_BALL_INDEX)
	ld [hli], a
	ld a, HIGH(CRANE_BALL_INDEX)
	ld [hli], a
	ldh a, [rWBK]
	push af
	ld a, BANK(wPlushesBallWon)
	ldh [rWBK], a
	ld a, [wPlushesBallWon]
	ld b, a
	pop af
	ldh [rWBK], a
	ld a, b
	ld [hli], a ; CRANE_SLOT_WON
	ld [hl], CRANE_BELT_FIRST + CRANE_BALL_SLOT * CRANE_BELT_GAP ; CRANE_SLOT_X
	ret

Crane_TodaysPicks:
; Today's picks into the stock's slots (their indexes' low bytes): wPlushesToday, picked anew when the
; day has changed since (with new item balls), or when nothing is in today's picks (a new game; or
; every plush was won and no ball in a plush's place is won yet).
	assert NUM_PLUSH_SPECIES < CRANE_TODAY_BALL_WON
	ld a, [wCurDay] ; before the bank switch: it's in another bank
	ld e, a
	ldh a, [rWBK]
	push af
	ld a, BANK(wPlushes)
	ldh [rWBK], a
	ld a, e
	ld hl, wPlushesDay
	cp [hl]
	jr z, .same_day
	ld [hl], a
	xor a ; FALSE
	ld [wPlushesBallWon], a
	jr .pick

.same_day
	ld hl, wPlushesToday
	ld c, CRANE_STOCK
	xor a
.any
	or [hl]
	inc hl
	dec c
	jr nz, .any
	and a
	jr nz, .copy
.pick
	ld hl, wPlushesToday
	ld bc, CRANE_STOCK
	xor a
	rst ByteFill
	ld hl, wPlushesToday
	ld c, CRANE_STOCK
	call .Order
.next_pick
	push bc
	push hl
	ld d, CRANE_STOCK + 1 ; not today's others, nor one ordered
	call Crane_PickPlush
	pop hl
	pop bc
	ld [hli], a
	dec c
	jr nz, .next_pick
.copy
	ld hl, wPlushesToday
	ld de, wCraneStock
	ld c, CRANE_STOCK
.copy_loop
	ld a, [hli]
	ld [de], a
	ld a, e
	add CRANE_SLOT_LENGTH
	ld e, a
	adc d
	sub e
	ld d, a
	dec c
	jr nz, .copy_loop
	pop af
	ldh [rWBK], a
	ret

.Order:
; The restock man's order, made on another day, is the first of a new day's picks (hl, c) and is done;
; unless it was won meanwhile. WRAM bank: wPlushes'.
	ld a, [wPlushesOrdered]
	and a
	ret z
	ld a, [wPlushesOrderDay]
	ld b, a
	ld a, [wPlushesDay]
	cp b
	ret z ; ordered today: tomorrow
	ld a, [wPlushesOrdered]
	ld d, a
	xor a
	ld [wPlushesOrdered], a
	push hl
	ld l, d
	ld h, 0
	call Crane_CheckPlush
	pop hl
	ret nz ; won meanwhile
	ld a, d
	ld [hli], a
	dec c
	ret

Crane_PickPlush:
; a = a random species' index whose plush isn't won, isn't one Mom or Mystery Gift gives, and isn't one
; of the first d bytes from wPlushesToday (today's picks, the order, the restock man's offers); 0 if
; there's none. Walks the species from a random start. WRAM bank: wPlushes'.
	assert wPlushesOrdered == wPlushesToday + CRANE_STOCK && wPlushesOffers == wPlushesOrdered + 1
	call Random
	cp NUM_PLUSH_SPECIES
	jr nc, Crane_PickPlush
	ld e, a ; the species' index - 1
	ld b, NUM_PLUSH_SPECIES
.loop
	push bc
	push de
	ld a, e
	inc a
	ld l, a
	ld h, 0
	call Crane_IsExcluded
	pop de
	push de
	jr z, .skip
	ld a, e
	inc a
	ld l, a
	ld h, 0
	call Crane_CheckPlush
	jr nz, .skip
	ld a, e
	inc a
	ld hl, wPlushesToday
	ld c, d
.avoid
	cp [hl]
	jr z, .skip
	inc hl
	dec c
	jr nz, .avoid
	pop de
	pop bc
	ret

.skip
	pop de
	pop bc
	ld a, e
	add CRANE_STEP
	jr c, .wrap
	cp NUM_PLUSH_SPECIES
	jr c, .stepped
	sub NUM_PLUSH_SPECIES
	jr .stepped

.wrap
	add 256 - NUM_PLUSH_SPECIES
.stepped
	ld e, a
	dec b
	jr nz, .loop
	xor a
	ret

CraneRestockDay::
; A Pokémon Center's callback: the restock man is there on Tuesdays only.
	call UpdateTime
	call GetWeekday
	cp TUESDAY
	ld b, SET_FLAG
	jr nz, .got_action
	ld b, RESET_FLAG
.got_action
	ld de, EVENT_CRANE_RESTOCK_MAN
	jmp EventFlagAction

CraneRestock::
; The restock man: three plushes not won, kept for the day he first offers them; the one picked is
; in the machine the next new day. One order at a time. He only asks when he has plushes to offer.
	call UpdateTime
	ld a, [wCurDay] ; before the bank switch: it's in another bank
	ld e, a
	ldh a, [rWBK]
	push af
	ld a, BANK(wPlushes)
	ldh [rWBK], a
	ld a, [wPlushesOrdered]
	and a
	jmp nz, .ordered
	ld a, e
	ld hl, wPlushesOrderDay
	cp [hl]
	jr nz, .offer_new
	ld a, [wPlushesOffers]
	and a
	jr nz, .list
.offer_new
	ld [hl], e
	ld hl, wPlushesOffers
	ld bc, CRANE_OFFERS
	xor a
	rst ByteFill
	ld hl, wPlushesOffers
	ld c, CRANE_OFFERS
.next_offer
	push bc
	push hl
	ld d, CRANE_STOCK + 1 + CRANE_OFFERS ; not today's, nor one already offered
	call Crane_PickPlush
	pop hl
	pop bc
	ld [hli], a
	dec c
	jr nz, .next_offer
.list
; the menu's list, in WRAM0: how many, their species indexes, -1
	ld hl, wPlushesOffers
	ld de, wPlushDecoList + 1
	ld bc, CRANE_OFFERS << 8 ; b: to go, c: how many
.copy
	ld a, [hli]
	and a
	jr z, .copied
	ld [de], a
	inc de
	inc c
	dec b
	jr nz, .copy
.copied
	ld a, -1
	ld [de], a
	ld a, c
	ld [wPlushDecoList], a
	pop af
	ldh [rWBK], a
	ld a, c
	and a
	ld hl, CraneRestockNoneText
	jmp z, PrintText
	ld hl, CraneRestockHelloText
	call PrintText
	call LoadStandardMenuHeader
	ld hl, .MenuHeader
	call CopyMenuHeader
	xor a
	ldh [hBGMapMode], a
	call InitScrollingMenu
	call UpdateSprites ; hides the map's sprites under the list's box
	xor a
	ld [wMenuScrollPosition], a
	call ScrollingMenu
	call CloseWindow ; the map back as it was, its colours too
	ld a, [wMenuJoypad]
	cp PAD_B
	ret z
	ld a, [wMenuSelection]
	cp -1
	ret z
	ld b, a
	ldh a, [rWBK]
	push af
	ld a, BANK(wPlushes)
	ldh [rWBK], a
	ld a, b
	ld [wPlushesOrdered], a
	pop af
	ldh [rWBK], a
	ld l, b
	ld h, 0
	call GetPokemonIDFromIndex
	ld [wNamedObjectIndex], a
	call GetPokemonName
	ld hl, CraneRestockOrderedText
	jmp PrintText

.ordered
	pop af
	ldh [rWBK], a
	ld hl, CraneRestockComingText
	jmp PrintText

.MenuHeader:
	db MENU_BACKUP_TILES ; flags
	menu_coords 1, 1, 11, 2 * (CRANE_OFFERS + 1) ; the box is drawn a tile outside these: names are 10 letters
	dw .MenuData
	db 1 ; default option

.MenuData:
	db SCROLLINGMENU_DISPLAY_ARROWS ; flags
	db CRANE_OFFERS + 1, 0 ; rows, columns
	db SCROLLINGMENU_ITEMS_NORMAL ; item format
	dbw 0, wPlushDecoList
	dba CraneRestockMenuFunction
	dbw 0, NULL
	dbw 0, NULL

CraneRestockMenuFunction:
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

Crane_IsExcluded:
; z if species hl is never a plush: the dolls Mom or Mystery Gift give already
	ld de, CraneExcludedSpecies
.loop
	ld a, [de]
	inc de
	ld b, a
	ld a, [de]
	inc de
	or b
	jr z, .no
	ld a, b
	cp l
	jr nz, .loop
	dec de
	ld a, [de]
	inc de
	cp h
	jr nz, .loop
	ret ; z

.no
	inc a ; nz
	ret

CraneExcludedSpecies:
; the small dolls from Mom and Mystery Gift; Unown and Tentacool, the two no one can get, are plushes
	dw PIKACHU
	dw CLEFAIRY
	dw JIGGLYPUFF
	dw BULBASAUR
	dw CHARMANDER
	dw SQUIRTLE
	dw POLIWAG
	dw DIGLETT
	dw STARYU
	dw MAGIKARP
	dw ODDISH
	dw GENGAR
	dw SHELLDER
	dw GRIMER
	dw VOLTORB
	dw WEEDLE
	dw GEODUDE
	dw MACHOP
	dw 0 ; end

; The plushes won (wPlushes)

Crane_PlushFlag:
; hl = the byte of species hl's flag in wPlushesWon, b = its bit's mask
	dec hl
	ld a, l
	and 7
	ld b, 1
	jr z, .got_mask
.shift
	sla b
	dec a
	jr nz, .shift
.got_mask
	srl h
	rr l
	srl h
	rr l
	srl h
	rr l
	ld de, wPlushesWon
	add hl, de
	ret

Crane_CheckPlush::
; nz if species hl's plush is won
	push de
	push bc
	call Crane_PlushFlag
	ldh a, [rWBK]
	push af
	ld a, BANK(wPlushes)
	ldh [rWBK], a
	ld a, [hl]
	and b
	ld c, a
	pop af
	ldh [rWBK], a
	ld a, c
	and a
	pop bc
	pop de
	ret

Crane_SetPlush:
; record species hl's plush as won
	push de
	push bc
	call Crane_PlushFlag
	ldh a, [rWBK]
	push af
	ld a, BANK(wPlushes)
	ldh [rWBK], a
	ld a, [hl]
	or b
	ld [hl], a
	pop af
	ldh [rWBK], a
	pop bc
	pop de
	ret

ClearPlushes::
; a new game: none won
	ldh a, [rWBK]
	push af
	ld a, BANK(wPlushes)
	ldh [rWBK], a
	ld hl, wPlushes
	ld bc, wPlushesEnd - wPlushes
	xor a
	rst ByteFill
	pop af
	ldh [rWBK], a
	ret

SavePlushes::
	ld a, BANK(sPlushesMagic)
	ld hl, sPlushesMagic
	jr _SavePlushes

SaveBackupPlushes::
	ld a, BANK(sBackupPlushesMagic)
	ld hl, sBackupPlushesMagic
_SavePlushes:
; a = the copy's SRAM bank, hl = its magic
	assert sPlushes - sPlushesMagic == 2 && sPlushesChecksum - sPlushes == wPlushesEnd - wPlushes
	assert sBackupPlushes - sBackupPlushesMagic == 2 && sBackupPlushesChecksum - sBackupPlushes == wPlushesEnd - wPlushes
	call OpenSRAM
	ldh a, [rWBK]
	push af
	ld a, BANK(wPlushes)
	ldh [rWBK], a
	ld a, LOW(PLUSH_SAVE_MAGIC)
	ld [hli], a
	ld a, HIGH(PLUSH_SAVE_MAGIC)
	ld [hli], a
	ld d, h
	ld e, l
	ld hl, wPlushes
	ld bc, wPlushesEnd - wPlushes
	rst CopyBytes
	push de
	ld hl, wPlushes
	call Plushes_Checksum
	pop hl
	ld a, e
	ld [hli], a
	ld [hl], d
	pop af
	ldh [rWBK], a
	jmp CloseSRAM

LoadPlushes::
	ld a, BANK(sPlushesMagic)
	ld hl, sPlushesMagic
	jr _LoadPlushes

LoadBackupPlushes::
	ld a, BANK(sBackupPlushesMagic)
	ld hl, sBackupPlushesMagic
_LoadPlushes:
; a = the copy's SRAM bank, hl = its magic. A copy without the magic or with a bad checksum (any
; save from before the record existed) loads as none won.
	call OpenSRAM
	ldh a, [rWBK]
	push af
	ld a, BANK(wPlushes)
	ldh [rWBK], a
	ld a, [hli]
	cp LOW(PLUSH_SAVE_MAGIC)
	jr nz, .clear
	ld a, [hli]
	cp HIGH(PLUSH_SAVE_MAGIC)
	jr nz, .clear
	push hl
	call Plushes_Checksum ; hl ends on the checksum
	ld a, [hli]
	cp e
	jr nz, .bad
	ld a, [hl]
	cp d
	jr nz, .bad
	pop hl
	ld de, wPlushes
	ld bc, wPlushesEnd - wPlushes
	rst CopyBytes
	jr .done

.bad
	pop hl
.clear
	ld hl, wPlushes
	ld bc, wPlushesEnd - wPlushes
	xor a
	rst ByteFill
.done
	pop af
	ldh [rWBK], a
	jmp CloseSRAM

Plushes_Checksum:
; in: hl = a copy of the record
; out: de = the sum of its bytes, hl = just past it
	ld de, 0
	ld bc, wPlushesEnd - wPlushes
.loop
	ld a, [hli]
	add e
	ld e, a
	adc d
	sub e
	ld d, a
	dec bc
	ld a, b
	or c
	jr nz, .loop
	ret

; Text

CraneAskText:
; Along the bottom in the small font, 40 letters at most: capitals, digits, "?", "'", "." and "-";
; each button a tile of its own on a whole tile (after a space if need be)
	db CRANE_A_BUTTON_CHAR, " PAY {d:CRANE_COST} COINS     ", CRANE_B_BUTTON_CHAR, " QUIT@"

CraneNotEnoughCoinsText:
	db "NOT ENOUGH COINS. ", CRANE_A_BUTTON_CHAR, " OK@"

CraneEmptyText:
	db "IT'S EMPTY! COME BACK TOMORROW! ", CRANE_A_BUTTON_CHAR, " OK@"

CraneDropText:
	db CRANE_A_BUTTON_CHAR, " DROP!@"

CraneMissText:
	db "MISSED. ", CRANE_A_BUTTON_CHAR, " OK@"

CraneWonItemText: ; then the item's name
	db "GOT @"

CraneWonItemText2:
	db ". ", CRANE_A_BUTTON_CHAR, " OK@"

CraneNoRoomText: ; then the item's name
	db "NO ROOM FOR @"

CraneNoRoomText2:
	db ". IT STAYS. ", CRANE_A_BUTTON_CHAR, " OK@"

CraneWonText: ; after the plush's name
	db " PLUSH SENT HOME! ", CRANE_A_BUTTON_CHAR, " OK@"

; The restock man's lines, for the owner to write. Each ends in a prompt: it waits for a button
; itself, then the talk ends (B at his list ends it at once).

CraneRestockHelloText: ; before his list
	text "Hey kid, I'm the"
	line "CRANE GAME RESTOCK"
	cont "GUY."

	para "I refill the"
	line "plushes every day."

	para "I brought a few"
	line "too many to"
	cont "restock for"
	cont "tomorrow."

	para "Could you help me"
	line "pick which one to"
	cont "put in the machine"
	cont "for tomorrow?"
	prompt

CraneRestockOrderedText: ; one picked: its name is in wStringBuffer1 (text_ram wStringBuffer1)
	text "Good choice,"
	line "that's one of my"
	cont "favorites!"

	para "Come back tomorrow"
	line "to try and win it."
	prompt

CraneRestockComingText: ; one ordered and not yet in the machine
	text "Don't forget to"
	line "come back tomorrow"
	cont "to try and win the"
	cont "plush you picked."
	prompt

CraneRestockNoneText: ; every plush is won
	text "Wow, you've"
	line "completed the"
	cont "entire CRANE GAME"
	cont "collection!"

	para "Bravo, really!"
	prompt

; Graphics and palettes

; The screen's picture is gfx/crane_game/screen.png, a colour picture: edit it as a whole and the
; build cuts it into its different tiles, a tilemap, an attribute map and its palettes.
; - It's 160x144, the whole screen: the cabinet in the top 12 rows, the strip in the 6 below.
; - Each 8x8 tile has at most 4 colours, and the picture at most 7 palettes of 4 (the 8th is the
;   mascot's, CraneMascotPal, which the row of text shares): tiles that share colours share a
;   palette. Colours are the Game Boy Color's, 5 bits a channel: each 8-bit channel shows as its top
;   5 bits, so colours that differ only below those count as one.
; - At most 126 different tiles (vTiles2 $00-$7d), a mirrored tile counting as the same.
;   The build fails past any of these.
; - The strip: the game draws over these cells, whatever the picture has there:
;   - the row of text, all of row 17 (pixels 0-159 by 136-143): the messages in small capitals, the
;     buttons in them, black on CraneMascotPal's paper;
;   - the mascot's window, columns 15-19 of rows 12-16 (pixels 120-159 by 96-135): a frame of
;     gfx/crane_game/clefairy.png, which draws its own border;
;   - the counters' digits, Ball's and the JUGGLER's: CREDITS at columns 5-8 and TRIES at columns
;     11-12 of row 14 (pixels 40-71 and 88-103 by 112-119);
;   - TRIES' lamp, column 10 of row 14 (pixels 80-87): the picture's own tile is the lamp lit, and
;     dark is the same with its white turned red;
;   - the prize bin, columns 1-3 of rows 13-15 (pixels 8-31 by 104-127): all black.
;   The lamp's palette is the strip's: black, pink, red and white. The colour at the top-left pixel
;   of column 1, row 12 (pixel 8, 96: the black) is made colour 0 of that palette alone (the
;   Makefile's crane_bin_cell), so a won plush shows in the bin's black and passes behind the
;   strip's other colours. The counters and the bin use that palette: the digits' unlit segments are
;   its red and their lit ones its white, so keep the lamp's tile in those four colours.
; - The wheels: every wheel is drawn with the tile at column 5 of row 11, and gfx/crane_game/wheels.png
;   (one tile) is its turned drawing. Every 4 pixels the belt runs, every cell showing the one shows
;   the other, so all the wheels turn in step; a wheel drawn with another tile stays still. Only the
;   tile changes, not its palette or flips, so draw the turned wheel in the wheel's palette's
;   colours, not mirrored. Nothing scrolls.
; - The glass: the colour at the top-left pixel of column 10, row 5 (pixel 80, 40) is taken as the
;   glass and made colour 0 of every palette with it (the Makefile's crane_glass_cell). The plushes
;   going round show only over the glass: they pass behind every other colour, the frame's and the
;   chute wall's included, so keep the glass's colour off anything they should pass in front of.
; - Sprites aren't in it: the claw, the plushes and the item ball. Where they go is the CRANE_*
;   pixel positions at the top of this file (the rail, the belt, the chute and its wall), so moving
;   those in the picture means moving them too.
; - The mascot, gfx/crane_game/clefairy.png: 40 wide, frames of 5x5 tiles one under another: idle
;   (2), cheer (2), big cheer (2), slump (1), in CraneMascotPal's four colours (lightest first). Each
;   different tile counts once, 128 at most. CraneMascotAnimations says how long each frame shows.
CraneScreenGFX: INCBIN "gfx/crane_game/screen.2bpp.lz"
CraneWheelsGFX: INCBIN "gfx/crane_game/wheels.2bpp" ; the wheel's turned drawing
	assert @ - CraneWheelsGFX == 1 tiles
CraneScreenTilemap: INCBIN "gfx/crane_game/screen.tilemap.lz" ; the whole screen
CraneScreenAttrmap: INCBIN "gfx/crane_game/screen.attrmap.lz" ; palettes and flips
CraneScreenPals: INCBIN "gfx/crane_game/screen.gbcpal"
CraneScreenPalsEnd:
	assert CraneScreenPalsEnd - CraneScreenPals <= CRANE_DIGITS_PAL palettes

; gfx/crane_game/clefairy.png: frames of 5x5 tiles, each different tile once, clefairy.tilemap saying
; where they go in each frame (Meowth's from Blackjack, until Clefairy is drawn)
CraneMascotGFX: INCBIN "gfx/crane_game/clefairy.2bpp"
CraneMascotGFXEnd:
	assert CraneMascotGFXEnd - CraneMascotGFX <= ($100 - CRANE_MASCOT_TILES) tiles
CraneMascotTilemap: INCBIN "gfx/crane_game/clefairy.tilemap"
	assert @ - CraneMascotTilemap == CRANE_MASCOT_FRAMES * CRANE_MASCOT_SIZE * CRANE_MASCOT_SIZE

; the counters' digits: Ball's and the JUGGLER's, 0-9 then every segment unlit; their background is
; colour 0, the unlit segments colour 2 and the lit colour 3 (CraneDigitsPal)
CraneDigitsGFX: INCBIN "gfx/pokegear/juggler_digits.2bpp"
	assert @ - CraneDigitsGFX == (CRANE_DIGIT_UNLIT + 1) tiles

CraneClawGFX: INCBIN "gfx/crane_game/claw.2bpp"
	assert @ - CraneClawGFX == NUM_CRANE_OBJ_TILES tiles

CraneMascotPal:
; the mascot's, the row of text's (its first colour the paper, its last the ink) and the claw's: the
; strip's pink and dark pink
	RGB 31, 31, 31
	RGB 31, 20, 20
	RGB 23, 05, 06
	RGB 00, 00, 00

CraneDigitsPal:
; the counters': the digits' background black, their unlit segments the strip's dark grey and their
; lit ones white (CraneDigitsGFX's colours 0, 2 and 3)
	RGB 00, 00, 00
	RGB 23, 05, 06
	RGB 10, 10, 10
	RGB 31, 31, 31

CraneBallPal:
; the overworld's poke ball colors
	RGB 28, 31, 16
	RGB 28, 31, 16
	RGB 31, 07, 01
	RGB 00, 00, 00

