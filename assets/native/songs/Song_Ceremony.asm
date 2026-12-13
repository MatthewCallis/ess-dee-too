; SONG-1B - Ceremony.
  emit SpcSongHeader, {
    payload_bytes = Song_Ceremony_End - Song_Ceremony - 2,
    pointer_origin = (Song_Ceremony_Channel1 & $FFFF),
    channel_starts = [
      (Song_Ceremony_Channel1 & $FFFF), (Song_Ceremony_Channel2 & $FFFF),
      (Song_Ceremony_Channel3 & $FFFF), (Song_Ceremony_Channel4 & $FFFF),
      (Song_Ceremony_Channel5 & $FFFF), (Song_Ceremony_Channel6 & $FFFF),
      (Song_Ceremony_Channel7 & $FFFF), (Song_Ceremony_End & $FFFF)
    ],
    channel_end = (Song_Ceremony_End & $FFFF)
  }

Song_Ceremony_Channel1:
  emit SpcGlobalVolume, { volume = $A0 }
  emit SpcTempo, { tempo = $50 }
  emit SpcPan, { pan = $D0 }
  emit SpcChannelVolume, { volume = $A0 }
  emit SpcInstrument, { slot = $20 }
  emit SpcPitchModulationOn
  emit SpcADSRAttack, { value = $05 }
  emit SpcADSRSustainRate, { value = $03 }
  emit SpcVibrato, { parameters = [$0C, $12, $C5] }
  emit SpcOctave, { octave = $03 }
  emit SpcNotes, { events = [$87, $B4, $B4, $B4, $B4, $87, $B4, $B4, $B4, $87, $B4, $B4] }
  emit SpcNotes, { events = [$B4, $87, $B4, $B4, $B4] }
  emit SpcJump, { target = (Song_Ceremony_Channel1 & $FFFF) }

Song_Ceremony_Channel2:
  emit SpcPan, { pan = $30 }
  emit SpcChannelVolume, { volume = $A0 }
  emit SpcInstrument, { slot = $20 }
  emit SpcPitchModulationOn
  emit SpcADSRAttack, { value = $05 }
  emit SpcADSRSustainRate, { value = $03 }
  emit SpcEchoOn
  emit SpcVibrato, { parameters = [$0C, $12, $C5] }
  emit SpcOctave, { octave = $03 }
  emit SpcNotes, { events = [$2D, $B4, $B4, $B4, $B4, $1E, $B4, $B4, $B4, $1E, $B4, $B4] }
  emit SpcNotes, { events = [$B4, $1E, $B4, $B4, $B4] }
  emit SpcJump, { target = (Song_Ceremony_Channel2 & $FFFF) }

Song_Ceremony_Channel3:
  emit SpcPan, { pan = $A0 }
  emit SpcChannelVolume, { volume = $96 }
  emit SpcInstrument, { slot = $21 }
  emit SpcPitchModulationOn
  emit SpcNotes, { events = [$C3] }
  emit SpcOctave, { octave = $05 }
  emit SpcNotes, { events = [$50, $41, $05, $50, $AA, $6E, $50, $AA, $50, $41, $05, $50] }
  emit SpcNotes, { events = [$AA, $6E] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$05] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$AA, $50, $41, $05, $50, $AA, $6E, $50, $AA, $50, $41, $05] }
  emit SpcNotes, { events = [$50, $AA, $6E] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$05] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$AA, $50, $41, $05, $50, $AA, $6E, $50, $AA, $50, $41, $05] }
  emit SpcNotes, { events = [$50, $AA, $6E] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$05] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$AA, $50, $41, $05, $50, $AA, $6E, $50, $AA, $50, $41, $05] }
  emit SpcNotes, { events = [$50, $AA, $6E] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$05] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$AA] }
  emit SpcJump, { target = (Song_Ceremony_Channel3 & $FFFF) }

Song_Ceremony_Channel4:
  emit SpcPan, { pan = $60 }
  emit SpcChannelVolume, { volume = $96 }
  emit SpcInstrument, { slot = $21 }
  emit SpcPitchModulationOn
  emit SpcNotes, { events = [$C3] }
  emit SpcOctave, { octave = $04 }
  emit SpcNotes, { events = [$44, $55, $73, $AD, $53, $44, $AD, $71, $53, $44, $55, $73] }
  emit SpcNotes, { events = [$AD, $53, $44, $AD, $73, $AF, $73, $55, $44, $55, $73, $AD] }
  emit SpcNotes, { events = [$53, $44, $AD, $71, $53, $44, $55, $73, $AD, $53, $44, $AD] }
  emit SpcNotes, { events = [$73, $AF, $73, $55, $44, $55, $73, $AD, $53, $44, $AD, $71] }
  emit SpcNotes, { events = [$53, $44, $55, $73, $AD, $53, $44, $AD, $73, $AF, $73, $55] }
  emit SpcNotes, { events = [$44, $55, $73, $AD, $53, $44, $AD, $71, $53, $44, $55, $73] }
  emit SpcNotes, { events = [$AD, $53, $44, $AD, $73, $AF, $73, $55] }
  emit SpcPan, { pan = $B0 }
  emit SpcChannelVolume, { volume = $64 }
  emit SpcInstrument, { slot = $24 }
  emit SpcADSRAttack, { value = $05 }
  emit SpcADSRSustainRate, { value = $04 }
  emit SpcDelayedPitchParameter, { parameters = [$3F, $02] }
  emit SpcVibrato, { parameters = [$0F, $10, $C8] }
  emit SpcOctave, { octave = $05 }
  emit SpcNotes, { events = [$A5, $B4, $B4, $B4] }
  emit SpcDelayedPitchParameter, { parameters = [$3F, $02] }
  emit SpcNotes, { events = [$A5, $B4, $B4, $B4] }
  emit SpcVibratoOff
  emit SpcJump, { target = (Song_Ceremony_Channel4 & $FFFF) }

Song_Ceremony_Channel5:
  emit SpcPan, { pan = $80 }
  emit SpcChannelVolume, { volume = $5A }
  emit SpcInstrument, { slot = $22 }
  emit SpcPitchModulationOn
  emit SpcVibrato, { parameters = [$00, $0F, $C8] }
  emit SpcADSRAttack, { value = $06 }
  emit SpcNotes, { events = [$C3, $CB] }
  emit SpcOctave, { octave = $04 }
  emit SpcNotes, { events = [$6E, $23, $5F, $71, $BC] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$23, $14] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$8C, $71, $BC, $5F, $6E, $23, $62, $BC, $6E] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$14] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$8C, $71, $CB, $6E, $23, $5F, $71, $BC] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$23, $14] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$8C, $71, $BC, $5F, $6E, $23, $62, $BC, $6E] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$14] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$8C, $71] }
  emit SpcPan, { pan = $90 }
  emit SpcChannelVolume, { volume = $64 }
  emit SpcInstrument, { slot = $24 }
  emit SpcADSRAttack, { value = $05 }
  emit SpcADSRSustainRate, { value = $04 }
  emit SpcDelayedPitchParameter, { parameters = [$3F, $02] }
  emit SpcVibrato, { parameters = [$0F, $10, $C8] }
  emit SpcOctave, { octave = $05 }
  emit SpcNotes, { events = [$3C, $B4, $B4, $B4] }
  emit SpcDelayedPitchParameter, { parameters = [$3F, $02] }
  emit SpcNotes, { events = [$3C, $B4, $B4, $B4] }
  emit SpcVibratoOff
  emit SpcJump, { target = (Song_Ceremony_Channel5 & $FFFF) }

Song_Ceremony_Channel6:
  emit SpcPan, { pan = $70 }
  emit SpcChannelVolume, { volume = $FF }
  emit SpcInstrument, { slot = $23 }
  emit SpcPitchModulationOn
  emit SpcADSRAttack, { value = $0F }
  emit SpcADSRDecay, { value = $00 }
  emit SpcADSRSustainLevel, { value = $06 }
  emit SpcADSRSustainRate, { value = $0B }
  emit SpcOctave, { octave = $02 }
  emit SpcNotes, { events = [$96, $C3, $C3, $C3, $C3, $C3, $C3, $C3, $C3] }
  emit SpcPan, { pan = $70 }
  emit SpcChannelVolume, { volume = $4B }
  emit SpcInstrument, { slot = $25 }
  emit SpcADSRSustainRate, { value = $03 }
  emit SpcDelayedPitchParameter, { parameters = [$3F, $02] }
  emit SpcVibrato, { parameters = [$0F, $10, $C8] }
  emit SpcOctave, { octave = $04 }
  emit SpcNotes, { events = [$0F, $B4, $B4, $B4] }
  emit SpcDelayedPitchParameter, { parameters = [$3F, $02] }
  emit SpcNotes, { events = [$0F, $B4, $B4, $B4] }
  emit SpcVibratoOff
  emit SpcJump, { target = (Song_Ceremony_Channel6 & $FFFF) }

Song_Ceremony_Channel7:
  emit SpcPan, { pan = $90 }
  emit SpcChannelVolume, { volume = $FF }
  emit SpcInstrument, { slot = $23 }
  emit SpcPitchModulationOn
  emit SpcEchoOn
  emit SpcADSRAttack, { value = $0F }
  emit SpcADSRDecay, { value = $02 }
  emit SpcADSRSustainLevel, { value = $04 }
  emit SpcADSRSustainRate, { value = $0B }
  emit SpcNoteGateParameter, { value = $AD }
  emit SpcOctave, { octave = $02 }
  emit SpcNotes, { events = [$96, $C3, $C3, $C3, $C3, $C3, $C3, $C3, $C3] }
  emit SpcPan, { pan = $50 }
  emit SpcChannelVolume, { volume = $46 }
  emit SpcInstrument, { slot = $25 }
  emit SpcEchoOff
  emit SpcADSRSustainRate, { value = $03 }
  emit SpcDelayedPitchParameter, { parameters = [$3F, $02] }
  emit SpcVibrato, { parameters = [$0F, $10, $C8] }
  emit SpcOctave, { octave = $03 }
  emit SpcNotes, { events = [$5A, $B4, $B4, $B4] }
  emit SpcDelayedPitchParameter, { parameters = [$3F, $02] }
  emit SpcNotes, { events = [$5A, $B4, $B4, $B4] }
  emit SpcVibratoOff
  emit SpcJump, { target = (Song_Ceremony_Channel7 & $FFFF) }

Song_Ceremony_End:
