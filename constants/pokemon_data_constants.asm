; base data struct members (see data/pokemon/base_stats/*.asm)
rsreset
DEF BASE_SPECIES            rb
DEF BASE_STATS              rb NUM_STATS
rsset BASE_STATS
DEF BASE_HP                 rb
DEF BASE_ATK                rb
DEF BASE_DEF                rb
DEF BASE_SPD                rb
DEF BASE_SAT                rb
DEF BASE_SDF                rb
DEF BASE_EVS                rw
rsset BASE_EVS
DEF BASE_HP_ATK_DEF_SPD_EVS rb
DEF BASE_SAT_SDF_EVS        rb
DEF BASE_TYPES              rw
rsset BASE_TYPES
DEF BASE_TYPE_1             rb
DEF BASE_TYPE_2             rb
DEF BASE_CATCH_RATE         rb
DEF BASE_EXP                rb
DEF BASE_ITEMS              rw 2
rsset BASE_ITEMS
DEF BASE_ITEM_1             rw
DEF BASE_ITEM_2             rw
DEF BASE_GENDER             rb
DEF BASE_EGG_STEPS          rb
DEF BASE_PIC_SIZE           rb
DEF BASE_FRONTPIC           rw
DEF BASE_BACKPIC            rw
DEF BASE_GROWTH_RATE        rb
DEF BASE_EGG_GROUPS         rb
DEF BASE_TMHM               rb (NUM_TM_HM_TUTOR + 7) / 8
DEF BASE_DATA_SIZE EQU _RS

; gender ratio constants
DEF GENDER_F0      EQU   0 percent
DEF GENDER_F12_5   EQU  12 percent + 1
DEF GENDER_F25     EQU  25 percent
DEF GENDER_F50     EQU  50 percent
DEF GENDER_F75     EQU  75 percent
DEF GENDER_F100    EQU 100 percent - 1
DEF GENDER_UNKNOWN EQU -1

; wBaseGrowthRate values
; GrowthRates indexes (see data/growth_rates.asm)
	const_def
	const GROWTH_MEDIUM_FAST
	const GROWTH_SLIGHTLY_FAST
	const GROWTH_SLIGHTLY_SLOW
	const GROWTH_MEDIUM_SLOW
	const GROWTH_FAST
	const GROWTH_SLOW
DEF NUM_GROWTH_RATES EQU const_value

; wBaseEggGroups values
	const_def 1
	const EGG_MONSTER       ; 1
	const EGG_WATER_1       ; 2 (Amphibian)
	const EGG_BUG           ; 3
	const EGG_FLYING        ; 4
	const EGG_GROUND        ; 5 (Field)
	const EGG_FAIRY         ; 6
	const EGG_PLANT         ; 7 (Grass)
	const EGG_HUMANSHAPE    ; 8 (Human-Like)
	const EGG_WATER_3       ; 9 (Invertebrate)
	const EGG_MINERAL       ; a
	const EGG_INDETERMINATE ; b (Amorphous)
	const EGG_WATER_2       ; c (Fish)
	const EGG_DITTO         ; d
	const EGG_DRAGON        ; e
	const EGG_NONE          ; f (Undiscovered)

; party_struct members (see macros/ram.asm)
rsreset
DEF MON_SPECIES            rb
DEF MON_ITEM               rb
DEF MON_MOVES              rb NUM_MOVES
DEF MON_OT_ID              rw
DEF MON_EXP                rb 3
DEF MON_EVS                rb NUM_STATS
rsset MON_EVS
DEF MON_HP_EV              rb
DEF MON_ATK_EV             rb
DEF MON_DEF_EV             rb
DEF MON_SPD_EV             rb
DEF MON_SAT_EV             rb
DEF MON_SDF_EV             rb
DEF MON_HP_LEVEL           rb    ; low nibble: Hidden Power level (HP_LEVEL_MASK); high: type offset (HP_TYPE_MASK)
                           rb_skip
DEF MON_FORM               rb    ; new byte for pokemon form
DEF MON_CAUGHTBALL         rb    ; new byte for pokeball type
DEF MON_DVS                rw
DEF MON_PP                 rb NUM_MOVES
DEF MON_HAPPINESS          rb
DEF MON_POKERUS            rb
DEF MON_CAUGHTDATA         rw
rsset MON_CAUGHTDATA
DEF MON_CAUGHTTIME         rb
DEF MON_CAUGHTGENDER       rb
rsset MON_CAUGHTDATA
DEF MON_CAUGHTLEVEL        rb
DEF MON_CAUGHTLOCATION     rb
DEF MON_LEVEL              rb
DEF BOXMON_STRUCT_LENGTH EQU _RS
DEF MON_STATUS             rb
                           rb_skip
DEF MON_HP                 rw
DEF MON_MAXHP              rw
DEF MON_STATS              rw NUM_BATTLE_STATS
rsset MON_STATS
DEF MON_ATK                rw
DEF MON_DEF                rw
DEF MON_SPD                rw
DEF MON_SAT                rw
DEF MON_SDF                rw
DEF PARTYMON_STRUCT_LENGTH EQU _RS

; savemon_struct members (see macros/wram.asm)
rsreset
DEF SAVEMON_SPECIES_LOW        rb
DEF SAVEMON_ITEM_LOW           rb
DEF SAVEMON_MOVES_LOW          rb NUM_MOVES
DEF SAVEMON_ID                 rw
DEF SAVEMON_EXP                rb 3
rsset SAVEMON_EXP
DEF SAVEMON_IS_EGG             rb ; EGG is stored in the most significant EXP bit.
                               rb_skip
                               rb_skip
DEF SAVEMON_EVS                rb NUM_STATS
rsset SAVEMON_EVS
DEF SAVEMON_HP_EV              rb
DEF SAVEMON_ATK_EV             rb
DEF SAVEMON_DEF_EV             rb
DEF SAVEMON_SPD_EV             rb
DEF SAVEMON_SAT_EV             rb
DEF SAVEMON_SDF_EV             rb
DEF SAVEMON_HP_LEVEL           rb    ; low nibble: Hidden Power level (HP_LEVEL_MASK); high: type offset (HP_TYPE_MASK)
                               rb_skip
DEF SAVEMON_FORM               rb    ; new byte for pokemon form
DEF SAVEMON_CAUGHTBALL         rb    ; new byte for pokeball type
DEF SAVEMON_DVS                rw
; savemon_struct is identical to party_struct before this point
DEF SAVEMON_MOVES_HIGH         rb NUM_MOVES
rsset SAVEMON_MOVES_HIGH
DEF SAVEMON_PP_UPS             rb NUM_MOVES
; savemon_struct is shifted from party_struct beyond this point
DEF SAVEMON_HAPPINESS          rb
DEF SAVEMON_PKRUS              rb
DEF SAVEMON_CAUGHTDATA         rw
rsset SAVEMON_CAUGHTDATA
DEF SAVEMON_CAUGHTTIME         rb
DEF SAVEMON_CAUGHTGENDER       rb
rsset SAVEMON_CAUGHTDATA
DEF SAVEMON_CAUGHTLEVEL        rb
DEF SAVEMON_CAUGHTLOCATION     rb
DEF SAVEMON_LEVEL              rb
; savemon_struct is different from party_struct beyond this point
DEF SAVEMON_SPECIES_HIGH       rb
DEF SAVEMON_ITEM_HIGH          rb
DEF SAVEMON_NICKNAME           rb MON_NAME_LENGTH - 1
DEF SAVEMON_OT                 rb PLAYER_NAME_LENGTH - 1
DEF SAVEMON_STRUCT_LENGTH EQU _RS

DEF NICKNAMED_MON_STRUCT_LENGTH EQU PARTYMON_STRUCT_LENGTH + MON_NAME_LENGTH
DEF REDMON_STRUCT_LENGTH EQU 44

; savemon Exp masks
DEF IS_EGG_MASK EQU %10000000
DEF EXP_MASK    EQU %01111111

DEF IS_EGG_F EQU 7

; savemon Move High Mask
DEF MOVES_HIGH_MASK EQU %00111111

; form byte
DEF SHINY_MASK EQU %10000000
DEF ALT_SHINY_F EQU 6
DEF ALT_SHINY_MASK EQU 1 << ALT_SHINY_F ; a shiny drawn in its species' alternate shiny colors, if it has them
DEF FORM_MASK  EQU %00011111
DEF ALL_FORMS  EQU $ff ; MultiFormEggTable: every form passes to the egg
; bit 5 is the only one of MON_FORM still going spare. ELMS_STARTER_FORM borrows it in arguments --
; an ow_mon entry, a givepoke -- that are resolved before anything is stored, never in a stored form.
DEF ELMS_STARTER_FORM_F EQU 5
DEF ELMS_STARTER_FORM EQU 1 << ELMS_STARTER_FORM_F ; plain, and shiny exactly when Elm's lab rolled it so
assert !(ELMS_STARTER_FORM & (FORM_MASK | ALT_SHINY_MASK | SHINY_MASK)), "ELMS_STARTER_FORM overlaps a real form bit"
assert !(SHINY_MASK & ALT_SHINY_MASK) && !(FORM_MASK & ALT_SHINY_MASK), "MON_FORM bits overlap"
DEF PLAIN_FORM EQU 0

; The Pokédex's record of the forms and alternate shinies met (engine/pokedex/dex_forms.asm). The
; capacities size the saved record: changing one changes its size, so a save's existing record fails
; its checksum and loads as nothing met.
DEF DEX_FORM_FLAG_CAPACITY EQU 160 ; one flag per non-plain form, numbered by DexFormFlagRows
DEF DEX_ALT_SHINY_CAPACITY EQU 256 ; one flag per AltShinyPalettes row
assert DEX_ALT_SHINY_CAPACITY <= 256, "alt shiny flags are numbered by a byte"
DEF DEX_FORMS_SAVE_MAGIC EQU $d3f2 ; marks a saved copy of the record; anything else loads as nothing met
DEF DEX_FORM_FLAG_CAPACITY_2 EQU 160 ; the second block of form flags, numbered by DexFormFlagRows2
DEF DEX_FORMS_2_SAVE_MAGIC EQU $d3f3 ; marks a saved copy of the second block
assert HIGH(DEX_FORMS_2_SAVE_MAGIC) == HIGH(DEX_FORMS_SAVE_MAGIC), "the save code shares the magics' high byte"

; Hidden Power level byte (MON_HP_LEVEL): the level raises Hidden Power's power, in even steps
; rounded down, from HIDDEN_POWER_MIN_POWER at 0 to the max at MAX_HP_LEVEL. A wild mon's Hidden
; Power uses level 0 and a trainer's mon MAX_HP_LEVEL (see GetUserHiddenPowerPower).
DEF HP_LEVEL_MASK EQU %00001111
DEF MAX_HP_LEVEL EQU 15
DEF HIDDEN_POWER_MIN_POWER EQU 20
DEF HIDDEN_POWER_MAX_POWER EQU 70
DEF HIDDEN_POWER_UNOWN_MAX_POWER EQU 120
assert MAX_HP_LEVEL <= HP_LEVEL_MASK, "MAX_HP_LEVEL doesn't fit in HP_LEVEL_MASK"
; The same byte's high nibble is a Hidden Power type offset. The DVs give a type index 0-15 (see
; GetHiddenPowerType), and the mon's type is the one at (that index XOR the offset). Every mon is
; made with 0 there, so its type is the one its DVs give; a non-zero offset picks another type
; without touching the DVs.
DEF HP_TYPE_MASK EQU %11110000
assert !(HP_TYPE_MASK & HP_LEVEL_MASK), "HP_TYPE_MASK overlaps HP_LEVEL_MASK"

; An Elekid egg from the day care holds a Togepi in Elekid's pattern 1 time in this many.
DEF ELEKID_EGG_TOGEPI_DENOMINATOR EQU 50

; A wild mon whose species has a Red/Blue or beta form (RBFormTable) comes out in it this many times
; in 256: grass, water, fishing, headbutt, rock smash and wandering mon, but not a scripted
; encounter, Hidden Grove, or a species while it swarms the map (the swarm's odds stand instead).
DEF WILD_RB_FORM_NUMERATOR EQU 8 ; 8/256 = 1/32

; This many Odd Eggs in 256 are shiny (about 14%, as in Crystal), never in alternate colors.
DEF ODD_EGG_SHINY_NUMERATOR EQU 36 ; 36/256 = 14.1%

; These numerators are used after a 1/256 check, resulting in a denominator of 65536.
DEF SHINY_NUMERATOR EQU 8 ; 8/65536 = 1/8192
DEF GIFT_SHINY_NUMERATOR EQU 128 ; 128/65536 = 1/512
DEF LEGENDARY_SHINY_NUMERATOR EQU 128 ; 128/65536 = 1/512
DEF BUG_CATCHING_CONTEST_SHINY_NUMERATOR EQU 128 ; 128/65536 = 1/512
DEF SHINY_EGG_NUMERATOR EQU 16 ; 16/65536 = 1/4096  
DEF OVERWORLD_MON_SHINY_NUMERATOR EQU 32 ; 32/65536 = 1/2048, after the 1/256 check above
; A population's member (the Bug Catching Contest, the Ruins of Alph Inner Chamber) without
; OW_PERK_EXTRA_SHINY.
DEF POPULATION_MON_SHINY_NUMERATOR EQU 128 ; 128/65536 = 1/512, after the 1/256 check above
; A mon that came from a swarm.
; Quirk: In the grass a plain-form swarm that misses this still gets the ordinary roll afterwards, so it
; lands at about 1/482 rather than exactly 1/512; a swarm with a cosmetic form gets this alone.
DEF SWARM_SHINY_NUMERATOR EQU 128 ; 128/65536 = 1/512, after the 1/256 check above

; OW_PERK_EXTRA_SHINY skips the initial 1/256 check, so this numerator is out of 256 on its own rather
; than 65536. Done this way so it can be tweaked to higher odds above 1/256
DEF OVERWORLD_MON_EXTRA_SHINY_NUMERATOR EQU 1 ; 1/256

; The rest of what makes a wandering Pokemon worth chasing. A grass encounter rolls each DV freely
; and holds an item half the time; these are the same rolls with a thumb on the scale.
DEF OVERWORLD_MON_MIN_DV EQU 6 ; out of 15, applied to each DV as a floor
DEF OVERWORLD_MON_NO_ITEM_CHANCE EQU 20 percent ; against a grass encounter's 50%

; Alternate shinies: once a roll has made a mon shiny, it is an alternate shiny this many times in
; ALT_SHINY_DENOMINATOR (only species in AltShinyPalettes look any different). RollAltShiny rolls a
; number below ALT_SHINY_RANGE, rerolling the rest, so these odds are exact.
DEF ALT_SHINY_DENOMINATOR EQU 5
DEF ALT_SHINY_NUMERATOR EQU 1 ; 1/5
DEF SWARM_ALT_SHINY_NUMERATOR EQU 4 ; 4/5, for a swarm with SWARM_ALT_SHINY
DEF ALT_SHINY_RANGE EQU 256 - 256 % ALT_SHINY_DENOMINATOR
DEF ALT_SHINY_THRESHOLD EQU ALT_SHINY_NUMERATOR * ALT_SHINY_RANGE / ALT_SHINY_DENOMINATOR
DEF SWARM_ALT_SHINY_THRESHOLD EQU SWARM_ALT_SHINY_NUMERATOR * ALT_SHINY_RANGE / ALT_SHINY_DENOMINATOR

; These numerators do not have a preceding 1/256 check, resulting in a denominator of 256.
DEF SHINY_EGG_ONE_SHINY_PARENT_NUMERATOR EQU 4 ; 4/256 = 1/64
DEF SHINY_EGG_TWO_SHINY_PARENTS_NUMERATOR EQU 8 ; 8/256 = 1/32

; caught data
DEF CAUGHT_TIME_MASK  EQU %11000000
DEF CAUGHT_LEVEL_MASK EQU %00111111

DEF CAUGHT_GENDER_MASK   EQU %10000000
DEF CAUGHT_LOCATION_MASK EQU %01111111

DEF CAUGHT_BY_UNKNOWN EQU 0
DEF CAUGHT_BY_GIRL    EQU 1
DEF CAUGHT_BY_BOY     EQU 2

DEF CAUGHT_EGG_LEVEL EQU 1

; caught ball constants
DEF CAUGHT_BALL_MASK EQU %00001111   ; 4 bits for ball type (0-15)
DEF NUM_CAUGHT_BALLS EQU NUM_BALL_ITEM_POCKET ; 0-11, a ball each, in ball item order
DEF STATS_CAUGHT_BALL_TILE EQU $32 ; the stats screen's caught ball, its picture copied in per Pokémon

; ball ID to caught ball conversion
; converts item ID (0x0200-0x020B) to caught ball value (0-11)
DEF CAUGHT_MASTER_BALL  EQU 0
DEF CAUGHT_ULTRA_BALL   EQU 1
DEF CAUGHT_GREAT_BALL   EQU 2
DEF CAUGHT_POKE_BALL    EQU 3
DEF CAUGHT_HEAVY_BALL   EQU 4
DEF CAUGHT_LEVEL_BALL   EQU 5
DEF CAUGHT_LURE_BALL    EQU 6
DEF CAUGHT_FAST_BALL    EQU 7
DEF CAUGHT_FRIEND_BALL  EQU 8
DEF CAUGHT_MOON_BALL    EQU 9
DEF CAUGHT_LOVE_BALL    EQU 10
DEF CAUGHT_PARK_BALL    EQU 11

DEF MON_CRY_LENGTH EQU 6

; maximum number of party pokemon
DEF PARTY_LENGTH EQU 6

; boxes
DEF MONS_PER_BOX EQU 20

; each pokedb fills its own SRAM bank, then continues in an extension section in SRAM bank 1
DEF MONDB_MAIN_ENTRIES EQU 160
DEF MONDB_EXT_ENTRIES  EQU 25
DEF MONDB_ENTRIES      EQU MONDB_MAIN_ENTRIES + MONDB_EXT_ENTRIES
DEF MIN_MONDB_SLACK    EQU 10
DEF NUM_BOXES          EQU (MONDB_ENTRIES * 2 - MIN_MONDB_SLACK) / MONS_PER_BOX ; 18
	assert NUM_BOXES == 18, "NUM_BOXES should be 18"

; hall of fame
; hof_mon: species, id, form, dvs, level, nicknames
DEF HOF_MON_LENGTH EQU 2 + 2 + 1 + 2 + 1 + (MON_NAME_LENGTH - 1)
; hall_of_fame: win count, party, terminator
DEF HOF_LENGTH EQU 1 + HOF_MON_LENGTH * PARTY_LENGTH + 2
DEF NUM_HOF_TEAMS EQU 10

; evolution types (used in data/pokemon/evos_attacks.asm)
	const_def 1
	const EVOLVE_LEVEL
	const EVOLVE_ITEM
	const EVOLVE_TRADE
	const EVOLVE_HAPPINESS
	const EVOLVE_STAT
	const EVOLVE_ITEM_MALE   ; a stone, for a male only; laid out like EVOLVE_ITEM
	const EVOLVE_ITEM_FEMALE ; a stone, for a female only; laid out like EVOLVE_ITEM

; EVOLVE_HAPPINESS triggers
	const_def 1
	const TR_ANYTIME
	const TR_MORNDAY
	const TR_EVENITE

; EVOLVE_STAT triggers
	const_def 1
	const ATK_GT_DEF
	const ATK_LT_DEF
	const ATK_EQ_DEF

; wild data

DEF NUM_GRASSMON EQU 7 ; data/wild/*_grass.asm table size
DEF NUM_WATERMON EQU 3 ; data/wild/*_water.asm table size

DEF GRASS_WILDDATA_LENGTH EQU 2 + (1 + NUM_GRASSMON * 3) * 3
DEF WATER_WILDDATA_LENGTH EQU 2 + (1 + NUM_WATERMON * 3) * 1
DEF FISHGROUP_DATA_LENGTH EQU 1 + 2 * 3

DEF NUM_ROAMMON_MAPS EQU 16 ; RoamMaps table size (see data/wild/roammon_maps.asm)

; treemon sets
; TreeMons indexes (see data/wild/treemons.asm)
	const_def
	const TREEMON_SET_NONE
	const TREEMON_SET_CANYON
	const TREEMON_SET_TOWN
	const TREEMON_SET_ROUTE
	const TREEMON_SET_KANTO
	const TREEMON_SET_LAKE
	const TREEMON_SET_FOREST
	const TREEMON_SET_ROCK
DEF NUM_TREEMON_SETS EQU const_value

; treemon scores
	const_def
	const TREEMON_SCORE_BAD  ; 0
	const TREEMON_SCORE_GOOD ; 1
	const TREEMON_SCORE_RARE ; 2

; ChangeHappiness arguments (see data/events/happiness_changes.asm)
	const_def 1
	const HAPPINESS_GAINLEVEL         ; 01
	const HAPPINESS_USEDITEM          ; 02
	const HAPPINESS_USEDXITEM         ; 03
	const HAPPINESS_GYMBATTLE         ; 04
	const HAPPINESS_LEARNMOVE         ; 05
	const HAPPINESS_FAINTED           ; 06
	const HAPPINESS_POISONFAINT       ; 07
	const HAPPINESS_BEATENBYSTRONGFOE ; 08
	const HAPPINESS_OLDERCUT1         ; 09
	const HAPPINESS_OLDERCUT2         ; 0a
	const HAPPINESS_OLDERCUT3         ; 0b
	const HAPPINESS_YOUNGCUT1         ; 0c
	const HAPPINESS_YOUNGCUT2         ; 0d
	const HAPPINESS_YOUNGCUT3         ; 0e
	const HAPPINESS_BITTERPOWDER      ; 0f
	const HAPPINESS_ENERGYROOT        ; 10
	const HAPPINESS_REVIVALHERB       ; 11
	const HAPPINESS_GROOMING          ; 12
	const HAPPINESS_GAINLEVELATHOME   ; 13
DEF NUM_HAPPINESS_CHANGES EQU const_value - 1

; significant happiness values
DEF BASE_HAPPINESS        EQU 70
DEF FRIEND_BALL_HAPPINESS EQU 200
; Team Rocket's wild mon (wTempWildMonRocket): happiness 0, so Frustration hits at 102 for the
; wild mon and for the player once caught. A Friend Ball raises one only to 100.
DEF ROCKET_MON_HAPPINESS             EQU 0
DEF FRIEND_BALL_ROCKET_HAPPINESS     EQU 100
; The catch recognizes a Rocket mon by its happiness alone.
assert ROCKET_MON_HAPPINESS != BASE_HAPPINESS, "a Rocket mon's happiness must differ from a wild mon's"
DEF HAPPINESS_TO_EVOLVE   EQU 220
DEF HAPPINESS_THRESHOLD_1 EQU 100
DEF HAPPINESS_THRESHOLD_2 EQU 200

; Return and Frustration's power is happiness * 10 / 25 (Frustration: 255 - happiness), so 102 at
; most. A trainer's mon (not wild, not a link opponent) always uses this power (see
; IsTrainerMonsTurn), the way its Hidden Power uses MAX_HP_LEVEL.
DEF HAPPINESS_MOVE_MAX_POWER EQU 255 * 10 / 25
assert HAPPINESS_MOVE_MAX_POWER == 102, "HAPPINESS_MOVE_MAX_POWER should be 102"

; PP
DEF PP_UP_MASK EQU %11000000
DEF PP_UP_ONE  EQU %01000000
DEF PP_MASK    EQU %00111111

; significant EV values
DEF MAX_EV EQU 252
