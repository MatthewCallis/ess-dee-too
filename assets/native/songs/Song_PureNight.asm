; SONG-27 - Pure Night / Still of the Night.
  emit SpcSongHeader, {
    payload_bytes = Song_PureNight_End - Song_PureNight - 2,
    pointer_origin = (Song_PureNight_Channel1 & $FFFF),
    channel_starts = [
      (Song_PureNight_Channel1 & $FFFF), (Song_PureNight_Channel2 & $FFFF),
      (Song_PureNight_Channel3 & $FFFF), (Song_PureNight_Channel4 & $FFFF),
      (Song_PureNight_Channel5 & $FFFF), (Song_PureNight_Channel6 & $FFFF),
      (Song_PureNight_Channel7 & $FFFF), (Song_PureNight_Channel8 & $FFFF)
    ],
    channel_end = (Song_PureNight_End & $FFFF)
  }

Song_PureNight_Channel1:
  emit SpcTempo, { tempo = $4B }
  emit SpcNotes, { events = [$D1] }
  emit SpcGlobalVolume, { volume = $C3 }
  emit SpcPan, { pan = $80 }
  emit SpcChannelVolume, { volume = $3C }
  emit SpcInstrument, { slot = $20 }
  emit SpcPitchModulationOn
  emit SpcADSRAttack, { value = $08 }
  emit SpcADSRSustainRate, { value = $0C }
  emit SpcVibrato, { parameters = [$0D, $10, $C4] }
  emit SpcPitchSlide, { parameters = [$C0, $5C] }
  emit SpcNotes, { events = [$C3, $C3, $C3, $C3] }

Song_PureNight_Phrase01:
  emit SpcLoopStart, { count = $01 }
  emit SpcOctave, { octave = $06 }
  emit SpcNotes, { events = [$44, $71, $62, $8F, $AA, $71, $62, $23, $44, $62, $04, $26] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$AA, $88, $B4] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$44, $71, $62, $8F, $AA, $71, $62, $23, $44, $62, $04, $26] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$AA, $88, $B4, $8F, $9E, $9E] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$26, $26, $53, $53, $8F, $87] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$8F, $9E, $9E] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$26, $26, $53, $53, $8F, $88, $71, $44, $04] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$A7, $BC, $B4, $8B, $6B, $BC, $B4] }
  emit SpcLoopEnd
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$6E, $53, $9E, $6E, $05, $23, $32, $50, $05, $6E, $53, $9E] }
  emit SpcNotes, { events = [$6E, $05, $20, $2F, $1E, $B9] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$9B, $8B, $9E, $69, $B4] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$6E, $53, $9E, $6E, $05, $23, $32, $50, $05, $6E, $53, $9E] }
  emit SpcNotes, { events = [$6E, $05, $20, $2F, $1E, $B9, $32, $4F] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$9E] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$69, $B6, $3E] }
  emit SpcJump, { target = (Song_PureNight_Phrase01 & $FFFF) }

Song_PureNight_Channel2:
  emit SpcPan, { pan = $B0 }
  emit SpcChannelVolume, { volume = $50 }
  emit SpcInstrument, { slot = $21 }
  emit SpcPitchModulationOn
  emit SpcADSRAttack, { value = $06 }
  emit SpcADSRSustainRate, { value = $0E }
  emit SpcOctave, { octave = $05 }
  emit SpcNotes, { events = [$3E, $3E, $3E, $6B, $3E, $3E, $3E, $6B] }

Song_PureNight_Phrase02:
  emit SpcLoopStart, { count = $01 }
  emit SpcOctave, { octave = $05 }
  emit SpcNotes, { events = [$3E, $3E, $5C, $3E, $3E, $3E, $3E, $6B, $3E, $3E, $5C, $3E] }
  emit SpcNotes, { events = [$3E, $3E, $3E, $6B, $4D, $4D, $89, $4D, $4D, $4D, $89, $4D] }
  emit SpcNotes, { events = [$3E, $3E, $5C, $3E, $3E, $3E, $3E, $3E] }
  emit SpcLoopEnd
  emit SpcNotes, { events = [$2F, $2F, $2F, $20, $2F, $2F, $2F, $2F, $20, $20, $20, $4D] }
  emit SpcNotes, { events = [$20, $20, $20, $20, $2F, $2F, $2F, $20, $2F, $2F, $2F, $2F] }
  emit SpcNotes, { events = [$4D, $4D, $4D, $4D, $6B, $6B, $6B, $6B] }
  emit SpcJump, { target = (Song_PureNight_Phrase02 & $FFFF) }

Song_PureNight_Channel3:
  emit SpcPan, { pan = $50 }
  emit SpcChannelVolume, { volume = $50 }
  emit SpcInstrument, { slot = $21 }
  emit SpcPitchModulationOn
  emit SpcADSRAttack, { value = $06 }
  emit SpcADSRSustainRate, { value = $0E }
  emit SpcOctave, { octave = $05 }
  emit SpcNotes, { events = [$02, $20] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$A7] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$3E, $02, $20] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$A7] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$3E] }

Song_PureNight_Phrase03:
  emit SpcLoopStart, { count = $01 }
  emit SpcOctave, { octave = $05 }
  emit SpcNotes, { events = [$02, $20, $3E, $20, $02, $20] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$A7] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$3E, $02, $20, $3E, $20, $02, $20] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$A7] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$3E, $20, $02, $4D, $2F, $20, $02, $4D, $20, $02, $20, $3E] }
  emit SpcNotes, { events = [$20, $02, $20] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$A7] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$20] }
  emit SpcLoopEnd
  emit SpcNotes, { events = [$02, $20] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$98, $98] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$02, $20] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$98] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$02] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$98] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$02] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$89] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$20, $02] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$98, $89, $98] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$02, $20] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$98, $98] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$02, $20] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$98] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$02, $02, $20, $2F, $20, $3E, $3E, $3E, $20] }
  emit SpcJump, { target = (Song_PureNight_Phrase03 & $FFFF) }

Song_PureNight_Channel4:
  emit SpcPan, { pan = $B0 }
  emit SpcChannelVolume, { volume = $50 }
  emit SpcInstrument, { slot = $21 }
  emit SpcPitchModulationOn
  emit SpcADSRAttack, { value = $06 }
  emit SpcADSRSustainRate, { value = $0E }
  emit SpcOctave, { octave = $05 }
  emit SpcNotes, { events = [$89, $89, $89, $89, $89, $89, $89, $89] }

Song_PureNight_Phrase04:
  emit SpcLoopStart, { count = $01 }
  emit SpcOctave, { octave = $05 }
  emit SpcNotes, { events = [$89, $89, $89, $89, $89, $89, $89, $89, $89, $89, $89, $89] }
  emit SpcNotes, { events = [$89, $89, $89, $89, $98, $98, $98, $98, $98, $98, $98, $98] }
  emit SpcNotes, { events = [$89, $89, $89, $89, $89, $89, $89, $89] }
  emit SpcLoopEnd
  emit SpcNotes, { events = [$7A, $7A, $7A, $7A, $7A, $7A, $7A, $7A, $6B, $6B, $6B, $6B] }
  emit SpcNotes, { events = [$6B, $6B, $6B, $6B, $7A, $7A, $7A, $7A, $7A, $7A, $7A, $7A] }
  emit SpcNotes, { events = [$98, $98, $98, $98] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$02, $20, $02] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$A7] }
  emit SpcJump, { target = (Song_PureNight_Phrase04 & $FFFF) }

Song_PureNight_Channel5:
  emit SpcNotes, { events = [$D1] }
  emit SpcPan, { pan = $80 }
  emit SpcChannelVolume, { volume = $32 }
  emit SpcInstrument, { slot = $20 }
  emit SpcPitchModulationOn
  emit SpcADSRAttack, { value = $08 }
  emit SpcADSRSustainRate, { value = $0C }
  emit SpcVibrato, { parameters = [$0D, $10, $C4] }
  emit SpcNoteGateParameter, { value = $01 }
  emit SpcPitchSlide, { parameters = [$C0, $5C] }
  emit SpcNotes, { events = [$C3, $C3, $C3, $C3] }

Song_PureNight_Phrase05:
  emit SpcLoopStart, { count = $01 }
  emit SpcOctave, { octave = $06 }
  emit SpcNotes, { events = [$44, $71, $62, $8F, $AA, $71, $62, $23, $44, $62, $04, $26] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$AA, $88, $B4] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$44, $71, $62, $8F, $AA, $71, $62, $23, $44, $62, $04, $26] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$AA, $88, $B4, $8F, $9E, $9E] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$26, $26, $53, $53, $8F, $87] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$8F, $9E, $9E] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$26, $26, $53, $53, $8F, $88, $71, $44, $04] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$A7, $BC, $B4, $8B, $6B, $BC, $B4] }
  emit SpcLoopEnd
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$6E, $53, $9E, $6E, $05, $23, $32, $50, $05, $6E, $53, $9E] }
  emit SpcNotes, { events = [$6E, $05, $20, $2F, $1E, $B9] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$9B, $8B, $9E, $69, $B4] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$6E, $53, $9E, $6E, $05, $23, $32, $50, $05, $6E, $53, $9E] }
  emit SpcNotes, { events = [$6E, $05, $20, $2F, $1E, $B9, $32, $4F] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$9E] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$69, $B6, $3E] }
  emit SpcJump, { target = (Song_PureNight_Phrase05 & $FFFF) }

Song_PureNight_Channel6:
  emit SpcPan, { pan = $50 }
  emit SpcChannelVolume, { volume = $50 }
  emit SpcInstrument, { slot = $21 }
  emit SpcPitchModulationOn
  emit SpcADSRAttack, { value = $06 }
  emit SpcADSRSustainRate, { value = $0E }
  emit SpcNoteGateParameter, { value = $01 }
  emit SpcOctave, { octave = $05 }
  emit SpcNotes, { events = [$3E, $3E, $3E, $6B, $3E, $3E, $3E, $6B] }

Song_PureNight_Phrase06:
  emit SpcLoopStart, { count = $01 }
  emit SpcOctave, { octave = $05 }
  emit SpcNotes, { events = [$3E, $3E, $5C, $3E, $3E, $3E, $3E, $6B, $3E, $3E, $5C, $3E] }
  emit SpcNotes, { events = [$3E, $3E, $3E, $6B, $4D, $4D, $89, $4D, $4D, $4D, $89, $4D] }
  emit SpcNotes, { events = [$3E, $3E, $5C, $3E, $3E, $3E, $3E, $3E] }
  emit SpcLoopEnd
  emit SpcNotes, { events = [$2F, $2F, $2F, $20, $2F, $2F, $2F, $2F, $20, $20, $20, $4D] }
  emit SpcNotes, { events = [$20, $20, $20, $20, $2F, $2F, $2F, $20, $2F, $2F, $2F, $2F] }
  emit SpcNotes, { events = [$4D, $4D, $4D, $4D, $6B, $6B, $6B, $6B] }
  emit SpcJump, { target = (Song_PureNight_Phrase06 & $FFFF) }

Song_PureNight_Channel7:
  emit SpcPan, { pan = $B0 }
  emit SpcChannelVolume, { volume = $50 }
  emit SpcInstrument, { slot = $21 }
  emit SpcPitchModulationOn
  emit SpcADSRAttack, { value = $06 }
  emit SpcADSRSustainRate, { value = $0E }
  emit SpcNoteGateParameter, { value = $01 }
  emit SpcOctave, { octave = $05 }
  emit SpcNotes, { events = [$02, $20] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$A7] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$3E, $02, $20] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$A7] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$3E] }

Song_PureNight_Phrase07:
  emit SpcLoopStart, { count = $01 }
  emit SpcOctave, { octave = $05 }
  emit SpcNotes, { events = [$02, $20, $3E, $20, $02, $20] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$A7] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$3E, $02, $20, $3E, $20, $02, $20] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$A7] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$3E, $20, $02, $4D, $2F, $20, $02, $4D, $20, $02, $20, $3E] }
  emit SpcNotes, { events = [$20, $02, $20] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$A7] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$20] }
  emit SpcLoopEnd
  emit SpcNotes, { events = [$02, $20] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$98, $98] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$02, $20] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$98] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$02] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$98] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$02] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$89] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$20, $02] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$98, $89, $98] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$02, $20] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$98, $98] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$02, $20] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$98] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$02, $02, $20, $2F, $20, $3E, $3E, $3E, $20] }
  emit SpcJump, { target = (Song_PureNight_Phrase07 & $FFFF) }

Song_PureNight_Channel8:
  emit SpcPan, { pan = $50 }
  emit SpcChannelVolume, { volume = $50 }
  emit SpcInstrument, { slot = $21 }
  emit SpcPitchModulationOn
  emit SpcADSRAttack, { value = $06 }
  emit SpcADSRSustainRate, { value = $0E }
  emit SpcNoteGateParameter, { value = $01 }
  emit SpcOctave, { octave = $05 }
  emit SpcNotes, { events = [$89, $89, $89, $89, $89, $89, $89, $89] }

Song_PureNight_Phrase08:
  emit SpcLoopStart, { count = $01 }
  emit SpcOctave, { octave = $05 }
  emit SpcNotes, { events = [$89, $89, $89, $89, $89, $89, $89, $89, $89, $89, $89, $89] }
  emit SpcNotes, { events = [$89, $89, $89, $89, $98, $98, $98, $98, $98, $98, $98, $98] }
  emit SpcNotes, { events = [$89, $89, $89, $89, $89, $89, $89, $89] }
  emit SpcLoopEnd
  emit SpcNotes, { events = [$7A, $7A, $7A, $7A, $7A, $7A, $7A, $7A, $6B, $6B, $6B, $6B] }
  emit SpcNotes, { events = [$6B, $6B, $6B, $6B, $7A, $7A, $7A, $7A, $7A, $7A, $7A, $7A] }
  emit SpcNotes, { events = [$98, $98, $98, $98] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$02, $20, $02] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$A7] }
  emit SpcJump, { target = (Song_PureNight_Phrase08 & $FFFF) }

Song_PureNight_End:
