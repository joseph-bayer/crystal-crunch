"""Red/Blue forms for the rest of the original 151, and beta forms for their lines' Gen 2 evolutions.

A line's forms are numbered alike at every stage, so evolving keeps the form, into a beta too; each
breedable line's egg keeps it; the Pokédex records the new forms in a second block of flags saved
apart from the first; the radio draws its swarms from a bag of marbles that favours Rocket and
alternate-shiny rows; and a 0 row in a per-form animation, idle, frames or bitmask table means the
species' own."""

import pytest

from harness import alt_shiny as A
from harness import dex_forms as D
from harness.data import global_constants
from harness.forms import form_constant
from test_alt_shiny import swarm_ids, swarm_rows
from test_odd_egg_betas import evolve
from test_rb_forms import MALE_DVS, egg_form, set_breedmon
from test_swarm_radio import picks_over_seeds, set_hour, unlock_every_row

CARRY = 0x10
ZERO = 0x80


def const(name):
	return global_constants().values[name]


# Evolving

# (species, its form, level, item, happiness, what it becomes, that one's form)
EVOLUTIONS = [
	# by level
	("BULBASAUR", "BULBASAUR_RB_FORM", 16, None, 70, "IVYSAUR", "IVYSAUR_RB_FORM"),
	("CHARMANDER", "CHARMANDER_RB_FORM", 16, None, 70, "CHARMELEON", "CHARMELEON_RB_FORM"),
	("EKANS", "EKANS_RB_FORM", 22, None, 70, "ARBOK", "ARBOK_RB_FORM"),
	("VOLTORB", "VOLTORB_RB_FORM", 30, None, 70, "ELECTRODE", "ELECTRODE_RB_FORM"),
	# by stone
	("VULPIX", "VULPIX_RB_FORM", 20, "FIRE_STONE", 70, "NINETALES", "NINETALES_RB_FORM"),
	("GLOOM", "GLOOM_RB_FORM", 30, "SUN_STONE", 70, "BELLOSSOM", "BELLOSSOM_BETA_FORM"),
	("EEVEE", "EEVEE_RB_FORM", 20, "WATER_STONE", 70, "VAPOREON", "VAPOREON_RB_FORM"),
	# by the items that were trades
	("SLOWPOKE", "SLOWPOKE_RB_FORM", 30, "KINGS_ROCK", 70, "SLOWKING", "SLOWKING_BETA_FORM"),
	("ONIX", "ONIX_RB_FORM", 30, "METAL_COAT", 70, "STEELIX", "STEELIX_BETA_FORM"),
	("SCYTHER", "SCYTHER_RB_FORM", 30, "METAL_COAT", 70, "SCIZOR", "SCIZOR_BETA_FORM"),
	("PORYGON", "PORYGON_RB_FORM", 30, "UP_GRADE", 70, "PORYGON2", "PORYGON2_BETA_FORM"),
	("POLIWHIRL", "POLIWHIRL_RB_FORM", 30, "KINGS_ROCK", 70, "POLITOED", "POLITOED_BETA_FORM"),
	# by friendship
	("CHANSEY", "CHANSEY_RB_FORM", 30, None, 255, "BLISSEY", "BLISSEY_BETA_FORM"),
]


@pytest.mark.parametrize("species, form, level, item, happiness, evolved, evolved_form", EVOLUTIONS)
def test_an_rb_form_keeps_its_form_when_it_evolves(game, species, form, level, item, happiness, evolved,
		evolved_form):
	assert evolve(game, species, form, level, item, happiness) == \
		(A.species_id(game, evolved), form_constant(evolved_form))


@pytest.mark.parametrize("hour, evolved", [(12, "ESPEON"), (23, "UMBREON")])
def test_an_rb_eevee_grows_into_a_beta_by_friendship(game, hour, evolved):
	"""The evolution runs from the main loop, which works the time of day out from the clock. Setting
	the clock parks the CPU, so it is set on a copy and the start hour carried back."""
	saved = game.save_state()
	set_hour(game, hour)
	start_hour = game.peek("wStartHour")
	game.load_state(saved)
	game.poke("wStartHour", start_hour)
	assert evolve(game, "EEVEE", "EEVEE_RB_FORM", 20, None, 255) == \
		(A.species_id(game, evolved), form_constant(evolved + "_BETA_FORM"))


def test_a_rocket_charmeleon_still_evolves_rocket(game):
	assert evolve(game, "CHARMELEON", "CHARMELEON_ROCKET_FORM", 36) == \
		(A.species_id(game, "CHARIZARD"), form_constant("CHARIZARD_ROCKET_FORM"))


# Breeding

# (parent and its form, the egg's species and form), with a Ditto as the other parent
EGGS = [
	("VENUSAUR", "VENUSAUR_RB_FORM", "BULBASAUR", "BULBASAUR_RB_FORM"),
	("CHARIZARD", "CHARIZARD_RB_FORM", "CHARMANDER", "CHARMANDER_RB_FORM"),
	("ARBOK", "ARBOK_RB_FORM", "EKANS", "EKANS_RB_FORM"),
	("ELECTRODE", "ELECTRODE_RB_FORM", "VOLTORB", "VOLTORB_RB_FORM"),
	("BELLOSSOM", "BELLOSSOM_BETA_FORM", "ODDISH", "ODDISH_RB_FORM"),
	("SLOWKING", "SLOWKING_BETA_FORM", "SLOWPOKE", "SLOWPOKE_RB_FORM"),
	("STEELIX", "STEELIX_BETA_FORM", "ONIX", "ONIX_RB_FORM"),
	("BLISSEY", "BLISSEY_BETA_FORM", "CHANSEY", "CHANSEY_RB_FORM"),
	("UMBREON", "UMBREON_BETA_FORM", "EEVEE", "EEVEE_RB_FORM"),
	("PORYGON2", "PORYGON2_BETA_FORM", "PORYGON", "PORYGON_RB_FORM"),
	("KABUTOPS", "KABUTOPS_RB_FORM", "KABUTO", "KABUTO_RB_FORM"),
	("SNORLAX", "SNORLAX_RB_FORM", "SNORLAX", "SNORLAX_RB_FORM"),
	("SCIZOR", "SCIZOR_BETA_FORM", "SCYTHER", "SCYTHER_RB_FORM"),
]


@pytest.mark.parametrize("parent, form, species, egg", EGGS)
def test_an_rb_or_beta_parent_lays_its_lines_rb_form(game, parent, form, species, egg):
	set_breedmon(game, 1, parent, form, MALE_DVS)
	set_breedmon(game, 2, "DITTO")
	assert egg_form(game) == form_constant(egg)
	assert game.peek("wEggMonSpecies") == A.species_id(game, species)


@pytest.mark.parametrize("parent, form, species", [
	("CHARIZARD", "CHARIZARD_ROCKET_FORM", "CHARMANDER"),
	("ARBOK", "ARBOK_ROCKET_FORM", "EKANS"),
	("ELECTRODE", "ELECTRODE_ROCKET_FORM", "VOLTORB"),
	("SNORLAX", "SNORLAX_APRICORN_FORM", "SNORLAX"),
])
def test_a_lines_other_forms_still_lay_plain(game, parent, form, species):
	set_breedmon(game, 1, parent, form, MALE_DVS)
	set_breedmon(game, 2, "DITTO")
	assert egg_form(game) == 0
	assert game.peek("wEggMonSpecies") == A.species_id(game, species)


# The Pokédex's second block of form flags

def record_form(game, species, form):
	D.clear_record(game)
	A.call(game, "DexRecordFormCaught", a=A.species_id(game, species), bc=form << 8)


def test_a_new_form_is_recorded_in_the_second_block(game):
	record_form(game, "BULBASAUR", form_constant("BULBASAUR_RB_FORM"))
	assert D.set_flags(game) == [("wDexFormsCaught2", D.form_flag("BULBASAUR", form_constant("BULBASAUR_RB_FORM")))]


def test_a_new_form_of_an_old_form_species_is_in_the_second_block(game):
	record_form(game, "SCYTHER", form_constant("SCYTHER_RB_FORM"))
	assert D.set_flags(game) == [("wDexFormsCaught2", D.form_flag("SCYTHER", form_constant("SCYTHER_RB_FORM")))]


def test_an_old_form_stays_in_the_first_block(game):
	record_form(game, "SCYTHER", form_constant("SCYTHER_TEAL_FORM"))
	assert D.set_flags(game) == [("wDexFormsCaught", D.form_flag("SCYTHER", form_constant("SCYTHER_TEAL_FORM")))]


def viewable(game, species, form):
	index = A.pokemon_index(species)
	return not A.call(game, "DexForms_IsViewable", de=index, bc=form)["f"] & ZERO


def test_the_pics_page_offers_a_new_form_once_caught(game):
	rb = form_constant("PORYGON_RB_FORM")
	D.clear_record(game)
	assert not viewable(game, "PORYGON", rb)
	D.catch_form(game, "PORYGON", rb)
	assert viewable(game, "PORYGON", rb)


@pytest.mark.parametrize("species", ["CHARMANDER", "EKANS", "VOLTORB"])
def test_the_unused_forms_are_never_offered(game, species):
	unused = form_constant(species + "_UNUSED_FORM")
	D.catch_form(game, species, unused)
	assert not viewable(game, species, unused)


def test_both_blocks_save_and_load(game):
	D.clear_record(game)
	D.catch_form(game, "SCYTHER", form_constant("SCYTHER_TEAL_FORM"))
	D.catch_form(game, "MEW", form_constant("MEW_RB_FORM"))
	recorded = D.record(game)
	for save, load in (("SaveDexForms", "LoadDexForms"), ("SaveBackupDexForms", "LoadBackupDexForms")):
		A.call(game, save)
		D.clear_record(game)
		A.call(game, load)
		assert D.record(game) == recorded, load


def test_a_save_without_the_second_block_keeps_its_first(game):
	"""A save from before the second block has the first block's copy only: that loads, and the
	second block loads as nothing met."""
	D.clear_record(game)
	teal = form_constant("SCYTHER_TEAL_FORM")
	D.catch_form(game, "SCYTHER", teal)
	D.catch_form(game, "MEW", form_constant("MEW_RB_FORM"))
	A.call(game, "SaveDexForms")
	bank, address = game.pyboy.symbol_lookup("sDexForms2Magic")
	A.call(game, "OpenSRAM", a=bank)
	game.pyboy.memory[bank, address] ^= 0xff
	A.call(game, "CloseSRAM")
	D.clear_record(game, 0xff)
	A.call(game, "LoadDexForms")
	assert D.set_flags(game) == [("wDexFormsCaught", D.form_flag("SCYTHER", teal))]


# The radio's bag of marbles

def marbles(game, swarm):
	return A.call(game, "DailySwarmBroadcast.Marbles", a=swarm_ids()[swarm])["a"]


def test_each_kind_puts_in_its_marbles(game):
	assert (const("SWARM_MARBLES"), const("SWARM_ROCKET_MARBLES"), const("SWARM_ALT_SHINY_MARBLES")) == (1, 3, 3)
	assert marbles(game, "SWARM_BULBASAUR_RB") == 1
	assert marbles(game, "SWARM_HITMONTOP_BETA") == 1
	assert marbles(game, "SWARM_ARBOK_ROCKET") == 3
	assert marbles(game, "SWARM_MARILL_ALT_SHINY") == 3


def test_rocket_and_alt_shiny_rows_come_up_more_often(game):
	"""Over the radio's seeds with every row on offer, a Rocket or alternate-shiny row is picked
	more than twice as often as a Red/Blue or beta row, and RB/beta rows still take most picks."""
	unlock_every_row(game)
	picks = picks_over_seeds(game)
	rows = swarm_rows()
	first = const("FIRST_STUDIED_SWARM")
	kinds = {}
	for swarm in range(first, len(rows) + 1):
		terrain = rows[swarm - 1][2]
		kind = "rocket" if "SWARM_ROCKET" in terrain else "alt" if "SWARM_ALT_SHINY" in terrain else "rb"
		kinds.setdefault(kind, []).append(swarm)
	per_row = {kind: sum(picks.count(s) for s in members) / len(members) for kind, members in kinds.items()}
	assert per_row["rocket"] > 2 * per_row["rb"], per_row
	assert per_row["alt"] > 2 * per_row["rb"], per_row
	assert sum(picks.count(s) for s in kinds["rb"]) > len(picks) / 2


def test_the_bag_fits_a_byte():
	rows = swarm_rows()
	total = sum(3 if "SWARM_ROCKET" in terrain or "SWARM_ALT_SHINY" in terrain else 1
		for _, _, terrain, _ in rows)
	assert total < 256


# A 0 row in a per-form pic table means the species' own

def read_rom_word(game, bank, address):
	return game.pyboy.memory[bank, address] | game.pyboy.memory[bank, address + 1] << 8


LOADERS = ("GetMonAnimPointer", "GetMonFramesPointer", "GetMonBitmaskPointer")


def call_loaders(game):
	"""Run the three loaders with their own WRAM bank switched in. A.call's stub lives in WRAMX bank 1,
	so this stub goes in WRAM0 instead."""
	wram_bank, _ = game.pyboy.symbol_lookup("wPokeAnimSpecies")
	_, bankswitch = game.pyboy.symbol_lookup("Bankswitch")
	stub = A.scratch_address(game, 0x40)
	code = [0x3e, wram_bank, 0xe0, 0x70]                       # ld a, bank / ldh [rSVBK], a
	for loader in LOADERS:
		bank, address = game.pyboy.symbol_lookup(loader)
		code += [0x3e, bank, 0xcd, bankswitch & 0xff, bankswitch >> 8,  # ld a, bank / call Bankswitch
			0xcd, address & 0xff, address >> 8]                  # call loader
	code += [0x18, 0xfe]                                       # jr @
	for i, byte in enumerate(code):
		game.pyboy.memory[stub + i] = byte
	loop = stub + len(code) - 2
	game.pyboy.register_file.PC = stub
	for _ in range(10):
		game.pyboy.tick(1, False)
		if game.pyboy.register_file.PC in (loop, loop + 1):
			return
	raise AssertionError("the loaders never returned")


def pic_pointers(game, species, form, idle=False):
	"""(anim pointer, frames bank and pointer, bitmask bank and pointer) as the loaders work them out."""
	game.poke("wPokeAnimSpecies", A.species_id(game, species))
	game.poke("wPokeAnimSpeciesOrMonWithForm", form)
	game.poke("wPokeAnimIdleFlag", 1 if idle else 0)
	call_loaders(game)
	word = lambda symbol: game.peek(symbol) | game.peek(symbol, 1) << 8
	return (word("wPokeAnimPointerAddr"), game.peek("wPokeAnimFramesBank"), word("wPokeAnimFramesAddr"),
		game.peek("wPokeAnimBitmaskBank"), word("wPokeAnimBitmaskAddr"))


def species_pointers(game, species, idle=False):
	"""The same, read straight from the species tables."""
	index = A.pokemon_index(species)
	anims, anims_address = game.pyboy.symbol_lookup("AnimationIdlePointers" if idle else "AnimationPointers")
	frames, frames_address = game.pyboy.symbol_lookup("FramesPointers")
	bitmasks, bitmasks_address = game.pyboy.symbol_lookup("BitmasksPointers")
	row = frames_address + 3 * (index - 1)
	return (read_rom_word(game, anims, anims_address + 2 * (index - 1)), game.pyboy.memory[frames, row],
		read_rom_word(game, frames, row + 1), bitmasks, read_rom_word(game, bitmasks, bitmasks_address + 2 * (index - 1)))


@pytest.mark.parametrize("species", ["BULBASAUR", "PORYGON2", "SCYTHER"])
@pytest.mark.parametrize("idle", [False, True])
def test_a_plain_form_animates_like_its_species(game, species, idle):
	"""New form species (Bulbasaur, Porygon2) have 0 rows for the plain form; Scyther's older table
	names the species' data. Both come out the same."""
	assert pic_pointers(game, species, 0, idle) == species_pointers(game, species, idle)


def test_an_rb_form_has_its_own_animation(game):
	plain = pic_pointers(game, "BULBASAUR", 0)
	rb = pic_pointers(game, "BULBASAUR", form_constant("BULBASAUR_RB_FORM"))
	assert rb[0] != plain[0]
