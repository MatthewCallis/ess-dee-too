; SONG-05 - Far Thunder / Distant Thunder.
  emit SpcSongHeader, {
    payload_bytes = Song_FarThunder_End - Song_FarThunder - 2,
    pointer_origin = (Song_FarThunder_Channel1 & $FFFF),
    channel_starts = [
      (Song_FarThunder_Channel1 & $FFFF), (Song_FarThunder_Channel2 & $FFFF),
      (Song_FarThunder_Channel3 & $FFFF), (Song_FarThunder_Channel4 & $FFFF),
      (Song_FarThunder_Channel5 & $FFFF), (Song_FarThunder_Channel6 & $FFFF),
      (Song_FarThunder_Channel7 & $FFFF), (Song_FarThunder_Channel8 & $FFFF)
    ],
    channel_end = (Song_FarThunder_End & $FFFF)
  }

Song_FarThunder_Channel1:
  emit SpcPitchModulationOn
  emit SpcTempo, { tempo = $82 }
  emit SpcGlobalVolume, { volume = $78 }
  emit SpcPan, { pan = $80 }
  emit SpcChannelVolume, { volume = $A0 }
  emit SpcInstrument, { slot = $24 }
  emit SpcFF88Parameter, { value = $25 }
  emit SpcNotes, { events = [$D1] }

Song_FarThunder_Phrase01:
  emit SpcLoopStart, { count = $01 }
  emit SpcOctave, { octave = $05 }
  emit SpcChannelVolume, { volume = $A0 }
  emit SpcInstrument, { slot = $24 }
  emit SpcNotes, { events = [$71, $C8, $71] }
  emit SpcChannelVolume, { volume = $FF }
  emit SpcInstrument, { slot = $25 }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$71, $C8] }
  emit SpcChannelVolume, { volume = $A0 }
  emit SpcInstrument, { slot = $24 }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$71, $C7, $71, $CB, $71] }
  emit SpcChannelVolume, { volume = $FF }
  emit SpcInstrument, { slot = $25 }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$71, $CB] }
  emit SpcChannelVolume, { volume = $A0 }
  emit SpcInstrument, { slot = $24 }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$71, $C8, $71] }
  emit SpcChannelVolume, { volume = $FF }
  emit SpcInstrument, { slot = $25 }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$71, $C7, $CB] }
  emit SpcChannelVolume, { volume = $A0 }
  emit SpcInstrument, { slot = $24 }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$71, $CB, $71] }
  emit SpcChannelVolume, { volume = $FF }
  emit SpcInstrument, { slot = $25 }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$71, $C7] }
  emit SpcChannelVolume, { volume = $A0 }
  emit SpcInstrument, { slot = $24 }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$71, $C8, $71] }
  emit SpcChannelVolume, { volume = $FF }
  emit SpcInstrument, { slot = $25 }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$71, $C8] }
  emit SpcChannelVolume, { volume = $A0 }
  emit SpcInstrument, { slot = $24 }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$71, $CB, $71, $C7] }
  emit SpcChannelVolume, { volume = $FF }
  emit SpcInstrument, { slot = $25 }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$71, $CB] }
  emit SpcChannelVolume, { volume = $A0 }
  emit SpcInstrument, { slot = $24 }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$71, $71, $C8, $71] }
  emit SpcChannelVolume, { volume = $FF }
  emit SpcInstrument, { slot = $25 }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$71, $C7, $CB] }
  emit SpcChannelVolume, { volume = $A0 }
  emit SpcInstrument, { slot = $24 }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$71, $C7, $71] }
  emit SpcChannelVolume, { volume = $FF }
  emit SpcInstrument, { slot = $25 }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$71, $CB] }
  emit SpcChannelVolume, { volume = $A0 }
  emit SpcInstrument, { slot = $24 }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$71, $C8, $71, $C8, $71, $CB, $CB, $71] }
  emit SpcChannelVolume, { volume = $FF }
  emit SpcInstrument, { slot = $25 }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$71, $C8] }
  emit SpcChannelVolume, { volume = $A0 }
  emit SpcInstrument, { slot = $24 }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$71, $C8, $71, $C8, $71] }
  emit SpcChannelVolume, { volume = $FF }
  emit SpcInstrument, { slot = $25 }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$71, $C8] }
  emit SpcChannelVolume, { volume = $A0 }
  emit SpcInstrument, { slot = $24 }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$71, $CB, $71, $C8] }
  emit SpcChannelVolume, { volume = $FF }
  emit SpcInstrument, { slot = $25 }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$71, $C7] }
  emit SpcChannelVolume, { volume = $A0 }
  emit SpcInstrument, { slot = $24 }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$71, $C8, $71] }
  emit SpcChannelVolume, { volume = $FF }
  emit SpcInstrument, { slot = $25 }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$71, $C8] }
  emit SpcChannelVolume, { volume = $A0 }
  emit SpcInstrument, { slot = $24 }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$71, $CB, $71, $CB, $71, $CB, $71] }
  emit SpcChannelVolume, { volume = $FF }
  emit SpcInstrument, { slot = $25 }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$6E] }
  emit SpcChannelVolume, { volume = $A0 }
  emit SpcInstrument, { slot = $24 }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$71, $C8, $71] }
  emit SpcChannelVolume, { volume = $FF }
  emit SpcInstrument, { slot = $25 }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$6E, $C8] }
  emit SpcChannelVolume, { volume = $A0 }
  emit SpcInstrument, { slot = $24 }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$71, $CB, $71, $CB, $71] }
  emit SpcChannelVolume, { volume = $FF }
  emit SpcInstrument, { slot = $25 }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$71, $CB] }
  emit SpcChannelVolume, { volume = $A0 }
  emit SpcInstrument, { slot = $24 }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$71, $C8, $71] }
  emit SpcChannelVolume, { volume = $FF }
  emit SpcInstrument, { slot = $25 }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$71, $C7] }
  emit SpcChannelVolume, { volume = $A0 }
  emit SpcInstrument, { slot = $24 }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$71, $CB, $71, $71, $C8] }
  emit SpcChannelVolume, { volume = $FF }
  emit SpcInstrument, { slot = $25 }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$71, $C8] }
  emit SpcChannelVolume, { volume = $A0 }
  emit SpcInstrument, { slot = $24 }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$71, $C8, $71] }
  emit SpcChannelVolume, { volume = $FF }
  emit SpcInstrument, { slot = $25 }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$71, $C7] }
  emit SpcChannelVolume, { volume = $A0 }
  emit SpcInstrument, { slot = $24 }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$71, $71, $C7] }
  emit SpcChannelVolume, { volume = $FF }
  emit SpcInstrument, { slot = $25 }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$71, $CB] }
  emit SpcChannelVolume, { volume = $A0 }
  emit SpcInstrument, { slot = $24 }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$71, $71, $C8, $71] }
  emit SpcChannelVolume, { volume = $FF }
  emit SpcInstrument, { slot = $25 }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$71, $C8] }
  emit SpcChannelVolume, { volume = $A0 }
  emit SpcInstrument, { slot = $24 }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$71, $CB, $71, $CB, $71, $CB, $71] }
  emit SpcChannelVolume, { volume = $FF }
  emit SpcInstrument, { slot = $25 }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$71, $CB] }
  emit SpcChannelVolume, { volume = $A0 }
  emit SpcInstrument, { slot = $24 }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$71, $C8, $71] }
  emit SpcChannelVolume, { volume = $FF }
  emit SpcInstrument, { slot = $25 }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$71, $C8] }
  emit SpcChannelVolume, { volume = $A0 }
  emit SpcInstrument, { slot = $24 }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$71, $CB, $71, $C7] }
  emit SpcChannelVolume, { volume = $FF }
  emit SpcInstrument, { slot = $25 }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$6E, $CB] }
  emit SpcLoopEnd
  emit SpcChannelVolume, { volume = $A0 }
  emit SpcInstrument, { slot = $24 }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$71, $C8, $71, $71, $C8, $71, $71, $C8, $71, $71, $C7, $71] }
  emit SpcNotes, { events = [$C8, $71, $71, $C8, $71, $71, $C8, $71, $71, $CB] }
  emit SpcChannelVolume, { volume = $FF }
  emit SpcInstrument, { slot = $25 }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$71, $CB] }
  emit SpcChannelVolume, { volume = $A0 }
  emit SpcInstrument, { slot = $24 }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$71, $C8, $71, $71, $C8, $71, $71, $C8, $71, $71, $C7, $71] }
  emit SpcNotes, { events = [$C8, $71, $71, $C8, $71, $71, $C8, $71, $71] }
  emit SpcChannelVolume, { volume = $FF }
  emit SpcInstrument, { slot = $25 }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$71, $71, $71] }
  emit SpcJump, { target = (Song_FarThunder_Phrase01 & $FFFF) }

Song_FarThunder_Channel2:
  emit SpcNotes, { events = [$D1] }
  emit SpcChannelVolume, { volume = $64 }
  emit SpcPan, { pan = $B0 }
  emit SpcPitchModulationOn

Song_FarThunder_Phrase02:
  emit SpcLoopStart, { count = $01 }
  emit SpcOctave, { octave = $06 }
  emit SpcInstrument, { slot = $29 }
  emit SpcNotes, { events = [$71, $71, $71, $71] }
  emit SpcInstrument, { slot = $2A }
  emit SpcNotes, { events = [$71] }
  emit SpcInstrument, { slot = $29 }
  emit SpcNotes, { events = [$71, $71, $71, $71, $71, $71, $71, $71] }
  emit SpcInstrument, { slot = $2A }
  emit SpcNotes, { events = [$71] }
  emit SpcInstrument, { slot = $29 }
  emit SpcNotes, { events = [$71, $71, $71, $71, $71, $71] }
  emit SpcInstrument, { slot = $2A }
  emit SpcNotes, { events = [$71] }
  emit SpcInstrument, { slot = $29 }
  emit SpcNotes, { events = [$71, $71, $71, $71, $71, $71] }
  emit SpcInstrument, { slot = $2A }
  emit SpcNotes, { events = [$71] }
  emit SpcInstrument, { slot = $29 }
  emit SpcNotes, { events = [$71] }
