"""A phone trainer's rematch party follows the story, not how many times you've beaten them.

Each rematch script checks its story gates from the latest down (Kanto's power back, the Elite Four
beaten, the Radio Tower cleared, fly points reached, ...) and loads the party of the first one that's
open. They once also kept a count of rematches won, and loaded the party after the last one won, so a
player who first rematched late in the game still met the earliest party. The counts' bytes are still
in WRAM, unused, so the save's event flags after them stay where they were (test_old_saves loads
older saves).

Three trainers stand for them all: Camper Todd on Route 34, Bird Keeper Jose on Route 27, whose
parties aren't in tier order (JOSE2 first, then JOSE1, then JOSE3), and Sailor Huey in the Olivine
Lighthouse, whose last tier gives a Protein after the battle."""

import re

import pytest

from harness import alt_shiny as A
from harness import constants, data
from harness.forms import press_until, take_radio_items, wait_for_battle_menu

KANTO = "EVENT_RESTORED_POWER_TO_KANTO"
E4 = "EVENT_BEAT_ELITE_FOUR"
RADIO_TOWER = "EVENT_CLEARED_RADIO_TOWER"
CIANWOOD = "ENGINE_FLYPOINT_CIANWOOD"
BLACKTHORN = "ENGINE_FLYPOINT_BLACKTHORN"

# name: (class, map, where to stand, which way to face, beaten event, ready flag, its gates from the
# first tier's up, its parties from the first tier's up)
TRAINERS = {
	"todd": ("CAMPER", "ROUTE_34", (12, 7), "right", "EVENT_BEAT_CAMPER_TODD",
		"ENGINE_TODD_READY_FOR_REMATCH", [CIANWOOD, BLACKTHORN, E4, KANTO],
		["TODD1", "TODD2", "TODD3", "TODD4", "TODD5"]),
	"jose": ("BIRD_KEEPER", "ROUTE_27", (59, 13), "left", "EVENT_BEAT_BIRD_KEEPER_JOSE2",
		"ENGINE_JOSE_READY_FOR_REMATCH", [E4, KANTO], ["JOSE2", "JOSE1", "JOSE3"]),
	"huey": ("SAILOR", "OLIVINE_LIGHTHOUSE_2F", (10, 3), "left", "EVENT_BEAT_SAILOR_HUEY",
		"ENGINE_HUEY_READY_FOR_REMATCH", [RADIO_TOWER, E4, KANTO], ["HUEY1", "HUEY2", "HUEY3", "HUEY4"]),
}

CASES = [(name, tier) for name, trainer in TRAINERS.items() for tier in range(len(trainer[7]))]


def test_no_script_counts_rematches():
	for path in data.asm_files("maps/*.asm") + data.asm_files("engine/**/*.asm"):
		assert "FightCount" not in data.read(path), path


def test_no_rematch_counter_is_left_in_wram():
	assert not re.search(r"^w\w+FightCount::", data.read("ram/wram.asm"), re.M)


@pytest.mark.parametrize("name", TRAINERS)
def test_each_tier_is_loaded_by_the_script(name):
	"""The table above matches the map: its gates and parties, from the top down."""
	cls, map_name, *_, gates, parties = TRAINERS[name]
	stem = {const: stem for stem, const in data.map_constants_by_file().items()}[map_name]
	text = data.read("maps/%s.asm" % stem)
	for gate in gates:
		assert re.search(r"check(event|flag) %s\b" % gate, text), gate
	for party in parties:
		assert re.search(r"\b%s, %s\b" % (cls, party), text), party


def engine_flags():
	return constants._consts(constants.ROOT / "constants" / "engine_flags.asm")


def set_engine_flag(game, name, value=True):
	"""Set or clear an ENGINE_* flag through its EngineFlags row: the address in WRAM bank 1 and the
	bit."""
	bank, table = game._address("EngineFlags")
	row = table + 3 * engine_flags()[name]
	low, high, mask = (game.pyboy.memory[bank, row + i] for i in range(3))
	address = high << 8 | low
	old = game._read(1, address)
	game._write(1, address, old | mask if value else old & ~mask)


def set_gate(game, name, value):
	if name.startswith("ENGINE_"):
		set_engine_flag(game, name, value)
	else:
		game.set_event_flag(name, value)


def start_rematch(game, name, tier):
	"""Ready a rematch with the gates up to `tier` open and the rest shut, talk to the trainer, and
	return the party loaded as (class, trainer)."""
	_, map_name, spot, facing, beaten, ready, gates, _ = TRAINERS[name]
	game.set_event_flag(beaten)
	set_engine_flag(game, ready)
	for number, gate in enumerate(gates, 1): # the test's start has some of them open already
		set_gate(game, gate, number <= tier)
	game.warp(map_name, *spot)
	game.press(facing, after=10)
	game.press("a")
	press_until(game, lambda: game.peek("wBattleMode") == 2, "the rematch with %s" % name)
	return game.peek("wOtherTrainerClass"), game.peek("wOtherTrainerID")


def ids(name, tier):
	cls, *_, parties = TRAINERS[name]
	classes = data.trainer_classes()
	return [name for name, _ in classes].index(cls), dict(classes)[cls][parties[tier]]


@pytest.mark.parametrize("name, tier", CASES, ids=["%s-%d" % case for case in CASES])
def test_the_gates_alone_choose_the_party(game, name, tier):
	"""With no rematch ever won, the highest gate open picks the party."""
	take_radio_items(game) # a party to battle with
	assert start_rematch(game, name, tier) == ids(name, tier)


def win_trainer_battle(game):
	"""Leave the trainer one Pokémon on 1 HP and knock it out with Swift, then press through to the
	end of the script."""
	wait_for_battle_menu(game)
	game.poke("wOTPartyCount", 1)
	swift = A._table_id(game, "wMoveIndexTable",
		constants._consts(constants.ROOT / "constants" / "move_constants.asm")["SWIFT"])
	for slot in range(4):
		game.poke("wBattleMonMoves", swift if slot == 0 else 0, slot)
		game.poke("wBattleMonPP", 10 if slot == 0 else 0, slot)
	game.poke("wEnemyMonHP", 0)
	game.poke("wEnemyMonHP", 1, 1)
	game.choose("FIGHT")
	game.wait(30)
	game.choose("SWIFT")
	for _ in range(200):
		if game.peek("wBattleMode") == 0 and game.peek("wScriptRunning") == 0:
			return
		game.press("a", after=20)
	raise AssertionError("the battle never ended. The screen:\n" + game.screen_text())


def test_winning_a_rematch_doesnt_move_the_next_one_up(game):
	"""Beating Todd's first rematch party, the next rematch at the same point in the story is the
	same party again."""
	take_radio_items(game)
	assert start_rematch(game, "todd", 1) == ids("todd", 1)
	win_trainer_battle(game)
	assert start_rematch(game, "todd", 1) == ids("todd", 1)
