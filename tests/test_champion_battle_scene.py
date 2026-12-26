"""Champion battles always show the move animations: with them turned off in the options,
CheckBattleScene still answers "on" in Lance's battle and in the Open League's champion seat, but not
in an Elite Four seat. The option itself never changes, and the marker is gone after the battle."""

import pytest

from harness import constants
from harness.alt_shiny import _table_id
from harness.forms import take_radio_items, wait_for_battle_menu, wait_until

BATTLE_SCENE = 1 << 7 # wOptions: move animations off
PARTYMON_STRUCT_LENGTH = 0x30
NUM_MOVES = 4
SCENE_NOOP = 1 # the room's second scene: the door already locked


def move_id(game, name):
	index = constants._consts(constants.ROOT / "constants" / "move_constants.asm")[name]
	return _table_id(game, "wMoveIndexTable", index)


class SceneChecks:
	"""Counts CheckBattleScene's answers while hooked: each call, and each that lands on .off."""

	def __init__(self, game):
		self.game = game
		self.calls = self.offs = 0
		self.hooks = [game.pyboy.symbol_lookup(name) for name in ("CheckBattleScene", "CheckBattleScene.off")]
		game.pyboy.hook_register(*self.hooks[0], self._call, None)
		game.pyboy.hook_register(*self.hooks[1], self._off, None)

	def _call(self, _):
		self.calls += 1

	def _off(self, _):
		self.offs += 1

	def close(self):
		for hook in self.hooks:
			self.game.pyboy.hook_deregister(*hook)


def win_the_battle(game):
	"""The enemy's other Pokémon fainted and the one out on 1 HP; the lead knows only SWIFT."""
	for slot in range(1, game.peek("wOTPartyCount")):
		game.poke("wOTPartyMon1HP", 0, slot * PARTYMON_STRUCT_LENGTH)
		game.poke("wOTPartyMon1HP", 0, slot * PARTYMON_STRUCT_LENGTH + 1)
	game.poke("wEnemyMonHP", 0)
	game.poke("wEnemyMonHP", 1, 1)
	for mon, move in (("wBattleMon", "SWIFT"), ("wEnemyMon", "SPLASH")):
		known = move_id(game, move)
		for slot in range(NUM_MOVES):
			game.poke(mon + "Moves", known if slot == 0 else 0, slot)
			game.poke(mon + "PP", 10 if slot == 0 else 0, slot)
	game.choose("FIGHT")
	game.wait(30)
	game.choose("SWIFT")
	for _ in range(300):
		if not game.peek("wBattleMode"):
			return
		game.press("a")
	raise AssertionError("the battle never ended. The screen:\n" + game.screen_text())


def fight(game, start):
	"""Animations off; `start()` walks into the battle, which is won in one SWIFT. Returns whether
	CheckBattleScene said "on" through the turn, and checks the marker and the option after it."""
	take_radio_items(game)
	options = game.peek("wOptions") | BATTLE_SCENE
	game.poke("wOptions", options)
	start()
	for _ in range(60):
		if game.peek("wBattleMode"):
			break
		game.press("a")
	wait_until(game, lambda: game.peek("wBattleMode") == 2, "the trainer battle")
	wait_for_battle_menu(game)
	checks = SceneChecks(game)
	try:
		win_the_battle(game)
	finally:
		checks.close()
	assert checks.calls, "SWIFT's animation should have asked"
	game.wait(60)
	assert game.peek("wChampionBattle") == 0
	assert game.peek("wOptions") == options
	assert checks.offs in (0, checks.calls), "every answer the same"
	return checks.offs == 0


def lances_room(game, open_league):
	def start():
		game.set_event_flag("EVENT_OPEN_LEAGUE_STARTED", open_league)
		game.poke("wLancesRoomSceneID", SCENE_NOOP)
		game.warp("LANCES_ROOM", 4, 6)
		game.step("up") # onto the coord event before Lance
	return start


@pytest.mark.parametrize("open_league", [False, True], ids=["first_round", "open_league_champion_seat"])
def test_champion_battles_show_animations(game, open_league):
	assert fight(game, lances_room(game, open_league))


def test_an_elite_four_seat_keeps_the_option(game):
	def start():
		game.set_event_flag("EVENT_OPEN_LEAGUE_STARTED")
		game.poke("wWillsRoomSceneID", SCENE_NOOP)
		game.warp("WILLS_ROOM", 5, 8)
		game.press("up")
		game.press("a")
	assert not fight(game, start)
