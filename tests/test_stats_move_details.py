"""The STATS moves page's move details, which replace the party menu's MOVES.

A on the moves page puts a cursor on the moves, and the top half shows the move under it: its type,
power (ATK), accuracy (ACC, a percent; --- for a move that never misses) and description. A party
Pokémon outside battle and link can reorder its moves there: A marks a move and A on another swaps
them, moves and PP. B drops the mark, or puts the page back as it was."""

import re

import pytest

from harness import alt_shiny as A
from harness import constants
from harness import followers as F
from harness.forms import wait_until
from test_caught_ball import open_stats
from test_older_amber import set_moves, set_party_field_at

MOVES_ASM = (constants.ROOT / "data" / "moves" / "moves.asm").read_text(encoding="utf-8")
MOVE_LINE = re.compile(r"^\tmove (\w+),\s*(\d+),\s*(\w+),\s*(\d+),\s*(\d+),\s*(\d+)\s*;(\w+)", re.M)
MOVES = {m[6]: {"effect": m[0], "power": int(m[1]), "type": m[2], "accuracy": int(m[3]), "pp": int(m[4])}
	for m in MOVE_LINE.findall(MOVES_ASM)}
PARTYMON, BOXMON = 0, 2
MEWTWO_SLOT = 0


def to_the_town(game, *moves):
	F.take_radio_items(game)
	game.poke("wRepelEffect", 250)
	game.warp("NEW_BARK_TOWN", 5, 7)
	set_moves(game, MEWTWO_SLOT, *moves)
	for i, name in enumerate(moves):
		set_party_field_at(game, MEWTWO_SLOT, "PP", i, MOVES[name]["pp"] - i)


def party_moves_and_pp(game):
	length = game._address("wPartyMon2")[1] - game._address("wPartyMon1")[1]
	return (game.peek("wPartyMon1Moves", MEWTWO_SLOT * length, 4),
		game.peek("wPartyMon1PP", MEWTWO_SLOT * length, 4))


GREEN_PAGE, STAT_PAGE_MASK = 2, 0x07
STATS_JOYPAD = 6 # StatsScreenPointerTable's MonStatsJoypad


def on_page(game, page):
	return (game.peek("wStatsScreenFlags") & STAT_PAGE_MASK) == page and game.peek("wJumptableIndex") == STATS_JOYPAD


def open_details(game):
	open_stats(game)
	wait_until(game, lambda: game.peek("wJumptableIndex") == STATS_JOYPAD, "the stats screen", timeout=600)
	game.press("right", after=10) # the moves page
	wait_until(game, lambda: on_page(game, GREEN_PAGE), "the moves page", timeout=600)
	game.press("a", hold=6, after=30)
	wait_until(game, lambda: "TYPE/" in game.screen_text(), "the move details", timeout=300)


def top_half(game):
	return "\n".join(game.screen_lines()[0:7])


def expected_numbers(name):
	move = MOVES[name]
	power = "---" if move["power"] < 2 else str(move["power"])
	accuracy = "---" if move["effect"] == "EFFECT_ALWAYS_HIT" else str(move["accuracy"])
	return power, accuracy


def type_name(move_type):
	return {"PSYCHIC_TYPE": "PSYCHIC"}.get(move_type, move_type)


@pytest.mark.parametrize("moves", [
	("TACKLE", "GROWL", "SWIFT", "HYPNOSIS"),
	("THUNDERBOLT", "TACKLE"),
])
def test_each_moves_details(game, moves):
	to_the_town(game, *moves)
	open_details(game)
	for i, name in enumerate(moves):
		if i:
			game.press("down", hold=6, after=30)
		text = top_half(game)
		power, accuracy = expected_numbers(name)
		assert "TYPE/" + type_name(MOVES[name]["type"]) in text.replace(" ", ""), text
		assert re.search(r"ATK/\s*%s\s+ACC/\s*%s" % (re.escape(power), re.escape(accuracy)), text), text
	game.press("down", hold=6, after=30) # past the last move: stays
	assert expected_numbers(moves[-1])[1] in top_half(game)


def test_a_marks_and_a_swaps_moves_and_pp(game):
	to_the_town(game, "TACKLE", "GROWL", "SWIFT")
	before_moves, before_pp = party_moves_and_pp(game)
	open_details(game)
	game.press("a", hold=6, after=30) # mark TACKLE
	assert "▷" in game.screen_lines()[10] or "▶" in game.screen_lines()[10]
	game.press("down", hold=6, after=30)
	game.press("down", hold=6, after=30)
	game.press("a", after=120) # swap with SWIFT
	moves, pp = party_moves_and_pp(game)
	assert moves == [before_moves[2], before_moves[1], before_moves[0], before_moves[3]]
	assert pp == [before_pp[2], before_pp[1], before_pp[0], before_pp[3]]
	assert "SWIFT" in game.screen_lines()[10] and "TACKLE" in game.screen_lines()[14]


def test_b_drops_the_mark_then_puts_the_page_back(game):
	to_the_town(game, "TACKLE", "GROWL")
	before = party_moves_and_pp(game)
	open_details(game)
	game.press("a", hold=6, after=30) # mark
	game.press("b", hold=6, after=30) # drop the mark: still in the details
	assert "TYPE/" in game.screen_text()
	game.press("down", hold=6, after=30)
	game.press("a", hold=6, after=30) # a new mark, on GROWL
	game.press("b", hold=6, after=30)
	game.press("b", after=60) # leave
	assert "TYPE/" not in game.screen_text()
	assert "MEWTWO" in top_half(game)
	assert party_moves_and_pp(game) == before


def test_b_on_the_page_still_leaves_stats(game):
	to_the_town(game, "TACKLE")
	open_details(game)
	game.press("b", after=60)
	game.press("b", after=120)
	wait_until(game, lambda: "Choose a" in game.screen_text(), "the party menu", timeout=600)


@pytest.mark.parametrize("mon_type,battle,link,can", [
	(PARTYMON, 0, 0, True),
	(BOXMON, 0, 0, False),
	(PARTYMON, 1, 0, False),
	(PARTYMON, 0, 1, False),
])
def test_who_can_reorder(game, mon_type, battle, link, can):
	game.poke("wMonType", mon_type)
	game.poke("wBattleMode", battle)
	game.poke("wLinkMode", link)
	zero = A.call(game, "StatsScreen_CanReorderMoves")["f"] & 0x80
	game.poke("wBattleMode", 0)
	game.poke("wLinkMode", 0)
	assert bool(zero) == can


def test_every_accuracy_reads_as_its_percent(game):
	for percent in sorted({move["accuracy"] for move in MOVES.values()}):
		stored = percent * 0xff // 100
		assert A.call(game, "StatsScreen_AccuracyPercent", a=stored)["a"] == percent, percent


def top_rows(game, bank):
	"""The BG map's top seven rows in VRAM: tile ids (bank 0) or attributes (bank 1)."""
	return [game.pyboy.memory[bank, 0x9800 + row * 32 + col] for row in range(7) for col in range(20)]


VRAM_BANK_1 = 0x08


def test_the_details_text_reads_its_tiles_from_bank_0(game):
	"""Regression: A while the pic was still animating left its box on VRAM bank 1, and the details'
	text there was drawn from that bank's tiles, blank or wrong, so the first columns looked cut off."""
	to_the_town(game, "SUBSTITUTE", "STRING_SHOT")
	open_details(game) # A as soon as the moves page is up, mid-animation
	for _ in range(60):
		game.wait(1)
		assert not any(a & VRAM_BANK_1 for a in top_rows(game, 1))
	game.press("b", after=60)
	assert "TYPE/" not in game.screen_text()
	game.wait(120)
	assert top_rows(game, 0) == [game.peek("wTilemap", i) for i in range(7 * 20)]
	assert top_rows(game, 1) == [game.peek("wAttrmap", i) for i in range(7 * 20)]
