; Split base stats use the Generation II values, indexed by Pokédex number.
; Keep the legacy base data record and the original stat EXP/DVs intact.
; GetMonHeader calls this after loading the legacy header.
LoadSplitSpecialBaseStats::
	ld a, [wCurSpecies]
	cp MEW
	ld a, DEX_MEW
	jr z, .gotDex
	ld a, [wPokedexNum]
.gotDex
	dec a
	cp NUM_POKEMON
	jr nc, .fallback ; glitch species without a valid Pokédex number
	add a
	ld e, a
	ld d, 0
	rl d ; preserve the ninth offset bit for dex numbers above 128
	ld hl, SplitSpecialBaseStats
	add hl, de
	ld a, [hli]
	ld [wMonHBaseSpclAtk], a
	ld a, [hl]
	ld [wMonHBaseSpclDef], a
	ret
.fallback
	ld a, [wMonHBaseSpecial]
	ld [wMonHBaseSpclAtk], a
	ld [wMonHBaseSpclDef], a
	ret

SplitSpecialBaseStats::
	table_width 2
	db  65,  65 ; BULBASAUR
	db  80,  80 ; IVYSAUR
	db 100, 100 ; VENUSAUR
	db  60,  50 ; CHARMANDER
	db  80,  65 ; CHARMELEON
	db 109,  85 ; CHARIZARD
	db  50,  64 ; SQUIRTLE
	db  65,  80 ; WARTORTLE
	db  85, 105 ; BLASTOISE
	db  20,  20 ; CATERPIE
	db  25,  25 ; METAPOD
	db  80,  80 ; BUTTERFREE
	db  20,  20 ; WEEDLE
	db  25,  25 ; KAKUNA
	db  45,  80 ; BEEDRILL
	db  35,  35 ; PIDGEY
	db  50,  50 ; PIDGEOTTO
	db  70,  70 ; PIDGEOT
	db  25,  35 ; RATTATA
	db  50,  70 ; RATICATE
	db  31,  31 ; SPEAROW
	db  61,  61 ; FEAROW
	db  40,  54 ; EKANS
	db  65,  79 ; ARBOK
	db  50,  40 ; PIKACHU
	db  90,  80 ; RAICHU
	db  20,  30 ; SANDSHREW
	db  45,  55 ; SANDSLASH
	db  40,  40 ; NIDORAN_F
	db  55,  55 ; NIDORINA
	db  75,  85 ; NIDOQUEEN
	db  40,  40 ; NIDORAN_M
	db  55,  55 ; NIDORINO
	db  85,  75 ; NIDOKING
	db  60,  65 ; CLEFAIRY
	db  85,  90 ; CLEFABLE
	db  50,  65 ; VULPIX
	db  81, 100 ; NINETALES
	db  45,  25 ; JIGGLYPUFF
	db  75,  50 ; WIGGLYTUFF
	db  30,  40 ; ZUBAT
	db  65,  75 ; GOLBAT
	db  75,  65 ; ODDISH
	db  85,  75 ; GLOOM
	db 100,  90 ; VILEPLUME
	db  45,  55 ; PARAS
	db  60,  80 ; PARASECT
	db  40,  55 ; VENONAT
	db  90,  75 ; VENOMOTH
	db  35,  45 ; DIGLETT
	db  50,  70 ; DUGTRIO
	db  40,  40 ; MEOWTH
	db  65,  65 ; PERSIAN
	db  65,  50 ; PSYDUCK
	db  95,  80 ; GOLDUCK
	db  35,  45 ; MANKEY
	db  60,  70 ; PRIMEAPE
	db  70,  50 ; GROWLITHE
	db 100,  80 ; ARCANINE
	db  40,  40 ; POLIWAG
	db  50,  50 ; POLIWHIRL
	db  70,  90 ; POLIWRATH
	db 105,  55 ; ABRA
	db 120,  70 ; KADABRA
	db 135,  85 ; ALAKAZAM
	db  35,  35 ; MACHOP
	db  50,  60 ; MACHOKE
	db  65,  85 ; MACHAMP
	db  70,  30 ; BELLSPROUT
	db  85,  45 ; WEEPINBELL
	db 100,  60 ; VICTREEBEL
	db  50, 100 ; TENTACOOL
	db  80, 120 ; TENTACRUEL
	db  30,  30 ; GEODUDE
	db  45,  45 ; GRAVELER
	db  55,  65 ; GOLEM
	db  65,  65 ; PONYTA
	db  80,  80 ; RAPIDASH
	db  40,  40 ; SLOWPOKE
	db 100,  80 ; SLOWBRO
	db  95,  55 ; MAGNEMITE
	db 120,  70 ; MAGNETON
	db  58,  62 ; FARFETCH'D
	db  35,  35 ; DODUO
	db  60,  60 ; DODRIO
	db  45,  70 ; SEEL
	db  70,  95 ; DEWGONG
	db  40,  50 ; GRIMER
	db  65, 100 ; MUK
	db  45,  25 ; SHELLDER
	db  85,  45 ; CLOYSTER
	db 100,  35 ; GASTLY
	db 115,  55 ; HAUNTER
	db 130,  75 ; GENGAR
	db  30,  45 ; ONIX
	db  43,  90 ; DROWZEE
	db  73, 115 ; HYPNO
	db  25,  25 ; KRABBY
	db  50,  50 ; KINGLER
	db  55,  55 ; VOLTORB
	db  80,  80 ; ELECTRODE
	db  60,  45 ; EXEGGCUTE
	db 125,  65 ; EXEGGUTOR
	db  40,  50 ; CUBONE
	db  50,  80 ; MAROWAK
	db  35, 110 ; HITMONLEE
	db  35, 110 ; HITMONCHAN
	db  60,  75 ; LICKITUNG
	db  60,  45 ; KOFFING
	db  85,  70 ; WEEZING
	db  30,  30 ; RHYHORN
	db  45,  45 ; RHYDON
	db  35, 105 ; CHANSEY
	db 100,  40 ; TANGELA
	db  40,  80 ; KANGASKHAN
	db  70,  25 ; HORSEA
	db  95,  45 ; SEADRA
	db  35,  50 ; GOLDEEN
	db  65,  80 ; SEAKING
	db  70,  55 ; STARYU
	db 100,  85 ; STARMIE
	db 100, 120 ; MR. MIME
	db  55,  80 ; SCYTHER
	db 115,  95 ; JYNX
	db  95,  85 ; ELECTABUZZ
	db 100,  85 ; MAGMAR
	db  55,  70 ; PINSIR
	db  40,  70 ; TAUROS
	db  15,  20 ; MAGIKARP
	db  60, 100 ; GYARADOS
	db  85,  95 ; LAPRAS
	db  48,  48 ; DITTO
	db  45,  65 ; EEVEE
	db 110,  95 ; VAPOREON
	db 110,  95 ; JOLTEON
	db  95, 110 ; FLAREON
	db  85,  75 ; PORYGON
	db  90,  55 ; OMANYTE
	db 115,  70 ; OMASTAR
	db  55,  45 ; KABUTO
	db  65,  70 ; KABUTOPS
	db  60,  75 ; AERODACTYL
	db  65, 110 ; SNORLAX
	db  95, 125 ; ARTICUNO
	db 125,  90 ; ZAPDOS
	db 125,  85 ; MOLTRES
	db  50,  50 ; DRATINI
	db  70,  70 ; DRAGONAIR
	db 100, 100 ; DRAGONITE
	db 154,  90 ; MEWTWO
	db 100, 100 ; MEW
	assert_table_length NUM_POKEMON

; Set the active player mon's Special stats using the party's existing
; DVs and experience. Refresh the cached stored attack for old saves.
InitPlayerSplitSpecial::
	ld a, [wCurEnemyLevel]
	push af
	ld a, [wBattleMonLevel]
	ld [wCurEnemyLevel], a
	ld a, [wWhichPokemon]
	ld hl, wPartyMon1HPExp - 1
	ld bc, PARTYMON_STRUCT_LENGTH
	call AddNTimes
	ld b, 1
	ld c, STAT_SPLIT_SPCLATK
	call CalcStat
	push hl
	ld bc, MON_SPC - (MON_HP_EXP - 1)
	add hl, bc
	ldh a, [hMultiplicand + 1]
	ld [hli], a
	ld [wBattleMonSpecial], a
	ldh a, [hMultiplicand + 2]
	ld [hl], a
	ld [wBattleMonSpecial + 1], a
	pop hl
	ld b, 1
	ld c, STAT_SPLIT_SPCLDEF
	call CalcStat
	call StorePlayerSplitDefense
	pop af
	ld [wCurEnemyLevel], a
	ret

; Calculated after normal level-up stats. When transformed, only refresh
; the original party value used by critical hits.
RefreshPlayerSplitDefense::
	ld a, [wWhichPokemon]
	ld hl, wPartyMon1HPExp - 1
	ld bc, PARTYMON_STRUCT_LENGTH
	call AddNTimes
	ld b, 1
	ld c, STAT_SPLIT_SPCLDEF
	call CalcStat
	ldh a, [hMultiplicand + 1]
	ld [wPlayerMonCritSpclDef], a
	ldh a, [hMultiplicand + 2]
	ld [wPlayerMonCritSpclDef + 1], a
	ld a, [wPlayerBattleStatus3]
	bit TRANSFORMED, a
	ret nz
StorePlayerSplitDefense:
	ldh a, [hMultiplicand + 1]
	ld [wBattleMonSpclDef], a
	ld [wPlayerMonUnmodifiedSpclDef], a
	ld [wPlayerMonCritSpclDef], a
	ldh a, [hMultiplicand + 2]
	ld [wBattleMonSpclDef + 1], a
	ld [wPlayerMonUnmodifiedSpclDef + 1], a
	ld [wPlayerMonCritSpclDef + 1], a
	ret

; Wild and in-game trainer Pokémon use the original no-stat-EXP
; calculation with the battle struct's existing DVs.
InitEnemySplitDefense::
	ld hl, wEnemyMonHP
	ld b, 0
	ld c, STAT_SPLIT_SPCLDEF
	call CalcStat
	jr StoreEnemySplitDefense

; Link opponents use their actual party stat experience.
InitLinkEnemySplitSpecial::
	ld a, [wCurEnemyLevel]
	push af
	ld a, [wEnemyMonLevel]
	ld [wCurEnemyLevel], a
	ld a, [wWhichPokemon]
	ld hl, wEnemyMon1HPExp - 1
	ld bc, PARTYMON_STRUCT_LENGTH
	call AddNTimes
	ld b, 1
	ld c, STAT_SPLIT_SPCLATK
	call CalcStat
	push hl
	ld bc, MON_SPC - (MON_HP_EXP - 1)
	add hl, bc
	ldh a, [hMultiplicand + 1]
	ld [hli], a
	ld [wEnemyMonSpecial], a
	ldh a, [hMultiplicand + 2]
	ld [hl], a
	ld [wEnemyMonSpecial + 1], a
	pop hl
	ld b, 1
	ld c, STAT_SPLIT_SPCLDEF
	call CalcStat
	call StoreEnemySplitDefense
	pop af
	ld [wCurEnemyLevel], a
	ret
StoreEnemySplitDefense:
	ldh a, [hMultiplicand + 1]
	ld [wEnemyMonSpclDef], a
	ld [wEnemyMonUnmodifiedSpclDef], a
	ld [wEnemyMonCritSpclDef], a
	ldh a, [hMultiplicand + 2]
	ld [wEnemyMonSpclDef + 1], a
	ld [wEnemyMonUnmodifiedSpclDef + 1], a
	ld [wEnemyMonCritSpclDef + 1], a
	ret

ResetSplitSpecialDefense::
	ld hl, wPlayerMonUnmodifiedSpclDef
	ld de, wBattleMonSpclDef
	ld bc, 2
	call CopyData
	ld hl, wEnemyMonUnmodifiedSpclDef
	ld de, wEnemyMonSpclDef
	ld bc, 2
	jp CopyData

; Mirror Transform's copying of current and unmodified stats without
; replacing the original party values used by critical hits.
CopyTransformedSpecialDefense::
	ld hl, wEnemyMonSpclDef
	ld de, wBattleMonSpclDef
	call .copyByTurn
	ld hl, wEnemyMonUnmodifiedSpclDef
	ld de, wPlayerMonUnmodifiedSpclDef
.copyByTurn
	ldh a, [hWhoseTurn]
	and a
	jr z, .copy
	push hl
	ld h, d
	ld l, e
	pop de
.copy
	ld bc, 2
	jp CopyData

ResetPlayerSplitDefenseFromParty::
	ld hl, wPlayerMonCritSpclDef
	ld de, wBattleMonSpclDef
	ld bc, 2
	jp CopyData

; Recalculate both displayed Special stats from the loaded Pokémon.
; The stored stat cache may still contain the old Special value in a
; save made before the split. Do not modify the saved party/box record.
CalculateLoadedSplitSpecial::
	ld a, [wCurSpecies]
	push af
	ld a, [wCurEnemyLevel]
	push af
	ld a, [wLoadedMonSpecies]
	ld [wCurSpecies], a
	call GetMonHeader
	ld a, [wLoadedMonLevel]
	ld [wCurEnemyLevel], a
	ld hl, wLoadedMonHPExp - 1
	ld b, 1
	ld c, STAT_SPLIT_SPCLATK
	call CalcStat
	ldh a, [hMultiplicand + 1]
	ld [wLoadedMonSpecial], a
	ldh a, [hMultiplicand + 2]
	ld [wLoadedMonSpecial + 1], a
	ld b, 1
	ld c, STAT_SPLIT_SPCLDEF
	call CalcStat
	ldh a, [hMultiplicand + 1]
	ld [wLoadedMonSpclDef], a
	ldh a, [hMultiplicand + 2]
	ld [wLoadedMonSpclDef + 1], a
	pop af
	ld [wCurEnemyLevel], a
	pop af
	ld [wCurSpecies], a
	ret
