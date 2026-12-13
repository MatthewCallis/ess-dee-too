; SONG-22 - Midge Mallet.
  emit SpcSongHeader, {
    payload_bytes = Song_MidgeMallet_End - Song_MidgeMallet - 2,
    pointer_origin = (Song_MidgeMallet_Channel1 & $FFFF),
    channel_starts = [
      (Song_MidgeMallet_Channel1 & $FFFF), (Song_MidgeMallet_Channel2 & $FFFF),
      (Song_MidgeMallet_Channel3 & $FFFF), (Song_MidgeMallet_Channel4 & $FFFF),
      (Song_MidgeMallet_Channel5 & $FFFF), (Song_MidgeMallet_Channel6 & $FFFF),
      (Song_MidgeMallet_Channel7 & $FFFF), (Song_MidgeMallet_End & $FFFF)
    ],
    channel_end = (Song_MidgeMallet_End & $FFFF)
  }

Song_MidgeMallet_Channel1:
  emit SpcGlobalVolume, { volume = $82 }
  emit SpcTempo, { tempo = $9B }
  emit SpcPan, { pan = $80 }
  emit SpcChannelVolume, { volume = $B4 }
  emit SpcInstrument, { slot = $24 }
  emit SpcPitchModulationOn
  emit SpcOctave, { octave = $05 }
  emit SpcNotes, { events = [$AF, $CD, $B0, $B0, $B0, $AF, $CD, $AF, $CD, $AF, $CD, $B0] }
  emit SpcNotes, { events = [$B0, $B0, $AF, $CD, $AF, $CD] }
  emit SpcChannelVolume, { volume = $FF }
  emit SpcInstrument, { slot = $25 }
  emit SpcADSRAttack, { value = $03 }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$02, $BB, $C8] }
  emit SpcChannelEnd

Song_MidgeMallet_Channel2:
  emit SpcPan, { pan = $80 }
  emit SpcChannelVolume, { volume = $C8 }
  emit SpcInstrument, { slot = $22 }
  emit SpcPitchModulationOn
  emit SpcOctave, { octave = $06 }
  emit SpcNotes, { events = [$08] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$73, $73, $A0, $CD] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0A, $CD, $53, $82, $82] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0A, $CD, $37, $CD] }
  emit SpcChannelVolume, { volume = $C8 }
  emit SpcInstrument, { slot = $20 }
  emit SpcLoopStart, { count = $0A }
  emit SpcNotes, { events = [$0A] }
  emit SpcTransposeAdd, { semitones = $FE }
  emit SpcLoopEnd
  emit SpcChannelEnd

Song_MidgeMallet_Channel3:
  emit SpcPan, { pan = $80 }
  emit SpcChannelVolume, { volume = $B4 }
  emit SpcInstrument, { slot = $23 }
  emit SpcPitchModulationOn
  emit SpcNotes, { events = [$C3] }
  emit SpcOctave, { octave = $05 }
  emit SpcNotes, { events = [$CF, $CF, $CF] }
  emit SpcChannelVolume, { volume = $0A }
  emit SpcNotes, { events = [$B1] }
  emit SpcChannelVolume, { volume = $19 }
  emit SpcNotes, { events = [$B1] }
  emit SpcChannelVolume, { volume = $28 }
  emit SpcNotes, { events = [$B1] }
  emit SpcChannelVolume, { volume = $37 }
  emit SpcNotes, { events = [$B1] }
  emit SpcChannelVolume, { volume = $46 }
  emit SpcNotes, { events = [$B1] }
  emit SpcChannelVolume, { volume = $55 }
  emit SpcNotes, { events = [$B1] }
  emit SpcChannelVolume, { volume = $64 }
  emit SpcNotes, { events = [$B1] }
  emit SpcChannelVolume, { volume = $73 }
  emit SpcNotes, { events = [$B1] }
  emit SpcChannelVolume, { volume = $82 }
  emit SpcNotes, { events = [$B1] }
  emit SpcChannelVolume, { volume = $91 }
  emit SpcNotes, { events = [$B1] }
  emit SpcChannelVolume, { volume = $A0 }
  emit SpcNotes, { events = [$B1] }
  emit SpcChannelVolume, { volume = $AF }
  emit SpcNotes, { events = [$B1] }
  emit SpcChannelVolume, { volume = $BE }
  emit SpcNotes, { events = [$B1] }
  emit SpcChannelVolume, { volume = $CD }
  emit SpcNotes, { events = [$B1] }
  emit SpcChannelVolume, { volume = $DC }
  emit SpcNotes, { events = [$B1] }
  emit SpcChannelVolume, { volume = $EB }
  emit SpcNotes, { events = [$B1] }
  emit SpcChannelVolume, { volume = $FA }
  emit SpcNotes, { events = [$AF, $CF] }
  emit SpcChannelEnd

Song_MidgeMallet_Channel4:
  emit SpcPan, { pan = $90 }
  emit SpcChannelVolume, { volume = $6E }
  emit SpcInstrument, { slot = $20 }
  emit SpcPitchModulationOn
  emit SpcVibrato, { parameters = [$0D, $0F, $C4] }
  emit SpcOctave, { octave = $06 }
  emit SpcNotes, { events = [$71, $0A, $0A, $55, $CD, $A0, $CD, $80, $37, $37] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0A, $CD, $55, $CD, $20, $BC] }
  emit SpcChannelEnd

Song_MidgeMallet_Channel5:
  emit SpcPan, { pan = $B0 }
  emit SpcChannelVolume, { volume = $6E }
  emit SpcInstrument, { slot = $20 }
  emit SpcPitchModulationOn
  emit SpcVibrato, { parameters = [$0D, $0F, $C4] }
  emit SpcOctave, { octave = $06 }
  emit SpcNotes, { events = [$08] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$55, $55, $A0, $CD] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$37, $CD, $17] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$82, $82] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$55, $CD, $A0, $CD, $6B, $BC] }
  emit SpcChannelEnd

Song_MidgeMallet_Channel6:
  emit SpcPan, { pan = $70 }
  emit SpcChannelVolume, { volume = $78 }
  emit SpcInstrument, { slot = $21 }
  emit SpcPitchModulationOn
  emit SpcADSRSustainRate, { value = $08 }
  emit SpcVibrato, { parameters = [$03, $0E, $C5] }
  emit SpcOctave, { octave = $06 }
  emit SpcDelayedPitchParameter, { parameters = [$43, $AF] }
  emit SpcNotes, { events = [$71, $0A, $0A, $55, $CD, $A0, $CD] }
  emit SpcDelayedPitchParameter, { parameters = [$43, $AF] }
  emit SpcNotes, { events = [$80, $37, $37] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0A, $CD, $55, $CD, $20, $BC] }
  emit SpcChannelEnd

Song_MidgeMallet_Channel7:
  emit SpcPan, { pan = $50 }
  emit SpcChannelVolume, { volume = $78 }
  emit SpcInstrument, { slot = $21 }
  emit SpcPitchModulationOn
  emit SpcADSRSustainRate, { value = $08 }
  emit SpcVibrato, { parameters = [$03, $0E, $C5] }
  emit SpcOctave, { octave = $06 }
  emit SpcDelayedPitchParameter, { parameters = [$43, $AF] }
  emit SpcNotes, { events = [$08] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$55, $55, $A0, $CD] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$37, $CD] }
  emit SpcDelayedPitchParameter, { parameters = [$43, $AF] }
  emit SpcNotes, { events = [$17] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$82, $82] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$55, $CD, $A0, $CD, $6B, $BC] }
  emit SpcChannelEnd

Song_MidgeMallet_End:
