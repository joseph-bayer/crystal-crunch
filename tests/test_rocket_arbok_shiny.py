"""A shiny Rocket Arbok has shiny colors of its own (arbok_rocket/shiny.pal): the purple and gold a
shiny Arbok had before, while a plain shiny Arbok now has the same two the other way round."""

from harness import alt_shiny as A
from test_alt_shiny import palette_and_icon

ROCKET_FORM = 1 # ARBOK_ROCKET_FORM


def rgb(r, g, b):
	return r | g << 5 | b << 10


PURPLE, GOLD = rgb(23, 3, 26), rgb(27, 19, 3)


def test_shiny_rocket_arbok_has_its_own_colors(game):
	colors, icon = palette_and_icon(game, "ARBOK", ROCKET_FORM | A.SHINY_MASK)
	assert colors == A.pal_colors("gfx/pokemon/arbok_rocket/shiny.pal") == [PURPLE, GOLD]
	assert icon == A.SHINY_ICON


def test_shiny_plain_arbok_has_them_swapped(game):
	colors, icon = palette_and_icon(game, "ARBOK", A.SHINY_MASK)
	assert colors == A.pal_colors("gfx/pokemon/arbok/shiny.pal") == [GOLD, PURPLE]
	assert icon == A.SHINY_ICON


def test_a_rocket_arbok_that_isnt_shiny_keeps_its_normal_colors(game):
	colors, _ = palette_and_icon(game, "ARBOK", ROCKET_FORM)
	assert PURPLE not in colors and GOLD not in colors
