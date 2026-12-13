; SONG-30 - Elemental Acquired.
  emit SpcSongHeader, {
    payload_bytes = Song_ElementalAcquired_End - Song_ElementalAcquired - 2,
    pointer_origin = (Song_ElementalAcquired_Channel1 & $FFFF),
    channel_starts = [
      (Song_ElementalAcquired_Channel1 & $FFFF), (Song_ElementalAcquired_Channel2 & $FFFF),
      (Song_ElementalAcquired_Channel3 & $FFFF), (Song_ElementalAcquired_Channel4 & $FFFF),
      (Song_ElementalAcquired_Channel5 & $FFFF), (Song_ElementalAcquired_Channel6 & $FFFF),
      (Song_ElementalAcquired_Channel7 & $FFFF), (Song_ElementalAcquired_Channel8 & $FFFF)
    ],
    channel_end = (Song_ElementalAcquired_End & $FFFF)
  }

Song_ElementalAcquired_Channel1:
  emit SpcTempo, { tempo = $8C }
  emit SpcGlobalVolume, { volume = $AA }
  emit SpcPan, { pan = $80 }
  emit SpcInstrument, { slot = $22 }
  emit SpcChannelVolume, { volume = $96 }
  emit SpcPitchModulationOn
  emit SpcNotes, { events = [$C5] }
  emit SpcOctave, { octave = $06 }
  emit SpcNotes, { events = [$19, $37, $55, $82] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$14] }
  emit SpcChannelEnd

Song_ElementalAcquired_Channel2:
  emit SpcPan, { pan = $80 }
  emit SpcInstrument, { slot = $21 }
  emit SpcChannelVolume, { volume = $9B }
  emit SpcADSRSustainRate, { value = $08 }
  emit SpcPitchModulationOn
  emit SpcOctave, { octave = $05 }
  emit SpcNotes, { events = [$82] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$19, $37, $64] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$AF] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$19, $64, $AF, $7A] }
  emit SpcChannelEnd

Song_ElementalAcquired_Channel3:
  emit SpcPan, { pan = $80 }
  emit SpcInstrument, { slot = $21 }
  emit SpcChannelVolume, { volume = $9B }
  emit SpcADSRSustainRate, { value = $08 }
  emit SpcPitchModulationOn
  emit SpcOctave, { octave = $05 }
  emit SpcNotes, { events = [$37, $82] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0A, $19] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$64, $82] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$37, $64, $4D] }
  emit SpcChannelEnd

Song_ElementalAcquired_Channel4:
  emit SpcPan, { pan = $80 }
  emit SpcInstrument, { slot = $21 }
  emit SpcChannelVolume, { volume = $9B }
  emit SpcADSRSustainRate, { value = $08 }
  emit SpcPitchModulationOn
  emit SpcOctave, { octave = $05 }
  emit SpcNotes, { events = [$19, $64, $82, $A0, $46, $64, $AF] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$37, $11] }
  emit SpcChannelEnd

Song_ElementalAcquired_Channel5:
  emit SpcPan, { pan = $80 }
  emit SpcInstrument, { slot = $20 }
  emit SpcChannelVolume, { volume = $96 }
  emit SpcADSRSustainRate, { value = $08 }
  emit SpcPitchModulationOn
  emit SpcOctave, { octave = $05 }
  emit SpcNotes, { events = [$82] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$19, $37, $64] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$AF] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$19, $64, $AF, $7A] }
  emit SpcChannelEnd

Song_ElementalAcquired_Channel6:
  emit SpcPan, { pan = $80 }
  emit SpcInstrument, { slot = $20 }
  emit SpcChannelVolume, { volume = $96 }
  emit SpcADSRSustainRate, { value = $08 }
  emit SpcPitchModulationOn
  emit SpcOctave, { octave = $05 }
  emit SpcNotes, { events = [$37, $82] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0A, $19] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$64, $82] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$37, $64, $4D] }
  emit SpcChannelEnd

Song_ElementalAcquired_Channel7:
  emit SpcPan, { pan = $80 }
  emit SpcInstrument, { slot = $20 }
  emit SpcChannelVolume, { volume = $96 }
  emit SpcADSRSustainRate, { value = $08 }
  emit SpcPitchModulationOn
  emit SpcOctave, { octave = $05 }
  emit SpcNotes, { events = [$19, $64, $82, $A0, $46, $64, $AF] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$37, $11] }
  emit SpcChannelEnd

Song_ElementalAcquired_Channel8:
  emit SpcPan, { pan = $80 }
  emit SpcInstrument, { slot = $20 }
  emit SpcChannelVolume, { volume = $96 }
  emit SpcADSRSustainRate, { value = $08 }
  emit SpcPitchModulationOn
  emit SpcOctave, { octave = $04 }
  emit SpcNotes, { events = [$82] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$19, $37, $64, $19, $37, $64, $AF, $7A] }
  emit SpcChannelEnd

Song_ElementalAcquired_End:
