; SONG-19 - Cannon Travel Launch.
  emit SpcSongHeader, {
    payload_bytes = Song_CannonTravelLaunch_End - Song_CannonTravelLaunch - 2,
    pointer_origin = (Song_CannonTravelLaunch_Channel1 & $FFFF),
    channel_starts = [
      (Song_CannonTravelLaunch_Channel1 & $FFFF), (Song_CannonTravelLaunch_Channel2 & $FFFF),
      (Song_CannonTravelLaunch_Channel3 & $FFFF), (Song_CannonTravelLaunch_Channel4 & $FFFF),
      (Song_CannonTravelLaunch_Channel5 & $FFFF), (Song_CannonTravelLaunch_Channel6 & $FFFF),
      (Song_CannonTravelLaunch_Channel7 & $FFFF), (Song_CannonTravelLaunch_Channel8 & $FFFF)
    ],
    channel_end = (Song_CannonTravelLaunch_End & $FFFF)
  }

Song_CannonTravelLaunch_Channel1:
  emit SpcGlobalVolume, { volume = $D2 }
  emit SpcTempo, { tempo = $78 }
  emit SpcPan, { pan = $80 }
  emit SpcChannelVolume, { volume = $DC }
  emit SpcInstrument, { slot = $20 }
  emit SpcPitchModulationOn
  emit SpcADSRSustainRate, { value = $0A }
  emit SpcOctave, { octave = $04 }
  emit SpcNotes, { events = [$00, $B4, $B4, $B4] }
  emit SpcChannelEnd

Song_CannonTravelLaunch_Channel2:
  emit SpcPan, { pan = $80 }
  emit SpcChannelVolume, { volume = $E6 }
  emit SpcInstrument, { slot = $20 }
  emit SpcNoteGateParameter, { value = $FD }
  emit SpcPitchModulationOn
  emit SpcEchoOn
  emit SpcADSRSustainRate, { value = $0A }
  emit SpcOctave, { octave = $04 }
  emit SpcNotes, { events = [$00, $B4, $B4, $B4] }
  emit SpcChannelEnd

Song_CannonTravelLaunch_Channel3:
  emit SpcPan, { pan = $80 }
  emit SpcChannelVolume, { volume = $F0 }
  emit SpcInstrument, { slot = $20 }
  emit SpcPitchModulationOn
  emit SpcEchoOn
  emit SpcADSRSustainRate, { value = $0A }
  emit SpcOctave, { octave = $03 }
  emit SpcNotes, { events = [$00, $B4, $B4, $B4] }
  emit SpcChannelEnd

Song_CannonTravelLaunch_Channel4:
  emit SpcPan, { pan = $80 }
  emit SpcChannelVolume, { volume = $FF }
  emit SpcInstrument, { slot = $20 }
  emit SpcPitchModulationOn
  emit SpcEchoOn
  emit SpcADSRSustainRate, { value = $0A }
  emit SpcOctave, { octave = $02 }
  emit SpcNotes, { events = [$00, $B4, $B4, $B4] }
  emit SpcChannelEnd

Song_CannonTravelLaunch_Channel5:
  emit SpcPan, { pan = $80 }
  emit SpcChannelVolume, { volume = $FF }
  emit SpcInstrument, { slot = $21 }
  emit SpcPitchModulationOn
  emit SpcADSRSustainRate, { value = $04 }
  emit SpcOctave, { octave = $04 }
  emit SpcNotes, { events = [$00, $B4, $B4, $B4] }
  emit SpcChannelEnd

Song_CannonTravelLaunch_Channel6:
  emit SpcPan, { pan = $80 }
  emit SpcChannelVolume, { volume = $FF }
  emit SpcInstrument, { slot = $21 }
  emit SpcPitchModulationOn
  emit SpcADSRSustainRate, { value = $04 }
  emit SpcOctave, { octave = $03 }
  emit SpcNotes, { events = [$00, $B4, $B4, $B4] }
  emit SpcChannelEnd

Song_CannonTravelLaunch_Channel7:
  emit SpcPan, { pan = $80 }
  emit SpcChannelVolume, { volume = $B4 }
  emit SpcInstrument, { slot = $22 }
  emit SpcPitchModulationOn
  emit SpcADSRAttack, { value = $05 }
  emit SpcADSRSustainRate, { value = $08 }
  emit SpcOctave, { octave = $02 }
  emit SpcNotes, { events = [$00, $B4, $B4, $B4, $B4] }
  emit SpcChannelEnd

Song_CannonTravelLaunch_Channel8:
  emit SpcNotes, { events = [$C3] }
  emit SpcChannelEnd

Song_CannonTravelLaunch_End:
