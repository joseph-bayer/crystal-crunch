"""Every block that a tileset marks as a cut tree can be cut. A on any tile with COLL_CUT_TREE
tries Cut, but only cuts blocks listed in CutTreeBlockPointers (data/collision/field_move_blocks.asm),
and with no entry, nothing happens. Two cut-tree blocks added to the Kanto tileset ($88, $8e) did
just that (when Cut still asked first, nothing happened after you said yes)."""

import re
from pathlib import Path

import pytest

ROOT = Path(__file__).resolve().parent.parent
FIELD_MOVE_BLOCKS = ROOT / "data" / "collision" / "field_move_blocks.asm"

# Blocks with cut-tree collision but no tree in them, left out of the table on purpose
NO_TREE = {
	"kanto": {0x00}, # the blank block, all tile $00
}


def cut_tables():
	"""{tileset file name: {facing block: replacement block}}, from CutTreeBlockPointers."""
	text = FIELD_MOVE_BLOCKS.read_text(encoding="utf-8")
	text = text[text.index("CutTreeBlockPointers:"):text.index("WhirlpoolBlockPointers:")]
	labels = dict(re.findall(r"dbw TILESET_(\w+),\s*\.(\w+)", text))
	tables = {}
	for tileset, label in labels.items():
		body = text[text.index("\n.%s:" % label) + 1:]
		body = body[:body.index("db -1")]
		entries = re.findall(r"^\s*db \$([0-9a-f]+), \$([0-9a-f]+),", body, re.M | re.I)
		tables[tileset.lower()] = {int(a, 16): int(b, 16) for a, b in entries}
	return tables


def collision(tileset):
	"""Each block's four quadrant collisions, in block order."""
	text = (ROOT / "data" / "tilesets" / ("%s_collision.asm" % tileset)).read_text(encoding="utf-8")
	return [[c.strip() for c in args.split(",")] for args in re.findall(r"^\s*tilecoll ([^;\n]+)", text, re.M)]


TABLES = cut_tables()


@pytest.mark.parametrize("tileset", sorted(TABLES))
def test_every_cut_tree_block_can_be_cut(tileset):
	blocks = collision(tileset)
	trees = {b for b, quads in enumerate(blocks) if "CUT_TREE" in quads} - NO_TREE.get(tileset, set())
	missing = sorted(trees - set(TABLES[tileset]))
	assert not missing, "cut-tree blocks with no CutTreeBlockPointers entry: %s" % ", ".join("$%02x" % b for b in missing)


@pytest.mark.parametrize("tileset", sorted(TABLES))
def test_a_cut_tree_turns_into_a_block_with_no_tree(tileset):
	blocks = collision(tileset)
	for facing, replacement in TABLES[tileset].items():
		if "CUT_TREE" not in blocks[facing]:
			continue # tall grass, cut in the same table
		assert replacement < len(blocks), "$%02x -> $%02x: no such block" % (facing, replacement)
		assert "CUT_TREE" not in blocks[replacement], "$%02x -> $%02x: still a cut tree" % (facing, replacement)
