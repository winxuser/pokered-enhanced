; Display a filtered view of the expanded SRAM-backed bag. The old list engine still
; handles Use, Toss, quantity selection, and SELECT-based stack swapping.
; Only the final selected index is translated back to the real bag.

DisplayPocketBag::
	ld a, [wBagPocket]
	cp NUM_BAG_POCKETS
	jr c, .rebuild
	xor a
	ld [wBagPocket], a
.rebuild
	call BuildPocketBagList
	call ClampPocketCursor
	ld hl, wPocketBagList
	ld a, l
	ld [wListPointer], a
	ld a, h
	ld [wListPointer + 1], a
	call DisplayListMenuID_Unfiltered
	push af
	call CommitPocketBagList
	ld hl, wNumBagItems
	ld a, l
	ld [wListPointer], a
	ld a, h
	ld [wListPointer + 1], a
	pop af
	jr nc, .chosen
	ld a, [wPocketBagAction]
	and a
	jr z, .cancel
	bit B_PAD_LEFT, a
	ld a, [wBagPocket]
	jr z, .right
	and a
	jr nz, .left
	ld a, NUM_BAG_POCKETS
.left
	dec a
	jr .changePocket
.right
	inc a
	cp NUM_BAG_POCKETS
	jr c, .changePocket
	xor a
.changePocket
	ld [wBagPocket], a
	xor a
	ld [wCurrentMenuItem], a
	ld [wLastMenuItem], a
	ld [wListScrollOffset], a
	jr .rebuild
.chosen
	call RemapPocketItemIndex
	ret
.cancel
	scf
	ret

; Input A = item ID. Return A = BAG_POCKET_*.
GetItemPocket::
	cp HM01
	jr nc, .machine
	and a
	jr z, .items
	cp NUM_ITEMS + 1
	jr nc, .items
	dec a
	ld c, a
	ld b, 0
	ld hl, BagPocketCategories
	add hl, bc
	ld a, [hl]
	ret
.machine
	ld a, BAG_POCKET_MACHINES
	ret
.items
	ld a, BAG_POCKET_ITEMS
	ret

; A = item ID. Return Z when the item belongs to the displayed pocket.
; Preserve the list iteration registers.
IsItemInSelectedPocket:
	push bc
	push hl
	call GetItemPocket
	ld b, a
	ld a, [wBagPocket]
	cp b
	pop hl
	pop bc
	ret

BuildPocketBagList::
	xor a
	ld [wPocketBagCount], a
	ld [wPocketBagAction], a
	call OpenExpandedBag
	ld hl, sBagItems
	ld de, wPocketBagItems
	ld a, [wNumBagItems]
	cp TOTAL_BAG_CAPACITY + 1
	jr c, .countOK
	ld a, TOTAL_BAG_CAPACITY
.countOK
	ld b, a
	and a
	jr z, .done
.loop
	ld a, [hli]
	cp $ff
	jr z, .done
	call IsItemInSelectedPocket
	jr nz, .skip
	dec hl
	ld a, [hli]
	ld [de], a
	inc de
	ld a, [hl]
	ld [de], a
	inc de
	ld a, [wPocketBagCount]
	inc a
	ld [wPocketBagCount], a
.skip
	inc hl
	dec b
	jr nz, .loop
.done
	ld a, $ff
	ld [de], a
	jp CloseExpandedBag

ClampPocketCursor:
	ld a, [wCurrentMenuItem]
	cp 3
	jr nc, .reset
	ld b, a
	ld a, [wListScrollOffset]
	add b
	ld b, a
	ld a, [wPocketBagCount]
	cp b
	ret nc
.reset
	xor a
	ld [wCurrentMenuItem], a
	ld [wLastMenuItem], a
	ld [wListScrollOffset], a
	ret

; Copy the pocket back into its existing slots, preserving all other
; pockets and their order. If two stacks were merged, compact the list.
; HL reads the original bag, DE writes it, BC reads the pocket view.
CommitPocketBagList::
	call OpenExpandedBag
	ld hl, sBagItems
	ld de, sBagItems
	ld bc, wPocketBagItems
.loop
	ld a, [hli]
	cp $ff
	jr z, .done
	call IsItemInSelectedPocket
	jr nz, .keep
	ld a, [bc]
	cp $ff
	jr z, .skip
	ld [de], a
	inc de
	inc bc
	ld a, [bc]
	ld [de], a
	inc de
	inc bc
	jr .skip
.keep
	dec hl
	ld a, [hli]
	ld [de], a
	inc de
	ld a, [hl]
	ld [de], a
	inc de
.skip
	inc hl
	jr .loop
.done
	ld a, $ff
	ld [de], a
	ld a, e
	sub LOW(sBagItems)
	ld e, a
	ld a, d
	sbc HIGH(sBagItems)
	srl a
	rr e
	ld a, e
	ld [sBagCount], a
	ld [wNumBagItems], a
	jp CloseExpandedBag

; The list menu returned a pocket-relative slot. Resolve it to the physical
; slot used by RemoveItemFromInventory, item effects, shops and PC deposit.
RemapPocketItemIndex::
	call OpenExpandedBag
	ld a, [wWhichPokemon]
	ld c, a
	ld b, 0
	ld hl, sBagItems
.loop
	ld a, [hli]
	cp $ff
	jr z, .invalid
	call IsItemInSelectedPocket
	jr nz, .next
	ld a, c
	and a
	jr z, .found
	dec c
.next
	inc b
	inc hl
	jr .loop
.found
	ld a, b
	ld [wWhichPokemon], a
	jp CloseExpandedBag
.invalid
	call CloseExpandedBag
	scf
	ret

DrawBagPocketHeading::
	ld a, [wBagPocket]
	add a
	ld c, a
	ld b, 0
	ld hl, BagPocketHeadings
	add hl, bc
	ld a, [hli]
	ld d, [hl]
	ld e, a
	hlcoord 5, 3
	call PlaceString
	hlcoord 14, 3
	ld de, wPocketBagCount
	lb bc, LEADING_ZEROES | 1, 2
	call PrintNumber
	hlcoord 16, 3
	ld [hl], "/"
	ld a, [wBagPocket]
	call GetPocketCapacity
	ld d, h
	ld e, l
	hlcoord 17, 3
	lb bc, LEADING_ZEROES | 1, 2
	jp PrintNumber

BagPocketHeadings:
	dw .items, .medicine, .balls, .machines, .keyItems
.items    db "ITEMS    @"
.medicine db "MEDICINE @"
.balls    db "BALLS    @"
.machines db "TM/HM    @"
.keyItems db "KEY ITEMS@"

; One explicit category for every standard item, in item ID order.
BagPocketCategories:
	db BAG_POCKET_BALLS      ; MASTER_BALL
	db BAG_POCKET_BALLS      ; ULTRA_BALL
	db BAG_POCKET_BALLS      ; GREAT_BALL
	db BAG_POCKET_BALLS      ; POKE_BALL
	db BAG_POCKET_KEY_ITEMS  ; TOWN_MAP
	db BAG_POCKET_KEY_ITEMS  ; BICYCLE
	db BAG_POCKET_KEY_ITEMS  ; SURFBOARD
	db BAG_POCKET_BALLS      ; SAFARI_BALL
	db BAG_POCKET_KEY_ITEMS  ; POKEDEX
	db BAG_POCKET_ITEMS      ; MOON_STONE
	db BAG_POCKET_MEDICINE   ; ANTIDOTE
	db BAG_POCKET_MEDICINE   ; BURN_HEAL
	db BAG_POCKET_MEDICINE   ; ICE_HEAL
	db BAG_POCKET_MEDICINE   ; AWAKENING
	db BAG_POCKET_MEDICINE   ; PARLYZ_HEAL
	db BAG_POCKET_MEDICINE   ; FULL_RESTORE
	db BAG_POCKET_MEDICINE   ; MAX_POTION
	db BAG_POCKET_MEDICINE   ; HYPER_POTION
	db BAG_POCKET_MEDICINE   ; SUPER_POTION
	db BAG_POCKET_MEDICINE   ; POTION
	db BAG_POCKET_KEY_ITEMS  ; BOULDERBADGE
	db BAG_POCKET_KEY_ITEMS  ; CASCADEBADGE
	db BAG_POCKET_KEY_ITEMS  ; THUNDERBADGE
	db BAG_POCKET_KEY_ITEMS  ; RAINBOWBADGE
	db BAG_POCKET_KEY_ITEMS  ; SOULBADGE
	db BAG_POCKET_KEY_ITEMS  ; MARSHBADGE
	db BAG_POCKET_KEY_ITEMS  ; VOLCANOBADGE
	db BAG_POCKET_KEY_ITEMS  ; EARTHBADGE
	db BAG_POCKET_ITEMS      ; ESCAPE_ROPE
	db BAG_POCKET_ITEMS      ; REPEL
	db BAG_POCKET_KEY_ITEMS  ; OLD_AMBER
	db BAG_POCKET_ITEMS      ; FIRE_STONE
	db BAG_POCKET_ITEMS      ; THUNDER_STONE
	db BAG_POCKET_ITEMS      ; WATER_STONE
	db BAG_POCKET_MEDICINE   ; HP_UP
	db BAG_POCKET_MEDICINE   ; PROTEIN
	db BAG_POCKET_MEDICINE   ; IRON
	db BAG_POCKET_MEDICINE   ; CARBOS
	db BAG_POCKET_MEDICINE   ; CALCIUM
	db BAG_POCKET_MEDICINE   ; RARE_CANDY
	db BAG_POCKET_KEY_ITEMS  ; DOME_FOSSIL
	db BAG_POCKET_KEY_ITEMS  ; HELIX_FOSSIL
	db BAG_POCKET_KEY_ITEMS  ; SECRET_KEY
	db BAG_POCKET_KEY_ITEMS  ; RUNNING_SHOES
	db BAG_POCKET_KEY_ITEMS  ; BIKE_VOUCHER
	db BAG_POCKET_ITEMS      ; X_ACCURACY
	db BAG_POCKET_ITEMS      ; LEAF_STONE
	db BAG_POCKET_KEY_ITEMS  ; CARD_KEY
	db BAG_POCKET_ITEMS      ; NUGGET
	db BAG_POCKET_ITEMS      ; ITEM_32
	db BAG_POCKET_ITEMS      ; POKE_DOLL
	db BAG_POCKET_MEDICINE   ; FULL_HEAL
	db BAG_POCKET_MEDICINE   ; REVIVE
	db BAG_POCKET_MEDICINE   ; MAX_REVIVE
	db BAG_POCKET_ITEMS      ; GUARD_SPEC
	db BAG_POCKET_ITEMS      ; SUPER_REPEL
	db BAG_POCKET_ITEMS      ; MAX_REPEL
	db BAG_POCKET_ITEMS      ; DIRE_HIT
	db BAG_POCKET_ITEMS      ; COIN
	db BAG_POCKET_MEDICINE   ; FRESH_WATER
	db BAG_POCKET_MEDICINE   ; SODA_POP
	db BAG_POCKET_MEDICINE   ; LEMONADE
	db BAG_POCKET_KEY_ITEMS  ; S_S_TICKET
	db BAG_POCKET_KEY_ITEMS  ; GOLD_TEETH
	db BAG_POCKET_ITEMS      ; X_ATTACK
	db BAG_POCKET_ITEMS      ; X_DEFEND
	db BAG_POCKET_ITEMS      ; X_SPEED
	db BAG_POCKET_ITEMS      ; X_SPECIAL
	db BAG_POCKET_KEY_ITEMS  ; COIN_CASE
	db BAG_POCKET_KEY_ITEMS  ; OAKS_PARCEL
	db BAG_POCKET_KEY_ITEMS  ; ITEMFINDER
	db BAG_POCKET_KEY_ITEMS  ; SILPH_SCOPE
	db BAG_POCKET_KEY_ITEMS  ; POKE_FLUTE
	db BAG_POCKET_KEY_ITEMS  ; LIFT_KEY
	db BAG_POCKET_ITEMS      ; EXP_ALL
	db BAG_POCKET_KEY_ITEMS  ; OLD_ROD
	db BAG_POCKET_KEY_ITEMS  ; GOOD_ROD
	db BAG_POCKET_KEY_ITEMS  ; SUPER_ROD
	db BAG_POCKET_MEDICINE   ; PP_UP
	db BAG_POCKET_MEDICINE   ; ETHER
	db BAG_POCKET_MEDICINE   ; MAX_ETHER
	db BAG_POCKET_MEDICINE   ; ELIXER
	db BAG_POCKET_MEDICINE   ; MAX_ELIXER
	ASSERT @ - BagPocketCategories == NUM_ITEMS
