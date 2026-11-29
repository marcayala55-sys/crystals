	bst 280,  40,  40,  35,  55,  40,  70
	;   bst   hp  atk  def  sat  sdf  spe

	db ELECTRIC, FLYING ; type
	db 180 ; catch rate
	db 56 ; base exp
	db NO_ITEM, NO_ITEM ; held items
	dn GENDER_F50, HATCH_MEDIUM_FAST ; gender ratio, step cycles to hatch

	; Wind Power is not in this hack; Static stands in.
	abilities_for WATTREL, STATIC, VOLT_ABSORB, COMPETITIVE
	db GROWTH_MEDIUM_FAST ; growth rate
	dn EGG_WATER_1, EGG_FLYING ; egg groups

	ev_yield 1 Spe

	; tm/hm learnset
	tmhm CURSE, TOXIC, HIDDEN_POWER, PROTECT, RAIN_DANCE, THUNDERBOLT, THUNDER, RETURN, DOUBLE_TEAM, SWIFT, AERIAL_ACE, SUBSTITUTE, FACADE, REST, ATTRACT, THIEF, STEEL_WING, ROOST, WILD_CHARGE, FLASH, VOLT_SWITCH, THUNDER_WAVE, U_TURN, FLY, AGILITY, DOUBLE_EDGE, ENDURE, SLEEP_TALK, SWAGGER
	; end
