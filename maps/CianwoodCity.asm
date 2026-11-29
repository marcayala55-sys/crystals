CianwoodCity_MapScriptHeader:
	def_scene_scripts
	scene_script CianwoodCityNoopScene, SCENE_CIANWOODCITY_NOOP
	scene_script CianwoodCityNoopScene, SCENE_CIANWOODCITY_SUICUNE_AND_EUSINE
	scene_script CianwoodCityKorrinaRunsScene, SCENE_CIANWOODCITY_KORRINA_RUNS

	def_callbacks
	callback MAPCALLBACK_NEWMAP, CianwoodCityFlyPointAndSuicune

	def_warp_events
	warp_event 17, 41, MANIAS_HOUSE, 1
	warp_event  8, 43, CIANWOOD_GYM, 1
	warp_event 23, 43, CIANWOOD_POKECENTER_1F, 1
	warp_event 15, 47, CIANWOOD_PLAYERS_HOUSE_1F, 1
	warp_event  9, 31, CIANWOOD_CITY_PHOTO_STUDIO, 1
	warp_event 15, 37, CIANWOOD_LUGIA_SPEECH_HOUSE, 1
	warp_event  5, 17, MOVE_MANIACS_HOUSE, 1
	warp_event  4, 25, SAFARI_CAVE, 1
	warp_event 19, 33, CIANWOOD_CHUCKS_HOUSE, 1
	warp_event 11, 14, CIANWOOD_CLIFFS, 1

	def_coord_events
	coord_event 11, 16, SCENE_CIANWOODCITY_SUICUNE_AND_EUSINE, CianwoodCitySuicuneAndEusine
	coord_event 15, 48, SCENE_ALWAYS, CianwoodCityWardenEscort
	coord_event 11, 15, SCENE_ALWAYS, CianwoodCityNoMonExit
	; East edge onto Route 41. Stepping here is the last tile before the
	; map connection; without a partner, step back west.
for y, 1, 46
	coord_event 29, y, SCENE_ALWAYS, CianwoodCityNoMonExit
endr

	def_bg_events
	bg_event 20, 34, BGEVENT_JUMPTEXT, CianwoodCitySignText
	bg_event  9, 43, BGEVENT_JUMPTEXT, CianwoodGymSignText
	bg_event 18, 47, BGEVENT_JUMPTEXT, CianwoodPlayersHouseSignText
	bg_event 18, 33, BGEVENT_JUMPTEXT, CianwoodChucksHouseSignText
	bg_event 15, 14, BGEVENT_JUMPTEXT, CianwoodCliffStairSignText
	bg_event 12, 31, BGEVENT_JUMPTEXT, CianwoodPhotoStudioSignText
	bg_event  6, 26, BGEVENT_JUMPTEXT, CianwoodCliffEdgeGateSignText
	bg_event  7, 21, BGEVENT_JUMPTEXT, CianwoodMoveManiacSignText
	bg_event 11, 37, BGEVENT_JUMPTEXT, CianwoodAdvancedTipsSignText
	bg_event  4, 19, BGEVENT_ITEM + REVIVE, EVENT_CIANWOOD_CITY_HIDDEN_REVIVE
	bg_event  5, 29, BGEVENT_ITEM + MAX_ETHER, EVENT_CIANWOOD_CITY_HIDDEN_MAX_ETHER

	def_object_events
	object_event 11, 21, SPRITE_EUSINE, SPRITEMOVEDATA_STANDING_UP, 0, 0, -1, 0, OBJECTTYPE_SCRIPT, 0, ObjectEvent, EVENT_CIANWOOD_CITY_EUSINE
	pokemon_event 10, 14, SUICUNE, SPRITEMOVEDATA_POKEMON, -1, PAL_MON_AZURE, ClearText, EVENT_SAW_SUICUNE_AT_CIANWOOD_CITY
	object_event 21, 37, SPRITE_CAMPER, SPRITEMOVEDATA_SPINRANDOM_SLOW, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, CianwoodCityYoungsterText, -1
	object_event 16, 33, SPRITE_POKEFAN_M, SPRITEMOVEDATA_WALK_LEFT_RIGHT, 0, 1, -1, PAL_NPC_BROWN, OBJECTTYPE_COMMAND, jumptextfaceplayer, CianwoodCityPokefanMText, -1
	object_event 14, 42, SPRITE_CUTE_GIRL, SPRITEMOVEDATA_WALK_UP_DOWN, 2, 0, -1, PAL_NPC_RED, OBJECTTYPE_COMMAND, jumptextfaceplayer, CianwoodCityLassText, -1
	smashrock_event  8, 16
	smashrock_event  9, 17
	smashrock_event  6, 24
	smashrock_event  5, 29
	smashrock_event 10, 27
	smashrock_event  4, 19
	object_event 10, 46, SPRITE_GRANNY, SPRITEMOVEDATA_WALK_LEFT_RIGHT, 0, 1, -1, PAL_NPC_BROWN, OBJECTTYPE_SCRIPT, 0, CianwoodCityGrannyScript, -1
	object_event  4, 26, SPRITE_TWIN, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, PAL_NPC_RED, OBJECTTYPE_COMMAND, jumptextfaceplayer, CianwoodCityChildText, -1
	object_event  9, 25, SPRITE_SAILOR, SPRITEMOVEDATA_STANDING_LEFT, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, CianwoodCitySailorText, -1
	object_event 22, 32, SPRITE_FISHER, SPRITEMOVEDATA_STANDING_UP, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, CianwoodCityFisherText, -1
	; TODO: art bot — SPRITE_GENTLEMAN is a 16x16 placeholder for the Warden.
	object_event 12, 49, SPRITE_GENTLEMAN, SPRITEMOVEDATA_STANDING_RIGHT, 0, 0, -1, PAL_NPC_BROWN, OBJECTTYPE_SCRIPT, 0, CianwoodCityWarden, EVENT_CIANWOOD_CITY_WARDEN
	; TODO: art bot — SPRITE_MAYLENE stands in for Korrina.
	object_event 22, 47, SPRITE_MAYLENE, SPRITEMOVEDATA_STANDING_LEFT, 0, 0, -1, PAL_NPC_RED, OBJECTTYPE_SCRIPT, 0, CianwoodCityKorrina, EVENT_CIANWOOD_KORRINA
	object_event 21, 47, SPRITE_SAILOR, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_SCRIPT, 0, CianwoodSkiffCaptainScript, -1
	object_event 12, 49, SPRITE_FLOATING_BALL, SPRITEMOVEDATA_STILL, 0, 0, -1, PAL_NPC_ENV_GREEN, OBJECTTYPE_SCRIPT, 0, CianwoodBicycleScript, EVENT_CIANWOOD_BICYCLE_BALL

	object_const_def
	const CIANWOODCITY_EUSINE
	const CIANWOODCITY_SUICUNE
	const_skip 13
	const CIANWOODCITY_WARDEN
	const CIANWOODCITY_KORRINA

CianwoodCityNoopScene:
	end

CianwoodCityKorrinaRunsScene:
	moveobject CIANWOODCITY_WARDEN, 16, 48
	appear CIANWOODCITY_WARDEN
	turnobject PLAYER, RIGHT
	showemote EMOTE_SHOCK, PLAYER, 15
	appear CIANWOODCITY_KORRINA
	applymovement CIANWOODCITY_KORRINA, CianwoodKorrinaRunMovement
	showtext KorrinaRunText1
	showtext WardenKorrinaReplyText
	showtext KorrinaRunText2
	follow CIANWOODCITY_KORRINA, PLAYER
	applymovement CIANWOODCITY_KORRINA, CianwoodKorrinaToHouseMovement
	stopfollow
	disappear CIANWOODCITY_KORRINA
	disappear CIANWOODCITY_WARDEN
	setscene SCENE_CIANWOODCITY_NOOP
	setmapscene CIANWOOD_CHUCKS_HOUSE, SCENE_CIANWOODCHUCKSHOUSE_PASSING
	warpfacing UP, CIANWOOD_CHUCKS_HOUSE, 4, 6
	end

CianwoodKorrinaRunMovement:
rept 6
	fast_step_left
endr
	step_end

CianwoodKorrinaToHouseMovement:
	step_right
	step_right
	step_right
rept 13
	step_up
endr
	step_end

CianwoodCityFlyPointAndSuicune:
	setflag ENGINE_FLYPOINT_CIANWOOD
	setevent EVENT_EUSINE_IN_BURNED_TOWER
	checkevent EVENT_BEAT_EUSINE
	iffalsefwd .Done
	disappear CIANWOODCITY_EUSINE
.Done:
	endcallback

CianwoodCitySuicuneAndEusine:
	turnobject PLAYER, UP
	showemote EMOTE_SHOCK, PLAYER, 15
	pause 15
	playsound SFX_WARP_FROM
	applymovement CIANWOODCITY_SUICUNE, CianwoodCitySuicuneApproachMovement
	turnobject PLAYER, DOWN
	pause 15
	playsound SFX_WARP_FROM
	applymovement CIANWOODCITY_SUICUNE, CianwoodCitySuicuneDepartMovement
	disappear CIANWOODCITY_SUICUNE
	pause 10
	setscene SCENE_CIANWOODCITY_NOOP
	clearevent EVENT_SAW_SUICUNE_ON_ROUTE_42
	checkevent EVENT_GOT_HM05_WHIRLPOOL
	iftruefwd .NoLyra
	setmapscene ROUTE_42, SCENE_ROUTE42_LYRA
	sjumpfwd .Continue
.NoLyra
	setmapscene ROUTE_42, SCENE_ROUTE42_SUICUNE
.Continue
	checkevent EVENT_BEAT_EUSINE
	iftrue DoNothingScript
	setevent EVENT_BEAT_EUSINE
	playmusic MUSIC_MYSTICALMAN_ENCOUNTER
	appear CIANWOODCITY_EUSINE
	applymovement CIANWOODCITY_EUSINE, CianwoodCityEusineApproachMovement
	showtext EusineSuicuneText
	winlosstext EusineBeatenText, EusineLossText
	setlasttalked CIANWOODCITY_EUSINE
	loadtrainer MYSTICALMAN, EUSINE
	startbattle
	dontrestartmapmusic
	reloadmapafterbattle
	special DeleteSavedMusic
	playmusic MUSIC_MYSTICALMAN_ENCOUNTER
	showtext EusineAfterText
	applymovement CIANWOODCITY_EUSINE, CianwoodCityEusineDepartMovement
	disappear CIANWOODCITY_EUSINE
	pause 20
	special Special_FadeOutMusic
	playmapmusic
	pause 10
	end

CianwoodCityChucksWife:
	checkevent EVENT_GOT_SECRETPOTION_FROM_PHARMACY
	iftruefwd .CheckGym
	checkevent EVENT_JASMINE_EXPLAINED_AMPHYS_SICKNESS
	iffalsefwd .CheckGym
	faceplayer
	opentext
	writetext ChucksWifeGiveSecretpotionText
	promptbutton
	verbosegivekeyitem SECRETPOTION
	setevent EVENT_GOT_SECRETPOTION_FROM_PHARMACY
	writetext ChucksWifeDescribeSecretpotionText
	waitbutton
	closetext
	end

.CheckGym:
	checkevent EVENT_BEAT_CHUCK
	iftrue_jumptextfaceplayer ChucksWifeChubbyText
	jumptextfaceplayer CianwoodCityChucksWifeSeaText

CianwoodCityWardenEscort:
	checkevent EVENT_WARDEN_ESCORT_DONE
	iftrue DoNothingScript
	turnobject PLAYER, LEFT
	appear CIANWOODCITY_WARDEN
	applymovement CIANWOODCITY_WARDEN, CianwoodWardenApproachMovement
	turnobject CIANWOODCITY_WARDEN, RIGHT
	showtext CianwoodWardenEscortText1
	showtext CianwoodWardenEscortText2
	showtext CianwoodWardenEscortText3
	showtext CianwoodWardenEscortText4
	showtext CianwoodWardenEscortText5
	showtext CianwoodWardenEscortText6
	showtext CianwoodWardenEscortText7
	showtext CianwoodWardenEscortText8
	follow CIANWOODCITY_WARDEN, PLAYER
	applymovement CIANWOODCITY_WARDEN, CianwoodWardenToGateMovement
	stopfollow
	showtext CianwoodWardenArriveText
	setevent EVENT_WARDEN_ESCORT_DONE
	disappear CIANWOODCITY_WARDEN
	warpfacing UP, SAFARI_CAVE, 21, 14
	end

CianwoodWardenApproachMovement:
	step_up
	step_right
	step_right
	step_end

CianwoodWardenToGateMovement:
	step_left
rept 20
	step_up
endr
rept 4
	step_left
endr
	step_up
rept 5
	step_left
endr
	step_end

CianwoodCityNoMonExit:
	checkevent EVENT_GOT_SAFARI_STARTER
	iftrue DoNothingScript
	showtext CianwoodCityNoMonText
	applymovement PLAYER, CianwoodCityStepWest
	end

CianwoodCityStepWest:
	step_left
	step_end

CianwoodCityWarden:
	jumptextfaceplayer CianwoodWardenWaitingText

CianwoodWardenEscortText1:
	text "Ah, <PLAYER>!"
	line "There you are."
	done

CianwoodWardenEscortText2:
	text "Welcome to"
	line "CIANWOOD CITY!"
	done

CianwoodWardenEscortText3:
	text "Sea air, cliffs,"
	line "and strong folks."
	done

CianwoodWardenEscortText4:
	text "We met before,"
	line "but properly now:"
	done

CianwoodWardenEscortText5:
	text "I'm the WARDEN of"
	line "the JOHTO SAFARI"
	cont "ZONE."
	done

CianwoodWardenEscortText6:
	text "Every new trainer"
	line "here starts with"
	done

CianwoodWardenEscortText7:
	text "me. Today you get"
	line "your first"
	cont "#mon!"
	done

CianwoodWardenEscortText8:
	text "The ZONE is past"
	line "the cave up the"
	cont "coast. Follow me!"
	done

CianwoodWardenArriveText:
	text "Here we are!"
	line "Stay close inside."
	cont "Hooah!"
	done

CianwoodWardenWaitingText:
	text "The SAFARI ZONE"
	line "is just north of"
	cont "here. Follow me!"
	done

CianwoodCityNoMonText:
	text "You don't have a"
	line "#mon yet!"
	done

ChucksWifeGiveSecretpotionText:
	text "Your #mon look"
	line "just fine."

	para "The Lighthouse"
	line "#mon is sick?"

	para "This ought to"
	line "help. Take it."
	done

ChucksWifeDescribeSecretpotionText:
	text "That SecretPotion"
	line "is quite strong."

	para "I only share it"
	line "in an emergency."
	done

CianwoodCityChucksWifeSeaText:
	text "You crossed the"
	line "sea to get here?"

	para "That must have"
	line "been hard."

	para "It would be much"
	line "easier if your"

	para "#mon knew how"
	line "to Fly…"
	done

CianwoodCitySuicuneApproachMovement:
	fix_facing
	fast_jump_step_down
	fast_jump_step_down
	fast_jump_step_right
	step_end

CianwoodCitySuicuneDepartMovement:
	fix_facing
	fast_jump_step_right
	fast_jump_step_down
	fast_jump_step_right
	fast_jump_step_right
	step_end

CianwoodCityEusineApproachMovement:
	step_up
	step_up
	step_up
	step_up
	step_end

CianwoodCityEusineDepartMovement:
	step_down
	step_down
	step_down
	step_down
	step_end


ChucksWifeChubbyText:
	text "That's Cianwood's"
	line "Gym Badge!"

	para "My husband lost to"
	line "you, so he needs"
	cont "to train harder."

	para "That's good, since"
	line "he was getting a"
	cont "little chubby."

	para "The waterfalls on"
	line "Route 47 north of"

	para "here are a good"
	line "training spot."
	done

CianwoodCityKorrina:
	jumptextfaceplayer KorrinaRunText2

KorrinaRunText1:
	text "Korrina: Warden!"
	line "Thank goodness!"

	para "Chuck is asking"
	line "for everyone."

	para "The medicine isn't"
	line "working anymore."
	done

WardenKorrinaReplyText:
	text "Warden: Go,"
	line "<PLAYER>."

	para "I'll wait here."
	line "Hat off, as it"
	cont "should be."
	done

KorrinaRunText2:
	text "Korrina: <PLAYER>,"
	line "he asked for you"
	cont "by name."

	para "He said the ZONE"
	line "sent someone new."
	cont "Please, come!"
	done

CianwoodCityGrannyScript:
	faceplayer
	checkevent EVENT_CIANWOOD_GRANNY_BERRIES
	iftrue_jumptext CianwoodGrannyAfterText
	opentext
	writetext CianwoodGrannyGiveText
	promptbutton
	verbosegiveitems ORAN_BERRY, 3, iffalsefwd .Full
	setevent EVENT_CIANWOOD_GRANNY_BERRIES
	waitendtext
.Full:
	endtext

CianwoodGrannyGiveText:
	text "Granny: Oh, dear."
	line "You look like you"
	cont "need a snack."

	para "Here, take these."
	line "They're from the"
	cont "CLIFFS."
	done

CianwoodGrannyAfterText:
	text "Granny: Chuck ate"
	line "my berry pie every"
	cont "week. Never said"
	cont "thank you."

	para "Always asked for"
	line "seconds."
	done

CianwoodBicycleScript:
	opentext
	writetext CianwoodBicycleFoundText
	yesorno
	iffalsefwd .No
	verbosegivekeyitem BICYCLE
	setevent EVENT_GOT_BICYCLE
	setevent EVENT_CIANWOOD_BICYCLE_BALL
	writetext CianwoodBicycleGotText
	waitbutton
	closetext
	end
.No:
	endtext

CianwoodBicycleFoundText:
	text "An old delivery"
	line "BICYCLE leans on"
	cont "the fence."

	para "A tag reads:"
	line "'For whoever needs"
	cont "it next.'"
	done

CianwoodBicycleGotText:
	text "<PLAYER> found"
	line "a BICYCLE!"

	para "The BICYCLE can be"
	line "registered to a"
	cont "button."
	done

CianwoodSkiffCaptainScript:
	faceplayer
	checkevent EVENT_CIANWOOD_SKIFF_OPEN
	iffalse_jumptext CianwoodSkiffClosedText
	opentext
	writetext CianwoodSkiffCaptainText
	yesorno
	iffalsefwd .No
	closetext
	sjumpfwd CianwoodSkiffCrossingScript
.No:
	jumpopenedtext CianwoodSkiffNoText

CianwoodSkiffCrossingScript:
	special Special_FadeOutMusic
	special Special_FadeBlackQuickly
	opentext
	writetext SkiffCrossingText
	waitbutton
	closetext
	playmusic MUSIC_NONE
	pause 60
	warp OLIVINE_CITY, 19, 27
	opentext
	writetext SkiffArrivalText
	waitbutton
	closetext
	special Special_FadeInQuickly
	special RestartMapMusic
	end

CianwoodSkiffCaptainText:
	text "Captain: The skiff"
	line "to OLIVINE."

	para "Free for JASMINE's"
	line "friends. Want a"
	cont "ride?"
	done

CianwoodSkiffClosedText:
	text "Captain: Not yet."
	line "Ask JASMINE at the"
	cont "#mon CENTER."
	done

CianwoodSkiffNoText:
	text "Captain: Suit"
	line "yourself."
	done

SkiffCrossingText:
	text "The skiff slips"
	line "from the pier."

	para "Gulls. Salt. A"
	line "long way home for"
	cont "JASMINE."

	para "An hour passes"
	line "like a minute."
	done

SkiffArrivalText:
	text "Jasmine: OLIVINE."

	para "The LIGHTHOUSE is"
	line "just up the road."

	para "Go on. I'll catch"
	line "up. I have a"
	cont "message to send."
	done

CianwoodCityYoungsterText:
	text "I'm gonna be a"
	line "BLACK BELT like"
	cont "Chuck!"

	para "He shouted at the"
	line "sea every morning."
	cont "The sea never"
	cont "shouted back."
	done

CianwoodCityPokefanMText:
	text "Fifteen years ago"
	line "a kid and EUSINE"
	cont "chased SUICUNE all"
	cont "over this town."

	para "Chuck watched from"
	line "his GYM and said"
	cont "'Let them run.'"

	para "I miss that man."
	done

CianwoodCityLassText:
	text "KORRINA came here"
	line "all the way from"
	cont "KALOS."

	para "She skates around"
	line "town with CHUCK'S"
	cont "old whistle. Cool!"
	done

CianwoodCityChildText:
	text "The cave leads to"
	line "the SAFARI ZONE!"

	para "I'm not allowed in"
	line "till I'm ten."

	para "Two more years!"
	done

CianwoodCitySailorText:
	text "The skiff runs to"
	line "OLIVINE twice a"
	cont "day. The CAPTAIN"
	cont "knows the tides."

	para "My ship? Oh, she's"
	line "in the harbour,"
	cont "waiting on a wind."
	done

CianwoodCityFisherText:
	text "Folks say a huge"
	line "#mon sleeps off"
	cont "the cliffs."

	para "I say it's a big"
	line "MAGIKARP."

	para "Either way, I'm"
	line "keeping my line"
	cont "wet."
	done

EusineSuicuneText:
	text "Eusine: Yo,"
	line "<PLAYER>."

	para "Wasn't that"
	line "Suicune just now?"

	para "I only caught a"
	line "quick glimpse, but"

	para "I thought I saw"
	line "Suicune running on"
	cont "the waves."

	para "Suicune is beau-"
	line "tiful and grand."

	para "And it races"
	line "through towns and"

	para "roads at simply"
	line "awesome speeds."

	para "It's wonderful…"

	para "I want to see"
	line "Suicune up close…"

	para "I've decided."

	para "I'll battle you as"
	line "a trainer to earn"
	cont "Suicune's respect!"

	para "Come on, <PLAYER>."
	line "Let's battle now!"
	done

EusineBeatenText:
	text "I hate to admit"
	line "it, but you win."
	done

EusineLossText:
	text "Yes!"

	para "Surely Suicune"
	line "will recognize"
	cont "my greatness now!"
	done

EusineAfterText:
	text "You're amazing,"
	line "<PLAYER>!"

	para "No wonder #mon"
	line "gravitate to you."

	para "I get it now."

	para "I'm going to keep"
	line "searching for"
	cont "Suicune."

	para "I'm sure we'll see"
	line "each other again."

	para "See you around!"
	done

CianwoodCitySignText:
	text "CIANWOOD CITY"
	line "A Port Surrounded"
	cont "by Cliffs and the"
	cont "Sea"
	done

CianwoodGymSignText:
	text "CIANWOOD CITY"
	line "#mon GYM"
	cont "LEADER: CHUCK"
	cont "'The Fighting"
	cont "Lighthouse'"

	para "Acting LEADER:"
	line "KORRINA"
	done

CianwoodPlayersHouseSignText:
	text "<PLAYER>'s HOUSE"
	done

CianwoodChucksHouseSignText:
	text "CHUCK's HOUSE"
	done

CianwoodPhotoStudioSignText:
	text "PHOTO STUDIO"
	line "Pictures of the"
	cont "Sea and You"
	done

CianwoodCliffEdgeGateSignText:
	text "SAFARI CAVE"
	line "Johto SAFARI ZONE"
	cont "and ROUTE 47"
	done

CianwoodMoveManiacSignText:
	text "MOVE MANIAC"
	line "Old Moves Taught"
	cont "Here"
	done

CianwoodAdvancedTipsSignText:
	text "Advanced Tips!"

	para "You can use a"
	line "# Ball on a"

	para "#mon you've"
	line "caught to change"
	cont "its Ball!"

	para "But you won't get"
	line "back the original"
	cont "# Ball!"
	done
