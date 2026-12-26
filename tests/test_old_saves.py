"""Saves from earlier releases keep loading (tests/fixtures/saves/README.md).

Each save is continued in the current build, and the three saved blocks it lands in WRAM are
compared with the save's own copies of them: they must match, apart from what continuing a game
changes by itself. Then the player walks, and in the save made before Elm's starter, picks it."""

import re

import pytest

from harness import Game, constants, rom_path
from harness import bag as B
from harness import followers as F

SAVES = constants.ROOT / "tests" / "fixtures" / "saves"
SRAM_BANK_SIZE = 0x2000
SRAM_START = 0xa000
MAPSTATUS_HANDLE = 2

# The saved WRAM blocks and their copies in the save
BLOCKS = [("wPlayerData", "sPlayerData"), ("wCurMapData", "sCurMapData"), ("wPokemonData", "sPokemonData")]

# What continuing changes by itself (the releases that made these saves do the same): the play
# clock runs, the map's sprites take up their animation, spawning the player sets its facing (saved
# as $ff), and the roaming Pokémon note the map you're on. Loading the map also points at its warp,
# coord and bg event tables (ReadMapEvents) and its scene scripts and callbacks (ReadMapScripts)
# afresh, and those move in ROM whenever the map's script changes, as the bedroom's debug script
# and Elm's lab's injected-starter scene do; for the same reason each map object takes its script
# address from the map's object_events again (wMapNObjectScript). And a save from before the swarms had SRAM blocks of
# their own has its swarms moved out of wPlayerData's old bytes (wV1*), which are zeroed
# (test_swarm_radio.test_a_v1_save_keeps_its_swarms). Older saves cleared the fruit trees the next
# time one was talked to; one whose all-trees flag is still clear has them cleared and the flag set
# by the first daily check (wDailyFlags1, wFruitTreeFlags; test_fruit_trees). A save from before
# the Berries pocket has its berries and apricorns moved out of the ITEMS pocket (wItems,
# wNumItems), which saved_bag_migrated checks on its own.
CHANGES_ON_CONTINUE = ("wGameTime", "wObject", "wPlayerFacing", "wRoamMons_CurMap",
	"wCurMapWarpEventsPointer", "wCurMapCoordEventsPointer", "wCurMapBGEventsPointer",
	"wCurMapSceneScriptsPointer", "wCurMapCallbacksPointer", "wV1", "wDailyFlags1", "wFruitTreeFlags")

CHERRYGROVE = ["v1.0_cherrygrove.sav", "1.1_cherrygrove.sav"]


def continue_game(game):
	"""From power-on, CONTINUE the saved game and wait until the player can move."""
	game.wait(400)
	for _ in range(30):
		if "CONTINUE" in game.screen_text():
			break
		game.press("a", after=30)
	assert "CONTINUE" in game.screen_text(), "no CONTINUE: the save wasn't accepted\n" + game.screen_text()
	game.choose("CONTINUE")
	game.wait(55)
	game.press("a", hold=6, after=10) # past the save's summary
	for _ in range(100):
		game.wait(10)
		if game.peek("wMapStatus") == MAPSTATUS_HANDLE:
			break
	game.wait(240)
	assert game.peek("wMapStatus") == MAPSTATUS_HANDLE, "never reached the map:\n" + game.screen_text()
	assert game.peek("wScriptRunning") == 0 and game.peek("wWindowStackSize") == 0


def saved_block(data, game, symbol, length):
	bank, address = game.pyboy.symbol_lookup(symbol)
	offset = bank * SRAM_BANK_SIZE + address - SRAM_START
	return list(data[offset:offset + length])


def wram_block(game, symbol, length):
	return game.peek(symbol, 0, length)


def label_at(game, symbol, offset):
	"""The name of the WRAM label at or before symbol + offset."""
	bank, start = game.pyboy.symbol_lookup(symbol)
	best = (start, symbol)
	for line in game.rom.with_suffix(".sym").read_text(encoding="utf-8", errors="replace").splitlines():
		parts = line.split()
		if len(parts) != 2 or ":" not in parts[0]:
			continue
		sym_bank, sym_address = parts[0].split(":")
		try:
			sym_bank, sym_address = int(sym_bank, 16), int(sym_address, 16)
		except ValueError:
			continue
		if sym_bank == bank and best[0] < sym_address <= start + offset:
			best = (sym_address, parts[1])
	return best[1]


def load(name):
	path = SAVES / name
	game = Game(rom_path(), save=path)
	return game, path.read_bytes()


@pytest.fixture
def close_after():
	games = []
	yield games.append
	for game in games:
		game.close()


@pytest.mark.parametrize("name", CHERRYGROVE + ["v1.0_before_starter.sav"])
def test_saved_data_comes_back(name, close_after):
	game, data = load(name)
	close_after(game)
	continue_game(game)
	for wram, sram in BLOCKS:
		length = game._address(wram + "End")[1] - game._address(wram)[1]
		saved = saved_block(data, game, sram, length)
		loaded = wram_block(game, wram, length)
		changed = sorted({label_at(game, wram, i) for i, (a, b) in enumerate(zip(saved, loaded)) if a != b})
		if wram == "wPlayerData":
			saved_bag_migrated(game, saved)
			changed = [label for label in changed if label not in ("wItems", "wNumItems")]
		unexpected = [label for label in changed if not label.startswith(CHANGES_ON_CONTINUE)
			and not re.fullmatch(r"wMap\d+ObjectScript", label)]
		assert not unexpected, "%s: %s changed on loading" % (wram, unexpected)


def saved_stacks(game, player_data):
	"""The ITEMS pocket's (index, quantity) stacks in a saved copy of wPlayerData."""
	start = game._address("wNumItems")[1] - game._address("wPlayerData")[1]
	count = player_data[start]
	raw = player_data[start + 1:start + 1 + count * 3]
	return [(raw[i] << 8 | raw[i + 1], raw[i + 2]) for i in range(0, len(raw), 3)]


def saved_bag_migrated(game, player_data):
	"""An older save's berries and apricorns left the ITEMS pocket for the Berries pocket, and
	nothing else in the pocket changed."""
	kept, counts = B.migrated_bag(saved_stacks(game, player_data))
	assert B.items_pocket(game) == kept
	assert B.berry_counts(game) == counts


@pytest.mark.parametrize("name", CHERRYGROVE)
def test_an_old_saves_berries_go_to_the_berries_pocket(name, close_after):
	"""The debug radio's items include berries and apricorns, saved in the ITEMS pocket: on
	loading they're in the Berries pocket, and the ITEMS pocket has closed up behind them."""
	game, data = load(name)
	close_after(game)
	stacks = saved_stacks(game, saved_block(data, game, "sPlayerData",
		game._address("wPlayerDataEnd")[1] - game._address("wPlayerData")[1]))
	kept, counts = B.migrated_bag(stacks)
	assert len(kept) < len(stacks), "the save should have some berries or apricorns to move"
	continue_game(game)
	assert B.items_pocket(game) == kept
	assert B.berry_counts(game) == counts
	assert any(counts.values())


@pytest.mark.parametrize("name", CHERRYGROVE)
def test_continue_in_cherrygrove(name, close_after):
	game, _ = load(name)
	close_after(game)
	continue_game(game)
	assert game.in_map("CHERRYGROVE_CITY")
	assert game.position() == (17, 8)
	assert game.peek("wPartyCount") == 6
	assert game.peek("wFollowerPartySlot") == 1
	assert F.object_field(game, F.FOLLOWER_STRUCT, F.OBJECT_SPRITE), "the follower isn't out"
	game.press("left", hold=8, after=40)
	game.press("left", hold=8, after=40)
	assert game.position() == (15, 8), "the player should be able to walk"


def test_starter_from_a_save_made_before_it(close_after):
	"""A v1.0 save with an empty party and nobody chosen to follow: Elm's starter joins and follows,
	and the scene changes only what it does in a new game (tests/test_nobody_following.py)."""
	import test_nobody_following as T

	game, _ = load("v1.0_before_starter.sav")
	close_after(game)
	continue_game(game)
	assert game.peek("wPartyCount") == 0
	assert game.peek("wFollowerPartySlot") == 0
	game.poke("wElmsLabSceneID", 1) # SCENE_ELMSLAB_CANT_LEAVE: met Elm, the starters are out
	game.set_event_flag("EVENT_COP_IN_ELMS_LAB", True)
	game.set_event_flag("EVENT_CHIKORITA_POKEBALL_IN_ELMS_LAB", False)
	start = game.save_state()
	game.poke("wFollowerPartySlot", 1)
	as_a_new_game = T.pick_chikorita(game)
	game.load_state(start)
	changed = T.pick_chikorita(game)
	assert game.peek("wPartyCount") == 1
	assert game.peek("wFollowerPartySlot") == 1, "the starter should follow"
	assert F.object_field(game, F.FOLLOWER_STRUCT, F.OBJECT_SPRITE), "the starter isn't out"
	extra = sorted(changed - as_a_new_game)
	assert not extra, "the scene changed other sprites' tiles (bank, tile): %s" % extra[:20]


@pytest.mark.parametrize("name", CHERRYGROVE)
def test_an_old_save_has_exp_all_off(name, close_after):
	"""EXP. ALL is a bit those releases never set, so their saves load with it off."""
	from test_exp_all import exp_all_bit
	game, _ = load(name)
	close_after(game)
	continue_game(game)
	assert not game.peek("wOptions2") & exp_all_bit()


def map_object_script(game, index):
	length = game._address("wMap2Object")[1] - game._address("wMap1Object")[1]
	low, high = game.peek("wMapObjects", index * length + 10, 2) # MAPOBJECT_SCRIPT_POINTER
	return low | high << 8


def test_a_save_below_a_beaten_trainer_whose_script_moved(close_after):
	"""Regression: a 2.1.1 save standing below the beaten Fisher Wilton on Route 44. The map objects
	come back from the save, and their script addresses with them, but this build's Route 44 scripts
	sit elsewhere: the old address was the middle of his rematch script, read as an unbeaten trainer,
	who spotted the player, opened a blank text box and crashed. Continue takes each object's script
	from the map's object_events again."""
	game, _ = load("2.1.1_route44_wilton.sav")
	close_after(game)
	continue_game(game) # no "!", no text box
	assert game.in_map("ROUTE_44") and game.position() == (35, 4)
	_, wilton = game.pyboy.symbol_lookup("TrainerFisherWilton1")
	assert map_object_script(game, 2) == wilton, "his object_event is Route 44's first"
	game.press("down", hold=8, after=40)
	assert game.position() == (35, 5), "the player should be able to walk"
	assert game.peek("wScriptRunning") == 0


def test_a_saved_object_past_the_end_of_the_maps_list_is_cleared(tmp_path, close_after):
	"""A save whose map now has fewer object_events than it saved (an update took the last one off):
	the extra saved object, whose script address means nothing now, is cleared, as entering the map
	would. Made here by writing a stray object into the Route 44 save, past the end of its list."""
	data = bytearray((SAVES / "2.1.1_route44_wilton.sav").read_bytes())
	count = len(re.findall(r"^\s*(?:object_event|fruittree_event)\b",
		(constants.ROOT / "maps" / "Route44.asm").read_text(encoding="utf-8"), re.M))
	probe = Game(rom_path(), save=SAVES / "2.1.1_route44_wilton.sav")
	close_after(probe)
	length = probe._address("wMap2Object")[1] - probe._address("wMap1Object")[1]
	bank, saved = probe.pyboy.symbol_lookup("sPlayerData")
	offset = (bank * SRAM_BANK_SIZE + saved - SRAM_START
		+ probe._address("wMapObjects")[1] - probe._address("wPlayerData")[1] + (2 + count) * length)
	# a youngster standing beside the player, its struct not loaded, with a script address from nowhere
	data[offset:offset + length] = bytes([0xff, 0x01, 4 + 4, 4 + 34, 0x06, 0, 0, 0xff, 0, 1, 0x00, 0x40, 0xff, 0xff])
	# the save's checksum (SaveChecksum: a 16-bit sum of sSaveData), or the game falls back on the backup
	def sram_offset(symbol):
		bank, address = probe.pyboy.symbol_lookup(symbol)
		return bank * SRAM_BANK_SIZE + address - SRAM_START
	start, end = sram_offset("sSaveData"), sram_offset("sSaveDataEnd")
	checksum = sum(data[start:end]) & 0xffff
	data[sram_offset("sChecksum"):sram_offset("sChecksum") + 2] = checksum.to_bytes(2, "little")
	path = tmp_path / "stray.sav"
	path.write_bytes(bytes(data))
	game = Game(rom_path(), save=path)
	close_after(game)
	continue_game(game)
	stray = game.peek("wMapObjects", (2 + count) * length, 3)
	assert stray[1] == 0 and stray[2] == 0xff, "the stray object should be cleared: %s" % stray
	game.press("left", hold=8, after=40)
	assert game.position() == (34, 4), "the player should walk onto where it stood"
