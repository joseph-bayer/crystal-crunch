; Master table for Pokemon frame pointers
; Each entry corresponds to a Pokemon species (indexed by species ID)
; Entries for Pokemon with cosmetic forms point to their form-specific pointer tables
; Entries for Pokemon without cosmetic forms are null (0)
	dw 0					; EGG
	dw 0					; NULL
	dw 0					; NULL
	dw 0					; NULL
CosmeticFormFramePointersTable:
	table_width 2
	dw BulbasaurFramesPointers		; BULBASAUR (01) - has cosmetic forms
	dw IvysaurFramesPointers		; IVYSAUR (02) - has cosmetic forms
	dw VenusaurFramesPointers		; VENUSAUR (03) - has cosmetic forms
	dw CharmanderFramesPointers		; CHARMANDER (04) - has cosmetic forms
	dw CharmeleonFramesPointers		; CHARMELEON (05) - has cosmetic forms
	dw CharizardFramesPointers		; CHARIZARD (06) - has cosmetic forms
	dw SquirtleFramesPointers		; SQUIRTLE (07) - has cosmetic forms
	dw WartortleFramesPointers		; WARTORTLE (08) - has cosmetic forms
	dw BlastoiseFramesPointers		; BLASTOISE (09) - has cosmetic forms
	dw CaterpieFramesPointers		; CATERPIE (0a) - has cosmetic forms
	dw MetapodFramesPointers		; METAPOD (0b) - has cosmetic forms
	dw ButterfreeFramesPointers		; BUTTERFREE (0c) - has cosmetic forms
	dw WeedleFramesPointers		; WEEDLE (0d) - has cosmetic forms
	dw KakunaFramesPointers		; KAKUNA (0e) - has cosmetic forms
	dw BeedrillFramesPointers		; BEEDRILL (0f) - has cosmetic forms
	dw PidgeyFramesPointers		; PIDGEY (10) - has cosmetic forms
	dw PidgeottoFramesPointers		; PIDGEOTTO (11) - has cosmetic forms
	dw PidgeotFramesPointers		; PIDGEOT (12) - has cosmetic forms
	dw RattataFramesPointers		; RATTATA (13) - has cosmetic forms
	dw RaticateFramesPointers		; RATICATE (14) - has cosmetic forms
	dw SpearowFramesPointers		; SPEAROW (15) - has cosmetic forms
	dw FearowFramesPointers		; FEAROW (16) - has cosmetic forms
	dw EkansFramesPointers		; EKANS (17) - has cosmetic forms
	dw ArbokFramesPointers		; ARBOK (18) - has cosmetic forms
	dw PikachuFramesPointers		; PIKACHU (19) - has cosmetic forms
	dw RaichuFramesPointers		; RAICHU (1a) - has cosmetic forms
	dw SandshrewFramesPointers		; SANDSHREW (1b) - has cosmetic forms
	dw SandslashFramesPointers		; SANDSLASH (1c) - has cosmetic forms
	dw NidoranFFramesPointers		; NIDORAN_F (1d) - has cosmetic forms
	dw NidorinaFramesPointers		; NIDORINA (1e) - has cosmetic forms
	dw NidoqueenFramesPointers		; NIDOQUEEN (1f) - has cosmetic forms
	dw NidoranMFramesPointers		; NIDORAN_M (20) - has cosmetic forms
	dw NidorinoFramesPointers		; NIDORINO (21) - has cosmetic forms
	dw NidokingFramesPointers		; NIDOKING (22) - has cosmetic forms
	dw ClefairyFramesPointers					; CLEFAIRY (23) - has cosmetic forms
	dw ClefableFramesPointers					; CLEFABLE (24) - has cosmetic forms
	dw VulpixFramesPointers		; VULPIX (25) - has cosmetic forms
	dw NinetalesFramesPointers		; NINETALES (26) - has cosmetic forms
	dw JigglypuffFramesPointers		; JIGGLYPUFF (27) - has cosmetic forms
	dw WigglytuffFramesPointers		; WIGGLYTUFF (28) - has cosmetic forms
	dw ZubatFramesPointers		; ZUBAT (29) - has cosmetic forms
	dw GolbatFramesPointers		; GOLBAT (2a) - has cosmetic forms
	dw OddishFramesPointers		; ODDISH (2b) - has cosmetic forms
	dw GloomFramesPointers		; GLOOM (2c) - has cosmetic forms
	dw VileplumeFramesPointers		; VILEPLUME (2d) - has cosmetic forms
	dw ParasFramesPointers		; PARAS (2e) - has cosmetic forms
	dw ParasectFramesPointers		; PARASECT (2f) - has cosmetic forms
	dw VenonatFramesPointers	; VENONAT (30) - has cosmetic forms
	dw VenomothFramesPointers	; VENOMOTH (31) - has cosmetic forms
	dw DiglettFramesPointers		; DIGLETT (32) - has cosmetic forms
	dw DugtrioFramesPointers		; DUGTRIO (33) - has cosmetic forms
	dw MeowthFramesPointers		; MEOWTH (34) - has cosmetic forms
	dw PersianFramesPointers		; PERSIAN (35) - has cosmetic forms
	dw PsyduckFramesPointers		; PSYDUCK (36) - has cosmetic forms
	dw GolduckFramesPointers		; GOLDUCK (37) - has cosmetic forms
	dw MankeyFramesPointers		; MANKEY (38) - has cosmetic forms
	dw PrimeapeFramesPointers		; PRIMEAPE (39) - has cosmetic forms
	dw GrowlitheFramesPointers		; GROWLITHE (3a) - has cosmetic forms
	dw ArcanineFramesPointers		; ARCANINE (3b) - has cosmetic forms
	dw PoliwagFramesPointers		; POLIWAG (3c) - has cosmetic forms
	dw PoliwhirlFramesPointers		; POLIWHIRL (3d) - has cosmetic forms
	dw PoliwrathFramesPointers		; POLIWRATH (3e) - has cosmetic forms
	dw AbraFramesPointers		; ABRA (3f) - has cosmetic forms
	dw KadabraFramesPointers		; KADABRA (40) - has cosmetic forms
	dw AlakazamFramesPointers		; ALAKAZAM (41) - has cosmetic forms
	dw MachopFramesPointers		; MACHOP (42) - has cosmetic forms
	dw MachokeFramesPointers		; MACHOKE (43) - has cosmetic forms
	dw MachampFramesPointers		; MACHAMP (44) - has cosmetic forms
	dw BellsproutFramesPointers		; BELLSPROUT (45) - has cosmetic forms
	dw WeepinbellFramesPointers		; WEEPINBELL (46) - has cosmetic forms
	dw VictreebelFramesPointers		; VICTREEBEL (47) - has cosmetic forms
	dw TentacoolFramesPointers		; TENTACOOL (48) - has cosmetic forms
	dw TentacruelFramesPointers		; TENTACRUEL (49) - has cosmetic forms
	dw GeodudeFramesPointers		; GEODUDE (4a) - has cosmetic forms
	dw GravelerFramesPointers		; GRAVELER (4b) - has cosmetic forms
	dw GolemFramesPointers		; GOLEM (4c) - has cosmetic forms
	dw PonytaFramesPointers		; PONYTA (4d) - has cosmetic forms
	dw RapidashFramesPointers		; RAPIDASH (4e) - has cosmetic forms
	dw SlowpokeFramesPointers		; SLOWPOKE (4f) - has cosmetic forms
	dw SlowbroFramesPointers		; SLOWBRO (50) - has cosmetic forms
	dw MagnemiteFramesPointers		; MAGNEMITE (51) - has cosmetic forms
	dw MagnetonFramesPointers		; MAGNETON (52) - has cosmetic forms
	dw FarfetchDFramesPointers	; FARFETCHD (53) - has cosmetic forms
	dw DoduoFramesPointers		; DODUO (54) - has cosmetic forms
	dw DodrioFramesPointers		; DODRIO (55) - has cosmetic forms
	dw SeelFramesPointers		; SEEL (56) - has cosmetic forms
	dw DewgongFramesPointers		; DEWGONG (57) - has cosmetic forms
	dw GrimerFramesPointers		; GRIMER (58) - has cosmetic forms
	dw MukFramesPointers		; MUK (59) - has cosmetic forms
	dw ShellderFramesPointers		; SHELLDER (5a) - has cosmetic forms
	dw CloysterFramesPointers		; CLOYSTER (5b) - has cosmetic forms
	dw GastlyFramesPointers		; GASTLY (5c) - has cosmetic forms
	dw HaunterFramesPointers		; HAUNTER (5d) - has cosmetic forms
	dw GengarFramesPointers		; GENGAR (5e) - has cosmetic forms
	dw OnixFramesPointers		; ONIX (5f) - has cosmetic forms
	dw DrowzeeFramesPointers		; DROWZEE (60) - has cosmetic forms
	dw HypnoFramesPointers		; HYPNO (61) - has cosmetic forms
	dw KrabbyFramesPointers		; KRABBY (62) - has cosmetic forms
	dw KinglerFramesPointers		; KINGLER (63) - has cosmetic forms
	dw VoltorbFramesPointers		; VOLTORB (64) - has cosmetic forms
	dw ElectrodeFramesPointers		; ELECTRODE (65) - has cosmetic forms
	dw ExeggcuteFramesPointers	; EXEGGCUTE (66) - has cosmetic forms
	dw ExeggutorFramesPointers	; EXEGGUTOR (67) - has cosmetic forms
	dw CuboneFramesPointers	; CUBONE (68) - has cosmetic forms
	dw MarowakFramesPointers	; MAROWAK (69) - has cosmetic forms
	dw HitmonleeFramesPointers					; HITMONLEE (6a) - has cosmetic forms
	dw HitmonchanFramesPointers					; HITMONCHAN (6b) - has cosmetic forms
	dw LickitungFramesPointers		; LICKITUNG (6c) - has cosmetic forms
	dw KoffingFramesPointers		; KOFFING (6d) - has cosmetic forms
	dw WeezingFramesPointers		; WEEZING (6e) - has cosmetic forms
	dw RhyhornFramesPointers	; RHYHORN (6f) - has cosmetic forms
	dw RhydonFramesPointers	; RHYDON (70) - has cosmetic forms
	dw ChanseyFramesPointers		; CHANSEY (71) - has cosmetic forms
	dw TangelaFramesPointers		; TANGELA (72) - has cosmetic forms
	dw KangaskhanFramesPointers	; KANGASKHAN (73) - has cosmetic forms
	dw HorseaFramesPointers		; HORSEA (74) - has cosmetic forms
	dw SeadraFramesPointers		; SEADRA (75) - has cosmetic forms
	dw GoldeenFramesPointers		; GOLDEEN (76) - has cosmetic forms
	dw SeakingFramesPointers		; SEAKING (77) - has cosmetic forms
	dw StaryuFramesPointers		; STARYU (78) - has cosmetic forms
	dw StarmieFramesPointers		; STARMIE (79) - has cosmetic forms
	dw MrMimeFramesPointers		; MR__MIME (7a) - has cosmetic forms
	dw ScytherFramesPointers		; SCYTHER (7b) - has cosmetic forms
	dw JynxFramesPointers					; JYNX (7c) - has cosmetic forms
	dw ElectabuzzFramesPointers					; ELECTABUZZ (7d) - has cosmetic forms
	dw MagmarFramesPointers					; MAGMAR (7e) - has cosmetic forms
	dw PinsirFramesPointers		; PINSIR (7f) - has cosmetic forms
	dw TaurosFramesPointers		; TAUROS (80) - has cosmetic forms
	dw MagikarpFramesPointers		; MAGIKARP (81) - no cosmetic forms
	dw GyaradosFramesPointers		; GYARADOS (82) - has cosmetic forms
	dw LaprasFramesPointers	; LAPRAS (83) - has cosmetic forms
	dw DittoFramesPointers		; DITTO (84) - has cosmetic forms
	dw EeveeFramesPointers		; EEVEE (85) - has cosmetic forms
	dw VaporeonFramesPointers		; VAPOREON (86) - has cosmetic forms
	dw JolteonFramesPointers		; JOLTEON (87) - has cosmetic forms
	dw FlareonFramesPointers		; FLAREON (88) - has cosmetic forms
	dw PorygonFramesPointers		; PORYGON (89) - has cosmetic forms
	dw OmanyteFramesPointers		; OMANYTE (8a) - has cosmetic forms
	dw OmastarFramesPointers		; OMASTAR (8b) - has cosmetic forms
	dw KabutoFramesPointers		; KABUTO (8c) - has cosmetic forms
	dw KabutopsFramesPointers		; KABUTOPS (8d) - has cosmetic forms
	dw AerodactylFramesPointers		; AERODACTYL (8e) - has cosmetic forms
	dw SnorlaxFramesPointers		; SNORLAX (8f) - has cosmetic forms
	dw ArticunoFramesPointers		; ARTICUNO (90) - has cosmetic forms
	dw ZapdosFramesPointers		; ZAPDOS (91) - has cosmetic forms
	dw MoltresFramesPointers		; MOLTRES (92) - has cosmetic forms
	dw DratiniFramesPointers	; DRATINI (93) - has cosmetic forms
	dw DragonairFramesPointers	; DRAGONAIR (94) - has cosmetic forms
	dw DragoniteFramesPointers	; DRAGONITE (95) - has cosmetic forms
	dw MewtwoFramesPointers		; MEWTWO (96) - has cosmetic forms
	dw MewFramesPointers		; MEW (97) - has cosmetic forms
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
	dw CrobatFramesPointers			; CROBAT (a9) - has cosmetic forms
	dw 0					; CHINCHOU (aa) - no cosmetic forms
	dw 0					; LANTURN (ab) - no cosmetic forms
	dw PichuFramesPointers		; PICHU (ac) - has cosmetic forms
	dw CleffaFramesPointers					; CLEFFA (ad) - has cosmetic forms
	dw IgglybuffFramesPointers		; IGGLYBUFF (ae) - has cosmetic forms
	dw TogepiFramesPointers		; TOGEPI (af) - has cosmetic forms
	dw TogeticFramesPointers		; TOGETIC (b0) - has cosmetic forms
	dw 0					; NATU (b1) - no cosmetic forms
	dw 0					; XATU (b2) - no cosmetic forms
	dw 0					; MAREEP (b3) - no cosmetic forms
	dw 0					; FLAAFFY (b4) - no cosmetic forms
	dw 0					; AMPHAROS (b5) - no cosmetic forms
	dw BellossomFramesPointers		; BELLOSSOM (b6) - has cosmetic forms
	dw 0					; MARILL (b7) - no cosmetic forms
	dw 0					; AZUMARILL (b8) - no cosmetic forms
	dw 0					; SUDOWOODO (b9) - no cosmetic forms
	dw PolitoedFramesPointers		; POLITOED (ba) - has cosmetic forms
	dw 0					; HOPPIP (bb) - no cosmetic forms
	dw 0					; SKIPLOOM (bc) - no cosmetic forms
	dw 0					; JUMPLUFF (bd) - no cosmetic forms
	dw 0					; AIPOM (be) - no cosmetic forms
	dw 0					; SUNKERN (bf) - no cosmetic forms
	dw 0					; SUNFLORA (c0) - no cosmetic forms
	dw 0					; YANMA (c1) - no cosmetic forms
	dw 0					; WOOPER (c2) - no cosmetic forms
	dw 0					; QUAGSIRE (c3) - no cosmetic forms
	dw EspeonFramesPointers		; ESPEON (c4) - has cosmetic forms
	dw UmbreonFramesPointers		; UMBREON (c5) - has cosmetic forms
	dw 0					; MURKROW (c6) - no cosmetic forms
	dw SlowkingFramesPointers		; SLOWKING (c7) - has cosmetic forms
	dw 0					; MISDREAVUS (c8) - no cosmetic forms
	dw UnownFramesPointers			; UNOWN (c9) - has cosmetic forms
	dw 0					; WOBBUFFET (ca) - no cosmetic forms
	dw 0					; GIRAFARIG (cb) - no cosmetic forms
	dw 0					; PINECO (cc) - no cosmetic forms
	dw 0					; FORRETRESS (cd) - no cosmetic forms
	dw 0					; DUNSPARCE (ce) - no cosmetic forms
	dw 0					; GLIGAR (cf) - no cosmetic forms
	dw SteelixFramesPointers		; STEELIX (d0) - has cosmetic forms
	dw 0					; SNUBBULL (d1) - no cosmetic forms
	dw 0					; GRANBULL (d2) - no cosmetic forms
	dw 0					; QWILFISH (d3) - no cosmetic forms
	dw ScizorFramesPointers		; SCIZOR (d4) - has cosmetic forms
	dw ShuckleFramesPointers		; SHUCKLE (d5) - has cosmetic forms
	dw 0					; HERACROSS (d6) - no cosmetic forms
	dw 0					; SNEASEL (d7) - no cosmetic forms
	dw TeddiursaFramesPointers	; TEDDIURSA (d8) - has cosmetic forms
	dw UrsaringFramesPointers	; URSARING (d9) - has cosmetic forms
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
	dw KingdraFramesPointers		; KINGDRA (e6) - has cosmetic forms
	dw 0					; PHANPY (e7) - no cosmetic forms
	dw 0					; DONPHAN (e8) - no cosmetic forms
	dw Porygon2FramesPointers		; PORYGON2 (e9) - has cosmetic forms
	dw 0					; STANTLER (ea) - no cosmetic forms
	dw 0					; SMEARGLE (eb) - no cosmetic forms
	dw TyrogueFramesPointers					; TYROGUE (ec) - has cosmetic forms
	dw HitmontopFramesPointers					; HITMONTOP (ed) - has cosmetic forms
	dw SmoochumFramesPointers					; SMOOCHUM (ee) - has cosmetic forms
	dw ElekidFramesPointers					; ELEKID (ef) - has cosmetic forms
	dw MagbyFramesPointers					; MAGBY (f0) - has cosmetic forms
	dw 0					; MILTANK (f1) - no cosmetic forms
	dw BlisseyFramesPointers		; BLISSEY (f2) - has cosmetic forms
	dw 0					; RAIKOU (f3) - no cosmetic forms
	dw 0					; ENTEI (f4) - no cosmetic forms
	dw SuicuneFramesPointers		; SUICUNE (f5) - has cosmetic forms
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

PikachuFramesPointers:
	table_width 2
	dw PikachuPlainFrames
	dw PikachuSurfFrames
	dw PikachuFlyFrames
	dw PikachuRBFrames
	assert_table_length NUM_PIKACHU_FORMS

CharmeleonFramesPointers:
	table_width 2
	dw CharmeleonPlainFrames
	dw CharmeleonRocketFrames
	dw CharmeleonRBFrames
	assert_table_length NUM_CHARMELEON_FORMS

CharizardFramesPointers:
	table_width 2
	dw CharizardPlainFrames
	dw CharizardRocketFrames
	dw CharizardRBFrames
	assert_table_length NUM_CHARIZARD_FORMS

WeezingFramesPointers:
	table_width 2
	dw WeezingPlainFrames
	dw WeezingRocketFrames
	dw WeezingRBFrames
	assert_table_length NUM_WEEZING_FORMS

CrobatFramesPointers:
	table_width 2
	dw CrobatPlainFrames
	dw CrobatRocketFrames
	dw CrobatBetaFrames
	assert_table_length NUM_CROBAT_FORMS

ElectrodeFramesPointers:
	table_width 2
	dw ElectrodePlainFrames
	dw ElectrodeRocketFrames
	dw ElectrodeRBFrames
	assert_table_length NUM_ELECTRODE_FORMS

ArbokFramesPointers:
	table_width 2
	dw ArbokPlainFrames
	dw ArbokRocketFrames
	dw ArbokRBFrames
	assert_table_length NUM_ARBOK_FORMS

GolbatFramesPointers:
	table_width 2
	dw GolbatPlainFrames
	dw GolbatRocketFrames
	dw GolbatRBFrames
	assert_table_length NUM_GOLBAT_FORMS

SnorlaxFramesPointers:
	table_width 2
	dw SnorlaxPlainFrames
	dw SnorlaxApricornFrames
	dw SnorlaxRBFrames
	assert_table_length NUM_SNORLAX_FORMS

ShuckleFramesPointers:
	table_width 2
	dw ShucklePlainFrames
	dw ShuckleShuckieNeutralFrames
	dw ShuckleShuckieHappyFrames
	assert_table_length NUM_SHUCKLE_FORMS

UnownFramesPointers:
	table_width 2
	dw UnownAFrames
	dw UnownBFrames
	dw UnownCFrames
	dw UnownDFrames
	dw UnownEFrames
	dw UnownFFrames
	dw UnownGFrames
	dw UnownHFrames
	dw UnownIFrames
	dw UnownJFrames
	dw UnownKFrames
	dw UnownLFrames
	dw UnownMFrames
	dw UnownNFrames
	dw UnownOFrames
	dw UnownPFrames
	dw UnownQFrames
	dw UnownRFrames
	dw UnownSFrames
	dw UnownTFrames
	dw UnownUFrames
	dw UnownVFrames
	dw UnownWFrames
	dw UnownXFrames
	dw UnownYFrames
	dw UnownZFrames
	assert_table_length NUM_UNOWN

MagikarpFramesPointers:
	table_width 2
	dw MagikarpPlainFrames
	dw MagikarpXSFrames
	dw MagikarpXLFrames
	dw MagikarpRBFrames
	assert_table_length NUM_MAGIKARP_FORMS

MachopFramesPointers:
	table_width 2
	dw MachopPlainFrames
	dw MachopRBFrames
	assert_table_length NUM_MACHOP_FORMS

MachokeFramesPointers:
	table_width 2
	dw MachokePlainFrames
	dw MachokeRBFrames
	assert_table_length NUM_MACHOKE_FORMS

MachampFramesPointers:
	table_width 2
	dw MachampPlainFrames
	dw MachampRBFrames
	assert_table_length NUM_MACHAMP_FORMS

TentacoolFramesPointers:
	table_width 2
	dw TentacoolPlainFrames
	dw TentacoolRBFrames
	assert_table_length NUM_TENTACOOL_FORMS

TentacruelFramesPointers:
	table_width 2
	dw TentacruelPlainFrames
	dw TentacruelRBFrames
	assert_table_length NUM_TENTACRUEL_FORMS

IgglybuffFramesPointers:
	table_width 2
	dw IgglybuffPlainFrames
	dw IgglybuffBetaFrames
	assert_table_length NUM_IGGLYBUFF_FORMS

JigglypuffFramesPointers:
	table_width 2
	dw JigglypuffPlainFrames
	dw JigglypuffRBFrames
	assert_table_length NUM_JIGGLYPUFF_FORMS

WigglytuffFramesPointers:
	table_width 2
	dw WigglytuffPlainFrames
	dw WigglytuffRBFrames
	assert_table_length NUM_WIGGLYTUFF_FORMS

NidoranMFramesPointers:
	table_width 2
	dw NidoranMPlainFrames
	dw NidoranMRBFrames
	assert_table_length NUM_NIDORAN_M_FORMS

NidorinoFramesPointers:
	table_width 2
	dw NidorinoPlainFrames
	dw NidorinoRBFrames
	assert_table_length NUM_NIDORINO_FORMS

NidokingFramesPointers:
	table_width 2
	dw NidokingPlainFrames
	dw NidokingRBFrames
	assert_table_length NUM_NIDOKING_FORMS

NidoranFFramesPointers:
	table_width 2
	dw NidoranFPlainFrames
	dw NidoranFRBFrames
	assert_table_length NUM_NIDORAN_F_FORMS

NidorinaFramesPointers:
	table_width 2
	dw NidorinaPlainFrames
	dw NidorinaRBFrames
	assert_table_length NUM_NIDORINA_FORMS

NidoqueenFramesPointers:
	table_width 2
	dw NidoqueenPlainFrames
	dw NidoqueenRBFrames
	assert_table_length NUM_NIDOQUEEN_FORMS

ZubatFramesPointers:
	table_width 2
	dw ZubatPlainFrames
	dw ZubatPlainFrames ; looks plain
	dw ZubatRBFrames
	assert_table_length NUM_ZUBAT_FORMS

GeodudeFramesPointers:
	table_width 2
	dw GeodudePlainFrames
	dw GeodudeRBFrames
	assert_table_length NUM_GEODUDE_FORMS

GravelerFramesPointers:
	table_width 2
	dw GravelerPlainFrames
	dw GravelerRBFrames
	assert_table_length NUM_GRAVELER_FORMS

GolemFramesPointers:
	table_width 2
	dw GolemPlainFrames
	dw GolemRBFrames
	assert_table_length NUM_GOLEM_FORMS

ShellderFramesPointers:
	table_width 2
	dw ShellderPlainFrames
	dw ShellderRBFrames
	assert_table_length NUM_SHELLDER_FORMS

CloysterFramesPointers:
	table_width 2
	dw CloysterPlainFrames
	dw CloysterRBFrames
	assert_table_length NUM_CLOYSTER_FORMS

GastlyFramesPointers:
	table_width 2
	dw GastlyPlainFrames
	dw GastlyRBFrames
	assert_table_length NUM_GASTLY_FORMS

HaunterFramesPointers:
	table_width 2
	dw HaunterPlainFrames
	dw HaunterRBFrames
	assert_table_length NUM_HAUNTER_FORMS

GengarFramesPointers:
	table_width 2
	dw GengarPlainFrames
	dw GengarRBFrames
	assert_table_length NUM_GENGAR_FORMS

KoffingFramesPointers:
	table_width 2
	dw KoffingPlainFrames
	dw KoffingPlainFrames ; looks plain
	dw KoffingRBFrames
	assert_table_length NUM_KOFFING_FORMS

HorseaFramesPointers:
	table_width 2
	dw HorseaPlainFrames
	dw HorseaRBFrames
	assert_table_length NUM_HORSEA_FORMS

SeadraFramesPointers:
	table_width 2
	dw SeadraPlainFrames
	dw SeadraRBFrames
	assert_table_length NUM_SEADRA_FORMS

KingdraFramesPointers:
	table_width 2
	dw KingdraPlainFrames
	dw KingdraBetaFrames
	assert_table_length NUM_KINGDRA_FORMS

PsyduckFramesPointers:
	table_width 2
	dw PsyduckPlainFrames
	dw PsyduckRBFrames
	assert_table_length NUM_PSYDUCK_FORMS

GolduckFramesPointers:
	table_width 2
	dw GolduckPlainFrames
	dw GolduckRBFrames
	assert_table_length NUM_GOLDUCK_FORMS

GyaradosFramesPointers:
	table_width 2
	dw GyaradosPlainFrames
	dw GyaradosPlainFrames ; looks plain
	dw GyaradosPlainFrames ; looks plain
	dw GyaradosRBFrames
	assert_table_length NUM_GYARADOS_FORMS

StaryuFramesPointers:
	table_width 2
	dw StaryuPlainFrames
	dw StaryuRBFrames
	assert_table_length NUM_STARYU_FORMS

StarmieFramesPointers:
	table_width 2
	dw StarmiePlainFrames
	dw StarmieRBFrames
	assert_table_length NUM_STARMIE_FORMS

AerodactylFramesPointers:
	table_width 2
	dw AerodactylPlainFrames
	dw AerodactylRBFrames
	assert_table_length NUM_AERODACTYL_FORMS

RhyhornFramesPointers:
	table_width 2
	dw RhyhornPlainFrames
	dw RhyhornRBFrames
	assert_table_length NUM_RHYHORN_FORMS

RhydonFramesPointers:
	table_width 2
	dw RhydonPlainFrames
	dw RhydonRBFrames
	assert_table_length NUM_RHYDON_FORMS

KangaskhanFramesPointers:
	table_width 2
	dw KangaskhanPlainFrames
	dw KangaskhanRBFrames
	assert_table_length NUM_KANGASKHAN_FORMS

VenonatFramesPointers:
	table_width 2
	dw VenonatPlainFrames
	dw VenonatRBFrames
	assert_table_length NUM_VENONAT_FORMS

VenomothFramesPointers:
	table_width 2
	dw VenomothPlainFrames
	dw VenomothRBFrames
	assert_table_length NUM_VENOMOTH_FORMS

LaprasFramesPointers:
	table_width 2
	dw LaprasPlainFrames
	dw LaprasRBFrames
	assert_table_length NUM_LAPRAS_FORMS

FarfetchDFramesPointers:
	table_width 2
	dw FarfetchDPlainFrames
	dw FarfetchDRBFrames
	assert_table_length NUM_FARFETCH_D_FORMS

CuboneFramesPointers:
	table_width 2
	dw CubonePlainFrames
	dw CuboneRBFrames
	assert_table_length NUM_CUBONE_FORMS

MarowakFramesPointers:
	table_width 2
	dw MarowakPlainFrames
	dw MarowakRBFrames
	assert_table_length NUM_MAROWAK_FORMS

ExeggcuteFramesPointers:
	table_width 2
	dw ExeggcutePlainFrames
	dw ExeggcuteRBFrames
	assert_table_length NUM_EXEGGCUTE_FORMS

ExeggutorFramesPointers:
	table_width 2
	dw ExeggutorPlainFrames
	dw ExeggutorRBFrames
	assert_table_length NUM_EXEGGUTOR_FORMS

DratiniFramesPointers:
	table_width 2
	dw DratiniPlainFrames
	dw DratiniRBFrames
	assert_table_length NUM_DRATINI_FORMS

DragonairFramesPointers:
	table_width 2
	dw DragonairPlainFrames
	dw DragonairRBFrames
	assert_table_length NUM_DRAGONAIR_FORMS

DragoniteFramesPointers:
	table_width 2
	dw DragonitePlainFrames
	dw DragoniteRBFrames
	assert_table_length NUM_DRAGONITE_FORMS

PichuFramesPointers:
	table_width 2
	dw PichuPlainFrames
	dw PichuPlainFrames ; looks plain
	dw PichuPlainFrames ; looks plain
	dw PichuBetaFrames
	assert_table_length NUM_PICHU_FORMS

RaichuFramesPointers:
	table_width 2
	dw RaichuPlainFrames
	dw RaichuPlainFrames ; looks plain
	dw RaichuPlainFrames ; looks plain
	dw RaichuRBFrames
	assert_table_length NUM_RAICHU_FORMS

TeddiursaFramesPointers:
	table_width 2
	dw TeddiursaPlainFrames
	dw TeddiursaCircusFrames
	assert_table_length NUM_TEDDIURSA_FORMS

UrsaringFramesPointers:
	table_width 2
	dw UrsaringPlainFrames
	dw UrsaringCircusFrames
	assert_table_length NUM_URSARING_FORMS

SuicuneFramesPointers:
	table_width 2
	dw SuicunePlainFrames
	dw SuicuneDittoFrames
	assert_table_length NUM_SUICUNE_FORMS

TogepiFramesPointers:
	table_width 2
	dw TogepiPlainFrames
	dw TogepiElekidFrames
	assert_table_length NUM_TOGEPI_FORMS

TogeticFramesPointers:
	table_width 2
	dw TogeticPlainFrames
	dw TogeticElekidFrames
	assert_table_length NUM_TOGETIC_FORMS

CleffaFramesPointers:
	table_width 2
	dw CleffaPlainFrames
	dw CleffaBetaFrames
	assert_table_length NUM_CLEFFA_FORMS

ClefairyFramesPointers:
	table_width 2
	dw ClefairyPlainFrames
	dw ClefairyRBFrames
	assert_table_length NUM_CLEFAIRY_FORMS

ClefableFramesPointers:
	table_width 2
	dw ClefablePlainFrames
	dw ClefableRBFrames
	assert_table_length NUM_CLEFABLE_FORMS

SmoochumFramesPointers:
	table_width 2
	dw SmoochumPlainFrames
	dw SmoochumBetaFrames
	assert_table_length NUM_SMOOCHUM_FORMS

JynxFramesPointers:
	table_width 2
	dw JynxPlainFrames
	dw JynxRBFrames
	assert_table_length NUM_JYNX_FORMS

MagbyFramesPointers:
	table_width 2
	dw MagbyPlainFrames
	dw MagbyBetaFrames
	assert_table_length NUM_MAGBY_FORMS

MagmarFramesPointers:
	table_width 2
	dw MagmarPlainFrames
	dw MagmarRBFrames
	assert_table_length NUM_MAGMAR_FORMS

ElekidFramesPointers:
	table_width 2
	dw ElekidPlainFrames
	dw ElekidBetaFrames
	assert_table_length NUM_ELEKID_FORMS

ElectabuzzFramesPointers:
	table_width 2
	dw ElectabuzzPlainFrames
	dw ElectabuzzRBFrames
	assert_table_length NUM_ELECTABUZZ_FORMS

TyrogueFramesPointers:
	table_width 2
	dw TyroguePlainFrames
	dw TyrogueBetaFrames
	assert_table_length NUM_TYROGUE_FORMS

HitmonleeFramesPointers:
	table_width 2
	dw HitmonleePlainFrames
	dw HitmonleeRBFrames
	assert_table_length NUM_HITMONLEE_FORMS

HitmonchanFramesPointers:
	table_width 2
	dw HitmonchanPlainFrames
	dw HitmonchanRBFrames
	assert_table_length NUM_HITMONCHAN_FORMS

HitmontopFramesPointers:
	table_width 2
	dw HitmontopPlainFrames
	dw HitmontopBetaFrames
	assert_table_length NUM_HITMONTOP_FORMS

BulbasaurFramesPointers:
	table_width 2
	dw 0 ; the species' own
	dw BulbasaurRBFrames
	assert_table_length NUM_BULBASAUR_FORMS

IvysaurFramesPointers:
	table_width 2
	dw 0 ; the species' own
	dw IvysaurRBFrames
	assert_table_length NUM_IVYSAUR_FORMS

VenusaurFramesPointers:
	table_width 2
	dw 0 ; the species' own
	dw VenusaurRBFrames
	assert_table_length NUM_VENUSAUR_FORMS

CharmanderFramesPointers:
	table_width 2
	dw 0 ; the species' own
	dw 0 ; the species' own
	dw CharmanderRBFrames
	assert_table_length NUM_CHARMANDER_FORMS

SquirtleFramesPointers:
	table_width 2
	dw 0 ; the species' own
	dw SquirtleRBFrames
	assert_table_length NUM_SQUIRTLE_FORMS

WartortleFramesPointers:
	table_width 2
	dw 0 ; the species' own
	dw WartortleRBFrames
	assert_table_length NUM_WARTORTLE_FORMS

BlastoiseFramesPointers:
	table_width 2
	dw 0 ; the species' own
	dw BlastoiseRBFrames
	assert_table_length NUM_BLASTOISE_FORMS

CaterpieFramesPointers:
	table_width 2
	dw 0 ; the species' own
	dw CaterpieRBFrames
	assert_table_length NUM_CATERPIE_FORMS

MetapodFramesPointers:
	table_width 2
	dw 0 ; the species' own
	dw MetapodRBFrames
	assert_table_length NUM_METAPOD_FORMS

ButterfreeFramesPointers:
	table_width 2
	dw 0 ; the species' own
	dw ButterfreeRBFrames
	assert_table_length NUM_BUTTERFREE_FORMS

WeedleFramesPointers:
	table_width 2
	dw 0 ; the species' own
	dw WeedleRBFrames
	assert_table_length NUM_WEEDLE_FORMS

KakunaFramesPointers:
	table_width 2
	dw 0 ; the species' own
	dw KakunaRBFrames
	assert_table_length NUM_KAKUNA_FORMS

BeedrillFramesPointers:
	table_width 2
	dw 0 ; the species' own
	dw BeedrillRBFrames
	assert_table_length NUM_BEEDRILL_FORMS

PidgeyFramesPointers:
	table_width 2
	dw 0 ; the species' own
	dw PidgeyRBFrames
	assert_table_length NUM_PIDGEY_FORMS

PidgeottoFramesPointers:
	table_width 2
	dw 0 ; the species' own
	dw PidgeottoRBFrames
	assert_table_length NUM_PIDGEOTTO_FORMS

PidgeotFramesPointers:
	table_width 2
	dw 0 ; the species' own
	dw PidgeotRBFrames
	assert_table_length NUM_PIDGEOT_FORMS

RattataFramesPointers:
	table_width 2
	dw 0 ; the species' own
	dw RattataRBFrames
	assert_table_length NUM_RATTATA_FORMS

RaticateFramesPointers:
	table_width 2
	dw 0 ; the species' own
	dw RaticateRBFrames
	assert_table_length NUM_RATICATE_FORMS

SpearowFramesPointers:
	table_width 2
	dw 0 ; the species' own
	dw SpearowRBFrames
	assert_table_length NUM_SPEAROW_FORMS

FearowFramesPointers:
	table_width 2
	dw 0 ; the species' own
	dw FearowRBFrames
	assert_table_length NUM_FEAROW_FORMS

EkansFramesPointers:
	table_width 2
	dw 0 ; the species' own
	dw 0 ; the species' own
	dw EkansRBFrames
	assert_table_length NUM_EKANS_FORMS

SandshrewFramesPointers:
	table_width 2
	dw 0 ; the species' own
	dw SandshrewRBFrames
	assert_table_length NUM_SANDSHREW_FORMS

SandslashFramesPointers:
	table_width 2
	dw 0 ; the species' own
	dw SandslashRBFrames
	assert_table_length NUM_SANDSLASH_FORMS

VulpixFramesPointers:
	table_width 2
	dw 0 ; the species' own
	dw VulpixRBFrames
	assert_table_length NUM_VULPIX_FORMS

NinetalesFramesPointers:
	table_width 2
	dw 0 ; the species' own
	dw NinetalesRBFrames
	assert_table_length NUM_NINETALES_FORMS

OddishFramesPointers:
	table_width 2
	dw 0 ; the species' own
	dw OddishRBFrames
	assert_table_length NUM_ODDISH_FORMS

GloomFramesPointers:
	table_width 2
	dw 0 ; the species' own
	dw GloomRBFrames
	assert_table_length NUM_GLOOM_FORMS

VileplumeFramesPointers:
	table_width 2
	dw 0 ; the species' own
	dw VileplumeRBFrames
	assert_table_length NUM_VILEPLUME_FORMS

ParasFramesPointers:
	table_width 2
	dw 0 ; the species' own
	dw ParasRBFrames
	assert_table_length NUM_PARAS_FORMS

ParasectFramesPointers:
	table_width 2
	dw 0 ; the species' own
	dw ParasectRBFrames
	assert_table_length NUM_PARASECT_FORMS

DiglettFramesPointers:
	table_width 2
	dw 0 ; the species' own
	dw DiglettRBFrames
	assert_table_length NUM_DIGLETT_FORMS

DugtrioFramesPointers:
	table_width 2
	dw 0 ; the species' own
	dw DugtrioRBFrames
	assert_table_length NUM_DUGTRIO_FORMS

MeowthFramesPointers:
	table_width 2
	dw 0 ; the species' own
	dw MeowthRBFrames
	assert_table_length NUM_MEOWTH_FORMS

PersianFramesPointers:
	table_width 2
	dw 0 ; the species' own
	dw PersianRBFrames
	assert_table_length NUM_PERSIAN_FORMS

MankeyFramesPointers:
	table_width 2
	dw 0 ; the species' own
	dw MankeyRBFrames
	assert_table_length NUM_MANKEY_FORMS

PrimeapeFramesPointers:
	table_width 2
	dw 0 ; the species' own
	dw PrimeapeRBFrames
	assert_table_length NUM_PRIMEAPE_FORMS

GrowlitheFramesPointers:
	table_width 2
	dw 0 ; the species' own
	dw GrowlitheRBFrames
	assert_table_length NUM_GROWLITHE_FORMS

ArcanineFramesPointers:
	table_width 2
	dw 0 ; the species' own
	dw ArcanineRBFrames
	assert_table_length NUM_ARCANINE_FORMS

PoliwagFramesPointers:
	table_width 2
	dw 0 ; the species' own
	dw PoliwagRBFrames
	assert_table_length NUM_POLIWAG_FORMS

PoliwhirlFramesPointers:
	table_width 2
	dw 0 ; the species' own
	dw PoliwhirlRBFrames
	assert_table_length NUM_POLIWHIRL_FORMS

PoliwrathFramesPointers:
	table_width 2
	dw 0 ; the species' own
	dw PoliwrathRBFrames
	assert_table_length NUM_POLIWRATH_FORMS

AbraFramesPointers:
	table_width 2
	dw 0 ; the species' own
	dw AbraRBFrames
	assert_table_length NUM_ABRA_FORMS

KadabraFramesPointers:
	table_width 2
	dw 0 ; the species' own
	dw KadabraRBFrames
	assert_table_length NUM_KADABRA_FORMS

AlakazamFramesPointers:
	table_width 2
	dw 0 ; the species' own
	dw AlakazamRBFrames
	assert_table_length NUM_ALAKAZAM_FORMS

BellsproutFramesPointers:
	table_width 2
	dw 0 ; the species' own
	dw BellsproutRBFrames
	assert_table_length NUM_BELLSPROUT_FORMS

WeepinbellFramesPointers:
	table_width 2
	dw 0 ; the species' own
	dw WeepinbellRBFrames
	assert_table_length NUM_WEEPINBELL_FORMS

VictreebelFramesPointers:
	table_width 2
	dw 0 ; the species' own
	dw VictreebelRBFrames
	assert_table_length NUM_VICTREEBEL_FORMS

PonytaFramesPointers:
	table_width 2
	dw 0 ; the species' own
	dw PonytaRBFrames
	assert_table_length NUM_PONYTA_FORMS

RapidashFramesPointers:
	table_width 2
	dw 0 ; the species' own
	dw RapidashRBFrames
	assert_table_length NUM_RAPIDASH_FORMS

SlowpokeFramesPointers:
	table_width 2
	dw 0 ; the species' own
	dw SlowpokeRBFrames
	assert_table_length NUM_SLOWPOKE_FORMS

SlowbroFramesPointers:
	table_width 2
	dw 0 ; the species' own
	dw SlowbroRBFrames
	assert_table_length NUM_SLOWBRO_FORMS

MagnemiteFramesPointers:
	table_width 2
	dw 0 ; the species' own
	dw MagnemiteRBFrames
	assert_table_length NUM_MAGNEMITE_FORMS

MagnetonFramesPointers:
	table_width 2
	dw 0 ; the species' own
	dw MagnetonRBFrames
	assert_table_length NUM_MAGNETON_FORMS

DoduoFramesPointers:
	table_width 2
	dw 0 ; the species' own
	dw DoduoRBFrames
	assert_table_length NUM_DODUO_FORMS

DodrioFramesPointers:
	table_width 2
	dw 0 ; the species' own
	dw DodrioRBFrames
	assert_table_length NUM_DODRIO_FORMS

SeelFramesPointers:
	table_width 2
	dw 0 ; the species' own
	dw SeelRBFrames
	assert_table_length NUM_SEEL_FORMS

DewgongFramesPointers:
	table_width 2
	dw 0 ; the species' own
	dw DewgongRBFrames
	assert_table_length NUM_DEWGONG_FORMS

GrimerFramesPointers:
	table_width 2
	dw 0 ; the species' own
	dw GrimerRBFrames
	assert_table_length NUM_GRIMER_FORMS

MukFramesPointers:
	table_width 2
	dw 0 ; the species' own
	dw MukRBFrames
	assert_table_length NUM_MUK_FORMS

OnixFramesPointers:
	table_width 2
	dw 0 ; the species' own
	dw OnixRBFrames
	assert_table_length NUM_ONIX_FORMS

DrowzeeFramesPointers:
	table_width 2
	dw 0 ; the species' own
	dw DrowzeeRBFrames
	assert_table_length NUM_DROWZEE_FORMS

HypnoFramesPointers:
	table_width 2
	dw 0 ; the species' own
	dw HypnoRBFrames
	assert_table_length NUM_HYPNO_FORMS

KrabbyFramesPointers:
	table_width 2
	dw 0 ; the species' own
	dw KrabbyRBFrames
	assert_table_length NUM_KRABBY_FORMS

KinglerFramesPointers:
	table_width 2
	dw 0 ; the species' own
	dw KinglerRBFrames
	assert_table_length NUM_KINGLER_FORMS

VoltorbFramesPointers:
	table_width 2
	dw 0 ; the species' own
	dw 0 ; the species' own
	dw VoltorbRBFrames
	assert_table_length NUM_VOLTORB_FORMS

LickitungFramesPointers:
	table_width 2
	dw 0 ; the species' own
	dw LickitungRBFrames
	assert_table_length NUM_LICKITUNG_FORMS

ChanseyFramesPointers:
	table_width 2
	dw 0 ; the species' own
	dw ChanseyRBFrames
	assert_table_length NUM_CHANSEY_FORMS

TangelaFramesPointers:
	table_width 2
	dw 0 ; the species' own
	dw TangelaRBFrames
	assert_table_length NUM_TANGELA_FORMS

GoldeenFramesPointers:
	table_width 2
	dw 0 ; the species' own
	dw GoldeenRBFrames
	assert_table_length NUM_GOLDEEN_FORMS

SeakingFramesPointers:
	table_width 2
	dw 0 ; the species' own
	dw SeakingRBFrames
	assert_table_length NUM_SEAKING_FORMS

MrMimeFramesPointers:
	table_width 2
	dw 0 ; the species' own
	dw MrMimeRBFrames
	assert_table_length NUM_MR__MIME_FORMS

ScytherFramesPointers:
	table_width 2
	dw 0 ; the species' own
	dw 0 ; the species' own
	dw 0 ; the species' own
	dw ScytherRBFrames
	assert_table_length NUM_SCYTHER_FORMS

PinsirFramesPointers:
	table_width 2
	dw 0 ; the species' own
	dw 0 ; the species' own
	dw 0 ; the species' own
	dw PinsirRBFrames
	assert_table_length NUM_PINSIR_FORMS

TaurosFramesPointers:
	table_width 2
	dw 0 ; the species' own
	dw TaurosRBFrames
	assert_table_length NUM_TAUROS_FORMS

DittoFramesPointers:
	table_width 2
	dw 0 ; the species' own
	dw DittoRBFrames
	assert_table_length NUM_DITTO_FORMS

EeveeFramesPointers:
	table_width 2
	dw 0 ; the species' own
	dw EeveeRBFrames
	assert_table_length NUM_EEVEE_FORMS

VaporeonFramesPointers:
	table_width 2
	dw 0 ; the species' own
	dw VaporeonRBFrames
	assert_table_length NUM_VAPOREON_FORMS

JolteonFramesPointers:
	table_width 2
	dw 0 ; the species' own
	dw JolteonRBFrames
	assert_table_length NUM_JOLTEON_FORMS

FlareonFramesPointers:
	table_width 2
	dw 0 ; the species' own
	dw FlareonRBFrames
	assert_table_length NUM_FLAREON_FORMS

PorygonFramesPointers:
	table_width 2
	dw 0 ; the species' own
	dw PorygonRBFrames
	assert_table_length NUM_PORYGON_FORMS

OmanyteFramesPointers:
	table_width 2
	dw 0 ; the species' own
	dw OmanyteRBFrames
	assert_table_length NUM_OMANYTE_FORMS

OmastarFramesPointers:
	table_width 2
	dw 0 ; the species' own
	dw OmastarRBFrames
	assert_table_length NUM_OMASTAR_FORMS

KabutoFramesPointers:
	table_width 2
	dw 0 ; the species' own
	dw KabutoRBFrames
	assert_table_length NUM_KABUTO_FORMS

KabutopsFramesPointers:
	table_width 2
	dw 0 ; the species' own
	dw KabutopsRBFrames
	assert_table_length NUM_KABUTOPS_FORMS

ArticunoFramesPointers:
	table_width 2
	dw 0 ; the species' own
	dw ArticunoRBFrames
	assert_table_length NUM_ARTICUNO_FORMS

ZapdosFramesPointers:
	table_width 2
	dw 0 ; the species' own
	dw ZapdosRBFrames
	assert_table_length NUM_ZAPDOS_FORMS

MoltresFramesPointers:
	table_width 2
	dw 0 ; the species' own
	dw MoltresRBFrames
	assert_table_length NUM_MOLTRES_FORMS

MewtwoFramesPointers:
	table_width 2
	dw 0 ; the species' own
	dw MewtwoRBFrames
	assert_table_length NUM_MEWTWO_FORMS

MewFramesPointers:
	table_width 2
	dw 0 ; the species' own
	dw MewRBFrames
	assert_table_length NUM_MEW_FORMS

BellossomFramesPointers:
	table_width 2
	dw 0 ; the species' own
	dw BellossomBetaFrames
	assert_table_length NUM_BELLOSSOM_FORMS

PolitoedFramesPointers:
	table_width 2
	dw 0 ; the species' own
	dw PolitoedBetaFrames
	assert_table_length NUM_POLITOED_FORMS

SlowkingFramesPointers:
	table_width 2
	dw 0 ; the species' own
	dw SlowkingBetaFrames
	assert_table_length NUM_SLOWKING_FORMS

SteelixFramesPointers:
	table_width 2
	dw 0 ; the species' own
	dw SteelixBetaFrames
	assert_table_length NUM_STEELIX_FORMS

ScizorFramesPointers:
	table_width 2
	dw 0 ; the species' own
	dw 0 ; the species' own
	dw 0 ; the species' own
	dw ScizorBetaFrames
	assert_table_length NUM_SCIZOR_FORMS

BlisseyFramesPointers:
	table_width 2
	dw 0 ; the species' own
	dw BlisseyBetaFrames
	assert_table_length NUM_BLISSEY_FORMS

EspeonFramesPointers:
	table_width 2
	dw 0 ; the species' own
	dw EspeonBetaFrames
	assert_table_length NUM_ESPEON_FORMS

UmbreonFramesPointers:
	table_width 2
	dw 0 ; the species' own
	dw UmbreonBetaFrames
	assert_table_length NUM_UMBREON_FORMS

Porygon2FramesPointers:
	table_width 2
	dw 0 ; the species' own
	dw Porygon2BetaFrames
	assert_table_length NUM_PORYGON2_FORMS
