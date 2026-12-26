; The Berries pocket: a count for each berry and apricorn (wBerryCounts) rather than a list of
; slots, so it's always in BerryPocketItems' order. The item code reaches it through the BERRIES
; item type (engine/items/items.asm), and the bag shows it from a list BuildBerriesList makes from
; the counts. WRAM bank: wBerryCounts' (bank 1), the same as wItems'.

MACRO berry_pocket_item
	assert HIGH(\1) == 0, "the Berries pocket keeps only an index's low byte"
	db LOW(\1)
ENDM

BerryPocketItems:
; entries correspond to wBerryCounts
	table_width 1
	; the berries, in item order
	berry_pocket_item PSNCUREBERRY
	berry_pocket_item PRZCUREBERRY
	berry_pocket_item BURNT_BERRY
	berry_pocket_item ICE_BERRY
	berry_pocket_item BITTER_BERRY
	berry_pocket_item MINT_BERRY
	berry_pocket_item MIRACLEBERRY
	berry_pocket_item MYSTERYBERRY
	berry_pocket_item BERRY
	berry_pocket_item GOLD_BERRY
	; the apricorns, in Kurt's order
	berry_pocket_item RED_APRICORN
	berry_pocket_item BLU_APRICORN
	berry_pocket_item YLW_APRICORN
	berry_pocket_item GRN_APRICORN
	berry_pocket_item WHT_APRICORN
	berry_pocket_item BLK_APRICORN
	berry_pocket_item PNK_APRICORN
	assert_table_length NUM_BERRY_POCKET
	db -1 ; end

FindBerryCount:
; in:  a = the low byte of an item index whose high byte is 0
; out: hl = its count in wBerryCounts and carry, or nc if the pocket doesn't hold it
	push bc
	push de
	ld hl, BerryPocketItems
	ld de, 1
	call IsInArray
	jr nc, .done
	ld c, b
	ld b, 0
	ld hl, wBerryCounts
	add hl, bc
	scf
.done
	pop de
	pop bc
	ret

FindCurItemBerryCount:
; out: hl = the count of item [wCurItem] in wBerryCounts and carry, or nc if it isn't a berry
; or apricorn
	ld a, [wCurItem]
	call GetItemIndexFromID
	ld a, h
	and a
	ret nz ; nc
	ld a, l
	jr FindBerryCount

ReceiveBerry::
; Adds [wItemQuantityChange] of item [wCurItem] to its count. Carry if it fit; a count never goes
; past MAX_BERRY_COUNT, and nothing is added if it would.
	call FindCurItemBerryCount
	jr nc, .fail
	ld a, [wItemQuantityChange]
	add [hl]
	jr c, .fail
	cp MAX_BERRY_COUNT + 1
	jr nc, .fail
	ld [hl], a
	scf
	ret

.fail
	and a
	ret

TossBerry::
; Takes [wItemQuantityChange] of item [wCurItem] from its count, leaving what's left in
; wItemQuantity. Carry if there were that many.
	call FindCurItemBerryCount
	jr nc, .fail
	ld a, [wItemQuantityChange]
	ld b, a
	ld a, [hl]
	sub b
	jr c, .fail
	ld [hl], a
	ld [wItemQuantity], a
	scf
	ret

.fail
	and a
	ret

CheckBerry::
; Carry if the player has any of item [wCurItem].
	call GetBerryCount
	and a
	ret z
	scf
	ret

GetBerryCount::
; out: a = how many of item [wCurItem] the Berries pocket holds (0 for an item it can't hold)
	push hl
	call FindCurItemBerryCount
	jr nc, .none
	ld a, [hl]
	pop hl
	ret

.none
	xor a
	pop hl
	ret

GetBerryCountFromLowIndex::
; in:  a = the low byte of a berry's or apricorn's index, as the Berries pocket's list holds it
; out: a = how many the player has
	push hl
	call FindBerryCount
	jr nc, .none
	ld a, [hl]
	pop hl
	ret

.none
	xor a
	pop hl
	ret

BuildBerriesList::
; Fills wNumBerries and wBerries with the low byte of the index of every berry and apricorn the
; player has, in wBerryCounts' order, for the bag's menu. It shares its RAM with the key items
; list: the bag calls RefreshKeyItemsList once the menu returns.
	push hl
	push de
	push bc
	ld hl, wBerryCounts
	ld de, wBerries
	ld bc, BerryPocketItems
.loop
	ld a, [bc]
	cp -1
	jr z, .done
	ld a, [hli]
	and a
	jr z, .next
	ld a, [bc]
	ld [de], a
	inc de
.next
	inc bc
	jr .loop

.done
	ld [de], a ; -1
	ld a, e
	sub LOW(wBerries)
	ld [wNumBerries], a
	pop bc
	pop de
	pop hl
	ret

ClearBerryPocket::
; a new game: nothing in the pocket
	ld hl, wBerryCounts
	ld bc, wBerriesPocketScrollPosition + 1 - wBerryCounts
	xor a
	rst ByteFill
	ret

; Saving and loading the counts, beside the player data (engine/menus/save.asm).

SaveBerryPocket::
	ld a, BANK(sBerryPocketMagic)
	ld hl, sBerryPocketMagic
	jr _SaveBerryPocket

SaveBackupBerryPocket::
	ld a, BANK(sBackupBerryPocketMagic)
	ld hl, sBackupBerryPocketMagic
_SaveBerryPocket:
; a = the copy's SRAM bank, hl = its magic
	assert sBerryCounts - sBerryPocketMagic == 2 && \
		sBerryPocketChecksum - sBerryCounts == wBerryCountsEnd - wBerryCounts
	assert sBackupBerryCounts - sBackupBerryPocketMagic == 2 && \
		sBackupBerryPocketChecksum - sBackupBerryCounts == wBerryCountsEnd - wBerryCounts
	call OpenSRAM
	ldh a, [rWBK]
	push af
	ld a, BANK(wBerryCounts)
	ldh [rWBK], a
	ld a, LOW(BERRY_POCKET_SAVE_MAGIC)
	ld [hli], a
	ld a, HIGH(BERRY_POCKET_SAVE_MAGIC)
	ld [hli], a
	ld d, h
	ld e, l
	ld hl, wBerryCounts
	ld bc, wBerryCountsEnd - wBerryCounts
	rst CopyBytes
	push de
	ld hl, wBerryCounts
	call BerryPocket_Checksum
	pop hl
	ld a, e
	ld [hli], a
	ld [hl], d
	pop af
	ldh [rWBK], a
	jmp CloseSRAM

LoadBerryPocket::
	ld a, BANK(sBerryPocketMagic)
	ld hl, sBerryPocketMagic
	jr _LoadBerryPocket

LoadBackupBerryPocket::
	ld a, BANK(sBackupBerryPocketMagic)
	ld hl, sBackupBerryPocketMagic
_LoadBerryPocket:
; a = the copy's SRAM bank, hl = its magic. A copy without the magic or with a bad checksum is a
; save from before the Berries pocket: its bag's berries and apricorns come across from wItems,
; which the caller has just loaded.
	call OpenSRAM
	ldh a, [rWBK]
	push af
	ld a, BANK(wBerryCounts)
	ldh [rWBK], a
	ld a, [hli]
	cp LOW(BERRY_POCKET_SAVE_MAGIC)
	jr nz, .old_save
	ld a, [hli]
	cp HIGH(BERRY_POCKET_SAVE_MAGIC)
	jr nz, .old_save
	push hl
	call BerryPocket_Checksum ; hl ends on the checksum
	ld a, [hli]
	cp e
	jr nz, .bad
	ld a, [hl]
	cp d
	jr nz, .bad
	pop hl
	ld de, wBerryCounts
	ld bc, wBerryCountsEnd - wBerryCounts
	rst CopyBytes
	call CloseSRAM
	jr .done

.bad
	pop hl
.old_save
	call CloseSRAM
	call ClearBerryPocket
	call MoveBagBerriesToPocket
.done
	pop af
	ldh [rWBK], a
	ret

MoveBagBerriesToPocket:
; An older save's berries and apricorns in the Items pocket go into their counts, each count
; stopping at MAX_BERRY_COUNT (the rest is lost), and the Items pocket closes up behind them.
; Those in the PC or held by a Pokémon stay as they are, and come to the pocket when they come
; back to the bag.
	ld hl, wItems ; read
	ld de, wItems ; written
	ld c, 0 ; stacks kept
.loop
	ld a, [hl]
	cp -1
	jr z, .done
	and a
	jr nz, .keep ; every berry's and apricorn's index has a high byte of 0
	inc hl
	ld a, [hld]
	push hl
	call FindBerryCount
	ld b, h
	ld a, l
	pop hl
	jr nc, .keep
	push de
	ld d, b
	ld e, a ; the count
	inc hl
	inc hl
	ld a, [de]
	add [hl]
	cp MAX_BERRY_COUNT + 1
	jr c, .got_count
	ld a, MAX_BERRY_COUNT
.got_count
	ld [de], a
	inc hl
	pop de
	jr .loop

.keep
	ld a, [hli]
	ld [de], a
	inc de
	ld a, [hli]
	ld [de], a
	inc de
	ld a, [hli]
	ld [de], a
	inc de
	inc c
	jr .loop

.done
	ld [de], a ; -1
	ld a, c
	ld [wNumItems], a
	ret

BerryPocket_Checksum:
; in: hl = a copy of the counts
; out: de = the sum of its bytes, hl = just past it
	ld de, 0
	ld bc, wBerryCountsEnd - wBerryCounts
.loop
	ld a, [hli]
	add e
	ld e, a
	adc d
	sub e
	ld d, a
	dec bc
	ld a, b
	or c
	jr nz, .loop
	ret

CheckMysteryGiftBerriesFull::
; Carry if any berry an NPC's Mystery Gift can send is at MAX_BERRY_COUNT, so it wouldn't fit.
	ld hl, MysteryGiftItems
.loop
	push hl
	ld a, BANK(MysteryGiftItems)
	call GetFarWord
	ld a, h
	and a
	jr nz, .next
	ld a, l
	call FindBerryCount
	jr nc, .next
	ld a, [hl]
	cp MAX_BERRY_COUNT
	jr nc, .full
.next
	pop hl
	inc hl
	inc hl
	ld a, l
	cp LOW(MysteryGiftItems.End)
	jr nz, .loop
	ld a, h
	cp HIGH(MysteryGiftItems.End)
	jr nz, .loop
	and a
	ret

.full
	pop hl
	scf
	ret
