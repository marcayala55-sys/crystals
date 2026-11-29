CianwoodCliffs_MapScriptHeader:
	def_scene_scripts

	def_callbacks

	def_warp_events
	warp_event 14, 23, CIANWOOD_CITY, 10

	def_coord_events

	def_bg_events
	bg_event 13, 22, BGEVENT_JUMPTEXT, CianwoodCliffStairSignText
	bg_event 28,  3, BGEVENT_ITEM + STARDUST, EVENT_CIANWOOD_CLIFFS_HIDDEN_STARDUST

	def_object_events
	object_event  7, 14, SPRITE_YOUNGSTER, SPRITEMOVEDATA_STANDING_RIGHT, 0, 0, -1, 0, OBJECTTYPE_GENERICTRAINER, 3, GenericTrainerYoungsterKai, -1
	object_event 20, 12, SPRITE_CUTE_GIRL, SPRITEMOVEDATA_STANDING_LEFT, 0, 0, -1, PAL_NPC_RED, OBJECTTYPE_GENERICTRAINER, 3, GenericTrainerLassMia, -1
	object_event  9,  6, SPRITE_BLACK_BELT, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_GENERICTRAINER, 4, GenericTrainerBlackbeltTRen, -1
	object_event 25,  4, SPRITE_FISHER, SPRITEMOVEDATA_STANDING_LEFT, 0, 0, -1, 0, OBJECTTYPE_GENERICTRAINER, 3, GenericTrainerFisherOtis, -1
	itemball_event  3,  7, POTION, 1, EVENT_CIANWOOD_CLIFFS_POTION
	itemball_event  4,  2, POKE_BALL, 3, EVENT_CIANWOOD_CLIFFS_POKE_BALLS

GenericTrainerYoungsterKai:
	generictrainer YOUNGSTER, CLIFFS_KAI, EVENT_BEAT_YOUNGSTER_KAI, GenericTrainerYoungsterKaiSeenText, GenericTrainerYoungsterKaiBeatenText

	text "Machop here are"
	line "tougher than they"
	cont "look."
	done

GenericTrainerLassMia:
	generictrainer LASS, MIA, EVENT_BEAT_LASS_MIA, GenericTrainerLassMiaSeenText, GenericTrainerLassMiaBeatenText

	text "I'll practice here"
	line "every day."
	done

GenericTrainerBlackbeltTRen:
	generictrainer BLACKBELT_T, REN, EVENT_BEAT_BLACKBELT_T_REN, GenericTrainerBlackbeltTRenSeenText, GenericTrainerBlackbeltTRenBeatenText

	text "I train here when"
	line "the GYM is too"
	cont "quiet."
	done

GenericTrainerFisherOtis:
	generictrainer FISHER, CLIFFS_OTIS, EVENT_BEAT_FISHER_OTIS, GenericTrainerFisherOtisSeenText, GenericTrainerFisherOtisBeatenText

	text "KRABBY like the"
	line "tide pool. So do"
	cont "I."
	done

GenericTrainerYoungsterKaiSeenText:
	text "I'm Kai. I'm"
	line "training here!"
	done

GenericTrainerYoungsterKaiBeatenText:
	text "Ow! Okay, okay!"
	done

GenericTrainerLassMiaSeenText:
	text "My AZURILL is"
	line "stronger than it"
	cont "looks!"
	done

GenericTrainerLassMiaBeatenText:
	text "Oh no..."
	done

GenericTrainerBlackbeltTRenSeenText:
	text "OSU! Chuck taught"
	line "me everything!"
	done

GenericTrainerBlackbeltTRenBeatenText:
	text "OSU... again!"
	done

GenericTrainerFisherOtisSeenText:
	text "The tide's in."
	line "So am I!"
	done

GenericTrainerFisherOtisBeatenText:
	text "Washed out."
	done

CianwoodCliffStairSignText:
	text "CIANWOOD CLIFFS"
	line "Mind the ledges."
	done
