"""Togepi and Togetic in Elekid's pattern.

1 time in 50 (ELEKID_EGG_TOGEPI_DENOMINATOR) an Elekid egg from the day care holds a Togepi of the
Elekid form instead, decided as the egg is made, so it has Togepi's moves. Its egg looks like an
Elekid's (SpecialEggPatterns matches on the inner mon's form), and it hatches with "TOGEPI came out
of the EGG?!". A Togepi or Togetic of the form passes it to its own Togepi eggs (MultiFormEggTable),
whose eggs look like Elekid's too. Togepi and Togetic number the form the same, so evolving keeps it.

The day care tests run DayCare_InitBreeding on the two breed mons, as test_rb_forms does."""

import re

from harness import alt_shiny as A
from harness import data
from harness.data import global_constants
from harness.dex_forms import form_caught
from harness.forms import EGG, answer_prompts, form_constant, party_field, set_party_field, take_radio_items
from test_rb_forms import FEMALE_DVS, make_egg, set_breedmon
from test_togepi_egg import STEP_BEFORE_EGG_CYCLE, find_seed, give_togepi_egg

SEEDS = range(1, 601)


def const(name):
	return global_constants().values[name]


def electabuzz_eggs(game, seeds=SEEDS):
	"""{seed: (species id, form byte, move ids)} for the eggs an Electabuzz and a Ditto make."""
	eggs = {}
	for seed in seeds:
		set_breedmon(game, 1, "ELECTABUZZ", dvs=FEMALE_DVS)
		set_breedmon(game, 2, "DITTO")
		species, moves, _ = make_egg(game, seed)
		eggs[seed] = (species, game.peek("wEggMonForm"), moves)
	return eggs


def test_the_form_is_numbered_alike_in_togepi_and_togetic():
	assert form_constant("TOGEPI_ELEKID_FORM") == form_constant("TOGETIC_ELEKID_FORM") == 1
	assert const("NUM_TOGEPI_FORMS") == const("NUM_TOGETIC_FORMS") == 2


def test_the_odds_are_1_in_50():
	assert const("ELEKID_EGG_TOGEPI_DENOMINATOR") == 50


def test_about_1_in_50_elekid_eggs_hold_an_elekid_pattern_togepi(game):
	togepi, elekid = A.species_id(game, "TOGEPI"), A.species_id(game, "ELEKID")
	eggs = electabuzz_eggs(game)
	togepis = [form for species, form, _ in eggs.values() if species == togepi]
	assert {species for species, _, _ in eggs.values()} == {togepi, elekid}
	assert 3 <= len(togepis) <= 25, "%d Togepi in %d eggs" % (len(togepis), len(eggs))
	elekid_form = form_constant("TOGEPI_ELEKID_FORM")
	assert all(form & const("FORM_MASK") == elekid_form for form in togepis)
	assert all(form & const("FORM_MASK") == 0 for species, form, _ in eggs.values() if species == elekid)


def test_the_togepi_has_togepi_moves(game):
	"""The same moves as a plain Togepi egg from a Togetic, both with Ditto (no egg moves)."""
	togepi = A.species_id(game, "TOGEPI")
	eggs = electabuzz_eggs(game)
	moves = next(moves for species, _, moves in eggs.values() if species == togepi)
	set_breedmon(game, 1, "TOGETIC", dvs=FEMALE_DVS)
	set_breedmon(game, 2, "DITTO")
	species, plain_moves, _ = make_egg(game)
	assert species == togepi
	assert moves == plain_moves


def test_a_togetic_of_the_form_passes_it_down(game):
	for seed in range(1, 21):
		set_breedmon(game, 1, "TOGETIC", "TOGETIC_ELEKID_FORM", dvs=FEMALE_DVS)
		set_breedmon(game, 2, "DITTO")
		species, _, _ = make_egg(game, seed)
		assert species == A.species_id(game, "TOGEPI")
		assert game.peek("wEggMonForm") & const("FORM_MASK") == form_constant("TOGEPI_ELEKID_FORM")


def test_a_plain_togetic_lays_plain_togepi(game):
	set_breedmon(game, 1, "TOGETIC", dvs=FEMALE_DVS)
	set_breedmon(game, 2, "DITTO")
	make_egg(game)
	assert game.peek("wEggMonForm") & const("FORM_MASK") == 0


def egg_draw_form(game, slot):
	length = game._address("wPartyMon2")[1] - game._address("wPartyMon1")[1]
	mon = game._address("wPartyMon1")[1] + slot * length
	return A.call(game, "GetMonDrawForm", a=EGG, hl=mon)["a"]


def test_its_egg_looks_like_an_elekid_egg(game):
	seed, _ = find_seed(shiny=True)
	slot = give_togepi_egg(game, seed)
	set_party_field(game, slot, "Form", A.SHINY_MASK | form_constant("TOGEPI_ELEKID_FORM"))
	assert egg_draw_form(game, slot) == A.SHINY_MASK | const("EGG_ELEKID_PATTERN")


def test_a_plain_togepi_egg_keeps_its_own_pattern(game):
	seed, _ = find_seed(shiny=False)
	slot = give_togepi_egg(game, seed)
	assert egg_draw_form(game, slot) == const("EGG_TOGEPI_PATTERN")


CARRY = 0x10


def hatch(game, form):
	"""Hatch a Togepi egg of `form` from the party, and return its slot."""
	take_radio_items(game)
	seed, _ = find_seed(shiny=False)
	game.poke("wPartyCount", 5)
	game.poke("wPartySpecies", 0xff, 5)
	state = game.save_state()
	slot = give_togepi_egg(game, seed)
	# A.call leaves the CPU parked, so the egg is carried back into a game that walks on (as
	# test_togepi_egg does)
	bank, start = game._address("wPartyCount")
	_, end = game._address("wPartyMonNicknamesEnd")
	party = [game.pyboy.memory[bank, a] for a in range(start, end)]
	tables = [game.pyboy.memory[2, a] for a in range(0xd000, 0xe000)]
	game.load_state(state)
	for i, byte in enumerate(party):
		game.pyboy.memory[bank, start + i] = byte
	for i, byte in enumerate(tables):
		game.pyboy.memory[2, 0xd000 + i] = byte
	set_party_field(game, slot, "Form", form)
	set_party_field(game, slot, "Happiness", 1)
	game.poke("wStepCount", STEP_BEFORE_EGG_CYCLE)
	game.step("down")
	answer_prompts(game, lambda: game.peek("wPartySpecies", slot) != EGG
		and game.peek("wScriptRunning") == 0 and game.peek("wWindowStackSize") == 0, timeout=600)
	return slot


def test_it_hatches_in_its_form_and_the_pokedex_records_it(game):
	elekid_form = form_constant("TOGEPI_ELEKID_FORM")
	slot = hatch(game, elekid_form)
	assert game.peek("wPartySpecies", slot) == A.species_id(game, "TOGEPI")
	assert party_field(game, slot, "Form") == elekid_form
	assert form_caught(game, "TOGEPI", elekid_form)


def surprised(game, species, form):
	"""Whether the hatch picks the "came out of the EGG?!" line for party mon 0 as `species`."""
	game.poke("wCurPartyMon", 0)
	game.poke("wCurPartySpecies", A.species_id(game, species))
	set_party_field(game, 0, "Form", form)
	return bool(A.call(game, "HatchEggs.IsElekidPatternTogepi")["f"] & CARRY)


def test_only_an_elekid_pattern_togepi_hatches_surprised(game):
	elekid_form = form_constant("TOGEPI_ELEKID_FORM")
	assert surprised(game, "TOGEPI", elekid_form)
	assert surprised(game, "TOGEPI", A.SHINY_MASK | elekid_form)
	assert not surprised(game, "TOGEPI", 0)
	assert not surprised(game, "ELEKID", 0)
	assert not surprised(game, "PIKACHU", elekid_form) # another species' form 1


def test_the_surprised_line():
	text = data.read("data/text/common_2.asm")
	block = text.split("_BreedElekidPatternTogepiHatchText::")[1].split("text_end")[0]
	assert re.findall(r'"([^"]*)"', block) == [" came", "out of the EGG?!@"]
	assert "sound_caught_mon" in block and "text_promptbutton" in block


def test_the_pokedex_rows_come_last():
	"""New form flags go at the end, so a save's earlier flags stay put."""
	rows = re.findall(r"^\tdex_form_flags (\w+),\s*(\d+),\s*(\d+)",
		data.read("engine/pokedex/dex_forms.asm").split("\nDexFormFlagRows2:")[0], re.M)
	togepi = rows.index(("TOGEPI", "1", "1"))
	assert rows[togepi - 1:togepi + 2] == [("SUICUNE", "1", "1"), ("TOGEPI", "1", "1"), ("TOGETIC", "1", "1")]
