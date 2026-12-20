DelayFrame::
; Wait for one frame
; Leaves hDelayFrameLY nonzero (bar a wait started on line 0), which tells the overworld loop this
; frame has already been waited for.
	ldh a, [rLY]
	ldh [hDelayFrameLY], a
	ld a, 1
	ld [wVBlankOccurred], a

; Wait for the next VBlank, halting to conserve battery
.halt
	halt
	nop ; no-optimize nops
	ld a, [wVBlankOccurred]
	and a
	jr nz, .halt
	ret

ApplyTilemapInVBlank::
; Tell VBlank to update BG Map
	ld a, 1
_ApplyAttrOrTilemapInVBlank:
	ldh [hBGMapMode], a
Delay2::
	ld c, 2
	jr DelayFrames

Delay3::
	ld c, 3
DelayFrames::
; Wait c frames
	call DelayFrame
	dec c
	jr nz, DelayFrames
	ret
