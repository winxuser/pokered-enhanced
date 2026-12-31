; The complete 4 KiB PAL_TRN payload, loaded once at SGB startup.
ASSERT SGB_MON_PALETTE_BASE + NUM_POKEMON <= SGB_SHINY_PALETTE_BASE
ASSERT SGB_SHINY_PALETTE_BASE + NUM_POKEMON <= SGB_PALETTE_COUNT
SGBPaletteLibrary::
	INCLUDE "data/sgb/sgb_base_palettes.asm"
	ASSERT @ - SGBPaletteLibrary == SGB_MON_PALETTE_BASE * 8
	INCLUDE "data/sgb/sgb_mon_palettes.asm"
	ASSERT @ - SGBPaletteLibrary == SGB_MAP_PALETTE_BASE * 8
	INCLUDE "data/sgb/sgb_location_palettes.asm"
	ASSERT @ - SGBPaletteLibrary == SGB_MAP_PALETTE_END * 8
	ds SGB_SHINY_PALETTE_BASE * 8 - (@ - SGBPaletteLibrary), 0
	INCLUDE "data/sgb/sgb_shiny_mon_palettes.asm"
	ASSERT @ - SGBPaletteLibrary == SGB_TRAINER_PALETTE_BASE * 8
	INCLUDE "data/sgb/sgb_trainer_palettes.asm"
	ASSERT SGBPlayerPortraitPalette - SGBPaletteLibrary == SGB_PLAYER_PORTRAIT_PALETTE * 8
	ASSERT SGB_TRAINER_PALETTE_BASE + NUM_TRAINERS == SGB_PLAYER_PORTRAIT_PALETTE
	ASSERT @ - SGBPaletteLibrary == SGB_UI_HP_GREEN * 8
	INCLUDE "data/sgb/sgb_ui_palettes.asm"
	ASSERT @ - SGBPaletteLibrary == (SGB_UI_DEX_FRAME + 1) * 8
	INCLUDE "data/sgb/sgb_mon_palette_variants.asm"
	ASSERT @ - SGBPaletteLibrary <= SGB_PALETTE_COUNT * 8
	ds SGB_PALETTE_COUNT * 8 - (@ - SGBPaletteLibrary), 0
	ASSERT @ - SGBPaletteLibrary == 256 tiles
SGBPaletteLibraryEnd::
