DEF NUM_ODD_EGGS EQU 7
DEF ODD_EGG_WEIGHT_TOTAL EQU 11

MACRO prob
; a species' weight, out of ODD_EGG_WEIGHT_TOTAL
	DEF prob_total += \1
	dw prob_total * $ffff / ODD_EGG_WEIGHT_TOTAL
ENDM

OddEggProbabilities:
; entries correspond to OddEggs (below)
	table_width 2
DEF prob_total = 0
; Pichu
	prob 1
; Cleffa
	prob 1
; Igglybuff
	prob 1
; Smoochum
	prob 2
; Magby
	prob 2
; Elekid
	prob 2
; Tyrogue
	prob 2
	assert_table_length NUM_ODD_EGGS
	assert prob_total == ODD_EGG_WEIGHT_TOTAL, "OddEggProbabilities do not add up to ODD_EGG_WEIGHT_TOTAL"

OddEggSpecies:
	table_width 2
	dw PICHU
	dw CLEFFA
	dw IGGLYBUFF
	dw SMOOCHUM
	dw MAGBY
	dw ELEKID
	dw TYROGUE
	assert_table_length NUM_ODD_EGGS

OddEggMoves:
	dw THUNDERSHOCK, CHARM, DIZZY_PUNCH, NO_MOVE
	dw POUND, CHARM, DIZZY_PUNCH, NO_MOVE
	dw SING, CHARM, DIZZY_PUNCH, NO_MOVE
	dw POUND, LICK, DIZZY_PUNCH, NO_MOVE
	dw EMBER, DIZZY_PUNCH, NO_MOVE, NO_MOVE
	dw QUICK_ATTACK, LEER, DIZZY_PUNCH, NO_MOVE
	dw TACKLE, DIZZY_PUNCH, NO_MOVE, NO_MOVE

OddEggs:
	table_width NICKNAMED_MON_STRUCT_LENGTH

  ; Beta Pichu
	db 0 ; Species, will be filled on load
	db NO_ITEM
	db 0, 0, 0, 0 ; Moves, will be filled on load
	dw 00256 ; OT ID
	bigdt 125 ; Exp
	db 0, 0, 0, 0, 0, 0 ; EVs
	db 0, 0; padding
	db PICHU_BETA_FORM ; form; _GiveOddEgg rolls its shininess
	db %00000011 ; caught ball TODO: change to something fun!
	dn 2, 10, 10, 10 ; DVs
	db 30, 20, 10, 0 ; PP
	db 4 ; Step cycles to hatch
	db 0, 0, 0 ; Pokerus, Caught data
	db 5 ; Level
	db 0, 0 ; Status
	bigdw 0 ; HP
	bigdw 17 ; Max HP
	bigdw 9 ; Atk
	bigdw 7 ; Def
	bigdw 12 ; Spd
	bigdw 9 ; SAtk
	bigdw 9 ; SDef
	db "EGG@@@@@@@@"

  ; Beta Cleffa
	db 0 ; Species, will be filled on load
	db NO_ITEM
	db 0, 0, 0, 0 ; Moves, will be filled on load
	dw 00768 ; OT ID
	bigdt 125 ; Exp
	db 0, 0, 0, 0, 0, 0 ; EVs
	db 0, 0; padding
	db CLEFFA_BETA_FORM ; form; _GiveOddEgg rolls its shininess
	db %00000011 ; caught ball TODO: change to something fun!
	dn 2, 10, 10, 10 ; DVs
	db 35, 20, 10, 0 ; PP
	db 4 ; Step cycles to hatch
	db 0, 0, 0 ; Pokerus, Caught data
	db 5 ; Level
	db 0, 0 ; Status
	bigdw 0 ; HP
	bigdw 20 ; Max HP
	bigdw 7 ; Atk
	bigdw 8 ; Def
	bigdw 7 ; Spd
	bigdw 10 ; SAtk
	bigdw 11 ; SDef
	db "EGG@@@@@@@@"

  ; Beta Igglybuff
	db 0 ; Species, will be filled on load
	db NO_ITEM
	db 0, 0, 0, 0 ; Moves, will be filled on load
	dw 00768 ; OT ID
	bigdt 125 ; Exp
	db 0, 0, 0, 0, 0, 0 ; EVs
	db 0, 0; padding
	db IGGLYBUFF_BETA_FORM ; form; _GiveOddEgg rolls its shininess
	db %00000011 ; caught ball TODO: change to something fun!
	dn 2, 10, 10, 10 ; DVs
	db 15, 20, 10, 0 ; PP
	db 4 ; Step cycles to hatch
	db 0, 0, 0 ; Pokerus, Caught data
	db 5 ; Level
	db 0, 0 ; Status
	bigdw 0 ; HP
	bigdw 24 ; Max HP
	bigdw 8 ; Atk
	bigdw 7 ; Def
	bigdw 7 ; Spd
	bigdw 10 ; SAtk
	bigdw 8 ; SDef
	db "EGG@@@@@@@@"

  ; Beta Smoochum
	db 0 ; Species, will be filled on load
	db NO_ITEM
	db 0, 0, 0, 0 ; Moves, will be filled on load
	dw 00512 ; OT ID
	bigdt 125 ; Exp
	db 0, 0, 0, 0, 0, 0 ; EVs
	db 0, 0; padding
	db SMOOCHUM_BETA_FORM ; form; _GiveOddEgg rolls its shininess
	db %00000011 ; caught ball TODO: change to something fun!
	dn 2, 10, 10, 10 ; DVs
	db 35, 30, 10, 0 ; PP
	db 4 ; Step cycles to hatch
	db 0, 0, 0 ; Pokerus, Caught data
	db 5 ; Level
	db 0, 0 ; Status
	bigdw 0 ; HP
	bigdw 19 ; Max HP
	bigdw 8 ; Atk
	bigdw 7 ; Def
	bigdw 12 ; Spd
	bigdw 14 ; SAtk
	bigdw 12 ; SDef
	db "EGG@@@@@@@@"

  ; Beta Magby
	db 0 ; Species, will be filled on load
	db NO_ITEM
	db 0, 0, 0, 0 ; Moves, will be filled on load
	dw 00512 ; OT ID
	bigdt 125 ; Exp
	db 0, 0, 0, 0, 0, 0 ; EVs
	db 0, 0; padding
	db MAGBY_BETA_FORM ; form; _GiveOddEgg rolls its shininess
	db %00000011 ; caught ball TODO: change to something fun!
	dn 2, 10, 10, 10 ; DVs
	db 25, 10, 0, 0 ; PP
	db 4 ; Step cycles to hatch
	db 0, 0, 0 ; Pokerus, Caught data
	db 5 ; Level
	db 0, 0 ; Status
	bigdw 0 ; HP
	bigdw 19 ; Max HP
	bigdw 12 ; Atk
	bigdw 9 ; Def
	bigdw 14 ; Spd
	bigdw 13 ; SAtk
	bigdw 11 ; SDef
	db "EGG@@@@@@@@"

  ; Beta Elekid
	db 0 ; Species, will be filled on load
	db NO_ITEM
	db 0, 0, 0, 0 ; Moves, will be filled on load
	dw 00512 ; OT ID
	bigdt 125 ; Exp
	db 0, 0, 0, 0, 0, 0 ; EVs
	db 0, 0; padding
	db ELEKID_BETA_FORM ; form; _GiveOddEgg rolls its shininess
	db %00000011 ; caught ball TODO: change to something fun!
	dn 2, 10, 10, 10 ; DVs
	db 30, 30, 10, 0 ; PP
	db 4 ; Step cycles to hatch
	db 0, 0, 0 ; Pokerus, Caught data
	db 5 ; Level
	db 0, 0 ; Status
	bigdw 0 ; HP
	bigdw 19 ; Max HP
	bigdw 11 ; Atk
	bigdw 9 ; Def
	bigdw 15 ; Spd
	bigdw 12 ; SAtk
	bigdw 11 ; SDef
	db "EGG@@@@@@@@"

  ; Beta Tyrogue
	db 0 ; Species, will be filled on load
	db NO_ITEM
	db 0, 0, 0, 0 ; Moves, will be filled on load
	dw 00256 ; OT ID
	bigdt 125 ; Exp
	db 0, 0, 0, 0, 0, 0 ; EVs
	db 0, 0; padding
	db TYROGUE_BETA_FORM ; form; _GiveOddEgg rolls its shininess
	db %00000011 ; caught ball TODO: change to something fun!
	dn 2, 10, 10, 10 ; DVs
	db 35, 10, 0, 0 ; PP
	db 4 ; Step cycles to hatch
	db 0, 0, 0 ; Pokerus, Caught data
	db 5 ; Level
	db 0, 0 ; Status
	bigdw 0 ; HP
	bigdw 18 ; Max HP
	bigdw 8 ; Atk
	bigdw 9 ; Def
	bigdw 9 ; Spd
	bigdw 9 ; SAtk
	bigdw 9 ; SDef
	db "EGG@@@@@@@@"

	assert_table_length NUM_ODD_EGGS
