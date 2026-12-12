"""Each song plays drums from its own kit. The TCG and Puzzle Challenge kits (toggle_noise 6 and 7)
live in PortedDrumkits, apart from vanilla's Drumkits, so that Crystal Tracker can still read
audio/drumkits.asm. The drum lookup has to send a kit number of 6 or more to that second table."""

import pytest

from harness import alt_shiny as A
from test_moped import music

FRAMES = 900 # 15 seconds: every one of these songs has hit its drums by then

# Each kit's drums, as a range of the audio bank, from the drum's first label up to the next block.
DRUMS = {
	"vanilla": ("Drum00", "PortedDrumkits"),
	"tcg": ("TcgBass", "PuzzleSweep"),
	"puzzle": ("PuzzleSweep", "GetLRTracks"),
}

SONGS = [
	("MUSIC_ROUTE_30", "vanilla"), # toggle_noise 3
	("MUSIC_TCG_OVERWORLD", "tcg"), # toggle_noise 6
	("MUSIC_PUZZLE_PIKACHU", "puzzle"), # toggle_noise 7
]


def drum_addresses(game, song):
	"""Where the noise channel reads its drum from, frame by frame, while `song` plays."""
	A.call(game, "PlayMusic", de=music(song), from_main_loop=True, must_return=False, frames=30)
	assert game.peek("wMusicID") == music(song), "the song never started"
	seen = set()
	for _ in range(FRAMES):
		game.wait(1)
		seen.add(game.peek("wNoiseSampleAddress") | game.peek("wNoiseSampleAddress", 1) << 8)
	return seen


@pytest.mark.parametrize("song, kit", SONGS)
def test_a_song_plays_drums_from_its_own_kit(game, song, kit):
	_, start = game.pyboy.symbol_lookup(DRUMS[kit][0])
	_, end = game.pyboy.symbol_lookup(DRUMS[kit][1])
	game.poke("wNoiseSampleAddress", 0)
	game.poke("wNoiseSampleAddress", 0, 1)
	seen = drum_addresses(game, song) - {0}
	assert len(seen) > 1, "%s played no drums" % song
	outside = sorted(hex(a) for a in seen if not start <= a < end)
	assert not outside, "%s read drums outside %s's: %s" % (song, kit, outside)
