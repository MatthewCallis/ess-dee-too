; SONG-33 - The Curse.
  emit SpcSongHeader, {
    payload_bytes = Song_TheCurse_End - Song_TheCurse - 2,
    pointer_origin = (Song_TheCurse_Channel1 & $FFFF),
    channel_starts = [
      (Song_TheCurse_Channel1 & $FFFF), (Song_TheCurse_Channel2 & $FFFF),
      (Song_TheCurse_Channel3 & $FFFF), (Song_TheCurse_Channel4 & $FFFF),
      (Song_TheCurse_Channel5 & $FFFF), (Song_TheCurse_Channel6 & $FFFF),
      (Song_TheCurse_Channel7 & $FFFF), (Song_TheCurse_Channel8 & $FFFF)
    ],
    channel_end = (Song_TheCurse_End & $FFFF)
  }

Song_TheCurse_Channel1:
  emit SpcTempo, { tempo = $2D }
  emit SpcGlobalVolume, { volume = $D2 }
  emit SpcPan, { pan = $80 }
  emit SpcChannelVolume, { volume = $E6 }
  emit SpcInstrument, { slot = $20 }
  emit SpcPitchModulationOn

Song_TheCurse_Phrase01:
  emit SpcOctave, { octave = $02 }
  emit SpcNotes, { events = [$6B, $6B, $6B, $6B, $6B, $6B, $6B, $6B, $6B, $6B, $6B, $6B] }
  emit SpcNotes, { events = [$6B, $6B, $6B, $6B, $6B, $6B, $6B, $6B, $CA, $C3, $C3] }
  emit SpcJump, { target = (Song_TheCurse_Phrase01 & $FFFF) }

Song_TheCurse_Channel2:
  emit SpcPan, { pan = $50 }
  emit SpcChannelVolume, { volume = $B9 }
  emit SpcInstrument, { slot = $23 }
  emit SpcPitchModulationOn
  emit SpcADSRAttack, { value = $0F }
  emit SpcADSRDecay, { value = $07 }
  emit SpcADSRSustainLevel, { value = $07 }
  emit SpcADSRSustainRate, { value = $0C }
  emit SpcNotes, { events = [$CF, $CF] }

Song_TheCurse_Phrase02:
  emit SpcOctave, { octave = $03 }
  emit SpcNotes, { events = [$C5, $C5, $C5, $3E, $C5, $C5, $C5, $C5, $C5, $C5, $C5, $3E] }
  emit SpcNotes, { events = [$C5, $C5, $C5, $C5, $C5, $C5, $C5, $3E, $CA, $C3, $C3] }
  emit SpcJump, { target = (Song_TheCurse_Phrase02 & $FFFF) }

Song_TheCurse_Channel3:
  emit SpcPan, { pan = $80 }
  emit SpcChannelVolume, { volume = $E6 }
  emit SpcInstrument, { slot = $21 }
  emit SpcPitchModulationOn
  emit SpcADSRSustainRate, { value = $06 }

Song_TheCurse_Phrase03:
  emit SpcOctave, { octave = $02 }
  emit SpcNotes, { events = [$C5, $C5, $C5, $C5, $C5, $C5, $C5, $C5, $C5, $C5, $C5, $C5] }
  emit SpcNotes, { events = [$C5, $C5, $C5, $C5, $C5, $C5, $C5, $C5, $CA, $69, $B4] }
  emit SpcJump, { target = (Song_TheCurse_Phrase03 & $FFFF) }

Song_TheCurse_Channel4:
  emit SpcPan, { pan = $80 }
  emit SpcChannelVolume, { volume = $78 }
  emit SpcInstrument, { slot = $21 }
  emit SpcPitchModulationOn
  emit SpcADSRSustainRate, { value = $07 }

Song_TheCurse_Phrase04:
  emit SpcOctave, { octave = $02 }
  emit SpcNotes, { events = [$C5, $C5, $C5, $C5, $C5, $C5, $C5, $C5, $C5, $C5, $C5, $C5] }
  emit SpcNotes, { events = [$C5, $C5, $C5, $C5, $C5, $C5, $C5, $C5, $CA, $96, $B4] }
  emit SpcJump, { target = (Song_TheCurse_Phrase04 & $FFFF) }

Song_TheCurse_Channel5:
  emit SpcPan, { pan = $B0 }
  emit SpcChannelVolume, { volume = $FF }
  emit SpcInstrument, { slot = $22 }
  emit SpcPitchModulationOn
  emit SpcOctave, { octave = $01 }
  emit SpcNotes, { events = [$CF] }

Song_TheCurse_Phrase05:
  emit SpcNotes, { events = [$C5, $C5, $C5, $C5, $6B, $B6, $B6, $B6, $C5, $C5, $C5, $C5] }
  emit SpcNotes, { events = [$6B, $B6, $B6, $B6, $C5, $C5, $C5, $C5, $CA, $C3, $C3] }
  emit SpcJump, { target = (Song_TheCurse_Phrase05 & $FFFF) }

Song_TheCurse_Channel6:
  emit SpcPan, { pan = $20 }
  emit SpcChannelVolume, { volume = $6E }
  emit SpcInstrument, { slot = $24 }
  emit SpcPitchModulationOn
  emit SpcADSRAttack, { value = $03 }
  emit SpcADSRSustainRate, { value = $08 }
  emit SpcVibrato, { parameters = [$01, $10, $C7] }

Song_TheCurse_Phrase06:
  emit SpcOctave, { octave = $03 }
  emit SpcNotes, { events = [$6B, $B6, $6B, $B6, $6B, $B6, $6B, $B6, $6B, $B6, $6B, $B6] }
  emit SpcNotes, { events = [$6B, $B6, $6B, $B6, $6B, $B6, $6B, $B6, $CA, $C3, $C3] }
  emit SpcJump, { target = (Song_TheCurse_Phrase06 & $FFFF) }

Song_TheCurse_Channel7:
  emit SpcPan, { pan = $E3 }
  emit SpcChannelVolume, { volume = $6E }
  emit SpcInstrument, { slot = $24 }
  emit SpcPitchModulationOn
  emit SpcNoteGateParameter, { value = $F6 }
  emit SpcADSRAttack, { value = $03 }
  emit SpcADSRSustainRate, { value = $08 }
  emit SpcVibrato, { parameters = [$01, $10, $C7] }

Song_TheCurse_Phrase07:
  emit SpcOctave, { octave = $03 }
  emit SpcNotes, { events = [$6B, $B6, $6B, $B6, $6B, $B6, $6B, $B6, $6B, $B6, $6B, $B6] }
  emit SpcNotes, { events = [$6B, $B6, $6B, $B6, $6B, $B6, $6B, $B6, $CA, $C3, $C3] }
  emit SpcJump, { target = (Song_TheCurse_Phrase07 & $FFFF) }

Song_TheCurse_Channel8:
  emit SpcPan, { pan = $80 }
  emit SpcChannelVolume, { volume = $00 }
  emit SpcInstrument, { slot = $20 }
  emit SpcPitchModulationOn

Song_TheCurse_Phrase08:
  emit SpcOctave, { octave = $04 }
  emit SpcNotes, { events = [$6B, $6B, $6B, $6B, $6B, $6B, $6B, $6B, $6B, $6B, $6B, $6B] }
  emit SpcNotes, { events = [$6B, $6B, $6B, $6B, $6B, $6B, $6B, $6B, $CA, $C3, $C3] }
  emit SpcJump, { target = (Song_TheCurse_Phrase08 & $FFFF) }

Song_TheCurse_End:
