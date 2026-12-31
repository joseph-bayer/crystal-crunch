"""Vitamins raise a stat's EVs by 10 until it reaches the most a stat can hold (MAX_EV, 252). The
last one tops the stat up, even if that's less than 10, and one used on a full stat has no effect
and isn't used up."""

import pytest

from harness import Game, new_game_state, rom_path
from harness import alt_shiny as A
from harness import bag
from test_older_amber import give_mon

MAX_EV = 252


@pytest.fixture
def game():
	rom = rom_path()
	game = Game(rom)
	game.load_state(new_game_state(rom))
	give_mon(game, "MEWTWO", 0, "A")
	yield game
	game.close()


def use_hp_up(game, evs):
	"""Use one HP UP on the lead from the bag's effect routine, the lead's HP EVs set to `evs`.
	Returns the HP EVs afterwards and the HP UPs left."""
	game.poke("wPartyMon1HPEV", evs)
	bag.set_items_pocket(game, [("HP_UP", 5)])
	game.poke("wCurItem", A.item_id(game, "HP_UP"))
	A.call(game, "VitaminEffect", press_a_every=20, must_return=False, frames=600, from_main_loop=True)
	return game.peek("wPartyMon1HPEV"), bag.bag_items(game).get(bag.item_index("HP_UP"), 0)


@pytest.mark.parametrize("before, after", [(0, 10), (100, 110), (241, 251), (242, 252), (245, 252), (251, 252)])
def test_a_vitamin_adds_10_evs_up_to_the_most_a_stat_holds(game, before, after):
	assert use_hp_up(game, before) == (after, 4)


def test_a_vitamin_on_a_full_stat_has_no_effect(game):
	assert use_hp_up(game, MAX_EV) == (MAX_EV, 5)
