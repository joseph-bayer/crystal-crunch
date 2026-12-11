"""A TM or HM names its move where it's found, received or bought: "TM04 ROLLOUT".

GetItemNameWithMove builds the long name; item balls, hidden items, verbosegiveitem, the getitemname
script command and the shop's buy list use it. The "put the TM04 in the TM POCKET" line
(itemnotify), the bag and the rest keep GetItemName's short "TM04", as do the Game Corner prize
menus' rows."""

import re

import pytest

from harness import alt_shiny as A
from harness import constants, data


def string_at(game, symbol):
	chars = constants.charmap()
	out = ""
	for i in range(20):
		byte = game.peek(symbol, i)
		if byte == 0x50: # "@"
			return out
		out += chars.get(byte, "?")
	raise AssertionError("no @ in %s" % symbol)


def tmhm_index(name):
	"""TM_ROCK_SMASH or HM_CUT's 16-bit item index, from the index in its line's comment in
	constants/item_constants.asm ("add_tm ROCK_SMASH   ; 0307")."""
	kind, move = name.split("_", 1)
	text = data.read("constants/item_constants.asm")
	m = re.search(r"\tadd_%s %s +; ([0-9A-F]{4})\n" % (kind.lower(), move), text)
	assert m, name
	return int(m.group(1), 16)


def item_id(game, item):
	if item.startswith(("TM_", "HM_")):
		return A._table_id(game, "wItemIndexTable", tmhm_index(item))
	return A.item_id(game, item)


def name_with_move(game, item):
	game.poke("wNamedObjectIndex", item_id(game, item))
	A.call(game, "GetItemNameWithMove")
	return string_at(game, "wStringBuffer1")


@pytest.mark.parametrize("item, name", [
	("TM_ROCK_SMASH", "TM08 ROCK SMASH"),
	("TM_DYNAMICPUNCH", "TM01 DYNAMICPUNCH"), # the longest move name: 17 letters in all
	("HM_CUT", "HM01 CUT"),
	("POTION", "POTION"), # anything else as GetItemName gives it
])
def test_the_long_name(game, item, name):
	assert name_with_move(game, item) == name


def test_the_long_name_leaves_wcuritem_alone(game):
	potion = A.item_id(game, "POTION")
	game.poke("wCurItem", potion)
	name_with_move(game, "TM_ROCK_SMASH")
	assert game.peek("wCurItem") == potion


def screen(game):
	return re.sub(r"\s+", " ", game.screen_text().replace("│", " "))


def test_an_item_ball_tm_names_its_move(game):
	"""Route 35's TM04 ROLLOUT ball."""
	game.warp("ROUTE_35", 13, 17)
	game.press("up", after=20)
	game.press("a")
	for _ in range(200):
		if "ROLLOUT!" in screen(game):
			break
		game.wait(2)
	assert "found TM04 ROLLOUT!" in screen(game), screen(game)


def test_the_shop_list_names_the_move(game):
	"""Goldenrod Dept. Store 5F's TM row shows "TM.. <MOVE>" on the item's line."""
	text = data.read("data/items/marts.asm")
	assert "TM_THUNDERPUNCH" in text
	# the list's item-name function is the mart's own, the one that names a TM's move
	mart = data.read("engine/items/mart.asm")
	header = mart.split("MenuHeader_Buy:")[1].split(".PrintBCDPrices:")[0]
	assert "\tdba .PlaceItemName\n" in header and "farcall GetItemNameWithMove" in header


@pytest.mark.parametrize("path, label", [("maps/BlackthornGym1F.asm", "BlackthornGymText_ReceivedTM24"),
	("maps/DragonsDenB1F.asm", "Text_ReceivedTM24")])
def test_clairs_tm24_line_names_the_move(path, label):
	"""Clair's hand-written "received TM24." lines show the getitemname buffer instead, so they name
	DRAGONBREATH: "<PLAYER> received / TM24 DRAGONBREATH."."""
	body = data.read(path).split(label + ":")[1].split("\tdone")[0]
	assert '\tline "@"\n\ttext_ram wStringBuffer3\n\ttext "."\n' in body, body


def test_the_celadon_prize_confirm_fits():
	"""'OK, so you wanted / TM32 DOUBLE TEAM?': no "a " before the name, which would make 19 tiles."""
	text = data.read("maps/CeladonGameCornerPrizeRoom.asm")
	assert '\ttext "OK, so you wanted"\n\tline "@"\n\ttext_ram wStringBuffer3\n\ttext "?"\n' in text
