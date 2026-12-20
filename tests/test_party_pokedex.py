"""POKéDEX in the party menu: the Pokémon's own entry screen, with the party as its list.

The party submenu is up to four field moves, then STATS, SWITCH, ITEM or MAIL, and POKéDEX once the
player has the Pokédex; there is no MOVES (the STATS moves page has the move details now) and no
CANCEL (B cancels). An egg's is STATS and SWITCH, and so is link mode's.

The entry opens on that Pokémon in its own form and colors; Up/Down step through the party, eggs
left out; B goes back to the party menu with the cursor on the last Pokémon shown. The player's dex
mode and shiny toggle are as they were afterwards."""

import pytest

from harness import alt_shiny as A
from harness import constants
from harness import followers as F
from harness import pokedex as P
from harness.forms import set_party_field, wait_until
from test_older_amber import set_moves

MENU = constants._consts(constants.ROOT / "constants" / "menu_constants.asm")
STATS, SWITCH, ITEM, POKEDEX = (MENU["MONMENUITEM_" + name] for name in ("STATS", "SWITCH", "ITEM", "POKEDEX"))
NUM_MONMENU_ITEMS = 8
EGG = 0x100 - 3
SHINY_MASK, ALT_SHINY_MASK = 0x80, 0x40
POKEDEX_SHINY, POKEDEX_ALT_SHINY = 1, 2 # wPokedexShinyToggle bits
DEXMODE_OLD = 1
# take_radio_items' party, from the top
PARTY = ["MEWTWO", "MEW", "LANTURN", "KINGDRA", "AMPHAROS", "CATERPIE"]


def give_pokedex(game, have=True):
	flags = game.peek("wStatusFlags")
	game.poke("wStatusFlags", flags | 1 if have else flags & ~1) # STATUSFLAGS_POKEDEX_F


def menu_items(game, species_id=None, link=False):
	"""The first party Pokémon's menu items, as GetMonSubmenuItems builds them."""
	set_moves(game, 0, "TACKLE")
	game.poke("wCurPartyMon", 0)
	game.poke("wCurPartySpecies", species_id if species_id is not None else game.peek("wPartySpecies"))
	game.poke("wLinkMode", 1 if link else 0)
	A.call(game, "GetMonSubmenuItems")
	game.poke("wLinkMode", 0)
	items = game.peek("wMonSubmenuItems", 0, NUM_MONMENU_ITEMS + 1)
	return items[:items.index(0xff)]


def test_the_menu_ends_with_pokedex(game):
	give_pokedex(game)
	assert menu_items(game) == [STATS, SWITCH, ITEM, POKEDEX]


def test_no_pokedex_before_the_player_has_it(game):
	give_pokedex(game, False)
	assert menu_items(game) == [STATS, SWITCH, ITEM]


def test_an_eggs_menu(game):
	give_pokedex(game)
	assert menu_items(game, EGG) == [STATS, SWITCH]


def test_link_modes_menu(game):
	give_pokedex(game)
	assert menu_items(game, link=True) == [STATS, SWITCH]


def to_the_town(game):
	F.take_radio_items(game)
	game.poke("wRepelEffect", 250)
	game.warp("NEW_BARK_TOWN", 5, 7)
	give_pokedex(game)
	for name in PARTY:
		P.mark(game, name)


def open_party_pokedex(game, mon):
	game.press("start")
	game.wait(30)
	game.choose("POKéMON")
	game.wait(60)
	game.choose(mon)
	game.wait(30)
	game.choose("POKéDEX")
	wait_until(game, lambda: P.in_entry(game), "the entry screen", timeout=600)
	game.wait(60)


def shown_index(game):
	"""The species index the entry screen shows."""
	return game.peek("wPrevDexEntry") | game.peek("wPrevDexEntry", 1) << 8


def back_to_the_party_menu(game):
	game.press("b")
	wait_until(game, lambda: "Choose a" in game.screen_text(), "the party menu", timeout=600)


def test_it_opens_that_pokemons_entry(game):
	to_the_town(game)
	open_party_pokedex(game, "MEW")
	assert shown_index(game) == P.species_index("MEW")
	assert game.peek("wPokedexPartyMode") == 1
	assert game.peek("wCurPartyMon") == 1


def test_up_and_down_step_through_the_party_past_eggs(game):
	to_the_town(game)
	game.poke("wPartySpecies", EGG, 2) # Lanturn's slot holds an egg
	open_party_pokedex(game, "MEW")
	game.press("down", after=120)
	wait_until(game, lambda: P.in_entry(game), "the next entry", timeout=300)
	assert shown_index(game) == P.species_index("KINGDRA")
	assert game.peek("wCurPartyMon") == 3
	game.press("up", after=120)
	wait_until(game, lambda: P.in_entry(game), "the entry before", timeout=300)
	assert shown_index(game) == P.species_index("MEW")
	game.press("up", after=120)
	wait_until(game, lambda: P.in_entry(game), "the first entry", timeout=300)
	assert shown_index(game) == P.species_index("MEWTWO")
	game.press("up", after=120) # the first: stays
	assert shown_index(game) == P.species_index("MEWTWO")


def test_b_goes_back_with_the_cursor_on_the_last_one_shown(game):
	to_the_town(game)
	open_party_pokedex(game, "MEW")
	game.press("down", after=120)
	wait_until(game, lambda: P.in_entry(game), "the next entry", timeout=300)
	back_to_the_party_menu(game)
	assert game.peek("wPartyMenuCursor") == 3 # Lanturn, the third
	assert game.peek("wPokedexPartyMode") == 0


@pytest.mark.parametrize("form,toggle", [
	(0, 0),
	(SHINY_MASK, POKEDEX_SHINY),
	(SHINY_MASK | ALT_SHINY_MASK, POKEDEX_SHINY | POKEDEX_ALT_SHINY),
])
def test_it_shows_its_own_colors_and_keeps_the_players_toggle(game, form, toggle):
	to_the_town(game)
	set_party_field(game, 1, "Form", form)
	game.poke("wPokedexShinyToggle", POKEDEX_SHINY)
	open_party_pokedex(game, "MEW")
	assert game.peek("wPokedexShinyToggle") == toggle
	back_to_the_party_menu(game)
	assert game.peek("wPokedexShinyToggle") == POKEDEX_SHINY


def test_its_own_form(game):
	to_the_town(game)
	forms = constants._consts(constants.ROOT / "constants" / "pokemon_constants.asm")
	form = forms["PIKACHU_SURF_FORM"]
	game.poke("wPartySpecies", A.species_id(game, "PIKACHU"), 1)
	game.poke("wPartyMon1Species", A.species_id(game, "PIKACHU"),
		game._address("wPartyMon2")[1] - game._address("wPartyMon1")[1])
	set_party_field(game, 1, "Form", form)
	P.mark(game, "PIKACHU")
	open_party_pokedex(game, "MEW") # the party menu shows the nickname
	assert shown_index(game) == P.species_index("PIKACHU")
	assert game.peek("wPokedexViewForm") == form


def test_the_dex_mode_stays(game):
	to_the_town(game)
	game.poke("wLastDexMode", DEXMODE_OLD)
	open_party_pokedex(game, "MEW")
	back_to_the_party_menu(game)
	assert game.peek("wLastDexMode") == DEXMODE_OLD


# What the screens draw with

PIC_TILES = 7 * 7


def vram_tiles(game, address, count, bank=0):
	return [game.pyboy.memory[bank, address + i] for i in range(count * 16)]


def front_pic(game):
	"""The entry screen's front pic tiles, at the start of vTiles2."""
	return vram_tiles(game, 0x9000, PIC_TILES)


def back_to_the_entry(game):
	game.press("b", after=120)
	wait_until(game, lambda: P.in_entry(game), "the entry screen", timeout=600)
	game.wait(60)


def surfing_pikachu_second(game, form):
	forms = constants._consts(constants.ROOT / "constants" / "pokemon_constants.asm")
	game.poke("wPartySpecies", A.species_id(game, "PIKACHU"), 1)
	game.poke("wPartyMon1Species", A.species_id(game, "PIKACHU"),
		game._address("wPartyMon2")[1] - game._address("wPartyMon1")[1])
	set_party_field(game, 1, "Form", forms[form] if form else 0)
	P.mark(game, "PIKACHU")


def test_the_front_pic_is_there_when_it_opens(game):
	"""Regression: the list screen loads the entry's front pic, and the party skips the list, so
	the pic was blank until Up or Down."""
	to_the_town(game)
	open_party_pokedex(game, "MEW")
	opened = front_pic(game)
	assert any(opened)
	game.press("down", after=120)
	wait_until(game, lambda: P.in_entry(game), "the next entry", timeout=300)
	game.press("up", after=120)
	wait_until(game, lambda: P.in_entry(game), "the entry again", timeout=300)
	game.wait(60)
	assert front_pic(game) == opened


@pytest.mark.parametrize("tab", ["PICS", "EVO"])
def test_its_form_stays_after_a_tab(game, tab):
	"""Regression: coming back from PICS or EVO the entry reloaded the plain form's pic, still in
	the form's colors."""
	to_the_town(game)
	surfing_pikachu_second(game, None)
	open_party_pokedex(game, "MEW") # the party menu shows the nickname
	plain = front_pic(game)
	back_to_the_party_menu(game)
	surfing_pikachu_second(game, "PIKACHU_SURF_FORM")
	game.choose("MEW")
	game.wait(30)
	game.choose("POKéDEX")
	wait_until(game, lambda: P.in_entry(game), "the entry screen", timeout=600)
	game.wait(60)
	surfing = front_pic(game)
	assert surfing != plain
	P.open_tab(game, tab)
	game.wait(150)
	back_to_the_entry(game)
	assert front_pic(game) == surfing


def test_the_party_menu_gets_its_font_back(game):
	"""Regression: the Pokédex's white-on-dark font and HP tiles stayed, so the party menu came
	back drawn in them."""
	to_the_town(game)
	game.press("start")
	game.wait(30)
	game.choose("POKéMON")
	game.wait(60)
	# the letters ($80-$cf) and the HP bar, level and gender tiles ($60-$78)
	font, extras = vram_tiles(game, 0x8800, 0x50), vram_tiles(game, 0x9600, 25)
	game.choose("MEW")
	game.wait(30)
	game.choose("POKéDEX")
	wait_until(game, lambda: P.in_entry(game), "the entry screen", timeout=600)
	game.wait(60)
	back_to_the_party_menu(game)
	game.wait(30)
	assert vram_tiles(game, 0x8800, 0x50) == font
	assert vram_tiles(game, 0x9600, 25) == extras


# What shows between the party menu and the entry

def bg_pals_white(game):
	return all(byte == 0xff for byte in game.peek("wBGPals2", 0, 8 * 8))


def bg_map_rows(game, rows):
	return [game.pyboy.memory[0, 0x9800 + row * 32 + col] for row in range(rows) for col in range(20)]


def to_the_pokedex_item(game, mon):
	"""The party menu, `mon`'s submenu, the cursor on POKéDEX: A not pressed yet."""
	game.press("start")
	game.wait(30)
	game.choose("POKéMON")
	game.wait(60)
	game.choose(mon)
	game.wait(30)
	for _ in range(10):
		lines = game.screen_lines()
		target = next(row for row, line in enumerate(lines) if "#DEX" in line or "POKéDEX" in line)
		cursor = next(row for row, line in enumerate(lines) if "▶" in line)
		if cursor == target:
			return
		game.press("down" if cursor < target else "up", hold=6, after=30)


def test_the_entry_shows_only_once_drawn(game):
	"""Regression: the entry's colors came on a few frames before it was drawn, a black screen with
	bits of its frame."""
	to_the_town(game)
	to_the_pokedex_item(game, "MEW")
	game.press("a", hold=6, after=0)
	shown = []
	for _ in range(300):
		game.wait(1)
		if not bg_pals_white(game):
			shown.append(bg_map_rows(game, 17)) # the bottom row's ▶ blinks
		if P.in_entry(game) and len(shown) > 30:
			break
	assert shown
	assert all(rows == shown[-1] for rows in shown)


def test_the_entry_goes_white_before_the_party_menu_loads(game):
	"""Regression: leaving, the entry stayed on screen while the font flipped back and the scroll
	moved it a few pixels."""
	to_the_town(game)
	open_party_pokedex(game, "MEW")
	scx, font = game.pyboy.memory[0xff43], vram_tiles(game, 0x8800, 0x50)
	game.press("b", hold=6, after=0)
	for _ in range(300):
		game.wait(1)
		if bg_pals_white(game):
			break
		assert game.pyboy.memory[0xff43] == scx
		assert vram_tiles(game, 0x8800, 0x50) == font
	else:
		pytest.fail("the screen never went white")
