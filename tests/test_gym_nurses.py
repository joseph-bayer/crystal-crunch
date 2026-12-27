"""A nurse by every gym's entrance but Seafoam's and Olivine's, a Chansey beside her, and a Chansey beside every Pokémon Center
nurse.

The gym nurse (GymNurseScript) asks yes/no and heals with the heal jingle, no machine; a follower
that had fainted comes back out after it. A gym's Chansey heals too (ChanseyHealScript, see
test_chansey_heal.py); a Pokémon Center's Chansey (ChanseyScript) only cries when talked to."""

import glob
import os
import re

import pytest

from harness import constants, data, overworld
from harness import followers as F
from harness.forms import party_struct_length

# map file: (nurse, Chansey), the tiles the owner picked. Seafoam and Olivine have neither.
GYMS = {
	"VioletGym": ((2, 13), (1, 13)), "AzaleaGym": ((3, 14), (2, 14)), "GoldenrodGym": ((1, 16), (0, 16)),
	"EcruteakGym": ((2, 15), (1, 15)), "CianwoodGym": ((2, 15), (1, 15)),
	"MahoganyGym": ((2, 15), (1, 15)), "BlackthornGym1F": ((7, 15), (8, 15)), "PewterGym": ((1, 11), (0, 11)),
	"CeruleanGym": ((3, 14), (2, 14)), "VermilionGym": ((2, 15), (1, 15)), "CeladonGym": ((2, 15), (1, 15)),
	"FuchsiaGym": ((2, 15), (1, 15)), "SaffronGym": ((10, 13), (9, 13)), "ViridianGym": ((3, 14), (2, 14)),
}
CENTERS = sorted(os.path.basename(p)[:-4] for p in glob.glob(str(constants.ROOT / "maps/*Pokecenter1F.asm")))

OBJECT = re.compile(r"object_event\s+(\d+),\s*(\d+),\s*(\w+),.*OBJECTTYPE_SCRIPT, 0, (\w+), [\w-]+")

# Violet Gym: the player below the nurse, facing up
VIOLET_TALK_SPOT = (2, 14)
MUSIC_HEAL = 0x0d
HEAL_JINGLE_FRAMES = 135


def objects(map_file):
	return [(int(x), int(y), sprite, script) for x, y, sprite, script in OBJECT.findall(data.read("maps/%s.asm" % map_file))]


def jumpstd_of(map_file, label):
	m = re.search(r"^%s:\n\tjumpstd (\w+)" % label, data.read("maps/%s.asm" % map_file), re.M)
	return m and m.group(1)


def chansey_slot(map_file):
	"""The SPRITE_OW_MON_n that CHANSEY has in the map's OverworldMonObjects row."""
	const = data.map_constants_by_file()[map_file]
	block = re.search(r"\tow_mon_map %s\n((?:\tow_mon .*\n)*)" % const, data.read("data/maps/overworld_mons.asm")).group(1)
	names = [line.split()[1].rstrip(",") for line in block.splitlines()]
	assert names.count("CHANSEY") == 1, names
	return names.index("CHANSEY") + 1


@pytest.mark.parametrize("map_file", sorted(GYMS))
def test_every_gym_has_a_nurse_and_a_chansey(map_file):
	nurse, chansey = GYMS[map_file]
	objs = objects(map_file)
	nurses = [o for o in objs if o[2] == "SPRITE_NURSE"]
	assert [(x, y) for x, y, _, _ in nurses] == [nurse]
	assert jumpstd_of(map_file, nurses[0][3]) == "GymNurseScript"
	sprite = "SPRITE_OW_MON_%d" % chansey_slot(map_file)
	chanseys = [o for o in objs if o[2] == sprite and jumpstd_of(map_file, o[3]) == "ChanseyHealScript"]
	assert [(x, y) for x, y, _, _ in chanseys] == [chansey]


@pytest.mark.parametrize("map_file", sorted(GYMS))
def test_the_gym_nurse_and_chansey_stand_on_floor(map_file):
	"""Azalea's, Goldenrod's and Mahogany's Chansey stand where a flower box, a planter and a
	pillar's end were: their blocks were changed to floor there."""
	col = overworld.collision(map_file)
	assert [col[tile] for tile in GYMS[map_file]] == ["FLOOR", "FLOOR"]


@pytest.mark.parametrize("map_file", ["SeafoamGym", "OlivineGym"])
def test_these_gyms_have_no_nurse_or_chansey(map_file):
	objs = objects(map_file)
	assert not [o for o in objs if o[2] == "SPRITE_NURSE"]
	assert not [o for o in objs if o[3] and jumpstd_of(map_file, o[3]) in ("ChanseyScript", "ChanseyHealScript")]


@pytest.mark.parametrize("map_file", CENTERS)
def test_every_pokemon_center_has_a_chansey_right_of_the_nurse(map_file):
	objs = objects(map_file)
	(nx, ny), = [(x, y) for x, y, sprite, _ in objs if sprite == "SPRITE_NURSE"]
	sprite = "SPRITE_OW_MON_%d" % chansey_slot(map_file)
	chanseys = [(x, y) for x, y, s, script in objs if s == sprite and jumpstd_of(map_file, script) == "ChanseyScript"]
	assert chanseys == [(nx + 1, ny)]


def word(game, symbol, slot):
	high, low = game.peek(symbol, slot * party_struct_length(game), 2)
	return high << 8 | low


def set_hp(game, slot, value):
	game.poke("wPartyMon1HP", value >> 8, slot * party_struct_length(game))
	game.poke("wPartyMon1HP", value & 0xff, slot * party_struct_length(game) + 1)


def talk_to_violet_nurse(game, answer):
	"""Talk to Violet Gym's nurse and answer her yes/no. Returns the frame the jingle started on
	(None if it didn't) and the frame the map music came back on."""
	game.warp("VIOLET_GYM", *VIOLET_TALK_SPOT)
	game.press("up")
	game.press("a", after=0)
	seen = []
	for _ in range(60):
		game.wait(10)
		seen.append(game.screen_text())
		if "YES" in seen[-1]:
			break
		game.press("a", after=0)
	else:
		raise AssertionError("the nurse never asked. The screen:\n" + game.screen_text())
	assert "Shall we heal your" in seen[-1]
	# The greeting already says she heals: the Pokémon Center's "We can heal your #MON to perfect
	# health." isn't repeated
	assert not [text for text in seen if "perfect" in text], "she said the Pokémon Center's line"
	# Counting starts as A is let go: with the press's settling frames first, a jingle that starts
	# within them would be counted from the first frame after, shorter than it played.
	game.choose(answer.upper(), after=0)
	start = back = None
	for frame in range(900):
		game.wait(1)
		music = game.peek("wMusicID")
		if start is None and music == MUSIC_HEAL:
			start = frame
		elif start is not None and back is None and music != MUSIC_HEAL:
			back = frame
		playing = start is not None and back is None
		if frame % 30 == 29 and not playing:
			if F.script_done(game):
				break
			game.pyboy.button("a", 3) # let go 3 frames on, while this loop goes on counting
	return start, back


def test_the_gym_nurse_heals_on_yes(game):
	F.take_radio_items(game)
	set_hp(game, 0, 1)
	start, back = talk_to_violet_nurse(game, "yes")
	assert word(game, "wPartyMon1HP", 0) == word(game, "wPartyMon1MaxHP", 0), "YES should heal the party"
	assert start is not None, "the heal jingle didn't play"
	assert back is not None and HEAL_JINGLE_FRAMES <= back - start <= HEAL_JINGLE_FRAMES + 8, \
		"the map music should come back as the jingle ends (%s frames)" % (back - start if back else None)


def test_the_gym_nurse_leaves_the_party_on_no(game):
	F.take_radio_items(game)
	set_hp(game, 0, 1)
	start, _ = talk_to_violet_nurse(game, "no")
	assert word(game, "wPartyMon1HP", 0) == 1, "NO shouldn't heal"
	assert start is None, "the jingle played without a heal"


def test_a_fainted_follower_comes_back_after_the_gym_heal(game):
	F.take_radio_items(game)
	slot = game.peek("wFollowerPartySlot") - 1
	assert slot >= 0, "nobody is following"
	set_hp(game, slot, 0)
	game.warp("VIOLET_GYM", *VIOLET_TALK_SPOT) # a map loaded with the follower fainted: nobody out
	assert not F.object_field(game, F.FOLLOWER_STRUCT, F.OBJECT_SPRITE), "the fainted follower is out"
	talk_to_violet_nurse(game, "yes")
	assert F.object_field(game, F.FOLLOWER_STRUCT, F.OBJECT_SPRITE), "the healed follower should come back out"


def test_chansey_cries(game):
	game.warp("VIOLET_POKECENTER_1F", 4, 3)
	game.press("up") # the counter is between: talk across it
	game.press("a", after=0)
	for _ in range(30):
		game.wait(10)
		if "CHANSEY: Chansey!" in game.screen_text():
			break
	else:
		raise AssertionError("Chansey said nothing. The screen:\n" + game.screen_text())
