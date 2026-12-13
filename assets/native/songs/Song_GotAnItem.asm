; SONG-2F - Got an Item.
  emit SpcSongHeader, {
    payload_bytes = Song_GotAnItem_End - Song_GotAnItem - 2,
    pointer_origin = (Song_GotAnItem_Channel1 & $FFFF),
    channel_starts = [
      (Song_GotAnItem_Channel1 & $FFFF), (Song_GotAnItem_Channel2 & $FFFF),
      (Song_GotAnItem_Channel3 & $FFFF), (Song_GotAnItem_Channel4 & $FFFF),
      (Song_GotAnItem_Channel5 & $FFFF), (Song_GotAnItem_Channel6 & $FFFF),
      (Song_GotAnItem_Channel7 & $FFFF), (Song_GotAnItem_Channel8 & $FFFF)
    ],
    channel_end = (Song_GotAnItem_End & $FFFF)
  }

Song_GotAnItem_Channel1:
  emit SpcTempo, { tempo = $8C }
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

Song_GotAnItem_Channel2:
  emit SpcPan, { pan = $80 }
  emit SpcChannelVolume, { volume = $96 }
  emit SpcInstrument, { slot = $20 }
  emit SpcPitchModulationOn
  emit SpcADSRSustainRate, { value = $08 }
  emit SpcOctave, { octave = $06 }
  emit SpcNotes, { events = [$18, $1A, $1A, $1A, $CE, $63] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$B0, $CE] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$38, $CE, $7A] }
  emit SpcChannelEnd

Song_GotAnItem_Channel3:
  emit SpcPan, { pan = $80 }
  emit SpcChannelVolume, { volume = $96 }
  emit SpcInstrument, { slot = $20 }
  emit SpcPitchModulationOn
  emit SpcADSRSustainRate, { value = $08 }
  emit SpcOctave, { octave = $05 }
  emit SpcNotes, { events = [$81, $83, $83, $83, $CE] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$18] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$83, $CE] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$1A, $CE, $4D] }
  emit SpcChannelEnd

Song_GotAnItem_Channel4:
  emit SpcPan, { pan = $80 }
  emit SpcChannelVolume, { volume = $96 }
  emit SpcInstrument, { slot = $20 }
  emit SpcPitchModulationOn
  emit SpcADSRSustainRate, { value = $08 }
  emit SpcOctave, { octave = $05 }
  emit SpcNotes, { events = [$54, $56, $56, $56, $CE, $AE, $65, $CE, $B0, $CE] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$11] }
  emit SpcChannelEnd

Song_GotAnItem_Channel5:
  emit SpcPan, { pan = $80 }
  emit SpcChannelVolume, { volume = $96 }
  emit SpcInstrument, { slot = $20 }
  emit SpcPitchModulationOn
  emit SpcADSRSustainRate, { value = $08 }
  emit SpcOctave, { octave = $05 }
  emit SpcNotes, { events = [$18, $1A, $1A, $1A, $CE, $36] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$B0, $CE] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$65, $CE, $7A] }
  emit SpcChannelEnd

Song_GotAnItem_Channel6:
  emit SpcPan, { pan = $80 }
  emit SpcChannelVolume, { volume = $9B }
  emit SpcInstrument, { slot = $21 }
  emit SpcPitchModulationOn
  emit SpcADSRSustainRate, { value = $08 }
  emit SpcOctave, { octave = $06 }
  emit SpcNotes, { events = [$18, $1A, $1A, $1A, $CE, $63] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$B0, $CE] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$38, $CE, $7A] }
  emit SpcChannelEnd

Song_GotAnItem_Channel7:
  emit SpcPan, { pan = $80 }
  emit SpcChannelVolume, { volume = $9B }
  emit SpcInstrument, { slot = $21 }
  emit SpcPitchModulationOn
  emit SpcADSRSustainRate, { value = $08 }
  emit SpcOctave, { octave = $05 }
  emit SpcNotes, { events = [$81, $83, $83, $83, $CE] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$18] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$83, $CE] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$1A, $CE, $4D] }
  emit SpcChannelEnd

Song_GotAnItem_Channel8:
  emit SpcPan, { pan = $80 }
  emit SpcChannelVolume, { volume = $9B }
  emit SpcInstrument, { slot = $21 }
  emit SpcPitchModulationOn
  emit SpcADSRSustainRate, { value = $08 }
  emit SpcOctave, { octave = $05 }
  emit SpcNotes, { events = [$54, $56, $56, $56, $CE, $AE, $65, $CE, $B0, $CE] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$11] }
  emit SpcChannelEnd

Song_GotAnItem_End:
