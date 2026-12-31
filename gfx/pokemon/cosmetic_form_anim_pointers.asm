; Master table for Pokemon animation pointers
; Each entry corresponds to a Pokemon species (indexed by species ID)
; Entries for Pokemon with cosmetic forms point to their form-specific pointer tables
; Entries for Pokemon without cosmetic forms are null (0)
	dw 0					; EGG
	dw 0					; NULL
	dw 0					; NULL
	dw 0					; NULL
CosmeticFormAnimationPointerTable:
	table_width 2
	dw BulbasaurAnimationPointers		; BULBASAUR (01) - has cosmetic forms
	dw IvysaurAnimationPointers		; IVYSAUR (02) - has cosmetic forms
	dw VenusaurAnimationPointers		; VENUSAUR (03) - has cosmetic forms
	dw CharmanderAnimationPointers		; CHARMANDER (04) - has cosmetic forms
	dw CharmeleonAnimationPointers		; CHARMELEON (05) - has cosmetic forms
	dw CharizardAnimationPointers		; CHARIZARD (06) - has cosmetic forms
	dw SquirtleAnimationPointers		; SQUIRTLE (07) - has cosmetic forms
	dw WartortleAnimationPointers		; WARTORTLE (08) - has cosmetic forms
	dw BlastoiseAnimationPointers		; BLASTOISE (09) - has cosmetic forms
	dw CaterpieAnimationPointers		; CATERPIE (0a) - has cosmetic forms
	dw MetapodAnimationPointers		; METAPOD (0b) - has cosmetic forms
	dw ButterfreeAnimationPointers		; BUTTERFREE (0c) - has cosmetic forms
	dw WeedleAnimationPointers		; WEEDLE (0d) - has cosmetic forms
	dw KakunaAnimationPointers		; KAKUNA (0e) - has cosmetic forms
	dw BeedrillAnimationPointers		; BEEDRILL (0f) - has cosmetic forms
	dw PidgeyAnimationPointers		; PIDGEY (10) - has cosmetic forms
	dw PidgeottoAnimationPointers		; PIDGEOTTO (11) - has cosmetic forms
	dw PidgeotAnimationPointers		; PIDGEOT (12) - has cosmetic forms
	dw RattataAnimationPointers		; RATTATA (13) - has cosmetic forms
	dw RaticateAnimationPointers		; RATICATE (14) - has cosmetic forms
	dw SpearowAnimationPointers		; SPEAROW (15) - has cosmetic forms
	dw FearowAnimationPointers		; FEAROW (16) - has cosmetic forms
	dw EkansAnimationPointers		; EKANS (17) - has cosmetic forms
	dw ArbokAnimationPointers		; ARBOK (18) - has cosmetic forms
	dw PikachuAnimationPointers		; PIKACHU (19) - has cosmetic forms
	dw RaichuAnimationPointers		; RAICHU (1a) - has cosmetic forms
	dw SandshrewAnimationPointers		; SANDSHREW (1b) - has cosmetic forms
	dw SandslashAnimationPointers		; SANDSLASH (1c) - has cosmetic forms
	dw NidoranFAnimationPointers		; NIDORAN_F (1d) - has cosmetic forms
	dw NidorinaAnimationPointers		; NIDORINA (1e) - has cosmetic forms
	dw NidoqueenAnimationPointers		; NIDOQUEEN (1f) - has cosmetic forms
	dw NidoranMAnimationPointers		; NIDORAN_M (20) - has cosmetic forms
	dw NidorinoAnimationPointers		; NIDORINO (21) - has cosmetic forms
	dw NidokingAnimationPointers		; NIDOKING (22) - has cosmetic forms
	dw ClefairyAnimationPointers					; CLEFAIRY (23) - has cosmetic forms
	dw ClefableAnimationPointers					; CLEFABLE (24) - has cosmetic forms
	dw VulpixAnimationPointers		; VULPIX (25) - has cosmetic forms
	dw NinetalesAnimationPointers		; NINETALES (26) - has cosmetic forms
	dw JigglypuffAnimationPointers		; JIGGLYPUFF (27) - has cosmetic forms
	dw WigglytuffAnimationPointers		; WIGGLYTUFF (28) - has cosmetic forms
	dw ZubatAnimationPointers		; ZUBAT (29) - has cosmetic forms
	dw GolbatAnimationPointers		; GOLBAT (2a) - has cosmetic forms
	dw OddishAnimationPointers		; ODDISH (2b) - has cosmetic forms
	dw GloomAnimationPointers		; GLOOM (2c) - has cosmetic forms
	dw VileplumeAnimationPointers		; VILEPLUME (2d) - has cosmetic forms
	dw ParasAnimationPointers		; PARAS (2e) - has cosmetic forms
	dw ParasectAnimationPointers		; PARASECT (2f) - has cosmetic forms
	dw VenonatAnimationPointers	; VENONAT (30) - has cosmetic forms
	dw VenomothAnimationPointers	; VENOMOTH (31) - has cosmetic forms
	dw DiglettAnimationPointers		; DIGLETT (32) - has cosmetic forms
	dw DugtrioAnimationPointers		; DUGTRIO (33) - has cosmetic forms
	dw MeowthAnimationPointers		; MEOWTH (34) - has cosmetic forms
	dw PersianAnimationPointers		; PERSIAN (35) - has cosmetic forms
	dw PsyduckAnimationPointers		; PSYDUCK (36) - has cosmetic forms
	dw GolduckAnimationPointers		; GOLDUCK (37) - has cosmetic forms
	dw MankeyAnimationPointers		; MANKEY (38) - has cosmetic forms
	dw PrimeapeAnimationPointers		; PRIMEAPE (39) - has cosmetic forms
	dw GrowlitheAnimationPointers		; GROWLITHE (3a) - has cosmetic forms
	dw ArcanineAnimationPointers		; ARCANINE (3b) - has cosmetic forms
	dw PoliwagAnimationPointers		; POLIWAG (3c) - has cosmetic forms
	dw PoliwhirlAnimationPointers		; POLIWHIRL (3d) - has cosmetic forms
	dw PoliwrathAnimationPointers		; POLIWRATH (3e) - has cosmetic forms
	dw AbraAnimationPointers		; ABRA (3f) - has cosmetic forms
	dw KadabraAnimationPointers		; KADABRA (40) - has cosmetic forms
	dw AlakazamAnimationPointers		; ALAKAZAM (41) - has cosmetic forms
	dw MachopAnimationPointers		; MACHOP (42) - has cosmetic forms
	dw MachokeAnimationPointers		; MACHOKE (43) - has cosmetic forms
	dw MachampAnimationPointers		; MACHAMP (44) - has cosmetic forms
	dw BellsproutAnimationPointers		; BELLSPROUT (45) - has cosmetic forms
	dw WeepinbellAnimationPointers		; WEEPINBELL (46) - has cosmetic forms
	dw VictreebelAnimationPointers		; VICTREEBEL (47) - has cosmetic forms
	dw TentacoolAnimationPointers		; TENTACOOL (48) - has cosmetic forms
	dw TentacruelAnimationPointers		; TENTACRUEL (49) - has cosmetic forms
	dw GeodudeAnimationPointers		; GEODUDE (4a) - has cosmetic forms
	dw GravelerAnimationPointers		; GRAVELER (4b) - has cosmetic forms
	dw GolemAnimationPointers		; GOLEM (4c) - has cosmetic forms
	dw PonytaAnimationPointers		; PONYTA (4d) - has cosmetic forms
	dw RapidashAnimationPointers		; RAPIDASH (4e) - has cosmetic forms
	dw SlowpokeAnimationPointers		; SLOWPOKE (4f) - has cosmetic forms
	dw SlowbroAnimationPointers		; SLOWBRO (50) - has cosmetic forms
	dw MagnemiteAnimationPointers		; MAGNEMITE (51) - has cosmetic forms
	dw MagnetonAnimationPointers		; MAGNETON (52) - has cosmetic forms
	dw FarfetchDAnimationPointers	; FARFETCHD (53) - has cosmetic forms
	dw DoduoAnimationPointers		; DODUO (54) - has cosmetic forms
	dw DodrioAnimationPointers		; DODRIO (55) - has cosmetic forms
	dw SeelAnimationPointers		; SEEL (56) - has cosmetic forms
	dw DewgongAnimationPointers		; DEWGONG (57) - has cosmetic forms
	dw GrimerAnimationPointers		; GRIMER (58) - has cosmetic forms
	dw MukAnimationPointers		; MUK (59) - has cosmetic forms
	dw ShellderAnimationPointers		; SHELLDER (5a) - has cosmetic forms
	dw CloysterAnimationPointers		; CLOYSTER (5b) - has cosmetic forms
	dw GastlyAnimationPointers		; GASTLY (5c) - has cosmetic forms
	dw HaunterAnimationPointers		; HAUNTER (5d) - has cosmetic forms
	dw GengarAnimationPointers		; GENGAR (5e) - has cosmetic forms
	dw OnixAnimationPointers		; ONIX (5f) - has cosmetic forms
	dw DrowzeeAnimationPointers		; DROWZEE (60) - has cosmetic forms
	dw HypnoAnimationPointers		; HYPNO (61) - has cosmetic forms
	dw KrabbyAnimationPointers		; KRABBY (62) - has cosmetic forms
	dw KinglerAnimationPointers		; KINGLER (63) - has cosmetic forms
	dw VoltorbAnimationPointers		; VOLTORB (64) - has cosmetic forms
	dw ElectrodeAnimationPointers		; ELECTRODE (65) - has cosmetic forms
	dw ExeggcuteAnimationPointers	; EXEGGCUTE (66) - has cosmetic forms
	dw ExeggutorAnimationPointers	; EXEGGUTOR (67) - has cosmetic forms
	dw CuboneAnimationPointers	; CUBONE (68) - has cosmetic forms
	dw MarowakAnimationPointers	; MAROWAK (69) - has cosmetic forms
	dw HitmonleeAnimationPointers					; HITMONLEE (6a) - has cosmetic forms
	dw HitmonchanAnimationPointers					; HITMONCHAN (6b) - has cosmetic forms
	dw LickitungAnimationPointers		; LICKITUNG (6c) - has cosmetic forms
	dw KoffingAnimationPointers		; KOFFING (6d) - has cosmetic forms
	dw WeezingAnimationPointers		; WEEZING (6e) - has cosmetic forms
	dw RhyhornAnimationPointers	; RHYHORN (6f) - has cosmetic forms
	dw RhydonAnimationPointers	; RHYDON (70) - has cosmetic forms
	dw ChanseyAnimationPointers		; CHANSEY (71) - has cosmetic forms
	dw TangelaAnimationPointers		; TANGELA (72) - has cosmetic forms
	dw KangaskhanAnimationPointers	; KANGASKHAN (73) - has cosmetic forms
	dw HorseaAnimationPointers		; HORSEA (74) - has cosmetic forms
	dw SeadraAnimationPointers		; SEADRA (75) - has cosmetic forms
	dw GoldeenAnimationPointers		; GOLDEEN (76) - has cosmetic forms
	dw SeakingAnimationPointers		; SEAKING (77) - has cosmetic forms
	dw StaryuAnimationPointers		; STARYU (78) - has cosmetic forms
	dw StarmieAnimationPointers		; STARMIE (79) - has cosmetic forms
	dw MrMimeAnimationPointers		; MR__MIME (7a) - has cosmetic forms
	dw ScytherAnimationPointers		; SCYTHER (7b) - has cosmetic forms
	dw JynxAnimationPointers					; JYNX (7c) - has cosmetic forms
	dw ElectabuzzAnimationPointers					; ELECTABUZZ (7d) - has cosmetic forms
	dw MagmarAnimationPointers					; MAGMAR (7e) - has cosmetic forms
	dw PinsirAnimationPointers		; PINSIR (7f) - has cosmetic forms
	dw TaurosAnimationPointers		; TAUROS (80) - has cosmetic forms
	dw MagikarpAnimationPointers		; MAGIKARP (81) - has cosmetic forms
	dw GyaradosAnimationPointers		; GYARADOS (82) - has cosmetic forms
	dw LaprasAnimationPointers	; LAPRAS (83) - has cosmetic forms
	dw DittoAnimationPointers		; DITTO (84) - has cosmetic forms
	dw EeveeAnimationPointers		; EEVEE (85) - has cosmetic forms
	dw VaporeonAnimationPointers		; VAPOREON (86) - has cosmetic forms
	dw JolteonAnimationPointers		; JOLTEON (87) - has cosmetic forms
	dw FlareonAnimationPointers		; FLAREON (88) - has cosmetic forms
	dw PorygonAnimationPointers		; PORYGON (89) - has cosmetic forms
	dw OmanyteAnimationPointers		; OMANYTE (8a) - has cosmetic forms
	dw OmastarAnimationPointers		; OMASTAR (8b) - has cosmetic forms
	dw KabutoAnimationPointers		; KABUTO (8c) - has cosmetic forms
	dw KabutopsAnimationPointers		; KABUTOPS (8d) - has cosmetic forms
	dw AerodactylAnimationPointers		; AERODACTYL (8e) - has cosmetic forms
	dw SnorlaxAnimationPointers		; SNORLAX (8f) - has cosmetic forms
	dw ArticunoAnimationPointers		; ARTICUNO (90) - has cosmetic forms
	dw ZapdosAnimationPointers		; ZAPDOS (91) - has cosmetic forms
	dw MoltresAnimationPointers		; MOLTRES (92) - has cosmetic forms
	dw DratiniAnimationPointers	; DRATINI (93) - has cosmetic forms
	dw DragonairAnimationPointers	; DRAGONAIR (94) - has cosmetic forms
	dw DragoniteAnimationPointers	; DRAGONITE (95) - has cosmetic forms
	dw MewtwoAnimationPointers		; MEWTWO (96) - has cosmetic forms
	dw MewAnimationPointers		; MEW (97) - has cosmetic forms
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
	dw CrobatAnimationPointers		; CROBAT (a9) - has cosmetic forms
	dw 0					; CHINCHOU (aa) - no cosmetic forms
	dw 0					; LANTURN (ab) - no cosmetic forms
	dw PichuAnimationPointers		; PICHU (ac) - has cosmetic forms
	dw CleffaAnimationPointers					; CLEFFA (ad) - has cosmetic forms
	dw IgglybuffAnimationPointers		; IGGLYBUFF (ae) - has cosmetic forms
	dw TogepiAnimationPointers		; TOGEPI (af) - has cosmetic forms
	dw TogeticAnimationPointers		; TOGETIC (b0) - has cosmetic forms
	dw 0					; NATU (b1) - no cosmetic forms
	dw 0					; XATU (b2) - no cosmetic forms
	dw 0					; MAREEP (b3) - no cosmetic forms
	dw 0					; FLAAFFY (b4) - no cosmetic forms
	dw 0					; AMPHAROS (b5) - no cosmetic forms
	dw BellossomAnimationPointers		; BELLOSSOM (b6) - has cosmetic forms
	dw 0					; MARILL (b7) - no cosmetic forms
	dw 0					; AZUMARILL (b8) - no cosmetic forms
	dw 0					; SUDOWOODO (b9) - no cosmetic forms
	dw PolitoedAnimationPointers		; POLITOED (ba) - has cosmetic forms
	dw 0					; HOPPIP (bb) - no cosmetic forms
	dw 0					; SKIPLOOM (bc) - no cosmetic forms
	dw 0					; JUMPLUFF (bd) - no cosmetic forms
	dw 0					; AIPOM (be) - no cosmetic forms
	dw 0					; SUNKERN (bf) - no cosmetic forms
	dw 0					; SUNFLORA (c0) - no cosmetic forms
	dw 0					; YANMA (c1) - no cosmetic forms
	dw 0					; WOOPER (c2) - no cosmetic forms
	dw 0					; QUAGSIRE (c3) - no cosmetic forms
	dw EspeonAnimationPointers		; ESPEON (c4) - has cosmetic forms
	dw UmbreonAnimationPointers		; UMBREON (c5) - has cosmetic forms
	dw 0					; MURKROW (c6) - no cosmetic forms
	dw SlowkingAnimationPointers		; SLOWKING (c7) - has cosmetic forms
	dw 0					; MISDREAVUS (c8) - no cosmetic forms
	dw UnownAnimationPointers		; UNOWN (c9) - has cosmetic forms
	dw 0					; WOBBUFFET (ca) - no cosmetic forms
	dw 0					; GIRAFARIG (cb) - no cosmetic forms
	dw 0					; PINECO (cc) - no cosmetic forms
	dw 0					; FORRETRESS (cd) - no cosmetic forms
	dw 0					; DUNSPARCE (ce) - no cosmetic forms
	dw 0					; GLIGAR (cf) - no cosmetic forms
	dw SteelixAnimationPointers		; STEELIX (d0) - has cosmetic forms
	dw 0					; SNUBBULL (d1) - no cosmetic forms
	dw 0					; GRANBULL (d2) - no cosmetic forms
	dw 0					; QWILFISH (d3) - no cosmetic forms
	dw ScizorAnimationPointers		; SCIZOR (d4) - has cosmetic forms
	dw ShuckleAnimationPointers		; SHUCKLE (d5) - has cosmetic forms
	dw 0					; HERACROSS (d6) - no cosmetic forms
	dw 0					; SNEASEL (d7) - no cosmetic forms
	dw TeddiursaAnimationPointers	; TEDDIURSA (d8) - has cosmetic forms
	dw UrsaringAnimationPointers	; URSARING (d9) - has cosmetic forms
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
	dw KingdraAnimationPointers		; KINGDRA (e6) - has cosmetic forms
	dw 0					; PHANPY (e7) - no cosmetic forms
	dw 0					; DONPHAN (e8) - no cosmetic forms
	dw Porygon2AnimationPointers		; PORYGON2 (e9) - has cosmetic forms
	dw 0					; STANTLER (ea) - no cosmetic forms
	dw 0					; SMEARGLE (eb) - no cosmetic forms
	dw TyrogueAnimationPointers					; TYROGUE (ec) - has cosmetic forms
	dw HitmontopAnimationPointers					; HITMONTOP (ed) - has cosmetic forms
	dw SmoochumAnimationPointers					; SMOOCHUM (ee) - has cosmetic forms
	dw ElekidAnimationPointers					; ELEKID (ef) - has cosmetic forms
	dw MagbyAnimationPointers					; MAGBY (f0) - has cosmetic forms
	dw 0					; MILTANK (f1) - no cosmetic forms
	dw BlisseyAnimationPointers		; BLISSEY (f2) - has cosmetic forms
	dw 0					; RAIKOU (f3) - no cosmetic forms
	dw 0					; ENTEI (f4) - no cosmetic forms
	dw SuicuneAnimationPointers		; SUICUNE (f5) - has cosmetic forms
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

; Master table for Pokemon idle animation pointers  
CosmeticFormIdleAnimationPointers:
	table_width 2
	dw BulbasaurAnimationIdlePointers		; BULBASAUR (01) - has cosmetic forms
	dw IvysaurAnimationIdlePointers		; IVYSAUR (02) - has cosmetic forms
	dw VenusaurAnimationIdlePointers		; VENUSAUR (03) - has cosmetic forms
	dw CharmanderAnimationIdlePointers		; CHARMANDER (04) - has cosmetic forms
	dw CharmeleonAnimationIdlePointers	; CHARMELEON (05) - has cosmetic forms
	dw CharizardAnimationIdlePointers	; CHARIZARD (06) - has cosmetic forms
	dw SquirtleAnimationIdlePointers		; SQUIRTLE (07) - has cosmetic forms
	dw WartortleAnimationIdlePointers		; WARTORTLE (08) - has cosmetic forms
	dw BlastoiseAnimationIdlePointers		; BLASTOISE (09) - has cosmetic forms
	dw CaterpieAnimationIdlePointers		; CATERPIE (0a) - has cosmetic forms
	dw MetapodAnimationIdlePointers		; METAPOD (0b) - has cosmetic forms
	dw ButterfreeAnimationIdlePointers		; BUTTERFREE (0c) - has cosmetic forms
	dw WeedleAnimationIdlePointers		; WEEDLE (0d) - has cosmetic forms
	dw KakunaAnimationIdlePointers		; KAKUNA (0e) - has cosmetic forms
	dw BeedrillAnimationIdlePointers		; BEEDRILL (0f) - has cosmetic forms
	dw PidgeyAnimationIdlePointers		; PIDGEY (10) - has cosmetic forms
	dw PidgeottoAnimationIdlePointers		; PIDGEOTTO (11) - has cosmetic forms
	dw PidgeotAnimationIdlePointers		; PIDGEOT (12) - has cosmetic forms
	dw RattataAnimationIdlePointers		; RATTATA (13) - has cosmetic forms
	dw RaticateAnimationIdlePointers		; RATICATE (14) - has cosmetic forms
	dw SpearowAnimationIdlePointers		; SPEAROW (15) - has cosmetic forms
	dw FearowAnimationIdlePointers		; FEAROW (16) - has cosmetic forms
	dw EkansAnimationIdlePointers		; EKANS (17) - has cosmetic forms
	dw ArbokAnimationIdlePointers		; ARBOK (18) - has cosmetic forms
	dw PikachuAnimationIdlePointers		; PIKACHU (19) - has cosmetic forms
	dw RaichuAnimationIdlePointers		; RAICHU (1a) - has cosmetic forms
	dw SandshrewAnimationIdlePointers		; SANDSHREW (1b) - has cosmetic forms
	dw SandslashAnimationIdlePointers		; SANDSLASH (1c) - has cosmetic forms
	dw NidoranFAnimationIdlePointers		; NIDORAN_F (1d) - has cosmetic forms
	dw NidorinaAnimationIdlePointers		; NIDORINA (1e) - has cosmetic forms
	dw NidoqueenAnimationIdlePointers		; NIDOQUEEN (1f) - has cosmetic forms
	dw NidoranMAnimationIdlePointers		; NIDORAN_M (20) - has cosmetic forms
	dw NidorinoAnimationIdlePointers		; NIDORINO (21) - has cosmetic forms
	dw NidokingAnimationIdlePointers		; NIDOKING (22) - has cosmetic forms
	dw ClefairyAnimationIdlePointers                           		; CLEFAIRY (23) - has cosmetic forms
	dw ClefableAnimationIdlePointers                           		; CLEFABLE (24) - has cosmetic forms
	dw VulpixAnimationIdlePointers		; VULPIX (25) - has cosmetic forms
	dw NinetalesAnimationIdlePointers		; NINETALES (26) - has cosmetic forms
	dw JigglypuffAnimationIdlePointers		; JIGGLYPUFF (27) - has cosmetic forms
	dw WigglytuffAnimationIdlePointers		; WIGGLYTUFF (28) - has cosmetic forms
	dw ZubatAnimationIdlePointers		; ZUBAT (29) - has cosmetic forms
	dw GolbatAnimationIdlePointers		; GOLBAT (2a) - has cosmetic forms
	dw OddishAnimationIdlePointers		; ODDISH (2b) - has cosmetic forms
	dw GloomAnimationIdlePointers		; GLOOM (2c) - has cosmetic forms
	dw VileplumeAnimationIdlePointers		; VILEPLUME (2d) - has cosmetic forms
	dw ParasAnimationIdlePointers		; PARAS (2e) - has cosmetic forms
	dw ParasectAnimationIdlePointers		; PARASECT (2f) - has cosmetic forms
	dw VenonatAnimationIdlePointers	; VENONAT (30) - has cosmetic forms
	dw VenomothAnimationIdlePointers	; VENOMOTH (31) - has cosmetic forms
	dw DiglettAnimationIdlePointers		; DIGLETT (32) - has cosmetic forms
	dw DugtrioAnimationIdlePointers		; DUGTRIO (33) - has cosmetic forms
	dw MeowthAnimationIdlePointers		; MEOWTH (34) - has cosmetic forms
	dw PersianAnimationIdlePointers		; PERSIAN (35) - has cosmetic forms
	dw PsyduckAnimationIdlePointers		; PSYDUCK (36) - has cosmetic forms
	dw GolduckAnimationIdlePointers		; GOLDUCK (37) - has cosmetic forms
	dw MankeyAnimationIdlePointers		; MANKEY (38) - has cosmetic forms
	dw PrimeapeAnimationIdlePointers		; PRIMEAPE (39) - has cosmetic forms
	dw GrowlitheAnimationIdlePointers		; GROWLITHE (3a) - has cosmetic forms
	dw ArcanineAnimationIdlePointers		; ARCANINE (3b) - has cosmetic forms
	dw PoliwagAnimationIdlePointers		; POLIWAG (3c) - has cosmetic forms
	dw PoliwhirlAnimationIdlePointers		; POLIWHIRL (3d) - has cosmetic forms
	dw PoliwrathAnimationIdlePointers		; POLIWRATH (3e) - has cosmetic forms
	dw AbraAnimationIdlePointers		; ABRA (3f) - has cosmetic forms
	dw KadabraAnimationIdlePointers		; KADABRA (40) - has cosmetic forms
	dw AlakazamAnimationIdlePointers		; ALAKAZAM (41) - has cosmetic forms
	dw MachopAnimationIdlePointers		; MACHOP (42) - has cosmetic forms
	dw MachokeAnimationIdlePointers		; MACHOKE (43) - has cosmetic forms
	dw MachampAnimationIdlePointers		; MACHAMP (44) - has cosmetic forms
	dw BellsproutAnimationIdlePointers		; BELLSPROUT (45) - has cosmetic forms
	dw WeepinbellAnimationIdlePointers		; WEEPINBELL (46) - has cosmetic forms
	dw VictreebelAnimationIdlePointers		; VICTREEBEL (47) - has cosmetic forms
	dw TentacoolAnimationIdlePointers		; TENTACOOL (48) - has cosmetic forms
	dw TentacruelAnimationIdlePointers		; TENTACRUEL (49) - has cosmetic forms
	dw GeodudeAnimationIdlePointers		; GEODUDE (4a) - has cosmetic forms
	dw GravelerAnimationIdlePointers		; GRAVELER (4b) - has cosmetic forms
	dw GolemAnimationIdlePointers		; GOLEM (4c) - has cosmetic forms
	dw PonytaAnimationIdlePointers		; PONYTA (4d) - has cosmetic forms
	dw RapidashAnimationIdlePointers		; RAPIDASH (4e) - has cosmetic forms
	dw SlowpokeAnimationIdlePointers		; SLOWPOKE (4f) - has cosmetic forms
	dw SlowbroAnimationIdlePointers		; SLOWBRO (50) - has cosmetic forms
	dw MagnemiteAnimationIdlePointers		; MAGNEMITE (51) - has cosmetic forms
	dw MagnetonAnimationIdlePointers		; MAGNETON (52) - has cosmetic forms
	dw FarfetchDAnimationIdlePointers	; FARFETCHD (53) - has cosmetic forms
	dw DoduoAnimationIdlePointers		; DODUO (54) - has cosmetic forms
	dw DodrioAnimationIdlePointers		; DODRIO (55) - has cosmetic forms
	dw SeelAnimationIdlePointers		; SEEL (56) - has cosmetic forms
	dw DewgongAnimationIdlePointers		; DEWGONG (57) - has cosmetic forms
	dw GrimerAnimationIdlePointers		; GRIMER (58) - has cosmetic forms
	dw MukAnimationIdlePointers		; MUK (59) - has cosmetic forms
	dw ShellderAnimationIdlePointers		; SHELLDER (5a) - has cosmetic forms
	dw CloysterAnimationIdlePointers		; CLOYSTER (5b) - has cosmetic forms
	dw GastlyAnimationIdlePointers		; GASTLY (5c) - has cosmetic forms
	dw HaunterAnimationIdlePointers		; HAUNTER (5d) - has cosmetic forms
	dw GengarAnimationIdlePointers		; GENGAR (5e) - has cosmetic forms
	dw OnixAnimationIdlePointers		; ONIX (5f) - has cosmetic forms
	dw DrowzeeAnimationIdlePointers		; DROWZEE (60) - has cosmetic forms
	dw HypnoAnimationIdlePointers		; HYPNO (61) - has cosmetic forms
	dw KrabbyAnimationIdlePointers		; KRABBY (62) - has cosmetic forms
	dw KinglerAnimationIdlePointers		; KINGLER (63) - has cosmetic forms
	dw VoltorbAnimationIdlePointers		; VOLTORB (64) - has cosmetic forms
	dw ElectrodeAnimationIdlePointers	; ELECTRODE (65) - has cosmetic forms
	dw ExeggcuteAnimationIdlePointers	; EXEGGCUTE (66) - has cosmetic forms
	dw ExeggutorAnimationIdlePointers	; EXEGGUTOR (67) - has cosmetic forms
	dw CuboneAnimationIdlePointers	; CUBONE (68) - has cosmetic forms
	dw MarowakAnimationIdlePointers	; MAROWAK (69) - has cosmetic forms
	dw HitmonleeAnimationIdlePointers                           		; HITMONLEE (6a) - has cosmetic forms
	dw HitmonchanAnimationIdlePointers                           		; HITMONCHAN (6b) - has cosmetic forms
	dw LickitungAnimationIdlePointers		; LICKITUNG (6c) - has cosmetic forms
	dw KoffingAnimationIdlePointers		; KOFFING (6d) - has cosmetic forms
	dw WeezingAnimationIdlePointers		; WEEZING (6e) - has cosmetic forms
	dw RhyhornAnimationIdlePointers	; RHYHORN (6f) - has cosmetic forms
	dw RhydonAnimationIdlePointers	; RHYDON (70) - has cosmetic forms
	dw ChanseyAnimationIdlePointers		; CHANSEY (71) - has cosmetic forms
	dw TangelaAnimationIdlePointers		; TANGELA (72) - has cosmetic forms
	dw KangaskhanAnimationIdlePointers	; KANGASKHAN (73) - has cosmetic forms
	dw HorseaAnimationIdlePointers		; HORSEA (74) - has cosmetic forms
	dw SeadraAnimationIdlePointers		; SEADRA (75) - has cosmetic forms
	dw GoldeenAnimationIdlePointers		; GOLDEEN (76) - has cosmetic forms
	dw SeakingAnimationIdlePointers		; SEAKING (77) - has cosmetic forms
	dw StaryuAnimationIdlePointers		; STARYU (78) - has cosmetic forms
	dw StarmieAnimationIdlePointers		; STARMIE (79) - has cosmetic forms
	dw MrMimeAnimationIdlePointers		; MR__MIME (7a) - has cosmetic forms
	dw ScytherAnimationIdlePointers		; SCYTHER (7b) - has cosmetic forms
	dw JynxAnimationIdlePointers                           		; JYNX (7c) - has cosmetic forms
	dw ElectabuzzAnimationIdlePointers                           		; ELECTABUZZ (7d) - has cosmetic forms
	dw MagmarAnimationIdlePointers                           		; MAGMAR (7e) - has cosmetic forms
	dw PinsirAnimationIdlePointers		; PINSIR (7f) - has cosmetic forms
	dw TaurosAnimationIdlePointers		; TAUROS (80) - has cosmetic forms
	dw MagikarpAnimationIdlePointers        ; MAGIKARP (81) - no cosmetic forms
	dw GyaradosAnimationIdlePointers		; GYARADOS (82) - has cosmetic forms
	dw LaprasAnimationIdlePointers	; LAPRAS (83) - has cosmetic forms
	dw DittoAnimationIdlePointers		; DITTO (84) - has cosmetic forms
	dw EeveeAnimationIdlePointers		; EEVEE (85) - has cosmetic forms
	dw VaporeonAnimationIdlePointers		; VAPOREON (86) - has cosmetic forms
	dw JolteonAnimationIdlePointers		; JOLTEON (87) - has cosmetic forms
	dw FlareonAnimationIdlePointers		; FLAREON (88) - has cosmetic forms
	dw PorygonAnimationIdlePointers		; PORYGON (89) - has cosmetic forms
	dw OmanyteAnimationIdlePointers		; OMANYTE (8a) - has cosmetic forms
	dw OmastarAnimationIdlePointers		; OMASTAR (8b) - has cosmetic forms
	dw KabutoAnimationIdlePointers		; KABUTO (8c) - has cosmetic forms
	dw KabutopsAnimationIdlePointers		; KABUTOPS (8d) - has cosmetic forms
	dw AerodactylAnimationIdlePointers		; AERODACTYL (8e) - has cosmetic forms
	dw SnorlaxAnimationIdlePointers		; SNORLAX (8f) - has cosmetic forms
	dw ArticunoAnimationIdlePointers		; ARTICUNO (90) - has cosmetic forms
	dw ZapdosAnimationIdlePointers		; ZAPDOS (91) - has cosmetic forms
	dw MoltresAnimationIdlePointers		; MOLTRES (92) - has cosmetic forms
	dw DratiniAnimationIdlePointers	; DRATINI (93) - has cosmetic forms
	dw DragonairAnimationIdlePointers	; DRAGONAIR (94) - has cosmetic forms
	dw DragoniteAnimationIdlePointers	; DRAGONITE (95) - has cosmetic forms
	dw MewtwoAnimationIdlePointers		; MEWTWO (96) - has cosmetic forms
	dw MewAnimationIdlePointers		; MEW (97) - has cosmetic forms
	dw 0                           		; CHIKORITA (98) - no cosmetic forms
	dw 0                           		; BAYLEEF (99) - no cosmetic forms
	dw 0                           		; MEGANIUM (9a) - no cosmetic forms
	dw 0                           		; CYNDAQUIL (9b) - no cosmetic forms
	dw 0                           		; QUILAVA (9c) - no cosmetic forms
	dw 0                           		; TYPHLOSION (9d) - no cosmetic forms
	dw 0                           		; TOTODILE (9e) - no cosmetic forms
	dw 0                           		; CROCONAW (9f) - no cosmetic forms
	dw 0                           		; FERALIGATR (a0) - no cosmetic forms
	dw 0                           		; SENTRET (a1) - no cosmetic forms
	dw 0                           		; FURRET (a2) - no cosmetic forms
	dw 0                           		; HOOTHOOT (a3) - no cosmetic forms
	dw 0                           		; NOCTOWL (a4) - no cosmetic forms
	dw 0                           		; LEDYBA (a5) - no cosmetic forms
	dw 0                           		; LEDIAN (a6) - no cosmetic forms
	dw 0                           		; SPINARAK (a7) - no cosmetic forms
	dw 0                           		; ARIADOS (a8) - no cosmetic forms
	dw CrobatAnimationIdlePointers		; CROBAT (a9) - has cosmetic forms
	dw 0                           		; CHINCHOU (aa) - no cosmetic forms
	dw 0                           		; LANTURN (ab) - no cosmetic forms
	dw PichuAnimationIdlePointers		; PICHU (ac) - has cosmetic forms
	dw CleffaAnimationIdlePointers                           		; CLEFFA (ad) - has cosmetic forms
	dw IgglybuffAnimationIdlePointers		; IGGLYBUFF (ae) - has cosmetic forms
	dw TogepiAnimationIdlePointers	; TOGEPI (af) - has cosmetic forms
	dw TogeticAnimationIdlePointers	; TOGETIC (b0) - has cosmetic forms
	dw 0                           		; NATU (b1) - no cosmetic forms
	dw 0                           		; XATU (b2) - no cosmetic forms
	dw 0                           		; MAREEP (b3) - no cosmetic forms
	dw 0                           		; FLAAFFY (b4) - no cosmetic forms
	dw 0                           		; AMPHAROS (b5) - no cosmetic forms
	dw BellossomAnimationIdlePointers		; BELLOSSOM (b6) - has cosmetic forms
	dw 0                           		; MARILL (b7) - no cosmetic forms
	dw 0                           		; AZUMARILL (b8) - no cosmetic forms
	dw 0                           		; SUDOWOODO (b9) - no cosmetic forms
	dw PolitoedAnimationIdlePointers		; POLITOED (ba) - has cosmetic forms
	dw 0                           		; HOPPIP (bb) - no cosmetic forms
	dw 0                           		; SKIPLOOM (bc) - no cosmetic forms
	dw 0                           		; JUMPLUFF (bd) - no cosmetic forms
	dw 0                           		; AIPOM (be) - no cosmetic forms
	dw 0                           		; SUNKERN (bf) - no cosmetic forms
	dw 0                           		; SUNFLORA (c0) - no cosmetic forms
	dw 0                           		; YANMA (c1) - no cosmetic forms
	dw 0                           		; WOOPER (c2) - no cosmetic forms
	dw 0                           		; QUAGSIRE (c3) - no cosmetic forms
	dw EspeonAnimationIdlePointers		; ESPEON (c4) - has cosmetic forms
	dw UmbreonAnimationIdlePointers		; UMBREON (c5) - has cosmetic forms
	dw 0                           		; MURKROW (c6) - no cosmetic forms
	dw SlowkingAnimationIdlePointers		; SLOWKING (c7) - has cosmetic forms
	dw 0                           		; MISDREAVUS (c8) - no cosmetic forms
	dw UnownAnimationIdlePointers  		; UNOWN (c9) - has cosmetic forms
	dw 0                           		; WOBBUFFET (ca) - no cosmetic forms
	dw 0                           		; GIRAFARIG (cb) - no cosmetic forms
	dw 0                           		; PINECO (cc) - no cosmetic forms
	dw 0                           		; FORRETRESS (cd) - no cosmetic forms
	dw 0                           		; DUNSPARCE (ce) - no cosmetic forms
	dw 0                           		; GLIGAR (cf) - no cosmetic forms
	dw SteelixAnimationIdlePointers		; STEELIX (d0) - has cosmetic forms
	dw 0                           		; SNUBBULL (d1) - no cosmetic forms
	dw 0                           		; GRANBULL (d2) - no cosmetic forms
	dw 0                           		; QWILFISH (d3) - no cosmetic forms
	dw ScizorAnimationIdlePointers		; SCIZOR (d4) - has cosmetic forms
	dw ShuckleAnimationIdlePointers		; SHUCKLE (d5) - has cosmetic forms
	dw 0                           		; HERACROSS (d6) - no cosmetic forms
	dw 0                           		; SNEASEL (d7) - no cosmetic forms
	dw TeddiursaAnimationIdlePointers	; TEDDIURSA (d8) - has cosmetic forms
	dw UrsaringAnimationIdlePointers	; URSARING (d9) - has cosmetic forms
	dw 0                           		; SLUGMA (da) - no cosmetic forms
	dw 0                           		; MAGCARGO (db) - no cosmetic forms
	dw 0                           		; SWINUB (dc) - no cosmetic forms
	dw 0                           		; PILOSWINE (dd) - no cosmetic forms
	dw 0                           		; CORSOLA (de) - no cosmetic forms
	dw 0                           		; REMORAID (df) - no cosmetic forms
	dw 0                           		; OCTILLERY (e0) - no cosmetic forms
	dw 0                           		; DELIBIRD (e1) - no cosmetic forms
	dw 0                           		; MANTINE (e2) - no cosmetic forms
	dw 0                           		; SKARMORY (e3) - no cosmetic forms
	dw 0                           		; HOUNDOUR (e4) - no cosmetic forms
	dw 0                           		; HOUNDOOM (e5) - no cosmetic forms
	dw KingdraAnimationIdlePointers		; KINGDRA (e6) - has cosmetic forms
	dw 0                           		; PHANPY (e7) - no cosmetic forms
	dw 0                           		; DONPHAN (e8) - no cosmetic forms
	dw Porygon2AnimationIdlePointers		; PORYGON2 (e9) - has cosmetic forms
	dw 0                           		; STANTLER (ea) - no cosmetic forms
	dw 0                           		; SMEARGLE (eb) - no cosmetic forms
	dw TyrogueAnimationIdlePointers                           		; TYROGUE (ec) - has cosmetic forms
	dw HitmontopAnimationIdlePointers                           		; HITMONTOP (ed) - has cosmetic forms
	dw SmoochumAnimationIdlePointers                           		; SMOOCHUM (ee) - has cosmetic forms
	dw ElekidAnimationIdlePointers                           		; ELEKID (ef) - has cosmetic forms
	dw MagbyAnimationIdlePointers                           		; MAGBY (f0) - has cosmetic forms
	dw 0                           		; MILTANK (f1) - no cosmetic forms
	dw BlisseyAnimationIdlePointers		; BLISSEY (f2) - has cosmetic forms
	dw 0                           		; RAIKOU (f3) - no cosmetic forms
	dw 0                           		; ENTEI (f4) - no cosmetic forms
	dw SuicuneAnimationIdlePointers		; SUICUNE (f5) - has cosmetic forms
	dw 0                           		; LARVITAR (f6) - no cosmetic forms
	dw 0                           		; PUPITAR (f7) - no cosmetic forms
	dw 0                           		; TYRANITAR (f8) - no cosmetic forms
	dw 0                           		; LUGIA (f9) - no cosmetic forms
	dw 0                           		; HO_OH (fa) - no cosmetic forms
	dw 0                           		; CELEBI (fb) - no cosmetic forms
	dw 0					; NEW_MON_1 (fc)
	dw 0					; NEW_MON_2 (fd)
	dw 0					; NEW_MON_3 (fe)
	dw 0					; NEW_MON_4 (ff)
	dw 0					; NEW_MON_5 (100)
	assert_table_length NUM_POKEMON

; Animation Pointers
PikachuAnimationPointers:
	table_width 2
	dw PikachuPlainAnimation
	dw PikachuSurfAnimation
	dw PikachuFlyAnimation
	dw PikachuRBAnimation
	assert_table_length NUM_PIKACHU_FORMS

CharmeleonAnimationPointers:
	table_width 2
	dw CharmeleonPlainAnimation
	dw CharmeleonRocketAnimation
	dw CharmeleonRBAnimation
	assert_table_length NUM_CHARMELEON_FORMS

CharizardAnimationPointers:
	table_width 2
	dw CharizardPlainAnimation
	dw CharizardRocketAnimation
	dw CharizardRBAnimation
	assert_table_length NUM_CHARIZARD_FORMS

WeezingAnimationPointers:
	table_width 2
	dw WeezingPlainAnimation
	dw WeezingRocketAnimation
	dw WeezingRBAnimation
	assert_table_length NUM_WEEZING_FORMS

CrobatAnimationPointers:
	table_width 2
	dw CrobatPlainAnimation
	dw CrobatRocketAnimation
	dw CrobatBetaAnimation
	assert_table_length NUM_CROBAT_FORMS

ElectrodeAnimationPointers:
	table_width 2
	dw ElectrodePlainAnimation
	dw ElectrodeRocketAnimation
	dw ElectrodeRBAnimation
	assert_table_length NUM_ELECTRODE_FORMS

ArbokAnimationPointers:
	table_width 2
	dw ArbokPlainAnimation
	dw ArbokRocketAnimation
	dw ArbokRBAnimation
	assert_table_length NUM_ARBOK_FORMS

GolbatAnimationPointers:
	table_width 2
	dw GolbatPlainAnimation
	dw GolbatRocketAnimation
	dw GolbatRBAnimation
	assert_table_length NUM_GOLBAT_FORMS

SnorlaxAnimationPointers:
	table_width 2
	dw SnorlaxPlainAnimation
	dw SnorlaxApricornAnimation
	dw SnorlaxRBAnimation
	assert_table_length NUM_SNORLAX_FORMS

ShuckleAnimationPointers:
	table_width 2
	dw ShucklePlainAnimation
	dw ShuckleShuckieNeutralAnimation
	dw ShuckleShuckieHappyAnimation
	assert_table_length NUM_SHUCKLE_FORMS

UnownAnimationPointers:
	table_width 2
	dw UnownAAnimation
	dw UnownBAnimation
	dw UnownCAnimation
	dw UnownDAnimation
	dw UnownEAnimation
	dw UnownFAnimation
	dw UnownGAnimation
	dw UnownHAnimation
	dw UnownIAnimation
	dw UnownJAnimation
	dw UnownKAnimation
	dw UnownLAnimation
	dw UnownMAnimation
	dw UnownNAnimation
	dw UnownOAnimation
	dw UnownPAnimation
	dw UnownQAnimation
	dw UnownRAnimation
	dw UnownSAnimation
	dw UnownTAnimation
	dw UnownUAnimation
	dw UnownVAnimation
	dw UnownWAnimation
	dw UnownXAnimation
	dw UnownYAnimation
	dw UnownZAnimation
	assert_table_length NUM_UNOWN

MagikarpAnimationPointers:
	table_width 2
	dw MagikarpPlainAnimation
	dw MagikarpXSAnimation
	dw MagikarpXLAnimation
	dw MagikarpRBAnimation
	assert_table_length NUM_MAGIKARP_FORMS

; Idle Animation Pointers
PikachuAnimationIdlePointers:
	table_width 2
	dw PikachuPlainAnimationIdle
	dw PikachuSurfAnimationIdle
	dw PikachuFlyAnimationIdle
	dw PikachuRBAnimationIdle
	assert_table_length NUM_PIKACHU_FORMS

CharmeleonAnimationIdlePointers:
	table_width 2
	dw CharmeleonPlainAnimationIdle
	dw CharmeleonRocketAnimationIdle
	dw CharmeleonRBAnimationIdle
	assert_table_length NUM_CHARMELEON_FORMS

CharizardAnimationIdlePointers:
	table_width 2
	dw CharizardPlainAnimationIdle
	dw CharizardRocketAnimationIdle
	dw CharizardRBAnimationIdle
	assert_table_length NUM_CHARIZARD_FORMS

WeezingAnimationIdlePointers:
	table_width 2
	dw WeezingPlainAnimationIdle
	dw WeezingRocketAnimationIdle
	dw WeezingRBAnimationIdle
	assert_table_length NUM_WEEZING_FORMS

CrobatAnimationIdlePointers:
	table_width 2
	dw CrobatPlainAnimationIdle
	dw CrobatRocketAnimationIdle
	dw CrobatBetaAnimationIdle
	assert_table_length NUM_CROBAT_FORMS

ElectrodeAnimationIdlePointers:
	table_width 2
	dw ElectrodePlainAnimationIdle
	dw ElectrodeRocketAnimationIdle
	dw ElectrodeRBAnimationIdle
	assert_table_length NUM_ELECTRODE_FORMS

ArbokAnimationIdlePointers:
	table_width 2
	dw ArbokPlainAnimationIdle
	dw ArbokRocketAnimationIdle
	dw ArbokRBAnimationIdle
	assert_table_length NUM_ARBOK_FORMS

GolbatAnimationIdlePointers:
	table_width 2
	dw GolbatPlainAnimationIdle
	dw GolbatRocketAnimationIdle
	dw GolbatRBAnimationIdle
	assert_table_length NUM_GOLBAT_FORMS

SnorlaxAnimationIdlePointers:
	table_width 2
	dw SnorlaxPlainAnimationIdle
	dw SnorlaxApricornAnimationIdle
	dw SnorlaxRBAnimationIdle
	assert_table_length NUM_SNORLAX_FORMS

ShuckleAnimationIdlePointers:
	table_width 2
	dw ShucklePlainAnimationIdle
	dw ShuckleShuckieNeutralAnimationIdle
	dw ShuckleShuckieHappyAnimationIdle
	assert_table_length NUM_SHUCKLE_FORMS

UnownAnimationIdlePointers:
	table_width 2
	dw UnownAAnimationIdle
	dw UnownBAnimationIdle
	dw UnownCAnimationIdle
	dw UnownDAnimationIdle
	dw UnownEAnimationIdle
	dw UnownFAnimationIdle
	dw UnownGAnimationIdle
	dw UnownHAnimationIdle
	dw UnownIAnimationIdle
	dw UnownJAnimationIdle
	dw UnownKAnimationIdle
	dw UnownLAnimationIdle
	dw UnownMAnimationIdle
	dw UnownNAnimationIdle
	dw UnownOAnimationIdle
	dw UnownPAnimationIdle
	dw UnownQAnimationIdle
	dw UnownRAnimationIdle
	dw UnownSAnimationIdle
	dw UnownTAnimationIdle
	dw UnownUAnimationIdle
	dw UnownVAnimationIdle
	dw UnownWAnimationIdle
	dw UnownXAnimationIdle
	dw UnownYAnimationIdle
	dw UnownZAnimationIdle
	assert_table_length NUM_UNOWN

MagikarpAnimationIdlePointers:
	table_width 2
	dw MagikarpPlainAnimationIdle
	dw MagikarpXSAnimationIdle
	dw MagikarpXLAnimationIdle
	dw MagikarpRBAnimationIdle
	assert_table_length NUM_MAGIKARP_FORMS

MachopAnimationPointers:
	table_width 2
	dw MachopPlainAnimation
	dw MachopRBAnimation
	assert_table_length NUM_MACHOP_FORMS

MachopAnimationIdlePointers:
	table_width 2
	dw MachopPlainAnimationIdle
	dw MachopRBAnimationIdle
	assert_table_length NUM_MACHOP_FORMS

MachokeAnimationPointers:
	table_width 2
	dw MachokePlainAnimation
	dw MachokeRBAnimation
	assert_table_length NUM_MACHOKE_FORMS

MachokeAnimationIdlePointers:
	table_width 2
	dw MachokePlainAnimationIdle
	dw MachokeRBAnimationIdle
	assert_table_length NUM_MACHOKE_FORMS

MachampAnimationPointers:
	table_width 2
	dw MachampPlainAnimation
	dw MachampRBAnimation
	assert_table_length NUM_MACHAMP_FORMS

MachampAnimationIdlePointers:
	table_width 2
	dw MachampPlainAnimationIdle
	dw MachampRBAnimationIdle
	assert_table_length NUM_MACHAMP_FORMS

TentacoolAnimationPointers:
	table_width 2
	dw TentacoolPlainAnimation
	dw TentacoolRBAnimation
	assert_table_length NUM_TENTACOOL_FORMS

TentacoolAnimationIdlePointers:
	table_width 2
	dw TentacoolPlainAnimationIdle
	dw TentacoolRBAnimationIdle
	assert_table_length NUM_TENTACOOL_FORMS

TentacruelAnimationPointers:
	table_width 2
	dw TentacruelPlainAnimation
	dw TentacruelRBAnimation
	assert_table_length NUM_TENTACRUEL_FORMS

TentacruelAnimationIdlePointers:
	table_width 2
	dw TentacruelPlainAnimationIdle
	dw TentacruelRBAnimationIdle
	assert_table_length NUM_TENTACRUEL_FORMS

IgglybuffAnimationPointers:
	table_width 2
	dw IgglybuffPlainAnimation
	dw IgglybuffBetaAnimation
	assert_table_length NUM_IGGLYBUFF_FORMS

JigglypuffAnimationPointers:
	table_width 2
	dw JigglypuffPlainAnimation
	dw JigglypuffRBAnimation
	assert_table_length NUM_JIGGLYPUFF_FORMS

WigglytuffAnimationPointers:
	table_width 2
	dw WigglytuffPlainAnimation
	dw WigglytuffRBAnimation
	assert_table_length NUM_WIGGLYTUFF_FORMS

NidoranMAnimationPointers:
	table_width 2
	dw NidoranMPlainAnimation
	dw NidoranMRBAnimation
	assert_table_length NUM_NIDORAN_M_FORMS

NidorinoAnimationPointers:
	table_width 2
	dw NidorinoPlainAnimation
	dw NidorinoRBAnimation
	assert_table_length NUM_NIDORINO_FORMS

NidokingAnimationPointers:
	table_width 2
	dw NidokingPlainAnimation
	dw NidokingRBAnimation
	assert_table_length NUM_NIDOKING_FORMS

NidoranFAnimationPointers:
	table_width 2
	dw NidoranFPlainAnimation
	dw NidoranFRBAnimation
	assert_table_length NUM_NIDORAN_F_FORMS

NidorinaAnimationPointers:
	table_width 2
	dw NidorinaPlainAnimation
	dw NidorinaRBAnimation
	assert_table_length NUM_NIDORINA_FORMS

NidoqueenAnimationPointers:
	table_width 2
	dw NidoqueenPlainAnimation
	dw NidoqueenRBAnimation
	assert_table_length NUM_NIDOQUEEN_FORMS

ZubatAnimationPointers:
	table_width 2
	dw ZubatPlainAnimation
	dw ZubatPlainAnimation ; looks plain
	dw ZubatRBAnimation
	assert_table_length NUM_ZUBAT_FORMS

GeodudeAnimationPointers:
	table_width 2
	dw GeodudePlainAnimation
	dw GeodudeRBAnimation
	assert_table_length NUM_GEODUDE_FORMS

GravelerAnimationPointers:
	table_width 2
	dw GravelerPlainAnimation
	dw GravelerRBAnimation
	assert_table_length NUM_GRAVELER_FORMS

GolemAnimationPointers:
	table_width 2
	dw GolemPlainAnimation
	dw GolemRBAnimation
	assert_table_length NUM_GOLEM_FORMS

ShellderAnimationPointers:
	table_width 2
	dw ShellderPlainAnimation
	dw ShellderRBAnimation
	assert_table_length NUM_SHELLDER_FORMS

CloysterAnimationPointers:
	table_width 2
	dw CloysterPlainAnimation
	dw CloysterRBAnimation
	assert_table_length NUM_CLOYSTER_FORMS

GastlyAnimationPointers:
	table_width 2
	dw GastlyPlainAnimation
	dw GastlyRBAnimation
	assert_table_length NUM_GASTLY_FORMS

HaunterAnimationPointers:
	table_width 2
	dw HaunterPlainAnimation
	dw HaunterRBAnimation
	assert_table_length NUM_HAUNTER_FORMS

GengarAnimationPointers:
	table_width 2
	dw GengarPlainAnimation
	dw GengarRBAnimation
	assert_table_length NUM_GENGAR_FORMS

KoffingAnimationPointers:
	table_width 2
	dw KoffingPlainAnimation
	dw KoffingPlainAnimation ; looks plain
	dw KoffingRBAnimation
	assert_table_length NUM_KOFFING_FORMS

HorseaAnimationPointers:
	table_width 2
	dw HorseaPlainAnimation
	dw HorseaRBAnimation
	assert_table_length NUM_HORSEA_FORMS

SeadraAnimationPointers:
	table_width 2
	dw SeadraPlainAnimation
	dw SeadraRBAnimation
	assert_table_length NUM_SEADRA_FORMS

KingdraAnimationPointers:
	table_width 2
	dw KingdraPlainAnimation
	dw KingdraBetaAnimation
	assert_table_length NUM_KINGDRA_FORMS

PsyduckAnimationPointers:
	table_width 2
	dw PsyduckPlainAnimation
	dw PsyduckRBAnimation
	assert_table_length NUM_PSYDUCK_FORMS

GolduckAnimationPointers:
	table_width 2
	dw GolduckPlainAnimation
	dw GolduckRBAnimation
	assert_table_length NUM_GOLDUCK_FORMS

GyaradosAnimationPointers:
	table_width 2
	dw GyaradosPlainAnimation
	dw GyaradosPlainAnimation ; looks plain
	dw GyaradosPlainAnimation ; looks plain
	dw GyaradosRBAnimation
	assert_table_length NUM_GYARADOS_FORMS

StaryuAnimationPointers:
	table_width 2
	dw StaryuPlainAnimation
	dw StaryuRBAnimation
	assert_table_length NUM_STARYU_FORMS

StarmieAnimationPointers:
	table_width 2
	dw StarmiePlainAnimation
	dw StarmieRBAnimation
	assert_table_length NUM_STARMIE_FORMS

AerodactylAnimationPointers:
	table_width 2
	dw AerodactylPlainAnimation
	dw AerodactylRBAnimation
	assert_table_length NUM_AERODACTYL_FORMS

RhyhornAnimationPointers:
	table_width 2
	dw RhyhornPlainAnimation
	dw RhyhornRBAnimation
	assert_table_length NUM_RHYHORN_FORMS

RhydonAnimationPointers:
	table_width 2
	dw RhydonPlainAnimation
	dw RhydonRBAnimation
	assert_table_length NUM_RHYDON_FORMS

KangaskhanAnimationPointers:
	table_width 2
	dw KangaskhanPlainAnimation
	dw KangaskhanRBAnimation
	assert_table_length NUM_KANGASKHAN_FORMS

VenonatAnimationPointers:
	table_width 2
	dw VenonatPlainAnimation
	dw VenonatRBAnimation
	assert_table_length NUM_VENONAT_FORMS

VenomothAnimationPointers:
	table_width 2
	dw VenomothPlainAnimation
	dw VenomothRBAnimation
	assert_table_length NUM_VENOMOTH_FORMS

LaprasAnimationPointers:
	table_width 2
	dw LaprasPlainAnimation
	dw LaprasRBAnimation
	assert_table_length NUM_LAPRAS_FORMS

FarfetchDAnimationPointers:
	table_width 2
	dw FarfetchDPlainAnimation
	dw FarfetchDRBAnimation
	assert_table_length NUM_FARFETCH_D_FORMS

CuboneAnimationPointers:
	table_width 2
	dw CubonePlainAnimation
	dw CuboneRBAnimation
	assert_table_length NUM_CUBONE_FORMS

MarowakAnimationPointers:
	table_width 2
	dw MarowakPlainAnimation
	dw MarowakRBAnimation
	assert_table_length NUM_MAROWAK_FORMS

ExeggcuteAnimationPointers:
	table_width 2
	dw ExeggcutePlainAnimation
	dw ExeggcuteRBAnimation
	assert_table_length NUM_EXEGGCUTE_FORMS

ExeggutorAnimationPointers:
	table_width 2
	dw ExeggutorPlainAnimation
	dw ExeggutorRBAnimation
	assert_table_length NUM_EXEGGUTOR_FORMS

DratiniAnimationPointers:
	table_width 2
	dw DratiniPlainAnimation
	dw DratiniRBAnimation
	assert_table_length NUM_DRATINI_FORMS

DragonairAnimationPointers:
	table_width 2
	dw DragonairPlainAnimation
	dw DragonairRBAnimation
	assert_table_length NUM_DRAGONAIR_FORMS

DragoniteAnimationPointers:
	table_width 2
	dw DragonitePlainAnimation
	dw DragoniteRBAnimation
	assert_table_length NUM_DRAGONITE_FORMS

IgglybuffAnimationIdlePointers:
	table_width 2
	dw IgglybuffPlainAnimationIdle
	dw IgglybuffBetaAnimationIdle
	assert_table_length NUM_IGGLYBUFF_FORMS

JigglypuffAnimationIdlePointers:
	table_width 2
	dw JigglypuffPlainAnimationIdle
	dw JigglypuffRBAnimationIdle
	assert_table_length NUM_JIGGLYPUFF_FORMS

WigglytuffAnimationIdlePointers:
	table_width 2
	dw WigglytuffPlainAnimationIdle
	dw WigglytuffRBAnimationIdle
	assert_table_length NUM_WIGGLYTUFF_FORMS

NidoranMAnimationIdlePointers:
	table_width 2
	dw NidoranMPlainAnimationIdle
	dw NidoranMRBAnimationIdle
	assert_table_length NUM_NIDORAN_M_FORMS

NidorinoAnimationIdlePointers:
	table_width 2
	dw NidorinoPlainAnimationIdle
	dw NidorinoRBAnimationIdle
	assert_table_length NUM_NIDORINO_FORMS

NidokingAnimationIdlePointers:
	table_width 2
	dw NidokingPlainAnimationIdle
	dw NidokingRBAnimationIdle
	assert_table_length NUM_NIDOKING_FORMS

NidoranFAnimationIdlePointers:
	table_width 2
	dw NidoranFPlainAnimationIdle
	dw NidoranFRBAnimationIdle
	assert_table_length NUM_NIDORAN_F_FORMS

NidorinaAnimationIdlePointers:
	table_width 2
	dw NidorinaPlainAnimationIdle
	dw NidorinaRBAnimationIdle
	assert_table_length NUM_NIDORINA_FORMS

NidoqueenAnimationIdlePointers:
	table_width 2
	dw NidoqueenPlainAnimationIdle
	dw NidoqueenRBAnimationIdle
	assert_table_length NUM_NIDOQUEEN_FORMS

ZubatAnimationIdlePointers:
	table_width 2
	dw ZubatPlainAnimationIdle
	dw ZubatPlainAnimationIdle ; looks plain
	dw ZubatRBAnimationIdle
	assert_table_length NUM_ZUBAT_FORMS

GeodudeAnimationIdlePointers:
	table_width 2
	dw GeodudePlainAnimationIdle
	dw GeodudeRBAnimationIdle
	assert_table_length NUM_GEODUDE_FORMS

GravelerAnimationIdlePointers:
	table_width 2
	dw GravelerPlainAnimationIdle
	dw GravelerRBAnimationIdle
	assert_table_length NUM_GRAVELER_FORMS

GolemAnimationIdlePointers:
	table_width 2
	dw GolemPlainAnimationIdle
	dw GolemRBAnimationIdle
	assert_table_length NUM_GOLEM_FORMS

ShellderAnimationIdlePointers:
	table_width 2
	dw ShellderPlainAnimationIdle
	dw ShellderRBAnimationIdle
	assert_table_length NUM_SHELLDER_FORMS

CloysterAnimationIdlePointers:
	table_width 2
	dw CloysterPlainAnimationIdle
	dw CloysterRBAnimationIdle
	assert_table_length NUM_CLOYSTER_FORMS

GastlyAnimationIdlePointers:
	table_width 2
	dw GastlyPlainAnimationIdle
	dw GastlyRBAnimationIdle
	assert_table_length NUM_GASTLY_FORMS

HaunterAnimationIdlePointers:
	table_width 2
	dw HaunterPlainAnimationIdle
	dw HaunterRBAnimationIdle
	assert_table_length NUM_HAUNTER_FORMS

GengarAnimationIdlePointers:
	table_width 2
	dw GengarPlainAnimationIdle
	dw GengarRBAnimationIdle
	assert_table_length NUM_GENGAR_FORMS

KoffingAnimationIdlePointers:
	table_width 2
	dw KoffingPlainAnimationIdle
	dw KoffingPlainAnimationIdle ; looks plain
	dw KoffingRBAnimationIdle
	assert_table_length NUM_KOFFING_FORMS

HorseaAnimationIdlePointers:
	table_width 2
	dw HorseaPlainAnimationIdle
	dw HorseaRBAnimationIdle
	assert_table_length NUM_HORSEA_FORMS

SeadraAnimationIdlePointers:
	table_width 2
	dw SeadraPlainAnimationIdle
	dw SeadraRBAnimationIdle
	assert_table_length NUM_SEADRA_FORMS

KingdraAnimationIdlePointers:
	table_width 2
	dw KingdraPlainAnimationIdle
	dw KingdraBetaAnimationIdle
	assert_table_length NUM_KINGDRA_FORMS

PsyduckAnimationIdlePointers:
	table_width 2
	dw PsyduckPlainAnimationIdle
	dw PsyduckRBAnimationIdle
	assert_table_length NUM_PSYDUCK_FORMS

GolduckAnimationIdlePointers:
	table_width 2
	dw GolduckPlainAnimationIdle
	dw GolduckRBAnimationIdle
	assert_table_length NUM_GOLDUCK_FORMS

GyaradosAnimationIdlePointers:
	table_width 2
	dw GyaradosPlainAnimationIdle
	dw GyaradosPlainAnimationIdle ; looks plain
	dw GyaradosPlainAnimationIdle ; looks plain
	dw GyaradosRBAnimationIdle
	assert_table_length NUM_GYARADOS_FORMS

StaryuAnimationIdlePointers:
	table_width 2
	dw StaryuPlainAnimationIdle
	dw StaryuRBAnimationIdle
	assert_table_length NUM_STARYU_FORMS

StarmieAnimationIdlePointers:
	table_width 2
	dw StarmiePlainAnimationIdle
	dw StarmieRBAnimationIdle
	assert_table_length NUM_STARMIE_FORMS

AerodactylAnimationIdlePointers:
	table_width 2
	dw AerodactylPlainAnimationIdle
	dw AerodactylRBAnimationIdle
	assert_table_length NUM_AERODACTYL_FORMS

RhyhornAnimationIdlePointers:
	table_width 2
	dw RhyhornPlainAnimationIdle
	dw RhyhornRBAnimationIdle
	assert_table_length NUM_RHYHORN_FORMS

RhydonAnimationIdlePointers:
	table_width 2
	dw RhydonPlainAnimationIdle
	dw RhydonRBAnimationIdle
	assert_table_length NUM_RHYDON_FORMS

KangaskhanAnimationIdlePointers:
	table_width 2
	dw KangaskhanPlainAnimationIdle
	dw KangaskhanRBAnimationIdle
	assert_table_length NUM_KANGASKHAN_FORMS

VenonatAnimationIdlePointers:
	table_width 2
	dw VenonatPlainAnimationIdle
	dw VenonatRBAnimationIdle
	assert_table_length NUM_VENONAT_FORMS

VenomothAnimationIdlePointers:
	table_width 2
	dw VenomothPlainAnimationIdle
	dw VenomothRBAnimationIdle
	assert_table_length NUM_VENOMOTH_FORMS

LaprasAnimationIdlePointers:
	table_width 2
	dw LaprasPlainAnimationIdle
	dw LaprasRBAnimationIdle
	assert_table_length NUM_LAPRAS_FORMS

FarfetchDAnimationIdlePointers:
	table_width 2
	dw FarfetchDPlainAnimationIdle
	dw FarfetchDRBAnimationIdle
	assert_table_length NUM_FARFETCH_D_FORMS

CuboneAnimationIdlePointers:
	table_width 2
	dw CubonePlainAnimationIdle
	dw CuboneRBAnimationIdle
	assert_table_length NUM_CUBONE_FORMS

MarowakAnimationIdlePointers:
	table_width 2
	dw MarowakPlainAnimationIdle
	dw MarowakRBAnimationIdle
	assert_table_length NUM_MAROWAK_FORMS

ExeggcuteAnimationIdlePointers:
	table_width 2
	dw ExeggcutePlainAnimationIdle
	dw ExeggcuteRBAnimationIdle
	assert_table_length NUM_EXEGGCUTE_FORMS

ExeggutorAnimationIdlePointers:
	table_width 2
	dw ExeggutorPlainAnimationIdle
	dw ExeggutorRBAnimationIdle
	assert_table_length NUM_EXEGGUTOR_FORMS

DratiniAnimationIdlePointers:
	table_width 2
	dw DratiniPlainAnimationIdle
	dw DratiniRBAnimationIdle
	assert_table_length NUM_DRATINI_FORMS

DragonairAnimationIdlePointers:
	table_width 2
	dw DragonairPlainAnimationIdle
	dw DragonairRBAnimationIdle
	assert_table_length NUM_DRAGONAIR_FORMS

DragoniteAnimationIdlePointers:
	table_width 2
	dw DragonitePlainAnimationIdle
	dw DragoniteRBAnimationIdle
	assert_table_length NUM_DRAGONITE_FORMS

PichuAnimationPointers:
	table_width 2
	dw PichuPlainAnimation
	dw PichuPlainAnimation ; looks plain
	dw PichuPlainAnimation ; looks plain
	dw PichuBetaAnimation
	assert_table_length NUM_PICHU_FORMS

RaichuAnimationPointers:
	table_width 2
	dw RaichuPlainAnimation
	dw RaichuPlainAnimation ; looks plain
	dw RaichuPlainAnimation ; looks plain
	dw RaichuRBAnimation
	assert_table_length NUM_RAICHU_FORMS

TeddiursaAnimationPointers:
	table_width 2
	dw TeddiursaPlainAnimation
	dw TeddiursaCircusAnimation
	assert_table_length NUM_TEDDIURSA_FORMS

UrsaringAnimationPointers:
	table_width 2
	dw UrsaringPlainAnimation
	dw UrsaringCircusAnimation
	assert_table_length NUM_URSARING_FORMS

PichuAnimationIdlePointers:
	table_width 2
	dw PichuPlainAnimationIdle
	dw PichuPlainAnimationIdle ; looks plain
	dw PichuPlainAnimationIdle ; looks plain
	dw PichuBetaAnimationIdle
	assert_table_length NUM_PICHU_FORMS

RaichuAnimationIdlePointers:
	table_width 2
	dw RaichuPlainAnimationIdle
	dw RaichuPlainAnimationIdle ; looks plain
	dw RaichuPlainAnimationIdle ; looks plain
	dw RaichuRBAnimationIdle
	assert_table_length NUM_RAICHU_FORMS

TeddiursaAnimationIdlePointers:
	table_width 2
	dw TeddiursaPlainAnimationIdle
	dw TeddiursaCircusAnimationIdle
	assert_table_length NUM_TEDDIURSA_FORMS

UrsaringAnimationIdlePointers:
	table_width 2
	dw UrsaringPlainAnimationIdle
	dw UrsaringCircusAnimationIdle
	assert_table_length NUM_URSARING_FORMS

SuicuneAnimationPointers:
	table_width 2
	dw SuicunePlainAnimation
	dw SuicuneDittoAnimation
	assert_table_length NUM_SUICUNE_FORMS

TogepiAnimationPointers:
	table_width 2
	dw TogepiPlainAnimation
	dw TogepiElekidAnimation
	assert_table_length NUM_TOGEPI_FORMS

TogeticAnimationPointers:
	table_width 2
	dw TogeticPlainAnimation
	dw TogeticElekidAnimation
	assert_table_length NUM_TOGETIC_FORMS

SuicuneAnimationIdlePointers:
	table_width 2
	dw SuicunePlainAnimationIdle
	dw SuicuneDittoAnimationIdle
	assert_table_length NUM_SUICUNE_FORMS

TogepiAnimationIdlePointers:
	table_width 2
	dw TogepiPlainAnimationIdle
	dw TogepiElekidAnimationIdle
	assert_table_length NUM_TOGEPI_FORMS

TogeticAnimationIdlePointers:
	table_width 2
	dw TogeticPlainAnimationIdle
	dw TogeticElekidAnimationIdle
	assert_table_length NUM_TOGETIC_FORMS

CleffaAnimationPointers:
	table_width 2
	dw CleffaPlainAnimation
	dw CleffaBetaAnimation
	assert_table_length NUM_CLEFFA_FORMS

ClefairyAnimationPointers:
	table_width 2
	dw ClefairyPlainAnimation
	dw ClefairyRBAnimation
	assert_table_length NUM_CLEFAIRY_FORMS

ClefableAnimationPointers:
	table_width 2
	dw ClefablePlainAnimation
	dw ClefableRBAnimation
	assert_table_length NUM_CLEFABLE_FORMS

SmoochumAnimationPointers:
	table_width 2
	dw SmoochumPlainAnimation
	dw SmoochumBetaAnimation
	assert_table_length NUM_SMOOCHUM_FORMS

JynxAnimationPointers:
	table_width 2
	dw JynxPlainAnimation
	dw JynxRBAnimation
	assert_table_length NUM_JYNX_FORMS

MagbyAnimationPointers:
	table_width 2
	dw MagbyPlainAnimation
	dw MagbyBetaAnimation
	assert_table_length NUM_MAGBY_FORMS

MagmarAnimationPointers:
	table_width 2
	dw MagmarPlainAnimation
	dw MagmarRBAnimation
	assert_table_length NUM_MAGMAR_FORMS

ElekidAnimationPointers:
	table_width 2
	dw ElekidPlainAnimation
	dw ElekidBetaAnimation
	assert_table_length NUM_ELEKID_FORMS

ElectabuzzAnimationPointers:
	table_width 2
	dw ElectabuzzPlainAnimation
	dw ElectabuzzRBAnimation
	assert_table_length NUM_ELECTABUZZ_FORMS

TyrogueAnimationPointers:
	table_width 2
	dw TyroguePlainAnimation
	dw TyrogueBetaAnimation
	assert_table_length NUM_TYROGUE_FORMS

HitmonleeAnimationPointers:
	table_width 2
	dw HitmonleePlainAnimation
	dw HitmonleeRBAnimation
	assert_table_length NUM_HITMONLEE_FORMS

HitmonchanAnimationPointers:
	table_width 2
	dw HitmonchanPlainAnimation
	dw HitmonchanRBAnimation
	assert_table_length NUM_HITMONCHAN_FORMS

HitmontopAnimationPointers:
	table_width 2
	dw HitmontopPlainAnimation
	dw HitmontopBetaAnimation
	assert_table_length NUM_HITMONTOP_FORMS

CleffaAnimationIdlePointers:
	table_width 2
	dw CleffaPlainAnimationIdle
	dw CleffaBetaAnimationIdle
	assert_table_length NUM_CLEFFA_FORMS

ClefairyAnimationIdlePointers:
	table_width 2
	dw ClefairyPlainAnimationIdle
	dw ClefairyRBAnimationIdle
	assert_table_length NUM_CLEFAIRY_FORMS

ClefableAnimationIdlePointers:
	table_width 2
	dw ClefablePlainAnimationIdle
	dw ClefableRBAnimationIdle
	assert_table_length NUM_CLEFABLE_FORMS

SmoochumAnimationIdlePointers:
	table_width 2
	dw SmoochumPlainAnimationIdle
	dw SmoochumBetaAnimationIdle
	assert_table_length NUM_SMOOCHUM_FORMS

JynxAnimationIdlePointers:
	table_width 2
	dw JynxPlainAnimationIdle
	dw JynxRBAnimationIdle
	assert_table_length NUM_JYNX_FORMS

MagbyAnimationIdlePointers:
	table_width 2
	dw MagbyPlainAnimationIdle
	dw MagbyBetaAnimationIdle
	assert_table_length NUM_MAGBY_FORMS

MagmarAnimationIdlePointers:
	table_width 2
	dw MagmarPlainAnimationIdle
	dw MagmarRBAnimationIdle
	assert_table_length NUM_MAGMAR_FORMS

ElekidAnimationIdlePointers:
	table_width 2
	dw ElekidPlainAnimationIdle
	dw ElekidBetaAnimationIdle
	assert_table_length NUM_ELEKID_FORMS

ElectabuzzAnimationIdlePointers:
	table_width 2
	dw ElectabuzzPlainAnimationIdle
	dw ElectabuzzRBAnimationIdle
	assert_table_length NUM_ELECTABUZZ_FORMS

TyrogueAnimationIdlePointers:
	table_width 2
	dw TyroguePlainAnimationIdle
	dw TyrogueBetaAnimationIdle
	assert_table_length NUM_TYROGUE_FORMS

HitmonleeAnimationIdlePointers:
	table_width 2
	dw HitmonleePlainAnimationIdle
	dw HitmonleeRBAnimationIdle
	assert_table_length NUM_HITMONLEE_FORMS

HitmonchanAnimationIdlePointers:
	table_width 2
	dw HitmonchanPlainAnimationIdle
	dw HitmonchanRBAnimationIdle
	assert_table_length NUM_HITMONCHAN_FORMS

HitmontopAnimationIdlePointers:
	table_width 2
	dw HitmontopPlainAnimationIdle
	dw HitmontopBetaAnimationIdle
	assert_table_length NUM_HITMONTOP_FORMS

BulbasaurAnimationPointers:
	table_width 2
	dw 0 ; the species' own
	dw BulbasaurRBAnimation
	assert_table_length NUM_BULBASAUR_FORMS

BulbasaurAnimationIdlePointers:
	table_width 2
	dw 0 ; the species' own
	dw BulbasaurRBAnimationIdle
	assert_table_length NUM_BULBASAUR_FORMS

IvysaurAnimationPointers:
	table_width 2
	dw 0 ; the species' own
	dw IvysaurRBAnimation
	assert_table_length NUM_IVYSAUR_FORMS

IvysaurAnimationIdlePointers:
	table_width 2
	dw 0 ; the species' own
	dw IvysaurRBAnimationIdle
	assert_table_length NUM_IVYSAUR_FORMS

VenusaurAnimationPointers:
	table_width 2
	dw 0 ; the species' own
	dw VenusaurRBAnimation
	assert_table_length NUM_VENUSAUR_FORMS

VenusaurAnimationIdlePointers:
	table_width 2
	dw 0 ; the species' own
	dw VenusaurRBAnimationIdle
	assert_table_length NUM_VENUSAUR_FORMS

CharmanderAnimationPointers:
	table_width 2
	dw 0 ; the species' own
	dw 0 ; the species' own
	dw CharmanderRBAnimation
	assert_table_length NUM_CHARMANDER_FORMS

CharmanderAnimationIdlePointers:
	table_width 2
	dw 0 ; the species' own
	dw 0 ; the species' own
	dw CharmanderRBAnimationIdle
	assert_table_length NUM_CHARMANDER_FORMS

SquirtleAnimationPointers:
	table_width 2
	dw 0 ; the species' own
	dw SquirtleRBAnimation
	assert_table_length NUM_SQUIRTLE_FORMS

SquirtleAnimationIdlePointers:
	table_width 2
	dw 0 ; the species' own
	dw SquirtleRBAnimationIdle
	assert_table_length NUM_SQUIRTLE_FORMS

WartortleAnimationPointers:
	table_width 2
	dw 0 ; the species' own
	dw WartortleRBAnimation
	assert_table_length NUM_WARTORTLE_FORMS

WartortleAnimationIdlePointers:
	table_width 2
	dw 0 ; the species' own
	dw WartortleRBAnimationIdle
	assert_table_length NUM_WARTORTLE_FORMS

BlastoiseAnimationPointers:
	table_width 2
	dw 0 ; the species' own
	dw BlastoiseRBAnimation
	assert_table_length NUM_BLASTOISE_FORMS

BlastoiseAnimationIdlePointers:
	table_width 2
	dw 0 ; the species' own
	dw BlastoiseRBAnimationIdle
	assert_table_length NUM_BLASTOISE_FORMS

CaterpieAnimationPointers:
	table_width 2
	dw 0 ; the species' own
	dw CaterpieRBAnimation
	assert_table_length NUM_CATERPIE_FORMS

CaterpieAnimationIdlePointers:
	table_width 2
	dw 0 ; the species' own
	dw CaterpieRBAnimationIdle
	assert_table_length NUM_CATERPIE_FORMS

MetapodAnimationPointers:
	table_width 2
	dw 0 ; the species' own
	dw MetapodRBAnimation
	assert_table_length NUM_METAPOD_FORMS

MetapodAnimationIdlePointers:
	table_width 2
	dw 0 ; the species' own
	dw MetapodRBAnimationIdle
	assert_table_length NUM_METAPOD_FORMS

ButterfreeAnimationPointers:
	table_width 2
	dw 0 ; the species' own
	dw ButterfreeRBAnimation
	assert_table_length NUM_BUTTERFREE_FORMS

ButterfreeAnimationIdlePointers:
	table_width 2
	dw 0 ; the species' own
	dw ButterfreeRBAnimationIdle
	assert_table_length NUM_BUTTERFREE_FORMS

WeedleAnimationPointers:
	table_width 2
	dw 0 ; the species' own
	dw WeedleRBAnimation
	assert_table_length NUM_WEEDLE_FORMS

WeedleAnimationIdlePointers:
	table_width 2
	dw 0 ; the species' own
	dw WeedleRBAnimationIdle
	assert_table_length NUM_WEEDLE_FORMS

KakunaAnimationPointers:
	table_width 2
	dw 0 ; the species' own
	dw KakunaRBAnimation
	assert_table_length NUM_KAKUNA_FORMS

KakunaAnimationIdlePointers:
	table_width 2
	dw 0 ; the species' own
	dw KakunaRBAnimationIdle
	assert_table_length NUM_KAKUNA_FORMS

BeedrillAnimationPointers:
	table_width 2
	dw 0 ; the species' own
	dw BeedrillRBAnimation
	assert_table_length NUM_BEEDRILL_FORMS

BeedrillAnimationIdlePointers:
	table_width 2
	dw 0 ; the species' own
	dw BeedrillRBAnimationIdle
	assert_table_length NUM_BEEDRILL_FORMS

PidgeyAnimationPointers:
	table_width 2
	dw 0 ; the species' own
	dw PidgeyRBAnimation
	assert_table_length NUM_PIDGEY_FORMS

PidgeyAnimationIdlePointers:
	table_width 2
	dw 0 ; the species' own
	dw PidgeyRBAnimationIdle
	assert_table_length NUM_PIDGEY_FORMS

PidgeottoAnimationPointers:
	table_width 2
	dw 0 ; the species' own
	dw PidgeottoRBAnimation
	assert_table_length NUM_PIDGEOTTO_FORMS

PidgeottoAnimationIdlePointers:
	table_width 2
	dw 0 ; the species' own
	dw PidgeottoRBAnimationIdle
	assert_table_length NUM_PIDGEOTTO_FORMS

PidgeotAnimationPointers:
	table_width 2
	dw 0 ; the species' own
	dw PidgeotRBAnimation
	assert_table_length NUM_PIDGEOT_FORMS

PidgeotAnimationIdlePointers:
	table_width 2
	dw 0 ; the species' own
	dw PidgeotRBAnimationIdle
	assert_table_length NUM_PIDGEOT_FORMS

RattataAnimationPointers:
	table_width 2
	dw 0 ; the species' own
	dw RattataRBAnimation
	assert_table_length NUM_RATTATA_FORMS

RattataAnimationIdlePointers:
	table_width 2
	dw 0 ; the species' own
	dw RattataRBAnimationIdle
	assert_table_length NUM_RATTATA_FORMS

RaticateAnimationPointers:
	table_width 2
	dw 0 ; the species' own
	dw RaticateRBAnimation
	assert_table_length NUM_RATICATE_FORMS

RaticateAnimationIdlePointers:
	table_width 2
	dw 0 ; the species' own
	dw RaticateRBAnimationIdle
	assert_table_length NUM_RATICATE_FORMS

SpearowAnimationPointers:
	table_width 2
	dw 0 ; the species' own
	dw SpearowRBAnimation
	assert_table_length NUM_SPEAROW_FORMS

SpearowAnimationIdlePointers:
	table_width 2
	dw 0 ; the species' own
	dw SpearowRBAnimationIdle
	assert_table_length NUM_SPEAROW_FORMS

FearowAnimationPointers:
	table_width 2
	dw 0 ; the species' own
	dw FearowRBAnimation
	assert_table_length NUM_FEAROW_FORMS

FearowAnimationIdlePointers:
	table_width 2
	dw 0 ; the species' own
	dw FearowRBAnimationIdle
	assert_table_length NUM_FEAROW_FORMS

EkansAnimationPointers:
	table_width 2
	dw 0 ; the species' own
	dw 0 ; the species' own
	dw EkansRBAnimation
	assert_table_length NUM_EKANS_FORMS

EkansAnimationIdlePointers:
	table_width 2
	dw 0 ; the species' own
	dw 0 ; the species' own
	dw EkansRBAnimationIdle
	assert_table_length NUM_EKANS_FORMS

SandshrewAnimationPointers:
	table_width 2
	dw 0 ; the species' own
	dw SandshrewRBAnimation
	assert_table_length NUM_SANDSHREW_FORMS

SandshrewAnimationIdlePointers:
	table_width 2
	dw 0 ; the species' own
	dw SandshrewRBAnimationIdle
	assert_table_length NUM_SANDSHREW_FORMS

SandslashAnimationPointers:
	table_width 2
	dw 0 ; the species' own
	dw SandslashRBAnimation
	assert_table_length NUM_SANDSLASH_FORMS

SandslashAnimationIdlePointers:
	table_width 2
	dw 0 ; the species' own
	dw SandslashRBAnimationIdle
	assert_table_length NUM_SANDSLASH_FORMS

VulpixAnimationPointers:
	table_width 2
	dw 0 ; the species' own
	dw VulpixRBAnimation
	assert_table_length NUM_VULPIX_FORMS

VulpixAnimationIdlePointers:
	table_width 2
	dw 0 ; the species' own
	dw VulpixRBAnimationIdle
	assert_table_length NUM_VULPIX_FORMS

NinetalesAnimationPointers:
	table_width 2
	dw 0 ; the species' own
	dw NinetalesRBAnimation
	assert_table_length NUM_NINETALES_FORMS

NinetalesAnimationIdlePointers:
	table_width 2
	dw 0 ; the species' own
	dw NinetalesRBAnimationIdle
	assert_table_length NUM_NINETALES_FORMS

OddishAnimationPointers:
	table_width 2
	dw 0 ; the species' own
	dw OddishRBAnimation
	assert_table_length NUM_ODDISH_FORMS

OddishAnimationIdlePointers:
	table_width 2
	dw 0 ; the species' own
	dw OddishRBAnimationIdle
	assert_table_length NUM_ODDISH_FORMS

GloomAnimationPointers:
	table_width 2
	dw 0 ; the species' own
	dw GloomRBAnimation
	assert_table_length NUM_GLOOM_FORMS

GloomAnimationIdlePointers:
	table_width 2
	dw 0 ; the species' own
	dw GloomRBAnimationIdle
	assert_table_length NUM_GLOOM_FORMS

VileplumeAnimationPointers:
	table_width 2
	dw 0 ; the species' own
	dw VileplumeRBAnimation
	assert_table_length NUM_VILEPLUME_FORMS

VileplumeAnimationIdlePointers:
	table_width 2
	dw 0 ; the species' own
	dw VileplumeRBAnimationIdle
	assert_table_length NUM_VILEPLUME_FORMS

ParasAnimationPointers:
	table_width 2
	dw 0 ; the species' own
	dw ParasRBAnimation
	assert_table_length NUM_PARAS_FORMS

ParasAnimationIdlePointers:
	table_width 2
	dw 0 ; the species' own
	dw ParasRBAnimationIdle
	assert_table_length NUM_PARAS_FORMS

ParasectAnimationPointers:
	table_width 2
	dw 0 ; the species' own
	dw ParasectRBAnimation
	assert_table_length NUM_PARASECT_FORMS

ParasectAnimationIdlePointers:
	table_width 2
	dw 0 ; the species' own
	dw ParasectRBAnimationIdle
	assert_table_length NUM_PARASECT_FORMS

DiglettAnimationPointers:
	table_width 2
	dw 0 ; the species' own
	dw DiglettRBAnimation
	assert_table_length NUM_DIGLETT_FORMS

DiglettAnimationIdlePointers:
	table_width 2
	dw 0 ; the species' own
	dw DiglettRBAnimationIdle
	assert_table_length NUM_DIGLETT_FORMS

DugtrioAnimationPointers:
	table_width 2
	dw 0 ; the species' own
	dw DugtrioRBAnimation
	assert_table_length NUM_DUGTRIO_FORMS

DugtrioAnimationIdlePointers:
	table_width 2
	dw 0 ; the species' own
	dw DugtrioRBAnimationIdle
	assert_table_length NUM_DUGTRIO_FORMS

MeowthAnimationPointers:
	table_width 2
	dw 0 ; the species' own
	dw MeowthRBAnimation
	assert_table_length NUM_MEOWTH_FORMS

MeowthAnimationIdlePointers:
	table_width 2
	dw 0 ; the species' own
	dw MeowthRBAnimationIdle
	assert_table_length NUM_MEOWTH_FORMS

PersianAnimationPointers:
	table_width 2
	dw 0 ; the species' own
	dw PersianRBAnimation
	assert_table_length NUM_PERSIAN_FORMS

PersianAnimationIdlePointers:
	table_width 2
	dw 0 ; the species' own
	dw PersianRBAnimationIdle
	assert_table_length NUM_PERSIAN_FORMS

MankeyAnimationPointers:
	table_width 2
	dw 0 ; the species' own
	dw MankeyRBAnimation
	assert_table_length NUM_MANKEY_FORMS

MankeyAnimationIdlePointers:
	table_width 2
	dw 0 ; the species' own
	dw MankeyRBAnimationIdle
	assert_table_length NUM_MANKEY_FORMS

PrimeapeAnimationPointers:
	table_width 2
	dw 0 ; the species' own
	dw PrimeapeRBAnimation
	assert_table_length NUM_PRIMEAPE_FORMS

PrimeapeAnimationIdlePointers:
	table_width 2
	dw 0 ; the species' own
	dw PrimeapeRBAnimationIdle
	assert_table_length NUM_PRIMEAPE_FORMS

GrowlitheAnimationPointers:
	table_width 2
	dw 0 ; the species' own
	dw GrowlitheRBAnimation
	assert_table_length NUM_GROWLITHE_FORMS

GrowlitheAnimationIdlePointers:
	table_width 2
	dw 0 ; the species' own
	dw GrowlitheRBAnimationIdle
	assert_table_length NUM_GROWLITHE_FORMS

ArcanineAnimationPointers:
	table_width 2
	dw 0 ; the species' own
	dw ArcanineRBAnimation
	assert_table_length NUM_ARCANINE_FORMS

ArcanineAnimationIdlePointers:
	table_width 2
	dw 0 ; the species' own
	dw ArcanineRBAnimationIdle
	assert_table_length NUM_ARCANINE_FORMS

PoliwagAnimationPointers:
	table_width 2
	dw 0 ; the species' own
	dw PoliwagRBAnimation
	assert_table_length NUM_POLIWAG_FORMS

PoliwagAnimationIdlePointers:
	table_width 2
	dw 0 ; the species' own
	dw PoliwagRBAnimationIdle
	assert_table_length NUM_POLIWAG_FORMS

PoliwhirlAnimationPointers:
	table_width 2
	dw 0 ; the species' own
	dw PoliwhirlRBAnimation
	assert_table_length NUM_POLIWHIRL_FORMS

PoliwhirlAnimationIdlePointers:
	table_width 2
	dw 0 ; the species' own
	dw PoliwhirlRBAnimationIdle
	assert_table_length NUM_POLIWHIRL_FORMS

PoliwrathAnimationPointers:
	table_width 2
	dw 0 ; the species' own
	dw PoliwrathRBAnimation
	assert_table_length NUM_POLIWRATH_FORMS

PoliwrathAnimationIdlePointers:
	table_width 2
	dw 0 ; the species' own
	dw PoliwrathRBAnimationIdle
	assert_table_length NUM_POLIWRATH_FORMS

AbraAnimationPointers:
	table_width 2
	dw 0 ; the species' own
	dw AbraRBAnimation
	assert_table_length NUM_ABRA_FORMS

AbraAnimationIdlePointers:
	table_width 2
	dw 0 ; the species' own
	dw AbraRBAnimationIdle
	assert_table_length NUM_ABRA_FORMS

KadabraAnimationPointers:
	table_width 2
	dw 0 ; the species' own
	dw KadabraRBAnimation
	assert_table_length NUM_KADABRA_FORMS

KadabraAnimationIdlePointers:
	table_width 2
	dw 0 ; the species' own
	dw KadabraRBAnimationIdle
	assert_table_length NUM_KADABRA_FORMS

AlakazamAnimationPointers:
	table_width 2
	dw 0 ; the species' own
	dw AlakazamRBAnimation
	assert_table_length NUM_ALAKAZAM_FORMS

AlakazamAnimationIdlePointers:
	table_width 2
	dw 0 ; the species' own
	dw AlakazamRBAnimationIdle
	assert_table_length NUM_ALAKAZAM_FORMS

BellsproutAnimationPointers:
	table_width 2
	dw 0 ; the species' own
	dw BellsproutRBAnimation
	assert_table_length NUM_BELLSPROUT_FORMS

BellsproutAnimationIdlePointers:
	table_width 2
	dw 0 ; the species' own
	dw BellsproutRBAnimationIdle
	assert_table_length NUM_BELLSPROUT_FORMS

WeepinbellAnimationPointers:
	table_width 2
	dw 0 ; the species' own
	dw WeepinbellRBAnimation
	assert_table_length NUM_WEEPINBELL_FORMS

WeepinbellAnimationIdlePointers:
	table_width 2
	dw 0 ; the species' own
	dw WeepinbellRBAnimationIdle
	assert_table_length NUM_WEEPINBELL_FORMS

VictreebelAnimationPointers:
	table_width 2
	dw 0 ; the species' own
	dw VictreebelRBAnimation
	assert_table_length NUM_VICTREEBEL_FORMS

VictreebelAnimationIdlePointers:
	table_width 2
	dw 0 ; the species' own
	dw VictreebelRBAnimationIdle
	assert_table_length NUM_VICTREEBEL_FORMS

PonytaAnimationPointers:
	table_width 2
	dw 0 ; the species' own
	dw PonytaRBAnimation
	assert_table_length NUM_PONYTA_FORMS

PonytaAnimationIdlePointers:
	table_width 2
	dw 0 ; the species' own
	dw PonytaRBAnimationIdle
	assert_table_length NUM_PONYTA_FORMS

RapidashAnimationPointers:
	table_width 2
	dw 0 ; the species' own
	dw RapidashRBAnimation
	assert_table_length NUM_RAPIDASH_FORMS

RapidashAnimationIdlePointers:
	table_width 2
	dw 0 ; the species' own
	dw RapidashRBAnimationIdle
	assert_table_length NUM_RAPIDASH_FORMS

SlowpokeAnimationPointers:
	table_width 2
	dw 0 ; the species' own
	dw SlowpokeRBAnimation
	assert_table_length NUM_SLOWPOKE_FORMS

SlowpokeAnimationIdlePointers:
	table_width 2
	dw 0 ; the species' own
	dw SlowpokeRBAnimationIdle
	assert_table_length NUM_SLOWPOKE_FORMS

SlowbroAnimationPointers:
	table_width 2
	dw 0 ; the species' own
	dw SlowbroRBAnimation
	assert_table_length NUM_SLOWBRO_FORMS

SlowbroAnimationIdlePointers:
	table_width 2
	dw 0 ; the species' own
	dw SlowbroRBAnimationIdle
	assert_table_length NUM_SLOWBRO_FORMS

MagnemiteAnimationPointers:
	table_width 2
	dw 0 ; the species' own
	dw MagnemiteRBAnimation
	assert_table_length NUM_MAGNEMITE_FORMS

MagnemiteAnimationIdlePointers:
	table_width 2
	dw 0 ; the species' own
	dw MagnemiteRBAnimationIdle
	assert_table_length NUM_MAGNEMITE_FORMS

MagnetonAnimationPointers:
	table_width 2
	dw 0 ; the species' own
	dw MagnetonRBAnimation
	assert_table_length NUM_MAGNETON_FORMS

MagnetonAnimationIdlePointers:
	table_width 2
	dw 0 ; the species' own
	dw MagnetonRBAnimationIdle
	assert_table_length NUM_MAGNETON_FORMS

DoduoAnimationPointers:
	table_width 2
	dw 0 ; the species' own
	dw DoduoRBAnimation
	assert_table_length NUM_DODUO_FORMS

DoduoAnimationIdlePointers:
	table_width 2
	dw 0 ; the species' own
	dw DoduoRBAnimationIdle
	assert_table_length NUM_DODUO_FORMS

DodrioAnimationPointers:
	table_width 2
	dw 0 ; the species' own
	dw DodrioRBAnimation
	assert_table_length NUM_DODRIO_FORMS

DodrioAnimationIdlePointers:
	table_width 2
	dw 0 ; the species' own
	dw DodrioRBAnimationIdle
	assert_table_length NUM_DODRIO_FORMS

SeelAnimationPointers:
	table_width 2
	dw 0 ; the species' own
	dw SeelRBAnimation
	assert_table_length NUM_SEEL_FORMS

SeelAnimationIdlePointers:
	table_width 2
	dw 0 ; the species' own
	dw SeelRBAnimationIdle
	assert_table_length NUM_SEEL_FORMS

DewgongAnimationPointers:
	table_width 2
	dw 0 ; the species' own
	dw DewgongRBAnimation
	assert_table_length NUM_DEWGONG_FORMS

DewgongAnimationIdlePointers:
	table_width 2
	dw 0 ; the species' own
	dw DewgongRBAnimationIdle
	assert_table_length NUM_DEWGONG_FORMS

GrimerAnimationPointers:
	table_width 2
	dw 0 ; the species' own
	dw GrimerRBAnimation
	assert_table_length NUM_GRIMER_FORMS

GrimerAnimationIdlePointers:
	table_width 2
	dw 0 ; the species' own
	dw GrimerRBAnimationIdle
	assert_table_length NUM_GRIMER_FORMS

MukAnimationPointers:
	table_width 2
	dw 0 ; the species' own
	dw MukRBAnimation
	assert_table_length NUM_MUK_FORMS

MukAnimationIdlePointers:
	table_width 2
	dw 0 ; the species' own
	dw MukRBAnimationIdle
	assert_table_length NUM_MUK_FORMS

OnixAnimationPointers:
	table_width 2
	dw 0 ; the species' own
	dw OnixRBAnimation
	assert_table_length NUM_ONIX_FORMS

OnixAnimationIdlePointers:
	table_width 2
	dw 0 ; the species' own
	dw OnixRBAnimationIdle
	assert_table_length NUM_ONIX_FORMS

DrowzeeAnimationPointers:
	table_width 2
	dw 0 ; the species' own
	dw DrowzeeRBAnimation
	assert_table_length NUM_DROWZEE_FORMS

DrowzeeAnimationIdlePointers:
	table_width 2
	dw 0 ; the species' own
	dw DrowzeeRBAnimationIdle
	assert_table_length NUM_DROWZEE_FORMS

HypnoAnimationPointers:
	table_width 2
	dw 0 ; the species' own
	dw HypnoRBAnimation
	assert_table_length NUM_HYPNO_FORMS

HypnoAnimationIdlePointers:
	table_width 2
	dw 0 ; the species' own
	dw HypnoRBAnimationIdle
	assert_table_length NUM_HYPNO_FORMS

KrabbyAnimationPointers:
	table_width 2
	dw 0 ; the species' own
	dw KrabbyRBAnimation
	assert_table_length NUM_KRABBY_FORMS

KrabbyAnimationIdlePointers:
	table_width 2
	dw 0 ; the species' own
	dw KrabbyRBAnimationIdle
	assert_table_length NUM_KRABBY_FORMS

KinglerAnimationPointers:
	table_width 2
	dw 0 ; the species' own
	dw KinglerRBAnimation
	assert_table_length NUM_KINGLER_FORMS

KinglerAnimationIdlePointers:
	table_width 2
	dw 0 ; the species' own
	dw KinglerRBAnimationIdle
	assert_table_length NUM_KINGLER_FORMS

VoltorbAnimationPointers:
	table_width 2
	dw 0 ; the species' own
	dw 0 ; the species' own
	dw VoltorbRBAnimation
	assert_table_length NUM_VOLTORB_FORMS

VoltorbAnimationIdlePointers:
	table_width 2
	dw 0 ; the species' own
	dw 0 ; the species' own
	dw VoltorbRBAnimationIdle
	assert_table_length NUM_VOLTORB_FORMS

LickitungAnimationPointers:
	table_width 2
	dw 0 ; the species' own
	dw LickitungRBAnimation
	assert_table_length NUM_LICKITUNG_FORMS

LickitungAnimationIdlePointers:
	table_width 2
	dw 0 ; the species' own
	dw LickitungRBAnimationIdle
	assert_table_length NUM_LICKITUNG_FORMS

ChanseyAnimationPointers:
	table_width 2
	dw 0 ; the species' own
	dw ChanseyRBAnimation
	assert_table_length NUM_CHANSEY_FORMS

ChanseyAnimationIdlePointers:
	table_width 2
	dw 0 ; the species' own
	dw ChanseyRBAnimationIdle
	assert_table_length NUM_CHANSEY_FORMS

TangelaAnimationPointers:
	table_width 2
	dw 0 ; the species' own
	dw TangelaRBAnimation
	assert_table_length NUM_TANGELA_FORMS

TangelaAnimationIdlePointers:
	table_width 2
	dw 0 ; the species' own
	dw TangelaRBAnimationIdle
	assert_table_length NUM_TANGELA_FORMS

GoldeenAnimationPointers:
	table_width 2
	dw 0 ; the species' own
	dw GoldeenRBAnimation
	assert_table_length NUM_GOLDEEN_FORMS

GoldeenAnimationIdlePointers:
	table_width 2
	dw 0 ; the species' own
	dw GoldeenRBAnimationIdle
	assert_table_length NUM_GOLDEEN_FORMS

SeakingAnimationPointers:
	table_width 2
	dw 0 ; the species' own
	dw SeakingRBAnimation
	assert_table_length NUM_SEAKING_FORMS

SeakingAnimationIdlePointers:
	table_width 2
	dw 0 ; the species' own
	dw SeakingRBAnimationIdle
	assert_table_length NUM_SEAKING_FORMS

MrMimeAnimationPointers:
	table_width 2
	dw 0 ; the species' own
	dw MrMimeRBAnimation
	assert_table_length NUM_MR__MIME_FORMS

MrMimeAnimationIdlePointers:
	table_width 2
	dw 0 ; the species' own
	dw MrMimeRBAnimationIdle
	assert_table_length NUM_MR__MIME_FORMS

ScytherAnimationPointers:
	table_width 2
	dw 0 ; the species' own
	dw 0 ; the species' own
	dw 0 ; the species' own
	dw ScytherRBAnimation
	assert_table_length NUM_SCYTHER_FORMS

ScytherAnimationIdlePointers:
	table_width 2
	dw 0 ; the species' own
	dw 0 ; the species' own
	dw 0 ; the species' own
	dw ScytherRBAnimationIdle
	assert_table_length NUM_SCYTHER_FORMS

PinsirAnimationPointers:
	table_width 2
	dw 0 ; the species' own
	dw 0 ; the species' own
	dw 0 ; the species' own
	dw PinsirRBAnimation
	assert_table_length NUM_PINSIR_FORMS

PinsirAnimationIdlePointers:
	table_width 2
	dw 0 ; the species' own
	dw 0 ; the species' own
	dw 0 ; the species' own
	dw PinsirRBAnimationIdle
	assert_table_length NUM_PINSIR_FORMS

TaurosAnimationPointers:
	table_width 2
	dw 0 ; the species' own
	dw TaurosRBAnimation
	assert_table_length NUM_TAUROS_FORMS

TaurosAnimationIdlePointers:
	table_width 2
	dw 0 ; the species' own
	dw TaurosRBAnimationIdle
	assert_table_length NUM_TAUROS_FORMS

DittoAnimationPointers:
	table_width 2
	dw 0 ; the species' own
	dw DittoRBAnimation
	assert_table_length NUM_DITTO_FORMS

DittoAnimationIdlePointers:
	table_width 2
	dw 0 ; the species' own
	dw DittoRBAnimationIdle
	assert_table_length NUM_DITTO_FORMS

EeveeAnimationPointers:
	table_width 2
	dw 0 ; the species' own
	dw EeveeRBAnimation
	assert_table_length NUM_EEVEE_FORMS

EeveeAnimationIdlePointers:
	table_width 2
	dw 0 ; the species' own
	dw EeveeRBAnimationIdle
	assert_table_length NUM_EEVEE_FORMS

VaporeonAnimationPointers:
	table_width 2
	dw 0 ; the species' own
	dw VaporeonRBAnimation
	assert_table_length NUM_VAPOREON_FORMS

VaporeonAnimationIdlePointers:
	table_width 2
	dw 0 ; the species' own
	dw VaporeonRBAnimationIdle
	assert_table_length NUM_VAPOREON_FORMS

JolteonAnimationPointers:
	table_width 2
	dw 0 ; the species' own
	dw JolteonRBAnimation
	assert_table_length NUM_JOLTEON_FORMS

JolteonAnimationIdlePointers:
	table_width 2
	dw 0 ; the species' own
	dw JolteonRBAnimationIdle
	assert_table_length NUM_JOLTEON_FORMS

FlareonAnimationPointers:
	table_width 2
	dw 0 ; the species' own
	dw FlareonRBAnimation
	assert_table_length NUM_FLAREON_FORMS

FlareonAnimationIdlePointers:
	table_width 2
	dw 0 ; the species' own
	dw FlareonRBAnimationIdle
	assert_table_length NUM_FLAREON_FORMS

PorygonAnimationPointers:
	table_width 2
	dw 0 ; the species' own
	dw PorygonRBAnimation
	assert_table_length NUM_PORYGON_FORMS

PorygonAnimationIdlePointers:
	table_width 2
	dw 0 ; the species' own
	dw PorygonRBAnimationIdle
	assert_table_length NUM_PORYGON_FORMS

OmanyteAnimationPointers:
	table_width 2
	dw 0 ; the species' own
	dw OmanyteRBAnimation
	assert_table_length NUM_OMANYTE_FORMS

OmanyteAnimationIdlePointers:
	table_width 2
	dw 0 ; the species' own
	dw OmanyteRBAnimationIdle
	assert_table_length NUM_OMANYTE_FORMS

OmastarAnimationPointers:
	table_width 2
	dw 0 ; the species' own
	dw OmastarRBAnimation
	assert_table_length NUM_OMASTAR_FORMS

OmastarAnimationIdlePointers:
	table_width 2
	dw 0 ; the species' own
	dw OmastarRBAnimationIdle
	assert_table_length NUM_OMASTAR_FORMS

KabutoAnimationPointers:
	table_width 2
	dw 0 ; the species' own
	dw KabutoRBAnimation
	assert_table_length NUM_KABUTO_FORMS

KabutoAnimationIdlePointers:
	table_width 2
	dw 0 ; the species' own
	dw KabutoRBAnimationIdle
	assert_table_length NUM_KABUTO_FORMS

KabutopsAnimationPointers:
	table_width 2
	dw 0 ; the species' own
	dw KabutopsRBAnimation
	assert_table_length NUM_KABUTOPS_FORMS

KabutopsAnimationIdlePointers:
	table_width 2
	dw 0 ; the species' own
	dw KabutopsRBAnimationIdle
	assert_table_length NUM_KABUTOPS_FORMS

ArticunoAnimationPointers:
	table_width 2
	dw 0 ; the species' own
	dw ArticunoRBAnimation
	assert_table_length NUM_ARTICUNO_FORMS

ArticunoAnimationIdlePointers:
	table_width 2
	dw 0 ; the species' own
	dw ArticunoRBAnimationIdle
	assert_table_length NUM_ARTICUNO_FORMS

ZapdosAnimationPointers:
	table_width 2
	dw 0 ; the species' own
	dw ZapdosRBAnimation
	assert_table_length NUM_ZAPDOS_FORMS

ZapdosAnimationIdlePointers:
	table_width 2
	dw 0 ; the species' own
	dw ZapdosRBAnimationIdle
	assert_table_length NUM_ZAPDOS_FORMS

MoltresAnimationPointers:
	table_width 2
	dw 0 ; the species' own
	dw MoltresRBAnimation
	assert_table_length NUM_MOLTRES_FORMS

MoltresAnimationIdlePointers:
	table_width 2
	dw 0 ; the species' own
	dw MoltresRBAnimationIdle
	assert_table_length NUM_MOLTRES_FORMS

MewtwoAnimationPointers:
	table_width 2
	dw 0 ; the species' own
	dw MewtwoRBAnimation
	assert_table_length NUM_MEWTWO_FORMS

MewtwoAnimationIdlePointers:
	table_width 2
	dw 0 ; the species' own
	dw MewtwoRBAnimationIdle
	assert_table_length NUM_MEWTWO_FORMS

MewAnimationPointers:
	table_width 2
	dw 0 ; the species' own
	dw MewRBAnimation
	assert_table_length NUM_MEW_FORMS

MewAnimationIdlePointers:
	table_width 2
	dw 0 ; the species' own
	dw MewRBAnimationIdle
	assert_table_length NUM_MEW_FORMS

BellossomAnimationPointers:
	table_width 2
	dw 0 ; the species' own
	dw BellossomBetaAnimation
	assert_table_length NUM_BELLOSSOM_FORMS

BellossomAnimationIdlePointers:
	table_width 2
	dw 0 ; the species' own
	dw BellossomBetaAnimationIdle
	assert_table_length NUM_BELLOSSOM_FORMS

PolitoedAnimationPointers:
	table_width 2
	dw 0 ; the species' own
	dw PolitoedBetaAnimation
	assert_table_length NUM_POLITOED_FORMS

PolitoedAnimationIdlePointers:
	table_width 2
	dw 0 ; the species' own
	dw PolitoedBetaAnimationIdle
	assert_table_length NUM_POLITOED_FORMS

SlowkingAnimationPointers:
	table_width 2
	dw 0 ; the species' own
	dw SlowkingBetaAnimation
	assert_table_length NUM_SLOWKING_FORMS

SlowkingAnimationIdlePointers:
	table_width 2
	dw 0 ; the species' own
	dw SlowkingBetaAnimationIdle
	assert_table_length NUM_SLOWKING_FORMS

SteelixAnimationPointers:
	table_width 2
	dw 0 ; the species' own
	dw SteelixBetaAnimation
	assert_table_length NUM_STEELIX_FORMS

SteelixAnimationIdlePointers:
	table_width 2
	dw 0 ; the species' own
	dw SteelixBetaAnimationIdle
	assert_table_length NUM_STEELIX_FORMS

ScizorAnimationPointers:
	table_width 2
	dw 0 ; the species' own
	dw 0 ; the species' own
	dw 0 ; the species' own
	dw ScizorBetaAnimation
	assert_table_length NUM_SCIZOR_FORMS

ScizorAnimationIdlePointers:
	table_width 2
	dw 0 ; the species' own
	dw 0 ; the species' own
	dw 0 ; the species' own
	dw ScizorBetaAnimationIdle
	assert_table_length NUM_SCIZOR_FORMS

BlisseyAnimationPointers:
	table_width 2
	dw 0 ; the species' own
	dw BlisseyBetaAnimation
	assert_table_length NUM_BLISSEY_FORMS

BlisseyAnimationIdlePointers:
	table_width 2
	dw 0 ; the species' own
	dw BlisseyBetaAnimationIdle
	assert_table_length NUM_BLISSEY_FORMS

EspeonAnimationPointers:
	table_width 2
	dw 0 ; the species' own
	dw EspeonBetaAnimation
	assert_table_length NUM_ESPEON_FORMS

EspeonAnimationIdlePointers:
	table_width 2
	dw 0 ; the species' own
	dw EspeonBetaAnimationIdle
	assert_table_length NUM_ESPEON_FORMS

UmbreonAnimationPointers:
	table_width 2
	dw 0 ; the species' own
	dw UmbreonBetaAnimation
	assert_table_length NUM_UMBREON_FORMS

UmbreonAnimationIdlePointers:
	table_width 2
	dw 0 ; the species' own
	dw UmbreonBetaAnimationIdle
	assert_table_length NUM_UMBREON_FORMS

Porygon2AnimationPointers:
	table_width 2
	dw 0 ; the species' own
	dw Porygon2BetaAnimation
	assert_table_length NUM_PORYGON2_FORMS

Porygon2AnimationIdlePointers:
	table_width 2
	dw 0 ; the species' own
	dw Porygon2BetaAnimationIdle
	assert_table_length NUM_PORYGON2_FORMS
