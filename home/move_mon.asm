; Copies [hl, bc) to [de, de + bc - hl).
; In other words, the source data is from hl up to but not including bc,
; and the destination is de.
CopyDataUntil::
	ld a, [hli]
	ld [de], a
	inc de
	ld a, h
	cp b
	jr nz, CopyDataUntil
	ld a, l
	cp c
	jr nz, CopyDataUntil
	ret

; Function to remove a pokemon from the party or the current box.
; wWhichPokemon determines the pokemon.
; [wRemoveMonFromBox] == 0 specifies the party.
; [wRemoveMonFromBox] != 0 specifies the current box.
RemovePokemon::
	jpfar _RemovePokemon

AddPartyMon::
	push hl
	push de
	push bc
	farcall _AddPartyMon
	pop bc
	pop de
	pop hl
	ret

CalcStats::
	ldh a, [hLoadedROMBank]
	push af
	ld a, BANK(_CalcStats)
	ldh [hLoadedROMBank], a
	ld [rROMB], a
	call _CalcStats
	jr RestoreHomeCallBank

CalcStat::
	ldh a, [hLoadedROMBank]
	push af
	ld a, BANK(_CalcStat)
	ldh [hLoadedROMBank], a
	ld [rROMB], a
	call _CalcStat

; Restore the caller's ROM bank without losing the routine's return registers.
; Stack on entry: saved bank in AF, then the original return address.
RestoreHomeCallBank:
	push af
	push hl
	ld hl, sp + 5 ; high byte of the saved AF
	ld a, [hl]
	ldh [hLoadedROMBank], a
	ld [rROMB], a
	pop hl
	pop af
	inc sp
	inc sp
	ret

AddEnemyMonToPlayerParty::
	homecall_sf _AddEnemyMonToPlayerParty
	ret

MoveMon::
	homecall_sf _MoveMon
	ret
