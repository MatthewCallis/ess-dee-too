; SONG-0E - Into the Thick of It.
  emit SpcSongHeader, {
    payload_bytes = Song_IntoTheThickOfIt_End - Song_IntoTheThickOfIt - 2,
    pointer_origin = (Song_IntoTheThickOfIt_Channel1 & $FFFF),
    channel_starts = [
      (Song_IntoTheThickOfIt_Channel1 & $FFFF), (Song_IntoTheThickOfIt_Channel2 & $FFFF),
      (Song_IntoTheThickOfIt_Channel3 & $FFFF), (Song_IntoTheThickOfIt_Channel4 & $FFFF),
      (Song_IntoTheThickOfIt_Channel5 & $FFFF), (Song_IntoTheThickOfIt_Channel6 & $FFFF),
      (Song_IntoTheThickOfIt_Channel7 & $FFFF), (Song_IntoTheThickOfIt_Channel8 & $FFFF)
    ],
    channel_end = (Song_IntoTheThickOfIt_End & $FFFF)
  }

Song_IntoTheThickOfIt_Channel1:
  emit SpcGlobalVolume, { volume = $9B }
  emit SpcPitchModulationOn
  emit SpcTempo, { tempo = $82 }
  emit SpcPan, { pan = $80 }
  emit SpcChannelVolume, { volume = $69 }
  emit SpcInstrument, { slot = $20 }
  emit SpcNotes, { events = [$D0, $C3, $C3, $C3, $C3] }

Song_IntoTheThickOfIt_Phrase01:
  emit SpcLoopStart, { count = $01 }
  emit SpcChannelVolume, { volume = $73 }
  emit SpcInstrument, { slot = $22 }
  emit SpcPan, { pan = $D0 }
  emit SpcOctave, { octave = $05 }
  emit SpcNotes, { events = [$00, $B5, $BC] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$AD] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$00, $B8] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$71, $8F, $AD] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$08, $26, $00, $B5, $BC] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$AD] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$00, $B8] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$8F, $AD] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$08, $26, $44, $2E, $BC, $53, $10, $BC, $08, $10, $BC] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$9E] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$08] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$80, $9E] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$35, $62, $35, $17, $08, $10, $BC, $35] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$97, $BC] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$08, $17, $50, $35, $17, $32, $08, $13, $04] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$9B] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$04, $22, $41, $BC, $05, $26, $08] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$AD] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$05] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$8B, $AA, $71, $8C, $B4] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$04, $22, $41, $BC, $05, $26, $08] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$AD] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$05] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$8B, $AA, $71, $8C, $B4] }
  emit SpcLoopEnd
  emit SpcChannelVolume, { volume = $5A }
  emit SpcInstrument, { slot = $25 }
  emit SpcPan, { pan = $80 }
  emit SpcPitchSlide, { parameters = [$62, $C7] }
  emit SpcOctave, { octave = $06 }
  emit SpcNotes, { events = [$26] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$71, $8F] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$08] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$53, $71] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$44, $08, $26] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$71, $8F] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$53, $44, $08] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$44, $71] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$26] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$71, $8F] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$08] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$53, $71] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$44, $08, $26] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$71, $8F] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$53, $44, $08] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$44, $AD] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$26] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$71, $8F] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$08] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$53, $71] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$44, $08, $26] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$71, $8F] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$53, $44, $08] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$44, $71] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$26] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$71, $8F] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$08] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$53, $71] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$44, $08, $26] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$71, $8F] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$53, $44] }
  emit SpcPitchSlideOff
  emit SpcChannelVolume, { volume = $64 }
  emit SpcPan, { pan = $50 }
  emit SpcInstrument, { slot = $20 }
  emit SpcOctave, { octave = $07 }
  emit SpcNotes, { events = [$08] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$71, $44] }
  emit SpcJump, { target = (Song_IntoTheThickOfIt_Phrase01 & $FFFF) }

Song_IntoTheThickOfIt_Channel2:
  emit SpcPitchModulationOn
  emit SpcPan, { pan = $80 }
  emit SpcChannelVolume, { volume = $69 }
  emit SpcInstrument, { slot = $20 }
  emit SpcNotes, { events = [$D1, $C3, $C3, $C3, $C3] }

Song_IntoTheThickOfIt_Phrase02:
  emit SpcLoopStart, { count = $01 }
  emit SpcChannelVolume, { volume = $73 }
  emit SpcInstrument, { slot = $22 }
  emit SpcPan, { pan = $30 }
  emit SpcOctave, { octave = $04 }
  emit SpcNotes, { events = [$4B, $B5, $BC, $44, $4B, $B8, $44, $26, $44, $53, $71, $4B] }
  emit SpcNotes, { events = [$B5, $BC, $44, $4B, $B8, $26, $44, $53, $71, $8F, $79, $BC] }
  emit SpcNotes, { events = [$9E, $5B, $BC, $53, $5B, $BC, $35, $53, $17, $35, $80, $9E] }
  emit SpcNotes, { events = [$80, $62, $53, $5B, $BC, $80, $2E, $BC, $53, $62, $9B, $80] }
  emit SpcNotes, { events = [$62, $7D, $53, $5E, $4F, $32] }
  emit SpcOctaveIncrement
  emit SpcChannelVolume, { volume = $7D }
  emit SpcNotes, { events = [$4F, $6D, $8C, $BC, $50, $71, $53, $44, $50, $22, $41, $08] }
  emit SpcNotes, { events = [$23, $B4, $4F, $6D, $8C, $BC, $50, $71, $53, $44, $50, $22] }
  emit SpcNotes, { events = [$41, $08, $23, $B4] }
  emit SpcLoopEnd
  emit SpcChannelVolume, { volume = $4B }
  emit SpcInstrument, { slot = $21 }
  emit SpcVibrato, { parameters = [$1F, $14, $C3] }
  emit SpcPan, { pan = $D0 }
  emit SpcOctave, { octave = $05 }
  emit SpcNotes, { events = [$1E, $B5, $41, $1E, $B4, $1E, $B5, $41, $1E, $B4] }
  emit SpcVibratoOff
  emit SpcJump, { target = (Song_IntoTheThickOfIt_Phrase02 & $FFFF) }

Song_IntoTheThickOfIt_Channel3:
  emit SpcPitchModulationOn
  emit SpcPan, { pan = $50 }
  emit SpcChannelVolume, { volume = $64 }
  emit SpcInstrument, { slot = $20 }
  emit SpcNotes, { events = [$D0, $C8] }
  emit SpcOctave, { octave = $07 }
  emit SpcNotes, { events = [$4D, $6E, $C8, $4D, $6E, $C8, $4D, $6E, $C8, $4F, $71, $44] }
  emit SpcNotes, { events = [$CB] }

Song_IntoTheThickOfIt_Phrase03:
  emit SpcLoopStart, { count = $01 }
  emit SpcChannelVolume, { volume = $55 }
  emit SpcInstrument, { slot = $21 }
  emit SpcVibrato, { parameters = [$1F, $10, $C3] }
  emit SpcPan, { pan = $B0 }
  emit SpcNotes, { events = [$CB] }
  emit SpcOctave, { octave = $06 }
  emit SpcNotes, { events = [$0A] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$AF] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$01, $B8] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$AD] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$07, $25] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$AD] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0A] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$AF, $88, $BC, $B4, $CB, $91, $AF] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0A, $28, $02, $BC, $B8] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$AD] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$43, $07] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$AD] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0A] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$AF, $88, $BC, $B4] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$5B, $BC, $55, $64, $10, $BC, $0A, $19] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$79, $BC, $62, $80] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$17, $35, $08, $17, $35, $80, $53, $5B, $BC, $55, $64, $2E] }
  emit SpcNotes, { events = [$BC, $19, $64, $78, $9E, $80, $62, $80, $62, $53, $35, $17] }
  emit SpcChannelVolume, { volume = $4B }
  emit SpcNotes, { events = [$26] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$8F, $53] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$08] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$44, $53, $AD, $71, $8F, $26, $44, $71, $08, $26, $53, $8F] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$26] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$8F, $53] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$08] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$44, $53, $AD, $71, $8F, $26, $44, $71, $08, $26] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$AD, $71] }
  emit SpcOctaveIncrement
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$26] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$8F, $53] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$08] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$44, $53, $AD, $71, $8F, $26, $44, $71, $08, $26, $53, $8F] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$26] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$8F, $53] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$08] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$44, $53, $AD, $71, $8F, $26, $44, $71, $08, $26, $53, $8F] }
  emit SpcVibratoOff
  emit SpcLoopEnd
  emit SpcChannelVolume, { volume = $C8 }
  emit SpcInstrument, { slot = $22 }
  emit SpcPan, { pan = $80 }
  emit SpcNotes, { events = [$C3, $C3, $C3, $C3] }
  emit SpcOctaveIncrement
  emit SpcADSRAttack, { value = $00 }
  emit SpcNotes, { events = [$00, $B4, $B4, $B4] }
  emit SpcJump, { target = (Song_IntoTheThickOfIt_Phrase03 & $FFFF) }

Song_IntoTheThickOfIt_Channel4:
  emit SpcPitchModulationOn
  emit SpcPan, { pan = $52 }
  emit SpcChannelVolume, { volume = $5A }
  emit SpcInstrument, { slot = $20 }
  emit SpcNotes, { events = [$D1, $C7] }
  emit SpcOctave, { octave = $05 }
  emit SpcNotes, { events = [$6B, $BC, $C7, $6D, $53, $CB, $C7, $6B, $BC, $C7, $6E, $53] }
  emit SpcNotes, { events = [$71, $CB] }

Song_IntoTheThickOfIt_Phrase04:
  emit SpcLoopStart, { count = $01 }
  emit SpcChannelVolume, { volume = $4B }
  emit SpcInstrument, { slot = $21 }
  emit SpcVibrato, { parameters = [$1F, $11, $C3] }
  emit SpcPan, { pan = $AA }
  emit SpcOctave, { octave = $05 }
  emit SpcNotes, { events = [$CB, $46, $28, $3D, $B8, $26, $43, $70, $26, $46, $28, $01] }
  emit SpcNotes, { events = [$BC, $B4, $CB, $0A, $28, $46, $73, $3E, $BC, $B8, $26, $70] }
  emit SpcNotes, { events = [$43, $26, $46, $28, $01, $BC, $B4] }
  emit SpcVibratoOff
  emit SpcChannelVolume, { volume = $82 }
  emit SpcInstrument, { slot = $23 }
  emit SpcNotes, { events = [$5B, $BC, $55, $64, $10, $BC, $0A, $19] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$79, $BC, $62, $80] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$17, $35, $08, $17, $35, $80, $53, $5B, $BC, $64, $82, $97] }
  emit SpcNotes, { events = [$BC, $A0] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0A, $10, $BC, $08, $17, $08] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$9E] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$08] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$9E, $80, $62, $53] }
  emit SpcChannelVolume, { volume = $69 }
  emit SpcInstrument, { slot = $24 }
  emit SpcOctaveIncrement
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$26] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$8F, $53] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$08] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$44, $53, $AD, $71, $8F, $26, $44, $71, $08, $26, $53, $8F] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$26] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$8F, $53] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$08] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$44, $53, $AD, $71, $8F, $26, $44, $71, $08, $26] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$AD, $71] }
  emit SpcOctaveIncrement
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$26] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$8F, $53] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$08] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$44, $53, $AD, $71, $8F, $26, $44, $71, $08, $26, $53, $8F] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$26] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$8F, $53] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$08] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$44, $53, $AD, $71, $8F, $26, $44, $71, $08, $26, $53, $8F] }
  emit SpcLoopEnd
  emit SpcChannelVolume, { volume = $50 }
  emit SpcInstrument, { slot = $21 }
  emit SpcVibrato, { parameters = [$1F, $15, $C3] }
  emit SpcPan, { pan = $30 }
  emit SpcOctave, { octave = $04 }
  emit SpcNotes, { events = [$87, $B5, $AA, $87, $B4, $87, $B5, $AA, $87, $B4] }
  emit SpcVibratoOff
  emit SpcJump, { target = (Song_IntoTheThickOfIt_Phrase04 & $FFFF) }

Song_IntoTheThickOfIt_Channel5:
  emit SpcPitchModulationOn
  emit SpcPan, { pan = $54 }
  emit SpcChannelVolume, { volume = $64 }
  emit SpcInstrument, { slot = $20 }
  emit SpcNotes, { events = [$D1] }
  emit SpcOctave, { octave = $06 }
  emit SpcNotes, { events = [$22, $4F, $44, $08, $22, $4F, $44, $08, $22, $4F, $44, $08] }
  emit SpcNotes, { events = [$22, $4F, $44, $08] }

Song_IntoTheThickOfIt_Phrase05:
  emit SpcLoopStart, { count = $01 }
  emit SpcChannelVolume, { volume = $5F }
  emit SpcInstrument, { slot = $20 }
  emit SpcPan, { pan = $50 }
  emit SpcLoopStart, { count = $07 }
  emit SpcNotes, { events = [$CB] }
  emit SpcOctave, { octave = $07 }
  emit SpcNotes, { events = [$05, $23, $08] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$AA] }
  emit SpcLoopEnd
  emit SpcLoopStart, { count = $07 }
  emit SpcNotes, { events = [$CB] }
  emit SpcOctave, { octave = $07 }
  emit SpcNotes, { events = [$14, $32, $17, $05] }
  emit SpcLoopEnd
  emit SpcLoopStart, { count = $07 }
  emit SpcNotes, { events = [$CB] }
  emit SpcOctave, { octave = $07 }
  emit SpcNotes, { events = [$05, $23, $08] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$AA] }
  emit SpcLoopEnd
  emit SpcLoopEnd
  emit SpcChannelVolume, { volume = $64 }
  emit SpcInstrument, { slot = $24 }
  emit SpcOctave, { octave = $06 }
  emit SpcPan, { pan = $B0 }
  emit SpcLoopStart, { count = $07 }
  emit SpcNotes, { events = [$CB] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$05, $23, $08] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$AA] }
  emit SpcLoopEnd
  emit SpcJump, { target = (Song_IntoTheThickOfIt_Phrase05 & $FFFF) }

Song_IntoTheThickOfIt_Channel6:
  emit SpcPitchModulationOn
  emit SpcPan, { pan = $56 }
  emit SpcChannelVolume, { volume = $64 }
  emit SpcInstrument, { slot = $20 }
  emit SpcNotes, { events = [$D0] }
  emit SpcOctave, { octave = $06 }
  emit SpcNotes, { events = [$6D, $CB, $8C, $CB, $53, $6D, $CB, $8C, $CB, $53, $6D, $CB] }
  emit SpcNotes, { events = [$8C, $CB, $53, $6D, $CB, $8C, $CB, $53] }

Song_IntoTheThickOfIt_Phrase06:
  emit SpcLoopStart, { count = $01 }
  emit SpcChannelVolume, { volume = $55 }
  emit SpcInstrument, { slot = $20 }
  emit SpcPan, { pan = $53 }
  emit SpcLoopStart, { count = $01 }
  emit SpcOctave, { octave = $07 }
  emit SpcNotes, { events = [$23, $4D, $6E, $23, $4D, $71, $26, $23, $4D, $6E, $23, $4F] }
  emit SpcNotes, { events = [$71, $44, $CB] }
  emit SpcLoopEnd
  emit SpcLoopStart, { count = $03 }
  emit SpcOctave, { octave = $06 }
  emit SpcNotes, { events = [$31] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$80] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$9B, $53, $17, $31] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$80] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$9B] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$62] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$17] }
  emit SpcLoopEnd
  emit SpcLoopStart, { count = $01 }
  emit SpcOctave, { octave = $07 }
  emit SpcNotes, { events = [$23, $4D, $6E, $23, $4D, $71, $26, $23, $4D, $6E, $23, $4F] }
  emit SpcNotes, { events = [$71, $44, $CB] }
  emit SpcLoopEnd
  emit SpcLoopEnd
  emit SpcChannelVolume, { volume = $64 }
  emit SpcInstrument, { slot = $24 }
  emit SpcOctave, { octave = $06 }
  emit SpcPan, { pan = $90 }
  emit SpcLoopStart, { count = $01 }
  emit SpcNotes, { events = [$23, $4D, $6E, $23, $4D, $71, $26, $23, $4D, $6E, $23, $4F] }
  emit SpcNotes, { events = [$71, $44, $CB] }
  emit SpcLoopEnd
  emit SpcJump, { target = (Song_IntoTheThickOfIt_Phrase06 & $FFFF) }

Song_IntoTheThickOfIt_Channel7:
  emit SpcPitchModulationOn
  emit SpcPan, { pan = $58 }
  emit SpcChannelVolume, { volume = $64 }
  emit SpcInstrument, { slot = $20 }
  emit SpcNotes, { events = [$D1, $CB] }
  emit SpcOctave, { octave = $07 }
  emit SpcNotes, { events = [$05, $C8, $08] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$AA, $CB] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$05, $C8, $08] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$AA, $CB] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$05, $C8, $08] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$AA, $CB] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$05, $C8, $08] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$AA] }

Song_IntoTheThickOfIt_Phrase07:
  emit SpcLoopStart, { count = $01 }
  emit SpcChannelVolume, { volume = $5F }
  emit SpcInstrument, { slot = $20 }
  emit SpcPan, { pan = $56 }
  emit SpcLoopStart, { count = $03 }
  emit SpcOctave, { octave = $06 }
  emit SpcNotes, { events = [$22] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$71] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$8C, $44, $08, $22] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$71] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$8C] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$53] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$08] }
  emit SpcLoopEnd
  emit SpcLoopStart, { count = $01 }
  emit SpcOctave, { octave = $06 }
  emit SpcNotes, { events = [$7C, $5E, $CB, $62, $7C, $5E, $53, $62, $7C, $5E, $CB, $62] }
  emit SpcNotes, { events = [$7C, $5F] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$62] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$53, $62] }
  emit SpcLoopEnd
  emit SpcLoopStart, { count = $03 }
  emit SpcOctave, { octave = $06 }
  emit SpcNotes, { events = [$22] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$71] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$8C, $44, $08, $22] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$71] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$8C] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$53] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$08] }
  emit SpcLoopEnd
  emit SpcLoopEnd
  emit SpcChannelVolume, { volume = $64 }
  emit SpcInstrument, { slot = $24 }
  emit SpcOctave, { octave = $05 }
  emit SpcPan, { pan = $76 }
  emit SpcLoopStart, { count = $03 }
  emit SpcNotes, { events = [$22] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$71] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$8C, $44, $08, $22] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$71] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$8C] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$53] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$08] }
  emit SpcLoopEnd
  emit SpcJump, { target = (Song_IntoTheThickOfIt_Phrase07 & $FFFF) }

Song_IntoTheThickOfIt_Channel8:
  emit SpcPitchModulationOn
  emit SpcPan, { pan = $5A }
  emit SpcChannelVolume, { volume = $64 }
  emit SpcInstrument, { slot = $20 }
  emit SpcNotes, { events = [$D1] }
  emit SpcOctave, { octave = $07 }
  emit SpcNotes, { events = [$22, $22, $C8, $22, $22, $CB, $26, $22, $22, $C8, $22, $22] }
  emit SpcNotes, { events = [$C8] }

Song_IntoTheThickOfIt_Phrase08:
  emit SpcLoopStart, { count = $01 }
  emit SpcChannelVolume, { volume = $5F }
  emit SpcInstrument, { slot = $20 }
  emit SpcPan, { pan = $59 }
  emit SpcLoopStart, { count = $01 }
  emit SpcOctave, { octave = $06 }
  emit SpcNotes, { events = [$6D, $4F, $CB, $53, $6D, $4F, $44, $53, $6D, $4F, $CB, $53] }
  emit SpcNotes, { events = [$6D, $50] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$53] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$44, $53] }
  emit SpcLoopEnd
  emit SpcLoopStart, { count = $01 }
  emit SpcOctave, { octave = $07 }
  emit SpcNotes, { events = [$32, $5C, $7D, $32, $5C, $80, $35, $32, $5C, $7D, $32, $5E] }
  emit SpcNotes, { events = [$80, $53, $CB] }
  emit SpcLoopEnd
  emit SpcLoopStart, { count = $01 }
  emit SpcOctave, { octave = $06 }
  emit SpcNotes, { events = [$6D, $4F, $CB, $53, $6D, $4F, $44, $53, $6D, $4F, $CB, $53] }
  emit SpcNotes, { events = [$6D, $50] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$53] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$44, $53] }
  emit SpcLoopEnd
  emit SpcLoopEnd
  emit SpcChannelVolume, { volume = $64 }
  emit SpcInstrument, { slot = $24 }
  emit SpcOctave, { octave = $06 }
  emit SpcPan, { pan = $50 }
  emit SpcLoopStart, { count = $01 }
  emit SpcNotes, { events = [$6D, $4F, $CB, $53, $6D, $4F, $44, $53, $6D, $4F, $CB, $53] }
  emit SpcNotes, { events = [$6D, $50] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$53] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$44, $53] }
  emit SpcLoopEnd
  emit SpcJump, { target = (Song_IntoTheThickOfIt_Phrase08 & $FFFF) }

Song_IntoTheThickOfIt_End:
