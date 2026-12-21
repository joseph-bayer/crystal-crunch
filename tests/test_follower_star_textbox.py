"""The follower's star in the party menu is a font tile in its own red palette. On the sixth party
slot it sits on the text box's top row. Opening a box there (TAKE, or a field move's "Can't use that
here.") sent the box's tiles a few frames before its colors, so its border showed red where the star
was (reported 2026-12-21). Closing the box, the party screen's colors came back before its tiles, so
the star's red showed on a leftover border tile for a few frames (reported the same day, in bgb)."""

import pytest

from harness import alt_shiny as A
from test_older_amber import give_mon, set_moves

STAR = 0xC3 # "★"
STAR_PAL, TEXT_PAL = 4, 7 # FOLLOWER_MARK_PAL, PAL_BG_TEXT
CELL = (3, 12) # the sixth slot's star, the box's top row


def shown_cell(game):
	"""The tile and palette the screen has at the star's cell."""
	x, y = CELL
	scy, scx, lcdc = (game.pyboy.memory[a] for a in (0xff42, 0xff43, 0xff40))
	base = 0x9c00 if lcdc & 0x08 else 0x9800
	address = base + ((scy // 8 + y) % 32) * 32 + (scx // 8 + x) % 32
	return game.pyboy.memory[0, address], game.pyboy.memory[1, address] & 7


def six_with_the_follower_last(game):
	for name in "BCDEFG":
		give_mon(game, "PIDGEY", 0, name, level=10)
	game.poke("wFollowerPartySlot", 6)
	game.warp("NEW_BARK_TOWN", 5, 7)


def open_the_sixth(game):
	game.press("start")
	game.wait(30)
	game.choose("POKéMON")
	game.wait(90)
	for _ in range(5):
		game.press("down", after=8)
	game.press("a", after=40)
	assert shown_cell(game) == (STAR, STAR_PAL), "the star should be on the sixth slot"


def press_and_watch(game, frames=60):
	"""Press A on the highlighted option and every frame from then on, note any frame showing
	another tile in the star's palette."""
	red = []
	game.pyboy.button_press("a")
	for frame in range(frames):
		game.wait(1)
		if frame == 4:
			game.pyboy.button_release("a")
		tile, pal = shown_cell(game)
		if pal == STAR_PAL and tile != STAR:
			red.append((frame, hex(tile)))
	return red


def test_take_opens_its_box_without_a_red_border(game):
	six_with_the_follower_last(game)
	game.poke("wPartyMon6Item", A.item_id(game, "BERRY"))
	open_the_sixth(game)
	game.choose("ITEM")
	game.wait(30)
	game.press("down", after=20) # TAKE
	red = press_and_watch(game)
	assert "Took BERRY" in game.screen_text()
	assert not red, "the box's border showed in the star's red: %s" % red
	assert shown_cell(game)[1] == TEXT_PAL


def test_a_field_move_that_fails_shows_no_red_border(game):
	six_with_the_follower_last(game)
	set_moves(game, 5, "HEADBUTT")
	open_the_sixth(game)
	game.wait(30)
	for _ in range(6):
		if "▶HEADBUTT" in game.screen_text():
			break
		game.press("up", after=20)
	red = press_and_watch(game, 120)
	assert "use that" in game.screen_text(), game.screen_text() # "Can't use that here."
	assert not red, "the star's red showed on another tile: %s" % red


def test_closing_takes_box_shows_no_red_border(game):
	six_with_the_follower_last(game)
	game.poke("wPartyMon6Item", A.item_id(game, "BERRY"))
	open_the_sixth(game)
	game.choose("ITEM")
	game.wait(30)
	game.press("down", after=20) # TAKE
	press_and_watch(game)
	game.wait(30)
	red = press_and_watch(game, 120) # closes the box; the party menu comes back
	assert shown_cell(game) == (STAR, STAR_PAL), "the star should be back"
	assert not red, "the star's red showed on another tile: %s" % red
