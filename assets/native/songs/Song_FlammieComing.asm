; SONG-28 - Flammie Coming.
  emit SpcSongHeader, {
    payload_bytes = Song_FlammieComing_End - Song_FlammieComing - 2,
    pointer_origin = (Song_FlammieComing_Channel1 & $FFFF),
    channel_starts = [
      (Song_FlammieComing_Channel1 & $FFFF), (Song_FlammieComing_Channel2 & $FFFF),
      (Song_FlammieComing_Channel3 & $FFFF), (Song_FlammieComing_Channel4 & $FFFF),
      (Song_FlammieComing_Channel5 & $FFFF), (Song_FlammieComing_Channel6 & $FFFF),
      (Song_FlammieComing_Channel7 & $FFFF), (Song_FlammieComing_Channel8 & $FFFF)
    ],
    channel_end = (Song_FlammieComing_End & $FFFF)
  }

Song_FlammieComing_Channel1:
  emit SpcTempo, { tempo = $BE }
  emit SpcGlobalVolume, { volume = $96 }
  emit SpcChannelVolume, { volume = $50 }
  emit SpcPan, { pan = $80 }
  emit SpcInstrument, { slot = $20 }
  emit SpcPitchModulationOn
  emit SpcADSRAttack, { value = $01 }
  emit SpcADSRSustainRate, { value = $00 }
  emit SpcOctave, { octave = $06 }
  emit SpcNotes, { events = [$1E, $B4, $BC] }
  emit SpcTempo, { tempo = $91 }
  emit SpcPan, { pan = $20 }
  emit SpcInstrument, { slot = $20 }
  emit SpcADSRAttack, { value = $09 }
  emit SpcChannelVolume, { volume = $32 }
  emit SpcOctave, { octave = $04 }
  emit SpcNotes, { events = [$1E, $B4] }
  emit SpcChannelEnd

Song_FlammieComing_Channel2:
  emit SpcChannelVolume, { volume = $50 }
  emit SpcPan, { pan = $80 }
  emit SpcInstrument, { slot = $20 }
  emit SpcNoteGateParameter, { value = $FE }
  emit SpcADSRAttack, { value = $01 }
  emit SpcADSRSustainRate, { value = $00 }
  emit SpcEchoOn
  emit SpcPitchModulationOn
  emit SpcOctave, { octave = $06 }
  emit SpcNotes, { events = [$1E, $B4, $BC] }
  emit SpcPan, { pan = $E3 }
  emit SpcInstrument, { slot = $20 }
  emit SpcADSRAttack, { value = $09 }
  emit SpcChannelVolume, { volume = $32 }
  emit SpcNoteGateParameter, { value = $FE }
  emit SpcOctave, { octave = $04 }
  emit SpcNotes, { events = [$1E, $B4] }
  emit SpcChannelEnd

Song_FlammieComing_Channel3:
  emit SpcChannelVolume, { volume = $32 }
  emit SpcPan, { pan = $80 }
  emit SpcInstrument, { slot = $20 }
  emit SpcPitchModulationOn
  emit SpcADSRAttack, { value = $02 }
  emit SpcADSRSustainRate, { value = $00 }
  emit SpcEchoOn
  emit SpcOctave, { octave = $07 }
  emit SpcNotes, { events = [$87, $B4, $BC] }
  emit SpcChannelVolume, { volume = $C8 }
  emit SpcPan, { pan = $00 }
  emit SpcOctave, { octave = $03 }
  emit SpcPanRamp, { parameters = [$C8, $F3] }
  emit SpcNoteGateParameter, { value = $FE }
  emit SpcInstrument, { slot = $22 }
  emit SpcADSRAttack, { value = $0D }
  emit SpcADSRSustainRate, { value = $0B }
  emit SpcNotes, { events = [$87, $B4] }
  emit SpcChannelEnd

Song_FlammieComing_Channel4:
  emit SpcChannelVolume, { volume = $C8 }
  emit SpcPan, { pan = $80 }
  emit SpcInstrument, { slot = $20 }
  emit SpcPitchModulationOn
  emit SpcADSRAttack, { value = $03 }
  emit SpcADSRSustainRate, { value = $00 }
  emit SpcEchoOn
  emit SpcNoteGateParameter, { value = $FE }
  emit SpcDelayedPitchParameter, { parameters = [$FF, $F5] }
  emit SpcOctave, { octave = $06 }
  emit SpcNotes, { events = [$C3, $1E, $BC] }
  emit SpcChannelVolume, { volume = $C8 }
  emit SpcPan, { pan = $00 }
  emit SpcOctave, { octave = $03 }
  emit SpcPanRamp, { parameters = [$C8, $F3] }
  emit SpcInstrument, { slot = $22 }
  emit SpcADSRAttack, { value = $0D }
  emit SpcADSRSustainRate, { value = $0B }
  emit SpcNotes, { events = [$87, $B4] }
  emit SpcChannelEnd

Song_FlammieComing_Channel5:
  emit SpcChannelVolume, { volume = $C8 }
  emit SpcPan, { pan = $80 }
  emit SpcInstrument, { slot = $20 }
  emit SpcPitchModulationOn
  emit SpcADSRAttack, { value = $03 }
  emit SpcADSRSustainRate, { value = $00 }
  emit SpcEchoOn
  emit SpcDelayedPitchParameter, { parameters = [$FF, $F5] }
  emit SpcOctave, { octave = $06 }
  emit SpcNotes, { events = [$C3, $1E, $BC] }
  emit SpcChannelVolume, { volume = $C8 }
  emit SpcPan, { pan = $00 }
  emit SpcOctave, { octave = $03 }
  emit SpcPanRamp, { parameters = [$C8, $F3] }
  emit SpcNoteGateParameter, { value = $FE }
  emit SpcDelayedPitchParameter, { parameters = [$FF, $08] }
  emit SpcInstrument, { slot = $20 }
  emit SpcADSRAttack, { value = $08 }
  emit SpcADSRSustainRate, { value = $0B }
  emit SpcNotes, { events = [$87, $B4] }
  emit SpcChannelEnd

Song_FlammieComing_Channel6:
  emit SpcChannelVolume, { volume = $FA }
  emit SpcPan, { pan = $80 }
  emit SpcInstrument, { slot = $20 }
  emit SpcPitchModulationOn
  emit SpcADSRAttack, { value = $03 }
  emit SpcADSRSustainRate, { value = $00 }
  emit SpcEchoOn
  emit SpcOctave, { octave = $04 }
  emit SpcNotes, { events = [$C3, $C5, $A7, $BC] }
  emit SpcChannelVolume, { volume = $C8 }
  emit SpcPan, { pan = $00 }
  emit SpcOctave, { octave = $03 }
  emit SpcPanRamp, { parameters = [$C8, $F3] }
  emit SpcDelayedPitchParameter, { parameters = [$FF, $08] }
  emit SpcInstrument, { slot = $20 }
  emit SpcADSRAttack, { value = $08 }
  emit SpcADSRSustainRate, { value = $0B }
  emit SpcNotes, { events = [$87, $B4] }
  emit SpcChannelEnd

Song_FlammieComing_Channel7:
  emit SpcChannelVolume, { volume = $FA }
  emit SpcPan, { pan = $80 }
  emit SpcInstrument, { slot = $20 }
  emit SpcPitchModulationOn
  emit SpcADSRAttack, { value = $03 }
  emit SpcADSRSustainRate, { value = $00 }
  emit SpcEchoOn
  emit SpcNoteGateParameter, { value = $FE }
  emit SpcOctave, { octave = $04 }
  emit SpcNotes, { events = [$C3, $C5, $A7, $BC] }
  emit SpcChannelVolume, { volume = $FF }
  emit SpcPan, { pan = $00 }
  emit SpcOctave, { octave = $04 }
  emit SpcPanRamp, { parameters = [$C8, $F3] }
  emit SpcNoteGateParameter, { value = $FE }
  emit SpcInstrument, { slot = $20 }
  emit SpcADSRAttack, { value = $05 }
  emit SpcADSRSustainRate, { value = $0D }
  emit SpcNotes, { events = [$00, $B4] }
  emit SpcChannelEnd

Song_FlammieComing_Channel8:
  emit SpcChannelVolume, { volume = $FF }
  emit SpcPan, { pan = $80 }
  emit SpcInstrument, { slot = $22 }
  emit SpcPitchModulationOn
  emit SpcADSRAttack, { value = $07 }
  emit SpcADSRSustainRate, { value = $0B }
  emit SpcEchoOn
  emit SpcOctave, { octave = $03 }
  emit SpcNotes, { events = [$C3, $C5, $C8, $CB, $44, $BC] }
  emit SpcChannelVolume, { volume = $FF }
  emit SpcPan, { pan = $00 }
  emit SpcOctave, { octave = $04 }
  emit SpcPanRamp, { parameters = [$C8, $F3] }
  emit SpcInstrument, { slot = $20 }
  emit SpcADSRAttack, { value = $05 }
  emit SpcADSRSustainRate, { value = $0D }
  emit SpcNotes, { events = [$00, $B4] }
  emit SpcChannelEnd

Song_FlammieComing_End:
