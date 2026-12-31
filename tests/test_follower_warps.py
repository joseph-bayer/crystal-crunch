"""The follower through warps, like Pikachu in Yellow: no Poké Ball after a door. Entering a
building (or after a whiteout) it stands beside the player at once, on the first tile it could
stand on to their right, left, below or above (facing left or right: a tile below or above like the
player's own first, so through a gate's east or west edge it stands on the other carpet tile, then
below, above, behind or ahead). Leaving through a door, staircase or cave entrance,
the player is walked off it and the follower comes out of it behind them. Through a pit or a hole
it drops from the ceiling onto that tile, a beat after the player. Fly, Teleport, Escape Rope, Dig
and warp pads put it in its ball, and it comes out on the first step there. The bike and surfing
still keep it in its ball.

The harness's own warp (game.warp) is the warp script command's, the same map setup as a
whiteout."""

import pytest

from harness import data, overworld
from harness.forms import take_radio_items
from test_moped import pin_wanderers_aside

# wFollowerFlags bits (constants/ram_constants.asm)
FOLLOWER_INVISIBLE = 1 << 0
FOLLOWER_IN_POKEBALL = 1 << 3
FOLLOWER_RIDING = 1 << 6

PLAYER_BIKE = 1 # wPlayerState

# Cherrygrove's Pokémon Center door, and the doormat it leads to
CENTER_DOOR = ("CHERRYGROVE_CITY", 29, 3)
CENTER_MAT = ("CHERRYGROVE_POKECENTER_1F", 3, 7)


def follower(game):
	"""The follower object's tile, and whether it's drawn."""
	x, y = game.peek("wObject1MapX") - 4, game.peek("wObject1MapY") - 4
	return (x, y), not game.peek("wObject1Flags") & 1 and game.peek("wObject1Sprite") != 0


def walk_through(game, direction, map_name):
	"""Step into a warp and wait for map_name to load and settle."""
	game.step(direction)
	for _ in range(300):
		if game.in_map(map_name) and game.peek("wMapStatus") == 2: # MAPSTATUS_HANDLE
			break
		game.wait(1)
	assert game.in_map(map_name)
	game.wait(20)


def test_entering_a_building_the_follower_is_already_beside_the_player(game):
	take_radio_items(game)
	name, x, y = CENTER_DOOR
	game.warp(name, x, y + 1)
	walk_through(game, "up", CENTER_MAT[0])
	assert game.position() == CENTER_MAT[1:]
	assert not game.peek("wFollowerFlags") & FOLLOWER_IN_POKEBALL
	# Right of the left doormat is the right one: a warp carpet will do
	assert follower(game) == ((CENTER_MAT[1] + 1, CENTER_MAT[2]), True), follower(game)


def drawn(game, struct):
	"""Whether the shadow OAM holds any of an object struct's 12 tiles (standing or walking), for the
	struct's slot below the VRAM bank 1 structs, as the player's and the follower's are."""
	first = game.peek("wObject%dSpriteTile" % struct) & 0x7f if struct else 0
	raw = game.peek("wShadowOAM", 0, 160)
	return any(first <= raw[i + 2] & 0x7f < first + 12 for i in range(0, 160, 4) if raw[i] not in (0, 160))


def test_entering_a_building_the_follower_appears_with_the_player(game):
	"""It used to be drawn nine frames after the player, partway into the fade-in: placed after the
	map's sprites were drawn, it waited for the objects to run again."""
	take_radio_items(game)
	name, x, y = CENTER_DOOR
	game.warp(name, x, y + 2)
	game.step("up") # the follower behind, as walking up to a door
	game.wait(20)
	game.pyboy.button_press("up")
	player = follower_frame = None
	# The old map's sprites stay up for a few frames into the new map: the new map's start when they
	# change, cleared or redrawn
	switched, previous = False, None
	for frame in range(120):
		game.wait(1)
		if frame == 20:
			game.pyboy.button_release("up")
		if not game.in_map(CENTER_MAT[0]) or game.peek("hOAMUpdate"):
			continue
		if not switched:
			oam = game.peek("wShadowOAM", 0, 160)
			switched = previous is not None and oam != previous
			previous = oam
			if not switched:
				continue
		if player is None and drawn(game, 0):
			player = frame
		if follower_frame is None and drawn(game, 1):
			follower_frame = frame
	assert player is not None and follower_frame is not None, (player, follower_frame)
	# One frame apart at most: the player is drawn as the map loads, the follower placed next, both
	# while the screen is still white
	assert follower_frame - player <= 1, "the follower came %d frames after the player" % (follower_frame - player)


def test_leaving_a_building_the_follower_comes_out_of_the_door_behind_the_player(game):
	take_radio_items(game)
	game.warp(*CENTER_MAT)
	game.wait(10)
	walk_through(game, "down", CENTER_DOOR[0])
	# The player is walked off the door; the follower comes out of it behind them
	for _ in range(60):
		if game.position() != CENTER_DOOR[1:]:
			break
		game.wait(1)
	game.wait(20)
	assert game.position() == (CENTER_DOOR[1], CENTER_DOOR[2] + 1)
	assert follower(game) == (CENTER_DOOR[1:], True), follower(game)
	assert not game.peek("wFollowerFlags") & FOLLOWER_IN_POKEBALL


def test_after_a_warp_the_follower_tries_right_then_left(game):
	take_radio_items(game)
	name = CENTER_MAT[0]
	game.warp(name, 8, 4)
	assert follower(game) == ((9, 4), True), "right of the player: %s" % (follower(game),)
	game.warp(name, 9, 4) # a wall to the right
	assert follower(game) == ((8, 4), True), "left of the player: %s" % (follower(game),)
	assert game.peek("wFollowerFlags") == 0, "out, not hidden or in a ball"


@pytest.mark.parametrize("start, direction, arrival", [
	(("ICE_PATH_B3F", 14, 5), "right", ("ICE_PATH_B2F_BLACKTHORN_SIDE", "IcePathB2FBlackthornSide", 3, 3)),
	(("ICE_PATH_B3F", 16, 5), "left", ("ICE_PATH_B2F_BLACKTHORN_SIDE", "IcePathB2FBlackthornSide", 3, 3)),
	(("UNION_CAVE_B1F", 2, 33), "right", ("UNION_CAVE_1F", "UnionCave1F", 3, 33)),
	(("WHIRL_ISLAND_SW", 4, 15), "left", ("WHIRL_ISLAND_NW", "WhirlIslandNW", 3, 15)),
])
def test_off_a_ladder_the_follower_never_stands_on_a_wall_edge(game, start, direction, arrival):
	"""Stepping onto a ladder sideways, the follower tries below the player first. Below these
	ladders is a wall edge, the rock face under the ladder's ledge: the player can walk down off it,
	so it counted as floor, and the follower stood on the rock as though up on the ledge."""
	take_radio_items(game)
	game.warp(*start)
	name, map_file, x, y = arrival
	walk_through(game, direction, name)
	assert game.position() == (x, y)
	(fx, fy), shown = follower(game)
	assert shown and abs(fx - x) + abs(fy - y) == 1, "beside the player: %s" % ((fx, fy),)
	assert overworld.collision(map_file)[(fx, fy)] == "FLOOR", \
		"on %s at %s" % (overworld.collision(map_file)[(fx, fy)], (fx, fy))


def test_off_a_ladder_the_follower_does_not_count_itself_in_the_way(game):
	"""Down Tin Tower 5F's ladder at (17,15), the only free tile beside the player on 4F is (16,15),
	where the follower stood upstairs. Its object still held those coordinates, so it counted as
	someone standing there, and with nowhere else free it was left on the player's own tile."""
	take_radio_items(game)
	game.warp("TIN_TOWER_5F", 16, 15)
	walk_through(game, "right", "TIN_TOWER_4F")
	assert game.position() == (17, 15)
	assert follower(game) == ((16, 15), True), follower(game)


def test_through_a_door_with_nowhere_beside_free_the_follower_waits_in_its_ball(game):
	"""Every tile beside the doormat taken (made to look taken here): it used to be left standing on
	the player's tile, drawn with them. Now its ball, out on the first step, as after a fall."""
	pyboy = game.pyboy
	bank, ground = pyboy.symbol_lookup("CanFollowerStandAt.ground")
	_, taken = pyboy.symbol_lookup("CanFollowerStandAt.no")
	take_radio_items(game)
	name, x, y = CENTER_DOOR
	game.warp(name, x, y + 1)

	def take(_):
		if game.in_map(CENTER_MAT[0]):
			pyboy.register_file.PC = taken

	pyboy.hook_register(bank, ground, take, None)
	try:
		walk_through(game, "up", CENTER_MAT[0])
	finally:
		pyboy.hook_deregister(bank, ground)
	flags = game.peek("wFollowerFlags")
	assert flags & FOLLOWER_IN_POKEBALL and flags & FOLLOWER_INVISIBLE, "in its ball: %s" % bin(flags)
	assert not follower(game)[1]
	game.step("up")
	game.wait(40)
	assert not game.peek("wFollowerFlags") & FOLLOWER_IN_POKEBALL
	assert follower(game)[1], "out of its ball"


PARK_GATE = "ROUTE_36_NATIONAL_PARK_GATE"


@pytest.mark.parametrize("outside, direction, landing, carpet", [
	(("ROUTE_36", 19, 8), "left", (9, 4), (9, 5)),
	(("ROUTE_36", 19, 9), "left", (9, 5), (9, 4)),
	(("NATIONAL_PARK", 32, 18), "right", (0, 4), (0, 5)),
	(("NATIONAL_PARK", 32, 19), "right", (0, 5), (0, 4)),
])
def test_entering_a_gate_from_the_side_the_follower_is_on_the_carpet(game, outside, direction, landing, carpet):
	"""It used to stand on the tile ahead of the player, off the carpet: right and left came first,
	and behind the player is the gate's edge. Past both carpet tiles is floor, so from the bottom
	one, just trying below first would miss the carpet too."""
	take_radio_items(game)
	game.warp(*outside)
	game.step(direction) # onto the gate's doorway
	game.wait(20)
	walk_through(game, direction, PARK_GATE)
	assert game.position() == landing
	assert follower(game) == (carpet, True), follower(game)
	assert not game.peek("wFollowerFlags") & FOLLOWER_IN_POKEBALL


@pytest.mark.parametrize("door, landing, carpet", [
	(22, (5, 13), (6, 13)),
	(23, (6, 13), (5, 13)),
])
def test_through_either_dance_theater_door_both_land_on_the_carpet(game, door, landing, carpet):
	"""Ecruteak's Dance Theater has two doors. Its right door led to the left carpet tile, and through
	the right carpet tile the follower stood on the floor to its right: right comes first, and only
	the gate's sideways arrivals looked for the other carpet tile. Back out, each carpet tile leads to
	its own door."""
	take_radio_items(game)
	game.warp("ECRUTEAK_CITY", door, 22)
	walk_through(game, "up", "DANCE_THEATER")
	assert game.position() == landing
	assert follower(game) == (carpet, True), follower(game)
	walk_through(game, "down", "ECRUTEAK_CITY")
	assert game.position() == (door, 22), "walked off the door it came out of"
	game.wait(20)
	assert follower(game) == ((door, 21), True), follower(game)


def test_after_a_warp_on_the_bike_the_follower_stays_in_its_ball(game):
	take_radio_items(game)
	game.warp("CHERRYGROVE_CITY", 20, 10)
	game.poke("wPlayerState", PLAYER_BIKE)
	game.warp("ROUTE_30", 10, 40)
	flags = game.peek("wFollowerFlags")
	assert flags & FOLLOWER_RIDING and flags & FOLLOWER_IN_POKEBALL, bin(flags)
	assert not follower(game)[1], "it rides in its ball"


def test_a_follower_healed_away_from_a_nurse_comes_back_out(game):
	"""A map loaded while the follower had fainted left its object masked, and nothing it was
	healed by brought it back until the next map load. Revived, it comes out of its ball on the
	first step."""
	take_radio_items(game)
	game.poke("wPartyMon1HP", 0, 0)
	game.poke("wPartyMon1HP", 0, 1)
	game.warp("CHERRYGROVE_CITY", 20, 10) # on land: (10, 10) was the sea, so the player was surfing
	assert not follower(game)[1]
	game.poke("wPartyMon1HP", 50, 1) # healed, the way a Potion would
	game.press("start", after=30) # closing a menu puts the follower back...
	game.press("b", after=30)
	flags = game.peek("wFollowerFlags")
	assert flags & FOLLOWER_IN_POKEBALL and not follower(game)[1], "...in its ball: %s" % bin(flags)
	start = game.position()
	game.step("down")
	game.wait(40) # ...which opens on the first step
	assert not game.peek("wFollowerFlags") & FOLLOWER_IN_POKEBALL
	assert follower(game) == (start, True), "out where the player stepped from: %s" % (follower(game),)


def queue_script(game, symbol):
	"""Run a field move's script, as it runs once the move is chosen, through the slot the game
	runs a waiting script from on the next idle frame (RunMemScript)."""
	bank, address = game.pyboy.symbol_lookup(symbol)
	game.poke("wMapReentryScriptBank", bank)
	game.poke("wMapReentryScriptAddress", address & 0xff)
	game.poke("wMapReentryScriptAddress", address >> 8, 1)
	game.poke("wMapReentryScriptQueueFlag", 1)


@pytest.mark.parametrize("move", ["fly", "teleport", "escape_rope", "dig"])
def test_travelling_by_a_move_the_follower_comes_out_of_its_ball(game, move):
	"""Fly, Teleport, Escape Rope and Dig: it arrives in its ball and comes out on the first step."""
	take_radio_items(game)
	values = data.global_constants().values
	game.warp("CHERRYGROVE_CITY", 20, 10)
	if move in ("fly", "teleport"):
		destination = "NEW_BARK_TOWN"
		game.poke("wDefaultSpawnpoint", values["SPAWN_NEW_BARK"])
	else:
		# the warp it leads to: Cherrygrove's Pokémon Center door, from the Center
		destination = CENTER_DOOR[0]
		game.warp(*CENTER_MAT)
		group, number = data_map(game, CENTER_DOOR[0])
		game.poke("wNextWarp", 2)
		game.poke("wNextMapGroup", group)
		game.poke("wNextMapNumber", number)
	queue_script(game, {
		"fly": "FlyFunction.FlyScript",
		"teleport": "TeleportFunction.TeleportScript",
		"escape_rope": "EscapeRopeOrDig.UsedEscapeRopeScript",
		"dig": "EscapeRopeOrDig.UsedDigScript",
	}[move])
	in_ball_there = False
	for frame in range(600):
		game.wait(1)
		if not game.in_map(destination):
			if frame % 10 == 0:
				game.press("a", after=0) # past "used DIG!" and the like
			continue
		in_ball_there |= bool(game.peek("wFollowerFlags") & FOLLOWER_IN_POKEBALL)
		if game.peek("wScriptRunning") == 0 and game.peek("wMapStatus") == 2:
			break
	assert game.in_map(destination), game.current_map()
	assert in_ball_there, "it should arrive in its ball"
	game.wait(20)
	if move in ("fly", "teleport"):
		flags = game.peek("wFollowerFlags")
		assert flags & FOLLOWER_IN_POKEBALL and flags & FOLLOWER_INVISIBLE, "in its ball: %s" % bin(flags)
		assert not follower(game)[1]
		game.step("down")
		game.wait(40) # the ball opens
	# Escape Rope and Dig land on a door and walk the player off it: that is the first step
	assert not game.peek("wFollowerFlags") & FOLLOWER_IN_POKEBALL, bin(game.peek("wFollowerFlags"))
	assert follower(game)[1], "out of its ball"


def data_map(game, name):
	from harness import constants
	return constants.maps()[name]


def data_map_setup(game, name):
	return data.global_constants().values[name]


KABUTO_CHAMBER = "RUINS_OF_ALPH_KABUTO_CHAMBER"
INNER_CHAMBER = "RUINS_OF_ALPH_INNER_CHAMBER"
OBJECT_STEP_TYPE = 0x09
OBJECT_SPRITE_Y_OFFSET = 0x1a
STANDING = 0xff


def fall_into_the_ruins(game, hole_x, solve=False):
	"""Down the Kabuto chamber's floor, solved, through the hole at (hole_x, 3): for each frame on the
	inner chamber till the fall's script ends, the player's and the follower's y offsets, and the
	follower's facing. solve: drop through by solving the puzzle instead, standing at the hole."""
	take_radio_items(game)
	if not solve:
		game.set_event_flag("EVENT_SOLVED_KABUTO_PUZZLE")
	game.warp(KABUTO_CHAMBER, hole_x, 5)
	game.step("up") # the follower falls in behind
	game.wait(20)
	if solve:
		game.step("up")
		game.wait(20)
		queue_script(game, "RuinsOfAlphKabutoChamberPuzzle.PuzzleComplete")
	else:
		game.pyboy.button_press("up")
	return record_fall(game, INNER_CHAMBER)


def record_fall(game, landing_map):
	"""For each frame on landing_map till the fall's script ends: the player's and the follower's
	y offsets, and the follower's facing. Up may be held to walk into the hole: it's let go."""
	from harness import followers as F
	frames = []
	for _ in range(400):
		game.wait(1)
		if game.in_map(landing_map):
			game.pyboy.button_release("up")
			frames.append((
				F.object_field(game, 0, OBJECT_SPRITE_Y_OFFSET),
				F.object_field(game, F.FOLLOWER_STRUCT, OBJECT_SPRITE_Y_OFFSET),
				game.peek("wObject1Facing")))
			if game.peek("wScriptRunning") == 0 and game.peek("wMapStatus") == 2 and len(frames) > 60:
				break
	game.pyboy.button_release("up")
	assert game.in_map(landing_map), game.current_map()
	game.wait(20)
	return frames


def assert_falls_after_the_player(frames):
	# the first few frames on the new map still show the old one's objects
	hidden = next(i for i, f in enumerate(frames) if f[2] == STANDING)
	# when each starts to fall: solving the puzzle leaves the player above the screen till then
	player = next(i for i, f in enumerate(frames) if i > hidden and f[0] != frames[hidden][0])
	# the follower's offset can still hold the old map's value for a frame or two while it's hidden
	mon = next(i for i, f in enumerate(frames) if i > hidden and f[1] and f[2] != STANDING)
	assert 7 <= mon - player <= 9, "it falls a beat after the player: %d frames" % (mon - player)
	assert all(f[2] == STANDING for f in frames[hidden:mon]), "unseen until it falls"
	falling = {f[2] for f in frames[mon:] if f[1]}
	assert len(falling) == 1 and STANDING not in falling, "one frame held as it falls: %s" % falling


@pytest.mark.parametrize("solve", [False, True], ids=["hole", "puzzle"])
def test_into_the_ruins_of_alph_the_follower_falls_from_the_ceiling_after_you(game, solve):
	frames = fall_into_the_ruins(game, 3, solve)
	px, py = game.position()
	assert follower(game) == ((px + 1, py), True), "to the player's right: %s" % (follower(game),)
	assert game.peek("wFollowerFlags") == 0, bin(game.peek("wFollowerFlags"))
	assert_falls_after_the_player(frames)


def test_into_the_ruins_of_alph_with_your_right_taken_the_follower_falls_on_your_left(game):
	frames = fall_into_the_ruins(game, 4)
	px, py = game.position()
	assert follower(game) == ((px - 1, py), True), "to the player's left: %s" % (follower(game),)
	assert game.peek("wFollowerFlags") == 0, bin(game.peek("wFollowerFlags"))
	assert_falls_after_the_player(frames)


def test_through_a_pit_the_follower_falls_from_the_ceiling_after_you(game):
	take_radio_items(game)
	game.poke("wBurnedTower1FSceneID", 2) # skip Eusine's first-visit scene
	game.set_event_flag("EVENT_HOLE_IN_BURNED_TOWER")
	game.warp("BURNED_TOWER_1F", 10, 11)
	game.step("up") # the follower behind
	game.wait(20)
	game.pyboy.button_press("up") # into the hole at (10, 9)
	frames = record_fall(game, "BURNED_TOWER_B1F")
	px, py = game.position()
	(fx, fy), shown = follower(game)
	assert shown and abs(fx - px) + abs(fy - py) == 1, "beside the player: %s" % (follower(game),)
	assert game.peek("wFollowerFlags") == 0, bin(game.peek("wFollowerFlags"))
	assert_falls_after_the_player(frames)


def test_falling_with_nowhere_beside_you_free_the_follower_comes_out_on_the_first_step(game):
	"""Every tile beside the landing taken (made to look taken here): its ball, out on the first step."""
	pyboy = game.pyboy
	bank, ground = pyboy.symbol_lookup("CanFollowerStandAt.ground")
	_, taken = pyboy.symbol_lookup("CanFollowerStandAt.no")

	def take(_):
		if game.peek("hMapEntryMethod") == data_map_setup(game, "MAPSETUP_FALL"):
			pyboy.register_file.PC = taken

	pyboy.hook_register(bank, ground, take, None)
	try:
		frames = fall_into_the_ruins(game, 3)
	finally:
		pyboy.hook_deregister(bank, ground)
	assert all(not f[1] for f in frames), "no fall"
	flags = game.peek("wFollowerFlags")
	assert flags & FOLLOWER_IN_POKEBALL and flags & FOLLOWER_INVISIBLE, "in its ball: %s" % bin(flags)
	assert not follower(game)[1]
	game.step("down")
	game.wait(40)
	assert not game.peek("wFollowerFlags") & FOLLOWER_IN_POKEBALL
	assert follower(game)[1], "out of its ball"


def test_crossing_map_edges_quickly_the_follower_never_flashes_white(game):
	"""Running back and forth between Route 32 and Violet City, no palette push sends the follower's
	slot white. A new map's palettes used to start all white, and the push the player's colors asked
	for went out before the follower's were back: a white follower for a frame, now and then."""
	from test_pokecenter_heal import follower_oam
	take_radio_items(game)
	game.poke("wRepelEffect", 250)
	game.warp("ROUTE_32", 14, 3) # its path north into Violet City
	game.step("up")
	game.wait(30)
	pyboy = game.pyboy
	slot = follower_oam(game)[0][3] & 7 # its OBJ palette
	pushes, maps = [], set()

	def on_push(_):
		pushes.append(game.peek("wOBPals2", slot * 8, 8))

	bank, address = pyboy.symbol_lookup("ForceUpdateCGBPals")
	pyboy.hook_register(bank, address, on_push, None)
	pyboy.button_press("b")
	for rep in range(10):
		for direction in ("up", "down"):
			pyboy.button_press(direction)
			for _ in range(12 + rep * 3):
				game.wait(1)
				maps.add(game.current_map())
			pyboy.button_release(direction)
	pyboy.button_release("b")
	pyboy.hook_deregister(bank, address)
	assert len(maps) == 2, "it should cross between the two maps: %s" % maps
	white = sum(p == [0xff] * 8 for p in pushes)
	assert pushes and not white, "%d of %d palette pushes sent the follower white" % (white, len(pushes))


def test_off_a_warp_pad_the_follower_drops_from_the_ceiling_as_you_spin_down(game):
	"""Saffron Gym's pads: it goes up after the player, then on the other side drops from the ceiling
	beside them, a beat after they start spinning down."""
	from harness import followers as F
	take_radio_items(game)
	game.warp("SAFFRON_GYM", 11, 17)
	game.step("up") # the follower behind
	game.wait(20)
	game.pyboy.button_press("up") # onto the pad at (11, 15)
	frames = []
	for _ in range(400):
		game.wait(1)
		if game.position() not in ((11, 15), (11, 16)):
			game.pyboy.button_release("up")
			frames.append((
				F.object_field(game, 0, OBJECT_SPRITE_Y_OFFSET),
				F.object_field(game, F.FOLLOWER_STRUCT, OBJECT_SPRITE_Y_OFFSET),
				game.peek("wObject1Facing")))
			if game.peek("wScriptRunning") == 0 and game.peek("wMapStatus") == 2 and len(frames) > 60:
				break
	game.pyboy.button_release("up")
	game.wait(20)
	assert frames, "the pad should take the player away"
	px, py = game.position()
	(fx, fy), shown = follower(game)
	assert shown and abs(fx - px) + abs(fy - py) == 1, "beside the player: %s" % (follower(game),)
	assert game.peek("wFollowerFlags") == 0, bin(game.peek("wFollowerFlags"))
	assert_falls_after_the_player(frames)


@pytest.mark.parametrize("map_name, pad, direction", [
	("TEAM_ROCKET_BASE_B1F", (5, 15), "up"),
	("APRICORN_FOREST_CLEARING", (12, 6), "up"),
], ids=["rocket_base", "apricorn_forest"])
def test_off_a_warp_pad_onto_plain_floor_the_follower_still_drops_after_you(game, map_name, pad, direction):
	"""Not every pad lands the player on another: the Rocket base's lands on the floor by its exit
	ladder, the Apricorn Forest clearing's outside. The follower used to be standing there already
	as the player spun down."""
	from harness import followers as F
	take_radio_items(game)
	dx, dy = {"up": (0, -1), "down": (0, 1), "left": (-1, 0), "right": (1, 0)}[direction]
	px, py = pad
	game.warp(map_name, px - 2 * dx, py - 2 * dy)
	game.step(direction) # the follower behind
	game.wait(20)
	start = game.current_map()
	game.pyboy.button_press(direction) # onto the pad
	frames = []
	for _ in range(400):
		game.wait(1)
		if game.current_map() != start or game.position() not in ((px, py), (px - dx, py - dy)):
			game.pyboy.button_release(direction)
			frames.append((
				F.object_field(game, 0, OBJECT_SPRITE_Y_OFFSET),
				F.object_field(game, F.FOLLOWER_STRUCT, OBJECT_SPRITE_Y_OFFSET),
				game.peek("wObject1Facing")))
			if game.peek("wScriptRunning") == 0 and game.peek("wMapStatus") == 2 and len(frames) > 60:
				break
	game.pyboy.button_release(direction)
	game.wait(20)
	assert frames, "the pad should take the player away"
	px, py = game.position()
	(fx, fy), shown = follower(game)
	assert shown and abs(fx - px) + abs(fy - py) == 1, "beside the player: %s" % (follower(game),)
	assert game.peek("wFollowerFlags") == 0, bin(game.peek("wFollowerFlags"))
	assert_falls_after_the_player(frames)


def test_after_a_warp_pad_the_next_door_places_the_follower_as_usual(game):
	"""The pad trip's mark is used up on arrival: walking through a door next, the follower stands
	beside the player at once rather than dropping."""
	take_radio_items(game)
	game.warp("SAFFRON_GYM", 11, 17)
	game.step("up")
	game.wait(20)
	game.pyboy.button_press("up") # onto the pad at (11, 15)
	for _ in range(400):
		game.wait(1)
		if game.position() not in ((11, 15), (11, 16)):
			game.pyboy.button_release("up")
			if game.peek("wScriptRunning") == 0 and game.peek("wMapStatus") == 2:
				break
	game.pyboy.button_release("up")
	game.wait(30)
	assert not game.peek("wPlayerSpriteSetupFlags") & (1 << 3)
	name, x, y = CENTER_DOOR
	game.warp(name, x, y + 1)
	walk_through(game, "up", CENTER_MAT[0])
	assert follower(game) == ((CENTER_MAT[1] + 1, CENTER_MAT[2]), True), follower(game)


@pytest.mark.parametrize("after_warp", [False, True], ids=["got_on_here", "after_a_warp"])
def test_surfing_straight_off_the_bike_plays_no_poke_ball(game, after_warp):
	"""On the bike the follower is already in its ball: surfing from there, a ball used to close
	on the empty water behind the player. After a warp on the bike, the first surfing step also
	opened it first."""
	pyboy = game.pyboy
	take_radio_items(game)
	if after_warp:
		game.warp("CHERRYGROVE_CITY", 20, 10)
		game.poke("wPlayerState", PLAYER_BIKE)
		game.warp("ROUTE_30", 13, 41) # the map load puts the follower away for the ride
	else:
		game.warp("ROUTE_30", 12, 41)
		game.step("right") # the follower behind
		game.wait(20)
		game.poke("wPlayerState", PLAYER_BIKE)
		queue_script(game, "FollowerJoinsRideScript")
		game.wait(60)
	assert game.peek("wFollowerFlags") & FOLLOWER_RIDING
	pin_wanderers_aside(game) # none on the pond's edge in the player's way
	game.press("right") # face the pond
	game.wait(10)
	balls = []
	hooks = [pyboy.symbol_lookup(name) for name in ("SpawnPokeballClosing", "SpawnPokeballOpening")]
	for bank, address in hooks:
		pyboy.hook_register(bank, address, lambda c: c.append(1), balls)
	try:
		values = data.global_constants().values
		game.poke("wSurfingPlayerState", values["PLAYER_SURF"])
		queue_script(game, "UsedSurfScript")
		for _ in range(200):
			game.press("a", after=5)
			if game.peek("wPlayerState") == values["PLAYER_SURF"] and game.peek("wScriptRunning") == 0:
				break
		game.wait(30)
		game.step("right") # the follower onto the water behind
		game.wait(30)
	finally:
		for bank, address in hooks:
			pyboy.hook_deregister(bank, address)
	assert game.peek("wPlayerState") == values["PLAYER_SURF"], "the player should be surfing"
	assert game.position() == (15, 41), game.position()
	assert not balls, "a Poké Ball opened or closed %d times" % len(balls)
	assert not follower(game)[1], "it stays hidden on the water"
	flags = game.peek("wFollowerFlags")
	assert flags & FOLLOWER_IN_POKEBALL and not flags & FOLLOWER_RIDING, bin(flags)
