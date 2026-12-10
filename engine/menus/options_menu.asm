; GetOptionPointer.Pointers indexes
	const_def
	const OPT_TEXT_SPEED    ; 0
	const OPT_BATTLE_SCENE  ; 1
	const OPT_BATTLE_STYLE  ; 2
	const OPT_EXP_ALL       ; 3
	const OPT_AUTO_RUN      ; 4
	const OPT_SOUND         ; 5
	const OPT_PRINT         ; 6
	const OPT_MENU_ACCOUNT  ; 7
	const OPT_FRAME         ; 8
	const OPT_CANCEL        ; 9
DEF NUM_OPTIONS EQU const_value ; 10

; The box shows this many options at once and scrolls through the rest. Each takes two lines, its
; label and then its value, starting on this line.
DEF OPTIONS_ROWS_SHOWN EQU 7
DEF OPTIONS_FIRST_ROW  EQU 2

_Option:
	call ClearJoypad
	ld hl, hInMenu
	ld a, [hl]
	push af
	ld [hl], TRUE
	call ClearBGPalettes
	xor a
	ld [wJumptableIndex], a
	ld [wOptionsMenuScroll], a
	call Options_DrawRows
	call LoadFontsExtra ; the frame type's tiles

	ld a, 1
	ldh [hBGMapMode], a
	call WaitBGMap
	ld b, SCGB_DIPLOMA
	call GetSGBLayout
	call SetDefaultBGPAndOBP

.joypad_loop
	call JoyTextDelay
	ldh a, [hJoyPressed]
	and PAD_START | PAD_B
	jr nz, .ExitOptions
	call OptionsControl
	jr c, .dpad
	call GetOptionPointer
	jr c, .ExitOptions

.dpad
	call Options_UpdateCursorPosition
	ld c, 3
	call DelayFrames
	jr .joypad_loop

.ExitOptions:
	ld de, SFX_TRANSACTION
	call PlaySFX
	call WaitSFX
	pop af
	ldh [hInMenu], a
	ret

Options_DrawRows:
; Draws the box and the options it shows, from wOptionsMenuScroll down, with an arrow at the top or
; bottom when there are more that way.
	hlcoord 0, 0
	lb bc, SCREEN_HEIGHT - 2, SCREEN_WIDTH - 2
	call Textbox
	ld a, [wJumptableIndex]
	push af
	ldh a, [hJoyPressed]
	push af
	xor a ; each option's routine only draws its value when nothing is pressed
	ldh [hJoyPressed], a
	ld a, [wOptionsMenuScroll]
	ld [wJumptableIndex], a
	ld c, OPTIONS_ROWS_SHOWN
.loop
	push bc
	call Options_DrawLabel
	call GetOptionPointer
	ld a, [wJumptableIndex]
	cp OPT_FRAME
	call z, UpdateFrame ; Options_Frame draws nothing unless its setting changes
	pop bc
	ld hl, wJumptableIndex
	inc [hl]
	dec c
	jr nz, .loop
	pop af
	ldh [hJoyPressed], a
	pop af
	ld [wJumptableIndex], a

	ld a, [wOptionsMenuScroll]
	and a
	jr z, .top_shown
	hlcoord SCREEN_WIDTH - 2, 1
	ld [hl], "▲"
.top_shown
	cp NUM_OPTIONS - OPTIONS_ROWS_SHOWN
	ret nc
	hlcoord SCREEN_WIDTH - 2, SCREEN_HEIGHT - 2
	ld [hl], "▼"
	ret

Options_DrawLabel:
; Draws the label of option [wJumptableIndex], with the colon on the line under it.
	ld a, [wJumptableIndex]
	ld e, a
	ld d, 0
	ld hl, OptionLabels
	add hl, de
	add hl, de
	ld a, [hli]
	ld d, [hl]
	ld e, a
	call Options_ValueCoord
	ld bc, -SCREEN_WIDTH - 9 ; column 2, on the label's line
	add hl, bc
	rst PlaceString
	ret

Options_ValueCoord:
; hl = where option [wJumptableIndex]'s value goes: column 11, on the line under its label.
; Preserves de.
	ld a, [wOptionsMenuScroll]
	ld c, a
	ld a, [wJumptableIndex]
	sub c
	add a
	add OPTIONS_FIRST_ROW + 1
	hlcoord 11, 0
	ld bc, SCREEN_WIDTH
	rst AddNTimes
	ret

OptionLabels:
; entries correspond to OPT_* constants
	table_width 2
	dw .TextSpeed
	dw .BattleScene
	dw .BattleStyle
	dw .ExpAll
	dw .AutoRun
	dw .Sound
	dw .Print
	dw .MenuAccount
	dw .Frame
	dw .Cancel
	assert_table_length NUM_OPTIONS

.TextSpeed:   db "TEXT SPEED<LF>        :@"
.BattleScene: db "BATTLE SCENE<LF>        :@"
.BattleStyle: db "BATTLE STYLE<LF>        :@"
.ExpAll:      db "EXP. ALL<LF>        :@"
.AutoRun:     db "AUTO RUN<LF>        :@"
.Sound:       db "SOUND<LF>        :@"
.Print:       db "PRINT<LF>        :@"
.MenuAccount: db "MENU ACCOUNT<LF>        :@"
.Frame:       db "FRAME<LF>        :TYPE@"
.Cancel:      db "CANCEL@"

GetOptionPointer:
	jumptable .Pointers, wJumptableIndex

.Pointers:
; entries correspond to OPT_* constants
	table_width 2
	dw Options_TextSpeed
	dw Options_BattleScene
	dw Options_BattleStyle
	dw Options_ExpAll
	dw Options_AutoRun
	dw Options_Sound
	dw Options_Print
	dw Options_MenuAccount
	dw Options_Frame
	dw Options_Cancel
	assert_table_length NUM_OPTIONS

	const_def
	const OPT_TEXT_SPEED_INSTANT ; 0
	const OPT_TEXT_SPEED_FAST    ; 1
	const OPT_TEXT_SPEED_MED     ; 2
	const OPT_TEXT_SPEED_SLOW    ; 3
DEF OPT_TEXT_SPEED_FIRST EQU OPT_TEXT_SPEED_INSTANT
DEF OPT_TEXT_SPEED_LAST  EQU OPT_TEXT_SPEED_SLOW

Options_TextSpeed:
	call GetTextSpeed
	ldh a, [hJoyPressed]
	bit B_PAD_LEFT, a
	jr nz, .LeftPressed
	bit B_PAD_RIGHT, a
	jr z, .NonePressed
	ld a, c ; right pressed
	cp OPT_TEXT_SPEED_LAST
	jr c, .Increase
	ld c, OPT_TEXT_SPEED_FIRST - 1

.Increase:
	inc c
	ld a, e
	jr .Save

.LeftPressed:
	ld a, c
	and a
	jr nz, .Decrease
	ld c, OPT_TEXT_SPEED_LAST + 1

.Decrease:
	dec c
	ld a, d

.Save:
	ld b, a
	ld a, [wOptions]
	and $f0
	or b
	ld [wOptions], a

.NonePressed:
	ld b, 0
	ld hl, .Strings
	add hl, bc
	add hl, bc
	ld a, [hli]
	ld d, [hl]
	ld e, a
	call Options_ValueCoord
	rst PlaceString
	and a
	ret

.Strings:
; entries correspond to OPT_TEXT_SPEED_* constants
	dw .Instant
	dw .Fast
	dw .Mid
	dw .Slow

.Instant: db "INSTANT@"
.Fast:    db "FAST   @"
.Mid:     db "MID    @"
.Slow:    db "SLOW   @"

GetTextSpeed:
; converts TEXT_DELAY_* value in a to OPT_TEXT_SPEED_* value in c,
; with previous/next TEXT_DELAY_* values in d/e
	ld a, [wOptions]
	and TEXT_DELAY_MASK
	assert TEXT_DELAY_INSTANT == 0
	jr z, .instant
	cp TEXT_DELAY_SLOW
	jr z, .slow
	cp TEXT_DELAY_FAST
	jr z, .fast
	; none of the above
	ld c, OPT_TEXT_SPEED_MED
	lb de, TEXT_DELAY_FAST, TEXT_DELAY_SLOW
	ret

.instant
	ld c, OPT_TEXT_SPEED_INSTANT
	lb de, TEXT_DELAY_SLOW, TEXT_DELAY_FAST
	ret

.slow
	ld c, OPT_TEXT_SPEED_SLOW
	lb de, TEXT_DELAY_MED, TEXT_DELAY_INSTANT
	ret

.fast
	ld c, OPT_TEXT_SPEED_FAST
	lb de, TEXT_DELAY_INSTANT, TEXT_DELAY_MED
	ret

Options_BattleScene:
	ld hl, wOptions
	ldh a, [hJoyPressed]
	bit B_PAD_LEFT, a
	jr nz, .LeftPressed
	bit B_PAD_RIGHT, a
	jr z, .NonePressed
	bit BATTLE_SCENE, [hl]
	jr nz, .ToggleOn
	jr .ToggleOff

.LeftPressed:
	bit BATTLE_SCENE, [hl]
	jr z, .ToggleOff
	jr .ToggleOn

.NonePressed:
	bit BATTLE_SCENE, [hl]
	jr nz, .ToggleOff
; fallthrough
.ToggleOn:
	res BATTLE_SCENE, [hl]
	ld de, .On
	jr .Display

.ToggleOff:
	set BATTLE_SCENE, [hl]
	ld de, .Off

.Display:
	call Options_ValueCoord
	rst PlaceString
	and a
	ret

.On:  db "ON @"
.Off: db "OFF@"

Options_BattleStyle:
	ld hl, wOptions
	ldh a, [hJoyPressed]
	bit B_PAD_LEFT, a
	jr nz, .LeftPressed
	bit B_PAD_RIGHT, a
	jr z, .NonePressed
	bit BATTLE_SHIFT, [hl]
	jr nz, .ToggleShift
	jr .ToggleSet

.LeftPressed:
	bit BATTLE_SHIFT, [hl]
	jr z, .ToggleSet
	jr .ToggleShift

.NonePressed:
	bit BATTLE_SHIFT, [hl]
	jr nz, .ToggleSet

.ToggleShift:
	res BATTLE_SHIFT, [hl]
	ld de, .Shift
	jr .Display

.ToggleSet:
	set BATTLE_SHIFT, [hl]
	ld de, .Set

.Display:
	call Options_ValueCoord
	rst PlaceString
	and a
	ret

.Shift: db "SHIFT@"
.Set:   db "SET  @"

Options_ExpAll:
; EXP. ALL: when on, every healthy party member shares each battle's experience
	ld hl, wOptions2
	ldh a, [hJoyPressed]
	bit B_PAD_LEFT, a
	jr nz, .LeftPressed
	bit B_PAD_RIGHT, a
	jr z, .NonePressed
	bit EXP_ALL, [hl]
	jr nz, .ToggleOff
	jr .ToggleOn

.LeftPressed:
	bit EXP_ALL, [hl]
	jr z, .ToggleOn
	jr .ToggleOff

.NonePressed:
	bit EXP_ALL, [hl]
	jr nz, .ToggleOn

.ToggleOff:
	res EXP_ALL, [hl]
	ld de, .Off
	jr .Display

.ToggleOn:
	set EXP_ALL, [hl]
	ld de, .On

.Display:
	call Options_ValueCoord
	rst PlaceString
	and a
	ret

.Off: db "OFF@"
.On:  db "ON @"

Options_AutoRun:
	ld hl, wOptions2
	ldh a, [hJoyPressed]
	bit B_PAD_LEFT, a
	jr nz, .LeftPressed
	bit B_PAD_RIGHT, a
	jr z, .NonePressed
	bit AUTO_RUN, [hl]
	jr nz, .ToggleOff
	jr .ToggleOn

.LeftPressed:
	bit AUTO_RUN, [hl]
	jr z, .ToggleOn
	jr .ToggleOff

.NonePressed:
	bit AUTO_RUN, [hl]
	jr nz, .ToggleOn

.ToggleOff:
	res AUTO_RUN, [hl]
	ld de, .Off
	jr .Display

.ToggleOn:
	set AUTO_RUN, [hl]
	ld de, .On

.Display:
	call Options_ValueCoord
	rst PlaceString
	and a
	ret

.Off: db "OFF@"
.On:  db "ON @"

Options_Sound:
	ld hl, wOptions
	ldh a, [hJoyPressed]
	bit B_PAD_LEFT, a
	jr nz, .LeftPressed
	bit B_PAD_RIGHT, a
	jr z, .NonePressed
	bit STEREO, [hl]
	jr nz, .SetMono
	jr .SetStereo

.LeftPressed:
	bit STEREO, [hl]
	jr z, .SetStereo
	jr .SetMono

.NonePressed:
	bit STEREO, [hl]
	jr nz, .ToggleStereo
	jr .ToggleMono

.SetMono:
	res STEREO, [hl]
	call RestartMapMusic

.ToggleMono:
	ld de, .Mono
	jr .Display

.SetStereo:
	set STEREO, [hl]
	call RestartMapMusic

.ToggleStereo:
	ld de, .Stereo

.Display:
	call Options_ValueCoord
	rst PlaceString
	and a
	ret

.Mono:   db "MONO  @"
.Stereo: db "STEREO@"

	const_def
	const OPT_PRINT_LIGHTEST ; 0
	const OPT_PRINT_LIGHTER  ; 1
	const OPT_PRINT_NORMAL   ; 2
	const OPT_PRINT_DARKER   ; 3
	const OPT_PRINT_DARKEST  ; 4

Options_Print:
	call GetPrinterSetting
	ldh a, [hJoyPressed]
	bit B_PAD_LEFT, a
	jr nz, .LeftPressed
	bit B_PAD_RIGHT, a
	jr z, .NonePressed
	ld a, c
	cp OPT_PRINT_DARKEST
	jr c, .Increase
	ld c, OPT_PRINT_LIGHTEST - 1

.Increase:
	inc c
	ld a, e
	jr .Save

.LeftPressed:
	ld a, c
	and a
	jr nz, .Decrease
	ld c, OPT_PRINT_DARKEST + 1

.Decrease:
	dec c
	ld a, d

.Save:
	ld b, a
	ld [wGBPrinterBrightness], a

.NonePressed:
	ld b, 0
	ld hl, .Strings
	add hl, bc
	add hl, bc
	ld a, [hli]
	ld d, [hl]
	ld e, a
	call Options_ValueCoord
	rst PlaceString
	and a
	ret

.Strings:
; entries correspond to OPT_PRINT_* constants
	dw .Lightest
	dw .Lighter
	dw .Normal
	dw .Darker
	dw .Darkest

.Lightest: db "LIGHTEST@"
.Lighter:  db "LIGHTER @"
.Normal:   db "NORMAL  @"
.Darker:   db "DARKER  @"
.Darkest:  db "DARKEST @"

GetPrinterSetting:
; converts GBPRINTER_* value in a to OPT_PRINT_* value in c,
; with previous/next GBPRINTER_* values in d/e
	ld a, [wGBPrinterBrightness]
	and a
	jr z, .IsLightest
	cp GBPRINTER_LIGHTER
	jr z, .IsLight
	cp GBPRINTER_DARKER
	jr z, .IsDark
	cp GBPRINTER_DARKEST
	jr z, .IsDarkest
	; none of the above
	ld c, OPT_PRINT_NORMAL
	lb de, GBPRINTER_LIGHTER, GBPRINTER_DARKER
	ret

.IsLightest:
	ld c, OPT_PRINT_LIGHTEST
	lb de, GBPRINTER_DARKEST, GBPRINTER_LIGHTER
	ret

.IsLight:
	ld c, OPT_PRINT_LIGHTER
	lb de, GBPRINTER_LIGHTEST, GBPRINTER_NORMAL
	ret

.IsDark:
	ld c, OPT_PRINT_DARKER
	lb de, GBPRINTER_NORMAL, GBPRINTER_DARKEST
	ret

.IsDarkest:
	ld c, OPT_PRINT_DARKEST
	lb de, GBPRINTER_DARKER, GBPRINTER_LIGHTEST
	ret

Options_MenuAccount:
	ld hl, wOptions2
	ldh a, [hJoyPressed]
	bit B_PAD_LEFT, a
	jr nz, .LeftPressed
	bit B_PAD_RIGHT, a
	jr z, .NonePressed
	bit MENU_ACCOUNT, [hl]
	jr nz, .ToggleOff
	jr .ToggleOn

.LeftPressed:
	bit MENU_ACCOUNT, [hl]
	jr z, .ToggleOn
	jr .ToggleOff

.NonePressed:
	bit MENU_ACCOUNT, [hl]
	jr nz, .ToggleOn

.ToggleOff:
	res MENU_ACCOUNT, [hl]
	ld de, .Off
	jr .Display

.ToggleOn:
	set MENU_ACCOUNT, [hl]
	ld de, .On

.Display:
	call Options_ValueCoord
	rst PlaceString
	and a
	ret

.Off: db "OFF@"
.On:  db "ON @"

Options_Frame:
	ld hl, wTextboxFrame
	ldh a, [hJoyPressed]
	bit B_PAD_LEFT, a
	jr nz, .LeftPressed
	bit B_PAD_RIGHT, a
	jr nz, .RightPressed
	and a
	ret

.RightPressed:
	ld a, [hl]
	inc a
	jr .Save

.LeftPressed:
	ld a, [hl]
	dec a

.Save:
	maskbits NUM_FRAMES
	ld [hl], a
UpdateFrame:
	call Options_ValueCoord
	ld bc, 5 ; the number goes after ":TYPE"
	add hl, bc
	ld a, [wTextboxFrame]
	add "1"
	ld [hl], a
	call LoadFontsExtra
	and a
	ret

Options_Cancel:
	ldh a, [hJoyPressed]
	and PAD_A
	jr nz, .Exit
	and a
	ret

.Exit:
	scf
	ret

OptionsControl:
	ld hl, wJumptableIndex
	ldh a, [hJoyLast]
	cp PAD_DOWN
	jr z, .DownPressed
	cp PAD_UP
	jr z, .UpPressed
	and a
	ret

.DownPressed:
	ld a, [hl]
	inc a
	cp NUM_OPTIONS
	jr c, .Moved
	xor a ; from the last option back to the first
	jr .Moved

.UpPressed:
	ld a, [hl]
	and a
	jr nz, .Up
	ld a, NUM_OPTIONS ; from the first option to the last
.Up:
	dec a
.Moved:
	ld [hl], a
	call Options_ScrollToCursor
	scf
	ret

Options_ScrollToCursor:
; Scrolls the box so option [wJumptableIndex] shows, and redraws it if it scrolled.
	ld a, [wOptionsMenuScroll]
	ld c, a
	ld a, [wJumptableIndex]
	cp c
	jr c, .scroll ; above the box: it becomes the top row
	sub OPTIONS_ROWS_SHOWN - 1
	ret c
	cp c
	ret c
	ret z
; below the box: it becomes the bottom row
.scroll
	ld [wOptionsMenuScroll], a
	xor a
	ldh [hBGMapMode], a
	call Options_DrawRows
	ld a, 1
	ldh [hBGMapMode], a
	ret

Options_UpdateCursorPosition:
	hlcoord 1, 1
	ld de, SCREEN_WIDTH
	ld c, SCREEN_HEIGHT - 2
.loop
	ld [hl], " "
	add hl, de
	dec c
	jr nz, .loop
	call Options_ValueCoord
	ld bc, -SCREEN_WIDTH - 10 ; column 1, on the label's line
	add hl, bc
	ld [hl], "▶"
	ret
