"""Healing at a Pokémon Center: the party comes back healed, and the nurse's waits are short. The
pauses are just long enough for each turn to show, the balls go onto the machine every 10 frames,
and the script waits out the heal jingle and no longer.

The heal is timed from answering YES to "Thank you for waiting", the stretch with no buttons to
press: the follower going to the nurse, the turns, the machine and the jingle. With six Pokémon it
takes about 350 frames; with the old waits it took 738.

The follower does what Pikachu does in Yellow: it steps to the player's side and hops onto the
counter, the nurse has it for the heal, and it's back on the counter afterwards, a follower that had
fainted too, to hop down after the player. No Poké Ball, and with nobody out, no waiting for it."""

import pytest

from harness import data
from harness.forms import take_radio_items

# wFollowerFlags bits (constants/ram_constants.asm)
FOLLOWER_INVISIBLE = 1 << 0
FOLLOWER_IN_POKEBALL = 1 << 3

# Cherrygrove's nurse stands at (3, 1), behind the counter; from (3, 3), facing up, A talks to her.
NURSE_SPOT = ("CHERRYGROVE_POKECENTER_1F", 3, 3)
# The most frames from YES to "Thank you for waiting" with six Pokémon: room over today's 378, well
# under the old 738
HEAL_FRAME_BUDGET = 450


def hp(game, slot):
	length = game._address("wPartyMon2")[1] - game._address("wPartyMon1")[1]
	high, low = game.peek("wPartyMon1HP", slot * length, 2)
	return high << 8 | low


def max_hp(game, slot):
	length = game._address("wPartyMon2")[1] - game._address("wPartyMon1")[1]
	high, low = game.peek("wPartyMon1MaxHP", slot * length, 2)
	return high << 8 | low


def follower(game):
	"""The follower object's tile, and whether it's drawn."""
	x, y = game.peek("wObject1MapX") - 4, game.peek("wObject1MapY") - 4
	return (x, y), not game.peek("wObject1Flags") & 1 and game.peek("wObject1Sprite") != 0


def walk_up_to_the_nurse(game, spot=NURSE_SPOT):
	"""From the tile below the spot, so the follower ends up right behind the player."""
	name, x, y = spot
	game.warp(name, x, y + 1)
	for _ in range(4):
		if game.position() == (x, y):
			break
		game.step("up")
		game.wait(20)
	assert game.position() == (x, y)


def heal(game, walk_up=False, watch=None, spot=NURSE_SPOT):
	"""Talk to the nurse, say YES, and return the frames until she hands the party back.
	watch(game) runs every frame of that."""
	if walk_up:
		walk_up_to_the_nurse(game, spot)
	else:
		game.warp(*spot)
		game.press("up")
	game.press("a")
	for _ in range(30):
		if "YES" in game.screen_text():
			break
		game.press("a", after=20)
	game.choose("YES")
	frames = 0
	while "Thank you for" not in game.screen_text():
		if watch:
			watch(game)
		game.wait(1)
		frames += 1
		assert frames < 2000, "the nurse never handed the party back:\n" + game.screen_text()
	for _ in range(30):
		if game.peek("wScriptRunning") == 0 and game.peek("wWindowStackSize") == 0:
			break
		game.press("a", after=20)
	return frames


def test_the_nurse_heals_the_party_quickly(game):
	take_radio_items(game)
	assert game.peek("wPartyCount") == 6
	# One Pokémon down to 1 HP, one fainted
	length = game._address("wPartyMon2")[1] - game._address("wPartyMon1")[1]
	game.poke("wPartyMon1HP", 0, 0)
	game.poke("wPartyMon1HP", 1, 1)
	game.poke("wPartyMon1HP", 0, 2 * length)
	game.poke("wPartyMon1HP", 0, 2 * length + 1)
	assert hp(game, 0) == 1 and hp(game, 2) == 0
	frames = heal(game)
	for slot in range(6):
		assert hp(game, slot) == max_hp(game, slot), "party slot %d isn't healed" % slot
	assert frames <= HEAL_FRAME_BUDGET, "the heal took %d frames" % frames


# Azalea's Center has nobody beside the healing spot; Cherrygrove's has someone on its left (so do
# Mahogany's, Olivine's and Pewter's), and the follower goes round by the right instead
@pytest.mark.parametrize("spot, side", [(("AZALEA_POKECENTER_1F", 3, 3), -1), (NURSE_SPOT, 1)],
	ids=["left", "right_past_someone"])
def test_the_follower_hops_onto_the_counter_like_pikachu(game, spot, side):
	take_radio_items(game)
	_, x, y = spot
	hop = data.global_constants().values["STEP_TYPE_NPC_HOP"]
	seen = []
	hopped = []

	def watch(game):
		(tile, shown) = follower(game)
		if not seen or seen[-1] != (tile, shown):
			seen.append((tile, shown))
		on_counter = tile == (x, y - 1)
		if on_counter and game.peek("wObject1StepType") == hop:
			hopped.append(True)
		elif on_counter and shown:
			# up on its top from the moment it lands or is put back, though no objects run in the
			# script's pauses and its text: it used to stand at the front until the text closed
			assert game.peek("wObject1SpriteYOffset") == 0x100 - 3, "low on the counter"
		assert not game.peek("wFollowerFlags") & FOLLOWER_IN_POKEBALL, "no Poké Ball"

	heal(game, walk_up=True, watch=watch, spot=spot)
	tiles = [tile for tile, _ in seen]
	assert seen[0] == ((x, y + 1), True), "it starts behind the player: %s" % seen
	assert (x + side, y) in tiles, "it should step to the player's side: %s" % seen
	assert (x - side, y) not in tiles, "nor onto someone standing on the other: %s" % seen
	assert tiles.index((x + side, y)) < tiles.index((x, y - 1)), seen
	assert hopped, "it should hop onto the counter"
	assert ((x, y - 1), False) in seen, "the nurse should have it, hidden, for the heal: %s" % seen
	assert follower(game) == ((x, y - 1), True), "it should be back on the counter: %s" % (follower(game),)
	game.wait(20)
	assert game.peek("wObject1SpriteYOffset") == 0x100 - 3, "it sits 3 pixels up, on the counter's top"
	game.step("down")
	game.wait(30)
	assert follower(game) == ((x, y), True), "it should hop down after the player"
	assert game.peek("wObject1SpriteYOffset") == 0, "and back down on the floor"


def follower_oam(game):
	"""The shadow OAM entries drawn from the follower's tiles: its object struct's 12, standing or
	walking (bit 7)."""
	first = game.peek("wObject1SpriteTile") & 0x7f
	raw = game.peek("wShadowOAM", 0, 160)
	return [raw[i:i + 4] for i in range(0, 160, 4) if first <= raw[i + 2] & 0x7f < first + 12]


def test_the_follower_is_not_drawn_while_the_nurse_has_it(game):
	"""Its hidden flag was set, but the script's pauses and the machine don't run the objects, so it
	stayed drawn on the counter through the heal."""
	take_radio_items(game)
	hidden = []

	def watch(game):
		if game.peek("wObject1Flags") & 1:
			hidden.append(True)
			if game.peek("hOAMUpdate"):
				return # caught mid-rewrite, which the screen never gets
			if len(hidden) == 1:
				return # the redraw that follows the flag can end in the next frame
			assert not follower_oam(game), "it's hidden, yet drawn: %s" % follower_oam(game)

	heal(game, walk_up=True, watch=watch)
	assert len(hidden) > 100, "the nurse should have it for the heal"
	assert follower_oam(game), "it should be drawn again on the counter"


def test_the_follower_keeps_up_running_away_from_the_counter(game):
	"""Its hop down off the counter took a walking step's 16 frames, so a running player left it a
	tile behind. Now it takes the player's step: 8 frames running, a whole arc."""
	take_radio_items(game)
	heal(game, walk_up=True)
	_, x, y = NURSE_SPOT
	hop = data.global_constants().values["STEP_TYPE_NPC_HOP"]
	pyboy = game.pyboy
	pyboy.button_press("b")
	pyboy.button_press("down")
	hop_frames, gap = 0, 0
	for _ in range(24): # three running steps, ending short of the door
		game.wait(1)
		if game.peek("wObject1StepType") == hop:
			hop_frames += 1
		(px, py), ((fx, fy), shown) = game.position(), follower(game)
		gap = max(gap, abs(px - fx) + abs(py - fy))
	pyboy.button_release("down")
	pyboy.button_release("b")
	game.wait(30)
	assert 7 <= hop_frames <= 8, "the hop should take a running step: %d frames" % hop_frames
	assert gap <= 1, "it fell %d tiles behind" % gap
	(px, py) = game.position()
	assert py == y + 3, game.position()
	assert follower(game) == ((px, py - 1), True), "right behind the player: %s" % (follower(game),)


def test_with_no_follower_out_there_is_no_waiting_for_it(game):
	take_radio_items(game)
	with_follower = heal(game, walk_up=True)
	game.poke("wFollowerPartySlot", 0) # nobody follows
	game.warp("CHERRYGROVE_CITY", 29, 4) # a map load clears the follower away
	nobody = heal(game, walk_up=True)
	assert nobody < with_follower - 30, "%d frames with nobody, %d with a follower" % (nobody, with_follower)
	assert not follower(game)[1], "nobody should come out"


def test_a_fainted_follower_comes_back_on_the_counter(game):
	"""It used to appear in the room's top-left corner and creep along the wall."""
	take_radio_items(game)
	game.poke("wPartyMon1HP", 0, 0)
	game.poke("wPartyMon1HP", 0, 1)
	game.warp("CHERRYGROVE_CITY", 29, 4) # the map loads with the follower fainted
	heal(game, walk_up=True)
	_, x, y = NURSE_SPOT
	assert follower(game) == ((x, y - 1), True), follower(game)
	game.step("down")
	game.wait(30)
	assert follower(game) == ((x, y), True), "it should follow"


def test_the_follower_comes_back_after_the_pokerus_news(game):
	"""The Pokérus branch ended the script with the follower still shut in its ball."""
	take_radio_items(game)
	game.poke("wPartyMon1PokerusStatus", 0x13)
	_, x, y = NURSE_SPOT
	walk_up_to_the_nurse(game)
	game.press("a")
	for _ in range(80):
		if game.peek("wScriptRunning") == 0 and game.peek("wWindowStackSize") == 0:
			break
		if "YES" in game.screen_text():
			game.choose("YES")
		game.press("a", after=20)
	caught = 1 << data.global_constants().values["STATUSFLAGS_CAUGHT_POKERUS_F"]
	assert game.peek("wStatusFlags") & caught, "the nurse should have brought up Pokérus"
	assert follower(game) == ((x, y - 1), True), follower(game)
	game.step("down")
	game.wait(30)
	assert follower(game) == ((x, y), True), "it should follow"
