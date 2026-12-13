; SONG-06 - The Wind Never Ceases.
  emit SpcSongHeader, {
    payload_bytes = Song_TheWindNeverCeases_End - Song_TheWindNeverCeases - 2,
    pointer_origin = (Song_TheWindNeverCeases_Channel1 & $FFFF),
    channel_starts = [
      (Song_TheWindNeverCeases_Channel1 & $FFFF), (Song_TheWindNeverCeases_Channel2 & $FFFF),
      (Song_TheWindNeverCeases_Channel3 & $FFFF), (Song_TheWindNeverCeases_Channel4 & $FFFF),
      (Song_TheWindNeverCeases_Channel5 & $FFFF), (Song_TheWindNeverCeases_Channel6 & $FFFF),
      (Song_TheWindNeverCeases_Channel7 & $FFFF), (Song_TheWindNeverCeases_Channel8 & $FFFF)
    ],
    channel_end = (Song_TheWindNeverCeases_End & $FFFF)
  }

Song_TheWindNeverCeases_Channel1:
  emit SpcTempo, { tempo = $4B }
  emit SpcGlobalVolume, { volume = $7D }
  emit SpcNotes, { events = [$D1] }
  emit SpcPitchModulationOn

Song_TheWindNeverCeases_Phrase01:
  emit SpcPan, { pan = $80 }
  emit SpcChannelVolume, { volume = $BB }
  emit SpcInstrument, { slot = $22 }
  emit SpcLoopStart, { count = $01 }
  emit SpcOctave, { octave = $04 }
  emit SpcNotes, { events = [$91, $CD, $8F, $C8, $91, $CD, $8F, $C8, $91, $CD, $8F, $C8] }
  emit SpcNotes, { events = [$91, $CD, $8F, $CD, $91] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$08, $28, $CD, $26, $C8, $28, $CD, $26, $C8, $28, $CD, $26] }
  emit SpcNotes, { events = [$C8, $28, $CD, $26, $CD, $46] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$71] }
  emit SpcLoopEnd
  emit SpcNotes, { events = [$55, $CD, $53, $C8, $55, $CD, $53, $C8, $55, $CD, $53, $C8] }
  emit SpcNotes, { events = [$55, $CD, $53, $CD, $55] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0A] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$73, $91, $CD, $8F, $C8, $91, $CD, $8F, $C8, $91, $CD, $8F] }
  emit SpcNotes, { events = [$C8, $91, $CD, $8F, $CD, $91, $73, $91, $A0, $CD, $9E, $C8] }
  emit SpcNotes, { events = [$A0, $CD, $9E, $C8, $A0, $CD, $9E, $C8, $A0, $CD, $9E, $CD] }
  emit SpcNotes, { events = [$A0] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$26, $37, $CD, $35, $C8, $37, $CD, $35, $C8, $37, $CD, $35] }
  emit SpcNotes, { events = [$C8, $37, $CD, $35, $CB, $35, $55, $CD, $53, $C8, $55, $CD] }
  emit SpcNotes, { events = [$53, $C8, $55, $CD, $53, $C8, $55, $CD, $53, $55, $0A] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$53, $46, $CD, $44, $C8, $46, $CD, $44, $C8, $46, $CD, $44] }
  emit SpcNotes, { events = [$C8, $46, $CD, $44, $46, $AF] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$44] }
  emit SpcJump, { target = (Song_TheWindNeverCeases_Phrase01 & $FFFF) }

Song_TheWindNeverCeases_Channel2:
  emit SpcNotes, { events = [$D1] }
  emit SpcPitchModulationOn

Song_TheWindNeverCeases_Phrase02:
  emit SpcPan, { pan = $80 }
  emit SpcChannelVolume, { volume = $50 }
  emit SpcInstrument, { slot = $21 }
  emit SpcLoopStart, { count = $01 }
  emit SpcLoopStart, { count = $01 }
  emit SpcOctave, { octave = $05 }
  emit SpcNotes, { events = [$91, $AF] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$28, $73, $64, $28] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$AF] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$AF, $73, $46, $0A] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0A] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$AF, $28, $73, $46] }
  emit SpcLoopEnd
  emit SpcLoopStart, { count = $01 }
  emit SpcOctave, { octave = $05 }
  emit SpcNotes, { events = [$91, $AF] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$28, $73, $64, $28] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$AF] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$AF, $73, $46, $0A] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$28] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$AF, $46, $91, $64] }
  emit SpcLoopEnd
  emit SpcLoopEnd
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$46, $73, $AF] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0A, $28, $46, $55, $73, $55, $46, $0A] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$AF, $73, $55, $46, $28, $46, $73, $AF] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0A, $28, $46, $55, $73, $55, $46, $0A] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$AF, $73, $46, $28, $0A] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$91, $AF] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$28, $46, $73, $AF] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0A, $28, $73, $28, $0A, $AF, $73, $46, $0A] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$73] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$91, $AF] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$28, $46, $73, $AF] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0A, $46, $73, $46, $0A] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$28] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$AF, $73, $28] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$AF, $91] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0A, $28, $55, $91, $A0, $91, $55, $28, $0A] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$91, $73, $91] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0A] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$91, $55, $91] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0A, $28, $55, $91, $A0, $91, $55, $28, $0A] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$91, $55, $91] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$28, $0A] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$82, $A0] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$37, $55, $73, $A0] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0A] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$A0, $73, $55, $37] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$A0, $82, $A0] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$37, $0A] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$82, $A0] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$37, $55, $73, $A0] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0A] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$A0, $73, $55, $37, $0A] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$A0, $82] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$46, $37, $19] }
  emit SpcLoopStart, { count = $01 }
  emit SpcOctave, { octave = $06 }
  emit SpcNotes, { events = [$0A, $55, $73] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0A] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$73, $55, $0A, $73, $55, $0A] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$73, $55, $73] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0A] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$91, $0A] }
  emit SpcLoopEnd
  emit SpcLoopStart, { count = $01 }
  emit SpcOctave, { octave = $05 }
  emit SpcNotes, { events = [$AF] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$46, $64, $AF, $64, $46] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$AF] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$64, $46] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$AF, $64, $46, $64, $AF, $82] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$AF] }
  emit SpcLoopEnd
  emit SpcJump, { target = (Song_TheWindNeverCeases_Phrase02 & $FFFF) }

Song_TheWindNeverCeases_Channel3:
  emit SpcNotes, { events = [$D0] }
  emit SpcPitchModulationOn

Song_TheWindNeverCeases_Phrase03:
  emit SpcPan, { pan = $D0 }
  emit SpcChannelVolume, { volume = $5F }
  emit SpcInstrument, { slot = $20 }
  emit SpcADSRSustainRate, { value = $06 }
  emit SpcNotes, { events = [$C3, $C3, $C3, $C3, $C8] }
  emit SpcOctave, { octave = $05 }
  emit SpcNotes, { events = [$AD] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$08, $6D, $8F, $62, $44, $23, $62, $71, $AA, $8F, $71, $5B] }
  emit SpcNotes, { events = [$B6, $62, $26, $26] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$8F] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$3E, $BC, $53, $44, $26, $40, $26] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$AA, $71, $62, $C5, $89, $A7] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$20, $6B, $BC, $8F, $71, $53, $6B, $6E, $7D, $98, $BC] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$08] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$9E, $80, $9A, $8F, $6E] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$14, $04] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$9E] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$02, $B4] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$A9, $8F, $A7, $B4] }
  emit SpcJump, { target = (Song_TheWindNeverCeases_Phrase03 & $FFFF) }

Song_TheWindNeverCeases_Channel4:
  emit SpcNotes, { events = [$D1] }
  emit SpcPitchModulationOn

Song_TheWindNeverCeases_Phrase04:
  emit SpcPan, { pan = $C0 }
  emit SpcChannelVolume, { volume = $5F }
  emit SpcInstrument, { slot = $20 }
  emit SpcADSRSustainRate, { value = $06 }
  emit SpcNotes, { events = [$C8] }
  emit SpcOctave, { octave = $05 }
  emit SpcNotes, { events = [$71, $8F] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$22, $44, $08] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$AD, $8C, $71, $8F] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$6E, $62, $44, $1F, $B6, $26, $44, $08] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$AD, $8F, $CB, $71, $8F] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$22, $44, $08] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$AD, $8C] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$08, $26, $6E, $62, $44, $1F, $B6, $26] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$8F, $8F, $62] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$02, $BC, $26, $08] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$AD] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$04] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$AD, $6E, $44, $26, $6A] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$08, $26] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$6B, $89] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$02, $BC, $26, $08] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$9E] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$02, $05, $32, $4D, $BC, $71, $53, $35, $4D, $50, $7D, $8B] }
  emit SpcNotes, { events = [$71, $89, $B4, $7C, $62, $7A, $B4] }
  emit SpcJump, { target = (Song_TheWindNeverCeases_Phrase04 & $FFFF) }

Song_TheWindNeverCeases_Channel5:
  emit SpcNotes, { events = [$D0] }
  emit SpcPitchModulationOn

Song_TheWindNeverCeases_Phrase05:
  emit SpcPan, { pan = $B0 }
  emit SpcChannelVolume, { volume = $64 }
  emit SpcInstrument, { slot = $20 }
  emit SpcADSRSustainRate, { value = $06 }
  emit SpcNotes, { events = [$C8] }
  emit SpcOctave, { octave = $05 }
  emit SpcNotes, { events = [$44, $62, $6D, $8F, $71, $62, $41, $26, $44] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$23, $08] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$AD, $88, $B6, $AD] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$08] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$71, $62, $44, $CB, $62, $71, $A9] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$08] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$8F, $71, $41, $71, $8F] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$23, $08] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$AD, $88, $B6, $8F, $62, $62, $26, $3E, $BC, $53, $44, $26] }
  emit SpcNotes, { events = [$40, $26] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$AA] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$08] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$AD] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$3E, $02, $1E, $89, $BC, $AD, $8F, $71, $89, $8C, $9B] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$02, $BC, $26, $08] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$9E] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$02] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$9B] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$14, $04] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$9E] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$02, $B4] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$A9, $8F, $A7, $B4] }
  emit SpcJump, { target = (Song_TheWindNeverCeases_Phrase05 & $FFFF) }

Song_TheWindNeverCeases_Channel6:
  emit SpcNotes, { events = [$D1] }
  emit SpcPitchModulationOn

Song_TheWindNeverCeases_Phrase06:
  emit SpcPan, { pan = $50 }
  emit SpcChannelVolume, { volume = $6E }
  emit SpcInstrument, { slot = $20 }
  emit SpcADSRSustainRate, { value = $06 }
  emit SpcOctave, { octave = $04 }
  emit SpcNotes, { events = [$69, $B4, $5A, $B4, $69, $B4, $5A, $B4, $87, $B4, $87, $6B] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$02, $3E, $BC, $53, $44, $26, $3E, $41, $6E, $4D, $BC, $71] }
  emit SpcNotes, { events = [$53, $35, $4D, $23, $50, $6D, $53, $6B, $B4, $5E, $44, $5C] }
  emit SpcNotes, { events = [$B4] }
  emit SpcJump, { target = (Song_TheWindNeverCeases_Phrase06 & $FFFF) }

Song_TheWindNeverCeases_Channel7:
  emit SpcNotes, { events = [$D0] }
  emit SpcPitchModulationOn

Song_TheWindNeverCeases_Phrase07:
  emit SpcPan, { pan = $40 }
  emit SpcChannelVolume, { volume = $73 }
  emit SpcInstrument, { slot = $20 }
  emit SpcADSRSustainRate, { value = $06 }
  emit SpcOctave, { octave = $04 }
  emit SpcNotes, { events = [$3C, $B4, $1E, $B4, $3C, $B4, $1E, $B4, $4B, $B4, $3C, $B4] }
  emit SpcNotes, { events = [$4B, $B6, $50, $5F, $69, $B4] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$00, $B4] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$A5, $B4] }
  emit SpcJump, { target = (Song_TheWindNeverCeases_Phrase07 & $FFFF) }

Song_TheWindNeverCeases_Channel8:
  emit SpcNotes, { events = [$D1] }
  emit SpcPitchModulationOn

Song_TheWindNeverCeases_Phrase08:
  emit SpcPan, { pan = $30 }
  emit SpcChannelVolume, { volume = $73 }
  emit SpcInstrument, { slot = $20 }
  emit SpcADSRSustainRate, { value = $06 }
  emit SpcOctave, { octave = $03 }
  emit SpcNotes, { events = [$87, $B4, $87, $B4, $87, $B4, $87, $B4] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$00, $B4, $00, $B4] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$96, $B6, $9B] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$23, $2D, $B4, $4B, $B4, $3C, $B4] }
  emit SpcJump, { target = (Song_TheWindNeverCeases_Phrase08 & $FFFF) }

Song_TheWindNeverCeases_End:
