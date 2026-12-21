"""The party menu's ITEM submenu has MOVE (GIVE / TAKE / MOVE): pick another party member and the
held item goes to it, or the two swap items. A Mail moves with its letter. An Egg can't take an item;
the same Pokémon or B does nothing; a Pokémon holding nothing says so."""

from harness import alt_shiny as A
from test_older_amber import give_mon

MAIL_LENGTH = 0x2f # MAIL_STRUCT_LENGTH
PARTY_MAIL = 0xa600 # sPartyMail


def item(game, slot):
	return game.peek("wPartyMon1Item", slot * mon_length(game))


def set_item(game, slot, name):
	game.poke("wPartyMon1Item", A.item_id(game, name) if name else 0, slot * mon_length(game))


def mon_length(game):
	return game._address("wPartyMon2")[1] - game._address("wPartyMon1")[1]


def party(game, count=3):
	for name in "BCDEFG"[:count]:
		give_mon(game, "PIDGEY", 0, name, level=10)
	game.warp("NEW_BARK_TOWN", 5, 7)


def open_item_menu(game, mon):
	game.press("start")
	game.wait(30)
	game.choose("POKéMON")
	game.wait(90)
	game.choose(mon)
	game.wait(30)
	game.choose("ITEM")
	game.wait(30)


def move_to(game, mon):
	game.choose("MOVE")
	game.wait_for_text("Move item where?")
	game.wait(20)
	game.choose(mon)
	game.wait(30)


def read_until_the_party(game):
	said = []
	for _ in range(30):
		game.wait(15)
		text = game.screen_text()
		if "Choose a" in text:
			return " ".join(said)
		said.append(text)
		game.press("a")
	raise AssertionError("never back to the party menu. The screen:\n" + game.screen_text())


def test_the_item_menu_has_move(game):
	party(game)
	set_item(game, 0, "BERRY")
	open_item_menu(game, "B")
	text = game.screen_text()
	assert "GIVE" in text and "TAKE" in text and "MOVE" in text


def test_moving_to_an_empty_handed_pokemon(game):
	party(game)
	set_item(game, 0, "BERRY")
	bag = game.peek("wNumItems")
	open_item_menu(game, "B")
	move_to(game, "C")
	said = read_until_the_party(game)
	assert "Made C" in said and "BERRY" in said
	assert item(game, 0) == 0
	assert item(game, 1) == A.item_id(game, "BERRY")
	assert game.peek("wNumItems") == bag, "the bag doesn't change"


def test_two_held_items_swap(game):
	party(game)
	set_item(game, 0, "BERRY")
	set_item(game, 2, "LUCKY_EGG")
	open_item_menu(game, "B")
	move_to(game, "D")
	said = read_until_the_party(game)
	assert "Made D" in said and "Made B" in said
	assert item(game, 0) == A.item_id(game, "LUCKY_EGG")
	assert item(game, 2) == A.item_id(game, "BERRY")


def test_a_mail_moves_with_its_letter(game):
	party(game)
	set_item(game, 0, "BERRY")
	set_item(game, 1, "FLOWER_MAIL")
	letter = [0x80 + i for i in range(MAIL_LENGTH)]
	game.pyboy.memory[0x0000] = 0x0a # open SRAM
	game.pyboy.memory[0x4000] = 0
	for i, byte in enumerate(letter):
		game.pyboy.memory[PARTY_MAIL + MAIL_LENGTH + i] = byte
	open_item_menu(game, "B")
	move_to(game, "C")
	read_until_the_party(game)
	assert item(game, 0) == A.item_id(game, "FLOWER_MAIL")
	assert item(game, 1) == A.item_id(game, "BERRY")
	game.pyboy.memory[0x0000] = 0x0a
	game.pyboy.memory[0x4000] = 0
	assert [game.pyboy.memory[PARTY_MAIL + i] for i in range(MAIL_LENGTH)] == letter, "the letter goes with the Mail"


def test_an_egg_cant_take_it(game):
	party(game)
	set_item(game, 0, "BERRY")
	game.poke("wPartySpecies", 0x100 - 3, 1) # EGG, -3
	open_item_menu(game, "B")
	game.choose("MOVE")
	game.wait_for_text("Move item where?")
	game.wait(20)
	game.press("down", after=20)
	game.press("a", after=30)
	said = read_until_the_party(game)
	assert "EGGs can" in said
	assert item(game, 0) == A.item_id(game, "BERRY")
	assert item(game, 1) == 0


def test_the_same_pokemon_and_b_do_nothing(game):
	party(game)
	set_item(game, 0, "BERRY")
	open_item_menu(game, "B")
	move_to(game, "B")
	assert item(game, 0) == A.item_id(game, "BERRY")
	game.wait(30)
	game.choose("B")
	game.wait(30)
	game.choose("ITEM")
	game.wait(30)
	game.choose("MOVE")
	game.wait_for_text("Move item where?")
	game.wait(20)
	game.press("b", after=40)
	assert item(game, 0) == A.item_id(game, "BERRY")
	assert all(item(game, slot) == 0 for slot in (1, 2))


def test_move_on_a_pokemon_holding_nothing(game):
	party(game)
	open_item_menu(game, "B")
	game.choose("MOVE")
	said = read_until_the_party(game)
	assert "holding anything" in said


def test_a_party_of_one_does_nothing(game):
	party(game, count=1)
	set_item(game, 0, "BERRY")
	open_item_menu(game, "B")
	game.choose("MOVE")
	game.wait(60)
	assert "Move item where?" not in game.screen_text()
	assert item(game, 0) == A.item_id(game, "BERRY")
