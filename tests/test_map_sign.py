"""The map name sign and the objects' walking frames keep apart in VRAM. The sign's tiles are BG
tiles in VRAM bank 1; object struct 8's walking frames are OBJ tiles $e0-$eb in bank 0, which the
sign once shared, so whichever loaded second garbled the other: walking from the Battle Tower's gate
onto Route 40, an NPC loading into struct 8 scrambled the sign's ROUTE 40."""

STRUCT_8_WALKING = 0x8e00 # OBJ tiles $e0-$eb in VRAM bank 0
WALKING_TILES = 12

SCREEN_HEIGHT_PX = 144
MAPSIGNSTAGE_2_LOADGFX = 0x68
MAPSIGNSTAGE_4_VISIBLE = 0x59
MAPSIGNSTAGE_5_SLIDEOUT = 0x0c

LCDC = 0xff40
WY = 0xff4a
SIGN_ROWS = 3
SCREEN_WIDTH = 20
TILEMAP_WIDTH = 32


def sign_visible(game):
	"""Whether the sign is all the way up, between sliding in and sliding out."""
	timer = game.peek("wLandmarkSignTimer")
	return game.pyboy.memory[WY] < SCREEN_HEIGHT_PX and MAPSIGNSTAGE_5_SLIDEOUT <= timer < MAPSIGNSTAGE_4_VISIBLE


def sign_tiles(game):
	"""The graphics the window shows for the sign, tile by tile, from whichever VRAM bank and
	address each of its tiles names."""
	memory = game.pyboy.memory
	lcdc = memory[LCDC]
	window_map = 0x9c00 if lcdc & 1 << 6 else 0x9800
	tiles = []
	for row in range(SIGN_ROWS):
		for col in range(SCREEN_WIDTH):
			cell = window_map + row * TILEMAP_WIDTH + col
			tile, attr = memory[0, cell], memory[1, cell]
			if lcdc & 1 << 4:
				address = 0x8000 + tile * 16
			else:
				address = (0x8800 if tile >= 0x80 else 0x9000) + (tile & 0x7f) * 16
			bank = attr >> 3 & 1
			tiles.append(bytes(memory[bank, address + i] for i in range(16)))
	return tiles


def struct_8_walking(game):
	return bytes(game.pyboy.memory[0, STRUCT_8_WALKING + i] for i in range(WALKING_TILES * 16))


def walk_onto_route_40(game, check_sign=True):
	"""Walk down out of the gate onto Route 40, checking the sign every frame it's up. Returns the
	frames the sign was up and those on which struct 8 had a sprite meanwhile."""
	game.warp("ROUTE_40_BATTLE_TOWER_GATE", 4, 1)
	game.pyboy.button_press("down")
	shown = None
	visible_frames = struct_8_frames = 0
	route_40_frames = 0
	try:
		for _ in range(1200):
			game.wait(1)
			if game.in_map("ROUTE_40"):
				route_40_frames += 1
				if route_40_frames > 6 * 16 + 60:
					break
			if not sign_visible(game):
				continue
			tiles = sign_tiles(game)
			if shown is None:
				shown = tiles
			if check_sign:
				assert tiles == shown, "the map name sign's tiles changed while it was up"
			visible_frames += 1
			if game.peek("wObject8Sprite"):
				struct_8_frames += 1
	finally:
		game.pyboy.button_release("down")
	assert game.in_map("ROUTE_40")
	return visible_frames, struct_8_frames


def test_an_npc_loading_doesnt_garble_the_map_name_sign(game):
	visible_frames, struct_8_frames = walk_onto_route_40(game)
	assert visible_frames > 30, "the sign hardly showed"
	# The case that went wrong: struct 8 loading its sprite while the sign was up
	assert struct_8_frames, "no object struct 8 sprite while the sign was up"


def test_the_map_name_sign_doesnt_garble_walking_frames(game):
	walk_onto_route_40(game, check_sign=False)
	game.wait(120) # the sign gone
	assert game.peek("wObject8Sprite"), "nothing in object struct 8 to check"
	before = struct_8_walking(game)
	# Bring the sign back up on top of struct 8's loaded sprite
	game.poke("wLandmarkSignTimer", MAPSIGNSTAGE_2_LOADGFX)
	for _ in range(40):
		game.wait(1)
		if sign_visible(game):
			break
	assert sign_visible(game), "the sign didn't come back"
	assert struct_8_walking(game) == before, "the sign wrote over object struct 8's walking frames"
