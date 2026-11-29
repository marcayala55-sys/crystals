CianwoodPlayersHouse2F_MapScriptHeader:
	def_scene_scripts

	def_callbacks
	callback MAPCALLBACK_NEWMAP, CianwoodPlayersHouse2FInitializeRoom
	callback MAPCALLBACK_TILES, CianwoodPlayersHouse2FSetSpawn

	def_warp_events
	warp_event  7,  0, CIANWOOD_PLAYERS_HOUSE_1F, 3

	def_coord_events

	def_bg_events
	bg_event  2,  1, BGEVENT_UP, CianwoodPlayersHousePC
	bg_event  3,  1, BGEVENT_READ, CianwoodPlayersHouseRadio
	bg_event  5,  1, BGEVENT_READ, CianwoodPlayersHouseJournalScript
	bg_event  6,  0, BGEVENT_IFSET, CianwoodPlayersHousePoster

	def_object_events
	object_event  4,  2, SPRITE_CONSOLE, SPRITEMOVEDATA_STILL, 0, 0, -1, 0, OBJECTTYPE_SCRIPT, 0, CianwoodPlayersHouseConsole, EVENT_PLAYERS_HOUSE_2F_CONSOLE
	object_event  4,  4, SPRITE_DOLL_1, SPRITEMOVEDATA_STILL, 0, 0, -1, 0, OBJECTTYPE_SCRIPT, 0, CianwoodPlayersHouseDoll1, EVENT_PLAYERS_HOUSE_2F_DOLL_1
	object_event  5,  4, SPRITE_DOLL_2, SPRITEMOVEDATA_STILL, 0, 0, -1, 0, OBJECTTYPE_SCRIPT, 0, CianwoodPlayersHouseDoll2, EVENT_PLAYERS_HOUSE_2F_DOLL_2
	object_event  0,  1, SPRITE_BIG_DOLL, SPRITEMOVEDATA_BIGDOLL, 0, 0, -1, 0, OBJECTTYPE_SCRIPT, 0, CianwoodPlayersHouseBigDoll, EVENT_PLAYERS_HOUSE_2F_BIG_DOLL

CianwoodPlayersHouse2FInitializeRoom:
	special ToggleDecorationsVisibility
	setevent EVENT_TEMPORARY_UNTIL_MAP_RELOAD_8
	endcallback

CianwoodPlayersHouse2FSetSpawn:
	special ToggleMaptileDecorations
	endcallback

CianwoodPlayersHouseDoll1:
	describedecoration 1

CianwoodPlayersHouseDoll2:
	describedecoration 2

CianwoodPlayersHouseBigDoll:
	describedecoration 3

CianwoodPlayersHouseConsole:
	describedecoration 4

CianwoodPlayersHousePoster:
	dw EVENT_PLAYERS_ROOM_POSTER
	describedecoration 0

CianwoodPlayersHousePC:
	farsjump PlayersHousePC

CianwoodPlayersHouseRadio:
if DEF(DEBUG)
	farsjump PlayersHouseRadio
else
	jumpstd radio1
endc

CianwoodPlayersHouseJournalScript:
	jumpthistext

	text "#mon Journal"

	para "Special Feature:"
	line "The Safari Zone!"

	para "Wild #mon roam"
	line "free, just west"
	cont "of Cianwood."
	done
