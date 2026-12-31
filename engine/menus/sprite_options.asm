DisplaySpriteOptions::
	hlcoord 0, 0
	lb bc, 16, 18
	call TextBoxBorder
	hlcoord 2, 1
	ld de, SpriteOptionsTitle
	call PlaceString
	hlcoord 2, 3
	ld de, FrontSpriteOptionText
	call PlaceString
	hlcoord 2, 7
	ld de, BackSpriteOptionText
	call PlaceString
	hlcoord 2, 14
	ld de, SpriteOptionsControls
	call PlaceString
	hlcoord 2, 15
	ld de, OptionMenuFirstPageText
	call PlaceString
	call NormalizeSpriteOptions
	ld a, [SpriteSetAvailability]
	bit BIT_HAS_VANILLA_FRONT, a
	jr nz, .checkBack
	hlcoord 2, 10
	ld de, MissingFrontSetText
	call PlaceString
.checkBack
	ld a, [SpriteSetAvailability]
	bit BIT_HAS_VANILLA_BACK, a
	jr nz, .checkGSFront
	hlcoord 2, 11
	ld de, MissingBackSetText
	call PlaceString
.checkGSFront
	ld a, [SpriteSetAvailability]
	bit BIT_HAS_GS_FRONT, a
	jr nz, .checkGSBack
	hlcoord 2, 12
	ld de, MissingGSFrontText
	call PlaceString
.checkGSBack
	ld a, [SpriteSetAvailability]
	bit BIT_HAS_GS_BACK, a
	jr nz, .start
	hlcoord 2, 13
	ld de, MissingGSBackText
	call PlaceString
.start
	ld a, 4
	ld [wTopMenuItemY], a
.draw
	ld a, [wSpriteOptions]
	and FRONT_SPRITE_MASK
	hlcoord 3, 4
	call .placeStyle
	ld a, [wSpriteOptions]
	and BACK_SPRITE_MASK
	rrca
	rrca
	cp 2 ; G/S back uses the fourth display name, not Green
	jr nz, .displayBack
	inc a
.displayBack
	hlcoord 3, 8
	call .placeStyle
	hlcoord 1, 4
	ld [hl], ' '
	hlcoord 1, 8
	ld [hl], ' '
	ld a, [wTopMenuItemY]
	cp 8
	jr z, .placeCursor
	hlcoord 1, 4
.placeCursor
	ld [hl], '▶'
.getJoypad
	call JoypadLowSensitivity
	ldh a, [hJoyPressed]
	bit B_PAD_SELECT, a
	jp nz, .pageOne
	ldh a, [hJoyFiltered]
	bit B_PAD_B, a
	jp nz, .exitOptions
	bit B_PAD_START, a
	jp nz, .exitOptions
	bit B_PAD_UP, a
	jp nz, .frontField
	bit B_PAD_DOWN, a
	jp nz, .backField
	ld b, a
	and PAD_LEFT | PAD_RIGHT
	jr z, .getJoypad
	ld a, [wTopMenuItemY]
	cp 8
	jr z, .changeBack
	ld a, [wSpriteOptions]
	and FRONT_SPRITE_MASK
	ld c, a
	bit B_PAD_LEFT, b
	jr nz, .frontLeft
.frontRight
	inc c
	ld a, c
	cp 4
	jr c, .checkFront
	ld c, 0
	jr .setFront
.frontLeft
	dec c
	ld a, c
	cp $ff
	jr nz, .checkFront
	ld c, FRONT_SPRITE_GS
.checkFront
	ld a, c
	call IsFrontStyleAvailable
	jr nz, .setFront
.skipUnavailable
	bit B_PAD_LEFT, b
	jr nz, .frontLeft
	jr .frontRight
.setFront
	ld a, [wSpriteOptions]
	and ~FRONT_SPRITE_MASK
	or c
	ld [wSpriteOptions], a
	jp .draw
.changeBack
	ld a, [wSpriteOptions]
	and BACK_SPRITE_MASK
	rrca
	rrca
	ld c, a
	bit B_PAD_LEFT, b
	jr nz, .backLeft
.backRight
	inc c
	ld a, c
	cp 3
	jr c, .checkBackStyle
	ld c, 0
	jr .setBack
.backLeft
	dec c
	ld a, c
	cp $ff
	jr nz, .checkBackStyle
	ld c, 2
.checkBackStyle
	ld a, c
	call IsBackStyleAvailable
	jr nz, .setBack
	bit B_PAD_LEFT, b
	jr nz, .backLeft
	jr .backRight
.setBack
	ld a, c
	add a
	add a
	ld c, a
	ld a, [wSpriteOptions]
	and ~BACK_SPRITE_MASK
	or c
	ld [wSpriteOptions], a
	jp .draw
.frontField
	ld a, 4
	jr .storeField
.backField
	ld a, 8
.storeField
	ld [wTopMenuItemY], a
	jp .draw
.placeStyle
	push hl
	ld hl, SpriteStyleNames
	add a
	ld e, a
	ld d, 0
	add hl, de
	ld a, [hli]
	ld d, [hl]
	ld e, a
	pop hl
	jp PlaceString
.pageOne
	and a
	ret
.exitOptions
	scf
	ret

SpriteOptionsTitle:
	db "POKéMON SPRITES@"
FrontSpriteOptionText:
	db "FRONT SPRITES@"
BackSpriteOptionText:
	db "BACK SPRITES@"
SpriteStyleNames:
	dw SpaceWorldOptionText, VanillaOptionText, GreenOptionText, GSOptionText
SpaceWorldOptionText:
	db "SPACEWORLD '97 @"
VanillaOptionText:
	db "VANILLA R/B    @"
GreenOptionText:
	db "GREEN          @"
GSOptionText:
	db "GOLD/SILVER    @"
MissingFrontSetText:
	db "R/B FRONT MISSING@"
MissingBackSetText:
	db "R/B BACK MISSING@"
MissingGSFrontText:
	db "G/S FRONT MISSING@"
MissingGSBackText:
	db "G/S BACK MISSING@"
SpriteOptionsControls:
	db "LEFT/RIGHT: SET@"
OptionMenuFirstPageText:
	db "SELECT: PAGE 1@"
