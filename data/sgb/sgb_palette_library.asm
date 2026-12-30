; The complete 4 KiB PAL_TRN payload, loaded once at SGB startup.
ASSERT SGB_MON_PALETTE_BASE + NUM_POKEMON <= SGB_SHINY_PALETTE_BASE
ASSERT SGB_SHINY_PALETTE_BASE + NUM_POKEMON <= SGB_PALETTE_COUNT
SGBPaletteLibrary:
	INCLUDE "data/sgb/sgb_base_palettes.asm"
	ASSERT @ - SGBPaletteLibrary == SGB_MON_PALETTE_BASE * 8
	INCLUDE "data/sgb/sgb_mon_palettes.asm"
	ds SGB_SHINY_PALETTE_BASE * 8 - (@ - SGBPaletteLibrary), 0
	INCLUDE "data/sgb/sgb_shiny_mon_palettes.asm"
	ds SGB_PALETTE_COUNT * 8 - (@ - SGBPaletteLibrary), 0
	ASSERT @ - SGBPaletteLibrary == 256 tiles
