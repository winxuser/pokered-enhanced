Random::
; Return a random number in a.
; For battles, use BattleRandom.
	push bc
	call Random_
	ldh a, [hRandomAdd]
	pop bc
	ret

; The RNG is used every VBlank and from many banks. Keep it in ROM0
; so callers do not need to change the active ROM bank.
INCLUDE "engine/math/random.asm"
