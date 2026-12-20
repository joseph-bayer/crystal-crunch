"""Scripted scenes whose NPCs walk up to the player: none of them may walk onto the follower. Each
scene is run from an approach that used to leave the follower where an NPC stops, with the battles
skipped, and every frame is checked for an NPC on the follower's tile or drawn over it."""

import pytest

from harness import followers as F
from harness.forms import take_radio_items
from harness.overworld import struct_for_object

STEP = {"up": (0, -1), "down": (0, 1), "left": (-1, 0), "right": (1, 0)}
OBJECT_SPRITE_X = 0x17
OBJECT_SPRITE_Y = 0x18


def direction(frm, to):
	return next(d for d, v in STEP.items() if v == (to[0] - frm[0], to[1] - frm[1]))


def drawn_objects(game):
	"""Visible objects: struct -> (map tile, sprite position)."""
	out = {}
	for s in range(F.NUM_OBJECT_STRUCTS):
		if not F.object_field(game, s, F.OBJECT_SPRITE) or F.object_field(game, s, F.OBJECT_FLAGS1) & F.INVISIBLE:
			continue
		tile = (F.object_field(game, s, F.OBJECT_MAP_X) - 4, F.object_field(game, s, F.OBJECT_MAP_Y) - 4)
		out[s] = tile, (F.object_field(game, s, OBJECT_SPRITE_X), F.object_field(game, s, OBJECT_SPRITE_Y))
	return out


def run_scene(game, map_name, path, walker=None):
	"""Walk path (three tiles: start, then the tile before the trigger, then the trigger) and play
	the scene through, battles won at once. Returns the frames on which an NPC other than the
	player stood on the follower's tile or was drawn over it. With walker (a map file and an object
	const), also those from its arrival on which the follower was on the player's tile or hidden:
	getting out of its way too late."""
	pyboy = game.pyboy
	take_radio_items(game)
	game.warp(map_name, *path[0])
	game.step(direction(path[0], path[1]))
	game.wait(10)
	assert game.position() == path[1]
	bank, address = pyboy.symbol_lookup("Script_startbattle")

	def win_at_once(_):
		registers = pyboy.register_file
		game.poke("wBattleResult", 0)
		sp = registers.SP
		registers.PC = pyboy.memory[sp] | pyboy.memory[sp + 1] << 8
		registers.SP = sp + 2

	pyboy.hook_register(bank, address, win_at_once, None)
	last = direction(path[1], path[2])
	pyboy.button_press(last)
	overlaps = []
	started = False
	try:
		for frame in range(3000):
			game.wait(1)
			if frame == 10:
				pyboy.button_release(last)
			if game.peek("wScriptRunning"):
				started = True
			elif started:
				break
			objects = drawn_objects(game)
			if walker and struct_for_object(game, *walker) in objects:
				hidden = F.object_field(game, F.FOLLOWER_STRUCT, F.OBJECT_FLAGS1) & F.INVISIBLE
				if hidden or objects.get(F.FOLLOWER_STRUCT, (None,))[0] == objects[0][0]:
					overlaps.append((frame, "follower under the player"))
			if F.FOLLOWER_STRUCT in objects:
				tile, (fx, fy) = objects[F.FOLLOWER_STRUCT]
				for s, (other, (x, y)) in objects.items():
					if s in (0, F.FOLLOWER_STRUCT):
						continue
					dx, dy = (x - fx + 128) % 256 - 128, (y - fy + 128) % 256 - 128
					if other == tile or (abs(dx) < 16 and abs(dy) < 16):
						overlaps.append((frame, s, other))
			if frame % 20 == 0 and game.screen_text().strip() and not game.peek("wBattleMode"):
				game.press("a", after=2)
	finally:
		pyboy.button_release(last)
		pyboy.hook_deregister(bank, address)
	assert started, "the scene should have run"
	return overlaps


@pytest.mark.parametrize("path", [
	((20, 16), (21, 16), (22, 16)),
	((24, 16), (23, 16), (22, 16)),
	((23, 17), (23, 16), (22, 16)),
], ids=["from_the_left", "from_the_right", "from_below_right"])
def test_the_bottom_right_cameras_second_grunt_keeps_off_the_follower(game, path):
	"""The second grunt stops on the player's right: the follower steps two left first, as at the
	bottom left camera."""
	assert run_scene(game, "TEAM_ROCKET_BASE_B1F", path) == []
	assert game.position() == (22, 16)


@pytest.mark.parametrize("path", [
	((6, 10), (7, 10), (8, 10)),
	((10, 10), (9, 10), (8, 10)),
], ids=["from_the_left", "from_the_right"])
def test_the_rocket_base_rival_walks_in_without_meeting_the_follower(game, path):
	"""The corridor is one tile tall and the rival comes from the left: a follower there crosses to
	the player's right before he appears."""
	game.poke("wTeamRocketBaseB3FSceneID", 1) # SCENE_TEAMROCKETBASEB3F_RIVAL_ENCOUNTER, before Lance's
	assert run_scene(game, "TEAM_ROCKET_BASE_B3F", path, ("TeamRocketBaseB3F", "TEAMROCKETBASEB3F_RIVAL")) == []


@pytest.mark.parametrize("path", [
	((21, 4), (20, 4), (19, 4)),
	((20, 3), (20, 4), (19, 4)),
	((21, 5), (20, 5), (19, 5)),
	((20, 4), (20, 5), (19, 5)),
], ids=["upper_from_the_right", "upper_from_above_right", "lower_from_the_right", "lower_from_above_right"])
def test_the_underground_rival_keeps_off_the_follower(game, path):
	"""The rival stops on the player's right: a follower there steps round below or above them."""
	walker = ("GoldenrodUndergroundSwitchRoomEntrances", "GOLDENRODUNDERGROUNDSWITCHROOMENTRANCES_RIVAL")
	assert run_scene(game, "GOLDENROD_UNDERGROUND_SWITCH_ROOM_ENTRANCES", path, walker) == []
	px, py = game.position()
	fx = F.object_field(game, F.FOLLOWER_STRUCT, F.OBJECT_MAP_X) - 4
	fy = F.object_field(game, F.FOLLOWER_STRUCT, F.OBJECT_MAP_Y) - 4
	assert (fx, fy) == (px, py + (1 if py == 4 else -1)), "below or above the player"
