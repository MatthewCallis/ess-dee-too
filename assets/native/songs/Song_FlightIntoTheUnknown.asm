; SONG-01 - Flight into the Unknown.
  emit SpcSongHeader, {
    payload_bytes = Song_FlightIntoTheUnknown_End - Song_FlightIntoTheUnknown - 2,
    pointer_origin = (Song_FlightIntoTheUnknown_Channel1 & $FFFF),
    channel_starts = [
      (Song_FlightIntoTheUnknown_Channel1 & $FFFF), (Song_FlightIntoTheUnknown_Channel2 & $FFFF),
      (Song_FlightIntoTheUnknown_Channel3 & $FFFF), (Song_FlightIntoTheUnknown_Channel4 & $FFFF),
      (Song_FlightIntoTheUnknown_Channel5 & $FFFF), (Song_FlightIntoTheUnknown_Channel6 & $FFFF),
      (Song_FlightIntoTheUnknown_Channel7 & $FFFF), (Song_FlightIntoTheUnknown_Channel8 & $FFFF)
    ],
    channel_end = (Song_FlightIntoTheUnknown_End & $FFFF)
  }

Song_FlightIntoTheUnknown_Channel1:
  emit SpcTempo, { tempo = $78 }
  emit SpcGlobalVolume, { volume = $A5 }
  emit SpcFF88Parameter, { value = $21 }
  emit SpcNotes, { events = [$D1] }
  emit SpcPan, { pan = $80 }
  emit SpcNotes, { events = [$C4] }
  emit SpcOctave, { octave = $06 }
  emit SpcChannelVolume, { volume = $FF }
  emit SpcInstrument, { slot = $21 }
  emit SpcNotes, { events = [$6E] }

Song_FlightIntoTheUnknown_Phrase01:
  emit SpcOctave, { octave = $06 }
  emit SpcLoopStart, { count = $01 }
  emit SpcOctaveDecrement
  emit SpcChannelVolume, { volume = $A0 }
  emit SpcInstrument, { slot = $20 }
  emit SpcNotes, { events = [$6E] }
  emit SpcOctaveIncrement
  emit SpcChannelVolume, { volume = $FF }
  emit SpcInstrument, { slot = $21 }
  emit SpcNotes, { events = [$6E] }
  emit SpcOctaveDecrement
  emit SpcChannelVolume, { volume = $A0 }
  emit SpcInstrument, { slot = $20 }
  emit SpcNotes, { events = [$6E] }
  emit SpcOctaveIncrement
  emit SpcChannelVolume, { volume = $FF }
  emit SpcInstrument, { slot = $21 }
  emit SpcNotes, { events = [$6E] }
  emit SpcOctaveDecrement
  emit SpcChannelVolume, { volume = $A0 }
  emit SpcInstrument, { slot = $20 }
  emit SpcNotes, { events = [$6E] }
  emit SpcOctaveIncrement
  emit SpcChannelVolume, { volume = $FF }
  emit SpcInstrument, { slot = $21 }
  emit SpcNotes, { events = [$6E] }
  emit SpcOctaveDecrement
  emit SpcChannelVolume, { volume = $A0 }
  emit SpcInstrument, { slot = $20 }
  emit SpcNotes, { events = [$6E] }
  emit SpcOctaveIncrement
  emit SpcChannelVolume, { volume = $FF }
  emit SpcInstrument, { slot = $21 }
  emit SpcNotes, { events = [$6E] }
  emit SpcOctaveDecrement
  emit SpcChannelVolume, { volume = $A0 }
  emit SpcInstrument, { slot = $20 }
  emit SpcNotes, { events = [$6E] }
  emit SpcOctaveIncrement
  emit SpcChannelVolume, { volume = $FF }
  emit SpcInstrument, { slot = $21 }
  emit SpcNotes, { events = [$6E] }
  emit SpcOctaveDecrement
  emit SpcChannelVolume, { volume = $A0 }
  emit SpcInstrument, { slot = $20 }
  emit SpcNotes, { events = [$6E] }
  emit SpcOctaveIncrement
  emit SpcChannelVolume, { volume = $FF }
  emit SpcInstrument, { slot = $21 }
  emit SpcNotes, { events = [$6E] }
  emit SpcOctaveDecrement
  emit SpcChannelVolume, { volume = $A0 }
  emit SpcInstrument, { slot = $20 }
  emit SpcNotes, { events = [$6E] }
  emit SpcOctaveIncrement
  emit SpcChannelVolume, { volume = $FF }
  emit SpcInstrument, { slot = $21 }
  emit SpcNotes, { events = [$6E] }
  emit SpcOctaveDecrement
  emit SpcChannelVolume, { volume = $A0 }
  emit SpcInstrument, { slot = $20 }
  emit SpcNotes, { events = [$6E] }
  emit SpcOctaveIncrement
  emit SpcChannelVolume, { volume = $FF }
  emit SpcInstrument, { slot = $21 }
  emit SpcNotes, { events = [$6E] }
  emit SpcOctaveDecrement
  emit SpcChannelVolume, { volume = $A0 }
  emit SpcInstrument, { slot = $20 }
  emit SpcNotes, { events = [$6E] }
  emit SpcOctaveIncrement
  emit SpcChannelVolume, { volume = $FF }
  emit SpcInstrument, { slot = $21 }
  emit SpcNotes, { events = [$6E] }
  emit SpcOctaveDecrement
  emit SpcChannelVolume, { volume = $A0 }
  emit SpcInstrument, { slot = $20 }
  emit SpcNotes, { events = [$6E] }
  emit SpcOctaveIncrement
  emit SpcChannelVolume, { volume = $FF }
  emit SpcInstrument, { slot = $21 }
  emit SpcNotes, { events = [$70, $73] }
  emit SpcOctaveDecrement
  emit SpcChannelVolume, { volume = $A0 }
  emit SpcInstrument, { slot = $20 }
  emit SpcNotes, { events = [$6E] }
  emit SpcOctaveIncrement
  emit SpcChannelVolume, { volume = $FF }
  emit SpcInstrument, { slot = $21 }
  emit SpcNotes, { events = [$6E] }
  emit SpcOctaveDecrement
  emit SpcChannelVolume, { volume = $A0 }
  emit SpcInstrument, { slot = $20 }
  emit SpcNotes, { events = [$6E] }
  emit SpcOctaveIncrement
  emit SpcChannelVolume, { volume = $FF }
  emit SpcInstrument, { slot = $21 }
  emit SpcNotes, { events = [$6E] }
  emit SpcOctaveDecrement
  emit SpcChannelVolume, { volume = $A0 }
  emit SpcInstrument, { slot = $20 }
  emit SpcNotes, { events = [$6E] }
  emit SpcOctaveIncrement
  emit SpcChannelVolume, { volume = $FF }
  emit SpcInstrument, { slot = $21 }
  emit SpcNotes, { events = [$6E] }
  emit SpcOctaveDecrement
  emit SpcChannelVolume, { volume = $A0 }
  emit SpcInstrument, { slot = $20 }
  emit SpcNotes, { events = [$6E] }
  emit SpcOctaveIncrement
  emit SpcChannelVolume, { volume = $FF }
  emit SpcInstrument, { slot = $21 }
  emit SpcNotes, { events = [$6E] }
  emit SpcOctaveDecrement
  emit SpcChannelVolume, { volume = $A0 }
  emit SpcInstrument, { slot = $20 }
  emit SpcNotes, { events = [$6E] }
  emit SpcOctaveIncrement
  emit SpcChannelVolume, { volume = $FF }
  emit SpcInstrument, { slot = $21 }
  emit SpcNotes, { events = [$6E] }
  emit SpcOctaveDecrement
  emit SpcChannelVolume, { volume = $A0 }
  emit SpcInstrument, { slot = $20 }
  emit SpcNotes, { events = [$6E] }
  emit SpcOctaveIncrement
  emit SpcChannelVolume, { volume = $FF }
  emit SpcInstrument, { slot = $21 }
  emit SpcNotes, { events = [$6E] }
  emit SpcOctaveDecrement
  emit SpcChannelVolume, { volume = $A0 }
  emit SpcInstrument, { slot = $20 }
  emit SpcNotes, { events = [$6E] }
  emit SpcOctaveIncrement
  emit SpcChannelVolume, { volume = $FF }
  emit SpcInstrument, { slot = $21 }
  emit SpcNotes, { events = [$6E] }
  emit SpcOctaveDecrement
  emit SpcChannelVolume, { volume = $A0 }
  emit SpcInstrument, { slot = $20 }
  emit SpcNotes, { events = [$6E] }
  emit SpcOctaveIncrement
  emit SpcChannelVolume, { volume = $FF }
  emit SpcInstrument, { slot = $21 }
  emit SpcNotes, { events = [$73, $73, $73, $73] }
  emit SpcLoopEnd
  emit SpcOctaveDecrement
  emit SpcChannelVolume, { volume = $A0 }
  emit SpcInstrument, { slot = $20 }
  emit SpcNotes, { events = [$6E] }
  emit SpcOctaveIncrement
  emit SpcChannelVolume, { volume = $FF }
  emit SpcInstrument, { slot = $21 }
  emit SpcNotes, { events = [$70] }
  emit SpcOctaveDecrement
  emit SpcChannelVolume, { volume = $A0 }
  emit SpcInstrument, { slot = $20 }
  emit SpcNotes, { events = [$71, $73, $74, $74, $74] }
  emit SpcOctaveIncrement
  emit SpcChannelVolume, { volume = $FF }
  emit SpcInstrument, { slot = $21 }
  emit SpcNotes, { events = [$71] }
  emit SpcOctaveDecrement
  emit SpcChannelVolume, { volume = $A0 }
  emit SpcInstrument, { slot = $20 }
  emit SpcNotes, { events = [$71, $70] }
  emit SpcOctaveIncrement
  emit SpcChannelVolume, { volume = $FF }
  emit SpcInstrument, { slot = $21 }
  emit SpcNotes, { events = [$70] }
  emit SpcOctaveDecrement
  emit SpcChannelVolume, { volume = $A0 }
  emit SpcInstrument, { slot = $20 }
  emit SpcNotes, { events = [$70, $73, $71] }
  emit SpcOctaveIncrement
  emit SpcChannelVolume, { volume = $FF }
  emit SpcInstrument, { slot = $21 }
  emit SpcNotes, { events = [$71] }
  emit SpcOctaveDecrement
  emit SpcChannelVolume, { volume = $A0 }
  emit SpcInstrument, { slot = $20 }
  emit SpcNotes, { events = [$73, $73, $6E] }
  emit SpcOctaveIncrement
  emit SpcChannelVolume, { volume = $FF }
  emit SpcInstrument, { slot = $21 }
  emit SpcNotes, { events = [$70] }
  emit SpcOctaveDecrement
  emit SpcChannelVolume, { volume = $A0 }
  emit SpcInstrument, { slot = $20 }
  emit SpcNotes, { events = [$71, $73, $74, $74, $74] }
  emit SpcOctaveIncrement
  emit SpcChannelVolume, { volume = $FF }
  emit SpcInstrument, { slot = $21 }
  emit SpcNotes, { events = [$71] }
  emit SpcOctaveDecrement
  emit SpcChannelVolume, { volume = $A0 }
  emit SpcInstrument, { slot = $20 }
  emit SpcNotes, { events = [$71, $70] }
  emit SpcOctaveIncrement
  emit SpcChannelVolume, { volume = $FF }
  emit SpcInstrument, { slot = $21 }
  emit SpcNotes, { events = [$70] }
  emit SpcOctaveDecrement
  emit SpcChannelVolume, { volume = $A0 }
  emit SpcInstrument, { slot = $20 }
  emit SpcNotes, { events = [$71, $73, $73, $71] }
  emit SpcOctaveIncrement
  emit SpcChannelVolume, { volume = $FF }
  emit SpcInstrument, { slot = $21 }
  emit SpcNotes, { events = [$73] }
  emit SpcOctaveDecrement
  emit SpcChannelVolume, { volume = $A0 }
  emit SpcInstrument, { slot = $20 }
  emit SpcNotes, { events = [$71, $73, $6E] }
  emit SpcOctaveIncrement
  emit SpcChannelVolume, { volume = $FF }
  emit SpcInstrument, { slot = $21 }
  emit SpcNotes, { events = [$70] }
  emit SpcOctaveDecrement
  emit SpcChannelVolume, { volume = $A0 }
  emit SpcInstrument, { slot = $20 }
  emit SpcNotes, { events = [$71, $73, $74, $74, $74] }
  emit SpcOctaveIncrement
  emit SpcChannelVolume, { volume = $FF }
  emit SpcInstrument, { slot = $21 }
  emit SpcNotes, { events = [$71] }
  emit SpcOctaveDecrement
  emit SpcChannelVolume, { volume = $A0 }
  emit SpcInstrument, { slot = $20 }
  emit SpcNotes, { events = [$71, $70] }
  emit SpcOctaveIncrement
  emit SpcChannelVolume, { volume = $FF }
  emit SpcInstrument, { slot = $21 }
  emit SpcNotes, { events = [$70] }
  emit SpcOctaveDecrement
  emit SpcChannelVolume, { volume = $A0 }
  emit SpcInstrument, { slot = $20 }
  emit SpcNotes, { events = [$70, $73, $71] }
  emit SpcOctaveIncrement
  emit SpcChannelVolume, { volume = $FF }
  emit SpcInstrument, { slot = $21 }
  emit SpcNotes, { events = [$71] }
  emit SpcOctaveDecrement
  emit SpcChannelVolume, { volume = $A0 }
  emit SpcInstrument, { slot = $20 }
  emit SpcNotes, { events = [$73, $73, $6E] }
  emit SpcOctaveIncrement
  emit SpcChannelVolume, { volume = $FF }
  emit SpcInstrument, { slot = $21 }
  emit SpcNotes, { events = [$70] }
  emit SpcOctaveDecrement
  emit SpcChannelVolume, { volume = $A0 }
  emit SpcInstrument, { slot = $20 }
  emit SpcNotes, { events = [$71, $73, $74, $74, $74] }
  emit SpcOctaveIncrement
  emit SpcChannelVolume, { volume = $FF }
  emit SpcInstrument, { slot = $21 }
  emit SpcNotes, { events = [$71] }
  emit SpcOctaveDecrement
  emit SpcChannelVolume, { volume = $A0 }
  emit SpcInstrument, { slot = $20 }
  emit SpcNotes, { events = [$71, $70] }
  emit SpcOctaveIncrement
  emit SpcChannelVolume, { volume = $FF }
  emit SpcInstrument, { slot = $21 }
  emit SpcNotes, { events = [$70] }
  emit SpcOctaveDecrement
  emit SpcChannelVolume, { volume = $A0 }
  emit SpcInstrument, { slot = $20 }
  emit SpcNotes, { events = [$71, $73, $73, $71] }
  emit SpcOctaveIncrement
  emit SpcChannelVolume, { volume = $FF }
  emit SpcInstrument, { slot = $21 }
  emit SpcNotes, { events = [$73, $73] }
  emit SpcOctaveDecrement
  emit SpcChannelVolume, { volume = $A0 }
  emit SpcInstrument, { slot = $20 }
  emit SpcNotes, { events = [$71, $6E] }
  emit SpcOctaveIncrement
  emit SpcChannelVolume, { volume = $FF }
  emit SpcInstrument, { slot = $21 }
  emit SpcNotes, { events = [$70] }
  emit SpcOctaveDecrement
  emit SpcChannelVolume, { volume = $A0 }
  emit SpcInstrument, { slot = $20 }
  emit SpcNotes, { events = [$71, $73, $74, $74, $74] }
  emit SpcOctaveIncrement
  emit SpcChannelVolume, { volume = $FF }
  emit SpcInstrument, { slot = $21 }
  emit SpcNotes, { events = [$71] }
  emit SpcOctaveDecrement
  emit SpcChannelVolume, { volume = $A0 }
  emit SpcInstrument, { slot = $20 }
  emit SpcNotes, { events = [$71, $70] }
  emit SpcOctaveIncrement
  emit SpcChannelVolume, { volume = $FF }
  emit SpcInstrument, { slot = $21 }
  emit SpcNotes, { events = [$70] }
  emit SpcOctaveDecrement
  emit SpcChannelVolume, { volume = $A0 }
  emit SpcInstrument, { slot = $20 }
  emit SpcNotes, { events = [$70, $73, $71] }
  emit SpcOctaveIncrement
  emit SpcChannelVolume, { volume = $FF }
  emit SpcInstrument, { slot = $21 }
  emit SpcNotes, { events = [$71] }
  emit SpcOctaveDecrement
  emit SpcChannelVolume, { volume = $A0 }
  emit SpcInstrument, { slot = $20 }
  emit SpcNotes, { events = [$73, $73, $6E] }
  emit SpcOctaveIncrement
  emit SpcChannelVolume, { volume = $FF }
  emit SpcInstrument, { slot = $21 }
  emit SpcNotes, { events = [$70] }
  emit SpcOctaveDecrement
  emit SpcChannelVolume, { volume = $A0 }
  emit SpcInstrument, { slot = $20 }
  emit SpcNotes, { events = [$71, $73, $74, $74, $74] }
  emit SpcOctaveIncrement
  emit SpcChannelVolume, { volume = $FF }
  emit SpcInstrument, { slot = $21 }
  emit SpcNotes, { events = [$71] }
  emit SpcOctaveDecrement
  emit SpcChannelVolume, { volume = $A0 }
  emit SpcInstrument, { slot = $20 }
  emit SpcNotes, { events = [$71, $70] }
  emit SpcOctaveIncrement
  emit SpcChannelVolume, { volume = $FF }
  emit SpcInstrument, { slot = $21 }
  emit SpcNotes, { events = [$70] }
  emit SpcOctaveDecrement
  emit SpcChannelVolume, { volume = $A0 }
  emit SpcInstrument, { slot = $20 }
  emit SpcNotes, { events = [$71, $73, $73, $71] }
  emit SpcOctaveIncrement
  emit SpcChannelVolume, { volume = $FF }
  emit SpcInstrument, { slot = $21 }
  emit SpcNotes, { events = [$73] }
  emit SpcOctaveDecrement
  emit SpcChannelVolume, { volume = $A0 }
  emit SpcInstrument, { slot = $20 }
  emit SpcNotes, { events = [$71, $73, $6E] }
  emit SpcOctaveIncrement
  emit SpcChannelVolume, { volume = $FF }
  emit SpcInstrument, { slot = $21 }
  emit SpcNotes, { events = [$70] }
  emit SpcOctaveDecrement
  emit SpcChannelVolume, { volume = $A0 }
  emit SpcInstrument, { slot = $20 }
  emit SpcNotes, { events = [$71, $73, $74, $74, $74] }
  emit SpcOctaveIncrement
  emit SpcChannelVolume, { volume = $FF }
  emit SpcInstrument, { slot = $21 }
  emit SpcNotes, { events = [$71] }
  emit SpcOctaveDecrement
  emit SpcChannelVolume, { volume = $A0 }
  emit SpcInstrument, { slot = $20 }
  emit SpcNotes, { events = [$71, $70] }
  emit SpcOctaveIncrement
  emit SpcChannelVolume, { volume = $FF }
  emit SpcInstrument, { slot = $21 }
  emit SpcNotes, { events = [$70] }
  emit SpcOctaveDecrement
  emit SpcChannelVolume, { volume = $A0 }
  emit SpcInstrument, { slot = $20 }
  emit SpcNotes, { events = [$70, $73, $71] }
  emit SpcOctaveIncrement
  emit SpcChannelVolume, { volume = $FF }
  emit SpcInstrument, { slot = $21 }
  emit SpcNotes, { events = [$71] }
  emit SpcOctaveDecrement
  emit SpcChannelVolume, { volume = $A0 }
  emit SpcInstrument, { slot = $20 }
  emit SpcNotes, { events = [$73, $73, $6E] }
  emit SpcOctaveIncrement
  emit SpcChannelVolume, { volume = $FF }
  emit SpcInstrument, { slot = $21 }
  emit SpcNotes, { events = [$70] }
  emit SpcOctaveDecrement
  emit SpcChannelVolume, { volume = $A0 }
  emit SpcInstrument, { slot = $20 }
  emit SpcNotes, { events = [$71, $73, $74, $74, $74] }
  emit SpcOctaveIncrement
  emit SpcChannelVolume, { volume = $FF }
  emit SpcInstrument, { slot = $21 }
  emit SpcNotes, { events = [$71] }
  emit SpcOctaveDecrement
  emit SpcChannelVolume, { volume = $A0 }
  emit SpcInstrument, { slot = $20 }
  emit SpcNotes, { events = [$71, $6E] }
  emit SpcOctaveIncrement
  emit SpcChannelVolume, { volume = $FF }
  emit SpcInstrument, { slot = $21 }
  emit SpcNotes, { events = [$70] }
  emit SpcOctaveDecrement
  emit SpcChannelVolume, { volume = $A0 }
  emit SpcInstrument, { slot = $20 }
  emit SpcNotes, { events = [$75, $75] }
  emit SpcOctaveIncrement
  emit SpcChannelVolume, { volume = $FF }
  emit SpcInstrument, { slot = $21 }
  emit SpcNotes, { events = [$73, $73, $73, $73] }
  emit SpcOctaveDecrement
  emit SpcChannelVolume, { volume = $A0 }
  emit SpcInstrument, { slot = $20 }
  emit SpcNotes, { events = [$73] }
  emit SpcOctaveIncrement
  emit SpcChannelVolume, { volume = $FF }
  emit SpcInstrument, { slot = $21 }
  emit SpcNotes, { events = [$73, $71] }
  emit SpcOctaveDecrement
  emit SpcChannelVolume, { volume = $A0 }
  emit SpcInstrument, { slot = $20 }
  emit SpcNotes, { events = [$70] }
  emit SpcOctaveIncrement
  emit SpcChannelVolume, { volume = $FF }
  emit SpcInstrument, { slot = $21 }
  emit SpcNotes, { events = [$70, $70, $70, $71, $73] }
  emit SpcOctaveDecrement
  emit SpcChannelVolume, { volume = $A0 }
  emit SpcInstrument, { slot = $20 }
  emit SpcNotes, { events = [$73, $6E, $6E, $6E, $6E, $6E, $6E, $6E, $6E, $6E, $6E, $6E] }
  emit SpcNotes, { events = [$6E, $6E, $6E, $6E, $6E, $6E, $6E, $6E, $6E, $6E, $6E, $73] }
  emit SpcOctaveIncrement
  emit SpcChannelVolume, { volume = $FF }
  emit SpcInstrument, { slot = $21 }
  emit SpcNotes, { events = [$71, $71, $73, $73, $73] }
  emit SpcJump, { target = (Song_FlightIntoTheUnknown_Phrase01 & $FFFF) }

Song_FlightIntoTheUnknown_Channel2:
  emit SpcNotes, { events = [$D1] }
  emit SpcPan, { pan = $80 }
  emit SpcChannelVolume, { volume = $82 }
  emit SpcNotes, { events = [$C3] }

Song_FlightIntoTheUnknown_Phrase02:
  emit SpcLoopStart, { count = $01 }
  emit SpcOctave, { octave = $06 }
  emit SpcInstrument, { slot = $22 }
  emit SpcNotes, { events = [$71, $73, $73] }
  emit SpcInstrument, { slot = $23 }
  emit SpcNotes, { events = [$71] }
  emit SpcInstrument, { slot = $22 }
  emit SpcNotes, { events = [$73, $73, $71, $73, $73] }
  emit SpcInstrument, { slot = $23 }
  emit SpcNotes, { events = [$71] }
  emit SpcInstrument, { slot = $22 }
  emit SpcNotes, { events = [$73, $73, $71, $73, $73] }
  emit SpcInstrument, { slot = $23 }
  emit SpcNotes, { events = [$71] }
  emit SpcInstrument, { slot = $22 }
  emit SpcNotes, { events = [$73, $73, $71, $73, $73] }
  emit SpcInstrument, { slot = $23 }
  emit SpcNotes, { events = [$71] }
  emit SpcInstrument, { slot = $22 }
  emit SpcNotes, { events = [$73, $73, $71, $73, $73] }
  emit SpcInstrument, { slot = $23 }
  emit SpcNotes, { events = [$71] }
  emit SpcInstrument, { slot = $22 }
  emit SpcNotes, { events = [$73, $73, $71, $73, $73] }
  emit SpcInstrument, { slot = $23 }
  emit SpcNotes, { events = [$71] }
  emit SpcInstrument, { slot = $22 }
  emit SpcNotes, { events = [$73, $73, $71, $73, $73] }
  emit SpcInstrument, { slot = $23 }
  emit SpcNotes, { events = [$71] }
  emit SpcInstrument, { slot = $22 }
  emit SpcNotes, { events = [$73, $73, $71, $73, $73] }
  emit SpcInstrument, { slot = $23 }
  emit SpcNotes, { events = [$73] }
  emit SpcInstrument, { slot = $22 }
  emit SpcNotes, { events = [$73, $73, $73, $71, $73, $73] }
  emit SpcInstrument, { slot = $23 }
  emit SpcNotes, { events = [$71] }
  emit SpcInstrument, { slot = $22 }
  emit SpcNotes, { events = [$73, $73, $71, $73, $73] }
  emit SpcInstrument, { slot = $23 }
  emit SpcNotes, { events = [$75] }
  emit SpcInstrument, { slot = $22 }
  emit SpcNotes, { events = [$75, $73, $73, $75, $CF, $71, $73, $73] }
  emit SpcInstrument, { slot = $23 }
  emit SpcNotes, { events = [$71] }
  emit SpcInstrument, { slot = $22 }
  emit SpcNotes, { events = [$73, $73, $71, $73, $73] }
  emit SpcInstrument, { slot = $23 }
  emit SpcNotes, { events = [$71] }
  emit SpcInstrument, { slot = $22 }
  emit SpcNotes, { events = [$73, $73, $71, $73, $73] }
  emit SpcInstrument, { slot = $23 }
  emit SpcNotes, { events = [$71] }
  emit SpcInstrument, { slot = $22 }
  emit SpcNotes, { events = [$73, $73, $71, $73, $73] }
  emit SpcInstrument, { slot = $23 }
  emit SpcNotes, { events = [$71] }
  emit SpcInstrument, { slot = $22 }
  emit SpcNotes, { events = [$73, $73, $71, $73, $73] }
  emit SpcInstrument, { slot = $23 }
  emit SpcNotes, { events = [$71] }
  emit SpcInstrument, { slot = $22 }
  emit SpcNotes, { events = [$73, $73, $71, $73, $73] }
  emit SpcInstrument, { slot = $23 }
  emit SpcNotes, { events = [$73] }
  emit SpcInstrument, { slot = $22 }
  emit SpcNotes, { events = [$73, $73, $73, $71, $73, $73] }
  emit SpcInstrument, { slot = $23 }
  emit SpcNotes, { events = [$71] }
  emit SpcInstrument, { slot = $22 }
  emit SpcNotes, { events = [$73, $73, $71, $73, $73] }
  emit SpcInstrument, { slot = $23 }
  emit SpcNotes, { events = [$73] }
  emit SpcInstrument, { slot = $22 }
  emit SpcNotes, { events = [$73] }
  emit SpcInstrument, { slot = $23 }
  emit SpcNotes, { events = [$73, $73] }
  emit SpcLoopEnd
  emit SpcLoopStart, { count = $03 }
  emit SpcInstrument, { slot = $22 }
  emit SpcNotes, { events = [$73, $73, $73, $73] }
  emit SpcInstrument, { slot = $23 }
  emit SpcNotes, { events = [$71] }
  emit SpcInstrument, { slot = $22 }
  emit SpcNotes, { events = [$73, $71, $73, $71] }
  emit SpcInstrument, { slot = $23 }
  emit SpcNotes, { events = [$71] }
  emit SpcInstrument, { slot = $22 }
  emit SpcNotes, { events = [$73, $73, $73, $73, $73, $73] }
  emit SpcInstrument, { slot = $23 }
  emit SpcNotes, { events = [$71] }
  emit SpcInstrument, { slot = $22 }
  emit SpcNotes, { events = [$73, $71, $73, $71] }
  emit SpcInstrument, { slot = $23 }
  emit SpcNotes, { events = [$73] }
  emit SpcInstrument, { slot = $22 }
  emit SpcNotes, { events = [$73, $73, $73, $73, $73, $73, $73] }
  emit SpcInstrument, { slot = $23 }
  emit SpcNotes, { events = [$71] }
  emit SpcInstrument, { slot = $22 }
  emit SpcNotes, { events = [$73, $71, $73, $71] }
  emit SpcInstrument, { slot = $23 }
  emit SpcNotes, { events = [$71] }
  emit SpcInstrument, { slot = $22 }
  emit SpcNotes, { events = [$73, $73, $73, $73, $73, $73] }
  emit SpcInstrument, { slot = $23 }
  emit SpcNotes, { events = [$71] }
  emit SpcInstrument, { slot = $22 }
  emit SpcNotes, { events = [$73, $73, $75, $75, $75, $75, $73, $73] }
  emit SpcInstrument, { slot = $23 }
  emit SpcNotes, { events = [$73] }
  emit SpcInstrument, { slot = $22 }
  emit SpcNotes, { events = [$71, $73] }
  emit SpcLoopEnd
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
  emit SpcNotes, { events = [$73, $73] }
  emit SpcInstrument, { slot = $23 }
  emit SpcNotes, { events = [$70, $71, $71, $6E] }
  emit SpcInstrument, { slot = $22 }
  emit SpcNotes, { events = [$6E, $6E, $6E, $6E, $6E, $6E, $6E, $6E, $6E, $6E, $6E, $6E] }
  emit SpcNotes, { events = [$6E, $6E, $73, $73, $73, $73, $6E, $6E, $6E, $6E, $6E, $6E] }
  emit SpcNotes, { events = [$75, $75, $73, $73, $73] }
  emit SpcInstrument, { slot = $23 }
  emit SpcNotes, { events = [$73] }
  emit SpcInstrument, { slot = $22 }
  emit SpcNotes, { events = [$73, $73, $73] }
  emit SpcJump, { target = (Song_FlightIntoTheUnknown_Phrase02 & $FFFF) }

Song_FlightIntoTheUnknown_Channel3:
  emit SpcNotes, { events = [$D1] }
  emit SpcPan, { pan = $80 }
  emit SpcChannelVolume, { volume = $BE }
  emit SpcInstrument, { slot = $27 }
  emit SpcNotes, { events = [$C3] }

Song_FlightIntoTheUnknown_Phrase03:
  emit SpcLoopStart, { count = $01 }
  emit SpcOctave, { octave = $05 }
  emit SpcNotes, { events = [$57, $C2, $CD, $D1, $57, $C2, $D1, $57, $C2, $D1, $57, $C2] }
  emit SpcNotes, { events = [$CD, $D1, $57, $C2, $D1, $57, $C2, $D1, $57, $C2, $CD, $D1] }
  emit SpcNotes, { events = [$57, $C2, $D1, $57, $C2, $D1, $57, $C2, $CD, $D1, $57, $C2] }
  emit SpcNotes, { events = [$D1, $57, $C2, $D1, $57, $C2, $CD, $D1, $57, $C2, $D1, $57] }
  emit SpcNotes, { events = [$C2, $D1, $57, $C2, $CD, $D1, $57, $C2, $D1, $57, $C2, $D1] }
  emit SpcNotes, { events = [$57, $C2, $CD, $D1, $57, $C2, $D1, $57, $C2, $D1, $57, $C2] }
  emit SpcNotes, { events = [$D1, $75, $C2, $D1, $75, $C2, $D1, $75, $C2, $D1, $57, $C2] }
  emit SpcNotes, { events = [$CD, $D1, $57, $C2, $D1, $57, $C2, $D1, $57, $C2, $CD, $D1] }
  emit SpcNotes, { events = [$57, $C2, $D1, $57, $C2, $D1, $57, $C2, $CD, $D1, $57, $C2] }
  emit SpcNotes, { events = [$D1, $57, $C2, $D1, $57, $C2, $CD, $D1, $57, $C2, $D1, $57] }
  emit SpcNotes, { events = [$C2, $D1, $57, $C2, $CD, $D1, $57, $C2, $D1, $57, $C2, $D1] }
  emit SpcNotes, { events = [$57, $C2, $CD, $D1, $57, $C2, $D1, $57, $C2, $D1, $57, $C2] }
  emit SpcNotes, { events = [$CD, $D1, $57, $C2, $D1, $57, $C2, $D1, $57, $C2, $CD, $D1] }
  emit SpcNotes, { events = [$57, $C2, $D1, $57, $C2, $D1, $57, $C2, $CD, $D1, $57, $C2] }
  emit SpcNotes, { events = [$D1, $57, $C2, $D1, $57, $C2, $CD, $D1, $57, $C2, $D1, $57] }
  emit SpcNotes, { events = [$C2, $D1, $57, $C2, $CD, $D1, $57, $C2, $D1, $57, $C2, $D1] }
  emit SpcNotes, { events = [$75, $C2, $D1, $75, $C2, $D1, $75, $C2, $D1, $75, $C2, $D1] }
  emit SpcNotes, { events = [$93, $C2, $CD, $D1, $93, $C2, $D1, $93, $C2, $D1, $93, $C2] }
  emit SpcNotes, { events = [$CD, $D1, $93, $C2, $D1, $93, $C2, $D1, $93, $C2, $CD, $D1] }
  emit SpcNotes, { events = [$93, $C2, $D1, $93, $C2, $D1, $93, $C2, $CD, $D1, $93, $C2] }
  emit SpcNotes, { events = [$D1, $93, $C2, $D1, $93, $C2, $CD, $D1, $93, $C2, $D1, $93] }
  emit SpcNotes, { events = [$C2, $D1, $93, $C2, $CD, $D1, $93, $C2, $D1, $93, $C2, $D1] }
  emit SpcNotes, { events = [$93, $C2, $CD, $D1, $93, $C2, $D1, $93, $C2, $D1, $93, $C2] }
  emit SpcNotes, { events = [$D1, $93, $C2, $D1, $93, $C2, $D1, $93, $C2, $D1, $93, $C2] }
  emit SpcNotes, { events = [$CD, $D1, $93, $C2, $D1, $93, $C2, $D1, $93, $C2, $CD, $D1] }
  emit SpcNotes, { events = [$93, $C2, $D1, $93, $C2, $D1, $93, $C2, $CD, $D1, $93, $C2] }
  emit SpcNotes, { events = [$D1, $93, $C2, $D1, $93, $C2, $CD, $D1, $93, $C2, $D1, $93] }
  emit SpcNotes, { events = [$C2, $D1, $93, $C2, $CD, $D1, $93, $C2, $D1, $93, $C2, $D1] }
  emit SpcNotes, { events = [$93, $C2, $CD, $D1, $93, $C2, $D1, $93, $C2, $D1, $93, $C2] }
  emit SpcNotes, { events = [$CD, $D1, $93, $C2, $D1, $93, $C2, $D1, $75, $C2, $D1, $75] }
  emit SpcNotes, { events = [$C2, $D1, $75, $C2, $D1, $75, $C2, $D1] }
  emit SpcLoopEnd
  emit SpcLoopStart, { count = $01 }
  emit SpcOctave, { octave = $05 }
  emit SpcNotes, { events = [$57, $C2, $D1, $75, $C2, $D1] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0C, $C2, $D1] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$57, $C2, $D1, $75, $C2, $D1] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0C, $C2, $D1] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$48, $C2, $CD, $D1, $57, $C2, $CD, $D1, $57, $C2, $D1, $75] }
  emit SpcNotes, { events = [$C2, $CD, $D1] }
  emit SpcOctaveIncrement
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0C, $C2, $D1] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$75, $C2, $D1, $0C, $C2, $D1] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$57, $C2, $D1, $75, $C2, $D1] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0C, $C2, $D1] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$57, $C2, $D1, $75, $C2, $D1] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0C, $C2, $D1] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$48, $C2, $CD, $D1, $57, $C2, $CD, $D1, $57, $C2, $D1, $75] }
  emit SpcNotes, { events = [$C2, $D1] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0C, $C2, $D1] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$75, $C2, $D1, $57, $C2, $D1, $48, $C2, $D1, $57, $C2, $D1] }
  emit SpcNotes, { events = [$75, $C2, $D1] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0C, $C2, $D1] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$57, $C2, $D1, $75, $C2, $D1] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0C, $C2, $D1] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$48, $C2, $CD, $D1, $57, $C2, $CD, $D1, $57, $C2, $D1, $75] }
  emit SpcNotes, { events = [$C2, $D1] }
  emit SpcOctaveIncrement
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0C, $C2, $D1] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$75, $C2, $D1, $57, $C2, $D1, $0C, $C2, $D1] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$57, $C2, $D1, $75, $C2, $D1] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0C, $C2, $D1] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$57, $C2, $D1, $75, $C2, $D1] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0C, $C2, $D1] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$48, $C2, $CD, $D1, $57, $C2, $CD, $D1, $57, $C2, $D1, $75] }
  emit SpcNotes, { events = [$C2, $D1] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0C, $C2, $D1, $2A, $C2, $D1] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$B1, $C2, $D1, $75, $C2, $D1, $93, $C2, $D1] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$2A, $C2, $D1, $48, $C2, $D1] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$93, $C2, $D1] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$2A, $C2, $D1, $48, $C2, $D1] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$93, $C2, $CD, $D1, $B1, $C2, $CD, $D1, $B1, $C2, $D1] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0C, $C2, $D1] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0C, $C2, $D1] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$B1, $C2, $D1, $93, $C2, $D1, $48, $C2, $D1] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$93, $C2, $D1] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$2A, $C2, $D1, $48, $C2, $D1] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$93, $C2, $D1] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$2A, $C2, $D1, $48, $C2, $D1] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$75, $C2, $CD, $D1, $B1, $C2, $CD, $D1, $B1, $C2, $D1] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0C, $C2, $D1, $2A, $C2, $D1, $0C, $C2, $D1] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$B1, $C2, $D1, $75, $C2, $D1, $93, $C2, $D1] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$2A, $C2, $D1, $48, $C2, $D1] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$93, $C2, $D1] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$2A, $C2, $D1, $48, $C2, $D1] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$93, $C2, $CD, $D1, $B1, $C2, $CD, $D1, $B1, $C2, $D1] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0C, $C2, $D1] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0C, $C2, $D1] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$B1, $C2, $D1, $93, $C2, $D1, $48, $C2, $D1] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$93, $C2, $D1] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$2A, $C2, $D1, $48, $C2, $D1] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$93, $C2, $D1] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$2A, $C2, $D1, $48, $C2, $D1] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$75, $C2, $CD, $D1, $B1, $C2, $CD, $D1, $B1, $C2, $D1] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0C, $C2, $D1, $2A, $C2, $D1, $0C, $C2, $D1] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$B1, $C2, $D1, $75, $C2, $D1] }
  emit SpcLoopEnd
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$55, $C0, $CD, $CF, $46, $C0, $CD, $CF, $28, $C0, $CD, $CF] }
  emit SpcNotes, { events = [$0C, $C2, $D1, $2A, $C2, $D1, $75, $C2, $D1] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0C, $C2, $D1] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$48, $C2, $D1] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$75, $C2, $D1, $0C, $C2, $D1, $9D] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0D] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$A3, $94, $97, $B4, $87, $87, $87, $89, $93, $C2, $D1] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$73, $CD, $73, $CD, $75, $C2, $D1] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$0A, $64] }
  emit SpcJump, { target = (Song_FlightIntoTheUnknown_Phrase03 & $FFFF) }

Song_FlightIntoTheUnknown_Channel4:
  emit SpcNotes, { events = [$D1] }
  emit SpcPitchModulationOn
  emit SpcPan, { pan = $B0 }
  emit SpcInstrument, { slot = $29 }
  emit SpcOctave, { octave = $04 }
  emit SpcChannelVolume, { volume = $1B }
  emit SpcNotes, { events = [$73] }
  emit SpcChannelVolume, { volume = $1E }
  emit SpcNotes, { events = [$91] }
  emit SpcChannelVolume, { volume = $21 }
  emit SpcNotes, { events = [$AF] }
  emit SpcOctaveIncrement
  emit SpcChannelVolume, { volume = $24 }
  emit SpcNotes, { events = [$0A] }
  emit SpcOctaveDecrement
  emit SpcChannelVolume, { volume = $27 }
  emit SpcNotes, { events = [$91] }
  emit SpcChannelVolume, { volume = $2A }
  emit SpcNotes, { events = [$AF] }
  emit SpcOctaveIncrement
  emit SpcChannelVolume, { volume = $2D }
  emit SpcNotes, { events = [$0A] }
  emit SpcChannelVolume, { volume = $30 }
  emit SpcNotes, { events = [$28] }
  emit SpcOctaveDecrement
  emit SpcChannelVolume, { volume = $33 }
  emit SpcNotes, { events = [$AF] }
  emit SpcOctaveIncrement
  emit SpcChannelVolume, { volume = $36 }
  emit SpcNotes, { events = [$0A] }
  emit SpcChannelVolume, { volume = $39 }
  emit SpcNotes, { events = [$28] }
  emit SpcChannelVolume, { volume = $3C }
  emit SpcNotes, { events = [$46] }
  emit SpcChannelVolume, { volume = $3F }
  emit SpcNotes, { events = [$28] }
  emit SpcChannelVolume, { volume = $42 }
  emit SpcNotes, { events = [$46] }
  emit SpcChannelVolume, { volume = $45 }
  emit SpcNotes, { events = [$55] }
  emit SpcChannelVolume, { volume = $48 }
  emit SpcNotes, { events = [$73] }

Song_FlightIntoTheUnknown_Phrase04:
  emit SpcPan, { pan = $B0 }
  emit SpcChannelVolume, { volume = $4B }
  emit SpcInstrument, { slot = $29 }
  emit SpcOctave, { octave = $05 }
  emit SpcNotes, { events = [$46, $55, $73, $91, $46, $55, $73, $91, $46, $55, $73, $91] }
  emit SpcNotes, { events = [$46, $55, $73, $91, $46, $55, $73, $91, $46, $55, $73, $91] }
  emit SpcNotes, { events = [$46, $55, $73, $91, $CD, $55, $73, $91, $46, $55, $73, $91] }
  emit SpcNotes, { events = [$46, $55, $73, $91, $46, $55, $73, $91, $46, $55, $73, $91] }
  emit SpcNotes, { events = [$46, $55, $73, $91, $46, $55, $73, $91, $46, $55, $73, $91] }
  emit SpcNotes, { events = [$CD, $55, $73, $91, $46, $55, $73, $91, $46, $55, $73, $91] }
  emit SpcNotes, { events = [$46, $55, $73, $91, $55, $73, $91, $AF, $73, $91, $AF] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0A] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$73, $91, $AF] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0A] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$73, $91, $AF] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0A] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$73, $91, $AF] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0A] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$73, $91, $AF] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0A] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$73, $91, $AF] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0A] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$73, $91, $AF] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0A, $CD] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$91, $AF] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0A] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$73, $91, $AF] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0A] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$73, $91, $AF] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0A] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$73, $91, $AF] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0A] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$73, $91, $AF] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0A] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$73, $91, $AF] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0A] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$73, $91, $AF] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0A] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$73, $91, $AF] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0A] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$AF, $91, $73, $55, $46, $55, $73, $91, $46, $55, $73, $91] }
  emit SpcNotes, { events = [$46, $55, $73, $91, $46, $55, $73, $91, $46, $55, $73, $91] }
  emit SpcNotes, { events = [$46, $55, $73, $91, $46, $55, $73, $91, $CD, $55, $73, $91] }
  emit SpcNotes, { events = [$46, $55, $73, $91, $46, $55, $73, $91, $46, $55, $73, $91] }
  emit SpcNotes, { events = [$46, $55, $73, $91, $46, $55, $73, $91, $46, $55, $73, $91] }
  emit SpcNotes, { events = [$46, $55, $73, $91, $CD, $55, $73, $91, $46, $55, $73, $91] }
  emit SpcNotes, { events = [$46, $55, $73, $91, $46, $55, $73, $91, $55, $73, $91, $AF] }
  emit SpcNotes, { events = [$73, $91, $AF] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0A] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$73, $91, $AF] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0A] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$73, $91, $AF] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0A] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$73, $91, $AF] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0A] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$73, $91, $AF] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0A] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$73, $91, $AF] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0A] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$73, $91, $AF] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0A, $CD] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$91, $AF] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0A] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$73, $91, $AF] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0A] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$73, $91, $AF] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0A] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$73, $91, $AF] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0A] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$73, $91, $AF] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0A] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$73, $91, $AF] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0A] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$73, $91, $AF] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0A] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$73, $91, $AF] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0A, $28, $46, $55, $73] }
  emit SpcLoopStart, { count = $01 }
  emit SpcChannelVolume, { volume = $7D }
  emit SpcInstrument, { slot = $25 }
  emit SpcPan, { pan = $A0 }
  emit SpcADSRSustainRate, { value = $14 }
  emit SpcNotes, { events = [$C5, $CB] }
  emit SpcOctave, { octave = $05 }
  emit SpcNotes, { events = [$56, $74] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0B, $52, $55, $B6, $BC] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$56, $74] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0B, $55, $46, $28, $0A, $B6, $BC] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$56, $74] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0B, $52, $55, $B6, $BC] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$56, $74] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0B, $55, $46, $28] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$AF, $B6, $BC, $92] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$29, $47, $91] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0A] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$AF, $73, $91, $46, $28, $73, $0A] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$AF] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$46] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$71, $91, $46, $28, $73, $0A] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$AF, $91, $B9] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$41, $23, $6E] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$05] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$AD, $92] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$29, $47, $91] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$46, $28, $46, $0A] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$AF, $91, $CD] }
  emit SpcLoopEnd
  emit SpcNotes, { events = [$C3] }
  emit SpcChannelVolume, { volume = $55 }
  emit SpcInstrument, { slot = $28 }
  emit SpcPan, { pan = $50 }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$51, $74, $56, $42, $56, $47, $24, $47, $29, $06, $29, $0B] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$9C] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0B] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$A1, $8D, $A1, $92, $6F, $92, $74, $51, $74, $56, $3C, $B4] }
  emit SpcNotes, { events = [$B4, $B4] }
  emit SpcJump, { target = (Song_FlightIntoTheUnknown_Phrase04 & $FFFF) }

Song_FlightIntoTheUnknown_Channel5:
  emit SpcNotes, { events = [$D1] }
  emit SpcPitchModulationOn
  emit SpcPan, { pan = $80 }
  emit SpcChannelVolume, { volume = $69 }
  emit SpcInstrument, { slot = $2A }
  emit SpcNotes, { events = [$C3] }

Song_FlightIntoTheUnknown_Phrase05:
  emit SpcPan, { pan = $80 }
  emit SpcChannelVolume, { volume = $69 }
  emit SpcInstrument, { slot = $2A }
  emit SpcLoopStart, { count = $01 }
  emit SpcPitchSlide, { parameters = [$60, $80] }
  emit SpcNotes, { events = [$C3, $C3, $C3, $C3, $C3] }
  emit SpcOctave, { octave = $06 }
  emit SpcNotes, { events = [$0A] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$AF] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0A, $46, $73, $64, $28] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$8F] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$46, $AD, $73, $46, $28] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$73] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0A] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$AF] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$28, $46, $73, $64, $28] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$73, $91] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$46, $AF] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0A] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$AF, $73, $28] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$AF] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0A] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$AF] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0A, $46, $73, $64, $28] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$8F] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$46, $AD, $73, $46, $28] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$73] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0A] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$AF] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$28, $46, $73, $64, $28] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$73, $91] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$46, $AF] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0A] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$AF, $73, $28] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$AF] }
  emit SpcPitchSlideOff
  emit SpcLoopEnd
  emit SpcLoopStart, { count = $01 }
  emit SpcChannelVolume, { volume = $4B }
  emit SpcInstrument, { slot = $29 }
  emit SpcPan, { pan = $C0 }
  emit SpcOctave, { octave = $06 }
  emit SpcNotes, { events = [$0A, $0A, $CD, $0A, $0A, $CD, $28, $CD, $05, $BE, $CA, $0A] }
  emit SpcNotes, { events = [$0A, $CD, $0A, $0A, $CD, $28, $CD, $46, $CD, $28, $0A, $CD] }
  emit SpcNotes, { events = [$0A, $28, $CD, $0A, $0A, $CD, $0A, $0A, $CD, $28, $CD, $05] }
  emit SpcNotes, { events = [$BE, $CA, $0A, $0A, $CD, $0A, $0A, $CD, $28, $CD, $46, $CD] }
  emit SpcNotes, { events = [$28, $0A, $CD, $0A] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$73, $CD, $91, $91, $CD, $91, $91, $CD, $AF, $CD, $8C, $BE] }
  emit SpcNotes, { events = [$CA, $91, $91, $CD, $91, $91, $CD, $AF, $CD] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0A, $CD] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$AF, $91, $CD, $91, $AF, $CD, $91, $91, $CD, $91, $91, $CD] }
  emit SpcNotes, { events = [$AF, $CD, $8C, $BE, $CA, $91, $91, $CD, $91, $91, $CD, $AF] }
  emit SpcNotes, { events = [$CD] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0A, $CD] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$AF, $91, $CD, $91, $AF, $CD] }
  emit SpcLoopEnd
  emit SpcNotes, { events = [$C3, $C3, $C3] }
  emit SpcChannelVolume, { volume = $69 }
  emit SpcInstrument, { slot = $2A }
  emit SpcPan, { pan = $80 }
  emit SpcNotes, { events = [$28, $46, $73, $91, $73, $91] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0A, $28, $0A] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$AF, $91, $73, $91, $46, $28] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$73] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$28, $46, $73, $91, $73, $91] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0A, $28, $0A] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$AF, $91, $73, $64, $46, $28, $64, $28, $46, $73, $91, $73] }
  emit SpcNotes, { events = [$91] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0A, $28, $0A] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$AF, $91, $73, $91, $46, $28] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$73] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$28, $46, $73, $91, $73, $91] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0A, $28, $0B] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$B0, $74, $92, $B0] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$29, $47, $65, $74, $92] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0B, $47] }
  emit SpcJump, { target = (Song_FlightIntoTheUnknown_Phrase05 & $FFFF) }

Song_FlightIntoTheUnknown_Channel6:
  emit SpcNotes, { events = [$D1] }
  emit SpcPitchModulationOn
  emit SpcPan, { pan = $A0 }
  emit SpcChannelVolume, { volume = $82 }
  emit SpcInstrument, { slot = $24 }
  emit SpcOctave, { octave = $05 }
  emit SpcNotes, { events = [$73, $91, $AF] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0A] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$91, $AF] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0A, $28] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$AF] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0A, $28, $46, $0A, $28, $46, $55] }

Song_FlightIntoTheUnknown_Phrase06:
  emit SpcPan, { pan = $A0 }
  emit SpcChannelVolume, { volume = $82 }
  emit SpcInstrument, { slot = $24 }
  emit SpcOctave, { octave = $06 }
  emit SpcNotes, { events = [$69, $BC, $73, $91, $0A] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$AF] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0A, $CD, $73, $91, $0A] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$AF] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0A, $CD, $73, $91] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0A] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$AF, $73, $28, $55, $46, $0A] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$91, $6B, $BC] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$73, $91, $0A] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$AF] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0A, $CD, $73, $91, $0A] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$AF] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0A, $CD, $73, $91] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0A] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$AF, $73, $28, $55, $46, $0A] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$73, $52, $CD] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0A] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$AF, $91, $AF] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$02, $BC, $26, $44, $71, $61, $28, $04, $26] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$AD, $71, $89, $BC, $AD] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$08, $44, $AC, $73, $22, $71, $28, $0A] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$AF, $CD] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$69, $BC, $73, $91, $0A] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$AF] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0A, $CD, $73, $91, $0A] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$AF] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0A, $CD, $73, $91] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0A] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$AF, $73, $28, $55, $46, $0A] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$91, $6B, $BC] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$73, $91, $0A] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$AF] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0A, $CD, $73, $91, $0A] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$AF] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0A, $CD, $73, $91] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0A] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$AF, $73, $28, $55, $46, $0A] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$73, $52, $CD] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0A] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$AF, $91, $AF] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$02, $BC, $26, $44, $71, $61, $28, $04, $26] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$AF, $91, $71, $89, $BC, $AD] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$08, $44, $70, $91, $A9, $73, $AF, $73, $64, $28, $CD] }
  emit SpcLoopStart, { count = $01 }
  emit SpcPan, { pan = $A0 }
  emit SpcNotes, { events = [$91, $91, $CD, $91, $91, $CD, $AF, $CD, $8C, $BE, $CA, $91] }
  emit SpcNotes, { events = [$91, $CD, $91, $91, $CD, $AF, $CD] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0A, $CD] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$AF, $91, $CD, $91, $AF, $CD, $91, $91, $CD, $91, $91, $CD] }
  emit SpcNotes, { events = [$AF, $CD, $8C, $BE, $CA, $91, $91, $CD, $91, $91, $CD, $AF] }
  emit SpcNotes, { events = [$CD] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0A, $CD] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$AF, $73, $CD, $73, $46, $CD, $73, $73, $CD, $73, $73, $CD] }
  emit SpcNotes, { events = [$91, $CD, $6E, $BE, $CA, $73, $73, $CD, $73, $73, $CD, $91] }
  emit SpcNotes, { events = [$CD, $AF, $CD, $91, $73, $CD, $73, $91, $CD, $73, $73, $CD] }
  emit SpcNotes, { events = [$73, $73, $CD, $91, $CD, $6E, $BE, $CA, $73, $73, $CD, $73] }
  emit SpcNotes, { events = [$73, $CD, $91, $CD, $AF, $CD, $91, $73, $CD, $73, $91, $46] }
  emit SpcLoopEnd
  emit SpcPan, { pan = $C0 }
  emit SpcNotes, { events = [$52, $43, $25, $43, $08] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$AD] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$07, $2B, $0D] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$B2] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$01, $B4] }
  emit SpcOctaveDecrement
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$87, $B4, $B4, $B6] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$91, $AF] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0A, $19, $28, $46, $55, $64] }
  emit SpcJump, { target = (Song_FlightIntoTheUnknown_Phrase06 & $FFFF) }

Song_FlightIntoTheUnknown_Channel7:
  emit SpcNotes, { events = [$D0] }
  emit SpcPitchModulationOn
  emit SpcPan, { pan = $60 }
  emit SpcChannelVolume, { volume = $55 }
  emit SpcInstrument, { slot = $26 }
  emit SpcOctave, { octave = $05 }
  emit SpcNotes, { events = [$73, $91, $AF] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0A] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$91, $AF] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0A, $28] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$AF] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0A, $28, $46, $0A, $28, $46, $55] }

Song_FlightIntoTheUnknown_Phrase07:
  emit SpcPan, { pan = $60 }
  emit SpcChannelVolume, { volume = $55 }
  emit SpcInstrument, { slot = $26 }
  emit SpcOctave, { octave = $06 }
  emit SpcNotes, { events = [$69, $BC, $73, $91, $0A, $CD, $0A, $CD, $73, $91, $0A, $CD] }
  emit SpcNotes, { events = [$0A, $CD, $73, $91] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0A] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$AF, $73, $28, $55, $46, $0A] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$91, $6B, $BC] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$73, $91, $0A, $CD, $0A, $CD, $73, $91, $0A, $CD, $0A, $CD] }
  emit SpcNotes, { events = [$73, $91] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0A] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$AF, $73, $28, $55, $46, $0A] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$73, $52, $CD] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0A] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$AF, $91, $AF] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$02, $BC, $26, $44, $71, $61, $28, $04, $26] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$AD, $71, $89, $BC, $AD] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$08, $44, $AC, $73, $22, $71, $28, $0A] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$AF, $CD] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$69, $BC, $73, $91, $0A, $CD, $0A, $CD, $73, $91, $0A, $CD] }
  emit SpcNotes, { events = [$0A, $CD, $73, $91] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0A] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$AF, $73, $28, $55, $46, $0A] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$91, $6B, $BC] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$73, $91, $0A, $CD, $0A, $CD, $73, $91, $0A, $CD, $0A, $CD] }
  emit SpcNotes, { events = [$73, $91] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0A] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$AF, $73, $28, $55, $46, $0A] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$73, $52, $CD] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0A] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$AF, $91, $AF] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$02, $BC, $26, $44, $71, $61, $28, $04, $26] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$AF, $91, $71, $89, $BC, $AD] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$08, $44, $70, $91, $A9, $73, $AF, $73, $64, $28, $CD] }
  emit SpcLoopStart, { count = $01 }
  emit SpcPan, { pan = $60 }
  emit SpcNotes, { events = [$91, $91, $CD, $91, $91, $CD, $AF, $CD, $8C, $BE, $CA, $91] }
  emit SpcNotes, { events = [$91, $CD, $91, $91, $CD, $AF, $CD] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0A, $CD] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$AF, $91, $CD, $91, $AF, $CD, $91, $91, $CD, $91, $91, $CD] }
  emit SpcNotes, { events = [$AF, $CD, $8C, $BE, $CA, $91, $91, $CD, $91, $91, $CD, $AF] }
  emit SpcNotes, { events = [$CD] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0A, $CD] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$AF, $73, $CD, $73, $64, $CD, $46, $46, $CD, $46, $46, $CD] }
  emit SpcNotes, { events = [$64, $CD, $41, $BE, $CA, $46, $46, $CD, $46, $46, $CD, $64] }
  emit SpcNotes, { events = [$CD, $73, $CD, $64, $46, $CD, $46, $64, $CD, $46, $46, $CD] }
  emit SpcNotes, { events = [$46, $46, $CD, $64, $CD, $41, $BE, $CA, $46, $46, $CD, $46] }
  emit SpcNotes, { events = [$46, $CD, $64, $CD, $73, $CD, $64, $46, $CD, $46, $64, $73] }
  emit SpcLoopEnd
  emit SpcPan, { pan = $A0 }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$52, $43, $25, $43, $08] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$71, $9D] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0D] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$A3, $94, $97, $B4, $C3, $C3, $C3, $C4, $CB, $CB] }
  emit SpcJump, { target = (Song_FlightIntoTheUnknown_Phrase07 & $FFFF) }

Song_FlightIntoTheUnknown_Channel8:
  emit SpcNotes, { events = [$D0] }
  emit SpcPitchModulationOn
  emit SpcPan, { pan = $50 }
  emit SpcInstrument, { slot = $29 }
  emit SpcNotes, { events = [$C5] }
  emit SpcOctave, { octave = $04 }
  emit SpcChannelVolume, { volume = $33 }
  emit SpcNotes, { events = [$73] }
  emit SpcChannelVolume, { volume = $36 }
  emit SpcNotes, { events = [$91] }
  emit SpcChannelVolume, { volume = $39 }
  emit SpcNotes, { events = [$AF] }
  emit SpcOctaveIncrement
  emit SpcChannelVolume, { volume = $3C }
  emit SpcNotes, { events = [$0A] }
  emit SpcOctaveDecrement
  emit SpcChannelVolume, { volume = $3F }
  emit SpcNotes, { events = [$AF] }
  emit SpcOctaveIncrement
  emit SpcChannelVolume, { volume = $42 }
  emit SpcNotes, { events = [$0A] }
  emit SpcChannelVolume, { volume = $45 }
  emit SpcNotes, { events = [$28] }
  emit SpcChannelVolume, { volume = $48 }
  emit SpcNotes, { events = [$46] }

Song_FlightIntoTheUnknown_Phrase08:
  emit SpcPan, { pan = $50 }
  emit SpcChannelVolume, { volume = $4B }
  emit SpcInstrument, { slot = $29 }
  emit SpcOctave, { octave = $04 }
  emit SpcNotes, { events = [$91] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0A, $46, $55] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$91] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0A, $46, $55] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$91] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0A, $46, $55] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$91] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0A, $46, $55] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$91] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0A, $46, $55] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$91] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0A, $46, $55] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$91] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0A, $46, $55, $CD, $0A, $46, $55] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$91] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0A, $46, $55] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$91] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0A, $46, $55] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$91] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0A, $46, $55] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$91] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0A, $46, $55] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$91] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0A, $46, $55] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$91] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0A, $46, $55] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$91] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0A, $46, $55, $CD, $0A, $46, $55] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$91] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0A, $46, $55] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$91] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0A, $46, $55] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$91] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0A, $46, $55] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$AF] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0A, $28, $64, $28, $46, $73, $91, $28, $46, $73, $91, $28] }
  emit SpcNotes, { events = [$46, $73, $91, $28, $46, $73, $91, $28, $46, $73, $91, $28] }
  emit SpcNotes, { events = [$46, $73, $91, $28, $46, $73, $91, $CD, $46, $73, $91, $28] }
  emit SpcNotes, { events = [$46, $73, $91, $28, $46, $73, $91, $28, $46, $73, $91, $28] }
  emit SpcNotes, { events = [$46, $73, $91, $28, $46, $73, $91, $28, $46, $73, $91, $28] }
  emit SpcNotes, { events = [$46, $73, $91, $73, $55, $46, $28] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$91] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0A, $46, $55] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$91] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0A, $46, $55] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$91] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0A, $46, $55] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$91] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0A, $46, $55] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$91] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0A, $46, $55] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$91] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0A, $46, $55] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$91] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0A, $46, $55, $CD, $0A, $46, $55] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$91] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0A, $46, $55] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$91] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0A, $46, $55] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$91] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0A, $46, $55] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$91] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0A, $46, $55] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$91] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0A, $46, $55] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$91] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0A, $46, $55] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$91] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0A, $46, $55, $CD, $0A, $46, $55] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$91] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0A, $46, $55] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$91] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0A, $46, $55] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$91] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0A, $46, $55] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$AF] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0A, $28, $64, $28, $46, $73, $91, $28, $46, $73, $91, $28] }
  emit SpcNotes, { events = [$46, $73, $91, $28, $46, $73, $91, $28, $46, $73, $91, $28] }
  emit SpcNotes, { events = [$46, $73, $91, $28, $46, $73, $91, $CD, $46, $73, $91, $28] }
  emit SpcNotes, { events = [$46, $73, $91, $28, $46, $73, $91, $28, $46, $73, $91, $28] }
  emit SpcNotes, { events = [$46, $73, $91, $28, $46, $73, $91, $28, $46, $73, $91, $28] }
  emit SpcNotes, { events = [$46, $55, $73, $91, $AF] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0A, $28] }
  emit SpcLoopStart, { count = $01 }
  emit SpcPan, { pan = $40 }
  emit SpcOctave, { octave = $05 }
  emit SpcNotes, { events = [$55, $55, $CD, $55, $55, $CD, $73, $CD, $50, $BE, $CA, $55] }
  emit SpcNotes, { events = [$55, $CD, $55, $55, $CD, $73, $CD, $91, $CD, $73, $55, $CD] }
  emit SpcNotes, { events = [$55, $73, $CD, $55, $55, $CD, $55, $55, $CD, $73, $CD, $50] }
  emit SpcNotes, { events = [$BE, $CA, $55, $55, $CD, $55, $55, $CD, $73, $CD, $91, $CD] }
  emit SpcNotes, { events = [$73, $55, $CD, $55, $28, $CD, $46, $46, $CD, $46, $46, $CD] }
  emit SpcNotes, { events = [$64, $CD, $41, $BE, $CA, $46, $46, $CD, $46, $46, $CD, $64] }
  emit SpcNotes, { events = [$CD, $73, $CD, $64, $46, $CD, $46, $64, $CD, $46, $46, $CD] }
  emit SpcNotes, { events = [$46, $46, $CD, $64, $CD, $41, $BE, $CA, $46, $46, $CD, $46] }
  emit SpcNotes, { events = [$46, $CD, $64, $CD, $73, $CD, $64, $46, $CD, $46, $64, $CD] }
  emit SpcLoopEnd
  emit SpcPan, { pan = $40 }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$8E, $70, $52, $70, $53, $44, $52, $76, $58, $49, $4C, $B4] }
  emit SpcOctaveDecrement
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$A5] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$00, $1E, $6A, $73, $91] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0A, $28] }
  emit SpcJump, { target = (Song_FlightIntoTheUnknown_Phrase08 & $FFFF) }

Song_FlightIntoTheUnknown_End:
