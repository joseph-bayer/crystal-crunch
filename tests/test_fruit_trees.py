"""Fruit trees show their fruit in the overworld: the tree is map tiles, and an object standing on it
shows a berry or an apricorn while there is one to pick, nothing once it is picked, and the fruit
back the moment the day turns, without leaving the map. The object's frame and the tree's "nothing
here" text both come from the tree's bit in wFruitTreeFlags."""

import re

import pytest

from harness import data
from harness import overworld as O

OBJECT_FACING = 0x0d # constants/map_object_constants.asm
BERRY, APRICORN, BARE = 0x00, 0x04, 0x08 # FACING_FRUIT_TREE_*: FACING_STEP_DOWN_0, _UP_0, _LEFT_0
OBJECT_PAL_INDEX = 0x21
PAL_OW_RED, PAL_OW_BLUE = 0x00, 0x01 # constants/sprite_data_constants.asm

BERRY_TREE = ("ROUTE_29", "Route29", "ROUTE29_FRUIT_TREE", 12, 2)
APRICORN_TREE = ("ROUTE_37", "Route37", "ROUTE37_FRUIT_TREE1", 13, 5)


def face_tree(game, tree):
	"""Stand below the tree, facing it."""
	map_name, map_file, const, x, y = tree
	game.warp(map_name, x, y + 1)
	game.press("up", hold=2, after=20)
	assert game.position() == (x, y + 1)
	struct = O.struct_for_object(game, map_file, const)
	assert struct is not None, "the tree should be on screen"
	return struct


def facing(game, struct):
	return O.struct_field(game, struct, OBJECT_FACING)


def talk(game, until):
	"""Talk to the tree faced, and on through its text until `until` shows."""
	game.press("a", hold=6, after=20)
	game.wait_for_text("fruit-", timeout=300)
	for _ in range(10):
		game.wait(30)
		if until in game.screen_text():
			return
		game.press("a", hold=6, after=10)
	game.wait_for_text(until, timeout=300)


def close_text(game):
	for _ in range(10):
		if not game.peek("wScriptRunning"):
			return
		game.press("a", hold=6, after=40)
	assert not game.peek("wScriptRunning"), "the tree's text should close"


def pick(game, struct):
	"""Pick the tree faced. Its frame once the fruit is in the bag, while the tree's text is still
	open: the flag is set as "Obtained" shows, and the sprites update with it, before the jingle."""
	talk(game, "Obtained")
	assert game.peek("wScriptRunning"), "the tree's text should still be open"
	picked = facing(game, struct)
	close_text(game)
	return picked


def turn_the_day(game):
	"""Stamp the daily reset timer yesterday: the overworld loop resets the day on its own."""
	game.poke("wDailyResetTimer", 1)
	game.poke("wDailyResetTimer", (game.peek("wCurDay") - 1) % 140, 1)
	game.wait(10)


def test_a_berry_tree_shows_a_berry(game):
	struct = face_tree(game, BERRY_TREE)
	assert facing(game, struct) == BERRY


def test_an_apricorn_tree_shows_an_apricorn(game):
	struct = face_tree(game, APRICORN_TREE)
	assert facing(game, struct) == APRICORN


@pytest.mark.parametrize("tree", [BERRY_TREE, APRICORN_TREE], ids=["berry", "apricorn"])
def test_the_fruit_stays_while_the_trees_text_is_open(game, tree):
	"""Scripts hide an object whose sprite covers a tile they take for text (CheckObjectCoveredByTextbox);
	the tree's tiles mustn't be among them, or the fruit vanishes the moment the tree is talked to."""
	struct = face_tree(game, tree)
	shown = facing(game, struct)
	game.press("a", hold=6, after=20)
	game.wait_for_text("fruit-", timeout=300)
	assert game.peek("wScriptRunning")
	assert facing(game, struct) == shown


@pytest.mark.parametrize("tree, pal", [(BERRY_TREE, PAL_OW_BLUE), (APRICORN_TREE, PAL_OW_RED)],
	ids=["berry blue", "red apricorn red"])
def test_the_fruit_has_its_own_color(game, tree, pal):
	struct = face_tree(game, tree)
	assert O.struct_field(game, struct, OBJECT_PAL_INDEX) == pal


@pytest.mark.parametrize("tree", [BERRY_TREE, APRICORN_TREE], ids=["berry", "apricorn"])
def test_picking_leaves_the_tree_bare_at_once(game, tree):
	struct = face_tree(game, tree)
	assert pick(game, struct) == BARE, "no fruit while the text that gives it is still open"
	game.wait(10)
	assert facing(game, struct) == BARE


def test_a_bare_tree_has_nothing_here(game):
	struct = face_tree(game, BERRY_TREE)
	pick(game, struct)
	talk(game, "nothing")
	close_text(game)
	assert facing(game, struct) == BARE


def test_the_day_turning_brings_the_fruit_back_on_the_same_map(game):
	struct = face_tree(game, BERRY_TREE)
	pick(game, struct)
	turn_the_day(game)
	assert facing(game, struct) == BERRY, "the fruit should come back without leaving the map"
	assert pick(game, struct) == BARE, "and the tree should give it, not say there's nothing here"


def test_an_old_save_holding_a_past_days_trees_gets_them_back(game):
	"""Saves from before this kept a passed day's picked trees until a tree was talked to: the
	all-trees flag clear, the trees' bits still set. The tree shows its fruit and gives it."""
	struct = face_tree(game, BERRY_TREE)
	pick(game, struct)
	dailyflags1 = game.peek("wDailyFlags1")
	game.poke("wDailyFlags1", dailyflags1 & ~(1 << 4)) # DAILYFLAGS1_ALL_FRUIT_TREES_F
	game.wait(10)
	assert facing(game, struct) == BERRY
	assert pick(game, struct) == BARE


def fruit_tree_objects():
	"""(map, tree on the object, tree in its script) for every fruittree_event."""
	for path in data.asm_files("maps/*.asm"):
		text = data.read(path)
		for match in re.finditer(r"^\tfruittree_event\s+\d+,\s*\d+,\s*(FRUITTREE_\w+),\s*(\w+)$", text, re.M):
			script = re.search(r"^%s:\n\tfruittree (FRUITTREE_\w+)$" % match[2], text, re.M)
			yield path, match[1], script and script[1]


def test_every_tree_object_names_its_scripts_tree():
	objects = list(fruit_tree_objects())
	assert len(objects) == 44
	for path, on_object, in_script in objects:
		assert on_object == in_script, "%s: the object shows %s, its script gives %s" % (path, on_object, in_script)


def test_no_fruit_tree_object_is_left_without_fruit():
	"""Every SPRITE_FRUIT_TREE object goes through fruittree_event, which gives it its frames."""
	for path in data.asm_files("maps/*.asm"):
		assert "SPRITE_FRUIT_TREE" not in data.read(path), path


def tileset_files(tileset):
	name = tileset[len("TILESET_"):].lower()
	meta = (data.ROOT / ("data/tilesets/%s_metatiles.bin" % name)).read_bytes()
	attr = (data.ROOT / ("data/tilesets/%s_attributes.bin" % name)).read_bytes()
	coll = re.findall(r"^\ttilecoll (\w+), (\w+), (\w+), (\w+)", data.read("data/tilesets/%s_collision.asm" % name), re.M)
	return meta, attr, coll


def test_every_tree_is_a_solid_tree_in_the_map():
	"""The tree under each fruit object is drawn in the map: its square's four tiles come from VRAM
	bank 1 below $7f, the same tree as every other tree that gives that kind of fruit, and it blocks
	the way."""
	widths = {name: int(width) for name, width in
		re.findall(r"^\tmap_const (\w+),\s*(\d+),", data.read("constants/map_constants.asm"), re.M)}
	tilesets = dict(re.findall(r"^\tmap (\w+), (TILESET_\w+),", data.read("data/maps/maps.asm"), re.M))
	items = dict(re.findall(r"^\tfruittree_const (\w+),\s*(\w+)", data.read("constants/script_constants.asm"), re.M))
	consts = data.map_constants_by_file()
	trees = {}
	for path in data.asm_files("maps/*.asm"):
		map_file = path[len("maps/"):-len(".asm")]
		for x, y, tree in re.findall(r"^\tfruittree_event\s+(\d+),\s*(\d+),\s*FRUITTREE_(\w+),", data.read(path), re.M):
			x, y = int(x), int(y)
			width = widths[consts[map_file]]
			block = (data.ROOT / ("maps/%s.ablk" % map_file)).read_bytes()[(y // 2) * width + x // 2]
			meta, attr, coll = tileset_files(tilesets[map_file])
			quadrant = (y % 2) * 2 + x % 2
			assert coll[block][quadrant] == "WALL", "%s (%d, %d): the tree should block the way" % (map_file, x, y)
			square = []
			for row in (0, 1):
				for col in (0, 1):
					i = block * 16 + ((y % 2) * 2 + row) * 4 + (x % 2) * 2 + col
					assert attr[i] & 8 and meta[i] < 0x7f, "%s (%d, %d): not a tree tile" % (map_file, x, y)
					square.append(meta[i])
			kind = "apricorn" if "APRICORN" in items[tree] else "berry"
			trees.setdefault(kind, set()).add(tuple(square))
	assert len(trees["berry"]) == 1 and len(trees["apricorn"]) == 1, trees
	assert trees["berry"] != trees["apricorn"]
