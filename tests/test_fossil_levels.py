"""Fossils revived at the Ruins of Alph research center come back at a level set by the player's
badges: the badge base level minus one, with the research center counting at most 6 badges, so
4, 9, 15, 20, 24, 27, then 30 from 6 badges on. The Older Amber's RB Aerodactyl stays level 50
(test_older_amber.py)."""

import pytest

from harness import alt_shiny as A
from harness.forms import party_field
from test_older_amber import FOSSIL_SCIENTIST, LAB, read_through, talk_to

FOSSILS = {
	"KABUTO": "EVENT_GAVE_SCIENTIST_DOME_FOSSIL",
	"OMANYTE": "EVENT_GAVE_SCIENTIST_HELIX_FOSSIL",
	"AERODACTYL": "EVENT_GAVE_SCIENTIST_OLD_AMBER",
}


def set_badges(game, count):
	johto = min(count, 8)
	game.poke("wJohtoBadges", (1 << johto) - 1)
	game.poke("wKantoBadges", (1 << (count - johto)) - 1)


def revive(game, species, badges):
	"""Collect a fossil the scientist already has; returns the new party slot."""
	set_badges(game, badges)
	game.set_event_flag(FOSSILS[species])
	game.set_event_flag("EVENT_MET_HIDDEN_POWER_SHAMAN") # her first-visit scene
	count = game.peek("wPartyCount")
	talk_to(game, LAB, FOSSIL_SCIENTIST)
	read_through(game, "b") # B: no nickname
	assert game.peek("wPartyCount") == count + 1
	assert game.peek("wPartySpecies", count) == A.species_id(game, species), "still the base form"
	assert not game.event_flag(FOSSILS[species])
	return count


@pytest.mark.parametrize("species", sorted(FOSSILS))
def test_fossil_after_bugsy_is_level_15(game, species):
	slot = revive(game, species, 2)
	assert party_field(game, slot, "Level") == 15


@pytest.mark.parametrize("badges, level", [(0, 4), (1, 9), (5, 27), (6, 30), (7, 30), (16, 30)])
def test_kabuto_scales_with_badges_up_to_30(game, badges, level):
	slot = revive(game, "KABUTO", badges)
	assert party_field(game, slot, "Level") == level
