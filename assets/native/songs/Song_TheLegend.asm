; SONG-13 - The Legend.
  emit SpcSongHeader, {
    payload_bytes = Song_TheLegend_End - Song_TheLegend - 2,
    pointer_origin = (Song_TheLegend_Channel1 & $FFFF),
    channel_starts = [
      (Song_TheLegend_Channel1 & $FFFF), (Song_TheLegend_Channel2 & $FFFF),
      (Song_TheLegend_Channel3 & $FFFF), (Song_TheLegend_Channel4 & $FFFF),
      (Song_TheLegend_Channel5 & $FFFF), (Song_TheLegend_Channel6 & $FFFF),
      (Song_TheLegend_Channel7 & $FFFF), (Song_TheLegend_Channel8 & $FFFF)
    ],
    channel_end = (Song_TheLegend_End & $FFFF)
  }

Song_TheLegend_Channel1:
  emit SpcTempo, { tempo = $50 }
  emit SpcPan, { pan = $80 }
  emit SpcGlobalVolume, { volume = $8C }
  emit SpcFF88Parameter, { value = $21 }
  emit SpcPitchModulationOn
  emit SpcNotes, { events = [$C3, $C3, $C3, $C3, $C3, $C3, $C3, $C4] }
  emit SpcOctave, { octave = $06 }
  emit SpcChannelVolume, { volume = $FF }
  emit SpcInstrument, { slot = $21 }
  emit SpcNotes, { events = [$73, $CA] }

Song_TheLegend_Phrase01:
  emit SpcOctave, { octave = $05 }
  emit SpcChannelVolume, { volume = $A0 }
  emit SpcInstrument, { slot = $20 }
  emit SpcNotes, { events = [$73, $CA] }
  emit SpcOctaveIncrement
  emit SpcChannelVolume, { volume = $FF }
  emit SpcInstrument, { slot = $21 }
  emit SpcNotes, { events = [$73, $CA] }
  emit SpcOctaveDecrement
  emit SpcChannelVolume, { volume = $A0 }
  emit SpcInstrument, { slot = $20 }
  emit SpcNotes, { events = [$73, $CA] }
  emit SpcOctaveIncrement
  emit SpcChannelVolume, { volume = $FF }
  emit SpcInstrument, { slot = $21 }
  emit SpcNotes, { events = [$73, $CA] }
  emit SpcOctaveDecrement
  emit SpcChannelVolume, { volume = $A0 }
  emit SpcInstrument, { slot = $20 }
  emit SpcNotes, { events = [$73, $CA] }
  emit SpcOctaveIncrement
  emit SpcChannelVolume, { volume = $FF }
  emit SpcInstrument, { slot = $21 }
  emit SpcNotes, { events = [$73, $CA] }
  emit SpcOctaveDecrement
  emit SpcChannelVolume, { volume = $A0 }
  emit SpcInstrument, { slot = $20 }
  emit SpcNotes, { events = [$73, $CA] }
  emit SpcOctaveIncrement
  emit SpcChannelVolume, { volume = $FF }
  emit SpcInstrument, { slot = $21 }
  emit SpcNotes, { events = [$73, $CA] }
  emit SpcOctaveDecrement
  emit SpcChannelVolume, { volume = $A0 }
  emit SpcInstrument, { slot = $20 }
  emit SpcNotes, { events = [$73, $CA] }
  emit SpcOctaveIncrement
  emit SpcChannelVolume, { volume = $FF }
  emit SpcInstrument, { slot = $21 }
  emit SpcNotes, { events = [$73, $CA] }
  emit SpcOctaveDecrement
  emit SpcChannelVolume, { volume = $A0 }
  emit SpcInstrument, { slot = $20 }
  emit SpcNotes, { events = [$73, $CA] }
  emit SpcOctaveIncrement
  emit SpcChannelVolume, { volume = $FF }
  emit SpcInstrument, { slot = $21 }
  emit SpcNotes, { events = [$73, $CA] }
  emit SpcOctaveDecrement
  emit SpcChannelVolume, { volume = $A0 }
  emit SpcInstrument, { slot = $20 }
  emit SpcNotes, { events = [$73, $CA] }
  emit SpcOctaveIncrement
  emit SpcChannelVolume, { volume = $FF }
  emit SpcInstrument, { slot = $21 }
  emit SpcNotes, { events = [$73, $CA] }
  emit SpcOctaveDecrement
  emit SpcChannelVolume, { volume = $A0 }
  emit SpcInstrument, { slot = $20 }
  emit SpcNotes, { events = [$73, $CB] }
  emit SpcOctaveIncrement
  emit SpcChannelVolume, { volume = $FF }
  emit SpcInstrument, { slot = $21 }
  emit SpcNotes, { events = [$73, $CB] }
  emit SpcOctaveDecrement
  emit SpcChannelVolume, { volume = $A0 }
  emit SpcInstrument, { slot = $20 }
  emit SpcNotes, { events = [$73, $CD, $73, $CA] }
  emit SpcOctaveIncrement
  emit SpcChannelVolume, { volume = $FF }
  emit SpcInstrument, { slot = $21 }
  emit SpcNotes, { events = [$73, $CA] }
  emit SpcOctaveDecrement
  emit SpcChannelVolume, { volume = $A0 }
  emit SpcInstrument, { slot = $20 }
  emit SpcNotes, { events = [$73, $CA] }
  emit SpcOctaveIncrement
  emit SpcChannelVolume, { volume = $FF }
  emit SpcInstrument, { slot = $21 }
  emit SpcNotes, { events = [$73, $CA] }
  emit SpcOctaveDecrement
  emit SpcChannelVolume, { volume = $A0 }
  emit SpcInstrument, { slot = $20 }
  emit SpcNotes, { events = [$73, $CA] }
  emit SpcOctaveIncrement
  emit SpcChannelVolume, { volume = $FF }
  emit SpcInstrument, { slot = $21 }
  emit SpcNotes, { events = [$73, $CA] }
  emit SpcOctaveDecrement
  emit SpcChannelVolume, { volume = $A0 }
  emit SpcInstrument, { slot = $20 }
  emit SpcNotes, { events = [$73, $CA] }
  emit SpcOctaveIncrement
  emit SpcChannelVolume, { volume = $FF }
  emit SpcInstrument, { slot = $21 }
  emit SpcNotes, { events = [$73, $CA] }
  emit SpcOctaveDecrement
  emit SpcChannelVolume, { volume = $A0 }
  emit SpcInstrument, { slot = $20 }
  emit SpcNotes, { events = [$73, $CA] }
  emit SpcOctaveIncrement
  emit SpcChannelVolume, { volume = $FF }
  emit SpcInstrument, { slot = $21 }
  emit SpcNotes, { events = [$73, $CA] }
  emit SpcOctaveDecrement
  emit SpcChannelVolume, { volume = $A0 }
  emit SpcInstrument, { slot = $20 }
  emit SpcNotes, { events = [$73, $CA] }
  emit SpcOctaveIncrement
  emit SpcChannelVolume, { volume = $FF }
  emit SpcInstrument, { slot = $21 }
  emit SpcNotes, { events = [$73, $CA] }
  emit SpcOctaveDecrement
  emit SpcChannelVolume, { volume = $A0 }
  emit SpcInstrument, { slot = $20 }
  emit SpcNotes, { events = [$73, $CA] }
  emit SpcOctaveIncrement
  emit SpcChannelVolume, { volume = $FF }
  emit SpcInstrument, { slot = $21 }
  emit SpcNotes, { events = [$73, $CA] }
  emit SpcOctaveDecrement
  emit SpcChannelVolume, { volume = $A0 }
  emit SpcInstrument, { slot = $20 }
  emit SpcNotes, { events = [$73, $CA] }
  emit SpcOctaveIncrement
  emit SpcChannelVolume, { volume = $FF }
  emit SpcInstrument, { slot = $21 }
  emit SpcNotes, { events = [$73, $73, $CB] }
  emit SpcOctaveDecrement
  emit SpcChannelVolume, { volume = $A0 }
  emit SpcInstrument, { slot = $20 }
  emit SpcNotes, { events = [$73, $CA] }
  emit SpcOctaveIncrement
  emit SpcChannelVolume, { volume = $FF }
  emit SpcInstrument, { slot = $21 }
  emit SpcNotes, { events = [$73, $CA] }
  emit SpcOctaveDecrement
  emit SpcChannelVolume, { volume = $A0 }
  emit SpcInstrument, { slot = $20 }
  emit SpcNotes, { events = [$73, $CA] }
  emit SpcOctaveIncrement
  emit SpcChannelVolume, { volume = $FF }
  emit SpcInstrument, { slot = $21 }
  emit SpcNotes, { events = [$73, $CA] }
  emit SpcOctaveDecrement
  emit SpcChannelVolume, { volume = $A0 }
  emit SpcInstrument, { slot = $20 }
  emit SpcNotes, { events = [$73, $CA] }
  emit SpcOctaveIncrement
  emit SpcChannelVolume, { volume = $FF }
  emit SpcInstrument, { slot = $21 }
  emit SpcNotes, { events = [$73, $CA] }
  emit SpcOctaveDecrement
  emit SpcChannelVolume, { volume = $A0 }
  emit SpcInstrument, { slot = $20 }
  emit SpcNotes, { events = [$73, $CA] }
  emit SpcOctaveIncrement
  emit SpcChannelVolume, { volume = $FF }
  emit SpcInstrument, { slot = $21 }
  emit SpcNotes, { events = [$73, $CA] }
  emit SpcOctaveDecrement
  emit SpcChannelVolume, { volume = $A0 }
  emit SpcInstrument, { slot = $20 }
  emit SpcNotes, { events = [$73, $CA] }
  emit SpcOctaveIncrement
  emit SpcChannelVolume, { volume = $FF }
  emit SpcInstrument, { slot = $21 }
  emit SpcNotes, { events = [$73, $CA] }
  emit SpcOctaveDecrement
  emit SpcChannelVolume, { volume = $A0 }
  emit SpcInstrument, { slot = $20 }
  emit SpcNotes, { events = [$73, $CA] }
  emit SpcOctaveIncrement
  emit SpcChannelVolume, { volume = $FF }
  emit SpcInstrument, { slot = $21 }
  emit SpcNotes, { events = [$73, $CA] }
  emit SpcOctaveDecrement
  emit SpcChannelVolume, { volume = $A0 }
  emit SpcInstrument, { slot = $20 }
  emit SpcNotes, { events = [$73, $CA] }
  emit SpcOctaveIncrement
  emit SpcChannelVolume, { volume = $FF }
  emit SpcInstrument, { slot = $21 }
  emit SpcNotes, { events = [$73, $CA] }
  emit SpcOctaveDecrement
  emit SpcChannelVolume, { volume = $A0 }
  emit SpcInstrument, { slot = $20 }
  emit SpcNotes, { events = [$73, $CB] }
  emit SpcOctaveIncrement
  emit SpcChannelVolume, { volume = $FF }
  emit SpcInstrument, { slot = $21 }
  emit SpcNotes, { events = [$73, $CB] }
  emit SpcOctaveDecrement
  emit SpcChannelVolume, { volume = $A0 }
  emit SpcInstrument, { slot = $20 }
  emit SpcNotes, { events = [$73, $CD, $73, $CA] }
  emit SpcOctaveIncrement
  emit SpcChannelVolume, { volume = $FF }
  emit SpcInstrument, { slot = $21 }
  emit SpcNotes, { events = [$73, $CA] }
  emit SpcOctaveDecrement
  emit SpcChannelVolume, { volume = $A0 }
  emit SpcInstrument, { slot = $20 }
  emit SpcNotes, { events = [$73, $CA] }
  emit SpcOctaveIncrement
  emit SpcChannelVolume, { volume = $FF }
  emit SpcInstrument, { slot = $21 }
  emit SpcNotes, { events = [$73, $CA] }
  emit SpcOctaveDecrement
  emit SpcChannelVolume, { volume = $A0 }
  emit SpcInstrument, { slot = $20 }
  emit SpcNotes, { events = [$73, $CA] }
  emit SpcOctaveIncrement
  emit SpcChannelVolume, { volume = $FF }
  emit SpcInstrument, { slot = $21 }
  emit SpcNotes, { events = [$73, $CA] }
  emit SpcOctaveDecrement
  emit SpcChannelVolume, { volume = $A0 }
  emit SpcInstrument, { slot = $20 }
  emit SpcNotes, { events = [$73, $CA] }
  emit SpcOctaveIncrement
  emit SpcChannelVolume, { volume = $FF }
  emit SpcInstrument, { slot = $21 }
  emit SpcNotes, { events = [$73, $CA] }
  emit SpcOctaveDecrement
  emit SpcChannelVolume, { volume = $A0 }
  emit SpcInstrument, { slot = $20 }
  emit SpcNotes, { events = [$73, $CA] }
  emit SpcOctaveIncrement
  emit SpcChannelVolume, { volume = $FF }
  emit SpcInstrument, { slot = $21 }
  emit SpcNotes, { events = [$73, $CA] }
  emit SpcOctaveDecrement
  emit SpcChannelVolume, { volume = $A0 }
  emit SpcInstrument, { slot = $20 }
  emit SpcNotes, { events = [$73, $CA] }
  emit SpcOctaveIncrement
  emit SpcChannelVolume, { volume = $FF }
  emit SpcInstrument, { slot = $21 }
  emit SpcNotes, { events = [$73, $CA] }
  emit SpcOctaveDecrement
  emit SpcChannelVolume, { volume = $A0 }
  emit SpcInstrument, { slot = $20 }
  emit SpcNotes, { events = [$73, $CA] }
  emit SpcOctaveIncrement
  emit SpcChannelVolume, { volume = $FF }
  emit SpcInstrument, { slot = $21 }
  emit SpcNotes, { events = [$73, $CA] }
  emit SpcOctaveDecrement
  emit SpcChannelVolume, { volume = $A0 }
  emit SpcInstrument, { slot = $20 }
  emit SpcNotes, { events = [$73, $CA] }
  emit SpcOctaveIncrement
  emit SpcChannelVolume, { volume = $FF }
  emit SpcInstrument, { slot = $21 }
  emit SpcNotes, { events = [$73, $73, $CD, $73] }
  emit SpcOctaveDecrement
  emit SpcChannelVolume, { volume = $A0 }
  emit SpcInstrument, { slot = $20 }
  emit SpcNotes, { events = [$73, $CA] }
  emit SpcOctaveIncrement
  emit SpcChannelVolume, { volume = $FF }
  emit SpcInstrument, { slot = $21 }
  emit SpcNotes, { events = [$73, $CA] }
  emit SpcOctaveDecrement
  emit SpcChannelVolume, { volume = $A0 }
  emit SpcInstrument, { slot = $20 }
  emit SpcNotes, { events = [$73, $73, $CD] }
  emit SpcOctaveIncrement
  emit SpcChannelVolume, { volume = $FF }
  emit SpcInstrument, { slot = $21 }
  emit SpcNotes, { events = [$73, $CD] }
  emit SpcOctaveDecrement
  emit SpcChannelVolume, { volume = $A0 }
  emit SpcInstrument, { slot = $20 }
  emit SpcNotes, { events = [$73, $73, $CD, $73, $73, $CB] }
  emit SpcOctaveIncrement
  emit SpcChannelVolume, { volume = $FF }
  emit SpcInstrument, { slot = $21 }
  emit SpcNotes, { events = [$73, $CA] }
  emit SpcOctaveDecrement
  emit SpcChannelVolume, { volume = $A0 }
  emit SpcInstrument, { slot = $20 }
  emit SpcNotes, { events = [$73, $73, $CD] }
  emit SpcOctaveIncrement
  emit SpcChannelVolume, { volume = $FF }
  emit SpcInstrument, { slot = $21 }
  emit SpcNotes, { events = [$73, $CB] }
  emit SpcOctaveDecrement
  emit SpcChannelVolume, { volume = $A0 }
  emit SpcInstrument, { slot = $20 }
  emit SpcNotes, { events = [$73, $CD, $73, $CA] }
  emit SpcOctaveIncrement
  emit SpcChannelVolume, { volume = $FF }
  emit SpcInstrument, { slot = $21 }
  emit SpcNotes, { events = [$73, $CA] }
  emit SpcOctaveDecrement
  emit SpcChannelVolume, { volume = $A0 }
  emit SpcInstrument, { slot = $20 }
  emit SpcNotes, { events = [$73, $73, $CD] }
  emit SpcOctaveIncrement
  emit SpcChannelVolume, { volume = $FF }
  emit SpcInstrument, { slot = $21 }
  emit SpcNotes, { events = [$73, $CD] }
  emit SpcOctaveDecrement
  emit SpcChannelVolume, { volume = $A0 }
  emit SpcInstrument, { slot = $20 }
  emit SpcNotes, { events = [$73, $73, $CD, $73, $73, $CB] }
  emit SpcOctaveIncrement
  emit SpcChannelVolume, { volume = $FF }
  emit SpcInstrument, { slot = $21 }
  emit SpcNotes, { events = [$73, $CA] }
  emit SpcOctaveDecrement
  emit SpcChannelVolume, { volume = $A0 }
  emit SpcInstrument, { slot = $20 }
  emit SpcNotes, { events = [$73, $73, $CD] }
  emit SpcOctaveIncrement
  emit SpcChannelVolume, { volume = $FF }
  emit SpcInstrument, { slot = $21 }
  emit SpcNotes, { events = [$73, $CD] }
  emit SpcOctaveDecrement
  emit SpcChannelVolume, { volume = $A0 }
  emit SpcInstrument, { slot = $20 }
  emit SpcNotes, { events = [$73, $73, $CD, $73, $CA, $73, $CA, $73, $CA, $73, $CA, $73] }
  emit SpcNotes, { events = [$CA, $73, $CA, $73, $CA, $73, $CA, $73, $CA, $73, $CA, $73] }
  emit SpcNotes, { events = [$CA, $73, $CA, $73, $CA, $73, $CA, $73, $73, $73, $CD] }
  emit SpcOctaveIncrement
  emit SpcChannelVolume, { volume = $FF }
  emit SpcInstrument, { slot = $21 }
  emit SpcNotes, { events = [$73] }
  emit SpcOctaveDecrement
  emit SpcChannelVolume, { volume = $A0 }
  emit SpcInstrument, { slot = $20 }
  emit SpcNotes, { events = [$73, $73] }
  emit SpcOctaveIncrement
  emit SpcChannelVolume, { volume = $FF }
  emit SpcInstrument, { slot = $21 }
  emit SpcNotes, { events = [$73] }
  emit SpcJump, { target = (Song_TheLegend_Phrase01 & $FFFF) }

Song_TheLegend_Channel2:
  emit SpcPitchModulationOn
  emit SpcPan, { pan = $90 }
  emit SpcChannelVolume, { volume = $82 }
  emit SpcInstrument, { slot = $22 }
  emit SpcOctave, { octave = $05 }
  emit SpcNotes, { events = [$91, $91, $8F, $91, $8F, $91, $8F, $91, $8F, $91, $91, $91] }
  emit SpcNotes, { events = [$8F, $91, $8F, $91, $8F, $91, $8F, $91, $8F, $8F, $91, $91] }
  emit SpcNotes, { events = [$8F, $91, $8F, $91, $8F, $91, $8F, $91, $91, $91, $8F, $91] }
  emit SpcNotes, { events = [$8F, $91, $8F, $91, $8F, $91, $8F, $8F, $A0, $A0, $9E, $A0] }
  emit SpcNotes, { events = [$9E, $A0, $9E, $A0, $9E, $A0, $A0, $A0, $9E, $A0, $9E, $A0] }
  emit SpcNotes, { events = [$9E, $A0, $9E, $A0, $9E, $9E, $91, $91, $8F, $91, $8F, $91] }
  emit SpcNotes, { events = [$8F, $91, $8F, $91, $91, $91, $8F, $91, $8F, $91, $8F, $91] }
  emit SpcNotes, { events = [$8F, $91, $8F, $8F] }

Song_TheLegend_Phrase02:
  emit SpcInstrument, { slot = $23 }
  emit SpcOctave, { octave = $05 }
  emit SpcChannelVolume, { volume = $6E }
  emit SpcLoopStart, { count = $01 }
  emit SpcNotes, { events = [$91, $91, $91, $CD, $91, $91, $CD, $91, $91, $CD, $91, $91] }
  emit SpcNotes, { events = [$CD, $91, $91, $91, $91, $CD, $91, $91, $CD, $91, $91, $CD] }
  emit SpcNotes, { events = [$91, $91, $CD, $91, $91, $CD, $91, $CD, $91, $91, $91, $CD] }
  emit SpcNotes, { events = [$91, $91, $CD, $91, $91, $CD, $91, $91, $CD, $91, $91, $91] }
  emit SpcNotes, { events = [$91, $CD, $91, $91, $CD, $91, $91, $CD, $91, $91, $CD, $91] }
  emit SpcNotes, { events = [$91, $CD, $91, $CD, $A0, $A0, $A0, $CD, $A0, $A0, $CD, $A0] }
  emit SpcNotes, { events = [$A0, $CD, $A0, $A0, $CD, $A0, $A0, $A0, $A0, $CD, $A0, $A0] }
  emit SpcNotes, { events = [$CD, $A0, $A0, $CD, $A0, $A0, $CD, $A0, $A0, $CD, $A0, $CD] }
  emit SpcNotes, { events = [$91, $91, $91, $CD, $91, $91, $CD, $91, $91, $CD, $91, $91] }
  emit SpcNotes, { events = [$CD, $91, $91, $91, $91, $CD, $91, $91, $CD, $91, $91, $CD] }
  emit SpcNotes, { events = [$91, $91, $CD, $91, $91, $CD, $91, $CD] }
  emit SpcOctaveIncrement
  emit SpcLoopEnd
  emit SpcInstrument, { slot = $22 }
  emit SpcChannelVolume, { volume = $82 }
  emit SpcOctaveDecrement
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$A0, $CA, $A0, $A0, $CB, $A0, $A0, $CD, $A0, $CB, $A0, $CD] }
  emit SpcNotes, { events = [$A0, $CA, $A0, $A0, $CB, $A0, $A0, $CD, $A0, $CB, $A0, $CD] }
  emit SpcNotes, { events = [$91, $CA, $91, $91, $CB, $91, $91, $CD, $91, $CB, $91, $CD] }
  emit SpcNotes, { events = [$91, $CA, $91, $91, $CB, $91, $91, $CD, $91, $CB, $91, $CD] }
  emit SpcADSRSustainRate, { value = $07 }
  emit SpcPan, { pan = $80 }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$98, $BB, $55, $A0, $CD] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0A, $CD, $10] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$19] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$82, $37] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$A0] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$01, $BE, $CD, $73, $CD] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$01, $0A, $0A, $CD, $0A] }
  emit SpcJump, { target = (Song_TheLegend_Phrase02 & $FFFF) }

Song_TheLegend_Channel3:
  emit SpcPitchModulationOn
  emit SpcPan, { pan = $50 }
  emit SpcChannelVolume, { volume = $46 }
  emit SpcInstrument, { slot = $24 }
  emit SpcVibrato, { parameters = [$14, $12, $C3] }
  emit SpcADSRSustainRate, { value = $04 }
  emit SpcOctave, { octave = $06 }
  emit SpcNotes, { events = [$55, $46, $0A] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$73] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0A, $46, $55, $46, $0A] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$73] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0A, $28, $55, $46, $0A] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$73] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$55, $46, $0A] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$73] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0A, $46, $55, $46, $0A] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$73] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0A, $28, $55, $46, $0A] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$73] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$55, $46, $0A] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$73] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0A, $46, $55, $46, $0A] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$73] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0A, $28, $55, $46, $0A] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$73] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$55, $46, $0A] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$73] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0A, $46, $55, $46, $0A] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$73] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0A, $28, $55, $46, $0A] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$73] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$28, $0A] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$91, $55, $91] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0A, $28, $0A] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$91, $55, $91] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0A, $28, $0A] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$91, $55] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$28, $0A] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$91, $55, $91] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0A, $28, $0A] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$91, $55, $91] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0A, $28, $0A] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$91, $55] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$55, $46, $0A] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$73] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0A, $46, $55, $46, $0A] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$73] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0A, $28, $55, $46, $0A] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$73] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$55, $46, $0A] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$73] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0A, $46, $55, $46, $0A] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$73] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0A, $28, $55, $46, $0A] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$73] }

Song_TheLegend_Phrase03:
  emit SpcChannelVolume, { volume = $50 }
  emit SpcInstrument, { slot = $24 }
  emit SpcOctave, { octave = $05 }
  emit SpcNotes, { events = [$22, $6B, $BC, $B9] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$05] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$6E, $05, $22, $6B, $BC, $B9] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$05] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$6E] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$05, $1E, $B5, $05] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$8B, $3E, $BC, $B4, $22, $6B, $BC, $B9] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$05] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$6E, $05, $22, $6B, $BC, $B9, $BE, $91] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0A, $28, $55, $46, $0A, $28, $46, $55, $73, $91, $97, $BC] }
  emit SpcNotes, { events = [$91, $73, $1F, $05] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$8B, $3E, $BC, $B4] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$28, $46, $55, $CD, $55, $73, $55, $CD, $46, $55, $CD, $46] }
  emit SpcNotes, { events = [$28, $CD, $0A, $CD, $55, $73, $4D, $BC, $05, $28, $46, $55] }
  emit SpcNotes, { events = [$CD, $55, $73, $55, $CD, $46, $55, $CD, $46, $28, $CD, $0A] }
  emit SpcNotes, { events = [$CD, $55] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0A] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$89, $BC] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$8C, $A0] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0A, $28, $CD, $28, $46, $55, $73, $4D, $19, $37, $55, $CD] }
  emit SpcNotes, { events = [$55, $73, $82, $A0, $7D, $80, $9E] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$01] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$6E] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$01] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$73, $46, $0A] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$73] }
  emit SpcJump, { target = (Song_TheLegend_Phrase03 & $FFFF) }

Song_TheLegend_Channel4:
  emit SpcPitchModulationOn
  emit SpcPan, { pan = $B0 }
  emit SpcChannelVolume, { volume = $73 }
  emit SpcInstrument, { slot = $25 }
  emit SpcADSRSustainRate, { value = $05 }
  emit SpcOctave, { octave = $05 }
  emit SpcNotes, { events = [$22, $6B, $BC, $B9] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$05] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$6E, $05, $22, $6B, $BC, $B9] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$05] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$6E] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$05, $1E, $B5, $05] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$8B, $3E, $BC, $B4] }

Song_TheLegend_Phrase04:
  emit SpcChannelVolume, { volume = $73 }
  emit SpcInstrument, { slot = $25 }
  emit SpcOctave, { octave = $05 }
  emit SpcPan, { pan = $B0 }
  emit SpcADSRSustainRate, { value = $05 }
  emit SpcNotes, { events = [$22, $6B, $BC, $B9] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$05] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$6E, $05, $22, $6B, $BC, $B9] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$05] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$6E] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$05, $1E, $B5, $05] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$8B, $3E, $BC, $B4, $6D] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$02, $BC, $B9, $50, $05] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$50, $6D] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$02, $BC, $B9, $50, $05, $50, $69, $B5, $50, $22, $02, $BC] }
  emit SpcNotes, { events = [$B4] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$9D, $CD, $9D, $CD, $9D] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$07] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$8F] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$28, $73, $91, $A0] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$08] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$A0, $91, $70, $8E, $53, $3D, $05] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$88] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$05] }
  emit SpcPan, { pan = $A0 }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$97, $9E] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$08, $10, $17, $35, $4C, $53, $46, $28, $3D, $05] }
  emit SpcJump, { target = (Song_TheLegend_Phrase04 & $FFFF) }

Song_TheLegend_Channel5:
  emit SpcPitchModulationOn
  emit SpcPan, { pan = $AA }
  emit SpcChannelVolume, { volume = $73 }
  emit SpcInstrument, { slot = $25 }
  emit SpcADSRSustainRate, { value = $05 }
  emit SpcOctave, { octave = $04 }
  emit SpcNotes, { events = [$6D] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$02, $BC, $B9, $50, $05] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$50, $6D] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$02, $BC, $B9, $50, $05, $50, $96, $B5, $6E, $22, $02, $BC] }
  emit SpcNotes, { events = [$B4] }

Song_TheLegend_Phrase05:
  emit SpcPan, { pan = $AA }
  emit SpcOctave, { octave = $04 }
  emit SpcNotes, { events = [$6D] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$02, $BC, $B9, $50, $05] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$50, $6D] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$02, $BC, $B9, $50, $05, $50, $96, $B5, $6E, $22, $02, $BC] }
  emit SpcNotes, { events = [$B4, $22, $6B, $BC, $B9] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$05] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$6E, $05, $22, $6B, $BC, $B9] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$05] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$6E] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$05, $1E, $B5, $05] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$8B, $3E, $BC, $B4, $70, $CD, $70, $CD, $70, $8E, $53, $9A] }
  emit SpcNotes, { events = [$73, $91, $9D] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$07, $26] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$88, $BE, $91, $73, $46, $50, $6E, $41, $8C] }
  emit SpcPan, { pan = $80 }
  emit SpcNotes, { events = [$4C, $53, $71, $79, $80, $9E] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$00, $01] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$6E] }
  emit SpcJump, { target = (Song_TheLegend_Phrase05 & $FFFF) }

Song_TheLegend_Channel6:
  emit SpcPitchModulationOn
  emit SpcPan, { pan = $80 }
  emit SpcNotes, { events = [$C3, $C3, $C3, $C3, $C3, $C3, $C3, $C3] }

Song_TheLegend_Phrase06:
  emit SpcLoopStart, { count = $01 }
  emit SpcPan, { pan = $D0 }
  emit SpcChannelVolume, { volume = $64 }
  emit SpcInstrument, { slot = $26 }
  emit SpcOctave, { octave = $06 }
  emit SpcNotes, { events = [$55, $46, $0A] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$73] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0A, $46, $55, $46, $0A] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$73] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0A, $28, $55, $46, $0A] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$73] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$55, $46, $0A] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$73] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0A, $46, $55, $46, $0A] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$73] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0A, $28, $55, $46, $0A] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$73] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$55, $46, $0A] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$73] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0A, $46, $55, $46, $0A] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$73] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0A, $28, $55, $46, $0A] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$73] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$55, $46, $0A] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$73] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0A, $46, $55, $46, $0A] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$73] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0A, $28, $55, $46, $0A] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$73] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$28, $0A] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$91, $55, $91] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0A, $28, $0A] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$91, $55, $91] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0A, $28, $0A] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$91, $55] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$28, $0A] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$91, $55, $91] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0A, $28, $0A] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$91, $55, $91] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0A, $28, $0A] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$91, $55] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$55, $46, $0A] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$73] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0A, $46, $55, $46, $0A] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$73] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0A, $28, $55, $46, $0A] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$73] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$55, $46, $0A] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$73] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0A, $46, $55, $46, $0A] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$73] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0A, $28, $55, $46, $0A] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$73] }
  emit SpcLoopEnd
  emit SpcPan, { pan = $80 }
  emit SpcChannelVolume, { volume = $6E }
  emit SpcNotes, { events = [$73, $91, $A0, $73, $A0] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0A] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$A0, $91, $73, $91, $A0] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0A] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$91, $55, $A0, $91, $73, $91, $A0, $73] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0A, $28] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$A0, $91, $73, $91, $A0] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0A] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$91, $55, $A0, $91, $46, $55, $73, $91, $46] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0A] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$91, $55, $46, $55, $73] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0A] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$73, $46, $55, $28, $46, $55, $73, $91, $46] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0A] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$91, $55, $46, $55, $73] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0A] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$73, $46, $55, $28] }
  emit SpcChannelVolume, { volume = $73 }
  emit SpcInstrument, { slot = $25 }
  emit SpcPan, { pan = $60 }
  emit SpcADSRSustainRate, { value = $05 }
  emit SpcNotes, { events = [$1F, $26, $44, $4C, $53, $71, $69, $6A, $41] }
  emit SpcJump, { target = (Song_TheLegend_Phrase06 & $FFFF) }

Song_TheLegend_Channel7:
  emit SpcPitchModulationOn
  emit SpcPan, { pan = $70 }
  emit SpcChannelVolume, { volume = $78 }
  emit SpcInstrument, { slot = $22 }
  emit SpcOctave, { octave = $05 }
  emit SpcNotes, { events = [$28, $28, $26, $28, $26, $28, $26, $28, $26, $28, $28, $28] }
  emit SpcNotes, { events = [$26, $28, $26, $28, $26, $28, $26, $28, $26, $26, $28, $28] }
  emit SpcNotes, { events = [$26, $28, $26, $28, $26, $28, $26, $28, $28, $28, $26, $28] }
  emit SpcNotes, { events = [$26, $28, $26, $28, $26, $28, $26, $26, $37, $37, $35, $37] }
  emit SpcNotes, { events = [$35, $37, $35, $37, $35, $37, $37, $37, $35, $37, $35, $37] }
  emit SpcNotes, { events = [$35, $37, $35, $37, $35, $35, $28, $28, $26, $28, $26, $28] }
  emit SpcNotes, { events = [$26, $28, $26, $28, $28, $28, $26, $28, $26, $28, $26, $28] }
  emit SpcNotes, { events = [$26, $28, $26, $26] }

Song_TheLegend_Phrase07:
  emit SpcInstrument, { slot = $23 }
  emit SpcChannelVolume, { volume = $6E }
  emit SpcPan, { pan = $70 }
  emit SpcLoopStart, { count = $01 }
  emit SpcOctave, { octave = $06 }
  emit SpcNotes, { events = [$28, $28, $28, $CD, $28, $28, $CD, $28, $28, $CD, $28, $28] }
  emit SpcNotes, { events = [$CD, $28, $28, $28, $28, $CD, $28, $28, $CD, $28, $28, $CD] }
  emit SpcNotes, { events = [$28, $28, $CD, $28, $28, $CD, $28, $CD, $28, $28, $28, $CD] }
  emit SpcNotes, { events = [$28, $28, $CD, $28, $28, $CD, $28, $28, $CD, $28, $28, $28] }
  emit SpcNotes, { events = [$28, $CD, $28, $28, $CD, $28, $28, $CD, $28, $28, $CD, $28] }
  emit SpcNotes, { events = [$28, $CD, $28, $CD, $37, $37, $37, $CD, $37, $37, $CD, $37] }
  emit SpcNotes, { events = [$37, $CD, $37, $37, $CD, $37, $37, $37, $37, $CD, $37, $37] }
  emit SpcNotes, { events = [$CD, $37, $37, $CD, $37, $37, $CD, $37, $37, $CD, $37, $CD] }
  emit SpcNotes, { events = [$28, $28, $28, $CD, $28, $28, $CD, $28, $28, $CD, $28, $28] }
  emit SpcNotes, { events = [$CD, $28, $28, $28, $28, $CD, $28, $28, $CD, $28, $28, $CD] }
  emit SpcNotes, { events = [$28, $28, $CD, $28, $28, $CD, $28, $CD] }
  emit SpcLoopEnd
  emit SpcInstrument, { slot = $22 }
  emit SpcChannelVolume, { volume = $78 }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$37, $CA, $37, $37, $CB, $37, $37, $CD, $37, $CB, $37, $CD] }
  emit SpcNotes, { events = [$37, $CA, $37, $37, $CB, $37, $37, $CD, $37, $CB, $37, $CD] }
  emit SpcNotes, { events = [$28, $CA, $28, $28, $CB, $28, $28, $CD, $28, $CB, $28, $CD] }
  emit SpcNotes, { events = [$28, $CA, $28, $28, $CB, $28, $28, $CD, $28, $CB, $28, $0A] }
  emit SpcChannelVolume, { volume = $34 }
  emit SpcInstrument, { slot = $28 }
  emit SpcPan, { pan = $A0 }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$28, $46, $55, $73, $28, $46, $55, $73, $28, $46, $55, $73] }
  emit SpcNotes, { events = [$28, $46, $55, $73, $55, $73, $82, $A0, $55, $73, $82, $A0] }
  emit SpcNotes, { events = [$55, $73, $82, $A0, $55, $73, $82, $A0] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$05] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$6E] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$05, $53, $46, $28, $41, $05] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$6E, $05] }
  emit SpcJump, { target = (Song_TheLegend_Phrase07 & $FFFF) }

Song_TheLegend_Channel8:
  emit SpcPitchModulationOn
  emit SpcPan, { pan = $56 }
  emit SpcChannelVolume, { volume = $46 }
  emit SpcInstrument, { slot = $24 }
  emit SpcOctave, { octave = $06 }
  emit SpcNotes, { events = [$28, $0A] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$73, $28, $73] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0A, $28, $0A] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$73, $28, $73, $AF] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$28, $0A] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$73, $28] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$28, $0A] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$73, $28, $73] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0A, $28, $0A] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$73, $28, $73, $AF] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$28, $0A] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$73, $28] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$28, $0A] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$73, $28, $73] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0A, $28, $0A] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$73, $28, $73, $AF] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$28, $0A] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$73, $28] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$28, $0A] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$73, $28, $73] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0A, $28, $0A] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$73, $28, $73, $AF] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$28, $0A] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$73, $28, $A0, $91, $55, $28, $55, $91, $A0, $91, $55, $28] }
  emit SpcNotes, { events = [$55, $91, $A0, $91, $55, $28, $A0, $91, $55, $28, $55, $91] }
  emit SpcNotes, { events = [$A0, $91, $55, $28, $55, $91, $A0, $91, $55, $28] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$28, $0A] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$73, $28, $73] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0A, $28, $0A] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$73, $28, $73, $AF] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$28, $0A] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$73, $28] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$28, $0A] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$73, $28, $73] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0A, $28, $0A] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$73, $28, $73, $AF] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$28, $0A] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$73, $28] }

Song_TheLegend_Phrase08:
  emit SpcChannelVolume, { volume = $64 }
  emit SpcInstrument, { slot = $26 }
  emit SpcPan, { pan = $30 }
  emit SpcLoopStart, { count = $01 }
  emit SpcOctave, { octave = $06 }
  emit SpcNotes, { events = [$28, $0A] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$73, $28, $73] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0A, $28, $0A] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$73, $28, $73, $AF] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$28, $0A] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$73, $28] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$28, $0A] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$73, $28, $73] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0A, $28, $0A] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$73, $28, $73, $AF] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$28, $0A] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$73, $28] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$28, $0A] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$73, $28, $73] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0A, $28, $0A] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$73, $28, $73, $AF] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$28, $0A] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$73, $28] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$28, $0A] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$73, $28, $73] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0A, $28, $0A] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$73, $28, $73, $AF] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$28, $0A] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$73, $28, $A0, $91, $55, $28, $55, $91, $A0, $91, $55, $28] }
  emit SpcNotes, { events = [$55, $91, $A0, $91, $55, $28, $A0, $91, $55, $28, $55, $91] }
  emit SpcNotes, { events = [$A0, $91, $55, $28, $55, $91, $A0, $91, $55, $28] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$28, $0A] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$73, $28, $73] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0A, $28, $0A] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$73, $28, $73, $AF] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$28, $0A] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$73, $28] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$28, $0A] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$73, $28, $73] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0A, $28, $0A] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$73, $28, $73, $AF] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$28, $0A] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$73, $28] }
  emit SpcLoopEnd
  emit SpcChannelVolume, { volume = $78 }
  emit SpcInstrument, { slot = $27 }
  emit SpcPan, { pan = $56 }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$55, $73, $91, $CD, $91, $A0, $91, $CD, $73, $91, $CD, $73] }
  emit SpcNotes, { events = [$55, $CD, $46, $CD] }
  emit SpcChannelVolume, { volume = $3C }
  emit SpcInstrument, { slot = $24 }
  emit SpcNotes, { events = [$28, $46, $28, $B6, $BE] }
  emit SpcChannelVolume, { volume = $78 }
  emit SpcInstrument, { slot = $27 }
  emit SpcNotes, { events = [$73, $46, $0A] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$91] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$55, $73, $91, $CD, $91, $A0, $91, $CD, $73, $91, $CD, $73] }
  emit SpcNotes, { events = [$55, $CD, $46, $CD] }
  emit SpcChannelVolume, { volume = $3C }
  emit SpcInstrument, { slot = $24 }
  emit SpcNotes, { events = [$28, $91, $55, $B6, $BE, $C8, $C3, $C3, $C3, $C3] }
  emit SpcJump, { target = (Song_TheLegend_Phrase08 & $FFFF) }

Song_TheLegend_End:
