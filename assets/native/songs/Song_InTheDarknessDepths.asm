; SONG-2B - In the Darkness' Depths / In the Dead of the Night.
  emit SpcSongHeader, {
    payload_bytes = Song_InTheDarknessDepths_End - Song_InTheDarknessDepths - 2,
    pointer_origin = (Song_InTheDarknessDepths_Channel1 & $FFFF),
    channel_starts = [
      (Song_InTheDarknessDepths_Channel1 & $FFFF), (Song_InTheDarknessDepths_Channel2 & $FFFF),
      (Song_InTheDarknessDepths_Channel3 & $FFFF), (Song_InTheDarknessDepths_Channel4 & $FFFF),
      (Song_InTheDarknessDepths_Channel5 & $FFFF), (Song_InTheDarknessDepths_Channel6 & $FFFF),
      (Song_InTheDarknessDepths_Channel7 & $FFFF), (Song_InTheDarknessDepths_End & $FFFF)
    ],
    channel_end = (Song_InTheDarknessDepths_End & $FFFF)
  }

Song_InTheDarknessDepths_Channel1:
  emit SpcTempo, { tempo = $4D }
  emit SpcGlobalVolume, { volume = $78 }
  emit SpcPan, { pan = $80 }
  emit SpcChannelVolume, { volume = $CD }
  emit SpcInstrument, { slot = $22 }
  emit SpcPitchModulationOn
  emit SpcADSRAttack, { value = $03 }
  emit SpcADSRSustainRate, { value = $07 }
  emit SpcNotes, { events = [$C3, $C3] }
  emit SpcLoopStart, { count = $03 }
  emit SpcOctave, { octave = $02 }
  emit SpcNotes, { events = [$87, $B4, $87, $B4] }
  emit SpcLoopEnd
  emit SpcChannelVolume, { volume = $DC }
  emit SpcNotes, { events = [$87, $B4, $B4, $B4] }
  emit SpcChannelEnd

Song_InTheDarknessDepths_Channel2:
  emit SpcPan, { pan = $80 }
  emit SpcChannelVolume, { volume = $96 }
  emit SpcInstrument, { slot = $20 }
  emit SpcPitchModulationOn
  emit SpcADSRSustainRate, { value = $08 }
  emit SpcOctave, { octave = $04 }
  emit SpcNotes, { events = [$89, $89, $89, $89] }
  emit SpcLoopStart, { count = $03 }
  emit SpcNotes, { events = [$89, $89, $89, $89, $89, $89, $89, $89] }
  emit SpcLoopEnd
  emit SpcChannelVolume, { volume = $D2 }
  emit SpcNotes, { events = [$87, $B4, $B4, $B4] }
  emit SpcChannelEnd

Song_InTheDarknessDepths_Channel3:
  emit SpcPan, { pan = $80 }
  emit SpcChannelVolume, { volume = $96 }
  emit SpcInstrument, { slot = $20 }
  emit SpcPitchModulationOn
  emit SpcADSRSustainRate, { value = $08 }
  emit SpcOctave, { octave = $03 }
  emit SpcNotes, { events = [$89, $89, $89, $89] }
  emit SpcLoopStart, { count = $03 }
  emit SpcNotes, { events = [$89, $89, $89, $89, $89, $89, $89, $89] }
  emit SpcLoopEnd
  emit SpcChannelVolume, { volume = $D2 }
  emit SpcNotes, { events = [$87, $B4, $B4, $B4] }
  emit SpcChannelEnd

Song_InTheDarknessDepths_Channel4:
  emit SpcPan, { pan = $80 }
  emit SpcChannelVolume, { volume = $6E }
  emit SpcInstrument, { slot = $21 }
  emit SpcPitchModulationOn
  emit SpcTremolo, { parameters = [$00, $14, $CB] }
  emit SpcADSRSustainRate, { value = $09 }
  emit SpcPitchSlide, { parameters = [$37, $60] }
  emit SpcNotes, { events = [$C3, $C3] }
  emit SpcLoopStart, { count = $03 }
  emit SpcNotes, { events = [$CB] }
  emit SpcOctave, { octave = $05 }
  emit SpcNotes, { events = [$44, $53] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$20, $BC, $B4, $BC] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$44, $71] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$3E, $BC, $B4] }
  emit SpcLoopEnd
  emit SpcChannelVolume, { volume = $B4 }
  emit SpcInstrument, { slot = $23 }
  emit SpcADSRAttack, { value = $06 }
  emit SpcADSRSustainRate, { value = $07 }
  emit SpcTremoloOff
  emit SpcDelayedPitchParameter, { parameters = [$FF, $FD] }
  emit SpcPitchSlideOff
  emit SpcPan, { pan = $C0 }
  emit SpcNotes, { events = [$3C, $B4, $B4, $B4] }
  emit SpcChannelEnd

Song_InTheDarknessDepths_Channel5:
  emit SpcPan, { pan = $80 }
  emit SpcChannelVolume, { volume = $6E }
  emit SpcInstrument, { slot = $21 }
  emit SpcPitchModulationOn
  emit SpcTremolo, { parameters = [$00, $14, $CB] }
  emit SpcADSRSustainRate, { value = $09 }
  emit SpcPitchSlide, { parameters = [$37, $60] }
  emit SpcNotes, { events = [$C3, $C3] }
  emit SpcLoopStart, { count = $03 }
  emit SpcNotes, { events = [$CB] }
  emit SpcOctave, { octave = $04 }
  emit SpcNotes, { events = [$AD] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$08, $89, $BC, $B4, $BC] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$AD] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$26, $A7, $BC, $B4] }
  emit SpcLoopEnd
  emit SpcChannelVolume, { volume = $B4 }
  emit SpcInstrument, { slot = $23 }
  emit SpcADSRAttack, { value = $06 }
  emit SpcADSRSustainRate, { value = $07 }
  emit SpcTremoloOff
  emit SpcDelayedPitchParameter, { parameters = [$FF, $FD] }
  emit SpcPitchSlideOff
  emit SpcPan, { pan = $A0 }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$2D, $B4, $B4, $B4] }
  emit SpcChannelEnd

Song_InTheDarknessDepths_Channel6:
  emit SpcPan, { pan = $80 }
  emit SpcChannelVolume, { volume = $6E }
  emit SpcInstrument, { slot = $21 }
  emit SpcPitchModulationOn
  emit SpcTremolo, { parameters = [$00, $14, $CB] }
  emit SpcADSRSustainRate, { value = $09 }
  emit SpcPitchSlide, { parameters = [$37, $60] }
  emit SpcNotes, { events = [$C3, $C3] }
  emit SpcLoopStart, { count = $03 }
  emit SpcNotes, { events = [$CB] }
  emit SpcOctave, { octave = $04 }
  emit SpcNotes, { events = [$8F, $AD] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$6B, $BC, $B4, $BC] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$8F] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$08, $89, $BC, $B4] }
  emit SpcLoopEnd
  emit SpcChannelVolume, { volume = $B4 }
  emit SpcInstrument, { slot = $23 }
  emit SpcADSRAttack, { value = $06 }
  emit SpcADSRSustainRate, { value = $07 }
  emit SpcTremoloOff
  emit SpcDelayedPitchParameter, { parameters = [$FF, $FD] }
  emit SpcPitchSlideOff
  emit SpcPan, { pan = $60 }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$00, $B4, $B4, $B4] }
  emit SpcChannelEnd

Song_InTheDarknessDepths_Channel7:
  emit SpcPan, { pan = $80 }
  emit SpcChannelVolume, { volume = $6E }
  emit SpcInstrument, { slot = $21 }
  emit SpcPitchModulationOn
  emit SpcNotes, { events = [$C3, $C3] }
  emit SpcLoopStart, { count = $03 }
  emit SpcNotes, { events = [$C3, $C3, $C3, $C3] }
  emit SpcLoopEnd
  emit SpcChannelVolume, { volume = $B4 }
  emit SpcInstrument, { slot = $23 }
  emit SpcADSRAttack, { value = $06 }
  emit SpcADSRSustainRate, { value = $07 }
  emit SpcDelayedPitchParameter, { parameters = [$FF, $FD] }
  emit SpcPan, { pan = $40 }
  emit SpcOctave, { octave = $05 }
  emit SpcNotes, { events = [$78, $B4, $B4, $B4] }
  emit SpcChannelEnd

Song_InTheDarknessDepths_End:
