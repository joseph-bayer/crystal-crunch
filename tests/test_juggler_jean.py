"""Juggler Jean in the Olivine Café, and his circus Teddiursa and Ursaring.

He is a talk-to trainer, at any badge count: talking starts his battle; once beaten
(EVENT_BEAT_JUGGLER_JEAN) he puts the JUGGLER card on the Pokégear (ENGINE_JUGGLER_CARD) and then only
talks. His party is three Electrode, a Mr. Mime and an Ursaring in its circus form, all scaled with
the player's badges: below level 30 badge scaling sends each line's first stage, Voltorb for
Electrode and, keeping the circus form, Teddiursa for Ursaring."""

import re

import pytest

from harness import constants, data
from harness.alt_shiny import call
from harness.followers import index_of_id
from harness.forms import form_constant, ot_party_field, press_until, take_radio_items
from test_level_scaling import go_to_map, set_badges, species_index

FORM_MASK = 0x1f
BEAT_JEAN = "EVENT_BEAT_JUGGLER_JEAN"
BELOW_JEAN = (1, 2) # Jean stands at (1, 1), facing down


def juggler_card(game):
	"""Whether the JUGGLER card's bit is set in wPokegearFlags."""
	block = data.read("constants/ram_constants.asm").split("; wPokegearFlags::")[1]
	bit = 0
	for line in block.splitlines():
		if re.match(r"\s*const POKEGEAR_JUGGLER_CARD_F\b", line):
			break
		if re.match(r"\s*const(_skip)?\b", line):
			bit += 1
	return bool(game.peek("wPokegearFlags") & (1 << bit))


def jean_ids():
	classes = data.trainer_classes()
	return [name for name, _ in classes].index("JUGGLER"), dict(classes)["JUGGLER"]["JEAN"]


@pytest.mark.parametrize("species", ["TEDDIURSA", "URSARING"])
def test_the_circus_form_exists(species):
	"""Both stages have it, in the same slot, so it stays as badge scaling changes the stage."""
	text = data.read("constants/pokemon_constants.asm")
	assert re.search(r"DEF NUM_%s_FORMS EQU const_value ; 2\b" % species, text)
	assert form_constant("%s_CIRCUS_FORM" % species) == 1


@pytest.mark.parametrize("species", ["TEDDIURSA", "URSARING"])
def test_the_circus_form_shows_no_symbol(species):
	"""No form symbol, in battle or anywhere: the species' master row is 0."""
	text = data.read("data/pokemon/cosmetic_form_symbols.asm")
	assert re.search(r"^\tdw 0\s*; %s \(" % species, text, re.M)


def test_jeans_party():
	party = data.party(data.parties(), "JUGGLER", "JEAN")
	assert party["name"] == "JEAN"
	assert "TRAINERTYPE_FORM" in party["type"]
	assert [(mon["species"], mon["form"]) for mon in party["mons"]] == \
		[("ELECTRODE", "PLAIN_FORM")] * 3 + [("MR__MIME", "PLAIN_FORM"), ("URSARING", "URSARING_CIRCUS_FORM")]
	assert [mon["level"] for mon in party["mons"]] == [data.ScaledLevel(offset) for offset in JEAN_OFFSETS]


def test_jean_is_fought_in_the_cafe():
	assert ("JUGGLER", "JEAN") in data.trainer_battles()["maps/OlivineCafe.asm"]


def read_jeans_party(game, badges):
	"""Read his party in the café at a badge count: [(species index, level, form)]."""
	set_badges(game, badges)
	go_to_map(game, "OLIVINE_CAFE")
	trainer_class, trainer = jean_ids()
	game.poke("wOtherTrainerClass", trainer_class)
	game.poke("wOtherTrainerID", trainer)
	call(game, "ReadTrainerParty")
	assert game.peek("wOTPartyCount") == len(JEAN_OFFSETS)
	return [(index_of_id(game, game.peek("wOTPartySpecies", slot)), ot_party_field(game, slot, "Level"),
		ot_party_field(game, slot, "Form") & FORM_MASK) for slot in range(len(JEAN_OFFSETS))]


# Each mon's level against the badges' level
JEAN_OFFSETS = [-3, -3, -3, 1, 2]

def test_the_cafe_counts_every_badge():
	"""No badge cap for the café: Jean keeps rising to 16 badges."""
	caps = data.read("data/trainers/badge_scaling_caps.asm")
	assert not re.search(r"^\tmap_id OLIVINE_CAFE\b", caps, re.M)


@pytest.mark.parametrize("badges", range(17))
def test_reading_jeans_party_scales_with_the_badges(game, badges):
	"""Each mon at its offset from the badges' level, every badge counting; below 30 an Electrode is
	a Voltorb and the circus Ursaring a circus Teddiursa."""
	index = species_index()
	electrode, mime, bear = (data.ScaledLevel(offset).at(badges) for offset in JEAN_OFFSETS[2:])
	ball = "ELECTRODE" if electrode >= 30 else "VOLTORB"
	ursa = "URSARING" if bear >= 30 else "TEDDIURSA"
	assert read_jeans_party(game, badges) == [(index[ball], electrode, 0)] * 3 + [
		(index["MR__MIME"], mime, 0), (index[ursa], bear, form_constant(ursa + "_CIRCUS_FORM"))]


def talk_to_jean(game):
	game.warp("OLIVINE_CAFE", *BELOW_JEAN)
	game.press("up", after=10)
	game.press("a")


def test_talking_to_jean_starts_his_battle(game):
	take_radio_items(game) # a party to battle with
	trainer_class, trainer = jean_ids()
	talk_to_jean(game)
	game.wait_for_text("circus")
	press_until(game, lambda: game.peek("wBattleMode") == 2, "Jean's battle")
	assert game.peek("wOtherTrainerClass") == trainer_class
	assert game.peek("wOtherTrainerID") == trainer
	assert not game.event_flag(BEAT_JEAN), "only a win marks him beaten"
	assert not juggler_card(game)


def test_after_his_battle_he_installs_the_card_once(game):
	"""With him marked beaten and no card yet (as right after the win), talking runs his after-battle
	lines: the card goes on with its message, and he doesn't battle."""
	game.set_event_flag(BEAT_JEAN)
	assert not juggler_card(game)
	talk_to_jean(game)
	game.wait_for_text("clear from")
	press_until(game, lambda: "got the BALL" in game.screen_text(), "the card message")
	press_until(game, lambda: juggler_card(game), "the card flag")
	press_until(game, lambda: game.peek("wScriptRunning") == 0, "the end of his script")
	assert game.peek("wBattleMode") == 0

	# Again: he only talks, no second card message
	game.wait(30)
	game.press("a")
	game.wait_for_text("just juggle")
	for _ in range(30):
		assert "got the BALL" not in game.screen_text()
		assert "treat your" not in game.screen_text()
		if game.peek("wScriptRunning") == 0:
			break
		game.press("a")
	assert game.peek("wBattleMode") == 0
	assert juggler_card(game) and game.event_flag(BEAT_JEAN)


def test_every_juggler_wears_the_juggler_sprite_in_blue():
	"""Jean and the other Jugglers on the maps, and the class in the Battle Tower, use SPRITE_JUGGLER;
	its sheet's own colour and every Juggler object's is blue."""
	objects = []
	for path in sorted((data.ROOT / "maps").glob("*.asm")):
		for line in path.read_text(encoding="utf-8").splitlines():
			if re.match(r"\s*object_event\b", line) and re.search(r"\bTrainerJuggler|JugglerJeanScript\b", line):
				objects.append((path.name, line))
	assert len(objects) == 4, objects
	for name, line in objects:
		fields = [field.strip() for field in line.split("object_event")[1].split(",")]
		assert fields[2] == "SPRITE_JUGGLER" and fields[8] == "PAL_NPC_BLUE", (name, line)
	sprites = data.read("data/sprites/sprites.asm")
	assert re.search(r"^\toverworld_sprite JugglerSpriteGFX, 12, WALKING_SPRITE, PAL_OW_BLUE$", sprites, re.M)
	rows = re.findall(r"^\tdb (SPRITE_\w+)", data.read("data/trainers/sprites.asm"), re.M)
	assert rows[jean_ids()[0] - 1] == "SPRITE_JUGGLER", "the class's Battle Tower sprite"
