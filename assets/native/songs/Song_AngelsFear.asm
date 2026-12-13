; SONG-2C - Angel's Fear / Fear of the Heavens.
  emit SpcSongHeader, {
    payload_bytes = Song_AngelsFear_End - Song_AngelsFear - 2,
    pointer_origin = (Song_AngelsFear_Channel1 & $FFFF),
    channel_starts = [
      (Song_AngelsFear_Channel1 & $FFFF), (Song_AngelsFear_Channel2 & $FFFF),
      (Song_AngelsFear_Channel3 & $FFFF), (Song_AngelsFear_Channel4 & $FFFF),
      (Song_AngelsFear_Channel5 & $FFFF), (Song_AngelsFear_Channel6 & $FFFF),
      (Song_AngelsFear_Channel7 & $FFFF), (Song_AngelsFear_Channel8 & $FFFF)
    ],
    channel_end = (Song_AngelsFear_End & $FFFF)
  }

Song_AngelsFear_Channel1:
  emit SpcTempo, { tempo = $24 }
  emit SpcGlobalVolume, { volume = $87 }
  emit SpcNotes, { events = [$D0] }
  emit SpcPan, { pan = $40 }
  emit SpcChannelVolume, { volume = $6E }
  emit SpcInstrument, { slot = $20 }
  emit SpcPitchModulationOn
  emit SpcADSRAttack, { value = $01 }
  emit SpcADSRSustainRate, { value = $08 }
  emit SpcOctave, { octave = $04 }
  emit SpcNotes, { events = [$89] }
  emit SpcChannelVolume, { volume = $5F }
  emit SpcADSRAttack, { value = $0F }
  emit SpcNotes, { events = [$89] }
  emit SpcChannelVolume, { volume = $64 }
  emit SpcADSRAttack, { value = $02 }
  emit SpcNotes, { events = [$89] }
  emit SpcADSRAttack, { value = $0F }
  emit SpcNotes, { events = [$98] }
  emit SpcADSRAttack, { value = $04 }
  emit SpcADSRSustainRate, { value = $07 }
  emit SpcNotes, { events = [$89, $6B, $7A, $6B] }
  emit SpcChannelVolume, { volume = $7D }
  emit SpcADSRAttack, { value = $07 }
  emit SpcNotes, { events = [$89, $89, $89, $98, $89, $6B, $7D, $6E, $71] }
  emit SpcInstrument, { slot = $20 }
  emit SpcNotes, { events = [$75, $93, $B1] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0C] }
  emit SpcChannelVolume, { volume = $81 }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$93] }
  emit SpcChannelVolume, { volume = $85 }
  emit SpcNotes, { events = [$B1] }
  emit SpcChannelVolume, { volume = $89 }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0C] }
  emit SpcChannelVolume, { volume = $8D }
  emit SpcNotes, { events = [$2A] }
  emit SpcOctaveDecrement
  emit SpcChannelVolume, { volume = $91 }
  emit SpcNotes, { events = [$B1] }
  emit SpcOctaveIncrement
  emit SpcChannelVolume, { volume = $95 }
  emit SpcNotes, { events = [$0C] }
  emit SpcChannelVolume, { volume = $99 }
  emit SpcNotes, { events = [$2A] }
  emit SpcChannelVolume, { volume = $9D }
  emit SpcNotes, { events = [$48] }
  emit SpcPan, { pan = $20 }
  emit SpcChannelVolume, { volume = $8C }
  emit SpcNotes, { events = [$50, $6E, $50, $6E, $8C, $8C, $8C, $8C] }
  emit SpcChannelVolume, { volume = $96 }
  emit SpcNotes, { events = [$50, $6E, $57, $75, $57, $75, $57, $75, $57, $75, $75, $93] }
  emit SpcNotes, { events = [$75, $93, $75, $93, $75, $93] }
  emit SpcChannelVolume, { volume = $AA }
  emit SpcNotes, { events = [$93, $B1, $93, $B1, $93, $B1, $93, $B1, $93, $B1, $93, $B1] }
  emit SpcNotes, { events = [$93, $B1, $93, $B1, $B1] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0C] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$B1] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0C] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$B1] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0C] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$B1] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0C, $2A, $0C] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$B1, $93, $B1, $93, $75, $66] }
  emit SpcChannelVolume, { volume = $5F }
  emit SpcADSRAttack, { value = $09 }
  emit SpcADSRSustainRate, { value = $07 }
  emit SpcNotes, { events = [$4F, $BE, $46, $20, $05] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$97] }
  emit SpcADSRAttack, { value = $07 }
  emit SpcADSRSustainRate, { value = $08 }
  emit SpcOctaveDecrement
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$87] }
  emit SpcChannelEnd

Song_AngelsFear_Channel2:
  emit SpcPan, { pan = $60 }
  emit SpcChannelVolume, { volume = $6E }
  emit SpcInstrument, { slot = $20 }
  emit SpcPitchModulationOn
  emit SpcADSRAttack, { value = $01 }
  emit SpcADSRSustainRate, { value = $08 }
  emit SpcNotes, { events = [$D0] }
  emit SpcOctave, { octave = $05 }
  emit SpcNotes, { events = [$02] }
  emit SpcChannelVolume, { volume = $5F }
  emit SpcADSRAttack, { value = $0F }
  emit SpcNotes, { events = [$20] }
  emit SpcChannelVolume, { volume = $64 }
  emit SpcADSRAttack, { value = $02 }
  emit SpcNotes, { events = [$02] }
  emit SpcADSRAttack, { value = $0F }
  emit SpcNotes, { events = [$20] }
  emit SpcADSRAttack, { value = $04 }
  emit SpcADSRSustainRate, { value = $07 }
  emit SpcNotes, { events = [$02, $02, $02] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$A7] }
  emit SpcChannelVolume, { volume = $7D }
  emit SpcADSRAttack, { value = $07 }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$02, $20, $02, $20, $02, $02, $05] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$9B] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$08] }
  emit SpcInstrument, { slot = $20 }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$B1] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0C, $2A, $48] }
  emit SpcChannelVolume, { volume = $81 }
  emit SpcNotes, { events = [$0C] }
  emit SpcChannelVolume, { volume = $85 }
  emit SpcNotes, { events = [$2A] }
  emit SpcChannelVolume, { volume = $89 }
  emit SpcNotes, { events = [$48] }
  emit SpcChannelVolume, { volume = $8D }
  emit SpcNotes, { events = [$57] }
  emit SpcChannelVolume, { volume = $91 }
  emit SpcNotes, { events = [$2A] }
  emit SpcChannelVolume, { volume = $95 }
  emit SpcNotes, { events = [$48] }
  emit SpcChannelVolume, { volume = $99 }
  emit SpcNotes, { events = [$57] }
  emit SpcChannelVolume, { volume = $9D }
  emit SpcNotes, { events = [$75] }
  emit SpcPan, { pan = $40 }
  emit SpcChannelVolume, { volume = $8C }
  emit SpcNotes, { events = [$8C, $AA, $8C, $AA] }
  emit SpcChannelVolume, { volume = $7D }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$05, $23, $41, $23] }
  emit SpcChannelVolume, { volume = $96 }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$8C, $AA, $8C, $AA] }
  emit SpcChannelVolume, { volume = $AA }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0C, $2A, $0C, $2A, $0C, $2A, $0C, $2A, $2A, $48, $2A, $48] }
  emit SpcNotes, { events = [$2A, $48, $2A, $48, $48, $66, $48, $66, $48, $66, $48, $66] }
  emit SpcNotes, { events = [$75, $66, $48, $2A, $48, $2A, $0C] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$B1] }
  emit SpcChannelVolume, { volume = $5F }
  emit SpcADSRAttack, { value = $09 }
  emit SpcADSRSustainRate, { value = $07 }
  emit SpcNotes, { events = [$8B, $BE, $73, $4D, $41, $1F] }
  emit SpcADSRAttack, { value = $07 }
  emit SpcADSRSustainRate, { value = $07 }
  emit SpcOctaveDecrement
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$87] }
  emit SpcChannelEnd

Song_AngelsFear_Channel3:
  emit SpcPan, { pan = $A0 }
  emit SpcChannelVolume, { volume = $6E }
  emit SpcInstrument, { slot = $20 }
  emit SpcPitchModulationOn
  emit SpcADSRAttack, { value = $01 }
  emit SpcADSRSustainRate, { value = $08 }
  emit SpcNotes, { events = [$D1] }
  emit SpcOctave, { octave = $05 }
  emit SpcNotes, { events = [$3E] }
  emit SpcChannelVolume, { volume = $5F }
  emit SpcADSRAttack, { value = $0F }
  emit SpcNotes, { events = [$5C] }
  emit SpcChannelVolume, { volume = $64 }
  emit SpcADSRAttack, { value = $02 }
  emit SpcNotes, { events = [$3E] }
  emit SpcADSRAttack, { value = $0F }
  emit SpcNotes, { events = [$4D] }
  emit SpcADSRAttack, { value = $04 }
  emit SpcADSRSustainRate, { value = $07 }
  emit SpcNotes, { events = [$4D, $3E, $2F, $20] }
  emit SpcChannelVolume, { volume = $7D }
  emit SpcADSRAttack, { value = $07 }
  emit SpcNotes, { events = [$3E, $5C, $3E, $4D, $4D, $3E, $32, $23, $44] }
  emit SpcInstrument, { slot = $20 }
  emit SpcNotes, { events = [$2A, $48, $57, $75] }
  emit SpcChannelVolume, { volume = $81 }
  emit SpcNotes, { events = [$48] }
  emit SpcChannelVolume, { volume = $85 }
  emit SpcNotes, { events = [$57] }
  emit SpcChannelVolume, { volume = $89 }
  emit SpcNotes, { events = [$75] }
  emit SpcChannelVolume, { volume = $8D }
  emit SpcNotes, { events = [$93] }
  emit SpcChannelVolume, { volume = $91 }
  emit SpcNotes, { events = [$57] }
  emit SpcChannelVolume, { volume = $95 }
  emit SpcNotes, { events = [$75] }
  emit SpcChannelVolume, { volume = $99 }
  emit SpcNotes, { events = [$93] }
  emit SpcChannelVolume, { volume = $9D }
  emit SpcNotes, { events = [$B1] }
  emit SpcPan, { pan = $60 }
  emit SpcChannelVolume, { volume = $8C }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$05, $05, $05, $05] }
  emit SpcChannelVolume, { volume = $7D }
  emit SpcNotes, { events = [$41, $5F, $6E, $5F] }
  emit SpcChannelVolume, { volume = $96 }
  emit SpcNotes, { events = [$0C, $2A, $0C, $2A, $0C, $2A, $0C, $2A, $0C, $2A, $0C, $2A] }
  emit SpcNotes, { events = [$0C, $2A, $0C, $2A, $0C, $2A, $0C, $2A, $0C, $2A, $0C, $2A] }
  emit SpcNotes, { events = [$0C, $2A, $0C, $2A, $0C, $2A, $0C, $2A] }
  emit SpcChannelVolume, { volume = $AA }
  emit SpcNotes, { events = [$48, $66, $48, $66, $48, $66, $48, $66, $66, $75, $66, $75] }
  emit SpcNotes, { events = [$66, $75, $66, $75, $75, $93, $75, $93, $75, $93, $75, $93] }
  emit SpcNotes, { events = [$B1, $93, $75, $66, $75, $66, $48, $2A] }
  emit SpcChannelVolume, { volume = $5F }
  emit SpcADSRAttack, { value = $09 }
  emit SpcADSRSustainRate, { value = $07 }
  emit SpcNotes, { events = [$04, $BE] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$AF, $89, $6E, $4C] }
  emit SpcPan, { pan = $60 }
  emit SpcADSRAttack, { value = $07 }
  emit SpcADSRSustainRate, { value = $08 }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$69] }
  emit SpcChannelEnd

Song_AngelsFear_Channel4:
  emit SpcPan, { pan = $80 }
  emit SpcChannelVolume, { volume = $91 }
  emit SpcInstrument, { slot = $26 }
  emit SpcPitchModulationOn
  emit SpcADSRSustainRate, { value = $09 }
  emit SpcNotes, { events = [$D1, $C3, $C3, $C3, $C3] }
  emit SpcOctave, { octave = $04 }
  emit SpcNotes, { events = [$8C, $BE] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$46] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0A, $46, $23, $BE] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$AF, $73, $28] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$8C, $BE] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$46, $91] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0A] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$9B, $BE] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$55, $46, $28, $05, $BE] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$AF, $73, $28, $05, $BE] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0A] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$73, $46, $7D, $9D, $28, $07] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0A] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$0C, $57, $75] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0C] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$57, $75] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0C, $57, $71] }
  emit SpcOctaveDecrement
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$53] }
  emit SpcOctaveIncrement
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$71] }
  emit SpcOctaveDecrement
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$53] }
  emit SpcOctaveIncrement
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$71] }
  emit SpcOctaveDecrement
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$53] }
  emit SpcOctaveIncrement
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$71] }
  emit SpcOctaveDecrement
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$53] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$91] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$91] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$93] }
  emit SpcOctaveDecrement
  emit SpcChannelVolume, { volume = $4B }
  emit SpcNotes, { events = [$93] }
  emit SpcChannelVolume, { volume = $91 }
  emit SpcNotes, { events = [$91] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$91] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$91] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$93] }
  emit SpcOctaveDecrement
  emit SpcChannelVolume, { volume = $4B }
  emit SpcNotes, { events = [$93] }
  emit SpcChannelVolume, { volume = $91 }
  emit SpcNotes, { events = [$91] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$91] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$91] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$93] }
  emit SpcOctaveDecrement
  emit SpcChannelVolume, { volume = $4B }
  emit SpcNotes, { events = [$93] }
  emit SpcChannelVolume, { volume = $91 }
  emit SpcNotes, { events = [$91] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$91] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$91] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0C, $75] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0C, $57, $71] }
  emit SpcOctaveDecrement
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$53] }
  emit SpcOctaveIncrement
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$71] }
  emit SpcOctaveDecrement
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$53] }
  emit SpcOctaveIncrement
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$71] }
  emit SpcOctaveDecrement
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$53] }
  emit SpcOctaveIncrement
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$71] }
  emit SpcOctaveDecrement
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$53] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$93] }
  emit SpcChannelVolume, { volume = $4B }
  emit SpcNotes, { events = [$93] }
  emit SpcChannelVolume, { volume = $91 }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$93] }
  emit SpcChannelVolume, { volume = $4B }
  emit SpcNotes, { events = [$93] }
  emit SpcOctaveIncrement
  emit SpcOctaveIncrement
  emit SpcChannelVolume, { volume = $91 }
  emit SpcNotes, { events = [$93] }
  emit SpcOctaveDecrement
  emit SpcChannelVolume, { volume = $4B }
  emit SpcNotes, { events = [$93] }
  emit SpcOctaveDecrement
  emit SpcChannelVolume, { volume = $91 }
  emit SpcNotes, { events = [$93] }
  emit SpcChannelVolume, { volume = $4B }
  emit SpcNotes, { events = [$93] }
  emit SpcOctaveIncrement
  emit SpcChannelVolume, { volume = $91 }
  emit SpcNotes, { events = [$93] }
  emit SpcChannelVolume, { volume = $4B }
  emit SpcNotes, { events = [$93] }
  emit SpcOctaveDecrement
  emit SpcChannelVolume, { volume = $91 }
  emit SpcNotes, { events = [$93] }
  emit SpcChannelVolume, { volume = $4B }
  emit SpcNotes, { events = [$93] }
  emit SpcOctaveIncrement
  emit SpcOctaveIncrement
  emit SpcChannelVolume, { volume = $91 }
  emit SpcNotes, { events = [$93] }
  emit SpcOctaveDecrement
  emit SpcChannelVolume, { volume = $4B }
  emit SpcNotes, { events = [$93] }
  emit SpcOctaveDecrement
  emit SpcChannelVolume, { volume = $91 }
  emit SpcNotes, { events = [$93] }
  emit SpcChannelVolume, { volume = $4B }
  emit SpcNotes, { events = [$93] }
  emit SpcOctaveIncrement
  emit SpcChannelVolume, { volume = $91 }
  emit SpcNotes, { events = [$93] }
  emit SpcChannelVolume, { volume = $4B }
  emit SpcNotes, { events = [$93] }
  emit SpcOctaveDecrement
  emit SpcChannelVolume, { volume = $91 }
  emit SpcNotes, { events = [$93] }
  emit SpcChannelVolume, { volume = $4B }
  emit SpcNotes, { events = [$93] }
  emit SpcOctaveIncrement
  emit SpcOctaveIncrement
  emit SpcChannelVolume, { volume = $91 }
  emit SpcNotes, { events = [$93] }
  emit SpcOctaveDecrement
  emit SpcChannelVolume, { volume = $4B }
  emit SpcNotes, { events = [$93] }
  emit SpcOctaveDecrement
  emit SpcChannelVolume, { volume = $91 }
  emit SpcNotes, { events = [$93] }
  emit SpcChannelVolume, { volume = $4B }
  emit SpcNotes, { events = [$93] }
  emit SpcOctaveIncrement
  emit SpcChannelVolume, { volume = $91 }
  emit SpcNotes, { events = [$93] }
  emit SpcChannelVolume, { volume = $4B }
  emit SpcNotes, { events = [$93] }
  emit SpcOctaveDecrement
  emit SpcChannelVolume, { volume = $91 }
  emit SpcNotes, { events = [$93] }
  emit SpcChannelVolume, { volume = $4B }
  emit SpcNotes, { events = [$93] }
  emit SpcOctaveIncrement
  emit SpcOctaveIncrement
  emit SpcChannelVolume, { volume = $91 }
  emit SpcNotes, { events = [$93, $48] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$93, $75, $4F, $BE, $46, $23] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$71, $8F] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$09, $72] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$09, $1F] }
  emit SpcOctaveDecrement
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$87] }
  emit SpcChannelEnd

Song_AngelsFear_Channel5:
  emit SpcPan, { pan = $80 }
  emit SpcChannelVolume, { volume = $96 }
  emit SpcInstrument, { slot = $24 }
  emit SpcPitchModulationOn
  emit SpcNotes, { events = [$D1] }
  emit SpcOctave, { octave = $06 }
  emit SpcNotes, { events = [$47] }
  emit SpcChannelVolume, { volume = $50 }
  emit SpcNotes, { events = [$47] }
  emit SpcChannelVolume, { volume = $3C }
  emit SpcNotes, { events = [$47] }
  emit SpcChannelVolume, { volume = $5F }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$92] }
  emit SpcChannelVolume, { volume = $50 }
  emit SpcNotes, { events = [$92] }
  emit SpcChannelVolume, { volume = $3C }
  emit SpcNotes, { events = [$92] }
  emit SpcChannelVolume, { volume = $96 }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$74] }
  emit SpcChannelVolume, { volume = $50 }
  emit SpcNotes, { events = [$74] }
  emit SpcChannelVolume, { volume = $3C }
  emit SpcNotes, { events = [$74] }
  emit SpcChannelVolume, { volume = $32 }
  emit SpcNotes, { events = [$74] }
  emit SpcChannelVolume, { volume = $2D }
  emit SpcNotes, { events = [$76] }
  emit SpcChannelVolume, { volume = $82 }
  emit SpcNotes, { events = [$0B] }
  emit SpcChannelVolume, { volume = $50 }
  emit SpcNotes, { events = [$0D] }
  emit SpcChannelVolume, { volume = $96 }
  emit SpcNotes, { events = [$29] }
  emit SpcChannelVolume, { volume = $50 }
  emit SpcNotes, { events = [$29] }
  emit SpcChannelVolume, { volume = $3C }
  emit SpcNotes, { events = [$29] }
  emit SpcChannelVolume, { volume = $96 }
  emit SpcNotes, { events = [$29] }
  emit SpcChannelVolume, { volume = $50 }
  emit SpcNotes, { events = [$2B] }
  emit SpcChannelVolume, { volume = $96 }
  emit SpcNotes, { events = [$47] }
  emit SpcChannelVolume, { volume = $50 }
  emit SpcNotes, { events = [$49] }
  emit SpcChannelVolume, { volume = $6E }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$92] }
  emit SpcChannelVolume, { volume = $50 }
  emit SpcNotes, { events = [$92] }
  emit SpcChannelVolume, { volume = $3C }
  emit SpcNotes, { events = [$92] }
  emit SpcChannelVolume, { volume = $32 }
  emit SpcNotes, { events = [$92] }
  emit SpcChannelVolume, { volume = $2D }
  emit SpcNotes, { events = [$92] }
  emit SpcChannelVolume, { volume = $28 }
  emit SpcNotes, { events = [$92] }
  emit SpcChannelVolume, { volume = $96 }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$47] }
  emit SpcChannelVolume, { volume = $50 }
  emit SpcNotes, { events = [$47] }
  emit SpcChannelVolume, { volume = $3C }
  emit SpcNotes, { events = [$47] }
  emit SpcChannelVolume, { volume = $5F }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$92] }
  emit SpcChannelVolume, { volume = $50 }
  emit SpcNotes, { events = [$92] }
  emit SpcChannelVolume, { volume = $3C }
  emit SpcNotes, { events = [$92] }
  emit SpcChannelVolume, { volume = $96 }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$74] }
  emit SpcChannelVolume, { volume = $50 }
  emit SpcNotes, { events = [$74] }
  emit SpcChannelVolume, { volume = $3C }
  emit SpcNotes, { events = [$74] }
  emit SpcChannelVolume, { volume = $32 }
  emit SpcNotes, { events = [$74] }
  emit SpcChannelVolume, { volume = $2D }
  emit SpcNotes, { events = [$76] }
  emit SpcChannelVolume, { volume = $82 }
  emit SpcNotes, { events = [$0B] }
  emit SpcChannelVolume, { volume = $50 }
  emit SpcNotes, { events = [$0D] }
  emit SpcChannelVolume, { volume = $82 }
  emit SpcNotes, { events = [$29] }
  emit SpcChannelVolume, { volume = $50 }
  emit SpcNotes, { events = [$2B] }
  emit SpcChannelVolume, { volume = $96 }
  emit SpcNotes, { events = [$47] }
  emit SpcChannelVolume, { volume = $50 }
  emit SpcNotes, { events = [$49] }
  emit SpcChannelVolume, { volume = $82 }
  emit SpcNotes, { events = [$29] }
  emit SpcChannelVolume, { volume = $50 }
  emit SpcNotes, { events = [$2B] }
  emit SpcChannelVolume, { volume = $6E }
  emit SpcNotes, { events = [$0B] }
  emit SpcChannelVolume, { volume = $50 }
  emit SpcNotes, { events = [$0D] }
  emit SpcChannelVolume, { volume = $82 }
  emit SpcNotes, { events = [$29] }
  emit SpcChannelVolume, { volume = $50 }
  emit SpcNotes, { events = [$29] }
  emit SpcChannelVolume, { volume = $3C }
  emit SpcNotes, { events = [$29] }
  emit SpcChannelVolume, { volume = $32 }
  emit SpcNotes, { events = [$29] }
  emit SpcChannelVolume, { volume = $2D }
  emit SpcNotes, { events = [$2B] }
  emit SpcChannelVolume, { volume = $96 }
  emit SpcNotes, { events = [$47] }
  emit SpcChannelVolume, { volume = $50 }
  emit SpcNotes, { events = [$49] }
  emit SpcChannelVolume, { volume = $96 }
  emit SpcNotes, { events = [$56] }
  emit SpcChannelVolume, { volume = $50 }
  emit SpcNotes, { events = [$56] }
  emit SpcChannelVolume, { volume = $3C }
  emit SpcNotes, { events = [$56] }
  emit SpcChannelVolume, { volume = $82 }
  emit SpcNotes, { events = [$0B] }
  emit SpcChannelVolume, { volume = $50 }
  emit SpcNotes, { events = [$0B] }
  emit SpcChannelVolume, { volume = $3C }
  emit SpcNotes, { events = [$0B] }
  emit SpcChannelVolume, { volume = $96 }
  emit SpcNotes, { events = [$92] }
  emit SpcChannelVolume, { volume = $50 }
  emit SpcNotes, { events = [$92] }
  emit SpcChannelVolume, { volume = $3C }
  emit SpcNotes, { events = [$92] }
  emit SpcChannelVolume, { volume = $32 }
  emit SpcNotes, { events = [$92] }
  emit SpcChannelVolume, { volume = $2D }
  emit SpcNotes, { events = [$94] }
  emit SpcChannelVolume, { volume = $82 }
  emit SpcNotes, { events = [$56] }
  emit SpcChannelVolume, { volume = $50 }
  emit SpcNotes, { events = [$58] }
  emit SpcChannelVolume, { volume = $96 }
  emit SpcNotes, { events = [$74] }
  emit SpcChannelVolume, { volume = $50 }
  emit SpcNotes, { events = [$76] }
  emit SpcChannelVolume, { volume = $96 }
  emit SpcNotes, { events = [$47] }
  emit SpcChannelVolume, { volume = $50 }
  emit SpcNotes, { events = [$49] }
  emit SpcChannelVolume, { volume = $96 }
  emit SpcNotes, { events = [$29] }
  emit SpcChannelVolume, { volume = $50 }
  emit SpcNotes, { events = [$2B] }
  emit SpcChannelVolume, { volume = $96 }
  emit SpcNotes, { events = [$47] }
  emit SpcChannelVolume, { volume = $50 }
  emit SpcNotes, { events = [$49] }
  emit SpcChannelVolume, { volume = $82 }
  emit SpcNotes, { events = [$0B] }
  emit SpcChannelVolume, { volume = $50 }
  emit SpcNotes, { events = [$0B] }
  emit SpcChannelVolume, { volume = $3C }
  emit SpcNotes, { events = [$0B] }
  emit SpcChannelVolume, { volume = $32 }
  emit SpcNotes, { events = [$0B] }
  emit SpcChannelVolume, { volume = $2D }
  emit SpcNotes, { events = [$0D] }
  emit SpcChannelVolume, { volume = $82 }
  emit SpcNotes, { events = [$0B] }
  emit SpcChannelVolume, { volume = $50 }
  emit SpcNotes, { events = [$0D] }
  emit SpcChannelVolume, { volume = $96 }
  emit SpcNotes, { events = [$38] }
  emit SpcChannelVolume, { volume = $50 }
  emit SpcNotes, { events = [$3A] }
  emit SpcChannelVolume, { volume = $96 }
  emit SpcNotes, { events = [$0B] }
  emit SpcChannelVolume, { volume = $50 }
  emit SpcNotes, { events = [$0D] }
  emit SpcChannelVolume, { volume = $96 }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$A1] }
  emit SpcChannelVolume, { volume = $50 }
  emit SpcNotes, { events = [$A3] }
  emit SpcChannelVolume, { volume = $96 }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0B] }
  emit SpcChannelVolume, { volume = $50 }
  emit SpcNotes, { events = [$0D] }
  emit SpcChannelVolume, { volume = $82 }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$74] }
  emit SpcChannelVolume, { volume = $50 }
  emit SpcNotes, { events = [$74] }
  emit SpcChannelVolume, { volume = $3C }
  emit SpcNotes, { events = [$74] }
  emit SpcChannelVolume, { volume = $32 }
  emit SpcNotes, { events = [$74] }
  emit SpcChannelVolume, { volume = $2D }
  emit SpcNotes, { events = [$76] }
  emit SpcChannelVolume, { volume = $82 }
  emit SpcNotes, { events = [$56] }
  emit SpcChannelVolume, { volume = $50 }
  emit SpcNotes, { events = [$58] }
  emit SpcChannelVolume, { volume = $6E }
  emit SpcNotes, { events = [$74] }
  emit SpcChannelVolume, { volume = $50 }
  emit SpcNotes, { events = [$74] }
  emit SpcChannelVolume, { volume = $3C }
  emit SpcNotes, { events = [$74] }
  emit SpcChannelVolume, { volume = $32 }
  emit SpcNotes, { events = [$74] }
  emit SpcChannelVolume, { volume = $2D }
  emit SpcNotes, { events = [$74] }
  emit SpcChannelVolume, { volume = $28 }
  emit SpcNotes, { events = [$74] }
  emit SpcChannelVolume, { volume = $24 }
  emit SpcNotes, { events = [$74] }
  emit SpcChannelVolume, { volume = $20 }
  emit SpcNotes, { events = [$74] }
  emit SpcChannelVolume, { volume = $1C }
  emit SpcNotes, { events = [$74] }
  emit SpcChannelVolume, { volume = $19 }
  emit SpcNotes, { events = [$74] }
  emit SpcChannelVolume, { volume = $14 }
  emit SpcNotes, { events = [$74] }
  emit SpcChannelVolume, { volume = $10 }
  emit SpcNotes, { events = [$74] }
  emit SpcPitchSlide, { parameters = [$56, $60] }
  emit SpcOctaveIncrement
  emit SpcChannelVolume, { volume = $6E }
  emit SpcNotes, { events = [$93] }
  emit SpcChannelVolume, { volume = $37 }
  emit SpcNotes, { events = [$93] }
  emit SpcChannelVolume, { volume = $6E }
  emit SpcNotes, { events = [$2A] }
  emit SpcChannelVolume, { volume = $37 }
  emit SpcNotes, { events = [$2A] }
  emit SpcChannelVolume, { volume = $6E }
  emit SpcNotes, { events = [$48] }
  emit SpcChannelVolume, { volume = $37 }
  emit SpcNotes, { events = [$48] }
  emit SpcChannelVolume, { volume = $6E }
  emit SpcNotes, { events = [$75] }
  emit SpcChannelVolume, { volume = $37 }
  emit SpcNotes, { events = [$75] }
  emit SpcChannelVolume, { volume = $6E }
  emit SpcNotes, { events = [$93] }
  emit SpcChannelVolume, { volume = $37 }
  emit SpcNotes, { events = [$93] }
  emit SpcChannelVolume, { volume = $6E }
  emit SpcNotes, { events = [$2A] }
  emit SpcChannelVolume, { volume = $37 }
  emit SpcNotes, { events = [$2A] }
  emit SpcChannelVolume, { volume = $6E }
  emit SpcNotes, { events = [$48] }
  emit SpcChannelVolume, { volume = $37 }
  emit SpcNotes, { events = [$48] }
  emit SpcChannelVolume, { volume = $6E }
  emit SpcNotes, { events = [$B1] }
  emit SpcChannelVolume, { volume = $37 }
  emit SpcNotes, { events = [$B1] }
  emit SpcChannelVolume, { volume = $6E }
  emit SpcNotes, { events = [$93] }
  emit SpcChannelVolume, { volume = $37 }
  emit SpcNotes, { events = [$93] }
  emit SpcChannelVolume, { volume = $6E }
  emit SpcNotes, { events = [$0C] }
  emit SpcChannelVolume, { volume = $37 }
  emit SpcNotes, { events = [$0C] }
  emit SpcChannelVolume, { volume = $6E }
  emit SpcNotes, { events = [$2A] }
  emit SpcChannelVolume, { volume = $37 }
  emit SpcNotes, { events = [$2A] }
  emit SpcChannelVolume, { volume = $6E }
  emit SpcNotes, { events = [$75] }
  emit SpcChannelVolume, { volume = $37 }
  emit SpcNotes, { events = [$75] }
  emit SpcChannelVolume, { volume = $6E }
  emit SpcNotes, { events = [$66] }
  emit SpcChannelVolume, { volume = $37 }
  emit SpcNotes, { events = [$66] }
  emit SpcChannelVolume, { volume = $6E }
  emit SpcNotes, { events = [$2A] }
  emit SpcChannelVolume, { volume = $37 }
  emit SpcNotes, { events = [$2A] }
  emit SpcChannelVolume, { volume = $6E }
  emit SpcNotes, { events = [$0C] }
  emit SpcChannelVolume, { volume = $37 }
  emit SpcNotes, { events = [$0C] }
  emit SpcChannelVolume, { volume = $6E }
  emit SpcNotes, { events = [$48] }
  emit SpcChannelVolume, { volume = $37 }
  emit SpcNotes, { events = [$48] }
  emit SpcChannelVolume, { volume = $6E }
  emit SpcNotes, { events = [$93] }
  emit SpcChannelVolume, { volume = $37 }
  emit SpcNotes, { events = [$93] }
  emit SpcChannelVolume, { volume = $6E }
  emit SpcNotes, { events = [$2A] }
  emit SpcChannelVolume, { volume = $37 }
  emit SpcNotes, { events = [$2A] }
  emit SpcChannelVolume, { volume = $6E }
  emit SpcNotes, { events = [$48] }
  emit SpcChannelVolume, { volume = $37 }
  emit SpcNotes, { events = [$48] }
  emit SpcChannelVolume, { volume = $6E }
  emit SpcNotes, { events = [$75] }
  emit SpcChannelVolume, { volume = $37 }
  emit SpcNotes, { events = [$75] }
  emit SpcChannelVolume, { volume = $6E }
  emit SpcNotes, { events = [$93] }
  emit SpcChannelVolume, { volume = $37 }
  emit SpcNotes, { events = [$93] }
  emit SpcChannelVolume, { volume = $6E }
  emit SpcNotes, { events = [$2A] }
  emit SpcChannelVolume, { volume = $37 }
  emit SpcNotes, { events = [$2A] }
  emit SpcChannelVolume, { volume = $6E }
  emit SpcNotes, { events = [$48] }
  emit SpcChannelVolume, { volume = $37 }
  emit SpcNotes, { events = [$48] }
  emit SpcChannelVolume, { volume = $6E }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0C] }
  emit SpcChannelVolume, { volume = $37 }
  emit SpcNotes, { events = [$0C] }
  emit SpcChannelVolume, { volume = $6E }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$A2] }
  emit SpcChannelVolume, { volume = $37 }
  emit SpcNotes, { events = [$A2] }
  emit SpcChannelVolume, { volume = $6E }
  emit SpcNotes, { events = [$2A] }
  emit SpcChannelVolume, { volume = $37 }
  emit SpcNotes, { events = [$2A] }
  emit SpcChannelVolume, { volume = $6E }
  emit SpcNotes, { events = [$57] }
  emit SpcChannelVolume, { volume = $37 }
  emit SpcNotes, { events = [$57] }
  emit SpcChannelVolume, { volume = $6E }
  emit SpcNotes, { events = [$75] }
  emit SpcChannelVolume, { volume = $37 }
  emit SpcNotes, { events = [$75] }
  emit SpcChannelVolume, { volume = $6E }
  emit SpcNotes, { events = [$A2] }
  emit SpcChannelVolume, { volume = $37 }
  emit SpcNotes, { events = [$A2] }
  emit SpcChannelVolume, { volume = $6E }
  emit SpcNotes, { events = [$48] }
  emit SpcChannelVolume, { volume = $37 }
  emit SpcNotes, { events = [$48] }
  emit SpcChannelVolume, { volume = $6E }
  emit SpcNotes, { events = [$57] }
  emit SpcChannelVolume, { volume = $37 }
  emit SpcNotes, { events = [$57] }
  emit SpcChannelVolume, { volume = $6E }
  emit SpcNotes, { events = [$75] }
  emit SpcChannelVolume, { volume = $37 }
  emit SpcNotes, { events = [$75] }
  emit SpcChannelVolume, { volume = $6E }
  emit SpcNotes, { events = [$93] }
  emit SpcChannelVolume, { volume = $37 }
  emit SpcNotes, { events = [$93] }
  emit SpcChannelVolume, { volume = $6E }
  emit SpcNotes, { events = [$57] }
  emit SpcChannelVolume, { volume = $37 }
  emit SpcNotes, { events = [$57] }
  emit SpcChannelVolume, { volume = $6E }
  emit SpcNotes, { events = [$75] }
  emit SpcChannelVolume, { volume = $37 }
  emit SpcNotes, { events = [$75] }
  emit SpcChannelVolume, { volume = $6E }
  emit SpcNotes, { events = [$2A] }
  emit SpcChannelVolume, { volume = $37 }
  emit SpcNotes, { events = [$2A] }
  emit SpcChannelVolume, { volume = $6E }
  emit SpcNotes, { events = [$93] }
  emit SpcChannelVolume, { volume = $37 }
  emit SpcNotes, { events = [$93] }
  emit SpcChannelVolume, { volume = $6E }
  emit SpcNotes, { events = [$57] }
  emit SpcChannelVolume, { volume = $37 }
  emit SpcNotes, { events = [$57] }
  emit SpcChannelVolume, { volume = $6E }
  emit SpcNotes, { events = [$75] }
  emit SpcChannelVolume, { volume = $37 }
  emit SpcNotes, { events = [$75] }
  emit SpcChannelVolume, { volume = $6E }
  emit SpcNotes, { events = [$2A] }
  emit SpcChannelVolume, { volume = $37 }
  emit SpcNotes, { events = [$2A] }
  emit SpcChannelVolume, { volume = $6E }
  emit SpcNotes, { events = [$75] }
  emit SpcChannelVolume, { volume = $37 }
  emit SpcNotes, { events = [$75] }
  emit SpcChannelVolume, { volume = $6E }
  emit SpcNotes, { events = [$0C] }
  emit SpcChannelVolume, { volume = $37 }
  emit SpcNotes, { events = [$0C] }
  emit SpcChannelVolume, { volume = $6E }
  emit SpcNotes, { events = [$2A] }
  emit SpcChannelVolume, { volume = $37 }
  emit SpcNotes, { events = [$2A] }
  emit SpcChannelVolume, { volume = $6E }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$B1] }
  emit SpcChannelVolume, { volume = $37 }
  emit SpcNotes, { events = [$B1] }
  emit SpcChannelVolume, { volume = $6E }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$75] }
  emit SpcChannelVolume, { volume = $37 }
  emit SpcNotes, { events = [$75] }
  emit SpcChannelVolume, { volume = $6E }
  emit SpcNotes, { events = [$0C] }
  emit SpcChannelVolume, { volume = $37 }
  emit SpcNotes, { events = [$0C] }
  emit SpcChannelVolume, { volume = $6E }
  emit SpcNotes, { events = [$2A] }
  emit SpcChannelVolume, { volume = $37 }
  emit SpcNotes, { events = [$2A] }
  emit SpcChannelVolume, { volume = $4B }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$75] }
  emit SpcChannelVolume, { volume = $32 }
  emit SpcNotes, { events = [$75] }
  emit SpcChannelVolume, { volume = $5F }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$39] }
  emit SpcChannelVolume, { volume = $37 }
  emit SpcNotes, { events = [$39] }
  emit SpcChannelVolume, { volume = $6E }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$A2] }
  emit SpcChannelVolume, { volume = $37 }
  emit SpcNotes, { events = [$A2] }
  emit SpcChannelVolume, { volume = $6E }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0C] }
  emit SpcChannelVolume, { volume = $37 }
  emit SpcNotes, { events = [$0C] }
  emit SpcChannelVolume, { volume = $6E }
  emit SpcNotes, { events = [$57] }
  emit SpcChannelVolume, { volume = $37 }
  emit SpcNotes, { events = [$57] }
  emit SpcChannelVolume, { volume = $6E }
  emit SpcNotes, { events = [$A2] }
  emit SpcChannelVolume, { volume = $37 }
  emit SpcNotes, { events = [$A2] }
  emit SpcChannelVolume, { volume = $6E }
  emit SpcNotes, { events = [$39] }
  emit SpcChannelVolume, { volume = $37 }
  emit SpcNotes, { events = [$39] }
  emit SpcChannelVolume, { volume = $6E }
  emit SpcNotes, { events = [$57] }
  emit SpcChannelVolume, { volume = $37 }
  emit SpcNotes, { events = [$57] }
  emit SpcChannelVolume, { volume = $6E }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$A2] }
  emit SpcChannelVolume, { volume = $37 }
  emit SpcNotes, { events = [$A2] }
  emit SpcChannelVolume, { volume = $6E }
  emit SpcOctaveIncrement
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0D] }
  emit SpcChannelVolume, { volume = $50 }
  emit SpcNotes, { events = [$0D] }
  emit SpcChannelVolume, { volume = $6E }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$76] }
  emit SpcChannelVolume, { volume = $50 }
  emit SpcNotes, { events = [$76] }
  emit SpcChannelVolume, { volume = $6E }
  emit SpcNotes, { events = [$A3] }
  emit SpcChannelVolume, { volume = $50 }
  emit SpcNotes, { events = [$A3] }
  emit SpcChannelVolume, { volume = $6E }
  emit SpcNotes, { events = [$58] }
  emit SpcChannelVolume, { volume = $50 }
  emit SpcNotes, { events = [$58] }
  emit SpcChannelVolume, { volume = $6E }
  emit SpcNotes, { events = [$76] }
  emit SpcChannelVolume, { volume = $50 }
  emit SpcNotes, { events = [$76] }
  emit SpcChannelVolume, { volume = $6E }
  emit SpcNotes, { events = [$2B] }
  emit SpcChannelVolume, { volume = $50 }
  emit SpcNotes, { events = [$2B] }
  emit SpcChannelVolume, { volume = $6E }
  emit SpcNotes, { events = [$0E] }
  emit SpcChannelVolume, { volume = $50 }
  emit SpcNotes, { events = [$0E] }
  emit SpcChannelVolume, { volume = $6E }
  emit SpcNotes, { events = [$59] }
  emit SpcChannelVolume, { volume = $50 }
  emit SpcNotes, { events = [$59] }
  emit SpcChannelVolume, { volume = $6E }
  emit SpcNotes, { events = [$77] }
  emit SpcChannelVolume, { volume = $50 }
  emit SpcNotes, { events = [$77] }
  emit SpcChannelVolume, { volume = $6E }
  emit SpcNotes, { events = [$95] }
  emit SpcChannelVolume, { volume = $50 }
  emit SpcNotes, { events = [$95] }
  emit SpcChannelVolume, { volume = $6E }
  emit SpcNotes, { events = [$2C] }
  emit SpcChannelVolume, { volume = $73 }
  emit SpcNotes, { events = [$4A] }
  emit SpcChannelVolume, { volume = $78 }
  emit SpcNotes, { events = [$59] }
  emit SpcChannelVolume, { volume = $7D }
  emit SpcNotes, { events = [$77] }
  emit SpcChannelVolume, { volume = $82 }
  emit SpcNotes, { events = [$95] }
  emit SpcChannelVolume, { volume = $87 }
  emit SpcNotes, { events = [$B3] }
  emit SpcChannelVolume, { volume = $87 }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0E] }
  emit SpcChannelVolume, { volume = $87 }
  emit SpcNotes, { events = [$2C] }
  emit SpcChannelVolume, { volume = $82 }
  emit SpcNotes, { events = [$0D, $2B] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$B2] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0D] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$94, $B2, $76, $94, $58] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0D, $2B] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$B2] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0D] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$94, $B2, $76, $94, $58] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0D, $2B] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$B2] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0D] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$94, $B2, $76, $94, $58] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0D, $2B] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$B2] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0D] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$94, $B2, $76, $94, $58] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0D, $2B] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$B2] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0D] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$94, $B2, $76, $94, $58, $76, $49, $58, $76, $94, $67, $76] }
  emit SpcNotes, { events = [$49, $67, $2B, $49, $0D, $76, $94, $67, $76, $49, $67, $2B] }
  emit SpcNotes, { events = [$49, $0D, $76, $94, $67, $76, $49, $67, $2B, $49, $0D, $76] }
  emit SpcNotes, { events = [$94, $67, $76, $49, $67, $2B, $49, $0D, $76, $94, $67, $76] }
  emit SpcNotes, { events = [$49, $67, $2B, $49, $67, $76, $94, $B2] }
  emit SpcChannelVolume, { volume = $6E }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0D, $2B] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$B2] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0D] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$94, $B2, $76, $94, $58] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0D, $2B] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$B2] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0D] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$94, $B2, $76, $94, $58] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0D, $2B] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$B2] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0D] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$94, $B2, $76, $94, $58] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0D, $2B] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$B2] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0D] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$94, $B2, $76, $94, $58] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0D, $2B] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$B2] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0D] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$94, $B2, $76, $94, $B2] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0D, $2B, $67] }
  emit SpcChannelVolume, { volume = $7D }
  emit SpcNotes, { events = [$49, $67, $2B, $49, $0D, $2B] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$B2] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0D] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$94] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$49, $67, $2B, $49, $0D, $2B] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$B2] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0D] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$94] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$49, $67, $2B, $49, $0D, $2B] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$B2] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0D] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$94] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$49, $67, $2B, $49, $0D, $2B] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$B2] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0D] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$94, $B2, $76, $94, $67, $76, $49, $67, $2B, $49, $0D, $2B] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$B2] }
  emit SpcPitchSlideOff
  emit SpcPan, { pan = $80 }
  emit SpcNotes, { events = [$C3, $C7, $CD] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$48, $57] }
  emit SpcChannelVolume, { volume = $96 }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0C] }
  emit SpcChannelVolume, { volume = $50 }
  emit SpcNotes, { events = [$0C] }
  emit SpcChannelVolume, { volume = $3C }
  emit SpcNotes, { events = [$0C] }
  emit SpcChannelVolume, { volume = $32 }
  emit SpcNotes, { events = [$0C] }
  emit SpcChannelVolume, { volume = $2D }
  emit SpcNotes, { events = [$0C] }
  emit SpcChannelVolume, { volume = $28 }
  emit SpcNotes, { events = [$0C] }
  emit SpcChannelVolume, { volume = $24 }
  emit SpcNotes, { events = [$0C] }
  emit SpcChannelVolume, { volume = $20 }
  emit SpcNotes, { events = [$0C] }
  emit SpcChannelVolume, { volume = $1C }
  emit SpcNotes, { events = [$0C] }
  emit SpcChannelVolume, { volume = $19 }
  emit SpcNotes, { events = [$0C] }
  emit SpcChannelVolume, { volume = $14 }
  emit SpcNotes, { events = [$0C] }
  emit SpcChannelVolume, { volume = $10 }
  emit SpcNotes, { events = [$0C] }
  emit SpcChannelVolume, { volume = $0D }
  emit SpcNotes, { events = [$0C] }
  emit SpcChannelVolume, { volume = $06 }
  emit SpcNotes, { events = [$0C] }
  emit SpcChannelVolume, { volume = $03 }
  emit SpcNotes, { events = [$0C, $0C] }
  emit SpcChannelVolume, { volume = $6E }
  emit SpcInstrument, { slot = $21 }
  emit SpcPan, { pan = $80 }
  emit SpcADSRAttack, { value = $07 }
  emit SpcADSRSustainRate, { value = $08 }
  emit SpcOctaveDecrement
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$3C] }
  emit SpcChannelEnd

Song_AngelsFear_Channel6:
  emit SpcPan, { pan = $C0 }
  emit SpcPitchModulationOn
  emit SpcNotes, { events = [$D1] }
  emit SpcChannelVolume, { volume = $00 }
  emit SpcInstrument, { slot = $23 }
  emit SpcADSRAttack, { value = $0A }
  emit SpcADSRSustainRate, { value = $0A }
  emit SpcVibrato, { parameters = [$02, $10, $C4] }
  emit SpcOctave, { octave = $05 }
  emit SpcNotes, { events = [$44] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$8F] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$70, $0A, $26, $28, $46] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$8C] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$44] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$8F] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$70, $0A, $28, $46, $28, $0A, $25, $46, $53, $08, $8E, $55] }
  emit SpcNotes, { events = [$73, $46, $28, $46, $07, $0A, $37, $0A] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$A0] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0A] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$70, $55, $6B] }
  emit SpcADSRAttack, { value = $08 }
  emit SpcOctaveIncrement
  emit SpcChannelVolume, { volume = $58 }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$44] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$8F] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$70, $0A, $26, $28, $46] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$8C] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$44] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$8F] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$70, $0A, $28, $46, $28, $0A, $25, $46, $53, $08, $8E, $55] }
  emit SpcNotes, { events = [$73, $46, $28, $46, $07, $0A, $37, $0A] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$A0] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0A] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$70, $A0] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$02] }
  emit SpcPan, { pan = $C0 }
  emit SpcVibratoOff
  emit SpcChannelVolume, { volume = $A0 }
  emit SpcInstrument, { slot = $21 }
  emit SpcADSRSustainRate, { value = $07 }
  emit SpcNotes, { events = [$05, $23, $05, $23, $41, $5F, $6E, $5F] }
  emit SpcChannelVolume, { volume = $A5 }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$8C, $AA, $8C, $AA] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$05, $23, $05, $23] }
  emit SpcPan, { pan = $E3 }
  emit SpcChannelVolume, { volume = $46 }
  emit SpcInstrument, { slot = $23 }
  emit SpcADSRAttack, { value = $0A }
  emit SpcADSRSustainRate, { value = $0A }
  emit SpcVibrato, { parameters = [$0A, $10, $C4] }
  emit SpcNotes, { events = [$0A] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$AF, $91, $73, $8E, $46, $71, $8F, $08, $26, $43, $57, $48] }
  emit SpcNotes, { events = [$1F] }
  emit SpcChannelVolume, { volume = $6E }
  emit SpcInstrument, { slot = $21 }
  emit SpcADSRAttack, { value = $07 }
  emit SpcADSRSustainRate, { value = $08 }
  emit SpcVibratoOff
  emit SpcNotes, { events = [$00] }
  emit SpcChannelEnd

Song_AngelsFear_Channel7:
  emit SpcPan, { pan = $C0 }
  emit SpcPitchModulationOn
  emit SpcNotes, { events = [$D1] }
  emit SpcChannelVolume, { volume = $28 }
  emit SpcInstrument, { slot = $22 }
  emit SpcADSRAttack, { value = $05 }
  emit SpcADSRSustainRate, { value = $07 }
  emit SpcOctave, { octave = $05 }
  emit SpcNotes, { events = [$04, $28, $46, $62, $73, $64, $25] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$AF] }
  emit SpcChannelVolume, { volume = $3C }
  emit SpcADSRAttack, { value = $05 }
  emit SpcADSRSustainRate, { value = $07 }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$04] }
  emit SpcADSRAttack, { value = $06 }
  emit SpcNotes, { events = [$28, $46, $53, $A0, $91, $70, $46, $4F, $46, $28, $04] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$73, $91, $9B, $52, $82, $6B, $C3, $C3, $C3] }
  emit SpcPan, { pan = $80 }
  emit SpcOctave, { octave = $06 }
  emit SpcInstrument, { slot = $25 }
  emit SpcChannelVolume, { volume = $E1 }
  emit SpcNotes, { events = [$C4] }
  emit SpcADSRAttack, { value = $02 }
  emit SpcADSRSustainRate, { value = $03 }
  emit SpcNotes, { events = [$CD, $07] }
  emit SpcPan, { pan = $E3 }
  emit SpcChannelVolume, { volume = $96 }
  emit SpcInstrument, { slot = $21 }
  emit SpcADSRSustainRate, { value = $07 }
  emit SpcOctave, { octave = $05 }
  emit SpcNotes, { events = [$55, $0A] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$AF] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0A, $73, $0A] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$AF] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0A, $55, $0A] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$AF] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0A, $73, $0A] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$AF] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0A] }
  emit SpcChannelVolume, { volume = $91 }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0A] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$AF, $91, $73, $46, $AF, $91, $73, $46, $AF, $91, $73, $46] }
  emit SpcNotes, { events = [$AF, $91, $73] }
  emit SpcChannelVolume, { volume = $A0 }
  emit SpcNotes, { events = [$50, $6E, $50, $6E, $8C, $AA, $8C, $AA] }
  emit SpcChannelVolume, { volume = $46 }
  emit SpcInstrument, { slot = $22 }
  emit SpcADSRAttack, { value = $09 }
  emit SpcADSRSustainRate, { value = $07 }
  emit SpcPan, { pan = $C0 }
  emit SpcNotes, { events = [$55, $46, $28, $0A, $25] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$91] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$08, $26] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$71, $8F, $AC] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0C] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$B1, $88] }
  emit SpcChannelVolume, { volume = $6E }
  emit SpcInstrument, { slot = $21 }
  emit SpcADSRAttack, { value = $07 }
  emit SpcADSRSustainRate, { value = $08 }
  emit SpcNotes, { events = [$A5] }
  emit SpcChannelEnd

Song_AngelsFear_Channel8:
  emit SpcPan, { pan = $80 }
  emit SpcChannelVolume, { volume = $73 }
  emit SpcInstrument, { slot = $25 }
  emit SpcPitchModulationOn
  emit SpcNotes, { events = [$D0, $C3, $C3, $C3, $C4] }
  emit SpcADSRAttack, { value = $02 }
  emit SpcADSRSustainRate, { value = $0B }
  emit SpcOctave, { octave = $06 }
  emit SpcNotes, { events = [$05, $B4, $C3, $C3] }
  emit SpcChannelVolume, { volume = $46 }
  emit SpcADSRAttack, { value = $01 }
  emit SpcADSRSustainRate, { value = $06 }
  emit SpcNotes, { events = [$C5, $05, $BC, $BE, $C0] }
  emit SpcChannelVolume, { volume = $DC }
  emit SpcADSRAttack, { value = $07 }
  emit SpcADSRSustainRate, { value = $0A }
  emit SpcNotes, { events = [$0C, $B4, $C3, $C3, $C3] }
  emit SpcChannelVolume, { volume = $96 }
  emit SpcInstrument, { slot = $21 }
  emit SpcADSRAttack, { value = $07 }
  emit SpcADSRSustainRate, { value = $07 }
  emit SpcPan, { pan = $A0 }
  emit SpcOctave, { octave = $05 }
  emit SpcNotes, { events = [$55, $46, $28, $0A, $25] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$91] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$08, $26] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$71, $8F, $AC] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0C] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$B1, $88] }
  emit SpcChannelVolume, { volume = $6E }
  emit SpcADSRAttack, { value = $07 }
  emit SpcADSRSustainRate, { value = $08 }
  emit SpcNotes, { events = [$87] }
  emit SpcChannelEnd

Song_AngelsFear_End:
