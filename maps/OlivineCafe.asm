	object_const_def
	const OLIVINECAFE_SAILOR1
	const OLIVINECAFE_FISHING_GURU
	const OLIVINECAFE_SAILOR2
	const OLIVINECAFE_JUGGLER

OlivineCafe_MapScripts:
	def_scene_scripts

	def_callbacks

OlivineCafeStrengthSailorScript:
	faceplayer
	opentext
	checkevent EVENT_GOT_HM04_STRENGTH
	iftrue .GotStrength
	writetext OlivineCafeStrengthSailorText
	promptbutton
	verbosegiveitem HM_STRENGTH
	setevent EVENT_GOT_HM04_STRENGTH
.GotStrength:
	writetext OlivineCafeStrengthSailorText_GotStrength
	waitbutton
	closetext
	end

OlivineCafeFishingGuruScript:
	jumptextfaceplayer OlivineCafeFishingGuruText

OlivineCafeSailorScript:
	jumptextfaceplayer OlivineCafeSailorText

OlivineCafeJugglerJeanScript:
	faceplayer
	opentext
	checkevent EVENT_BEAT_JUGGLER_JEAN
	iftrue .Beaten
	writetext OlivineCafeJugglerJeanIntroText
	waitbutton
	closetext
	winlosstext OlivineCafeJugglerJeanWinText, 0
	loadtrainer JUGGLER, JEAN
	startbattle
	reloadmapafterbattle
	setevent EVENT_BEAT_JUGGLER_JEAN
	opentext
.GiveCard:
	writetext OlivineCafeJugglerJeanAfterBattleText
	promptbutton
	writetext OlivineCafeJugglerJeanGotCardText
	playsound SFX_ITEM
	waitsfx
	setflag ENGINE_JUGGLER_CARD
	promptbutton
	sjump .GotCard

.Beaten:
	checkflag ENGINE_JUGGLER_CARD
	iffalse .GiveCard
.GotCard:
	writetext OlivineCafeJugglerJeanBeatenText
	waitbutton
	closetext
	end

OlivineCafeStrengthSailorText:
	text "Hah! Your #MON"
	line "sure look like"
	cont "lightweights!"

	para "They don't have"
	line "the power to move"
	cont "boulders aside."

	para "Here, use this"
	line "and teach them"
	cont "STRENGTH!"
	done

OlivineCafeStrengthSailorText_GotStrength:
	text "On the sea, the"
	line "only thing you can"

	para "count on is your"
	line "own good self!"

	para "I'm so proud of my"
	line "buff bod!"
	done

OlivineCafeFishingGuruText:
	text "OLIVINE CAFE's"
	line "menu is chock full"

	para "of hearty fare for"
	line "beefy SAILORS!"
	done

OlivineCafeSailorText:
	text "Whenever I roll"
	line "into this town, I"

	para "always visit the"
	line "OLIVINE CAFE."

	para "Everything on the"
	line "menu makes me feel"

	para "stronger. I can't"
	line "stop eating!"
	done

OlivineCafeJugglerJeanIntroText:
	text "I used to juggle"
	line "in a circus in"
	cont "FUCHSIA CITY."

	para "I had to leave."
	line "I didn't like how"
	cont "they treated their"
	cont "#MON."

	para "I felt so bad for"
	line "them that I took"
	cont "some along with"
	cont "me."

	para "Let's battle! I'd"
	line "like to see how"
	cont "you treat your"
	cont "#MON."
	done

OlivineCafeJugglerJeanWinText:
	text "Chapeau!"
	line "Well done!"
	done

OlivineCafeJugglerJeanAfterBattleText:
	text "It's clear from how"
	line "you battle that"
	cont "you treat your"
	cont "#MON well."

	para "Here. Let me put"
	line "my favorite game"
	cont "on your #GEAR."
	done

OlivineCafeJugglerJeanGotCardText:
	text "<PLAYER>'s #GEAR"
	line "got the BALL"
	cont "card!"
	done

OlivineCafeJugglerJeanBeatenText:
	text "My #MON and I"
	line "just juggle for"
	cont "fun these days."
	done

OlivineCafe_MapEvents:
	db 0, 0 ; filler

	def_warp_events
	warp_event  2,  7, OLIVINE_CITY, 7
	warp_event  3,  7, OLIVINE_CITY, 7

	def_coord_events

	def_bg_events

	def_object_events
	object_event  4,  3, SPRITE_SAILOR, SPRITEMOVEDATA_STANDING_LEFT, 0, 0, -1, -1, 0, OBJECTTYPE_SCRIPT, 0, OlivineCafeStrengthSailorScript, -1
	object_event  7,  3, SPRITE_FISHING_GURU, SPRITEMOVEDATA_WALK_UP_DOWN, 0, 1, -1, -1, 0, OBJECTTYPE_SCRIPT, 0, OlivineCafeFishingGuruScript, -1
	object_event  6,  6, SPRITE_SAILOR, SPRITEMOVEDATA_STANDING_UP, 0, 0, -1, -1, 0, OBJECTTYPE_SCRIPT, 0, OlivineCafeSailorScript, -1
	object_event  1,  1, SPRITE_JUGGLER, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, -1, PAL_NPC_BLUE, OBJECTTYPE_SCRIPT, 0, OlivineCafeJugglerJeanScript, -1
