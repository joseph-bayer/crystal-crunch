; The forms and alternate shinies the Pokédex has recorded, and how the PICS page shows them.
;
; Each non-plain form of a form species has a flag in wDexFormsCaught, numbered by DexFormFlagRows,
; or in wDexFormsCaught2, numbered by DexFormFlagRows2.
; Each species in AltShinyPalettes has a flag in wDexAltShiniesCaught, numbered by its row there. A
; form or alternate shiny shows only once one has been caught. A plain form needs no flag: it shows
; whenever its species has been seen. The record lives in WRAMX bank BANK(wDexForms) and is saved
; to SRAM copies of its own (sDexForms and sDexForms2, sBackupDexForms and sBackupDexForms2).

DEF NUM_UNOWN_FORMS EQU NUM_UNOWN

MACRO dex_form_flags
; species, first form, number of forms
	assert (\2) >= 1 && (\2) + (\3) <= NUM_\1_FORMS, "dex_form_flags \1: forms out of range"
	dw \1
	db \2, \3
	DEF DEX_FORM_FLAGS += \3
ENDM

DexFormFlagRows:
; The order is the save's: never reorder or resize a row. A new form species, or a new form of a
; species that already has a row, gets a new row at the end.
	DEF DEX_FORM_FLAGS = 0
	dex_form_flags CHARMELEON, 1, 1
	dex_form_flags CHARIZARD,  1, 1
	dex_form_flags ARBOK,      1, 1
	dex_form_flags PIKACHU,    1, 3
	dex_form_flags RAICHU,     1, 3
	dex_form_flags NIDORAN_F,  1, 1
	dex_form_flags NIDORINA,   1, 1
	dex_form_flags NIDOQUEEN,  1, 1
	dex_form_flags NIDORAN_M,  1, 1
	dex_form_flags NIDORINO,   1, 1
	dex_form_flags NIDOKING,   1, 1
	dex_form_flags JIGGLYPUFF, 1, 1
	dex_form_flags WIGGLYTUFF, 1, 1
	dex_form_flags ZUBAT,      1, 2
	dex_form_flags GOLBAT,     1, 2
	dex_form_flags PSYDUCK,    1, 1
	dex_form_flags GOLDUCK,    1, 1
	dex_form_flags MACHOP,     1, 1
	dex_form_flags MACHOKE,    1, 1
	dex_form_flags MACHAMP,    1, 1
	dex_form_flags TENTACOOL,  1, 1
	dex_form_flags TENTACRUEL, 1, 1
	dex_form_flags GEODUDE,    1, 1
	dex_form_flags GRAVELER,   1, 1
	dex_form_flags GOLEM,      1, 1
	dex_form_flags SHELLDER,   1, 1
	dex_form_flags CLOYSTER,   1, 1
	dex_form_flags GASTLY,     1, 1
	dex_form_flags HAUNTER,    1, 1
	dex_form_flags GENGAR,     1, 1
	dex_form_flags ELECTRODE,  1, 1
	dex_form_flags KOFFING,    1, 2
	dex_form_flags WEEZING,    1, 2
	dex_form_flags HORSEA,     1, 1
	dex_form_flags SEADRA,     1, 1
	dex_form_flags STARYU,     1, 1
	dex_form_flags STARMIE,    1, 1
	dex_form_flags SCYTHER,    1, 2
	dex_form_flags PINSIR,     1, 2
	dex_form_flags MAGIKARP,   1, 3
	dex_form_flags GYARADOS,   1, 3
	dex_form_flags SNORLAX,    1, 1
	dex_form_flags CROBAT,     1, 2
	dex_form_flags PICHU,      1, 3
	dex_form_flags IGGLYBUFF,  1, 1
	dex_form_flags UNOWN,      1, 25
	dex_form_flags SCIZOR,     1, 2
	dex_form_flags SHUCKLE,    1, 2
	dex_form_flags KINGDRA,    1, 1
	dex_form_flags SMEARGLE,   1, 5
	dex_form_flags AERODACTYL, 1, 1
	dex_form_flags RHYHORN,    1, 1
	dex_form_flags RHYDON,     1, 1
	dex_form_flags KANGASKHAN, 1, 1
	dex_form_flags VENONAT,    1, 1
	dex_form_flags VENOMOTH,   1, 1
	dex_form_flags LAPRAS,     1, 1
	dex_form_flags FARFETCH_D, 1, 1
	dex_form_flags CUBONE,     1, 1
	dex_form_flags MAROWAK,    1, 1
	dex_form_flags EXEGGCUTE,  1, 1
	dex_form_flags EXEGGUTOR,  1, 1
	dex_form_flags DRATINI,    1, 1
	dex_form_flags DRAGONAIR,  1, 1
	dex_form_flags DRAGONITE,  1, 1
	dex_form_flags URSARING,   1, 1
	dex_form_flags TEDDIURSA,  1, 1
	dex_form_flags SUICUNE,    1, 1
	dex_form_flags TOGEPI,     1, 1
	dex_form_flags TOGETIC,    1, 1
	dex_form_flags CLEFFA,     1, 1
	dex_form_flags CLEFAIRY,   1, 1
	dex_form_flags CLEFABLE,   1, 1
	dex_form_flags SMOOCHUM,   1, 1
	dex_form_flags JYNX,       1, 1
	dex_form_flags ELEKID,     1, 1
	dex_form_flags ELECTABUZZ, 1, 1
	dex_form_flags MAGBY,      1, 1
	dex_form_flags MAGMAR,     1, 1
	dex_form_flags TYROGUE,    1, 1
	dex_form_flags HITMONLEE,  1, 1
	dex_form_flags HITMONCHAN, 1, 1
	dex_form_flags HITMONTOP,  1, 1
	dw 0 ; end
	assert DEX_FORM_FLAGS <= DEX_FORM_FLAG_CAPACITY, "DexFormFlagRows needs more than DEX_FORM_FLAG_CAPACITY"
	assert DEX_FORM_FLAG_CAPACITY <= 256, "flag numbers are a byte"

DexFormFlagRows2:
; The second block, flags in wDexFormsCaught2, saved apart from the first so that a save's first
; block loads unchanged. The order is the save's, as for DexFormFlagRows; new rows go here.
	DEF DEX_FORM_FLAGS = 0
	dex_form_flags BULBASAUR,  1, 1
	dex_form_flags IVYSAUR,    1, 1
	dex_form_flags VENUSAUR,   1, 1
	dex_form_flags CHARMANDER, 1, 2
	dex_form_flags CHARMELEON, 2, 1
	dex_form_flags CHARIZARD,  2, 1
	dex_form_flags SQUIRTLE,   1, 1
	dex_form_flags WARTORTLE,  1, 1
	dex_form_flags BLASTOISE,  1, 1
	dex_form_flags CATERPIE,   1, 1
	dex_form_flags METAPOD,    1, 1
	dex_form_flags BUTTERFREE, 1, 1
	dex_form_flags WEEDLE,     1, 1
	dex_form_flags KAKUNA,     1, 1
	dex_form_flags BEEDRILL,   1, 1
	dex_form_flags PIDGEY,     1, 1
	dex_form_flags PIDGEOTTO,  1, 1
	dex_form_flags PIDGEOT,    1, 1
	dex_form_flags RATTATA,    1, 1
	dex_form_flags RATICATE,   1, 1
	dex_form_flags SPEAROW,    1, 1
	dex_form_flags FEAROW,     1, 1
	dex_form_flags EKANS,      1, 2
	dex_form_flags ARBOK,      2, 1
	dex_form_flags SANDSHREW,  1, 1
	dex_form_flags SANDSLASH,  1, 1
	dex_form_flags VULPIX,     1, 1
	dex_form_flags NINETALES,  1, 1
	dex_form_flags ODDISH,     1, 1
	dex_form_flags GLOOM,      1, 1
	dex_form_flags VILEPLUME,  1, 1
	dex_form_flags PARAS,      1, 1
	dex_form_flags PARASECT,   1, 1
	dex_form_flags DIGLETT,    1, 1
	dex_form_flags DUGTRIO,    1, 1
	dex_form_flags MEOWTH,     1, 1
	dex_form_flags PERSIAN,    1, 1
	dex_form_flags MANKEY,     1, 1
	dex_form_flags PRIMEAPE,   1, 1
	dex_form_flags GROWLITHE,  1, 1
	dex_form_flags ARCANINE,   1, 1
	dex_form_flags POLIWAG,    1, 1
	dex_form_flags POLIWHIRL,  1, 1
	dex_form_flags POLIWRATH,  1, 1
	dex_form_flags ABRA,       1, 1
	dex_form_flags KADABRA,    1, 1
	dex_form_flags ALAKAZAM,   1, 1
	dex_form_flags BELLSPROUT, 1, 1
	dex_form_flags WEEPINBELL, 1, 1
	dex_form_flags VICTREEBEL, 1, 1
	dex_form_flags PONYTA,     1, 1
	dex_form_flags RAPIDASH,   1, 1
	dex_form_flags SLOWPOKE,   1, 1
	dex_form_flags SLOWBRO,    1, 1
	dex_form_flags MAGNEMITE,  1, 1
	dex_form_flags MAGNETON,   1, 1
	dex_form_flags DODUO,      1, 1
	dex_form_flags DODRIO,     1, 1
	dex_form_flags SEEL,       1, 1
	dex_form_flags DEWGONG,    1, 1
	dex_form_flags GRIMER,     1, 1
	dex_form_flags MUK,        1, 1
	dex_form_flags ONIX,       1, 1
	dex_form_flags DROWZEE,    1, 1
	dex_form_flags HYPNO,      1, 1
	dex_form_flags KRABBY,     1, 1
	dex_form_flags KINGLER,    1, 1
	dex_form_flags VOLTORB,    1, 2
	dex_form_flags ELECTRODE,  2, 1
	dex_form_flags LICKITUNG,  1, 1
	dex_form_flags CHANSEY,    1, 1
	dex_form_flags TANGELA,    1, 1
	dex_form_flags GOLDEEN,    1, 1
	dex_form_flags SEAKING,    1, 1
	dex_form_flags MR__MIME,   1, 1
	dex_form_flags SCYTHER,    3, 1
	dex_form_flags PINSIR,     3, 1
	dex_form_flags TAUROS,     1, 1
	dex_form_flags DITTO,      1, 1
	dex_form_flags EEVEE,      1, 1
	dex_form_flags VAPOREON,   1, 1
	dex_form_flags JOLTEON,    1, 1
	dex_form_flags FLAREON,    1, 1
	dex_form_flags PORYGON,    1, 1
	dex_form_flags OMANYTE,    1, 1
	dex_form_flags OMASTAR,    1, 1
	dex_form_flags KABUTO,     1, 1
	dex_form_flags KABUTOPS,   1, 1
	dex_form_flags SNORLAX,    2, 1
	dex_form_flags ARTICUNO,   1, 1
	dex_form_flags ZAPDOS,     1, 1
	dex_form_flags MOLTRES,    1, 1
	dex_form_flags MEWTWO,     1, 1
	dex_form_flags MEW,        1, 1
	dex_form_flags BELLOSSOM,  1, 1
	dex_form_flags POLITOED,   1, 1
	dex_form_flags SLOWKING,   1, 1
	dex_form_flags STEELIX,    1, 1
	dex_form_flags SCIZOR,     3, 1
	dex_form_flags BLISSEY,    1, 1
	dex_form_flags ESPEON,     1, 1
	dex_form_flags UMBREON,    1, 1
	dex_form_flags PORYGON2,   1, 1
	dw 0 ; end
	assert DEX_FORM_FLAGS <= DEX_FORM_FLAG_CAPACITY_2, "DexFormFlagRows2 needs more than DEX_FORM_FLAG_CAPACITY_2"
	assert DEX_FORM_FLAG_CAPACITY_2 <= 256, "flag numbers are a byte"

DexFormsLookPlain:
; Forms that keep an evolution line's form number but are drawn as the plain form: recorded, never
; offered on the PICS page. A mask of form numbers per species; ends with 0.
	dw PICHU
	db 1 << PICHU_UNUSED_1_FORM | 1 << PICHU_UNUSED_2_FORM
	dw RAICHU
	db 1 << RAICHU_SURF_FORM | 1 << RAICHU_FLY_FORM
	dw ZUBAT
	db 1 << ZUBAT_UNUSED_FORM
	dw KOFFING
	db 1 << KOFFING_UNUSED_FORM
	dw GYARADOS
	db 1 << GYARADOS_XS_FORM | 1 << GYARADOS_XL_FORM
	dw SHUCKLE
	db 1 << SHUCKLE_SHUCKIE_NEUTRAL_FORM
	dw CHARMANDER
	db 1 << CHARMANDER_UNUSED_FORM
	dw EKANS
	db 1 << EKANS_UNUSED_FORM
	dw VOLTORB
	db 1 << VOLTORB_UNUSED_FORM
	dw 0 ; end

; Recording. Every entry point keeps every register; a = the species ID.

DexRecordEnemyFormCaught::
; the form byte in wEnemyMonForm
	push bc
	push af
	ld a, [wEnemyMonForm]
	ld b, a
	pop af
	jr DexRecordForm

DexRecordTempMonFormCaught::
; the form byte in wTempMonForm
	push bc
	push af
	ld a, [wTempMonForm]
	ld b, a
	pop af
	jr DexRecordForm

DexRecordPartyMonFormCaught::
; the form byte of party mon [wCurPartyMon]
	push bc
	push hl
	push af
	ld a, [wCurPartyMon]
	ld hl, wPartyMon1Form
	call GetPartyLocation
	ld b, [hl]
	pop af
	pop hl
	jr DexRecordForm

DexRecordFormCaught::
; b = the form byte
	push bc
	; fallthrough
DexRecordForm:
; b = the form byte; bc is on the stack
	push af
	push de
	push hl
	call GetPokemonIndexFromID
	ld d, h
	ld e, l
	ldh a, [rSVBK]
	push af
	ld a, BANK(wDexForms)
	ldh [rSVBK], a
	ld a, [wDexFormsHold]
	and a
	call z, .Record
	pop af
	ldh [rSVBK], a
	pop hl
	pop de
	pop af
	pop bc
	ret

.Record:
; de = the species index, b = the form byte
	ld a, b
	and FORM_MASK
	jr z, .alternate
	push bc
	ld c, a
	call DexForms_GetFlag
	pop bc
	call c, DexForms_SetBit
.alternate
	ld a, b
	or ~(SHINY_MASK | ALT_SHINY_MASK)
	inc a ; zero only if both bits were set
	ret nz
	call DexForms_GetAltShinyFlag
	ret nc
	ld hl, wDexAltShiniesCaught
	; fallthrough

DexForms_SetBit:
; Set flag a of the array at hl. Keeps bc and de.
	push bc
	call DexForms_BitAddress
	ld a, [hl]
	or b
	ld [hl], a
	pop bc
	ret

DexForms_TestBit:
; nz if flag a of the array at hl is set. Keeps bc and de.
	push bc
	call DexForms_BitAddress
	ld a, [hl]
	and b
	pop bc
	ret

DexForms_BitAddress:
; in: a = flag, hl = array
; out: hl = its byte, b = its bit as a mask
	ld b, a
	rrca
	rrca
	rrca
	and %00011111
	add l
	ld l, a
	adc h
	sub l
	ld h, a
	ld a, b
	and 7
	ld b, 1
	ret z
.shift
	sla b
	dec a
	jr nz, .shift
	ret

DexForms_GetFlag:
; in: de = species index, c = form number (not 0)
; out: carry, a = the form's flag and hl = its flag array if it has one. Clobbers b.
	ld hl, DexFormFlagRows
	call .search
	ld hl, wDexFormsCaught
	ret c
	ld hl, DexFormFlagRows2
	call .search
	ld hl, wDexFormsCaught2
	ret

.search
; hl = a table of rows
	ld b, 0 ; the flag of this row's first form
.loop
	ld a, [hli]
	cp e
	jr nz, .other
	ld a, [hl]
	cp d
	jr z, .species
.other
	dec hl
	ld a, [hli]
	or [hl]
	ret z ; the end, no carry
	inc hl
	inc hl
	jr .next

.species
	inc hl
	ld a, c
	sub [hl] ; how far past the row's first form
	inc hl
	jr c, .next
	cp [hl]
	jr nc, .next
	add b
	scf
	ret

.next
	ld a, [hli] ; the row's number of forms
	add b
	ld b, a
	jr .loop

DexForms_GetAltShinyFlag:
; in: de = species index
; out: carry and a = its row in AltShinyPalettes if it has an alternate shiny. Clobbers bc and hl.
	ld hl, AltShinyPalettes
	ld c, 0
.loop
	push hl
	ld a, BANK(AltShinyPalettes)
	call GetFarWord
	ld a, h
	or l
	jr z, .none
	ld a, l
	cp e
	jr nz, .next
	ld a, h
	cp d
	jr z, .found
.next
	pop hl
	ld a, l
	add 2 + 2 * COLOR_SIZE
	ld l, a
	adc h
	sub l
	ld h, a
	inc c
	jr .loop

.found
	pop hl
	ld a, c
	scf
	ret

.none
	pop hl
	and a
	ret

DexForms_FormCount:
; in: de = species index
; out: a = how many forms it has (1 if it has no flags). Clobbers bc and hl.
	ld c, 1
	ld hl, DexFormFlagRows
	call .scan
	ld hl, DexFormFlagRows2
	call .scan
	ld a, c
	ret

.scan
; hl = a table of rows; c = the most forms found so far
.loop
	ld a, [hli]
	ld b, a
	ld a, [hli]
	or b
	ret z
	ld a, b
	cp e
	jr nz, .skip
	dec hl
	ld a, [hli]
	cp d
	jr nz, .skip
	ld a, [hli] ; first form
	add [hl] ; + number of forms
	inc hl
	cp c
	jr c, .loop
	ld c, a
	jr .loop

.skip
	inc hl
	inc hl
	jr .loop

DexForms_LooksPlain:
; in: de = species index, c = form number
; out: nz if that form is drawn as the plain form. Clobbers b and hl.
	ld hl, DexFormsLookPlain
.loop
	ld a, [hli]
	ld b, a
	ld a, [hli]
	or b
	ret z ; the end
	ld a, b
	cp e
	jr nz, .next
	dec hl
	ld a, [hli]
	cp d
	jr nz, .next
	ld a, c
	cp 8
	jr nc, .no
	ld b, [hl]
	inc a
.shift
	dec a
	jr z, .test
	srl b
	jr .shift

.test
	bit 0, b
	ret

.no
	xor a
	ret

.next
	inc hl
	jr .loop

; Saving and loading. Called from engine/menus/save.asm and wherever the Pokémon data is reloaded.

SaveDexForms::
	ld a, BANK(sDexFormsMagic)
	ld hl, sDexFormsMagic
	ld de, sDexForms2Magic
	jr _SaveDexForms

SaveBackupDexForms::
	ld a, BANK(sBackupDexFormsMagic)
	ld hl, sBackupDexFormsMagic
	ld de, sBackupDexForms2Magic
_SaveDexForms:
; a = the copies' SRAM bank, hl = the first block's magic, de = the second block's
	assert BANK(sDexForms2Magic) == BANK(sDexFormsMagic) && BANK(sBackupDexForms2Magic) == BANK(sBackupDexFormsMagic)
	assert sDexForms - sDexFormsMagic == 2 && sDexFormsChecksum - sDexForms == wDexFormsEnd - wDexForms
	assert sBackupDexForms - sBackupDexFormsMagic == 2 && sBackupDexFormsChecksum - sBackupDexForms == wDexFormsEnd - wDexForms
	assert sDexForms2 - sDexForms2Magic == 2 && sDexForms2Checksum - sDexForms2 == wDexForms2End - wDexForms2
	assert sBackupDexForms2 - sBackupDexForms2Magic == 2 && sBackupDexForms2Checksum - sBackupDexForms2 == wDexForms2End - wDexForms2
	call OpenSRAM
	ldh a, [rSVBK]
	push af
	ld a, BANK(wDexForms)
	ldh [rSVBK], a
	push de
	ld de, wDexForms
	lb bc, wDexFormsEnd - wDexForms, LOW(DEX_FORMS_SAVE_MAGIC)
	call .Copy
	pop hl
	ld de, wDexForms2
	lb bc, wDexForms2End - wDexForms2, LOW(DEX_FORMS_2_SAVE_MAGIC)
	call .Copy
	pop af
	ldh [rSVBK], a
	jmp CloseSRAM

.Copy:
; hl = the SRAM copy's magic, de = the block, b = its size, c = the low byte of its magic
	ld a, c
	ld [hli], a
	ld a, HIGH(DEX_FORMS_SAVE_MAGIC)
	ld [hli], a
	push bc
	push de
	push hl
	ld h, d
	ld l, e
	pop de
	ld c, b
	ld b, 0
	rst CopyBytes
	pop hl
	pop bc
	push de
	call DexForms_Checksum
	pop hl
	ld a, e
	ld [hli], a
	ld [hl], d
	ret

LoadDexForms::
	ld a, BANK(sDexFormsMagic)
	ld hl, sDexFormsMagic
	ld de, sDexForms2Magic
	jr _LoadDexForms

LoadBackupDexForms::
	ld a, BANK(sBackupDexFormsMagic)
	ld hl, sBackupDexFormsMagic
	ld de, sBackupDexForms2Magic
_LoadDexForms:
; a = the copies' SRAM bank, hl = the first block's magic, de = the second block's. A copy without
; its magic or with a bad checksum (any save from before that block existed) loads as nothing met.
	call OpenSRAM
	ldh a, [rSVBK]
	push af
	ld a, BANK(wDexForms)
	ldh [rSVBK], a
	push de
	ld de, wDexForms
	lb bc, wDexFormsEnd - wDexForms, LOW(DEX_FORMS_SAVE_MAGIC)
	call .Copy
	pop hl
	ld de, wDexForms2
	lb bc, wDexForms2End - wDexForms2, LOW(DEX_FORMS_2_SAVE_MAGIC)
	call .Copy
	xor a
	ld [wDexFormsHold], a
	pop af
	ldh [rSVBK], a
	jmp CloseSRAM

.Copy:
; hl = the SRAM copy's magic, de = the block, b = its size, c = the low byte of its magic
	ld a, [hli]
	cp c
	jr nz, .clear
	ld a, [hli]
	cp HIGH(DEX_FORMS_SAVE_MAGIC)
	jr nz, .clear
	push bc
	push de
	push hl
	call DexForms_Checksum ; hl ends on the checksum
	ld a, [hli]
	cp e
	jr nz, .bad
	ld a, [hl]
	cp d
	jr nz, .bad
	pop hl
	pop de
	pop bc
	ld c, b
	ld b, 0
	rst CopyBytes
	ret

.bad
	pop hl
	pop de
	pop bc
.clear
	ld h, d
	ld l, e
	ld c, b
	ld b, 0
	xor a
	rst ByteFill
	ret

DexForms_Checksum:
; in: hl = a copy of a block, b = its size
; out: de = the sum of its bytes, hl = just past it. Clobbers b.
	ld de, 0
.loop
	ld a, [hli]
	add e
	ld e, a
	adc d
	sub e
	ld d, a
	dec b
	jr nz, .loop
	ret

; GiveEgg adds the egg's mon to the party as if it were met, then takes back the species flags.
; These hold the record off around it.

DexFormsHoldOn::
; Keeps every register.
	push af
	ld a, TRUE
	jr DexFormsSetHold

DexFormsHoldOff::
; Keeps every register.
	push af
	xor a
DexFormsSetHold:
; a = the hold; af is on the stack
	push hl
	ld l, a
	ldh a, [rSVBK]
	ld h, a
	ld a, BANK(wDexFormsHold)
	ldh [rSVBK], a
	ld a, l
	ld [wDexFormsHold], a
	ld a, h
	ldh [rSVBK], a
	pop hl
	pop af
	ret

; The Pokédex.

DexForms_IsViewable:
; in: de = species index, c = form number
; out: nz if the dex may show that form: the plain form, or a caught one that doesn't look plain.
; Clobbers a, b and hl.
	ld a, c
	and a
	jr z, .yes
	call DexForms_LooksPlain
	jr nz, .no
	call DexForms_GetFlag
	jr nc, .no
	ld b, a
	ldh a, [rSVBK]
	push af
	ld a, BANK(wDexForms)
	ldh [rSVBK], a
	ld a, b
	call DexForms_TestBit
	ld b, a ; nz if caught
	pop af
	ldh [rSVBK], a
	ld a, b
	and a
	ret

.yes
	inc a
	ret

.no
	xor a
	ret

DexForms_CheckFlag:
; in: a = flag, hl = array in WRAMX bank BANK(wDexForms)
; out: nz if set. Clobbers b.
	ld b, a
	ldh a, [rSVBK]
	push af
	ld a, BANK(wDexForms)
	ldh [rSVBK], a
	ld a, b
	call DexForms_TestBit
	ld b, a
	pop af
	ldh [rSVBK], a
	ld a, b
	and a
	ret

Pokedex_UpdateAltCaught::
; Set wPokedexAltCaught for species ID a. Keeps every register.
	push af
	call Pokedex_CheckAltCaught
	ld [wPokedexAltCaught], a
	pop af
	ret

Pokedex_CheckAltCaught:
; out: a = TRUE if species ID a has been caught as an alternate shiny, else FALSE. Keeps bc, de and hl.
	push bc
	push de
	push hl
	call GetPokemonIndexFromID
	ld d, h
	ld e, l
	call DexForms_GetAltShinyFlag
	ld b, FALSE
	jr nc, .got
	ld hl, wDexAltShiniesCaught
	call DexForms_CheckFlag
	jr z, .got
	ld b, TRUE
.got
	ld a, b
	pop hl
	pop de
	pop bc
	ret

Pokedex_IconForm:
; out: a = the form byte the evolution chart colors species ID a's icon with: plain, shiny when the
; shiny toggle is on, and its alternate shiny when the toggle is set to that and its alternate has
; been caught. Keeps bc, de and hl.
	push bc
	ld c, a
	ld a, [wPokedexShinyToggle]
	ld b, a
	xor a
	bit POKEDEX_SHINY_F, b
	jr z, .done
	ld a, SHINY_MASK
	bit POKEDEX_ALT_SHINY_F, b
	jr z, .done
	ld a, c
	call Pokedex_CheckAltCaught
	and a
	ld a, SHINY_MASK
	jr z, .done
	ld a, SHINY_MASK | ALT_SHINY_MASK
.done
	pop bc
	ret

LoadDexEvoIconPal::
; Load the OBJ palette numbered for the evolution chart's icon slot [hObjectStructIndex] with species
; [wTempIconSpecies]'s own colors, as Pokedex_IconForm picks them.
; out: a = the palette
	ld a, [wPokedexDisplayForm]
	push af
	ld a, [wTempIconSpecies]
	call Pokedex_IconForm
	ld [wPokedexDisplayForm], a
	ld bc, wPokedexDisplayForm
	ldh a, [hObjectStructIndex]
	ld e, a
	ld a, [wTempIconSpecies]
	farcall LoadMonIconOBPal
	pop af
	ld [wPokedexDisplayForm], a
	farcall ApplyOBPals
	ld a, TRUE
	ldh [hCGBPalUpdate], a
	ldh a, [hObjectStructIndex]
	ret

Pokedex_StepViewForm::
; Move wPokedexViewForm to the next (PAD_RIGHT in a) or previous viewable form of species
; [wCurPartySpecies], wrapping round.
; out: carry if it changed
	ld b, a
	ld a, [wCurPartySpecies]
	call GetPokemonIndexFromID
	ld d, h
	ld e, l
	push bc
	call DexForms_FormCount
	pop bc
	ld c, a ; the number of forms
	ld a, [wPokedexViewForm]
	ld l, a ; where it started
	ld h, a ; the form being tried
.try
	bit B_PAD_RIGHT, b
	ld a, h
	jr z, .previous
	inc a
	cp c
	jr c, .got
	xor a
	jr .got

.previous
	and a
	jr nz, .back
	ld a, c
.back
	dec a
.got
	ld h, a
	cp l
	ret z ; round to where it started: nothing else to show, no carry
	push bc
	push hl
	ld c, a
	call DexForms_IsViewable
	pop hl
	pop bc
	jr z, .try
	ld a, h
	ld [wPokedexViewForm], a
	scf
	ret

Pokedex_PlaceFormLabel::
; "FORM ◀n/m▶" at hl: the form shown is the n-th of the m the dex may show for species
; [wCurPartySpecies]. Nothing when there is only the plain form. The ◀ is a ▶ that
; Pokedex_PicsPageAttrmap flips, as the font has no ◀ of its own.
	push hl
	ld a, [wCurPartySpecies]
	call GetPokemonIndexFromID
	ld d, h
	ld e, l
	call DexForms_FormCount
	ld [wPokedexFormCount], a
	xor a
	ld [wPokedexFormsShown], a
	ld [wPokedexFormPlace], a
	ld c, a
.loop
	push bc
	call DexForms_IsViewable
	pop bc
	jr z, .next
	ld hl, wPokedexFormsShown
	inc [hl]
	ld a, [wPokedexViewForm]
	cp c
	jr nz, .next
	ld a, [hl]
	ld [wPokedexFormPlace], a
.next
	inc c
	ld a, [wPokedexFormCount]
	cp c
	jr nz, .loop
	pop hl
	ld a, [wPokedexFormsShown]
	cp 2
	ret c
	push hl
	ld de, .Form
	rst PlaceString
	pop hl
	ld bc, .FormEnd - .Form - 1
	add hl, bc
	ld de, wPokedexFormPlace
	lb bc, PRINTNUM_LEFTALIGN | 1, 2
	call PrintNum
	ld a, "/"
	ld [hli], a
	ld de, wPokedexFormsShown
	lb bc, PRINTNUM_LEFTALIGN | 1, 2
	call PrintNum
	ld [hl], "▶"
	ret

.Form:
	db "FORM ▶@"
.FormEnd:

Pokedex_PicsCaughtBall::
; nz if the PICS page shows its caught ball for species [wTempSpecies] in wPokedexViewForm and the
; colors in wPokedexDisplayForm: always for a form or an alternate shiny, since only caught ones are
; shown; otherwise when the species has been caught.
	ld a, [wPokedexViewForm]
	and a
	ret nz
	ld a, [wPokedexDisplayForm]
	and ALT_SHINY_MASK
	ret nz
	ld a, [wTempSpecies]
	call GetPokemonIndexFromID
	ld d, h
	ld e, l
	jmp CheckCaughtMonIndex

Pokedex_ShinyGlyph::
; out: a = the glyph for the colors in wPokedexDisplayForm: none, "<DEX_⁂>" or "<ALT_SHINY>"
	ld a, [wPokedexDisplayForm]
	or ~(SHINY_MASK | ALT_SHINY_MASK)
	inc a ; zero only if both bits were set
	ld a, "<ALT_SHINY>"
	ret z
	ld a, [wPokedexDisplayForm]
	and SHINY_MASK
	ld a, " "
	ret z
	ld a, "<DEX_⁂>"
	ret

Pokedex_PlaceShinyGlyph::
; The glyph for the colors the selected species is shown in, at hl. Keeps bc, de and hl.
	call GetPokedexDisplayForm
	call Pokedex_ShinyGlyph
	ld [hl], a
	ret

GetPokedexDisplayForm::
; out: a = [wPokedexDisplayForm] = the form the PICS page shows (plain everywhere else), shiny when
; the Pokédex shiny toggle is on, and an alternate shiny when the toggle is set to that and the
; species' alternate has been caught. Keeps bc, de and hl.
	push bc
	ld a, [wPokedexShinyToggle]
	ld c, a
	ld a, [wPokedexViewForm]
	bit POKEDEX_SHINY_F, c
	jr z, .got_form
	or SHINY_MASK
	bit POKEDEX_ALT_SHINY_F, c
	jr z, .got_form
	ld b, a
	ld a, [wPokedexAltCaught]
	and a
	ld a, b
	jr z, .got_form
	or ALT_SHINY_MASK
.got_form
	ld [wPokedexDisplayForm], a
	pop bc
	ret
