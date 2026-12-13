; SONG-37 - One of Them is Hope.
  emit SpcSongHeader, {
    payload_bytes = Song_OneOfThemIsHope_End - Song_OneOfThemIsHope - 2,
    pointer_origin = (Song_OneOfThemIsHope_Channel1 & $FFFF),
    channel_starts = [
      (Song_OneOfThemIsHope_Channel1 & $FFFF), (Song_OneOfThemIsHope_Channel2 & $FFFF),
      (Song_OneOfThemIsHope_Channel3 & $FFFF), (Song_OneOfThemIsHope_Channel4 & $FFFF),
      (Song_OneOfThemIsHope_Channel5 & $FFFF), (Song_OneOfThemIsHope_Channel6 & $FFFF),
      (Song_OneOfThemIsHope_Channel7 & $FFFF), (Song_OneOfThemIsHope_Channel8 & $FFFF)
    ],
    channel_end = (Song_OneOfThemIsHope_End & $FFFF)
  }

Song_OneOfThemIsHope_Channel1:
  emit SpcTempo, { tempo = $6E }
  emit SpcGlobalVolume, { volume = $8C }
  emit SpcFF88Parameter, { value = $24 }
  emit SpcPan, { pan = $80 }
  emit SpcChannelVolume, { volume = $A5 }
  emit SpcInstrument, { slot = $22 }
  emit SpcPitchModulationOn

Song_OneOfThemIsHope_Phrase01:
  emit SpcOctave, { octave = $06 }
  emit SpcNotes, { events = [$91] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$91] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$46] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$91] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$73] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$91] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$28] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$91] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$46] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$91] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$73] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$91] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$91] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$91] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$46] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$91] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$73] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$91] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$28] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$91] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$46] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$91] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$AF] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$91] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$91] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$91] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$46] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$91] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$73] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$91] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$28] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$91] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$46] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$91] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$73] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$91] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$91] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$91] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$46] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$91] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$73] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$91] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$28] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$91] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$AF] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$91] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$73] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$91] }
  emit SpcJump, { target = (Song_OneOfThemIsHope_Phrase01 & $FFFF) }

Song_OneOfThemIsHope_Channel2:
  emit SpcPan, { pan = $80 }
  emit SpcChannelVolume, { volume = $A0 }
  emit SpcInstrument, { slot = $21 }
  emit SpcPitchModulationOn

Song_OneOfThemIsHope_Phrase02:
  emit SpcOctave, { octave = $05 }
  emit SpcNotes, { events = [$91] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$91] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$46] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$91] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$73] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$91] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$28] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$91] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$46] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$91] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$73] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$91] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$91] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$91] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$46] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$91] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$73] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$91] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$28] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$91] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$46] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$91] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$AF] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$91] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$91] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$91] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$46] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$91] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$73] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$91] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$28] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$91] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$46] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$91] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$73] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$91] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$91] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$91] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$46] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$91] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$73] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$91] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$28] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$91] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$AF] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$91] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$73] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$91] }
  emit SpcJump, { target = (Song_OneOfThemIsHope_Phrase02 & $FFFF) }

Song_OneOfThemIsHope_Channel3:
  emit SpcPan, { pan = $80 }
  emit SpcChannelVolume, { volume = $6E }
  emit SpcInstrument, { slot = $26 }
  emit SpcPitchModulationOn
  emit SpcPitchSlide, { parameters = [$60, $B0] }
  emit SpcLoopStart, { count = $03 }
  emit SpcOctave, { octave = $06 }
  emit SpcNotes, { events = [$91] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0A] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$73, $28, $CD, $46, $CD, $0A, $CD, $28, $CD, $73, $91] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0A] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$73, $28, $CD, $46, $CD, $0A, $CD, $28, $CD, $73, $91] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0A] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$73, $28, $CD, $46, $CD, $0A, $CD, $28, $CD, $73, $91] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0A] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$73, $28, $CD, $46, $CD, $0A, $CD, $28, $73, $46] }
  emit SpcLoopEnd
  emit SpcPan, { pan = $A0 }
  emit SpcChannelVolume, { volume = $FF }
  emit SpcInstrument, { slot = $25 }
  emit SpcVibrato, { parameters = [$05, $12, $C3] }
  emit SpcPitchSlideOff
  emit SpcNotes, { events = [$C4] }
  emit SpcOctaveDecrement
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$8C, $B6, $C5, $C8, $88, $C4, $8C, $B6, $C5, $C8, $88, $C4] }
  emit SpcNotes, { events = [$8C, $B6, $C5, $C8, $88, $C4, $8C, $B6, $C5, $C8, $88] }
  emit SpcVibratoOff
  emit SpcJump, { target = (Song_OneOfThemIsHope_Channel3 & $FFFF) }

Song_OneOfThemIsHope_Channel4:
  emit SpcPan, { pan = $80 }
  emit SpcChannelVolume, { volume = $50 }
  emit SpcInstrument, { slot = $23 }
  emit SpcPitchModulationOn
  emit SpcVibrato, { parameters = [$0F, $10, $C4] }
  emit SpcLoopStart, { count = $01 }
  emit SpcOctave, { octave = $05 }
  emit SpcNotes, { events = [$87, $B8, $73, $91] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$3E, $B5, $28, $46, $AF, $73, $1E, $B9, $0A] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$AF] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$28] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$91, $6B, $B5, $BC, $28, $46] }
  emit SpcLoopEnd
  emit SpcPan, { pan = $80 }
  emit SpcChannelVolume, { volume = $D7 }
  emit SpcInstrument, { slot = $24 }
  emit SpcVibratoOff
  emit SpcADSRSustainRate, { value = $07 }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$4C, $C8, $C5, $6B, $B9, $C4, $88, $C8, $C5, $89, $B9, $C4] }
  emit SpcNotes, { events = [$4C, $C8, $C5, $6B, $B9, $C4, $88, $C8, $C5, $89, $B9, $C5] }
  emit SpcNotes, { events = [$C8] }
  emit SpcJump, { target = (Song_OneOfThemIsHope_Channel4 & $FFFF) }

Song_OneOfThemIsHope_Channel5:
  emit SpcPan, { pan = $80 }
  emit SpcChannelVolume, { volume = $82 }
  emit SpcInstrument, { slot = $20 }
  emit SpcPitchModulationOn
  emit SpcADSRSustainRate, { value = $08 }
  emit SpcOctave, { octave = $05 }
  emit SpcNotes, { events = [$87, $B8, $73, $91] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$3E, $B5, $28, $46, $AF, $73, $1E, $B9, $0A] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$AF] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$28] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$91, $6B, $B5, $BC, $28, $46, $87, $B8, $73, $91] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$3E, $B5, $28, $46, $AF, $73, $1E, $B9, $0A] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$AF] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$28] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$91, $6B, $B5, $BC, $28, $46] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$3C, $B6, $89, $B4, $3C, $B4, $B4, $3C, $B6, $89, $B4, $3C] }
  emit SpcNotes, { events = [$B4, $B4] }
  emit SpcJump, { target = (Song_OneOfThemIsHope_Channel5 & $FFFF) }

Song_OneOfThemIsHope_Channel6:
  emit SpcPan, { pan = $60 }
  emit SpcChannelVolume, { volume = $7D }
  emit SpcInstrument, { slot = $20 }
  emit SpcPitchModulationOn
  emit SpcADSRSustainRate, { value = $08 }
  emit SpcNotes, { events = [$C3, $C3, $C3, $C3, $C3, $C3, $C3, $C3, $C3, $C3, $C3, $C3] }
  emit SpcOctave, { octave = $05 }
  emit SpcNotes, { events = [$87, $B6] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$02, $B4] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$A5, $B4, $B4, $87, $B6] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$02, $B4] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$A5, $B4, $B4] }
  emit SpcJump, { target = (Song_OneOfThemIsHope_Channel6 & $FFFF) }

Song_OneOfThemIsHope_Channel7:
  emit SpcPan, { pan = $50 }
  emit SpcChannelVolume, { volume = $7D }
  emit SpcInstrument, { slot = $20 }
  emit SpcPitchModulationOn
  emit SpcADSRSustainRate, { value = $08 }
  emit SpcNotes, { events = [$C3, $C3, $C3, $C3, $C3, $C3, $C3, $C3, $C3, $C3, $C3, $C3] }
  emit SpcOctave, { octave = $05 }
  emit SpcNotes, { events = [$00, $B6] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$89, $B4] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$3C, $B4, $B4, $00, $B6] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$89, $B4] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$3C, $B4, $B4] }
  emit SpcJump, { target = (Song_OneOfThemIsHope_Channel7 & $FFFF) }

Song_OneOfThemIsHope_Channel8:
  emit SpcPan, { pan = $40 }
  emit SpcChannelVolume, { volume = $7D }
  emit SpcInstrument, { slot = $20 }
  emit SpcPitchModulationOn
  emit SpcADSRSustainRate, { value = $08 }
  emit SpcNotes, { events = [$C3, $C3, $C3, $C3, $C3, $C3, $C3, $C3, $C3, $C3, $C3, $C3] }
  emit SpcOctave, { octave = $04 }
  emit SpcNotes, { events = [$4B, $B6, $20, $B4, $87, $B4, $B4, $4B, $B6, $20, $B4, $87] }
  emit SpcNotes, { events = [$B4, $B4] }
  emit SpcJump, { target = (Song_OneOfThemIsHope_Channel8 & $FFFF) }

Song_OneOfThemIsHope_End:
