SECTION "Stack", WRAM0

wStackBottom::
	ds $100 - 1
wStackTop::
	ds 1


SECTION "Audio RAM", WRAM0

; nonzero if playing
wMusicPlaying:: db

wAudio::
; wChannel1 - wChannel8
for n, 1, NUM_CHANNELS + 1
wChannel{d:n}:: channel_struct wChannel{d:n}
endr

	ds 1

wCurTrackDuty:: db
wCurTrackVolumeEnvelope:: db
wCurTrackFrequency:: dw
wUnusedBCDNumber:: db ; BCD value, dummied out
wCurNoteDuration:: db ; used in MusicE0 and LoadNote

wCurMusicByte:: db
wCurChannel:: db
wVolume::
; corresponds to rAUDVOL
; Channel control / ON-OFF / Volume (R/W)
;   bit 7 - Vin->SO2 ON/OFF
;   bit 6-4 - SO2 output level (volume) (# 0-7)
;   bit 3 - Vin->SO1 ON/OFF
;   bit 2-0 - SO1 output level (volume) (# 0-7)
	db
wSoundOutput::
; corresponds to rAUDTERM
; bit 4-7: ch1-4 so2 on/off
; bit 0-3: ch1-4 so1 on/off
	db
wPitchSweep::
; corresponds to rAUD1SWEEP
; bit 7:   unused
; bit 4-6: sweep time
; bit 3:   sweep direction
; but 0-2: sweep shift
	db

wMusicID:: dw
wMusicBank:: db
wNoiseSampleAddress:: dw
wNoiseSampleDelay:: db
	ds 1
wMusicNoiseSampleSet:: db
wSFXNoiseSampleSet:: db

wLowHealthAlarm::
; bit 7: on/off
; bit 4: pitch
; bit 0-3: counter
	db

wMusicFade::
; fades volume over x frames
; bit 7: fade in/out
; bit 0-5: number of frames for each volume level
; $00 = none (default)
	db
wMusicFadeCount:: db
wMusicFadeID:: dw

	ds 5

wCryPitch:: dw
wCryLength:: dw

wLastVolume:: db
wUnusedMusicF9Flag:: db

wSFXPriority::
; if nonzero, turn off music when playing sfx
	db

	ds 1

wChannel1JumpCondition:: db
wChannel2JumpCondition:: db
wChannel3JumpCondition:: db
wChannel4JumpCondition:: db

wStereoPanningMask:: db

wCryTracks::
; plays only in left or right track depending on what side the monster is on
; both tracks active outside of battle
	db

wSFXDuration:: db
wCurSFX::
; id of sfx currently playing
	db

wAudioEnd::

wMapMusic:: db

wDontPlayMapMusicOnReload:: db


SECTION "WRAM", WRAM0

; nonzero once the battle mon's back pic is in VRAM bank 1, so the battle screen's attributes read
; its cells from there; zero while the trainer's back pic (bank 0) is shown. BATTLE_BACKPIC_IN_BANK1,
; or BATTLE_BACKPIC_IN_BANK1_UNDER_MOVE_INFO while the move menu's info box covers part of it
wBattleBackpicInBank1:: db

; the size, in tiles a side, of the back pic GetMonBackpic last loaded (6 or 7), and of the one the
; battle shows for the player's side (6 while a substitute or Minimize stands in for it)
wBackpicDimension:: db
wBattleBackpicDimension:: db

	ds 1

wBoxAlignment:: db

wInputType::        db
wAutoInputAddress:: dw
wAutoInputBank::    db
wAutoInputLength::  db

wDebugFlags:: db
wGameLogicPaused:: db
wSpriteUpdatesEnabled:: db

wUnusedScriptByte:: db

wMapTimeOfDay:: db

wPalFlags:: db

wFollowerSpriteID:: db
wFollowerPartyNum:: db

wPrinterConnectionOpen:: db
wPrinterOpcode:: db

	ds 1

wDisableTextAcceleration:: db
wPrevLandmark:: db
wCurLandmark:: db
wLandmarkSignTimer:: dw

wLinkMode::
; a LINK_* value for the link type
	db

wScriptVar:: db
wScriptVar2:: db

wPlayerNextMovement:: db
wPlayerMovement:: db

wLinkOtherPlayerGender:: db
	ds 1

wMovementObject::
	db
wMovementDataBank:: db
wMovementDataAddress:: dw
wIndexedMovement2Pointer:: dw

	ds 2

wContinueReadingMovement:: db

UNION
wObjectPriorities:: ds NUM_OBJECT_STRUCTS

NEXTU
wMovementPointer:: dw
	ds 3
wTempObjectCopyMapObjectIndex:: db
wTempObjectCopySprite:: db
wTempObjectCopySpriteVTile:: db
wTempObjectCopyPalette:: db
wTempObjectCopyMovement:: db
wTempObjectCopyRange:: db
wTempObjectCopyX:: db
wTempObjectCopyY:: db
wTempObjectCopyRadius:: db
ENDU

	ds 1

wTileDown::  db
wTileUp::    db
wTileLeft::  db
wTileRight:: db

wTilePermissions::
; set if tile behavior prevents
; you from walking in that direction
; bit 3: down
; bit 2: up
; bit 1: left
; bit 0: right
	db


SECTION "wSpriteAnims", WRAM0

UNION
wSpriteAnimData::

wSpriteAnimDict::
; wSpriteAnimDict pairs keys with values
; keys: SPRITE_ANIM_DICT_* indexes (taken from SpriteAnimObjects)
; values: vTiles0 offsets
	ds NUM_SPRITEANIMDICT_ENTRIES * 2

wSpriteAnimationStructs::
; wSpriteAnim1 - wSpriteAnim10
for n, 1, NUM_SPRITE_ANIM_STRUCTS + 1
; field  0:   index
; fields 1-3: loaded from SpriteAnimObjects
wSpriteAnim{d:n}:: sprite_anim_struct wSpriteAnim{d:n}
endr
wSpriteAnimationStructsEnd::

NEXTU
; mobile data
wMobileWRAM::
wMobileErrorCodeBuffer:: ds 3
wc305:: ds 1
wc306:: ds 1
wc307:: ds 1
wc308:: ds 1
wc309:: ds 1
wc30a:: ds 1
wc30b:: ds 1
wc30c:: ds 1
wc30d:: ds 1
wc30e:: ds 1
wc30f:: ds 1
wc310:: ds 1
wc311:: ds 1
wc312:: ds 1
wc313:: ds 1
wc314:: ds 5
wc319:: db
wc31a:: db
wc31b:: db
wc31c:: db
wc31d:: db
wc31e:: db
wc31f:: db
wc320:: ds 38
wc346:: ds 102
wc3ac:: ds 8
ENDU

wSpriteAnimCount:: db
wCurSpriteOAMAddr:: db

wCurIcon:: db

wCurIconTile:: db
UNION
wSpriteAnimID::
wCurSpriteOAMFlags:: db
NEXTU
wSpriteAnimAddrBackup:: dw
ENDU
wCurAnimVTile:: db
wCurAnimXCoord:: db
wCurAnimYCoord:: db
wCurAnimXOffset:: db
wCurAnimYOffset:: db
wGlobalAnimYOffset:: db
wGlobalAnimXOffset:: db

wSpriteAnimDataEnd::

; mobile data, used by the Battle Tower's level menu
wc3ec:: ds 1
wc3ed:: ds 1
wc3ee:: ds 1
wc3ef:: ds 1
wc3f0:: ds 1
wc3f1:: ds 1
wc3f2:: ds 1
wc3f3:: ds 1
wc3f4:: ds 1
wc3f5:: ds 1
wc3f6:: ds 1
wc3f7:: ds 1
wc3f8:: ds 1
wMobileWRAMEnd::


SECTION "Sprites", WRAM0

wShadowOAM::
; wShadowOAMSprite00 - wShadowOAMSprite39
for n, OAM_COUNT
wShadowOAMSprite{02d:n}:: sprite_oam_struct wShadowOAMSprite{02d:n}
endr
wShadowOAMEnd::


SECTION "Tilemap", WRAM0

wTilemap::
; 20x18 grid of 8x8 tiles
	ds SCREEN_AREA
wTilemapEnd::


; This union spans 480 bytes.
SECTION UNION "Miscellaneous", WRAM0

; box save buffer
; SaveBoxAddress uses this buffer in three steps because it
; needs more space than the buffer can hold.
wBoxPartialData:: ds 480
wBoxPartialDataEnd::


SECTION UNION "Miscellaneous", WRAM0

; the bedroom PC's list of plushes won
wPlushDecoSpecies:: db ; the one chosen
wPlushDecoForm:: db ; the preview's form byte: always the plain one
wPlushDecoSlot:: db ; the preview's slot last loaded: its first OBJ tile, 0 or PLUSH_PREVIEW_SLOT_B
wPlushDecoStateFlags:: db ; wStateFlags as the list opened
wPlushDecoList:: ds 1 + NUM_PLUSH_SPECIES + 1 ; how many, their species indexes, -1


SECTION UNION "Miscellaneous", WRAM0

; battle tower temp struct
wBT_OTTemp:: battle_tower_struct wBT_OTTemp


SECTION UNION "Miscellaneous", WRAM0

; battle data
wBattle::
wEnemyMoveStruct::  move_struct wEnemyMoveStruct
wPlayerMoveStruct:: move_struct wPlayerMoveStruct

wEnemyMonNickname::  ds MON_NAME_LENGTH
wBattleMonNickname:: ds MON_NAME_LENGTH

wBattleMon:: battle_struct wBattleMon

	ds 2

wWildMon:: db
	ds 1

wEnemyTrainerItem1:: db
wEnemyTrainerItem2:: db
wEnemyTrainerBaseReward:: db
wEnemyTrainerAIFlags:: ds 3
wOTClassName:: ds TRAINER_CLASS_NAME_LENGTH

wCurOTMon:: db

wBattleParticipantsNotFainted::
; Bit array.  Bits 0 - 5 correspond to party members 1 - 6.
; Bit set if the mon appears in battle.
; Bit cleared if the mon faints.
; Backed up if the enemy switches.
; All bits cleared if the enemy faints.
	db

wTypeModifier::
; >10: super-effective
;  10: normal
; <10: not very effective
; bit 7: stab
	db

wCriticalHit::
; 0 if not critical
; 1 for a critical hit
; 2 for a OHKO
	db

wAttackMissed::
; nonzero for a miss
	db

wPlayerSubStatus1:: db
wPlayerSubStatus2:: db
wPlayerSubStatus3:: db
wPlayerSubStatus4:: db
wPlayerSubStatus5:: db

wEnemySubStatus1:: db
wEnemySubStatus2:: db
wEnemySubStatus3:: db
wEnemySubStatus4:: db
wEnemySubStatus5:: db

wPlayerRolloutCount:: db
wPlayerConfuseCount:: db
wPlayerToxicCount:: db
wPlayerDisableCount:: db
wPlayerEncoreCount:: db
wPlayerPerishCount:: db
wPlayerFuryCutterCount:: db
wPlayerProtectCount:: db

wEnemyRolloutCount:: db
wEnemyConfuseCount:: db
wEnemyToxicCount:: db
wEnemyDisableCount:: db
wEnemyEncoreCount:: db
wEnemyPerishCount:: db
wEnemyFuryCutterCount:: db
wEnemyProtectCount:: db

wPlayerDamageTaken:: dw
wEnemyDamageTaken::  dw

wBattleReward:: ds 3

wBattleAnimParam:: db

wBattleScriptBuffer:: ds 40

wBattleScriptBufferAddress:: dw

wTurnEnded:: db

wIsConfusionDamage:: db

wPlayerStats::
wPlayerAttack::  dw
wPlayerDefense:: dw
wPlayerSpeed::   dw
wPlayerSpAtk::   dw
wPlayerSpDef::   dw
	ds 1

wEnemyStats::
wEnemyAttack::  dw
wEnemyDefense:: dw
wEnemySpeed::   dw
wEnemySpAtk::   dw
wEnemySpDef::   dw
	ds 1

wPlayerStatLevels::
wPlayerAtkLevel::  db
wPlayerDefLevel::  db
wPlayerSpdLevel::  db
wPlayerSAtkLevel:: db
wPlayerSDefLevel:: db
wPlayerAccLevel::  db
wPlayerEvaLevel::  db
	ds 1

wEnemyStatLevels::
wEnemyAtkLevel::  db
wEnemyDefLevel::  db
wEnemySpdLevel::  db
wEnemySAtkLevel:: db
wEnemySDefLevel:: db
wEnemyAccLevel::  db
wEnemyEvaLevel::  db
	ds 1

wEnemyTurnsTaken::  db
wPlayerTurnsTaken:: db
	ds 1

wPlayerSubstituteHP:: db
wEnemySubstituteHP::  db

wUnusedPlayerLockedMove:: db
	ds 1

wCurPlayerMove:: db
wCurEnemyMove::  db

wLinkBattleRNCount::
; how far through the prng stream
	db

wEnemyItemState:: db
	ds 2
wCurEnemyMoveNum:: db

wEnemyHPAtTimeOfPlayerSwitch:: dw
wPayDayMoney:: ds 3

	ds 1
wEnemyBackupDVs:: dw ; used when enemy is transformed
wAlreadyDisobeyed:: db

wDisabledMove:: db
wEnemyDisabledMove:: db
wWhichMonFaintedFirst:: db

; exists so you can't counter on switch
wLastPlayerCounterMove:: db
wLastEnemyCounterMove:: db

wEnemyMinimized:: db

wAlreadyFailed:: db

wBattleParticipantsIncludingFainted:: db
wBattleLowHealthAlarm:: db
wPlayerMinimized:: db

wPlayerScreens::
; bit
; 0 spikes
; 1
; 2 safeguard
; 3 light screen
; 4 reflect
; 5-7 unused
	db

wEnemyScreens::
; see wPlayerScreens
	db

wPlayerSafeguardCount:: db
wPlayerLightScreenCount:: db
wPlayerReflectCount:: db
	ds 1

wEnemySafeguardCount:: db
wEnemyLightScreenCount:: db
wEnemyReflectCount:: db
	ds 1

	ds 1

wBattleWeather::
; 00 normal
; 01 rain
; 02 sun
; 03 sandstorm
; 04 rain stopped
; 05 sunliight faded
; 06 sandstorm subsided
	db

wWeatherCount::
; # turns remaining
	db

wLoweredStat:: db
wEffectFailed:: db
wFailedMessage:: db
wEnemyGoesFirst:: db

wPlayerIsSwitching:: db
wEnemyIsSwitching::  db

wPlayerUsedMoves::
; add a move that has been used once by the player
; added in order of use
	ds NUM_MOVES

wEnemyAISwitchScore:: db
wEnemySwitchMonParam:: db
wEnemySwitchMonIndex:: db
wTempLevel:: db
wLastPlayerMon:: db
wLastPlayerMove:: db
wLastEnemyMove:: db

wPlayerFutureSightCount:: db
wEnemyFutureSightCount:: db

wGivingExperienceToExpShareHolders:: db

wBackupEnemyMonBaseStats:: ds NUM_EXP_STATS
wBackupEnemyMonCatchRate:: db
wBackupEnemyMonBaseExp:: db

wPlayerFutureSightDamage:: dw
wEnemyFutureSightDamage:: dw
wPlayerRageCounter:: db
wEnemyRageCounter:: db

wBeatUpHitAtLeastOnce:: db

wPlayerTrappingMove:: db
wEnemyTrappingMove:: db
wPlayerWrapCount:: db
wEnemyWrapCount:: db
wPlayerCharging:: db
wEnemyCharging:: db

wBattleEnded:: db

wWildMonMoves:: ds NUM_MOVES
wWildMonPP:: ds NUM_MOVES

wAmuletCoin:: db

wSomeoneIsRampaging:: db

wPlayerJustGotFrozen:: db
wEnemyJustGotFrozen:: db

; screen column of the enemy trainer pic, while it uses extra palettes (0 otherwise)
wEnemyTrainerPicCol:: db
wBattleEnd::


SECTION UNION "Miscellaneous", WRAM0

; link patch lists
wPlayerPatchLists:: ds SERIAL_PATCH_LIST_LENGTH
wOTPatchLists:: ds SERIAL_PATCH_LIST_LENGTH


SECTION UNION "Miscellaneous", WRAM0

; mobile
wMobileTransferData:: ds 480


SECTION UNION "Miscellaneous", WRAM0

; This union spans 200 bytes.
UNION
; timeset temp storage
wTimeSetBuffer::
	ds 20
wInitHourBuffer:: db
	ds 9
wInitMinuteBuffer:: db
	ds 19
wTimeSetBufferEnd::

NEXTU
; hall of fame temp struct
wHallOfFameTemp:: hall_of_fame wHallOfFameTemp

NEXTU
; odd egg
wOddEgg:: party_struct wOddEgg
wOddEggName:: ds MON_NAME_LENGTH
wOddEggOT:: ds NAME_LENGTH

NEXTU
; debug animation viewer (engine/debug/anim_viewer.asm)
wDebugAnimEntry:: dw ; which animation in the viewer's list
wDebugAnimParam:: db ; wBattleAnimParam to play it with
wDebugAnimSides:: db ; DEBUG_ANIM_SIDES_* constant

NEXTU
; debug tileset color picker
wDebugLightTileColor:: ds 2
wDebugDarkTileColor::  ds 2
wDebugBlackTileColor:: ds 2

NEXTU
wMobileMon::       party_struct wMobileMon
wMobileMonOT::     ds NAME_LENGTH_JAPANESE - 1
wMobileMonNick::   ds NAME_LENGTH_JAPANESE - 1
wMobileMonMail::   mailmsg_jp wMobileMonMail

NEXTU
wc608:: ds 7
wc688:: ds 2
wc68a:: ds 15
ENDU

; This union spans 280 bytes.
UNION
; pokedex
wPokedexDataStart::
wDexListingScrollOffset:: dw ; offset of the first displayed entry from the start
wDexListingCursor:: db ; Dex cursor
wDexListingEnd:: dw ; Last mon to display
wDexListingHeight:: db ; number of entries displayed at once in the dex listing
wCurDexMode:: db ; Pokedex Mode
wDexSearchMonType1:: db ; first type to search
wDexSearchMonType2:: db ; second type to search
wDexSearchResultCount:: dw
wDexArrowCursorPosIndex:: db
wDexArrowCursorDelayCounter:: db
wDexArrowCursorBlinkCounter:: db
wDexSearchSlowpokeFrame:: db
wUnlockedUnownMode:: db
wDexCurUnownIndex:: db
wDexUnownCount:: db
wDexConvertedMonType:: db ; mon type converted from dex search mon type
wDexListingScrollOffsetBackup:: dw
wDexListingCursorBackup:: db
wBackupDexListingCursor:: db
wBackupDexListingPage:: dw
wDexCurLocation:: db
wPokedexStatus:: db
wPokedexDisplayNumber:: dw
wDexLastSeenIndex:: db ; index into wPokedexSeen containing the last non-zero value
wDexLastSeenValue:: db ; value at index
wDexTempCounter:: dw
wPokedexDataEnd::

wPrevDexEntry:: dw
wPrevDexEntryBackup:: dw
wPrevDexEntryJumptableIndex:: db

wPokedexNameBuffer:: ds MON_NAME_LENGTH

wPokedexEntryType:: db ; DEXENTRY_* constant
wPokedexEntryPageNum:: db
wPokedexEvoStage2:: db
wPokedexEvoStage3:: db
wPokedexDisplayForm:: db ; form byte the entry screen draws with
wPokedexViewForm:: db ; the form the PICS page shows; 0 everywhere else
wPokedexAltCaught:: db ; TRUE if the selected species has been caught as an alternate shiny
wPokedexFormCount:: db ; the PICS page's form label: how many forms the species has,
wPokedexFormsShown:: db ; how many of them the dex may show,
wPokedexFormPlace:: db ; and where the one shown falls among those
wPokedexPageFlags:: db
wPokedexScratch:: ds 3
wPokedexWeight:: dw
wPokedexAreaSpecies:: dw
wPokedexAreaMode:: db
wPokedexAreaRegion:: db
wPokedexAreaTries:: db
wPokedexAreaGroup:: db
wPokedexAreaPrev:: db
wPokedexAreaSum:: db
wPokedexAreaThreshold:: db
wPokedexAreaFormat:: db
wPokedexAreaMap:: dw ; map group and number
wPokedexAreaNamePtr:: dw
wPokedexAreaNestEnd:: dw
wPokedexAreaValues:: ds 3
wPokedexAreaBuffer:: ds POP_DATA_LENGTH
wPokedexPartyMode:: db ; TRUE when the party menu opened the entry screen: the list is the party
	ds 220 - 27 - POP_DATA_LENGTH

NEXTU
; pokegear
wPokegearPhoneDisplayPosition:: db
wPokegearPhoneCursorPosition:: db
wPokegearPhoneScrollPosition:: db
wPokegearPhoneSelectedPerson:: db
wPokegearPhoneSubmenuCursor:: db
wPokegearPhoneMaxContact:: db ; number of contacts - 1
wPokegearMapCursorObjectPointer:: dw
wPokegearMapCursorLandmark:: db
wPokegearMapPlayerIconLandmark:: db
wPokegearRadioChannelBank:: db
wPokegearRadioChannelAddr:: dw
wPokegearRadioMusicPlaying:: db
wPokegearMapCanFly:: db ; TRUE if the map can fly the player to a visited town

; The Pokegear map's and the Fly map's views. The Fly map uses these too: nothing else in this
; union is in use while it's open.
wMapIconView:: db ; MAP_VIEW_* constant: what SELECT has the map showing
wMapRegionScroll:: db ; MAP_SCROLL_* constant: whether, and which way, the next map drawn slides in
wMapScrollHeaderRows:: db ; how many rows at the top hold still through the slide
wMapScrollHeaderLastLine:: db ; scratch for MapRegionScroll_Slide
wMapTrainerIconCount:: db
UNION
wMapTrainerIcons:: ds MAX_MAP_TRAINER_ICONS * MAP_TRAINER_ICON_LENGTH ; sorted north to south
NEXTU
; the JUGGLER card (engine/pokegear/juggler.asm), whose state the map card's icons don't need: the
; map card makes them each time it opens, and the JUGGLER card starts afresh
wJugglerMode:: db ; JUGGLER_DEMO, JUGGLER_PLAYING or JUGGLER_OVER
wJugglerHands:: db ; 0: left hand outer, right inner; 1: both middle; 2: left inner, right outer
wJugglerTurn:: db ; the arc whose ball moves next: 0 inner, 1 middle, 2 outer
wJugglerTimer:: db ; frames to the next move
wJugglerBallPos:: ds NUM_JUGGLER_ARCS ; each arc's ball: 0 its left catch spot; -1 dropped
wJugglerBallDir:: ds NUM_JUGGLER_ARCS ; 1 to the right, -1 to the left
wJugglerScore:: dw
wJugglerHighScore:: dw
wJugglerMiss:: db ; 0, JUGGLER_MISS_LEFT or JUGGLER_MISS_RIGHT
wJugglerCrashFrame:: db ; how far through the crash's loop, after a drop
wJugglerDigits:: ds JUGGLER_DIGIT_CELLS ; what each digit cell shows
ENDU
wMapTrainerSpriteCount:: db
wMapTrainerSprites:: ds MAX_MAP_TRAINER_SPRITES ; the overworld sprites loaded, in tile order
wMapTrainerPages:: db
wMapTrainerPinnedLandmark:: db ; the player's landmark, whose trainers are on every page; -1 if none
wMapTrainerShownTurn:: db ; the wMapIconTurn that wMapTrainersShown was made for
wMapTrainerTurnPage:: db ; scratch for MapTrainers_ShowTurn: this turn's page
wMapTrainerTurnRound:: db ; scratch for MapTrainers_ShowTurn: how often that page came round before
wMapTrainerPlayerAside:: db ; scratch for MapTrainers_ShowTurn: a trainer has the player's landmark
wMapTrainersShownCount:: db
wMapTrainersShown:: ds MAX_MAP_TRAINERS_SHOWN * 4 ; each icon's OAM y, x, tile and attributes

; a line of small-font text on its way to VRAM (SmallFont_DrawLines), for the map and JUGGLER cards
wSmallFontLineTiles:: db ; a line's tiles
wSmallFontGlyphs:: ds SMALL_FONT_LINE_TILES * 2
wSmallFontLine:: ds SMALL_FONT_LINE_TILES * TILE_1BPP_SIZE

NEXTU
; trade
wPlayerTrademon:: trademon wPlayerTrademon
wOTTrademon::     trademon wOTTrademon
wTradeAnimAddress:: dw
wLinkPlayer1Name:: ds NAME_LENGTH
wLinkPlayer2Name:: ds NAME_LENGTH
wLinkTradeSendmonSpecies:: db
wLinkTradeGetmonSpecies::  db
wLinkTradeSendmonForm::    db
wLinkTradeGetmonForm::     db

NEXTU
; naming screen
wNamingScreenDestinationPointer:: dw
wNamingScreenCurNameLength:: db
wNamingScreenMaxNameLength:: db
wNamingScreenType:: db
wNamingScreenCursorObjectPointer:: dw
wNamingScreenLastCharacter:: db
wNamingScreenStringEntryCoord:: dw

NEXTU
; slot machine
wSlots::
wReel1:: slot_reel wReel1
wReel2:: slot_reel wReel2
wReel3:: slot_reel wReel3
wReel1Stopped:: ds 3
wReel2Stopped:: ds 3
wReel3Stopped:: ds 3
wSlotBias:: db
wSlotBet:: db
wFirstTwoReelsMatching:: db
wFirstTwoReelsMatchingSevens:: db
wSlotMatched:: db
wCurReelStopped:: ds 3
wPayout:: dw
wCurReelXCoord:: db
wCurReelYCoord:: db
	ds 2
wSlotBuildingMatch:: db
wSlotsDataEnd::
	ds 28
wSlotsEnd::

NEXTU
; card flip
wDeck:: ds CARDFLIP_DECK_SIZE
wCardFlipNumCardsPlayed:: db
wCardFlipFaceUpCard:: db
wDiscardPile:: ds CARDFLIP_DECK_SIZE

; beta poker game
wBetaPokerSGBPals:: dw
	ds 1
wBetaPokerSGBAttr:: db
wBetaPokerSGBCol:: db
wBetaPokerSGBRow:: db

NEXTU
; the crane game
wCraneStock:: ds CRANE_SLOTS * CRANE_SLOT_LENGTH ; the plushes, then the item ball
wCraneDrops:: db ; drops left of the credit
wCraneX:: db ; the claw's left edge, in pixels on screen
wCraneY:: db ; its top edge
wCraneDir:: db ; 1 or -1, as it sweeps
wCraneHeld:: db ; the stock slot it holds, + 1; 0 for none
wCraneTimer:: db
wCraneClosed:: db ; TRUE while the claw is closed
wCraneResult:: db ; the slot won this drop, + 1; 0 for a miss
wCraneForm:: db ; scratch: a plush's form byte, for its icon's colors
wCranePlushY:: db ; the held plush's top edge, in pixels on screen
wCraneBeltTimer:: db ; frames to the belt's next pixel
wCraneWheelTimer:: db ; the belt's pixels to the wheels' next trade
wCraneWheelTile:: db ; the wheel's tile id
wCraneBar:: db ; what A and B do (CRANE_BAR_*)
wCraneMascot:: db ; how the mascot takes the last drop (CRANE_MASCOT_*)
wCraneMascotLast:: db ; its state at the last frame, to start over when it changes
wCraneMascotTime:: db ; frames into its animation
wCraneMascotFrame:: db ; the frame shown, -1 for none yet
wCraneMessage:: ds SCREEN_WIDTH * 2 + 4 ; the row of text, then "@"
wCraneButtonCells:: ds 2 ; the row's cells for the A and B buttons, CRANE_NO_BUTTON for none
wCraneLeadingZero:: db ; scratch: TRUE while a counter's digits are leading zeros
wCraneBin:: db ; the stock slot in the bin, + 1; 0 for none

NEXTU
; blackjack
wBlackjackDeck:: ds BLACKJACK_SHOE_SIZE ; the shoe; each card is suit << 4 | rank
wBlackjackDeckPos:: db ; the next card to deal
wBlackjackPlayerHand:: ds BLACKJACK_MAX_HAND
wBlackjackPlayerCount:: db
wBlackjackDealerHand:: ds BLACKJACK_MAX_HAND
wBlackjackDealerCount:: db
wBlackjackHoleHidden:: db ; TRUE while the dealer's second card is face down
wBlackjackBet:: db
wBlackjackPayout:: db ; coins handed back at the end of the hand, the bet included
wBlackjackWinnings:: db ; what the player is up, for the result text
wBlackjackCardIndex:: db ; scratch for drawing a hand
wBlackjackCardTiles:: ds 4 * 6 ; scratch: one card's tiles
wBlackjackBar:: db ; what the bottom bar shows (BJBAR_*)
wBlackjackBetChoice:: db ; the bet window's item last picked, where its cursor starts
wBlackjackStreak:: db ; hands won in a row since sitting down, up to BLACKJACK_LUCKY_EGG_STREAK
; a card sliding in
wBlackjackSlideX:: db ; its left edge on screen, in pixels
wBlackjackSlideY:: db ; its top edge, in pixels (negative above the screen)
wBlackjackSlideDistX:: db ; how far it travels left
wBlackjackSlideDistY:: db ; how far it travels down
wBlackjackSlideAccX:: db ; the fraction of a pixel moved so far, in steps of 1 / BJ_SLIDE_FRAMES
wBlackjackSlideAccY:: db
wBlackjackSlidePalette:: db
wBlackjackFlipFacePalette:: db ; the hole card's own, for the flip's face side
wBlackjackFlipAttributes:: db ; scratch: a flip frame's sprites' attributes
; the sidebar
wBlackjackMeowth:: db ; MEOWTH_*
wBlackjackMeowthFrame:: db ; the frame on screen, or -1 for none yet
wBlackjackMeowthLastState:: db ; the state whose animation is playing
wBlackjackMeowthTime:: db ; frames into its animation
wBlackjackMeowthClock:: db ; hVBlankCounter at the last call
wBlackjackSidebarLine:: ds 5 * 2 ; scratch: a line of text in the normal font's characters
wBlackjackSidebarValue:: db ; scratch: a one-byte number to print
wBlackjackSidebarDest:: dw ; scratch: where the next tiles of small text go
wBlackjackArtPointer:: dw ; scratch: the sidebar art behind them
wBlackjackArtCell:: dw ; scratch: the next cell of sidebar.tilemap behind them
wBlackjackSidebarWhite:: db ; scratch: TRUE to draw them in white, not black
wBlackjackSidebarNudgeX:: db ; scratch: pixels to nudge them right (-1: left)
wBlackjackSidebarNudgeY:: db ; scratch: pixels to nudge them down
wBlackjackFieldTiles:: db ; scratch: how many tiles they take
wBlackjackFieldCells:: db ; scratch: the width of a centred number's field
wBlackjackRegion:: ds 6 * 5 * 2 ; the screen's tiles, then attributes, where the message box meets the sidebar
wBlackjackGlyphLeft:: db ; scratch: drawing a tile of small text
wBlackjackGlyphRight:: db
; the title screen
wBlackjackTitleDeck:: db ; the deck shown, then played with
wBlackjackTitleMusic:: db ; the music playing, then carried on at the table (BJ_MUSIC_*)
wBlackjackTitleOption:: db ; the option highlighted (BJ_TITLE_OPTION_*)
wBlackjackTitleDecks:: db ; TRUE when more than one deck is unlocked, so DECK shows
wBlackjackTitleShift:: db ; how many pixels down the felt has moved, wrapping at its pattern's height
wBlackjackTitleSet:: db ; which copy of the moving tiles is on screen: 0 in vTiles2, 1 in vTiles0
wBlackjackTitleClock:: db ; frames to the felt's next step
wBlackjackTitleMeowth:: db ; the logo's Meowth: which of its two frames is on screen
wBlackjackTitleMeowthClock:: db ; frames to its other frame
wBlackjackTitleCount:: db ; scratch
wBlackjackTitleLine:: ds 16 ; scratch: the deck's or the music's line of text
wBlackjackTitleLineEnd::

NEXTU
; unused memory game
wMemoryGameCards:: ds 9 * 5
wMemoryGameCardsEnd::
wMemoryGameLastCardPicked:: db
wMemoryGameCard1:: db
wMemoryGameCard2:: db
wMemoryGameCard1Location:: db
wMemoryGameCard2Location:: db
wMemoryGameNumberTriesRemaining:: db
wMemoryGameLastMatches:: ds 5
wMemoryGameCounter:: db
wMemoryGameNumCardsMatched:: db

NEXTU
; unown puzzle
wPuzzlePieces:: ds 6 * 6

NEXTU
; mobile data
wc6d0:: ds 56
wc708:: db
wc709:: db
wc70a:: db
wc70b:: db
wc70c:: db
wc70d:: db
wc70e:: db
wc70f:: db
wc710:: db
wc711:: db
wc712:: ds 7
wc719:: ds 53
wc7d0:: ds 1
wc7d1:: ds 1
wc7d2:: ds 1
wc7d3:: ds 2
ENDU


SECTION UNION "Overworld Map", WRAM0

; overworld map blocks
wOverworldMapBlocks:: ds 1300
wOverworldMapBlocksEnd::


SECTION UNION "Overworld Map", WRAM0

; GB Printer data
wGameboyPrinterRAM::
wGameboyPrinter2bppSource:: ds 40 tiles
wGameboyPrinter2bppSourceEnd::
wUnusedGameboyPrinterSafeCancelFlag:: db
wPrinterRowIndex:: db

; Printer data
wPrinterData:: ds 4
wPrinterChecksum:: dw
wPrinterHandshake:: db
wPrinterStatusFlags::
; bit 7: set if error 1 (battery low)
; bit 6: set if error 4 (too hot or cold)
; bit 5: set if error 3 (paper jammed or empty)
; if this and the previous byte are both $ff: error 2 (connection error)
	db

wHandshakeFrameDelay:: db
wPrinterSerialFrameDelay:: db
wPrinterSendByteOffset:: dw
wPrinterSendByteCounter:: dw

; tilemap backup?
wPrinterTilemapBuffer:: ds SCREEN_AREA
wPrinterStatus:: db
	ds 1
; High nibble is for margin before the image, low nibble is for after.
wPrinterMargins:: db
wPrinterExposureTime:: db
	ds 16
wGameboyPrinterRAMEnd::


SECTION UNION "Overworld Map", WRAM0

; bill's pc data

	; LCD hblank code block. Labels are defined as part of the code.
	ds $de
	assert BillsPC_LCDCode.End - BillsPC_LCDCode == @ - STARTOF("Overworld Map")

; If you change ordering of this, remember to fix LCD hblank code too.
; Note that (as of when comment was written), hblank can't always keep up
; if doing 4 pals in one go during party shifting.
wBillsPC_CurPals::
wBillsPC_CurPartyPals:: ds 2 * 2 * 2 ; 2 bytes per color, 2 colors, 2 mons
wBillsPC_CurMonPals:: ds 2 * 2 * 4 ; 2 bytes per color, 2 colors, 4 mons

; Stores palettes used for party+box.
wBillsPC_PalList::
wBillsPC_PokepicPal:: ds 2 * 2 * 1

	ds 2 * 2 * 1 ; unused BG3 for shiny+pokerus icons

wBillsPC_MonPals1:: ds 2 * 2 * 4

	ds 2 * 2 * 2 ; unused row2 BG2-3

wBillsPC_MonPals2:: ds 2 * 2 * 4
wBillsPC_PartyPals3:: ds 2 * 2 * 2
wBillsPC_MonPals3:: ds 2 * 2 * 4
wBillsPC_PartyPals4:: ds 2 * 2 * 2
wBillsPC_MonPals4:: ds 2 * 2 * 4
wBillsPC_PartyPals5:: ds 2 * 2 * 2
wBillsPC_MonPals5:: ds 2 * 2 * 4

; Species lists
wBillsPC_PartyList:: ds 6
wBillsPC_BoxList:: ds 20

wBillsPC_HeldIcon:: db
wBillsPC_QuickIcon:: db

; Cursor data
wBillsPC_CursorItem:: db ; what item is selected.
wBillsPC_CursorPos:: db ; 0-3 * 4*row, row 0 is title. Bit 7 means in party.
wBillsPC_CursorHeldBox:: db ; 0 for party, 1-16 otherwise
wBillsPC_CursorHeldSlot:: db ; 0 for nothing held, or 1-20 (1-6 if party)
wBillsPC_CursorDestBox:: db ; 0 for party, 1-16 otherwise
wBillsPC_CursorDestSlot:: db ; 0 for release, or 1-20 (1-6 if party)
wBillsPC_CursorMode:: db ; 0 for regular mode (red), 1 for swap mode (blue), 2 for item mode (green)
wBillsPC_CursorAnimFlag:: db ; manage cursor behaviour

; Quick-move sprite data
wBillsPC_QuickFrom::
wBillsPC_QuickFromBox:: db
wBillsPC_QuickFromSlot:: db
wBillsPC_QuickFromX:: db
wBillsPC_QuickFromY:: db

wBillsPC_QuickTo::
wBillsPC_QuickToBox:: db
wBillsPC_QuickToSlot:: db
wBillsPC_QuickToX:: db
wBillsPC_QuickToY:: db
wBillsPC_QuickFrames:: db

wBillsPC_ApplyThemePals:: db ; used by _CGB_BillsPC

	ds 2

wBillsPC_Blank2bppTiles::
; Since we need GDMA for fast blank copy, reserve blank tiles here.
	ds 4 tiles
wBillsPC_ItemVWF:: ds 10 tiles


SECTION UNION "Overworld Map", WRAM0

; Hall of Fame data
wHallOfFamePokemonList:: hall_of_fame wHallOfFamePokemonList


SECTION UNION "Overworld Map", WRAM0

; raw link data
wLinkData:: ds 1300
wLinkDataEnd::


SECTION UNION "Overworld Map", WRAM0

; link data members
wLinkPlayerName:: ds NAME_LENGTH
wLinkPartyCount:: db
wLinkPartySpecies:: ds PARTY_LENGTH
wLinkPartyEnd:: db ; older code doesn't check PartyCount

UNION
; link player data
wLinkPlayerData::
; wLinkPlayerPartyMon1 - wLinkPlayerPartyMon6
for n, 1, PARTY_LENGTH + 1
wLinkPlayerPartyMon{d:n}:: party_struct wLinkPlayerPartyMon{d:n}
endr

wLinkPlayerPartyMonOTs::
; wLinkPlayerPartyMon1OT - wLinkPlayerPartyMon6OT
for n, 1, PARTY_LENGTH + 1
wLinkPlayerPartyMon{d:n}OT:: ds NAME_LENGTH
endr

wLinkPlayerPartyMonNicknames::
; wLinkPlayerPartyMon1Nickname - wLinkPlayerPartyMon6Nickname
for n, 1, PARTY_LENGTH + 1
wLinkPlayerPartyMon{d:n}Nickname:: ds MON_NAME_LENGTH
endr

NEXTU
; time capsule party data
wTimeCapsulePlayerData::
; wTimeCapsulePartyMon1 - wTimeCapsulePartyMon6
for n, 1, PARTY_LENGTH + 1
wTimeCapsulePartyMon{d:n}:: red_party_struct wTimeCapsulePartyMon{d:n}
endr

wTimeCapsulePartyMonOTs::
; wTimeCapsulePartyMon1OT - wTimeCapsulePartyMon6OT
for n, 1, PARTY_LENGTH + 1
wTimeCapsulePartyMon{d:n}OT:: ds NAME_LENGTH
endr

wTimeCapsulePartyMonNicknames::
; wTimeCapsulePartyMon1Nickname - wTimeCapsulePartyMon6Nickname
for n, 1, PARTY_LENGTH + 1
wTimeCapsulePartyMon{d:n}Nickname:: ds MON_NAME_LENGTH
endr

ENDU


SECTION UNION "Overworld Map", WRAM0

; link data prep
	ds 1000
wCurLinkOTPartyMonTypePointer:: dw

wLinkOTPartyMonTypes::
; wLinkOTPartyMon1Type - wLinkOTPartyMon6Type
for n, 1, PARTY_LENGTH + 1
wLinkOTPartyMon{d:n}Type:: dw
endr


SECTION UNION "Overworld Map", WRAM0

; link mail data
	ds 500
wLinkPlayerMail::
wLinkPlayerMailPreamble:: ds SERIAL_MAIL_PREAMBLE_LENGTH
wLinkPlayerMailMessages:: ds (MAIL_MSG_LENGTH + 1) * PARTY_LENGTH
wLinkPlayerMailMetadata:: ds (MAIL_STRUCT_LENGTH - (MAIL_MSG_LENGTH + 1)) * PARTY_LENGTH
wLinkPlayerMailPatchSet:: ds 100 + SERIAL_PATCH_PREAMBLE_LENGTH
wLinkPlayerMailEnd::
	ds 10
wLinkOTMail::
wLinkOTMailMessages:: ds (MAIL_MSG_LENGTH + 1) * PARTY_LENGTH
wLinkOTMailMetadata:: ds (MAIL_STRUCT_LENGTH - (MAIL_MSG_LENGTH + 1)) * PARTY_LENGTH
wLinkOTMailPatchSet:: ds 100 + SERIAL_PATCH_PREAMBLE_LENGTH
wLinkOTMailPadding:: ds SERIAL_MAIL_PREAMBLE_LENGTH
wLinkOTMailEnd::
	ds 10


SECTION UNION "Overworld Map", WRAM0

; received link mail data
	ds 500
wLinkReceivedMail:: ds MAIL_STRUCT_LENGTH * PARTY_LENGTH
wLinkReceivedMailEnd:: db


SECTION UNION "Overworld Map", WRAM0

; mystery gift data
wMysteryGiftStaging:: ds 80

UNION
wMysteryGiftTrainer:: ds 1 + (1 + 1 + NUM_MOVES) * PARTY_LENGTH + 1
wMysteryGiftTrainerEnd::

NEXTU
wNameCardData:: ds NAME_LENGTH + 2 + 2 + 1 + 8 + 12
wNameCardDataEnd::

NEXTU
wMysteryGiftCardHolderName:: ds PLAYER_NAME_LENGTH
ENDU

	ds 138

wMysteryGiftPartnerData::
wMysteryGiftPartnerGameVersion:: db
wMysteryGiftPartnerID:: dw
wMysteryGiftPartnerName:: ds NAME_LENGTH
wMysteryGiftPartnerDexCaught:: db
wMysteryGiftPartnerSentDeco:: db
wMysteryGiftPartnerWhichItem:: db
wMysteryGiftPartnerWhichDeco:: db
wMysteryGiftPartnerBackupItem:: db
	ds 1
wMysteryGiftPartnerDataEnd::

	ds 60

wMysteryGiftPlayerData::
wMysteryGiftPlayerGameVersion:: db
wMysteryGiftPlayerID:: dw
wMysteryGiftPlayerName:: ds NAME_LENGTH
wMysteryGiftPlayerDexCaught:: db
wMysteryGiftPlayerSentDeco:: db
wMysteryGiftPlayerWhichItem:: db
wMysteryGiftPlayerWhichDeco:: db
wMysteryGiftPlayerBackupItem:: db
	ds 1
wMysteryGiftPlayerDataEnd::


SECTION UNION "Overworld Map", WRAM0

	ds $200

; mystery gift data
wUnusedMysteryGiftStagedDataLength:: db
wMysteryGiftMessageCount:: db
wMysteryGiftStagedDataLength:: db


SECTION UNION "Overworld Map", WRAM0

	ds $200

; blank credits tile buffer
wCreditsBlankFrame2bpp:: ds 4 * 4 tiles
wCreditsBlankFrame2bppEnd::


SECTION UNION "Overworld Map", WRAM0

; mobile
wc807:: db
wc821:: db
wc822:: db
wc981:: db
wc982:: db
wc983:: dw
wc986:: db
wc987:: db
wMobileAPIIndex:: db
wcc60:: ds 1
wcc61:: ds 1
wcc62:: ds 2
wccb4:: ds 1
wccb5:: ds 3


SECTION "Vermilion Port Truck", WRAM0

; How many times the truck has been read since Vermilion Port was entered
wVermilionPortTruckPresses:: db


SECTION "Swarm Moves", WRAM0

; The move a swarm's grass or surf mon knows on top of its level-up moves, NO_MOVE for none. Set by
; ApplySwarmToWildSlot and used up by LoadEnemyMon.
wTempWildMonMove:: dw
; The wandering-mon roll's copy of the swarm's move, beside wOverworldMonSwarmSpecies and -Form.
wOverworldMonSwarmMove:: dw


SECTION "Moped Ramp", WRAM0

; Tiles ridden on the moped since the player last stood still, holding at full speed. Picks the
; moped's speed: it starts slow and builds up. Not saved, so continuing starts slow.
wMopedRampTiles:: db
; Full-speed tiles left after letting go of B: built up, the moped needs B held for full speed,
; and coasts on for these before dropping to the bike's speed.
wMopedCoastTiles:: db


SECTION "Alt Shiny Colors", WRAM0

; The alternate shiny colors GetMonNormalOrShinyPalettePointer last looked up, copied out of
; AltShinyPalettes's bank so a palette read from any bank finds them.
wAltShinyColors:: ds 2 * COLOR_SIZE


SECTION "Form Colors", WRAM0

; The per-form palette row GetMonNormalOrShinyPalettePointer last looked up, normal colors then
; shiny, copied out of CosmeticFormPalettes's bank so a palette read from any bank finds them.
wFormColors:: ds 2 * 2 * COLOR_SIZE


SECTION "Video", WRAM0

UNION
; bg map
wBGMapBuffer::    ds 2 * SCREEN_WIDTH
wBGMapPalBuffer:: ds 2 * SCREEN_WIDTH
wBGMapBufferPointers:: ds 20 * 2
wBGMapBufferEnd::

NEXTU
; credits
wCreditsPos:: dw
wCreditsTimer:: db

NEXTU
; mobile data
wMobileMonSpeciesPointer:: dw
wMobileMonStructPointer:: dw
wMobileMonOTPointer:: dw
wMobileMonNicknamePointer:: dw
wMobileMonMailPointer:: dw

NEXTU
; more mobile data
wcd21:: ds 1
wcd23:: ds 1
wcd24:: ds 1
wMobileCommsJumptableIndex:: ds 1
wcd26:: ds 1
wcd27:: ds 1
wcd28:: ds 1
wcd29:: ds 1

wMobileMonIndex::
wMobileMonMiscSpecies::
wcd2a:: db

UNION
wTempOddEggNickname:: ds MON_NAME_LENGTH
NEXTU
wcd2b:: ds 1
wcd2c:: ds 1
wcd2d:: ds 1
wcd2e:: ds 1
wcd2f:: ds 1
wcd30:: ds 1
wcd31:: ds 1
wcd32:: ds 1
wcd33:: ds 1
wcd34:: ds 1
ENDU

; current time for link/mobile?
wcd36:: db ; hours
wcd37:: db ; mins
wcd38:: db ; secs

wcd39:: ds 1
wBattleTowerRoomMenu2JumptableIndex:: ds 1
wcd42:: ds 1
wcd43:: ds 1

; some sort of timer in link battles
wMobileInactivityTimerMinutes:: db ; mins
wMobileInactivityTimerSeconds:: db ; secs
wMobileInactivityTimerFrames:: db ; frames
wcd47:: ds 1

	ds 1

wBTTempOTSprite::
wcd49:: db

wcd4a:: ds 1
wcd4b:: ds 1

wcd4c:: db
wcd4d:: db

wcd4e:: ds 1
wcd4f:: ds 1
wcd50:: ds 1
wcd51:: ds 1
wcd52:: ds 1

wcd53:: ds 1
wcd54:: ds 1
wcd55:: ds 1
wcd56:: ds 1
wcd57:: ds 1
wcd58:: ds 1
wcd65:: ds 1
wcd66:: ds 1
wcd67:: ds 1
wcd68:: ds 1
wcd69:: ds 1
wcd6a:: ds 1
wcd6b:: ds 1
wcd6d:: ds 1
wcd6e:: ds 1
wcd6f:: ds 1
wcd70:: ds 1
wcd71:: ds 1
wcd72:: ds 1
wcd73:: ds 1
wcd74:: ds 1

wcd77:: ds 1

wMobileCrashCheckPointer:: dw
wcd7c:: ds 3
wcd7f:: ds 1
wcd80:: ds 1
wcd81:: ds 1
wcd82:: ds 1
wcd85:: ds 4
wcd89:: ds 1
wcd8a:: ds 1
wcd8b:: ds 1
wcd8c:: ds 1
wcd8d:: ds 11
ENDU

wDefaultSGBLayout:: db

wPlayerHPPal:: db
wEnemyHPPal:: db

wHPPals:: ds PARTY_LENGTH
wCurHPPal:: db

	ds 7

wSGBPals:: ds 48

wAttrmap::
; 20x18 grid of bg tile attributes for 8x8 tiles
; read horizontally from the top row
;		bit 7: priority
;		bit 6: y flip
;		bit 5: x flip
;		bit 4: pal # (non-cgb)
;		bit 3: vram bank (cgb only)
;		bit 2-0: pal # (cgb only)
	ds SCREEN_AREA
wAttrmapEnd::

UNION
wTileAnimBuffer:: ds 1 tiles
ENDU

; link data
UNION
wOtherPlayerLinkMode:: db
wOtherPlayerLinkAction:: db
	ds 3
wPlayerLinkAction:: db
wUnusedLinkAction:: db
	ds 3
NEXTU
wLinkReceivedSyncBuffer:: ds 5
wLinkPlayerSyncBuffer:: ds 5
ENDU
wLinkTimeoutFrames:: dw
wLinkByteTimeout:: dw

wMonType:: db

wCurSpecies:: db

wNamedObjectType:: db

wItemFlags:: db

wJumptableIndex::
wBattleTowerBattleEnded::
	db

UNION
; intro data
wIntroSceneFrameCounter:: db
wIntroSceneTimer:: db

NEXTU
; title data
wTitleScreenSelectedOption:: db
wTitleScreenTimer:: dw

NEXTU
; credits data
wCreditsBorderFrame:: db
wCreditsBorderMon:: db
wCreditsLYOverride:: db

NEXTU
; pokegear
wPokegearCard:: db
wPokegearMapRegion:: db
wMapMonIconRegion:: db ; JOHTO_REGION or KANTO_REGION: whose swarm and beast icons PlaceMapMonIcons draws

NEXTU
; pack
wPackJumptableIndex:: db
wCurPocket:: db
wPackUsedItem:: db

NEXTU
; trainer card badges
wTrainerCardBadgeFrameCounter:: db
wTrainerCardBadgeTileID:: db
wTrainerCardBadgeAttributes:: db

NEXTU
; slot machine
wSlotsDelay:: db
	ds 1
wUnusedSlotReelIconDelay:: db

NEXTU
; card flip
wCardFlipCursorY:: db
wCardFlipCursorX:: db
wCardFlipWhichCard:: db

NEXTU
; unused memory game
wMemoryGameCardChoice:: db

NEXTU
; magnet train
wMagnetTrainOffset:: db
wMagnetTrainPosition:: db
wMagnetTrainWaitCounter:: db

NEXTU
; unown puzzle data
wHoldingUnownPuzzlePiece:: db
wUnownPuzzleCursorPosition:: db
wUnownPuzzleHeldPiece:: db

NEXTU
; battle transitions
wBattleTransitionCounter:: db
wBattleTransitionSineWaveOffset::
wBattleTransitionSpinQuadrant:: db

NEXTU
; debug tileset color picker
wDebugTilesetCurPalette:: db
wDebugTilesetRGBJumptableIndex:: db
wDebugTilesetCurColor:: db

NEXTU
; stats screen
wStatsScreenFlags:: db

NEXTU
; battle tower
wNrOfBeatenBattleTowerTrainers:: db
	ds 1
wBattleTowerRoomMenuJumptableIndex:: db

NEXTU
; miscellaneous
wFrameCounter::
wMomBankDigitCursorPosition::
wNamingScreenLetterCase::
wHallOfFameMonCounter::
wTradeDialog::
	db
wFrameCounter2::
wPrinterQueueLength::
wUnusedSGB1eColorOffset::
	db
wUnusedTradeAnimPlayEvolutionMusic:: db

NEXTU
; options menu
wOptionsMenuScroll:: db ; the option in the box's top row

NEXTU
; mobile
wcf64:: db
wcf65:: db
wcf66:: db
ENDU

wRequested2bppSize:: db
wRequested2bppSource:: dw
wRequested2bppDest:: dw

wRequested1bppSize:: db
wRequested1bppSource:: dw
wRequested1bppDest:: dw

wMenuMetadata::
wWindowStackPointer:: dw
wMenuJoypad:: db
wMenuSelection:: db
wMenuSelectionQuantity:: db
wWhichIndexSet:: db
wScrollingMenuCursorPosition:: db
wWindowStackSize:: db
	ds 8
wMenuMetadataEnd::

; menu header
wMenuHeader::
wMenuFlags:: db
wMenuBorderTopCoord:: db
wMenuBorderLeftCoord:: db
wMenuBorderBottomCoord:: db
wMenuBorderRightCoord:: db
wMenuDataPointer:: dw
wMenuCursorPosition:: db
	ds 1
wMenuDataBank:: db
	ds 6
wMenuHeaderEnd::

wMenuData::
wMenuDataFlags:: db

UNION
; Vertical Menu/DoNthMenu/SetUpMenu
wMenuDataItems:: db
wMenuDataIndicesPointer:: dw
wMenuDataDisplayFunctionPointer:: dw
wMenuDataPointerTableAddr:: dw

NEXTU
; 2D Menu
wMenuData_2DMenuDimensions:: db
wMenuData_2DMenuSpacing:: db
wMenuData_2DMenuItemStringsBank:: db
wMenuData_2DMenuItemStringsAddr:: dw
wMenuData_2DMenuFunctionBank:: db
wMenuData_2DMenuFunctionAddr:: dw

NEXTU
; Scrolling Menu
wMenuData_ScrollingMenuHeight:: db
wMenuData_ScrollingMenuWidth:: db
wMenuData_ScrollingMenuItemFormat:: db
wMenuData_ItemsPointerBank:: db
wMenuData_ItemsPointerAddr:: dw
wMenuData_ScrollingMenuFunction1:: ds 3
wMenuData_ScrollingMenuFunction2:: ds 3
wMenuData_ScrollingMenuFunction3:: ds 3
ENDU
wMenuDataEnd::

wMoreMenuData::
w2DMenuData::
w2DMenuCursorInitY:: db
w2DMenuCursorInitX:: db
w2DMenuNumRows:: db
w2DMenuNumCols:: db
w2DMenuFlags1::
; bit 7: Disable checking of wMenuJoypadFilter
; bit 6: Enable sprite animations
; bit 5: Wrap around vertically
; bit 4: Wrap around horizontally
; bit 3: Set bit 7 in w2DMenuFlags2 and exit the loop if bit 5 is disabled and we tried to go too far down
; bit 2: Set bit 7 in w2DMenuFlags2 and exit the loop if bit 5 is disabled and we tried to go too far up
; bit 1: Set bit 7 in w2DMenuFlags2 and exit the loop if bit 4 is disabled and we tried to go too far left
; bit 0: Set bit 7 in w2DMenuFlags2 and exit the loop if bit 4 is disabled and we tried to go too far right
	db
w2DMenuFlags2:: db
w2DMenuCursorOffsets:: db
wMenuJoypadFilter:: db
w2DMenuDataEnd::

wMenuCursorY:: db
wMenuCursorX:: db
wCursorOffCharacter:: db
wCursorCurrentTile:: dw
	ds 3
wMoreMenuDataEnd::

wOverworldDelay:: db
wTextDelayFrames:: db
wVBlankOccurred:: db

wPredefID:: db
wPredefHL:: dw
wPredefAddress:: dw
wFarCallBC:: dw

wUnusedLinkCommunicationByte:: db

wGameTimerPaused::
; bit 0: game timer paused
; bit 7: something mobile
	db

wPalFadeMode::
; bit 0-1: which (0: everything, 1: BG, 2: OBJ)
; bit 2: perform a smooth dark flash
; bit 3: partial fade (fade b of c frames)
; bit 4: skip the last palette
	db

wJoypadDisable::
; bits 4, 6, or 7 can be used to disable joypad input
; bit 4
; bit 6: ongoing mon faint animation
; bit 7: ongoing sgb data transfer
	db

wPendingOverworldGraphics:: db

wInBattleTowerBattle:: db

wOverworldDelaySkip::
; amount of overworld frames to skip DelayFrame for
	db

wFXAnimID:: dw

wPlaceBallsX:: db
wPlaceBallsY:: db

wTileAnimationTimer:: db

; palette backups?
wBGP:: db
wOBP0:: db
wOBP1:: db

wBattleAfterAnim:: db

	ds 1

wOptions::
; bit 0-2: number of frames to delay when printing text
;   fast 1; mid 3; slow 5
; bit 3: ?
; bit 4: no text delay
; bit 5: stereo off/on
; bit 6: battle style shift/set
; bit 7: battle scene off/on
	db
wSaveFileExists:: db
wTextboxFrame::
; bits 0-2: textbox frame 0-7
	db
wTextboxFlags::
; bit 0: 1-frame text delay
; bit 4: no text delay
	db
wGBPrinterBrightness::
; bit 0-6: brightness
;   lightest: $00
;   lighter:  $20
;   normal:   $40 (default)
;   darker:   $60
;   darkest:  $7F
	db
wOptions2::
; bit 0: START INFO off/on
; bit 1: auto-run off/on
; bit 2: EXP. ALL off/on (the whole team shares battle experience)
	db
wPokedexShinyToggle::
; bit 0: set if displaying shiny palettes
	db
wCurPokedexColor:: db ; DEXCOLOR_* constant
wOptionsEnd::

; Time buffer, for counting the amount of time since
; an event began.
wSecondsSince:: db
wMinutesSince:: db
wHoursSince:: db
wDaysSince:: db

	ds 7

wTempLoopCounter:: db


SECTION "16-bit WRAM home data", WRAM0
; align to $20

wConversionTableBitmap:: ds $20


SECTION "WRAM 1", WRAMX

wGBCOnlyDecompressBuffer:: ; a $540-byte buffer that continues past this SECTION

wDefaultSpawnpoint:: db


SECTION UNION "Miscellaneous WRAM 1", WRAMX

; mon buffer
UNION
wBufferMon:: party_struct wBufferMon
wBufferMonAltSpecies:: db ; the 2nd (usually redundant) species byte, for eggs
wBufferMonNickname:: ds MON_NAME_LENGTH
wBufferMonOT:: ds NAME_LENGTH
NEXTU
wEncodedBufferMon:: savemon_struct wEncodedBufferMon
ENDU

; Points towards box + slot if using GetStorageBoxMon. Slot set to 0 if empty.
wBufferMonBox:: db
wBufferMonSlot:: db

wLuckyNumberDigitsBuffer:: ds 5

wMonOrItemNameBuffer:: ds NAME_LENGTH
	ds ITEM_NAME_LENGTH - NAME_LENGTH ; PrintText_UsedItemOn copies a whole item name here


SECTION UNION "Miscellaneous WRAM 1", WRAMX

; the Goldenrod stylist's menu
wStylistMenuHeader:: ds wMenuHeaderEnd - wMenuHeader
wStylistMenuData:: ds 2 + (NUM_STYLIST_COLORS_A_DAY + 1) * (MAX_PLAYER_COLOR_NAME_LENGTH + 1)
wStylistMenuColors:: ds NUM_STYLIST_COLORS_A_DAY + 1 ; PLAYER_COLOR_* values, 0 after the last


SECTION UNION "Miscellaneous WRAM 1", WRAMX

; poke seer
wSeerAction:: db
wSeerNickname:: ds MON_NAME_LENGTH
wSeerCaughtLocation:: ds 17
wSeerTimeOfDay:: ds NAME_LENGTH
wSeerOT:: ds NAME_LENGTH
wSeerOTGrammar:: db
wSeerCaughtLevelString:: ds 4
wSeerCaughtLevel:: db
wSeerCaughtData:: db
wSeerCaughtGender:: db


SECTION UNION "Miscellaneous WRAM 1", WRAMX

; mail temp storage
wTempMail:: mailmsg wTempMail


SECTION UNION "Miscellaneous WRAM 1", WRAMX

; bug-catching contest
wBugContestResults::
	bugcontestwinner wBugContestFirstPlace
	bugcontestwinner wBugContestSecondPlace
	bugcontestwinner wBugContestThirdPlace
wBugContestWinnersEnd::
	bugcontestwinner wBugContestTemp
	ds 4
wBugContestWinnerName:: ds NAME_LENGTH


SECTION UNION "Miscellaneous WRAM 1", WRAMX

; mart items
wMartItem1BCD:: ds 3
wMartItem2BCD:: ds 3
wMartItem3BCD:: ds 3
wMartItem4BCD:: ds 3
wMartItem5BCD:: ds 3
wMartItem6BCD:: ds 3
wMartItem7BCD:: ds 3
wMartItem8BCD:: ds 3
wMartItem9BCD:: ds 3
wMartItem10BCD:: ds 3
wMartItem11BCD:: ds 3
wMartItem12BCD:: ds 3
wMartItem13BCD:: ds 3
wMartItem14BCD:: ds 3
wMartItem15BCD:: ds 3
wMartItem16BCD:: ds 3


SECTION UNION "Miscellaneous WRAM 1", WRAMX

; town map data
wTownMapPlayerIconLandmark:: db
UNION
wTownMapCursorLandmark:: db
wTownMapCursorObjectPointer:: dw
NEXTU
wTownMapCursorCoordinates:: dw
wStartFlypoint:: db
wEndFlypoint:: db
ENDU


SECTION UNION "Miscellaneous WRAM 1", WRAMX

; phone call data
wPhoneScriptBank:: db
wPhoneCaller:: dw


SECTION UNION "Miscellaneous WRAM 1", WRAMX

; radio data
wCurRadioLine:: db
wNextRadioLine:: db
wRadioTextDelay:: db
wNumRadioLinesPrinted:: db
wOaksPKMNTalkSegmentCounter:: db
; The SWARM_PICK_* the swarm report is announcing, chosen by the clock when it starts its loop
wSwarmRadioPick:: db
	ds 4
wRadioText:: ds 2 * SCREEN_WIDTH


SECTION UNION "Miscellaneous WRAM 1", WRAMX

; movement buffer data
wMovementBufferCount:: db
wMovementBufferObject:: db
wUnusedMovementBufferBank:: db
wUnusedMovementBufferPointer:: dw
wMovementBuffer:: ds 55


SECTION UNION "Miscellaneous WRAM 1", WRAMX

; box printing
wWhichBoxMonToPrint:: db
wFinishedPrintingBox:: db
wAddrOfBoxToPrint:: dw
wBankOfBoxToPrint:: db
wWhichBoxToPrint:: db


SECTION UNION "Miscellaneous WRAM 1", WRAMX

; Unown printing
wPrintedUnownTileSource:: ds 1 tiles
wPrintedUnownTileDest:: ds 1 tiles


SECTION UNION "Miscellaneous WRAM 1", WRAMX

; trainer HUD data
	ds 1
wPlaceBallsDirection:: db
wTrainerHUDTiles:: ds 4


SECTION UNION "Miscellaneous WRAM 1", WRAMX

; mobile participant nicknames
	ds 4
wMobileParticipant1Nickname:: ds NAME_LENGTH_JAPANESE
wMobileParticipant2Nickname:: ds NAME_LENGTH_JAPANESE
wMobileParticipant3Nickname:: ds NAME_LENGTH_JAPANESE


SECTION UNION "Miscellaneous WRAM 1", WRAMX

; battle exp gain
wExperienceGained:: ds 3


SECTION UNION "Miscellaneous WRAM 1", WRAMX

; earthquake data buffer
wEarthquakeMovementDataBuffer:: ds 5


SECTION UNION "Miscellaneous WRAM 1", WRAMX

; switching items in pack
wSwitchItemBuffer:: ds 3 ; may store 1 - 3 bytes


SECTION UNION "Miscellaneous WRAM 1", WRAMX

; switching pokemon in party
; may store a name, partymon, or mail
wSwitchMonBuffer::
UNION
	ds NAME_LENGTH
NEXTU
	ds PARTYMON_STRUCT_LENGTH
NEXTU
	ds MAIL_STRUCT_LENGTH
ENDU


SECTION UNION "Miscellaneous WRAM 1", WRAMX

; giving pokemon mail
wMonMailMessageBuffer:: ds MAIL_MSG_LENGTH + 1


SECTION UNION "Miscellaneous WRAM 1", WRAMX

; bill's pc
UNION
wBoxNameBuffer:: ds BOX_NAME_LENGTH
NEXTU
	ds 1
wBillsPCTempListIndex:: db
wBillsPCTempBoxCount:: db
ENDU


SECTION UNION "Miscellaneous WRAM 1", WRAMX

; prof. oak's pc
wTempPokedexSeenCount:: db
wTempPokedexCaughtCount:: db


SECTION UNION "Miscellaneous WRAM 1", WRAMX

; player's room pc
UNION
wDecoNameBuffer:: ds ITEM_NAME_LENGTH
NEXTU
wNumOwnedDecoCategories:: db
wOwnedDecoCategories:: ds 32 ; every doll, both trophies, the CRANE GAME PLUSH row, PUT IT AWAY and CANCEL: 26
wOwnedDecoCategoriesEnd::
ENDU


SECTION UNION "Miscellaneous WRAM 1", WRAMX

; trade
wCurTradePartyMon:: db
wCurOTTradePartyMon:: db
wBufferTrademonNickname:: ds MON_NAME_LENGTH


SECTION UNION "Miscellaneous WRAM 1", WRAMX

; link battle record data
wLinkBattleRecordBuffer::
wLinkBattleRecordName::   ds NAME_LENGTH
wLinkBattleRecordWins::   dw
wLinkBattleRecordLosses:: dw
wLinkBattleRecordDraws::  dw


SECTION UNION "Miscellaneous WRAM 1", WRAMX

; miscellaneous
wTempDayOfWeek::
wPrevPartyLevel::
wCurBeatUpPartyMon::
wUnownPuzzleCornerTile::
wKeepSevenBiasChance::
wPokeFluteCuredSleep::
wTempRestorePPItem::
wSuicuneFrame::
	db


SECTION UNION "Miscellaneous WRAM 1", WRAMX

; debug color picker
wDebugColorIsTrainer:: db
wDebugColorIsShiny:: db
wDebugColorCurTMHM:: db


SECTION UNION "Miscellaneous WRAM 1", WRAMX

; mobile?
wd002:: ds 1
wd003:: ds 1
	ds 19
wd030:: ds 1


SECTION UNION "Miscellaneous WRAM 1", WRAMX

; Every previous SECTION UNION takes up 60 or fewer bytes,
; except the initial "mon buffer" one.
	ds 60

UNION
; trainer data
wSeenTrainerBank:: db
wSeenTrainerDistance:: db
wSeenTrainerDirection:: db
wTempTrainer::
wTempTrainerEventFlag:: dw
wTempTrainerClass:: db
wTempTrainerID:: db
wSeenTextPointer:: dw
wWinTextPointer:: dw
wLossTextPointer:: dw
wScriptAfterPointer:: dw
wRunningTrainerBattleScript:: db
wTempTrainerEnd::

NEXTU
; menu items list
wMenuItemsList:: ds 16
wMenuItemsListEnd::

NEXTU
; fruit tree data
wCurFruitTree:: db
wCurFruit:: db

NEXTU
; item ball data
wItemBallData::
wItemBallItemID:: db
wItemBallQuantity:: db
wItemBallDataEnd::

NEXTU
; hidden item data
wHiddenItemData::
wHiddenItemEvent:: dw
wHiddenItemID:: dw
wHiddenItemDataEnd::

NEXTU
; elevator data
wElevatorData::
wElevatorPointerBank:: db
wElevatorPointer:: dw
wElevatorOriginFloor:: db
wElevatorDataEnd::

NEXTU
; coord event data
wCurCoordEvent::
wCurCoordEventSceneID:: db
wCurCoordEventMapY:: db
wCurCoordEventMapX:: db
	ds 1
wCurCoordEventScriptAddr:: dw

NEXTU
; BG event data
wCurBGEvent::
wCurBGEventYCoord:: db
wCurBGEventXCoord:: db
wCurBGEventType:: db
wCurBGEventScriptAddr:: dw

NEXTU
; mart data
wMartType:: db
wMartPointerBank:: db
wMartPointer:: dw
wMartJumptableIndex:: db
wBargainShopFlags:: db

NEXTU
; player movement data
wCurInput::
wFacingTileID:: db
wWalkingIntoNPC:: db
wWalkingIntoLand:: db
wWalkingIntoEdgeWarp:: db
wMovementAnimation:: db
wWalkingDirection:: db
wFacingDirection:: db
wWalkingX:: db
wWalkingY:: db
wWalkingTileCollision:: db
	ds 6
wPlayerTurningDirection:: db

NEXTU
; std script buffer
	ds 1
wJumpStdScriptBuffer:: ds 3

NEXTU
; phone caller contact
	ds 1
wCallerContact:: ds PHONE_CONTACT_SIZE

NEXTU
; backup menu data
	ds 7
wMenuCursorPositionBackup:: db
wMenuScrollPositionBackup:: db

NEXTU
; poison step data
wPoisonStepData::
wPoisonStepFlagSum:: db
wPoisonStepPartyFlags:: ds PARTY_LENGTH
wPoisonStepDataEnd::
ENDU


SECTION "More WRAM 1", WRAMX

wTMHMMoveNameBackup:: ds MOVE_NAME_LENGTH

wStringBuffer1:: ds STRING_BUFFER_LENGTH
wStringBuffer2:: ds STRING_BUFFER_LENGTH
wStringBuffer3:: ds STRING_BUFFER_LENGTH
wStringBuffer4:: ds STRING_BUFFER_LENGTH
wStringBuffer5:: ds STRING_BUFFER_LENGTH

wBattleMenuCursorPosition:: db

wCurBattleMon::
; index of the player's mon currently in battle (0-5)
	db

wCurMoveNum:: db

wLastPocket:: db

wPCItemsCursor::        db
wPartyMenuCursor::      db
wItemsPocketCursor::    db
wKeyItemsPocketCursor:: db
wBallsPocketCursor::    db
wTMHMPocketCursor::     db

wPCItemsScrollPosition::        db
wItemsPocketScrollPosition::    db
wKeyItemsPocketScrollPosition:: db
wBallsPocketScrollPosition::    db
wTMHMPocketScrollPosition::     db

wSwitchMon::
wSwitchItem::
wSwappingMove::
	db

wMenuScrollPosition:: ds 4

wQueuedScriptBank:: db
wQueuedScriptAddr:: dw

wNumMoves:: db

wFieldMoveSucceeded::
wItemEffectSucceeded::
wBattlePlayerAction::
; 0 - use move
; 1 - use item
; 2 - switch
wSolvedUnownPuzzle::
	db

wStateFlags::
; bit 0: overworld sprite updating on/off
; bit 1: last 12 sprite OAM structs reserved
; bit 6: in text state
; bit 7: in scripted movement
	db

wBattleResult::
; WIN, LOSE, or DRAW
; bit 6: caught celebi
; bit 7: box full
	db
wUsingItemWithSelect:: db

UNION
; mart data
wCurMartCount:: db
wCurMartItems:: ds MAX_MART_ITEMS + 1

NEXTU
; elevator data
wCurElevatorCount:: db
wCurElevatorFloors:: ds 15

NEXTU
; mailbox data
wCurMessageScrollPosition:: db
wCurMessageIndex:: db
wMailboxCount:: db
wMailboxItems:: ds MAILBOX_CAPACITY
ENDU

wListPointer:: dw
wUnusedNamesPointer:: dw

wItemAttributesPointer:: dw

wCurItem:: db
wCurItemQuantity::
wMartItemID::
	db

wCurPartySpecies:: db

wCurPartyMon::
; index of mon's party location (0-5)
	db

wWhichHPBar::
; 0: Enemy
; 1: Player
; 2: Party Menu
	db

wPokemonWithdrawDepositParameter::
; 0: Take from PC
; 1: Put into PC
; 2: Take from Day-Care
; 3: Put into Day-Care
	db

wItemQuantityChange:: db
wItemQuantity:: db

wTempMon:: party_struct wTempMon

wSpriteFlags:: db

wHandlePlayerStep:: db

wCurIconMonHasItemOrMail:: db

wPartyMenuActionText:: db

wItemAttributeValue:: db

wCurPartyLevel:: db

wScrollingMenuListSize:: db

; used when following a map warp
wNextWarp:: db
wNextMapGroup:: db
wNextMapNumber:: db
wPrevWarp:: db
wPrevMapGroup:: db
wPrevMapNumber:: db

wPlayerBGMapOffsetX:: db ; used in FollowNotExact; unit is pixels
wPlayerBGMapOffsetY:: db ; used in FollowNotExact; unit is pixels

; Player movement
wPlayerStepVectorX:: db
wPlayerStepVectorY:: db
wPlayerStepFlags:: db
wPlayerStepDirection:: db

wBGMapAnchor:: dw

UNION
wUsedSprites:: ds SPRITE_GFX_LIST_CAPACITY * 2
wUsedSpritesEnd::

NEXTU
	ds 31
wd173:: db ; related to command queue type 3
ENDU

wOverworldMapAnchor:: dw
wPlayerMetatileY:: db
wPlayerMetatileX:: db

wMapPartial::
wMapAttributesBank:: db
wMapTileset:: db
wEnvironment:: db
wMapAttributesPointer:: dw
wMapPartialEnd::

wMapAttributes::
wMapBorderBlock:: db
; width/height are in blocks (2x2 walkable tiles, 4x4 graphics tiles)
wMapHeight:: db
wMapWidth:: db
wMapBlocksBank:: db
wMapBlocksPointer:: dw
wMapScriptsBank:: db
wMapScriptsPointer:: dw
wMapEventsPointer:: dw
; bit set
wMapConnections:: db
wMapAttributesEnd::

wNorthMapConnection:: map_connection_struct wNorth
wSouthMapConnection:: map_connection_struct wSouth
wWestMapConnection::  map_connection_struct wWest
wEastMapConnection::  map_connection_struct wEast

wTileset::
wTilesetGFXBank:: db
wTilesetvTiles2GFXAddress:: dw
wTilesetvTiles4GFXAddress:: dw
wTilesetvTiles5GFXAddress:: dw
wTilesetBlocksBank:: db
wTilesetBlocksAddress:: dw
wTilesetCollisionBank:: db
wTilesetCollisionAddress:: dw
wTilesetAttributesBank:: db
wTilesetAttributesAddress:: dw
wTilesetAnim:: dw ; bank 3f
wTilesetEnd::
	assert wTilesetEnd - wTileset == TILESET_LENGTH

wEvolvableFlags:: flag_array PARTY_LENGTH

wForceEvolution:: db

UNION
; general-purpose HP buffers
wHPBuffer1:: dw
wHPBuffer2:: dw
wHPBuffer3:: dw

NEXTU
; HP bar animations
wCurHPAnimMaxHP::   dw
wCurHPAnimOldHP::   dw
wCurHPAnimNewHP::   dw
wCurHPAnimPal::     db
wCurHPBarPixels::   db
wNewHPBarPixels::   db
wCurHPAnimDeltaHP:: dw
wCurHPAnimLowHP::   db
wCurHPAnimHighHP::  db

NEXTU
; move AI
wEnemyAIMoveScores:: ds NUM_MOVES

NEXTU
; switch AI
wEnemyEffectivenessVsPlayerMons:: flag_array PARTY_LENGTH
wPlayerEffectivenessVsEnemyMons:: flag_array PARTY_LENGTH

NEXTU
; battle HUD
wBattleHUDTiles:: ds PARTY_LENGTH

NEXTU
; thrown ball data
wFinalCatchRate:: db
wThrownBallWobbleCount:: db

NEXTU
; evolution data
wEvolutionOldSpecies:: db
wEvolutionNewSpecies:: db
wEvolutionPicOffset::  db
wEvolutionCanceled::   db

NEXTU
; experience
wExpToNextLevel:: ds 3

NEXTU
; PP Up
wPPUpPPBuffer:: ds NUM_MOVES

NEXTU
; lucky number show
wMonIDDigitsBuffer:: ds 5

NEXTU
; mon submenu
wMonSubmenuCount:: db
wMonSubmenuItems:: ds NUM_MONMENU_ITEMS + 1

NEXTU
; field move data
wFieldMoveData::
wFieldMoveJumptableIndex:: db
wEscapeRopeOrDigType::
wSurfingPlayerState::
wFishingRodUsed:: db
wCutWhirlpoolOverworldBlockAddr:: dw
wCutWhirlpoolReplacementBlock:: db
wCutWhirlpoolAnimationType::
wStrengthSpecies::
wFishingResult:: db
	ds 1
wFieldMoveDataEnd::

NEXTU
; hidden items
wCurMapScriptBank:: db
wRemainingBGEventCount:: db
wBottomRightYCoord:: db
wBottomRightXCoord:: db

NEXTU
; heal machine anim
wHealMachineAnimType::  db
wHealMachineTempOBP1::  db
wHealMachineAnimState:: db

NEXTU
; decorations
wCurDecoration::          db
wSelectedDecorationSide:: db
wSelectedDecoration::     db
wOtherDecoration::        db
wChangedDecorations::     db
wCurDecorationCategory::  db

NEXTU
; withdraw/deposit items
wPCItemQuantityChange:: db
wPCItemQuantity:: db

NEXTU
; mail
wCurMailAuthorID:: dw
wCurMailIndex:: db

NEXTU
; kurt
wKurtApricornCount:: db
wKurtApricornItems:: ds 10

NEXTU
; tree mons
wTreeMonCoordScore:: db
wTreeMonOTIDScore::  db

NEXTU
; restart clock
wRestartClockCurDivision::   db
wRestartClockPrevDivision::  db
wRestartClockUpArrowYCoord:: db
wRestartClockDay::  db
wRestartClockHour:: db
wRestartClockMin::  db

NEXTU
; link
	ds 9
wLinkBattleRNPreamble:: ds SERIAL_RN_PREAMBLE_LENGTH
wLinkBattleRNs:: ds SERIAL_RNS_LENGTH

NEXTU
; mobile
wd1ef:: ds 1
wd1f2:: ds 1

NEXTU
; miscellaneous bytes
wSkipMovesBeforeLevelUp::
wListMovesLineSpacing:: db
wSwitchMonTo:: db
wSwitchMonFrom:: db
	ds 4
wCurEnemyItem:: db

NEXTU
; miscellaneous words
wBuySellItemPrice::
wTempMysteryGiftTimer::
wMagikarpLength:: dw

NEXTU
; 16-bit wram
	ds 13
wOtherTrainerType:: db
wTrainerGroupBank:: db

ENDU

wTempEnemyMonSpecies::  db
wTempBattleMonSpecies:: db

UNION
wOTLinkBattleRNData:: ds SERIAL_RN_PREAMBLE_LENGTH + SERIAL_RNS_LENGTH
NEXTU
wEnemyMon:: battle_struct wEnemyMon
wEnemyMonBaseStats:: ds NUM_EXP_STATS
wEnemyMonCatchRate:: db
wEnemyMonBaseExp::   db
wEnemyMonEnd::
ENDU

wBattleMode::
; 0: overworld
; 1: wild battle
; 2: trainer battle
	db

wTempWildMonSpecies:: db
; The form byte a scripted encounter asked for through loadwildmon, shiny bit included. Read once
; by LoadEnemyMon and cleared, so it cannot leak into the next chance encounter.
wTempWildMonForm:: db

wOtherTrainerClass::
; class (Youngster, Bug Catcher, etc.) of opposing trainer
; 0 if opponent is a wild Pokémon, not a trainer
	db

; BATTLETYPE_* values
wBattleType:: db

wOtherTrainerID::
; which trainer of the class that you're fighting
; (Joey, Mikey, Albert, etc.)
	db

; The Elite Four seat being fought, plus 1, or 0 for any other battle
; (engine/events/elite_four_lineup.asm); cleared with the battle RAM
wEliteFourSeatBattle:: db
; TRUE during a champion battle, which shows move animations whatever the option says
; (CheckBattleScene); set by the champion's script, cleared with the battle RAM
wChampionBattle:: db
; The seat of the Elite Four room (or Hall of Fame) the player is in, set by ApplyEliteFourRoom
wEliteFourRoomSeat:: db
; EliteFourSeatFinishParty's working copy of the seat's minimum DV and EVs
wEliteFourSeatMinDV:: db
wEliteFourSeatEVs:: db

wForcedSwitch:: db

wTrainerClass:: db

wForm:: db

wMoveSelectionMenuType:: db

; corresponds to the data/pokemon/base_stats/*.asm contents
wCurBaseData::
wBaseSpecies:: db
wBaseStats::
wBaseHP:: db
wBaseAttack:: db
wBaseDefense:: db
wBaseSpeed:: db
wBaseSpecialAttack:: db
wBaseSpecialDefense:: db
wBaseEVs::
wBaseHPAtkDefSpdEVs:: db
wBaseSpAtkSpDefEVs:: db
wBaseType::
wBaseType1:: db
wBaseType2:: db
wBaseCatchRate:: db
wBaseExp:: db
wBaseItems::
wBaseItem1:: dw
wBaseItem2:: dw
wBaseGender:: db
wBaseEggSteps:: db
wBasePicSize:: db
wBaseUnusedFrontpic:: dw
wBaseUnusedBackpic:: dw
wBaseGrowthRate:: db
wBaseEggGroups:: db
wBaseTMHM:: flag_array NUM_TM_HM_TUTOR
wCurBaseDataEnd::
	assert wCurBaseDataEnd - wCurBaseData == BASE_DATA_SIZE

wCurDamage:: dw

wMornEncounterRate::  db
wDayEncounterRate::   db
wNiteEncounterRate::  db
wEveEncounterRate::   db
wWaterEncounterRate:: db
wListMoves_MoveIndicesBuffer:: ds NUM_MOVES
wPutativeTMHMMove:: db
wInitListType:: db
wBattleHasJustStarted:: db

wNamedObjectIndex::
wTextDecimalByte::
wTempByteValue::
wNumSetBits::
wTypeMatchup::
wCurType::
wTempSpecies::
wTempIconSpecies::
wTempTMHM::
wTempPP::
wNextBoxOrPartyIndex::
wChosenCableClubRoom::
wBreedingCompatibility::
wApplyStatLevelMultipliersToEnemy::
wUsePPUp::
	db

wFailedToFlee:: db
wNumFleeAttempts:: db
wMonTriedToEvolve:: db

wTimeOfDay:: db

wOldTileset:: db

SECTION "Enemy Party", WRAMX

UNION
wPokedexShowPointerAddr:: dw
wPokedexShowPointerBank:: db

NEXTU
wUnusedEggHatchFlag:: db

NEXTU
; enemy party
wOTPartyData::
wOTPlayerName:: ds NAME_LENGTH
wOTPlayerID:: dw
	ds 8
wOTPartyCount::   db
wOTPartySpecies:: ds PARTY_LENGTH
wOTPartyEnd::     db ; older code doesn't check PartyCount
ENDU

UNION
; ot party mons
wOTPartyMons::
; wOTPartyMon1 - wOTPartyMon6
for n, 1, PARTY_LENGTH + 1
wOTPartyMon{d:n}:: party_struct wOTPartyMon{d:n}
endr

wOTPartyMonOTs::
; wOTPartyMon1OT - wOTPartyMon6OT
for n, 1, PARTY_LENGTH + 1
wOTPartyMon{d:n}OT:: ds NAME_LENGTH
endr

wOTPartyMonNicknames::
; wOTPartyMon1Nickname - wOTPartyMon6Nickname
for n, 1, PARTY_LENGTH + 1
wOTPartyMon{d:n}Nickname:: ds MON_NAME_LENGTH
endr
wOTPartyDataEnd::

NEXTU
; catch tutorial dude pack
wDudeNumItems:: db
wDudeItems:: ds 2 * 4 + 1

wDudeNumKeyItems:: db
wDudeKeyItems:: ds 18 + 1

wDudeNumBalls:: db
wDudeBalls:: ds 2 * 4 + 1
ENDU

wd430:: ; mobile
wBattleAction:: db

wLinkBattleSentAction:: db
wMapStatus:: db
wMapEventStatus:: db

wScriptFlags::
; bit 2: running script
; bit 3: run deferred script
	db
wEnabledPlayerEvents::
; bit 0: count steps
; bit 1: coord events
; bit 2: warps and connections
; bit 4: wild encounters
; bit 5: unknown
	db

wScriptMode:: db
wScriptRunning:: db
wScriptBank:: db
wScriptPos:: dw

wScriptStackSize:: db
wScriptStack:: ds 3 * 5
wScriptDelay:: db

wDeferredScriptBank::
wScriptTextBank::
	db
wDeferredScriptAddr::
wScriptTextAddr::
	dw
wWildEncounterCooldown:: db

wXYComparePointer:: dw

wBattleScriptFlags:: db
wPlayerSpriteSetupFlags::
; bit 7: if set, cancel wPlayerAction
; bit 6: RefreshMapSprites doesn't reload player sprite
; bit 5: if set, set facing according to bits 0-1
; bit 2: female player has been transformed into male
; bits 0-1: direction facing
	db

wMapReentryScriptQueueFlag:: db
wMapReentryScriptBank:: db
wMapReentryScriptAddress:: dw

wTimeCyclesSinceLastCall:: db
wReceiveCallDelay_MinsRemaining:: db
wReceiveCallDelay_StartTime:: ds 3

wBugContestMinsRemaining:: db
wBugContestSecsRemaining:: db

wMapStatusEnd::

; the player color screen
wPlayerColorPickerMode:: db
wPlayerColorPickerGender:: db ; wPlayerGender as it was, for B
wStylistColor:: db ; the PLAYER_COLOR_* the Goldenrod stylist is selling

wCrystalData::
wPlayerGender::
; bit 0:
;	0 male
;	1 female
	db
wCrystalDataEnd::

wGameData::
wPlayerData::
wPlayerID:: dw

wPlayerName:: ds NAME_LENGTH
wMomsName::   ds NAME_LENGTH
wRivalName::  ds NAME_LENGTH
wRedsName::   ds NAME_LENGTH
wGreensName:: ds NAME_LENGTH

wSavedAtLeastOnce:: db
wSpawnAfterChampion:: db

; init time set at newgame
wStartDay::    db
wStartHour::   db
wStartMinute:: db
wStartSecond:: db

wRTC:: ds 4

wFollowerNextMovement:: db

wDST::
; bit 7: dst
	db

wGameTime:: ; used only for BANK(wGameTime)
wGameTimeCap::     db
wGameTimeHours::   dw
wGameTimeMinutes:: db
wGameTimeSeconds:: db
wGameTimeFrames::  db

wCurDay:: db

wFollowerFlags:: db
wFollowerPartySlot:: db ; which party member follows you: 0 for nobody, else a 1-based slot
wObjectFollow_Leader:: db
wObjectFollow_Follower:: db
wCenteredObject:: db
wFollowerMovementQueueLength:: db
wFollowMovementQueue:: ds 5

wObjectStructs::
wPlayerStruct:: object_struct wPlayer ; player is object struct 0
; wObjectStruct1 - wObjectStruct12
for n, 1, NUM_OBJECT_STRUCTS
wObject{d:n}Struct:: object_struct wObject{d:n}
endr

wCmdQueue:: ds CMDQUEUE_CAPACITY * CMDQUEUE_ENTRY_SIZE

wUsedObjectPals:: db
for n, 8
wLoadedObjPal{d:n}:: db
endr
wNeededPalIndex:: db
wFollowerPalette:: ds 2 * 2 ; the follower's two arranged colors, for PAL_OW_FOLLOWER
; One entry per PAL_OW_MON_* index: the arranged colors of a Pokemon standing on this map.
; Claimed in order as objects load and reset by LoadMapObjects, so an index only means anything
; for the map it was claimed on.
; The one entry past the end is scratch: ClaimOverworldMonPalette writes the colors it is
; looking for into it before searching, so the search compares memory against memory.
wOverworldMonPals:: ds (NUM_OW_MON_PALS + 1) * OW_MON_PAL_LENGTH
wNumOverworldMonPals:: db

; The species of each population member on the current map, one 16-bit index per slot, 0 for a
; slot with none. The one part of a population that survives a save (see
; docs/overworld_pokemon.md): a continue keeps these and rolls everything else afresh. Written
; by every roll of a member, so a species-mode reroll keeps it current too.
wPopulationSpecies:: ds NUM_OW_MON_SLOTS * 2

wMapObjects::
wPlayerObject:: map_object wPlayer ; player is map object 0
; wMap1Object - wMap15Object
for n, 1, NUM_OBJECTS
wMap{d:n}Object:: map_object wMap{d:n}
endr

wObjectMasks:: ds NUM_OBJECTS

wVariableSprites:: ds $100 - SPRITE_VARS

wMapNameSignFlags:: db

wTimeOfDayPal:: db
wTimeOfDayPalset:: db
wCurTimeOfDay:: db

wSecretID:: dw
wStatusFlags::
; bit 0: pokedex
; bit 1: unown dex
; bit 2: flash
; bit 3: caught pokerus
; bit 4: rocket signal
; bit 5: wild encounters on/off
; bit 6: hall of fame
; bit 7: bug contest on
	db

wStatusFlags2::
; bit 0: rockets
; bit 1: safari game (unused)
; bit 2: bug contest timer
; bit 3: unused
; bit 4: bike shop call
; bit 5: unused
; bit 6: reached goldenrod
; bit 7: rockets in mahogany
	db

wMoney:: ds 3
wMomsMoney:: ds 3

wMomSavingMoney::
; bit 0: saving some money
; bit 1: saving half money (unused)
; bit 2: saving all money (unused)
; bit 7: active
	db

wCoins:: dw

wBadges::
wJohtoBadges:: flag_array NUM_JOHTO_BADGES
wKantoBadges:: flag_array NUM_KANTO_BADGES

wTMsHMs:: ds NUM_TMS + NUM_HMS

wNumItems:: db
wItems:: ds MAX_ITEMS * 3 + 1

; One flag per key item, numbered by the low byte of its item index (key items start at $0100).
wKeyItemFlags:: flag_array NUM_KEY_ITEM_POCKET

wNumBalls:: db
wBalls:: ds MAX_BALLS * 2 + 1

wNumPCItems:: db
wPCItems:: ds MAX_PC_ITEMS * 3 + 1

wPokegearFlags::
; bit 0: map
; bit 1: radio
; bit 2: phone
; bit 3: expn
; bit 7: on/off
	db
wRadioTuningKnob:: db
wLastDexMode:: db
wFollowerState:: db
wWhichRegisteredItem:: db
wRegisteredItem:: db

wPlayerState:: db

wHallOfFameCount:: db

wTradeFlags:: flag_array NUM_NPC_TRADES
wMooMooBerries:: db
wUndergroundSwitchPositions:: db
wFarfetchdPosition:: db

; map scene ids
wPokecenter2FSceneID::                            db
wTradeCenterSceneID::                             db
wColosseumSceneID::                               db
wTimeCapsuleSceneID::                             db
wPowerPlantSceneID::                              db
wCeruleanGymSceneID::                             db
wRoute25SceneID::                                 db
wTrainerHouseB1FSceneID::                         db
wVictoryRoadGateSceneID::                         db
wSaffronMagnetTrainStationSceneID::               db
wRoute16GateSceneID::                             db
wRoute17Route18GateSceneID::                      db
wIndigoPlateauPokecenter1FSceneID::               db
wWillsRoomSceneID::                               db
wKogasRoomSceneID::                               db
wBrunosRoomSceneID::                              db
wKarensRoomSceneID::                              db
wLancesRoomSceneID::                              db
wHallOfFameSceneID::                              db
wRoute27SceneID::                                 db
wNewBarkTownSceneID::                             db
wElmsLabSceneID::                                 db
wPlayersHouse1FSceneID::                          db
wRoute29SceneID::                                 db
wCherrygroveCitySceneID::                         db
wMrPokemonsHouseSceneID::                         db
wRoute32SceneID::                                 db
wRoute35NationalParkGateSceneID::                 db
wRoute36SceneID::                                 db
wRoute36NationalParkGateSceneID::                 db
wAzaleaTownSceneID::                              db
wGoldenrodGymSceneID::                            db
wGoldenrodMagnetTrainStationSceneID::             db
wGoldenrodPokecenter1FSceneID::                   db
wOlivineCitySceneID::                             db
wRoute34SceneID::                                 db
wRoute34IlexForestGateSceneID::                   db
wEcruteakTinTowerEntranceSceneID::                db
wWiseTriosRoomSceneID::                           db
wEcruteakPokecenter1FSceneID::                    db
wEcruteakGymSceneID::                             db
wMahoganyTownSceneID::                            db
wRoute42SceneID::                                 db
wCianwoodCitySceneID::                            db
wBattleTower1FSceneID::                           db
wBattleTowerBattleRoomSceneID::                   db
wBattleTowerElevatorSceneID::                     db
wBattleTowerHallwaySceneID::                      db
wBattleTowerOutsideSceneID::                      db
wRoute43GateSceneID::                             db
wMountMoonSceneID::                               db
wSproutTower3FSceneID::                           db
wTinTower1FSceneID::                              db
wBurnedTower1FSceneID::                           db
wBurnedTowerB1FSceneID::                          db
wRadioTower5FSceneID::                            db
wRuinsOfAlphOutsideSceneID::                      db
wRuinsOfAlphResearchCenterSceneID::               db
wRuinsOfAlphHoOhChamberSceneID::                  db
wRuinsOfAlphKabutoChamberSceneID::                db
wRuinsOfAlphOmanyteChamberSceneID::               db
wRuinsOfAlphAerodactylChamberSceneID::            db
wRuinsOfAlphInnerChamberSceneID::                 db
wMahoganyMart1FSceneID::                          db
wTeamRocketBaseB1FSceneID::                       db
wTeamRocketBaseB2FSceneID::                       db
wTeamRocketBaseB3FSceneID::                       db
wGoldenrodUndergroundSwitchRoomEntrancesSceneID:: db
wSilverCaveRoom3SceneID::                         db
wVictoryRoadSceneID::                             db
wDragonsDenB1FSceneID::                           db
wDragonShrineSceneID::                            db
wOlivinePortSceneID::                             db
wVermilionPortSceneID::                           db
wFastShip1FSceneID::                              db
wFastShipB1FSceneID::                             db
wMountMoonSquareSceneID::                         db

; unused: rematches once counted fights here; kept so the save layout does not move
	ds 24

wEventFlags:: flag_array NUM_EVENTS

wCurBox:: db

wCelebiEvent::
; bit 2: forest is restless
	db

wBikeFlags::
; bit 0: using strength
; bit 1: always on bike
; bit 2: downhill
	db

wCurMapSceneScriptPointer:: dw

wCurCaller:: dw
wCurMapWarpEventCount:: db
wCurMapWarpEventsPointer:: dw
wCurMapCoordEventCount:: db
wCurMapCoordEventsPointer:: dw
wCurMapBGEventCount:: db
wCurMapBGEventsPointer:: dw
wCurMapObjectEventCount:: db
wCurMapObjectEventsPointer:: dw
wCurMapSceneScriptCount:: db
wCurMapSceneScriptsPointer:: dw
wCurMapCallbackCount:: db
wCurMapCallbacksPointer:: dw

; Sprite id of each decoration
wDecoBed::           db
wDecoCarpet::        db
wDecoPlant::         db
wDecoPoster::        db
wDecoConsole::       db
wDecoLeftOrnament::  db
wDecoRightOrnament:: db
wDecoBigDoll::       db

; Items bought from Mom
wWhichMomItem:: db
wWhichMomItemSet:: db
wMomItemTriggerBalance:: ds 3

wDailyResetTimer:: dw
wDailyFlags1:: db
wDailyFlags2:: db
wDailyFlags3:: db
; Where older saves kept the swarms: three active slots, the day's pick and two days of history.
; The swarms now live in wSwarmState, saved in blocks of their own. LoadSwarmState brings an old
; save's across from here once and zeroes these; nothing else reads or writes them.
wV1ActiveSwarms:: ds V1_MAX_ACTIVE_SWARMS
wV1DailySwarm:: db
wV1SwarmHistory:: ds V1_SWARM_HISTORY
wTimerEventStartDay:: db

wFruitTreeFlags:: flag_array NUM_FRUIT_TREES

wLuckyNumberDayTimer:: dw

wSpecialPhoneCallID:: db

wBugContestStartTime:: ds 4 ; day, hour, min, sec

; Which island the mystery-island boat went to last, plus one, so that the zero a fresh save starts
; with means "never sailed".
wMysteryIslandLast:: db
; The Open League's lineup: an E4_ROSTER_* id per seat, all zero until rolled
; (engine/events/elite_four_lineup.asm).
wEliteFourLineup:: ds NUM_E4_SEATS
wEliteFourLastChampion:: db ; an E4_ROSTER_* id, set by the Hall of Fame
wShipwreckCargoSpot:: db ; which of this trip's Shipwreck Beach dig spots (1-10) holds the cargo
wBuenasPassword:: db
wBlueCardBalance:: db
wDailyRematchFlags:: ds 4
wDailyPhoneItemFlags:: ds 4
wDailyPhoneRematchDayFlags:: ds 4
wKenjiBreakTimer:: db ; Kenji

wStepCount:: db
wPoisonStepCount:: db

wHappinessStepCount:: db


wParkBallsRemaining::
wSafariBallsRemaining:: db

wPhoneList:: flag_array NUM_PHONE_CONTACTS
wPhoneListEnd::

wLuckyNumberShowFlag:: db
wLuckyIDNumber:: dw

wRepelEffect:: db ; If a Repel is in use, it contains the nr of steps it's still active
wRepelType:: db ; bits 0-1: which Repel is in use (REPEL_TYPE_* constants); bits 2-7 are free
wBikeStep:: dw
wKurtApricornQuantity:: db

wPlayerDataEnd::

wCurMapData::

wVisitedSpawns:: flag_array NUM_SPAWNS

wDigWarpNumber:: db
wDigMapGroup::   db
wDigMapNumber::  db

; used on maps like second floor pokécenter, which are reused, so we know which
; map to return to
wBackupWarpNumber:: db
wBackupMapGroup::   db
wBackupMapNumber::  db

wLastSpawnMapGroup:: db
wLastSpawnMapNumber:: db

wWarpNumber:: db
wMapGroup:: db
wMapNumber:: db
wYCoord:: db
wXCoord:: db
wScreenSave:: ds SCREEN_META_WIDTH * SCREEN_META_HEIGHT

wCurMapDataEnd::


SECTION "Party", WRAMX

wPokemonData::

wPartyCount::   db
wPartySpecies:: ds PARTY_LENGTH
wPartyEnd::     db ; older code doesn't check wPartyCount

wPartyMons::
; wPartyMon1 - wPartyMon6
for n, 1, PARTY_LENGTH + 1
wPartyMon{d:n}:: party_struct wPartyMon{d:n}
endr

wPartyMonOTs::
; wPartyMon1OT - wPartyMon6OT
for n, 1, PARTY_LENGTH + 1
wPartyMon{d:n}OT:: ds NAME_LENGTH
endr

wPartyMonNicknames::
; wPartyMon1Nickname - wPartyMon6Nickname
for n, 1, PARTY_LENGTH + 1
wPartyMon{d:n}Nickname:: ds MON_NAME_LENGTH
endr
wPartyMonNicknamesEnd::

wPokedexCaught:: flag_array NUM_POKEMON
wEndPokedexCaught::

wPokedexSeen:: flag_array NUM_POKEMON
wEndPokedexSeen::

wUnownDex:: ds NUM_UNOWN + 1 ; Space for each unown number and 1 for the terminator ; TODO: this could be a bit array to save space
wUnlockedUnowns:: db
wFirstUnownSeen:: db

wDayCareMan::
; bit 7: active
; bit 6: egg ready
; bit 5: monsters are compatible
; bit 0: monster 1 in day-care
	db

wBreedMon1Nickname:: ds MON_NAME_LENGTH
wBreedMon1OT:: ds NAME_LENGTH
wBreedMon1:: box_struct wBreedMon1

wDayCareLady::
; bit 7: active
; bit 0: monster 2 in day-care
	db

wStepsToEgg::
	db
wBreedMotherOrNonDitto::
;  z: yes
; nz: no
	db

wBreedMon2Nickname:: ds MON_NAME_LENGTH
wBreedMon2OT:: ds NAME_LENGTH
wBreedMon2:: box_struct wBreedMon2

wEggMonNickname:: ds MON_NAME_LENGTH
wEggMonOT:: ds NAME_LENGTH
wEggMon:: box_struct wEggMon

wBugContestSecondPartySpecies:: db
wContestMon:: party_struct wContestMon

wFishingSwarmFlag:: db

wRoamMon1:: roam_struct wRoamMon1
wRoamMon2:: roam_struct wRoamMon2
wRoamMon3:: roam_struct wRoamMon3

wRoamMons_CurMapNumber:: db
wRoamMons_CurMapGroup:: db
wRoamMons_LastMapNumber:: db
wRoamMons_LastMapGroup:: db

wBestMagikarpLengthFeet:: db
wBestMagikarpLengthInches:: db
wMagikarpRecordHoldersName:: ds NAME_LENGTH

wPokemonDataEnd::
wGameDataEnd::


SECTION "Swarm State", WRAMX, BANK[1]

; The swarms, saved in SRAM blocks of their own (sSwarmState) so that adding the evening pick moved
; nothing in the save. Out here past wGameDataEnd, so a new game clears it itself (ClearSwarmState).
wSwarmState::
; Which swarms are running, as SWARM_* row ids, 0 for an empty slot. Several can be active at
; once as long as they are on different maps, or on the same map with different terrain -- the
; phone calls and the radio's two picks each claim a slot. Cleared at midnight.
wActiveSwarms:: ds MAX_ACTIVE_SWARMS
; The Collection Guild's picks for today, by SWARM_PICK_*, as SWARM_* ids, 0 for one not rolled
; yet. A pick only goes into wActiveSwarms once the player hears it announced. Cleared at midnight.
wDailySwarms:: ds NUM_SWARM_PICKS
; The Guild's picks on the last two days the game was running, most recent day first, 0 for none.
; The radio won't pick any of them again. Shifted at midnight, never cleared.
wSwarmHistory:: ds NUM_SWARM_HISTORY
wSwarmStateEnd::


SECTION "Move Tutor Lists", WRAMX, BANK[1]

; Two move lists that are never open at once, sharing their room. Out here past wGameDataEnd, so
; they move nothing in the save.
UNION
; The Gen 1 tutor's move list for the mon being taught (engine/events/gen1_tutor.asm), in
; ScrollingMenu's form: a count, the moves as their places in Gen1TutorMoves, then -1.
wGen1TutorMoveCount:: db
wGen1TutorMoves:: ds MAX_GEN1_TUTOR_MOVES + 1
NEXTU
; The Move Reminder's list for the mon being reminded (engine/events/move_reminder.asm), in
; ScrollingMenu's form: a count, the moves' places in the list, then -1; then each move's index in
; those places.
wMoveReminderMoveCount:: db
wMoveReminderMoves:: ds MAX_MOVE_REMINDER_MOVES + 1
wMoveReminderMoveIndexes:: ds MAX_MOVE_REMINDER_MOVES * 2
wMoveReminderLevel:: db
ENDU


SECTION "Select Wheel RAM", WRAMX, BANK[1]

; The Select wheel (engine/overworld/select_wheel.asm) and the Pokégear card it opens. Past
; wGameDataEnd, so it moves nothing in the save.
wSelectWheelSlots:: db ; the slots that can be used, 1 << SELECTWHEEL_*
wSelectWheelChoice:: db ; the slot picked, SELECTWHEEL_* + 1, or 0 for none
; The card the Pokégear opens on, POKEGEARCARD_*; it sets this back to the clock as it opens.
wPokegearStartCard:: db


SECTION "Select Wheel Pals", WRAMX, BANK[5]

; The two sprite palettes the Select wheel's icons borrow, kept to put back as it closes.
wSelectWheelSavedOBPals:: ds 2 palettes


SECTION "Overworld Wild Mon", WRAMX, BANK[1]

; The rolled encounters standing on the current map, one per SPRITE_OW_MON_* slot. Filled when the
; map is entered and read by both the overworld sprite and the battle.
;
; Deliberately its own section rather than a spot inside wGameData: this is per-visit state, and
; the free space at the top of bank 1 sits past wGameDataEnd, so it costs nothing in the save and
; shifts nothing. It cannot live in a SECTION UNION either -- the battle has to read it after
; something else would have reused that memory.
wOverworldMonEncounters:: ds NUM_OW_MON_SLOTS * OW_MON_ENCOUNTER_LENGTH

; One bit per slot: set when that slot's mon rides on the surface instead of sinking to the waist.
; A bitmask rather than a look through the roster because CopySpriteMovementData reads it, and that
; lives in ROM0 -- a lookup there would mean a bank switch on every object that scrolls onto screen.
wOverworldMonOnSurface:: db

; Which slot the battle now starting is against, 1-based, 0 for none, and the map object it came
; from. hLastTalked is what `disappear LAST_TALKED` reads, and a battle is free to clobber HRAM,
; so the object index is kept here and put back afterwards.
wOverworldMonBattleSlot:: db
wOverworldMonBattleObject:: db

; Scratch for RollOverworldMons. The roll is assembled here and copied into the slot in one go, so
; that a half-rolled encounter is never visible to anything.
wOverworldMonRollBuffer:: ds OW_MON_ENCOUNTER_LENGTH
wOverworldMonRollCount:: db   ; how many this map can have out at once
wOverworldMonRollChance:: db  ; the chance each one shows up
wOverworldMonRollSlot:: db    ; the 0-based slot being filled

; The swarm on the terrain being rolled, worked out once per pass. The rows mask says which of this
; time of day's roster rows it takes over; 0 when the map is not swarming on this terrain.
wOverworldMonSwarmTerrain:: db ; SWARM_GRASS or SWARM_WATER
wOverworldMonSwarmRows:: db
wOverworldMonSwarmSpecies:: dw
wOverworldMonSwarmForm:: db
wOverworldMonSwarmAltShiny:: db ; SWARM_ALT_SHINY if the swarm's shinies are alternates at its odds, else 0
; What supplied the mon .RollForm is rolling: 0 the route's roster, OW_ROLL_FROM_POPULATION a
; population, any other value the swarm (that row's bit).
wOverworldMonRollFromSwarm:: db
wSwarmRespawnPending:: db ; set by RerollSwarmOverworldMons, spent by PlacePopulationAndSpawn

; The wandering slot each roaming beast took this visit, 1-based, 0 for none: Raikou, then Entei.
wOverworldMonBeastSlots:: ds 2
wOverworldMonBeastCandidates:: db ; scratch for PlaceRoamingBeasts: the grass slots that rolled a mon
; RerollSwarmOverworldMons keeps the beasts through its reroll: their slots and encounters wait here.
wOverworldMonRerolling:: db
wOverworldMonBeastSaveSlots:: ds 2
wOverworldMonBeastSave:: ds 2 * OW_MON_ENCOUNTER_LENGTH
; Set while a battle moves the roamers: one on the player's map holds still, unless its species ID
; is wRoamMonsHoldExcept (the roamer just fought).
wRoamMonsHold:: db
wRoamMonsHoldExcept:: db

; The population this map carries, if any -- see docs/overworld_pokemon.md. Rolled on entry
; like everything above; nothing here survives a save.
wPopulationRow:: dw   ; its row in MonPopulations, past the map id
wPopulationMode:: db  ; POP_REROLL_SPECIES or POP_REROLL_STATS
wPopulationEntry:: dw ; the roster entry the member being rolled draws from

; Where each member stands, in map coordinates, and which slots have been placed at all. Map
; objects are re-read from ROM on every warp, so the chosen tiles have to live here to be
; reapplied. The bounds are the smallest rectangle around this map's spawn areas, worked out once
; per placement pass.
wPopulationPositions:: ds NUM_OW_MON_SLOTS * 2
wPopulationPlaced:: db  ; one bit per slot
wPopulationBounds:: ds SPAWN_AREA_LENGTH
wPopulationSeed:: dw ; placement's own generator; see PlacePopulation.PlacementRandom
wPopulationRestore:: db ; TRUE while the continue path rolls: keep wPopulationSpecies

; A bit per slot (1 << slot) whose roll turned up a shiny, cleared once the chime has played. The
; sound cannot be played at roll time -- that happens inside HandleNewMap, with InitSound and the
; map music still to come. Emptying or overwriting a slot clears its bit, so the chime never
; announces a shiny that is no longer there.
wOverworldMonShinyPending:: db

; The last NUM_REMEMBERED_SHINIES shinies the wandering mon rolled, newest first; see
; constants/overworld_mon_constants.asm. Saved in SRAM blocks of its own (sRememberedShinies), so
; it lives out here past wGameDataEnd and moves nothing in the save.
wRememberedShinies:: ds NUM_REMEMBERED_SHINIES * REMEMBERED_SHINY_LENGTH
wRememberedShiniesEnd::
; Scratch for recording one: the roster row .RollOneSlot picked; the swarm's SWARM_* id, from
; GetSwarmSpeciesForMap; and, once .RollForm has made it shiny, its REMEMBERED_* kind + 1 (0 for a
; shiny not to remember).
wOverworldMonRollRow:: db
wOverworldMonSwarmId:: db
wOverworldMonRecordShiny:: db


SECTION "Pic Animations", WRAMX

wTempTilemap::
; 20x18 grid of 8x8 tiles
	ds SCREEN_AREA

; PokeAnim data
wPokeAnimStruct::
wPokeAnimSceneIndex:: db
wPokeAnimPointer:: dw
wPokeAnimSpecies:: db
wPokeAnimForm:: db
wPokeAnimSpeciesOrMonWithForm:: db
wPokeAnimGraphicStartTile:: db
wPokeAnimCoord:: dw
wPokeAnimFrontpicHeight:: db
wPokeAnimIdleFlag:: db
wPokeAnimSpeed:: db
wPokeAnimPointerBank:: db
wPokeAnimPointerAddr:: dw
wPokeAnimFramesBank:: db
wPokeAnimFramesAddr:: dw
wPokeAnimBitmaskBank:: db
wPokeAnimBitmaskAddr:: dw
wPokeAnimFrame:: db
wPokeAnimJumptableIndex:: db
wPokeAnimRepeatTimer:: db
wPokeAnimCurBitmask:: db
wPokeAnimWaitCounter:: db
wPokeAnimCommand:: db
wPokeAnimParameter:: db
	ds 1
wPokeAnimBitmaskCurCol:: db
wPokeAnimBitmaskCurRow:: db
wPokeAnimBitmaskCurBit:: db
wPokeAnimBitmaskBuffer:: ds 7
	ds 2
wPokeAnimStructEnd::


SECTION "16-bit WRAM tables", WRAMX
; align this section to $100
	wram_conversion_table wPokemonIndexTable, MON_TABLE
	wram_conversion_table wMoveIndexTable, MOVE_TABLE
	wram_conversion_table wItemIndexTable, ITEM_TABLE


SECTION "Battle Tower RAM", WRAMX

w3_d000:: ds 1
w3_d080:: ds 1
w3_d090:: ds $70

w3_d100::
wBT_OTTrainer:: battle_tower_struct wBT_OT
	ds $20
wBT_TrainerTextIndex:: db
	ds 1
w3_d202:: battle_tower_struct w3_d202
w3_d2e2:: battle_tower_struct w3_d2e2
w3_d3c2:: battle_tower_struct w3_d3c2
w3_d4a2:: battle_tower_struct w3_d4a2
w3_d582:: battle_tower_struct w3_d582
w3_d662:: battle_tower_struct w3_d662

w3_d742:: battle_tower_struct w3_d742

UNION
;w3_d800:: ds TILEMAP_WIDTH * SCREEN_HEIGHT

NEXTU
wBTChoiceOfLvlGroup:: db
	ds $1
w3_d80e:: db
ENDU

SECTION "Metatiles", WRAMX

wDecompressedMetatiles:: ds 256 * 16


SECTION "Attributes", WRAMX

wDecompressedAttributes:: ds 256 * 16


SECTION "GBC Video", WRAMX, ALIGN[8]

; eight 4-color palettes each
wGBCPalettes:: ; used only for BANK(wGBCPalettes)
wBGPals1:: ds 8 palettes
wOBPals1:: ds 8 palettes
wBGPals2:: ds 8 palettes
wOBPals2:: ds 8 palettes

	align 8
wLYOverrides:: ds SCREEN_HEIGHT_PX
wLYOverridesEnd::

	ds 1

wMagnetTrain:: ; used only for BANK(wMagnetTrain)
wMagnetTrainDirection:: db
wMagnetTrainInitPosition:: db
wMagnetTrainHoldPosition:: db
wMagnetTrainFinalPosition:: db
wMagnetTrainPlayerSpriteInitX:: db

wPalFadeDelayFrames:: db
wPalFadeDelay:: db

; the player's pic colors (skin, clothes), read where the palette loaders read wBGPals1
wPlayerPicColors:: ds 2 * COLOR_SIZE

	ds 104 - 2 * COLOR_SIZE

	align 8
wLYOverridesBackup:: ds SCREEN_HEIGHT_PX
wLYOverridesBackupEnd::


SECTION "Used Storage", WRAMX

wPokeDBUsedEntries::
wPokeDB1UsedEntries:: flag_array MONDB_ENTRIES
wPokeDB2UsedEntries:: flag_array MONDB_ENTRIES
wPokeDBUsedEntriesEnd::


SECTION "Battle Animations", WRAMX

wBattleAnimTileDict::
; wBattleAnimTileDict pairs keys with values
; keys: BATTLE_ANIM_GFX_* indexes (taken from anim_*gfx arguments)
; values: vTiles0 offsets
	ds NUM_BATTLEANIMTILEDICT_ENTRIES * 2

wActiveAnimObjects::
; wAnimObject1 - wAnimObject10
for n, 1, NUM_BATTLE_ANIM_STRUCTS + 1
wAnimObject{d:n}:: battle_anim_struct wAnimObject{d:n}
endr

wActiveBGEffects::
; wBGEffect1 - wBGEffect5
for n, 1, NUM_BG_EFFECTS + 1
wBGEffect{d:n}:: battle_bg_effect wBGEffect{d:n}
endr

wLastAnimObjectIndex:: db

wBattleAnimFlags:: db
wBattleAnimAddress:: dw
wBattleAnimBank:: db
wBattleAnimDelay:: db
wBattleAnimParent:: dw
wBattleAnimParentBank:: db
wBattleAnimLoops:: db
wBattleAnimVar:: db
wBattleAnimByte:: db
wBattleAnimOAMPointerLo:: db

; Beside a 7x7 back pic: bit n set when tile n of the enemy's or the back pic's stand-in rows is
; blank, and the mask BattleAnimOAMUpdate is skipping by (0 for none)
wBattlerRowsBlankEnemy:: ds 3
wBattlerRowsBlankHead:: ds 3
wBattlerRowsSkipMask:: dw

UNION
wBattleObjectTempID:: dw
wBattleObjectTempXCoord:: db
wBattleObjectTempYCoord:: db
wBattleObjectTempParam:: db

NEXTU
wBattleBGEffectTempID:: db
wBattleBGEffectTempJumptableIndex:: db
wBattleBGEffectTempTurn:: db
wBattleBGEffectTempParam:: db

NEXTU
wBattleAnimTempOAMFlags:: db
wBattleAnimTempFixY:: db
wBattleAnimTempTileID:: db
wBattleAnimTempXCoord:: db
wBattleAnimTempYCoord:: db
wBattleAnimTempXOffset:: db
wBattleAnimTempYOffset:: db
wBattleAnimTempFrameOAMFlags:: db
wBattleAnimTempPalette:: db

NEXTU
wBattleAnimGFXTempTileID::
wBattleAnimGFXTempPicHeight:: db
wBattleAnimGFXTempRows:: db

NEXTU
wBattleSineWaveTempProgress:: db
wBattleSineWaveTempOffset:: db
wBattleSineWaveTempAmplitude:: db
wBattleSineWaveTempTimer:: db

NEXTU
wBattlePicResizeTempBaseTileID:: db
wBattlePicResizeTempPointer:: dw
ENDU

UNION
	ds 50
wBattleAnimEnd::

NEXTU
wSurfWaveBGEffect:: ds $40
wSurfWaveBGEffectEnd::
ENDU


SECTION "Pokedex Listings", WRAMX

wPokedexOrder:: ds 2 * (NUM_POKEMON + 1) ; enough room to expand to 1,407 entries


SECTION "Pokedex Forms", WRAMX

; The forms and alternate shinies the Pokédex has recorded (engine/pokedex/dex_forms.asm). Saved to
; SRAM copies of their own rather than inside wGameData, so saves made before it load unchanged.
wDexForms::
wDexFormsCaught:: flag_array DEX_FORM_FLAG_CAPACITY
wDexAltShiniesCaught:: flag_array DEX_ALT_SHINY_CAPACITY
wDexFormsEnd::

; The second block of form flags, numbered by DexFormFlagRows2, saved to copies of its own
wDexForms2::
wDexFormsCaught2:: flag_array DEX_FORM_FLAG_CAPACITY_2
wDexForms2End::

wDexFormsHold:: db ; nonzero while a mon is added that mustn't count as met (GiveEgg)


SECTION "Berry Pocket RAM", WRAMX, BANK[1]

; The Berries pocket: how many of each berry and apricorn the player has, MAX_BERRY_COUNT at most,
; in BerryPocketItems' order. Saved to SRAM copies of its own rather than inside wPlayerData, so an
; older save loads unchanged and brings its bag's berries and apricorns across (LoadBerryPocket).
; Out here past wGameDataEnd, so a new game clears it itself (ClearBerryPocket).
wBerryCounts:: ds NUM_BERRY_POCKET
wBerryCountsEnd::

wBerriesPocketCursor::         db
wBerriesPocketScrollPosition:: db


SECTION "Plushes", WRAMX

; The plushes won from the CRANE GAME, one bit a species. Saved to SRAM copies of
; their own rather than inside wGameData, so saves made before it load as none won.
wPlushes::
wPlushesWon:: flag_array NUM_PLUSH_SPECIES
wPlushesDay:: db ; the day (wCurDay) today's picks were made
wPlushesToday:: ds CRANE_STOCK ; today's plushes, species indexes picked at random; 0 for none (an item
                               ; ball in its place), CRANE_TODAY_BALL_WON once that ball is won
wPlushesOrdered:: db ; the plush ordered from the restock man, for the next new day's picks; 0 for none
wPlushesOffers:: ds CRANE_OFFERS ; the three he offers, kept for the day he offered them; 0 for none
wPlushesOrderDay:: db ; that day (wCurDay)
wPlushesBallWon:: db ; TRUE once today's item ball (the one after the plushes) is won
wPlushesLeft::  db ; the plush on the bedroom's left doll spot, when it's DECO_LEFT_PLUSH: a species index
wPlushesRight:: db ; and on the right, when it's DECO_RIGHT_PLUSH
wPlushesEnd::


SECTION "Scratch RAM", WRAMX

UNION
wScratchTilemap:: ds TILEMAP_AREA
wScratchAttrmap:: ds TILEMAP_AREA

NEXTU
wDecompressScratch:: ds $100 tiles

NEXTU

	ds $80 tiles
wDecompressEnemyFrontpic:: ds $80 tiles

NEXTU
; unidentified uses
w6_d000:: ds $1000
ENDU


SECTION "Stack RAM", WRAMX

wWindowStack:: ds $1000 - 1
wWindowStackBottom:: ds 1

ENDSECTION


SECTION "Key Items List", WRAM0

UNION
; The key items the player has, in item order, laid out like a pocket for the bag's menus. Not
; saved: RefreshKeyItemsList rebuilds it from wKeyItemFlags whenever one is gained or lost, and on load.
wNumKeyItems:: db
wKeyItems:: ds NUM_KEY_ITEM_POCKET + 1
NEXTU
; The Berries pocket's list, for its scrolling menu only: the low byte of each index the player has
; any of, in wBerryCounts' order. BuildBerriesList fills it just before the menu runs, and the bag
; rebuilds the key items list over it as soon as the menu returns, so the key items list is the one
; anything else ever sees here.
wNumBerries:: db
wBerries:: ds NUM_BERRY_POCKET + 1
ENDU


SECTION "Rocket Mon", WRAM0

; ROCKET_MON_* bits for a grass or surf battle or a scripted one, 0 for none. Set by
; ApplySwarmToWildSlot or a map script's loadmem, and used up by LoadEnemyMon.
wTempWildMonRocket:: db
; The wandering-mon roll's: OW_PERK_ROCKET if the swarm is Team Rocket's, else 0.
wOverworldMonSwarmPerks:: db


SECTION "Map Icon Turns", WRAM0

; On the Pokegear map and the Fly map, icons sharing a landmark take turns (MapIcons_Rotate). Its
; own section, since both screens use it and neither's state should share its bytes.
; Icons sharing a landmark take turns (MapIcons_Rotate).
wMapIconCount:: db ; how many icons wMapIcons holds
wMapIconTimer:: db ; frames into the current turn
wMapIconTurn:: db ; which turn icons sharing a landmark are on
wMapIcons:: ds NUM_MAP_ICONS * 3 ; each icon's sprite anim struct (dw) and landmark, in turn order


SECTION "Map Icon Scratch", WRAM0

; MapIcons_Apply's scratch, apart from the rest of the turns: with them, that section no longer fit
; before the aligned "Overworld Map"
wMapIconGroupSize:: db
wMapIconRank:: db


SECTION "Music Duck", WRAM0

; nonzero: the music's channels play at half volume, the sound effects' as they are (the JUGGLER's
; beeps over the music). In WRAM0: the sound engine runs in VBlank, whatever WRAMX bank is in
wMusicDuck:: db


SECTION "RNG", WRAM0

; Random's state (home/random.asm). In WRAM0: VBlank advances it, whatever WRAMX bank is in
wRNGState:: ds 4
wRNGCumulativeDividerPlus:: dw
wRNGCumulativeDividerMinus:: db
