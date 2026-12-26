"""Returning the captain's granddaughter on the Fast Ship: the screen fades, the player walks to
grandpa's cabin, and the follower trails behind, then stands on the player's left rather than on the
wall below the doorway. It must never end up on the player's tile."""

import pytest

from harness import constants
from harness import followers as F
from harness.legendaries import SCIENTIST_SPOT
from harness.overworld import struct_position

PLAYER_STRUCT = 0


@pytest.mark.parametrize("spot, facing", [
	((2, 26), "up"),
	((1, 25), "right"),
], ids=["from_below", "from_the_left"])
def test_the_follower_stays_off_the_player(game, spot, facing):
	F.take_radio_items(game)
	game.set_event_flag("EVENT_FAST_SHIP_CABINS_SE_SSE_CAPTAINS_CABIN_TWIN_2", False)
	game.warp("FAST_SHIP_CABINS_SE_SSE_CAPTAINS_CABIN", *spot)
	assert game.object_shown("FastShipCabins_SE_SSE_CaptainsCabin", "FASTSHIPCABINS_SE_SSE_CAPTAINSCABIN_TWIN2")
	game.press(facing)
	assert not F.object_field(game, F.FOLLOWER_STRUCT, F.OBJECT_FLAGS1) & F.INVISIBLE, "a follower to watch"

	game.pyboy.button("a", 3)
	on_the_player = []
	started = False
	for frame in range(3000):
		game.wait(1)
		if game.peek("wScriptRunning"):
			started = True
		elif started:
			break
		# The player's struct, not wXCoord: that moves at the end of a step, the structs at its start
		if struct_position(game, F.FOLLOWER_STRUCT) == struct_position(game, PLAYER_STRUCT):
			on_the_player.append(frame)
		if frame % 20 == 10 and game.screen_text().strip():
			game.pyboy.button("a", 3)
	assert started, "the scene should have run"
	assert not game.peek("wScriptRunning"), "the scene should have ended"
	assert on_the_player == []
	px, py = game.position()
	assert struct_position(game, F.FOLLOWER_STRUCT) == (px - 1, py), "on the player's left"


def test_the_debug_warp_sets_up_the_scene(game):
	"""The debug Scientist's WARPS -> FAST SHIP puts the first trip back as it stands before the
	granddaughter is found, even after she has been, and leaves the player below the captain's room
	door; walking in and talking to her runs the scene with the follower kept off the player."""
	F.take_radio_items(game)
	game.set_event_flag("EVENT_FAST_SHIP_CABINS_SE_SSE_CAPTAINS_CABIN_TWIN_2", True)
	game.set_event_flag("EVENT_FAST_SHIP_FOUND_GIRL", True)
	game.warp("PLAYERS_HOUSE_2F", *SCIENTIST_SPOT)
	game.press("up")
	game.press("a")
	game.wait_for_text("WARPS")
	game.choose("WARPS")
	game.wait_for_text("FAST SHIP")
	game.choose("FAST SHIP")
	game.wait(240)
	assert game.position() == (3, 14)
	assert game.current_map() == constants.maps()["FAST_SHIP_1F"]
	game.press("up", hold=12, after=120)
	assert game.position() == (2, 33)
	assert game.object_shown("FastShipCabins_SE_SSE_CaptainsCabin", "FASTSHIPCABINS_SE_SSE_CAPTAINSCABIN_TWIN2")
	assert not game.object_shown("FastShipCabins_SE_SSE_CaptainsCabin", "FASTSHIPCABINS_SE_SSE_CAPTAINSCABIN_TWIN1")
	assert game.object_shown("FastShipCabins_SE_SSE_CaptainsCabin", "FASTSHIPCABINS_SE_SSE_CAPTAINSCABIN_GENTLEMAN")
