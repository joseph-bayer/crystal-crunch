"""Ice Path's sprites wear their day colors at any hour; its background keeps its own fixed palette.

The clock is set to night first: the test ROM's clock reads day, which can't tell a map pinned to
day from one that follows the clock."""

import pytest

from harness.alt_shiny import call

DAY, NITE = 1, 2 # wTimeOfDayPal values
NUM_DAYTIMES = 4
PALETTE_SIZE = 8
NIGHT_HOUR = 22
OBJECT_PALETTE = 0x06
OBJECT_PAL_INDEX = 0x21
OAM_PALETTE = 0x07

ICE_PATH = [
	("ICE_PATH_1F", 4, 19),
	("ICE_PATH_B1F", 3, 15),
	("ICE_PATH_B2F_MAHOGANY_SIDE", 17, 1),
	("ICE_PATH_B2F_BLACKTHORN_SIDE", 3, 15),
	("ICE_PATH_B3F", 3, 5),
]


def set_night(game):
	"""Set the clock to NIGHT_HOUR. UpdateTime runs on a copy, since a call never gives the game
	back; only the start-hour offset it worked out is kept."""
	state = game.save_state()
	call(game, "UpdateTime")
	start_hour = (game.peek("wStartHour") + NIGHT_HOUR - game.peek("hHours")) % 24
	game.load_state(state)
	game.poke("wStartHour", start_hour)


def rom_bytes(game, symbol, offset, count):
	bank, address = game.pyboy.symbol_lookup(symbol)
	return [game.pyboy.memory[bank, address + offset + i] for i in range(count)]


def map_object_pal(game, pal, time):
	"""The 8 bytes of PAL_OW_* `pal` at daytime `time`, from MapObjectPals in the ROM."""
	_, start = game.pyboy.symbol_lookup("MapObjectPals")
	_, end = game.pyboy.symbol_lookup("SingleObjectPals")
	per_time = (end - start) // (NUM_DAYTIMES * PALETTE_SIZE)
	return rom_bytes(game, "MapObjectPals", (time * per_time + pal) * PALETTE_SIZE, PALETTE_SIZE)


def player_obj_pal(game):
	"""The player's PAL_OW_* and the 8 bytes of the OBJ palette slot their sprite uses."""
	pal = game.peek("wObjectStructs", OBJECT_PAL_INDEX)
	slot = game.peek("wObjectStructs", OBJECT_PALETTE) & OAM_PALETTE
	return pal, game.peek("wOBPals1", slot * PALETTE_SIZE, PALETTE_SIZE)


@pytest.mark.parametrize("map_name, x, y", ICE_PATH, ids=[m for m, _, _ in ICE_PATH])
def test_ice_path_sprites_are_day_at_night(game, map_name, x, y):
	set_night(game)
	game.warp(map_name, x, y)
	assert game.peek("wTimeOfDay") == NITE, "the clock should read night"
	assert game.peek("wTimeOfDayPal") & 3 == DAY
	assert game.peek("wBGPals1", 0, 8 * PALETTE_SIZE) == rom_bytes(game, "IcePathPalette", 0,
		8 * PALETTE_SIZE), "the background keeps Ice Path's own palette"
	pal, colors = player_obj_pal(game)
	assert map_object_pal(game, pal, DAY) != map_object_pal(game, pal, NITE)
	assert colors == map_object_pal(game, pal, DAY), "the player wears day colors"


def test_other_caves_stay_night(game):
	set_night(game)
	game.warp("UNION_CAVE_1F", 5, 19)
	assert game.peek("wTimeOfDay") == NITE
	assert game.peek("wTimeOfDayPal") & 3 == NITE
	pal, colors = player_obj_pal(game)
	assert colors == map_object_pal(game, pal, NITE)
