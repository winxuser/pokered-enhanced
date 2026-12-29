; Individual move damage categories, indexed by move ID (1 through NUM_ATTACKS).
; Change any category here independently of its elemental type.
; No changes to the original move records are required.
;
; GetMoveCategory accepts a valid move ID in e, returns the category in e,
; and preserves d (the damage calculation's base power).
GetMoveCategory::
	ld c, e
	ld b, 0
	ld hl, MoveCategories - 1
	add hl, bc
	ld e, [hl]
	ret

MACRO move_category
	ASSERT \1 == @ - MoveCategories + 1, "Move category table out of order"
	db \2
ENDM

MoveCategories::
	table_width 1
	move_category POUND,         MOVE_CATEGORY_PHYSICAL
	move_category KARATE_CHOP,   MOVE_CATEGORY_PHYSICAL
	move_category DOUBLESLAP,    MOVE_CATEGORY_PHYSICAL
	move_category COMET_PUNCH,   MOVE_CATEGORY_PHYSICAL
	move_category MEGA_PUNCH,    MOVE_CATEGORY_PHYSICAL
	move_category PAY_DAY,       MOVE_CATEGORY_PHYSICAL
	move_category FIRE_PUNCH,    MOVE_CATEGORY_PHYSICAL
	move_category ICE_PUNCH,     MOVE_CATEGORY_PHYSICAL
	move_category THUNDERPUNCH,  MOVE_CATEGORY_PHYSICAL
	move_category SCRATCH,       MOVE_CATEGORY_PHYSICAL
	move_category VICEGRIP,      MOVE_CATEGORY_PHYSICAL
	move_category GUILLOTINE,    MOVE_CATEGORY_PHYSICAL
	move_category RAZOR_WIND,    MOVE_CATEGORY_SPECIAL
	move_category SWORDS_DANCE,  MOVE_CATEGORY_STATUS
	move_category CUT,           MOVE_CATEGORY_PHYSICAL
	move_category GUST,          MOVE_CATEGORY_SPECIAL
	move_category WING_ATTACK,   MOVE_CATEGORY_PHYSICAL
	move_category WHIRLWIND,     MOVE_CATEGORY_STATUS
	move_category FLY,           MOVE_CATEGORY_PHYSICAL
	move_category BIND,          MOVE_CATEGORY_PHYSICAL
	move_category SLAM,          MOVE_CATEGORY_PHYSICAL
	move_category VINE_WHIP,     MOVE_CATEGORY_PHYSICAL
	move_category STOMP,         MOVE_CATEGORY_PHYSICAL
	move_category DOUBLE_KICK,   MOVE_CATEGORY_PHYSICAL
	move_category MEGA_KICK,     MOVE_CATEGORY_PHYSICAL
	move_category JUMP_KICK,     MOVE_CATEGORY_PHYSICAL
	move_category ROLLING_KICK,  MOVE_CATEGORY_PHYSICAL
	move_category SAND_ATTACK,   MOVE_CATEGORY_STATUS
	move_category HEADBUTT,      MOVE_CATEGORY_PHYSICAL
	move_category HORN_ATTACK,   MOVE_CATEGORY_PHYSICAL
	move_category FURY_ATTACK,   MOVE_CATEGORY_PHYSICAL
	move_category HORN_DRILL,    MOVE_CATEGORY_PHYSICAL
	move_category TACKLE,        MOVE_CATEGORY_PHYSICAL
	move_category BODY_SLAM,     MOVE_CATEGORY_PHYSICAL
	move_category WRAP,          MOVE_CATEGORY_PHYSICAL
	move_category TAKE_DOWN,     MOVE_CATEGORY_PHYSICAL
	move_category THRASH,        MOVE_CATEGORY_PHYSICAL
	move_category DOUBLE_EDGE,   MOVE_CATEGORY_PHYSICAL
	move_category TAIL_WHIP,     MOVE_CATEGORY_STATUS
	move_category POISON_STING,  MOVE_CATEGORY_PHYSICAL
	move_category TWINEEDLE,     MOVE_CATEGORY_PHYSICAL
	move_category PIN_MISSILE,   MOVE_CATEGORY_PHYSICAL
	move_category LEER,          MOVE_CATEGORY_STATUS
	move_category BITE,          MOVE_CATEGORY_PHYSICAL
	move_category GROWL,         MOVE_CATEGORY_STATUS
	move_category ROAR,          MOVE_CATEGORY_STATUS
	move_category SING,          MOVE_CATEGORY_STATUS
	move_category SUPERSONIC,    MOVE_CATEGORY_STATUS
	move_category SONICBOOM,     MOVE_CATEGORY_SPECIAL
	move_category DISABLE,       MOVE_CATEGORY_STATUS
	move_category ACID,          MOVE_CATEGORY_SPECIAL
	move_category EMBER,         MOVE_CATEGORY_SPECIAL
	move_category FLAMETHROWER,  MOVE_CATEGORY_SPECIAL
	move_category MIST,          MOVE_CATEGORY_STATUS
	move_category WATER_GUN,     MOVE_CATEGORY_SPECIAL
	move_category HYDRO_PUMP,    MOVE_CATEGORY_SPECIAL
	move_category SURF,          MOVE_CATEGORY_SPECIAL
	move_category ICE_BEAM,      MOVE_CATEGORY_SPECIAL
	move_category BLIZZARD,      MOVE_CATEGORY_SPECIAL
	move_category PSYBEAM,       MOVE_CATEGORY_SPECIAL
	move_category BUBBLEBEAM,    MOVE_CATEGORY_SPECIAL
	move_category AURORA_BEAM,   MOVE_CATEGORY_SPECIAL
	move_category HYPER_BEAM,    MOVE_CATEGORY_SPECIAL
	move_category PECK,          MOVE_CATEGORY_PHYSICAL
	move_category DRILL_PECK,    MOVE_CATEGORY_PHYSICAL
	move_category SUBMISSION,    MOVE_CATEGORY_PHYSICAL
	move_category LOW_KICK,      MOVE_CATEGORY_PHYSICAL
	move_category COUNTER,       MOVE_CATEGORY_PHYSICAL
	move_category SEISMIC_TOSS,  MOVE_CATEGORY_PHYSICAL
	move_category STRENGTH,      MOVE_CATEGORY_PHYSICAL
	move_category ABSORB,        MOVE_CATEGORY_SPECIAL
	move_category MEGA_DRAIN,    MOVE_CATEGORY_SPECIAL
	move_category LEECH_SEED,    MOVE_CATEGORY_STATUS
	move_category GROWTH,        MOVE_CATEGORY_STATUS
	move_category RAZOR_LEAF,    MOVE_CATEGORY_PHYSICAL
	move_category SOLARBEAM,     MOVE_CATEGORY_SPECIAL
	move_category POISONPOWDER,  MOVE_CATEGORY_STATUS
	move_category STUN_SPORE,    MOVE_CATEGORY_STATUS
	move_category SLEEP_POWDER,  MOVE_CATEGORY_STATUS
	move_category PETAL_DANCE,   MOVE_CATEGORY_SPECIAL
	move_category STRING_SHOT,   MOVE_CATEGORY_STATUS
	move_category DRAGON_RAGE,   MOVE_CATEGORY_SPECIAL
	move_category FIRE_SPIN,     MOVE_CATEGORY_SPECIAL
	move_category THUNDERSHOCK,  MOVE_CATEGORY_SPECIAL
	move_category THUNDERBOLT,   MOVE_CATEGORY_SPECIAL
	move_category THUNDER_WAVE,  MOVE_CATEGORY_STATUS
	move_category THUNDER,       MOVE_CATEGORY_SPECIAL
	move_category ROCK_THROW,    MOVE_CATEGORY_PHYSICAL
	move_category EARTHQUAKE,    MOVE_CATEGORY_PHYSICAL
	move_category FISSURE,       MOVE_CATEGORY_PHYSICAL
	move_category DIG,           MOVE_CATEGORY_PHYSICAL
	move_category TOXIC,         MOVE_CATEGORY_STATUS
	move_category CONFUSION,     MOVE_CATEGORY_SPECIAL
	move_category PSYCHIC_M,     MOVE_CATEGORY_SPECIAL
	move_category HYPNOSIS,      MOVE_CATEGORY_STATUS
	move_category MEDITATE,      MOVE_CATEGORY_STATUS
	move_category AGILITY,       MOVE_CATEGORY_STATUS
	move_category QUICK_ATTACK,  MOVE_CATEGORY_PHYSICAL
	move_category RAGE,          MOVE_CATEGORY_PHYSICAL
	move_category TELEPORT,      MOVE_CATEGORY_STATUS
	move_category NIGHT_SHADE,   MOVE_CATEGORY_SPECIAL
	move_category MIMIC,         MOVE_CATEGORY_STATUS
	move_category SCREECH,       MOVE_CATEGORY_STATUS
	move_category DOUBLE_TEAM,   MOVE_CATEGORY_STATUS
	move_category RECOVER,       MOVE_CATEGORY_STATUS
	move_category HARDEN,        MOVE_CATEGORY_STATUS
	move_category MINIMIZE,      MOVE_CATEGORY_STATUS
	move_category SMOKESCREEN,   MOVE_CATEGORY_STATUS
	move_category CONFUSE_RAY,   MOVE_CATEGORY_STATUS
	move_category WITHDRAW,      MOVE_CATEGORY_STATUS
	move_category DEFENSE_CURL,  MOVE_CATEGORY_STATUS
	move_category BARRIER,       MOVE_CATEGORY_STATUS
	move_category LIGHT_SCREEN,  MOVE_CATEGORY_STATUS
	move_category HAZE,          MOVE_CATEGORY_STATUS
	move_category REFLECT,       MOVE_CATEGORY_STATUS
	move_category FOCUS_ENERGY,  MOVE_CATEGORY_STATUS
	move_category BIDE,          MOVE_CATEGORY_PHYSICAL
	move_category METRONOME,     MOVE_CATEGORY_STATUS
	move_category MIRROR_MOVE,   MOVE_CATEGORY_STATUS
	move_category SELFDESTRUCT,  MOVE_CATEGORY_PHYSICAL
	move_category EGG_BOMB,      MOVE_CATEGORY_PHYSICAL
	move_category LICK,          MOVE_CATEGORY_PHYSICAL
	move_category SMOG,          MOVE_CATEGORY_SPECIAL
	move_category SLUDGE,        MOVE_CATEGORY_SPECIAL
	move_category BONE_CLUB,     MOVE_CATEGORY_PHYSICAL
	move_category FIRE_BLAST,    MOVE_CATEGORY_SPECIAL
	move_category WATERFALL,     MOVE_CATEGORY_PHYSICAL
	move_category CLAMP,         MOVE_CATEGORY_PHYSICAL
	move_category SWIFT,         MOVE_CATEGORY_SPECIAL
	move_category SKULL_BASH,    MOVE_CATEGORY_PHYSICAL
	move_category SPIKE_CANNON,  MOVE_CATEGORY_PHYSICAL
	move_category CONSTRICT,     MOVE_CATEGORY_PHYSICAL
	move_category AMNESIA,       MOVE_CATEGORY_STATUS
	move_category KINESIS,       MOVE_CATEGORY_STATUS
	move_category SOFTBOILED,    MOVE_CATEGORY_STATUS
	move_category HI_JUMP_KICK,  MOVE_CATEGORY_PHYSICAL
	move_category GLARE,         MOVE_CATEGORY_STATUS
	move_category DREAM_EATER,   MOVE_CATEGORY_SPECIAL
	move_category POISON_GAS,    MOVE_CATEGORY_STATUS
	move_category BARRAGE,       MOVE_CATEGORY_PHYSICAL
	move_category LEECH_LIFE,    MOVE_CATEGORY_PHYSICAL
	move_category LOVELY_KISS,   MOVE_CATEGORY_STATUS
	move_category SKY_ATTACK,    MOVE_CATEGORY_PHYSICAL
	move_category TRANSFORM,     MOVE_CATEGORY_STATUS
	move_category BUBBLE,        MOVE_CATEGORY_SPECIAL
	move_category DIZZY_PUNCH,   MOVE_CATEGORY_PHYSICAL
	move_category SPORE,         MOVE_CATEGORY_STATUS
	move_category FLASH,         MOVE_CATEGORY_STATUS
	move_category PSYWAVE,       MOVE_CATEGORY_SPECIAL
	move_category SPLASH,        MOVE_CATEGORY_STATUS
	move_category ACID_ARMOR,    MOVE_CATEGORY_STATUS
	move_category CRABHAMMER,    MOVE_CATEGORY_PHYSICAL
	move_category EXPLOSION,     MOVE_CATEGORY_PHYSICAL
	move_category FURY_SWIPES,   MOVE_CATEGORY_PHYSICAL
	move_category BONEMERANG,    MOVE_CATEGORY_PHYSICAL
	move_category REST,          MOVE_CATEGORY_STATUS
	move_category ROCK_SLIDE,    MOVE_CATEGORY_PHYSICAL
	move_category HYPER_FANG,    MOVE_CATEGORY_PHYSICAL
	move_category SHARPEN,       MOVE_CATEGORY_STATUS
	move_category CONVERSION,    MOVE_CATEGORY_STATUS
	move_category TRI_ATTACK,    MOVE_CATEGORY_SPECIAL
	move_category SUPER_FANG,    MOVE_CATEGORY_PHYSICAL
	move_category SLASH,         MOVE_CATEGORY_PHYSICAL
	move_category SUBSTITUTE,    MOVE_CATEGORY_STATUS
	move_category STRUGGLE,      MOVE_CATEGORY_PHYSICAL
	assert_table_length NUM_ATTACKS
