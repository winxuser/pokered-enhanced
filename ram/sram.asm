SECTION "Sprite Buffers", SRAM

sSpriteBuffer0:: ds SPRITEBUFFERSIZE
sSpriteBuffer1:: ds SPRITEBUFFERSIZE
sSpriteBuffer2:: ds SPRITEBUFFERSIZE

	ds $100

sHallOfFame:: ds HOF_TEAM * HOF_TEAM_CAPACITY


SECTION "Expanded Bag", SRAM
sBagWorking::
sBagCount:: db
sBagItems:: ds TOTAL_BAG_CAPACITY * 2 + 1
sBagSaved:: ds EXPANDED_BAG_SIZE
sBagSavedChecksum:: db
sBagSaveFormat:: db

SECTION "Save Data", SRAM

	ds $598

sGameData::
sPlayerName::  ds NAME_LENGTH
sMainData::    ds wMainDataEnd - wMainDataStart
sSpriteData::  ds wSpriteDataEnd - wSpriteDataStart
sPartyData::   ds wPartyDataEnd - wPartyDataStart
sCurBoxData::  ds wBoxDataEnd - wBoxDataStart
sTileAnimations:: db
sGameDataEnd::
sMainDataCheckSum:: db


; The PC boxes will not fit into one SRAM bank,
; so they use multiple SECTIONs
DEF box_n = 0
MACRO boxes
	REPT \1
		DEF box_n += 1
	sBox{d:box_n}:: ds wBoxDataEnd - wBoxDataStart
	ENDR
ENDM

SECTION "Saved Boxes 1", SRAM

; sBox1 - sBox6
	boxes 6
sBank2AllBoxesChecksum:: db
sBank2IndividualBoxChecksums:: ds 6

SECTION "Saved Boxes 2", SRAM

; sBox7 - sBox12
	boxes 6
sBank3AllBoxesChecksum:: db
sBank3IndividualBoxChecksums:: ds 6

; Keep the original 12 slots and their checksums at their old addresses.
SECTION "Extra Boxes 1", SRAM
	boxes 2 ; sBox13 - sBox14
sBox13Checksum:: db
sBox14Checksum:: db

SECTION "Extra Boxes 2", SRAM
	boxes 1 ; sBox15
sBox15Checksum:: db

SECTION "Extra Boxes 3", SRAM
	boxes 1 ; sBox16
sBox16Checksum:: db

	ASSERT box_n == NUM_BOXES

ENDSECTION
