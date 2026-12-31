#!/usr/bin/env python3
"""Make the Red/Blue forms' back sprites from pokered's.

pokered keeps each back sprite as a 32x32 grey PNG with the art in the
top-left 28x28, which Red/Blue double at runtime. This crops that 28x28,
doubles it to 56x56 and colours it with the form's own palette (taken from
its front.png, so front and back still share one), then writes
gfx/pokemon/<species>_rb/back.png.

Usage: python tools/joe_tools/rb_backsprites.py <pokered dir> [species_rb ...]
With no species given, every gfx/pokemon/*_rb directory is converted.
Not part of the build.
"""

import sys
from pathlib import Path

from PIL import Image

# pokered file names that don't match ours once the _rb is dropped
POKERED_NAMES = {
	"farfetch_d": "farfetchd",
	"mr__mime": "mr.mime",
	"nidoran_f": "nidoranf",
	"nidoran_m": "nidoranm",
}

# pokered's four greys, lightest first, matching palette index 0-3
GREYS = (255, 170, 85, 0)

CROP = 28
SCALE = 2


def luminance(rgb):
	r, g, b = rgb
	return 299 * r + 587 * g + 114 * b


def form_palette(front_path):
	front = Image.open(front_path)
	if front.mode != "P":
		sys.exit(f"{front_path}: not an indexed PNG")
	used = sorted(set(front.getdata()))
	if not used or max(used) > 3:
		sys.exit(f"{front_path}: uses palette entries beyond the first four")
	pal = front.getpalette()[:12]
	colors = [tuple(pal[i * 3:i * 3 + 3]) for i in range(4)]
	if colors != sorted(colors, key=luminance, reverse=True):
		sys.exit(f"{front_path}: palette is not ordered lightest to darkest")
	return pal


def convert(pokered_dir, form_dir):
	species = form_dir.name.removesuffix("_rb")
	src_path = pokered_dir / "gfx" / "pokemon" / "back" / f"{POKERED_NAMES.get(species, species)}b.png"
	src = Image.open(src_path).convert("L")
	if src.size != (32, 32):
		sys.exit(f"{src_path}: expected 32x32, got {src.size}")
	for y in range(32):
		for x in range(32):
			if (x >= CROP or y >= CROP) and src.getpixel((x, y)) != 255:
				sys.exit(f"{src_path}: art outside the top-left {CROP}x{CROP}")

	out = Image.new("P", (CROP * SCALE, CROP * SCALE))
	out.putpalette(form_palette(form_dir / "front.png"))
	for y in range(CROP * SCALE):
		for x in range(CROP * SCALE):
			grey = src.getpixel((x // SCALE, y // SCALE))
			if grey not in GREYS:
				sys.exit(f"{src_path}: unexpected grey {grey}")
			out.putpixel((x, y), GREYS.index(grey))
	out.save(form_dir / "back.png", optimize=True)
	print(f"{form_dir / 'back.png'} <- {src_path.name}")


def main():
	if len(sys.argv) < 2:
		sys.exit(__doc__)
	pokered_dir = Path(sys.argv[1])
	pokemon_dir = Path("gfx/pokemon")
	if len(sys.argv) > 2:
		forms = [pokemon_dir / name for name in sys.argv[2:]]
	else:
		forms = sorted(pokemon_dir.glob("*_rb"))
	for form_dir in forms:
		convert(pokered_dir, form_dir)


if __name__ == "__main__":
	main()
