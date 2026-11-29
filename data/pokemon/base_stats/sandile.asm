	bst 292,  50,  72,  35,  35,  35,  65
	;   bst   hp  atk  def  sat  sdf  spe

	db GROUND, DARK ; type
	db 180 ; catch rate
	db 58 ; base exp
	db NO_ITEM, NO_ITEM ; held items
	dn GENDER_F50, HATCH_MEDIUM_FAST ; gender ratio, step cycles to hatch

	abilities_for SANDILE, INTIMIDATE, MOXIE, ANGER_POINT
	db GROWTH_MEDIUM_SLOW ; growth rate
	dn EGG_GROUND, EGG_GROUND ; egg groups

	ev_yield 1 Atk

	; tm/hm learnset
	tmhm CURSE, ROAR, TOXIC, HIDDEN_POWER, PROTECT, IRON_TAIL, BULLDOZE, EARTHQUAKE, RETURN, DIG, ROCK_SMASH, DOUBLE_TEAM, SLUDGE_BOMB, SANDSTORM, SUBSTITUTE, FACADE, REST, ATTRACT, THIEF, ROCK_SLIDE, DARK_PULSE, STONE_EDGE, HONE_CLAWS, STRENGTH, BODY_SLAM, COUNTER, DOUBLE_EDGE, ENDURE, SLEEP_TALK, SWAGGER
	; end
