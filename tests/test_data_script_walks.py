"""No map script walks an object while a text box is open.

An open text box puts the font in vTiles1, which in CSE also holds objects' walking frames, so an
object that walks then is drawn as letters. Oak did, twice, at Mr. Pokémon's house.

A script reads top to bottom here: `opentext` opens the box, and `closetext`, or anything that ends
or leaves the script, closes it. A local label (`.name:`) carries the state on, since a script
usually falls through into one; a global label starts over."""

import re
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent

OPENS = {"opentext"}
CLOSES = {"closetext", "end", "sjump", "jumpstd", "jumptext", "jumptextfaceplayer", "endcallback",
	"return"}
WALKS = {"applymovement", "applymovementlasttalked", "follow"}
LABEL = re.compile(r"^(\.?[A-Za-z_][\w.]*):+$")


def walks_with_a_box_open(text, name):
	found = []
	box_open = False
	for number, line in enumerate(text.splitlines(), 1):
		code = line.split(";", 1)[0].strip()
		label = LABEL.match(code)
		if label:
			if not label.group(1).startswith("."):
				box_open = False
			continue
		command = code.split()[0] if code else ""
		if command in OPENS:
			box_open = True
		elif command in CLOSES:
			box_open = False
		elif command in WALKS and box_open:
			found.append("%s:%d: %s" % (name, number, code))
	return found


def test_no_map_script_walks_an_object_with_a_text_box_open():
	found = [hit for path in sorted((ROOT / "maps").glob("*.asm"))
		for hit in walks_with_a_box_open(path.read_text(encoding="utf-8"), "maps/" + path.name)]
	assert not found, "\n".join(found)


def test_the_check_finds_a_walk_with_the_box_open():
	"""The check itself, on Oak's script as it was."""
	script = """Script:
	opentext
	writetext Text1
	promptbutton
	applymovement OAK, Walk
.next:
	writetext Text2
	waitbutton
	closetext
	applymovement OAK, Exit
	end
"""
	assert walks_with_a_box_open(script, "Example.asm") == ["Example.asm:5: applymovement OAK, Walk"]
