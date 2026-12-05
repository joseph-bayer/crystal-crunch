PlayStatChangeAnim:
; Polished Crystal: play stat change animation de (ANIM_STAT_UP or ANIM_STAT_DOWN) on the side
; whose turn it is, once per stage of the change in wLoweredStat. Skipped when battle animations
; are off. Preserves all registers and the animation variables it borrows.
	push hl
	push de
	push bc
	farcall CheckBattleScene
	jr c, .done
	ld hl, wFXAnimID
	ld a, [hli]
	ld h, [hl]
	ld l, a
	push hl
	ld a, [wBattleAfterAnim]
	push af
	ld a, e
	ld [wFXAnimID], a
	ld a, d
	ld [wFXAnimID + 1], a
	xor a
	ld [wBattleAfterAnim], a
	farcall PlayBattleAnim
	pop af
	ld [wBattleAfterAnim], a
	pop hl
	ld a, l
	ld [wFXAnimID], a
	ld a, h
	ld [wFXAnimID + 1], a
.done
	jmp PopBCDEHL
