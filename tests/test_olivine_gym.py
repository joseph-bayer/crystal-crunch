"""Olivine Gym: Jasmine's Steelix is away with her while she tends Amphy at the lighthouse, and comes
back with her. It used to stand by her empty spot the whole time."""

ENTRANCE = ("OLIVINE_GYM", 4, 14)
JASMINE_AWAY = "EVENT_OLIVINE_GYM_JASMINE" # set while she's at the lighthouse


def test_while_jasmine_is_at_the_lighthouse_her_steelix_is_gone_too(game):
	assert game.event_flag(JASMINE_AWAY), "a new game starts with her at the lighthouse"
	game.warp(*ENTRANCE)
	assert not game.object_shown("OlivineGym", "OLIVINEGYM_JASMINE")
	assert not game.object_shown("OlivineGym", "OLIVINEGYM_STEELIX")
	assert game.object_shown("OlivineGym", "OLIVINEGYM_GYM_GUIDE")


def test_once_jasmine_is_back_her_steelix_is_too(game):
	game.set_event_flag(JASMINE_AWAY, False) # as the lighthouse does after the medicine
	game.warp(*ENTRANCE)
	assert game.object_shown("OlivineGym", "OLIVINEGYM_JASMINE")
	assert game.object_shown("OlivineGym", "OLIVINEGYM_STEELIX")
