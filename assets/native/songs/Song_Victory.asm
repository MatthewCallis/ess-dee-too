; SONG-17 - Victory.
  emit SpcSongHeader, {
    payload_bytes = Song_Victory_End - Song_Victory - 2,
    pointer_origin = (Song_Victory_Channel1 & $FFFF),
    channel_starts = [
      (Song_Victory_Channel1 & $FFFF), (Song_Victory_Channel2 & $FFFF),
      (Song_Victory_Channel3 & $FFFF), (Song_Victory_Channel4 & $FFFF),
      (Song_Victory_Channel5 & $FFFF), (Song_Victory_Channel6 & $FFFF),
      (Song_Victory_Channel7 & $FFFF), (Song_Victory_Channel8 & $FFFF)
    ],
    channel_end = (Song_Victory_End & $FFFF)
  }

Song_Victory_Channel1:
  emit SpcGlobalVolume, { volume = $A0 }
  emit SpcTempo, { tempo = $72 }
  emit SpcPan, { pan = $80 }
  emit SpcChannelVolume, { volume = $96 }
  emit SpcInstrument, { slot = $20 }
  emit SpcPitchModulationOn
  emit SpcNotes, { events = [$D1] }
  emit SpcOctave, { octave = $05 }
  emit SpcNotes, { events = [$73, $CB, $73, $CB, $73, $CB, $73, $CB, $73, $CA, $C7, $CD] }
  emit SpcNotes, { events = [$75, $75, $73, $CB, $CF, $CD] }
  emit SpcChannelEnd

Song_Victory_Channel2:
  emit SpcPan, { pan = $80 }
  emit SpcChannelVolume, { volume = $FF }
  emit SpcInstrument, { slot = $22 }
  emit SpcPitchModulationOn
  emit SpcNotes, { events = [$D1, $C4] }
  emit SpcOctave, { octave = $05 }
  emit SpcNotes, { events = [$50, $B6, $CA, $CD] }
  emit SpcChannelEnd

Song_Victory_Channel3:
  emit SpcPan, { pan = $96 }
  emit SpcChannelVolume, { volume = $A0 }
  emit SpcInstrument, { slot = $23 }
  emit SpcPitchModulationOn
  emit SpcNotes, { events = [$D0, $C5, $CD] }
  emit SpcOctave, { octave = $07 }
  emit SpcNotes, { events = [$37, $CD] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$73, $57, $75, $57, $75, $57, $75, $57, $75, $57, $75, $57] }
  emit SpcNotes, { events = [$75, $57, $75, $57, $75, $57, $75, $57, $75, $57, $75, $57] }
  emit SpcNotes, { events = [$CA, $CF, $CD] }
  emit SpcChannelEnd

Song_Victory_Channel4:
  emit SpcPan, { pan = $80 }
  emit SpcChannelVolume, { volume = $C8 }
  emit SpcInstrument, { slot = $21 }
  emit SpcPitchModulationOn
  emit SpcNotes, { events = [$D0] }
  emit SpcOctave, { octave = $05 }
  emit SpcNotes, { events = [$73, $73, $73, $73, $76, $76, $76, $73, $73, $73, $73, $73] }
  emit SpcNotes, { events = [$CD, $73, $73, $CA, $C5, $CA, $CD] }
  emit SpcChannelEnd

Song_Victory_Channel5:
  emit SpcPan, { pan = $B0 }
  emit SpcChannelVolume, { volume = $8C }
  emit SpcInstrument, { slot = $25 }
  emit SpcPitchModulationOn
  emit SpcNotes, { events = [$D1] }
  emit SpcOctave, { octave = $05 }
  emit SpcNotes, { events = [$55, $A0] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0A, $37] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$A0] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$37, $73, $A0] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$37, $73, $CD, $73, $05, $B6, $CA, $CD] }
  emit SpcChannelEnd

Song_Victory_Channel6:
  emit SpcPan, { pan = $50 }
  emit SpcChannelVolume, { volume = $9B }
  emit SpcInstrument, { slot = $24 }
  emit SpcPitchModulationOn
  emit SpcNotes, { events = [$D0] }
  emit SpcVibrato, { parameters = [$0A, $13, $C4] }
  emit SpcOctave, { octave = $05 }
  emit SpcNotes, { events = [$55, $A0] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$37, $0A] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$73, $A0] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$37, $73, $A0] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$37, $CD, $37, $05, $B6, $CA, $CD] }
  emit SpcChannelEnd

Song_Victory_Channel7:
  emit SpcPan, { pan = $55 }
  emit SpcChannelVolume, { volume = $96 }
  emit SpcInstrument, { slot = $24 }
  emit SpcPitchModulationOn
  emit SpcNotes, { events = [$D1] }
  emit SpcVibrato, { parameters = [$0A, $11, $C4] }
  emit SpcOctave, { octave = $05 }
  emit SpcNotes, { events = [$0A, $55, $A0, $73, $28, $55, $A0] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$28, $55, $A0, $CD, $A0, $8C, $B6, $CA, $CD] }
  emit SpcChannelEnd

Song_Victory_Channel8:
  emit SpcPan, { pan = $5A }
  emit SpcChannelVolume, { volume = $8C }
  emit SpcInstrument, { slot = $24 }
  emit SpcPitchModulationOn
  emit SpcNotes, { events = [$D1] }
  emit SpcVibrato, { parameters = [$0A, $10, $C4] }
  emit SpcOctave, { octave = $04 }
  emit SpcNotes, { events = [$A0] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$37, $82, $55, $0A, $37, $73] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0A, $37, $73, $CD, $73, $50, $B6, $CA, $CD] }
  emit SpcChannelEnd

Song_Victory_End:
