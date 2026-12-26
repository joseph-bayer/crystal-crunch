ReanchorBGMap_NoOAMUpdate::
	call DelayFrame
	ldh a, [hOAMUpdate]
	push af

	ld a, $1
	ldh [hOAMUpdate], a
	ldh a, [hBGMapMode]
	push af
	xor a
	ldh [hBGMapMode], a

	call .ReanchorBGMap

	pop af
	ldh [hBGMapMode], a
	pop af
	ldh [hOAMUpdate], a

	ld hl, wStateFlags
	bit TEXT_STATE_F, [hl]
	call z, HoldMonObjectFrames
	ld hl, wStateFlags
	set TEXT_STATE_F, [hl]
	ret

.ReanchorBGMap:
	ld hl, rIE
	res B_IE_STAT, [hl]
	xor a
	ldh [hLCDCPointer], a
	ldh [hBGMapMode], a
	ld a, $90
	ldh [hWY], a
	call LoadOverworldTilemapAndAttrmapPals
	ld a, HIGH(vBGMap1)
	call .LoadBGMapAddrIntoHRAM
	call HDMATransferTilemapAndAttrmap_Menu
	farcall LoadOW_BGPal7
	farcall ApplyPals
	ld a, TRUE
	ldh [hCGBPalUpdate], a
	xor a
	ldh [hBGMapMode], a
	ldh [hWY], a
	call HDMATransfer_FillBGMap0WithBlack
	ld a, HIGH(vBGMap0)
	call .LoadBGMapAddrIntoHRAM
	xor a ; LOW(vBGMap0)
	ld [wBGMapAnchor], a
	ld a, HIGH(vBGMap0)
	ld [wBGMapAnchor + 1], a
	xor a
	ldh [hSCX], a
	ldh [hSCY], a
	jmp ApplyBGMapAnchorToObjects

.LoadBGMapAddrIntoHRAM:
	ldh [hBGMapAddress + 1], a
	xor a
	ldh [hBGMapAddress], a
	ret

HoldMonObjectFrames:
; Text is about to open, and the font will load over the walking frames, so an idling Pokemon
; object (the follower, a gym leader's Pokemon) is held on its standing frame until the text
; closes. One showing its second frame used to snap back to the first. Copy that frame over the
; standing one instead, so it holds what it showed; closing the text reloads the sprites.
	ld bc, wObjectStructs
	ld e, 0 ; the object struct index
.loop
	ld hl, OBJECT_SPRITE
	add hl, bc
	ld a, [hl]
	and a
	jr z, .next
	ld hl, OBJECT_ACTION
	add hl, bc
	ld a, [hl]
	cp OBJECT_ACTION_FOLLOWER_IDLE
	jr nz, .next
	ld hl, OBJECT_FACING
	add hl, bc
	bit 0, [hl] ; the second frame
	jr z, .next
	res 0, [hl] ; held on the standing frame, which now shows it
; Restart its idle cycle too: closing the text puts the first frame back, and a step frame left
; on the second would flick back to it for the rest of its count.
	ld hl, OBJECT_STEP_FRAME
	add hl, bc
	ld [hl], 0
	ld hl, OBJECT_FACING
	add hl, bc
	push bc
	push de
	call .CopyFrame
	pop de
	pop bc
.next
	ld hl, OBJECT_LENGTH
	add hl, bc
	ld b, h
	ld c, l
	inc e
	ld a, e
	cp NUM_OBJECT_STRUCTS
	jr nz, .loop
	ret

.CopyFrame:
; in: bc = the object struct, e = its index, [hl] = its facing
; The facing picks four tiles: down at +0, up at +4, left and right (mirrored) at +8.
	ld a, [hl]
	and %1100
	cp OW_RIGHT
	jr nz, .got_facing
	ld a, OW_LEFT
.got_facing
	ld d, a
	ld hl, OBJECT_SPRITE_TILE
	add hl, bc
	ld a, [hl]
	and $7f ; the field also carries the walking frames bit
	add d
; Structs below FIRST_VRAM1_OBJECT_STRUCT keep their walking frames $80 tiles on in bank 0, the
; rest $40 tiles on in bank 1.
	ld d, $80
	ld c, 0
	ld b, a
	ld a, e
	cp FIRST_VRAM1_OBJECT_STRUCT
	jr c, .got_bank
	ld d, $40
	inc c
.got_bank
	ldh a, [rVBK]
	push af
	ld a, c
	ldh [rVBK], a
; de = the walking frame's tiles, hl = the standing frame's
	ld a, b
	call .TileAddress
	push hl
	ld a, b
	add d
	call .TileAddress
	ld d, h
	ld e, l
	pop hl
	ld c, 4 tiles
.copy
	ldh a, [rSTAT]
	and STAT_BUSY
	jr nz, .copy
	ld a, [de] ; still in mode 0 or 1, with time for both
	ld [hli], a
	inc de
	dec c
	jr nz, .copy
	pop af
	ldh [rVBK], a
	ret

.TileAddress:
; hl = vTiles0 + a tiles
	swap a
	ld l, a
	and $f
	add HIGH(vTiles0)
	ld h, a
	ld a, l
	and $f0
	ld l, a
	ret

LoadFonts_NoOAMUpdate::
	ldh a, [hOAMUpdate]
	push af
	ld a, $1
	ldh [hOAMUpdate], a

	call .LoadGFX

	pop af
	ldh [hOAMUpdate], a
	ret

.LoadGFX:
	call LoadFontsExtra
	ld a, $90
	ldh [hWY], a
	call SafeUpdateSprites
	jmp LoadStandardFont

HDMATransfer_FillBGMap0WithBlack:
	ldh a, [rWBK]
	push af
	ld a, BANK(wDecompressScratch)
	ldh [rWBK], a

	ld a, "■"
	ld hl, wDecompressScratch
	ld bc, wScratchAttrmap - wDecompressScratch
	rst ByteFill
	ld a, HIGH(wDecompressScratch)
	ldh [rVDMA_SRC_HIGH], a
	ld a, LOW(wDecompressScratch)
	ldh [rVDMA_SRC_LOW], a
	ld a, HIGH(vBGMap0 - STARTOF(VRAM))
	ldh [rVDMA_DEST_HIGH], a
	ld a, LOW(vBGMap0 - STARTOF(VRAM))
	ldh [rVDMA_DEST_LOW], a
	ld a, $3f
	ldh [hDMATransfer], a
	call DelayFrame

	pop af
	ldh [rWBK], a
	ret
