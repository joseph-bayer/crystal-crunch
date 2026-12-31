"""The starter injector's data export (utils/export_injector_data.py and utils/injector_species.py):
what it copies of the game's own species for the page's previews."""

import json
import re
import sys

from harness import constants

sys.path.insert(0, str(constants.ROOT / "utils"))
from export_injector_data import FORM_MOVES, UNOFFERED_FORM_SPECIES, species_forms  # noqa: E402
from injector_art import ArtStore, find_previous  # noqa: E402
from injector_species import form_palettes, icon_names  # noqa: E402


def test_every_species_icon_is_its_own():
	"""Pikachu's and Unown's rows of the icon table are 0 (their icons are in their forms' table), and
	Piloswine's label has no Icon suffix; a row skipped there once gave every later species the next
	one's icon."""
	names = icon_names()
	index = constants._consts(constants.ROOT / "constants" / "pokemon_constants.asm")
	assert names[index["ARBOK"]] == "arbok"
	assert names[index["PIKACHU"]] == "pikachu"
	assert names[index["RAICHU"]] == "raichu"
	assert names[index["MR__MIME"]] == "mr_mime"
	assert names[index["UNOWN"]] == "unown_a"
	assert names[index["WOBBUFFET"]] == "wobbuffet"
	assert names[index["PILOSWINE"]] == "piloswine" # labelled Piloswine::, without Icon
	assert names[index["CORSOLA"]] == "corsola"
	assert names[index["CELEBI"]] == "celebi"
	for i in range(1, index["CELEBI"] + 1):
		assert (constants.ROOT / "gfx" / "icons" / (names[i] + ".png")).exists(), i


def test_form_palettes_are_the_games_own():
	"""Surf and Fly Pikachu are drawn in grays and take Pikachu's colors from the forms' palette table,
	not from a palette in their own folders."""
	pikachu = form_palettes()["PIKACHU"]
	index = constants._consts(constants.ROOT / "constants" / "pokemon_constants.asm")
	plain = pikachu[index["PIKACHU_PLAIN_FORM"]]
	assert pikachu[index["PIKACHU_SURF_FORM"]] == plain
	assert pikachu[index["PIKACHU_FLY_FORM"]] == plain
	assert plain[0] != [[21, 21, 21], [10, 10, 10]]


def test_the_move_forms_are_the_ones_the_game_gives_for_a_move():
	learn = (constants.ROOT / "engine/pokemon/learn.asm").read_text(encoding="utf-8")
	for form, move in FORM_MOVES.items():
		assert form in learn and ("ld hl, %s" % move) in learn, (form, move)


def test_each_species_has_only_its_own_forms():
	"""Unown's letters end in DEF NUM_UNOWN, not a _FORMS count, and a block once ran on past it into
	Charmeleon's, giving Charmeleon all 26 letters as forms."""
	text = (constants.ROOT / "constants" / "pokemon_constants.asm").read_text(encoding="utf-8")
	forms = species_forms(text)
	assert forms["CHARMELEON"] == ["CHARMELEON_PLAIN_FORM", "CHARMELEON_ROCKET_FORM", "CHARMELEON_RB_FORM"]
	assert len(forms["UNOWN"]) == 26 and forms["UNOWN"][0] == "UNOWN_A"
	for species, names in forms.items():
		if species != "UNOWN":
			assert all(n.startswith(species + "_") for n in names), (species, names)
		count = re.search(r"DEF NUM_%s_FORMS EQU const_value ; (\d+)" % species, text)
		if count:
			assert len(names) == int(count.group(1)), (species, names)


def test_unoffered_species_exist():
	index = constants._consts(constants.ROOT / "constants" / "pokemon_constants.asm")
	for species in UNOFFERED_FORM_SPECIES:
		assert species in index, species


def make_release(data, release, art, defaults="art/default/footprint.png"):
	"""A release folder with a game.json pointing at art {folder: {file name: bytes or an owner}}: bytes
	are written into this release (recorded as true, the format 1 way), an owner is recorded as is."""
	entry = {"folder": "abra"}
	for name, value in art.get("abra", {}).items():
		if isinstance(value, bytes):
			(data / release / "art/abra").mkdir(parents=True, exist_ok=True)
			(data / release / "art/abra" / name).write_bytes(value)
			value = True
		entry[name.removesuffix(".png")] = value
	(data / release).mkdir(parents=True, exist_ok=True)
	game = {"species": [{"id": "ABRA", "art": entry}], "defaultArt": {"footprint": defaults}}
	if defaults.startswith("art/"):
		(data / release / "art/default").mkdir(parents=True, exist_ok=True)
		(data / release / "art/default/footprint.png").write_bytes(b"blank")
	(data / release / "game.json").write_text(json.dumps(game), encoding="utf-8")


def test_an_export_copies_only_new_and_changed_art(tmp_path):
	"""Over 2.0, a file that's the same is taken from 2.0 and isn't copied; a changed or new one is."""
	make_release(tmp_path, "2.0", {"abra": {"front.png": b"front", "back.png": b"back"}})
	store = ArtStore(tmp_path / "2.1", "2.1")
	assert store.previous == "2.0"
	assert store.place("abra", "front.png", b"front") == "2.0"
	assert store.place("abra", "back.png", b"redrawn") == "2.1"
	assert store.place("abra", "icon.png", b"icon") == "2.1"
	assert store.place("default", "footprint.png", b"blank") == "2.0"
	assert sorted(p.name for p in (tmp_path / "2.1/art").rglob("*.png")) == ["back.png", "icon.png"]
	assert (store.copied, store.reused) == (2, 2)


def test_an_export_follows_the_previous_release_into_older_ones(tmp_path):
	"""2.1 took Abra's front from 2.0, so 2.2 does too: only the previous release's game.json is read."""
	make_release(tmp_path, "2.0", {"abra": {"front.png": b"front"}})
	make_release(tmp_path, "2.1", {"abra": {"front.png": "2.0"}}, defaults="2.0/art/default/footprint.png")
	store = ArtStore(tmp_path / "2.2", "2.2")
	assert store.previous == "2.1"
	assert store.place("abra", "front.png", b"front") == "2.0"
	assert store.place("default", "footprint.png", b"blank") == "2.0"
	assert not (tmp_path / "2.2/art").exists()


def test_a_missing_earlier_file_is_copied_again(tmp_path):
	"""If the folder a manifest points at is gone, the file is copied rather than pointed at nothing."""
	make_release(tmp_path, "2.1", {"abra": {"front.png": "2.0"}})
	store = ArtStore(tmp_path / "2.2", "2.2")
	assert store.place("abra", "front.png", b"front") == "2.2"


def test_previous_none_copies_everything(tmp_path):
	make_release(tmp_path, "2.0", {"abra": {"front.png": b"front"}})
	store = ArtStore(tmp_path / "2.1", "2.1", "none")
	assert store.previous is None
	assert store.place("abra", "front.png", b"front") == "2.1"


def test_the_previous_release_is_the_highest_below(tmp_path):
	"""Release numbers compare as numbers (2.10 after 2.9), and later releases are never the previous one."""
	for r in ("2.0", "2.9", "2.10", "3.0"):
		make_release(tmp_path, r, {})
	assert find_previous(tmp_path / "2.11", "2.11") == "2.10"
	assert find_previous(tmp_path / "2.10", "2.10") == "2.9"
	assert find_previous(tmp_path / "2.0", "2.0") is None
	assert find_previous(tmp_path / "2.11", "2.11", "2.0") == "2.0"
