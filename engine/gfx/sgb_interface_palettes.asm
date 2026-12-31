; Native SGB only. Return NZ on real SGB, Z otherwise.
IsNativeSGB:
	ld a, [wOnCGB]
	and a
	jr z, .checkSGB
	xor a
	ret
.checkSGB
	ld a, [wOnSGB]
	and a
	ret

; Change only the existing PAL_SET payload and select the new attributes.
; No added packets in battle (the previous layout also used two packets).
ApplySGBBattlePalettes::
	ld de, BlkPacket_Battle
	call IsNativeSGB
	ret z
	call ApplySGBBattleTrainerPalettes
	ld hl, wPalPacket + 5
	call SelectSGBBackPalette
	ld hl, wPalPacket + 7
	call SelectSGBFrontPalette
	ld hl, wPalPacket + 1
	ld a, [wPlayerHPBarColor]
	call WriteSGBHPBarPalette
	ld a, [wEnemyHPBarColor]
	call WriteSGBHPBarPalette
	ld de, BlkPacket_SGBBattle
	ret

ApplySGBStatusPalettes::
	ld de, BlkPacket_StatusScreen
	call IsNativeSGB
	ret z
	ld hl, wPalPacket + 3
	call SelectSGBFrontPalette
	ld hl, wPalPacket + 1
	ld a, [wStatusScreenHPBarColor]
	call WriteSGBHPBarPalette
	ld hl, wPalPacket + 5
	ld de, SGB_UI_BLUE
	call WriteSGBInterfacePalette
	ld de, SGB_UI_TEAL
	call WriteSGBInterfacePalette
	ld de, BlkPacket_SGBStatus
	ret

ApplySGBPokedexPalettes::
	ld de, BlkPacket_Pokedex
	call IsNativeSGB
	ret z
	ld hl, wPalPacket + 3
	call SelectSGBFrontPalette
	ld hl, wPalPacket + 1
	ld de, SGB_UI_DEX_FRAME
	call WriteSGBInterfacePalette
	ld hl, wPalPacket + 5
	ld de, SGB_UI_BLUE
	call WriteSGBInterfacePalette
	ld de, SGB_UI_NEUTRAL
	call WriteSGBInterfacePalette
	ld de, BlkPacket_SGBPokedex
	ret

; HL advances to the next palette word.
WriteSGBHPBarPalette:
	cp HP_BAR_RED + 1
	jr c, .valid
	xor a
.valid
	add LOW(SGB_UI_HP_GREEN)
	ld [hli], a
	ld a, HIGH(SGB_UI_HP_GREEN)
	ld [hli], a
	ret

WriteSGBInterfacePalette:
	ld a, e
	ld [hli], a
	ld a, d
	ld [hli], a
	ret

ApplySGBWholeScreenFrontPalette::
	call IsNativeSGB
	ret z
	ld hl, wPalPacket + 1
	jp SelectSGBFrontPalette

ApplySGBWholeScreenBackPalette::
	call IsNativeSGB
	ret z
	ld hl, wPalPacket + 1
	jp SelectSGBBackPalette
