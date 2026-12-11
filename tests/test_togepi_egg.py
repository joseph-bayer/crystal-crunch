"""The Togepi egg Elm's aide gives (the giveegg command, GiveEgg): it hatches in 3 step cycles, starts
plain whatever the last battle left in wEnemyMonForm, is shiny at the gift odds (1/512, then the
alternate-shiny roll), and is drawn with the Togepi egg pattern. Its icon draws in off-white and the
pattern's red (ICON_PAL_OFFWHITE).

GiveEgg's shiny roll is the first Random call it makes, so seeding the test ROM's random sequence
picks the outcome."""

from harness import alt_shiny as A
from harness import constants
from harness.data import global_constants
from harness.forms import EGG, answer_prompts, party_field, set_party_field, shorten_party, take_radio_items

STEP_BEFORE_EGG_CYCLE = 0x7f


def const(name):
	return global_constants().values[name]


def find_seed(shiny):
	"""A seed whose next two rolls make GiveEgg's egg shiny (or not)."""
	for seed in range(1, 0x10000):
		rng = A.TestRandom(seed)
		first, second = rng.next(), rng.next()
		if (first == 0 and second < const("GIFT_SHINY_NUMERATOR")) == shiny:
			return seed, rng.x
	raise AssertionError("no seed found")


def give_togepi_egg(game, seed, leftover_form=0):
	shorten_party(game, 5)
	game.poke("wDebugFlags", game.peek("wDebugFlags") & ~(1 << const("DEBUG_FIELD_F")))
	game.poke("wCurPartySpecies", A.species_id(game, "TOGEPI"))
	game.poke("wCurPartyLevel", const("EGG_LEVEL"))
	game.poke("wEnemyMonForm", leftover_form)
	game.seed_random(seed)
	A.call(game, "GiveEgg")
	assert game.peek("wPartyCount") == 6, "the egg should have joined"
	slot = 5
	assert game.peek("wPartySpecies", slot) == EGG
	return slot


def test_the_egg_hatches_in_3_step_cycles(game):
	seed, _ = find_seed(shiny=False)
	slot = give_togepi_egg(game, seed)
	assert party_field(game, slot, "Happiness") == 3


def test_the_egg_takes_no_form_from_the_last_battle(game):
	seed, _ = find_seed(shiny=False)
	slot = give_togepi_egg(game, seed, leftover_form=A.SHINY_MASK | A.ALT_SHINY_MASK | 3)
	assert party_field(game, slot, "Form") == 0


def test_the_egg_can_be_shiny_at_the_gift_odds(game):
	seed, state = find_seed(shiny=True)
	slot = give_togepi_egg(game, seed)
	alt = A.expected_alt(state, A.threshold(const("ALT_SHINY_NUMERATOR")))
	assert party_field(game, slot, "Form") == A.SHINY_MASK | (A.ALT_SHINY_MASK if alt else 0)


def test_a_togepi_egg_is_drawn_with_its_pattern(game):
	seed, _ = find_seed(shiny=True)
	slot = give_togepi_egg(game, seed)
	length = game._address("wPartyMon2")[1] - game._address("wPartyMon1")[1]
	mon = game._address("wPartyMon1")[1] + slot * length
	draw_form = A.call(game, "GetMonDrawForm", a=EGG, hl=mon)["a"]
	assert draw_form == A.SHINY_MASK | const("EGG_TOGEPI_PATTERN")


def test_a_shiny_gift_egg_hatches_shiny(game):
	take_radio_items(game)
	seed, _ = find_seed(shiny=True)
	game.poke("wPartyCount", 5)
	game.poke("wPartySpecies", 0xff, 5)
	# A.call leaves the CPU parked, so GiveEgg runs on a copy: the new party and the 16-bit ID tables
	# (WRAM bank 2) are carried back into the game, which then walks on (as give_mon does in
	# test_older_amber.py)
	state = game.save_state()
	slot = give_togepi_egg(game, seed)
	bank, start = game._address("wPartyCount")
	_, end = game._address("wPartyMonNicknamesEnd")
	party = [game.pyboy.memory[bank, a] for a in range(start, end)]
	tables = [game.pyboy.memory[2, a] for a in range(0xd000, 0xe000)]
	game.load_state(state)
	for i, byte in enumerate(party):
		game.pyboy.memory[bank, start + i] = byte
	for i, byte in enumerate(tables):
		game.pyboy.memory[2, 0xd000 + i] = byte
	form = party_field(game, slot, "Form")
	assert form & A.SHINY_MASK
	set_party_field(game, slot, "Happiness", 1)
	game.poke("wStepCount", STEP_BEFORE_EGG_CYCLE)
	game.step("down")
	togepi = A.species_id(game, "TOGEPI")
	answer_prompts(game, lambda: game.peek("wPartySpecies", slot) != EGG
		and game.peek("wScriptRunning") == 0 and game.peek("wWindowStackSize") == 0, timeout=600)
	assert game.peek("wPartySpecies", slot) == togepi
	assert party_field(game, slot, "Form") == form


def gbcpal_colors(path):
	data = (constants.ROOT / path).read_bytes()
	return [data[i] | data[i + 1] << 8 for i in range(0, len(data), 2)]


def egg_icon_colors(game, pattern):
	"""GetArrangedMonIconColors for an egg drawn with `pattern`: [light, dark]."""
	form_byte = A.scratch_address(game, 0)
	game.pyboy.memory[form_byte] = pattern
	out = A.call(game, "GetArrangedMonIconColors", a=EGG, bc=form_byte)
	return [out["bc"], out["de"]]


def test_the_togepi_egg_icon_is_off_white_and_red(game):
	white, blue, red, black = gbcpal_colors("gfx/pokemon/egg_togepi/front.gbcpal")
	assert egg_icon_colors(game, const("EGG_TOGEPI_PATTERN")) == [0x7fff, red]


def test_the_plain_egg_icon_keeps_its_own_colors(game):
	white, light, dark, black = gbcpal_colors("gfx/pokemon/egg/front.gbcpal")
	assert egg_icon_colors(game, const("EGG_PLAIN_PATTERN")) == [light, dark]
