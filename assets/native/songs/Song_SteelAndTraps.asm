; SONG-26 - Steel and Traps / Steel and Snare.
  emit SpcSongHeader, {
    payload_bytes = Song_SteelAndTraps_End - Song_SteelAndTraps - 2,
    pointer_origin = (Song_SteelAndTraps_Channel1 & $FFFF),
    channel_starts = [
      (Song_SteelAndTraps_Channel1 & $FFFF), (Song_SteelAndTraps_Channel2 & $FFFF),
      (Song_SteelAndTraps_Channel3 & $FFFF), (Song_SteelAndTraps_Channel4 & $FFFF),
      (Song_SteelAndTraps_Channel5 & $FFFF), (Song_SteelAndTraps_Channel6 & $FFFF),
      (Song_SteelAndTraps_Channel7 & $FFFF), (Song_SteelAndTraps_Channel8 & $FFFF)
    ],
    channel_end = (Song_SteelAndTraps_End & $FFFF)
  }

Song_SteelAndTraps_Channel1:
  emit SpcGlobalVolume, { volume = $69 }
  emit SpcFF88Parameter, { value = $21 }

Song_SteelAndTraps_Phrase01:
  emit SpcTempo, { tempo = $64 }
  emit SpcPan, { pan = $01 }
  emit SpcChannelVolume, { volume = $3C }
  emit SpcInstrument, { slot = $26 }
  emit SpcADSRAttack, { value = $0A }
  emit SpcADSRSustainRate, { value = $00 }
  emit SpcPitchModulationOn
  emit SpcOctave, { octave = $03 }
  emit SpcNotes, { events = [$1E, $BC, $B4, $BC, $B4, $BC, $B4, $BC, $B4, $BC, $B4, $BC] }
  emit SpcJump, { target = (Song_SteelAndTraps_Phrase01 & $FFFF) }

Song_SteelAndTraps_Channel2:
  emit SpcPan, { pan = $FF }
  emit SpcChannelVolume, { volume = $3C }
  emit SpcInstrument, { slot = $26 }
  emit SpcNoteGateParameter, { value = $FE }
  emit SpcADSRAttack, { value = $0A }
  emit SpcADSRSustainRate, { value = $00 }
  emit SpcPitchModulationOn
  emit SpcOctave, { octave = $03 }
  emit SpcNotes, { events = [$1E, $BC, $B4, $BC, $B4, $BC, $B4, $BC, $B4, $BC] }
  emit SpcJump, { target = (Song_SteelAndTraps_Channel2 & $FFFF) }

Song_SteelAndTraps_Channel3:
  emit SpcPan, { pan = $80 }
  emit SpcNotes, { events = [$C3] }
  emit SpcJump, { target = (Song_SteelAndTraps_Channel3 & $FFFF) }

Song_SteelAndTraps_Channel4:
  emit SpcPan, { pan = $80 }
  emit SpcLoopStart, { count = $01 }
  emit SpcLoopStart, { count = $04 }
  emit SpcOctave, { octave = $05 }
  emit SpcChannelVolume, { volume = $A0 }
  emit SpcInstrument, { slot = $20 }
  emit SpcNotes, { events = [$73, $71, $75, $75] }
  emit SpcOctaveIncrement
  emit SpcChannelVolume, { volume = $FF }
  emit SpcInstrument, { slot = $21 }
  emit SpcNotes, { events = [$6E] }
  emit SpcOctaveDecrement
  emit SpcChannelVolume, { volume = $A0 }
  emit SpcInstrument, { slot = $20 }
  emit SpcNotes, { events = [$75, $75, $75, $75, $75, $75, $75, $75] }
  emit SpcOctaveIncrement
  emit SpcChannelVolume, { volume = $FF }
  emit SpcInstrument, { slot = $21 }
  emit SpcNotes, { events = [$70] }
  emit SpcOctaveDecrement
  emit SpcChannelVolume, { volume = $A0 }
  emit SpcInstrument, { slot = $20 }
  emit SpcNotes, { events = [$71] }
  emit SpcOctaveIncrement
  emit SpcChannelVolume, { volume = $FF }
  emit SpcInstrument, { slot = $21 }
  emit SpcNotes, { events = [$73] }
  emit SpcOctaveDecrement
  emit SpcChannelVolume, { volume = $A0 }
  emit SpcInstrument, { slot = $20 }
  emit SpcNotes, { events = [$71, $71, $75, $75, $73, $71, $71, $73, $73] }
  emit SpcOctaveIncrement
  emit SpcChannelVolume, { volume = $FF }
  emit SpcInstrument, { slot = $21 }
  emit SpcNotes, { events = [$71] }
  emit SpcOctaveDecrement
  emit SpcChannelVolume, { volume = $A0 }
  emit SpcInstrument, { slot = $20 }
  emit SpcNotes, { events = [$73] }
  emit SpcOctaveIncrement
  emit SpcChannelVolume, { volume = $FF }
  emit SpcInstrument, { slot = $21 }
  emit SpcNotes, { events = [$73] }
  emit SpcOctaveDecrement
  emit SpcChannelVolume, { volume = $A0 }
  emit SpcInstrument, { slot = $20 }
  emit SpcNotes, { events = [$74, $74, $74] }
  emit SpcLoopEnd
  emit SpcNotes, { events = [$73, $71, $75, $75] }
  emit SpcOctaveIncrement
  emit SpcChannelVolume, { volume = $FF }
  emit SpcInstrument, { slot = $21 }
  emit SpcNotes, { events = [$6E] }
  emit SpcOctaveDecrement
  emit SpcChannelVolume, { volume = $A0 }
  emit SpcInstrument, { slot = $20 }
  emit SpcNotes, { events = [$75, $75, $75, $75, $75, $75, $75, $75] }
  emit SpcOctaveIncrement
  emit SpcChannelVolume, { volume = $FF }
  emit SpcInstrument, { slot = $21 }
  emit SpcNotes, { events = [$70] }
  emit SpcOctaveDecrement
  emit SpcChannelVolume, { volume = $A0 }
  emit SpcInstrument, { slot = $20 }
  emit SpcNotes, { events = [$71] }
  emit SpcOctaveIncrement
  emit SpcChannelVolume, { volume = $FF }
  emit SpcInstrument, { slot = $21 }
  emit SpcNotes, { events = [$73] }
  emit SpcOctaveDecrement
  emit SpcChannelVolume, { volume = $A0 }
  emit SpcInstrument, { slot = $20 }
  emit SpcNotes, { events = [$71, $71, $75, $75, $73, $71, $71, $73, $73] }
  emit SpcOctaveIncrement
  emit SpcChannelVolume, { volume = $FF }
  emit SpcInstrument, { slot = $21 }
  emit SpcNotes, { events = [$71] }
  emit SpcOctaveDecrement
  emit SpcChannelVolume, { volume = $A0 }
  emit SpcInstrument, { slot = $20 }
  emit SpcNotes, { events = [$73] }
  emit SpcOctaveIncrement
  emit SpcChannelVolume, { volume = $FF }
  emit SpcInstrument, { slot = $21 }
  emit SpcNotes, { events = [$73] }
  emit SpcOctaveDecrement
  emit SpcChannelVolume, { volume = $A0 }
  emit SpcInstrument, { slot = $20 }
  emit SpcNotes, { events = [$74, $74, $74] }
  emit SpcOctaveIncrement
  emit SpcChannelVolume, { volume = $FF }
  emit SpcInstrument, { slot = $21 }
  emit SpcNotes, { events = [$73] }
  emit SpcOctaveDecrement
  emit SpcChannelVolume, { volume = $A0 }
  emit SpcInstrument, { slot = $20 }
  emit SpcNotes, { events = [$73, $CD, $75, $75, $73, $73, $73, $73] }
  emit SpcOctaveIncrement
  emit SpcChannelVolume, { volume = $FF }
  emit SpcInstrument, { slot = $21 }
  emit SpcNotes, { events = [$73] }
  emit SpcOctaveDecrement
  emit SpcChannelVolume, { volume = $A0 }
  emit SpcInstrument, { slot = $20 }
  emit SpcNotes, { events = [$76, $76, $76, $75, $75] }
  emit SpcOctaveIncrement
  emit SpcChannelVolume, { volume = $FF }
  emit SpcInstrument, { slot = $21 }
  emit SpcNotes, { events = [$73] }
  emit SpcLoopEnd
  emit SpcOctaveDecrement
  emit SpcChannelVolume, { volume = $A0 }
  emit SpcInstrument, { slot = $20 }
  emit SpcNotes, { events = [$6E, $6E, $74, $74, $74, $71, $6E, $70, $70, $71, $6E, $6E] }
  emit SpcNotes, { events = [$74, $74, $74, $71, $6E, $70, $70, $71, $6E, $6E, $74, $74] }
  emit SpcNotes, { events = [$74, $71, $6E, $70, $70, $71, $6E, $6E, $74, $74, $74, $71] }
  emit SpcNotes, { events = [$6E, $70] }
  emit SpcOctaveIncrement
  emit SpcChannelVolume, { volume = $FF }
  emit SpcInstrument, { slot = $21 }
  emit SpcNotes, { events = [$71] }
  emit SpcOctaveDecrement
  emit SpcChannelVolume, { volume = $A0 }
  emit SpcInstrument, { slot = $20 }
  emit SpcNotes, { events = [$73] }
  emit SpcOctaveIncrement
  emit SpcChannelVolume, { volume = $FF }
  emit SpcInstrument, { slot = $21 }
  emit SpcNotes, { events = [$73, $73] }
  emit SpcPan, { pan = $80 }
  emit SpcChannelVolume, { volume = $A0 }
  emit SpcInstrument, { slot = $25 }
  emit SpcLoopStart, { count = $01 }
  emit SpcNotes, { events = [$57, $CD, $CF, $57, $CF, $57, $CF, $57, $CF, $57, $CF, $57] }
  emit SpcNotes, { events = [$CD, $CF, $57, $CF, $57, $CF, $57, $CF, $57, $CF] }
  emit SpcLoopEnd
  emit SpcNotes, { events = [$57, $CF, $57, $CF, $57, $CD, $CF, $57, $CF, $57, $CF, $57] }
  emit SpcNotes, { events = [$CF, $57, $CF, $57, $CF, $57, $CF, $57, $CD, $CF, $57, $CF] }
  emit SpcNotes, { events = [$57, $CD, $CF, $57, $CF, $57, $CD, $CF, $57, $CF, $57, $CF] }
  emit SpcNotes, { events = [$57, $CF, $57, $CF, $57, $CF, $57, $CF, $57, $CF, $57, $CF] }
  emit SpcNotes, { events = [$57, $CD, $CF, $57, $CF, $57, $CF, $57, $CF, $57, $CF, $57] }
  emit SpcNotes, { events = [$CF, $57, $CF, $57, $CF, $57, $CF, $57, $CF, $57, $CF, $57] }
  emit SpcNotes, { events = [$CF, $57, $CF, $57, $CF, $57, $CF, $57, $CF, $57, $CF, $57] }
  emit SpcNotes, { events = [$CF, $57, $CF, $57, $CF, $57, $CF, $57, $CD, $CF, $57, $CF] }
  emit SpcNotes, { events = [$57, $CD, $CF, $57, $CF, $57, $CF, $57, $CF, $57, $CF, $57] }
  emit SpcNotes, { events = [$CF, $57, $CF, $57, $CF, $C4] }
  emit SpcJump, { target = (Song_SteelAndTraps_Channel4 & $FFFF) }

Song_SteelAndTraps_Channel5:
  emit SpcPan, { pan = $80 }
  emit SpcChannelVolume, { volume = $6E }
  emit SpcLoopStart, { count = $01 }
  emit SpcLoopStart, { count = $04 }
  emit SpcOctave, { octave = $06 }
  emit SpcInstrument, { slot = $22 }
  emit SpcNotes, { events = [$73, $73, $73, $73] }
  emit SpcInstrument, { slot = $23 }
  emit SpcNotes, { events = [$73] }
  emit SpcInstrument, { slot = $22 }
  emit SpcNotes, { events = [$73, $73, $73, $75, $75] }
  emit SpcInstrument, { slot = $23 }
  emit SpcNotes, { events = [$73] }
  emit SpcInstrument, { slot = $22 }
  emit SpcNotes, { events = [$74, $74, $74] }
  emit SpcInstrument, { slot = $23 }
  emit SpcNotes, { events = [$73] }
  emit SpcInstrument, { slot = $22 }
  emit SpcNotes, { events = [$73, $73, $73] }
  emit SpcInstrument, { slot = $23 }
  emit SpcNotes, { events = [$73] }
  emit SpcInstrument, { slot = $22 }
  emit SpcNotes, { events = [$73] }
  emit SpcInstrument, { slot = $23 }
  emit SpcNotes, { events = [$73] }
  emit SpcInstrument, { slot = $22 }
  emit SpcNotes, { events = [$73, $73, $73] }
  emit SpcInstrument, { slot = $23 }
  emit SpcNotes, { events = [$73] }
  emit SpcInstrument, { slot = $22 }
  emit SpcNotes, { events = [$73, $75, $75, $75, $75, $75, $75, $75, $75, $73, $73] }
  emit SpcInstrument, { slot = $23 }
  emit SpcNotes, { events = [$71] }
  emit SpcInstrument, { slot = $22 }
  emit SpcNotes, { events = [$73] }
  emit SpcInstrument, { slot = $23 }
  emit SpcNotes, { events = [$73] }
  emit SpcInstrument, { slot = $22 }
  emit SpcNotes, { events = [$74, $74, $74] }
  emit SpcLoopEnd
  emit SpcNotes, { events = [$73, $73, $73, $73] }
  emit SpcInstrument, { slot = $23 }
  emit SpcNotes, { events = [$73] }
  emit SpcInstrument, { slot = $22 }
  emit SpcNotes, { events = [$73, $73, $73, $75, $75] }
  emit SpcInstrument, { slot = $23 }
  emit SpcNotes, { events = [$73] }
  emit SpcInstrument, { slot = $22 }
  emit SpcNotes, { events = [$74, $74, $74] }
  emit SpcInstrument, { slot = $23 }
  emit SpcNotes, { events = [$73] }
  emit SpcInstrument, { slot = $22 }
  emit SpcNotes, { events = [$73, $73, $73] }
  emit SpcInstrument, { slot = $23 }
  emit SpcNotes, { events = [$73] }
  emit SpcInstrument, { slot = $22 }
  emit SpcNotes, { events = [$73] }
  emit SpcInstrument, { slot = $23 }
  emit SpcNotes, { events = [$73] }
  emit SpcInstrument, { slot = $22 }
  emit SpcNotes, { events = [$73, $73, $73] }
  emit SpcInstrument, { slot = $23 }
  emit SpcNotes, { events = [$73] }
  emit SpcInstrument, { slot = $22 }
  emit SpcNotes, { events = [$73, $75, $75, $75, $75, $75, $75, $75, $75, $73, $73] }
  emit SpcInstrument, { slot = $23 }
  emit SpcNotes, { events = [$71] }
  emit SpcInstrument, { slot = $22 }
  emit SpcNotes, { events = [$73] }
  emit SpcInstrument, { slot = $23 }
  emit SpcNotes, { events = [$73] }
  emit SpcInstrument, { slot = $22 }
  emit SpcNotes, { events = [$74, $74, $74, $73, $73, $73, $75, $75, $75, $75, $73, $73] }
  emit SpcNotes, { events = [$76, $76, $76] }
  emit SpcInstrument, { slot = $23 }
  emit SpcNotes, { events = [$73] }
  emit SpcInstrument, { slot = $22 }
  emit SpcNotes, { events = [$73, $73] }
  emit SpcInstrument, { slot = $23 }
  emit SpcNotes, { events = [$73] }
  emit SpcLoopEnd
  emit SpcPan, { pan = $80 }
  emit SpcChannelVolume, { volume = $FF }
  emit SpcInstrument, { slot = $26 }
  emit SpcADSRAttack, { value = $0C }
  emit SpcADSRSustainRate, { value = $0B }
  emit SpcPitchModulationOn
  emit SpcOctave, { octave = $06 }
  emit SpcNotes, { events = [$10, $B5, $B5, $C4, $10, $B5, $B5] }
  emit SpcPan, { pan = $80 }
  emit SpcChannelVolume, { volume = $6E }
  emit SpcPitchModulationOff
  emit SpcOctave, { octave = $06 }
  emit SpcNotes, { events = [$C5, $CD] }
  emit SpcInstrument, { slot = $22 }
  emit SpcNotes, { events = [$73, $73] }
  emit SpcInstrument, { slot = $23 }
  emit SpcNotes, { events = [$73] }
  emit SpcInstrument, { slot = $22 }
  emit SpcNotes, { events = [$73, $73, $73, $73] }
  emit SpcInstrument, { slot = $23 }
  emit SpcNotes, { events = [$73] }
  emit SpcInstrument, { slot = $22 }
  emit SpcNotes, { events = [$73, $73, $73, $75, $75, $75, $75, $75, $75, $75, $75] }
  emit SpcInstrument, { slot = $23 }
  emit SpcNotes, { events = [$73] }
  emit SpcInstrument, { slot = $22 }
  emit SpcNotes, { events = [$73, $73, $73, $75, $75, $73, $73, $73] }
  emit SpcInstrument, { slot = $23 }
  emit SpcNotes, { events = [$73] }
  emit SpcInstrument, { slot = $22 }
  emit SpcNotes, { events = [$73, $73, $73, $73, $73, $73, $73] }
  emit SpcInstrument, { slot = $23 }
  emit SpcNotes, { events = [$73] }
  emit SpcInstrument, { slot = $22 }
  emit SpcNotes, { events = [$73, $73, $73, $73, $73, $73, $73] }
  emit SpcInstrument, { slot = $23 }
  emit SpcNotes, { events = [$73] }
  emit SpcInstrument, { slot = $22 }
  emit SpcNotes, { events = [$73, $73, $73, $75, $75, $75, $75, $75, $75, $75, $75] }
  emit SpcInstrument, { slot = $23 }
  emit SpcNotes, { events = [$73] }
  emit SpcInstrument, { slot = $22 }
  emit SpcNotes, { events = [$73, $73, $73, $74, $74, $74, $74, $74, $74] }
  emit SpcInstrument, { slot = $23 }
  emit SpcNotes, { events = [$72] }
  emit SpcInstrument, { slot = $22 }
  emit SpcNotes, { events = [$74, $74, $74, $74, $73, $73, $73, $75, $75] }
  emit SpcInstrument, { slot = $23 }
  emit SpcNotes, { events = [$73] }
  emit SpcInstrument, { slot = $22 }
  emit SpcNotes, { events = [$73, $76, $76, $76, $73, $73, $73, $73, $73] }
  emit SpcInstrument, { slot = $23 }
  emit SpcNotes, { events = [$73] }
  emit SpcInstrument, { slot = $22 }
  emit SpcNotes, { events = [$73, $73, $73, $73, $73, $73, $73] }
  emit SpcInstrument, { slot = $23 }
  emit SpcNotes, { events = [$73] }
  emit SpcInstrument, { slot = $22 }
  emit SpcNotes, { events = [$73, $73, $73, $74, $74, $74, $73, $73] }
  emit SpcInstrument, { slot = $23 }
  emit SpcNotes, { events = [$73] }
  emit SpcInstrument, { slot = $22 }
  emit SpcNotes, { events = [$73, $73, $73, $75, $75, $75, $75, $75, $75, $75, $75] }
  emit SpcInstrument, { slot = $23 }
  emit SpcNotes, { events = [$73] }
  emit SpcInstrument, { slot = $22 }
  emit SpcNotes, { events = [$75, $75] }
  emit SpcInstrument, { slot = $23 }
  emit SpcNotes, { events = [$71] }
  emit SpcJump, { target = (Song_SteelAndTraps_Channel5 & $FFFF) }

Song_SteelAndTraps_Channel6:
  emit SpcPan, { pan = $80 }
  emit SpcChannelVolume, { volume = $6E }
  emit SpcNoteGateParameter, { value = $FE }
  emit SpcLoopStart, { count = $01 }
  emit SpcLoopStart, { count = $04 }
  emit SpcOctave, { octave = $06 }
  emit SpcInstrument, { slot = $22 }
  emit SpcNotes, { events = [$73, $73, $73, $73] }
  emit SpcInstrument, { slot = $23 }
  emit SpcNotes, { events = [$73] }
  emit SpcInstrument, { slot = $22 }
  emit SpcNotes, { events = [$73, $73, $73, $75, $75] }
  emit SpcInstrument, { slot = $23 }
  emit SpcNotes, { events = [$73] }
  emit SpcInstrument, { slot = $22 }
  emit SpcNotes, { events = [$74, $74, $74] }
  emit SpcInstrument, { slot = $23 }
  emit SpcNotes, { events = [$73] }
  emit SpcInstrument, { slot = $22 }
  emit SpcNotes, { events = [$73, $73, $73] }
  emit SpcInstrument, { slot = $23 }
  emit SpcNotes, { events = [$73] }
  emit SpcInstrument, { slot = $22 }
  emit SpcNotes, { events = [$73] }
  emit SpcInstrument, { slot = $23 }
  emit SpcNotes, { events = [$73] }
  emit SpcInstrument, { slot = $22 }
  emit SpcNotes, { events = [$73, $73, $73] }
  emit SpcInstrument, { slot = $23 }
  emit SpcNotes, { events = [$73] }
  emit SpcInstrument, { slot = $22 }
  emit SpcNotes, { events = [$73, $75, $75, $75, $75, $75, $75, $75, $75, $73, $73] }
  emit SpcInstrument, { slot = $23 }
  emit SpcNotes, { events = [$71] }
  emit SpcInstrument, { slot = $22 }
  emit SpcNotes, { events = [$73] }
  emit SpcInstrument, { slot = $23 }
  emit SpcNotes, { events = [$73] }
  emit SpcInstrument, { slot = $22 }
  emit SpcNotes, { events = [$74, $74, $74] }
  emit SpcLoopEnd
  emit SpcNotes, { events = [$73, $73, $73, $73] }
  emit SpcInstrument, { slot = $23 }
  emit SpcNotes, { events = [$73] }
  emit SpcInstrument, { slot = $22 }
  emit SpcNotes, { events = [$73, $73, $73, $75, $75] }
  emit SpcInstrument, { slot = $23 }
  emit SpcNotes, { events = [$73] }
  emit SpcInstrument, { slot = $22 }
  emit SpcNotes, { events = [$74, $74, $74] }
  emit SpcInstrument, { slot = $23 }
  emit SpcNotes, { events = [$73] }
  emit SpcInstrument, { slot = $22 }
  emit SpcNotes, { events = [$73, $73, $73] }
  emit SpcInstrument, { slot = $23 }
  emit SpcNotes, { events = [$73] }
  emit SpcInstrument, { slot = $22 }
  emit SpcNotes, { events = [$73] }
  emit SpcInstrument, { slot = $23 }
  emit SpcNotes, { events = [$73] }
  emit SpcInstrument, { slot = $22 }
  emit SpcNotes, { events = [$73, $73, $73] }
  emit SpcInstrument, { slot = $23 }
  emit SpcNotes, { events = [$73] }
  emit SpcInstrument, { slot = $22 }
  emit SpcNotes, { events = [$73, $75, $75, $75, $75, $75, $75, $75, $75, $73, $73] }
  emit SpcInstrument, { slot = $23 }
  emit SpcNotes, { events = [$71] }
  emit SpcInstrument, { slot = $22 }
  emit SpcNotes, { events = [$73] }
  emit SpcInstrument, { slot = $23 }
  emit SpcNotes, { events = [$73] }
  emit SpcInstrument, { slot = $22 }
  emit SpcNotes, { events = [$74, $74, $74, $73, $73, $73, $75, $75, $75, $75, $73, $73] }
  emit SpcNotes, { events = [$76, $76, $76] }
  emit SpcInstrument, { slot = $23 }
  emit SpcNotes, { events = [$73] }
  emit SpcInstrument, { slot = $22 }
  emit SpcNotes, { events = [$73, $73] }
  emit SpcInstrument, { slot = $23 }
  emit SpcNotes, { events = [$73] }
  emit SpcLoopEnd
  emit SpcPan, { pan = $80 }
  emit SpcChannelVolume, { volume = $FF }
  emit SpcInstrument, { slot = $26 }
  emit SpcADSRAttack, { value = $0C }
  emit SpcADSRSustainRate, { value = $0B }
  emit SpcPitchModulationOn
  emit SpcOctave, { octave = $06 }
  emit SpcNotes, { events = [$10, $B5, $B5, $C4, $10, $B5, $B5] }
  emit SpcPan, { pan = $80 }
  emit SpcChannelVolume, { volume = $6E }
  emit SpcPitchModulationOff
  emit SpcOctave, { octave = $06 }
  emit SpcNotes, { events = [$C5, $CD] }
  emit SpcInstrument, { slot = $22 }
  emit SpcNotes, { events = [$73, $73] }
  emit SpcInstrument, { slot = $23 }
  emit SpcNotes, { events = [$73] }
  emit SpcInstrument, { slot = $22 }
  emit SpcNotes, { events = [$73, $73, $73, $73] }
  emit SpcInstrument, { slot = $23 }
  emit SpcNotes, { events = [$73] }
  emit SpcInstrument, { slot = $22 }
  emit SpcNotes, { events = [$73, $73, $73, $75, $75, $75, $75, $75, $75, $75, $75] }
  emit SpcInstrument, { slot = $23 }
  emit SpcNotes, { events = [$73] }
  emit SpcInstrument, { slot = $22 }
  emit SpcNotes, { events = [$73, $73, $73, $75, $75, $73, $73, $73] }
  emit SpcInstrument, { slot = $23 }
  emit SpcNotes, { events = [$73] }
  emit SpcInstrument, { slot = $22 }
  emit SpcNotes, { events = [$73, $73, $73, $73, $73, $73, $73] }
  emit SpcInstrument, { slot = $23 }
  emit SpcNotes, { events = [$73] }
  emit SpcInstrument, { slot = $22 }
  emit SpcNotes, { events = [$73, $73, $73, $73, $73, $73, $73] }
  emit SpcInstrument, { slot = $23 }
  emit SpcNotes, { events = [$73] }
  emit SpcInstrument, { slot = $22 }
  emit SpcNotes, { events = [$73, $73, $73, $75, $75, $75, $75, $75, $75, $75, $75] }
  emit SpcInstrument, { slot = $23 }
  emit SpcNotes, { events = [$73] }
  emit SpcInstrument, { slot = $22 }
  emit SpcNotes, { events = [$73, $73, $73, $74, $74, $74, $74, $74, $74] }
  emit SpcInstrument, { slot = $23 }
  emit SpcNotes, { events = [$72] }
  emit SpcInstrument, { slot = $22 }
  emit SpcNotes, { events = [$74, $74, $74, $74, $73, $73, $73, $75, $75] }
  emit SpcInstrument, { slot = $23 }
  emit SpcNotes, { events = [$73] }
  emit SpcInstrument, { slot = $22 }
  emit SpcNotes, { events = [$73, $76, $76, $76, $73, $73, $73, $73, $73] }
  emit SpcInstrument, { slot = $23 }
  emit SpcNotes, { events = [$73] }
  emit SpcInstrument, { slot = $22 }
  emit SpcNotes, { events = [$73, $73, $73, $73, $73, $73, $73] }
  emit SpcInstrument, { slot = $23 }
  emit SpcNotes, { events = [$73] }
  emit SpcInstrument, { slot = $22 }
  emit SpcNotes, { events = [$73, $73, $73, $74, $74, $74, $73, $73] }
  emit SpcInstrument, { slot = $23 }
  emit SpcNotes, { events = [$73] }
  emit SpcInstrument, { slot = $22 }
  emit SpcNotes, { events = [$73, $73, $73, $75, $75, $75, $75, $75, $75, $75, $75] }
  emit SpcInstrument, { slot = $23 }
  emit SpcNotes, { events = [$73] }
  emit SpcInstrument, { slot = $22 }
  emit SpcNotes, { events = [$75, $75] }
  emit SpcInstrument, { slot = $23 }
  emit SpcNotes, { events = [$71] }
  emit SpcJump, { target = (Song_SteelAndTraps_Channel6 & $FFFF) }

Song_SteelAndTraps_Channel7:
  emit SpcPan, { pan = $80 }
  emit SpcChannelVolume, { volume = $D2 }
  emit SpcInstrument, { slot = $24 }
  emit SpcPitchModulationOn
  emit SpcLoopStart, { count = $01 }
  emit SpcOctave, { octave = $05 }
  emit SpcNotes, { events = [$55, $55, $CA, $28, $37, $46, $55, $55, $CA, $28, $37, $46] }
  emit SpcNotes, { events = [$55, $55, $CD, $55, $CD, $37, $55, $55, $CD, $55, $CD, $37] }
  emit SpcNotes, { events = [$55, $A0] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0A, $37, $55] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$A0, $CD] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0A] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$55, $C8, $28, $37, $46, $55, $55, $CA, $28, $37, $46, $55] }
  emit SpcNotes, { events = [$55, $CD, $55, $CD, $37, $55, $55, $CD, $55, $CD, $37, $55] }
  emit SpcNotes, { events = [$A0] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0A, $37, $55] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$A0] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0A, $37, $19, $C8] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$A0, $AF] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0A, $19, $19, $CA] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$A0, $AF] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0A, $19, $19, $CD, $19, $CD] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$AF] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$19, $19, $CD, $19, $CD] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$AF] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$19, $64, $82, $AF] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$19] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$64, $82] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$AF] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$19, $19, $CA] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$A0, $AF] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0A, $19, $19, $CA] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$A0, $AF] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0A, $19, $19, $CD, $19, $CD] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$AF] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$19, $19, $CD, $19, $CD] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$AF] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$19, $64, $82, $AF] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$19] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$82, $A0, $64, $55, $C8, $28, $37, $46, $55] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$55, $CA] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$28, $37, $46, $55, $55, $CD, $55, $CD, $37, $55, $55, $CD] }
  emit SpcNotes, { events = [$55, $CD, $37, $55, $82, $73] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0A] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$55, $0A] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$A0] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$37, $55, $C8, $28, $37, $46, $55] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$55, $CA] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$28, $37, $46, $55, $55, $CD, $55, $CD, $37, $55, $55, $CD] }
  emit SpcNotes, { events = [$55, $CD, $37, $55, $82, $73] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0A] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$55, $0A] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$A0] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$37] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$82] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0A] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$A0, $55, $37, $82, $A0] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$19] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$AF] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$46, $28] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$64] }
  emit SpcLoopEnd
  emit SpcNotes, { events = [$55, $55, $CD, $55, $CD, $55, $CD, $55] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$82, $55, $37, $64] }
  emit SpcLoopStart, { count = $02 }
  emit SpcNotes, { events = [$55] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$55, $CD, $55, $CD, $55, $CD, $55] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0A] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$A0] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$19, $37, $55] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$55, $CD, $55, $CD, $55, $CD, $55] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$82, $55, $37, $64] }
  emit SpcLoopEnd
  emit SpcNotes, { events = [$55] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$55, $CD, $55, $CD, $55, $CD, $55] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0A] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$A0] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$19, $37] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$55, $CD, $A0] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0A, $37, $0A, $55, $CD, $82, $55, $37, $82, $55, $CD, $37] }
  emit SpcNotes, { events = [$28, $37, $55, $0A, $CD] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$A0] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0A, $37, $55, $28, $37, $0A, $CD] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$A0] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0A] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$82, $A0, $37, $55, $82, $CD, $A0] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$37, $CD, $28, $0A, $CD, $55, $37, $28, $37, $73, $37, $28] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$A0] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0A, $CD, $55, $28, $73] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0A] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$A0, $82, $73, $37, $55, $0A] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$A0] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$37] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$82, $A0] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$37, $0A, $55, $0A] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$A0] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$37, $82, $CD, $37, $73, $CD, $55, $37, $28, $37, $55, $0A] }
  emit SpcNotes, { events = [$28, $37, $55] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$A0, $CD, $82, $A0, $A2] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0C, $37] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$57, $84, $A2] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$39, $84, $75, $39] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$A2] }
  emit SpcJump, { target = (Song_SteelAndTraps_Channel7 & $FFFF) }

Song_SteelAndTraps_Channel8:
  emit SpcPan, { pan = $80 }
  emit SpcChannelVolume, { volume = $BE }
  emit SpcInstrument, { slot = $25 }
  emit SpcPitchModulationOn
  emit SpcLoopStart, { count = $01 }
  emit SpcOctave, { octave = $05 }
  emit SpcNotes, { events = [$55, $55, $CA, $28, $37, $46, $55, $55, $CA, $28, $37, $46] }
  emit SpcNotes, { events = [$55, $55, $CD, $55, $CD, $37, $55, $55, $CD, $55, $CD, $37] }
  emit SpcNotes, { events = [$55, $A0] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0A, $37, $55] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$A0, $CD] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0A] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$55, $C8, $28, $37, $46, $55, $55, $CA, $28, $37, $46, $55] }
  emit SpcNotes, { events = [$55, $CD, $55, $CD, $37, $55, $55, $CD, $55, $CD, $37, $55] }
  emit SpcNotes, { events = [$A0] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0A, $37, $55] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$A0] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0A, $37, $19, $C8] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$A0, $AF] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0A, $19] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$19, $CA, $A0, $AF] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0A, $19, $19, $CD, $19, $CD] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$AF] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$19, $19, $CD, $19, $CD] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$AF] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$19, $64, $82, $AF] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$19] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$64, $82] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$AF] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$19, $19, $CA] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$A0, $AF] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0A, $19] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$19, $CA, $A0, $AF] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0A, $19, $19, $CD, $19, $CD] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$AF] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$19, $19, $CD, $19, $CD] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$AF] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$19, $64, $82, $AF] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$19] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$82, $A0, $64] }
  emit SpcLoopStart, { count = $01 }
  emit SpcNotes, { events = [$55, $C8, $28, $37, $46, $55] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$55, $CA] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$28, $37, $46, $55, $55, $CD, $55, $CD, $37, $55, $55, $CD] }
  emit SpcNotes, { events = [$55, $CD, $37, $55, $82, $73] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0A] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$55, $0A] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$A0] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$37] }
  emit SpcLoopEnd
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$82] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0A] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$A0, $55, $37, $82, $A0] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$19] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$AF] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$46, $28] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$64] }
  emit SpcLoopEnd
  emit SpcNotes, { events = [$55, $55, $CD, $55, $CD, $55, $CD, $55] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$82, $55, $37, $64, $55] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$55, $CD, $55, $CD, $55, $CD, $55] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0A] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$A0] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$19, $37] }
  emit SpcLoopStart, { count = $02 }
  emit SpcNotes, { events = [$55] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$55, $CD, $55, $CD, $55, $CD, $55] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$82, $55, $37, $64, $55] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$55, $CD, $55, $CD, $55, $CD, $55] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0A] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$A0] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$19, $37] }
  emit SpcLoopEnd
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$55, $CD, $A0] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0A, $37, $0A, $55, $CD, $82, $55, $37, $82, $55, $CD, $37] }
  emit SpcNotes, { events = [$28, $37, $55, $0A, $CD] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$A0] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0A, $37, $55, $28, $37, $0A, $CD] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$A0] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0A] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$82, $A0, $37, $55, $82, $CD, $A0] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$37, $CD, $28, $0A, $CD, $55, $37, $28, $37, $73, $37, $28] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$A0] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0A, $CD, $55, $28, $73] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0A] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$A0, $82, $73, $37, $55, $0A] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$A0] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$37] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$82, $A0] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$37, $0A, $55, $0A] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$A0] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$37, $82, $CD, $37, $73, $CD, $55, $37, $28, $37, $55, $0A] }
  emit SpcNotes, { events = [$28, $37, $55] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$A0, $CD, $82, $A0, $A2] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0C, $37] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$57, $84, $A2] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$39, $84, $75, $39] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$A2] }
  emit SpcJump, { target = (Song_SteelAndTraps_Channel8 & $FFFF) }

Song_SteelAndTraps_End:
