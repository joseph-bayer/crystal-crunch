Random::
; Returns a random number in a, the value in hRandomSub, and leaves another in hRandomAdd.
; Returns z if the result was 0.

if DEF(_TEST)
; The test ROM runs a fixed sequence instead: a 16-bit xorshift over hRandomAdd and hRandomSub,
; which VBlank leaves alone, so a result depends only on how many numbers were asked for.
; xorshift16: x ^= x << 7; x ^= x >> 9; x ^= x << 8.
	push bc
	push hl
	ldh a, [hRandomAdd]
	ld c, a
	ldh a, [hRandomSub]
	ld b, a ; bc = x
	or c
	jr nz, .seeded
	lb bc, $5e, $ed ; the fixed seed; a zero state would stay zero forever
.seeded
	ld h, b
	ld l, c
rept 7
	add hl, hl
endr
	ld a, l
	xor c
	ld c, a
	ld a, h
	xor b
	ld b, a ; x ^= x << 7
	srl a ; a is still the high byte
	xor c
	ld c, a ; x ^= x >> 9 -- only the low byte is touched
	xor b
	ld b, a ; x ^= x << 8 -- only the high byte is touched
	ld a, c
	ldh [hRandomAdd], a
	ld a, b
	ldh [hRandomSub], a
	pop hl
	pop bc
	ret
else
; From Polished Crystal (home/random.asm there, from Pokémon Prism): the generator lives in
; engine/math/random.asm, out of ROM0's way.
	ldh a, [hROMBank]
	push af
	ld a, BANK(_Random)
	rst Bankswitch
	call _Random
	pop af
	rst Bankswitch
	ldh a, [hRandomSub]
	and a ; z if the result was 0
	ret
endc

BattleRandom::
; _BattleRandom lives in another bank.

; It handles all RNG calls in the battle engine, allowing
; link battles to remain in sync using a shared PRNG.

	ldh a, [hROMBank]
	push af
	ld a, BANK(_BattleRandom)
	rst Bankswitch

	call _BattleRandom

	ld [wPredefHL + 1], a
	pop af
	rst Bankswitch
	ld a, [wPredefHL + 1]
	ret

RandomRange::
; Return a random number between 0 and a (non-inclusive).

	push bc
	ld c, a

	; b = $100 % c
	xor a
	sub c
.mod
	sub c
	jr nc, .mod
	add c
	ld b, a

	; Get a random number
	; from 0 to $ff - b.
	push bc
.loop
	call Random
	ldh a, [hRandomAdd]
	ld c, a
	add b
	jr c, .loop
	ld a, c
	pop bc

	call SimpleDivide

	pop bc
	ret
