"""The bag's pockets as the game keeps them: the ITEMS pocket's stacks (a 16-bit index, big end
first, and a quantity) and the Berries pocket's counts (wBerryCounts, one byte a kind, in
BerryPocketItems' order)."""

from . import constants

MAX_ITEMS = 50
MAX_BERRY_COUNT = 99

# wBerryCounts' order (engine/items/berry_pocket.asm): the berries in item order, then the
# apricorns in Kurt's order
BERRY_POCKET_ITEMS = [
	"PSNCUREBERRY", "PRZCUREBERRY", "BURNT_BERRY", "ICE_BERRY", "BITTER_BERRY", "MINT_BERRY",
	"MIRACLEBERRY", "MYSTERYBERRY", "BERRY", "GOLD_BERRY",
	"RED_APRICORN", "BLU_APRICORN", "YLW_APRICORN", "GRN_APRICORN", "WHT_APRICORN", "BLK_APRICORN",
	"PNK_APRICORN",
]


def item_index(name):
	return constants._consts(constants.ROOT / "constants" / "item_constants.asm")[name]


def berry_slot(name):
	return BERRY_POCKET_ITEMS.index(name)


def items_pocket(game):
	"""The ITEMS pocket's stacks, as (index, quantity) pairs in order."""
	count = game.peek("wNumItems")
	raw = game.peek("wItems", 0, count * 3) if count else []
	return [(raw[i] << 8 | raw[i + 1], raw[i + 2]) for i in range(0, len(raw), 3)]


def bag_items(game):
	"""Every item in the ITEMS pocket by its index, its stacks added up."""
	totals = {}
	for index, quantity in items_pocket(game):
		totals[index] = totals.get(index, 0) + quantity
	return totals


def set_items_pocket(game, stacks):
	"""Fill the ITEMS pocket with these (item name or index, quantity) stacks."""
	for i, (item, quantity) in enumerate(stacks):
		index = item_index(item) if isinstance(item, str) else item
		game.poke("wItems", index >> 8, i * 3)
		game.poke("wItems", index & 0xff, i * 3 + 1)
		game.poke("wItems", quantity, i * 3 + 2)
	game.poke("wItems", 0xff, len(stacks) * 3)
	game.poke("wNumItems", len(stacks))


def berry_counts(game):
	"""The Berries pocket, as {name: count} for every kind."""
	counts = game.peek("wBerryCounts", 0, len(BERRY_POCKET_ITEMS))
	return dict(zip(BERRY_POCKET_ITEMS, counts))


def berry_count(game, name):
	return game.peek("wBerryCounts", berry_slot(name))


def set_berry_count(game, name, count):
	game.poke("wBerryCounts", count, berry_slot(name))


def set_berry_counts(game, counts):
	"""Empty the Berries pocket, then set these {name: count}."""
	for slot in range(len(BERRY_POCKET_ITEMS)):
		game.poke("wBerryCounts", 0, slot)
	for name, count in counts.items():
		set_berry_count(game, name, count)


def migrated_bag(stacks):
	"""An older save's ITEMS pocket stacks as loading leaves them: the berries' and apricorns'
	stacks taken out and added to their counts, each count stopping at MAX_BERRY_COUNT.
	Returns (the stacks left, {name: count})."""
	by_index = {item_index(name): name for name in BERRY_POCKET_ITEMS}
	kept, counts = [], {name: 0 for name in BERRY_POCKET_ITEMS}
	for index, quantity in stacks:
		if index in by_index:
			name = by_index[index]
			counts[name] = min(MAX_BERRY_COUNT, counts[name] + quantity)
		else:
			kept.append((index, quantity))
	return kept, counts
