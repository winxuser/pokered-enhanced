; HP palettes share the same neutral highlight and ink, so text and
; HUD borders do not change colour when the health bar changes colour.
SGBInterfacePalettes:
	table_width 8
	RGB 31,30,28, 28,27,24, 07,22,10, 03,04,05 ; SGB_UI_HP_GREEN
	RGB 31,30,28, 28,27,24, 26,19,03, 03,04,05 ; SGB_UI_HP_YELLOW
	RGB 31,30,28, 28,27,24, 27,08,06, 03,04,05 ; SGB_UI_HP_RED
	RGB 31,30,28, 27,27,25, 14,16,17, 03,04,05 ; SGB_UI_NEUTRAL
	RGB 31,30,28, 24,27,30, 10,17,25, 04,08,14 ; SGB_UI_BLUE
	RGB 31,30,28, 24,28,24, 10,19,15, 03,09,07 ; SGB_UI_TEAL
	RGB 31,30,28, 30,22,22, 22,09,11, 13,05,06 ; SGB_UI_DEX_FRAME
	assert_table_length SGB_UI_DEX_FRAME - SGB_UI_HP_GREEN + 1
