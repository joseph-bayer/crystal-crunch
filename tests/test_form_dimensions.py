"""A form whose front pic is a different size from its species' (a 6x6 Red/Blue pic of a 7x7 mon)
needs its own row in the per-form dimensions tables; with a 0 row the pic is laid out at the
species' size and comes out scrambled."""

import re
import warnings

from PIL import Image

from harness import data

POKEMON_GFX = data.ROOT / "gfx" / "pokemon"


def size(path):
	with warnings.catch_warnings():
		warnings.simplefilter("ignore")
		return Image.open(path).size[0]


def resized_forms():
	"""[(form directory, species directory)] for each form front whose size isn't its species'."""
	found = []
	for front in sorted(POKEMON_GFX.glob("*_*/front.png")):
		form = front.parent.name
		species = POKEMON_GFX / form.rsplit("_", 1)[0] / "front.png"
		if species.exists() and size(front) != size(species):
			found.append((form, species.parent.name))
	return found


def dimension_tables():
	"""{label: [the directories it INCBINs]}"""
	tables, label = {}, None
	for line in data.read("gfx/pokemon/cosmetic_dimensions.asm").splitlines():
		m = re.match(r"(\w+):", line)
		if m:
			label = m.group(1)
			tables[label] = []
		m = re.search(r'INCBIN "gfx/pokemon/(\w+)/front\.dimensions"', line)
		if m and label:
			tables[label].append(m.group(1))
	return tables


def test_some_forms_are_resized():
	assert ("farfetch_d_rb", "farfetch_d") in resized_forms()


def test_each_resized_form_has_its_own_dimensions():
	pointers = data.read("gfx/pokemon/cosmetic_form_dimensions_pointers.asm")
	listed = set(re.findall(r"^\tdw (\w+)", pointers, re.M)) - {"0"}
	tables = dimension_tables()
	missing = [form for form, species in resized_forms()
		if not any(form in dirs and species in dirs and label in listed for label, dirs in tables.items())]
	assert not missing, missing
