CianwoodPokeCenter1F_MapScriptHeader:
	def_scene_scripts
	scene_script CianwoodPCNoopScene, SCENE_CIANWOODPOKECENTER1F_NOOP
	scene_script CianwoodPCJasmineScene, SCENE_CIANWOODPOKECENTER1F_JASMINE_ASKS

	def_callbacks

	def_warp_events
	warp_event  5,  7, CIANWOOD_CITY, 3
	warp_event  6,  7, CIANWOOD_CITY, 3
	warp_event  0,  7, POKECENTER_2F, 1

	def_coord_events

	def_bg_events
	bg_event 10,  1, BGEVENT_READ, PokemonJournalChuckScript

	def_object_events
	pc_nurse_event  5, 1
	object_event  6,  3, SPRITE_GYM_GUY, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, PAL_NPC_RED, OBJECTTYPE_SCRIPT, 0, CianwoodGymGuyScript, -1
	object_event  1,  5, SPRITE_PICNICKER, SPRITEMOVEDATA_WALK_UP_DOWN, 1, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, CianwoodPokeCenter1FLassText, -1
	object_event  9,  7, SPRITE_JUGGLER, SPRITEMOVEDATA_WALK_LEFT_RIGHT, 0, 1, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, CianwoodPokeCenter1FSuperNerdText, -1
	object_event 11,  5, SPRITE_RICH_BOY, SPRITEMOVEDATA_STANDING_LEFT, 0, 0, -1, PAL_NPC_BLUE, OBJECTTYPE_COMMAND, jumptextfaceplayer, CianwoodPokeCenter1FRichBoyText, -1
	mart_clerk_event  9,  3, MARTTYPE_STANDARD, MART_CIANWOOD
	object_event  4,  3, SPRITE_JASMINE, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_SCRIPT, 0, CianwoodJasmineScript, EVENT_CIANWOOD_JASMINE_PRESENT
	; TODO: art bot — SPRITE_MAYLENE stands in for Korrina.
	object_event  5,  3, SPRITE_MAYLENE, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, PAL_NPC_RED, OBJECTTYPE_SCRIPT, 0, CianwoodPCKorrina, EVENT_CIANWOOD_KORRINA

	object_const_def
	const CIANWOODPC_NURSE
	const CIANWOODPC_GYMGUY
	const CIANWOODPC_LASS
	const CIANWOODPC_JUGGLER
	const CIANWOODPC_RICHBOY
	const CIANWOODPC_CLERK
	const CIANWOODPC_JASMINE
	const CIANWOODPC_KORRINA

CianwoodPCNoopScene:
	end

CianwoodPCJasmineScene:
	applymovement PLAYER, CianwoodPCPlayerWalk
	showtext CianwoodPCText1
	showtext CianwoodPCText2
	showtext CianwoodPCText3
	showtext CianwoodPCText4
	disappear CIANWOODPC_KORRINA
	clearevent EVENT_CIANWOOD_AFTER_CHUCK
	showtext CianwoodPCText5
	yesorno
	iftruefwd CianwoodJasmineDepart
	showtext CianwoodJasmineNoText
	setscene SCENE_CIANWOODPOKECENTER1F_NOOP
	end
CianwoodJasmineDepart:
	checkkeyitem BICYCLE
	iffalsefwd .NeedBike
	showtext CianwoodJasmineYesText
	setevent EVENT_CIANWOOD_SKIFF_OPEN
	setevent EVENT_CIANWOOD_JASMINE_PRESENT
	setscene SCENE_CIANWOODPOKECENTER1F_NOOP
	sjump CianwoodSkiffCrossingScript
.NeedBike:
	showtext CianwoodJasmineBikeText
	setscene SCENE_CIANWOODPOKECENTER1F_NOOP
	end

CianwoodPCPlayerWalk:
	step_up
	step_up
	step_end

CianwoodPCKorrina:
	jumptextfaceplayer CianwoodPCText4

CianwoodJasmineScript:
	faceplayer
	opentext
	writetext CianwoodJasmineAskAgainText
	yesorno
	iftrue CianwoodJasmineDepart
	jumpopenedtext CianwoodJasmineNoText

CianwoodPCText1:
	text "Jasmine: ...He's"
	line "gone. Quietly."

	para "Thank you for"
	line "being there,"
	cont "<PLAYER>."
	done

CianwoodPCText2:
	text "Jasmine: LANCE has"
	line "to be told. He's"
	cont "the CHAMPION, but"
	cont "he was Chuck's"
	cont "oldest friend."

	para "I'll send word by"
	line "sea. He hates"
	cont "phones. He hates"
	cont "being late more."
	done

CianwoodPCText3:
	text "Korrina: And the"
	line "GYM stays open."

	para "I'll cover it"
	line "until he's here."

	para "Chuck would have"
	line "wanted noise,"
	cont "not a closed door."
	done

CianwoodPCText4:
	text "Korrina: Challenge"
	line "me when you've got"
	cont "a few BADGES."

	para "Until then, I'll"
	line "keep the mat"
	cont "warm."
	done

CianwoodPCText5:
	text "Jasmine: The skiff"
	line "to OLIVINE leaves"
	cont "when you're ready."

	para "OLIVINE is my"
	line "home. I'll show"
	cont "you the way."

	para "Are you ready to"
	line "go to OLIVINE?"
	done

CianwoodJasmineNoText:
	text "Jasmine: Take your"
	line "time. Say goodbye"
	cont "to CIANWOOD."

	para "I'll be here."
	done

CianwoodJasmineBikeText:
	text "Jasmine: Wait."
	line "You haven't got"
	cont "your ride yet."

	para "OLIVINE is far"
	line "by land. Ask your"
	cont "MOM about the"
	cont "old delivery BIKE."
	done

CianwoodJasmineYesText:
	text "Jasmine: Good."
	line "Let's go."
	done

CianwoodJasmineAskAgainText:
	text "Jasmine: Ready to"
	line "go to OLIVINE?"
	done

PokemonJournalChuckScript:
	setflag ENGINE_READ_CHUCK_JOURNAL
	jumpthistext

	text "#mon JOURNAL:"
	line "CHUCK, the old"
	cont "bear of CIANWOOD,"
	cont "taught his pupils"
	cont "to roar at waves."

	para "His GYM never"
	line "closed on a storm."
	done

CianwoodGymGuyScript:
	checkevent EVENT_GOT_HM04_STRENGTH
	iffalsefwd .no_strength
	checkevent EVENT_BEAT_CHUCK
	iftrue_jumptextfaceplayer .WinText
	jumptextfaceplayer .Text

.no_strength
	faceplayer
	opentext
	writetext .Text
	waitbutton
	writetext .StrengthText1
	promptbutton
	verbosegivetmhm HM_STRENGTH
	setevent EVENT_GOT_HM04_STRENGTH
	writetext .StrengthText2
	waitendtext

.Text:
	text "Gym Guy: CHUCK's"
	line "GYM is open!"

	para "KORRINA says her"
	line "door's never shut."

	para "Fighting #mon"
	line "hate FLYING and"
	cont "PSYCHIC. Pack a"
	cont "counter!"

	para "Wipe out his #-"
	line "mon before they"

	para "can use their"
	line "physical strength."

	para "And those boulders"
	line "in the middle of"
	cont "the Gym?"

	para "If you don't move"
	line "them correctly,"

	para "you won't reach"
	line "the Gym Leader."

	para "If you get stuck,"
	line "go outside."
	done

.StrengthText1:
	text "You can't move the"
	line "boulders aside?"

	para "Here, use this"
	line "and teach your"
	cont "#mon Strength!"
	done

.StrengthText2:
	text "Good luck!"
	done

.WinText:
	text "<PLAYER>! You won!"
	line "I could tell by"
	cont "looking at you!"
	done

CianwoodPokeCenter1FLassText:
	text "Picnicker: I came"
	line "to see CHUCK."

	para "Now I'm just"
	line "sitting here,"
	cont "listening to the"
	cont "waves."
	done

CianwoodPokeCenter1FSuperNerdText:
	text "Juggler: The ZONE"
	line "keeps the first-"
	cont "timers safe."

	para "Nobody gets hurt"
	line "there. Chuck made"
	cont "sure."
	done

CianwoodPokeCenter1FRichBoyText:
	text "Rich Boy: I came"
	line "to CIANWOOD for"
	cont "the quiet."

	para "It's quieter than"
	line "I'd like today."
	done
