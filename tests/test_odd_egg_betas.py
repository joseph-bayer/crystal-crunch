"""The Odd Egg's beta babies, and the Red/Blue forms they grow into.

The Odd Egg holds one of seven babies, each in its Spaceworld beta form: Pichu, Cleffa and
Igglybuff 1 time in 11 each, Smoochum, Magby, Elekid and Tyrogue 2 times in 11 each. Shininess is
rolled when the egg is given, ODD_EGG_SHINY_NUMERATOR times in 256 for every species, and is never
an alternate shiny. Each beta line evolves into Red/Blue forms that keep the form number (beta
Hitmontop is the one beta at the end of a line), breeds its beta baby back, and swarms in Kanto
after the Elite Four. A beta Elekid or RB Electabuzz parent never gives the Elekid-pattern Togepi."""

import re

import pytest

from harness import alt_shiny as A
from harness import data
from harness.data import global_constants
from harness.forms import form_constant, party_field, set_party_field, shorten_party, take_radio_items
from test_alt_shiny import swarm_ids, swarm_rows
from test_rb_forms import EVOLUTION_FRAMES, FEMALE_DVS, FORM_MASK, MALE_DVS, egg_form, make_egg, set_breedmon
from test_swarm_radio import picks_over_seeds

SHINY_MASK = 0x80
ALT_SHINY_MASK = 0x40
ODD_EGG_SEEDS = range(1, 331)

# The Odd Egg's babies, in OddEggSpecies order, with their weights out of 11
ODD_EGG_BABIES = [("PICHU", 1), ("CLEFFA", 1), ("IGGLYBUFF", 1), ("SMOOCHUM", 2), ("MAGBY", 2),
	("ELEKID", 2), ("TYROGUE", 2)]


def const(name):
	return global_constants().values[name]


def give_odd_egg(game, seed):
	"""_GiveOddEgg with this seed: the species ID and form byte of the egg it gave."""
	shorten_party(game, 0)
	game.seed_random(seed)
	A.call(game, "_GiveOddEgg")
	return game.peek("wOddEggSpecies"), game.peek("wOddEggForm")


_odd_eggs = {}


@pytest.fixture
def odd_eggs(game):
	"""{seed: (species ID, form byte)}, worked out once: every new game gives the same eggs."""
	if not _odd_eggs:
		_odd_eggs.update({seed: give_odd_egg(game, seed) for seed in ODD_EGG_SEEDS})
	return _odd_eggs


def test_every_odd_egg_is_a_beta_baby(game, odd_eggs):
	forms = {A.species_id(game, name): form_constant(name + "_BETA_FORM") for name, _ in ODD_EGG_BABIES}
	for seed, (species, form) in odd_eggs.items():
		assert species in forms, "seed %d gave species %d" % (seed, species)
		assert form & FORM_MASK == forms[species], "seed %d" % seed


def test_the_four_are_twice_as_likely_as_the_three(game, odd_eggs):
	counts = {name: 0 for name, _ in ODD_EGG_BABIES}
	names = {A.species_id(game, name): name for name, _ in ODD_EGG_BABIES}
	for species, _ in odd_eggs.values():
		counts[names[species]] += 1
	total = len(odd_eggs)
	for name, weight in ODD_EGG_BABIES:
		expected = total * weight / 11
		assert expected * 0.5 <= counts[name] <= expected * 1.5, "%s: %d of %d" % (name, counts[name], total)


def test_about_14_percent_are_shiny_and_none_alternate(odd_eggs):
	assert const("ODD_EGG_SHINY_NUMERATOR") == 36
	shiny = [seed for seed, (_, form) in odd_eggs.items() if form & SHINY_MASK]
	expected = len(odd_eggs) * 36 / 256
	assert expected * 0.5 <= len(shiny) <= expected * 1.5, "%d shiny of %d" % (len(shiny), len(odd_eggs))
	assert not any(form & ALT_SHINY_MASK for _, form in odd_eggs.values())


def test_the_shiny_roll_lands_on_each_side_for_one_species(game, odd_eggs):
	"""Shininess is rolled apart from the species: one species comes both ways."""
	tyrogue = A.species_id(game, "TYROGUE")
	assert {bool(form & SHINY_MASK) for species, form in odd_eggs.values() if species == tyrogue} == {True, False}


def evolve(game, species, form, level, item=None, happiness=70, attack=10, defense=10):
	"""Evolve party mon 0, set up as given, and return its species ID and form number."""
	take_radio_items(game)
	species_id = A.species_id(game, species)
	game.poke("wPartySpecies", species_id)
	set_party_field(game, 0, "Species", species_id)
	set_party_field(game, 0, "Form", form_constant(form))
	set_party_field(game, 0, "Level", level)
	set_party_field(game, 0, "Happiness", happiness)
	for field, value in (("Attack", attack), ("Defense", defense)):
		set_party_field(game, 0, field, value >> 8)
		game.poke("wPartyMon1" + field, value & 0xff, 1)
	game.poke("wCurItem", A.item_id(game, item) if item else 0)
	game.poke("wForceEvolution", 1 if item else 0)
	game.poke("wCurPartyMon", 0)
	A.call(game, "EvolvePokemon", press_a_every=30, must_return=False, frames=EVOLUTION_FRAMES,
		from_main_loop=True)
	return party_field(game, 0, "Species"), party_field(game, 0, "Form") & FORM_MASK


# (species, its form, level, item, happiness, attack, defense, what it becomes, that one's form)
EVOLUTIONS = [
	("CLEFFA", "CLEFFA_BETA_FORM", 10, None, 255, 10, 10, "CLEFAIRY", "CLEFAIRY_RB_FORM"),
	("CLEFAIRY", "CLEFAIRY_RB_FORM", 30, "MOON_STONE", 70, 10, 10, "CLEFABLE", "CLEFABLE_RB_FORM"),
	("SMOOCHUM", "SMOOCHUM_BETA_FORM", 30, None, 70, 10, 10, "JYNX", "JYNX_RB_FORM"),
	("ELEKID", "ELEKID_BETA_FORM", 30, None, 70, 10, 10, "ELECTABUZZ", "ELECTABUZZ_RB_FORM"),
	("MAGBY", "MAGBY_BETA_FORM", 30, None, 70, 10, 10, "MAGMAR", "MAGMAR_RB_FORM"),
	("TYROGUE", "TYROGUE_BETA_FORM", 20, None, 70, 30, 20, "HITMONLEE", "HITMONLEE_RB_FORM"),
	("TYROGUE", "TYROGUE_BETA_FORM", 20, None, 70, 20, 30, "HITMONCHAN", "HITMONCHAN_RB_FORM"),
	("TYROGUE", "TYROGUE_BETA_FORM", 20, None, 70, 25, 25, "HITMONTOP", "HITMONTOP_BETA_FORM"),
]


@pytest.mark.parametrize("species, form, level, item, happiness, attack, defense, evolved, evolved_form",
	EVOLUTIONS)
def test_a_beta_line_evolves_into_its_rb_forms(game, species, form, level, item, happiness, attack, defense,
		evolved, evolved_form):
	assert evolve(game, species, form, level, item, happiness, attack, defense) == \
		(A.species_id(game, evolved), form_constant(evolved_form))


# (parent and its form, the egg's species and form), with a Ditto as the other parent
EGGS = [
	("CLEFAIRY", "CLEFAIRY_RB_FORM", "CLEFFA", "CLEFFA_BETA_FORM"),
	("CLEFABLE", "CLEFABLE_RB_FORM", "CLEFFA", "CLEFFA_BETA_FORM"),
	("JYNX", "JYNX_RB_FORM", "SMOOCHUM", "SMOOCHUM_BETA_FORM"),
	("ELECTABUZZ", "ELECTABUZZ_RB_FORM", "ELEKID", "ELEKID_BETA_FORM"),
	("MAGMAR", "MAGMAR_RB_FORM", "MAGBY", "MAGBY_BETA_FORM"),
	("HITMONLEE", "HITMONLEE_RB_FORM", "TYROGUE", "TYROGUE_BETA_FORM"),
	("HITMONCHAN", "HITMONCHAN_RB_FORM", "TYROGUE", "TYROGUE_BETA_FORM"),
	("HITMONTOP", "HITMONTOP_BETA_FORM", "TYROGUE", "TYROGUE_BETA_FORM"),
]


@pytest.mark.parametrize("parent, form, species, egg", EGGS)
def test_an_rb_parent_lays_its_beta_baby(game, parent, form, species, egg):
	for seed in (1, 2, 3):
		set_breedmon(game, 1, parent, form, MALE_DVS)
		set_breedmon(game, 2, "DITTO")
		assert egg_form(game, seed) == form_constant(egg), "seed %d" % seed
		assert game.peek("wEggMonSpecies") == A.species_id(game, species)


def test_a_plain_hitmonlee_still_lays_a_plain_tyrogue(game):
	set_breedmon(game, 1, "HITMONLEE", None, MALE_DVS)
	set_breedmon(game, 2, "DITTO")
	assert egg_form(game) == 0
	assert game.peek("wEggMonSpecies") == A.species_id(game, "TYROGUE")


TOGEPI_SEEDS = range(1, 601)


@pytest.mark.parametrize("partner, partner_form, partner_dvs", [
	("DITTO", None, MALE_DVS),
	("ELECTABUZZ", None, FEMALE_DVS),
])
def test_an_rb_electabuzz_never_lays_the_elekid_pattern_togepi(game, partner, partner_form, partner_dvs):
	"""Over enough seeds for about 12 Togepi from a plain pair (test_togepi_elekid), none."""
	elekid = A.species_id(game, "ELEKID")
	for seed in TOGEPI_SEEDS:
		set_breedmon(game, 1, "ELECTABUZZ", "ELECTABUZZ_RB_FORM")
		set_breedmon(game, 2, partner, partner_form, partner_dvs)
		species, _, _ = make_egg(game, seed)
		assert species == elekid, "seed %d" % seed


def togepi_rolls(game, parent1, form1, parent2, form2):
	"""How many seeds turn an Elekid egg into the Togepi, with these two in the day care."""
	elekid = A.species_id(game, "ELEKID")
	togepis = 0
	for seed in TOGEPI_SEEDS:
		set_breedmon(game, 1, parent1, form1)
		set_breedmon(game, 2, parent2, form2)
		game.seed_random(seed)
		if A.call(game, "Daycare_CheckElekidEggTogepi", a=elekid)["a"] != elekid:
			togepis += 1
	return togepis


def test_a_beta_elekid_in_either_slot_stops_the_togepi(game):
	assert togepi_rolls(game, "ELEKID", "ELEKID_BETA_FORM", "DITTO", None) == 0
	assert togepi_rolls(game, "DITTO", None, "ELEKID", "ELEKID_BETA_FORM") == 0
	assert togepi_rolls(game, "DITTO", None, "ELECTABUZZ", "ELECTABUZZ_RB_FORM") == 0


def test_other_rb_parents_leave_the_togepi_roll_alone(game):
	"""Only the Elekid line's own form stops it: an RB Jynx father (another line's form 1) doesn't."""
	assert togepi_rolls(game, "ELECTABUZZ", None, "JYNX", "JYNX_RB_FORM") > 0
	assert togepi_rolls(game, "ELECTABUZZ", None, "DITTO", None) > 0


SWARMS = {
	"SWARM_CLEFAIRY_RB": ("CLEFAIRY", "MOUNT_MOON"),
	"SWARM_ELECTABUZZ_RB": ("ELECTABUZZ", "ROUTE_10_NORTH"),
	"SWARM_MAGMAR_RB": ("MAGMAR", "ROUTE_5"),
	"SWARM_JYNX_RB": ("JYNX", "CERULEAN_CAVE_1F"),
	"SWARM_HITMONLEE_RB": ("HITMONLEE", "VICTORY_ROAD"),
	"SWARM_HITMONCHAN_RB": ("HITMONCHAN", "VICTORY_ROAD"),
	"SWARM_HITMONTOP_BETA": ("HITMONTOP", "VICTORY_ROAD"),
}


def test_the_new_swarms_come_after_the_old_ones():
	ids = swarm_ids()
	first = ids["SWARM_EXEGGCUTE_RB"] + 1
	assert sorted(ids[name] for name in SWARMS) == list(range(first, first + len(SWARMS)))


def test_each_swarm_row_is_its_species_on_its_map():
	ids = swarm_ids()
	rows = swarm_rows()
	for name, (species, map_name) in SWARMS.items():
		row_species, row_map, terrain, move = rows[ids[name] - 1]
		assert (row_species, row_map, terrain, move) == (species, map_name, "SWARM_GRASS", "NO_MOVE"), name


def test_the_swarms_wait_for_the_elite_four(game):
	new = {swarm_ids()[name] for name in SWARMS}
	assert not new & set(picks_over_seeds(game))
	game.set_event_flag("EVENT_BEAT_ELITE_FOUR")
	assert new & set(picks_over_seeds(game))


def test_the_pokedex_rows_come_last():
	"""New form flags go at the end, so a save's earlier flags stay put."""
	rows = re.findall(r"^\tdex_form_flags (\w+),\s*(\d+),\s*(\d+)",
		data.read("engine/pokedex/dex_forms.asm").split("\nDexFormFlagRows2:")[0], re.M)
	species = ["CLEFFA", "CLEFAIRY", "CLEFABLE", "SMOOCHUM", "JYNX", "ELEKID", "ELECTABUZZ", "MAGBY", "MAGMAR",
		"TYROGUE", "HITMONLEE", "HITMONCHAN", "HITMONTOP"]
	assert rows[-14:] == [("TOGETIC", "1", "1")] + [(name, "1", "1") for name in species]
