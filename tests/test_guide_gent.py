"""Cherrygrove's Guide Gent, who stops a new player to offer the tour and the Map Card.

His music starts with his "!", the way a trainer's does, rather than after the player says yes. If
the player turns the tour down, the town's music comes back when his box closes."""

from harness import followers as F
from test_blackjack import music, music_constants

# The gent stands at (33, 6); stepping onto (33, 7) from the east stops the player.
EAST_OF_THE_GENT = (34, 7)
EMOTE_FRAMES = 30


def meet_the_gent(game):
	"""Walk onto his tile and play until his first line is up. Returns the frames from the step to
	his music starting, and to his text appearing."""
	F.take_radio_items(game)
	game.warp("CHERRYGROVE_CITY", *EAST_OF_THE_GENT)
	songs = music_constants()
	assert music(game) == songs["MUSIC_CHERRYGROVE_CITY"]

	game.pyboy.button_press("left") # held until the step lands, so it walks rather than turns
	music_at = text_at = None
	for frame in range(600):
		game.wait(1)
		if game.position() != EAST_OF_THE_GENT:
			game.pyboy.button_release("left")
		if music_at is None and music(game) == songs["MUSIC_SHOW_ME_AROUND"]:
			music_at = frame
		if "rookie" in game.screen_text():
			text_at = frame
			break
	return music_at, text_at


def test_his_music_starts_with_the_exclamation(game):
	music_at, text_at = meet_the_gent(game)
	assert text_at is not None, "his first line never appeared:\n" + game.screen_text()
	assert music_at is not None, "his music didn't start before his first line"
	assert text_at - music_at >= EMOTE_FRAMES, (music_at, text_at)


def test_turning_the_tour_down_brings_the_town_music_back(game):
	songs = music_constants()
	meet_the_gent(game)
	for _ in range(10):
		game.wait(40)
		if "YES" in game.screen_text():
			break
		game.press("a", hold=6, after=20)
	game.choose("NO")
	for _ in range(8):
		game.wait(60)
		if music(game) == songs["MUSIC_CHERRYGROVE_CITY"] and not game.peek("wScriptRunning"):
			break
		game.press("a", hold=6, after=30)
	assert not game.peek("wScriptRunning"), "the scene didn't end:\n" + game.screen_text()
	assert music(game) == songs["MUSIC_CHERRYGROVE_CITY"]
