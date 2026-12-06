"""Where the starter injector's art files go: only files that are new or changed since the previous
release are copied into this release's art/ folder. game.json records, for each file, the release
whose folder holds it ("2.0"); an older game.json's `true` means that release's own folder.
Used by utils/export_injector_data.py and utils/injector_species.py.
"""

import json
import re
import shutil
from pathlib import Path


def release_key(release):
	"""A release name's sort order: "2.10" comes after "2.9"."""
	return tuple(int(n) for n in re.findall(r"\d+", release))


def find_previous(out, release, previous=None):
	"""The release to compare against: `previous` if named ("none" for a full copy), else the highest
	release below `release` with a game.json beside `out`. None when there's none."""
	if previous == "none":
		return None
	data = Path(out).resolve().parent
	if previous:
		if not (data / previous / "game.json").is_file():
			raise SystemExit(f"--previous {previous}: no {data / previous / 'game.json'}")
		return previous
	below = [d.name for d in data.iterdir() if (d / "game.json").is_file() and d.name != Path(out).name
		and release_key(d.name) < release_key(release)]
	return max(below, key=release_key) if below else None


def manifest(data, release):
	"""{(folder, file name): the release whose folder holds it} for one release's game.json."""
	game = json.loads((data / release / "game.json").read_text(encoding="utf-8"))
	where = {}
	for s in game["species"]:
		for art in [s["art"], *s.get("formArt", {}).values()]:
			for key in ("front", "back", "icon"):
				if art.get(key):
					where[(art["folder"], key + ".png")] = release if art[key] is True else art[key]
	for path in game.get("defaultArt", {}).values():
		# Format 1: relative to the release's folder; format 2: relative to data/
		owner, _, rest = path.partition("/art/") if "/art/" in path else (release, "", path.removeprefix("art/"))
		folder, _, name = rest.rpartition("/")
		where[(folder, name)] = owner
	return where


class ArtStore:
	"""Copies art into out/art/<folder>/ only when the previous release doesn't already have it."""

	def __init__(self, out, release, previous=None):
		self.out, self.release = Path(out), release
		self.data = self.out.resolve().parent
		self.previous = find_previous(out, release, previous)
		self.earlier = manifest(self.data, self.previous) if self.previous else {}
		self.copied = self.reused = 0

	def place(self, folder, name, data):
		"""Store a file's bytes; the release whose folder now holds it."""
		owner = self.earlier.get((folder, name))
		if owner:
			old = self.data / owner / "art" / folder / name
			if old.is_file() and old.read_bytes() == data:
				self.reused += 1
				return owner
		(self.out / "art" / folder).mkdir(parents=True, exist_ok=True)
		(self.out / "art" / folder / name).write_bytes(data)
		self.copied += 1
		return self.release

	def place_file(self, folder, name, src):
		return self.place(folder, name, Path(src).read_bytes())

	def wipe(self):
		"""Start this release's art afresh, so files an earlier export copied don't linger."""
		shutil.rmtree(self.out / "art", ignore_errors=True)
