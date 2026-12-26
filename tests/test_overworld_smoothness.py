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
  follower. Nothing to observe there beyond the follower tests still passing.
* DelayFrame slept through a whole frame when another interrupt (the timer's, 32 times a second)
  woke its halt just before VBlank: VBlank ran between its check and the halt, so the halt waited
  for the next one. Running around Goldenrod lost a frame that way."""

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


# A timer that interrupts at the same points of every frame: at double speed, 262144 Hz ticks 8778
# times a frame, 38 periods of 231.
rTIMA, rTMA, rTAC, rIF, rIE = 0xff05, 0xff06, 0xff07, 0xff0f, 0xffff
rLY = 0xff44
TAC_START_262144 = 0b101
TIMER_PERIOD = 231
IE_TIMER = 1 << 2
VBLANK_VECTOR, TIMER_VECTOR = 0x40, 0x50
LAST_LINE = 143


def test_a_timer_interrupt_just_before_vblank_costs_no_frame(game):
	"""The timer's interrupt is placed at each point of its period in turn, so that at one of them
	it lands just before VBlank while DelayFrame waits. Its last interrupt of a frame turns it off
	until the next pass of the overworld loop, as the game's own 32-a-second timer leaves nothing
	else to wake DelayFrame before the next VBlank. Standing in town, every frame should get its
	pass: a frame without one is a frame the screen stood still, even when the next one catches up."""
	followers.take_radio_items(game)
	game.warp(*TOWNS[0])
	game.wait(120)
	pb = game.pyboy
	mem = pb.memory
	start = game.save_state()
	pass_hook = pb.symbol_lookup("HandleMap")
	stood_still = []
	for phase in range(TIMER_PERIOD):
		game.load_state(start)
		mem[rTMA] = 256 - TIMER_PERIOD
		mem[rTAC] = TAC_START_262144
		armed = [True]
		passes = [0]

		def vblank(_, phase=phase):
			if armed[0]: # once: the period comes back to the same point every frame
				mem[rTIMA] = 256 - (TIMER_PERIOD - phase)
				armed[0] = False

		def timer(_):
			if mem[rLY] >= LAST_LINE:
				mem[rIE] &= ~IE_TIMER

		def overworld_pass(_):
			passes[0] += 1
			mem[rIF] &= ~IE_TIMER
			mem[rIE] |= IE_TIMER

		hooks = [((0, VBLANK_VECTOR), vblank), ((0, TIMER_VECTOR), timer), (pass_hook, overworld_pass)]
		for hook, callback in hooks:
			pb.hook_register(*hook, callback, None)
		game.wait(2)
		frames = 0
		for _ in range(30):
			passes[0] = 0
			game.wait(1)
			frames += passes[0] == 0
		for hook, _ in hooks:
			pb.hook_deregister(*hook)
		if frames:
			stood_still.append((phase, frames))
	assert stood_still == [], "timer phase, frames of 30 with no overworld pass: %s" % stood_still
