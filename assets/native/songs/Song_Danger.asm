; SONG-04 - Danger.
  emit SpcSongHeader, {
    payload_bytes = Song_Danger_End - Song_Danger - 2,
    pointer_origin = (Song_Danger_Channel1 & $FFFF),
    channel_starts = [
      (Song_Danger_Channel1 & $FFFF), (Song_Danger_Channel2 & $FFFF),
      (Song_Danger_Channel3 & $FFFF), (Song_Danger_Channel4 & $FFFF),
      (Song_Danger_Channel5 & $FFFF), (Song_Danger_Channel6 & $FFFF),
      (Song_Danger_Channel7 & $FFFF), (Song_Danger_Channel8 & $FFFF)
    ],
    channel_end = (Song_Danger_End & $FFFF)
  }

Song_Danger_Channel1:
  emit SpcTempo, { tempo = $54 }
  emit SpcNotes, { events = [$D1] }
  emit SpcGlobalVolume, { volume = $C3 }
  emit SpcFF88Parameter, { value = $25 }

Song_Danger_Phrase01:
  emit SpcLoopStart, { count = $01 }
  emit SpcPan, { pan = $80 }
  emit SpcChannelVolume, { volume = $FF }
  emit SpcInstrument, { slot = $25 }
  emit SpcNotes, { events = [$C3] }
  emit SpcPitchModulationOn
  emit SpcNotes, { events = [$C4, $CA] }
  emit SpcOctave, { octave = $06 }
  emit SpcNotes, { events = [$73, $C3, $C4, $CB, $73, $CD] }
  emit SpcLoopStart, { count = $03 }
  emit SpcOctave, { octave = $05 }
  emit SpcChannelVolume, { volume = $A0 }
  emit SpcInstrument, { slot = $24 }
  emit SpcNotes, { events = [$75, $75, $75, $75] }
  emit SpcChannelVolume, { volume = $FF }
  emit SpcInstrument, { slot = $25 }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$73] }
  emit SpcChannelVolume, { volume = $A0 }
  emit SpcInstrument, { slot = $24 }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$75, $75, $75, $75] }
  emit SpcChannelVolume, { volume = $FF }
  emit SpcInstrument, { slot = $25 }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$73] }
  emit SpcChannelVolume, { volume = $A0 }
  emit SpcInstrument, { slot = $24 }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$75, $75, $75, $75, $75, $75, $75, $CF] }
  emit SpcChannelVolume, { volume = $FF }
  emit SpcInstrument, { slot = $25 }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$73] }
  emit SpcChannelVolume, { volume = $A0 }
  emit SpcInstrument, { slot = $24 }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$75, $75, $75, $75] }
  emit SpcChannelVolume, { volume = $FF }
  emit SpcInstrument, { slot = $25 }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$75] }
  emit SpcChannelVolume, { volume = $A0 }
  emit SpcInstrument, { slot = $24 }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$75, $75] }
  emit SpcChannelVolume, { volume = $FF }
  emit SpcInstrument, { slot = $25 }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$75, $75, $75] }
  emit SpcLoopEnd
  emit SpcLoopEnd
  emit SpcLoopStart, { count = $01 }
  emit SpcOctave, { octave = $05 }
  emit SpcChannelVolume, { volume = $A0 }
  emit SpcInstrument, { slot = $24 }
  emit SpcNotes, { events = [$73, $CA, $73, $CA, $73, $CA, $73, $CA, $73, $CA, $73, $CA] }
  emit SpcNotes, { events = [$73, $CA, $73, $CD, $75, $75, $75, $75] }
  emit SpcLoopEnd
  emit SpcLoopStart, { count = $01 }
  emit SpcOctave, { octave = $05 }
  emit SpcChannelVolume, { volume = $A0 }
  emit SpcInstrument, { slot = $24 }
  emit SpcNotes, { events = [$73, $73] }
  emit SpcChannelVolume, { volume = $FF }
  emit SpcInstrument, { slot = $25 }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$73] }
  emit SpcChannelVolume, { volume = $A0 }
  emit SpcInstrument, { slot = $24 }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$71, $75, $75, $73, $73] }
  emit SpcChannelVolume, { volume = $FF }
  emit SpcInstrument, { slot = $25 }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$73] }
  emit SpcChannelVolume, { volume = $A0 }
  emit SpcInstrument, { slot = $24 }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$71, $73] }
  emit SpcChannelVolume, { volume = $FF }
  emit SpcInstrument, { slot = $25 }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$71] }
  emit SpcChannelVolume, { volume = $A0 }
  emit SpcInstrument, { slot = $24 }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$71] }
  emit SpcChannelVolume, { volume = $FF }
  emit SpcInstrument, { slot = $25 }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$71] }
  emit SpcChannelVolume, { volume = $A0 }
  emit SpcInstrument, { slot = $24 }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$71] }
  emit SpcChannelVolume, { volume = $FF }
  emit SpcInstrument, { slot = $25 }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$71, $73] }
  emit SpcChannelVolume, { volume = $A0 }
  emit SpcInstrument, { slot = $24 }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$73] }
  emit SpcChannelVolume, { volume = $FF }
  emit SpcInstrument, { slot = $25 }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$73] }
  emit SpcChannelVolume, { volume = $A0 }
  emit SpcInstrument, { slot = $24 }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$73, $73, $73] }
  emit SpcChannelVolume, { volume = $FF }
  emit SpcInstrument, { slot = $25 }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$73] }
  emit SpcChannelVolume, { volume = $A0 }
  emit SpcInstrument, { slot = $24 }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$71, $75, $75, $73, $73] }
  emit SpcChannelVolume, { volume = $FF }
  emit SpcInstrument, { slot = $25 }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$73] }
  emit SpcChannelVolume, { volume = $A0 }
  emit SpcInstrument, { slot = $24 }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$71, $73] }
  emit SpcChannelVolume, { volume = $FF }
  emit SpcInstrument, { slot = $25 }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$71] }
  emit SpcChannelVolume, { volume = $A0 }
  emit SpcInstrument, { slot = $24 }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$71] }
  emit SpcChannelVolume, { volume = $FF }
  emit SpcInstrument, { slot = $25 }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$71] }
  emit SpcChannelVolume, { volume = $A0 }
  emit SpcInstrument, { slot = $24 }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$71] }
  emit SpcChannelVolume, { volume = $FF }
  emit SpcInstrument, { slot = $25 }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$71] }
  emit SpcLoopEnd
  emit SpcOctave, { octave = $06 }
  emit SpcNotes, { events = [$CB] }
  emit SpcChannelVolume, { volume = $FF }
  emit SpcInstrument, { slot = $25 }
  emit SpcNotes, { events = [$44] }
  emit SpcChannelVolume, { volume = $A0 }
  emit SpcInstrument, { slot = $24 }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$53] }
  emit SpcChannelVolume, { volume = $FF }
  emit SpcInstrument, { slot = $25 }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$44] }
  emit SpcChannelVolume, { volume = $A0 }
  emit SpcInstrument, { slot = $24 }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$56, $56, $56] }
  emit SpcChannelVolume, { volume = $FF }
  emit SpcInstrument, { slot = $25 }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$41] }
  emit SpcChannelVolume, { volume = $A0 }
  emit SpcInstrument, { slot = $24 }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$56, $56, $56, $CA, $53, $CA, $56, $56, $56, $CA] }
  emit SpcChannelVolume, { volume = $FF }
  emit SpcInstrument, { slot = $25 }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$44] }
  emit SpcChannelVolume, { volume = $A0 }
  emit SpcInstrument, { slot = $24 }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$55] }
  emit SpcLoopStart, { count = $02 }
  emit SpcOctave, { octave = $05 }
  emit SpcChannelVolume, { volume = $A0 }
  emit SpcInstrument, { slot = $24 }
  emit SpcNotes, { events = [$73, $CD] }
  emit SpcChannelVolume, { volume = $FF }
  emit SpcInstrument, { slot = $25 }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$73] }
  emit SpcChannelVolume, { volume = $A0 }
  emit SpcInstrument, { slot = $24 }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$73, $CD, $73] }
  emit SpcChannelVolume, { volume = $FF }
  emit SpcInstrument, { slot = $25 }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$73, $CD] }
  emit SpcChannelVolume, { volume = $A0 }
  emit SpcInstrument, { slot = $24 }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$73, $CD] }
  emit SpcChannelVolume, { volume = $FF }
  emit SpcInstrument, { slot = $25 }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$73] }
  emit SpcChannelVolume, { volume = $A0 }
  emit SpcInstrument, { slot = $24 }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$73, $CD, $73] }
  emit SpcChannelVolume, { volume = $FF }
  emit SpcInstrument, { slot = $25 }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$73, $CD] }
  emit SpcLoopEnd
  emit SpcChannelVolume, { volume = $A0 }
  emit SpcInstrument, { slot = $24 }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$73, $CD] }
  emit SpcChannelVolume, { volume = $FF }
  emit SpcInstrument, { slot = $25 }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$73] }
  emit SpcChannelVolume, { volume = $A0 }
  emit SpcInstrument, { slot = $24 }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$73, $CD, $73] }
  emit SpcChannelVolume, { volume = $FF }
  emit SpcInstrument, { slot = $25 }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$73, $CD] }
  emit SpcChannelVolume, { volume = $A0 }
  emit SpcInstrument, { slot = $24 }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$73, $CD] }
  emit SpcChannelVolume, { volume = $FF }
  emit SpcInstrument, { slot = $25 }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$73] }
  emit SpcChannelVolume, { volume = $A0 }
  emit SpcInstrument, { slot = $24 }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$73, $CD, $73] }
  emit SpcChannelVolume, { volume = $FF }
  emit SpcInstrument, { slot = $25 }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$75, $75, $75, $75] }
  emit SpcLoopStart, { count = $01 }
  emit SpcOctave, { octave = $05 }
  emit SpcChannelVolume, { volume = $A0 }
  emit SpcInstrument, { slot = $24 }
  emit SpcNotes, { events = [$73, $73] }
  emit SpcChannelVolume, { volume = $FF }
  emit SpcInstrument, { slot = $25 }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$73] }
  emit SpcChannelVolume, { volume = $A0 }
  emit SpcInstrument, { slot = $24 }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$73, $73, $73] }
  emit SpcChannelVolume, { volume = $FF }
  emit SpcInstrument, { slot = $25 }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$73] }
  emit SpcChannelVolume, { volume = $A0 }
  emit SpcInstrument, { slot = $24 }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$73, $73, $73] }
  emit SpcChannelVolume, { volume = $FF }
  emit SpcInstrument, { slot = $25 }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$73] }
  emit SpcChannelVolume, { volume = $A0 }
  emit SpcInstrument, { slot = $24 }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$73, $CD, $73] }
  emit SpcChannelVolume, { volume = $FF }
  emit SpcInstrument, { slot = $25 }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$73] }
  emit SpcChannelVolume, { volume = $A0 }
  emit SpcInstrument, { slot = $24 }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$73] }
  emit SpcLoopEnd
  emit SpcNotes, { events = [$73, $73] }
  emit SpcChannelVolume, { volume = $FF }
  emit SpcInstrument, { slot = $25 }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$73] }
  emit SpcChannelVolume, { volume = $A0 }
  emit SpcInstrument, { slot = $24 }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$73, $73, $73] }
  emit SpcChannelVolume, { volume = $FF }
  emit SpcInstrument, { slot = $25 }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$73] }
  emit SpcChannelVolume, { volume = $A0 }
  emit SpcInstrument, { slot = $24 }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$73, $73, $73] }
  emit SpcChannelVolume, { volume = $FF }
  emit SpcInstrument, { slot = $25 }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$73] }
  emit SpcChannelVolume, { volume = $A0 }
  emit SpcInstrument, { slot = $24 }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$73, $73, $73] }
  emit SpcChannelVolume, { volume = $FF }
  emit SpcInstrument, { slot = $25 }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$73] }
  emit SpcChannelVolume, { volume = $A0 }
  emit SpcInstrument, { slot = $24 }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$73, $73, $73] }
  emit SpcChannelVolume, { volume = $FF }
  emit SpcInstrument, { slot = $25 }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$73] }
  emit SpcChannelVolume, { volume = $A0 }
  emit SpcInstrument, { slot = $24 }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$73, $73, $73] }
  emit SpcChannelVolume, { volume = $FF }
  emit SpcInstrument, { slot = $25 }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$73] }
  emit SpcChannelVolume, { volume = $A0 }
  emit SpcInstrument, { slot = $24 }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$73, $75] }
  emit SpcChannelVolume, { volume = $FF }
  emit SpcInstrument, { slot = $25 }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$75, $73] }
  emit SpcChannelVolume, { volume = $A0 }
  emit SpcInstrument, { slot = $24 }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$75] }
  emit SpcChannelVolume, { volume = $FF }
  emit SpcInstrument, { slot = $25 }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$75, $73] }
  emit SpcChannelVolume, { volume = $A0 }
  emit SpcInstrument, { slot = $24 }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$75] }
  emit SpcChannelVolume, { volume = $FF }
  emit SpcInstrument, { slot = $25 }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$75, $75, $75, $75, $75, $75, $75, $70] }
  emit SpcChannelVolume, { volume = $A0 }
  emit SpcInstrument, { slot = $24 }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$73, $C8, $73, $CB, $73, $CD, $73, $CB] }
  emit SpcLoopStart, { count = $02 }
  emit SpcNotes, { events = [$73, $CB, $73, $C8, $73, $CB, $73, $CD, $73, $CB] }
  emit SpcLoopEnd
  emit SpcNotes, { events = [$73, $C7, $CD, $73, $C8, $CD, $73, $C7, $CD, $73, $C8, $CD] }
  emit SpcNotes, { events = [$73, $C7, $CD, $73, $CD, $73, $73, $CD, $73, $73, $C7, $CD] }
  emit SpcNotes, { events = [$73, $C8, $CD] }
  emit SpcChannelVolume, { volume = $FF }
  emit SpcInstrument, { slot = $25 }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$73] }
  emit SpcChannelVolume, { volume = $A0 }
  emit SpcInstrument, { slot = $24 }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$73, $73] }
  emit SpcChannelVolume, { volume = $FF }
  emit SpcInstrument, { slot = $25 }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$73, $CD] }
  emit SpcChannelVolume, { volume = $A0 }
  emit SpcInstrument, { slot = $24 }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$76, $76, $76, $73] }
  emit SpcChannelVolume, { volume = $FF }
  emit SpcInstrument, { slot = $25 }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$73, $CD] }
  emit SpcChannelVolume, { volume = $A0 }
  emit SpcInstrument, { slot = $24 }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$73] }
  emit SpcChannelVolume, { volume = $FF }
  emit SpcInstrument, { slot = $25 }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$73] }
  emit SpcChannelVolume, { volume = $A0 }
  emit SpcInstrument, { slot = $24 }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$73, $73] }
  emit SpcChannelVolume, { volume = $FF }
  emit SpcInstrument, { slot = $25 }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$73, $CD] }
  emit SpcChannelVolume, { volume = $A0 }
  emit SpcInstrument, { slot = $24 }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$76, $76, $76, $73] }
  emit SpcChannelVolume, { volume = $FF }
  emit SpcInstrument, { slot = $25 }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$73, $CD] }
  emit SpcChannelVolume, { volume = $A0 }
  emit SpcInstrument, { slot = $24 }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$73, $73, $CB, $73] }
  emit SpcChannelVolume, { volume = $FF }
  emit SpcInstrument, { slot = $25 }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$73] }
  emit SpcChannelVolume, { volume = $A0 }
  emit SpcInstrument, { slot = $24 }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$73, $CD, $73, $CD, $73, $CD, $75, $75] }
  emit SpcChannelVolume, { volume = $FF }
  emit SpcInstrument, { slot = $25 }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$73, $CD] }
  emit SpcChannelVolume, { volume = $A0 }
  emit SpcInstrument, { slot = $24 }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$75, $75, $75, $75, $75, $75, $75, $75] }
  emit SpcChannelVolume, { volume = $FF }
  emit SpcInstrument, { slot = $25 }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$75, $75, $75, $75] }
  emit SpcJump, { target = (Song_Danger_Phrase01 & $FFFF) }

Song_Danger_Channel2:
  emit SpcNotes, { events = [$D0] }

Song_Danger_Phrase02:
  emit SpcLoopStart, { count = $01 }
  emit SpcPan, { pan = $C0 }
  emit SpcPitchModulationOn
  emit SpcChannelVolume, { volume = $8C }
  emit SpcInstrument, { slot = $21 }
  emit SpcOctave, { octave = $07 }
  emit SpcNotes, { events = [$0C] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$B1, $A2, $93, $1B, $CF] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0C] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$B1, $A2, $93, $1B, $CF] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0C] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$B1, $A2, $93, $0A, $82, $19, $91, $28, $A0, $37, $AF] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0C] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$B1, $A2, $93, $1B, $CF] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0C] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$B1, $A2, $93, $1B, $CF] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0C] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$B1, $A2, $93, $0A, $82, $19, $91, $28, $A0, $37, $CD] }
  emit SpcLoopStart, { count = $01 }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0C] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$B1, $A2, $93, $1B, $CF] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0C] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$B1, $A2, $93, $1B, $CF] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0C] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$B1, $A2, $93, $0A, $82, $19, $91, $28, $A0, $37, $AF] }
  emit SpcLoopEnd
  emit SpcChannelVolume, { volume = $78 }
  emit SpcInstrument, { slot = $20 }
  emit SpcPan, { pan = $D0 }
  emit SpcLoopStart, { count = $03 }
  emit SpcOctave, { octave = $05 }
  emit SpcNotes, { events = [$91, $CB, $91, $CB, $91, $CB, $91, $CB] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0A, $CD, $0A, $CD] }
  emit SpcLoopEnd
  emit SpcLoopEnd
  emit SpcChannelVolume, { volume = $64 }
  emit SpcInstrument, { slot = $26 }
  emit SpcPan, { pan = $C0 }
  emit SpcOctave, { octave = $06 }
  emit SpcNotes, { events = [$62, $53, $8F, $44, $35, $26, $80, $17, $08] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$AD] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$62] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$9E, $8F, $80] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$53] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$75, $A2] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0C, $48, $62, $53, $8F, $44, $35, $26, $80, $17, $08] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$AD] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$62] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$9E, $8F, $80] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$48, $39, $2A, $1B, $0C] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$B1, $A2, $93, $C3, $C3, $C3, $C3, $C3, $C3, $C3] }
  emit SpcChannelVolume, { volume = $78 }
  emit SpcInstrument, { slot = $21 }
  emit SpcPan, { pan = $80 }
  emit SpcNotes, { events = [$C4, $CC] }
  emit SpcOctave, { octave = $06 }
  emit SpcNotes, { events = [$67, $76, $85, $94, $A3, $B2] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0D, $2B] }
  emit SpcLoopStart, { count = $01 }
  emit SpcNotes, { events = [$C3, $C3, $C3, $C5, $07, $28, $23] }
  emit SpcLoopEnd
  emit SpcLoopStart, { count = $01 }
  emit SpcChannelVolume, { volume = $78 }
  emit SpcInstrument, { slot = $26 }
  emit SpcPan, { pan = $90 }
  emit SpcOctave, { octave = $05 }
  emit SpcNotes, { events = [$73, $0A] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$28, $46, $0A] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$73] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$46] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$0A] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$28, $0A] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$A0, $53, $73, $A0, $91, $73, $0A] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$28, $46, $0A] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$73] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$73, $46, $55, $46, $28] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$53, $73, $A0, $91] }
  emit SpcLoopEnd
  emit SpcNotes, { events = [$C3, $C4] }
  emit SpcPan, { pan = $C0 }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$93, $CF, $48, $CF, $2A, $CF] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$91, $CD] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$2A, $CF, $75, $CF, $91, $CD, $48, $CF, $2A, $CF] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$93, $CF] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$75, $CF, $2A, $CF, $91, $46, $28] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$8F] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$28, $73, $8F, $46, $28] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$91] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$73, $91] }
  emit SpcChannelVolume, { volume = $71 }
  emit SpcInstrument, { slot = $21 }
  emit SpcPan, { pan = $D0 }
  emit SpcNotes, { events = [$0A] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$AF, $91] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$26, $0D, $2B, $0D] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$AF, $73, $CD] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$28, $55, $46, $28, $71, $58, $76, $58, $46, $0A, $CD, $91] }
  emit SpcNotes, { events = [$A6, $BC] }
  emit SpcOctaveIncrement
  emit SpcADSRSustainRate, { value = $0B }
  emit SpcVibrato, { parameters = [$0C, $08, $FF] }
  emit SpcDelayedPitchParameter, { parameters = [$FF, $AB] }
  emit SpcNotes, { events = [$13] }
  emit SpcVibratoOff
  emit SpcJump, { target = (Song_Danger_Phrase02 & $FFFF) }

Song_Danger_Channel3:
  emit SpcNotes, { events = [$D1] }

Song_Danger_Phrase03:
  emit SpcLoopStart, { count = $01 }
  emit SpcPan, { pan = $90 }
  emit SpcPitchModulationOn
  emit SpcChannelVolume, { volume = $78 }
  emit SpcInstrument, { slot = $23 }
  emit SpcOctave, { octave = $07 }
  emit SpcNotes, { events = [$0C] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$B1, $A2, $93, $1B, $CF] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0C] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$B1, $A2, $93, $1B, $CF] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0C] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$B1, $A2, $93, $0A, $82, $19, $91, $28, $A0, $37, $AF] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0C] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$B1, $A2, $93, $1B, $CF] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0C] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$B1, $A2, $93, $1B, $CF] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0C] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$B1, $A2, $93, $0A, $82, $19, $91, $28, $A0, $37, $CD] }
  emit SpcLoopStart, { count = $01 }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0C] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$B1, $A2, $93, $1B, $CF] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0C] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$B1, $A2, $93, $1B, $CF] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0C] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$B1, $A2, $93, $0A, $82, $19, $91, $28, $A0, $37, $AF] }
  emit SpcLoopEnd
  emit SpcChannelVolume, { volume = $78 }
  emit SpcInstrument, { slot = $21 }
  emit SpcPan, { pan = $40 }
  emit SpcLoopStart, { count = $03 }
  emit SpcOctave, { octave = $04 }
  emit SpcNotes, { events = [$91, $C0, $CD, $CF, $91, $C0, $CD, $CF, $91, $C0, $CD, $CF] }
  emit SpcNotes, { events = [$91, $C0, $CF, $94, $A3, $B2] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0A, $C0, $CF, $0A, $C0, $CF] }
  emit SpcLoopEnd
  emit SpcLoopEnd
  emit SpcLoopStart, { count = $01 }
  emit SpcChannelVolume, { volume = $69 }
  emit SpcPan, { pan = $80 }
  emit SpcPitchSlide, { parameters = [$60, $80] }
  emit SpcOctave, { octave = $06 }
  emit SpcNotes, { events = [$1B, $2A, $75, $84, $B1, $57, $66] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0C, $1B] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$75, $84] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$2A, $39] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$93, $A2] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$48, $57, $48, $39] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$B1] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$39, $2A, $1B] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$84] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$1B, $0C] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$B1, $75, $B1, $A2, $93, $48, $2A, $39, $75, $84, $B1, $57] }
  emit SpcNotes, { events = [$66] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0C, $1B] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$75, $84] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$2A, $39] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$A2, $B1] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$57, $75, $66, $57, $1B, $57, $48, $39] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$A2] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$39, $2A, $1B] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$93] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$1B, $0C] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$B1, $75] }
  emit SpcPitchSlideOff
  emit SpcLoopEnd
  emit SpcNotes, { events = [$C3, $C3, $C3, $C3, $C3, $C3] }
  emit SpcPan, { pan = $80 }
  emit SpcOctave, { octave = $06 }
  emit SpcChannelVolume, { volume = $78 }
  emit SpcNotes, { events = [$92] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$47] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$38] }
  emit SpcChannelVolume, { volume = $6E }
  emit SpcNotes, { events = [$29, $83] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$1A] }
  emit SpcChannelVolume, { volume = $64 }
  emit SpcNotes, { events = [$0B] }
  emit SpcOctaveDecrement
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$B0] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$65] }
  emit SpcChannelVolume, { volume = $5A }
  emit SpcNotes, { events = [$56] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$A1, $92] }
  emit SpcChannelVolume, { volume = $32 }
  emit SpcNotes, { events = [$7B] }
  emit SpcChannelVolume, { volume = $46 }
  emit SpcNotes, { events = [$8D, $BA] }
  emit SpcChannelVolume, { volume = $50 }
  emit SpcNotes, { events = [$99] }
  emit SpcChannelVolume, { volume = $64 }
  emit SpcNotes, { events = [$A8] }
  emit SpcChannelVolume, { volume = $6E }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0D, $1C, $2B, $3A, $49, $58, $67, $85] }
  emit SpcLoopStart, { count = $01 }
  emit SpcOctave, { octave = $06 }
  emit SpcNotes, { events = [$26, $0A, $55, $26] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$71] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$08, $26, $71, $8F, $9E, $91] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0A] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$8F, $53, $71, $8F, $08, $53, $26] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$73] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0A] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$8B] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$46, $91, $53, $44, $07, $28, $23, $43, $64, $5F] }
  emit SpcLoopEnd
  emit SpcLoopStart, { count = $01 }
  emit SpcChannelVolume, { volume = $78 }
  emit SpcInstrument, { slot = $26 }
  emit SpcOctave, { octave = $05 }
  emit SpcNotes, { events = [$0A] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$73] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$AF] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0A] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$73, $0A] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0A] }
  emit SpcOctaveDecrement
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$73] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$A0, $91, $73, $08, $28, $55, $55, $0A] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$73] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$AF] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0A] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$73, $0A] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$46, $0A, $28, $0A] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$A0, $08, $28, $73, $55] }
  emit SpcLoopEnd
  emit SpcChannelVolume, { volume = $96 }
  emit SpcInstrument, { slot = $27 }
  emit SpcLoopStart, { count = $01 }
  emit SpcOctave, { octave = $05 }
  emit SpcNotes, { events = [$93, $CF, $93, $CF] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$2A, $CF, $48, $CF, $75, $CF, $93, $CF, $2A, $CF, $48, $CF] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$93, $CF, $93, $CF] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$2A, $CF, $48, $CF, $75, $CD, $CF] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$93, $CF, $93, $CF] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$2A, $CF, $48, $CF, $75, $CF, $93, $CF, $2A, $CF, $48, $CF] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$93, $CF, $93, $CF] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$2A, $CF, $48, $CF, $75, $CD, $CF] }
  emit SpcLoopEnd
  emit SpcChannelVolume, { volume = $71 }
  emit SpcInstrument, { slot = $21 }
  emit SpcPan, { pan = $D0 }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$0A] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$AF, $91] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$26, $0D, $2B, $0D] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$AF, $73, $CD] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$28, $55, $46, $28, $71, $58, $76, $58, $46, $0A, $CD, $91] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$5B, $BC] }
  emit SpcEchoOn
  emit SpcVibrato, { parameters = [$0C, $08, $FF] }
  emit SpcADSRSustainRate, { value = $0B }
  emit SpcDelayedPitchParameter, { parameters = [$FF, $DB] }
  emit SpcNotes, { events = [$7C] }
  emit SpcEchoOff
  emit SpcVibratoOff
  emit SpcJump, { target = (Song_Danger_Phrase03 & $FFFF) }

Song_Danger_Channel4:
  emit SpcNotes, { events = [$D1] }

Song_Danger_Phrase04:
  emit SpcLoopStart, { count = $01 }
  emit SpcPan, { pan = $80 }
  emit SpcPitchModulationOn
  emit SpcNotes, { events = [$C3, $C3, $C3] }
  emit SpcChannelVolume, { volume = $B4 }
  emit SpcInstrument, { slot = $28 }
  emit SpcNotes, { events = [$C4] }
  emit SpcOctave, { octave = $04 }
  emit SpcNotes, { events = [$1B, $2A, $39, $48, $57, $66, $75, $84] }
  emit SpcLoopStart, { count = $01 }
  emit SpcOctave, { octave = $03 }
  emit SpcNotes, { events = [$91] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$93, $93, $93, $CF, $91, $93, $93, $93, $CF] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$91] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$93, $93, $93, $CF, $91, $93, $93, $93, $CF] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0A, $0C, $CF, $0A, $0C, $CF] }
  emit SpcOctaveDecrement
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$91] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$93, $93, $93, $CF, $91, $93, $93, $93, $CF] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$91] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$93, $93, $93, $CF, $91, $93, $93, $93, $CF, $73, $75, $CF] }
  emit SpcNotes, { events = [$73, $75, $CF] }
  emit SpcLoopEnd
  emit SpcLoopEnd
  emit SpcNotes, { events = [$C3, $C3, $C3, $C3] }
  emit SpcLoopStart, { count = $01 }
  emit SpcChannelVolume, { volume = $73 }
  emit SpcInstrument, { slot = $20 }
  emit SpcPan, { pan = $C0 }
  emit SpcOctave, { octave = $07 }
  emit SpcNotes, { events = [$44, $37, $44, $37, $44, $37, $44, $37, $46, $CD, $71, $B6] }
  emit SpcNotes, { events = [$BE, $CD, $44, $37, $44, $37, $44, $37, $44, $37, $46, $CD] }
  emit SpcNotes, { events = [$7A] }
  emit SpcLoopEnd
  emit SpcNotes, { events = [$C3, $C3] }
  emit SpcLoopStart, { count = $01 }
  emit SpcPan, { pan = $80 }
  emit SpcChannelVolume, { volume = $B4 }
  emit SpcInstrument, { slot = $27 }
  emit SpcOctave, { octave = $05 }
  emit SpcNotes, { events = [$28, $28, $CD, $73, $CD, $91] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$28] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$0A, $28, $28, $CD, $73, $CD] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$28] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$37, $46, $55, $55, $CD, $91, $CD] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0A, $55, $0A] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$46, $46, $CD, $91, $CD] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$46, $0A] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$73, $A0, $64, $CD] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$19, $CD, $28, $37, $46, $55, $55, $CD, $46, $CD, $0A] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$73, $46, $28, $28, $CD, $73, $CD, $91] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0A] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$91] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$28, $28, $CD] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$28, $CD] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$91, $73, $CD] }
  emit SpcLoopEnd
  emit SpcLoopStart, { count = $01 }
  emit SpcChannelVolume, { volume = $64 }
  emit SpcInstrument, { slot = $26 }
  emit SpcPan, { pan = $70 }
  emit SpcOctave, { octave = $04 }
  emit SpcNotes, { events = [$07, $05, $BE] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$9D, $9E, $52] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$07, $05, $BE] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$9D, $9E, $53, $55] }
  emit SpcLoopEnd
  emit SpcNotes, { events = [$C3, $C4] }
  emit SpcChannelVolume, { volume = $96 }
  emit SpcInstrument, { slot = $28 }
  emit SpcPan, { pan = $80 }
  emit SpcOctave, { octave = $04 }
  emit SpcNotes, { events = [$93, $CF, $93, $CF, $93, $CF, $93, $CF, $93, $CF, $93, $CF] }
  emit SpcNotes, { events = [$93, $CF, $93, $CF, $93, $CF, $93, $CF, $93, $CF, $93, $CF] }
  emit SpcNotes, { events = [$93, $CF, $93, $CF, $93, $CF, $93, $CF, $93, $CF, $93, $CF] }
  emit SpcNotes, { events = [$93, $CF, $93, $CF, $93, $CF, $93, $CF, $93, $CF, $93, $CF] }
  emit SpcNotes, { events = [$93, $CF, $93, $CF, $93, $CF, $93, $CF] }
  emit SpcChannelVolume, { volume = $B4 }
  emit SpcInstrument, { slot = $27 }
  emit SpcNotes, { events = [$91] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$46, $91] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$AD] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$73, $AF, $0A, $CD] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0A] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$28, $91] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$28] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$44, $AF] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$46] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$55, $CD] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$55, $41] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$46, $46, $CD, $46, $CD] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$46, $CD] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$55, $46, $CD, $64, $64, $AF] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$19, $62] }
  emit SpcJump, { target = (Song_Danger_Phrase04 & $FFFF) }

Song_Danger_Channel5:
  emit SpcNotes, { events = [$D0] }

Song_Danger_Phrase05:
  emit SpcLoopStart, { count = $01 }
  emit SpcPan, { pan = $80 }
  emit SpcPitchModulationOn
  emit SpcNotes, { events = [$C3, $C3, $C3] }
  emit SpcChannelVolume, { volume = $96 }
  emit SpcInstrument, { slot = $20 }
  emit SpcPan, { pan = $C0 }
  emit SpcNotes, { events = [$C4] }
  emit SpcOctave, { octave = $06 }
  emit SpcNotes, { events = [$1B, $2A, $39, $48, $57, $66, $75, $84] }
  emit SpcLoopStart, { count = $03 }
  emit SpcChannelVolume, { volume = $78 }
  emit SpcNotes, { events = [$46, $CB, $46, $CB, $46, $CB, $46, $CB, $73, $CD, $73, $CD] }
  emit SpcLoopEnd
  emit SpcLoopEnd
  emit SpcLoopStart, { count = $01 }
  emit SpcPan, { pan = $01 }
  emit SpcPitchSlide, { parameters = [$60, $80] }
  emit SpcOctave, { octave = $06 }
  emit SpcNotes, { events = [$1B, $2A, $75, $84, $B1, $57, $66] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0C, $1B] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$75, $84] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$2A, $39] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$93, $A2] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$48, $57, $48, $39] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$B1] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$39, $2A, $1B] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$84] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$1B, $0C] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$B1, $75, $B1, $A2, $93, $48, $2A, $39, $75, $84, $B1, $57] }
  emit SpcNotes, { events = [$66] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0C, $1B] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$75, $84] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$2A, $39] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$A2, $B1] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$57, $75, $66, $57, $1B, $57, $48, $39] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$A2] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$39, $2A, $1B] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$93] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$1B, $0C] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$B1, $75] }
  emit SpcPitchSlideOff
  emit SpcLoopEnd
  emit SpcLoopStart, { count = $01 }
  emit SpcChannelVolume, { volume = $69 }
  emit SpcPan, { pan = $C0 }
  emit SpcOctave, { octave = $06 }
  emit SpcNotes, { events = [$9E, $91, $9E, $91, $9E, $91, $9E, $91, $A0, $CD] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$17, $B6, $BE, $CD] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$9E, $91, $9E, $91, $9E, $91, $9E, $91, $A0, $CD] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$20] }
  emit SpcLoopEnd
  emit SpcNotes, { events = [$C3, $C3] }
  emit SpcLoopStart, { count = $01 }
  emit SpcChannelVolume, { volume = $82 }
  emit SpcOctave, { octave = $06 }
  emit SpcNotes, { events = [$26, $0A, $55, $26] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$71] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$08, $26, $71, $8F, $9E, $91] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0A] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$8F, $53, $71, $8F, $08, $53, $26] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$73] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0A] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$8B] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$46, $91, $53, $44, $07, $28, $23] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$07, $28, $23] }
  emit SpcLoopEnd
  emit SpcLoopStart, { count = $01 }
  emit SpcPan, { pan = $80 }
  emit SpcOctave, { octave = $04 }
  emit SpcNotes, { events = [$70] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$07, $44, $28, $0A] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$A0, $9E, $91, $A0, $91, $70] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$07, $71, $55, $46, $28, $26, $46, $55, $28] }
  emit SpcLoopEnd
  emit SpcNotes, { events = [$C3, $C4] }
  emit SpcChannelVolume, { volume = $B4 }
  emit SpcPan, { pan = $C0 }
  emit SpcNotes, { events = [$C4, $CB, $75, $CF, $93, $CF, $93, $CF, $93, $CF, $93, $CF] }
  emit SpcNotes, { events = [$93, $CF, $93, $CF, $93, $CF] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$75, $CF, $93, $CF, $93, $CF, $93, $CF, $93, $CF, $93, $CF] }
  emit SpcChannelVolume, { volume = $69 }
  emit SpcPan, { pan = $80 }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$8E, $AA, $73, $CD, $73] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$25, $41, $0A, $CD] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$91, $A6, $BB] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$50, $BE] }
  emit SpcJump, { target = (Song_Danger_Phrase05 & $FFFF) }

Song_Danger_Channel6:
  emit SpcNotes, { events = [$D1] }

Song_Danger_Phrase06:
  emit SpcLoopStart, { count = $01 }
  emit SpcPan, { pan = $80 }
  emit SpcPitchModulationOn
  emit SpcNotes, { events = [$C3, $C3, $C3] }
  emit SpcChannelVolume, { volume = $96 }
  emit SpcInstrument, { slot = $20 }
  emit SpcPan, { pan = $C0 }
  emit SpcNotes, { events = [$C4] }
  emit SpcOctave, { octave = $05 }
  emit SpcNotes, { events = [$84, $93, $A2, $B1] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0C, $1B, $2A, $39] }
  emit SpcLoopStart, { count = $03 }
  emit SpcChannelVolume, { volume = $78 }
  emit SpcNotes, { events = [$28, $CB, $28, $CB, $28, $CB, $28, $CB, $55, $CD, $55, $CD] }
  emit SpcLoopEnd
  emit SpcLoopEnd
  emit SpcNotes, { events = [$C3, $C3, $C3, $C3] }
  emit SpcLoopStart, { count = $01 }
  emit SpcPan, { pan = $80 }
  emit SpcChannelVolume, { volume = $EB }
  emit SpcInstrument, { slot = $23 }
  emit SpcOctave, { octave = $05 }
  emit SpcNotes, { events = [$19, $82] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$19] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$0A, $73] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0A] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$19, $82] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$19] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$0A, $73] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0A, $19, $CD, $57, $57, $0C, $0C] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$84, $84, $48, $48, $39, $39, $0C, $0C] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$B1, $B1, $75, $75, $48, $48, $0C, $0C] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$93, $93, $57, $57] }
  emit SpcOctaveIncrement
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$19, $82] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$19] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$0A, $73] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0A] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$19, $82] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$19] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$0A, $73] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0A, $19, $CD, $84, $84, $39, $39] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$B1, $B1, $75, $75, $66, $66, $39, $39, $2A, $2A] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$A2, $A2] }
  emit SpcLoopEnd
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$8F, $C4, $CB, $C3] }
  emit SpcLoopStart, { count = $01 }
  emit SpcChannelVolume, { volume = $50 }
  emit SpcInstrument, { slot = $29 }
  emit SpcPan, { pan = $C0 }
  emit SpcOctave, { octave = $05 }
  emit SpcNotes, { events = [$26, $0A, $55, $26] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$71] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$08, $26, $71, $8F, $9E, $91] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0A] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$8F, $53, $71, $8F, $08, $53, $26] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$73] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0A] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$8B] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$46, $91, $53, $44, $07, $28, $23] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$07, $28, $23] }
  emit SpcLoopEnd
  emit SpcNotes, { events = [$C3, $C3, $C3, $C3] }
  emit SpcChannelVolume, { volume = $6E }
  emit SpcPan, { pan = $40 }
  emit SpcLoopStart, { count = $01 }
  emit SpcInstrument, { slot = $2A }
  emit SpcOctave, { octave = $05 }
  emit SpcNotes, { events = [$91, $CB, $71, $CB, $8F, $CD, $73, $CD] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0A, $CD] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$91, $CB, $71, $CB, $8F, $CD, $73, $CD] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0A, $CD] }
  emit SpcChannelVolume, { volume = $82 }
  emit SpcLoopEnd
  emit SpcChannelVolume, { volume = $46 }
  emit SpcInstrument, { slot = $22 }
  emit SpcNotes, { events = [$07, $23, $28, $CD, $28, $52, $6E, $28, $CD, $91, $A6, $BC] }
  emit SpcNotes, { events = [$7C] }
  emit SpcJump, { target = (Song_Danger_Phrase06 & $FFFF) }

Song_Danger_Channel7:
  emit SpcNotes, { events = [$D0] }

Song_Danger_Phrase07:
  emit SpcLoopStart, { count = $01 }
  emit SpcPan, { pan = $80 }
  emit SpcPitchModulationOn
  emit SpcNotes, { events = [$C3, $C3, $C3] }
  emit SpcChannelVolume, { volume = $96 }
  emit SpcInstrument, { slot = $20 }
  emit SpcPan, { pan = $80 }
  emit SpcNotes, { events = [$C4] }
  emit SpcOctave, { octave = $05 }
  emit SpcNotes, { events = [$1B, $2A, $39, $48, $57, $66, $75, $84] }
  emit SpcChannelVolume, { volume = $78 }
  emit SpcInstrument, { slot = $2A }
  emit SpcPan, { pan = $40 }
  emit SpcLoopStart, { count = $03 }
  emit SpcOctave, { octave = $06 }
  emit SpcNotes, { events = [$28] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$39, $39, $28, $CD, $39, $39, $28, $CD, $39, $39, $28, $CD] }
  emit SpcNotes, { events = [$66, $66, $28, $57, $57, $28, $48, $48, $28] }
  emit SpcLoopEnd
  emit SpcLoopEnd
  emit SpcLoopStart, { count = $01 }
  emit SpcChannelVolume, { volume = $B4 }
  emit SpcInstrument, { slot = $27 }
  emit SpcPan, { pan = $80 }
  emit SpcOctave, { octave = $05 }
  emit SpcNotes, { events = [$73] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$73] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$82] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$82] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$57, $57] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$55] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$73] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$73] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$A0] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$A0] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$75, $75] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$A0, $93, $CF, $82] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$66, $66, $28, $73] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$73] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$84, $84] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$82] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$57, $57] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$55] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$73] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$73, $37] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$28] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$28] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$0A] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$2A, $2A] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$55] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$57, $57, $64] }
  emit SpcLoopEnd
  emit SpcLoopStart, { count = $01 }
  emit SpcChannelVolume, { volume = $4B }
  emit SpcInstrument, { slot = $22 }
  emit SpcPan, { pan = $40 }
  emit SpcOctave, { octave = $05 }
  emit SpcNotes, { events = [$7F, $61, $7F, $61, $80, $AD, $B6, $BC, $7F, $61, $7F, $61] }
  emit SpcNotes, { events = [$80] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$02] }
  emit SpcLoopEnd
  emit SpcNotes, { events = [$92, $47, $38, $29, $83, $1A] }
  emit SpcChannelVolume, { volume = $3C }
  emit SpcNotes, { events = [$0B] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$B0] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$65, $56] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$A1, $92] }
  emit SpcChannelVolume, { volume = $28 }
  emit SpcNotes, { events = [$7B] }
  emit SpcChannelVolume, { volume = $32 }
  emit SpcNotes, { events = [$8D, $BA] }
  emit SpcChannelVolume, { volume = $3C }
  emit SpcNotes, { events = [$99] }
  emit SpcChannelVolume, { volume = $41 }
  emit SpcNotes, { events = [$A8] }
  emit SpcChannelVolume, { volume = $46 }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$09, $18] }
  emit SpcLoopStart, { count = $01 }
  emit SpcChannelVolume, { volume = $4B }
  emit SpcOctave, { octave = $06 }
  emit SpcNotes, { events = [$26, $0A, $55, $26] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$71, $8F, $9E, $8F, $53, $26, $46, $55, $71, $8F, $73, $55] }
  emit SpcNotes, { events = [$46, $28, $0A] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$A0] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$28, $55, $71, $55, $46, $50, $44, $73] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0A] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$8F, $71, $43, $55, $50, $C5] }
  emit SpcLoopEnd
  emit SpcLoopStart, { count = $01 }
  emit SpcChannelVolume, { volume = $28 }
  emit SpcPan, { pan = $E3 }
  emit SpcOctave, { octave = $05 }
  emit SpcNotes, { events = [$07, $41, $BE, $25] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$9B, $BE] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$07, $6E, $BE, $53, $46, $25] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$9E] }
  emit SpcLoopEnd
  emit SpcChannelVolume, { volume = $6E }
  emit SpcLoopStart, { count = $01 }
  emit SpcInstrument, { slot = $2A }
  emit SpcPan, { pan = $40 }
  emit SpcOctave, { octave = $05 }
  emit SpcNotes, { events = [$46, $28] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$91] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$26, $28] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$91] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$44] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$91] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$28, $0A, $73] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$73] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$46, $28] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$91] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$26, $28] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$91] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$44] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$91] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$28, $0A, $73] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$73] }
  emit SpcChannelVolume, { volume = $82 }
  emit SpcLoopEnd
  emit SpcChannelVolume, { volume = $46 }
  emit SpcInstrument, { slot = $22 }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$8E, $AA, $91, $CD, $91] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$25, $41] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$AF, $CD] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$64, $5B, $BC, $4F] }
  emit SpcJump, { target = (Song_Danger_Phrase07 & $FFFF) }

Song_Danger_Channel8:
  emit SpcNotes, { events = [$D1] }

Song_Danger_Phrase08:
  emit SpcLoopStart, { count = $01 }
  emit SpcPan, { pan = $70 }
  emit SpcPitchModulationOn
  emit SpcChannelVolume, { volume = $E0 }
  emit SpcInstrument, { slot = $23 }
  emit SpcOctave, { octave = $06 }
  emit SpcNotes, { events = [$0C] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$B1, $A2, $93, $1B, $CF] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0C] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$B1, $A2, $93, $1B, $CF] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0C] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$B1, $A2, $93, $0A, $82, $19, $91, $28, $A0, $37, $AF] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0C] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$B1, $A2, $93, $1B, $CF] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0C] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$B1, $A2, $93, $1B, $CF] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0C] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$B1, $A2, $93, $0A, $82, $19, $91, $28, $A0, $37, $CD] }
  emit SpcLoopStart, { count = $01 }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0C] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$B1, $A2, $93, $1B, $CF] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0C] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$B1, $A2, $93, $1B, $CF] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0C] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$B1, $A2, $93, $0A, $82, $19, $91, $28, $A0, $37, $AF] }
  emit SpcLoopEnd
  emit SpcLoopStart, { count = $03 }
  emit SpcChannelVolume, { volume = $78 }
  emit SpcInstrument, { slot = $20 }
  emit SpcPan, { pan = $B0 }
  emit SpcOctave, { octave = $05 }
  emit SpcNotes, { events = [$91, $CB, $91, $CB, $91, $CB, $91, $CB] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0A, $CD, $0A, $CD] }
  emit SpcLoopEnd
  emit SpcLoopEnd
  emit SpcChannelVolume, { volume = $4B }
  emit SpcInstrument, { slot = $22 }
  emit SpcPan, { pan = $40 }
  emit SpcOctave, { octave = $06 }
  emit SpcNotes, { events = [$26, $17, $53, $08] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$AD, $9E] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$44] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$8F, $80, $71] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$26] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$62, $53, $44] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$17] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$39, $66, $84] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0C, $26, $17, $53, $08] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$AD, $9E] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$44] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$8F, $80, $71] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$26] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$62, $53, $44] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0C] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$B1, $A2, $93, $84, $75, $66, $57] }
  emit SpcLoopStart, { count = $01 }
  emit SpcOctave, { octave = $05 }
  emit SpcNotes, { events = [$25, $07, $25, $07, $26, $53, $B6, $BC, $25, $07, $25, $07] }
  emit SpcNotes, { events = [$26, $5C] }
  emit SpcLoopEnd
  emit SpcNotes, { events = [$92, $47, $38, $29, $83, $1A] }
  emit SpcChannelVolume, { volume = $3C }
  emit SpcNotes, { events = [$0B] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$B0] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$65, $56] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$A1, $92] }
  emit SpcChannelVolume, { volume = $28 }
  emit SpcNotes, { events = [$7B] }
  emit SpcChannelVolume, { volume = $32 }
  emit SpcNotes, { events = [$8D, $BA] }
  emit SpcChannelVolume, { volume = $3C }
  emit SpcNotes, { events = [$99] }
  emit SpcChannelVolume, { volume = $41 }
  emit SpcNotes, { events = [$A8] }
  emit SpcChannelVolume, { volume = $46 }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$09, $18] }
  emit SpcLoopStart, { count = $01 }
  emit SpcChannelVolume, { volume = $4B }
  emit SpcOctave, { octave = $05 }
  emit SpcNotes, { events = [$8F, $73] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0A] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$8F, $44, $26, $53, $44, $08] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$9E] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0A, $28, $46, $0A] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$91] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0A] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$A0, $91, $73, $55, $46, $28, $55, $91, $9E, $91] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0A, $26, $46, $28, $08, $0A, $28, $08] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$8F, $70, $91, $8C] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$07, $28, $23] }
  emit SpcLoopEnd
  emit SpcLoopStart, { count = $01 }
  emit SpcChannelVolume, { volume = $28 }
  emit SpcPan, { pan = $20 }
  emit SpcOctave, { octave = $04 }
  emit SpcNotes, { events = [$70] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$05, $BE] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$9D, $50, $BE, $70] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$41, $BE, $26, $0A] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$9D, $53] }
  emit SpcLoopEnd
  emit SpcChannelVolume, { volume = $D2 }
  emit SpcInstrument, { slot = $23 }
  emit SpcPan, { pan = $80 }
  emit SpcNotes, { events = [$6B, $6D, $6B, $6D, $6B, $6D, $6B, $6D] }
  emit SpcChannelVolume, { volume = $46 }
  emit SpcInstrument, { slot = $22 }
  emit SpcPan, { pan = $40 }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$43, $6E, $64, $CD, $64, $9D] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$05] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$73, $CD] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$28, $2E, $BC, $13] }
  emit SpcJump, { target = (Song_Danger_Phrase08 & $FFFF) }

Song_Danger_End:
