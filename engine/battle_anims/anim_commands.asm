; Battle animation command interpreter.

PlayBattleAnim:
	ldh a, [rWBK]
	push af

	ld a, BANK(wActiveAnimObjects)
	ldh [rWBK], a

	call _PlayBattleAnim

	pop af
	ldh [rWBK], a
	ret

_PlayBattleAnim:
	ld c, 6
	call DelayFrames

	call BattleAnimAssignPals
	call BattleAnimRequestPals
	call DelayFrame

	ld c, VBLANK_CUTSCENE
	ldh a, [rSPD]
	bit B_SPD_DOUBLE, a
	jr nz, .got_speed
	ld c, VBLANK_CUTSCENE_CGB

.got_speed
	ld hl, hVBlank
	ld a, [hl]
	push af

	ld [hl], c
	call BattleAnimRunScript

	pop af
	ldh [hVBlank], a

	ld a, 1
	ldh [hBGMapMode], a

	ld c, 3
	call DelayFrames
	jmp WaitSFX

BattleAnimRunScript:
	ld a, [wFXAnimID + 1]
	add a
	jr nc, .conditional
	; a negative ID: plays unconditionally down to LAST_UNSKIPPABLE_ANIM
	assert HIGH(LAST_UNSKIPPABLE_ANIM) == HIGH(-NUM_BATTLE_ANIMS)
	ld a, [wFXAnimID]
	cp LOW(LAST_UNSKIPPABLE_ANIM)
	jr nc, .play_anyway

.conditional
	farcall CheckBattleScene
	jr c, .disabled

; This vc_hook reduces the move animation flashing in the Virtual Console for
; Fissure, Self-Destruct, Thunder, Flash, Explosion, Horn Drill, and Hyper Beam.
	vc_hook Reduce_move_anim_flashing
	call BattleAnimClearHud
	call RunBattleAnimScript

	call BattleAnimAssignPals
	call BattleAnimRequestPals

	vc_hook Stop_reducing_move_anim_flashing
	xor a
	ldh [hSCX], a
	ldh [hSCY], a
	call DelayFrame
	call BattleAnimRestoreHuds

.disabled
	ld a, [wBattleAfterAnim]
	and a
	jr z, .done

	ld l, a
	ld h, 0
	ld de, BATTLE_AFTERANIMS
	add hl, de
	ld a, l
	ld [wFXAnimID], a
	ld a, h
	ld [wFXAnimID + 1], a

.play_anyway
	call WaitSFX
	call PlayHitSound
	call RunBattleAnimScript

.done
	jmp BattleAnim_RevertPals

RunBattleAnimScript:
	call ClearBattleAnims

.playframe
	call RunBattleAnimCommand
	call _ExecuteBGEffects
	call BattleAnim_UpdateOAM_All
	call PushLYOverrides
	call BattleAnimRequestPals

; Speed up Rollout's animation.
	ld a, [wFXAnimID + 1]
	if HIGH(ROLLOUT)
		cp HIGH(ROLLOUT)
	else
		or a
	endc
	jr nz, .not_rollout

	ld a, [wFXAnimID]
	cp LOW(ROLLOUT)
	jr nz, .not_rollout

	ld a, BATTLE_BG_EFFECT_ROLLOUT
	ld b, NUM_BG_EFFECTS
	ld de, BG_EFFECT_STRUCT_LENGTH
	ld hl, wBGEffect1Function
.find
	cp [hl]
	jr z, .done
	add hl, de
	dec b
	jr nz, .find

.not_rollout
	call DelayFrame

.done
	ld a, [wBattleAnimFlags]
	bit BATTLEANIM_STOP_F, a
	jr z, .playframe

	jr BattleAnim_ClearOAM

BattleAnimClearHud:
	call DelayFrame
	call WaitTop
	call ClearActorHud
	ld a, $1
	ldh [hBGMapMode], a
	call Delay3
	jmp WaitTop

BattleAnimRestoreHuds:
	call DelayFrame
	call WaitTop

	ldh a, [rWBK]
	push af
	ld a, BANK(wCurBattleMon) ; aka BANK(wTempMon), BANK(wPartyMon1), and several others
	ldh [rWBK], a

	call UpdateBattleHuds
	farcall FinishBattleAnim

	pop af
	ldh [rWBK], a

	ld a, $1
	ldh [hBGMapMode], a
	call Delay3
	jmp WaitTop

BattleAnimRequestPals:
	ldh a, [hCGB]
	and a
	ret z

	ldh a, [rBGP]
	ld b, a
	ld a, [wBGP]
	cp b
	call nz, BattleAnim_SetBGPals

	ldh a, [rOBP0]
	ld b, a
	ld a, [wOBP0]
	cp b
	jmp nz, BattleAnim_SetOBPals
	ret

ClearActorHud:
	ldh a, [hBattleTurn]
	and a
	jr z, .player

	hlcoord 1, 0
	lb bc, 4, 10
	jmp ClearBox

.player
	hlcoord 9, 7
	lb bc, 5, 11
	jmp ClearBox

BattleAnim_ClearOAM:
	ld a, [wBattleAnimFlags]
	bit BATTLEANIM_KEEPOAM_F, a
	ret nz
	bit BATTLEANIM_KEEPSPRITES_F, a
	jr z, .delete

	; Instead of deleting the sprites, make them all use PAL_BATTLE_OB_ENEMY
	ld hl, wShadowOAMSprite00Attributes
	ld c, OAM_COUNT
.loop
	ld a, [hl]
	and ~(OAM_PALETTE | OAM_BANK1) ; zeros out the palette bits
	assert PAL_BATTLE_OB_ENEMY == 0
	ld [hli], a
rept OBJ_SIZE - 1
	inc hl
endr
	dec c
	jr nz, .loop
	ret

.delete
	ld hl, wShadowOAM
	ld c, wShadowOAMEnd - wShadowOAM
	xor a
.loop2
	ld [hli], a
	dec c
	jr nz, .loop2
	ret

RunBattleAnimCommand:
	call .CheckTimer
	ret nc
	jr .RunScript

.CheckTimer:
	ld a, [wBattleAnimDelay]
	and a
	jr z, .done

	dec a
	ld [wBattleAnimDelay], a
	and a
	ret

.done
	scf
	ret

.RunScript:
.loop
	call GetBattleAnimByte

	cp anim_ret_command
	jr nz, .not_done_with_anim

; Return from a subroutine.
	ld hl, wBattleAnimFlags
	bit BATTLEANIM_IN_SUBROUTINE_F, [hl]
	jr nz, .do_anim

	set BATTLEANIM_STOP_F, [hl]
	ret

.not_done_with_anim
	cp FIRST_BATTLE_ANIM_CMD
	jr nc, .do_anim

	ld [wBattleAnimDelay], a
	ret

.do_anim
	call .DoCommand

	jr .loop

.DoCommand:
; Execute battle animation command in [wBattleAnimByte].
	ld a, [wBattleAnimByte]
	sub FIRST_BATTLE_ANIM_CMD

	ld e, a
	ld d, 0
	ld hl, BattleAnimCommands
	add hl, de
	add hl, de
	ld a, [hli]
	ld h, [hl]
	ld l, a
	jp hl

BattleAnimCommands::
; entries correspond to anim_* constants (see macros/scripts/battle_anims.asm)
	table_width 2
	dw BattleAnimCmd_StatLoop          ; cf
	dw BattleAnimCmd_Obj               ; d0
	dw BattleAnimCmd_1GFX              ; d1
	dw BattleAnimCmd_2GFX              ; d2
	dw BattleAnimCmd_3GFX              ; d3
	dw BattleAnimCmd_4GFX              ; d4
	dw BattleAnimCmd_5GFX              ; d5
	dw BattleAnimCmd_IncObj            ; d6
	dw BattleAnimCmd_SetObj            ; d7
	dw BattleAnimCmd_IncBGEffect       ; d8
	dw BattleAnimCmd_BattlerGFX_1Row   ; d9
	dw BattleAnimCmd_BattlerGFX_2Row   ; da
	dw BattleAnimCmd_CheckPokeball     ; db
	dw BattleAnimCmd_Transform         ; dc
	dw BattleAnimCmd_RaiseSub          ; dd
	dw BattleAnimCmd_DropSub           ; de
	dw BattleAnimCmd_ResetObp0         ; df
	dw BattleAnimCmd_Sound             ; e0
	dw BattleAnimCmd_Cry               ; e1
	dw BattleAnimCmd_MinimizeOpp       ; e2
	dw BattleAnimCmd_OAMOn             ; e3
	dw BattleAnimCmd_OAMOff            ; e4
	dw BattleAnimCmd_ClearObjs         ; e5
	dw BattleAnimCmd_BeatUp            ; e6
	dw BattleAnimCmd_IfParamItemEqual  ; e7
	dw BattleAnimCmd_UpdateActorPic    ; e8
	dw BattleAnimCmd_Minimize          ; e9
	dw BattleAnimCmd_SetBgPal          ; ea
	dw BattleAnimCmd_SetObjPal         ; eb
	dw DoNothing ; BattleAnimCmd_EC    ; ec
	dw DoNothing ; BattleAnimCmd_ED    ; ed
	dw BattleAnimCmd_IfParamAnd        ; ee
	dw BattleAnimCmd_JumpUntil         ; ef
	dw BattleAnimCmd_BGEffect          ; f0
	dw BattleAnimCmd_BGP               ; f1
	dw BattleAnimCmd_OBP0              ; f2
	dw BattleAnimCmd_OBP1              ; f3
	dw BattleAnimCmd_KeepSprites       ; f4
	dw BattleAnimCmd_KeepSpritesAndOAM ; f5
	dw DoNothing ; BattleAnimCmd_F6    ; f6
	dw DoNothing ; BattleAnimCmd_F7    ; f7
	dw BattleAnimCmd_IfParamEqual      ; f8
	dw BattleAnimCmd_SetVar            ; f9
	dw BattleAnimCmd_IncVar            ; fa
	dw BattleAnimCmd_IfVarEqual        ; fb
	dw BattleAnimCmd_Jump              ; fc
	dw BattleAnimCmd_Loop              ; fd
	dw BattleAnimCmd_Call              ; fe
	dw BattleAnimCmd_Ret               ; ff
	assert_table_length $100 - FIRST_BATTLE_ANIM_CMD

BattleAnimCmd_Ret:
	ld hl, wBattleAnimFlags
	res BATTLEANIM_IN_SUBROUTINE_F, [hl]
	ld hl, wBattleAnimParent
	ld a, [hli]
	ld d, [hl]
	ld hl, wBattleAnimAddress
	ld [hli], a
	ld [hl], d
	ld a, [wBattleAnimParentBank]
	ld [wBattleAnimBank], a
	ret

BattleAnimCmd_Call:
	call GetBattleAnimByte
	push af
	call GetBattleAnimByte
	ld e, a
	call GetBattleAnimByte
	ld d, a
	push de
	ld hl, wBattleAnimAddress
	ld a, [hli]
	ld d, [hl]
	ld hl, wBattleAnimParent
	ld [hli], a
	ld [hl], d
	ld a, [wBattleAnimBank]
	ld [wBattleAnimParentBank], a
	pop de
	ld hl, wBattleAnimAddress
	ld a, e
	ld [hli], a
	ld [hl], d
	pop af
	ld [wBattleAnimBank], a
	ld hl, wBattleAnimFlags
	set BATTLEANIM_IN_SUBROUTINE_F, [hl]
	ret

BattleAnimCmd_Jump:
	call GetBattleAnimByte
	ld e, a
	call GetBattleAnimByte
	ld d, a
	ld hl, wBattleAnimAddress
	ld a, e
	ld [hli], a
	ld [hl], d
	ret

BattleAnimCmd_StatLoop:
; Polished Crystal: loop once per stage the stat changed (wLoweredStat's upper nibble + 1).
	ld a, [wLoweredStat]
	swap a
	and $f
	inc a
	jr DoBattleAnimLoop

BattleAnimCmd_Loop:
	call GetBattleAnimByte
DoBattleAnimLoop:
	ld hl, wBattleAnimFlags
	bit BATTLEANIM_IN_LOOP_F, [hl]
	jr nz, .continue_loop
	and a
	jr z, .perpetual
	dec a
	set BATTLEANIM_IN_LOOP_F, [hl]
	ld [wBattleAnimLoops], a
.continue_loop
	ld hl, wBattleAnimLoops
	ld a, [hl]
	and a
	jr z, .return_from_loop
	dec [hl]
.perpetual
	call GetBattleAnimByte
	ld e, a
	call GetBattleAnimByte
	ld d, a
	ld hl, wBattleAnimAddress
	ld a, e
	ld [hli], a
	ld [hl], d
	ret

.return_from_loop
	ld hl, wBattleAnimFlags
	res BATTLEANIM_IN_LOOP_F, [hl]
	ld hl, wBattleAnimAddress
	ld a, [hli]
	ld d, [hl]
	ld e, a
	inc de
	inc de
	ld a, d
	ld [hld], a
	ld [hl], e
	ret

BattleAnimCmd_JumpUntil:
	ld hl, wBattleAnimParam
	ld a, [hl]
	and a
	jr z, .dont_jump

	dec [hl]
	call GetBattleAnimByte
	ld e, a
	call GetBattleAnimByte
	ld d, a
	ld hl, wBattleAnimAddress
	ld a, e
	ld [hli], a
	ld [hl], d
	ret

.dont_jump
	ld hl, wBattleAnimAddress
	ld a, [hli]
	ld d, [hl]
	ld e, a
	inc de
	inc de
	ld a, d
	ld [hld], a
	ld [hl], e
	ret

BattleAnimCmd_SetVar:
	call GetBattleAnimByte
	ld [wBattleAnimVar], a
	ret

BattleAnimCmd_IncVar:
	ld hl, wBattleAnimVar
	inc [hl]
	ret

BattleAnimCmd_IfVarEqual:
	call GetBattleAnimByte
	ld hl, wBattleAnimVar
	cp [hl]
	jr z, .jump

	ld hl, wBattleAnimAddress
	ld a, [hli]
	ld d, [hl]
	ld e, a
	inc de
	inc de
	ld a, d
	ld [hld], a
	ld [hl], e
	ret

.jump
	call GetBattleAnimByte
	ld e, a
	call GetBattleAnimByte
	ld d, a
	ld hl, wBattleAnimAddress
	ld a, e
	ld [hli], a
	ld [hl], d
	ret

BattleAnimCmd_IfParamItemEqual:
	call GetBattleAnimByte
	ld l, a
	call GetBattleAnimByte
	ld h, a
	call GetItemIDFromIndex
	jr BattleAnimCmd_IfParamEqualContinue
BattleAnimCmd_IfParamEqual:
	call GetBattleAnimByte
BattleAnimCmd_IfParamEqualContinue:
	ld hl, wBattleAnimParam
	cp [hl]
	jr z, .jump

	ld hl, wBattleAnimAddress
	ld a, [hli]
	ld d, [hl]
	ld e, a
	inc de
	inc de
	ld a, d
	ld [hld], a
	ld [hl], e
	ret

.jump
	call GetBattleAnimByte
	ld e, a
	call GetBattleAnimByte
	ld d, a
	ld hl, wBattleAnimAddress
	ld a, e
	ld [hli], a
	ld [hl], d
	ret

BattleAnimCmd_IfParamAnd:
	call GetBattleAnimByte
	ld e, a
	ld a, [wBattleAnimParam]
	and e
	jr nz, .jump

	ld hl, wBattleAnimAddress
	ld a, [hli]
	ld d, [hl]
	ld e, a
	inc de
	inc de
	ld a, d
	ld [hld], a
	ld [hl], e
	ret

.jump
	call GetBattleAnimByte
	ld e, a
	call GetBattleAnimByte
	ld d, a
	ld hl, wBattleAnimAddress
	ld a, e
	ld [hli], a
	ld [hl], d
	ret

BattleAnimCmd_Obj:
; index, x, y, param
	call GetBattleAnimByte
	ld [wBattleObjectTempID], a
	call GetBattleAnimByte
	ld [wBattleObjectTempID + 1], a
	call GetBattleAnimByte
	ld [wBattleObjectTempXCoord], a
	call GetBattleAnimByte
	ld [wBattleObjectTempYCoord], a
	call GetBattleAnimByte
	ld [wBattleObjectTempParam], a
	jmp QueueBattleAnimation

BattleAnimCmd_BGEffect:
	call GetBattleAnimByte
	ld [wBattleBGEffectTempID], a
	call GetBattleAnimByte
	ld [wBattleBGEffectTempJumptableIndex], a
	call GetBattleAnimByte
	ld [wBattleBGEffectTempTurn], a
	call GetBattleAnimByte
	ld [wBattleBGEffectTempParam], a
	jmp _QueueBGEffect

BattleAnimCmd_BGP:
	call GetBattleAnimByte
	ld [wBGP], a
	ret

BattleAnimCmd_OBP0:
	call GetBattleAnimByte
	ld [wOBP0], a
	ret

BattleAnimCmd_OBP1:
	call GetBattleAnimByte
	ld [wOBP1], a
	ret

BattleAnimCmd_ResetObp0:
	ldh a, [hSGB]
	and a
	ld a, $e0
	jr z, .not_sgb
	ld a, $f0
.not_sgb
	ld [wOBP0], a
	ret

BattleAnimCmd_ClearObjs:
	ld hl, wActiveAnimObjects
	ld e, NUM_BATTLE_ANIM_STRUCTS * BATTLEANIMSTRUCT_LENGTH
	xor a
.loop
	ld [hli], a
	dec e
	jr nz, .loop
	ret

BattleAnimCmd_1GFX:
BattleAnimCmd_2GFX:
BattleAnimCmd_3GFX:
BattleAnimCmd_4GFX:
BattleAnimCmd_5GFX:
	ld a, [wBattleAnimByte]
	and $f
	ld c, a
	ld hl, wBattleAnimTileDict
	xor a
	ld [wBattleAnimGFXTempTileID], a
.loop
	ld a, [wBattleAnimGFXTempTileID]
	cp (vTiles1 - vTiles0) / TILE_SIZE - BATTLEANIM_BASE_TILE
	vc_hook Reduce_move_anim_flashing_PRESENT
	ret nc
	call GetBattleAnimByte
	ld [hli], a
	ld a, [wBattleAnimGFXTempTileID]
	ld [hli], a
	push bc
	push hl
	ld l, a
	ld h, 0
rept 4 ; no-optimize hl|bc|de = a * 16 (rept) [size > speed]
	add hl, hl
endr
	ld de, vTiles0 tile BATTLEANIM_BASE_TILE
	add hl, de
	ld a, [wBattleAnimByte]
	call LoadBattleAnimGFX
	ld a, [wBattleAnimGFXTempTileID]
	add c
	ld [wBattleAnimGFXTempTileID], a
	pop hl
	pop bc
	dec c
	jr nz, .loop
	ret

BattleAnimCmd_IncObj:
	call GetBattleAnimByte
	ld e, NUM_BATTLE_ANIM_STRUCTS
	ld bc, wActiveAnimObjects
.loop
	ld hl, BATTLEANIMSTRUCT_INDEX
	add hl, bc
	ld d, [hl]
	ld a, [wBattleAnimByte]
	cp d
	jr z, .found
	ld hl, BATTLEANIMSTRUCT_LENGTH
	add hl, bc
	ld c, l
	ld b, h
	dec e
	jr nz, .loop
	ret

.found
	ld hl, BATTLEANIMSTRUCT_JUMPTABLE_INDEX
	add hl, bc
	inc [hl]
	ret

BattleAnimCmd_IncBGEffect:
	call GetBattleAnimByte
	ld e, NUM_BG_EFFECTS
	ld bc, wBGEffect1Function
.loop
	ld hl, $0
	add hl, bc
	ld d, [hl]
	ld a, [wBattleAnimByte]
	cp d
	jr z, .found
	ld hl, 4
	add hl, bc
	ld c, l
	ld b, h
	dec e
	jr nz, .loop
	ret

.found
	ld hl, BG_EFFECT_STRUCT_JT_INDEX
	add hl, bc
	inc [hl]
	ret

BattleAnimCmd_SetObj:
	call GetBattleAnimByte
	ld e, NUM_BATTLE_ANIM_STRUCTS
	ld bc, wActiveAnimObjects
.loop
	ld hl, BATTLEANIMSTRUCT_INDEX
	add hl, bc
	ld d, [hl]
	ld a, [wBattleAnimByte]
	cp d
	jr z, .found
	ld hl, BATTLEANIMSTRUCT_LENGTH
	add hl, bc
	ld c, l
	ld b, h
	dec e
	jr nz, .loop
	ret

.found
	call GetBattleAnimByte
	ld hl, BATTLEANIMSTRUCT_JUMPTABLE_INDEX
	add hl, bc
	ld [hl], a
	ret

BattleAnimCmd_BattlerGFX_1Row:
	ld a, 1
	jr LoadBattlerRowsGFX

BattleAnimCmd_BattlerGFX_2Row:
	ld a, 2
	; fallthrough

LoadBattlerRowsGFX:
; Copy the enemy pic's bottom a rows and the player's back pic's top a rows into object tiles, for
; the effects that turn them into sprites. A 7x7 back pic reaches a row further into the enemy's
; lines, so both get one more row.
	ld b, a
	ld a, [wBattleBackpicDimension]
	cp 7
	jr nz, .got_rows
	inc b
.got_rows
	ld a, b
	ld [wBattleAnimGFXTempRows], a

; d = the player's head tiles (pic width * rows), e = those plus the enemy's feet (7 * rows)
	ld a, [wBattleBackpicDimension]
	ld c, a
	xor a
.head_tiles
	add c
	dec b
	jr nz, .head_tiles
	ld d, a
	ld a, [wBattleAnimGFXTempRows]
	ld b, a
	ld a, d
.feet_tiles
	add 7
	dec b
	jr nz, .feet_tiles
	ld e, a

	ld hl, wBattleAnimTileDict
.loop
	ld a, [hl]
	and a
	jr z, .okay
	inc hl
	inc hl
	jr .loop

.okay
; The enemy's feet come first, then the player's head.
	ld a, BATTLE_ANIM_GFX_PLAYERHEAD
	ld [hli], a
	ld a, $80 - BATTLEANIM_BASE_TILE
	sub e
	ld [hli], a
	ld a, BATTLE_ANIM_GFX_ENEMYFEET
	ld [hli], a
	ld a, $80 - BATTLEANIM_BASE_TILE
	sub d
	ld [hl], a

	ld a, $80
	sub e
	call GetBattlerGFXTile
; The enemy pic is 7 tiles a column: its feet start rows tiles from the bottom.
	ld a, [wBattleAnimGFXTempRows]
	cpl
	add 7 + 1
	swap a
	ld e, a
	ld d, HIGH(vTiles2)
	ld a, 7 tiles
	ld [wBattleAnimGFXTempPicHeight], a
	push hl
	ld hl, wBattlerRowsBlankEnemy
	ld b, 7
	call .MakeBlankMask
	pop hl
	ld a, 7
	call .LoadColumns
	push hl
	call CopyBattleBackpicToScratch
	pop hl
	ld de, sScratch
	ld a, [wBattleBackpicDimension]
	swap a ; the back pic's column, in tiles
	ld [wBattleAnimGFXTempPicHeight], a
	push hl
	ld hl, wBattlerRowsBlankHead
	ld a, [wBattleBackpicDimension]
	ld b, a
	call .MakeBlankMask
	pop hl
	ld a, [wBattleBackpicDimension]
	call .LoadColumns
	jmp CloseSRAM

.MakeBlankMask:
; Beside a 7x7 back pic, set bit n of the 3 bytes at hl when the stand-in rows' tile n is blank.
; de = the first column's first tile (kept), b = columns; the column stride is
; wBattleAnimGFXTempPicHeight bytes. Tiles are read when VRAM is accessible, so de can be VRAM.
	ld a, [wBattleBackpicDimension]
	cp 7
	ret nz
	push de
	xor a
	ld [hli], a
	ld [hli], a
	ld [hld], a
	dec hl
	ld c, 1 ; the next tile's bit
.mask_column
	push de
	ld a, [wBattleAnimGFXTempRows]
.mask_tile
	push af
	call .IsTileBlank
	jr nz, .next_tile
	ld a, [hl]
	or c
	ld [hl], a
.next_tile
	ld a, e
	add 1 tiles
	ld e, a
	adc d
	sub e
	ld d, a
	rlc c
	jr nc, .same_byte
	inc hl
.same_byte
	pop af
	dec a
	jr nz, .mask_tile
	pop de
	ld a, [wBattleAnimGFXTempPicHeight]
	add e
	ld e, a
	adc d
	sub e
	ld d, a
	dec b
	jr nz, .mask_column
	pop de
	ret

.IsTileBlank:
; z if the tile at de is all zero; stops at its first non-zero byte
	push de
	push bc
	ld b, 1 tiles
.tile_byte
	ldh a, [rSTAT]
	and STAT_BUSY
	jr nz, .tile_byte
	ld a, [de]
	and a
	jr nz, .tile_done
	inc de
	dec b
	jr nz, .tile_byte
.tile_done
	pop bc
	pop de
	ret

.LoadColumns:
; Copy the top rows tiles of a columns from de to hl.
	push af
	push hl
	push de
	ld a, [wBattleAnimGFXTempRows]
	ld c, a
	ld b, BANK(@)
	call Request2bpp
	pop de
	ld a, [wBattleAnimGFXTempPicHeight]
	ld l, a
	ld h, 0
	add hl, de
	ld e, l
	ld d, h
	pop hl
	ld a, [wBattleAnimGFXTempRows]
	swap a
	add l
	ld l, a
	adc h
	sub l
	ld h, a
	pop af
	dec a
	jr nz, .LoadColumns
	ret

GetBattlerGFXTile:
; hl = vTiles0 tile a (a < $80)
	swap a
	ld l, a
	and $f
	or HIGH(vTiles0)
	ld h, a
	ld a, l
	and $f0
	ld l, a
	ret

CopyBattleBackpicToScratch:
; The battle mon's back pic, from VRAM bank 1, into sScratch, to copy pieces of it into bank 0.
; Leaves SRAM open.
	xor a ; BANK(sScratch)
	call OpenSRAM
	call GetBattleBackpicTileCount
	ld de, vTiles4 tile (BATTLE_BACKPIC_TILE - $80)
	ld hl, sScratch
	jmp Get2bppWithVRAMBank1

GetBattleBackpicTileCount:
; c = the tile count of the back pic the battle shows for the player's side (6x6 or 7x7)
	ld a, [wBattleBackpicDimension]
	ld c, 6 * 6
	cp 7
	ret nz
	ld c, 7 * 7
	ret

BattleAnimCmd_CheckPokeball:
	farcall GetPokeBallWobble
	ld a, c
	ld [wBattleAnimVar], a
	ret

BattleAnimCmd_Transform:
	ldh a, [rWBK]
	push af
	ld a, BANK(wCurPartySpecies)
	ldh [rWBK], a

	ld a, [wCurPartySpecies]
	push af

	ldh a, [hBattleTurn]
	and a
	jr z, .player

	ld a, [wTempBattleMonSpecies]
	ld [wCurPartySpecies], a
	ld a, [wBattleMonForm]
	ld [wForm], a
	ld de, vTiles0 tile $00
	predef GetMonFrontpic
	jr .done

.player
	ld a, [wTempEnemyMonSpecies]
	ld [wCurPartySpecies], a
	ld a, [wEnemyMonForm]
	ld [wForm], a
	ld de, vTiles0 tile $00
	predef GetMonBackpic

.done
	pop af
	ld [wCurPartySpecies], a

	pop af
	ldh [rWBK], a
	ret

BattleAnimCmd_UpdateActorPic:
	ld de, vTiles0 tile $00
	ldh a, [hBattleTurn]
	and a
	jr z, .player

	ld hl, vTiles2 tile $00
	lb bc, 0, 7 * 7
	jmp Request2bpp

.player
; through sScratch, since the pic is in the other VRAM bank
	xor a ; BANK(sScratch)
	call OpenSRAM
	ld a, [wBackpicDimension]
	ld c, 6 * 6
	cp 7
	jr nz, .got_count
	ld c, 7 * 7
.got_count
	push bc
	ld hl, sScratch
	ld b, 0
	call Request2bpp
	pop bc
	ld de, sScratch
	ld hl, vTiles4 tile (BATTLE_BACKPIC_TILE - $80)
	ld b, 0
	call Get2bppWithVRAMBank1
	call CloseSRAM
	ld a, [wBackpicDimension]
	; fallthrough

UpdateBattleBackpicDimension:
; a = the size (6 or 7) of the pic now in VRAM bank 1 for the player's side. If the pic was
; showing at another size, place it anew at this one.
	ld hl, wBattleBackpicDimension
	cp [hl]
	ret z
	ld b, [hl]
	ld [hl], a
	hlcoord 2, 6
	ld a, b
	cp 7
	jr nz, .got_corner
	hlcoord 1, 5
.got_corner
	ld a, [hl] ; a showing pic has its first tile in its top-left cell
	cp BATTLE_BACKPIC_TILE
	ret nz
	hlcoord 1, 5
	lb bc, 7, 7
	call ClearBox
	farjp AppearUser

BattleAnimCmd_RaiseSub:
	ldh a, [rWBK]
	push af
	ld a, 1 ; unnecessary bankswitch?
	ldh [rWBK], a

	xor a ; BANK(sScratch)
	call OpenSRAM

GetSubstitutePic: ; used only for BANK(GetSubstitutePic)
	ld hl, sScratch
	ld bc, (7 * 7) tiles
.loop
	xor a
	ld [hli], a
	dec bc
	ld a, c
	or b
	jr nz, .loop

	ldh a, [hBattleTurn]
	and a
	jr z, .player

	ld hl, MonsterSpriteGFX + 0 tiles
	ld de, sScratch + (2 * 7 + 5) tiles
	call .CopyTile
	ld hl, MonsterSpriteGFX + 1 tiles
	ld de, sScratch + (3 * 7 + 5) tiles
	call .CopyTile
	ld hl, MonsterSpriteGFX + 2 tiles
	ld de, sScratch + (2 * 7 + 6) tiles
	call .CopyTile
	ld hl, MonsterSpriteGFX + 3 tiles
	ld de, sScratch + (3 * 7 + 6) tiles
	call .CopyTile

	ld hl, vTiles2 tile $00
	ld de, sScratch
	lb bc, BANK(GetSubstitutePic), 7 * 7
	call Request2bpp
	jr .done

.player
	ld hl, MonsterSpriteGFX + 4 tiles
	ld de, sScratch + (2 * 6 + 4) tiles
	call .CopyTile
	ld hl, MonsterSpriteGFX + 5 tiles
	ld de, sScratch + (3 * 6 + 4) tiles
	call .CopyTile
	ld hl, MonsterSpriteGFX + 6 tiles
	ld de, sScratch + (2 * 6 + 5) tiles
	call .CopyTile
	ld hl, MonsterSpriteGFX + 7 tiles
	ld de, sScratch + (3 * 6 + 5) tiles
	call .CopyTile

	ld hl, vTiles4 tile (BATTLE_BACKPIC_TILE - $80)
	ld de, sScratch
	lb bc, BANK(GetSubstitutePic), 6 * 6
	call Get2bppWithVRAMBank1
	ld a, 6
	call UpdateBattleBackpicDimension

.done
	call CloseSRAM

	pop af
	ldh [rWBK], a
	ret

.CopyTile:
	ld bc, 1 tiles
	ld a, BANK(MonsterSpriteGFX)
	jmp FarCopyBytes

BattleAnimCmd_MinimizeOpp:
	ldh a, [rWBK]
	push af
	ld a, 1 ; unnecessary bankswitch?
	ldh [rWBK], a

	xor a ; BANK(sScratch)
	call OpenSRAM
	call GetMinimizePic
	ldh a, [hBattleTurn]
	and a
	jr nz, .enemy
	call Get2bppWithVRAMBank1
	ld a, 6
	call UpdateBattleBackpicDimension
	jr .done
.enemy
	call Request2bpp
.done
	call CloseSRAM

	pop af
	ldh [rWBK], a
	ret

GetMinimizePic:
	ld hl, sScratch
	ld bc, (7 * 7) tiles
.loop
	xor a
	ld [hli], a
	dec bc
	ld a, c
	or b
	jr nz, .loop

	ldh a, [hBattleTurn]
	and a
	jr z, .player

	ld de, sScratch + (3 * 7 + 5) tiles
	call CopyMinimizePic
	ld hl, vTiles2 tile $00
	ld de, sScratch
	lb bc, BANK(GetMinimizePic), 7 * 7
	ret

.player
	ld de, sScratch + (3 * 6 + 4) tiles
	call CopyMinimizePic
	ld hl, vTiles4 tile (BATTLE_BACKPIC_TILE - $80)
	ld de, sScratch
	lb bc, BANK(GetMinimizePic), 6 * 6
	ret

CopyMinimizePic:
	ld hl, MinimizePic
	ld bc, $10
	ld a, BANK(MinimizePic)
	jmp FarCopyBytes

MinimizePic:
INCBIN "gfx/battle/minimize.2bpp"

BattleAnimCmd_Minimize:
	ldh a, [rWBK]
	push af
	ld a, 1 ; unnecessary bankswitch?
	ldh [rWBK], a

	xor a ; BANK(sScratch)
	call OpenSRAM
	call GetMinimizePic
	ld hl, vTiles0 tile $00
	call Request2bpp
	call CloseSRAM

	pop af
	ldh [rWBK], a
	ret

	BattleAnimCmd_SetBgPal:
	xor a
	jr SetBattleAnimPal
BattleAnimCmd_SetObjPal:
	ld a, 1
SetBattleAnimPal:
	; This denotes whether to reference bg pals or obj pals.
	ld b, a

	call GetBattleAnimByte
	ld d, a
	call GetBattleAnimByte
	ld e, a
	ld a, d
	cp PAL_BATTLE_BG_USER
	assert PAL_BATTLE_BG_USER + 1 == PAL_BATTLE_BG_TARGET
	ld a, b

	; User/Target pal handling should always index based on bg pal.
	ld b, 0
	jr z, .UserPal
	jr nc, .TargetPal
	ld b, a
.finish
	call .SetPaletteData
	jmp SetDefaultBGPAndOBP

.UserPal:
	ldh a, [hBattleTurn]
	and a
	jr nz, .EnemyPal
.PlayerPal:
	; Backpic.
	ld d, PAL_BATTLE_BG_PLAYER
	call .SetPaletteData

	; Head. + 8 to reference object palettes.
	ld d, PAL_BATTLE_OB_PLAYER + 8
	jr .finish

.TargetPal:
	ldh a, [hBattleTurn]
	and a
	jr nz, .PlayerPal
.EnemyPal:
	; Frontpic.
	ld d, PAL_BATTLE_BG_ENEMY
	call .SetPaletteData

	; Feet.
	ld d, PAL_BATTLE_OB_ENEMY + 8
	jr .finish

.SetPaletteData:
	push de
	push bc

	; Check if we should reference BG or OBJ pals.
	dec b
	jr nz, .got_pal_target
	ld a, d
	add 8 ; wBGPals + 8 palettes == wOBPals1
	ld d, a

.got_pal_target
	; Get palette to change.
	ld hl, wBGPals1
	ld bc, 1 palettes
	ld a, d
	rst AddNTimes

	; Get palette to set.
	call SwapHLDE
	ld a, l
	inc l
	jr z, .SetDefaultPal
	ld hl, CustomBattlePalettes
	rst AddNTimes

	; Write the palette.
	call FarCopyColorWRAM
.done_setpal
	pop bc
	pop de
	ret

.SetDefaultPal:
	ld b, h
	farcall SetDefaultBattlePalette
	jr .done_setpal

CustomBattlePalettes:
INCLUDE "gfx/battle_anims/custom.pal"

BattleAnimCmd_DropSub:
	ldh a, [rWBK]
	push af
	ld a, BANK(wCurPartySpecies)
	ldh [rWBK], a

	ld a, [wCurPartySpecies]
	push af
	ldh a, [hBattleTurn]
	and a
	jr z, .player

	farcall DropEnemySub
	jr .done

.player
	farcall DropPlayerSub

.done
	pop af
	ld [wCurPartySpecies], a

	pop af
	ldh [rWBK], a
	ret

; Why does beat up needs its own command?
BattleAnimCmd_BeatUp:
	ldh a, [rWBK]
	push af
	ld a, BANK(wCurPartySpecies)
	ldh [rWBK], a

	ld a, [wCurPartySpecies]
	push af

	ld a, [wBattleAnimParam]
	ld [wCurPartySpecies], a

	ldh a, [hBattleTurn]
	and a
	jr z, .player

	;
	ld a, [wBattleMonForm]
	ld [wForm], a
	ld de, vTiles2 tile $00
	predef GetMonFrontpic
	jr .done

.player
	ld a, [wEnemyMonForm]
	ld [wForm], a
	ld de, vTiles2 tile $31
	predef GetMonBackpic

.done
	pop af
	ld [wCurPartySpecies], a
	ld b, SCGB_BATTLE_COLORS
	call GetSGBLayout

	pop af
	ldh [rWBK], a
	ret

BattleAnimCmd_OAMOn:
	xor a
	ldh [hOAMUpdate], a
	ret

BattleAnimCmd_OAMOff:
	ld a, $1
	ldh [hOAMUpdate], a
	ret

BattleAnimCmd_KeepSprites:
	ld hl, wBattleAnimFlags
	set BATTLEANIM_KEEPSPRITES_F, [hl]
	ret

BattleAnimCmd_KeepSpritesAndOAM:
	ld hl, wBattleAnimFlags
	set BATTLEANIM_KEEPSPRITES_F, [hl]
	set BATTLEANIM_KEEPOAM_F, [hl]
	ret

BattleAnimCmd_Sound:
	call GetBattleAnimByte
	ld e, a
	srl a
	srl a
	ld [wSFXDuration], a
	call .GetCryTrack
	maskbits NUM_NOISE_CHANS
	ld [wCryTracks], a

	ld e, a
	ld d, 0
	ld hl, .GetPanning
	add hl, de
	ld a, [hl]
	ld [wStereoPanningMask], a

	call GetBattleAnimByte
	ld e, a
	ld d, 0
	farjp PlayStereoSFX

.GetPanning:
	db $f0, $0f, $f0, $0f

.GetCryTrack:
	ldh a, [hBattleTurn]
	and a
	jr nz, .enemy

	ld a, e
	ret

.enemy
	ld a, e
	xor 1
	ret

BattleAnimCmd_Cry:
	call GetBattleAnimByte
	maskbits NUM_NOISE_CHANS
	ld e, a
	ld d, 0
	ld hl, .CryData
rept 4
	add hl, de
endr

	ldh a, [rWBK]
	push af
	ld a, BANK(wEnemyMon) ; wBattleMon is in WRAM0, but wEnemyMon is in WRAMX
	ldh [rWBK], a

	ldh a, [hBattleTurn]
	and a
	jr nz, .enemy

	ld a, $f0
	ld [wCryTracks], a
	ld a, [wBattleMonSpecies]
	jr .done_cry_tracks

.enemy
	ld a, $0f
	ld [wCryTracks], a
	ld a, [wEnemyMonSpecies]

.done_cry_tracks
	push hl
	call LoadCry
	pop hl
	jr c, .done

	ld a, [hli]
	ld c, a
	ld a, [hli]
	ld b, a

	push hl
	ld hl, wCryPitch
	ld a, [hli]
	ld h, [hl]
	ld l, a
	add hl, bc
	ld a, l
	ld [wCryPitch], a
	ld a, h
	ld [wCryPitch + 1], a
	pop hl

	ld a, [hli]
	ld b, [hl]
	ld c, a
	ld hl, wCryLength
	ld a, [hli]
	ld h, [hl]
	ld l, a
	add hl, bc

	ld a, l
	ld [wCryLength], a
	ld a, h
	ld [wCryLength + 1], a
	ld a, 1
	ld [wStereoPanningMask], a

	farcall _PlayCry

.done
	pop af
	ldh [rWBK], a
	ret

.CryData:
; +pitch, +length
	dw $0000, $00c0
	dw $0000, $0040
	dw $0000, $0000
	dw $0000, $0000

PlayHitSound:
	ld a, [wBattleAfterAnim]
	cp ANIM_ENEMY_DAMAGE - BATTLE_AFTERANIMS
	jr z, .okay
	cp ANIM_PLAYER_DAMAGE - BATTLE_AFTERANIMS
	ret nz

.okay
	ld a, [wTypeModifier]
	and EFFECTIVENESS_MASK
	ret z

	cp EFFECTIVE
	ld de, SFX_DAMAGE
	jr z, .play

	ld de, SFX_SUPER_EFFECTIVE
	jr nc, .play

	ld de, SFX_NOT_VERY_EFFECTIVE

.play
	jmp PlaySFX

BattleAnimAssignPals:
	ldh a, [hCGB]
	and a
	jr nz, .cgb
	ldh a, [hSGB]
	and a
	ld a, %11100000
	jr z, .sgb
	ld a, %11110000

.sgb
	ld [wOBP0], a
	ld a, %11100100
	ld [wBGP], a
	ld [wOBP1], a
	ret

.cgb
	ld a, %11100100
	ld [wBGP], a
	ld [wOBP0], a
	ld [wOBP1], a
	call DmgToCgbBGPals
	lb de, %11100100, %11100100
	jmp DmgToCgbObjPals

ClearBattleAnims::
; Clear animation block
	ld hl, wLYOverrides
	ld bc, wBattleAnimEnd - wLYOverrides
	xor a
	rst ByteFill

	ld hl, wFXAnimID
	ld a, [hli]
	ld c, a
	ld b, [hl]
	call GetBattleAnimPointer
	call BattleAnimAssignPals
	jmp DelayFrame

BattleAnim_RevertPals:
	ld a, [wBattleAnimFlags]
	bit BATTLEANIM_KEEPSPRITES_F, a
	ret nz

	call WaitTop
	ld a, %11100100
	ld [wBGP], a
	ld [wOBP0], a
	ld [wOBP1], a
	call DmgToCgbBGPals
	lb de, %11100100, %11100100
	call DmgToCgbObjPals
	xor a
	ldh [hSCX], a
	ldh [hSCY], a
	call DelayFrame
	ld a, $1
	ldh [hBGMapMode], a
	ret

BattleAnim_SetBGPals:
	ldh [rBGP], a
	ldh a, [hCGB]
	and a
	ret z
	ldh a, [rWBK]
	push af
	ld a, BANK(wBGPals1)
	ldh [rWBK], a
	ld hl, wBGPals2
	ld de, wBGPals1
	ldh a, [rBGP]
	ld b, a
	ld c, 7
	call CopyPals
	ld hl, wOBPals2
	ld de, wOBPals1
	ldh a, [rBGP]
	ld b, a
	ld c, 2
	call CopyPals
	pop af
	ldh [rWBK], a
	ld a, TRUE
	ldh [hCGBPalUpdate], a
	ret

BattleAnim_SetOBPals:
	ldh [rOBP0], a
	ldh a, [hCGB]
	and a
	ret z
	ldh a, [rWBK]
	push af
	ld a, BANK(wOBPals1)
	ldh [rWBK], a
	ld hl, wOBPals2 palette PAL_BATTLE_OB_GRAY
	ld de, wOBPals1 palette PAL_BATTLE_OB_GRAY
	ldh a, [rOBP0]
	ld b, a
	ld c, 2
	call CopyPals
	pop af
	ldh [rWBK], a
	ld a, TRUE
	ldh [hCGBPalUpdate], a
	ret

BattleAnim_UpdateOAM_All:
	xor a
	ld [wBattleAnimOAMPointerLo], a
	ld [wBattlerRowsSkipMask], a
	ld [wBattlerRowsSkipMask + 1], a
; Beside a 7x7 back pic, the sprites standing in for a battler's rows go after every other object,
; so a move's own sprites show in front of them: d = 1 skips them, then d = 2 draws only them.
	ld a, [wBattleBackpicDimension]
	cp 7
	ld d, 0
	jr nz, .got_pass
	inc d
.got_pass
	call .DrawObjects
	ret c
	ld a, d
	and a
	jr z, .clear_rest
	inc d
	call .DrawObjects
	ret c
.clear_rest
	ld a, [wBattleAnimOAMPointerLo]
	ld l, a
	ld h, HIGH(wShadowOAM)
.loop2
	ld a, l
	cp LOW(wShadowOAMEnd)
	ret nc
	xor a
	ld [hli], a
	jr .loop2

.DrawObjects:
; d = 0: every object; 1: all but the battler rows; 2: only the battler rows
	ld hl, wActiveAnimObjects
	ld e, NUM_BATTLE_ANIM_STRUCTS
.loop
	ld a, [hl]
	and a
	jr z, .next
	ld c, l
	ld b, h
	ld a, d
	and a
	jr z, .draw
	call .IsBattlerRowsObject
	ld a, d
	jr z, .rows
	cp 2
	jr z, .next
	jr .draw

.rows
	dec a
	jr z, .next
	call .SetSkipMask
.draw
	push hl
	push de
	call DoBattleAnimFrame
	call BattleAnimOAMUpdate
	pop de
	pop hl
	ret c

.next
	ld bc, BATTLEANIMSTRUCT_LENGTH
	add hl, bc
	dec e
	jr nz, .loop
	and a
	ret

.IsBattlerRowsObject:
; z if the object at bc is a 7x7 back pic's battler rows (the enemy's 2 or 3, or the head's)
	push hl
	ld hl, BATTLEANIMSTRUCT_FRAMESET_ID + 1
	add hl, bc
	ld a, [hld]
	and a
	jr nz, .not_rows
	ld a, [hl]
	cp BATTLE_ANIM_FRAMESET_ENEMYFEET_2ROW
	jr z, .done
	cp BATTLE_ANIM_FRAMESET_ENEMYFEET_3ROW
	jr z, .done
	cp BATTLE_ANIM_FRAMESET_PLAYERHEAD_7X7_2ROW
	jr z, .done
	cp BATTLE_ANIM_FRAMESET_PLAYERHEAD_7X7_3ROW
	jr .done

.not_rows
	or 1 ; nz
.done
	pop hl
	ret

.SetSkipMask:
; Leave out the blank tiles of the stand-in rows at bc: the enemy's, or the back pic's.
	push hl
	ld hl, BATTLEANIMSTRUCT_FRAMESET_ID
	add hl, bc
	ld a, [hl]
	ld hl, wBattlerRowsBlankEnemy
	cp BATTLE_ANIM_FRAMESET_ENEMYFEET_2ROW
	jr z, .got_mask
	cp BATTLE_ANIM_FRAMESET_ENEMYFEET_3ROW
	jr z, .got_mask
	ld hl, wBattlerRowsBlankHead
.got_mask
	ld a, l
	ld [wBattlerRowsSkipMask], a
	ld a, h
	ld [wBattlerRowsSkipMask + 1], a
	pop hl
	ret
	assert NUM_BATTLE_ANIM_FRAMESETS <= $100, "battler row framesets are checked by their low byte"
