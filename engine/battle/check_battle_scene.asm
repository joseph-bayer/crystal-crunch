CheckBattleScene:
; Return carry if battle scene is turned off.
; A champion battle always shows the move animations, without touching the option.

; Read from its own WRAM bank: the battle animations call this with another one switched in.
	push hl
	ld a, BANK(wChampionBattle)
	ld hl, wChampionBattle
	call GetFarWRAMByte
	pop hl
	and a
	ret nz

	ld a, [wOptions]
	bit BATTLE_SCENE, a
	jr nz, .off

	and a
	ret

.off
	scf
	ret

SetChampionBattle::
; callasm before a champion battle's startbattle: move animations stay on for the battle.
	ld a, TRUE
	ld [wChampionBattle], a
	ret
