; SONG-3A - The Wings No Longer Beat / Now Flightless Wings.
  emit SpcSongHeader, {
    payload_bytes = Song_TheWingsNoLongerBeat_End - Song_TheWingsNoLongerBeat - 2,
    pointer_origin = (Song_TheWingsNoLongerBeat_Channel1 & $FFFF),
    channel_starts = [
      (Song_TheWingsNoLongerBeat_Channel1 & $FFFF), (Song_TheWingsNoLongerBeat_Channel2 & $FFFF),
      (Song_TheWingsNoLongerBeat_Channel3 & $FFFF), (Song_TheWingsNoLongerBeat_Channel4 & $FFFF),
      (Song_TheWingsNoLongerBeat_Channel5 & $FFFF), (Song_TheWingsNoLongerBeat_Channel6 & $FFFF),
      (Song_TheWingsNoLongerBeat_Channel7 & $FFFF), (Song_TheWingsNoLongerBeat_Channel8 & $FFFF)
    ],
    channel_end = (Song_TheWingsNoLongerBeat_End & $FFFF)
  }

Song_TheWingsNoLongerBeat_Channel1:
  emit SpcTempo, { tempo = $69 }
  emit SpcGlobalVolume, { volume = $AA }
  emit SpcPan, { pan = $80 }
  emit SpcChannelVolume, { volume = $8C }
  emit SpcInstrument, { slot = $20 }
  emit SpcPitchModulationOn
  emit SpcADSRSustainRate, { value = $06 }
  emit SpcOctave, { octave = $06 }
  emit SpcNotes, { events = [$02] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$98] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$02] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$9B] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$32, $02] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$98, $7A, $98, $96, $B4, $B4, $C3] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$00] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$98] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$11, $02, $4D, $2F] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$7A, $96, $B4, $B4, $B4, $C3, $C3, $C3, $C3, $C3, $C3] }
  emit SpcTempo, { tempo = $64 }
  emit SpcNotes, { events = [$C5] }
  emit SpcOctaveIncrement
  emit SpcTempo, { tempo = $5D }
  emit SpcNotes, { events = [$02, $B4, $B4] }
  emit SpcTempo, { tempo = $69 }
  emit SpcLoopStart, { count = $0F }
  emit SpcNotes, { events = [$C3] }
  emit SpcLoopEnd

Song_TheWingsNoLongerBeat_Phrase01:
  emit SpcPan, { pan = $60 }
  emit SpcChannelVolume, { volume = $4B }
  emit SpcInstrument, { slot = $22 }
  emit SpcADSRSustainRate, { value = $07 }
  emit SpcOctave, { octave = $04 }
  emit SpcNotes, { events = [$7A] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$2F, $4C] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$9E, $80, $98] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$32, $14, $05] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$80, $9E] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$08] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$9E, $80, $71, $7A] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$2F, $4C, $23] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$98] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$2F, $08, $17, $35, $53, $17, $08] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$9B] }
  emit SpcJump, { target = (Song_TheWingsNoLongerBeat_Phrase01 & $FFFF) }

Song_TheWingsNoLongerBeat_Channel2:
  emit SpcPan, { pan = $80 }
  emit SpcChannelVolume, { volume = $8C }
  emit SpcInstrument, { slot = $20 }
  emit SpcPitchModulationOn
  emit SpcADSRSustainRate, { value = $06 }
  emit SpcOctave, { octave = $05 }
  emit SpcNotes, { events = [$78, $B4, $B4, $C3, $78, $6B, $4D, $6B, $7A, $98, $6B, $78] }
  emit SpcNotes, { events = [$B4, $B4, $B6, $C5, $C3, $6B, $4D, $69, $B4, $C3, $C3, $C3] }
  emit SpcNotes, { events = [$C5] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$7A, $C3, $6B, $4D, $2D, $B4, $B4] }
  emit SpcLoopStart, { count = $0F }
  emit SpcNotes, { events = [$C3] }
  emit SpcLoopEnd

Song_TheWingsNoLongerBeat_Phrase02:
  emit SpcPan, { pan = $70 }
  emit SpcChannelVolume, { volume = $4B }
  emit SpcInstrument, { slot = $22 }
  emit SpcADSRSustainRate, { value = $07 }
  emit SpcOctave, { octave = $04 }
  emit SpcNotes, { events = [$2F] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$05] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$7D] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$11, $BC, $08] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$80, $53, $6B] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$14] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$6E, $50, $53, $71, $80, $71, $53, $35, $2F] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$05] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$7D] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$14, $17, $08] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$9B, $7D, $32, $6E, $50, $6E, $53, $80, $9E] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$08] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$9E, $80, $6E] }
  emit SpcJump, { target = (Song_TheWingsNoLongerBeat_Phrase02 & $FFFF) }

Song_TheWingsNoLongerBeat_Channel3:
  emit SpcPan, { pan = $80 }
  emit SpcChannelVolume, { volume = $8C }
  emit SpcInstrument, { slot = $20 }
  emit SpcPitchModulationOn
  emit SpcADSRSustainRate, { value = $06 }
  emit SpcOctave, { octave = $05 }
  emit SpcNotes, { events = [$4B, $B4, $B4, $B4, $2D, $B4, $B4, $B4, $4B, $B4, $B4, $B4] }
  emit SpcNotes, { events = [$2D, $B4, $B4, $B4, $C3, $C3, $C3] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$5A, $78, $B4, $B4, $B4, $B4] }
  emit SpcLoopStart, { count = $07 }
  emit SpcNotes, { events = [$C3] }
  emit SpcLoopEnd

Song_TheWingsNoLongerBeat_Phrase03:
  emit SpcPan, { pan = $80 }
  emit SpcChannelVolume, { volume = $3C }
  emit SpcInstrument, { slot = $21 }
  emit SpcADSRSustainLevel, { value = $07 }
  emit SpcVibrato, { parameters = [$01, $10, $C3] }
  emit SpcOctave, { octave = $05 }
  emit SpcNotes, { events = [$35] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$9E] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$08, $17, $35, $08] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$7D, $50, $7D] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$50, $14, $2F] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$98] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$08, $17, $32] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$9B, $53, $71, $80, $9E] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$08, $17, $35, $08] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$7D, $50, $7D] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$53, $80] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$26, $53, $2F] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$98, $50, $17, $08] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$9B, $32] }
  emit SpcJump, { target = (Song_TheWingsNoLongerBeat_Phrase03 & $FFFF) }

Song_TheWingsNoLongerBeat_Channel4:
  emit SpcPan, { pan = $80 }
  emit SpcChannelVolume, { volume = $8C }
  emit SpcInstrument, { slot = $20 }
  emit SpcPitchModulationOn
  emit SpcADSRSustainRate, { value = $06 }
  emit SpcOctave, { octave = $05 }
  emit SpcNotes, { events = [$0F, $B4, $B4, $B4, $00, $B4, $B4, $B4, $0F, $B4, $B4, $B4] }
  emit SpcNotes, { events = [$00, $B4, $B4, $B4, $C3, $C3, $C5] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$11, $B4] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$96, $B4, $B4] }
  emit SpcTempo, { tempo = $57 }
  emit SpcNotes, { events = [$96, $B4] }
  emit SpcLoopStart, { count = $07 }
  emit SpcNotes, { events = [$C3] }
  emit SpcLoopEnd

Song_TheWingsNoLongerBeat_Phrase04:
  emit SpcPan, { pan = $98 }
  emit SpcChannelVolume, { volume = $33 }
  emit SpcInstrument, { slot = $21 }
  emit SpcADSRSustainLevel, { value = $05 }
  emit SpcVibrato, { parameters = [$01, $10, $C3] }
  emit SpcOctave, { octave = $07 }
  emit SpcNotes, { events = [$32, $08, $17, $32, $05] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$98] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$4D, $2F] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$98] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$08, $17, $08] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$9E, $80, $71, $53, $71, $7D] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$08, $17, $32, $05] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$98] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$4D, $2F] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$98, $7D] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$17, $35, $08] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$9E, $53, $71] }
  emit SpcJump, { target = (Song_TheWingsNoLongerBeat_Phrase04 & $FFFF) }

Song_TheWingsNoLongerBeat_Channel5:
  emit SpcPan, { pan = $80 }
  emit SpcChannelVolume, { volume = $8C }
  emit SpcInstrument, { slot = $20 }
  emit SpcPitchModulationOn
  emit SpcADSRSustainRate, { value = $06 }
  emit SpcOctave, { octave = $04 }
  emit SpcNotes, { events = [$5A, $B4, $B4, $B4, $4B, $B4, $B4, $B4, $5A, $B4, $B4, $B4] }
  emit SpcNotes, { events = [$4B, $B4, $B4, $B4] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$78] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0F] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$78, $B4, $4B, $B4, $69, $B6] }
  emit SpcTempo, { tempo = $53 }
  emit SpcNotes, { events = [$6B, $B4] }

Song_TheWingsNoLongerBeat_Phrase05:
  emit SpcPan, { pan = $90 }
  emit SpcChannelVolume, { volume = $3C }
  emit SpcInstrument, { slot = $21 }
  emit SpcADSRSustainLevel, { value = $06 }
  emit SpcVibrato, { parameters = [$01, $10, $C3] }
  emit SpcOctave, { octave = $06 }
  emit SpcNotes, { events = [$08] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$35, $80] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$17, $08] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$80, $32, $14, $32] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$14, $05] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$98, $6B, $7A, $4D] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$08] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$35, $80] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$17, $08] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$80, $32, $14, $32] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$14, $05] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$98, $6B, $7A, $80, $71, $53, $71] }
  emit SpcJump, { target = (Song_TheWingsNoLongerBeat_Phrase05 & $FFFF) }

Song_TheWingsNoLongerBeat_Channel6:
  emit SpcPan, { pan = $80 }
  emit SpcChannelVolume, { volume = $8C }
  emit SpcInstrument, { slot = $20 }
  emit SpcPitchModulationOn
  emit SpcADSRSustainRate, { value = $06 }
  emit SpcNotes, { events = [$C3, $C3, $C3, $C3, $C3, $C3, $C3, $C3, $C3, $C3, $C3, $C3] }
  emit SpcNotes, { events = [$C3, $C3, $C3, $C3] }
  emit SpcOctave, { octave = $05 }
  emit SpcNotes, { events = [$1E, $B4, $0F, $2F, $5C, $2D, $B4, $0F, $B4, $B4] }

Song_TheWingsNoLongerBeat_Phrase06:
  emit SpcPan, { pan = $88 }
  emit SpcChannelVolume, { volume = $3C }
  emit SpcInstrument, { slot = $21 }
  emit SpcADSRSustainLevel, { value = $06 }
  emit SpcVibrato, { parameters = [$01, $10, $C3] }
  emit SpcOctave, { octave = $05 }
  emit SpcNotes, { events = [$80, $08, $35, $9E, $80, $35, $05] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$9B] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$05, $9B, $7D, $6B, $2F, $4D, $20, $80, $08, $35, $9E, $80] }
  emit SpcNotes, { events = [$35, $05] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$9B] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$05, $9B, $7D, $6B, $2F, $2F, $53, $35] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$6E] }
  emit SpcJump, { target = (Song_TheWingsNoLongerBeat_Phrase06 & $FFFF) }

Song_TheWingsNoLongerBeat_Channel7:
  emit SpcPan, { pan = $80 }
  emit SpcChannelVolume, { volume = $8C }
  emit SpcInstrument, { slot = $20 }
  emit SpcPitchModulationOn
  emit SpcADSRSustainRate, { value = $06 }
  emit SpcNotes, { events = [$C3, $C3, $C3, $C3, $C3, $C3, $C3, $C3, $C3, $C3, $C3, $C3] }
  emit SpcNotes, { events = [$C3, $C3, $C3, $C3] }
  emit SpcOctave, { octave = $04 }
  emit SpcNotes, { events = [$A5, $B4, $B4, $B4, $96, $B4, $96, $B4, $B4] }

Song_TheWingsNoLongerBeat_Phrase07:
  emit SpcNotes, { events = [$C3, $C3, $C3, $C3, $C3, $C3, $C3, $C4, $C8] }
  emit SpcJump, { target = (Song_TheWingsNoLongerBeat_Phrase07 & $FFFF) }

Song_TheWingsNoLongerBeat_Channel8:
  emit SpcPan, { pan = $80 }
  emit SpcChannelVolume, { volume = $8C }
  emit SpcInstrument, { slot = $20 }
  emit SpcPitchModulationOn
  emit SpcADSRSustainRate, { value = $06 }
  emit SpcNotes, { events = [$C3, $C3, $C3, $C3, $C3, $C3, $C3, $C3, $C3, $C3, $C3, $C3] }
  emit SpcNotes, { events = [$C3, $C3, $C3, $C3] }
  emit SpcOctave, { octave = $04 }
  emit SpcNotes, { events = [$3C, $B4, $B4, $B4, $2D, $B4, $2D, $B4, $B4] }

Song_TheWingsNoLongerBeat_Phrase08:
  emit SpcNotes, { events = [$C3, $C3, $C3, $C3, $C3, $C3, $C3, $C4, $C8] }
  emit SpcJump, { target = (Song_TheWingsNoLongerBeat_Phrase08 & $FFFF) }

Song_TheWingsNoLongerBeat_End:
