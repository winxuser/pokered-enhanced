GetQuantityOfItemInBag:
; In: b = item ID
; Out: b = how many of that item are in the bag
	call GetPredefRegisters
	push bc
	push de
	ld e, b
	farcall GetExpandedBagQuantity
	ld a, e
	pop de
	pop bc
	ld b, a
	ret
