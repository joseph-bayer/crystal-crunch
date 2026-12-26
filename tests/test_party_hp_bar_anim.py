"""A Potion used from the bag animates the Pokémon's HP bar in the party menu, whichever slot it's
in. VBlank copies the screen to the BG map a third at a time, and the party menu has to ask for the
thirds the HP digits and the bar are in: the third and sixth Pokémon's two rows straddle two."""

import pytest

from harness import alt_shiny as A
from harness.forms import take_radio_items

PARTY_LENGTH = 6
HURT_HP, MAX_HP = 1, 40 # a Potion's 20 HP then fills half the bar
TILEMAP_WIDTH = 32
SCREEN_WIDTH = 20


def mon_length(game):
	return game._address("wPartyMon2")[1] - game._address("wPartyMon1")[1]


def hurt_the_party(game):
	for slot in range(PARTY_LENGTH):
		for field, value in (("wPartyMon1HP", HURT_HP), ("wPartyMon1MaxHP", MAX_HP)):
			game.poke(field, value >> 8, slot * mon_length(game))
			game.poke(field, value & 0xff, slot * mon_length(game) + 1)


def only_a_potion(game):
	index = A.item_index("POTION")
	game.poke("wItems", index >> 8, 0)
	game.poke("wItems", index & 0xff, 1)
	game.poke("wItems", 1, 2)
	game.poke("wItems", 0xff, 3)
	game.poke("wNumItems", 1)


def bg_row(game, row):
	base = game.peek("hBGMapAddress") | game.peek("hBGMapAddress", 1) << 8
	start = base + row * TILEMAP_WIDTH
	return tuple(game.pyboy.memory[0, start + i] for i in range(SCREEN_WIDTH))


@pytest.mark.parametrize("slot", range(PARTY_LENGTH), ids=["slot_%d" % (n + 1) for n in range(PARTY_LENGTH)])
def test_the_bar_animates(game, slot):
	take_radio_items(game)
	assert game.peek("wPartyCount") == PARTY_LENGTH
	hurt_the_party(game)
	only_a_potion(game)
	game.warp("NEW_BARK_TOWN", 5, 7)
	game.press("start")
	game.wait(30)
	game.choose("PACK")
	game.wait(30)
	game.choose("POTION")
	game.wait(20)
	game.choose("USE")
	game.wait_for_text("Use on which")
	game.wait(20)
	for _ in range(slot):
		game.press("down", hold=6, after=20)
	bar_row = 2 * slot + 2
	before = bg_row(game, bar_row)
	game.press("a", hold=6, after=0)

	# Every change to the bar's row on screen, until the Potion's text shows
	changes, last = 0, before
	for _ in range(300):
		game.wait(1)
		row = bg_row(game, bar_row)
		if row != last:
			changes += 1
			last = row
		if "recovered" in game.screen_text():
			break
	else:
		raise AssertionError("the Potion never finished. The screen:\n" + game.screen_text())
	hp = game.peek("wPartyMon1HP", slot * mon_length(game), 2)
	assert hp[0] << 8 | hp[1] == HURT_HP + 20
	assert changes >= 5, "the bar should fill a step at a time on screen"
