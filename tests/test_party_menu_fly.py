"""FLY in the party menu for a Pokémon that can learn Fly but doesn't know it, while HM02 is in the
pack: the same rule the Pokégear map's Fly uses, so flying doesn't need the Pokégear. Not when it
knows Fly already (one FLY), not without HM02, not for a Pokémon that can't learn it, not for an egg,
and not when four field moves already fill the menu's eight slots."""

import re

import pytest

from harness import alt_shiny as A
from harness import constants
from harness import followers as F
from test_older_amber import set_moves

MENU = constants._consts(constants.ROOT / "constants" / "menu_constants.asm")
FLY, STATS, POKEDEX = MENU["MONMENUITEM_FLY"], MENU["MONMENUITEM_STATS"], MENU["MONMENUITEM_POKEDEX"]
STORMBADGE = 5 # wJohtoBadges bit
NUM_MONMENU_ITEMS = 8 # constants/menu_constants.asm
LEARNER, NON_LEARNER = "PIDGEOT", "RATTATA"


def hm02_slot():
	"""HM02's place in wTMsHMs: after every TM and HM01."""
	text = (constants.ROOT / "constants" / "item_constants.asm").read_text(encoding="utf-8")
	return len(re.findall(r"^\s*add_tm ", text, re.M)) + 1


def set_hm02(game, have):
	game.poke("wTMsHMs", 1 if have else 0, hm02_slot())


def first_mon(game, species, *moves):
	mon_id = A.species_id(game, species)
	F.set_party_species(game, 1, mon_id)
	set_moves(game, 0, *moves)
	return mon_id


def menu_items(game, species, *moves, hm02=True):
	"""The first party Pokémon's menu items, as GetMonSubmenuItems builds them."""
	game.poke("wPartyCount", max(1, game.peek("wPartyCount")))
	mon_id = first_mon(game, species, *moves)
	game.poke("wPartySpecies", 0xff, game.peek("wPartyCount"))
	set_hm02(game, hm02)
	game.poke("wCurPartyMon", 0)
	game.poke("wCurPartySpecies", mon_id)
	A.call(game, "GetMonSubmenuItems")
	items = game.peek("wMonSubmenuItems", 0, NUM_MONMENU_ITEMS + 1)
	return items[:items.index(0xff)]


def test_a_learner_gets_fly_with_hm02(game):
	items = menu_items(game, LEARNER, "TACKLE")
	assert items[0] == FLY and items[1] == STATS, items


def test_no_fly_without_hm02(game):
	assert FLY not in menu_items(game, LEARNER, "TACKLE", hm02=False)


def test_no_fly_for_an_egg(game):
	first_mon(game, LEARNER, "TACKLE")
	set_hm02(game, True)
	game.poke("wCurPartyMon", 0)
	game.poke("wCurPartySpecies", 0x100 - 3) # EGG
	A.call(game, "GetMonSubmenuItems")
	items = game.peek("wMonSubmenuItems", 0, NUM_MONMENU_ITEMS + 1)
	assert FLY not in items[:items.index(0xff)], items


def test_no_fly_for_a_mon_that_cant_learn_it(game):
	assert FLY not in menu_items(game, NON_LEARNER, "TACKLE")


def test_knowing_fly_gives_one_fly(game):
	items = menu_items(game, LEARNER, "FLY", "TACKLE")
	assert items.count(FLY) == 1, items


def test_a_learners_fly_after_its_known_field_moves(game):
	items = menu_items(game, LEARNER, "CUT", "TACKLE")
	assert items[:2] == [MENU["MONMENUITEM_CUT"], FLY], items


def test_four_field_moves_leave_no_room(game):
	game.poke("wStatusFlags", game.peek("wStatusFlags") | 1) # STATUSFLAGS_POKEDEX_F
	items = menu_items(game, LEARNER, "CUT", "SURF", "STRENGTH", "FLASH")
	assert FLY not in items and items[-1] == POKEDEX and len(items) == NUM_MONMENU_ITEMS, items


def test_three_field_moves_and_fly_fill_the_menu(game):
	game.poke("wStatusFlags", game.peek("wStatusFlags") | 1) # STATUSFLAGS_POKEDEX_F
	items = menu_items(game, LEARNER, "CUT", "SURF", "STRENGTH", "TACKLE")
	assert FLY in items and len(items) == NUM_MONMENU_ITEMS, items


def open_first_mons_menu(game):
	game.press("start")
	game.wait(30)
	game.choose("POKéMON")
	game.wait(60)
	game.press("a", after=40)
	game.wait_for_text("FLY")


@pytest.mark.parametrize("badge", [True, False])
def test_fly_from_the_party_menu(game, badge):
	F.take_radio_items(game)
	game.poke("wRepelEffect", 250)
	game.warp("NEW_BARK_TOWN", 5, 7)
	first_mon(game, LEARNER, "TACKLE")
	set_hm02(game, True)
	badges = game.peek("wJohtoBadges")
	game.poke("wJohtoBadges", badges | 1 << STORMBADGE if badge else badges & ~(1 << STORMBADGE))
	open_first_mons_menu(game)
	game.choose("FLY")
	if badge:
		game.wait_for_text("NEW BARK")
		assert "BADGE" not in game.screen_text()
	else:
		game.wait_for_text("BADGE")
