; SONG-0D - Tell a Strange Tale / A Curious Tale.
  emit SpcSongHeader, {
    payload_bytes = Song_TellAStrangeTale_End - Song_TellAStrangeTale - 2,
    pointer_origin = (Song_TellAStrangeTale_Channel1 & $FFFF),
    channel_starts = [
      (Song_TellAStrangeTale_Channel1 & $FFFF), (Song_TellAStrangeTale_Channel2 & $FFFF),
      (Song_TellAStrangeTale_Channel3 & $FFFF), (Song_TellAStrangeTale_Channel4 & $FFFF),
      (Song_TellAStrangeTale_Channel5 & $FFFF), (Song_TellAStrangeTale_Channel6 & $FFFF),
      (Song_TellAStrangeTale_Channel7 & $FFFF), (Song_TellAStrangeTale_Channel8 & $FFFF)
    ],
    channel_end = (Song_TellAStrangeTale_End & $FFFF)
  }

Song_TellAStrangeTale_Channel1:
  emit SpcTempo, { tempo = $7E }
  emit SpcNotes, { events = [$D1] }
  emit SpcGlobalVolume, { volume = $82 }
  emit SpcPan, { pan = $80 }
  emit SpcNotes, { events = [$C3, $C3, $C3, $C3, $C3, $C3, $C3, $C5, $CB] }
  emit SpcOctave, { octave = $05 }
  emit SpcChannelVolume, { volume = $78 }
  emit SpcOctaveIncrement
  emit SpcInstrument, { slot = $21 }
  emit SpcNotes, { events = [$71, $71, $CB] }

Song_TellAStrangeTale_Phrase01:
  emit SpcChannelVolume, { volume = $A0 }
  emit SpcOctave, { octave = $05 }
  emit SpcInstrument, { slot = $20 }
  emit SpcNotes, { events = [$71] }
  emit SpcChannelVolume, { volume = $78 }
  emit SpcOctaveIncrement
  emit SpcInstrument, { slot = $21 }
  emit SpcNotes, { events = [$71, $71] }
  emit SpcChannelVolume, { volume = $A0 }
  emit SpcOctaveDecrement
  emit SpcInstrument, { slot = $20 }
  emit SpcNotes, { events = [$71] }
  emit SpcChannelVolume, { volume = $78 }
  emit SpcOctaveIncrement
  emit SpcInstrument, { slot = $21 }
  emit SpcNotes, { events = [$71, $71, $71, $71] }
  emit SpcChannelVolume, { volume = $A0 }
  emit SpcOctaveDecrement
  emit SpcInstrument, { slot = $20 }
  emit SpcNotes, { events = [$71] }
  emit SpcChannelVolume, { volume = $78 }
  emit SpcOctaveIncrement
  emit SpcInstrument, { slot = $21 }
  emit SpcNotes, { events = [$71, $71] }
  emit SpcChannelVolume, { volume = $A0 }
  emit SpcOctaveDecrement
  emit SpcInstrument, { slot = $20 }
  emit SpcNotes, { events = [$71] }
  emit SpcChannelVolume, { volume = $78 }
  emit SpcOctaveIncrement
  emit SpcInstrument, { slot = $21 }
  emit SpcNotes, { events = [$71, $71, $71, $71] }
  emit SpcChannelVolume, { volume = $A0 }
  emit SpcOctaveDecrement
  emit SpcInstrument, { slot = $20 }
  emit SpcNotes, { events = [$71] }
  emit SpcChannelVolume, { volume = $78 }
  emit SpcOctaveIncrement
  emit SpcInstrument, { slot = $21 }
  emit SpcNotes, { events = [$71, $71] }
  emit SpcChannelVolume, { volume = $A0 }
  emit SpcOctaveDecrement
  emit SpcInstrument, { slot = $20 }
  emit SpcNotes, { events = [$71] }
  emit SpcChannelVolume, { volume = $78 }
  emit SpcOctaveIncrement
  emit SpcInstrument, { slot = $21 }
  emit SpcNotes, { events = [$71, $71] }
  emit SpcChannelVolume, { volume = $A0 }
  emit SpcOctaveDecrement
  emit SpcInstrument, { slot = $20 }
  emit SpcNotes, { events = [$71] }
  emit SpcChannelVolume, { volume = $78 }
  emit SpcOctaveIncrement
  emit SpcInstrument, { slot = $21 }
  emit SpcNotes, { events = [$71] }
  emit SpcChannelVolume, { volume = $A0 }
  emit SpcOctaveDecrement
  emit SpcInstrument, { slot = $20 }
  emit SpcNotes, { events = [$71] }
  emit SpcChannelVolume, { volume = $78 }
  emit SpcOctaveIncrement
  emit SpcInstrument, { slot = $21 }
  emit SpcNotes, { events = [$71, $71] }
  emit SpcChannelVolume, { volume = $A0 }
  emit SpcOctaveDecrement
  emit SpcInstrument, { slot = $20 }
  emit SpcNotes, { events = [$71] }
  emit SpcChannelVolume, { volume = $78 }
  emit SpcOctaveIncrement
  emit SpcInstrument, { slot = $21 }
  emit SpcNotes, { events = [$71, $71, $71] }
  emit SpcChannelVolume, { volume = $A0 }
  emit SpcOctaveDecrement
  emit SpcInstrument, { slot = $20 }
  emit SpcNotes, { events = [$71, $71] }
  emit SpcChannelVolume, { volume = $78 }
  emit SpcOctaveIncrement
  emit SpcInstrument, { slot = $21 }
  emit SpcNotes, { events = [$71, $71] }
  emit SpcChannelVolume, { volume = $A0 }
  emit SpcOctaveDecrement
  emit SpcInstrument, { slot = $20 }
  emit SpcNotes, { events = [$71] }
  emit SpcChannelVolume, { volume = $78 }
  emit SpcOctaveIncrement
  emit SpcInstrument, { slot = $21 }
  emit SpcNotes, { events = [$71, $71, $71, $71] }
  emit SpcChannelVolume, { volume = $A0 }
  emit SpcOctaveDecrement
  emit SpcInstrument, { slot = $20 }
  emit SpcNotes, { events = [$71] }
  emit SpcChannelVolume, { volume = $78 }
  emit SpcOctaveIncrement
  emit SpcInstrument, { slot = $21 }
  emit SpcNotes, { events = [$71, $71] }
  emit SpcChannelVolume, { volume = $A0 }
  emit SpcOctaveDecrement
  emit SpcInstrument, { slot = $20 }
  emit SpcNotes, { events = [$71] }
  emit SpcChannelVolume, { volume = $78 }
  emit SpcOctaveIncrement
  emit SpcInstrument, { slot = $21 }
  emit SpcNotes, { events = [$71, $71, $71, $71] }
  emit SpcChannelVolume, { volume = $A0 }
  emit SpcOctaveDecrement
  emit SpcInstrument, { slot = $20 }
  emit SpcNotes, { events = [$71] }
  emit SpcChannelVolume, { volume = $78 }
  emit SpcOctaveIncrement
  emit SpcInstrument, { slot = $21 }
  emit SpcNotes, { events = [$71, $71] }
  emit SpcChannelVolume, { volume = $A0 }
  emit SpcOctaveDecrement
  emit SpcInstrument, { slot = $20 }
  emit SpcNotes, { events = [$71] }
  emit SpcChannelVolume, { volume = $78 }
  emit SpcOctaveIncrement
  emit SpcInstrument, { slot = $21 }
  emit SpcNotes, { events = [$71, $71] }
  emit SpcChannelVolume, { volume = $A0 }
  emit SpcOctaveDecrement
  emit SpcInstrument, { slot = $20 }
  emit SpcNotes, { events = [$71] }
  emit SpcChannelVolume, { volume = $78 }
  emit SpcOctaveIncrement
  emit SpcInstrument, { slot = $21 }
  emit SpcNotes, { events = [$71] }
  emit SpcChannelVolume, { volume = $A0 }
  emit SpcOctaveDecrement
  emit SpcInstrument, { slot = $20 }
  emit SpcNotes, { events = [$71] }
  emit SpcChannelVolume, { volume = $78 }
  emit SpcOctaveIncrement
  emit SpcInstrument, { slot = $21 }
  emit SpcNotes, { events = [$71, $71] }
  emit SpcChannelVolume, { volume = $A0 }
  emit SpcOctaveDecrement
  emit SpcInstrument, { slot = $20 }
  emit SpcNotes, { events = [$71] }
  emit SpcChannelVolume, { volume = $78 }
  emit SpcOctaveIncrement
  emit SpcInstrument, { slot = $21 }
  emit SpcNotes, { events = [$71, $71, $71] }
  emit SpcChannelVolume, { volume = $A0 }
  emit SpcOctaveDecrement
  emit SpcInstrument, { slot = $20 }
  emit SpcNotes, { events = [$71, $71] }
  emit SpcChannelVolume, { volume = $78 }
  emit SpcOctaveIncrement
  emit SpcInstrument, { slot = $21 }
  emit SpcNotes, { events = [$71, $71] }
  emit SpcChannelVolume, { volume = $A0 }
  emit SpcOctaveDecrement
  emit SpcInstrument, { slot = $20 }
  emit SpcNotes, { events = [$71] }
  emit SpcChannelVolume, { volume = $78 }
  emit SpcOctaveIncrement
  emit SpcInstrument, { slot = $21 }
  emit SpcNotes, { events = [$71, $71, $71, $71] }
  emit SpcChannelVolume, { volume = $A0 }
  emit SpcOctaveDecrement
  emit SpcInstrument, { slot = $20 }
  emit SpcNotes, { events = [$71] }
  emit SpcChannelVolume, { volume = $78 }
  emit SpcOctaveIncrement
  emit SpcInstrument, { slot = $21 }
  emit SpcNotes, { events = [$71, $71] }
  emit SpcChannelVolume, { volume = $A0 }
  emit SpcOctaveDecrement
  emit SpcInstrument, { slot = $20 }
  emit SpcNotes, { events = [$71] }
  emit SpcChannelVolume, { volume = $78 }
  emit SpcOctaveIncrement
  emit SpcInstrument, { slot = $21 }
  emit SpcNotes, { events = [$71, $71, $71, $71] }
  emit SpcChannelVolume, { volume = $A0 }
  emit SpcOctaveDecrement
  emit SpcInstrument, { slot = $20 }
  emit SpcNotes, { events = [$71] }
  emit SpcChannelVolume, { volume = $78 }
  emit SpcOctaveIncrement
  emit SpcInstrument, { slot = $21 }
  emit SpcNotes, { events = [$71, $71] }
  emit SpcChannelVolume, { volume = $A0 }
  emit SpcOctaveDecrement
  emit SpcInstrument, { slot = $20 }
  emit SpcNotes, { events = [$71] }
  emit SpcChannelVolume, { volume = $78 }
  emit SpcOctaveIncrement
  emit SpcInstrument, { slot = $21 }
  emit SpcNotes, { events = [$71, $71] }
  emit SpcChannelVolume, { volume = $A0 }
  emit SpcOctaveDecrement
  emit SpcInstrument, { slot = $20 }
  emit SpcNotes, { events = [$71] }
  emit SpcChannelVolume, { volume = $78 }
  emit SpcOctaveIncrement
  emit SpcInstrument, { slot = $21 }
  emit SpcNotes, { events = [$71] }
  emit SpcChannelVolume, { volume = $A0 }
  emit SpcOctaveDecrement
  emit SpcInstrument, { slot = $20 }
  emit SpcNotes, { events = [$71] }
  emit SpcChannelVolume, { volume = $78 }
  emit SpcOctaveIncrement
  emit SpcInstrument, { slot = $21 }
  emit SpcNotes, { events = [$71, $71] }
  emit SpcChannelVolume, { volume = $A0 }
  emit SpcOctaveDecrement
  emit SpcInstrument, { slot = $20 }
  emit SpcNotes, { events = [$71] }
  emit SpcChannelVolume, { volume = $78 }
  emit SpcOctaveIncrement
  emit SpcInstrument, { slot = $21 }
  emit SpcNotes, { events = [$71, $71, $71] }
  emit SpcChannelVolume, { volume = $A0 }
  emit SpcOctaveDecrement
  emit SpcInstrument, { slot = $20 }
  emit SpcNotes, { events = [$71, $71] }
  emit SpcChannelVolume, { volume = $78 }
  emit SpcOctaveIncrement
  emit SpcInstrument, { slot = $21 }
  emit SpcNotes, { events = [$71, $71] }
  emit SpcChannelVolume, { volume = $A0 }
  emit SpcOctaveDecrement
  emit SpcInstrument, { slot = $20 }
  emit SpcNotes, { events = [$71] }
  emit SpcChannelVolume, { volume = $78 }
  emit SpcOctaveIncrement
  emit SpcInstrument, { slot = $21 }
  emit SpcNotes, { events = [$71, $71, $71, $71] }
  emit SpcChannelVolume, { volume = $A0 }
  emit SpcOctaveDecrement
  emit SpcInstrument, { slot = $20 }
  emit SpcNotes, { events = [$71] }
  emit SpcChannelVolume, { volume = $78 }
  emit SpcOctaveIncrement
  emit SpcInstrument, { slot = $21 }
  emit SpcNotes, { events = [$71, $71] }
  emit SpcChannelVolume, { volume = $A0 }
  emit SpcOctaveDecrement
  emit SpcInstrument, { slot = $20 }
  emit SpcNotes, { events = [$71] }
  emit SpcChannelVolume, { volume = $78 }
  emit SpcOctaveIncrement
  emit SpcInstrument, { slot = $21 }
  emit SpcNotes, { events = [$71, $71, $71, $71] }
  emit SpcChannelVolume, { volume = $A0 }
  emit SpcOctaveDecrement
  emit SpcInstrument, { slot = $20 }
  emit SpcNotes, { events = [$71] }
  emit SpcChannelVolume, { volume = $78 }
  emit SpcOctaveIncrement
  emit SpcInstrument, { slot = $21 }
  emit SpcNotes, { events = [$71, $71] }
  emit SpcChannelVolume, { volume = $A0 }
  emit SpcOctaveDecrement
  emit SpcInstrument, { slot = $20 }
  emit SpcNotes, { events = [$71] }
  emit SpcChannelVolume, { volume = $78 }
  emit SpcOctaveIncrement
  emit SpcInstrument, { slot = $21 }
  emit SpcNotes, { events = [$71, $71] }
  emit SpcChannelVolume, { volume = $A0 }
  emit SpcOctaveDecrement
  emit SpcInstrument, { slot = $20 }
  emit SpcNotes, { events = [$71] }
  emit SpcChannelVolume, { volume = $78 }
  emit SpcOctaveIncrement
  emit SpcInstrument, { slot = $21 }
  emit SpcNotes, { events = [$71] }
  emit SpcChannelVolume, { volume = $A0 }
  emit SpcOctaveDecrement
  emit SpcInstrument, { slot = $20 }
  emit SpcNotes, { events = [$71] }
  emit SpcChannelVolume, { volume = $78 }
  emit SpcOctaveIncrement
  emit SpcInstrument, { slot = $21 }
  emit SpcNotes, { events = [$71, $71] }
  emit SpcChannelVolume, { volume = $A0 }
  emit SpcOctaveDecrement
  emit SpcInstrument, { slot = $20 }
  emit SpcNotes, { events = [$71] }
  emit SpcChannelVolume, { volume = $78 }
  emit SpcOctaveIncrement
  emit SpcInstrument, { slot = $21 }
  emit SpcNotes, { events = [$71] }
  emit SpcChannelVolume, { volume = $A0 }
  emit SpcOctaveDecrement
  emit SpcInstrument, { slot = $20 }
  emit SpcNotes, { events = [$71, $71] }
  emit SpcChannelVolume, { volume = $78 }
  emit SpcOctaveIncrement
  emit SpcInstrument, { slot = $21 }
  emit SpcNotes, { events = [$71] }
  emit SpcChannelVolume, { volume = $A0 }
  emit SpcOctaveDecrement
  emit SpcInstrument, { slot = $20 }
  emit SpcNotes, { events = [$71] }
  emit SpcChannelVolume, { volume = $78 }
  emit SpcOctaveIncrement
  emit SpcInstrument, { slot = $21 }
  emit SpcNotes, { events = [$71, $71] }
  emit SpcChannelVolume, { volume = $A0 }
  emit SpcOctaveDecrement
  emit SpcInstrument, { slot = $20 }
  emit SpcNotes, { events = [$71] }
  emit SpcChannelVolume, { volume = $78 }
  emit SpcOctaveIncrement
  emit SpcInstrument, { slot = $21 }
  emit SpcNotes, { events = [$71, $71, $71, $71] }
  emit SpcChannelVolume, { volume = $A0 }
  emit SpcOctaveDecrement
  emit SpcInstrument, { slot = $20 }
  emit SpcNotes, { events = [$71, $71] }
  emit SpcChannelVolume, { volume = $78 }
  emit SpcOctaveIncrement
  emit SpcInstrument, { slot = $21 }
  emit SpcNotes, { events = [$71] }
  emit SpcChannelVolume, { volume = $A0 }
  emit SpcOctaveDecrement
  emit SpcInstrument, { slot = $20 }
  emit SpcNotes, { events = [$71] }
  emit SpcChannelVolume, { volume = $78 }
  emit SpcOctaveIncrement
  emit SpcInstrument, { slot = $21 }
  emit SpcNotes, { events = [$71, $71, $71, $71] }
  emit SpcChannelVolume, { volume = $A0 }
  emit SpcOctaveDecrement
  emit SpcInstrument, { slot = $20 }
  emit SpcNotes, { events = [$71] }
  emit SpcChannelVolume, { volume = $78 }
  emit SpcOctaveIncrement
  emit SpcInstrument, { slot = $21 }
  emit SpcNotes, { events = [$71, $71] }
  emit SpcChannelVolume, { volume = $A0 }
  emit SpcOctaveDecrement
  emit SpcInstrument, { slot = $20 }
  emit SpcNotes, { events = [$71] }
  emit SpcChannelVolume, { volume = $78 }
  emit SpcOctaveIncrement
  emit SpcInstrument, { slot = $21 }
  emit SpcNotes, { events = [$71, $71, $71, $71] }
  emit SpcChannelVolume, { volume = $A0 }
  emit SpcOctaveDecrement
  emit SpcInstrument, { slot = $20 }
  emit SpcNotes, { events = [$71, $71] }
  emit SpcChannelVolume, { volume = $78 }
  emit SpcOctaveIncrement
  emit SpcInstrument, { slot = $21 }
  emit SpcNotes, { events = [$71] }
  emit SpcChannelVolume, { volume = $A0 }
  emit SpcOctaveDecrement
  emit SpcInstrument, { slot = $20 }
  emit SpcNotes, { events = [$71] }
  emit SpcChannelVolume, { volume = $78 }
  emit SpcOctaveIncrement
  emit SpcInstrument, { slot = $21 }
  emit SpcNotes, { events = [$71] }
  emit SpcChannelVolume, { volume = $A0 }
  emit SpcOctaveDecrement
  emit SpcInstrument, { slot = $20 }
  emit SpcNotes, { events = [$71] }
  emit SpcChannelVolume, { volume = $78 }
  emit SpcOctaveIncrement
  emit SpcInstrument, { slot = $21 }
  emit SpcNotes, { events = [$71, $71] }
  emit SpcChannelVolume, { volume = $A0 }
  emit SpcOctaveDecrement
  emit SpcInstrument, { slot = $20 }
  emit SpcNotes, { events = [$71] }
  emit SpcChannelVolume, { volume = $78 }
  emit SpcOctaveIncrement
  emit SpcInstrument, { slot = $21 }
  emit SpcNotes, { events = [$71, $71] }
  emit SpcChannelVolume, { volume = $A0 }
  emit SpcOctaveDecrement
  emit SpcInstrument, { slot = $20 }
  emit SpcNotes, { events = [$71] }
  emit SpcChannelVolume, { volume = $78 }
  emit SpcOctaveIncrement
  emit SpcInstrument, { slot = $21 }
  emit SpcNotes, { events = [$71, $71, $71, $71] }
  emit SpcChannelVolume, { volume = $A0 }
  emit SpcOctaveDecrement
  emit SpcInstrument, { slot = $20 }
  emit SpcNotes, { events = [$71, $71] }
  emit SpcChannelVolume, { volume = $78 }
  emit SpcOctaveIncrement
  emit SpcInstrument, { slot = $21 }
  emit SpcNotes, { events = [$71] }
  emit SpcChannelVolume, { volume = $A0 }
  emit SpcOctaveDecrement
  emit SpcInstrument, { slot = $20 }
  emit SpcNotes, { events = [$71] }
  emit SpcChannelVolume, { volume = $78 }
  emit SpcOctaveIncrement
  emit SpcInstrument, { slot = $21 }
  emit SpcNotes, { events = [$71, $71, $71, $71] }
  emit SpcChannelVolume, { volume = $A0 }
  emit SpcOctaveDecrement
  emit SpcInstrument, { slot = $20 }
  emit SpcNotes, { events = [$71] }
  emit SpcChannelVolume, { volume = $78 }
  emit SpcOctaveIncrement
  emit SpcInstrument, { slot = $21 }
  emit SpcNotes, { events = [$71, $71] }
  emit SpcChannelVolume, { volume = $A0 }
  emit SpcOctaveDecrement
  emit SpcInstrument, { slot = $20 }
  emit SpcNotes, { events = [$71] }
  emit SpcChannelVolume, { volume = $78 }
  emit SpcOctaveIncrement
  emit SpcInstrument, { slot = $21 }
  emit SpcNotes, { events = [$71, $71, $71, $71] }
  emit SpcChannelVolume, { volume = $A0 }
  emit SpcOctaveDecrement
  emit SpcInstrument, { slot = $20 }
  emit SpcNotes, { events = [$71, $71] }
  emit SpcChannelVolume, { volume = $78 }
  emit SpcOctaveIncrement
  emit SpcInstrument, { slot = $21 }
  emit SpcNotes, { events = [$71] }
  emit SpcChannelVolume, { volume = $A0 }
  emit SpcOctaveDecrement
  emit SpcInstrument, { slot = $20 }
  emit SpcNotes, { events = [$71] }
  emit SpcChannelVolume, { volume = $78 }
  emit SpcOctaveIncrement
  emit SpcInstrument, { slot = $21 }
  emit SpcNotes, { events = [$71] }
  emit SpcChannelVolume, { volume = $A0 }
  emit SpcOctaveDecrement
  emit SpcInstrument, { slot = $20 }
  emit SpcNotes, { events = [$71, $71] }
  emit SpcChannelVolume, { volume = $78 }
  emit SpcOctaveIncrement
  emit SpcInstrument, { slot = $21 }
  emit SpcNotes, { events = [$71] }
  emit SpcChannelVolume, { volume = $A0 }
  emit SpcOctaveDecrement
  emit SpcInstrument, { slot = $20 }
  emit SpcNotes, { events = [$71, $C8, $71, $C5, $71, $71, $CB, $71, $C5, $71, $C8, $71] }
  emit SpcNotes, { events = [$C5, $71, $71, $CB, $71, $CB, $71, $C8, $71] }
  emit SpcChannelVolume, { volume = $78 }
  emit SpcOctaveIncrement
  emit SpcInstrument, { slot = $21 }
  emit SpcNotes, { events = [$71, $71] }
  emit SpcChannelVolume, { volume = $A0 }
  emit SpcOctaveDecrement
  emit SpcInstrument, { slot = $20 }
  emit SpcNotes, { events = [$71] }
  emit SpcChannelVolume, { volume = $78 }
  emit SpcOctaveIncrement
  emit SpcInstrument, { slot = $21 }
  emit SpcNotes, { events = [$71, $71, $71, $71] }
  emit SpcChannelVolume, { volume = $A0 }
  emit SpcOctaveDecrement
  emit SpcInstrument, { slot = $20 }
  emit SpcNotes, { events = [$71, $71] }
  emit SpcChannelVolume, { volume = $78 }
  emit SpcOctaveIncrement
  emit SpcInstrument, { slot = $21 }
  emit SpcNotes, { events = [$71] }
  emit SpcChannelVolume, { volume = $A0 }
  emit SpcOctaveDecrement
  emit SpcInstrument, { slot = $20 }
  emit SpcNotes, { events = [$71] }
  emit SpcChannelVolume, { volume = $78 }
  emit SpcOctaveIncrement
  emit SpcInstrument, { slot = $21 }
  emit SpcNotes, { events = [$71, $71, $71, $71] }
  emit SpcChannelVolume, { volume = $A0 }
  emit SpcOctaveDecrement
  emit SpcInstrument, { slot = $20 }
  emit SpcNotes, { events = [$71] }
  emit SpcChannelVolume, { volume = $78 }
  emit SpcOctaveIncrement
  emit SpcInstrument, { slot = $21 }
  emit SpcNotes, { events = [$71, $71] }
  emit SpcChannelVolume, { volume = $A0 }
  emit SpcOctaveDecrement
  emit SpcInstrument, { slot = $20 }
  emit SpcNotes, { events = [$71] }
  emit SpcChannelVolume, { volume = $78 }
  emit SpcOctaveIncrement
  emit SpcInstrument, { slot = $21 }
  emit SpcNotes, { events = [$71, $71, $71, $71] }
  emit SpcChannelVolume, { volume = $A0 }
  emit SpcOctaveDecrement
  emit SpcInstrument, { slot = $20 }
  emit SpcNotes, { events = [$71, $71] }
  emit SpcChannelVolume, { volume = $78 }
  emit SpcOctaveIncrement
  emit SpcInstrument, { slot = $21 }
  emit SpcNotes, { events = [$71] }
  emit SpcChannelVolume, { volume = $A0 }
  emit SpcOctaveDecrement
  emit SpcInstrument, { slot = $20 }
  emit SpcNotes, { events = [$71] }
  emit SpcChannelVolume, { volume = $78 }
  emit SpcOctaveIncrement
  emit SpcInstrument, { slot = $21 }
  emit SpcNotes, { events = [$71] }
  emit SpcChannelVolume, { volume = $A0 }
  emit SpcOctaveDecrement
  emit SpcInstrument, { slot = $20 }
  emit SpcNotes, { events = [$71, $71] }
  emit SpcChannelVolume, { volume = $78 }
  emit SpcOctaveIncrement
  emit SpcInstrument, { slot = $21 }
  emit SpcNotes, { events = [$71] }
  emit SpcChannelVolume, { volume = $A0 }
  emit SpcOctaveDecrement
  emit SpcInstrument, { slot = $20 }
  emit SpcNotes, { events = [$71] }
  emit SpcChannelVolume, { volume = $78 }
  emit SpcOctaveIncrement
  emit SpcInstrument, { slot = $21 }
  emit SpcNotes, { events = [$71, $71] }
  emit SpcChannelVolume, { volume = $A0 }
  emit SpcOctaveDecrement
  emit SpcInstrument, { slot = $20 }
  emit SpcNotes, { events = [$71] }
  emit SpcChannelVolume, { volume = $78 }
  emit SpcOctaveIncrement
  emit SpcInstrument, { slot = $21 }
  emit SpcNotes, { events = [$71, $71, $71, $71] }
  emit SpcChannelVolume, { volume = $A0 }
  emit SpcOctaveDecrement
  emit SpcInstrument, { slot = $20 }
  emit SpcNotes, { events = [$71, $71] }
  emit SpcChannelVolume, { volume = $78 }
  emit SpcOctaveIncrement
  emit SpcInstrument, { slot = $21 }
  emit SpcNotes, { events = [$71] }
  emit SpcChannelVolume, { volume = $A0 }
  emit SpcOctaveDecrement
  emit SpcInstrument, { slot = $20 }
  emit SpcNotes, { events = [$71] }
  emit SpcChannelVolume, { volume = $78 }
  emit SpcOctaveIncrement
  emit SpcInstrument, { slot = $21 }
  emit SpcNotes, { events = [$71, $71, $71, $71] }
  emit SpcChannelVolume, { volume = $A0 }
  emit SpcOctaveDecrement
  emit SpcInstrument, { slot = $20 }
  emit SpcNotes, { events = [$71] }
  emit SpcChannelVolume, { volume = $78 }
  emit SpcOctaveIncrement
  emit SpcInstrument, { slot = $21 }
  emit SpcNotes, { events = [$71, $71] }
  emit SpcChannelVolume, { volume = $A0 }
  emit SpcOctaveDecrement
  emit SpcInstrument, { slot = $20 }
  emit SpcNotes, { events = [$71] }
  emit SpcChannelVolume, { volume = $78 }
  emit SpcOctaveIncrement
  emit SpcInstrument, { slot = $21 }
  emit SpcNotes, { events = [$71, $71, $71, $71] }
  emit SpcChannelVolume, { volume = $A0 }
  emit SpcOctaveDecrement
  emit SpcInstrument, { slot = $20 }
  emit SpcNotes, { events = [$71, $71] }
  emit SpcChannelVolume, { volume = $78 }
  emit SpcOctaveIncrement
  emit SpcInstrument, { slot = $21 }
  emit SpcNotes, { events = [$71] }
  emit SpcChannelVolume, { volume = $A0 }
  emit SpcOctaveDecrement
  emit SpcInstrument, { slot = $20 }
  emit SpcNotes, { events = [$71] }
  emit SpcChannelVolume, { volume = $78 }
  emit SpcOctaveIncrement
  emit SpcInstrument, { slot = $21 }
  emit SpcNotes, { events = [$71] }
  emit SpcChannelVolume, { volume = $A0 }
  emit SpcOctaveDecrement
  emit SpcInstrument, { slot = $20 }
  emit SpcNotes, { events = [$71, $71, $71] }
  emit SpcJump, { target = (Song_TellAStrangeTale_Phrase01 & $FFFF) }

Song_TellAStrangeTale_Channel2:
  emit SpcNotes, { events = [$D1] }
  emit SpcPan, { pan = $80 }
  emit SpcChannelVolume, { volume = $8C }
  emit SpcInstrument, { slot = $26 }
  emit SpcPitchModulationOn
  emit SpcNotes, { events = [$C3, $C3, $C3, $C3, $C3, $C3, $C3, $C5, $CB] }
  emit SpcOctave, { octave = $06 }
  emit SpcNotes, { events = [$26] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$8F, $71] }

Song_TellAStrangeTale_Phrase02:
  emit SpcPan, { pan = $80 }
  emit SpcChannelVolume, { volume = $96 }
  emit SpcInstrument, { slot = $26 }
  emit SpcOctave, { octave = $05 }
  emit SpcNotes, { events = [$26, $26, $CB, $26, $CB, $8F] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$23] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$08, $08, $CB, $08, $CB, $71] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$05] }
  emit SpcOctaveDecrement
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$9E, $9E, $CB, $8F, $CB] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$71, $08, $17, $26, $26, $CB, $26, $CB, $8F] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$23] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$26, $26, $CB, $26, $CB, $8F] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$23] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$08, $08, $CB, $08, $CB, $71] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$05] }
  emit SpcOctaveDecrement
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$9E, $9E, $CB, $8F, $CB] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$71, $08, $17, $26, $26, $CB, $26, $CB, $8F] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$23] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$26, $26, $CB, $26, $CB, $8F] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$23] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$08, $08, $CB, $08, $CB, $71] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$05] }
  emit SpcOctaveDecrement
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$9E, $9E, $CB, $8F, $CB] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$71, $08, $17, $26, $26, $CB, $26, $CB, $8F] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$23] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$26, $26, $CB, $26, $CB, $8F] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$23] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$08, $08, $CB, $08, $CB, $71] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$05] }
  emit SpcOctaveDecrement
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$9E, $9E, $CB] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$08, $CB, $71, $08, $17, $26, $26, $CB] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$26, $CB] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$8F, $05] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$05, $CB, $05] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$71, $05] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$08, $08, $CB, $05] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$71, $05, $9B, $CB, $9B, $53] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$9B] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$9E, $9E, $CB, $9B, $53] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$9E] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$9E] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$05, $CB, $05] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$71, $05] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$08, $08, $CB, $05] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$71, $05, $9B, $CB, $9B, $53] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$9B] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$9E, $9E, $CB, $9B, $53] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$9E] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$9E, $8C, $CB, $8B] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$8C] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$8F, $8F, $CB, $8B] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$8C] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$6E, $CB, $6D] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$6E] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$71, $71, $CB, $71, $6E, $8C, $9B, $CB, $9B, $53] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$9B] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$9E, $9E, $CB, $9B] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$08, $26, $35, $50, $CB, $50, $08] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$53, $CB] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$35, $35, $CB, $32] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$9E, $53, $35, $41, $CB, $41, $AD, $41, $44, $44, $CB, $41] }
  emit SpcNotes, { events = [$AD] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$26, $44, $41, $CB, $41, $8F, $41, $26, $26, $CB, $17, $CB] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$8F, $44, $17] }
  emit SpcJump, { target = (Song_TellAStrangeTale_Phrase02 & $FFFF) }

Song_TellAStrangeTale_Channel3:
  emit SpcNotes, { events = [$D0] }
  emit SpcPan, { pan = $B0 }
  emit SpcChannelVolume, { volume = $6E }
  emit SpcInstrument, { slot = $24 }
  emit SpcPitchModulationOn
  emit SpcOctave, { octave = $05 }
  emit SpcNotes, { events = [$26, $CB, $44, $5C, $BC, $44, $62, $71, $6E, $62, $41, $26] }
  emit SpcNotes, { events = [$44, $26, $05] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$71, $8C, $8B] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$20, $BC, $26, $CB, $44, $5C, $BC, $44, $62, $71, $6E, $62] }
  emit SpcNotes, { events = [$41, $26, $44, $26, $8C, $08, $23, $22, $20, $BC] }

Song_TellAStrangeTale_Phrase03:
  emit SpcPan, { pan = $80 }
  emit SpcChannelVolume, { volume = $64 }
  emit SpcInstrument, { slot = $27 }
  emit SpcOctave, { octave = $05 }
  emit SpcNotes, { events = [$5F, $71, $8B] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$23, $05] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$8F, $6D, $26, $44, $50, $44, $22, $05] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$6E] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$08] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$89, $BC] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$5F, $71, $8B] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$23, $05] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$8F, $6D, $26, $44, $50, $71, $41, $53, $41, $1E, $5F, $71] }
  emit SpcNotes, { events = [$8B] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$23, $05] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$8F, $6D, $26, $44, $50, $44, $22, $05] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$6E] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$08] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$89, $BC] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$5F, $71, $8B] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$23, $05, $26, $40, $44, $53, $6E, $53, $41, $26, $05, $1E] }
  emit SpcNotes, { events = [$05, $26, $3E, $BC, $05, $26, $41, $53, $71, $53, $40, $28] }
  emit SpcNotes, { events = [$0A, $20, $B4, $05, $26, $3E, $BC, $05, $26, $41, $53, $71] }
  emit SpcNotes, { events = [$53, $40, $28, $0A, $20, $B6, $05, $23, $3C, $B4, $1E, $B6] }
  emit SpcNotes, { events = [$23, $41, $4D, $3E, $20, $05, $23, $02] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$98, $79, $BC, $71, $69, $B6, $6D, $8F, $88, $BC, $AD] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$17, $26, $17] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$8F, $71, $62, $44, $17] }
  emit SpcJump, { target = (Song_TellAStrangeTale_Phrase03 & $FFFF) }

Song_TellAStrangeTale_Channel4:
  emit SpcNotes, { events = [$D1] }
  emit SpcPan, { pan = $B4 }
  emit SpcChannelVolume, { volume = $6E }
  emit SpcInstrument, { slot = $24 }
  emit SpcPitchModulationOn
  emit SpcOctave, { octave = $04 }
  emit SpcNotes, { events = [$62, $8F] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$26, $20, $BC, $08, $26, $44, $41, $26, $05] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$9E] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$08] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$9E, $8C, $44, $5F, $6D, $5C, $BC, $62, $8F] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$26, $20, $BC, $08, $26, $44, $41, $26, $05] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$9E] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$08] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$9E] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$50] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$71, $9B, $8B, $89, $BC] }

Song_TellAStrangeTale_Phrase04:
  emit SpcPan, { pan = $AA }
  emit SpcChannelVolume, { volume = $50 }
  emit SpcInstrument, { slot = $23 }
  emit SpcOctave, { octave = $05 }
  emit SpcNotes, { events = [$23, $44, $5E, $5F, $6E, $62, $40] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$8F] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$08, $23] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$8F, $6D, $8C, $41, $8F, $5C, $BC] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$23, $44, $5E, $5F, $6E, $62, $40] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$8F] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$08, $23] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$8F, $6E, $8F] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$05, $40, $20, $BC, $23, $44, $5E, $5F, $6E, $62, $40] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$8F] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$08, $23] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$8F, $6D, $8C, $41, $8F, $5C, $BC] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$23, $44, $5E, $5F, $6E, $62, $40, $71, $8F] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$05] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$8F, $6E, $53, $41, $22, $20, $BC] }
  emit SpcPan, { pan = $D0 }
  emit SpcChannelVolume, { volume = $32 }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$26, $44, $71, $26, $44, $71, $26, $44, $26, $44, $71, $26] }
  emit SpcNotes, { events = [$44, $71, $26, $44, $08, $26, $53, $08, $26, $53, $08, $26] }
  emit SpcNotes, { events = [$08, $26, $53, $08, $26, $53, $08, $26, $26, $44, $71, $26] }
  emit SpcNotes, { events = [$44, $71, $26, $44, $26, $44, $71, $26, $44, $71, $26, $44] }
  emit SpcNotes, { events = [$08, $26, $53, $08, $26, $53, $08, $26, $08, $26, $53, $08] }
  emit SpcNotes, { events = [$26, $53, $08, $26] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$AD] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$08, $44] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$AD] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$08, $44] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$AD, $71, $AD] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$08, $44] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$AD] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$08, $44] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$AD, $8F, $69, $B6, $6E, $8C] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$08, $26, $53, $08, $26, $53, $08] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$AD] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$08, $26, $53, $08, $26, $53, $08, $26] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$78, $B4, $69, $B6, $71, $8F, $AD, $71] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0F] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$AA] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$17] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$AA, $8F, $71, $44] }
  emit SpcJump, { target = (Song_TellAStrangeTale_Phrase04 & $FFFF) }

Song_TellAStrangeTale_Channel5:
  emit SpcNotes, { events = [$D0] }
  emit SpcPan, { pan = $50 }
  emit SpcChannelVolume, { volume = $5A }
  emit SpcInstrument, { slot = $28 }
  emit SpcPitchModulationOn
  emit SpcLoopStart, { count = $01 }
  emit SpcNotes, { events = [$C8] }
  emit SpcOctave, { octave = $06 }
  emit SpcNotes, { events = [$8C, $C8] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$23, $C8] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$6E, $C8] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$05, $C8, $05] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$8B, $CB, $C8, $89, $8C] }
  emit SpcLoopEnd

Song_TellAStrangeTale_Phrase05:
  emit SpcPan, { pan = $50 }
  emit SpcChannelVolume, { volume = $5A }
  emit SpcInstrument, { slot = $28 }
  emit SpcLoopStart, { count = $03 }
  emit SpcNotes, { events = [$C8] }
  emit SpcOctave, { octave = $06 }
  emit SpcNotes, { events = [$8C, $C8] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$23, $C8] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$6E, $C8] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$05, $C8, $05] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$8B, $CB, $C8, $89, $8C] }
  emit SpcLoopEnd
  emit SpcPan, { pan = $B0 }
  emit SpcChannelVolume, { volume = $78 }
  emit SpcInstrument, { slot = $24 }
  emit SpcOctave, { octave = $05 }
  emit SpcNotes, { events = [$08, $26, $71, $08, $26, $71, $08, $26, $71, $08, $26, $71] }
  emit SpcNotes, { events = [$08, $26, $71, $08] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$9E] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$08, $53] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$9E] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$08, $53] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$9E] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$08, $53] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$9E] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$08, $53] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$9E] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$08, $53] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$9E] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$08, $26, $71, $08, $26, $71, $08, $26, $71, $08, $26, $71] }
  emit SpcNotes, { events = [$08, $26, $71, $08] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$9E] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$08, $53] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$9E] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$08, $53] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$9E] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$08, $53] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$9E] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$08, $53] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$9E] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$08, $53] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$9E, $C3, $C3] }
  emit SpcPan, { pan = $80 }
  emit SpcChannelVolume, { volume = $3C }
  emit SpcInstrument, { slot = $25 }
  emit SpcOctaveIncrement
  emit SpcOctaveIncrement
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$8B, $6B, $BC, $8B, $6D, $41, $20, $3E, $4D, $23, $32, $02] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$98, $7A, $50, $6E] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$1E, $B6, $44, $26] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$AD, $62, $3C, $B4] }
  emit SpcJump, { target = (Song_TellAStrangeTale_Phrase05 & $FFFF) }

Song_TellAStrangeTale_Channel6:
  emit SpcNotes, { events = [$D1] }
  emit SpcPan, { pan = $53 }
  emit SpcChannelVolume, { volume = $5A }
  emit SpcInstrument, { slot = $28 }
  emit SpcPitchModulationOn
  emit SpcLoopStart, { count = $01 }
  emit SpcOctave, { octave = $06 }
  emit SpcNotes, { events = [$22] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$8F, $C8] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$23, $04] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$71, $C8] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$05] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$9A, $8C, $CB, $6E, $CB] }
  emit SpcOctaveIncrement
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$23] }
  emit SpcOctaveDecrement
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$26, $C8, $8C] }
  emit SpcLoopEnd

Song_TellAStrangeTale_Phrase06:
  emit SpcPan, { pan = $53 }
  emit SpcChannelVolume, { volume = $5A }
  emit SpcInstrument, { slot = $28 }
  emit SpcLoopStart, { count = $03 }
  emit SpcOctave, { octave = $06 }
  emit SpcNotes, { events = [$22] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$8F, $C8] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$23, $04] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$71, $C8] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$05] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$9A, $8C, $CB, $6E, $CB] }
  emit SpcOctaveIncrement
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$23] }
  emit SpcOctaveDecrement
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$26, $C8, $8C] }
  emit SpcLoopEnd
  emit SpcPan, { pan = $50 }
  emit SpcChannelVolume, { volume = $82 }
  emit SpcInstrument, { slot = $29 }
  emit SpcOctave, { octave = $05 }
  emit SpcNotes, { events = [$41, $53, $6B, $BC, $41, $53, $6E, $8F] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$08] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$8F, $6D, $55, $46, $4D, $B4, $41, $53, $6B, $BC, $41, $53] }
  emit SpcNotes, { events = [$6E, $8F] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$08] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$8F, $6D, $55, $46, $4D, $B6, $41, $50, $40, $AF, $91, $A9] }
  emit SpcNotes, { events = [$73, $64, $6B, $23, $41, $6D, $8F, $89, $B6, $8C, $AA] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$04] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$91, $73, $8B, $55, $46, $4D, $6E, $9B, $7C, $55, $37, $4F] }
  emit SpcNotes, { events = [$37, $28, $2F, $50, $6E, $1E, $B6, $22, $44, $3D, $BC, $62] }
  emit SpcNotes, { events = [$71, $8F, $71, $62, $44, $17] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$AD, $8F] }
  emit SpcJump, { target = (Song_TellAStrangeTale_Phrase06 & $FFFF) }

Song_TellAStrangeTale_Channel7:
  emit SpcNotes, { events = [$D1] }
  emit SpcPan, { pan = $56 }
  emit SpcChannelVolume, { volume = $5A }
  emit SpcInstrument, { slot = $28 }
  emit SpcPitchModulationOn
  emit SpcLoopStart, { count = $01 }
  emit SpcOctave, { octave = $07 }
  emit SpcNotes, { events = [$22, $41, $5F] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$62] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$04, $23, $41] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$44, $4F, $40] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$44] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$8F, $22] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$71, $5E] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$62] }
  emit SpcLoopEnd

Song_TellAStrangeTale_Phrase07:
  emit SpcPan, { pan = $56 }
  emit SpcChannelVolume, { volume = $5A }
  emit SpcInstrument, { slot = $28 }
  emit SpcLoopStart, { count = $03 }
  emit SpcOctave, { octave = $07 }
  emit SpcNotes, { events = [$22, $41, $5F] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$62] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$04, $23, $41] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$44, $4F, $40] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$44] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$8F, $22] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$71, $5E] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$62] }
  emit SpcLoopEnd
  emit SpcPan, { pan = $80 }
  emit SpcChannelVolume, { volume = $73 }
  emit SpcInstrument, { slot = $22 }
  emit SpcOctave, { octave = $06 }
  emit SpcNotes, { events = [$05, $26, $3E, $BC, $05, $26, $41, $53, $71, $53, $40, $28] }
  emit SpcNotes, { events = [$0A, $20, $B4, $05, $26, $3E, $BC, $05, $26, $41, $53, $71] }
  emit SpcNotes, { events = [$53, $40, $28, $0A, $20, $B6, $05, $23, $3C, $B4, $1E, $B6] }
  emit SpcNotes, { events = [$23, $41, $4D, $3E, $20, $05, $23, $02] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$98, $79, $BC, $71, $69, $B6, $6D, $8F, $88, $BC, $AD] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$17, $26, $17] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$8F, $71, $62, $44, $17] }
  emit SpcJump, { target = (Song_TellAStrangeTale_Phrase07 & $FFFF) }

Song_TellAStrangeTale_Channel8:
  emit SpcNotes, { events = [$D0] }
  emit SpcPan, { pan = $59 }
  emit SpcChannelVolume, { volume = $5A }
  emit SpcInstrument, { slot = $28 }
  emit SpcPitchModulationOn
  emit SpcLoopStart, { count = $01 }
  emit SpcNotes, { events = [$CB] }
  emit SpcOctave, { octave = $06 }
  emit SpcNotes, { events = [$5E, $89, $CB, $40, $6B, $CB, $9B, $C8] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$53, $C8, $CB] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$6B] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$22] }
  emit SpcLoopEnd

Song_TellAStrangeTale_Phrase08:
  emit SpcPan, { pan = $59 }
  emit SpcChannelVolume, { volume = $5A }
  emit SpcInstrument, { slot = $28 }
  emit SpcPitchModulationOn
  emit SpcLoopStart, { count = $03 }
  emit SpcNotes, { events = [$CB] }
  emit SpcOctave, { octave = $06 }
  emit SpcNotes, { events = [$5E, $89, $CB, $40, $6B, $CB, $9B, $C8] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$53, $C8, $CB] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$6B] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$22] }
  emit SpcLoopEnd
  emit SpcPan, { pan = $30 }
  emit SpcChannelVolume, { volume = $32 }
  emit SpcInstrument, { slot = $23 }
  emit SpcOctave, { octave = $05 }
  emit SpcNotes, { events = [$AD] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$08, $44] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$AD] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$08, $44] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$AD] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$08] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$AD] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$08, $44] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$AD] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$08, $44] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$AD] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$08] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$8F, $9E] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$26] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$8F, $9E] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$26] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$8F, $9E, $8F, $9E] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$26] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$8F, $9E] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$26] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$8F, $9E, $AD] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$08, $44] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$AD] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$08, $44] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$AD] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$08] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$AD] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$08, $44] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$AD] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$08, $44] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$AD] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$08] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$8F, $9E] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$26] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$8F, $9E] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$26] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$8F, $9E, $8F, $9E] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$26] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$8F, $9E] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$26] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$8F, $9E, $71, $8F] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$08] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$71, $8F] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$08] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$71, $44, $71, $8F] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$08] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$71, $8F] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$08] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$71, $44, $1E, $B6, $23, $41, $53, $71] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$08] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$53, $71] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$08] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$53, $44, $53, $71] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$08] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$53, $71] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$08] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$53, $71, $2D, $B4, $3C, $B6, $44, $62, $71, $44, $87, $6E] }
  emit SpcNotes, { events = [$8F, $6E, $62, $44, $17] }
  emit SpcJump, { target = (Song_TellAStrangeTale_Phrase08 & $FFFF) }

Song_TellAStrangeTale_End:
