; SONG-00 - Secret of the Arid Sands.
  emit SpcSongHeader, {
    payload_bytes = Song_SecretOfTheAridSands_End - Song_SecretOfTheAridSands - 2,
    pointer_origin = (Song_SecretOfTheAridSands_Channel1 & $FFFF),
    channel_starts = [
      (Song_SecretOfTheAridSands_Channel1 & $FFFF), (Song_SecretOfTheAridSands_Channel2 & $FFFF),
      (Song_SecretOfTheAridSands_Channel3 & $FFFF), (Song_SecretOfTheAridSands_Channel4 & $FFFF),
      (Song_SecretOfTheAridSands_Channel5 & $FFFF), (Song_SecretOfTheAridSands_Channel6 & $FFFF),
      (Song_SecretOfTheAridSands_Channel7 & $FFFF), (Song_SecretOfTheAridSands_Channel8 & $FFFF)
    ],
    channel_end = (Song_SecretOfTheAridSands_End & $FFFF)
  }

Song_SecretOfTheAridSands_Channel1:
  emit SpcTempo, { tempo = $9B }
  emit SpcGlobalVolume, { volume = $94 }
  emit SpcFF88Parameter, { value = $25 }
  emit SpcPitchModulationOn
  emit SpcNotes, { events = [$D1] }
  emit SpcPan, { pan = $80 }

Song_SecretOfTheAridSands_Phrase01:
  emit SpcLoopStart, { count = $01 }
  emit SpcLoopStart, { count = $06 }
  emit SpcChannelVolume, { volume = $A0 }
  emit SpcInstrument, { slot = $24 }
  emit SpcOctave, { octave = $05 }
  emit SpcNotes, { events = [$71, $71, $C5, $71, $CB, $71, $CB] }
  emit SpcChannelVolume, { volume = $FE }
  emit SpcInstrument, { slot = $25 }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$71, $CB] }
  emit SpcLoopEnd
  emit SpcChannelVolume, { volume = $A0 }
  emit SpcInstrument, { slot = $24 }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$71, $71, $C5, $71, $CB, $71, $CB] }
  emit SpcChannelVolume, { volume = $FE }
  emit SpcInstrument, { slot = $25 }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$71] }
  emit SpcChannelVolume, { volume = $A0 }
  emit SpcInstrument, { slot = $24 }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$71] }
  emit SpcLoopEnd
  emit SpcLoopStart, { count = $02 }
  emit SpcNotes, { events = [$71, $71, $C8, $71, $CB] }
  emit SpcChannelVolume, { volume = $FE }
  emit SpcInstrument, { slot = $25 }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$71] }
  emit SpcChannelVolume, { volume = $A0 }
  emit SpcInstrument, { slot = $24 }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$71, $C8, $71, $CB] }
  emit SpcLoopEnd
  emit SpcNotes, { events = [$71, $71, $C8, $71, $CB] }
  emit SpcChannelVolume, { volume = $FE }
  emit SpcInstrument, { slot = $25 }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$71] }
  emit SpcChannelVolume, { volume = $A0 }
  emit SpcInstrument, { slot = $24 }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$71, $CB, $71, $71, $CB] }
  emit SpcLoopStart, { count = $02 }
  emit SpcNotes, { events = [$71, $71, $C8, $71, $CB] }
  emit SpcChannelVolume, { volume = $FE }
  emit SpcInstrument, { slot = $25 }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$71] }
  emit SpcChannelVolume, { volume = $A0 }
  emit SpcInstrument, { slot = $24 }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$71, $C8, $71, $CB] }
  emit SpcLoopEnd
  emit SpcNotes, { events = [$71, $71, $CB, $71] }
  emit SpcChannelVolume, { volume = $FE }
  emit SpcInstrument, { slot = $25 }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$71] }
  emit SpcChannelVolume, { volume = $A0 }
  emit SpcInstrument, { slot = $24 }
  emit SpcNotes, { events = [$CB] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$71, $71, $CB, $71] }
  emit SpcChannelVolume, { volume = $FE }
  emit SpcInstrument, { slot = $25 }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$71] }
  emit SpcChannelVolume, { volume = $A0 }
  emit SpcInstrument, { slot = $24 }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$71, $71, $71, $CB, $71] }
  emit SpcChannelVolume, { volume = $FE }
  emit SpcInstrument, { slot = $25 }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$71] }
  emit SpcChannelVolume, { volume = $A0 }
  emit SpcInstrument, { slot = $24 }
  emit SpcNotes, { events = [$CB] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$71, $CB, $71, $CB] }
  emit SpcChannelVolume, { volume = $FE }
  emit SpcInstrument, { slot = $25 }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$71, $CB] }
  emit SpcChannelVolume, { volume = $A0 }
  emit SpcInstrument, { slot = $24 }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$71, $71, $CB, $71] }
  emit SpcChannelVolume, { volume = $FE }
  emit SpcInstrument, { slot = $25 }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$71, $CB] }
  emit SpcChannelVolume, { volume = $A0 }
  emit SpcInstrument, { slot = $24 }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$71, $71, $71, $CB] }
  emit SpcChannelVolume, { volume = $FE }
  emit SpcInstrument, { slot = $25 }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$71, $CB] }
  emit SpcJump, { target = (Song_SecretOfTheAridSands_Phrase01 & $FFFF) }

Song_SecretOfTheAridSands_Channel2:
  emit SpcNotes, { events = [$D1] }
  emit SpcChannelVolume, { volume = $69 }
  emit SpcInstrument, { slot = $20 }
  emit SpcPitchModulationOn

Song_SecretOfTheAridSands_Phrase02:
  emit SpcPan, { pan = $80 }
  emit SpcLoopStart, { count = $01 }
  emit SpcOctave, { octave = $04 }
  emit SpcNotes, { events = [$A6, $B6] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$23, $3D, $B9, $AA, $6E, $88, $B5, $3D, $B9, $AA, $6E, $88] }
  emit SpcNotes, { events = [$B5, $3D, $B9, $20] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$A6, $B5, $B5, $B5] }
  emit SpcLoopEnd
  emit SpcPan, { pan = $9C }
  emit SpcNotes, { events = [$C8] }
  emit SpcOctaveIncrement
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$26, $26, $23, $23] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$8F, $71, $8F] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$26, $0C, $2A, $07] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$AD, $71, $8C, $1F, $C8] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$26, $26, $23, $23] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$8F, $71, $8F] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$26, $50, $44, $26, $44, $08, $23] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$AD, $8F, $6E, $C8] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$26, $26, $23, $23] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$8F, $71, $8F] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$26, $0C, $2A, $07] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$AD, $71, $8C, $1F, $C8] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$26, $26, $23, $2A, $48, $25] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$8F, $71, $8F] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$26, $50, $44, $26, $44, $08, $75, $93, $70, $62, $44, $62] }
  emit SpcNotes, { events = [$26, $3D, $41, $8C, $5F, $3D, $B5] }
  emit SpcJump, { target = (Song_SecretOfTheAridSands_Phrase02 & $FFFF) }

Song_SecretOfTheAridSands_Channel3:
  emit SpcNotes, { events = [$D0] }
  emit SpcChannelVolume, { volume = $50 }
  emit SpcPan, { pan = $80 }
  emit SpcInstrument, { slot = $23 }
  emit SpcPitchModulationOn

Song_SecretOfTheAridSands_Phrase03:
  emit SpcLoopStart, { count = $01 }
  emit SpcOctave, { octave = $04 }
  emit SpcNotes, { events = [$A6, $B6] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$5F, $6A, $B9] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$23] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$AA] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$3D, $B5] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$88, $B9, $AA, $6E] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$01, $B5] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$6A, $B6, $5F, $3D, $B5, $3D, $B5] }
  emit SpcLoopEnd
  emit SpcNotes, { events = [$C8] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$26, $26, $23, $23] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$8F, $71, $8F] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$26, $0C, $2A, $07] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$AD, $71, $8C, $1F, $C8] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$26, $26, $23, $23] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$8F, $71, $8F] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$26, $50, $44, $26, $44, $08, $23] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$AD, $8F, $6E, $C8] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$26, $26, $23, $23] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$8F, $71, $8F] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$26, $0C, $2A, $07] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$AD, $71, $8C, $1F, $C8] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$26, $26, $23, $2A, $48, $25] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$8F, $71, $8F] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$26, $50, $44, $26, $44, $08, $75, $93, $70, $62, $44, $62] }
  emit SpcNotes, { events = [$26, $3D, $41, $8C, $5F, $3D, $B5] }
  emit SpcJump, { target = (Song_SecretOfTheAridSands_Phrase03 & $FFFF) }

Song_SecretOfTheAridSands_Channel4:
  emit SpcNotes, { events = [$D1] }

Song_SecretOfTheAridSands_Phrase04:
  emit SpcChannelVolume, { volume = $50 }
  emit SpcPan, { pan = $80 }
  emit SpcInstrument, { slot = $21 }
  emit SpcPitchModulationOn
  emit SpcOctave, { octave = $04 }
  emit SpcNotes, { events = [$8F, $8F, $AD] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$44] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$AD, $8F, $AD, $8F, $8F, $AD] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$44] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$AD] }
  emit SpcLoopStart, { count = $0E }
  emit SpcNotes, { events = [$8F, $8F, $AD] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$44] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$AD, $8F, $AD, $8F, $8F, $AD] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$44] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$AD] }
  emit SpcLoopEnd
  emit SpcChannelVolume, { volume = $5F }
  emit SpcOctaveIncrement
  emit SpcLoopStart, { count = $02 }
  emit SpcNotes, { events = [$26, $26, $71, $8F] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$08, $26, $53, $44, $08, $26] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$8F, $71, $26, $26, $71, $8F] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$08, $26, $8F, $71, $44, $53, $08] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$71] }
  emit SpcLoopEnd
  emit SpcNotes, { events = [$26, $26, $71, $8F] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$08, $26, $53, $44, $08, $26] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$8F, $71, $26, $26, $71, $8F] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$08, $CB] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$53, $53, $AD] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$26, $62, $CB] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$44, $44, $8F, $AD] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$26, $44, $8F, $71, $62, $71, $26] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$8F, $AD, $44, $8F, $AD] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$26, $44, $8F, $71, $62, $71, $44, $CB] }
  emit SpcJump, { target = (Song_SecretOfTheAridSands_Phrase04 & $FFFF) }

Song_SecretOfTheAridSands_Channel5:
  emit SpcNotes, { events = [$D0] }

Song_SecretOfTheAridSands_Phrase05:
  emit SpcPan, { pan = $5C }
  emit SpcChannelVolume, { volume = $50 }
  emit SpcInstrument, { slot = $21 }
  emit SpcPitchModulationOn
  emit SpcOctave, { octave = $05 }
  emit SpcNotes, { events = [$26, $26, $44, $8F, $44, $26, $44, $26, $26, $44, $8F, $44] }
  emit SpcLoopStart, { count = $0E }
  emit SpcNotes, { events = [$26, $26, $44, $8F, $44, $26, $44, $26, $26, $44, $8F, $44] }
  emit SpcLoopEnd
  emit SpcChannelVolume, { volume = $87 }
  emit SpcInstrument, { slot = $26 }
  emit SpcPan, { pan = $80 }
  emit SpcPitchSlide, { parameters = [$60, $80] }
  emit SpcLoopStart, { count = $02 }
  emit SpcNotes, { events = [$8F, $8F, $C8, $8F, $CB, $8F, $C5, $8F, $CB, $8F, $C8, $8F] }
  emit SpcNotes, { events = [$CB, $8F, $8F, $CB, $8F, $C8] }
  emit SpcLoopEnd
  emit SpcNotes, { events = [$8F, $8F, $C8, $8F, $CB, $8F, $C5, $8F, $CB, $8F, $C8, $8F] }
  emit SpcNotes, { events = [$CB, $8F, $8F, $CB, $8F, $CB, $8F, $8F, $C7, $8F, $CB, $8F] }
  emit SpcNotes, { events = [$CB, $8F, $CB, $8F, $CB, $8F, $C5, $92, $92, $92, $8F, $8F] }
  emit SpcNotes, { events = [$CB, $8F, $8F, $CB] }
  emit SpcPitchSlideOff
  emit SpcJump, { target = (Song_SecretOfTheAridSands_Phrase05 & $FFFF) }

Song_SecretOfTheAridSands_Channel6:
  emit SpcNotes, { events = [$D1] }

Song_SecretOfTheAridSands_Phrase06:
  emit SpcPan, { pan = $9B }
  emit SpcChannelVolume, { volume = $50 }
  emit SpcInstrument, { slot = $21 }
  emit SpcPitchModulationOn
  emit SpcOctave, { octave = $06 }
  emit SpcNotes, { events = [$44, $44, $62, $71, $CB, $26, $44, $CB, $71, $62, $26, $CB] }
  emit SpcLoopStart, { count = $0E }
  emit SpcNotes, { events = [$44, $44, $62, $71, $CB, $26, $8F, $71, $62, $71, $62, $26] }
  emit SpcLoopEnd
  emit SpcInstrument, { slot = $27 }
  emit SpcChannelVolume, { volume = $73 }
  emit SpcPan, { pan = $80 }
  emit SpcOctaveDecrement
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$23] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$26, $71, $8F] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$08, $22] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$8C] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$26, $04] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$71, $23, $4F, $04] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$23] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$26, $71, $8F] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$08, $22] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$8C] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$26, $04] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$71, $23, $4F, $6E, $08] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$23] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$26, $71, $8F] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$08, $22] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$8C] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$26, $04] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$71, $23, $4F, $04] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$23] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$26, $71, $8F] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$08, $22] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$8C] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$26, $04] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$71, $23, $40, $8C] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$26, $3E, $BC, $CB, $44, $CB, $26, $CB] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$8F, $CB, $3D] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$3D] }
  emit SpcJump, { target = (Song_SecretOfTheAridSands_Phrase06 & $FFFF) }

Song_SecretOfTheAridSands_Channel7:
  emit SpcNotes, { events = [$D0] }

Song_SecretOfTheAridSands_Phrase07:
  emit SpcPan, { pan = $64 }
  emit SpcLoopStart, { count = $01 }
  emit SpcChannelVolume, { volume = $32 }
  emit SpcInstrument, { slot = $22 }
  emit SpcPitchModulationOn
  emit SpcOctave, { octave = $04 }
  emit SpcNotes, { events = [$6A, $B6, $AA, $A6, $B5] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$01, $B5, $B5, $B5] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$88, $B5, $B5, $B5, $88, $B5, $79, $B5] }
  emit SpcLoopEnd
  emit SpcInstrument, { slot = $28 }
  emit SpcChannelVolume, { volume = $3F }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$22, $40, $04, $22, $4F, $6D, $40, $04, $22, $40, $04, $22] }
  emit SpcNotes, { events = [$53, $71, $8F, $26, $44, $53, $40, $04, $22, $40, $04, $22] }
  emit SpcNotes, { events = [$4F, $6D, $40, $04, $22, $40, $04, $22, $50, $44, $26, $44] }
  emit SpcNotes, { events = [$08, $6E, $8C] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$23] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$A6] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$44, $26, $17, $26, $17] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$8F, $3D] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$A6] }
  emit SpcJump, { target = (Song_SecretOfTheAridSands_Phrase07 & $FFFF) }

Song_SecretOfTheAridSands_Channel8:
  emit SpcNotes, { events = [$D1] }

Song_SecretOfTheAridSands_Phrase08:
  emit SpcPan, { pan = $9C }
  emit SpcLoopStart, { count = $01 }
  emit SpcChannelVolume, { volume = $32 }
  emit SpcInstrument, { slot = $22 }
  emit SpcPitchModulationOn
  emit SpcOctave, { octave = $04 }
  emit SpcNotes, { events = [$3D, $B6, $5F, $3D, $B5, $4C, $B5, $B5, $B5, $1F, $B5, $B5] }
  emit SpcNotes, { events = [$B5, $3D, $B5, $3D, $B5] }
  emit SpcLoopEnd
  emit SpcChannelVolume, { volume = $B4 }
  emit SpcInstrument, { slot = $29 }
  emit SpcPan, { pan = $80 }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$8B] }
  emit SpcChannelVolume, { volume = $3F }
  emit SpcInstrument, { slot = $28 }
  emit SpcPan, { pan = $D0 }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$A9, $6D, $8B] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$04, $22] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$A9, $6D, $8B, $A9, $6D, $8B] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$26, $44, $53] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$8F] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$08, $26, $04] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$6D] }
  emit SpcChannelVolume, { volume = $B4 }
  emit SpcInstrument, { slot = $29 }
  emit SpcPan, { pan = $80 }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$8B] }
  emit SpcChannelVolume, { volume = $3F }
  emit SpcInstrument, { slot = $28 }
  emit SpcPan, { pan = $D0 }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$A9, $6D, $8B] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$04, $22] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$A9, $6D, $8B, $A9, $6D, $8B] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$23, $08] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$AD] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$08] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$8F] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$23, $41, $6E] }
  emit SpcChannelVolume, { volume = $B4 }
  emit SpcInstrument, { slot = $29 }
  emit SpcPan, { pan = $80 }
  emit SpcNotes, { events = [$88] }
  emit SpcChannelVolume, { volume = $3F }
  emit SpcInstrument, { slot = $28 }
  emit SpcPan, { pan = $D0 }
  emit SpcNotes, { events = [$AD, $8F, $71, $8F, $71, $26] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$A6, $3D] }
  emit SpcJump, { target = (Song_SecretOfTheAridSands_Phrase08 & $FFFF) }

Song_SecretOfTheAridSands_End:
