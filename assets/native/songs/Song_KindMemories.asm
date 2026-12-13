; SONG-29 - Kind Memories / Fond Memories.
  emit SpcSongHeader, {
    payload_bytes = Song_KindMemories_End - Song_KindMemories - 2,
    pointer_origin = (Song_KindMemories_Channel1 & $FFFF),
    channel_starts = [
      (Song_KindMemories_Channel1 & $FFFF), (Song_KindMemories_Channel2 & $FFFF),
      (Song_KindMemories_Channel3 & $FFFF), (Song_KindMemories_Channel4 & $FFFF),
      (Song_KindMemories_Channel5 & $FFFF), (Song_KindMemories_Channel6 & $FFFF),
      (Song_KindMemories_Channel7 & $FFFF), (Song_KindMemories_End & $FFFF)
    ],
    channel_end = (Song_KindMemories_End & $FFFF)
  }

Song_KindMemories_Channel1:
  emit SpcTempo, { tempo = $23 }
  emit SpcGlobalVolume, { volume = $50 }

Song_KindMemories_Phrase01:
  emit SpcPan, { pan = $E3 }
  emit SpcChannelVolume, { volume = $41 }
  emit SpcInstrument, { slot = $20 }
  emit SpcPitchModulationOn
  emit SpcADSRAttack, { value = $06 }
  emit SpcADSRSustainRate, { value = $09 }
  emit SpcVibrato, { parameters = [$0D, $10, $C3] }
  emit SpcOctave, { octave = $06 }
  emit SpcNotes, { events = [$04, $53, $44, $26, $04, $53, $44, $26, $40, $28, $46, $28] }
  emit SpcNotes, { events = [$0A] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$AD] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$08, $44, $71] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$AF] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0A, $28, $46, $55, $73, $53, $44, $26, $08, $44, $71, $A0] }
  emit SpcNotes, { events = [$91, $71, $53, $44, $62, $80, $8C, $44, $28, $46, $28, $0A] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$AD] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$08, $44, $71] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$AF] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0A, $28, $46, $55, $73, $53, $44, $26, $08, $44, $71, $A0] }
  emit SpcNotes, { events = [$91, $71, $53, $40] }
  emit SpcJump, { target = (Song_KindMemories_Phrase01 & $FFFF) }

Song_KindMemories_Channel2:
  emit SpcPan, { pan = $20 }
  emit SpcChannelVolume, { volume = $46 }
  emit SpcInstrument, { slot = $20 }
  emit SpcPitchModulationOn
  emit SpcADSRAttack, { value = $06 }
  emit SpcADSRSustainRate, { value = $09 }
  emit SpcVibrato, { parameters = [$0D, $10, $C3] }
  emit SpcOctave, { octave = $05 }
  emit SpcNotes, { events = [$6D] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$26, $08] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$AD, $6D] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$26, $08] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$AD] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$04] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$AF] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0A] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$AF, $91, $71, $8F] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$08, $44] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$73, $91, $AF] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0A, $28, $46, $26, $08] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$AD, $71] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$08, $44, $55, $46, $26, $08] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$AD] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$08, $26, $41, $08] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$AF] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0A] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$AF, $91, $71, $8F] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$08, $44] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$73, $91, $AF] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0A, $28, $46, $26, $08] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$AD, $71] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$08, $44, $55, $46, $26, $26, $13] }
  emit SpcJump, { target = (Song_KindMemories_Channel2 & $FFFF) }

Song_KindMemories_Channel3:
  emit SpcPan, { pan = $80 }
  emit SpcChannelVolume, { volume = $AA }
  emit SpcInstrument, { slot = $22 }
  emit SpcPitchModulationOn
  emit SpcADSRSustainRate, { value = $0F }
  emit SpcOctave, { octave = $06 }
  emit SpcNotes, { events = [$0A] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$73] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0A, $28, $46, $73, $55, $91, $71, $26, $0A] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$73] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0A, $28, $46, $73, $55, $91, $71, $53, $46, $91, $8E, $46] }
  emit SpcNotes, { events = [$6E, $46, $73] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0A] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$AF, $8F, $71, $41, $46, $73, $91, $0A, $08, $0A, $28, $46] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$73, $71, $73] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0A, $28, $46, $55, $46, $26, $44, $26] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$AD] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$46, $91, $8E, $46, $6E, $46, $73] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0A] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$AF, $91, $AF, $91, $73, $41, $46, $73, $91, $0A, $08, $0A] }
  emit SpcNotes, { events = [$28, $46] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$73, $71, $73] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0A, $28, $46, $55, $46, $26, $40] }
  emit SpcJump, { target = (Song_KindMemories_Channel3 & $FFFF) }

Song_KindMemories_Channel4:
  emit SpcPan, { pan = $80 }
  emit SpcChannelVolume, { volume = $A5 }
  emit SpcInstrument, { slot = $21 }
  emit SpcPitchModulationOn
  emit SpcADSRSustainRate, { value = $0C }
  emit SpcOctave, { octave = $06 }
  emit SpcNotes, { events = [$0A] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$73] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0A, $28, $46, $73, $55, $91, $71, $26, $0A] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$73] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0A, $28, $46, $73, $55, $91, $71, $53, $46, $91, $8E, $46] }
  emit SpcNotes, { events = [$6E, $46, $73] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0A] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$AF, $8F, $71, $41, $46, $73, $91, $0A, $08, $0A, $28, $46] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$73, $71, $73] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0A, $28, $46, $55, $46, $26, $44, $26] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$AD] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$46, $91, $8E, $46, $6E, $46, $73] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0A] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$AF, $91, $AF, $91, $73, $41, $46, $73, $91, $0A, $08, $0A] }
  emit SpcNotes, { events = [$28, $46] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$73, $71, $73] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0A, $28, $46, $55, $46, $26, $40] }
  emit SpcJump, { target = (Song_KindMemories_Channel4 & $FFFF) }

Song_KindMemories_Channel5:
  emit SpcPan, { pan = $50 }
  emit SpcChannelVolume, { volume = $82 }
  emit SpcInstrument, { slot = $23 }
  emit SpcADSRSustainLevel, { value = $07 }
  emit SpcPitchModulationOn
  emit SpcADSRAttack, { value = $06 }
  emit SpcADSRSustainRate, { value = $0B }
  emit SpcVibrato, { parameters = [$0D, $0F, $C4] }
  emit SpcOctave, { octave = $05 }
  emit SpcNotes, { events = [$40, $08, $23, $40, $08, $23, $40, $22, $40, $40, $4F, $40] }
  emit SpcNotes, { events = [$22] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$AD] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$08, $26, $40, $22, $40, $40, $4F, $40, $22, $13] }
  emit SpcJump, { target = (Song_KindMemories_Channel5 & $FFFF) }

Song_KindMemories_Channel6:
  emit SpcPan, { pan = $80 }
  emit SpcChannelVolume, { volume = $82 }
  emit SpcInstrument, { slot = $23 }
  emit SpcADSRSustainLevel, { value = $07 }
  emit SpcPitchModulationOn
  emit SpcADSRAttack, { value = $06 }
  emit SpcADSRSustainRate, { value = $0B }
  emit SpcVibrato, { parameters = [$0D, $0F, $C4] }
  emit SpcOctave, { octave = $05 }
  emit SpcNotes, { events = [$04] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$8F, $AA] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$04] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$8F, $AA] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$04] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$A9] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$04] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$A9] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$04, $04] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$9A, $80, $8F, $AD] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$04] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$A9] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$04] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$A9] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$04, $04] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$9A, $8B] }
  emit SpcJump, { target = (Song_KindMemories_Channel6 & $FFFF) }

Song_KindMemories_Channel7:
  emit SpcPan, { pan = $90 }
  emit SpcChannelVolume, { volume = $82 }
  emit SpcInstrument, { slot = $23 }
  emit SpcADSRSustainLevel, { value = $07 }
  emit SpcPitchModulationOn
  emit SpcADSRAttack, { value = $06 }
  emit SpcADSRSustainRate, { value = $0B }
  emit SpcVibrato, { parameters = [$0D, $0F, $C4] }
  emit SpcOctave, { octave = $04 }
  emit SpcNotes, { events = [$6D, $53, $6E, $6D, $53, $6E, $8B, $6D, $8B, $6D, $8B, $6D] }
  emit SpcNotes, { events = [$4F, $44, $62, $80, $8B, $6D, $8B, $6D, $8B, $6D, $4F, $40] }
  emit SpcJump, { target = (Song_KindMemories_Channel7 & $FFFF) }

Song_KindMemories_End:
