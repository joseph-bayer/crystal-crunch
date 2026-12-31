; Master table for Pokemon bitmask pointers
; Each entry corresponds to a Pokemon species (indexed by species ID)
; Entries for Pokemon with cosmetic forms point to their form-specific pointer tables
; Entries for Pokemon without cosmetic forms are null (0)
	dw 0					; EGG
	dw 0					; NULL
	dw 0					; NULL
	dw 0					; NULL
CosmeticFormBitmaskPointersTable:
	table_width 2
	dw BulbasaurBitmasksPointers		; BULBASAUR (01) - has cosmetic forms
	dw IvysaurBitmasksPointers		; IVYSAUR (02) - has cosmetic forms
	dw VenusaurBitmasksPointers		; VENUSAUR (03) - has cosmetic forms
	dw CharmanderBitmasksPointers		; CHARMANDER (04) - has cosmetic forms
	dw CharmeleonBitmasksPointers		; CHARMELEON (05) - has cosmetic forms
	dw CharizardBitmasksPointers		; CHARIZARD (06) - has cosmetic forms
	dw SquirtleBitmasksPointers		; SQUIRTLE (07) - has cosmetic forms
	dw WartortleBitmasksPointers		; WARTORTLE (08) - has cosmetic forms
	dw BlastoiseBitmasksPointers		; BLASTOISE (09) - has cosmetic forms
	dw CaterpieBitmasksPointers		; CATERPIE (0a) - has cosmetic forms
	dw MetapodBitmasksPointers		; METAPOD (0b) - has cosmetic forms
	dw ButterfreeBitmasksPointers		; BUTTERFREE (0c) - has cosmetic forms
	dw WeedleBitmasksPointers		; WEEDLE (0d) - has cosmetic forms
	dw KakunaBitmasksPointers		; KAKUNA (0e) - has cosmetic forms
	dw BeedrillBitmasksPointers		; BEEDRILL (0f) - has cosmetic forms
	dw PidgeyBitmasksPointers		; PIDGEY (10) - has cosmetic forms
	dw PidgeottoBitmasksPointers		; PIDGEOTTO (11) - has cosmetic forms
	dw PidgeotBitmasksPointers		; PIDGEOT (12) - has cosmetic forms
	dw RattataBitmasksPointers		; RATTATA (13) - has cosmetic forms
	dw RaticateBitmasksPointers		; RATICATE (14) - has cosmetic forms
	dw SpearowBitmasksPointers		; SPEAROW (15) - has cosmetic forms
	dw FearowBitmasksPointers		; FEAROW (16) - has cosmetic forms
	dw EkansBitmasksPointers		; EKANS (17) - has cosmetic forms
	dw ArbokBitmasksPointers		; ARBOK (18) - has cosmetic forms
	dw PikachuBitmasksPointers		; PIKACHU (19) - has cosmetic forms
	dw RaichuBitmasksPointers		; RAICHU (1a) - has cosmetic forms
	dw SandshrewBitmasksPointers		; SANDSHREW (1b) - has cosmetic forms
	dw SandslashBitmasksPointers		; SANDSLASH (1c) - has cosmetic forms
	dw NidoranFBitmasksPointers		; NIDORAN_F (1d) - has cosmetic forms
	dw NidorinaBitmasksPointers		; NIDORINA (1e) - has cosmetic forms
	dw NidoqueenBitmasksPointers		; NIDOQUEEN (1f) - has cosmetic forms
	dw NidoranMBitmasksPointers		; NIDORAN_M (20) - has cosmetic forms
	dw NidorinoBitmasksPointers		; NIDORINO (21) - has cosmetic forms
	dw NidokingBitmasksPointers		; NIDOKING (22) - has cosmetic forms
	dw ClefairyBitmasksPointers					; CLEFAIRY (23) - has cosmetic forms
	dw ClefableBitmasksPointers					; CLEFABLE (24) - has cosmetic forms
	dw VulpixBitmasksPointers		; VULPIX (25) - has cosmetic forms
	dw NinetalesBitmasksPointers		; NINETALES (26) - has cosmetic forms
	dw JigglypuffBitmasksPointers		; JIGGLYPUFF (27) - has cosmetic forms
	dw WigglytuffBitmasksPointers		; WIGGLYTUFF (28) - has cosmetic forms
	dw ZubatBitmasksPointers		; ZUBAT (29) - has cosmetic forms
	dw GolbatBitmasksPointers		; GOLBAT (2a) - has cosmetic forms
	dw OddishBitmasksPointers		; ODDISH (2b) - has cosmetic forms
	dw GloomBitmasksPointers		; GLOOM (2c) - has cosmetic forms
	dw VileplumeBitmasksPointers		; VILEPLUME (2d) - has cosmetic forms
	dw ParasBitmasksPointers		; PARAS (2e) - has cosmetic forms
	dw ParasectBitmasksPointers		; PARASECT (2f) - has cosmetic forms
	dw VenonatBitmasksPointers	; VENONAT (30) - has cosmetic forms
	dw VenomothBitmasksPointers	; VENOMOTH (31) - has cosmetic forms
	dw DiglettBitmasksPointers		; DIGLETT (32) - has cosmetic forms
	dw DugtrioBitmasksPointers		; DUGTRIO (33) - has cosmetic forms
	dw MeowthBitmasksPointers		; MEOWTH (34) - has cosmetic forms
	dw PersianBitmasksPointers		; PERSIAN (35) - has cosmetic forms
	dw PsyduckBitmasksPointers		; PSYDUCK (36) - has cosmetic forms
	dw GolduckBitmasksPointers		; GOLDUCK (37) - has cosmetic forms
	dw MankeyBitmasksPointers		; MANKEY (38) - has cosmetic forms
	dw PrimeapeBitmasksPointers		; PRIMEAPE (39) - has cosmetic forms
	dw GrowlitheBitmasksPointers		; GROWLITHE (3a) - has cosmetic forms
	dw ArcanineBitmasksPointers		; ARCANINE (3b) - has cosmetic forms
	dw PoliwagBitmasksPointers		; POLIWAG (3c) - has cosmetic forms
	dw PoliwhirlBitmasksPointers		; POLIWHIRL (3d) - has cosmetic forms
	dw PoliwrathBitmasksPointers		; POLIWRATH (3e) - has cosmetic forms
	dw AbraBitmasksPointers		; ABRA (3f) - has cosmetic forms
	dw KadabraBitmasksPointers		; KADABRA (40) - has cosmetic forms
	dw AlakazamBitmasksPointers		; ALAKAZAM (41) - has cosmetic forms
	dw MachopBitmasksPointers		; MACHOP (42) - has cosmetic forms
	dw MachokeBitmasksPointers		; MACHOKE (43) - has cosmetic forms
	dw MachampBitmasksPointers		; MACHAMP (44) - has cosmetic forms
	dw BellsproutBitmasksPointers		; BELLSPROUT (45) - has cosmetic forms
	dw WeepinbellBitmasksPointers		; WEEPINBELL (46) - has cosmetic forms
	dw VictreebelBitmasksPointers		; VICTREEBEL (47) - has cosmetic forms
	dw TentacoolBitmasksPointers		; TENTACOOL (48) - has cosmetic forms
	dw TentacruelBitmasksPointers		; TENTACRUEL (49) - has cosmetic forms
	dw GeodudeBitmasksPointers		; GEODUDE (4a) - has cosmetic forms
	dw GravelerBitmasksPointers		; GRAVELER (4b) - has cosmetic forms
	dw GolemBitmasksPointers		; GOLEM (4c) - has cosmetic forms
	dw PonytaBitmasksPointers		; PONYTA (4d) - has cosmetic forms
	dw RapidashBitmasksPointers		; RAPIDASH (4e) - has cosmetic forms
	dw SlowpokeBitmasksPointers		; SLOWPOKE (4f) - has cosmetic forms
	dw SlowbroBitmasksPointers		; SLOWBRO (50) - has cosmetic forms
	dw MagnemiteBitmasksPointers		; MAGNEMITE (51) - has cosmetic forms
	dw MagnetonBitmasksPointers		; MAGNETON (52) - has cosmetic forms
	dw FarfetchDBitmasksPointers	; FARFETCHD (53) - has cosmetic forms
	dw DoduoBitmasksPointers		; DODUO (54) - has cosmetic forms
	dw DodrioBitmasksPointers		; DODRIO (55) - has cosmetic forms
	dw SeelBitmasksPointers		; SEEL (56) - has cosmetic forms
	dw DewgongBitmasksPointers		; DEWGONG (57) - has cosmetic forms
	dw GrimerBitmasksPointers		; GRIMER (58) - has cosmetic forms
	dw MukBitmasksPointers		; MUK (59) - has cosmetic forms
	dw ShellderBitmasksPointers		; SHELLDER (5a) - has cosmetic forms
	dw CloysterBitmasksPointers		; CLOYSTER (5b) - has cosmetic forms
	dw GastlyBitmasksPointers		; GASTLY (5c) - has cosmetic forms
	dw HaunterBitmasksPointers		; HAUNTER (5d) - has cosmetic forms
	dw GengarBitmasksPointers		; GENGAR (5e) - has cosmetic forms
	dw OnixBitmasksPointers		; ONIX (5f) - has cosmetic forms
	dw DrowzeeBitmasksPointers		; DROWZEE (60) - has cosmetic forms
	dw HypnoBitmasksPointers		; HYPNO (61) - has cosmetic forms
	dw KrabbyBitmasksPointers		; KRABBY (62) - has cosmetic forms
	dw KinglerBitmasksPointers		; KINGLER (63) - has cosmetic forms
	dw VoltorbBitmasksPointers		; VOLTORB (64) - has cosmetic forms
	dw ElectrodeBitmasksPointers		; ELECTRODE (65) - has cosmetic forms
	dw ExeggcuteBitmasksPointers	; EXEGGCUTE (66) - has cosmetic forms
	dw ExeggutorBitmasksPointers	; EXEGGUTOR (67) - has cosmetic forms
	dw CuboneBitmasksPointers	; CUBONE (68) - has cosmetic forms
	dw MarowakBitmasksPointers	; MAROWAK (69) - has cosmetic forms
	dw HitmonleeBitmasksPointers					; HITMONLEE (6a) - has cosmetic forms
	dw HitmonchanBitmasksPointers					; HITMONCHAN (6b) - has cosmetic forms
	dw LickitungBitmasksPointers		; LICKITUNG (6c) - has cosmetic forms
	dw KoffingBitmasksPointers		; KOFFING (6d) - has cosmetic forms
	dw WeezingBitmasksPointers		; WEEZING (6e) - has cosmetic forms
	dw RhyhornBitmasksPointers	; RHYHORN (6f) - has cosmetic forms
	dw RhydonBitmasksPointers	; RHYDON (70) - has cosmetic forms
	dw ChanseyBitmasksPointers		; CHANSEY (71) - has cosmetic forms
	dw TangelaBitmasksPointers		; TANGELA (72) - has cosmetic forms
	dw KangaskhanBitmasksPointers	; KANGASKHAN (73) - has cosmetic forms
	dw HorseaBitmasksPointers		; HORSEA (74) - has cosmetic forms
	dw SeadraBitmasksPointers		; SEADRA (75) - has cosmetic forms
	dw GoldeenBitmasksPointers		; GOLDEEN (76) - has cosmetic forms
	dw SeakingBitmasksPointers		; SEAKING (77) - has cosmetic forms
	dw StaryuBitmasksPointers		; STARYU (78) - has cosmetic forms
	dw StarmieBitmasksPointers		; STARMIE (79) - has cosmetic forms
	dw MrMimeBitmasksPointers		; MR__MIME (7a) - has cosmetic forms
	dw ScytherBitmasksPointers		; SCYTHER (7b) - has cosmetic forms
	dw JynxBitmasksPointers					; JYNX (7c) - has cosmetic forms
	dw ElectabuzzBitmasksPointers					; ELECTABUZZ (7d) - has cosmetic forms
	dw MagmarBitmasksPointers					; MAGMAR (7e) - has cosmetic forms
	dw PinsirBitmasksPointers		; PINSIR (7f) - has cosmetic forms
	dw TaurosBitmasksPointers		; TAUROS (80) - has cosmetic forms
	dw MagikarpBitmasksPointers		; MAGIKARP (81) - no cosmetic forms
	dw GyaradosBitmasksPointers		; GYARADOS (82) - has cosmetic forms
	dw LaprasBitmasksPointers	; LAPRAS (83) - has cosmetic forms
	dw DittoBitmasksPointers		; DITTO (84) - has cosmetic forms
	dw EeveeBitmasksPointers		; EEVEE (85) - has cosmetic forms
	dw VaporeonBitmasksPointers		; VAPOREON (86) - has cosmetic forms
	dw JolteonBitmasksPointers		; JOLTEON (87) - has cosmetic forms
	dw FlareonBitmasksPointers		; FLAREON (88) - has cosmetic forms
	dw PorygonBitmasksPointers		; PORYGON (89) - has cosmetic forms
	dw OmanyteBitmasksPointers		; OMANYTE (8a) - has cosmetic forms
	dw OmastarBitmasksPointers		; OMASTAR (8b) - has cosmetic forms
	dw KabutoBitmasksPointers		; KABUTO (8c) - has cosmetic forms
	dw KabutopsBitmasksPointers		; KABUTOPS (8d) - has cosmetic forms
	dw AerodactylBitmasksPointers		; AERODACTYL (8e) - has cosmetic forms
	dw SnorlaxBitmasksPointers		; SNORLAX (8f) - has cosmetic forms
	dw ArticunoBitmasksPointers		; ARTICUNO (90) - has cosmetic forms
	dw ZapdosBitmasksPointers		; ZAPDOS (91) - has cosmetic forms
	dw MoltresBitmasksPointers		; MOLTRES (92) - has cosmetic forms
	dw DratiniBitmasksPointers	; DRATINI (93) - has cosmetic forms
	dw DragonairBitmasksPointers	; DRAGONAIR (94) - has cosmetic forms
	dw DragoniteBitmasksPointers	; DRAGONITE (95) - has cosmetic forms
	dw MewtwoBitmasksPointers		; MEWTWO (96) - has cosmetic forms
	dw MewBitmasksPointers		; MEW (97) - has cosmetic forms
	dw 0					; CHIKORITA (98) - no cosmetic forms
	dw 0					; BAYLEEF (99) - no cosmetic forms
	dw 0					; MEGANIUM (9a) - no cosmetic forms
	dw 0					; CYNDAQUIL (9b) - no cosmetic forms
	dw 0					; QUILAVA (9c) - no cosmetic forms
	dw 0					; TYPHLOSION (9d) - no cosmetic forms
	dw 0					; TOTODILE (9e) - no cosmetic forms
	dw 0					; CROCONAW (9f) - no cosmetic forms
	dw 0					; FERALIGATR (a0) - no cosmetic forms
	dw 0					; SENTRET (a1) - no cosmetic forms
	dw 0					; FURRET (a2) - no cosmetic forms
	dw 0					; HOOTHOOT (a3) - no cosmetic forms
	dw 0					; NOCTOWL (a4) - no cosmetic forms
	dw 0					; LEDYBA (a5) - no cosmetic forms
	dw 0					; LEDIAN (a6) - no cosmetic forms
	dw 0					; SPINARAK (a7) - no cosmetic forms
	dw 0					; ARIADOS (a8) - no cosmetic forms
	dw CrobatBitmasksPointers		; CROBAT (a9) - has cosmetic forms
	dw 0					; CHINCHOU (aa) - no cosmetic forms
	dw 0					; LANTURN (ab) - no cosmetic forms
	dw PichuBitmasksPointers		; PICHU (ac) - has cosmetic forms
	dw CleffaBitmasksPointers					; CLEFFA (ad) - has cosmetic forms
	dw IgglybuffBitmasksPointers		; IGGLYBUFF (ae) - has cosmetic forms
	dw TogepiBitmasksPointers		; TOGEPI (af) - has cosmetic forms
	dw TogeticBitmasksPointers		; TOGETIC (b0) - has cosmetic forms
	dw 0					; NATU (b1) - no cosmetic forms
	dw 0					; XATU (b2) - no cosmetic forms
	dw 0					; MAREEP (b3) - no cosmetic forms
	dw 0					; FLAAFFY (b4) - no cosmetic forms
	dw 0					; AMPHAROS (b5) - no cosmetic forms
	dw BellossomBitmasksPointers		; BELLOSSOM (b6) - has cosmetic forms
	dw 0					; MARILL (b7) - no cosmetic forms
	dw 0					; AZUMARILL (b8) - no cosmetic forms
	dw 0					; SUDOWOODO (b9) - no cosmetic forms
	dw PolitoedBitmasksPointers		; POLITOED (ba) - has cosmetic forms
	dw 0					; HOPPIP (bb) - no cosmetic forms
	dw 0					; SKIPLOOM (bc) - no cosmetic forms
	dw 0					; JUMPLUFF (bd) - no cosmetic forms
	dw 0					; AIPOM (be) - no cosmetic forms
	dw 0					; SUNKERN (bf) - no cosmetic forms
	dw 0					; SUNFLORA (c0) - no cosmetic forms
	dw 0					; YANMA (c1) - no cosmetic forms
	dw 0					; WOOPER (c2) - no cosmetic forms
	dw 0					; QUAGSIRE (c3) - no cosmetic forms
	dw EspeonBitmasksPointers		; ESPEON (c4) - has cosmetic forms
	dw UmbreonBitmasksPointers		; UMBREON (c5) - has cosmetic forms
	dw 0					; MURKROW (c6) - no cosmetic forms
	dw SlowkingBitmasksPointers		; SLOWKING (c7) - has cosmetic forms
	dw 0					; MISDREAVUS (c8) - no cosmetic forms
	dw UnownBitmasksPointers		; UNOWN (c9) - has cosmetic forms
	dw 0					; WOBBUFFET (ca) - no cosmetic forms
	dw 0					; GIRAFARIG (cb) - no cosmetic forms
	dw 0					; PINECO (cc) - no cosmetic forms
	dw 0					; FORRETRESS (cd) - no cosmetic forms
	dw 0					; DUNSPARCE (ce) - no cosmetic forms
	dw 0					; GLIGAR (cf) - no cosmetic forms
	dw SteelixBitmasksPointers		; STEELIX (d0) - has cosmetic forms
	dw 0					; SNUBBULL (d1) - no cosmetic forms
	dw 0					; GRANBULL (d2) - no cosmetic forms
	dw 0					; QWILFISH (d3) - no cosmetic forms
	dw ScizorBitmasksPointers		; SCIZOR (d4) - has cosmetic forms
	dw ShuckleBitmasksPointers		; SHUCKLE (d5) - has cosmetic forms
	dw 0					; HERACROSS (d6) - no cosmetic forms
	dw 0					; SNEASEL (d7) - no cosmetic forms
	dw TeddiursaBitmasksPointers	; TEDDIURSA (d8) - has cosmetic forms
	dw UrsaringBitmasksPointers	; URSARING (d9) - has cosmetic forms
	dw 0					; SLUGMA (da) - no cosmetic forms
	dw 0					; MAGCARGO (db) - no cosmetic forms
	dw 0					; SWINUB (dc) - no cosmetic forms
	dw 0					; PILOSWINE (dd) - no cosmetic forms
	dw 0					; CORSOLA (de) - no cosmetic forms
	dw 0					; REMORAID (df) - no cosmetic forms
	dw 0					; OCTILLERY (e0) - no cosmetic forms
	dw 0					; DELIBIRD (e1) - no cosmetic forms
	dw 0					; MANTINE (e2) - no cosmetic forms
	dw 0					; SKARMORY (e3) - no cosmetic forms
	dw 0					; HOUNDOUR (e4) - no cosmetic forms
	dw 0					; HOUNDOOM (e5) - no cosmetic forms
	dw KingdraBitmasksPointers		; KINGDRA (e6) - has cosmetic forms
	dw 0					; PHANPY (e7) - no cosmetic forms
	dw 0					; DONPHAN (e8) - no cosmetic forms
	dw Porygon2BitmasksPointers		; PORYGON2 (e9) - has cosmetic forms
	dw 0					; STANTLER (ea) - no cosmetic forms
	dw 0					; SMEARGLE (eb) - no cosmetic forms
	dw TyrogueBitmasksPointers					; TYROGUE (ec) - has cosmetic forms
	dw HitmontopBitmasksPointers					; HITMONTOP (ed) - has cosmetic forms
	dw SmoochumBitmasksPointers					; SMOOCHUM (ee) - has cosmetic forms
	dw ElekidBitmasksPointers					; ELEKID (ef) - has cosmetic forms
	dw MagbyBitmasksPointers					; MAGBY (f0) - has cosmetic forms
	dw 0					; MILTANK (f1) - no cosmetic forms
	dw BlisseyBitmasksPointers		; BLISSEY (f2) - has cosmetic forms
	dw 0					; RAIKOU (f3) - no cosmetic forms
	dw 0					; ENTEI (f4) - no cosmetic forms
	dw SuicuneBitmasksPointers		; SUICUNE (f5) - has cosmetic forms
	dw 0					; LARVITAR (f6) - no cosmetic forms
	dw 0					; PUPITAR (f7) - no cosmetic forms
	dw 0					; TYRANITAR (f8) - no cosmetic forms
	dw 0					; LUGIA (f9) - no cosmetic forms
	dw 0					; HO_OH (fa) - no cosmetic forms
	dw 0					; CELEBI (fb) - no cosmetic forms
	dw 0					; NEW_MON_1 (fc)
	dw 0					; NEW_MON_2 (fd)
	dw 0					; NEW_MON_3 (fe)
	dw 0					; NEW_MON_4 (ff)
	dw 0					; NEW_MON_5 (100)
	assert_table_length NUM_POKEMON

PikachuBitmasksPointers:
	table_width 2
	dw PikachuPlainBitmask
	dw PikachuSurfBitmask
	dw PikachuFlyBitmask
	dw PikachuRBBitmask
	assert_table_length NUM_PIKACHU_FORMS

CharmeleonBitmasksPointers:
	table_width 2
	dw CharmeleonPlainBitmask
	dw CharmeleonRocketBitmask
	dw CharmeleonRBBitmask
	assert_table_length NUM_CHARMELEON_FORMS

CharizardBitmasksPointers:
	table_width 2
	dw CharizardPlainBitmask
	dw CharizardRocketBitmask
	dw CharizardRBBitmask
	assert_table_length NUM_CHARIZARD_FORMS

WeezingBitmasksPointers:
	table_width 2
	dw WeezingPlainBitmask
	dw WeezingRocketBitmask
	dw WeezingRBBitmask
	assert_table_length NUM_WEEZING_FORMS

CrobatBitmasksPointers:
	table_width 2
	dw CrobatPlainBitmask
	dw CrobatRocketBitmask
	dw CrobatBetaBitmask
	assert_table_length NUM_CROBAT_FORMS

ElectrodeBitmasksPointers:
	table_width 2
	dw ElectrodePlainBitmask
	dw ElectrodeRocketBitmask
	dw ElectrodeRBBitmask
	assert_table_length NUM_ELECTRODE_FORMS

ArbokBitmasksPointers:
	table_width 2
	dw ArbokPlainBitmask
	dw ArbokRocketBitmask
	dw ArbokRBBitmask
	assert_table_length NUM_ARBOK_FORMS

GolbatBitmasksPointers:
	table_width 2
	dw GolbatPlainBitmask
	dw GolbatRocketBitmask
	dw GolbatRBBitmask
	assert_table_length NUM_GOLBAT_FORMS

SnorlaxBitmasksPointers:
	table_width 2
	dw SnorlaxPlainBitmask
	dw SnorlaxApricornBitmask
	dw SnorlaxRBBitmask
	assert_table_length NUM_SNORLAX_FORMS

ShuckleBitmasksPointers:
	table_width 2
	dw ShucklePlainBitmasks
	dw ShuckleShuckieNeutralBitmasks
	dw ShuckleShuckieHappyBitmasks
	assert_table_length NUM_SHUCKLE_FORMS

UnownBitmasksPointers:
	table_width 2
	dw UnownABitmasks
	dw UnownBBitmasks
	dw UnownCBitmasks
	dw UnownDBitmasks
	dw UnownEBitmasks
	dw UnownFBitmasks
	dw UnownGBitmasks
	dw UnownHBitmasks
	dw UnownIBitmasks
	dw UnownJBitmasks
	dw UnownKBitmasks
	dw UnownLBitmasks
	dw UnownMBitmasks
	dw UnownNBitmasks
	dw UnownOBitmasks
	dw UnownPBitmasks
	dw UnownQBitmasks
	dw UnownRBitmasks
	dw UnownSBitmasks
	dw UnownTBitmasks
	dw UnownUBitmasks
	dw UnownVBitmasks
	dw UnownWBitmasks
	dw UnownXBitmasks
	dw UnownYBitmasks
	dw UnownZBitmasks
	assert_table_length NUM_UNOWN

MagikarpBitmasksPointers:
	table_width 2
	dw MagikarpPlainBitmasks
	dw MagikarpXSBitmasks
	dw MagikarpXLBitmasks
	dw MagikarpRBBitmasks
	assert_table_length NUM_MAGIKARP_FORMS

MachopBitmasksPointers:
	table_width 2
	dw MachopPlainBitmask
	dw MachopRBBitmask
	assert_table_length NUM_MACHOP_FORMS

MachokeBitmasksPointers:
	table_width 2
	dw MachokePlainBitmask
	dw MachokeRBBitmask
	assert_table_length NUM_MACHOKE_FORMS

MachampBitmasksPointers:
	table_width 2
	dw MachampPlainBitmask
	dw MachampRBBitmask
	assert_table_length NUM_MACHAMP_FORMS

TentacoolBitmasksPointers:
	table_width 2
	dw TentacoolPlainBitmask
	dw TentacoolRBBitmask
	assert_table_length NUM_TENTACOOL_FORMS

TentacruelBitmasksPointers:
	table_width 2
	dw TentacruelPlainBitmask
	dw TentacruelRBBitmask
	assert_table_length NUM_TENTACRUEL_FORMS

IgglybuffBitmasksPointers:
	table_width 2
	dw IgglybuffPlainBitmask
	dw IgglybuffBetaBitmask
	assert_table_length NUM_IGGLYBUFF_FORMS

JigglypuffBitmasksPointers:
	table_width 2
	dw JigglypuffPlainBitmask
	dw JigglypuffRBBitmask
	assert_table_length NUM_JIGGLYPUFF_FORMS

WigglytuffBitmasksPointers:
	table_width 2
	dw WigglytuffPlainBitmask
	dw WigglytuffRBBitmask
	assert_table_length NUM_WIGGLYTUFF_FORMS

NidoranMBitmasksPointers:
	table_width 2
	dw NidoranMPlainBitmask
	dw NidoranMRBBitmask
	assert_table_length NUM_NIDORAN_M_FORMS

NidorinoBitmasksPointers:
	table_width 2
	dw NidorinoPlainBitmask
	dw NidorinoRBBitmask
	assert_table_length NUM_NIDORINO_FORMS

NidokingBitmasksPointers:
	table_width 2
	dw NidokingPlainBitmask
	dw NidokingRBBitmask
	assert_table_length NUM_NIDOKING_FORMS

NidoranFBitmasksPointers:
	table_width 2
	dw NidoranFPlainBitmask
	dw NidoranFRBBitmask
	assert_table_length NUM_NIDORAN_F_FORMS

NidorinaBitmasksPointers:
	table_width 2
	dw NidorinaPlainBitmask
	dw NidorinaRBBitmask
	assert_table_length NUM_NIDORINA_FORMS

NidoqueenBitmasksPointers:
	table_width 2
	dw NidoqueenPlainBitmask
	dw NidoqueenRBBitmask
	assert_table_length NUM_NIDOQUEEN_FORMS

ZubatBitmasksPointers:
	table_width 2
	dw ZubatPlainBitmask
	dw ZubatPlainBitmask ; looks plain
	dw ZubatRBBitmask
	assert_table_length NUM_ZUBAT_FORMS

GeodudeBitmasksPointers:
	table_width 2
	dw GeodudePlainBitmask
	dw GeodudeRBBitmask
	assert_table_length NUM_GEODUDE_FORMS

GravelerBitmasksPointers:
	table_width 2
	dw GravelerPlainBitmask
	dw GravelerRBBitmask
	assert_table_length NUM_GRAVELER_FORMS

GolemBitmasksPointers:
	table_width 2
	dw GolemPlainBitmask
	dw GolemRBBitmask
	assert_table_length NUM_GOLEM_FORMS

ShellderBitmasksPointers:
	table_width 2
	dw ShellderPlainBitmask
	dw ShellderRBBitmask
	assert_table_length NUM_SHELLDER_FORMS

CloysterBitmasksPointers:
	table_width 2
	dw CloysterPlainBitmask
	dw CloysterRBBitmask
	assert_table_length NUM_CLOYSTER_FORMS

GastlyBitmasksPointers:
	table_width 2
	dw GastlyPlainBitmask
	dw GastlyRBBitmask
	assert_table_length NUM_GASTLY_FORMS

HaunterBitmasksPointers:
	table_width 2
	dw HaunterPlainBitmask
	dw HaunterRBBitmask
	assert_table_length NUM_HAUNTER_FORMS

GengarBitmasksPointers:
	table_width 2
	dw GengarPlainBitmask
	dw GengarRBBitmask
	assert_table_length NUM_GENGAR_FORMS

KoffingBitmasksPointers:
	table_width 2
	dw KoffingPlainBitmask
	dw KoffingPlainBitmask ; looks plain
	dw KoffingRBBitmask
	assert_table_length NUM_KOFFING_FORMS

HorseaBitmasksPointers:
	table_width 2
	dw HorseaPlainBitmask
	dw HorseaRBBitmask
	assert_table_length NUM_HORSEA_FORMS

SeadraBitmasksPointers:
	table_width 2
	dw SeadraPlainBitmask
	dw SeadraRBBitmask
	assert_table_length NUM_SEADRA_FORMS

KingdraBitmasksPointers:
	table_width 2
	dw KingdraPlainBitmask
	dw KingdraBetaBitmask
	assert_table_length NUM_KINGDRA_FORMS

PsyduckBitmasksPointers:
	table_width 2
	dw PsyduckPlainBitmask
	dw PsyduckRBBitmask
	assert_table_length NUM_PSYDUCK_FORMS

GolduckBitmasksPointers:
	table_width 2
	dw GolduckPlainBitmask
	dw GolduckRBBitmask
	assert_table_length NUM_GOLDUCK_FORMS

GyaradosBitmasksPointers:
	table_width 2
	dw GyaradosPlainBitmask
	dw GyaradosPlainBitmask ; looks plain
	dw GyaradosPlainBitmask ; looks plain
	dw GyaradosRBBitmask
	assert_table_length NUM_GYARADOS_FORMS

StaryuBitmasksPointers:
	table_width 2
	dw StaryuPlainBitmask
	dw StaryuRBBitmask
	assert_table_length NUM_STARYU_FORMS

StarmieBitmasksPointers:
	table_width 2
	dw StarmiePlainBitmask
	dw StarmieRBBitmask
	assert_table_length NUM_STARMIE_FORMS

AerodactylBitmasksPointers:
	table_width 2
	dw AerodactylPlainBitmask
	dw AerodactylRBBitmask
	assert_table_length NUM_AERODACTYL_FORMS

RhyhornBitmasksPointers:
	table_width 2
	dw RhyhornPlainBitmask
	dw RhyhornRBBitmask
	assert_table_length NUM_RHYHORN_FORMS

RhydonBitmasksPointers:
	table_width 2
	dw RhydonPlainBitmask
	dw RhydonRBBitmask
	assert_table_length NUM_RHYDON_FORMS

KangaskhanBitmasksPointers:
	table_width 2
	dw KangaskhanPlainBitmask
	dw KangaskhanRBBitmask
	assert_table_length NUM_KANGASKHAN_FORMS

VenonatBitmasksPointers:
	table_width 2
	dw VenonatPlainBitmask
	dw VenonatRBBitmask
	assert_table_length NUM_VENONAT_FORMS

VenomothBitmasksPointers:
	table_width 2
	dw VenomothPlainBitmask
	dw VenomothRBBitmask
	assert_table_length NUM_VENOMOTH_FORMS

LaprasBitmasksPointers:
	table_width 2
	dw LaprasPlainBitmask
	dw LaprasRBBitmask
	assert_table_length NUM_LAPRAS_FORMS

FarfetchDBitmasksPointers:
	table_width 2
	dw FarfetchDPlainBitmask
	dw FarfetchDRBBitmask
	assert_table_length NUM_FARFETCH_D_FORMS

CuboneBitmasksPointers:
	table_width 2
	dw CubonePlainBitmask
	dw CuboneRBBitmask
	assert_table_length NUM_CUBONE_FORMS

MarowakBitmasksPointers:
	table_width 2
	dw MarowakPlainBitmask
	dw MarowakRBBitmask
	assert_table_length NUM_MAROWAK_FORMS

ExeggcuteBitmasksPointers:
	table_width 2
	dw ExeggcutePlainBitmask
	dw ExeggcuteRBBitmask
	assert_table_length NUM_EXEGGCUTE_FORMS

ExeggutorBitmasksPointers:
	table_width 2
	dw ExeggutorPlainBitmask
	dw ExeggutorRBBitmask
	assert_table_length NUM_EXEGGUTOR_FORMS

DratiniBitmasksPointers:
	table_width 2
	dw DratiniPlainBitmask
	dw DratiniRBBitmask
	assert_table_length NUM_DRATINI_FORMS

DragonairBitmasksPointers:
	table_width 2
	dw DragonairPlainBitmask
	dw DragonairRBBitmask
	assert_table_length NUM_DRAGONAIR_FORMS

DragoniteBitmasksPointers:
	table_width 2
	dw DragonitePlainBitmask
	dw DragoniteRBBitmask
	assert_table_length NUM_DRAGONITE_FORMS

PichuBitmasksPointers:
	table_width 2
	dw PichuPlainBitmask
	dw PichuPlainBitmask ; looks plain
	dw PichuPlainBitmask ; looks plain
	dw PichuBetaBitmask
	assert_table_length NUM_PICHU_FORMS

RaichuBitmasksPointers:
	table_width 2
	dw RaichuPlainBitmask
	dw RaichuPlainBitmask ; looks plain
	dw RaichuPlainBitmask ; looks plain
	dw RaichuRBBitmask
	assert_table_length NUM_RAICHU_FORMS

TeddiursaBitmasksPointers:
	table_width 2
	dw TeddiursaPlainBitmask
	dw TeddiursaCircusBitmask
	assert_table_length NUM_TEDDIURSA_FORMS

UrsaringBitmasksPointers:
	table_width 2
	dw UrsaringPlainBitmask
	dw UrsaringCircusBitmask
	assert_table_length NUM_URSARING_FORMS

SuicuneBitmasksPointers:
	table_width 2
	dw SuicunePlainBitmask
	dw SuicuneDittoBitmask
	assert_table_length NUM_SUICUNE_FORMS

TogepiBitmasksPointers:
	table_width 2
	dw TogepiPlainBitmask
	dw TogepiElekidBitmask
	assert_table_length NUM_TOGEPI_FORMS

TogeticBitmasksPointers:
	table_width 2
	dw TogeticPlainBitmask
	dw TogeticElekidBitmask
	assert_table_length NUM_TOGETIC_FORMS

CleffaBitmasksPointers:
	table_width 2
	dw CleffaPlainBitmask
	dw CleffaBetaBitmask
	assert_table_length NUM_CLEFFA_FORMS

ClefairyBitmasksPointers:
	table_width 2
	dw ClefairyPlainBitmask
	dw ClefairyRBBitmask
	assert_table_length NUM_CLEFAIRY_FORMS

ClefableBitmasksPointers:
	table_width 2
	dw ClefablePlainBitmask
	dw ClefableRBBitmask
	assert_table_length NUM_CLEFABLE_FORMS

SmoochumBitmasksPointers:
	table_width 2
	dw SmoochumPlainBitmask
	dw SmoochumBetaBitmask
	assert_table_length NUM_SMOOCHUM_FORMS

JynxBitmasksPointers:
	table_width 2
	dw JynxPlainBitmask
	dw JynxRBBitmask
	assert_table_length NUM_JYNX_FORMS

MagbyBitmasksPointers:
	table_width 2
	dw MagbyPlainBitmask
	dw MagbyBetaBitmask
	assert_table_length NUM_MAGBY_FORMS

MagmarBitmasksPointers:
	table_width 2
	dw MagmarPlainBitmask
	dw MagmarRBBitmask
	assert_table_length NUM_MAGMAR_FORMS

ElekidBitmasksPointers:
	table_width 2
	dw ElekidPlainBitmask
	dw ElekidBetaBitmask
	assert_table_length NUM_ELEKID_FORMS

ElectabuzzBitmasksPointers:
	table_width 2
	dw ElectabuzzPlainBitmask
	dw ElectabuzzRBBitmask
	assert_table_length NUM_ELECTABUZZ_FORMS

TyrogueBitmasksPointers:
	table_width 2
	dw TyroguePlainBitmask
	dw TyrogueBetaBitmask
	assert_table_length NUM_TYROGUE_FORMS

HitmonleeBitmasksPointers:
	table_width 2
	dw HitmonleePlainBitmask
	dw HitmonleeRBBitmask
	assert_table_length NUM_HITMONLEE_FORMS

HitmonchanBitmasksPointers:
	table_width 2
	dw HitmonchanPlainBitmask
	dw HitmonchanRBBitmask
	assert_table_length NUM_HITMONCHAN_FORMS

HitmontopBitmasksPointers:
	table_width 2
	dw HitmontopPlainBitmask
	dw HitmontopBetaBitmask
	assert_table_length NUM_HITMONTOP_FORMS

BulbasaurBitmasksPointers:
	table_width 2
	dw 0 ; the species' own
	dw BulbasaurRBBitmask
	assert_table_length NUM_BULBASAUR_FORMS

IvysaurBitmasksPointers:
	table_width 2
	dw 0 ; the species' own
	dw IvysaurRBBitmask
	assert_table_length NUM_IVYSAUR_FORMS

VenusaurBitmasksPointers:
	table_width 2
	dw 0 ; the species' own
	dw VenusaurRBBitmask
	assert_table_length NUM_VENUSAUR_FORMS

CharmanderBitmasksPointers:
	table_width 2
	dw 0 ; the species' own
	dw 0 ; the species' own
	dw CharmanderRBBitmask
	assert_table_length NUM_CHARMANDER_FORMS

SquirtleBitmasksPointers:
	table_width 2
	dw 0 ; the species' own
	dw SquirtleRBBitmask
	assert_table_length NUM_SQUIRTLE_FORMS

WartortleBitmasksPointers:
	table_width 2
	dw 0 ; the species' own
	dw WartortleRBBitmask
	assert_table_length NUM_WARTORTLE_FORMS

BlastoiseBitmasksPointers:
	table_width 2
	dw 0 ; the species' own
	dw BlastoiseRBBitmask
	assert_table_length NUM_BLASTOISE_FORMS

CaterpieBitmasksPointers:
	table_width 2
	dw 0 ; the species' own
	dw CaterpieRBBitmask
	assert_table_length NUM_CATERPIE_FORMS

MetapodBitmasksPointers:
	table_width 2
	dw 0 ; the species' own
	dw MetapodRBBitmask
	assert_table_length NUM_METAPOD_FORMS

ButterfreeBitmasksPointers:
	table_width 2
	dw 0 ; the species' own
	dw ButterfreeRBBitmask
	assert_table_length NUM_BUTTERFREE_FORMS

WeedleBitmasksPointers:
	table_width 2
	dw 0 ; the species' own
	dw WeedleRBBitmask
	assert_table_length NUM_WEEDLE_FORMS

KakunaBitmasksPointers:
	table_width 2
	dw 0 ; the species' own
	dw KakunaRBBitmask
	assert_table_length NUM_KAKUNA_FORMS

BeedrillBitmasksPointers:
	table_width 2
	dw 0 ; the species' own
	dw BeedrillRBBitmask
	assert_table_length NUM_BEEDRILL_FORMS

PidgeyBitmasksPointers:
	table_width 2
	dw 0 ; the species' own
	dw PidgeyRBBitmask
	assert_table_length NUM_PIDGEY_FORMS

PidgeottoBitmasksPointers:
	table_width 2
	dw 0 ; the species' own
	dw PidgeottoRBBitmask
	assert_table_length NUM_PIDGEOTTO_FORMS

PidgeotBitmasksPointers:
	table_width 2
	dw 0 ; the species' own
	dw PidgeotRBBitmask
	assert_table_length NUM_PIDGEOT_FORMS

RattataBitmasksPointers:
	table_width 2
	dw 0 ; the species' own
	dw RattataRBBitmask
	assert_table_length NUM_RATTATA_FORMS

RaticateBitmasksPointers:
	table_width 2
	dw 0 ; the species' own
	dw RaticateRBBitmask
	assert_table_length NUM_RATICATE_FORMS

SpearowBitmasksPointers:
	table_width 2
	dw 0 ; the species' own
	dw SpearowRBBitmask
	assert_table_length NUM_SPEAROW_FORMS

FearowBitmasksPointers:
	table_width 2
	dw 0 ; the species' own
	dw FearowRBBitmask
	assert_table_length NUM_FEAROW_FORMS

EkansBitmasksPointers:
	table_width 2
	dw 0 ; the species' own
	dw 0 ; the species' own
	dw EkansRBBitmask
	assert_table_length NUM_EKANS_FORMS

SandshrewBitmasksPointers:
	table_width 2
	dw 0 ; the species' own
	dw SandshrewRBBitmask
	assert_table_length NUM_SANDSHREW_FORMS

SandslashBitmasksPointers:
	table_width 2
	dw 0 ; the species' own
	dw SandslashRBBitmask
	assert_table_length NUM_SANDSLASH_FORMS

VulpixBitmasksPointers:
	table_width 2
	dw 0 ; the species' own
	dw VulpixRBBitmask
	assert_table_length NUM_VULPIX_FORMS

NinetalesBitmasksPointers:
	table_width 2
	dw 0 ; the species' own
	dw NinetalesRBBitmask
	assert_table_length NUM_NINETALES_FORMS

OddishBitmasksPointers:
	table_width 2
	dw 0 ; the species' own
	dw OddishRBBitmask
	assert_table_length NUM_ODDISH_FORMS

GloomBitmasksPointers:
	table_width 2
	dw 0 ; the species' own
	dw GloomRBBitmask
	assert_table_length NUM_GLOOM_FORMS

VileplumeBitmasksPointers:
	table_width 2
	dw 0 ; the species' own
	dw VileplumeRBBitmask
	assert_table_length NUM_VILEPLUME_FORMS

ParasBitmasksPointers:
	table_width 2
	dw 0 ; the species' own
	dw ParasRBBitmask
	assert_table_length NUM_PARAS_FORMS

ParasectBitmasksPointers:
	table_width 2
	dw 0 ; the species' own
	dw ParasectRBBitmask
	assert_table_length NUM_PARASECT_FORMS

DiglettBitmasksPointers:
	table_width 2
	dw 0 ; the species' own
	dw DiglettRBBitmask
	assert_table_length NUM_DIGLETT_FORMS

DugtrioBitmasksPointers:
	table_width 2
	dw 0 ; the species' own
	dw DugtrioRBBitmask
	assert_table_length NUM_DUGTRIO_FORMS

MeowthBitmasksPointers:
	table_width 2
	dw 0 ; the species' own
	dw MeowthRBBitmask
	assert_table_length NUM_MEOWTH_FORMS

PersianBitmasksPointers:
	table_width 2
	dw 0 ; the species' own
	dw PersianRBBitmask
	assert_table_length NUM_PERSIAN_FORMS

MankeyBitmasksPointers:
	table_width 2
	dw 0 ; the species' own
	dw MankeyRBBitmask
	assert_table_length NUM_MANKEY_FORMS

PrimeapeBitmasksPointers:
	table_width 2
	dw 0 ; the species' own
	dw PrimeapeRBBitmask
	assert_table_length NUM_PRIMEAPE_FORMS

GrowlitheBitmasksPointers:
	table_width 2
	dw 0 ; the species' own
	dw GrowlitheRBBitmask
	assert_table_length NUM_GROWLITHE_FORMS

ArcanineBitmasksPointers:
	table_width 2
	dw 0 ; the species' own
	dw ArcanineRBBitmask
	assert_table_length NUM_ARCANINE_FORMS

PoliwagBitmasksPointers:
	table_width 2
	dw 0 ; the species' own
	dw PoliwagRBBitmask
	assert_table_length NUM_POLIWAG_FORMS

PoliwhirlBitmasksPointers:
	table_width 2
	dw 0 ; the species' own
	dw PoliwhirlRBBitmask
	assert_table_length NUM_POLIWHIRL_FORMS

PoliwrathBitmasksPointers:
	table_width 2
	dw 0 ; the species' own
	dw PoliwrathRBBitmask
	assert_table_length NUM_POLIWRATH_FORMS

AbraBitmasksPointers:
	table_width 2
	dw 0 ; the species' own
	dw AbraRBBitmask
	assert_table_length NUM_ABRA_FORMS

KadabraBitmasksPointers:
	table_width 2
	dw 0 ; the species' own
	dw KadabraRBBitmask
	assert_table_length NUM_KADABRA_FORMS

AlakazamBitmasksPointers:
	table_width 2
	dw 0 ; the species' own
	dw AlakazamRBBitmask
	assert_table_length NUM_ALAKAZAM_FORMS

BellsproutBitmasksPointers:
	table_width 2
	dw 0 ; the species' own
	dw BellsproutRBBitmask
	assert_table_length NUM_BELLSPROUT_FORMS

WeepinbellBitmasksPointers:
	table_width 2
	dw 0 ; the species' own
	dw WeepinbellRBBitmask
	assert_table_length NUM_WEEPINBELL_FORMS

VictreebelBitmasksPointers:
	table_width 2
	dw 0 ; the species' own
	dw VictreebelRBBitmask
	assert_table_length NUM_VICTREEBEL_FORMS

PonytaBitmasksPointers:
	table_width 2
	dw 0 ; the species' own
	dw PonytaRBBitmask
	assert_table_length NUM_PONYTA_FORMS

RapidashBitmasksPointers:
	table_width 2
	dw 0 ; the species' own
	dw RapidashRBBitmask
	assert_table_length NUM_RAPIDASH_FORMS

SlowpokeBitmasksPointers:
	table_width 2
	dw 0 ; the species' own
	dw SlowpokeRBBitmask
	assert_table_length NUM_SLOWPOKE_FORMS

SlowbroBitmasksPointers:
	table_width 2
	dw 0 ; the species' own
	dw SlowbroRBBitmask
	assert_table_length NUM_SLOWBRO_FORMS

MagnemiteBitmasksPointers:
	table_width 2
	dw 0 ; the species' own
	dw MagnemiteRBBitmask
	assert_table_length NUM_MAGNEMITE_FORMS

MagnetonBitmasksPointers:
	table_width 2
	dw 0 ; the species' own
	dw MagnetonRBBitmask
	assert_table_length NUM_MAGNETON_FORMS

DoduoBitmasksPointers:
	table_width 2
	dw 0 ; the species' own
	dw DoduoRBBitmask
	assert_table_length NUM_DODUO_FORMS

DodrioBitmasksPointers:
	table_width 2
	dw 0 ; the species' own
	dw DodrioRBBitmask
	assert_table_length NUM_DODRIO_FORMS

SeelBitmasksPointers:
	table_width 2
	dw 0 ; the species' own
	dw SeelRBBitmask
	assert_table_length NUM_SEEL_FORMS

DewgongBitmasksPointers:
	table_width 2
	dw 0 ; the species' own
	dw DewgongRBBitmask
	assert_table_length NUM_DEWGONG_FORMS

GrimerBitmasksPointers:
	table_width 2
	dw 0 ; the species' own
	dw GrimerRBBitmask
	assert_table_length NUM_GRIMER_FORMS

MukBitmasksPointers:
	table_width 2
	dw 0 ; the species' own
	dw MukRBBitmask
	assert_table_length NUM_MUK_FORMS

OnixBitmasksPointers:
	table_width 2
	dw 0 ; the species' own
	dw OnixRBBitmask
	assert_table_length NUM_ONIX_FORMS

DrowzeeBitmasksPointers:
	table_width 2
	dw 0 ; the species' own
	dw DrowzeeRBBitmask
	assert_table_length NUM_DROWZEE_FORMS

HypnoBitmasksPointers:
	table_width 2
	dw 0 ; the species' own
	dw HypnoRBBitmask
	assert_table_length NUM_HYPNO_FORMS

KrabbyBitmasksPointers:
	table_width 2
	dw 0 ; the species' own
	dw KrabbyRBBitmask
	assert_table_length NUM_KRABBY_FORMS

KinglerBitmasksPointers:
	table_width 2
	dw 0 ; the species' own
	dw KinglerRBBitmask
	assert_table_length NUM_KINGLER_FORMS

VoltorbBitmasksPointers:
	table_width 2
	dw 0 ; the species' own
	dw 0 ; the species' own
	dw VoltorbRBBitmask
	assert_table_length NUM_VOLTORB_FORMS

LickitungBitmasksPointers:
	table_width 2
	dw 0 ; the species' own
	dw LickitungRBBitmask
	assert_table_length NUM_LICKITUNG_FORMS

ChanseyBitmasksPointers:
	table_width 2
	dw 0 ; the species' own
	dw ChanseyRBBitmask
	assert_table_length NUM_CHANSEY_FORMS

TangelaBitmasksPointers:
	table_width 2
	dw 0 ; the species' own
	dw TangelaRBBitmask
	assert_table_length NUM_TANGELA_FORMS

GoldeenBitmasksPointers:
	table_width 2
	dw 0 ; the species' own
	dw GoldeenRBBitmask
	assert_table_length NUM_GOLDEEN_FORMS

SeakingBitmasksPointers:
	table_width 2
	dw 0 ; the species' own
	dw SeakingRBBitmask
	assert_table_length NUM_SEAKING_FORMS

MrMimeBitmasksPointers:
	table_width 2
	dw 0 ; the species' own
	dw MrMimeRBBitmask
	assert_table_length NUM_MR__MIME_FORMS

ScytherBitmasksPointers:
	table_width 2
	dw 0 ; the species' own
	dw 0 ; the species' own
	dw 0 ; the species' own
	dw ScytherRBBitmask
	assert_table_length NUM_SCYTHER_FORMS

PinsirBitmasksPointers:
	table_width 2
	dw 0 ; the species' own
	dw 0 ; the species' own
	dw 0 ; the species' own
	dw PinsirRBBitmask
	assert_table_length NUM_PINSIR_FORMS

TaurosBitmasksPointers:
	table_width 2
	dw 0 ; the species' own
	dw TaurosRBBitmask
	assert_table_length NUM_TAUROS_FORMS

DittoBitmasksPointers:
	table_width 2
	dw 0 ; the species' own
	dw DittoRBBitmask
	assert_table_length NUM_DITTO_FORMS

EeveeBitmasksPointers:
	table_width 2
	dw 0 ; the species' own
	dw EeveeRBBitmask
	assert_table_length NUM_EEVEE_FORMS

VaporeonBitmasksPointers:
	table_width 2
	dw 0 ; the species' own
	dw VaporeonRBBitmask
	assert_table_length NUM_VAPOREON_FORMS

JolteonBitmasksPointers:
	table_width 2
	dw 0 ; the species' own
	dw JolteonRBBitmask
	assert_table_length NUM_JOLTEON_FORMS

FlareonBitmasksPointers:
	table_width 2
	dw 0 ; the species' own
	dw FlareonRBBitmask
	assert_table_length NUM_FLAREON_FORMS

PorygonBitmasksPointers:
	table_width 2
	dw 0 ; the species' own
	dw PorygonRBBitmask
	assert_table_length NUM_PORYGON_FORMS

OmanyteBitmasksPointers:
	table_width 2
	dw 0 ; the species' own
	dw OmanyteRBBitmask
	assert_table_length NUM_OMANYTE_FORMS

OmastarBitmasksPointers:
	table_width 2
	dw 0 ; the species' own
	dw OmastarRBBitmask
	assert_table_length NUM_OMASTAR_FORMS

KabutoBitmasksPointers:
	table_width 2
	dw 0 ; the species' own
	dw KabutoRBBitmask
	assert_table_length NUM_KABUTO_FORMS

KabutopsBitmasksPointers:
	table_width 2
	dw 0 ; the species' own
	dw KabutopsRBBitmask
	assert_table_length NUM_KABUTOPS_FORMS

ArticunoBitmasksPointers:
	table_width 2
	dw 0 ; the species' own
	dw ArticunoRBBitmask
	assert_table_length NUM_ARTICUNO_FORMS

ZapdosBitmasksPointers:
	table_width 2
	dw 0 ; the species' own
	dw ZapdosRBBitmask
	assert_table_length NUM_ZAPDOS_FORMS

MoltresBitmasksPointers:
	table_width 2
	dw 0 ; the species' own
	dw MoltresRBBitmask
	assert_table_length NUM_MOLTRES_FORMS

MewtwoBitmasksPointers:
	table_width 2
	dw 0 ; the species' own
	dw MewtwoRBBitmask
	assert_table_length NUM_MEWTWO_FORMS

MewBitmasksPointers:
	table_width 2
	dw 0 ; the species' own
	dw MewRBBitmask
	assert_table_length NUM_MEW_FORMS

BellossomBitmasksPointers:
	table_width 2
	dw 0 ; the species' own
	dw BellossomBetaBitmask
	assert_table_length NUM_BELLOSSOM_FORMS

PolitoedBitmasksPointers:
	table_width 2
	dw 0 ; the species' own
	dw PolitoedBetaBitmask
	assert_table_length NUM_POLITOED_FORMS

SlowkingBitmasksPointers:
	table_width 2
	dw 0 ; the species' own
	dw SlowkingBetaBitmask
	assert_table_length NUM_SLOWKING_FORMS

SteelixBitmasksPointers:
	table_width 2
	dw 0 ; the species' own
	dw SteelixBetaBitmask
	assert_table_length NUM_STEELIX_FORMS

ScizorBitmasksPointers:
	table_width 2
	dw 0 ; the species' own
	dw 0 ; the species' own
	dw 0 ; the species' own
	dw ScizorBetaBitmask
	assert_table_length NUM_SCIZOR_FORMS

BlisseyBitmasksPointers:
	table_width 2
	dw 0 ; the species' own
	dw BlisseyBetaBitmask
	assert_table_length NUM_BLISSEY_FORMS

EspeonBitmasksPointers:
	table_width 2
	dw 0 ; the species' own
	dw EspeonBetaBitmask
	assert_table_length NUM_ESPEON_FORMS

UmbreonBitmasksPointers:
	table_width 2
	dw 0 ; the species' own
	dw UmbreonBetaBitmask
	assert_table_length NUM_UMBREON_FORMS

Porygon2BitmasksPointers:
	table_width 2
	dw 0 ; the species' own
	dw Porygon2BetaBitmask
	assert_table_length NUM_PORYGON2_FORMS
