"""SELECT in the overworld opens the Select wheel: a cross in the middle of the screen, over the map
with no background -- a blank square at the center and one under each side's icon -- with every
other sprite hidden. The icons are sprites over their squares. Up uses the registered item; left,
right and down open the Pokégear on its map, radio and phone cards. A slot that can't be used has
its icon greyed out, and its direction bumps, as walking into a wall does, with the wheel left open. A does nothing; B or SELECT
closes the wheel. It stays up between presses: SELECT and the d-pad are under the same thumb.

The map card's view (wMapIconView) shares its byte with the crane game, which leaves a value there
that's no view. Opening straight onto the map card drew the view's label before the card reset the
view, so the label ran past the screen buffers into the Pokégear's state: the wrong card, stray
tiles, A flying from another card, and a freeze on leaving (reported 2026-12-18)."""

import pytest

from harness import constants
from harness.forms import wait_until
from test_blackjack import record_sounds, sfx_constants
from test_registered_item import PLAYER_BIKE, PLAYER_NORMAL, give_key_item, idle, register

ROUTE_SPOT = ("ROUTE_30", 4, 33)


def ram_consts(*markers):
	"""The consts of ram_constants.asm's blocks that start at these comment lines; the whole file
	has const_def arguments the reader can't work out."""
	lines = (constants.ROOT / "constants" / "ram_constants.asm").read_text(encoding="utf-8").splitlines()
	values = {}
	for marker in markers:
		start = next(i for i, line in enumerate(lines) if line.startswith(marker))
		value = 0
		for line in lines[start + 1:]:
			code = line.split(";", 1)[0].strip()
			if code.startswith("const_def"):
				value = 0
			elif code.startswith("const_skip"):
				value += int(code.split()[1]) if len(code.split()) > 1 else 1
			elif code.startswith("const "):
				values[code.split()[1]] = value
				value += 1
			elif not code.startswith("DEF") and not line.startswith(";") and code:
				break
			elif not line.strip():
				break
	return values


RAM = ram_consts("; wPokegearFlags::", "; wPokegearCard::")
CLOCK, MAP, PHONE, RADIO = (RAM["POKEGEARCARD_" + card] for card in ("CLOCK", "MAP", "PHONE", "RADIO"))
OBTAINED = 1 << RAM["POKEGEAR_OBTAINED_F"]
MAP_F, RADIO_F, PHONE_F = (1 << RAM["POKEGEAR_%s_CARD_F" % card] for card in ("MAP", "RADIO", "PHONE"))
ALL_CARDS = OBTAINED | MAP_F | RADIO_F | PHONE_F

SCREEN_WIDTH = 20
CENTER = (9, 8) # the center square's top left: the middle of the screen
SPACE = 0x7f
CROSS_ATTR = 7 # PAL_BG_TEXT
ICON_TILE = 0xa0 # "a": the icons go over the font's letters while the wheel is up
ICON_OBPAL, GRAY_OBPAL = 0, 1 # SELECT_WHEEL_ICON_OBPAL, SELECT_WHEEL_GRAY_OBPAL
# each slot's direction, the top left of its square, and its icon's first tile
SLOTS = {
	"up": ((9, 6), ICON_TILE),
	"left": ((7, 8), ICON_TILE + 4),
	"right": ((11, 8), ICON_TILE + 8),
	"down": ((9, 10), ICON_TILE + 12),
}
# and the center's icon, in the usable icons' colors whatever can be used, after the slots' in the letters
ICONS = dict(SLOTS, center=(CENTER, ICON_TILE + 16))
CARDS = {"left": MAP, "right": RADIO, "down": PHONE}


def tile(game, x, y):
	return game.peek("wTilemap", y * SCREEN_WIDTH + x)


def square(game, x, y):
	"""The 2x2 square's tiles and attributes."""
	cells = [(x, y), (x + 1, y), (x, y + 1), (x + 1, y + 1)]
	return ([tile(game, cx, cy) for cx, cy in cells],
		[game.peek("wAttrmap", cy * SCREEN_WIDTH + cx) for cx, cy in cells])


def sprites_shown(game):
	"""The OAM entries on screen, (Y, X, tile, attributes): Y 1-159."""
	entries = [game.peek("wShadowOAM", 4 * i, 4) for i in range(40)]
	return [tuple(e) for e in entries if 0 < e[0] < 160]


def icon_palette(game, direction):
	"""The sprite palette of the slot's icon: four sprites with its tiles, in order, over its square
	(a blank one in the text palette). None if it isn't there."""
	(x, y), first = ICONS[direction]
	if square(game, x, y) != ([SPACE] * 4, [CROSS_ATTR] * 4):
		return None
	top, left = y * 8 + 16, x * 8 + 8
	want = [(top, left, first), (top, left + 8, first + 1), (top + 8, left, first + 2), (top + 8, left + 8, first + 3)]
	found = [s for s in sprites_shown(game) if s[2] in range(first, first + 4)]
	if [s[:3] for s in found] != want or len({s[3] for s in found}) != 1:
		return None
	return found[0][3]


def drawn(game, direction):
	return icon_palette(game, direction) == ICON_OBPAL


def greyed(game, direction):
	return icon_palette(game, direction) == GRAY_OBPAL


def wheel_open(game):
	"""The center square blank in the text palette, while the script runs."""
	x0, y0 = CENTER
	return (game.peek("wScriptRunning") != 0
		and all(tile(game, x, y) == SPACE and game.peek("wAttrmap", y * SCREEN_WIDTH + x) == CROSS_ATTR
			for x in (x0, x0 + 1) for y in (y0, y0 + 1)))


def open_wheel(game):
	"""Press SELECT and wait till the wheel is up."""
	game.press("select", hold=4, after=0)
	wait_until(game, lambda: wheel_open(game), "the Select wheel", timeout=300)
	game.wait(20) # the icons go in after the squares


def wait_for_map(game):
	wait_until(game, lambda: idle(game), "the map", timeout=600)


def icon_letters(game):
	"""The tiles the icons borrow, "a" to "p", in VRAM."""
	start = 0x8000 + ICON_TILE * 16
	return list(game.pyboy.memory[0, start:start + 4 * len(ICONS) * 16])


def shown_pals(game):
	"""The shown palettes the wheel borrows: the text palette and sprite palettes 0 and 1."""
	return game.peek("wBGPals2", CROSS_ATTR * 8, 8), game.peek("wOBPals2", 0, 16)


def setup(game, flags=ALL_CARDS, bicycle=True):
	game.warp(*ROUTE_SPOT)
	game.poke("wPokegearFlags", flags)
	if bicycle:
		give_key_item(game, "BICYCLE")
		register(game, "BICYCLE")


def test_icons_in_a_cross_and_no_sprites(game):
	setup(game)
	assert sprites_shown(game), "the player at least, before"
	open_wheel(game)
	for direction in SLOTS:
		assert drawn(game, direction), "%s: %s" % (direction, sprites_shown(game))
	assert drawn(game, "center"), sprites_shown(game)
	assert len(sprites_shown(game)) == 4 * len(ICONS), "only the icons: every other sprite hides, the player too"
	game.press("b", after=10)
	wait_for_map(game)
	assert sprites_shown(game), "and they come back"


def test_the_center_icon_is_its_own_graphic_in_the_icons_colors(game):
	"""The center's four tiles are gfx/pokegear/select_wheel_center.png's, after the slots' icons, and
	it stays in the usable icons' colors with nothing usable."""
	setup(game, flags=0, bicycle=False)
	open_wheel(game)
	assert drawn(game, "center"), sprites_shown(game)
	start = 0x8000 + ICONS["center"][1] * 16
	built = (constants.ROOT / "gfx/pokegear/select_wheel_center.2bpp").read_bytes()
	assert bytes(game.pyboy.memory[0, start:start + 64]) == built
	game.press("b", after=10)
	wait_for_map(game)
	font = (constants.ROOT / "gfx/font/font.1bpp").read_bytes()
	glyphs = font[(ICONS["center"][1] - 0x80) * 8:(ICONS["center"][1] - 0x80 + 4) * 8]
	vram = bytes(game.pyboy.memory[0, start:start + 64])
	assert bytes(vram[i * 2] for i in range(32)) == glyphs, "q to t are the font's again"


def test_opening_plays_the_menu_sound(game):
	"""The START menu's sound, not the one for talking to someone."""
	setup(game)
	game.sounds = record_sounds(game)
	open_wheel(game)
	assert game.sounds == [sfx_constants()["SFX_MENU"]], game.sounds


def test_up_uses_the_registered_item(game):
	setup(game)
	open_wheel(game)
	sounds = record_sounds(game)
	game.press("up", after=10)
	assert sounds[:1] == [sfx_constants()["SFX_READ_TEXT_2"]], "the START menu's choosing sound: %s" % sounds
	game.wait(110)
	assert game.peek("wPlayerState") == PLAYER_BIKE, \
		"up didn't get on the Bicycle. The screen:\n" + game.screen_text()


@pytest.mark.parametrize("direction", ["left", "right", "down"])
def test_pokegear_slots_open_their_card(game, direction):
	"""The Pokégear opens on the card, with the font's letters where the icons were (its text uses
	them), as the START menu's Pokégear has them; leaving it puts back what the wheel borrowed: the
	palettes are as the START menu's Pokégear leaves them."""
	setup(game)
	open_wheel(game)
	sounds = record_sounds(game)
	game.press(direction, after=10)
	assert sounds[:1] == [sfx_constants()["SFX_READ_TEXT_2"]], "the START menu's choosing sound: %s" % sounds
	wait_until(game, lambda: game.peek("wPokegearCard") == CARDS[direction]
		and tile(game, 0, 0) == 0x46, "the Pokégear on its card", timeout=600) # the clock's tab icon
	game.wait(60)
	assert game.peek("wPokegearCard") == CARDS[direction]
	assert game.peek("wPokegearStartCard") == CLOCK, "the next opening should be the clock's"
	letters = icon_letters(game)
	for _ in range(5):
		game.press("b", after=60)
		if idle(game):
			break
	wait_for_map(game)
	assert not wheel_open(game), "back to the map, not the wheel"
	pals = shown_pals(game)

	# the START menu's Pokégear still opens on the clock
	game.press("start", after=40)
	game.choose("GEAR")
	wait_until(game, lambda: tile(game, 0, 0) == 0x46, "the Pokégear", timeout=600)
	game.wait(60)
	assert game.peek("wPokegearCard") == CLOCK
	assert letters == icon_letters(game), "the wheel's icons, not letters, in its Pokégear"
	for _ in range(5):
		game.press("b", after=60)
		if idle(game):
			break
	wait_for_map(game)
	assert shown_pals(game) == pals, "the wheel's palettes left over after its Pokégear"


def test_a_does_nothing_b_and_select_close(game):
	setup(game)
	open_wheel(game)
	game.press("a", after=30)
	assert wheel_open(game) and game.peek("wPlayerState") == PLAYER_NORMAL
	game.wait(60)
	assert wheel_open(game), "it stays up with nothing pressed"
	game.press("b", after=10)
	wait_for_map(game)
	assert game.peek("wPlayerState") == PLAYER_NORMAL
	open_wheel(game)
	game.press("select", hold=4, after=10)
	wait_for_map(game)
	game.wait(60)
	assert idle(game) and not wheel_open(game), "SELECT again closes it, and doesn't open it again"
	assert game.peek("wPlayerState") == PLAYER_NORMAL


def icons_on_screen(game):
	"""The sprites in OAM itself, not wShadowOAM, with the icons' tiles: what the screen shows."""
	mem = game.pyboy.memory
	entries = [[mem[0xfe00 + 4 * i + k] for k in range(4)] for i in range(40)]
	return [e for e in entries if 0 < e[0] < 160 and ICON_TILE <= e[2] < ICON_TILE + 4 * len(ICONS)]


def icon_tile_gfx(game):
	return list(game.pyboy.memory[0, 0x8000 + ICON_TILE * 16:0x8000 + ICON_TILE * 16 + 16])


def test_icons_go_before_their_colors_and_tiles(game):
	"""Closing, the icons leave the screen before their sprite palettes and the font's tiles go back:
	no frame shows them in the map's sprite colors or as letters."""
	setup(game)
	open_wheel(game)
	assert icons_on_screen(game)
	gfx, pals = icon_tile_gfx(game), game.peek("wOBPals2", 0, 16)
	game.pyboy.button_press("b")
	for frame in range(1, 300):
		game.wait(1)
		if icons_on_screen(game):
			assert icon_tile_gfx(game) == gfx and game.peek("wOBPals2", 0, 16) == pals, \
				"frame %d of the close: icons on screen in other colors or tiles" % frame
		if frame == 4:
			game.pyboy.button_release("b")
		if idle(game):
			break
	else:
		raise AssertionError("the wheel didn't close")


def bumps(game, direction):
	"""Pressing the direction plays the bump of walking into a wall and leaves the wheel open."""
	if not hasattr(game, "sounds"):
		game.sounds = record_sounds(game)
	game.sounds.clear()
	game.press(direction, after=30)
	return game.sounds == [sfx_constants()["SFX_BUMP"]] and wheel_open(game)


def test_no_registered_item(game):
	setup(game, bicycle=False)
	open_wheel(game)
	assert greyed(game, "up") and drawn(game, "left")
	assert bumps(game, "up"), game.screen_text()
	assert game.peek("wPlayerState") == PLAYER_NORMAL


def test_a_card_not_owned(game):
	setup(game, flags=OBTAINED | MAP_F | PHONE_F)
	open_wheel(game)
	assert greyed(game, "right") and drawn(game, "left") and drawn(game, "down")
	assert bumps(game, "right"), game.screen_text()


def test_no_pokegear(game):
	"""Before the Pokégear the wheel still opens; only the registered item can be used. The card
	flags alone don't count."""
	setup(game, flags=MAP_F | RADIO_F | PHONE_F)
	open_wheel(game)
	assert drawn(game, "up")
	for direction in CARDS:
		assert greyed(game, direction), direction
		assert bumps(game, direction), direction


def test_fly_from_the_map_card(game):
	"""A on a visited town in the map card, opened from the wheel, flies there."""
	setup(game)
	spawn = constants._consts(constants.ROOT / "constants" / "map_data_constants.asm")["SPAWN_CHERRYGROVE"]
	landmark = constants._consts(constants.ROOT / "constants" / "landmark_constants.asm")["LANDMARK_CHERRYGROVE_CITY"]
	game.poke("wVisitedSpawns", game.peek("wVisitedSpawns", spawn // 8) | 1 << spawn % 8, spawn // 8)
	open_wheel(game)
	game.press("left", after=10)
	wait_until(game, lambda: game.peek("wPokegearCard") == MAP and tile(game, 0, 0) == 0x46,
		"the map card", timeout=600)
	game.wait(60)
	game.poke("wPokegearMapCanFly", 1) # the party could Fly from here
	game.poke("wPokegearMapCursorLandmark", landmark)
	game.press("a", after=10)
	wait_until(game, lambda: game.in_map("CHERRYGROVE_CITY") and idle(game), "Cherrygrove", timeout=1500)


JOHTO_MAP_JOYPAD, KANTO_MAP_JOYPAD = 4, 6 # POKEGEARSTATE_JOHTOMAPJOYPAD, POKEGEARSTATE_KANTOMAPJOYPAD


def open_map_card_and_leave(game):
	"""Wheel, left: the map card, in its own state and the SWARMS view; B goes back to walking."""
	open_wheel(game)
	game.press("left", after=10)
	wait_until(game, lambda: game.peek("wJumptableIndex") in (JOHTO_MAP_JOYPAD, KANTO_MAP_JOYPAD),
		"the map card's joypad state", timeout=600)
	game.wait(60)
	assert game.peek("wPokegearCard") == MAP
	assert game.peek("wJumptableIndex") in (JOHTO_MAP_JOYPAD, KANTO_MAP_JOYPAD)
	assert game.peek("wMapIconView") == 0, "the SWARMS view"
	for _ in range(5):
		game.press("b", after=60)
		if idle(game):
			break
	wait_for_map(game)
	game.step("down")
	game.wait(30)
	assert idle(game), "walking again after the Pokégear"


@pytest.mark.parametrize("stray", [3, 0x5a, 0xff])
def test_a_stray_map_view_doesnt_break_the_map_card(game, stray):
	setup(game, bicycle=False)
	game.poke("wMapIconView", stray)
	open_map_card_and_leave(game)


def test_the_map_card_after_a_crane_round(game):
	"""The real path: a round at the crane game, then the wheel's map card."""
	import test_crane_game as C

	game.poke("wPokegearFlags", ALL_CARDS)
	C.play(game)
	C.keep_away(game)
	C.drop_at(game, C.LEFT + 1)
	C.wait_for_ok(game)
	game.press("a")
	for _ in range(3000):
		game.wait(1)
		if C.state(game) == C.ASK and C.bar(game) == C.BAR_PLAY:
			break
		if C.state(game) == C.SWEEP:
			C.keep_away(game)
			C.drop_at(game, C.LEFT + 1)
		elif C.bar(game) == C.BAR_OK:
			game.press("a")
	game.press("b", after=0)
	wait_for_map(game)
	open_map_card_and_leave(game)


MAP_CHECK_REGION, JOHTO_MAP_INIT, KANTO_MAP_INIT = 2, 3, 5 # POKEGEARSTATE_*


@pytest.mark.parametrize("spot, states", [
	(("PALLET_TOWN", 5, 6), (KANTO_MAP_INIT, KANTO_MAP_JOYPAD)),
	(ROUTE_SPOT, (JOHTO_MAP_INIT, JOHTO_MAP_JOYPAD)),
])
def test_the_map_card_is_drawn_in_the_players_region_from_the_start(game, spot, states):
	"""Opened from the wheel in Kanto, the map card was drawn as Johto for a few frames before
	switching to Kanto: its region was picked only after its first drawing."""
	game.warp(*spot)
	game.poke("wPokegearFlags", ALL_CARDS)
	open_wheel(game)
	game.press("left", after=0)
	seen = set()
	for _ in range(600):
		game.wait(1)
		if game.peek("wPokegearCard") == MAP and tile(game, 0, 0) == 0x46: # the Pokégear is drawn
			seen.add(game.peek("wJumptableIndex"))
			if game.peek("wJumptableIndex") == states[1]:
				break
	else:
		raise AssertionError("the map card never took input; states seen %s" % sorted(seen))
	assert seen <= set(states), "the map card was drawn in states %s, not only %s" % (sorted(seen), states)
