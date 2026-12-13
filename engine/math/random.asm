if !DEF(_TEST) ; the test ROM's Random runs its own fixed sequence (home/random.asm)

; Random's generator, from Polished Crystal, which took it from Pokémon Prism: a 32-bit xorshift in
; wRNGState, with the hardware divider folded into the result, and VBlank perturbing the state each
; frame (AdvanceRNGState). Numbers drawn a few cycles apart are unrelated. The old generator only
; added the divider to a running byte, and the divider barely moves between two calls, so each
; number nearly followed from the one before.
_Random::
	push hl
	push de
	push bc
	call UpdateDividerCounters
	ld hl, wRNGState
	ld a, [hli]
	ld b, a
	ld a, [hli]
	ld c, a
	ld a, [hli]
	ld d, a
	ld e, [hl]
	ld a, e
	add a
	xor b
	ld b, a
	ld a, d
	rla
	ld l, c
	rl l
	ld h, b
	rl h
	sbc a
	and 1
	xor c
	ld c, a
	ld a, h
	xor d
	ld d, a
	ld a, l
	xor e
	ld e, a
	ld h, b
	ld l, c
	push hl
	ld h, d
	ld a, e
rept 2
	sla e
	rl d
	rl c
	rl b
endr
	xor e
	ld e, a
	ld a, h
	xor d
	ld d, a
	pop hl
	ld a, l
	xor c
	ld c, a
	ld a, h
	xor b
	ld hl, wRNGState
	ld [hli], a
	ld a, c
	ld [hli], a
	ld a, d
	ld [hli], a
	ld [hl], e
	ldh a, [rDIV]
	add [hl]
	ldh [hRandomAdd], a
	ld a, [hli]
	inc hl
	inc hl
	sub [hl]
	ldh [hRandomSub], a
	jmp PopBCDEHL

UpdateDividerCounters::
; Adds the divider to wRNGCumulativeDividerPlus and subtracts it from wRNGCumulativeDividerMinus.
	ldh a, [rDIV]
	ld hl, wRNGCumulativeDividerMinus
	sbc [hl]
	ld [hld], a
	ldh a, [rDIV]
	adc [hl]
	ld [hld], a
	ret nc
	inc [hl]
	ret

AdvanceRNGState::
; Once a frame, from VBlank: xor the divider sum into one half of the state, whichever half it
; doesn't equal, so the state can never become 0. Clobbers af, bc, de and hl.
	ld hl, wRNGState
	ld a, [hli]
	ld b, a ; wRNGState[0]
	ld a, [hli]
	ld c, a ; wRNGState[1]
	ld a, [hli]
	ld d, a ; wRNGState[2]
	ld a, [hli]
	ld e, a ; wRNGState[3]
	ld a, [hli]
	ld l, [hl] ; wRNGCumulativeDividerPlus[1]
	ld h, a ; wRNGCumulativeDividerPlus[0]
	ldh a, [rDIV]
	rra
	jr nc, .try_upper
.try_lower
	ld a, h
	cp d
	ld a, l
	jr nz, .lower
	cp e
	jr nz, .lower
.upper
	xor c
	ld c, a
	ld a, h
	xor b
	jr .done
.try_upper
	ld a, h
	cp b
	ld a, l
	jr nz, .upper
	cp c
	jr nz, .upper
.lower
	xor e
	ld e, a
	ld a, h
	xor d
	ld d, a
	ld a, b
.done
	ld hl, wRNGState
	ld [hli], a ; wRNGState[0]
	ld a, c
	ld [hli], a ; wRNGState[1]
	ld a, d
	ld [hli], a ; wRNGState[2]
	ld [hl], e ; wRNGState[3]
	ret

endc
