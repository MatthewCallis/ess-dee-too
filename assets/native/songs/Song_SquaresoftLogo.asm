; SONG-2D - Squaresoft Logo / Whale Call.
  emit SpcSongHeader, {
    payload_bytes = Song_SquaresoftLogo_End - Song_SquaresoftLogo - 2,
    pointer_origin = (Song_SquaresoftLogo_Channel1 & $FFFF),
    channel_starts = [
      (Song_SquaresoftLogo_Channel1 & $FFFF), (Song_SquaresoftLogo_Channel2 & $FFFF),
      (Song_SquaresoftLogo_Channel3 & $FFFF), (Song_SquaresoftLogo_Channel4 & $FFFF),
      (Song_SquaresoftLogo_End & $FFFF), (Song_SquaresoftLogo_End & $FFFF),
      (Song_SquaresoftLogo_End & $FFFF), (Song_SquaresoftLogo_End & $FFFF)
    ],
    channel_end = (Song_SquaresoftLogo_End & $FFFF)
  }

Song_SquaresoftLogo_Channel1:
  emit SpcTempo, { tempo = $2D }
  emit SpcGlobalVolume, { volume = $F0 }
  emit SpcPan, { pan = $80 }
  emit SpcChannelVolume, { volume = $C8 }
  emit SpcInstrument, { slot = $20 }
  emit SpcPitchModulationOn
  emit SpcADSRAttack, { value = $0E }
  emit SpcADSRSustainRate, { value = $08 }
  emit SpcOctave, { octave = $01 }
  emit SpcTranspose, { semitones = $05 }
  emit SpcNotes, { events = [$6D, $BB, $B8, $B4] }
  emit SpcChannelEnd

Song_SquaresoftLogo_Channel2:
  emit SpcPan, { pan = $80 }
  emit SpcChannelVolume, { volume = $C8 }
  emit SpcInstrument, { slot = $20 }
  emit SpcPitchModulationOn
  emit SpcNoteGateParameter, { value = $FD }
  emit SpcADSRAttack, { value = $0E }
  emit SpcADSRSustainRate, { value = $08 }
  emit SpcOctave, { octave = $01 }
  emit SpcTranspose, { semitones = $05 }
  emit SpcNotes, { events = [$C7, $52, $7C, $B4] }
  emit SpcChannelEnd

Song_SquaresoftLogo_Channel3:
  emit SpcPan, { pan = $80 }
  emit SpcChannelVolume, { volume = $F0 }
  emit SpcInstrument, { slot = $20 }
  emit SpcPitchModulationOn
  emit SpcADSRAttack, { value = $0E }
  emit SpcADSRSustainRate, { value = $08 }
  emit SpcOctave, { octave = $01 }
  emit SpcTranspose, { semitones = $05 }
  emit SpcNotes, { events = [$13, $BC, $B6] }
  emit SpcChannelEnd

Song_SquaresoftLogo_Channel4:
  emit SpcPan, { pan = $80 }
  emit SpcChannelVolume, { volume = $F0 }
  emit SpcInstrument, { slot = $20 }
  emit SpcPitchModulationOn
  emit SpcNoteGateParameter, { value = $FD }
  emit SpcADSRAttack, { value = $0E }
  emit SpcADSRSustainRate, { value = $08 }
  emit SpcOctave, { octave = $01 }
  emit SpcTranspose, { semitones = $05 }
  emit SpcNotes, { events = [$C7, $CB, $20, $B4] }
  emit SpcChannelEnd

Song_SquaresoftLogo_End:
