FarCopyData::
; Copy bc bytes from a:hl to de.
	ld [wBuffer], a
	ldh a, [hLoadedROMBank]
	push af
	ld a, [wBuffer]
	ldh [hLoadedROMBank], a
	ld [rROMB], a
	call CopyData
	pop af
	ldh [hLoadedROMBank], a
	ld [rROMB], a
	ret

CopyData::
; Copy bc bytes from hl to de.
; Count bytes in C and full 256-byte pages in B, avoiding a 16-bit
; decrement and test on every byte. Preserve the original BC=0 wrap
; behavior and return A=BC=0 with the same flags as the original.
	ld a, c
	and a
	jr z, .loop
	inc b
.loop
	ld a, [hli]
	ld [de], a
	inc de
	dec c
	jr nz, .loop
	dec b
	jr nz, .loop
	xor a
	ret
