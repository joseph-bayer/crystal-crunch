"""The CRANE GAME in every Pokémon Center but Indigo Plateau's.

Talking to the machine checks for coins and the Coin Case like the other Game Corner games. A credit
is 10 coins for two drops. The claw sweeps along the rail on its own and A drops it. The plushes ride
a belt, so where a plush is when the claw touches down is what counts: within 7 pixels the claw holds
it, whatever the species, and it never slips. A plush it takes goes down the chute and is recorded in wPlushes, one bit a species, saved in SRAM
copies of its own. The two plushes on the belt are the day's, picked at random the first time the
machine opens that day from those not yet won (never the dolls Mom and Mystery Gift give), and saved
with the record; one won stays gone until tomorrow. An item ball rides with them, a vitamin inside,
one a day too. A plush won can be set up on one of the bedroom's two doll spots from the PC's
DECORATION menu: ORNAMENT, then CRANE GAME PLUSH. On Tuesdays a restock man stands by the machine:
he offers three plushes not won, and the one ordered is in the machine the next new day.

Under the cabinet is a strip: the prize bin, where a won plush or ball lands and stays until the next
credit; the CREDITS (the coins) and TRIES counters in lit digits; a mascot that cheers a win and
slumps at a miss; and along the bottom one row of the machine's messages in the small font, the A and
B buttons in it."""

import re

import pytest

from harness import constants, data
from harness.game import CURSOR
from harness.alt_shiny import call
from harness.dex_forms import save_game
from test_battle_tower_reward import fill_items_pocket
from test_blackjack import give_coin_case, record_sounds, set_coins, sfx_constants
from test_level_scaling import species_index

ROOT = data.ROOT
COST, DROPS, STOCK = 10, 2, 2
SLOTS = STOCK + 1  # and the item ball
BALL = STOCK
BALL_INDEX = 0xffff
VITAMINS = ["HP UP", "PROTEIN", "IRON", "CARBOS", "CALCIUM", "ZINC"]
NUM_SPECIES = 251
STEP = 37
SLOT_LENGTH = 4
SLOT_X = 3
GRAB_REACH = 7
ASK, START, SWEEP, LOWER, GRAB, RAISE, CARRY, FALL, BOUNCE, WIN, MISS, NEXT, QUIT = range(13)
LEFT, RIGHT = 24, 136
CHUTE_X = 8  # where the claw lets go, and where every drop starts
TOP, LOW = 16, 62
BELT_START, BELT_END, BELT_FIRST, BELT_FRAMES = 24, 160, 56, 2
BELT_GAP = (BELT_END - BELT_START) // SLOTS
REACH_LEFT, REACH_RIGHT = 40, 136
LOWER_FRAMES = LOW - TOP  # a pixel a frame
CENTERS = sorted(re.findall(r"map_attributes (\w+Pokecenter1F), (\w+),",
	data.read("data/maps/attributes.asm")))
CENTERS = [(name, const) for name, const in CENTERS if name != "IndigoPlateauPokecenter1F"]
MACHINE_SPOT, RESTOCK_SPOT = (7, 1), (8, 1)
MACHINES = {const: ((MACHINE_SPOT[0], MACHINE_SPOT[1] + 1), "up") for _, const in CENTERS}
TUESDAY = 2
OFFERS = 3
EXCLUDED = ["PIKACHU", "CLEFAIRY", "JIGGLYPUFF", "BULBASAUR", "CHARMANDER", "SQUIRTLE", "POLIWAG",
	"DIGLETT", "STARYU", "MAGIKARP", "ODDISH", "GENGAR", "SHELLDER", "GRIMER", "VOLTORB", "WEEDLE",
	"GEODUDE", "MACHOP"]


def coins(game):
	high, low = game.peek("wCoins", 0, 2)
	return high << 8 | low


def state(game):
	return game.peek("wJumptableIndex")


def wait_for(game, check, what, frames=900):
	"""Run frames until check() holds."""
	for _ in range(frames):
		if check():
			return
		game.wait(1)
	raise AssertionError("never reached: " + what)


def open_machine(game, map_name="GOLDENROD_POKECENTER_1F", start_coins=100):
	set_coins(game, start_coins)
	give_coin_case(game)
	spot, facing = MACHINES[map_name]
	game.poke("wEcruteakPokecenter1FSceneID", 1)  # Bill's first-visit scene done
	game.warp(map_name, *spot)
	game.press(facing, after=10)
	game.press("a")


# The row of text under the cabinet: the message in the small font (which PyBoy's tilemap can't
# read, so it's read from wCraneMessage), the buttons in it, and wCraneBar saying what A and B do
BAR_NONE, BAR_PLAY, BAR_DROP, BAR_OK = range(4)
TEXT_TILES_WIDE = 20  # the whole row
ROW_CHARS = TEXT_TILES_WIDE * 2  # two small letters to a tile, the margin's space included
MESSAGE_LENGTH = ROW_CHARS + 4
TERMINATOR = 0x50
NO_BUTTON = 0xff
BUTTON_MARKS = ("(A)", "(B)")
ASK_TEXT = "(A) PAY 10 COINS     (B) QUIT"
ASK_CELLS = (1, 11)
EMPTY_TEXT = "IT'S EMPTY! COME BACK TOMORROW! (A) OK"
MISSED_TEXT = "MISSED. (A) OK"
JUMPTABLE_EXIT = 0x80


def encoding():
	"""{text: byte}, the first byte for each."""
	result = {}
	for byte, text in sorted(constants.charmap().items()):
		result.setdefault(text, byte)
	return result


def encode(text):
	codes = encoding()
	return [codes[char] for char in text]


def message_bytes(game):
	raw = game.peek("wCraneMessage", 0, MESSAGE_LENGTH)
	assert TERMINATOR in raw, "the message has no end: %s" % raw
	return raw[:raw.index(TERMINATOR)]


def decode(raw):
	chars = constants.charmap()
	return "".join(chars.get(byte, "?%02x" % byte) for byte in raw)


def button_cells(game):
	"""The row's cells for the A and B buttons, None for none."""
	return tuple(None if cell == NO_BUTTON else cell for cell in game.peek("wCraneButtonCells", 0, 2))


def message_row(game):
	"""The row's message as it's drawn into the small font's tiles: its margin's space first, two
	spaces where each button goes."""
	return decode(message_bytes(game))


def laid_out(text):
	"""A message written with (A) and (B) for the buttons, as the row lays it out: the margin's space,
	then each button on a whole tile (a space before it if need be), two spaces under it; and the cells
	the buttons take."""
	row, cells = " ", [None, None]
	i = 0
	while i < len(text):
		mark = text[i:i + 3]
		if mark in BUTTON_MARKS:
			if len(row) % 2:
				row += " "
			cells[BUTTON_MARKS.index(mark)] = len(row) // 2
			row += "  "
			i += 3
		else:
			row += text[i]
			i += 1
	return row, tuple(cells)


def marked(row, cells):
	"""A row with each button's two spaces shown as (A) or (B)."""
	for cell, mark in sorted(((cell, mark) for cell, mark in zip(cells, BUTTON_MARKS) if cell is not None),
			reverse=True):
		assert row[cell * 2:cell * 2 + 2] == "  ", "the button's cell has letters under it: %r" % row
		row = row[:cell * 2] + mark + row[cell * 2 + 2:]
	return row


def said(text):
	"""What message() shows for a message written with (A) and (B)."""
	return marked(*laid_out(text))


def message(game):
	"""The row's message with the buttons marked; it starts with the margin's space and fits the row."""
	row = message_row(game)
	assert row.startswith(" ") and len(row) <= ROW_CHARS, row
	return marked(row, button_cells(game))


def bar(game):
	return game.peek("wCraneBar")


def wait_for_question(game, frames=900):
	"""PAY 10 COINS up, A to play and B to quit."""
	wait_for(game, lambda: state(game) == ASK and bar(game) == BAR_PLAY, "the question", frames)
	assert message(game) == said(ASK_TEXT)
	assert button_cells(game) == ASK_CELLS


def wait_for_ok(game, frames=900):
	"""A message waiting for A, as message() shows it."""
	wait_for(game, lambda: bar(game) == BAR_OK, "a message with OK", frames)
	return message(game)


def play(game, map_name="GOLDENROD_POKECENTER_1F", start_coins=100):
	"""In the machine, a credit paid, the claw sweeping."""
	open_machine(game, map_name, start_coins)
	wait_for_question(game)
	game.press("a")
	wait_for(game, lambda: state(game) == SWEEP, "the sweep")


def drop_at(game, x):
	wait_for(game, lambda: state(game) == SWEEP and game.peek("wCraneX") == x, "the claw at %d" % x)
	game.press("a", hold=2, after=0)


def stock(game):
	raw = game.peek("wCraneStock", 0, SLOTS * SLOT_LENGTH)
	return [dict(index=raw[i] | raw[i + 1] << 8, won=raw[i + 2], x=raw[i + 3])
		for i in range(0, len(raw), SLOT_LENGTH)]


def place(game, slot, x):
	game.poke("wCraneStock", x, slot * SLOT_LENGTH + SLOT_X)


RECORD_SIZE = (NUM_SPECIES + 7) // 8


def won(game):
	"""The species indexes whose plush is won."""
	flags = game.peek("wPlushesWon", 0, RECORD_SIZE)
	return {i * 8 + bit + 1 for i, byte in enumerate(flags) for bit in range(8) if byte >> bit & 1}


def set_won(game, indexes):
	flags = [0] * RECORD_SIZE
	for index in indexes:
		flags[(index - 1) // 8] |= 1 << ((index - 1) % 8)
	for i, byte in enumerate(flags):
		game.poke("wPlushesWon", byte, i)


def check_stock(game, plushes_won=frozenset(), ball_won=False):
	"""Two plushes not won, not dolls, not the same; the item ball after them; spaced on the belt."""
	excluded = {species_index()[name] for name in EXCLUDED}
	slots = stock(game)
	picks = [slot["index"] for slot in slots[:STOCK]]
	assert all(1 <= pick <= NUM_SPECIES for pick in picks), picks
	assert len(set(picks)) == STOCK
	assert not set(picks) & (excluded | set(plushes_won)), picks
	assert slots[BALL]["index"] == BALL_INDEX and slots[BALL]["won"] == int(ball_won)
	assert [slot["x"] for slot in slots] == [BELT_FIRST + i * BELT_GAP for i in range(SLOTS)]
	return picks


def reopen(game):
	call(game, "Crane_FillStock")


def set_day(game, day):
	"""Move the start day so the clock's day comes out as `day`."""
	game.poke("wStartDay", (game.peek("wStartDay") + day - game.peek("wCurDay")) & 0xff)


# The data

def test_the_excluded_species_are_the_small_dolls_but_unown_and_tentacool():
	dolls = re.findall(r"const DECO_(\w+)_DOLL\b", data.read("constants/deco_constants.asm"))
	small = {name.replace("SURF_", "") for name in dolls if not name.startswith(("BIG_", "GOLD_", "SILVER_"))}
	assert small - {"UNOWN", "TENTACOOL"} == set(EXCLUDED)
	listed = re.findall(r"^\tdw (\w+)$", data.read("engine/games/crane_game.asm").split("CraneExcludedSpecies:")[1]
		.split("dw 0")[0], re.M)
	assert listed == EXCLUDED


def test_the_record_is_a_bit_a_species(game):
	"""No shiny plushes: one bit for each of the 251, 32 bytes; then today's day, its two picks,
	whether its item ball is won, and the plushes set up on the bedroom's two doll spots."""
	start = game.pyboy.symbol_lookup("wPlushes")[1]
	end = game.pyboy.symbol_lookup("wPlushesEnd")[1]
	assert RECORD_SIZE == 32 and end - start == RECORD_SIZE + 1 + STOCK + 1 + OFFERS + 1 + 1 + 2
	assert "Shiny" not in data.read("ram/wram.asm").split('SECTION "Plushes"')[1].split("SECTION")[0]


def test_the_record_is_saved_apart_from_the_game_data():
	sram = data.read("ram/sram.asm")
	for name in ("sPlushesMagic", "sPlushes", "sPlushesChecksum", "sBackupPlushesMagic"):
		assert re.search(r"^%s::" % name, sram, re.M)
	saving = data.read("engine/menus/save.asm")
	for routine in ("SavePlushes", "SaveBackupPlushes", "LoadPlushes", "LoadBackupPlushes"):
		assert "farcall %s" % routine in saving


# Getting in

def test_the_machine_is_in_every_pokemon_center():
	"""Two tiles left of the PC, in the 21 centers sharing the standard layout; not Indigo Plateau's,
	and no longer in the Game Corners."""
	assert len(CENTERS) == 21
	blocks = data.read("data/maps/blocks.asm")
	for name, _ in CENTERS:
		text = data.read("maps/%s.asm" % name)
		events = re.findall(r"bg_event +(\d+), +(\d+), (\w+), (\w+CraneGameScript)", text)
		assert events == [(str(MACHINE_SPOT[0]), str(MACHINE_SPOT[1]), "BGEVENT_UP", name + "CraneGameScript")], name
		assert "SPRITE_VIRTUAL_BOY" not in text and "_CRANE_GAME\n" not in text, name
		assert re.search(r"%s_Blocks:\n(\w+_Blocks:\n)*\tINCBIN \"maps/Pokecenter1F.ablk\"" % name, blocks), name
	for name in ("IndigoPlateauPokecenter1F", "GoldenrodGameCorner", "CeladonGameCorner"):
		assert "CraneGame" not in data.read("maps/%s.asm" % name)


MACHINE_BLOCK = 0x40
WALL_BLOCK = 0x13  # the wall over the floor, which it stood in front of


def test_the_machine_is_drawn_in_the_map_like_the_pc():
	"""Its own block in the Pokecenter tileset, in the shared layout where it stands: the wall's block
	with the machine in its right column, three tiles tall like the PC, a wall to walk into."""
	layout = (ROOT / "maps/Pokecenter1F.ablk").read_bytes()
	x, y = MACHINE_SPOT
	assert layout[(y // 2) * 5 + x // 2] == MACHINE_BLOCK
	meta = (ROOT / "data/tilesets/pokecenter_metatiles.bin").read_bytes()
	attrs = (ROOT / "data/tilesets/pokecenter_attributes.bin").read_bytes()
	assert len(meta) == len(attrs) == (MACHINE_BLOCK + 1) * 16
	coll = re.findall(r"^\ttilecoll (\w+), (\w+), (\w+), (\w+)", data.read("data/tilesets/pokecenter_collision.asm"), re.M)
	assert len(coll) == MACHINE_BLOCK + 1
	assert coll[MACHINE_BLOCK] == ("WALL", "WALL", "FLOOR", "WALL")
	wall = meta[WALL_BLOCK * 16:(WALL_BLOCK + 1) * 16]
	block = meta[MACHINE_BLOCK * 16:(MACHINE_BLOCK + 1) * 16]
	keep = [0, 1, 2, 3] + [r * 4 + c for r in (1, 2, 3) for c in (0, 1)]
	assert all(block[i] == wall[i] for i in keep)
	machine = {(block[r * 4 + c], attrs[MACHINE_BLOCK * 16 + r * 4 + c] & 0x08) for r in (1, 2, 3) for c in (2, 3)}
	assert len(machine) == 6, "six tiles of its own"


def test_no_garbage_shows_while_the_screen_opens(game):
	"""The screen stays white until its map is in VRAM: once its colours are sent (wBGPals2 no longer
	all white), the BG map's top rows are the cabinet's, tiles and attributes, never the overworld's
	tile ids over the machine's tiles."""
	open_machine(game)
	cleared = colours_seen = False
	for _ in range(600):
		game.wait(1)
		pals = game.peek("wBGPals2", 0, 8 * 8)
		white = all(byte == 0xff for byte in pals)
		if not cleared:
			cleared = white  # the overworld's colours gone: in the machine
			continue
		if white:
			continue
		colours_seen = True
		for i in range(3 * 20):
			assert bg_map(game, i) == game.peek("wTilemap", i), "cell %d's tile" % i
			assert bg_map(game, i, 1) == game.peek("wAttrmap", i), "cell %d's attribute" % i
		if state(game) == ASK and bar(game) == BAR_PLAY:
			break
	assert cleared and colours_seen


MAX_WHITE_FRAMES = 8  # was 21, with waits for a BG map the white screen never showed


def test_the_screen_is_white_only_while_the_machine_loads(game):
	"""From the fade's white to the machine's colours: a few frames, not a third of a second."""
	open_machine(game)
	white = 0
	for _ in range(600):
		game.wait(1)
		if all(byte == 0xff for byte in game.peek("wBGPals2", 0, 8 * 8)):
			white += 1
		elif white:
			break
	assert 0 < white <= MAX_WHITE_FRAMES, white


@pytest.mark.parametrize("map_name", sorted(MACHINES))
def test_each_pokemon_center_has_a_machine(game, map_name):
	open_machine(game, map_name)
	wait_for_question(game)


def test_no_coins(game):
	open_machine(game, start_coins=0)
	game.wait_for_text("You have no coins")
	assert state(game) != SWEEP


def test_no_coin_case(game):
	set_coins(game, 100)
	give_coin_case(game, False)
	spot, facing = MACHINES["GOLDENROD_POKECENTER_1F"]
	game.warp("GOLDENROD_POKECENTER_1F", *spot)
	game.press(facing, after=10)
	game.press("a")
	game.wait_for_text("COIN CASE")


def test_not_enough_coins(game):
	open_machine(game, start_coins=COST - 1)
	wait_for_question(game)
	game.press("a")
	assert wait_for_ok(game) == said("NOT ENOUGH COINS. (A) OK")
	assert coins(game) == COST - 1
	game.press("a", after=0)
	wait_for(game, lambda: state(game) & JUMPTABLE_EXIT, "the quit", 60)


def test_b_at_the_question_quits_for_free(game):
	open_machine(game)
	wait_for_question(game)
	game.press("b", after=0)
	wait_for(game, lambda: state(game) & JUMPTABLE_EXIT, "the quit", 60)
	assert coins(game) == 100
	game.wait(200)
	assert coins(game) == 100
	assert game.in_map("GOLDENROD_POKECENTER_1F")


def test_leaving_makes_no_exit_sound(game):
	"""B at the question: back on the map without the slots' quit sound ever playing."""
	sounds = record_sounds(game)
	open_machine(game)
	wait_for_question(game)
	game.press("b", after=0)
	wait_for(game, lambda: game.peek("wScriptRunning") == 0, "the map again", 300)
	assert game.in_map("GOLDENROD_POKECENTER_1F")
	assert sfx_constants()["SFX_QUIT_SLOTS"] not in sounds, sounds


def test_a_at_the_question_pays_and_shows_drop(game):
	open_machine(game)
	wait_for_question(game)
	game.press("a")
	wait_for(game, lambda: state(game) == SWEEP, "the sweep")
	assert coins(game) == 100 - COST
	assert bar(game) == BAR_DROP
	assert message(game) == said("(A) DROP!")
	assert button_cells(game) == (1, None)


# The screen: gfx/crane_game/screen.png, cut by the build into tiles, a tilemap, an attribute map
# and palettes

SCREEN = ROOT / "gfx" / "crane_game" / "screen"
SCREEN_ROWS, SCREEN_COLS = 18, 20
CABINET_ROWS = 12
STRIP_PAL = 7  # the mascot's palette, which the row of text shares
BG_BANK1 = 8
STRIP_ATTR = STRIP_PAL | BG_BANK1  # the strip's own tiles, in VRAM bank 1
TEXT_Y, TEXT_TILES = 17, 0x00  # the row of text, the bottom one, and its tiles
BUTTON_A, BUTTON_B, BLANK = 20, 21, 22
DIGIT_TILES, DIGIT_UNLIT = 23, 33  # 0-9, then every segment unlit
LAMP_LIT, LAMP_DARK = 34, 35
COUNTERS_Y = 14
CREDITS_X, CREDITS_DIGITS = 5, 4
LAMP_X = 10
TRIES_X, TRIES_DIGITS = 11, 2
DIGITS_PAL = 6  # the counters' digits' own palette
DIGITS_ATTR = DIGITS_PAL | BG_BANK1
PICTURE_PALS = 6  # the picture's palettes at most, before the digits' and the strip's
BIN_X, BIN_Y, BIN_SIZE = 1, 13, 3  # the prize bin, the picture's own cells
# the build makes each of these cells' top-left colour colour 0 of its palette alone (the Makefile's
# crane_palette_cells): the strip's black, and the bin's dark grey, the plush in it showing only there
STRIP_CELL, BIN_CELL = (1, 12), (2, 14)
BIN_LEFT, BIN_REST = 12, 110  # a won plush's left and top edges in the bin, in pixels on screen
BOUNCE_HEIGHTS = [1, 2, 3, 3, 2, 1, 0]  # pixels over where it rests, 2 frames each
BOUNCE_STEP = 2
DIGITS = ROOT / "gfx" / "pokegear" / "juggler_digits"
MASCOT = ROOT / "gfx" / "crane_game" / "clefairy"
MASCOT_X, MASCOT_Y, MASCOT_SIZE, MASCOT_TILES = 14, 12, 5, 0x80
MASCOT_FRAMES = 7
IDLE, CHEER, BIG_CHEER, SLUMP = range(4)
SLUMP_FRAME = 6
WHEEL = (5, 11)  # the wheel tile's cell
LEFTMOST_WHEEL = (4, 11)
WHEELS = ROOT / "gfx" / "crane_game" / "wheels"  # the wheel's turned drawing
SCREEN_TILES = 126  # the screen's tiles at most, vTiles2 $00 on
TURNED = SCREEN_TILES  # the turned drawing's tile, right after them
WHEEL_PIXELS = 4


def rom_bytes(game, symbol, count):
	bank, address = game.pyboy.symbol_lookup(symbol)
	return [game.pyboy.memory[bank, address + i] for i in range(count)]


def cell(x, y):
	return y * SCREEN_COLS + x


def mascot_window(frame):
	"""{cell: tile} for a frame of the mascot."""
	tilemap = MASCOT.with_suffix(".tilemap").read_bytes()
	start = frame * MASCOT_SIZE * MASCOT_SIZE
	return {cell(MASCOT_X + x, MASCOT_Y + y): MASCOT_TILES + tilemap[start + y * MASCOT_SIZE + x]
		for y in range(MASCOT_SIZE) for x in range(MASCOT_SIZE)}


def counter_tiles(value, digits):
	"""A counter's digit tiles: its leading zeros unlit, its last digit always lit."""
	text = "%0*d" % (digits, value)
	tiles, leading = [], True
	for i, char in enumerate(text):
		if char == "0" and leading and i < digits - 1:
			tiles.append(DIGIT_UNLIT)
		else:
			leading = False
			tiles.append(DIGIT_TILES + int(char))
	return tiles


def picture_attr(x, y):
	return SCREEN.with_suffix(".attrmap").read_bytes()[cell(x, y)]


def counters(game):
	"""{cell: (tile, attribute)} for CREDITS and TRIES, in the digits' palette, and TRIES' lamp, in the
	picture's palette for its cell."""
	cells = {}
	for x, tile in enumerate(counter_tiles(coins(game), CREDITS_DIGITS)):
		cells[cell(CREDITS_X + x, COUNTERS_Y)] = (tile, DIGITS_ATTR)
	drops = game.peek("wCraneDrops")
	for x, tile in enumerate(counter_tiles(drops, TRIES_DIGITS)):
		cells[cell(TRIES_X + x, COUNTERS_Y)] = (tile, DIGITS_ATTR)
	cells[cell(LAMP_X, COUNTERS_Y)] = (LAMP_LIT if drops else LAMP_DARK,
		picture_attr(LAMP_X, COUNTERS_Y) | BG_BANK1)
	return cells


def strip(game):
	"""{cell: (tile, attribute)} for every cell the game draws over the picture: the counters, the row
	of text (its tiles, the buttons in the cells wCraneButtonCells names) and the mascot's window for
	wCraneMascotFrame. The bin is the picture's own."""
	cells = counters(game)
	for x in range(TEXT_TILES_WIDE):
		cells[cell(x, TEXT_Y)] = (TEXT_TILES + x, STRIP_ATTR)
	for button, x in zip((BUTTON_A, BUTTON_B), button_cells(game)):
		if x is not None:
			cells[cell(x, TEXT_Y)] = (button, STRIP_ATTR)
	for i, tile in mascot_window(game.peek("wCraneMascotFrame")).items():
		cells[i] = (tile, STRIP_ATTR)
	return cells


def wrong_cells(game, cells):
	"""The cells on screen (the BG map in VRAM) that aren't as wanted: {(x, y): (tile, attribute,
	wanted)}."""
	return {(i % 20, i // 20): (bg_map(game, i), bg_map(game, i, 1), want)
		for i, want in cells.items() if (bg_map(game, i), bg_map(game, i, 1)) != want}


def bg_map(game, i, bank=0):
	"""A cell on screen: its tile id in the BG map (VRAM bank 0), or its attribute (bank 1)."""
	return game.pyboy.memory[bank, 0x9800 + (i // SCREEN_COLS) * 32 + i % SCREEN_COLS]


def vram_tiles(game, bank, address, count):
	return [game.pyboy.memory[bank, address + i] for i in range(count * 16)]


def strip_tiles(game, first, count):
	"""Strip tiles from `first` on, in VRAM bank 1."""
	return vram_tiles(game, 1, 0x9000 + first * 16, count)


SMALL_FONT_GLYPHS = {" ": 0, "?": 0x26, "'": 0x27, ".": 0x28, "-": 0x29, "!": 0x2a}
SMALL_FONT_GLYPHS.update({str(digit): 1 + digit for digit in range(10)})
SMALL_FONT_GLYPHS.update({chr(ord("A") + i): 0x0b + i for i in range(26)})
SMALL_FONT_TILES = (0x2b + 1) // 2


def small_text(game, text, tiles):
	"""The tiles a line of `text` should draw as: the small font's 4x8 letters (SmallFontGFX, two to
	a byte's nibbles), two to a tile, black on the paper, the rest of the line blank."""
	font = rom_bytes(game, "SmallFontGFX", SMALL_FONT_TILES * 8)
	glyphs = [SMALL_FONT_GLYPHS[char] for char in text] + [0] * (tiles * 2 - len(text))
	assert len(glyphs) == tiles * 2, "the text is longer than the line"
	def row(glyph, y):
		byte = font[(glyph >> 1) * 8 + y]
		return (byte << 4 & 0xf0) if glyph & 1 else byte & 0xf0
	result = []
	for tile in range(tiles):
		for y in range(8):
			byte = row(glyphs[tile * 2], y) | row(glyphs[tile * 2 + 1], y) >> 4
			result += [byte, byte]
	return result


def test_the_screen_picture_is_the_whole_screen():
	png = SCREEN.with_suffix(".png").read_bytes()
	assert png[12:16] == b"IHDR"
	width, height = int.from_bytes(png[16:20], "big"), int.from_bytes(png[20:24], "big")
	assert (width, height) == (160, 144) == (SCREEN_COLS * 8, SCREEN_ROWS * 8)
	assert len(SCREEN.with_suffix(".tilemap").read_bytes()) == SCREEN_ROWS * SCREEN_COLS
	assert len(SCREEN.with_suffix(".attrmap").read_bytes()) == SCREEN_ROWS * SCREEN_COLS
	assert len(SCREEN.with_suffix(".gbcpal").read_bytes()) <= PICTURE_PALS * 8


def test_the_screen_is_the_picture(game):
	"""Its tiles, where the tilemap puts them, flipped and colored as the attribute map says, in its
	palettes; but the strip's cells the game draws (the bin, the counters, the row of text and the
	mascot's window) and the wheels, which turn."""
	play(game)
	tilemap = list(SCREEN.with_suffix(".tilemap").read_bytes())
	attrmap = list(SCREEN.with_suffix(".attrmap").read_bytes())
	tiles = SCREEN.with_suffix(".2bpp").read_bytes()
	pals = list(SCREEN.with_suffix(".gbcpal").read_bytes())
	assert len(tilemap) == len(attrmap) == SCREEN_ROWS * SCREEN_COLS
	shown = game.peek("wTilemap", 0, len(tilemap))
	shown_attrs = game.peek("wAttrmap", 0, len(attrmap))
	drawn = strip(game)
	_, wheels = wheel_cells(tilemap)
	turned = turned_tiles(tilemap)
	for i in range(len(tilemap)):
		where = "cell %d, %d" % (i % 20, i // 20)
		if i in drawn:
			assert (shown[i], shown_attrs[i]) == drawn[i], where
		elif i in wheels:
			assert shown_attrs[i] == attrmap[i], where
			assert shown[i] in (tilemap[i], turned[tilemap[i]]), where
		else:
			assert (shown[i], shown_attrs[i]) == (tilemap[i], attrmap[i]), where
	vram = [game.pyboy.memory[0, 0x9000 + i] for i in range(len(tiles))]
	for tile in range(len(tiles) // 16):
		assert vram[tile * 16:tile * 16 + 16] == list(tiles[tile * 16:tile * 16 + 16]), "tile %d" % tile
	assert game.peek("wBGPals2", 0, len(pals)) == pals
	assert game.peek("wBGPals2", STRIP_PAL * 8, 8) == rom_bytes(game, "CraneMascotPal", 8)
	assert game.peek("wBGPals2", DIGITS_PAL * 8, 8) == rom_bytes(game, "CraneDigitsPal", 8)


def test_the_strip_at_the_question(game):
	"""On screen (the BG map in VRAM): the counters, the row of text with its buttons and the mascot,
	each with its attribute."""
	open_machine(game)
	wait_for_question(game)
	game.wait(10)
	wrong = wrong_cells(game, strip(game))
	assert not wrong, "strip cells on screen (shown tile, attribute, wanted): %s" % wrong


def test_the_ask_row(game):
	"""The question along the bottom row: its letters drawn in the small font into the row's tiles in
	VRAM bank 1, the A button in cell 1 and the B button in cell 11 (Blackjack's buttons), and the bar
	saying A plays and B quits."""
	open_machine(game)
	wait_for_question(game)
	game.wait(10)
	assert bar(game) == BAR_PLAY
	row = message_row(game)
	assert row == laid_out(ASK_TEXT)[0]
	assert row == "     PAY 10 COINS" + " " * 8 + "QUIT", row  # the margin, the buttons' tiles
	assert strip_tiles(game, TEXT_TILES, TEXT_TILES_WIDE) == small_text(game, row, TEXT_TILES_WIDE)
	for x in range(TEXT_TILES_WIDE):
		want = {1: BUTTON_A, 11: BUTTON_B}.get(x, TEXT_TILES + x)
		assert (bg_map(game, cell(x, TEXT_Y)), bg_map(game, cell(x, TEXT_Y), 1)) == (want, STRIP_ATTR), x
	assert strip_tiles(game, BUTTON_A, 2) == rom_bytes(game, "BlackjackButtonsGFX", 32)
	assert not any(strip_tiles(game, BLANK, 1))


def test_a_long_row_is_drawn_whole(game):
	"""The row is 20 tiles, drawn 9 at a time: the question's QUIT, in tiles 12-14, is past the first
	chunk, every letter drawn, and the tiles after it blank."""
	open_machine(game)
	wait_for_question(game)
	game.wait(10)  # the bar shows before the row goes out to VRAM, a few tiles a frame
	row = message_row(game)
	used = (len(row) + 1) // 2
	assert 9 < used < TEXT_TILES_WIDE, row
	drawn = strip_tiles(game, TEXT_TILES, TEXT_TILES_WIDE)
	for tile in range(12, used):
		assert any(drawn[tile * 16:tile * 16 + 16]), "tile %d of %r isn't drawn" % (tile, row)
	assert not any(drawn[used * 16:]), "the tiles past %r aren't blank" % row
	mascot = MASCOT.with_suffix(".2bpp").read_bytes()
	assert vram_tiles(game, 1, 0x8800, len(mascot) // 16) == list(mascot)


def wait_for_counters(game, credits, tries, frames=60):
	"""Wait until the counters on screen (the BG map in VRAM) are CREDITS `credits` and TRIES
	`tries`, the lamp lit while TRIES has any."""
	want = {cell(CREDITS_X + x, COUNTERS_Y): (tile, DIGITS_ATTR)
		for x, tile in enumerate(counter_tiles(credits, CREDITS_DIGITS))}
	want.update({cell(TRIES_X + x, COUNTERS_Y): (tile, DIGITS_ATTR)
		for x, tile in enumerate(counter_tiles(tries, TRIES_DIGITS))})
	want[cell(LAMP_X, COUNTERS_Y)] = (LAMP_LIT if tries else LAMP_DARK,
		picture_attr(LAMP_X, COUNTERS_Y) | BG_BANK1)
	for _ in range(frames):
		if not wrong_cells(game, want):
			return
		game.wait(1)
	raise AssertionError("counters on screen (shown tile, attribute, wanted): %s" % wrong_cells(game, want))


def test_counter_digits_light_from_the_first_that_isnt_a_leading_zero():
	unlit = DIGIT_UNLIT
	assert counter_tiles(100, 4) == [unlit, DIGIT_TILES + 1, DIGIT_TILES, DIGIT_TILES]
	assert counter_tiles(80, 4) == [unlit, unlit, DIGIT_TILES + 8, DIGIT_TILES]
	assert counter_tiles(0, 2) == [unlit, DIGIT_TILES]
	assert counter_tiles(1234, 4) == [DIGIT_TILES + n for n in (1, 2, 3, 4)]


def test_the_counters_count_coins_and_tries(game):
	"""CREDITS shows the coins and TRIES the credit's drops left, with its lamp dark at 0: 100 and 0
	before paying, 80 and 2 after, 1 after the first drop, and 0 again after the second."""
	open_machine(game)
	wait_for_question(game)
	wait_for_counters(game, 100, 0)
	game.press("a")
	wait_for(game, lambda: state(game) == SWEEP, "the sweep")
	wait_for_counters(game, 100 - COST, DROPS)
	keep_away(game)
	drop_at(game, LEFT + 1)
	assert wait_for_ok(game) == said(MISSED_TEXT)
	wait_for_counters(game, 100 - COST, DROPS)  # not until the drop's done with
	game.press("a")
	wait_for(game, lambda: state(game) == SWEEP, "the second drop")
	wait_for_counters(game, 100 - COST, DROPS - 1)
	keep_away(game)
	drop_at(game, LEFT + 1)
	assert wait_for_ok(game) == said(MISSED_TEXT)
	game.press("a")
	wait_for_question(game)
	wait_for_counters(game, 100 - COST, 0)


def test_four_digit_coins(game):
	open_machine(game, start_coins=1234)
	wait_for_question(game)
	wait_for_counters(game, 1234, 0)
	game.press("a")
	wait_for(game, lambda: state(game) == SWEEP, "the sweep")
	wait_for_counters(game, 1234 - COST, DROPS)


def colour_rows(tile):
	"""A 2bpp tile's colours, a list of 8 a row, left to right."""
	return [[(tile[y * 2] >> (7 - x) & 1) | (tile[y * 2 + 1] >> (7 - x) & 1) << 1 for x in range(8)]
		for y in range(8)]


def test_the_digit_and_lamp_tiles(game):
	"""In VRAM bank 1: the JUGGLER's digits, and the picture's lamp tile, lit, then dark (its colour 3
	turned to colour 2, the rest as it was)."""
	open_machine(game)
	wait_for_question(game)
	digits = DIGITS.with_suffix(".2bpp").read_bytes()
	assert len(digits) == (DIGIT_UNLIT - DIGIT_TILES + 1) * 16
	assert strip_tiles(game, DIGIT_TILES, DIGIT_UNLIT - DIGIT_TILES + 1) == list(digits)
	tilemap = SCREEN.with_suffix(".tilemap").read_bytes()
	tiles = SCREEN.with_suffix(".2bpp").read_bytes()
	lamp = tilemap[cell(LAMP_X, COUNTERS_Y)]
	lit = list(tiles[lamp * 16:lamp * 16 + 16])
	assert strip_tiles(game, LAMP_LIT, 1) == lit
	lit_colours = colour_rows(lit)
	assert any(3 in row for row in lit_colours), "the lamp has no colour 3 to turn dark"
	dark_colours = colour_rows(strip_tiles(game, LAMP_DARK, 1))
	assert dark_colours == [[2 if c == 3 else c for c in row] for row in lit_colours]


GLASS_CELL = (10, 5)
BLACK, WHITE = 0x0000, 0x7fff


def palettes():
	pals = SCREEN.with_suffix(".gbcpal").read_bytes()
	return [[pals[pal * 8 + i * 2] | pals[pal * 8 + i * 2 + 1] << 8 for i in range(4)]
		for pal in range(len(pals) // 8)]


def picture_colour(x, y):
	"""The picture's colour at a cell's top-left pixel, in the CGB's 15 bits."""
	from PIL import Image
	r, g, b = Image.open(SCREEN.with_suffix(".png")).convert("RGB").getpixel((x * 8, y * 8))
	return r >> 3 | (g >> 3) << 5 | (b >> 3) << 10


def test_the_glass_is_colour_0():
	"""The plushes going round are drawn behind the background, so they show only over colour 0: the
	build makes the glass's colour (at its cell's top-left pixel) colour 0 of every palette with it,
	whatever order rgbgfx would have put it in."""
	tilemap = SCREEN.with_suffix(".tilemap").read_bytes()
	attrmap = SCREEN.with_suffix(".attrmap").read_bytes()
	tiles = SCREEN.with_suffix(".2bpp").read_bytes()
	i = cell(*GLASS_CELL)
	attr = attrmap[i]
	row = 7 if attr & 0x40 else 0
	bit = 0 if attr & 0x20 else 7
	low, high = tiles[tilemap[i] * 16 + row * 2:tilemap[i] * 16 + row * 2 + 2]
	assert (low >> bit & 1) | (high >> bit & 1) << 1 == 0
	glass = picture_colour(*GLASS_CELL)
	assert palettes()[attr & 7][0] == glass
	for pal, colours in enumerate(palettes()):
		assert glass not in colours[1:], "palette %d" % pal


def rgb(r, g, b):
	return r | g << 5 | b << 10


DARK_GREY = rgb(10, 10, 10)  # the picture's 85, 85, 85
PINK, DARK_PINK = rgb(31, 20, 20), rgb(23, 5, 6)
CLAW_PAL = SLOTS  # the OBJ palette after the stock slots'
CLAW_TILES = 12  # the claw's, the cable's and the trolley's OBJ tiles, from 0


def test_the_strips_black_is_colour_0_of_its_palette():
	"""The build makes the strip cell's black colour 0 of that cell's palette alone, which has no glass
	in it; white is last. TRIES' lamp is in that palette."""
	attrmap = SCREEN.with_suffix(".attrmap").read_bytes()
	assert picture_colour(*STRIP_CELL) == BLACK
	pal = attrmap[cell(*STRIP_CELL)] & 7
	colours = palettes()[pal]
	assert colours[0] == BLACK and colours[3] == WHITE, [hex(c) for c in colours]
	assert attrmap[cell(LAMP_X, COUNTERS_Y)] & 7 == pal
	assert picture_colour(*GLASS_CELL) not in colours


def test_the_bins_grey_is_colour_0_of_its_palette():
	"""A won plush in the bin is drawn behind the background, so it shows only over colour 0: the build
	makes the bin's dark grey colour 0 of the bin's palette alone, and its black border another colour,
	which covers the plush. Every cell of the bin is in that palette."""
	attrmap = SCREEN.with_suffix(".attrmap").read_bytes()
	assert picture_colour(*BIN_CELL) == DARK_GREY
	pal = attrmap[cell(*BIN_CELL)] & 7
	colours = palettes()[pal]
	assert colours[0] == DARK_GREY, [hex(c) for c in colours]
	assert BLACK in colours[1:], [hex(c) for c in colours]
	assert picture_colour(*GLASS_CELL) not in colours
	assert pal != attrmap[cell(*STRIP_CELL)] & 7
	for y in range(BIN_SIZE):
		for x in range(BIN_SIZE):
			assert attrmap[cell(BIN_X + x, BIN_Y + y)] & 7 == pal, (BIN_X + x, BIN_Y + y)


def test_the_palette_cells_match_the_makefile():
	makefile = (ROOT / "Makefile").read_text()
	cells = re.search(r"^crane_palette_cells = ([\d ]+)$", makefile, re.M).group(1).split()
	assert cells == [str(n) for n in STRIP_CELL + BIN_CELL]


def test_the_picture_leaves_room_for_the_digits_and_the_strip():
	assert len(palettes()) <= PICTURE_PALS == DIGITS_PAL < STRIP_PAL
	makefile = (ROOT / "Makefile").read_text()
	assert "--nb-palettes %d " % PICTURE_PALS in makefile


def rom_colours(game, symbol):
	raw = rom_bytes(game, symbol, 8)
	return [raw[i * 2] | raw[i * 2 + 1] << 8 for i in range(4)]


def test_the_mascot_claw_and_digit_palettes(game):
	"""The mascot's (and the row of text's) is white, pink, dark pink and black, and the claw takes it
	too; the digits' is black, dark pink, dark grey for the unlit segments and white for the lit."""
	play(game)
	mascot = rom_colours(game, "CraneMascotPal")
	digits = rom_colours(game, "CraneDigitsPal")
	assert mascot == [WHITE, PINK, DARK_PINK, BLACK]
	assert digits == [BLACK, DARK_PINK, DARK_GREY, WHITE]
	assert game.peek("wBGPals2", STRIP_PAL * 8, 8) == rom_bytes(game, "CraneMascotPal", 8)
	assert game.peek("wBGPals2", DIGITS_PAL * 8, 8) == rom_bytes(game, "CraneDigitsPal", 8)
	assert game.peek("wOBPals1", CLAW_PAL * 8, 8) == rom_bytes(game, "CraneMascotPal", 8)
	assert game.peek("wOBPals2", CLAW_PAL * 8, 8) == rom_bytes(game, "CraneMascotPal", 8)
	oam = game.peek("wShadowOAM", 0, 40 * 4)
	claw = [oam[i + 3] & 7 for i in range(0, len(oam), 4) if oam[i] and oam[i + 2] < CLAW_TILES]
	assert claw and set(claw) == {CLAW_PAL}  # the claw, its cable and its trolley
	digit_tiles = DIGITS.with_suffix(".2bpp").read_bytes()
	used = {colour for tile in range(len(digit_tiles) // 16)
		for row in colour_rows(digit_tiles[tile * 16:tile * 16 + 16]) for colour in row}
	assert used == {0, 2, 3}  # the background, the unlit segments, the lit ones


def wheel_cells(tilemap):
	"""The wheel tile, and the cabinet's cells showing it (the strip's never turn)."""
	wheel = tilemap[WHEEL[1] * SCREEN_COLS + WHEEL[0]]
	return wheel, [i for i, tile in enumerate(tilemap[:CABINET_ROWS * SCREEN_COLS]) if tile == wheel]


def turned_tiles(tilemap):
	"""{tile: the tile it shows when turned}, both ways."""
	wheel, _ = wheel_cells(tilemap)
	return {wheel: TURNED, TURNED: wheel}


def test_every_wheel_is_drawn_alike():
	"""All the wheels start the same way round: the leftmost wheel is the wheel tile too, and every
	screen tile is below the turned drawing's."""
	tilemap = SCREEN.with_suffix(".tilemap").read_bytes()
	wheel, cells = wheel_cells(tilemap)
	assert LEFTMOST_WHEEL[1] * SCREEN_COLS + LEFTMOST_WHEEL[0] in cells
	assert max(tilemap) < SCREEN_TILES


def test_the_screen_tile_limit_matches_the_makefile():
	"""The Makefile cuts the screen into at most as many tiles as the game leaves room for."""
	makefile = (ROOT / "Makefile").read_text()
	asm = (ROOT / "engine" / "games" / "crane_game.asm").read_text()
	assert re.search(r"^crane_screen_tiles = (\d+)$", makefile, re.M).group(1) == str(SCREEN_TILES)
	assert re.search(r"^DEF CRANE_SCREEN_TILES\s+EQU (\d+)", asm, re.M).group(1) == str(SCREEN_TILES)
	assert len(SCREEN.with_suffix(".2bpp").read_bytes()) <= SCREEN_TILES * 16


def test_the_turned_wheel_picture_is_one_tile():
	png = WHEELS.with_suffix(".png").read_bytes()
	assert png[12:16] == b"IHDR"
	width, height = int.from_bytes(png[16:20], "big"), int.from_bytes(png[20:24], "big")
	assert (width, height) == (8, 8)


def test_the_turned_wheel_is_in_the_wheels_palette():
	"""rgbgfx picks the turned drawing's palette from the screen's: it must be the wheel cells', as
	only the tile changes when a wheel turns; and neither it nor the wheels are flipped."""
	tilemap = SCREEN.with_suffix(".tilemap").read_bytes()
	attrmap = SCREEN.with_suffix(".attrmap").read_bytes()
	(attr,) = WHEELS.with_suffix(".attrmap").read_bytes()
	_, cells = wheel_cells(tilemap)
	assert attr & 0x60 == 0, "the turned drawing is flipped"
	for i in cells:
		assert attrmap[i] & 0x60 == 0, "wheel cell %d, %d is flipped" % (i % 20, i // 20)
		assert attr & 7 == attrmap[i] & 7, "wheel cell %d, %d" % (i % 20, i // 20)


def test_the_turned_wheel_is_in_vram(game):
	play(game)
	tiles = WHEELS.with_suffix(".2bpp").read_bytes()
	assert len(tiles) == 16
	assert [game.pyboy.memory[0, 0x9000 + TURNED * 16 + i] for i in range(16)] == list(tiles)


def test_the_wheels_turn_every_4_pixels(game):
	"""Every 4 pixels the belt runs (8 frames), each wheel cell shows the other wheel tile, on screen
	(the BG map in VRAM), not just in wTilemap."""
	play(game)
	tilemap = SCREEN.with_suffix(".tilemap").read_bytes()
	_, cells = wheel_cells(tilemap)
	swapped = turned_tiles(tilemap)
	def shown():
		vram = [game.pyboy.memory[0, 0x9800 + (i // SCREEN_COLS) * 32 + i % SCREEN_COLS] for i in cells]
		if vram == [tilemap[i] for i in cells]:
			return "own"
		if vram == [swapped[tilemap[i]] for i in cells]:
			return "turned"
		return "between"
	seen = []
	for _ in range(WHEEL_PIXELS * BELT_FRAMES * 4):
		game.wait(1)
		seen.append(shown())
	runs = [x for x, y in zip(seen, seen[1:] + [None]) if x != y]
	assert "own" in seen and "turned" in seen and "between" not in seen
	assert 3 <= len(runs) - 1 <= 5  # about 4 turns in 64 frames
	lengths, count = [], 1
	for x, y in zip(seen, seen[1:]):
		if x == y:
			count += 1
		else:
			lengths.append(count)
			count = 1
	# the BG map goes out a third a frame, so a turn shows a frame or two early or late
	assert all(abs(length - WHEEL_PIXELS * BELT_FRAMES) <= 3 for length in lengths[1:]), lengths


def test_the_leftmost_wheel_turns(game):
	"""The leftmost wheel's cell shows its turned drawing on screen (the BG map in VRAM), and back."""
	play(game)
	tilemap = SCREEN.with_suffix(".tilemap").read_bytes()
	x, y = LEFTMOST_WHEEL
	own = tilemap[y * SCREEN_COLS + x]
	seen = set()
	for _ in range(WHEEL_PIXELS * BELT_FRAMES * 3):
		game.wait(1)
		seen.add(game.pyboy.memory[0, 0x9800 + y * 32 + x])
	assert seen == {own, TURNED}


def test_nothing_scrolls(game):
	"""Every tile but the wheels' stays the picture's, tiles and map, and the turned drawings stay
	theirs."""
	play(game)
	tilemap = SCREEN.with_suffix(".tilemap").read_bytes()
	tiles = SCREEN.with_suffix(".2bpp").read_bytes()
	wheels = WHEELS.with_suffix(".2bpp").read_bytes()
	_, cells = wheel_cells(tilemap)
	for _ in range(4):
		game.wait(WHEEL_PIXELS * BELT_FRAMES // 2 + 1)
		for tile in range(len(tiles) // 16):
			assert [game.pyboy.memory[0, 0x9000 + tile * 16 + i] for i in range(16)] == list(tiles[tile * 16:tile * 16 + 16]), tile
		assert [game.pyboy.memory[0, 0x9000 + TURNED * 16 + i] for i in range(16)] == list(wheels)
		shown = game.peek("wTilemap", 0, len(tilemap))
		drawn = strip(game)
		for i in range(len(tilemap)):
			if i not in cells and i not in drawn:
				assert shown[i] == tilemap[i], "cell %d, %d" % (i % 20, i // 20)


def test_a_credit_costs_twenty_coins(game):
	play(game)
	assert coins(game) == 100 - COST
	assert game.peek("wCraneDrops") == DROPS


# The mascot

def mascot_shown(game):
	"""The frame the mascot's window shows on screen (the BG map in VRAM), or None between frames."""
	for frame in range(MASCOT_FRAMES):
		window = mascot_window(frame)
		if all(bg_map(game, i) == tile for i, tile in window.items()):
			return frame
	return None


def frames_seen(game, frames):
	seen = set()
	for _ in range(frames):
		game.wait(1)
		seen.add(mascot_shown(game))
	return seen - {None}


def test_the_mascot_frames_differ():
	assert len(MASCOT.with_suffix(".tilemap").read_bytes()) == MASCOT_FRAMES * MASCOT_SIZE * MASCOT_SIZE
	windows = [tuple(mascot_window(frame).values()) for frame in range(MASCOT_FRAMES)]
	assert len(set(windows)) == MASCOT_FRAMES, "two frames are the same: the screen couldn't tell them apart"


def test_the_mascot_idles(game):
	"""Its window, in its palette from VRAM bank 1, shows the idle frames in turn."""
	play(game)
	assert game.peek("wCraneMascot") == IDLE
	frame = game.peek("wCraneMascotFrame")
	window = mascot_window(frame)
	assert all(game.peek("wTilemap", i) == tile for i, tile in window.items())
	assert all(game.peek("wAttrmap", i) == STRIP_ATTR for i in window)
	assert all(bg_map(game, i, 1) == STRIP_ATTR for i in window)
	assert frames_seen(game, 100) == {0, 1}


def test_a_miss_slumps_and_the_next_drop_idles(game):
	play(game)
	keep_away(game)
	drop_at(game, LEFT + 1)
	assert wait_for_ok(game) == said(MISSED_TEXT)
	assert game.peek("wCraneMascot") == SLUMP
	game.wait(10)
	assert game.peek("wCraneMascotFrame") == SLUMP_FRAME
	assert mascot_shown(game) == SLUMP_FRAME
	game.press("a")
	wait_for(game, lambda: state(game) == SWEEP, "the second drop")
	assert game.peek("wCraneMascot") == IDLE
	game.wait(10)
	assert mascot_shown(game) in (0, 1)


def test_a_plush_won_cheers(game):
	play(game)
	lead_and_drop(game, 80)
	wait_for_ok(game)
	assert game.peek("wCraneMascot") == CHEER
	assert {2, 3} <= frames_seen(game, 80)


def test_the_mascot_slumps_on_the_way_up_after_a_miss(game):
	play(game)
	keep_away(game)
	drop_at(game, LEFT + 1)
	wait_for(game, lambda: state(game) == RAISE, "the claw coming up")
	assert game.peek("wCraneMascot") == SLUMP
	game.wait(10)
	assert mascot_shown(game) == SLUMP_FRAME


def test_the_mascot_cheers_on_the_way_up_with_a_plush(game):
	play(game)
	lead_and_drop(game, 80)
	wait_for(game, lambda: state(game) == RAISE, "the claw coming up")
	assert game.peek("wCraneHeld")
	assert game.peek("wCraneMascot") == CHEER
	assert {2, 3} <= frames_seen(game, 40)
	assert state(game) == RAISE


def test_the_last_thing_on_the_belt_won_cheers_big(game):
	play(game)
	for slot in (1, BALL):
		game.poke("wCraneStock", 1, slot * SLOT_LENGTH + 2)  # won
	lead_and_drop(game, 80)
	wait_for_ok(game)
	assert game.peek("wCraneMascot") == BIG_CHEER
	assert {4, 5} <= frames_seen(game, 80)
	game.press("a", after=0)
	wait_for(game, lambda: message_bytes(game)[:5] == encode(" IT'S"), "the empty machine")
	assert bar(game) == BAR_OK
	assert message(game) == said(EMPTY_TEXT)


# The day's stock

def test_two_plushes_and_an_item_ball(game):
	open_machine(game)
	wait_for_question(game)
	check_stock(game)


def test_the_same_two_all_day(game):
	open_machine(game)
	wait_for_question(game)
	today = check_stock(game)
	for _ in range(3):
		reopen(game)
		assert check_stock(game) == today


def test_a_new_day_picks_two_more(game):
	open_machine(game)
	wait_for_question(game)
	today = check_stock(game)
	set_day(game, game.peek("wCurDay") + 1)
	reopen(game)
	assert check_stock(game) != today


def test_the_picks_are_ones_not_won(game):
	"""With all but three won, a day's two are two of those three."""
	left = {species_index()[name] for name in ("CHIKORITA", "TOTODILE", "MEW")}
	everything_else = set(range(1, NUM_SPECIES + 1)) - left
	set_won(game, everything_else)
	open_machine(game)
	wait_for_question(game)
	assert set(check_stock(game, everything_else)) < left


def test_a_won_plush_stays_gone_until_tomorrow(game):
	open_machine(game)
	wait_for_question(game)
	first, second = check_stock(game)
	set_won(game, {first})
	reopen(game)
	slots = stock(game)
	assert [slot["index"] for slot in slots[:STOCK]] == [first, second]
	assert slots[0]["won"] and not slots[1]["won"]
	set_day(game, game.peek("wCurDay") + 1)
	reopen(game)
	assert first not in check_stock(game, {first})


def test_the_item_ball_is_one_a_day(game):
	open_machine(game)
	wait_for_question(game)
	game.poke("wPlushesBallWon", 1)
	reopen(game)
	check_stock(game, ball_won=True)
	set_day(game, game.peek("wCurDay") + 1)
	reopen(game)
	check_stock(game, ball_won=False)


TODAY_BALL_WON = 0xff  # in wPlushesToday: the ball in that plush's place, won today


def plushes_left(game, *names):
	"""Every plush won but these."""
	index = species_index()
	keep = {index[name] for name in names}
	set_won(game, set(range(1, NUM_SPECIES + 1)) - keep)


def test_every_plush_won_fills_the_belt_with_balls(game):
	"""A plush's place with no plush left for it holds an item ball; every plush won, three balls."""
	set_won(game, range(1, NUM_SPECIES + 1))
	open_machine(game)
	wait_for_question(game)
	assert [slot["index"] for slot in stock(game)] == [BALL_INDEX] * SLOTS
	assert [slot["won"] for slot in stock(game)] == [0] * SLOTS
	assert [slot["x"] for slot in stock(game)] == [BELT_FIRST + slot * BELT_GAP for slot in range(SLOTS)]
	assert game.peek("wPlushesToday", 0, STOCK) == [0] * STOCK


def test_one_plush_left_and_two_balls(game):
	plushes_left(game, "CHIKORITA")
	open_machine(game)
	wait_for_question(game)
	assert [slot["index"] for slot in stock(game)] == [species_index()["CHIKORITA"], BALL_INDEX, BALL_INDEX]


def test_an_extra_ball_looks_like_the_ball(game):
	"""The ball's drawing in its slot's tiles, the ball's colors in its slot's palette, 2 pixels lower."""
	set_won(game, range(1, NUM_SPECIES + 1))
	play(game)
	ball = vram_tiles(game, 0, 0x8000 + slot_tiles(BALL)[0] * 16, 4)
	for slot in range(SLOTS):
		assert vram_tiles(game, 0, 0x8000 + slot_tiles(slot)[0] * 16, 4) == ball, slot
		assert game.peek("wOBPals2", slot * 8, 8) == rom_bytes(game, "CraneBallPal", 8), slot
	for slot, x in enumerate((48, 88, 128)):
		place(game, slot, x)
	game.wait(4)
	sprites = oam_entries(game)
	tops = {slot: min(y for y, x, tile in sprites if tile in slot_tiles(slot)) for slot in range(SLOTS)}
	assert tops == {slot: 74 for slot in range(SLOTS)}


def test_an_extra_ball_gives_a_vitamin_once_a_day(game):
	"""Won, it gives a vitamin and its place in today's picks says so: gone for the rest of the day
	(the daily ball isn't touched), back the next day."""
	set_won(game, range(1, NUM_SPECIES + 1))
	play(game)
	lead_and_drop(game, 80, 0)
	shown = wait_for_ok(game)
	assert shown in [said("GOT %s. (A) OK" % name) for name in VITAMINS], shown
	assert game.peek("wPlushesToday", 0, STOCK) == [TODAY_BALL_WON, 0]
	assert game.peek("wPlushesBallWon") == 0
	reopen(game)  # the same day
	assert [slot["index"] for slot in stock(game)] == [BALL_INDEX] * SLOTS
	assert [slot["won"] for slot in stock(game)] == [1, 0, 0]
	set_day(game, game.peek("wCurDay") + 1)
	reopen(game)
	assert [slot["won"] for slot in stock(game)] == [0] * SLOTS
	assert game.peek("wPlushesToday", 0, STOCK) == [0] * STOCK


def test_the_second_extra_ball_won_stays_won(game):
	"""With the first plush place's ball not won, the same day's reopening mustn't pick again and lose
	the second's."""
	set_won(game, range(1, NUM_SPECIES + 1))
	open_machine(game)
	wait_for_question(game)
	game.poke("wPlushesToday", TODAY_BALL_WON, 1)
	reopen(game)
	assert [slot["won"] for slot in stock(game)] == [0, 1, 0]
	assert game.peek("wPlushesToday", 0, STOCK) == [0, TODAY_BALL_WON]


def test_with_no_room_an_extra_ball_stays(game):
	set_won(game, range(1, NUM_SPECIES + 1))
	play(game)
	fill_items_pocket(game)
	lead_and_drop(game, 80, 1)
	shown = wait_for_ok(game)
	assert shown in [said("NO ROOM FOR %s. IT STAYS. (A) OK" % name) for name in VITAMINS], shown
	assert game.peek("wPlushesToday", 0, STOCK) == [0, 0]
	assert not stock(game)[1]["won"]


def test_the_empty_machine(game):
	"""Every plush won and every ball won today."""
	set_won(game, range(1, NUM_SPECIES + 1))
	game.poke("wPlushesDay", game.peek("wCurDay"))
	game.poke("wPlushesBallWon", 1)
	for slot in range(STOCK):
		game.poke("wPlushesToday", TODAY_BALL_WON, slot)
	open_machine(game)
	assert wait_for_ok(game) == said(EMPTY_TEXT)
	assert coins(game) == 100
	game.press("a", after=0)
	wait_for(game, lambda: state(game) & JUMPTABLE_EXIT, "the quit", 60)
	assert coins(game) == 100


def test_every_plush_is_as_easy_to_grab(game):
	"""The claw takes the nearest plush within 7 pixels of center and no farther, rare or common:
	no catch-rate grip, no roll."""
	open_machine(game)
	wait_for_question(game)
	index = species_index()
	for name in ("RATTATA", "EEVEE", "SNORLAX", "MEWTWO"):
		game.poke("wCraneStock", index[name] & 0xff, 0)
		game.poke("wCraneStock", index[name] >> 8, 1)
		for offset in range(-GRAB_REACH - 1, GRAB_REACH + 2):
			game.poke("wCraneHeld", 0)
			game.poke("wCraneX", 80)
			place(game, 0, 80 + offset)
			place(game, 1, 20)  # out of reach
			place(game, BALL, 20)
			call(game, "Crane_Take")
			held = abs(offset) <= GRAB_REACH
			assert game.peek("wCraneHeld") == (1 if held else 0), (name, offset)


# The belt

def test_the_belt_carries_the_plushes_round(game):
	"""A pixel right every two frames; past the right end, back in at the left."""
	play(game)
	place(game, 0, BELT_END - 3)
	seen = []
	for _ in range(12):
		seen.append(stock(game)[0]["x"])
		game.wait(1)
	steps = [b for a, b in zip(seen, seen[1:]) if a != b]
	assert steps[:4] == [BELT_END - 2, BELT_END - 1, BELT_START, BELT_START + 1]
	assert len(steps) in (5, 6)  # 11 frames at a pixel every 2


def oam_entries(game):
	raw = game.peek("wShadowOAM", 0, 40 * 4)
	return [(raw[i] - 16, raw[i + 1] - 8, raw[i + 2]) for i in range(0, len(raw), 4) if raw[i]]


def slot_tiles(slot):
	return range(0x10 + slot * 8, 0x10 + slot * 8 + 4)


def test_the_item_ball_sits_lower_than_the_plushes(game):
	"""A ball's icon has empty rows over it that a plush's hasn't: on the belt it's 2 pixels lower."""
	play(game)
	for slot, x in enumerate((48, 88, 128)):
		place(game, slot, x)
	game.wait(4)
	sprites = oam_entries(game)
	tops = {}
	for slot in range(SLOTS):
		ys = [y for y, x, tile in sprites if tile in slot_tiles(slot)]
		assert ys, "slot %d isn't drawn" % slot
		tops[slot] = min(ys)
	assert tops == {0: 72, 1: 72, BALL: 74}


# Playing

def park(game):
	"""Everything at the belt's start: only just in reach by the time a claw lets go comes down."""
	for slot in range(SLOTS):
		place(game, slot, BELT_START)


def lead_and_drop(game, claw_x, slot=0):
	"""Drop at claw_x with plush `slot` placed to arrive under the claw as it touches down, and the
	other far out of reach."""
	wait_for(game, lambda: state(game) == SWEEP and game.peek("wCraneX") == claw_x, "the claw at %d" % claw_x)
	park(game)
	place(game, slot, claw_x - LOWER_FRAMES // BELT_FRAMES)
	game.press("a", hold=2, after=0)


def set_slot_species(game, slot, name):
	index = species_index()[name]
	game.poke("wCraneStock", index & 0xff, slot * SLOT_LENGTH)
	game.poke("wCraneStock", index >> 8, slot * SLOT_LENGTH + 1)
	return index


def test_a_drop_ahead_of_a_plush_wins_it(game):
	play(game)
	target = set_slot_species(game, 0, "CHIKORITA")
	lead_and_drop(game, 80)
	assert wait_for_ok(game) == said("CHIKORITA PLUSH SENT HOME! (A) OK")
	assert won(game) == {target}
	assert stock(game)[0]["won"]


SMALL_FONT_CHARS = "ABCDEFGHIJKLMNOPQRSTUVWXYZ0123456789 ?'.-!"


@pytest.mark.parametrize("name", ["NIDORAN_F", "NIDORAN_M"])
def test_characters_the_small_font_lacks_become_spaces(game, name):
	"""NIDORAN's sign isn't in the small font: the message has a space there."""
	assert name not in EXCLUDED
	play(game)
	target = set_slot_species(game, 0, name)
	lead_and_drop(game, 80)
	assert wait_for_ok(game) == said("NIDORAN  PLUSH SENT HOME! (A) OK")
	allowed = set(encode(SMALL_FONT_CHARS))
	assert set(message_bytes(game)) <= allowed, message_bytes(game)
	assert won(game) == {target}


def plush_sprites(game, slot=0):
	"""The OAM entries drawing slot `slot`'s icon, as they are in OAM: (y, x, tile, attributes)."""
	oam = game.peek("wShadowOAM", 0, 40 * 4)
	return [tuple(oam[i:i + 4]) for i in range(0, len(oam), 4) if oam[i + 2] in slot_tiles(slot) and oam[i]]


def test_a_won_plush_stays_hidden_in_the_chute(game):
	"""Down the tube, bouncing and in the bin, the plush is drawn behind the background every frame,
	never in front of the chute's black."""
	play(game)
	lead_and_drop(game, 80)
	wait_for(game, lambda: state(game) == FALL, "the fall", 900)
	while state(game) in (FALL, BOUNCE):
		shown = [entry for entry in plush_sprites(game) if not entry[3] & 0x80]
		assert not shown, "drawn in front of the chute: %s" % shown
		game.wait(1)
	assert state(game) == WIN
	shown = [entry for entry in plush_sprites(game) if not entry[3] & 0x80]
	assert not shown, "drawn in front of the chute: %s" % shown


def test_a_plush_falls_down_the_middle_of_the_chute(game):
	"""Carried, a plush hangs under the claw; let go over the chute, it falls 4 pixels right of it, in
	the middle of the tube."""
	play(game)
	lead_and_drop(game, 80)
	def offset():
		sprites = oam_entries(game)
		claw = min(x for y, x, tile in sprites if tile < 0x08)
		plush = min(x for y, x, tile in sprites if tile in slot_tiles(0))
		return claw, plush - claw
	wait_for(game, lambda: state(game) == CARRY, "the carry", 900)
	game.wait(2)
	assert state(game) == CARRY
	assert offset()[1] == 0
	wait_for(game, lambda: state(game) == FALL, "the fall", 900)
	game.wait(1)
	assert state(game) == FALL
	assert offset() == (8, 4)


OAM_PRIO = 0x80


def in_bin(slot):
	"""The OAM entries for slot `slot`'s icon sitting in the bin, behind the background."""
	y, x = BIN_REST + 16, BIN_LEFT + 8
	first = slot_tiles(slot)[0]
	return sorted([(y, x, first, OAM_PRIO | slot), (y, x + 8, first + 1, OAM_PRIO | slot),
		(y + 8, x, first + 2, OAM_PRIO | slot), (y + 8, x + 8, first + 3, OAM_PRIO | slot)])


def bin_sprites(game):
	"""The OAM entries at the bin's resting spot."""
	oam = game.peek("wShadowOAM", 0, 40 * 4)
	spot = {(BIN_REST + 16, BIN_LEFT + 8), (BIN_REST + 16, BIN_LEFT + 16), (BIN_REST + 24, BIN_LEFT + 8),
		(BIN_REST + 24, BIN_LEFT + 16)}
	return sorted(tuple(oam[i:i + 4]) for i in range(0, len(oam), 4) if (oam[i], oam[i + 1]) in spot)


def test_a_won_plush_falls_into_the_bin_and_bounces(game):
	"""Let go over the chute, it falls 2 pixels a frame to its rest in the bin (y 110), bounces 1, 2,
	3, 3, 2, 1 and 0 pixels over it, 2 frames each, and settles there: its left edge at x 12 all the
	way, behind the background."""
	play(game)
	lead_and_drop(game, 80)
	wait_for(game, lambda: state(game) == FALL, "the fall", 900)
	seen = []
	while state(game) in (FALL, BOUNCE):
		sprites = plush_sprites(game)
		assert sprites, "the plush isn't drawn"
		seen.append((min(entry[0] for entry in sprites) - 16, min(entry[1] for entry in sprites) - 8))
		game.wait(1)
	assert state(game) == WIN
	assert all(x == BIN_LEFT for _, x in seen), seen
	ys = [y for y, _ in seen]
	landed = ys.index(BIN_REST)
	fall, bounce = ys[:landed + 1], ys[landed + 1:]
	assert len(fall) > 1 and all(b - a == 2 for a, b in zip(fall, fall[1:-1])), fall
	assert 0 < fall[-1] - fall[-2] <= 2, fall
	want = [BIN_REST - height for height in BOUNCE_HEIGHTS for _ in range(BOUNCE_STEP)]
	assert bounce == want, ys
	assert want == [109, 109, 108, 108, 107, 107, 107, 107, 108, 108, 109, 109, 110, 110]
	assert bin_sprites(game) == in_bin(0)


def test_the_prize_stays_in_the_bin_until_the_next_drop(game):
	"""Won, the plush sits in the bin (from wCraneBin) while its message shows; the next drop, the
	credit's second here, empties the bin. It once stayed through that drop until the next credit."""
	play(game)
	lead_and_drop(game, 80)
	wait_for_ok(game)
	assert game.peek("wCraneBin") == 1
	assert bin_sprites(game) == in_bin(0)
	game.press("a")
	wait_for(game, lambda: state(game) == SWEEP, "the second drop")
	assert game.peek("wCraneDrops") == 1
	game.wait(2)
	assert game.peek("wCraneBin") == 0
	assert bin_sprites(game) == []
	assert plush_sprites(game) == []  # won: not on the belt either


def test_the_last_drops_prize_stays_until_the_next_credit(game):
	"""Won on a credit's last drop, the plush stays in the bin back at the question, and goes when the
	next credit's first drop starts."""
	play(game)
	keep_away(game)
	drop_at(game, LEFT + 1)
	assert wait_for_ok(game) == said(MISSED_TEXT)
	game.press("a")
	wait_for(game, lambda: state(game) == SWEEP, "the second drop")
	lead_and_drop(game, 80)
	wait_for_ok(game)
	game.press("a")
	wait_for_question(game)
	game.wait(4)
	assert game.peek("wCraneBin") == 1
	assert bin_sprites(game) == in_bin(0)
	game.press("a")
	wait_for(game, lambda: state(game) == SWEEP, "the next credit's sweep")
	game.wait(2)
	assert game.peek("wCraneBin") == 0
	assert bin_sprites(game) == []


def test_a_miss_leaves_the_bin_empty(game):
	play(game)
	keep_away(game)
	drop_at(game, LEFT + 1)
	assert wait_for_ok(game) == said(MISSED_TEXT)
	assert game.peek("wCraneBin") == 0
	assert bin_sprites(game) == []


def test_the_item_ball_gives_a_vitamin(game):
	play(game)
	lead_and_drop(game, 80, BALL)
	shown = wait_for_ok(game)
	assert shown in [said("GOT %s. (A) OK" % name) for name in VITAMINS], shown
	assert game.peek("wCraneMascot") == CHEER  # the plushes are still on the belt
	assert game.peek("wPlushesBallWon") == 1 and stock(game)[BALL]["won"]
	assert won(game) == set()


def test_with_no_room_the_ball_stays_in_the_machine(game):
	"""A full Items pocket: nothing given, "NO ROOM FOR <vitamin>. IT STAYS."; the ball goes back on the
	belt from behind the chute's wall, not won today, the bin left empty, the mascot back to idle. The
	drop still counts."""
	play(game)
	fill_items_pocket(game)
	pocket = game.peek("wItems", 0, 50 * 3 + 1)
	lead_and_drop(game, 80, BALL)
	shown = wait_for_ok(game)
	assert shown in [said("NO ROOM FOR %s. IT STAYS. (A) OK" % name) for name in VITAMINS], shown
	assert game.peek("wItems", 0, 50 * 3 + 1) == pocket and game.peek("wNumItems") == 50
	assert game.peek("wPlushesBallWon") == 0
	ball = stock(game)[BALL]
	assert not ball["won"] and BELT_START <= ball["x"] < BELT_START + 4, ball
	assert game.peek("wCraneBin") == 0 and game.peek("wCraneHeld") == 0
	assert game.peek("wCraneMascot") == IDLE
	game.wait(4)
	assert bin_sprites(game) == []
	game.press("a")
	wait_for(game, lambda: state(game) == SWEEP, "the second drop")
	assert game.peek("wCraneDrops") == 1


def test_a_drop_onto_a_plush_misses_as_the_belt_takes_it_on(game):
	"""Where it is when A is pressed doesn't count: the belt moves it on as the claw comes down."""
	play(game)
	wait_for(game, lambda: state(game) == SWEEP and game.peek("wCraneX") == 80, "the claw at 80")
	park(game)
	place(game, 0, 80)
	game.press("a", hold=2, after=0)
	wait_for(game, lambda: state(game) == MISS, "the miss")
	assert won(game) == set()


def test_a_plush_out_of_reach_isnt_taken(game):
	"""Coming out from behind the chute's wall, it can't be taken yet."""
	play(game)
	claw_x = REACH_LEFT - 4 # it would be over the plush, but the plush isn't all out yet
	wait_for(game, lambda: state(game) == SWEEP and game.peek("wCraneX") == claw_x, "the claw at %d" % claw_x)
	park(game)
	place(game, 0, claw_x - LOWER_FRAMES // BELT_FRAMES)
	game.press("a", hold=2, after=0)
	wait_for(game, lambda: state(game) == MISS, "the miss")
	assert won(game) == set()


def test_a_drop_over_nothing_misses(game):
	play(game)
	wait_for(game, lambda: state(game) == SWEEP, "the sweep")
	for slot in range(SLOTS):
		place(game, slot, BELT_END - 1 - slot) # far from the claw
	drop_at(game, LEFT + 1)
	wait_for(game, lambda: state(game) == MISS, "the miss")
	assert wait_for_ok(game) == said(MISSED_TEXT)
	assert button_cells(game) == (5, None)  # after MISSED. and a space to a whole tile
	row = game.peek("wTilemap", cell(0, TEXT_Y), TEXT_TILES_WIDE)
	assert row == [BUTTON_A if x == 5 else TEXT_TILES + x for x in range(TEXT_TILES_WIDE)]
	assert won(game) == set()


def keep_away(game):
	for slot in range(SLOTS):
		place(game, slot, BELT_END - 1 - slot)


def test_two_drops_a_credit_then_ask_again(game):
	play(game)
	keep_away(game)
	drop_at(game, LEFT + 1)
	assert wait_for_ok(game) == said(MISSED_TEXT)
	game.press("a")
	wait_for(game, lambda: state(game) == SWEEP, "the second drop")
	assert game.peek("wCraneDrops") == 1 and coins(game) == 100 - COST
	keep_away(game)
	drop_at(game, LEFT + 1)
	assert wait_for_ok(game) == said(MISSED_TEXT)
	game.press("a")
	wait_for_question(game)
	assert coins(game) == 100 - COST


def test_the_claw_sweeps_back_and_forth(game):
	"""In from over the chute, then between the sweep's ends, never back over the chute."""
	play(game)
	wait_for(game, lambda: game.peek("wCraneX") == LEFT, "the claw at the sweep's left end")
	seen = set()
	for _ in range(2 * (RIGHT - LEFT) + 10):
		seen.add(game.peek("wCraneX"))
		game.wait(1)
	assert min(seen) == LEFT and max(seen) == RIGHT


def claw_path(game, frames):
	"""The claw's x each frame."""
	path = []
	for _ in range(frames):
		path.append(game.peek("wCraneX"))
		game.wait(1)
	return path


def test_the_claw_waits_over_the_chute_and_starts_there(game):
	"""At the question it's open over the chute, and a drop starts from there without a jump."""
	open_machine(game)
	wait_for_question(game)
	assert game.peek("wCraneX") == CHUTE_X and not game.peek("wCraneClosed")
	game.press("a", after=0)
	path = claw_path(game, LEFT - CHUTE_X + 20)
	assert path[0] == CHUTE_X
	assert all(abs(b - a) <= 1 for a, b in zip(path, path[1:])), path
	assert path[-1] > LEFT


def test_a_does_nothing_until_the_claw_is_on_the_sweep(game):
	open_machine(game)
	wait_for_question(game)
	game.press("a", after=0)
	wait_for(game, lambda: state(game) == SWEEP, "the sweep")
	assert game.peek("wCraneX") < LEFT - 2
	game.press("a", hold=2, after=0)
	assert state(game) == SWEEP
	wait_for(game, lambda: game.peek("wCraneX") == LEFT + 4, "the claw on the sweep")
	assert state(game) == SWEEP


def test_a_miss_brings_the_claw_back_over_the_chute_open(game):
	play(game)
	keep_away(game)
	drop_at(game, 100)
	wait_for(game, lambda: state(game) == MISS or bar(game) == BAR_OK, "the miss")
	assert game.peek("wCraneX") == CHUTE_X and game.peek("wCraneY") == TOP
	assert not game.peek("wCraneClosed")
	assert wait_for_ok(game) == said(MISSED_TEXT)
	game.press("a", after=0)
	path = []
	wait_for(game, lambda: path.append(game.peek("wCraneX")) or state(game) == SWEEP, "the second drop")
	assert set(path) == {CHUTE_X}  # it stays put until the drop starts


# The record

def test_saved_and_loaded(game):
	set_won(game, {5, 100, 251})
	game.poke("wPlushesToday", 7, 0)
	game.poke("wPlushesToday", 9, 1)
	game.poke("wPlushesBallWon", 1)
	game.poke("wPlushesLeft", 100)
	game.poke("wPlushesRight", 5)
	save_game(game)
	set_won(game, set())
	game.poke("wPlushesToday", 0, 0)
	game.poke("wPlushesBallWon", 0)
	game.poke("wPlushesLeft", 0)
	game.poke("wPlushesRight", 0)
	call(game, "LoadPlushes")
	assert won(game) == {5, 100, 251}
	assert game.peek("wPlushesToday", 0, 2) == [7, 9] and game.peek("wPlushesBallWon") == 1
	assert (game.peek("wPlushesLeft"), game.peek("wPlushesRight")) == (100, 5)


def test_the_backup_saves_and_loads(game):
	set_won(game, {42})
	call(game, "SaveBackupPlushes")
	call(game, "ClearPlushes")
	assert won(game) == set()
	call(game, "LoadBackupPlushes")
	assert won(game) == {42}


def test_a_save_without_the_record_loads_none_won(game):
	set_won(game, {42})
	call(game, "SavePlushes")
	bank, address = game.pyboy.symbol_lookup("sPlushesMagic")
	game.pyboy.memory[bank, address] ^= 0xff
	call(game, "LoadPlushes")
	assert won(game) == set()


def test_bad_checksum_loads_none_won(game):
	set_won(game, {42})
	call(game, "SavePlushes")
	bank, address = game.pyboy.symbol_lookup("sPlushes")
	game.pyboy.memory[bank, address] ^= 0x01
	call(game, "LoadPlushes")
	assert won(game) == set()


# The bedroom

def deco(name):
	return data.global_constants().values[name]


def ornaments(game):
	count = game.peek("wNumOwnedDecoCategories")
	return game.peek("wOwnedDecoCategories", 0, count) if count else []


TROPHIES = ("EVENT_DECO_GOLD_TROPHY", "EVENT_DECO_SILVER_TROPHY")


def doll_flags():
	return [name for name in data.global_constants().values
		if name.startswith("EVENT_DECO_") and "DOLL" in name] + list(TROPHIES)


def own_no_dolls(game):
	for name in doll_flags():
		game.set_event_flag(name, False)


def test_the_ornament_list_has_a_plush_row_once_one_is_won(game):
	own_no_dolls(game)
	set_won(game, set())
	call(game, "FindOwnedOrnaments")
	assert ornaments(game) == []
	set_won(game, {152})
	call(game, "FindOwnedOrnaments")
	assert ornaments(game) == [deco("DECO_PLUSHES"), deco("DOLLS"), 0]


def test_the_plush_row_comes_after_the_dolls(game):
	own_no_dolls(game)
	game.set_event_flag("EVENT_DECO_PIKACHU_DOLL")
	set_won(game, {152})
	call(game, "FindOwnedOrnaments")
	assert ornaments(game) == [deco("DECO_PIKACHU_DOLL"), deco("DECO_PLUSHES"), deco("DOLLS"), 0]


def test_every_ornament_fits_its_list(game):
	"""Every doll, both trophies and the CRANE GAME PLUSH row: 26 bytes, in a list that holds 32."""
	for name in doll_flags():
		game.set_event_flag(name)
	set_won(game, {152})
	call(game, "FindOwnedOrnaments")
	listed = ornaments(game)
	assert len(listed) == 26 and listed[-3:] == [deco("DECO_PLUSHES"), deco("DOLLS"), 0]
	end = game.pyboy.symbol_lookup("wOwnedDecoCategoriesEnd")[1]
	assert end - game.pyboy.symbol_lookup("wOwnedDecoCategories")[1] >= len(listed)


def test_the_plush_list_is_every_plush_won_in_order(game):
	set_won(game, {251, 5, 100, 1})
	call(game, "BuildPlushDecoList")
	assert game.peek("wPlushDecoList", 0, 6) == [4, 1, 5, 100, 251, 0xff]
	set_won(game, range(1, NUM_SPECIES + 1))
	call(game, "BuildPlushDecoList")
	listed = game.peek("wPlushDecoList", 0, NUM_SPECIES + 2)
	assert listed == [NUM_SPECIES] + list(range(1, NUM_SPECIES + 1)) + [0xff]


def use_bedroom_pc(game):
	game.warp("PLAYERS_HOUSE_2F", 2, 2)
	game.press("up", after=10)
	game.press("a")
	game.wait_for_text("turned on")
	for _ in range(10):
		if "DECORATION" in game.screen_text():
			break
		game.press("a", after=60)
	game.wait_for_text("DECORATION")
	game.choose("DECORATION")
	game.wait_for_text("ORNAMENT")
	game.choose("ORNAMENT")
	game.wait_for_text("CRANE GAME PLUSH")


def set_up_plush(game, name, side):
	game.choose("CRANE GAME PLUSH")
	game.wait_for_text(name)
	game.choose(name)
	game.wait_for_text("RIGHT SIDE")
	game.choose(side)


def test_a_plush_set_up_from_the_pc(game):
	chikorita, totodile = species_index()["CHIKORITA"], species_index()["TOTODILE"]
	set_won(game, {chikorita, totodile})
	use_bedroom_pc(game)
	set_up_plush(game, "CHIKORITA", "LEFT SIDE")
	game.wait_for_text("CHIKORITA PLUSH.")
	assert "Set up the" in game.screen_text()
	game.press("a", after=60)
	game.wait_for_text("ORNAMENT")
	assert game.peek("wDecoLeftOrnament") == deco("DECO_LEFT_PLUSH")
	assert game.peek("wPlushesLeft") == chikorita
	game.choose("ORNAMENT")
	set_up_plush(game, "TOTODILE", "LEFT SIDE")
	game.wait_for_text("Put away the")
	game.wait_for_text("CHIKORITA PLUSH")
	for _ in range(10):
		if "and set up the" in game.screen_text():
			break
		game.press("a", after=60)
	game.wait_for_text("TOTODILE PLUSH.")
	game.press("a", after=60)
	game.wait_for_text("ORNAMENT")
	assert game.peek("wDecoLeftOrnament") == deco("DECO_LEFT_PLUSH")
	assert game.peek("wPlushesLeft") == totodile


def test_the_plush_in_the_bedroom(game):
	chikorita = species_index()["CHIKORITA"]
	set_won(game, {chikorita})
	game.poke("wDecoLeftOrnament", deco("DECO_LEFT_PLUSH"))
	game.poke("wPlushesLeft", chikorita)
	game.poke("wDecoRightOrnament", 0)
	game.warp("PLAYERS_HOUSE_2F", 4, 5)
	assert game.object_shown("PlayersHouse2F", "PLAYERSHOUSE2F_DOLL_1")
	assert not game.object_shown("PlayersHouse2F", "PLAYERSHOUSE2F_DOLL_2")
	assert game.peek("wVariableSprites", deco("SPRITE_DOLL_1") - deco("SPRITE_VARS")) == deco("SPRITE_PLUSH_1")
	game.press("up", after=10)
	game.press("a")
	game.wait_for_text("CHIKORITA PLUSH.")
	assert "adorable" in game.screen_text()


def test_a_plush_moves_to_the_other_side(game):
	chikorita = species_index()["CHIKORITA"]
	set_won(game, {chikorita})
	game.poke("wDecoLeftOrnament", deco("DECO_LEFT_PLUSH"))
	game.poke("wPlushesLeft", chikorita)
	game.poke("wDecoRightOrnament", 0)
	use_bedroom_pc(game)
	set_up_plush(game, "CHIKORITA", "RIGHT SIDE")
	game.wait_for_text("CHIKORITA PLUSH.")
	game.press("a", after=60)
	game.wait_for_text("ORNAMENT")
	assert game.peek("wDecoRightOrnament") == deco("DECO_RIGHT_PLUSH")
	assert game.peek("wPlushesRight") == chikorita
	assert game.peek("wDecoLeftOrnament") == 0


def test_the_same_plush_on_the_same_side_is_already_set_up(game):
	chikorita = species_index()["CHIKORITA"]
	set_won(game, {chikorita})
	game.poke("wDecoLeftOrnament", deco("DECO_LEFT_PLUSH"))
	game.poke("wPlushesLeft", chikorita)
	use_bedroom_pc(game)
	set_up_plush(game, "CHIKORITA", "LEFT SIDE")
	game.wait_for_text("already set")


def test_a_plush_put_away(game):
	chikorita = species_index()["CHIKORITA"]
	set_won(game, {chikorita})
	game.poke("wDecoLeftOrnament", deco("DECO_LEFT_PLUSH"))
	game.poke("wPlushesLeft", chikorita)
	use_bedroom_pc(game)
	game.choose("PUT IT AWAY")
	game.wait_for_text("LEFT SIDE")
	game.choose("LEFT SIDE")
	game.wait_for_text("CHIKORITA PLUSH.")
	assert "Put away the" in game.screen_text()
	game.press("a", after=60)
	game.wait_for_text("ORNAMENT")
	assert game.peek("wDecoLeftOrnament") == 0


def test_a_lost_plush_shows_nothing(game):
	"""A plush set up whose record didn't load: the spot is empty, not species 0."""
	game.poke("wDecoLeftOrnament", deco("DECO_LEFT_PLUSH"))
	game.poke("wPlushesLeft", 0)
	game.warp("PLAYERS_HOUSE_2F", 4, 5)
	assert not game.object_shown("PlayersHouse2F", "PLAYERSHOUSE2F_DOLL_1")


PREVIEW_Y, PREVIEW_X = 2 * 8 + 16, 16 * 8 + 8


def open_plush_list(game):
	use_bedroom_pc(game)
	game.choose("CRANE GAME PLUSH")
	game.wait_for_text("CANCEL")
	game.wait(30)


def preview_oam(game):
	raw = game.peek("wShadowOAM", 0, 16)
	return [tuple(raw[i:i + 4]) for i in range(0, 16, 4)]


def move_cursor_to(game, name):
	for _ in range(10):
		if any(CURSOR + name in line for line in game.screen_lines()):
			game.wait(10)
			return
		game.press("down", hold=6, after=30)
	raise AssertionError("the cursor never reached " + name)


def test_the_plush_list_shows_names_and_a_preview(game):
	"""Names alone (the list is the plushes); the one under the cursor as its icon in the box beside."""
	chikorita, totodile = species_index()["CHIKORITA"], species_index()["TOTODILE"]
	set_won(game, {chikorita, totodile})
	open_plush_list(game)
	lines = game.screen_lines()
	assert any("CHIKORITA" in line for line in lines) and not any("CHIKORITA PLUSH" in line for line in lines)
	assert preview_oam(game) == [(PREVIEW_Y, PREVIEW_X, 0, 0), (PREVIEW_Y, PREVIEW_X + 8, 1, 0),
		(PREVIEW_Y + 8, PREVIEW_X, 2, 0), (PREVIEW_Y + 8, PREVIEW_X + 8, 3, 0)]
	first = game.peek("wCurIcon")
	move_cursor_to(game, "TOTODILE")
	assert game.peek("wCurIcon") != first  # the preview followed the cursor
	move_cursor_to(game, "CANCEL")  # nothing
	assert all(entry[0] == 0 for entry in preview_oam(game))


def preview_picture(game):
	"""The preview as drawn: sprites draw right in PyBoy, and the box under them doesn't change."""
	game.pyboy.tick(1, True)
	top, left = PREVIEW_Y - 16, PREVIEW_X - 8
	return game.pyboy.screen.image.convert("RGB").crop((left, top, left + 16, top + 16)).tobytes()


def test_the_preview_swaps_plushes_in_one_frame(game):
	"""Scrolling, every frame shows the plush before or the plush after, each in its own colors:
	the new one used to show in the old one's colors for a couple of frames."""
	index = species_index()
	set_won(game, {index["CHIKORITA"], index["CYNDAQUIL"], index["TOTODILE"]})
	open_plush_list(game)
	before = preview_picture(game)
	for _ in range(2):
		game.pyboy.button("down", 6)
		frames = [preview_picture(game) for _ in range(40)]
		after = frames[-1]
		assert after != before, "the preview didn't change"
		mixed = [i for i, frame in enumerate(frames) if frame not in (before, after)]
		assert not mixed, "frames %s show neither plush whole" % mixed
		before = after


def test_leaving_the_plush_list_puts_the_sprites_back(game):
	"""The map's sprites are left alone while the list is up, and the room reloads after."""
	set_won(game, {species_index()["CHIKORITA"]})
	flag = 1 << data.global_constants().values["SPRITE_UPDATES_DISABLED_F"]
	before = game.peek("wStateFlags") & flag
	open_plush_list(game)
	assert game.peek("wStateFlags") & flag == 0
	game.press("b", hold=6, after=60) # the list reads the buttons every few frames: 3 can be missed
	game.wait_for_text("ORNAMENT")
	assert game.peek("wStateFlags") & flag == before
	assert game.peek("wChangedDecorations")


# The restock man and the twin

def set_weekday(game, weekday):
	day = game.peek("wCurDay")
	set_day(game, day - day % 7 + weekday)


def restock_shown(game, map_name="GoldenrodPokecenter1F"):
	return game.object_shown(map_name, map_name.upper() + "_CRANE_RESTOCK_MAN")


# The opening words of the owner's lines: what the tests wait for
RESTOCK_HELLO = "Hey kid"
RESTOCK_ASK = "Could you help me"
RESTOCK_ORDERED = "Good choice"
RESTOCK_COMING = "come back tomorrow"  # "Don't" has a one-tile 't
RESTOCK_NONE = "completed the"
TWIN_HELLO = "I have to borrow"


def through_restock_hello(game):
	"""From talking to him: his first line (the greeting, or the reminder or none-left line when he
	has none to offer), then A until his list is up or the talk is over. Returns the text seen."""
	firsts = (RESTOCK_HELLO, RESTOCK_COMING, RESTOCK_NONE)
	wait_for(game, lambda: any(first in game.screen_text() for first in firsts), "his first line", 300)
	seen = []
	for _ in range(60):
		seen.append(game.screen_text())
		if any("CANCEL" in line for line in game.screen_lines()) or not game.peek("wScriptRunning"):
			return "\n".join(seen)
		game.press("a", after=15)
	raise AssertionError("neither his list nor the talk's end came")


def finish_talk(game):
	"""A through the rest of his lines until the talk is over."""
	for _ in range(30):
		if not game.peek("wScriptRunning"):
			return
		game.press("a", after=15)
	raise AssertionError("the talk never ended")


def talk_to_restock_man(game):
	game.warp("GOLDENROD_POKECENTER_1F", RESTOCK_SPOT[0], RESTOCK_SPOT[1] + 1)
	game.press("up", after=10)
	game.press("a")
	return through_restock_hello(game)


def offers(game):
	return list(game.peek("wPlushesOffers", 0, OFFERS))


MOVED_FOR_HIM = {"EcruteakPokecenter1F": "SPRITE_GYM_GUIDE", "OlivinePokecenter1F": "SPRITE_TEACHER",
	"VioletPokecenter1F": "SPRITE_YOUNGSTER"}
MOVED_TO = (5, 3)


def object_spots(text):
	return [(int(x), int(y)) for x, y in re.findall(r"object_event +(\d+), +(\d+),", text)]


def test_the_restock_man_stands_right_of_the_machine_facing_it():
	"""In all 21 centers: a POKEFAN_M at (8, 1) facing left, alone on his spot; his script waits for
	nothing after the list, as his lines wait themselves."""
	for name, _ in CENTERS:
		text = data.read("maps/%s.asm" % name)
		events = re.findall(r"object_event +(\d+), +(\d+), (\w+), (\w+),.*?(\w+CraneRestockManScript)", text)
		assert events == [(str(RESTOCK_SPOT[0]), str(RESTOCK_SPOT[1]), "SPRITE_POKEFAN_M",
			"SPRITEMOVEDATA_STANDING_LEFT", name + "CraneRestockManScript")], name
		assert object_spots(text).count(RESTOCK_SPOT) == 1, name
		script = text.split(name + "CraneRestockManScript:")[1].split("\tend\n")[0]
		assert "special CraneRestock\n" in script and "waitbutton" not in script, (name, script)


def test_the_npcs_on_his_spot_moved():
	"""Ecruteak's Gym Guide, Olivine's Teacher and Violet's Youngster stood at (8, 1); now at (5, 3),
	alone there."""
	for name, sprite in MOVED_FOR_HIM.items():
		text = data.read("maps/%s.asm" % name)
		spots = re.findall(r"object_event +(\d+), +(\d+), %s," % sprite, text)
		assert spots == [tuple(str(n) for n in MOVED_TO)], name
		assert object_spots(text).count(MOVED_TO) == 1, name


def bg_screen(game):
	"""The screen's cells as the BG map in VRAM shows them, by the scroll: (tile, attribute) each."""
	memory = game.pyboy.memory
	base = 0x9c00 if memory[0xff40] & 0x08 else 0x9800
	top, left = memory[0xff42] // 8, memory[0xff43] // 8
	cells = []
	for y in range(SCREEN_ROWS):
		for x in range(SCREEN_COLS):
			address = base + (top + y) % 32 * 32 + (left + x) % 32
			cells.append((memory[0, address], memory[1, address]))
	return cells


def face_restock_man(game):
	set_weekday(game, TUESDAY)
	game.warp("GOLDENROD_POKECENTER_1F", RESTOCK_SPOT[0], RESTOCK_SPOT[1] + 1)
	game.press("up", after=30)


def open_restock_list(game):
	game.press("a")
	through_restock_hello(game)
	assert any("CANCEL" in line for line in game.screen_lines())


def test_b_at_the_restock_list_ends_the_talk_at_once(game):
	"""B at his list ends the talk with no button more: the script is done within a moment, the screen
	(tiles and colours, in VRAM) is the map as it was before talking, nothing is ordered, and the
	player walks."""
	face_restock_man(game)
	before = bg_screen(game)
	open_restock_list(game)
	up = bg_screen(game)
	# the list's box is in colours of its own: the map's must be sent back, not just its tiles
	assert [attr for _, attr in up] != [attr for _, attr in before]
	game.press("b", after=0)
	wait_for(game, lambda: game.peek("wScriptRunning") == 0, "the talk's end", 90)
	game.wait(10)  # the BG map goes out a third a frame
	now = bg_screen(game)
	wrong = {(i % SCREEN_COLS, i // SCREEN_COLS): (now[i], before[i])
		for i in range(len(now)) if now[i] != before[i]}
	assert not wrong, "cells on screen (tile and attribute now, before talking): %s" % wrong
	assert game.peek("wPlushesOrdered") == 0
	game.step("down")
	game.wait(20)  # the step done
	assert game.position() == (RESTOCK_SPOT[0], RESTOCK_SPOT[1] + 2)


def test_a_at_the_restock_list_orders_and_his_line_waits(game):
	"""A at his list orders the plush; his line then stays up until a button, and the talk ends."""
	face_restock_man(game)
	open_restock_list(game)
	ordered = offers(game)[0]
	by_index = {index: name for name, index in species_index().items()}
	game.choose(by_index[ordered])
	wait_for(game, lambda: not any("CANCEL" in line for line in game.screen_lines()), "the list closed", 120)
	assert game.peek("wPlushesOrdered") == ordered
	game.wait(120)
	assert game.peek("wScriptRunning") != 0, "the talk ended without waiting for a button"
	assert RESTOCK_ORDERED in game.screen_text()
	finish_talk(game)
	game.wait(10)
	game.step("down")
	game.wait(20)  # the step done
	assert game.position() == (RESTOCK_SPOT[0], RESTOCK_SPOT[1] + 2)


@pytest.mark.parametrize("name, const", CENTERS)
def test_the_restock_man_comes_on_tuesdays(game, name, const):
	set_weekday(game, TUESDAY)
	game.warp(const, 5, 5)
	assert restock_shown(game, name)
	set_weekday(game, TUESDAY + 1)
	game.warp(const, 5, 5)
	assert not restock_shown(game, name)


def test_the_restock_man_offers_three_not_won(game):
	names = species_index()
	won = {names["CHIKORITA"], names["CYNDAQUIL"], names["TOTODILE"]}
	set_won(game, won)
	set_weekday(game, TUESDAY)
	talk_to_restock_man(game)
	offered = offers(game)
	assert len(set(offered)) == OFFERS and 0 not in offered
	assert not set(offered) & won
	assert not set(offered) & {names[n] for n in EXCLUDED}
	assert not set(offered) & set(game.peek("wPlushesToday", 0, STOCK))
	lines = game.screen_lines()
	by_index = {index: name for name, index in names.items()}
	for index in offered:
		assert any(by_index[index] in line for line in lines)
	assert any("CANCEL" in line for line in lines)


def test_the_offers_stay_all_day(game):
	set_weekday(game, TUESDAY)
	talk_to_restock_man(game)
	first = offers(game)
	game.choose("CANCEL")
	game.wait(30)
	finish_talk(game)
	assert game.peek("wPlushesOrdered") == 0
	talk_to_restock_man(game)
	assert offers(game) == first


def test_the_plush_ordered_is_in_the_machine_the_next_day(game):
	set_weekday(game, TUESDAY)
	talk_to_restock_man(game)
	ordered = offers(game)[1]
	by_index = {index: name for name, index in species_index().items()}
	game.choose(by_index[ordered])
	game.wait_for_text(RESTOCK_ORDERED)
	assert game.peek("wPlushesOrdered") == ordered
	reopen(game)  # the same day: not yet (a direct call: play can't go on after it)
	assert ordered not in game.peek("wPlushesToday", 0, STOCK)
	assert game.peek("wPlushesOrdered") == ordered
	set_weekday(game, TUESDAY + 1)
	reopen(game)
	picks = list(game.peek("wPlushesToday", 0, STOCK))
	assert picks[0] == ordered and picks[1] not in (0, ordered)
	assert game.peek("wPlushesOrdered") == 0


def test_one_order_at_a_time(game):
	set_weekday(game, TUESDAY)
	game.poke("wPlushesOrdered", species_index()["CHIKORITA"])
	game.poke("wPlushesOrderDay", (game.peek("wCurDay") - 7) & 0xff)
	for offset in range(OFFERS):
		game.poke("wPlushesOffers", 0, offset)
	seen = talk_to_restock_man(game)
	assert not any("CANCEL" in line for line in game.screen_lines())
	assert offers(game) == [0, 0, 0]
	# only the reminder: not his greeting, nor the ask he'd then not follow with a list
	assert RESTOCK_COMING in seen
	assert RESTOCK_HELLO not in seen and RESTOCK_ASK not in seen


def test_an_order_won_meanwhile_is_dropped(game):
	chikorita = species_index()["CHIKORITA"]
	set_weekday(game, TUESDAY + 1)
	game.poke("wPlushesOrdered", chikorita)
	game.poke("wPlushesOrderDay", (game.peek("wCurDay") - 1) & 0xff)
	set_won(game, {chikorita})
	reopen(game)
	assert chikorita not in game.peek("wPlushesToday", 0, STOCK)
	assert game.peek("wPlushesOrdered") == 0


def test_every_plush_won_he_has_none(game):
	set_won(game, set(range(1, NUM_SPECIES + 1)))
	set_weekday(game, TUESDAY)
	seen = talk_to_restock_man(game)
	assert not any("CANCEL" in line for line in game.screen_lines())
	assert RESTOCK_NONE in seen
	assert RESTOCK_HELLO not in seen and RESTOCK_ASK not in seen


TEXT_BOX_TILES = 18
SPEECH = [("engine/games/crane_game.asm", label, "prompt") for label in
		("CraneRestockHelloText", "CraneRestockOrderedText", "CraneRestockComingText", "CraneRestockNoneText")] + \
	[("maps/CherrygrovePokecenter1F.asm", "CherrygrovePokecenter1FTwinText", "done")]


@pytest.mark.parametrize("path, label, end", SPEECH)
def test_the_lines_fit_the_text_box(path, label, end):
	"""Each line of the restock man's and the twin's speech fits the box's 18 tiles (a contraction
	like 's is one tile), and each ends as its script needs."""
	body = data.read(path).split(label + ":")[1]
	lines = []
	for row in body.split("\n")[1:]:
		m = re.match(r'\t(text|line|cont|para) "([^"]*)"$', row)
		if m:
			lines.append(m.group(2))
			continue
		if row.strip():
			assert row == "\t" + end, (label, row)
			break
	assert lines, label
	for text in lines:
		assert len(re.sub(r"'[dlmrstv]", "#", text)) <= TEXT_BOX_TILES, (label, text)


TWIN_SPOT = (6, 1)  # against the wall beside the machine, facing down


def test_the_cherrygrove_twin(game):
	text = data.read("maps/CherrygrovePokecenter1F.asm")
	assert re.findall(r"object_event +(\d+), +(\d+), SPRITE_TWIN, (\w+),", text) == \
		[(str(TWIN_SPOT[0]), str(TWIN_SPOT[1]), "SPRITEMOVEDATA_STANDING_DOWN")]
	assert object_spots(text).count(TWIN_SPOT) == 1
	game.warp("CHERRYGROVE_POKECENTER_1F", TWIN_SPOT[0], TWIN_SPOT[1] + 1)
	assert game.object_shown("CherrygrovePokecenter1F", "CHERRYGROVEPOKECENTER1F_TWIN")
	game.press("up", after=10)
	game.press("a")
	game.wait_for_text(TWIN_HELLO)


def test_no_sprite_shows_over_the_restock_list(game):
	"""The map's sprites under the list's box are hidden, as under any overworld menu."""
	set_weekday(game, TUESDAY)
	game.warp("CHERRYGROVE_POKECENTER_1F", RESTOCK_SPOT[0], RESTOCK_SPOT[1] + 1)
	game.press("up", after=10)
	game.press("a")
	through_restock_hello(game)
	game.wait(30)
	assert any("CANCEL" in line for line in game.screen_lines())
	box_right, box_bottom = 13 * 8, 10 * 8  # the box: tiles 0-12 across, 0-9 down
	raw = game.peek("wShadowOAM", 0, 40 * 4)
	for i in range(0, len(raw), 4):
		y, x = raw[i] - 16, raw[i + 1] - 8
		assert not (-8 < y < box_bottom and -8 < x < box_right), (i // 4, y, x)
