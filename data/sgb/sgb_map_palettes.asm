; Map-specific SGB palette overrides. First matching entry wins.
; Leave a map out to use the original tileset/location-based fallback.
; Keep the list terminated with LAST_MAP (not a valid current map ID).
MACRO sgb_map_palette
	assert \1 < NUM_MAPS
	assert \2 < NUM_SGB_PALS
	db \1, \2
ENDM

MapSGBPaletteOverrides:
	; Routes
	sgb_map_palette ROUTE_1, PAL_ROUTE_MEADOW
	sgb_map_palette ROUTE_2, PAL_ROUTE_MEADOW
	sgb_map_palette ROUTE_3, PAL_ROUTE_ROCKY
	sgb_map_palette ROUTE_4, PAL_ROUTE_ROCKY
	sgb_map_palette ROUTE_5, PAL_ROUTE_MEADOW
	sgb_map_palette ROUTE_6, PAL_ROUTE_MEADOW
	sgb_map_palette ROUTE_7, PAL_ROUTE_MEADOW
	sgb_map_palette ROUTE_8, PAL_ROUTE_MEADOW
	sgb_map_palette ROUTE_9, PAL_ROUTE_ROCKY
	sgb_map_palette ROUTE_10, PAL_ROUTE_ROCKY
	sgb_map_palette ROUTE_11, PAL_ROUTE_MEADOW
	sgb_map_palette ROUTE_12, PAL_ROUTE_COAST
	sgb_map_palette ROUTE_13, PAL_ROUTE_COAST
	sgb_map_palette ROUTE_14, PAL_ROUTE_MEADOW
	sgb_map_palette ROUTE_15, PAL_ROUTE_MEADOW
	sgb_map_palette ROUTE_16, PAL_ROUTE_MEADOW
	sgb_map_palette ROUTE_17, PAL_ROUTE_MEADOW
	sgb_map_palette ROUTE_18, PAL_ROUTE_MEADOW
	sgb_map_palette ROUTE_19, PAL_ROUTE_COAST
	sgb_map_palette ROUTE_20, PAL_ROUTE_COAST
	sgb_map_palette ROUTE_21, PAL_ROUTE_COAST
	sgb_map_palette ROUTE_22, PAL_ROUTE_MEADOW
	sgb_map_palette ROUTE_23, PAL_ROUTE_ROCKY
	sgb_map_palette ROUTE_24, PAL_ROUTE_COAST
	sgb_map_palette ROUTE_25, PAL_ROUTE_COAST

	; Forest and caves
	sgb_map_palette VIRIDIAN_FOREST, PAL_FOREST
	sgb_map_palette MT_MOON_1F, PAL_CAVE
	sgb_map_palette MT_MOON_B1F, PAL_CAVE
	sgb_map_palette MT_MOON_B2F, PAL_CAVE
	sgb_map_palette ROCK_TUNNEL_1F, PAL_CAVE
	sgb_map_palette VICTORY_ROAD_1F, PAL_CAVE
	sgb_map_palette SEAFOAM_ISLANDS_B1F, PAL_ICE_CAVE
	sgb_map_palette SEAFOAM_ISLANDS_B2F, PAL_ICE_CAVE
	sgb_map_palette SEAFOAM_ISLANDS_B3F, PAL_ICE_CAVE
	sgb_map_palette SEAFOAM_ISLANDS_B4F, PAL_ICE_CAVE
	sgb_map_palette SEAFOAM_ISLANDS_1F, PAL_ICE_CAVE
	sgb_map_palette VICTORY_ROAD_2F, PAL_CAVE
	sgb_map_palette DIGLETTS_CAVE, PAL_CAVE
	sgb_map_palette VICTORY_ROAD_3F, PAL_CAVE
	sgb_map_palette CERULEAN_CAVE_2F, PAL_CAVE
	sgb_map_palette CERULEAN_CAVE_B1F, PAL_CAVE
	sgb_map_palette CERULEAN_CAVE_1F, PAL_CAVE
	sgb_map_palette ROCK_TUNNEL_B1F, PAL_CAVE

	; Buildings
	sgb_map_palette REDS_HOUSE_1F, PAL_HOUSE
	sgb_map_palette REDS_HOUSE_2F, PAL_HOUSE
	sgb_map_palette BLUES_HOUSE, PAL_HOUSE
	sgb_map_palette OAKS_LAB, PAL_LAB
	sgb_map_palette VIRIDIAN_POKECENTER, PAL_CENTER
	sgb_map_palette VIRIDIAN_MART, PAL_MART
	sgb_map_palette VIRIDIAN_SCHOOL_HOUSE, PAL_HOUSE
	sgb_map_palette VIRIDIAN_NICKNAME_HOUSE, PAL_HOUSE
	sgb_map_palette VIRIDIAN_GYM, PAL_GYM
	sgb_map_palette ROUTE_2_TRADE_HOUSE, PAL_HOUSE
	sgb_map_palette PEWTER_GYM, PAL_GYM
	sgb_map_palette PEWTER_NIDORAN_HOUSE, PAL_HOUSE
	sgb_map_palette PEWTER_MART, PAL_MART
	sgb_map_palette PEWTER_SPEECH_HOUSE, PAL_HOUSE
	sgb_map_palette PEWTER_POKECENTER, PAL_CENTER
	sgb_map_palette CERULEAN_TRASHED_HOUSE, PAL_HOUSE
	sgb_map_palette CERULEAN_TRADE_HOUSE, PAL_HOUSE
	sgb_map_palette CERULEAN_POKECENTER, PAL_CENTER
	sgb_map_palette CERULEAN_GYM, PAL_GYM
	sgb_map_palette CERULEAN_MART, PAL_MART
	sgb_map_palette MT_MOON_POKECENTER, PAL_CENTER
	sgb_map_palette CERULEAN_TRASHED_HOUSE_COPY, PAL_HOUSE
	sgb_map_palette ROCK_TUNNEL_POKECENTER, PAL_CENTER
	sgb_map_palette BILLS_HOUSE, PAL_HOUSE
	sgb_map_palette VERMILION_POKECENTER, PAL_CENTER
	sgb_map_palette VERMILION_MART, PAL_MART
	sgb_map_palette VERMILION_GYM, PAL_GYM
	sgb_map_palette VERMILION_PIDGEY_HOUSE, PAL_HOUSE
	sgb_map_palette CELADON_MANSION_ROOF_HOUSE, PAL_HOUSE
	sgb_map_palette CELADON_POKECENTER, PAL_CENTER
	sgb_map_palette CELADON_GYM, PAL_GYM
	sgb_map_palette CELADON_CHIEF_HOUSE, PAL_HOUSE
	sgb_map_palette LAVENDER_POKECENTER, PAL_CENTER
	sgb_map_palette MR_FUJIS_HOUSE, PAL_HOUSE
	sgb_map_palette LAVENDER_MART, PAL_MART
	sgb_map_palette LAVENDER_CUBONE_HOUSE, PAL_HOUSE
	sgb_map_palette FUCHSIA_MART, PAL_MART
	sgb_map_palette FUCHSIA_BILLS_GRANDPAS_HOUSE, PAL_HOUSE
	sgb_map_palette FUCHSIA_POKECENTER, PAL_CENTER
	sgb_map_palette WARDENS_HOUSE, PAL_HOUSE
	sgb_map_palette FUCHSIA_GYM, PAL_GYM
	sgb_map_palette VERMILION_OLD_ROD_HOUSE, PAL_HOUSE
	sgb_map_palette FUCHSIA_GOOD_ROD_HOUSE, PAL_HOUSE
	sgb_map_palette CINNABAR_GYM, PAL_GYM
	sgb_map_palette CINNABAR_POKECENTER, PAL_CENTER
	sgb_map_palette CINNABAR_MART, PAL_MART
	sgb_map_palette COPYCATS_HOUSE_1F, PAL_HOUSE
	sgb_map_palette COPYCATS_HOUSE_2F, PAL_HOUSE
	sgb_map_palette SAFFRON_GYM, PAL_GYM
	sgb_map_palette SAFFRON_PIDGEY_HOUSE, PAL_HOUSE
	sgb_map_palette SAFFRON_MART, PAL_MART
	sgb_map_palette SAFFRON_POKECENTER, PAL_CENTER
	sgb_map_palette MR_PSYCHICS_HOUSE, PAL_HOUSE
	sgb_map_palette ROUTE_16_FLY_HOUSE, PAL_HOUSE
	sgb_map_palette ROUTE_12_SUPER_ROD_HOUSE, PAL_HOUSE
	sgb_map_palette VERMILION_TRADE_HOUSE, PAL_HOUSE
	sgb_map_palette SAFARI_ZONE_CENTER_REST_HOUSE, PAL_HOUSE
	sgb_map_palette SAFARI_ZONE_WEST_REST_HOUSE, PAL_HOUSE
	sgb_map_palette SAFARI_ZONE_EAST_REST_HOUSE, PAL_HOUSE
	sgb_map_palette SAFARI_ZONE_NORTH_REST_HOUSE, PAL_HOUSE
	sgb_map_palette NAME_RATERS_HOUSE, PAL_HOUSE
	sgb_map_palette CERULEAN_BADGE_HOUSE, PAL_HOUSE
	db LAST_MAP
