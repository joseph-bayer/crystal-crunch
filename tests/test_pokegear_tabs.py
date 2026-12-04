"""The Pokégear's tab row and the frames under it.

The tabs' icons sit side by side in card order (CLOCK, MAP, PHONE, JUGGLER, RADIO), two tiles each,
with no gap for a card the player doesn't have, and the arrow under them follows. They once kept
fixed columns, so a missing card left a hole (CLOCK, MAP, PHONE, a gap, RADIO without the JUGGLER
card) and the arrow sat under the hole's neighbour's old place.

Five icons fill columns 0-9 of rows 0 and 1. The PHONE card's frame and the RADIO card's tuning box
used to start at column 8, sized for four, so the tabs drew over their top left corners; they now
clear the five."""

from itertools import product

import pytest

from test_juggler_card import (BANK1, CLOCK, ICON_TILE, JUGGLER, JUGGLER_F, MAP, MAP_F, OBTAINED_F,
	PHONE, PHONE_F, RADIO, RADIO_F, go_to, oam, open_pokegear)

BLANK = 0x4f
FLAGS = {MAP: MAP_F, PHONE: PHONE_F, JUGGLER: JUGGLER_F, RADIO: RADIO_F}
# each icon's tiles: top left, top right, bottom left, bottom right
ICONS = {
	CLOCK: [0x46, 0x47, 0x56, 0x57],
	MAP: [0x40, 0x41, 0x50, 0x51],
	PHONE: [0x44, 0x45, 0x54, 0x55],
	JUGGLER: [ICON_TILE, ICON_TILE + 1, ICON_TILE + 2, ICON_TILE + 3],
	RADIO: [0x42, 0x43, 0x52, 0x53],
}
ARROW_TILES = range(4)


def flags_for(cards):
	flags = 1 << OBTAINED_F
	for card in cards:
		if card != CLOCK:
			flags |= 1 << FLAGS[card]
	return flags


# the clock and the phone, with every mix of the map, JUGGLER and radio cards; and one without the
# phone (only by save editing)
COMBINATIONS = [[CLOCK] + [card for card, owned in zip((MAP, PHONE, JUGGLER, RADIO), (m, True, j, r)) if owned]
	for m, j, r in product((False, True), repeat=3)] + [[CLOCK, MAP, JUGGLER, RADIO]]


def name(cards):
	return "".join("CMPJR"[card] for card in cards)


def tab_row(game, row):
	return list(game.peek("wTilemap", row * 20, 10))


@pytest.mark.parametrize("cards", COMBINATIONS, ids=name)
def test_tab_icons_pack(game, cards):
	"""Each owned card's icon in the next two columns, in card order; blanks after. Only the
	JUGGLER icon's cells use VRAM bank 1."""
	open_pokegear(game, flags_for(cards))
	top = [tile for card in cards for tile in ICONS[card][:2]]
	bottom = [tile for card in cards for tile in ICONS[card][2:]]
	pad = [BLANK] * (10 - len(top))
	assert tab_row(game, 0) == top + pad
	assert tab_row(game, 1) == bottom + pad
	bank1 = [col for col in range(10) if game.peek("wAttrmap", col) & BANK1]
	assert bank1 == ([2 * cards.index(JUGGLER), 2 * cards.index(JUGGLER) + 1] if JUGGLER in cards else [])
	assert [col for col in range(10) if game.peek("wAttrmap", 20 + col) & BANK1] == bank1


def arrow_x(game):
	"""The arrow's left column of sprites: its OAM X."""
	xs = [x for y, x, tile, _ in oam(game) if y and tile in ARROW_TILES]
	assert len(xs) == 4, oam(game)
	return min(xs)


@pytest.mark.parametrize("cards", [COMBINATIONS[i] for i in (0, 3, 5, 7)], ids=name)
def test_arrow_follows_the_slot(game, cards):
	"""Under each card's icon, wherever its slot is: 8 + 16 pixels a slot."""
	open_pokegear(game, flags_for(cards))
	for slot, card in enumerate(cards):
		go_to(game, card)
		assert arrow_x(game) == 8 + 16 * slot, (name(cards), card)


@pytest.mark.parametrize("cards", [[CLOCK, MAP, PHONE, JUGGLER, RADIO], [CLOCK, MAP, PHONE, JUGGLER]], ids=name)
def test_phone_frame_clears_the_tabs(game, cards):
	"""The frame's raised corner starts at column 10, right of the five icons' columns."""
	open_pokegear(game, flags_for(cards))
	go_to(game, PHONE)
	row = lambda r: list(game.peek("wTilemap", r * 20, 20))
	assert row(0)[10:] == [0x06] + [0x07] * 8 + [0x17]
	assert row(1)[10] == 0x16 and row(1)[19] == 0x16
	assert row(2)[:11] == [0x06] + [0x07] * 9 + [0x27]
	assert row(2)[19] == 0x16
	assert row(0)[:10] == tab_row(game, 0) and row(0)[2 * len(cards):10] == [BLANK] * (10 - 2 * len(cards))


def test_radio_display_clears_the_tabs(game):
	"""The tuning box sits two rows down, under the tabs' rows; the knob with it."""
	open_pokegear(game, flags_for([CLOCK, MAP, PHONE, JUGGLER, RADIO]))
	go_to(game, RADIO)
	row = lambda r: list(game.peek("wTilemap", r * 20, 20))
	assert row(0)[10:] == [BLANK] * 10 and row(1)[10:] == [BLANK] * 10
	assert row(2)[8] == 0x06 and row(2)[19] == 0x17
	assert row(4)[9:19] == [0x3b] * 10, "the dial's scale"
	assert row(7)[8] == 0x26 and row(7)[19] == 0x27
	knob = sorted(y for y, x, tile, _ in oam(game) if y and tile == 8)
	assert knob == [40, 48, 56], oam(game)
