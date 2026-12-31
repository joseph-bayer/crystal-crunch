if DEF(_DEBUG)

; Sweep only the species that have cosmetic forms, every form of each, instead of walking the
; dex. Every mon stored then exercises the form path -- what to reach for when checking whether a
; problem is form-related rather than volume-related.
DEF FILL_PC_FORM_SPECIES_ONLY EQU 0

; Stop after this many mons, whichever mode is running, or 0 for no limit. Useful for keeping a
; sweep inside one box, or one past it, to separate "breaks on forms" from "breaks on a second
; box". The budget lives in a single register, so it cannot exceed a byte -- a full-dex sweep is
; more mons than the boxes hold and has to run uncapped rather than with a cap that would silently
; wrap.
DEF FILL_PC_MAX_MONS EQU 0
assert FILL_PC_MAX_MONS < $100, "the mon budget is kept in one register; use 0 for no limit"

; Unown's 26 letters differ in shape, not color -- Unown has no entry in
; CosmeticFormPalettePointersTable, so every letter reads the same two colors. For reviewing
; palettes they are 25 identical slots, and PlayersHouse2F records that gifting Unown before the
; Ruins of Alph puzzle is done can crash. So the sweep leaves them out. Set this to 1 to get all
; 26 when testing icon *graphics* rather than colors.
DEF FILL_PC_ALL_UNOWN_LETTERS EQU 0

; The span of the dex to sweep, inclusive, when FILL_PC_FORM_SPECIES_ONLY is off.
DEF FILL_PC_FIRST_SPECIES EQU 1
DEF FILL_PC_LAST_SPECIES  EQU NUM_ORIGINAL_POKEMON ; not the new slots
assert FILL_PC_FIRST_SPECIES >= 1, "the sweep range starts at species index 1"
assert FILL_PC_LAST_SPECIES < $100, "the sweep keeps the species index in one byte"

; Give each species every cosmetic form rather than only its default. Ignored when
; FILL_PC_FORM_SPECIES_ONLY is on, since the forms are the whole point of that mode.
DEF FILL_PC_INCLUDE_FORMS EQU 1

FillPCWithEveryForm::
; Put mons into the PC in order, so their icon and follower palettes can be reviewed side by
; side. Reach it with
;   callasm FillPCWithEveryForm
; from a debug script. What it sweeps depends on the switches above.
;
; These go straight into the boxes regardless of how full the party is. The PC holds
; NUM_BOXES * MONS_PER_BOX = 360 mons across MONDB_ENTRIES * 2 = 370 database entries, but the
; allocator rescans the database for every mon and falls back to FlushStorageSystem when it runs
; short, so a large sweep is slow rather than instant.
;
; It calls SendMonIntoBox rather than GivePoke, which would print "was sent to BILL's PC" and
; offer a nickname prompt for every one of them. That also means no gift shiny roll, so the
; sweep is a clean set of normal colors. After it come the species with an alternate shiny, every
; form of each as an ordinary shiny and then its alternate.
	call .Sweep
	jr .AltShinies

.Sweep:
if FILL_PC_MAX_MONS
	ld b, FILL_PC_MAX_MONS ; b is the budget throughout, and survives .StoreOne on the stack
endc
if FILL_PC_FORM_SPECIES_ONLY
	ld hl, .FormCounts
.species_loop
	ld a, [hli]
	ld d, a ; species index; the sweep ends at NUM_ORIGINAL_POKEMON, so the high byte is always zero
	inc hl
	and a
	ret z ; the terminator
	ld a, [hli]
	ld c, a ; c = how many forms this species has

	ld e, 0
.form_loop
	push hl
	push bc
	call .StoreOne
	pop bc
	pop hl
	ret nc ; the storage system is full
if FILL_PC_MAX_MONS
	dec b
	ret z ; the budget is spent
endc

	inc e
	ld a, c
	cp e
	jr nz, .form_loop
	jr .species_loop

else
	ld d, FILL_PC_FIRST_SPECIES
.species_loop
if !FILL_PC_ALL_UNOWN_LETTERS
	ld a, d
	cp LOW(UNOWN) ; PlayersHouse2F records that storing Unown this early can crash
	jr z, .next_species
endc
	call .HasAltShiny
	jr c, .next_species ; it comes after the sweep, with its shinies
	ld e, 0
.form_loop
	call .IsLookAlike
	jr c, .next_form
	push bc
	call .StoreOne
	pop bc
	ret nc ; the storage system is full
if FILL_PC_MAX_MONS
	dec b
	ret z ; the budget is spent
endc

.next_form
	push bc
	ld l, d
	ld h, 0
	call .GetFormCount
	pop bc
	inc e
	cp e
	jr nz, .form_loop

.next_species
	inc d
	ld a, d
	cp FILL_PC_LAST_SPECIES + 1
	jr nz, .species_loop
	ret
endc

.AltShinies:
; After the sweep, every form of each species with an alternate shiny, in its normal colors, as an
; ordinary shiny and as its alternate, side by side.
	ld hl, AltShinyPalettes
.alt_loop
	push hl
	ld a, BANK(AltShinyPalettes)
	call GetFarWord
	ld a, h
	or l
	ld d, l ; species index; the sweep ends at NUM_ORIGINAL_POKEMON, within a byte
	pop hl
	ret z ; the end
	push hl
	ld l, d
	ld h, 0
	call .LookUpFormCount
	ld e, 0
.alt_form_loop
	push af ; the form count
	call .IsLookAlike
	jr c, .alt_next_form
	call .StoreOne
	call .IsShinyLookAlike
	jr c, .alt_next_form
	push de
	ld a, e
	or SHINY_MASK
	ld e, a
	call .StoreOne
	ld a, e
	or ALT_SHINY_MASK
	ld e, a
	call .StoreOne
	pop de
.alt_next_form
	pop af
	inc e
	cp e
	jr nz, .alt_form_loop
	pop hl
	ld bc, 2 + 2 * COLOR_SIZE ; past this row's species and two colors
	add hl, bc
	jr .alt_loop

.HasAltShiny:
; in: d = species index. out: carry if it has an alternate shiny. Preserves bc and de.
	push bc
	ld hl, AltShinyPalettes
.has_alt_loop
	push hl
	ld a, BANK(AltShinyPalettes)
	call GetFarWord
	ld a, h
	or l
	jr z, .no_alt ; the end
	ld a, l
	cp d ; the sweep ends at NUM_ORIGINAL_POKEMON, so the high byte is always zero
	jr z, .has_alt
	pop hl
	ld bc, 2 + 2 * COLOR_SIZE ; past this row's species and two colors
	add hl, bc
	jr .has_alt_loop

.has_alt
	pop hl
	pop bc
	scf
	ret

.no_alt
	pop hl
	pop bc
	ret ; `or l` has cleared carry

.IsShinyLookAlike:
; in: d = species index, e = form. out: carry if this form is shiny (and alternate) in exactly the
; plain form's colors, so only its normal colors are worth a box slot. Preserves bc and de.
	push hl
	ld hl, .ShinyLookAlikeForms
	jr .look_alike_loop

.IsLookAlike:
; in: d = species index, e = form. out: carry if this form looks just like the plain one, so the
; fill leaves it out. Preserves bc and de.
	push hl
	ld hl, .LookAlikeForms
.look_alike_loop
	ld a, [hli]
	and a
	jr z, .not_look_alike ; the end; `and a` has cleared carry
	inc hl ; the sweep ends at NUM_ORIGINAL_POKEMON, so the high byte is always zero
	cp d
	ld a, [hli] ; the form
	jr nz, .look_alike_loop
	cp e
	jr nz, .look_alike_loop
	scf
.not_look_alike
	pop hl
	ret

.LookAlikeForms:
; Forms drawn exactly like the plain one, which only carry a number for an evolution, so the
; boxes aren't spent on duplicates.
	dwb ZUBAT,    ZUBAT_UNUSED_FORM
	dwb KOFFING,  KOFFING_UNUSED_FORM
	dwb PICHU,    PICHU_UNUSED_1_FORM
	dwb PICHU,    PICHU_UNUSED_2_FORM
	dwb RAICHU,   RAICHU_SURF_FORM
	dwb RAICHU,   RAICHU_FLY_FORM
	dwb GYARADOS, GYARADOS_XS_FORM
	dwb GYARADOS, GYARADOS_XL_FORM
	dwb CHARMANDER, CHARMANDER_UNUSED_FORM
	dwb EKANS,    EKANS_UNUSED_FORM
	dwb VOLTORB,  VOLTORB_UNUSED_FORM
	dw 0

.ShinyLookAlikeForms:
; Recolors whose shiny is the plain form's shiny, as is their alternate.
	dwb SCYTHER, SCYTHER_FOREST_GREEN_FORM
	dwb SCYTHER, SCYTHER_TEAL_FORM
	dwb SCIZOR,  SCIZOR_CRIMSON_FORM
	dwb SCIZOR,  SCIZOR_DUSTY_ROSE_FORM
	dw 0

.StoreOne:
; in: d = species index, e = cosmetic form. Returns carry if the mon was stored. Preserves de.
	push de
	ld l, d
	ld h, 0
	call GetPokemonIDFromIndex ; hl = index, out a = the 8-bit handle the box wants
	ld [wCurPartySpecies], a
	ld [wTempEnemyMonSpecies], a
	xor a
	ld [wMonType], a ; PARTYMON, the state GivePoke builds a mon in
	ld [wCurItem], a
	ld a, 5
	ld [wCurPartyLevel], a
	pop de

	push de
	farcall LoadEnemyMon ; SendMonIntoBox builds the box mon out of wEnemyMon
	pop de

; SendMonIntoBox takes the stored form from wEnemyMonForm, so set it here rather than correcting
; it afterwards. Re-running UpdateStorageBoxMonFromTemp to fix the form would erase and reallocate
; the database entry SendMonIntoBox just made. This is also the fix for a gifted Unown's wrong
; letter -- GivePoke stamps wForm after the fact and hits exactly that problem.
	push de
	ld a, e
	ld [wEnemyMonForm], a
	farcall SendMonIntoBox
	pop de
	ret

if !FILL_PC_FORM_SPECIES_ONLY
.GetFormCount:
; in: hl = species index. out: a = how many forms to sweep, at least 1. Preserves de.
if !FILL_PC_INCLUDE_FORMS
	ld a, 1
	ret
endc
	; fallthrough
endc

.LookUpFormCount:
; in: hl = species index. out: a = how many forms it has, at least 1. Preserves de.
; Every other per-form table is indexed by species and says nothing about its own length, so the
; counts live here rather than being derived from one of them.
	push de
	ld de, .FormCounts
.lookup_loop
	ld a, [de]
	inc de
	ld c, a
	ld a, [de]
	inc de
	ld b, a
	or c
	jr z, .no_forms ; the terminator
	ld a, c
	cp l
	jr nz, .next_entry
	ld a, b
	cp h
	jr nz, .next_entry
	ld a, [de]
	pop de
	ret

.next_entry
	inc de ; step over the count
	jr .lookup_loop

.no_forms
	ld a, 1
	pop de
	ret

.FormCounts:
; Magikarp leads because it is the one species LoadEnemyMon has a form branch for -- a DV reroll
; loop that jumps backwards -- so if the sweep is going to die on a form, it dies first. The
; species given Red/Blue forms with the rest of the 151 come last: with them the list is more than
; the boxes hold, so the sweep stops partway through them.
	dwb MAGIKARP,   NUM_MAGIKARP_FORMS   ; 4, running total 4
	dwb PIKACHU,    NUM_PIKACHU_FORMS    ; 4, running total 8
	dwb SCYTHER,    NUM_SCYTHER_FORMS    ; 4, running total 12
	dwb SCIZOR,     NUM_SCIZOR_FORMS     ; 4, running total 16
	dwb PINSIR,     NUM_PINSIR_FORMS     ; 4, running total 20
	dwb SHUCKLE,    NUM_SHUCKLE_FORMS    ; 3, running total 23
	dwb CHARMELEON, NUM_CHARMELEON_FORMS ; 3, running total 26
	dwb CHARIZARD,  NUM_CHARIZARD_FORMS  ; 3, running total 29
	dwb ARBOK,      NUM_ARBOK_FORMS      ; 3, running total 32
	dwb GOLBAT,     NUM_GOLBAT_FORMS     ; 3, running total 35
	dwb MACHOP,     NUM_MACHOP_FORMS     ; 2, running total 37
	dwb MACHOKE,    NUM_MACHOKE_FORMS    ; 2, running total 39
	dwb MACHAMP,    NUM_MACHAMP_FORMS    ; 2, running total 41
	dwb TENTACOOL,  NUM_TENTACOOL_FORMS  ; 2, running total 43
	dwb TENTACRUEL, NUM_TENTACRUEL_FORMS ; 2, running total 45
	dwb ELECTRODE,  NUM_ELECTRODE_FORMS  ; 3, running total 48
	dwb WEEZING,    NUM_WEEZING_FORMS    ; 3, running total 51
	dwb SNORLAX,    NUM_SNORLAX_FORMS    ; 3, running total 54
	dwb CROBAT,     NUM_CROBAT_FORMS     ; 3, running total 57
	dwb IGGLYBUFF,  NUM_IGGLYBUFF_FORMS  ; 2, running total 59
	dwb JIGGLYPUFF, NUM_JIGGLYPUFF_FORMS ; 2, running total 61
	dwb WIGGLYTUFF, NUM_WIGGLYTUFF_FORMS ; 2, running total 63
	dwb NIDORAN_M,  NUM_NIDORAN_M_FORMS  ; 2, running total 65
	dwb NIDORINO,   NUM_NIDORINO_FORMS   ; 2, running total 67
	dwb NIDOKING,   NUM_NIDOKING_FORMS   ; 2, running total 69
	dwb NIDORAN_F,  NUM_NIDORAN_F_FORMS  ; 2, running total 71
	dwb NIDORINA,   NUM_NIDORINA_FORMS   ; 2, running total 73
	dwb NIDOQUEEN,  NUM_NIDOQUEEN_FORMS  ; 2, running total 75
	dwb ZUBAT,      NUM_ZUBAT_FORMS      ; 3, running total 78
	dwb GEODUDE,    NUM_GEODUDE_FORMS    ; 2, running total 80
	dwb GRAVELER,   NUM_GRAVELER_FORMS   ; 2, running total 82
	dwb GOLEM,      NUM_GOLEM_FORMS      ; 2, running total 84
	dwb SHELLDER,   NUM_SHELLDER_FORMS   ; 2, running total 86
	dwb CLOYSTER,   NUM_CLOYSTER_FORMS   ; 2, running total 88
	dwb GASTLY,     NUM_GASTLY_FORMS     ; 2, running total 90
	dwb HAUNTER,    NUM_HAUNTER_FORMS    ; 2, running total 92
	dwb GENGAR,     NUM_GENGAR_FORMS     ; 2, running total 94
	dwb KOFFING,    NUM_KOFFING_FORMS    ; 3, running total 97
	dwb HORSEA,     NUM_HORSEA_FORMS     ; 2, running total 99
	dwb SEADRA,     NUM_SEADRA_FORMS     ; 2, running total 101
	dwb KINGDRA,    NUM_KINGDRA_FORMS    ; 2, running total 103
	dwb PSYDUCK,    NUM_PSYDUCK_FORMS    ; 2, running total 105
	dwb GOLDUCK,    NUM_GOLDUCK_FORMS    ; 2, running total 107
	dwb GYARADOS,   NUM_GYARADOS_FORMS   ; 4, running total 111
	dwb STARYU,     NUM_STARYU_FORMS     ; 2, running total 113
	dwb STARMIE,    NUM_STARMIE_FORMS    ; 2, running total 115
	dwb PICHU,      NUM_PICHU_FORMS      ; 4, running total 119
	dwb RAICHU,     NUM_RAICHU_FORMS     ; 4, running total 123
	dwb SMEARGLE,   NUM_SMEARGLE_FORMS   ; 6, running total 129
	dwb AERODACTYL, NUM_AERODACTYL_FORMS ; 2, running total 131
	dwb RHYHORN,    NUM_RHYHORN_FORMS    ; 2, running total 133
	dwb RHYDON,     NUM_RHYDON_FORMS     ; 2, running total 135
	dwb KANGASKHAN, NUM_KANGASKHAN_FORMS ; 2, running total 137
	dwb VENONAT,    NUM_VENONAT_FORMS    ; 2, running total 139
	dwb VENOMOTH,   NUM_VENOMOTH_FORMS   ; 2, running total 141
	dwb LAPRAS,     NUM_LAPRAS_FORMS     ; 2, running total 143
	dwb FARFETCH_D, NUM_FARFETCH_D_FORMS ; 2, running total 145
	dwb CUBONE,     NUM_CUBONE_FORMS     ; 2, running total 147
	dwb MAROWAK,    NUM_MAROWAK_FORMS    ; 2, running total 149
	dwb EXEGGCUTE,  NUM_EXEGGCUTE_FORMS  ; 2, running total 151
	dwb EXEGGUTOR,  NUM_EXEGGUTOR_FORMS  ; 2, running total 153
	dwb DRATINI,    NUM_DRATINI_FORMS    ; 2, running total 155
	dwb DRAGONAIR,  NUM_DRAGONAIR_FORMS  ; 2, running total 157
	dwb DRAGONITE,  NUM_DRAGONITE_FORMS  ; 2, running total 159
	dwb TOGEPI,     NUM_TOGEPI_FORMS     ; 2, running total 161
	dwb TOGETIC,    NUM_TOGETIC_FORMS    ; 2, running total 163
	dwb CLEFFA,     NUM_CLEFFA_FORMS     ; 2, running total 165
	dwb CLEFAIRY,   NUM_CLEFAIRY_FORMS   ; 2, running total 167
	dwb CLEFABLE,   NUM_CLEFABLE_FORMS   ; 2, running total 169
	dwb SMOOCHUM,   NUM_SMOOCHUM_FORMS   ; 2, running total 171
	dwb JYNX,       NUM_JYNX_FORMS       ; 2, running total 173
	dwb ELEKID,     NUM_ELEKID_FORMS     ; 2, running total 175
	dwb ELECTABUZZ, NUM_ELECTABUZZ_FORMS ; 2, running total 177
	dwb MAGBY,      NUM_MAGBY_FORMS      ; 2, running total 179
	dwb MAGMAR,     NUM_MAGMAR_FORMS     ; 2, running total 181
	dwb TYROGUE,    NUM_TYROGUE_FORMS    ; 2, running total 183
	dwb HITMONLEE,  NUM_HITMONLEE_FORMS  ; 2, running total 185
	dwb HITMONCHAN, NUM_HITMONCHAN_FORMS ; 2, running total 187
	dwb HITMONTOP,  NUM_HITMONTOP_FORMS  ; 2, running total 189
	dwb BULBASAUR,  NUM_BULBASAUR_FORMS  ; 2, running total 191
	dwb IVYSAUR,    NUM_IVYSAUR_FORMS    ; 2, running total 193
	dwb VENUSAUR,   NUM_VENUSAUR_FORMS   ; 2, running total 195
	dwb CHARMANDER, NUM_CHARMANDER_FORMS ; 3, running total 198
	dwb SQUIRTLE,   NUM_SQUIRTLE_FORMS   ; 2, running total 200
	dwb WARTORTLE,  NUM_WARTORTLE_FORMS  ; 2, running total 202
	dwb BLASTOISE,  NUM_BLASTOISE_FORMS  ; 2, running total 204
	dwb CATERPIE,   NUM_CATERPIE_FORMS   ; 2, running total 206
	dwb METAPOD,    NUM_METAPOD_FORMS    ; 2, running total 208
	dwb BUTTERFREE, NUM_BUTTERFREE_FORMS ; 2, running total 210
	dwb WEEDLE,     NUM_WEEDLE_FORMS     ; 2, running total 212
	dwb KAKUNA,     NUM_KAKUNA_FORMS     ; 2, running total 214
	dwb BEEDRILL,   NUM_BEEDRILL_FORMS   ; 2, running total 216
	dwb PIDGEY,     NUM_PIDGEY_FORMS     ; 2, running total 218
	dwb PIDGEOTTO,  NUM_PIDGEOTTO_FORMS  ; 2, running total 220
	dwb PIDGEOT,    NUM_PIDGEOT_FORMS    ; 2, running total 222
	dwb RATTATA,    NUM_RATTATA_FORMS    ; 2, running total 224
	dwb RATICATE,   NUM_RATICATE_FORMS   ; 2, running total 226
	dwb SPEAROW,    NUM_SPEAROW_FORMS    ; 2, running total 228
	dwb FEAROW,     NUM_FEAROW_FORMS     ; 2, running total 230
	dwb EKANS,      NUM_EKANS_FORMS      ; 3, running total 233
	dwb SANDSHREW,  NUM_SANDSHREW_FORMS  ; 2, running total 235
	dwb SANDSLASH,  NUM_SANDSLASH_FORMS  ; 2, running total 237
	dwb VULPIX,     NUM_VULPIX_FORMS     ; 2, running total 239
	dwb NINETALES,  NUM_NINETALES_FORMS  ; 2, running total 241
	dwb ODDISH,     NUM_ODDISH_FORMS     ; 2, running total 243
	dwb GLOOM,      NUM_GLOOM_FORMS      ; 2, running total 245
	dwb VILEPLUME,  NUM_VILEPLUME_FORMS  ; 2, running total 247
	dwb PARAS,      NUM_PARAS_FORMS      ; 2, running total 249
	dwb PARASECT,   NUM_PARASECT_FORMS   ; 2, running total 251
	dwb DIGLETT,    NUM_DIGLETT_FORMS    ; 2, running total 253
	dwb DUGTRIO,    NUM_DUGTRIO_FORMS    ; 2, running total 255
	dwb MEOWTH,     NUM_MEOWTH_FORMS     ; 2, running total 257
	dwb PERSIAN,    NUM_PERSIAN_FORMS    ; 2, running total 259
	dwb MANKEY,     NUM_MANKEY_FORMS     ; 2, running total 261
	dwb PRIMEAPE,   NUM_PRIMEAPE_FORMS   ; 2, running total 263
	dwb GROWLITHE,  NUM_GROWLITHE_FORMS  ; 2, running total 265
	dwb ARCANINE,   NUM_ARCANINE_FORMS   ; 2, running total 267
	dwb POLIWAG,    NUM_POLIWAG_FORMS    ; 2, running total 269
	dwb POLIWHIRL,  NUM_POLIWHIRL_FORMS  ; 2, running total 271
	dwb POLIWRATH,  NUM_POLIWRATH_FORMS  ; 2, running total 273
	dwb ABRA,       NUM_ABRA_FORMS       ; 2, running total 275
	dwb KADABRA,    NUM_KADABRA_FORMS    ; 2, running total 277
	dwb ALAKAZAM,   NUM_ALAKAZAM_FORMS   ; 2, running total 279
	dwb BELLSPROUT, NUM_BELLSPROUT_FORMS ; 2, running total 281
	dwb WEEPINBELL, NUM_WEEPINBELL_FORMS ; 2, running total 283
	dwb VICTREEBEL, NUM_VICTREEBEL_FORMS ; 2, running total 285
	dwb PONYTA,     NUM_PONYTA_FORMS     ; 2, running total 287
	dwb RAPIDASH,   NUM_RAPIDASH_FORMS   ; 2, running total 289
	dwb SLOWPOKE,   NUM_SLOWPOKE_FORMS   ; 2, running total 291
	dwb SLOWBRO,    NUM_SLOWBRO_FORMS    ; 2, running total 293
	dwb MAGNEMITE,  NUM_MAGNEMITE_FORMS  ; 2, running total 295
	dwb MAGNETON,   NUM_MAGNETON_FORMS   ; 2, running total 297
	dwb DODUO,      NUM_DODUO_FORMS      ; 2, running total 299
	dwb DODRIO,     NUM_DODRIO_FORMS     ; 2, running total 301
	dwb SEEL,       NUM_SEEL_FORMS       ; 2, running total 303
	dwb DEWGONG,    NUM_DEWGONG_FORMS    ; 2, running total 305
	dwb GRIMER,     NUM_GRIMER_FORMS     ; 2, running total 307
	dwb MUK,        NUM_MUK_FORMS        ; 2, running total 309
	dwb ONIX,       NUM_ONIX_FORMS       ; 2, running total 311
	dwb DROWZEE,    NUM_DROWZEE_FORMS    ; 2, running total 313
	dwb HYPNO,      NUM_HYPNO_FORMS      ; 2, running total 315
	dwb KRABBY,     NUM_KRABBY_FORMS     ; 2, running total 317
	dwb KINGLER,    NUM_KINGLER_FORMS    ; 2, running total 319
	dwb VOLTORB,    NUM_VOLTORB_FORMS    ; 3, running total 322
	dwb LICKITUNG,  NUM_LICKITUNG_FORMS  ; 2, running total 324
	dwb CHANSEY,    NUM_CHANSEY_FORMS    ; 2, running total 326
	dwb TANGELA,    NUM_TANGELA_FORMS    ; 2, running total 328
	dwb GOLDEEN,    NUM_GOLDEEN_FORMS    ; 2, running total 330
	dwb SEAKING,    NUM_SEAKING_FORMS    ; 2, running total 332
	dwb MR__MIME,   NUM_MR__MIME_FORMS   ; 2, running total 334
	dwb TAUROS,     NUM_TAUROS_FORMS     ; 2, running total 336
	dwb DITTO,      NUM_DITTO_FORMS      ; 2, running total 338
	dwb EEVEE,      NUM_EEVEE_FORMS      ; 2, running total 340
	dwb VAPOREON,   NUM_VAPOREON_FORMS   ; 2, running total 342
	dwb JOLTEON,    NUM_JOLTEON_FORMS    ; 2, running total 344
	dwb FLAREON,    NUM_FLAREON_FORMS    ; 2, running total 346
	dwb PORYGON,    NUM_PORYGON_FORMS    ; 2, running total 348
	dwb OMANYTE,    NUM_OMANYTE_FORMS    ; 2, running total 350
	dwb OMASTAR,    NUM_OMASTAR_FORMS    ; 2, running total 352
	dwb KABUTO,     NUM_KABUTO_FORMS     ; 2, running total 354
	dwb KABUTOPS,   NUM_KABUTOPS_FORMS   ; 2, running total 356
	dwb ARTICUNO,   NUM_ARTICUNO_FORMS   ; 2, running total 358
	dwb ZAPDOS,     NUM_ZAPDOS_FORMS     ; 2, running total 360
	dwb MOLTRES,    NUM_MOLTRES_FORMS    ; 2, running total 362
	dwb MEWTWO,     NUM_MEWTWO_FORMS     ; 2, running total 364
	dwb MEW,        NUM_MEW_FORMS        ; 2, running total 366
	dwb BELLOSSOM,  NUM_BELLOSSOM_FORMS  ; 2, running total 368
	dwb POLITOED,   NUM_POLITOED_FORMS   ; 2, running total 370
	dwb SLOWKING,   NUM_SLOWKING_FORMS   ; 2, running total 372
	dwb STEELIX,    NUM_STEELIX_FORMS    ; 2, running total 374
	dwb BLISSEY,    NUM_BLISSEY_FORMS    ; 2, running total 376
	dwb ESPEON,     NUM_ESPEON_FORMS     ; 2, running total 378
	dwb UMBREON,    NUM_UMBREON_FORMS    ; 2, running total 380
	dwb PORYGON2,   NUM_PORYGON2_FORMS   ; 2, running total 382
if FILL_PC_ALL_UNOWN_LETTERS
	dwb UNOWN,    NUM_UNOWN
endc
	dw 0

GiveDebugBalls::
; 10 of each ball but the Master and Friend Balls, which the radio gives 99 of: to see each ball's
; picture on the stats screen and try changing a Pokémon's ball. A loop, since ten more giveitems
; don't fit the player's room's script bank. Reach it with
;   callasm GiveDebugBalls
	ld bc, FIRST_BALL_ITEM
.ball
	push bc
	ld a, c
	cp LOW(MASTER_BALL)
	jr z, .next
	cp LOW(FRIEND_BALL)
	jr z, .next
	ld h, b
	ld l, c
	call GetItemIDFromIndex
	ld [wCurItem], a
	ld a, 10
	ld [wItemQuantityChange], a
	ld hl, wNumItems
	call ReceiveItem
.next
	pop bc
	inc bc
	ld a, c
	cp LOW(FIRST_BALL_ITEM + NUM_BALL_ITEM_POCKET)
	jr nz, .ball
	ret

GiveDebugDolls::
; Unlock the Pokemon dolls whose species have cosmetic forms, so the doll objects in the player's
; room can be used to see what form a SPRITE_POKEMON map object actually draws. Reach it with
;   callasm GiveDebugDolls
; then place one from the PC's Decoration menu -- it resolves through SPRITE_DOLL_1 / SPRITE_DOLL_2
; into the SpriteMons entry for that species.
;
; The test: make a Pikachu with a cosmetic form your follower, then look at the Pikachu doll. The
; map object path leaves wForm alone, so if the doll comes out surfing or flying rather than plain,
; the follower's form byte leaked into it.
	ld hl, .Flags
.loop
	ld a, [hli]
	cp -1
	ret z
	ld c, a
	push hl
	farcall SetSpecificDecorationFlag
	pop hl
	jr .loop

.Flags:
	db DECOFLAG_PIKACHU_DOLL      ; four forms, and the plain icon is unmistakable
	db DECOFLAG_SURF_PIKACHU_DOLL ; its own sprite, not a SpriteMons entry -- the control
	db DECOFLAG_MAGIKARP_DOLL     ; three size forms
	db DECOFLAG_UNOWN_DOLL        ; 26 letters, so any leak is obvious
	db -1

DebugEmptyParty::
; Empty the party so a debug script can givepoke a fresh one into slots 1 onward. The follower
; points at slot 1, so whatever lands there walks behind the player.
	xor a
	ld [wPartyCount], a
	dec a
	ld [wPartySpecies], a ; the list's terminator
	ld a, 1
	ld [wFollowerPartySlot], a
	ret

endc
