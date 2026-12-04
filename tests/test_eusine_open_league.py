"""Eusine joins the Open League.

On Tin Tower 1F, where he stands once Ho-Oh has been fought, Eusine takes on the Elite Four too if
the player holds every badge: talking to him then sets EVENT_EUSINE_JOINED_OPEN_LEAGUE, and from
then on the Open League can roll him into any seat, champion included. Before that it never does.

His party: Hypno, Gengar, Electrode, Ampharos, his ace a Suicune in Ditto's colours
(SUICUNE_DITTO_FORM, his alone: a redrawn front, Suicune's back), nicknamed SUICUNE?, and
Politoed, whom only the champion seat sends out. His room is Will's, with that Suicune beside him."""

import re

from harness import constants, data
from harness import legendaries as L
from harness.alt_shiny import call
from harness.forms import form_constant
from test_kanto_rb_trainers import room_partner, roster
from test_legendary_respawn_special import screen_lines_until_idle, talk, tin_tower_after_suicune
from test_level_scaling import set_badges, species_index

JOINED = "EVENT_EUSINE_JOINED_OPEN_LEAGUE"
EUSINE_SPOT = (8, 4) # below him on Tin Tower 1F
LINEUP_SEATS = 5
MON_NAME_LENGTH = 11


def test_his_party():
	party = data.party(data.parties(), "MYSTICALMAN", "EUSINE_ELITE_FOUR")
	assert party["type"] == "TRAINERTYPE_FORM | TRAINERTYPE_ITEM | TRAINERTYPE_MOVES"
	assert [(mon["species"], mon["form"]) for mon in party["mons"]] == [
		("HYPNO", "PLAIN_FORM"), ("GENGAR", "PLAIN_FORM"), ("ELECTRODE", "PLAIN_FORM"),
		("AMPHAROS", "PLAIN_FORM"), ("SUICUNE", "SUICUNE_DITTO_FORM"), ("POLITOED", "PLAIN_FORM")]
	assert all(mon["item"] != "NO_ITEM" and len(mon["moves"]) == 4 for mon in party["mons"])


def test_his_roster_entry():
	text = data.read("data/events/elite_four_roster.asm")
	row = re.search(r"^\te4_roster \.Eusine,(.*)$", text, re.M).group(1).split(",")
	fields = [field.strip() for field in row]
	assert fields[:2] == ["MYSTICALMAN", "EUSINE_ELITE_FOUR"]
	assert fields[6:9] == ["E4_LAYOUT_WILL", "SUICUNE", "SUICUNE_DITTO_FORM"]
	assert fields[-1] == JOINED
	assert fields[2] == ".EusineNicknames"
	assert fields[3] == "0", "no flags: he can be champion"


def test_the_room_partner_is_his_suicune(game):
	species, form = room_partner(game, "E4_ROSTER_EUSINE")
	assert species == species_index()["SUICUNE"]
	assert form == form_constant("SUICUNE_DITTO_FORM")


def ot_nickname(game, slot):
	charmap = constants.charmap()
	name = ""
	for i in range(MON_NAME_LENGTH):
		byte = game.peek("wOTPartyMonNicknames", slot * MON_NAME_LENGTH + i)
		if byte == 0x50: # "@"
			return name
		name += charmap[byte]
	return name


def test_his_suicune_is_called_suicune_question_mark(game):
	"""In an Elite Four seat (the first five) and as champion (all six)."""
	roster_ids = roster()
	classes = [name for name, _ in data.trainer_classes()]
	for seat in (0, 4):
		lineup = ["WILL", "KOGA", "BRUNO", "KAREN", "LANCE"]
		lineup[seat] = "EUSINE"
		for i, member in enumerate(lineup):
			game.poke("wEliteFourLineup", roster_ids["E4_ROSTER_" + member], i)
		game.poke("wOtherTrainerClass", classes.index("MYSTICALMAN"))
		game.poke("wOtherTrainerID", dict(data.trainer_classes())["MYSTICALMAN"]["EUSINE_ELITE_FOUR"])
		game.poke("wEliteFourSeatBattle", seat + 1)
		call(game, "ReadTrainerParty")
		game.poke("wEliteFourSeatBattle", 0)
		names = [ot_nickname(game, slot) for slot in range(game.peek("wOTPartyCount"))]
		want = ["HYPNO", "GENGAR", "ELECTRODE", "AMPHAROS", "SUICUNE?", "POLITOED"]
		assert names == want[:5 if seat == 0 else 6], names


def rolls(game, count):
	"""The lineups of `count` fresh rolls."""
	lineups = []
	for _ in range(count):
		for seat in range(LINEUP_SEATS):
			game.poke("wEliteFourLineup", 0, seat)
		call(game, "RollEliteFourLineup")
		lineups.append(list(game.peek("wEliteFourLineup", 0, LINEUP_SEATS)))
	return lineups


def test_never_rolled_before_he_joins(game):
	eusine = roster()["E4_ROSTER_EUSINE"]
	game.set_event_flag(JOINED, False)
	assert not any(eusine in lineup for lineup in rolls(game, 80))


def test_rolled_once_he_joins(game):
	eusine = roster()["E4_ROSTER_EUSINE"]
	game.set_event_flag(JOINED)
	lineups = rolls(game, 80)
	assert any(eusine in lineup for lineup in lineups)


def talk_to_eusine(game):
	L.enter(game, "TIN_TOWER_1F", *EUSINE_SPOT)
	assert game.object_shown("TinTower1F", "TINTOWER1F_EUSINE")
	talk(game, "up")
	return " ".join(screen_lines_until_idle(game))


def after_ho_oh(game):
	tin_tower_after_suicune(game)
	game.set_event_flag("EVENT_FOUGHT_HO_OH")


def test_without_every_badge_he_only_talks_of_ho_oh(game):
	after_ho_oh(game)
	set_badges(game, 15)
	said = talk_to_eusine(game)
	assert "rainbow" in said.lower() or "RAINBOW" in said, said
	assert "16 BADGES" not in said
	assert not game.event_flag(JOINED)


def test_with_every_badge_he_joins(game):
	after_ho_oh(game)
	set_badges(game, 16)
	said = talk_to_eusine(game)
	assert "16 BADGES!" in said and "Look for me there," in said, said
	assert game.event_flag(JOINED)
	said = talk_to_eusine(game)
	assert "See you at" in said and "16 BADGES" not in said, said


def rom_bytes(game, symbol, offset, count):
	bank, address = game.pyboy.symbol_lookup(symbol)
	return [game.pyboy.memory[bank, address + offset + i] for i in range(count)]


def test_the_form_draws_its_own_front_and_suicunes_back(game):
	pointers = rom_bytes(game, "SuicunePicPointers", 0, 12)
	entries = [(pointers[i], pointers[i + 1] | pointers[i + 2] << 8) for i in range(0, 12, 3)]
	look = lambda name: game.pyboy.symbol_lookup(name)
	assert entries == [look("SuicuneFrontpic"), look("SuicuneBackpic"), look("SuicuneDittoFrontpic"),
		look("SuicuneBackpic")]


def pal_colors(path):
	"""The two RGB lines of a .pal file, as little-endian 15-bit colours."""
	text = (constants.ROOT / path).read_text(encoding="utf-8")
	out = []
	for r, g, b in re.findall(r"RGB (\d+), (\d+), (\d+)", text):
		value = int(r) | int(g) << 5 | int(b) << 10
		out += [value & 0xff, value >> 8]
	return out


def test_the_form_has_dittos_colors(game):
	normal = (constants.ROOT / "gfx" / "pokemon" / "suicune_ditto" / "normal.gbcpal").read_bytes()
	row = rom_bytes(game, "SuicunePalettes", 8, 8)
	assert row[:4] == list(normal[2:6]), "the redrawn front's own colours"
	assert row[4:] == pal_colors("gfx/pokemon/ditto/shiny.pal"), "Ditto's shiny colours"


def test_the_harness_counts_const_skip_n():
	"""The JUGGLER high score's ten flags end in `const_skip 9`; the harness once counted that as one,
	so every flag after them was eight short."""
	flags = constants.event_flags()
	assert flags[JOINED] == flags["EVENT_JUGGLER_HIGH_SCORE_BIT_0"] + 10
