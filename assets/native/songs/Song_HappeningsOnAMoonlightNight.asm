; SONG-1F - Happenings on a Moonlight Night / It Happened Late One Evening.
  emit SpcSongHeader, {
    payload_bytes = Song_HappeningsOnAMoonlightNight_End - Song_HappeningsOnAMoonlightNight - 2,
    pointer_origin = (Song_HappeningsOnAMoonlightNight_Channel1 & $FFFF),
    channel_starts = [
      (Song_HappeningsOnAMoonlightNight_Channel1 & $FFFF), (Song_HappeningsOnAMoonlightNight_Channel2 & $FFFF),
      (Song_HappeningsOnAMoonlightNight_Channel3 & $FFFF), (Song_HappeningsOnAMoonlightNight_Channel4 & $FFFF),
      (Song_HappeningsOnAMoonlightNight_Channel5 & $FFFF), (Song_HappeningsOnAMoonlightNight_Channel6 & $FFFF),
      (Song_HappeningsOnAMoonlightNight_Channel7 & $FFFF), (Song_HappeningsOnAMoonlightNight_End & $FFFF)
    ],
    channel_end = (Song_HappeningsOnAMoonlightNight_End & $FFFF)
  }

Song_HappeningsOnAMoonlightNight_Channel1:
  emit SpcGlobalVolume, { volume = $CD }

Song_HappeningsOnAMoonlightNight_Phrase01:
  emit SpcTempo, { tempo = $64 }
  emit SpcPan, { pan = $80 }
  emit SpcChannelVolume, { volume = $B4 }
  emit SpcInstrument, { slot = $20 }
  emit SpcOctave, { octave = $06 }
  emit SpcNotes, { events = [$73, $CD] }
  emit SpcOctaveDecrement
  emit SpcChannelVolume, { volume = $FF }
  emit SpcInstrument, { slot = $21 }
  emit SpcNotes, { events = [$91, $CD] }
  emit SpcOctaveIncrement
  emit SpcChannelVolume, { volume = $B4 }
  emit SpcInstrument, { slot = $20 }
  emit SpcNotes, { events = [$73, $CD] }
  emit SpcOctaveDecrement
  emit SpcChannelVolume, { volume = $FF }
  emit SpcInstrument, { slot = $21 }
  emit SpcNotes, { events = [$91, $CD] }
  emit SpcOctaveIncrement
  emit SpcChannelVolume, { volume = $B4 }
  emit SpcInstrument, { slot = $20 }
  emit SpcNotes, { events = [$73, $CD] }
  emit SpcOctaveDecrement
  emit SpcChannelVolume, { volume = $FF }
  emit SpcInstrument, { slot = $21 }
  emit SpcNotes, { events = [$91, $CD] }
  emit SpcOctaveIncrement
  emit SpcChannelVolume, { volume = $B4 }
  emit SpcInstrument, { slot = $20 }
  emit SpcNotes, { events = [$73, $CD] }
  emit SpcOctaveDecrement
  emit SpcChannelVolume, { volume = $FF }
  emit SpcInstrument, { slot = $21 }
  emit SpcNotes, { events = [$91, $CD] }
  emit SpcOctaveIncrement
  emit SpcChannelVolume, { volume = $B4 }
  emit SpcInstrument, { slot = $20 }
  emit SpcNotes, { events = [$73, $CD] }
  emit SpcOctaveDecrement
  emit SpcChannelVolume, { volume = $FF }
  emit SpcInstrument, { slot = $21 }
  emit SpcNotes, { events = [$91, $CD] }
  emit SpcOctaveIncrement
  emit SpcChannelVolume, { volume = $B4 }
  emit SpcInstrument, { slot = $20 }
  emit SpcNotes, { events = [$73, $CD] }
  emit SpcOctaveDecrement
  emit SpcChannelVolume, { volume = $FF }
  emit SpcInstrument, { slot = $21 }
  emit SpcNotes, { events = [$91, $CD] }
  emit SpcOctaveIncrement
  emit SpcChannelVolume, { volume = $B4 }
  emit SpcInstrument, { slot = $20 }
  emit SpcNotes, { events = [$73, $CD] }
  emit SpcOctaveDecrement
  emit SpcChannelVolume, { volume = $FF }
  emit SpcInstrument, { slot = $21 }
  emit SpcNotes, { events = [$91, $CD] }
  emit SpcOctaveIncrement
  emit SpcChannelVolume, { volume = $B4 }
  emit SpcInstrument, { slot = $20 }
  emit SpcNotes, { events = [$73, $CD] }
  emit SpcOctaveDecrement
  emit SpcChannelVolume, { volume = $FF }
  emit SpcInstrument, { slot = $21 }
  emit SpcNotes, { events = [$91, $CD] }
  emit SpcOctaveIncrement
  emit SpcChannelVolume, { volume = $B4 }
  emit SpcInstrument, { slot = $20 }
  emit SpcNotes, { events = [$73, $CD] }
  emit SpcOctaveDecrement
  emit SpcChannelVolume, { volume = $FF }
  emit SpcInstrument, { slot = $21 }
  emit SpcNotes, { events = [$91, $CD] }
  emit SpcOctaveIncrement
  emit SpcChannelVolume, { volume = $B4 }
  emit SpcInstrument, { slot = $20 }
  emit SpcNotes, { events = [$73, $CD] }
  emit SpcOctaveDecrement
  emit SpcChannelVolume, { volume = $FF }
  emit SpcInstrument, { slot = $21 }
  emit SpcNotes, { events = [$91, $CD] }
  emit SpcOctaveIncrement
  emit SpcChannelVolume, { volume = $B4 }
  emit SpcInstrument, { slot = $20 }
  emit SpcNotes, { events = [$73, $CD] }
  emit SpcOctaveDecrement
  emit SpcChannelVolume, { volume = $FF }
  emit SpcInstrument, { slot = $21 }
  emit SpcNotes, { events = [$91, $CD] }
  emit SpcOctaveIncrement
  emit SpcChannelVolume, { volume = $B4 }
  emit SpcInstrument, { slot = $20 }
  emit SpcNotes, { events = [$73, $CD] }
  emit SpcOctaveDecrement
  emit SpcChannelVolume, { volume = $FF }
  emit SpcInstrument, { slot = $21 }
  emit SpcNotes, { events = [$91, $CD] }
  emit SpcOctaveIncrement
  emit SpcChannelVolume, { volume = $B4 }
  emit SpcInstrument, { slot = $20 }
  emit SpcNotes, { events = [$73, $CD] }
  emit SpcOctaveDecrement
  emit SpcChannelVolume, { volume = $FF }
  emit SpcInstrument, { slot = $21 }
  emit SpcNotes, { events = [$91, $CD] }
  emit SpcOctaveIncrement
  emit SpcChannelVolume, { volume = $B4 }
  emit SpcInstrument, { slot = $20 }
  emit SpcNotes, { events = [$73, $CD] }
  emit SpcOctaveDecrement
  emit SpcChannelVolume, { volume = $FF }
  emit SpcInstrument, { slot = $21 }
  emit SpcNotes, { events = [$91, $CD] }
  emit SpcOctaveIncrement
  emit SpcChannelVolume, { volume = $B4 }
  emit SpcInstrument, { slot = $20 }
  emit SpcNotes, { events = [$73, $CD] }
  emit SpcOctaveDecrement
  emit SpcChannelVolume, { volume = $FF }
  emit SpcInstrument, { slot = $21 }
  emit SpcNotes, { events = [$91, $CD] }
  emit SpcOctaveIncrement
  emit SpcChannelVolume, { volume = $B4 }
  emit SpcInstrument, { slot = $20 }
  emit SpcNotes, { events = [$73, $CD] }
  emit SpcOctaveDecrement
  emit SpcChannelVolume, { volume = $FF }
  emit SpcInstrument, { slot = $21 }
  emit SpcNotes, { events = [$91, $CD] }
  emit SpcOctaveIncrement
  emit SpcChannelVolume, { volume = $B4 }
  emit SpcInstrument, { slot = $20 }
  emit SpcNotes, { events = [$73, $CD] }
  emit SpcOctaveDecrement
  emit SpcChannelVolume, { volume = $FF }
  emit SpcInstrument, { slot = $21 }
  emit SpcNotes, { events = [$91, $91] }
  emit SpcOctaveIncrement
  emit SpcChannelVolume, { volume = $B4 }
  emit SpcInstrument, { slot = $20 }
  emit SpcNotes, { events = [$73, $CD] }
  emit SpcOctaveDecrement
  emit SpcChannelVolume, { volume = $FF }
  emit SpcInstrument, { slot = $21 }
  emit SpcNotes, { events = [$91, $CD] }
  emit SpcOctaveIncrement
  emit SpcChannelVolume, { volume = $B4 }
  emit SpcInstrument, { slot = $20 }
  emit SpcNotes, { events = [$73, $CD] }
  emit SpcOctaveDecrement
  emit SpcChannelVolume, { volume = $FF }
  emit SpcInstrument, { slot = $21 }
  emit SpcNotes, { events = [$91, $CD] }
  emit SpcOctaveIncrement
  emit SpcChannelVolume, { volume = $B4 }
  emit SpcInstrument, { slot = $20 }
  emit SpcNotes, { events = [$73, $CD] }
  emit SpcOctaveDecrement
  emit SpcChannelVolume, { volume = $FF }
  emit SpcInstrument, { slot = $21 }
  emit SpcNotes, { events = [$91, $CD] }
  emit SpcOctaveIncrement
  emit SpcChannelVolume, { volume = $B4 }
  emit SpcInstrument, { slot = $20 }
  emit SpcNotes, { events = [$73, $CD] }
  emit SpcOctaveDecrement
  emit SpcChannelVolume, { volume = $FF }
  emit SpcInstrument, { slot = $21 }
  emit SpcNotes, { events = [$91, $91] }
  emit SpcOctaveIncrement
  emit SpcChannelVolume, { volume = $B4 }
  emit SpcInstrument, { slot = $20 }
  emit SpcNotes, { events = [$73, $CD] }
  emit SpcOctaveDecrement
  emit SpcChannelVolume, { volume = $FF }
  emit SpcInstrument, { slot = $21 }
  emit SpcNotes, { events = [$91, $CD] }
  emit SpcOctaveIncrement
  emit SpcChannelVolume, { volume = $B4 }
  emit SpcInstrument, { slot = $20 }
  emit SpcNotes, { events = [$73, $CD] }
  emit SpcOctaveDecrement
  emit SpcChannelVolume, { volume = $FF }
  emit SpcInstrument, { slot = $21 }
  emit SpcNotes, { events = [$91, $CD] }
  emit SpcOctaveIncrement
  emit SpcChannelVolume, { volume = $B4 }
  emit SpcInstrument, { slot = $20 }
  emit SpcNotes, { events = [$73, $CD] }
  emit SpcOctaveDecrement
  emit SpcChannelVolume, { volume = $FF }
  emit SpcInstrument, { slot = $21 }
  emit SpcNotes, { events = [$91, $CD] }
  emit SpcOctaveIncrement
  emit SpcChannelVolume, { volume = $B4 }
  emit SpcInstrument, { slot = $20 }
  emit SpcNotes, { events = [$73, $CD] }
  emit SpcOctaveDecrement
  emit SpcChannelVolume, { volume = $FF }
  emit SpcInstrument, { slot = $21 }
  emit SpcNotes, { events = [$91, $91] }
  emit SpcOctaveIncrement
  emit SpcChannelVolume, { volume = $B4 }
  emit SpcInstrument, { slot = $20 }
  emit SpcNotes, { events = [$73, $CD] }
  emit SpcOctaveDecrement
  emit SpcChannelVolume, { volume = $FF }
  emit SpcInstrument, { slot = $21 }
  emit SpcNotes, { events = [$91, $CD] }
  emit SpcOctaveIncrement
  emit SpcChannelVolume, { volume = $B4 }
  emit SpcInstrument, { slot = $20 }
  emit SpcNotes, { events = [$73, $CD] }
  emit SpcOctaveDecrement
  emit SpcChannelVolume, { volume = $FF }
  emit SpcInstrument, { slot = $21 }
  emit SpcNotes, { events = [$91, $CD] }
  emit SpcOctaveIncrement
  emit SpcChannelVolume, { volume = $B4 }
  emit SpcInstrument, { slot = $20 }
  emit SpcNotes, { events = [$73, $CD] }
  emit SpcOctaveDecrement
  emit SpcChannelVolume, { volume = $FF }
  emit SpcInstrument, { slot = $21 }
  emit SpcNotes, { events = [$91, $CD] }
  emit SpcOctaveIncrement
  emit SpcChannelVolume, { volume = $B4 }
  emit SpcInstrument, { slot = $20 }
  emit SpcNotes, { events = [$73, $CD] }
  emit SpcOctaveDecrement
  emit SpcChannelVolume, { volume = $FF }
  emit SpcInstrument, { slot = $21 }
  emit SpcNotes, { events = [$91, $91] }
  emit SpcOctaveIncrement
  emit SpcChannelVolume, { volume = $B4 }
  emit SpcInstrument, { slot = $20 }
  emit SpcNotes, { events = [$73, $CD] }
  emit SpcOctaveDecrement
  emit SpcChannelVolume, { volume = $FF }
  emit SpcInstrument, { slot = $21 }
  emit SpcNotes, { events = [$91, $CD] }
  emit SpcOctaveIncrement
  emit SpcChannelVolume, { volume = $B4 }
  emit SpcInstrument, { slot = $20 }
  emit SpcNotes, { events = [$73, $CD] }
  emit SpcOctaveDecrement
  emit SpcChannelVolume, { volume = $FF }
  emit SpcInstrument, { slot = $21 }
  emit SpcNotes, { events = [$91, $CD] }
  emit SpcOctaveIncrement
  emit SpcChannelVolume, { volume = $B4 }
  emit SpcInstrument, { slot = $20 }
  emit SpcNotes, { events = [$73, $CD] }
  emit SpcOctaveDecrement
  emit SpcChannelVolume, { volume = $FF }
  emit SpcInstrument, { slot = $21 }
  emit SpcNotes, { events = [$91, $CD] }
  emit SpcOctaveIncrement
  emit SpcChannelVolume, { volume = $B4 }
  emit SpcInstrument, { slot = $20 }
  emit SpcNotes, { events = [$73, $CD] }
  emit SpcOctaveDecrement
  emit SpcChannelVolume, { volume = $FF }
  emit SpcInstrument, { slot = $21 }
  emit SpcNotes, { events = [$91, $91] }
  emit SpcOctaveIncrement
  emit SpcChannelVolume, { volume = $B4 }
  emit SpcInstrument, { slot = $20 }
  emit SpcNotes, { events = [$73, $CD] }
  emit SpcOctaveDecrement
  emit SpcChannelVolume, { volume = $FF }
  emit SpcInstrument, { slot = $21 }
  emit SpcNotes, { events = [$91, $CD] }
  emit SpcOctaveIncrement
  emit SpcChannelVolume, { volume = $B4 }
  emit SpcInstrument, { slot = $20 }
  emit SpcNotes, { events = [$73, $CD] }
  emit SpcOctaveDecrement
  emit SpcChannelVolume, { volume = $FF }
  emit SpcInstrument, { slot = $21 }
  emit SpcNotes, { events = [$91, $CD] }
  emit SpcOctaveIncrement
  emit SpcChannelVolume, { volume = $B4 }
  emit SpcInstrument, { slot = $20 }
  emit SpcNotes, { events = [$73, $CD] }
  emit SpcOctaveDecrement
  emit SpcChannelVolume, { volume = $FF }
  emit SpcInstrument, { slot = $21 }
  emit SpcNotes, { events = [$91, $CD] }
  emit SpcOctaveIncrement
  emit SpcChannelVolume, { volume = $B4 }
  emit SpcInstrument, { slot = $20 }
  emit SpcNotes, { events = [$73, $CD] }
  emit SpcOctaveDecrement
  emit SpcChannelVolume, { volume = $FF }
  emit SpcInstrument, { slot = $21 }
  emit SpcNotes, { events = [$91, $91] }
  emit SpcOctaveIncrement
  emit SpcChannelVolume, { volume = $B4 }
  emit SpcInstrument, { slot = $20 }
  emit SpcNotes, { events = [$73, $CD] }
  emit SpcOctaveDecrement
  emit SpcChannelVolume, { volume = $FF }
  emit SpcInstrument, { slot = $21 }
  emit SpcNotes, { events = [$91, $CD] }
  emit SpcOctaveIncrement
  emit SpcChannelVolume, { volume = $B4 }
  emit SpcInstrument, { slot = $20 }
  emit SpcNotes, { events = [$73, $CD] }
  emit SpcOctaveDecrement
  emit SpcChannelVolume, { volume = $FF }
  emit SpcInstrument, { slot = $21 }
  emit SpcNotes, { events = [$91, $CD] }
  emit SpcOctaveIncrement
  emit SpcChannelVolume, { volume = $B4 }
  emit SpcInstrument, { slot = $20 }
  emit SpcNotes, { events = [$73, $CD] }
  emit SpcOctaveDecrement
  emit SpcChannelVolume, { volume = $FF }
  emit SpcInstrument, { slot = $21 }
  emit SpcNotes, { events = [$91, $CD] }
  emit SpcOctaveIncrement
  emit SpcChannelVolume, { volume = $B4 }
  emit SpcInstrument, { slot = $20 }
  emit SpcNotes, { events = [$73, $CD] }
  emit SpcOctaveDecrement
  emit SpcChannelVolume, { volume = $FF }
  emit SpcInstrument, { slot = $21 }
  emit SpcNotes, { events = [$91, $91] }
  emit SpcOctaveIncrement
  emit SpcChannelVolume, { volume = $B4 }
  emit SpcInstrument, { slot = $20 }
  emit SpcNotes, { events = [$73, $CD] }
  emit SpcOctaveDecrement
  emit SpcChannelVolume, { volume = $FF }
  emit SpcInstrument, { slot = $21 }
  emit SpcNotes, { events = [$91, $CD] }
  emit SpcOctaveIncrement
  emit SpcChannelVolume, { volume = $B4 }
  emit SpcInstrument, { slot = $20 }
  emit SpcNotes, { events = [$73, $CD] }
  emit SpcOctaveDecrement
  emit SpcChannelVolume, { volume = $FF }
  emit SpcInstrument, { slot = $21 }
  emit SpcNotes, { events = [$91, $CD] }
  emit SpcOctaveIncrement
  emit SpcChannelVolume, { volume = $B4 }
  emit SpcInstrument, { slot = $20 }
  emit SpcNotes, { events = [$73, $CD] }
  emit SpcOctaveDecrement
  emit SpcChannelVolume, { volume = $FF }
  emit SpcInstrument, { slot = $21 }
  emit SpcNotes, { events = [$91, $CD] }
  emit SpcOctaveIncrement
  emit SpcChannelVolume, { volume = $B4 }
  emit SpcInstrument, { slot = $20 }
  emit SpcNotes, { events = [$73, $CD] }
  emit SpcOctaveDecrement
  emit SpcChannelVolume, { volume = $FF }
  emit SpcInstrument, { slot = $21 }
  emit SpcNotes, { events = [$91, $91] }
  emit SpcOctaveIncrement
  emit SpcChannelVolume, { volume = $B4 }
  emit SpcInstrument, { slot = $20 }
  emit SpcNotes, { events = [$73, $CD] }
  emit SpcOctaveDecrement
  emit SpcChannelVolume, { volume = $FF }
  emit SpcInstrument, { slot = $21 }
  emit SpcNotes, { events = [$91, $CD] }
  emit SpcOctaveIncrement
  emit SpcChannelVolume, { volume = $B4 }
  emit SpcInstrument, { slot = $20 }
  emit SpcNotes, { events = [$73, $CD] }
  emit SpcOctaveDecrement
  emit SpcChannelVolume, { volume = $FF }
  emit SpcInstrument, { slot = $21 }
  emit SpcNotes, { events = [$91, $CD, $91, $CD, $92, $92, $92] }
  emit SpcJump, { target = (Song_HappeningsOnAMoonlightNight_Phrase01 & $FFFF) }

Song_HappeningsOnAMoonlightNight_Channel2:
  emit SpcPan, { pan = $B0 }
  emit SpcChannelVolume, { volume = $50 }
  emit SpcInstrument, { slot = $22 }
  emit SpcPitchModulationOn
  emit SpcOctave, { octave = $06 }
  emit SpcNotes, { events = [$0C, $2A, $0A] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$64, $73, $8F, $73, $CD] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$08, $73, $CD, $55, $CD, $44, $28, $CD] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$AF, $CD, $6E] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$28, $CD] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$82, $CD, $6E] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0C, $2A, $0A] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$64, $73, $8F, $73, $CD] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$08, $73, $CD, $55, $CD, $44, $28, $CD] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$AF, $CD, $71, $C0, $93, $B1] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0C, $28, $CD] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$82, $CD, $6E, $53, $73, $CD] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$08, $28, $0A] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$53, $73, $CD, $08, $71, $53, $73, $CD] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$08, $28, $0A] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$53, $73, $CD, $08, $53, $C3, $C3, $53, $73, $CD] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$08, $28, $0A] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$53, $73, $CD, $08, $71, $53, $73, $CD] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$08, $28, $0A] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$53, $73, $CD, $26, $8F, $C3, $C4, $CA, $CD] }
  emit SpcJump, { target = (Song_HappeningsOnAMoonlightNight_Channel2 & $FFFF) }

Song_HappeningsOnAMoonlightNight_Channel3:
  emit SpcPan, { pan = $A6 }
  emit SpcChannelVolume, { volume = $5A }
  emit SpcInstrument, { slot = $23 }
  emit SpcPitchModulationOn
  emit SpcNoteGateParameter, { value = $FD }
  emit SpcOctave, { octave = $06 }
  emit SpcNotes, { events = [$0C, $2A, $0A] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$64, $73, $8F, $73, $CD] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$08, $73, $CD, $55, $CD, $44, $28, $CD] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$AF, $CD, $6E] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$28, $CD] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$82, $CD, $6E] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0C, $2A, $0A] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$64, $73, $8F, $73, $CD] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$08, $73, $CD, $55, $CD, $44, $28, $CD] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$AF, $CD, $71, $C0, $93, $B1] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0C, $28, $CD] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$82, $CD, $6E, $53, $73, $CD] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$08, $28, $0A] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$53, $73, $CD, $08, $71, $53, $73, $CD] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$08, $28, $0A] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$53, $73, $CD, $08, $53, $46, $91, $AF] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0A, $26, $08] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$AD, $71, $44, $71, $8F, $73, $64, $71, $62, $44, $62, $26] }
  emit SpcNotes, { events = [$44, $53, $73, $CD] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$08, $28, $0A] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$53, $73, $CD, $08, $71, $53, $73, $CD] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$08, $28, $0A] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$53, $73, $CD, $26, $8F, $AF] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0A, $26, $71, $28, $0A, $26, $08] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$AD, $71, $8F] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$44, $26] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$AD] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$19, $28, $19] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$91] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$8C] }
  emit SpcJump, { target = (Song_HappeningsOnAMoonlightNight_Channel3 & $FFFF) }

Song_HappeningsOnAMoonlightNight_Channel4:
  emit SpcPan, { pan = $50 }
  emit SpcChannelVolume, { volume = $78 }
  emit SpcInstrument, { slot = $24 }
  emit SpcPitchModulationOn
  emit SpcOctave, { octave = $05 }
  emit SpcNotes, { events = [$0A, $CD, $73, $73] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$73, $CD, $AF, $CD] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0A, $CD, $73, $73] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$73, $CD] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0A, $CD, $28, $CD, $73, $73] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$73, $CD, $AF, $CD] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$28, $CD, $73, $73] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$73, $CD, $AF, $CD] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0A, $CD, $73, $73] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$73, $CD, $AF, $CD] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0A, $CD, $73, $73] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$73, $CD] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0A, $CD, $28, $CD, $73, $73] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$73, $CD, $AF, $CD] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$28, $CD, $73, $73] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$73, $CD, $AF, $CD] }
  emit SpcOctaveIncrement
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0A, $28, $73, $CD, $28, $0A] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$73, $CD] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0A, $CD, $0A, $CD] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$A0, $73, $55, $0A] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0A, $28, $73, $CD, $28, $0A] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$73, $CD] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0A, $CD, $0A, $CD] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$A0, $CD, $73, $CD] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$AF, $CD, $AF, $AF] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0A, $CD, $0A, $0A, $28, $CD, $28, $28] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$AF, $CD, $AF, $AF] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$46, $CD, $46, $46, $64, $CD, $64, $64, $73, $CD, $73, $73] }
  emit SpcNotes, { events = [$46, $CD, $46, $46] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0A, $28, $73, $CD, $28, $0A] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$73, $CD] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0A, $CD, $0A, $CD] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$A0, $73, $55, $0A] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0A, $28, $73, $CD, $28, $0A] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$73, $CD] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0A, $CD, $0A, $CD] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$A0, $CD, $73] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0A] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$73, $91, $AF] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0A, $28, $CD] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$73, $CD] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$73, $CD, $28, $CD] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$AF, $CD, $73, $CD] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$91, $CD] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$91, $CD] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$73, $CD] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$73, $CD] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$91] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$28, $46, $91] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$19] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$91, $46] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$91] }
  emit SpcJump, { target = (Song_HappeningsOnAMoonlightNight_Channel4 & $FFFF) }

Song_HappeningsOnAMoonlightNight_Channel5:
  emit SpcPan, { pan = $46 }
  emit SpcChannelVolume, { volume = $78 }
  emit SpcInstrument, { slot = $24 }
  emit SpcPitchModulationOn
  emit SpcNotes, { events = [$C3, $C3, $C3, $C3] }
  emit SpcOctave, { octave = $05 }
  emit SpcNotes, { events = [$55, $73] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0A, $CD] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$73, $55, $0A, $CD, $55, $CD, $55, $CD, $37, $0A] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$A0, $55] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$55, $73] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0A, $CD] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$73, $55, $0A, $CD, $55, $CD, $55, $CD, $37, $CD, $0A, $CD] }
  emit SpcNotes, { events = [$C3, $C3, $55, $73] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0A, $CD] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$73, $55, $0A, $CD, $55, $CD, $55, $CD, $37, $0A] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$A0, $55] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$55, $73] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0A, $CD] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$73, $55, $0A, $CD, $55, $CD, $55, $CD, $37, $CD, $0A, $37] }
  emit SpcNotes, { events = [$C3, $CB, $46, $CA, $46, $C5, $CD] }
  emit SpcJump, { target = (Song_HappeningsOnAMoonlightNight_Channel5 & $FFFF) }

Song_HappeningsOnAMoonlightNight_Channel6:
  emit SpcPan, { pan = $70 }
  emit SpcChannelVolume, { volume = $50 }
  emit SpcInstrument, { slot = $25 }
  emit SpcPitchModulationOn
  emit SpcVibrato, { parameters = [$03, $0E, $C5] }
  emit SpcNotes, { events = [$C3, $C3, $C3, $C3, $C3, $C3] }
  emit SpcOctave, { octave = $06 }
  emit SpcNotes, { events = [$46, $91, $AF] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0A, $26, $08] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$AD, $71, $44, $71, $8F, $73, $64, $71, $62, $44, $62, $26] }
  emit SpcNotes, { events = [$44, $C3, $C3, $AF] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0A, $26, $71, $28, $0A, $26, $08] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$AD, $71, $8F] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$44, $26] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$AD] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$19, $28, $19] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$91] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$8C] }
  emit SpcJump, { target = (Song_HappeningsOnAMoonlightNight_Channel6 & $FFFF) }

Song_HappeningsOnAMoonlightNight_Channel7:
  emit SpcPan, { pan = $90 }
  emit SpcChannelVolume, { volume = $46 }
  emit SpcInstrument, { slot = $26 }
  emit SpcPitchModulationOn
  emit SpcADSRAttack, { value = $0B }
  emit SpcADSRSustainRate, { value = $0D }
  emit SpcNotes, { events = [$C3, $C3, $C3, $C3, $C3, $C3] }
  emit SpcOctave, { octave = $04 }
  emit SpcNotes, { events = [$AA] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$05, $28, $0A, $28, $46, $28, $0A] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$91, $AF] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$41, $5F, $73, $64, $73, $91, $73, $64, $46, $0A, $C3, $C3] }
  emit SpcNotes, { events = [$28, $28, $26, $73, $64, $73, $91, $AF, $91, $AF] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0A, $28, $0A] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$AF, $73, $8F, $8F, $71, $71, $91] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$28, $19] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$AF, $8F, $CD, $CD] }
  emit SpcJump, { target = (Song_HappeningsOnAMoonlightNight_Channel7 & $FFFF) }

Song_HappeningsOnAMoonlightNight_End:
