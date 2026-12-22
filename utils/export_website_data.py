#!/usr/bin/env python3
"""Export the data the Crystal Crunch website's daily checklist shows.

usage: python utils/export_website_data.py --release 2.1.1 --out <website>/public/data/2.1.1

Writes <out>/daily.json: the events in utils/website/daily_events.json (kept by hand, checked against
the scripts by tests/test_website_events.py) with their hours read from constants/misc_constants.asm,
the game's times of day, the game progress milestones, and which registered trainers can be called for a rematch on each weekday
(the ENGINE_<NAME>_<DAY> flags in constants/engine_flags.asm).

Also writes <out>/suicune_run.png, the intro's running Suicune for the page's header: its four
sprite frames side by side, cut from gfx/intro/suicune_run.png as data/sprite_anims/oam.asm lays
them out, in the intro's sprite colors (gfx/intro/background.pal), with a clear background.
"""

import argparse
import json
import re
import subprocess
from pathlib import Path

from PIL import Image

ROOT = Path(__file__).resolve().parent.parent
EVENTS = ROOT / "utils/website/daily_events.json"
FORMAT = 1
WEEKDAYS = ["SUNDAY", "MONDAY", "TUESDAY", "WEDNESDAY", "THURSDAY", "FRIDAY", "SATURDAY"]


def read(path):
	return (ROOT / path).read_text(encoding="utf-8")


def hours():
	"""{MORN_HOUR: 4, ...} from constants/misc_constants.asm."""
	return {name: int(value) for name, value in re.findall(r"^DEF (\w+_HOUR)\s+EQU (\d+)", read("constants/misc_constants.asm"), re.M)}


def hour(value, known):
	return value if isinstance(value, int) else known[value]


def rematch_days():
	"""{weekday: [trainer names]}, from the rematch-day flags, in the flags' order."""
	text = read("constants/engine_flags.asm")
	block = text.split("; wDailyPhoneRematchDayFlags", 1)[1].split("\n; ", 1)[0]
	days = {day: [] for day in WEEKDAYS}
	for name, day in re.findall(r"^\tconst ENGINE_(\w+?)_(" + "|".join(WEEKDAYS) + r")\s*$", block, re.M):
		days[day].append(name.title())
	return days


def place_name(map_const):
	"""A map constant as a place: ROUTE_34 -> Route 34, OLIVINE_LIGHTHOUSE_2F -> Olivine Lighthouse 2F."""
	return " ".join(w if re.fullmatch(r"\d+F", w) else w.capitalize() for w in map_const.split("_"))


def rematch_places():
	"""{trainer name: where they wait}, from the phone contacts' maps (data/phone/phone_contacts.asm)."""
	rows = re.findall(r"^	phone \w+,\s+([A-Z]+)\d+,\s+(\w+),", read("data/phone/phone_contacts.asm"), re.M)
	return {name.title(): place_name(where) for name, where in rows}


def events():
	return json.loads(EVENTS.read_text(encoding="utf-8"))["events"]


def milestones():
	return json.loads(EVENTS.read_text(encoding="utf-8"))["milestones"]


# The running Suicune's frames: 8 by 6 tiles, the sprite's tiles running -4..3 across and -3..2 down
SUICUNE_FRAMES = 4
SUICUNE_SIZE = (64, 48)


def suicune_run():
	"""The intro's running Suicune: a strip of its frames, left to right, as an RGBA image."""
	oam = read("data/sprite_anims/oam.asm")
	bases = [int(b, 16) for b in re.findall(r"spriteanimoam \$(\w+), \.OAMData_IntroSuicune\d", oam)]
	assert len(bases) == SUICUNE_FRAMES, bases
	# Sprite palette 0 of the intro's palettes (the eight background ones come first); color 0 is clear
	colors = re.findall(r"RGB\s+(\d+),\s*(\d+),\s*(\d+)", read("gfx/intro/background.pal"))[32:36]
	rgba = [(0, 0, 0, 0)] + [tuple(int(c) * 255 // 31 for c in color) + (255,) for color in colors[1:]]
	sheet = Image.open(ROOT / "gfx/intro/suicune_run.png").convert("L")
	shade = {255: 0, 170: 1, 85: 2, 0: 3}
	strip = Image.new("RGBA", (SUICUNE_SIZE[0] * SUICUNE_FRAMES, SUICUNE_SIZE[1]))
	for frame, base in enumerate(bases):
		block = oam.split(f".OAMData_IntroSuicune{frame + 1}:", 1)[1].split("\n\n", 1)[0]
		for x, y, px, py, tile, attr in re.findall(r"dbsprite\s+(-?\d+),\s*(-?\d+),\s*(\d+),\s*(\d+),\s*\$(\w+),\s*(\w+)", block):
			assert px == py == attr == "0", block  # no pixel offsets, flips or other palettes
			t = base + int(tile, 16)
			for dy in range(8):
				for dx in range(8):
					value = sheet.getpixel(((t % 16) * 8 + dx, (t // 16) * 8 + dy))
					at = (frame * SUICUNE_SIZE[0] + (int(x) + 4) * 8 + dx, (int(y) + 3) * 8 + dy)
					strip.putpixel(at, rgba[shade[value]])
	return strip


def build(release):
	known = hours()
	places = rematch_places()
	out = []
	for e in events():
		entry = {k: e[k] for k in ("id", "group", "needs", "name", "what", "where") if k in e}
		entry["days"] = e.get("days", WEEKDAYS)
		if "time" in e:
			entry["time"] = {"from": hour(e["time"]["from"], known), "to": hour(e["time"]["to"], known)}
		if e.get("once"):
			entry["once"] = True
		# A weekly event can be done any day, once a week; this is the weekday its week starts on
		if "weekly" in e:
			assert e["weekly"] in WEEKDAYS and "days" not in e, e["id"]
			entry["weekly"] = e["weekly"]
		out.append(entry)
	return {
		"format": FORMAT,
		"release": release,
		"commit": subprocess.run(["git", "rev-parse", "HEAD"], cwd=ROOT, capture_output=True, text=True).stdout.strip(),
		"weekdays": WEEKDAYS,
		# The game's times of day; night runs past midnight
		"timesOfDay": [
			{"name": "Morning", "from": known["MORN_HOUR"], "to": known["DAY_HOUR"]},
			{"name": "Day", "from": known["DAY_HOUR"], "to": known["EVE_HOUR"]},
			{"name": "Evening", "from": known["EVE_HOUR"], "to": known["NITE_HOUR"]},
			{"name": "Night", "from": known["NITE_HOUR"], "to": known["MORN_HOUR"]},
		],
		# Game progress, in story order; an event's `needs` names one
		"milestones": milestones(),
		"events": out,
		"rematches": rematch_days(),
		# Where each rematch trainer waits
		"rematchPlaces": {name: places[name] for name in sorted({n for day in rematch_days().values() for n in day})},
	}


def main():
	ap = argparse.ArgumentParser()
	ap.add_argument("--release", required=True)
	ap.add_argument("--out", required=True)
	args = ap.parse_args()
	out = Path(args.out)
	out.mkdir(parents=True, exist_ok=True)
	(out / "daily.json").write_text(json.dumps(build(args.release), indent="\t", ensure_ascii=False) + "\n", encoding="utf-8")
	suicune_run().save(out / "suicune_run.png", optimize=True)
	print("wrote", out / "daily.json", "and", out / "suicune_run.png")


if __name__ == "__main__":
	main()
