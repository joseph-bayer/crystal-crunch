"""The website's daily checklist (utils/website/daily_events.json, written out by
utils/export_website_data.py): each event's days and times are checked against the script that
decides them, so a changed day fails here instead of sitting wrong on the site."""

import json
import re
import sys

import pytest

from harness import constants

sys.path.insert(0, str(constants.ROOT / "utils"))
from export_website_data import EVENTS, SUICUNE_FRAMES, milestones, SUICUNE_SIZE, WEEKDAYS, build, hours, rematch_days, suicune_run  # noqa: E402

ROOT = constants.ROOT
ALL_EVENTS = json.loads(EVENTS.read_text(encoding="utf-8"))["events"]
CHECKED = [e for e in ALL_EVENTS if "check" in e]


def block(file, label=None):
	"""The text from `label:` to the next top-level label, or the whole file without a label."""
	text = (ROOT / file).read_text(encoding="utf-8")
	if label is None:
		return text
	m = re.search(rf"^{re.escape(label)}::?\s*(?:;.*)?$", text, re.M)
	assert m, f"{label} isn't in {file}"
	rest = text[m.end():]
	end = re.search(r"^[A-Za-z_]\w*::?", rest, re.M)
	return rest[:end.start()] if end else rest


def script_days(file, label, mode):
	"""The weekdays a label's VAR_WEEKDAY checks let the event happen on. "on": the days its ifequal
	lines name; "off": the days they don't name. An ifnotequal line names the day itself."""
	lines = block(file, label).split("\n")
	named, inverse = [], []
	for i, line in enumerate(lines):
		if "readvar VAR_WEEKDAY" not in line:
			continue
		for after in lines[i + 1:]:
			m = re.match(r"\s*(ifequal|ifnotequal) (" + "|".join(WEEKDAYS) + r"),", after)
			if not m:
				break
			(named if m.group(1) == "ifequal" else inverse).append(m.group(2))
	assert named or inverse, f"no weekday checks under {label} in {file}"
	if inverse:
		assert not named, f"{label} mixes ifequal and ifnotequal"
		return set(inverse)
	return set(named) if mode == "on" else set(WEEKDAYS) - set(named)


def test_the_events_have_unique_ids_and_known_days():
	ids = [e["id"] for e in ALL_EVENTS]
	assert len(ids) == len(set(ids))
	for e in ALL_EVENTS:
		assert set(e.get("days", [])) <= set(WEEKDAYS), e["id"]
		assert {"id", "name", "what", "where", "check"} <= set(e), e["id"]


@pytest.mark.parametrize("event", [e for e in CHECKED if "weekdays" in e["check"]], ids=lambda e: e["id"])
def test_an_events_days_are_its_scripts(event):
	check = event["check"]
	assert script_days(check["file"], check["label"], check["weekdays"]) == set(event["days"])


@pytest.mark.parametrize("event", [e for e in CHECKED if "contains" in e["check"]], ids=lambda e: e["id"])
def test_an_events_script_does_what_it_says(event):
	check = event["check"]
	text = block(check["file"], check.get("label"))
	for needle in check["contains"]:
		assert needle in text, (event["id"], needle)


def test_the_day_reader_tells_on_from_off():
	"""The Indigo Plateau rival skips five days by name, leaving Monday and Wednesday; Monica's map
	only shows her when it's Monday."""
	assert script_days("maps/IndigoPlateauPokecenter1F.asm", "PlateauRivalBattle1", "off") == {"MONDAY", "WEDNESDAY"}
	assert script_days("maps/Route40.asm", "Route40MonicaCallback", "on") == {"MONDAY"}
	assert script_days("maps/MountMoonSquare.asm", "ClefairyDance", "on") == {"MONDAY"}


def test_event_hours_are_the_games():
	known = hours()
	assert (known["MORN_HOUR"], known["DAY_HOUR"], known["EVE_HOUR"], known["NITE_HOUR"]) == (4, 10, 17, 20)
	for e in ALL_EVENTS:
		for end in e.get("time", {}).values():
			assert isinstance(end, int) or end in known, (e["id"], end)


def test_rematch_days_cover_every_registered_trainer_once():
	days = rematch_days()
	names = [n for day in WEEKDAYS for n in days[day]]
	assert len(names) == len(set(names)) == 24
	assert days["MONDAY"] == ["Jack", "Joey", "Brent"]
	assert days["SUNDAY"] == ["Reena", "Gina", "Tully"]


def test_the_export_resolves_every_hour_and_day():
	data = build("test")
	assert [e["id"] for e in data["events"]] == [e["id"] for e in ALL_EVENTS]
	for e in data["events"]:
		assert set(e["days"]) <= set(WEEKDAYS) and e["days"]
		if "time" in e:
			assert all(isinstance(e["time"][k], int) for k in ("from", "to")), e["id"]
	evening = next(e for e in data["events"] if e["id"] == "evening-swarm")
	assert evening["time"] == {"from": 17, "to": 24}
	assert [t["name"] for t in data["timesOfDay"]] == ["Morning", "Day", "Evening", "Night"]


def test_a_groups_events_sit_together_and_reach_the_export():
	groups = [e.get("group") for e in ALL_EVENTS]
	seen = []
	for i, g in enumerate(groups):
		if g and (i == 0 or groups[i - 1] != g):
			assert g not in seen, f"group {g!r} is split up"
			seen.append(g)
	exported = {e["id"]: e.get("group") for e in build("test")["events"]}
	assert exported == {e["id"]: e.get("group") for e in ALL_EVENTS}
	assert [e["name"] for e in ALL_EVENTS if e.get("group") == "Mystery Gifts"] == ["Carrie", "Kim", "Charlie"]


def test_the_running_suicune_is_four_frames_in_the_intros_colors():
	strip = suicune_run()
	width, height = SUICUNE_SIZE
	assert strip.size == (width * SUICUNE_FRAMES, height)
	frames = [strip.crop((i * width, 0, (i + 1) * width, height)) for i in range(SUICUNE_FRAMES)]
	# Each frame is drawn and they differ from one another
	assert all(f.getbbox() for f in frames)
	assert len({f.tobytes() for f in frames}) == SUICUNE_FRAMES
	# Clear, white and the intro's two blues only: (2, 5, 22) and (1, 5, 12) as 0-31 values
	used = {p for p in strip.getdata() if p[3]}
	assert used <= {(255, 255, 255, 255), (16, 41, 189, 255), (8, 41, 98, 255)}, used
	assert (8, 41, 98, 255) in used


def test_each_milestone_unlocks_the_agreed_events():
	assert [m["id"] for m in milestones()] == ["radio-and-coin-case", "surf", "radio-tower", "elite-four"]
	needs = {}
	for e in ALL_EVENTS:
		if "needs" in e:
			needs.setdefault(e["needs"], set()).add(e["id"])
	assert needs == {
		"radio-and-coin-case": {"day-swarm", "evening-swarm", "buena", "crane-game", "crane-restock"},
		"surf": {"mystery-island", "lapras"},
		"radio-tower": {"mystery-gift-kim", "santos"},
		"elite-four": {"mystery-gift-charlie", "daisy", "clefairy-dance", "ship-from-olivine", "ship-from-vermilion", "rival-indigo", "rival-dragons-den", "move-tutor"},
	}
	data = build("test")
	assert data["milestones"] == milestones()
	assert {e["id"]: e.get("needs") for e in data["events"]} == {e["id"]: e.get("needs") for e in ALL_EVENTS}


def test_every_rematch_trainer_has_a_place():
	places = build("test")["rematchPlaces"]
	names = {n for day in rematch_days().values() for n in day}
	assert set(places) == names
	assert places["Gina"] == "Route 34"
	assert places["Jack"] == "National Park"
	assert places["Huey"] == "Olivine Lighthouse 2F"


def test_the_radio_events_name_their_stations():
	assert [e["id"] for e in ALL_EVENTS if e.get("group") == "Radio events"] == ["day-swarm", "evening-swarm", "buena"]
	# RadioChannels' comments give each station's number
	text = (ROOT / "engine/pokegear/pokegear.asm").read_text(encoding="utf-8")
	stations = {label: number.lstrip("0") for label, number in re.findall(r"dbw \d+, \.?(\w+)\s*; (\d+\.\d)", text)}
	where = {e["id"]: e["where"] for e in ALL_EVENTS}
	assert where["day-swarm"].startswith("Station " + stations["LoadStation_SwarmRadio"])
	assert where["evening-swarm"].startswith("Station " + stations["LoadStation_SwarmRadio"])
	assert where["buena"].startswith("Station " + stations["BuenasPassword"])
	# The Lucky Number Show isn't in the group (it's weekly), but gives its station too
	assert where["lucky-number"].startswith("Station " + stations["LuckyChannel"] + ";")


def test_a_weekly_event_names_the_day_its_week_starts_and_happens_every_day():
	weekly = [e for e in ALL_EVENTS if "weekly" in e]
	assert [e["id"] for e in weekly] == ["lucky-number"]
	exported = {e["id"]: e for e in build("test")["events"]}
	for e in weekly:
		assert e["weekly"] in WEEKDAYS and "days" not in e, e["id"]
		assert exported[e["id"]]["weekly"] == e["weekly"]
		assert exported[e["id"]]["days"] == WEEKDAYS
	assert not any("weekly" in e for e in exported.values() if e["id"] not in {w["id"] for w in weekly})


def test_the_lucky_number_week_starts_on_the_day_the_game_counts_to():
	"""The Lucky Number man takes one claim a week, counting down to the next Friday."""
	lucky = next(e for e in ALL_EVENTS if e["id"] == "lucky-number")
	text = block("engine/overworld/time.asm", "RestartLuckyNumberCountdown")
	assert f"add {lucky['weekly']} + 1" in text, text
	# Nothing in his script checks the weekday, so any day of the week will do
	assert "VAR_WEEKDAY" not in block("maps/RadioTower1F.asm", "RadioTower1FLuckyNumberManScript")


def test_weekly_events_come_last_among_the_every_day_events():
	every_day = [e for e in ALL_EVENTS if "days" not in e]
	weekly = [i for i, e in enumerate(every_day) if "weekly" in e]
	assert weekly == list(range(len(every_day) - len(weekly), len(every_day)))


def test_weekday_events_keep_goldenrod_together_and_once_events_last():
	# Each day's list keeps the file's order, so the rules hold for every day
	weekly = [e for e in ALL_EVENTS if "days" in e]
	under = [i for i, e in enumerate(weekly) if "Goldenrod" in e["where"] and not e.get("once")]
	assert under == list(range(under[0], under[0] + len(under))), [weekly[i]["id"] for i in under]
	once = [i for i, e in enumerate(weekly) if e.get("once")]
	assert once == list(range(len(weekly) - len(once), len(weekly)))
