; SONG-1D - A Prayer and a Whisper / Whisper and Mantra.
  emit SpcSongHeader, {
    payload_bytes = Song_APrayerAndAWhisper_End - Song_APrayerAndAWhisper - 2,
    pointer_origin = (Song_APrayerAndAWhisper_Channel1 & $FFFF),
    channel_starts = [
      (Song_APrayerAndAWhisper_Channel1 & $FFFF), (Song_APrayerAndAWhisper_Channel2 & $FFFF),
      (Song_APrayerAndAWhisper_Channel3 & $FFFF), (Song_APrayerAndAWhisper_Channel4 & $FFFF),
      (Song_APrayerAndAWhisper_Channel5 & $FFFF), (Song_APrayerAndAWhisper_Channel6 & $FFFF),
      (Song_APrayerAndAWhisper_Channel7 & $FFFF), (Song_APrayerAndAWhisper_End & $FFFF)
    ],
    channel_end = (Song_APrayerAndAWhisper_End & $FFFF)
  }

Song_APrayerAndAWhisper_Channel1:
  emit SpcGlobalVolume, { volume = $C3 }
  emit SpcTempo, { tempo = $50 }
  emit SpcPan, { pan = $80 }
  emit SpcChannelVolume, { volume = $5A }
  emit SpcInstrument, { slot = $20 }
  emit SpcPitchModulationOn
  emit SpcNotes, { events = [$D0] }
  emit SpcPitchSlide, { parameters = [$C0, $C0] }

Song_APrayerAndAWhisper_Phrase01:
  emit SpcOctave, { octave = $06 }
  emit SpcNotes, { events = [$8F, $44, $26, $71] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$71, $8F] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$AD] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$08] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$AD, $71, $26] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$AD] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$8F, $44, $26, $71] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$71, $8F] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$AD] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$08] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$AD, $71, $26] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$AD] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$8F, $44, $26, $71] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$71, $8F] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$AD] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$08] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$AD, $71, $26] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$AD] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$8F, $44, $26, $71] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$71, $8F] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$AD] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$08] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$AD, $71, $26] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$AD] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$8F, $44, $26, $71] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$71, $8F] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$AD] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$08] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$AD, $71, $26] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$AD] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$8F, $44, $26, $71] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$71, $8F] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$AD] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$08] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$AD, $71, $26] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$AD] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$8F, $44, $26, $71] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$71, $8F] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$AD] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$08] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$AD, $71, $26] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$AD] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$8F, $44, $26, $71] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$71, $8F] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$AD] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$08] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$AD, $71, $26] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$AD] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$8F, $44, $26, $71] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$71, $8F] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$AD] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$08] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$AD, $71, $26] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$AD] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$8F, $44, $26, $71] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$71, $8F] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$AD] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$08] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$AD, $71, $26] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$AD] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$8F, $44, $26, $71] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$71, $8F] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$AD] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$08] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$AD, $71, $26] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$AD] }
  emit SpcOctaveIncrement
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$26] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$AD, $71, $26] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$AD] }
  emit SpcOctaveIncrement
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$44, $26, $17] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$8F, $44, $26, $17] }
  emit SpcJump, { target = (Song_APrayerAndAWhisper_Phrase01 & $FFFF) }

Song_APrayerAndAWhisper_Channel2:
  emit SpcNotes, { events = [$D1] }

Song_APrayerAndAWhisper_Phrase02:
  emit SpcPan, { pan = $40 }
  emit SpcChannelVolume, { volume = $5F }
  emit SpcInstrument, { slot = $21 }
  emit SpcPitchModulationOn
  emit SpcADSRAttack, { value = $06 }
  emit SpcADSRSustainRate, { value = $05 }
  emit SpcOctave, { octave = $04 }
  emit SpcNotes, { events = [$22, $4D, $BC, $B6, $8B, $26, $B8, $44, $4F, $71, $B8, $3E] }
  emit SpcNotes, { events = [$BC, $3C, $22, $4D, $BC, $B6, $8B, $26, $B8, $44, $4F, $71] }
  emit SpcNotes, { events = [$B8, $3E, $BC, $3C, $4D, $BA, $51, $6F, $8E, $52, $08, $23] }
  emit SpcNotes, { events = [$50, $40, $62, $3E, $BC] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$A7, $BC] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$8C, $4D, $BA, $51, $6F, $8E, $52, $08, $23, $50, $40, $62] }
  emit SpcNotes, { events = [$3E, $BC] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$10, $BC] }
  emit SpcJump, { target = (Song_APrayerAndAWhisper_Phrase02 & $FFFF) }

Song_APrayerAndAWhisper_Channel3:
  emit SpcNotes, { events = [$D1] }

Song_APrayerAndAWhisper_Phrase03:
  emit SpcPan, { pan = $60 }
  emit SpcChannelVolume, { volume = $64 }
  emit SpcInstrument, { slot = $21 }
  emit SpcPitchModulationOn
  emit SpcADSRAttack, { value = $06 }
  emit SpcADSRSustainRate, { value = $05 }
  emit SpcOctave, { octave = $04 }
  emit SpcNotes, { events = [$A9] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$02, $BC, $B6, $22] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$AD, $B8, $8F, $8B] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$08, $B8, $20, $BC, $1E] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$A9] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$02, $BC, $B6, $22] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$AD, $B8, $8F, $8B] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$08, $B8, $20, $BC, $20] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$A7] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$02, $BA, $06, $24, $52, $07] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$71, $8C, $AA] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$22, $17] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$6B, $BC, $20, $BC] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$41, $02, $BA, $06, $24, $52, $07] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$71, $8C, $AA] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$22, $17] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$6B, $BC] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$3D, $BC] }
  emit SpcJump, { target = (Song_APrayerAndAWhisper_Phrase03 & $FFFF) }

Song_APrayerAndAWhisper_Channel4:
  emit SpcNotes, { events = [$D0, $D1] }

Song_APrayerAndAWhisper_Phrase04:
  emit SpcPan, { pan = $80 }
  emit SpcChannelVolume, { volume = $64 }
  emit SpcInstrument, { slot = $21 }
  emit SpcPitchModulationOn
  emit SpcADSRAttack, { value = $06 }
  emit SpcADSRSustainRate, { value = $05 }
  emit SpcOctave, { octave = $05 }
  emit SpcNotes, { events = [$40, $20, $BC, $B6, $4F, $44, $B8, $08, $22, $8F, $B8, $6B] }
  emit SpcNotes, { events = [$BC, $5A, $40, $20, $BC, $B6, $4F, $44, $B8, $08, $22, $8F] }
  emit SpcNotes, { events = [$B8, $6B, $BC, $5C, $20, $6B, $BA, $6F, $8D] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$07] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$8E, $44, $50, $8C, $6D, $44] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$A7, $BC, $5C, $BC] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$5F, $6B, $BA, $6F, $8D] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$07] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$8E, $44, $50, $8C, $6D, $44] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$A7, $BC] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$88, $BC] }
  emit SpcJump, { target = (Song_APrayerAndAWhisper_Phrase04 & $FFFF) }

Song_APrayerAndAWhisper_Channel5:
  emit SpcNotes, { events = [$D0, $D0] }

Song_APrayerAndAWhisper_Phrase05:
  emit SpcPan, { pan = $A0 }
  emit SpcChannelVolume, { volume = $5F }
  emit SpcInstrument, { slot = $21 }
  emit SpcPitchModulationOn
  emit SpcADSRAttack, { value = $06 }
  emit SpcADSRSustainRate, { value = $05 }
  emit SpcOctave, { octave = $05 }
  emit SpcNotes, { events = [$8B, $6B, $BC, $B6, $A9, $8F, $B8, $26, $40] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$26, $B8] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$A7, $BC, $B4, $8B, $6B, $BC, $B6, $A9, $8F, $B8, $26, $40] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$26, $B8] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$A7, $BC, $B4] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$02, $BA, $06, $24, $43, $07] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$71, $8C] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$23] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$A9, $62, $20, $BC] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$89, $BC] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$8C] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$02, $BA, $06, $24, $43, $07] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$71, $8C] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$23] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$A9, $62, $20, $BC] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$3D, $BC] }
  emit SpcJump, { target = (Song_APrayerAndAWhisper_Phrase05 & $FFFF) }

Song_APrayerAndAWhisper_Channel6:
  emit SpcNotes, { events = [$D1, $D1, $CD] }

Song_APrayerAndAWhisper_Phrase06:
  emit SpcPan, { pan = $C0 }
  emit SpcChannelVolume, { volume = $5A }
  emit SpcInstrument, { slot = $21 }
  emit SpcPitchModulationOn
  emit SpcADSRAttack, { value = $06 }
  emit SpcADSRSustainRate, { value = $05 }
  emit SpcOctave, { octave = $06 }
  emit SpcNotes, { events = [$22, $02, $BC, $B6, $40, $26, $B8] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$71, $8B] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$71, $B8, $3E, $BC, $B4, $22, $02, $BC, $B6, $40, $26, $B8] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$71, $8B] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$71, $B8, $3E, $BC, $B4, $4D, $BA, $51, $6F, $8E, $52, $08] }
  emit SpcNotes, { events = [$23, $6E, $40] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$AD, $6B, $BC, $20, $BC] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$23, $4D, $BA, $51, $6F, $8E, $52, $08, $23, $6E, $40] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$AD, $6B, $BC] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$88, $BC] }
  emit SpcJump, { target = (Song_APrayerAndAWhisper_Phrase06 & $FFFF) }

Song_APrayerAndAWhisper_Channel7:
  emit SpcPan, { pan = $80 }
  emit SpcChannelVolume, { volume = $FF }
  emit SpcInstrument, { slot = $22 }
  emit SpcPitchModulationOn
  emit SpcADSRAttack, { value = $04 }
  emit SpcADSRSustainRate, { value = $05 }
  emit SpcOctave, { octave = $01 }
  emit SpcNotes, { events = [$C3, $C3, $C3, $C3, $C3, $C4, $1E, $B4, $B4, $B4, $C3, $C3] }
  emit SpcNotes, { events = [$C3, $C3, $C3, $C3, $C7] }
  emit SpcJump, { target = (Song_APrayerAndAWhisper_Channel7 & $FFFF) }

Song_APrayerAndAWhisper_End:
