; pal/blk packets
; SetPalFunctions indexes (see engine/gfx/palettes.asm)
	const_def
	const SET_PAL_BATTLE_BLACK         ; $00
	const SET_PAL_BATTLE               ; $01
	const SET_PAL_TOWN_MAP             ; $02
	const SET_PAL_STATUS_SCREEN        ; $03
	const SET_PAL_POKEDEX              ; $04
	const SET_PAL_SLOTS                ; $05
	const SET_PAL_TITLE_SCREEN         ; $06
	const SET_PAL_NIDORINO_INTRO       ; $07
	const SET_PAL_GENERIC              ; $08
	const SET_PAL_OVERWORLD            ; $09
	const SET_PAL_PARTY_MENU           ; $0A
	const SET_PAL_POKEMON_WHOLE_SCREEN ; $0B
	const SET_PAL_GAME_FREAK_INTRO     ; $0C
	const SET_PAL_TRAINER_CARD         ; $0D
	const SET_PAL_STATUS_SCREEN_MOVES  ; $0E

DEF SET_PAL_PARTY_MENU_HP_BARS EQU $fc
DEF SET_PAL_DEFAULT EQU $ff

; sgb palettes
; SuperPalettes indexes (see data/sgb/sgb_palettes.asm)
	const_def
	const PAL_ROUTE     ; $00
	const PAL_PALLET    ; $01
	const PAL_VIRIDIAN  ; $02
	const PAL_PEWTER    ; $03
	const PAL_CERULEAN  ; $04
	const PAL_LAVENDER  ; $05
	const PAL_VERMILION ; $06
	const PAL_CELADON   ; $07
	const PAL_FUCHSIA   ; $08
	const PAL_CINNABAR  ; $09
	const PAL_INDIGO    ; $0A
	const PAL_SAFFRON   ; $0B
	const PAL_TOWNMAP   ; $0C
	const PAL_LOGO1     ; $0D
	const PAL_LOGO2     ; $0E
	const PAL_0F        ; $0F
	const PAL_MEWMON    ; $10
	const PAL_BLUEMON   ; $11
	const PAL_REDMON    ; $12
	const PAL_CYANMON   ; $13
	const PAL_PURPLEMON ; $14
	const PAL_BROWNMON  ; $15
	const PAL_GREENMON  ; $16
	const PAL_PINKMON   ; $17
	const PAL_YELLOWMON ; $18
	const PAL_GRAYMON   ; $19
	const PAL_SLOTS1    ; $1A
	const PAL_SLOTS2    ; $1B
	const PAL_SLOTS3    ; $1C
	const PAL_SLOTS4    ; $1D
	const PAL_BLACK     ; $1E
	const PAL_GREENBAR  ; $1F
	const PAL_YELLOWBAR ; $20
	const PAL_REDBAR    ; $21
	const PAL_BADGE     ; $22
	const PAL_CAVE      ; $23
	const PAL_GAMEFREAK ; $24
	const PAL_ROUTE_MEADOW ; $25
	const PAL_ROUTE_ROCKY ; $26
	const PAL_ROUTE_COAST ; $27
	const PAL_FOREST ; $28
	const PAL_HOUSE ; $29
	const PAL_CENTER ; $2A
	const PAL_MART ; $2B
	const PAL_GYM ; $2C
	const PAL_LAB ; $2D
	const PAL_ICE_CAVE ; $2E
	const PAL_SHINY_GOLD
	const PAL_SHINY_GREEN
	const PAL_SHINY_BLUE
	const PAL_SHINY_PINK
	const PAL_SHINY_PURPLE
	const PAL_SHINY_RED
	const PAL_SHINY_DARK
	const PAL_SHINY_TEAL
	const PAL_SHINY_SILVER
	const PAL_SHINY_ORANGE
	const PAL_SHINY_CREAM
DEF NUM_SGB_PALS EQU const_value
DEF SGB_NO_SHINY_PALETTE EQU $ff
DEF SGB_MAP_PALETTE_DEFAULT EQU $ff
ASSERT NUM_SGB_PALS < SGB_MAP_PALETTE_DEFAULT

; PAL_SET addresses 512 system palettes; map overrides remain byte-sized.
DEF SGB_PALETTE_COUNT EQU $200
DEF SGB_MON_PALETTE_BASE EQU NUM_SGB_PALS
DEF SGB_SHINY_PALETTE_BASE EQU $100

; The second page also contains trainer portrait palettes, after shiny mons.
DEF SGB_TRAINER_PALETTE_BASE EQU $197
DEF SGB_PLAYER_PORTRAIT_PALETTE EQU $1c6

; Native SGB interface palettes (do not use these in the CGB path).
DEF SGB_UI_HP_GREEN EQU $1c7
DEF SGB_UI_HP_YELLOW EQU $1c8
DEF SGB_UI_HP_RED EQU $1c9
DEF SGB_UI_NEUTRAL EQU $1ca
DEF SGB_UI_BLUE EQU $1cb
DEF SGB_UI_TEAL EQU $1cc
DEF SGB_UI_DEX_FRAME EQU $1cd

; Byte-sized overworld IDs use the free range immediately after normal mons.
; $FF is reserved for SGB_MAP_PALETTE_DEFAULT; the cache stores ID + 1.
DEF SGB_MAP_PALETTE_BASE EQU $d1
	const_def SGB_MAP_PALETTE_BASE
	const PAL_MAP_PALLET
	const PAL_MAP_VIRIDIAN
	const PAL_MAP_PEWTER
	const PAL_MAP_CERULEAN
	const PAL_MAP_LAVENDER
	const PAL_MAP_VERMILION
	const PAL_MAP_CELADON
	const PAL_MAP_FUCHSIA
	const PAL_MAP_CINNABAR
	const PAL_MAP_INDIGO
	const PAL_MAP_SAFFRON
	const PAL_MAP_ROUTE_WOODLAND
	const PAL_MAP_ROUTE_RIVERSIDE
	const PAL_MAP_ROUTE_HILLS
	const PAL_MAP_ROUTE_CYCLE
	const PAL_MAP_ROUTE_OCEAN
	const PAL_MAP_GYM_EARTH
	const PAL_MAP_GYM_STONE
	const PAL_MAP_GYM_WATER
	const PAL_MAP_GYM_ELECTRIC
	const PAL_MAP_GYM_GRASS
	const PAL_MAP_GYM_POISON
	const PAL_MAP_GYM_FIRE
	const PAL_MAP_GYM_PSYCHIC
	const PAL_MAP_MT_MOON
	const PAL_MAP_ROCK_TUNNEL
	const PAL_MAP_DIGLETTS_CAVE
	const PAL_MAP_VICTORY_ROAD
	const PAL_MAP_CERULEAN_CAVE
	const PAL_MAP_POKEMON_TOWER
	const PAL_MAP_POWER_PLANT
	const PAL_MAP_MANSION
	const PAL_MAP_ROCKET_HIDEOUT
	const PAL_MAP_SILPH_CO
	const PAL_MAP_MUSEUM
	const PAL_MAP_SS_ANNE
	const PAL_MAP_UNDERGROUND
	const PAL_MAP_GAME_CORNER
	const PAL_MAP_DEPT_STORE
	const PAL_MAP_GATE
	const PAL_MAP_ELITE_ICE
	const PAL_MAP_ELITE_FIGHTING
	const PAL_MAP_ELITE_GHOST
	const PAL_MAP_ELITE_DRAGON
	const PAL_MAP_CHAMPION
DEF SGB_MAP_PALETTE_END EQU const_value ; exclusive
ASSERT SGB_MAP_PALETTE_END <= SGB_MAP_PALETTE_DEFAULT

; Additional shade ramps for early monochrome artwork. The low byte is
; reserved in the legacy selector; first-page location palettes are not used.
DEF SGB_LEGACY_PALETTE_BASE EQU $1ec
	const_def SGB_LEGACY_PALETTE_BASE
	const SGB_LEGACY_LEAF
	const SGB_LEGACY_BLOOM
	const SGB_LEGACY_BLUE
	const SGB_LEGACY_DEEP_BLUE
	const SGB_LEGACY_TEAL
	const SGB_LEGACY_LAVENDER
	const SGB_LEGACY_VIOLET
	const SGB_LEGACY_RED
	const SGB_LEGACY_ORANGE
	const SGB_LEGACY_GOLD
	const SGB_LEGACY_BROWN
	const SGB_LEGACY_CREAM
	const SGB_LEGACY_ROSE
	const SGB_LEGACY_SLATE
	const SGB_LEGACY_GHOST
	const SGB_LEGACY_OLIVE
	const SGB_LEGACY_CHARCOAL
	const SGB_LEGACY_SEAGREEN
	const SGB_LEGACY_WATER_SHELL
DEF SGB_LEGACY_PALETTE_END EQU const_value
ASSERT SGB_LEGACY_PALETTE_END <= SGB_PALETTE_COUNT
