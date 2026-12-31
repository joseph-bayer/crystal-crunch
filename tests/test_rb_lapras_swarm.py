"""The Union Cave Lapras, and the RB Lapras swarm that's gone.

Talking to the Lapras (Union Cave B2F, Fridays) sets EVENT_MET_UNION_CAVE_LAPRAS before its battle,
so catching it, beating it and running from it all count. That flag once gated the RB Lapras swarm
on Route 21, which was cut."""

from harness import data
from harness import overworld as O

from test_alt_shiny import swarm_ids

MET_LAPRAS = "EVENT_MET_UNION_CAVE_LAPRAS"
FRIDAY = 5 # SUNDAY is 0
PLAYER_SURF = 4
LAPRAS_HOME = (11, 31)
BELOW_LAPRAS = (11, 32) # on the water, facing up


def make_it_friday(game):
	"""Shift the clock's start day so today is a Friday; the game rereads the clock each frame."""
	game.poke("wStartDay", (game.peek("wStartDay") + FRIDAY - game.peek("wCurDay") % 7) % 7)
	game.wait(10)
	assert game.peek("wCurDay") % 7 == FRIDAY


def test_talking_to_the_lapras_marks_it_met(game):
	make_it_friday(game)
	game.warp("UNION_CAVE_B2F", *BELOW_LAPRAS)
	game.poke("wPlayerState", PLAYER_SURF)
	game.wait(30)
	lapras = O.struct_for_object(game, "UnionCaveB2F", "UNIONCAVEB2F_LAPRAS")
	assert lapras is not None and O.struct_position(game, lapras) == LAPRAS_HOME
	assert not game.event_flag(MET_LAPRAS)
	game.press("up", after=10)
	game.press("a")
	for _ in range(20):
		game.wait(10)
		if game.event_flag(MET_LAPRAS):
			break
	assert game.event_flag(MET_LAPRAS), "talking to it sets the flag, before its battle"
	assert game.peek("wScriptRunning"), "and its script goes on into the battle"


def test_there_is_no_rb_lapras_swarm():
	"""The Route 21 swarm was cut: RB Lapras is to be a gift instead."""
	assert "SWARM_LAPRAS_RB" not in swarm_ids()
	text = data.read("data/wild/swarms.asm")
	assert "LAPRAS" not in text
