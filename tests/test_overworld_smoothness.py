"""The overworld scrolls without pauses.

* A pass of the overworld loop that ran past VBlank cost a whole extra frame: the "skip the next
  wait to catch up" branch in NextOverworldFrame was never switched on, as nothing marked a frame
  that ran long. Walking around a busy town lost a frame once or twice every 15 seconds. A long
  pass still holds the screen for a frame, but the next frame makes up the distance.
* The tile animations (water, flowers) stopped for a frame each time a step started: VBlank_Normal
  gave up on its remaining jobs as soon as the map buffer was copied, which happens on that frame.
* A wandering Pokémon coming into view had its icon loaded and expanded three times: by
  GetSpriteVTile, which threw the result away, by GetUsedSprite for real, and again just to work
  out its colors.
* With nobody following, every NPC step still scanned every object to see if it bumped into the
  follower. Nothing to observe there beyond the follower tests still passing."""

import pytest

from harness import followers

# Hold a direction, turn when blocked this long: a walk that covers most of a town.
DIRECTIONS = ("right", "down", "left", "up")
BLOCKED_FRAMES = 40
WALK_FRAMES = 900

rSCX, rSCY = 0xff43, 0xff42


def wander(game, frames, run=False, each_frame=None):
	"""Walk the town, turning when blocked. Returns how far the screen scrolled each frame."""
	pb = game.pyboy
	direction = 0
	pb.button_press(DIRECTIONS[direction])
	if run:
		pb.button_press("b")
	before = (pb.memory[rSCX], pb.memory[rSCY])
	last, still, scrolls = game.position(), 0, []
	for _ in range(frames):
		pb.tick(1, False)
		now = (pb.memory[rSCX], pb.memory[rSCY])
		scrolls.append(max(abs((a - b + 128) % 256 - 128) for a, b in zip(now, before)))
		before = now
		if each_frame:
			each_frame()
		if game.position() != last:
			last, still = game.position(), 0
		else:
			still += 1
			if still > BLOCKED_FRAMES:
				pb.button_release(DIRECTIONS[direction])
				direction = (direction + 1) % len(DIRECTIONS)
				pb.button_press(DIRECTIONS[direction])
				still = 0
	pb.button_release(DIRECTIONS[direction])
	if run:
		pb.button_release("b")
	return scrolls


def lost_frames(scrolls):
	"""Frames the screen stood still in the middle of a step and the next frame didn't make up for."""
	return [i for i in range(1, len(scrolls) - 1)
		if scrolls[i] == 0 and 0 < scrolls[i - 1] < 8 and 0 < scrolls[i + 1] < 2 * scrolls[i - 1]]


TOWNS = [("GOLDENROD_CITY", 14, 20), ("ECRUTEAK_CITY", 18, 22), ("OLIVINE_CITY", 14, 18)]


@pytest.mark.parametrize("run", [False, True], ids=["walk", "run"])
@pytest.mark.parametrize("town", TOWNS, ids=[t[0].lower() for t in TOWNS])
def test_walking_around_a_town_never_loses_a_frame(game, town, run):
	followers.take_radio_items(game)
	game.warp(*town)
	game.wait(120)

	scrolls = wander(game, WALK_FRAMES, run)

	assert sum(1 for s in scrolls if 0 < s < 8) > WALK_FRAMES // 4, "the player should have walked a fair way"
	assert lost_frames(scrolls) == [], "a frame ran long and the walk never caught up"


def test_tile_animations_run_every_frame_while_walking(game):
	followers.take_radio_items(game)
	game.warp(*TOWNS[0])
	game.wait(120)
	assert game.peek("hMapAnims"), "the town's tiles should be animating"

	frames = []
	scrolls = wander(game, 300, each_frame=lambda: frames.append(game.peek("hTileAnimFrame")))

	assert sum(1 for s in scrolls if 0 < s < 8) > 100, "the player should have walked a fair way"
	# The frame counts up and goes back to 0 at the end of the tileset's cycle, so it changes every
	# frame. Only frames spent walking count: going through a door turns the screen off.
	walking = lambda i: 0 < scrolls[i] < 8 and 0 < scrolls[i + 1] < 8
	stalled = [i for i in range(len(frames) - 1) if walking(i) and frames[i] == frames[i + 1]]
	assert stalled == [], "the tile animations skipped a frame (on the frame a step starts)"


# Burned Tower 1F has a wanderer by the entrance; the scene ID skips Eusine.
BURNED_TOWER_STAND = (10, 12)


def test_a_wanderer_coming_into_view_loads_its_picture_once(game):
	followers.take_radio_items(game)
	game.poke("wFollowerPartySlot", 0) # the follower's own icon loads the same way; leave it out
	game.set_event_flag("EVENT_BURNED_TOWER_1F_EUSINE", True)

	pb = game.pyboy
	expanded, colored = [], []
	hooks = [("ExpandMonIconToSprite", expanded), ("_GetSpritePalette.is_pokemon", colored)]
	for label, seen in hooks:
		pb.hook_register(*pb.symbol_lookup(label), lambda seen: seen.append(1), seen)
	game.warp("BURNED_TOWER_1F", *BURNED_TOWER_STAND)
	for label, _ in hooks:
		pb.hook_deregister(*pb.symbol_lookup(label))

	assert colored, "a wanderer should have come into view"
	assert len(expanded) == len(colored), \
		"each wanderer's picture should load once (%d loads for %d wanderers)" % (len(expanded), len(colored))
