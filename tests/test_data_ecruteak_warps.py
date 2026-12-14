"""Every warp into Ecruteak City leads back out through the door it came in by.

A second Dance Theater door was put in the middle of Ecruteak's warp list, which renumbered every
warp after it: the Mart's exit came out of the theater, the Gym's out of the Mart, and so on. This
reads the warp lists of Ecruteak and every map it leads to and checks each pair goes both ways."""

import re

import pytest

from harness import data

CITY = "EcruteakCity"


def map_files():
	"""{MAP_CONST: map file name} from the map headers."""
	attributes = re.findall(r"map_attributes (\w+), (\w+),", data.read("data/maps/attributes.asm"))
	return {const: name for name, const in attributes}


def warp_list(name):
	"""[(x, y, destination map const, destination warp number)] in order."""
	return [(int(x), int(y), dest, int(n)) for x, y, dest, n in re.findall(
		r"^\twarp_event\s+(\d+),\s*(\d+),\s*(\w+),\s*(\d+)", data.read(f"maps/{name}.asm"), re.M)]


def pairs():
	files = map_files()
	for x, y, dest, n in warp_list(CITY):
		yield pytest.param(x, y, files[dest], n, id=f"{dest}-{n}")


@pytest.mark.parametrize("x, y, dest, n", list(pairs()))
def test_the_way_in_leads_back_out_the_same_door(x, y, dest, n):
	inside = warp_list(dest)
	assert n <= len(inside), f"{dest} has no warp {n}"
	_, _, back, m = inside[n - 1]
	assert back == "ECRUTEAK_CITY", f"{dest} warp {n} leads to {back}"
	city = warp_list(CITY)
	bx, by, _, _ = city[m - 1]
	# a two-tile entrance (a gate's edge, the Wise Trio's carpet) has one warp per tile
	assert abs(bx - x) + abs(by - y) <= 1, \
		f"in at ({x}, {y}), {dest} warp {n} leads out at ({bx}, {by})"
