; SONG-0F - Rose and Ghost / Phantom and a Rose.
  emit SpcSongHeader, {
    payload_bytes = Song_RoseAndGhost_End - Song_RoseAndGhost - 2,
    pointer_origin = (Song_RoseAndGhost_Channel1 & $FFFF),
    channel_starts = [
      (Song_RoseAndGhost_Channel1 & $FFFF), (Song_RoseAndGhost_Channel2 & $FFFF),
      (Song_RoseAndGhost_Channel3 & $FFFF), (Song_RoseAndGhost_Channel4 & $FFFF),
      (Song_RoseAndGhost_Channel5 & $FFFF), (Song_RoseAndGhost_Channel6 & $FFFF),
      (Song_RoseAndGhost_Channel7 & $FFFF), (Song_RoseAndGhost_Channel8 & $FFFF)
    ],
    channel_end = (Song_RoseAndGhost_End & $FFFF)
  }

Song_RoseAndGhost_Channel1:
  emit SpcPitchModulationOn
  emit SpcTempo, { tempo = $4F }
  emit SpcNotes, { events = [$D1] }
  emit SpcGlobalVolume, { volume = $7D }
  emit SpcChannelVolume, { volume = $7D }
  emit SpcInstrument, { slot = $20 }
  emit SpcNotes, { events = [$C3, $C3] }

Song_RoseAndGhost_Phrase01:
  emit SpcPan, { pan = $4C }
  emit SpcChannelVolume, { volume = $78 }
  emit SpcInstrument, { slot = $20 }
  emit SpcADSRAttack, { value = $06 }
  emit SpcADSRSustainRate, { value = $07 }
  emit SpcNotes, { events = [$C3, $C3, $C3, $C3, $C3, $C3] }
  emit SpcOctave, { octave = $05 }
  emit SpcNotes, { events = [$87, $B4] }
  emit SpcADSRAttack, { value = $08 }
  emit SpcNotes, { events = [$87] }
  emit SpcChannelVolume, { volume = $6E }
  emit SpcNotes, { events = [$96] }
  emit SpcChannelVolume, { volume = $78 }
  emit SpcNotes, { events = [$87, $B4] }
  emit SpcPan, { pan = $64 }
  emit SpcChannelVolume, { volume = $6E }
  emit SpcInstrument, { slot = $22 }
  emit SpcADSRAttack, { value = $07 }
  emit SpcADSRSustainRate, { value = $06 }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$69, $B4, $4B, $B4, $69, $B4, $4B, $B4] }
  emit SpcPan, { pan = $80 }
  emit SpcChannelVolume, { volume = $37 }
  emit SpcInstrument, { slot = $24 }
  emit SpcNotes, { events = [$C3, $C4, $C8] }
  emit SpcOctaveIncrement
  emit SpcOctaveIncrement
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$08] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$AD, $8F, $71, $8F, $62, $71, $8F, $71, $62, $41, $05] }
  emit SpcJump, { target = (Song_RoseAndGhost_Phrase01 & $FFFF) }

Song_RoseAndGhost_Channel2:
  emit SpcNotes, { events = [$D0] }
  emit SpcPitchModulationOn
  emit SpcPan, { pan = $80 }
  emit SpcNotes, { events = [$C3, $C3] }

Song_RoseAndGhost_Phrase02:
  emit SpcNotes, { events = [$C3, $C3, $C3, $C3, $C3, $C3] }
  emit SpcPan, { pan = $AD }
  emit SpcChannelVolume, { volume = $78 }
  emit SpcInstrument, { slot = $20 }
  emit SpcADSRAttack, { value = $06 }
  emit SpcADSRSustainRate, { value = $07 }
  emit SpcOctave, { octave = $05 }
  emit SpcNotes, { events = [$3C, $B4] }
  emit SpcADSRAttack, { value = $08 }
  emit SpcNotes, { events = [$3C] }
  emit SpcChannelVolume, { volume = $6E }
  emit SpcNotes, { events = [$4B] }
  emit SpcChannelVolume, { volume = $78 }
  emit SpcNotes, { events = [$4B, $B4] }
  emit SpcPan, { pan = $A0 }
  emit SpcChannelVolume, { volume = $69 }
  emit SpcInstrument, { slot = $26 }
  emit SpcNotes, { events = [$53, $71] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$26] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$AD, $53, $71] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$26] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$AD, $53, $71] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$26] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$AD, $53, $71] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$26] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$AD, $44, $53] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$08] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$8F, $44, $53] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$08] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$8F, $44, $53] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$08] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$8F, $44, $53] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$08] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$8F, $53, $71] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$26] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$AD, $53, $71] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$26] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$AD, $53, $71] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$26] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$AD, $53, $71] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$26] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$AD, $53, $71] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$53, $44] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$53, $71] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$53, $44] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$53, $71] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$53, $44] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$53, $71] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$53, $44] }
  emit SpcPan, { pan = $B0 }
  emit SpcChannelVolume, { volume = $5A }
  emit SpcInstrument, { slot = $23 }
  emit SpcADSRAttack, { value = $08 }
  emit SpcADSRSustainRate, { value = $07 }
  emit SpcVibrato, { parameters = [$1F, $12, $C3] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$8F, $71, $40, $44, $71, $53, $26, $44, $23] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$AA] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$00, $B4] }
  emit SpcJump, { target = (Song_RoseAndGhost_Phrase02 & $FFFF) }

Song_RoseAndGhost_Channel3:
  emit SpcNotes, { events = [$D1] }
  emit SpcPitchModulationOn
  emit SpcPan, { pan = $80 }
  emit SpcChannelVolume, { volume = $6E }
  emit SpcInstrument, { slot = $23 }
  emit SpcNotes, { events = [$C3, $C3] }

Song_RoseAndGhost_Phrase03:
  emit SpcPan, { pan = $80 }
  emit SpcChannelVolume, { volume = $55 }
  emit SpcInstrument, { slot = $23 }
  emit SpcADSRAttack, { value = $08 }
  emit SpcADSRSustainRate, { value = $07 }
  emit SpcVibrato, { parameters = [$1F, $11, $C3] }
  emit SpcOctave, { octave = $06 }
  emit SpcNotes, { events = [$26, $44, $6D, $8F, $44, $08, $26, $44, $3D, $26, $44, $6D] }
  emit SpcNotes, { events = [$8F, $44] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$8F] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$08, $26, $20, $08, $26, $3C, $B4] }
  emit SpcVibratoOff
  emit SpcPan, { pan = $6E }
  emit SpcChannelVolume, { volume = $78 }
  emit SpcInstrument, { slot = $20 }
  emit SpcADSRAttack, { value = $06 }
  emit SpcADSRSustainRate, { value = $07 }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$00, $B4] }
  emit SpcADSRAttack, { value = $08 }
  emit SpcNotes, { events = [$00] }
  emit SpcChannelVolume, { volume = $6E }
  emit SpcNotes, { events = [$1E] }
  emit SpcChannelVolume, { volume = $78 }
  emit SpcNotes, { events = [$00, $B4] }
  emit SpcReloadInstrumentADSR
  emit SpcPan, { pan = $80 }
  emit SpcADSRAttack, { value = $08 }
  emit SpcADSRSustainRate, { value = $06 }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$26, $08, $26, $44, $4F, $44, $22, $08, $41] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$AD, $8F, $AA, $3D, $B4] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$26, $08, $26, $44, $4F, $44, $20, $41, $6E, $87, $B4] }
  emit SpcPan, { pan = $AA }
  emit SpcChannelVolume, { volume = $55 }
  emit SpcInstrument, { slot = $23 }
  emit SpcADSRAttack, { value = $08 }
  emit SpcADSRSustainRate, { value = $07 }
  emit SpcVibrato, { parameters = [$1F, $11, $C3] }
  emit SpcNotes, { events = [$53, $44, $04, $08, $44, $26] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$AD] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$08] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$AA, $6E, $87, $B4] }
  emit SpcVibratoOff
  emit SpcJump, { target = (Song_RoseAndGhost_Phrase03 & $FFFF) }

Song_RoseAndGhost_Channel4:
  emit SpcNotes, { events = [$D0] }
  emit SpcPitchModulationOn
  emit SpcPan, { pan = $80 }
  emit SpcChannelVolume, { volume = $78 }
  emit SpcInstrument, { slot = $25 }
  emit SpcNotes, { events = [$C3, $C3] }

Song_RoseAndGhost_Phrase04:
  emit SpcPan, { pan = $B0 }
  emit SpcChannelVolume, { volume = $82 }
  emit SpcInstrument, { slot = $25 }
  emit SpcADSRSustainRate, { value = $06 }
  emit SpcOctave, { octave = $05 }
  emit SpcNotes, { events = [$26, $44, $6D, $8F, $44, $08, $26, $44, $3D, $26, $44, $6D] }
  emit SpcNotes, { events = [$8F, $44] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$8F] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$08, $26, $20, $08, $26, $3C, $B4] }
  emit SpcChannelVolume, { volume = $91 }
  emit SpcPan, { pan = $80 }
  emit SpcADSRSustainRate, { value = $05 }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$26, $44, $6D, $8F, $44, $08, $26, $44, $3D, $26, $44, $6D] }
  emit SpcNotes, { events = [$8F, $44] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$8F] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$08, $26, $20, $08, $26, $3C, $B4] }
  emit SpcReloadInstrumentADSR
  emit SpcPan, { pan = $D0 }
  emit SpcChannelVolume, { volume = $6E }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$26, $44, $53, $8F, $26, $44, $53, $8F, $26, $44, $53, $8F] }
  emit SpcNotes, { events = [$26, $44, $53, $8F, $08, $26, $44, $71, $08, $26, $44, $71] }
  emit SpcNotes, { events = [$08, $26, $44, $71, $08, $26, $44, $71, $26, $44, $53, $8F] }
  emit SpcNotes, { events = [$26, $44, $53, $8F, $26, $44, $53, $8F, $26, $44, $53, $8F] }
  emit SpcNotes, { events = [$53, $71, $8F, $AD, $53, $71, $8F, $AD, $53, $71, $8F, $AD] }
  emit SpcNotes, { events = [$53, $71, $8F, $AD] }
  emit SpcPan, { pan = $80 }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$71] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$08, $6D, $71, $AD, $8F, $62, $71, $62, $44, $26] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$AD, $87, $B4] }
  emit SpcJump, { target = (Song_RoseAndGhost_Phrase04 & $FFFF) }

Song_RoseAndGhost_Channel5:
  emit SpcNotes, { events = [$D1] }
  emit SpcPitchModulationOn
  emit SpcPan, { pan = $50 }
  emit SpcChannelVolume, { volume = $96 }
  emit SpcInstrument, { slot = $21 }
  emit SpcNotes, { events = [$C7] }
  emit SpcOctave, { octave = $05 }
  emit SpcNotes, { events = [$8B, $23, $C7, $8B, $23] }

Song_RoseAndGhost_Phrase05:
  emit SpcPan, { pan = $50 }
  emit SpcChannelVolume, { volume = $96 }
  emit SpcInstrument, { slot = $21 }
  emit SpcOctave, { octave = $05 }
  emit SpcNotes, { events = [$C7, $8B, $23, $C7, $8B, $23, $C7, $8B, $23, $C7, $9A, $6E] }
  emit SpcNotes, { events = [$C7, $4F, $41, $C7, $4F, $41, $C7, $8B, $AA, $C7, $8B, $AA] }
  emit SpcNotes, { events = [$C7, $8B, $AA, $C7, $9A] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$05, $C7] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$4F, $41, $C7, $4F, $41] }
  emit SpcPan, { pan = $30 }
  emit SpcChannelVolume, { volume = $6E }
  emit SpcInstrument, { slot = $25 }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$AD] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$08, $26, $44] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$AD] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$08, $26, $44] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$AD] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$08, $26, $44] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$AD] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$08, $26, $44] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$8F, $AD] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$08, $26] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$8F, $AD] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$08, $26] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$8F, $AD] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$08, $26] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$8F, $AD] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$08, $26] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$AD] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$08, $26, $44] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$AD] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$08, $26, $44] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$AD] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$08, $26, $44] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$AD] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$08, $26, $44, $26, $44, $53, $71, $26, $44, $53, $71, $26] }
  emit SpcNotes, { events = [$44, $53, $71, $26, $44, $53, $71] }
  emit SpcPan, { pan = $50 }
  emit SpcChannelVolume, { volume = $96 }
  emit SpcInstrument, { slot = $21 }
  emit SpcNotes, { events = [$C7] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$20, $53, $44, $26] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$AD, $8F, $71, $44, $C7, $8B, $AA, $C7, $8B, $AA] }
  emit SpcJump, { target = (Song_RoseAndGhost_Phrase05 & $FFFF) }

Song_RoseAndGhost_Channel6:
  emit SpcNotes, { events = [$D1] }
  emit SpcPitchModulationOn
  emit SpcPan, { pan = $53 }
  emit SpcChannelVolume, { volume = $96 }
  emit SpcInstrument, { slot = $21 }
  emit SpcOctave, { octave = $04 }
  emit SpcNotes, { events = [$88, $6E, $88, $6E] }

Song_RoseAndGhost_Phrase06:
  emit SpcPan, { pan = $53 }
  emit SpcChannelVolume, { volume = $96 }
  emit SpcInstrument, { slot = $21 }
  emit SpcOctave, { octave = $04 }
  emit SpcNotes, { events = [$88, $6E, $88, $6E, $88, $6E, $97, $9E, $71, $88, $6E, $88] }
  emit SpcNotes, { events = [$6E, $88, $6E, $88, $6E, $88, $6E, $97, $9E, $71, $88, $6E] }
  emit SpcNotes, { events = [$88, $6E] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$71, $8F, $AD, $44, $71, $8F, $AD, $44, $71, $8F, $AD, $44] }
  emit SpcNotes, { events = [$71, $8F, $AD, $44, $53, $71, $8F, $44, $53, $71, $8F, $44] }
  emit SpcNotes, { events = [$53, $71, $8F, $44, $53, $71, $8F, $44, $71, $8F, $AD, $44] }
  emit SpcNotes, { events = [$71, $8F, $AD, $44, $71, $8F, $AD, $44, $71, $8F, $AD, $44] }
  emit SpcNotes, { events = [$8F, $AD] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$08] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$53, $8F, $AD] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$08] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$53, $8F, $AD] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$08] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$53, $8F, $AD] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$08] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$53, $02] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$40] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$44] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$A7, $AA, $88, $AA, $88, $AA] }
  emit SpcJump, { target = (Song_RoseAndGhost_Phrase06 & $FFFF) }

Song_RoseAndGhost_Channel7:
  emit SpcNotes, { events = [$D0] }
  emit SpcPitchModulationOn
  emit SpcPan, { pan = $56 }
  emit SpcChannelVolume, { volume = $96 }
  emit SpcInstrument, { slot = $21 }
  emit SpcNotes, { events = [$CB] }
  emit SpcOctave, { octave = $05 }
  emit SpcNotes, { events = [$22] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$05] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$AA, $CB, $22] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$05] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$AA] }

Song_RoseAndGhost_Phrase07:
  emit SpcPan, { pan = $56 }
  emit SpcChannelVolume, { volume = $96 }
  emit SpcInstrument, { slot = $21 }
  emit SpcOctave, { octave = $05 }
  emit SpcNotes, { events = [$CB, $22] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$05] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$AA, $CB, $22] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$05] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$AA, $CB, $22] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$05] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$AA, $CB, $22] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$23, $05, $CB] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$02, $BC] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$AA, $CB] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$02, $BC] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$AA, $CB] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$22] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$05] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$05, $CB, $22] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$05] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$05, $CB, $22] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$05] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$05, $CB, $22] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$23] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$35, $26, $CB, $02, $BC] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$AA, $CB] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$02, $BC] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$AA] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$3E, $23, $C8, $3E, $23, $C8, $3E, $23, $C8, $4D, $6E, $C8] }
  emit SpcNotes, { events = [$41, $8C, $05, $C8, $41, $8C, $05, $C8, $C3, $C3, $CB, $6B] }
  emit SpcNotes, { events = [$BC, $6E, $CB, $40, $23, $CB, $22] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$05] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$23, $CB, $22] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$05] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$23] }
  emit SpcJump, { target = (Song_RoseAndGhost_Phrase07 & $FFFF) }

Song_RoseAndGhost_Channel8:
  emit SpcNotes, { events = [$D1] }
  emit SpcPitchModulationOn
  emit SpcPan, { pan = $59 }
  emit SpcChannelVolume, { volume = $96 }
  emit SpcInstrument, { slot = $21 }
  emit SpcNotes, { events = [$C8] }
  emit SpcOctave, { octave = $05 }
  emit SpcNotes, { events = [$3E, $05, $C8, $3E, $05] }

Song_RoseAndGhost_Phrase08:
  emit SpcPan, { pan = $59 }
  emit SpcChannelVolume, { volume = $96 }
  emit SpcInstrument, { slot = $21 }
  emit SpcOctave, { octave = $05 }
  emit SpcNotes, { events = [$C8, $3E, $05, $C8, $3E, $05, $C8, $3E, $05, $C8, $4D, $35] }
  emit SpcNotes, { events = [$26, $C8, $41, $8C, $05, $C8, $41, $8C, $05, $C8, $3E, $23] }
  emit SpcNotes, { events = [$C8, $3E, $23, $C8, $3E, $23, $C8, $4D, $6E, $C8, $41, $8C] }
  emit SpcNotes, { events = [$05, $C8, $41, $8C, $05, $C3, $C3, $C3, $C3, $C3, $C3, $C3] }
  emit SpcNotes, { events = [$C3, $C8] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$04, $04] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$AD] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$08] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$6E, $C8, $C8, $5C, $6E, $C8, $5C, $6E] }
  emit SpcJump, { target = (Song_RoseAndGhost_Phrase08 & $FFFF) }

Song_RoseAndGhost_End:
