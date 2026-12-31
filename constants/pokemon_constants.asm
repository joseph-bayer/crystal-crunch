; pokemon ids
; indexes for:
; - PokemonNames (see data/pokemon/names.asm)
; - BaseData (see data/pokemon/base_stats.asm)
; - EvosAttacksPointers (see data/pokemon/evos_attacks_pointers.asm)
; - EggMovePointers (see data/pokemon/egg_move_pointers.asm)
; - PokemonCries (see data/pokemon/cries.asm)
; - IconPointers (see data/pokemon/icon_pointers.asm)
; - PokemonPicPointers (see data/pokemon/pic_pointers.asm)
; - PokemonPalettes (see data/pokemon/palettes.asm)
; - PokedexDataPointerTable (see data/pokemon/dex_entry_pointers.asm)
; - AlphabeticalPokedexOrder (see data/pokemon/dex_order_alpha.asm)
; - NewPokedexOrder (see data/pokemon/dex_order_new.asm)
; - Pokered_MonIndices (see data/pokemon/gen1_order.asm)
; - Footprints (see gfx/footprints.asm)
; - AnimationPointers (see gfx/pokemon/anim_pointers.asm)
; - AnimationIdlePointers (see gfx/pokemon/idle_pointers.asm)
; - BitmasksPointers (see gfx/pokemon/bitmask_pointers.asm)
; - FramesPointers (see gfx/pokemon/frame_pointers.asm)
; - EZChat_SortedPokemon (see data/pokemon/ezchat_order.asm)
	const_def 1
	const BULBASAUR  ; 01
	const IVYSAUR    ; 02
	const VENUSAUR   ; 03
	const CHARMANDER ; 04
	const CHARMELEON ; 05
	const CHARIZARD  ; 06
	const SQUIRTLE   ; 07
	const WARTORTLE  ; 08
	const BLASTOISE  ; 09
	const CATERPIE   ; 0a
	const METAPOD    ; 0b
	const BUTTERFREE ; 0c
	const WEEDLE     ; 0d
	const KAKUNA     ; 0e
	const BEEDRILL   ; 0f
	const PIDGEY     ; 10
	const PIDGEOTTO  ; 11
	const PIDGEOT    ; 12
	const RATTATA    ; 13
	const RATICATE   ; 14
	const SPEAROW    ; 15
	const FEAROW     ; 16
	const EKANS      ; 17
	const ARBOK      ; 18
	const PIKACHU    ; 19
	const RAICHU     ; 1a
	const SANDSHREW  ; 1b
	const SANDSLASH  ; 1c
	const NIDORAN_F  ; 1d
	const NIDORINA   ; 1e
	const NIDOQUEEN  ; 1f
	const NIDORAN_M  ; 20
	const NIDORINO   ; 21
	const NIDOKING   ; 22
	const CLEFAIRY   ; 23
	const CLEFABLE   ; 24
	const VULPIX     ; 25
	const NINETALES  ; 26
	const JIGGLYPUFF ; 27
	const WIGGLYTUFF ; 28
	const ZUBAT      ; 29
	const GOLBAT     ; 2a
	const ODDISH     ; 2b
	const GLOOM      ; 2c
	const VILEPLUME  ; 2d
	const PARAS      ; 2e
	const PARASECT   ; 2f
	const VENONAT    ; 30
	const VENOMOTH   ; 31
	const DIGLETT    ; 32
	const DUGTRIO    ; 33
	const MEOWTH     ; 34
	const PERSIAN    ; 35
	const PSYDUCK    ; 36
	const GOLDUCK    ; 37
	const MANKEY     ; 38
	const PRIMEAPE   ; 39
	const GROWLITHE  ; 3a
	const ARCANINE   ; 3b
	const POLIWAG    ; 3c
	const POLIWHIRL  ; 3d
	const POLIWRATH  ; 3e
	const ABRA       ; 3f
	const KADABRA    ; 40
	const ALAKAZAM   ; 41
	const MACHOP     ; 42
	const MACHOKE    ; 43
	const MACHAMP    ; 44
	const BELLSPROUT ; 45
	const WEEPINBELL ; 46
	const VICTREEBEL ; 47
	const TENTACOOL  ; 48
	const TENTACRUEL ; 49
	const GEODUDE    ; 4a
	const GRAVELER   ; 4b
	const GOLEM      ; 4c
	const PONYTA     ; 4d
	const RAPIDASH   ; 4e
	const SLOWPOKE   ; 4f
	const SLOWBRO    ; 50
	const MAGNEMITE  ; 51
	const MAGNETON   ; 52
	const FARFETCH_D ; 53
	const DODUO      ; 54
	const DODRIO     ; 55
	const SEEL       ; 56
	const DEWGONG    ; 57
	const GRIMER     ; 58
	const MUK        ; 59
	const SHELLDER   ; 5a
	const CLOYSTER   ; 5b
	const GASTLY     ; 5c
	const HAUNTER    ; 5d
	const GENGAR     ; 5e
	const ONIX       ; 5f
	const DROWZEE    ; 60
	const HYPNO      ; 61
	const KRABBY     ; 62
	const KINGLER    ; 63
	const VOLTORB    ; 64
	const ELECTRODE  ; 65
	const EXEGGCUTE  ; 66
	const EXEGGUTOR  ; 67
	const CUBONE     ; 68
	const MAROWAK    ; 69
	const HITMONLEE  ; 6a
	const HITMONCHAN ; 6b
	const LICKITUNG  ; 6c
	const KOFFING    ; 6d
	const WEEZING    ; 6e
	const RHYHORN    ; 6f
	const RHYDON     ; 70
	const CHANSEY    ; 71
	const TANGELA    ; 72
	const KANGASKHAN ; 73
	const HORSEA     ; 74
	const SEADRA     ; 75
	const GOLDEEN    ; 76
	const SEAKING    ; 77
	const STARYU     ; 78
	const STARMIE    ; 79
	const MR__MIME   ; 7a
	const SCYTHER    ; 7b
	const JYNX       ; 7c
	const ELECTABUZZ ; 7d
	const MAGMAR     ; 7e
	const PINSIR     ; 7f
	const TAUROS     ; 80
	const MAGIKARP   ; 81
	const GYARADOS   ; 82
	const LAPRAS     ; 83
	const DITTO      ; 84
	const EEVEE      ; 85
	const VAPOREON   ; 86
	const JOLTEON    ; 87
	const FLAREON    ; 88
	const PORYGON    ; 89
	const OMANYTE    ; 8a
	const OMASTAR    ; 8b
	const KABUTO     ; 8c
	const KABUTOPS   ; 8d
	const AERODACTYL ; 8e
	const SNORLAX    ; 8f
	const ARTICUNO   ; 90
	const ZAPDOS     ; 91
	const MOLTRES    ; 92
	const DRATINI    ; 93
	const DRAGONAIR  ; 94
	const DRAGONITE  ; 95
	const MEWTWO     ; 96
	const MEW        ; 97
DEF NUM_KANTO_POKEMON EQU const_value - 1
DEF JOHTO_POKEMON EQU const_value
	const CHIKORITA  ; 98
	const BAYLEEF    ; 99
	const MEGANIUM   ; 9a
	const CYNDAQUIL  ; 9b
	const QUILAVA    ; 9c
	const TYPHLOSION ; 9d
	const TOTODILE   ; 9e
	const CROCONAW   ; 9f
	const FERALIGATR ; a0
	const SENTRET    ; a1
	const FURRET     ; a2
	const HOOTHOOT   ; a3
	const NOCTOWL    ; a4
	const LEDYBA     ; a5
	const LEDIAN     ; a6
	const SPINARAK   ; a7
	const ARIADOS    ; a8
	const CROBAT     ; a9
	const CHINCHOU   ; aa
	const LANTURN    ; ab
	const PICHU      ; ac
	const CLEFFA     ; ad
	const IGGLYBUFF  ; ae
	const TOGEPI     ; af
	const TOGETIC    ; b0
	const NATU       ; b1
	const XATU       ; b2
	const MAREEP     ; b3
	const FLAAFFY    ; b4
	const AMPHAROS   ; b5
	const BELLOSSOM  ; b6
	const MARILL     ; b7
	const AZUMARILL  ; b8
	const SUDOWOODO  ; b9
	const POLITOED   ; ba
	const HOPPIP     ; bb
	const SKIPLOOM   ; bc
	const JUMPLUFF   ; bd
	const AIPOM      ; be
	const SUNKERN    ; bf
	const SUNFLORA   ; c0
	const YANMA      ; c1
	const WOOPER     ; c2
	const QUAGSIRE   ; c3
	const ESPEON     ; c4
	const UMBREON    ; c5
	const MURKROW    ; c6
	const SLOWKING   ; c7
	const MISDREAVUS ; c8
	const UNOWN      ; c9
	const WOBBUFFET  ; ca
	const GIRAFARIG  ; cb
	const PINECO     ; cc
	const FORRETRESS ; cd
	const DUNSPARCE  ; ce
	const GLIGAR     ; cf
	const STEELIX    ; d0
	const SNUBBULL   ; d1
	const GRANBULL   ; d2
	const QWILFISH   ; d3
	const SCIZOR     ; d4
	const SHUCKLE    ; d5
	const HERACROSS  ; d6
	const SNEASEL    ; d7
	const TEDDIURSA  ; d8
	const URSARING   ; d9
	const SLUGMA     ; da
	const MAGCARGO   ; db
	const SWINUB     ; dc
	const PILOSWINE  ; dd
	const CORSOLA    ; de
	const REMORAID   ; df
	const OCTILLERY  ; e0
	const DELIBIRD   ; e1
	const MANTINE    ; e2
	const SKARMORY   ; e3
	const HOUNDOUR   ; e4
	const HOUNDOOM   ; e5
	const KINGDRA    ; e6
	const PHANPY     ; e7
	const DONPHAN    ; e8
	const PORYGON2   ; e9
	const STANTLER   ; ea
	const SMEARGLE   ; eb
	const TYROGUE    ; ec
	const HITMONTOP  ; ed
	const SMOOCHUM   ; ee
	const ELEKID     ; ef
	const MAGBY      ; f0
	const MILTANK    ; f1
	const BLISSEY    ; f2
	const RAIKOU     ; f3
	const ENTEI      ; f4
	const SUICUNE    ; f5
	const LARVITAR   ; f6
	const PUPITAR    ; f7
	const TYRANITAR  ; f8
	const LUGIA      ; f9
	const HO_OH      ; fa
	const CELEBI     ; fb
; Five slots for species the starter injector adds. The plain build fills each with one shared
; placeholder (gfx/pokemon/new_mon); an injected ROM has its own species in them.
	const NEW_MON_1  ; fc
	const NEW_MON_2  ; fd
	const NEW_MON_3  ; fe
	const NEW_MON_4  ; ff
	const NEW_MON_5  ; 100
DEF NUM_JOHTO_POKEMON EQU const_value - 1
DEF NUM_POKEMON EQU const_value - 1
DEF NUM_ORIGINAL_POKEMON EQU CELEBI ; the game's own; completion counts only these
DEF NUM_NEW_MONS EQU NUM_POKEMON - NUM_ORIGINAL_POKEMON
; The saved Pokédex flags hold bit (index - 1) of 32 bytes: one species more would move every
; saved byte after them.
assert NUM_POKEMON <= 32 * 8, "more species than the saved Pokédex flags hold"

DEF EGG EQU -3

; limits:
; 999: everything that prints dex counts
; 1407: size of wPokedexOrder
; 4095: hard limit; would require serious redesign to increase
if NUM_POKEMON > 999
	fail "Too many Pokémon defined!"
endc

; Unown forms
	const_def 0 ; Note that forms are now 0-indexed
	const UNOWN_A ;  0
	const UNOWN_B ;  1
	const UNOWN_C ;  2
	const UNOWN_D ;  3
	const UNOWN_E ;  4
	const UNOWN_F ;  5
	const UNOWN_G ;  6
	const UNOWN_H ;  7
	const UNOWN_I ;  8
	const UNOWN_J ;  9
	const UNOWN_K ; 10
	const UNOWN_L ; 11
	const UNOWN_M ; 12
	const UNOWN_N ; 13
	const UNOWN_O ; 14
	const UNOWN_P ; 15
	const UNOWN_Q ; 16
	const UNOWN_R ; 17
	const UNOWN_S ; 18
	const UNOWN_T ; 19
	const UNOWN_U ; 20
	const UNOWN_V ; 21
	const UNOWN_W ; 22
	const UNOWN_X ; 23
	const UNOWN_Y ; 24
	const UNOWN_Z ; 25
DEF NUM_UNOWN EQU const_value ; 26

; Charmeleon forms
  const_def 0 ; Note that forms are now 0-indexed
  const CHARMELEON_PLAIN_FORM  ; 0
  const CHARMELEON_ROCKET_FORM ; 1 -- Team Rocket's
  const CHARMELEON_RB_FORM ; 2 -- its Red/Blue sprite
DEF NUM_CHARMELEON_FORMS EQU const_value ; 3

; Charizard forms
; Numbered in parallel with Charmeleon's, so a Rocket Charmeleon stays Rocket when it evolves
  const_def 0 ; Note that forms are now 0-indexed
  const CHARIZARD_PLAIN_FORM  ; 0
  const CHARIZARD_ROCKET_FORM ; 1 -- Team Rocket's
  const CHARIZARD_RB_FORM ; 2 -- its Red/Blue sprite
DEF NUM_CHARIZARD_FORMS EQU const_value ; 3

; Weezing forms
  const_def 0 ; Note that forms are now 0-indexed
  const WEEZING_PLAIN_FORM  ; 0
  const WEEZING_ROCKET_FORM ; 1 -- Team Rocket's; every Rocket Weezing is one
  const WEEZING_RB_FORM     ; 2 -- its Red/Blue sprite
DEF NUM_WEEZING_FORMS EQU const_value ; 3

; Crobat forms
; Numbered in parallel with Golbat's, so a Rocket Golbat stays Rocket when it evolves
  const_def 0 ; Note that forms are now 0-indexed
  const CROBAT_PLAIN_FORM  ; 0
  const CROBAT_ROCKET_FORM ; 1 -- Team Rocket's; every Rocket Crobat is one
  const CROBAT_BETA_FORM   ; 2 -- its Spaceworld beta sprite, numbered with the line's RB form
DEF NUM_CROBAT_FORMS EQU const_value ; 3

; Electrode forms
  const_def 0 ; Note that forms are now 0-indexed
  const ELECTRODE_PLAIN_FORM  ; 0
  const ELECTRODE_ROCKET_FORM ; 1 -- Team Rocket's; the six in the Rocket Base
  const ELECTRODE_RB_FORM ; 2 -- its Red/Blue sprite
DEF NUM_ELECTRODE_FORMS EQU const_value ; 3

; Pikachu forms
  const_def 0 ; Note that forms are now 0-indexed
  const PIKACHU_PLAIN_FORM  ; 0
  const PIKACHU_SURF_FORM   ; 1
  const PIKACHU_FLY_FORM    ; 2
  const PIKACHU_RB_FORM     ; 3
  ; TODO: const PIKACHU_PARTY_HAT_FORM ; 4
DEF NUM_PIKACHU_FORMS EQU const_value ; 4

; Pichu forms
; Numbered in parallel with Pikachu's, so the RB form survives evolution
  const_def 0 ; Note that forms are now 0-indexed
  const PICHU_PLAIN_FORM    ; 0
  const PICHU_UNUSED_1_FORM ; 1 -- looks plain; holds Pikachu's Surf number
  const PICHU_UNUSED_2_FORM ; 2 -- looks plain; holds Pikachu's Fly number
  const PICHU_BETA_FORM     ; 3 -- its Spaceworld beta sprite, numbered with the line's RB form
DEF NUM_PICHU_FORMS EQU const_value ; 4

; Raichu forms
; Numbered in parallel with Pikachu's, so the RB form survives evolution
  const_def 0 ; Note that forms are now 0-indexed
  const RAICHU_PLAIN_FORM ; 0
  const RAICHU_SURF_FORM  ; 1 -- looks plain; what a Surfing Pikachu evolves into
  const RAICHU_FLY_FORM   ; 2 -- looks plain; what a Flying Pikachu evolves into
  const RAICHU_RB_FORM    ; 3 -- its Red/Blue sprite
DEF NUM_RAICHU_FORMS EQU const_value ; 4

; Machop forms
  const_def 0 ; Note that forms are now 0-indexed
  const MACHOP_PLAIN_FORM ; 0
  const MACHOP_RB_FORM    ; 1 -- its Red/Blue sprite
DEF NUM_MACHOP_FORMS EQU const_value ; 2

; Machoke forms
  const_def 0 ; Note that forms are now 0-indexed
  const MACHOKE_PLAIN_FORM ; 0
  const MACHOKE_RB_FORM    ; 1 -- its Red/Blue sprite
DEF NUM_MACHOKE_FORMS EQU const_value ; 2

; Machamp forms
  const_def 0 ; Note that forms are now 0-indexed
  const MACHAMP_PLAIN_FORM ; 0
  const MACHAMP_RB_FORM    ; 1 -- its Red/Blue sprite
DEF NUM_MACHAMP_FORMS EQU const_value ; 2

; Tentacool forms
  const_def 0 ; Note that forms are now 0-indexed
  const TENTACOOL_PLAIN_FORM ; 0
  const TENTACOOL_RB_FORM    ; 1 -- its Red/Blue sprite
DEF NUM_TENTACOOL_FORMS EQU const_value ; 2

; Tentacruel forms
  const_def 0 ; Note that forms are now 0-indexed
  const TENTACRUEL_PLAIN_FORM ; 0
  const TENTACRUEL_RB_FORM    ; 1 -- its Red/Blue sprite
DEF NUM_TENTACRUEL_FORMS EQU const_value ; 2

; Igglybuff forms
  const_def 0 ; Note that forms are now 0-indexed
  const IGGLYBUFF_PLAIN_FORM ; 0
  const IGGLYBUFF_BETA_FORM  ; 1 -- its Spaceworld beta sprite, numbered with the line's RB form
DEF NUM_IGGLYBUFF_FORMS EQU const_value ; 2

; Jigglypuff forms
  const_def 0 ; Note that forms are now 0-indexed
  const JIGGLYPUFF_PLAIN_FORM ; 0
  const JIGGLYPUFF_RB_FORM    ; 1 -- its Red/Blue sprite
DEF NUM_JIGGLYPUFF_FORMS EQU const_value ; 2

; Wigglytuff forms
  const_def 0 ; Note that forms are now 0-indexed
  const WIGGLYTUFF_PLAIN_FORM ; 0
  const WIGGLYTUFF_RB_FORM    ; 1 -- its Red/Blue sprite
DEF NUM_WIGGLYTUFF_FORMS EQU const_value ; 2

; Nidoran♂ forms
  const_def 0 ; Note that forms are now 0-indexed
  const NIDORAN_M_PLAIN_FORM ; 0
  const NIDORAN_M_RB_FORM    ; 1 -- its Red/Blue sprite
DEF NUM_NIDORAN_M_FORMS EQU const_value ; 2

; Nidorino forms
  const_def 0 ; Note that forms are now 0-indexed
  const NIDORINO_PLAIN_FORM ; 0
  const NIDORINO_RB_FORM    ; 1 -- its Red/Blue sprite
DEF NUM_NIDORINO_FORMS EQU const_value ; 2

; Nidoking forms
  const_def 0 ; Note that forms are now 0-indexed
  const NIDOKING_PLAIN_FORM ; 0
  const NIDOKING_RB_FORM    ; 1 -- its Red/Blue sprite
DEF NUM_NIDOKING_FORMS EQU const_value ; 2

; Nidoran♀ forms
  const_def 0 ; Note that forms are now 0-indexed
  const NIDORAN_F_PLAIN_FORM ; 0
  const NIDORAN_F_RB_FORM    ; 1 -- its Red/Blue sprite
DEF NUM_NIDORAN_F_FORMS EQU const_value ; 2

; Nidorina forms
  const_def 0 ; Note that forms are now 0-indexed
  const NIDORINA_PLAIN_FORM ; 0
  const NIDORINA_RB_FORM    ; 1 -- its Red/Blue sprite
DEF NUM_NIDORINA_FORMS EQU const_value ; 2

; Nidoqueen forms
  const_def 0 ; Note that forms are now 0-indexed
  const NIDOQUEEN_PLAIN_FORM ; 0
  const NIDOQUEEN_RB_FORM    ; 1 -- its Red/Blue sprite
DEF NUM_NIDOQUEEN_FORMS EQU const_value ; 2

; Zubat forms
; Numbered in parallel with Golbat's and Crobat's, so an RB Zubat stays RB when it evolves
  const_def 0 ; Note that forms are now 0-indexed
  const ZUBAT_PLAIN_FORM  ; 0
  const ZUBAT_UNUSED_FORM ; 1 -- looks plain; holds the Rocket number
  const ZUBAT_RB_FORM     ; 2 -- its Red/Blue sprite
DEF NUM_ZUBAT_FORMS EQU const_value ; 3

; Geodude forms
  const_def 0 ; Note that forms are now 0-indexed
  const GEODUDE_PLAIN_FORM ; 0
  const GEODUDE_RB_FORM    ; 1 -- its Red/Blue sprite
DEF NUM_GEODUDE_FORMS EQU const_value ; 2

; Graveler forms
  const_def 0 ; Note that forms are now 0-indexed
  const GRAVELER_PLAIN_FORM ; 0
  const GRAVELER_RB_FORM    ; 1 -- its Red/Blue sprite
DEF NUM_GRAVELER_FORMS EQU const_value ; 2

; Golem forms
  const_def 0 ; Note that forms are now 0-indexed
  const GOLEM_PLAIN_FORM ; 0
  const GOLEM_RB_FORM    ; 1 -- its Red/Blue sprite
DEF NUM_GOLEM_FORMS EQU const_value ; 2

; Shellder forms
  const_def 0 ; Note that forms are now 0-indexed
  const SHELLDER_PLAIN_FORM ; 0
  const SHELLDER_RB_FORM    ; 1 -- its Red/Blue sprite
DEF NUM_SHELLDER_FORMS EQU const_value ; 2

; Cloyster forms
  const_def 0 ; Note that forms are now 0-indexed
  const CLOYSTER_PLAIN_FORM ; 0
  const CLOYSTER_RB_FORM    ; 1 -- its Red/Blue sprite
DEF NUM_CLOYSTER_FORMS EQU const_value ; 2

; Gastly forms
  const_def 0 ; Note that forms are now 0-indexed
  const GASTLY_PLAIN_FORM ; 0
  const GASTLY_RB_FORM    ; 1 -- its Red/Blue sprite
DEF NUM_GASTLY_FORMS EQU const_value ; 2

; Haunter forms
  const_def 0 ; Note that forms are now 0-indexed
  const HAUNTER_PLAIN_FORM ; 0
  const HAUNTER_RB_FORM    ; 1 -- its Red/Blue sprite
DEF NUM_HAUNTER_FORMS EQU const_value ; 2

; Gengar forms
  const_def 0 ; Note that forms are now 0-indexed
  const GENGAR_PLAIN_FORM ; 0
  const GENGAR_RB_FORM    ; 1 -- its Red/Blue sprite
DEF NUM_GENGAR_FORMS EQU const_value ; 2

; Koffing forms
; Numbered in parallel with Weezing's, so an RB Koffing stays RB when it evolves
  const_def 0 ; Note that forms are now 0-indexed
  const KOFFING_PLAIN_FORM  ; 0
  const KOFFING_UNUSED_FORM ; 1 -- looks plain; holds the Rocket number
  const KOFFING_RB_FORM     ; 2 -- its Red/Blue sprite
DEF NUM_KOFFING_FORMS EQU const_value ; 3

; Horsea forms
  const_def 0 ; Note that forms are now 0-indexed
  const HORSEA_PLAIN_FORM ; 0
  const HORSEA_RB_FORM    ; 1 -- its Red/Blue sprite
DEF NUM_HORSEA_FORMS EQU const_value ; 2

; Seadra forms
  const_def 0 ; Note that forms are now 0-indexed
  const SEADRA_PLAIN_FORM ; 0
  const SEADRA_RB_FORM    ; 1 -- its Red/Blue sprite
DEF NUM_SEADRA_FORMS EQU const_value ; 2

; Kingdra forms
  const_def 0 ; Note that forms are now 0-indexed
  const KINGDRA_PLAIN_FORM ; 0
  const KINGDRA_BETA_FORM  ; 1 -- its Spaceworld beta sprite, numbered with the line's RB form
DEF NUM_KINGDRA_FORMS EQU const_value ; 2

; Psyduck forms
  const_def 0 ; Note that forms are now 0-indexed
  const PSYDUCK_PLAIN_FORM ; 0
  const PSYDUCK_RB_FORM    ; 1 -- its Red/Blue sprite
DEF NUM_PSYDUCK_FORMS EQU const_value ; 2

; Golduck forms
  const_def 0 ; Note that forms are now 0-indexed
  const GOLDUCK_PLAIN_FORM ; 0
  const GOLDUCK_RB_FORM    ; 1 -- its Red/Blue sprite
DEF NUM_GOLDUCK_FORMS EQU const_value ; 2

; Gyarados forms
; Numbered in parallel with Magikarp's, so an RB Magikarp stays RB when it evolves
  const_def 0 ; Note that forms are now 0-indexed
  const GYARADOS_PLAIN_FORM ; 0
  const GYARADOS_XS_FORM    ; 1 -- looks plain; what an Extra Small Magikarp evolves into
  const GYARADOS_XL_FORM    ; 2 -- looks plain; what an Extra Large Magikarp evolves into
  const GYARADOS_RB_FORM    ; 3 -- its Red/Blue sprite
DEF NUM_GYARADOS_FORMS EQU const_value ; 4

; Staryu forms
  const_def 0 ; Note that forms are now 0-indexed
  const STARYU_PLAIN_FORM ; 0
  const STARYU_RB_FORM    ; 1 -- its Red/Blue sprite
DEF NUM_STARYU_FORMS EQU const_value ; 2

; Starmie forms
  const_def 0 ; Note that forms are now 0-indexed
  const STARMIE_PLAIN_FORM ; 0
  const STARMIE_RB_FORM    ; 1 -- its Red/Blue sprite
DEF NUM_STARMIE_FORMS EQU const_value ; 2

; Aerodactyl forms
  const_def 0 ; Note that forms are now 0-indexed
  const AERODACTYL_PLAIN_FORM ; 0
  const AERODACTYL_RB_FORM    ; 1 -- its Red/Blue sprite; revived from the Older Amber
DEF NUM_AERODACTYL_FORMS EQU const_value ; 2

; Rhyhorn forms
  const_def 0 ; Note that forms are now 0-indexed
  const RHYHORN_PLAIN_FORM ; 0
  const RHYHORN_RB_FORM    ; 1 -- its Red/Blue sprite
DEF NUM_RHYHORN_FORMS EQU const_value ; 2

; Rhydon forms
  const_def 0 ; Note that forms are now 0-indexed
  const RHYDON_PLAIN_FORM ; 0
  const RHYDON_RB_FORM    ; 1 -- its Red/Blue sprite
DEF NUM_RHYDON_FORMS EQU const_value ; 2

; Kangaskhan forms
  const_def 0 ; Note that forms are now 0-indexed
  const KANGASKHAN_PLAIN_FORM ; 0
  const KANGASKHAN_RB_FORM    ; 1 -- its Red/Blue sprite
DEF NUM_KANGASKHAN_FORMS EQU const_value ; 2

; Venonat forms
  const_def 0 ; Note that forms are now 0-indexed
  const VENONAT_PLAIN_FORM ; 0
  const VENONAT_RB_FORM    ; 1 -- its Red/Blue sprite
DEF NUM_VENONAT_FORMS EQU const_value ; 2

; Venomoth forms
  const_def 0 ; Note that forms are now 0-indexed
  const VENOMOTH_PLAIN_FORM ; 0
  const VENOMOTH_RB_FORM    ; 1 -- its Red/Blue sprite
DEF NUM_VENOMOTH_FORMS EQU const_value ; 2

; Lapras forms
  const_def 0 ; Note that forms are now 0-indexed
  const LAPRAS_PLAIN_FORM ; 0
  const LAPRAS_RB_FORM    ; 1 -- its Red/Blue sprite
DEF NUM_LAPRAS_FORMS EQU const_value ; 2

; FarfetchD forms
  const_def 0 ; Note that forms are now 0-indexed
  const FARFETCH_D_PLAIN_FORM ; 0
  const FARFETCH_D_RB_FORM    ; 1 -- its Red/Blue sprite
DEF NUM_FARFETCH_D_FORMS EQU const_value ; 2

; Cubone forms
  const_def 0 ; Note that forms are now 0-indexed
  const CUBONE_PLAIN_FORM ; 0
  const CUBONE_RB_FORM    ; 1 -- its Red/Blue sprite
DEF NUM_CUBONE_FORMS EQU const_value ; 2

; Marowak forms
  const_def 0 ; Note that forms are now 0-indexed
  const MAROWAK_PLAIN_FORM ; 0
  const MAROWAK_RB_FORM    ; 1 -- its Red/Blue sprite
DEF NUM_MAROWAK_FORMS EQU const_value ; 2

; Exeggcute forms
  const_def 0 ; Note that forms are now 0-indexed
  const EXEGGCUTE_PLAIN_FORM ; 0
  const EXEGGCUTE_RB_FORM    ; 1 -- its Red/Blue sprite
DEF NUM_EXEGGCUTE_FORMS EQU const_value ; 2

; Exeggutor forms
  const_def 0 ; Note that forms are now 0-indexed
  const EXEGGUTOR_PLAIN_FORM ; 0
  const EXEGGUTOR_RB_FORM    ; 1 -- its Red/Blue sprite
DEF NUM_EXEGGUTOR_FORMS EQU const_value ; 2

; Dratini forms
  const_def 0 ; Note that forms are now 0-indexed
  const DRATINI_PLAIN_FORM ; 0
  const DRATINI_RB_FORM    ; 1 -- its Red/Blue sprite
DEF NUM_DRATINI_FORMS EQU const_value ; 2

; Dragonair forms
  const_def 0 ; Note that forms are now 0-indexed
  const DRAGONAIR_PLAIN_FORM ; 0
  const DRAGONAIR_RB_FORM    ; 1 -- its Red/Blue sprite
DEF NUM_DRAGONAIR_FORMS EQU const_value ; 2

; Dragonite forms
  const_def 0 ; Note that forms are now 0-indexed
  const DRAGONITE_PLAIN_FORM ; 0
  const DRAGONITE_RB_FORM    ; 1 -- its Red/Blue sprite
DEF NUM_DRAGONITE_FORMS EQU const_value ; 2

; Arbok forms
  const_def 0 ; Note that forms are now 0-indexed
  const ARBOK_PLAIN_FORM  ; 0
  const ARBOK_ROCKET_FORM ; 1 -- Team Rocket's; every Rocket Arbok is one
  const ARBOK_RB_FORM ; 2 -- its Red/Blue sprite
DEF NUM_ARBOK_FORMS EQU const_value ; 3

; Golbat forms
  const_def 0 ; Note that forms are now 0-indexed
  const GOLBAT_PLAIN_FORM   ; 0
  const GOLBAT_ROCKET_FORM  ; 1 -- Team Rocket's; every Rocket Golbat is one
  const GOLBAT_RB_FORM      ; 2 -- its Red/Blue sprite
DEF NUM_GOLBAT_FORMS EQU const_value ; 3

; Snorlax forms
  const_def 0 ; Note that forms are now 0-indexed
  const SNORLAX_PLAIN_FORM    ; 0
  const SNORLAX_APRICORN_FORM ; 1 -- the one asleep in the Apricorn Forest clearing
  const SNORLAX_RB_FORM ; 2 -- its Red/Blue sprite
DEF NUM_SNORLAX_FORMS EQU const_value ; 3

; Shuckle forms
  const_def 0 ; Note that forms are now 0-indexed
  const SHUCKLE_PLAIN_FORM    	    ; 0
  const SHUCKLE_SHUCKIE_NEUTRAL_FORM ; 1 -- looks plain; Mania's Shuckie before he's happy
  const SHUCKLE_SHUCKIE_HAPPY_FORM   ; 2
DEF NUM_SHUCKLE_FORMS EQU const_value ; 3

; Magikarp forms
  const_def 0 ; Note that forms are now 0-indexed
  const MAGIKARP_PLAIN_FORM	; 0
  const MAGIKARP_XS_FORM	; 1
  const MAGIKARP_XL_FORM   	; 2
  const MAGIKARP_RB_FORM	; 3 -- its Red/Blue sprite
DEF NUM_MAGIKARP_FORMS EQU const_value ; 4

; Smeargle forms
  const_def 0 ; Note that forms are now 0-indexed
  const SMEARGLE_PLAIN_FORM	; 0
  const SMEARGLE_BLUE_FORM	; 1
  const SMEARGLE_YELLOW_FORM	; 2
  const SMEARGLE_PURPLE_FORM	; 3
  const SMEARGLE_GREEN_FORM	; 4
  const SMEARGLE_ORANGE_FORM	; 5
DEF NUM_SMEARGLE_FORMS EQU const_value ; 6
DEF NUM_SMEARGLE_WILD_FORMS EQU 3 ; Wild Smeargle only get first 3 forms

; Scyther forms
  const_def 0 ; Note that forms are now 0-indexed
  const SCYTHER_PLAIN_FORM		; 0
  const SCYTHER_FOREST_GREEN_FORM	; 1
  const SCYTHER_TEAL_FORM		; 2
  const SCYTHER_RB_FORM ; 3 -- its Red/Blue sprite
DEF NUM_SCYTHER_FORMS EQU const_value 	; 4
DEF NUM_SCYTHER_WILD_FORMS EQU 3

; Scizor forms
  const_def 0 ; Note that forms are now 0-indexed
  const SCIZOR_PLAIN_FORM	; 0
  const SCIZOR_CRIMSON_FORM	; 1
  const SCIZOR_DUSTY_ROSE_FORM	; 2
  const SCIZOR_BETA_FORM ; 3 -- its Spaceworld beta sprite, numbered with the line's RB form
DEF NUM_SCIZOR_FORMS EQU const_value ; 4
DEF NUM_SCIZOR_WILD_FORMS EQU 3

; Pinsir forms
  const_def 0 ; Note that forms are now 0-indexed
  const PINSIR_PLAIN_FORM	; 0
  const PINSIR_VINE_FORM	; 1
  const PINSIR_SLATE_FORM	; 2
  const PINSIR_RB_FORM ; 3 -- its Red/Blue sprite
DEF NUM_PINSIR_FORMS EQU const_value ; 4
DEF NUM_PINSIR_WILD_FORMS EQU 3

; Teddiursa forms
  const_def 0 ; Note that forms are now 0-indexed
  const TEDDIURSA_PLAIN_FORM  ; 0
  const TEDDIURSA_CIRCUS_FORM ; 1 -- the café juggler's, below the level Ursaring's takes over
DEF NUM_TEDDIURSA_FORMS EQU const_value ; 2
	assert TEDDIURSA_CIRCUS_FORM == URSARING_CIRCUS_FORM, "badge scaling keeps the form as the stage changes"

; Ursaring forms
  const_def 0 ; Note that forms are now 0-indexed
  const URSARING_PLAIN_FORM  ; 0
  const URSARING_CIRCUS_FORM ; 1 -- the café juggler's
DEF NUM_URSARING_FORMS EQU const_value ; 2

; Suicune forms
  const_def 0 ; Note that forms are now 0-indexed
  const SUICUNE_PLAIN_FORM ; 0
  const SUICUNE_DITTO_FORM ; 1 -- Eusine's, in the Open League
DEF NUM_SUICUNE_FORMS EQU const_value ; 2

; Togepi forms
  const_def 0 ; Note that forms are now 0-indexed
  const TOGEPI_PLAIN_FORM  ; 0
  const TOGEPI_ELEKID_FORM ; 1 -- Elekid's pattern; 1 in 50 Elekid eggs from the day care
DEF NUM_TOGEPI_FORMS EQU const_value ; 2

; Togetic forms
  const_def 0 ; Note that forms are now 0-indexed
  const TOGETIC_PLAIN_FORM  ; 0
  const TOGETIC_ELEKID_FORM ; 1
DEF NUM_TOGETIC_FORMS EQU const_value ; 2
	assert TOGEPI_ELEKID_FORM == TOGETIC_ELEKID_FORM, "evolution keeps the form number"

; Cleffa forms
; Numbered in parallel with Clefairy's, so the form survives evolution
  const_def 0 ; Note that forms are now 0-indexed
  const CLEFFA_PLAIN_FORM ; 0
  const CLEFFA_BETA_FORM ; 1 -- its Spaceworld beta sprite
DEF NUM_CLEFFA_FORMS EQU const_value ; 2

; Clefairy forms
  const_def 0 ; Note that forms are now 0-indexed
  const CLEFAIRY_PLAIN_FORM ; 0
  const CLEFAIRY_RB_FORM ; 1 -- its Red/Blue sprite
DEF NUM_CLEFAIRY_FORMS EQU const_value ; 2

; Clefable forms
; Numbered in parallel with Clefairy's, so the form survives evolution
  const_def 0 ; Note that forms are now 0-indexed
  const CLEFABLE_PLAIN_FORM ; 0
  const CLEFABLE_RB_FORM ; 1 -- its Red/Blue sprite
DEF NUM_CLEFABLE_FORMS EQU const_value ; 2

; Smoochum forms
; Numbered in parallel with Jynx's, so the form survives evolution
  const_def 0 ; Note that forms are now 0-indexed
  const SMOOCHUM_PLAIN_FORM ; 0
  const SMOOCHUM_BETA_FORM ; 1 -- its Spaceworld beta sprite
DEF NUM_SMOOCHUM_FORMS EQU const_value ; 2

; Jynx forms
  const_def 0 ; Note that forms are now 0-indexed
  const JYNX_PLAIN_FORM ; 0
  const JYNX_RB_FORM ; 1 -- its Red/Blue sprite
DEF NUM_JYNX_FORMS EQU const_value ; 2

; Magby forms
; Numbered in parallel with Magmar's, so the form survives evolution
  const_def 0 ; Note that forms are now 0-indexed
  const MAGBY_PLAIN_FORM ; 0
  const MAGBY_BETA_FORM ; 1 -- its Spaceworld beta sprite
DEF NUM_MAGBY_FORMS EQU const_value ; 2

; Magmar forms
  const_def 0 ; Note that forms are now 0-indexed
  const MAGMAR_PLAIN_FORM ; 0
  const MAGMAR_RB_FORM ; 1 -- its Red/Blue sprite
DEF NUM_MAGMAR_FORMS EQU const_value ; 2

; Elekid forms
; Numbered in parallel with Electabuzz's, so the form survives evolution
  const_def 0 ; Note that forms are now 0-indexed
  const ELEKID_PLAIN_FORM ; 0
  const ELEKID_BETA_FORM ; 1 -- its Spaceworld beta sprite
DEF NUM_ELEKID_FORMS EQU const_value ; 2

; Electabuzz forms
  const_def 0 ; Note that forms are now 0-indexed
  const ELECTABUZZ_PLAIN_FORM ; 0
  const ELECTABUZZ_RB_FORM ; 1 -- its Red/Blue sprite
DEF NUM_ELECTABUZZ_FORMS EQU const_value ; 2

; Tyrogue forms
; Numbered in parallel with its evolutions', so the form survives evolution
  const_def 0 ; Note that forms are now 0-indexed
  const TYROGUE_PLAIN_FORM ; 0
  const TYROGUE_BETA_FORM ; 1 -- its Spaceworld beta sprite
DEF NUM_TYROGUE_FORMS EQU const_value ; 2

; Hitmonlee forms
; Numbered in parallel with Tyrogue's, so the form survives evolution
  const_def 0 ; Note that forms are now 0-indexed
  const HITMONLEE_PLAIN_FORM ; 0
  const HITMONLEE_RB_FORM ; 1 -- its Red/Blue sprite
DEF NUM_HITMONLEE_FORMS EQU const_value ; 2

; Hitmonchan forms
; Numbered in parallel with Tyrogue's, so the form survives evolution
  const_def 0 ; Note that forms are now 0-indexed
  const HITMONCHAN_PLAIN_FORM ; 0
  const HITMONCHAN_RB_FORM ; 1 -- its Red/Blue sprite
DEF NUM_HITMONCHAN_FORMS EQU const_value ; 2

; Hitmontop forms
; Numbered in parallel with Tyrogue's, so the form survives evolution
  const_def 0 ; Note that forms are now 0-indexed
  const HITMONTOP_PLAIN_FORM ; 0
  const HITMONTOP_BETA_FORM ; 1 -- its Spaceworld beta sprite
DEF NUM_HITMONTOP_FORMS EQU const_value ; 2

; Bulbasaur forms
  const_def 0 ; Note that forms are now 0-indexed
  const BULBASAUR_PLAIN_FORM ; 0
  const BULBASAUR_RB_FORM ; 1 -- its Red/Blue sprite
DEF NUM_BULBASAUR_FORMS EQU const_value ; 2

; Ivysaur forms
; Numbered in parallel with Bulbasaur's, so the form survives evolution
  const_def 0 ; Note that forms are now 0-indexed
  const IVYSAUR_PLAIN_FORM ; 0
  const IVYSAUR_RB_FORM ; 1 -- its Red/Blue sprite
DEF NUM_IVYSAUR_FORMS EQU const_value ; 2

; Venusaur forms
; Numbered in parallel with Bulbasaur's, so the form survives evolution
  const_def 0 ; Note that forms are now 0-indexed
  const VENUSAUR_PLAIN_FORM ; 0
  const VENUSAUR_RB_FORM ; 1 -- its Red/Blue sprite
DEF NUM_VENUSAUR_FORMS EQU const_value ; 2

; Charmander forms
; Numbered in parallel with Charmeleon's, so the form survives evolution
  const_def 0 ; Note that forms are now 0-indexed
  const CHARMANDER_PLAIN_FORM ; 0
  const CHARMANDER_UNUSED_FORM ; 1 -- looks plain; holds the Rocket number
  const CHARMANDER_RB_FORM ; 2 -- its Red/Blue sprite
DEF NUM_CHARMANDER_FORMS EQU const_value ; 3

; Squirtle forms
  const_def 0 ; Note that forms are now 0-indexed
  const SQUIRTLE_PLAIN_FORM ; 0
  const SQUIRTLE_RB_FORM ; 1 -- its Red/Blue sprite
DEF NUM_SQUIRTLE_FORMS EQU const_value ; 2

; Wartortle forms
; Numbered in parallel with Squirtle's, so the form survives evolution
  const_def 0 ; Note that forms are now 0-indexed
  const WARTORTLE_PLAIN_FORM ; 0
  const WARTORTLE_RB_FORM ; 1 -- its Red/Blue sprite
DEF NUM_WARTORTLE_FORMS EQU const_value ; 2

; Blastoise forms
; Numbered in parallel with Squirtle's, so the form survives evolution
  const_def 0 ; Note that forms are now 0-indexed
  const BLASTOISE_PLAIN_FORM ; 0
  const BLASTOISE_RB_FORM ; 1 -- its Red/Blue sprite
DEF NUM_BLASTOISE_FORMS EQU const_value ; 2

; Caterpie forms
  const_def 0 ; Note that forms are now 0-indexed
  const CATERPIE_PLAIN_FORM ; 0
  const CATERPIE_RB_FORM ; 1 -- its Red/Blue sprite
DEF NUM_CATERPIE_FORMS EQU const_value ; 2

; Metapod forms
; Numbered in parallel with Caterpie's, so the form survives evolution
  const_def 0 ; Note that forms are now 0-indexed
  const METAPOD_PLAIN_FORM ; 0
  const METAPOD_RB_FORM ; 1 -- its Red/Blue sprite
DEF NUM_METAPOD_FORMS EQU const_value ; 2

; Butterfree forms
; Numbered in parallel with Caterpie's, so the form survives evolution
  const_def 0 ; Note that forms are now 0-indexed
  const BUTTERFREE_PLAIN_FORM ; 0
  const BUTTERFREE_RB_FORM ; 1 -- its Red/Blue sprite
DEF NUM_BUTTERFREE_FORMS EQU const_value ; 2

; Weedle forms
  const_def 0 ; Note that forms are now 0-indexed
  const WEEDLE_PLAIN_FORM ; 0
  const WEEDLE_RB_FORM ; 1 -- its Red/Blue sprite
DEF NUM_WEEDLE_FORMS EQU const_value ; 2

; Kakuna forms
; Numbered in parallel with Weedle's, so the form survives evolution
  const_def 0 ; Note that forms are now 0-indexed
  const KAKUNA_PLAIN_FORM ; 0
  const KAKUNA_RB_FORM ; 1 -- its Red/Blue sprite
DEF NUM_KAKUNA_FORMS EQU const_value ; 2

; Beedrill forms
; Numbered in parallel with Weedle's, so the form survives evolution
  const_def 0 ; Note that forms are now 0-indexed
  const BEEDRILL_PLAIN_FORM ; 0
  const BEEDRILL_RB_FORM ; 1 -- its Red/Blue sprite
DEF NUM_BEEDRILL_FORMS EQU const_value ; 2

; Pidgey forms
  const_def 0 ; Note that forms are now 0-indexed
  const PIDGEY_PLAIN_FORM ; 0
  const PIDGEY_RB_FORM ; 1 -- its Red/Blue sprite
DEF NUM_PIDGEY_FORMS EQU const_value ; 2

; Pidgeotto forms
; Numbered in parallel with Pidgey's, so the form survives evolution
  const_def 0 ; Note that forms are now 0-indexed
  const PIDGEOTTO_PLAIN_FORM ; 0
  const PIDGEOTTO_RB_FORM ; 1 -- its Red/Blue sprite
DEF NUM_PIDGEOTTO_FORMS EQU const_value ; 2

; Pidgeot forms
; Numbered in parallel with Pidgey's, so the form survives evolution
  const_def 0 ; Note that forms are now 0-indexed
  const PIDGEOT_PLAIN_FORM ; 0
  const PIDGEOT_RB_FORM ; 1 -- its Red/Blue sprite
DEF NUM_PIDGEOT_FORMS EQU const_value ; 2

; Rattata forms
  const_def 0 ; Note that forms are now 0-indexed
  const RATTATA_PLAIN_FORM ; 0
  const RATTATA_RB_FORM ; 1 -- its Red/Blue sprite
DEF NUM_RATTATA_FORMS EQU const_value ; 2

; Raticate forms
; Numbered in parallel with Rattata's, so the form survives evolution
  const_def 0 ; Note that forms are now 0-indexed
  const RATICATE_PLAIN_FORM ; 0
  const RATICATE_RB_FORM ; 1 -- its Red/Blue sprite
DEF NUM_RATICATE_FORMS EQU const_value ; 2

; Spearow forms
  const_def 0 ; Note that forms are now 0-indexed
  const SPEAROW_PLAIN_FORM ; 0
  const SPEAROW_RB_FORM ; 1 -- its Red/Blue sprite
DEF NUM_SPEAROW_FORMS EQU const_value ; 2

; Fearow forms
; Numbered in parallel with Spearow's, so the form survives evolution
  const_def 0 ; Note that forms are now 0-indexed
  const FEAROW_PLAIN_FORM ; 0
  const FEAROW_RB_FORM ; 1 -- its Red/Blue sprite
DEF NUM_FEAROW_FORMS EQU const_value ; 2

; Ekans forms
; Numbered in parallel with Arbok's, so the form survives evolution
  const_def 0 ; Note that forms are now 0-indexed
  const EKANS_PLAIN_FORM ; 0
  const EKANS_UNUSED_FORM ; 1 -- looks plain; holds the Rocket number
  const EKANS_RB_FORM ; 2 -- its Red/Blue sprite
DEF NUM_EKANS_FORMS EQU const_value ; 3

; Sandshrew forms
  const_def 0 ; Note that forms are now 0-indexed
  const SANDSHREW_PLAIN_FORM ; 0
  const SANDSHREW_RB_FORM ; 1 -- its Red/Blue sprite
DEF NUM_SANDSHREW_FORMS EQU const_value ; 2

; Sandslash forms
; Numbered in parallel with Sandshrew's, so the form survives evolution
  const_def 0 ; Note that forms are now 0-indexed
  const SANDSLASH_PLAIN_FORM ; 0
  const SANDSLASH_RB_FORM ; 1 -- its Red/Blue sprite
DEF NUM_SANDSLASH_FORMS EQU const_value ; 2

; Vulpix forms
  const_def 0 ; Note that forms are now 0-indexed
  const VULPIX_PLAIN_FORM ; 0
  const VULPIX_RB_FORM ; 1 -- its Red/Blue sprite
DEF NUM_VULPIX_FORMS EQU const_value ; 2

; Ninetales forms
; Numbered in parallel with Vulpix's, so the form survives evolution
  const_def 0 ; Note that forms are now 0-indexed
  const NINETALES_PLAIN_FORM ; 0
  const NINETALES_RB_FORM ; 1 -- its Red/Blue sprite
DEF NUM_NINETALES_FORMS EQU const_value ; 2

; Oddish forms
  const_def 0 ; Note that forms are now 0-indexed
  const ODDISH_PLAIN_FORM ; 0
  const ODDISH_RB_FORM ; 1 -- its Red/Blue sprite
DEF NUM_ODDISH_FORMS EQU const_value ; 2

; Gloom forms
; Numbered in parallel with Oddish's, so the form survives evolution
  const_def 0 ; Note that forms are now 0-indexed
  const GLOOM_PLAIN_FORM ; 0
  const GLOOM_RB_FORM ; 1 -- its Red/Blue sprite
DEF NUM_GLOOM_FORMS EQU const_value ; 2

; Vileplume forms
; Numbered in parallel with Oddish's, so the form survives evolution
  const_def 0 ; Note that forms are now 0-indexed
  const VILEPLUME_PLAIN_FORM ; 0
  const VILEPLUME_RB_FORM ; 1 -- its Red/Blue sprite
DEF NUM_VILEPLUME_FORMS EQU const_value ; 2

; Paras forms
  const_def 0 ; Note that forms are now 0-indexed
  const PARAS_PLAIN_FORM ; 0
  const PARAS_RB_FORM ; 1 -- its Red/Blue sprite
DEF NUM_PARAS_FORMS EQU const_value ; 2

; Parasect forms
; Numbered in parallel with Paras's, so the form survives evolution
  const_def 0 ; Note that forms are now 0-indexed
  const PARASECT_PLAIN_FORM ; 0
  const PARASECT_RB_FORM ; 1 -- its Red/Blue sprite
DEF NUM_PARASECT_FORMS EQU const_value ; 2

; Diglett forms
  const_def 0 ; Note that forms are now 0-indexed
  const DIGLETT_PLAIN_FORM ; 0
  const DIGLETT_RB_FORM ; 1 -- its Red/Blue sprite
DEF NUM_DIGLETT_FORMS EQU const_value ; 2

; Dugtrio forms
; Numbered in parallel with Diglett's, so the form survives evolution
  const_def 0 ; Note that forms are now 0-indexed
  const DUGTRIO_PLAIN_FORM ; 0
  const DUGTRIO_RB_FORM ; 1 -- its Red/Blue sprite
DEF NUM_DUGTRIO_FORMS EQU const_value ; 2

; Meowth forms
  const_def 0 ; Note that forms are now 0-indexed
  const MEOWTH_PLAIN_FORM ; 0
  const MEOWTH_RB_FORM ; 1 -- its Red/Blue sprite
DEF NUM_MEOWTH_FORMS EQU const_value ; 2

; Persian forms
; Numbered in parallel with Meowth's, so the form survives evolution
  const_def 0 ; Note that forms are now 0-indexed
  const PERSIAN_PLAIN_FORM ; 0
  const PERSIAN_RB_FORM ; 1 -- its Red/Blue sprite
DEF NUM_PERSIAN_FORMS EQU const_value ; 2

; Mankey forms
  const_def 0 ; Note that forms are now 0-indexed
  const MANKEY_PLAIN_FORM ; 0
  const MANKEY_RB_FORM ; 1 -- its Red/Blue sprite
DEF NUM_MANKEY_FORMS EQU const_value ; 2

; Primeape forms
; Numbered in parallel with Mankey's, so the form survives evolution
  const_def 0 ; Note that forms are now 0-indexed
  const PRIMEAPE_PLAIN_FORM ; 0
  const PRIMEAPE_RB_FORM ; 1 -- its Red/Blue sprite
DEF NUM_PRIMEAPE_FORMS EQU const_value ; 2

; Growlithe forms
  const_def 0 ; Note that forms are now 0-indexed
  const GROWLITHE_PLAIN_FORM ; 0
  const GROWLITHE_RB_FORM ; 1 -- its Red/Blue sprite
DEF NUM_GROWLITHE_FORMS EQU const_value ; 2

; Arcanine forms
; Numbered in parallel with Growlithe's, so the form survives evolution
  const_def 0 ; Note that forms are now 0-indexed
  const ARCANINE_PLAIN_FORM ; 0
  const ARCANINE_RB_FORM ; 1 -- its Red/Blue sprite
DEF NUM_ARCANINE_FORMS EQU const_value ; 2

; Poliwag forms
  const_def 0 ; Note that forms are now 0-indexed
  const POLIWAG_PLAIN_FORM ; 0
  const POLIWAG_RB_FORM ; 1 -- its Red/Blue sprite
DEF NUM_POLIWAG_FORMS EQU const_value ; 2

; Poliwhirl forms
; Numbered in parallel with Poliwag's, so the form survives evolution
  const_def 0 ; Note that forms are now 0-indexed
  const POLIWHIRL_PLAIN_FORM ; 0
  const POLIWHIRL_RB_FORM ; 1 -- its Red/Blue sprite
DEF NUM_POLIWHIRL_FORMS EQU const_value ; 2

; Poliwrath forms
; Numbered in parallel with Poliwag's, so the form survives evolution
  const_def 0 ; Note that forms are now 0-indexed
  const POLIWRATH_PLAIN_FORM ; 0
  const POLIWRATH_RB_FORM ; 1 -- its Red/Blue sprite
DEF NUM_POLIWRATH_FORMS EQU const_value ; 2

; Abra forms
  const_def 0 ; Note that forms are now 0-indexed
  const ABRA_PLAIN_FORM ; 0
  const ABRA_RB_FORM ; 1 -- its Red/Blue sprite
DEF NUM_ABRA_FORMS EQU const_value ; 2

; Kadabra forms
; Numbered in parallel with Abra's, so the form survives evolution
  const_def 0 ; Note that forms are now 0-indexed
  const KADABRA_PLAIN_FORM ; 0
  const KADABRA_RB_FORM ; 1 -- its Red/Blue sprite
DEF NUM_KADABRA_FORMS EQU const_value ; 2

; Alakazam forms
; Numbered in parallel with Abra's, so the form survives evolution
  const_def 0 ; Note that forms are now 0-indexed
  const ALAKAZAM_PLAIN_FORM ; 0
  const ALAKAZAM_RB_FORM ; 1 -- its Red/Blue sprite
DEF NUM_ALAKAZAM_FORMS EQU const_value ; 2

; Bellsprout forms
  const_def 0 ; Note that forms are now 0-indexed
  const BELLSPROUT_PLAIN_FORM ; 0
  const BELLSPROUT_RB_FORM ; 1 -- its Red/Blue sprite
DEF NUM_BELLSPROUT_FORMS EQU const_value ; 2

; Weepinbell forms
; Numbered in parallel with Bellsprout's, so the form survives evolution
  const_def 0 ; Note that forms are now 0-indexed
  const WEEPINBELL_PLAIN_FORM ; 0
  const WEEPINBELL_RB_FORM ; 1 -- its Red/Blue sprite
DEF NUM_WEEPINBELL_FORMS EQU const_value ; 2

; Victreebel forms
; Numbered in parallel with Bellsprout's, so the form survives evolution
  const_def 0 ; Note that forms are now 0-indexed
  const VICTREEBEL_PLAIN_FORM ; 0
  const VICTREEBEL_RB_FORM ; 1 -- its Red/Blue sprite
DEF NUM_VICTREEBEL_FORMS EQU const_value ; 2

; Ponyta forms
  const_def 0 ; Note that forms are now 0-indexed
  const PONYTA_PLAIN_FORM ; 0
  const PONYTA_RB_FORM ; 1 -- its Red/Blue sprite
DEF NUM_PONYTA_FORMS EQU const_value ; 2

; Rapidash forms
; Numbered in parallel with Ponyta's, so the form survives evolution
  const_def 0 ; Note that forms are now 0-indexed
  const RAPIDASH_PLAIN_FORM ; 0
  const RAPIDASH_RB_FORM ; 1 -- its Red/Blue sprite
DEF NUM_RAPIDASH_FORMS EQU const_value ; 2

; Slowpoke forms
  const_def 0 ; Note that forms are now 0-indexed
  const SLOWPOKE_PLAIN_FORM ; 0
  const SLOWPOKE_RB_FORM ; 1 -- its Red/Blue sprite
DEF NUM_SLOWPOKE_FORMS EQU const_value ; 2

; Slowbro forms
; Numbered in parallel with Slowpoke's, so the form survives evolution
  const_def 0 ; Note that forms are now 0-indexed
  const SLOWBRO_PLAIN_FORM ; 0
  const SLOWBRO_RB_FORM ; 1 -- its Red/Blue sprite
DEF NUM_SLOWBRO_FORMS EQU const_value ; 2

; Magnemite forms
  const_def 0 ; Note that forms are now 0-indexed
  const MAGNEMITE_PLAIN_FORM ; 0
  const MAGNEMITE_RB_FORM ; 1 -- its Red/Blue sprite
DEF NUM_MAGNEMITE_FORMS EQU const_value ; 2

; Magneton forms
; Numbered in parallel with Magnemite's, so the form survives evolution
  const_def 0 ; Note that forms are now 0-indexed
  const MAGNETON_PLAIN_FORM ; 0
  const MAGNETON_RB_FORM ; 1 -- its Red/Blue sprite
DEF NUM_MAGNETON_FORMS EQU const_value ; 2

; Doduo forms
  const_def 0 ; Note that forms are now 0-indexed
  const DODUO_PLAIN_FORM ; 0
  const DODUO_RB_FORM ; 1 -- its Red/Blue sprite
DEF NUM_DODUO_FORMS EQU const_value ; 2

; Dodrio forms
; Numbered in parallel with Doduo's, so the form survives evolution
  const_def 0 ; Note that forms are now 0-indexed
  const DODRIO_PLAIN_FORM ; 0
  const DODRIO_RB_FORM ; 1 -- its Red/Blue sprite
DEF NUM_DODRIO_FORMS EQU const_value ; 2

; Seel forms
  const_def 0 ; Note that forms are now 0-indexed
  const SEEL_PLAIN_FORM ; 0
  const SEEL_RB_FORM ; 1 -- its Red/Blue sprite
DEF NUM_SEEL_FORMS EQU const_value ; 2

; Dewgong forms
; Numbered in parallel with Seel's, so the form survives evolution
  const_def 0 ; Note that forms are now 0-indexed
  const DEWGONG_PLAIN_FORM ; 0
  const DEWGONG_RB_FORM ; 1 -- its Red/Blue sprite
DEF NUM_DEWGONG_FORMS EQU const_value ; 2

; Grimer forms
  const_def 0 ; Note that forms are now 0-indexed
  const GRIMER_PLAIN_FORM ; 0
  const GRIMER_RB_FORM ; 1 -- its Red/Blue sprite
DEF NUM_GRIMER_FORMS EQU const_value ; 2

; Muk forms
; Numbered in parallel with Grimer's, so the form survives evolution
  const_def 0 ; Note that forms are now 0-indexed
  const MUK_PLAIN_FORM ; 0
  const MUK_RB_FORM ; 1 -- its Red/Blue sprite
DEF NUM_MUK_FORMS EQU const_value ; 2

; Onix forms
  const_def 0 ; Note that forms are now 0-indexed
  const ONIX_PLAIN_FORM ; 0
  const ONIX_RB_FORM ; 1 -- its Red/Blue sprite
DEF NUM_ONIX_FORMS EQU const_value ; 2

; Drowzee forms
  const_def 0 ; Note that forms are now 0-indexed
  const DROWZEE_PLAIN_FORM ; 0
  const DROWZEE_RB_FORM ; 1 -- its Red/Blue sprite
DEF NUM_DROWZEE_FORMS EQU const_value ; 2

; Hypno forms
; Numbered in parallel with Drowzee's, so the form survives evolution
  const_def 0 ; Note that forms are now 0-indexed
  const HYPNO_PLAIN_FORM ; 0
  const HYPNO_RB_FORM ; 1 -- its Red/Blue sprite
DEF NUM_HYPNO_FORMS EQU const_value ; 2

; Krabby forms
  const_def 0 ; Note that forms are now 0-indexed
  const KRABBY_PLAIN_FORM ; 0
  const KRABBY_RB_FORM ; 1 -- its Red/Blue sprite
DEF NUM_KRABBY_FORMS EQU const_value ; 2

; Kingler forms
; Numbered in parallel with Krabby's, so the form survives evolution
  const_def 0 ; Note that forms are now 0-indexed
  const KINGLER_PLAIN_FORM ; 0
  const KINGLER_RB_FORM ; 1 -- its Red/Blue sprite
DEF NUM_KINGLER_FORMS EQU const_value ; 2

; Voltorb forms
; Numbered in parallel with Electrode's, so the form survives evolution
  const_def 0 ; Note that forms are now 0-indexed
  const VOLTORB_PLAIN_FORM ; 0
  const VOLTORB_UNUSED_FORM ; 1 -- looks plain; holds the Rocket number
  const VOLTORB_RB_FORM ; 2 -- its Red/Blue sprite
DEF NUM_VOLTORB_FORMS EQU const_value ; 3

; Lickitung forms
  const_def 0 ; Note that forms are now 0-indexed
  const LICKITUNG_PLAIN_FORM ; 0
  const LICKITUNG_RB_FORM ; 1 -- its Red/Blue sprite
DEF NUM_LICKITUNG_FORMS EQU const_value ; 2

; Chansey forms
  const_def 0 ; Note that forms are now 0-indexed
  const CHANSEY_PLAIN_FORM ; 0
  const CHANSEY_RB_FORM ; 1 -- its Red/Blue sprite
DEF NUM_CHANSEY_FORMS EQU const_value ; 2

; Tangela forms
  const_def 0 ; Note that forms are now 0-indexed
  const TANGELA_PLAIN_FORM ; 0
  const TANGELA_RB_FORM ; 1 -- its Red/Blue sprite
DEF NUM_TANGELA_FORMS EQU const_value ; 2

; Goldeen forms
  const_def 0 ; Note that forms are now 0-indexed
  const GOLDEEN_PLAIN_FORM ; 0
  const GOLDEEN_RB_FORM ; 1 -- its Red/Blue sprite
DEF NUM_GOLDEEN_FORMS EQU const_value ; 2

; Seaking forms
; Numbered in parallel with Goldeen's, so the form survives evolution
  const_def 0 ; Note that forms are now 0-indexed
  const SEAKING_PLAIN_FORM ; 0
  const SEAKING_RB_FORM ; 1 -- its Red/Blue sprite
DEF NUM_SEAKING_FORMS EQU const_value ; 2

; Mr. Mime forms
  const_def 0 ; Note that forms are now 0-indexed
  const MR__MIME_PLAIN_FORM ; 0
  const MR__MIME_RB_FORM ; 1 -- its Red/Blue sprite
DEF NUM_MR__MIME_FORMS EQU const_value ; 2

; Tauros forms
  const_def 0 ; Note that forms are now 0-indexed
  const TAUROS_PLAIN_FORM ; 0
  const TAUROS_RB_FORM ; 1 -- its Red/Blue sprite
DEF NUM_TAUROS_FORMS EQU const_value ; 2

; Ditto forms
  const_def 0 ; Note that forms are now 0-indexed
  const DITTO_PLAIN_FORM ; 0
  const DITTO_RB_FORM ; 1 -- its Red/Blue sprite
DEF NUM_DITTO_FORMS EQU const_value ; 2

; Eevee forms
  const_def 0 ; Note that forms are now 0-indexed
  const EEVEE_PLAIN_FORM ; 0
  const EEVEE_RB_FORM ; 1 -- its Red/Blue sprite
DEF NUM_EEVEE_FORMS EQU const_value ; 2

; Vaporeon forms
; Numbered in parallel with Eevee's, so the form survives evolution
  const_def 0 ; Note that forms are now 0-indexed
  const VAPOREON_PLAIN_FORM ; 0
  const VAPOREON_RB_FORM ; 1 -- its Red/Blue sprite
DEF NUM_VAPOREON_FORMS EQU const_value ; 2

; Jolteon forms
; Numbered in parallel with Eevee's, so the form survives evolution
  const_def 0 ; Note that forms are now 0-indexed
  const JOLTEON_PLAIN_FORM ; 0
  const JOLTEON_RB_FORM ; 1 -- its Red/Blue sprite
DEF NUM_JOLTEON_FORMS EQU const_value ; 2

; Flareon forms
; Numbered in parallel with Eevee's, so the form survives evolution
  const_def 0 ; Note that forms are now 0-indexed
  const FLAREON_PLAIN_FORM ; 0
  const FLAREON_RB_FORM ; 1 -- its Red/Blue sprite
DEF NUM_FLAREON_FORMS EQU const_value ; 2

; Porygon forms
  const_def 0 ; Note that forms are now 0-indexed
  const PORYGON_PLAIN_FORM ; 0
  const PORYGON_RB_FORM ; 1 -- its Red/Blue sprite
DEF NUM_PORYGON_FORMS EQU const_value ; 2

; Omanyte forms
  const_def 0 ; Note that forms are now 0-indexed
  const OMANYTE_PLAIN_FORM ; 0
  const OMANYTE_RB_FORM ; 1 -- its Red/Blue sprite
DEF NUM_OMANYTE_FORMS EQU const_value ; 2

; Omastar forms
; Numbered in parallel with Omanyte's, so the form survives evolution
  const_def 0 ; Note that forms are now 0-indexed
  const OMASTAR_PLAIN_FORM ; 0
  const OMASTAR_RB_FORM ; 1 -- its Red/Blue sprite
DEF NUM_OMASTAR_FORMS EQU const_value ; 2

; Kabuto forms
  const_def 0 ; Note that forms are now 0-indexed
  const KABUTO_PLAIN_FORM ; 0
  const KABUTO_RB_FORM ; 1 -- its Red/Blue sprite
DEF NUM_KABUTO_FORMS EQU const_value ; 2

; Kabutops forms
; Numbered in parallel with Kabuto's, so the form survives evolution
  const_def 0 ; Note that forms are now 0-indexed
  const KABUTOPS_PLAIN_FORM ; 0
  const KABUTOPS_RB_FORM ; 1 -- its Red/Blue sprite
DEF NUM_KABUTOPS_FORMS EQU const_value ; 2

; Articuno forms
  const_def 0 ; Note that forms are now 0-indexed
  const ARTICUNO_PLAIN_FORM ; 0
  const ARTICUNO_RB_FORM ; 1 -- its Red/Blue sprite
DEF NUM_ARTICUNO_FORMS EQU const_value ; 2

; Zapdos forms
  const_def 0 ; Note that forms are now 0-indexed
  const ZAPDOS_PLAIN_FORM ; 0
  const ZAPDOS_RB_FORM ; 1 -- its Red/Blue sprite
DEF NUM_ZAPDOS_FORMS EQU const_value ; 2

; Moltres forms
  const_def 0 ; Note that forms are now 0-indexed
  const MOLTRES_PLAIN_FORM ; 0
  const MOLTRES_RB_FORM ; 1 -- its Red/Blue sprite
DEF NUM_MOLTRES_FORMS EQU const_value ; 2

; Mewtwo forms
  const_def 0 ; Note that forms are now 0-indexed
  const MEWTWO_PLAIN_FORM ; 0
  const MEWTWO_RB_FORM ; 1 -- its Red/Blue sprite
DEF NUM_MEWTWO_FORMS EQU const_value ; 2

; Mew forms
  const_def 0 ; Note that forms are now 0-indexed
  const MEW_PLAIN_FORM ; 0
  const MEW_RB_FORM ; 1 -- its Red/Blue sprite
DEF NUM_MEW_FORMS EQU const_value ; 2

; Bellossom forms
; Numbered in parallel with Oddish's, so the form survives evolution
  const_def 0 ; Note that forms are now 0-indexed
  const BELLOSSOM_PLAIN_FORM ; 0
  const BELLOSSOM_BETA_FORM ; 1 -- its Spaceworld beta sprite, numbered with the line's RB form
DEF NUM_BELLOSSOM_FORMS EQU const_value ; 2

; Politoed forms
; Numbered in parallel with Poliwag's, so the form survives evolution
  const_def 0 ; Note that forms are now 0-indexed
  const POLITOED_PLAIN_FORM ; 0
  const POLITOED_BETA_FORM ; 1 -- its Spaceworld beta sprite, numbered with the line's RB form
DEF NUM_POLITOED_FORMS EQU const_value ; 2

; Slowking forms
; Numbered in parallel with Slowpoke's, so the form survives evolution
  const_def 0 ; Note that forms are now 0-indexed
  const SLOWKING_PLAIN_FORM ; 0
  const SLOWKING_BETA_FORM ; 1 -- its Spaceworld beta sprite, numbered with the line's RB form
DEF NUM_SLOWKING_FORMS EQU const_value ; 2

; Steelix forms
; Numbered in parallel with Onix's, so the form survives evolution
  const_def 0 ; Note that forms are now 0-indexed
  const STEELIX_PLAIN_FORM ; 0
  const STEELIX_BETA_FORM ; 1 -- its Spaceworld beta sprite, numbered with the line's RB form
DEF NUM_STEELIX_FORMS EQU const_value ; 2

; Blissey forms
; Numbered in parallel with Chansey's, so the form survives evolution
  const_def 0 ; Note that forms are now 0-indexed
  const BLISSEY_PLAIN_FORM ; 0
  const BLISSEY_BETA_FORM ; 1 -- its Spaceworld beta sprite, numbered with the line's RB form
DEF NUM_BLISSEY_FORMS EQU const_value ; 2

; Espeon forms
; Numbered in parallel with Eevee's, so the form survives evolution
  const_def 0 ; Note that forms are now 0-indexed
  const ESPEON_PLAIN_FORM ; 0
  const ESPEON_BETA_FORM ; 1 -- its Spaceworld beta sprite, numbered with the line's RB form
DEF NUM_ESPEON_FORMS EQU const_value ; 2

; Umbreon forms
; Numbered in parallel with Eevee's, so the form survives evolution
  const_def 0 ; Note that forms are now 0-indexed
  const UMBREON_PLAIN_FORM ; 0
  const UMBREON_BETA_FORM ; 1 -- its Spaceworld beta sprite, numbered with the line's RB form
DEF NUM_UMBREON_FORMS EQU const_value ; 2

; Porygon2 forms
; Numbered in parallel with Porygon's, so the form survives evolution
  const_def 0 ; Note that forms are now 0-indexed
  const PORYGON2_PLAIN_FORM ; 0
  const PORYGON2_BETA_FORM ; 1 -- its Spaceworld beta sprite, numbered with the line's RB form
DEF NUM_PORYGON2_FORMS EQU const_value ; 2

	assert CLEFFA_BETA_FORM == CLEFAIRY_RB_FORM && CLEFAIRY_RB_FORM == CLEFABLE_RB_FORM, "evolution keeps the form number"
	assert SMOOCHUM_BETA_FORM == JYNX_RB_FORM, "evolution keeps the form number"
	assert MAGBY_BETA_FORM == MAGMAR_RB_FORM, "evolution keeps the form number"
	assert ELEKID_BETA_FORM == ELECTABUZZ_RB_FORM, "evolution keeps the form number"
	assert TYROGUE_BETA_FORM == HITMONLEE_RB_FORM && TYROGUE_BETA_FORM == HITMONCHAN_RB_FORM && TYROGUE_BETA_FORM == HITMONTOP_BETA_FORM, "evolution keeps the form number"
	assert BULBASAUR_RB_FORM == IVYSAUR_RB_FORM && BULBASAUR_RB_FORM == VENUSAUR_RB_FORM, "evolution keeps the form number"
	assert CHARMANDER_RB_FORM == CHARMELEON_RB_FORM && CHARMANDER_RB_FORM == CHARIZARD_RB_FORM, "evolution keeps the form number"
	assert SQUIRTLE_RB_FORM == WARTORTLE_RB_FORM && SQUIRTLE_RB_FORM == BLASTOISE_RB_FORM, "evolution keeps the form number"
	assert CATERPIE_RB_FORM == METAPOD_RB_FORM && CATERPIE_RB_FORM == BUTTERFREE_RB_FORM, "evolution keeps the form number"
	assert WEEDLE_RB_FORM == KAKUNA_RB_FORM && WEEDLE_RB_FORM == BEEDRILL_RB_FORM, "evolution keeps the form number"
	assert PIDGEY_RB_FORM == PIDGEOTTO_RB_FORM && PIDGEY_RB_FORM == PIDGEOT_RB_FORM, "evolution keeps the form number"
	assert RATTATA_RB_FORM == RATICATE_RB_FORM, "evolution keeps the form number"
	assert SPEAROW_RB_FORM == FEAROW_RB_FORM, "evolution keeps the form number"
	assert EKANS_RB_FORM == ARBOK_RB_FORM, "evolution keeps the form number"
	assert SANDSHREW_RB_FORM == SANDSLASH_RB_FORM, "evolution keeps the form number"
	assert VULPIX_RB_FORM == NINETALES_RB_FORM, "evolution keeps the form number"
	assert ODDISH_RB_FORM == GLOOM_RB_FORM && ODDISH_RB_FORM == VILEPLUME_RB_FORM && ODDISH_RB_FORM == BELLOSSOM_BETA_FORM, "evolution keeps the form number"
	assert PARAS_RB_FORM == PARASECT_RB_FORM, "evolution keeps the form number"
	assert DIGLETT_RB_FORM == DUGTRIO_RB_FORM, "evolution keeps the form number"
	assert MEOWTH_RB_FORM == PERSIAN_RB_FORM, "evolution keeps the form number"
	assert MANKEY_RB_FORM == PRIMEAPE_RB_FORM, "evolution keeps the form number"
	assert GROWLITHE_RB_FORM == ARCANINE_RB_FORM, "evolution keeps the form number"
	assert POLIWAG_RB_FORM == POLIWHIRL_RB_FORM && POLIWAG_RB_FORM == POLIWRATH_RB_FORM && POLIWAG_RB_FORM == POLITOED_BETA_FORM, "evolution keeps the form number"
	assert ABRA_RB_FORM == KADABRA_RB_FORM && ABRA_RB_FORM == ALAKAZAM_RB_FORM, "evolution keeps the form number"
	assert BELLSPROUT_RB_FORM == WEEPINBELL_RB_FORM && BELLSPROUT_RB_FORM == VICTREEBEL_RB_FORM, "evolution keeps the form number"
	assert PONYTA_RB_FORM == RAPIDASH_RB_FORM, "evolution keeps the form number"
	assert SLOWPOKE_RB_FORM == SLOWBRO_RB_FORM && SLOWPOKE_RB_FORM == SLOWKING_BETA_FORM, "evolution keeps the form number"
	assert MAGNEMITE_RB_FORM == MAGNETON_RB_FORM, "evolution keeps the form number"
	assert DODUO_RB_FORM == DODRIO_RB_FORM, "evolution keeps the form number"
	assert SEEL_RB_FORM == DEWGONG_RB_FORM, "evolution keeps the form number"
	assert GRIMER_RB_FORM == MUK_RB_FORM, "evolution keeps the form number"
	assert ONIX_RB_FORM == STEELIX_BETA_FORM, "evolution keeps the form number"
	assert DROWZEE_RB_FORM == HYPNO_RB_FORM, "evolution keeps the form number"
	assert KRABBY_RB_FORM == KINGLER_RB_FORM, "evolution keeps the form number"
	assert VOLTORB_RB_FORM == ELECTRODE_RB_FORM, "evolution keeps the form number"
	assert CHANSEY_RB_FORM == BLISSEY_BETA_FORM, "evolution keeps the form number"
	assert GOLDEEN_RB_FORM == SEAKING_RB_FORM, "evolution keeps the form number"
	assert SCYTHER_RB_FORM == SCIZOR_BETA_FORM, "evolution keeps the form number"
	assert EEVEE_RB_FORM == VAPOREON_RB_FORM && EEVEE_RB_FORM == JOLTEON_RB_FORM && EEVEE_RB_FORM == FLAREON_RB_FORM && EEVEE_RB_FORM == ESPEON_BETA_FORM && EEVEE_RB_FORM == UMBREON_BETA_FORM, "evolution keeps the form number"
	assert PORYGON_RB_FORM == PORYGON2_BETA_FORM, "evolution keeps the form number"
	assert OMANYTE_RB_FORM == OMASTAR_RB_FORM, "evolution keeps the form number"
	assert KABUTO_RB_FORM == KABUTOPS_RB_FORM, "evolution keeps the form number"

; Egg patterns: which egg graphics an egg is drawn with, picked by the species and form inside
; (see SpecialEggPatterns). A pattern stands where a form number would in the EGG rows of the cosmetic
; tables, so it must fit in FORM_MASK.
  const_def 0
  const EGG_PLAIN_PATTERN  ; 0
  const EGG_ELEKID_PATTERN ; 1
  const EGG_TOGEPI_PATTERN ; 2
  const EGG_PICHU_PATTERN  ; 3
  const EGG_CLEFFA_PATTERN ; 4
  const EGG_IGGLYBUFF_PATTERN; 5
  const EGG_SMOOCHUM_PATTERN; 6
  const EGG_MAGBY_PATTERN  ; 7
  const EGG_TYROGUE_PATTERN; 8
DEF NUM_EGG_PATTERNS EQU const_value ; 9
DEF EGG_PATTERN_ANY_FORM EQU $ff ; a SpecialEggPatterns row for every form of its species
