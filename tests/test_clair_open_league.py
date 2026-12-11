"""Clair in the Open League: her Dragonite is an alternate shiny."""

from harness import data


def test_her_dragonite_is_alt_shiny():
	party = data.party(data.parties(), "CLAIR", "CLAIR_ELITE_FOUR")
	assert party["type"] == "TRAINERTYPE_FORM | TRAINERTYPE_ITEM | TRAINERTYPE_MOVES"
	assert [(mon["species"], mon["form"]) for mon in party["mons"]] == [
		("DRAGONAIR", "PLAIN_FORM"), ("GYARADOS", "PLAIN_FORM"), ("LAPRAS", "PLAIN_FORM"),
		("DRAGONAIR", "PLAIN_FORM"), ("KINGDRA", "PLAIN_FORM"), ("DRAGONITE", "SHINY_MASK | ALT_SHINY_MASK")]
	assert all(mon["item"] != "NO_ITEM" and len(mon["moves"]) == 4 for mon in party["mons"])
