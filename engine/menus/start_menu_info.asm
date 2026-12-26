; The Start menu's info box (the START INFO option): a text box in the bottom left with where the
; player is, any swarm on this map and the money, each a line in the small font. The letters go into the map name sign's tiles in VRAM bank 1, which
; nothing else uses while the menu is up: opening it puts the sign away.

DEF START_INFO_LINE_LETTERS EQU 16 ; two to a tile, across the box's 8
DEF START_INFO_BOX_WIDTH EQU START_INFO_LINE_LETTERS / 2

; Scratch, free while the Start menu is drawn
DEF wStartInfoDrawing   EQUS "wStringBuffer5 + 0" ; 0 while counting the lines, then nonzero
DEF wStartInfoLines     EQUS "wStringBuffer5 + 1" ; the lines placed so far
DEF wStartInfoNextTile  EQUS "wStringBuffer5 + 2" ; the next free tile of the sign's
DEF wStartInfoTop       EQUS "wStringBuffer5 + 3" ; the box's top row
DEF wStartInfoLine      EQUS "wStringBuffer4" ; the line being placed
DEF wStartInfoSwarmName EQUS "wStringBuffer3" ; the first swarm's name, as the small font shows it

StartMenu_DrawInfo::
; Count the lines, draw the box as tall as they need against the bottom of the screen, then place
; them in it.
	xor a
	ld [wStartInfoDrawing], a
	call .Lines
	ld a, [wStartInfoLines]
	ld b, a
	cpl
	add SCREEN_HEIGHT - 2 + 1 ; less the border's two rows
	ld [wStartInfoTop], a
	push bc
	call .RowStart
	pop bc
	ld c, START_INFO_BOX_WIDTH
	call Textbox
	ld a, TRUE
	ld [wStartInfoDrawing], a
	; fallthrough

.Lines:
	xor a
	ld [wStartInfoLines], a
	ld a, MAP_NAME_SIGN_FIRST_TILE
	ld [wStartInfoNextTile], a
	call .Place
	call .Swarms
	; fallthrough

.Money:
	ld hl, wStartInfoLine
	ld de, wMoney
	lb bc, PRINTNUM_MONEY | PRINTNUM_LEFTALIGN | 3, 6
	call PrintNum
	ld [hl], "@"
	jr .Place_Line

.Place:
; The landmark's name, on one line if it fits (the break a space), else broken where it breaks.
	ld a, [wMapGroup]
	ld b, a
	ld a, [wMapNumber]
	ld c, a
	; The Mystery Islands are LANDMARK_SPECIAL only to keep their names off the arrival banner: here
	; they're MYSTERY ISLAND
	ld a, b
	cp GROUP_APRICORN_FOREST_OUTSIDE ; the Mystery Islands' group
	jr nz, .not_island
	ld hl, .MysteryIslandName
	ld de, wStringBuffer1
	ld bc, .MysteryIslandNameEnd - .MysteryIslandName
	rst CopyBytes
	jr .got_name

.not_island
	; a hidden landmark names itself, as its sign does; a LANDMARK_SPECIAL map is the backup's place
	call GetWorldMapLocation
	cp HIDDEN_LANDMARK
	call c, GetWorldMapLocationOrBackup
	ld e, a
	farcall GetLandmarkName
.got_name
	ld hl, wStringBuffer1
	ld c, 0
.count
	ld a, [hli]
	cp "@"
	jr z, .counted
	inc c ; the break too, as the space it becomes
	jr .count

.counted
	ld a, c
	cp START_INFO_LINE_LETTERS + 1
	ld hl, wStringBuffer1
	ld b, TRUE ; the break a space
	jr c, .CopyAndPlace
	ld b, FALSE
	call .CopyLine
	cp "<BSP>"
	jr nz, .Place_Line
	push hl
	call .Place_Line
	pop hl
	ld b, FALSE
.CopyAndPlace:
	call .CopyLine
.Place_Line:
	jmp .PlaceLine

.MysteryIslandName:
	db "MYSTERY<BSP>ISLAND@"
.MysteryIslandNameEnd:

.Swarms:
; Each swarm on this map, unless it would read the same as the one before (the small font has no
; ♂ or ♀, so Route 2's two Nidoran look alike).
	ld a, "@"
	ld [wStartInfoSwarmName], a
	xor a
.swarm
	push af
	ld hl, wMapGroup
	ld d, [hl]
	ld hl, wMapNumber
	ld e, [hl]
	farcall GetActiveSwarmSpeciesOnMap
	call c, .Swarm
	pop af
	inc a
	cp MAX_ACTIVE_SWARMS
	jr c, .swarm
	ret

.Swarm:
; in: hl = the species index
	call GetPokemonIDFromIndex
	ld [wNamedObjectIndex], a
	call GetPokemonName
	ld hl, wStringBuffer1
	ld b, FALSE
	call .CopyLine
	; less any spaces at its end, where a ♂ or ♀ was
.trim
	dec de
	ld a, [de]
	cp " "
	jr nz, .trimmed
	ld a, "@"
	ld [de], a
	jr .trim

.trimmed
	ld hl, wStartInfoLine
	ld de, wStartInfoSwarmName
.compare
	ld a, [de]
	cp [hl]
	jr nz, .new_name
	inc de
	inc hl
	cp "@"
	jr nz, .compare
	ret ; the same as the last one

.new_name
	ld hl, wStartInfoLine
	ld de, wStartInfoSwarmName
	ld bc, STRING_BUFFER_LENGTH
	call CopyBytes
	; the name's length
	ld hl, wStartInfoLine
	ld c, 0
.name_length
	ld a, [hli]
	cp "@"
	jr z, .got_name_length
	inc c
	jr .name_length

.got_name_length
	dec hl ; at its "@"
	ld a, c
	add .SwarmStringEnd - .SwarmString - 1 ; and " SWARM!"
	cp START_INFO_LINE_LETTERS + 1
	jr c, .append
	; too long: the name, then SWARM! on the next line
	call .PlaceLine
	ld hl, wStartInfoLine
	ld de, .SwarmString + 1 ; past its space
	jr .copy_swarm

.append
	ld de, .SwarmString
.copy_swarm
	ld a, [de]
	inc de
	ld [hli], a
	cp "@"
	jr nz, .copy_swarm
	jr .PlaceLine

.SwarmString:
	db " SWARM!@"
.SwarmStringEnd:

.CopyLine:
; Copy from hl to wStartInfoLine up to "@", or the break (<BSP>) unless b is TRUE, when the break
; becomes a space; anything the small font hasn't becomes a space too.
; out: a = what it stopped at ("@" or <BSP>), hl = past it
	ld de, wStartInfoLine
.copy
	ld a, [hli]
	cp "@"
	jr z, .copied
	cp "<BSP>"
	jr nz, .letter
	dec b
	inc b
	jr z, .copied
	ld a, " "
.letter
	call .SmallFontChar
	ld [de], a
	inc de
	jr .copy

.copied
	push af
	ld a, "@"
	ld [de], a
	pop af
	ret

.SmallFontChar:
; a, or a space if the small font hasn't it (SmallFont_Glyph)
	cp " "
	ret z
	cp "-"
	ret z
	cp "!"
	ret z
	cp "?"
	ret z
	cp "'"
	ret z
	cp "."
	ret z
	cp "¥"
	ret z
	cp "0" ; the digits come last
	ret nc
	cp "A"
	jr c, .space
	cp "Z" + 1
	ret c
.space
	ld a, " "
	ret

.PlaceLine:
; wStartInfoLine on the box's next line, in the sign's next tiles, or nowhere if they've run out.
; While counting, only the counts change.
	ld hl, wStartInfoLine
	ld c, 0
.length
	ld a, [hli]
	cp "@"
	jr z, .got_length
	inc c
	jr .length

.got_length
	ld a, c
	inc a
	srl a ; two letters to a tile
	ret z ; nothing on it
	ld c, a
	ld a, [wStartInfoNextTile]
	add c
	jr nc, .room
	and a
	ret nz ; past the sign's last tile, $ff
.room
	ld a, [wStartInfoDrawing]
	and a
	call nz, .DrawLine
	ld hl, wStartInfoLines
	inc [hl]
	ld a, [wStartInfoNextTile]
	add c
	ld [wStartInfoNextTile], a
	ret

.DrawLine:
; c = the line's tiles. Preserves c.
	push bc
	ld a, [wStartInfoTop]
	inc a ; under the border
	ld hl, wStartInfoLines
	add [hl]
	call .RowStart
	inc hl ; right of the border
	pop bc
	push bc
	ld a, [wStartInfoNextTile]
	ld b, c
	ld de, wAttrmap - wTilemap
.cell
	ld [hl], a
	push hl
	add hl, de
	ld [hl], PAL_BG_TEXT | BG_BANK1
	pop hl
	inc hl
	inc a
	dec b
	jr nz, .cell
	; the letters into those tiles
	ld a, c
	ld [wSmallFontLineTiles], a
	; hl = vTiles3 + the tile's 16 bytes
	assert LOW(vTiles3) == 0
	ld a, [wStartInfoNextTile]
	swap a
	ld l, a
	and $0f
	add HIGH(vTiles3)
	ld h, a
	ld a, l
	and $f0
	ld l, a
	ldh a, [hBGMapMode]
	push af
	xor a ; with VRAM bank 1 selected, the BG map refresh would write its tiles into the attributes
	ldh [hBGMapMode], a
	ld a, BANK(vTiles3)
	ldh [rVBK], a
	ld de, wStartInfoLine
	lb bc, 1, 0 ; one line, black on white
	farcall SmallFont_DrawLinesOfWidth
	xor a
	ldh [rVBK], a
	pop af
	ldh [hBGMapMode], a
	pop bc
	ret

.RowStart:
; in: a = a row of the screen. out: hl = its start in wTilemap
	ld hl, wTilemap
	ld bc, SCREEN_WIDTH
	jmp AddNTimes
