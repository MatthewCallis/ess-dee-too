; SONG-18 - Boss Defeated.
  emit SpcSongHeader, {
    payload_bytes = Song_BossDefeated_End - Song_BossDefeated - 2,
    pointer_origin = (Song_BossDefeated_Channel1 & $FFFF),
    channel_starts = [
      (Song_BossDefeated_Channel1 & $FFFF), (Song_BossDefeated_Channel2 & $FFFF),
      (Song_BossDefeated_Channel3 & $FFFF), (Song_BossDefeated_Channel4 & $FFFF),
      (Song_BossDefeated_Channel5 & $FFFF), (Song_BossDefeated_Channel6 & $FFFF),
      (Song_BossDefeated_Channel7 & $FFFF), (Song_BossDefeated_Channel8 & $FFFF)
    ],
    channel_end = (Song_BossDefeated_End & $FFFF)
  }

Song_BossDefeated_Channel1:
  emit SpcGlobalVolume, { volume = $A0 }
  emit SpcTempo, { tempo = $64 }
  emit SpcPan, { pan = $01 }
  emit SpcChannelVolume, { volume = $C8 }
  emit SpcInstrument, { slot = $20 }
  emit SpcPitchModulationOn
  emit SpcADSRAttack, { value = $00 }
  emit SpcOctave, { octave = $07 }
  emit SpcNotes, { events = [$87] }
  emit SpcVibrato, { parameters = [$14, $04, $F1] }
  emit SpcDelayedPitchParameter, { parameters = [$FF, $B7] }
  emit SpcADSRAttack, { value = $0A }
  emit SpcADSRSustainRate, { value = $08 }
  emit SpcNotes, { events = [$87, $B4, $B4, $B4, $B6] }
  emit SpcChannelEnd

Song_BossDefeated_Channel2:
  emit SpcPan, { pan = $FF }
  emit SpcChannelVolume, { volume = $C8 }
  emit SpcInstrument, { slot = $20 }
  emit SpcPitchModulationOn
  emit SpcADSRAttack, { value = $00 }
  emit SpcOctave, { octave = $07 }
  emit SpcNoteGateParameter, { value = $FD }
  emit SpcNotes, { events = [$87] }
  emit SpcVibrato, { parameters = [$14, $03, $F1] }
  emit SpcDelayedPitchParameter, { parameters = [$FF, $B7] }
  emit SpcNoteGateParameter, { value = $FC }
  emit SpcADSRAttack, { value = $0A }
  emit SpcADSRSustainRate, { value = $08 }
  emit SpcNotes, { events = [$87, $B4, $B4, $B4, $B6] }
  emit SpcChannelEnd

Song_BossDefeated_Channel3:
  emit SpcPan, { pan = $E3 }
  emit SpcChannelVolume, { volume = $C8 }
  emit SpcInstrument, { slot = $21 }
  emit SpcPitchModulationOn
  emit SpcADSRAttack, { value = $00 }
  emit SpcOctave, { octave = $08 }
  emit SpcNotes, { events = [$69] }
  emit SpcInstrument, { slot = $22 }
  emit SpcADSRAttack, { value = $0A }
  emit SpcADSRSustainRate, { value = $0A }
  emit SpcOctave, { octave = $03 }
  emit SpcNotes, { events = [$C3, $C8, $87, $B4] }
  emit SpcChannelEnd

Song_BossDefeated_Channel4:
  emit SpcPan, { pan = $20 }
  emit SpcChannelVolume, { volume = $C8 }
  emit SpcInstrument, { slot = $21 }
  emit SpcPitchModulationOn
  emit SpcADSRAttack, { value = $00 }
  emit SpcOctave, { octave = $08 }
  emit SpcNoteGateParameter, { value = $FD }
  emit SpcNotes, { events = [$69] }
  emit SpcInstrument, { slot = $22 }
  emit SpcADSRAttack, { value = $0A }
  emit SpcADSRSustainRate, { value = $0A }
  emit SpcOctave, { octave = $03 }
  emit SpcNotes, { events = [$C3, $C8, $87, $B4] }
  emit SpcChannelEnd

Song_BossDefeated_Channel5:
  emit SpcNotes, { events = [$C3] }
  emit SpcPan, { pan = $80 }
  emit SpcChannelVolume, { volume = $FF }
  emit SpcInstrument, { slot = $23 }
  emit SpcPitchModulationOn
  emit SpcADSRAttack, { value = $05 }
  emit SpcADSRSustainRate, { value = $09 }
  emit SpcOctave, { octave = $02 }
  emit SpcNotes, { events = [$5A, $B4, $B4, $B4] }
  emit SpcChannelEnd

Song_BossDefeated_Channel6:
  emit SpcNotes, { events = [$C3] }
  emit SpcPan, { pan = $80 }
  emit SpcChannelVolume, { volume = $FF }
  emit SpcInstrument, { slot = $23 }
  emit SpcPitchModulationOn
  emit SpcNoteGateParameter, { value = $FE }
  emit SpcADSRAttack, { value = $05 }
  emit SpcADSRSustainRate, { value = $09 }
  emit SpcOctave, { octave = $02 }
  emit SpcNotes, { events = [$5A, $B4, $B4, $B4] }
  emit SpcChannelEnd

Song_BossDefeated_Channel7:
  emit SpcNotes, { events = [$C3] }
  emit SpcChannelEnd

Song_BossDefeated_Channel8:
  emit SpcNotes, { events = [$C3] }
  emit SpcChannelEnd

Song_BossDefeated_End:
