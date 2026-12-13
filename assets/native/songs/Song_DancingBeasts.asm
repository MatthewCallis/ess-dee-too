; SONG-16 - Dancing Beasts / Dancing Animals.
  emit SpcSongHeader, {
    payload_bytes = Song_DancingBeasts_End - Song_DancingBeasts - 2,
    pointer_origin = (Song_DancingBeasts_Channel1 & $FFFF),
    channel_starts = [
      (Song_DancingBeasts_Channel1 & $FFFF), (Song_DancingBeasts_Channel2 & $FFFF),
      (Song_DancingBeasts_Channel3 & $FFFF), (Song_DancingBeasts_Channel4 & $FFFF),
      (Song_DancingBeasts_Channel5 & $FFFF), (Song_DancingBeasts_Channel6 & $FFFF),
      (Song_DancingBeasts_Channel7 & $FFFF), (Song_DancingBeasts_End & $FFFF)
    ],
    channel_end = (Song_DancingBeasts_End & $FFFF)
  }

Song_DancingBeasts_Channel1:
  emit SpcTempo, { tempo = $64 }
  emit SpcPan, { pan = $80 }
  emit SpcPitchModulationOn
  emit SpcNotes, { events = [$D1] }
  emit SpcGlobalVolume, { volume = $91 }
  emit SpcFF88Parameter, { value = $21 }

Song_DancingBeasts_Phrase01:
  emit SpcLoopStart, { count = $07 }
  emit SpcOctave, { octave = $05 }
  emit SpcChannelVolume, { volume = $B4 }
  emit SpcInstrument, { slot = $20 }
  emit SpcNotes, { events = [$55, $CD, $55, $CD, $55, $55] }
  emit SpcChannelVolume, { volume = $FF }
  emit SpcInstrument, { slot = $21 }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$46] }
  emit SpcChannelVolume, { volume = $B4 }
  emit SpcInstrument, { slot = $20 }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$55, $CD, $55, $CD, $67, $67, $67, $55, $CD, $55, $CD, $55] }
  emit SpcNotes, { events = [$55] }
  emit SpcChannelVolume, { volume = $FF }
  emit SpcInstrument, { slot = $21 }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$46] }
  emit SpcChannelVolume, { volume = $B4 }
  emit SpcInstrument, { slot = $20 }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$55, $CD, $55, $CB, $55, $CD, $55, $CD, $55, $55] }
  emit SpcChannelVolume, { volume = $FF }
  emit SpcInstrument, { slot = $21 }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$46] }
  emit SpcChannelVolume, { volume = $B4 }
  emit SpcInstrument, { slot = $20 }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$55, $CD, $55, $CD, $67, $67, $67, $55, $CD, $55, $CD, $55] }
  emit SpcNotes, { events = [$55] }
  emit SpcChannelVolume, { volume = $FF }
  emit SpcInstrument, { slot = $21 }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$46] }
  emit SpcChannelVolume, { volume = $B4 }
  emit SpcInstrument, { slot = $20 }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$55, $CD, $55, $CB] }
  emit SpcLoopEnd
  emit SpcChannelVolume, { volume = $FF }
  emit SpcInstrument, { slot = $21 }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$46] }
  emit SpcChannelVolume, { volume = $B4 }
  emit SpcInstrument, { slot = $20 }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$57, $57, $55, $52] }
  emit SpcChannelVolume, { volume = $FF }
  emit SpcInstrument, { slot = $21 }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$46] }
  emit SpcChannelVolume, { volume = $B4 }
  emit SpcInstrument, { slot = $20 }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$57, $57, $55, $52] }
  emit SpcChannelVolume, { volume = $FF }
  emit SpcInstrument, { slot = $21 }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$46] }
  emit SpcChannelVolume, { volume = $B4 }
  emit SpcInstrument, { slot = $20 }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$57, $57, $55, $55, $55, $55, $55, $55, $55, $52] }
  emit SpcChannelVolume, { volume = $FF }
  emit SpcInstrument, { slot = $21 }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$46] }
  emit SpcChannelVolume, { volume = $B4 }
  emit SpcInstrument, { slot = $20 }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$57, $57, $55, $52] }
  emit SpcChannelVolume, { volume = $FF }
  emit SpcInstrument, { slot = $21 }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$46] }
  emit SpcChannelVolume, { volume = $B4 }
  emit SpcInstrument, { slot = $20 }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$57, $57, $55, $52] }
  emit SpcChannelVolume, { volume = $FF }
  emit SpcInstrument, { slot = $21 }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$46] }
  emit SpcChannelVolume, { volume = $B4 }
  emit SpcInstrument, { slot = $20 }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$57, $57, $55, $55, $55, $55, $55, $55, $55, $57, $57, $55] }
  emit SpcNotes, { events = [$55] }
  emit SpcChannelVolume, { volume = $FF }
  emit SpcInstrument, { slot = $21 }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$46] }
  emit SpcChannelVolume, { volume = $B4 }
  emit SpcInstrument, { slot = $20 }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$57, $57, $55, $52] }
  emit SpcChannelVolume, { volume = $FF }
  emit SpcInstrument, { slot = $21 }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$46] }
  emit SpcOctaveDecrement
  emit SpcChannelVolume, { volume = $D7 }
  emit SpcNotes, { events = [$57, $57, $55, $52] }
  emit SpcChannelVolume, { volume = $FF }
  emit SpcInstrument, { slot = $21 }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$46] }
  emit SpcChannelVolume, { volume = $B4 }
  emit SpcInstrument, { slot = $20 }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$57, $57, $55, $55, $55, $55, $55, $55, $55, $52] }
  emit SpcChannelVolume, { volume = $FF }
  emit SpcInstrument, { slot = $21 }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$46] }
  emit SpcChannelVolume, { volume = $B4 }
  emit SpcInstrument, { slot = $20 }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$57, $57, $55, $52] }
  emit SpcChannelVolume, { volume = $FF }
  emit SpcInstrument, { slot = $21 }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$46] }
  emit SpcChannelVolume, { volume = $B4 }
  emit SpcInstrument, { slot = $20 }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$57, $57, $55, $52] }
  emit SpcChannelVolume, { volume = $FF }
  emit SpcInstrument, { slot = $21 }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$46] }
  emit SpcChannelVolume, { volume = $B4 }
  emit SpcInstrument, { slot = $20 }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$57, $57, $55, $55, $55, $55, $55, $55, $55] }
  emit SpcChannelVolume, { volume = $FF }
  emit SpcInstrument, { slot = $21 }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$52] }
  emit SpcJump, { target = (Song_DancingBeasts_Phrase01 & $FFFF) }

Song_DancingBeasts_Channel2:
  emit SpcPan, { pan = $A0 }
  emit SpcChannelVolume, { volume = $B4 }
  emit SpcInstrument, { slot = $20 }
  emit SpcPitchModulationOn
  emit SpcNotes, { events = [$D0] }

Song_DancingBeasts_Phrase02:
  emit SpcLoopStart, { count = $07 }
  emit SpcOctave, { octave = $05 }
  emit SpcNotes, { events = [$91, $CD, $91, $CD, $91, $CD, $91, $91, $CD, $91, $CD, $91] }
  emit SpcNotes, { events = [$91, $CD, $91, $CD, $91, $CD, $91, $91, $CD, $91, $CB, $91] }
  emit SpcNotes, { events = [$CD, $91, $CD, $91, $CD, $91, $91, $CD, $91, $CD, $91, $91] }
  emit SpcNotes, { events = [$CD, $91, $CD, $91, $CD, $91, $91, $CD, $91, $CB] }
  emit SpcLoopEnd
  emit SpcNotes, { events = [$64, $C8, $CD, $64, $C8, $CD, $64, $CA, $CB, $A0, $A0, $CD] }
  emit SpcNotes, { events = [$64, $CB, $64, $C8, $CD, $64, $CD, $C8, $64, $C8, $CD, $A0] }
  emit SpcNotes, { events = [$A0, $CD, $64, $CD, $64, $64, $C8, $CD, $64, $C8, $CD, $64] }
  emit SpcNotes, { events = [$CA, $CB, $A0, $A0, $CD, $64, $CB, $64, $C8, $CD, $64, $CD] }
  emit SpcNotes, { events = [$C8, $64, $C8, $CD, $A0, $A0, $CD, $64, $CB] }
  emit SpcJump, { target = (Song_DancingBeasts_Phrase02 & $FFFF) }

Song_DancingBeasts_Channel3:
  emit SpcPan, { pan = $60 }
  emit SpcChannelVolume, { volume = $7D }
  emit SpcInstrument, { slot = $22 }
  emit SpcPitchModulationOn
  emit SpcNotes, { events = [$D1] }

Song_DancingBeasts_Phrase03:
  emit SpcLoopStart, { count = $07 }
  emit SpcOctave, { octave = $05 }
  emit SpcNotes, { events = [$91, $CD, $91, $91, $CD, $91, $91, $CD, $91, $91, $91, $91] }
  emit SpcNotes, { events = [$91, $CD, $91, $91, $CD, $91, $91, $CD, $91, $91, $CB, $91] }
  emit SpcNotes, { events = [$CD, $91, $91, $CD, $91, $91, $CD, $91, $91, $91, $91, $91] }
  emit SpcNotes, { events = [$CD, $91, $91, $CD, $91, $91, $91, $91, $91, $CB] }
  emit SpcLoopEnd
  emit SpcNotes, { events = [$C3, $C3, $C3, $C3, $C3, $C4, $CB, $CB] }
  emit SpcJump, { target = (Song_DancingBeasts_Phrase03 & $FFFF) }

Song_DancingBeasts_Channel4:
  emit SpcPan, { pan = $D0 }
  emit SpcChannelVolume, { volume = $64 }
  emit SpcInstrument, { slot = $25 }
  emit SpcPitchModulationOn
  emit SpcNotes, { events = [$D1] }

Song_DancingBeasts_Phrase04:
  emit SpcLoopStart, { count = $07 }
  emit SpcOctave, { octave = $05 }
  emit SpcNotes, { events = [$91, $CD, $91, $CD, $91, $91, $91, $73, $CD, $73, $CD, $73] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0A, $CD, $0A, $CD, $0A, $0A, $0A, $28, $CD, $28, $CD, $0A] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$91, $CD, $91, $CD, $91, $91, $91, $73, $CD, $73, $CD, $73] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0A, $CD, $0A, $CD, $0A, $0A, $0A, $28, $CD, $46, $CD, $28] }
  emit SpcLoopEnd
  emit SpcNotes, { events = [$C3, $C3, $C3, $C3, $C3, $C4, $C8] }
  emit SpcJump, { target = (Song_DancingBeasts_Phrase04 & $FFFF) }

Song_DancingBeasts_Channel5:
  emit SpcPan, { pan = $30 }
  emit SpcChannelVolume, { volume = $64 }
  emit SpcInstrument, { slot = $25 }
  emit SpcPitchModulationOn
  emit SpcNotes, { events = [$D0] }

Song_DancingBeasts_Phrase05:
  emit SpcLoopStart, { count = $07 }
  emit SpcOctave, { octave = $05 }
  emit SpcNotes, { events = [$28, $CD, $28, $CD, $28, $28, $28, $0A, $CD, $0A, $CD, $0A] }
  emit SpcNotes, { events = [$55, $CD, $55, $CD, $55, $55, $55, $73, $CD, $73, $CD, $55] }
  emit SpcNotes, { events = [$28, $CD, $28, $CD, $28, $28, $28, $0A, $CD, $0A, $CD, $0A] }
  emit SpcNotes, { events = [$55, $CD, $55, $CD, $55, $55, $55, $73, $CD, $91, $CD, $73] }
  emit SpcLoopEnd
  emit SpcNotes, { events = [$C3, $C3, $C3, $C3, $C3, $C4, $C8] }
  emit SpcJump, { target = (Song_DancingBeasts_Phrase05 & $FFFF) }

Song_DancingBeasts_Channel6:
  emit SpcPan, { pan = $80 }
  emit SpcChannelVolume, { volume = $DC }
  emit SpcInstrument, { slot = $23 }
  emit SpcPitchModulationOn
  emit SpcNotes, { events = [$D0] }

Song_DancingBeasts_Phrase06:
  emit SpcLoopStart, { count = $07 }
  emit SpcNotes, { events = [$CA] }
  emit SpcOctave, { octave = $06 }
  emit SpcNotes, { events = [$28, $C8, $CD, $28, $C8, $CD, $28, $C8, $CD, $28, $C8, $CD] }
  emit SpcNotes, { events = [$28, $C8, $CD, $28, $C8, $CD, $28, $C8, $CD, $28, $CB] }
  emit SpcLoopEnd
  emit SpcLoopStart, { count = $01 }
  emit SpcNotes, { events = [$46, $CD, $46, $CD, $46, $46, $46, $46, $CD, $46, $CD, $48] }
  emit SpcNotes, { events = [$48, $46, $CD, $46, $CD, $46, $46, $46, $46, $CD, $46, $CD] }
  emit SpcNotes, { events = [$46, $46, $CD, $46, $CD, $46, $46, $46, $46, $CD, $46, $CD] }
  emit SpcNotes, { events = [$48, $48, $46, $CD, $46, $CD, $46, $46, $46, $46, $46, $46] }
  emit SpcNotes, { events = [$CB] }
  emit SpcLoopEnd
  emit SpcJump, { target = (Song_DancingBeasts_Phrase06 & $FFFF) }

Song_DancingBeasts_Channel7:
  emit SpcNotes, { events = [$D1] }

Song_DancingBeasts_Phrase07:
  emit SpcLoopStart, { count = $01 }
  emit SpcPitchModulationOn
  emit SpcPan, { pan = $80 }
  emit SpcChannelVolume, { volume = $00 }
  emit SpcInstrument, { slot = $25 }
  emit SpcOctave, { octave = $07 }
  emit SpcNotes, { events = [$0A, $CD, $0A] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$91, $CD, $91] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0A, $CD, $0A, $28, $CD, $28, $46, $CD, $46, $28, $0A] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$91, $73, $C8, $CD] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0A, $CD, $0A] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$91, $CD, $91] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0A, $CD, $0A, $28, $CD, $28, $46, $55, $46, $28, $0A] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$91, $73, $C8, $CD] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0A, $CD, $0A] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$91, $CD, $91] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0A, $CD, $0A, $28, $CD, $28, $46, $CD, $46, $28, $0A] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$91, $73, $C8, $CD] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0A, $CD, $0A] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$91, $CD, $91] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0A, $CD, $0A, $28, $CD, $28, $46, $55, $46, $28, $0A] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$91, $73, $C8, $CD] }
  emit SpcChannelVolume, { volume = $B4 }
  emit SpcInstrument, { slot = $24 }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$0A] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$91, $CD, $91, $CD, $91] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0A] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$91, $CD, $91, $CD, $91] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0A, $CD, $28, $CD, $0A, $CD] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$AF] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0A] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$AF, $91, $CD, $73] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0A] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$91, $CD, $91, $CD, $91] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0A] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$91, $CD, $91, $CD, $91] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0A, $CD, $28, $CD, $0A, $CD] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$AF] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0A] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$AF, $91, $CB] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0A] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$91, $CD, $91, $CD, $91] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0A] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$91, $CD, $91, $CD, $91] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0A, $CD, $28, $CD, $0A, $CD] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$AF] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0A] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$AF, $91, $CD, $73] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0A] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$91, $CD, $91, $CD, $91] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0A] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$91, $CD, $91, $CD, $91] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0A, $CD, $28, $CD, $0A, $CD] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$AF] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0A] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$AF, $91, $CB] }
  emit SpcLoopEnd
  emit SpcChannelVolume, { volume = $B4 }
  emit SpcInstrument, { slot = $20 }
  emit SpcPan, { pan = $60 }
  emit SpcNotes, { events = [$CB] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$A0, $CB, $A0, $CB, $A0, $CB, $A0, $CB, $A0, $CD, $CD, $A0] }
  emit SpcNotes, { events = [$CB, $A0, $CB, $A0, $CB, $A0, $CB, $A0, $CB, $A0, $CB, $A0] }
  emit SpcNotes, { events = [$CB, $A0, $CB, $A0, $CB, $A0, $CD, $A0, $A0, $CB, $A0, $CB] }
  emit SpcNotes, { events = [$A0, $CB, $A0, $CB, $A0, $CB, $A0, $CD, $CD, $A0, $CB, $A0] }
  emit SpcNotes, { events = [$CB, $A0, $CB, $A0, $CB, $A0, $CB, $A0, $CB, $A0, $CB, $A0] }
  emit SpcNotes, { events = [$CB, $A0, $CB, $A0, $CD, $CB] }
  emit SpcJump, { target = (Song_DancingBeasts_Phrase07 & $FFFF) }

Song_DancingBeasts_End:
