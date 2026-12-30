; Shiny palettes indexed by internal species ID. Each species is independently
; editable; hues are stylized for the SGB's four-colour sprite regions.
MACRO shiny_palette
	ASSERT \1 == @ - ShinyMonsterPalettes + 1, "Shiny palette table out of order"
	db \2
ENDM

ShinyMonsterPalettes::
	table_width 1
	shiny_palette RHYDON, PAL_SHINY_PINK
	shiny_palette KANGASKHAN, PAL_SHINY_GREEN
	shiny_palette NIDORAN_M, PAL_SHINY_BLUE
	shiny_palette CLEFAIRY, PAL_SHINY_PINK
	shiny_palette SPEAROW, PAL_SHINY_GREEN
	shiny_palette VOLTORB, PAL_SHINY_BLUE
	shiny_palette NIDOKING, PAL_SHINY_BLUE
	shiny_palette SLOWBRO, PAL_SHINY_PINK
	shiny_palette IVYSAUR, PAL_SHINY_GREEN
	shiny_palette EXEGGUTOR, PAL_SHINY_GOLD
	shiny_palette LICKITUNG, PAL_SHINY_PINK
	shiny_palette EXEGGCUTE, PAL_SHINY_GOLD
	shiny_palette GRIMER, PAL_SHINY_GREEN
	shiny_palette GENGAR, PAL_SHINY_DARK
	shiny_palette NIDORAN_F, PAL_SHINY_PINK
	shiny_palette NIDOQUEEN, PAL_SHINY_GREEN
	shiny_palette CUBONE, PAL_SHINY_GOLD
	shiny_palette RHYHORN, PAL_SHINY_PINK
	shiny_palette LAPRAS, PAL_SHINY_PINK
	shiny_palette ARCANINE, PAL_SHINY_PURPLE
	shiny_palette MEW, PAL_SHINY_BLUE
	shiny_palette GYARADOS, PAL_SHINY_RED
	shiny_palette SHELLDER, PAL_SHINY_ORANGE
	shiny_palette TENTACOOL, PAL_SHINY_TEAL
	shiny_palette GASTLY, PAL_SHINY_PURPLE
	shiny_palette SCYTHER, PAL_SHINY_PINK
	shiny_palette STARYU, PAL_SHINY_SILVER
	shiny_palette BLASTOISE, PAL_SHINY_PURPLE
	shiny_palette PINSIR, PAL_SHINY_PURPLE
	shiny_palette TANGELA, PAL_SHINY_GREEN
	db SGB_NO_SHINY_PALETTE ; unused $1F
	db SGB_NO_SHINY_PALETTE ; unused $20
	shiny_palette GROWLITHE, PAL_SHINY_PURPLE
	shiny_palette ONIX, PAL_SHINY_GREEN
	shiny_palette FEAROW, PAL_SHINY_GOLD
	shiny_palette PIDGEY, PAL_SHINY_GOLD
	shiny_palette SLOWPOKE, PAL_SHINY_PINK
	shiny_palette KADABRA, PAL_SHINY_GOLD
	shiny_palette GRAVELER, PAL_SHINY_GOLD
	shiny_palette CHANSEY, PAL_SHINY_GREEN
	shiny_palette MACHOKE, PAL_SHINY_GREEN
	shiny_palette MR_MIME, PAL_SHINY_PINK
	shiny_palette HITMONLEE, PAL_SHINY_GOLD
	shiny_palette HITMONCHAN, PAL_SHINY_GOLD
	shiny_palette ARBOK, PAL_SHINY_GREEN
	shiny_palette PARASECT, PAL_SHINY_PINK
	shiny_palette PSYDUCK, PAL_SHINY_BLUE
	shiny_palette DROWZEE, PAL_SHINY_GOLD
	shiny_palette GOLEM, PAL_SHINY_GOLD
	db SGB_NO_SHINY_PALETTE ; unused $32
	shiny_palette MAGMAR, PAL_SHINY_PINK
	db SGB_NO_SHINY_PALETTE ; unused $34
	shiny_palette ELECTABUZZ, PAL_SHINY_RED
	shiny_palette MAGNETON, PAL_SHINY_GOLD
	shiny_palette KOFFING, PAL_SHINY_GREEN
	db SGB_NO_SHINY_PALETTE ; unused $38
	shiny_palette MANKEY, PAL_SHINY_PINK
	shiny_palette SEEL, PAL_SHINY_PURPLE
	shiny_palette DIGLETT, PAL_SHINY_PINK
	shiny_palette TAUROS, PAL_SHINY_GREEN
	db SGB_NO_SHINY_PALETTE ; unused $3D
	db SGB_NO_SHINY_PALETTE ; unused $3E
	db SGB_NO_SHINY_PALETTE ; unused $3F
	shiny_palette FARFETCHD, PAL_SHINY_PURPLE
	shiny_palette VENONAT, PAL_SHINY_BLUE
	shiny_palette DRAGONITE, PAL_SHINY_GREEN
	db SGB_NO_SHINY_PALETTE ; unused $43
	db SGB_NO_SHINY_PALETTE ; unused $44
	db SGB_NO_SHINY_PALETTE ; unused $45
	shiny_palette DODUO, PAL_SHINY_PURPLE
	shiny_palette POLIWAG, PAL_SHINY_GREEN
	shiny_palette JYNX, PAL_SHINY_PINK
	shiny_palette MOLTRES, PAL_SHINY_PINK
	shiny_palette ARTICUNO, PAL_SHINY_BLUE
	shiny_palette ZAPDOS, PAL_SHINY_GOLD
	shiny_palette DITTO, PAL_SHINY_BLUE
	shiny_palette MEOWTH, PAL_SHINY_PINK
	shiny_palette KRABBY, PAL_SHINY_GREEN
	db SGB_NO_SHINY_PALETTE ; unused $4F
	db SGB_NO_SHINY_PALETTE ; unused $50
	db SGB_NO_SHINY_PALETTE ; unused $51
	shiny_palette VULPIX, PAL_SHINY_GOLD
	shiny_palette NINETALES, PAL_SHINY_SILVER
	shiny_palette PIKACHU, PAL_SHINY_ORANGE
	shiny_palette RAICHU, PAL_SHINY_ORANGE
	db SGB_NO_SHINY_PALETTE ; unused $56
	db SGB_NO_SHINY_PALETTE ; unused $57
	shiny_palette DRATINI, PAL_SHINY_PINK
	shiny_palette DRAGONAIR, PAL_SHINY_PINK
	shiny_palette KABUTO, PAL_SHINY_TEAL
	shiny_palette KABUTOPS, PAL_SHINY_TEAL
	shiny_palette HORSEA, PAL_SHINY_BLUE
	shiny_palette SEADRA, PAL_SHINY_BLUE
	db SGB_NO_SHINY_PALETTE ; unused $5E
	db SGB_NO_SHINY_PALETTE ; unused $5F
	shiny_palette SANDSHREW, PAL_SHINY_GOLD
	shiny_palette SANDSLASH, PAL_SHINY_GOLD
	shiny_palette OMANYTE, PAL_SHINY_PURPLE
	shiny_palette OMASTAR, PAL_SHINY_PURPLE
	shiny_palette JIGGLYPUFF, PAL_SHINY_PINK
	shiny_palette WIGGLYTUFF, PAL_SHINY_PINK
	shiny_palette EEVEE, PAL_SHINY_SILVER
	shiny_palette FLAREON, PAL_SHINY_PINK
	shiny_palette JOLTEON, PAL_SHINY_GOLD
	shiny_palette VAPOREON, PAL_SHINY_PINK
	shiny_palette MACHOP, PAL_SHINY_GREEN
	shiny_palette ZUBAT, PAL_SHINY_GREEN
	shiny_palette EKANS, PAL_SHINY_GREEN
	shiny_palette PARAS, PAL_SHINY_PINK
	shiny_palette POLIWHIRL, PAL_SHINY_GREEN
	shiny_palette POLIWRATH, PAL_SHINY_GREEN
	shiny_palette WEEDLE, PAL_SHINY_GOLD
	shiny_palette KAKUNA, PAL_SHINY_GOLD
	shiny_palette BEEDRILL, PAL_SHINY_GOLD
	db SGB_NO_SHINY_PALETTE ; unused $73
	shiny_palette DODRIO, PAL_SHINY_PURPLE
	shiny_palette PRIMEAPE, PAL_SHINY_PINK
	shiny_palette DUGTRIO, PAL_SHINY_PINK
	shiny_palette VENOMOTH, PAL_SHINY_BLUE
	shiny_palette DEWGONG, PAL_SHINY_PURPLE
	db SGB_NO_SHINY_PALETTE ; unused $79
	db SGB_NO_SHINY_PALETTE ; unused $7A
	shiny_palette CATERPIE, PAL_SHINY_GOLD
	shiny_palette METAPOD, PAL_SHINY_ORANGE
	shiny_palette BUTTERFREE, PAL_SHINY_PINK
	shiny_palette MACHAMP, PAL_SHINY_GREEN
	db SGB_NO_SHINY_PALETTE ; unused $7F
	shiny_palette GOLDUCK, PAL_SHINY_BLUE
	shiny_palette HYPNO, PAL_SHINY_GOLD
	shiny_palette GOLBAT, PAL_SHINY_GREEN
	shiny_palette MEWTWO, PAL_SHINY_GREEN
	shiny_palette SNORLAX, PAL_SHINY_BLUE
	shiny_palette MAGIKARP, PAL_SHINY_GOLD
	db SGB_NO_SHINY_PALETTE ; unused $86
	db SGB_NO_SHINY_PALETTE ; unused $87
	shiny_palette MUK, PAL_SHINY_GREEN
	db SGB_NO_SHINY_PALETTE ; unused $89
	shiny_palette KINGLER, PAL_SHINY_GREEN
	shiny_palette CLOYSTER, PAL_SHINY_PURPLE
	db SGB_NO_SHINY_PALETTE ; unused $8C
	shiny_palette ELECTRODE, PAL_SHINY_BLUE
	shiny_palette CLEFABLE, PAL_SHINY_PINK
	shiny_palette WEEZING, PAL_SHINY_GREEN
	shiny_palette PERSIAN, PAL_SHINY_PINK
	shiny_palette MAROWAK, PAL_SHINY_GOLD
	db SGB_NO_SHINY_PALETTE ; unused $92
	shiny_palette HAUNTER, PAL_SHINY_BLUE
	shiny_palette ABRA, PAL_SHINY_GOLD
	shiny_palette ALAKAZAM, PAL_SHINY_GOLD
	shiny_palette PIDGEOTTO, PAL_SHINY_GOLD
	shiny_palette PIDGEOT, PAL_SHINY_GOLD
	shiny_palette STARMIE, PAL_SHINY_BLUE
	shiny_palette BULBASAUR, PAL_SHINY_GREEN
	shiny_palette VENUSAUR, PAL_SHINY_GREEN
	shiny_palette TENTACRUEL, PAL_SHINY_TEAL
	db SGB_NO_SHINY_PALETTE ; unused $9C
	shiny_palette GOLDEEN, PAL_SHINY_RED
	shiny_palette SEAKING, PAL_SHINY_RED
	db SGB_NO_SHINY_PALETTE ; unused $9F
	db SGB_NO_SHINY_PALETTE ; unused $A0
	db SGB_NO_SHINY_PALETTE ; unused $A1
	db SGB_NO_SHINY_PALETTE ; unused $A2
	shiny_palette PONYTA, PAL_SHINY_BLUE
	shiny_palette RAPIDASH, PAL_SHINY_BLUE
	shiny_palette RATTATA, PAL_SHINY_GREEN
	shiny_palette RATICATE, PAL_SHINY_RED
	shiny_palette NIDORINO, PAL_SHINY_BLUE
	shiny_palette NIDORINA, PAL_SHINY_PINK
	shiny_palette GEODUDE, PAL_SHINY_GOLD
	shiny_palette PORYGON, PAL_SHINY_PINK
	shiny_palette AERODACTYL, PAL_SHINY_PURPLE
	db SGB_NO_SHINY_PALETTE ; unused $AC
	shiny_palette MAGNEMITE, PAL_SHINY_GOLD
	db SGB_NO_SHINY_PALETTE ; unused $AE
	db SGB_NO_SHINY_PALETTE ; unused $AF
	shiny_palette CHARMANDER, PAL_SHINY_GOLD
	shiny_palette SQUIRTLE, PAL_SHINY_TEAL
	shiny_palette CHARMELEON, PAL_SHINY_GOLD
	shiny_palette WARTORTLE, PAL_SHINY_PURPLE
	shiny_palette CHARIZARD, PAL_SHINY_DARK
	db SGB_NO_SHINY_PALETTE ; unused $B5
	shiny_palette FOSSIL_KABUTOPS, SGB_NO_SHINY_PALETTE
	shiny_palette FOSSIL_AERODACTYL, SGB_NO_SHINY_PALETTE
	shiny_palette MON_GHOST, SGB_NO_SHINY_PALETTE
	shiny_palette ODDISH, PAL_SHINY_GREEN
	shiny_palette GLOOM, PAL_SHINY_GREEN
	shiny_palette VILEPLUME, PAL_SHINY_GREEN
	shiny_palette BELLSPROUT, PAL_SHINY_GREEN
	shiny_palette WEEPINBELL, PAL_SHINY_GREEN
	shiny_palette VICTREEBEL, PAL_SHINY_GREEN
	assert_table_length NUM_POKEMON_INDEXES
