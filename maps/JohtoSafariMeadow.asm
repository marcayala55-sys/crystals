JohtoSafariMeadow_MapScriptHeader:
	def_scene_scripts
	scene_script JohtoSafariMeadowTutorialScene
	scene_const SCENE_JOHTOSAFARIMEADOW_TUTORIAL
	scene_script JohtoSafariMeadowNoopScene
	scene_const SCENE_JOHTOSAFARIMEADOW_NOOP

	def_callbacks

	def_warp_events
	warp_event 10, 23, SAFARI_CAVE, 3
	warp_event 11, 23, SAFARI_CAVE, 3
	warp_event  3,  3, JOHTO_SAFARI_LODGE, 1

	def_coord_events
	coord_event 12,  1, SCENE_ALWAYS, JohtoSafariNorthGate
	coord_event 13,  1, SCENE_ALWAYS, JohtoSafariNorthGate
	coord_event 26,  8, SCENE_ALWAYS, JohtoSafariEastGate
	coord_event 26,  9, SCENE_ALWAYS, JohtoSafariEastGate

	def_bg_events

	def_object_events
	; TODO: art bot — Gentleman sprite until the Warden overworld art lands.
	object_event 11, 21, SPRITE_GENTLEMAN, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, PAL_NPC_BROWN, OBJECTTYPE_SCRIPT, 0, JohtoSafariWardenScript, -1
	object_event  6,  5, SPRITE_SAFARI_OFFICER, SPRITEMOVEDATA_SPINRANDOM_SLOW, 0, 0, -1, PAL_NPC_GREEN, OBJECTTYPE_COMMAND, jumptextfaceplayer, MeadowKeeperAText, -1
	object_event 24,  8, SPRITE_SAFARI_OFFICER, SPRITEMOVEDATA_STANDING_LEFT, 0, 0, -1, PAL_NPC_GREEN, OBJECTTYPE_COMMAND, jumptextfaceplayer, MeadowKeeperBText, -1
	object_event 22,  3, SPRITE_SAFARI_OFFICER, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, PAL_NPC_GREEN, OBJECTTYPE_COMMAND, jumptextfaceplayer, MeadowKeeperCText, -1

	object_const_def
	const JOHTO_SAFARI_WARDEN

SafariTutorialEnsureMon:
	ld a, [wPartyCount]
	and a
	ret nz
	ld a, MAGIKARP
	ld [wCurPartySpecies], a
	xor a
	ld [wCurForm], a
	ld a, 5
	ld [wCurPartyLevel], a
	xor a
	ld [wCurItem], a
	ld [wCurPlayerMove], a
	ld a, POKE_BALL
	ld [wGiftMonBall], a
	ld a, $fe
	ldh [hScriptVar], a
	farcall GivePoke
	ret

; The lesson catch is only a demonstration. Drop the helper and the Sentret.
SafariTutorialClearHelper:
	xor a
	ld [wPartyCount], a
	ret

JohtoSafariMeadowNoopScene:
	end

JohtoSafariMeadowTutorialScene:
	checkevent EVENT_LEARNED_TO_CATCH_POKEMON
	iftruefwd .Skip
	turnobject PLAYER, UP
	showtext MeadowWardenText1
	showtext MeadowWardenText2
	; The demo needs a battler. A silent Magikarp is removed after.
	callasm SafariTutorialEnsureMon
	loadwildmon SENTRET, 3
	catchtutorial BATTLETYPE_TUTORIAL
	callasm SafariTutorialClearHelper
	showtext MeadowWardenText3
	setevent EVENT_LEARNED_TO_CATCH_POKEMON
	setscene SCENE_JOHTOSAFARIMEADOW_NOOP
	warp JOHTO_SAFARI_LODGE, 5, 6
	end
.Skip:
	setscene SCENE_JOHTOSAFARIMEADOW_NOOP
	end

JohtoSafariWardenScript:
	faceplayer
	checkevent EVENT_GOT_SAFARI_STARTER
	iffalse_jumptextfaceplayer MeadowWardenWaitText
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
	jumpopenedtext WardenNotYetText

JohtoSafariNorthGate:
JohtoSafariEastGate:
	turnobject PLAYER, DOWN
	showtext MeadowGateShutText
	applyonemovement PLAYER, step_down
	end

MeadowWardenText1:
	text "Here we are! The"
	line "JOHTO SAFARI ZONE!"

	para "Wild #mon live"
	line "in the tall grass."
	cont "They don't come"
	cont "with a name tag."

	para "To make one a"
	line "partner, throw a"
	cont "# Ball."
	done

MeadowWardenText2:
	text "A weakened #mon"
	line "is easier to get."
	cont "Sleep and burns"
	cont "help too."

	para "Let me show you."
	line "Watch closely,"
	cont "<PLAYER>!"
	done

MeadowWardenText3:
	text "See? Gentle and"
	line "patient. That's"
	cont "the trick."

	para "Don't get greedy."
	line "Even #mon need"
	cont "a moment to trust"
	cont "you."

	para "Come on, the LODGE"
	line "is just ahead."
	done

MeadowWardenWaitText:
	text "The LODGE is just"
	line "north of here."
	done

WardenReadyText:
	text "Ready to go home,"
	line "<PLAYER>?"
	done

WardenNotYetText:
	text "Take your time."
	line "The grass isn't"
	cont "going anywhere."
	done

WardenWalkHomeText:
	text "Then let's go."

	para "Mind your step in"
	line "the cave, <PLAYER>."
	done

MeadowKeeperAText:
	text "Keeper: The tall"
	line "grass is thick"
	cont "today."

	para "Watch for SENTRET."
	line "They're fast."
	done

MeadowKeeperBText:
	text "Keeper: This gate"
	line "is shut for now."

	para "The next AREA"
	line "opens when the"
	cont "ZONE grows."
	done

MeadowKeeperCText:
	text "Keeper: Our pond"
	line "is stocked with"
	cont "MAGIKARP."

	para "Free to fish."
	line "Take as many as"
	cont "you like."
	done

MeadowGateShutText:
	text "The gate is shut."
	line "A sign reads:"
	cont "'AREA CLOSED.'"
	done
