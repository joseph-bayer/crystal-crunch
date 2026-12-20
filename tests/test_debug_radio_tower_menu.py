"""The debug Scientist's STORY -> WARPS -> RADIO TOWER menu: Team Rocket's takeover before, during or
after, set the way the game sets it, then a warp onto Radio Tower 3F below the nurse's spot."""

import pytest

from harness.legendaries import SCIENTIST_SPOT, idle, wait_until
from test_radio_tower_nurse import NURSE, CHANSEY, BELOW_THE_NURSE, shown_at

# state -> (flag, set?) the game leaves behind at that point
FLAGS = {
	"BEFORE": {"EVENT_RADIO_TOWER_ROCKET_TAKEOVER": True, "EVENT_RADIO_TOWER_CIVILIANS_AFTER": True,
		"EVENT_GOLDENROD_CITY_ROCKET_TAKEOVER": True, "EVENT_GOLDENROD_CITY_CIVILIANS": False,
		"EVENT_CLEARED_RADIO_TOWER": False},
	"DURING": {"EVENT_RADIO_TOWER_ROCKET_TAKEOVER": False, "EVENT_RADIO_TOWER_CIVILIANS_AFTER": True,
		"EVENT_GOLDENROD_CITY_ROCKET_TAKEOVER": False, "EVENT_GOLDENROD_CITY_CIVILIANS": True,
		"EVENT_CLEARED_RADIO_TOWER": False},
	"AFTER": {"EVENT_RADIO_TOWER_ROCKET_TAKEOVER": True, "EVENT_RADIO_TOWER_CIVILIANS_AFTER": False,
		"EVENT_GOLDENROD_CITY_ROCKET_TAKEOVER": True, "EVENT_GOLDENROD_CITY_CIVILIANS": False,
		"EVENT_CLEARED_RADIO_TOWER": True},
}


def radio_tower_menu(game, state):
	game.warp("PLAYERS_HOUSE_2F", *SCIENTIST_SPOT)
	game.press("up")
	game.press("a")
	game.wait_for_text("WARPS")
	game.choose("WARPS")
	game.wait_for_text("RADIO TOWER")
	game.choose("RADIO TOWER")
	game.wait_for_text(state)
	game.choose(state)
	wait_until(game, lambda: game.in_map("RADIO_TOWER_3F") and idle(game), "the warp to 3F")


@pytest.mark.parametrize("state", sorted(FLAGS))
def test_each_state_sets_the_takeover_flags_and_warps_to_3f(game, state):
	radio_tower_menu(game, state)
	assert game.position() == BELOW_THE_NURSE
	for flag, value in FLAGS[state].items():
		assert bool(game.event_flag(flag)) == value, flag
	# ENGINE_ROCKETS_IN_RADIO_TOWER is bit 0 (STATUSFLAGS2_ROCKETS_IN_RADIO_TOWER_F) of wStatusFlags2
	assert bool(game.peek("wStatusFlags2") & 1) == (state == "DURING")
	there = state == "DURING"
	assert shown_at(game, "RADIOTOWER3F_NURSE") == (there and NURSE)
	assert shown_at(game, "RADIOTOWER3F_CHANSEY") == (there and CHANSEY)


@pytest.mark.parametrize("then", ["BEFORE", "DURING"])
def test_after_can_be_undone(game, then):
	radio_tower_menu(game, "AFTER")
	radio_tower_menu(game, then)
	for flag, value in FLAGS[then].items():
		assert bool(game.event_flag(flag)) == value, flag


def test_during_lets_the_nurse_tell_her_story_again(game):
	game.set_event_flag("EVENT_RADIO_TOWER_NURSE_TOLD_STORY", True)
	radio_tower_menu(game, "DURING")
	assert not game.event_flag("EVENT_RADIO_TOWER_NURSE_TOLD_STORY")
