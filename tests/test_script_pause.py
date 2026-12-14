"""`pause`, and so every emote, waits 2 frames a unit, as in vanilla.

CSE made it 4 frames a unit, so that pauses would last as long in double speed. A frame is 1/60 s
either way, so that doubled them instead: a trainer's "!" stood for two seconds rather than one.
This counts the frames of the Wise Trio's Room sage's 20-unit "!"."""

from harness.forms import take_radio_items

EMOTE_UNITS = 20 # showemote EMOTE_SHOCK, WISETRIOSROOM_SAGE3, 20


def test_an_emote_lasts_two_frames_a_unit(game):
	take_radio_items(game)
	game.warp("WISE_TRIOS_ROOM", 5, 4)
	game.step("right")
	game.wait(20)
	game.step("right") # onto the door tile: the sage's "!"
	delays = []
	for _ in range(300):
		game.wait(1)
		delays.append(game.peek("wScriptDelay"))
	# from the first unit's end, so the frames spent putting the emote up don't count
	start = delays.index(EMOTE_UNITS - 1)
	frames = delays.index(0, start) - start
	units = EMOTE_UNITS - 1
	assert abs(frames - 2 * units) <= 1, f"{units} units took {frames} frames"
