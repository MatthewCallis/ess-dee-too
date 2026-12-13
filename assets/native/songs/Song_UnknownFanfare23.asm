; SONG-23 - Unknown Fanfare.
  emit SpcSongHeader, {
    payload_bytes = Song_UnknownFanfare23_End - Song_UnknownFanfare23 - 2,
    pointer_origin = (Song_UnknownFanfare23_Channel1 & $FFFF),
    channel_starts = [
      (Song_UnknownFanfare23_Channel1 & $FFFF), (Song_UnknownFanfare23_Channel2 & $FFFF),
      (Song_UnknownFanfare23_Channel3 & $FFFF), (Song_UnknownFanfare23_Channel4 & $FFFF),
      (Song_UnknownFanfare23_Channel5 & $FFFF), (Song_UnknownFanfare23_Channel6 & $FFFF),
      (Song_UnknownFanfare23_Channel7 & $FFFF), (Song_UnknownFanfare23_Channel8 & $FFFF)
    ],
    channel_end = (Song_UnknownFanfare23_End & $FFFF)
  }

Song_UnknownFanfare23_Channel1:
  emit SpcGlobalVolume, { volume = $AA }
  emit SpcTempo, { tempo = $8C }
  emit SpcPan, { pan = $80 }
  emit SpcChannelVolume, { volume = $DC }
  emit SpcInstrument, { slot = $24 }
  emit SpcPitchModulationOn
  emit SpcNotes, { events = [$C3] }
  emit SpcOctave, { octave = $06 }
  emit SpcNotes, { events = [$3E, $BC] }
  emit SpcChannelEnd

Song_UnknownFanfare23_Channel2:
  emit SpcPan, { pan = $A0 }
  emit SpcChannelVolume, { volume = $96 }
  emit SpcInstrument, { slot = $20 }
  emit SpcPitchModulationOn
  emit SpcOctave, { octave = $06 }
  emit SpcNotes, { events = [$05, $BE, $CD, $0A, $0A] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$A0, $CD] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$28, $CD, $55, $CD, $55, $CD, $73, $73, $6B] }
  emit SpcChannelEnd

Song_UnknownFanfare23_Channel3:
  emit SpcPan, { pan = $50 }
  emit SpcChannelVolume, { volume = $78 }
  emit SpcInstrument, { slot = $21 }
  emit SpcPitchModulationOn
  emit SpcOctave, { octave = $05 }
  emit SpcNotes, { events = [$6E, $BE, $CD, $73, $73] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$55, $CD, $A0, $CD, $91, $CD] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$A0, $CD, $73, $73, $6B] }
  emit SpcChannelEnd

Song_UnknownFanfare23_Channel4:
  emit SpcPan, { pan = $C0 }
  emit SpcChannelVolume, { volume = $5A }
  emit SpcInstrument, { slot = $25 }
  emit SpcPitchModulationOn
  emit SpcNotes, { events = [$C3] }
  emit SpcOctave, { octave = $06 }
  emit SpcNotes, { events = [$0B, $1A, $29, $38, $47, $56, $65, $74, $83, $92, $A1, $B0] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$08] }
  emit SpcChannelEnd

Song_UnknownFanfare23_Channel5:
  emit SpcPan, { pan = $80 }
  emit SpcChannelVolume, { volume = $C8 }
  emit SpcInstrument, { slot = $23 }
  emit SpcPitchModulationOn
  emit SpcOctave, { octave = $05 }
  emit SpcNotes, { events = [$94] }
  emit SpcChannelVolume, { volume = $64 }
  emit SpcNotes, { events = [$94, $94, $94, $94, $94, $94, $94, $94, $94, $94, $94, $91] }
  emit SpcNotes, { events = [$CD, $91, $91] }
  emit SpcChannelVolume, { volume = $C8 }
  emit SpcNotes, { events = [$91, $CD] }
  emit SpcChannelVolume, { volume = $64 }
  emit SpcNotes, { events = [$91, $CD, $91, $CD, $91, $CD] }
  emit SpcChannelVolume, { volume = $C8 }
  emit SpcNotes, { events = [$94] }
  emit SpcChannelVolume, { volume = $64 }
  emit SpcNotes, { events = [$94, $94, $94, $94, $94, $94, $94, $94, $94, $94, $94, $94] }
  emit SpcNotes, { events = [$94, $94, $94, $94, $94, $94, $94, $94, $94, $94, $94] }
  emit SpcChannelVolume, { volume = $C8 }
  emit SpcNotes, { events = [$8F] }
  emit SpcChannelEnd

Song_UnknownFanfare23_Channel6:
  emit SpcPan, { pan = $40 }
  emit SpcChannelVolume, { volume = $64 }
  emit SpcInstrument, { slot = $22 }
  emit SpcPitchModulationOn
  emit SpcOctave, { octave = $06 }
  emit SpcNotes, { events = [$6E, $BE, $CD, $0A, $0A, $55, $CD, $A0, $CD, $91, $CD, $55] }
  emit SpcNotes, { events = [$CD, $73, $73, $6B] }
  emit SpcChannelEnd

Song_UnknownFanfare23_Channel7:
  emit SpcPan, { pan = $60 }
  emit SpcChannelVolume, { volume = $69 }
  emit SpcInstrument, { slot = $20 }
  emit SpcPitchModulationOn
  emit SpcOctave, { octave = $05 }
  emit SpcNotes, { events = [$41, $BE, $CD, $46, $46, $55, $CD, $55, $CD, $28, $CD, $28] }
  emit SpcNotes, { events = [$CD, $46, $46, $3E] }
  emit SpcChannelEnd

Song_UnknownFanfare23_Channel8:
  emit SpcPan, { pan = $B0 }
  emit SpcChannelVolume, { volume = $96 }
  emit SpcInstrument, { slot = $20 }
  emit SpcPitchModulationOn
  emit SpcOctave, { octave = $05 }
  emit SpcNotes, { events = [$6E, $BE, $CD, $73, $73, $55, $CD, $A0, $CD] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0A, $CD, $28, $CD, $46, $46, $3E] }
  emit SpcChannelEnd

Song_UnknownFanfare23_End:
