; Dedicated 16-bit DV generator.
; This state is independent of the encounter and battle RNG after seeding.
; Initialize once at New Game / Continue using title/menu timing.
; All registers other than A/B are preserved here.
SeedMonDVs::
	ldh a, [hRandomAdd]
	ld b, a
	ldh a, [rDIV]
	xor b
	ldh [hMonDVRandomState], a
	ldh a, [hRandomSub]
	ldh [hMonDVRandomState + 1], a
	ret

; Return D = Attack/Defense DVs, E = Speed/Special DVs.
; Clobbers A, B, HL. Does not change the legacy RNG.
;
; state = (state * 5 + 1) mod 65536
; Both the multiplier (1 mod 4) and odd increment meet the full-period
; conditions for a power-of-two modulus. Every 16-bit state is visited,
; including zero. The two reversible XOR shifts permute the output,
; so no DV combination is lost, repeated early, or forced to be shiny.
GenerateMonDVs::
	ldh a, [hMonDVRandomState]
	ld e, a
	ldh a, [hMonDVRandomState + 1]
	ld d, a
	ld h, d
	ld l, e
	add hl, hl
	add hl, hl
	add hl, de
	inc hl
	ld a, l
	ldh [hMonDVRandomState], a
	ld a, h
	ldh [hMonDVRandomState + 1], a

	; x ^= x >> 7
	ld a, l
	rlca
	ld a, h
	rla
	ld b, a
	ld a, 0
	adc 0
	xor h
	ld h, a
	ld a, l
	xor b
	ld l, a

	; x ^= x << 9 (mod 65536)
	ld a, l
	add a
	xor h
	ld d, a
	ld e, l
	ret
