; The Pokégear's JUGGLER card: an LCD juggling game. Three balls, one on each of three nested arcs,
; go hand to hand; Left and Right move both hands together; a ball left in a bottom slot when it
; moves again ends the game. While nobody plays, every segment is lit and the digits show the time.
;
; The top bar's right side shows what A and B do, with Blackjack's buttons; after a drop it asks
; TRY AGAIN?, and B or START in a game asks QUIT?, the game waiting.
;
; The LCD (gfx/pokegear/juggler_lcd.png: its ghost segments, and what's always lit) is BG tiles in
; VRAM bank 1; what's lit for the moment (the forearms, the balls, a broken ball) is sprites drawn
; over them each frame, after the sprite structs'. The juggler stands on his left leg, both, or his
; right as his hands go left, middle or right: the cells that change redraw from his poses' tiles.
; The art script plans/juggler_art/cut_lcd.py cuts the pieces, poses and arcs from the LCD's art.

INCLUDE "data/pokegear/juggler_lcd.asm"

DEF JUGGLER_LCD_Y EQU 2 ; the LCD's top row; it runs to row 16, the high score on row 17
DEF JUGGLER_LCD_HEIGHT EQU 15
DEF JUGGLER_LCD_TILE EQU $80 ; its tiles, from here in VRAM bank 1 (vTiles4), each once with flips
DEF JUGGLER_BG_PAL EQU 6
DEF JUGGLER_BG_ATTR EQU OAM_BANK1 | JUGGLER_BG_PAL ; a BG attribute's bank bit is the OBJ one's
DEF JUGGLER_OB_PAL EQU 2
DEF JUGGLER_OAM_ATTR EQU OAM_BANK1 | JUGGLER_OB_PAL

; the digits: a tile each, from here in VRAM bank 1 (vTiles5)
DEF JUGGLER_DIGIT_TILE EQU POKEGEAR_JUGGLER_DIGIT_TILE
	const_def 10 ; 0-9 are the digits
	const JUGGLER_DIGIT_BLANK ; every segment a ghost
DEF NUM_JUGGLER_DIGIT_GLYPHS EQU const_value
	assert POKEGEAR_SHARED_TILE == JUGGLER_DIGIT_TILE + NUM_JUGGLER_DIGIT_GLYPHS

; his poses' tiles (juggler_poses.png), which the card loads where the map card's names go (vTiles5)
DEF JUGGLER_POSE_TILE EQU POKEGEAR_SHARED_TILE
	assert JUGGLER_POSE_TILE + JUGGLER_POSE_TILES <= $80
; the small-font lines, a line each at the end of vTiles4, after the LCD's tiles
; (tests/test_juggler_card.py checks they fit): the top bar's two, where the map card's names go,
; and the bottom row's high score. The top bar's row 0 asks a question ("TRY AGAIN?", "QUIT?") from
; column 11; row 1 has a button at column 11 and words after it (" START", " QUIT", " YES    NO",
; with the B button over its gap, half a tile in, so it stands as far from NO as A from YES)
DEF JUGGLER_PROMPT_TILE EQU $100 - 3 * SMALL_FONT_LINE_TILES
DEF JUGGLER_HINT_TILE EQU JUGGLER_PROMPT_TILE + SMALL_FONT_LINE_TILES
DEF JUGGLER_SCORE_TILE EQU JUGGLER_HINT_TILE + SMALL_FONT_LINE_TILES
DEF JUGGLER_PROMPT_X EQU POKEGEAR_NAME_X
DEF JUGGLER_HINT_X EQU JUGGLER_PROMPT_X + 1
DEF JUGGLER_HINT_CELLS EQU SCREEN_WIDTH - JUGGLER_HINT_X ; the line's last tile unused
; Blackjack's A and B buttons (gfx/blackjack/buttons.png) are sprites, a pixel above row 1's cells
; so they clear the LCD's frame
DEF JUGGLER_BUTTON_Y EQU 1 * TILE_WIDTH + OAM_Y_OFS - 1
DEF JUGGLER_BUTTON_X EQU JUGGLER_PROMPT_X * TILE_WIDTH + OAM_X_OFS
DEF JUGGLER_NO_BUTTON_X EQU JUGGLER_BUTTON_X + 3 * TILE_WIDTH + TILE_WIDTH / 2
DEF JUGGLER_SCORE_X EQU 1 ; on row 17
DEF JUGGLER_SCORE_ATTR EQU JUGGLER_BG_ATTR ; the LCD's pale on its black
DEF JUGGLER_DIGITS_X EQU 15 ; the hour's two digits, the minutes' two, a tile in from the right edge
DEF JUGGLER_DIGITS_Y EQU 3
	assert JUGGLER_DIGITS_X + JUGGLER_DIGIT_CELLS == SCREEN_WIDTH - 1

; the lit pieces' sprite tiles (juggler_pieces.png, each shape once counting flips), as OBJ tiles
; from 0 in VRAM bank 1 (vTiles3); the art script's lists say where each goes (JugglerForearms,
; JugglerCrashes, JUGGLER_BALL_TILE). Blackjack's A and B buttons follow them.
DEF JUGGLER_HAND_POSITIONS EQU 3
DEF JUGGLER_BUTTON_TILE EQU JUGGLER_PIECES_TILES
	assert JUGGLER_BUTTON_TILE + 2 <= $80
; after a drop, the crash lights a step more every JUGGLER_CRASH_STEP_FRAMES, holds all of them lit
; for JUGGLER_CRASH_HOLD_FRAMES, goes dark for a step, and round again (JugglerCrashStepEnds)
DEF JUGGLER_CRASH_STEP_FRAMES EQU 30 ; half a second
DEF JUGGLER_CRASH_HOLD_FRAMES EQU 60
DEF JUGGLER_CRASH_LOOP_FRAMES EQU JUGGLER_CRASH_STEPS * JUGGLER_CRASH_STEP_FRAMES + JUGGLER_CRASH_HOLD_FRAMES
	assert JUGGLER_CRASH_LOOP_FRAMES < $100

; the speed: a move every JUGGLER_FIRST_TICK frames, JUGGLER_TICK_STEP fewer every
; JUGGLER_POINTS_PER_STEP points, never fewer than JUGGLER_FASTEST_TICK
DEF JUGGLER_FIRST_TICK EQU 20
DEF JUGGLER_TICK_STEP EQU 1
DEF JUGGLER_POINTS_PER_STEP EQU 25
DEF JUGGLER_FASTEST_TICK EQU 10
DEF JUGGLER_MAX_SCORE EQU 999
	assert JUGGLER_MAX_SCORE < 1 << NUM_JUGGLER_HIGH_SCORE_FLAGS

JugglerCard_LoadGFX::
; The card's tiles, into VRAM bank 1 with the screen off, so the tab opens at once: the LCD, the
; lit pieces, the digits, the tab's icon and the A and B buttons. Nothing else the Pokégear shows
; uses these tiles.
	ldh a, [rVBK]
	push af
	ld a, 1
	ldh [rVBK], a
	ld hl, JugglerLCDGFX
	ld de, vTiles4 tile (JUGGLER_LCD_TILE - $80)
	call Decompress
	ld hl, JugglerPiecesGFX
	ld de, vTiles3
	call Decompress
	ld de, JugglerDigitsGFX
	ld hl, vTiles5 tile JUGGLER_DIGIT_TILE
	lb bc, BANK(JugglerDigitsGFX), NUM_JUGGLER_DIGIT_GLYPHS
	call Get2bpp
	ld de, JugglerIconGFX
	ld hl, vTiles5 tile POKEGEAR_JUGGLER_ICON_TILE
	lb bc, BANK(JugglerIconGFX), 4
	call Get2bpp
	ld de, BlackjackButtonsGFX
	ld hl, vTiles3 tile JUGGLER_BUTTON_TILE
	lb bc, BANK(BlackjackButtonsGFX), 2
	call Get2bpp
	pop af
	ldh [rVBK], a
	ret

JugglerCard_DrawTilemap::
; The card, into wTilemap: the LCD, the digits, the hint and the high score. It opens idle, lit.
; His poses' tiles go in first, over the map card's names.
	ldh a, [rVBK]
	push af
	ld a, 1
	ldh [rVBK], a
	ld de, JugglerPosesGFX
	ld hl, vTiles5 tile JUGGLER_POSE_TILE
	lb bc, BANK(JugglerPosesGFX), JUGGLER_POSE_TILES
	call Get2bpp
	pop af
	ldh [rVBK], a
	call Juggler_PlaceLCD
; the top bar's right side pale, as the map card's name area, with its two lines' cells
	hlcoord JUGGLER_PROMPT_X - 1, 0
	ld a, " "
	ld [hli], a
	lb bc, JUGGLER_PROMPT_TILE, SMALL_FONT_LINE_TILES
	call .Cells
	hlcoord JUGGLER_PROMPT_X - 1, 1
	ld a, " "
	ld [hli], a
	ld [hli], a ; under the button
	lb bc, JUGGLER_HINT_TILE, JUGGLER_HINT_CELLS
	call .Cells
; the bottom row black (the high score line's last tile, always blank), its line from column 1
	hlcoord 0, 17
	ld a, JUGGLER_SCORE_TILE + SMALL_FONT_LINE_TILES - 1
	ld bc, SCREEN_WIDTH
	rst ByteFill
	hlcoord JUGGLER_SCORE_X, 17
	lb bc, JUGGLER_SCORE_TILE, SMALL_FONT_LINE_TILES
	call .Cells
	call Juggler_LoadHighScore
	call Juggler_StartIdle
	call Juggler_PlaceText
; but no BG map copy: the old card is still up, in the map hBGMapAddress still names, and a third of
; this card's tiles would land there under its attributes, as letters. The Pokégear copies the card
; whole into its other map, then shows it.
	xor a
	ldh [hBGMapMode], a
; the LCD's colours, in both palette buffers, as ApplyPals would; PokegearJuggler_Init sends them
; once the BG map's attributes are up, since a palette update takes a frame that would copy a third
	ld hl, JugglerBGPal
	ld de, wBGPals1 palette JUGGLER_BG_PAL
	call .CopyPal
	ld hl, JugglerBGPal
	ld de, wBGPals2 palette JUGGLER_BG_PAL
	call .CopyPal
	ld hl, JugglerOBPal
	ld de, wOBPals1 palette JUGGLER_OB_PAL
	call .CopyPal
	ld hl, JugglerOBPal
	ld de, wOBPals2 palette JUGGLER_OB_PAL
	call .CopyPal
	jmp Juggler_SetGhosts ; lit, while idle

.CopyPal:
	ld bc, 1 palettes
	ld a, BANK(wBGPals1)
	jmp FarCopyWRAM

.Cells:
; c tile ids from b, at hl
	ld a, b
.cell
	ld [hli], a
	inc a
	dec c
	jr nz, .cell
	ret

Juggler_PlaceLCD:
; The LCD's tiles, into wTilemap; its rows are whole screen rows, so its tilemap decompresses there
	ld hl, JugglerLCDTilemap
	decoord 0, JUGGLER_LCD_Y
	call Decompress
	; fallthrough

Juggler_PlaceBody:
; His pose's cells, into wTilemap, for the hands' position: on his left leg at 0, both at 1, his
; right at 2
	ld a, [wJugglerHands]
	ld hl, JugglerPoses
	and a
	jr z, .got_pose
	ld c, a
	ld de, JUGGLER_POSE_CELLS
.next_pose
	add hl, de
	dec c
	jr nz, .next_pose
.got_pose
	ld d, h
	ld e, l
	ld hl, JugglerPoseCells
	ld b, JUGGLER_POSE_CELLS
.cell
	push bc
	push hl
	ld a, [hli]
	ld h, [hl]
	ld l, a
	ld bc, wTilemap + JUGGLER_LCD_Y * SCREEN_WIDTH
	add hl, bc
	ld a, [de]
	add JUGGLER_POSE_TILE
	ld [hl], a
	inc de
	pop hl
	inc hl
	inc hl
	pop bc
	dec b
	jr nz, .cell
	ret

JugglerCard_Attrs::
; The LCD's rows take its tiles from VRAM bank 1, flipped as its attribute map says, and its
; colours; his pose's cells aren't flipped. The top bar's lines are VRAM bank 1's too, in the
; Pokégear's colours, and the high score's, in the LCD's. Call after TownMapPals, which gives every
; tile the attributes of its id.
	ld hl, JugglerLCDAttrmap
	decoord 0, JUGGLER_LCD_Y, wAttrmap
	call Decompress
	hlcoord 0, JUGGLER_LCD_Y, wAttrmap
	ld bc, JUGGLER_LCD_HEIGHT * SCREEN_WIDTH
.lcd
	ld a, [hl]
	or JUGGLER_BG_ATTR
	ld [hli], a
	dec bc
	ld a, b
	or c
	jr nz, .lcd
	ld hl, JugglerPoseCells
	ld b, JUGGLER_POSE_CELLS
.cell
	push hl
	ld a, [hli]
	ld h, [hl]
	ld l, a
	ld de, wAttrmap + JUGGLER_LCD_Y * SCREEN_WIDTH
	add hl, de
	ld [hl], JUGGLER_BG_ATTR
	pop hl
	inc hl
	inc hl
	dec b
	jr nz, .cell
	hlcoord JUGGLER_PROMPT_X, 0, wAttrmap
	ld bc, SMALL_FONT_LINE_TILES
	ld a, OAM_BANK1
	rst ByteFill
	hlcoord JUGGLER_HINT_X, 1, wAttrmap
	ld c, JUGGLER_HINT_CELLS
	rst ByteFill
	hlcoord 0, 17, wAttrmap
	ld bc, SCREEN_WIDTH
	ld a, JUGGLER_SCORE_ATTR
	jmp ByteFill

JugglerCard_Frame::
; A frame of the card, from the Pokégear's joypad state. Returns a = 0, or JUGGLER_TAB_LEFT,
; JUGGLER_TAB_RIGHT or JUGGLER_TAB_QUIT for the Pokégear to act on. While nobody plays, Left and Right change
; tabs and B leaves, as on the other cards, and A starts a game. In a game, B or START asks QUIT?. A
; question in the top bar (TRY AGAIN? after a drop, QUIT?) takes A for YES and B for NO, and nothing
; else.
	ld a, [wJugglerMode]
	cp JUGGLER_PLAYING
	jr z, .playing
	and a
	assert JUGGLER_IDLE == 0
	jr z, .idle
	cp JUGGLER_OVER
	call z, Juggler_CrashTick
	ldh a, [hJoyPressed]
	bit B_PAD_A, a
	jr nz, .yes
	bit B_PAD_B, a
	jr z, .done
; NO: from TRY AGAIN? to the lit idle screen, from QUIT? back to the game
	ld a, [wJugglerMode]
	cp JUGGLER_OVER
	jr z, .to_idle
	ld a, JUGGLER_PLAYING
	ld [wJugglerMode], a
	call Juggler_DrawLabels
	jr .done

.yes
; YES: TRY AGAIN? starts a game; QUIT? ends this one, its score counting, and goes idle
	ld a, [wJugglerMode]
	cp JUGGLER_OVER
	jr z, .start
	call Juggler_RecordScore
.to_idle
	call Juggler_StartIdle
	jr .send_pals

.idle
	ldh a, [hJoyPressed]
	and PAD_A
	jr nz, .start
	ld hl, hJoyLast
	ld a, [hl]
	and PAD_B
	ld a, JUGGLER_TAB_QUIT
	ret nz
	ld a, [hl]
	and PAD_LEFT
	ld a, JUGGLER_TAB_LEFT
	ret nz
	ld a, [hl]
	and PAD_RIGHT
	ld a, JUGGLER_TAB_RIGHT
	ret nz
	jr .done

.start
	call Juggler_StartGame
.send_pals
	ld a, TRUE ; the ghosts' colour, lit or not
	ldh [hCGBPalUpdate], a
	jr .done

.playing
; B or START asks QUIT?, the game waiting; Left and Right move the hands a step
	ldh a, [hJoyPressed]
	ld b, a
	and PAD_B | PAD_START
	jr nz, .pause
	ld hl, wJugglerHands
	ld a, b
	and PAD_LEFT
	jr z, .not_left
	ld a, [hl]
	and a
	jr z, .not_left
	dec [hl]
.not_left
	ld a, b
	and PAD_RIGHT
	jr z, .not_right
	ld a, [hl]
	cp JUGGLER_HAND_POSITIONS - 1
	jr nc, .not_right
	inc [hl]
.not_right
	call Juggler_CheckCatches ; the hand there in time
	call Juggler_Run
	call Juggler_CheckCatches ; come down onto the hand
	jr .done

.pause
	ld a, JUGGLER_PAUSED
	ld [wJugglerMode], a
	call Juggler_DrawLabels
.done
	call Juggler_PlaceText
; the music at half volume while the balls move, so the beeps stand out; else as it is, so the
; card is only ever left with it whole (it's left only while idle)
	ld a, [wJugglerMode]
	cp JUGGLER_PLAYING
	ld a, TRUE
	jr z, .got_duck
	xor a ; FALSE
.got_duck
	ld [wMusicDuck], a
	xor a
	ret

Juggler_StartIdle:
	ld a, JUGGLER_IDLE
	jr Juggler_Start

Juggler_StartGame:
	ld a, JUGGLER_PLAYING
Juggler_Start:
; The start: the inner and outer arcs' balls at their left catch spots, the middle arc's at its
; right (in the right hand); the hands in the middle. They go up inner, middle, outer. While idle,
; every segment is lit, in the palette buffers; the caller sends them.
	ld [wJugglerMode], a
	call Juggler_SetGhosts
	ld a, 1
	ld [wJugglerHands], a
	xor a
	ld [wJugglerTurn], a
	ld [wJugglerMiss], a
	ld [wJugglerScore], a
	ld [wJugglerScore + 1], a
	ld hl, wJugglerBallPos
	ld [hli], a ; inner
	ld a, JUGGLER_MIDDLE_LAST
	ld [hli], a
	xor a
	ld [hl], a ; outer
	ld hl, wJugglerBallDir
	ld a, 1
	ld [hli], a ; inner: rightward
	ld a, -1
	ld [hli], a ; middle: leftward
	ld [hl], 1 ; outer: rightward
	ld a, JUGGLER_FIRST_TICK
	ld [wJugglerTimer], a
	jmp Juggler_DrawLabels

Juggler_Run:
; Count down to the next move, and make it.
	ld hl, wJugglerTimer
	dec [hl]
	ret nz
	call Juggler_TickLength
	ld [wJugglerTimer], a
	; fallthrough

Juggler_Move:
; The ball whose turn it is moves one position along its arc. One that came down into a bottom slot
; waits there; caught (Juggler_CheckCatches), it faces back up the arc, and goes. One still facing
; into its slot when it moves again drops, and the game is over.
	ld a, [wJugglerTurn]
	ld c, a
	ld b, 0
	inc a
	cp NUM_JUGGLER_ARCS
	jr c, .next_turn
	xor a
.next_turn
	ld [wJugglerTurn], a
	ld hl, wJugglerBallDir
	add hl, bc
	ld d, [hl]
	ld hl, wJugglerBallPos
	add hl, bc
	ld a, [hl]
; waiting in a slot: at an end, still going the way it came down
	and a
	jr nz, .not_left
	bit 7, d
	jr nz, .left_slot
.not_left
	push hl
	ld hl, JugglerArcLast
	add hl, bc
	cp [hl]
	pop hl
	jr nz, .step
	bit 7, d
	jr z, .right_slot
.step
	add d
	ld [hl], a
; each arc's ball its own pitch
	ld a, c
	add SFX_JUGGLER_STEP_INNER
	assert SFX_JUGGLER_STEP_MIDDLE == SFX_JUGGLER_STEP_INNER + 1
	assert SFX_JUGGLER_STEP_OUTER == SFX_JUGGLER_STEP_INNER + 2
	ld e, a
	ld d, 0
	jmp PlaySFX

.left_slot
	ld e, JUGGLER_MISS_LEFT
	jr .drop

.right_slot
	ld e, JUGGLER_MISS_RIGHT
.drop
	ld a, e
	ld [wJugglerMiss], a
	ld [hl], -1
	ld de, SFX_JUGGLER_MISS
	call PlaySFX
	jmp Juggler_EndGame

Juggler_CheckCatches:
; Each ball waiting in a bottom slot (at an end, facing the way it came down) is caught the moment
; that side's hand is there for its arc: a point, the catch beep, and it faces back up the arc, safe
; whatever the hands do before it goes. Only in a game.
	ld a, [wJugglerMode]
	cp JUGGLER_PLAYING
	ret nz
	ld c, 0
.ball
	ld b, 0
	ld hl, wJugglerBallDir
	add hl, bc
	ld d, [hl]
	ld hl, wJugglerBallPos
	add hl, bc
	ld a, [hl]
	and a
	jr nz, .not_left
	bit 7, d
	jr z, .next
; the left hand is at arc c in hand position 2 - c
	ld a, 2
	sub c
	jr .hand

.not_left
	ld hl, JugglerArcLast
	add hl, bc
	cp [hl]
	jr nz, .next
	bit 7, d
	jr nz, .next
; the right hand is at arc c in hand position c
	ld a, c
.hand
	ld hl, wJugglerHands
	cp [hl]
	jr nz, .next
	xor a
	sub d
	ld hl, wJugglerBallDir
	add hl, bc
	ld [hl], a
	push bc
	call Juggler_AddPoint
	ld de, SFX_JUGGLER_CATCH
	call PlaySFX
	pop bc
.next
	inc c
	ld a, c
	cp NUM_JUGGLER_ARCS
	jr c, .ball
	ret

Juggler_SetGhosts:
; The LCD palette's ghost colour: lit while idle, so every segment shows; else faint. Into both
; palette buffers; the digits' unlit segments keep their own colour.
	ld hl, JugglerBGPal + 1 * COLOR_SIZE
	ld a, [wJugglerMode]
	and a
	assert JUGGLER_IDLE == 0
	jr nz, .got_colour
	ld hl, JugglerBGPal + 3 * COLOR_SIZE ; lit
.got_colour
	push hl
	ld de, wBGPals1 palette JUGGLER_BG_PAL + 1 * COLOR_SIZE
	call .Copy
	pop hl
	ld de, wBGPals2 palette JUGGLER_BG_PAL + 1 * COLOR_SIZE
.Copy:
	ld bc, COLOR_SIZE
	ld a, BANK(wBGPals1)
	jmp FarCopyWRAM

Juggler_TickLength:
; a = frames between moves, for the score
	ld hl, wJugglerScore
	ld a, [hli]
	ld l, [hl]
	ld h, a
	ld de, -JUGGLER_POINTS_PER_STEP
	ld a, JUGGLER_FIRST_TICK
.step
	add hl, de
	ret nc
	sub JUGGLER_TICK_STEP
	cp JUGGLER_FASTEST_TICK
	jr nc, .step
	ld a, JUGGLER_FASTEST_TICK
	ret

Juggler_AddPoint:
; A point, up to JUGGLER_MAX_SCORE. The score is big-endian, for PrintNum.
	ld hl, wJugglerScore
	ld a, [hli]
	ld e, [hl]
	ld d, a
	cp HIGH(JUGGLER_MAX_SCORE)
	jr nz, .add
	ld a, e
	cp LOW(JUGGLER_MAX_SCORE)
	ret z
.add
	inc de
	ld a, e
	ld [hld], a
	ld [hl], d
	ret

Juggler_EndGame:
; A ball dropped: the score counts, the crash starts to light, and TRY AGAIN? asks.
	call Juggler_RecordScore
	xor a
	ld [wJugglerCrashFrame], a
	ld a, JUGGLER_OVER
	ld [wJugglerMode], a
	jr Juggler_DrawLabels

Juggler_CrashTick:
; A frame of the crash's loop
	ld hl, wJugglerCrashFrame
	ld a, [hl]
	inc a
	cp JUGGLER_CRASH_LOOP_FRAMES
	jr c, .next
	xor a
.next
	ld [hl], a
	ret

Juggler_RecordScore:
; A game's score, at its end: a better one is the new high score, saved.
	ld a, [wJugglerHighScore + 1]
	ld l, a
	ld a, [wJugglerScore + 1]
	sub l
	ld e, a
	ld a, [wJugglerHighScore]
	ld h, a
	ld a, [wJugglerScore]
	sbc h
	ret c
	or e
	ret z
	ld a, [wJugglerScore]
	ld [wJugglerHighScore], a
	ld a, [wJugglerScore + 1]
	ld [wJugglerHighScore + 1], a
	jr Juggler_SaveHighScore

Juggler_DrawLabels:
; The top bar's two lines for the mode (JugglerTopBar) and the bottom row's high score, into their
; small-font tiles in VRAM bank 1. The drawer is in another bank, so the lines go through
; wStringBuffer1. It waits for VBlank with bank 1 selected, where the BG map's copy would write the
; tiles' ids over its attributes, so that's off till the next frame's Juggler_PlaceText.
	xor a
	ldh [hBGMapMode], a
	ldh a, [rVBK]
	push af
	ld a, 1
	ldh [rVBK], a
	ld a, [wJugglerMode]
	add a
	add a
	ld c, a
	ld b, 0
	ld hl, JugglerTopBar
	add hl, bc
	ld a, [hli]
	ld e, a
	ld a, [hli]
	ld d, a
	push hl
	ld hl, vTiles4 tile (JUGGLER_PROMPT_TILE - $80)
	call .Line
	pop hl
	ld a, [hli]
	ld d, [hl]
	ld e, a
	ld hl, vTiles4 tile (JUGGLER_HINT_TILE - $80)
	call .Line
	ld hl, JugglerHighScoreText
	ld de, wStringBuffer1
	ld bc, JugglerHighScoreText.End - JugglerHighScoreText
	rst CopyBytes
	ld h, d
	ld l, e
	ld de, wJugglerHighScore
	lb bc, PRINTNUM_LEFTALIGN | 2, 3
	call PrintNum
	ld [hl], "@"
	ld de, wStringBuffer1
	ld hl, vTiles4 tile (JUGGLER_SCORE_TILE - $80)
	lb bc, 1, $ff ; inverted: the LCD's pale on its black
	farcall SmallFont_DrawLines
	pop af
	ldh [rVBK], a
	ret

.Line:
; the line at de, in this bank, into its tiles at hl, black on the pale
	push hl
	ld hl, wStringBuffer1
.copy
	ld a, [de]
	inc de
	ld [hli], a
	cp "@"
	jr nz, .copy
	pop hl
	ld de, wStringBuffer1
	lb bc, 1, 0
	farjp SmallFont_DrawLines

Juggler_SaveHighScore:
; wJugglerHighScore into its ten event flags, bit 0 first
	ld hl, wJugglerHighScore
	ld a, [hli]
	ld l, [hl]
	ld h, a
	ld de, EVENT_JUGGLER_HIGH_SCORE_BIT_0
	ld c, NUM_JUGGLER_HIGH_SCORE_FLAGS
.bit
	ld b, RESET_FLAG
	srl h
	rr l
	jr nc, .got_action
	ld b, SET_FLAG
.got_action
	push hl
	push de
	push bc
	call EventFlagAction
	pop bc
	pop de
	pop hl
	inc de
	dec c
	jr nz, .bit
	ret

Juggler_LoadHighScore:
; wJugglerHighScore from its ten event flags, the top bit first
	ld hl, 0
	ld de, EVENT_JUGGLER_HIGH_SCORE_BIT_0 + NUM_JUGGLER_HIGH_SCORE_FLAGS - 1
	ld c, NUM_JUGGLER_HIGH_SCORE_FLAGS
.bit
	add hl, hl
	push hl
	push de
	push bc
	ld b, CHECK_FLAG
	call EventFlagAction
	pop bc
	pop de
	pop hl
	jr z, .clear
	inc l
.clear
	dec de
	dec c
	jr nz, .bit
	ld a, h
	ld [wJugglerHighScore], a
	ld a, l
	ld [wJugglerHighScore + 1], a
	ret

Juggler_PlaceText:
; His pose and the digits, into wTilemap; the BG map follows.
	xor a
	ldh [hBGMapMode], a
	call Juggler_GetDigits
	call Juggler_PlaceBody
	ld hl, wJugglerDigits
	decoord JUGGLER_DIGITS_X, JUGGLER_DIGITS_Y
	ld b, JUGGLER_DIGIT_CELLS
.cell
	ld a, [hli]
	add JUGGLER_DIGIT_TILE
	ld [de], a
	inc de
	dec b
	jr nz, .cell
	ld a, 1
	ldh [hBGMapMode], a
	ret

Juggler_GetDigits:
; What each digit cell shows, into wJugglerDigits: the time while idle, 12-hour, hours then
; minutes; else the score in the last three digits, its leading zeros blank.
	ld hl, wJugglerDigits
	ld a, [wJugglerMode]
	and a
	assert JUGGLER_IDLE == 0
	jr z, .time
	ld a, [wJugglerScore]
	ld d, a
	ld a, [wJugglerScore + 1]
	ld e, a
	ld b, -1 ; the hundreds
.hundreds
	inc b
	ld a, e
	sub 100
	ld e, a
	jr nc, .hundreds
	dec d
	bit 7, d ; below 0 now: the score is under 1000
	jr z, .hundreds
	ld a, e
	add 100 ; under 100 now
	call .Split ; c = the tens, a = the ones
	ld e, a
	ld a, JUGGLER_DIGIT_BLANK
	ld [hli], a
	ld a, b
	and a
	jr nz, .got_hundreds
	ld a, JUGGLER_DIGIT_BLANK
.got_hundreds
	ld [hli], a
	ld a, c
	or b
	ld a, c
	jr nz, .got_tens
	ld a, JUGGLER_DIGIT_BLANK
.got_tens
	ld [hli], a
	ld [hl], e
	ret

.time
	ldh a, [hHours]
	and a
	jr nz, .not_midnight
	ld a, 12
.not_midnight
	cp 13
	jr c, .got_hour
	sub 12
.got_hour
	call .Split
	ld e, a
	ld a, c
	and a
	jr nz, .got_hour_tens
	ld a, JUGGLER_DIGIT_BLANK
.got_hour_tens
	ld [hli], a
	ld a, e
	ld [hli], a
	ldh a, [hMinutes]
	call .Split
	ld e, a
	ld a, c
	ld [hli], a
	ld [hl], e
	ret

.Split:
; c = a's tens, a = its ones, for a under 100
	ld c, -1
.tens
	inc c
	sub 10
	jr nc, .tens
	add 10
	ret

JugglerCard_DrawSprites::
; Each frame, after PlaySpriteAnimations: into OAM after the structs', the top bar's buttons, then
; what's lit: each side's forearm for the hands' position, the balls, and after a drop the crash on
; that side, its steps lit so far.
	ld d, HIGH(wShadowOAM)
	ld a, [wCurSpriteOAMAddr]
	ld e, a
; A to start, B to quit, or a question's A for YES and B for NO
	lb bc, JUGGLER_BUTTON_Y, JUGGLER_BUTTON_X
	ld a, [wJugglerMode]
	cp JUGGLER_PLAYING
	ld a, JUGGLER_BUTTON_TILE ; A
	jr nz, .got_button
	inc a ; B
.got_button
	call .Sprite
	ld a, [wJugglerMode]
	cp JUGGLER_OVER
	jr c, .buttons_done
	assert JUGGLER_PAUSED > JUGGLER_OVER
	ld c, JUGGLER_NO_BUTTON_X
	ld a, JUGGLER_BUTTON_TILE + 1 ; B
	call .Sprite
.buttons_done
	ld a, [wJugglerMode]
	and a
	assert JUGGLER_IDLE == 0
	ret z ; idle: the palette lights everything
; the forearms
	ld a, [wJugglerHands]
	call .Forearm
	ld a, [wJugglerHands]
	add JUGGLER_HAND_POSITIONS ; the right side's follow the left's
	call .Forearm
; the balls
	xor a
.ball
	push af
	ld c, a
	ld b, 0
	ld hl, wJugglerBallPos
	add hl, bc
	ld a, [hl]
	cp -1
	jr z, .no_ball
	ld hl, JugglerArcs
	add hl, bc
	add hl, bc
	ld c, a
	ld a, [hli]
	ld h, [hl]
	ld l, a
	add hl, bc
	add hl, bc
	ld a, [hli]
	ld b, a
	ld c, [hl]
	ld a, JUGGLER_BALL_TILE
	call .Sprite
.no_ball
	pop af
	inc a
	cp NUM_JUGGLER_ARCS
	jr c, .ball
; the crash, its steps lit so far (JugglerCrashStepEnds), or a dark spell
	ld a, [wJugglerMiss]
	and a
	ret z
	dec a ; the side
	assert JUGGLER_MISS_LEFT == 1 && JUGGLER_MISS_RIGHT == 2
	assert JUGGLER_CRASH_STEPS == 4
	add a
	add a
	add a ; its steps' pointers
	ld c, a
	ld b, 0
	ld hl, JugglerCrashes
	add hl, bc
	push hl
	ld a, [wJugglerCrashFrame]
	ld hl, JugglerCrashStepEnds
	ld b, 0
.which_step
	inc b
	cp [hl]
	inc hl
	jr nc, .which_step
	pop hl
	ld a, b
	cp JUGGLER_CRASH_STEPS + 1
	ret nc ; dark
.crash_step
	push bc
	push hl
	ld a, [hli]
	ld h, [hl]
	ld l, a
	call .List
	pop hl
	inc hl
	inc hl
	pop bc
	dec b
	jr nz, .crash_step
	ret

.Forearm:
; forearm a's sprites: hand positions 0-2 on the left, then on the right
	add a
	ld c, a
	ld b, 0
	ld hl, JugglerForearms
	add hl, bc
	ld a, [hli]
	ld h, [hl]
	ld l, a
	; fallthrough

.List:
; the sprite list at hl (its count, then each sprite's OAM y, x, tile and flips) into OAM at de,
; as far as it has room
	ld a, [hli]
	ld b, a
.entry
	ld a, e
	cp LOW(wShadowOAMEnd)
	ret nc
	ld a, [hli]
	ld [de], a
	inc e
	ld a, [hli]
	ld [de], a
	inc e
	ld a, [hli]
	ld [de], a
	inc e
	ld a, [hli]
	or JUGGLER_OAM_ATTR
	ld [de], a
	inc e
	dec b
	jr nz, .entry
	ret

.Sprite:
; b = y, c = x, a = the tile, into OAM at de, unless it's full; keeps a, bc and hl
	push af
	ld a, e
	cp LOW(wShadowOAMEnd)
	jr nc, .full
	ld a, b
	ld [de], a
	inc e
	ld a, c
	ld [de], a
	inc e
	pop af
	push af
	ld [de], a
	inc e
	ld a, JUGGLER_OAM_ATTR
	ld [de], a
	inc e
.full
	pop af
	ret

JugglerCrashStepEnds:
; the crash's loop frame each step ends at: the steps lit one more at a time, the last held, then dark
FOR n, 1, JUGGLER_CRASH_STEPS
	db n * JUGGLER_CRASH_STEP_FRAMES
ENDR
	db (JUGGLER_CRASH_STEPS - 1) * JUGGLER_CRASH_STEP_FRAMES + JUGGLER_CRASH_HOLD_FRAMES
	db JUGGLER_CRASH_LOOP_FRAMES ; dark
	assert @ - JugglerCrashStepEnds == JUGGLER_CRASH_STEPS + 1

JugglerHighScoreText:
	db "HI-SCORE " ; the number follows
.End:

JugglerTopBar:
; each mode's top bar: row 0's question, then row 1's words after the A or B button
	table_width 2 * 2
	dw .Blank, .Start     ; JUGGLER_IDLE
	dw .Blank, .Quit      ; JUGGLER_PLAYING
	dw .TryAgain, .YesNo  ; JUGGLER_OVER
	dw .QuitAsk, .YesNo   ; JUGGLER_PAUSED
	assert_table_length NUM_JUGGLER_MODES

.Blank:    db "@"
.Start:    db " START@"
.Quit:     db " QUIT@"
.TryAgain: db "TRY AGAIN?@"
.QuitAsk:  db "QUIT?@"
.YesNo:    db " YES    NO@" ; the B button over the gap

JugglerBGPal:
	RGB 23, 26, 19 ; the LCD
	RGB 22, 25, 18 ; a ghost segment, lit while idle
	RGB 22, 25, 18 ; the digits' unlit segments, which stay faint while idle lights the ghosts
	RGB 02, 03, 02 ; lit

JugglerOBPal:
	RGB 23, 26, 19
	RGB 02, 03, 02
	RGB 02, 03, 02
	RGB 02, 03, 02

JugglerArcs:
; each arc's ball positions, as OAM y and x, left catch spot to right
	dw JugglerArcInner
	dw JugglerArcMiddle
	dw JugglerArcOuter
	assert @ - JugglerArcs == NUM_JUGGLER_ARCS * 2

JugglerArcLast:
	db JUGGLER_INNER_LAST
	db JUGGLER_MIDDLE_LAST
	db JUGGLER_OUTER_LAST
; the arcs themselves are the art script's, with the sprite lists, JugglerPoseCells and JugglerPoses

	assert JugglerArcMiddle - JugglerArcInner == (JUGGLER_INNER_LAST + 1) * 2
	assert JugglerArcOuter - JugglerArcMiddle == (JUGGLER_MIDDLE_LAST + 1) * 2
	assert JugglerArcsEnd - JugglerArcOuter == (JUGGLER_OUTER_LAST + 1) * 2

	assert JugglerPoses - JugglerPoseCells == JUGGLER_POSE_CELLS * 2
	assert JugglerPosesEnd - JugglerPoses == JUGGLER_HAND_POSITIONS * JUGGLER_POSE_CELLS

JugglerPosesGFX:
INCBIN "gfx/pokegear/juggler_poses.2bpp"
	assert @ - JugglerPosesGFX >= JUGGLER_POSE_TILES tiles ; the sheet ends in blank tiles

JugglerLCDGFX:
INCBIN "gfx/pokegear/juggler_lcd.2bpp.lz"

JugglerLCDTilemap: ; JUGGLER_LCD_HEIGHT whole screen rows, its ids from JUGGLER_LCD_TILE
INCBIN "gfx/pokegear/juggler_lcd.tilemap.lz"

JugglerLCDAttrmap: ; its flips
INCBIN "gfx/pokegear/juggler_lcd.attrmap.lz"

JugglerPiecesGFX:
INCBIN "gfx/pokegear/juggler_pieces.2bpp.lz"

JugglerDigitsGFX:
INCBIN "gfx/pokegear/juggler_digits.2bpp"
	assert @ - JugglerDigitsGFX == NUM_JUGGLER_DIGIT_GLYPHS tiles

JugglerIconGFX:
INCBIN "gfx/pokegear/juggler_icon.2bpp"
	assert @ - JugglerIconGFX == 4 tiles
