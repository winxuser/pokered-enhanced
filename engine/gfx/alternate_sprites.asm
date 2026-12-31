; Migrate the old combined Vanilla flag and discard unavailable preferences.
NormalizeSpriteOptions::
	ld hl, wOptions
	bit BIT_LEGACY_VANILLA_SPRITES, [hl]
	jr z, .check
	res BIT_LEGACY_VANILLA_SPRITES, [hl]
	ld a, FRONT_SPRITE_VANILLA | BACK_SPRITE_VANILLA
	ld [wSpriteOptions], a
.check
	ld hl, wSpriteOptions
	ld a, [hl]
	and SPRITE_OPTIONS_MASK
	ld [hl], a
	and FRONT_SPRITE_MASK
	call IsFrontStyleAvailable
	jr nz, .back
	ld a, [hl]
	and ~FRONT_SPRITE_MASK
	ld [hl], a
.back
	ld a, [hl]
	and BACK_SPRITE_MASK
	rrca
	rrca
	call IsBackStyleAvailable
	ret nz
	ld a, [hl]
	and ~BACK_SPRITE_MASK
	ld [hl], a
	ret

; A = style index, NZ if selectable. Preserve BC and HL.
IsFrontStyleAvailable::
	and a
	jr z, .default
	cp FRONT_SPRITE_VANILLA
	jr z, .vanilla
	cp FRONT_SPRITE_GREEN
	jr z, .green
	ld a, [SpriteSetAvailability]
	and 1 << BIT_HAS_GS_FRONT
	ret
.green
	ld a, [SpriteSetAvailability]
	and 1 << BIT_HAS_GREEN_FRONT
	ret
.vanilla
	ld a, [SpriteSetAvailability]
	and 1 << BIT_HAS_VANILLA_FRONT
	ret
.default
	inc a
	ret

IsBackStyleAvailable::
	and a
	jr z, .default
	cp 1
	jr z, .vanilla
	cp 2
	jr nz, .invalid
	ld a, [SpriteSetAvailability]
	and 1 << BIT_HAS_GS_BACK
	ret
.vanilla
	ld a, [SpriteSetAvailability]
	and 1 << BIT_HAS_VANILLA_BACK
	ret
.invalid
	xor a
	ret
.default
	inc a
	ret

; HL = offset to front/back pointer in wMonHeader.
; Returns carry, D = picture bank and sets wSpriteInputPtr on success.
; Table: R/B front, R/B back, Green front, G/S front, G/S back.
GetAlternateMonPic::
	ld a, [wSpriteOptions]
	ld b, a
	ld a, l
	cp wMonHBackSprite - wMonHeader
	jr z, .back
	ld a, b
	and FRONT_SPRITE_MASK
	ret z
	ld hl, AlternateSpriteTable
	cp FRONT_SPRITE_VANILLA
	jr z, .species
	ld hl, AlternateSpriteTable + 6
	cp FRONT_SPRITE_GREEN
	jr z, .species
	ld hl, AlternateSpriteTable + 9
	jr .species
.back
	ld a, b
	and BACK_SPRITE_MASK
	ret z
	ld hl, AlternateSpriteTable + 3
	cp BACK_SPRITE_VANILLA
	jr z, .species
	ld hl, AlternateSpriteTable + 12
	cp BACK_SPRITE_GS
	jr nz, .invalid
.species
	ld a, [wCurPartySpecies]
	dec a
	cp NUM_POKEMON_INDEXES
	ret nc
	ld e, a
	ld d, 0
	REPT 15
		add hl, de
	ENDR
	ld a, [hli]
	and a
	ret z
	ld d, a
	ld a, [hli]
	ld [wSpriteInputPtr], a
	ld a, [hl]
	ld [wSpriteInputPtr + 1], a
	scf
	ret
.invalid
	and a
	ret
