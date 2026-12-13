; SONG-20 - A Curious Happening.
  emit SpcSongHeader, {
    payload_bytes = Song_ACuriousHappening_End - Song_ACuriousHappening - 2,
    pointer_origin = (Song_ACuriousHappening_Channel1 & $FFFF),
    channel_starts = [
      (Song_ACuriousHappening_Channel1 & $FFFF), (Song_ACuriousHappening_Channel2 & $FFFF),
      (Song_ACuriousHappening_Channel3 & $FFFF), (Song_ACuriousHappening_Channel4 & $FFFF),
      (Song_ACuriousHappening_Channel5 & $FFFF), (Song_ACuriousHappening_Channel6 & $FFFF),
      (Song_ACuriousHappening_Channel7 & $FFFF), (Song_ACuriousHappening_Channel8 & $FFFF)
    ],
    channel_end = (Song_ACuriousHappening_End & $FFFF)
  }

Song_ACuriousHappening_Channel1:
  emit SpcGlobalVolume, { volume = $91 }
  emit SpcFF88Parameter, { value = $21 }

Song_ACuriousHappening_Phrase01:
  emit SpcTempo, { tempo = $55 }
  emit SpcPan, { pan = $80 }
  emit SpcPitchModulationOn
  emit SpcLoopStart, { count = $01 }
  emit SpcOctave, { octave = $05 }
  emit SpcChannelVolume, { volume = $A0 }
  emit SpcInstrument, { slot = $20 }
  emit SpcNotes, { events = [$72, $74, $71] }
  emit SpcOctaveIncrement
  emit SpcChannelVolume, { volume = $FF }
  emit SpcInstrument, { slot = $21 }
  emit SpcNotes, { events = [$71] }
  emit SpcOctaveDecrement
  emit SpcChannelVolume, { volume = $A0 }
  emit SpcInstrument, { slot = $20 }
  emit SpcNotes, { events = [$71, $71, $71] }
  emit SpcOctaveIncrement
  emit SpcChannelVolume, { volume = $FF }
  emit SpcInstrument, { slot = $21 }
  emit SpcNotes, { events = [$72] }
  emit SpcOctaveDecrement
  emit SpcChannelVolume, { volume = $A0 }
  emit SpcInstrument, { slot = $20 }
  emit SpcNotes, { events = [$71, $74, $72, $74, $71] }
  emit SpcOctaveIncrement
  emit SpcChannelVolume, { volume = $FF }
  emit SpcInstrument, { slot = $21 }
  emit SpcNotes, { events = [$71] }
  emit SpcOctaveDecrement
  emit SpcChannelVolume, { volume = $A0 }
  emit SpcInstrument, { slot = $20 }
  emit SpcNotes, { events = [$71, $71, $71] }
  emit SpcOctaveIncrement
  emit SpcChannelVolume, { volume = $FF }
  emit SpcInstrument, { slot = $21 }
  emit SpcNotes, { events = [$72] }
  emit SpcOctaveDecrement
  emit SpcChannelVolume, { volume = $A0 }
  emit SpcInstrument, { slot = $20 }
  emit SpcNotes, { events = [$6F, $72, $74, $71] }
  emit SpcOctaveIncrement
  emit SpcChannelVolume, { volume = $FF }
  emit SpcInstrument, { slot = $21 }
  emit SpcNotes, { events = [$71] }
  emit SpcOctaveDecrement
  emit SpcChannelVolume, { volume = $A0 }
  emit SpcInstrument, { slot = $20 }
  emit SpcNotes, { events = [$71, $71, $71] }
  emit SpcOctaveIncrement
  emit SpcChannelVolume, { volume = $FF }
  emit SpcInstrument, { slot = $21 }
  emit SpcNotes, { events = [$72] }
  emit SpcOctaveDecrement
  emit SpcChannelVolume, { volume = $A0 }
  emit SpcInstrument, { slot = $20 }
  emit SpcNotes, { events = [$71, $74, $72, $74, $71] }
  emit SpcOctaveIncrement
  emit SpcChannelVolume, { volume = $FF }
  emit SpcInstrument, { slot = $21 }
  emit SpcNotes, { events = [$71] }
  emit SpcOctaveDecrement
  emit SpcChannelVolume, { volume = $A0 }
  emit SpcInstrument, { slot = $20 }
  emit SpcNotes, { events = [$71, $71, $71, $70, $C1, $74, $72, $74, $71] }
  emit SpcOctaveIncrement
  emit SpcChannelVolume, { volume = $FF }
  emit SpcInstrument, { slot = $21 }
  emit SpcNotes, { events = [$71] }
  emit SpcOctaveDecrement
  emit SpcChannelVolume, { volume = $A0 }
  emit SpcInstrument, { slot = $20 }
  emit SpcNotes, { events = [$71, $71, $71] }
  emit SpcOctaveIncrement
  emit SpcChannelVolume, { volume = $FF }
  emit SpcInstrument, { slot = $21 }
  emit SpcNotes, { events = [$72] }
  emit SpcOctaveDecrement
  emit SpcChannelVolume, { volume = $A0 }
  emit SpcInstrument, { slot = $20 }
  emit SpcNotes, { events = [$71, $74, $72, $74, $71] }
  emit SpcOctaveIncrement
  emit SpcChannelVolume, { volume = $FF }
  emit SpcInstrument, { slot = $21 }
  emit SpcNotes, { events = [$71] }
  emit SpcOctaveDecrement
  emit SpcChannelVolume, { volume = $A0 }
  emit SpcInstrument, { slot = $20 }
  emit SpcNotes, { events = [$71, $71, $71] }
  emit SpcOctaveIncrement
  emit SpcChannelVolume, { volume = $FF }
  emit SpcInstrument, { slot = $21 }
  emit SpcNotes, { events = [$70, $C1, $74] }
  emit SpcOctaveDecrement
  emit SpcChannelVolume, { volume = $A0 }
  emit SpcInstrument, { slot = $20 }
  emit SpcNotes, { events = [$72, $74, $71] }
  emit SpcOctaveIncrement
  emit SpcChannelVolume, { volume = $FF }
  emit SpcInstrument, { slot = $21 }
  emit SpcNotes, { events = [$71] }
  emit SpcOctaveDecrement
  emit SpcChannelVolume, { volume = $A0 }
  emit SpcInstrument, { slot = $20 }
  emit SpcNotes, { events = [$71, $71, $71] }
  emit SpcOctaveIncrement
  emit SpcChannelVolume, { volume = $FF }
  emit SpcInstrument, { slot = $21 }
  emit SpcNotes, { events = [$72] }
  emit SpcOctaveDecrement
  emit SpcChannelVolume, { volume = $A0 }
  emit SpcInstrument, { slot = $20 }
  emit SpcNotes, { events = [$71, $74, $72, $74, $71] }
  emit SpcOctaveIncrement
  emit SpcChannelVolume, { volume = $FF }
  emit SpcInstrument, { slot = $21 }
  emit SpcNotes, { events = [$71] }
  emit SpcOctaveDecrement
  emit SpcChannelVolume, { volume = $A0 }
  emit SpcInstrument, { slot = $20 }
  emit SpcNotes, { events = [$71, $74] }
  emit SpcOctaveIncrement
  emit SpcChannelVolume, { volume = $FF }
  emit SpcInstrument, { slot = $21 }
  emit SpcNotes, { events = [$74, $74, $74, $74, $74] }
  emit SpcOctaveDecrement
  emit SpcChannelVolume, { volume = $A0 }
  emit SpcInstrument, { slot = $20 }
  emit SpcNotes, { events = [$74, $CA, $D0] }
  emit SpcLoopEnd
  emit SpcNotes, { events = [$74, $C9, $74, $CB, $74, $C5, $CC, $74, $C9, $74, $CB, $74] }
  emit SpcNotes, { events = [$C5, $CC, $74, $C9, $74, $CB, $74, $C5, $CC, $74, $C9, $74] }
  emit SpcNotes, { events = [$CB, $74, $CA, $D0, $74, $74, $74, $74, $CE, $CE, $CE, $CE] }
  emit SpcNotes, { events = [$CE] }
  emit SpcJump, { target = (Song_ACuriousHappening_Phrase01 & $FFFF) }

Song_ACuriousHappening_Channel2:
  emit SpcPan, { pan = $80 }
  emit SpcChannelVolume, { volume = $96 }
  emit SpcPitchModulationOn

Song_ACuriousHappening_Phrase02:
  emit SpcLoopStart, { count = $01 }
  emit SpcOctave, { octave = $06 }
  emit SpcInstrument, { slot = $22 }
  emit SpcNotes, { events = [$74, $CE, $74] }
  emit SpcInstrument, { slot = $23 }
  emit SpcNotes, { events = [$74, $CE, $74] }
  emit SpcInstrument, { slot = $22 }
  emit SpcNotes, { events = [$74, $CE, $74] }
  emit SpcInstrument, { slot = $23 }
  emit SpcNotes, { events = [$74, $CE, $74] }
  emit SpcInstrument, { slot = $22 }
  emit SpcNotes, { events = [$74, $CE, $74] }
  emit SpcInstrument, { slot = $23 }
  emit SpcNotes, { events = [$74, $CE, $74] }
  emit SpcInstrument, { slot = $22 }
  emit SpcNotes, { events = [$74, $CE, $74] }
  emit SpcInstrument, { slot = $23 }
  emit SpcNotes, { events = [$74, $CE, $74] }
  emit SpcInstrument, { slot = $22 }
  emit SpcNotes, { events = [$74, $CE, $74] }
  emit SpcInstrument, { slot = $23 }
  emit SpcNotes, { events = [$74, $CE, $74] }
  emit SpcInstrument, { slot = $22 }
  emit SpcNotes, { events = [$74, $CE, $74] }
  emit SpcInstrument, { slot = $23 }
  emit SpcNotes, { events = [$74, $CE, $74] }
  emit SpcInstrument, { slot = $22 }
  emit SpcNotes, { events = [$74, $74, $74, $74, $74, $74] }
  emit SpcInstrument, { slot = $23 }
  emit SpcNotes, { events = [$74, $CC, $74, $CC] }
  emit SpcInstrument, { slot = $22 }
  emit SpcNotes, { events = [$74, $CE, $74] }
  emit SpcInstrument, { slot = $23 }
  emit SpcNotes, { events = [$74, $CE, $74] }
  emit SpcInstrument, { slot = $22 }
  emit SpcNotes, { events = [$74, $CE, $74] }
  emit SpcInstrument, { slot = $23 }
  emit SpcNotes, { events = [$74, $CE, $74] }
  emit SpcInstrument, { slot = $22 }
  emit SpcNotes, { events = [$74, $CE, $74] }
  emit SpcInstrument, { slot = $23 }
  emit SpcNotes, { events = [$74, $CE, $74] }
  emit SpcInstrument, { slot = $22 }
  emit SpcNotes, { events = [$74, $CE, $74] }
  emit SpcInstrument, { slot = $23 }
  emit SpcNotes, { events = [$74, $CE, $74] }
  emit SpcInstrument, { slot = $22 }
  emit SpcNotes, { events = [$74, $CE, $74] }
  emit SpcInstrument, { slot = $23 }
  emit SpcNotes, { events = [$74, $CE, $74] }
  emit SpcInstrument, { slot = $22 }
  emit SpcNotes, { events = [$74, $CE, $74] }
  emit SpcInstrument, { slot = $23 }
  emit SpcNotes, { events = [$74, $CE, $74] }
  emit SpcInstrument, { slot = $22 }
  emit SpcNotes, { events = [$74, $74, $74] }
  emit SpcInstrument, { slot = $23 }
  emit SpcNotes, { events = [$74] }
  emit SpcInstrument, { slot = $22 }
  emit SpcNotes, { events = [$74, $74, $74, $CE, $74] }
  emit SpcInstrument, { slot = $23 }
  emit SpcNotes, { events = [$74, $74, $74] }
  emit SpcInstrument, { slot = $22 }
  emit SpcNotes, { events = [$74, $CE, $74] }
  emit SpcInstrument, { slot = $23 }
  emit SpcNotes, { events = [$74, $CE, $74] }
  emit SpcInstrument, { slot = $22 }
  emit SpcNotes, { events = [$74, $CE, $74] }
  emit SpcInstrument, { slot = $23 }
  emit SpcNotes, { events = [$74, $CE, $74] }
  emit SpcInstrument, { slot = $22 }
  emit SpcNotes, { events = [$74, $CE, $74] }
  emit SpcInstrument, { slot = $23 }
  emit SpcNotes, { events = [$74, $CE, $74] }
  emit SpcInstrument, { slot = $22 }
  emit SpcNotes, { events = [$74, $CE, $74] }
  emit SpcInstrument, { slot = $23 }
  emit SpcNotes, { events = [$74, $CE, $74] }
  emit SpcInstrument, { slot = $22 }
  emit SpcNotes, { events = [$74, $CE, $74] }
  emit SpcInstrument, { slot = $23 }
  emit SpcNotes, { events = [$74, $CE, $74] }
  emit SpcInstrument, { slot = $22 }
  emit SpcNotes, { events = [$74, $CE, $74] }
  emit SpcInstrument, { slot = $23 }
  emit SpcNotes, { events = [$74, $CE, $74] }
  emit SpcInstrument, { slot = $22 }
  emit SpcNotes, { events = [$74, $CE, $74] }
  emit SpcInstrument, { slot = $23 }
  emit SpcNotes, { events = [$74, $CE, $74] }
  emit SpcInstrument, { slot = $22 }
  emit SpcNotes, { events = [$74, $74, $74] }
  emit SpcInstrument, { slot = $23 }
  emit SpcNotes, { events = [$74] }
  emit SpcInstrument, { slot = $22 }
  emit SpcNotes, { events = [$74, $CE, $74, $CE, $74] }
  emit SpcInstrument, { slot = $23 }
  emit SpcNotes, { events = [$74, $CE, $74] }
  emit SpcInstrument, { slot = $22 }
  emit SpcNotes, { events = [$74, $CE, $74] }
  emit SpcInstrument, { slot = $23 }
  emit SpcNotes, { events = [$74, $CE, $74] }
  emit SpcInstrument, { slot = $22 }
  emit SpcNotes, { events = [$74, $CE, $74] }
  emit SpcInstrument, { slot = $23 }
  emit SpcNotes, { events = [$74, $CE, $74] }
  emit SpcInstrument, { slot = $22 }
  emit SpcNotes, { events = [$74, $CE, $74] }
  emit SpcInstrument, { slot = $23 }
  emit SpcNotes, { events = [$74] }
  emit SpcInstrument, { slot = $22 }
  emit SpcNotes, { events = [$74, $74, $74, $CE, $74] }
  emit SpcInstrument, { slot = $23 }
  emit SpcNotes, { events = [$74, $CE, $74] }
  emit SpcInstrument, { slot = $22 }
  emit SpcNotes, { events = [$74, $CE, $74] }
  emit SpcInstrument, { slot = $23 }
  emit SpcNotes, { events = [$74, $CE, $74] }
  emit SpcInstrument, { slot = $22 }
  emit SpcNotes, { events = [$74] }
  emit SpcInstrument, { slot = $23 }
  emit SpcNotes, { events = [$74, $74, $74, $74, $74, $74, $CA, $D0] }
  emit SpcLoopEnd
  emit SpcInstrument, { slot = $22 }
  emit SpcNotes, { events = [$74, $CE, $74, $74, $CE, $74] }
  emit SpcInstrument, { slot = $23 }
  emit SpcNotes, { events = [$72] }
  emit SpcInstrument, { slot = $22 }
  emit SpcNotes, { events = [$74, $74, $CE, $74, $74, $CE, $74, $74, $CE, $74] }
  emit SpcInstrument, { slot = $23 }
  emit SpcNotes, { events = [$74] }
  emit SpcInstrument, { slot = $22 }
  emit SpcNotes, { events = [$74, $74, $74, $CE, $74, $74, $CE, $74, $74, $CE, $74] }
  emit SpcInstrument, { slot = $23 }
  emit SpcNotes, { events = [$72] }
  emit SpcInstrument, { slot = $22 }
  emit SpcNotes, { events = [$74, $74, $CE, $74, $74, $CE, $74, $74, $CE, $74] }
  emit SpcInstrument, { slot = $23 }
  emit SpcNotes, { events = [$74] }
  emit SpcInstrument, { slot = $22 }
  emit SpcNotes, { events = [$74, $74, $74, $CE, $74, $74, $CE, $74, $74, $CE, $74] }
  emit SpcInstrument, { slot = $23 }
  emit SpcNotes, { events = [$72] }
  emit SpcInstrument, { slot = $22 }
  emit SpcNotes, { events = [$74, $74, $CE, $74, $74, $CE, $74, $74, $CE, $74] }
  emit SpcInstrument, { slot = $23 }
  emit SpcNotes, { events = [$74] }
  emit SpcInstrument, { slot = $22 }
  emit SpcNotes, { events = [$74, $74, $74, $CE, $74, $74, $CE, $74, $74, $CE, $74] }
  emit SpcInstrument, { slot = $23 }
  emit SpcNotes, { events = [$72] }
  emit SpcInstrument, { slot = $22 }
  emit SpcNotes, { events = [$74, $74, $CE, $74, $74, $74, $74, $74, $CE, $74] }
  emit SpcInstrument, { slot = $23 }
  emit SpcNotes, { events = [$74, $74, $74, $71] }
  emit SpcJump, { target = (Song_ACuriousHappening_Phrase02 & $FFFF) }

Song_ACuriousHappening_Channel3:
  emit SpcPan, { pan = $70 }
  emit SpcChannelVolume, { volume = $82 }
  emit SpcInstrument, { slot = $24 }
  emit SpcPitchModulationOn
  emit SpcLoopStart, { count = $01 }
  emit SpcOctave, { octave = $05 }
  emit SpcNotes, { events = [$73, $CD, $64, $CD, $73, $CD, $0A, $CD, $37, $CD, $0A, $CD] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$AF, $CD] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0A, $CD, $CB] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$64, $CD, $73, $CA, $AF, $CD] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0A, $CD, $37, $CD, $0A, $CD, $73, $CD, $64, $CD, $73, $CD] }
  emit SpcNotes, { events = [$0A, $CD, $37, $CD, $0A, $CD] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$AF, $CD] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0A, $CD, $C3, $73, $CD, $64, $CD, $73, $CD, $0A, $CD, $37] }
  emit SpcNotes, { events = [$CD, $0A, $CD] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$AF, $CD] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0A, $CD, $C5] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$64, $CD, $73, $CD, $AF, $CA] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$73, $CD, $64, $CD, $73, $CD, $0A, $CA, $37, $CD, $0A, $CD] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$AF, $CD] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0A, $C7, $CD, $AF, $CD, $AF, $CD, $AF, $CA] }
  emit SpcLoopEnd
  emit SpcPan, { pan = $90 }
  emit SpcChannelVolume, { volume = $5A }
  emit SpcInstrument, { slot = $27 }
  emit SpcADSRSustainRate, { value = $14 }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$07, $C1, $06, $05, $08, $09, $08, $0B, $07, $C1, $06, $05] }
  emit SpcNotes, { events = [$08, $08, $CB, $07, $C1, $06, $05, $08, $09, $08, $0B, $07] }
  emit SpcNotes, { events = [$C1, $06, $05, $08, $08, $CB] }
  emit SpcJump, { target = (Song_ACuriousHappening_Channel3 & $FFFF) }

Song_ACuriousHappening_Channel4:
  emit SpcPan, { pan = $90 }
  emit SpcChannelVolume, { volume = $78 }
  emit SpcInstrument, { slot = $26 }
  emit SpcPitchModulationOn
  emit SpcVibrato, { parameters = [$0A, $0E, $C5] }
  emit SpcNotes, { events = [$C3, $C3, $C3, $C3, $C3, $C3, $C3, $C3] }
  emit SpcOctave, { octave = $05 }
  emit SpcNotes, { events = [$36, $CE, $63, $CE, $72, $CE, $63, $CE, $6E, $36, $0B] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$9F, $74, $9E] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0B, $C4, $CC, $36, $CE, $63, $CE, $72, $CE, $63, $CE, $70] }
  emit SpcNotes, { events = [$C1] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0B] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$36, $0B] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$9F, $74, $9E] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0B, $C4, $CC] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0B] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$74, $A1, $56, $74, $38, $0B] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$B0] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$65, $74, $65, $0B, $35, $53, $71, $9E, $54, $67, $76] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$08] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$74, $65, $A1, $38, $0B] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$A1, $71, $9E] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0B, $CC, $35, $0B, $CA, $D0, $36, $47, $54, $65, $71, $9E] }
  emit SpcNotes, { events = [$74, $CE, $56, $36, $0B, $35, $35, $0B, $CE] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$A1, $56, $CE, $65, $71, $9E] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0B, $CA, $D0] }
  emit SpcPan, { pan = $88 }
  emit SpcChannelVolume, { volume = $5A }
  emit SpcInstrument, { slot = $27 }
  emit SpcVibratoOff
  emit SpcADSRSustainRate, { value = $14 }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$C5, $CB] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$08, $09, $08, $0B, $C5, $CB, $08, $08, $CB, $C5, $CB, $08] }
  emit SpcNotes, { events = [$09, $08, $0B, $C5, $CB, $08, $08, $CB] }
  emit SpcJump, { target = (Song_ACuriousHappening_Channel4 & $FFFF) }

Song_ACuriousHappening_Channel5:
  emit SpcPan, { pan = $30 }
  emit SpcChannelVolume, { volume = $5A }
  emit SpcInstrument, { slot = $25 }
  emit SpcPitchModulationOn
  emit SpcLoopStart, { count = $01 }
  emit SpcOctave, { octave = $05 }
  emit SpcNotes, { events = [$08, $0B, $C9, $0B, $CB, $0B, $C9, $0B, $CC, $0B, $CC, $38] }
  emit SpcNotes, { events = [$BC, $38, $C9, $38, $CB, $38, $C9, $38, $CA, $D0, $0B, $BC] }
  emit SpcNotes, { events = [$0B, $C9, $0B, $CB, $0B, $C9, $0B, $CC, $0B, $CC, $38, $BC] }
  emit SpcNotes, { events = [$38, $C9, $38, $CB, $38, $CA, $D0] }
  emit SpcOctaveIncrement
  emit SpcOctaveIncrement
  emit SpcChannelVolume, { volume = $82 }
  emit SpcInstrument, { slot = $28 }
  emit SpcNotes, { events = [$34, $C1] }
  emit SpcOctaveDecrement
  emit SpcOctaveDecrement
  emit SpcChannelVolume, { volume = $69 }
  emit SpcInstrument, { slot = $25 }
  emit SpcNotes, { events = [$0B, $BC, $0B, $C9, $0B, $CB, $0B, $C9, $0B, $CA, $D0, $38] }
  emit SpcNotes, { events = [$BC, $38, $C9, $38, $CB, $38, $C7, $CE, $0B, $BC, $0B, $C9] }
  emit SpcNotes, { events = [$0B, $CB, $0B, $C9, $0B, $CC, $0B, $CC, $38, $BC, $38, $C9] }
  emit SpcNotes, { events = [$38, $CB, $38, $C7, $CC] }
  emit SpcLoopEnd
  emit SpcPan, { pan = $80 }
  emit SpcChannelVolume, { volume = $5A }
  emit SpcInstrument, { slot = $27 }
  emit SpcADSRSustainRate, { value = $14 }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$07, $C1, $06, $05, $C7, $07, $C1, $06, $05, $C7, $07, $C1] }
  emit SpcNotes, { events = [$06, $05, $C7, $07, $C1, $06, $05, $C8, $CB] }
  emit SpcJump, { target = (Song_ACuriousHappening_Channel5 & $FFFF) }

Song_ACuriousHappening_Channel6:
  emit SpcPan, { pan = $50 }
  emit SpcChannelVolume, { volume = $5A }
  emit SpcInstrument, { slot = $25 }
  emit SpcPitchModulationOn
  emit SpcLoopStart, { count = $01 }
  emit SpcOctave, { octave = $04 }
  emit SpcNotes, { events = [$8F, $92, $C9, $92, $CB, $92, $C9, $92, $CC, $92, $CC] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0B, $BC, $0B, $C9, $0B, $CB, $0B, $C9, $0B, $CA, $D0] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$92, $BC, $92, $C9, $92, $CB, $92, $C9, $92, $CC, $92, $CC] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0B, $BC, $0B, $C9, $0B, $CB, $0B, $CA, $D0] }
  emit SpcChannelVolume, { volume = $82 }
  emit SpcInstrument, { slot = $28 }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$07, $C1] }
  emit SpcOctaveDecrement
  emit SpcOctaveDecrement
  emit SpcChannelVolume, { volume = $69 }
  emit SpcInstrument, { slot = $25 }
  emit SpcNotes, { events = [$92, $BC, $92, $C9, $92, $CB, $92, $C9, $92, $CA, $D0] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0B, $BC, $0B, $C9, $0B, $CB, $0B, $C7, $CE] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$92, $BC, $92, $C9, $92, $CB, $92, $C9, $92, $CC, $92, $CC] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0B, $BC, $0B, $C9, $0B, $CB, $0B, $C7, $CC] }
  emit SpcLoopEnd
  emit SpcPan, { pan = $78 }
  emit SpcChannelVolume, { volume = $5A }
  emit SpcInstrument, { slot = $27 }
  emit SpcADSRSustainRate, { value = $14 }
  emit SpcNotes, { events = [$70, $C1, $6F, $6E, $C7, $70, $C1, $6F, $6E, $C7, $70, $C1] }
  emit SpcNotes, { events = [$6F, $6E, $C7, $70, $C1, $6F, $6E, $C8, $CB] }
  emit SpcJump, { target = (Song_ACuriousHappening_Channel6 & $FFFF) }

Song_ACuriousHappening_Channel7:
  emit SpcPan, { pan = $B0 }
  emit SpcChannelVolume, { volume = $5A }
  emit SpcInstrument, { slot = $25 }
  emit SpcPitchModulationOn
  emit SpcLoopStart, { count = $01 }
  emit SpcOctave, { octave = $04 }
  emit SpcNotes, { events = [$71, $74, $C9, $74, $CB, $74, $C9, $74, $CC, $74, $CC, $A1] }
  emit SpcNotes, { events = [$BC, $A1, $C9, $A1, $CB, $A1, $C9, $A1, $CA, $D0, $74, $BC] }
  emit SpcNotes, { events = [$74, $C9, $74, $CB, $74, $C9, $74, $CC, $74, $CC, $A1, $BC] }
  emit SpcNotes, { events = [$A1, $C9, $A1, $CB, $A1, $CA, $D0] }
  emit SpcOctaveIncrement
  emit SpcChannelVolume, { volume = $82 }
  emit SpcInstrument, { slot = $28 }
  emit SpcNotes, { events = [$70, $C1] }
  emit SpcOctaveDecrement
  emit SpcChannelVolume, { volume = $69 }
  emit SpcInstrument, { slot = $25 }
  emit SpcNotes, { events = [$74, $BC, $74, $C9, $74, $CB, $74, $C9, $74, $CA, $D0, $A1] }
  emit SpcNotes, { events = [$BC, $A1, $C9, $A1, $CB, $A1, $C7, $CE, $74, $BC, $74, $C9] }
  emit SpcNotes, { events = [$74, $CB, $74, $C9, $74, $CC, $74, $CC, $A1, $BC, $A1, $C9] }
  emit SpcNotes, { events = [$A1, $CB, $A1, $C7, $CC] }
  emit SpcLoopEnd
  emit SpcPan, { pan = $70 }
  emit SpcChannelVolume, { volume = $5A }
  emit SpcInstrument, { slot = $27 }
  emit SpcADSRSustainRate, { value = $14 }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$61, $C1, $60, $5F, $C7, $61, $C1, $60, $5F, $C7, $61, $C1] }
  emit SpcNotes, { events = [$60, $5F, $C7, $61, $C1, $60, $5F, $C8, $CB] }
  emit SpcJump, { target = (Song_ACuriousHappening_Channel7 & $FFFF) }

Song_ACuriousHappening_Channel8:
  emit SpcPan, { pan = $D0 }
  emit SpcChannelVolume, { volume = $5A }
  emit SpcInstrument, { slot = $25 }
  emit SpcPitchModulationOn
  emit SpcLoopStart, { count = $01 }
  emit SpcOctave, { octave = $04 }
  emit SpcNotes, { events = [$35, $38, $C9, $38, $CB, $38, $C9, $38, $CC, $38, $CC, $65] }
  emit SpcNotes, { events = [$BC, $65, $C9, $65, $CB, $65, $C9, $65, $CA, $D0, $38, $BC] }
  emit SpcNotes, { events = [$38, $C9, $38, $CB, $38, $C9, $38, $CC, $38, $CC, $65, $BC] }
  emit SpcNotes, { events = [$65, $C9, $65, $CB, $65, $CA, $D0] }
  emit SpcOctaveIncrement
  emit SpcChannelVolume, { volume = $82 }
  emit SpcInstrument, { slot = $28 }
  emit SpcNotes, { events = [$61, $C1] }
  emit SpcOctaveDecrement
  emit SpcChannelVolume, { volume = $69 }
  emit SpcInstrument, { slot = $25 }
  emit SpcNotes, { events = [$38, $BC, $38, $C9, $38, $CB, $38, $C9, $38, $CA, $D0, $65] }
  emit SpcNotes, { events = [$BC, $65, $C9, $65, $CB, $65, $C7, $CE, $38, $BC, $38, $C9] }
  emit SpcNotes, { events = [$38, $CB, $38, $C9, $38, $CC, $38, $CC, $65, $BC, $65, $C9] }
  emit SpcNotes, { events = [$65, $CB, $65, $C7, $CC] }
  emit SpcLoopEnd
  emit SpcPan, { pan = $80 }
  emit SpcChannelVolume, { volume = $5A }
  emit SpcInstrument, { slot = $27 }
  emit SpcNotes, { events = [$C3, $C3, $C3, $C4, $CB, $CB] }
  emit SpcJump, { target = (Song_ACuriousHappening_Channel8 & $FFFF) }

Song_ACuriousHappening_End:
