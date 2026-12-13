; SONG-1E - New Continent Rises.
  emit SpcSongHeader, {
    payload_bytes = Song_NewContinentRises_End - Song_NewContinentRises - 2,
    pointer_origin = (Song_NewContinentRises_Channel1 & $FFFF),
    channel_starts = [
      (Song_NewContinentRises_Channel1 & $FFFF), (Song_NewContinentRises_Channel2 & $FFFF),
      (Song_NewContinentRises_Channel3 & $FFFF), (Song_NewContinentRises_Channel4 & $FFFF),
      (Song_NewContinentRises_Channel5 & $FFFF), (Song_NewContinentRises_Channel6 & $FFFF),
      (Song_NewContinentRises_Channel7 & $FFFF), (Song_NewContinentRises_Channel8 & $FFFF)
    ],
    channel_end = (Song_NewContinentRises_End & $FFFF)
  }

Song_NewContinentRises_Channel1:
  emit SpcTempo, { tempo = $78 }
  emit SpcPan, { pan = $52 }
  emit SpcChannelVolume, { volume = $FF }
  emit SpcInstrument, { slot = $20 }
  emit SpcPitchModulationOn
  emit SpcADSRAttack, { value = $01 }
  emit SpcADSRSustainRate, { value = $03 }
  emit SpcOctave, { octave = $01 }
  emit SpcNotes, { events = [$1E, $B4, $B4, $B4, $B4, $B4, $B4, $B4, $B4, $B4] }
  emit SpcChannelEnd

Song_NewContinentRises_Channel2:
  emit SpcPan, { pan = $BB }
  emit SpcChannelVolume, { volume = $FF }
  emit SpcInstrument, { slot = $20 }
  emit SpcPitchModulationOn
  emit SpcADSRAttack, { value = $01 }
  emit SpcADSRSustainRate, { value = $03 }
  emit SpcNoteGateParameter, { value = $FE }
  emit SpcEchoOn
  emit SpcOctave, { octave = $01 }
  emit SpcNotes, { events = [$1E, $B4, $B4, $B4, $B4, $B4, $B4, $B4, $B4, $B4] }
  emit SpcChannelEnd

Song_NewContinentRises_Channel3:
  emit SpcNotes, { events = [$C3, $C3] }
  emit SpcPan, { pan = $8E }
  emit SpcChannelVolume, { volume = $FF }
  emit SpcInstrument, { slot = $20 }
  emit SpcPitchModulationOn
  emit SpcADSRAttack, { value = $01 }
  emit SpcADSRSustainRate, { value = $03 }
  emit SpcNoteGateParameter, { value = $FF }
  emit SpcEchoOn
  emit SpcOctave, { octave = $02 }
  emit SpcNotes, { events = [$0F, $B4, $B4, $B4, $B4, $B4, $B4, $B4, $B4, $B4, $B4, $B4] }
  emit SpcChannelEnd

Song_NewContinentRises_Channel4:
  emit SpcNotes, { events = [$C3, $C3] }
  emit SpcPan, { pan = $30 }
  emit SpcChannelVolume, { volume = $FF }
  emit SpcInstrument, { slot = $20 }
  emit SpcPitchModulationOn
  emit SpcADSRAttack, { value = $01 }
  emit SpcADSRSustainRate, { value = $03 }
  emit SpcEchoOn
  emit SpcOctave, { octave = $01 }
  emit SpcNotes, { events = [$0F, $B4, $B4, $B4, $B4, $B4, $B4, $B4, $B4, $B4, $B4, $B4] }
  emit SpcChannelEnd

Song_NewContinentRises_Channel5:
  emit SpcNotes, { events = [$C3, $C3, $C3, $C3] }
  emit SpcPan, { pan = $70 }
  emit SpcChannelVolume, { volume = $FF }
  emit SpcInstrument, { slot = $20 }
  emit SpcPitchModulationOn
  emit SpcADSRAttack, { value = $01 }
  emit SpcADSRSustainRate, { value = $04 }
  emit SpcNoteGateParameter, { value = $FD }
  emit SpcEchoOn
  emit SpcOctave, { octave = $01 }
  emit SpcNotes, { events = [$00, $B4, $B4, $B4, $B4, $B4, $B4, $B4, $B4, $B4] }
  emit SpcChannelEnd

Song_NewContinentRises_Channel6:
  emit SpcNotes, { events = [$C3, $C3, $C3, $C3] }
  emit SpcPan, { pan = $D0 }
  emit SpcChannelVolume, { volume = $FF }
  emit SpcInstrument, { slot = $20 }
  emit SpcPitchModulationOn
  emit SpcADSRAttack, { value = $01 }
  emit SpcADSRSustainRate, { value = $04 }
  emit SpcEchoOn
  emit SpcOctave, { octave = $01 }
  emit SpcNotes, { events = [$00, $B4, $B4, $B4, $B4, $B4, $B4, $B4, $B4, $B4] }
  emit SpcChannelEnd

Song_NewContinentRises_Channel7:
  emit SpcPan, { pan = $80 }
  emit SpcChannelVolume, { volume = $FF }
  emit SpcInstrument, { slot = $20 }
  emit SpcPitchModulationOn
  emit SpcOctave, { octave = $06 }
  emit SpcNotes, { events = [$C3] }
  emit SpcChannelEnd

Song_NewContinentRises_Channel8:
  emit SpcPan, { pan = $80 }
  emit SpcChannelVolume, { volume = $FF }
  emit SpcInstrument, { slot = $20 }
  emit SpcPitchModulationOn
  emit SpcOctave, { octave = $06 }
  emit SpcNotes, { events = [$C3] }
  emit SpcChannelEnd

Song_NewContinentRises_End:
