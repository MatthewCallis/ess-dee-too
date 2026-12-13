; SONG-11 - The Color of the Summer Sky.
  emit SpcSongHeader, {
    payload_bytes = Song_TheColorOfTheSummerSky_End - Song_TheColorOfTheSummerSky - 2,
    pointer_origin = (Song_TheColorOfTheSummerSky_Channel1 & $FFFF),
    channel_starts = [
      (Song_TheColorOfTheSummerSky_Channel1 & $FFFF), (Song_TheColorOfTheSummerSky_Channel2 & $FFFF),
      (Song_TheColorOfTheSummerSky_Channel3 & $FFFF), (Song_TheColorOfTheSummerSky_Channel4 & $FFFF),
      (Song_TheColorOfTheSummerSky_Channel5 & $FFFF), (Song_TheColorOfTheSummerSky_Channel6 & $FFFF),
      (Song_TheColorOfTheSummerSky_Channel7 & $FFFF), (Song_TheColorOfTheSummerSky_Channel8 & $FFFF)
    ],
    channel_end = (Song_TheColorOfTheSummerSky_End & $FFFF)
  }

Song_TheColorOfTheSummerSky_Channel1:
  emit SpcTempo, { tempo = $39 }
  emit SpcPan, { pan = $80 }
  emit SpcNotes, { events = [$D1] }
  emit SpcGlobalVolume, { volume = $7D }
  emit SpcFF88Parameter, { value = $21 }
  emit SpcPitchModulationOn
  emit SpcNotes, { events = [$C3] }
  emit SpcOctave, { octave = $05 }
  emit SpcChannelVolume, { volume = $A0 }
  emit SpcInstrument, { slot = $20 }
  emit SpcNotes, { events = [$6E, $6E, $6E, $73, $76, $76, $76] }
  emit SpcOctaveIncrement
  emit SpcChannelVolume, { volume = $FF }
  emit SpcInstrument, { slot = $21 }
  emit SpcNotes, { events = [$71] }

Song_TheColorOfTheSummerSky_Phrase01:
  emit SpcOctave, { octave = $05 }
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
  emit SpcNotes, { events = [$71] }
  emit SpcOctaveIncrement
  emit SpcChannelVolume, { volume = $FF }
  emit SpcInstrument, { slot = $21 }
  emit SpcNotes, { events = [$73] }
  emit SpcOctaveDecrement
  emit SpcChannelVolume, { volume = $A0 }
  emit SpcInstrument, { slot = $20 }
  emit SpcNotes, { events = [$73, $71] }
  emit SpcOctaveIncrement
  emit SpcChannelVolume, { volume = $FF }
  emit SpcInstrument, { slot = $21 }
  emit SpcNotes, { events = [$71] }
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
  emit SpcNotes, { events = [$71] }
  emit SpcOctaveIncrement
  emit SpcChannelVolume, { volume = $FF }
  emit SpcInstrument, { slot = $21 }
  emit SpcNotes, { events = [$71] }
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
  emit SpcNotes, { events = [$71] }
  emit SpcOctaveIncrement
  emit SpcChannelVolume, { volume = $FF }
  emit SpcInstrument, { slot = $21 }
  emit SpcNotes, { events = [$73] }
  emit SpcOctaveDecrement
  emit SpcChannelVolume, { volume = $A0 }
  emit SpcInstrument, { slot = $20 }
  emit SpcNotes, { events = [$73, $71] }
  emit SpcOctaveIncrement
  emit SpcChannelVolume, { volume = $FF }
  emit SpcInstrument, { slot = $21 }
  emit SpcNotes, { events = [$71] }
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
  emit SpcNotes, { events = [$71] }
  emit SpcOctaveIncrement
  emit SpcChannelVolume, { volume = $FF }
  emit SpcInstrument, { slot = $21 }
  emit SpcNotes, { events = [$71] }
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
  emit SpcNotes, { events = [$71] }
  emit SpcOctaveIncrement
  emit SpcChannelVolume, { volume = $FF }
  emit SpcInstrument, { slot = $21 }
  emit SpcNotes, { events = [$71] }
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
  emit SpcNotes, { events = [$71] }
  emit SpcOctaveIncrement
  emit SpcChannelVolume, { volume = $FF }
  emit SpcInstrument, { slot = $21 }
  emit SpcNotes, { events = [$71] }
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
  emit SpcNotes, { events = [$73, $71] }
  emit SpcOctaveIncrement
  emit SpcChannelVolume, { volume = $FF }
  emit SpcInstrument, { slot = $21 }
  emit SpcNotes, { events = [$71] }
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
  emit SpcNotes, { events = [$71] }
  emit SpcOctaveIncrement
  emit SpcChannelVolume, { volume = $FF }
  emit SpcInstrument, { slot = $21 }
  emit SpcNotes, { events = [$71] }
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
  emit SpcNotes, { events = [$71] }
  emit SpcOctaveIncrement
  emit SpcChannelVolume, { volume = $FF }
  emit SpcInstrument, { slot = $21 }
  emit SpcNotes, { events = [$71] }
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
  emit SpcNotes, { events = [$71] }
  emit SpcOctaveIncrement
  emit SpcChannelVolume, { volume = $FF }
  emit SpcInstrument, { slot = $21 }
  emit SpcNotes, { events = [$71] }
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
  emit SpcNotes, { events = [$73, $71] }
  emit SpcOctaveIncrement
  emit SpcChannelVolume, { volume = $FF }
  emit SpcInstrument, { slot = $21 }
  emit SpcNotes, { events = [$71] }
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
  emit SpcNotes, { events = [$71] }
  emit SpcOctaveIncrement
  emit SpcChannelVolume, { volume = $FF }
  emit SpcInstrument, { slot = $21 }
  emit SpcNotes, { events = [$71] }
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
  emit SpcNotes, { events = [$71] }
  emit SpcOctaveIncrement
  emit SpcChannelVolume, { volume = $FF }
  emit SpcInstrument, { slot = $21 }
  emit SpcNotes, { events = [$71] }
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
  emit SpcNotes, { events = [$71] }
  emit SpcOctaveIncrement
  emit SpcChannelVolume, { volume = $FF }
  emit SpcInstrument, { slot = $21 }
  emit SpcNotes, { events = [$71] }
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
  emit SpcNotes, { events = [$73, $73] }
  emit SpcOctaveIncrement
  emit SpcChannelVolume, { volume = $FF }
  emit SpcInstrument, { slot = $21 }
  emit SpcNotes, { events = [$73, $73] }
  emit SpcOctaveDecrement
  emit SpcChannelVolume, { volume = $A0 }
  emit SpcInstrument, { slot = $20 }
  emit SpcNotes, { events = [$73, $71] }
  emit SpcOctaveIncrement
  emit SpcChannelVolume, { volume = $FF }
  emit SpcInstrument, { slot = $21 }
  emit SpcNotes, { events = [$71] }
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
  emit SpcNotes, { events = [$71] }
  emit SpcOctaveIncrement
  emit SpcChannelVolume, { volume = $FF }
  emit SpcInstrument, { slot = $21 }
  emit SpcNotes, { events = [$71] }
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
  emit SpcNotes, { events = [$71] }
  emit SpcOctaveIncrement
  emit SpcChannelVolume, { volume = $FF }
  emit SpcInstrument, { slot = $21 }
  emit SpcNotes, { events = [$71] }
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
  emit SpcNotes, { events = [$71] }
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
  emit SpcNotes, { events = [$71] }
  emit SpcOctaveIncrement
  emit SpcChannelVolume, { volume = $FF }
  emit SpcInstrument, { slot = $21 }
  emit SpcNotes, { events = [$71] }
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
  emit SpcNotes, { events = [$71] }
  emit SpcOctaveIncrement
  emit SpcChannelVolume, { volume = $FF }
  emit SpcInstrument, { slot = $21 }
  emit SpcNotes, { events = [$73] }
  emit SpcOctaveDecrement
  emit SpcChannelVolume, { volume = $A0 }
  emit SpcInstrument, { slot = $20 }
  emit SpcNotes, { events = [$73, $71] }
  emit SpcOctaveIncrement
  emit SpcChannelVolume, { volume = $FF }
  emit SpcInstrument, { slot = $21 }
  emit SpcNotes, { events = [$71] }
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
  emit SpcNotes, { events = [$71] }
  emit SpcOctaveIncrement
  emit SpcChannelVolume, { volume = $FF }
  emit SpcInstrument, { slot = $21 }
  emit SpcNotes, { events = [$71] }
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
  emit SpcNotes, { events = [$73, $73, $73, $C3, $C3, $C3, $C4, $CD] }
  emit SpcOctaveDecrement
  emit SpcChannelVolume, { volume = $A0 }
  emit SpcInstrument, { slot = $20 }
  emit SpcNotes, { events = [$76, $76, $76] }
  emit SpcOctaveIncrement
  emit SpcChannelVolume, { volume = $FF }
  emit SpcInstrument, { slot = $21 }
  emit SpcNotes, { events = [$71] }
  emit SpcJump, { target = (Song_TheColorOfTheSummerSky_Phrase01 & $FFFF) }

Song_TheColorOfTheSummerSky_Channel2:
  emit SpcPitchModulationOn
  emit SpcPan, { pan = $53 }
  emit SpcChannelVolume, { volume = $6E }
  emit SpcInstrument, { slot = $25 }
  emit SpcNotes, { events = [$D0, $CB] }
  emit SpcOctave, { octave = $06 }
  emit SpcNotes, { events = [$91, $CA, $73, $CA, $55, $CA, $73, $CD, $CB, $91, $CA, $73] }
  emit SpcNotes, { events = [$CA, $55, $CA, $73, $CD] }

Song_TheColorOfTheSummerSky_Phrase02:
  emit SpcPan, { pan = $53 }
  emit SpcChannelVolume, { volume = $6E }
  emit SpcInstrument, { slot = $25 }
  emit SpcLoopStart, { count = $0B }
  emit SpcOctave, { octave = $06 }
  emit SpcNotes, { events = [$CB, $91, $CA, $73, $CA, $55, $CA, $73, $CD] }
  emit SpcLoopEnd
  emit SpcPan, { pan = $80 }
  emit SpcChannelVolume, { volume = $73 }
  emit SpcNotes, { events = [$0A, $28, $55] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0A] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$0A, $28, $55] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0A] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$0A, $28, $55] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0A] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$0A, $28, $55] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0A] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$0A, $28, $55] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0A] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$0A, $28, $55] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0A] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$0A, $28, $55] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0A] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$0A, $28, $55] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0A] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$0A, $28, $55] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0A] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$0A, $28, $55] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0A] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$0A, $28, $55] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0A] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$0A, $28, $55] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0A] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$0A, $28, $55] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0A] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$0A, $28, $55] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0A] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$0A, $28, $55] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0A] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$A0, $CB, $CD] }
  emit SpcJump, { target = (Song_TheColorOfTheSummerSky_Phrase02 & $FFFF) }

Song_TheColorOfTheSummerSky_Channel3:
  emit SpcPitchModulationOn
  emit SpcNotes, { events = [$D0, $C3, $C3] }

Song_TheColorOfTheSummerSky_Phrase03:
  emit SpcPan, { pan = $5A }
  emit SpcChannelVolume, { volume = $5A }
  emit SpcInstrument, { slot = $23 }
  emit SpcVibrato, { parameters = [$14, $13, $C4] }
  emit SpcOctave, { octave = $05 }
  emit SpcNotes, { events = [$0A, $28, $55, $CD, $55, $73, $55] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$05] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$91, $9E] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$26, $01, $BB, $CD] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$0A, $28, $55, $CD, $55, $73, $55] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$05] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$91, $9E, $8F, $4C, $BB, $CD, $0A, $28, $55, $CD, $55, $73] }
  emit SpcNotes, { events = [$55] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$05] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$91, $A0] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0A, $26, $01, $BB, $CD] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$0A, $28, $55, $CD, $55, $73, $55] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$05] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$91, $A0, $91, $55, $73, $4C, $BB, $CD] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$4A, $50, $BE, $C0, $C2, $CD, $44, $28, $08, $26] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$9E] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$02, $BB, $CD, $A0, $91, $55, $28, $4A, $50, $BE, $C0, $C2] }
  emit SpcNotes, { events = [$CD, $44, $28, $08, $28, $55, $71, $4B] }
  emit SpcPan, { pan = $B0 }
  emit SpcChannelVolume, { volume = $50 }
  emit SpcNotes, { events = [$8F, $A0, $91, $53, $28, $0A, $28, $55, $A0, $91, $52, $CD] }
  emit SpcNotes, { events = [$8F, $A0, $91, $53, $28, $0A, $28, $55] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$28, $0A] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$91, $55, $28, $73, $8F, $A0, $91, $53, $28, $0A, $28, $55] }
  emit SpcNotes, { events = [$A0, $91, $52, $CD, $8F, $A0, $91, $53, $28, $0A, $28, $55] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$28, $0A] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$A0, $91, $73, $0A] }
  emit SpcJump, { target = (Song_TheColorOfTheSummerSky_Phrase03 & $FFFF) }

Song_TheColorOfTheSummerSky_Channel4:
  emit SpcPitchModulationOn
  emit SpcNotes, { events = [$D1, $C3, $C3] }

Song_TheColorOfTheSummerSky_Phrase04:
  emit SpcPan, { pan = $80 }
  emit SpcChannelVolume, { volume = $64 }
  emit SpcInstrument, { slot = $28 }
  emit SpcOctave, { octave = $05 }
  emit SpcNotes, { events = [$0A, $28, $55, $CD, $55, $73, $55] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$05] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$91, $9E] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$26, $01, $BB, $CD] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$0A, $28, $55, $CD, $55, $73, $55] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$05] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$91, $9E, $8F, $4C, $BB, $CD, $0A, $28, $55, $CD, $55, $73] }
  emit SpcNotes, { events = [$55] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$05] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$91, $A0] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0A, $26, $01, $BB, $CD] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$0A, $28, $55, $CD, $55, $73, $55] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$05] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$91, $A0, $91, $55, $73, $4C, $BB, $CD] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$4F, $CD, $44, $28, $08, $26] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$9E] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$02, $BB, $CD, $A0, $91, $55, $28, $4F, $CD, $44, $28, $08] }
  emit SpcNotes, { events = [$28, $55, $71, $4B] }
  emit SpcPan, { pan = $50 }
  emit SpcChannelVolume, { volume = $50 }
  emit SpcInstrument, { slot = $23 }
  emit SpcVibrato, { parameters = [$14, $12, $C4] }
  emit SpcNotes, { events = [$53, $73, $55, $08] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$A0, $91, $A0] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$28, $55, $46, $07, $CD, $53, $73, $55, $08] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$A0, $91, $A0] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0A, $A0, $91, $55, $28] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$A0] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$46, $53, $73, $55, $08] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$A0, $91, $A0] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$28, $55, $46, $07, $CD, $53, $73, $55, $08] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$A0, $91, $A0] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$28, $A0, $91, $73, $55, $46] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$73] }
  emit SpcVibratoOff
  emit SpcJump, { target = (Song_TheColorOfTheSummerSky_Phrase04 & $FFFF) }

Song_TheColorOfTheSummerSky_Channel5:
  emit SpcPitchModulationOn
  emit SpcNotes, { events = [$D1, $C3, $C3] }

Song_TheColorOfTheSummerSky_Phrase05:
  emit SpcPan, { pan = $80 }
  emit SpcChannelVolume, { volume = $5F }
  emit SpcInstrument, { slot = $22 }
  emit SpcOctave, { octave = $04 }
  emit SpcNotes, { events = [$0A, $0A, $CD, $0A, $28, $28, $CD, $28, $46, $46, $CD, $46] }
  emit SpcNotes, { events = [$55, $55, $CD, $55, $0A, $0A, $CD, $0A, $28, $28, $CD, $28] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$91, $91, $CD, $91, $A0, $A0, $CD, $A0] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0A, $0A, $CD, $0A, $28, $28, $CD, $28, $46, $46, $CD, $46] }
  emit SpcNotes, { events = [$55, $55, $CD, $55, $0A, $0A, $CD, $0A, $28, $28, $CD, $28] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$A0, $A0, $CD, $91, $73, $73, $CD, $73] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0A, $0A, $CD, $0A, $28, $28, $CD, $28, $46, $46, $CD, $46] }
  emit SpcNotes, { events = [$55, $55, $CD, $55, $0A, $0A, $CD, $0A, $28, $28, $CD, $28] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$91, $91, $CD, $91, $A0, $A0, $CD, $A0] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0A, $0A, $CD, $0A, $28, $28, $CD, $28, $46, $46, $CD, $46] }
  emit SpcNotes, { events = [$55, $55, $CD, $55, $0A, $0A, $CD, $0A, $28, $28, $CD, $28] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$A0, $A0, $CD, $91, $73, $73, $CD, $73] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$05, $23, $41, $50, $05, $23, $41, $6E, $05, $23, $41, $50] }
  emit SpcNotes, { events = [$05, $23, $8C, $6E] }
  emit SpcChannelVolume, { volume = $5A }
  emit SpcInstrument, { slot = $26 }
  emit SpcPan, { pan = $C0 }
  emit SpcPitchSlide, { parameters = [$C0, $C0] }
  emit SpcNotes, { events = [$CA] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$50, $55, $CA, $9B, $A0, $CA, $50, $55, $CA, $9D, $9E, $CA] }
  emit SpcNotes, { events = [$50, $55, $CA, $9B, $A0, $CA, $50, $55, $CA, $9D, $9E] }
  emit SpcPitchSlideOff
  emit SpcJump, { target = (Song_TheColorOfTheSummerSky_Phrase05 & $FFFF) }

Song_TheColorOfTheSummerSky_Channel6:
  emit SpcPitchModulationOn
  emit SpcPan, { pan = $D0 }
  emit SpcChannelVolume, { volume = $64 }
  emit SpcInstrument, { slot = $27 }
  emit SpcNotes, { events = [$D0] }
  emit SpcOctave, { octave = $06 }
  emit SpcNotes, { events = [$91, $91, $CD, $91, $73, $73, $CD, $73, $55, $55, $CD, $55] }
  emit SpcNotes, { events = [$73, $73, $CD, $73, $91, $91, $CD, $91, $73, $73, $CD, $73] }
  emit SpcNotes, { events = [$55, $55, $CD, $55, $73, $73, $CD, $73] }

Song_TheColorOfTheSummerSky_Phrase06:
  emit SpcPan, { pan = $B0 }
  emit SpcChannelVolume, { volume = $73 }
  emit SpcInstrument, { slot = $24 }
  emit SpcLoopStart, { count = $01 }
  emit SpcOctave, { octave = $04 }
  emit SpcNotes, { events = [$8F] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0A] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$91, $9E] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$28] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$A0] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$08, $46, $0A] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$9E] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$28] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$A0, $8F] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0A] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$91, $9E] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$28] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$A0] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$08, $46, $0A] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$9E] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$28] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$A0, $8F] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0A] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$91, $9E] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$28] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$A0] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$08, $46, $0A] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$9E] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$28] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$A0, $8F] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0A] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$91, $9E] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$28] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$A0] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$08, $46, $0A] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$A0] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0A, $28] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$A0] }
  emit SpcLoopEnd
  emit SpcLoopStart, { count = $03 }
  emit SpcOctave, { octave = $04 }
  emit SpcNotes, { events = [$8F] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0A] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$91, $9E] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$28] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$A0] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$08, $46, $0A] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$9E] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$28] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$A0] }
  emit SpcLoopEnd
  emit SpcChannelVolume, { volume = $5A }
  emit SpcInstrument, { slot = $26 }
  emit SpcPan, { pan = $A0 }
  emit SpcPitchSlide, { parameters = [$C0, $C0] }
  emit SpcNotes, { events = [$CB] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$26, $A0, $8E, $CB, $26] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$28, $07, $CB] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$26, $A0, $8E, $CB, $53] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$28, $0A, $CD] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$73, $CB, $26, $A0, $8E, $CB, $26] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$28, $07, $CB] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$26, $A0, $8E, $CB, $53] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$28, $0A, $CD] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$73] }
  emit SpcPitchSlideOff
  emit SpcJump, { target = (Song_TheColorOfTheSummerSky_Phrase06 & $FFFF) }

Song_TheColorOfTheSummerSky_Channel7:
  emit SpcPitchModulationOn
  emit SpcPan, { pan = $50 }
  emit SpcChannelVolume, { volume = $6E }
  emit SpcInstrument, { slot = $25 }
  emit SpcNotes, { events = [$D1] }
  emit SpcOctave, { octave = $05 }
  emit SpcNotes, { events = [$55] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0A, $55, $0A] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$55] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0A, $46, $0A] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$55] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0A, $28, $0A] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$55] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0A, $46, $0A] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$55] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0A, $55, $0A] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$55] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0A, $46, $0A] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$55] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0A, $28, $0A] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$55] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0A, $46, $0A] }

Song_TheColorOfTheSummerSky_Phrase07:
  emit SpcPan, { pan = $50 }
  emit SpcChannelVolume, { volume = $6E }
  emit SpcInstrument, { slot = $25 }
  emit SpcLoopStart, { count = $0B }
  emit SpcOctave, { octave = $05 }
  emit SpcNotes, { events = [$55] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0A, $55, $0A] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$55] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0A, $46, $0A] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$55] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0A, $28, $0A] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$55] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0A, $46, $0A] }
  emit SpcLoopEnd
  emit SpcChannelVolume, { volume = $5A }
  emit SpcInstrument, { slot = $26 }
  emit SpcPan, { pan = $60 }
  emit SpcPitchSlide, { parameters = [$C0, $C0] }
  emit SpcNotes, { events = [$CD] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$04, $BE, $CD, $04, $BE, $CD, $04, $BE, $CD, $22, $46, $CD] }
  emit SpcNotes, { events = [$04, $BE, $CD, $04, $BE, $CD, $04, $BE, $CD, $22, $46] }
  emit SpcPitchSlideOff
  emit SpcJump, { target = (Song_TheColorOfTheSummerSky_Phrase07 & $FFFF) }

Song_TheColorOfTheSummerSky_Channel8:
  emit SpcPitchModulationOn
  emit SpcPan, { pan = $30 }
  emit SpcChannelVolume, { volume = $64 }
  emit SpcInstrument, { slot = $27 }
  emit SpcNotes, { events = [$D1] }
  emit SpcOctave, { octave = $06 }
  emit SpcNotes, { events = [$55, $55, $CD, $55, $46, $46, $CD, $46, $28, $28, $CD, $28] }
  emit SpcNotes, { events = [$46, $46, $CD, $46, $55, $55, $CD, $55, $46, $46, $CD, $46] }
  emit SpcNotes, { events = [$28, $28, $CD, $28, $46, $46, $CD, $46] }

Song_TheColorOfTheSummerSky_Phrase08:
  emit SpcPan, { pan = $AA }
  emit SpcChannelVolume, { volume = $73 }
  emit SpcInstrument, { slot = $24 }
  emit SpcLoopStart, { count = $0B }
  emit SpcOctave, { octave = $04 }
  emit SpcNotes, { events = [$50, $6E, $8C, $6E] }
  emit SpcLoopEnd
  emit SpcChannelVolume, { volume = $64 }
  emit SpcInstrument, { slot = $26 }
  emit SpcPan, { pan = $40 }
  emit SpcPitchSlide, { parameters = [$C0, $C0] }
  emit SpcLoopStart, { count = $03 }
  emit SpcNotes, { events = [$4D, $4D] }
  emit SpcLoopEnd
  emit SpcPitchSlideOff
  emit SpcJump, { target = (Song_TheColorOfTheSummerSky_Phrase08 & $FFFF) }

Song_TheColorOfTheSummerSky_End:
