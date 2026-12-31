; Each normal.gbcpal is generated from the corresponding .png, and
; only the middle two colors are included, not black or white.
; Shiny palettes are defined directly, not generated.

EggPalettes:
; indexed by egg pattern (EGG_*_PATTERN), not by form. Eggs have no back sprite, so the normal
; colors come from front.gbcpal. A pattern's shiny colors are its species' own.
	table_width COLOR_SIZE * 2 * 2
INCBIN	"gfx/pokemon/egg/front.gbcpal", middle_colors
INCLUDE "gfx/pokemon/egg/shiny.pal"
INCBIN	"gfx/pokemon/egg_elekid/front.gbcpal", middle_colors
INCLUDE "gfx/pokemon/egg_elekid/shiny.pal"
INCBIN	"gfx/pokemon/egg_togepi/front.gbcpal", middle_colors
INCLUDE "gfx/pokemon/togepi/shiny.pal"
INCBIN	"gfx/pokemon/egg_pichu/front.gbcpal", middle_colors
INCLUDE "gfx/pokemon/pichu/shiny.pal"
INCBIN	"gfx/pokemon/egg_cleffa/front.gbcpal", middle_colors
INCLUDE "gfx/pokemon/cleffa/shiny.pal"
INCBIN	"gfx/pokemon/egg_igglybuff/front.gbcpal", middle_colors
INCLUDE "gfx/pokemon/igglybuff/shiny.pal"
INCBIN	"gfx/pokemon/egg_smoochum/front.gbcpal", middle_colors
INCLUDE "gfx/pokemon/smoochum/shiny.pal"
INCBIN	"gfx/pokemon/egg_magby/front.gbcpal", middle_colors
INCLUDE "gfx/pokemon/magby/shiny.pal"
INCBIN	"gfx/pokemon/egg_tyrogue/front.gbcpal", middle_colors
INCLUDE "gfx/pokemon/tyrogue/shiny.pal"
	assert_table_length NUM_EGG_PATTERNS

PikachuPalettes:
	; 2 middle palettes, normal and shiny, with 2 colors each
	table_width COLOR_SIZE * 2 * 2
INCBIN	"gfx/pokemon/pikachu/normal.gbcpal", middle_colors
INCLUDE "gfx/pokemon/pikachu/shiny.pal"
; Surf and Fly Pikachu are drawn in greys (21,21,21 and 10,10,10) rather than in their own
; colors, so they take Pikachu's yellow and brown. Their generated normal.gbcpal files are
; luminance-ordered the same way, so the light and dark slots line up.
INCBIN	"gfx/pokemon/pikachu/normal.gbcpal", middle_colors ; Surf: greyscale art, Pikachu's colors
INCLUDE "gfx/pokemon/pikachu/shiny.pal"
INCBIN	"gfx/pokemon/pikachu/normal.gbcpal", middle_colors ; Fly: greyscale art, Pikachu's colors
INCLUDE "gfx/pokemon/pikachu/shiny.pal"
INCBIN	"gfx/pokemon/pikachu_rb/normal.gbcpal", middle_colors
INCLUDE "gfx/pokemon/dmg_shiny.pal"
	assert_table_length NUM_PIKACHU_FORMS

CharmeleonPalettes:
	; 2 middle palettes, normal and shiny, with 2 colors each
	table_width COLOR_SIZE * 2 * 2
INCBIN	"gfx/pokemon/charmeleon/normal.gbcpal", middle_colors
INCLUDE "gfx/pokemon/charmeleon/shiny.pal"
INCBIN	"gfx/pokemon/charmeleon_rocket/normal.gbcpal", middle_colors ; built from the front alone, see the Makefile
; A shiny Rocket Charmeleon takes the ordinary shiny Charmeleon colours, by design.
INCLUDE "gfx/pokemon/charmeleon/shiny.pal"
INCBIN	"gfx/pokemon/charmeleon_rb/normal.gbcpal", middle_colors
INCLUDE "gfx/pokemon/dmg_shiny.pal"
	assert_table_length NUM_CHARMELEON_FORMS

CharizardPalettes:
	; 2 middle palettes, normal and shiny, with 2 colors each
	table_width COLOR_SIZE * 2 * 2
INCBIN	"gfx/pokemon/charizard/normal.gbcpal", middle_colors
INCLUDE "gfx/pokemon/charizard/shiny.pal"
INCBIN	"gfx/pokemon/charizard_rocket/normal.gbcpal", middle_colors ; built from the front alone, see the Makefile
; A shiny Rocket Charizard takes the ordinary shiny Charizard colours, by design.
INCLUDE "gfx/pokemon/charizard/shiny.pal"
INCBIN	"gfx/pokemon/charizard_rb/normal.gbcpal", middle_colors
INCLUDE "gfx/pokemon/dmg_shiny.pal"
	assert_table_length NUM_CHARIZARD_FORMS

CrobatPalettes:
	; 2 middle palettes, normal and shiny, with 2 colors each
	table_width COLOR_SIZE * 2 * 2
INCBIN	"gfx/pokemon/crobat/normal.gbcpal", middle_colors
INCLUDE "gfx/pokemon/crobat/shiny.pal"
INCBIN	"gfx/pokemon/crobat_rocket/normal.gbcpal", middle_colors ; built from the front alone, see the Makefile
; A shiny Rocket Crobat takes the ordinary shiny Crobat colours, by design.
INCLUDE "gfx/pokemon/crobat/shiny.pal"
INCBIN	"gfx/pokemon/crobat_beta/normal.gbcpal", middle_colors
INCLUDE "gfx/pokemon/dmg_shiny.pal"
	assert_table_length NUM_CROBAT_FORMS

ElectrodePalettes:
	; 2 middle palettes, normal and shiny, with 2 colors each
	table_width COLOR_SIZE * 2 * 2
INCBIN	"gfx/pokemon/electrode/normal.gbcpal", middle_colors
INCLUDE "gfx/pokemon/electrode/shiny.pal"
INCBIN	"gfx/pokemon/electrode_rocket/normal.gbcpal", middle_colors ; built from the front alone, see the Makefile
; A shiny Rocket Electrode takes the ordinary shiny Electrode colours, by design.
INCLUDE "gfx/pokemon/electrode/shiny.pal"
INCBIN	"gfx/pokemon/electrode_rb/normal.gbcpal", middle_colors
INCLUDE "gfx/pokemon/dmg_shiny.pal"
	assert_table_length NUM_ELECTRODE_FORMS

ArbokPalettes:
	; 2 middle palettes, normal and shiny, with 2 colors each
	table_width COLOR_SIZE * 2 * 2
INCBIN	"gfx/pokemon/arbok/normal.gbcpal", middle_colors
INCLUDE "gfx/pokemon/arbok/shiny.pal"
INCBIN	"gfx/pokemon/arbok_rocket/normal.gbcpal", middle_colors ; built from the front alone, see the Makefile
INCLUDE "gfx/pokemon/arbok_rocket/shiny.pal"
INCBIN	"gfx/pokemon/arbok_rb/normal.gbcpal", middle_colors
INCLUDE "gfx/pokemon/dmg_shiny.pal"
	assert_table_length NUM_ARBOK_FORMS

GolbatPalettes:
	; 2 middle palettes, normal and shiny, with 2 colors each
	table_width COLOR_SIZE * 2 * 2
INCBIN	"gfx/pokemon/golbat/normal.gbcpal", middle_colors
INCLUDE "gfx/pokemon/golbat/shiny.pal"
INCBIN	"gfx/pokemon/golbat/normal.gbcpal", middle_colors ; the Rocket form is drawn in Golbat's colours
INCLUDE "gfx/pokemon/golbat_rocket/shiny.pal"
INCBIN	"gfx/pokemon/golbat_rb/normal.gbcpal", middle_colors
INCLUDE "gfx/pokemon/dmg_shiny.pal"
	assert_table_length NUM_GOLBAT_FORMS

SnorlaxPalettes:
	; 2 middle palettes, normal and shiny, with 2 colors each
	table_width COLOR_SIZE * 2 * 2
INCBIN	"gfx/pokemon/snorlax/normal.gbcpal", middle_colors
INCLUDE "gfx/pokemon/snorlax/shiny.pal"
INCBIN	"gfx/pokemon/snorlax_apricorn/normal.gbcpal", middle_colors ; built from the front alone, see the Makefile
INCLUDE "gfx/pokemon/snorlax/shiny.pal"
INCBIN	"gfx/pokemon/snorlax_rb/normal.gbcpal", middle_colors
INCLUDE "gfx/pokemon/dmg_shiny.pal"
	assert_table_length NUM_SNORLAX_FORMS

SmearglePalettes:
	; 2 middle palettes, normal and shiny, with 2 colors each
	table_width COLOR_SIZE * 2 * 2
INCBIN "gfx/pokemon/smeargle/normal.gbcpal", middle_colors
INCLUDE "gfx/pokemon/smeargle/shiny.pal"
INCLUDE "gfx/pokemon/smeargle_blue/normal.pal"
INCLUDE "gfx/pokemon/smeargle/shiny.pal"
INCLUDE "gfx/pokemon/smeargle_yellow/normal.pal"
INCLUDE "gfx/pokemon/smeargle/shiny.pal"
INCLUDE "gfx/pokemon/smeargle_purple/normal.pal"
INCLUDE "gfx/pokemon/smeargle/shiny.pal"
INCLUDE "gfx/pokemon/smeargle_green/normal.pal"
INCLUDE "gfx/pokemon/smeargle/shiny.pal"
INCLUDE "gfx/pokemon/smeargle_orange/normal.pal"
INCLUDE "gfx/pokemon/smeargle/shiny.pal"
	assert_table_length NUM_SMEARGLE_FORMS

ScytherPalettes:
	; 2 middle palettes, normal and shiny, with 2 colors each
	table_width COLOR_SIZE * 2 * 2
INCBIN "gfx/pokemon/scyther/normal.gbcpal", middle_colors
INCLUDE "gfx/pokemon/scyther/shiny.pal"
INCLUDE "gfx/pokemon/scyther_forest_green/normal.pal"
INCLUDE "gfx/pokemon/scyther/shiny.pal"
INCLUDE "gfx/pokemon/scyther_teal/normal.pal"
INCLUDE "gfx/pokemon/scyther/shiny.pal"
INCBIN	"gfx/pokemon/scyther_rb/normal.gbcpal", middle_colors
INCLUDE "gfx/pokemon/dmg_shiny.pal"
	assert_table_length NUM_SCYTHER_FORMS

ScizorPalettes:
	; 2 middle palettes, normal and shiny, with 2 colors each
	table_width COLOR_SIZE * 2 * 2
INCBIN "gfx/pokemon/scizor/normal.gbcpal", middle_colors
INCLUDE "gfx/pokemon/scizor/shiny.pal"
INCLUDE "gfx/pokemon/scizor_crimson/normal.pal"
INCLUDE "gfx/pokemon/scizor/shiny.pal"
INCLUDE "gfx/pokemon/scizor_dusty_rose/normal.pal"
INCLUDE "gfx/pokemon/scizor/shiny.pal"
INCBIN	"gfx/pokemon/scizor_beta/normal.gbcpal", middle_colors
INCLUDE "gfx/pokemon/dmg_shiny.pal"
	assert_table_length NUM_SCIZOR_FORMS

PinsirPalettes:
	; 2 middle palettes, normal and shiny, with 2 colors each
	table_width COLOR_SIZE * 2 * 2
INCBIN "gfx/pokemon/pinsir/normal.gbcpal", middle_colors
INCLUDE "gfx/pokemon/pinsir/shiny.pal"
INCLUDE "gfx/pokemon/pinsir_vine/normal.pal"
INCLUDE "gfx/pokemon/pinsir/shiny.pal"
INCLUDE "gfx/pokemon/pinsir_slate/normal.pal"
INCLUDE "gfx/pokemon/pinsir/shiny.pal"
INCBIN	"gfx/pokemon/pinsir_rb/normal.gbcpal", middle_colors
INCLUDE "gfx/pokemon/dmg_shiny.pal"
	assert_table_length NUM_PINSIR_FORMS

MachopPalettes:
	; 2 middle palettes, normal and shiny, with 2 colors each
	table_width COLOR_SIZE * 2 * 2
INCBIN	"gfx/pokemon/machop/normal.gbcpal", middle_colors
INCLUDE "gfx/pokemon/machop/shiny.pal"
INCBIN	"gfx/pokemon/machop_rb/normal.gbcpal", middle_colors
INCLUDE "gfx/pokemon/dmg_shiny.pal"
	assert_table_length NUM_MACHOP_FORMS

MachokePalettes:
	; 2 middle palettes, normal and shiny, with 2 colors each
	table_width COLOR_SIZE * 2 * 2
INCBIN	"gfx/pokemon/machoke/normal.gbcpal", middle_colors
INCLUDE "gfx/pokemon/machoke/shiny.pal"
INCBIN	"gfx/pokemon/machoke_rb/normal.gbcpal", middle_colors
INCLUDE "gfx/pokemon/dmg_shiny.pal"
	assert_table_length NUM_MACHOKE_FORMS

MachampPalettes:
	; 2 middle palettes, normal and shiny, with 2 colors each
	table_width COLOR_SIZE * 2 * 2
INCBIN	"gfx/pokemon/machamp/normal.gbcpal", middle_colors
INCLUDE "gfx/pokemon/machamp/shiny.pal"
INCBIN	"gfx/pokemon/machamp_rb/normal.gbcpal", middle_colors
INCLUDE "gfx/pokemon/dmg_shiny.pal"
	assert_table_length NUM_MACHAMP_FORMS

TentacoolPalettes:
	; 2 middle palettes, normal and shiny, with 2 colors each
	table_width COLOR_SIZE * 2 * 2
INCBIN	"gfx/pokemon/tentacool/normal.gbcpal", middle_colors
INCLUDE "gfx/pokemon/tentacool/shiny.pal"
INCBIN	"gfx/pokemon/tentacool_rb/normal.gbcpal", middle_colors
INCLUDE "gfx/pokemon/dmg_shiny.pal"
	assert_table_length NUM_TENTACOOL_FORMS

TentacruelPalettes:
	; 2 middle palettes, normal and shiny, with 2 colors each
	table_width COLOR_SIZE * 2 * 2
INCBIN	"gfx/pokemon/tentacruel/normal.gbcpal", middle_colors
INCLUDE "gfx/pokemon/tentacruel/shiny.pal"
INCBIN	"gfx/pokemon/tentacruel_rb/normal.gbcpal", middle_colors
INCLUDE "gfx/pokemon/dmg_shiny.pal"
	assert_table_length NUM_TENTACRUEL_FORMS

IgglybuffPalettes:
	; 2 middle palettes, normal and shiny, with 2 colors each
	table_width COLOR_SIZE * 2 * 2
INCBIN	"gfx/pokemon/igglybuff/normal.gbcpal", middle_colors
INCLUDE "gfx/pokemon/igglybuff/shiny.pal"
INCBIN	"gfx/pokemon/igglybuff_beta/normal.gbcpal", middle_colors
INCLUDE "gfx/pokemon/dmg_shiny.pal"
	assert_table_length NUM_IGGLYBUFF_FORMS

JigglypuffPalettes:
	; 2 middle palettes, normal and shiny, with 2 colors each
	table_width COLOR_SIZE * 2 * 2
INCBIN	"gfx/pokemon/jigglypuff/normal.gbcpal", middle_colors
INCLUDE "gfx/pokemon/jigglypuff/shiny.pal"
INCBIN	"gfx/pokemon/jigglypuff_rb/normal.gbcpal", middle_colors
INCLUDE "gfx/pokemon/dmg_shiny.pal"
	assert_table_length NUM_JIGGLYPUFF_FORMS

WigglytuffPalettes:
	; 2 middle palettes, normal and shiny, with 2 colors each
	table_width COLOR_SIZE * 2 * 2
INCBIN	"gfx/pokemon/wigglytuff/normal.gbcpal", middle_colors
INCLUDE "gfx/pokemon/wigglytuff/shiny.pal"
INCBIN	"gfx/pokemon/wigglytuff_rb/normal.gbcpal", middle_colors
INCLUDE "gfx/pokemon/dmg_shiny.pal"
	assert_table_length NUM_WIGGLYTUFF_FORMS

NidoranMPalettes:
	; 2 middle palettes, normal and shiny, with 2 colors each
	table_width COLOR_SIZE * 2 * 2
INCBIN	"gfx/pokemon/nidoran_m/normal.gbcpal", middle_colors
INCLUDE "gfx/pokemon/nidoran_m/shiny.pal"
INCBIN	"gfx/pokemon/nidoran_m_rb/normal.gbcpal", middle_colors
INCLUDE "gfx/pokemon/dmg_shiny.pal"
	assert_table_length NUM_NIDORAN_M_FORMS

NidorinoPalettes:
	; 2 middle palettes, normal and shiny, with 2 colors each
	table_width COLOR_SIZE * 2 * 2
INCBIN	"gfx/pokemon/nidorino/normal.gbcpal", middle_colors
INCLUDE "gfx/pokemon/nidorino/shiny.pal"
INCBIN	"gfx/pokemon/nidorino_rb/normal.gbcpal", middle_colors
INCLUDE "gfx/pokemon/dmg_shiny.pal"
	assert_table_length NUM_NIDORINO_FORMS

NidokingPalettes:
	; 2 middle palettes, normal and shiny, with 2 colors each
	table_width COLOR_SIZE * 2 * 2
INCBIN	"gfx/pokemon/nidoking/normal.gbcpal", middle_colors
INCLUDE "gfx/pokemon/nidoking/shiny.pal"
INCBIN	"gfx/pokemon/nidoking_rb/normal.gbcpal", middle_colors
INCLUDE "gfx/pokemon/dmg_shiny.pal"
	assert_table_length NUM_NIDOKING_FORMS

NidoranFPalettes:
	; 2 middle palettes, normal and shiny, with 2 colors each
	table_width COLOR_SIZE * 2 * 2
INCBIN	"gfx/pokemon/nidoran_f/normal.gbcpal", middle_colors
INCLUDE "gfx/pokemon/nidoran_f/shiny.pal"
INCBIN	"gfx/pokemon/nidoran_f_rb/normal.gbcpal", middle_colors
INCLUDE "gfx/pokemon/dmg_shiny.pal"
	assert_table_length NUM_NIDORAN_F_FORMS

NidorinaPalettes:
	; 2 middle palettes, normal and shiny, with 2 colors each
	table_width COLOR_SIZE * 2 * 2
INCBIN	"gfx/pokemon/nidorina/normal.gbcpal", middle_colors
INCLUDE "gfx/pokemon/nidorina/shiny.pal"
INCBIN	"gfx/pokemon/nidorina_rb/normal.gbcpal", middle_colors
INCLUDE "gfx/pokemon/dmg_shiny.pal"
	assert_table_length NUM_NIDORINA_FORMS

NidoqueenPalettes:
	; 2 middle palettes, normal and shiny, with 2 colors each
	table_width COLOR_SIZE * 2 * 2
INCBIN	"gfx/pokemon/nidoqueen/normal.gbcpal", middle_colors
INCLUDE "gfx/pokemon/nidoqueen/shiny.pal"
INCBIN	"gfx/pokemon/nidoqueen_rb/normal.gbcpal", middle_colors
INCLUDE "gfx/pokemon/dmg_shiny.pal"
	assert_table_length NUM_NIDOQUEEN_FORMS

ZubatPalettes:
	; 3 middle palettes, normal and shiny, with 2 colors each
	table_width COLOR_SIZE * 2 * 2
INCBIN	"gfx/pokemon/zubat/normal.gbcpal", middle_colors
INCLUDE "gfx/pokemon/zubat/shiny.pal"
INCBIN	"gfx/pokemon/zubat/normal.gbcpal", middle_colors ; looks plain
INCLUDE "gfx/pokemon/zubat/shiny.pal"
INCBIN	"gfx/pokemon/zubat_rb/normal.gbcpal", middle_colors
INCLUDE "gfx/pokemon/dmg_shiny.pal"
	assert_table_length NUM_ZUBAT_FORMS

GeodudePalettes:
	; 2 middle palettes, normal and shiny, with 2 colors each
	table_width COLOR_SIZE * 2 * 2
INCBIN	"gfx/pokemon/geodude/normal.gbcpal", middle_colors
INCLUDE "gfx/pokemon/geodude/shiny.pal"
INCBIN	"gfx/pokemon/geodude_rb/normal.gbcpal", middle_colors
INCLUDE "gfx/pokemon/dmg_shiny.pal"
	assert_table_length NUM_GEODUDE_FORMS

GravelerPalettes:
	; 2 middle palettes, normal and shiny, with 2 colors each
	table_width COLOR_SIZE * 2 * 2
INCBIN	"gfx/pokemon/graveler/normal.gbcpal", middle_colors
INCLUDE "gfx/pokemon/graveler/shiny.pal"
INCBIN	"gfx/pokemon/graveler_rb/normal.gbcpal", middle_colors
INCLUDE "gfx/pokemon/dmg_shiny.pal"
	assert_table_length NUM_GRAVELER_FORMS

GolemPalettes:
	; 2 middle palettes, normal and shiny, with 2 colors each
	table_width COLOR_SIZE * 2 * 2
INCBIN	"gfx/pokemon/golem/normal.gbcpal", middle_colors
INCLUDE "gfx/pokemon/golem/shiny.pal"
INCBIN	"gfx/pokemon/golem_rb/normal.gbcpal", middle_colors
INCLUDE "gfx/pokemon/dmg_shiny.pal"
	assert_table_length NUM_GOLEM_FORMS

ShellderPalettes:
	; 2 middle palettes, normal and shiny, with 2 colors each
	table_width COLOR_SIZE * 2 * 2
INCBIN	"gfx/pokemon/shellder/normal.gbcpal", middle_colors
INCLUDE "gfx/pokemon/shellder/shiny.pal"
INCBIN	"gfx/pokemon/shellder_rb/normal.gbcpal", middle_colors
INCLUDE "gfx/pokemon/dmg_shiny.pal"
	assert_table_length NUM_SHELLDER_FORMS

CloysterPalettes:
	; 2 middle palettes, normal and shiny, with 2 colors each
	table_width COLOR_SIZE * 2 * 2
INCBIN	"gfx/pokemon/cloyster/normal.gbcpal", middle_colors
INCLUDE "gfx/pokemon/cloyster/shiny.pal"
INCBIN	"gfx/pokemon/cloyster_rb/normal.gbcpal", middle_colors
INCLUDE "gfx/pokemon/dmg_shiny.pal"
	assert_table_length NUM_CLOYSTER_FORMS

GastlyPalettes:
	; 2 middle palettes, normal and shiny, with 2 colors each
	table_width COLOR_SIZE * 2 * 2
INCBIN	"gfx/pokemon/gastly/normal.gbcpal", middle_colors
INCLUDE "gfx/pokemon/gastly/shiny.pal"
INCBIN	"gfx/pokemon/gastly_rb/normal.gbcpal", middle_colors
INCLUDE "gfx/pokemon/dmg_shiny.pal"
	assert_table_length NUM_GASTLY_FORMS

HaunterPalettes:
	; 2 middle palettes, normal and shiny, with 2 colors each
	table_width COLOR_SIZE * 2 * 2
INCBIN	"gfx/pokemon/haunter/normal.gbcpal", middle_colors
INCLUDE "gfx/pokemon/haunter/shiny.pal"
INCBIN	"gfx/pokemon/haunter_rb/normal.gbcpal", middle_colors
INCLUDE "gfx/pokemon/dmg_shiny.pal"
	assert_table_length NUM_HAUNTER_FORMS

GengarPalettes:
	; 2 middle palettes, normal and shiny, with 2 colors each
	table_width COLOR_SIZE * 2 * 2
INCBIN	"gfx/pokemon/gengar/normal.gbcpal", middle_colors
INCLUDE "gfx/pokemon/gengar/shiny.pal"
INCBIN	"gfx/pokemon/gengar_rb/normal.gbcpal", middle_colors
INCLUDE "gfx/pokemon/dmg_shiny.pal"
	assert_table_length NUM_GENGAR_FORMS

KoffingPalettes:
	; 3 middle palettes, normal and shiny, with 2 colors each
	table_width COLOR_SIZE * 2 * 2
INCBIN	"gfx/pokemon/koffing/normal.gbcpal", middle_colors
INCLUDE "gfx/pokemon/koffing/shiny.pal"
INCBIN	"gfx/pokemon/koffing/normal.gbcpal", middle_colors ; looks plain
INCLUDE "gfx/pokemon/koffing/shiny.pal"
INCBIN	"gfx/pokemon/koffing_rb/normal.gbcpal", middle_colors
INCLUDE "gfx/pokemon/dmg_shiny.pal"
	assert_table_length NUM_KOFFING_FORMS

WeezingPalettes:
	; 3 middle palettes, normal and shiny, with 2 colors each
	table_width COLOR_SIZE * 2 * 2
INCBIN	"gfx/pokemon/weezing/normal.gbcpal", middle_colors
INCLUDE "gfx/pokemon/weezing/shiny.pal"
INCBIN	"gfx/pokemon/weezing/normal.gbcpal", middle_colors ; the Rocket form is drawn in Weezing's colours
INCLUDE "gfx/pokemon/weezing/shiny.pal"
INCBIN	"gfx/pokemon/weezing_rb/normal.gbcpal", middle_colors
INCLUDE "gfx/pokemon/dmg_shiny.pal"
	assert_table_length NUM_WEEZING_FORMS

HorseaPalettes:
	; 2 middle palettes, normal and shiny, with 2 colors each
	table_width COLOR_SIZE * 2 * 2
INCBIN	"gfx/pokemon/horsea/normal.gbcpal", middle_colors
INCLUDE "gfx/pokemon/horsea/shiny.pal"
INCBIN	"gfx/pokemon/horsea_rb/normal.gbcpal", middle_colors
INCLUDE "gfx/pokemon/dmg_shiny.pal"
	assert_table_length NUM_HORSEA_FORMS

SeadraPalettes:
	; 2 middle palettes, normal and shiny, with 2 colors each
	table_width COLOR_SIZE * 2 * 2
INCBIN	"gfx/pokemon/seadra/normal.gbcpal", middle_colors
INCLUDE "gfx/pokemon/seadra/shiny.pal"
INCBIN	"gfx/pokemon/seadra_rb/normal.gbcpal", middle_colors
INCLUDE "gfx/pokemon/dmg_shiny.pal"
	assert_table_length NUM_SEADRA_FORMS

KingdraPalettes:
	; 2 middle palettes, normal and shiny, with 2 colors each
	table_width COLOR_SIZE * 2 * 2
INCBIN	"gfx/pokemon/kingdra/normal.gbcpal", middle_colors
INCLUDE "gfx/pokemon/kingdra/shiny.pal"
INCBIN	"gfx/pokemon/kingdra_beta/normal.gbcpal", middle_colors
INCLUDE "gfx/pokemon/dmg_shiny.pal"
	assert_table_length NUM_KINGDRA_FORMS

PsyduckPalettes:
	; 2 middle palettes, normal and shiny, with 2 colors each
	table_width COLOR_SIZE * 2 * 2
INCBIN	"gfx/pokemon/psyduck/normal.gbcpal", middle_colors
INCLUDE "gfx/pokemon/psyduck/shiny.pal"
INCBIN	"gfx/pokemon/psyduck_rb/normal.gbcpal", middle_colors
INCLUDE "gfx/pokemon/dmg_shiny.pal"
	assert_table_length NUM_PSYDUCK_FORMS

GolduckPalettes:
	; 2 middle palettes, normal and shiny, with 2 colors each
	table_width COLOR_SIZE * 2 * 2
INCBIN	"gfx/pokemon/golduck/normal.gbcpal", middle_colors
INCLUDE "gfx/pokemon/golduck/shiny.pal"
INCBIN	"gfx/pokemon/golduck_rb/normal.gbcpal", middle_colors
INCLUDE "gfx/pokemon/dmg_shiny.pal"
	assert_table_length NUM_GOLDUCK_FORMS

MagikarpPalettes:
	; 4 middle palettes, normal and shiny, with 2 colors each
	table_width COLOR_SIZE * 2 * 2
INCBIN	"gfx/pokemon/magikarp/normal.gbcpal", middle_colors
INCLUDE "gfx/pokemon/magikarp/shiny.pal"
INCBIN	"gfx/pokemon/magikarp/normal.gbcpal", middle_colors ; the XS form is drawn in Magikarp's colours
INCLUDE "gfx/pokemon/magikarp/shiny.pal"
INCBIN	"gfx/pokemon/magikarp/normal.gbcpal", middle_colors ; the XL form is drawn in Magikarp's colours
INCLUDE "gfx/pokemon/magikarp/shiny.pal"
INCBIN	"gfx/pokemon/magikarp_rb/normal.gbcpal", middle_colors
INCLUDE "gfx/pokemon/dmg_shiny.pal"
	assert_table_length NUM_MAGIKARP_FORMS

GyaradosPalettes:
	; 4 middle palettes, normal and shiny, with 2 colors each
	table_width COLOR_SIZE * 2 * 2
INCBIN	"gfx/pokemon/gyarados/normal.gbcpal", middle_colors
INCLUDE "gfx/pokemon/gyarados/shiny.pal"
INCBIN	"gfx/pokemon/gyarados/normal.gbcpal", middle_colors ; looks plain
INCLUDE "gfx/pokemon/gyarados/shiny.pal"
INCBIN	"gfx/pokemon/gyarados/normal.gbcpal", middle_colors ; looks plain
INCLUDE "gfx/pokemon/gyarados/shiny.pal"
INCBIN	"gfx/pokemon/gyarados_rb/normal.gbcpal", middle_colors
INCLUDE "gfx/pokemon/dmg_shiny.pal"
	assert_table_length NUM_GYARADOS_FORMS

StaryuPalettes:
	; 2 middle palettes, normal and shiny, with 2 colors each
	table_width COLOR_SIZE * 2 * 2
INCBIN	"gfx/pokemon/staryu/normal.gbcpal", middle_colors
INCLUDE "gfx/pokemon/staryu/shiny.pal"
INCBIN	"gfx/pokemon/staryu_rb/normal.gbcpal", middle_colors
INCLUDE "gfx/pokemon/dmg_shiny.pal"
	assert_table_length NUM_STARYU_FORMS

StarmiePalettes:
	; 2 middle palettes, normal and shiny, with 2 colors each
	table_width COLOR_SIZE * 2 * 2
INCBIN	"gfx/pokemon/starmie/normal.gbcpal", middle_colors
INCLUDE "gfx/pokemon/starmie/shiny.pal"
INCBIN	"gfx/pokemon/starmie_rb/normal.gbcpal", middle_colors
INCLUDE "gfx/pokemon/dmg_shiny.pal"
	assert_table_length NUM_STARMIE_FORMS

AerodactylPalettes:
	; 2 middle palettes, normal and shiny, with 2 colors each
	table_width COLOR_SIZE * 2 * 2
INCBIN	"gfx/pokemon/aerodactyl/normal.gbcpal", middle_colors
INCLUDE "gfx/pokemon/aerodactyl/shiny.pal"
INCBIN	"gfx/pokemon/aerodactyl_rb/normal.gbcpal", middle_colors
INCLUDE "gfx/pokemon/dmg_shiny.pal"
	assert_table_length NUM_AERODACTYL_FORMS

RhyhornPalettes:
	; 2 middle palettes, normal and shiny, with 2 colors each
	table_width COLOR_SIZE * 2 * 2
INCBIN	"gfx/pokemon/rhyhorn/normal.gbcpal", middle_colors
INCLUDE "gfx/pokemon/rhyhorn/shiny.pal"
INCBIN	"gfx/pokemon/rhyhorn_rb/normal.gbcpal", middle_colors
INCLUDE "gfx/pokemon/dmg_shiny.pal"
	assert_table_length NUM_RHYHORN_FORMS

RhydonPalettes:
	; 2 middle palettes, normal and shiny, with 2 colors each
	table_width COLOR_SIZE * 2 * 2
INCBIN	"gfx/pokemon/rhydon/normal.gbcpal", middle_colors
INCLUDE "gfx/pokemon/rhydon/shiny.pal"
INCBIN	"gfx/pokemon/rhydon_rb/normal.gbcpal", middle_colors
INCLUDE "gfx/pokemon/dmg_shiny.pal"
	assert_table_length NUM_RHYDON_FORMS

KangaskhanPalettes:
	; 2 middle palettes, normal and shiny, with 2 colors each
	table_width COLOR_SIZE * 2 * 2
INCBIN	"gfx/pokemon/kangaskhan/normal.gbcpal", middle_colors
INCLUDE "gfx/pokemon/kangaskhan/shiny.pal"
INCBIN	"gfx/pokemon/kangaskhan_rb/normal.gbcpal", middle_colors
INCLUDE "gfx/pokemon/dmg_shiny.pal"
	assert_table_length NUM_KANGASKHAN_FORMS

VenonatPalettes:
	; 2 middle palettes, normal and shiny, with 2 colors each
	table_width COLOR_SIZE * 2 * 2
INCBIN	"gfx/pokemon/venonat/normal.gbcpal", middle_colors
INCLUDE "gfx/pokemon/venonat/shiny.pal"
INCBIN	"gfx/pokemon/venonat_rb/normal.gbcpal", middle_colors
INCLUDE "gfx/pokemon/dmg_shiny.pal"
	assert_table_length NUM_VENONAT_FORMS

VenomothPalettes:
	; 2 middle palettes, normal and shiny, with 2 colors each
	table_width COLOR_SIZE * 2 * 2
INCBIN	"gfx/pokemon/venomoth/normal.gbcpal", middle_colors
INCLUDE "gfx/pokemon/venomoth/shiny.pal"
INCBIN	"gfx/pokemon/venomoth_rb/normal.gbcpal", middle_colors
INCLUDE "gfx/pokemon/dmg_shiny.pal"
	assert_table_length NUM_VENOMOTH_FORMS

LaprasPalettes:
	; 2 middle palettes, normal and shiny, with 2 colors each
	table_width COLOR_SIZE * 2 * 2
INCBIN	"gfx/pokemon/lapras/normal.gbcpal", middle_colors
INCLUDE "gfx/pokemon/lapras/shiny.pal"
INCBIN	"gfx/pokemon/lapras_rb/normal.gbcpal", middle_colors
INCLUDE "gfx/pokemon/dmg_shiny.pal"
	assert_table_length NUM_LAPRAS_FORMS

FarfetchDPalettes:
	; 2 middle palettes, normal and shiny, with 2 colors each
	table_width COLOR_SIZE * 2 * 2
INCBIN	"gfx/pokemon/farfetch_d/normal.gbcpal", middle_colors
INCLUDE "gfx/pokemon/farfetch_d/shiny.pal"
INCBIN	"gfx/pokemon/farfetch_d_rb/normal.gbcpal", middle_colors
INCLUDE "gfx/pokemon/dmg_shiny.pal"
	assert_table_length NUM_FARFETCH_D_FORMS

CubonePalettes:
	; 2 middle palettes, normal and shiny, with 2 colors each
	table_width COLOR_SIZE * 2 * 2
INCBIN	"gfx/pokemon/cubone/normal.gbcpal", middle_colors
INCLUDE "gfx/pokemon/cubone/shiny.pal"
INCBIN	"gfx/pokemon/cubone_rb/normal.gbcpal", middle_colors
INCLUDE "gfx/pokemon/dmg_shiny.pal"
	assert_table_length NUM_CUBONE_FORMS

MarowakPalettes:
	; 2 middle palettes, normal and shiny, with 2 colors each
	table_width COLOR_SIZE * 2 * 2
INCBIN	"gfx/pokemon/marowak/normal.gbcpal", middle_colors
INCLUDE "gfx/pokemon/marowak/shiny.pal"
INCBIN	"gfx/pokemon/marowak_rb/normal.gbcpal", middle_colors
INCLUDE "gfx/pokemon/dmg_shiny.pal"
	assert_table_length NUM_MAROWAK_FORMS

ExeggcutePalettes:
	; 2 middle palettes, normal and shiny, with 2 colors each
	table_width COLOR_SIZE * 2 * 2
INCBIN	"gfx/pokemon/exeggcute/normal.gbcpal", middle_colors
INCLUDE "gfx/pokemon/exeggcute/shiny.pal"
INCBIN	"gfx/pokemon/exeggcute_rb/normal.gbcpal", middle_colors
INCLUDE "gfx/pokemon/dmg_shiny.pal"
	assert_table_length NUM_EXEGGCUTE_FORMS

ExeggutorPalettes:
	; 2 middle palettes, normal and shiny, with 2 colors each
	table_width COLOR_SIZE * 2 * 2
INCBIN	"gfx/pokemon/exeggutor/normal.gbcpal", middle_colors
INCLUDE "gfx/pokemon/exeggutor/shiny.pal"
INCBIN	"gfx/pokemon/exeggutor_rb/normal.gbcpal", middle_colors
INCLUDE "gfx/pokemon/dmg_shiny.pal"
	assert_table_length NUM_EXEGGUTOR_FORMS

DratiniPalettes:
	; 2 middle palettes, normal and shiny, with 2 colors each
	table_width COLOR_SIZE * 2 * 2
INCBIN	"gfx/pokemon/dratini/normal.gbcpal", middle_colors
INCLUDE "gfx/pokemon/dratini/shiny.pal"
INCBIN	"gfx/pokemon/dratini_rb/normal.gbcpal", middle_colors
INCLUDE "gfx/pokemon/dmg_shiny.pal"
	assert_table_length NUM_DRATINI_FORMS

DragonairPalettes:
	; 2 middle palettes, normal and shiny, with 2 colors each
	table_width COLOR_SIZE * 2 * 2
INCBIN	"gfx/pokemon/dragonair/normal.gbcpal", middle_colors
INCLUDE "gfx/pokemon/dragonair/shiny.pal"
INCBIN	"gfx/pokemon/dragonair_rb/normal.gbcpal", middle_colors
INCLUDE "gfx/pokemon/dmg_shiny.pal"
	assert_table_length NUM_DRAGONAIR_FORMS

DragonitePalettes:
	; 2 middle palettes, normal and shiny, with 2 colors each
	table_width COLOR_SIZE * 2 * 2
INCBIN	"gfx/pokemon/dragonite/normal.gbcpal", middle_colors
INCLUDE "gfx/pokemon/dragonite/shiny.pal"
INCBIN	"gfx/pokemon/dragonite_rb/normal.gbcpal", middle_colors
INCLUDE "gfx/pokemon/dmg_shiny.pal"
	assert_table_length NUM_DRAGONITE_FORMS

PichuPalettes:
	; 4 middle palettes, normal and shiny, with 2 colors each
	table_width COLOR_SIZE * 2 * 2
INCBIN	"gfx/pokemon/pichu/normal.gbcpal", middle_colors
INCLUDE "gfx/pokemon/pichu/shiny.pal"
INCBIN	"gfx/pokemon/pichu/normal.gbcpal", middle_colors ; looks plain
INCLUDE "gfx/pokemon/pichu/shiny.pal"
INCBIN	"gfx/pokemon/pichu/normal.gbcpal", middle_colors ; looks plain
INCLUDE "gfx/pokemon/pichu/shiny.pal"
INCBIN	"gfx/pokemon/pichu_beta/normal.gbcpal", middle_colors
INCLUDE "gfx/pokemon/dmg_shiny.pal"
	assert_table_length NUM_PICHU_FORMS

RaichuPalettes:
	; 4 middle palettes, normal and shiny, with 2 colors each
	table_width COLOR_SIZE * 2 * 2
INCBIN	"gfx/pokemon/raichu/normal.gbcpal", middle_colors
INCLUDE "gfx/pokemon/raichu/shiny.pal"
INCBIN	"gfx/pokemon/raichu/normal.gbcpal", middle_colors ; looks plain
INCLUDE "gfx/pokemon/raichu/shiny.pal"
INCBIN	"gfx/pokemon/raichu/normal.gbcpal", middle_colors ; looks plain
INCLUDE "gfx/pokemon/raichu/shiny.pal"
INCBIN	"gfx/pokemon/raichu_rb/normal.gbcpal", middle_colors
INCLUDE "gfx/pokemon/dmg_shiny.pal"
	assert_table_length NUM_RAICHU_FORMS

TeddiursaPalettes:
	; 2 middle palettes, normal and shiny, with 2 colors each
	table_width COLOR_SIZE * 2 * 2
INCBIN	"gfx/pokemon/teddiursa/normal.gbcpal", middle_colors
INCLUDE "gfx/pokemon/teddiursa/shiny.pal"
INCBIN	"gfx/pokemon/teddiursa_circus/normal.gbcpal", middle_colors
INCLUDE "gfx/pokemon/teddiursa/shiny.pal"
	assert_table_length NUM_TEDDIURSA_FORMS

UrsaringPalettes:
	; 2 middle palettes, normal and shiny, with 2 colors each
	table_width COLOR_SIZE * 2 * 2
INCBIN	"gfx/pokemon/ursaring/normal.gbcpal", middle_colors
INCLUDE "gfx/pokemon/ursaring/shiny.pal"
INCBIN	"gfx/pokemon/ursaring_circus/normal.gbcpal", middle_colors
INCLUDE "gfx/pokemon/ursaring/shiny.pal"
	assert_table_length NUM_URSARING_FORMS

SuicunePalettes:
	; 2 middle palettes, normal and shiny, with 2 colors each
	table_width COLOR_SIZE * 2 * 2
INCBIN	"gfx/pokemon/suicune/normal.gbcpal", middle_colors
INCLUDE "gfx/pokemon/suicune/shiny.pal"
INCBIN	"gfx/pokemon/suicune_ditto/normal.gbcpal", middle_colors ; built from the front alone, see the Makefile
INCLUDE "gfx/pokemon/suicune_ditto/shiny.pal"
	assert_table_length NUM_SUICUNE_FORMS

TogepiPalettes:
	; 2 middle palettes, normal and shiny, with 2 colors each
	table_width COLOR_SIZE * 2 * 2
INCBIN	"gfx/pokemon/togepi/normal.gbcpal", middle_colors
INCLUDE "gfx/pokemon/togepi/shiny.pal"
INCBIN	"gfx/pokemon/togepi_elekid/normal.gbcpal", middle_colors
INCLUDE "gfx/pokemon/togepi_elekid/shiny.pal"
	assert_table_length NUM_TOGEPI_FORMS

TogeticPalettes:
	; 2 middle palettes, normal and shiny, with 2 colors each
	table_width COLOR_SIZE * 2 * 2
INCBIN	"gfx/pokemon/togetic/normal.gbcpal", middle_colors
INCLUDE "gfx/pokemon/togetic/shiny.pal"
INCBIN	"gfx/pokemon/togetic_elekid/normal.gbcpal", middle_colors
INCLUDE "gfx/pokemon/togetic_elekid/shiny.pal"
	assert_table_length NUM_TOGETIC_FORMS

CleffaPalettes:
	; 2 middle palettes, normal and shiny, with 2 colors each
	table_width COLOR_SIZE * 2 * 2
INCBIN	"gfx/pokemon/cleffa/normal.gbcpal", middle_colors
INCLUDE "gfx/pokemon/cleffa/shiny.pal"
INCBIN	"gfx/pokemon/cleffa_beta/normal.gbcpal", middle_colors
INCLUDE "gfx/pokemon/dmg_shiny.pal"
	assert_table_length NUM_CLEFFA_FORMS

ClefairyPalettes:
	; 2 middle palettes, normal and shiny, with 2 colors each
	table_width COLOR_SIZE * 2 * 2
INCBIN	"gfx/pokemon/clefairy/normal.gbcpal", middle_colors
INCLUDE "gfx/pokemon/clefairy/shiny.pal"
INCBIN	"gfx/pokemon/clefairy_rb/normal.gbcpal", middle_colors
INCLUDE "gfx/pokemon/dmg_shiny.pal"
	assert_table_length NUM_CLEFAIRY_FORMS

ClefablePalettes:
	; 2 middle palettes, normal and shiny, with 2 colors each
	table_width COLOR_SIZE * 2 * 2
INCBIN	"gfx/pokemon/clefable/normal.gbcpal", middle_colors
INCLUDE "gfx/pokemon/clefable/shiny.pal"
INCBIN	"gfx/pokemon/clefable_rb/normal.gbcpal", middle_colors
INCLUDE "gfx/pokemon/dmg_shiny.pal"
	assert_table_length NUM_CLEFABLE_FORMS

SmoochumPalettes:
	; 2 middle palettes, normal and shiny, with 2 colors each
	table_width COLOR_SIZE * 2 * 2
INCBIN	"gfx/pokemon/smoochum/normal.gbcpal", middle_colors
INCLUDE "gfx/pokemon/smoochum/shiny.pal"
INCBIN	"gfx/pokemon/smoochum_beta/normal.gbcpal", middle_colors
INCLUDE "gfx/pokemon/dmg_shiny.pal"
	assert_table_length NUM_SMOOCHUM_FORMS

JynxPalettes:
	; 2 middle palettes, normal and shiny, with 2 colors each
	table_width COLOR_SIZE * 2 * 2
INCBIN	"gfx/pokemon/jynx/normal.gbcpal", middle_colors
INCLUDE "gfx/pokemon/jynx/shiny.pal"
INCBIN	"gfx/pokemon/jynx_rb/normal.gbcpal", middle_colors
INCLUDE "gfx/pokemon/dmg_shiny.pal"
	assert_table_length NUM_JYNX_FORMS

MagbyPalettes:
	; 2 middle palettes, normal and shiny, with 2 colors each
	table_width COLOR_SIZE * 2 * 2
INCBIN	"gfx/pokemon/magby/normal.gbcpal", middle_colors
INCLUDE "gfx/pokemon/magby/shiny.pal"
INCBIN	"gfx/pokemon/magby_beta/normal.gbcpal", middle_colors
INCLUDE "gfx/pokemon/dmg_shiny.pal"
	assert_table_length NUM_MAGBY_FORMS

MagmarPalettes:
	; 2 middle palettes, normal and shiny, with 2 colors each
	table_width COLOR_SIZE * 2 * 2
INCBIN	"gfx/pokemon/magmar/normal.gbcpal", middle_colors
INCLUDE "gfx/pokemon/magmar/shiny.pal"
INCBIN	"gfx/pokemon/magmar_rb/normal.gbcpal", middle_colors
INCLUDE "gfx/pokemon/dmg_shiny.pal"
	assert_table_length NUM_MAGMAR_FORMS

ElekidPalettes:
	; 2 middle palettes, normal and shiny, with 2 colors each
	table_width COLOR_SIZE * 2 * 2
INCBIN	"gfx/pokemon/elekid/normal.gbcpal", middle_colors
INCLUDE "gfx/pokemon/elekid/shiny.pal"
INCBIN	"gfx/pokemon/elekid_beta/normal.gbcpal", middle_colors
INCLUDE "gfx/pokemon/dmg_shiny.pal"
	assert_table_length NUM_ELEKID_FORMS

ElectabuzzPalettes:
	; 2 middle palettes, normal and shiny, with 2 colors each
	table_width COLOR_SIZE * 2 * 2
INCBIN	"gfx/pokemon/electabuzz/normal.gbcpal", middle_colors
INCLUDE "gfx/pokemon/electabuzz/shiny.pal"
INCBIN	"gfx/pokemon/electabuzz_rb/normal.gbcpal", middle_colors
INCLUDE "gfx/pokemon/dmg_shiny.pal"
	assert_table_length NUM_ELECTABUZZ_FORMS

TyroguePalettes:
	; 2 middle palettes, normal and shiny, with 2 colors each
	table_width COLOR_SIZE * 2 * 2
INCBIN	"gfx/pokemon/tyrogue/normal.gbcpal", middle_colors
INCLUDE "gfx/pokemon/tyrogue/shiny.pal"
INCBIN	"gfx/pokemon/tyrogue_beta/normal.gbcpal", middle_colors
INCLUDE "gfx/pokemon/dmg_shiny.pal"
	assert_table_length NUM_TYROGUE_FORMS

HitmonleePalettes:
	; 2 middle palettes, normal and shiny, with 2 colors each
	table_width COLOR_SIZE * 2 * 2
INCBIN	"gfx/pokemon/hitmonlee/normal.gbcpal", middle_colors
INCLUDE "gfx/pokemon/hitmonlee/shiny.pal"
INCBIN	"gfx/pokemon/hitmonlee_rb/normal.gbcpal", middle_colors
INCLUDE "gfx/pokemon/dmg_shiny.pal"
	assert_table_length NUM_HITMONLEE_FORMS

HitmonchanPalettes:
	; 2 middle palettes, normal and shiny, with 2 colors each
	table_width COLOR_SIZE * 2 * 2
INCBIN	"gfx/pokemon/hitmonchan/normal.gbcpal", middle_colors
INCLUDE "gfx/pokemon/hitmonchan/shiny.pal"
INCBIN	"gfx/pokemon/hitmonchan_rb/normal.gbcpal", middle_colors
INCLUDE "gfx/pokemon/dmg_shiny.pal"
	assert_table_length NUM_HITMONCHAN_FORMS

HitmontopPalettes:
	; 2 middle palettes, normal and shiny, with 2 colors each
	table_width COLOR_SIZE * 2 * 2
INCBIN	"gfx/pokemon/hitmontop/normal.gbcpal", middle_colors
INCLUDE "gfx/pokemon/hitmontop/shiny.pal"
INCBIN	"gfx/pokemon/hitmontop_beta/normal.gbcpal", middle_colors
INCLUDE "gfx/pokemon/dmg_shiny.pal"
	assert_table_length NUM_HITMONTOP_FORMS

BulbasaurPalettes:
	; 2 middle palettes, normal and shiny, with 2 colors each
	table_width COLOR_SIZE * 2 * 2
INCBIN	"gfx/pokemon/bulbasaur/normal.gbcpal", middle_colors
INCLUDE "gfx/pokemon/bulbasaur/shiny.pal"
INCBIN	"gfx/pokemon/bulbasaur_rb/normal.gbcpal", middle_colors
INCLUDE "gfx/pokemon/dmg_shiny.pal"
	assert_table_length NUM_BULBASAUR_FORMS

IvysaurPalettes:
	; 2 middle palettes, normal and shiny, with 2 colors each
	table_width COLOR_SIZE * 2 * 2
INCBIN	"gfx/pokemon/ivysaur/normal.gbcpal", middle_colors
INCLUDE "gfx/pokemon/ivysaur/shiny.pal"
INCBIN	"gfx/pokemon/ivysaur_rb/normal.gbcpal", middle_colors
INCLUDE "gfx/pokemon/dmg_shiny.pal"
	assert_table_length NUM_IVYSAUR_FORMS

VenusaurPalettes:
	; 2 middle palettes, normal and shiny, with 2 colors each
	table_width COLOR_SIZE * 2 * 2
INCBIN	"gfx/pokemon/venusaur/normal.gbcpal", middle_colors
INCLUDE "gfx/pokemon/venusaur/shiny.pal"
INCBIN	"gfx/pokemon/venusaur_rb/normal.gbcpal", middle_colors
INCLUDE "gfx/pokemon/dmg_shiny.pal"
	assert_table_length NUM_VENUSAUR_FORMS

CharmanderPalettes:
	; 3 middle palettes, normal and shiny, with 2 colors each
	table_width COLOR_SIZE * 2 * 2
INCBIN	"gfx/pokemon/charmander/normal.gbcpal", middle_colors
INCLUDE "gfx/pokemon/charmander/shiny.pal"
INCBIN	"gfx/pokemon/charmander/normal.gbcpal", middle_colors ; looks plain
INCLUDE "gfx/pokemon/charmander/shiny.pal"
INCBIN	"gfx/pokemon/charmander_rb/normal.gbcpal", middle_colors
INCLUDE "gfx/pokemon/dmg_shiny.pal"
	assert_table_length NUM_CHARMANDER_FORMS

SquirtlePalettes:
	; 2 middle palettes, normal and shiny, with 2 colors each
	table_width COLOR_SIZE * 2 * 2
INCBIN	"gfx/pokemon/squirtle/normal.gbcpal", middle_colors
INCLUDE "gfx/pokemon/squirtle/shiny.pal"
INCBIN	"gfx/pokemon/squirtle_rb/normal.gbcpal", middle_colors
INCLUDE "gfx/pokemon/dmg_shiny.pal"
	assert_table_length NUM_SQUIRTLE_FORMS

WartortlePalettes:
	; 2 middle palettes, normal and shiny, with 2 colors each
	table_width COLOR_SIZE * 2 * 2
INCBIN	"gfx/pokemon/wartortle/normal.gbcpal", middle_colors
INCLUDE "gfx/pokemon/wartortle/shiny.pal"
INCBIN	"gfx/pokemon/wartortle_rb/normal.gbcpal", middle_colors
INCLUDE "gfx/pokemon/dmg_shiny.pal"
	assert_table_length NUM_WARTORTLE_FORMS

BlastoisePalettes:
	; 2 middle palettes, normal and shiny, with 2 colors each
	table_width COLOR_SIZE * 2 * 2
INCBIN	"gfx/pokemon/blastoise/normal.gbcpal", middle_colors
INCLUDE "gfx/pokemon/blastoise/shiny.pal"
INCBIN	"gfx/pokemon/blastoise_rb/normal.gbcpal", middle_colors
INCLUDE "gfx/pokemon/dmg_shiny.pal"
	assert_table_length NUM_BLASTOISE_FORMS

CaterpiePalettes:
	; 2 middle palettes, normal and shiny, with 2 colors each
	table_width COLOR_SIZE * 2 * 2
INCBIN	"gfx/pokemon/caterpie/normal.gbcpal", middle_colors
INCLUDE "gfx/pokemon/caterpie/shiny.pal"
INCBIN	"gfx/pokemon/caterpie_rb/normal.gbcpal", middle_colors
INCLUDE "gfx/pokemon/dmg_shiny.pal"
	assert_table_length NUM_CATERPIE_FORMS

MetapodPalettes:
	; 2 middle palettes, normal and shiny, with 2 colors each
	table_width COLOR_SIZE * 2 * 2
INCBIN	"gfx/pokemon/metapod/normal.gbcpal", middle_colors
INCLUDE "gfx/pokemon/metapod/shiny.pal"
INCBIN	"gfx/pokemon/metapod_rb/normal.gbcpal", middle_colors
INCLUDE "gfx/pokemon/dmg_shiny.pal"
	assert_table_length NUM_METAPOD_FORMS

ButterfreePalettes:
	; 2 middle palettes, normal and shiny, with 2 colors each
	table_width COLOR_SIZE * 2 * 2
INCBIN	"gfx/pokemon/butterfree/normal.gbcpal", middle_colors
INCLUDE "gfx/pokemon/butterfree/shiny.pal"
INCBIN	"gfx/pokemon/butterfree_rb/normal.gbcpal", middle_colors
INCLUDE "gfx/pokemon/dmg_shiny.pal"
	assert_table_length NUM_BUTTERFREE_FORMS

WeedlePalettes:
	; 2 middle palettes, normal and shiny, with 2 colors each
	table_width COLOR_SIZE * 2 * 2
INCBIN	"gfx/pokemon/weedle/normal.gbcpal", middle_colors
INCLUDE "gfx/pokemon/weedle/shiny.pal"
INCBIN	"gfx/pokemon/weedle_rb/normal.gbcpal", middle_colors
INCLUDE "gfx/pokemon/dmg_shiny.pal"
	assert_table_length NUM_WEEDLE_FORMS

KakunaPalettes:
	; 2 middle palettes, normal and shiny, with 2 colors each
	table_width COLOR_SIZE * 2 * 2
INCBIN	"gfx/pokemon/kakuna/normal.gbcpal", middle_colors
INCLUDE "gfx/pokemon/kakuna/shiny.pal"
INCBIN	"gfx/pokemon/kakuna_rb/normal.gbcpal", middle_colors
INCLUDE "gfx/pokemon/dmg_shiny.pal"
	assert_table_length NUM_KAKUNA_FORMS

BeedrillPalettes:
	; 2 middle palettes, normal and shiny, with 2 colors each
	table_width COLOR_SIZE * 2 * 2
INCBIN	"gfx/pokemon/beedrill/normal.gbcpal", middle_colors
INCLUDE "gfx/pokemon/beedrill/shiny.pal"
INCBIN	"gfx/pokemon/beedrill_rb/normal.gbcpal", middle_colors
INCLUDE "gfx/pokemon/dmg_shiny.pal"
	assert_table_length NUM_BEEDRILL_FORMS

PidgeyPalettes:
	; 2 middle palettes, normal and shiny, with 2 colors each
	table_width COLOR_SIZE * 2 * 2
INCBIN	"gfx/pokemon/pidgey/normal.gbcpal", middle_colors
INCLUDE "gfx/pokemon/pidgey/shiny.pal"
INCBIN	"gfx/pokemon/pidgey_rb/normal.gbcpal", middle_colors
INCLUDE "gfx/pokemon/dmg_shiny.pal"
	assert_table_length NUM_PIDGEY_FORMS

PidgeottoPalettes:
	; 2 middle palettes, normal and shiny, with 2 colors each
	table_width COLOR_SIZE * 2 * 2
INCBIN	"gfx/pokemon/pidgeotto/normal.gbcpal", middle_colors
INCLUDE "gfx/pokemon/pidgeotto/shiny.pal"
INCBIN	"gfx/pokemon/pidgeotto_rb/normal.gbcpal", middle_colors
INCLUDE "gfx/pokemon/dmg_shiny.pal"
	assert_table_length NUM_PIDGEOTTO_FORMS

PidgeotPalettes:
	; 2 middle palettes, normal and shiny, with 2 colors each
	table_width COLOR_SIZE * 2 * 2
INCBIN	"gfx/pokemon/pidgeot/normal.gbcpal", middle_colors
INCLUDE "gfx/pokemon/pidgeot/shiny.pal"
INCBIN	"gfx/pokemon/pidgeot_rb/normal.gbcpal", middle_colors
INCLUDE "gfx/pokemon/dmg_shiny.pal"
	assert_table_length NUM_PIDGEOT_FORMS

RattataPalettes:
	; 2 middle palettes, normal and shiny, with 2 colors each
	table_width COLOR_SIZE * 2 * 2
INCBIN	"gfx/pokemon/rattata/normal.gbcpal", middle_colors
INCLUDE "gfx/pokemon/rattata/shiny.pal"
INCBIN	"gfx/pokemon/rattata_rb/normal.gbcpal", middle_colors
INCLUDE "gfx/pokemon/dmg_shiny.pal"
	assert_table_length NUM_RATTATA_FORMS

RaticatePalettes:
	; 2 middle palettes, normal and shiny, with 2 colors each
	table_width COLOR_SIZE * 2 * 2
INCBIN	"gfx/pokemon/raticate/normal.gbcpal", middle_colors
INCLUDE "gfx/pokemon/raticate/shiny.pal"
INCBIN	"gfx/pokemon/raticate_rb/normal.gbcpal", middle_colors
INCLUDE "gfx/pokemon/dmg_shiny.pal"
	assert_table_length NUM_RATICATE_FORMS

SpearowPalettes:
	; 2 middle palettes, normal and shiny, with 2 colors each
	table_width COLOR_SIZE * 2 * 2
INCBIN	"gfx/pokemon/spearow/normal.gbcpal", middle_colors
INCLUDE "gfx/pokemon/spearow/shiny.pal"
INCBIN	"gfx/pokemon/spearow_rb/normal.gbcpal", middle_colors
INCLUDE "gfx/pokemon/dmg_shiny.pal"
	assert_table_length NUM_SPEAROW_FORMS

FearowPalettes:
	; 2 middle palettes, normal and shiny, with 2 colors each
	table_width COLOR_SIZE * 2 * 2
INCBIN	"gfx/pokemon/fearow/normal.gbcpal", middle_colors
INCLUDE "gfx/pokemon/fearow/shiny.pal"
INCBIN	"gfx/pokemon/fearow_rb/normal.gbcpal", middle_colors
INCLUDE "gfx/pokemon/dmg_shiny.pal"
	assert_table_length NUM_FEAROW_FORMS

EkansPalettes:
	; 3 middle palettes, normal and shiny, with 2 colors each
	table_width COLOR_SIZE * 2 * 2
INCBIN	"gfx/pokemon/ekans/normal.gbcpal", middle_colors
INCLUDE "gfx/pokemon/ekans/shiny.pal"
INCBIN	"gfx/pokemon/ekans/normal.gbcpal", middle_colors ; looks plain
INCLUDE "gfx/pokemon/ekans/shiny.pal"
INCBIN	"gfx/pokemon/ekans_rb/normal.gbcpal", middle_colors
INCLUDE "gfx/pokemon/dmg_shiny.pal"
	assert_table_length NUM_EKANS_FORMS

SandshrewPalettes:
	; 2 middle palettes, normal and shiny, with 2 colors each
	table_width COLOR_SIZE * 2 * 2
INCBIN	"gfx/pokemon/sandshrew/normal.gbcpal", middle_colors
INCLUDE "gfx/pokemon/sandshrew/shiny.pal"
INCBIN	"gfx/pokemon/sandshrew_rb/normal.gbcpal", middle_colors
INCLUDE "gfx/pokemon/dmg_shiny.pal"
	assert_table_length NUM_SANDSHREW_FORMS

SandslashPalettes:
	; 2 middle palettes, normal and shiny, with 2 colors each
	table_width COLOR_SIZE * 2 * 2
INCBIN	"gfx/pokemon/sandslash/normal.gbcpal", middle_colors
INCLUDE "gfx/pokemon/sandslash/shiny.pal"
INCBIN	"gfx/pokemon/sandslash_rb/normal.gbcpal", middle_colors
INCLUDE "gfx/pokemon/dmg_shiny.pal"
	assert_table_length NUM_SANDSLASH_FORMS

VulpixPalettes:
	; 2 middle palettes, normal and shiny, with 2 colors each
	table_width COLOR_SIZE * 2 * 2
INCBIN	"gfx/pokemon/vulpix/normal.gbcpal", middle_colors
INCLUDE "gfx/pokemon/vulpix/shiny.pal"
INCBIN	"gfx/pokemon/vulpix_rb/normal.gbcpal", middle_colors
INCLUDE "gfx/pokemon/dmg_shiny.pal"
	assert_table_length NUM_VULPIX_FORMS

NinetalesPalettes:
	; 2 middle palettes, normal and shiny, with 2 colors each
	table_width COLOR_SIZE * 2 * 2
INCBIN	"gfx/pokemon/ninetales/normal.gbcpal", middle_colors
INCLUDE "gfx/pokemon/ninetales/shiny.pal"
INCBIN	"gfx/pokemon/ninetales_rb/normal.gbcpal", middle_colors
INCLUDE "gfx/pokemon/dmg_shiny.pal"
	assert_table_length NUM_NINETALES_FORMS

OddishPalettes:
	; 2 middle palettes, normal and shiny, with 2 colors each
	table_width COLOR_SIZE * 2 * 2
INCBIN	"gfx/pokemon/oddish/normal.gbcpal", middle_colors
INCLUDE "gfx/pokemon/oddish/shiny.pal"
INCBIN	"gfx/pokemon/oddish_rb/normal.gbcpal", middle_colors
INCLUDE "gfx/pokemon/dmg_shiny.pal"
	assert_table_length NUM_ODDISH_FORMS

GloomPalettes:
	; 2 middle palettes, normal and shiny, with 2 colors each
	table_width COLOR_SIZE * 2 * 2
INCBIN	"gfx/pokemon/gloom/normal.gbcpal", middle_colors
INCLUDE "gfx/pokemon/gloom/shiny.pal"
INCBIN	"gfx/pokemon/gloom_rb/normal.gbcpal", middle_colors
INCLUDE "gfx/pokemon/dmg_shiny.pal"
	assert_table_length NUM_GLOOM_FORMS

VileplumePalettes:
	; 2 middle palettes, normal and shiny, with 2 colors each
	table_width COLOR_SIZE * 2 * 2
INCBIN	"gfx/pokemon/vileplume/normal.gbcpal", middle_colors
INCLUDE "gfx/pokemon/vileplume/shiny.pal"
INCBIN	"gfx/pokemon/vileplume_rb/normal.gbcpal", middle_colors
INCLUDE "gfx/pokemon/dmg_shiny.pal"
	assert_table_length NUM_VILEPLUME_FORMS

ParasPalettes:
	; 2 middle palettes, normal and shiny, with 2 colors each
	table_width COLOR_SIZE * 2 * 2
INCBIN	"gfx/pokemon/paras/normal.gbcpal", middle_colors
INCLUDE "gfx/pokemon/paras/shiny.pal"
INCBIN	"gfx/pokemon/paras_rb/normal.gbcpal", middle_colors
INCLUDE "gfx/pokemon/dmg_shiny.pal"
	assert_table_length NUM_PARAS_FORMS

ParasectPalettes:
	; 2 middle palettes, normal and shiny, with 2 colors each
	table_width COLOR_SIZE * 2 * 2
INCBIN	"gfx/pokemon/parasect/normal.gbcpal", middle_colors
INCLUDE "gfx/pokemon/parasect/shiny.pal"
INCBIN	"gfx/pokemon/parasect_rb/normal.gbcpal", middle_colors
INCLUDE "gfx/pokemon/dmg_shiny.pal"
	assert_table_length NUM_PARASECT_FORMS

DiglettPalettes:
	; 2 middle palettes, normal and shiny, with 2 colors each
	table_width COLOR_SIZE * 2 * 2
INCBIN	"gfx/pokemon/diglett/normal.gbcpal", middle_colors
INCLUDE "gfx/pokemon/diglett/shiny.pal"
INCBIN	"gfx/pokemon/diglett_rb/normal.gbcpal", middle_colors
INCLUDE "gfx/pokemon/dmg_shiny.pal"
	assert_table_length NUM_DIGLETT_FORMS

DugtrioPalettes:
	; 2 middle palettes, normal and shiny, with 2 colors each
	table_width COLOR_SIZE * 2 * 2
INCBIN	"gfx/pokemon/dugtrio/normal.gbcpal", middle_colors
INCLUDE "gfx/pokemon/dugtrio/shiny.pal"
INCBIN	"gfx/pokemon/dugtrio_rb/normal.gbcpal", middle_colors
INCLUDE "gfx/pokemon/dmg_shiny.pal"
	assert_table_length NUM_DUGTRIO_FORMS

MeowthPalettes:
	; 2 middle palettes, normal and shiny, with 2 colors each
	table_width COLOR_SIZE * 2 * 2
INCBIN	"gfx/pokemon/meowth/normal.gbcpal", middle_colors
INCLUDE "gfx/pokemon/meowth/shiny.pal"
INCBIN	"gfx/pokemon/meowth_rb/normal.gbcpal", middle_colors
INCLUDE "gfx/pokemon/dmg_shiny.pal"
	assert_table_length NUM_MEOWTH_FORMS

PersianPalettes:
	; 2 middle palettes, normal and shiny, with 2 colors each
	table_width COLOR_SIZE * 2 * 2
INCBIN	"gfx/pokemon/persian/normal.gbcpal", middle_colors
INCLUDE "gfx/pokemon/persian/shiny.pal"
INCBIN	"gfx/pokemon/persian_rb/normal.gbcpal", middle_colors
INCLUDE "gfx/pokemon/dmg_shiny.pal"
	assert_table_length NUM_PERSIAN_FORMS

MankeyPalettes:
	; 2 middle palettes, normal and shiny, with 2 colors each
	table_width COLOR_SIZE * 2 * 2
INCBIN	"gfx/pokemon/mankey/normal.gbcpal", middle_colors
INCLUDE "gfx/pokemon/mankey/shiny.pal"
INCBIN	"gfx/pokemon/mankey_rb/normal.gbcpal", middle_colors
INCLUDE "gfx/pokemon/dmg_shiny.pal"
	assert_table_length NUM_MANKEY_FORMS

PrimeapePalettes:
	; 2 middle palettes, normal and shiny, with 2 colors each
	table_width COLOR_SIZE * 2 * 2
INCBIN	"gfx/pokemon/primeape/normal.gbcpal", middle_colors
INCLUDE "gfx/pokemon/primeape/shiny.pal"
INCBIN	"gfx/pokemon/primeape_rb/normal.gbcpal", middle_colors
INCLUDE "gfx/pokemon/dmg_shiny.pal"
	assert_table_length NUM_PRIMEAPE_FORMS

GrowlithePalettes:
	; 2 middle palettes, normal and shiny, with 2 colors each
	table_width COLOR_SIZE * 2 * 2
INCBIN	"gfx/pokemon/growlithe/normal.gbcpal", middle_colors
INCLUDE "gfx/pokemon/growlithe/shiny.pal"
INCBIN	"gfx/pokemon/growlithe_rb/normal.gbcpal", middle_colors
INCLUDE "gfx/pokemon/dmg_shiny.pal"
	assert_table_length NUM_GROWLITHE_FORMS

ArcaninePalettes:
	; 2 middle palettes, normal and shiny, with 2 colors each
	table_width COLOR_SIZE * 2 * 2
INCBIN	"gfx/pokemon/arcanine/normal.gbcpal", middle_colors
INCLUDE "gfx/pokemon/arcanine/shiny.pal"
INCBIN	"gfx/pokemon/arcanine_rb/normal.gbcpal", middle_colors
INCLUDE "gfx/pokemon/dmg_shiny.pal"
	assert_table_length NUM_ARCANINE_FORMS

PoliwagPalettes:
	; 2 middle palettes, normal and shiny, with 2 colors each
	table_width COLOR_SIZE * 2 * 2
INCBIN	"gfx/pokemon/poliwag/normal.gbcpal", middle_colors
INCLUDE "gfx/pokemon/poliwag/shiny.pal"
INCBIN	"gfx/pokemon/poliwag_rb/normal.gbcpal", middle_colors
INCLUDE "gfx/pokemon/dmg_shiny.pal"
	assert_table_length NUM_POLIWAG_FORMS

PoliwhirlPalettes:
	; 2 middle palettes, normal and shiny, with 2 colors each
	table_width COLOR_SIZE * 2 * 2
INCBIN	"gfx/pokemon/poliwhirl/normal.gbcpal", middle_colors
INCLUDE "gfx/pokemon/poliwhirl/shiny.pal"
INCBIN	"gfx/pokemon/poliwhirl_rb/normal.gbcpal", middle_colors
INCLUDE "gfx/pokemon/dmg_shiny.pal"
	assert_table_length NUM_POLIWHIRL_FORMS

PoliwrathPalettes:
	; 2 middle palettes, normal and shiny, with 2 colors each
	table_width COLOR_SIZE * 2 * 2
INCBIN	"gfx/pokemon/poliwrath/normal.gbcpal", middle_colors
INCLUDE "gfx/pokemon/poliwrath/shiny.pal"
INCBIN	"gfx/pokemon/poliwrath_rb/normal.gbcpal", middle_colors
INCLUDE "gfx/pokemon/dmg_shiny.pal"
	assert_table_length NUM_POLIWRATH_FORMS

AbraPalettes:
	; 2 middle palettes, normal and shiny, with 2 colors each
	table_width COLOR_SIZE * 2 * 2
INCBIN	"gfx/pokemon/abra/normal.gbcpal", middle_colors
INCLUDE "gfx/pokemon/abra/shiny.pal"
INCBIN	"gfx/pokemon/abra_rb/normal.gbcpal", middle_colors
INCLUDE "gfx/pokemon/dmg_shiny.pal"
	assert_table_length NUM_ABRA_FORMS

KadabraPalettes:
	; 2 middle palettes, normal and shiny, with 2 colors each
	table_width COLOR_SIZE * 2 * 2
INCBIN	"gfx/pokemon/kadabra/normal.gbcpal", middle_colors
INCLUDE "gfx/pokemon/kadabra/shiny.pal"
INCBIN	"gfx/pokemon/kadabra_rb/normal.gbcpal", middle_colors
INCLUDE "gfx/pokemon/dmg_shiny.pal"
	assert_table_length NUM_KADABRA_FORMS

AlakazamPalettes:
	; 2 middle palettes, normal and shiny, with 2 colors each
	table_width COLOR_SIZE * 2 * 2
INCBIN	"gfx/pokemon/alakazam/normal.gbcpal", middle_colors
INCLUDE "gfx/pokemon/alakazam/shiny.pal"
INCBIN	"gfx/pokemon/alakazam_rb/normal.gbcpal", middle_colors
INCLUDE "gfx/pokemon/dmg_shiny.pal"
	assert_table_length NUM_ALAKAZAM_FORMS

BellsproutPalettes:
	; 2 middle palettes, normal and shiny, with 2 colors each
	table_width COLOR_SIZE * 2 * 2
INCBIN	"gfx/pokemon/bellsprout/normal.gbcpal", middle_colors
INCLUDE "gfx/pokemon/bellsprout/shiny.pal"
INCBIN	"gfx/pokemon/bellsprout_rb/normal.gbcpal", middle_colors
INCLUDE "gfx/pokemon/dmg_shiny.pal"
	assert_table_length NUM_BELLSPROUT_FORMS

WeepinbellPalettes:
	; 2 middle palettes, normal and shiny, with 2 colors each
	table_width COLOR_SIZE * 2 * 2
INCBIN	"gfx/pokemon/weepinbell/normal.gbcpal", middle_colors
INCLUDE "gfx/pokemon/weepinbell/shiny.pal"
INCBIN	"gfx/pokemon/weepinbell_rb/normal.gbcpal", middle_colors
INCLUDE "gfx/pokemon/dmg_shiny.pal"
	assert_table_length NUM_WEEPINBELL_FORMS

VictreebelPalettes:
	; 2 middle palettes, normal and shiny, with 2 colors each
	table_width COLOR_SIZE * 2 * 2
INCBIN	"gfx/pokemon/victreebel/normal.gbcpal", middle_colors
INCLUDE "gfx/pokemon/victreebel/shiny.pal"
INCBIN	"gfx/pokemon/victreebel_rb/normal.gbcpal", middle_colors
INCLUDE "gfx/pokemon/dmg_shiny.pal"
	assert_table_length NUM_VICTREEBEL_FORMS

PonytaPalettes:
	; 2 middle palettes, normal and shiny, with 2 colors each
	table_width COLOR_SIZE * 2 * 2
INCBIN	"gfx/pokemon/ponyta/normal.gbcpal", middle_colors
INCLUDE "gfx/pokemon/ponyta/shiny.pal"
INCBIN	"gfx/pokemon/ponyta_rb/normal.gbcpal", middle_colors
INCLUDE "gfx/pokemon/dmg_shiny.pal"
	assert_table_length NUM_PONYTA_FORMS

RapidashPalettes:
	; 2 middle palettes, normal and shiny, with 2 colors each
	table_width COLOR_SIZE * 2 * 2
INCBIN	"gfx/pokemon/rapidash/normal.gbcpal", middle_colors
INCLUDE "gfx/pokemon/rapidash/shiny.pal"
INCBIN	"gfx/pokemon/rapidash_rb/normal.gbcpal", middle_colors
INCLUDE "gfx/pokemon/dmg_shiny.pal"
	assert_table_length NUM_RAPIDASH_FORMS

SlowpokePalettes:
	; 2 middle palettes, normal and shiny, with 2 colors each
	table_width COLOR_SIZE * 2 * 2
INCBIN	"gfx/pokemon/slowpoke/normal.gbcpal", middle_colors
INCLUDE "gfx/pokemon/slowpoke/shiny.pal"
INCBIN	"gfx/pokemon/slowpoke_rb/normal.gbcpal", middle_colors
INCLUDE "gfx/pokemon/dmg_shiny.pal"
	assert_table_length NUM_SLOWPOKE_FORMS

SlowbroPalettes:
	; 2 middle palettes, normal and shiny, with 2 colors each
	table_width COLOR_SIZE * 2 * 2
INCBIN	"gfx/pokemon/slowbro/normal.gbcpal", middle_colors
INCLUDE "gfx/pokemon/slowbro/shiny.pal"
INCBIN	"gfx/pokemon/slowbro_rb/normal.gbcpal", middle_colors
INCLUDE "gfx/pokemon/dmg_shiny.pal"
	assert_table_length NUM_SLOWBRO_FORMS

MagnemitePalettes:
	; 2 middle palettes, normal and shiny, with 2 colors each
	table_width COLOR_SIZE * 2 * 2
INCBIN	"gfx/pokemon/magnemite/normal.gbcpal", middle_colors
INCLUDE "gfx/pokemon/magnemite/shiny.pal"
INCBIN	"gfx/pokemon/magnemite_rb/normal.gbcpal", middle_colors
INCLUDE "gfx/pokemon/dmg_shiny.pal"
	assert_table_length NUM_MAGNEMITE_FORMS

MagnetonPalettes:
	; 2 middle palettes, normal and shiny, with 2 colors each
	table_width COLOR_SIZE * 2 * 2
INCBIN	"gfx/pokemon/magneton/normal.gbcpal", middle_colors
INCLUDE "gfx/pokemon/magneton/shiny.pal"
INCBIN	"gfx/pokemon/magneton_rb/normal.gbcpal", middle_colors
INCLUDE "gfx/pokemon/dmg_shiny.pal"
	assert_table_length NUM_MAGNETON_FORMS

DoduoPalettes:
	; 2 middle palettes, normal and shiny, with 2 colors each
	table_width COLOR_SIZE * 2 * 2
INCBIN	"gfx/pokemon/doduo/normal.gbcpal", middle_colors
INCLUDE "gfx/pokemon/doduo/shiny.pal"
INCBIN	"gfx/pokemon/doduo_rb/normal.gbcpal", middle_colors
INCLUDE "gfx/pokemon/dmg_shiny.pal"
	assert_table_length NUM_DODUO_FORMS

DodrioPalettes:
	; 2 middle palettes, normal and shiny, with 2 colors each
	table_width COLOR_SIZE * 2 * 2
INCBIN	"gfx/pokemon/dodrio/normal.gbcpal", middle_colors
INCLUDE "gfx/pokemon/dodrio/shiny.pal"
INCBIN	"gfx/pokemon/dodrio_rb/normal.gbcpal", middle_colors
INCLUDE "gfx/pokemon/dmg_shiny.pal"
	assert_table_length NUM_DODRIO_FORMS

SeelPalettes:
	; 2 middle palettes, normal and shiny, with 2 colors each
	table_width COLOR_SIZE * 2 * 2
INCBIN	"gfx/pokemon/seel/normal.gbcpal", middle_colors
INCLUDE "gfx/pokemon/seel/shiny.pal"
INCBIN	"gfx/pokemon/seel_rb/normal.gbcpal", middle_colors
INCLUDE "gfx/pokemon/dmg_shiny.pal"
	assert_table_length NUM_SEEL_FORMS

DewgongPalettes:
	; 2 middle palettes, normal and shiny, with 2 colors each
	table_width COLOR_SIZE * 2 * 2
INCBIN	"gfx/pokemon/dewgong/normal.gbcpal", middle_colors
INCLUDE "gfx/pokemon/dewgong/shiny.pal"
INCBIN	"gfx/pokemon/dewgong_rb/normal.gbcpal", middle_colors
INCLUDE "gfx/pokemon/dmg_shiny.pal"
	assert_table_length NUM_DEWGONG_FORMS

GrimerPalettes:
	; 2 middle palettes, normal and shiny, with 2 colors each
	table_width COLOR_SIZE * 2 * 2
INCBIN	"gfx/pokemon/grimer/normal.gbcpal", middle_colors
INCLUDE "gfx/pokemon/grimer/shiny.pal"
INCBIN	"gfx/pokemon/grimer_rb/normal.gbcpal", middle_colors
INCLUDE "gfx/pokemon/dmg_shiny.pal"
	assert_table_length NUM_GRIMER_FORMS

MukPalettes:
	; 2 middle palettes, normal and shiny, with 2 colors each
	table_width COLOR_SIZE * 2 * 2
INCBIN	"gfx/pokemon/muk/normal.gbcpal", middle_colors
INCLUDE "gfx/pokemon/muk/shiny.pal"
INCBIN	"gfx/pokemon/muk_rb/normal.gbcpal", middle_colors
INCLUDE "gfx/pokemon/dmg_shiny.pal"
	assert_table_length NUM_MUK_FORMS

OnixPalettes:
	; 2 middle palettes, normal and shiny, with 2 colors each
	table_width COLOR_SIZE * 2 * 2
INCBIN	"gfx/pokemon/onix/normal.gbcpal", middle_colors
INCLUDE "gfx/pokemon/onix/shiny.pal"
INCBIN	"gfx/pokemon/onix_rb/normal.gbcpal", middle_colors
INCLUDE "gfx/pokemon/dmg_shiny.pal"
	assert_table_length NUM_ONIX_FORMS

DrowzeePalettes:
	; 2 middle palettes, normal and shiny, with 2 colors each
	table_width COLOR_SIZE * 2 * 2
INCBIN	"gfx/pokemon/drowzee/normal.gbcpal", middle_colors
INCLUDE "gfx/pokemon/drowzee/shiny.pal"
INCBIN	"gfx/pokemon/drowzee_rb/normal.gbcpal", middle_colors
INCLUDE "gfx/pokemon/dmg_shiny.pal"
	assert_table_length NUM_DROWZEE_FORMS

HypnoPalettes:
	; 2 middle palettes, normal and shiny, with 2 colors each
	table_width COLOR_SIZE * 2 * 2
INCBIN	"gfx/pokemon/hypno/normal.gbcpal", middle_colors
INCLUDE "gfx/pokemon/hypno/shiny.pal"
INCBIN	"gfx/pokemon/hypno_rb/normal.gbcpal", middle_colors
INCLUDE "gfx/pokemon/dmg_shiny.pal"
	assert_table_length NUM_HYPNO_FORMS

KrabbyPalettes:
	; 2 middle palettes, normal and shiny, with 2 colors each
	table_width COLOR_SIZE * 2 * 2
INCBIN	"gfx/pokemon/krabby/normal.gbcpal", middle_colors
INCLUDE "gfx/pokemon/krabby/shiny.pal"
INCBIN	"gfx/pokemon/krabby_rb/normal.gbcpal", middle_colors
INCLUDE "gfx/pokemon/dmg_shiny.pal"
	assert_table_length NUM_KRABBY_FORMS

KinglerPalettes:
	; 2 middle palettes, normal and shiny, with 2 colors each
	table_width COLOR_SIZE * 2 * 2
INCBIN	"gfx/pokemon/kingler/normal.gbcpal", middle_colors
INCLUDE "gfx/pokemon/kingler/shiny.pal"
INCBIN	"gfx/pokemon/kingler_rb/normal.gbcpal", middle_colors
INCLUDE "gfx/pokemon/dmg_shiny.pal"
	assert_table_length NUM_KINGLER_FORMS

VoltorbPalettes:
	; 3 middle palettes, normal and shiny, with 2 colors each
	table_width COLOR_SIZE * 2 * 2
INCBIN	"gfx/pokemon/voltorb/normal.gbcpal", middle_colors
INCLUDE "gfx/pokemon/voltorb/shiny.pal"
INCBIN	"gfx/pokemon/voltorb/normal.gbcpal", middle_colors ; looks plain
INCLUDE "gfx/pokemon/voltorb/shiny.pal"
INCBIN	"gfx/pokemon/voltorb_rb/normal.gbcpal", middle_colors
INCLUDE "gfx/pokemon/dmg_shiny.pal"
	assert_table_length NUM_VOLTORB_FORMS

LickitungPalettes:
	; 2 middle palettes, normal and shiny, with 2 colors each
	table_width COLOR_SIZE * 2 * 2
INCBIN	"gfx/pokemon/lickitung/normal.gbcpal", middle_colors
INCLUDE "gfx/pokemon/lickitung/shiny.pal"
INCBIN	"gfx/pokemon/lickitung_rb/normal.gbcpal", middle_colors
INCLUDE "gfx/pokemon/dmg_shiny.pal"
	assert_table_length NUM_LICKITUNG_FORMS

ChanseyPalettes:
	; 2 middle palettes, normal and shiny, with 2 colors each
	table_width COLOR_SIZE * 2 * 2
INCBIN	"gfx/pokemon/chansey/normal.gbcpal", middle_colors
INCLUDE "gfx/pokemon/chansey/shiny.pal"
INCBIN	"gfx/pokemon/chansey_rb/normal.gbcpal", middle_colors
INCLUDE "gfx/pokemon/dmg_shiny.pal"
	assert_table_length NUM_CHANSEY_FORMS

TangelaPalettes:
	; 2 middle palettes, normal and shiny, with 2 colors each
	table_width COLOR_SIZE * 2 * 2
INCBIN	"gfx/pokemon/tangela/normal.gbcpal", middle_colors
INCLUDE "gfx/pokemon/tangela/shiny.pal"
INCBIN	"gfx/pokemon/tangela_rb/normal.gbcpal", middle_colors
INCLUDE "gfx/pokemon/dmg_shiny.pal"
	assert_table_length NUM_TANGELA_FORMS

GoldeenPalettes:
	; 2 middle palettes, normal and shiny, with 2 colors each
	table_width COLOR_SIZE * 2 * 2
INCBIN	"gfx/pokemon/goldeen/normal.gbcpal", middle_colors
INCLUDE "gfx/pokemon/goldeen/shiny.pal"
INCBIN	"gfx/pokemon/goldeen_rb/normal.gbcpal", middle_colors
INCLUDE "gfx/pokemon/dmg_shiny.pal"
	assert_table_length NUM_GOLDEEN_FORMS

SeakingPalettes:
	; 2 middle palettes, normal and shiny, with 2 colors each
	table_width COLOR_SIZE * 2 * 2
INCBIN	"gfx/pokemon/seaking/normal.gbcpal", middle_colors
INCLUDE "gfx/pokemon/seaking/shiny.pal"
INCBIN	"gfx/pokemon/seaking_rb/normal.gbcpal", middle_colors
INCLUDE "gfx/pokemon/dmg_shiny.pal"
	assert_table_length NUM_SEAKING_FORMS

MrMimePalettes:
	; 2 middle palettes, normal and shiny, with 2 colors each
	table_width COLOR_SIZE * 2 * 2
INCBIN	"gfx/pokemon/mr__mime/normal.gbcpal", middle_colors
INCLUDE "gfx/pokemon/mr__mime/shiny.pal"
INCBIN	"gfx/pokemon/mr__mime_rb/normal.gbcpal", middle_colors
INCLUDE "gfx/pokemon/dmg_shiny.pal"
	assert_table_length NUM_MR__MIME_FORMS

TaurosPalettes:
	; 2 middle palettes, normal and shiny, with 2 colors each
	table_width COLOR_SIZE * 2 * 2
INCBIN	"gfx/pokemon/tauros/normal.gbcpal", middle_colors
INCLUDE "gfx/pokemon/tauros/shiny.pal"
INCBIN	"gfx/pokemon/tauros_rb/normal.gbcpal", middle_colors
INCLUDE "gfx/pokemon/dmg_shiny.pal"
	assert_table_length NUM_TAUROS_FORMS

DittoPalettes:
	; 2 middle palettes, normal and shiny, with 2 colors each
	table_width COLOR_SIZE * 2 * 2
INCBIN	"gfx/pokemon/ditto/normal.gbcpal", middle_colors
INCLUDE "gfx/pokemon/ditto/shiny.pal"
INCBIN	"gfx/pokemon/ditto_rb/normal.gbcpal", middle_colors
INCLUDE "gfx/pokemon/dmg_shiny.pal"
	assert_table_length NUM_DITTO_FORMS

EeveePalettes:
	; 2 middle palettes, normal and shiny, with 2 colors each
	table_width COLOR_SIZE * 2 * 2
INCBIN	"gfx/pokemon/eevee/normal.gbcpal", middle_colors
INCLUDE "gfx/pokemon/eevee/shiny.pal"
INCBIN	"gfx/pokemon/eevee_rb/normal.gbcpal", middle_colors
INCLUDE "gfx/pokemon/dmg_shiny.pal"
	assert_table_length NUM_EEVEE_FORMS

VaporeonPalettes:
	; 2 middle palettes, normal and shiny, with 2 colors each
	table_width COLOR_SIZE * 2 * 2
INCBIN	"gfx/pokemon/vaporeon/normal.gbcpal", middle_colors
INCLUDE "gfx/pokemon/vaporeon/shiny.pal"
INCBIN	"gfx/pokemon/vaporeon_rb/normal.gbcpal", middle_colors
INCLUDE "gfx/pokemon/dmg_shiny.pal"
	assert_table_length NUM_VAPOREON_FORMS

JolteonPalettes:
	; 2 middle palettes, normal and shiny, with 2 colors each
	table_width COLOR_SIZE * 2 * 2
INCBIN	"gfx/pokemon/jolteon/normal.gbcpal", middle_colors
INCLUDE "gfx/pokemon/jolteon/shiny.pal"
INCBIN	"gfx/pokemon/jolteon_rb/normal.gbcpal", middle_colors
INCLUDE "gfx/pokemon/dmg_shiny.pal"
	assert_table_length NUM_JOLTEON_FORMS

FlareonPalettes:
	; 2 middle palettes, normal and shiny, with 2 colors each
	table_width COLOR_SIZE * 2 * 2
INCBIN	"gfx/pokemon/flareon/normal.gbcpal", middle_colors
INCLUDE "gfx/pokemon/flareon/shiny.pal"
INCBIN	"gfx/pokemon/flareon_rb/normal.gbcpal", middle_colors
INCLUDE "gfx/pokemon/dmg_shiny.pal"
	assert_table_length NUM_FLAREON_FORMS

PorygonPalettes:
	; 2 middle palettes, normal and shiny, with 2 colors each
	table_width COLOR_SIZE * 2 * 2
INCBIN	"gfx/pokemon/porygon/normal.gbcpal", middle_colors
INCLUDE "gfx/pokemon/porygon/shiny.pal"
INCBIN	"gfx/pokemon/porygon_rb/normal.gbcpal", middle_colors
INCLUDE "gfx/pokemon/dmg_shiny.pal"
	assert_table_length NUM_PORYGON_FORMS

OmanytePalettes:
	; 2 middle palettes, normal and shiny, with 2 colors each
	table_width COLOR_SIZE * 2 * 2
INCBIN	"gfx/pokemon/omanyte/normal.gbcpal", middle_colors
INCLUDE "gfx/pokemon/omanyte/shiny.pal"
INCBIN	"gfx/pokemon/omanyte_rb/normal.gbcpal", middle_colors
INCLUDE "gfx/pokemon/dmg_shiny.pal"
	assert_table_length NUM_OMANYTE_FORMS

OmastarPalettes:
	; 2 middle palettes, normal and shiny, with 2 colors each
	table_width COLOR_SIZE * 2 * 2
INCBIN	"gfx/pokemon/omastar/normal.gbcpal", middle_colors
INCLUDE "gfx/pokemon/omastar/shiny.pal"
INCBIN	"gfx/pokemon/omastar_rb/normal.gbcpal", middle_colors
INCLUDE "gfx/pokemon/dmg_shiny.pal"
	assert_table_length NUM_OMASTAR_FORMS

KabutoPalettes:
	; 2 middle palettes, normal and shiny, with 2 colors each
	table_width COLOR_SIZE * 2 * 2
INCBIN	"gfx/pokemon/kabuto/normal.gbcpal", middle_colors
INCLUDE "gfx/pokemon/kabuto/shiny.pal"
INCBIN	"gfx/pokemon/kabuto_rb/normal.gbcpal", middle_colors
INCLUDE "gfx/pokemon/dmg_shiny.pal"
	assert_table_length NUM_KABUTO_FORMS

KabutopsPalettes:
	; 2 middle palettes, normal and shiny, with 2 colors each
	table_width COLOR_SIZE * 2 * 2
INCBIN	"gfx/pokemon/kabutops/normal.gbcpal", middle_colors
INCLUDE "gfx/pokemon/kabutops/shiny.pal"
INCBIN	"gfx/pokemon/kabutops_rb/normal.gbcpal", middle_colors
INCLUDE "gfx/pokemon/dmg_shiny.pal"
	assert_table_length NUM_KABUTOPS_FORMS

ArticunoPalettes:
	; 2 middle palettes, normal and shiny, with 2 colors each
	table_width COLOR_SIZE * 2 * 2
INCBIN	"gfx/pokemon/articuno/normal.gbcpal", middle_colors
INCLUDE "gfx/pokemon/articuno/shiny.pal"
INCBIN	"gfx/pokemon/articuno_rb/normal.gbcpal", middle_colors
INCLUDE "gfx/pokemon/dmg_shiny.pal"
	assert_table_length NUM_ARTICUNO_FORMS

ZapdosPalettes:
	; 2 middle palettes, normal and shiny, with 2 colors each
	table_width COLOR_SIZE * 2 * 2
INCBIN	"gfx/pokemon/zapdos/normal.gbcpal", middle_colors
INCLUDE "gfx/pokemon/zapdos/shiny.pal"
INCBIN	"gfx/pokemon/zapdos_rb/normal.gbcpal", middle_colors
INCLUDE "gfx/pokemon/dmg_shiny.pal"
	assert_table_length NUM_ZAPDOS_FORMS

MoltresPalettes:
	; 2 middle palettes, normal and shiny, with 2 colors each
	table_width COLOR_SIZE * 2 * 2
INCBIN	"gfx/pokemon/moltres/normal.gbcpal", middle_colors
INCLUDE "gfx/pokemon/moltres/shiny.pal"
INCBIN	"gfx/pokemon/moltres_rb/normal.gbcpal", middle_colors
INCLUDE "gfx/pokemon/dmg_shiny.pal"
	assert_table_length NUM_MOLTRES_FORMS

MewtwoPalettes:
	; 2 middle palettes, normal and shiny, with 2 colors each
	table_width COLOR_SIZE * 2 * 2
INCBIN	"gfx/pokemon/mewtwo/normal.gbcpal", middle_colors
INCLUDE "gfx/pokemon/mewtwo/shiny.pal"
INCBIN	"gfx/pokemon/mewtwo_rb/normal.gbcpal", middle_colors
INCLUDE "gfx/pokemon/dmg_shiny.pal"
	assert_table_length NUM_MEWTWO_FORMS

MewPalettes:
	; 2 middle palettes, normal and shiny, with 2 colors each
	table_width COLOR_SIZE * 2 * 2
INCBIN	"gfx/pokemon/mew/normal.gbcpal", middle_colors
INCLUDE "gfx/pokemon/mew/shiny.pal"
INCBIN	"gfx/pokemon/mew_rb/normal.gbcpal", middle_colors
INCLUDE "gfx/pokemon/dmg_shiny.pal"
	assert_table_length NUM_MEW_FORMS

BellossomPalettes:
	; 2 middle palettes, normal and shiny, with 2 colors each
	table_width COLOR_SIZE * 2 * 2
INCBIN	"gfx/pokemon/bellossom/normal.gbcpal", middle_colors
INCLUDE "gfx/pokemon/bellossom/shiny.pal"
INCBIN	"gfx/pokemon/bellossom_beta/normal.gbcpal", middle_colors
INCLUDE "gfx/pokemon/dmg_shiny.pal"
	assert_table_length NUM_BELLOSSOM_FORMS

PolitoedPalettes:
	; 2 middle palettes, normal and shiny, with 2 colors each
	table_width COLOR_SIZE * 2 * 2
INCBIN	"gfx/pokemon/politoed/normal.gbcpal", middle_colors
INCLUDE "gfx/pokemon/politoed/shiny.pal"
INCBIN	"gfx/pokemon/politoed_beta/normal.gbcpal", middle_colors
INCLUDE "gfx/pokemon/dmg_shiny.pal"
	assert_table_length NUM_POLITOED_FORMS

SlowkingPalettes:
	; 2 middle palettes, normal and shiny, with 2 colors each
	table_width COLOR_SIZE * 2 * 2
INCBIN	"gfx/pokemon/slowking/normal.gbcpal", middle_colors
INCLUDE "gfx/pokemon/slowking/shiny.pal"
INCBIN	"gfx/pokemon/slowking_beta/normal.gbcpal", middle_colors
INCLUDE "gfx/pokemon/dmg_shiny.pal"
	assert_table_length NUM_SLOWKING_FORMS

SteelixPalettes:
	; 2 middle palettes, normal and shiny, with 2 colors each
	table_width COLOR_SIZE * 2 * 2
INCBIN	"gfx/pokemon/steelix/normal.gbcpal", middle_colors
INCLUDE "gfx/pokemon/steelix/shiny.pal"
INCBIN	"gfx/pokemon/steelix_beta/normal.gbcpal", middle_colors
INCLUDE "gfx/pokemon/dmg_shiny.pal"
	assert_table_length NUM_STEELIX_FORMS

BlisseyPalettes:
	; 2 middle palettes, normal and shiny, with 2 colors each
	table_width COLOR_SIZE * 2 * 2
INCBIN	"gfx/pokemon/blissey/normal.gbcpal", middle_colors
INCLUDE "gfx/pokemon/blissey/shiny.pal"
INCBIN	"gfx/pokemon/blissey_beta/normal.gbcpal", middle_colors
INCLUDE "gfx/pokemon/dmg_shiny.pal"
	assert_table_length NUM_BLISSEY_FORMS

EspeonPalettes:
	; 2 middle palettes, normal and shiny, with 2 colors each
	table_width COLOR_SIZE * 2 * 2
INCBIN	"gfx/pokemon/espeon/normal.gbcpal", middle_colors
INCLUDE "gfx/pokemon/espeon/shiny.pal"
INCBIN	"gfx/pokemon/espeon_beta/normal.gbcpal", middle_colors
INCLUDE "gfx/pokemon/dmg_shiny.pal"
	assert_table_length NUM_ESPEON_FORMS

UmbreonPalettes:
	; 2 middle palettes, normal and shiny, with 2 colors each
	table_width COLOR_SIZE * 2 * 2
INCBIN	"gfx/pokemon/umbreon/normal.gbcpal", middle_colors
INCLUDE "gfx/pokemon/umbreon/shiny.pal"
INCBIN	"gfx/pokemon/umbreon_beta/normal.gbcpal", middle_colors
INCLUDE "gfx/pokemon/dmg_shiny.pal"
	assert_table_length NUM_UMBREON_FORMS

Porygon2Palettes:
	; 2 middle palettes, normal and shiny, with 2 colors each
	table_width COLOR_SIZE * 2 * 2
INCBIN	"gfx/pokemon/porygon2/normal.gbcpal", middle_colors
INCLUDE "gfx/pokemon/porygon2/shiny.pal"
INCBIN	"gfx/pokemon/porygon2_beta/normal.gbcpal", middle_colors
INCLUDE "gfx/pokemon/dmg_shiny.pal"
	assert_table_length NUM_PORYGON2_FORMS
