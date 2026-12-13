; SONG-03 - Prophecy.
  emit SpcSongHeader, {
    payload_bytes = Song_Prophecy_End - Song_Prophecy - 2,
    pointer_origin = (Song_Prophecy_Channel1 & $FFFF),
    channel_starts = [
      (Song_Prophecy_Channel1 & $FFFF), (Song_Prophecy_Channel2 & $FFFF),
      (Song_Prophecy_Channel3 & $FFFF), (Song_Prophecy_Channel4 & $FFFF),
      (Song_Prophecy_Channel5 & $FFFF), (Song_Prophecy_Channel6 & $FFFF),
      (Song_Prophecy_End & $FFFF), (Song_Prophecy_End & $FFFF)
    ],
    channel_end = (Song_Prophecy_End & $FFFF)
  }

Song_Prophecy_Channel1:
  emit SpcTempo, { tempo = $6E }
  emit SpcGlobalVolume, { volume = $AA }

Song_Prophecy_Phrase01:
  emit SpcLoopStart, { count = $03 }
  emit SpcPan, { pan = $80 }
  emit SpcChannelVolume, { volume = $78 }
  emit SpcInstrument, { slot = $20 }
  emit SpcPitchModulationOn
  emit SpcOctave, { octave = $05 }
  emit SpcNotes, { events = [$28, $73] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0A] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$73, $28] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0A] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$73, $28] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0A] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$73, $28, $73] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0A] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$73, $28] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0A] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$73, $28] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0A] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$73, $28, $73] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0A] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$73, $28] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0A] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$73, $28] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0A] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$73, $28, $73] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0A] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$73, $28] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0A] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$73, $28] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0A] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$73] }
  emit SpcLoopEnd
  emit SpcLoopStart, { count = $01 }
  emit SpcPan, { pan = $80 }
  emit SpcChannelVolume, { volume = $91 }
  emit SpcInstrument, { slot = $24 }
  emit SpcOctave, { octave = $06 }
  emit SpcNotes, { events = [$53, $53, $28, $28, $28, $53, $28, $28, $28, $53, $53, $28] }
  emit SpcNotes, { events = [$28, $28, $53, $28, $71, $8F, $8F, $55, $55, $55, $8F, $55] }
  emit SpcNotes, { events = [$73, $46, $8F, $8F, $73, $73, $73, $8F] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0A] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$AF, $91] }
  emit SpcLoopEnd
  emit SpcJump, { target = (Song_Prophecy_Phrase01 & $FFFF) }

Song_Prophecy_Channel2:
  emit SpcLoopStart, { count = $03 }
  emit SpcPan, { pan = $80 }
  emit SpcChannelVolume, { volume = $78 }
  emit SpcInstrument, { slot = $21 }
  emit SpcPitchModulationOn
  emit SpcOctave, { octave = $05 }
  emit SpcNotes, { events = [$28, $73] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0A] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$73, $28] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0A] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$73, $28] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0A] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$73, $28, $73] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0A] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$73, $28] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0A] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$73, $28] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0A] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$73, $28, $73] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0A] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$73, $28] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0A] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$73, $28] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0A] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$73, $28, $73] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0A] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$73, $28] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0A] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$73, $28] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0A] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$73] }
  emit SpcLoopEnd
  emit SpcLoopStart, { count = $01 }
  emit SpcPan, { pan = $80 }
  emit SpcChannelVolume, { volume = $96 }
  emit SpcInstrument, { slot = $21 }
  emit SpcOctave, { octave = $04 }
  emit SpcNotes, { events = [$A2, $C2, $D1, $A2, $C2, $D1, $A2, $C2, $D1, $A2, $C2, $D1] }
  emit SpcNotes, { events = [$A2, $C2, $D1, $A2, $C2, $D1, $A2, $C2, $D1, $A2, $C2, $D1] }
  emit SpcNotes, { events = [$A2, $C2, $D1, $A2, $C2, $D1, $A2, $C2, $D1, $A2, $C2, $D1] }
  emit SpcNotes, { events = [$A2, $C2, $D1, $A2, $C2, $D1, $A2, $C2, $D1, $A2, $C2, $D1] }
  emit SpcNotes, { events = [$A2, $C2, $D1, $A2, $C2, $D1, $A2, $C2, $D1, $A2, $C2, $D1] }
  emit SpcNotes, { events = [$A2, $C2, $D1, $A2, $C2, $D1, $A2, $C2, $D1, $A2, $C2, $D1] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$2A, $C2, $D1, $2A, $C2, $D1, $2A, $C2, $D1, $2A, $C2, $D1] }
  emit SpcNotes, { events = [$2A, $C2, $D1, $2A, $C2, $D1, $2A, $C2, $D1, $2A, $C2, $D1] }
  emit SpcNotes, { events = [$2A, $C2, $D1, $2A, $C2, $D1, $2A, $C2, $D1, $2A, $C2, $D1] }
  emit SpcNotes, { events = [$2A, $C2, $D1, $2A, $C2, $D1, $2A, $C2, $D1, $2A, $C2, $D1] }
  emit SpcNotes, { events = [$2A, $C2, $D1, $2A, $C2, $D1, $2A, $C2, $D1, $2A, $C2, $D1] }
  emit SpcNotes, { events = [$2A, $C2, $D1, $2A, $C2, $D1, $2A, $C2, $D1, $28] }
  emit SpcLoopEnd
  emit SpcJump, { target = (Song_Prophecy_Channel2 & $FFFF) }

Song_Prophecy_Channel3:
  emit SpcLoopStart, { count = $03 }
  emit SpcPan, { pan = $80 }
  emit SpcChannelVolume, { volume = $B4 }
  emit SpcInstrument, { slot = $22 }
  emit SpcPitchModulationOn
  emit SpcOctave, { octave = $07 }
  emit SpcNotes, { events = [$28, $CD, $28, $CD, $28, $28, $CD, $28, $CD, $28, $28, $CD] }
  emit SpcNotes, { events = [$28, $CD, $28, $28, $CD, $28, $CD, $28, $28, $CD, $28, $CD] }
  emit SpcNotes, { events = [$28, $28, $CD, $28, $CD, $28, $29, $29, $29, $28, $CD, $28] }
  emit SpcNotes, { events = [$28, $CD, $28, $CD, $28] }
  emit SpcLoopEnd
  emit SpcLoopStart, { count = $01 }
  emit SpcPan, { pan = $80 }
  emit SpcChannelVolume, { volume = $A5 }
  emit SpcInstrument, { slot = $22 }
  emit SpcOctave, { octave = $05 }
  emit SpcNotes, { events = [$55, $55, $55, $55, $55, $55, $55, $55, $55, $55, $55, $55] }
  emit SpcNotes, { events = [$55, $55, $55, $55, $55, $55, $55, $55, $55, $55, $55, $55] }
  emit SpcNotes, { events = [$91, $91, $91, $91, $91, $91, $91, $91, $91, $91, $91, $91] }
  emit SpcNotes, { events = [$91, $91, $91, $91, $91, $91, $91, $91, $91, $91, $91, $91] }
  emit SpcLoopEnd
  emit SpcJump, { target = (Song_Prophecy_Channel3 & $FFFF) }

Song_Prophecy_Channel4:
  emit SpcLoopStart, { count = $03 }
  emit SpcPan, { pan = $80 }
  emit SpcChannelVolume, { volume = $4B }
  emit SpcInstrument, { slot = $23 }
  emit SpcPitchModulationOn
  emit SpcOctave, { octave = $07 }
  emit SpcNotes, { events = [$29, $47, $29] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$91, $73, $28, $CD, $55, $CD, $73, $CD, $92] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0B] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$92, $73, $28, $0A, $CD] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$91, $CD] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0A, $CD, $28, $46, $55, $73, $91, $28, $73, $55, $46, $CD] }
  emit SpcNotes, { events = [$28, $46] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$73, $91] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0A] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$AF, $73, $91] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0A, $46] }
  emit SpcLoopEnd
  emit SpcLoopStart, { count = $01 }
  emit SpcPan, { pan = $80 }
  emit SpcChannelVolume, { volume = $91 }
  emit SpcInstrument, { slot = $24 }
  emit SpcOctave, { octave = $06 }
  emit SpcNotes, { events = [$26, $26] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$A0, $A0, $A0] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$26] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$A0, $A0, $A0] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$26, $26] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$A0, $A0, $A0] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$26] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$A0] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$44, $53, $53, $28, $28, $28, $53, $28, $26, $53, $53, $46] }
  emit SpcNotes, { events = [$46, $46, $53, $91, $73, $55] }
  emit SpcLoopEnd
  emit SpcJump, { target = (Song_Prophecy_Channel4 & $FFFF) }

Song_Prophecy_Channel5:
  emit SpcLoopStart, { count = $03 }
  emit SpcPan, { pan = $80 }
  emit SpcChannelVolume, { volume = $AA }
  emit SpcInstrument, { slot = $24 }
  emit SpcPitchModulationOn
  emit SpcOctave, { octave = $04 }
  emit SpcNotes, { events = [$89, $BC, $4D, $BC, $6B, $BC, $20, $BC] }
  emit SpcLoopEnd
  emit SpcLoopStart, { count = $01 }
  emit SpcPan, { pan = $80 }
  emit SpcChannelVolume, { volume = $91 }
  emit SpcInstrument, { slot = $24 }
  emit SpcOctave, { octave = $05 }
  emit SpcNotes, { events = [$9E, $9E, $73, $73, $73, $9E, $73, $73, $73, $9E, $9E, $73] }
  emit SpcNotes, { events = [$73, $73, $9E, $73] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$08, $26, $26, $0A, $0A, $0A, $26] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$91] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$08, $26, $26, $28, $28, $28, $26, $55, $46, $28] }
  emit SpcLoopEnd
  emit SpcJump, { target = (Song_Prophecy_Channel5 & $FFFF) }

Song_Prophecy_Channel6:
  emit SpcLoopStart, { count = $03 }
  emit SpcPan, { pan = $80 }
  emit SpcChannelVolume, { volume = $AA }
  emit SpcInstrument, { slot = $24 }
  emit SpcPitchModulationOn
  emit SpcOctave, { octave = $04 }

Song_Prophecy_Phrase02:
  emit SpcNotes, { events = [$20, $BC] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$98, $BC] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$02, $BC] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$6B, $BC] }
  emit SpcLoopEnd
  emit SpcLoopStart, { count = $01 }
  emit SpcPan, { pan = $80 }
  emit SpcChannelVolume, { volume = $50 }
  emit SpcInstrument, { slot = $23 }
  emit SpcOctave, { octave = $05 }
  emit SpcNotes, { events = [$A0] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$28, $55, $91, $A0, $CD] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0A] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$8F, $A0, $73, $55] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$A0] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$28, $55, $91, $A0] }

Song_Prophecy_Phrase03:
  emit SpcNotes, { events = [$CD] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0A] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$8F, $A0, $73, $46, $28, $73, $91] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0A, $28, $CD, $55, $44, $55, $0A] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$91, $28, $73, $91] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0A, $28, $CD, $73, $53, $46, $0A] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$91] }
  emit SpcLoopEnd
  emit SpcJump, { target = (Song_Prophecy_Channel6 & $FFFF) }

Song_Prophecy_End:
; The final port pair uploads this byte even though it follows the declared payload.
ProphecyPairedUploadGuard:
  emit SpcNotes, { events = [$CD] }

; Remaining stored Prophecy commands after the physical upload.
  emit SpcNotes, { events = [$73, $53, $46, $0A] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$91] }
  emit SpcLoopEnd
  emit SpcJump, { target = (Song_Prophecy_Phrase02 & $FFFF) }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$28, $55, $91, $A0, $CD] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0A] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$8F, $A0, $73, $46, $28, $73, $91] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0A, $28, $CD, $55, $44, $55, $0A] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$91, $28, $73, $91] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0A, $28, $CD, $73, $53, $46, $0A] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$91] }
  emit SpcLoopEnd
  emit SpcJump, { target = (Song_Prophecy_Phrase03 & $FFFF) }
  emit SpcPan, { pan = $80 }
  emit SpcChannelVolume, { volume = $64 }
  emit SpcInstrument, { slot = $25 }
  emit SpcPitchModulationOn
  emit SpcOctave, { octave = $04 }
  emit SpcNotes, { events = [$20, $BC] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$98, $BC] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$02, $BC] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$6B, $BC] }
  emit SpcOctaveIncrement
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$A0] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$28, $55, $91, $A0, $CD] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0A] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$8F, $A0, $73, $55] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$A0] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$28, $55, $91, $A0, $CD] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0A] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$8F, $A0, $73, $46, $28, $73, $91] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0A, $28, $CD, $55, $44, $55, $0A] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$91, $28, $73, $91] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0A, $28, $CD, $73, $53, $46, $0A] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$91] }
  emit SpcChannelEnd
