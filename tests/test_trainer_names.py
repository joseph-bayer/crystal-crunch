"""A trainer's class and name go on one line of text ("BIRD KEEPER KINLEY" / "wants to battle!"), so
together, with the space between them, they fit the 18 tiles of a line."""

import re

from harness import data
from test_kanto_rb_trainers import all_parties

LINE_WIDTH = 18


def tiles(text):
	"""How many tiles a name takes: <PKMN> is two, # (POKe) four, any other <...> code counts as wide."""
	text = text.replace("<PKMN>", "PK").replace("#", "POK\u00e9")
	return len(re.sub(r"<[^>]*>", "X" * LINE_WIDTH, text))


def class_names():
	names = re.findall(r'^\tli "(.*)"', data.read("data/trainers/class_names.asm"), re.M)
	classes = [name for name, _ in data.trainer_classes()][1:]
	assert len(names) == len(classes)
	return dict(zip(classes, names))


def test_every_trainers_class_and_name_fit_a_line():
	names = class_names()
	too_long = sorted({(trainer_class, str(trainer), party["name"])
		for trainer_class, trainer, party in all_parties()
		if tiles(names[trainer_class]) + 1 + tiles(party["name"]) > LINE_WIDTH})
	assert not too_long, too_long
