VBlank::

	push af
	push bc
	push de
	push hl

	ldh a, [hLoadedROMBank]
	ld [wVBlankSavedROMBank], a

	ldh a, [hSCX]
	ldh [rSCX], a
	ldh a, [hSCY]
	ldh [rSCY], a

	ld a, [wDisableVBlankWYUpdate]
	and a
	jr nz, .ok
	ldh a, [hWY]
	ldh [rWY], a
.ok

	; Skip inactive transfers without entering their public wrappers.
	ldh a, [hAutoBGTransferEnabled]
	and a
	call nz, AutoBgMapTransfer.active
	ldh a, [hVBlankCopyBGSource]
	and a
	call nz, VBlankCopyBgMap.active
	ldh a, [hRedrawRowOrColumnMode]
	and a
	call nz, RedrawRowOrColumn.active
	ldh a, [hVBlankCopySize]
	and a
	call nz, VBlankCopy.active
	ldh a, [hVBlankCopyDoubleSize]
	and a
	call nz, VBlankCopyDouble.active
	ldh a, [hTileAnimations]
	and a
	call nz, UpdateMovingBgTiles.active
	call hDMARoutine
	; Modes 0 and 1 need the one-time hide or normal sprite update.
	; Other modes return immediately in PrepareOAMData: skip the bank switch.
	ld a, [wUpdateSpritesEnabled]
	cp 2
	jr nc, .skipOAMPreparation
	ld a, BANK(PrepareOAMData)
	ldh [hLoadedROMBank], a
	ld [rROMB], a
	call PrepareOAMData
	jr .afterOAMPreparation
.skipOAMPreparation
	scf ; match the carry from PrepareOAMData's inactive-mode comparison
.afterOAMPreparation

	; VBlank-sensitive operations end.

	; The interrupt already saved all registers and the interrupted bank.
	; Run the same RNG routine directly; the audio code will switch banks next.
	ld a, BANK(Random_)
	ldh [hLoadedROMBank], a
	ld [rROMB], a
	call Random_

	; The flag must be zero after every VBlank, whether or not it was set.
	xor a
	ldh [hVBlankOccurred], a

	ldh a, [hFrameCounter]
	and a
	jr z, .skipDec
	dec a
	ldh [hFrameCounter], a

.skipDec
	call FadeOutAudio

	ld a, [wAudioROMBank] ; music ROM bank
	ldh [hLoadedROMBank], a
	ld [rROMB], a

	cp BANK(Audio1_UpdateMusic)
	jr nz, .checkForAudio2
.audio1
	call Audio1_UpdateMusic
	jr .afterMusic
.checkForAudio2
	cp BANK(Audio2_UpdateMusic)
	jr nz, .audio3
.audio2
	call Music_DoLowHealthAlarm
	call Audio2_UpdateMusic
	jr .afterMusic
.audio3
	call Audio3_UpdateMusic
.afterMusic

	; No additional bank restore is needed here: the original interrupted bank
	; is restored at the end of VBlank, after the home-bank joypad routine.
	ld a, BANK(TrackPlayTime)
	ldh [hLoadedROMBank], a
	ld [rROMB], a
	call TrackPlayTime

	ldh a, [hDisableJoypadPolling]
	and a
	call z, ReadJoypad

	ld a, [wVBlankSavedROMBank]
	ldh [hLoadedROMBank], a
	ld [rROMB], a

	pop hl
	pop de
	pop bc
	pop af
	reti


DelayFrame::
; Wait for the next vblank interrupt.
; As a bonus, this saves battery.

DEF NOT_VBLANKED EQU 1

	ld a, NOT_VBLANKED
	ldh [hVBlankOccurred], a
.halt
	halt
	ldh a, [hVBlankOccurred]
	and a
	jr nz, .halt
	ret
