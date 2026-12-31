"""The battle mon's back pic lives in VRAM bank 1 (vTiles4), so the battle screen's bank 0 tiles,
full with the enemy pic and the HUD, stay as they are. Checks the tiles, the cells that show them,
their bank bit, and that the HUD's tiles are untouched, after the send-out and after a trip to the
stats screen.

Each case is a wild battle (WILD MEW from the debug Super Nerd) with the debug party. Mewtwo's back
pic is 48x48 (6x6 tiles); a Red/Blue form's is Red/Blue's own doubled, 56x56 (7x7), and sits a tile
further left and up."""

from pathlib import Path

import pytest
from PIL import Image

from harness.alt_shiny import species_id
from harness.forms import (form_constant, set_party_field, super_nerd_menu, take_radio_items,
	wait_for_battle_menu, wait_until)

ROOT = Path(__file__).resolve().parents[1]
POKEMON_GFX = ROOT / "gfx" / "pokemon"
TILE_SIZE = 16
BACKPIC_TILE = 0x80 # BATTLE_BACKPIC_TILE
VTILES4 = 0x8800 # VRAM bank 1, BG tiles $80-$ff
VTILES2 = 0x9000 # BG tiles $00-$7f
BG_MAP = 0x9800
BG_MAP_WIDTH = 32
BG_BANK1 = 1 << 3
BATTLE_SCENE_OFF = 1 << 7 # wOptions
EXP_BAR_TILE = 0x55
NUM_EXP_BAR_TILES = 8 # the battle loads the bar's first 8 (LoadHPBar loads 9: the 9th is the stats screen's)
BACKPIC_BOX = [(x, y) for y in range(5, 12) for x in range(0, 9)] # its cells, as it slides out too
PLACES = {6: (2, 6), 7: (1, 5)} # a pic's top-left cell, by its size in tiles

# (species, form const or None for the debug party's own Mewtwo, its sprite directory)
MEWTWO = ("MEWTWO", None, POKEMON_GFX / "mewtwo")
GENGAR_RB = ("GENGAR", "GENGAR_RB_FORM", POKEMON_GFX / "gengar_rb")


def vram(game, bank, address, count):
	return [game.pyboy.memory[bank, address + i] for i in range(count)]


def bg_cell(game, bank, x, y):
	return game.pyboy.memory[bank, BG_MAP + y * BG_MAP_WIDTH + x]


def start_battle(game, lead):
	species, form, _ = lead
	take_radio_items(game)
	if form:
		mon = species_id(game, species)
		game.poke("wPartySpecies", mon)
		set_party_field(game, 0, "Species", mon)
		set_party_field(game, 0, "Form", form_constant(form))
	super_nerd_menu(game, "HP BATTLES", "WILD MEW")
	wait_until(game, lambda: game.peek("wBattleMode") == 1, "the wild battle")
	wait_for_battle_menu(game)
	game.wait(30)


def check_backpic(game, lead):
	back = (lead[2] / "back.2bpp").read_bytes()
	size = {36: 6, 49: 7}[len(back) // TILE_SIZE]
	pic_x, pic_y = PLACES[size]
	assert game.peek("wBattleBackpicInBank1") == 1
	assert game.peek("wBattleBackpicDimension") == size
	assert vram(game, 1, VTILES4, len(back)) == list(back), "the back pic's tiles in VRAM bank 1"
	for col in range(size):
		for row in range(size):
			assert bg_cell(game, 0, pic_x + col, pic_y + row) == BACKPIC_TILE + col * size + row
	for x, y in BACKPIC_BOX:
		assert bg_cell(game, 1, x, y) & BG_BANK1, "cell (%d, %d) reads from bank 1" % (x, y)
	for x, y in [(9, 8), (10, 11), (0, 4), (0, 12)]:
		assert not bg_cell(game, 1, x, y) & BG_BANK1, "cell (%d, %d) stays in bank 0" % (x, y)
	exp_bar = (ROOT / "gfx" / "battle" / "expbar.2bpp").read_bytes()[:NUM_EXP_BAR_TILES * TILE_SIZE]
	assert vram(game, 0, VTILES2 + EXP_BAR_TILE * TILE_SIZE, len(exp_bar)) == list(exp_bar), "the HUD's tiles"


@pytest.mark.parametrize("lead", [MEWTWO, GENGAR_RB], ids=["6x6", "7x7"])
def test_the_back_pic_is_in_vram_bank_1_after_the_send_out(game, lead):
	start_battle(game, lead)
	check_backpic(game, lead)


@pytest.mark.parametrize("lead", [MEWTWO, GENGAR_RB], ids=["6x6", "7x7"])
def test_the_back_pic_survives_the_stats_screen(game, lead):
	start_battle(game, lead)
	game.press("right") # PKMN, an icon rather than text
	game.press("a")
	game.wait(90)
	game.press("a")
	game.wait(30)
	game.choose("STATS")
	game.wait(120)
	game.press("b")
	game.wait(90)
	game.press("b")
	wait_until(game, lambda: "FIGHT" in game.screen_text(), "the battle menu again")
	game.wait(60)
	check_backpic(game, lead)


@pytest.mark.parametrize("form_dir", sorted(POKEMON_GFX.glob("*_rb")), ids=lambda d: d.name)
def test_red_blue_back_sprites_are_56x56_in_the_form_colours(form_dir):
	back = Image.open(form_dir / "back.png")
	front = Image.open(form_dir / "front.png")
	assert back.size == (56, 56)
	assert back.mode == "P" and front.mode == "P"
	assert max(back.tobytes()) <= 3, "only the first four palette entries"
	assert back.getpalette()[:12] == front.getpalette()[:12], "the front's four colours, in its order"


MOVE_INFO_BOX_CELLS = [(x, y) for y in range(8, 12) for x in range(0, 9)] # where it meets the pic's box


@pytest.mark.parametrize("lead", [MEWTWO, GENGAR_RB], ids=["6x6", "7x7"])
def test_the_move_menu_info_box_reads_bank_0_and_the_pic_comes_back(game, lead):
	start_battle(game, lead)
	game.press("a") # FIGHT
	wait_until(game, lambda: "TYPE/" in game.screen_text(), "the move menu's info box")
	game.wait(10)
	for x, y in MOVE_INFO_BOX_CELLS:
		assert not bg_cell(game, 1, x, y) & BG_BANK1, "info box cell (%d, %d) reads from bank 0" % (x, y)
	game.press("b")
	wait_until(game, lambda: "FIGHT" in game.screen_text(), "the battle menu again")
	game.wait(30)
	check_backpic(game, lead)


BATTLE_SCENE_CELLS = [(x, y) for y in range(0, 12) for x in range(0, 20)] # everything above the text box


@pytest.mark.parametrize("lead", [MEWTWO, GENGAR_RB], ids=["6x6", "7x7"])
def test_closing_the_move_menu_puts_back_every_cells_attributes(game, lead):
	start_battle(game, lead)
	before = {cell: bg_cell(game, 1, *cell) for cell in BATTLE_SCENE_CELLS}
	game.press("a") # FIGHT
	wait_until(game, lambda: "TYPE/" in game.screen_text(), "the move menu's info box")
	game.wait(10)
	game.press("b")
	wait_until(game, lambda: "FIGHT" in game.screen_text(), "the battle menu again")
	game.wait(30)
	changed = [(cell, before[cell], bg_cell(game, 1, *cell)) for cell in BATTLE_SCENE_CELLS
		if bg_cell(game, 1, *cell) != before[cell]]
	assert not changed, "cells whose attributes changed (cell, before, after): %r" % changed


# The battle's yes/no box ("Use next POKeMON?", "Will ... change POKeMON?") is drawn at (1,7), over
# the back pic's cells. Its tiles are in bank 0, so its cells must read from there while it's up, and
# go back to the pic's bank 1 when it closes.
YES_NO_BOX = [(x, y) for y in range(7, 12) for x in range(1, 7)]


def check_yes_no_box_reads_bank_0(game):
	for x, y in YES_NO_BOX:
		assert not bg_cell(game, 1, x, y) & BG_BANK1, "yes/no box cell (%d, %d) reads from bank 0" % (x, y)
	for x, y in BACKPIC_BOX:
		if (x, y) not in YES_NO_BOX:
			assert bg_cell(game, 1, x, y) & BG_BANK1, "cell (%d, %d) still reads from bank 1" % (x, y)


def faint_to_the_use_next_mon_box(game, lead):
	"""The lead faints to the enemy's Peck (which hits a Ghost too) and the game asks to use the next."""
	start_battle(game, lead)
	splash, peck = move_id(game, "SPLASH"), move_id(game, "PECK")
	for slot in range(4):
		game.poke("wBattleMonMoves", splash if slot == 0 else 0, slot)
		game.poke("wBattleMonPP", 10 if slot == 0 else 0, slot)
		game.poke("wEnemyMonMoves", peck if slot == 0 else 0, slot)
		game.poke("wEnemyMonPP", 10 if slot == 0 else 0, slot)
	game.poke("wBattleMonHP", 0, 0)
	game.poke("wBattleMonHP", 1, 1)
	game.press("a") # FIGHT
	wait_until(game, lambda: "TYPE/" in game.screen_text(), "the move menu")
	game.press("a", after=0)
	for _ in range(3000):
		game.wait(1)
		text = game.screen_text()
		if "YES" in text and "next" in text:
			game.wait(10)
			return
		if "\u25bc" in text: # the text's prompt
			game.press("a", after=0)
	raise AssertionError("the game never asked to use the next POKeMON. The screen:\n" + game.screen_text())


@pytest.mark.parametrize("lead", [MEWTWO, GENGAR_RB], ids=["6x6", "7x7"])
def test_the_use_next_mon_box_reads_its_tiles_from_bank_0(game, lead):
	faint_to_the_use_next_mon_box(game, lead)
	check_yes_no_box_reads_bank_0(game)


@pytest.mark.parametrize("lead", [MEWTWO, GENGAR_RB], ids=["6x6", "7x7"])
def test_closing_the_battle_yes_no_box_points_its_cells_at_bank_1_again(game, lead):
	"""Answer NO: once the box is gone, its cells are the back pic's again, reading from bank 1."""
	faint_to_the_use_next_mon_box(game, lead)
	game.press("down")
	game.press("a")
	wait_until(game, lambda: "YES" not in game.screen_text(), "the yes/no box closing")
	game.wait(2)
	for x, y in BACKPIC_BOX:
		assert bg_cell(game, 1, x, y) & BG_BANK1, "cell (%d, %d) reads from bank 1" % (x, y)


# Moves whose effect shifts screen lines first turn the other Pokemon's rows that share those lines
# into sprites, taking them off the background. A 7x7 back pic shares a tile row more with the
# enemy's pic, so each turns one row more: on the enemy's base (rows 4-6 of its pic's box at (12,0))
# and on the player's head (the top rows of the back pic's box).
BLANK_TILE = 0x7f
ENEMY_PIC_X = 12


def move_id(game, name):
	from harness import constants
	from harness.alt_shiny import _table_id
	index = constants._consts(constants.ROOT / "constants" / "move_constants.asm")[name]
	return _table_id(game, "wMoveIndexTable", index)


def cleared_rows(game, x, width, rows):
	return {y for y in rows if all(bg_cell(game, 0, x + i, y) == BLANK_TILE for i in range(width))}


def start_battle_with_moves(game, lead, move):
	"""A battle with animations on where the player knows only `move` and the enemy only Meditate,
	both at 999 HP so nobody faints."""
	start_battle(game, lead)
	game.poke("wOptions", game.peek("wOptions") & ~BATTLE_SCENE_OFF)
	mine, theirs = move_id(game, move), move_id(game, "MEDITATE")
	for slot in range(4):
		game.poke("wBattleMonMoves", mine if slot == 0 else 0, slot)
		game.poke("wBattleMonPP", 10 if slot == 0 else 0, slot)
		game.poke("wEnemyMonMoves", theirs if slot == 0 else 0, slot)
		game.poke("wEnemyMonPP", 10 if slot == 0 else 0, slot)
	for field in ("wEnemyMonHP", "wEnemyMonMaxHP", "wBattleMonHP", "wBattleMonMaxHP"):
		game.poke(field, 0x03, 0)
		game.poke(field, 0xe7, 1)


@pytest.mark.parametrize("lead, move, enemy_rows, head_rows", [
	(MEWTWO, "MEDITATE", {6}, {6}),
	(GENGAR_RB, "MEDITATE", {5, 6}, {5, 6}),
	(MEWTWO, "SPLASH", {5, 6}, {6}),
	(GENGAR_RB, "SPLASH", {4, 5, 6}, {5, 6}),
], ids=["6x6-meditate", "7x7-meditate", "6x6-splash", "7x7-splash"])
def test_line_shift_moves_take_the_shared_rows_off_the_background(game, lead, move, enemy_rows, head_rows):
	"""The player uses `move` (Meditate turns one row, Splash two); the enemy always uses Meditate,
	turning the player's head. Neither can miss, and neither hurts, so no pic blinks."""
	start_battle_with_moves(game, lead, move)
	size = 7 if lead is GENGAR_RB else 6
	x, top = PLACES[size]
	seen_enemy, seen_head, trace = set(), set(), []
	game.press("a") # FIGHT
	wait_until(game, lambda: "TYPE/" in game.screen_text(), "the move menu")
	game.press("a", after=0)
	for _ in range(1800):
		game.wait(1)
		if "\u25bc" in game.screen_text(): # the text's prompt
			game.press("a", after=0)
		enemy = cleared_rows(game, ENEMY_PIC_X, 7, range(0, 7))
		head = cleared_rows(game, x, size, range(top, top + size))
		seen_enemy |= enemy
		seen_head |= head
		trace.append((sorted(enemy), sorted(head)))
		if game.peek("wBattleMode") == 1 and "FIGHT" in game.screen_text() and seen_head and seen_enemy:
			break
	changes = [t for i, t in enumerate(trace) if i == 0 or t != trace[i - 1]]
	assert seen_enemy == enemy_rows, "the enemy's rows taken off the background: %r" % changes
	assert seen_head == head_rows, "the back pic's rows taken off the background: %r" % changes


# Battler-row sprites use the tiles just below $80; every move graphic sits lower.
FIRST_BATTLER_ROW_TILE = 0x56


@pytest.mark.parametrize("lead, rows_last", [(MEWTWO, False), (GENGAR_RB, True)], ids=["6x6", "7x7"])
def test_body_slams_hit_star_is_in_front_of_a_7x7_pics_row_sprites(game, lead, rows_last):
	"""A lower OAM slot draws in front. Beside a 7x7 back pic the enemy's three row sprites reach up
	into the hit star, so they go after every other sprite; at 6x6 they stay first, as in vanilla."""
	start_battle_with_moves(game, lead, "BODY_SLAM")
	game.press("a") # FIGHT
	wait_until(game, lambda: "TYPE/" in game.screen_text(), "the move menu")
	game.press("a", after=0)
	checked = 0
	for _ in range(600):
		game.wait(1)
		oam = game.peek("wShadowOAM", count=40 * 4)
		used = [(i, oam[i * 4 + 2]) for i in range(40) if oam[i * 4]]
		rows = [i for i, tile in used if tile >= FIRST_BATTLER_ROW_TILE]
		others = [i for i, tile in used if tile < FIRST_BATTLER_ROW_TILE]
		if rows and others:
			checked += 1
			if rows_last:
				assert max(others) < min(rows), "row sprites before a move sprite: %r" % used
			else:
				assert max(rows) < min(others), "move sprite before the row sprites: %r" % used
		elif checked:
			break
	assert checked, "never saw the hit star with the row sprites"


def obj_tile_is_blank(game, tile):
	return not any(vram(game, 0, 0x8000 + tile * 16, 16))


@pytest.mark.parametrize("lead", [MEWTWO, GENGAR_RB], ids=["6x6", "7x7"])
def test_a_7x7_pics_stand_in_rows_leave_out_blank_tiles(game, lead):
	"""Beside a 7x7 back pic, a stand-in row sprite whose tile is blank is left out (its background
	cell is cleared anyway), saving the line a sprite. Body Slam turns the enemy's bottom rows; Mew's
	have blank tiles. At 6x6 every row sprite is drawn, as in vanilla."""
	start_battle_with_moves(game, lead, "BODY_SLAM")
	game.press("a") # FIGHT
	wait_until(game, lambda: "TYPE/" in game.screen_text(), "the move menu")
	game.press("a", after=0)
	seen = 0
	for _ in range(600):
		game.wait(1)
		oam = game.peek("wShadowOAM", count=40 * 4)
		rows = [oam[i * 4 + 2] for i in range(40) if oam[i * 4] and oam[i * 4 + 2] >= FIRST_BATTLER_ROW_TILE]
		if not rows:
			if seen:
				break
			continue
		seen += 1
		first = 0x80 - (21 + 21 if lead is GENGAR_RB else 14 + 12) # the enemy's rows come first
		count = 21 if lead is GENGAR_RB else 14
		loaded = range(first, first + count)
		blank = [t for t in loaded if obj_tile_is_blank(game, t)]
		if lead is GENGAR_RB:
			assert blank, "Mew's bottom rows should have a blank tile, or this checks nothing"
			assert not set(rows) & set(blank), "blank stand-in tiles drawn: %r" % sorted(set(rows) & set(blank))
			assert len(rows) == count - len(blank)
		else:
			assert len(rows) == count, "every row sprite at 6x6: %r" % rows
	assert seen, "never saw the stand-in rows"
