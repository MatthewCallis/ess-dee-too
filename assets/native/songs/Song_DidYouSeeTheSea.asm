; SONG-10 - Did You See the Sea? / Did You See the Ocean?.
  emit SpcSongHeader, {
    payload_bytes = Song_DidYouSeeTheSea_End - Song_DidYouSeeTheSea - 2,
    pointer_origin = (Song_DidYouSeeTheSea_Channel1 & $FFFF),
    channel_starts = [
      (Song_DidYouSeeTheSea_Channel1 & $FFFF), (Song_DidYouSeeTheSea_Channel2 & $FFFF),
      (Song_DidYouSeeTheSea_Channel3 & $FFFF), (Song_DidYouSeeTheSea_Channel4 & $FFFF),
      (Song_DidYouSeeTheSea_Channel5 & $FFFF), (Song_DidYouSeeTheSea_Channel6 & $FFFF),
      (Song_DidYouSeeTheSea_Channel7 & $FFFF), (Song_DidYouSeeTheSea_Channel8 & $FFFF)
    ],
    channel_end = (Song_DidYouSeeTheSea_End & $FFFF)
  }

Song_DidYouSeeTheSea_Channel1:
  emit SpcTempo, { tempo = $82 }
  emit SpcGlobalVolume, { volume = $91 }
  emit SpcFF88Parameter, { value = $21 }
  emit SpcPitchModulationOn
  emit SpcNotes, { events = [$D1] }
  emit SpcPan, { pan = $D0 }
  emit SpcChannelVolume, { volume = $64 }
  emit SpcInstrument, { slot = $23 }
  emit SpcLoopStart, { count = $03 }
  emit SpcOctave, { octave = $06 }
  emit SpcNotes, { events = [$22, $4F, $44, $08] }
  emit SpcLoopEnd

Song_DidYouSeeTheSea_Phrase01:
  emit SpcResetPassCount
  emit SpcLoopStart, { count = $01 }
  emit SpcPan, { pan = $B0 }
  emit SpcChannelVolume, { volume = $64 }
  emit SpcInstrument, { slot = $23 }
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
  emit SpcBranchOnPassCount, { pass = $01, target = (Song_DidYouSeeTheSea_Phrase02 & $FFFF) }
  emit SpcLoopStart, { count = $0B }
  emit SpcNotes, { events = [$C3] }
  emit SpcLoopEnd
  emit SpcNotes, { events = [$C5] }
  emit SpcJump, { target = (Song_DidYouSeeTheSea_Phrase01 & $FFFF) }

Song_DidYouSeeTheSea_Phrase02:
  emit SpcPan, { pan = $D0 }
  emit SpcChannelVolume, { volume = $64 }
  emit SpcInstrument, { slot = $23 }
  emit SpcLoopStart, { count = $03 }
  emit SpcOctave, { octave = $06 }
  emit SpcNotes, { events = [$22, $4F, $44, $08] }
  emit SpcLoopEnd
  emit SpcLoopEnd

Song_DidYouSeeTheSea_Channel2:
  emit SpcPitchModulationOn
  emit SpcNotes, { events = [$D0] }
  emit SpcPan, { pan = $B0 }
  emit SpcChannelVolume, { volume = $64 }
  emit SpcInstrument, { slot = $23 }
  emit SpcLoopStart, { count = $03 }
  emit SpcOctave, { octave = $06 }
  emit SpcNotes, { events = [$6D, $CB, $8C, $CB, $53] }
  emit SpcLoopEnd

Song_DidYouSeeTheSea_Phrase03:
  emit SpcResetPassCount
  emit SpcLoopStart, { count = $01 }
  emit SpcPan, { pan = $90 }
  emit SpcChannelVolume, { volume = $64 }
  emit SpcInstrument, { slot = $23 }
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
  emit SpcBranchOnPassCount, { pass = $01, target = (Song_DidYouSeeTheSea_Phrase04 & $FFFF) }
  emit SpcLoopStart, { count = $0B }
  emit SpcNotes, { events = [$C3] }
  emit SpcLoopEnd
  emit SpcNotes, { events = [$C5] }
  emit SpcJump, { target = (Song_DidYouSeeTheSea_Phrase03 & $FFFF) }

Song_DidYouSeeTheSea_Phrase04:
  emit SpcPan, { pan = $B0 }
  emit SpcChannelVolume, { volume = $64 }
  emit SpcInstrument, { slot = $23 }
  emit SpcLoopStart, { count = $03 }
  emit SpcOctave, { octave = $06 }
  emit SpcNotes, { events = [$6D, $CB, $8C, $CB, $53] }
  emit SpcLoopEnd
  emit SpcLoopEnd

Song_DidYouSeeTheSea_Channel3:
  emit SpcPitchModulationOn
  emit SpcNotes, { events = [$D1] }
  emit SpcPan, { pan = $90 }
  emit SpcChannelVolume, { volume = $64 }
  emit SpcInstrument, { slot = $23 }
  emit SpcLoopStart, { count = $03 }
  emit SpcNotes, { events = [$CB] }
  emit SpcOctave, { octave = $07 }
  emit SpcNotes, { events = [$05, $C8, $08] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$AA] }
  emit SpcLoopEnd

Song_DidYouSeeTheSea_Phrase05:
  emit SpcResetPassCount
  emit SpcLoopStart, { count = $01 }
  emit SpcPan, { pan = $70 }
  emit SpcChannelVolume, { volume = $64 }
  emit SpcInstrument, { slot = $23 }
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
  emit SpcBranchOnPassCount, { pass = $01, target = (Song_DidYouSeeTheSea_Phrase06 & $FFFF) }
  emit SpcLoopStart, { count = $0B }
  emit SpcNotes, { events = [$C3] }
  emit SpcLoopEnd
  emit SpcNotes, { events = [$C5] }
  emit SpcJump, { target = (Song_DidYouSeeTheSea_Phrase05 & $FFFF) }

Song_DidYouSeeTheSea_Phrase06:
  emit SpcPan, { pan = $90 }
  emit SpcChannelVolume, { volume = $64 }
  emit SpcInstrument, { slot = $23 }
  emit SpcLoopStart, { count = $03 }
  emit SpcNotes, { events = [$CB] }
  emit SpcOctave, { octave = $07 }
  emit SpcNotes, { events = [$05, $C8, $08] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$AA] }
  emit SpcLoopEnd
  emit SpcLoopEnd

Song_DidYouSeeTheSea_Channel4:
  emit SpcPitchModulationOn
  emit SpcNotes, { events = [$D1] }
  emit SpcPan, { pan = $70 }
  emit SpcChannelVolume, { volume = $64 }
  emit SpcInstrument, { slot = $23 }
  emit SpcOctave, { octave = $07 }
  emit SpcNotes, { events = [$22, $22, $C8, $22, $22, $CB, $26, $22, $22, $C8, $22, $22] }
  emit SpcNotes, { events = [$C8] }

Song_DidYouSeeTheSea_Phrase07:
  emit SpcResetPassCount
  emit SpcLoopStart, { count = $01 }
  emit SpcPan, { pan = $50 }
  emit SpcChannelVolume, { volume = $64 }
  emit SpcInstrument, { slot = $23 }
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
  emit SpcBranchOnPassCount, { pass = $01, target = (Song_DidYouSeeTheSea_Phrase08 & $FFFF) }
  emit SpcNotes, { events = [$C3, $C3, $C3, $C3] }
  emit SpcChannelVolume, { volume = $64 }
  emit SpcInstrument, { slot = $25 }
  emit SpcLoopStart, { count = $01 }
  emit SpcNotes, { events = [$C8] }
  emit SpcOctave, { octave = $07 }
  emit SpcNotes, { events = [$73, $19] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$AF, $64, $C5, $C8] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$73, $19] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$AF, $64] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$64, $19] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$AF, $64, $C8, $C8] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$73, $19] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$AF, $64, $C5, $C8] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$73, $19] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$AF, $64] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$64, $19] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$AF, $64] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$55, $19] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$AF, $64] }
  emit SpcLoopEnd
  emit SpcNotes, { events = [$C5] }
  emit SpcJump, { target = (Song_DidYouSeeTheSea_Phrase07 & $FFFF) }

Song_DidYouSeeTheSea_Phrase08:
  emit SpcPan, { pan = $70 }
  emit SpcChannelVolume, { volume = $64 }
  emit SpcInstrument, { slot = $23 }
  emit SpcOctave, { octave = $07 }
  emit SpcNotes, { events = [$22, $22, $C8, $22, $22, $CB, $26, $22, $22, $C8, $22, $22] }
  emit SpcNotes, { events = [$C8] }
  emit SpcLoopEnd

Song_DidYouSeeTheSea_Channel5:
  emit SpcPitchModulationOn
  emit SpcNotes, { events = [$D0] }
  emit SpcNoteGateParameter, { value = $02 }
  emit SpcPan, { pan = $50 }
  emit SpcChannelVolume, { volume = $64 }
  emit SpcInstrument, { slot = $23 }
  emit SpcNotes, { events = [$C7] }
  emit SpcOctave, { octave = $05 }
  emit SpcNotes, { events = [$6B, $BC, $C7, $6D, $53, $CB, $C7, $6B, $BC, $C7, $6E, $53] }
  emit SpcNotes, { events = [$71, $CB] }
  emit SpcNoteGateParameter, { value = $00 }

Song_DidYouSeeTheSea_Phrase09:
  emit SpcPan, { pan = $D0 }
  emit SpcChannelVolume, { volume = $78 }
  emit SpcInstrument, { slot = $24 }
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
  emit SpcChannelVolume, { volume = $64 }
  emit SpcInstrument, { slot = $23 }
  emit SpcPan, { pan = $50 }
  emit SpcNotes, { events = [$C7] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$6B, $BC, $C7, $6D, $53, $CB, $C7, $6B, $BC, $C7, $6E, $53] }
  emit SpcNotes, { events = [$71, $CB] }
  emit SpcChannelVolume, { volume = $64 }
  emit SpcInstrument, { slot = $25 }
  emit SpcPan, { pan = $D0 }
  emit SpcVibrato, { parameters = [$19, $10, $C3] }
  emit SpcNotes, { events = [$4C, $BC, $44, $4C, $BE, $CD, $44, $4C, $BC, $74, $56, $47] }
  emit SpcNotes, { events = [$4F, $44, $26, $44, $53, $71, $4C, $BC, $44, $4C, $BE, $CD] }
  emit SpcNotes, { events = [$44, $4C, $BC, $74, $56, $47, $4F, $26, $44, $53, $71, $8F] }
  emit SpcNotes, { events = [$79, $BC, $82, $A0, $5B, $BC, $83, $65, $56, $5B, $BC, $37] }
  emit SpcNotes, { events = [$46, $53, $17, $35, $80, $9E, $83, $A1, $83, $62, $53, $5B] }
  emit SpcNotes, { events = [$BC, $80, $2E, $BC, $37, $55, $62, $9B, $80, $62, $7D, $53] }
  emit SpcNotes, { events = [$5E, $4F, $32, $4F, $6D, $8C, $BC, $50, $71, $56, $74, $56] }
  emit SpcNotes, { events = [$44, $53, $71, $22, $41, $08, $23, $BC, $50, $71, $43, $57] }
  emit SpcNotes, { events = [$48, $23, $4F, $6D, $8C, $BC, $50, $71, $56, $74, $56, $44] }
  emit SpcNotes, { events = [$53, $71, $04, $50, $44, $23, $B4, $C3, $C3, $C3, $C3, $C8] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0A] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$64, $46] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$AF, $C5, $C8] }
  emit SpcOctaveIncrement
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0A] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$64, $46] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$AF] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$AF, $64, $46] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$AF, $C8, $C8] }
  emit SpcOctaveIncrement
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0A] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$64, $46] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$AF, $C5, $C8] }
  emit SpcOctaveIncrement
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0A] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$64, $46] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$AF] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$AF, $64, $46] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$AF] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$A0, $64, $46] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$AF, $C8] }
  emit SpcOctaveIncrement
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0A] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$64, $46] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$AF, $C5, $C8] }
  emit SpcOctaveIncrement
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0A] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$64, $46] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$AF] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$AF, $64, $46] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$AF, $C8, $C8] }
  emit SpcOctaveIncrement
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0A] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$64, $46] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$AF, $C5, $C8] }
  emit SpcOctaveIncrement
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0A] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$64, $46] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$AF] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$AF, $64, $46] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$AF] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$A0, $64, $46] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$AF] }
  emit SpcVibratoOff
  emit SpcChannelVolume, { volume = $FF }
  emit SpcInstrument, { slot = $21 }
  emit SpcPan, { pan = $80 }
  emit SpcPitchSlide, { parameters = [$30, $C0] }
  emit SpcOctaveIncrement
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$93, $93, $91, $91, $8F, $91, $91, $91] }
  emit SpcPitchSlideOff
  emit SpcJump, { target = (Song_DidYouSeeTheSea_Phrase09 & $FFFF) }

Song_DidYouSeeTheSea_Channel6:
  emit SpcPitchModulationOn
  emit SpcNotes, { events = [$D1] }
  emit SpcPan, { pan = $30 }
  emit SpcChannelVolume, { volume = $64 }
  emit SpcInstrument, { slot = $23 }
  emit SpcNotes, { events = [$C8] }
  emit SpcOctave, { octave = $07 }
  emit SpcNotes, { events = [$4D, $6E, $C8, $4D, $6E, $C8, $4D, $6E, $C8, $4F, $71, $44] }
  emit SpcNotes, { events = [$CB] }

Song_DidYouSeeTheSea_Phrase10:
  emit SpcPan, { pan = $30 }
  emit SpcChannelVolume, { volume = $78 }
  emit SpcInstrument, { slot = $24 }
  emit SpcOctave, { octave = $04 }
  emit SpcNotes, { events = [$4B, $B5, $BC, $44, $4B, $B8, $44, $26, $44, $53, $71, $4B] }
  emit SpcNotes, { events = [$B5, $BC, $44, $4B, $B8, $26, $44, $53, $71, $8F, $79, $BC] }
  emit SpcNotes, { events = [$9E, $5B, $BC, $53, $5B, $BC, $35, $53, $17, $35, $80, $9E] }
  emit SpcNotes, { events = [$80, $62, $53, $5B, $BC, $80, $2E, $BC, $53, $62, $9B, $80] }
  emit SpcNotes, { events = [$62, $7D, $53, $5E, $4F, $32, $4F, $6D, $8C, $BC, $50, $71] }
  emit SpcNotes, { events = [$53, $44, $50, $22, $41, $08, $23, $B4, $4F, $6D, $8C, $BC] }
  emit SpcNotes, { events = [$50, $71, $53, $44, $50, $22, $41, $08, $23, $B4] }
  emit SpcChannelVolume, { volume = $64 }
  emit SpcInstrument, { slot = $23 }
  emit SpcPan, { pan = $30 }
  emit SpcNotes, { events = [$C8] }
  emit SpcOctaveIncrement
  emit SpcOctaveIncrement
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$4D, $6E, $C8, $4D, $6E, $C8, $4D, $6E, $C8, $4F, $71, $44] }
  emit SpcNotes, { events = [$CB] }
  emit SpcChannelVolume, { volume = $64 }
  emit SpcInstrument, { slot = $24 }
  emit SpcPan, { pan = $30 }
  emit SpcOctaveDecrement
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$00, $B5, $CB] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$AD] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$00, $B8] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$71, $8F, $AD] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$08, $26, $00, $B5, $CB] }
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
  emit SpcNotes, { events = [$6D] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$05] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$AD, $8C, $B4, $C3, $C3, $C3, $C3, $C8] }
  emit SpcOctaveIncrement
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$73, $19] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$AF, $64, $C5, $C8] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$73, $19] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$AF, $64] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$64, $19] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$AF, $64, $C8, $C8] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$73, $19] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$AF, $64, $C5, $C8] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$73, $19] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$AF, $64] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$64, $19] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$AF, $64] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$55, $19] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$AF, $64, $C8] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$73, $19] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$AF, $64, $C5, $C8] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$73, $19] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$AF, $64] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$64, $19] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$AF, $64, $C8, $C8] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$73, $19] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$AF, $64, $C5, $C8] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$73, $19] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$AF, $64] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$64, $19] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$AF, $64] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$55, $19] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$AF, $64] }
  emit SpcPan, { pan = $80 }
  emit SpcEchoOn
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$93, $93, $91, $91, $8F, $91, $91, $91] }
  emit SpcEchoOff
  emit SpcJump, { target = (Song_DidYouSeeTheSea_Phrase10 & $FFFF) }

Song_DidYouSeeTheSea_Channel7:
  emit SpcNotes, { events = [$D1] }
  emit SpcPan, { pan = $80 }
  emit SpcChannelVolume, { volume = $55 }
  emit SpcInstrument, { slot = $22 }
  emit SpcNotes, { events = [$C3, $C3, $C3, $C3] }

Song_DidYouSeeTheSea_Phrase11:
  emit SpcResetPassCount
  emit SpcLoopStart, { count = $01 }
  emit SpcLoopStart, { count = $0B }
  emit SpcOctave, { octave = $06 }
  emit SpcNotes, { events = [$55, $55, $91, $91, $55, $55, $91, $91, $55, $55, $91, $91] }
  emit SpcNotes, { events = [$55, $55, $91, $91, $55, $55, $91, $91, $55, $55, $91, $91] }
  emit SpcNotes, { events = [$CD, $55, $91, $91, $55, $55, $91, $91] }
  emit SpcLoopEnd
  emit SpcBranchOnPassCount, { pass = $01, target = (Song_DidYouSeeTheSea_Phrase12 & $FFFF) }
  emit SpcLoopStart, { count = $05 }
  emit SpcNotes, { events = [$91, $91, $CD, $91, $91, $91, $91, $CD, $91, $91, $91, $91] }
  emit SpcNotes, { events = [$CD, $91, $91, $CD, $91, $91, $CD, $91, $91, $91, $91, $CD] }
  emit SpcNotes, { events = [$92, $92, $92, $91, $91, $91, $91, $91, $CD] }
  emit SpcLoopEnd
  emit SpcNotes, { events = [$55, $55, $55, $55, $CD, $55, $55, $55] }
  emit SpcJump, { target = (Song_DidYouSeeTheSea_Phrase11 & $FFFF) }

Song_DidYouSeeTheSea_Phrase12:
  emit SpcPan, { pan = $80 }
  emit SpcChannelVolume, { volume = $5F }
  emit SpcInstrument, { slot = $22 }
  emit SpcNotes, { events = [$C3, $C3, $C3, $C3] }
  emit SpcLoopEnd

Song_DidYouSeeTheSea_Channel8:
  emit SpcNotes, { events = [$D1] }
  emit SpcPan, { pan = $80 }
  emit SpcOctave, { octave = $05 }
  emit SpcChannelVolume, { volume = $A0 }
  emit SpcInstrument, { slot = $20 }
  emit SpcNotes, { events = [$8E, $91, $CB, $8F, $8E, $91, $CB, $8F, $8E, $91, $CB, $91] }
  emit SpcNotes, { events = [$8F, $91, $CD, $91, $CB, $8F, $8E, $91, $CB, $8F, $8E, $91] }
  emit SpcNotes, { events = [$CB, $8F, $8E, $91, $CB, $91, $CD, $92] }
  emit SpcOctaveIncrement
  emit SpcChannelVolume, { volume = $FF }
  emit SpcInstrument, { slot = $21 }
  emit SpcNotes, { events = [$92, $92, $8F, $91, $91, $91, $91] }

Song_DidYouSeeTheSea_Phrase13:
  emit SpcResetPassCount
  emit SpcLoopStart, { count = $01 }
  emit SpcLoopStart, { count = $05 }
  emit SpcOctave, { octave = $05 }
  emit SpcChannelVolume, { volume = $A0 }
  emit SpcInstrument, { slot = $20 }
  emit SpcNotes, { events = [$8E, $91] }
  emit SpcOctaveIncrement
  emit SpcChannelVolume, { volume = $FF }
  emit SpcInstrument, { slot = $21 }
  emit SpcNotes, { events = [$8F] }
  emit SpcOctaveDecrement
  emit SpcChannelVolume, { volume = $A0 }
  emit SpcInstrument, { slot = $20 }
  emit SpcNotes, { events = [$8F, $8E, $91] }
  emit SpcOctaveIncrement
  emit SpcChannelVolume, { volume = $FF }
  emit SpcInstrument, { slot = $21 }
  emit SpcNotes, { events = [$8F] }
  emit SpcOctaveDecrement
  emit SpcChannelVolume, { volume = $A0 }
  emit SpcInstrument, { slot = $20 }
  emit SpcNotes, { events = [$8F, $8E, $91] }
  emit SpcOctaveIncrement
  emit SpcChannelVolume, { volume = $FF }
  emit SpcInstrument, { slot = $21 }
  emit SpcNotes, { events = [$8F] }
  emit SpcOctaveDecrement
  emit SpcChannelVolume, { volume = $A0 }
  emit SpcInstrument, { slot = $20 }
  emit SpcNotes, { events = [$8E] }
  emit SpcOctaveIncrement
  emit SpcChannelVolume, { volume = $FF }
  emit SpcInstrument, { slot = $21 }
  emit SpcNotes, { events = [$8F] }
  emit SpcOctaveDecrement
  emit SpcChannelVolume, { volume = $A0 }
  emit SpcInstrument, { slot = $20 }
  emit SpcNotes, { events = [$91] }
  emit SpcOctaveIncrement
  emit SpcChannelVolume, { volume = $FF }
  emit SpcInstrument, { slot = $21 }
  emit SpcNotes, { events = [$8F] }
  emit SpcOctaveDecrement
  emit SpcChannelVolume, { volume = $A0 }
  emit SpcInstrument, { slot = $20 }
  emit SpcNotes, { events = [$8F, $8E, $91] }
  emit SpcOctaveIncrement
  emit SpcChannelVolume, { volume = $FF }
  emit SpcInstrument, { slot = $21 }
  emit SpcNotes, { events = [$8F] }
  emit SpcOctaveDecrement
  emit SpcChannelVolume, { volume = $A0 }
  emit SpcInstrument, { slot = $20 }
  emit SpcNotes, { events = [$8F, $8E, $91] }
  emit SpcOctaveIncrement
  emit SpcChannelVolume, { volume = $FF }
  emit SpcInstrument, { slot = $21 }
  emit SpcNotes, { events = [$8F] }
  emit SpcOctaveDecrement
  emit SpcChannelVolume, { volume = $A0 }
  emit SpcInstrument, { slot = $20 }
  emit SpcNotes, { events = [$8F, $8E, $91] }
  emit SpcOctaveIncrement
  emit SpcChannelVolume, { volume = $FF }
  emit SpcInstrument, { slot = $21 }
  emit SpcNotes, { events = [$8F] }
  emit SpcOctaveDecrement
  emit SpcChannelVolume, { volume = $A0 }
  emit SpcInstrument, { slot = $20 }
  emit SpcNotes, { events = [$8E] }
  emit SpcOctaveIncrement
  emit SpcChannelVolume, { volume = $FF }
  emit SpcInstrument, { slot = $21 }
  emit SpcNotes, { events = [$8F] }
  emit SpcOctaveDecrement
  emit SpcChannelVolume, { volume = $A0 }
  emit SpcInstrument, { slot = $20 }
  emit SpcNotes, { events = [$91] }
  emit SpcOctaveIncrement
  emit SpcChannelVolume, { volume = $FF }
  emit SpcInstrument, { slot = $21 }
  emit SpcNotes, { events = [$8F] }
  emit SpcOctaveDecrement
  emit SpcChannelVolume, { volume = $A0 }
  emit SpcInstrument, { slot = $20 }
  emit SpcNotes, { events = [$92, $92, $92] }
  emit SpcLoopEnd
  emit SpcBranchOnPassCount, { pass = $01, target = (Song_DidYouSeeTheSea_Phrase14 & $FFFF) }
  emit SpcNotes, { events = [$C3, $C3, $C3, $C3, $92, $92, $92, $91, $91] }
  emit SpcOctaveIncrement
  emit SpcChannelVolume, { volume = $FF }
  emit SpcInstrument, { slot = $21 }
  emit SpcNotes, { events = [$91] }
  emit SpcOctaveDecrement
  emit SpcChannelVolume, { volume = $A0 }
  emit SpcInstrument, { slot = $20 }
  emit SpcNotes, { events = [$8F, $8F, $91, $8B, $92, $92, $92, $91, $91] }
  emit SpcOctaveIncrement
  emit SpcChannelVolume, { volume = $FF }
  emit SpcInstrument, { slot = $21 }
  emit SpcNotes, { events = [$91] }
  emit SpcOctaveDecrement
  emit SpcChannelVolume, { volume = $A0 }
  emit SpcInstrument, { slot = $20 }
  emit SpcNotes, { events = [$8F, $8F, $91, $8F] }
  emit SpcOctaveIncrement
  emit SpcChannelVolume, { volume = $FF }
  emit SpcInstrument, { slot = $21 }
  emit SpcNotes, { events = [$8C] }
  emit SpcOctaveDecrement
  emit SpcChannelVolume, { volume = $A0 }
  emit SpcInstrument, { slot = $20 }
  emit SpcNotes, { events = [$92, $92, $92, $91, $91] }
  emit SpcOctaveIncrement
  emit SpcChannelVolume, { volume = $FF }
  emit SpcInstrument, { slot = $21 }
  emit SpcNotes, { events = [$91] }
  emit SpcOctaveDecrement
  emit SpcChannelVolume, { volume = $A0 }
  emit SpcInstrument, { slot = $20 }
  emit SpcNotes, { events = [$8F, $8F, $91, $8B, $92, $92, $92, $91, $91] }
  emit SpcOctaveIncrement
  emit SpcChannelVolume, { volume = $FF }
  emit SpcInstrument, { slot = $21 }
  emit SpcNotes, { events = [$91] }
  emit SpcOctaveDecrement
  emit SpcChannelVolume, { volume = $A0 }
  emit SpcInstrument, { slot = $20 }
  emit SpcNotes, { events = [$8F, $8F, $CD, $92, $92, $92] }
  emit SpcOctaveIncrement
  emit SpcChannelVolume, { volume = $FF }
  emit SpcInstrument, { slot = $21 }
  emit SpcNotes, { events = [$91, $91] }
  emit SpcOctaveDecrement
  emit SpcChannelVolume, { volume = $A0 }
  emit SpcInstrument, { slot = $20 }
  emit SpcNotes, { events = [$91, $91, $92, $92, $92, $91, $91] }
  emit SpcOctaveIncrement
  emit SpcChannelVolume, { volume = $FF }
  emit SpcInstrument, { slot = $21 }
  emit SpcNotes, { events = [$91] }
  emit SpcOctaveDecrement
  emit SpcChannelVolume, { volume = $A0 }
  emit SpcInstrument, { slot = $20 }
  emit SpcNotes, { events = [$8F, $8F, $91, $8B, $92, $92, $92, $91, $91] }
  emit SpcOctaveIncrement
  emit SpcChannelVolume, { volume = $FF }
  emit SpcInstrument, { slot = $21 }
  emit SpcNotes, { events = [$91] }
  emit SpcOctaveDecrement
  emit SpcChannelVolume, { volume = $A0 }
  emit SpcInstrument, { slot = $20 }
  emit SpcNotes, { events = [$8F, $8F, $91, $8F] }
  emit SpcOctaveIncrement
  emit SpcChannelVolume, { volume = $FF }
  emit SpcInstrument, { slot = $21 }
  emit SpcNotes, { events = [$8C] }
  emit SpcOctaveDecrement
  emit SpcChannelVolume, { volume = $A0 }
  emit SpcInstrument, { slot = $20 }
  emit SpcNotes, { events = [$92, $92, $92, $91, $91] }
  emit SpcOctaveIncrement
  emit SpcChannelVolume, { volume = $FF }
  emit SpcInstrument, { slot = $21 }
  emit SpcNotes, { events = [$91] }
  emit SpcOctaveDecrement
  emit SpcChannelVolume, { volume = $A0 }
  emit SpcInstrument, { slot = $20 }
  emit SpcNotes, { events = [$8F, $8F, $91, $8B, $92, $92, $92, $91, $91] }
  emit SpcOctaveIncrement
  emit SpcChannelVolume, { volume = $FF }
  emit SpcInstrument, { slot = $21 }
  emit SpcNotes, { events = [$91] }
  emit SpcOctaveDecrement
  emit SpcChannelVolume, { volume = $A0 }
  emit SpcInstrument, { slot = $20 }
  emit SpcNotes, { events = [$8F, $8F, $CD, $92, $92, $92] }
  emit SpcOctaveIncrement
  emit SpcChannelVolume, { volume = $FF }
  emit SpcInstrument, { slot = $21 }
  emit SpcNotes, { events = [$91, $91, $91] }
  emit SpcOctaveDecrement
  emit SpcChannelVolume, { volume = $A0 }
  emit SpcInstrument, { slot = $20 }
  emit SpcNotes, { events = [$93, $93, $91, $91, $91, $8F, $91, $91, $91] }
  emit SpcJump, { target = (Song_DidYouSeeTheSea_Phrase13 & $FFFF) }

Song_DidYouSeeTheSea_Phrase14:
  emit SpcPan, { pan = $80 }
  emit SpcOctave, { octave = $05 }
  emit SpcChannelVolume, { volume = $A0 }
  emit SpcInstrument, { slot = $20 }
  emit SpcNotes, { events = [$8E, $91, $CB, $8F, $8E, $91, $CB, $8F, $8E, $91, $CB, $91] }
  emit SpcNotes, { events = [$8F, $91, $CD, $91, $CB, $8F, $8E, $91, $CB, $8F, $8E, $91] }
  emit SpcNotes, { events = [$CB, $8F, $8E, $91, $CB, $91, $CD, $92] }
  emit SpcOctaveIncrement
  emit SpcChannelVolume, { volume = $FF }
  emit SpcInstrument, { slot = $21 }
  emit SpcNotes, { events = [$92, $92, $8F, $91, $91, $91, $91] }
  emit SpcLoopEnd

Song_DidYouSeeTheSea_End:
