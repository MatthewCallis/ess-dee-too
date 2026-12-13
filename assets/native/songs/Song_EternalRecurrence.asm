; SONG-0B - Eternal Recurrence.
  emit SpcSongHeader, {
    payload_bytes = Song_EternalRecurrence_End - Song_EternalRecurrence - 2,
    pointer_origin = (Song_EternalRecurrence_Channel1 & $FFFF),
    channel_starts = [
      (Song_EternalRecurrence_Channel1 & $FFFF), (Song_EternalRecurrence_Channel2 & $FFFF),
      (Song_EternalRecurrence_Channel3 & $FFFF), (Song_EternalRecurrence_Channel4 & $FFFF),
      (Song_EternalRecurrence_Channel5 & $FFFF), (Song_EternalRecurrence_Channel6 & $FFFF),
      (Song_EternalRecurrence_Channel7 & $FFFF), (Song_EternalRecurrence_Channel8 & $FFFF)
    ],
    channel_end = (Song_EternalRecurrence_End & $FFFF)
  }

Song_EternalRecurrence_Channel1:
  emit SpcTempo, { tempo = $35 }
  emit SpcNotes, { events = [$D1] }
  emit SpcPan, { pan = $90 }
  emit SpcPitchModulationOn
  emit SpcGlobalVolume, { volume = $96 }
  emit SpcChannelVolume, { volume = $26 }
  emit SpcInstrument, { slot = $21 }
  emit SpcOctave, { octave = $05 }
  emit SpcNotes, { events = [$91] }
  emit SpcOctaveIncrement
  emit SpcChannelVolume, { volume = $28 }
  emit SpcNotes, { events = [$28] }
  emit SpcChannelVolume, { volume = $2A }
  emit SpcNotes, { events = [$46] }
  emit SpcChannelVolume, { volume = $2C }
  emit SpcNotes, { events = [$91] }
  emit SpcOctaveDecrement
  emit SpcChannelVolume, { volume = $2E }
  emit SpcNotes, { events = [$91] }
  emit SpcOctaveIncrement
  emit SpcChannelVolume, { volume = $30 }
  emit SpcNotes, { events = [$28] }
  emit SpcChannelVolume, { volume = $32 }
  emit SpcNotes, { events = [$46] }
  emit SpcChannelVolume, { volume = $34 }
  emit SpcNotes, { events = [$91] }
  emit SpcOctaveDecrement
  emit SpcChannelVolume, { volume = $36 }
  emit SpcNotes, { events = [$91] }
  emit SpcOctaveIncrement
  emit SpcChannelVolume, { volume = $38 }
  emit SpcNotes, { events = [$28] }
  emit SpcChannelVolume, { volume = $3A }
  emit SpcNotes, { events = [$46] }
  emit SpcChannelVolume, { volume = $3C }
  emit SpcNotes, { events = [$91] }
  emit SpcOctaveDecrement
  emit SpcChannelVolume, { volume = $3E }
  emit SpcNotes, { events = [$91] }
  emit SpcChannelVolume, { volume = $40 }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$28] }
  emit SpcChannelVolume, { volume = $42 }
  emit SpcNotes, { events = [$46] }
  emit SpcChannelVolume, { volume = $44 }
  emit SpcNotes, { events = [$91] }
  emit SpcChannelVolume, { volume = $46 }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$91] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$28, $46, $91] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$91] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$28, $46, $91] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$91] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$28, $46, $91] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$91] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$28, $46, $91] }
  emit SpcChannelVolume, { volume = $41 }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$91] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$28, $46, $91] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$91] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$28, $46, $91] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$91] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$28, $46, $91] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$91] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$28, $46, $91] }
  emit SpcChannelVolume, { volume = $3E }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$91] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$28, $46, $91] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$91] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$28, $46, $91] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$91] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$28, $46, $91] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$91] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$28, $46, $91] }
  emit SpcChannelVolume, { volume = $50 }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$91] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$28, $46, $91] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$91] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$28, $46, $91] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$91] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$28, $46, $91] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$91] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$28, $46, $91] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$91] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$28, $64, $91] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$91] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$28, $64, $91] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$91] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$28, $64, $91] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$91] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$28, $64, $91] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$91] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$28, $46, $91] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$91] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$28, $46, $91] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$91] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$28, $46, $91] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$91] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$28, $46, $91] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$91] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$28, $64, $91] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$91] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$28, $64, $91] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$91] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$28, $64, $91] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$91] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$28, $64, $91] }
  emit SpcChannelVolume, { volume = $55 }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$AF] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0A, $55, $91] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$AF] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0A, $55, $91] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$AF] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0A, $55, $91] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$AF] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0A, $55, $91] }
  emit SpcChannelVolume, { volume = $4C }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$73, $91] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$46, $91] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$73, $91] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$46, $91] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$73, $91] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$46, $91] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$73, $91] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$46, $91] }
  emit SpcChannelVolume, { volume = $55 }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$91, $A0] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$55, $91] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$91, $A0] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$55, $91] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$91, $A0] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$55, $91] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$91, $A0] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$55, $91] }
  emit SpcChannelVolume, { volume = $5F }
  emit SpcNotes, { events = [$28, $37, $73, $A0, $28, $37, $73, $A0, $28, $37, $73, $A0] }
  emit SpcNotes, { events = [$28, $37, $73, $A0] }
  emit SpcChannelVolume, { volume = $67 }
  emit SpcNotes, { events = [$55, $73, $A0] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0A] }
  emit SpcChannelVolume, { volume = $6A }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$55, $73, $A0] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0A] }
  emit SpcChannelVolume, { volume = $6D }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$55, $73, $A0] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0A] }
  emit SpcChannelVolume, { volume = $70 }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$55, $73, $A0] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0A] }
  emit SpcChannelVolume, { volume = $73 }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$73, $28, $0A] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$73] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0A, $28, $73, $28, $73, $28, $0A] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$73] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0A, $28, $73, $28, $73, $28, $0A] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$73] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0A, $28, $73, $28, $73, $28, $0A] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$73] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0A, $28, $73, $28] }

Song_EternalRecurrence_Phrase01:
  emit SpcChannelVolume, { volume = $73 }
  emit SpcNotes, { events = [$C3] }
  emit SpcOctave, { octave = $06 }
  emit SpcNotes, { events = [$32, $23, $05] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$7D, $69] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$05] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$9B, $8C, $50, $1E] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$32, $23, $05] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$7D, $69] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$05] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$9B, $8C, $50] }
  emit SpcChannelVolume, { volume = $18 }
  emit SpcInstrument, { slot = $25 }
  emit SpcOctaveIncrement
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$27] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$72, $54, $09, $72, $54] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$27] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$72, $54, $09, $72, $54] }
  emit SpcChannelVolume, { volume = $12 }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$09] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$54, $36] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$9F] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$54, $36] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$09] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$54, $36] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$9F] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$54, $36] }
  emit SpcChannelVolume, { volume = $5A }
  emit SpcInstrument, { slot = $21 }
  emit SpcNotes, { events = [$19, $28, $19, $28, $19, $28, $19, $28] }
  emit SpcChannelVolume, { volume = $5F }
  emit SpcNotes, { events = [$19, $28, $19, $28, $37, $46, $37, $46] }
  emit SpcChannelVolume, { volume = $64 }
  emit SpcNotes, { events = [$55, $64, $55, $64] }
  emit SpcChannelVolume, { volume = $69 }
  emit SpcNotes, { events = [$75, $84, $93, $A2, $B1] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0C, $1B, $2A, $35, $26] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$AD, $8F, $82] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$AF] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$46, $AF, $81, $45] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$90, $A7] }
  emit SpcJump, { target = (Song_EternalRecurrence_Phrase01 & $FFFF) }

Song_EternalRecurrence_Channel2:
  emit SpcNotes, { events = [$D1] }
  emit SpcPan, { pan = $D0 }
  emit SpcChannelVolume, { volume = $7D }
  emit SpcInstrument, { slot = $20 }
  emit SpcPitchModulationOn
  emit SpcOctave, { octave = $03 }
  emit SpcADSRAttack, { value = $01 }
  emit SpcNotes, { events = [$87, $B4, $B4, $B4] }
  emit SpcADSRAttack, { value = $08 }
  emit SpcNotes, { events = [$87] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$1E] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$87] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$1E] }
  emit SpcReloadInstrumentADSR
  emit SpcChannelVolume, { volume = $78 }
  emit SpcNotes, { events = [$87] }
  emit SpcChannelVolume, { volume = $5A }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$00] }
  emit SpcChannelVolume, { volume = $69 }
  emit SpcNotes, { events = [$1E] }
  emit SpcChannelVolume, { volume = $78 }
  emit SpcNotes, { events = [$2D] }
  emit SpcADSRAttack, { value = $03 }
  emit SpcChannelVolume, { volume = $96 }
  emit SpcNotes, { events = [$00] }
  emit SpcReloadInstrumentADSR
  emit SpcChannelVolume, { volume = $8C }
  emit SpcNotes, { events = [$1E, $B4] }

Song_EternalRecurrence_Phrase02:
  emit SpcChannelVolume, { volume = $82 }
  emit SpcOctave, { octave = $04 }
  emit SpcNotes, { events = [$7D, $9B, $6E, $7D] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$32, $23, $05] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$7D, $6E, $8C, $50, $6E] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$05] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$9B, $8C, $50, $7D, $9B, $6E, $7D] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$32, $23, $05] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$7D, $6E, $8C, $50, $6E] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$05] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$9B, $8C, $50] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$34, $55, $70] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0A, $08] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$A0, $91, $71, $35] }
  emit SpcChannelVolume, { volume = $7D }
  emit SpcNotes, { events = [$16, $37, $52, $A0, $9E, $82, $73, $53, $17] }
  emit SpcChannelVolume, { volume = $6E }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$AC] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$19, $25, $46, $64, $46, $64, $82, $64, $46, $64, $82] }
  emit SpcChannelVolume, { volume = $82 }
  emit SpcNotes, { events = [$8F, $82, $46, $62, $AD] }
  emit SpcChannelVolume, { volume = $8C }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$26, $17] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$AD, $8F, $7A, $64, $82, $91, $AF] }
  emit SpcChannelVolume, { volume = $7D }
  emit SpcNotes, { events = [$90] }
  emit SpcChannelVolume, { volume = $73 }
  emit SpcNotes, { events = [$81] }
  emit SpcChannelVolume, { volume = $6E }
  emit SpcNotes, { events = [$63] }
  emit SpcJump, { target = (Song_EternalRecurrence_Phrase02 & $FFFF) }

Song_EternalRecurrence_Channel3:
  emit SpcNotes, { events = [$D1] }
  emit SpcPan, { pan = $B0 }
  emit SpcChannelVolume, { volume = $28 }
  emit SpcInstrument, { slot = $23 }
  emit SpcPitchModulationOn
  emit SpcADSRSustainRate, { value = $0A }
  emit SpcNotes, { events = [$C3, $C3] }
  emit SpcOctave, { octave = $05 }
  emit SpcNotes, { events = [$0A, $28, $46, $28, $0A] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$AF] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0A, $28, $46, $64, $73, $64, $46, $28, $0A] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$AF] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0A, $28, $46, $28, $0A] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$AF] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0A, $28, $46, $64, $73, $64, $46, $28, $0A, $28] }
  emit SpcChannelVolume, { volume = $3C }
  emit SpcNotes, { events = [$44, $28, $73, $44] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$8F, $AD] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$08, $26, $44, $62, $73, $64, $1F, $44, $28, $73, $44] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$8F, $AD] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$08, $AD, $71, $8F, $AF, $91, $1F] }
  emit SpcPan, { pan = $B0 }
  emit SpcInstrument, { slot = $20 }
  emit SpcChannelVolume, { volume = $33 }
  emit SpcADSRAttack, { value = $05 }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$53] }
  emit SpcADSRAttack, { value = $09 }
  emit SpcNotes, { events = [$73, $55] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$8B, $AD, $71] }
  emit SpcChannelVolume, { volume = $39 }
  emit SpcNotes, { events = [$26, $44] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0A] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$AF, $3E, $53, $71] }
  emit SpcChannelVolume, { volume = $37 }
  emit SpcADSRAttack, { value = $09 }
  emit SpcNotes, { events = [$8F, $73] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0A, $22, $53, $44, $08] }
  emit SpcADSRAttack, { value = $0A }
  emit SpcChannelVolume, { volume = $3C }
  emit SpcNotes, { events = [$26, $0A, $55, $6D, $71, $53, $26] }
  emit SpcADSRAttack, { value = $0B }
  emit SpcChannelVolume, { volume = $46 }
  emit SpcNotes, { events = [$35] }
  emit SpcChannelVolume, { volume = $49 }
  emit SpcNotes, { events = [$28] }
  emit SpcChannelVolume, { volume = $4E }
  emit SpcNotes, { events = [$73] }
  emit SpcChannelVolume, { volume = $52 }
  emit SpcNotes, { events = [$7A] }
  emit SpcChannelVolume, { volume = $55 }
  emit SpcNotes, { events = [$9B] }
  emit SpcChannelVolume, { volume = $E1 }
  emit SpcInstrument, { slot = $24 }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$6E, $23, $50, $05, $6E, $23, $50, $05] }

Song_EternalRecurrence_Phrase03:
  emit SpcChannelVolume, { volume = $3C }
  emit SpcInstrument, { slot = $23 }
  emit SpcOctave, { octave = $06 }
  emit SpcNotes, { events = [$0C, $2A] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$A2] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0C] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$84, $A2] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0C, $2A] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$A2] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0C] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$84, $A2] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0C, $2A] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$A2] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0C] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$84, $A2] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0C, $2A] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$A2] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0C] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$84, $A2] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0C, $2A] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$A2] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0C] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$84, $A2] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0C, $2A] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$A2] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0C] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$84, $A2] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0C, $2A] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$A2] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0C] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$84, $A2] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0C, $2A] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$A2] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0C] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$84, $A2] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0C, $2A] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$A2] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0C] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$84, $A2] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0C, $2A] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$A2] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0C] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$84, $A2] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0C, $2A] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$A2] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0C] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$A2] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0C] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$93, $A2, $75, $93, $A2] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0C] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$93, $A2, $75, $93, $A2] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0C] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$93, $A2, $75, $93, $A2] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0C] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$93, $A2, $75, $93, $A2] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0C] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$93, $A2, $75, $93, $A2] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0C] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$93, $A2, $75, $93, $A2] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0C] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$93, $A2, $75, $93, $A2] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0C] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$93, $A2, $75, $93, $A2] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0C] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$93, $A2, $75, $93, $A2] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0C] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$93, $A2, $75, $93, $A2] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0C] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$93, $A2] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0C, $2A] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$A2] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0C] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$84, $A2] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0C, $2A] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$A2] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0C] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$84, $A2] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0C, $2A] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$A2] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0C] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$84, $A2] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0C, $2A] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$A2] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0C] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$84, $A2] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0C, $2A] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$A2] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0C] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$84, $A2] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0C, $2A] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$A2] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0C] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$84, $A2] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0C, $2A] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$A2] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0C] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$84, $A2] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0C, $2A] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$A2] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0C] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$84, $A2] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0C, $2A] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$A2] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0C] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$84, $A2] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0C, $2A] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$A2] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0C] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$84, $A2] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0C, $2A] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$A2] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0C] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$A2] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0C] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$93, $A2, $75, $93, $A2] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0C] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$93, $A2, $75, $93, $A2] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0C] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$93, $A2, $75, $93, $A2] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0C] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$93, $A2, $75, $93, $A2] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0C] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$93, $A2, $75, $93, $A2] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0C] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$93, $A2, $75, $93, $A2] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0C] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$93, $A2, $75, $93, $A2] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0C] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$93, $A2, $75, $93, $A2] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0C] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$93, $A2, $75, $93, $A2] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0C] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$93, $A2, $75, $93, $A2] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0C] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$93, $A2] }
  emit SpcChannelVolume, { volume = $50 }
  emit SpcNotes, { events = [$34, $55, $70] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0A, $08] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$A0, $91, $71, $35] }
  emit SpcChannelVolume, { volume = $46 }
  emit SpcNotes, { events = [$16, $37, $52, $A0, $9E, $82, $73, $53, $17] }
  emit SpcChannelVolume, { volume = $3C }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$AC] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$19, $25, $46, $64, $46, $64, $82, $64, $46, $64, $82] }
  emit SpcChannelVolume, { volume = $46 }
  emit SpcNotes, { events = [$8F, $82, $46, $62, $AD] }
  emit SpcChannelVolume, { volume = $50 }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$26, $17] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$AD, $8F, $62, $46, $37, $17] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$8F, $AA, $BE] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$1B, $2A, $48, $66, $93, $B1] }
  emit SpcJump, { target = (Song_EternalRecurrence_Phrase03 & $FFFF) }

Song_EternalRecurrence_Channel4:
  emit SpcNotes, { events = [$D0] }
  emit SpcPan, { pan = $50 }
  emit SpcChannelVolume, { volume = $28 }
  emit SpcInstrument, { slot = $23 }
  emit SpcPitchModulationOn
  emit SpcADSRSustainRate, { value = $0A }
  emit SpcNotes, { events = [$C3, $C3] }
  emit SpcOctave, { octave = $04 }
  emit SpcNotes, { events = [$91, $AF] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0A] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$AF, $91, $73, $91, $AF] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0A, $28, $46, $28, $0A] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$AF, $91, $73, $91, $AF] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0A] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$AF, $91, $73, $91, $AF] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0A, $28, $46, $28, $0A] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$AF, $91, $AF] }
  emit SpcChannelVolume, { volume = $55 }
  emit SpcInstrument, { slot = $20 }
  emit SpcADSRAttack, { value = $08 }
  emit SpcNotes, { events = [$AF] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0A] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$AF] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0A] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$AF] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0A] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$AF] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0A] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$AF] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0A] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$AF] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0A] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$AF] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0A, $28, $46] }
  emit SpcChannelVolume, { volume = $64 }
  emit SpcNotes, { events = [$64, $73, $64, $73, $64, $73, $64, $73, $64, $73, $64, $73] }
  emit SpcNotes, { events = [$64, $46, $28, $0A] }
  emit SpcChannelVolume, { volume = $55 }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$AF] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0A] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$AF] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0A] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$AF] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0A] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$AF] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0A] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$AF] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0A] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$AF] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0A] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$AF] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0A, $28, $46] }
  emit SpcChannelVolume, { volume = $64 }
  emit SpcNotes, { events = [$64, $73, $64, $73, $64, $73, $64, $73, $64, $73, $64, $73] }
  emit SpcNotes, { events = [$64, $46, $28, $0A] }
  emit SpcPan, { pan = $70 }
  emit SpcChannelVolume, { volume = $3C }
  emit SpcInstrument, { slot = $22 }
  emit SpcADSRAttack, { value = $08 }
  emit SpcADSRSustainRate, { value = $0A }
  emit SpcNotes, { events = [$26, $46, $28] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$4F, $AD, $71, $26, $44] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0A] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$AF, $3E, $53, $71, $8F, $73] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0A, $22, $53, $44, $08, $26, $0A, $55, $6D, $9E, $8F, $53] }
  emit SpcChannelVolume, { volume = $46 }
  emit SpcNotes, { events = [$71, $55, $A0] }
  emit SpcOctaveIncrement
  emit SpcADSRAttack, { value = $05 }
  emit SpcChannelVolume, { volume = $55 }
  emit SpcNotes, { events = [$01] }
  emit SpcOctaveDecrement
  emit SpcADSRAttack, { value = $08 }
  emit SpcADSRSustainRate, { value = $04 }
  emit SpcChannelVolume, { volume = $4B }
  emit SpcNotes, { events = [$A5, $B4] }
  emit SpcReloadInstrumentADSR

Song_EternalRecurrence_Phrase04:
  emit SpcChannelVolume, { volume = $3C }
  emit SpcOctave, { octave = $04 }
  emit SpcNotes, { events = [$82, $A0] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0A, $28, $35, $28, $0A] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$82, $A0] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0A, $28, $35, $28, $0A] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$82, $A0] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0A, $28, $35, $28, $0A] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$82, $A0] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0A, $28, $35, $28, $0A] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$73, $91, $A0] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0A, $26, $0A] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$A0, $73, $91, $A0] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0A, $26, $0A] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$A0, $73, $91, $A0] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0A, $26, $0A] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$A0, $73, $91, $A0] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0A, $26, $0A] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$A0, $82, $A0] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0A, $28, $35, $28, $0A] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$82, $A0] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0A, $28, $35, $28, $0A] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$82, $A0] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0A, $28, $35, $28, $0A] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$82, $A0] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0A, $28, $35, $28, $0A] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$73, $91, $A0] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0A, $26, $0A] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$A0, $73, $91, $A0] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0A, $26, $0A] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$A0, $73, $91, $A0] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0A, $26, $0A] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$A0, $73, $91, $A0] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0A, $26, $0A] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$A0] }
  emit SpcChannelVolume, { volume = $3C }
  emit SpcNotes, { events = [$7F, $A0] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$07, $28, $37, $28, $0A, $55, $37, $28, $08] }
  emit SpcChannelVolume, { volume = $32 }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$61, $82, $9D] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0A, $19, $0A] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$A0] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$37, $19, $0A] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$A0, $64, $C3] }
  emit SpcChannelVolume, { volume = $3C }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$8F, $82, $91, $62, $AD] }
  emit SpcChannelVolume, { volume = $50 }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$26, $17] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$8F, $44, $5E, $80, $5D] }
  emit SpcChannelVolume, { volume = $46 }
  emit SpcNotes, { events = [$54] }
  emit SpcChannelVolume, { volume = $3C }
  emit SpcNotes, { events = [$36] }
  emit SpcJump, { target = (Song_EternalRecurrence_Phrase04 & $FFFF) }

Song_EternalRecurrence_Channel5:
  emit SpcNotes, { events = [$D1] }
  emit SpcPan, { pan = $60 }
  emit SpcChannelVolume, { volume = $00 }
  emit SpcInstrument, { slot = $23 }
  emit SpcPitchModulationOn
  emit SpcNotes, { events = [$C3] }
  emit SpcOctave, { octave = $06 }
  emit SpcNotes, { events = [$B3] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0E] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$B3, $77, $2C, $C5, $CB, $CF, $D1, $B3] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0E, $2C, $0E] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$B3, $77, $2C, $CB, $D1, $4A, $77, $4A, $77, $4A, $77, $4A] }
  emit SpcNotes, { events = [$77, $4A, $77, $4A, $77, $4A, $77, $4A, $77, $4A, $77, $4A] }
  emit SpcNotes, { events = [$77, $4A, $77, $4A, $77, $4A, $77, $4A, $77, $4A, $77, $4A] }
  emit SpcNotes, { events = [$77, $4A, $C7, $CD, $CF, $D1, $C3] }
  emit SpcChannelVolume, { volume = $3C }
  emit SpcInstrument, { slot = $23 }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$08] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$AF] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$28, $08] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$44, $71, $8F, $AD] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$08, $26, $46, $28] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$A6] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$08] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$AF] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$28, $08] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$44, $71, $8F] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$71, $44, $62, $73, $64] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$88] }
  emit SpcPan, { pan = $60 }
  emit SpcChannelVolume, { volume = $46 }
  emit SpcNotes, { events = [$55, $C0, $91, $C0, $55, $91, $C0, $55, $C0, $91, $55, $C0] }
  emit SpcNotes, { events = [$91, $C0, $55, $91, $C0, $55, $C0, $91] }
  emit SpcChannelVolume, { volume = $30 }
  emit SpcNotes, { events = [$73, $C0, $AF, $C0, $73, $AF, $C0, $73, $C0, $AF, $73, $C0] }
  emit SpcNotes, { events = [$AF, $C0, $73, $AF, $C0, $73, $C0, $AF] }
  emit SpcChannelVolume, { volume = $34 }
  emit SpcNotes, { events = [$91, $C0] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0A, $C0] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$91] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0A, $C0] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$91, $C0] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0A] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$91, $C0] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0A, $C0] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$91] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0A, $C0] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$91, $C0] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0A] }
  emit SpcChannelVolume, { volume = $37 }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$91, $C0] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$28, $C0] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$91] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$28, $C0] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$91, $C0] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$28] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$91, $C0] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$28, $C0] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$91] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$28, $C0] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$91, $C0] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$28] }
  emit SpcChannelVolume, { volume = $78 }
  emit SpcInstrument, { slot = $20 }
  emit SpcNotes, { events = [$D1, $28] }
  emit SpcChannelVolume, { volume = $7A }
  emit SpcNotes, { events = [$55] }
  emit SpcChannelVolume, { volume = $7C }
  emit SpcNotes, { events = [$37] }
  emit SpcChannelVolume, { volume = $7E }
  emit SpcNotes, { events = [$73] }
  emit SpcChannelVolume, { volume = $80 }
  emit SpcNotes, { events = [$55] }
  emit SpcChannelVolume, { volume = $82 }
  emit SpcNotes, { events = [$82] }
  emit SpcChannelVolume, { volume = $84 }
  emit SpcNotes, { events = [$73] }
  emit SpcChannelVolume, { volume = $86 }
  emit SpcNotes, { events = [$A0] }
  emit SpcChannelVolume, { volume = $88 }
  emit SpcNotes, { events = [$82] }
  emit SpcOctaveIncrement
  emit SpcChannelVolume, { volume = $8A }
  emit SpcNotes, { events = [$0A] }
  emit SpcChannelVolume, { volume = $8C }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$A0] }
  emit SpcChannelVolume, { volume = $8E }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$28] }
  emit SpcChannelVolume, { volume = $90 }
  emit SpcNotes, { events = [$0A] }
  emit SpcChannelVolume, { volume = $92 }
  emit SpcNotes, { events = [$37] }
  emit SpcChannelVolume, { volume = $94 }
  emit SpcNotes, { events = [$28] }
  emit SpcChannelVolume, { volume = $96 }
  emit SpcNotes, { events = [$57, $C2, $C0] }
  emit SpcOctaveDecrement
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$20, $B9, $BC, $BE, $C0, $B4] }

Song_EternalRecurrence_Phrase05:
  emit SpcChannelVolume, { volume = $50 }
  emit SpcInstrument, { slot = $23 }
  emit SpcOctave, { octave = $04 }
  emit SpcNotes, { events = [$A1] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0B] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$A1] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0B] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$A1] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0B] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$A1] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0B] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$A1] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0B] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$A1] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0B] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$A1] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0B] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$A1] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0B] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$A1] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0B] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$A1] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0B] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$A1] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0B] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$A1] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0B] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$A1] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0B] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$A1] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0B] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$A1] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0B] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$A1] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0B] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$A1] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0B] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$A1] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0B] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$A1] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0B] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$A1] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0B] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$A1] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0B] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$A1] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0B] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$A1] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0B] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$A1] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0B] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$74, $92, $74, $92, $74, $92, $74, $92, $74, $92, $74, $92] }
  emit SpcNotes, { events = [$74, $92, $74, $92, $74, $92, $74, $92, $74, $92, $74, $92] }
  emit SpcNotes, { events = [$74, $92, $74, $92, $74, $92, $74, $92, $74, $92, $74, $92] }
  emit SpcNotes, { events = [$74, $92, $74, $92, $74, $92, $74, $92, $74, $92, $74, $92] }
  emit SpcNotes, { events = [$A1] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0B] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$A1] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0B] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$A1] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0B] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$A1] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0B] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$A1] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0B] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$A1] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0B] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$A1] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0B] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$A1] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0B] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$A1] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0B] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$A1] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0B] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$A1] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0B] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$A1] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0B] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$A1] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0B] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$A1] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0B] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$A1] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0B] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$A1] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0B] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$A1] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0B] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$A1] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0B] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$A1] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0B] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$A1] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0B] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$A1] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0B] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$A1] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0B] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$A1] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0B] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$A1] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0B] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$74, $92, $74, $92, $74, $92, $74, $92, $74, $92, $74, $92] }
  emit SpcNotes, { events = [$74, $92, $74, $92, $74, $92, $74, $92, $74, $92, $74, $92] }
  emit SpcNotes, { events = [$74, $92, $74, $92, $74, $92, $74, $92, $74, $92, $74, $92] }
  emit SpcNotes, { events = [$74, $92, $74, $92, $74, $92, $74, $92, $74, $92, $74, $92] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$38, $56, $74, $92, $A1, $92] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0B] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$A1, $92, $A1, $92, $56, $38, $56, $74, $92, $A1, $92] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0B] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$A1, $92, $A1, $92, $56, $1A, $38, $56, $74, $83, $74, $A1] }
  emit SpcNotes, { events = [$83, $74, $83, $74, $38, $1A, $38, $56, $74, $83, $74, $A1] }
  emit SpcNotes, { events = [$83, $74, $83, $74, $38] }
  emit SpcChannelVolume, { volume = $41 }
  emit SpcInstrument, { slot = $22 }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$7F, $A0, $AC] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$19, $28, $19, $28, $46, $28, $19, $28, $82] }
  emit SpcChannelVolume, { volume = $4B }
  emit SpcNotes, { events = [$62, $46, $46, $44, $62] }
  emit SpcChannelVolume, { volume = $55 }
  emit SpcNotes, { events = [$AD, $8F, $62, $26, $31, $44, $35, $37, $46] }
  emit SpcChannelVolume, { volume = $4B }
  emit SpcNotes, { events = [$36] }
  emit SpcChannelVolume, { volume = $41 }
  emit SpcNotes, { events = [$18] }
  emit SpcChannelVolume, { volume = $37 }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$90] }
  emit SpcJump, { target = (Song_EternalRecurrence_Phrase05 & $FFFF) }

Song_EternalRecurrence_Channel6:
  emit SpcNotes, { events = [$D0] }
  emit SpcPan, { pan = $90 }
  emit SpcChannelVolume, { volume = $78 }
  emit SpcInstrument, { slot = $20 }
  emit SpcPitchModulationOn
  emit SpcADSRAttack, { value = $06 }
  emit SpcNotes, { events = [$C3, $C8] }
  emit SpcOctave, { octave = $05 }
  emit SpcNotes, { events = [$05] }
  emit SpcOctaveDecrement
  emit SpcADSRAttack, { value = $0A }
  emit SpcNotes, { events = [$AA, $6E, $3E, $5F, $6E, $20, $3E] }
  emit SpcADSRAttack, { value = $08 }
  emit SpcChannelVolume, { volume = $55 }
  emit SpcNotes, { events = [$73, $91, $73, $91, $73, $91, $73, $91, $73, $91, $73, $91] }
  emit SpcNotes, { events = [$73, $91, $AF] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0A] }
  emit SpcChannelVolume, { volume = $64 }
  emit SpcNotes, { events = [$28, $46, $28, $46, $28, $46, $28, $46, $28, $46, $28, $46] }
  emit SpcNotes, { events = [$28, $0A] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$AF, $91] }
  emit SpcChannelVolume, { volume = $55 }
  emit SpcNotes, { events = [$73, $91, $73, $91, $73, $91, $73, $91, $73, $91, $73, $91] }
  emit SpcNotes, { events = [$73, $91, $AF] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0A] }
  emit SpcChannelVolume, { volume = $64 }
  emit SpcNotes, { events = [$28, $46, $28, $46, $28, $46, $28, $46, $28, $46, $28, $46] }
  emit SpcNotes, { events = [$28, $0A] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$AF, $91] }
  emit SpcPan, { pan = $A0 }
  emit SpcChannelVolume, { volume = $6E }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$53, $73, $55] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$8B, $AD, $71, $26] }
  emit SpcChannelVolume, { volume = $78 }
  emit SpcNotes, { events = [$44] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0A] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$AF, $3E, $53, $71] }
  emit SpcChannelVolume, { volume = $73 }
  emit SpcNotes, { events = [$8F, $73] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0A, $22, $53, $44, $08] }
  emit SpcChannelVolume, { volume = $7D }
  emit SpcNotes, { events = [$26, $0A, $55, $6D] }
  emit SpcChannelVolume, { volume = $87 }
  emit SpcNotes, { events = [$9E, $8F, $53] }
  emit SpcChannelVolume, { volume = $8B }
  emit SpcNotes, { events = [$71] }
  emit SpcChannelVolume, { volume = $8D }
  emit SpcNotes, { events = [$55] }
  emit SpcChannelVolume, { volume = $95 }
  emit SpcNotes, { events = [$A0] }
  emit SpcADSRAttack, { value = $04 }
  emit SpcChannelVolume, { volume = $AF }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$01] }
  emit SpcADSRAttack, { value = $08 }
  emit SpcChannelVolume, { volume = $9B }
  emit SpcNotes, { events = [$1E, $B4] }

Song_EternalRecurrence_Phrase06:
  emit SpcChannelVolume, { volume = $50 }
  emit SpcInstrument, { slot = $23 }
  emit SpcOctave, { octave = $04 }
  emit SpcNotes, { events = [$56, $74, $56, $74, $56, $74, $56, $74, $56, $74, $56, $74] }
  emit SpcNotes, { events = [$56, $74, $56, $74, $56, $74, $56, $74, $56, $74, $56, $74] }
  emit SpcNotes, { events = [$56, $74, $56, $74, $56, $74, $56, $74, $56, $74, $56, $74] }
  emit SpcNotes, { events = [$56, $74, $56, $74, $56, $74, $56, $74, $56, $74, $56, $74] }
  emit SpcNotes, { events = [$47, $56, $47, $56, $47, $56, $47, $56, $47, $56, $47, $56] }
  emit SpcNotes, { events = [$47, $56, $47, $56, $47, $56, $47, $56, $47, $56, $47, $56] }
  emit SpcNotes, { events = [$47, $56, $47, $56, $47, $56, $47, $56, $47, $56, $47, $56] }
  emit SpcNotes, { events = [$47, $56, $47, $56, $47, $56, $47, $56, $47, $56, $47, $56] }
  emit SpcNotes, { events = [$56, $74, $56, $74, $56, $74, $56, $74, $56, $74, $56, $74] }
  emit SpcNotes, { events = [$56, $74, $56, $74, $56, $74, $56, $74, $56, $74, $56, $74] }
  emit SpcNotes, { events = [$56, $74, $56, $74, $56, $74, $56, $74, $56, $74, $56, $74] }
  emit SpcNotes, { events = [$56, $74, $56, $74, $56, $74, $56, $74, $56, $74, $56, $74] }
  emit SpcNotes, { events = [$47, $56, $47, $56, $47, $56, $47, $56, $47, $56, $47, $56] }
  emit SpcNotes, { events = [$47, $56, $47, $56, $47, $56, $47, $56, $47, $56, $47, $56] }
  emit SpcNotes, { events = [$47, $56, $47, $56, $47, $56, $47, $56, $47, $56, $47, $56] }
  emit SpcNotes, { events = [$47, $56, $47, $56, $47, $56, $47, $56, $47, $56, $47, $56] }
  emit SpcNotes, { events = [$C3, $C3] }
  emit SpcChannelVolume, { volume = $41 }
  emit SpcInstrument, { slot = $22 }
  emit SpcNotes, { events = [$43, $64, $7F, $91, $AF, $91, $AF] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$19] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$AF, $91, $AF] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$46] }
  emit SpcChannelVolume, { volume = $4B }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$AF] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$19, $28, $19, $26] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$8F] }
  emit SpcChannelVolume, { volume = $55 }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$62, $44, $26] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$AD] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$13, $08] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$AF] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$19] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$A9] }
  emit SpcJump, { target = (Song_EternalRecurrence_Phrase06 & $FFFF) }

Song_EternalRecurrence_Channel7:
  emit SpcNotes, { events = [$D0] }
  emit SpcPan, { pan = $30 }
  emit SpcChannelVolume, { volume = $82 }
  emit SpcInstrument, { slot = $20 }
  emit SpcPitchModulationOn
  emit SpcOctave, { octave = $02 }
  emit SpcADSRSustainRate, { value = $01 }
  emit SpcNotes, { events = [$87, $B4, $B4, $B4] }
  emit SpcADSRAttack, { value = $08 }
  emit SpcNotes, { events = [$87] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$87] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$87] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$87] }
  emit SpcReloadInstrumentADSR
  emit SpcOctaveIncrement
  emit SpcChannelVolume, { volume = $78 }
  emit SpcNotes, { events = [$4B] }
  emit SpcChannelVolume, { volume = $5A }
  emit SpcNotes, { events = [$87] }
  emit SpcChannelVolume, { volume = $64 }
  emit SpcNotes, { events = [$96] }
  emit SpcChannelVolume, { volume = $6E }
  emit SpcNotes, { events = [$98, $B9, $BC, $BE, $C0, $C2] }
  emit SpcPan, { pan = $40 }
  emit SpcChannelVolume, { volume = $78 }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0A, $37] }
  emit SpcChannelVolume, { volume = $7A }
  emit SpcNotes, { events = [$28] }
  emit SpcChannelVolume, { volume = $7C }
  emit SpcNotes, { events = [$55] }
  emit SpcChannelVolume, { volume = $7E }
  emit SpcNotes, { events = [$37] }
  emit SpcChannelVolume, { volume = $80 }
  emit SpcNotes, { events = [$73] }
  emit SpcChannelVolume, { volume = $82 }
  emit SpcNotes, { events = [$55] }
  emit SpcChannelVolume, { volume = $84 }
  emit SpcNotes, { events = [$82] }
  emit SpcChannelVolume, { volume = $86 }
  emit SpcNotes, { events = [$73] }
  emit SpcChannelVolume, { volume = $88 }
  emit SpcNotes, { events = [$A0] }
  emit SpcChannelVolume, { volume = $8A }
  emit SpcNotes, { events = [$82] }
  emit SpcOctaveIncrement
  emit SpcChannelVolume, { volume = $8C }
  emit SpcNotes, { events = [$0A] }
  emit SpcOctaveDecrement
  emit SpcChannelVolume, { volume = $8E }
  emit SpcNotes, { events = [$A0] }
  emit SpcOctaveIncrement
  emit SpcChannelVolume, { volume = $90 }
  emit SpcNotes, { events = [$28] }
  emit SpcChannelVolume, { volume = $92 }
  emit SpcNotes, { events = [$0A] }
  emit SpcChannelVolume, { volume = $94 }
  emit SpcNotes, { events = [$37] }
  emit SpcChannelVolume, { volume = $96 }
  emit SpcNotes, { events = [$77, $B4, $B4] }

Song_EternalRecurrence_Phrase07:
  emit SpcPan, { pan = $30 }
  emit SpcChannelVolume, { volume = $78 }
  emit SpcInstrument, { slot = $20 }
  emit SpcOctave, { octave = $04 }
  emit SpcNotes, { events = [$2D, $B4, $1E, $B4, $2D, $B4, $1E, $B4] }
  emit SpcChannelVolume, { volume = $6D }
  emit SpcInstrument, { slot = $26 }
  emit SpcNotes, { events = [$2D, $0F] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$A5] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$8F, $82, $46, $26, $17] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$AD] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$17, $26, $44, $11] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$A7] }
  emit SpcJump, { target = (Song_EternalRecurrence_Phrase07 & $FFFF) }

Song_EternalRecurrence_Channel8:
  emit SpcNotes, { events = [$D1] }
  emit SpcPan, { pan = $90 }
  emit SpcChannelVolume, { volume = $32 }
  emit SpcInstrument, { slot = $23 }
  emit SpcPitchModulationOn
  emit SpcADSRAttack, { value = $06 }
  emit SpcADSRSustainRate, { value = $08 }
  emit SpcNotes, { events = [$C3, $C3, $C3, $C3] }
  emit SpcOctave, { octave = $06 }
  emit SpcNotes, { events = [$44, $28, $73, $44] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$8F, $AD] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$08, $26, $44, $62, $73, $64, $1F, $44, $28, $73, $44] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$8F, $AD] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$08, $AD, $71, $8F, $AF, $91, $1F] }
  emit SpcChannelVolume, { volume = $6E }
  emit SpcInstrument, { slot = $20 }
  emit SpcOctave, { octave = $04 }
  emit SpcNotes, { events = [$00] }
  emit SpcChannelVolume, { volume = $5A }
  emit SpcNotes, { events = [$3C] }
  emit SpcChannelVolume, { volume = $64 }
  emit SpcNotes, { events = [$4B] }
  emit SpcADSRAttack, { value = $02 }
  emit SpcChannelVolume, { volume = $8C }
  emit SpcNotes, { events = [$69] }
  emit SpcReloadInstrumentADSR
  emit SpcChannelVolume, { volume = $87 }
  emit SpcNotes, { events = [$78] }
  emit SpcChannelVolume, { volume = $8C }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$69, $B4] }

Song_EternalRecurrence_Phrase08:
  emit SpcOctave, { octave = $01 }
  emit SpcChannelVolume, { volume = $FF }
  emit SpcInstrument, { slot = $27 }
  emit SpcADSRAttack, { value = $06 }
  emit SpcNotes, { events = [$C3, $00, $B4, $00, $B4, $00, $B4, $00] }
  emit SpcChannelVolume, { volume = $6D }
  emit SpcInstrument, { slot = $26 }
  emit SpcOctave, { octave = $03 }
  emit SpcNotes, { events = [$78, $5A, $3C, $41, $C4, $C3] }
  emit SpcJump, { target = (Song_EternalRecurrence_Phrase08 & $FFFF) }

Song_EternalRecurrence_End:
