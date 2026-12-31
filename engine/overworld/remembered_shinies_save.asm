; Saving and loading the remembered overworld shinies (wRememberedShinies, see
; engine/overworld/overworld_mons.asm), in a section of their own so the overworld mon bank keeps its
; room. Reached by farcall from engine/menus/save.asm and the new game's setup.

; The caller is responsible for WRAM bank 1 being current.

SaveRememberedShinies::
	ld a, BANK(sRememberedShiniesMagic)
	ld hl, sRememberedShiniesMagic
	jr _SaveRememberedShinies

SaveBackupRememberedShinies::
	ld a, BANK(sBackupRememberedShiniesMagic)
	ld hl, sBackupRememberedShiniesMagic
_SaveRememberedShinies:
; a = the copy's SRAM bank, hl = its magic
	assert sRememberedShinies - sRememberedShiniesMagic == 2 && \
		sRememberedShiniesChecksum - sRememberedShinies == wRememberedShiniesEnd - wRememberedShinies
	assert sBackupRememberedShinies - sBackupRememberedShiniesMagic == 2 && \
		sBackupRememberedShiniesChecksum - sBackupRememberedShinies == wRememberedShiniesEnd - wRememberedShinies
	call OpenSRAM
	ld a, LOW(REMEMBERED_SHINIES_SAVE_MAGIC)
	ld [hli], a
	ld a, HIGH(REMEMBERED_SHINIES_SAVE_MAGIC)
	ld [hli], a
	ld d, h
	ld e, l
	ld hl, wRememberedShinies
	ld bc, wRememberedShiniesEnd - wRememberedShinies
	rst CopyBytes
	push de
	ld hl, wRememberedShinies
	call RememberedShinies_Checksum
	pop hl
	ld a, e
	ld [hli], a
	ld [hl], d
	jmp CloseSRAM

LoadRememberedShinies::
	ld a, BANK(sRememberedShiniesMagic)
	ld hl, sRememberedShiniesMagic
	jr _LoadRememberedShinies

LoadBackupRememberedShinies::
	ld a, BANK(sBackupRememberedShiniesMagic)
	ld hl, sBackupRememberedShiniesMagic
_LoadRememberedShinies:
; a = the copy's SRAM bank, hl = its magic. A copy without the magic or with a bad checksum (any
; save from before the list existed) loads as nothing remembered. A copy with the old magic loads
; without its swarm shinies, whose swarm ids name other rows now.
	call OpenSRAM
	ld a, [hli]
	ld c, a
	cp LOW(REMEMBERED_SHINIES_SAVE_MAGIC)
	jr z, .magic_high
	cp LOW(OLD_REMEMBERED_SHINIES_SAVE_MAGIC)
	jr nz, .clear
.magic_high
	ld a, [hli]
	cp HIGH(REMEMBERED_SHINIES_SAVE_MAGIC)
	jr nz, .clear
	push bc
	push hl
	call RememberedShinies_Checksum ; hl ends on the checksum
	ld a, [hli]
	cp e
	jr nz, .bad
	ld a, [hl]
	cp d
	jr nz, .bad
	pop hl
	ld de, wRememberedShinies
	ld bc, wRememberedShiniesEnd - wRememberedShinies
	rst CopyBytes
	call CloseSRAM
	pop bc
	ld a, c
	cp LOW(REMEMBERED_SHINIES_SAVE_MAGIC)
	ret z
	farjp ForgetSwarmShinies

.bad
	pop hl
	pop bc
.clear
	call CloseSRAM
	; fallthrough

ClearRememberedShinies::
	ld hl, wRememberedShinies
	ld bc, wRememberedShiniesEnd - wRememberedShinies
	xor a
	rst ByteFill
	ret

RememberedShinies_Checksum:
; in:  hl = a copy of the list
; out: de = the sum of its bytes, hl = just past it
	ld de, 0
	ld b, wRememberedShiniesEnd - wRememberedShinies
.loop
	ld a, [hli]
	add e
	ld e, a
	adc d
	sub e
	ld d, a
	dec b
	jr nz, .loop
	ret
