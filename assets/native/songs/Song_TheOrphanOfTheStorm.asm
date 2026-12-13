; SONG-14 - The Orphan of the Storm / Calm Before the Storm.
  emit SpcSongHeader, {
    payload_bytes = Song_TheOrphanOfTheStorm_End - Song_TheOrphanOfTheStorm - 2,
    pointer_origin = (Song_TheOrphanOfTheStorm_Channel1 & $FFFF),
    channel_starts = [
      (Song_TheOrphanOfTheStorm_Channel1 & $FFFF), (Song_TheOrphanOfTheStorm_Channel2 & $FFFF),
      (Song_TheOrphanOfTheStorm_Channel3 & $FFFF), (Song_TheOrphanOfTheStorm_Channel4 & $FFFF),
      (Song_TheOrphanOfTheStorm_Channel5 & $FFFF), (Song_TheOrphanOfTheStorm_Channel6 & $FFFF),
      (Song_TheOrphanOfTheStorm_Channel7 & $FFFF), (Song_TheOrphanOfTheStorm_Channel8 & $FFFF)
    ],
    channel_end = (Song_TheOrphanOfTheStorm_End & $FFFF)
  }

Song_TheOrphanOfTheStorm_Channel1:
  emit SpcTempo, { tempo = $6E }
  emit SpcNotes, { events = [$D1] }
  emit SpcGlobalVolume, { volume = $A5 }

Song_TheOrphanOfTheStorm_Phrase01:
  emit SpcLoopStart, { count = $01 }
  emit SpcPan, { pan = $80 }
  emit SpcChannelVolume, { volume = $A0 }
  emit SpcInstrument, { slot = $24 }
  emit SpcLoopStart, { count = $01 }
  emit SpcLoopStart, { count = $02 }
  emit SpcOctave, { octave = $05 }
  emit SpcNotes, { events = [$91, $C8, $CD, $91, $91, $91, $CD, $91, $C8, $CD] }
  emit SpcLoopEnd
  emit SpcNotes, { events = [$91, $C8, $CD, $91, $91, $91, $CD, $91, $CA, $91, $CD] }
  emit SpcLoopEnd
  emit SpcChannelVolume, { volume = $69 }
  emit SpcInstrument, { slot = $20 }
  emit SpcPan, { pan = $AD }
  emit SpcPitchModulationOn
  emit SpcNotes, { events = [$2E, $54, $36, $27, $2F, $33, $33, $7E, $6A, $81, $72, $54] }
  emit SpcNotes, { events = [$6A, $C8] }
  emit SpcChannelVolume, { volume = $A0 }
  emit SpcInstrument, { slot = $24 }
  emit SpcPan, { pan = $80 }
  emit SpcPitchModulationOff
  emit SpcLoopStart, { count = $02 }
  emit SpcNotes, { events = [$91, $C8, $CD, $91, $91, $91, $CD, $91, $C8, $CD] }
  emit SpcLoopEnd
  emit SpcNotes, { events = [$91, $C8, $CD, $91, $91, $91, $CD, $91, $CA, $91, $CD] }
  emit SpcLoopEnd
  emit SpcNotes, { events = [$71, $C4, $CB, $C3, $71, $C4, $CB, $71, $C4, $CB, $71, $C4] }
  emit SpcNotes, { events = [$CB, $71, $C4, $CB, $71, $C7, $71, $C7, $71, $C7, $71, $CB] }
  emit SpcNotes, { events = [$71, $CB] }
  emit SpcLoopStart, { count = $02 }
  emit SpcNotes, { events = [$8F, $CB, $72, $72, $72, $8F, $C7] }
  emit SpcLoopEnd
  emit SpcNotes, { events = [$8F, $CB, $72, $72, $72, $8F, $CB, $90, $CC, $90, $8F, $CB] }
  emit SpcNotes, { events = [$72, $72, $72, $8F, $C7, $8F, $CB, $72, $72, $72, $8F, $C7] }
  emit SpcNotes, { events = [$8F, $C7, $8F, $C7, $8F, $CB, $72, $72, $72, $8F, $C7, $8F] }
  emit SpcNotes, { events = [$C7, $90, $CC, $72, $CC, $90, $CC, $8F, $C7, $8F, $C7, $8F] }
  emit SpcNotes, { events = [$C7, $8F, $C7, $8F, $CB, $72, $72, $72, $8F, $CB, $72, $72] }
  emit SpcNotes, { events = [$72, $91, $C8, $CD, $91, $91, $91, $CD, $91, $C8, $CD, $91] }
  emit SpcNotes, { events = [$C8, $CD, $91, $91, $91, $CD, $91, $C8, $CD] }
  emit SpcJump, { target = (Song_TheOrphanOfTheStorm_Phrase01 & $FFFF) }

Song_TheOrphanOfTheStorm_Channel2:
  emit SpcNotes, { events = [$D1] }
  emit SpcPan, { pan = $80 }
  emit SpcChannelVolume, { volume = $B4 }

Song_TheOrphanOfTheStorm_Phrase02:
  emit SpcLoopStart, { count = $01 }
  emit SpcLoopStart, { count = $03 }
  emit SpcOctave, { octave = $05 }
  emit SpcInstrument, { slot = $29 }
  emit SpcNotes, { events = [$A9] }
  emit SpcInstrument, { slot = $26 }
  emit SpcNotes, { events = [$91, $91, $8F, $8B, $8B, $91, $91, $8F, $8C, $91, $CD] }
  emit SpcLoopEnd
  emit SpcNotes, { events = [$C3, $C3, $C3, $C3] }
  emit SpcLoopStart, { count = $01 }
  emit SpcInstrument, { slot = $29 }
  emit SpcNotes, { events = [$A9] }
  emit SpcInstrument, { slot = $26 }
  emit SpcNotes, { events = [$91, $91, $8F, $8B, $8B, $91, $91, $8F, $8C, $91, $CD] }
  emit SpcLoopEnd
  emit SpcLoopEnd
  emit SpcInstrument, { slot = $29 }
  emit SpcNotes, { events = [$A7, $BE, $C7, $CD, $C3] }
  emit SpcChannelVolume, { volume = $78 }
  emit SpcInstrument, { slot = $25 }
  emit SpcOctaveIncrement
  emit SpcLoopStart, { count = $01 }
  emit SpcNotes, { events = [$90, $C9, $90, $90, $90, $90, $C9, $90, $90, $90, $90, $C9] }
  emit SpcNotes, { events = [$90, $90, $90, $90, $CC, $90, $CC, $94, $94, $94, $94, $94] }
  emit SpcNotes, { events = [$94, $94, $94] }
  emit SpcLoopEnd
  emit SpcNotes, { events = [$90, $C9, $90, $90, $90, $90, $C9, $90, $90, $90, $90, $C9] }
  emit SpcNotes, { events = [$90, $90, $90, $90, $C9] }
  emit SpcChannelVolume, { volume = $B4 }
  emit SpcInstrument, { slot = $26 }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$AD, $CB] }
  emit SpcInstrument, { slot = $29 }
  emit SpcNotes, { events = [$AA, $BE, $CA] }
  emit SpcInstrument, { slot = $26 }
  emit SpcNotes, { events = [$8F, $CB] }
  emit SpcChannelVolume, { volume = $78 }
  emit SpcInstrument, { slot = $25 }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$90, $90, $90] }
  emit SpcChannelVolume, { volume = $B4 }
  emit SpcInstrument, { slot = $29 }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$AA, $BE, $CA] }
  emit SpcInstrument, { slot = $26 }
  emit SpcNotes, { events = [$8F, $CB] }
  emit SpcChannelVolume, { volume = $78 }
  emit SpcInstrument, { slot = $25 }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$90, $90, $90] }
  emit SpcChannelVolume, { volume = $B4 }
  emit SpcInstrument, { slot = $29 }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$AA, $BE, $CA] }
  emit SpcInstrument, { slot = $26 }
  emit SpcNotes, { events = [$8F, $CB] }
  emit SpcChannelVolume, { volume = $78 }
  emit SpcInstrument, { slot = $25 }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$90, $90, $90] }
  emit SpcChannelVolume, { volume = $B4 }
  emit SpcInstrument, { slot = $29 }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$AA, $BE, $CA] }
  emit SpcInstrument, { slot = $26 }
  emit SpcNotes, { events = [$8F, $CB, $90, $90, $90] }
  emit SpcInstrument, { slot = $29 }
  emit SpcNotes, { events = [$AA, $BE, $CA] }
  emit SpcInstrument, { slot = $26 }
  emit SpcNotes, { events = [$8F, $CB] }
  emit SpcChannelVolume, { volume = $78 }
  emit SpcInstrument, { slot = $25 }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$90, $90, $90] }
  emit SpcChannelVolume, { volume = $B4 }
  emit SpcInstrument, { slot = $29 }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$AA, $BE, $CA] }
  emit SpcInstrument, { slot = $26 }
  emit SpcNotes, { events = [$8F, $CB] }
  emit SpcChannelVolume, { volume = $78 }
  emit SpcInstrument, { slot = $25 }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$90, $90, $90] }
  emit SpcChannelVolume, { volume = $B4 }
  emit SpcInstrument, { slot = $29 }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$AA, $BE, $CA, $AA, $BE, $CA] }
  emit SpcInstrument, { slot = $29 }
  emit SpcNotes, { events = [$AA, $BE, $CA] }
  emit SpcInstrument, { slot = $26 }
  emit SpcNotes, { events = [$8F, $CB, $90, $90, $90] }
  emit SpcInstrument, { slot = $29 }
  emit SpcNotes, { events = [$AA, $BE, $CA] }
  emit SpcInstrument, { slot = $26 }
  emit SpcNotes, { events = [$90, $C8, $8D] }
  emit SpcInstrument, { slot = $29 }
  emit SpcNotes, { events = [$AA, $BE, $CA] }
  emit SpcInstrument, { slot = $26 }
  emit SpcNotes, { events = [$8F, $C7] }
  emit SpcInstrument, { slot = $29 }
  emit SpcNotes, { events = [$AA, $BE, $CA] }
  emit SpcInstrument, { slot = $26 }
  emit SpcNotes, { events = [$8F, $C7] }
  emit SpcInstrument, { slot = $29 }
  emit SpcNotes, { events = [$AA, $BE, $CA] }
  emit SpcInstrument, { slot = $26 }
  emit SpcNotes, { events = [$8F, $CB, $90, $90, $90] }
  emit SpcInstrument, { slot = $29 }
  emit SpcNotes, { events = [$A9] }
  emit SpcInstrument, { slot = $26 }
  emit SpcNotes, { events = [$91, $91, $8F, $8B, $8C, $91, $91, $91, $91, $8F, $8C, $8F] }
  emit SpcJump, { target = (Song_TheOrphanOfTheStorm_Phrase02 & $FFFF) }

Song_TheOrphanOfTheStorm_Channel3:
  emit SpcNotes, { events = [$D1] }
  emit SpcPan, { pan = $80 }

Song_TheOrphanOfTheStorm_Phrase03:
  emit SpcLoopStart, { count = $01 }
  emit SpcChannelVolume, { volume = $A0 }
  emit SpcInstrument, { slot = $28 }
  emit SpcOctave, { octave = $06 }
  emit SpcNotes, { events = [$08, $C8, $0A, $0A, $08, $08, $C8] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$9E, $C8, $A0, $A0, $9E, $9E, $CB, $A0, $CD] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$08, $C8, $0A, $0A, $08, $08, $C8] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$53, $C8, $55, $55, $53, $53, $CB, $53] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$08, $C8, $0A, $0A, $08, $08, $C8] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$9E, $C8, $A0, $A0, $9E, $9E, $CB] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$26, $35, $C8, $37, $37, $35, $35, $C8, $35, $C8, $37, $37] }
  emit SpcNotes, { events = [$35, $35, $CB, $35] }
  emit SpcChannelVolume, { volume = $73 }
  emit SpcInstrument, { slot = $27 }
  emit SpcADSRSustainRate, { value = $09 }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$4C, $71, $80, $97, $50, $2E, $53, $62, $6B, $02] }
  emit SpcReloadInstrumentADSR
  emit SpcChannelVolume, { volume = $A0 }
  emit SpcInstrument, { slot = $28 }
  emit SpcNotes, { events = [$80, $C8, $82, $82, $80, $80, $C8, $9E, $C8, $A0, $A0, $9E] }
  emit SpcNotes, { events = [$9E, $CB, $9E] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$08, $C8, $0A, $0A, $08, $08, $C8, $08, $C8, $0A, $0A, $08] }
  emit SpcNotes, { events = [$08, $CB, $08] }
  emit SpcLoopEnd
  emit SpcNotes, { events = [$C3, $C3, $C3, $C3, $C3, $C3, $72, $C9, $09, $C9, $72, $C9] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$09] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$72, $54, $09, $C9] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$72, $C9, $05, $BE, $BF, $CB, $D0, $81, $C9, $81, $81, $81] }
  emit SpcNotes, { events = [$7E, $7E, $7E, $9F, $C9, $9F, $9F, $9F, $9C, $9C, $9C] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$09, $C9, $09, $09, $09] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$AE, $C9, $AE, $AE, $AE, $9F, $C9, $9F, $9F, $9F, $8D, $8D] }
  emit SpcNotes, { events = [$8D, $81, $C9, $81, $81, $81, $7E, $7E, $7E, $9F, $C9, $9F] }
  emit SpcNotes, { events = [$9F, $9F, $9C, $51, $9C, $81, $C9, $81, $36, $81, $72, $C9] }
  emit SpcNotes, { events = [$72, $9F] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$09, $18, $C9, $18, $36, $18, $08, $CB] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$71, $CB] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$15, $CC, $18, $36, $54, $33, $9F, $CC] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$36, $CC] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$7E, $CC, $81] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$36] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$72, $51, $09, $CC] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$54, $CC, $9F, $C9, $9F, $9F, $9F, $9F, $C9, $9F, $9F, $81] }
  emit SpcNotes, { events = [$63, $C9, $63, $63, $63, $63, $C9, $63, $81, $36, $54, $C9] }
  emit SpcNotes, { events = [$54, $54, $54, $54, $C9, $54, $9F] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$09, $54, $C9, $54, $54, $54, $54, $C9, $54, $09] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$9F] }
  emit SpcJump, { target = (Song_TheOrphanOfTheStorm_Phrase03 & $FFFF) }

Song_TheOrphanOfTheStorm_Channel4:
  emit SpcNotes, { events = [$D0] }

Song_TheOrphanOfTheStorm_Phrase04:
  emit SpcLoopStart, { count = $01 }
  emit SpcPitchModulationOn
  emit SpcChannelVolume, { volume = $69 }
  emit SpcInstrument, { slot = $20 }
  emit SpcPan, { pan = $AD }
  emit SpcOctave, { octave = $06 }
  emit SpcNotes, { events = [$05, $53, $71, $41, $05, $50, $41, $23] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$9B] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$06, $24, $06] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$6B, $B5, $6E] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$05, $53, $71, $41, $05, $50, $41, $23, $9B] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$00, $B5] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$23] }
  emit SpcOctaveDecrement
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$78, $7A, $7E, $7E, $9C] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$00] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$97] }
  emit SpcOctaveIncrement
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$6E, $4F, $04, $32, $4F, $22] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$9B] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$00, $B5, $BC, $CB] }
  emit SpcLoopEnd
  emit SpcLoopStart, { count = $01 }
  emit SpcPan, { pan = $80 }
  emit SpcNotes, { events = [$32, $CB, $37, $37, $2F, $BA, $CC, $36, $54, $27, $33, $33] }
  emit SpcNotes, { events = [$51, $72, $CC, $54, $6B, $81, $72, $54, $72, $CC, $72, $6B] }
  emit SpcNotes, { events = [$C8] }
  emit SpcLoopEnd
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$2D, $4B, $69, $B4, $2D, $4C, $54, $36, $54, $7D, $81, $72] }
  emit SpcNotes, { events = [$81, $6E, $72, $CC, $09, $9B] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$18] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$9F, $CC] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$41, $CB, $08, $7A, $6D, $53, $32, $7D, $05] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$7D] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$17, $35, $08] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$80] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$13, $0A] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$AF, $9B] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$14, $5F, $9B] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$01, $BC] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$A0, $73, $87] }
  emit SpcJump, { target = (Song_TheOrphanOfTheStorm_Phrase04 & $FFFF) }

Song_TheOrphanOfTheStorm_Channel5:
  emit SpcNotes, { events = [$D1] }
  emit SpcPan, { pan = $53 }
  emit SpcPitchModulationOn

Song_TheOrphanOfTheStorm_Phrase05:
  emit SpcLoopStart, { count = $01 }
  emit SpcChannelVolume, { volume = $78 }
  emit SpcInstrument, { slot = $21 }
  emit SpcOctave, { octave = $05 }
  emit SpcNotes, { events = [$05, $53, $71, $41, $05, $50, $41, $23] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$9B] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$42, $51, $42, $02] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$4D, $53, $71, $8F, $53] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$05, $53, $71, $41, $05, $50, $41, $23, $9B] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$00, $B5] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$AF] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0A, $19, $28, $2F, $02, $B5, $05] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$9C] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$06] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$9C, $6B, $B5, $6E, $4F, $04, $32, $4F, $22] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$9B] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$00, $B5, $BC, $CB] }
  emit SpcLoopEnd
  emit SpcChannelVolume, { volume = $69 }
  emit SpcInstrument, { slot = $20 }
  emit SpcPan, { pan = $80 }
  emit SpcOctaveIncrement
  emit SpcLoopStart, { count = $01 }
  emit SpcNotes, { events = [$05, $CB, $0A, $0A, $02, $BA, $CC, $09, $09, $09, $06, $06] }
  emit SpcNotes, { events = [$06, $45, $CC, $27, $3E, $54, $45, $27, $45, $CC, $45, $3E] }
  emit SpcNotes, { events = [$C8] }
  emit SpcLoopEnd
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$00, $1E, $2D, $B4, $00, $1F, $27, $09, $27, $50, $54, $36] }
  emit SpcNotes, { events = [$54, $32, $36, $36] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$81] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$5E, $BF] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$54, $05, $CB] }
  emit SpcChannelVolume, { volume = $78 }
  emit SpcInstrument, { slot = $21 }
  emit SpcPan, { pan = $53 }
  emit SpcNotes, { events = [$08, $4D, $31, $17, $05, $32] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$7D, $50, $9E, $B1] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0A, $C0] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$80, $53, $9B, $A0, $91, $82, $73, $5F, $9B] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$14, $32, $4C, $BC, $55, $37, $4C] }
  emit SpcOctaveDecrement
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$65, $74, $83, $92, $A1, $B0] }
  emit SpcJump, { target = (Song_TheOrphanOfTheStorm_Phrase05 & $FFFF) }

Song_TheOrphanOfTheStorm_Channel6:
  emit SpcNotes, { events = [$D0] }
  emit SpcPan, { pan = $80 }
  emit SpcPitchModulationOn

Song_TheOrphanOfTheStorm_Phrase06:
  emit SpcLoopStart, { count = $01 }
  emit SpcChannelVolume, { volume = $46 }
  emit SpcInstrument, { slot = $22 }
  emit SpcOctave, { octave = $05 }
  emit SpcNotes, { events = [$0A, $C8, $CD, $28, $0A, $26, $0A, $CA, $0A, $CD] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$A0, $C8, $CD, $A0, $91, $9E, $91, $CA, $55, $CD] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0A, $C8, $CD, $28, $0A, $26, $0A, $CA, $0A, $CD, $91, $C8] }
  emit SpcNotes, { events = [$CD, $91, $73, $8F, $73, $CA, $55, $CD, $0A, $C8, $CD, $28] }
  emit SpcNotes, { events = [$0A, $26, $0A, $CA, $0A, $CD] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$A0, $C8, $CD, $A0, $91, $9E, $91, $CA] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$28, $CD, $37, $C8, $CD, $28, $37, $35, $55, $CA, $28, $CD] }
  emit SpcNotes, { events = [$37, $C8, $CD, $28, $37, $53, $37, $CA, $28, $CD] }
  emit SpcADSRAttack, { value = $06 }
  emit SpcVibrato, { parameters = [$02, $12, $C5] }
  emit SpcOctaveIncrement
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$2F, $02, $B5, $05] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$6F, $7E, $6F, $2F, $B5, $C8] }
  emit SpcReloadInstrumentADSR
  emit SpcVibratoOff
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$0A, $C8, $CD, $0A, $0A, $08, $0A, $CA, $0A, $CD, $28, $C8] }
  emit SpcNotes, { events = [$CD, $28, $28, $26, $28, $CA, $28, $CD, $0A, $C8, $CD, $0A] }
  emit SpcNotes, { events = [$0A, $53, $46, $CA, $28, $CD, $0A, $C8, $CD, $0A, $0A, $08] }
  emit SpcNotes, { events = [$0A, $CA, $0A, $CD] }
  emit SpcLoopEnd
  emit SpcChannelVolume, { volume = $69 }
  emit SpcInstrument, { slot = $20 }
  emit SpcLoopStart, { count = $01 }
  emit SpcOctave, { octave = $05 }
  emit SpcNotes, { events = [$7D, $CB, $82, $82, $7A, $BA, $CC, $81, $81, $81, $7E, $7E] }
  emit SpcNotes, { events = [$9C] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$09, $CC, $09, $02, $09, $09, $09, $09, $CC, $09, $02, $C8] }
  emit SpcLoopEnd
  emit SpcOctaveDecrement
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$78, $96] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$02] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$A7, $98, $89, $78, $96] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$11, $05, $09] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$72, $36] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$13, $BF, $54, $6E, $C8] }
  emit SpcChannelVolume, { volume = $46 }
  emit SpcInstrument, { slot = $22 }
  emit SpcNotes, { events = [$50, $54, $18, $54, $6E, $72, $36, $72, $81] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$09, $36, $81, $36] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$72, $53, $80, $35, $08, $10, $05] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$A6, $7D, $98, $8B, $71, $8C, $71, $53, $32, $50] }
  emit SpcJump, { target = (Song_TheOrphanOfTheStorm_Phrase06 & $FFFF) }

Song_TheOrphanOfTheStorm_Channel7:
  emit SpcNotes, { events = [$D1] }
  emit SpcPan, { pan = $80 }
  emit SpcPitchModulationOn

Song_TheOrphanOfTheStorm_Phrase07:
  emit SpcLoopStart, { count = $01 }
  emit SpcChannelVolume, { volume = $50 }
  emit SpcInstrument, { slot = $23 }
  emit SpcPan, { pan = $53 }
  emit SpcNotes, { events = [$C3, $C3, $C4] }
  emit SpcOctave, { octave = $05 }
  emit SpcNotes, { events = [$75, $84, $93, $A2] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0C, $2A, $48, $57, $73, $CA] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$75, $84, $93, $A2] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0C, $2A, $48, $57, $75, $93, $75, $93, $75, $93, $75, $93] }
  emit SpcNotes, { events = [$75, $93, $75, $93, $75, $93, $75, $93, $C3, $C3] }
  emit SpcChannelVolume, { volume = $50 }
  emit SpcInstrument, { slot = $2B }
  emit SpcPan, { pan = $AD }
  emit SpcNotes, { events = [$C8, $1A, $29, $38, $47, $56, $65, $72, $54, $72, $54, $36] }
  emit SpcNotes, { events = [$27, $36, $27, $36, $27, $09] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$9F] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$09] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$9F] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$09] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$9F, $90, $72] }
  emit SpcChannelVolume, { volume = $50 }
  emit SpcInstrument, { slot = $23 }
  emit SpcPan, { pan = $80 }
  emit SpcPitchSlide, { parameters = [$C0, $80] }
  emit SpcNotes, { events = [$82, $73, $55, $37, $0A, $37, $55, $73, $82, $73, $55, $37] }
  emit SpcNotes, { events = [$0A, $37, $55, $73, $82, $73, $55, $37, $0A, $37, $55, $73] }
  emit SpcNotes, { events = [$82, $73, $55, $37, $0A, $37, $55, $82, $73, $55, $28, $0A] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$73] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0A, $28, $55, $73, $55, $28, $0A] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$73] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0A, $28, $55, $73, $55, $28, $0A] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$73] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0A, $28, $55, $73, $55, $28, $0A] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$73] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0A, $28, $73] }
  emit SpcPitchSlideOff
  emit SpcNotes, { events = [$C3, $C3] }
  emit SpcChannelVolume, { volume = $AA }
  emit SpcInstrument, { slot = $2A }
  emit SpcPan, { pan = $9E }
  emit SpcNotes, { events = [$05] }
  emit SpcPan, { pan = $5B }
  emit SpcNotes, { events = [$6E] }
  emit SpcPan, { pan = $87 }
  emit SpcNotes, { events = [$5F] }
  emit SpcPan, { pan = $44 }
  emit SpcNotes, { events = [$23] }
  emit SpcPan, { pan = $BF }
  emit SpcNotes, { events = [$8C] }
  emit SpcPan, { pan = $71 }
  emit SpcNotes, { events = [$41] }
  emit SpcPan, { pan = $D8 }
  emit SpcNotes, { events = [$AA] }
  emit SpcPan, { pan = $53 }
  emit SpcNotes, { events = [$23] }
  emit SpcLoopEnd
  emit SpcNotes, { events = [$C3, $C3, $C3, $C3] }
  emit SpcChannelVolume, { volume = $50 }
  emit SpcInstrument, { slot = $2B }
  emit SpcPan, { pan = $AD }
  emit SpcNotes, { events = [$54, $9F] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$09, $54, $09] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$9F, $54, $9F] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$09, $54, $09] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$9F, $54, $9F] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$09, $54, $09] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$9F, $54, $9F] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$09, $54, $09] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$9F, $72] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$09, $54, $72, $54, $09] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$72] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$09, $54, $72, $54, $09] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$72] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$09, $54, $74, $65, $56, $47, $38, $29, $1A, $0B] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$B0, $A1, $92, $83, $74, $65, $56, $47, $38, $29] }
  emit SpcChannelVolume, { volume = $46 }
  emit SpcInstrument, { slot = $23 }
  emit SpcOctaveIncrement
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$05] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$9F, $81, $72, $51, $6F, $33, $54, $CC, $9F, $4D, $54, $36] }
  emit SpcNotes, { events = [$27, $05, $09, $27, $36, $50, $54, $27] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$9F, $72, $54, $9F, $6B] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$09, $36, $72] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$05, $09] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$9F, $81, $6F, $7E, $6F, $54, $CC, $9F, $4D, $54, $36, $54] }
  emit SpcNotes, { events = [$7D, $81, $54, $81, $9B] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$09] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$72, $09, $50] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$18] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$81] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$18, $05, $C8] }
  emit SpcChannelVolume, { volume = $50 }
  emit SpcInstrument, { slot = $2B }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$4D, $31, $17, $05, $32] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$7D, $50, $9E, $B1] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0A, $C0] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$80, $53, $9A, $80, $5F, $9B] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$14, $5F] }
  emit SpcChannelVolume, { volume = $50 }
  emit SpcInstrument, { slot = $23 }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$55, $A0] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0A, $37, $55] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$A0] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0A, $55] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0A] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$91, $55, $0A, $91, $55, $0A] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$91, $55, $A0] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0A, $37, $55] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$A0] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0A, $55] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0A] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$91, $55, $0A] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$55, $0A] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$A0, $55] }
  emit SpcJump, { target = (Song_TheOrphanOfTheStorm_Phrase07 & $FFFF) }

Song_TheOrphanOfTheStorm_Channel8:
  emit SpcNotes, { events = [$D1] }
  emit SpcPan, { pan = $80 }
  emit SpcPitchModulationOn

Song_TheOrphanOfTheStorm_Phrase08:
  emit SpcLoopStart, { count = $01 }
  emit SpcChannelVolume, { volume = $46 }
  emit SpcInstrument, { slot = $22 }
  emit SpcOctave, { octave = $04 }
  emit SpcNotes, { events = [$73, $C8, $CD, $73, $73, $71, $73, $CA, $73, $CD, $55, $C8] }
  emit SpcNotes, { events = [$CD, $55, $55, $53, $55, $CA, $28, $CD, $73, $C8, $CD, $73] }
  emit SpcNotes, { events = [$73, $71, $73, $CA, $73, $CD] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$55, $C8, $CD, $55, $46, $53, $46, $CA, $28, $CD] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$73, $C8, $CD, $73, $73, $71, $73, $CA, $73, $CD, $55, $C8] }
  emit SpcNotes, { events = [$CD, $55, $55, $53, $55, $CA, $73, $CD, $A0, $C8, $CD, $91] }
  emit SpcNotes, { events = [$A0, $9E, $A0, $CA, $A0, $CD, $A0, $C8, $CD, $91, $A0, $9E] }
  emit SpcNotes, { events = [$A0, $CA, $A0, $CD] }
  emit SpcChannelVolume, { volume = $46 }
  emit SpcInstrument, { slot = $2C }
  emit SpcOctaveIncrement
  emit SpcOctaveIncrement
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$2F, $02, $B5, $05] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$9C] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$06] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$9C, $6B, $B5, $C8] }
  emit SpcChannelVolume, { volume = $46 }
  emit SpcInstrument, { slot = $22 }
  emit SpcOctaveDecrement
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$82, $C8, $CD, $82, $37, $80, $37, $CA, $37, $CD, $A0, $C8] }
  emit SpcNotes, { events = [$CD, $A0, $55, $9E, $55, $CA, $A0, $CD, $73, $C8, $CD, $73] }
  emit SpcNotes, { events = [$73, $8F, $73, $CA, $73, $CD, $73, $C8, $CD, $73, $73, $71] }
  emit SpcNotes, { events = [$46, $CA, $46, $CD] }
  emit SpcLoopEnd
  emit SpcNotes, { events = [$C3, $C3, $C3] }
  emit SpcChannelVolume, { volume = $46 }
  emit SpcInstrument, { slot = $2C }
  emit SpcNotes, { events = [$C5] }
  emit SpcOctaveIncrement
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$29, $38, $47, $56, $65, $74, $56, $65, $74, $83, $92, $A1] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$05] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$50, $6E, $05] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$05] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$50, $6E, $05] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$05] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$50, $6E, $05] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$05] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$50, $6E, $05] }
  emit SpcChannelVolume, { volume = $46 }
  emit SpcInstrument, { slot = $23 }
  emit SpcPan, { pan = $53 }
  emit SpcNotes, { events = [$05] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$9F, $81, $72, $51, $6F, $33, $54, $CC, $9F, $4D, $54, $36] }
  emit SpcNotes, { events = [$27, $05, $09, $27, $36, $50, $54, $27] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$9F, $72, $54, $9F, $6B] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$09, $36, $72] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$05, $09] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$9F, $81, $6F, $7E, $6F, $54, $CC, $9F, $4D, $54, $36, $54] }
  emit SpcNotes, { events = [$7D, $81, $54, $81, $9B] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$09] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$72, $09, $50] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$18] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$81] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$18, $05, $C8] }
  emit SpcChannelVolume, { volume = $46 }
  emit SpcInstrument, { slot = $22 }
  emit SpcPan, { pan = $80 }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$14, $18] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$81] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$18, $32, $36] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$9F] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$36, $05] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$9B, $7D, $6E, $7D, $53, $71, $7D, $6E, $5F, $35, $53, $5F] }
  emit SpcNotes, { events = [$32, $4D, $4F, $53, $50, $35, $26, $05, $23] }
  emit SpcJump, { target = (Song_TheOrphanOfTheStorm_Phrase08 & $FFFF) }

Song_TheOrphanOfTheStorm_End:
