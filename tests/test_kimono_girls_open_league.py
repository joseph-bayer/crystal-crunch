"""The Kimono Girls join the Open League.

All five battle as one trainer, KIMONO GIRLS (class KIMONO, name GIRLS), drawn with their own group
pic. They're in the roster from the start, can take any seat, champion included, and fight in Koga's
room with Espeon beside them, and as champion give the usual Hall of Fame speech in the plural
("allow us"). Their team is one of each Eeveelution, then an Eevee with Psychic,
Thunderbolt, Flamethrower and Surf, which only the champion seat sends out.

Battle text treats a trainer that stands for several people as plural: the Kimono Girls and the
Twins "want to battle!", "were defeated!" and "are about to use". The radio's People & Places show
never names the KIMONO class."""

import re

import pytest

from harness import constants, data
from harness.alt_shiny import call
from test_eusine_open_league import ot_nickname, rolls
from test_kanto_rb_trainers import room_partner, roster
from test_level_scaling import species_index

EEVEE_MOVES = ("PSYCHIC_M", "THUNDERBOLT", "FLAMETHROWER", "SURF")


def test_their_party():
	party = data.party(data.parties(), "KIMONO", "KIMONO_GIRLS_ELITE_FOUR")
	assert party["name"] == "GIRLS"
	assert party["type"] == "TRAINERTYPE_ITEM | TRAINERTYPE_MOVES"
	assert [mon["species"] for mon in party["mons"]] == [
		"JOLTEON", "FLAREON", "VAPOREON", "UMBREON", "ESPEON", "EEVEE"]
	assert all(mon["item"] != "NO_ITEM" and len(mon["moves"]) == 4 for mon in party["mons"])
	assert party["mons"][5]["moves"] == EEVEE_MOVES


def test_their_roster_entry():
	text = data.read("data/events/elite_four_roster.asm")
	row = re.search(r"^\te4_roster \.KimonoGirls,(.*)$", text, re.M).group(1).split(",")
	fields = [field.strip() for field in row]
	assert fields[:2] == ["KIMONO", "KIMONO_GIRLS_ELITE_FOUR"]
	assert fields[3] == "0", "no flags: they can be champion"
	assert fields[4:9] == ["SPRITE_KIMONO_GIRL", "PAL_NPC_RED", "E4_LAYOUT_KOGA", "ESPEON", "PLAIN_FORM"]
	assert fields[-1] == "-1", "no unlock event: in the roster from the start"


def test_their_hall_of_fame_speech_says_us():
	"""The usual Open League speech, with "allow us" for "allow me": five of them say it."""
	text = data.read("data/events/elite_four_roster.asm")
	row = re.search(r"^	e4_roster \.KimonoGirls,(.*)$", text, re.M).group(1).split(",")
	assert row[-2].strip() == "KimonoGirlsEliteFourHallOfFameText"
	lines = data.read("data/text/elite_four_lines.asm")
	speech = lines.split("KimonoGirlsEliteFourHallOfFameText:", 1)[1].split("	done", 1)[0]
	assert '"<PLAY_G>, allow us"' in speech
	assert "allow me" not in speech


def test_the_room_partner_is_espeon(game):
	species, form = room_partner(game, "E4_ROSTER_KIMONO_GIRLS")
	assert species == species_index()["ESPEON"]
	assert form == 0


def test_rolled_from_the_start(game):
	kimono = roster()["E4_ROSTER_KIMONO_GIRLS"]
	assert any(kimono in lineup for lineup in rolls(game, 80))


def read_their_party(game, seat):
	ids = roster()
	lineup = ["WILL", "KOGA", "BRUNO", "KAREN", "LANCE"]
	lineup[seat] = "KIMONO_GIRLS"
	for i, member in enumerate(lineup):
		game.poke("wEliteFourLineup", ids["E4_ROSTER_" + member], i)
	classes = [name for name, _ in data.trainer_classes()]
	game.poke("wOtherTrainerClass", classes.index("KIMONO"))
	game.poke("wOtherTrainerID", dict(data.trainer_classes())["KIMONO"]["KIMONO_GIRLS_ELITE_FOUR"])
	game.poke("wEliteFourSeatBattle", seat + 1)
	call(game, "ReadTrainerParty")
	game.poke("wEliteFourSeatBattle", 0)
	return [ot_nickname(game, slot) for slot in range(game.peek("wOTPartyCount"))]


def test_a_seat_sends_out_the_five_eeveelutions(game):
	assert read_their_party(game, 0) == ["JOLTEON", "FLAREON", "VAPOREON", "UMBREON", "ESPEON"]


def test_the_champion_seat_adds_the_eevee(game):
	assert read_their_party(game, 4) == [
		"JOLTEON", "FLAREON", "VAPOREON", "UMBREON", "ESPEON", "EEVEE"]


def test_their_pic_is_the_group_pic(game):
	bank, address = game.pyboy.symbol_lookup("TrainerPicPointers")
	kimono = [name for name, _ in data.trainer_classes()].index("KIMONO")
	entry = address + (kimono - 1) * 3
	pointer = (game.pyboy.memory[bank, entry], game.pyboy.memory[bank, entry + 1]
		| game.pyboy.memory[bank, entry + 2] << 8)
	assert pointer == game.pyboy.symbol_lookup("KimonoGirlsPic")


def test_the_radio_never_names_kimono():
	text = data.read("data/radio/pnp_hidden_people.asm")
	always_hidden = text.split("PnP_HiddenPeople_BeatE4:")[0]
	assert re.search(r"^\tdb KIMONO\b", always_hidden, re.M)


# Plural trainers

def plural_choice(game, trainer_class, link=False):
	"""What PluralTrainerText picks between hl = 1 (one trainer) and de = 2 (several)."""
	classes = [name for name, _ in data.trainer_classes()]
	game.poke("wOtherTrainerClass", classes.index(trainer_class))
	game.poke("wLinkMode", 1 if link else 0)
	try:
		return call(game, "PluralTrainerText", hl=1, de=2)["hl"]
	finally:
		game.poke("wLinkMode", 0)


@pytest.mark.parametrize("trainer_class", ["KIMONO", "TWINS"])
def test_several_trainers_take_the_plural_text(game, trainer_class):
	assert plural_choice(game, trainer_class) == 2


@pytest.mark.parametrize("trainer_class", ["KIMONO_GIRL", "YOUNGSTER", "CHAMPION"])
def test_one_trainer_keeps_the_singular_text(game, trainer_class):
	assert plural_choice(game, trainer_class) == 1


def test_a_link_battle_is_never_plural(game):
	assert plural_choice(game, "TWINS", link=True) == 1


@pytest.mark.parametrize("singular, plural, verb", [
	("WantsToBattleText", "WantToBattleText", "want to battle!"),
	("BattleText_EnemyWasDefeated", "BattleText_EnemiesWereDefeated", "were defeated!"),
	("BattleText_EnemyIsAboutToUseWillPlayerChangeMon",
		"BattleText_EnemiesAreAboutToUseWillPlayerChangeMon", "are about to use"),
])
def test_each_present_tense_text_has_a_plural(singular, plural, verb):
	text = data.read("data/text/battle.asm")
	assert re.search(r"^%s:+[^\n]*\n\ttext \"<ENEMY>\"\n\tline \"%s\"" % (plural, re.escape(verb)), text, re.M)
	core = data.read("engine/battle/core.asm")
	assert re.search(r"ld hl, %s\n\tld de, %s\n\tcall PluralTrainerText" % (singular, plural), core)
