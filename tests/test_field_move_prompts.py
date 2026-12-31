"""A in the overworld runs Cut, Surf, Whirlpool and Rock Smash at once, with no yes/no, still saying
"<MON> used X!". Waterfall and Strength keep their prompts (so do Headbutt and Flash). Without the
move or the badge, the old messages show."""

import pytest

from test_older_amber import give_mon, set_moves

PLAYER_NORMAL, PLAYER_BIKE, PLAYER_SURF = 0, 1, 4
ALL_BADGES = 0xff
FACING = {"up": 1 << 2, "down": 0, "left": 2 << 2, "right": 3 << 2}

# (map, where to stand, facing, the player's state there)
CUT_TREE = ("ROUTE_29", (30, 10), "up", PLAYER_NORMAL) # the tree at (30, 9)
POND = ("ROUTE_30", (14, 41), "right", PLAYER_NORMAL) # the water at (15, 41)
WHIRLPOOL = ("ROUTE_41", (22, 13), "up", PLAYER_SURF) # the whirlpool at (22, 12)
ROCK = ("CIANWOOD_CITY", (4, 18), "down", PLAYER_NORMAL) # CIANWOODCITY_ROCK6 at (4, 19)
WATERFALL = ("TOHJO_FALLS", (8, 12), "up", PLAYER_SURF) # the foot of the falls at (8, 11)
BOULDER = ("ICE_PATH_B1F", (11, 8), "up", PLAYER_NORMAL) # a boulder at (11, 7)


def one_mon(game, *moves, badges=ALL_BADGES):
	"""B, a Mew knowing `moves`; no HMs in the bag, so nobody else could use one by learning it."""
	give_mon(game, "MEW", 0, "B")
	set_moves(game, 0, *moves)
	game.poke("wJohtoBadges", badges)


def face(game, spot):
	map_name, (x, y), facing, state = spot
	game.poke("wRepelEffect", 250)
	game.warp(map_name, x, y)
	game.poke("wPlayerState", state)
	game.poke("wPlayerDirection", FACING[facing])
	game.wait(10)


def box_text(game):
	"""The text box's two lines, as one."""
	lines = game.screen_lines()
	return " ".join(lines[row][1:-1].strip() for row in (14, 16)).strip()


def press_a(game, frames=600):
	"""Press A on what the player faces and press through the script. Returns every screen of text,
	and whether a yes/no ever showed (answered NO)."""
	game.press("a", hold=6, after=0)
	screens, asked, started = [], False, False
	for frame in range(frames):
		game.wait(1)
		if game.peek("wScriptRunning"):
			started = True
		elif started and not game.peek("wWindowStackSize"):
			break
		if frame % 15 == 14:
			text = game.screen_text()
			box = box_text(game)
			if box and (not screens or screens[-1] != box):
				screens.append(box)
			if "YES" in text and "NO" in text:
				asked = True
				game.choose("NO")
			elif box.endswith("?"):
				pass # a question: its YES/NO box is about to open, and an A now would answer YES
			elif text.strip():
				game.press("a", hold=6, after=0)
	return " / ".join(screens), asked


def test_cut_cuts_at_once(game):
	one_mon(game, "CUT")
	face(game, CUT_TREE)
	said, asked = press_a(game)
	assert not asked
	assert "B used CUT!" in said
	game.step("up")
	assert game.position() == (30, 9), "the tree is gone"


def test_surf_surfs_at_once(game):
	one_mon(game, "SURF")
	face(game, POND)
	said, asked = press_a(game)
	assert not asked
	assert "B used SURF!" in said
	assert game.peek("wPlayerState") == PLAYER_SURF


def test_surf_from_the_bike_surfs_at_once(game):
	one_mon(game, "SURF")
	face(game, POND[:3] + (PLAYER_BIKE,))
	said, asked = press_a(game)
	assert not asked
	assert "B used SURF!" in said
	assert game.peek("wPlayerState") == PLAYER_SURF


def test_whirlpool_clears_at_once(game):
	one_mon(game, "SURF", "WHIRLPOOL")
	face(game, WHIRLPOOL)
	said, asked = press_a(game)
	assert not asked
	assert "B used WHIRLPOOL!" in said
	game.step("up")
	assert game.position() == (22, 12), "the whirlpool is gone"


def test_rock_smash_smashes_at_once(game):
	one_mon(game, "ROCK_SMASH")
	face(game, ROCK)
	assert game.object_shown("CianwoodCity", "CIANWOODCITY_ROCK6")
	said, asked = press_a(game, frames=200) # a Pokémon in the rock may start a battle: the rock is gone first
	assert not asked
	assert "B used ROCK SMASH!" in said
	assert not game.object_shown("CianwoodCity", "CIANWOODCITY_ROCK6")


@pytest.mark.parametrize("spot, move, asks", [
	(WATERFALL, "WATERFALL", "WATERFALL?"),
	(BOULDER, "STRENGTH", "STRENGTH?"),
], ids=["waterfall", "strength"])
def test_these_still_ask(game, spot, move, asks):
	one_mon(game, "SURF", move)
	face(game, spot)
	said, asked = press_a(game)
	assert asked and asks in said


@pytest.mark.parametrize("spot, move, says", [
	(CUT_TREE, "CUT", "This tree can be CUT!"),
	(WHIRLPOOL, "WHIRLPOOL", "a vicious whirlpool!"),
	(ROCK, None, "Maybe a POKéMON can break this."),
], ids=["cut_without_the_badge", "whirlpool_without_the_badge", "rock_smash_without_the_move"])
def test_without_the_move_or_badge_the_old_message_shows(game, spot, move, says):
	one_mon(game, *([move, "SURF"] if move else ["SURF"]), badges=0)
	face(game, spot)
	said, asked = press_a(game)
	assert not asked
	assert says in said, said
	assert "used" not in said


def test_surf_without_the_badge_does_nothing(game):
	one_mon(game, "SURF", badges=0)
	face(game, POND)
	said, asked = press_a(game, frames=60)
	assert not asked and "SURF" not in said
	assert game.peek("wPlayerState") == PLAYER_NORMAL
