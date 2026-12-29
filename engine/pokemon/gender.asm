; D = internal species ID, E = packed Attack/Defense DVs,
; C = packed Speed/Special DVs.
; Returns E = MON_GENDER_*; preserves D. No persistent data is changed.
; Return genderless for invalid species and glitch slots.
GetMonGender::
	; For potential shiny spreads, swap Attack DV bits 0 and 1 before
	; calculating gender. This is a permutation of the 16 Attack DVs.
	; Each even female threshold includes exactly half shiny-compatible
	; Attack DVs, preserving the female fraction among shinies and
	; non-shinies. Actual DVs and stats are not modified.
	ld a, c
	cp $aa
	jr nz, .lookup
	ld a, e
	and $f
	cp 10
	jr nz, .lookup
	ld a, e
	and $30
	cp $10
	jr z, .swap
	cp $20
	jr nz, .lookup
.swap
	ld a, e
	xor $30
	ld e, a
.lookup
	ld a, d
	dec a
	cp NUM_POKEMON_INDEXES
	jr nc, .unknown
	ld c, a
	ld b, 0
	ld hl, GenderRatios
	add hl, bc
	ld a, [hl]
	cp GENDER_RATIO_UNKNOWN
	jr z, .unknown
	ld b, a
	ld a, e
	swap a
	and $f
	cp b ; Attack DV < female threshold
	ld e, MON_GENDER_FEMALE
	ret c
	ld e, MON_GENDER_MALE
	ret
.unknown
	ld e, MON_GENDER_UNKNOWN
	ret

; HL = party/box Pokémon struct. Read the original species and DVs.
GetGenderFromMonStruct:
	ld d, [hl]
	ld bc, MON_DVS
	add hl, bc
	ld e, [hl]
	inc hl
	ld c, [hl]
	jp GetMonGender

; HL = tilemap destination; E = MON_GENDER_*.
PrintMonGender:
	ld a, e
	cp MON_GENDER_MALE
	ld a, '♂'
	jr z, .write
	ld a, e
	cp MON_GENDER_FEMALE
	ld a, '♀'
	jr z, .write
	ld a, ' '
.write
	ld [hl], a
	ret

; These wrappers keep the Battle Core call sites the same size.
; The original Pokémon's identity is retained during Transform.
PlacePlayerHUDTilesWithGender::
	farcall PlacePlayerHUDTiles
	ld e, MON_GENDER_UNKNOWN
	ld a, [wPlayerMonNumber]
	cp PARTY_LENGTH
	jr nc, .draw
	ld hl, wPartyMon1
	ld bc, PARTYMON_STRUCT_LENGTH
	call AddNTimes
	call GetGenderFromMonStruct
.draw
	hlcoord 11, 8
	jp PrintMonGender

PlaceEnemyHUDTilesWithGender::
	farcall PlaceEnemyHUDTiles
	ld e, MON_GENDER_UNKNOWN
	ld a, [wIsInBattle]
	cp WILD_BATTLE
	jr nz, .checkLink
	; Unidentified ghosts must not reveal their species' gender.
	ld hl, wEnemyMonNick
	ld de, .ghostName
	ld b, 6
.ghostLoop
	ld a, [de]
	cp [hl]
	jr nz, .activeEnemy
	inc de
	inc hl
	dec b
	jr nz, .ghostLoop
	ld e, MON_GENDER_UNKNOWN
	jr .draw
.checkLink
	ld a, [wLinkState]
	cp LINK_STATE_BATTLING
	jr nz, .activeEnemy
	ld a, [wEnemyMonPartyPos]
	cp PARTY_LENGTH
	jr nc, .draw
	ld hl, wEnemyMon1
	ld bc, PARTYMON_STRUCT_LENGTH
	call AddNTimes
	call GetGenderFromMonStruct
	jr .draw
.activeEnemy
	ld a, [wEnemyMonSpecies2]
	ld d, a
	ld hl, wEnemyMonDVs
	ld a, [wEnemyBattleStatus3]
	bit TRANSFORMED, a
	jr z, .getDVs
	ld hl, wTransformedEnemyMonOriginalDVs
.getDVs
	ld e, [hl]
	inc hl
	ld c, [hl]
	call GetMonGender
.draw
	hlcoord 2, 1
	jp PrintMonGender
.ghostName
	db "GHOST@"

DrawSummaryGender::
	ld hl, wLoadedMon
	call GetGenderFromMonStruct
	hlcoord 11, 2
	jp PrintMonGender

INCLUDE "data/pokemon/gender_ratios.asm"
