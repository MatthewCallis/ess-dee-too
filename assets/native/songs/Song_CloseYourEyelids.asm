; SONG-07 - Close Your Eyelids / I Closed My Eyes.
  emit SpcSongHeader, {
    payload_bytes = Song_CloseYourEyelids_End - Song_CloseYourEyelids - 2,
    pointer_origin = (Song_CloseYourEyelids_Channel1 & $FFFF),
    channel_starts = [
      (Song_CloseYourEyelids_Channel1 & $FFFF), (Song_CloseYourEyelids_Channel2 & $FFFF),
      (Song_CloseYourEyelids_Channel3 & $FFFF), (Song_CloseYourEyelids_Channel4 & $FFFF),
      (Song_CloseYourEyelids_Channel5 & $FFFF), (Song_CloseYourEyelids_Channel6 & $FFFF),
      (Song_CloseYourEyelids_Channel7 & $FFFF), (Song_CloseYourEyelids_Channel8 & $FFFF)
    ],
    channel_end = (Song_CloseYourEyelids_End & $FFFF)
  }

Song_CloseYourEyelids_Channel1:
  emit SpcGlobalVolume, { volume = $64 }

Song_CloseYourEyelids_Phrase01:
  emit SpcTempo, { tempo = $50 }
  emit SpcPan, { pan = $40 }
  emit SpcChannelVolume, { volume = $50 }
  emit SpcInstrument, { slot = $20 }
  emit SpcPitchModulationOn
  emit SpcPitchSlide, { parameters = [$DC, $DC] }
  emit SpcOctave, { octave = $04 }
  emit SpcNotes, { events = [$4B, $4D, $6D, $71, $87, $4B, $4D, $6D, $71, $87] }
  emit SpcJump, { target = (Song_CloseYourEyelids_Phrase01 & $FFFF) }

Song_CloseYourEyelids_Channel2:
  emit SpcPan, { pan = $50 }
  emit SpcChannelVolume, { volume = $50 }
  emit SpcInstrument, { slot = $20 }
  emit SpcPitchModulationOn
  emit SpcPitchSlide, { parameters = [$DC, $DC] }
  emit SpcNotes, { events = [$CB] }
  emit SpcOctave, { octave = $05 }
  emit SpcNotes, { events = [$01, $BC, $CB, $04, $AA] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$AA, $CB] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$3D, $44, $CB, $01, $BC, $CB, $04, $AA] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$AA, $CB] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$3D, $44] }
  emit SpcJump, { target = (Song_CloseYourEyelids_Channel2 & $FFFF) }

Song_CloseYourEyelids_Channel3:
  emit SpcPan, { pan = $60 }
  emit SpcChannelVolume, { volume = $50 }
  emit SpcInstrument, { slot = $20 }
  emit SpcPitchModulationOn
  emit SpcPitchSlide, { parameters = [$DC, $DC] }
  emit SpcNotes, { events = [$C7] }
  emit SpcOctave, { octave = $05 }
  emit SpcNotes, { events = [$71, $8B] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$08, $C7] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$8F, $CB, $6D, $C7] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$44, $26, $13, $C7] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$71, $8B] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$08, $C7] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$8F, $CB, $6D, $C7] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$44, $26, $13] }
  emit SpcJump, { target = (Song_CloseYourEyelids_Channel3 & $FFFF) }

Song_CloseYourEyelids_Channel4:
  emit SpcPan, { pan = $70 }
  emit SpcChannelVolume, { volume = $50 }
  emit SpcInstrument, { slot = $20 }
  emit SpcPitchModulationOn
  emit SpcPitchSlide, { parameters = [$DC, $DC] }
  emit SpcNotes, { events = [$C8] }
  emit SpcOctave, { octave = $05 }
  emit SpcNotes, { events = [$4C, $C8, $50, $20, $C8, $89, $8C, $C8, $4C, $C8, $50, $20] }
  emit SpcNotes, { events = [$C8, $89, $8C] }
  emit SpcJump, { target = (Song_CloseYourEyelids_Channel4 & $FFFF) }

Song_CloseYourEyelids_Channel5:
  emit SpcPan, { pan = $90 }
  emit SpcChannelVolume, { volume = $50 }
  emit SpcInstrument, { slot = $20 }
  emit SpcPitchModulationOn
  emit SpcPitchSlide, { parameters = [$DC, $DC] }
  emit SpcOctave, { octave = $06 }
  emit SpcNotes, { events = [$89, $3E, $B5, $23, $B4, $89, $3E, $B5, $23, $B4] }
  emit SpcJump, { target = (Song_CloseYourEyelids_Channel5 & $FFFF) }

Song_CloseYourEyelids_Channel6:
  emit SpcPan, { pan = $A0 }
  emit SpcChannelVolume, { volume = $50 }
  emit SpcInstrument, { slot = $20 }
  emit SpcPitchModulationOn
  emit SpcPitchSlide, { parameters = [$DC, $DC] }
  emit SpcNotes, { events = [$CB] }
  emit SpcOctave, { octave = $06 }
  emit SpcNotes, { events = [$01] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$8F, $B5, $BC] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$53, $B4, $CB, $01] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$8F, $B4, $87] }
  emit SpcJump, { target = (Song_CloseYourEyelids_Channel6 & $FFFF) }

Song_CloseYourEyelids_Channel7:
  emit SpcPan, { pan = $B0 }
  emit SpcChannelVolume, { volume = $50 }
  emit SpcInstrument, { slot = $20 }
  emit SpcPitchModulationOn
  emit SpcPitchSlide, { parameters = [$DC, $DC] }
  emit SpcNotes, { events = [$C8] }
  emit SpcOctave, { octave = $06 }
  emit SpcNotes, { events = [$1F] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$A7, $A7] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$3C, $C8, $1F] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$A7, $A9, $AD, $B4] }
  emit SpcJump, { target = (Song_CloseYourEyelids_Channel7 & $FFFF) }

Song_CloseYourEyelids_Channel8:
  emit SpcPan, { pan = $C0 }
  emit SpcChannelVolume, { volume = $50 }
  emit SpcInstrument, { slot = $20 }
  emit SpcPitchModulationOn
  emit SpcPitchSlide, { parameters = [$DC, $DC] }
  emit SpcNotes, { events = [$C7] }
  emit SpcOctave, { octave = $06 }
  emit SpcNotes, { events = [$6B, $BC, $B9, $04, $04, $B4, $C7, $6B, $BC, $B9, $04, $04] }
  emit SpcNotes, { events = [$B4] }
  emit SpcJump, { target = (Song_CloseYourEyelids_Channel8 & $FFFF) }

Song_CloseYourEyelids_End:
