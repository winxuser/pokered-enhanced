; Returns NZ if all alternate graphics were supplied at build time.
AlternateSpritesAvailable::
	ld a, [AlternateSpriteSetAvailable]
	and a
	ret

; HL = offset to front/back pointer in wMonHeader.
; Returns carry, D = picture bank and sets wSpriteInputPtr on success.
; Invalid species and special pictures fall back to the original loader.
GetAlternateMonPic::
	call AlternateSpritesAvailable
	ret z
	ld a, [wCurPartySpecies]
	dec a
	cp NUM_POKEMON_INDEXES
	ret nc
	ld e, a
	ld d, 0
	ld a, l
	cp wMonHBackSprite - wMonHeader
	ld hl, AlternateSpriteTable
	jr nz, .front
	inc hl
	inc hl
	inc hl
.front
	; six-byte row (bank + pointer for each picture)
	REPT 6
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
