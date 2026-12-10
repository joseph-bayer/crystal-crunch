BlankScreen:
	call DisableSpriteUpdates
	xor a
	ldh [hBGMapMode], a
	call ClearBGPalettes
	call ClearSprites
	hlcoord 0, 0
	ld bc, wTilemapEnd - wTilemap
	ld a, " "
	rst ByteFill
	hlcoord 0, 0, wAttrmap
	ld bc, wAttrmapEnd - wAttrmap
	ld a, $7
	rst ByteFill
	call WaitBGMap2
	jmp SetDefaultBGPAndOBP

SpawnPlayer:
	ld a, -1
	ld [wObjectFollow_Leader], a
	ld [wObjectFollow_Follower], a
	ld a, PLAYER
	ld hl, PlayerObjectTemplate
	call CopyPlayerObjectTemplate

	call CheckFollowerLoaded
	call nc, SpawnFollowerMapObject

	ld b, PLAYER_OBJECT
	call PlayerSpawn_ConvertCoords
	ld a, PLAYER_OBJECT
	call GetMapObject
	ld hl, MAPOBJECT_PALETTE
	add hl, bc
	call GetPlayerOWPal
	assert PAL_NPC_RED == PAL_OW_RED + 1
	inc a
	ld [hl], a
	ld hl, MAPOBJECT_TYPE
	add hl, bc
	ld [hl], OBJECTTYPE_SCRIPT
	ld a, PLAYER_OBJECT
	ldh [hMapObjectIndex], a
	ld bc, wMapObjects
	ld a, PLAYER_OBJECT
	ldh [hObjectStructIndex], a
	ld de, wObjectStructs
	call CopyMapObjectToObjectStruct
	ld a, PLAYER
	ld [wCenteredObject], a
	ret

PlayerObjectTemplate:
; A dummy map object used to initialize the player object.
	object_event -4, -4, SPRITE_CHRIS, SPRITEMOVEDATA_PLAYER, 15, 15, -1, -1, 0, OBJECTTYPE_SCRIPT, 0, 0, -1

FollowObjTemplate:
;_NUM_OBJECT_EVENTS = 0
; Must be SPRITEMOVEDATA_FOLLOWEROBJ: `step_end` ends every applymovement by calling
; RestoreDefaultMovement, which reads the movement type back out of the map object. With
; FOLLOWNOTEXACT here the follower silently lost its ledge-hop/slide state machine after any
; scripted movement, until the next map load ran RefreshFollowingCoords.
	object_event -4, -4, SPRITE_FOLLOWER, SPRITEMOVEDATA_FOLLOWEROBJ, 15, 15, -1, -1, 0, OBJECTTYPE_SCRIPT, 0, _FollowerScript, -1

PUSHS
SECTION "Follower Script Home", ROM0
_FollowerScript:
	farjump FollowerScript
POPS

CheckFollowerLoaded:
; Carry means leave the follower object unspawned. Upstream stubs this out so the follower always
; spawns, because there the follower is whatever is in party slot 1; here the choice is the
; player's, and "nobody" is one of the answers.
	farcall GetFollowerMon
	and a
	ret nz ; somebody follows, so spawn as usual

; Map loading clears object structs 2 and up and only resets the follower map object's struct id,
; so without this the last follower is still sitting in wObject1Struct for
; InitializeVisibleSprites to pick straight back up.
	call DespawnFollowerObject
	scf
	ret

SpawnFollowerMapObject:
; Only the map object. InitializeVisibleSprites turns it into wObject1Struct a moment later.
	ld a, FOLLOWER
	ld hl, FollowObjTemplate
	call CopyPlayerObjectTemplate
	ld b, FOLLOWER
	call PlayerSpawn_ConvertCoords
	xor a
	ld [wFollowerNextMovement], a
	ret

SpawnFollowerObject::
; The whole object, for a follower chosen with SELECT while the overworld is already up: no
; InitializeVisibleSprites pass is coming, so build the object struct here too.
; The flags go first. Whatever hid the previous follower -- a warp, a poke ball, an NPC walking
; through it -- has nothing to do with the mon just picked, and CopyMapObjectToObjectStruct folds
; FOLLOWER_INVISIBLE straight into the new object's own flags.
	ld hl, wFollowerFlags
	ld a, [hl]
	ld [hl], 0
	push af
	call SpawnFollowerMapObject
	pop af
	bit FOLLOWER_BESIDE_F, a
	jr z, .placed
; A new game's injected starter, the first follower spawned: to the player's left, not on them
	ld b, FOLLOWER
	call GetObjectCoord
	dec b
	ld a, FOLLOWER
	call MoveToCoord
; kept set so the map setup's PlaceFollowerAfterWarp leaves it there, and clears it
	ld hl, wFollowerFlags
	set FOLLOWER_BESIDE_F, [hl]
.placed
	ld a, FOLLOWER
	ldh [hMapObjectIndex], a
; A map loaded with nobody to follow (a fainted follower, say) masks the follower's map object,
; and CopyObjectStruct builds nothing for a masked one: a follower healed on that map never came out
	call UnmaskObject
	ld bc, wMap1Object
	call CopyObjectStruct
; picked while riding: it waits in its ball until getting off
	ld a, [wPlayerState]
	cp PLAYER_BIKE
	jr z, .riding
	cp PLAYER_MOPED
	ret nz
.riding
	farjp HideFollowerForRide

PlaceFollowerAt::
; Stands the follower's object on map tile b, c, out of its ball and in sight, standing. The object
; struct must exist; it keeps its facing.
	push bc
	ld a, FOLLOWER
	call MoveToCoord
	pop bc
	ld de, wObject1Struct
	ld a, b
	call CopyTempObjectToObjectStruct.InitXCoord
	ld a, c
	call CopyTempObjectToObjectStruct.InitYCoord
	ld a, b
	ld [wObject1LastMapX], a
	ld d, a
	ld a, c
	ld [wObject1LastMapY], a
	ld e, a
	call GetCoordTileCollision
	ld [wObject1TileCollision], a
	ld [wObject1LastTile], a
	ld a, STANDING
	ld [wObject1Walking], a
	xor a
	ld [wObject1SpriteXOffset], a
	ld [wObject1SpriteYOffset], a
	ld hl, wObject1Flags
	res INVISIBLE_F, [hl]
	ld hl, wFollowerFlags
	res FOLLOWER_INVISIBLE_F, [hl]
	res FOLLOWER_INVISIBLE_ONE_STEP_F, [hl]
	res FOLLOWER_IN_POKEBALL_F, [hl]
	res FOLLOWER_ENTERING_BALL_F, [hl]
	res FOLLOWER_EXITING_BALL_F, [hl]
	ret

DespawnFollowerObject::
; Leaves exactly what SpawnPlayer's own .skip_follower path leaves behind: no object struct, and
; a follower map object with no sprite, which is what InitializeVisibleSprites reads as
; "nothing here".
	ld bc, wObject1Struct
	call DoesObjectHaveASprite
	jr z, .no_struct
	farcall DeleteMapObject ; zeroes the struct and hands the OBJ palette back
.no_struct
	xor a
	ld [wMap1ObjectSprite], a
	ld a, -1
	ld [wMap1ObjectStructID], a
	ret

CopyDECoordsToMapObject::
	push de
	ld a, b
	call GetMapObject
	pop de
	ld hl, MAPOBJECT_X_COORD
	add hl, bc
	ld [hl], d
	ld hl, MAPOBJECT_Y_COORD
	add hl, bc
	ld [hl], e
	ret

PlayerSpawn_ConvertCoords:
	push bc
	ld a, [wXCoord]
	add 4
	ld d, a
	ld a, [wYCoord]
	add 4
	ld e, a
	pop bc
	jr CopyDECoordsToMapObject

WriteObjectXY::
	ld a, b
	call CheckObjectVisibility
	ret c

	ld hl, OBJECT_MAP_X
	add hl, bc
	ld d, [hl]
	ld hl, OBJECT_MAP_Y
	add hl, bc
	ld e, [hl]
	ldh a, [hMapObjectIndex]
	ld b, a
	call CopyDECoordsToMapObject
	and a
	ret

MapPlayerCoordWarped:
	ld hl, wFollowerFlags
;	set FOLLOWER_IN_POKEBALL_F, [hl]
	set FOLLOWER_INVISIBLE_F, [hl]
	set FOLLOWER_INVISIBLE_ONE_STEP_F, [hl]
	call _RefreshPlayerCoords
	lb bc, PLAYER, FOLLOWER
	call MoveToObject
;	call UpdatedFollowerPositionAfterWarp
	jr MatchFollowerDirection

MapPlayerCoordConnected:
	call _RefreshPlayerCoords
	lb bc, PLAYER, FOLLOWER
	call MoveToObject
	ld b, FOLLOWER
	call GetObjectCoord

	ld a, [wPlayerStepDirection]
	and a
	jr z, .south
	dec a
	jr z, .north
	dec a
	jr z, .west
	dec a
	jr z, .east
	jr .none

.south
	dec c
	jr .ok
.north
	inc c
	jr .ok
.west
	inc b
	jr .ok
.east
	dec b
.ok
	ld a, FOLLOWER
	call MoveToCoord
	call MatchFollowerDirection
.none
	jr RefreshFollowingCoords ; no-optimize stub jump

MatchFollowerDirection:
	ld a, FOLLOWER
	call GetObjectStruct
; A hidden follower (in its ball) keeps the STANDING facing that hides it. Given the player's, the
; sprite update after crossing a map edge draws it before its own action hides it again.
	ld hl, OBJECT_FLAGS1
	add hl, bc
	bit INVISIBLE_F, [hl]
	jr z, .visible
	ld hl, OBJECT_FACING
	add hl, bc
	ld [hl], STANDING
	ret

.visible
	push bc
	ld a, PLAYER
	call GetObjectStruct
	ld hl, OBJECT_FACING
	add hl, bc
	ld a, [hl]
	pop bc
	ld hl, OBJECT_FACING
	add hl, bc
	ld [hl], a
	ret

RefreshPlayerCoords:
_RefreshPlayerCoords:
	ld a, [wXCoord]
	add 4
	ld d, a
	ld hl, wPlayerMapX
	sub [hl]
	ld [hl], d
	ld hl, wMapObjects + MAPOBJECT_X_COORD
	ld [hl], d
	ld hl, wPlayerLastMapX
	ld [hl], d
	ld d, a
	ld a, [wYCoord]
	add 4
	ld e, a
	ld hl, wPlayerMapY
	sub [hl]
	ld [hl], e
	ld hl, wMapObjects + MAPOBJECT_Y_COORD
	ld [hl], e
	ld hl, wPlayerLastMapY
	ld [hl], e
	ld e, a
; the next three lines are useless
	ld a, [wObjectFollow_Leader]
	cp PLAYER
	ret

RefreshFollowingCoords::
	lb bc, PLAYER, FOLLOWER
	call FollowNotExact
	ret c
	ld a, FOLLOWER
	call GetObjectStruct
	ld hl, OBJECT_MOVEMENT_TYPE
	add hl, de
	ld [hl], SPRITEMOVEDATA_FOLLOWEROBJ
	ret

CopyObjectStruct::
	call CheckObjectMask
	and a
	ret nz ; masked

; if follower object, force into wObject1Struct
	ldh a, [hMapObjectIndex]
	cp FOLLOWER
	jr z, .follower

	ld hl, wObjectStructs + OBJECT_LENGTH * 2
	ld a, 2
	ld de, OBJECT_LENGTH
.loop
	ldh [hObjectStructIndex], a
	ld a, [hl]
	and a
	jr z, .done
	add hl, de
	ldh a, [hObjectStructIndex]
	inc a
	cp NUM_OBJECT_STRUCTS
	jr nz, .loop
	scf
	ret ; overflow

.follower
	ld hl, wObject1Struct
	ld a, FOLLOWER
	ldh [hObjectStructIndex], a

.done
	ld d, h
	ld e, l
	call CopyMapObjectToObjectStruct
	ld hl, wStateFlags
	bit SCRIPTED_MOVEMENT_STATE_F, [hl]
	ret z

	ld hl, OBJECT_FLAGS2
	add hl, de
	set FROZEN_F, [hl]
	farjp CheckForUsedObjPals

CopyMapObjectToObjectStruct:
	call .CopyMapObjectToTempObject
	jmp CopyTempObjectToObjectStruct

.CopyMapObjectToTempObject:
	ldh a, [hObjectStructIndex]
	ld hl, MAPOBJECT_OBJECT_STRUCT_ID
	add hl, bc
	ld [hl], a

	ldh a, [hMapObjectIndex]
	ld [wTempObjectCopyMapObjectIndex], a

	ld hl, MAPOBJECT_SPRITE
	add hl, bc
	ld a, [hl]
	ld [wTempObjectCopySprite], a

	call GetSpriteVTile
	ld [wTempObjectCopySpriteVTile], a

; An object's own palette wins, so check it first: asking for a mon sprite's palette claims one of
; the few mon-color entries, which an overridden object would waste.
	ld hl, MAPOBJECT_PALETTE
	add hl, bc
	ld a, [hl]
	and a
	jr z, .sprite_palette
	dec a
	jr .got_palette

.sprite_palette
	ld hl, MAPOBJECT_SPRITE
	add hl, bc
	ld a, [hl]
	call GetSpritePalette
.got_palette
	ld [wTempObjectCopyPalette], a

	ld hl, MAPOBJECT_MOVEMENT
	add hl, bc
	ld a, [hl]
	ld [wTempObjectCopyMovement], a

	ld hl, MAPOBJECT_SIGHT_RANGE
	add hl, bc
	ld a, [hl]
	ld [wTempObjectCopyRange], a

	ld hl, MAPOBJECT_X_COORD
	add hl, bc
	ld a, [hl]
	ld [wTempObjectCopyX], a

	ld hl, MAPOBJECT_Y_COORD
	add hl, bc
	ld a, [hl]
	ld [wTempObjectCopyY], a

	ld hl, MAPOBJECT_RADIUS
	add hl, bc
	ld a, [hl]
	ld [wTempObjectCopyRadius], a
	ret

InitializeVisibleSprites:
	ld bc, wMap1Object
	ld a, 1
.loop
	ldh [hMapObjectIndex], a
	ld hl, MAPOBJECT_SPRITE
	add hl, bc
	ld a, [hl]
	and a
	jr z, .next

	ld hl, MAPOBJECT_OBJECT_STRUCT_ID
	add hl, bc
	ld a, [hl]
	cp -1
	jr nz, .next

	ld a, [wXCoord]
	ld d, a
	ld a, [wYCoord]
	ld e, a

	ld hl, MAPOBJECT_X_COORD
	add hl, bc
	ld a, [hl]
	inc a
	sub d
	jr c, .next

	cp MAPOBJECT_SCREEN_WIDTH
	jr nc, .next

	ld hl, MAPOBJECT_Y_COORD
	add hl, bc
	ld a, [hl]
	inc a
	sub e
	jr c, .next

	cp MAPOBJECT_SCREEN_HEIGHT
	jr nc, .next

	push bc
	call CopyObjectStruct
	pop bc
	ret c

.next
	ld hl, MAPOBJECT_LENGTH
	add hl, bc
	ld b, h
	ld c, l
	ldh a, [hMapObjectIndex]
	inc a
	cp NUM_OBJECTS
	jr nz, .loop
	ret

CheckObjectEnteringVisibleRange::
	ld a, [wPlayerStepDirection]
	cp STANDING
	ret z
	ld hl, .dw
	jmp JumpTable

.dw
	dw .Down
	dw .Up
	dw .Left
	dw .Right

.Up:
	ld a, [wYCoord]
	dec a
	jr .Vertical

.Down:
	ld a, [wYCoord]
	add 9
.Vertical:
	ld d, a
	ld a, [wXCoord]
	ld e, a
	ld bc, wMap1Object
	ld a, 1
.loop_v
	ldh [hMapObjectIndex], a
	ld hl, MAPOBJECT_SPRITE
	add hl, bc
	ld a, [hl]
	and a
	jr z, .next_v
	ld hl, MAPOBJECT_Y_COORD
	add hl, bc
	ld a, d
	cp [hl]
	jr nz, .next_v
	ld hl, MAPOBJECT_OBJECT_STRUCT_ID
	add hl, bc
	ld a, [hl]
	cp -1
	jr nz, .next_v
	ld hl, MAPOBJECT_X_COORD
	add hl, bc
	ld a, [hl]
	inc a
	sub e
	jr c, .next_v
	cp MAPOBJECT_SCREEN_WIDTH
	jr nc, .next_v
	push de
	push bc
	call CopyObjectStruct
	pop bc
	pop de

.next_v
	ld hl, MAPOBJECT_LENGTH
	add hl, bc
	ld b, h
	ld c, l
	ldh a, [hMapObjectIndex]
	inc a
	cp NUM_OBJECTS
	jr nz, .loop_v
	ret

.Left:
	ld a, [wXCoord]
	dec a
	jr .Horizontal

.Right:
	ld a, [wXCoord]
	add 10
.Horizontal:
	ld e, a
	ld a, [wYCoord]
	ld d, a
	ld bc, wMap1Object
	ld a, 1
.loop_h
	ldh [hMapObjectIndex], a
	ld hl, MAPOBJECT_SPRITE
	add hl, bc
	ld a, [hl]
	and a
	jr z, .next_h
	ld hl, MAPOBJECT_X_COORD
	add hl, bc
	ld a, e
	cp [hl]
	jr nz, .next_h
	ld hl, MAPOBJECT_OBJECT_STRUCT_ID
	add hl, bc
	ld a, [hl]
	cp -1
	jr nz, .next_h
	ld hl, MAPOBJECT_Y_COORD
	add hl, bc
	ld a, [hl]
	inc a
	sub d
	jr c, .next_h
	cp MAPOBJECT_SCREEN_HEIGHT
	jr nc, .next_h
	push de
	push bc
	call CopyObjectStruct
	pop bc
	pop de

.next_h
	ld hl, MAPOBJECT_LENGTH
	add hl, bc
	ld b, h
	ld c, l
	ldh a, [hMapObjectIndex]
	inc a
	cp NUM_OBJECTS
	jr nz, .loop_h
	ret

CopyTempObjectToObjectStruct:
	ld a, [wTempObjectCopyMapObjectIndex]
	ld hl, OBJECT_MAP_OBJECT_INDEX
	add hl, de
	ld [hl], a

	ld a, [wTempObjectCopyMovement]
	call CopySpriteMovementData

	ld a, [wTempObjectCopyPalette]
	ld hl, OBJECT_PAL_INDEX
	add hl, de
	ld [hl], a

	ld a, [wTempObjectCopyY]
	call .InitYCoord

	ld a, [wTempObjectCopyX]
	call .InitXCoord

	ld a, [wTempObjectCopySprite]
	ld hl, OBJECT_SPRITE
	add hl, de
	ld [hl], a

; A wandering water Pokemon carries OVERHEAD from its movement data, which sinks its bottom half
; behind the water tile. The ones that ride on top of the water take it back off. Which slots those
; are is a bitmask in WRAM rather than a look through the roster, which would mean a farcall into
; bank 3F every time one of these scrolls onto the screen.
;
; This has to sit here, after OBJECT_SPRITE is written -- CopySpriteMovementData runs before that
; and would read whatever object last held this struct.
	sub SPRITE_OW_MON
	cp NUM_OW_MON_SLOTS
	jr nc, .not_ow_mon
	push bc
	ld b, a
	inc b
	ld a, [wOverworldMonOnSurface]
.surface_bit
	rrca ; after slot + 1 rotations this slot's bit is in carry
	dec b
	jr nz, .surface_bit
	pop bc
	jr nc, .not_ow_mon
	ld hl, OBJECT_FLAGS2
	add hl, de
	res OVERHEAD_F, [hl]
.not_ow_mon

	ld a, [wTempObjectCopySpriteVTile]
	ld hl, OBJECT_SPRITE_TILE
	add hl, de
	ld [hl], a

	ld hl, OBJECT_STEP_TYPE
	add hl, de
	ld [hl], STEP_TYPE_RESET

	ld hl, OBJECT_FACING
	add hl, de
	ld [hl], STANDING

	ld a, [wTempObjectCopyRadius]
	call .InitRadius

	ld a, [wTempObjectCopyRange]
	ld hl, OBJECT_RANGE
	add hl, de
	ld [hl], a

	farcall CheckForUsedObjPals
	and a
	ret

.InitYCoord:
	ld hl, OBJECT_INIT_Y
	add hl, de
	ld [hl], a

	ld hl, OBJECT_MAP_Y
	add hl, de
	ld [hl], a

	ld hl, wYCoord
	sub [hl]
	and $f
	swap a
	ld hl, wPlayerBGMapOffsetY
	sub [hl]
	ld hl, OBJECT_SPRITE_Y
	add hl, de
	ld [hl], a
	ret

.InitXCoord:
	ld hl, OBJECT_INIT_X
	add hl, de
	ld [hl], a
	ld hl, OBJECT_MAP_X
	add hl, de
	ld [hl], a
	ld hl, wXCoord
	sub [hl]
	and $f
	swap a
	ld hl, wPlayerBGMapOffsetX
	sub [hl]
	ld hl, OBJECT_SPRITE_X
	add hl, de
	ld [hl], a
	ret

.InitRadius:
	ld h, a
	inc a
	and $f
	ld l, a
	ld a, h
	add $10
	and $f0
	or l
	ld hl, OBJECT_RADIUS
	add hl, de
	ld [hl], a
	ret

TrainerWalkToPlayer:
	ldh a, [hLastTalked]
	call InitMovementBuffer
	ld a, movement_step_sleep
	call AppendToMovementBuffer
	ld a, [wSeenTrainerDistance]
	dec a
	jr z, .TerminateStep
	ldh a, [hLastTalked]
	ld b, a
	ld c, PLAYER
	ld d, 1
	call .GetPathToPlayer
	call DecrementMovementBufferCount

.TerminateStep:
	ld a, movement_step_end
	jmp AppendToMovementBuffer

.GetPathToPlayer:
	push de
	push bc
; get player object struct, load to de
	ld a, c
	call GetMapObject
	ld hl, MAPOBJECT_OBJECT_STRUCT_ID
	add hl, bc
	ld a, [hl]
	call GetObjectStruct
	ld d, b
	ld e, c

; get last talked object struct, load to bc
	pop bc
	ld a, b
	call GetMapObject
	ld hl, MAPOBJECT_OBJECT_STRUCT_ID
	add hl, bc
	ld a, [hl]
	call GetObjectStruct

; get last talked coords, load to bc
	ld hl, OBJECT_MAP_X
	add hl, bc
	ld a, [hl]
	ld hl, OBJECT_MAP_Y
	add hl, bc
	ld c, [hl]
	ld b, a

; get player coords, load to de
	ld hl, OBJECT_MAP_X
	add hl, de
	ld a, [hl]
	ld hl, OBJECT_MAP_Y
	add hl, de
	ld e, [hl]
	ld d, a

	pop af
	jmp ComputePathToWalkToPlayer

SurfStartStep:
	ld a, [wPlayerDirection]
	srl a
	srl a
	maskbits NUM_DIRECTIONS
	ld e, a
	ld d, 0
	ld hl, .movement_data
	add hl, de
	add hl, de
	add hl, de
	ld a, BANK(.movement_data)
	jmp StartAutoInput

.movement_data
	db D_DOWN,  0, -1
	db D_UP,    0, -1
	db D_LEFT,  0, -1
	db D_RIGHT, 0, -1

MoveToObject:
	push bc
	ld a, c
	call GetMapObject
	ld d, b
	ld e, c
	pop bc
	ld a, b
	call GetMapObject
	ld hl, MAPOBJECT_X_COORD
	add hl, bc
	ld a, [hl]
	ld hl, MAPOBJECT_X_COORD
	add hl, de
	ld [hl], a
	ld hl, MAPOBJECT_Y_COORD
	add hl, bc
	ld a, [hl]
	ld hl, MAPOBJECT_Y_COORD
	add hl, de
	ld [hl], a
	ret

GetObjectCoord:
	ld a, b
	call GetMapObject
	ld d, b
	ld e, c
	ld hl, MAPOBJECT_X_COORD
	add hl, de
	ld b, [hl]
	ld hl, MAPOBJECT_Y_COORD
	add hl, de
	ld c, [hl]
	ret

MoveToCoord:
	push bc
	call GetMapObject
	ld d, b
	ld e, c
	pop bc
	ld hl, MAPOBJECT_X_COORD
	add hl, de
	ld [hl], b
	ld hl, MAPOBJECT_Y_COORD
	add hl, de
	ld [hl], c
	ret

FollowNotExact::
	push bc
	ld a, c
	call CheckObjectVisibility
	ld d, b
	ld e, c
	pop bc
	ret c

	ld a, b
	call CheckObjectVisibility
	ret c

; object 2 is now in bc, object 1 is now in de
	ld hl, OBJECT_MAP_X
	add hl, bc
	ld a, [hl]
	ld hl, OBJECT_MAP_Y
	add hl, bc
	ld c, [hl]
	ld b, a

	ld hl, OBJECT_MAP_X
	add hl, de
	ld a, [hl]
	cp b
	jr z, .same_x
	jr c, .to_the_left
	inc b
	jr .continue

.to_the_left
	dec b
	jr .continue

.same_x
	ld hl, OBJECT_MAP_Y
	add hl, de
	ld a, [hl]
	cp c
	jr z, .continue
	jr c, .below
	inc c
	jr .continue

.below
	dec c

.continue
	ld hl, OBJECT_MAP_X
	add hl, de
	ld [hl], b
	ld a, b
	ld hl, wXCoord
	sub [hl]
	and $f
	swap a
	ld hl, wPlayerBGMapOffsetX
	sub [hl]
	ld hl, OBJECT_SPRITE_X
	add hl, de
	ld [hl], a
	ld hl, OBJECT_MAP_Y
	add hl, de
	ld [hl], c
	ld a, c
	ld hl, wYCoord
	sub [hl]
	and $f
	swap a
	ld hl, wPlayerBGMapOffsetY
	sub [hl]
	ld hl, OBJECT_SPRITE_Y
	add hl, de
	ld [hl], a
	ldh a, [hObjectStructIndex]
	ld hl, OBJECT_RANGE
	add hl, de
	ld [hl], a
	ld hl, OBJECT_MOVEMENT_TYPE
	add hl, de
	ld [hl], SPRITEMOVEDATA_FOLLOWNOTEXACT
	ld hl, OBJECT_STEP_TYPE
	add hl, de
	ld [hl], STEP_TYPE_RESET
	ret

GetRelativeFacing::
; Determines which way map object e would have to turn to face map object d.  Returns carry if it's impossible for whatever reason.
	ld a, d
	call GetMapObject
	ld hl, MAPOBJECT_OBJECT_STRUCT_ID
	add hl, bc
	ld a, [hl]
	cp NUM_OBJECT_STRUCTS
	jr nc, .carry
	ld d, a
	ld a, e
	call GetMapObject
	ld hl, MAPOBJECT_OBJECT_STRUCT_ID
	add hl, bc
	ld a, [hl]
	cp NUM_OBJECT_STRUCTS
	jr nc, .carry
	ld e, a
	jr .GetFacing_e_relativeto_d

.carry
	scf
	ret

.GetFacing_e_relativeto_d:
; Determines which way object e would have to turn to face object d.  Returns carry if it's impossible.
; load the coordinates of object d into bc
	ld a, d
	call GetObjectStruct
	ld hl, OBJECT_MAP_X
	add hl, bc
	ld a, [hl]
	ld hl, OBJECT_MAP_Y
	add hl, bc
	ld c, [hl]
	ld b, a
	push bc
; load the coordinates of object e into de
	ld a, e
	call GetObjectStruct
	ld hl, OBJECT_MAP_X
	add hl, bc
	ld d, [hl]
	ld hl, OBJECT_MAP_Y
	add hl, bc
	ld e, [hl]
	pop bc
; |x1 - x2|
	ld a, b
	sub d
	jr z, .same_x_1
	jr nc, .b_right_of_d_1
	cpl
	inc a

.b_right_of_d_1
; |y1 - y2|
	ld h, a
	ld a, c
	sub e
	jr z, .same_y_1
	jr nc, .c_below_e_1
	cpl
	inc a

.c_below_e_1
; |y1 - y2| - |x1 - x2|
	sub h
	jr c, .same_y_1

.same_x_1
; compare the y coordinates
	ld a, c
	cp e
	jr z, .same_x_and_y
	jr c, .c_directly_below_e
; c directly above e
	ld d, DOWN
	and a
	ret

.c_directly_below_e
	ld d, UP
	and a
	ret

.same_y_1
	ld a, b
	cp d
	jr z, .same_x_and_y
	jr c, .b_directly_right_of_d
; b directly left of d
	ld d, RIGHT
	and a
	ret

.b_directly_right_of_d
	ld d, LEFT
	and a
	ret

.same_x_and_y
	scf
	ret

QueueFollowerFirstStep:
	call .QueueFirstStep
	jr c, .same
	ld [wFollowMovementQueue], a
	xor a
	ld [wFollowerMovementQueueLength], a
	ret

.same
	ld a, -1
	ld [wFollowerMovementQueueLength], a
	ret

.QueueFirstStep:
	ld a, [wObjectFollow_Leader]
	call GetObjectStruct
	ld hl, OBJECT_MAP_X
	add hl, bc
	ld d, [hl]
	ld hl, OBJECT_MAP_Y
	add hl, bc
	ld e, [hl]
	ld a, [wObjectFollow_Follower]
	call GetObjectStruct
	ld hl, OBJECT_MAP_X
	add hl, bc
	ld a, d
	cp [hl]
	jr z, .check_y
	jr c, .left
	and a
	ld a, movement_step + RIGHT
	ret

.left
	and a
	ld a, movement_step + LEFT
	ret

.check_y
	ld hl, OBJECT_MAP_Y
	add hl, bc
	ld a, e
	cp [hl]
	jr z, .same_xy
	jr c, .up
	and a
	ld a, movement_step + DOWN
	ret

.up
	and a
	ld a, movement_step + UP
	ret

.same_xy
	scf
	ret
