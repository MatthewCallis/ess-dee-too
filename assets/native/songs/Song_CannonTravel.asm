; SONG-1A - Cannon Travel.
  emit SpcSongHeader, {
    payload_bytes = Song_CannonTravel_End - Song_CannonTravel - 2,
    pointer_origin = (Song_CannonTravel_Channel1 & $FFFF),
    channel_starts = [
      (Song_CannonTravel_Channel1 & $FFFF), (Song_CannonTravel_Channel2 & $FFFF),
      (Song_CannonTravel_Channel3 & $FFFF), (Song_CannonTravel_Channel4 & $FFFF),
      (Song_CannonTravel_Channel5 & $FFFF), (Song_CannonTravel_Channel6 & $FFFF),
      (Song_CannonTravel_Channel7 & $FFFF), (Song_CannonTravel_Channel8 & $FFFF)
    ],
    channel_end = (Song_CannonTravel_End & $FFFF)
  }

Song_CannonTravel_Channel1:
  emit SpcGlobalVolume, { volume = $A0 }
  emit SpcTempo, { tempo = $8C }
  emit SpcPan, { pan = $80 }
  emit SpcChannelVolume, { volume = $64 }
  emit SpcInstrument, { slot = $20 }
  emit SpcPitchModulationOn
  emit SpcNotes, { events = [$C3, $CD] }
  emit SpcOctave, { octave = $04 }
  emit SpcNotes, { events = [$19, $28, $37, $46, $55, $64, $73, $82, $91, $A0, $AF] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0A, $19, $28, $37, $46, $55, $64, $73, $82, $91, $A0, $AF] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0A, $19, $28, $37, $46, $55, $64, $73, $82, $91, $A0, $AF] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0A, $19, $28, $37, $46, $37, $28, $19, $0A] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$AF, $A0, $91, $82, $73, $64, $55, $46, $37, $28, $19, $0A] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$AF, $A0, $91, $82, $73, $64, $55, $46, $37, $28, $19, $0A] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$AF, $A0, $91, $82, $73, $64, $55, $46, $37, $28, $19, $C3] }
  emit SpcChannelEnd

Song_CannonTravel_Channel2:
  emit SpcPan, { pan = $01 }
  emit SpcChannelVolume, { volume = $64 }
  emit SpcInstrument, { slot = $21 }
  emit SpcPitchModulationOn
  emit SpcNotes, { events = [$C3, $CD] }
  emit SpcOctave, { octave = $03 }
  emit SpcNotes, { events = [$A0, $AF] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0A, $19, $28, $37, $46, $55, $64, $73, $82, $91, $A0, $AF] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0A, $19, $28, $37, $46, $55, $64, $73, $82, $91, $A0, $AF] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0A, $19, $28, $37, $46, $55, $64, $73, $82, $91, $A0, $AF] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0A, $19, $0A] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$AF, $A0, $91, $82, $73, $64, $55, $46, $37, $28, $19, $0A] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$AF, $A0, $91, $82, $73, $64, $55, $46, $37, $28, $19, $0A] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$AF, $A0, $91, $82, $73, $64, $55, $46, $37, $28, $19, $0A] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$AF, $A0, $C3] }
  emit SpcChannelEnd

Song_CannonTravel_Channel3:
  emit SpcPan, { pan = $FF }
  emit SpcChannelVolume, { volume = $64 }
  emit SpcInstrument, { slot = $21 }
  emit SpcPitchModulationOn
  emit SpcNotes, { events = [$C3, $CD] }
  emit SpcOctave, { octave = $03 }
  emit SpcNotes, { events = [$73, $82, $91, $A0, $AF] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0A, $19, $28, $37, $46, $55, $64, $73, $82, $91, $A0, $AF] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0A, $19, $28, $37, $46, $55, $64, $73, $82, $91, $A0, $AF] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0A, $19, $28, $37, $46, $55, $64, $73, $82, $91, $A0, $91] }
  emit SpcNotes, { events = [$82, $73, $64, $55, $46, $37, $28, $19, $0A] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$AF, $A0, $91, $82, $73, $64, $55, $46, $37, $28, $19, $0A] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$AF, $A0, $91, $82, $73, $64, $55, $46, $37, $28, $19, $0A] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$AF, $A0, $91, $82, $73, $C3] }
  emit SpcChannelEnd

Song_CannonTravel_Channel4:
  emit SpcPan, { pan = $A0 }
  emit SpcInstrument, { slot = $22 }
  emit SpcChannelVolume, { volume = $64 }
  emit SpcADSRAttack, { value = $03 }
  emit SpcADSRSustainRate, { value = $09 }
  emit SpcDelayedPitchParameter, { parameters = [$FF, $07] }
  emit SpcNotes, { events = [$C3] }
  emit SpcOctave, { octave = $06 }
  emit SpcNotes, { events = [$69, $B4, $B6, $B9, $C8, $C3, $C3, $C3] }
  emit SpcChannelEnd

Song_CannonTravel_Channel5:
  emit SpcPan, { pan = $60 }
  emit SpcInstrument, { slot = $22 }
  emit SpcChannelVolume, { volume = $64 }
  emit SpcNoteGateParameter, { value = $FE }
  emit SpcADSRAttack, { value = $03 }
  emit SpcADSRSustainRate, { value = $09 }
  emit SpcDelayedPitchParameter, { parameters = [$FF, $07] }
  emit SpcNotes, { events = [$C3] }
  emit SpcOctave, { octave = $06 }
  emit SpcNotes, { events = [$69, $B4, $B6, $B9, $C8, $C3, $C3, $C3] }
  emit SpcChannelEnd

Song_CannonTravel_Channel6:
  emit SpcPan, { pan = $A0 }
  emit SpcInstrument, { slot = $22 }
  emit SpcChannelVolume, { volume = $64 }
  emit SpcADSRAttack, { value = $04 }
  emit SpcADSRSustainRate, { value = $0A }
  emit SpcDelayedPitchParameter, { parameters = [$FF, $ED] }
  emit SpcNotes, { events = [$C3, $C3, $C3, $C5] }
  emit SpcOctave, { octave = $07 }
  emit SpcNotes, { events = [$20, $B4, $B4, $C3] }
  emit SpcChannelEnd

Song_CannonTravel_Channel7:
  emit SpcPan, { pan = $60 }
  emit SpcInstrument, { slot = $22 }
  emit SpcChannelVolume, { volume = $64 }
  emit SpcADSRAttack, { value = $04 }
  emit SpcADSRSustainRate, { value = $0A }
  emit SpcDelayedPitchParameter, { parameters = [$FF, $ED] }
  emit SpcNoteGateParameter, { value = $FE }
  emit SpcNotes, { events = [$C3, $C3, $C3, $C5] }
  emit SpcOctave, { octave = $07 }
  emit SpcNotes, { events = [$20, $B4, $B4, $C3] }
  emit SpcChannelEnd

Song_CannonTravel_Channel8:
  emit SpcNotes, { events = [$C3, $C3, $C3, $C3, $C3, $C3, $C3] }
  emit SpcChannelEnd

Song_CannonTravel_End:
