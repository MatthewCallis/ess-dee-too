; Boot uploads in cartridge order. The 65816 directory selects the transfer order 0 through 5.
; The two-byte lengths describe payloads at cartridge addresses before the SPC700 ARAM mapping.

; The IPL sender uploads the resident driver and its tables to ARAM $0200.
dataStruct SpcIplSegment0, { payload_bytes = SpcIplSegment2.payload_bytes - (SpcIplSegment0.payload_bytes + sizeof(AudioLengthHeader)) }

incsrc "resident-driver.asm"

; Eleven boot-resident BRR samples. The IPL sender uploads 1,521 payload bytes at ARAM $4800 and
; uses this header's length to set the sample cache boundary.
dataStruct SpcIplSegment2, {
  payload_bytes = SpcIplSegment3.payload_bytes - SpcIplSegment2.sample_00,
  sample_00 = [$02, $00, $00, $00, $00, $00, $00, $00, $00, $8A, $34, $44, $44, $54, $33, $54, $44,
    $43, $96, $7C, $CC, $CC, $CC, $CC, $CC, $CC, $CC, $8B, $DC, $CB, $CC, $DC, $CC, $CC, $CC, $CD],
  sample_01 = [$02, $00, $00, $00, $00, $00, $00, $00, $00, $96, $6C, $CC, $CC, $CC, $CC, $CC, $CC,
    $CC, $8A, $DC, $CB, $CD, $CC, $CC, $CC, $CC, $DC, $8B, $CC, $CC, $CC, $CC, $CD, $CC, $CC, $CC],
  sample_02 = [$02, $00, $00, $00, $00, $00, $00, $00, $00, $8A, $EB, $CC, $BC, $CD, $CC, $CC, $CC,
    $DC, $8A, $CB, $CD, $CC, $CD, $BC, $CD, $CC, $CC, $8B, $CC, $CC, $CD, $CC, $CC, $CC, $CC, $CD],
  sample_03 = [$02, $00, $00, $00, $00, $00, $00, $00, $00, $7A, $53, $32, $22, $44, $44, $42, $01,
    $10, $7A, $01, $1F, $EC, $DD, $DD, $DD, $EC, $BC, $7A, $CC, $EE, $DD, $ED, $DD, $F0, $00, $11,
    $7A, $3F, $01, $23, $23, $32, $11, $22, $24, $7A, $44, $32, $22, $44, $44, $42, $01, $10, $7B,
    $02, $0E, $EE, $CC, $DF, $DD, $DC, $BC],
  sample_04 = [$02, $00, $00, $00, $00, $00, $00, $00, $00, $BA, $E0, $21, $FD, $DF, $24, $2F, $D0,
    $23, $BA, $E2, $EC, $F1, $20, $FE, $02, $42, $0D, $BA, $E0, $21, $FD, $DF, $24, $2F, $D0, $23,
    $BB, $E2, $EC, $F1, $20, $FE, $02, $42, $0D],
  sample_05 = [$02, $00, $00, $00, $00, $00, $00, $00, $00, $97, $6C, $CC, $CC, $CC, $CC, $CC, $CC,
    $CC],
  sample_06 = [$02, $00, $00, $00, $00, $00, $00, $00, $00, $8B, $EB, $CC, $BC, $CD, $CC, $CC, $CC,
    $DC],
  sample_07 = [$02, $00, $00, $00, $00, $00, $00, $00, $00, $AA, $2E, $21, $D1, $2F, $0E, $F3, $42,
    $AC, $AA, $40, $02, $1E, $DF, $65, $FF, $F0, $FD, $9A, $47, $9E, $10, $53, $FD, $34, $EE, $F3,
    $AA, $F0, $2E, $E4, $EC, $22, $EF, $02, $3D, $96, $BE, $BA, $DA, $B0, $20, $DF, $63, $CE, $AA,
    $32, $ED, $04, $2F, $BD, $53, $DE, $E2, $A6, $33, $ED, $CE, $2F, $E0, $DE, $12, $00, $AA, $1C,
    $D7, $1A, $B2, $63, $DE, $EF, $6F, $A6, $D1, $3F, $DF, $10, $DE, $45, $13, $52, $AA, $00, $23,
    $B0, $1C, $33, $C4, $4C, $00, $A6, $F3, $DB, $0E, $F0, $02, $EB, $E2, $4F, $AA, $91, $21, $2E,
    $14, $CC, $1F, $31, $D6, $AA, $3D, $B2, $3C, $F2, $11, $E2, $3D, $14, $B6, $0E, $04, $31, $0F,
    $00, $F1, $EC, $02, $A6, $F0, $34, $1A, $D0, $AB, $10, $DD, $CD, $B6, $11, $FF, $00, $11, $01,
    $EF, $52, $F0, $AA, $F2, $50, $FA, $15, $FA, $F5, $50, $D2, $BA, $1E, $02, $0F, $EF, $12, $1C,
    $D4, $10, $A6, $21, $F0, $FF, $43, $FF, $E0, $45, $51, $AA, $24, $DC, $14, $1F, $21, $D1, $5C,
    $D6, $AA, $2C, $10, $10, $E3, $DD, $52, $3E, $EF, $AA, $E3, $BC, $5F, $E2, $FF, $11, $ED, $23,
    $B6, $02, $50, $E3, $3F, $DE, $0F, $DF, $12, $AA, $B0, $3C, $13, $01, $02, $B9, $75, $CA, $B6,
    $D1, $1D, $01, $EF, $0F, $F0, $F0, $21, $A6, $EF, $20, $CD, $E1, $20, $64, $F2, $34, $A6, $0B,
    $15, $1B, $B2, $63, $CE, $44, $F9, $BA, $33, $E0, $2E, $02, $ED, $03, $30, $CF, $AA, $13, $1E,
    $12, $D0, $51, $B1, $2F, $3F, $BA, $D0, $02, $3D, $C3, $41, $FF, $00, $FD, $BA, $23, $FD, $33,
    $EE, $01, $0D, $F4, $0E, $A6, $EE, $23, $ED, $DD, $05, $2C, $EF, $F2, $A6, $53, $DC, $F2, $43,
    $0F, $05, $60, $04, $AA, $F0, $FE, $42, $B0, $30, $DF, $11, $E4, $B6, $FC, $14, $1E, $E4, $50,
    $11, $14, $31, $BA, $FF, $41, $F0, $CE, $51, $E0, $03, $1F, $BA, $3F, $D0, $12, $DD, $20, $31,
    $CD, $14, $A6, $51, $FB, $03, $24, $FF, $52, $F0, $0E, $96, $F6, $6F, $AD, $47, $21, $1C, $9E,
    $5F, $AA, $A0, $33, $EC, $10, $33, $DF, $0C, $D2, $BA, $2E, $D2, $10, $10, $D0, $10, $11, $DC,
    $B6, $F4, $1E, $02, $0F, $03, $31, $EE, $F0, $AA, $31, $D0, $1C, $04, $0B, $F5, $4D, $D1, $A6,
    $34, $33, $42, $05, $5F, $CD, $EE, $CB, $BA, $11, $F0, $0F, $1F, $04, $0C, $F3, $1E, $AA, $0D,
    $02, $02, $FB, $F3, $30, $22, $BB, $A6, $DF, $03, $2D, $DF, $03, $41, $23, $0E, $96, $0D, $E1,
    $CE, $60, $14, $EF, $25, $40, $A6, $0E, $E1, $54, $CA, $E2, $30, $25, $3F, $A6, $E0, $30, $D0,
    $01, $41, $14, $30, $E2, $BA, $3F, $CE, $43, $0D, $D1, $1F, $13, $FF, $AA, $F2, $62, $DB, $DE,
    $E2, $20, $E4, $5B, $A6, $BD, $F0, $33, $1F, $14, $2F, $0E, $DF, $AA, $00, $EE, $33, $FF, $FD,
    $05, $20, $CD, $96, $E2, $F0, $31, $ED, $F7, $6C, $F4, $04, $B6, $FC, $02, $FD, $F2, $20, $FF,
    $0F, $E0, $A6, $10, $BC, $EF, $11, $DE, $00, $0F, $C1, $AA, $3C, $E5, $3F, $EF, $30, $D0, $42,
    $E0, $9A, $BE, $5E, $F5, $43, $BA, $34, $0D, $FF, $A6, $E0, $0D, $D0, $00, $CD, $33, $43, $CD,
    $BA, $20, $0F, $F1, $F0, $10, $F1, $F1, $40, $A6, $40, $D1, $5E, $AD, $11, $CA, $E2, $30, $AA,
    $15, $FF, $0E, $F2, $21, $DD, $F1, $12, $AA, $2E, $11, $E1, $1F, $1D, $F3, $51, $AC, $AB, $40,
    $12, $0E, $D0, $64, $E0, $00, $ED],
  sample_08 = [$02, $00, $00, $00, $00, $00, $00, $00, $00, $9A, $10, $10, $11, $10, $FF, $1F, $F0,
    $43, $8A, $0D, $E2, $13, $41, $DD, $01, $FE, $25, $8A, $52, $0E, $D0, $21, $F0, $1E, $D0, $34,
    $8A, $32, $22, $1F, $ED, $04, $31, $25, $30, $7A, $C2, $54, $FC, $F2, $10, $35, $5F, $CF, $7A,
    $2F, $CE, $36, $32, $1D, $AB, $F0, $03, $8A, $21, $EC, $E1, $43, $0E, $EE, $EF, $14, $8A, $41,
    $EE, $E0, $00, $FF, $EF, $FF, $02, $8A, $0D, $D0, $20, $DD, $EE, $EE, $00, $F0, $8A, $11, $1F,
    $CB, $CD, $01, $21, $10, $ED, $7A, $BF, $23, $1F, $DC, $E3, $31, $DF, $56, $9A, $FD, $D1, $43,
    $FE, $01, $0F, $F2, $21, $9A, $FE, $E1, $31, $CC, $F3, $42, $0E, $EE, $7A, $E4, $4F, $AD, $34,
    $FB, $C1, $33, $21, $8A, $10, $EE, $23, $20, $F0, $24, $2F, $DF, $8A, $23, $11, $22, $FE, $14,
    $42, $01, $21, $7A, $D0, $57, $3C, $B2, $73, $FC, $E0, $EF, $8A, $12, $00, $24, $2E, $DE, $23,
    $1E, $EF, $8A, $01, $00, $00, $F0, $10, $ED, $15, $50, $86, $43, $44, $2E, $CE, $35, $31, $10,
    $DB, $8A, $13, $11, $33, $EC, $E2, $30, $DF, $12, $8A, $1F, $DD, $01, $11, $0E, $DD, $E1, $44,
    $7A, $1B, $9B, $E1, $2F, $DE, $36, $4E, $C1, $8A, $34, $2F, $EF, $F0, $13, $1F, $E1, $22, $8A,
    $00, $13, $1F, $DD, $F0, $13, $42, $FD, $8A, $E1, $0F, $E1, $1E, $AD, $14, $1E, $CE, $8A, $12,
    $EB, $D1, $21, $0F, $FC, $CF, $32, $8A, $1F, $DB, $CE, $00, $FE, $F0, $11, $1E, $8A, $BB, $E1,
    $20, $EC, $E1, $0E, $E0, $0E, $8A, $DD, $EC, $C0, $21, $F0, $11, $01, $0E, $8A, $DE, $F3, $FE,
    $04, $3F, $F0, $1F, $F0, $9A, $01, $10, $02, $1F, $F0, $1F, $F0, $43, $8B, $FC, $F2, $23, $31,
    $DE, $F1, $FF, $15],
  sample_09 = [$02, $00, $00, $00, $00, $00, $00, $00, $00, $B6, $BC, $10, $B2, $60, $DF, $22, $1F,
    $1E, $C6, $C0, $21, $0F, $33, $EC, $F3, $1F, $0E, $B6, $F4, $FE, $75, $AA, $31, $BE, $42, $D1,
    $C2, $44, $DC, $20, $C1, $53, $ED, $FE, $17, $C2, $60, $DE, $EE, $E0, $31, $EF, $FD, $F4, $C2,
    $3D, $C0, $1F, $F2, $41, $CE, $0E, $04, $B2, $4B, $BF, $01, $41, $E3, $3B, $B1, $30, $C2, $00,
    $FF, $13, $2E, $D1, $3F, $E3, $30, $B2, $EE, $F1, $1B, $C7, $7F, $DD, $04, $1C, $C6, $23, $EB,
    $F5, $3D, $E1, $2F, $D1, $2F, $C6, $01, $0F, $F1, $20, $E1, $2D, $C0, $32, $C2, $02, $41, $DC,
    $F3, $42, $0F, $DD, $14, $C2, $1F, $34, $FC, $E1, $10, $0F, $EE, $F1, $C6, $20, $FE, $E1, $0F,
    $33, $EE, $00, $24, $C2, $50, $DD, $EF, $02, $44, $31, $DB, $E1, $CA, $DF, $1F, $E3, $4F, $FD,
    $C3, $5D, $F3, $B6, $5C, $A2, $5D, $E7, $4C, $AC, $D3, $63, $B2, $41, $F0, $01, $3F, $9C, $0C,
    $D4, $32, $BA, $4B, $D5, $1D, $04, $1C, $13, $DE, $E1, $B6, $53, $D0, $EE, $34, $10, $FC, $D0,
    $00, $C6, $22, $F0, $2F, $DF, $43, $DC, $01, $00, $C6, $23, $1E, $DF, $2F, $D2, $40, $D1, $30,
    $B6, $CC, $00, $B2, $71, $DF, $22, $0F, $1E, $C7, $C0, $21, $0F, $33, $EC, $F3, $1F, $0E],
  sample_0a = [$02, $00, $00, $00, $00, $00, $00, $00, $00, $C2, $53, $63, $AF, $1A, $36, $3E, $B2,
    $23, $C6, $5A, $B4, $EC, $35, $EE, $0D, $33, $90, $C6, $A0, $E3, $10, $9D, $4C, $C2, $45, $E0,
    $C2, $6F, $C6, $2E, $53, $ED, $BB, $11, $9E, $DA, $FC, $22, $2E, $D3, $F4, $C2, $3C, $33, $C2,
    $1B, $F3, $27, $4B, $E0, $BC, $22, $EE, $C6, $E1, $6B, $AA, $3D, $21, $2B, $B4, $EB, $C2, $AE,
    $32, $05, $2B, $36, $F3, $5F, $DC, $C2, $BF, $3C, $B1, $CB, $E3, $73, $37, $0B, $C2, $2D, $D6,
    $62, $BE, $43, $66, $DC, $1D, $D2, $D0, $20, $FF, $F1, $0C, $F3, $12, $33, $C2, $4B, $DF, $99,
    $C2, $40, $34, $BF, $60, $C6, $14, $CD, $FE, $26, $CB, $5F, $B2, $45, $C2, $42, $63, $AF, $1A,
    $36, $2D, $B3, $34, $C7, $59, $B4, $EB, $35, $EE, $0E, $33, $90]
}

; Directory for eleven boot-resident samples. Each four-byte entry contains the start and loop
; addresses. The IPL sender installs the directory at ARAM $1900.
dataStruct SpcIplSegment3, {
  payload_bytes = SpcIplSegment4.payload_bytes - SpcIplSegment3.sample_00_start,
  sample_00_start = SPC_RESIDENT_BRR_BASE,
  sample_00_loop = SPC_RESIDENT_BRR_BASE,
  sample_01_start = SPC_RESIDENT_BRR_BASE + (SpcIplSegment2.sample_01 - SpcIplSegment2.sample_00),
  sample_01_loop = SPC_RESIDENT_BRR_BASE + (SpcIplSegment2.sample_01 - SpcIplSegment2.sample_00),
  sample_02_start = SPC_RESIDENT_BRR_BASE + (SpcIplSegment2.sample_02 - SpcIplSegment2.sample_00),
  sample_02_loop = SPC_RESIDENT_BRR_BASE + (SpcIplSegment2.sample_02 - SpcIplSegment2.sample_00),
  sample_03_start = SPC_RESIDENT_BRR_BASE + (SpcIplSegment2.sample_03 - SpcIplSegment2.sample_00),
  sample_03_loop = SPC_RESIDENT_BRR_BASE + (SpcIplSegment2.sample_03 - SpcIplSegment2.sample_00) + $1B,
  sample_04_start = SPC_RESIDENT_BRR_BASE + (SpcIplSegment2.sample_04 - SpcIplSegment2.sample_00),
  sample_04_loop = SPC_RESIDENT_BRR_BASE + (SpcIplSegment2.sample_04 - SpcIplSegment2.sample_00) + $1B,
  sample_05_start = SPC_RESIDENT_BRR_BASE + (SpcIplSegment2.sample_05 - SpcIplSegment2.sample_00),
  sample_05_loop = SPC_RESIDENT_BRR_BASE + (SpcIplSegment2.sample_05 - SpcIplSegment2.sample_00),
  sample_06_start = SPC_RESIDENT_BRR_BASE + (SpcIplSegment2.sample_06 - SpcIplSegment2.sample_00),
  sample_06_loop = SPC_RESIDENT_BRR_BASE + (SpcIplSegment2.sample_06 - SpcIplSegment2.sample_00),
  sample_07_start = SPC_RESIDENT_BRR_BASE + (SpcIplSegment2.sample_07 - SpcIplSegment2.sample_00),
  sample_07_loop = SPC_RESIDENT_BRR_BASE + (SpcIplSegment2.sample_07 - SpcIplSegment2.sample_00) + $1B,
  sample_08_start = SPC_RESIDENT_BRR_BASE + (SpcIplSegment2.sample_08 - SpcIplSegment2.sample_00),
  sample_08_loop = SPC_RESIDENT_BRR_BASE + (SpcIplSegment2.sample_08 - SpcIplSegment2.sample_00) + $1B,
  sample_09_start = SPC_RESIDENT_BRR_BASE + (SpcIplSegment2.sample_09 - SpcIplSegment2.sample_00),
  sample_09_loop = SPC_RESIDENT_BRR_BASE + (SpcIplSegment2.sample_09 - SpcIplSegment2.sample_00) + $1B,
  sample_0a_start = SPC_RESIDENT_BRR_BASE + (SpcIplSegment2.sample_0a - SpcIplSegment2.sample_00),
  sample_0a_loop = SPC_RESIDENT_BRR_BASE + (SpcIplSegment2.sample_0a - SpcIplSegment2.sample_00) + $1B
}

; Initial ADSR register pairs. The instrument handler reads them from ARAM $1880.
dataStruct SpcIplSegment4, {
  payload_bytes = SpcIplSegment5.payload_bytes - SpcIplSegment4.upload_bytes,
  upload_bytes = [$FF, $E0, $FF, $E0, $FF, $E0, $FF, $E0, $FF, $E0, $FF, $E0, $FF, $E0, $FF, $E0,
    $FF, $E0, $FF, $E0, $FF, $E0, $FF, $E0]
}

; Initial instrument pitch parameters. The instrument handler reads two bytes per entry at ARAM $1800.
dataStruct SpcIplSegment5, {
  payload_bytes = SpcIplSegment1.payload_bytes - SpcIplSegment5.upload_bytes,
  upload_bytes = [$E0, $A0, $E0, $A0, $E0, $A0, $E0, $A0, $00, $00, $E0, $A0, $E0, $A0, $00, $00,
    $00, $00, $00, $00, $00, $00, $00, $00]
}

; The final upload supplies the resident sound-effect directory and sequence pool at ARAM $2C00.
incsrc "../assets/native/sfx/sound-effect-upload.asm"
