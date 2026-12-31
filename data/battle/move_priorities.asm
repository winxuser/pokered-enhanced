; Signed move priorities, indexed by move ID (1 through NUM_ATTACKS).
; The normal bracket is zero. Higher values act first; equal values use Speed.
; Keep this table in the Battle Core bank so ordering needs no bank switches.

; Input: e = move ID. Output: e = signed priority. Preserves d.
; Non-move selectors (including CANNOT_MOVE) use the neutral bracket.
GetMovePriority::
	ld a, e
	and a
	jr z, .neutral
	cp NUM_ATTACKS + 1
	jr nc, .neutral
	ld c, a
	ld b, 0
	ld hl, MovePriorities - 1
	add hl, bc
	ld e, [hl]
	ret
.neutral
	ld e, 0
	ret

; Return Z for equal priorities, C if the enemy has higher priority.
; Bias signed bytes with bit 7 so an unsigned CP compares them correctly.
CompareMovePriorities::
	ld a, [wPlayerSelectedMove]
	ld e, a
	call GetMovePriority
	ld d, e
	ld a, [wEnemySelectedMove]
	ld e, a
	call GetMovePriority
	ld a, e
	xor $80
	ld e, a
	ld a, d
	xor $80
	cp e
	ret

MACRO move_priority
	ASSERT \1 == @ - MovePriorities + 1, "Move priority table out of order"
	ASSERT \2 >= -7 && \2 <= 5, "Move priority outside supported range"
	db \2
ENDM

MovePriorities::
	table_width 1
	move_priority POUND,            0
	move_priority KARATE_CHOP,      0
	move_priority DOUBLESLAP,       0
	move_priority COMET_PUNCH,      0
	move_priority MEGA_PUNCH,       0
	move_priority PAY_DAY,          0
	move_priority FIRE_PUNCH,       0
	move_priority ICE_PUNCH,        0
	move_priority THUNDERPUNCH,     0
	move_priority SCRATCH,          0
	move_priority VICEGRIP,         0
	move_priority GUILLOTINE,       0
	move_priority RAZOR_WIND,       0
	move_priority SWORDS_DANCE,     0
	move_priority CUT,              0
	move_priority GUST,             0
	move_priority WING_ATTACK,      0
	move_priority WHIRLWIND,        0
	move_priority FLY,              0
	move_priority BIND,             0
	move_priority SLAM,             0
	move_priority VINE_WHIP,        0
	move_priority STOMP,            0
	move_priority DOUBLE_KICK,      0
	move_priority MEGA_KICK,        0
	move_priority JUMP_KICK,        0
	move_priority ROLLING_KICK,     0
	move_priority SAND_ATTACK,      0
	move_priority HEADBUTT,         0
	move_priority HORN_ATTACK,      0
	move_priority FURY_ATTACK,      0
	move_priority HORN_DRILL,       0
	move_priority TACKLE,           0
	move_priority BODY_SLAM,        0
	move_priority WRAP,             0
	move_priority TAKE_DOWN,        0
	move_priority THRASH,           0
	move_priority DOUBLE_EDGE,      0
	move_priority TAIL_WHIP,        0
	move_priority POISON_STING,     0
	move_priority TWINEEDLE,        0
	move_priority PIN_MISSILE,      0
	move_priority LEER,             0
	move_priority BITE,             0
	move_priority GROWL,            0
	move_priority ROAR,             0
	move_priority SING,             0
	move_priority SUPERSONIC,       0
	move_priority SONICBOOM,        0
	move_priority DISABLE,          0
	move_priority ACID,             0
	move_priority EMBER,            0
	move_priority FLAMETHROWER,     0
	move_priority MIST,             0
	move_priority WATER_GUN,        0
	move_priority HYDRO_PUMP,       0
	move_priority SURF,             0
	move_priority ICE_BEAM,         0
	move_priority BLIZZARD,         0
	move_priority PSYBEAM,          0
	move_priority BUBBLEBEAM,       0
	move_priority AURORA_BEAM,      0
	move_priority HYPER_BEAM,       0
	move_priority PECK,             0
	move_priority DRILL_PECK,       0
	move_priority SUBMISSION,       0
	move_priority LOW_KICK,         0
	move_priority COUNTER,         -6
	move_priority SEISMIC_TOSS,     0
	move_priority STRENGTH,         0
	move_priority ABSORB,           0
	move_priority MEGA_DRAIN,       0
	move_priority LEECH_SEED,       0
	move_priority GROWTH,           0
	move_priority RAZOR_LEAF,       0
	move_priority SOLARBEAM,        0
	move_priority POISONPOWDER,     0
	move_priority STUN_SPORE,       0
	move_priority SLEEP_POWDER,     0
	move_priority PETAL_DANCE,      0
	move_priority STRING_SHOT,      0
	move_priority DRAGON_RAGE,      0
	move_priority FIRE_SPIN,        0
	move_priority THUNDERSHOCK,     0
	move_priority THUNDERBOLT,      0
	move_priority THUNDER_WAVE,     0
	move_priority THUNDER,          0
	move_priority ROCK_THROW,       0
	move_priority EARTHQUAKE,       0
	move_priority FISSURE,          0
	move_priority DIG,              0
	move_priority TOXIC,            0
	move_priority CONFUSION,        0
	move_priority PSYCHIC_M,        0
	move_priority HYPNOSIS,         0
	move_priority MEDITATE,         0
	move_priority AGILITY,          0
	move_priority QUICK_ATTACK,    +1
	move_priority RAGE,             0
	move_priority TELEPORT,         0
	move_priority NIGHT_SHADE,      0
	move_priority MIMIC,            0
	move_priority SCREECH,          0
	move_priority DOUBLE_TEAM,      0
	move_priority RECOVER,          0
	move_priority HARDEN,           0
	move_priority MINIMIZE,         0
	move_priority SMOKESCREEN,      0
	move_priority CONFUSE_RAY,      0
	move_priority WITHDRAW,         0
	move_priority DEFENSE_CURL,     0
	move_priority BARRIER,          0
	move_priority LIGHT_SCREEN,     0
	move_priority HAZE,             0
	move_priority REFLECT,          0
	move_priority FOCUS_ENERGY,     0
	move_priority BIDE,             0
	move_priority METRONOME,        0
	move_priority MIRROR_MOVE,      0
	move_priority SELFDESTRUCT,     0
	move_priority EGG_BOMB,         0
	move_priority LICK,             0
	move_priority SMOG,             0
	move_priority SLUDGE,           0
	move_priority BONE_CLUB,        0
	move_priority FIRE_BLAST,       0
	move_priority WATERFALL,        0
	move_priority CLAMP,            0
	move_priority SWIFT,            0
	move_priority SKULL_BASH,       0
	move_priority SPIKE_CANNON,     0
	move_priority CONSTRICT,        0
	move_priority AMNESIA,          0
	move_priority KINESIS,          0
	move_priority SOFTBOILED,       0
	move_priority HI_JUMP_KICK,     0
	move_priority GLARE,            0
	move_priority DREAM_EATER,      0
	move_priority POISON_GAS,       0
	move_priority BARRAGE,          0
	move_priority LEECH_LIFE,       0
	move_priority LOVELY_KISS,      0
	move_priority SKY_ATTACK,       0
	move_priority TRANSFORM,        0
	move_priority BUBBLE,           0
	move_priority DIZZY_PUNCH,      0
	move_priority SPORE,            0
	move_priority FLASH,            0
	move_priority PSYWAVE,          0
	move_priority SPLASH,           0
	move_priority ACID_ARMOR,       0
	move_priority CRABHAMMER,       0
	move_priority EXPLOSION,        0
	move_priority FURY_SWIPES,      0
	move_priority BONEMERANG,       0
	move_priority REST,             0
	move_priority ROCK_SLIDE,       0
	move_priority HYPER_FANG,       0
	move_priority SHARPEN,          0
	move_priority CONVERSION,       0
	move_priority TRI_ATTACK,       0
	move_priority SUPER_FANG,       0
	move_priority SLASH,            0
	move_priority SUBSTITUTE,       0
	move_priority STRUGGLE,         0
	assert_table_length NUM_ATTACKS
	ASSERT NUM_ATTACKS < CANNOT_MOVE
