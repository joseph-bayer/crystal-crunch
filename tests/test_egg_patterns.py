"""Eggs drawn with a pattern of their own, picked by the species inside: the Odd Egg's babies
and Togepi. Any other egg draws plain. A shiny egg is in its species' own shiny
colors, whatever the form inside. The pattern is worked out from the species each time and never
saved, so eggs made before a pattern existed get it too."""

import pytest

from harness import alt_shiny as A
from harness import constants
from harness.forms import EGG, form_constant, party_field, set_party_field
from test_togepi_egg import const, egg_icon_colors, gbcpal_colors
from test_togepi_elekid import egg_draw_form

# In pattern order, from EGG_PLAIN_PATTERN + 1
PATTERNS = ["ELEKID", "TOGEPI", "PICHU", "CLEFFA", "IGGLYBUFF", "SMOOCHUM", "MAGBY", "TYROGUE"]
ODD_EGG_PATTERNS = ["ELEKID", "PICHU", "CLEFFA", "IGGLYBUFF", "SMOOCHUM", "MAGBY", "TYROGUE"]
WHITE = 0x7fff


def put_egg(game, species, form):
	"""Turn party slot 0 into an egg of this species and form byte."""
	game.poke("wPartySpecies", EGG)
	set_party_field(game, 0, "Species", A.species_id(game, species))
	set_party_field(game, 0, "Form", form)


def pic_colors(game, pattern, shiny):
	form_byte = A.scratch_address(game, 0)
	game.pyboy.memory[form_byte] = pattern | (A.SHINY_MASK if shiny else 0)
	out = A.call(game, "GetMonPicColors", a=EGG, bc=form_byte)
	return [out["bc"], out["de"]]


def rom_bytes(game, symbol, offset, count):
	bank, address = game.pyboy.symbol_lookup(symbol)
	return [game.pyboy.memory[bank, address + offset + i] for i in range(count)]


def test_the_patterns_are_numbered_in_order():
	assert [const("EGG_%s_PATTERN" % name) for name in PATTERNS] == list(range(1, len(PATTERNS) + 1))
	assert const("NUM_EGG_PATTERNS") == len(PATTERNS) + 1


@pytest.mark.parametrize("species", ODD_EGG_PATTERNS)
@pytest.mark.parametrize("beta", [False, True])
def test_every_egg_of_the_species_draws_with_its_pattern(game, species, beta):
	form = form_constant(species + "_BETA_FORM") if beta else 0
	pattern = const("EGG_%s_PATTERN" % species)
	for shiny, drawn_shiny in ((0, 0), (A.SHINY_MASK, A.SHINY_MASK),
			(A.SHINY_MASK | A.ALT_SHINY_MASK, A.SHINY_MASK)):
		put_egg(game, species, form | shiny)
		assert egg_draw_form(game, 0) == pattern | drawn_shiny
		assert party_field(game, 0, "Form") == form | shiny, "the stored form byte changed"


@pytest.mark.parametrize("species, form", [("EEVEE", None), ("SCYTHER", "SCYTHER_TEAL_FORM")])
def test_other_eggs_draw_plain(game, species, form):
	put_egg(game, species, form_constant(form) if form else 0)
	assert egg_draw_form(game, 0) == const("EGG_PLAIN_PATTERN")


@pytest.mark.parametrize("species", PATTERNS)
def test_the_egg_colors(game, species):
	pattern = const("EGG_%s_PATTERN" % species)
	name = species.lower()
	assert pic_colors(game, pattern, False) == gbcpal_colors("gfx/pokemon/egg_%s/front.gbcpal" % name)[1:3]
	assert pic_colors(game, pattern, True) == A.pal_colors("gfx/pokemon/%s/shiny.pal" % name)



@pytest.mark.parametrize("species", PATTERNS)
def test_the_egg_icon_colors(game, species):
	pattern = const("EGG_%s_PATTERN" % species)
	name = species.lower()
	for shiny_bit, (light, dark) in ((0, gbcpal_colors("gfx/pokemon/egg_%s/front.gbcpal" % name)[1:3]),
			(A.SHINY_MASK, A.pal_colors("gfx/pokemon/%s/shiny.pal" % name))):
		if species == "TOGEPI":
			light = WHITE
		elif species == "CLEFFA":
			light, dark = WHITE, light # its pink, on white
		assert egg_icon_colors(game, pattern | shiny_bit) == [light, dark]


@pytest.mark.parametrize("species", PATTERNS)
def test_the_pattern_tables_point_at_its_own_art(game, species):
	pattern = const("EGG_%s_PATTERN" % species)
	label = "Egg" + species.capitalize()
	for table, row, suffix in (("EggPicPointers", 6, "Pic"), ("EggFramesPointers", 3, "Frames"),
			("EggBitmasksPointers", 3, "Bitmasks")):
		bank, low, high = rom_bytes(game, table, pattern * row, 3)
		assert (bank, low | high << 8) == game.pyboy.symbol_lookup(label + suffix), table
	low, high = rom_bytes(game, "EggIconPointers", pattern * 2, 2)
	icon = (game.pyboy.symbol_lookup("EggIconPointers")[0], low | high << 8)
	assert icon == game.pyboy.symbol_lookup(label + "Icon"), "an icon has to share the table's bank"
	art = (constants.ROOT / "gfx" / "icons" / ("egg_%s.2bpp" % species.lower())).read_bytes()
	assert bytes(rom_bytes(game, label + "Icon", 0, len(art))) == art
