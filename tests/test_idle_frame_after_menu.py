"""An idling Pokémon object (a wanderer, the follower) paused on its second frame: the start menu
holds that frame, and after the menu closes the idle cycle starts over on the first frame at its
usual pace. It used to flick back to the second frame for the rest of that frame's count, then on."""

import pytest

from harness import constants
from harness import followers as F
from test_follower_anim import tiles
from test_moped import with_follower
from test_overworld_mons import find_wanderer, pin_wanderer

OBJECT_ACTION = 0x0b
OBJECT_FACING = 0x0d
ROUTE_33_STAND = (8, 14)
SHORTEST_RUN = 14 # each frame shows for 16, less the frames the sprites take to reload


def idle_action():
	return constants._consts(constants.ROOT / "constants" / "map_object_constants.asm")["OBJECT_ACTION_FOLLOWER_IDLE"]


def wanderer(game):
	game.warp("ROUTE_33", *ROUTE_33_STAND)
	struct = find_wanderer(game)
	pin_wanderer(game, struct, (ROUTE_33_STAND[0] + 2, ROUTE_33_STAND[1]))
	game.wait(30)
	return struct


def follower(game):
	with_follower(game)
	game.wait(30)
	return F.FOLLOWER_STRUCT


@pytest.mark.parametrize("setup", [wanderer, follower], ids=["route_33_wanderer", "follower"])
def test_the_idle_cycle_restarts_after_the_menu(game, setup):
	struct = setup(game)
	assert F.object_field(game, struct, OBJECT_ACTION) == idle_action()
	# Just turned to its second frame
	for second in (False, True):
		for _ in range(40):
			if bool(F.object_field(game, struct, OBJECT_FACING) & 1) == second:
				break
			game.wait(1)
	bank = 0 if struct < F.FIRST_VRAM1_OBJECT_STRUCT else 1
	# The facing picks four tiles: down at +0, up at +4, left and right (mirrored) at +8
	facing = min(F.object_field(game, struct, OBJECT_FACING) & 0b1100, 8)
	first = (F.object_field(game, struct, F.OBJECT_SPRITE_TILE) & 0x7f) + facing
	frames = (tiles(game, bank, first), tiles(game, bank, first + (0x80 if bank == 0 else 0x40)))
	assert frames[0] != frames[1]

	def shown():
		"""The frame on screen: the facing's bit 0, or the standing tiles, which the menu holds the
		second frame in."""
		if F.object_field(game, struct, OBJECT_FACING) & 1:
			return 2
		return frames.index(tiles(game, bank, first)) + 1

	assert shown() == 2, "on its second frame"
	game.press("start", after=40)
	assert "EXIT" in game.screen_text(), "the start menu is open"
	assert shown() == 2, "held on its second frame"
	game.press("b", after=0)

	log = []
	for _ in range(50):
		game.wait(1)
		log.append(shown())
	runs = []
	for frame in log:
		if runs and runs[-1][0] == frame:
			runs[-1][1] += 1
		else:
			runs.append([frame, 1])
	# Past the held frame, and not the last run, which the log cuts short
	assert len(runs) >= 3, "frame, frames shown: %s" % runs
	assert runs[1][0] == 1, "back on the first frame: %s" % runs
	assert all(length >= SHORTEST_RUN for _, length in runs[1:-1]), "frame, frames shown: %s" % runs
