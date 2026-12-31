DisplaySpriteOptions::
	hlcoord 0, 0
	lb bc, 16, 18
	call TextBoxBorder
	hlcoord 2, 2
	ld de, SpriteOptionsTitle
	call PlaceString
	hlcoord 2, 4
	ld de, SpaceWorldOptionText
	call PlaceString
	hlcoord 2, 6
	ld de, VanillaOptionText
	call PlaceString
	hlcoord 2, 15
	ld de, OptionMenuFirstPageText
	call PlaceString
	call AlternateSpritesAvailable
	jr nz, .drawCursor
	ld hl, wOptions
	res BIT_VANILLA_SPRITES, [hl]
	hlcoord 2, 8
	ld de, MissingSpriteSetText
	call PlaceString
.drawCursor
	hlcoord 1, 4
	ld [hl], ' '
	hlcoord 1, 6
	ld [hl], ' '
	ld a, [wOptions]
	bit BIT_VANILLA_SPRITES, a
	jr nz, .placeCursor
	hlcoord 1, 4
.placeCursor
	ld [hl], '▶'
.getJoypad
	call JoypadLowSensitivity
	ldh a, [hJoyPressed]
	bit B_PAD_SELECT, a
	jr nz, .pageOne
	ldh a, [hJoyFiltered]
	bit B_PAD_B, a
	jr nz, .exitOptions
	bit B_PAD_START, a
	jr nz, .exitOptions
	ld b, a
	and PAD_UP | PAD_LEFT
	jr nz, .spaceWorld
	ld a, b
	and PAD_DOWN | PAD_RIGHT
	jr z, .getJoypad
	call AlternateSpritesAvailable
	jr z, .getJoypad
	ld hl, wOptions
	set BIT_VANILLA_SPRITES, [hl]
	jr .drawCursor
.spaceWorld
	ld hl, wOptions
	res BIT_VANILLA_SPRITES, [hl]
	jr .drawCursor
.pageOne
	and a
	ret
.exitOptions
	scf
	ret

SpriteOptionsTitle:
	db "POKéMON SPRITES@"
SpaceWorldOptionText:
	db "SPACEWORLD '97@"
VanillaOptionText:
	db "VANILLA R/B@"
MissingSpriteSetText:
	db "SET NOT LOADED@"
OptionMenuFirstPageText:
	db "SELECT: PAGE 1@"

