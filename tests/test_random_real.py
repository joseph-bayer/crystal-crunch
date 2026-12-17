"""The game's real Random, on the debug ROM: the test ROM swaps in a fixed sequence, which can't show
how the real generator behaves.

The old generator added the hardware divider to a running byte. Draws a few cycles apart got nearly
the same divider, so each number nearly followed from the one before, and a roll that chains draws
came out wrong: after the shiny gate's 0, the next draws were nearly decided. In National Park's
Scyther swarm that made Scyther 49% of the wanderers instead of 60%, shinies far rarer than 1/512,
and no alternate shiny at all. This walks into the park many times, nothing forced, and checks the
rates a player would see."""

import pytest

from harness import Game, constants, new_game_state
from harness import alt_shiny as A
from test_alt_shiny import swarm_ids
from test_remembered_shinies import (encounter, species, SHINY_MASK, ALT_SHINY_MASK, OW_MON_FORM,
	NUM_REMEMBERED, ENTRY_LENGTH)

# One worker plays the park for all three tests (with --dist loadgroup, which pytest.ini sets).
pytestmark = pytest.mark.xdist_group("random_real")

DEBUG_ROM = constants.ROOT / "pokecrystal_debug.gbc"

PARK = ("NATIONAL_PARK", 33, 18) # the gate's warp
# Four runs from different points in time, so the result doesn't hang on one starting state
START_FRAMES = (3, 11, 29, 53)
ENTRIES_PER_RUN = 5000
ENTRY_FRAMES = 20 # long enough for the map's wandering mon to be rolled


@pytest.fixture(scope="module")
def park_counts():
	"""{(scyther?, "normal" | "plain" | "alt"): slots} over every entry of every run."""
	if not DEBUG_ROM.exists():
		pytest.fail("%s is missing: build it with `make crystal_debug` (`make test` does)" % DEBUG_ROM)
	start = new_game_state(DEBUG_ROM)
	scyther = A.pokemon_index("SCYTHER")
	counts = {}
	for frames in START_FRAMES:
		game = Game(DEBUG_ROM)
		try:
			game.load_state(start)
			game.wait(frames)
			game.poke("wActiveSwarms", swarm_ids()["SWARM_SCYTHER_ALT_SHINY"])
			for _ in range(ENTRIES_PER_RUN):
				# A remembered shiny would come back in its slot instead of a new roll
				for i in range(NUM_REMEMBERED * ENTRY_LENGTH):
					game.poke("wRememberedShinies", 0, i)
				game.warp(*PARK, settle=ENTRY_FRAMES)
				for slot in range(4):
					enc = encounter(game, slot)
					if not species(enc):
						continue
					form = enc[OW_MON_FORM]
					kind = "normal" if not form & SHINY_MASK else "alt" if form & ALT_SHINY_MASK else "plain"
					key = (species(enc) == scyther, kind)
					counts[key] = counts.get(key, 0) + 1
		finally:
			game.close()
	return counts


def total(counts, scyther):
	return sum(n for (is_scyther, _), n in counts.items() if is_scyther == scyther)


def test_the_swarm_takes_its_share_of_the_wanderers(park_counts):
	"""The swarm takes the roster's two heaviest rows, 30% + 30%."""
	share = total(park_counts, True) / (total(park_counts, True) + total(park_counts, False))
	assert 0.57 <= share <= 0.63, "Scyther should be about 60%% of the park's wanderers, not %.1f%%" % (share * 100)


def test_an_alternate_shiny_swarm_shows_more_alternates_than_plain_shinies(park_counts):
	"""4 in 5 of the swarm's shinies are alternates: the usual 1 in 5 flipped."""
	plain = park_counts.get((True, "plain"), 0)
	alt = park_counts.get((True, "alt"), 0)
	assert plain + alt >= 30, "too few shiny Scyther (%d) for 1/512 over these entries" % (plain + alt)
	assert alt / (plain + alt) >= 0.6, "%d alternate and %d plain shiny Scyther" % (alt, plain)


def test_the_parks_own_mon_can_be_shiny(park_counts):
	shiny = park_counts.get((False, "plain"), 0) + park_counts.get((False, "alt"), 0)
	assert shiny > 0, "none of the park's own wanderers came up shiny"
