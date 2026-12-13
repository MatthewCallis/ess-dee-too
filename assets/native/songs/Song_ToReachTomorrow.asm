; SONG-36 - To Reach Tomorrow / Morning is Here.
  emit SpcSongHeader, {
    payload_bytes = Song_ToReachTomorrow_End - Song_ToReachTomorrow - 2,
    pointer_origin = (Song_ToReachTomorrow_Channel1 & $FFFF),
    channel_starts = [
      (Song_ToReachTomorrow_Channel1 & $FFFF), (Song_ToReachTomorrow_Channel2 & $FFFF),
      (Song_ToReachTomorrow_Channel3 & $FFFF), (Song_ToReachTomorrow_Channel4 & $FFFF),
      (Song_ToReachTomorrow_Channel5 & $FFFF), (Song_ToReachTomorrow_Channel6 & $FFFF),
      (Song_ToReachTomorrow_Channel7 & $FFFF), (Song_ToReachTomorrow_Channel8 & $FFFF)
    ],
    channel_end = (Song_ToReachTomorrow_End & $FFFF)
  }

Song_ToReachTomorrow_Channel1:
  emit SpcTempo, { tempo = $64 }
  emit SpcGlobalVolume, { volume = $A0 }

Song_ToReachTomorrow_Phrase01:
  emit SpcPan, { pan = $80 }
  emit SpcChannelVolume, { volume = $C3 }
  emit SpcInstrument, { slot = $26 }
  emit SpcPitchModulationOn
  emit SpcADSRSustainRate, { value = $12 }
  emit SpcLoopStart, { count = $01 }
  emit SpcOctave, { octave = $05 }
  emit SpcLoopStart, { count = $01 }
  emit SpcNotes, { events = [$8E, $8E, $8E, $8E, $8F, $71, $8E, $8E, $8E, $8E, $8F, $8F] }
  emit SpcLoopEnd
  emit SpcNotes, { events = [$BE, $70, $70, $70, $71, $71, $71, $70, $70, $70, $70, $71] }
  emit SpcNotes, { events = [$71, $BE, $8E, $8E, $8E, $8F, $8F, $8F, $8E, $8E, $8E, $8E] }
  emit SpcNotes, { events = [$8F, $8F] }
  emit SpcLoopEnd
  emit SpcNotes, { events = [$70, $70, $70, $70, $71, $71, $70, $70, $70, $70, $71, $71] }
  emit SpcNotes, { events = [$52, $52, $52, $52, $53, $53, $52, $52, $52, $52, $53, $53] }
  emit SpcNotes, { events = [$25, $25, $25, $25, $26, $26, $25, $25, $25, $25, $28, $CD] }
  emit SpcNotes, { events = [$CB] }
  emit SpcJump, { target = (Song_ToReachTomorrow_Phrase01 & $FFFF) }

Song_ToReachTomorrow_Channel2:
  emit SpcPan, { pan = $C0 }
  emit SpcChannelVolume, { volume = $96 }
  emit SpcInstrument, { slot = $25 }
  emit SpcPitchModulationOn
  emit SpcADSRAttack, { value = $09 }
  emit SpcADSRSustainRate, { value = $06 }
  emit SpcNotes, { events = [$C3, $C3, $C3, $C3, $C3, $C3, $C3, $C4, $CB] }
  emit SpcOctave, { octave = $04 }
  emit SpcNotes, { events = [$73, $91] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$3D, $BC, $28, $73, $01, $0A, $28] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$AF, $73, $88, $BC] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0A] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$AF, $89, $BC, $AF, $73, $91] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$28, $73, $AF, $BE, $88, $BE, $73, $28] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$6A, $BC, $73, $91, $3D, $BE, $64, $73, $64, $3C] }
  emit SpcChannelVolume, { volume = $4B }
  emit SpcInstrument, { slot = $23 }
  emit SpcADSRSustainRate, { value = $08 }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$73, $91] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$28, $46, $28] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$91, $73, $91] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$28, $46, $28] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$91, $73, $91] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$28] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$91, $73, $91] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$28, $46, $28] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$91, $73, $91] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$28, $46, $28] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$91, $73, $91] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$28] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$73, $91, $AF] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$46, $55, $46] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$AF, $91, $AF] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$46, $55, $46] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$AF, $91, $AF] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$46] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$AF, $91, $AF] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$46, $55, $46] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$AF, $91, $AF] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$46, $55, $46] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$AF, $91, $AF] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$46, $0A, $28, $73, $91, $AF, $91, $46, $28, $73, $91, $AF] }
  emit SpcNotes, { events = [$91, $46, $28, $73, $91, $46, $28, $73, $91, $AF, $91, $46] }
  emit SpcNotes, { events = [$28, $73, $91, $AF] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0A] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$AF, $91, $CD, $CB] }
  emit SpcJump, { target = (Song_ToReachTomorrow_Channel2 & $FFFF) }

Song_ToReachTomorrow_Channel3:
  emit SpcPan, { pan = $80 }
  emit SpcInstrument, { slot = $24 }
  emit SpcPitchModulationOn
  emit SpcOctave, { octave = $05 }
  emit SpcChannelVolume, { volume = $5A }
  emit SpcNotes, { events = [$B1] }
  emit SpcChannelVolume, { volume = $78 }
  emit SpcNotes, { events = [$B1] }
  emit SpcChannelVolume, { volume = $96 }
  emit SpcNotes, { events = [$B1] }
  emit SpcChannelVolume, { volume = $B4 }
  emit SpcNotes, { events = [$B1] }
  emit SpcChannelVolume, { volume = $D2 }
  emit SpcNotes, { events = [$AF] }
  emit SpcChannelVolume, { volume = $5A }
  emit SpcNotes, { events = [$AF] }
  emit SpcChannelVolume, { volume = $82 }
  emit SpcNotes, { events = [$AF] }
  emit SpcChannelVolume, { volume = $D2 }
  emit SpcNotes, { events = [$AF] }
  emit SpcChannelVolume, { volume = $5A }
  emit SpcNotes, { events = [$AF] }
  emit SpcChannelVolume, { volume = $82 }
  emit SpcNotes, { events = [$AF] }
  emit SpcChannelVolume, { volume = $D2 }
  emit SpcNotes, { events = [$AF] }
  emit SpcChannelVolume, { volume = $5A }
  emit SpcNotes, { events = [$AF] }
  emit SpcChannelVolume, { volume = $82 }
  emit SpcNotes, { events = [$AF] }
  emit SpcChannelVolume, { volume = $D2 }
  emit SpcNotes, { events = [$AF] }
  emit SpcChannelVolume, { volume = $6E }
  emit SpcNotes, { events = [$AF] }
  emit SpcChannelVolume, { volume = $D2 }
  emit SpcNotes, { events = [$AF] }
  emit SpcChannelVolume, { volume = $5A }
  emit SpcNotes, { events = [$AF] }
  emit SpcChannelVolume, { volume = $82 }
  emit SpcNotes, { events = [$AF] }
  emit SpcChannelVolume, { volume = $5A }
  emit SpcNotes, { events = [$B1] }
  emit SpcChannelVolume, { volume = $78 }
  emit SpcNotes, { events = [$B1] }
  emit SpcChannelVolume, { volume = $96 }
  emit SpcNotes, { events = [$B1] }
  emit SpcChannelVolume, { volume = $B4 }
  emit SpcNotes, { events = [$B1] }
  emit SpcChannelVolume, { volume = $D2 }
  emit SpcNotes, { events = [$AF] }
  emit SpcChannelVolume, { volume = $5A }
  emit SpcNotes, { events = [$AF] }
  emit SpcChannelVolume, { volume = $82 }
  emit SpcNotes, { events = [$AF] }
  emit SpcChannelVolume, { volume = $D2 }
  emit SpcNotes, { events = [$AF] }
  emit SpcChannelVolume, { volume = $5A }
  emit SpcNotes, { events = [$AF] }
  emit SpcChannelVolume, { volume = $82 }
  emit SpcNotes, { events = [$AF] }
  emit SpcChannelVolume, { volume = $D2 }
  emit SpcNotes, { events = [$AF] }
  emit SpcChannelVolume, { volume = $6E }
  emit SpcNotes, { events = [$AF] }
  emit SpcChannelVolume, { volume = $D2 }
  emit SpcNotes, { events = [$AF] }
  emit SpcChannelVolume, { volume = $5A }
  emit SpcNotes, { events = [$AF] }
  emit SpcChannelVolume, { volume = $82 }
  emit SpcNotes, { events = [$AF] }
  emit SpcChannelVolume, { volume = $D2 }
  emit SpcNotes, { events = [$AF] }
  emit SpcChannelVolume, { volume = $5A }
  emit SpcNotes, { events = [$AF] }
  emit SpcChannelVolume, { volume = $82 }
  emit SpcNotes, { events = [$AF] }
  emit SpcJump, { target = (Song_ToReachTomorrow_Channel3 & $FFFF) }

Song_ToReachTomorrow_Channel4:
  emit SpcPan, { pan = $80 }
  emit SpcChannelVolume, { volume = $A5 }
  emit SpcInstrument, { slot = $21 }
  emit SpcPitchModulationOn
  emit SpcLoopStart, { count = $01 }
  emit SpcOctave, { octave = $06 }
  emit SpcLoopStart, { count = $01 }
  emit SpcNotes, { events = [$91, $91, $91, $91, $91, $91, $91, $91, $91, $91, $91, $91] }
  emit SpcNotes, { events = [$91, $91, $73, $73, $91, $91, $91, $91, $91, $91, $91, $91] }
  emit SpcNotes, { events = [$91, $91, $91, $91, $91, $91, $91, $91] }
  emit SpcLoopEnd
  emit SpcNotes, { events = [$91, $AF, $AF, $AF, $AF, $AF, $AF, $AF, $AF, $AF, $AF, $AF] }
  emit SpcNotes, { events = [$AF, $AF, $AF, $AF, $AF, $AF, $AF, $AF, $AF, $AF, $AF, $AF] }
  emit SpcNotes, { events = [$AF, $AF, $AF, $AF, $AF, $AF, $AF, $AF, $AF, $91, $91, $91] }
  emit SpcNotes, { events = [$91, $91, $91, $91, $91, $91, $91, $91, $91, $91, $73, $73] }
  emit SpcNotes, { events = [$91, $91, $91, $91, $91, $91, $91, $91, $91, $91, $91, $91] }
  emit SpcNotes, { events = [$91, $91, $91, $91] }
  emit SpcLoopEnd
  emit SpcLoopStart, { count = $01 }
  emit SpcNotes, { events = [$AF, $AF, $AF, $AF, $AF, $AF, $AF, $AF, $AF, $AF, $AF, $AF] }
  emit SpcNotes, { events = [$AF, $AF, $AF, $AF] }
  emit SpcLoopEnd
  emit SpcLoopStart, { count = $01 }
  emit SpcOctave, { octave = $07 }
  emit SpcNotes, { events = [$0A, $0A, $0A, $0A, $0A, $0A, $0A, $0A, $0A, $0A, $0A, $0A] }
  emit SpcNotes, { events = [$0A, $0A, $0A, $0A] }
  emit SpcLoopEnd
  emit SpcNotes, { events = [$28, $28, $28, $28, $28, $28, $28, $28, $28, $28, $28, $28] }
  emit SpcNotes, { events = [$28, $28, $28, $28, $28, $28, $28, $28, $28, $28, $28, $28] }
  emit SpcNotes, { events = [$28, $28, $28, $28, $46, $46, $46, $46] }
  emit SpcJump, { target = (Song_ToReachTomorrow_Channel4 & $FFFF) }

Song_ToReachTomorrow_Channel5:
  emit SpcPan, { pan = $A0 }
  emit SpcChannelVolume, { volume = $50 }
  emit SpcInstrument, { slot = $22 }
  emit SpcPitchModulationOn
  emit SpcADSRAttack, { value = $09 }
  emit SpcADSRSustainRate, { value = $0F }
  emit SpcLoopStart, { count = $01 }
  emit SpcOctave, { octave = $04 }
  emit SpcLoopStart, { count = $01 }
  emit SpcNotes, { events = [$43, $43, $43, $43, $44, $26, $43, $43, $43, $43, $44, $44] }
  emit SpcLoopEnd
  emit SpcNotes, { events = [$BE, $25, $25, $25, $26, $26, $26, $25, $25, $25, $25, $26] }
  emit SpcNotes, { events = [$26, $BE, $43, $43, $43, $44, $44, $44, $43, $43, $43, $43] }
  emit SpcNotes, { events = [$44, $44] }
  emit SpcLoopEnd
  emit SpcNotes, { events = [$25, $25, $25, $25, $26, $26, $25, $25, $25, $25, $26, $26] }
  emit SpcNotes, { events = [$07, $07, $07, $07, $08, $08, $07, $07, $07, $07, $08, $08] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$8E, $8E, $8E, $8E, $8F, $8F, $8E, $8E, $8E, $8E, $91, $CD] }
  emit SpcNotes, { events = [$CB] }
  emit SpcJump, { target = (Song_ToReachTomorrow_Channel5 & $FFFF) }

Song_ToReachTomorrow_Channel6:
  emit SpcPan, { pan = $60 }
  emit SpcChannelVolume, { volume = $69 }
  emit SpcInstrument, { slot = $20 }
  emit SpcPitchModulationOn
  emit SpcADSRSustainRate, { value = $11 }
  emit SpcLoopStart, { count = $01 }
  emit SpcOctave, { octave = $06 }
  emit SpcLoopStart, { count = $01 }
  emit SpcNotes, { events = [$46, $44, $46, $44, $46, $44, $46, $44, $44, $26, $28, $44] }
  emit SpcNotes, { events = [$46, $44, $46, $44, $46, $44, $44, $44] }
  emit SpcLoopEnd
  emit SpcNotes, { events = [$46, $71, $73, $71, $73, $71, $73, $71, $71, $71, $73, $71] }
  emit SpcNotes, { events = [$73, $71, $73, $71, $73, $71, $71, $71, $73, $44, $46, $44] }
  emit SpcNotes, { events = [$46, $44, $46, $44, $44, $26, $28, $44, $46, $44, $46, $44] }
  emit SpcNotes, { events = [$46, $44, $44, $44] }
  emit SpcLoopEnd
  emit SpcNotes, { events = [$46, $71, $73, $71, $73, $71, $73, $71, $71, $71, $73, $71] }
  emit SpcNotes, { events = [$73, $71, $73, $71, $73, $71, $71, $71, $73, $8F, $91, $8F] }
  emit SpcNotes, { events = [$91, $8F, $91, $8F, $8F, $8F, $91, $8F, $91, $8F, $91, $8F] }
  emit SpcNotes, { events = [$91, $8F, $8F, $8F, $91] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$26, $28, $26, $28, $26, $28, $26, $26, $26, $28, $26, $28] }
  emit SpcNotes, { events = [$26, $28, $26, $28, $26, $28, $CD, $CB] }
  emit SpcJump, { target = (Song_ToReachTomorrow_Channel6 & $FFFF) }

Song_ToReachTomorrow_Channel7:
  emit SpcPan, { pan = $50 }
  emit SpcChannelVolume, { volume = $69 }
  emit SpcInstrument, { slot = $20 }
  emit SpcPitchModulationOn
  emit SpcADSRSustainRate, { value = $11 }
  emit SpcLoopStart, { count = $01 }
  emit SpcOctave, { octave = $05 }
  emit SpcLoopStart, { count = $01 }
  emit SpcNotes, { events = [$AF, $AD, $AF, $AD, $AF, $AD, $AF, $AD, $AD, $8F, $91, $AD] }
  emit SpcNotes, { events = [$AF, $AD, $AF, $AD, $AF, $AD, $AD, $AD] }
  emit SpcLoopEnd
  emit SpcNotes, { events = [$AF] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$26, $28, $26, $28, $26, $28, $26, $26, $26, $28, $26, $28] }
  emit SpcNotes, { events = [$26, $28, $26, $28, $26, $26, $26, $28] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$AD, $AF, $AD, $AF, $AD, $AF, $AD, $AD, $8F, $91, $AD, $AF] }
  emit SpcNotes, { events = [$AD, $AF, $AD, $AF, $AD, $AD, $AD] }
  emit SpcLoopEnd
  emit SpcNotes, { events = [$AF] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$26, $28, $26, $28, $26, $28, $26, $26, $26, $28, $26, $28] }
  emit SpcNotes, { events = [$26, $28, $26, $28, $26, $26, $26, $28, $44, $46, $44, $46] }
  emit SpcNotes, { events = [$44, $46, $44, $44, $44, $46, $44, $46, $44, $46, $44, $46] }
  emit SpcNotes, { events = [$44, $44, $44, $46, $8F, $91, $8F, $91, $8F, $91, $8F, $8F] }
  emit SpcNotes, { events = [$8F, $91, $8F, $91, $8F, $91, $8F, $91, $8F, $91, $CD, $CB] }
  emit SpcJump, { target = (Song_ToReachTomorrow_Channel7 & $FFFF) }

Song_ToReachTomorrow_Channel8:
  emit SpcPan, { pan = $40 }
  emit SpcChannelVolume, { volume = $69 }
  emit SpcInstrument, { slot = $20 }
  emit SpcPitchModulationOn
  emit SpcADSRSustainRate, { value = $11 }
  emit SpcLoopStart, { count = $01 }
  emit SpcOctave, { octave = $05 }
  emit SpcLoopStart, { count = $01 }
  emit SpcNotes, { events = [$91, $8F, $91, $8F, $91, $8F, $91, $8F, $8F, $71, $73, $8F] }
  emit SpcNotes, { events = [$91, $8F, $91, $8F, $91, $8F, $8F, $8F] }
  emit SpcLoopEnd
  emit SpcNotes, { events = [$91] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$08, $0A, $08, $0A, $08, $0A, $08, $08, $08, $0A, $08, $0A] }
  emit SpcNotes, { events = [$08, $0A, $08, $0A, $08, $08, $08, $0A] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$8F, $91, $8F, $91, $8F, $91, $8F, $8F, $71, $73, $8F, $91] }
  emit SpcNotes, { events = [$8F, $91, $8F, $91, $8F, $8F, $8F] }
  emit SpcLoopEnd
  emit SpcNotes, { events = [$91] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$08, $0A, $08, $0A, $08, $0A, $08, $08, $08, $0A, $08, $0A] }
  emit SpcNotes, { events = [$08, $0A, $08, $0A, $08, $08, $08, $0A, $26, $28, $26, $28] }
  emit SpcNotes, { events = [$26, $28, $26, $26, $26, $28, $26, $28, $26, $28, $26, $28] }
  emit SpcNotes, { events = [$26, $26, $26, $28, $71, $73, $71, $73, $71, $73, $71, $71] }
  emit SpcNotes, { events = [$71, $73, $71, $73, $71, $73, $71, $73, $71, $73, $CD, $CB] }
  emit SpcJump, { target = (Song_ToReachTomorrow_Channel8 & $FFFF) }

Song_ToReachTomorrow_End:
