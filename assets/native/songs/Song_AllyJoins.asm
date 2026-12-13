; SONG-35 - Ally Joins.
  emit SpcSongHeader, {
    payload_bytes = Song_AllyJoins_End - Song_AllyJoins - 2,
    pointer_origin = (Song_AllyJoins_Channel1 & $FFFF),
    channel_starts = [
      (Song_AllyJoins_Channel1 & $FFFF), (Song_AllyJoins_Channel2 & $FFFF),
      (Song_AllyJoins_Channel3 & $FFFF), (Song_AllyJoins_Channel4 & $FFFF),
      (Song_AllyJoins_Channel5 & $FFFF), (Song_AllyJoins_Channel6 & $FFFF),
      (Song_AllyJoins_Channel7 & $FFFF), (Song_AllyJoins_End & $FFFF)
    ],
    channel_end = (Song_AllyJoins_End & $FFFF)
  }

Song_AllyJoins_Channel1:
  emit SpcTempo, { tempo = $3D }
  emit SpcGlobalVolume, { volume = $B4 }
  emit SpcNotes, { events = [$D1] }
  emit SpcPan, { pan = $80 }
  emit SpcChannelVolume, { volume = $69 }
  emit SpcInstrument, { slot = $21 }
  emit SpcPitchModulationOn
  emit SpcADSRAttack, { value = $0D }
  emit SpcADSRSustainRate, { value = $0A }
  emit SpcVibrato, { parameters = [$0B, $11, $C3] }
  emit SpcOctave, { octave = $06 }
  emit SpcNotes, { events = [$08, $28, $0A] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$AF, $91, $73, $AF, $8F] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$26, $14] }
  emit SpcChannelEnd

Song_AllyJoins_Channel2:
  emit SpcPan, { pan = $80 }
  emit SpcChannelVolume, { volume = $4B }
  emit SpcInstrument, { slot = $22 }
  emit SpcPitchModulationOn
  emit SpcADSRAttack, { value = $0A }
  emit SpcADSRSustainRate, { value = $0A }
  emit SpcNotes, { events = [$D0] }
  emit SpcVibrato, { parameters = [$0C, $11, $C3] }
  emit SpcNotes, { events = [$C5] }
  emit SpcOctave, { octave = $05 }
  emit SpcNotes, { events = [$91] }
  emit SpcTempo, { tempo = $3B }
  emit SpcNotes, { events = [$AF] }
  emit SpcTempo, { tempo = $38 }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$19] }
  emit SpcTempo, { tempo = $34 }
  emit SpcNotes, { events = [$46] }
  emit SpcTempo, { tempo = $2F }
  emit SpcNotes, { events = [$8C] }
  emit SpcChannelEnd

Song_AllyJoins_Channel3:
  emit SpcPan, { pan = $B0 }
  emit SpcChannelVolume, { volume = $73 }
  emit SpcInstrument, { slot = $20 }
  emit SpcPitchModulationOn
  emit SpcNotes, { events = [$D1] }
  emit SpcOctave, { octave = $05 }
  emit SpcNotes, { events = [$73] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0A, $73, $28, $46, $73] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0A] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$AF, $8C] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$8C] }
  emit SpcChannelEnd

Song_AllyJoins_Channel4:
  emit SpcPan, { pan = $40 }
  emit SpcChannelVolume, { volume = $78 }
  emit SpcInstrument, { slot = $20 }
  emit SpcPitchModulationOn
  emit SpcADSRSustainRate, { value = $08 }
  emit SpcTremolo, { parameters = [$0C, $17, $CC] }
  emit SpcNotes, { events = [$D1] }
  emit SpcOctave, { octave = $05 }
  emit SpcNotes, { events = [$05, $23, $3E] }
  emit SpcChannelEnd

Song_AllyJoins_Channel5:
  emit SpcPan, { pan = $50 }
  emit SpcChannelVolume, { volume = $78 }
  emit SpcInstrument, { slot = $20 }
  emit SpcPitchModulationOn
  emit SpcADSRSustainRate, { value = $08 }
  emit SpcTremolo, { parameters = [$0C, $17, $CC] }
  emit SpcNotes, { events = [$D1] }
  emit SpcOctave, { octave = $04 }
  emit SpcNotes, { events = [$8C, $AA] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$11] }
  emit SpcChannelEnd

Song_AllyJoins_Channel6:
  emit SpcPan, { pan = $60 }
  emit SpcChannelVolume, { volume = $78 }
  emit SpcInstrument, { slot = $20 }
  emit SpcPitchModulationOn
  emit SpcADSRSustainRate, { value = $08 }
  emit SpcTremolo, { parameters = [$0C, $17, $CC] }
  emit SpcNotes, { events = [$D1] }
  emit SpcOctave, { octave = $04 }
  emit SpcNotes, { events = [$50, $6E, $89] }
  emit SpcChannelEnd

Song_AllyJoins_Channel7:
  emit SpcPan, { pan = $C0 }
  emit SpcChannelVolume, { volume = $64 }
  emit SpcInstrument, { slot = $23 }
  emit SpcPitchModulationOn
  emit SpcNotes, { events = [$D0] }
  emit SpcOctave, { octave = $05 }
  emit SpcNotes, { events = [$73] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0A, $73, $28, $46, $73] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0A] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$AF, $8C] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$8C] }
  emit SpcChannelEnd

Song_AllyJoins_End:
