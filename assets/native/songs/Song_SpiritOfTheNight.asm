; SONG-08 - Spirit of the Night.
  emit SpcSongHeader, {
    payload_bytes = Song_SpiritOfTheNight_End - Song_SpiritOfTheNight - 2,
    pointer_origin = (Song_SpiritOfTheNight_Channel1 & $FFFF),
    channel_starts = [
      (Song_SpiritOfTheNight_Channel1 & $FFFF), (Song_SpiritOfTheNight_Channel2 & $FFFF),
      (Song_SpiritOfTheNight_Channel3 & $FFFF), (Song_SpiritOfTheNight_Channel4 & $FFFF),
      (Song_SpiritOfTheNight_Channel5 & $FFFF), (Song_SpiritOfTheNight_Channel6 & $FFFF),
      (Song_SpiritOfTheNight_Channel7 & $FFFF), (Song_SpiritOfTheNight_Channel8 & $FFFF)
    ],
    channel_end = (Song_SpiritOfTheNight_End & $FFFF)
  }

Song_SpiritOfTheNight_Channel1:
  emit SpcTempo, { tempo = $4A }
  emit SpcNotes, { events = [$D1] }
  emit SpcGlobalVolume, { volume = $CD }

Song_SpiritOfTheNight_Phrase01:
  emit SpcPan, { pan = $D0 }
  emit SpcChannelVolume, { volume = $00 }
  emit SpcInstrument, { slot = $20 }
  emit SpcPitchModulationOn
  emit SpcADSRAttack, { value = $06 }
  emit SpcADSRSustainRate, { value = $09 }
  emit SpcLoopStart, { count = $0F }
  emit SpcNotes, { events = [$C3] }
  emit SpcLoopEnd
  emit SpcChannelVolume, { volume = $00 }
  emit SpcPan, { pan = $40 }
  emit SpcOctave, { octave = $05 }
  emit SpcNotes, { events = [$00, $B4] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$A5, $B4] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$01, $BC] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$AD, $88, $BC, $AD] }
  emit SpcChannelVolume, { volume = $69 }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$00] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$A5, $8C, $AA] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$23] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$AA, $89] }
  emit SpcOctaveIncrement
  emit SpcADSRSustainRate, { value = $0C }
  emit SpcNotes, { events = [$11] }
  emit SpcJump, { target = (Song_SpiritOfTheNight_Phrase01 & $FFFF) }

Song_SpiritOfTheNight_Channel2:
  emit SpcPitchModulationOn
  emit SpcNotes, { events = [$D0] }

Song_SpiritOfTheNight_Phrase02:
  emit SpcPan, { pan = $A0 }
  emit SpcChannelVolume, { volume = $2E }
  emit SpcInstrument, { slot = $25 }
  emit SpcADSRSustainRate, { value = $0B }
  emit SpcLoopStart, { count = $01 }
  emit SpcOctave, { octave = $07 }
  emit SpcChannelVolume, { volume = $28 }
  emit SpcNotes, { events = [$08] }
  emit SpcChannelVolume, { volume = $1E }
  emit SpcNotes, { events = [$08] }
  emit SpcChannelVolume, { volume = $28 }
  emit SpcNotes, { events = [$44] }
  emit SpcChannelVolume, { volume = $1E }
  emit SpcNotes, { events = [$44] }
  emit SpcOctaveDecrement
  emit SpcChannelVolume, { volume = $28 }
  emit SpcNotes, { events = [$AD] }
  emit SpcChannelVolume, { volume = $1E }
  emit SpcNotes, { events = [$AD] }
  emit SpcOctaveIncrement
  emit SpcChannelVolume, { volume = $28 }
  emit SpcNotes, { events = [$44] }
  emit SpcChannelVolume, { volume = $1E }
  emit SpcNotes, { events = [$44] }
  emit SpcChannelVolume, { volume = $28 }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$8F] }
  emit SpcChannelVolume, { volume = $1E }
  emit SpcNotes, { events = [$91] }
  emit SpcChannelVolume, { volume = $28 }
  emit SpcNotes, { events = [$71] }
  emit SpcChannelVolume, { volume = $1E }
  emit SpcNotes, { events = [$73] }
  emit SpcChannelVolume, { volume = $28 }
  emit SpcNotes, { events = [$91] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0A] }
  emit SpcOctaveDecrement
  emit SpcChannelVolume, { volume = $28 }
  emit SpcNotes, { events = [$8F] }
  emit SpcChannelVolume, { volume = $1E }
  emit SpcNotes, { events = [$8F] }
  emit SpcChannelVolume, { volume = $19 }
  emit SpcNotes, { events = [$8F] }
  emit SpcChannelVolume, { volume = $14 }
  emit SpcNotes, { events = [$8F] }
  emit SpcChannelVolume, { volume = $28 }
  emit SpcNotes, { events = [$8F] }
  emit SpcChannelVolume, { volume = $1E }
  emit SpcNotes, { events = [$8F] }
  emit SpcOctaveIncrement
  emit SpcChannelVolume, { volume = $28 }
  emit SpcNotes, { events = [$08] }
  emit SpcChannelVolume, { volume = $1E }
  emit SpcNotes, { events = [$08] }
  emit SpcOctaveDecrement
  emit SpcChannelVolume, { volume = $28 }
  emit SpcNotes, { events = [$53] }
  emit SpcChannelVolume, { volume = $1E }
  emit SpcNotes, { events = [$53] }
  emit SpcChannelVolume, { volume = $28 }
  emit SpcNotes, { events = [$71] }
  emit SpcChannelVolume, { volume = $1E }
  emit SpcNotes, { events = [$71] }
  emit SpcChannelVolume, { volume = $28 }
  emit SpcNotes, { events = [$44, $26, $44] }
  emit SpcChannelVolume, { volume = $1E }
  emit SpcNotes, { events = [$44] }
  emit SpcChannelVolume, { volume = $19 }
  emit SpcNotes, { events = [$44] }
  emit SpcChannelVolume, { volume = $14 }
  emit SpcNotes, { events = [$44] }
  emit SpcChannelVolume, { volume = $0F }
  emit SpcNotes, { events = [$44] }
  emit SpcChannelVolume, { volume = $0A }
  emit SpcNotes, { events = [$44] }
  emit SpcOctave, { octave = $07 }
  emit SpcChannelVolume, { volume = $28 }
  emit SpcNotes, { events = [$08] }
  emit SpcChannelVolume, { volume = $1E }
  emit SpcNotes, { events = [$08] }
  emit SpcChannelVolume, { volume = $28 }
  emit SpcNotes, { events = [$44] }
  emit SpcChannelVolume, { volume = $1E }
  emit SpcNotes, { events = [$44] }
  emit SpcOctaveDecrement
  emit SpcChannelVolume, { volume = $28 }
  emit SpcNotes, { events = [$AD] }
  emit SpcChannelVolume, { volume = $1E }
  emit SpcNotes, { events = [$AD] }
  emit SpcOctaveIncrement
  emit SpcChannelVolume, { volume = $28 }
  emit SpcNotes, { events = [$44] }
  emit SpcChannelVolume, { volume = $1E }
  emit SpcNotes, { events = [$44] }
  emit SpcChannelVolume, { volume = $28 }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$8F] }
  emit SpcChannelVolume, { volume = $1E }
  emit SpcNotes, { events = [$91] }
  emit SpcChannelVolume, { volume = $28 }
  emit SpcNotes, { events = [$71] }
  emit SpcChannelVolume, { volume = $1E }
  emit SpcNotes, { events = [$73] }
  emit SpcChannelVolume, { volume = $28 }
  emit SpcNotes, { events = [$91] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0A] }
  emit SpcOctaveDecrement
  emit SpcChannelVolume, { volume = $28 }
  emit SpcNotes, { events = [$8F] }
  emit SpcChannelVolume, { volume = $1E }
  emit SpcNotes, { events = [$8F] }
  emit SpcChannelVolume, { volume = $19 }
  emit SpcNotes, { events = [$8F] }
  emit SpcChannelVolume, { volume = $28 }
  emit SpcNotes, { events = [$71] }
  emit SpcChannelVolume, { volume = $28 }
  emit SpcNotes, { events = [$53] }
  emit SpcChannelVolume, { volume = $1E }
  emit SpcNotes, { events = [$53] }
  emit SpcChannelVolume, { volume = $28 }
  emit SpcNotes, { events = [$71] }
  emit SpcChannelVolume, { volume = $1E }
  emit SpcNotes, { events = [$71] }
  emit SpcChannelVolume, { volume = $28 }
  emit SpcNotes, { events = [$8F] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$26] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$AD, $71, $8F] }
  emit SpcChannelVolume, { volume = $1E }
  emit SpcNotes, { events = [$8F] }
  emit SpcChannelVolume, { volume = $19 }
  emit SpcNotes, { events = [$8F] }
  emit SpcChannelVolume, { volume = $14 }
  emit SpcNotes, { events = [$8F] }
  emit SpcChannelVolume, { volume = $0F }
  emit SpcNotes, { events = [$8F] }
  emit SpcChannelVolume, { volume = $0A }
  emit SpcNotes, { events = [$8F] }
  emit SpcChannelVolume, { volume = $05 }
  emit SpcNotes, { events = [$8F, $CB] }
  emit SpcReloadInstrumentADSR
  emit SpcLoopEnd
  emit SpcPan, { pan = $C0 }
  emit SpcChannelVolume, { volume = $5F }
  emit SpcInstrument, { slot = $20 }
  emit SpcADSRSustainRate, { value = $08 }
  emit SpcOctave, { octave = $04 }
  emit SpcNotes, { events = [$8F, $AD, $8F, $AD, $8F, $AD, $8F, $AD, $8F, $AD, $8F, $AD] }
  emit SpcNotes, { events = [$8F, $AD, $8F, $AD, $71, $8F, $71, $8F, $71, $8F, $71, $8F] }
  emit SpcNotes, { events = [$71, $8F, $71, $8F, $71, $8F, $71, $8F, $8F, $AD, $8F, $AD] }
  emit SpcNotes, { events = [$8F, $AD, $8F, $71, $53, $71, $53, $71, $53, $71, $53, $8F] }
  emit SpcOctaveIncrement
  emit SpcChannelVolume, { volume = $50 }
  emit SpcNotes, { events = [$69, $69, $3C, $40, $71] }
  emit SpcADSRSustainRate, { value = $0C }
  emit SpcNotes, { events = [$89] }
  emit SpcReloadInstrumentADSR
  emit SpcJump, { target = (Song_SpiritOfTheNight_Phrase02 & $FFFF) }

Song_SpiritOfTheNight_Channel3:
  emit SpcPitchModulationOn
  emit SpcNotes, { events = [$D0] }

Song_SpiritOfTheNight_Phrase03:
  emit SpcPan, { pan = $A0 }
  emit SpcChannelVolume, { volume = $00 }
  emit SpcInstrument, { slot = $21 }
  emit SpcADSRSustainRate, { value = $0B }
  emit SpcLoopStart, { count = $01 }
  emit SpcOctave, { octave = $06 }
  emit SpcNotes, { events = [$05, $41] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$AA] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$41] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$8E, $70, $91] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0A] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$89, $8C] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$05] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$50, $6E, $44, $26, $3D] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$05, $41] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$AA] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$41] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$8E, $70, $91] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0A] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$8B, $71, $50, $6E, $8F] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$26] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$AD, $71, $87] }
  emit SpcReloadInstrumentADSR
  emit SpcLoopEnd
  emit SpcPan, { pan = $A0 }
  emit SpcChannelVolume, { volume = $5F }
  emit SpcInstrument, { slot = $20 }
  emit SpcADSRSustainRate, { value = $08 }
  emit SpcOctave, { octave = $04 }
  emit SpcNotes, { events = [$53, $71, $53, $71, $53, $71, $53, $71, $53, $71, $53, $71] }
  emit SpcNotes, { events = [$53, $71, $53, $71, $44, $62, $44, $62, $44, $62, $44, $62] }
  emit SpcNotes, { events = [$44, $62, $44, $62, $44, $62, $44, $62, $53, $71, $53, $71] }
  emit SpcNotes, { events = [$53, $71, $53, $44, $26, $44, $26, $44, $26, $44, $26, $53] }
  emit SpcChannelVolume, { volume = $50 }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$3C, $1E, $0F, $13, $26] }
  emit SpcADSRSustainRate, { value = $0D }
  emit SpcNotes, { events = [$3E] }
  emit SpcReloadInstrumentADSR
  emit SpcJump, { target = (Song_SpiritOfTheNight_Phrase03 & $FFFF) }

Song_SpiritOfTheNight_Channel4:
  emit SpcPitchModulationOn
  emit SpcNotes, { events = [$D1] }

Song_SpiritOfTheNight_Phrase04:
  emit SpcPan, { pan = $A0 }
  emit SpcChannelVolume, { volume = $1C }
  emit SpcInstrument, { slot = $25 }
  emit SpcADSRSustainRate, { value = $0E }
  emit SpcLoopStart, { count = $01 }
  emit SpcOctave, { octave = $06 }
  emit SpcNotes, { events = [$05, $41] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$AA] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$41] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$8E, $70, $91] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0A] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$89, $8C] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$05] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$50, $6E, $44, $26, $3D] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$05, $41] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$AA] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$41] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$8E, $70, $91] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0A] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$8B, $71, $50, $6E, $8F] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$26] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$AD, $71, $89, $B6] }
  emit SpcLoopEnd
  emit SpcPan, { pan = $40 }
  emit SpcChannelVolume, { volume = $32 }
  emit SpcInstrument, { slot = $23 }
  emit SpcADSRSustainRate, { value = $0B }
  emit SpcVibrato, { parameters = [$19, $0D, $C4] }
  emit SpcNotes, { events = [$C3, $C3, $C3, $C3, $C3, $C4] }
  emit SpcOctave, { octave = $05 }
  emit SpcNotes, { events = [$8F, $AD] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$04] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$AD] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$05] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$AD, $8F, $A9, $71, $AA, $8F, $71, $3C, $B4] }
  emit SpcReloadInstrumentADSR
  emit SpcPitchSlideOff
  emit SpcJump, { target = (Song_SpiritOfTheNight_Phrase04 & $FFFF) }

Song_SpiritOfTheNight_Channel5:
  emit SpcPitchModulationOn
  emit SpcNotes, { events = [$D1] }

Song_SpiritOfTheNight_Phrase05:
  emit SpcPan, { pan = $70 }
  emit SpcChannelVolume, { volume = $64 }
  emit SpcInstrument, { slot = $24 }
  emit SpcADSRSustainRate, { value = $0A }
  emit SpcTremolo, { parameters = [$00, $1E, $C8] }
  emit SpcLoopStart, { count = $01 }
  emit SpcOctave, { octave = $05 }
  emit SpcNotes, { events = [$3E, $3E, $02, $02] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$89, $89] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$02] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$A7] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$3E, $3E, $02, $02] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$89, $A7] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$23] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$AA] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$11] }
  emit SpcLoopEnd
  emit SpcPan, { pan = $50 }
  emit SpcChannelVolume, { volume = $32 }
  emit SpcInstrument, { slot = $23 }
  emit SpcADSRSustainRate, { value = $09 }
  emit SpcVibrato, { parameters = [$17, $0F, $C4] }
  emit SpcTremoloOff
  emit SpcOctave, { octave = $04 }
  emit SpcNotes, { events = [$8F, $71, $8F] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$08] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$AD, $8F, $41, $8C] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$26] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$AD, $8C, $71, $53, $40, $26, $3E, $BC, $62, $71, $62, $71] }
  emit SpcNotes, { events = [$62, $44, $26, $8F, $71, $8F] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$08] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$AD, $8F, $41, $8C] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$26] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$AD, $8C] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$08, $26, $40, $26, $3E, $22] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$71] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$23, $08] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$AD, $87, $B4] }
  emit SpcReloadInstrumentADSR
  emit SpcVibratoOff
  emit SpcJump, { target = (Song_SpiritOfTheNight_Phrase05 & $FFFF) }

Song_SpiritOfTheNight_Channel6:
  emit SpcPitchModulationOn
  emit SpcNotes, { events = [$D1] }

Song_SpiritOfTheNight_Phrase06:
  emit SpcPan, { pan = $60 }
  emit SpcChannelVolume, { volume = $64 }
  emit SpcInstrument, { slot = $24 }
  emit SpcADSRSustainRate, { value = $0A }
  emit SpcTremolo, { parameters = [$00, $1E, $C7] }
  emit SpcLoopStart, { count = $01 }
  emit SpcOctave, { octave = $05 }
  emit SpcNotes, { events = [$02, $02] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$89, $89, $4D, $4D, $6B, $CB, $62, $CB] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$26, $02, $02] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$89, $89, $4D, $6E, $CB] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$44] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$89, $89] }
  emit SpcLoopEnd
  emit SpcPan, { pan = $B0 }
  emit SpcChannelVolume, { volume = $2E }
  emit SpcInstrument, { slot = $23 }
  emit SpcADSRSustainRate, { value = $09 }
  emit SpcVibrato, { parameters = [$14, $0F, $C4] }
  emit SpcTremoloOff
  emit SpcOctave, { octave = $05 }
  emit SpcNotes, { events = [$8F, $71, $8F] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$08] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$AD, $8F, $41, $8C] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$26] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$AD, $8C, $71, $53, $40, $26, $3E, $BC, $62, $71, $62, $71] }
  emit SpcNotes, { events = [$62, $44, $26, $8F, $71, $8F] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$08] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$AD, $8F, $41, $8C] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$26] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$AD, $8C] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$08, $26, $40, $26, $3E, $22] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$71] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$23, $08] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$AD, $87, $B4] }
  emit SpcReloadInstrumentADSR
  emit SpcVibratoOff
  emit SpcJump, { target = (Song_SpiritOfTheNight_Phrase06 & $FFFF) }

Song_SpiritOfTheNight_Channel7:
  emit SpcPitchModulationOn
  emit SpcNotes, { events = [$D1] }

Song_SpiritOfTheNight_Phrase07:
  emit SpcPan, { pan = $A0 }
  emit SpcChannelVolume, { volume = $64 }
  emit SpcInstrument, { slot = $24 }
  emit SpcADSRSustainRate, { value = $0A }
  emit SpcTremolo, { parameters = [$00, $1E, $C7] }
  emit SpcLoopStart, { count = $01 }
  emit SpcOctave, { octave = $04 }
  emit SpcNotes, { events = [$89, $6B, $4D, $44, $71, $53, $44, $20, $02] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$02] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$41, $6E, $89, $6B, $4D, $44, $71, $53, $44, $20, $44, $71] }
  emit SpcNotes, { events = [$AA, $23] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$6E, $89] }
  emit SpcLoopEnd
  emit SpcPan, { pan = $50 }
  emit SpcChannelVolume, { volume = $67 }
  emit SpcInstrument, { slot = $22 }
  emit SpcADSRAttack, { value = $08 }
  emit SpcADSRSustainRate, { value = $06 }
  emit SpcTremoloOff
  emit SpcOctave, { octave = $05 }
  emit SpcNotes, { events = [$4B, $B4, $3C, $B4, $4C, $53, $44, $1E] }
  emit SpcChannelVolume, { volume = $73 }
  emit SpcNotes, { events = [$00] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$69, $87, $B4] }
  emit SpcReloadInstrumentADSR
  emit SpcJump, { target = (Song_SpiritOfTheNight_Phrase07 & $FFFF) }

Song_SpiritOfTheNight_Channel8:
  emit SpcPitchModulationOn
  emit SpcNotes, { events = [$D0] }

Song_SpiritOfTheNight_Phrase08:
  emit SpcPan, { pan = $30 }
  emit SpcChannelVolume, { volume = $00 }
  emit SpcInstrument, { slot = $20 }
  emit SpcLoopStart, { count = $0F }
  emit SpcNotes, { events = [$C3] }
  emit SpcLoopEnd
  emit SpcChannelVolume, { volume = $00 }
  emit SpcInstrument, { slot = $26 }
  emit SpcPan, { pan = $80 }
  emit SpcOctave, { octave = $06 }
  emit SpcNotes, { events = [$C3, $C3, $C3, $C3, $C3, $C4] }
  emit SpcOctave, { octave = $06 }
  emit SpcChannelVolume, { volume = $14 }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$08, $26, $40, $26, $3E, $22] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$71] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$23, $08] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$AD, $87, $B4] }
  emit SpcJump, { target = (Song_SpiritOfTheNight_Phrase08 & $FFFF) }

Song_SpiritOfTheNight_End:
