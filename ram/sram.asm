SECTION "Scratch", SRAM

UNION
sScratch:: ds $60 tiles

NEXTU
sEnemyFrontPicTileCount:: db
sPaddedEnemyFrontPic:: ds 7 * 7 tiles

ENDU

SECTION "SRAM Bank 0", SRAM

sPartyMail::
; sPartyMon1Mail - sPartyMon6Mail
for n, 1, PARTY_LENGTH + 1
sPartyMon{d:n}Mail:: mailmsg sPartyMon{d:n}Mail
endr

sPartyMailBackup::
; sPartyMon1MailBackup - sPartyMon6MailBackup
for n, 1, PARTY_LENGTH + 1
sPartyMon{d:n}MailBackup:: mailmsg sPartyMon{d:n}MailBackup
endr

sMailboxCount:: db
sMailboxes::
; sMailbox1 - sMailbox10
for n, 1, MAILBOX_CAPACITY + 1
sMailbox{d:n}:: mailmsg sMailbox{d:n}
endr

sMailboxCountBackup:: db
sMailboxesBackup::
; sMailbox1Backup - sMailbox10Backup
for n, 1, MAILBOX_CAPACITY + 1
sMailbox{d:n}Backup:: mailmsg sMailbox{d:n}Backup
endr

sMysteryGiftData::
sMysteryGiftItem:: db
sMysteryGiftUnlocked:: db
sBackupMysteryGiftItem:: db
sNumDailyMysteryGiftPartnerIDs:: db
sDailyMysteryGiftPartnerIDs:: ds MAX_MYSTERY_GIFT_PARTNERS * 2
sMysteryGiftDecorationsReceived:: flag_array NUM_NON_TROPHY_DECOS
	ds 4
sMysteryGiftTimer:: dw
	ds 1
sMysteryGiftTrainerHouseFlag:: db
sMysteryGiftPartnerName:: ds NAME_LENGTH
sMysteryGiftUnusedFlag:: db
sMysteryGiftTrainer:: ds wMysteryGiftTrainerEnd - wMysteryGiftTrainer
sBackupMysteryGiftItemEnd::

	ds $30

sRTCStatusFlags:: db
	ds 7
sLuckyNumberDay:: db
sLuckyIDNumber::  dw

SECTION "Saved 16-bit conversion tables", SRAM
; the Pokémon index table isn't stored here to improve save data packing
sMoveIndexTable:: ds wMoveIndexTableEnd - wMoveIndexTable
sBackupMoveIndexTable:: ds wMoveIndexTableEnd - wMoveIndexTable
sItemIndexTable:: ds wItemIndexTableEnd - wItemIndexTable
sBackupItemIndexTable:: ds wItemIndexTableEnd - wItemIndexTable

SECTION "Backup Save", SRAM

sBackupOptions:: ds wOptionsEnd - wOptions

sBackupCheckValue1:: db ; loaded with SAVE_CHECK_VALUE_1, used to check save corruption

sBackupSaveData::

sBackupGameData::
sBackupPlayerData::  ds wPlayerDataEnd - wPlayerData
sBackupCurMapData::  ds wCurMapDataEnd - wCurMapData
sBackupPokemonData:: ds wPokemonDataEnd - wPokemonData
sBackupGameDataEnd::

sBackupPokemonIndexTable:: ds wPokemonIndexTableEnd - wPokemonIndexTable

sBackupConversionTableChecksum:: dw

sBackupSaveDataEnd::

sBackupChecksum:: dw

sBackupCheckValue2:: db ; loaded with SAVE_CHECK_VALUE_2, used to check save corruption

sStackTop:: dw

if DEF(_DEBUG)
sDebugTimeCyclesSinceLastCall:: db
endc


SECTION "Save", SRAM

sOptions:: ds wOptionsEnd - wOptions

sCheckValue1:: db ; loaded with SAVE_CHECK_VALUE_1, used to check save corruption

sSaveData::

sGameData::
sPlayerData::  ds wPlayerDataEnd - wPlayerData
sCurMapData::  ds wCurMapDataEnd - wCurMapData
sPokemonData:: ds wPokemonDataEnd - wPokemonData
sGameDataEnd::

sPokemonIndexTable:: ds wPokemonIndexTableEnd - wPokemonIndexTable

sConversionTableChecksum:: dw

sSaveDataEnd::

sChecksum:: dw

sCheckValue2:: db ; loaded with SAVE_CHECK_VALUE_2, used to check save corruption


SECTION "Pokedex Forms Save", SRAM

; wDexForms, guarded by its own magic and checksum: older saves have neither, and load as nothing met
sDexFormsMagic:: dw
sDexForms:: ds wDexFormsEnd - wDexForms
sDexFormsChecksum:: dw


SECTION "Pokedex Forms Backup", SRAM

sBackupDexFormsMagic:: dw
sBackupDexForms:: ds wDexFormsEnd - wDexForms
sBackupDexFormsChecksum:: dw


SECTION "Pokedex Forms 2 Save", SRAM

; wDexForms2, the second block of form flags, with a magic and checksum of its own: saves from
; before it load it as nothing met, and their first block loads unchanged
sDexForms2Magic:: dw
sDexForms2:: ds wDexForms2End - wDexForms2
sDexForms2Checksum:: dw


SECTION "Pokedex Forms 2 Backup", SRAM

sBackupDexForms2Magic:: dw
sBackupDexForms2:: ds wDexForms2End - wDexForms2
sBackupDexForms2Checksum:: dw


SECTION "Remembered Shinies Save", SRAM

; wRememberedShinies, guarded by its own magic and checksum like the forms record: older saves have
; neither, and load as nothing remembered
sRememberedShiniesMagic:: dw
sRememberedShinies:: ds wRememberedShiniesEnd - wRememberedShinies
sRememberedShiniesChecksum:: dw


SECTION "Remembered Shinies Backup", SRAM

sBackupRememberedShiniesMagic:: dw
sBackupRememberedShinies:: ds wRememberedShiniesEnd - wRememberedShinies
sBackupRememberedShiniesChecksum:: dw


SECTION "Swarm State Save", SRAM

; wSwarmState, guarded by its own magic and checksum like the forms record: older saves have
; neither, and their swarms are brought across from wPlayerData's old bytes
sSwarmStateMagic:: dw
sSwarmState:: ds wSwarmStateEnd - wSwarmState
sSwarmStateChecksum:: dw


SECTION "Plushes Save", SRAM

; wPlushes, guarded by its own magic and checksum like the forms record: older saves have neither,
; and load as no plushes won
sPlushesMagic:: dw
sPlushes:: ds wPlushesEnd - wPlushes
sPlushesChecksum:: dw


SECTION "Plushes Backup", SRAM

sBackupPlushesMagic:: dw
sBackupPlushes:: ds wPlushesEnd - wPlushes
sBackupPlushesChecksum:: dw


SECTION "Berry Pocket Save", SRAM

; wBerryCounts, guarded by its own magic and checksum like the forms record: older saves have
; neither, and their bag's berries and apricorns are brought across from wItems
sBerryPocketMagic:: dw
sBerryCounts:: ds wBerryCountsEnd - wBerryCounts
sBerryPocketChecksum:: dw


SECTION "Berry Pocket Backup", SRAM

sBackupBerryPocketMagic:: dw
sBackupBerryCounts:: ds wBerryCountsEnd - wBerryCounts
sBackupBerryPocketChecksum:: dw


SECTION "Swarm State Backup", SRAM

sBackupSwarmStateMagic:: dw
sBackupSwarmState:: ds wSwarmStateEnd - wSwarmState
sBackupSwarmStateChecksum:: dw


SECTION "Box Metadata", SRAM

for n, 1, NUM_BOXES + 1
sNewBox{d:n}:: newbox sNewBox{d:n}
endr
sNewBoxEnd::

for n, 1, NUM_BOXES + 1
sBackupNewBox{d:n}:: newbox sBackupNewBox{d:n}
endr
sBackupNewBoxEnd::

sWritingBackup:: db ; 1 if we're saving, anything else if not.


SECTION "Link Battle Data", SRAM

sLinkBattleStats::
sLinkBattleWins::   dw
sLinkBattleLosses:: dw
sLinkBattleDraws::  dw

sLinkBattleRecord::
; sLinkBattleRecord1 - sLinkBattleRecord5
for n, 1, NUM_LINK_BATTLE_RECORDS + 1
sLinkBattleRecord{d:n}:: link_battle_record sLinkBattleRecord{d:n}
endr
sLinkBattleStatsEnd::


SECTION "SRAM Hall of Fame", SRAM

sHallOfFame::
; sHallOfFame1 - sHallOfFame30
for n, 1, NUM_HOF_TEAMS + 1
sHallOfFame{d:n}:: hall_of_fame sHallOfFame{d:n}
endr
sHallOfFameEnd::


SECTION "SRAM Crystal Data", SRAM

sGSBallFlag:: db

sCrystalData:: ds wCrystalDataEnd - wCrystalData

sGSBallFlagBackup:: db


SECTION "SRAM Battle Tower", SRAM

; Battle Tower data must be in SRAM because you can save and leave between battles
sBattleTowerChallengeState::
; 0: normal
; 2: battle tower
	db

sNrOfBeatenBattleTowerTrainers:: db
sBTChoiceOfLevelGroup:: db
; Battle Tower trainers are saved here, so nobody appears more than once
sBTTrainers:: ds BATTLETOWER_STREAK_LENGTH
sBattleTowerSaveFileFlags:: db
sBattleTowerReward:: db

sBTMonOfTrainers::
; team of previous trainer
; sBTMonPrevTrainer1 - sBTMonPrevTrainer3
for n, 1, BATTLETOWER_PARTY_LENGTH + 1
sBTMonPrevTrainer{d:n}:: dw
endr
; team of preprevious trainer
; sBTMonPrevPrevTrainer1 - sBTMonPrevPrevTrainer3
for n, 1, BATTLETOWER_PARTY_LENGTH + 1
sBTMonPrevPrevTrainer{d:n}:: dw
endr


; Each pokedb continues here once its own bank is full (see OpenPokeDB).
SECTION "PokeDB Bank 1 Ext", SRAM

sNewBoxMons1Ext:: pokedb sNewBoxMons1Ext, MONDB_EXT_ENTRIES


SECTION "PokeDB Bank 2 Ext", SRAM

sNewBoxMons2Ext:: pokedb sNewBoxMons2Ext, MONDB_EXT_ENTRIES


SECTION "PokeDB Bank 1", SRAM

sNewBoxMons1:: pokedb sNewBoxMons1, MONDB_MAIN_ENTRIES


SECTION "PokeDB Bank 2", SRAM

sNewBoxMons2:: pokedb sNewBoxMons2, MONDB_MAIN_ENTRIES
