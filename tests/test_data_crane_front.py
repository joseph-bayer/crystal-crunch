"""No one stands in front of a crane game.

A crane game is used from the one tile below it, facing up. Mahogany's and Saffron's Pokémon
Centers had a wanderer starting on that tile, so it blocked the machine each time you came in and
often after; Route 10's had a Gym Guide standing on it for good. So no object may start on a crane
game's front tile, or reach it within its movement radius (a mover keeps to start ± radius)."""

import re

import pytest

from harness import data

CRANE = re.compile(r"bg_event\s+(\d+),\s*(\d+),\s*BGEVENT_UP,\s*\w*CraneGameScript\b")
OBJECT = re.compile(r"object_event\s+(\d+),\s*(\d+),\s*(SPRITE_\w+),\s*SPRITEMOVEDATA_\w+,\s*(\d+),\s*(\d+),")


def crane_maps():
	for path in sorted((data.ROOT / "maps").glob("*.asm")):
		text = path.read_text(encoding="utf-8")
		for match in CRANE.finditer(text):
			x, y = int(match[1]), int(match[2])
			yield pytest.param(text, (x, y + 1), id=path.stem)


@pytest.mark.parametrize("text, front", list(crane_maps()))
def test_no_one_can_stand_in_front_of_the_crane_game(text, front):
	fx, fy = front
	for match in OBJECT.finditer(text):
		x, y, sprite, rx, ry = int(match[1]), int(match[2]), match[3], int(match[4]), int(match[5])
		assert not (abs(fx - x) <= rx and abs(fy - y) <= ry), \
			"%s at (%d, %d), radius %d x %d, can stand on the crane game's front tile %s" % (sprite, x, y, rx, ry, front)


def test_every_crane_game_is_checked():
	assert len(list(crane_maps())) >= 20
