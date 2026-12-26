"""The Start menu's info box (START INFO, an Options setting, on by default): a text box in the
bottom left with where the player is, any swarm on that map and the money, each a line in the small
font. No coins, Coin Case or not. Its letters go into the map name sign's tiles
($e4-$ff in VRAM bank 1), so a line that wouldn't fit in them is left off, and opening the menu puts
a sign that's still up away."""

import pytest

from harness import constants, followers as F
from harness.data import global_constants
from test_crane_game import rom_bytes
from test_map_sign import sign_visible, walk_onto_route_40, MAPSIGNSTAGE_2_LOADGFX
from test_swarm_radio import set_swarm_state
from test_alt_shiny import swarm_ids

C = global_constants().values
START_INFO_BIT = 1 << C["START_INFO"]
SIGN_FIRST_TILE = 0xe4
BG_BANK1 = 1 << 3
SCREEN_WIDTH, SCREEN_HEIGHT = 20, 18
BOX_WIDTH = 10 # the box's 8 tiles and its border
WY = 0xff4a

# The small font's glyphs, in SmallFontGFX order (two to a tile, 4x8)
SMALL_FONT = " 0123456789ABCDEFGHIJKLMNOPQRSTUVWXYZ▶?'.-!¥"


def glyphs(game):
	"""{the glyph's 8 rows of 4 pixels: its character}"""
	font = rom_bytes(game, "SmallFontGFX", (len(SMALL_FONT) + 1) // 2 * 8)
	result = {}
	for g, char in enumerate(SMALL_FONT):
		rows = tuple((font[(g >> 1) * 8 + y] >> (0 if g & 1 else 4)) & 0xf for y in range(8))
		result.setdefault(rows, char)
	return result


def box_lines(game):
	"""The info box's lines, read back from the tiles the screen shows there: each cell in the box's
	left 10 columns whose attribute names VRAM bank 1 and whose tile is the sign's, decoded from that
	tile's pixels, two letters to a cell."""
	font = glyphs(game)
	tiles = game.peek("wTilemap", 0, SCREEN_WIDTH * SCREEN_HEIGHT)
	attrs = game.peek("wAttrmap", 0, SCREEN_WIDTH * SCREEN_HEIGHT)
	lines = []
	for row in range(SCREEN_HEIGHT):
		text = ""
		for col in range(BOX_WIDTH):
			i = row * SCREEN_WIDTH + col
			if not attrs[i] & BG_BANK1 or tiles[i] < SIGN_FIRST_TILE:
				continue
			data = [game.pyboy.memory[1, 0x8000 + tiles[i] * 16 + j] for j in range(16)]
			assert data[0::2] == data[1::2], "a small-font tile that isn't black on white"
			for shift in (4, 0):
				rows = tuple(byte >> shift & 0xf for byte in data[0::2])
				assert rows in font, "a tile that isn't the small font, in row %d" % row
				text += font[rows]
		if text:
			lines.append(text.rstrip())
	return lines


def box_corner(game):
	"""The tile in the bottom-left corner of the screen."""
	return game.peek("wTilemap", SCREEN_WIDTH * (SCREEN_HEIGHT - 1))


def set_money(game, money):
	for i in range(3):
		game.poke("wMoney", money >> (8 * (2 - i)) & 0xff, i)


def set_coins(game, coins):
	game.poke("wCoins", coins >> 8)
	game.poke("wCoins", coins & 0xff, 1)


def set_coin_case(game, have):
	"""The Coin Case's key item flag (the new game this starts from has it). Key item flags go by
	the low byte of the item's index, $0101."""
	flags = game.peek("wKeyItemFlags")
	bit = 1 << 0x01
	game.poke("wKeyItemFlags", flags | bit if have else flags & ~bit & 0xff)


def open_menu(game):
	game.press("start")
	game.wait(60)


def close_menu(game):
	game.press("b")
	game.wait(30)


def set_start_info(game, on):
	options = game.peek("wOptions2")
	game.poke("wOptions2", options | START_INFO_BIT if on else options & ~START_INFO_BIT)


def onto(game, map_name, x, y):
	F.take_radio_items(game)
	game.warp(map_name, x, y)
	game.wait(200) # the sign gone


def test_start_info_is_on_in_a_new_game(game):
	assert game.peek("wOptions2") & START_INFO_BIT


@pytest.mark.parametrize("coin_case", [False, True])
def test_the_place_then_the_money_and_no_coins(game, coin_case):
	onto(game, "ROUTE_30", 7, 26)
	set_money(game, 123456)
	set_coins(game, 50)
	set_coin_case(game, coin_case)
	open_menu(game)
	assert box_lines(game) == ["ROUTE 30", "¥123456"]


def test_the_box_sits_against_the_bottom_of_the_screen(game):
	onto(game, "ROUTE_30", 7, 26)
	open_menu(game)
	lines = game.screen_lines()
	# The border's bottom row is the screen's, and the lines sit right above it
	assert lines[SCREEN_HEIGHT - 1][0] == "└" and lines[SCREEN_HEIGHT - 1][BOX_WIDTH - 1] == "┘"
	assert lines[SCREEN_HEIGHT - 4][0] == "┌", "two lines and a border: the top is three rows up"


def test_a_two_word_place_fits_on_one_line(game):
	onto(game, "CHERRYGROVE_CITY", 15, 8)
	open_menu(game)
	assert box_lines(game)[0] == "CHERRYGROVE CITY"


def test_a_swarm_on_this_map(game):
	set_swarm_state(game, active=[swarm_ids()["SWARM_WEEDLE_ALT_SHINY"]])
	onto(game, "ROUTE_30", 7, 26)
	set_money(game, 3000)
	open_menu(game)
	assert box_lines(game) == ["ROUTE 30", "WEEDLE SWARM!", "¥3000"]


def test_a_swarm_elsewhere_isnt_shown(game):
	set_swarm_state(game, active=[swarm_ids()["SWARM_YANMA"]])
	onto(game, "ROUTE_30", 7, 26)
	set_money(game, 3000)
	open_menu(game)
	assert box_lines(game) == ["ROUTE 30", "¥3000"]


def test_route_6s_two_swarms(game):
	"""The most the box holds today: both of Route 6's swarms, one too long for a line, and a 6-digit
	sum, 23 of the sign's 28 tiles."""
	ids = swarm_ids()
	set_swarm_state(game, active=[ids["SWARM_PSYDUCK_RB"], ids["SWARM_FARFETCH_D_RB"]])
	onto(game, "ROUTE_6", 4, 4)
	set_money(game, 999999)
	open_menu(game)
	assert box_lines(game) == ["ROUTE 6", "PSYDUCK SWARM!", "FARFETCH'D", "SWARM!", "¥999999"]


def test_two_swarms_that_read_the_same_show_once(game):
	"""Route 2's NIDORAN♂ and NIDORAN♀: the small font has no ♂ or ♀."""
	ids = swarm_ids()
	set_swarm_state(game, active=[ids["SWARM_NIDORAN_M_RB"], ids["SWARM_NIDORAN_F_RB"]])
	onto(game, "ROUTE_2", 4, 4)
	set_money(game, 3000)
	open_menu(game)
	assert box_lines(game) == ["ROUTE 2", "NIDORAN SWARM!", "¥3000"]


def test_start_info_off_shows_no_box(game):
	set_start_info(game, False)
	onto(game, "ROUTE_30", 7, 26)
	open_menu(game)
	assert box_lines(game) == []
	attrs = game.peek("wAttrmap", 0, SCREEN_WIDTH * SCREEN_HEIGHT)
	text_cells = [(i % SCREEN_WIDTH, i // SCREEN_WIDTH) for i, attr in enumerate(attrs)
		if i % SCREEN_WIDTH < BOX_WIDTH and attr & 7 == C["PAL_BG_TEXT"]]
	assert text_cells == [], "a text box on the left of the screen"


def test_the_box_in_the_bug_catching_contest(game):
	flags = game.peek("wStatusFlags2")
	game.poke("wStatusFlags2", flags | 1 << C["STATUSFLAGS2_BUG_CONTEST_TIMER_F"])
	onto(game, "ROUTE_30", 7, 26)
	set_money(game, 3000)
	open_menu(game)
	assert box_lines(game) == ["ROUTE 30", "¥3000"]


@pytest.mark.parametrize("item", ["OPTION", "PACK"])
def test_the_box_comes_back_after_a_submenu(game, item):
	onto(game, "ROUTE_30", 7, 26)
	open_menu(game)
	expected = box_lines(game)
	assert expected
	game.choose(item)
	game.wait(90)
	game.press("b")
	game.wait(90)
	assert box_lines(game) == expected


def test_opening_the_menu_puts_the_sign_away(game):
	F.take_radio_items(game)
	game.warp("ROUTE_30", 7, 26, settle=1)
	for _ in range(300):
		game.wait(1)
		if sign_visible(game):
			break
	assert sign_visible(game), "the sign never came up"
	open_menu(game)
	assert game.peek("wLandmarkSignTimer") == 0
	assert game.pyboy.memory[WY] >= 144, "the sign's window is still on screen"
	assert box_lines(game)[0] == "ROUTE 30"


def test_the_sign_works_after_the_menu(game):
	onto(game, "ROUTE_30", 7, 26)
	open_menu(game)
	close_menu(game)
	visible_frames, _ = walk_onto_route_40(game)
	assert visible_frames > 30, "the sign hardly showed"


@pytest.mark.parametrize("backup", [None, "CIANWOOD_CITY"])
@pytest.mark.parametrize("map_name, x, y", [
	("APRICORN_FOREST", 13, 6),
	("APRICORN_FOREST_CLEARING", 8, 17),
	("APRICORN_FOREST_OUTSIDE", 14, 9),
])
def test_the_menu_opens_and_closes_in_apricorn_forest(game, map_name, x, y, backup):
	"""Their landmarks (hidden, or LANDMARK_SPECIAL) once sent the box's place to the backup map. With
	none set yet -- map group 0, as in a new game the harness warps from -- the box read a landmark
	off the end of the table, copied a string with no end over its own scratch and reset the game.
	Sailing there sets the backup to Cianwood."""
	if backup:
		group, number = constants.maps()[backup]
		game.poke("wBackupMapGroup", group)
		game.poke("wBackupMapNumber", number)
	onto(game, map_name, x, y)
	set_money(game, 3000)
	open_menu(game)
	assert game.in_map(map_name), "the game reset"
	assert game.peek("wWindowStackSize") > 0, "the Start menu isn't up"
	lines = box_lines(game)
	assert len(lines) >= 2 and lines[-1] == "¥3000"
	game.press("b", hold=8) # a 3-frame press can go unread by the menu
	game.wait(30)
	assert game.in_map(map_name) and game.position() == (x, y)
	assert game.peek("wWindowStackSize") == 0, "the Start menu didn't close"


@pytest.mark.parametrize("map_name, x, y, place", [
	("APRICORN_FOREST", 13, 6, ["APRICORN FOREST"]),
	("APRICORN_FOREST_CLEARING", 8, 17, ["APRICORN", "CLEARING"]),
	("APRICORN_FOREST_OUTSIDE", 14, 9, ["MYSTERY ISLAND"]),
	("HIDDEN_GROVE", 4, 10, ["MYSTERY ISLAND"]),
	("SHIPWRECK_BEACH", 14, 17, ["MYSTERY ISLAND"]),
])
def test_a_hidden_landmark_names_itself(game, map_name, x, y, place):
	"""The forest and its clearing have hidden landmarks: the box gives their own names, as their
	signs do, not the backup map's (Cianwood, where the boat leaves from). The shore outside, like
	the other Mystery Islands, is LANDMARK_SPECIAL to keep the island's name off its arrival banner;
	the box reads MYSTERY ISLAND there rather than Cianwood."""
	group, number = constants.maps()["CIANWOOD_CITY"]
	game.poke("wBackupMapGroup", group)
	game.poke("wBackupMapNumber", number)
	onto(game, map_name, x, y)
	set_money(game, 3000)
	open_menu(game)
	assert box_lines(game) == place + ["¥3000"]
