DelayFrame::
; Wait for one frame
; Leaves hDelayFrameLY nonzero (bar a wait started on line 0), which tells the overworld loop this
; frame has already been waited for.
	ldh a, [rLY]
	ldh [hDelayFrameLY], a
	ld a, 1
	ld [wVBlankOccurred], a

; Wait for the next VBlank, halting to conserve battery. The check and the halt go with interrupts
; off: checked with them on, an interrupt that woke the halt just before VBlank (the timer's) could
; let VBlank run between the read and the halt, which would then sleep through a whole frame. Halted
; with them off, any interrupt still wakes it, and runs once they're back on.
.halt
	di
	ld a, [wVBlankOccurred]
	and a
	jr z, .done
	halt
	nop ; no-optimize nops (an interrupt already pending runs the byte after halt twice)
	ei
	jr .halt ; the interrupt that woke it runs before the di

.done
	reti ; interrupts back on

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
