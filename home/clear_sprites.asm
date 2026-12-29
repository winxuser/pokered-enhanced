ClearSprites::
	xor a
	ld hl, wShadowOAM
	assert (wShadowOAMEnd - wShadowOAM) % OBJ_SIZE == 0
	ld b, (wShadowOAMEnd - wShadowOAM) / OBJ_SIZE
.loop
REPT OBJ_SIZE
	ld [hli], a
ENDR
	dec b
	jr nz, .loop
	ret

HideSprites::
	ld a, SCREEN_HEIGHT_PX + OAM_Y_OFS
	ld hl, wShadowOAMSprite00YCoord
	ld de, OBJ_SIZE
	ld b, OAM_COUNT
.loop
	ld [hl], a
	add hl, de
	dec b
	jr nz, .loop
	ret
