"""Small gym changes: a pad in Sabrina's room back to the Saffron Gym door once she's beaten, and
Misty's Starmie and Blue's Pidgeot only in their gyms while their leaders are."""

from pathlib import Path

import pytest

ROOT = Path(__file__).resolve().parents[1]
RETURN_PAD = (8, 10) # two below Sabrina and one to her left
DOOR = (8, 17) # warp 1, where the player arrives from Saffron City
RETURN_PAD_BLOCK = 0x40 # the underground tileset's red pad, the pad in its top-left square
GYM_WIDTH = 10 # in blocks
MAP_BORDER = 3 # blocks around the map in wOverworldMapBlocks
PAL_BG_RED = 1
PAD_TILES = (0, 1, 4, 5) # the top-left square of a block's 4x4 tiles


@pytest.mark.parametrize("beaten", [False, True], ids=["before_sabrina", "after_sabrina"])
def test_the_return_pad_works_only_once_sabrina_is_beaten(game, beaten):
	game.set_event_flag("EVENT_BEAT_SABRINA", beaten)
	game.warp("SAFFRON_GYM", RETURN_PAD[0], RETURN_PAD[1] - 1)
	game.press("down", hold=12, after=180)
	if beaten:
		assert game.position() == DOOR, "the pad should lead back to the door"
	else:
		assert game.position() == RETURN_PAD, "plain floor until she's beaten"


@pytest.mark.parametrize("map_name, map_file, leader, mon, flag", [
	("CERULEAN_GYM", "CeruleanGym", "CERULEANGYM_MISTY", "CERULEANGYM_STARMIE", "EVENT_TRAINERS_IN_CERULEAN_GYM"),
	("VIRIDIAN_GYM", "ViridianGym", "VIRIDIANGYM_BLUE", "VIRIDIANGYM_PIDGEOT", "EVENT_VIRIDIAN_GYM_BLUE"),
], ids=["starmie", "pidgeot"])
@pytest.mark.parametrize("away", [True, False], ids=["leader_away", "leader_in"])
def test_the_leaders_pokemon_is_there_only_with_them(game, map_name, map_file, leader, mon, flag, away):
	game.set_event_flag(flag, away)
	game.warp(map_name, 5, 12)
	assert game.object_shown(map_file, leader) == (not away)
	assert game.object_shown(map_file, mon) == (not away)
