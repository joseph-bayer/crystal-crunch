"""EXP. ALL, an Options setting, off by default. While it's on, the Pokémon that fought split the
experience as usual, and a healthy benched Pokémon holding an Exp. Share gains what each of them
did. The rest of the healthy bench splits the full amount between them under one message ("The rest
of your team gained EXP. Points!"); a level-100 Pokémon there takes no share. Everyone who gains
gets the enemy's full EVs; fainted Pokémon and Eggs get nothing.

Each case is the debug Super Nerd's WILD MEW, knocked out in one Swift from the debug radio's party,
set up by hand: MEWTWO fights; MEW, LANTURN and KINGDRA are fighters or bench as the case needs;
DITTO is an Egg; AMPHAROS has fainted. The radio's Pokémon are level 100, and a gain at level 100
can't level up, so fighters and Exp. Share holders print their "gained" lines, which the test reads
off the screen. A Pokémon meant for the bench's pool is put at level 99 with its experience 1000
short of level 100: it counts as below level 100, and one battle's share can't level it up. Pool
shares print no line, so the test reads them from the party's experience."""

import re

from harness import alt_shiny as A
from harness import constants, data
from harness.forms import (EGG, set_party_field, super_nerd_menu, take_radio_items,
	wait_for_battle_menu, wait_until)

NUM_STATS = 6
NUM_MOVES = 4
MEWTWO, MEW, LANTURN, KINGDRA, DITTO, AMPHAROS = range(6)
NAMES = ["MEWTWO", "MEW", "LANTURN", "KINGDRA", "DITTO", "AMPHAROS"]
# "<MON> gained" then "<N> EXP. Points!", two lines apart in the text box (its borders taken out)
GAINED = re.compile(r"(\w+) gained\s+(?:a boosted\s+)?(\d+) EXP\. Points!")
# "Points!" comes after the box scrolls, so the first two lines are enough
REST_OF_TEAM = re.compile(r"The rest of your\s+team gained")
SHORT_OF_100 = 1000


def exp_all_bit():
	return 1 << data.global_constants().values["EXP_ALL"]


def set_exp_all(game, on):
	options = game.peek("wOptions2") & ~exp_all_bit()
	game.poke("wOptions2", options | (exp_all_bit() if on else 0))


def mon_length(game):
	return game._address("wPartyMon2")[1] - game._address("wPartyMon1")[1]


def evs(game, slot):
	return game.peek("wPartyMon1EVs", slot * mon_length(game), NUM_STATS)


def experience(game, slot):
	high, mid, low = game.peek("wPartyMon1Exp", slot * mon_length(game), 3)
	return high << 16 | mid << 8 | low


def set_experience(game, slot, value):
	for i, byte in enumerate(value.to_bytes(3, "big")):
		game.poke("wPartyMon1Exp", byte, slot * mon_length(game) + i)


def put_in_pool(game, slot):
	"""Level 99, 1000 experience short of level 100."""
	set_party_field(game, slot, "Level", 99)
	set_experience(game, slot, experience(game, slot) - SHORT_OF_100)


def boost(amount):
	"""BoostExp: 1.5 times, rounded down."""
	return amount + amount // 2


def set_up_party(game, mew_item="EXP_SHARE", pool=(LANTURN, KINGDRA)):
	take_radio_items(game)
	length = mon_length(game)
	assert game.peek("wPartyCount") == len(NAMES)
	# The radio's Kingdra is level 50: raise it to 100 (Kingdra grows medium fast, n³ experience)
	set_party_field(game, KINGDRA, "Level", 100)
	set_experience(game, KINGDRA, 100 ** 3)
	levels = [game.peek("wPartyMon1Level", slot * length) for slot in (MEWTWO, MEW, LANTURN, KINGDRA)]
	assert levels == [100] * 4, "the ones that can gain should start at level 100: %s" % levels
	set_party_field(game, MEW, "Item", A.item_id(game, mew_item) if mew_item else 0)
	for slot in (LANTURN, KINGDRA):
		set_party_field(game, slot, "Item", 0)
	for slot in pool:
		put_in_pool(game, slot)
	game.poke("wPartyMon1HP", 0, AMPHAROS * length)
	game.poke("wPartyMon1HP", 0, AMPHAROS * length + 1)
	game.poke("wPartySpecies", EGG, DITTO)
	for slot in range(len(NAMES)):
		for stat in range(NUM_STATS):
			game.poke("wPartyMon1EVs", 0, slot * length + stat)


def win_battle(game, fighters=(MEWTWO,)):
	"""Start the wild Mew battle, count `fighters` as having fought, knock Mew out with one Swift.
	Returns ({name: experience its line said}, {slot: experience it actually gained}, how many times
	the rest-of-the-team line showed, Mew's base experience, Mew's level)."""
	super_nerd_menu(game, "HP BATTLES", "WILD MEW")
	wait_until(game, lambda: game.peek("wBattleMode") == 1, "the wild battle")
	wait_for_battle_menu(game)

	index = constants._consts(constants.ROOT / "constants" / "move_constants.asm")["SWIFT"]
	swift = A._table_id(game, "wMoveIndexTable", index)
	for slot in range(NUM_MOVES):
		game.poke("wBattleMonMoves", swift if slot == 0 else 0, slot)
		game.poke("wBattleMonPP", 10 if slot == 0 else 0, slot)
	game.poke("wEnemyMonHP", 0)
	game.poke("wEnemyMonHP", 1, 1)
	game.poke("wBattleParticipantsNotFainted", sum(1 << slot for slot in fighters))
	base, level = game.peek("wEnemyMonBaseExp"), game.peek("wEnemyMonLevel")
	before = [experience(game, slot) for slot in range(len(NAMES))]

	game.choose("FIGHT")
	game.wait(30)
	game.choose("SWIFT")
	lines = {}
	rest_of_team = 0
	shown = False
	for _ in range(200):
		text = game.screen_text().replace("│", " ")
		for name, amount in GAINED.findall(text):
			assert lines.get(name, int(amount)) == int(amount), "%s gained twice" % name
			lines[name] = int(amount)
		if REST_OF_TEAM.search(text):
			rest_of_team += not shown
			shown = True
		else:
			shown = False
		if game.peek("wBattleMode") == 0:
			# no more presses: one landing as the script ends talks to the Super Nerd again
			wait_until(game, lambda: game.peek("wScriptRunning") == 0, "the map reload after the battle")
			break
		game.press("a", after=20)
	else:
		raise AssertionError("the battle never ended. The screen:\n" + game.screen_text())
	gained = {slot: experience(game, slot) - before[slot] for slot in range(len(NAMES))}
	return lines, gained, rest_of_team, base, level


def share(base, level, between=1):
	return base // between * level // 7


def test_exp_all_is_off_in_a_new_game(game):
	assert not game.peek("wOptions2") & exp_all_bit()


def test_exp_all_shares_with_the_whole_party(game):
	set_up_party(game)
	set_exp_all(game, True)
	lines, gained, rest_of_team, base, level = win_battle(game)
	full = share(base, level)
	assert lines == {"MEWTWO": full, "MEW": full}, (lines, full)  # fought; benched with an Exp. Share
	pool = share(base, level, 2)
	assert (gained[LANTURN], gained[KINGDRA]) == (pool, pool), (gained, pool)
	assert rest_of_team == 1
	for slot in (DITTO, AMPHAROS):
		assert gained[slot] == 0, NAMES[slot]
	for slot in (MEWTWO, MEW, LANTURN, KINGDRA):
		assert sum(evs(game, slot)) > 0, "%s should gain EVs" % NAMES[slot]
	for slot in (DITTO, AMPHAROS):
		assert sum(evs(game, slot)) == 0, "%s (an Egg or fainted) should gain no EVs" % NAMES[slot]


def test_exp_all_fighters_split_and_a_holder_gets_a_fighters_share(game):
	set_up_party(game, pool=(KINGDRA,))
	set_exp_all(game, True)
	lines, gained, rest_of_team, base, level = win_battle(game, fighters=(MEWTWO, LANTURN))
	split = share(base, level, 2)
	assert lines == {"MEWTWO": split, "LANTURN": split, "MEW": split}, (lines, split)
	# Alone in the pool, Kingdra gets the whole amount
	assert gained[KINGDRA] == share(base, level), (gained, base, level)
	assert rest_of_team == 1


def test_exp_all_level_100_takes_no_share_but_gains_evs(game):
	set_up_party(game, mew_item=None)
	set_exp_all(game, True)
	lines, gained, rest_of_team, base, level = win_battle(game)
	assert lines == {"MEWTWO": share(base, level)}, lines
	pool = share(base, level, 2)  # Lanturn and Kingdra; Mew, at level 100, isn't counted
	assert (gained[LANTURN], gained[KINGDRA]) == (pool, pool), (gained, pool)
	assert gained[MEW] == 0
	assert sum(evs(game, MEW)) > 0


def test_exp_all_no_rest_of_team_line_when_all_the_rest_are_level_100(game):
	set_up_party(game, mew_item=None, pool=())
	set_exp_all(game, True)
	lines, gained, rest_of_team, base, level = win_battle(game)
	assert lines == {"MEWTWO": share(base, level)}, lines
	assert rest_of_team == 0
	for slot in (MEW, LANTURN, KINGDRA):
		assert gained[slot] == 0, NAMES[slot]
		assert sum(evs(game, slot)) > 0, "%s should gain EVs" % NAMES[slot]


def test_exp_all_traded_and_lucky_egg_boosts_apply_to_pool_shares(game):
	set_up_party(game)
	length = mon_length(game)
	game.poke("wPartyMon1ID", game.peek("wPlayerID") ^ 0xff, LANTURN * length)  # traded
	set_party_field(game, KINGDRA, "Item", A.item_id(game, "LUCKY_EGG"))
	set_exp_all(game, True)
	lines, gained, rest_of_team, base, level = win_battle(game)
	pool = share(base, level, 2)
	assert (gained[LANTURN], gained[KINGDRA]) == (boost(pool), boost(pool)), (gained, pool)


def test_with_exp_all_off_the_exp_share_works_as_before(game):
	set_up_party(game, pool=())
	set_exp_all(game, False)
	lines, gained, rest_of_team, base, level = win_battle(game)
	# The Exp. Share halves the enemy's base experience: the fighter gets one half, the holder the other
	half = share(base, level, 2)
	assert lines == {"MEWTWO": half, "MEW": half}, (lines, half)
	assert rest_of_team == 0
	for slot in (LANTURN, KINGDRA, DITTO, AMPHAROS):
		assert sum(evs(game, slot)) == 0, NAMES[slot]


def test_with_exp_all_off_fighters_split_the_experience(game):
	set_up_party(game, mew_item=None, pool=())
	set_exp_all(game, False)
	lines, gained, rest_of_team, base, level = win_battle(game, fighters=(MEWTWO, MEW))
	split = share(base, level, 2)
	assert lines == {"MEWTWO": split, "MEW": split}, (lines, split)


def test_the_option_is_saved_with_the_others(game):
	"""The save keeps wOptions to wOptionsEnd, which wOptions2 sits inside."""
	start, end = game._address("wOptions")[1], game._address("wOptionsEnd")[1]
	assert start <= game._address("wOptions2")[1] < end


def test_exp_all_sits_under_battle_style_and_turns_on(game):
	from test_auto_run import cursor_label, move, open_options
	open_options(game)
	move(game, "down", 3)
	assert cursor_label(game) == "EXP. ALL"
	lines = game.screen_lines()
	row = next(i for i, line in enumerate(lines) if "EXP. ALL" in line)
	assert "BATTLE STYLE" in lines[row - 2], "it should come right after BATTLE STYLE"
	assert lines[row + 1][11:14] == "OFF"

	move(game, "right")
	assert game.peek("wOptions2") & exp_all_bit()
	assert game.screen_lines()[row + 1][11:14] == "ON "
	move(game, "left")
	assert not game.peek("wOptions2") & exp_all_bit()
