SelectMenu::
; The Select wheel (SelectWheel): up uses the registered item; left, right and down open the
; Pokégear on its map, radio and phone cards. A slot that can't be used is greyed out.
	ld b, 0
	push bc
	call CheckRegisteredItem
	pop bc
	jr c, .no_item
	set SELECTWHEEL_KEY_ITEM, b
.no_item
	ld a, [wPokegearFlags]
	bit POKEGEAR_OBTAINED_F, a
	jr z, .got_slots
	bit POKEGEAR_MAP_CARD_F, a
	jr z, .no_map
	set SELECTWHEEL_MAP, b
.no_map
	bit POKEGEAR_RADIO_CARD_F, a
	jr z, .no_radio
	set SELECTWHEEL_RADIO, b
.no_radio
	bit POKEGEAR_PHONE_CARD_F, a
	jr z, .got_slots
	set SELECTWHEEL_PHONE, b
.got_slots
	ld a, b
	ld [wSelectWheelSlots], a
	call SelectWheel
	ld a, [wSelectWheelChoice]
	and a
	ret z ; closed
	dec a
	assert SELECTWHEEL_KEY_ITEM == 0
	jr nz, .pokegear
	call CheckRegisteredItem ; wCurItem and the rest, for UseRegisteredItem
	jmp nc, UseRegisteredItem
	ret

.pokegear
	ld c, a
	ld b, 0
	ld hl, .Cards - 1
	add hl, bc
	ld a, [hl]
	ld [wPokegearStartCard], a
	call ReanchorMap ; the font too, which the Pokégear's text uses
	call FadeToMenu
	farcall PokeGear
	ld a, [wDefaultSpawnpoint]
	and a
	jr nz, .fly
	call CloseSubmenu
	jmp CloseText

.fly
; The map card queued a Fly (FlyFunction.FlyScript): leave the menus and run it, as the Start menu
; does.
	call ExitAllMenus
	ld a, HMENURETURN_SCRIPT
	ldh [hMenuReturn], a
	ret

.Cards:
; entries correspond to SELECTWHEEL_* constants after the key item
	db POKEGEARCARD_MAP
	db POKEGEARCARD_RADIO
	db POKEGEARCARD_PHONE
	assert @ - .Cards == NUM_SELECTWHEEL_SLOTS - 1

CheckRegisteredItem:
	ld a, [wWhichRegisteredItem]
	and a
	jr z, .NoRegisteredItem
	and REGISTERED_POCKET
	rlca
	rlca
	ld hl, .Pockets
	jmp JumpTable

.Pockets:
; entries correspond to *_POCKET constants
	dw .CheckItem
	dw .CheckBall
	dw .CheckKeyItem
	dw .CheckTMHM

.CheckItem:
	ld hl, wNumItems
	call .CheckRegisteredNo
	jr c, .NoRegisteredItem
	inc hl
	ld e, a
	ld d, 0
	add hl, de
	add hl, de
	call .IsSameItem
	jr c, .NoRegisteredItem
	and a
	ret

.CheckKeyItem:
	ld a, [wRegisteredItem]
	call GetItemIndexFromID
; wKeyItems holds only the low byte of each index, so an item outside the key item range would
; match a key item by its low byte alone and be used in its place.
	ld a, h
	cp HIGH(FIRST_KEY_ITEM)
	jr nz, .NoRegisteredItem
	ld a, l
	ld hl, wKeyItems
	ld de, 1
	call IsInArray
	jr nc, .NoRegisteredItem
	ld a, [wRegisteredItem]
	ld [wCurItem], a
	and a
	ret

.CheckBall:
	ld hl, wNumBalls
	call .CheckRegisteredNo
	jr nc, .NoRegisteredItem
	inc hl
	ld e, a
	ld d, 0
	add hl, de
	add hl, de
	call .IsSameItem
	jr c, .NoRegisteredItem
	ret

.CheckTMHM:
; fallthrough
.NoRegisteredItem:
	xor a
	ld [wWhichRegisteredItem], a
	ld [wRegisteredItem], a
	scf
	ret

.CheckRegisteredNo:
	ld a, [wWhichRegisteredItem]
	and REGISTERED_NUMBER
	dec a
	cp [hl]
	jr nc, .NotEnoughItems
	ld [wCurItemQuantity], a
	and a
	ret

.NotEnoughItems:
	scf
	ret

.IsSameItem:
	ld a, [wRegisteredItem]
	cp [hl]
	jr nz, .NotSameItem
	ld [wCurItem], a
	and a
	ret

.NotSameItem:
	scf
	ret

UseRegisteredItem:
	farcall CheckItemMenu
	ld a, [wItemAttributeValue]
	ld hl, .SwitchTo
	jmp JumpTable

.SwitchTo:
; entries correspond to ITEMMENU_* constants
	dw .CantUse
	dw .NoFunction
	dw .NoFunction
	dw .NoFunction
	dw .Current
	dw .Party
	dw .Overworld

.NoFunction:
	call OpenText
	farcall CantUseItem
	call CloseText
	and a
	ret

.Current:
	call OpenText
	call DoItemEffect
	call CloseText
	and a
	ret

.Party:
	call ReanchorMap
	call FadeToMenu
	call DoItemEffect
	call CloseSubmenu
	call CloseText
	and a
	ret

.Overworld:
	call ReanchorMap
	ld a, 1
	ld [wUsingItemWithSelect], a
	call DoItemEffect
	xor a
	ld [wUsingItemWithSelect], a
	ld a, [wItemEffectSucceeded]
	dec a
	jr nz, ._cantuse
	scf
	ld a, HMENURETURN_SCRIPT
	ldh [hMenuReturn], a
	ret

.CantUse:
	call ReanchorMap

._cantuse
	farcall CantUseItem
	call CloseText
	and a
	ret
