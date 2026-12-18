"""The Pokégear's JUGGLER card, and the map card's place names in the small font.

The JUGGLER card sits between PHONE and RADIO, from bit 4 of wPokegearFlags. Its LCD game has
three balls, one on each of three nested arcs, going hand to hand; Left and Right move both hands
together through three positions; a ball still in a bottom slot without its hand when it moves
again ends the game. While nobody plays, every segment is lit and the digits show the time. The high score is kept in ten event flags.

With five tabs, the map card's place name has 9 tiles a line after the marker, so it's drawn in
Blackjack's small font, two letters to a tile, from VRAM bank 1; the JUGGLER card's hint and high
score are too."""

import re
from pathlib import Path

import pytest
from PIL import Image

from harness.alt_shiny import call
from harness.forms import wait_until

ROOT = Path(__file__).resolve().parent.parent

MAP_F, RADIO_F, PHONE_F, JUGGLER_F, OBTAINED_F = 0, 1, 2, 4, 7
ALL_CARDS = 1 << MAP_F | 1 << RADIO_F | 1 << PHONE_F | 1 << JUGGLER_F | 1 << OBTAINED_F
CLOCK, MAP, PHONE, JUGGLER, RADIO = range(5)

IDLE, PLAYING, OVER, PAUSED = range(4) # OVER: TRY AGAIN? asks; PAUSED: QUIT? asks
MISS_LEFT, MISS_RIGHT = 1, 2
LAST = [7, 9, 11] # each arc's right catch spot: inner, middle, outer
HIGH_SCORE_FLAGS = 10

ICON_TILE = 30 # after the map's 30 view-label tiles in VRAM bank 1
NAME_TILE = ICON_TILE + 4 + 11 # after the icon and the 11 digits; the poses share these
POSE_TILE = NAME_TILE
PROMPT_TILE = 0x100 - 3 * 9 # the top bar's two lines and the high score's, at the end of vTiles4
HINT_TILE = PROMPT_TILE + 9
SCORE_TILE = HINT_TILE + 9
def lcd_constant(name):
	"""A DEF from the art script's data/pokegear/juggler_lcd.asm."""
	text = (ROOT / "data" / "pokegear" / "juggler_lcd.asm").read_text(encoding="utf-8")
	return int(re.search(r"^DEF %s EQU (\d+)$" % name, text, re.M).group(1))


BUTTON_A = lcd_constant("JUGGLER_PIECES_TILES") # Blackjack's buttons, OBJ tiles after the pieces
BUTTON_B = BUTTON_A + 1
BUTTON_Y = 8 + 16 - 1 # a pixel above row 1
BUTTON_X, NO_BUTTON_X = 11 * 8 + 8, 14 * 8 + 4 + 8 # B half a tile into column 14
LCD_Y = 2
BANK1 = 0x08
FLIPS = 0x60
SPACE = 0x7f
BALL_TILE = lcd_constant("JUGGLER_BALL_TILE")
OB_ATTR = BANK1 | 2
FLIP_NAMES = {"0": 0, "OAM_XFLIP": 0x20, "OAM_YFLIP": 0x40, "OAM_XFLIP | OAM_YFLIP": 0x60}
CRASH_STEP_ENDS = [30, 60, 90, 150, 180] # half a second a step, all lit held a second, then dark


def sprite_lists(table):
	"""The art script's sprite lists after `table` (JugglerForearms, JugglerCrashes), in order:
	each a list of OAM entries (y, x, tile, attributes)."""
	text = (ROOT / "data" / "pokegear" / "juggler_lcd.asm").read_text(encoding="utf-8")
	part = text[text.index(table + ":"):]
	end = re.search(r"\n\n(?!\.)", part) # the next table
	part = part[:end.start()] if end else part
	lists = []
	for block in re.split(r"^\.\w+:$", part, flags=re.M)[1:]:
		rows = re.findall(r"^	db (.*)$", block, re.M)
		count = int(rows[0])
		entries = []
		for row in rows[1:1 + count]:
			y, x, tile, flips = [v.strip() for v in row.split(",", 3)]
			entries.append((int(y), int(x), int(tile), OB_ATTR | FLIP_NAMES[flips]))
		lists.append(entries)
	return lists


def event_flag(name):
	"""An event flag's number, counted in constants/event_flags.asm."""
	text = (ROOT / "constants" / "event_flags.asm").read_text(encoding="utf-8")
	n = 0
	for line in text.splitlines():
		m = re.match(r"\s*(const_def|const_next|const_skip|const)\b\s*(\w*)", line)
		if not m:
			continue
		op, arg = m.groups()
		if op == "const_def":
			n = int(arg) if arg else 0
		elif op == "const_next":
			n = int(arg)
		elif op == "const_skip":
			n += int(arg) if arg else 1
		else:
			if arg == name:
				return n
			n += 1
	raise KeyError(name)


def flag_set(game, flag):
	return bool(game.peek("wEventFlags", flag // 8) & 1 << flag % 8)


def set_flag(game, flag, on):
	byte = game.peek("wEventFlags", flag // 8)
	game.poke("wEventFlags", byte | 1 << flag % 8 if on else byte & ~(1 << flag % 8), flag // 8)


def saved_high_score(game):
	first = event_flag("EVENT_JUGGLER_HIGH_SCORE_BIT_0")
	return sum(1 << i for i in range(HIGH_SCORE_FLAGS) if flag_set(game, first + i))


def word(game, name):
	high, low = game.peek(name, 0, 2)
	return high << 8 | low


def put_word(game, name, value):
	game.poke(name, value >> 8)
	game.poke(name, value & 0xff, 1)


def open_pokegear(game, flags=ALL_CARDS):
	game.poke("wPokegearFlags", flags)
	game.press("start", after=40)
	game.choose("GEAR")
	wait_until(game, lambda: "EXIT" not in game.screen_text(), "the Pokégear", timeout=300)
	game.wait(30)


def go_to(game, card):
	for _ in range(6):
		if game.peek("wPokegearCard") == card:
			break
		game.press("right", after=40)
	assert game.peek("wPokegearCard") == card, "card %d" % game.peek("wPokegearCard")
	game.wait(30)


def open_juggler(game):
	open_pokegear(game)
	go_to(game, JUGGLER)


def start_game(game):
	game.press("a", after=4)
	assert game.peek("wJugglerMode") == PLAYING


def place(game, hands, positions, directions, turn, timer=2):
	"""Freeze the game in a set position: its next move a couple of frames off."""
	game.poke("wJugglerHands", hands)
	for i, (p, d) in enumerate(zip(positions, directions)):
		game.poke("wJugglerBallPos", p & 0xff, i)
		game.poke("wJugglerBallDir", d & 0xff, i)
	game.poke("wJugglerTurn", turn)
	game.poke("wJugglerTimer", timer)


def quit_game(game, answer="YES", button="b"):
	"""B or START in a game, then QUIT?'s answer: A for YES, B for NO."""
	game.press(button, after=10)
	assert game.peek("wJugglerMode") == PAUSED
	game.press("a" if answer == "YES" else "b", after=10)


def left_the_pokegear(game):
	wait_until(game, lambda: "EXIT" in game.screen_text(), "out of the Pokégear", timeout=120)
	game.wait(30) # the Start menu redraws its info box before it takes a button again


def vram_tiles(game, tile, n):
	"""n tiles of VRAM bank 1 from BG tile id tile ($80-$FF), 16 bytes each."""
	return [bytes(game.pyboy.memory[1, 0x8000 + (tile + i) * 16 + b] for b in range(16)) for i in range(n)]


def buttons(game):
	"""The top bar's button sprites, as (x, "A" or "B"), with Blackjack's graphics loaded."""
	graphics = (ROOT / "gfx" / "blackjack" / "buttons.2bpp").read_bytes()
	for i, tile in enumerate((BUTTON_A, BUTTON_B)):
		got = bytes(game.pyboy.memory[1, 0x8000 + tile * 16 + b] for b in range(16))
		assert got == graphics[i * 16:(i + 1) * 16], "the button graphics"
	return [(entry[1], "A" if entry[2] == BUTTON_A else "B") for entry in oam(game)
		if entry[3] & BANK1 and entry[2] in (BUTTON_A, BUTTON_B) and entry[0] == BUTTON_Y]


def top_bar_shows(game, question, words, shown_buttons):
	"""Row 0's question, row 1's words after the button at column 11, and which buttons are where."""
	return (vram_tiles(game, PROMPT_TILE, 9) == expected_tiles(question)
		and vram_tiles(game, HINT_TILE, 9) == expected_tiles(words)
		and buttons(game) == shown_buttons)


def hint_shows(game, text):
	"""The idle screen's and the game's hint: "A START" is the A button, then " START"."""
	button, word = text.split(" ", 1)
	return top_bar_shows(game, "", " " + word, [(BUTTON_X, button)])


def question_shows(game, question):
	return top_bar_shows(game, question, " YES    NO", [(BUTTON_X, "A"), (NO_BUTTON_X, "B")])


def high_score_shows(game, score):
	return vram_tiles(game, SCORE_TILE, 9) == expected_tiles("HI-SCORE %d" % score, invert=True)


def drop_a_ball(game, score=5):
	"""In a game: the outer arc's ball waits in the left slot, and moves on with the hands in the
	middle."""
	place(game, 1, [3, 3, 0], [1, 1, -1], 2)
	put_word(game, "wJugglerScore", score)
	game.wait(4)
	assert game.peek("wJugglerMode") == OVER


def arrow_shown(game):
	"""The tab arrow: the only sprite the structs draw on this card, over the tabs."""
	return any(0 < entry[0] < 48 and not entry[3] & BANK1 for entry in oam(game))


def lcd_attrs_ok(game):
	return all(game.pyboy.memory[1, 0x9800 + row * 32 + col] & 0x0f == BANK1 | 6
		for row in range(2, 17) for col in range(20))


def oam(game):
	return [tuple(game.peek("wShadowOAM", i * 4, 4)) for i in range(40)]


# --- the tab ---

def test_the_tabs_go_clock_map_phone_juggler_radio(game):
	open_pokegear(game)
	seen = [game.peek("wPokegearCard")]
	for _ in range(5):
		game.press("right", after=40)
		seen.append(game.peek("wPokegearCard"))
	assert seen == [CLOCK, MAP, PHONE, JUGGLER, RADIO, CLOCK]
	game.press("left", after=40)
	assert game.peek("wPokegearCard") == RADIO, "Left on the clock wraps round to the last card"
	game.press("left", after=40)
	assert game.peek("wPokegearCard") == JUGGLER


def test_without_the_card_the_tabs_skip_it(game):
	open_pokegear(game, ALL_CARDS & ~(1 << JUGGLER_F))
	seen = [game.peek("wPokegearCard")]
	for _ in range(4):
		game.press("right", after=40)
		seen.append(game.peek("wPokegearCard"))
	assert seen == [CLOCK, MAP, PHONE, RADIO, CLOCK]
	game.press("left", after=40)
	game.press("left", after=40)
	assert game.peek("wPokegearCard") == PHONE
	assert game.peek("wTilemap", 6) == 0x42, "no JUGGLER icon: RADIO's takes its place"
	assert game.peek("wTilemap", 8) == 0x4f


def test_the_icons_columns(game):
	open_pokegear(game)
	tiles = lambda row: list(game.peek("wTilemap", row * 20, 10))
	assert tiles(0) == [0x46, 0x47, 0x40, 0x41, 0x44, 0x45, ICON_TILE, ICON_TILE + 1, 0x42, 0x43]
	assert tiles(1)[6:8] == [ICON_TILE + 2, ICON_TILE + 3]
	assert all(game.peek("wAttrmap", row * 20 + col) & BANK1 for row in (0, 1) for col in (6, 7))
	assert not game.peek("wAttrmap", 8) & BANK1, "the radio's icon stays in bank 0"


# --- the map card's names ---

def small_font():
	"""Each small-font letter's 8 rows, as 4-pixel nibbles (high = left pixel)."""
	im = Image.open(ROOT / "gfx" / "blackjack" / "small_font.png").convert("L")
	glyphs = []
	for g in range(im.width // 4):
		rows = []
		for y in range(8):
			bits = 0
			for x in range(4):
				bits = bits << 1 | (im.getpixel((g * 4 + x, y)) < 128)
			rows.append(bits)
		glyphs.append(rows)
	return glyphs


ORDER = " 0123456789ABCDEFGHIJKLMNOPQRSTUVWXYZ▶?'.-"


def landmark_names():
	text = (ROOT / "data" / "maps" / "landmarks.asm").read_text(encoding="utf-8")
	return re.findall(r'^\w+Name:\s+db "([^"]*)@"', text, re.M)


def name_lines(name):
	return re.split(r"<BSP>|<WBR>", name)


def test_every_place_name_fits_the_small_font():
	names = landmark_names()
	assert len(names) >= 100
	for name in names:
		lines = name_lines(name)
		assert len(lines) <= 2, name
		for line in lines:
			assert len(line) <= 18, name
			assert all(ch in ORDER[:-4] or ch in "'." for ch in line if ch != "▶"), name


def expected_tiles(line, invert=False):
	font = small_font()
	line = line.ljust(18)
	tiles = []
	for t in range(9):
		left, right = font[ORDER.index(line[2 * t])], font[ORDER.index(line[2 * t + 1])]
		rows = [(left[y] << 4 | right[y]) ^ (0xff if invert else 0) for y in range(8)]
		tiles.append(bytes(b for r in rows for b in (r, r)))
	return tiles


@pytest.mark.parametrize("landmark, name", [(1, "NEW BARK<BSP>TOWN"), (3, "CHERRYGROVE<BSP>CITY")])
def test_the_map_card_shows_names_in_the_small_font(game, landmark, name):
	open_pokegear(game)
	go_to(game, MAP)
	game.poke("wPokegearMapCursorLandmark", landmark - 1)
	game.press("up", after=60) # the next landmark: this one
	assert game.peek("wPokegearMapCursorLandmark") == landmark
	assert game.peek("wTilemap", 10) == 0x34, "the marker"
	# a blank tile between the marker and the name, in the marker's colors (not bank 1's tiles)
	assert game.peek("wTilemap", 11) == SPACE and game.peek("wTilemap", 31) == SPACE
	for row in (0, 1):
		assert game.peek("wAttrmap", row * 20 + 11) == game.peek("wAttrmap", row * 20 + 10)
		assert not game.peek("wAttrmap", row * 20 + 11) & BANK1
	# the name's 8 cells from column 12; each line's ninth tile, past the longest name, isn't shown
	assert list(game.peek("wTilemap", 12, 8)) == list(range(NAME_TILE, NAME_TILE + 8))
	assert list(game.peek("wTilemap", 32, 8)) == list(range(NAME_TILE + 9, NAME_TILE + 17))
	assert all(game.peek("wAttrmap", row * 20 + col) & BANK1 for row in (0, 1) for col in range(12, 20))
	for i, line in enumerate(name_lines(name)):
		for t, want in enumerate(expected_tiles(line)):
			tile = NAME_TILE + i * 9 + t
			got = bytes(game.pyboy.memory[1, 0x9000 + tile * 16 + b] for b in range(16))
			assert got == want, "%s, line %d, tile %d" % (name, i, t)


# --- the game ---

def test_the_card_opens_idle_with_the_time(game, tmp_path):
	open_juggler(game)
	assert game.peek("wJugglerMode") == IDLE
	assert hint_shows(game, "A START")
	assert high_score_shows(game, 0)
	hours, minutes = game.peek("hHours"), game.peek("hMinutes")
	hour = hours % 12 or 12
	digits = list(game.peek("wJugglerDigits", 0, 4))
	assert digits == [hour // 10 or 10, hour % 10, minutes // 10, minutes % 10]
	digit_tile = ICON_TILE + 4
	assert list(game.peek("wTilemap", 3 * 20 + 15, 4)) == [digit_tile + d for d in digits], "a tile each"
	below = list(game.peek("wTilemap", 4 * 20 + 15, 4)) + [game.peek("wTilemap", 3 * 20 + 19)]
	assert not any(digit_tile <= t < digit_tile + 11 for t in below), "one row, a tile in from the edge"
	# every LCD cell on screen takes VRAM bank 1 and the LCD's colours: a palette update sent with
	# the card once took the frame that copies a third of the attributes, so rows 6-11 showed font
	for row in range(2, 17):
		for col in range(20):
			attr = game.pyboy.memory[1, 0x9800 + row * 32 + col]
			assert attr & 0x0f == BANK1 | 6, "row %d, column %d: %02x" % (row, col, attr)
	game.screenshot(tmp_path / "juggler.png")


def test_the_top_bar_is_pale_and_the_bottom_row_black(game):
	"""The hint on row 1 where the map card's names go, on the pale of that name area; the high
	score from column 1 of the bottom row, the rest of the row black."""
	open_juggler(game)
	tile = lambda col, row: game.peek("wTilemap", row * 20 + col)
	attr = lambda col, row: game.peek("wAttrmap", row * 20 + col)
	assert tile(10, 0) == tile(10, 1) == tile(11, 1) == SPACE, "the pale, the button's cell too"
	assert [tile(col, 0) for col in range(11, 20)] == list(range(PROMPT_TILE, PROMPT_TILE + 9))
	assert [tile(col, 1) for col in range(12, 20)] == list(range(HINT_TILE, HINT_TILE + 8))
	assert [attr(10, 0), attr(10, 1), attr(11, 1)] == [0] * 3
	assert [attr(col, 0) & 0x0f for col in range(11, 20)] == [BANK1] * 9, "bank 1, the Pokégear's colours"
	assert [attr(col, 1) & 0x0f for col in range(12, 20)] == [BANK1] * 8
	assert [tile(col, 17) for col in range(1, 10)] == list(range(SCORE_TILE, SCORE_TILE + 9))
	blank = SCORE_TILE + 8
	assert [tile(col, 17) for col in [0] + list(range(10, 20))] == [blank] * 11
	assert vram_tiles(game, blank, 1) == [bytes([0xff] * 16)], "black"
	assert [attr(col, 17) for col in range(20)] == [BANK1 | 6] * 20, "the LCD's pale on its black"


def test_the_lcd_keeps_each_tile_once_counting_flips(game):
	"""Its tiles fit before the text's in vTiles4, and its cells flip them; his pose's cells don't."""
	size = (ROOT / "gfx" / "pokegear" / "juggler_lcd.2bpp").stat().st_size
	assert size // 16 <= PROMPT_TILE - 0x80, "%d tiles" % (size // 16)
	assert size // 16 < 300 // 2, "fewer than half the cells"
	open_juggler(game)
	attrs = [game.peek("wAttrmap", (LCD_Y + row) * 20 + col) for row in range(15) for col in range(20)]
	assert any(a & FLIPS for a in attrs), "some cells flipped"
	cells, poses = lcd_data()
	assert all(attrs[cell] == BANK1 | 6 for cell in cells), "his pose's cells not flipped"


def bg_colour(game, palette, colour):
	"""A colour of the BG palette buffer, as (r, g, b)."""
	low, high = game.peek("wBGPals2", palette * 8 + colour * 2, 2)
	value = low | high << 8
	return value & 31, value >> 5 & 31, value >> 10 & 31


LCD_PAL, LIT, GHOST = 6, (2, 3, 2), (22, 25, 18)


def test_idle_lights_every_segment_but_the_time(game):
	"""No demo: while nobody plays, the ghost colour is the lit one, so every segment shows; the
	digits' unlit segments are colour 2, still faint; nothing moves and no piece is a sprite."""
	open_juggler(game)
	assert game.peek("wJugglerMode") == IDLE
	assert bg_colour(game, LCD_PAL, 1) == LIT, "the ghosts lit"
	assert bg_colour(game, LCD_PAL, 2) == GHOST, "the digits' unlit segments faint"
	digits = (ROOT / "gfx" / "pokegear" / "juggler_digits.2bpp").read_bytes()
	planes = [(digits[i], digits[i + 1]) for i in range(0, len(digits), 2)]
	assert not any(low & ~high for low, high in planes), "no colour 1 in the digits"
	positions = list(game.peek("wJugglerBallPos", 0, 3))
	game.wait(120)
	assert list(game.peek("wJugglerBallPos", 0, 3)) == positions, "nothing moves"
	lit = [entry for entry in oam(game) if entry[0] and entry[3] & BANK1 and entry[2] not in (BUTTON_A, BUTTON_B)]
	assert not lit, "no lit pieces as sprites: the palette lights them"
	start_game(game)
	game.wait(4)
	assert bg_colour(game, LCD_PAL, 1) == GHOST, "a game: the ghosts faint again"
	quit_game(game)
	game.wait(4)
	assert bg_colour(game, LCD_PAL, 1) == LIT, "idle again: lit"


def lcd_data():
	"""The art script's data (data/pokegear/juggler_lcd.asm): the pose cells (from the LCD's top
	left) and each pose's tiles for them."""
	text = (ROOT / "data" / "pokegear" / "juggler_lcd.asm").read_text(encoding="utf-8")
	block = lambda start, end: text[text.index(start + ":"):text.index(end + ":")]
	numbers = lambda part: [int(n) for line in re.findall(r"^	d[bw] (.*)$", part, re.M) for n in line.split(",")]
	cells = numbers(block("JugglerPoseCells", "JugglerPoses"))
	tiles = numbers(block("JugglerPoses", "JugglerPosesEnd"))
	n = len(cells)
	return cells, [tiles[i * n:(i + 1) * n] for i in range(3)]


def pose_cells(game, cells):
	return [game.peek("wTilemap", LCD_Y * 20 + cell) for cell in cells]


@pytest.mark.parametrize("hands", [0, 1, 2])
def test_his_feet_follow_his_hands(game, hands):
	"""Hands to the left (position 0): he stands on his left leg; to the right (2): his right; in the
	middle: both. Each side's forearm box is where that hand position's forearm goes."""
	cells, poses = lcd_data()
	forearms = sprite_lists("JugglerForearms")
	assert len({tuple(p) for p in poses}) == 3, "three different poses"
	open_juggler(game)
	start_game(game)
	game.poke("wJugglerTimer", 200)
	if hands != 1: # from the middle
		game.press("left" if hands == 0 else "right", after=4)
	game.wait(6)
	assert game.peek("wJugglerHands") == hands
	assert pose_cells(game, cells) == [POSE_TILE + t for t in poses[hands]]
	shown = set(oam(game))
	for side in (0, 1):
		assert set(forearms[side * 3 + hands]) <= shown, "side %d's forearm" % side
		for other in range(3):
			if other != hands:
				assert not set(forearms[side * 3 + other]) - set(forearms[side * 3 + hands]) & shown


def test_a_starts_from_the_start_state(game):
	open_juggler(game)
	start_game(game)
	assert list(game.peek("wJugglerBallPos", 0, 3)) == [0, LAST[1], 0]
	assert game.peek("wJugglerHands") == 1, "in the middle"
	assert game.peek("wJugglerTurn") == 0, "inner first"
	assert word(game, "wJugglerScore") == 0
	assert hint_shows(game, "B QUIT")
	# drawing the hint waits for VBlank in VRAM bank 1, where the BG map's copy once wrote tile ids
	# over the LCD's attributes
	game.wait(10)
	assert lcd_attrs_ok(game)


def test_the_tab_arrow_hides_while_playing(game):
	open_juggler(game)
	assert arrow_shown(game), "idle"
	start_game(game)
	game.poke("wJugglerTimer", 200)
	game.wait(4)
	assert not arrow_shown(game), "in a game"
	quit_game(game, "NO")
	assert game.peek("wJugglerMode") == PLAYING
	game.press("b", after=10)
	assert not arrow_shown(game), "while QUIT? asks"
	game.press("b", after=10)
	drop_a_ball(game)
	game.wait(4)
	assert not arrow_shown(game), "while TRY AGAIN? asks"
	game.press("b", after=10)
	assert game.peek("wJugglerMode") == IDLE
	assert arrow_shown(game), "back idle"


def bg_cells(game):
	"""The visible cells, as (tile, attribute): the Pokégear shows a card in the window (its map at
	$9C00, WY 0) or the BG ($9800), drawing the next card into the other."""
	m = game.pyboy.memory
	base = 0x9C00 if m[0xFF4A] == 0 else 0x9800
	return [(m[0, base + r * 32 + c], m[1, base + r * 32 + c]) for r in range(18) for c in range(20)]


def test_switching_to_the_card_never_mixes_the_two_cards(game):
	"""Every visible cell shows the old card's tile and attribute or the new card's: the card's drawing
	once left the BG map copy on, sending a third of its tiles into the old card's visible map under
	the old attributes, where they showed as letters."""
	open_pokegear(game)
	go_to(game, PHONE)
	old = bg_cells(game)
	game.press("right", hold=2, after=0)
	frames = []
	for _ in range(60):
		game.wait(1)
		frames.append(bg_cells(game))
	new = frames[-1]
	assert game.peek("wPokegearCard") == JUGGLER and lcd_attrs_ok(game)
	for f, cells in enumerate(frames):
		mixed = [i for i, cell in enumerate(cells) if cell not in (old[i], new[i])]
		assert not mixed, "frame %d: %d cells mixing the two cards, from row %d" % (f, len(mixed), mixed[0] // 20)


def test_the_card_draws_with_the_bg_map_copy_off(game):
	"""When the card's drawing hands back (Pokegear_FinishTilemap follows it), the BG map copy is
	off: left on, the next VBlank sends a third of the card's tiles into the map the old card still
	shows, under the old attributes, as letters. Whether a VBlank lands in that gap depends on
	timing, which PyBoy's misses and a stricter emulator's doesn't, so this checks the cause."""
	open_pokegear(game)
	go_to(game, PHONE)
	seen = []
	bank, address = game.pyboy.symbol_lookup("Pokegear_FinishTilemap")
	game.pyboy.hook_register(bank, address, lambda _: seen.append(
		(game.peek("wPokegearCard"), game.peek("hBGMapMode"))), None)
	try:
		game.press("right", after=40)
	finally:
		game.pyboy.hook_deregister(bank, address)
	assert (JUGGLER, 0) in seen and not any(card == JUGGLER and mode for card, mode in seen), seen


def test_switching_to_the_card_lights_nothing_before_the_lcd(game):
	"""Coming from another card, the card's number changes a frame before its screen is drawn: the
	lit pieces once showed over the old card until the LCD came up."""
	open_pokegear(game)
	go_to(game, PHONE)
	game.press("right", hold=2, after=0)
	for _ in range(120):
		game.wait(1)
		lit = [entry for entry in oam(game) if entry[0] and entry[3] & BANK1]
		if lit:
			assert game.peek("wPokegearCard") == JUGGLER
			assert lcd_attrs_ok(game), "the LCD is up before anything on it lights"
			break
	else:
		raise AssertionError("nothing lit")


def test_left_and_right_move_the_hands(game):
	open_juggler(game)
	start_game(game)
	game.poke("wJugglerTimer", 200) # nothing moves
	game.press("left", after=4)
	assert game.peek("wJugglerHands") == 0
	game.press("left", after=4)
	assert game.peek("wJugglerHands") == 0, "already at the left"
	game.press("right", after=4)
	assert game.peek("wJugglerHands") == 1
	game.press("right", after=4)
	game.press("right", after=4)
	assert game.peek("wJugglerHands") == 2, "stops at the right"
	game.press("left", after=4)
	assert game.peek("wJugglerHands") == 1
	assert game.peek("wJugglerMode") == PLAYING


@pytest.mark.parametrize("arc, side, hands", [
	(0, "left", 2), (1, "left", 1), (2, "left", 0), # the left hand: outer at 0, inner at 2
	(0, "right", 0), (1, "right", 1), (2, "right", 2), # the right hand: inner at 0, outer at 2
])
def test_a_ball_in_a_slot_with_its_hand_is_caught(game, arc, side, hands):
	"""A ball waiting in a bottom slot, moving on with that side's hand there: a point, back up."""
	open_juggler(game)
	start_game(game)
	positions = [3, 3, 3]
	directions = [1, 1, 1]
	positions[arc] = 0 if side == "left" else LAST[arc]
	directions[arc] = -1 if side == "left" else 1 # the way it came down
	place(game, hands, positions, directions, arc)
	game.wait(4)
	assert game.peek("wJugglerMode") == PLAYING
	assert game.peek("wJugglerBallPos", arc) == (1 if side == "left" else LAST[arc] - 1), "back up"
	assert word(game, "wJugglerScore") == 1
	assert game.peek("wJugglerBallDir", arc) == (1 if side == "left" else 0xff), "back over the arc"


def sfx_constant(name):
	text = (ROOT / "constants" / "sfx_constants.asm").read_text(encoding="utf-8")
	names = re.findall(r"^\s*const (SFX_\w+)", text, re.M)
	return names.index(name)


def test_the_music_is_halved_only_while_the_balls_move(game):
	"""wMusicDuck is set only in a game, so the beeps stand out; idle, under a question, and so on
	leaving the card, the music is whole."""
	open_juggler(game)
	assert game.peek("wMusicDuck") == 0, "idle"
	start_game(game)
	game.wait(2)
	assert game.peek("wMusicDuck") == 1, "playing"
	game.press("b", after=4)
	assert game.peek("wJugglerMode") == PAUSED and game.peek("wMusicDuck") == 0, "QUIT?"
	game.press("b", after=4)
	assert game.peek("wMusicDuck") == 1
	drop_a_ball(game)
	game.wait(2)
	assert game.peek("wMusicDuck") == 0, "TRY AGAIN?"


@pytest.mark.parametrize("channel, envelope, duck, halved", [
	(0, 0xF7, 1, 0x77), (1, 0xA3, 1, 0x53), (3, 0x81, 1, 0x41), # pulse and noise: the volume nibble
	(2, 0x10, 1, 0x20), (2, 0x20, 1, 0x30), (2, 0x30, 1, 0x30), (2, 0x05, 1, 0x05), # wave: a step down
	(4, 0xF7, 1, 0xF7), (7, 0x81, 1, 0x81), # the sound effects' channels: whole
	(0, 0xF7, 0, 0xF7), # no duck
])
def test_ducking_halves_the_music_channels_only(game, channel, envelope, duck, halved):
	game.poke("wMusicDuck", duck)
	game.poke("wCurChannel", channel)
	assert call(game, "DuckMusicEnvelope", a=envelope)["a"] == halved


def test_a_ball_landing_on_its_hand_sounds_the_catch(game):
	"""It lands with a step beep and is caught the same frame: the catch beep sounds over the step's.
	PlaySFX keeps a playing sound over a lower-priority one (a higher number), and the catch beep was
	once numbered after the steps, so it never sounded there."""
	open_juggler(game)
	start_game(game)
	place(game, 0, [3, 3, 1], [1, 1, -1], 2, timer=200) # the outer ball, the left hand at it
	game.poke("wJugglerTurn", 2)
	game.poke("wJugglerTimer", 2)
	game.wait(3)
	assert word(game, "wJugglerScore") == 1, "caught as it landed"
	assert game.peek("wCurSFX") == sfx_constant("SFX_JUGGLER_CATCH")


@pytest.mark.parametrize("side", ["left", "right"])
def test_the_catch_counts_the_moment_the_hand_is_there(game, side):
	"""A ball waiting in its slot is caught as soon as its hand gets there, long before it moves on:
	the point, and the ball turned back up the arc; the hand can then leave."""
	open_juggler(game)
	start_game(game)
	positions, directions = [3, 3, 3], [1, 1, 1]
	positions[2] = 0 if side == "left" else LAST[2]
	directions[2] = -1 if side == "left" else 1
	place(game, 1, positions, directions, 2, timer=120) # the hands in the middle: not yet
	game.wait(10)
	assert word(game, "wJugglerScore") == 0
	game.press("left" if side == "left" else "right", after=3)
	assert word(game, "wJugglerScore") == 1, "caught at once"
	assert game.peek("wJugglerBallDir", 2) == (1 if side == "left" else 0xff), "facing back up"
	assert game.peek("wJugglerBallPos", 2) == positions[2], "still in the slot till it moves"
	game.press("right" if side == "left" else "left", after=3) # the hand leaves
	game.poke("wJugglerTimer", 2)
	game.wait(4)
	assert game.peek("wJugglerMode") == PLAYING, "safe"
	assert game.peek("wJugglerBallPos", 2) == (1 if side == "left" else LAST[2] - 1)
	assert word(game, "wJugglerScore") == 1, "one point, not two"


@pytest.mark.parametrize("side", ["left", "right"])
def test_a_ball_coming_down_waits_in_the_slot(game, side):
	"""Coming down into a slot is no drop, wherever the hands are: the hand has till the ball's next
	move to get there."""
	open_juggler(game)
	start_game(game)
	positions, directions = [3, 3, 3], [1, 1, 1]
	positions[2] = 1 if side == "left" else LAST[2] - 1
	directions[2] = -1 if side == "left" else 1
	place(game, 1, positions, directions, 2) # the hands in the middle: not the outer arc's
	game.wait(4)
	assert game.peek("wJugglerMode") == PLAYING
	assert game.peek("wJugglerBallPos", 2) == (0 if side == "left" else LAST[2]), "in the slot"
	assert word(game, "wJugglerScore") == 0
	game.poke("wJugglerHands", 0 if side == "left" else 2) # the hand gets there in time
	game.poke("wJugglerTurn", 2)
	game.poke("wJugglerTimer", 2)
	game.wait(4)
	assert game.peek("wJugglerMode") == PLAYING
	assert word(game, "wJugglerScore") == 1, "caught on its way out"


@pytest.mark.parametrize("side", ["left", "right"])
def test_a_missed_ball_drops_and_ends_the_game(game, side):
	open_juggler(game)
	start_game(game)
	positions, directions = [3, 3, 3], [1, 1, 1]
	positions[2] = 0 if side == "left" else LAST[2]
	directions[2] = -1 if side == "left" else 1
	place(game, 1, positions, directions, 2) # waiting in the slot, the hands in the middle: dropped
	put_word(game, "wJugglerScore", 5)
	game.wait(4)
	assert game.peek("wJugglerMode") == OVER
	assert game.peek("wJugglerMiss") == (MISS_LEFT if side == "left" else MISS_RIGHT)
	assert game.peek("wJugglerBallPos", 2) == 0xff
	game.wait(2)
	crash = sprite_lists("JugglerCrashes")[(0 if side == "left" else 4)]
	assert set(crash) <= set(oam(game)), "the broken Poké Ball lit"
	tiles = [entry[2] for entry in oam(game) if entry[3] & BANK1]
	assert tiles.count(BALL_TILE) == 2, "the other two balls"
	assert list(game.peek("wJugglerDigits", 0, 4)) == [10, 10, 10, 5], "the score stays up"


@pytest.mark.parametrize("side", ["left", "right"])
def test_the_crash_lights_step_by_step_and_loops(game, side):
	"""The broken Poké Ball, then the lines, then the Voltorb, then the angry mark, half a second
	apart, all of them held lit a second, then dark half a second, round again; only on the side the
	ball fell."""
	crashes = sprite_lists("JugglerCrashes")
	steps = crashes[:4] if side == "left" else crashes[4:]
	others = crashes[4:] if side == "left" else crashes[:4]
	open_juggler(game)
	start_game(game)
	positions, directions = [3, 3, 3], [1, 1, 1]
	positions[2] = 0 if side == "left" else LAST[2]
	directions[2] = -1 if side == "left" else 1
	place(game, 1, positions, directions, 2)
	game.wait(4)
	assert game.peek("wJugglerMode") == OVER
	for frame in [5, 35, 65, 95, 140, 160, 177]:
		game.poke("wJugglerCrashFrame", frame)
		game.wait(1)
		shown = set(oam(game))
		now = game.peek("wJugglerCrashFrame")
		lit = next(k + 1 for k, end in enumerate(CRASH_STEP_ENDS) if now < end) % 5
		for k, step in enumerate(steps):
			assert (set(step) <= shown) == (k < lit), "frame %d, step %d" % (frame, k)
		assert not any(set(step) & shown for step in others), "the other side stays dark"
	game.wait(4)
	assert game.peek("wJugglerCrashFrame") < 10, "round again"
	assert set(steps[0]) <= set(oam(game))


def test_a_loss_asks_try_again_and_left_right_stay(game):
	open_juggler(game)
	start_game(game)
	drop_a_ball(game, 12)
	assert question_shows(game, "TRY AGAIN?")
	assert high_score_shows(game, 12)
	for button in ("left", "right", "start", "select"):
		game.press(button, after=40)
		assert game.peek("wPokegearCard") == JUGGLER and game.peek("wJugglerMode") == OVER, button
	game.press("b", after=10)
	assert game.peek("wJugglerMode") == IDLE, "B: back to the lit idle screen"
	assert hint_shows(game, "A START")
	assert lcd_attrs_ok(game)
	game.press("left", after=40)
	assert game.peek("wPokegearCard") == PHONE, "idle, Left changes tabs again"


def test_try_again_yes_starts_a_new_game(game):
	open_juggler(game)
	start_game(game)
	drop_a_ball(game, 12)
	game.press("a", after=10)
	assert game.peek("wJugglerMode") == PLAYING
	assert word(game, "wJugglerScore") == 0
	assert game.peek("wJugglerMiss") == 0
	assert list(game.peek("wJugglerBallPos", 0, 3)) == [0, LAST[1], 0]
	assert hint_shows(game, "B QUIT")


def test_moves_go_in_turn_inner_middle_outer(game):
	open_juggler(game)
	start_game(game)
	game.poke("wJugglerTimer", 2)
	game.wait(3)
	assert list(game.peek("wJugglerBallPos", 0, 3)) == [1, LAST[1], 0]
	game.poke("wJugglerTimer", 2)
	game.wait(3)
	assert list(game.peek("wJugglerBallPos", 0, 3)) == [1, LAST[1] - 1, 0]
	game.poke("wJugglerTimer", 2)
	game.wait(3)
	assert list(game.peek("wJugglerBallPos", 0, 3)) == [1, LAST[1] - 1, 1]
	assert game.peek("wJugglerTurn") == 0


@pytest.mark.parametrize("score, frames", [(0, 20), (24, 20), (25, 19), (50, 18), (249, 11), (250, 10), (999, 10)])
def test_the_speed(game, score, frames):
	open_juggler(game)
	start_game(game)
	put_word(game, "wJugglerScore", score)
	place(game, 0, [3, 3, 3], [1, 1, 1], 0)
	game.wait(3)
	assert game.peek("wJugglerTimer") in (frames, frames - 1)


def test_the_score_stops_at_999(game):
	open_juggler(game)
	start_game(game)
	put_word(game, "wJugglerScore", 999)
	place(game, 2, [0, 3, 3], [-1, 1, 1], 0) # the inner ball caught on the left
	game.wait(4)
	assert game.peek("wJugglerMode") == PLAYING
	assert word(game, "wJugglerScore") == 999
	assert list(game.peek("wJugglerDigits", 0, 4)) == [10, 9, 9, 9]


def test_quit_asks_in_the_top_bar_and_b_goes_back(game):
	open_juggler(game)
	start_game(game)
	game.poke("wJugglerTimer", 5)
	positions = list(game.peek("wJugglerBallPos", 0, 3))
	game.press("b", after=10)
	assert game.peek("wJugglerMode") == PAUSED
	assert question_shows(game, "QUIT?")
	game.wait(60)
	assert list(game.peek("wJugglerBallPos", 0, 3)) == positions, "the game waits"
	for button in ("left", "right"):
		game.press(button, after=20)
	assert game.peek("wJugglerHands") == 1 and game.peek("wPokegearCard") == JUGGLER, "Left and Right do nothing"
	game.press("b", after=10)
	assert game.peek("wJugglerMode") == PLAYING
	assert hint_shows(game, "B QUIT")
	assert lcd_attrs_ok(game)
	assert word(game, "wJugglerHighScore") == 0


def test_start_asks_too(game):
	open_juggler(game)
	start_game(game)
	game.poke("wJugglerTimer", 200)
	put_word(game, "wJugglerScore", 7)
	quit_game(game, button="start")
	assert game.peek("wJugglerMode") == IDLE
	assert saved_high_score(game) == 7


def test_b_quits_and_the_score_counts(game):
	open_juggler(game)
	start_game(game)
	game.poke("wJugglerTimer", 200)
	put_word(game, "wJugglerScore", 321)
	quit_game(game)
	assert game.peek("wJugglerMode") == IDLE, "YES: back to the lit idle screen"
	assert game.peek("wPokegearCard") == JUGGLER, "the game ends, not the Pokégear"
	assert hint_shows(game, "A START")
	assert lcd_attrs_ok(game)
	assert word(game, "wJugglerHighScore") == 321
	assert saved_high_score(game) == 321
	assert high_score_shows(game, 321)


def test_a_lower_score_keeps_the_high_score(game):
	first = event_flag("EVENT_JUGGLER_HIGH_SCORE_BIT_0")
	for i in range(HIGH_SCORE_FLAGS):
		set_flag(game, first + i, 500 >> i & 1)
	open_juggler(game)
	assert word(game, "wJugglerHighScore") == 500
	start_game(game)
	game.poke("wJugglerTimer", 200)
	put_word(game, "wJugglerScore", 499)
	quit_game(game)
	assert word(game, "wJugglerHighScore") == 500
	assert saved_high_score(game) == 500


def test_the_high_score_survives_leaving_and_starts_at_zero(game):
	assert saved_high_score(game) == 0, "a save from before the card has every flag clear"
	open_juggler(game)
	assert word(game, "wJugglerHighScore") == 0
	start_game(game)
	game.poke("wJugglerTimer", 200)
	put_word(game, "wJugglerScore", 42)
	quit_game(game)
	game.press("b", after=10) # idle, B leaves the Pokégear
	left_the_pokegear(game)
	game.press("b", after=60)
	open_juggler(game)
	assert word(game, "wJugglerHighScore") == 42
	assert high_score_shows(game, 42)
