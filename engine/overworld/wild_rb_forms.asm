; The 1/32 chance a wild mon comes out in its species' Red/Blue or beta form (WILD_RB_FORM_NUMERATOR),
; for grass, water, fishing, headbutt and rock smash battles (LoadEnemyMon) and for wandering mon
; (RollOverworldMons). Scripted encounters and Hidden Grove don't roll it.

RollWildRBForm::
; A species swarming this map never rolls it: its swarm's odds stand instead, in the swarm's slots
; and its ordinary ones.
; in: hl = the species index
; out: carry and a = the RB/beta form if it comes out in it, else no carry
; Preserves bc, de and hl.
	push hl
	push bc
	push hl
	call GetPokemonIDFromIndex
	farcall GetRBForm
	pop hl
	jr nc, .done ; no such form
	ld b, a
	call Random
	cp WILD_RB_FORM_NUMERATOR
	jr nc, .no
	call IsSpeciesSwarmingHere
	ccf
	ld a, b
	jr .done

.no
	and a
.done
	pop bc
	pop hl
	ret

IsSpeciesSwarmingHere:
; in: hl = a species index
; out: carry if a swarm running on this map, either terrain, is of that species
; Preserves bc, de and hl.
	push de
	push bc
	push hl
	ld d, h
	ld e, l
	ld hl, wActiveSwarms
	ld c, MAX_ACTIVE_SWARMS
.loop
	ld a, [hli]
	and a
	jr z, .next ; an empty slot
	push hl
	push bc
	dec a ; the ids are 1-based
	ld hl, SwarmTable
	ld bc, SWARM_ENTRY_LENGTH
	rst AddNTimes
	pop bc
	call .FarByte
	cp e
	jr nz, .no_match
	call .FarByte
	cp d
	jr nz, .no_match
	inc hl ; past the form, to the map
	call .FarByte
	ld b, a
	ld a, [wMapGroup]
	cp b
	jr nz, .no_match
	call .FarByte
	ld b, a
	ld a, [wMapNumber]
	cp b
	jr nz, .no_match
	pop hl
	scf
	jr .done

.no_match
	pop hl
.next
	dec c
	jr nz, .loop
	and a
.done
	pop hl
	pop bc
	pop de
	ret

.FarByte:
; a = the byte at hl in SwarmTable's bank, and hl moves past it
	ld a, BANK(SwarmTable)
	call GetFarByte
	inc hl
	ret

OverworldMonRollRBForm::
; A route's row that names no form may come out in its species' RB/beta form. A row that names one
; keeps it. Works on wOverworldMonRollBuffer. Preserves bc and de.
	ld a, [wOverworldMonRollBuffer + OW_MON_FORM]
	and FORM_MASK
	ret nz
	call RolledOverworldMonSpecies
	call RollWildRBForm
	ret nc
	ld hl, wOverworldMonRollBuffer + OW_MON_FORM
	or [hl] ; any shiny bit the row carries stays
	ld [hl], a
	; fallthrough

OverworldMonMarkRBRolled::
; Note in the rolled encounter's perks that its RB/beta form came from the roll, so it can turn
; plain if its colors find no room (OverworldMonFitRBForm). Preserves af, bc and de.
	ld hl, wOverworldMonRollBuffer + OW_MON_PERKS
	set OW_PERK_RB_ROLLED_F, [hl]
	ret

RolledOverworldMonSpecies:
; hl = the rolled encounter's species index
	ld hl, wOverworldMonRollBuffer + OW_MON_SPECIES
	ld a, [hli]
	ld h, [hl]
	ld l, a
	ret

OverworldMonRestoreRBForm::
; A remembered shiny that had rolled its RB/beta form gets it back. Preserves bc and de.
	call RolledOverworldMonSpecies
	call GetPokemonIDFromIndex
	farcall GetRBForm
	ret nc
	ld [wOverworldMonRollBuffer + OW_MON_FORM], a
	jr OverworldMonMarkRBRolled

OverworldMonMarkPopulationRBForm::
; A remembered population member whose form is its species' RB/beta form follows the same color
; rule as one that has just rolled it. Preserves bc and de.
	ld a, [wOverworldMonRollBuffer + OW_MON_FORM]
	and FORM_MASK
	ret z
	push de
	ld d, a
	call RolledOverworldMonSpecies
	call GetPokemonIDFromIndex
	farcall GetRBForm
	jr nc, .done
	cp d
	call z, OverworldMonMarkRBRolled
.done
	pop de
	ret

OverworldMonFitRBForm::
; A wanderer that rolled its RB/beta form turns plain if this map has no room left for its colors,
; rather than be drawn red. GetOverworldMonSlot calls this before the wanderer's graphics and its
; colors are fetched, so both, and the battle, see the form it ends up with.
; in: hl = its encounter's form byte, bc = its species index
; out: d = its form byte. Preserves bc and hl.
	push hl
	ld de, OW_MON_PERKS - OW_MON_FORM
	add hl, de
	bit OW_PERK_RB_ROLLED_F, [hl]
	pop hl
	ld d, [hl]
	ret z
	push bc
	push hl
	ld h, b
	ld l, c
	call GetPokemonIDFromIndex
	pop bc ; bc = the form byte
	push bc
	farcall GetArrangedOverworldMonColors ; bc = the light color, de = the dark one
	farcall CanClaimOverworldMonPalette
	pop hl ; the form byte
	jr nc, .fits
	ld a, [hl]
	and ~FORM_MASK ; the shiny bits stay
	ld [hl], a
	push hl
	ld de, OW_MON_PERKS - OW_MON_FORM
	add hl, de
	res OW_PERK_RB_ROLLED_F, [hl]
	pop hl
.fits
	ld d, [hl]
	pop bc
	ret
