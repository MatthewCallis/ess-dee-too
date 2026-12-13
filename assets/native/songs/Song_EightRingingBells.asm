; SONG-15 - Eight Ringing Bells / A Bell is Tolling.
  emit SpcSongHeader, {
    payload_bytes = Song_EightRingingBells_End - Song_EightRingingBells - 2,
    pointer_origin = (Song_EightRingingBells_Channel1 & $FFFF),
    channel_starts = [
      (Song_EightRingingBells_Channel1 & $FFFF), (Song_EightRingingBells_Channel2 & $FFFF),
      (Song_EightRingingBells_Channel3 & $FFFF), (Song_EightRingingBells_Channel4 & $FFFF),
      (Song_EightRingingBells_Channel5 & $FFFF), (Song_EightRingingBells_Channel6 & $FFFF),
      (Song_EightRingingBells_Channel7 & $FFFF), (Song_EightRingingBells_Channel8 & $FFFF)
    ],
    channel_end = (Song_EightRingingBells_End & $FFFF)
  }

Song_EightRingingBells_Channel1:
  emit SpcTempo, { tempo = $8B }
  emit SpcNotes, { events = [$D1] }
  emit SpcGlobalVolume, { volume = $8C }
  emit SpcFF88Parameter, { value = $25 }

Song_EightRingingBells_Phrase01:
  emit SpcPan, { pan = $E4 }
  emit SpcOctave, { octave = $07 }
  emit SpcLoopStart, { count = $0F }
  emit SpcNotes, { events = [$C3] }
  emit SpcLoopEnd
  emit SpcPitchModulationOn
  emit SpcInstrument, { slot = $28 }
  emit SpcChannelVolume, { volume = $5A }
  emit SpcNotes, { events = [$41] }
  emit SpcChannelVolume, { volume = $2D }
  emit SpcNotes, { events = [$41] }
  emit SpcChannelVolume, { volume = $23 }
  emit SpcNotes, { events = [$41] }
  emit SpcChannelVolume, { volume = $19 }
  emit SpcNotes, { events = [$41] }
  emit SpcChannelVolume, { volume = $5A }
  emit SpcNotes, { events = [$41] }
  emit SpcChannelVolume, { volume = $2D }
  emit SpcNotes, { events = [$44] }
  emit SpcChannelVolume, { volume = $5A }
  emit SpcNotes, { events = [$50] }
  emit SpcChannelVolume, { volume = $2D }
  emit SpcNotes, { events = [$53] }
  emit SpcChannelVolume, { volume = $5A }
  emit SpcNotes, { events = [$6E] }
  emit SpcChannelVolume, { volume = $5A }
  emit SpcNotes, { events = [$41] }
  emit SpcChannelVolume, { volume = $2D }
  emit SpcNotes, { events = [$41] }
  emit SpcChannelVolume, { volume = $23 }
  emit SpcNotes, { events = [$41] }
  emit SpcChannelVolume, { volume = $19 }
  emit SpcNotes, { events = [$41] }
  emit SpcChannelVolume, { volume = $5A }
  emit SpcNotes, { events = [$41] }
  emit SpcChannelVolume, { volume = $2D }
  emit SpcNotes, { events = [$44] }
  emit SpcChannelVolume, { volume = $5A }
  emit SpcNotes, { events = [$50] }
  emit SpcChannelVolume, { volume = $2D }
  emit SpcNotes, { events = [$53] }
  emit SpcChannelVolume, { volume = $5A }
  emit SpcNotes, { events = [$6E] }
  emit SpcChannelVolume, { volume = $5A }
  emit SpcNotes, { events = [$23] }
  emit SpcChannelVolume, { volume = $2D }
  emit SpcNotes, { events = [$23] }
  emit SpcChannelVolume, { volume = $23 }
  emit SpcNotes, { events = [$23] }
  emit SpcChannelVolume, { volume = $19 }
  emit SpcNotes, { events = [$23] }
  emit SpcChannelVolume, { volume = $5A }
  emit SpcNotes, { events = [$23] }
  emit SpcChannelVolume, { volume = $2D }
  emit SpcNotes, { events = [$23] }
  emit SpcChannelVolume, { volume = $23 }
  emit SpcNotes, { events = [$23] }
  emit SpcChannelVolume, { volume = $19 }
  emit SpcNotes, { events = [$23, $B6] }
  emit SpcOctaveDecrement
  emit SpcChannelVolume, { volume = $5A }
  emit SpcNotes, { events = [$8C] }
  emit SpcChannelVolume, { volume = $2D }
  emit SpcNotes, { events = [$8C] }
  emit SpcChannelVolume, { volume = $5A }
  emit SpcNotes, { events = [$AA] }
  emit SpcChannelVolume, { volume = $2D }
  emit SpcNotes, { events = [$AA] }
  emit SpcOctaveIncrement
  emit SpcChannelVolume, { volume = $5A }
  emit SpcNotes, { events = [$23] }
  emit SpcChannelVolume, { volume = $2D }
  emit SpcNotes, { events = [$23] }
  emit SpcChannelVolume, { volume = $5A }
  emit SpcNotes, { events = [$41] }
  emit SpcChannelVolume, { volume = $2D }
  emit SpcNotes, { events = [$41] }
  emit SpcChannelVolume, { volume = $23 }
  emit SpcNotes, { events = [$41] }
  emit SpcChannelVolume, { volume = $19 }
  emit SpcNotes, { events = [$41] }
  emit SpcChannelVolume, { volume = $5A }
  emit SpcNotes, { events = [$41] }
  emit SpcChannelVolume, { volume = $2D }
  emit SpcNotes, { events = [$44] }
  emit SpcChannelVolume, { volume = $5A }
  emit SpcNotes, { events = [$50] }
  emit SpcChannelVolume, { volume = $2D }
  emit SpcNotes, { events = [$53] }
  emit SpcChannelVolume, { volume = $5A }
  emit SpcNotes, { events = [$6E] }
  emit SpcChannelVolume, { volume = $5A }
  emit SpcNotes, { events = [$41] }
  emit SpcChannelVolume, { volume = $2D }
  emit SpcNotes, { events = [$41] }
  emit SpcChannelVolume, { volume = $23 }
  emit SpcNotes, { events = [$41] }
  emit SpcChannelVolume, { volume = $19 }
  emit SpcNotes, { events = [$41] }
  emit SpcChannelVolume, { volume = $5A }
  emit SpcNotes, { events = [$8C] }
  emit SpcChannelVolume, { volume = $2D }
  emit SpcNotes, { events = [$8F] }
  emit SpcChannelVolume, { volume = $5A }
  emit SpcNotes, { events = [$6E] }
  emit SpcChannelVolume, { volume = $2D }
  emit SpcNotes, { events = [$71] }
  emit SpcChannelVolume, { volume = $5A }
  emit SpcNotes, { events = [$41] }
  emit SpcChannelVolume, { volume = $5A }
  emit SpcNotes, { events = [$23] }
  emit SpcChannelVolume, { volume = $2D }
  emit SpcNotes, { events = [$23] }
  emit SpcChannelVolume, { volume = $23 }
  emit SpcNotes, { events = [$23] }
  emit SpcChannelVolume, { volume = $19 }
  emit SpcNotes, { events = [$23] }
  emit SpcChannelVolume, { volume = $5A }
  emit SpcNotes, { events = [$23] }
  emit SpcChannelVolume, { volume = $2D }
  emit SpcNotes, { events = [$23] }
  emit SpcChannelVolume, { volume = $23 }
  emit SpcNotes, { events = [$23] }
  emit SpcChannelVolume, { volume = $19 }
  emit SpcNotes, { events = [$23, $B6] }
  emit SpcOctaveDecrement
  emit SpcChannelVolume, { volume = $5A }
  emit SpcNotes, { events = [$AA] }
  emit SpcChannelVolume, { volume = $2D }
  emit SpcNotes, { events = [$AA] }
  emit SpcOctaveIncrement
  emit SpcChannelVolume, { volume = $5A }
  emit SpcNotes, { events = [$05] }
  emit SpcChannelVolume, { volume = $2D }
  emit SpcNotes, { events = [$05] }
  emit SpcChannelVolume, { volume = $5A }
  emit SpcNotes, { events = [$23] }
  emit SpcChannelVolume, { volume = $2D }
  emit SpcNotes, { events = [$23] }
  emit SpcLoopStart, { count = $03 }
  emit SpcChannelVolume, { volume = $A0 }
  emit SpcPan, { pan = $80 }
  emit SpcInstrument, { slot = $24 }
  emit SpcOctave, { octave = $05 }
  emit SpcNotes, { events = [$6E, $C8] }
  emit SpcChannelVolume, { volume = $FF }
  emit SpcInstrument, { slot = $25 }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$6E, $C8] }
  emit SpcChannelVolume, { volume = $A0 }
  emit SpcInstrument, { slot = $24 }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$6E, $CB, $71] }
  emit SpcChannelVolume, { volume = $FF }
  emit SpcInstrument, { slot = $25 }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$6E, $C8] }
  emit SpcChannelVolume, { volume = $A0 }
  emit SpcInstrument, { slot = $24 }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$6E, $C8] }
  emit SpcChannelVolume, { volume = $FF }
  emit SpcInstrument, { slot = $25 }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$6E, $C8] }
  emit SpcChannelVolume, { volume = $A0 }
  emit SpcInstrument, { slot = $24 }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$6E, $CB, $71] }
  emit SpcChannelVolume, { volume = $FF }
  emit SpcInstrument, { slot = $25 }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$6E] }
  emit SpcChannelVolume, { volume = $A0 }
  emit SpcInstrument, { slot = $24 }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$6E] }
  emit SpcLoopEnd
  emit SpcNotes, { events = [$6E, $C8] }
  emit SpcChannelVolume, { volume = $FF }
  emit SpcInstrument, { slot = $25 }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$6E, $C8] }
  emit SpcChannelVolume, { volume = $A0 }
  emit SpcInstrument, { slot = $24 }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$6E, $CB, $71] }
  emit SpcChannelVolume, { volume = $FF }
  emit SpcInstrument, { slot = $25 }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$71, $71] }
  emit SpcChannelVolume, { volume = $A0 }
  emit SpcInstrument, { slot = $24 }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$6E] }
  emit SpcJump, { target = (Song_EightRingingBells_Phrase01 & $FFFF) }

Song_EightRingingBells_Channel2:
  emit SpcNotes, { events = [$D0] }

Song_EightRingingBells_Phrase02:
  emit SpcPan, { pan = $E9 }
  emit SpcChannelVolume, { volume = $69 }
  emit SpcInstrument, { slot = $20 }
  emit SpcOctave, { octave = $05 }
  emit SpcPitchModulationOn
  emit SpcLoopStart, { count = $01 }
  emit SpcNotes, { events = [$3C, $B4, $B4, $B4, $1E, $B4, $B4, $B4] }
  emit SpcLoopEnd
  emit SpcLoopStart, { count = $01 }
  emit SpcPan, { pan = $4E }
  emit SpcNotes, { events = [$44, $CB, $44, $CB, $41, $26, $71, $41, $26, $71, $41, $26] }
  emit SpcNotes, { events = [$CB] }
  emit SpcLoopEnd
  emit SpcNotes, { events = [$3E, $AD] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$08] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$AD, $71, $41, $44, $62, $41, $23, $3E, $5C, $6B, $5E, $CB] }
  emit SpcLoopStart, { count = $01 }
  emit SpcNotes, { events = [$44, $CB, $44, $CB, $41, $26, $71, $41, $26, $71, $41, $26] }
  emit SpcNotes, { events = [$CB] }
  emit SpcLoopEnd
  emit SpcNotes, { events = [$3E, $AD] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$08] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$AD, $71, $41, $71, $8F, $A9, $8F, $6A, $62, $71, $3D, $C8] }
  emit SpcPan, { pan = $BC }
  emit SpcNotes, { events = [$50, $44, $08, $50, $44, $08, $53, $CB, $71, $CB, $50, $44] }
  emit SpcNotes, { events = [$08, $50, $44, $08, $53, $CB, $71, $CB, $50, $44, $08, $53] }
  emit SpcNotes, { events = [$CB, $71, $CB, $8C, $71, $44, $8C, $71, $44, $8F, $CB] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$08, $CB] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$AA, $71, $44, $8C, $71, $44, $8F, $CB] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$08, $CB] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$AA, $71, $44, $8F, $CB, $71, $CB, $50, $44, $08, $50, $44] }
  emit SpcNotes, { events = [$08, $53, $CB, $71, $CB, $50, $44, $08, $50, $44, $08, $53] }
  emit SpcNotes, { events = [$CB, $71, $CB, $50, $44, $08, $53, $CB, $71, $CB, $8C, $71] }
  emit SpcNotes, { events = [$44, $8C, $71, $44, $8F, $CB] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$08, $CB] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$AA, $71, $44, $8F, $CB, $6A, $B4, $71, $CB, $4C, $B4] }
  emit SpcJump, { target = (Song_EightRingingBells_Phrase02 & $FFFF) }

Song_EightRingingBells_Channel3:
  emit SpcNotes, { events = [$D1] }

Song_EightRingingBells_Phrase03:
  emit SpcPan, { pan = $C6 }
  emit SpcChannelVolume, { volume = $78 }
  emit SpcInstrument, { slot = $20 }
  emit SpcOctave, { octave = $04 }
  emit SpcPitchModulationOn
  emit SpcNotes, { events = [$A5, $B6] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$02] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$A5] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$00] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$87, $B6, $A7, $87, $A5, $A5, $B6] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$02, $20, $02] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$A7] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$02] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$87, $B6, $A7, $87, $B4] }
  emit SpcLoopStart, { count = $01 }
  emit SpcPan, { pan = $4E }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$08, $CB, $08, $CB, $05] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$8F] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$26, $05] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$8F] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$26, $05] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$8F, $CB] }
  emit SpcLoopEnd
  emit SpcNotes, { events = [$6B, $89, $AA, $AD] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$17] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$AA, $8C, $A7] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$11, $20] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$A9, $CB] }
  emit SpcLoopStart, { count = $01 }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$08, $CB, $08, $CB, $05] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$8F] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$26, $05] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$8F] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$26, $05] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$8F, $CB] }
  emit SpcLoopEnd
  emit SpcNotes, { events = [$6B, $89, $AA] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$26, $44, $5E, $44, $1F, $17, $26] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$A6, $C8] }
  emit SpcChannelVolume, { volume = $5A }
  emit SpcInstrument, { slot = $21 }
  emit SpcPan, { pan = $44 }
  emit SpcNotes, { events = [$C8] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$8F, $CB, $8F, $C8, $71, $C8, $8F, $CB, $8F, $CB, $AD, $71] }
  emit SpcNotes, { events = [$C8, $8F, $CB, $8F, $C8, $71, $C8, $8F, $CB, $8F, $CB, $8F] }
  emit SpcNotes, { events = [$AD, $C8] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$08, $CB, $08, $C8] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$AD, $C8] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$08, $CB, $08, $CB, $26] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$AD, $C8] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$08, $CB, $08, $C8] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$AD, $C8] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$08, $CB, $08, $CB, $26, $44, $C8] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$8F, $CB, $8F, $C8, $71, $C8, $8F, $CB, $8F, $CB, $AD, $71] }
  emit SpcNotes, { events = [$C8, $8F, $CB, $8F, $C8, $71, $C8, $8F, $CB, $8F, $CB, $8F] }
  emit SpcNotes, { events = [$AD, $C8] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$08, $CB, $08, $C8] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$AD, $C8] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$08, $CB, $08, $CB, $26] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$AD, $C8] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$08, $CB, $08, $CB] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$AD, $CB, $C8] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$08, $CB, $08, $CB] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$AD, $CB, $C8, $8F, $CB, $8F, $CB, $71, $CB, $C8, $8F, $CB] }
  emit SpcNotes, { events = [$8F, $CB, $71, $CB] }
  emit SpcJump, { target = (Song_EightRingingBells_Phrase03 & $FFFF) }

Song_EightRingingBells_Channel4:
  emit SpcNotes, { events = [$D1] }

Song_EightRingingBells_Phrase04:
  emit SpcPan, { pan = $A3 }
  emit SpcChannelVolume, { volume = $69 }
  emit SpcInstrument, { slot = $20 }
  emit SpcOctave, { octave = $04 }
  emit SpcPitchModulationOn
  emit SpcLoopStart, { count = $01 }
  emit SpcNotes, { events = [$87, $B4, $B4, $B4, $69, $B4, $B4, $B4] }
  emit SpcLoopEnd
  emit SpcPan, { pan = $80 }
  emit SpcChannelVolume, { volume = $91 }
  emit SpcInstrument, { slot = $27 }
  emit SpcADSRSustainRate, { value = $05 }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$53, $71] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$08, $44, $4D, $B9, $44, $08, $53, $44, $08] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$71, $53, $71] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$08, $44, $4D, $B9, $44, $08, $71, $44, $08] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$53, $3C, $B6, $62, $44, $23, $3C, $B4, $53, $71] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$08, $44, $4D, $B9, $44, $08, $53, $44, $08] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$71, $53, $71] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$08, $44, $4D, $B9, $44, $08, $71, $44, $08] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$53, $3C, $B6, $62, $44, $23, $3C, $B6] }
  emit SpcChannelVolume, { volume = $FF }
  emit SpcInstrument, { slot = $25 }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$6B] }
  emit SpcLoopStart, { count = $01 }
  emit SpcChannelVolume, { volume = $9B }
  emit SpcInstrument, { slot = $27 }
  emit SpcADSRSustainRate, { value = $05 }
  emit SpcOctave, { octave = $04 }
  emit SpcNotes, { events = [$53, $53, $C5, $CB, $44, $53, $53, $CB, $44, $53, $71] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$08, $44, $53, $53, $C5, $CB, $44, $53, $53, $CB, $44, $71] }
  emit SpcNotes, { events = [$44, $08] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$AD, $8F, $8F, $C5, $CB, $71, $8F, $8F, $CB, $71, $8F] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$08, $44, $71, $8F, $8F, $C5, $CB, $71, $8F, $8F, $CB, $71] }
  emit SpcNotes, { events = [$AD, $71, $44] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$8F] }
  emit SpcLoopEnd
  emit SpcNotes, { events = [$53, $53, $C5, $CB] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$44, $53, $53, $CB, $44, $08] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$8F, $5F] }
  emit SpcJump, { target = (Song_EightRingingBells_Phrase04 & $FFFF) }

Song_EightRingingBells_Channel5:
  emit SpcNotes, { events = [$D0] }

Song_EightRingingBells_Phrase05:
  emit SpcPan, { pan = $80 }
  emit SpcChannelVolume, { volume = $69 }
  emit SpcInstrument, { slot = $20 }
  emit SpcOctave, { octave = $04 }
  emit SpcPitchModulationOn
  emit SpcLoopStart, { count = $01 }
  emit SpcNotes, { events = [$4B, $B4, $B4, $B4, $3C, $B4, $B4, $B4] }
  emit SpcLoopEnd
  emit SpcChannelVolume, { volume = $50 }
  emit SpcInstrument, { slot = $23 }
  emit SpcPan, { pan = $B2 }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$44, $CB, $44, $CB, $41, $26, $71, $41, $26, $71, $41, $26] }
  emit SpcNotes, { events = [$CB, $44, $CB, $44, $CB, $41, $26, $71, $41, $26, $71, $41] }
  emit SpcNotes, { events = [$26, $CB, $AD] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$08] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$AD, $71, $3E, $B9, $71, $8F, $6E, $5F, $6B, $89, $A6, $BC] }
  emit SpcNotes, { events = [$CB, $44, $CB, $44, $CB, $41, $26, $71, $41, $26, $71, $41] }
  emit SpcNotes, { events = [$26, $CB, $44, $CB, $44, $CB, $41, $26, $71, $41, $26, $71] }
  emit SpcNotes, { events = [$41, $26, $CB, $AD] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$08] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$AD, $71, $3E, $B9, $AD] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$08, $22, $08] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$A6, $8F, $AD, $6A, $C8] }
  emit SpcChannelVolume, { volume = $5A }
  emit SpcInstrument, { slot = $21 }
  emit SpcPan, { pan = $44 }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$53] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$08, $53, $08, $53, $08] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$53] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$44] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$53] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$08, $53, $08, $53, $08, $71, $44] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$53] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$08, $53, $08, $53, $08] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$53] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$44] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$53] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$08, $53, $08, $53, $08, $53, $71] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$8F] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$44, $8F, $44, $8F, $44] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$8F] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$71] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$8F] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$44, $8F, $44, $8F, $44, $AD, $71] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$8F] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$44, $8F, $44, $8F, $44] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$8F] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$71] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$8F] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$44, $8F, $44, $8F, $44, $AD] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$08] }
  emit SpcOctaveDecrement
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$53] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$08, $53, $08, $53, $08] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$53] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$44] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$53] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$08, $53, $08, $53, $08, $71, $44] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$53] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$08, $53, $08, $53, $08] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$53] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$44] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$53] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$08, $53, $08, $53, $08, $53, $71] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$8F] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$44, $8F, $44, $8F, $44] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$8F] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$71] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$8F] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$44, $8F, $44, $8F, $44, $AD, $71] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$8F] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$44, $8F, $44, $8F, $44, $71, $44] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$8F] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$44, $8F, $44, $8F, $44, $71, $44] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$53] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$08, $53, $08, $53, $08, $44, $08] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$53] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$08, $53, $08, $53, $08, $44, $08] }
  emit SpcJump, { target = (Song_EightRingingBells_Phrase05 & $FFFF) }

Song_EightRingingBells_Channel6:
  emit SpcNotes, { events = [$D1] }

Song_EightRingingBells_Phrase06:
  emit SpcPan, { pan = $5D }
  emit SpcChannelVolume, { volume = $69 }
  emit SpcInstrument, { slot = $20 }
  emit SpcOctave, { octave = $03 }
  emit SpcPitchModulationOn
  emit SpcLoopStart, { count = $01 }
  emit SpcNotes, { events = [$87, $B4, $B4, $B4, $69, $B4, $B4, $B4] }
  emit SpcLoopEnd
  emit SpcChannelVolume, { volume = $50 }
  emit SpcInstrument, { slot = $23 }
  emit SpcPan, { pan = $B2 }
  emit SpcOctaveIncrement
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$08, $CB, $08, $CB, $04, $CB, $04, $CB, $05, $C8, $08, $CB] }
  emit SpcNotes, { events = [$08, $CB, $04, $CB, $04, $CB, $05, $C8] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$A5, $B4, $B4, $B5, $BC, $CB] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$08, $CB, $08, $CB, $04, $CB, $04, $CB, $05, $C8, $08, $CB] }
  emit SpcNotes, { events = [$08, $CB, $04, $CB, $04, $CB, $05, $C8] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$A5, $B4, $B4, $B5, $C8] }
  emit SpcPan, { pan = $80 }
  emit SpcOctaveIncrement
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$05, $C8, $05, $C8, $08, $CB, $26, $CB, $05, $C8, $05, $C8] }
  emit SpcNotes, { events = [$08, $CB, $26, $CB, $05, $C8, $08, $CB, $26, $CB, $41, $C8] }
  emit SpcNotes, { events = [$41, $C8, $44, $CB, $71, $CB, $41, $C8, $41, $C8, $44, $CB] }
  emit SpcNotes, { events = [$71, $CB, $41, $C8, $44, $CB, $26, $CB, $05, $C8, $05, $C8] }
  emit SpcNotes, { events = [$08, $CB, $26, $CB, $05, $C8, $05, $C8, $08, $CB, $26, $CB] }
  emit SpcNotes, { events = [$05, $C8, $08, $CB, $26, $CB, $41, $C8, $41, $C8, $44, $CB] }
  emit SpcNotes, { events = [$71, $CB, $41, $C8, $44, $CB] }
  emit SpcVibrato, { parameters = [$3C, $12, $C4] }
  emit SpcNotes, { events = [$1F, $B5, $BC, $CB, $26, $CB, $01, $B4] }
  emit SpcVibratoOff
  emit SpcJump, { target = (Song_EightRingingBells_Phrase06 & $FFFF) }

Song_EightRingingBells_Channel7:
  emit SpcNotes, { events = [$D1] }

Song_EightRingingBells_Phrase07:
  emit SpcPan, { pan = $50 }
  emit SpcChannelVolume, { volume = $22 }
  emit SpcInstrument, { slot = $26 }
  emit SpcOctave, { octave = $07 }
  emit SpcPitchModulationOn
  emit SpcADSRAttack, { value = $07 }
  emit SpcVibrato, { parameters = [$0F, $11, $C4] }
  emit SpcLoopStart, { count = $01 }
  emit SpcNotes, { events = [$3C] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$87] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$3C, $69, $1E] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$69] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$1E, $69] }
  emit SpcLoopEnd
  emit SpcChannelVolume, { volume = $50 }
  emit SpcInstrument, { slot = $23 }
  emit SpcPan, { pan = $A0 }
  emit SpcVibratoOff
  emit SpcOctaveDecrement
  emit SpcOctaveDecrement
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$53, $CB, $53, $CB, $4F, $CB, $4F, $CB, $50, $C8, $53, $CB] }
  emit SpcNotes, { events = [$53, $CB, $4F, $CB, $4F, $CB, $50, $C8, $3C, $B4, $B4, $B5] }
  emit SpcNotes, { events = [$BC, $CB, $53, $CB, $53, $CB, $4F, $CB, $4F, $CB, $50, $C8] }
  emit SpcNotes, { events = [$53, $CB, $53, $CB, $4F, $CB, $4F, $CB, $50, $C8, $3C, $B4] }
  emit SpcNotes, { events = [$B4, $B5, $C8] }
  emit SpcPan, { pan = $80 }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$6E, $53, $CB, $6E, $53, $CB, $71, $CB, $8F, $CB, $6E, $53] }
  emit SpcNotes, { events = [$CB, $6E, $53, $CB, $71, $CB, $8F, $CB, $6E, $53, $CB, $71] }
  emit SpcNotes, { events = [$CB, $8F, $CB, $AA, $8F, $CB, $AA, $8F, $CB, $AD, $CB] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$26, $CB] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$AA, $8F, $CB, $AA, $8F, $CB, $AD, $CB] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$26, $CB] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$AA, $8F, $CB, $AD, $CB, $8F, $CB, $6E, $53, $CB, $6E, $53] }
  emit SpcNotes, { events = [$CB, $71, $CB, $8F, $CB, $6E, $53, $CB, $6E, $53, $CB, $71] }
  emit SpcNotes, { events = [$CB, $8F, $CB, $6E, $53, $CB, $71, $CB, $8F, $CB, $AA, $8F] }
  emit SpcNotes, { events = [$CB, $AA, $8F, $CB, $AD, $CB] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$26, $CB] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$AA, $8F, $CB, $AD, $CB] }
  emit SpcVibrato, { parameters = [$3C, $12, $C4] }
  emit SpcNotes, { events = [$A6, $B5, $BC, $CB, $AD, $CB, $88, $B4] }
  emit SpcVibratoOff
  emit SpcJump, { target = (Song_EightRingingBells_Phrase07 & $FFFF) }

Song_EightRingingBells_Channel8:
  emit SpcNotes, { events = [$D1] }

Song_EightRingingBells_Phrase08:
  emit SpcPan, { pan = $2D }
  emit SpcChannelVolume, { volume = $22 }
  emit SpcInstrument, { slot = $26 }
  emit SpcOctave, { octave = $06 }
  emit SpcPitchModulationOn
  emit SpcADSRAttack, { value = $07 }
  emit SpcVibrato, { parameters = [$0F, $11, $C4] }
  emit SpcNotes, { events = [$C5, $6B, $B6] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$20, $B6] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$89, $B6] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$02, $B6] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$3E, $B6] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$02, $B6] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$6B, $B6] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$20, $B6] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$6B, $B6] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$20, $B6] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$89, $B6] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$02, $B6] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$3E, $B6] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$02, $B6] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$6B, $B6] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$20] }
  emit SpcVibratoOff
  emit SpcPan, { pan = $1C }
  emit SpcInstrument, { slot = $28 }
  emit SpcNotes, { events = [$CB] }
  emit SpcChannelVolume, { volume = $32 }
  emit SpcNotes, { events = [$41] }
  emit SpcChannelVolume, { volume = $28 }
  emit SpcNotes, { events = [$41] }
  emit SpcChannelVolume, { volume = $1E }
  emit SpcNotes, { events = [$41] }
  emit SpcChannelVolume, { volume = $14 }
  emit SpcNotes, { events = [$44, $BC] }
  emit SpcChannelVolume, { volume = $32 }
  emit SpcNotes, { events = [$41] }
  emit SpcChannelVolume, { volume = $28 }
  emit SpcNotes, { events = [$44] }
  emit SpcChannelVolume, { volume = $32 }
  emit SpcNotes, { events = [$50] }
  emit SpcChannelVolume, { volume = $28 }
  emit SpcNotes, { events = [$53] }
  emit SpcChannelVolume, { volume = $32 }
  emit SpcNotes, { events = [$71, $BC] }
  emit SpcChannelVolume, { volume = $32 }
  emit SpcNotes, { events = [$41] }
  emit SpcChannelVolume, { volume = $28 }
  emit SpcNotes, { events = [$41] }
  emit SpcChannelVolume, { volume = $1E }
  emit SpcNotes, { events = [$41] }
  emit SpcChannelVolume, { volume = $14 }
  emit SpcNotes, { events = [$44, $BC] }
  emit SpcChannelVolume, { volume = $32 }
  emit SpcNotes, { events = [$41] }
  emit SpcChannelVolume, { volume = $28 }
  emit SpcNotes, { events = [$44] }
  emit SpcChannelVolume, { volume = $32 }
  emit SpcNotes, { events = [$50] }
  emit SpcChannelVolume, { volume = $28 }
  emit SpcNotes, { events = [$53] }
  emit SpcChannelVolume, { volume = $32 }
  emit SpcNotes, { events = [$71, $BC] }
  emit SpcChannelVolume, { volume = $32 }
  emit SpcNotes, { events = [$23] }
  emit SpcChannelVolume, { volume = $28 }
  emit SpcNotes, { events = [$23] }
  emit SpcChannelVolume, { volume = $1E }
  emit SpcNotes, { events = [$23] }
  emit SpcChannelVolume, { volume = $14 }
  emit SpcNotes, { events = [$26, $BC] }
  emit SpcChannelVolume, { volume = $32 }
  emit SpcNotes, { events = [$23] }
  emit SpcChannelVolume, { volume = $28 }
  emit SpcNotes, { events = [$23] }
  emit SpcChannelVolume, { volume = $1E }
  emit SpcNotes, { events = [$23] }
  emit SpcChannelVolume, { volume = $14 }
  emit SpcNotes, { events = [$26, $B6, $BC] }
  emit SpcOctaveDecrement
  emit SpcChannelVolume, { volume = $32 }
  emit SpcNotes, { events = [$8C] }
  emit SpcChannelVolume, { volume = $28 }
  emit SpcNotes, { events = [$8F, $BC] }
  emit SpcChannelVolume, { volume = $32 }
  emit SpcNotes, { events = [$AA] }
  emit SpcChannelVolume, { volume = $28 }
  emit SpcNotes, { events = [$AA] }
  emit SpcOctaveIncrement
  emit SpcChannelVolume, { volume = $32 }
  emit SpcNotes, { events = [$23] }
  emit SpcChannelVolume, { volume = $28 }
  emit SpcNotes, { events = [$26, $BC] }
  emit SpcChannelVolume, { volume = $32 }
  emit SpcNotes, { events = [$41] }
  emit SpcChannelVolume, { volume = $28 }
  emit SpcNotes, { events = [$41] }
  emit SpcChannelVolume, { volume = $1E }
  emit SpcNotes, { events = [$41] }
  emit SpcChannelVolume, { volume = $14 }
  emit SpcNotes, { events = [$44, $BC] }
  emit SpcChannelVolume, { volume = $32 }
  emit SpcNotes, { events = [$41] }
  emit SpcChannelVolume, { volume = $28 }
  emit SpcNotes, { events = [$44] }
  emit SpcChannelVolume, { volume = $32 }
  emit SpcNotes, { events = [$50] }
  emit SpcChannelVolume, { volume = $28 }
  emit SpcNotes, { events = [$53] }
  emit SpcChannelVolume, { volume = $32 }
  emit SpcNotes, { events = [$71, $BC] }
  emit SpcChannelVolume, { volume = $32 }
  emit SpcNotes, { events = [$41] }
  emit SpcChannelVolume, { volume = $28 }
  emit SpcNotes, { events = [$41] }
  emit SpcChannelVolume, { volume = $1E }
  emit SpcNotes, { events = [$41] }
  emit SpcChannelVolume, { volume = $14 }
  emit SpcNotes, { events = [$44, $BC] }
  emit SpcChannelVolume, { volume = $32 }
  emit SpcNotes, { events = [$8C] }
  emit SpcChannelVolume, { volume = $28 }
  emit SpcNotes, { events = [$8F] }
  emit SpcChannelVolume, { volume = $32 }
  emit SpcNotes, { events = [$6E] }
  emit SpcChannelVolume, { volume = $28 }
  emit SpcNotes, { events = [$71] }
  emit SpcChannelVolume, { volume = $32 }
  emit SpcNotes, { events = [$44, $BC] }
  emit SpcChannelVolume, { volume = $32 }
  emit SpcNotes, { events = [$23] }
  emit SpcChannelVolume, { volume = $28 }
  emit SpcNotes, { events = [$23] }
  emit SpcChannelVolume, { volume = $1E }
  emit SpcNotes, { events = [$23] }
  emit SpcChannelVolume, { volume = $14 }
  emit SpcNotes, { events = [$26, $BC] }
  emit SpcChannelVolume, { volume = $32 }
  emit SpcNotes, { events = [$23] }
  emit SpcChannelVolume, { volume = $28 }
  emit SpcNotes, { events = [$23] }
  emit SpcChannelVolume, { volume = $1E }
  emit SpcNotes, { events = [$23] }
  emit SpcChannelVolume, { volume = $14 }
  emit SpcNotes, { events = [$26, $B6, $BC] }
  emit SpcOctaveDecrement
  emit SpcChannelVolume, { volume = $32 }
  emit SpcNotes, { events = [$AA] }
  emit SpcChannelVolume, { volume = $28 }
  emit SpcNotes, { events = [$AD, $BC] }
  emit SpcOctaveIncrement
  emit SpcChannelVolume, { volume = $32 }
  emit SpcNotes, { events = [$05] }
  emit SpcChannelVolume, { volume = $28 }
  emit SpcNotes, { events = [$05] }
  emit SpcChannelVolume, { volume = $32 }
  emit SpcNotes, { events = [$23] }
  emit SpcChannelVolume, { volume = $28 }
  emit SpcNotes, { events = [$26] }
  emit SpcPan, { pan = $80 }
  emit SpcPitchSlide, { parameters = [$C0, $80] }
  emit SpcOctaveDecrement
  emit SpcOctaveDecrement
  emit SpcChannelVolume, { volume = $5A }
  emit SpcNotes, { events = [$53] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$08] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$AD] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$08] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$8F] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$08] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$71] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$08] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$53] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$08] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$AD] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$08] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$8F] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$08] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$71] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$26] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$53] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$08] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$AD] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$08] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$8F] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$08] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$71] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$08] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$53] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$08] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$AD] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$08] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$8F] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$08] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$71] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$26] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$8F] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$44, $26, $44, $08, $44] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$AD] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$44] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$8F] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$44, $26, $44, $08, $44] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$AD] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$71] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$8F] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$44, $26, $44, $08, $44] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$AD] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$44] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$8F] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$44, $26, $44, $08, $44] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$AD] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$71] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$53] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$08] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$AD] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$08] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$8F] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$08] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$71] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$08] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$53] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$08] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$AD] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$08] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$8F] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$08] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$71] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$26] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$53] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$08] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$AD] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$08] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$8F] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$08] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$71] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$08] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$53] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$08] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$AD] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$08] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$8F] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$08] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$71] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$26] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$8F] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$44, $26, $44, $08, $44] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$AD] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$44] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$8F] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$44, $26, $44, $08, $44] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$AD] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$71] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$8F] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$44, $26, $44, $08, $44] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$AD, $71, $8F] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$44, $26, $44, $08, $44] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$AD, $71, $53] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$08] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$AD] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$08] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$8F] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$08] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$71, $44, $53] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$08] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$AD] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$08] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$8F] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$08] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$71, $08] }
  emit SpcPitchSlideOff
  emit SpcJump, { target = (Song_EightRingingBells_Phrase08 & $FFFF) }

Song_EightRingingBells_End:
