; uncompresses the front or back sprite of the specified mon
; assumes the corresponding mon header is already loaded
; hl contains offset to sprite pointer ($b for front or $d for back)
UncompressMonSprite::
	ld a, [wOptions]
	bit BIT_VANILLA_SPRITES, a
	jr z, .normal
	push hl
	homecall_sf GetAlternateMonPic
	pop hl
	jr nc, .normal
	ld a, d
	call UncompressSpriteData
	scf ; alternate dimensions come from the compressed picture
	ret
.normal
	ld bc, wMonHeader
	add hl, bc
	ld a, [hli]
	ld [wSpriteInputPtr], a    ; fetch sprite input pointer
	ld a, [hl]
	ld [wSpriteInputPtr+1], a
	ld a, [wCurPartySpecies]
	cp FOSSIL_KABUTOPS
	jr z, .RecallBank
	cp FOSSIL_AERODACTYL
	jr z, .RecallBank
	cp MON_GHOST
	jr z, .RecallBank
	ld a, [wMonHPicBank]
	jr .GotBank
.RecallBank
	ld a, BANK(FossilKabutopsPic)
.GotBank
	call UncompressSpriteData
	and a ; normal picture uses the existing header dimensions
	ret

; de: destination location
LoadMonFrontSprite::
	push de
	ld hl, wMonHFrontSprite - wMonHeader
	call UncompressMonSprite
	jr nc, .originalDimensions
	call GetDecodedPicDimensions
	jr LoadUncompressedBackSprite
.originalDimensions
	ld hl, wMonHSpriteDim
	ld a, [hli]
LoadUncompressedBackSprite::
	ld c, a
	pop de
	; fall through

; postprocesses uncompressed sprite chunks to a 2bpp sprite and loads it into video ram
; calculates alignment parameters to place both sprite chunks in the center of the 7*7 tile sprite buffers
; de: destination location
; a,c:  sprite dimensions (in tiles of 8x8 each)
LoadUncompressedSpriteData::
	push de
	and $f
	ldh [hSpriteWidth], a ; each byte contains 8 pixels (in 1bpp), so tiles=bytes for width
	ld b, a
	ld a, $7
	sub b      ; 7-w
	inc a      ; 8-w
	srl a      ; (8-w)/2     ; horizontal center (in tiles, rounded up)
	ld b, a
	add a
	add a
	add a
	sub b      ; 7*((8-w)/2) ; skip for horizontal center (in tiles)
	ldh [hSpriteOffset], a
	ld a, c
	swap a
	and $f
	ld b, a
	add a
	add a
	add a     ; 8*tiles is height in bytes
	ldh [hSpriteHeight], a
	ld a, $7
	sub b      ; 7-h         ; skip for vertical center (in tiles, relative to current column)
	ld b, a
	ldh a, [hSpriteOffset]
	add b     ; 7*((8-w)/2) + 7-h ; combined overall offset (in tiles)
	add a
	add a
	add a     ; 8*(7*((8-w)/2) + 7-h) ; combined overall offset (in bytes)
	ldh [hSpriteOffset], a
	xor a
	ld [rRAMB], a
	ld hl, sSpriteBuffer0
	call ZeroSpriteBuffer   ; zero buffer 0
	ld de, sSpriteBuffer1
	ld hl, sSpriteBuffer0
	call AlignSpriteDataCentered    ; copy and align buffer 1 to 0 (containing the MSB of the 2bpp sprite)
	ld hl, sSpriteBuffer1
	call ZeroSpriteBuffer   ; zero buffer 1
	ld de, sSpriteBuffer2
	ld hl, sSpriteBuffer1
	call AlignSpriteDataCentered    ; copy and align buffer 2 to 1 (containing the LSB of the 2bpp sprite)
	pop de
	jp InterlaceMergeSpriteBuffers

; Compressed pictures store the actual dimensions in pixels after decoding.
; Convert to the tile dimensions used by the centering routine.
GetDecodedPicDimensions::
	ld a, [wSpriteHeight]
	add a
	ld b, a
	ld a, [wSpriteWidth]
	rrca
	rrca
	rrca
	or b
	ret

; copies and aligns the sprite data properly inside the sprite buffer
; sprite buffers are 7*7 tiles in size, the loaded sprite is centered within this area
AlignSpriteDataCentered::
	ldh a, [hSpriteOffset]
	ld b, $0
	ld c, a
	add hl, bc
	ldh a, [hSpriteWidth]
.columnLoop
	push af
	push hl
	ldh a, [hSpriteHeight] ; height is a multiple of 8 bytes
	rrca
	rrca
	and a
	jr nz, .heightReady
	ld a, 64 ; preserve the old 256-byte wrap if height is zero
.heightReady
	ld c, a
.columnInnerLoop
REPT 4
	ld a, [de]
	inc de
	ld [hli], a
ENDR
	dec c
	jr nz, .columnInnerLoop
	pop hl
	ld bc, 7 * TILE_1BPP_SIZE
	add hl, bc ; advance one full column
	pop af
	dec a
	jr nz, .columnLoop
	ret

; fills the sprite buffer (pointed to in hl) with zeros
ZeroSpriteBuffer::
	ld bc, SPRITEBUFFERSIZE
	xor a
	jp FillMemory

; combines the (7*7 tiles, 1bpp) sprite chunks in buffer 0 and 1 into a 2bpp sprite located in buffer 1 through 2
; in the resulting sprite, the rows of the two source sprites are interlaced
; de: output address
InterlaceMergeSpriteBuffers::
	xor a
	ld [rRAMB], a
	push de
	; Preserve the computed flags; BC is reassigned for CopyVideoData below.
	homecall_sf MergeSpriteBitplanes
	pop hl ; hl = output address
	ld de, sSpriteBuffer1
	ld c, PIC_SIZE ; tiles
	ldh a, [hLoadedROMBank]
	ld b, a
	jp CopyVideoData
