; SONG-25 - Monarch on the Shore.
  emit SpcSongHeader, {
    payload_bytes = Song_MonarchOnTheShore_End - Song_MonarchOnTheShore - 2,
    pointer_origin = (Song_MonarchOnTheShore_Channel1 & $FFFF),
    channel_starts = [
      (Song_MonarchOnTheShore_Channel1 & $FFFF), (Song_MonarchOnTheShore_Channel2 & $FFFF),
      (Song_MonarchOnTheShore_Channel3 & $FFFF), (Song_MonarchOnTheShore_Channel4 & $FFFF),
      (Song_MonarchOnTheShore_Channel5 & $FFFF), (Song_MonarchOnTheShore_Channel6 & $FFFF),
      (Song_MonarchOnTheShore_Channel7 & $FFFF), (Song_MonarchOnTheShore_Channel8 & $FFFF)
    ],
    channel_end = (Song_MonarchOnTheShore_End & $FFFF)
  }

Song_MonarchOnTheShore_Channel1:
  emit SpcTempo, { tempo = $5A }
  emit SpcNotes, { events = [$D1] }
  emit SpcGlobalVolume, { volume = $AA }
  emit SpcPan, { pan = $80 }
  emit SpcInstrument, { slot = $24 }
  emit SpcPitchModulationOn
  emit SpcLoopStart, { count = $03 }
  emit SpcOctave, { octave = $05 }
  emit SpcChannelVolume, { volume = $D2 }
  emit SpcNotes, { events = [$94] }
  emit SpcChannelVolume, { volume = $BE }
  emit SpcNotes, { events = [$94] }
  emit SpcChannelVolume, { volume = $A0 }
  emit SpcNotes, { events = [$94] }
  emit SpcChannelVolume, { volume = $82 }
  emit SpcNotes, { events = [$94] }
  emit SpcChannelVolume, { volume = $78 }
  emit SpcNotes, { events = [$94, $94, $94, $94, $94, $94, $94, $94, $94, $94, $94, $94] }
  emit SpcNotes, { events = [$94, $94] }
  emit SpcChannelVolume, { volume = $BE }
  emit SpcNotes, { events = [$92, $92, $92] }
  emit SpcChannelVolume, { volume = $D2 }
  emit SpcNotes, { events = [$94] }
  emit SpcChannelVolume, { volume = $BE }
  emit SpcNotes, { events = [$94] }
  emit SpcChannelVolume, { volume = $A0 }
  emit SpcNotes, { events = [$94] }
  emit SpcChannelVolume, { volume = $82 }
  emit SpcNotes, { events = [$94] }
  emit SpcChannelVolume, { volume = $78 }
  emit SpcNotes, { events = [$94, $94, $94, $94, $94, $94, $94, $94, $94, $94, $94, $94] }
  emit SpcNotes, { events = [$94, $94] }
  emit SpcChannelVolume, { volume = $BE }
  emit SpcNotes, { events = [$92, $92, $92] }
  emit SpcChannelVolume, { volume = $D2 }
  emit SpcNotes, { events = [$91, $CA, $91, $CA, $91, $CD, $91, $CD, $90] }
  emit SpcChannelVolume, { volume = $BE }
  emit SpcNotes, { events = [$90] }
  emit SpcChannelVolume, { volume = $A0 }
  emit SpcNotes, { events = [$90] }
  emit SpcLoopEnd
  emit SpcChannelVolume, { volume = $D2 }
  emit SpcNotes, { events = [$87, $C3] }

Song_MonarchOnTheShore_Phrase01:
  emit SpcLoopStart, { count = $01 }
  emit SpcLoopStart, { count = $02 }
  emit SpcChannelVolume, { volume = $D2 }
  emit SpcNotes, { events = [$92, $CC] }
  emit SpcChannelVolume, { volume = $A0 }
  emit SpcNotes, { events = [$92, $92, $92] }
  emit SpcChannelVolume, { volume = $D2 }
  emit SpcNotes, { events = [$92, $CC] }
  emit SpcChannelVolume, { volume = $A0 }
  emit SpcNotes, { events = [$92, $92, $92] }
  emit SpcChannelVolume, { volume = $D2 }
  emit SpcNotes, { events = [$92, $CC] }
  emit SpcChannelVolume, { volume = $A0 }
  emit SpcNotes, { events = [$92, $92, $92] }
  emit SpcChannelVolume, { volume = $D2 }
  emit SpcNotes, { events = [$91] }
  emit SpcChannelVolume, { volume = $A0 }
  emit SpcNotes, { events = [$91, $91, $91] }
  emit SpcLoopEnd
  emit SpcChannelVolume, { volume = $D2 }
  emit SpcNotes, { events = [$92, $CC] }
  emit SpcChannelVolume, { volume = $A0 }
  emit SpcNotes, { events = [$92, $92, $92] }
  emit SpcChannelVolume, { volume = $D2 }
  emit SpcNotes, { events = [$92, $CC] }
  emit SpcChannelVolume, { volume = $A0 }
  emit SpcNotes, { events = [$92, $92, $92] }
  emit SpcChannelVolume, { volume = $D2 }
  emit SpcNotes, { events = [$92, $CC] }
  emit SpcChannelVolume, { volume = $A0 }
  emit SpcNotes, { events = [$92, $92, $92] }
  emit SpcChannelVolume, { volume = $D2 }
  emit SpcNotes, { events = [$92, $CC] }
  emit SpcChannelVolume, { volume = $A0 }
  emit SpcNotes, { events = [$92, $92, $92] }
  emit SpcChannelVolume, { volume = $D2 }
  emit SpcNotes, { events = [$92, $CC] }
  emit SpcChannelVolume, { volume = $A0 }
  emit SpcNotes, { events = [$92, $92, $92] }
  emit SpcChannelVolume, { volume = $D2 }
  emit SpcNotes, { events = [$91] }
  emit SpcChannelVolume, { volume = $A0 }
  emit SpcNotes, { events = [$91, $91, $91] }
  emit SpcChannelVolume, { volume = $D2 }
  emit SpcNotes, { events = [$92, $CC] }
  emit SpcChannelVolume, { volume = $A0 }
  emit SpcNotes, { events = [$92, $92, $92] }
  emit SpcChannelVolume, { volume = $D2 }
  emit SpcNotes, { events = [$92, $CC] }
  emit SpcChannelVolume, { volume = $A0 }
  emit SpcNotes, { events = [$92, $92, $92] }
  emit SpcChannelVolume, { volume = $D2 }
  emit SpcNotes, { events = [$92, $CC] }
  emit SpcChannelVolume, { volume = $A0 }
  emit SpcNotes, { events = [$92, $92, $92] }
  emit SpcChannelVolume, { volume = $D2 }
  emit SpcNotes, { events = [$91] }
  emit SpcChannelVolume, { volume = $A0 }
  emit SpcNotes, { events = [$91, $91, $91] }
  emit SpcChannelVolume, { volume = $D2 }
  emit SpcNotes, { events = [$92, $CC] }
  emit SpcChannelVolume, { volume = $A0 }
  emit SpcNotes, { events = [$92, $92, $92] }
  emit SpcChannelVolume, { volume = $D2 }
  emit SpcNotes, { events = [$92, $CC] }
  emit SpcChannelVolume, { volume = $A0 }
  emit SpcNotes, { events = [$92, $92, $92] }
  emit SpcChannelVolume, { volume = $D2 }
  emit SpcNotes, { events = [$92, $CC] }
  emit SpcChannelVolume, { volume = $A0 }
  emit SpcNotes, { events = [$92, $92, $92, $92, $92, $92, $92, $92, $92] }
  emit SpcChannelVolume, { volume = $D2 }
  emit SpcNotes, { events = [$92, $CC] }
  emit SpcChannelVolume, { volume = $A0 }
  emit SpcNotes, { events = [$92, $92, $92, $92, $92, $92, $92, $92, $92] }
  emit SpcLoopEnd
  emit SpcLoopStart, { count = $01 }
  emit SpcChannelVolume, { volume = $D2 }
  emit SpcNotes, { events = [$94] }
  emit SpcChannelVolume, { volume = $BE }
  emit SpcNotes, { events = [$94] }
  emit SpcChannelVolume, { volume = $A0 }
  emit SpcNotes, { events = [$94] }
  emit SpcChannelVolume, { volume = $82 }
  emit SpcNotes, { events = [$94] }
  emit SpcChannelVolume, { volume = $78 }
  emit SpcNotes, { events = [$94, $94, $94, $94, $94, $94, $94, $94, $94, $94, $94, $94] }
  emit SpcNotes, { events = [$94, $94, $94, $94, $94, $94, $94, $D0] }
  emit SpcChannelVolume, { volume = $D2 }
  emit SpcNotes, { events = [$91, $CD, $91, $CA, $91, $CD] }
  emit SpcChannelVolume, { volume = $D2 }
  emit SpcNotes, { events = [$94] }
  emit SpcChannelVolume, { volume = $BE }
  emit SpcNotes, { events = [$94] }
  emit SpcChannelVolume, { volume = $A0 }
  emit SpcNotes, { events = [$94] }
  emit SpcChannelVolume, { volume = $82 }
  emit SpcNotes, { events = [$94] }
  emit SpcChannelVolume, { volume = $78 }
  emit SpcNotes, { events = [$94, $94, $94, $94, $94, $94, $94, $94, $94, $94, $94, $94] }
  emit SpcNotes, { events = [$94, $94, $94, $94, $94, $94, $94, $D0] }
  emit SpcChannelVolume, { volume = $D2 }
  emit SpcNotes, { events = [$91, $CD, $91, $CA, $92] }
  emit SpcChannelVolume, { volume = $A0 }
  emit SpcNotes, { events = [$92, $92] }
  emit SpcChannelVolume, { volume = $D2 }
  emit SpcNotes, { events = [$94] }
  emit SpcChannelVolume, { volume = $BE }
  emit SpcNotes, { events = [$94] }
  emit SpcChannelVolume, { volume = $A0 }
  emit SpcNotes, { events = [$94] }
  emit SpcChannelVolume, { volume = $82 }
  emit SpcNotes, { events = [$94] }
  emit SpcChannelVolume, { volume = $78 }
  emit SpcNotes, { events = [$94, $94, $94, $94, $94, $94, $94, $94, $94, $94, $94, $94] }
  emit SpcNotes, { events = [$94, $94, $94, $94, $94, $94, $94, $D0] }
  emit SpcChannelVolume, { volume = $D2 }
  emit SpcNotes, { events = [$91, $CD, $91, $CA, $91, $CD] }
  emit SpcChannelVolume, { volume = $D2 }
  emit SpcNotes, { events = [$94] }
  emit SpcChannelVolume, { volume = $BE }
  emit SpcNotes, { events = [$94] }
  emit SpcChannelVolume, { volume = $A0 }
  emit SpcNotes, { events = [$94] }
  emit SpcChannelVolume, { volume = $82 }
  emit SpcNotes, { events = [$94] }
  emit SpcChannelVolume, { volume = $78 }
  emit SpcNotes, { events = [$94, $94, $94, $94, $94, $94, $94, $94, $94, $94, $94, $94] }
  emit SpcNotes, { events = [$94, $94, $94, $94, $94, $94, $94, $D0] }
  emit SpcChannelVolume, { volume = $D2 }
  emit SpcNotes, { events = [$91, $CD, $91, $CD, $91] }
  emit SpcChannelVolume, { volume = $A0 }
  emit SpcNotes, { events = [$91, $91, $91] }
  emit SpcLoopEnd
  emit SpcChannelVolume, { volume = $D2 }
  emit SpcNotes, { events = [$91, $CD, $94] }
  emit SpcChannelVolume, { volume = $BE }
  emit SpcNotes, { events = [$94] }
  emit SpcChannelVolume, { volume = $A0 }
  emit SpcNotes, { events = [$94] }
  emit SpcChannelVolume, { volume = $82 }
  emit SpcNotes, { events = [$94] }
  emit SpcChannelVolume, { volume = $78 }
  emit SpcNotes, { events = [$94, $94] }
  emit SpcChannelVolume, { volume = $D2 }
  emit SpcNotes, { events = [$92] }
  emit SpcChannelVolume, { volume = $6E }
  emit SpcNotes, { events = [$92] }
  emit SpcChannelVolume, { volume = $82 }
  emit SpcNotes, { events = [$92] }
  emit SpcChannelVolume, { volume = $A0 }
  emit SpcNotes, { events = [$92] }
  emit SpcChannelVolume, { volume = $BE }
  emit SpcNotes, { events = [$92] }
  emit SpcChannelVolume, { volume = $D2 }
  emit SpcNotes, { events = [$92] }
  emit SpcJump, { target = (Song_MonarchOnTheShore_Phrase01 & $FFFF) }

Song_MonarchOnTheShore_Channel2:
  emit SpcPan, { pan = $B0 }
  emit SpcChannelVolume, { volume = $4B }
  emit SpcInstrument, { slot = $22 }
  emit SpcPitchModulationOn
  emit SpcADSRSustainRate, { value = $0A }
  emit SpcNotes, { events = [$D0] }
  emit SpcOctave, { octave = $05 }
  emit SpcLoopStart, { count = $01 }
  emit SpcNotes, { events = [$23, $BE, $CD, $29, $29, $29, $23, $BE, $CD, $29, $29, $29] }
  emit SpcNotes, { events = [$23] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$91, $CD] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$28, $CD, $73, $CD, $64, $CD, $45, $09, $27, $8C, $BE, $CD] }
  emit SpcNotes, { events = [$92, $92, $92, $8C, $BE, $CD, $92, $92, $92, $8C, $46, $CD] }
  emit SpcNotes, { events = [$91, $CD] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$28, $CD, $19, $CD] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$AE, $72, $45] }
  emit SpcLoopEnd
  emit SpcNotes, { events = [$5A, $B6, $C5] }

Song_MonarchOnTheShore_Phrase02:
  emit SpcLoopStart, { count = $01 }
  emit SpcPan, { pan = $80 }
  emit SpcOctave, { octave = $04 }
  emit SpcNotes, { events = [$A0, $AF] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$19, $64] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$A0, $AF] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$19, $64] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$A0, $AF] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$19, $64] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$A0, $AF] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$19, $64] }
  emit SpcLoopStart, { count = $01 }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$A0, $AF] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$19, $64] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$A0, $AF] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$19, $64] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$A0, $AF] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$19, $64] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$A0, $AF] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$19, $64] }
  emit SpcLoopEnd
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$A0, $AF] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$19, $64] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$A0, $AF] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$19, $64] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$82, $91, $AF] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$19] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$82, $91, $AF] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$19] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$82, $91, $AF] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$37] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$82, $91, $AF] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$37] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$82, $A0, $AF] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$46] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$82, $A0, $AF] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$46, $64, $46, $37, $46, $37, $19] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$AF, $A0, $82, $A0, $AF] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$37] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$82, $A0, $AF] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$37, $64, $CD, $19, $CD, $9B, $64, $CD, $19, $CD, $9B] }
  emit SpcLoopEnd
  emit SpcNotes, { events = [$44] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$AF, $CD, $A0, $CD, $AF, $CD] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$44] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$AF, $CD] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$62] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$AF, $CD] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$80, $64, $46, $37, $CD, $64, $CD, $44, $19, $CD, $35, $0A] }
  emit SpcNotes, { events = [$CD, $17] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$82, $CD, $73, $CD, $82, $CD] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$17] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$82, $CD] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$35] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$82, $CD] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$44, $37, $19, $37, $CD, $0A, $CD, $17, $46, $CD, $35, $64] }
  emit SpcNotes, { events = [$CD, $44] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$AF, $CD, $A0, $CD, $AF, $CD] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$44] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$AF, $CD] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$62] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$AF, $CD] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$80, $64, $46, $37, $CD, $64, $CD, $44, $19, $CD, $35, $0A] }
  emit SpcNotes, { events = [$CD, $17] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$82, $CD, $73, $CD, $82, $CD] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$17] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$82, $CD] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$35] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$82, $CD] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$44, $37, $19, $37, $CD, $0A, $CD, $17, $46, $CD, $37, $64] }
  emit SpcNotes, { events = [$82, $A0, $AD, $A0, $64, $17] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$AD] }
  emit SpcJump, { target = (Song_MonarchOnTheShore_Phrase02 & $FFFF) }

Song_MonarchOnTheShore_Channel3:
  emit SpcPan, { pan = $60 }
  emit SpcChannelVolume, { volume = $6E }
  emit SpcInstrument, { slot = $21 }
  emit SpcPitchModulationOn
  emit SpcADSRSustainRate, { value = $05 }
  emit SpcNotes, { events = [$D1] }
  emit SpcVibrato, { parameters = [$10, $0F, $C4] }
  emit SpcOctave, { octave = $06 }
  emit SpcLoopStart, { count = $01 }
  emit SpcNotes, { events = [$23, $BE, $CD, $29, $29, $29, $23, $BE, $CD, $29, $29, $29] }
  emit SpcNotes, { events = [$23, $23, $28, $CD, $28, $CD, $28, $D0, $28, $D0, $27, $41] }
  emit SpcNotes, { events = [$BE, $CD, $47, $47, $47, $41, $BE, $CD, $47, $47, $47, $41] }
  emit SpcNotes, { events = [$41, $46, $CD, $46, $CD, $46, $D0, $46, $D0, $45] }
  emit SpcLoopEnd
  emit SpcNotes, { events = [$5A, $B6, $C5] }
  emit SpcVibratoOff

Song_MonarchOnTheShore_Phrase03:
  emit SpcLoopStart, { count = $01 }
  emit SpcPan, { pan = $50 }
  emit SpcChannelVolume, { volume = $64 }
  emit SpcInstrument, { slot = $27 }
  emit SpcADSRSustainRate, { value = $0A }
  emit SpcOctave, { octave = $06 }
  emit SpcNotes, { events = [$19] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$A0, $AF] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$37, $13] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$AD, $9E] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$62, $19] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$AF, $A0, $AF] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$10] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$A0, $AF] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$19, $37, $13] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$AD, $9E] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$62, $19] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$AF, $A0, $AF, $A0, $82, $64, $19] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$AD, $AF] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$19, $41, $BC, $46, $64, $7C, $82, $A0, $AD, $80] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$17] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$AD, $9E, $62, $80, $82, $A0, $AF] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$19, $37] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$AF] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$19, $CD] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$64, $CD] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$5F, $19, $CD] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$64, $CD] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$5F] }
  emit SpcLoopEnd
  emit SpcNotes, { events = [$46, $CD, $46, $CD, $40, $37, $46, $62, $46, $37, $44, $80] }
  emit SpcNotes, { events = [$62, $35, $46, $37, $17, $35, $08, $19, $CD, $19, $CD, $13] }
  emit SpcNotes, { events = [$0A, $19, $35, $19, $0A, $17, $44, $35, $08, $19, $37, $44] }
  emit SpcNotes, { events = [$37, $46, $64, $37, $46, $CD, $46, $CD, $40, $37, $46, $62] }
  emit SpcNotes, { events = [$46, $37, $44, $80, $62, $35, $46, $37, $17, $35, $08, $19] }
  emit SpcNotes, { events = [$CD, $19, $CD, $13, $0A, $19, $35, $19, $0A, $17, $44, $35] }
  emit SpcNotes, { events = [$08, $19, $37, $44, $37, $46, $64, $82, $64, $CD, $A0, $CD] }
  emit SpcNotes, { events = [$AD, $37] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$AF] }
  emit SpcJump, { target = (Song_MonarchOnTheShore_Phrase03 & $FFFF) }

Song_MonarchOnTheShore_Channel4:
  emit SpcPan, { pan = $50 }
  emit SpcChannelVolume, { volume = $6E }
  emit SpcInstrument, { slot = $21 }
  emit SpcPitchModulationOn
  emit SpcADSRSustainRate, { value = $05 }
  emit SpcNotes, { events = [$D0] }
  emit SpcVibrato, { parameters = [$0F, $0F, $C4] }
  emit SpcOctave, { octave = $05 }
  emit SpcNotes, { events = [$8C, $BE, $CD, $92, $92, $92, $8C, $BE, $CD, $92, $92, $92] }
  emit SpcNotes, { events = [$8C, $8C, $91, $CD, $91, $CD, $91, $D0, $91, $D0, $90, $AA] }
  emit SpcNotes, { events = [$BE, $CD, $B0, $B0, $B0, $AA, $BE, $CD, $B0, $B0, $B0, $AA] }
  emit SpcNotes, { events = [$AA, $AF, $CD, $AF, $CD, $AF, $D0, $AF, $D0, $AE, $8C, $BE] }
  emit SpcNotes, { events = [$CD, $92, $92, $92, $8C, $BE, $CD, $92, $92, $92, $8C, $8C] }
  emit SpcNotes, { events = [$91, $CD, $91, $CD, $91, $D0, $91, $D0, $90, $AA, $BE, $CD] }
  emit SpcNotes, { events = [$B0, $B0, $B0, $AA, $BE, $CD, $B0, $B0, $B0, $AA, $AA, $AF] }
  emit SpcNotes, { events = [$CD, $AF, $CD, $AF, $D0, $91, $D0] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$27, $0F, $B6, $C5] }
  emit SpcVibratoOff

Song_MonarchOnTheShore_Phrase04:
  emit SpcLoopStart, { count = $01 }
  emit SpcPan, { pan = $60 }
  emit SpcChannelVolume, { volume = $46 }
  emit SpcInstrument, { slot = $23 }
  emit SpcOctave, { octave = $05 }
  emit SpcNotes, { events = [$64, $A0] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$19, $64, $A0, $64, $19] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$A0, $64, $A0] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$19, $64, $A0, $64, $19] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$A0, $64, $A0] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$19, $64, $A0, $64, $19] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$A0, $64, $A0] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$19, $64, $A0, $64, $19] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$A0, $64, $A0] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$19, $64, $A0, $64, $19] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$A0, $64, $A0] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$19, $64, $A0, $64, $19] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$A0, $64, $A0] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$19, $64, $A0, $64, $19] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$A0, $46, $82, $AF] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$37, $46, $37] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$AF, $82, $46, $82, $AF] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$37, $46, $37] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$AF, $82, $46, $82, $AF] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$46, $82, $46] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$AF, $82, $46, $82, $AF] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$46, $82, $46] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$AF, $A0, $82, $AF] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$37, $82, $AF, $82, $37] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$AF] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$19, $CD] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$64, $CD] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$67, $85, $67, $85, $67, $85, $67, $85, $67, $85, $67, $85] }
  emit SpcNotes, { events = [$19, $CD] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$64, $CD] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$67, $85, $67, $85, $67, $85, $67, $85, $67, $85, $67, $D0] }
  emit SpcLoopEnd
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$46, $37, $46, $64, $82, $64, $46, $37, $46, $37, $46, $37] }
  emit SpcNotes, { events = [$19] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$AF] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$19, $37, $46, $37, $46, $64, $82, $64, $46, $37, $46, $37] }
  emit SpcNotes, { events = [$19, $46, $37, $19, $08, $19, $0A, $19, $37, $46, $37, $19] }
  emit SpcNotes, { events = [$0A, $19, $0A, $19, $46, $64, $37, $19, $0A, $19, $0A, $19] }
  emit SpcNotes, { events = [$37, $46, $37, $19, $0A, $19, $0A, $19, $46, $AF, $82, $46] }
  emit SpcNotes, { events = [$37, $46, $37, $46, $64, $82, $64, $46, $37, $46, $37, $46] }
  emit SpcNotes, { events = [$37, $19] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$AF] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$19, $37, $46, $37, $46, $64, $82, $64, $46, $37, $46, $37] }
  emit SpcNotes, { events = [$19, $46, $37, $19, $08, $19, $0A, $19, $37, $46, $37, $19] }
  emit SpcNotes, { events = [$0A, $19, $0A, $19, $46, $64, $37, $19, $0A, $19, $0A, $19] }
  emit SpcNotes, { events = [$37, $46, $37, $19, $0A, $19, $0A, $19, $46, $37, $46, $64] }
  emit SpcNotes, { events = [$82, $AF] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$19, $37, $64, $AF, $64, $37] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$AF] }
  emit SpcJump, { target = (Song_MonarchOnTheShore_Phrase04 & $FFFF) }

Song_MonarchOnTheShore_Channel5:
  emit SpcPan, { pan = $40 }
  emit SpcChannelVolume, { volume = $6E }
  emit SpcInstrument, { slot = $21 }
  emit SpcPitchModulationOn
  emit SpcADSRSustainRate, { value = $05 }
  emit SpcNotes, { events = [$D0] }
  emit SpcVibrato, { parameters = [$10, $0F, $C4] }
  emit SpcOctave, { octave = $05 }
  emit SpcNotes, { events = [$6E, $BE, $CD, $74, $74, $74, $6E, $BE, $CD, $74, $74, $74] }
  emit SpcNotes, { events = [$6E, $6E, $73, $CD, $73, $CD, $73, $D0, $73, $D0, $72, $8C] }
  emit SpcNotes, { events = [$BE, $CD, $92, $92, $92, $8C, $BE, $CD, $92, $92, $92, $8C] }
  emit SpcNotes, { events = [$8C, $91, $CD, $91, $CD, $91, $D0, $91, $D0, $90, $6E, $BE] }
  emit SpcNotes, { events = [$CD, $74, $74, $74, $6E, $BE, $CD, $74, $74, $74, $6E, $6E] }
  emit SpcNotes, { events = [$73, $CD, $73, $CD, $73, $D0, $73, $D0, $72, $8C, $BE, $CD] }
  emit SpcNotes, { events = [$92, $92, $92, $8C, $BE, $CD, $92, $92, $92, $8C, $8C, $91] }
  emit SpcNotes, { events = [$CD, $91, $CD, $91, $D0, $73, $D0, $AE, $96, $B6, $C5] }
  emit SpcVibratoOff

Song_MonarchOnTheShore_Phrase05:
  emit SpcLoopStart, { count = $01 }
  emit SpcPan, { pan = $B0 }
  emit SpcChannelVolume, { volume = $73 }
  emit SpcInstrument, { slot = $20 }
  emit SpcADSRSustainRate, { value = $09 }
  emit SpcOctave, { octave = $06 }
  emit SpcNotes, { events = [$19] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$A0, $AF] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$37, $13] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$AD, $9E] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$62, $19] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$AF, $A0, $AF] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$10] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$A0, $AF] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$19, $37, $13] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$AD, $9E] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$62, $19] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$AF, $A0, $AF, $A0, $82, $62, $44, $46, $64, $7D, $BC, $82] }
  emit SpcNotes, { events = [$A0, $A9, $AF] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$19, $37, $46, $37] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$AF] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$64, $46, $37, $46, $37, $19] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$AF, $A0, $AD, $AF] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$19, $32, $19, $CD] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$64, $CD] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$5F, $19, $CD] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$64, $CD] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$5F] }
  emit SpcLoopEnd
  emit SpcNotes, { events = [$46, $CD, $46, $CD, $40, $37, $46, $62, $46, $37, $44, $80] }
  emit SpcNotes, { events = [$62, $35, $46, $37, $17, $35, $08, $19, $CD, $19, $CD, $13] }
  emit SpcNotes, { events = [$0A, $19, $35, $19, $0A, $17, $44, $35, $08, $19, $37, $44] }
  emit SpcNotes, { events = [$37, $46, $64, $37, $46, $CD, $46, $CD, $40, $37, $46, $62] }
  emit SpcNotes, { events = [$46, $37, $44, $80, $62, $35, $46, $37, $17, $35, $08, $19] }
  emit SpcNotes, { events = [$CD, $19, $CD, $13, $0A, $19, $35, $19, $0A, $17, $44, $35] }
  emit SpcNotes, { events = [$08, $19, $37, $44, $37, $46, $64, $82, $64, $CD, $A0, $CD] }
  emit SpcNotes, { events = [$AF, $64, $37] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$AF] }
  emit SpcJump, { target = (Song_MonarchOnTheShore_Phrase05 & $FFFF) }

Song_MonarchOnTheShore_Channel6:
  emit SpcPan, { pan = $96 }
  emit SpcChannelVolume, { volume = $73 }
  emit SpcInstrument, { slot = $20 }
  emit SpcPitchModulationOn
  emit SpcADSRSustainRate, { value = $09 }
  emit SpcNotes, { events = [$D1, $C3, $C3, $C3, $C3] }
  emit SpcOctave, { octave = $05 }
  emit SpcNotes, { events = [$6E, $BE, $CD, $74, $74, $74, $6E, $BE, $CD, $74, $74, $74] }
  emit SpcNotes, { events = [$6E, $28, $CD, $73, $CD] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0A, $CD] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$AF, $CD, $90, $54, $72] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$41, $BE, $CD, $47, $47, $47, $41, $BE, $CD, $47, $47, $47] }
  emit SpcNotes, { events = [$41] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$91, $CD] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$28, $CD, $73, $CD, $64, $CD, $45] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$AE] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$27, $0F, $B6, $C5] }

Song_MonarchOnTheShore_Phrase06:
  emit SpcLoopStart, { count = $01 }
  emit SpcPan, { pan = $A6 }
  emit SpcOctave, { octave = $05 }
  emit SpcNotes, { events = [$A0, $64, $82, $AF, $9A, $80, $62] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$17] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$A0, $82, $64, $82, $97, $64, $82, $A0, $AF, $9A, $80, $62] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$17] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$A0, $82, $64, $82, $64, $55, $17] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$AD, $AF] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$19, $41, $BC, $46, $64, $7C, $82, $A0, $AF] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$19] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$AF, $82] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$19] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$AF, $A0, $AF, $A0, $82, $64, $55, $80, $82, $A0, $AA, $C3] }
  emit SpcLoopEnd
  emit SpcNotes, { events = [$46, $CD, $46, $CD, $3E, $5F, $41, $32, $46, $37, $17, $35] }
  emit SpcNotes, { events = [$08, $19, $CD, $19, $CD, $11, $32, $14, $32, $46, $64, $80] }
  emit SpcNotes, { events = [$64, $46, $35, $46, $CD, $46, $CD, $3E, $5F, $41, $32, $46] }
  emit SpcNotes, { events = [$37, $17, $35, $08, $19, $CD, $19, $CD, $11, $32, $14, $32] }
  emit SpcNotes, { events = [$46, $64, $80, $64, $46, $37, $19] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$AF, $CD] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$64, $CD, $AD, $62] }
  emit SpcJump, { target = (Song_MonarchOnTheShore_Phrase06 & $FFFF) }

Song_MonarchOnTheShore_Channel7:
  emit SpcPan, { pan = $C0 }
  emit SpcChannelVolume, { volume = $AA }
  emit SpcInstrument, { slot = $25 }
  emit SpcPitchModulationOn
  emit SpcNotes, { events = [$D1, $C3, $C3, $C3, $C3, $C3, $C3, $C3, $C3] }
  emit SpcOctave, { octave = $06 }
  emit SpcNotes, { events = [$14] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$7D, $9B, $14, $5A] }

Song_MonarchOnTheShore_Phrase07:
  emit SpcLoopStart, { count = $01 }
  emit SpcNotes, { events = [$C3, $C3, $C3, $C3, $C3] }
  emit SpcPan, { pan = $9C }
  emit SpcChannelVolume, { volume = $73 }
  emit SpcInstrument, { slot = $20 }
  emit SpcADSRSustainRate, { value = $09 }
  emit SpcOctave, { octave = $05 }
  emit SpcNotes, { events = [$C5, $35, $37, $64, $7D, $C3] }
  emit SpcLoopEnd
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$AF, $CD, $AF, $CD, $A7] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$14] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$AA, $9B, $AF, $A0, $80, $9E, $62, $82, $CD, $82, $CD, $7A] }
  emit SpcNotes, { events = [$8C, $7D] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$05, $19, $37, $44, $37, $19] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$AD, $AF, $CD, $AF, $CD, $A7] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$14] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$AA, $9B, $AF, $A0, $80, $9E, $62, $82, $CD, $82, $CD, $7A] }
  emit SpcNotes, { events = [$8C, $7D] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$05, $19, $37, $44, $37, $19] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$AF, $82, $64, $CD] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$19, $CD, $62, $17] }
  emit SpcJump, { target = (Song_MonarchOnTheShore_Phrase07 & $FFFF) }

Song_MonarchOnTheShore_Channel8:
  emit SpcPan, { pan = $80 }
  emit SpcChannelVolume, { volume = $B4 }
  emit SpcInstrument, { slot = $26 }
  emit SpcPitchModulationOn
  emit SpcNotes, { events = [$D1] }
  emit SpcADSRAttack, { value = $0B }
  emit SpcNotes, { events = [$C3, $C3, $C3, $C3, $C3, $C3, $C3, $C3] }
  emit SpcOctave, { octave = $05 }
  emit SpcNotes, { events = [$A5, $C3] }

Song_MonarchOnTheShore_Phrase08:
  emit SpcLoopStart, { count = $01 }
  emit SpcNotes, { events = [$C3, $C3, $C3, $C3, $C3, $C3, $C3] }
  emit SpcLoopEnd
  emit SpcNotes, { events = [$A5, $C3, $A5, $C3, $A5, $C3, $A5, $C3, $A7] }
  emit SpcJump, { target = (Song_MonarchOnTheShore_Phrase08 & $FFFF) }

Song_MonarchOnTheShore_End:
