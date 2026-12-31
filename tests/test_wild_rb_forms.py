"""Wild Red/Blue and beta forms at 1/32 (WILD_RB_FORM_NUMERATOR).

A wild mon whose species has a Red/Blue or beta form comes out in it 1 time in 32: grass, water,
fishing, headbutt and rock smash battles, and wandering mon (the Bug Contest's too). Not a scripted
encounter (loadwildmon), not Hidden Grove, and not a species while it swarms the map. The roll comes
before a species' other wild forms (Scyther's colours, Magikarp's sizes). A wanderer that rolled
it turns plain when its map has no room left for its colours, and a remembered shiny that rolled
it comes back in it.

The roll is RollWildRBForm's first Random call, so a hook on its entry reseeds the test ROM's
sequence to make it hit or miss."""

import re

import pytest

from harness import alt_shiny as A
from harness import constants
from harness.alt_shiny import TestRandom, call
from harness.forms import (form_constant, super_nerd_menu, take_radio_items, wait_for_battle_menu,
	wait_until)

WILD_RB_FORM_NUMERATOR = 8
CARRY = 0x10
SHINY_MASK = 0x80
ALT_SHINY_MASK = 0x40
FORM_MASK = 0x1f
BATTLESCRIPT_SCRIPTED = 1 << 7
ENCOUNTER_LENGTH = 10
OW_MON_FORM = 2
OW_MON_PERKS = 7
OW_PERK_RB_ROLLED = 1 << 3
NUM_OW_MON_PALS = 4
OW_MON_PAL_LENGTH = 4
REMEMBERED_ROUTE_RB = 1 << 5
ENTRY_LENGTH = 4
SOURCE = 2
KIND_SHIFT = 2
ROUTE_GRASS, ROUTE_WATER = 0, 1
FORCE_SHINY = "EVENT_DEBUG_FORCE_SHINY_BEASTS"

# Route 30: slot 0 is Joey's and Mikey's Rattata, slots 1 and 2 roll from the grass roster, slot 3
# from the water one.
ROUTE_30 = ("ROUTE_30", 9, 20)
ROUTE_30_ROLLED = (1, 2, 3)
ELSEWHERE = ("NEW_BARK_TOWN", 5, 7)
NOT_SHINY_SEED = 0x0001


def seed_where(test):
	for seed in range(1, 0x10000):
		if test(TestRandom(seed).next()):
			return seed
	raise AssertionError("no seed found")


HIT_SEED = seed_where(lambda roll: roll < WILD_RB_FORM_NUMERATOR)
MISS_SEED = seed_where(lambda roll: roll >= WILD_RB_FORM_NUMERATOR)


class forced_rb_roll:
	"""While active, every RollWildRBForm call's roll hits (or misses)."""

	def __init__(self, game, hit):
		self.game, self.seed = game, HIT_SEED if hit else MISS_SEED
		self.bank, self.address = game.pyboy.symbol_lookup("RollWildRBForm")

	def __enter__(self):
		self.game.pyboy.hook_register(self.bank, self.address, lambda _: self.game.seed_random(self.seed), None)
		return self

	def __exit__(self, *_):
		self.game.pyboy.hook_deregister(self.bank, self.address)


def rb_form(game, species):
	"""The species' RB/beta form, or None, by GetRBForm."""
	result = call(game, "GetRBForm", a=A.species_id(game, species))
	return result["a"] if result["f"] & CARRY else None


def roll(game, species, hit):
	"""RollWildRBForm for this species: its form, or None."""
	with forced_rb_roll(game, hit):
		result = call(game, "RollWildRBForm", hl=A.pokemon_index(species))
	return result["a"] if result["f"] & CARRY else None


# The roll

def test_a_hit_gives_the_rb_form(game):
	assert roll(game, "PIDGEY", hit=True) == form_constant("PIDGEY_RB_FORM")


def test_a_miss_gives_nothing(game):
	assert roll(game, "PIDGEY", hit=False) is None


def test_a_species_without_one_never_gets_one(game):
	assert roll(game, "SENTRET", hit=True) is None


def test_a_beta_form_rolls_too(game):
	assert roll(game, "STEELIX", hit=True) == form_constant("STEELIX_BETA_FORM")


def swarm_id(name):
	from test_alt_shiny import swarm_ids
	return swarm_ids()[name]


def swarm_on(game, map_name, swarm):
	group, number = constants.maps()[map_name]
	game.poke("wMapGroup", group)
	game.poke("wMapNumber", number)
	game.poke("wActiveSwarms", swarm_id(swarm), 0)


def test_a_species_swarming_the_map_never_rolls(game):
	swarm_on(game, "ROUTE_29", "SWARM_PIDGEY_RB")
	assert roll(game, "PIDGEY", hit=True) is None


def test_other_species_on_a_swarming_map_still_roll(game):
	swarm_on(game, "ROUTE_29", "SWARM_PIDGEY_RB")
	assert roll(game, "RATTATA", hit=True) == form_constant("RATTATA_RB_FORM")


def test_a_swarm_elsewhere_doesnt_stop_it(game):
	swarm_on(game, "ROUTE_29", "SWARM_PIDGEY_RB")
	group, number = constants.maps()["ROUTE_30"]
	game.poke("wMapGroup", group)
	game.poke("wMapNumber", number)
	assert roll(game, "PIDGEY", hit=True) == form_constant("PIDGEY_RB_FORM")


# Battles

def wild_battle(game, species, hit, scripted=False):
	"""The debug Super Nerd's WILD MEW, turned into `species` before the enemy loads. Its script
	uses loadwildmon; clearing the scripted flag makes it load as a grass encounter does."""
	take_radio_items(game)
	super_nerd_menu(game, "HP BATTLES", "WILD MEW")
	assert game.peek("wBattleMode") == 0, "the battle shouldn't have loaded its enemy yet"
	species_id = A.species_id(game, species)
	for symbol in ("wTempWildMonSpecies", "wTempEnemyMonSpecies", "wCurPartySpecies"):
		game.poke(symbol, species_id)
	game.poke("wTempWildMonForm", 0)
	flags = game.peek("wBattleScriptFlags")
	game.poke("wBattleScriptFlags", flags | BATTLESCRIPT_SCRIPTED if scripted else flags & ~BATTLESCRIPT_SCRIPTED)
	with forced_rb_roll(game, hit):
		wait_until(game, lambda: game.peek("wBattleMode") == 1, "the wild battle")
		wait_for_battle_menu(game)
	return game.peek("wEnemyMonForm") & FORM_MASK


@pytest.mark.parametrize("species", ["PIDGEY", "SCYTHER", "MAGIKARP"])
def test_a_wild_battle_rolls_it(game, species):
	assert wild_battle(game, species, hit=True) == form_constant(species + "_RB_FORM")


def test_a_wild_battle_that_misses_is_plain(game):
	assert wild_battle(game, "PIDGEY", hit=False) == 0


def test_a_scripted_encounter_never_rolls(game):
	assert wild_battle(game, "PIDGEY", hit=True, scripted=True) == 0


def test_a_miss_leaves_scyther_its_colours(game):
	"""Scyther's wild colours are forms 0-2; the RB roll missing never makes it RB."""
	assert wild_battle(game, "SCYTHER", hit=False) != form_constant("SCYTHER_RB_FORM")


# Wandering mon

def encounter(game, slot):
	return game.peek("wOverworldMonEncounters", slot * ENCOUNTER_LENGTH, ENCOUNTER_LENGTH)


def species_name(game, enc):
	index = enc[0] | enc[1] << 8
	species = constants._consts(constants.ROOT / "constants" / "pokemon_constants.asm")
	return next(name for name, value in species.items() if value == index and name.isupper()
		and not name.startswith(("NUM_", "MAX_")) and "_FORM" not in name)


def visit(game, place, hit, force_shiny=False):
	game.set_event_flag(FORCE_SHINY, force_shiny)
	game.seed_random(NOT_SHINY_SEED)
	with forced_rb_roll(game, hit):
		game.warp(*place)


def test_wanderers_roll_it(game):
	visit(game, ROUTE_30, hit=True)
	for slot in ROUTE_30_ROLLED:
		enc = encounter(game, slot)
		name = species_name(game, enc)
		want = rb_form(game, name)
		if want is None:
			assert enc[OW_MON_FORM] & FORM_MASK == 0, "%s has no RB form" % name
			assert not enc[OW_MON_PERKS] & OW_PERK_RB_ROLLED
		else:
			assert enc[OW_MON_FORM] & FORM_MASK == want, "slot %d's %s" % (slot, name)
			assert enc[OW_MON_PERKS] & OW_PERK_RB_ROLLED
	assert encounter(game, 0)[OW_MON_FORM] & FORM_MASK == 0, "the static Rattata isn't a roll"


def test_wanderers_that_miss_are_plain(game):
	visit(game, ROUTE_30, hit=False)
	for slot in ROUTE_30_ROLLED:
		enc = encounter(game, slot)
		assert enc[OW_MON_FORM] & FORM_MASK == 0 and not enc[OW_MON_PERKS] & OW_PERK_RB_ROLLED


def test_hidden_grove_never_rolls(game):
	visit(game, ("HIDDEN_GROVE", 4, 10), hit=True)
	for slot in range(4):
		assert encounter(game, slot)[OW_MON_FORM] & FORM_MASK == 0, "slot %d" % slot


def test_the_contest_rolls(game):
	visit(game, ("NATIONAL_PARK_BUG_CONTEST", 33, 18), hit=True)
	for slot in range(4):
		enc = encounter(game, slot)
		name = species_name(game, enc)
		assert enc[OW_MON_FORM] & FORM_MASK == rb_form(game, name), "slot %d's %s" % (slot, name)


# Colours

def set_slot(game, slot, species, form, perks):
	index = A.pokemon_index(species)
	for offset, value in ((0, index & 0xff), (1, index >> 8), (OW_MON_FORM, form), (OW_MON_PERKS, perks)):
		game.poke("wOverworldMonEncounters", value, slot * ENCOUNTER_LENGTH + offset)


def fill_colour_table(game, count, colours=None):
	for entry in range(count):
		for i in range(OW_MON_PAL_LENGTH):
			value = colours[i] if colours and entry == 0 else 0x11 + entry
			game.poke("wOverworldMonPals", value, entry * OW_MON_PAL_LENGTH + i)
	game.poke("wNumOverworldMonPals", count)


def slot_form(game, slot):
	return call(game, "GetOverworldMonSlot", a=slot)["a"]


def rb_pidgey(shiny=False):
	return form_constant("PIDGEY_RB_FORM") | (SHINY_MASK | ALT_SHINY_MASK if shiny else 0)


def test_a_rolled_rb_wanderer_turns_plain_with_no_room(game):
	visit(game, ELSEWHERE, hit=False)
	set_slot(game, 0, "PIDGEY", rb_pidgey(shiny=True), OW_PERK_RB_ROLLED)
	fill_colour_table(game, NUM_OW_MON_PALS)
	assert slot_form(game, 0) == SHINY_MASK | ALT_SHINY_MASK, "plain, its shine kept"
	enc = encounter(game, 0)
	assert enc[OW_MON_FORM] == SHINY_MASK | ALT_SHINY_MASK, "the battle sees it plain too"
	assert not enc[OW_MON_PERKS] & OW_PERK_RB_ROLLED


def test_a_rolled_rb_wanderer_keeps_it_with_room(game):
	visit(game, ELSEWHERE, hit=False)
	set_slot(game, 0, "PIDGEY", rb_pidgey(), OW_PERK_RB_ROLLED)
	fill_colour_table(game, NUM_OW_MON_PALS - 1)
	assert slot_form(game, 0) == rb_pidgey()


def test_a_rolled_rb_wanderer_keeps_it_when_its_colours_are_there(game):
	visit(game, ELSEWHERE, hit=False)
	set_slot(game, 0, "PIDGEY", rb_pidgey(), OW_PERK_RB_ROLLED)
	_, form_byte = game._address("wOverworldMonEncounters")
	colours = call(game, "GetArrangedOverworldMonColors", a=A.species_id(game, "PIDGEY"),
		bc=form_byte + OW_MON_FORM)
	light, dark = colours["bc"], colours["de"]
	fill_colour_table(game, NUM_OW_MON_PALS, [light & 0xff, light >> 8, dark & 0xff, dark >> 8])
	assert slot_form(game, 0) == rb_pidgey()


def test_a_swarms_rb_wanderer_is_never_changed(game):
	"""Without OW_PERK_RB_ROLLED (a swarm's RB form), it stays as it is."""
	visit(game, ELSEWHERE, hit=False)
	set_slot(game, 0, "PIDGEY", rb_pidgey(), 0)
	fill_colour_table(game, NUM_OW_MON_PALS)
	assert slot_form(game, 0) == rb_pidgey()


# Remembered shinies

def remembered_on(game, map_name):
	group, number = constants.maps()[map_name]
	raw = game.peek("wRememberedShinies", 0, 5 * ENTRY_LENGTH)
	entries = [raw[i * ENTRY_LENGTH:(i + 1) * ENTRY_LENGTH] for i in range(5)]
	return {entry[SOURCE] & 0b11: entry for entry in entries if (entry[0], entry[1]) == (group, number)}


def test_a_remembered_rb_shiny_comes_back_rb(game):
	visit(game, ROUTE_30, hit=True, force_shiny=True)
	rolled = {slot: encounter(game, slot) for slot in ROUTE_30_ROLLED}
	entries = remembered_on(game, "ROUTE_30")
	rb_slots = [slot for slot, enc in rolled.items() if enc[OW_MON_PERKS] & OW_PERK_RB_ROLLED]
	assert rb_slots, "Route 30 should roll at least one species with an RB form"
	for slot in ROUTE_30_ROLLED:
		assert bool(entries[slot][SOURCE] & REMEMBERED_ROUTE_RB) == (slot in rb_slots), "slot %d" % slot
	visit(game, ELSEWHERE, hit=False)
	visit(game, ROUTE_30, hit=False)
	for slot, enc in rolled.items():
		back = encounter(game, slot)
		assert back[OW_MON_FORM] == enc[OW_MON_FORM], "slot %d" % slot
		assert back[OW_MON_PERKS] & OW_PERK_RB_ROLLED == enc[OW_MON_PERKS] & OW_PERK_RB_ROLLED


def test_an_old_route_entry_comes_back_plain(game):
	"""An entry from before the bit existed has it clear, and comes back in its row's form."""
	visit(game, ROUTE_30, hit=True, force_shiny=True)
	group, number = constants.maps()["ROUTE_30"]
	raw = game.peek("wRememberedShinies", 0, 5 * ENTRY_LENGTH)
	for i in range(5):
		if (raw[i * ENTRY_LENGTH], raw[i * ENTRY_LENGTH + 1]) == (group, number):
			game.poke("wRememberedShinies", raw[i * ENTRY_LENGTH + SOURCE] & ~REMEMBERED_ROUTE_RB,
				i * ENTRY_LENGTH + SOURCE)
	visit(game, ELSEWHERE, hit=False)
	visit(game, ROUTE_30, hit=False)
	for slot in ROUTE_30_ROLLED:
		enc = encounter(game, slot)
		assert enc[OW_MON_FORM] & FORM_MASK == 0, "slot %d" % slot
		assert enc[OW_MON_FORM] & SHINY_MASK


# Data

def test_the_contest_rows_roll_and_hidden_grove_rows_dont():
	text = (constants.ROOT / "data" / "wild" / "mon_populations.asm").read_text(encoding="utf-8")
	populations = dict(re_split_populations(text))
	assert all(form == "POP_WILD_FORM" for form in populations["NATIONAL_PARK_BUG_CONTEST"])
	assert all(form != "POP_WILD_FORM" for form in populations["HIDDEN_GROVE"])


def re_split_populations(text):
	for name, body in re.findall(r"def_population (\w+),.*?\n(.*?)end_population", text, re.S):
		yield name, re.findall(r"pop_mon\s+\d+,\s*\w+,\s*\d+,\s*\d+,\s*(\w+)", body)
