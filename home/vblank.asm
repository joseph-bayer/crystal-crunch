; VBlank is the interrupt responsible for updating VRAM.

; In Pokemon Crystal, VBlank has been hijacked to act as the
; main loop. After time-sensitive graphics operations have been
; performed, joypad input and sound functions are executed.

; This prevents the display and audio output from lagging.

VBlank::
	push af
	push bc
	push de
	push hl

	ldh a, [hROMBank]
	ldh [hROMBankBackup], a

; Nobody waiting in DelayFrame means whatever is running took more than a frame. Say so, and the
; overworld loop skips its next wait to catch up instead of losing a whole frame.
	ld a, [wVBlankOccurred]
	and a
	jr nz, .on_time
	dec a ; $ff
	ldh [hDelayFrameLY], a
.on_time

	ldh a, [hVBlank]
	maskbits NUM_VBLANK_HANDLERS
	add a

	ld e, a
	ld d, 0
	ld hl, VBlankHandlers
	add hl, de
	ld a, [hli]
	ld h, [hl]
	ld l, a

	call _hl_

	call GameTimer

	xor a
	ld [wVBlankOccurred], a

	ldh a, [hROMBankBackup]
	rst Bankswitch

	pop hl
	pop de
	pop bc
	pop af
	reti

VBlankHandlers:
; entries correspond to VBLANK_* constants (see constants/ram_constants.asm)
	table_width 2
	dw VBlank_Normal
	dw VBlank_Cutscene
	dw VBlank_SoundOnly
	dw VBlank_CutsceneCGB
	dw VBlank_Serial
	dw VBlank_Credits
	dw VBlank_DMATransfer
	dw VBlank7
	assert_table_length NUM_VBLANK_HANDLERS

VBlank_Normal::
; normal operation

; rng
; scx, scy, wy, wx
; bg map buffer
; palettes
; dma transfer
; bg map
; tiles
; oam
; joypad
; sound

	ldh a, [hSCX]
	ldh [rSCX], a
	ldh a, [hSCY]
	ldh [rSCY], a
	ldh a, [hWY]
	ldh [rWY], a
	ldh a, [hWX]
	ldh [rWX], a

	; Every job runs every frame. The map buffer fills on the frame each step starts, and stopping
	; there would freeze the tile animations for a frame on every step.
	call UpdateBGMapBuffer
	call UpdatePalsIfCGB
	call DMATransfer
	call AnimateTileset

	; The whole-third copy is the heavy one: only if the jobs above left time for it.
	ldh a, [rLY]
	cp LY_VBLANK + 5
	call c, UpdateBGMap

	; These have their own timing checks.
	call Serve2bppRequest
	call Serve1bppRequest

	ldh a, [hOAMUpdate]
	and a
	call z, hTransferShadowOAM

	; vblank-sensitive operations are done

	; inc frame counter
	ld hl, hVBlankCounter
	inc [hl]

if !DEF(_TEST) ; the test ROM's Random runs a fixed sequence that only it advances
	; advance random variables
	ld a, BANK(AdvanceRNGState)
	rst Bankswitch
	call UpdateDividerCounters
	call AdvanceRNGState
endc

	xor a
	ld [wVBlankOccurred], a

	ld a, [wTextDelayFrames]
	and a
	jr z, .ok2
	dec a
	ld [wTextDelayFrames], a
.ok2

	call UpdateJoypad

	; fallthrough

VBlank_SoundOnly::
; sound only

	ld a, BANK(_UpdateSound)
	rst Bankswitch
	jmp _UpdateSound

VBlank_Cutscene::
; scx, scy
; palettes
; bg map
; tiles
; oam
; sound / lcd stat

	ldh a, [hSCX]
	ldh [rSCX], a
	ldh a, [hSCY]
	ldh [rSCY], a

	call UpdatePals
	jr c, .done

	call UpdateBGMap
	call Serve2bppRequest_VBlank

	call hTransferShadowOAM

.done

	; get requested ints
	ldh a, [rIF]
	ld b, a
	; discard requested ints
	xor a
	ldh [rIF], a
	ldh a, [rIE]
	and IE_STAT
	ldh [rIE], a
	; rerequest serial int if applicable (still disabled)
	; request lcd stat
	ld a, b
	and IF_SERIAL | IF_STAT
	ldh [rIF], a

	ei
	call VBlank_SoundOnly
	di

	; get requested ints
	ldh a, [rIF]
	ld b, a
	; discard requested ints
	xor a
	ldh [rIF], a
	; enable ints besides joypad
	ldh a, [rIE]
	and IF_STAT
	or IE_DEFAULT
	ldh [rIE], a
	; rerequest ints
	ld a, b
	ldh [rIF], a
	ret

UpdatePals::
; update pals for either dmg or cgb

	ldh a, [hCGB]
	and a
	jmp nz, UpdateCGBPals

	; update gb pals
	ld a, [wBGP]
	ldh [rBGP], a
	ld a, [wOBP0]
	ldh [rOBP0], a
	ld a, [wOBP1]
	ldh [rOBP1], a

	and a
	ret

VBlank_CutsceneCGB::
; scx, scy
; palettes
; bg map
; tiles
; oam
; sound / lcd stat

	ldh a, [hSCX]
	ldh [rSCX], a
	ldh a, [hSCY]
	ldh [rSCY], a

	ldh a, [hCGBPalUpdate]
	and a
	call nz, ForceUpdateCGBPals
	jr c, .done

	call UpdateBGMap
	call Serve2bppRequest_VBlank

	call hTransferShadowOAM
.done

	ldh a, [rIF]
	push af
	xor a
	ldh [rIF], a
	ldh a, [rIE]
	and IE_STAT
	ldh [rIE], a
	assert IE_STAT == IF_STAT
	ldh [rIF], a

	ei
	call VBlank_SoundOnly
	di

	; request lcdstat
	ldh a, [rIF]
	ld b, a
	; and any other ints
	pop af
	or b
	ld b, a
	; reset ints
	xor a
	ldh [rIF], a
	; enable ints besides joypad
	ld a, IE_DEFAULT
	ldh [rIE], a
	; request ints
	ld a, b
	ldh [rIF], a
	ret

VBlank_Serial::
; bg map
; tiles
; oam
; joypad
; serial
; sound

	call UpdateBGMap
	call Serve2bppRequest

	call hTransferShadowOAM

	call UpdateJoypad

	call AskSerial

	jmp VBlank_SoundOnly

VBlank_Credits::
; scx
; palettes
; bg map
; tiles
; joypad

	ldh a, [hSCX]
	ldh [rSCX], a

	call UpdatePalsIfCGB
	jr c, .done

	call UpdateBGMap
	call Serve2bppRequest
.done

	call UpdateJoypad

	xor a
	ldh [rIF], a
	ldh a, [rIE]
	and IE_STAT
	ldh [rIE], a
	ldh [rIF], a

	ei
	call VBlank_SoundOnly
	di

	xor a
	ldh [rIF], a
	; enable ints besides joypad
	ld a, IE_DEFAULT
	ldh [rIE], a
	ret

VBlank_DMATransfer::
; palettes
; tiles
; dma transfer
; sound

	; inc frame counter
	ld hl, hVBlankCounter
	inc [hl]

	call UpdateCGBPals
	jr c, .done

	call Serve2bppRequest
	call Serve1bppRequest
	call DMATransfer
.done

	jmp VBlank_SoundOnly

VBlank7:
	; special vblank routine
	; copies tilemap in one frame without any tearing
	; also updates oam, and pals if specified
	push af
	homecall VBlankSafeCopyTilemapAtOnce
	xor a
	ld [wVBlankOccurred], a
	pop af
	ret
