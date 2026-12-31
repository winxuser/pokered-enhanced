; Extra art-specific normal/shiny pairs. Keep colour 0 shared with the
; base library. Adjacent entries allow the same selector for shinies.
; These occupy previously unused PAL_TRN system palette slots.
SGBVariantIvysaur:
	RGB 31,30,28, 12,24,18, 29,16,21, 03,04,05
	RGB 31,30,28, 16,25,10, 29,25,08, 03,04,05
SGBVariantVenusaur:
	RGB 31,30,28, 10,23,16, 31,18,21, 03,04,05
	RGB 31,30,28, 14,23,08, 30,26,09, 03,04,05
SGBVariantCharizard:
	RGB 31,30,28, 31,22,11, 08,18,20, 03,04,05
	RGB 31,30,28, 11,12,15, 25,08,08, 03,04,05
SGBVariantSquirtle:
	RGB 31,30,28, 28,23,14, 11,19,28, 03,04,05
	RGB 31,30,28, 26,24,13, 09,20,19, 03,04,05
SGBVariantBlastoise:
	RGB 31,30,28, 27,23,15, 08,15,25, 03,04,05
	RGB 31,30,28, 27,25,20, 16,12,25, 03,04,05
SGBVariantNidoqueen:
	RGB 31,30,28, 28,25,18, 09,17,25, 03,04,05
	RGB 31,30,28, 26,27,14, 11,18,07, 03,04,05
SGBVariantZubat:
	RGB 31,30,28, 14,20,28, 22,14,26, 03,04,05
	RGB 31,30,28, 13,24,09, 26,18,21, 03,04,05
SGBVariantGloom:
	RGB 31,30,28, 30,20,10, 10,15,23, 03,05,11
	RGB 31,30,28, 28,22,10, 11,20,07, 03,06,06
SGBVariantWeepinbell:
	RGB 31,30,28, 14,22,08, 29,24,10, 03,04,05
	RGB 31,30,28, 19,23,05, 29,25,10, 03,04,05
SGBVariantVictreebel:
	RGB 31,30,28, 14,23,08, 30,24,09, 03,04,05
	RGB 31,30,28, 12,22,07, 28,24,13, 03,04,05
SGBVariantGyarados:
	RGB 31,30,28, 28,25,19, 08,15,27, 03,04,05
	RGB 31,30,28, 31,25,19, 26,08,07, 03,04,05
SGBVariantLapras:
	RGB 31,30,28, 28,26,18, 09,20,27, 03,04,05
	RGB 31,30,28, 28,24,30, 17,12,25, 03,04,05
SGBVariantOmanyte:
	RGB 31,30,28, 13,23,28, 25,20,13, 03,04,05
	RGB 31,30,28, 21,14,28, 28,22,17, 03,04,05
SGBVariantOmastar:
	RGB 31,30,28, 14,23,28, 25,20,12, 03,04,05
	RGB 31,30,28, 22,14,27, 27,21,16, 03,04,05
SGBVariantDragonite:
	RGB 31,30,28, 31,24,13, 10,19,13, 03,04,05
	RGB 31,30,28, 19,26,12, 25,14,20, 03,04,05

; Early pictures use dithering for shading rather than solid colour masks.
; Preserve light-to-dark contrast and keep both shades within the main
; species hue, except where a light detail colour works with the artwork.
ASSERT @ - SGBPaletteLibrary == SGB_LEGACY_PALETTE_BASE * 8
SGBLegacyShadeRamps:
	table_width 8
	RGB 31,30,28, 19,27,15, 08,17,10, 03,04,05 ; leaf
	RGB 31,30,28, 31,25,26, 08,18,12, 03,04,05 ; pale flower / green body
	RGB 31,30,28, 19,25,30, 09,15,24, 03,04,05 ; blue
	RGB 31,30,28, 16,21,28, 06,11,20, 03,04,05 ; deep blue
	RGB 31,30,28, 18,26,26, 07,16,19, 03,04,05 ; teal
	RGB 31,30,28, 28,25,30, 17,15,23, 03,04,05 ; lavender
	RGB 31,30,28, 23,18,28, 12,08,19, 03,04,05 ; violet
	RGB 31,30,28, 31,22,20, 24,09,09, 03,04,05 ; red
	RGB 31,30,28, 31,24,15, 24,13,06, 03,04,05 ; orange
	RGB 31,30,28, 31,28,15, 23,17,05, 03,04,05 ; gold
	RGB 31,30,28, 28,23,16, 17,11,07, 03,04,05 ; brown
	RGB 31,30,28, 30,28,23, 19,17,13, 03,04,05 ; cream
	RGB 31,30,28, 31,24,27, 22,13,19, 03,04,05 ; rose
	RGB 31,30,28, 25,26,26, 14,15,17, 03,04,05 ; slate
	RGB 31,30,28, 23,20,27, 13,10,18, 04,03,07 ; ghost
	RGB 31,30,28, 25,27,15, 13,18,07, 03,04,05 ; olive
	RGB 31,30,28, 23,23,25, 10,10,13, 03,04,05 ; charcoal
	RGB 31,30,28, 20,27,23, 08,17,15, 03,04,05 ; sea green
	RGB 31,30,28, 16,24,29, 22,18,13, 03,04,05 ; blue body / subdued shell or belly
	assert_table_length SGB_LEGACY_PALETTE_END - SGB_LEGACY_PALETTE_BASE
