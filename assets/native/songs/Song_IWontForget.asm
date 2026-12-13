; SONG-34 - I Won't Forget.
  emit SpcSongHeader, {
    payload_bytes = Song_IWontForget_End - Song_IWontForget - 2,
    pointer_origin = (Song_IWontForget_Channel1 & $FFFF),
    channel_starts = [
      (Song_IWontForget_Channel1 & $FFFF), (Song_IWontForget_Channel2 & $FFFF),
      (Song_IWontForget_Channel3 & $FFFF), (Song_IWontForget_Channel4 & $FFFF),
      (Song_IWontForget_Channel5 & $FFFF), (Song_IWontForget_Channel6 & $FFFF),
      (Song_IWontForget_Channel7 & $FFFF), (Song_IWontForget_Channel8 & $FFFF)
    ],
    channel_end = (Song_IWontForget_End & $FFFF)
  }

Song_IWontForget_Channel1:
  emit SpcTempo, { tempo = $41 }
  emit SpcGlobalVolume, { volume = $A5 }

Song_IWontForget_Phrase01:
  emit SpcPan, { pan = $80 }
  emit SpcChannelVolume, { volume = $50 }
  emit SpcInstrument, { slot = $22 }
  emit SpcPitchModulationOn
  emit SpcVibrato, { parameters = [$0D, $12, $C4] }
  emit SpcADSRSustainRate, { value = $08 }
  emit SpcOctave, { octave = $06 }
  emit SpcNotes, { events = [$41] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$8C] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$6D, $08, $23, $26, $44] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$89] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$41] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$8C] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$6D, $08, $26, $44, $26, $08, $22, $44, $50, $05, $8B, $53] }
  emit SpcNotes, { events = [$71, $44, $26, $44, $04, $08, $35, $08] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$9E] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$08] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$6D, $53, $69] }
  emit SpcJump, { target = (Song_IWontForget_Phrase01 & $FFFF) }

Song_IWontForget_Channel2:
  emit SpcPan, { pan = $80 }
  emit SpcChannelVolume, { volume = $78 }
  emit SpcInstrument, { slot = $21 }
  emit SpcPitchModulationOn
  emit SpcADSRAttack, { value = $04 }
  emit SpcADSRSustainRate, { value = $06 }
  emit SpcNotes, { events = [$C3, $C3, $C3, $C3, $C3, $C3, $C3, $C3] }

Song_IWontForget_Phrase02:
  emit SpcOctave, { octave = $05 }
  emit SpcNotes, { events = [$3C, $5A, $3C, $87] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$00] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$69, $78, $69] }
  emit SpcJump, { target = (Song_IWontForget_Phrase02 & $FFFF) }

Song_IWontForget_Channel3:
  emit SpcPan, { pan = $80 }
  emit SpcChannelVolume, { volume = $78 }
  emit SpcInstrument, { slot = $21 }
  emit SpcPitchModulationOn
  emit SpcADSRAttack, { value = $04 }
  emit SpcADSRSustainRate, { value = $06 }
  emit SpcNotes, { events = [$C3, $C3, $C3, $C3, $C3, $C3, $C3, $C3] }

Song_IWontForget_Phrase03:
  emit SpcOctave, { octave = $05 }
  emit SpcNotes, { events = [$00, $1E, $00, $1E, $4B, $00, $2D, $3C] }
  emit SpcJump, { target = (Song_IWontForget_Phrase03 & $FFFF) }

Song_IWontForget_Channel4:
  emit SpcPan, { pan = $80 }
  emit SpcChannelVolume, { volume = $8C }
  emit SpcInstrument, { slot = $20 }
  emit SpcPitchModulationOn
  emit SpcTremolo, { parameters = [$14, $23, $E2] }
  emit SpcADSRSustainRate, { value = $0C }

Song_IWontForget_Phrase04:
  emit SpcOctave, { octave = $04 }
  emit SpcNotes, { events = [$87] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$1E] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$87, $96, $69, $4C, $BC, $53, $79, $BC, $9E] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$00] }
  emit SpcJump, { target = (Song_IWontForget_Phrase04 & $FFFF) }

Song_IWontForget_Channel5:
  emit SpcPan, { pan = $80 }
  emit SpcChannelVolume, { volume = $8C }
  emit SpcInstrument, { slot = $20 }
  emit SpcPitchModulationOn
  emit SpcTremolo, { parameters = [$14, $23, $E2] }
  emit SpcADSRSustainRate, { value = $0C }

Song_IWontForget_Phrase05:
  emit SpcNotes, { events = [$CB] }
  emit SpcOctave, { octave = $05 }
  emit SpcNotes, { events = [$3D, $BC, $CB, $88] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$08, $CB] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$3D, $BC, $CB, $4C, $BC, $CB, $1F, $BC, $CB, $01, $BC, $CB] }
  emit SpcNotes, { events = [$2E, $BC, $CB, $3D, $BC] }
  emit SpcJump, { target = (Song_IWontForget_Phrase05 & $FFFF) }

Song_IWontForget_Channel6:
  emit SpcPan, { pan = $80 }
  emit SpcChannelVolume, { volume = $8C }
  emit SpcInstrument, { slot = $20 }
  emit SpcPitchModulationOn
  emit SpcTremolo, { parameters = [$14, $23, $E2] }
  emit SpcADSRSustainRate, { value = $0C }

Song_IWontForget_Phrase06:
  emit SpcNotes, { events = [$C8] }
  emit SpcOctave, { octave = $05 }
  emit SpcNotes, { events = [$A6, $C8] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$3E, $41, $C8] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$A7, $BC, $8F, $C8, $98] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$23, $C8] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$6B, $BC, $71, $C8, $3D, $C8, $79, $C8, $6B, $BC, $71] }
  emit SpcJump, { target = (Song_IWontForget_Phrase06 & $FFFF) }

Song_IWontForget_Channel7:
  emit SpcPan, { pan = $80 }
  emit SpcChannelVolume, { volume = $8C }
  emit SpcInstrument, { slot = $20 }
  emit SpcPitchModulationOn
  emit SpcTremolo, { parameters = [$14, $23, $E2] }
  emit SpcADSRSustainRate, { value = $0C }

Song_IWontForget_Phrase07:
  emit SpcNotes, { events = [$C7] }
  emit SpcOctave, { octave = $06 }
  emit SpcNotes, { events = [$02, $BC, $C7, $5F, $5E, $C7, $02, $BC, $C7, $05, $41] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$9E, $C7, $8F, $9B, $8C, $C7, $4D, $BC, $C7, $98, $BC, $C7] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$05, $04] }
  emit SpcJump, { target = (Song_IWontForget_Phrase07 & $FFFF) }

Song_IWontForget_Channel8:
  emit SpcPan, { pan = $80 }
  emit SpcChannelVolume, { volume = $8C }
  emit SpcInstrument, { slot = $20 }
  emit SpcPitchModulationOn
  emit SpcTremolo, { parameters = [$14, $23, $E2] }
  emit SpcADSRSustainRate, { value = $0B }

Song_IWontForget_Phrase08:
  emit SpcNotes, { events = [$C5] }
  emit SpcOctave, { octave = $06 }
  emit SpcNotes, { events = [$6B, $C5, $89, $C5, $6B, $C5, $4D, $C5, $CB, $04, $C5] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$6B, $C5] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$31, $26, $C5, $41] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$AA] }
  emit SpcJump, { target = (Song_IWontForget_Phrase08 & $FFFF) }

Song_IWontForget_End:
