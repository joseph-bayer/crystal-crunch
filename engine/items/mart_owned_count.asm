MartBuyUpdateItemDescription:
; The buy menu's cursor hook: the item's description, and in a box beside the money, how many of
; it the player has.
	farcall UpdateItemDescription
	hlcoord 0, 0
	lb bc, 1, 9
	call Textbox
	ld a, [wMenuSelection]
	cp -1
	ret z
	ld [wCurItem], a
	call CountOwnedItem
; PrintNum wants the count high byte first, and its scratch space overlaps the math registers,
; so the count waits on the stack.
	ld a, h
	ld h, l
	ld l, a
	push hl
	hlcoord 1, 1
	ld de, .BagString
	rst PlaceString
	ld hl, sp + 0
	ld d, h
	ld e, l
	hlcoord 5, 1
	lb bc, PRINTNUM_LEFTALIGN | 2, 4
	call PrintNum
	pop hl
	ret

.BagString:
	db "BAG×@"

CountOwnedItem:
; out: hl = how many of item [wCurItem] the player has: every stack in the ITEMS or BALL pocket,
; a TM's count, a berry's or apricorn's count, or 1 for a key item they have
	farcall CheckItemPocket
	ld a, [wItemAttributeValue]
	cp ITEM
	ld hl, wItems
	jr z, .stacks
	cp BALL
	jr z, .balls
	cp TM_HM
	jr z, .tm_hm
	cp BERRIES
	jr z, .berries
	; KEY_ITEM
	ld hl, wNumItems
	call CheckItem
	sbc a
	and 1
	jr .one_byte

.berries
	call GetBerryCount
	jr .one_byte

.tm_hm
	ld a, [wCurItem]
	ld c, a
	farcall GetTMHMNumber
	ld b, 0
	ld hl, wTMsHMs - 1
	add hl, bc
	ld a, [hl]
.one_byte
	ld l, a
	ld h, 0
	ret

.balls
; Balls keep only their index's low byte, two bytes a stack.
	ld a, [wCurItem]
	call GetItemIndexFromID
	ld c, l
	ld hl, wBalls
	ld de, 0
.ball_loop
	ld a, [hli]
	cp -1
	jr z, .got_sum
	cp c
	ld a, [hli]
	call z, .AddAToDE
	jr .ball_loop

.stacks
; Items keep their whole index, three bytes a stack.
	ld a, [wCurItem]
	push hl
	call GetItemIndexFromID
	ld b, h
	ld c, l
	pop hl
	ld de, 0
.item_loop
	ld a, [hli]
	cp -1
	jr z, .got_sum
	cp b
	jr nz, .skip_two
	ld a, [hli]
	cp c
	ld a, [hli]
	call z, .AddAToDE
	jr .item_loop

.skip_two
	inc hl
	inc hl
	jr .item_loop

.got_sum
	ld h, d
	ld l, e
	ret

.AddAToDE:
	add e
	ld e, a
	ret nc
	inc d
	ret
