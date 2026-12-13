; SONG-09 - The Fairy Child / The Little Sprite.
  emit SpcSongHeader, {
    payload_bytes = Song_TheFairyChild_End - Song_TheFairyChild - 2,
    pointer_origin = (Song_TheFairyChild_Channel1 & $FFFF),
    channel_starts = [
      (Song_TheFairyChild_Channel1 & $FFFF), (Song_TheFairyChild_Channel2 & $FFFF),
      (Song_TheFairyChild_Channel3 & $FFFF), (Song_TheFairyChild_Channel4 & $FFFF),
      (Song_TheFairyChild_Channel5 & $FFFF), (Song_TheFairyChild_Channel6 & $FFFF),
      (Song_TheFairyChild_Channel7 & $FFFF), (Song_TheFairyChild_Channel8 & $FFFF)
    ],
    channel_end = (Song_TheFairyChild_End & $FFFF)
  }

Song_TheFairyChild_Channel1:
  emit SpcGlobalVolume, { volume = $96 }
  emit SpcTempo, { tempo = $6E }
  emit SpcNotes, { events = [$D1] }
  emit SpcPan, { pan = $80 }
  emit SpcChannelVolume, { volume = $82 }

Song_TheFairyChild_Phrase01:
  emit SpcLoopStart, { count = $01 }
  emit SpcLoopStart, { count = $03 }
  emit SpcOctave, { octave = $05 }
  emit SpcInstrument, { slot = $25 }
  emit SpcNotes, { events = [$73, $CD] }
  emit SpcInstrument, { slot = $24 }
  emit SpcNotes, { events = [$91, $91] }
  emit SpcInstrument, { slot = $25 }
  emit SpcNotes, { events = [$73, $CD] }
  emit SpcInstrument, { slot = $24 }
  emit SpcNotes, { events = [$91, $91] }
  emit SpcInstrument, { slot = $25 }
  emit SpcNotes, { events = [$73, $CD] }
  emit SpcInstrument, { slot = $24 }
  emit SpcNotes, { events = [$91, $91] }
  emit SpcInstrument, { slot = $25 }
  emit SpcNotes, { events = [$73, $73] }
  emit SpcInstrument, { slot = $24 }
  emit SpcNotes, { events = [$91, $91] }
  emit SpcLoopEnd
  emit SpcInstrument, { slot = $25 }
  emit SpcNotes, { events = [$73, $CD] }
  emit SpcInstrument, { slot = $24 }
  emit SpcNotes, { events = [$91] }
  emit SpcInstrument, { slot = $25 }
  emit SpcNotes, { events = [$73, $CD, $73] }
  emit SpcInstrument, { slot = $24 }
  emit SpcNotes, { events = [$91, $91] }
  emit SpcInstrument, { slot = $25 }
  emit SpcNotes, { events = [$73, $CD] }
  emit SpcInstrument, { slot = $24 }
  emit SpcNotes, { events = [$91] }
  emit SpcInstrument, { slot = $25 }
  emit SpcNotes, { events = [$73, $CD, $73] }
  emit SpcInstrument, { slot = $24 }
  emit SpcNotes, { events = [$91, $91] }
  emit SpcInstrument, { slot = $25 }
  emit SpcNotes, { events = [$73, $CD] }
  emit SpcInstrument, { slot = $24 }
  emit SpcNotes, { events = [$91, $91] }
  emit SpcInstrument, { slot = $25 }
  emit SpcNotes, { events = [$73, $CD] }
  emit SpcInstrument, { slot = $24 }
  emit SpcNotes, { events = [$91, $91] }
  emit SpcInstrument, { slot = $25 }
  emit SpcNotes, { events = [$73, $CD] }
  emit SpcInstrument, { slot = $24 }
  emit SpcNotes, { events = [$91, $91] }
  emit SpcInstrument, { slot = $25 }
  emit SpcNotes, { events = [$73, $73] }
  emit SpcInstrument, { slot = $24 }
  emit SpcNotes, { events = [$91, $91] }
  emit SpcInstrument, { slot = $25 }
  emit SpcNotes, { events = [$73, $CD] }
  emit SpcInstrument, { slot = $24 }
  emit SpcNotes, { events = [$91] }
  emit SpcInstrument, { slot = $25 }
  emit SpcNotes, { events = [$73, $CD, $73] }
  emit SpcInstrument, { slot = $24 }
  emit SpcNotes, { events = [$91, $91] }
  emit SpcInstrument, { slot = $25 }
  emit SpcNotes, { events = [$73, $CD] }
  emit SpcInstrument, { slot = $24 }
  emit SpcNotes, { events = [$91] }
  emit SpcInstrument, { slot = $25 }
  emit SpcNotes, { events = [$73, $CD, $73] }
  emit SpcInstrument, { slot = $24 }
  emit SpcNotes, { events = [$91, $91] }
  emit SpcInstrument, { slot = $25 }
  emit SpcNotes, { events = [$73, $73] }
  emit SpcInstrument, { slot = $24 }
  emit SpcNotes, { events = [$91, $91] }
  emit SpcInstrument, { slot = $25 }
  emit SpcNotes, { events = [$73, $73] }
  emit SpcInstrument, { slot = $24 }
  emit SpcNotes, { events = [$91, $91] }
  emit SpcInstrument, { slot = $25 }
  emit SpcNotes, { events = [$73, $CD] }
  emit SpcInstrument, { slot = $24 }
  emit SpcNotes, { events = [$91] }
  emit SpcInstrument, { slot = $25 }
  emit SpcNotes, { events = [$73, $CD, $73] }
  emit SpcInstrument, { slot = $24 }
  emit SpcNotes, { events = [$91, $91] }
  emit SpcLoopEnd
  emit SpcInstrument, { slot = $25 }
  emit SpcNotes, { events = [$73, $73, $CD, $73] }
  emit SpcInstrument, { slot = $24 }
  emit SpcNotes, { events = [$73, $CA] }
  emit SpcInstrument, { slot = $25 }
  emit SpcNotes, { events = [$73, $73, $CD, $73] }
  emit SpcInstrument, { slot = $24 }
  emit SpcNotes, { events = [$73, $CA] }
  emit SpcInstrument, { slot = $25 }
  emit SpcNotes, { events = [$73, $73, $CD, $73, $CB] }
  emit SpcInstrument, { slot = $24 }
  emit SpcNotes, { events = [$73, $CD] }
  emit SpcInstrument, { slot = $25 }
  emit SpcNotes, { events = [$73, $73, $CD, $73] }
  emit SpcInstrument, { slot = $24 }
  emit SpcNotes, { events = [$73, $CA] }
  emit SpcInstrument, { slot = $25 }
  emit SpcNotes, { events = [$73, $73, $CD, $73] }
  emit SpcInstrument, { slot = $24 }
  emit SpcNotes, { events = [$73, $CA] }
  emit SpcInstrument, { slot = $25 }
  emit SpcNotes, { events = [$73, $73, $CD, $73] }
  emit SpcInstrument, { slot = $24 }
  emit SpcNotes, { events = [$73, $CA] }
  emit SpcInstrument, { slot = $25 }
  emit SpcNotes, { events = [$73, $73, $CD, $73, $CB] }
  emit SpcInstrument, { slot = $24 }
  emit SpcNotes, { events = [$73, $CD] }
  emit SpcInstrument, { slot = $25 }
  emit SpcNotes, { events = [$73, $73, $CD, $73] }
  emit SpcInstrument, { slot = $24 }
  emit SpcNotes, { events = [$73, $CD] }
  emit SpcInstrument, { slot = $25 }
  emit SpcNotes, { events = [$73, $CD] }
  emit SpcJump, { target = (Song_TheFairyChild_Phrase01 & $FFFF) }

Song_TheFairyChild_Channel2:
  emit SpcNotes, { events = [$D1] }
  emit SpcPan, { pan = $80 }
  emit SpcChannelVolume, { volume = $82 }

Song_TheFairyChild_Phrase02:
  emit SpcOctave, { octave = $06 }
  emit SpcInstrument, { slot = $2A }
  emit SpcLoopStart, { count = $01 }
  emit SpcLoopStart, { count = $03 }
  emit SpcNotes, { events = [$73, $CD, $73, $73, $73, $CD, $73, $73, $73, $CD, $73, $73] }
  emit SpcNotes, { events = [$73, $73, $73, $73] }
  emit SpcLoopEnd
  emit SpcLoopStart, { count = $02 }
  emit SpcNotes, { events = [$73, $73, $CD, $73, $73, $73, $73, $CD, $73, $73, $CD, $73] }
  emit SpcNotes, { events = [$73, $73, $73, $CD] }
  emit SpcLoopEnd
  emit SpcNotes, { events = [$73, $73, $CD, $73, $73, $CD, $73, $CD, $73, $73, $CD, $73] }
  emit SpcNotes, { events = [$73, $73, $73, $CD] }
  emit SpcLoopEnd
  emit SpcLoopStart, { count = $03 }
  emit SpcNotes, { events = [$73, $73] }
  emit SpcInstrument, { slot = $2B }
  emit SpcNotes, { events = [$73] }
  emit SpcInstrument, { slot = $2A }
  emit SpcNotes, { events = [$73, $73, $73] }
  emit SpcInstrument, { slot = $2B }
  emit SpcNotes, { events = [$73] }
  emit SpcInstrument, { slot = $2A }
  emit SpcNotes, { events = [$73, $73, $73] }
  emit SpcInstrument, { slot = $2B }
  emit SpcNotes, { events = [$73] }
  emit SpcInstrument, { slot = $2A }
  emit SpcNotes, { events = [$73, $73, $73] }
  emit SpcInstrument, { slot = $2B }
  emit SpcNotes, { events = [$73] }
  emit SpcInstrument, { slot = $2A }
  emit SpcNotes, { events = [$73] }
  emit SpcLoopEnd
  emit SpcJump, { target = (Song_TheFairyChild_Phrase02 & $FFFF) }

Song_TheFairyChild_Channel3:
  emit SpcNotes, { events = [$D1] }
  emit SpcPan, { pan = $91 }
  emit SpcChannelVolume, { volume = $F5 }
  emit SpcInstrument, { slot = $26 }
  emit SpcOctave, { octave = $05 }

Song_TheFairyChild_Phrase03:
  emit SpcLoopStart, { count = $01 }
  emit SpcLoopStart, { count = $01 }
  emit SpcNotes, { events = [$CB, $91, $CA, $91, $CA, $91, $CA, $91, $CD, $CB, $91, $CA] }
  emit SpcNotes, { events = [$91, $CA, $91, $CA, $91, $91] }
  emit SpcLoopEnd
  emit SpcLoopStart, { count = $01 }
  emit SpcInstrument, { slot = $22 }
  emit SpcPan, { pan = $6F }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$46, $CD] }
  emit SpcInstrument, { slot = $26 }
  emit SpcPan, { pan = $91 }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$91, $CD] }
  emit SpcInstrument, { slot = $22 }
  emit SpcPan, { pan = $6F }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$46, $CD] }
  emit SpcInstrument, { slot = $26 }
  emit SpcPan, { pan = $91 }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$91, $CD] }
  emit SpcInstrument, { slot = $22 }
  emit SpcOctaveIncrement
  emit SpcPan, { pan = $6F }
  emit SpcNotes, { events = [$46, $46] }
  emit SpcInstrument, { slot = $26 }
  emit SpcOctaveDecrement
  emit SpcPan, { pan = $91 }
  emit SpcNotes, { events = [$91, $CD] }
  emit SpcInstrument, { slot = $22 }
  emit SpcOctaveIncrement
  emit SpcPan, { pan = $6F }
  emit SpcNotes, { events = [$46, $CD] }
  emit SpcInstrument, { slot = $26 }
  emit SpcOctaveDecrement
  emit SpcPan, { pan = $91 }
  emit SpcNotes, { events = [$91, $CD] }
  emit SpcLoopEnd
  emit SpcInstrument, { slot = $22 }
  emit SpcPan, { pan = $6F }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$46, $CD] }
  emit SpcInstrument, { slot = $26 }
  emit SpcOctaveDecrement
  emit SpcPan, { pan = $91 }
  emit SpcNotes, { events = [$91, $CD] }
  emit SpcInstrument, { slot = $22 }
  emit SpcOctaveIncrement
  emit SpcPan, { pan = $6F }
  emit SpcNotes, { events = [$46, $CD] }
  emit SpcInstrument, { slot = $26 }
  emit SpcOctaveDecrement
  emit SpcPan, { pan = $91 }
  emit SpcNotes, { events = [$91, $CD] }
  emit SpcInstrument, { slot = $22 }
  emit SpcOctaveIncrement
  emit SpcPan, { pan = $6F }
  emit SpcNotes, { events = [$46, $46] }
  emit SpcInstrument, { slot = $26 }
  emit SpcOctaveDecrement
  emit SpcPan, { pan = $91 }
  emit SpcNotes, { events = [$91, $CB] }
  emit SpcInstrument, { slot = $22 }
  emit SpcOctaveIncrement
  emit SpcPan, { pan = $6F }
  emit SpcNotes, { events = [$46] }
  emit SpcInstrument, { slot = $26 }
  emit SpcOctaveDecrement
  emit SpcPan, { pan = $91 }
  emit SpcNotes, { events = [$91, $CD] }
  emit SpcInstrument, { slot = $22 }
  emit SpcOctaveIncrement
  emit SpcPan, { pan = $6F }
  emit SpcNotes, { events = [$46, $46] }
  emit SpcInstrument, { slot = $26 }
  emit SpcOctaveDecrement
  emit SpcPan, { pan = $91 }
  emit SpcNotes, { events = [$91, $CD] }
  emit SpcInstrument, { slot = $22 }
  emit SpcOctaveIncrement
  emit SpcPan, { pan = $6F }
  emit SpcNotes, { events = [$46, $46] }
  emit SpcInstrument, { slot = $26 }
  emit SpcOctaveDecrement
  emit SpcPan, { pan = $91 }
  emit SpcNotes, { events = [$91, $CD] }
  emit SpcInstrument, { slot = $22 }
  emit SpcOctaveIncrement
  emit SpcPan, { pan = $6F }
  emit SpcNotes, { events = [$46, $46, $46, $46, $46, $46] }
  emit SpcInstrument, { slot = $26 }
  emit SpcOctaveDecrement
  emit SpcPan, { pan = $91 }
  emit SpcNotes, { events = [$91, $CD] }
  emit SpcLoopEnd
  emit SpcNotes, { events = [$CB, $91, $CA, $91, $CA, $91, $CA, $91, $CD, $CB, $91, $CA] }
  emit SpcNotes, { events = [$91, $CA, $91, $CB, $91, $91, $91, $CB, $91, $CA, $91, $CA] }
  emit SpcNotes, { events = [$91, $CA, $91, $CD, $CB, $91, $CA, $91, $CB, $91, $91, $CD] }
  emit SpcNotes, { events = [$93, $93, $91, $91, $91] }
  emit SpcJump, { target = (Song_TheFairyChild_Phrase03 & $FFFF) }

Song_TheFairyChild_Channel4:
  emit SpcNotes, { events = [$D0] }
  emit SpcPan, { pan = $BE }
  emit SpcChannelVolume, { volume = $6E }
  emit SpcInstrument, { slot = $21 }

Song_TheFairyChild_Phrase04:
  emit SpcLoopStart, { count = $01 }
  emit SpcOctave, { octave = $06 }
  emit SpcNotes, { events = [$46, $46, $CD, $46, $28, $CD, $28, $CD, $0A, $0A, $CD, $0A] }
  emit SpcNotes, { events = [$28, $CD, $28, $CD, $46, $46, $CD, $46, $28, $CD, $28, $CD] }
  emit SpcNotes, { events = [$0A] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$91, $CD] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$28, $73, $CD, $73, $CD, $46, $46, $CD, $46, $28, $CD, $28] }
  emit SpcNotes, { events = [$CD, $0A, $0A, $CD, $0A, $28, $CD, $46, $CD, $64, $64, $CD] }
  emit SpcNotes, { events = [$64, $28, $CD, $28, $CD] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$91, $91, $CD, $91] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0A, $CD] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$91, $CD] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0A, $0A, $CD, $0A, $55, $CD, $55, $CD, $91, $91, $CD, $91] }
  emit SpcNotes, { events = [$55, $CD, $55, $CD, $73, $73, $CD, $73, $46, $CD, $46, $CD] }
  emit SpcNotes, { events = [$28, $28, $CD, $28] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$73, $CD, $73, $CD] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0A, $0A, $CD, $0A, $55, $CD, $55, $CD, $91, $91, $CD, $91] }
  emit SpcNotes, { events = [$55, $CD, $55, $CD] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0A, $0A, $CD, $0A] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$AF, $CD, $91, $73, $CD, $55, $CD, $46, $28, $CD] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$73, $CD] }
  emit SpcLoopEnd
  emit SpcInstrument, { slot = $29 }
  emit SpcChannelVolume, { volume = $BE }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$55, $CB, $55, $C8, $55, $CB, $55, $C8] }
  emit SpcInstrument, { slot = $21 }
  emit SpcChannelVolume, { volume = $6E }
  emit SpcNotes, { events = [$0A] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$AF] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0A, $28] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$91, $73, $91, $AF, $91, $46, $91, $AF] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0A, $28, $46, $73] }
  emit SpcInstrument, { slot = $29 }
  emit SpcChannelVolume, { volume = $BE }
  emit SpcNotes, { events = [$55, $CB, $55, $C8, $55, $CB, $55, $C8] }
  emit SpcInstrument, { slot = $21 }
  emit SpcChannelVolume, { volume = $6E }
  emit SpcNotes, { events = [$46, $46, $46, $55, $28, $28, $28, $46, $0A, $0A, $0A, $28] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$AF] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$46] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$82, $46] }
  emit SpcJump, { target = (Song_TheFairyChild_Phrase04 & $FFFF) }

Song_TheFairyChild_Channel5:
  emit SpcNotes, { events = [$D1] }
  emit SpcChannelVolume, { volume = $6E }

Song_TheFairyChild_Phrase05:
  emit SpcInstrument, { slot = $21 }
  emit SpcPan, { pan = $42 }
  emit SpcLoopStart, { count = $01 }
  emit SpcOctave, { octave = $05 }
  emit SpcNotes, { events = [$91, $91, $CD, $91, $73, $CD, $73, $CD, $55, $55, $CD, $55] }
  emit SpcNotes, { events = [$73, $CD, $73, $CD, $91, $91, $CD, $91, $73, $CD, $73, $CD] }
  emit SpcNotes, { events = [$46, $64, $CD, $73] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$28, $CD, $28, $CD] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$91, $91, $CD, $91, $73, $CD, $73, $CD, $55, $55, $CD, $55] }
  emit SpcNotes, { events = [$73, $CD, $91, $CD] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$28, $28, $CD, $28] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$91, $CD, $91, $CD, $64, $64, $CD, $64, $73, $CD, $64, $CD] }
  emit SpcNotes, { events = [$91, $91, $CD, $91] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0A, $CD, $0A, $CD, $55, $55, $CD, $55, $0A, $CD, $0A, $CD] }
  emit SpcNotes, { events = [$46, $46, $CD, $46, $0A, $CD, $0A, $CD] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$AF, $AF, $CD, $AF, $28, $CD, $28, $CD, $91, $91, $CD, $91] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0A, $CD, $0A, $CD, $55, $55, $CD, $55, $0A, $CD, $0A, $CD] }
  emit SpcNotes, { events = [$46, $46, $CD, $46, $28, $CD, $28] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$AF, $CD, $AF, $CD, $AF, $28, $CD, $28, $CD] }
  emit SpcLoopEnd
  emit SpcInstrument, { slot = $29 }
  emit SpcChannelVolume, { volume = $73 }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0A, $CB, $0A, $C8, $0A, $CB, $0A, $C8] }
  emit SpcInstrument, { slot = $28 }
  emit SpcChannelVolume, { volume = $73 }
  emit SpcPan, { pan = $A0 }
  emit SpcPitchModulationOn
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$91, $73, $91, $AF] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0A] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$AF, $91, $73, $91, $73, $91, $AF] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$28] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$AF, $91, $73] }
  emit SpcInstrument, { slot = $29 }
  emit SpcChannelVolume, { volume = $73 }
  emit SpcPitchModulationOff
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0A, $CB, $0A, $C8, $0A, $CB, $0A, $C8] }
  emit SpcInstrument, { slot = $28 }
  emit SpcChannelVolume, { volume = $73 }
  emit SpcPitchModulationOn
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$AF, $91, $AF] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0A, $28, $0A] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$AF, $91, $AF] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0A] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$AF, $91, $AC, $CD] }
  emit SpcPitchModulationOff
  emit SpcJump, { target = (Song_TheFairyChild_Phrase05 & $FFFF) }

Song_TheFairyChild_Channel6:
  emit SpcNotes, { events = [$D0] }
  emit SpcPan, { pan = $A0 }
  emit SpcChannelVolume, { volume = $55 }
  emit SpcInstrument, { slot = $23 }
  emit SpcPitchModulationOn

Song_TheFairyChild_Phrase06:
  emit SpcOctave, { octave = $05 }
  emit SpcNotes, { events = [$46, $28, $46, $91, $44, $28, $CD, $46, $CD, $46, $0A, $CD] }
  emit SpcNotes, { events = [$0A, $28, $CD, $46, $28, $46, $91, $44, $28, $CD, $43, $C8] }
  emit SpcNotes, { events = [$CD, $46, $28, $46, $91, $AD] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0A, $CD, $28, $CD, $28] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$B1] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0C] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$AF, $91, $71, $91, $91, $91, $AF, $8F, $73, $CD, $8E, $C8] }
  emit SpcNotes, { events = [$CD] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0A, $CD, $0A] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$91, $CD, $91] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$08, $55, $CD, $55, $46, $CD, $46, $26, $46, $CD, $46, $0A] }
  emit SpcNotes, { events = [$CD, $0A] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$73, $CD] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$28, $CD, $28] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$AF, $CD, $AF, $73, $CD] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0A, $CD, $0A] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$91, $CD, $91] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$08, $91, $CD, $91, $73, $CD, $73, $53, $73, $CD, $73, $28] }
  emit SpcNotes, { events = [$CD, $0A] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$AF, $CD, $70] }
  emit SpcOctaveIncrement
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$73, $28, $0A] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$AF, $73] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$0A, $CA] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$AF, $CA, $91, $91, $CD, $91, $AF, $CD, $AF, $CD] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0A, $CA] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$AF, $CA, $91, $CB] }
  emit SpcOctaveIncrement
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$73, $64, $91, $28] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$AF, $0A, $CA] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$AF, $CA, $91, $91, $CD, $91, $AF, $CD, $91, $CD] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$28, $CA, $46, $CA, $64, $CB] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$73, $64, $91, $64, $28] }
  emit SpcInstrument, { slot = $27 }
  emit SpcChannelVolume, { volume = $3C }
  emit SpcPan, { pan = $80 }
  emit SpcNotes, { events = [$D1, $0A, $CD, $0A] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$94] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0D] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$90, $73, $55, $CD] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$55, $CD, $55, $49, $58, $45, $28] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$AF, $CD] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0A, $CD, $0A, $73, $CD, $0A] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$91, $CD, $73, $91, $AF, $73] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$73, $28] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$AF, $73] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0A, $CD, $0A] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$94] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0D] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$90, $73, $55, $CD] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$55, $CD, $55, $49, $58, $45, $28] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$AF, $CD] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0A, $CD, $0A, $73, $CD, $0A] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$91, $CD, $73, $91, $AF] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$28, $71, $CD, $CF, $D1] }
  emit SpcInstrument, { slot = $23 }
  emit SpcChannelVolume, { volume = $55 }
  emit SpcPan, { pan = $A0 }
  emit SpcNotes, { events = [$55, $CD, $55, $46, $CD, $46, $28, $CD] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$8C] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$23, $0A] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$AF] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0A, $28, $46, $28, $0A] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$AF] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0A] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$AF] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0A, $46, $73, $46, $0A] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$AF] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$55, $CD, $55, $46, $CD, $46, $28, $CD] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$8C] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$23, $46, $28, $46, $73, $AF, $73, $64, $28, $46, $64, $46] }
  emit SpcNotes, { events = [$28, $43, $CD] }
  emit SpcJump, { target = (Song_TheFairyChild_Phrase06 & $FFFF) }

Song_TheFairyChild_Channel7:
  emit SpcNotes, { events = [$D1] }
  emit SpcPan, { pan = $60 }
  emit SpcChannelVolume, { volume = $55 }
  emit SpcInstrument, { slot = $23 }
  emit SpcPitchModulationOn

Song_TheFairyChild_Phrase07:
  emit SpcOctave, { octave = $05 }
  emit SpcNotes, { events = [$0A] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$AF] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0A, $46, $08] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$AF, $CD] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0A, $CD, $0A] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$91, $CD, $91, $AF, $CD] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0A] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$AF] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0A, $46, $08] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$AF, $CD] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$07, $C8, $CD, $0A] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$AF] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0A, $46, $71, $91, $CD, $AF, $CD, $AF, $71, $46, $26, $64] }
  emit SpcNotes, { events = [$64, $64, $73, $62, $28, $CD, $61, $C8, $CD, $91, $CD, $91] }
  emit SpcNotes, { events = [$55, $CD, $55, $8F] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0A, $CD, $0A, $0A, $CD, $0A] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$AD] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0A, $CD, $0A] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$73, $CD, $73, $46, $CD, $AF, $CD, $AF, $73, $CD, $73, $28] }
  emit SpcNotes, { events = [$CD, $91, $CD, $91, $55, $CD, $55, $8F] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$55, $CD, $55, $46, $CD, $46, $26, $46, $CD, $46] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$AF, $CD, $73, $73, $CD, $25, $C8, $CD, $C3, $C3, $C3, $C3] }
  emit SpcNotes, { events = [$C3, $C3, $C3, $C3, $C3, $91, $73, $91, $AF] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0A] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$AF, $91, $73, $91, $73, $91, $AF] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$28] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$AF, $91, $73, $C3, $AF, $91, $AF] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0A, $28, $0A] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$AF, $91, $AF] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0A] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$AF, $91, $AC, $CD] }
  emit SpcJump, { target = (Song_TheFairyChild_Phrase07 & $FFFF) }

Song_TheFairyChild_Channel8:
  emit SpcNotes, { events = [$D1] }
  emit SpcPan, { pan = $60 }
  emit SpcChannelVolume, { volume = $73 }
  emit SpcInstrument, { slot = $28 }
  emit SpcPitchModulationOn

Song_TheFairyChild_Phrase08:
  emit SpcNotes, { events = [$C3, $C3, $C3, $C3, $C3, $C3, $C3, $C3] }
  emit SpcOctave, { octave = $04 }
  emit SpcNotes, { events = [$91, $73, $91, $AF] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0A] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$91] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0A, $28, $46, $28, $46, $91, $46, $28, $0A] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$AF, $91, $73, $91, $AF] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0A] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$AF] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0A, $28, $44, $C7] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$91, $73, $91, $AF] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0A] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$91] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0A, $28, $46, $28, $46, $91, $46, $28, $0A, $19, $28, $46] }
  emit SpcNotes, { events = [$64, $91] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0A] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$AF, $91, $64, $26, $C7] }
  emit SpcPan, { pan = $80 }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0A, $CD, $0A] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$94] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0D] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$90, $73, $55, $CD] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$55, $CD, $55, $49, $58, $45, $28] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$AF, $CD] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0A, $CD, $0A, $73, $CD, $0A] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$91, $CD, $73, $91, $AF, $73] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$73, $28] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$AF, $73] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0A, $CD, $0A] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$94] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0D] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$90, $73, $55, $CD] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$55, $CD, $55, $49, $58, $45, $28] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$AF, $CD] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0A, $CD, $0A, $73, $CD, $0A] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$91, $CD, $73, $91, $AF] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$28, $71, $CB] }
  emit SpcPan, { pan = $60 }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$55, $CD, $55, $46, $CD, $46, $28, $CD] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$8C] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$23] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0A] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$AF] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0A, $28, $46, $28, $0A] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$AF] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0A] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$AF] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0A, $46, $73, $46, $0A] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$AF, $55, $CD, $55, $46, $CD, $46, $28, $CD] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$8C] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$23] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$46, $28, $46, $73, $AF, $73, $64, $28, $46, $64, $46, $28] }
  emit SpcNotes, { events = [$48, $57, $48, $57, $48, $57, $48, $CF] }
  emit SpcJump, { target = (Song_TheFairyChild_Phrase08 & $FFFF) }

Song_TheFairyChild_End:
