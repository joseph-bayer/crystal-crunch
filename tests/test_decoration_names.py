"""Decoration names, as the room PC's DECORATION menu and a Mystery Gift's "sent home" show them.

* The big dolls were named "BIG ????? PLUSH" from 2.1.1: their name ran on into the code the crane
  game's plushes added after it, which named the plush on an empty doll spot instead of the doll's
  own Pokémon."""

import pytest

from harness import constants
from harness.alt_shiny import call

TERMINATOR = 0x50


def decoration_name(game, decoration):
	call(game, "GetDecorationName", a=constants.decorations()[decoration], hl=game._address("wStringBuffer1")[1])
	raw = game.peek("wStringBuffer2", 0, 20)
	chars = constants.charmap()
	return "".join(chars.get(byte, "?") for byte in raw[:raw.index(TERMINATOR)])


@pytest.mark.parametrize("decoration, name", [
	("DECO_BIG_SNORLAX_DOLL", "BIG SNORLAX"),
	("DECO_BIG_ONIX_DOLL", "BIG ONIX"),
	("DECO_BIG_LAPRAS_DOLL", "BIG LAPRAS"),
	("DECO_PIKACHU_DOLL", "PIKACHU DOLL"),
	("DECO_SNES", "SUPER NES"),
])
def test_a_decoration_is_named_after_itself(game, decoration, name):
	assert decoration_name(game, decoration) == name
