"""Headbutt's tree shake. The shaking tree is a sprite whose tiles are borrowed: the font and the
player's sprite load over them when the shake ends. With a follower out, the player's reload held
the OAM copy back for a few frames, so the tree's sprites stayed on screen over the new tiles: a
blob in the tree's colors flashed over the tree as the shake ended."""

from harness import alt_shiny as A
from harness import followers as F
from test_older_amber import set_moves

TREE_SPOT = ("ROUTE_29", 10, 3) # below the headbutt tree at 10,2
TREE_TILES = range(0x80, 0x8c) # the cut grass, then the tree's two frames
TREE_PALETTE = 7


def headbutt_with_a_follower(game):
	"""A Sentret that knows Headbutt, following, faced up to the tree; then up to "did a HEADBUTT!"."""
	game.poke("wPartyCount", max(1, game.peek("wPartyCount")))
	F.set_party_species(game, 1, A.species_id(game, "SENTRET"))
	set_moves(game, 0, "HEADBUTT", "TACKLE")
	game.poke("wPartyMon1HP", 0)
	game.poke("wPartyMon1HP", 20, 1)
	game.poke("wPartyMon1MaxHP", 0)
	game.poke("wPartyMon1MaxHP", 20, 1)
	game.poke("wFollowerPartySlot", 1)
	map_name, x, y = TREE_SPOT
	game.warp(map_name, x, y + 2)
	game.step("up", 2)
	game.press("up", hold=2, after=20)
	assert game.position() == (x, y)
	game.press("a", hold=6, after=30)
	game.wait_for_text("tree", timeout=300)
	for _ in range(10):
		if "YES" in game.screen_text():
			break
		game.press("a", hold=6, after=40)
	game.choose("YES")
	game.wait_for_text("HEADBUTT!", timeout=300)
	game.wait(40)


def tree_sprites(game):
	"""The shown OAM entries drawing the shaking tree: its tiles, in its palette."""
	memory = game.pyboy.memory
	entries = [[memory[0xfe00 + i * 4 + j] for j in range(4)] for i in range(40)]
	return [e for e in entries if 0 < e[0] < 160 and e[2] in TREE_TILES and e[3] & 7 == TREE_PALETTE]


def tiles(game):
	return [game.pyboy.memory[0x8000 + tile * 16 + i] for tile in TREE_TILES for i in range(16)]


def test_the_tree_sprite_only_ever_shows_the_tree(game):
	headbutt_with_a_follower(game)
	game.press("a", hold=6, after=0) # on with the shake
	tree = None
	frames = 0
	for _ in range(400):
		game.wait(1)
		shown = tree_sprites(game)
		if shown:
			frames += 1
			if tree is None:
				tree = tiles(game)
			assert tiles(game) == tree, "the tree's sprites show tiles loaded over the tree's"
		elif tree is not None and game.peek("wScriptRunning") == 0:
			break
	assert frames > 30, "the tree never shook"
