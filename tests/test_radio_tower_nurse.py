"""A nurse and her Chansey on Radio Tower 3F, there only during Team Rocket's takeover: the nurse at
(7,4), where the super nerd stands once it's over, and the Chansey on her right. The first time she
tells how they got caught there, then she says she can help and heals like a gym nurse
(NurseHealScript)."""

import pytest

from harness import followers as F
from harness.overworld import struct_for_object, struct_position
from test_gym_nurses import set_hp, word

MAP = "RadioTower3F"
NURSE, CHANSEY = (7, 4), (8, 4)
BELOW_THE_NURSE = (7, 5)
STORY, HELP, ASK = "CHANSEY and I were", "If you need our", "Shall we heal your"

# EVENT_RADIO_TOWER_ROCKET_TAKEOVER and EVENT_RADIO_TOWER_CIVILIANS_AFTER: both set from a new game,
# both cleared or set as the takeover starts and ends
STATES = {"before": (True, True), "during": (False, True), "after": (True, False)}


def to_the_tower(game, state, at=BELOW_THE_NURSE):
	F.take_radio_items(game)
	game.poke("wRepelEffect", 250)
	takeover, civilians_after = STATES[state]
	game.set_event_flag("EVENT_RADIO_TOWER_ROCKET_TAKEOVER", takeover)
	game.set_event_flag("EVENT_RADIO_TOWER_CIVILIANS_AFTER", civilians_after)
	game.warp("RADIO_TOWER_3F", *at)


def shown_at(game, object_const):
	struct = struct_for_object(game, MAP, object_const)
	return struct is not None and struct_position(game, struct)


@pytest.mark.parametrize("state", sorted(STATES))
def test_she_and_chansey_are_there_only_during_the_takeover(game, state):
	to_the_tower(game, state)
	there = state == "during"
	assert shown_at(game, "RADIOTOWER3F_NURSE") == (there and NURSE)
	assert shown_at(game, "RADIOTOWER3F_CHANSEY") == (there and CHANSEY)
	# the super nerd takes her spot once it's over
	assert shown_at(game, "RADIOTOWER3F_SUPER_NERD") == (state == "after" and NURSE)


def talk(game, answer="yes", already_talking=False):
	"""Talk to her from below and answer her yes/no. Returns every screen of text she showed."""
	if not already_talking:
		game.press("up") # she's in the way: this only turns the player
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
	game.choose(answer.upper())
	for frame in range(900):
		game.wait(1)
		if frame % 30 == 29:
			seen.append(game.screen_text())
			if F.script_done(game):
				break
			game.press("a", after=0)
	return "\n".join(seen)


def test_she_tells_her_story_once_and_heals(game):
	to_the_tower(game, "during")
	set_hp(game, 0, 1)
	first = talk(game)
	assert STORY in first and "and took over!" in first
	assert first.index(STORY) < first.index(HELP) < first.index(ASK)
	assert word(game, "wPartyMon1HP", 0) == word(game, "wPartyMon1MaxHP", 0), "YES should heal the party"
	assert game.event_flag("EVENT_RADIO_TOWER_NURSE_TOLD_STORY")
	set_hp(game, 0, 1)
	again = talk(game)
	assert STORY not in again
	assert again.index(HELP) < again.index(ASK)
	assert word(game, "wPartyMon1HP", 0) == word(game, "wPartyMon1MaxHP", 0)


def test_no_leaves_the_party_as_it_is(game):
	to_the_tower(game, "during")
	set_hp(game, 0, 1)
	talk(game, "no")
	assert word(game, "wPartyMon1HP", 0) == 1


def test_chansey_cries(game):
	"""She heals too (test_chansey_heal.py): here she's only told NO."""
	to_the_tower(game, "during", at=(8, 5))
	game.press("up")
	game.press("a", after=0)
	for _ in range(30):
		game.wait(10)
		if "CHANSEY: Chansey!" in game.screen_text():
			break
	else:
		raise AssertionError("Chansey said nothing. The screen:\n" + game.screen_text())
	set_hp(game, 0, 1)
	text = talk(game, "no", already_talking=True)
	assert "CHANSEY wants to" in text and "CHANSEY: Chansey!" in text
	assert word(game, "wPartyMon1HP", 0) == 1


def test_the_grunt_above_walks_up_to_the_player_through_nobody(game):
	"""The grunt at (6,2) faces down with a range of 3. The Chansey stands to the nurse's right, out
	of his column: on her left, (6,4), he'd see the player at (6,5) past it and walk onto it."""
	to_the_tower(game, "during", at=(5, 5))
	grunt = struct_for_object(game, MAP, "RADIOTOWER3F_ROCKET2")
	assert struct_position(game, grunt) == (6, 2)
	theirs = [struct_for_object(game, MAP, const) for const in ("RADIOTOWER3F_NURSE", "RADIOTOWER3F_CHANSEY")]
	game.step("right")
	for _ in range(300):
		game.wait(1)
		here = struct_position(game, grunt)
		assert here not in [struct_position(game, s) for s in theirs], "the grunt walked onto %s" % (here,)
		if here == (6, 4):
			break
	assert struct_position(game, grunt) == (6, 4), "the grunt should walk up beside the player"
