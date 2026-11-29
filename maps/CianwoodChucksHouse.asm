CianwoodChucksHouse_MapScriptHeader:
	def_scene_scripts
	scene_script CianwoodChucksHouseNoopScene
	scene_const SCENE_CIANWOODCHUCKSHOUSE_NOOP
	scene_script CianwoodChucksHousePassingScene
	scene_const SCENE_CIANWOODCHUCKSHOUSE_PASSING

	def_callbacks
	callback MAPCALLBACK_OBJECTS, CianwoodChucksHouseCallback

	def_warp_events
	warp_event  3,  7, CIANWOOD_CITY, 9
	warp_event  4,  7, CIANWOOD_CITY, 9

	def_coord_events

	def_bg_events
	bg_event  5,  1, BGEVENT_JUMPSTD, radio2
	bg_event  6,  1, BGEVENT_JUMPSTD, difficultbookshelf
	bg_event  7,  1, BGEVENT_JUMPSTD, difficultbookshelf

	def_object_events
	object_event  4,  2, SPRITE_CHUCK, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_SCRIPT, 0, CianwoodChuckSilent, -1
	object_event  3,  2, SPRITE_MATRON, SPRITEMOVEDATA_STANDING_RIGHT, 0, 0, -1, PAL_NPC_BROWN, OBJECTTYPE_SCRIPT, 0, CianwoodChucksWifeIndoors, -1
	object_event  5,  2, SPRITE_BLACK_BELT, SPRITEMOVEDATA_STANDING_LEFT, 0, 0, -1, 0, OBJECTTYPE_SCRIPT, 0, CianwoodYoshiSilent, -1
	; TODO: art bot — SPRITE_MAYLENE stands in for Korrina.
	object_event  2,  4, SPRITE_MAYLENE, SPRITEMOVEDATA_STANDING_RIGHT, 0, 0, -1, PAL_NPC_RED, OBJECTTYPE_SCRIPT, 0, CianwoodKorrinaSilent, -1
	object_event  6,  4, SPRITE_JASMINE, SPRITEMOVEDATA_STANDING_LEFT, 0, 0, -1, 0, OBJECTTYPE_SCRIPT, 0, CianwoodJasmineSilent, -1

	object_const_def
	const CHUCKSHOUSE_CHUCK
	const CHUCKSHOUSE_WIFE
	const CHUCKSHOUSE_YOSHI
	const CHUCKSHOUSE_KORRINA
	const CHUCKSHOUSE_JASMINE

; The room is empty until the passing scene, then only his wife remains.
CianwoodChucksHouseCallback:
	checkscene
	iftruefwd .Passing
	disappear CHUCKSHOUSE_CHUCK
	disappear CHUCKSHOUSE_YOSHI
	disappear CHUCKSHOUSE_KORRINA
	disappear CHUCKSHOUSE_JASMINE
.Passing:
	endcallback

CianwoodChucksHouseNoopScene:
	end

CianwoodChuckSilent:
CianwoodYoshiSilent:
CianwoodKorrinaSilent:
CianwoodJasmineSilent:
	end

CianwoodChucksHousePassingScene:
	applymovement PLAYER, CianwoodChuckPlayerWalk
	special Special_FadeOutMusic
	showtext ChuckPassingText1
	showtext ChuckPassingText2
	showtext ChuckPassingText3
	showtext ChuckPassingText4
	showtext ChuckPassingText5
	showtext ChuckPassingText6
	showtext ChuckPassingText7
	showtext ChuckPassingText8
	showtext ChuckPassingText9
	showtext ChuckPassingText10
	showtext ChuckPassingText11
	showtext ChuckPassingText12
	setevent EVENT_CHUCK_DIED
	clearevent EVENT_CIANWOOD_JASMINE_PRESENT
	clearevent EVENT_CIANWOOD_BICYCLE_BALL
	clearevent EVENT_CIANWOOD_KORRINA
	setmapscene CIANWOOD_POKECENTER_1F, SCENE_CIANWOODPOKECENTER1F_JASMINE_ASKS
	setscene SCENE_CIANWOODCHUCKSHOUSE_NOOP
	playmusic MUSIC_NONE
	pause 60
	special Special_FadeBlackQuickly
	warp CIANWOOD_POKECENTER_1F, 3, 7
	end

CianwoodChuckPlayerWalk:
	step_up
	step_up
	step_up
	step_end

; SecretPotion still uses the pharmacy story flags.
CianwoodChucksWifeIndoors:
	checkevent EVENT_CHUCK_DIED
	iffalsefwd .Resting
	checkevent EVENT_GOT_SECRETPOTION_FROM_PHARMACY
	iftruefwd .After
	checkevent EVENT_JASMINE_EXPLAINED_AMPHYS_SICKNESS
	iffalsefwd .Mourning
	faceplayer
	opentext
	writetext ChucksWifeGiveSecretpotionText
	promptbutton
	verbosegivekeyitem SECRETPOTION
	setevent EVENT_GOT_SECRETPOTION_FROM_PHARMACY
	jumpopenedtext ChucksWifeDescribeSecretpotionText
.After:
.Mourning:
	jumptextfaceplayer CianwoodChucksWifeText
.Resting:
	jumptextfaceplayer CianwoodChucksWifeRestingText

CianwoodChucksWifeRestingText:
	text "Chuck's wife: He's"
	line "resting. Please"
	cont "keep it quiet."
	done

CianwoodChucksWifeText:
	text "Chuck's wife: He"
	line "loved this GYM."

	para "Guests are always"
	line "welcome. He'd have"
	cont "insisted."
	done

ChuckPassingText1:
	text "Chuck: Hah..."
	line "You made it,"
	cont "kid."

	para "Sit. No hero"
	line "stuff today."
	done

ChuckPassingText2:
	text "Chuck's wife: He"
	line "wouldn't take his"
	cont "medicine unless"
	cont "I yelled."
	done

ChuckPassingText3:
	text "Chuck: Thirty"
	line "years of bellowing"
	cont "at the waves."

	para "Turns out they"
	line "didn't listen,"
	cont "either."
	done

ChuckPassingText4:
	text "Chuck: Korrina."

	para "You'll mind the"
	line "GYM. Loudly."

	para "Don't let them"
	line "see you worry."
	done

ChuckPassingText5:
	text "Korrina: ...Yes,"
	line "Chuck. I'll keep"
	cont "the door open."
	done

ChuckPassingText6:
	text "Chuck: Yoshi."

	para "You were never"
	line "the strongest."
	cont "You were always"
	cont "the first to stay."
	done

ChuckPassingText7:
	text "Yoshi: Master..."
	line "OSU."
	done

ChuckPassingText8:
	text "Chuck: JASMINE."

	para "You chose the"
	line "steady kind of"
	cont "strong. Good."

	para "Tell LANCE I'm"
	line "sorry I couldn't"
	cont "make the reunion."
	done

ChuckPassingText9:
	text "Jasmine: I will."
	line "...I'll tell him"
	cont "myself."
	done

ChuckPassingText10:
	text "Chuck: You, kid."

	para "The ZONE sends me"
	line "a new face today?"

	para "Good. This old"
	line "town needs new"
	cont "faces."
	done

ChuckPassingText11:
	text "Chuck: Take care"
	line "of your partner."

	para "And the sea."
	line "It's bigger than"
	cont "us. Hah..."
	done

ChuckPassingText12:
	text "Chuck's wife: ..."
	line "Rest now, dear."
	prompt
