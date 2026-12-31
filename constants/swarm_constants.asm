; Swarms
; One row of SwarmTable (data/wild/swarms.asm) per constant, in the same order.
;
; The ids are 1-based because wActiveSwarms stores them directly and uses 0 for an empty slot.

; Which encounters a swarm replaces. A grass swarm never touches a map's surf slots or its
; swimming overworld mon, and a water swarm never touches its grass ones. Fishing is a separate
; mechanism (wFishingSwarmFlag) and is not swarmed either way.
	const_def
	const SWARM_GRASS ; 0
	const SWARM_WATER ; 1
DEF SWARM_TERRAIN_MASK EQU %00000001
; OR'd into a row's terrain: Team Rocket's mon, left behind when a Rocket operation fell. The
; radio announces these with their own lines, and their mon are ROCKET_MON_SWARM in the battle.
; Anything reading the terrain masks this off.
DEF SWARM_ROCKET_F EQU 7
DEF SWARM_ROCKET EQU 1 << SWARM_ROCKET_F
	assert !(SWARM_ROCKET & SWARM_TERRAIN_MASK), "SWARM_ROCKET overlaps the terrain"
; OR'd into a row's terrain: its shinies are alternate shinies SWARM_ALT_SHINY_NUMERATOR times in
; ALT_SHINY_DENOMINATOR instead of ALT_SHINY_NUMERATOR.
DEF SWARM_ALT_SHINY_F EQU 6
DEF SWARM_ALT_SHINY EQU 1 << SWARM_ALT_SHINY_F
	assert !(SWARM_ALT_SHINY & (SWARM_TERRAIN_MASK | SWARM_ROCKET)), "SWARM_ALT_SHINY overlaps another terrain bit"

; wTempWildMonRocket: what being one of Team Rocket's mon does to a wild battle. A Rocket swarm's
; mon get both; the Rocket Base Electrodes, marked by their scripts, are only unhappy.
DEF ROCKET_MON_UNHAPPY_F EQU 0 ; happiness ROCKET_MON_HAPPINESS
DEF ROCKET_MON_MOVES_F   EQU 1 ; knows Thief and Frustration
DEF ROCKET_MON_UNHAPPY EQU 1 << ROCKET_MON_UNHAPPY_F
DEF ROCKET_MON_MOVES   EQU 1 << ROCKET_MON_MOVES_F
DEF ROCKET_MON_SWARM   EQU ROCKET_MON_UNHAPPY | ROCKET_MON_MOVES

; A row's story gate when it has none (event flag 0 is a real flag)
DEF SWARM_NO_GATE EQU -1

DEF MAX_ACTIVE_SWARMS EQU 4 ; Arnie's call, Anthony's call, and the radio's day and evening picks

; The Collection Guild's radio picks two swarms a day (wDailySwarms), one for each part of the day.
; The evening's is announced from EVE_HOUR to midnight; the day's the rest of the time, midnight to
; MORN_HOUR included, since that is already the next day. Each runs until midnight once heard.
	const_def
	const SWARM_PICK_DAY     ; 0
	const SWARM_PICK_EVENING ; 1
DEF NUM_SWARM_PICKS EQU const_value
; The radio draws its picks from a bag of marbles: each row on offer puts in marbles by its kind, so
; Rocket and alternate-shiny swarms come up more often than a Red/Blue or beta form's. With every row
; on offer after the Elite Four (60 RB/beta, 4 Rocket, 4 alt shiny), about 71% / 14% / 14% of picks.
DEF SWARM_MARBLES            EQU 1 ; an RB or beta form's row
DEF SWARM_ROCKET_MARBLES     EQU 3 ; SWARM_ROCKET
DEF SWARM_ALT_SHINY_MARBLES  EQU 3 ; SWARM_ALT_SHINY
; wSwarmHistory: both picks of each of the last two days, none of which the radio picks again
DEF NUM_SWARM_HISTORY EQU 2 * NUM_SWARM_PICKS

; The swarm state is saved in SRAM blocks of its own (sSwarmState), marked by this. Anything else
; there is a save from before the swarm rows last changed, whose swarm ids name other rows: it loads
; with no swarms. ($5a7e marked the rows before the Red/Blue forms for the rest of the 151; before
; that, the swarms lived in wPlayerData's old bytes, wV1*.)
DEF SWARM_STATE_SAVE_MAGIC EQU $5a7f
; Those old bytes held three active swarms, one daily pick and two days of history; they're cleared.
DEF V1_MAX_ACTIVE_SWARMS EQU 3
DEF V1_SWARM_HISTORY EQU 2

	const_def 1
; The two vanilla swarms, kept because their phone calls still start them. They are enumerated
; first so that FIRST_STUDIED_SWARM can exclude them from the Collection Guild's milestones
; without a flag on every row.
	const SWARM_DUNSPARCE ; 1
	const SWARM_YANMA     ; 2
DEF FIRST_STUDIED_SWARM EQU const_value
; Everything below counts towards the Guild. Append only: saves keep these ids (wSwarmState, and
; remembered swarm shinies), so inserting or removing a row means bumping SWARM_STATE_SAVE_MAGIC and
; REMEMBERED_SHINIES_SAVE_MAGIC, which drops an older save's swarms.
	const SWARM_MACHOP_RB         ; 3
	const SWARM_GASTLY_RB         ; 4
	const SWARM_KOFFING_RB        ; 5
	const SWARM_SHELLDER_RB       ; 6
	const SWARM_STARYU_RB         ; 7
	const SWARM_JIGGLYPUFF_RB     ; 8
	const SWARM_NIDORAN_M_RB      ; 9
	const SWARM_NIDORAN_F_RB      ; 10
	const SWARM_PSYDUCK_RB        ; 11
	const SWARM_HORSEA_RB         ; 12
	const SWARM_GOLBAT_ROCKET     ; 13
	const SWARM_WEEZING_ROCKET    ; 14
	const SWARM_CHARMELEON_ROCKET ; 15
	const SWARM_ARBOK_ROCKET      ; 16
	const SWARM_SCYTHER_ALT_SHINY ; 17
	const SWARM_DRATINI_ALT_SHINY ; 18
	const SWARM_MAGIKARP_ALT_SHINY; 19
	const SWARM_MARILL_ALT_SHINY  ; 20
	const SWARM_PIKACHU_RB        ; 21
	const SWARM_RHYHORN_RB        ; 22
	const SWARM_KANGASKHAN_RB     ; 23
	const SWARM_VENONAT_RB        ; 24
	const SWARM_FARFETCH_D_RB     ; 25
	const SWARM_CUBONE_RB         ; 26
	const SWARM_EXEGGCUTE_RB      ; 27
	const SWARM_CLEFAIRY_RB       ; 28
	const SWARM_ELECTABUZZ_RB     ; 29
	const SWARM_MAGMAR_RB         ; 30
	const SWARM_JYNX_RB           ; 31
	const SWARM_HITMONLEE_RB      ; 32
	const SWARM_HITMONCHAN_RB     ; 33
	const SWARM_HITMONTOP_BETA    ; 34
	const SWARM_BULBASAUR_RB      ; 35
	const SWARM_CHARMANDER_RB     ; 36
	const SWARM_SQUIRTLE_RB       ; 37
	const SWARM_PIDGEY_RB         ; 38
	const SWARM_SPEAROW_RB        ; 39
	const SWARM_EKANS_RB          ; 40
	const SWARM_VULPIX_RB         ; 41
	const SWARM_PARAS_RB          ; 42
	const SWARM_MANKEY_RB         ; 43
	const SWARM_GROWLITHE_RB      ; 44
	const SWARM_ABRA_RB           ; 45
	const SWARM_BELLSPROUT_RB     ; 46
	const SWARM_SLOWPOKE_RB       ; 47
	const SWARM_MAGNEMITE_RB      ; 48
	const SWARM_SEEL_RB           ; 49
	const SWARM_ONIX_RB           ; 50
	const SWARM_KRABBY_RB         ; 51
	const SWARM_LICKITUNG_RB      ; 52
	const SWARM_TANGELA_RB        ; 53
	const SWARM_SCYTHER_RB        ; 54
	const SWARM_PINSIR_RB         ; 55
	const SWARM_TAUROS_RB         ; 56
	const SWARM_SANDSHREW_RB      ; 57
	const SWARM_ODDISH_RB         ; 58
	const SWARM_DIGLETT_RB        ; 59
	const SWARM_MEOWTH_RB         ; 60
	const SWARM_PONYTA_RB         ; 61
	const SWARM_DODUO_RB          ; 62
	const SWARM_GRIMER_RB         ; 63
	const SWARM_DROWZEE_RB        ; 64
	const SWARM_VOLTORB_RB        ; 65
	const SWARM_CHANSEY_RB        ; 66
	const SWARM_MR__MIME_RB       ; 67
	const SWARM_DITTO_RB          ; 68
	const SWARM_KABUTO_RB         ; 69
	const SWARM_OMANYTE_RB        ; 70
DEF NUM_SWARMS EQU const_value - 1

; How much of a swarming map's encounters the swarm takes. It substitutes into the map's own
; slots rather than bringing a table of its own, and those slots have fixed odds (see
; data/wild/probabilities.asm), so the rate is expressed as which slots it takes. The assert
; beside each probability table checks the masks still add up to this if either is retuned.
; For comparison: the vanilla Dunsparce swarm was 40%, and Yanma's 30%.
DEF SWARM_ENCOUNTER_RATE EQU 60 ; percent
DEF SWARM_GRASS_SLOTS EQU %00000011 ; slots 0-1, 30% + 30%
DEF SWARM_WATER_SLOTS EQU %00000001 ; slot 0, 60%

; Set to TRUE to make every swarm mon shiny in a _DEBUG build, grass and overworld alike. Only
; the swarm's own mon are affected, so the route's other mon double as a control.
DEF SWARM_DEBUG_FORCE_SHINY EQU FALSE

; After a battle against a swarm's wandering mon, a rerolled mon that would respawn within this
; many tiles of the player is left out of that reload. 0 is the player's own tile, which is all
; the instant-battle hazard needs -- a battle only starts from the same tile
; (OW_MON_TRIGGER_DISTANCE). Wider would often suppress the very mon you just fought, since it
; had wandered close to its own spawn point.
DEF SWARM_RESPAWN_MARGIN EQU 0
