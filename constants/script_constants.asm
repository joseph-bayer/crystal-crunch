; object constants
DEF PLAYER      EQU  0
DEF FOLLOWER    EQU  1
DEF LAST_TALKED EQU -2

; string buffer constants
	const_def
	const STRING_BUFFER_3 ; use wStringBuffer3
	const STRING_BUFFER_4 ; use wStringBuffer4
	const STRING_BUFFER_5 ; use wStringBuffer5
DEF NUM_STRING_BUFFERS EQU const_value

DEF STRING_BUFFER_LENGTH EQU 19

; FossilPic arguments (wScriptVar)
	const_def
	const MUSEUM_FOSSIL_AERODACTYL ; 0
	const MUSEUM_FOSSIL_KABUTOPS   ; 1
DEF NUM_MUSEUM_FOSSILS EQU const_value

; checkmoney/takemoney accounts
	const_def
	const YOUR_MONEY ; 0
	const MOMS_MONEY ; 1

; checkmoney/checkcoins return values
	const_def
	const HAVE_MORE   ; 0
	const HAVE_AMOUNT ; 1
	const HAVE_LESS   ; 2

; checkpokemail return values
	const_def
	const POKEMAIL_WRONG_MAIL ; 0
	const POKEMAIL_CORRECT    ; 1
	const POKEMAIL_REFUSED    ; 2
	const POKEMAIL_NO_MAIL    ; 3
	const POKEMAIL_LAST_MON   ; 4

; askforphonenumber return values
	const_def
	const PHONE_CONTACT_GOT     ; 0
	const PHONE_CONTACT_REFUSED ; 1

; trainertext arguments
	const_def
	const TRAINERTEXT_SEEN
	const TRAINERTEXT_WIN
	const TRAINERTEXT_LOSS

; readvar/writevar/loadvar arguments
; _GetVarAction.VarActionTable indexes (see engine/overworld/variables.asm)
	const_def
	const VAR_STRINGBUFFER2    ; 00
	const VAR_PARTYCOUNT       ; 01
	const VAR_BATTLERESULT     ; 02
	const VAR_BATTLETYPE       ; 03
	const VAR_TIMEOFDAY        ; 04
	const VAR_DEXCAUGHT        ; 05
	const VAR_DEXSEEN          ; 06
	const VAR_BADGES           ; 07
	const VAR_MOVEMENT         ; 08
	const VAR_FACING           ; 09
	const VAR_HOUR             ; 0a
	const VAR_WEEKDAY          ; 0b
	const VAR_MAPGROUP         ; 0c
	const VAR_MAPNUMBER        ; 0d
	const VAR_UNOWNCOUNT       ; 0e
	const VAR_ENVIRONMENT      ; 0f
	const VAR_BOXSPACE         ; 10
	const VAR_CONTESTMINUTES   ; 11
	const VAR_XCOORD           ; 12
	const VAR_YCOORD           ; 13
	const VAR_SPECIALPHONECALL ; 14
	const VAR_BT_WIN_STREAK    ; 15
	const VAR_KURT_APRICORNS   ; 16
	const VAR_CALLERID         ; 17
	const VAR_BLUECARDBALANCE  ; 18
	const VAR_BUENASPASSWORD   ; 19
	const VAR_KENJI_BREAK      ; 1a
	const VAR_DEXUNCAUGHT      ; 1b
	const VAR_FOLLOWERSTATE    ; 1c
DEF NUM_VARS EQU const_value

; variable action types
DEF RETVAR_STRBUF2 EQU 0 << 6
DEF RETVAR_ADDR_DE EQU 1 << 6
DEF RETVAR_EXECUTE EQU 2 << 6

; PlayerEventScriptPointers indexes (see engine/overworld/events.asm)
	const_def -1
	const PLAYEREVENT_MAPSCRIPT
	const PLAYEREVENT_NONE
	const PLAYEREVENT_SEENBYTRAINER
	const PLAYEREVENT_TALKTOTRAINER
	const PLAYEREVENT_ITEMBALL
	const PLAYEREVENT_CONNECTION
	const PLAYEREVENT_WARP
	const PLAYEREVENT_FALL
	const PLAYEREVENT_WHITEOUT
	const PLAYEREVENT_HATCH
	const PLAYEREVENT_JOYCHANGEFACING
	const PLAYEREVENT_WARP_PAD
DEF NUM_PLAYER_EVENTS EQU const_value

; PlayerMovementPointers indexes (see engine/overworld/events.asm)
	const_def
	const PLAYERMOVEMENT_NORMAL
	const PLAYERMOVEMENT_WARP
	const PLAYERMOVEMENT_TURN
	const PLAYERMOVEMENT_FORCE_TURN
	const PLAYERMOVEMENT_FINISH
	const PLAYERMOVEMENT_CONTINUE
	const PLAYERMOVEMENT_EXIT_WATER
	const PLAYERMOVEMENT_JUMP
DEF NUM_PLAYER_MOVEMENTS EQU const_value

; script data sizes (see macros/scripts/maps.asm)
DEF SCENE_SCRIPT_SIZE EQU  4 ; scene_script
DEF CALLBACK_SIZE     EQU  3 ; callback
DEF WARP_EVENT_SIZE   EQU  5 ; warp_event
DEF COORD_EVENT_SIZE  EQU  8 ; coord_event
DEF BG_EVENT_SIZE     EQU  5 ; bg_event
; An object_event is a map_object without its initial MAPOBJECT_OBJECT_STRUCT_ID
DEF OBJECT_EVENT_SIZE EQU MAPOBJECT_LENGTH - 1 ; 13

; A coord_event for scene -1 will always activate,
; regardless of the map's scene variable value.
DEF SCENE_ALWAYS EQU -1

; bg_event types
; BGEventJumptable indexes (see engine/overworld/events.asm)
	const_def
	const BGEVENT_READ
	const BGEVENT_UP
	const BGEVENT_DOWN
	const BGEVENT_RIGHT
	const BGEVENT_LEFT
	const BGEVENT_IFSET
	const BGEVENT_IFNOTSET
	const BGEVENT_ITEM
	const BGEVENT_COPY
DEF NUM_BGEVENTS EQU const_value

; object_event types
; ObjectEventTypeArray indexes (see engine/overworld/events.asm)
	const_def
	const OBJECTTYPE_SCRIPT
	const OBJECTTYPE_ITEMBALL
	const OBJECTTYPE_TRAINER
	const OBJECTTYPE_WILDMON ; a wandering Pokemon; walking beside it starts a wild battle
	const OBJECTTYPE_4
	const OBJECTTYPE_5
	const OBJECTTYPE_6
DEF NUM_OBJECT_TYPES EQU const_value

; command queue members
rsreset
DEF CMDQUEUE_TYPE            rb
DEF CMDQUEUE_ADDR            rb
DEF CMDQUEUE_02              rb
DEF CMDQUEUE_03              rb
DEF CMDQUEUE_04              rb
DEF CMDQUEUE_JUMPTABLE_INDEX rb
DEF CMDQUEUE_ENTRY_SIZE EQU _RS
DEF CMDQUEUE_CAPACITY EQU 4

; HandleQueuedCommand.Jumptable indexes (see engine/overworld/events.asm)
	const_def
	const CMDQUEUE_NULL
	const CMDQUEUE_TYPE1
	const CMDQUEUE_STONETABLE
	const CMDQUEUE_TYPE3
	const CMDQUEUE_TYPE4
DEF NUM_CMDQUEUE_TYPES EQU const_value

; elevfloor macro values
; ElevatorFloorNames indexes (see data/events/elevator_floors.asm)
	const_def
	const FLOOR_B4F
	const FLOOR_B3F
	const FLOOR_B2F
	const FLOOR_B1F
	const FLOOR_1F
	const FLOOR_2F
	const FLOOR_3F
	const FLOOR_4F
	const FLOOR_5F
	const FLOOR_6F
	const FLOOR_7F
	const FLOOR_8F
	const FLOOR_9F
	const FLOOR_10F
	const FLOOR_11F
	const FLOOR_ROOF
DEF NUM_FLOORS EQU const_value

; showemote arguments
; Emotes indexes (see data/sprites/emotes.asm)
	const_def
	const EMOTE_SHOCK
	const EMOTE_QUESTION
	const EMOTE_HAPPY
	const EMOTE_SAD
	const EMOTE_HEART
	const EMOTE_BOLT
	const EMOTE_SLEEP
	const EMOTE_FISH
	const EMOTE_SHADOW
	const EMOTE_ROD
	const EMOTE_BOULDER_DUST
	const EMOTE_GRASS_RUSTLE
	const EMOTE_POKE_BALL
DEF NUM_EMOTES EQU const_value
DEF EMOTE_FROM_MEM EQU -1
DEF EMOTE_LENGTH EQU 6

; fruittree arguments
; FruitTreeItems indexes (see data/items/fruit_trees.asm), each with the item its tree gives
MACRO fruittree_const
;\1: name: FRUITTREE_\1
;\2: item: the berry or apricorn the tree gives, as FRUITTREE_ITEM_<n>
	DEF FRUITTREE_ITEM_{d:const_value} EQU \2
	const FRUITTREE_\1
ENDM

	const_def 1
	fruittree_const ROUTE_29,                     BERRY        ; 01
	fruittree_const ROUTE_30_1,                   BERRY        ; 02
	fruittree_const ROUTE_38,                     BERRY        ; 03
	fruittree_const ROUTE_46_1,                   BERRY        ; 04
	fruittree_const ROUTE_30_2,                   PSNCUREBERRY ; 05
	fruittree_const ROUTE_33,                     PSNCUREBERRY ; 06
	fruittree_const ROUTE_31,                     BITTER_BERRY ; 07
	fruittree_const ROUTE_43,                     BITTER_BERRY ; 08
	fruittree_const VIOLET_CITY,                  PRZCUREBERRY ; 09
	fruittree_const ROUTE_46_2,                   PRZCUREBERRY ; 0a
	fruittree_const ROUTE_35,                     MYSTERYBERRY ; 0b
	fruittree_const ROUTE_45,                     MYSTERYBERRY ; 0c
	fruittree_const ROUTE_36,                     ICE_BERRY    ; 0d
	fruittree_const ROUTE_26,                     ICE_BERRY    ; 0e
	fruittree_const ROUTE_39,                     MINT_BERRY   ; 0f
	fruittree_const ROUTE_44,                     BURNT_BERRY  ; 10
	fruittree_const ROUTE_37_1,                   RED_APRICORN ; 11
	fruittree_const ROUTE_37_2,                   BLU_APRICORN ; 12
	fruittree_const ROUTE_37_3,                   BLK_APRICORN ; 13
	fruittree_const AZALEA_TOWN,                  WHT_APRICORN ; 14
	fruittree_const ROUTE_42_1,                   PNK_APRICORN ; 15
	fruittree_const ROUTE_42_2,                   GRN_APRICORN ; 16
	fruittree_const ROUTE_42_3,                   YLW_APRICORN ; 17
	fruittree_const ROUTE_11,                     BERRY        ; 18
	fruittree_const ROUTE_2,                      PSNCUREBERRY ; 19
	fruittree_const ROUTE_1,                      BITTER_BERRY ; 1a
	fruittree_const ROUTE_8,                      PRZCUREBERRY ; 1b
	fruittree_const PEWTER_CITY_1,                ICE_BERRY    ; 1c
	fruittree_const PEWTER_CITY_2,                MINT_BERRY   ; 1d
	fruittree_const FUCHSIA_CITY,                 BURNT_BERRY  ; 1e
	fruittree_const APRICORN_FOREST_CLEARING_RED, RED_APRICORN ; 1f
	fruittree_const APRICORN_FOREST_CLEARING_BLU, BLU_APRICORN ; 20
	fruittree_const APRICORN_FOREST_CLEARING_BLK, BLK_APRICORN ; 21
	fruittree_const APRICORN_FOREST_CLEARING_WHT, WHT_APRICORN ; 22
	fruittree_const APRICORN_FOREST_CLEARING_PNK, PNK_APRICORN ; 23
	fruittree_const APRICORN_FOREST_CLEARING_GRN, GRN_APRICORN ; 24
	fruittree_const APRICORN_FOREST_CLEARING_YLW, YLW_APRICORN ; 25
	fruittree_const APRICORN_FOREST_RED,          RED_APRICORN ; 26
	fruittree_const APRICORN_FOREST_BLU,          BLU_APRICORN ; 27
	fruittree_const APRICORN_FOREST_BLK,          BLK_APRICORN ; 28
	fruittree_const APRICORN_FOREST_WHT,          WHT_APRICORN ; 29
	fruittree_const APRICORN_FOREST_PNK,          PNK_APRICORN ; 2a
	fruittree_const APRICORN_FOREST_GRN,          GRN_APRICORN ; 2b
	fruittree_const APRICORN_FOREST_YLW,          YLW_APRICORN ; 2c
DEF NUM_FRUIT_TREES EQU const_value - 1

; describedecoration arguments
; DescribeDecoration.JumpTable indexes (see engine/overworld/decorations.asm)
	const_def
	const DECODESC_POSTER     ; 0
	const DECODESC_LEFT_DOLL  ; 1
	const DECODESC_RIGHT_DOLL ; 2
	const DECODESC_BIG_DOLL   ; 3
	const DECODESC_CONSOLE    ; 4
DEF NUM_DECODESCS EQU const_value

; swarm arguments: see constants/swarm_constants.asm

; ActivateFishingSwarm setval arguments
	const_def
	const FISHSWARM_NONE     ; 0
	const FISHSWARM_QWILFISH ; 1

; SpecialGameboyCheck return values
	const_def
	const GBCHECK_GB  ; 0
	const GBCHECK_SGB ; 1
	const GBCHECK_CGB ; 2

; CheckMagikarpLength return values
	const_def
	const MAGIKARPLENGTH_NOT_MAGIKARP ; 0
	const MAGIKARPLENGTH_REFUSED      ; 1
	const MAGIKARPLENGTH_TOO_SHORT    ; 2
	const MAGIKARPLENGTH_BEAT_RECORD  ; 3

; ReturnShuckie return values
	const_def
	const SHUCKIE_WRONG_MON ; 0
	const SHUCKIE_REFUSED   ; 1
	const SHUCKIE_RETURNED  ; 2
	const SHUCKIE_HAPPY     ; 3
	const SHUCKIE_FAINTED   ; 4

; CheckPartyFullAfterContest return values
	const_def
	const BUGCONTEST_CAUGHT_MON ; 0
	const BUGCONTEST_BOXED_MON  ; 1
	const BUGCONTEST_NO_CATCH   ; 2

; Bug-Catching Contest values
DEF BUG_CONTEST_BALLS EQU 20
DEF BUG_CONTEST_MINUTES EQU 20
DEF BUG_CONTEST_SECONDS EQU 0
DEF BUG_CONTEST_PLAYER EQU 1
DEF NUM_BUG_CONTESTANTS EQU 10 ; not counting the player
DEF BUG_CONTESTANT_SIZE EQU 4

; HealMachineAnim setval arguments
; HealMachineAnim.Pointers indexes (see engine/events/heal_machine_anim.asm)
	const_def
	const HEALMACHINE_POKECENTER   ; 0
	const HEALMACHINE_ELMS_LAB     ; 1
	const HEALMACHINE_HALL_OF_FAME ; 2

; UnownPuzzle setval arguments
; LoadUnownPuzzlePiecesGFX.LZPointers indexes (see engine/games/unown_puzzle.asm)
	const_def
	const UNOWNPUZZLE_KABUTO     ; 0
	const UNOWNPUZZLE_OMANYTE    ; 1
	const UNOWNPUZZLE_AERODACTYL ; 2
	const UNOWNPUZZLE_HO_OH      ; 3
DEF NUM_UNOWN_PUZZLES EQU const_value

; DisplayUnownWords setval arguments
; UnownWalls and MenuHeaders_UnownWalls indexes (see data/events/unown_walls.asm)
	const_def
	const UNOWNWORDS_ESCAPE ; 0
	const UNOWNWORDS_LIGHT  ; 1
	const UNOWNWORDS_WATER  ; 2
	const UNOWNWORDS_HO_OH  ; 3
DEF NUM_UNOWN_WALLS EQU const_value
DEF UNOWN_WALL_MENU_HEADER_SIZE EQU 5

; MoveTutor setval arguments
	const_def 1
	const MOVETUTOR_FLAMETHROWER ; 1
	const MOVETUTOR_THUNDERBOLT  ; 2
	const MOVETUTOR_ICE_BEAM     ; 3
	const MOVETUTOR_HIDDEN_POWER ; 4 (the Hidden Power Shaman)

; The Pewter Museum's Gen 1 tutor (Gen1Tutor)
DEF GEN1_TUTOR_PRICE EQU 10000
DEF MAX_GEN1_TUTOR_MOVES EQU 35 ; Gen1TutorMoves
; The Move Reminder's list (engine/events/move_reminder.asm). The game's own longest is 18
; (Flareon's line); the rest is room for the starter injector's species, and a longer list stops
; here.
DEF MAX_MOVE_REMINDER_MOVES EQU 40

; The Pewter Museum's entrance ticket (Museum1FSellTicketScript)
DEF MUSEUM_TICKET_PRICE EQU 60

; FossilScientist setval arguments
  const_def 1
  const REVIVE_OLD_AMBER ; 1
  const REVIVE_DOME_FOSSIL ; 2
  const REVIVE_HELIX_FOSSIL ; 3
  const REVIVE_OLDER_AMBER ; 4
