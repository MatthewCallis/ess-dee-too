; SONG-1C - Always Together / Together Always.
  emit SpcSongHeader, {
    payload_bytes = Song_AlwaysTogether_End - Song_AlwaysTogether - 2,
    pointer_origin = (Song_AlwaysTogether_Channel1 & $FFFF),
    channel_starts = [
      (Song_AlwaysTogether_Channel1 & $FFFF), (Song_AlwaysTogether_Channel2 & $FFFF),
      (Song_AlwaysTogether_Channel3 & $FFFF), (Song_AlwaysTogether_Channel4 & $FFFF),
      (Song_AlwaysTogether_Channel5 & $FFFF), (Song_AlwaysTogether_Channel6 & $FFFF),
      (Song_AlwaysTogether_End & $FFFF), (Song_AlwaysTogether_End & $FFFF)
    ],
    channel_end = (Song_AlwaysTogether_End & $FFFF)
  }

Song_AlwaysTogether_Channel1:
  emit SpcTempo, { tempo = $50 }
  emit SpcGlobalVolume, { volume = $82 }
  emit SpcFF88Parameter, { value = $21 }
  emit SpcPitchModulationOn

Song_AlwaysTogether_Phrase01:
  emit SpcPan, { pan = $80 }
  emit SpcLoopStart, { count = $01 }
  emit SpcOctave, { octave = $06 }
  emit SpcChannelVolume, { volume = $A0 }
  emit SpcInstrument, { slot = $20 }
  emit SpcNotes, { events = [$07, $0A] }
  emit SpcChannelVolume, { volume = $FF }
  emit SpcInstrument, { slot = $21 }
  emit SpcNotes, { events = [$8F] }
  emit SpcChannelVolume, { volume = $A0 }
  emit SpcInstrument, { slot = $20 }
  emit SpcNotes, { events = [$08, $0A, $08, $0A] }
  emit SpcChannelVolume, { volume = $FF }
  emit SpcInstrument, { slot = $21 }
  emit SpcNotes, { events = [$8F] }
  emit SpcChannelVolume, { volume = $A0 }
  emit SpcInstrument, { slot = $20 }
  emit SpcNotes, { events = [$08, $07, $0A] }
  emit SpcChannelVolume, { volume = $FF }
  emit SpcInstrument, { slot = $21 }
  emit SpcNotes, { events = [$8F] }
  emit SpcChannelVolume, { volume = $A0 }
  emit SpcInstrument, { slot = $20 }
  emit SpcNotes, { events = [$08, $0A, $08, $0A] }
  emit SpcChannelVolume, { volume = $FF }
  emit SpcInstrument, { slot = $21 }
  emit SpcNotes, { events = [$8F] }
  emit SpcChannelVolume, { volume = $A0 }
  emit SpcInstrument, { slot = $20 }
  emit SpcNotes, { events = [$08, $07, $0A] }
  emit SpcChannelVolume, { volume = $FF }
  emit SpcInstrument, { slot = $21 }
  emit SpcNotes, { events = [$8E] }
  emit SpcChannelVolume, { volume = $A0 }
  emit SpcInstrument, { slot = $20 }
  emit SpcNotes, { events = [$08, $08, $0A] }
  emit SpcChannelVolume, { volume = $FF }
  emit SpcInstrument, { slot = $21 }
  emit SpcNotes, { events = [$8F] }
  emit SpcChannelVolume, { volume = $A0 }
  emit SpcInstrument, { slot = $20 }
  emit SpcNotes, { events = [$08, $0A, $08, $0A] }
  emit SpcChannelVolume, { volume = $FF }
  emit SpcInstrument, { slot = $21 }
  emit SpcNotes, { events = [$8F] }
  emit SpcChannelVolume, { volume = $A0 }
  emit SpcInstrument, { slot = $20 }
  emit SpcNotes, { events = [$08, $0A, $08, $0A] }
  emit SpcChannelVolume, { volume = $FF }
  emit SpcInstrument, { slot = $21 }
  emit SpcNotes, { events = [$8F] }
  emit SpcChannelVolume, { volume = $A0 }
  emit SpcInstrument, { slot = $20 }
  emit SpcNotes, { events = [$08] }
  emit SpcLoopEnd
  emit SpcNotes, { events = [$07, $0A] }
  emit SpcChannelVolume, { volume = $FF }
  emit SpcInstrument, { slot = $21 }
  emit SpcNotes, { events = [$8E] }
  emit SpcChannelVolume, { volume = $A0 }
  emit SpcInstrument, { slot = $20 }
  emit SpcNotes, { events = [$08, $08, $0A] }
  emit SpcChannelVolume, { volume = $FF }
  emit SpcInstrument, { slot = $21 }
  emit SpcNotes, { events = [$8C] }
  emit SpcChannelVolume, { volume = $A0 }
  emit SpcInstrument, { slot = $20 }
  emit SpcNotes, { events = [$07, $0A] }
  emit SpcChannelVolume, { volume = $FF }
  emit SpcInstrument, { slot = $21 }
  emit SpcNotes, { events = [$8C] }
  emit SpcChannelVolume, { volume = $A0 }
  emit SpcInstrument, { slot = $20 }
  emit SpcNotes, { events = [$0A, $08, $0A] }
  emit SpcChannelVolume, { volume = $FF }
  emit SpcInstrument, { slot = $21 }
  emit SpcNotes, { events = [$8F] }
  emit SpcChannelVolume, { volume = $A0 }
  emit SpcInstrument, { slot = $20 }
  emit SpcNotes, { events = [$08, $07, $0A] }
  emit SpcChannelVolume, { volume = $FF }
  emit SpcInstrument, { slot = $21 }
  emit SpcNotes, { events = [$8E] }
  emit SpcChannelVolume, { volume = $A0 }
  emit SpcInstrument, { slot = $20 }
  emit SpcNotes, { events = [$08, $08, $0A] }
  emit SpcChannelVolume, { volume = $FF }
  emit SpcInstrument, { slot = $21 }
  emit SpcNotes, { events = [$8F] }
  emit SpcChannelVolume, { volume = $A0 }
  emit SpcInstrument, { slot = $20 }
  emit SpcNotes, { events = [$08, $0A, $08, $0A] }
  emit SpcChannelVolume, { volume = $FF }
  emit SpcInstrument, { slot = $21 }
  emit SpcNotes, { events = [$8F] }
  emit SpcChannelVolume, { volume = $A0 }
  emit SpcInstrument, { slot = $20 }
  emit SpcNotes, { events = [$08, $0A, $08, $0A] }
  emit SpcChannelVolume, { volume = $FF }
  emit SpcInstrument, { slot = $21 }
  emit SpcNotes, { events = [$91] }
  emit SpcChannelVolume, { volume = $A0 }
  emit SpcInstrument, { slot = $20 }
  emit SpcNotes, { events = [$0A, $0A, $CD, $07, $0A] }
  emit SpcChannelVolume, { volume = $FF }
  emit SpcInstrument, { slot = $21 }
  emit SpcNotes, { events = [$8E] }
  emit SpcChannelVolume, { volume = $A0 }
  emit SpcInstrument, { slot = $20 }
  emit SpcNotes, { events = [$08, $08, $0A] }
  emit SpcChannelVolume, { volume = $FF }
  emit SpcInstrument, { slot = $21 }
  emit SpcNotes, { events = [$8C] }
  emit SpcChannelVolume, { volume = $A0 }
  emit SpcInstrument, { slot = $20 }
  emit SpcNotes, { events = [$07, $0A] }
  emit SpcChannelVolume, { volume = $FF }
  emit SpcInstrument, { slot = $21 }
  emit SpcNotes, { events = [$8C] }
  emit SpcChannelVolume, { volume = $A0 }
  emit SpcInstrument, { slot = $20 }
  emit SpcNotes, { events = [$0A, $08, $0A] }
  emit SpcChannelVolume, { volume = $FF }
  emit SpcInstrument, { slot = $21 }
  emit SpcNotes, { events = [$8F] }
  emit SpcChannelVolume, { volume = $A0 }
  emit SpcInstrument, { slot = $20 }
  emit SpcNotes, { events = [$08, $07, $0A] }
  emit SpcChannelVolume, { volume = $FF }
  emit SpcInstrument, { slot = $21 }
  emit SpcNotes, { events = [$8E] }
  emit SpcChannelVolume, { volume = $A0 }
  emit SpcInstrument, { slot = $20 }
  emit SpcNotes, { events = [$08, $08, $0A] }
  emit SpcChannelVolume, { volume = $FF }
  emit SpcInstrument, { slot = $21 }
  emit SpcNotes, { events = [$8F] }
  emit SpcChannelVolume, { volume = $A0 }
  emit SpcInstrument, { slot = $20 }
  emit SpcNotes, { events = [$08, $0A, $08, $0A] }
  emit SpcChannelVolume, { volume = $FF }
  emit SpcInstrument, { slot = $21 }
  emit SpcNotes, { events = [$8F] }
  emit SpcChannelVolume, { volume = $A0 }
  emit SpcInstrument, { slot = $20 }
  emit SpcNotes, { events = [$08, $0A, $08, $0A, $0A] }
  emit SpcChannelVolume, { volume = $FF }
  emit SpcInstrument, { slot = $21 }
  emit SpcNotes, { events = [$91, $91] }
  emit SpcChannelVolume, { volume = $A0 }
  emit SpcInstrument, { slot = $20 }
  emit SpcNotes, { events = [$0C, $0C] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$A0, $CB, $A0, $A0, $CB, $A0, $A0, $CB, $A0, $A0, $CA, $A0] }
  emit SpcNotes, { events = [$CB, $A0, $A0, $CB, $A0, $CD, $A0, $CB, $A0, $CD, $A0, $CD] }
  emit SpcNotes, { events = [$A0, $CB, $A0, $A0, $CB, $A0, $A0, $CB, $A0, $A0, $CA, $A0] }
  emit SpcNotes, { events = [$CB, $A0, $A0, $CB, $A0, $CD, $A0, $CB] }
  emit SpcOctaveIncrement
  emit SpcChannelVolume, { volume = $FF }
  emit SpcInstrument, { slot = $21 }
  emit SpcNotes, { events = [$92] }
  emit SpcChannelVolume, { volume = $A0 }
  emit SpcInstrument, { slot = $20 }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$A1, $A1, $A0, $A0] }
  emit SpcJump, { target = (Song_AlwaysTogether_Phrase01 & $FFFF) }

Song_AlwaysTogether_Channel2:
  emit SpcLoopStart, { count = $02 }
  emit SpcPitchModulationOn
  emit SpcPan, { pan = $C0 }
  emit SpcChannelVolume, { volume = $F0 }
  emit SpcInstrument, { slot = $22 }
  emit SpcNotes, { events = [$CB] }
  emit SpcOctave, { octave = $05 }
  emit SpcNotes, { events = [$AF, $CA, $AF, $CA, $AF, $CA, $AF, $CD] }
  emit SpcChannelVolume, { volume = $82 }
  emit SpcInstrument, { slot = $24 }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0A, $CA, $0A, $C8, $0A, $CB, $08, $CB] }
  emit SpcChannelVolume, { volume = $F0 }
  emit SpcInstrument, { slot = $22 }
  emit SpcNotes, { events = [$CB] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$AF, $CA, $AF, $CA, $AF, $CA, $AF, $CD] }
  emit SpcChannelVolume, { volume = $82 }
  emit SpcInstrument, { slot = $24 }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0A, $CA, $0A, $C8] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$A0, $CB, $9E, $91, $CD] }
  emit SpcLoopEnd
  emit SpcChannelVolume, { volume = $F0 }
  emit SpcInstrument, { slot = $22 }
  emit SpcNotes, { events = [$CB, $AF, $CA, $AF, $CA, $AF, $CA, $AF, $CD] }
  emit SpcChannelVolume, { volume = $82 }
  emit SpcInstrument, { slot = $24 }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0A, $CA, $0A, $C8, $0A, $CB, $08, $CB] }
  emit SpcChannelVolume, { volume = $F0 }
  emit SpcInstrument, { slot = $22 }
  emit SpcNotes, { events = [$CB] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$AF, $CA, $AF, $CA, $AF, $CA, $AF, $CD] }
  emit SpcChannelVolume, { volume = $82 }
  emit SpcInstrument, { slot = $24 }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0A, $CA, $0A, $C8] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$A0, $CB, $A0, $91, $73, $55] }
  emit SpcChannelVolume, { volume = $F0 }
  emit SpcInstrument, { slot = $22 }
  emit SpcNotes, { events = [$73, $CA, $73, $CA, $73, $CA, $73, $CA, $73, $CA, $73, $C8] }
  emit SpcNotes, { events = [$73, $CB, $73, $CA, $73, $CA, $73, $CA, $73, $CA, $73, $CA] }
  emit SpcNotes, { events = [$73, $CA, $73, $C8, $73, $CB, $73, $CA] }
  emit SpcJump, { target = (Song_AlwaysTogether_Channel2 & $FFFF) }

Song_AlwaysTogether_Channel3:
  emit SpcPan, { pan = $80 }
  emit SpcChannelVolume, { volume = $78 }
  emit SpcInstrument, { slot = $23 }
  emit SpcPitchModulationOn

Song_AlwaysTogether_Phrase02:
  emit SpcLoopStart, { count = $02 }
  emit SpcOctave, { octave = $05 }
  emit SpcNotes, { events = [$55, $55, $CD, $55, $73, $73, $CD, $73, $91, $91, $CD, $91] }
  emit SpcNotes, { events = [$A0, $A0, $AF] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0A] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$55, $55, $CD, $55, $73, $73, $CD, $91, $CD, $91, $CD, $91] }
  emit SpcNotes, { events = [$A0, $91, $73, $0A, $55, $55, $CD, $55, $73, $73, $CD, $73] }
  emit SpcNotes, { events = [$91, $91, $CD, $91, $A0, $A0, $AF] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0A] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$55, $55, $CD, $55, $73, $73, $CD, $91, $CD, $91, $CD, $91] }
  emit SpcNotes, { events = [$A0, $91, $73, $0A] }
  emit SpcLoopEnd
  emit SpcNotes, { events = [$55, $55, $CD, $55, $73, $73, $CD, $73, $91, $91, $CD, $91] }
  emit SpcNotes, { events = [$A0, $A0, $AF] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0A] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$55, $55, $CD, $55, $73, $73, $CD, $91, $CD, $91, $CD, $91] }
  emit SpcNotes, { events = [$A0, $91, $73, $0A, $55, $55, $CD, $55, $73, $73, $CD, $73] }
  emit SpcNotes, { events = [$91, $91, $CD, $91, $A0, $A0, $AF] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0A] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$55, $55, $CD, $55, $73, $73, $CD, $91, $CD, $91, $CD, $91] }
  emit SpcNotes, { events = [$A0, $91, $73, $28, $0A, $C0, $CF, $0C, $C2, $D1, $0C, $C2] }
  emit SpcNotes, { events = [$D1, $0A, $C0, $CF, $0C, $C2, $D1, $0C, $C2, $D1, $0A, $C0] }
  emit SpcNotes, { events = [$CF, $0C, $C2, $D1, $0C, $C2, $D1, $0A, $C0, $CF, $0C, $C2] }
  emit SpcNotes, { events = [$D1, $0C, $C2, $D1, $0A, $C0, $CF, $0C, $C2, $D1, $0C, $C2] }
  emit SpcNotes, { events = [$D1, $0A, $C0, $CF, $0C, $C2, $D1, $0C, $C2, $CD, $D1] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0C, $C2, $CB, $D1, $0C, $C2, $CA, $D1] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$0A, $C0, $CF, $0C, $C2, $D1, $0C, $C2, $D1, $0A, $C0, $CF] }
  emit SpcNotes, { events = [$0C, $C2, $D1, $0C, $C2, $D1, $0A, $C0, $CF, $0C, $C2, $D1] }
  emit SpcNotes, { events = [$0C, $C2, $D1, $0A, $C0, $CF, $0C, $C2, $D1, $1B, $C2, $D1] }
  emit SpcNotes, { events = [$28, $C0, $CF, $2A, $C2, $D1, $2A, $C2, $D1, $28, $C0, $CF] }
  emit SpcNotes, { events = [$2A, $C2, $D1, $2A, $C2, $CD, $D1] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$2A, $C2, $CB, $D1, $2A, $C2, $CA, $D1] }
  emit SpcJump, { target = (Song_AlwaysTogether_Phrase02 & $FFFF) }

Song_AlwaysTogether_Channel4:
  emit SpcPan, { pan = $C0 }
  emit SpcChannelVolume, { volume = $78 }
  emit SpcInstrument, { slot = $24 }
  emit SpcPitchModulationOn
  emit SpcNotes, { events = [$C3] }
  emit SpcOctave, { octave = $05 }
  emit SpcNotes, { events = [$73, $55, $0A, $55, $73, $55, $0A, $55, $CD, $73, $CD, $55] }
  emit SpcNotes, { events = [$71, $55, $CD, $C3, $73, $55, $0A, $55, $73, $55, $0A, $55] }
  emit SpcNotes, { events = [$CD, $55, $CD, $0A, $53, $55, $CD, $C3, $73, $55, $0A, $55] }
  emit SpcNotes, { events = [$73, $55, $0A, $55, $CD, $73, $CD, $55, $71, $55, $CD, $C3] }
  emit SpcNotes, { events = [$73, $55, $0A, $55, $73, $55, $0A, $55, $CD, $55, $CD, $0A] }
  emit SpcNotes, { events = [$53, $55, $CD] }
  emit SpcChannelVolume, { volume = $73 }
  emit SpcInstrument, { slot = $26 }
  emit SpcVibrato, { parameters = [$0F, $0F, $C4] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$01, $28, $0A, $26] }
  emit SpcChannelVolume, { volume = $78 }
  emit SpcInstrument, { slot = $24 }
  emit SpcVibratoOff
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$73, $55, $0A, $55, $73, $55, $0A, $55, $CD, $73, $CD, $55] }
  emit SpcNotes, { events = [$71, $55, $CD] }
  emit SpcChannelVolume, { volume = $73 }
  emit SpcInstrument, { slot = $26 }
  emit SpcVibrato, { parameters = [$0F, $0F, $C4] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$01] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$73, $55, $71] }
  emit SpcChannelVolume, { volume = $78 }
  emit SpcInstrument, { slot = $24 }
  emit SpcVibratoOff
  emit SpcNotes, { events = [$73, $55, $0A, $55, $73, $55, $0A, $55, $CD, $55, $CD, $0A] }
  emit SpcNotes, { events = [$53, $55, $CD] }
  emit SpcChannelVolume, { volume = $73 }
  emit SpcInstrument, { slot = $26 }
  emit SpcVibrato, { parameters = [$0F, $0F, $C4] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$01, $28, $0A, $26] }
  emit SpcChannelVolume, { volume = $78 }
  emit SpcInstrument, { slot = $24 }
  emit SpcVibratoOff
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$73, $55, $0A, $55, $73, $55, $0A, $55, $CD, $73, $CD, $55] }
  emit SpcNotes, { events = [$71, $55, $CD] }
  emit SpcChannelVolume, { volume = $73 }
  emit SpcInstrument, { slot = $26 }
  emit SpcVibrato, { parameters = [$0F, $0F, $C4] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$01] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$73, $55, $71] }
  emit SpcChannelVolume, { volume = $78 }
  emit SpcInstrument, { slot = $24 }
  emit SpcVibratoOff
  emit SpcNotes, { events = [$73, $55, $0A, $55, $73, $55, $0A, $55, $CD, $55, $CD, $0A] }
  emit SpcNotes, { events = [$53, $CB, $73, $0A] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$A0] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0A, $73, $0A] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$A0] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0A, $CD, $91, $A0, $91, $73, $CB, $0A, $73, $0A] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$A0] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0A, $73, $0A] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$A0] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0A, $CD] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0A, $CB, $0A, $CA] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$73, $0A] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$A0] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0A, $73, $0A] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$A0] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0A, $CD, $91, $A0, $91, $73, $CB, $19, $91, $28, $0A, $28] }
  emit SpcNotes, { events = [$91, $28, $0A, $28, $CD] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$28, $CB, $28, $CA] }
  emit SpcJump, { target = (Song_AlwaysTogether_Channel4 & $FFFF) }

Song_AlwaysTogether_Channel5:
  emit SpcLoopStart, { count = $03 }
  emit SpcPan, { pan = $40 }
  emit SpcChannelVolume, { volume = $87 }
  emit SpcInstrument, { slot = $25 }
  emit SpcPitchModulationOn
  emit SpcOctave, { octave = $06 }
  emit SpcNotes, { events = [$73, $91, $CD, $91, $A0, $91, $73, $55, $0A, $CD, $28, $55] }
  emit SpcNotes, { events = [$CD, $55, $46, $CD] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$91, $91, $CD, $91, $A0, $A0, $CD, $A0] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0A, $0A, $CD, $0A, $28, $28, $CD, $28, $73, $91, $CD, $91] }
  emit SpcNotes, { events = [$A0, $91, $73, $55, $0A, $CD, $28, $55, $CD, $55, $73, $CD] }
  emit SpcNotes, { events = [$55, $55, $CD, $55, $28, $28, $CD, $28, $73, $73, $CD, $73] }
  emit SpcNotes, { events = [$0A, $0A, $46, $46] }
  emit SpcLoopEnd
  emit SpcNotes, { events = [$0A, $0A, $CD, $0A, $0A, $CD, $0A, $0A, $CD, $0A, $CD, $0A] }
  emit SpcNotes, { events = [$0A, $CB, $0A, $0A, $0A, $CD, $0A, $0A, $CD, $0A, $0A, $CD] }
  emit SpcNotes, { events = [$0A, $CB, $0A, $CA, $0A, $0A, $CD, $0A, $0A, $CD, $0A, $0A] }
  emit SpcNotes, { events = [$CD, $0A, $CD, $0A, $0A, $CB, $19, $28, $28, $CD, $28, $28] }
  emit SpcNotes, { events = [$CD, $28, $28, $CD, $28, $CB, $28, $CA] }
  emit SpcJump, { target = (Song_AlwaysTogether_Channel5 & $FFFF) }

Song_AlwaysTogether_Channel6:
  emit SpcLoopStart, { count = $03 }
  emit SpcPan, { pan = $40 }
  emit SpcChannelVolume, { volume = $87 }
  emit SpcInstrument, { slot = $25 }
  emit SpcPitchModulationOn
  emit SpcOctave, { octave = $06 }
  emit SpcNotes, { events = [$46, $55, $CD, $55, $73, $55, $46, $0A] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$91, $CD, $A0] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$28, $CD, $28, $0A, $CD] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$55, $55, $CD, $55, $73, $73, $CD, $73, $91, $91, $CD, $91] }
  emit SpcNotes, { events = [$A0, $A0, $CD, $A0] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$46, $55, $CD, $55, $73, $55, $46, $0A] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$91, $CD, $AF] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$28, $CD, $28, $46, $CD, $0A, $0A, $CD, $0A] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$A0, $A0, $CD, $A0] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$46, $46, $CD, $46] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$73, $73, $73, $73] }
  emit SpcLoopEnd
  emit SpcChannelVolume, { volume = $41 }
  emit SpcInstrument, { slot = $27 }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$73, $0A] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$A0] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0A, $73, $0A] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$A0] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0A, $CD, $91, $A0, $91, $73, $CB, $0A, $73, $0A] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$A0] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0A, $73, $0A] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$A0] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0A, $CD] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0A, $CB, $0A, $CA] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$73, $0A] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$A0] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0A, $73, $0A] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$A0] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0A, $CD, $91, $A0, $91, $73, $CB, $19, $91, $28, $0A, $28] }
  emit SpcNotes, { events = [$91, $28, $0A, $28, $CD] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$28, $CB, $28, $CA] }
  emit SpcJump, { target = (Song_AlwaysTogether_Channel6 & $FFFF) }

Song_AlwaysTogether_End:
