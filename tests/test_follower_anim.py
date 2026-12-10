"""The follower's jumps, timed against Yellow's Pikachu, and the frame a Pokémon object holds while
text is up.

- Talking to the follower, its happy hops last 16 frames each and come back down: they used to be
  8, rising and then snapping to the ground from the top.
- Over a ledge it crosses the two tiles in one of the player's steps after they land: 16 frames
  walking (it used to take 8, four times the player's own 32-frame jump), 8 running, so it keeps up
  down ledges in a row.
- A Pokémon object (a gym leader's Pokémon, the follower) holds the frame it showed when text
  opened: one showing its second frame used to snap back to its first."""

import pytest

from harness import constants
from harness import followers as F
from test_moped import pin_wanderers_aside, with_follower

OBJECT_STEP_TYPE = 0x09
OBJECT_ACTION = 0x0b
OBJECT_FACING = 0x0d
OBJECT_SPRITE_Y_OFFSET = 0x1a
TILE_SIZE = 16
TEXT_STATE = 1 << 6 # wStateFlags


def const(name):
	return constants._consts(constants.ROOT / "constants" / "map_object_constants.asm")[name]


def signed(byte):
	return byte - 256 if byte >= 128 else byte


def test_the_happy_hops_last_16_frames_and_come_back_down(game):
	F.take_radio_items(game)
	game.poke("wRepelEffect", 250)
	game.warp("NEW_BARK_TOWN", 5, 7)
	assert F.object_field(game, F.FOLLOWER_STRUCT, F.OBJECT_MAP_X) - 4 == 6, "beside the player, to the right"
	game.press("right") # face it
	game.press("a", after=0)
	offsets, facings = [], set()
	for _ in range(240):
		game.wait(1)
		offsets.append(signed(F.object_field(game, F.FOLLOWER_STRUCT, OBJECT_SPRITE_Y_OFFSET)))
		if offsets[-1] and not game.peek("wStateFlags") & 1 << 6: # in the air, no text up (TEXT_STATE_F)
			facings.add(game.peek("wObject1Facing"))
	# the hops: runs of frames in the air
	hops, run = [], []
	for y in offsets:
		if y:
			run.append(y)
		elif run:
			hops.append(run)
			run = []
	assert len(hops) == 3, hops
	for hop in hops:
		assert 14 <= len(hop) <= 16, "a hop is 16 frames: %s" % hop
		assert min(hop) == -12, hop
		assert hop[-1] >= -4, "it comes back down before landing: %s" % hop
	assert len(facings) == 1, "it holds one frame in the air, not its walk cycle: %s" % facings


def test_the_follower_crosses_a_ledge_in_16_frames(game):
	F.take_radio_items(game)
	game.poke("wRepelEffect", 250)
	game.warp("ROUTE_29", 26, 6)
	game.step("down", 2) # the follower falls in behind
	game.wait(20)
	assert game.position() == (26, 8)
	npc_jump = const("STEP_TYPE_NPC_JUMP")
	player_jump = const("STEP_TYPE_PLAYER_JUMP")
	player, follower, facings = 0, 0, set()
	game.pyboy.button_press("down")
	for _ in range(120):
		game.wait(1)
		if F.object_field(game, 0, OBJECT_STEP_TYPE) == player_jump:
			player += 1
		if F.object_field(game, F.FOLLOWER_STRUCT, OBJECT_STEP_TYPE) == npc_jump:
			follower += 1
			facings.add(game.peek("wObject1Facing"))
	game.pyboy.button_release("down")
	assert 30 <= player <= 33, "the player's own jump: %d frames" % player
	assert 15 <= follower <= 17, "the follower's: %d frames" % follower
	assert len(facings) == 1, "it holds its standing frame over the ledge: %s" % facings


# Route 5, from Cerulean City down: a ledge every four rows, hopped from (13, 4), (13, 8), (13, 12).
ROUTE_5_LEDGES = ("ROUTE_5", 13, 3)


@pytest.mark.parametrize("run", [False, True], ids=["walking", "running"])
def test_the_follower_keeps_up_down_ledges_in_a_row(game, run):
	"""Its ledge jump takes one of the player's steps: 16 frames walking, 8 running. At 16 behind a
	running player, each jump overlapped the next step and it ended on top of the last ledge, four
	tiles back."""
	with_follower(game, ROUTE_5_LEDGES, "down")
	pin_wanderers_aside(game)
	npc_jump = const("STEP_TYPE_NPC_JUMP")
	pyboy = game.pyboy
	if run:
		pyboy.button_press("b")
	pyboy.button_press("down")
	gap, jump, jumps = 0, 0, []
	for _ in range(400):
		game.wait(1)
		(px, py), (fx, fy) = game.position(), follower_tile(game)
		gap = max(gap, abs(px - fx) + abs(py - fy))
		if F.object_field(game, F.FOLLOWER_STRUCT, OBJECT_STEP_TYPE) == npc_jump:
			jump += 1
		elif jump:
			jumps.append(jump)
			jump = 0
	pyboy.button_release("down")
	if run:
		pyboy.button_release("b")
	game.wait(40)
	assert game.position()[1] >= 16, "never got down the ledges: %s" % (game.position(),)
	frames = 8 if run else 16
	assert len(jumps) == 3 and all(frames - 1 <= j <= frames for j in jumps), jumps
	assert gap <= 2, "it fell %d tiles behind" % gap
	(px, py) = game.position()
	assert follower_tile(game) == (px, py - 1), "right behind the player at the bottom"
	assert not F.object_field(game, F.FOLLOWER_STRUCT, F.OBJECT_FLAGS1) & F.INVISIBLE


def follower_tile(game):
	return (F.object_field(game, F.FOLLOWER_STRUCT, F.OBJECT_MAP_X) - 4, F.object_field(game, F.FOLLOWER_STRUCT, F.OBJECT_MAP_Y) - 4)


def tiles(game, bank, first):
	base = 0x8000 + first * TILE_SIZE
	return [game.pyboy.memory[bank, base + i] for i in range(4 * TILE_SIZE)]


def test_a_gym_leaders_pokemon_holds_its_second_frame_while_you_talk(game):
	"""Falkner's Noctowl, talked to while it shows its second frame."""
	F.take_radio_items(game)
	game.warp("VIOLET_GYM", 4, 2)
	game.press("up") # face it
	ace = F.objects_with_sprite(game, F.sprites()["SPRITE_OW_MON_1"])[0]
	assert F.object_field(game, ace, OBJECT_ACTION) == const("OBJECT_ACTION_FOLLOWER_IDLE")
	for _ in range(40):
		if F.object_field(game, ace, OBJECT_FACING) & 1:
			break
		game.wait(1)
	assert F.object_field(game, ace, OBJECT_FACING) & 1, "on its second frame"
	bank = 0 if ace < F.FIRST_VRAM1_OBJECT_STRUCT else 1
	first = F.object_field(game, ace, F.OBJECT_SPRITE_TILE) & 0x7f
	second_frame = tiles(game, bank, first + (0x80 if bank == 0 else 0x40))
	game.press("a", after=0)
	for _ in range(60):
		game.wait(1)
		if game.peek("wStateFlags") & TEXT_STATE:
			break
	game.wait(30)
	assert game.peek("wStateFlags") & TEXT_STATE, "the text is up"
	assert not F.object_field(game, ace, OBJECT_FACING) & 1, "held on the standing frame"
	assert tiles(game, bank, first) == second_frame, "which shows the frame it was on"


@pytest.mark.parametrize("run", [False, True], ids=["walking", "running"])
def test_the_follower_walks_without_bobbing(game, run):
	"""On the move it shows its icon's two frames and nothing else: the walk used to lift it a pixel
	on every other frame, a bob that hid the two frames' own movement."""
	with_follower(game)
	pin_wanderers_aside(game)
	pyboy = game.pyboy
	if run:
		pyboy.button_press("b")
	pyboy.button_press("down")
	offsets, facings = set(), set()
	for _ in range(80):
		game.wait(1)
		if F.object_field(game, F.FOLLOWER_STRUCT, OBJECT_STEP_TYPE) == const("STEP_TYPE_NPC_WALK"):
			offsets.add(F.object_field(game, F.FOLLOWER_STRUCT, OBJECT_SPRITE_Y_OFFSET))
			facings.add(game.peek("wObject1Facing"))
	pyboy.button_release("down")
	if run:
		pyboy.button_release("b")
	assert len(facings) == 2, "it walks on its two frames: %s" % facings
	assert offsets == {0}, "no bob: %s" % offsets
