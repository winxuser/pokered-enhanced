; Sprite postprocessing operates only on SRAM and WRAM/HRAM, so it can
; run in a switchable ROM bank. The home-bank wrappers restore the
; original sprite/caller bank before returning or starting a VRAM copy.

XorUnflippedSpriteChunks::
	; Both planes are stored contiguously in column order. Keep the
	; inner row/column counters in registers rather than WRAM.
	push bc ; preserve C, as the unflipped path did previously
	ld a, [wSpriteWidth]
	rrca
	rrca
	rrca ; width in tiles (the byte is always a multiple of 8)
	and a
	jr nz, .widthReady
	ld a, 32 ; retain the original wrap behavior if width is zero
.widthReady
	ld b, a
.columnLoop
	ld a, [wSpriteHeight]
	ld c, a
.byteLoop
	ld a, [de]
	xor [hl]
	inc hl
	ld [de], a
	inc de
	dec c
	jr nz, .byteLoop
	dec b
	jr nz, .columnLoop
	pop bc
	ld a, [wSpriteWidth]
	ld b, a ; same final B as the original loop
	xor a
	ld [wSpriteCurPosX], a
	ld [wSpriteCurPosY], a
	ret

MergeSpriteBitplanes::
	ld hl, sSpriteBuffer2 + (SPRITEBUFFERSIZE - 1) ; destination: end of buffer 2
	ld de, sSpriteBuffer1 + (SPRITEBUFFERSIZE - 1) ; source 2: end of buffer 1
	ld bc, sSpriteBuffer0 + (SPRITEBUFFERSIZE - 1) ; source 1: end of buffer 0
	assert SPRITEBUFFERSIZE % 4 == 0
	ld a, SPRITEBUFFERSIZE / 4
	ldh [hSpriteInterlaceCounter], a
.interlaceLoop
REPT 4
	ld a, [de]
	dec de
	ld [hld], a   ; write byte of source 2
	ld a, [bc]
	dec bc
	ld [hld], a   ; write byte of source 1
ENDR
	ldh a, [hSpriteInterlaceCounter]
	dec a
	ldh [hSpriteInterlaceCounter], a
	jr nz, .interlaceLoop
	ld a, [wSpriteFlipped]
	and a
	jr z, .notFlipped
	ld bc, 2 * SPRITEBUFFERSIZE
	IF LOW(2 * SPRITEBUFFERSIZE) != 0
		inc b ; first page is partial
	ENDC
	ld hl, sSpriteBuffer1
.swapLoop
	swap [hl]    ; if flipped swap nybbles in all bytes
	inc hl
	dec c
	jr nz, .swapLoop
	dec b
	jr nz, .swapLoop
	xor a
.notFlipped
	ret
