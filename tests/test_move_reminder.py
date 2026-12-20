"""The Move Reminder in Blackthorn (the old Move Deleter's house): he teaches a party mon, for free, a
level-up move it has reached and doesn't know, its own species' or an earlier evolution's, each
once. Egg, TM/HM and tutor moves are never offered."""

import re
from functools import lru_cache

import pytest

from harness import alt_shiny as A
from harness import constants
from test_older_amber import give_mon, money, move_index, party_moves, read_through, set_money, set_moves

HOUSE = "MOVE_REMINDERS_HOUSE"
BELOW_HIM = (2, 4) # he stands at (2, 3), facing down
MAX_MOVES = 40 # MAX_MOVE_REMINDER_MOVES
EGG = 0xfd


@lru_cache(maxsize=None)
def species_consts():
	return constants._consts(constants.ROOT / "constants" / "pokemon_constants.asm")


@lru_cache(maxsize=None)
def evos_attacks():
	"""Each species index's (evolution targets, [(level, move)]), from the data files."""
	rows, order = {}, []
	for name in ("kanto", "johto"):
		text = (constants.ROOT / "data" / "pokemon" / ("evos_attacks_%s.asm" % name)).read_text(encoding="utf-8")
		order += re.findall(r"^\s*dw (\w+)EvosAttacks\b", text, re.M)
		label = part = None
		for line in text.splitlines():
			code = line.split(";")[0].strip()
			found = re.match(r"^\s*(\w+)EvosAttacks:", line)
			if found:
				label, part = found.group(1), "evos"
				rows[label] = ([], [])
			elif label is None or part is None or not code:
				continue
			elif code == "db 0":
				part = "moves" if part == "evos" else None
			elif part == "evos":
				rows[label][0].append(code.split(",")[-1].strip())
			else:
				level, move = re.match(r"dbw (\d+), (\w+)", code).groups()
				rows[label][1].append((int(level), move))
	consts = species_consts()
	data = {}
	for index, label in enumerate(order, 1):
		targets, moves = rows[label]
		data[index] = ([consts[t] for t in targets], moves)
	return data


def pre_evolution(index):
	found = [s for s, (targets, _) in evos_attacks().items() if index in targets]
	assert len(found) <= 1, "more than one species evolves into %d" % index
	return found[0] if found else None


def expected(species, level, known=()):
	"""The reminder's list: own moves then each earlier stage's, reached, unknown, each once."""
	moves = []
	index = species_consts()[species] if isinstance(species, str) else species
	while index:
		for at, move in evos_attacks()[index][1]:
			if at <= level and move not in known and move not in moves:
				moves.append(move)
		index = pre_evolution(index)
	return moves[:MAX_MOVES]


def setup_mon(game, species, level, *known):
	"""Party slot 0 becomes `species` at `level` knowing `known`, picked as wCurPartyMon."""
	game.poke("wPartyMon1Species", A.species_id(game, species))
	game.poke("wPartySpecies", A.species_id(game, species))
	game.poke("wPartyMon1Level", level)
	set_moves(game, 0, *known)
	game.poke("wCurPartyMon", 0)


def reminder_list(game):
	count = game.peek("wMoveReminderMoveCount")
	if not count:
		return []
	assert list(game.peek("wMoveReminderMoves", 0, count + 1)) == list(range(count)) + [0xff], \
		"ScrollingMenu's list should be the places 0 to count - 1, then -1"
	raw = game.peek("wMoveReminderMoveIndexes", 0, count * 2)
	return [raw[i] | raw[i + 1] << 8 for i in range(0, count * 2, 2)]


def build(game, species, level, *known):
	setup_mon(game, species, level, *known)
	A.call(game, "BuildMoveReminderList")
	return reminder_list(game)


def indexes(names):
	return [move_index(name) for name in names]


# --- The list

def test_its_own_moves_up_to_its_level_minus_the_known(game):
	known = ("TACKLE", "GROWL")
	assert build(game, "BULBASAUR", 20, *known) == indexes(expected("BULBASAUR", 20, known))
	got = build(game, "BULBASAUR", 20, *known)
	assert move_index("TACKLE") not in got and move_index("GROWL") not in got


def test_nothing_above_its_level(game):
	got = build(game, "PIKACHU", 10)
	levels = {move: at for at, move in evos_attacks()[species_consts()["PIKACHU"]][1]}
	assert move_index("QUICK_ATTACK") not in got, "Pikachu learns Quick Attack at %d" % levels["QUICK_ATTACK"]
	assert move_index("SWEET_KISS") not in got, "Pichu learns Sweet Kiss at 11: not yet at 10"


def test_an_evolved_mon_gets_its_earlier_stages_moves(game):
	got = build(game, "PIKACHU", 20, "THUNDERSHOCK")
	assert move_index("CHARM") in got and move_index("SWEET_KISS") in got, "Pichu's moves"
	assert got == indexes(expected("PIKACHU", 20, ("THUNDERSHOCK",)))


def test_three_stages_back_to_the_first(game):
	got = build(game, "RAICHU", 30)
	assert got == indexes(expected("RAICHU", 30))
	assert move_index("CHARM") in got, "Raichu reaches back past Pikachu to Pichu"


@pytest.mark.parametrize("species, level", [
	("BELLOSSOM", 40), # a split line: Gloom becomes Vileplume or Bellossom
	("VILEPLUME", 40),
	("HITMONTOP", 40), # a baby's split line
	("TOGETIC", 30), # a baby
	("ESPEON", 40), # Eevee's split
	("STEELIX", 50), # a trade evolution
	("FLAREON", 100), # the longest list
	("MEW", 100), # no earlier stage
])
def test_lines_find_the_right_earlier_stage(game, species, level):
	assert build(game, species, level) == indexes(expected(species, level))


def test_a_move_two_stages_learn_is_listed_once(game):
	got = build(game, "PIKACHU", 20)
	assert got.count(move_index("THUNDERSHOCK")) == 1, "Pichu and Pikachu both learn Thundershock"
	assert len(got) == len(set(got))


def test_only_level_up_moves(game):
	got = set(build(game, "PIKACHU", 100))
	learnset = set()
	index = species_consts()["PIKACHU"]
	while index:
		learnset |= {move_index(move) for _, move in evos_attacks()[index][1]}
		index = pre_evolution(index)
	assert got <= learnset, "only moves from the line's level-up lists"
	# Pichu's egg moves and Pikachu's TM moves aren't level-up moves of either
	for move in ("REVERSAL", "BIDE", "PRESENT", "THUNDERPUNCH", "SURF", "FLY", "IRON_TAIL"):
		assert move_index(move) not in got, move


def test_the_list_stays_within_the_cap_for_every_species():
	consts = species_consts()
	worst = max((len(expected(index, 100)), name) for name, index in consts.items()
		if index in evos_attacks() and name.isupper() and not name.startswith("NUM_"))
	assert worst[0] <= MAX_MOVES, "%s reaches %d moves" % worst[::-1]


# --- Talking to him

def to_him(game):
	"""Talk to him and read his intro up to its yes/no."""
	game.warp(HOUSE, *BELOW_HIM)
	game.press("up")
	game.press("a")
	for _ in range(30):
		game.wait(20)
		if "YES" in game.screen_text():
			return
		game.press("a")
	raise AssertionError("his intro never asked. The screen:\n" + game.screen_text())


def pick_mon(game, name):
	game.choose("YES")
	game.wait_for_text("Which") # "Which #MON?", then the party menu
	for _ in range(20):
		game.wait(20)
		if "Which" not in game.screen_text():
			break
		game.press("a")
	else:
		raise AssertionError("the party menu never opened. The screen:\n" + game.screen_text())
	game.wait(30)
	game.choose(name)


def choose_move(game, name):
	"""Scroll his list down to `name` and pick it."""
	game.wait_for_text("then?")
	for _ in range(MAX_MOVES):
		game.wait(10)
		if re.search(r"(?<![A-Za-z])%s(?![A-Za-z])" % name, game.screen_text()):
			game.choose(name)
			return
		game.press("down", after=10)
	raise AssertionError("%s isn't in his list. The screen:\n%s" % (name, game.screen_text()))


def test_he_teaches_an_earlier_stages_move_for_free(game):
	slot = give_mon(game, "PIKACHU", 0, "P", level=20)
	set_moves(game, slot, "THUNDERSHOCK")
	set_money(game, 12345)
	to_him(game)
	pick_mon(game, "P")
	game.wait_for_text("then?")
	game.press("a")
	choose_move(game, "CHARM")
	game.wait_for_text("CHARM?")
	game.choose("YES")
	said = read_through(game)
	assert "learned" in said
	assert party_moves(game, slot) == indexes(["THUNDERSHOCK", "CHARM"]) + [0, 0]
	assert money(game) == 12345, "reminding is free"


def test_with_four_moves_he_asks_which_to_forget_and_no_keeps_them(game):
	slot = give_mon(game, "PIKACHU", 0, "P", level=20)
	set_moves(game, slot, "THUNDERSHOCK", "GROWL", "TAIL_WHIP", "THUNDER_WAVE")
	to_him(game)
	pick_mon(game, "P")
	game.wait_for_text("then?")
	game.press("a")
	choose_move(game, "CHARM")
	game.wait_for_text("CHARM?")
	game.choose("YES")
	for _ in range(20):
		game.wait(20)
		if "make room" in game.screen_text() and "YES" in game.screen_text():
			break
		game.press("a")
	else:
		raise AssertionError("no forget prompt. The screen:\n" + game.screen_text())
	game.choose("NO")
	game.wait_for_text("Stop learning")
	game.choose("YES")
	read_through(game)
	assert party_moves(game, slot) == indexes(["THUNDERSHOCK", "GROWL", "TAIL_WHIP", "THUNDER_WAVE"])


PAL_BG_TEXT = 7
BG_MAP = 0x9800 # where the overworld's screen is while a text box is up


def screen_attributes(game, rows=12):
	"""The top `rows` rows' attributes, as wAttrmap holds them and as VRAM has them."""
	vram = [[game.pyboy.memory[1, BG_MAP + row * 32 + col] for col in range(20)] for row in range(rows)]
	return [list(game.peek("wAttrmap", row * 20, 20)) for row in range(rows)], vram


def test_the_which_to_forget_box_has_its_colors_and_gives_the_map_its_own_back(game):
	# Over the map, the box's text colors never reached the screen, and when it closed the map
	# under it was left in the text box's palette
	slot = give_mon(game, "PIKACHU", 0, "P", level=20)
	set_moves(game, slot, "THUNDERSHOCK", "GROWL", "TAIL_WHIP", "THUNDER_WAVE")
	to_him(game)
	before = screen_attributes(game)
	pick_mon(game, "P")
	game.wait_for_text("then?")
	game.press("a")
	choose_move(game, "CHARM")
	game.wait_for_text("CHARM?")
	game.choose("YES")
	for _ in range(20):
		game.wait(20)
		if "make room" in game.screen_text() and "YES" in game.screen_text():
			break
		game.press("a")
	else:
		raise AssertionError("no forget prompt. The screen:\n" + game.screen_text())
	game.choose("YES")
	game.wait_for_text("THUNDERSHOCK")
	game.wait(30)
	_, vram = screen_attributes(game)
	box = {vram[row][col] & 7 for row in range(2, 12) for col in range(5, 20)}
	assert box == {PAL_BG_TEXT}, "the box should be in the text palette on screen, not %s" % sorted(box)
	game.press("b")
	game.wait_for_text("Stop learning")
	game.wait(30)
	attrmap, vram = screen_attributes(game)
	assert attrmap == before[0], "the map's colors under the box should come back"
	assert vram == before[1], "the map's colors under the box should come back on screen"


def sprite_tiles(game):
	"""The screen tiles (row, col) the sprites on screen cover."""
	tiles = set()
	for i in range(40):
		y, x = game.pyboy.memory[0xFE00 + i * 4], game.pyboy.memory[0xFE00 + i * 4 + 1]
		if 0 < y < 160 and 0 < x < 168:
			tiles.add(((y - 16) // 8, (x - 8) // 8))
	return tiles


def test_sprites_under_the_which_to_forget_box_hide_until_it_closes(game):
	# The player and the Reminder stayed on top of the box
	slot = give_mon(game, "PIKACHU", 0, "P", level=20)
	set_moves(game, slot, "THUNDERSHOCK", "GROWL", "TAIL_WHIP", "THUNDER_WAVE")
	to_him(game)
	before = sprite_tiles(game)
	under_the_box = {(row, col) for row in range(2, 12) for col in range(5, 20)}
	assert before & under_the_box, "the player and he should stand where the box goes"
	pick_mon(game, "P")
	game.wait_for_text("then?")
	game.press("a")
	choose_move(game, "CHARM")
	game.wait_for_text("CHARM?")
	game.choose("YES")
	for _ in range(20):
		game.wait(20)
		if "make room" in game.screen_text() and "YES" in game.screen_text():
			break
		game.press("a")
	else:
		raise AssertionError("no forget prompt. The screen:\n" + game.screen_text())
	game.choose("YES")
	game.wait_for_text("THUNDERSHOCK")
	game.wait(30)
	assert not sprite_tiles(game) & under_the_box, "sprites should hide under the box"
	game.press("b")
	game.wait_for_text("Stop learning")
	game.wait(30)
	assert sprite_tiles(game) == before, "the sprites should come back when the box closes"


def test_b_on_the_list_teaches_nothing(game):
	slot = give_mon(game, "PIKACHU", 0, "P", level=20)
	set_moves(game, slot, "THUNDERSHOCK")
	to_him(game)
	pick_mon(game, "P")
	game.wait_for_text("then?")
	game.press("a")
	game.wait_for_text("GROWL") # the list is up
	game.wait(30) # and taking input
	game.press("b")
	said = read_through(game)
	assert "Come visit me" in said
	assert party_moves(game, slot) == indexes(["THUNDERSHOCK"]) + [0, 0, 0]


def test_the_list_leaves_the_map_as_it_found_it(game):
	slot = give_mon(game, "PIKACHU", 0, "P", level=20)
	set_moves(game, slot, "THUNDERSHOCK")
	to_him(game)
	pick_mon(game, "P")
	game.wait_for_text("then?")
	game.wait(30)
	above_the_box = game.peek("wTilemap", 0, 12 * 20)
	game.press("a")
	game.wait_for_text("GROWL")
	assert game.peek("wTilemap", 0, 12 * 20) != above_the_box, "the list should be over the map"
	game.wait(30)
	game.press("b")
	game.wait_for_text("Come visit me")
	assert game.peek("wTilemap", 0, 12 * 20) == above_the_box, "the list's frame was left over the map"


def test_nothing_to_remind(game):
	slot = give_mon(game, "PIKACHU", 0, "P", level=5)
	set_moves(game, slot, "THUNDERSHOCK", "GROWL", "CHARM")
	to_him(game)
	pick_mon(game, "P")
	said = read_through(game)
	assert "no move I" in said
	assert "then?" not in said, "no list for a mon with nothing to remind"


def test_an_egg_is_refused(game):
	slot = give_mon(game, "PIKACHU", 0, "E", level=5)
	game.poke("wPartySpecies", EGG, slot)
	to_him(game)
	pick_mon(game, "E")
	said = read_through(game)
	assert "An EGG doesn" in said and "know any moves" in said # the screen reader drops the 't tile
