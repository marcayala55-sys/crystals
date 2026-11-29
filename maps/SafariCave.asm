SafariCave_MapScriptHeader:
	def_scene_scripts
	scene_script SafariCaveWardenWalkScene
	scene_const SCENE_SAFARICAVE_WARDEN_WALK
	scene_script SafariCaveNoopScene
	scene_const SCENE_SAFARICAVE_NOOP

	def_callbacks
	callback MAPCALLBACK_OBJECTS, SafariCaveCallback

	def_warp_events
	warp_event 21, 15, CIANWOOD_CITY, 8
	warp_event  2,  9, CLIFF_EDGE_GATE, 1
	warp_event 11,  0, JOHTO_SAFARI_MEADOW, 1
	warp_event 12,  0, JOHTO_SAFARI_MEADOW, 1

	def_coord_events

	def_bg_events

	def_object_events
	; TODO: art bot — SPRITE_GENTLEMAN stands in for the Warden.
	object_event 21, 13, SPRITE_GENTLEMAN, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, PAL_NPC_BROWN, OBJECTTYPE_SCRIPT, 0, SafariCaveWarden, EVENT_SAFARI_CAVE_WARDEN
	object_event  5,  9, SPRITE_SAFARI_OFFICER, SPRITEMOVEDATA_STANDING_RIGHT, 0, 0, -1, PAL_NPC_GREEN, OBJECTTYPE_SCRIPT, 0, SafariCaveKeeperScript, -1

	object_const_def
	const SAFARICAVE_WARDEN

SafariCaveCallback:
	checkscene
	iftruefwd .Hide
	appear SAFARICAVE_WARDEN
	endcallback
.Hide:
	disappear SAFARICAVE_WARDEN
	endcallback

SafariCaveNoopScene:
	end

SafariCaveWardenWalkScene:
	turnobject PLAYER, UP
	showtext SafariCaveWardenText1
	showtext SafariCaveWardenText2
	follow SAFARICAVE_WARDEN, PLAYER
	applymovement SAFARICAVE_WARDEN, SafariCaveToMeadowMovement
	stopfollow
	setscene SCENE_SAFARICAVE_NOOP
	disappear SAFARICAVE_WARDEN
	warp JOHTO_SAFARI_MEADOW, 11, 22
	end

SafariCaveToMeadowMovement:
rept 10
	step_left
endr
rept 12
	step_up
endr
	step_end

SafariCaveWarden:
	jumptextfaceplayer SafariCaveWardenText2

SafariCaveKeeperScript:
	jumptextfaceplayer SafariCaveKeeperHintText

SafariCaveWardenText1:
	text "Hooah! Watch your"
	line "step in here."

	para "This cave is the"
	line "only road to the"
	cont "ZONE. Stay close"
	cont "to me, <PLAYER>."
	done

SafariCaveWardenText2:
	text "Cold air, no"
	line "wild #mon."

	para "That's how a ZONE"
	line "keeps its first-"
	cont "timers safe."

	para "Light ahead. We're"
	line "almost there!"
	done

SafariCaveKeeperHintText:
	text "Keeper: Route 47"
	line "is through the"
	cont "gate to the west."

	para "Chuck's old rule"
	line "still guards it."
	done
