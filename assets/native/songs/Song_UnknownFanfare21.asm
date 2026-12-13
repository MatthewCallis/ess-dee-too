; SONG-21 - Unknown Fanfare.
  emit SpcSongHeader, {
    payload_bytes = Song_UnknownFanfare21_End - Song_UnknownFanfare21 - 2,
    pointer_origin = (Song_UnknownFanfare21_Channel1 & $FFFF),
    channel_starts = [
      (Song_UnknownFanfare21_Channel1 & $FFFF), (Song_UnknownFanfare21_Channel2 & $FFFF),
      (Song_UnknownFanfare21_Channel3 & $FFFF), (Song_UnknownFanfare21_Channel4 & $FFFF),
      (Song_UnknownFanfare21_Channel5 & $FFFF), (Song_UnknownFanfare21_End & $FFFF),
      (Song_UnknownFanfare21_End & $FFFF), (Song_UnknownFanfare21_End & $FFFF)
    ],
    channel_end = (Song_UnknownFanfare21_End & $FFFF)
  }

Song_UnknownFanfare21_Channel1:
  emit SpcTempo, { tempo = $5F }
  emit SpcGlobalVolume, { volume = $DC }
  emit SpcPan, { pan = $80 }
  emit SpcChannelVolume, { volume = $5A }
  emit SpcInstrument, { slot = $22 }
  emit SpcPitchModulationOn
  emit SpcOctave, { octave = $05 }
  emit SpcNotes, { events = [$91] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$46, $91, $71, $A0, $8C, $BE, $CD, $C8] }
  emit SpcChannelEnd

Song_UnknownFanfare21_Channel2:
  emit SpcPan, { pan = $B0 }
  emit SpcChannelVolume, { volume = $AA }
  emit SpcInstrument, { slot = $21 }
  emit SpcPitchModulationOn
  emit SpcOctave, { octave = $06 }
  emit SpcNotes, { events = [$91, $48, $48] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$91] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0A, $28, $73, $8C, $BE, $CD, $C8] }
  emit SpcChannelEnd

Song_UnknownFanfare21_Channel3:
  emit SpcPan, { pan = $50 }
  emit SpcChannelVolume, { volume = $6E }
  emit SpcInstrument, { slot = $20 }
  emit SpcPitchModulationOn
  emit SpcOctave, { octave = $06 }
  emit SpcNotes, { events = [$46, $48, $48, $46, $73, $55, $73, $8C, $BE, $CD, $C8] }
  emit SpcChannelEnd

Song_UnknownFanfare21_Channel4:
  emit SpcPan, { pan = $5A }
  emit SpcChannelVolume, { volume = $6E }
  emit SpcInstrument, { slot = $20 }
  emit SpcPitchModulationOn
  emit SpcOctave, { octave = $05 }
  emit SpcNotes, { events = [$AF, $B1, $B1, $AF] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$28, $0A, $28, $41, $BE, $CD, $C8] }
  emit SpcChannelEnd

Song_UnknownFanfare21_Channel5:
  emit SpcPan, { pan = $64 }
  emit SpcChannelVolume, { volume = $6E }
  emit SpcInstrument, { slot = $20 }
  emit SpcPitchModulationOn
  emit SpcOctave, { octave = $05 }
  emit SpcNotes, { events = [$91, $93, $93, $91] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0A] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$A0] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0A, $14, $BE, $CD, $C8] }
  emit SpcChannelEnd

Song_UnknownFanfare21_End:
