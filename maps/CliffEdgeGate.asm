CliffEdgeGate_MapScriptHeader:
	def_scene_scripts
	scene_script CliffEdgeGateWardenScene
	scene_const SCENE_CLIFFEDGEGATE_WARDEN
	scene_script CliffEdgeGateNoopScene
	scene_const SCENE_CLIFFEDGEGATE_NOOP

	def_callbacks
	callback MAPCALLBACK_OBJECTS, CliffEdgeGateRocketCallback

	def_warp_events
	warp_event 17, 19, CIANWOOD_CITY, 8
	warp_event  3, 19, ROUTE_47, 1

	def_coord_events

	def_bg_events
	bg_event 17,  6, BGEVENT_ITEM + OVAL_STONE, EVENT_CLIFF_EDGE_GATE_HIDDEN_OVAL_STONE

	def_object_events
	object_event 11, 16, SPRITE_RECEPTIONIST, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, PAL_NPC_GREEN, OBJECTTYPE_COMMAND, jumptextfaceplayer, CliffEdgeGateReceptionistText, EVENT_YELLOW_FOREST_ROCKET_TAKEOVER
	object_event  3,  4, SPRITE_SCIENTIST, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, PAL_NPC_RED, OBJECTTYPE_SCRIPT, 0, ProfOaksAide3Script, EVENT_YELLOW_FOREST_ROCKET_TAKEOVER
	; TODO: show this grunt again when the Yellow Forest rocket plot starts.
	; Hidden until EVENT_GOT_SAFARI_STARTER, then hidden once the forest is cleared.
	object_event 17, 16, SPRITE_ROCKET, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_GENERICTRAINER, 3, GenericTrainerGruntM12, EVENT_CLIFF_EDGE_GATE_ROCKET
	; TODO: art bot — SPRITE_GENTLEMAN is the Warden placeholder.
	object_event 16, 18, SPRITE_GENTLEMAN, SPRITEMOVEDATA_STANDING_RIGHT, 0, 0, -1, PAL_NPC_BROWN, OBJECTTYPE_SCRIPT, 0, CliffEdgeGateWardenIntro, EVENT_CLIFF_EDGE_GATE_WARDEN
	object_event  3, 19, SPRITE_GENTLEMAN, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, PAL_NPC_BROWN, OBJECTTYPE_SCRIPT, 0, CliffEdgeGateWardenBlock, EVENT_GOT_SAFARI_STARTER

	object_const_def
	const CLIFFEDGEGATE_RECEPTIONIST
	const CLIFFEDGEGATE_SCIENTIST
	const CLIFFEDGEGATE_ROCKET
	const CLIFFEDGEGATE_WARDEN

CliffEdgeGateRocketCallback:
	checkevent EVENT_GOT_SAFARI_STARTER
	iffalsefwd .Hide
	checkevent EVENT_CLEARED_YELLOW_FOREST
	iftruefwd .Hide
	appear CLIFFEDGEGATE_ROCKET
	endcallback

.Hide:
	disappear CLIFFEDGEGATE_ROCKET
	endcallback

CliffEdgeGateWardenScene:
	turnobject PLAYER, LEFT
	showtext CliffEdgeGateWardenIntroText
	disappear CLIFFEDGEGATE_WARDEN
	setscene SCENE_CLIFFEDGEGATE_NOOP
	end

CliffEdgeGateNoopScene:
	end

CliffEdgeGateWardenIntro:
	jumptextfaceplayer CliffEdgeGateWardenIntroText

CliffEdgeGateWardenBlock:
	jumptextfaceplayer CliffEdgeGateWardenBlockText

CliffEdgeGateWardenIntroText:
	text "The ZONE is just"
	line "ahead. Once it's"
	cont "built, that is!"
	done

CliffEdgeGateWardenBlockText:
	text "Not that way!"
	line "The ZONE first."
	done

ProfOaksAide3Script:
	faceplayer
	opentext
	checkevent EVENT_GOT_MACHO_BRACE_FROM_PROF_OAKS_AIDE
	iftruefwd .Explain
	writetext ProfOaksAide3HiText
	waitbutton
	setval16 45
	special CountCaught
	iftruefwd .HereYouGo
.UhOh
	jumpopenedtext ProfOaksAide3UhOhText

.HereYouGo
	writetext ProfOaksAide3HereYouGoText
	waitbutton
	verbosegiveitem MACHO_BRACE, iffalsefwd .NoRoom
	setevent EVENT_GOT_MACHO_BRACE_FROM_PROF_OAKS_AIDE
.Explain
	jumpthisopenedtext

	text "That Macho Brace"
	line "helps a #mon"

	para "grow more from"
	line "battling, but"
	cont "slows it down."
	done

.NoRoom
	jumpthisopenedtext

	text "Oh! I see you"
	line "don't have any"
	cont "room for this."
	done

GenericTrainerGruntM12:
	generictrainer GRUNTM, 12, EVENT_BEAT_ROCKET_GRUNTM_12, GruntM12SeenText, GruntM12BeatenText

	text "Yellow Forest is"
	line "full of rare"
	cont "#mon."

	para "We're nabbing them"
	line "all for ourselves!"
	done

CliffEdgeGateReceptionistText:
	text "Yellow Forest is"
	line "this way!"

	para "It's a popular"
	line "tourist sight!"
	done

ProfOaksAide3HiText:
	text "Hello there! I'm"
	line "Prof.Oak's aide."

	para "If you caught 45"
	line "kinds of #mon,"

	para "I'm supposed to"
	line "give you an item."

	para "So, <PLAYER>,"
	line "have you caught"

	para "at least 45 kinds"
	line "of #mon?"
	done

ProfOaksAide3UhOhText:
	text "Let's see…"
	line "Uh-oh! You've only"

	para "caught "
	text_decimal wTempDexOwn, 2, 3
	text " kinds"
	line "of #mon."

	para "Come back and see"
	line "me when you catch"
	cont "45 kinds."
	done

ProfOaksAide3HereYouGoText:
	text "Let's see…"
	line "Great job! You've"

	para "caught "
	text_decimal wTempDexOwn, 2, 3
	text " kinds"
	line "of #mon."

	para "Congratulations!"
	line "Here you go!"
	done



GruntM12SeenText:
	text "You're curious"
	line "about our plans?"

	para "Beat me and I'll"
	line "tell you!"
	done

GruntM12BeatenText:
	text "You were supposed"
	line "to lose!"
	done
