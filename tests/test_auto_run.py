"""AUTO RUN, an Options setting, off by default: while it's on, walking runs and holding B walks.

Options has more settings than its box shows, so the box scrolls, with ▲ and ▼ at its right edge
when there are more settings above or below."""

from harness import data
from harness import followers as F
from test_moped import ROUTE_30, step_lengths

WALK = 16 # frames a tile
RUN = 8


def auto_run_bit():
	return 1 << data.global_constants().values["AUTO_RUN"]


def auto_run_on(game):
	return bool(game.peek("wOptions2") & auto_run_bit())


def onto_route_30(game):
	F.take_radio_items(game)
	game.warp(*ROUTE_30)


def test_auto_run_is_off_in_a_new_game(game):
	assert not auto_run_on(game)


def test_walking_runs_only_with_b_held_when_auto_run_is_off(game):
	onto_route_30(game)
	assert step_lengths(game, [("up", 2), ("up", 2, True)]) == [WALK] * 2 + [RUN] * 2


def test_walking_runs_and_b_walks_when_auto_run_is_on(game):
	game.poke("wOptions2", game.peek("wOptions2") | auto_run_bit())
	onto_route_30(game)
	assert step_lengths(game, [("up", 2), ("up", 2, True)]) == [RUN] * 2 + [WALK] * 2


# The Options box

def open_options(game):
	F.take_radio_items(game)
	game.warp("ROUTE_30", *ROUTE_30[1:])
	game.press("start")
	game.wait(30)
	game.choose("OPTION")
	game.wait_for_text("TEXT SPEED")
	game.wait(20)


def cursor_label(game):
	"""The label on the cursor's line."""
	line = next(line for line in game.screen_lines() if line[1] == "▶")
	return line[2:18].strip()


def move(game, direction, times=1):
	for _ in range(times):
		game.press(direction, hold=4, after=12)


def arrows(game):
	lines = game.screen_lines()
	return lines[1][18], lines[16][18]


def test_auto_run_sits_under_battle_style_and_turns_on(game):
	open_options(game)
	assert arrows(game) == (" ", "▼"), "the box should show it has more below, and nothing above"
	move(game, "down", 3)
	assert cursor_label(game) == "AUTO RUN"
	lines = game.screen_lines()
	row = next(i for i, line in enumerate(lines) if "AUTO RUN" in line)
	assert lines[row + 1][11:14] == "OFF"

	move(game, "right")
	assert auto_run_on(game)
	assert game.screen_lines()[row + 1][11:14] == "ON "
	move(game, "left")
	assert not auto_run_on(game)


def test_the_box_scrolls_to_cancel_and_wraps(game):
	open_options(game)
	move(game, "down", 8)
	text = game.screen_text()
	assert cursor_label(game) == "CANCEL"
	assert "TEXT SPEED" not in text and "BATTLE SCENE" not in text, text
	assert "FRAME" in text and ":TYPE" in text, text
	assert arrows(game) == ("▲", " ")

	move(game, "down")
	assert cursor_label(game) == "TEXT SPEED"
	assert "CANCEL" not in game.screen_text()
	assert arrows(game) == (" ", "▼")

	move(game, "up")
	assert cursor_label(game) == "CANCEL"


def test_the_frame_type_number_shows_once_scrolled_in(game):
	open_options(game)
	move(game, "down", 7)
	assert cursor_label(game) == "FRAME"
	line = next(line for line in game.screen_lines() if ":TYPE" in line)
	assert line[16] == str(game.peek("wTextboxFrame") + 1), line


def test_cancel_closes_the_options(game):
	open_options(game)
	move(game, "up")
	assert cursor_label(game) == "CANCEL"
	game.press("a", hold=6, after=60)
	assert "TEXT SPEED" not in game.screen_text()
