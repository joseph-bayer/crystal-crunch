_DudeAutoInput_A::
	ld hl, DudeAutoInput_A
	jr _DudeAutoInput

_DudeAutoInput_RightRightA:
	ld hl, DudeAutoInput_RightRightA
	jr _DudeAutoInput

_DudeAutoInput_DownA:
	ld hl, DudeAutoInput_DownA
; fallthrough
_DudeAutoInput:
	ld a, BANK(DudeAutoInputs)
	jmp StartAutoInput

DudeAutoInputs: ; used only for BANK(DudeAutoInputs)

DudeAutoInput_A:
	db NO_INPUT, $50
	db PAD_A, $00
	db NO_INPUT, $ff ; end

; from the ITEMS pocket past the BERRIES pocket to the BALLS pocket, and throw a ball
DudeAutoInput_RightRightA:
	db NO_INPUT, $08
	db PAD_RIGHT,  $00
	db NO_INPUT, $08
	db PAD_RIGHT,  $00
	db NO_INPUT, $08
	db PAD_A, $00
	db NO_INPUT, $ff ; end

DudeAutoInput_DownA:
	db NO_INPUT, $fe
	db NO_INPUT, $fe
	db NO_INPUT, $fe
	db NO_INPUT, $fe
	db PAD_DOWN,   $00
	db NO_INPUT, $fe
	db NO_INPUT, $fe
	db NO_INPUT, $fe
	db NO_INPUT, $fe
	db PAD_A, $00
	db NO_INPUT, $ff ; end
