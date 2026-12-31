; Master table for Pokemon pic pointers
; Each entry corresponds to a Pokemon species (indexed by species ID)
; Entries for Pokemon with cosmetic forms point to their form-specific pointer tables
; Entries for Pokemon without cosmetic forms are null (0)
	dw EggPicPointers			; EGG - each egg pattern has its own pic
	dw 0					; NULL
	dw 0					; NULL
	dw 0					; NULL
CosmeticFormPicPointersTable::
	table_width 2
	dw BulbasaurPicPointers		; BULBASAUR (01) - has cosmetic forms
	dw IvysaurPicPointers		; IVYSAUR (02) - has cosmetic forms
	dw VenusaurPicPointers		; VENUSAUR (03) - has cosmetic forms
	dw CharmanderPicPointers		; CHARMANDER (04) - has cosmetic forms
	dw CharmeleonPicPointers		; CHARMELEON (05) - has cosmetic forms
	dw CharizardPicPointers			; CHARIZARD (06) - has cosmetic forms
	dw SquirtlePicPointers		; SQUIRTLE (07) - has cosmetic forms
	dw WartortlePicPointers		; WARTORTLE (08) - has cosmetic forms
	dw BlastoisePicPointers		; BLASTOISE (09) - has cosmetic forms
	dw CaterpiePicPointers		; CATERPIE (0a) - has cosmetic forms
	dw MetapodPicPointers		; METAPOD (0b) - has cosmetic forms
	dw ButterfreePicPointers		; BUTTERFREE (0c) - has cosmetic forms
	dw WeedlePicPointers		; WEEDLE (0d) - has cosmetic forms
	dw KakunaPicPointers		; KAKUNA (0e) - has cosmetic forms
	dw BeedrillPicPointers		; BEEDRILL (0f) - has cosmetic forms
	dw PidgeyPicPointers		; PIDGEY (10) - has cosmetic forms
	dw PidgeottoPicPointers		; PIDGEOTTO (11) - has cosmetic forms
	dw PidgeotPicPointers		; PIDGEOT (12) - has cosmetic forms
	dw RattataPicPointers		; RATTATA (13) - has cosmetic forms
	dw RaticatePicPointers		; RATICATE (14) - has cosmetic forms
	dw SpearowPicPointers		; SPEAROW (15) - has cosmetic forms
	dw FearowPicPointers		; FEAROW (16) - has cosmetic forms
	dw EkansPicPointers		; EKANS (17) - has cosmetic forms
	dw ArbokPicPointers		; ARBOK (18) - has cosmetic forms
	dw PikachuPicPointers			; PIKACHU (19) - has cosmetic forms
	dw RaichuPicPointers		; RAICHU (1a) - has cosmetic forms
	dw SandshrewPicPointers		; SANDSHREW (1b) - has cosmetic forms
	dw SandslashPicPointers		; SANDSLASH (1c) - has cosmetic forms
	dw NidoranFPicPointers		; NIDORAN_F (1d) - has cosmetic forms
	dw NidorinaPicPointers		; NIDORINA (1e) - has cosmetic forms
	dw NidoqueenPicPointers		; NIDOQUEEN (1f) - has cosmetic forms
	dw NidoranMPicPointers		; NIDORAN_M (20) - has cosmetic forms
	dw NidorinoPicPointers		; NIDORINO (21) - has cosmetic forms
	dw NidokingPicPointers		; NIDOKING (22) - has cosmetic forms
	dw ClefairyPicPointers					; CLEFAIRY (23) - has cosmetic forms
	dw ClefablePicPointers					; CLEFABLE (24) - has cosmetic forms
	dw VulpixPicPointers		; VULPIX (25) - has cosmetic forms
	dw NinetalesPicPointers		; NINETALES (26) - has cosmetic forms
	dw JigglypuffPicPointers		; JIGGLYPUFF (27) - has cosmetic forms
	dw WigglytuffPicPointers		; WIGGLYTUFF (28) - has cosmetic forms
	dw ZubatPicPointers		; ZUBAT (29) - has cosmetic forms
	dw GolbatPicPointers			; GOLBAT (2a) - has cosmetic forms
	dw OddishPicPointers		; ODDISH (2b) - has cosmetic forms
	dw GloomPicPointers		; GLOOM (2c) - has cosmetic forms
	dw VileplumePicPointers		; VILEPLUME (2d) - has cosmetic forms
	dw ParasPicPointers		; PARAS (2e) - has cosmetic forms
	dw ParasectPicPointers		; PARASECT (2f) - has cosmetic forms
	dw VenonatPicPointers		; VENONAT (30) - has cosmetic forms
	dw VenomothPicPointers		; VENOMOTH (31) - has cosmetic forms
	dw DiglettPicPointers		; DIGLETT (32) - has cosmetic forms
	dw DugtrioPicPointers		; DUGTRIO (33) - has cosmetic forms
	dw MeowthPicPointers		; MEOWTH (34) - has cosmetic forms
	dw PersianPicPointers		; PERSIAN (35) - has cosmetic forms
	dw PsyduckPicPointers		; PSYDUCK (36) - has cosmetic forms
	dw GolduckPicPointers		; GOLDUCK (37) - has cosmetic forms
	dw MankeyPicPointers		; MANKEY (38) - has cosmetic forms
	dw PrimeapePicPointers		; PRIMEAPE (39) - has cosmetic forms
	dw GrowlithePicPointers		; GROWLITHE (3a) - has cosmetic forms
	dw ArcaninePicPointers		; ARCANINE (3b) - has cosmetic forms
	dw PoliwagPicPointers		; POLIWAG (3c) - has cosmetic forms
	dw PoliwhirlPicPointers		; POLIWHIRL (3d) - has cosmetic forms
	dw PoliwrathPicPointers		; POLIWRATH (3e) - has cosmetic forms
	dw AbraPicPointers		; ABRA (3f) - has cosmetic forms
	dw KadabraPicPointers		; KADABRA (40) - has cosmetic forms
	dw AlakazamPicPointers		; ALAKAZAM (41) - has cosmetic forms
	dw MachopPicPointers			; MACHOP (42) - has cosmetic forms
	dw MachokePicPointers			; MACHOKE (43) - has cosmetic forms
	dw MachampPicPointers			; MACHAMP (44) - has cosmetic forms
	dw BellsproutPicPointers		; BELLSPROUT (45) - has cosmetic forms
	dw WeepinbellPicPointers		; WEEPINBELL (46) - has cosmetic forms
	dw VictreebelPicPointers		; VICTREEBEL (47) - has cosmetic forms
	dw TentacoolPicPointers			; TENTACOOL (48) - has cosmetic forms
	dw TentacruelPicPointers			; TENTACRUEL (49) - has cosmetic forms
	dw GeodudePicPointers		; GEODUDE (4a) - has cosmetic forms
	dw GravelerPicPointers		; GRAVELER (4b) - has cosmetic forms
	dw GolemPicPointers		; GOLEM (4c) - has cosmetic forms
	dw PonytaPicPointers		; PONYTA (4d) - has cosmetic forms
	dw RapidashPicPointers		; RAPIDASH (4e) - has cosmetic forms
	dw SlowpokePicPointers		; SLOWPOKE (4f) - has cosmetic forms
	dw SlowbroPicPointers		; SLOWBRO (50) - has cosmetic forms
	dw MagnemitePicPointers		; MAGNEMITE (51) - has cosmetic forms
	dw MagnetonPicPointers		; MAGNETON (52) - has cosmetic forms
	dw FarfetchDPicPointers	; FARFETCHD (53) - has cosmetic forms
	dw DoduoPicPointers		; DODUO (54) - has cosmetic forms
	dw DodrioPicPointers		; DODRIO (55) - has cosmetic forms
	dw SeelPicPointers		; SEEL (56) - has cosmetic forms
	dw DewgongPicPointers		; DEWGONG (57) - has cosmetic forms
	dw GrimerPicPointers		; GRIMER (58) - has cosmetic forms
	dw MukPicPointers		; MUK (59) - has cosmetic forms
	dw ShellderPicPointers		; SHELLDER (5a) - has cosmetic forms
	dw CloysterPicPointers		; CLOYSTER (5b) - has cosmetic forms
	dw GastlyPicPointers		; GASTLY (5c) - has cosmetic forms
	dw HaunterPicPointers		; HAUNTER (5d) - has cosmetic forms
	dw GengarPicPointers		; GENGAR (5e) - has cosmetic forms
	dw OnixPicPointers		; ONIX (5f) - has cosmetic forms
	dw DrowzeePicPointers		; DROWZEE (60) - has cosmetic forms
	dw HypnoPicPointers		; HYPNO (61) - has cosmetic forms
	dw KrabbyPicPointers		; KRABBY (62) - has cosmetic forms
	dw KinglerPicPointers		; KINGLER (63) - has cosmetic forms
	dw VoltorbPicPointers		; VOLTORB (64) - has cosmetic forms
	dw ElectrodePicPointers			; ELECTRODE (65) - has cosmetic forms
	dw ExeggcutePicPointers	; EXEGGCUTE (66) - has cosmetic forms
	dw ExeggutorPicPointers	; EXEGGUTOR (67) - has cosmetic forms
	dw CubonePicPointers		; CUBONE (68) - has cosmetic forms
	dw MarowakPicPointers		; MAROWAK (69) - has cosmetic forms
	dw HitmonleePicPointers					; HITMONLEE (6a) - has cosmetic forms
	dw HitmonchanPicPointers					; HITMONCHAN (6b) - has cosmetic forms
	dw LickitungPicPointers		; LICKITUNG (6c) - has cosmetic forms
	dw KoffingPicPointers		; KOFFING (6d) - has cosmetic forms
	dw WeezingPicPointers			; WEEZING (6e) - has cosmetic forms
	dw RhyhornPicPointers		; RHYHORN (6f) - has cosmetic forms
	dw RhydonPicPointers		; RHYDON (70) - has cosmetic forms
	dw ChanseyPicPointers		; CHANSEY (71) - has cosmetic forms
	dw TangelaPicPointers		; TANGELA (72) - has cosmetic forms
	dw KangaskhanPicPointers	; KANGASKHAN (73) - has cosmetic forms
	dw HorseaPicPointers		; HORSEA (74) - has cosmetic forms
	dw SeadraPicPointers		; SEADRA (75) - has cosmetic forms
	dw GoldeenPicPointers		; GOLDEEN (76) - has cosmetic forms
	dw SeakingPicPointers		; SEAKING (77) - has cosmetic forms
	dw StaryuPicPointers		; STARYU (78) - has cosmetic forms
	dw StarmiePicPointers		; STARMIE (79) - has cosmetic forms
	dw MrMimePicPointers		; MR__MIME (7a) - has cosmetic forms
	dw ScytherPicPointers		; SCYTHER (7b) - has cosmetic forms
	dw JynxPicPointers					; JYNX (7c) - has cosmetic forms
	dw ElectabuzzPicPointers					; ELECTABUZZ (7d) - has cosmetic forms
	dw MagmarPicPointers					; MAGMAR (7e) - has cosmetic forms
	dw PinsirPicPointers		; PINSIR (7f) - has cosmetic forms
	dw TaurosPicPointers		; TAUROS (80) - has cosmetic forms
	dw MagikarpPicPointers			; MAGIKARP (81) - no cosmetic forms
	dw GyaradosPicPointers		; GYARADOS (82) - has cosmetic forms
	dw LaprasPicPointers		; LAPRAS (83) - has cosmetic forms
	dw DittoPicPointers		; DITTO (84) - has cosmetic forms
	dw EeveePicPointers		; EEVEE (85) - has cosmetic forms
	dw VaporeonPicPointers		; VAPOREON (86) - has cosmetic forms
	dw JolteonPicPointers		; JOLTEON (87) - has cosmetic forms
	dw FlareonPicPointers		; FLAREON (88) - has cosmetic forms
	dw PorygonPicPointers		; PORYGON (89) - has cosmetic forms
	dw OmanytePicPointers		; OMANYTE (8a) - has cosmetic forms
	dw OmastarPicPointers		; OMASTAR (8b) - has cosmetic forms
	dw KabutoPicPointers		; KABUTO (8c) - has cosmetic forms
	dw KabutopsPicPointers		; KABUTOPS (8d) - has cosmetic forms
	dw AerodactylPicPointers		; AERODACTYL (8e) - has cosmetic forms
	dw SnorlaxPicPointers		; SNORLAX (8f) - has cosmetic forms
	dw ArticunoPicPointers		; ARTICUNO (90) - has cosmetic forms
	dw ZapdosPicPointers		; ZAPDOS (91) - has cosmetic forms
	dw MoltresPicPointers		; MOLTRES (92) - has cosmetic forms
	dw DratiniPicPointers		; DRATINI (93) - has cosmetic forms
	dw DragonairPicPointers	; DRAGONAIR (94) - has cosmetic forms
	dw DragonitePicPointers	; DRAGONITE (95) - has cosmetic forms
	dw MewtwoPicPointers		; MEWTWO (96) - has cosmetic forms
	dw MewPicPointers		; MEW (97) - has cosmetic forms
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
	dw CrobatPicPointers			; CROBAT (a9) - has cosmetic forms
	dw 0					; CHINCHOU (aa) - no cosmetic forms
	dw 0					; LANTURN (ab) - no cosmetic forms
	dw PichuPicPointers		; PICHU (ac) - has cosmetic forms
	dw CleffaPicPointers					; CLEFFA (ad) - has cosmetic forms
	dw IgglybuffPicPointers		; IGGLYBUFF (ae) - has cosmetic forms
	dw TogepiPicPointers		; TOGEPI (af) - has cosmetic forms
	dw TogeticPicPointers		; TOGETIC (b0) - has cosmetic forms
	dw 0					; NATU (b1) - no cosmetic forms
	dw 0					; XATU (b2) - no cosmetic forms
	dw 0					; MAREEP (b3) - no cosmetic forms
	dw 0					; FLAAFFY (b4) - no cosmetic forms
	dw 0					; AMPHAROS (b5) - no cosmetic forms
	dw BellossomPicPointers		; BELLOSSOM (b6) - has cosmetic forms
	dw 0					; MARILL (b7) - no cosmetic forms
	dw 0					; AZUMARILL (b8) - no cosmetic forms
	dw 0					; SUDOWOODO (b9) - no cosmetic forms
	dw PolitoedPicPointers		; POLITOED (ba) - has cosmetic forms
	dw 0					; HOPPIP (bb) - no cosmetic forms
	dw 0					; SKIPLOOM (bc) - no cosmetic forms
	dw 0					; JUMPLUFF (bd) - no cosmetic forms
	dw 0					; AIPOM (be) - no cosmetic forms
	dw 0					; SUNKERN (bf) - no cosmetic forms
	dw 0					; SUNFLORA (c0) - no cosmetic forms
	dw 0					; YANMA (c1) - no cosmetic forms
	dw 0					; WOOPER (c2) - no cosmetic forms
	dw 0					; QUAGSIRE (c3) - no cosmetic forms
	dw EspeonPicPointers		; ESPEON (c4) - has cosmetic forms
	dw UmbreonPicPointers		; UMBREON (c5) - has cosmetic forms
	dw 0					; MURKROW (c6) - no cosmetic forms
	dw SlowkingPicPointers		; SLOWKING (c7) - has cosmetic forms
	dw 0					; MISDREAVUS (c8) - no cosmetic forms
	dw UnownPicPointers			; UNOWN (c9) - has cosmetic forms
	dw 0					; WOBBUFFET (ca) - no cosmetic forms
	dw 0					; GIRAFARIG (cb) - no cosmetic forms
	dw 0					; PINECO (cc) - no cosmetic forms
	dw 0					; FORRETRESS (cd) - no cosmetic forms
	dw 0					; DUNSPARCE (ce) - no cosmetic forms
	dw 0					; GLIGAR (cf) - no cosmetic forms
	dw SteelixPicPointers		; STEELIX (d0) - has cosmetic forms
	dw 0					; SNUBBULL (d1) - no cosmetic forms
	dw 0					; GRANBULL (d2) - no cosmetic forms
	dw 0					; QWILFISH (d3) - no cosmetic forms
	dw ScizorPicPointers		; SCIZOR (d4) - has cosmetic forms
	dw ShucklePicPointers			; SHUCKLE (d5) - has cosmetic forms
	dw 0					; HERACROSS (d6) - no cosmetic forms
	dw 0					; SNEASEL (d7) - no cosmetic forms
	dw TeddiursaPicPointers		; TEDDIURSA (d8) - has cosmetic forms
	dw UrsaringPicPointers		; URSARING (d9) - has cosmetic forms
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
	dw KingdraPicPointers		; KINGDRA (e6) - has cosmetic forms
	dw 0					; PHANPY (e7) - no cosmetic forms
	dw 0					; DONPHAN (e8) - no cosmetic forms
	dw Porygon2PicPointers		; PORYGON2 (e9) - has cosmetic forms
	dw 0					; STANTLER (ea) - no cosmetic forms
	dw 0					; SMEARGLE (eb) - no cosmetic forms
	dw TyroguePicPointers					; TYROGUE (ec) - has cosmetic forms
	dw HitmontopPicPointers					; HITMONTOP (ed) - has cosmetic forms
	dw SmoochumPicPointers					; SMOOCHUM (ee) - has cosmetic forms
	dw ElekidPicPointers					; ELEKID (ef) - has cosmetic forms
	dw MagbyPicPointers					; MAGBY (f0) - has cosmetic forms
	dw 0					; MILTANK (f1) - no cosmetic forms
	dw BlisseyPicPointers		; BLISSEY (f2) - has cosmetic forms
	dw 0					; RAIKOU (f3) - no cosmetic forms
	dw 0					; ENTEI (f4) - no cosmetic forms
	dw SuicunePicPointers			; SUICUNE (f5) - has cosmetic forms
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

PikachuPicPointers::
; entries correspond to Pikachu's forms, two apiece
	table_width 3 * 2
	dba PikachuFrontpic
	dba PikachuBackpic
	dba PikachuSurfFrontpic
	dba PikachuSurfBackpic
	dba PikachuFlyFrontpic
	dba PikachuFlyBackpic
	dba PikachuRBFrontpic
	dba PikachuRBBackpic
	assert_table_length NUM_PIKACHU_FORMS

CharmeleonPicPointers::
; entries correspond to Charmeleon's forms, two apiece
	table_width 3 * 2
	dba CharmeleonFrontpic
	dba CharmeleonBackpic
	dba CharmeleonRocketFrontpic
	dba CharmeleonBackpic ; shares Charmeleon's back, drawn in the form's colours
	dba CharmeleonRBFrontpic
	dba CharmeleonRBBackpic
	assert_table_length NUM_CHARMELEON_FORMS

CharizardPicPointers::
; entries correspond to Charizard's forms, two apiece
	table_width 3 * 2
	dba CharizardFrontpic
	dba CharizardBackpic
	dba CharizardRocketFrontpic
	dba CharizardBackpic ; shares Charizard's back, drawn in the form's colours
	dba CharizardRBFrontpic
	dba CharizardRBBackpic
	assert_table_length NUM_CHARIZARD_FORMS

WeezingPicPointers::
; entries correspond to Weezing's forms, two apiece
	table_width 3 * 2
	dba WeezingFrontpic
	dba WeezingBackpic
	dba WeezingRocketFrontpic
	dba WeezingBackpic ; shares Weezing's back; the form keeps Weezing's colours
	dba WeezingRBFrontpic
	dba WeezingRBBackpic
	assert_table_length NUM_WEEZING_FORMS

CrobatPicPointers::
; entries correspond to Crobat's forms, two apiece
	table_width 3 * 2
	dba CrobatFrontpic
	dba CrobatBackpic
	dba CrobatRocketFrontpic
	dba CrobatBackpic ; shares Crobat's back, drawn in the form's colours
	dba CrobatBetaFrontpic
	dba CrobatBetaBackpic
	assert_table_length NUM_CROBAT_FORMS

ElectrodePicPointers::
; entries correspond to Electrode's forms, two apiece
	table_width 3 * 2
	dba ElectrodeFrontpic
	dba ElectrodeBackpic
	dba ElectrodeRocketFrontpic
	dba ElectrodeBackpic ; shares Electrode's back, drawn in the form's colours
	dba ElectrodeRBFrontpic
	dba ElectrodeRBBackpic
	assert_table_length NUM_ELECTRODE_FORMS

ArbokPicPointers::
; entries correspond to Arbok's forms, two apiece
	table_width 3 * 2
	dba ArbokFrontpic
	dba ArbokBackpic
	dba ArbokRocketFrontpic
	dba ArbokBackpic ; shares Arbok's back, drawn in the form's colours
	dba ArbokRBFrontpic
	dba ArbokRBBackpic
	assert_table_length NUM_ARBOK_FORMS

GolbatPicPointers::
; entries correspond to Golbat's forms, two apiece
	table_width 3 * 2
	dba GolbatFrontpic
	dba GolbatBackpic
	dba GolbatRocketFrontpic
	dba GolbatBackpic ; shares Golbat's back; the form keeps Golbat's colours
	dba GolbatRBFrontpic
	dba GolbatRBBackpic
	assert_table_length NUM_GOLBAT_FORMS

SnorlaxPicPointers::
; entries correspond to Snorlax's forms, two apiece
	table_width 3 * 2
	dba SnorlaxFrontpic
	dba SnorlaxBackpic
	dba SnorlaxApricornFrontpic
	dba SnorlaxBackpic ; shares Snorlax's back, drawn in the form's colours
	dba SnorlaxRBFrontpic
	dba SnorlaxRBBackpic
	assert_table_length NUM_SNORLAX_FORMS

ShucklePicPointers::
; entries correspond to Shuckle's forms, two apiece
	table_width 3 * 2
	dba ShuckleFrontpic
	dba ShuckleBackpic
	dba ShuckleShuckieNeutralFrontpic
	dba ShuckleShuckieNeutralBackpic
	dba ShuckleShuckieHappyFrontpic
	dba ShuckleShuckieHappyBackpic
	assert_table_length NUM_SHUCKLE_FORMS

UnownPicPointers::
; entries correspond to Unown letters, two apiece
	table_width 3 * 2
	dba UnownAFrontpic
	dba UnownABackpic
	dba UnownBFrontpic
	dba UnownBBackpic
	dba UnownCFrontpic
	dba UnownCBackpic
	dba UnownDFrontpic
	dba UnownDBackpic
	dba UnownEFrontpic
	dba UnownEBackpic
	dba UnownFFrontpic
	dba UnownFBackpic
	dba UnownGFrontpic
	dba UnownGBackpic
	dba UnownHFrontpic
	dba UnownHBackpic
	dba UnownIFrontpic
	dba UnownIBackpic
	dba UnownJFrontpic
	dba UnownJBackpic
	dba UnownKFrontpic
	dba UnownKBackpic
	dba UnownLFrontpic
	dba UnownLBackpic
	dba UnownMFrontpic
	dba UnownMBackpic
	dba UnownNFrontpic
	dba UnownNBackpic
	dba UnownOFrontpic
	dba UnownOBackpic
	dba UnownPFrontpic
	dba UnownPBackpic
	dba UnownQFrontpic
	dba UnownQBackpic
	dba UnownRFrontpic
	dba UnownRBackpic
	dba UnownSFrontpic
	dba UnownSBackpic
	dba UnownTFrontpic
	dba UnownTBackpic
	dba UnownUFrontpic
	dba UnownUBackpic
	dba UnownVFrontpic
	dba UnownVBackpic
	dba UnownWFrontpic
	dba UnownWBackpic
	dba UnownXFrontpic
	dba UnownXBackpic
	dba UnownYFrontpic
	dba UnownYBackpic
	dba UnownZFrontpic
	dba UnownZBackpic
	assert_table_length NUM_UNOWN

MagikarpPicPointers::
; entries correspond to Magikarp's forms, two apiece
	table_width 3 * 2
	dba MagikarpFrontpic
	dba MagikarpBackpic
	dba MagikarpXSFrontpic
	dba MagikarpXSBackpic
	dba MagikarpXLFrontpic
	dba MagikarpXLBackpic
	dba MagikarpRBFrontpic
	dba MagikarpRBBackpic
	assert_table_length NUM_MAGIKARP_FORMS

MachopPicPointers::
; entries correspond to Machop's forms, two apiece
	table_width 3 * 2
	dba MachopFrontpic
	dba MachopBackpic
	dba MachopRBFrontpic
	dba MachopRBBackpic
	assert_table_length NUM_MACHOP_FORMS

MachokePicPointers::
; entries correspond to Machoke's forms, two apiece
	table_width 3 * 2
	dba MachokeFrontpic
	dba MachokeBackpic
	dba MachokeRBFrontpic
	dba MachokeRBBackpic
	assert_table_length NUM_MACHOKE_FORMS

MachampPicPointers::
; entries correspond to Machamp's forms, two apiece
	table_width 3 * 2
	dba MachampFrontpic
	dba MachampBackpic
	dba MachampRBFrontpic
	dba MachampRBBackpic
	assert_table_length NUM_MACHAMP_FORMS

TentacoolPicPointers::
; entries correspond to Tentacool's forms, two apiece
	table_width 3 * 2
	dba TentacoolFrontpic
	dba TentacoolBackpic
	dba TentacoolRBFrontpic
	dba TentacoolRBBackpic
	assert_table_length NUM_TENTACOOL_FORMS

TentacruelPicPointers::
; entries correspond to Tentacruel's forms, two apiece
	table_width 3 * 2
	dba TentacruelFrontpic
	dba TentacruelBackpic
	dba TentacruelRBFrontpic
	dba TentacruelRBBackpic
	assert_table_length NUM_TENTACRUEL_FORMS

EggPicPointers::
; entries correspond to egg patterns (EGG_*_PATTERN), not forms; an egg has no back pic
	table_width 3 * 2
	dba EggPic
	dbw -1, -1
	dba EggElekidPic
	dbw -1, -1
	dba EggTogepiPic
	dbw -1, -1
	dba EggPichuPic
	dbw -1, -1
	dba EggCleffaPic
	dbw -1, -1
	dba EggIgglybuffPic
	dbw -1, -1
	dba EggSmoochumPic
	dbw -1, -1
	dba EggMagbyPic
	dbw -1, -1
	dba EggTyroguePic
	dbw -1, -1
	assert_table_length NUM_EGG_PATTERNS

IgglybuffPicPointers::
; entries correspond to Igglybuff's forms, two apiece
	table_width 3 * 2
	dba IgglybuffFrontpic
	dba IgglybuffBackpic
	dba IgglybuffBetaFrontpic
	dba IgglybuffBetaBackpic
	assert_table_length NUM_IGGLYBUFF_FORMS

JigglypuffPicPointers::
; entries correspond to Jigglypuff's forms, two apiece
	table_width 3 * 2
	dba JigglypuffFrontpic
	dba JigglypuffBackpic
	dba JigglypuffRBFrontpic
	dba JigglypuffRBBackpic
	assert_table_length NUM_JIGGLYPUFF_FORMS

WigglytuffPicPointers::
; entries correspond to Wigglytuff's forms, two apiece
	table_width 3 * 2
	dba WigglytuffFrontpic
	dba WigglytuffBackpic
	dba WigglytuffRBFrontpic
	dba WigglytuffRBBackpic
	assert_table_length NUM_WIGGLYTUFF_FORMS

NidoranMPicPointers::
; entries correspond to NidoranM's forms, two apiece
	table_width 3 * 2
	dba NidoranMFrontpic
	dba NidoranMBackpic
	dba NidoranMRBFrontpic
	dba NidoranMRBBackpic
	assert_table_length NUM_NIDORAN_M_FORMS

NidorinoPicPointers::
; entries correspond to Nidorino's forms, two apiece
	table_width 3 * 2
	dba NidorinoFrontpic
	dba NidorinoBackpic
	dba NidorinoRBFrontpic
	dba NidorinoRBBackpic
	assert_table_length NUM_NIDORINO_FORMS

NidokingPicPointers::
; entries correspond to Nidoking's forms, two apiece
	table_width 3 * 2
	dba NidokingFrontpic
	dba NidokingBackpic
	dba NidokingRBFrontpic
	dba NidokingRBBackpic
	assert_table_length NUM_NIDOKING_FORMS

NidoranFPicPointers::
; entries correspond to NidoranF's forms, two apiece
	table_width 3 * 2
	dba NidoranFFrontpic
	dba NidoranFBackpic
	dba NidoranFRBFrontpic
	dba NidoranFRBBackpic
	assert_table_length NUM_NIDORAN_F_FORMS

NidorinaPicPointers::
; entries correspond to Nidorina's forms, two apiece
	table_width 3 * 2
	dba NidorinaFrontpic
	dba NidorinaBackpic
	dba NidorinaRBFrontpic
	dba NidorinaRBBackpic
	assert_table_length NUM_NIDORINA_FORMS

NidoqueenPicPointers::
; entries correspond to Nidoqueen's forms, two apiece
	table_width 3 * 2
	dba NidoqueenFrontpic
	dba NidoqueenBackpic
	dba NidoqueenRBFrontpic
	dba NidoqueenRBBackpic
	assert_table_length NUM_NIDOQUEEN_FORMS

ZubatPicPointers::
; entries correspond to Zubat's forms, two apiece
	table_width 3 * 2
	dba ZubatFrontpic
	dba ZubatBackpic
	dba ZubatFrontpic
	dba ZubatBackpic ; looks plain
	dba ZubatRBFrontpic
	dba ZubatRBBackpic
	assert_table_length NUM_ZUBAT_FORMS

GeodudePicPointers::
; entries correspond to Geodude's forms, two apiece
	table_width 3 * 2
	dba GeodudeFrontpic
	dba GeodudeBackpic
	dba GeodudeRBFrontpic
	dba GeodudeRBBackpic
	assert_table_length NUM_GEODUDE_FORMS

GravelerPicPointers::
; entries correspond to Graveler's forms, two apiece
	table_width 3 * 2
	dba GravelerFrontpic
	dba GravelerBackpic
	dba GravelerRBFrontpic
	dba GravelerRBBackpic
	assert_table_length NUM_GRAVELER_FORMS

GolemPicPointers::
; entries correspond to Golem's forms, two apiece
	table_width 3 * 2
	dba GolemFrontpic
	dba GolemBackpic
	dba GolemRBFrontpic
	dba GolemRBBackpic
	assert_table_length NUM_GOLEM_FORMS

ShellderPicPointers::
; entries correspond to Shellder's forms, two apiece
	table_width 3 * 2
	dba ShellderFrontpic
	dba ShellderBackpic
	dba ShellderRBFrontpic
	dba ShellderRBBackpic
	assert_table_length NUM_SHELLDER_FORMS

CloysterPicPointers::
; entries correspond to Cloyster's forms, two apiece
	table_width 3 * 2
	dba CloysterFrontpic
	dba CloysterBackpic
	dba CloysterRBFrontpic
	dba CloysterRBBackpic
	assert_table_length NUM_CLOYSTER_FORMS

GastlyPicPointers::
; entries correspond to Gastly's forms, two apiece
	table_width 3 * 2
	dba GastlyFrontpic
	dba GastlyBackpic
	dba GastlyRBFrontpic
	dba GastlyRBBackpic
	assert_table_length NUM_GASTLY_FORMS

HaunterPicPointers::
; entries correspond to Haunter's forms, two apiece
	table_width 3 * 2
	dba HaunterFrontpic
	dba HaunterBackpic
	dba HaunterRBFrontpic
	dba HaunterRBBackpic
	assert_table_length NUM_HAUNTER_FORMS

GengarPicPointers::
; entries correspond to Gengar's forms, two apiece
	table_width 3 * 2
	dba GengarFrontpic
	dba GengarBackpic
	dba GengarRBFrontpic
	dba GengarRBBackpic
	assert_table_length NUM_GENGAR_FORMS

KoffingPicPointers::
; entries correspond to Koffing's forms, two apiece
	table_width 3 * 2
	dba KoffingFrontpic
	dba KoffingBackpic
	dba KoffingFrontpic
	dba KoffingBackpic ; looks plain
	dba KoffingRBFrontpic
	dba KoffingRBBackpic
	assert_table_length NUM_KOFFING_FORMS

HorseaPicPointers::
; entries correspond to Horsea's forms, two apiece
	table_width 3 * 2
	dba HorseaFrontpic
	dba HorseaBackpic
	dba HorseaRBFrontpic
	dba HorseaRBBackpic
	assert_table_length NUM_HORSEA_FORMS

SeadraPicPointers::
; entries correspond to Seadra's forms, two apiece
	table_width 3 * 2
	dba SeadraFrontpic
	dba SeadraBackpic
	dba SeadraRBFrontpic
	dba SeadraRBBackpic
	assert_table_length NUM_SEADRA_FORMS

KingdraPicPointers::
; entries correspond to Kingdra's forms, two apiece
	table_width 3 * 2
	dba KingdraFrontpic
	dba KingdraBackpic
	dba KingdraBetaFrontpic
	dba KingdraBetaBackpic
	assert_table_length NUM_KINGDRA_FORMS

PsyduckPicPointers::
; entries correspond to Psyduck's forms, two apiece
	table_width 3 * 2
	dba PsyduckFrontpic
	dba PsyduckBackpic
	dba PsyduckRBFrontpic
	dba PsyduckRBBackpic
	assert_table_length NUM_PSYDUCK_FORMS

GolduckPicPointers::
; entries correspond to Golduck's forms, two apiece
	table_width 3 * 2
	dba GolduckFrontpic
	dba GolduckBackpic
	dba GolduckRBFrontpic
	dba GolduckRBBackpic
	assert_table_length NUM_GOLDUCK_FORMS

GyaradosPicPointers::
; entries correspond to Gyarados's forms, two apiece
	table_width 3 * 2
	dba GyaradosFrontpic
	dba GyaradosBackpic
	dba GyaradosFrontpic
	dba GyaradosBackpic ; looks plain
	dba GyaradosFrontpic
	dba GyaradosBackpic ; looks plain
	dba GyaradosRBFrontpic
	dba GyaradosRBBackpic
	assert_table_length NUM_GYARADOS_FORMS

StaryuPicPointers::
; entries correspond to Staryu's forms, two apiece
	table_width 3 * 2
	dba StaryuFrontpic
	dba StaryuBackpic
	dba StaryuRBFrontpic
	dba StaryuRBBackpic
	assert_table_length NUM_STARYU_FORMS

StarmiePicPointers::
; entries correspond to Starmie's forms, two apiece
	table_width 3 * 2
	dba StarmieFrontpic
	dba StarmieBackpic
	dba StarmieRBFrontpic
	dba StarmieRBBackpic
	assert_table_length NUM_STARMIE_FORMS

AerodactylPicPointers::
; entries correspond to Aerodactyl's forms, two apiece
	table_width 3 * 2
	dba AerodactylFrontpic
	dba AerodactylBackpic
	dba AerodactylRBFrontpic
	dba AerodactylRBBackpic
	assert_table_length NUM_AERODACTYL_FORMS

RhyhornPicPointers::
; entries correspond to Rhyhorn's forms, two apiece
	table_width 3 * 2
	dba RhyhornFrontpic
	dba RhyhornBackpic
	dba RhyhornRBFrontpic
	dba RhyhornRBBackpic
	assert_table_length NUM_RHYHORN_FORMS

RhydonPicPointers::
; entries correspond to Rhydon's forms, two apiece
	table_width 3 * 2
	dba RhydonFrontpic
	dba RhydonBackpic
	dba RhydonRBFrontpic
	dba RhydonRBBackpic
	assert_table_length NUM_RHYDON_FORMS

KangaskhanPicPointers::
; entries correspond to Kangaskhan's forms, two apiece
	table_width 3 * 2
	dba KangaskhanFrontpic
	dba KangaskhanBackpic
	dba KangaskhanRBFrontpic
	dba KangaskhanRBBackpic
	assert_table_length NUM_KANGASKHAN_FORMS

VenonatPicPointers::
; entries correspond to Venonat's forms, two apiece
	table_width 3 * 2
	dba VenonatFrontpic
	dba VenonatBackpic
	dba VenonatRBFrontpic
	dba VenonatRBBackpic
	assert_table_length NUM_VENONAT_FORMS

VenomothPicPointers::
; entries correspond to Venomoth's forms, two apiece
	table_width 3 * 2
	dba VenomothFrontpic
	dba VenomothBackpic
	dba VenomothRBFrontpic
	dba VenomothRBBackpic
	assert_table_length NUM_VENOMOTH_FORMS

LaprasPicPointers::
; entries correspond to Lapras's forms, two apiece
	table_width 3 * 2
	dba LaprasFrontpic
	dba LaprasBackpic
	dba LaprasRBFrontpic
	dba LaprasRBBackpic
	assert_table_length NUM_LAPRAS_FORMS

FarfetchDPicPointers::
; entries correspond to Farfetch'd's forms, two apiece
	table_width 3 * 2
	dba FarfetchDFrontpic
	dba FarfetchDBackpic
	dba FarfetchDRBFrontpic
	dba FarfetchDRBBackpic
	assert_table_length NUM_FARFETCH_D_FORMS

CubonePicPointers::
; entries correspond to Cubone's forms, two apiece
	table_width 3 * 2
	dba CuboneFrontpic
	dba CuboneBackpic
	dba CuboneRBFrontpic
	dba CuboneRBBackpic
	assert_table_length NUM_CUBONE_FORMS

MarowakPicPointers::
; entries correspond to Marowak's forms, two apiece
	table_width 3 * 2
	dba MarowakFrontpic
	dba MarowakBackpic
	dba MarowakRBFrontpic
	dba MarowakRBBackpic
	assert_table_length NUM_MAROWAK_FORMS

ExeggcutePicPointers::
; entries correspond to Exeggcute's forms, two apiece
	table_width 3 * 2
	dba ExeggcuteFrontpic
	dba ExeggcuteBackpic
	dba ExeggcuteRBFrontpic
	dba ExeggcuteRBBackpic
	assert_table_length NUM_EXEGGCUTE_FORMS

ExeggutorPicPointers::
; entries correspond to Exeggutor's forms, two apiece
	table_width 3 * 2
	dba ExeggutorFrontpic
	dba ExeggutorBackpic
	dba ExeggutorRBFrontpic
	dba ExeggutorRBBackpic
	assert_table_length NUM_EXEGGUTOR_FORMS

DratiniPicPointers::
; entries correspond to Dratini's forms, two apiece
	table_width 3 * 2
	dba DratiniFrontpic
	dba DratiniBackpic
	dba DratiniRBFrontpic
	dba DratiniRBBackpic
	assert_table_length NUM_DRATINI_FORMS

DragonairPicPointers::
; entries correspond to Dragonair's forms, two apiece
	table_width 3 * 2
	dba DragonairFrontpic
	dba DragonairBackpic
	dba DragonairRBFrontpic
	dba DragonairRBBackpic
	assert_table_length NUM_DRAGONAIR_FORMS

DragonitePicPointers::
; entries correspond to Dragonite's forms, two apiece
	table_width 3 * 2
	dba DragoniteFrontpic
	dba DragoniteBackpic
	dba DragoniteRBFrontpic
	dba DragoniteRBBackpic
	assert_table_length NUM_DRAGONITE_FORMS

PichuPicPointers::
; entries correspond to Pichu's forms, two apiece
	table_width 3 * 2
	dba PichuFrontpic
	dba PichuBackpic
	dba PichuFrontpic
	dba PichuBackpic ; looks plain
	dba PichuFrontpic
	dba PichuBackpic ; looks plain
	dba PichuBetaFrontpic
	dba PichuBetaBackpic
	assert_table_length NUM_PICHU_FORMS

RaichuPicPointers::
; entries correspond to Raichu's forms, two apiece
	table_width 3 * 2
	dba RaichuFrontpic
	dba RaichuBackpic
	dba RaichuFrontpic
	dba RaichuBackpic ; looks plain
	dba RaichuFrontpic
	dba RaichuBackpic ; looks plain
	dba RaichuRBFrontpic
	dba RaichuRBBackpic
	assert_table_length NUM_RAICHU_FORMS

TeddiursaPicPointers::
; entries correspond to Teddiursa's forms, two apiece
	table_width 3 * 2
	dba TeddiursaFrontpic
	dba TeddiursaBackpic
	dba TeddiursaCircusFrontpic
	dba TeddiursaCircusBackpic
	assert_table_length NUM_TEDDIURSA_FORMS

UrsaringPicPointers::
; entries correspond to Ursaring's forms, two apiece
	table_width 3 * 2
	dba UrsaringFrontpic
	dba UrsaringBackpic
	dba UrsaringCircusFrontpic
	dba UrsaringCircusBackpic
	assert_table_length NUM_URSARING_FORMS

SuicunePicPointers::
; entries correspond to Suicune's forms, two apiece
	table_width 3 * 2
	dba SuicuneFrontpic
	dba SuicuneBackpic
	dba SuicuneDittoFrontpic
	dba SuicuneBackpic ; shares Suicune's back, drawn in the form's colours
	assert_table_length NUM_SUICUNE_FORMS

TogepiPicPointers::
; entries correspond to Togepi's forms, two apiece
	table_width 3 * 2
	dba TogepiFrontpic
	dba TogepiBackpic
	dba TogepiElekidFrontpic
	dba TogepiElekidBackpic
	assert_table_length NUM_TOGEPI_FORMS

TogeticPicPointers::
; entries correspond to Togetic's forms, two apiece
	table_width 3 * 2
	dba TogeticFrontpic
	dba TogeticBackpic
	dba TogeticElekidFrontpic
	dba TogeticElekidBackpic
	assert_table_length NUM_TOGETIC_FORMS

CleffaPicPointers::
; entries correspond to Cleffa's forms, two apiece
	table_width 3 * 2
	dba CleffaFrontpic
	dba CleffaBackpic
	dba CleffaBetaFrontpic
	dba CleffaBetaBackpic
	assert_table_length NUM_CLEFFA_FORMS

ClefairyPicPointers::
; entries correspond to Clefairy's forms, two apiece
	table_width 3 * 2
	dba ClefairyFrontpic
	dba ClefairyBackpic
	dba ClefairyRBFrontpic
	dba ClefairyRBBackpic
	assert_table_length NUM_CLEFAIRY_FORMS

ClefablePicPointers::
; entries correspond to Clefable's forms, two apiece
	table_width 3 * 2
	dba ClefableFrontpic
	dba ClefableBackpic
	dba ClefableRBFrontpic
	dba ClefableRBBackpic
	assert_table_length NUM_CLEFABLE_FORMS

SmoochumPicPointers::
; entries correspond to Smoochum's forms, two apiece
	table_width 3 * 2
	dba SmoochumFrontpic
	dba SmoochumBackpic
	dba SmoochumBetaFrontpic
	dba SmoochumBetaBackpic
	assert_table_length NUM_SMOOCHUM_FORMS

JynxPicPointers::
; entries correspond to Jynx's forms, two apiece
	table_width 3 * 2
	dba JynxFrontpic
	dba JynxBackpic
	dba JynxRBFrontpic
	dba JynxRBBackpic
	assert_table_length NUM_JYNX_FORMS

MagbyPicPointers::
; entries correspond to Magby's forms, two apiece
	table_width 3 * 2
	dba MagbyFrontpic
	dba MagbyBackpic
	dba MagbyBetaFrontpic
	dba MagbyBetaBackpic
	assert_table_length NUM_MAGBY_FORMS

MagmarPicPointers::
; entries correspond to Magmar's forms, two apiece
	table_width 3 * 2
	dba MagmarFrontpic
	dba MagmarBackpic
	dba MagmarRBFrontpic
	dba MagmarRBBackpic
	assert_table_length NUM_MAGMAR_FORMS

ElekidPicPointers::
; entries correspond to Elekid's forms, two apiece
	table_width 3 * 2
	dba ElekidFrontpic
	dba ElekidBackpic
	dba ElekidBetaFrontpic
	dba ElekidBetaBackpic
	assert_table_length NUM_ELEKID_FORMS

ElectabuzzPicPointers::
; entries correspond to Electabuzz's forms, two apiece
	table_width 3 * 2
	dba ElectabuzzFrontpic
	dba ElectabuzzBackpic
	dba ElectabuzzRBFrontpic
	dba ElectabuzzRBBackpic
	assert_table_length NUM_ELECTABUZZ_FORMS

TyroguePicPointers::
; entries correspond to Tyrogue's forms, two apiece
	table_width 3 * 2
	dba TyrogueFrontpic
	dba TyrogueBackpic
	dba TyrogueBetaFrontpic
	dba TyrogueBetaBackpic
	assert_table_length NUM_TYROGUE_FORMS

HitmonleePicPointers::
; entries correspond to Hitmonlee's forms, two apiece
	table_width 3 * 2
	dba HitmonleeFrontpic
	dba HitmonleeBackpic
	dba HitmonleeRBFrontpic
	dba HitmonleeRBBackpic
	assert_table_length NUM_HITMONLEE_FORMS

HitmonchanPicPointers::
; entries correspond to Hitmonchan's forms, two apiece
	table_width 3 * 2
	dba HitmonchanFrontpic
	dba HitmonchanBackpic
	dba HitmonchanRBFrontpic
	dba HitmonchanRBBackpic
	assert_table_length NUM_HITMONCHAN_FORMS

HitmontopPicPointers::
; entries correspond to Hitmontop's forms, two apiece
	table_width 3 * 2
	dba HitmontopFrontpic
	dba HitmontopBackpic
	dba HitmontopBetaFrontpic
	dba HitmontopBetaBackpic
	assert_table_length NUM_HITMONTOP_FORMS

BulbasaurPicPointers::
; entries correspond to Bulbasaur's forms, two apiece
	table_width 3 * 2
	dba BulbasaurFrontpic
	dba BulbasaurBackpic
	dba BulbasaurRBFrontpic
	dba BulbasaurRBBackpic
	assert_table_length NUM_BULBASAUR_FORMS

IvysaurPicPointers::
; entries correspond to Ivysaur's forms, two apiece
	table_width 3 * 2
	dba IvysaurFrontpic
	dba IvysaurBackpic
	dba IvysaurRBFrontpic
	dba IvysaurRBBackpic
	assert_table_length NUM_IVYSAUR_FORMS

VenusaurPicPointers::
; entries correspond to Venusaur's forms, two apiece
	table_width 3 * 2
	dba VenusaurFrontpic
	dba VenusaurBackpic
	dba VenusaurRBFrontpic
	dba VenusaurRBBackpic
	assert_table_length NUM_VENUSAUR_FORMS

CharmanderPicPointers::
; entries correspond to Charmander's forms, two apiece
	table_width 3 * 2
	dba CharmanderFrontpic
	dba CharmanderBackpic
	dba CharmanderFrontpic
	dba CharmanderBackpic
	dba CharmanderRBFrontpic
	dba CharmanderRBBackpic
	assert_table_length NUM_CHARMANDER_FORMS

SquirtlePicPointers::
; entries correspond to Squirtle's forms, two apiece
	table_width 3 * 2
	dba SquirtleFrontpic
	dba SquirtleBackpic
	dba SquirtleRBFrontpic
	dba SquirtleRBBackpic
	assert_table_length NUM_SQUIRTLE_FORMS

WartortlePicPointers::
; entries correspond to Wartortle's forms, two apiece
	table_width 3 * 2
	dba WartortleFrontpic
	dba WartortleBackpic
	dba WartortleRBFrontpic
	dba WartortleRBBackpic
	assert_table_length NUM_WARTORTLE_FORMS

BlastoisePicPointers::
; entries correspond to Blastoise's forms, two apiece
	table_width 3 * 2
	dba BlastoiseFrontpic
	dba BlastoiseBackpic
	dba BlastoiseRBFrontpic
	dba BlastoiseRBBackpic
	assert_table_length NUM_BLASTOISE_FORMS

CaterpiePicPointers::
; entries correspond to Caterpie's forms, two apiece
	table_width 3 * 2
	dba CaterpieFrontpic
	dba CaterpieBackpic
	dba CaterpieRBFrontpic
	dba CaterpieRBBackpic
	assert_table_length NUM_CATERPIE_FORMS

MetapodPicPointers::
; entries correspond to Metapod's forms, two apiece
	table_width 3 * 2
	dba MetapodFrontpic
	dba MetapodBackpic
	dba MetapodRBFrontpic
	dba MetapodRBBackpic
	assert_table_length NUM_METAPOD_FORMS

ButterfreePicPointers::
; entries correspond to Butterfree's forms, two apiece
	table_width 3 * 2
	dba ButterfreeFrontpic
	dba ButterfreeBackpic
	dba ButterfreeRBFrontpic
	dba ButterfreeRBBackpic
	assert_table_length NUM_BUTTERFREE_FORMS

WeedlePicPointers::
; entries correspond to Weedle's forms, two apiece
	table_width 3 * 2
	dba WeedleFrontpic
	dba WeedleBackpic
	dba WeedleRBFrontpic
	dba WeedleRBBackpic
	assert_table_length NUM_WEEDLE_FORMS

KakunaPicPointers::
; entries correspond to Kakuna's forms, two apiece
	table_width 3 * 2
	dba KakunaFrontpic
	dba KakunaBackpic
	dba KakunaRBFrontpic
	dba KakunaRBBackpic
	assert_table_length NUM_KAKUNA_FORMS

BeedrillPicPointers::
; entries correspond to Beedrill's forms, two apiece
	table_width 3 * 2
	dba BeedrillFrontpic
	dba BeedrillBackpic
	dba BeedrillRBFrontpic
	dba BeedrillRBBackpic
	assert_table_length NUM_BEEDRILL_FORMS

PidgeyPicPointers::
; entries correspond to Pidgey's forms, two apiece
	table_width 3 * 2
	dba PidgeyFrontpic
	dba PidgeyBackpic
	dba PidgeyRBFrontpic
	dba PidgeyRBBackpic
	assert_table_length NUM_PIDGEY_FORMS

PidgeottoPicPointers::
; entries correspond to Pidgeotto's forms, two apiece
	table_width 3 * 2
	dba PidgeottoFrontpic
	dba PidgeottoBackpic
	dba PidgeottoRBFrontpic
	dba PidgeottoRBBackpic
	assert_table_length NUM_PIDGEOTTO_FORMS

PidgeotPicPointers::
; entries correspond to Pidgeot's forms, two apiece
	table_width 3 * 2
	dba PidgeotFrontpic
	dba PidgeotBackpic
	dba PidgeotRBFrontpic
	dba PidgeotRBBackpic
	assert_table_length NUM_PIDGEOT_FORMS

RattataPicPointers::
; entries correspond to Rattata's forms, two apiece
	table_width 3 * 2
	dba RattataFrontpic
	dba RattataBackpic
	dba RattataRBFrontpic
	dba RattataRBBackpic
	assert_table_length NUM_RATTATA_FORMS

RaticatePicPointers::
; entries correspond to Raticate's forms, two apiece
	table_width 3 * 2
	dba RaticateFrontpic
	dba RaticateBackpic
	dba RaticateRBFrontpic
	dba RaticateRBBackpic
	assert_table_length NUM_RATICATE_FORMS

SpearowPicPointers::
; entries correspond to Spearow's forms, two apiece
	table_width 3 * 2
	dba SpearowFrontpic
	dba SpearowBackpic
	dba SpearowRBFrontpic
	dba SpearowRBBackpic
	assert_table_length NUM_SPEAROW_FORMS

FearowPicPointers::
; entries correspond to Fearow's forms, two apiece
	table_width 3 * 2
	dba FearowFrontpic
	dba FearowBackpic
	dba FearowRBFrontpic
	dba FearowRBBackpic
	assert_table_length NUM_FEAROW_FORMS

EkansPicPointers::
; entries correspond to Ekans's forms, two apiece
	table_width 3 * 2
	dba EkansFrontpic
	dba EkansBackpic
	dba EkansFrontpic
	dba EkansBackpic
	dba EkansRBFrontpic
	dba EkansRBBackpic
	assert_table_length NUM_EKANS_FORMS

SandshrewPicPointers::
; entries correspond to Sandshrew's forms, two apiece
	table_width 3 * 2
	dba SandshrewFrontpic
	dba SandshrewBackpic
	dba SandshrewRBFrontpic
	dba SandshrewRBBackpic
	assert_table_length NUM_SANDSHREW_FORMS

SandslashPicPointers::
; entries correspond to Sandslash's forms, two apiece
	table_width 3 * 2
	dba SandslashFrontpic
	dba SandslashBackpic
	dba SandslashRBFrontpic
	dba SandslashRBBackpic
	assert_table_length NUM_SANDSLASH_FORMS

VulpixPicPointers::
; entries correspond to Vulpix's forms, two apiece
	table_width 3 * 2
	dba VulpixFrontpic
	dba VulpixBackpic
	dba VulpixRBFrontpic
	dba VulpixRBBackpic
	assert_table_length NUM_VULPIX_FORMS

NinetalesPicPointers::
; entries correspond to Ninetales's forms, two apiece
	table_width 3 * 2
	dba NinetalesFrontpic
	dba NinetalesBackpic
	dba NinetalesRBFrontpic
	dba NinetalesRBBackpic
	assert_table_length NUM_NINETALES_FORMS

OddishPicPointers::
; entries correspond to Oddish's forms, two apiece
	table_width 3 * 2
	dba OddishFrontpic
	dba OddishBackpic
	dba OddishRBFrontpic
	dba OddishRBBackpic
	assert_table_length NUM_ODDISH_FORMS

GloomPicPointers::
; entries correspond to Gloom's forms, two apiece
	table_width 3 * 2
	dba GloomFrontpic
	dba GloomBackpic
	dba GloomRBFrontpic
	dba GloomRBBackpic
	assert_table_length NUM_GLOOM_FORMS

VileplumePicPointers::
; entries correspond to Vileplume's forms, two apiece
	table_width 3 * 2
	dba VileplumeFrontpic
	dba VileplumeBackpic
	dba VileplumeRBFrontpic
	dba VileplumeRBBackpic
	assert_table_length NUM_VILEPLUME_FORMS

ParasPicPointers::
; entries correspond to Paras's forms, two apiece
	table_width 3 * 2
	dba ParasFrontpic
	dba ParasBackpic
	dba ParasRBFrontpic
	dba ParasRBBackpic
	assert_table_length NUM_PARAS_FORMS

ParasectPicPointers::
; entries correspond to Parasect's forms, two apiece
	table_width 3 * 2
	dba ParasectFrontpic
	dba ParasectBackpic
	dba ParasectRBFrontpic
	dba ParasectRBBackpic
	assert_table_length NUM_PARASECT_FORMS

DiglettPicPointers::
; entries correspond to Diglett's forms, two apiece
	table_width 3 * 2
	dba DiglettFrontpic
	dba DiglettBackpic
	dba DiglettRBFrontpic
	dba DiglettRBBackpic
	assert_table_length NUM_DIGLETT_FORMS

DugtrioPicPointers::
; entries correspond to Dugtrio's forms, two apiece
	table_width 3 * 2
	dba DugtrioFrontpic
	dba DugtrioBackpic
	dba DugtrioRBFrontpic
	dba DugtrioRBBackpic
	assert_table_length NUM_DUGTRIO_FORMS

MeowthPicPointers::
; entries correspond to Meowth's forms, two apiece
	table_width 3 * 2
	dba MeowthFrontpic
	dba MeowthBackpic
	dba MeowthRBFrontpic
	dba MeowthRBBackpic
	assert_table_length NUM_MEOWTH_FORMS

PersianPicPointers::
; entries correspond to Persian's forms, two apiece
	table_width 3 * 2
	dba PersianFrontpic
	dba PersianBackpic
	dba PersianRBFrontpic
	dba PersianRBBackpic
	assert_table_length NUM_PERSIAN_FORMS

MankeyPicPointers::
; entries correspond to Mankey's forms, two apiece
	table_width 3 * 2
	dba MankeyFrontpic
	dba MankeyBackpic
	dba MankeyRBFrontpic
	dba MankeyRBBackpic
	assert_table_length NUM_MANKEY_FORMS

PrimeapePicPointers::
; entries correspond to Primeape's forms, two apiece
	table_width 3 * 2
	dba PrimeapeFrontpic
	dba PrimeapeBackpic
	dba PrimeapeRBFrontpic
	dba PrimeapeRBBackpic
	assert_table_length NUM_PRIMEAPE_FORMS

GrowlithePicPointers::
; entries correspond to Growlithe's forms, two apiece
	table_width 3 * 2
	dba GrowlitheFrontpic
	dba GrowlitheBackpic
	dba GrowlitheRBFrontpic
	dba GrowlitheRBBackpic
	assert_table_length NUM_GROWLITHE_FORMS

ArcaninePicPointers::
; entries correspond to Arcanine's forms, two apiece
	table_width 3 * 2
	dba ArcanineFrontpic
	dba ArcanineBackpic
	dba ArcanineRBFrontpic
	dba ArcanineRBBackpic
	assert_table_length NUM_ARCANINE_FORMS

PoliwagPicPointers::
; entries correspond to Poliwag's forms, two apiece
	table_width 3 * 2
	dba PoliwagFrontpic
	dba PoliwagBackpic
	dba PoliwagRBFrontpic
	dba PoliwagRBBackpic
	assert_table_length NUM_POLIWAG_FORMS

PoliwhirlPicPointers::
; entries correspond to Poliwhirl's forms, two apiece
	table_width 3 * 2
	dba PoliwhirlFrontpic
	dba PoliwhirlBackpic
	dba PoliwhirlRBFrontpic
	dba PoliwhirlRBBackpic
	assert_table_length NUM_POLIWHIRL_FORMS

PoliwrathPicPointers::
; entries correspond to Poliwrath's forms, two apiece
	table_width 3 * 2
	dba PoliwrathFrontpic
	dba PoliwrathBackpic
	dba PoliwrathRBFrontpic
	dba PoliwrathRBBackpic
	assert_table_length NUM_POLIWRATH_FORMS

AbraPicPointers::
; entries correspond to Abra's forms, two apiece
	table_width 3 * 2
	dba AbraFrontpic
	dba AbraBackpic
	dba AbraRBFrontpic
	dba AbraRBBackpic
	assert_table_length NUM_ABRA_FORMS

KadabraPicPointers::
; entries correspond to Kadabra's forms, two apiece
	table_width 3 * 2
	dba KadabraFrontpic
	dba KadabraBackpic
	dba KadabraRBFrontpic
	dba KadabraRBBackpic
	assert_table_length NUM_KADABRA_FORMS

AlakazamPicPointers::
; entries correspond to Alakazam's forms, two apiece
	table_width 3 * 2
	dba AlakazamFrontpic
	dba AlakazamBackpic
	dba AlakazamRBFrontpic
	dba AlakazamRBBackpic
	assert_table_length NUM_ALAKAZAM_FORMS

BellsproutPicPointers::
; entries correspond to Bellsprout's forms, two apiece
	table_width 3 * 2
	dba BellsproutFrontpic
	dba BellsproutBackpic
	dba BellsproutRBFrontpic
	dba BellsproutRBBackpic
	assert_table_length NUM_BELLSPROUT_FORMS

WeepinbellPicPointers::
; entries correspond to Weepinbell's forms, two apiece
	table_width 3 * 2
	dba WeepinbellFrontpic
	dba WeepinbellBackpic
	dba WeepinbellRBFrontpic
	dba WeepinbellRBBackpic
	assert_table_length NUM_WEEPINBELL_FORMS

VictreebelPicPointers::
; entries correspond to Victreebel's forms, two apiece
	table_width 3 * 2
	dba VictreebelFrontpic
	dba VictreebelBackpic
	dba VictreebelRBFrontpic
	dba VictreebelRBBackpic
	assert_table_length NUM_VICTREEBEL_FORMS

PonytaPicPointers::
; entries correspond to Ponyta's forms, two apiece
	table_width 3 * 2
	dba PonytaFrontpic
	dba PonytaBackpic
	dba PonytaRBFrontpic
	dba PonytaRBBackpic
	assert_table_length NUM_PONYTA_FORMS

RapidashPicPointers::
; entries correspond to Rapidash's forms, two apiece
	table_width 3 * 2
	dba RapidashFrontpic
	dba RapidashBackpic
	dba RapidashRBFrontpic
	dba RapidashRBBackpic
	assert_table_length NUM_RAPIDASH_FORMS

SlowpokePicPointers::
; entries correspond to Slowpoke's forms, two apiece
	table_width 3 * 2
	dba SlowpokeFrontpic
	dba SlowpokeBackpic
	dba SlowpokeRBFrontpic
	dba SlowpokeRBBackpic
	assert_table_length NUM_SLOWPOKE_FORMS

SlowbroPicPointers::
; entries correspond to Slowbro's forms, two apiece
	table_width 3 * 2
	dba SlowbroFrontpic
	dba SlowbroBackpic
	dba SlowbroRBFrontpic
	dba SlowbroRBBackpic
	assert_table_length NUM_SLOWBRO_FORMS

MagnemitePicPointers::
; entries correspond to Magnemite's forms, two apiece
	table_width 3 * 2
	dba MagnemiteFrontpic
	dba MagnemiteBackpic
	dba MagnemiteRBFrontpic
	dba MagnemiteRBBackpic
	assert_table_length NUM_MAGNEMITE_FORMS

MagnetonPicPointers::
; entries correspond to Magneton's forms, two apiece
	table_width 3 * 2
	dba MagnetonFrontpic
	dba MagnetonBackpic
	dba MagnetonRBFrontpic
	dba MagnetonRBBackpic
	assert_table_length NUM_MAGNETON_FORMS

DoduoPicPointers::
; entries correspond to Doduo's forms, two apiece
	table_width 3 * 2
	dba DoduoFrontpic
	dba DoduoBackpic
	dba DoduoRBFrontpic
	dba DoduoRBBackpic
	assert_table_length NUM_DODUO_FORMS

DodrioPicPointers::
; entries correspond to Dodrio's forms, two apiece
	table_width 3 * 2
	dba DodrioFrontpic
	dba DodrioBackpic
	dba DodrioRBFrontpic
	dba DodrioRBBackpic
	assert_table_length NUM_DODRIO_FORMS

SeelPicPointers::
; entries correspond to Seel's forms, two apiece
	table_width 3 * 2
	dba SeelFrontpic
	dba SeelBackpic
	dba SeelRBFrontpic
	dba SeelRBBackpic
	assert_table_length NUM_SEEL_FORMS

DewgongPicPointers::
; entries correspond to Dewgong's forms, two apiece
	table_width 3 * 2
	dba DewgongFrontpic
	dba DewgongBackpic
	dba DewgongRBFrontpic
	dba DewgongRBBackpic
	assert_table_length NUM_DEWGONG_FORMS

GrimerPicPointers::
; entries correspond to Grimer's forms, two apiece
	table_width 3 * 2
	dba GrimerFrontpic
	dba GrimerBackpic
	dba GrimerRBFrontpic
	dba GrimerRBBackpic
	assert_table_length NUM_GRIMER_FORMS

MukPicPointers::
; entries correspond to Muk's forms, two apiece
	table_width 3 * 2
	dba MukFrontpic
	dba MukBackpic
	dba MukRBFrontpic
	dba MukRBBackpic
	assert_table_length NUM_MUK_FORMS

OnixPicPointers::
; entries correspond to Onix's forms, two apiece
	table_width 3 * 2
	dba OnixFrontpic
	dba OnixBackpic
	dba OnixRBFrontpic
	dba OnixRBBackpic
	assert_table_length NUM_ONIX_FORMS

DrowzeePicPointers::
; entries correspond to Drowzee's forms, two apiece
	table_width 3 * 2
	dba DrowzeeFrontpic
	dba DrowzeeBackpic
	dba DrowzeeRBFrontpic
	dba DrowzeeRBBackpic
	assert_table_length NUM_DROWZEE_FORMS

HypnoPicPointers::
; entries correspond to Hypno's forms, two apiece
	table_width 3 * 2
	dba HypnoFrontpic
	dba HypnoBackpic
	dba HypnoRBFrontpic
	dba HypnoRBBackpic
	assert_table_length NUM_HYPNO_FORMS

KrabbyPicPointers::
; entries correspond to Krabby's forms, two apiece
	table_width 3 * 2
	dba KrabbyFrontpic
	dba KrabbyBackpic
	dba KrabbyRBFrontpic
	dba KrabbyRBBackpic
	assert_table_length NUM_KRABBY_FORMS

KinglerPicPointers::
; entries correspond to Kingler's forms, two apiece
	table_width 3 * 2
	dba KinglerFrontpic
	dba KinglerBackpic
	dba KinglerRBFrontpic
	dba KinglerRBBackpic
	assert_table_length NUM_KINGLER_FORMS

VoltorbPicPointers::
; entries correspond to Voltorb's forms, two apiece
	table_width 3 * 2
	dba VoltorbFrontpic
	dba VoltorbBackpic
	dba VoltorbFrontpic
	dba VoltorbBackpic
	dba VoltorbRBFrontpic
	dba VoltorbRBBackpic
	assert_table_length NUM_VOLTORB_FORMS

LickitungPicPointers::
; entries correspond to Lickitung's forms, two apiece
	table_width 3 * 2
	dba LickitungFrontpic
	dba LickitungBackpic
	dba LickitungRBFrontpic
	dba LickitungRBBackpic
	assert_table_length NUM_LICKITUNG_FORMS

ChanseyPicPointers::
; entries correspond to Chansey's forms, two apiece
	table_width 3 * 2
	dba ChanseyFrontpic
	dba ChanseyBackpic
	dba ChanseyRBFrontpic
	dba ChanseyRBBackpic
	assert_table_length NUM_CHANSEY_FORMS

TangelaPicPointers::
; entries correspond to Tangela's forms, two apiece
	table_width 3 * 2
	dba TangelaFrontpic
	dba TangelaBackpic
	dba TangelaRBFrontpic
	dba TangelaRBBackpic
	assert_table_length NUM_TANGELA_FORMS

GoldeenPicPointers::
; entries correspond to Goldeen's forms, two apiece
	table_width 3 * 2
	dba GoldeenFrontpic
	dba GoldeenBackpic
	dba GoldeenRBFrontpic
	dba GoldeenRBBackpic
	assert_table_length NUM_GOLDEEN_FORMS

SeakingPicPointers::
; entries correspond to Seaking's forms, two apiece
	table_width 3 * 2
	dba SeakingFrontpic
	dba SeakingBackpic
	dba SeakingRBFrontpic
	dba SeakingRBBackpic
	assert_table_length NUM_SEAKING_FORMS

MrMimePicPointers::
; entries correspond to Mr. Mime's forms, two apiece
	table_width 3 * 2
	dba MrMimeFrontpic
	dba MrMimeBackpic
	dba MrMimeRBFrontpic
	dba MrMimeRBBackpic
	assert_table_length NUM_MR__MIME_FORMS

ScytherPicPointers::
; entries correspond to Scyther's forms, two apiece
	table_width 3 * 2
	dba ScytherFrontpic
	dba ScytherBackpic
	dba ScytherFrontpic
	dba ScytherBackpic
	dba ScytherFrontpic
	dba ScytherBackpic
	dba ScytherRBFrontpic
	dba ScytherRBBackpic
	assert_table_length NUM_SCYTHER_FORMS

PinsirPicPointers::
; entries correspond to Pinsir's forms, two apiece
	table_width 3 * 2
	dba PinsirFrontpic
	dba PinsirBackpic
	dba PinsirFrontpic
	dba PinsirBackpic
	dba PinsirFrontpic
	dba PinsirBackpic
	dba PinsirRBFrontpic
	dba PinsirRBBackpic
	assert_table_length NUM_PINSIR_FORMS

TaurosPicPointers::
; entries correspond to Tauros's forms, two apiece
	table_width 3 * 2
	dba TaurosFrontpic
	dba TaurosBackpic
	dba TaurosRBFrontpic
	dba TaurosRBBackpic
	assert_table_length NUM_TAUROS_FORMS

DittoPicPointers::
; entries correspond to Ditto's forms, two apiece
	table_width 3 * 2
	dba DittoFrontpic
	dba DittoBackpic
	dba DittoRBFrontpic
	dba DittoRBBackpic
	assert_table_length NUM_DITTO_FORMS

EeveePicPointers::
; entries correspond to Eevee's forms, two apiece
	table_width 3 * 2
	dba EeveeFrontpic
	dba EeveeBackpic
	dba EeveeRBFrontpic
	dba EeveeRBBackpic
	assert_table_length NUM_EEVEE_FORMS

VaporeonPicPointers::
; entries correspond to Vaporeon's forms, two apiece
	table_width 3 * 2
	dba VaporeonFrontpic
	dba VaporeonBackpic
	dba VaporeonRBFrontpic
	dba VaporeonRBBackpic
	assert_table_length NUM_VAPOREON_FORMS

JolteonPicPointers::
; entries correspond to Jolteon's forms, two apiece
	table_width 3 * 2
	dba JolteonFrontpic
	dba JolteonBackpic
	dba JolteonRBFrontpic
	dba JolteonRBBackpic
	assert_table_length NUM_JOLTEON_FORMS

FlareonPicPointers::
; entries correspond to Flareon's forms, two apiece
	table_width 3 * 2
	dba FlareonFrontpic
	dba FlareonBackpic
	dba FlareonRBFrontpic
	dba FlareonRBBackpic
	assert_table_length NUM_FLAREON_FORMS

PorygonPicPointers::
; entries correspond to Porygon's forms, two apiece
	table_width 3 * 2
	dba PorygonFrontpic
	dba PorygonBackpic
	dba PorygonRBFrontpic
	dba PorygonRBBackpic
	assert_table_length NUM_PORYGON_FORMS

OmanytePicPointers::
; entries correspond to Omanyte's forms, two apiece
	table_width 3 * 2
	dba OmanyteFrontpic
	dba OmanyteBackpic
	dba OmanyteRBFrontpic
	dba OmanyteRBBackpic
	assert_table_length NUM_OMANYTE_FORMS

OmastarPicPointers::
; entries correspond to Omastar's forms, two apiece
	table_width 3 * 2
	dba OmastarFrontpic
	dba OmastarBackpic
	dba OmastarRBFrontpic
	dba OmastarRBBackpic
	assert_table_length NUM_OMASTAR_FORMS

KabutoPicPointers::
; entries correspond to Kabuto's forms, two apiece
	table_width 3 * 2
	dba KabutoFrontpic
	dba KabutoBackpic
	dba KabutoRBFrontpic
	dba KabutoRBBackpic
	assert_table_length NUM_KABUTO_FORMS

KabutopsPicPointers::
; entries correspond to Kabutops's forms, two apiece
	table_width 3 * 2
	dba KabutopsFrontpic
	dba KabutopsBackpic
	dba KabutopsRBFrontpic
	dba KabutopsRBBackpic
	assert_table_length NUM_KABUTOPS_FORMS

ArticunoPicPointers::
; entries correspond to Articuno's forms, two apiece
	table_width 3 * 2
	dba ArticunoFrontpic
	dba ArticunoBackpic
	dba ArticunoRBFrontpic
	dba ArticunoRBBackpic
	assert_table_length NUM_ARTICUNO_FORMS

ZapdosPicPointers::
; entries correspond to Zapdos's forms, two apiece
	table_width 3 * 2
	dba ZapdosFrontpic
	dba ZapdosBackpic
	dba ZapdosRBFrontpic
	dba ZapdosRBBackpic
	assert_table_length NUM_ZAPDOS_FORMS

MoltresPicPointers::
; entries correspond to Moltres's forms, two apiece
	table_width 3 * 2
	dba MoltresFrontpic
	dba MoltresBackpic
	dba MoltresRBFrontpic
	dba MoltresRBBackpic
	assert_table_length NUM_MOLTRES_FORMS

MewtwoPicPointers::
; entries correspond to Mewtwo's forms, two apiece
	table_width 3 * 2
	dba MewtwoFrontpic
	dba MewtwoBackpic
	dba MewtwoRBFrontpic
	dba MewtwoRBBackpic
	assert_table_length NUM_MEWTWO_FORMS

MewPicPointers::
; entries correspond to Mew's forms, two apiece
	table_width 3 * 2
	dba MewFrontpic
	dba MewBackpic
	dba MewRBFrontpic
	dba MewRBBackpic
	assert_table_length NUM_MEW_FORMS

BellossomPicPointers::
; entries correspond to Bellossom's forms, two apiece
	table_width 3 * 2
	dba BellossomFrontpic
	dba BellossomBackpic
	dba BellossomBetaFrontpic
	dba BellossomBetaBackpic
	assert_table_length NUM_BELLOSSOM_FORMS

PolitoedPicPointers::
; entries correspond to Politoed's forms, two apiece
	table_width 3 * 2
	dba PolitoedFrontpic
	dba PolitoedBackpic
	dba PolitoedBetaFrontpic
	dba PolitoedBetaBackpic
	assert_table_length NUM_POLITOED_FORMS

SlowkingPicPointers::
; entries correspond to Slowking's forms, two apiece
	table_width 3 * 2
	dba SlowkingFrontpic
	dba SlowkingBackpic
	dba SlowkingBetaFrontpic
	dba SlowkingBetaBackpic
	assert_table_length NUM_SLOWKING_FORMS

SteelixPicPointers::
; entries correspond to Steelix's forms, two apiece
	table_width 3 * 2
	dba SteelixFrontpic
	dba SteelixBackpic
	dba SteelixBetaFrontpic
	dba SteelixBetaBackpic
	assert_table_length NUM_STEELIX_FORMS

ScizorPicPointers::
; entries correspond to Scizor's forms, two apiece
	table_width 3 * 2
	dba ScizorFrontpic
	dba ScizorBackpic
	dba ScizorFrontpic
	dba ScizorBackpic
	dba ScizorFrontpic
	dba ScizorBackpic
	dba ScizorBetaFrontpic
	dba ScizorBetaBackpic
	assert_table_length NUM_SCIZOR_FORMS

BlisseyPicPointers::
; entries correspond to Blissey's forms, two apiece
	table_width 3 * 2
	dba BlisseyFrontpic
	dba BlisseyBackpic
	dba BlisseyBetaFrontpic
	dba BlisseyBetaBackpic
	assert_table_length NUM_BLISSEY_FORMS

EspeonPicPointers::
; entries correspond to Espeon's forms, two apiece
	table_width 3 * 2
	dba EspeonFrontpic
	dba EspeonBackpic
	dba EspeonBetaFrontpic
	dba EspeonBetaBackpic
	assert_table_length NUM_ESPEON_FORMS

UmbreonPicPointers::
; entries correspond to Umbreon's forms, two apiece
	table_width 3 * 2
	dba UmbreonFrontpic
	dba UmbreonBackpic
	dba UmbreonBetaFrontpic
	dba UmbreonBetaBackpic
	assert_table_length NUM_UMBREON_FORMS

Porygon2PicPointers::
; entries correspond to Porygon2's forms, two apiece
	table_width 3 * 2
	dba Porygon2Frontpic
	dba Porygon2Backpic
	dba Porygon2BetaFrontpic
	dba Porygon2BetaBackpic
	assert_table_length NUM_PORYGON2_FORMS
