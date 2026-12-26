"""The Chansey beside a gym nurse, and the Radio Tower's during the takeover (ChanseyHealScript): she
turns to the player, cries "Chansey!", asks "CHANSEY wants to heal your #MON!" and heals on YES the
way the gym nurse does, with the heal jingle and none of the nurse's lines. YES or NO, she ends on
"Chansey!" again. The Chansey beside a Pokémon Center nurse (ChanseyScript) only cries."""

from harness import followers as F
from harness.overworld import NUM_OBJECT_STRUCTS, OBJECT_DIRECTION, OBJECT_SPRITE, struct_field, struct_position
from test_gym_nurses import CENTERS, GYMS, HEAL_JINGLE_FRAMES, MUSIC_HEAL, jumpstd_of, objects, set_hp, word
from test_radio_tower_nurse import to_the_tower

CHANSEY_SAYS, CHANSEY_ASKS = "CHANSEY: Chansey!", "CHANSEY wants to"
NURSE_LINES = ("Shall we heal your", "may I see your", "Thank you for", "fully healed", "We hope to see you")

# Violet Gym's Chansey at (1,13): the tile below her is a wall, so she's talked to from her left
VIOLET_CHANSEY = (1, 13)
VIOLET_LEFT_OF_CHANSEY = (0, 13)
OW_LEFT = 8


def test_every_gym_and_radio_tower_chansey_heals():
	for map_file in sorted(GYMS) + ["RadioTower3F"]:
		assert jumpstd_of(map_file, "%sChanseyScript" % map_file) == "ChanseyHealScript", map_file
	for map_file in CENTERS:
		scripts = {jumpstd_of(map_file, script) for _, _, _, script in objects(map_file)}
		assert "ChanseyScript" in scripts and "ChanseyHealScript" not in scripts, map_file


def talk_to_chansey(game, direction, answer):
	"""Face `direction`, talk to Chansey there and answer her yes/no. Returns every screen of text
	shown while her script ran, in order, the frame the jingle started on (None if it didn't) and the
	frame the map music came back on."""
	game.press(direction) # she's in the way: this only turns the player
	game.press("a", after=0)
	seen = []
	for _ in range(60):
		game.wait(10)
		seen.append(game.screen_text())
		if "YES" in seen[-1]:
			break
		game.press("a", after=0)
	else:
		raise AssertionError("Chansey never asked. The screen:\n" + game.screen_text())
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
			seen.append(game.screen_text())
			game.pyboy.button("a", 3) # let go 3 frames on, while this loop goes on counting
	else:
		raise AssertionError("Chansey's text never closed. The screen:\n" + game.screen_text())
	return seen, start, back


def check_the_talk(seen):
	"""She cries before she asks, ends on her cry, and says none of the nurse's lines."""
	asked = next(i for i, text in enumerate(seen) if CHANSEY_ASKS in text)
	assert [text for text in seen[:asked] if CHANSEY_SAYS in text], "no \"Chansey!\" before she asked"
	assert CHANSEY_SAYS in seen[-1], "she should end on \"Chansey!\". The screen:\n" + seen[-1]
	for line in NURSE_LINES:
		assert not [text for text in seen if line in text], "she said the nurse's %r" % line


def to_violet_chansey(game):
	F.take_radio_items(game)
	game.warp("VIOLET_GYM", *VIOLET_LEFT_OF_CHANSEY)


def violet_chansey_struct(game):
	for struct in range(NUM_OBJECT_STRUCTS):
		if struct != F.FOLLOWER_STRUCT and struct_field(game, struct, OBJECT_SPRITE) and struct_position(game, struct) == VIOLET_CHANSEY:
			return struct
	raise AssertionError("no Chansey at %s" % (VIOLET_CHANSEY,))


def test_the_gym_chansey_heals_on_yes(game):
	to_violet_chansey(game)
	set_hp(game, 0, 1)
	seen, start, back = talk_to_chansey(game, "right", "yes")
	assert word(game, "wPartyMon1HP", 0) == word(game, "wPartyMon1MaxHP", 0), "YES should heal the party"
	assert start is not None, "the heal jingle didn't play"
	assert back is not None and HEAL_JINGLE_FRAMES <= back - start <= HEAL_JINGLE_FRAMES + 8, \
		"the map music should come back as the jingle ends (%s frames)" % (back - start if back else None)
	check_the_talk(seen)


def test_the_gym_chansey_leaves_the_party_on_no(game):
	to_violet_chansey(game)
	set_hp(game, 0, 1)
	seen, start, _ = talk_to_chansey(game, "right", "no")
	assert word(game, "wPartyMon1HP", 0) == 1, "NO shouldn't heal"
	assert start is None, "the jingle played without a heal"
	check_the_talk(seen)


def test_the_gym_chansey_faces_the_player(game):
	to_violet_chansey(game)
	struct = violet_chansey_struct(game)
	assert struct_field(game, struct, OBJECT_DIRECTION) != OW_LEFT, "she should start facing down"
	game.press("right")
	game.press("a")
	game.wait(30)
	assert struct_field(game, struct, OBJECT_DIRECTION) == OW_LEFT, "she should turn to the player"


def test_a_fainted_follower_comes_back_after_chansey_heals(game):
	F.take_radio_items(game)
	slot = game.peek("wFollowerPartySlot") - 1
	assert slot >= 0, "nobody is following"
	set_hp(game, slot, 0)
	game.warp("VIOLET_GYM", *VIOLET_LEFT_OF_CHANSEY) # a map loaded with the follower fainted: nobody out
	assert not F.object_field(game, F.FOLLOWER_STRUCT, F.OBJECT_SPRITE), "the fainted follower is out"
	talk_to_chansey(game, "right", "yes")
	assert F.object_field(game, F.FOLLOWER_STRUCT, F.OBJECT_SPRITE), "the healed follower should come back out"


def test_the_radio_tower_chansey_heals(game):
	to_the_tower(game, "during", at=(8, 5))
	set_hp(game, 0, 1)
	seen, start, _ = talk_to_chansey(game, "up", "yes")
	assert word(game, "wPartyMon1HP", 0) == word(game, "wPartyMon1MaxHP", 0), "YES should heal the party"
	assert start is not None, "the heal jingle didn't play"
	check_the_talk(seen)
	assert not game.event_flag("EVENT_RADIO_TOWER_NURSE_TOLD_STORY"), "Chansey told the nurse's story"


def test_the_pokemon_center_chansey_only_cries(game):
	game.warp("VIOLET_POKECENTER_1F", 4, 3)
	game.press("up") # the counter is between: talk across it
	game.press("a", after=0)
	seen = []
	for _ in range(30):
		game.wait(10)
		if F.script_done(game):
			break
		seen.append(game.screen_text())
		if CHANSEY_SAYS in seen[-1]:
			game.press("a", after=0)
	else:
		raise AssertionError("Chansey's text never closed. The screen:\n" + game.screen_text())
	assert [text for text in seen if CHANSEY_SAYS in text], "Chansey said nothing"
	assert not [text for text in seen if "YES" in text or CHANSEY_ASKS in text], "the Pokémon Center Chansey asked"
