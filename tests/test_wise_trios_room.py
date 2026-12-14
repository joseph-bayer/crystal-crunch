"""Wise Trio's Room: before Koji lets you through, stepping onto the door tile has a sage walk you
two steps back. The follower is pushed along with you, taking your steps in your direction. It used
to swap places with you on the first step and end up on the sage's tile."""

import pytest

from harness import followers as F
from harness.forms import take_radio_items
from test_follower_warps import follower

OBJECT_MAP_X, OBJECT_MAP_Y = 0x10, 0x11
DOOR = (7, 4) # the coord event's tile
SAGE_HOME = (7, 5)


def structs(game):
	"""{struct: (x, y)} for every object struct in use but the player's and the follower's."""
	out = {}
	for s in range(2, 13):
		if F.object_field(game, s, 0): # a sprite
			out[s] = (F.object_field(game, s, OBJECT_MAP_X) - 4, F.object_field(game, s, OBJECT_MAP_Y) - 4)
	return out


# two steps to the door tile, so the follower is behind you: on your left, or above you
@pytest.mark.parametrize("start, step, path", [
	((5, 4), "right", [(6, 4), (5, 4), (4, 4)]),
	((7, 2), "down", [(7, 3), (6, 3), (5, 3)]),
], ids=["from the left", "from above"])
def test_pushed_back_by_the_sage_the_follower_is_pushed_along_with_you(game, start, step, path):
	take_radio_items(game)
	game.warp("WISE_TRIOS_ROOM", *start)
	game.step(step)
	game.wait(20)
	sage, = [s for s, tile in structs(game).items() if tile == SAGE_HOME]
	game.step(step) # onto the door tile: the sage reacts
	overlaps = set()
	tiles = [follower(game)[0]]
	for frame in range(900):
		game.wait(1)
		if frame > 150 and frame % 30 == 0 and game.position() != DOOR:
			game.press("a") # through the sage's text, once you're pushed back
		follower_tile, shown = follower(game)
		if follower_tile != tiles[-1]:
			tiles.append(follower_tile)
		if shown and follower_tile in structs(game).values():
			overlaps.add(follower_tile)
		if F.script_done(game) and structs(game)[sage] == SAGE_HOME and game.position() != DOOR:
			break
	game.wait(30)
	assert game.position() == (5, 4)
	assert tiles == path, "the follower went %s" % tiles
	assert follower(game) == (path[-1], True), follower(game)
	assert structs(game)[sage] == SAGE_HOME
	assert not overlaps, "the follower stood on someone's tile at %s" % sorted(overlaps)
