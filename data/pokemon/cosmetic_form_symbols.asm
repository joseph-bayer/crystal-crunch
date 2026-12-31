; Master table for Pokemon symbols (used in battle HUD and stats screen)
; Each entry corresponds to a Pokemon species (indexed by species ID)
; Entries for Pokemon with cosmetic forms point to their form-specific pointer tables
; Entries for Pokemon without cosmetic forms are null (0)
	dw 0					; EGG
	dw 0					; NULL
	dw 0					; NULL
	dw 0					; NULL
CosmeticFormSymbols::
	table_width 2
	dw BulbasaurFormSymbols		; BULBASAUR (01)
	dw IvysaurFormSymbols		; IVYSAUR (02)
	dw VenusaurFormSymbols		; VENUSAUR (03)
	dw CharmanderFormSymbols		; CHARMANDER (04)
	dw CharmeleonFormSymbols		; CHARMELEON (05)
	dw CharizardFormSymbols			; CHARIZARD (06)
	dw SquirtleFormSymbols		; SQUIRTLE (07)
	dw WartortleFormSymbols		; WARTORTLE (08)
	dw BlastoiseFormSymbols		; BLASTOISE (09)
	dw CaterpieFormSymbols		; CATERPIE (0a)
	dw MetapodFormSymbols		; METAPOD (0b)
	dw ButterfreeFormSymbols		; BUTTERFREE (0c)
	dw WeedleFormSymbols		; WEEDLE (0d)
	dw KakunaFormSymbols		; KAKUNA (0e)
	dw BeedrillFormSymbols		; BEEDRILL (0f)
	dw PidgeyFormSymbols		; PIDGEY (10)
	dw PidgeottoFormSymbols		; PIDGEOTTO (11)
	dw PidgeotFormSymbols		; PIDGEOT (12)
	dw RattataFormSymbols		; RATTATA (13)
	dw RaticateFormSymbols		; RATICATE (14)
	dw SpearowFormSymbols		; SPEAROW (15)
	dw FearowFormSymbols		; FEAROW (16)
	dw EkansFormSymbols		; EKANS (17)
	dw ArbokFormSymbols		; ARBOK (18)
	dw PikachuFormSymbols			; PIKACHU (19)
	dw RaichuFormSymbols			; RAICHU (1a)
	dw SandshrewFormSymbols		; SANDSHREW (1b)
	dw SandslashFormSymbols		; SANDSLASH (1c)
	dw NidoranFFormSymbols			; NIDORAN_F (1d)
	dw NidorinaFormSymbols			; NIDORINA (1e)
	dw NidoqueenFormSymbols			; NIDOQUEEN (1f)
	dw NidoranMFormSymbols			; NIDORAN_M (20)
	dw NidorinoFormSymbols			; NIDORINO (21)
	dw NidokingFormSymbols			; NIDOKING (22)
	dw ClefairyFormSymbols					; CLEFAIRY (23)
	dw ClefableFormSymbols					; CLEFABLE (24)
	dw VulpixFormSymbols		; VULPIX (25)
	dw NinetalesFormSymbols		; NINETALES (26)
	dw JigglypuffFormSymbols			; JIGGLYPUFF (27)
	dw WigglytuffFormSymbols			; WIGGLYTUFF (28)
	dw ZubatFormSymbols			; ZUBAT (29)
	dw GolbatFormSymbols			; GOLBAT (2a)
	dw OddishFormSymbols		; ODDISH (2b)
	dw GloomFormSymbols		; GLOOM (2c)
	dw VileplumeFormSymbols		; VILEPLUME (2d)
	dw ParasFormSymbols		; PARAS (2e)
	dw ParasectFormSymbols		; PARASECT (2f)
	dw VenonatFormSymbols		; VENONAT (30)
	dw VenomothFormSymbols		; VENOMOTH (31)
	dw DiglettFormSymbols		; DIGLETT (32)
	dw DugtrioFormSymbols		; DUGTRIO (33)
	dw MeowthFormSymbols		; MEOWTH (34)
	dw PersianFormSymbols		; PERSIAN (35)
	dw PsyduckFormSymbols			; PSYDUCK (36)
	dw GolduckFormSymbols			; GOLDUCK (37)
	dw MankeyFormSymbols		; MANKEY (38)
	dw PrimeapeFormSymbols		; PRIMEAPE (39)
	dw GrowlitheFormSymbols		; GROWLITHE (3a)
	dw ArcanineFormSymbols		; ARCANINE (3b)
	dw PoliwagFormSymbols		; POLIWAG (3c)
	dw PoliwhirlFormSymbols		; POLIWHIRL (3d)
	dw PoliwrathFormSymbols		; POLIWRATH (3e)
	dw AbraFormSymbols		; ABRA (3f)
	dw KadabraFormSymbols		; KADABRA (40)
	dw AlakazamFormSymbols		; ALAKAZAM (41)
	dw MachopFormSymbols			; MACHOP (42)
	dw MachokeFormSymbols			; MACHOKE (43)
	dw MachampFormSymbols			; MACHAMP (44)
	dw BellsproutFormSymbols		; BELLSPROUT (45)
	dw WeepinbellFormSymbols		; WEEPINBELL (46)
	dw VictreebelFormSymbols		; VICTREEBEL (47)
	dw TentacoolFormSymbols			; TENTACOOL (48)
	dw TentacruelFormSymbols			; TENTACRUEL (49)
	dw GeodudeFormSymbols			; GEODUDE (4a)
	dw GravelerFormSymbols			; GRAVELER (4b)
	dw GolemFormSymbols			; GOLEM (4c)
	dw PonytaFormSymbols		; PONYTA (4d)
	dw RapidashFormSymbols		; RAPIDASH (4e)
	dw SlowpokeFormSymbols		; SLOWPOKE (4f)
	dw SlowbroFormSymbols		; SLOWBRO (50)
	dw MagnemiteFormSymbols		; MAGNEMITE (51)
	dw MagnetonFormSymbols		; MAGNETON (52)
	dw FarfetchDFormSymbols	; FARFETCHD (53)
	dw DoduoFormSymbols		; DODUO (54)
	dw DodrioFormSymbols		; DODRIO (55)
	dw SeelFormSymbols		; SEEL (56)
	dw DewgongFormSymbols		; DEWGONG (57)
	dw GrimerFormSymbols		; GRIMER (58)
	dw MukFormSymbols		; MUK (59)
	dw ShellderFormSymbols			; SHELLDER (5a)
	dw CloysterFormSymbols			; CLOYSTER (5b)
	dw GastlyFormSymbols			; GASTLY (5c)
	dw HaunterFormSymbols			; HAUNTER (5d)
	dw GengarFormSymbols			; GENGAR (5e)
	dw OnixFormSymbols		; ONIX (5f)
	dw DrowzeeFormSymbols		; DROWZEE (60)
	dw HypnoFormSymbols		; HYPNO (61)
	dw KrabbyFormSymbols		; KRABBY (62)
	dw KinglerFormSymbols		; KINGLER (63)
	dw VoltorbFormSymbols		; VOLTORB (64)
	dw ElectrodeFormSymbols			; ELECTRODE (65)
	dw ExeggcuteFormSymbols	; EXEGGCUTE (66)
	dw ExeggutorFormSymbols	; EXEGGUTOR (67)
	dw CuboneFormSymbols		; CUBONE (68)
	dw MarowakFormSymbols		; MAROWAK (69)
	dw HitmonleeFormSymbols					; HITMONLEE (6a)
	dw HitmonchanFormSymbols					; HITMONCHAN (6b)
	dw LickitungFormSymbols		; LICKITUNG (6c)
	dw KoffingFormSymbols			; KOFFING (6d)
	dw WeezingFormSymbols			; WEEZING (6e)
	dw RhyhornFormSymbols		; RHYHORN (6f)
	dw RhydonFormSymbols		; RHYDON (70)
	dw ChanseyFormSymbols		; CHANSEY (71)
	dw TangelaFormSymbols		; TANGELA (72)
	dw KangaskhanFormSymbols	; KANGASKHAN (73)
	dw HorseaFormSymbols			; HORSEA (74)
	dw SeadraFormSymbols			; SEADRA (75)
	dw GoldeenFormSymbols		; GOLDEEN (76)
	dw SeakingFormSymbols		; SEAKING (77)
	dw StaryuFormSymbols			; STARYU (78)
	dw StarmieFormSymbols			; STARMIE (79)
	dw MrMimeFormSymbols		; MR__MIME (7a)
	dw ScytherFormSymbols		; SCYTHER (7b)
	dw JynxFormSymbols					; JYNX (7c)
	dw ElectabuzzFormSymbols					; ELECTABUZZ (7d)
	dw MagmarFormSymbols					; MAGMAR (7e)
	dw PinsirFormSymbols		; PINSIR (7f)
	dw TaurosFormSymbols		; TAUROS (80)
	dw MagikarpFormSymbols			; MAGIKARP (81)
	dw GyaradosFormSymbols			; GYARADOS (82)
	dw LaprasFormSymbols		; LAPRAS (83)
	dw DittoFormSymbols		; DITTO (84)
	dw EeveeFormSymbols		; EEVEE (85)
	dw VaporeonFormSymbols		; VAPOREON (86)
	dw JolteonFormSymbols		; JOLTEON (87)
	dw FlareonFormSymbols		; FLAREON (88)
	dw PorygonFormSymbols		; PORYGON (89)
	dw OmanyteFormSymbols		; OMANYTE (8a)
	dw OmastarFormSymbols		; OMASTAR (8b)
	dw KabutoFormSymbols		; KABUTO (8c)
	dw KabutopsFormSymbols		; KABUTOPS (8d)
	dw AerodactylFormSymbols			; AERODACTYL (8e)
	dw SnorlaxFormSymbols		; SNORLAX (8f)
	dw ArticunoFormSymbols		; ARTICUNO (90)
	dw ZapdosFormSymbols		; ZAPDOS (91)
	dw MoltresFormSymbols		; MOLTRES (92)
	dw DratiniFormSymbols		; DRATINI (93)
	dw DragonairFormSymbols	; DRAGONAIR (94)
	dw DragoniteFormSymbols	; DRAGONITE (95)
	dw MewtwoFormSymbols		; MEWTWO (96)
	dw MewFormSymbols		; MEW (97)
	dw 0					; CHIKORITA (98)
	dw 0					; BAYLEEF (99)
	dw 0					; MEGANIUM (9a)
	dw 0					; CYNDAQUIL (9b)
	dw 0					; QUILAVA (9c)
	dw 0					; TYPHLOSION (9d)
	dw 0					; TOTODILE (9e)
	dw 0					; CROCONAW (9f)
	dw 0					; FERALIGATR (a0)
	dw 0					; SENTRET (a1)
	dw 0					; FURRET (a2)
	dw 0					; HOOTHOOT (a3)
	dw 0					; NOCTOWL (a4)
	dw 0					; LEDYBA (a5)
	dw 0					; LEDIAN (a6)
	dw 0					; SPINARAK (a7)
	dw 0					; ARIADOS (a8)
	dw CrobatFormSymbols			; CROBAT (a9)
	dw 0					; CHINCHOU (aa)
	dw 0					; LANTURN (ab)
	dw PichuFormSymbols			; PICHU (ac)
	dw CleffaFormSymbols					; CLEFFA (ad)
	dw IgglybuffFormSymbols			; IGGLYBUFF (ae)
	dw 0					; TOGEPI (af)
	dw 0					; TOGETIC (b0)
	dw 0					; NATU (b1)
	dw 0					; XATU (b2)
	dw 0					; MAREEP (b3)
	dw 0					; FLAAFFY (b4)
	dw 0					; AMPHAROS (b5)
	dw BellossomFormSymbols		; BELLOSSOM (b6)
	dw 0					; MARILL (b7)
	dw 0					; AZUMARILL (b8)
	dw 0					; SUDOWOODO (b9)
	dw PolitoedFormSymbols		; POLITOED (ba)
	dw 0					; HOPPIP (bb)
	dw 0					; SKIPLOOM (bc)
	dw 0					; JUMPLUFF (bd)
	dw 0					; AIPOM (be)
	dw 0					; SUNKERN (bf)
	dw 0					; SUNFLORA (c0)
	dw 0					; YANMA (c1)
	dw 0					; WOOPER (c2)
	dw 0					; QUAGSIRE (c3)
	dw EspeonFormSymbols		; ESPEON (c4)
	dw UmbreonFormSymbols		; UMBREON (c5)
	dw 0					; MURKROW (c6)
	dw SlowkingFormSymbols		; SLOWKING (c7)
	dw 0					; MISDREAVUS (c8)
	dw 0					; UNOWN (c9)
	dw 0					; WOBBUFFET (ca)
	dw 0					; GIRAFARIG (cb)
	dw 0					; PINECO (cc)
	dw 0					; FORRETRESS (cd)
	dw 0					; DUNSPARCE (ce)
	dw 0					; GLIGAR (cf)
	dw SteelixFormSymbols		; STEELIX (d0)
	dw 0					; SNUBBULL (d1)
	dw 0					; GRANBULL (d2)
	dw 0					; QWILFISH (d3)
	dw ScizorFormSymbols		; SCIZOR (d4)
	dw 0					; SHUCKLE (d5)
	dw 0					; HERACROSS (d6)
	dw 0					; SNEASEL (d7)
	dw 0					; TEDDIURSA (d8)
	dw 0					; URSARING (d9)
	dw 0					; SLUGMA (da)
	dw 0					; MAGCARGO (db)
	dw 0					; SWINUB (dc)
	dw 0					; PILOSWINE (dd)
	dw 0					; CORSOLA (de)
	dw 0					; REMORAID (df)
	dw 0					; OCTILLERY (e0)
	dw 0					; DELIBIRD (e1)
	dw 0					; MANTINE (e2)
	dw 0					; SKARMORY (e3)
	dw 0					; HOUNDOUR (e4)
	dw 0					; HOUNDOOM (e5)
	dw KingdraFormSymbols			; KINGDRA (e6)
	dw 0					; PHANPY (e7)
	dw 0					; DONPHAN (e8)
	dw Porygon2FormSymbols		; PORYGON2 (e9)
	dw 0					; STANTLER (ea)
	dw 0					; SMEARGLE (eb)
	dw TyrogueFormSymbols					; TYROGUE (ec)
	dw HitmontopFormSymbols					; HITMONTOP (ed)
	dw SmoochumFormSymbols					; SMOOCHUM (ee)
	dw ElekidFormSymbols					; ELEKID (ef)
	dw MagbyFormSymbols					; MAGBY (f0)
	dw 0					; MILTANK (f1)
	dw BlisseyFormSymbols		; BLISSEY (f2)
	dw 0					; RAIKOU (f3)
	dw 0					; ENTEI (f4)
	dw 0					; SUICUNE (f5)
	dw 0					; LARVITAR (f6)
	dw 0					; PUPITAR (f7)
	dw 0					; TYRANITAR (f8)
	dw 0					; LUGIA (f9)
	dw 0					; HO_OH (fa)
	dw 0					; CELEBI (fb)
	dw 0					; NEW_MON_1 (fc)
	dw 0					; NEW_MON_2 (fd)
	dw 0					; NEW_MON_3 (fe)
	dw 0					; NEW_MON_4 (ff)
	dw 0					; NEW_MON_5 (100)
	assert_table_length NUM_POKEMON

PikachuFormSymbols:
	table_width 1
	db 0
	db 0
	db 0
	db "<CARTRIDGE>"
	assert_table_length NUM_PIKACHU_FORMS

CharmeleonFormSymbols:
	table_width 1
	db 0
	db "<ROCKET_LOGO>"
	db "<CARTRIDGE>"
	assert_table_length NUM_CHARMELEON_FORMS

CharizardFormSymbols:
	table_width 1
	db 0
	db "<ROCKET_LOGO>"
	db "<CARTRIDGE>"
	assert_table_length NUM_CHARIZARD_FORMS

WeezingFormSymbols:
	table_width 1
	db 0
	db "<ROCKET_LOGO>"
	db "<CARTRIDGE>"
	assert_table_length NUM_WEEZING_FORMS

CrobatFormSymbols:
	table_width 1
	db 0
	db "<ROCKET_LOGO>"
	db "<CARTRIDGE>"
	assert_table_length NUM_CROBAT_FORMS

ElectrodeFormSymbols:
	table_width 1
	db 0
	db "<ROCKET_LOGO>"
	db "<CARTRIDGE>"
	assert_table_length NUM_ELECTRODE_FORMS

ArbokFormSymbols:
	table_width 1
	db 0
	db "<ROCKET_LOGO>"
	db "<CARTRIDGE>"
	assert_table_length NUM_ARBOK_FORMS

GolbatFormSymbols:
	table_width 1
	db 0
	db "<ROCKET_LOGO>"
	db "<CARTRIDGE>"
	assert_table_length NUM_GOLBAT_FORMS

MachopFormSymbols:
	table_width 1
	db 0
	db "<CARTRIDGE>"
	assert_table_length NUM_MACHOP_FORMS

MachokeFormSymbols:
	table_width 1
	db 0
	db "<CARTRIDGE>"
	assert_table_length NUM_MACHOKE_FORMS

MachampFormSymbols:
	table_width 1
	db 0
	db "<CARTRIDGE>"
	assert_table_length NUM_MACHAMP_FORMS

TentacoolFormSymbols:
	table_width 1
	db 0
	db "<CARTRIDGE>"
	assert_table_length NUM_TENTACOOL_FORMS

TentacruelFormSymbols:
	table_width 1
	db 0
	db "<CARTRIDGE>"
	assert_table_length NUM_TENTACRUEL_FORMS

IgglybuffFormSymbols:
	table_width 1
	db 0
	db "<CARTRIDGE>"
	assert_table_length NUM_IGGLYBUFF_FORMS

JigglypuffFormSymbols:
	table_width 1
	db 0
	db "<CARTRIDGE>"
	assert_table_length NUM_JIGGLYPUFF_FORMS

WigglytuffFormSymbols:
	table_width 1
	db 0
	db "<CARTRIDGE>"
	assert_table_length NUM_WIGGLYTUFF_FORMS

NidoranMFormSymbols:
	table_width 1
	db 0
	db "<CARTRIDGE>"
	assert_table_length NUM_NIDORAN_M_FORMS

NidorinoFormSymbols:
	table_width 1
	db 0
	db "<CARTRIDGE>"
	assert_table_length NUM_NIDORINO_FORMS

NidokingFormSymbols:
	table_width 1
	db 0
	db "<CARTRIDGE>"
	assert_table_length NUM_NIDOKING_FORMS

NidoranFFormSymbols:
	table_width 1
	db 0
	db "<CARTRIDGE>"
	assert_table_length NUM_NIDORAN_F_FORMS

NidorinaFormSymbols:
	table_width 1
	db 0
	db "<CARTRIDGE>"
	assert_table_length NUM_NIDORINA_FORMS

NidoqueenFormSymbols:
	table_width 1
	db 0
	db "<CARTRIDGE>"
	assert_table_length NUM_NIDOQUEEN_FORMS

ZubatFormSymbols:
	table_width 1
	db 0
	db 0
	db "<CARTRIDGE>"
	assert_table_length NUM_ZUBAT_FORMS

GeodudeFormSymbols:
	table_width 1
	db 0
	db "<CARTRIDGE>"
	assert_table_length NUM_GEODUDE_FORMS

GravelerFormSymbols:
	table_width 1
	db 0
	db "<CARTRIDGE>"
	assert_table_length NUM_GRAVELER_FORMS

GolemFormSymbols:
	table_width 1
	db 0
	db "<CARTRIDGE>"
	assert_table_length NUM_GOLEM_FORMS

ShellderFormSymbols:
	table_width 1
	db 0
	db "<CARTRIDGE>"
	assert_table_length NUM_SHELLDER_FORMS

CloysterFormSymbols:
	table_width 1
	db 0
	db "<CARTRIDGE>"
	assert_table_length NUM_CLOYSTER_FORMS

GastlyFormSymbols:
	table_width 1
	db 0
	db "<CARTRIDGE>"
	assert_table_length NUM_GASTLY_FORMS

HaunterFormSymbols:
	table_width 1
	db 0
	db "<CARTRIDGE>"
	assert_table_length NUM_HAUNTER_FORMS

GengarFormSymbols:
	table_width 1
	db 0
	db "<CARTRIDGE>"
	assert_table_length NUM_GENGAR_FORMS

KoffingFormSymbols:
	table_width 1
	db 0
	db 0
	db "<CARTRIDGE>"
	assert_table_length NUM_KOFFING_FORMS

HorseaFormSymbols:
	table_width 1
	db 0
	db "<CARTRIDGE>"
	assert_table_length NUM_HORSEA_FORMS

SeadraFormSymbols:
	table_width 1
	db 0
	db "<CARTRIDGE>"
	assert_table_length NUM_SEADRA_FORMS

KingdraFormSymbols:
	table_width 1
	db 0
	db "<CARTRIDGE>"
	assert_table_length NUM_KINGDRA_FORMS

PsyduckFormSymbols:
	table_width 1
	db 0
	db "<CARTRIDGE>"
	assert_table_length NUM_PSYDUCK_FORMS

GolduckFormSymbols:
	table_width 1
	db 0
	db "<CARTRIDGE>"
	assert_table_length NUM_GOLDUCK_FORMS

MagikarpFormSymbols:
	table_width 1
	db 0
	db 0
	db 0
	db "<CARTRIDGE>"
	assert_table_length NUM_MAGIKARP_FORMS

GyaradosFormSymbols:
	table_width 1
	db 0
	db 0
	db 0
	db "<CARTRIDGE>"
	assert_table_length NUM_GYARADOS_FORMS

StaryuFormSymbols:
	table_width 1
	db 0
	db "<CARTRIDGE>"
	assert_table_length NUM_STARYU_FORMS

StarmieFormSymbols:
	table_width 1
	db 0
	db "<CARTRIDGE>"
	assert_table_length NUM_STARMIE_FORMS

AerodactylFormSymbols:
	table_width 1
	db 0
	db "<CARTRIDGE>"
	assert_table_length NUM_AERODACTYL_FORMS

RhyhornFormSymbols:
	table_width 1
	db 0
	db "<CARTRIDGE>"
	assert_table_length NUM_RHYHORN_FORMS

RhydonFormSymbols:
	table_width 1
	db 0
	db "<CARTRIDGE>"
	assert_table_length NUM_RHYDON_FORMS

KangaskhanFormSymbols:
	table_width 1
	db 0
	db "<CARTRIDGE>"
	assert_table_length NUM_KANGASKHAN_FORMS

VenonatFormSymbols:
	table_width 1
	db 0
	db "<CARTRIDGE>"
	assert_table_length NUM_VENONAT_FORMS

VenomothFormSymbols:
	table_width 1
	db 0
	db "<CARTRIDGE>"
	assert_table_length NUM_VENOMOTH_FORMS

LaprasFormSymbols:
	table_width 1
	db 0
	db "<CARTRIDGE>"
	assert_table_length NUM_LAPRAS_FORMS

FarfetchDFormSymbols:
	table_width 1
	db 0
	db "<CARTRIDGE>"
	assert_table_length NUM_FARFETCH_D_FORMS

CuboneFormSymbols:
	table_width 1
	db 0
	db "<CARTRIDGE>"
	assert_table_length NUM_CUBONE_FORMS

MarowakFormSymbols:
	table_width 1
	db 0
	db "<CARTRIDGE>"
	assert_table_length NUM_MAROWAK_FORMS

ExeggcuteFormSymbols:
	table_width 1
	db 0
	db "<CARTRIDGE>"
	assert_table_length NUM_EXEGGCUTE_FORMS

ExeggutorFormSymbols:
	table_width 1
	db 0
	db "<CARTRIDGE>"
	assert_table_length NUM_EXEGGUTOR_FORMS

DratiniFormSymbols:
	table_width 1
	db 0
	db "<CARTRIDGE>"
	assert_table_length NUM_DRATINI_FORMS

DragonairFormSymbols:
	table_width 1
	db 0
	db "<CARTRIDGE>"
	assert_table_length NUM_DRAGONAIR_FORMS

DragoniteFormSymbols:
	table_width 1
	db 0
	db "<CARTRIDGE>"
	assert_table_length NUM_DRAGONITE_FORMS

PichuFormSymbols:
	table_width 1
	db 0
	db 0
	db 0
	db "<CARTRIDGE>"
	assert_table_length NUM_PICHU_FORMS

RaichuFormSymbols:
	table_width 1
	db 0
	db 0
	db 0
	db "<CARTRIDGE>"
	assert_table_length NUM_RAICHU_FORMS

CleffaFormSymbols:
	table_width 1
	db 0
	db "<CARTRIDGE>"
	assert_table_length NUM_CLEFFA_FORMS

ClefairyFormSymbols:
	table_width 1
	db 0
	db "<CARTRIDGE>"
	assert_table_length NUM_CLEFAIRY_FORMS

ClefableFormSymbols:
	table_width 1
	db 0
	db "<CARTRIDGE>"
	assert_table_length NUM_CLEFABLE_FORMS

SmoochumFormSymbols:
	table_width 1
	db 0
	db "<CARTRIDGE>"
	assert_table_length NUM_SMOOCHUM_FORMS

JynxFormSymbols:
	table_width 1
	db 0
	db "<CARTRIDGE>"
	assert_table_length NUM_JYNX_FORMS

MagbyFormSymbols:
	table_width 1
	db 0
	db "<CARTRIDGE>"
	assert_table_length NUM_MAGBY_FORMS

MagmarFormSymbols:
	table_width 1
	db 0
	db "<CARTRIDGE>"
	assert_table_length NUM_MAGMAR_FORMS

ElekidFormSymbols:
	table_width 1
	db 0
	db "<CARTRIDGE>"
	assert_table_length NUM_ELEKID_FORMS

ElectabuzzFormSymbols:
	table_width 1
	db 0
	db "<CARTRIDGE>"
	assert_table_length NUM_ELECTABUZZ_FORMS

TyrogueFormSymbols:
	table_width 1
	db 0
	db "<CARTRIDGE>"
	assert_table_length NUM_TYROGUE_FORMS

HitmonleeFormSymbols:
	table_width 1
	db 0
	db "<CARTRIDGE>"
	assert_table_length NUM_HITMONLEE_FORMS

HitmonchanFormSymbols:
	table_width 1
	db 0
	db "<CARTRIDGE>"
	assert_table_length NUM_HITMONCHAN_FORMS

HitmontopFormSymbols:
	table_width 1
	db 0
	db "<CARTRIDGE>"
	assert_table_length NUM_HITMONTOP_FORMS

BulbasaurFormSymbols:
	table_width 1
	db 0
	db "<CARTRIDGE>"
	assert_table_length NUM_BULBASAUR_FORMS

IvysaurFormSymbols:
	table_width 1
	db 0
	db "<CARTRIDGE>"
	assert_table_length NUM_IVYSAUR_FORMS

VenusaurFormSymbols:
	table_width 1
	db 0
	db "<CARTRIDGE>"
	assert_table_length NUM_VENUSAUR_FORMS

CharmanderFormSymbols:
	table_width 1
	db 0
	db 0
	db "<CARTRIDGE>"
	assert_table_length NUM_CHARMANDER_FORMS

SquirtleFormSymbols:
	table_width 1
	db 0
	db "<CARTRIDGE>"
	assert_table_length NUM_SQUIRTLE_FORMS

WartortleFormSymbols:
	table_width 1
	db 0
	db "<CARTRIDGE>"
	assert_table_length NUM_WARTORTLE_FORMS

BlastoiseFormSymbols:
	table_width 1
	db 0
	db "<CARTRIDGE>"
	assert_table_length NUM_BLASTOISE_FORMS

CaterpieFormSymbols:
	table_width 1
	db 0
	db "<CARTRIDGE>"
	assert_table_length NUM_CATERPIE_FORMS

MetapodFormSymbols:
	table_width 1
	db 0
	db "<CARTRIDGE>"
	assert_table_length NUM_METAPOD_FORMS

ButterfreeFormSymbols:
	table_width 1
	db 0
	db "<CARTRIDGE>"
	assert_table_length NUM_BUTTERFREE_FORMS

WeedleFormSymbols:
	table_width 1
	db 0
	db "<CARTRIDGE>"
	assert_table_length NUM_WEEDLE_FORMS

KakunaFormSymbols:
	table_width 1
	db 0
	db "<CARTRIDGE>"
	assert_table_length NUM_KAKUNA_FORMS

BeedrillFormSymbols:
	table_width 1
	db 0
	db "<CARTRIDGE>"
	assert_table_length NUM_BEEDRILL_FORMS

PidgeyFormSymbols:
	table_width 1
	db 0
	db "<CARTRIDGE>"
	assert_table_length NUM_PIDGEY_FORMS

PidgeottoFormSymbols:
	table_width 1
	db 0
	db "<CARTRIDGE>"
	assert_table_length NUM_PIDGEOTTO_FORMS

PidgeotFormSymbols:
	table_width 1
	db 0
	db "<CARTRIDGE>"
	assert_table_length NUM_PIDGEOT_FORMS

RattataFormSymbols:
	table_width 1
	db 0
	db "<CARTRIDGE>"
	assert_table_length NUM_RATTATA_FORMS

RaticateFormSymbols:
	table_width 1
	db 0
	db "<CARTRIDGE>"
	assert_table_length NUM_RATICATE_FORMS

SpearowFormSymbols:
	table_width 1
	db 0
	db "<CARTRIDGE>"
	assert_table_length NUM_SPEAROW_FORMS

FearowFormSymbols:
	table_width 1
	db 0
	db "<CARTRIDGE>"
	assert_table_length NUM_FEAROW_FORMS

EkansFormSymbols:
	table_width 1
	db 0
	db 0
	db "<CARTRIDGE>"
	assert_table_length NUM_EKANS_FORMS

SandshrewFormSymbols:
	table_width 1
	db 0
	db "<CARTRIDGE>"
	assert_table_length NUM_SANDSHREW_FORMS

SandslashFormSymbols:
	table_width 1
	db 0
	db "<CARTRIDGE>"
	assert_table_length NUM_SANDSLASH_FORMS

VulpixFormSymbols:
	table_width 1
	db 0
	db "<CARTRIDGE>"
	assert_table_length NUM_VULPIX_FORMS

NinetalesFormSymbols:
	table_width 1
	db 0
	db "<CARTRIDGE>"
	assert_table_length NUM_NINETALES_FORMS

OddishFormSymbols:
	table_width 1
	db 0
	db "<CARTRIDGE>"
	assert_table_length NUM_ODDISH_FORMS

GloomFormSymbols:
	table_width 1
	db 0
	db "<CARTRIDGE>"
	assert_table_length NUM_GLOOM_FORMS

VileplumeFormSymbols:
	table_width 1
	db 0
	db "<CARTRIDGE>"
	assert_table_length NUM_VILEPLUME_FORMS

ParasFormSymbols:
	table_width 1
	db 0
	db "<CARTRIDGE>"
	assert_table_length NUM_PARAS_FORMS

ParasectFormSymbols:
	table_width 1
	db 0
	db "<CARTRIDGE>"
	assert_table_length NUM_PARASECT_FORMS

DiglettFormSymbols:
	table_width 1
	db 0
	db "<CARTRIDGE>"
	assert_table_length NUM_DIGLETT_FORMS

DugtrioFormSymbols:
	table_width 1
	db 0
	db "<CARTRIDGE>"
	assert_table_length NUM_DUGTRIO_FORMS

MeowthFormSymbols:
	table_width 1
	db 0
	db "<CARTRIDGE>"
	assert_table_length NUM_MEOWTH_FORMS

PersianFormSymbols:
	table_width 1
	db 0
	db "<CARTRIDGE>"
	assert_table_length NUM_PERSIAN_FORMS

MankeyFormSymbols:
	table_width 1
	db 0
	db "<CARTRIDGE>"
	assert_table_length NUM_MANKEY_FORMS

PrimeapeFormSymbols:
	table_width 1
	db 0
	db "<CARTRIDGE>"
	assert_table_length NUM_PRIMEAPE_FORMS

GrowlitheFormSymbols:
	table_width 1
	db 0
	db "<CARTRIDGE>"
	assert_table_length NUM_GROWLITHE_FORMS

ArcanineFormSymbols:
	table_width 1
	db 0
	db "<CARTRIDGE>"
	assert_table_length NUM_ARCANINE_FORMS

PoliwagFormSymbols:
	table_width 1
	db 0
	db "<CARTRIDGE>"
	assert_table_length NUM_POLIWAG_FORMS

PoliwhirlFormSymbols:
	table_width 1
	db 0
	db "<CARTRIDGE>"
	assert_table_length NUM_POLIWHIRL_FORMS

PoliwrathFormSymbols:
	table_width 1
	db 0
	db "<CARTRIDGE>"
	assert_table_length NUM_POLIWRATH_FORMS

AbraFormSymbols:
	table_width 1
	db 0
	db "<CARTRIDGE>"
	assert_table_length NUM_ABRA_FORMS

KadabraFormSymbols:
	table_width 1
	db 0
	db "<CARTRIDGE>"
	assert_table_length NUM_KADABRA_FORMS

AlakazamFormSymbols:
	table_width 1
	db 0
	db "<CARTRIDGE>"
	assert_table_length NUM_ALAKAZAM_FORMS

BellsproutFormSymbols:
	table_width 1
	db 0
	db "<CARTRIDGE>"
	assert_table_length NUM_BELLSPROUT_FORMS

WeepinbellFormSymbols:
	table_width 1
	db 0
	db "<CARTRIDGE>"
	assert_table_length NUM_WEEPINBELL_FORMS

VictreebelFormSymbols:
	table_width 1
	db 0
	db "<CARTRIDGE>"
	assert_table_length NUM_VICTREEBEL_FORMS

PonytaFormSymbols:
	table_width 1
	db 0
	db "<CARTRIDGE>"
	assert_table_length NUM_PONYTA_FORMS

RapidashFormSymbols:
	table_width 1
	db 0
	db "<CARTRIDGE>"
	assert_table_length NUM_RAPIDASH_FORMS

SlowpokeFormSymbols:
	table_width 1
	db 0
	db "<CARTRIDGE>"
	assert_table_length NUM_SLOWPOKE_FORMS

SlowbroFormSymbols:
	table_width 1
	db 0
	db "<CARTRIDGE>"
	assert_table_length NUM_SLOWBRO_FORMS

MagnemiteFormSymbols:
	table_width 1
	db 0
	db "<CARTRIDGE>"
	assert_table_length NUM_MAGNEMITE_FORMS

MagnetonFormSymbols:
	table_width 1
	db 0
	db "<CARTRIDGE>"
	assert_table_length NUM_MAGNETON_FORMS

DoduoFormSymbols:
	table_width 1
	db 0
	db "<CARTRIDGE>"
	assert_table_length NUM_DODUO_FORMS

DodrioFormSymbols:
	table_width 1
	db 0
	db "<CARTRIDGE>"
	assert_table_length NUM_DODRIO_FORMS

SeelFormSymbols:
	table_width 1
	db 0
	db "<CARTRIDGE>"
	assert_table_length NUM_SEEL_FORMS

DewgongFormSymbols:
	table_width 1
	db 0
	db "<CARTRIDGE>"
	assert_table_length NUM_DEWGONG_FORMS

GrimerFormSymbols:
	table_width 1
	db 0
	db "<CARTRIDGE>"
	assert_table_length NUM_GRIMER_FORMS

MukFormSymbols:
	table_width 1
	db 0
	db "<CARTRIDGE>"
	assert_table_length NUM_MUK_FORMS

OnixFormSymbols:
	table_width 1
	db 0
	db "<CARTRIDGE>"
	assert_table_length NUM_ONIX_FORMS

DrowzeeFormSymbols:
	table_width 1
	db 0
	db "<CARTRIDGE>"
	assert_table_length NUM_DROWZEE_FORMS

HypnoFormSymbols:
	table_width 1
	db 0
	db "<CARTRIDGE>"
	assert_table_length NUM_HYPNO_FORMS

KrabbyFormSymbols:
	table_width 1
	db 0
	db "<CARTRIDGE>"
	assert_table_length NUM_KRABBY_FORMS

KinglerFormSymbols:
	table_width 1
	db 0
	db "<CARTRIDGE>"
	assert_table_length NUM_KINGLER_FORMS

VoltorbFormSymbols:
	table_width 1
	db 0
	db 0
	db "<CARTRIDGE>"
	assert_table_length NUM_VOLTORB_FORMS

LickitungFormSymbols:
	table_width 1
	db 0
	db "<CARTRIDGE>"
	assert_table_length NUM_LICKITUNG_FORMS

ChanseyFormSymbols:
	table_width 1
	db 0
	db "<CARTRIDGE>"
	assert_table_length NUM_CHANSEY_FORMS

TangelaFormSymbols:
	table_width 1
	db 0
	db "<CARTRIDGE>"
	assert_table_length NUM_TANGELA_FORMS

GoldeenFormSymbols:
	table_width 1
	db 0
	db "<CARTRIDGE>"
	assert_table_length NUM_GOLDEEN_FORMS

SeakingFormSymbols:
	table_width 1
	db 0
	db "<CARTRIDGE>"
	assert_table_length NUM_SEAKING_FORMS

MrMimeFormSymbols:
	table_width 1
	db 0
	db "<CARTRIDGE>"
	assert_table_length NUM_MR__MIME_FORMS

ScytherFormSymbols:
	table_width 1
	db 0
	db 0
	db 0
	db "<CARTRIDGE>"
	assert_table_length NUM_SCYTHER_FORMS

PinsirFormSymbols:
	table_width 1
	db 0
	db 0
	db 0
	db "<CARTRIDGE>"
	assert_table_length NUM_PINSIR_FORMS

TaurosFormSymbols:
	table_width 1
	db 0
	db "<CARTRIDGE>"
	assert_table_length NUM_TAUROS_FORMS

DittoFormSymbols:
	table_width 1
	db 0
	db "<CARTRIDGE>"
	assert_table_length NUM_DITTO_FORMS

EeveeFormSymbols:
	table_width 1
	db 0
	db "<CARTRIDGE>"
	assert_table_length NUM_EEVEE_FORMS

VaporeonFormSymbols:
	table_width 1
	db 0
	db "<CARTRIDGE>"
	assert_table_length NUM_VAPOREON_FORMS

JolteonFormSymbols:
	table_width 1
	db 0
	db "<CARTRIDGE>"
	assert_table_length NUM_JOLTEON_FORMS

FlareonFormSymbols:
	table_width 1
	db 0
	db "<CARTRIDGE>"
	assert_table_length NUM_FLAREON_FORMS

PorygonFormSymbols:
	table_width 1
	db 0
	db "<CARTRIDGE>"
	assert_table_length NUM_PORYGON_FORMS

OmanyteFormSymbols:
	table_width 1
	db 0
	db "<CARTRIDGE>"
	assert_table_length NUM_OMANYTE_FORMS

OmastarFormSymbols:
	table_width 1
	db 0
	db "<CARTRIDGE>"
	assert_table_length NUM_OMASTAR_FORMS

KabutoFormSymbols:
	table_width 1
	db 0
	db "<CARTRIDGE>"
	assert_table_length NUM_KABUTO_FORMS

KabutopsFormSymbols:
	table_width 1
	db 0
	db "<CARTRIDGE>"
	assert_table_length NUM_KABUTOPS_FORMS

SnorlaxFormSymbols:
	table_width 1
	db 0
	db 0
	db "<CARTRIDGE>"
	assert_table_length NUM_SNORLAX_FORMS

ArticunoFormSymbols:
	table_width 1
	db 0
	db "<CARTRIDGE>"
	assert_table_length NUM_ARTICUNO_FORMS

ZapdosFormSymbols:
	table_width 1
	db 0
	db "<CARTRIDGE>"
	assert_table_length NUM_ZAPDOS_FORMS

MoltresFormSymbols:
	table_width 1
	db 0
	db "<CARTRIDGE>"
	assert_table_length NUM_MOLTRES_FORMS

MewtwoFormSymbols:
	table_width 1
	db 0
	db "<CARTRIDGE>"
	assert_table_length NUM_MEWTWO_FORMS

MewFormSymbols:
	table_width 1
	db 0
	db "<CARTRIDGE>"
	assert_table_length NUM_MEW_FORMS

BellossomFormSymbols:
	table_width 1
	db 0
	db "<CARTRIDGE>"
	assert_table_length NUM_BELLOSSOM_FORMS

PolitoedFormSymbols:
	table_width 1
	db 0
	db "<CARTRIDGE>"
	assert_table_length NUM_POLITOED_FORMS

SlowkingFormSymbols:
	table_width 1
	db 0
	db "<CARTRIDGE>"
	assert_table_length NUM_SLOWKING_FORMS

SteelixFormSymbols:
	table_width 1
	db 0
	db "<CARTRIDGE>"
	assert_table_length NUM_STEELIX_FORMS

ScizorFormSymbols:
	table_width 1
	db 0
	db 0
	db 0
	db "<CARTRIDGE>"
	assert_table_length NUM_SCIZOR_FORMS

BlisseyFormSymbols:
	table_width 1
	db 0
	db "<CARTRIDGE>"
	assert_table_length NUM_BLISSEY_FORMS

EspeonFormSymbols:
	table_width 1
	db 0
	db "<CARTRIDGE>"
	assert_table_length NUM_ESPEON_FORMS

UmbreonFormSymbols:
	table_width 1
	db 0
	db "<CARTRIDGE>"
	assert_table_length NUM_UMBREON_FORMS

Porygon2FormSymbols:
	table_width 1
	db 0
	db "<CARTRIDGE>"
	assert_table_length NUM_PORYGON2_FORMS
