; SONG-38 - A Conclusion.
  emit SpcSongHeader, {
    payload_bytes = Song_AConclusion_End - Song_AConclusion - 2,
    pointer_origin = (Song_AConclusion_Channel1 & $FFFF),
    channel_starts = [
      (Song_AConclusion_Channel1 & $FFFF), (Song_AConclusion_Channel2 & $FFFF),
      (Song_AConclusion_Channel3 & $FFFF), (Song_AConclusion_Channel4 & $FFFF),
      (Song_AConclusion_Channel5 & $FFFF), (Song_AConclusion_Channel6 & $FFFF),
      (Song_AConclusion_End & $FFFF), (Song_AConclusion_End & $FFFF)
    ],
    channel_end = (Song_AConclusion_End & $FFFF)
  }

Song_AConclusion_Channel1:
  emit SpcTempo, { tempo = $3C }
  emit SpcGlobalVolume, { volume = $CD }

Song_AConclusion_Phrase01:
  emit SpcPan, { pan = $80 }
  emit SpcChannelVolume, { volume = $82 }
  emit SpcInstrument, { slot = $20 }
  emit SpcADSRSustainRate, { value = $09 }
  emit SpcPitchModulationOn
  emit SpcVibrato, { parameters = [$0E, $10, $C4] }
  emit SpcOctave, { octave = $03 }
  emit SpcNotes, { events = [$87, $87, $87, $87, $4B, $1E, $87, $87] }
  emit SpcJump, { target = (Song_AConclusion_Phrase01 & $FFFF) }

Song_AConclusion_Channel2:
  emit SpcPan, { pan = $80 }
  emit SpcChannelVolume, { volume = $82 }
  emit SpcInstrument, { slot = $20 }
  emit SpcADSRSustainRate, { value = $09 }
  emit SpcPitchModulationOn
  emit SpcVibrato, { parameters = [$0E, $10, $C4] }
  emit SpcNotes, { events = [$CB] }
  emit SpcOctave, { octave = $04 }
  emit SpcNotes, { events = [$3D, $BC, $CB, $3D, $BC, $CB, $3D, $BC, $CB, $3D, $BC, $CB] }
  emit SpcNotes, { events = [$01, $BC, $CB] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$88, $BC, $CB] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$3D, $BC, $CB, $3D, $BC] }
  emit SpcJump, { target = (Song_AConclusion_Channel2 & $FFFF) }

Song_AConclusion_Channel3:
  emit SpcPan, { pan = $80 }
  emit SpcChannelVolume, { volume = $82 }
  emit SpcInstrument, { slot = $20 }
  emit SpcADSRSustainRate, { value = $09 }
  emit SpcPitchModulationOn
  emit SpcVibrato, { parameters = [$0E, $10, $C4] }
  emit SpcNotes, { events = [$C8] }
  emit SpcOctave, { octave = $04 }
  emit SpcNotes, { events = [$8C] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$02, $C8] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$8C] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$20, $C8] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$8C] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$02, $C8] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$8C] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$20, $C8] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$8C] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$02, $C8, $05, $22] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$53, $C8, $8C, $89, $C8, $8C, $89] }
  emit SpcJump, { target = (Song_AConclusion_Channel3 & $FFFF) }

Song_AConclusion_Channel4:
  emit SpcPan, { pan = $80 }
  emit SpcChannelVolume, { volume = $82 }
  emit SpcInstrument, { slot = $20 }
  emit SpcADSRSustainRate, { value = $09 }
  emit SpcPitchModulationOn
  emit SpcVibrato, { parameters = [$0E, $10, $C4] }
  emit SpcNotes, { events = [$C8] }
  emit SpcOctave, { octave = $04 }
  emit SpcNotes, { events = [$AA] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$20, $C8] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$AA] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$3E, $C8] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$AA] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$20, $C8] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$AA] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$3E, $C8, $23, $4D, $C8, $50, $6B, $C8, $05, $20, $C8, $41] }
  emit SpcNotes, { events = [$20] }
  emit SpcJump, { target = (Song_AConclusion_Channel4 & $FFFF) }

Song_AConclusion_Channel5:
  emit SpcPan, { pan = $80 }
  emit SpcChannelVolume, { volume = $82 }
  emit SpcInstrument, { slot = $20 }
  emit SpcADSRSustainRate, { value = $09 }
  emit SpcPitchModulationOn
  emit SpcVibrato, { parameters = [$0E, $10, $C4] }
  emit SpcNotes, { events = [$C8] }
  emit SpcOctave, { octave = $05 }
  emit SpcNotes, { events = [$41, $6B, $C8, $41, $89, $C8, $41, $6B, $C8, $41, $89, $C8] }
  emit SpcNotes, { events = [$41, $6B, $C8, $6E, $89, $C8, $41, $5C, $C8, $6E, $5C] }
  emit SpcJump, { target = (Song_AConclusion_Channel5 & $FFFF) }

Song_AConclusion_Channel6:
  emit SpcPan, { pan = $80 }
  emit SpcChannelVolume, { volume = $82 }
  emit SpcInstrument, { slot = $20 }
  emit SpcADSRSustainRate, { value = $09 }
  emit SpcPitchModulationOn
  emit SpcVibrato, { parameters = [$0E, $10, $C4] }
  emit SpcNotes, { events = [$C3, $C3, $C3, $C3, $C8] }
  emit SpcOctave, { octave = $05 }
  emit SpcNotes, { events = [$8C] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$02, $C8, $05, $20, $C8] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$8C, $A7, $C8] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$05] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$A7] }
  emit SpcJump, { target = (Song_AConclusion_Channel6 & $FFFF) }

Song_AConclusion_End:
