; MBC3 bank 0 contains both the working bag and its saved snapshot.
; The original WRAM count remains available to scripts. All records use
; the familiar item/quantity pairs with a $ff sentinel.
DEF BAG_SAVE_FORMAT EQU $b7

OpenExpandedBag:
	ld a, RAMG_SRAM_ENABLE
	ld [rRAMG], a
	ld a, BANK(sBagWorking)
	ld [rRAMB], a
	ret
CloseExpandedBag:
	xor a
	ld [rRAMG], a
	ret

InitExpandedBag::
	call OpenExpandedBag
	ld hl, sBagWorking
	ld bc, EXPANDED_BAG_SIZE
	xor a
	call FillMemory
	ld a, $ff
	ld [sBagItems], a
	xor a
	ld [wNumBagItems], a
	ld [wBagPocket], a
	jp CloseExpandedBag

SaveExpandedBag::
	call OpenExpandedBag
	ld hl, sBagWorking
	ld de, sBagSaved
	ld bc, EXPANDED_BAG_SIZE
	call CopyData
	ld hl, sBagSaved
	ld bc, EXPANDED_BAG_SIZE
	call BoxChecksum
	ld [sBagSavedChecksum], a
	ld a, BAG_SAVE_FORMAT
	ld [sBagSaveFormat], a
	jp CloseExpandedBag

LoadExpandedBag::
	call OpenExpandedBag
	ld a, [sBagSaveFormat]
	cp BAG_SAVE_FORMAT
	jr nz, .invalid
	ld hl, sBagSaved
	ld bc, EXPANDED_BAG_SIZE
	call BoxChecksum
	ld b, a
	ld a, [sBagSavedChecksum]
	cp b
	jr nz, .invalid
	ld a, [sBagSaved]
	cp TOTAL_BAG_CAPACITY + 1
	jr nc, .invalid
	ld b, a
	ld a, [wNumBagItems]
	cp b
	jr nz, .invalid
	; Reject structurally invalid records even if the checksum matches.
	ld hl, sBagSaved + 1
	ld a, b
	and a
	jr z, .checkEnd
.validate
	ld a, [hli]
	and a
	jr z, .invalid
	cp $ff
	jr z, .invalid
	ld a, [hli]
	and a
	jr z, .invalid
	cp 100
	jr nc, .invalid
	dec b
	jr nz, .validate
.checkEnd
	ld a, [hl]
	cp $ff
	jr nz, .invalid
	ld hl, sBagSaved
	ld de, sBagWorking
	ld bc, EXPANDED_BAG_SIZE
	call CopyData
	xor a
	ld [wBagPocket], a
	jp CloseExpandedBag
.invalid
	call CloseExpandedBag
	scf
	ret

PocketCapacities:
	db BAG_ITEMS_CAPACITY, BAG_MEDICINE_CAPACITY, BAG_BALLS_CAPACITY
	db BAG_MACHINES_CAPACITY, BAG_KEYS_CAPACITY
	ASSERT @ - PocketCapacities == NUM_BAG_POCKETS

; Input A = pocket index.
GetPocketCapacity:
	ld c, a
	ld b, 0
	ld hl, PocketCapacities
	add hl, bc
	ld a, [hl]
	ret

; A = item ID; E = matching physical slot, HL = quantity on success.
; Caller has already opened the working SRAM bank.
FindExpandedBagItem:
	ld b, a
	ld hl, sBagItems
	ld e, 0
.loop
	ld a, [hli]
	cp $ff
	jr z, .missing
	cp b
	jr z, .found
	inc hl
	inc e
	jr .loop
.found
	scf
	ret
.missing
	and a
	ret

; Input E = item ID (survives Bankswitch).
FindExpandedBagIndex::
	call OpenExpandedBag
	ld a, e
	call FindExpandedBagItem
	push af
	call CloseExpandedBag
	pop af
	ret

; Input E = item ID; output E = quantity.
GetExpandedBagQuantity::
	call OpenExpandedBag
	ld a, e
	call FindExpandedBagItem
	ld e, 0
	jr nc, .done
	ld e, [hl]
.done
	jp CloseExpandedBag

; Preserve the existing AddItemToInventory calling convention. First
; count slots and spare matching-stack space, then make the writes.
AddExpandedBagItem::
	push de
	ld a, [wItemQuantity]
	and a
	jp z, .failed
	cp 100
	jp nc, .failed
	ld a, [wCurItem]
	and a
	jp z, .failed
	cp $ff
	jp z, .failed
	call GetItemPocket
	ld e, a ; pocket
	ld d, 0 ; occupied slots in pocket
	ld c, 0 ; available space in existing matching stacks, capped at 99
	call OpenExpandedBag
	ld hl, sBagItems
.checkLoop
	ld a, [hli]
	cp $ff
	jr z, .checked
	push bc
	push hl
	call GetItemPocket
	pop hl
	pop bc
	cp e
	jr nz, .checkNext
	inc d
	dec hl
	ld a, [hli]
	ld b, a
	ld a, [wCurItem]
	cp b
	jr nz, .checkNext
	ld a, 99
	sub [hl]
	add c
	cp 99
	jr c, .room
	ld a, 99
.room
	ld c, a
.checkNext
	inc hl
	jr .checkLoop
.checked
	ld a, [wItemQuantity]
	cp c
	jr c, .fill
	jr z, .fill
	ld a, e
	call GetPocketCapacity
	cp d
	jr c, .failed
	jr z, .failed
	ld a, [sBagCount]
	cp TOTAL_BAG_CAPACITY
	jr nc, .failed
.fill
	ld a, [wItemQuantity]
	ld b, a
	ld a, [wCurItem]
	ld c, a
	ld hl, sBagItems
.fillLoop
	ld a, [hli]
	cp $ff
	jr z, .append
	cp c
	jr nz, .fillNext
	ld a, 99
	sub [hl]
	cp b
	jr nc, .finishStack
	ld e, a
	ld a, b
	sub e
	ld b, a
	ld [hl], 99
.fillNext
	inc hl
	jr .fillLoop
.finishStack
	ld a, [hl]
	add b
	ld [hl], a
	jr .success
.append
	dec hl
	ld [hl], c
	inc hl
	ld [hl], b
	inc hl
	ld [hl], $ff
	ld hl, sBagCount
	inc [hl]
	ld a, [hl]
	ld [wNumBagItems], a
.success
	call CloseExpandedBag
	pop de
	ld hl, wNumBagItems
	scf
	ret
.failed
	call CloseExpandedBag
	pop de
	ld hl, wNumBagItems
	and a
	ret

RemoveExpandedBagItem::
	call OpenExpandedBag
	ld a, [wWhichPokemon]
	ld c, a
	ld a, [sBagCount]
	cp c
	jr c, .done
	jr z, .done
	ld b, 0
	ld hl, sBagItems
	add hl, bc
	add hl, bc
	inc hl
	ld a, [wItemQuantity]
	ld b, a
	ld a, [hl]
	sub b
	jr c, .done
	ld [hld], a
	ld [wMaxItemQuantity], a
	and a
	jr nz, .done
	ld d, h
	ld e, l
	inc hl
	inc hl
.shift
	ld a, [hli]
	ld [de], a
	inc de
	cp $ff
	jr nz, .shift
	ld hl, sBagCount
	dec [hl]
	ld a, [hl]
	ld [wNumBagItems], a
	xor a
	ld [wListScrollOffset], a
	ld [wCurrentMenuItem], a
	ld [wBagSavedMenuItem], a
	ld [wSavedListScrollOffset], a
.done
	call CloseExpandedBag
	ld hl, wNumBagItems
	ret
