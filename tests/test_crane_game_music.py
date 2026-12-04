"""The CRANE GAME plays Pikachu's theme from Pokémon Puzzle Challenge (MUSIC_PUZZLE_PIKACHU), not the
Game Corner music the slots and card flip keep."""

from test_crane_game import open_machine, wait_for_question
from test_moped import music

NUM_CHANNELS = 4
POINTER_SIZE = 3  # dba: bank, then address


def rom_byte(rom, bank, address):
	return rom[address] if address < 0x4000 else rom[bank * 0x4000 + address - 0x4000]


def test_the_crane_game_plays_pikachus_theme(game):
	open_machine(game)
	wait_for_question(game)
	low_high = game.peek("wMusicID", 0, 2)
	assert low_high[0] | low_high[1] << 8 == music("MUSIC_PUZZLE_PIKACHU")


def test_pikachus_theme_is_in_the_music_table(game):
	"""Its Music entry points at the song, whose header names all four channels in its own bank."""
	rom = game.rom.read_bytes()
	table_bank, table = game.pyboy.symbol_lookup("Music")
	entry = table + music("MUSIC_PUZZLE_PIKACHU") * POINTER_SIZE
	bank = rom_byte(rom, table_bank, entry)
	address = rom_byte(rom, table_bank, entry + 1) | rom_byte(rom, table_bank, entry + 2) << 8
	assert (bank, address) == game.pyboy.symbol_lookup("Music_PuzzlePikachu")
	for channel in range(NUM_CHANNELS):
		header = address + channel * 3
		count = (NUM_CHANNELS - 1) << 6 if channel == 0 else 0
		assert rom_byte(rom, bank, header) == count | channel
		pointer = rom_byte(rom, bank, header + 1) | rom_byte(rom, bank, header + 2) << 8
		assert (bank, pointer) == game.pyboy.symbol_lookup("Music_PuzzlePikachu_Ch%d" % (channel + 1))
