; Generation II-compatible shininess: Defense, Speed and Special = 10,
; plus bit 1 of the Attack DV set. Preserve the original stored DVs.
; D = species, E = Attack/Defense, C = Speed/Special. Z = shiny.
IsShinyMon::
	ld a, d
	dec a
	cp NUM_POKEMON_INDEXES
	jr nc, .notShiny
	ld a, c
	cp $aa
	ret nz
	ld a, e
	and $2f
	cp $2a
	ret
.notShiny
	or 1
	ret

; An unused English font glyph, replaced only in shiny battle/summary UI.
DEF SHINY_STAR_TILE EQU $e9
LoadShinyStarTile:
	ldh a, [rLCDC]
	bit B_LCDC_ENABLE, a
	jr nz, .lcdOn
	ld hl, ShinyStarTile
	ld de, vFont tile (SHINY_STAR_TILE - $80)
	ld bc, TILE_1BPP_SIZE
	ld a, BANK(ShinyStarTile)
	jp FarCopyDataDouble
.lcdOn
	ld de, ShinyStarTile
	ld hl, vFont tile (SHINY_STAR_TILE - $80)
	lb bc, BANK(ShinyStarTile), 1
	jp CopyVideoDataDouble

; Original four-point sparkle, 8x8 1bpp.
ShinyStarTile:
	db %00010000
	db %00010000
	db %00111000
	db %11111110
	db %00111000
	db %00010000
	db %00010000
	db %00000000

; HL = marker tile in the already-cleared HUD or summary.
PrintShinyIndicator:
	call IsShinyMon
	ret nz
	push hl
	call LoadShinyStarTile
	pop hl
	ld [hl], SHINY_STAR_TILE
	ret

; Get a shiny palette only for SGB; return E = $ff to use the legacy
; palette path on other hardware, invalid species, or normal Pokémon.
GetPlayerShinyPalette::
	ld a, [wBattleMonSpecies]
	and a
	jr z, NoShinyPalette
	ld a, [wPlayerBattleStatus3]
	bit TRANSFORMED, a
	jr nz, NoShinyPalette
	call GetPlayerMonIdentity
	jr GetShinyPaletteFromIdentity

GetEnemyShinyPalette::
	ld a, [wEnemyBattleStatus3]
	bit TRANSFORMED, a
	jr nz, NoShinyPalette
	call GetEnemyMonIdentity
	jr GetShinyPaletteFromIdentity

GetSummaryShinyPalette::
	ld hl, wLoadedMon
	call GetMonIdentityFromStruct
GetShinyPaletteFromIdentity:
	ld a, [wOnCGB]
	and a
	jr nz, NoShinyPalette
	ld a, [wOnSGB]
	and a
	jr z, NoShinyPalette
	call IsShinyMon
	jr nz, NoShinyPalette
	ld a, d
	ld c, a
	ld b, 0
	ld hl, ShinyMonsterPalettes - 1
	add hl, bc
	ld e, [hl]
	ret
NoShinyPalette:
	ld e, SGB_NO_SHINY_PALETTE
	ret

SlideBattleAndPlayWildShiny::
	farcall SlidePlayerAndEnemySilhouettesOnScreen
	ld a, [wIsInBattle]
	cp WILD_BATTLE
	ret nz
	jr PlayEnemyShinyEntrance

PlayEnemyCryAndShiny::
	ld a, [wEnemyMonSpecies2]
	call PlayCry
PlayEnemyShinyEntrance:
	call GetEnemyMonIdentity
	call IsShinyMon
	ret nz
	ldh a, [hAutoBGTransferEnabled]
	push af
	call BeginShinySparkle
	hlcoord 11, 0
	call FlashShinyTile
	hlcoord 19, 5
	call FlashShinyTile
	jr EndShinySparkle

PlayPlayerCryAndShiny::
	ld a, [wCurPartySpecies]
	call PlayCry
	call GetPlayerMonIdentity
	call IsShinyMon
	ret nz
	ldh a, [hAutoBGTransferEnabled]
	push af
	call BeginShinySparkle
	hlcoord 0, 6
	call FlashShinyTile
	hlcoord 8, 10
	call FlashShinyTile
	jr EndShinySparkle

BeginShinySparkle:
	call LoadShinyStarTile
	ld a, SFX_TINK
	call PlaySound
	ld a, 1
	ldh [hAutoBGTransferEnabled], a
	ret

; Temporarily overlay the sparkle, restoring every tile before return.
FlashShinyTile:
	ld a, [hl]
	push af
	push hl
	ld [hl], SHINY_STAR_TILE
	ld c, 6
	call DelayFrames
	pop hl
	pop af
	ld [hl], a
	jp Delay3

EndShinySparkle:
	pop af
	ldh [hAutoBGTransferEnabled], a
	ret

INCLUDE "data/pokemon/shiny_palettes.asm"
