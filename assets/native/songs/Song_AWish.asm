; SONG-24 - A Wish.
  emit SpcSongHeader, {
    payload_bytes = Song_AWish_End - Song_AWish - 2,
    pointer_origin = (Song_AWish_Channel1 & $FFFF),
    channel_starts = [
      (Song_AWish_Channel1 & $FFFF), (Song_AWish_Channel2 & $FFFF),
      (Song_AWish_Channel3 & $FFFF), (Song_AWish_Channel4 & $FFFF),
      (Song_AWish_Channel5 & $FFFF), (Song_AWish_Channel6 & $FFFF),
      (Song_AWish_End & $FFFF), (Song_AWish_End & $FFFF)
    ],
    channel_end = (Song_AWish_End & $FFFF)
  }

Song_AWish_Channel1:
  emit SpcGlobalVolume, { volume = $AA }
  emit SpcVibrato, { parameters = [$08, $13, $C4] }

Song_AWish_Phrase01:
  emit SpcTempo, { tempo = $44 }
  emit SpcPan, { pan = $80 }
  emit SpcChannelVolume, { volume = $64 }
  emit SpcInstrument, { slot = $20 }
  emit SpcPitchModulationOn
  emit SpcADSRAttack, { value = $06 }
  emit SpcADSRSustainRate, { value = $0C }
  emit SpcNotes, { events = [$C8, $CF] }
  emit SpcOctave, { octave = $06 }
  emit SpcNotes, { events = [$6D, $BE, $C0, $C8, $CF, $40, $BE, $C0, $C8, $CF, $6D, $BE] }
  emit SpcNotes, { events = [$C0, $C8, $CF, $40, $BE, $C0, $C8, $CF, $70, $C0, $CF, $25] }
  emit SpcNotes, { events = [$C0, $C8, $CF, $43, $C0, $CF] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$8E, $C0, $C8, $CF] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$70, $C0, $CF, $25, $C0, $C8, $CF, $43, $C0, $CF] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$8E, $C0, $44, $20, $BC, $08, $20, $BC, $C8, $CF] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$8B, $BE, $C0, $C8, $CF, $6D, $BE, $C0, $C8, $CF, $91, $C0] }
  emit SpcNotes, { events = [$AD, $8C, $6D, $53, $41, $22, $08] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$AA] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$08] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$AD, $8C] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$05, $20, $05, $1F, $20, $05, $1F] }
  emit SpcJump, { target = (Song_AWish_Phrase01 & $FFFF) }

Song_AWish_Channel2:
  emit SpcVibrato, { parameters = [$08, $14, $C4] }

Song_AWish_Phrase02:
  emit SpcPan, { pan = $8A }
  emit SpcChannelVolume, { volume = $64 }
  emit SpcInstrument, { slot = $20 }
  emit SpcPitchModulationOn
  emit SpcADSRAttack, { value = $06 }
  emit SpcADSRSustainRate, { value = $0C }
  emit SpcOctave, { octave = $04 }
  emit SpcNotes, { events = [$8F] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$44, $6B] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$53] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$08, $4D] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$8F] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$44, $6B] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$53] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$08, $4D] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$71] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$26, $6E, $23] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$53] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$08, $41, $05] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$71] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$26, $6E, $23] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$53] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$08, $41, $08] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$AD, $8F, $6B, $BC, $53, $6B, $BC, $4C, $3D, $4C, $3D, $1F] }
  emit SpcNotes, { events = [$01] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$97, $97] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$01, $01] }
  emit SpcJump, { target = (Song_AWish_Phrase02 & $FFFF) }

Song_AWish_Channel3:
  emit SpcVibrato, { parameters = [$08, $13, $C4] }

Song_AWish_Phrase03:
  emit SpcPan, { pan = $94 }
  emit SpcChannelVolume, { volume = $64 }
  emit SpcInstrument, { slot = $20 }
  emit SpcPitchModulationOn
  emit SpcADSRAttack, { value = $06 }
  emit SpcADSRSustainRate, { value = $0C }
  emit SpcNotes, { events = [$C4, $C4, $C4, $C4, $C4, $C4, $C4, $C4, $C4, $C4, $CB] }
  emit SpcOctave, { octave = $05 }
  emit SpcNotes, { events = [$40, $41, $CB, $22, $23, $CB, $3E, $44, $CB, $22, $23, $CB] }
  emit SpcNotes, { events = [$04, $05, $CB] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$6D, $6E, $CB, $4D, $BC, $CB, $4D, $BC, $CB, $6B, $BC, $CB] }
  emit SpcNotes, { events = [$6B, $71] }
  emit SpcJump, { target = (Song_AWish_Phrase03 & $FFFF) }

Song_AWish_Channel4:
  emit SpcVibrato, { parameters = [$08, $13, $C4] }

Song_AWish_Phrase04:
  emit SpcPan, { pan = $62 }
  emit SpcChannelVolume, { volume = $64 }
  emit SpcInstrument, { slot = $20 }
  emit SpcPitchModulationOn
  emit SpcADSRAttack, { value = $06 }
  emit SpcADSRSustainRate, { value = $0C }
  emit SpcNotes, { events = [$C4, $C4, $C4, $C4, $C4, $C4, $C4, $C4, $C4, $C4, $C8] }
  emit SpcOctave, { octave = $05 }
  emit SpcNotes, { events = [$89, $C8, $6B, $C8, $89, $C8, $6B, $C8, $4D, $C8] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$A7, $C8, $98, $C8, $98, $C8] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$02, $C8, $05, $05] }
  emit SpcJump, { target = (Song_AWish_Phrase04 & $FFFF) }

Song_AWish_Channel5:
  emit SpcVibrato, { parameters = [$08, $14, $C4] }

Song_AWish_Phrase05:
  emit SpcPan, { pan = $6C }
  emit SpcChannelVolume, { volume = $64 }
  emit SpcInstrument, { slot = $20 }
  emit SpcPitchModulationOn
  emit SpcADSRAttack, { value = $06 }
  emit SpcADSRSustainRate, { value = $0C }
  emit SpcNotes, { events = [$C4, $C4, $C4, $C4, $C4, $C4, $C4, $C4, $C4, $C4, $C4, $C4] }
  emit SpcNotes, { events = [$C4, $C4, $C4, $C4, $C7] }
  emit SpcOctave, { octave = $05 }
  emit SpcNotes, { events = [$53, $CB] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$53, $8F, $53] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$9E, $53, $08] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$71, $C7] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$53, $CB] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$53, $8F, $53, $08] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$71, $CB, $CB] }
  emit SpcJump, { target = (Song_AWish_Phrase05 & $FFFF) }

Song_AWish_Channel6:
  emit SpcVibrato, { parameters = [$08, $13, $C4] }

Song_AWish_Phrase06:
  emit SpcPan, { pan = $76 }
  emit SpcChannelVolume, { volume = $64 }
  emit SpcInstrument, { slot = $20 }
  emit SpcPitchModulationOn
  emit SpcADSRAttack, { value = $06 }
  emit SpcADSRSustainRate, { value = $0C }
  emit SpcNotes, { events = [$C8, $D1] }
  emit SpcOctave, { octave = $06 }
  emit SpcNotes, { events = [$04, $BE, $C0, $C2, $C8, $D1] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$8B, $BE, $C0, $C2, $C8, $D1] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$04, $BE, $C0, $C2, $C8, $D1] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$8B, $BE, $C0, $C2, $C8, $D1, $AF, $C0, $C2] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$08, $D1] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$AF, $C0, $C2, $71, $C8, $D1] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0A, $C0, $C2] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$AD, $D1, $73, $C0, $C2, $BC, $C8, $D1, $AF, $C0, $C2] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$08, $D1] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$AF, $C0, $C2, $71, $C8, $D1] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0A, $C0, $C2] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$AD, $D1, $73, $C0, $C2, $D1, $28, $C0, $C2, $08] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$A7, $BC, $8F, $A7, $BC, $C8, $D1] }
  emit SpcOctaveIncrement
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$04, $BE, $C0, $C2, $C8, $D1] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$A9, $BE, $C0, $C2, $C8, $D1] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$04, $BE, $C0, $C2, $C8, $D1] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$A9, $BE, $C0, $C2, $C8, $D1, $8B, $BE, $C0, $C2, $C8, $D1] }
  emit SpcNotes, { events = [$40, $BE, $C0, $C2, $C8, $D1, $22, $BE, $C0, $C2, $C8, $D1] }
  emit SpcNotes, { events = [$22, $BE, $C0, $C2, $C8, $D1, $22, $BE, $C0, $C2, $C8, $D1] }
  emit SpcNotes, { events = [$22, $BE, $C0, $C2] }
  emit SpcJump, { target = (Song_AWish_Phrase06 & $FFFF) }

Song_AWish_End:
