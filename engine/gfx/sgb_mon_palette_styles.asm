; Select per-artwork palette variants from the unused SGB system palette slots.
; The existing PAL_SET packet format and count remain unchanged.
DEF SGB_STYLE_SW_FRONT EQU 1 << 0
DEF SGB_STYLE_SW_BACK EQU 1 << 1
DEF SGB_STYLE_RB_FRONT EQU 1 << 2
DEF SGB_STYLE_RB_BACK EQU 1 << 3
DEF SGB_STYLE_GREEN_FRONT EQU 1 << 4
DEF SGB_STYLE_GS_FRONT EQU 1 << 5
DEF SGB_STYLE_GS_BACK EQU 1 << 6
DEF SGB_STYLE_GS_BOTH EQU SGB_STYLE_GS_FRONT | SGB_STYLE_GS_BACK

; HL points to a 16-bit palette word in wPalPacket.
SelectSGBFrontPalette:
	ld a, [wSpriteOptions]
	and FRONT_SPRITE_MASK
	ld e, a
	ld d, 0
	push hl
	ld hl, .styleMasks
	add hl, de
	ld a, [hl]
	pop hl
	jr SelectSGBMonPaletteVariant
.styleMasks
	db SGB_STYLE_SW_FRONT, SGB_STYLE_RB_FRONT, SGB_STYLE_GREEN_FRONT, SGB_STYLE_GS_FRONT

SelectSGBBackPalette:
	ld a, [wSpriteOptions]
	and BACK_SPRITE_MASK
	rrca
	rrca
	ld e, a
	ld d, 0
	push hl
	ld hl, .styleMasks
	add hl, de
	ld a, [hl]
	pop hl
	jr SelectSGBMonPaletteVariant
.styleMasks
	db SGB_STYLE_SW_BACK, SGB_STYLE_RB_BACK, SGB_STYLE_GS_BACK, SGB_STYLE_SW_BACK

; A = style mask, HL = palette word. Legacy IDs, trainer portraits,
; interface colours, and transformed Pokémon (legacy grey) are untouched.
SelectSGBMonPaletteVariant:
	ld c, a
	ld a, [hli]
	ld e, a
	ld a, [hld]
	ld d, a
	and a
	jr z, .normal
	cp HIGH(SGB_SHINY_PALETTE_BASE)
	ret nz
	ld a, e
	jr .species
.normal
	ld a, e
	sub SGB_MON_PALETTE_BASE
	ret c
.species
	cp NUM_POKEMON
	ret nc
	inc a
	ld b, a ; Pokédex number
	push hl
	ld hl, SGBMonStyleVariants
.loop
	ld a, [hli]
	and a
	jr z, .done
	cp b
	jr z, .match
	inc hl
	inc hl
	jr .loop
.match
	ld a, [hli]
	and c
	jr z, .done
	ld a, [hl]
	add d ; adjacent normal / shiny palette indices
	pop hl
	ld [hli], a
	ld [hl], HIGH(SGB_PALETTE_COUNT - 1)
	ret
.done
	pop hl
	; Gold/Silver retains its original species colours. Earlier artwork
	; uses the legacy shade ramps unless an art-specific variant matched.
	ld a, c
	and SGB_STYLE_GS_BOTH
	ret nz
	ld a, b
	dec a
	ld e, a
	ld a, d
	ld d, 0
	push hl
	ld hl, SGBLegacyMonPalettes
	add hl, de
	add hl, de
	and a
	jr z, .readLegacy
	inc hl
.readLegacy
	ld a, [hl]
	pop hl
	and a
	ret z ; use the existing species palette
	ld [hli], a
	cp LOW(SGB_LEGACY_PALETTE_BASE)
	ld a, 0
	jr c, .writePage
	inc a
.writePage
	ld [hl], a
	ret

MACRO sgb_style_variant
	db \1, \2
	db LOW((\3 - SGBPaletteLibrary) / 8)
	ASSERT (\3 - SGBPaletteLibrary) / 8 >= SGB_UI_DEX_FRAME + 1
	ASSERT (\3 - SGBPaletteLibrary) / 8 + 1 < SGB_PALETTE_COUNT
ENDM

SGBMonStyleVariants:
	sgb_style_variant DEX_IVYSAUR, SGB_STYLE_GS_BOTH, SGBVariantIvysaur
	sgb_style_variant DEX_VENUSAUR, SGB_STYLE_GS_BOTH, SGBVariantVenusaur
	sgb_style_variant DEX_CHARIZARD, SGB_STYLE_GS_FRONT, SGBVariantCharizard
	sgb_style_variant DEX_SQUIRTLE, SGB_STYLE_GS_BOTH, SGBVariantSquirtle
	sgb_style_variant DEX_BLASTOISE, SGB_STYLE_GS_BOTH, SGBVariantBlastoise
	sgb_style_variant DEX_NIDOQUEEN, SGB_STYLE_GS_BOTH, SGBVariantNidoqueen
	sgb_style_variant DEX_ZUBAT, SGB_STYLE_GS_BOTH, SGBVariantZubat
	sgb_style_variant DEX_GLOOM, SGB_STYLE_GS_BOTH, SGBVariantGloom
	sgb_style_variant DEX_WEEPINBELL, SGB_STYLE_SW_BACK, SGBVariantWeepinbell
	sgb_style_variant DEX_VICTREEBEL, SGB_STYLE_SW_BACK, SGBVariantVictreebel
	sgb_style_variant DEX_GYARADOS, SGB_STYLE_GREEN_FRONT | SGB_STYLE_GS_BOTH, SGBVariantGyarados
	sgb_style_variant DEX_LAPRAS, SGB_STYLE_GS_BOTH, SGBVariantLapras
	sgb_style_variant DEX_OMANYTE, SGB_STYLE_SW_FRONT | SGB_STYLE_RB_FRONT | SGB_STYLE_RB_BACK | SGB_STYLE_GREEN_FRONT, SGBVariantOmanyte
	sgb_style_variant DEX_OMASTAR, SGB_STYLE_SW_FRONT | SGB_STYLE_RB_FRONT | SGB_STYLE_GREEN_FRONT, SGBVariantOmastar
	sgb_style_variant DEX_DRAGONITE, SGB_STYLE_GS_FRONT, SGBVariantDragonite
	db 0

INCLUDE "data/sgb/sgb_legacy_mon_palettes.asm"
