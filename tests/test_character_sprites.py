"""DJ Mary and Eusine have overworld sprites of their own (from Polished Crystal), Mary in red and
Eusine in purple, everywhere they stand. Eusine wears it in the Open League too."""

import re

import pytest

from harness import constants, data

ROWS = [("RadioTower4F", "RadioTower4FDJMaryScript", "MARY", "RED")] + [
	(map_file, "EUSINE", "EUSINE", "PURPLE") for map_file in
	("BurnedTower1F", "BurnedTowerB1F", "CeladonPokecenter1F", "CianwoodCity", "TinTower1F")]


def sprite_id(name):
	return constants._consts(constants.ROOT / "constants" / "sprite_constants.asm")["SPRITE_" + name]


@pytest.mark.parametrize("map_file, marker, sprite, color", ROWS)
def test_the_map_object_wears_the_sprite(map_file, marker, sprite, color):
	rows = [line for line in data.read("maps/%s.asm" % map_file).splitlines()
		if line.startswith("\tobject_event") and marker.lower() in line.lower()]
	assert len(rows) == 1
	fields = [field.strip() for field in rows[0].split(",")]
	assert fields[2] == "SPRITE_" + sprite
	assert fields[8] == "PAL_NPC_" + color


def test_eusine_in_the_open_league():
	text = data.read("data/events/elite_four_roster.asm")
	row = re.search(r"^\te4_roster \.Eusine,(.*)$", text, re.M).group(1).split(",")
	assert [field.strip() for field in row][4:6] == ["SPRITE_EUSINE", "PAL_NPC_PURPLE"]


@pytest.mark.parametrize("sprite", ["MARY", "EUSINE"])
def test_the_sprite_table_points_at_the_art(game, sprite):
	bank, table = game.pyboy.symbol_lookup("OverworldSprites")
	row = table + (sprite_id(sprite) - 1) * 6
	low, high, _, gfx_bank = (game.pyboy.memory[bank, row + i] for i in range(4))
	label = sprite.capitalize() + "SpriteGFX"
	assert (gfx_bank, low | high << 8) == game.pyboy.symbol_lookup(label)
	art = (constants.ROOT / "gfx" / "sprites" / (sprite.lower() + ".2bpp")).read_bytes()
	assert len(art) == 24 * 16
	assert bytes(game.pyboy.memory[gfx_bank, (low | high << 8) + i] for i in range(len(art))) == art
