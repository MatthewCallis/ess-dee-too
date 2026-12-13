; SONG-2E - Mara's Key.
  emit SpcSongHeader, {
    payload_bytes = Song_MarasKey_End - Song_MarasKey - 2,
    pointer_origin = (Song_MarasKey_Channel1 & $FFFF),
    channel_starts = [
      (Song_MarasKey_Channel1 & $FFFF), (Song_MarasKey_Channel2 & $FFFF),
      (Song_MarasKey_Channel3 & $FFFF), (Song_MarasKey_Channel4 & $FFFF),
      (Song_MarasKey_Channel5 & $FFFF), (Song_MarasKey_Channel6 & $FFFF),
      (Song_MarasKey_Channel7 & $FFFF), (Song_MarasKey_Channel8 & $FFFF)
    ],
    channel_end = (Song_MarasKey_End & $FFFF)
  }

Song_MarasKey_Channel1:
  emit SpcTempo, { tempo = $91 }
  emit SpcGlobalVolume, { volume = $AA }
  emit SpcPan, { pan = $80 }
  emit SpcChannelVolume, { volume = $96 }
  emit SpcInstrument, { slot = $22 }
  emit SpcPitchModulationOn
  emit SpcNotes, { events = [$C5] }
  emit SpcOctave, { octave = $06 }
  emit SpcNotes, { events = [$19, $37, $55, $82] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$14] }
  emit SpcChannelEnd

Song_MarasKey_Channel2:
  emit SpcPan, { pan = $80 }
  emit SpcChannelVolume, { volume = $96 }
  emit SpcInstrument, { slot = $20 }
  emit SpcPitchModulationOn
  emit SpcADSRSustainRate, { value = $08 }
  emit SpcOctave, { octave = $05 }
  emit SpcNotes, { events = [$83, $B0] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$1A, $64, $CD, $37, $CD, $AF, $A0, $7A] }
  emit SpcChannelEnd

Song_MarasKey_Channel3:
  emit SpcPan, { pan = $80 }
  emit SpcChannelVolume, { volume = $96 }
  emit SpcInstrument, { slot = $20 }
  emit SpcPitchModulationOn
  emit SpcADSRSustainRate, { value = $08 }
  emit SpcOctave, { octave = $05 }
  emit SpcNotes, { events = [$38, $65, $83] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$37, $CD] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$AF, $CD] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$64, $37, $4D] }
  emit SpcChannelEnd

Song_MarasKey_Channel4:
  emit SpcPan, { pan = $80 }
  emit SpcChannelVolume, { volume = $96 }
  emit SpcInstrument, { slot = $20 }
  emit SpcPitchModulationOn
  emit SpcADSRSustainRate, { value = $08 }
  emit SpcOctave, { octave = $05 }
  emit SpcNotes, { events = [$1A, $47, $65] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$19, $CD] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$82, $CD, $AF] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$19, $11] }
  emit SpcChannelEnd

Song_MarasKey_Channel5:
  emit SpcPan, { pan = $80 }
  emit SpcChannelVolume, { volume = $96 }
  emit SpcInstrument, { slot = $20 }
  emit SpcPitchModulationOn
  emit SpcADSRSustainRate, { value = $08 }
  emit SpcNotes, { events = [$CB] }
  emit SpcOctave, { octave = $05 }
  emit SpcNotes, { events = [$A0, $CD, $64, $CD, $82, $A0, $7A] }
  emit SpcChannelEnd

Song_MarasKey_Channel6:
  emit SpcPan, { pan = $80 }
  emit SpcChannelVolume, { volume = $9B }
  emit SpcInstrument, { slot = $21 }
  emit SpcPitchModulationOn
  emit SpcADSRSustainRate, { value = $08 }
  emit SpcOctave, { octave = $05 }
  emit SpcNotes, { events = [$83, $B0] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$1A, $64, $CD, $37, $CD, $AF, $A0, $7A] }
  emit SpcChannelEnd

Song_MarasKey_Channel7:
  emit SpcPan, { pan = $80 }
  emit SpcChannelVolume, { volume = $9B }
  emit SpcInstrument, { slot = $21 }
  emit SpcPitchModulationOn
  emit SpcADSRSustainRate, { value = $08 }
  emit SpcOctave, { octave = $05 }
  emit SpcNotes, { events = [$38, $65, $83] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$37, $CD] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$AF, $CD] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$64, $37, $4D] }
  emit SpcChannelEnd

Song_MarasKey_Channel8:
  emit SpcPan, { pan = $80 }
  emit SpcChannelVolume, { volume = $9B }
  emit SpcInstrument, { slot = $21 }
  emit SpcPitchModulationOn
  emit SpcADSRSustainRate, { value = $08 }
  emit SpcOctave, { octave = $05 }
  emit SpcNotes, { events = [$1A, $47, $65] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$19, $CD] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$82, $CD, $AF] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$19, $11] }
  emit SpcChannelEnd

Song_MarasKey_End:
