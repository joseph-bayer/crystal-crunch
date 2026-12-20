"""The blackjack dealer's Lucky Egg: win BLACKJACK_LUCKY_EGG_STREAK (4) hands in a row and she gives it
as you leave the table, once a game, at either Game Corner. A push neither counts nor breaks the
streak; a loss, or leaving, sets it back to 0. With a full bag she keeps it for the next time you
leave. Until she has given it, she says how to win it when you sit down."""

import pytest

from harness.data import global_constants
from harness.alt_shiny import item_index
from test_battle_tower_reward import bag_items, fill_items_pocket, make_room
from test_blackjack import (ask_the_dealer, bet, card, give_coin_case, set_coins, stand, result,
	wait_for_bet, answer_leave, title_loops, ACE, KING)

STREAK = global_constants().values["BLACKJACK_LUCKY_EGG_STREAK"]
LUCKY_EGG = item_index("LUCKY_EGG")


def rig_next(game, *cards):
	"""Put these cards next in the shoe, from where it is."""
	pos = game.peek("wBlackjackDeckPos")
	for i, value in enumerate(cards):
		game.poke("wBlackjackDeck", value, pos + i)


def play(game, outcome):
	"""One hand of 10 coins, its cards rigged for the outcome, up to its result."""
	wait_for_bet(game)
	if outcome == "win": # 19 against 17
		rig_next(game, card(10), card(10), card(9), card(7))
	elif outcome == "lose": # 17 against 19
		rig_next(game, card(10), card(10), card(7), card(9))
	elif outcome == "push": # 18 against 18
		rig_next(game, card(10), card(10), card(8), card(8))
	elif outcome == "blackjack":
		rig_next(game, card(ACE), card(10), card(KING), card(7))
	bet(game, 10)
	if outcome != "blackjack":
		stand(game)
	result(game, {"win": "You win!", "lose": "You lose.", "push": "Push.",
		"blackjack": "Blackjack!"}[outcome])
	game.press("a", hold=4, after=10) # BET: on to the next hand


def sit_down(game, map_name="GOLDENROD_GAME_CORNER"):
	give_coin_case(game)
	set_coins(game, 500)
	ask_the_dealer(game, map_name=map_name)
	game.press("start", hold=4, after=10) # past the title


def leave(game):
	"""LEAVE from the bet window, YES, then through whatever the dealer says, back to walking.
	Returns every screen of text on the way."""
	wait_for_bet(game)
	game.wait(10)
	game.press("b", hold=4, after=10)
	answer_leave(game, yes=True)
	seen = []
	for _ in range(80):
		game.wait(20)
		text = game.screen_text()
		if not seen or seen[-1] != text:
			seen.append(text)
		if game.peek("wScriptRunning") == 0 and game.peek("wWindowStackSize") == 0:
			break
		game.press("a", hold=4, after=10)
	assert game.peek("wScriptRunning") == 0, "the dealer's script never finished"
	return "\n".join(seen)


def lucky_eggs(game):
	return bag_items(game).get(LUCKY_EGG, 0)


def got_it(game):
	return game.event_flag("EVENT_GOT_BLACKJACK_LUCKY_EGG")


def test_the_streak_is_four():
	assert STREAK == 4


def test_four_wins_in_a_row_give_the_egg_as_you_leave(game):
	sit_down(game)
	for _ in range(STREAK):
		play(game, "win")
	assert lucky_eggs(game) == 0, "not until you leave"
	text = leave(game)
	assert "You won four wins" in text
	assert lucky_eggs(game) == 1
	assert got_it(game)


def test_three_wins_a_loss_and_three_more_give_nothing(game):
	sit_down(game)
	for outcome in ["win"] * 3 + ["lose"] + ["win"] * 3:
		play(game, outcome)
	text = leave(game)
	assert "You won four" not in text
	assert lucky_eggs(game) == 0
	assert not game.event_flag("EVENT_BLACKJACK_LUCKY_EGG_EARNED")


def test_a_push_doesnt_break_the_streak(game):
	sit_down(game)
	for outcome in ["win", "win", "push", "win", "win"]:
		play(game, outcome)
	leave(game)
	assert lucky_eggs(game) == 1


def test_a_push_doesnt_count(game):
	sit_down(game)
	for outcome in ["win", "win", "push", "win"]:
		play(game, outcome)
	leave(game)
	assert lucky_eggs(game) == 0


def test_a_blackjack_counts_as_a_win(game):
	sit_down(game)
	for outcome in ["win", "blackjack", "win", "blackjack"]:
		play(game, outcome)
	leave(game)
	assert lucky_eggs(game) == 1


def test_a_loss_after_earning_it_keeps_it(game):
	sit_down(game)
	for outcome in ["win"] * STREAK + ["lose", "lose"]:
		play(game, outcome)
	leave(game)
	assert lucky_eggs(game) == 1


def test_leaving_resets_the_streak(game):
	sit_down(game)
	for _ in range(3):
		play(game, "win")
	leave(game)
	sit_down(game)
	play(game, "win")
	leave(game)
	assert lucky_eggs(game) == 0


def test_only_one_egg_a_game(game):
	sit_down(game)
	for _ in range(STREAK):
		play(game, "win")
	leave(game)
	sit_down(game)
	for _ in range(STREAK):
		play(game, "win")
	text = leave(game)
	assert "You won four" not in text
	assert lucky_eggs(game) == 1


def test_the_hint_and_no_hint_once_given(game):
	give_coin_case(game)
	set_coins(game, 500)
	game.warp("GOLDENROD_GAME_CORNER", 10, 3)
	game.press("up")
	game.press("a")
	game.wait_for_text("Care for a game")
	game.wait(30)
	game.press("a", hold=4, after=30)
	game.wait_for_text("If you win four")
	game.set_event_flag("EVENT_GOT_BLACKJACK_LUCKY_EGG")
	count = title_loops(game)
	while title_loops(game) <= count + 1:
		game.press("a", hold=4, after=30) # through the hint, on to the game
	game.press("start", hold=4, after=10)
	leave(game)
	ask_the_dealer(game) # with the flag set it expects no hint, and fails on one


def test_a_full_bag_keeps_it_for_next_time(game):
	fill_items_pocket(game)
	sit_down(game)
	for _ in range(STREAK):
		play(game, "win")
	text = leave(game)
	assert "onto this for you." in text
	assert lucky_eggs(game) == 0 and not got_it(game)
	make_room(game)
	sit_down(game)
	text = leave(game) # no more wins
	assert "You won four wins" in text
	assert lucky_eggs(game) == 1 and got_it(game)


def test_celadons_dealer_gives_it_too(game):
	sit_down(game, "CELADON_GAME_CORNER")
	for _ in range(STREAK):
		play(game, "win")
	leave(game)
	assert lucky_eggs(game) == 1
