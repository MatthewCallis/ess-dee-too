; SONG-39 - Meridian Dance.
  emit SpcSongHeader, {
    payload_bytes = Song_MeridianDance_End - Song_MeridianDance - 2,
    pointer_origin = (Song_MeridianDance_Channel1 & $FFFF),
    channel_starts = [
      (Song_MeridianDance_Channel1 & $FFFF), (Song_MeridianDance_Channel2 & $FFFF),
      (Song_MeridianDance_Channel3 & $FFFF), (Song_MeridianDance_Channel4 & $FFFF),
      (Song_MeridianDance_Channel5 & $FFFF), (Song_MeridianDance_Channel6 & $FFFF),
      (Song_MeridianDance_Channel7 & $FFFF), (Song_MeridianDance_Channel8 & $FFFF)
    ],
    channel_end = (Song_MeridianDance_End & $FFFF)
  }

Song_MeridianDance_Channel1:
  emit SpcTempo, { tempo = $9B }
  emit SpcGlobalVolume, { volume = $B4 }
  emit SpcFF88Parameter, { value = $21 }

Song_MeridianDance_Phrase01:
  emit SpcPan, { pan = $80 }
  emit SpcOctave, { octave = $05 }
  emit SpcLoopStart, { count = $01 }
  emit SpcChannelVolume, { volume = $A0 }
  emit SpcInstrument, { slot = $20 }
  emit SpcNotes, { events = [$73, $73, $73, $CA, $73, $CD, $73, $73, $73, $C8, $CD, $73] }
  emit SpcNotes, { events = [$73, $73, $CA, $73, $73, $73, $73, $73, $73, $C8] }
  emit SpcLoopEnd
  emit SpcLoopStart, { count = $02 }
  emit SpcNotes, { events = [$73, $73, $73, $CD] }
  emit SpcOctaveIncrement
  emit SpcChannelVolume, { volume = $FF }
  emit SpcInstrument, { slot = $21 }
  emit SpcNotes, { events = [$71] }
  emit SpcOctaveDecrement
  emit SpcChannelVolume, { volume = $A0 }
  emit SpcInstrument, { slot = $20 }
  emit SpcNotes, { events = [$73, $73, $73, $73, $73, $CD] }
  emit SpcLoopEnd
  emit SpcNotes, { events = [$73, $CA, $73, $CA] }
  emit SpcOctaveIncrement
  emit SpcChannelVolume, { volume = $FF }
  emit SpcInstrument, { slot = $21 }
  emit SpcNotes, { events = [$71] }
  emit SpcOctaveDecrement
  emit SpcChannelVolume, { volume = $A0 }
  emit SpcInstrument, { slot = $20 }
  emit SpcNotes, { events = [$74, $74, $74, $73, $73, $73, $CD, $C5] }
  emit SpcOctaveIncrement
  emit SpcChannelVolume, { volume = $FF }
  emit SpcInstrument, { slot = $21 }
  emit SpcNotes, { events = [$6E] }
  emit SpcLoopStart, { count = $02 }
  emit SpcOctave, { octave = $05 }
  emit SpcChannelVolume, { volume = $A0 }
  emit SpcInstrument, { slot = $20 }
  emit SpcNotes, { events = [$73, $70] }
  emit SpcOctaveIncrement
  emit SpcChannelVolume, { volume = $FF }
  emit SpcInstrument, { slot = $21 }
  emit SpcNotes, { events = [$6E] }
  emit SpcOctaveDecrement
  emit SpcChannelVolume, { volume = $A0 }
  emit SpcInstrument, { slot = $20 }
  emit SpcNotes, { events = [$71, $71] }
  emit SpcOctaveIncrement
  emit SpcChannelVolume, { volume = $FF }
  emit SpcInstrument, { slot = $21 }
  emit SpcNotes, { events = [$6E] }
  emit SpcLoopEnd
  emit SpcOctave, { octave = $05 }
  emit SpcChannelVolume, { volume = $A0 }
  emit SpcInstrument, { slot = $20 }
  emit SpcNotes, { events = [$73, $70] }
  emit SpcOctaveIncrement
  emit SpcChannelVolume, { volume = $FF }
  emit SpcInstrument, { slot = $21 }
  emit SpcNotes, { events = [$6E] }
  emit SpcOctaveDecrement
  emit SpcChannelVolume, { volume = $A0 }
  emit SpcInstrument, { slot = $20 }
  emit SpcNotes, { events = [$71, $71] }
  emit SpcOctaveIncrement
  emit SpcChannelVolume, { volume = $FF }
  emit SpcInstrument, { slot = $21 }
  emit SpcNotes, { events = [$71] }
  emit SpcOctaveDecrement
  emit SpcChannelVolume, { volume = $A0 }
  emit SpcInstrument, { slot = $20 }
  emit SpcNotes, { events = [$74, $74, $74] }
  emit SpcLoopStart, { count = $02 }
  emit SpcChannelVolume, { volume = $A0 }
  emit SpcInstrument, { slot = $20 }
  emit SpcOctave, { octave = $05 }
  emit SpcNotes, { events = [$73, $70] }
  emit SpcOctaveIncrement
  emit SpcChannelVolume, { volume = $FF }
  emit SpcInstrument, { slot = $21 }
  emit SpcNotes, { events = [$6E] }
  emit SpcOctaveDecrement
  emit SpcChannelVolume, { volume = $A0 }
  emit SpcInstrument, { slot = $20 }
  emit SpcNotes, { events = [$71, $71] }
  emit SpcOctaveIncrement
  emit SpcChannelVolume, { volume = $FF }
  emit SpcInstrument, { slot = $21 }
  emit SpcNotes, { events = [$6E] }
  emit SpcLoopEnd
  emit SpcOctaveDecrement
  emit SpcChannelVolume, { volume = $A0 }
  emit SpcInstrument, { slot = $20 }
  emit SpcNotes, { events = [$73, $70] }
  emit SpcOctaveIncrement
  emit SpcChannelVolume, { volume = $FF }
  emit SpcInstrument, { slot = $21 }
  emit SpcNotes, { events = [$6E] }
  emit SpcOctaveDecrement
  emit SpcChannelVolume, { volume = $A0 }
  emit SpcInstrument, { slot = $20 }
  emit SpcNotes, { events = [$71] }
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
  emit SpcNotes, { events = [$71, $73] }
  emit SpcLoopStart, { count = $02 }
  emit SpcOctave, { octave = $05 }
  emit SpcChannelVolume, { volume = $A0 }
  emit SpcInstrument, { slot = $20 }
  emit SpcNotes, { events = [$73, $70] }
  emit SpcOctaveIncrement
  emit SpcChannelVolume, { volume = $FF }
  emit SpcInstrument, { slot = $21 }
  emit SpcNotes, { events = [$6E] }
  emit SpcOctaveDecrement
  emit SpcChannelVolume, { volume = $A0 }
  emit SpcInstrument, { slot = $20 }
  emit SpcNotes, { events = [$71, $71] }
  emit SpcOctaveIncrement
  emit SpcChannelVolume, { volume = $FF }
  emit SpcInstrument, { slot = $21 }
  emit SpcNotes, { events = [$6E] }
  emit SpcLoopEnd
  emit SpcOctaveDecrement
  emit SpcChannelVolume, { volume = $A0 }
  emit SpcInstrument, { slot = $20 }
  emit SpcNotes, { events = [$73, $70] }
  emit SpcOctaveIncrement
  emit SpcChannelVolume, { volume = $FF }
  emit SpcInstrument, { slot = $21 }
  emit SpcNotes, { events = [$6E] }
  emit SpcOctaveDecrement
  emit SpcChannelVolume, { volume = $A0 }
  emit SpcInstrument, { slot = $20 }
  emit SpcNotes, { events = [$71, $71] }
  emit SpcOctaveIncrement
  emit SpcChannelVolume, { volume = $FF }
  emit SpcInstrument, { slot = $21 }
  emit SpcNotes, { events = [$71] }
  emit SpcOctaveDecrement
  emit SpcChannelVolume, { volume = $A0 }
  emit SpcInstrument, { slot = $20 }
  emit SpcNotes, { events = [$74, $74, $74] }
  emit SpcLoopStart, { count = $02 }
  emit SpcOctave, { octave = $05 }
  emit SpcChannelVolume, { volume = $A0 }
  emit SpcInstrument, { slot = $20 }
  emit SpcNotes, { events = [$73, $70] }
  emit SpcOctaveIncrement
  emit SpcChannelVolume, { volume = $FF }
  emit SpcInstrument, { slot = $21 }
  emit SpcNotes, { events = [$6E] }
  emit SpcOctaveDecrement
  emit SpcChannelVolume, { volume = $A0 }
  emit SpcInstrument, { slot = $20 }
  emit SpcNotes, { events = [$71, $71] }
  emit SpcOctaveIncrement
  emit SpcChannelVolume, { volume = $FF }
  emit SpcInstrument, { slot = $21 }
  emit SpcNotes, { events = [$6E] }
  emit SpcLoopEnd
  emit SpcOctave, { octave = $05 }
  emit SpcChannelVolume, { volume = $A0 }
  emit SpcInstrument, { slot = $20 }
  emit SpcNotes, { events = [$73, $73] }
  emit SpcOctaveIncrement
  emit SpcChannelVolume, { volume = $FF }
  emit SpcInstrument, { slot = $21 }
  emit SpcNotes, { events = [$71] }
  emit SpcOctaveDecrement
  emit SpcChannelVolume, { volume = $A0 }
  emit SpcInstrument, { slot = $20 }
  emit SpcNotes, { events = [$73, $73] }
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
  emit SpcNotes, { events = [$73, $71, $71] }
  emit SpcOctaveDecrement
  emit SpcChannelVolume, { volume = $A0 }
  emit SpcInstrument, { slot = $20 }
  emit SpcNotes, { events = [$74, $74, $74] }
  emit SpcOctaveIncrement
  emit SpcChannelVolume, { volume = $FF }
  emit SpcInstrument, { slot = $21 }
  emit SpcNotes, { events = [$6D] }
  emit SpcOctaveDecrement
  emit SpcChannelVolume, { volume = $A0 }
  emit SpcInstrument, { slot = $20 }
  emit SpcNotes, { events = [$6E, $73, $73] }
  emit SpcOctaveIncrement
  emit SpcChannelVolume, { volume = $FF }
  emit SpcInstrument, { slot = $21 }
  emit SpcNotes, { events = [$6E, $71] }
  emit SpcOctaveDecrement
  emit SpcChannelVolume, { volume = $A0 }
  emit SpcInstrument, { slot = $20 }
  emit SpcNotes, { events = [$6E, $6E, $74, $74, $74] }
  emit SpcOctaveIncrement
  emit SpcChannelVolume, { volume = $FF }
  emit SpcInstrument, { slot = $21 }
  emit SpcNotes, { events = [$6E, $6D] }
  emit SpcOctaveDecrement
  emit SpcChannelVolume, { volume = $A0 }
  emit SpcInstrument, { slot = $20 }
  emit SpcNotes, { events = [$6E, $73, $73] }
  emit SpcOctaveIncrement
  emit SpcChannelVolume, { volume = $FF }
  emit SpcInstrument, { slot = $21 }
  emit SpcNotes, { events = [$6E, $71] }
  emit SpcOctaveDecrement
  emit SpcChannelVolume, { volume = $A0 }
  emit SpcInstrument, { slot = $20 }
  emit SpcNotes, { events = [$6E, $6E, $74, $74, $74] }
  emit SpcOctaveIncrement
  emit SpcChannelVolume, { volume = $FF }
  emit SpcInstrument, { slot = $21 }
  emit SpcNotes, { events = [$71] }
  emit SpcOctaveDecrement
  emit SpcChannelVolume, { volume = $A0 }
  emit SpcInstrument, { slot = $20 }
  emit SpcNotes, { events = [$71, $6D, $71] }
  emit SpcOctaveIncrement
  emit SpcChannelVolume, { volume = $FF }
  emit SpcInstrument, { slot = $21 }
  emit SpcNotes, { events = [$6E] }
  emit SpcOctaveDecrement
  emit SpcChannelVolume, { volume = $A0 }
  emit SpcInstrument, { slot = $20 }
  emit SpcNotes, { events = [$6E, $71, $6E, $73, $73] }
  emit SpcOctaveIncrement
  emit SpcChannelVolume, { volume = $FF }
  emit SpcInstrument, { slot = $21 }
  emit SpcNotes, { events = [$6E] }
  emit SpcOctaveDecrement
  emit SpcChannelVolume, { volume = $A0 }
  emit SpcInstrument, { slot = $20 }
  emit SpcNotes, { events = [$71, $CB, $73, $CA, $73, $CA, $73, $CA, $73, $CA, $73, $CA] }
  emit SpcNotes, { events = [$73, $CA, $73, $CB, $73] }
  emit SpcOctaveIncrement
  emit SpcChannelVolume, { volume = $FF }
  emit SpcInstrument, { slot = $21 }
  emit SpcNotes, { events = [$70] }
  emit SpcOctaveDecrement
  emit SpcChannelVolume, { volume = $A0 }
  emit SpcInstrument, { slot = $20 }
  emit SpcNotes, { events = [$73, $73, $CA, $73, $CA, $73, $CA, $73, $CA, $73, $CA, $73] }
  emit SpcNotes, { events = [$CA, $73, $73] }
  emit SpcOctaveIncrement
  emit SpcChannelVolume, { volume = $FF }
  emit SpcInstrument, { slot = $21 }
  emit SpcNotes, { events = [$71] }
  emit SpcOctaveDecrement
  emit SpcChannelVolume, { volume = $A0 }
  emit SpcInstrument, { slot = $20 }
  emit SpcNotes, { events = [$73, $73, $73, $CD, $73, $CA, $73, $CA, $73, $CA, $73, $CA] }
  emit SpcNotes, { events = [$73, $CA, $73, $CA, $73, $CB, $73] }
  emit SpcOctaveIncrement
  emit SpcChannelVolume, { volume = $FF }
  emit SpcInstrument, { slot = $21 }
  emit SpcNotes, { events = [$70] }
  emit SpcOctaveDecrement
  emit SpcChannelVolume, { volume = $A0 }
  emit SpcInstrument, { slot = $20 }
  emit SpcNotes, { events = [$73, $73, $CA, $73, $CA, $73, $CA, $73, $CA, $73, $CA, $73] }
  emit SpcNotes, { events = [$CA, $73, $73] }
  emit SpcOctaveIncrement
  emit SpcChannelVolume, { volume = $FF }
  emit SpcInstrument, { slot = $21 }
  emit SpcNotes, { events = [$71] }
  emit SpcOctaveDecrement
  emit SpcChannelVolume, { volume = $A0 }
  emit SpcInstrument, { slot = $20 }
  emit SpcNotes, { events = [$73, $73, $73, $73] }
  emit SpcOctaveIncrement
  emit SpcChannelVolume, { volume = $FF }
  emit SpcInstrument, { slot = $21 }
  emit SpcNotes, { events = [$6E] }
  emit SpcLoopStart, { count = $01 }
  emit SpcOctave, { octave = $05 }
  emit SpcChannelVolume, { volume = $A0 }
  emit SpcInstrument, { slot = $20 }
  emit SpcNotes, { events = [$71, $CB] }
  emit SpcOctaveIncrement
  emit SpcChannelVolume, { volume = $FF }
  emit SpcInstrument, { slot = $21 }
  emit SpcNotes, { events = [$71] }
  emit SpcOctaveDecrement
  emit SpcChannelVolume, { volume = $A0 }
  emit SpcInstrument, { slot = $20 }
  emit SpcNotes, { events = [$71, $CB, $71] }
  emit SpcOctaveIncrement
  emit SpcChannelVolume, { volume = $FF }
  emit SpcInstrument, { slot = $21 }
  emit SpcNotes, { events = [$71] }
  emit SpcOctaveDecrement
  emit SpcChannelVolume, { volume = $A0 }
  emit SpcInstrument, { slot = $20 }
  emit SpcNotes, { events = [$71, $71, $CB] }
  emit SpcOctaveIncrement
  emit SpcChannelVolume, { volume = $FF }
  emit SpcInstrument, { slot = $21 }
  emit SpcNotes, { events = [$71] }
  emit SpcOctaveDecrement
  emit SpcChannelVolume, { volume = $A0 }
  emit SpcInstrument, { slot = $20 }
  emit SpcNotes, { events = [$71, $CB, $71] }
  emit SpcOctaveIncrement
  emit SpcChannelVolume, { volume = $FF }
  emit SpcInstrument, { slot = $21 }
  emit SpcNotes, { events = [$71, $CB] }
  emit SpcOctaveDecrement
  emit SpcChannelVolume, { volume = $A0 }
  emit SpcInstrument, { slot = $20 }
  emit SpcNotes, { events = [$71, $CB] }
  emit SpcOctaveIncrement
  emit SpcChannelVolume, { volume = $FF }
  emit SpcInstrument, { slot = $21 }
  emit SpcNotes, { events = [$71] }
  emit SpcOctaveDecrement
  emit SpcChannelVolume, { volume = $A0 }
  emit SpcInstrument, { slot = $20 }
  emit SpcNotes, { events = [$71, $CB, $71] }
  emit SpcOctaveIncrement
  emit SpcChannelVolume, { volume = $FF }
  emit SpcInstrument, { slot = $21 }
  emit SpcNotes, { events = [$71] }
  emit SpcOctaveDecrement
  emit SpcChannelVolume, { volume = $A0 }
  emit SpcInstrument, { slot = $20 }
  emit SpcNotes, { events = [$71, $71, $CB] }
  emit SpcOctaveIncrement
  emit SpcChannelVolume, { volume = $FF }
  emit SpcInstrument, { slot = $21 }
  emit SpcNotes, { events = [$71] }
  emit SpcOctaveDecrement
  emit SpcChannelVolume, { volume = $A0 }
  emit SpcInstrument, { slot = $20 }
  emit SpcNotes, { events = [$71, $CB, $71] }
  emit SpcOctaveIncrement
  emit SpcChannelVolume, { volume = $FF }
  emit SpcInstrument, { slot = $21 }
  emit SpcNotes, { events = [$71, $CB] }
  emit SpcOctaveDecrement
  emit SpcChannelVolume, { volume = $A0 }
  emit SpcInstrument, { slot = $20 }
  emit SpcNotes, { events = [$71, $CB] }
  emit SpcOctaveIncrement
  emit SpcChannelVolume, { volume = $FF }
  emit SpcInstrument, { slot = $21 }
  emit SpcNotes, { events = [$71] }
  emit SpcOctaveDecrement
  emit SpcChannelVolume, { volume = $A0 }
  emit SpcInstrument, { slot = $20 }
  emit SpcNotes, { events = [$71, $CB, $71] }
  emit SpcOctaveIncrement
  emit SpcChannelVolume, { volume = $FF }
  emit SpcInstrument, { slot = $21 }
  emit SpcNotes, { events = [$71, $CB] }
  emit SpcOctaveDecrement
  emit SpcChannelVolume, { volume = $A0 }
  emit SpcInstrument, { slot = $20 }
  emit SpcNotes, { events = [$71, $CB] }
  emit SpcOctaveIncrement
  emit SpcChannelVolume, { volume = $FF }
  emit SpcInstrument, { slot = $21 }
  emit SpcNotes, { events = [$71] }
  emit SpcOctaveDecrement
  emit SpcChannelVolume, { volume = $A0 }
  emit SpcInstrument, { slot = $20 }
  emit SpcNotes, { events = [$71, $CB, $71] }
  emit SpcOctaveIncrement
  emit SpcChannelVolume, { volume = $FF }
  emit SpcInstrument, { slot = $21 }
  emit SpcNotes, { events = [$71] }
  emit SpcOctaveDecrement
  emit SpcChannelVolume, { volume = $A0 }
  emit SpcInstrument, { slot = $20 }
  emit SpcNotes, { events = [$71, $71, $CB] }
  emit SpcOctaveIncrement
  emit SpcChannelVolume, { volume = $FF }
  emit SpcInstrument, { slot = $21 }
  emit SpcNotes, { events = [$71] }
  emit SpcOctaveDecrement
  emit SpcChannelVolume, { volume = $A0 }
  emit SpcInstrument, { slot = $20 }
  emit SpcNotes, { events = [$71, $CB, $71] }
  emit SpcOctaveIncrement
  emit SpcChannelVolume, { volume = $FF }
  emit SpcInstrument, { slot = $21 }
  emit SpcNotes, { events = [$71, $CB] }
  emit SpcOctaveDecrement
  emit SpcChannelVolume, { volume = $A0 }
  emit SpcInstrument, { slot = $20 }
  emit SpcNotes, { events = [$71, $71] }
  emit SpcOctaveIncrement
  emit SpcChannelVolume, { volume = $FF }
  emit SpcInstrument, { slot = $21 }
  emit SpcNotes, { events = [$71] }
  emit SpcOctaveDecrement
  emit SpcChannelVolume, { volume = $A0 }
  emit SpcInstrument, { slot = $20 }
  emit SpcNotes, { events = [$71, $CB, $71] }
  emit SpcOctaveIncrement
  emit SpcChannelVolume, { volume = $FF }
  emit SpcInstrument, { slot = $21 }
  emit SpcNotes, { events = [$71] }
  emit SpcOctaveDecrement
  emit SpcChannelVolume, { volume = $A0 }
  emit SpcInstrument, { slot = $20 }
  emit SpcNotes, { events = [$71] }
  emit SpcLoopEnd
  emit SpcLoopStart, { count = $01 }
  emit SpcNotes, { events = [$6E, $71, $6E, $71] }
  emit SpcOctaveIncrement
  emit SpcChannelVolume, { volume = $FF }
  emit SpcInstrument, { slot = $21 }
  emit SpcNotes, { events = [$6E] }
  emit SpcOctaveDecrement
  emit SpcChannelVolume, { volume = $A0 }
  emit SpcInstrument, { slot = $20 }
  emit SpcNotes, { events = [$71, $6E, $6E, $71] }
  emit SpcOctaveIncrement
  emit SpcChannelVolume, { volume = $FF }
  emit SpcInstrument, { slot = $21 }
  emit SpcNotes, { events = [$6E] }
  emit SpcOctaveDecrement
  emit SpcChannelVolume, { volume = $A0 }
  emit SpcInstrument, { slot = $20 }
  emit SpcNotes, { events = [$6E, $71, $6E, $71] }
  emit SpcOctaveIncrement
  emit SpcChannelVolume, { volume = $FF }
  emit SpcInstrument, { slot = $21 }
  emit SpcNotes, { events = [$6E] }
  emit SpcOctaveDecrement
  emit SpcChannelVolume, { volume = $A0 }
  emit SpcInstrument, { slot = $20 }
  emit SpcNotes, { events = [$71, $6E, $6E, $73, $73] }
  emit SpcOctaveIncrement
  emit SpcChannelVolume, { volume = $FF }
  emit SpcInstrument, { slot = $21 }
  emit SpcNotes, { events = [$71] }
  emit SpcOctaveDecrement
  emit SpcChannelVolume, { volume = $A0 }
  emit SpcInstrument, { slot = $20 }
  emit SpcNotes, { events = [$71] }
  emit SpcLoopEnd
  emit SpcOctaveIncrement
  emit SpcChannelVolume, { volume = $FF }
  emit SpcInstrument, { slot = $21 }
  emit SpcNotes, { events = [$6D, $C8] }
  emit SpcOctaveDecrement
  emit SpcChannelVolume, { volume = $A0 }
  emit SpcInstrument, { slot = $20 }
  emit SpcNotes, { events = [$71, $C8, $CB, $71, $CB, $71] }
  emit SpcOctaveIncrement
  emit SpcChannelVolume, { volume = $FF }
  emit SpcInstrument, { slot = $21 }
  emit SpcNotes, { events = [$72] }
  emit SpcOctaveDecrement
  emit SpcChannelVolume, { volume = $A0 }
  emit SpcInstrument, { slot = $20 }
  emit SpcNotes, { events = [$72, $72, $6E] }
  emit SpcOctaveIncrement
  emit SpcChannelVolume, { volume = $FF }
  emit SpcInstrument, { slot = $21 }
  emit SpcNotes, { events = [$6D, $C8] }
  emit SpcOctaveDecrement
  emit SpcChannelVolume, { volume = $A0 }
  emit SpcInstrument, { slot = $20 }
  emit SpcNotes, { events = [$71, $C8, $CB, $71, $CB, $71] }
  emit SpcOctaveIncrement
  emit SpcChannelVolume, { volume = $FF }
  emit SpcInstrument, { slot = $21 }
  emit SpcNotes, { events = [$72] }
  emit SpcOctaveDecrement
  emit SpcChannelVolume, { volume = $A0 }
  emit SpcInstrument, { slot = $20 }
  emit SpcNotes, { events = [$72, $72, $6E, $6B, $BA, $6F, $6F, $6A, $6E, $69, $69, $C3] }
  emit SpcNotes, { events = [$C4, $C8] }
  emit SpcJump, { target = (Song_MeridianDance_Phrase01 & $FFFF) }

Song_MeridianDance_Channel2:
  emit SpcPan, { pan = $80 }
  emit SpcChannelVolume, { volume = $78 }
  emit SpcInstrument, { slot = $22 }
  emit SpcNotes, { events = [$C3, $C3, $C3, $C3, $C4, $C4, $C4, $C3, $C5] }
  emit SpcOctave, { octave = $06 }
  emit SpcNotes, { events = [$71, $74, $74, $74] }
  emit SpcLoopStart, { count = $03 }
  emit SpcNotes, { events = [$73, $CD, $73, $73, $73, $CD, $73, $73, $73, $CD, $73, $73] }
  emit SpcNotes, { events = [$73, $CD, $73, $73, $73, $CD, $73, $73, $73, $CD, $73, $73] }
  emit SpcNotes, { events = [$73, $CD, $73, $73, $73, $73, $73, $73, $73, $CD, $73, $73] }
  emit SpcNotes, { events = [$73, $CD, $73, $73, $73, $CD, $73, $73, $73, $CD, $73, $73] }
  emit SpcNotes, { events = [$73, $CD, $73, $73, $73, $CD, $73, $73, $73, $CD, $73, $73] }
  emit SpcNotes, { events = [$74, $74, $74, $73, $73] }
  emit SpcLoopEnd
  emit SpcPan, { pan = $A0 }
  emit SpcChannelVolume, { volume = $96 }
  emit SpcInstrument, { slot = $28 }
  emit SpcADSRSustainRate, { value = $08 }
  emit SpcPitchModulationOn
  emit SpcOctave, { octave = $06 }
  emit SpcNotes, { events = [$6E, $53, $44, $50, $23, $05, $23, $32, $05, $14] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$9E] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$08, $14, $50, $5F, $32, $9B, $5F, $4B, $8B, $9E] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$02] }
  emit SpcPan, { pan = $80 }
  emit SpcChannelVolume, { volume = $78 }
  emit SpcInstrument, { slot = $22 }
  emit SpcPitchModulationOff
  emit SpcLoopStart, { count = $03 }
  emit SpcOctave, { octave = $06 }
  emit SpcNotes, { events = [$73, $73, $73, $73, $73, $73, $73, $CB, $73, $73, $73, $73] }
  emit SpcNotes, { events = [$CB, $73, $CD, $73, $73, $73, $73, $73, $73, $73, $CD, $73] }
  emit SpcNotes, { events = [$73, $73, $73, $73, $73, $CD] }
  emit SpcLoopEnd
  emit SpcPan, { pan = $02 }
  emit SpcPanRamp, { parameters = [$2C, $C0] }
  emit SpcPitchModulationOn
  emit SpcChannelVolume, { volume = $D2 }
  emit SpcNotes, { events = [$0C, $0C, $0C, $0C, $0C, $0C, $0C, $0C] }
  emit SpcPan, { pan = $80 }
  emit SpcPitchModulationOff
  emit SpcChannelVolume, { volume = $78 }
  emit SpcLoopStart, { count = $01 }
  emit SpcLoopStart, { count = $06 }
  emit SpcOctave, { octave = $06 }
  emit SpcNotes, { events = [$73, $CD, $73, $73, $73, $CD, $73, $73, $73, $CD, $73, $73] }
  emit SpcNotes, { events = [$73, $CD, $73, $73] }
  emit SpcLoopEnd
  emit SpcNotes, { events = [$73, $CD, $73, $73, $73, $CD, $73, $73, $73, $CD, $73, $73] }
  emit SpcNotes, { events = [$73, $73, $73, $73] }
  emit SpcLoopEnd
  emit SpcLoopStart, { count = $02 }
  emit SpcChannelVolume, { volume = $78 }
  emit SpcNotes, { events = [$71] }
  emit SpcChannelVolume, { volume = $32 }
  emit SpcNotes, { events = [$71] }
  emit SpcChannelVolume, { volume = $55 }
  emit SpcNotes, { events = [$71] }
  emit SpcChannelVolume, { volume = $78 }
  emit SpcNotes, { events = [$71] }
  emit SpcChannelVolume, { volume = $32 }
  emit SpcNotes, { events = [$71] }
  emit SpcChannelVolume, { volume = $55 }
  emit SpcNotes, { events = [$71] }
  emit SpcChannelVolume, { volume = $78 }
  emit SpcNotes, { events = [$71] }
  emit SpcChannelVolume, { volume = $32 }
  emit SpcNotes, { events = [$71] }
  emit SpcChannelVolume, { volume = $78 }
  emit SpcNotes, { events = [$71, $71] }
  emit SpcChannelVolume, { volume = $32 }
  emit SpcNotes, { events = [$71] }
  emit SpcChannelVolume, { volume = $78 }
  emit SpcNotes, { events = [$71] }
  emit SpcChannelVolume, { volume = $32 }
  emit SpcNotes, { events = [$71] }
  emit SpcChannelVolume, { volume = $55 }
  emit SpcNotes, { events = [$71] }
  emit SpcChannelVolume, { volume = $78 }
  emit SpcNotes, { events = [$71] }
  emit SpcChannelVolume, { volume = $32 }
  emit SpcNotes, { events = [$71] }
  emit SpcLoopEnd
  emit SpcChannelVolume, { volume = $78 }
  emit SpcNotes, { events = [$71] }
  emit SpcChannelVolume, { volume = $32 }
  emit SpcNotes, { events = [$71] }
  emit SpcChannelVolume, { volume = $55 }
  emit SpcNotes, { events = [$71] }
  emit SpcChannelVolume, { volume = $78 }
  emit SpcNotes, { events = [$71] }
  emit SpcChannelVolume, { volume = $32 }
  emit SpcNotes, { events = [$71] }
  emit SpcChannelVolume, { volume = $55 }
  emit SpcNotes, { events = [$71] }
  emit SpcChannelVolume, { volume = $78 }
  emit SpcNotes, { events = [$71] }
  emit SpcChannelVolume, { volume = $32 }
  emit SpcNotes, { events = [$71] }
  emit SpcChannelVolume, { volume = $78 }
  emit SpcNotes, { events = [$71, $71] }
  emit SpcChannelVolume, { volume = $32 }
  emit SpcNotes, { events = [$71] }
  emit SpcChannelVolume, { volume = $78 }
  emit SpcNotes, { events = [$71] }
  emit SpcChannelVolume, { volume = $32 }
  emit SpcNotes, { events = [$71] }
  emit SpcChannelVolume, { volume = $64 }
  emit SpcNotes, { events = [$73, $73, $73] }
  emit SpcChannelVolume, { volume = $A0 }
  emit SpcNotes, { events = [$73, $73, $73] }
  emit SpcChannelVolume, { volume = $A0 }
  emit SpcInstrument, { slot = $20 }
  emit SpcNotes, { events = [$71, $CB] }
  emit SpcChannelVolume, { volume = $78 }
  emit SpcInstrument, { slot = $22 }
  emit SpcNotes, { events = [$71, $CB, $71, $CB, $71, $CB, $71, $CB, $71, $CB, $72, $72] }
  emit SpcNotes, { events = [$72, $71, $CB] }
  emit SpcChannelVolume, { volume = $A0 }
  emit SpcInstrument, { slot = $20 }
  emit SpcNotes, { events = [$71, $CB] }
  emit SpcChannelVolume, { volume = $78 }
  emit SpcInstrument, { slot = $22 }
  emit SpcNotes, { events = [$71, $CB, $71, $CB, $71, $CB, $71, $CB, $71, $CB, $72, $72] }
  emit SpcNotes, { events = [$72, $71, $CB] }
  emit SpcPan, { pan = $C0 }
  emit SpcChannelVolume, { volume = $AF }
  emit SpcInstrument, { slot = $28 }
  emit SpcADSRSustainRate, { value = $08 }
  emit SpcPitchModulationOn
  emit SpcNotes, { events = [$31, $19, $0A, $11, $13] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$AF, $A0, $AA, $7D, $9B, $AA, $5F, $41] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$A7] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$11, $2D, $B4] }
  emit SpcPitchModulationOff
  emit SpcJump, { target = (Song_MeridianDance_Channel2 & $FFFF) }

Song_MeridianDance_Channel3:
  emit SpcPan, { pan = $80 }
  emit SpcChannelVolume, { volume = $DC }
  emit SpcInstrument, { slot = $23 }
  emit SpcPitchModulationOn
  emit SpcNotes, { events = [$C3, $C3, $C3, $C3, $C8] }
  emit SpcOctave, { octave = $06 }
  emit SpcNotes, { events = [$02, $C8, $02, $C8, $02, $05, $05, $02, $B5, $C3, $C3, $C3] }
  emit SpcNotes, { events = [$C3, $C3, $C3, $C3, $C3, $C3, $C3, $C3, $C3, $C3, $C3, $C3] }
  emit SpcNotes, { events = [$C3, $00, $00, $00] }
  emit SpcChannelVolume, { volume = $B4 }
  emit SpcNotes, { events = [$00, $C3, $C3, $C3, $C3, $C3, $C3, $C3, $C3, $C3, $C3, $C8] }
  emit SpcNotes, { events = [$C3, $C3, $C3, $C3, $C3, $C3, $C3, $C3, $C3, $C3, $C3, $C3] }
  emit SpcNotes, { events = [$C3, $C3, $C3, $C3] }
  emit SpcPan, { pan = $C0 }
  emit SpcChannelVolume, { volume = $AA }
  emit SpcInstrument, { slot = $28 }
  emit SpcADSRSustainRate, { value = $08 }
  emit SpcOctave, { octave = $06 }
  emit SpcNotes, { events = [$14, $08, $14, $35, $05, $14, $08] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$9A] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$50, $4B, $B4, $14, $08, $14, $35, $05, $14, $08] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$9A] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$50, $4B, $B4] }
  emit SpcPan, { pan = $80 }
  emit SpcChannelVolume, { volume = $DC }
  emit SpcInstrument, { slot = $23 }
  emit SpcOctave, { octave = $06 }
  emit SpcNotes, { events = [$00, $B4, $00, $B4, $00, $B4] }
  emit SpcChannelVolume, { volume = $BE }
  emit SpcNotes, { events = [$00, $B4] }
  emit SpcChannelVolume, { volume = $64 }
  emit SpcADSRAttack, { value = $03 }
  emit SpcNotes, { events = [$00, $B4] }
  emit SpcJump, { target = (Song_MeridianDance_Channel3 & $FFFF) }

Song_MeridianDance_Channel4:
  emit SpcPan, { pan = $A0 }
  emit SpcChannelVolume, { volume = $9B }
  emit SpcInstrument, { slot = $28 }
  emit SpcADSRSustainRate, { value = $08 }
  emit SpcPitchModulationOn
  emit SpcNotes, { events = [$C3, $C3, $C3, $C3] }
  emit SpcOctave, { octave = $05 }
  emit SpcNotes, { events = [$A0, $A0, $A0, $CA, $A0, $A0, $A0, $A0, $A0, $A0, $AF, $AF] }
  emit SpcNotes, { events = [$AF, $CA, $AF, $AF, $AF, $AF, $AF, $AF] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0A, $0A, $0A, $CA, $0A, $0A, $0A, $0A, $0A, $0A, $14, $14] }
  emit SpcNotes, { events = [$27, $27, $27, $27, $27, $27, $C4] }
  emit SpcPitchModulationOff
  emit SpcLoopStart, { count = $01 }
  emit SpcPan, { pan = $80 }
  emit SpcOctave, { octave = $05 }
  emit SpcChannelVolume, { volume = $DC }
  emit SpcInstrument, { slot = $24 }
  emit SpcNotes, { events = [$26] }
  emit SpcChannelVolume, { volume = $9B }
  emit SpcInstrument, { slot = $25 }
  emit SpcNotes, { events = [$26] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$73, $73, $8F] }
  emit SpcOctaveIncrement
  emit SpcOctaveIncrement
  emit SpcChannelVolume, { volume = $DC }
  emit SpcInstrument, { slot = $24 }
  emit SpcNotes, { events = [$08] }
  emit SpcChannelVolume, { volume = $9B }
  emit SpcInstrument, { slot = $25 }
  emit SpcOctaveDecrement
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$71, $73, $91] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$08] }
  emit SpcChannelVolume, { volume = $DC }
  emit SpcInstrument, { slot = $24 }
  emit SpcNotes, { events = [$26] }
  emit SpcChannelVolume, { volume = $9B }
  emit SpcInstrument, { slot = $25 }
  emit SpcNotes, { events = [$26] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$73, $73, $8F] }
  emit SpcChannelVolume, { volume = $DC }
  emit SpcInstrument, { slot = $24 }
  emit SpcOctaveIncrement
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$08] }
  emit SpcChannelVolume, { volume = $9B }
  emit SpcInstrument, { slot = $25 }
  emit SpcOctaveDecrement
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$71, $91, $91] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0A, $28] }
  emit SpcChannelVolume, { volume = $DC }
  emit SpcInstrument, { slot = $24 }
  emit SpcNotes, { events = [$26] }
  emit SpcChannelVolume, { volume = $9B }
  emit SpcInstrument, { slot = $25 }
  emit SpcNotes, { events = [$26] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$73, $73, $8F] }
  emit SpcChannelVolume, { volume = $DC }
  emit SpcInstrument, { slot = $24 }
  emit SpcOctaveIncrement
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$08] }
  emit SpcChannelVolume, { volume = $9B }
  emit SpcInstrument, { slot = $25 }
  emit SpcOctaveDecrement
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$71, $73, $91] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$08] }
  emit SpcChannelVolume, { volume = $DC }
  emit SpcInstrument, { slot = $24 }
  emit SpcNotes, { events = [$26] }
  emit SpcChannelVolume, { volume = $9B }
  emit SpcInstrument, { slot = $25 }
  emit SpcNotes, { events = [$26] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$73, $73, $8F] }
  emit SpcChannelVolume, { volume = $DC }
  emit SpcInstrument, { slot = $24 }
  emit SpcOctaveIncrement
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$08] }
  emit SpcChannelVolume, { volume = $9B }
  emit SpcInstrument, { slot = $25 }
  emit SpcOctaveDecrement
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$71, $91, $91] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0A, $28] }
  emit SpcChannelVolume, { volume = $DC }
  emit SpcInstrument, { slot = $24 }
  emit SpcNotes, { events = [$71] }
  emit SpcChannelVolume, { volume = $9B }
  emit SpcInstrument, { slot = $25 }
  emit SpcNotes, { events = [$71, $0A, $0A, $26] }
  emit SpcChannelVolume, { volume = $DC }
  emit SpcInstrument, { slot = $24 }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$53] }
  emit SpcChannelVolume, { volume = $9B }
  emit SpcInstrument, { slot = $25 }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$08, $0A, $28, $53] }
  emit SpcChannelVolume, { volume = $DC }
  emit SpcInstrument, { slot = $24 }
  emit SpcNotes, { events = [$71] }
  emit SpcChannelVolume, { volume = $9B }
  emit SpcInstrument, { slot = $25 }
  emit SpcNotes, { events = [$71, $0A, $0A, $26] }
  emit SpcChannelVolume, { volume = $DC }
  emit SpcInstrument, { slot = $24 }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$53] }
  emit SpcChannelVolume, { volume = $9B }
  emit SpcInstrument, { slot = $25 }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$08, $28, $28, $55, $73] }
  emit SpcChannelVolume, { volume = $DC }
  emit SpcInstrument, { slot = $24 }
  emit SpcNotes, { events = [$26] }
  emit SpcChannelVolume, { volume = $9B }
  emit SpcInstrument, { slot = $25 }
  emit SpcNotes, { events = [$26] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$73, $73, $8F] }
  emit SpcChannelVolume, { volume = $DC }
  emit SpcInstrument, { slot = $24 }
  emit SpcOctaveIncrement
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$08] }
  emit SpcChannelVolume, { volume = $9B }
  emit SpcInstrument, { slot = $25 }
  emit SpcOctaveDecrement
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$71, $73, $91] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$08] }
  emit SpcChannelVolume, { volume = $DC }
  emit SpcInstrument, { slot = $24 }
  emit SpcNotes, { events = [$26] }
  emit SpcChannelVolume, { volume = $9B }
  emit SpcInstrument, { slot = $25 }
  emit SpcNotes, { events = [$26] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$73, $73, $8F] }
  emit SpcChannelVolume, { volume = $DC }
  emit SpcInstrument, { slot = $24 }
  emit SpcOctaveIncrement
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$08] }
  emit SpcChannelVolume, { volume = $9B }
  emit SpcInstrument, { slot = $25 }
  emit SpcOctaveDecrement
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$71, $91, $91] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0A, $28] }
  emit SpcLoopEnd
  emit SpcChannelVolume, { volume = $DC }
  emit SpcInstrument, { slot = $24 }
  emit SpcNotes, { events = [$9B] }
  emit SpcChannelVolume, { volume = $9B }
  emit SpcInstrument, { slot = $25 }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$9E] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$23, $44, $53] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$9E] }
  emit SpcChannelVolume, { volume = $DC }
  emit SpcInstrument, { slot = $24 }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$7D] }
  emit SpcChannelVolume, { volume = $9B }
  emit SpcInstrument, { slot = $25 }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$80] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$05, $26, $32] }
  emit SpcChannelVolume, { volume = $DC }
  emit SpcInstrument, { slot = $24 }
  emit SpcNotes, { events = [$5F] }
  emit SpcChannelVolume, { volume = $9B }
  emit SpcInstrument, { slot = $25 }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$62, $9B] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$08, $17, $35, $5F, $08, $14, $9E, $62, $35, $53] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$53] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$53, $71] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$71] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$71, $8F] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$8F] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$8F, $9E] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$9E] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$9E] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$05] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$05, $C3, $C3, $C3] }
  emit SpcChannelVolume, { volume = $C8 }
  emit SpcInstrument, { slot = $24 }
  emit SpcNotes, { events = [$C5, $CA, $A0, $A0, $A0, $A0, $CD, $C3, $C3, $C3, $C5, $CA] }
  emit SpcNotes, { events = [$A0, $A0, $A0, $A0, $CD, $C8] }
  emit SpcLoopStart, { count = $01 }
  emit SpcOctave, { octave = $05 }
  emit SpcNotes, { events = [$9E, $9E] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$35, $53, $9E] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$9E] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$35, $53] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$9E, $9E] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$35, $53] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$9E] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$80, $35, $53] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$9E, $9E] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$35, $53, $9E] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$9E] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$35, $53] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$9E, $9E] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$35, $53] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$9E] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$80, $35, $53] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$62, $62] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$08, $14, $62, $17] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$62, $80, $80] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$17, $32, $80, $17, $35, $71, $80, $35] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$05, $17, $08] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$80, $71, $71, $CB, $35, $CB, $80, $71, $35] }
  emit SpcLoopEnd
  emit SpcChannelVolume, { volume = $A5 }
  emit SpcInstrument, { slot = $25 }
  emit SpcADSRSustainRate, { value = $09 }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$5F, $62] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$14, $62, $53, $17] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$62, $62, $CB] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$17, $CB, $17, $5F, $50, $53] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$9B, $9E] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$9B] }
  emit SpcOctaveIncrement
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$53, $53, $CB] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$9B, $9E, $7D, $5F, $62] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$14, $62, $53, $17] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$62, $62, $CB] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$17, $CB, $17, $5F, $50, $53, $14, $17, $32, $35, $7D, $80] }
  emit SpcNotes, { events = [$62, $53, $17] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$80, $5B, $BC, $64] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$19, $5A] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$3D, $BC, $46, $AF] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$3C, $34, $16] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$80, $15, $33, $51, $5F, $62, $7D, $80, $9B, $AA, $AD, $41] }
  emit SpcNotes, { events = [$44, $62, $80, $8C, $8F, $22, $5F, $0F, $B4] }
  emit SpcJump, { target = (Song_MeridianDance_Channel4 & $FFFF) }

Song_MeridianDance_Channel5:
  emit SpcPan, { pan = $60 }
  emit SpcChannelVolume, { volume = $9B }
  emit SpcInstrument, { slot = $28 }
  emit SpcADSRSustainRate, { value = $08 }
  emit SpcPitchModulationOn
  emit SpcOctave, { octave = $07 }
  emit SpcNotes, { events = [$19] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$82, $64, $19] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$AF] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$19, $64, $82] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$19] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$82, $64, $19] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$AF] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$19, $64, $82] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$19] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$82, $64, $19] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$AF] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$19, $64, $82] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$19] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$82, $64, $19] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$AF] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$19, $64, $82] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$28] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$91, $73, $28, $0A, $28, $73, $91] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$28] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$91, $73, $28, $0A, $28, $73, $91] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$28] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$91, $73, $28, $0A, $28, $73, $91] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$28] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$91, $73, $28, $0A, $28, $73, $91, $37, $37, $37, $CA, $37] }
  emit SpcNotes, { events = [$37, $37, $37, $37, $37, $46, $46, $46, $CA, $46, $46, $46] }
  emit SpcNotes, { events = [$46, $46, $46, $55, $55, $55, $CA, $55, $55, $55, $55, $55] }
  emit SpcNotes, { events = [$55, $5F, $5F, $72, $72, $72, $72, $72, $72, $C4] }
  emit SpcPan, { pan = $C0 }
  emit SpcChannelVolume, { volume = $96 }
  emit SpcInstrument, { slot = $26 }
  emit SpcADSRSustainRate, { value = $08 }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$87, $B9] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$05] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$AD, $8F, $6E, $A9, $91, $73, $89, $B6, $AA] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$05, $1E, $B9, $50, $44, $26] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$AD] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$08] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$A9, $91, $73, $89, $B4, $87, $B9] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$05] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$AD, $8F, $6E, $A9, $91, $73, $89, $B6, $AA] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$05, $1E, $B9, $50, $44, $26] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$AD] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$08] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$A9, $91, $73, $89, $B5] }
  emit SpcChannelVolume, { volume = $B4 }
  emit SpcNotes, { events = [$8C] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$6E, $71, $23, $44, $53, $26, $05, $23, $32, $05] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$9B, $9E, $32, $35, $50, $5F, $7D, $9B] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$32, $C3, $C3, $C3, $C3, $C3, $C3, $C3, $C3, $C3, $C3, $C8] }
  emit SpcChannelVolume, { volume = $AA }
  emit SpcNotes, { events = [$50, $35, $50, $9E, $32, $B9, $50, $14, $32, $50] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$9E] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$4D, $BC, $B5] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$9E] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$08, $13, $31, $50, $05, $17, $05] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$9E, $7D, $7D, $9E] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$05] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$80, $9B, $B4] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$50, $35, $50, $9E, $32, $B9, $50, $14, $32, $50] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$9E] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$4D, $BC, $B5] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$9E] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$08, $13, $31, $50, $05, $17, $05] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$9E, $7D, $7D, $9E] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$05] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$80, $9B, $B4] }
  emit SpcPan, { pan = $A0 }
  emit SpcChannelVolume, { volume = $8C }
  emit SpcInstrument, { slot = $28 }
  emit SpcADSRSustainRate, { value = $08 }
  emit SpcNotes, { events = [$0F, $B4, $4D, $6B, $7A, $2F, $0F, $B4, $4D, $5C, $7A] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$11] }
  emit SpcChannelVolume, { volume = $AF }
  emit SpcPan, { pan = $C0 }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$14] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$AD, $5F, $80, $14, $B6, $14, $14, $41, $35, $14] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$AD] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$14, $B4] }
  emit SpcPan, { pan = $A0 }
  emit SpcChannelVolume, { volume = $82 }
  emit SpcInstrument, { slot = $26 }
  emit SpcADSRSustainRate, { value = $08 }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$7A] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$11] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$5C, $A7, $3E, $5F, $7D, $89, $20, $2D, $B4] }
  emit SpcJump, { target = (Song_MeridianDance_Channel5 & $FFFF) }

Song_MeridianDance_Channel6:
  emit SpcPan, { pan = $A0 }
  emit SpcChannelVolume, { volume = $C3 }
  emit SpcInstrument, { slot = $27 }
  emit SpcVibrato, { parameters = [$11, $0E, $C2] }
  emit SpcPitchModulationOn
  emit SpcADSRSustainRate, { value = $09 }
  emit SpcNotes, { events = [$C3, $C3, $C3, $C3] }
  emit SpcOctave, { octave = $06 }
  emit SpcNotes, { events = [$37, $37, $37, $CD] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$A0, $A0, $82, $82, $37, $37, $A0, $A0] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$46, $46, $46, $CD] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$AF, $AF, $91, $91, $46, $46, $AF, $AF] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$55, $55, $55, $CD, $0A, $0A] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$A0, $A0, $55, $55] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0A, $0A, $5F, $5F, $72, $72, $72, $72, $72, $72, $C4] }
  emit SpcPan, { pan = $A0 }
  emit SpcADSRAttack, { value = $09 }
  emit SpcChannelVolume, { volume = $A0 }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$87, $B9] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$05] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$AD, $8F, $6E, $A9, $91, $73, $89, $B6, $AA] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$05, $1E, $B9, $50, $44, $26] }
  emit SpcOctaveDecrement
  emit SpcDelayedPitchParameter, { parameters = [$14, $01] }
  emit SpcNotes, { events = [$AD, $BC] }
  emit SpcOctaveIncrement
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$A9, $91, $73, $89, $B4] }
  emit SpcADSRAttack, { value = $0F }
  emit SpcChannelVolume, { volume = $82 }
  emit SpcOctaveIncrement
  emit SpcDelayedPitchParameter, { parameters = [$09, $02] }
  emit SpcNotes, { events = [$69, $B9] }
  emit SpcADSRAttack, { value = $09 }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$05] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$AD, $8F, $6E, $A9, $91, $73, $89, $B6, $AA] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$05, $1E, $B9, $50, $44, $26] }
  emit SpcOctaveDecrement
  emit SpcDelayedPitchParameter, { parameters = [$14, $01] }
  emit SpcNotes, { events = [$AD, $BC] }
  emit SpcOctaveIncrement
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$A9, $91, $73, $89, $B4, $C3, $C3, $C3, $C3] }
  emit SpcPan, { pan = $80 }
  emit SpcInstrument, { slot = $27 }
  emit SpcADSRSustainRate, { value = $09 }
  emit SpcChannelVolume, { volume = $AA }
  emit SpcNotes, { events = [$55, $55, $55, $55, $55, $CD, $73, $73, $73, $73, $73, $CD] }
  emit SpcNotes, { events = [$91, $91, $91, $91, $91, $CD, $A0, $A0, $A0, $A0, $A0, $CD] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$55, $0A] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$91, $64, $55, $0A] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$91, $55] }
  emit SpcPan, { pan = $A0 }
  emit SpcChannelVolume, { volume = $8C }
  emit SpcInstrument, { slot = $28 }
  emit SpcADSRSustainRate, { value = $08 }
  emit SpcVibratoOff
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$37, $55, $A0] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$19, $0A] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$82, $A0, $CB] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$37, $19, $0A] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$A0, $CB] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$19, $0A] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$82, $A0, $CB] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$37, $19, $0A] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$A0, $CB] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$82, $37, $19, $0A] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$82, $37, $55, $A0] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$19, $0A] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$82, $A0, $CB] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$37, $19, $0A] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$A0, $CB] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$19, $0A] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$82, $A0, $CB] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$37, $19, $0A] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$A0, $CB] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$82, $19, $0A] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$A0, $CD, $37, $55, $A0] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$19, $0A] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$82, $A0, $CB] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$37, $19, $0A] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$A0, $CB] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$19, $0A] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$82, $A0, $CB] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$37, $19, $0A] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$A0, $CB] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$82, $37, $19, $0A] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$82, $37, $55, $A0] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$19, $0A] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$82, $A0, $CB] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$37, $19, $0A] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$A0, $CB] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$19, $0A] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$82, $A0, $CB] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$37, $19, $0A] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$A0, $CB] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$82, $19, $0A] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$A0, $CD, $C8] }
  emit SpcChannelVolume, { volume = $A0 }
  emit SpcNotes, { events = [$50, $35, $50, $9E, $32, $B9, $50, $14, $32, $50] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$9E] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$4D, $BC, $B5] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$9E] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$08, $13, $31, $50, $05, $17, $05] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$9E, $7D, $7D, $9E] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$05] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$80, $9B, $B4] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$50, $35, $50, $9E, $32, $B9, $50, $14, $32, $50] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$9E] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$4D, $BC, $B5] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$9E] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$08, $13, $31, $50, $05, $17, $05] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$9E, $7D, $7D, $9E] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$05] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$80, $9B, $B4] }
  emit SpcChannelVolume, { volume = $8C }
  emit SpcPan, { pan = $60 }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$96, $B4] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$11, $2F, $4D, $02] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$96, $B4] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$11, $2F, $4D, $7A] }
  emit SpcPan, { pan = $A0 }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$2D, $B4] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$87, $B4] }
  emit SpcPan, { pan = $60 }
  emit SpcNotes, { events = [$0F] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$A5, $78, $5A, $4B, $B4] }
  emit SpcJump, { target = (Song_MeridianDance_Channel6 & $FFFF) }

Song_MeridianDance_Channel7:
  emit SpcPan, { pan = $60 }
  emit SpcChannelVolume, { volume = $9B }
  emit SpcInstrument, { slot = $28 }
  emit SpcADSRSustainRate, { value = $08 }
  emit SpcPitchModulationOn
  emit SpcOctave, { octave = $06 }
  emit SpcNotes, { events = [$19] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$82, $64, $19] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$AF] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$19, $64, $82] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$19] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$82, $64, $19] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$AF] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$19, $64, $82] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$19] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$82, $64, $19] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$AF] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$19, $64, $82] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$19] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$82, $64, $19] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$AF] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$19, $64, $82] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$28] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$91, $73, $28, $0A, $28, $73, $91] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$28] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$91, $73, $28, $0A, $28, $73, $91] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$28] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$91, $73, $28, $0A, $28, $73, $91] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$28] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$91, $73, $28, $0A, $28, $73, $91] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$82, $82, $82, $CA, $82, $82, $82, $82, $82, $82, $91, $91] }
  emit SpcNotes, { events = [$91, $CA, $91, $91, $91, $91, $91, $91, $A0, $A0, $A0, $CA] }
  emit SpcNotes, { events = [$A0, $A0, $A0, $A0, $A0, $A0, $AA, $AA] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$09, $09, $09, $09, $09, $09, $C4] }
  emit SpcPan, { pan = $60 }
  emit SpcChannelVolume, { volume = $8C }
  emit SpcOctaveDecrement
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$89] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$02] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$A7, $6B, $4D, $6B, $3E, $50, $8C] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$02, $20, $02] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$A7, $89, $A7] }
  emit SpcChannelVolume, { volume = $96 }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$02] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$A7, $89] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$02] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$A7, $6B, $4D, $6B, $3E, $50, $8C] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$02, $20, $02] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$A7, $89, $A7] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$02] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$AA] }
  emit SpcPan, { pan = $A0 }
  emit SpcChannelVolume, { volume = $96 }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$8C] }
  emit SpcPan, { pan = $60 }
  emit SpcChannelVolume, { volume = $8C }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$4B, $2D, $0F, $B4, $00, $4B, $37, $55, $A0] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$19, $0A] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$82, $A0, $CB] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$37, $19, $0A] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$A0, $CB] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$19, $0A] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$82, $A0, $CB] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$37, $19, $0A] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$A0, $CB] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$82, $37, $19, $0A] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$82, $37, $55, $A0] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$19, $0A] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$82, $A0, $CB] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$37, $19, $0A] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$A0, $CB] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$19, $0A] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$82, $A0, $CB] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$37, $19, $0A] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$A0, $CB] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$82, $19, $0A] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$A0, $CD, $37, $55, $A0] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$19, $0A] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$82, $A0, $CB] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$37, $19, $0A] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$A0, $CB] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$19, $0A] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$82, $A0, $CB] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$37, $19, $0A] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$A0, $CB] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$82, $37, $19, $0A] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$82, $37, $55, $A0] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$19, $0A] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$82, $A0, $CB] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$37, $19, $0A] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$A0, $CB] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$19, $0A] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$82, $A0, $CB] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$37, $19, $0A] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$A0, $CB] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$82, $19, $0A] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$A0, $CD, $C8] }
  emit SpcChannelVolume, { volume = $96 }
  emit SpcNotes, { events = [$4F, $4D, $BC, $4F, $4D, $BC, $4F, $4D, $BC, $4F, $4D, $BC] }
  emit SpcNotes, { events = [$13, $11, $BC, $31, $2F, $BC] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$9A, $98, $BC, $6D, $6B, $BC] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$4F, $4D, $BC, $4F, $4D, $BC, $4F, $4D, $BC, $4F, $4D, $BC] }
  emit SpcNotes, { events = [$13, $11, $BC, $31, $2F, $BC] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$9A, $98, $BC, $6D, $6B, $BC] }
  emit SpcPan, { pan = $40 }
  emit SpcNotes, { events = [$5A, $B4, $98, $98, $98, $98, $5A, $B4, $7A] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$11, $2F, $4D] }
  emit SpcPan, { pan = $60 }
  emit SpcChannelVolume, { volume = $8C }
  emit SpcNotes, { events = [$A5, $B4, $3C, $B4] }
  emit SpcPan, { pan = $40 }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$78, $5A, $3C, $1E, $0F, $B4] }
  emit SpcJump, { target = (Song_MeridianDance_Channel7 & $FFFF) }

Song_MeridianDance_Channel8:
  emit SpcPan, { pan = $80 }
  emit SpcChannelVolume, { volume = $6E }
  emit SpcInstrument, { slot = $27 }
  emit SpcPitchModulationOn
  emit SpcADSRSustainRate, { value = $09 }
  emit SpcVibrato, { parameters = [$07, $10, $C3] }
  emit SpcOctave, { octave = $07 }
  emit SpcNotes, { events = [$19] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$82, $64, $19] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$AF] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$19, $64, $82] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$19] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$82, $64, $19] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$AF] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$19, $64, $82] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$19] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$82, $64, $19] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$AF] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$19, $64, $82] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$19] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$82, $64, $19] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$AF] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$19, $64, $82] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$28] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$91, $73, $28, $0A, $28, $73, $91] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$28] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$91, $73, $28, $0A, $28, $73, $91] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$28] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$91, $73, $28, $0A, $28, $73, $91] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$28] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$91, $73, $28, $0A, $28, $73, $91] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$82, $37, $19, $CD] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$64, $82] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$19, $37, $82, $37, $19] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$82] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$91, $46, $28, $CD] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$73, $91] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$28, $46, $91, $46, $28] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$91] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$A0, $55, $37, $CD] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$82, $A0] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$37, $55, $A0, $55, $37] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$A0] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$AA, $AA] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$09, $09, $09, $09, $09, $09, $C4] }
  emit SpcPan, { pan = $40 }
  emit SpcChannelVolume, { volume = $8C }
  emit SpcInstrument, { slot = $28 }
  emit SpcADSRSustainRate, { value = $08 }
  emit SpcVibratoOff
  emit SpcOctaveDecrement
  emit SpcOctaveDecrement
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$20, $4D, $3E, $02] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$89, $A7, $6B, $8C] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$23, $4D, $6B, $4D, $3E, $20, $3E] }
  emit SpcChannelVolume, { volume = $96 }
  emit SpcNotes, { events = [$4D, $3E, $20, $4D, $3E, $02] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$89, $A7, $6B, $8C] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$23, $4D, $6B, $4D, $3E, $20, $3E, $4D, $3E] }
  emit SpcChannelVolume, { volume = $8C }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$96, $78, $5A, $B4, $4B] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$00, $C3, $C3, $C3, $C3] }
  emit SpcPan, { pan = $80 }
  emit SpcChannelVolume, { volume = $5A }
  emit SpcInstrument, { slot = $29 }
  emit SpcNotes, { events = [$37, $55, $82, $A0, $73, $37, $55, $CB, $A0, $82, $73, $55] }
  emit SpcNotes, { events = [$CB, $A0, $73, $37, $55, $CB, $A0, $82, $73, $55, $CB] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$37, $0A] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$A0, $82, $55, $37, $55, $82, $A0, $73, $37, $55, $CB, $A0] }
  emit SpcNotes, { events = [$82, $73, $55, $CB, $A0, $73, $37, $55, $CB, $A0, $82, $73] }
  emit SpcNotes, { events = [$55, $CB] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0A] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$82, $73, $55, $CD, $C8] }
  emit SpcPan, { pan = $40 }
  emit SpcChannelVolume, { volume = $96 }
  emit SpcInstrument, { slot = $28 }
  emit SpcADSRSustainRate, { value = $08 }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$9A, $98, $BC, $9A, $98, $BC, $9A, $98, $BC, $9A, $98, $BC] }
  emit SpcNotes, { events = [$5E, $5C, $BC, $7C, $7A, $BC, $31, $2F, $BC, $31, $2F, $BC] }
  emit SpcNotes, { events = [$9A, $98, $BC, $9A, $98, $BC, $9A, $98, $BC, $9A, $98, $BC] }
  emit SpcNotes, { events = [$5E, $5C, $BC, $7C, $7A, $BC, $31, $2F, $BC, $31, $2F, $BC] }
  emit SpcPan, { pan = $80 }
  emit SpcChannelVolume, { volume = $5F }
  emit SpcInstrument, { slot = $29 }
  emit SpcVibrato, { parameters = [$0E, $0F, $C3] }
  emit SpcADSRSustainRate, { value = $08 }
  emit SpcOctaveIncrement
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$18, $36, $09, $18] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$81, $9F] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$36, $54, $18, $36, $09, $18] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$9F] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$09] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$81, $9F, $63, $81] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$54, $72, $36, $54, $18, $36, $4D, $6B, $7A, $2F, $18, $36] }
  emit SpcNotes, { events = [$09, $18] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$81, $9F] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$36, $54, $18, $36, $09, $18] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$9F] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$09] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$81, $9F, $63, $81] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$54, $72, $36, $54, $18, $36, $4D, $5C, $7A] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$11] }
  emit SpcPan, { pan = $40 }
  emit SpcChannelVolume, { volume = $8C }
  emit SpcInstrument, { slot = $28 }
  emit SpcADSRSustainRate, { value = $08 }
  emit SpcVibratoOff
  emit SpcOctaveDecrement
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$5A, $B4, $0F, $B4] }
  emit SpcPan, { pan = $80 }
  emit SpcChannelVolume, { volume = $4B }
  emit SpcInstrument, { slot = $29 }
  emit SpcADSRSustainRate, { value = $0A }
  emit SpcVibrato, { parameters = [$01, $0F, $C3] }
  emit SpcNotes, { events = [$C3, $C3, $C3, $C3, $C4, $CB] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$37, $82] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0F] }
  emit SpcVibratoOff
  emit SpcJump, { target = (Song_MeridianDance_Channel8 & $FFFF) }

Song_MeridianDance_End:
