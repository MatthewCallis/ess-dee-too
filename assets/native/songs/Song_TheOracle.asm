; SONG-0C - The Oracle.
  emit SpcSongHeader, {
    payload_bytes = Song_TheOracle_End - Song_TheOracle - 2,
    pointer_origin = (Song_TheOracle_Channel1 & $FFFF),
    channel_starts = [
      (Song_TheOracle_Channel1 & $FFFF), (Song_TheOracle_Channel2 & $FFFF),
      (Song_TheOracle_Channel3 & $FFFF), (Song_TheOracle_Channel4 & $FFFF),
      (Song_TheOracle_Channel5 & $FFFF), (Song_TheOracle_Channel6 & $FFFF),
      (Song_TheOracle_Channel7 & $FFFF), (Song_TheOracle_Channel8 & $FFFF)
    ],
    channel_end = (Song_TheOracle_End & $FFFF)
  }

Song_TheOracle_Channel1:
  emit SpcTempo, { tempo = $78 }
  emit SpcGlobalVolume, { volume = $94 }
  emit SpcFF88Parameter, { value = $20 }
  emit SpcPitchModulationOn
  emit SpcNotes, { events = [$C3, $C3, $C3] }
  emit SpcInstrument, { slot = $20 }
  emit SpcPan, { pan = $80 }
  emit SpcOctave, { octave = $05 }
  emit SpcChannelVolume, { volume = $1E }
  emit SpcNotes, { events = [$57, $57, $55, $55, $55] }
  emit SpcChannelVolume, { volume = $0F }
  emit SpcNotes, { events = [$55] }
  emit SpcChannelVolume, { volume = $1E }
  emit SpcNotes, { events = [$55, $55, $55] }
  emit SpcChannelVolume, { volume = $41 }
  emit SpcNotes, { events = [$57, $57, $55, $55, $55] }
  emit SpcChannelVolume, { volume = $21 }
  emit SpcNotes, { events = [$55] }
  emit SpcChannelVolume, { volume = $41 }
  emit SpcNotes, { events = [$55, $55, $55] }
  emit SpcChannelVolume, { volume = $64 }
  emit SpcNotes, { events = [$57, $57, $55, $55, $55] }
  emit SpcChannelVolume, { volume = $32 }
  emit SpcNotes, { events = [$55] }
  emit SpcChannelVolume, { volume = $64 }
  emit SpcNotes, { events = [$55, $55, $55] }
  emit SpcInstrument, { slot = $20 }
  emit SpcPan, { pan = $80 }
  emit SpcOctave, { octave = $06 }
  emit SpcChannelVolume, { volume = $FF }
  emit SpcNotes, { events = [$43, $43, $44] }

Song_TheOracle_Phrase01:
  emit SpcLoopStart, { count = $07 }
  emit SpcInstrument, { slot = $20 }
  emit SpcOctave, { octave = $05 }
  emit SpcChannelVolume, { volume = $FF }
  emit SpcNotes, { events = [$55] }
  emit SpcChannelVolume, { volume = $96 }
  emit SpcNotes, { events = [$55, $55, $55] }
  emit SpcOctaveDecrement
  emit SpcChannelVolume, { volume = $FF }
  emit SpcInstrument, { slot = $21 }
  emit SpcNotes, { events = [$73] }
  emit SpcOctave, { octave = $05 }
  emit SpcChannelVolume, { volume = $96 }
  emit SpcInstrument, { slot = $20 }
  emit SpcNotes, { events = [$55, $55, $55] }
  emit SpcChannelVolume, { volume = $FF }
  emit SpcNotes, { events = [$55] }
  emit SpcChannelVolume, { volume = $96 }
  emit SpcNotes, { events = [$55, $55, $55] }
  emit SpcOctaveDecrement
  emit SpcChannelVolume, { volume = $FF }
  emit SpcInstrument, { slot = $21 }
  emit SpcNotes, { events = [$73] }
  emit SpcOctave, { octave = $05 }
  emit SpcChannelVolume, { volume = $96 }
  emit SpcInstrument, { slot = $20 }
  emit SpcNotes, { events = [$55, $55, $55] }
  emit SpcLoopEnd
  emit SpcChannelVolume, { volume = $FF }
  emit SpcInstrument, { slot = $20 }
  emit SpcOctave, { octave = $05 }
  emit SpcLoopStart, { count = $06 }
  emit SpcNotes, { events = [$8C, $B9, $8C, $B9] }
  emit SpcLoopEnd
  emit SpcNotes, { events = [$91, $91, $91, $91, $91, $91, $91, $91, $89] }
  emit SpcLoopStart, { count = $07 }
  emit SpcInstrument, { slot = $20 }
  emit SpcOctave, { octave = $05 }
  emit SpcChannelVolume, { volume = $FF }
  emit SpcNotes, { events = [$55] }
  emit SpcChannelVolume, { volume = $96 }
  emit SpcNotes, { events = [$55, $55, $55] }
  emit SpcOctaveDecrement
  emit SpcChannelVolume, { volume = $FF }
  emit SpcInstrument, { slot = $21 }
  emit SpcNotes, { events = [$73] }
  emit SpcOctave, { octave = $05 }
  emit SpcChannelVolume, { volume = $96 }
  emit SpcInstrument, { slot = $20 }
  emit SpcNotes, { events = [$55, $55, $55] }
  emit SpcChannelVolume, { volume = $FF }
  emit SpcNotes, { events = [$55] }
  emit SpcChannelVolume, { volume = $96 }
  emit SpcNotes, { events = [$55, $55, $55] }
  emit SpcOctaveDecrement
  emit SpcChannelVolume, { volume = $FF }
  emit SpcInstrument, { slot = $21 }
  emit SpcNotes, { events = [$73] }
  emit SpcOctave, { octave = $05 }
  emit SpcChannelVolume, { volume = $96 }
  emit SpcInstrument, { slot = $20 }
  emit SpcNotes, { events = [$55, $55, $55] }
  emit SpcLoopEnd
  emit SpcChannelVolume, { volume = $AA }
  emit SpcInstrument, { slot = $25 }
  emit SpcNotes, { events = [$4D] }
  emit SpcChannelVolume, { volume = $9B }
  emit SpcInstrument, { slot = $23 }
  emit SpcOctave, { octave = $04 }
  emit SpcLoopStart, { count = $06 }
  emit SpcNotes, { events = [$73, $73, $73, $73, $C4] }
  emit SpcLoopEnd
  emit SpcNotes, { events = [$73, $73, $73, $73, $C8, $73, $73, $73, $CD, $75, $75, $75] }
  emit SpcNotes, { events = [$75, $75, $75, $75, $75] }
  emit SpcLoopStart, { count = $01 }
  emit SpcOctave, { octave = $04 }
  emit SpcInstrument, { slot = $21 }
  emit SpcChannelVolume, { volume = $A5 }
  emit SpcNotes, { events = [$73, $BB] }
  emit SpcOctaveIncrement
  emit SpcOctaveIncrement
  emit SpcInstrument, { slot = $20 }
  emit SpcNotes, { events = [$55, $BB] }
  emit SpcOctaveDecrement
  emit SpcOctaveDecrement
  emit SpcInstrument, { slot = $21 }
  emit SpcNotes, { events = [$73, $BC] }
  emit SpcOctaveIncrement
  emit SpcOctaveIncrement
  emit SpcInstrument, { slot = $20 }
  emit SpcNotes, { events = [$55, $BC] }
  emit SpcOctaveDecrement
  emit SpcOctaveDecrement
  emit SpcInstrument, { slot = $21 }
  emit SpcNotes, { events = [$73, $CD, $73, $BB] }
  emit SpcOctaveIncrement
  emit SpcOctaveIncrement
  emit SpcInstrument, { slot = $20 }
  emit SpcNotes, { events = [$55, $BB] }
  emit SpcOctaveDecrement
  emit SpcOctaveDecrement
  emit SpcInstrument, { slot = $21 }
  emit SpcNotes, { events = [$73, $BB] }
  emit SpcOctaveIncrement
  emit SpcOctaveIncrement
  emit SpcInstrument, { slot = $20 }
  emit SpcNotes, { events = [$55, $BC] }
  emit SpcOctaveDecrement
  emit SpcOctaveDecrement
  emit SpcInstrument, { slot = $21 }
  emit SpcNotes, { events = [$73, $73, $BB] }
  emit SpcOctaveIncrement
  emit SpcOctaveIncrement
  emit SpcInstrument, { slot = $20 }
  emit SpcNotes, { events = [$55, $BB] }
  emit SpcOctaveDecrement
  emit SpcOctaveDecrement
  emit SpcInstrument, { slot = $21 }
  emit SpcNotes, { events = [$73, $BC] }
  emit SpcOctaveIncrement
  emit SpcOctaveIncrement
  emit SpcInstrument, { slot = $20 }
  emit SpcNotes, { events = [$55, $BC] }
  emit SpcOctaveDecrement
  emit SpcOctaveDecrement
  emit SpcInstrument, { slot = $21 }
  emit SpcNotes, { events = [$73, $CD, $73, $BB] }
  emit SpcOctaveIncrement
  emit SpcOctaveIncrement
  emit SpcInstrument, { slot = $20 }
  emit SpcNotes, { events = [$55, $BB] }
  emit SpcOctaveDecrement
  emit SpcOctaveDecrement
  emit SpcInstrument, { slot = $21 }
  emit SpcNotes, { events = [$73, $BB] }
  emit SpcOctaveIncrement
  emit SpcOctaveIncrement
  emit SpcInstrument, { slot = $20 }
  emit SpcNotes, { events = [$55] }
  emit SpcOctaveDecrement
  emit SpcOctaveDecrement
  emit SpcInstrument, { slot = $21 }
  emit SpcNotes, { events = [$73, $BE, $73] }
  emit SpcLoopEnd
  emit SpcNotes, { events = [$C3, $C5, $C3] }
  emit SpcOctave, { octave = $05 }
  emit SpcChannelVolume, { volume = $50 }
  emit SpcInstrument, { slot = $20 }
  emit SpcNotes, { events = [$73] }
  emit SpcChannelVolume, { volume = $64 }
  emit SpcNotes, { events = [$73] }
  emit SpcChannelVolume, { volume = $78 }
  emit SpcNotes, { events = [$73] }
  emit SpcChannelVolume, { volume = $8C }
  emit SpcNotes, { events = [$73] }
  emit SpcChannelVolume, { volume = $A0 }
  emit SpcNotes, { events = [$73] }
  emit SpcChannelVolume, { volume = $B4 }
  emit SpcNotes, { events = [$73] }
  emit SpcChannelVolume, { volume = $C8 }
  emit SpcNotes, { events = [$73] }
  emit SpcChannelVolume, { volume = $DC }
  emit SpcNotes, { events = [$73] }
  emit SpcChannelVolume, { volume = $F0 }
  emit SpcNotes, { events = [$73, $C7, $CD] }
  emit SpcJump, { target = (Song_TheOracle_Phrase01 & $FFFF) }

Song_TheOracle_Channel2:
  emit SpcNotes, { events = [$C3, $C3, $C3] }
  emit SpcInstrument, { slot = $21 }
  emit SpcPan, { pan = $80 }
  emit SpcOctave, { octave = $05 }
  emit SpcChannelVolume, { volume = $41 }
  emit SpcNotes, { events = [$57, $57, $55, $55, $55] }
  emit SpcChannelVolume, { volume = $21 }
  emit SpcNotes, { events = [$55] }
  emit SpcChannelVolume, { volume = $41 }
  emit SpcNotes, { events = [$55, $55, $55] }
  emit SpcChannelVolume, { volume = $41 }
  emit SpcNotes, { events = [$57, $57, $55, $55, $55] }
  emit SpcChannelVolume, { volume = $21 }
  emit SpcNotes, { events = [$55] }
  emit SpcChannelVolume, { volume = $41 }
  emit SpcNotes, { events = [$55, $55, $55] }
  emit SpcChannelVolume, { volume = $64 }
  emit SpcNotes, { events = [$57, $57, $55, $55, $55] }
  emit SpcChannelVolume, { volume = $32 }
  emit SpcNotes, { events = [$55] }
  emit SpcChannelVolume, { volume = $64 }
  emit SpcNotes, { events = [$55, $55, $55] }
  emit SpcPan, { pan = $80 }
  emit SpcChannelVolume, { volume = $E6 }
  emit SpcInstrument, { slot = $21 }
  emit SpcOctave, { octave = $04 }
  emit SpcPitchModulationOn
  emit SpcNotes, { events = [$70, $70, $71] }

Song_TheOracle_Phrase02:
  emit SpcPan, { pan = $C0 }
  emit SpcChannelVolume, { volume = $73 }
  emit SpcInstrument, { slot = $25 }
  emit SpcPitchModulationOn
  emit SpcLoopStart, { count = $03 }
  emit SpcOctave, { octave = $05 }
  emit SpcNotes, { events = [$53, $53, $26, $26, $53, $53, $62, $62, $53, $53, $26, $26] }
  emit SpcNotes, { events = [$17, $17, $26, $26] }
  emit SpcLoopEnd
  emit SpcPan, { pan = $80 }
  emit SpcChannelVolume, { volume = $E6 }
  emit SpcInstrument, { slot = $21 }
  emit SpcOctave, { octave = $03 }
  emit SpcLoopStart, { count = $06 }
  emit SpcNotes, { events = [$C8, $50, $B9, $50] }
  emit SpcLoopEnd
  emit SpcNotes, { events = [$B9, $50, $B9, $C8] }
  emit SpcPan, { pan = $C0 }
  emit SpcChannelVolume, { volume = $73 }
  emit SpcInstrument, { slot = $25 }
  emit SpcVibratoOff
  emit SpcNoteGateParameter, { value = $00 }
  emit SpcLoopStart, { count = $03 }
  emit SpcOctave, { octave = $05 }
  emit SpcNotes, { events = [$53, $53, $26, $26, $53, $53, $62, $62, $53, $53, $26, $26] }
  emit SpcNotes, { events = [$17, $17, $26, $26] }
  emit SpcLoopEnd
  emit SpcChannelVolume, { volume = $C8 }
  emit SpcPan, { pan = $80 }
  emit SpcInstrument, { slot = $20 }
  emit SpcOctave, { octave = $02 }
  emit SpcNotes, { events = [$A7] }
  emit SpcLoopStart, { count = $03 }
  emit SpcNotes, { events = [$C3] }
  emit SpcLoopEnd
  emit SpcChannelVolume, { volume = $96 }
  emit SpcInstrument, { slot = $25 }
  emit SpcPan, { pan = $80 }
  emit SpcPitchSlide, { parameters = [$60, $64] }
  emit SpcLoopStart, { count = $03 }
  emit SpcOctave, { octave = $05 }
  emit SpcNotes, { events = [$46, $46, $37, $46, $55, $46, $46, $37, $46, $46, $55, $46] }
  emit SpcNotes, { events = [$55, $37, $46, $55] }
  emit SpcLoopEnd
  emit SpcLoopStart, { count = $01 }
  emit SpcPan, { pan = $80 }
  emit SpcChannelVolume, { volume = $9B }
  emit SpcOctave, { octave = $06 }
  emit SpcInstrument, { slot = $22 }
  emit SpcNotes, { events = [$73, $73, $73, $73] }
  emit SpcInstrument, { slot = $23 }
  emit SpcNotes, { events = [$73] }
  emit SpcInstrument, { slot = $22 }
  emit SpcNotes, { events = [$73, $73, $73, $CD, $73, $73, $73] }
  emit SpcInstrument, { slot = $23 }
  emit SpcNotes, { events = [$73] }
  emit SpcInstrument, { slot = $22 }
  emit SpcNotes, { events = [$73, $73, $73, $73, $73, $73, $73] }
  emit SpcInstrument, { slot = $23 }
  emit SpcNotes, { events = [$73] }
  emit SpcInstrument, { slot = $22 }
  emit SpcNotes, { events = [$73, $73, $73, $CD, $73, $73, $73] }
  emit SpcInstrument, { slot = $23 }
  emit SpcNotes, { events = [$73] }
  emit SpcInstrument, { slot = $22 }
  emit SpcNotes, { events = [$75, $75, $73, $73, $73, $73, $73, $73] }
  emit SpcInstrument, { slot = $23 }
  emit SpcNotes, { events = [$73] }
  emit SpcInstrument, { slot = $22 }
  emit SpcNotes, { events = [$73, $73, $73, $CD, $73, $73, $73] }
  emit SpcInstrument, { slot = $23 }
  emit SpcNotes, { events = [$73] }
  emit SpcInstrument, { slot = $22 }
  emit SpcNotes, { events = [$73, $73, $73, $73, $73, $73, $73] }
  emit SpcInstrument, { slot = $23 }
  emit SpcNotes, { events = [$73] }
  emit SpcInstrument, { slot = $22 }
  emit SpcNotes, { events = [$73, $73, $73] }
  emit SpcInstrument, { slot = $23 }
  emit SpcNotes, { events = [$73] }
  emit SpcInstrument, { slot = $22 }
  emit SpcNotes, { events = [$73, $73] }
  emit SpcInstrument, { slot = $23 }
  emit SpcNotes, { events = [$73] }
  emit SpcInstrument, { slot = $22 }
  emit SpcNotes, { events = [$73, $73] }
  emit SpcInstrument, { slot = $23 }
  emit SpcNotes, { events = [$73] }
  emit SpcInstrument, { slot = $22 }
  emit SpcNotes, { events = [$73] }
  emit SpcLoopEnd
  emit SpcNotes, { events = [$C3, $C5] }
  emit SpcPan, { pan = $E3 }
  emit SpcChannelVolume, { volume = $69 }
  emit SpcInstrument, { slot = $25 }
  emit SpcOctave, { octave = $05 }
  emit SpcNotes, { events = [$91, $CB, $91, $CB, $91, $91, $CB, $91, $CD, $91, $91, $CB] }
  emit SpcNotes, { events = [$91, $91, $CD, $91, $91, $91, $91, $CD, $91, $C7, $CD] }
  emit SpcJump, { target = (Song_TheOracle_Phrase02 & $FFFF) }

Song_TheOracle_Channel3:
  emit SpcChannelVolume, { volume = $D7 }
  emit SpcPan, { pan = $90 }
  emit SpcInstrument, { slot = $21 }
  emit SpcPitchModulationOn
  emit SpcADSRAttack, { value = $02 }
  emit SpcADSRSustainRate, { value = $09 }
  emit SpcOctave, { octave = $04 }
  emit SpcNotes, { events = [$C3, $C3, $C3, $C5] }
  emit SpcDelayedPitchParameter, { parameters = [$FF, $CD] }
  emit SpcNotes, { events = [$3E, $B4] }

Song_TheOracle_Phrase03:
  emit SpcPan, { pan = $80 }
  emit SpcChannelVolume, { volume = $73 }
  emit SpcInstrument, { slot = $25 }
  emit SpcPitchModulationOn
  emit SpcLoopStart, { count = $03 }
  emit SpcOctave, { octave = $04 }
  emit SpcNotes, { events = [$44, $44, $17, $17, $44, $44, $53, $53, $44, $44, $17, $17] }
  emit SpcNotes, { events = [$08, $08, $17, $17] }
  emit SpcLoopEnd
  emit SpcChannelVolume, { volume = $82 }
  emit SpcOctave, { octave = $06 }
  emit SpcInstrument, { slot = $22 }
  emit SpcNotes, { events = [$73, $73, $73, $73] }
  emit SpcOctaveDecrement
  emit SpcChannelVolume, { volume = $BE }
  emit SpcInstrument, { slot = $23 }
  emit SpcNotes, { events = [$73] }
  emit SpcChannelVolume, { volume = $82 }
  emit SpcInstrument, { slot = $22 }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$73, $73, $73, $CD, $73, $73, $73] }
  emit SpcOctaveDecrement
  emit SpcChannelVolume, { volume = $BE }
  emit SpcInstrument, { slot = $23 }
  emit SpcNotes, { events = [$73] }
  emit SpcChannelVolume, { volume = $82 }
  emit SpcInstrument, { slot = $22 }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$73, $73, $73, $73, $73, $73, $73] }
  emit SpcOctaveDecrement
  emit SpcChannelVolume, { volume = $BE }
  emit SpcInstrument, { slot = $23 }
  emit SpcNotes, { events = [$73] }
  emit SpcChannelVolume, { volume = $82 }
  emit SpcInstrument, { slot = $22 }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$73, $73, $73, $75, $75, $75, $75, $73, $73] }
  emit SpcOctaveDecrement
  emit SpcChannelVolume, { volume = $BE }
  emit SpcInstrument, { slot = $23 }
  emit SpcNotes, { events = [$73] }
  emit SpcChannelVolume, { volume = $82 }
  emit SpcInstrument, { slot = $22 }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$73, $73, $73] }
  emit SpcLoopStart, { count = $02 }
  emit SpcNotes, { events = [$73, $73, $73, $73] }
  emit SpcOctaveDecrement
  emit SpcChannelVolume, { volume = $BE }
  emit SpcInstrument, { slot = $23 }
  emit SpcNotes, { events = [$73] }
  emit SpcChannelVolume, { volume = $82 }
  emit SpcInstrument, { slot = $22 }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$73, $73, $73, $CD, $73, $73, $73] }
  emit SpcOctaveDecrement
  emit SpcChannelVolume, { volume = $BE }
  emit SpcInstrument, { slot = $23 }
  emit SpcNotes, { events = [$73] }
  emit SpcChannelVolume, { volume = $82 }
  emit SpcInstrument, { slot = $22 }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$73, $73, $73] }
  emit SpcLoopEnd
  emit SpcNotes, { events = [$73, $73, $73, $73] }
  emit SpcOctaveDecrement
  emit SpcChannelVolume, { volume = $BE }
  emit SpcInstrument, { slot = $23 }
  emit SpcNotes, { events = [$73] }
  emit SpcChannelVolume, { volume = $82 }
  emit SpcInstrument, { slot = $22 }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$73, $73, $73, $75, $75, $75, $75, $75, $75, $75, $75] }
  emit SpcOctaveDecrement
  emit SpcChannelVolume, { volume = $BE }
  emit SpcInstrument, { slot = $23 }
  emit SpcNotes, { events = [$73] }
  emit SpcChannelVolume, { volume = $82 }
  emit SpcInstrument, { slot = $22 }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$73, $73, $73, $73, $73, $73, $73] }
  emit SpcOctaveDecrement
  emit SpcChannelVolume, { volume = $BE }
  emit SpcInstrument, { slot = $23 }
  emit SpcNotes, { events = [$73] }
  emit SpcChannelVolume, { volume = $82 }
  emit SpcInstrument, { slot = $22 }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$73, $73, $73, $CD, $73, $73, $73] }
  emit SpcOctaveDecrement
  emit SpcChannelVolume, { volume = $BE }
  emit SpcInstrument, { slot = $23 }
  emit SpcNotes, { events = [$73] }
  emit SpcChannelVolume, { volume = $82 }
  emit SpcInstrument, { slot = $22 }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$73, $73, $73, $73, $73, $73, $73] }
  emit SpcOctaveDecrement
  emit SpcChannelVolume, { volume = $BE }
  emit SpcInstrument, { slot = $23 }
  emit SpcNotes, { events = [$73] }
  emit SpcChannelVolume, { volume = $82 }
  emit SpcInstrument, { slot = $22 }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$73, $73, $73] }
  emit SpcOctaveDecrement
  emit SpcChannelVolume, { volume = $BE }
  emit SpcInstrument, { slot = $23 }
  emit SpcNotes, { events = [$73, $C7, $CD] }
  emit SpcChannelVolume, { volume = $73 }
  emit SpcInstrument, { slot = $25 }
  emit SpcLoopStart, { count = $03 }
  emit SpcOctave, { octave = $04 }
  emit SpcNotes, { events = [$44, $44, $17, $17, $44, $44, $53, $53, $44, $44, $17, $17] }
  emit SpcNotes, { events = [$08, $08, $17, $17] }
  emit SpcLoopEnd
  emit SpcChannelVolume, { volume = $78 }
  emit SpcInstrument, { slot = $25 }
  emit SpcOctave, { octave = $05 }
  emit SpcNotes, { events = [$4D] }
  emit SpcChannelVolume, { volume = $FF }
  emit SpcInstrument, { slot = $28 }
  emit SpcOctave, { octave = $02 }
  emit SpcLoopStart, { count = $07 }
  emit SpcNotes, { events = [$6E, $B9, $B9, $B9] }
  emit SpcLoopEnd
  emit SpcInstrument, { slot = $20 }
  emit SpcPan, { pan = $80 }
  emit SpcPitchSlide, { parameters = [$60, $C0] }
  emit SpcChannelVolume, { volume = $B9 }
  emit SpcLoopStart, { count = $06 }
  emit SpcOctave, { octave = $04 }
  emit SpcNotes, { events = [$91, $91, $91, $CD, $91, $CD, $91, $91, $CD, $91, $91, $CD] }
  emit SpcNotes, { events = [$91, $91, $91, $CD] }
  emit SpcLoopEnd
  emit SpcNotes, { events = [$91, $91, $91, $CD, $91, $CD, $91, $91, $CD, $91, $91, $91] }
  emit SpcNotes, { events = [$91, $91, $91, $91] }
  emit SpcPitchSlideOff
  emit SpcPan, { pan = $80 }
  emit SpcChannelVolume, { volume = $E6 }
  emit SpcInstrument, { slot = $21 }
  emit SpcOctave, { octave = $04 }
  emit SpcLoopStart, { count = $02 }
  emit SpcNotes, { events = [$4D] }
  emit SpcLoopEnd
  emit SpcPan, { pan = $20 }
  emit SpcChannelVolume, { volume = $64 }
  emit SpcInstrument, { slot = $25 }
  emit SpcNotes, { events = [$CD] }
  emit SpcOctave, { octave = $05 }
  emit SpcNotes, { events = [$91, $91, $91, $91, $91, $91, $CD, $91, $91, $91, $91, $CD] }
  emit SpcNotes, { events = [$91, $91, $91, $CD, $91, $91, $CD, $91, $CB, $91, $91, $C7] }
  emit SpcNotes, { events = [$CD] }
  emit SpcJump, { target = (Song_TheOracle_Phrase03 & $FFFF) }

Song_TheOracle_Channel4:
  emit SpcChannelVolume, { volume = $D7 }
  emit SpcPan, { pan = $60 }
  emit SpcInstrument, { slot = $21 }
  emit SpcPitchModulationOn
  emit SpcADSRAttack, { value = $02 }
  emit SpcADSRSustainRate, { value = $09 }
  emit SpcEchoOn
  emit SpcOctave, { octave = $04 }
  emit SpcNotes, { events = [$C3, $C3, $C3, $C5] }
  emit SpcDelayedPitchParameter, { parameters = [$FF, $BF] }
  emit SpcNotes, { events = [$3E, $B4] }
  emit SpcEchoOff

Song_TheOracle_Phrase04:
  emit SpcPan, { pan = $40 }
  emit SpcChannelVolume, { volume = $73 }
  emit SpcInstrument, { slot = $25 }
  emit SpcPitchModulationOn
  emit SpcLoopStart, { count = $03 }
  emit SpcOctave, { octave = $04 }
  emit SpcNotes, { events = [$CD, $44, $44, $17, $17, $44, $44, $53, $53, $44, $44, $17] }
  emit SpcNotes, { events = [$17, $08, $08, $17, $19] }
  emit SpcLoopEnd
  emit SpcPan, { pan = $67 }
  emit SpcChannelVolume, { volume = $8C }
  emit SpcInstrument, { slot = $21 }
  emit SpcADSRAttack, { value = $0A }
  emit SpcLoopStart, { count = $06 }
  emit SpcOctave, { octave = $03 }
  emit SpcVibrato, { parameters = [$0D, $08, $C4] }
  emit SpcDelayedPitchParameter, { parameters = [$60, $F1] }
  emit SpcADSRSustainRate, { value = $00 }
  emit SpcNotes, { events = [$89, $B6] }
  emit SpcLoopEnd
  emit SpcDelayedPitchParameter, { parameters = [$60, $F1] }
  emit SpcNotes, { events = [$89, $BC, $C7] }
  emit SpcChannelVolume, { volume = $73 }
  emit SpcInstrument, { slot = $25 }
  emit SpcVibratoOff
  emit SpcLoopStart, { count = $03 }
  emit SpcOctave, { octave = $04 }
  emit SpcNotes, { events = [$CD, $44, $44, $17, $17, $44, $44, $53, $53, $44, $44, $17] }
  emit SpcNotes, { events = [$17, $08, $08, $17, $19] }
  emit SpcLoopEnd
  emit SpcPan, { pan = $80 }
  emit SpcChannelVolume, { volume = $E1 }
  emit SpcInstrument, { slot = $21 }
  emit SpcOctave, { octave = $02 }
  emit SpcNotes, { events = [$A7] }
  emit SpcChannelVolume, { volume = $B4 }
  emit SpcInstrument, { slot = $29 }
  emit SpcPan, { pan = $80 }
  emit SpcPitchSlide, { parameters = [$60, $C0] }
  emit SpcTranspose, { semitones = $02 }
  emit SpcLoopStart, { count = $05 }
  emit SpcOctave, { octave = $05 }
  emit SpcNotes, { events = [$46, $46, $46, $46, $55, $55, $46, $46, $46, $46, $55, $46] }
  emit SpcNotes, { events = [$55, $55, $46, $55] }
  emit SpcLoopEnd
  emit SpcLoopStart, { count = $01 }
  emit SpcInstrument, { slot = $25 }
  emit SpcTranspose, { semitones = $05 }
  emit SpcOctave, { octave = $05 }
  emit SpcChannelVolume, { volume = $96 }
  emit SpcNotes, { events = [$46, $46, $37, $46, $55, $46, $46, $37, $46, $46, $55, $46] }
  emit SpcNotes, { events = [$55, $46, $46, $55] }
  emit SpcLoopEnd
  emit SpcChannelVolume, { volume = $A0 }
  emit SpcInstrument, { slot = $22 }
  emit SpcPan, { pan = $80 }
  emit SpcTranspose, { semitones = $00 }
  emit SpcLoopStart, { count = $03 }
  emit SpcChannelVolume, { volume = $A0 }
  emit SpcOctave, { octave = $05 }
  emit SpcInstrument, { slot = $22 }
  emit SpcNotes, { events = [$AF, $AF, $AF, $AF] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0A, $0A, $0A, $0A, $64, $64, $64, $64, $0A, $0A, $0A, $0A] }
  emit SpcNotes, { events = [$73, $73, $73, $73, $64, $64, $64, $64, $28, $28, $28, $28] }
  emit SpcOctave, { octave = $06 }
  emit SpcInstrument, { slot = $27 }
  emit SpcChannelVolume, { volume = $DC }
  emit SpcNotes, { events = [$0C, $75, $39, $B1, $93, $57, $0C, $B1] }
  emit SpcLoopEnd
  emit SpcPan, { pan = $80 }
  emit SpcChannelVolume, { volume = $78 }
  emit SpcInstrument, { slot = $20 }
  emit SpcOctave, { octave = $05 }
  emit SpcPitchSlideOff
  emit SpcLoopStart, { count = $02 }
  emit SpcNotes, { events = [$47, $47, $47, $47, $47, $47, $47, $47, $47, $47, $47, $47] }
  emit SpcLoopEnd
  emit SpcChannelVolume, { volume = $69 }
  emit SpcInstrument, { slot = $24 }
  emit SpcPan, { pan = $C0 }
  emit SpcADSRAttack, { value = $05 }
  emit SpcPitchSlideOff
  emit SpcOctave, { octave = $05 }
  emit SpcNotes, { events = [$A5, $B6, $BE, $CA, $C8] }
  emit SpcJump, { target = (Song_TheOracle_Phrase04 & $FFFF) }

Song_TheOracle_Channel5:
  emit SpcPan, { pan = $80 }
  emit SpcChannelVolume, { volume = $96 }
  emit SpcPitchModulationOn
  emit SpcInstrument, { slot = $27 }
  emit SpcADSRAttack, { value = $0F }
  emit SpcADSRDecay, { value = $00 }
  emit SpcADSRSustainLevel, { value = $06 }
  emit SpcADSRSustainRate, { value = $0A }
  emit SpcOctave, { octave = $02 }
  emit SpcNotes, { events = [$87, $87, $87, $87, $B6] }
  emit SpcPan, { pan = $90 }
  emit SpcInstrument, { slot = $28 }
  emit SpcPitchModulationOn
  emit SpcOctave, { octave = $05 }
  emit SpcChannelVolume, { volume = $C8 }
  emit SpcNotes, { events = [$8E, $8E, $8F] }

Song_TheOracle_Phrase05:
  emit SpcLoopStart, { count = $07 }
  emit SpcOctave, { octave = $05 }
  emit SpcChannelVolume, { volume = $B4 }
  emit SpcNotes, { events = [$8F, $8F, $8F, $8F, $8F, $8F, $8C] }
  emit SpcLoopEnd
  emit SpcPan, { pan = $90 }
  emit SpcChannelVolume, { volume = $82 }
  emit SpcInstrument, { slot = $25 }
  emit SpcEchoOn
  emit SpcNoteGateParameter, { value = $03 }
  emit SpcLoopStart, { count = $06 }
  emit SpcOctave, { octave = $04 }
  emit SpcDelayedPitchParameter, { parameters = [$0C, $F1] }
  emit SpcADSRSustainRate, { value = $00 }
  emit SpcNotes, { events = [$89, $B6] }
  emit SpcLoopEnd
  emit SpcDelayedPitchParameter, { parameters = [$0C, $F1] }
  emit SpcNotes, { events = [$89, $BC] }
  emit SpcEchoOff
  emit SpcNoteGateParameter, { value = $00 }
  emit SpcPan, { pan = $90 }
  emit SpcInstrument, { slot = $28 }
  emit SpcOctave, { octave = $05 }
  emit SpcChannelVolume, { volume = $BE }
  emit SpcNotes, { events = [$8F, $8F, $8F] }
  emit SpcLoopStart, { count = $07 }
  emit SpcChannelVolume, { volume = $B4 }
  emit SpcNotes, { events = [$8F, $8F, $8F, $8F, $8F, $8F, $8C] }
  emit SpcLoopEnd
  emit SpcChannelVolume, { volume = $DC }
  emit SpcNotes, { events = [$8F, $AD] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$05] }
  emit SpcChannelVolume, { volume = $B4 }
  emit SpcInstrument, { slot = $29 }
  emit SpcPan, { pan = $80 }
  emit SpcNoteGateParameter, { value = $06 }
  emit SpcPitchSlide, { parameters = [$60, $C0] }
  emit SpcTranspose, { semitones = $02 }
  emit SpcLoopStart, { count = $07 }
  emit SpcOctave, { octave = $05 }
  emit SpcNotes, { events = [$46, $46, $37, $46, $55, $46, $46, $37, $46, $46, $55, $46] }
  emit SpcNotes, { events = [$55, $37, $46, $55] }
  emit SpcLoopEnd
  emit SpcTranspose, { semitones = $00 }
  emit SpcPitchSlideOff
  emit SpcNoteGateParameter, { value = $00 }
  emit SpcLoopStart, { count = $07 }
  emit SpcPan, { pan = $80 }
  emit SpcChannelVolume, { volume = $D7 }
  emit SpcOctave, { octave = $04 }
  emit SpcInstrument, { slot = $21 }
  emit SpcADSRSustainRate, { value = $08 }
  emit SpcADSRAttack, { value = $0A }
  emit SpcDelayedPitchParameter, { parameters = [$FF, $03] }
  emit SpcNotes, { events = [$1E] }
  emit SpcLoopEnd
  emit SpcPan, { pan = $80 }
  emit SpcChannelVolume, { volume = $73 }
  emit SpcInstrument, { slot = $26 }
  emit SpcEchoOn
  emit SpcADSRAttack, { value = $06 }
  emit SpcADSRSustainRate, { value = $00 }
  emit SpcOctave, { octave = $07 }
  emit SpcDelayedPitchParameter, { parameters = [$FF, $07] }
  emit SpcNotes, { events = [$3C, $B6] }
  emit SpcVibratoOff
  emit SpcPan, { pan = $90 }
  emit SpcInstrument, { slot = $28 }
  emit SpcEchoOff
  emit SpcNotes, { events = [$C3, $C5, $CB] }
  emit SpcOctave, { octave = $05 }
  emit SpcChannelVolume, { volume = $B4 }
  emit SpcNotes, { events = [$8F, $8F, $8F] }
  emit SpcJump, { target = (Song_TheOracle_Phrase05 & $FFFF) }

Song_TheOracle_Channel6:
  emit SpcPan, { pan = $80 }
  emit SpcChannelVolume, { volume = $96 }
  emit SpcPitchModulationOn
  emit SpcInstrument, { slot = $27 }
  emit SpcEchoOn
  emit SpcADSRAttack, { value = $0F }
  emit SpcADSRDecay, { value = $02 }
  emit SpcADSRSustainLevel, { value = $04 }
  emit SpcADSRSustainRate, { value = $0A }
  emit SpcTremolo, { parameters = [$10, $23, $C9] }
  emit SpcOctave, { octave = $02 }
  emit SpcNoteGateParameter, { value = $01 }
  emit SpcNotes, { events = [$87, $87, $87, $87, $B6] }
  emit SpcEchoOff
  emit SpcPan, { pan = $70 }
  emit SpcPitchModulationOn
  emit SpcInstrument, { slot = $28 }
  emit SpcOctave, { octave = $05 }
  emit SpcChannelVolume, { volume = $C8 }
  emit SpcNotes, { events = [$9D, $9D, $9E] }

Song_TheOracle_Phrase06:
  emit SpcLoopStart, { count = $07 }
  emit SpcOctave, { octave = $05 }
  emit SpcChannelVolume, { volume = $B4 }
  emit SpcNotes, { events = [$CB, $8E, $8E, $8E, $8E, $8F] }
  emit SpcLoopEnd
  emit SpcInstrument, { slot = $25 }
  emit SpcChannelVolume, { volume = $5F }
  emit SpcPitchSlide, { parameters = [$60, $C8] }
  emit SpcOctave, { octave = $05 }
  emit SpcLoopStart, { count = $06 }
  emit SpcNotes, { events = [$CB, $8E, $8E, $8E, $8E, $8F] }
  emit SpcLoopEnd
  emit SpcNotes, { events = [$CB, $8E, $8E, $8F] }
  emit SpcPitchSlideOff
  emit SpcInstrument, { slot = $28 }
  emit SpcOctave, { octave = $05 }
  emit SpcChannelVolume, { volume = $BE }
  emit SpcNotes, { events = [$9E, $9E, $9E] }
  emit SpcLoopStart, { count = $07 }
  emit SpcChannelVolume, { volume = $B4 }
  emit SpcNotes, { events = [$CB, $8E, $8E, $8E, $8E, $8F] }
  emit SpcLoopEnd
  emit SpcChannelVolume, { volume = $DC }
  emit SpcNotes, { events = [$8F] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$26] }
  emit SpcOctaveDecrement
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$8C] }
  emit SpcPan, { pan = $C0 }
  emit SpcChannelVolume, { volume = $82 }
  emit SpcInstrument, { slot = $29 }
  emit SpcOctave, { octave = $03 }
  emit SpcNoteGateParameter, { value = $02 }
  emit SpcVibrato, { parameters = [$1B, $01, $E7] }
  emit SpcLoopStart, { count = $06 }
  emit SpcNotes, { events = [$87] }
  emit SpcLoopEnd
  emit SpcNotes, { events = [$88] }
  emit SpcNoteGateParameter, { value = $00 }
  emit SpcVibratoOff
  emit SpcPan, { pan = $C0 }
  emit SpcInstrument, { slot = $20 }
  emit SpcOctave, { octave = $06 }
  emit SpcChannelVolume, { volume = $19 }
  emit SpcNotes, { events = [$57] }
  emit SpcChannelVolume, { volume = $28 }
  emit SpcNotes, { events = [$57] }
  emit SpcChannelVolume, { volume = $37 }
  emit SpcNotes, { events = [$57] }
  emit SpcChannelVolume, { volume = $46 }
  emit SpcNotes, { events = [$57] }
  emit SpcChannelVolume, { volume = $55 }
  emit SpcNotes, { events = [$57] }
  emit SpcChannelVolume, { volume = $64 }
  emit SpcNotes, { events = [$57] }
  emit SpcChannelVolume, { volume = $73 }
  emit SpcNotes, { events = [$57] }
  emit SpcChannelVolume, { volume = $82 }
  emit SpcNotes, { events = [$57] }
  emit SpcChannelVolume, { volume = $78 }
  emit SpcInstrument, { slot = $24 }
  emit SpcPan, { pan = $80 }
  emit SpcADSRSustainRate, { value = $08 }
  emit SpcLoopStart, { count = $07 }
  emit SpcOctave, { octave = $06 }
  emit SpcDelayedPitchParameter, { parameters = [$FF, $02] }
  emit SpcNotes, { events = [$78] }
  emit SpcLoopEnd
  emit SpcPan, { pan = $80 }
  emit SpcChannelVolume, { volume = $73 }
  emit SpcInstrument, { slot = $26 }
  emit SpcEchoOn
  emit SpcADSRAttack, { value = $06 }
  emit SpcADSRSustainRate, { value = $00 }
  emit SpcOctave, { octave = $07 }
  emit SpcDelayedPitchParameter, { parameters = [$FF, $07] }
  emit SpcNotes, { events = [$3C, $B6] }
  emit SpcVibratoOff
  emit SpcPan, { pan = $70 }
  emit SpcInstrument, { slot = $28 }
  emit SpcEchoOff
  emit SpcNotes, { events = [$C3, $C5, $CB] }
  emit SpcOctave, { octave = $05 }
  emit SpcChannelVolume, { volume = $B4 }
  emit SpcNotes, { events = [$9E, $9E, $9E] }
  emit SpcJump, { target = (Song_TheOracle_Phrase06 & $FFFF) }

Song_TheOracle_Channel7:
  emit SpcPan, { pan = $80 }
  emit SpcChannelVolume, { volume = $BE }
  emit SpcPitchModulationOn
  emit SpcInstrument, { slot = $27 }
  emit SpcEchoOn
  emit SpcADSRAttack, { value = $0F }
  emit SpcADSRDecay, { value = $00 }
  emit SpcADSRSustainLevel, { value = $06 }
  emit SpcADSRSustainRate, { value = $0A }
  emit SpcOctave, { octave = $03 }
  emit SpcNotes, { events = [$87, $87, $87, $87, $B4] }

Song_TheOracle_Phrase07:
  emit SpcPan, { pan = $B0 }
  emit SpcChannelVolume, { volume = $B4 }
  emit SpcInstrument, { slot = $28 }
  emit SpcPitchModulationOn
  emit SpcEchoOff
  emit SpcLoopStart, { count = $07 }
  emit SpcOctave, { octave = $05 }
  emit SpcNotes, { events = [$9D, $9D, $9D, $9D, $9E, $9E] }
  emit SpcLoopEnd
  emit SpcInstrument, { slot = $25 }
  emit SpcChannelVolume, { volume = $5F }
  emit SpcPitchSlide, { parameters = [$55, $CD] }
  emit SpcOctave, { octave = $05 }
  emit SpcLoopStart, { count = $06 }
  emit SpcNotes, { events = [$9D, $9D, $9D, $9D, $9E, $9E] }
  emit SpcLoopEnd
  emit SpcNotes, { events = [$9D, $9D, $9D, $C7, $CD] }
  emit SpcPitchSlideOff
  emit SpcInstrument, { slot = $28 }
  emit SpcChannelVolume, { volume = $B4 }
  emit SpcOctave, { octave = $05 }
  emit SpcLoopStart, { count = $07 }
  emit SpcNotes, { events = [$9D, $9D, $9D, $9D, $9E, $9E] }
  emit SpcLoopEnd
  emit SpcNotes, { events = [$C5] }
  emit SpcPan, { pan = $40 }
  emit SpcChannelVolume, { volume = $82 }
  emit SpcInstrument, { slot = $29 }
  emit SpcOctave, { octave = $03 }
  emit SpcVibrato, { parameters = [$1B, $01, $E7] }
  emit SpcLoopStart, { count = $06 }
  emit SpcNotes, { events = [$87] }
  emit SpcLoopEnd
  emit SpcNotes, { events = [$88] }
  emit SpcVibratoOff
  emit SpcPan, { pan = $40 }
  emit SpcInstrument, { slot = $20 }
  emit SpcNoteGateParameter, { value = $03 }
  emit SpcOctave, { octave = $06 }
  emit SpcChannelVolume, { volume = $19 }
  emit SpcNotes, { events = [$57] }
  emit SpcChannelVolume, { volume = $28 }
  emit SpcNotes, { events = [$57] }
  emit SpcChannelVolume, { volume = $37 }
  emit SpcNotes, { events = [$57] }
  emit SpcChannelVolume, { volume = $46 }
  emit SpcNotes, { events = [$57] }
  emit SpcChannelVolume, { volume = $55 }
  emit SpcNotes, { events = [$57] }
  emit SpcChannelVolume, { volume = $64 }
  emit SpcNotes, { events = [$57] }
  emit SpcChannelVolume, { volume = $73 }
  emit SpcNotes, { events = [$57] }
  emit SpcChannelVolume, { volume = $82 }
  emit SpcNotes, { events = [$57] }
  emit SpcChannelVolume, { volume = $78 }
  emit SpcInstrument, { slot = $24 }
  emit SpcPan, { pan = $80 }
  emit SpcEchoOn
  emit SpcADSRSustainRate, { value = $08 }
  emit SpcNoteGateParameter, { value = $00 }
  emit SpcLoopStart, { count = $07 }
  emit SpcOctave, { octave = $06 }
  emit SpcDelayedPitchParameter, { parameters = [$E7, $01] }
  emit SpcNotes, { events = [$96] }
  emit SpcLoopEnd
  emit SpcPan, { pan = $C0 }
  emit SpcChannelVolume, { volume = $73 }
  emit SpcInstrument, { slot = $26 }
  emit SpcVibrato, { parameters = [$00, $01, $F6] }
  emit SpcEchoOn
  emit SpcADSRSustainRate, { value = $00 }
  emit SpcPitchSlide, { parameters = [$60, $69] }
  emit SpcOctave, { octave = $07 }
  emit SpcDelayedPitchParameter, { parameters = [$FF, $07] }
  emit SpcNotes, { events = [$3C, $B6] }
  emit SpcVibratoOff
  emit SpcInstrument, { slot = $24 }
  emit SpcPan, { pan = $80 }
  emit SpcADSRAttack, { value = $05 }
  emit SpcOctave, { octave = $05 }
  emit SpcNotes, { events = [$2D] }
  emit SpcEchoOff
  emit SpcPitchSlideOff
  emit SpcNotes, { events = [$B6, $BE, $CA, $C8] }
  emit SpcJump, { target = (Song_TheOracle_Phrase07 & $FFFF) }

Song_TheOracle_Channel8:
  emit SpcPan, { pan = $80 }
  emit SpcChannelVolume, { volume = $BE }
  emit SpcPitchModulationOn
  emit SpcInstrument, { slot = $27 }
  emit SpcEchoOn
  emit SpcADSRAttack, { value = $0F }
  emit SpcADSRDecay, { value = $02 }
  emit SpcADSRSustainLevel, { value = $04 }
  emit SpcADSRSustainRate, { value = $0A }
  emit SpcTremolo, { parameters = [$10, $23, $C9] }
  emit SpcOctave, { octave = $03 }
  emit SpcNoteGateParameter, { value = $01 }
  emit SpcNotes, { events = [$87, $87, $87, $87, $B4] }

Song_TheOracle_Phrase08:
  emit SpcPan, { pan = $50 }
  emit SpcChannelVolume, { volume = $AA }
  emit SpcInstrument, { slot = $28 }
  emit SpcPitchModulationOn
  emit SpcTremoloOff
  emit SpcEchoOff
  emit SpcNoteGateParameter, { value = $00 }
  emit SpcLoopStart, { count = $07 }
  emit SpcNotes, { events = [$CD] }
  emit SpcOctave, { octave = $05 }
  emit SpcNotes, { events = [$7F, $7F, $7F, $7F, $80, $82] }
  emit SpcLoopEnd
  emit SpcInstrument, { slot = $25 }
  emit SpcChannelVolume, { volume = $5F }
  emit SpcPitchSlide, { parameters = [$3D, $62] }
  emit SpcOctave, { octave = $05 }
  emit SpcLoopStart, { count = $06 }
  emit SpcNotes, { events = [$CD, $7F, $7F, $7F, $7F, $80, $82] }
  emit SpcLoopEnd
  emit SpcNotes, { events = [$CD, $7F, $7F, $80, $C7, $CD] }
  emit SpcPitchSlideOff
  emit SpcInstrument, { slot = $28 }
  emit SpcChannelVolume, { volume = $AA }
  emit SpcOctave, { octave = $05 }
  emit SpcLoopStart, { count = $07 }
  emit SpcNotes, { events = [$CD, $7F, $7F, $7F, $7F, $80, $82] }
  emit SpcLoopEnd
  emit SpcNotes, { events = [$C5] }
  emit SpcPan, { pan = $80 }
  emit SpcChannelVolume, { volume = $DC }
  emit SpcInstrument, { slot = $20 }
  emit SpcLoopStart, { count = $07 }
  emit SpcOctave, { octave = $05 }
  emit SpcNotes, { events = [$05, $05, $07, $07, $08] }
  emit SpcLoopEnd
  emit SpcChannelVolume, { volume = $B9 }
  emit SpcInstrument, { slot = $20 }
  emit SpcLoopStart, { count = $07 }
  emit SpcOctave, { octave = $06 }
  emit SpcNotes, { events = [$25, $25, $26, $28, $28, $28, $28, $28, $28, $26] }
  emit SpcLoopEnd
  emit SpcPan, { pan = $40 }
  emit SpcChannelVolume, { volume = $73 }
  emit SpcInstrument, { slot = $26 }
  emit SpcADSRSustainRate, { value = $00 }
  emit SpcEchoOn
  emit SpcPitchSlide, { parameters = [$60, $69] }
  emit SpcOctave, { octave = $08 }
  emit SpcNotes, { events = [$3C, $B6] }
  emit SpcVibratoOff
  emit SpcChannelVolume, { volume = $82 }
  emit SpcInstrument, { slot = $24 }
  emit SpcPan, { pan = $40 }
  emit SpcADSRAttack, { value = $05 }
  emit SpcNoteGateParameter, { value = $00 }
  emit SpcEchoOff
  emit SpcPitchSlideOff
  emit SpcOctave, { octave = $05 }
  emit SpcNotes, { events = [$00, $B6, $BE, $CA, $C8] }
  emit SpcJump, { target = (Song_TheOracle_Phrase08 & $FFFF) }

Song_TheOracle_End:
