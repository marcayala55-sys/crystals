CianwoodPlayersHouse1F_MapScriptHeader:
	def_scene_scripts
	scene_const SCENE_CIANWOODPLAYERSHOUSE1F_MEET_MOM
	scene_const SCENE_CIANWOODPLAYERSHOUSE1F_NOOP

	def_callbacks

	def_warp_events
	warp_event  8,  7, CIANWOOD_CITY, 4
	warp_event  9,  7, CIANWOOD_CITY, 4
	warp_event 11,  0, CIANWOOD_PLAYERS_HOUSE_2F, 1

	def_coord_events
	coord_event 10,  4, SCENE_CIANWOODPLAYERSHOUSE1F_MEET_MOM, CianwoodMomTrigger1
	coord_event 11,  4, SCENE_CIANWOODPLAYERSHOUSE1F_MEET_MOM, CianwoodMomTrigger2
	coord_event  9,  1, SCENE_CIANWOODPLAYERSHOUSE1F_MEET_MOM, CianwoodMomTrigger3
	coord_event  9,  2, SCENE_CIANWOODPLAYERSHOUSE1F_MEET_MOM, CianwoodMomTrigger4

	def_bg_events
	bg_event  1,  1, BGEVENT_JUMPTEXT, CianwoodPlayersHouse1FFridgeText
	bg_event  2,  1, BGEVENT_JUMPTEXT, CianwoodPlayersHouse1FSinkText
	bg_event  3,  1, BGEVENT_JUMPTEXT, CianwoodPlayersHouse1FStoveText
	bg_event  6,  1, BGEVENT_UP, CianwoodPlayersHouse1FTVScript

	def_object_events
	object_event  9,  4, SPRITE_MOM, SPRITEMOVEDATA_STANDING_LEFT, 0, 0, -1, 0, OBJECTTYPE_SCRIPT, 0, CianwoodMomScript, EVENT_PLAYERS_HOUSE_MOM_1
	object_event  3,  2, SPRITE_MOM, SPRITEMOVEDATA_STANDING_UP, 0, 0, (1 << MORN), 0, OBJECTTYPE_SCRIPT, 0, CianwoodMomScript, EVENT_PLAYERS_HOUSE_MOM_2
	object_event  9,  4, SPRITE_MOM, SPRITEMOVEDATA_STANDING_LEFT, 0, 0, (1 << DAY), 0, OBJECTTYPE_SCRIPT, 0, CianwoodMomScript, EVENT_PLAYERS_HOUSE_MOM_2
	object_event  6,  3, SPRITE_MOM, SPRITEMOVEDATA_STANDING_UP, 0, 0, (1 << EVE), 0, OBJECTTYPE_SCRIPT, 0, CianwoodMomScript, EVENT_PLAYERS_HOUSE_MOM_2
	object_event  1,  2, SPRITE_MOM, SPRITEMOVEDATA_STANDING_UP, 0, 0, (1 << NITE), 0, OBJECTTYPE_SCRIPT, 0, CianwoodMomScript, EVENT_PLAYERS_HOUSE_MOM_2

	object_const_def
	const CIANWOODPLAYERSHOUSE1F_MOM1

CianwoodMomTrigger1:
	playmusic MUSIC_MOM
	showemote EMOTE_SHOCK, CIANWOODPLAYERSHOUSE1F_MOM1, 15
	turnobject CIANWOODPLAYERSHOUSE1F_MOM1, RIGHT
	turnobject PLAYER, LEFT
	sjumpfwd CianwoodMomEventScript

CianwoodMomTrigger2:
	playmusic MUSIC_MOM
	showemote EMOTE_SHOCK, CIANWOODPLAYERSHOUSE1F_MOM1, 15
	turnobject CIANWOODPLAYERSHOUSE1F_MOM1, RIGHT
	applyonemovement PLAYER, slow_step_left
	sjumpfwd CianwoodMomEventScript

CianwoodMomTrigger3:
	playmusic MUSIC_MOM
	showemote EMOTE_SHOCK, CIANWOODPLAYERSHOUSE1F_MOM1, 15
	turnobject CIANWOODPLAYERSHOUSE1F_MOM1, UP
	applymovement PLAYER, .two_steps_down
	sjumpfwd CianwoodMomEventScript

.two_steps_down
	step_down
	step_down
	step_end

CianwoodMomTrigger4:
	playmusic MUSIC_MOM
	showemote EMOTE_SHOCK, CIANWOODPLAYERSHOUSE1F_MOM1, 15
	turnobject CIANWOODPLAYERSHOUSE1F_MOM1, UP
	applyonemovement PLAYER, slow_step_down
CianwoodMomEventScript:
	opentext
	writetext CianwoodMomIntroText
	promptbutton
	givespecialitem POKEGEAR
	setflag ENGINE_POKEGEAR
	setflag ENGINE_PHONE_CARD
	addcellnum PHONE_MOM
	setscene SCENE_CIANWOODPLAYERSHOUSE1F_NOOP
	setevent EVENT_PLAYERS_HOUSE_MOM_1
	clearevent EVENT_PLAYERS_HOUSE_MOM_2
	writetext CianwoodMomPokegearText
	promptbutton
	special Special_SetDayOfWeek
.InitialSetDSTFlag:
	writetext CianwoodMomDSTText
	yesorno
	iffalsefwd .NotDST
	special Special_InitialSetDSTFlag
	yesorno
	iffalse .InitialSetDSTFlag
	sjumpfwd .InitializedDSTFlag
.NotDST:
	special Special_InitialClearDSTFlag
	yesorno
	iffalse .InitialSetDSTFlag
.InitializedDSTFlag:
	writetext CianwoodMomRunningShoesText
	yesorno
	iftruefwd .NoInstructions
	writetext CianwoodMomInstructionsText
	promptbutton
.NoInstructions:
	writetext CianwoodMomOutroText
	waitbutton
	closetext
	turnobject CIANWOODPLAYERSHOUSE1F_MOM1, LEFT
	special RestartMapMusic
	end

CianwoodPlayersHouse1FFridgeText:
	text "Let's see what's"
	line "in the fridge…"

	para "Fresh Water and"
	line "tasty Lemonade!"
	done

CianwoodPlayersHouse1FSinkText:
	text "The sink is spot-"
	line "less. Mom likes it"
	cont "clean."
	done

CianwoodPlayersHouse1FStoveText:
	text "Mom's specialty!"

	para "Cinnabar Volcano"
	line "Burger!"
	done

CianwoodPlayersHouse1FTVScript:
	jumpthistext

	text "There's a movie on"
	line "TV: Stars dot the"

	para "sky as two boys"
	line "ride on a train…"

	para "I'd better get"
	line "rolling too!"
	done

CianwoodMomScript:
	faceplayer
	checkscene
	iffalsefwd .MomEvent
	jumpthistext

	text "The Warden is"
	line "waiting outside."

	para "Go on, <PLAYER>!"
	done

.MomEvent:
	playmusic MUSIC_MOM
	sjump CianwoodMomEventScript

CianwoodMomIntroText:
	text "Oh, <PLAYER>!"
	line "You're awake."

	para "Your #gear is"
	line "back from the"
	cont "repair shop."

	para "Here you go!"
	done

CianwoodMomPokegearText:
	text "#mon Gear, or"
	line "just #gear."

	para "It's essential if"
	line "you want to be a"
	cont "good trainer."

	para "Oh, the day of the"
	line "week isn't set."

	para "You mustn't forget"
	line "that!"
	done

CianwoodMomDSTText:
	text "Is it Daylight"
	line "Saving Time now?"
	done

CianwoodMomRunningShoesText:
	text "Come home to"
	line "adjust your clock"

	para "for Daylight"
	line "Saving Time."

	para "By the way, do"
	line "you know how to"

	para "use your new"
	line "Running Shoes?"
	done

CianwoodMomInstructionsText:
	text "I'll read the"
	line "instructions."

	para "Just hold down the"
	line "B Button to run,"
	cont "indoors or out."

	para "Or use the Option"
	line "to always run, and"
	cont "hold B to walk."
	done

CianwoodMomOutroText:
	text "Gee, aren't they"
	line "convenient?"
	done
