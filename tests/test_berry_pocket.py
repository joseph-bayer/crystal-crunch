"""The Berries pocket: one count for each berry and apricorn, always shown in the same order (the
berries in item order, then the apricorns in Kurt's order), second in the bag after ITEMS. Giving,
tossing and checking an item go to it by the item's pocket attribute; an older save's berries and
apricorns move to it from the ITEMS pocket when it loads."""

import re

import pytest

from harness import bag as B
from harness.alt_shiny import _table_id, call, item_id

CARRY = 0x10

ITEM_POCKET, BALL_POCKET, KEY_ITEM_POCKET, TM_HM_POCKET, BERRY_POCKET = range(5)


def address(game, symbol):
	return game._address(symbol)[1]


def give(game, name, quantity):
	"""ReceiveItem into the bag; True if it fit."""
	game.poke("wCurItem", item_id(game, name))
	game.poke("wItemQuantityChange", quantity)
	return bool(call(game, "ReceiveItem", hl=address(game, "wNumItems"))["f"] & CARRY)


def toss(game, name, quantity):
	game.poke("wCurItem", item_id(game, name))
	game.poke("wItemQuantityChange", quantity)
	return bool(call(game, "TossItem", hl=address(game, "wNumItems"))["f"] & CARRY)


def check(game, name):
	game.poke("wCurItem", item_id(game, name))
	return bool(call(game, "CheckItem", hl=address(game, "wNumItems"))["f"] & CARRY)


# Giving, tossing and checking

def test_a_new_game_has_an_empty_berries_pocket(game):
	assert not any(B.berry_counts(game).values())


@pytest.mark.parametrize("name", ["BERRY", "GOLD_BERRY", "RED_APRICORN", "PNK_APRICORN"])
def test_a_berry_or_apricorn_given_goes_to_its_count(game, name):
	items = B.items_pocket(game)
	assert give(game, name, 3)
	assert give(game, name, 2)
	assert B.berry_count(game, name) == 5
	assert B.items_pocket(game) == items, "nothing goes in the ITEMS pocket"


def test_berry_juice_stays_in_the_items_pocket(game):
	assert give(game, "BERRY_JUICE", 1)
	assert B.bag_items(game).get(B.item_index("BERRY_JUICE")) == 1
	assert not any(B.berry_counts(game).values())


def test_a_count_stops_at_99(game):
	B.set_berry_count(game, "MINT_BERRY", 98)
	assert not give(game, "MINT_BERRY", 2), "it doesn't fit"
	assert B.berry_count(game, "MINT_BERRY") == 98, "and none of it goes in"
	assert give(game, "MINT_BERRY", 1)
	assert B.berry_count(game, "MINT_BERRY") == 99


def test_tossing_takes_from_the_count(game):
	B.set_berry_count(game, "ICE_BERRY", 5)
	assert toss(game, "ICE_BERRY", 3)
	assert B.berry_count(game, "ICE_BERRY") == 2
	assert game.peek("wItemQuantity") == 2, "what's left"
	assert not toss(game, "ICE_BERRY", 3), "there aren't three"
	assert B.berry_count(game, "ICE_BERRY") == 2


def test_checkitem_sees_the_count(game):
	assert not check(game, "BLK_APRICORN")
	B.set_berry_count(game, "BLK_APRICORN", 1)
	assert check(game, "BLK_APRICORN")


def test_the_list_is_in_the_pockets_order(game):
	B.set_berry_counts(game, {"PNK_APRICORN": 1, "GOLD_BERRY": 7, "RED_APRICORN": 2, "PSNCUREBERRY": 99})
	call(game, "BuildBerriesList")
	expected = [B.item_index(name) & 0xff for name in ("PSNCUREBERRY", "GOLD_BERRY", "RED_APRICORN", "PNK_APRICORN")]
	assert game.peek("wNumBerries") == 4
	assert game.peek("wBerries", 0, 5) == expected + [0xff]


def test_every_berry_and_apricorn_goes_in_the_berries_pocket():
	"""The 17 kinds the pocket keeps are the items whose pocket attribute is BERRIES."""
	import re
	from harness import constants
	text = (constants.ROOT / "data" / "items" / "attributes.asm").read_text(encoding="utf-8")
	berries = re.findall(r"^; (\w+)\n\titem_attribute [^\n]*, BERRIES, ", text, re.M)
	assert sorted(berries) == sorted(B.BERRY_POCKET_ITEMS)


# Saving and loading

def damage_magic(game):
	bank, magic = game.pyboy.symbol_lookup("sBerryPocketMagic")
	call(game, "OpenSRAM", a=bank)
	game.pyboy.memory[bank, magic] ^= 0xff
	call(game, "CloseSRAM")


def test_the_counts_come_back_from_the_save(game):
	counts = {"BERRY": 12, "WHT_APRICORN": 99, "MYSTERYBERRY": 1}
	B.set_berry_counts(game, counts)
	B.set_items_pocket(game, [("POTION", 3)])
	call(game, "SaveBerryPocket")
	B.set_berry_counts(game, {})
	call(game, "LoadBerryPocket")
	assert {k: v for k, v in B.berry_counts(game).items() if v} == counts
	assert B.items_pocket(game) == [(B.item_index("POTION"), 3)]


def test_an_old_save_brings_its_bags_berries_across_and_caps_each_at_99(game):
	"""A save without the block: every berry and apricorn stack leaves the ITEMS pocket for its
	count, which stops at 99 (two full stacks of PNK_APRICORN make 99, not 198); everything else
	stays, in order."""
	stacks = [("POTION", 5), ("BERRY", 99), ("RED_APRICORN", 10), ("BERRY", 40), ("ANTIDOTE", 2),
		("PNK_APRICORN", 99), ("PNK_APRICORN", 99), ("BERRY_JUICE", 4), ("GOLD_BERRY", 1)]
	B.set_items_pocket(game, stacks)
	B.set_berry_counts(game, {"MINT_BERRY": 50}) # left over from another game: cleared
	damage_magic(game)
	call(game, "LoadBerryPocket")
	assert B.items_pocket(game) == [(B.item_index(n), q) for n, q in
		[("POTION", 5), ("ANTIDOTE", 2), ("BERRY_JUICE", 4)]]
	assert {k: v for k, v in B.berry_counts(game).items() if v} == \
		{"BERRY": 99, "RED_APRICORN": 10, "PNK_APRICORN": 99, "GOLD_BERRY": 1}


# Kurt

def test_kurt_finds_and_takes_apricorns_from_the_counts(game):
	B.set_berry_counts(game, {"GRN_APRICORN": 4, "RED_APRICORN": 9, "BERRY": 3})
	call(game, "FindApricornsInBag")
	found = game.peek("wKurtApricornCount")
	assert found == 2
	assert game.peek("wKurtApricornItems", 0, 2) == [item_id(game, "RED_APRICORN"), item_id(game, "GRN_APRICORN")], \
		"in Kurt's order"
	game.poke("wCurItem", item_id(game, "RED_APRICORN"))
	call(game, "Kurt_GetQuantityOfApricorn")
	assert game.peek("wItemQuantityChange") == 9
	game.poke("wItemQuantityChange", 6)
	call(game, "Kurt_GiveUpSelectedQuantityOfSelectedApricorn")
	assert B.berry_count(game, "RED_APRICORN") == 3


# The bag

def open_pack(game):
	game.press("start", after=30)
	game.choose("PACK")
	game.wait(60)


def test_the_bag_shows_berries_second_and_switches_both_ways(game):
	B.set_berry_counts(game, {"BERRY": 1})
	open_pack(game)
	assert game.peek("wCurPocket") == ITEM_POCKET
	seen = []
	for _ in range(5):
		game.press("right", hold=6, after=40)
		seen.append(game.peek("wCurPocket"))
	assert seen == [BERRY_POCKET, BALL_POCKET, KEY_ITEM_POCKET, TM_HM_POCKET, ITEM_POCKET]
	seen = []
	for _ in range(5):
		game.press("left", hold=6, after=40)
		seen.append(game.peek("wCurPocket"))
	assert seen == [TM_HM_POCKET, KEY_ITEM_POCKET, BALL_POCKET, BERRY_POCKET, ITEM_POCKET]


def open_berries_pocket(game):
	open_pack(game)
	for _ in range(6):
		if game.peek("wCurPocket") == BERRY_POCKET:
			break
		game.press("right", hold=6, after=40)
	assert game.peek("wCurPocket") == BERRY_POCKET
	game.wait(20)


def test_the_berries_pocket_lists_in_its_order_with_counts(game):
	B.set_berry_counts(game, {"PNK_APRICORN": 3, "BERRY": 12, "RED_APRICORN": 7, "PRZCUREBERRY": 1})
	key_items = game.peek("wNumKeyItems", 0, 2)
	open_berries_pocket(game)
	assert game.peek("wNumBerries") == 4, "the menu's list, made from the counts"
	lines = game.screen_lines()
	rows = [next(i for i, line in enumerate(lines) if re.search(r"(?<![A-Z])%s(?![A-Z])" % name, line))
		for name in ("PRZCUREBERRY", "BERRY", "RED APRICORN", "PNK APRICORN")]
	assert rows == sorted(rows), "\n".join(lines)
	assert re.search(r"[x×]12", lines[rows[1] + 1]), "\n".join(lines)
	game.press("b", hold=6, after=60)
	assert game.peek("wNumKeyItems", 0, 2) == key_items, "the key items list is back over it"


def test_select_doesnt_move_entries_in_the_berries_pocket(game):
	B.set_berry_counts(game, {"BERRY": 1, "GOLD_BERRY": 1})
	open_berries_pocket(game)
	game.press("select", hold=6, after=30)
	assert game.peek("wSwitchItem") == 0
	assert "Move" not in game.screen_text()


def test_tossing_from_the_berries_pocket(game):
	B.set_berry_counts(game, {"BITTER_BERRY": 4})
	open_berries_pocket(game)
	game.choose("BITTER BERRY")
	game.wait(20)
	game.choose("TOSS")
	game.wait_for_text("Throw away how")
	game.press("up", hold=6, after=20) # two
	game.press("a", hold=6, after=30)
	game.wait_for_text("YES")
	game.press("a", hold=6, after=30)
	game.wait_for_text("Threw away")
	assert B.berry_count(game, "BITTER_BERRY") == 2


def test_a_berry_given_to_hold_and_taken_back(game):
	party(game, 1)
	B.set_berry_counts(game, {"GOLD_BERRY": 2})
	open_berries_pocket(game)
	game.choose("GOLD BERRY")
	game.wait(20)
	game.choose("GIVE")
	game.wait(90)
	game.choose("B")
	game.wait_for_text("GOLD BERRY.")
	game.wait(20)
	game.press("a", hold=6, after=60) # the mon takes it once the text closes
	assert B.berry_count(game, "GOLD_BERRY") == 1
	assert held_item(game, 0) == item_id(game, "GOLD_BERRY")
	press_until_idle(game)
	open_item_menu(game, "B")
	game.choose("TAKE")
	game.wait_for_text("Took")
	assert held_item(game, 0) == 0
	assert B.berry_count(game, "GOLD_BERRY") == 2


def test_a_held_berry_swapped_for_another_goes_to_its_count(game):
	party(game, 1)
	set_held_item(game, 0, "MINT_BERRY")
	B.set_berry_counts(game, {"ICE_BERRY": 1})
	open_berries_pocket(game)
	game.choose("ICE BERRY")
	game.wait(20)
	game.choose("GIVE")
	game.wait(90)
	game.choose("B")
	for _ in range(20):
		text = game.screen_text()
		if "YES" in text:
			game.press("a", hold=6, after=40) # switch them
		elif held_item(game, 0) == item_id(game, "ICE_BERRY"):
			break
		else:
			game.press("a", hold=6, after=40)
	assert held_item(game, 0) == item_id(game, "ICE_BERRY")
	assert B.berry_count(game, "ICE_BERRY") == 0
	assert B.berry_count(game, "MINT_BERRY") == 1


# The bedroom PC

def use_bedroom_pc(game, choice):
	game.warp("PLAYERS_HOUSE_2F", 2, 2)
	game.press("up", after=10)
	game.press("a")
	game.wait_for_text("turned on")
	for _ in range(10):
		if choice in game.screen_text():
			break
		game.press("a", after=60)
	game.choose(choice)
	game.wait(60)


def pc_items(game):
	count = game.peek("wNumPCItems")
	raw = game.peek("wPCItems", 0, count * 3) if count else []
	return {raw[i] << 8 | raw[i + 1]: raw[i + 2] for i in range(0, len(raw), 3)}


def test_a_berry_deposited_and_withdrawn(game):
	B.set_berry_counts(game, {"PSNCUREBERRY": 5})
	use_bedroom_pc(game, "DEPOSIT ITEM")
	for _ in range(6):
		if game.peek("wJumptableIndex") == BERRY_POCKET:
			break
		game.press("right", hold=6, after=40)
	game.choose("PSNCUREBERRY")
	game.wait_for_text("want to deposit?")
	game.press("up", hold=6, after=20)
	game.press("up", hold=6, after=20) # three
	game.press("a", hold=6, after=30)
	game.wait_for_text("Deposited")
	assert B.berry_count(game, "PSNCUREBERRY") == 2
	assert pc_items(game).get(B.item_index("PSNCUREBERRY")) == 3, "it's an item in the PC"
	for _ in range(20):
		if "WITHDRAW ITEM" in game.screen_text():
			break
		game.press("b", hold=6, after=40)
	game.choose("WITHDRAW ITEM")
	game.wait(60)
	game.choose("PSNCUREBERRY")
	game.wait_for_text("want to withdraw?")
	game.press("a", hold=6, after=30) # one
	game.wait_for_text("Withdrew")
	assert B.berry_count(game, "PSNCUREBERRY") == 3
	assert pc_items(game).get(B.item_index("PSNCUREBERRY")) == 2


# The shop's owned count

CLERK_SPOT = ("CHERRYGROVE_MART", 2, 3) # the clerk stands at (1, 3), facing right


def open_buy_menu(game):
	game.warp(*CLERK_SPOT)
	game.press("left", after=20)
	game.press("a", after=20)
	for _ in range(20):
		if "BUY" in game.screen_text():
			break
		game.press("a", after=30)
	game.choose("BUY")
	game.wait(90)


def owned_box(game):
	return game.screen_lines()[1][:11]


def test_the_buy_menu_shows_every_stack_owned(game):
	B.set_items_pocket(game, [("POTION", 99), ("ANTIDOTE", 1), ("POTION", 30)])
	open_buy_menu(game)
	assert "BAG×129" in owned_box(game), "\n".join(game.screen_lines())
	game.press("down", hold=6, after=30) # ANTIDOTE
	assert "BAG×1" in owned_box(game) and "BAG×12" not in owned_box(game)
	game.press("down", hold=6, after=30) # PARLYZ HEAL
	assert "BAG×0" in owned_box(game)


TM01 = 0x0300 # FIRST_TMHM_ITEM: add_tm's constants aren't read by the harness


def count_owned(game, name):
	game.poke("wCurItem", item_id(game, name) if isinstance(name, str) else _table_id(game, "wItemIndexTable", name))
	return call(game, "CountOwnedItem")["hl"]


def test_the_owned_count_reads_every_pocket(game):
	B.set_items_pocket(game, [("POTION", 99), ("POTION", 99), ("POTION", 50)])
	B.set_berry_counts(game, {"GOLD_BERRY": 42, "RED_APRICORN": 3})
	game.poke("wBalls", B.item_index("GREAT_BALL") & 0xff, 0)
	game.poke("wBalls", 7, 1)
	game.poke("wBalls", 0xff, 2)
	game.poke("wNumBalls", 1)
	game.poke("wTMsHMs", 4, 0)
	assert count_owned(game, "POTION") == 248, "16 bits: three stacks"
	assert count_owned(game, "GOLD_BERRY") == 42
	assert count_owned(game, "RED_APRICORN") == 3
	assert count_owned(game, "GREAT_BALL") == 7
	assert count_owned(game, TM01) == 4
	assert count_owned(game, "ANTIDOTE") == 0
	assert count_owned(game, "BICYCLE") == 0


# Helpers borrowed from the party item tests

from test_party_item_move import party, open_item_menu, item as held_item, set_item as set_held_item  # noqa: E402


def press_until_idle(game):
	for _ in range(30):
		if game.peek("wWindowStackSize") == 0 and game.peek("wScriptRunning") == 0:
			return
		game.press("b", hold=6, after=30)
	raise AssertionError("never back on the map:\n" + game.screen_text())
