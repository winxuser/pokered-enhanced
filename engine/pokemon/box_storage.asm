; The active box stays in WRAM. Every other box lives in the four-bank
; MBC3 save layout. Preserve the original twelve physical SRAM records.
DEF BOX_FLAGS EQU (1 << BIT_HAS_CHANGED_BOXES) | (1 << BIT_BOX_STORAGE_EXPANDED)

BoxSRAMPointerTable:
MACRO box_pointer
	db BANK(\1)
	dw \1, \2
ENDM
	box_pointer sBox1,  sBank2IndividualBoxChecksums + 0
	box_pointer sBox2,  sBank2IndividualBoxChecksums + 1
	box_pointer sBox3,  sBank2IndividualBoxChecksums + 2
	box_pointer sBox4,  sBank2IndividualBoxChecksums + 3
	box_pointer sBox5,  sBank2IndividualBoxChecksums + 4
	box_pointer sBox6,  sBank2IndividualBoxChecksums + 5
	box_pointer sBox7,  sBank3IndividualBoxChecksums + 0
	box_pointer sBox8,  sBank3IndividualBoxChecksums + 1
	box_pointer sBox9,  sBank3IndividualBoxChecksums + 2
	box_pointer sBox10, sBank3IndividualBoxChecksums + 3
	box_pointer sBox11, sBank3IndividualBoxChecksums + 4
	box_pointer sBox12, sBank3IndividualBoxChecksums + 5
	box_pointer sBox13, sBox13Checksum
	box_pointer sBox14, sBox14Checksum
	box_pointer sBox15, sBox15Checksum
	box_pointer sBox16, sBox16Checksum
PURGE box_pointer
	ASSERT @ - BoxSRAMPointerTable == NUM_BOXES * 5
	ASSERT sBox1 == sBox7
	ASSERT sBank2AllBoxesChecksum == sBank3AllBoxesChecksum

; A = logical box index. Enable SRAM; return HL = box, DE = checksum.
OpenStorageBox:
	ld hl, BoxSRAMPointerTable
	ld bc, 5
	call AddNTimes
	ld a, [hli]
	ld b, a
	ld a, RAMG_SRAM_ENABLE
	ld [rRAMG], a
	ld a, b
	ld [rRAMB], a
	ld a, [hli]
	ld c, a
	ld a, [hli]
	ld b, a
	ld a, [hli]
	ld e, a
	ld d, [hl]
	ld h, b
	ld l, c
	ret

CloseStorageBox:
	xor a
	ld [rRAMG], a
	ret

; Same complemented additive checksum as the original save routines.
BoxChecksum:
	ld d, 0
.loop
	ld a, [hli]
	add d
	ld d, a
	dec bc
	ld a, b
	or c
	jr nz, .loop
	ld a, d
	cpl
	ret

; A = logical box index. Refresh individual checksum and, for original
; records, the legacy whole-bank checksum without touching other records.
UpdateStorageChecksum:
	push af
	call UpdateStorageIndividualChecksum
	pop af
	cp LEGACY_NUM_BOXES
	jr nc, CloseStorageBox
	call UpdateLegacyBoxBankChecksum
	jr CloseStorageBox

UpdateStorageIndividualChecksum:
	call OpenStorageBox
	push de
	ld bc, wBoxDataEnd - wBoxDataStart
	call BoxChecksum
	pop hl
	ld [hl], a
	ret

UpdateLegacyBoxBankChecksum:
	ld hl, sBox1
	ld bc, sBank2AllBoxesChecksum - sBox1
	call BoxChecksum
	ld [sBank2AllBoxesChecksum], a
	ret

; Initialise only the new records on an existing save. New games initialise
; all inactive boxes. This flag is in the existing saved current box byte.
EnsureBoxStorage:
	ld hl, wCurrentBoxNum
	bit BIT_BOX_STORAGE_EXPANDED, [hl]
	ret nz
	bit BIT_HAS_CHANGED_BOXES, [hl]
	ld a, 0
	jr z, .loop
	ld a, LEGACY_NUM_BOXES
.loop
	push af
	call OpenStorageBox
	xor a
	ld [hli], a
	dec a
	ld [hl], a
	pop af
	push af
	call UpdateStorageIndividualChecksum
	pop af
	inc a
	cp NUM_BOXES
	jr c, .loop
	ld a, BANK("Saved Boxes 1")
	ld [rRAMB], a
	call UpdateLegacyBoxBankChecksum
	ld a, BANK("Saved Boxes 2")
	ld [rRAMB], a
	call UpdateLegacyBoxBankChecksum
	call CloseStorageBox
	ld hl, wCurrentBoxNum
	set BIT_BOX_STORAGE_EXPANDED, [hl]
	set BIT_HAS_CHANGED_BOXES, [hl]
	ret

; A is the destination box. Keep the active box's SRAM copy rather than
; clearing it when loading a box; the WRAM copy always takes precedence.
SwitchStorageBox:
	push af
	ld a, [wCurrentBoxNum]
	and BOX_NUM_MASK
	ld b, a
	pop af
	cp b
	ret z
	push af
	ld a, b
	push af
	call OpenStorageBox
	ld d, h
	ld e, l
	ld hl, wBoxDataStart
	ld bc, wBoxDataEnd - wBoxDataStart
	call CopyData
	pop af
	call UpdateStorageChecksum
	pop af
	push af
	call OpenStorageBox
	ld de, wBoxDataStart
	ld bc, wBoxDataEnd - wBoxDataStart
	call CopyData
	call CloseStorageBox
	pop af
	or BOX_FLAGS
	ld [wCurrentBoxNum], a
	and a
	ret

; A = collection start (0 normal, 8 shiny). Prefer the active box
; when it matches; otherwise find the first box with a free slot.
; Carry = collection full, otherwise A = destination.
FindCollectionBox:
	ld c, a
	ld a, [wCurrentBoxNum]
	and BOX_NUM_MASK
	ld b, a
	and BOXES_PER_COLLECTION
	cp c
	jr nz, .first
	ld a, [wBoxCount]
	cp MONS_PER_BOX
	ld a, b
	jr c, .found
.first
	ld a, c
.loop
	push af
	ld b, a
	ld a, [wCurrentBoxNum]
	and BOX_NUM_MASK
	cp b
	jr z, .skip
	ld a, b
	call OpenStorageBox
	ld a, [hl]
	cp MONS_PER_BOX
	push af
	call CloseStorageBox
	pop af
	pop bc
	ld a, b
	jr c, .found
	jr .next
.skip
	pop af
.next
	inc a
	ld b, a
	and BOXES_PER_COLLECTION - 1
	ld a, b
	jr nz, .loop
	scf
	ret
.found
	and a
	ret

; D/E/C hold the same identity used by the existing shiny logic.
FindIdentityStorageBox:
	call IsShinyMon
	ld a, 0
	jr nz, .normal
	ld a, BOXES_PER_COLLECTION
.normal
	jr FindCollectionBox

CheckEnemyBoxCapacity::
	call EnsureBoxStorage
	call GetEnemyMonIdentity
	jr FindIdentityStorageBox

SelectEnemyStorageBox::
	call CheckEnemyBoxCapacity
	ret c
	jp SwitchStorageBox

RestorePCStorageBox::
	and BOX_NUM_MASK
	jp SwitchStorageBox

SelectPartyStorageBox::
	call EnsureBoxStorage
	ld a, [wWhichPokemon]
	ld hl, wPartyMon1
	ld bc, PARTYMON_STRUCT_LENGTH
	call AddNTimes
	call GetMonIdentityFromStruct
	call FindIdentityStorageBox
	ret c
	jp SwitchStorageBox

ChangeBox::
	ld hl, WhenYouChangeBoxText
	call PrintText
	call YesNoChoice
	ld a, [wCurrentMenuItem]
	and a
	ret nz
	call EnsureBoxStorage
	ld a, [wCurrentBoxNum]
	and BOXES_PER_COLLECTION
	ld [wBoxCollectionPage], a
.redraw
	call DisplayChangeBoxMenu
	call UpdateSprites
	ld hl, hUILayoutFlags
	set BIT_DOUBLE_SPACED_MENU, [hl]
	call HandleMenuInput
	ld hl, hUILayoutFlags
	res BIT_DOUBLE_SPACED_MENU, [hl]
	bit B_PAD_B, a
	ret nz
	bit B_PAD_SELECT, a
	jr z, .choose
	bit B_PAD_A, a
	jr z, .redraw
	ld a, [wBoxCollectionPage]
	xor BOXES_PER_COLLECTION
	ld [wBoxCollectionPage], a
	jr .redraw
.choose
	ld a, [wBoxCollectionPage]
	ld b, a
	ld a, [wCurrentMenuItem]
	add b
	call SwitchStorageBox
	ld hl, wCurMapTextPtr
	ld de, wChangeBoxSavedMapTextPointer
	ld a, [hli]
	ld [de], a
	inc de
	ld a, [hl]
	ld [de], a
	call RestoreMapTextPointer
	farcall SaveGameData
	ld hl, wChangeBoxSavedMapTextPointer
	call SetMapTextPointer
	ld a, SFX_SAVE
	call PlaySoundWaitForCurrent
	jp WaitForSoundToFinish

WhenYouChangeBoxText:
	text_far _WhenYouChangeBoxText
	text_end

DisplayChangeBoxMenu:
	xor a
	ldh [hAutoBGTransferEnabled], a
	hlcoord 0, 0
	lb bc, 16, 18
	call TextBoxBorder
	ld a, [wBoxCollectionPage]
	and a
	ld de, NormalBoxesText
	jr z, .title
	ld de, ShinyBoxesText
.title
	hlcoord 2, 1
	call PlaceString
	hlcoord 2, 3
	ld de, CollectionProgressText
	call PlaceString
	call GetCollectionProgress
	hlcoord 7, 3
	ld de, wNumSetBits
	lb bc, 1, 3
	call PrintNumber
	hlcoord 10, 3
	ld de, CollectionTotalText
	call PlaceString
	hlcoord 2, 15
	ld de, SelectCollectionText
	call PlaceString
	hlcoord 2, 16
	ld de, BackCollectionText
	call PlaceString
	ld a, [wBoxCollectionPage]
	and a
	ld de, NormalBoxNames
	jr z, .names
	ld de, ShinyBoxNames
.names
	ld hl, hUILayoutFlags
	set BIT_SINGLE_SPACED_LINES, [hl]
	hlcoord 2, 6
	call PlaceString
	ld hl, hUILayoutFlags
	res BIT_SINGLE_SPACED_LINES, [hl]
	call GetMonCountsForAllBoxes
	ld a, [wBoxCollectionPage]
	ld e, a
	ld d, 0
	ld hl, wBoxMonCounts
	add hl, de
	ld d, h
	ld e, l
	hlcoord 12, 6
	ld a, BOXES_PER_COLLECTION
.countLoop
	push af
	push hl
	push de
	lb bc, 1, 2
	call PrintNumber
	pop de
	pop hl
	inc de
	ld bc, SCREEN_WIDTH
	add hl, bc
	pop af
	dec a
	jr nz, .countLoop
	ld a, PAD_A | PAD_B | PAD_SELECT
	ld [wMenuWatchedKeys], a
	ld a, BOXES_PER_COLLECTION - 1
	ld [wMaxMenuItem], a
	ld a, 6
	ld [wTopMenuItemY], a
	ld a, 1
	ld [wTopMenuItemX], a
	xor a
	ld [wMenuWatchMovingOutOfBounds], a
	ld a, [wBoxCollectionPage]
	ld b, a
	ld a, [wCurrentBoxNum]
	and BOX_NUM_MASK
	ld c, a
	and BOXES_PER_COLLECTION
	cp b
	ld a, 0
	jr nz, .cursor
	ld a, c
	and BOXES_PER_COLLECTION - 1
.cursor
	ld [wCurrentMenuItem], a
	ld [wLastMenuItem], a
	ld a, 1
	ldh [hAutoBGTransferEnabled], a
	ret

NormalBoxesText: db "NORMAL BOXES@"
ShinyBoxesText: db "SHINY BOXES@"
CollectionProgressText: db "DEX:@"
CollectionTotalText: db "/151@"
SelectCollectionText: db "SELECT: SWITCH@"
BackCollectionText: db "B: BACK@"
NormalBoxNames:
	db   "BOX 1"
	next "BOX 2"
	next "BOX 3"
	next "BOX 4"
	next "BOX 5"
	next "BOX 6"
	next "BOX 7"
	next "BOX 8@"
ShinyBoxNames:
	db   "BOX 9"
	next "BOX 10"
	next "BOX 11"
	next "BOX 12"
	next "BOX 13"
	next "BOX 14"
	next "BOX 15"
	next "BOX 16@"

; A = logical box. Returns the authoritative count and the box's address.
; For inactive boxes, the caller must close SRAM after reading.
ReadStorageBox:
	ld b, a
	ld a, [wCurrentBoxNum]
	and BOX_NUM_MASK
	cp b
	ld hl, wBoxDataStart
	jr z, .count
	ld a, b
	call OpenStorageBox
.count
	ld a, [hl]
	cp MONS_PER_BOX + 1
	ret c
	xor a
	ret

GetMonCountsForAllBoxes:
	xor a
.loop
	push af
	call ReadStorageBox
	ld c, a
	pop af
	push af
	ld e, a
	ld d, 0
	ld hl, wBoxMonCounts
	add hl, de
	ld [hl], c
	call CloseStorageBox
	pop af
	inc a
	cp NUM_BOXES
	jr c, .loop
	ret

; Count unique Pokédex species of the correct shiny class in this page.
; wBuffer is menu scratch, used only while building this screen.
GetCollectionProgress:
	ld hl, wBuffer
	ld bc, (NUM_POKEMON + 7) / 8
	xor a
	call FillMemory
	ld a, [wBoxCollectionPage]
.boxLoop
	push af
	call ReadStorageBox
	and a
	jr z, .nextBox
	ld b, a
	ld de, wBoxMons - wBoxDataStart
	add hl, de
.monLoop
	push bc
	push hl
	call GetMonIdentityFromStruct
	call IsShinyMon
	ld a, [wBoxCollectionPage]
	jr z, .shiny
	and a
	jr nz, .nextMon
	jr .mark
.shiny
	and a
	jr z, .nextMon
.mark
	ld a, d
	and a
	jr z, .nextMon
	cp NUM_POKEMON_INDEXES + 1
	jr nc, .nextMon
	ld [wPokedexNum], a
	predef IndexToPokedex
	ld a, [wPokedexNum]
	and a
	jr z, .nextMon
	cp NUM_POKEMON + 1
	jr nc, .nextMon
	dec a
	ld c, a
	ld b, FLAG_SET
	ld hl, wBuffer
	predef FlagActionPredef
.nextMon
	pop hl
	ld de, BOXMON_STRUCT_LENGTH
	add hl, de
	pop bc
	dec b
	jr nz, .monLoop
.nextBox
	call CloseStorageBox
	pop af
	inc a
	ld b, a
	and BOXES_PER_COLLECTION - 1
	ld a, b
	jr nz, .boxLoop
	ld hl, wBuffer
	ld b, (NUM_POKEMON + 7) / 8
	jp CountSetBits
