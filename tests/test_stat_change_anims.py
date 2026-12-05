"""Stat change animations (from Polished Crystal): after a stat rises or falls, the Pokémon it
happened to plays ANIM_STAT_UP or ANIM_STAT_DOWN, unless battle animations are off.

Each case is one turn of a wild battle (WILD MEW from the debug Super Nerd) in which both sides know
only one move. The test watches wFXAnimID through the turn for the animation, and checks the stat
stages still change as before and the turn ends normally."""

from harness import constants
from harness.alt_shiny import _table_id
from harness.forms import super_nerd_menu, take_radio_items, wait_for_battle_menu, wait_until

NUM_MOVES = 4
BASE_STAT_LEVEL = 7
ATTACK = 0
BATTLE_SCENE = 1 << 7 # wOptions: battle animations off
ANIM_STAT_UP = 0x10000 - 0x1b
ANIM_STAT_DOWN = 0x10000 - 0x1c


def move_id(game, name):
	index = constants._consts(constants.ROOT / "constants" / "move_constants.asm")[name]
	return _table_id(game, "wMoveIndexTable", index)


def anim_id(game):
	low, high = game.peek("wFXAnimID", 0, 2)
	return high << 8 | low


def one_turn(game, move, scene_off=False):
	"""Both sides know only `move`; play one turn. Returns the animation IDs seen during it."""
	take_radio_items(game)
	if scene_off:
		game.poke("wOptions", game.peek("wOptions") | BATTLE_SCENE)
	super_nerd_menu(game, "HP BATTLES", "WILD MEW")
	wait_until(game, lambda: game.peek("wBattleMode") == 1, "the wild battle")
	wait_for_battle_menu(game)

	known = move_id(game, move)
	for mon in ("wBattleMon", "wEnemyMon"):
		for slot in range(NUM_MOVES):
			game.poke(mon + "Moves", known if slot == 0 else 0, slot)
			game.poke(mon + "PP", 10 if slot == 0 else 0, slot)

	return play_turn(game, move)


def play_turn(game, move, each_frame=None):
	"""From the battle menu, use `move` and press through the turn. Returns the animation IDs seen.
	`each_frame(game)` runs at every sample, if given."""
	game.choose("FIGHT")
	game.wait(30)
	game.choose(move.replace("_", " "))
	seen = set()
	for _ in range(400):
		for _ in range(6):
			game.wait(2)
			seen.add(anim_id(game))
			if each_frame:
				each_frame(game)
		if "FIGHT" in game.screen_text() and game.peek("wBattleMode"):
			return seen
		game.press("a")
	raise AssertionError("the turn never ended. The screen:\n" + game.screen_text())


def test_swords_dance_plays_stat_up_on_both_sides(game):
	seen = one_turn(game, "SWORDS_DANCE")
	assert ANIM_STAT_UP in seen
	assert game.peek("wPlayerStatLevels", ATTACK) == BASE_STAT_LEVEL + 2
	assert game.peek("wEnemyStatLevels", ATTACK) == BASE_STAT_LEVEL + 2


def test_growl_plays_stat_down(game):
	seen = one_turn(game, "GROWL")
	assert ANIM_STAT_DOWN in seen
	assert ANIM_STAT_UP not in seen
	assert game.peek("wPlayerStatLevels", ATTACK) == BASE_STAT_LEVEL - 1
	assert game.peek("wEnemyStatLevels", ATTACK) == BASE_STAT_LEVEL - 1


PALETTE = 8 # bytes: 4 colours of 2 bytes
MON_PALETTES = 2 # PAL_BATTLE_BG_PLAYER / ENEMY, and PAL_BATTLE_OB_ENEMY / PLAYER


def mon_palettes(game):
	return (game.peek("wBGPals1", 0, MON_PALETTES * PALETTE), game.peek("wOBPals1", 0, MON_PALETTES * PALETTE))


def test_stat_colour_does_not_stick(game):
	"""The animation tints the Pokemon in its stat's colour; once the turn is over both Pokemon have
	their own colours back."""
	take_radio_items(game)
	super_nerd_menu(game, "HP BATTLES", "WILD MEW")
	wait_until(game, lambda: game.peek("wBattleMode") == 1, "the wild battle")
	wait_for_battle_menu(game)
	before = mon_palettes(game)

	known = move_id(game, "SWORDS_DANCE")
	for mon in ("wBattleMon", "wEnemyMon"):
		for slot in range(NUM_MOVES):
			game.poke(mon + "Moves", known if slot == 0 else 0, slot)
			game.poke(mon + "PP", 10 if slot == 0 else 0, slot)

	seen = play_turn(game, "SWORDS_DANCE")
	assert ANIM_STAT_UP in seen
	assert mon_palettes(game) == before


OAM_Y_OFFSET = 16
TILE = 8
ENEMY_HUD_BOTTOM = 4 * TILE # the enemy's HP box is rows 0-3
TEXT_BOX_TOP = 12 * TILE
ANIM_FRAMES = 150 # longer than two stages of the animation


def arrows_on_player_side(game, move, anim):
	"""Both sides know only `move`; play one turn. Returns the lowest and highest screen y the arrows
	cover while the player's Pokemon plays `anim`."""
	extent = [999, -1]
	done = []

	def sample(game):
		# play_turn only looks every few frames; once the animation starts, step through all of it
		if done or anim_id(game) != anim or game.peek("hBattleTurn") != 0:
			return
		done.append(True)
		for _ in range(ANIM_FRAMES):
			oam = game.peek("wShadowOAM", 0, 4 * 40)
			for y in oam[::4]:
				if 0 < y < 160:
					extent[0] = min(extent[0], y - OAM_Y_OFFSET)
					extent[1] = max(extent[1], y - OAM_Y_OFFSET + TILE)
			game.wait(1)

	take_radio_items(game)
	super_nerd_menu(game, "HP BATTLES", "WILD MEW")
	wait_until(game, lambda: game.peek("wBattleMode") == 1, "the wild battle")
	wait_for_battle_menu(game)
	known = move_id(game, move)
	for mon in ("wBattleMon", "wEnemyMon"):
		for slot in range(NUM_MOVES):
			game.poke(mon + "Moves", known if slot == 0 else 0, slot)
			game.poke(mon + "PP", 10 if slot == 0 else 0, slot)
	play_turn(game, move, sample)
	assert extent[1] >= 0, "no arrows seen on the player's side"
	return extent


def test_rising_arrows_stay_below_the_enemy_hud(game):
	"""At Polished's speed the arrows fade out over the Pokemon; twice as fast they reached the
	enemy's HP box."""
	top, _ = arrows_on_player_side(game, "SWORDS_DANCE", ANIM_STAT_UP)
	assert top >= ENEMY_HUD_BOTTOM


def test_falling_arrows_stay_above_the_text_box(game):
	_, bottom = arrows_on_player_side(game, "GROWL", ANIM_STAT_DOWN)
	assert bottom <= TEXT_BOX_TOP


def rgb(*colours):
	"""Palette bytes, as the RGB macro writes them."""
	out = []
	for r, g, b in colours:
		word = r | g << 5 | b << 10
		out += [word & 0xff, word >> 8]
	return out


RED = rgb((31, 31, 31), (31, 19, 8), (29, 9, 10), (21, 0, 7))
BLUE = rgb((31, 31, 31), (19, 26, 28), (0, 19, 29), (9, 13, 30))


def player_palettes_during(game, move, anim):
	"""Both sides know only `move`; play one turn. Returns the player's Pokemon palettes seen while
	it plays `anim`."""
	seen = set()
	done = []

	def sample(game):
		if done or anim_id(game) != anim or game.peek("hBattleTurn") != 0:
			return
		done.append(True)
		for _ in range(ANIM_FRAMES):
			seen.add(tuple(game.peek("wBGPals1", 0, PALETTE)))
			game.wait(1)

	take_radio_items(game)
	super_nerd_menu(game, "HP BATTLES", "WILD MEW")
	wait_until(game, lambda: game.peek("wBattleMode") == 1, "the wild battle")
	wait_for_battle_menu(game)
	known = move_id(game, move)
	for mon in ("wBattleMon", "wEnemyMon"):
		for slot in range(NUM_MOVES):
			game.poke(mon + "Moves", known if slot == 0 else 0, slot)
			game.poke(mon + "PP", 10 if slot == 0 else 0, slot)
	play_turn(game, move, sample)
	assert done, "the player's Pokemon never played the animation"
	return seen


def test_a_rise_tints_red(game):
	"""Coloured by direction, as from Gen 4 on: red for any stat that rises."""
	seen = player_palettes_during(game, "SWORDS_DANCE", ANIM_STAT_UP)
	assert tuple(RED) in seen
	assert tuple(BLUE) not in seen


def test_a_drop_tints_blue(game):
	seen = player_palettes_during(game, "GROWL", ANIM_STAT_DOWN)
	assert tuple(BLUE) in seen
	assert tuple(RED) not in seen


def test_no_stat_animation_with_battle_scene_off(game):
	seen = one_turn(game, "SWORDS_DANCE", scene_off=True)
	assert ANIM_STAT_UP not in seen
	assert game.peek("wPlayerStatLevels", ATTACK) == BASE_STAT_LEVEL + 2
	assert game.peek("wEnemyStatLevels", ATTACK) == BASE_STAT_LEVEL + 2


def test_debug_stat_changes_battle(game):
	"""The debug Super Nerd's STAT BATTLE: a Scientist with six mons, the first (Scyther)
	knowing only moves that raise its stats or lower yours. With the lead knowing only SPLASH, any
	stat animation in the first turn is the enemy's."""
	take_radio_items(game)
	super_nerd_menu(game, "STAT BATTLE")
	wait_until(game, lambda: game.peek("wBattleMode") == 2, "the trainer battle")
	wait_for_battle_menu(game)
	assert game.peek("wOTPartyCount") == 6

	splash = move_id(game, "SPLASH")
	for slot in range(NUM_MOVES):
		game.poke("wBattleMonMoves", splash if slot == 0 else 0, slot)
		game.poke("wBattleMonPP", 10 if slot == 0 else 0, slot)

	seen = play_turn(game, "SPLASH")
	assert seen & {ANIM_STAT_UP, ANIM_STAT_DOWN}
