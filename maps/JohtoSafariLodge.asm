DEF NUM_SAFARI_STARTERS EQU 6

JohtoSafariLodge_MapScriptHeader:
	def_scene_scripts
	scene_script JohtoSafariLodgeCeremonyScene
	scene_const SCENE_JOHTOSAFARILODGE_CEREMONY
	scene_script JohtoSafariLodgeNoopScene
	scene_const SCENE_JOHTOSAFARILODGE_NOOP

	def_callbacks

	def_warp_events
	warp_event  4,  7, JOHTO_SAFARI_MEADOW, 2
	warp_event  5,  7, JOHTO_SAFARI_MEADOW, 2

	def_coord_events

	def_bg_events
	bg_event  3,  2, BGEVENT_JUMPTEXT, LodgeCrateText
	bg_event  2,  1, BGEVENT_JUMPTEXT, LodgeBooksText

	def_object_events
	; TODO: art bot — Gentleman sprite until the Warden overworld art lands.
	object_event  5,  3, SPRITE_GENTLEMAN, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, PAL_NPC_BROWN, OBJECTTYPE_SCRIPT, 0, JohtoSafariLodgeWardenScript, -1

JohtoSafariLodgeNoopScene:
	end

JohtoSafariLodgeCeremonyScene:
	checkevent EVENT_GOT_SAFARI_STARTER
	iftruefwd .Skip
	showtext LodgeWardenText1
	showtext LodgeWardenText2
	verbosegiveitems POKE_BALL, 5, iffalsefwd .NoRoom
	setflag ENGINE_POKEDEX
	showtext LodgeWardenText3
	showtext LodgeGiveStarterText
	random NUM_SAFARI_STARTERS
	ifequalfwd 0, .Bulbasaur
	ifequalfwd 1, .Charmander
	ifequalfwd 2, .Squirtle
	ifequalfwd 3, .Chikorita
	ifequalfwd 4, .Cyndaquil
	; 5
	givepoke TOTODILE, PLAIN_FORM, 5, ORAN_BERRY
	sjumpfwd .Done
.Bulbasaur:
	givepoke BULBASAUR, PLAIN_FORM, 5, ORAN_BERRY
	sjumpfwd .Done
.Charmander:
	givepoke CHARMANDER, PLAIN_FORM, 5, ORAN_BERRY
	sjumpfwd .Done
.Squirtle:
	givepoke SQUIRTLE, PLAIN_FORM, 5, ORAN_BERRY
	sjumpfwd .Done
.Chikorita:
	givepoke CHIKORITA, PLAIN_FORM, 5, ORAN_BERRY
	sjumpfwd .Done
.Cyndaquil:
	givepoke CYNDAQUIL, PLAIN_FORM, 5, ORAN_BERRY
.Done:
	setevent EVENT_GOT_SAFARI_STARTER
	showtext LodgeWardenText4
	setscene SCENE_JOHTOSAFARILODGE_NOOP
	end
.Skip:
	setscene SCENE_JOHTOSAFARILODGE_NOOP
	end
.NoRoom:
	showtext LodgeBagFullText
	end

JohtoSafariLodgeWardenScript:
	faceplayer
	checkevent EVENT_GOT_SAFARI_STARTER
	iffalse_jumptextfaceplayer LodgeWardenText1
	opentext
	writetext WardenReadyText
	yesorno
	iffalsefwd .NotYet
	writetext WardenWalkHomeText
	waitbutton
	closetext
	setmapscene CIANWOOD_CITY, SCENE_CIANWOODCITY_KORRINA_RUNS
	clearevent EVENT_CIANWOOD_CITY_WARDEN
	special Special_FadeBlackQuickly
	warpfacing DOWN, CIANWOOD_CITY, 15, 48
	end
.NotYet:
	jumpopenedtext LodgeWardenRepeatText

LodgeWardenText1:
	text "Welcome to my"
	line "LODGE, <PLAYER>."

	para "Every first-timer"
	line "gets a partner"
	cont "from the ZONE."

	para "I don't pick it."
	line "The ZONE does."
	done

LodgeWardenText2:
	text "Take this #dex."
	line "It records every"
	cont "#mon you meet."

	para "PROF.ELM sent it"
	line "ahead for you."

	para "And these 5 balls."
	line "Use them wisely!"
	done

LodgeWardenText3:
	text "Now, the crate."
	line "Place your hand on"
	cont "it, <PLAYER>."
	done

LodgeGiveStarterText:
	text "A warm glow!"

	para "<PLAYER> received"
	line "a partner #mon!"
	done

LodgeWardenText4:
	text "A fine partner."

	para "Take your time in"
	line "the meadow. Catch"
	cont "something with it."

	para "Talk to me when"
	line "you're ready to go"
	cont "home."
	done

LodgeWardenRepeatText:
	text "Warden: Your first"
	line "catch sticks with"
	cont "you."

	para "Go on. Practice."
	line "The grass is"
	cont "waiting."
	done

LodgeBagFullText:
	text "Your Pack is full."
	line "Make room, then"
	cont "talk to me again."
	done

LodgeCrateText:
	text "A sealed crate."
	line "It's warm to the"
	cont "touch."
	done

LodgeBooksText:
	text "Rows of Zone"
	line "logbooks."
	done
