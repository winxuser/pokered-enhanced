; The battle engine uses species zero for a trainer portrait, both at
; the start of battle and when the defeated trainer scrolls back in.
; Override only the corresponding PAL_SET word on native SGB hardware.
ApplySGBBattleTrainerPalettes::
	ld a, [wOnCGB]
	and a
	ret nz
	ld a, [wOnSGB]
	and a
	ret z
	ld a, [wIsInBattle]
	cp WILD_BATTLE
	jr z, .player
	cp TRAINER_BATTLE
	ret nz
.player
	ld a, [wBattleMonSpecies]
	and a
	jr nz, .enemy
	ld hl, wPalPacket + 5
	ld [hl], LOW(SGB_PLAYER_PORTRAIT_PALETTE)
	inc hl
	ld [hl], HIGH(SGB_PLAYER_PORTRAIT_PALETTE)
.enemy
	ld a, [wIsInBattle]
	cp TRAINER_BATTLE
	ret nz
	ld a, [wEnemyMonSpecies2]
	and a
	ret nz
	ld a, [wLinkState]
	cp LINK_STATE_BATTLING
	jr nz, .trainerClass
	; A linked opponent uses the same player front portrait.
	ld a, LOW(SGB_PLAYER_PORTRAIT_PALETTE)
	ld b, HIGH(SGB_PLAYER_PORTRAIT_PALETTE)
	jr .apply
.trainerClass
	ld a, [wTrainerClass]
	dec a
	cp NUM_TRAINERS
	ret nc ; invalid/zero class: keep the legacy colour
	add LOW(SGB_TRAINER_PALETTE_BASE)
	ld b, HIGH(SGB_TRAINER_PALETTE_BASE)
.apply
	ld hl, wPalPacket + 7
	ld [hli], a
	ld [hl], b
	ret
