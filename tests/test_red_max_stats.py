"""RED on Mt. Silver has the best team there can be: every DV 15 and 252 EVs in every stat, counted
in the stats his Pokémon fight with. A trainer's Pokémon otherwise have no EVs."""

import re

import pytest

from harness import constants, data
from harness.alt_shiny import call
from harness.forms import ot_party_field, take_radio_items, wait_for_battle_menu, wait_until

STATS = ("MaxHP", "Attack", "Defense", "Speed", "SpclAtk", "SpclDef")
TEAM_SIZE = 6


def red_party():
	return data.party(data.parties(), "RED", "RED1")["mons"]


def level(mon):
	return int(re.search(r"\d+", str(mon["level"])).group())


def expected_stats(species, level, dv, ev):
	text = data.read("data/pokemon/base_stats/%s.asm" % species.lower())
	base = [int(n) for n in re.search(r"^\tdb +(\d+(?:, *\d+){5})$", text, re.M).group(1).split(",")]
	stats = [((b + dv) * 2 + ev // 4) * level // 100 + 5 for b in base]
	stats[0] += level + 5
	return stats


def name_at(game, symbol, offset=0):
	charmap = constants.charmap()
	name = ""
	for i in range(11):
		byte = game.peek(symbol, offset + i)
		if byte == 0x50: # "@"
			break
		name += charmap[byte]
	return name


def word(game, symbol):
	return game.peek(symbol) << 8 | game.peek(symbol, 1)


def test_reds_team_fights_with_max_dvs_and_evs(game):
	game.set_event_flag("EVENT_RED_IN_MT_SILVER", False)
	take_radio_items(game)
	x, y = map(int, re.search(r"object_event +(\d+), +(\d+),", data.read("maps/SilverCaveRoom3.asm")).groups())
	game.warp("SILVER_CAVE_ROOM_3", x, y + 1)
	game.press("up")
	for _ in range(60):
		if game.peek("wBattleMode"):
			break
		game.press("a")
	wait_until(game, lambda: game.peek("wBattleMode") == 2, "RED's battle")
	wait_for_battle_menu(game)

	party = red_party()
	assert game.peek("wOTPartyCount") == len(party) == TEAM_SIZE
	for slot, mon in enumerate(party):
		if slot:
			# As when he sends it out
			game.poke("wCurPartyMon", slot)
			game.poke("wTempEnemyMonSpecies", ot_party_field(game, slot, "Species"))
			call(game, "LoadEnemyMon")
		want = expected_stats(mon["species"], level(mon), 15, 252)
		assert [ot_party_field(game, slot, s + "EV") for s in ("HP", "Atk", "Def", "Spd", "SpclAtk", "SpclDef")] == [252] * 6
		assert [word(game, "wEnemyMon" + stat) for stat in STATS] == want, mon["species"]
		assert word(game, "wEnemyMonHP") == want[0]
		assert game.peek("wEnemyMonDVs") == game.peek("wEnemyMonDVs", 1) == 0xff
		assert game.peek("wEnemyMonLevel") == level(mon)
		assert name_at(game, "wEnemyMonNickname") == mon["species"]


@pytest.mark.parametrize("trainer_class, trainer", [("CHAMPION", "LANCE"), ("BLUE", "BLUE1")])
def test_other_trainers_still_have_no_evs(game, trainer_class, trainer):
	classes = [name for name, _ in data.trainer_classes()]
	game.poke("wOtherTrainerClass", classes.index(trainer_class))
	game.poke("wOtherTrainerID", dict(data.trainer_classes())[trainer_class][trainer])
	call(game, "ReadTrainerParty")
	assert game.peek("wOTPartyCount")
	for slot in range(game.peek("wOTPartyCount")):
		assert ot_party_field(game, slot, "HPEV") == ot_party_field(game, slot, "SpdEV") == 0
