; SONG-02 - Star of Darkness / The Dark Star.
  emit SpcSongHeader, {
    payload_bytes = Song_StarOfDarkness_End - Song_StarOfDarkness - 2,
    pointer_origin = (Song_StarOfDarkness_Channel1 & $FFFF),
    channel_starts = [
      (Song_StarOfDarkness_Channel1 & $FFFF), (Song_StarOfDarkness_Channel2 & $FFFF),
      (Song_StarOfDarkness_Channel3 & $FFFF), (Song_StarOfDarkness_Channel4 & $FFFF),
      (Song_StarOfDarkness_Channel5 & $FFFF), (Song_StarOfDarkness_Channel6 & $FFFF),
      (Song_StarOfDarkness_Channel7 & $FFFF), (Song_StarOfDarkness_Channel8 & $FFFF)
    ],
    channel_end = (Song_StarOfDarkness_End & $FFFF)
  }

Song_StarOfDarkness_Channel1:
  emit SpcTempo, { tempo = $96 }
  emit SpcGlobalVolume, { volume = $7D }
  emit SpcFF88Parameter, { value = $24 }
  emit SpcPan, { pan = $40 }
  emit SpcChannelVolume, { volume = $5A }
  emit SpcInstrument, { slot = $20 }
  emit SpcPitchModulationOn
  emit SpcNotes, { events = [$D0, $C3] }
  emit SpcOctave, { octave = $04 }
  emit SpcNotes, { events = [$3C, $4B, $69, $87, $96] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$00, $1E, $C3, $3C, $4B, $69, $87, $96] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$00, $1E] }

Song_StarOfDarkness_Phrase01:
  emit SpcInstrument, { slot = $20 }
  emit SpcOctave, { octave = $06 }
  emit SpcChannelVolume, { volume = $78 }
  emit SpcNotes, { events = [$C5, $20, $3E, $20, $C5, $02, $1E, $C5, $02, $23, $50, $41] }
  emit SpcNotes, { events = [$23, $C5, $02, $1E, $C5, $20, $3E, $20, $C5, $02, $1E, $C5] }
  emit SpcNotes, { events = [$02, $23, $50, $41, $23, $C5, $02, $1E] }
  emit SpcADSRAttack, { value = $05 }
  emit SpcChannelVolume, { volume = $50 }
  emit SpcNotes, { events = [$69, $4B, $69, $1E, $3E, $4D, $69, $1E, $02, $20, $69, $4B] }
  emit SpcNotes, { events = [$69, $1E, $3E, $4D, $69, $1E, $02, $20, $3C, $B4, $B4, $B4] }
  emit SpcJump, { target = (Song_StarOfDarkness_Phrase01 & $FFFF) }

Song_StarOfDarkness_Channel2:
  emit SpcPan, { pan = $4A }
  emit SpcChannelVolume, { volume = $50 }
  emit SpcInstrument, { slot = $20 }
  emit SpcPitchModulationOn
  emit SpcNotes, { events = [$D0] }
  emit SpcOctave, { octave = $04 }
  emit SpcNotes, { events = [$1E, $B4, $B4, $B4, $B4, $B4, $B4, $B4] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$1E, $B4, $B4, $B4, $B4, $B4, $B4, $B4] }

Song_StarOfDarkness_Phrase02:
  emit SpcInstrument, { slot = $20 }
  emit SpcOctave, { octave = $05 }
  emit SpcChannelVolume, { volume = $73 }
  emit SpcNotes, { events = [$87, $87, $87, $87, $87, $87, $87, $87, $87, $87, $87, $87] }
  emit SpcNotes, { events = [$87, $87, $87, $87] }
  emit SpcChannelVolume, { volume = $55 }
  emit SpcADSRAttack, { value = $05 }
  emit SpcNotes, { events = [$69, $4B, $69, $1E, $3E, $4D, $69, $1E, $02, $20, $69, $4B] }
  emit SpcNotes, { events = [$69, $1E, $3E, $4D, $69, $1E, $02, $20, $3C, $B4, $B4, $B4] }
  emit SpcJump, { target = (Song_StarOfDarkness_Phrase02 & $FFFF) }

Song_StarOfDarkness_Channel3:
  emit SpcPan, { pan = $54 }
  emit SpcChannelVolume, { volume = $50 }
  emit SpcInstrument, { slot = $20 }
  emit SpcPitchModulationOn
  emit SpcNotes, { events = [$D1, $C3, $C3, $C3, $C3, $C3, $C3, $C3, $C3] }
  emit SpcOctave, { octave = $04 }
  emit SpcNotes, { events = [$1E, $B4, $B4, $B4, $B4, $B4, $B4, $B4] }

Song_StarOfDarkness_Phrase03:
  emit SpcInstrument, { slot = $20 }
  emit SpcOctave, { octave = $05 }
  emit SpcChannelVolume, { volume = $73 }
  emit SpcNotes, { events = [$1E, $3C, $4B, $3C, $1E, $3C, $4B, $69, $1E, $3C, $4B, $3C] }
  emit SpcNotes, { events = [$1E, $3C, $4B, $69] }
  emit SpcADSRAttack, { value = $05 }
  emit SpcChannelVolume, { volume = $55 }
  emit SpcNotes, { events = [$4B, $2D, $4B, $00, $20, $2F, $4B, $00] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$98] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$02, $4B, $2D, $4B, $00, $20, $2F, $4B, $00] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$98] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$02] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$A5, $B4, $B4, $B4] }
  emit SpcJump, { target = (Song_StarOfDarkness_Phrase03 & $FFFF) }

Song_StarOfDarkness_Channel4:
  emit SpcPan, { pan = $5E }
  emit SpcChannelVolume, { volume = $5A }
  emit SpcInstrument, { slot = $20 }
  emit SpcPitchModulationOn
  emit SpcNotes, { events = [$D1] }
  emit SpcOctave, { octave = $03 }
  emit SpcNotes, { events = [$1E, $B4, $B4, $B4, $B4, $B4, $B4, $B4, $1E, $B4, $B4, $B4] }
  emit SpcNotes, { events = [$B4, $B4, $B4, $B4] }

Song_StarOfDarkness_Phrase04:
  emit SpcPan, { pan = $C0 }
  emit SpcChannelVolume, { volume = $50 }
  emit SpcInstrument, { slot = $21 }
  emit SpcOctave, { octave = $04 }
  emit SpcNotes, { events = [$1E, $3C, $1E, $00, $1E, $3C, $1E, $00, $1E, $3C, $1E, $00] }
  emit SpcNotes, { events = [$1E, $3C, $1E, $00] }
  emit SpcPan, { pan = $5E }
  emit SpcChannelVolume, { volume = $55 }
  emit SpcInstrument, { slot = $20 }
  emit SpcADSRAttack, { value = $05 }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$00] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$96] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$00] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$69, $89, $98] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$00] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$69, $4D, $6B] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$00] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$96] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$00] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$69, $89, $98] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$00] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$69, $4D, $6B, $5A, $B4, $B4, $B4] }
  emit SpcJump, { target = (Song_StarOfDarkness_Phrase04 & $FFFF) }

Song_StarOfDarkness_Channel5:
  emit SpcPan, { pan = $C0 }
  emit SpcChannelVolume, { volume = $46 }
  emit SpcInstrument, { slot = $23 }
  emit SpcPitchModulationOn
  emit SpcADSRSustainRate, { value = $14 }
  emit SpcNotes, { events = [$D0] }
  emit SpcOctave, { octave = $06 }
  emit SpcNotes, { events = [$23] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$6E, $8C] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$23, $50, $41, $05] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$6E, $8C, $23, $41, $50, $71, $53, $41, $C8, $05] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$23] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$6E, $8C] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$23, $50, $41, $05, $6E, $50, $41, $05, $23, $53, $44, $23] }
  emit SpcNotes, { events = [$C5] }
  emit SpcOctaveIncrement
  emit SpcChannelVolume, { volume = $5A }
  emit SpcNotes, { events = [$23] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$6E, $8C] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$23, $50, $41, $05] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$6E, $8C, $23, $41, $50, $71, $53, $41, $C8, $05] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$23] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$6E, $8C] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$23, $50, $41, $05, $6E, $50, $41, $05, $23, $53, $44, $23] }
  emit SpcNotes, { events = [$C5] }

Song_StarOfDarkness_Phrase05:
  emit SpcPan, { pan = $B6 }
  emit SpcChannelVolume, { volume = $3C }
  emit SpcInstrument, { slot = $21 }
  emit SpcOctave, { octave = $03 }
  emit SpcNotes, { events = [$87, $69, $87, $69, $87, $69, $87, $69, $87, $69, $87, $69] }
  emit SpcNotes, { events = [$87, $69, $87, $69] }
  emit SpcPan, { pan = $C0 }
  emit SpcChannelVolume, { volume = $64 }
  emit SpcInstrument, { slot = $23 }
  emit SpcADSRSustainRate, { value = $14 }
  emit SpcOctaveIncrement
  emit SpcOctaveIncrement
  emit SpcOctaveIncrement
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$23] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$23, $6E, $8C] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$23] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$23, $6E, $8C] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$23] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$23, $6E, $8C] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$23] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$23, $6E, $8C] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$23] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$23, $6E, $8C] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$23] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$23, $6E, $8C] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$23] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$23, $6E, $8C] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$23] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$23, $6E, $8C] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$23] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$23, $6E, $8C] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$23] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$23, $6E, $8C] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$23] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$23, $6E, $8C] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$23] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$23, $6E, $8C] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$23] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$23, $6E, $8C] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$23] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$23, $6E, $8C] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$23] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$23, $6E, $8C] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$23] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$23, $6E, $8C, $AA] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$AA] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$41, $5F, $AA] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$AA] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$41, $5F, $AA] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$AA] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$41, $5F, $AA] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$AA] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$41, $5F] }
  emit SpcPitchSlideOff
  emit SpcJump, { target = (Song_StarOfDarkness_Phrase05 & $FFFF) }

Song_StarOfDarkness_Channel6:
  emit SpcPan, { pan = $A0 }
  emit SpcChannelVolume, { volume = $28 }
  emit SpcInstrument, { slot = $22 }
  emit SpcPitchModulationOn
  emit SpcVibrato, { parameters = [$0F, $11, $C4] }
  emit SpcNotes, { events = [$D0] }
  emit SpcOctave, { octave = $04 }
  emit SpcNotes, { events = [$1E, $3C, $4B, $69, $87, $96] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$00] }
  emit SpcChannelVolume, { volume = $41 }
  emit SpcNotes, { events = [$1E, $1E, $3C, $4B, $69, $87, $96] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$00, $1E] }

Song_StarOfDarkness_Phrase06:
  emit SpcChannelVolume, { volume = $50 }
  emit SpcOctave, { octave = $05 }
  emit SpcNotes, { events = [$54, $72, $54, $72, $54, $72, $54, $72, $54, $72, $54, $72] }
  emit SpcNotes, { events = [$54, $72, $54, $72, $54, $72, $54, $72, $54, $72, $54, $72] }
  emit SpcNotes, { events = [$54, $72, $54, $72, $54, $72, $54, $72, $54, $72, $54, $72] }
  emit SpcNotes, { events = [$54, $72, $54, $72, $54, $72, $54, $72, $90, $9F, $90, $72] }
  emit SpcNotes, { events = [$54, $72, $54, $72, $54, $72, $54, $72, $54, $72, $54, $72] }
  emit SpcNotes, { events = [$54, $72, $54, $72, $54, $72, $54, $72, $54, $72, $54, $72] }
  emit SpcNotes, { events = [$54, $72, $54, $72, $54, $72, $54, $72, $54, $72, $54, $72] }
  emit SpcNotes, { events = [$54, $72, $54, $72, $54, $72, $54, $45, $27, $45, $54, $72] }
  emit SpcNotes, { events = [$54, $72, $54, $72, $54, $72, $54, $72, $54, $72, $54, $72] }
  emit SpcNotes, { events = [$54, $72, $54, $72, $54, $72, $54, $72, $54, $72, $54, $72] }
  emit SpcNotes, { events = [$54, $72, $54, $72, $54, $72, $54, $72, $54, $72, $54, $72] }
  emit SpcNotes, { events = [$54, $72, $54, $72, $54, $72, $54, $72, $90, $9F, $90, $72] }
  emit SpcNotes, { events = [$54, $72, $54, $72, $54, $72, $54, $72, $54, $72, $54, $72] }
  emit SpcNotes, { events = [$54, $72, $54, $72, $54, $72, $54, $72, $54, $72, $54, $72] }
  emit SpcNotes, { events = [$54, $72, $54, $72, $54, $72, $54, $72, $54, $72, $54, $72] }
  emit SpcNotes, { events = [$54, $72, $54, $72, $54, $72, $54, $45, $27, $45, $54, $72] }
  emit SpcChannelVolume, { volume = $41 }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$87, $69, $87, $3C, $5C, $6B, $96, $87, $3E, $4D, $87, $69] }
  emit SpcNotes, { events = [$87, $3C, $5C, $6B, $96, $87, $3E, $4D, $5A, $B4, $B4, $B4] }
  emit SpcJump, { target = (Song_StarOfDarkness_Phrase06 & $FFFF) }

Song_StarOfDarkness_Channel7:
  emit SpcPan, { pan = $96 }
  emit SpcChannelVolume, { volume = $3C }
  emit SpcInstrument, { slot = $22 }
  emit SpcPitchModulationOn
  emit SpcVibrato, { parameters = [$0D, $10, $C4] }
  emit SpcNotes, { events = [$D1] }
  emit SpcOctave, { octave = $03 }
  emit SpcNotes, { events = [$87, $A5] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$00, $1E, $3C, $4B, $69] }
  emit SpcChannelVolume, { volume = $41 }
  emit SpcNotes, { events = [$87, $87, $A5] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$00, $1E, $3C, $4B, $69, $87] }
  emit SpcVibratoOff

Song_StarOfDarkness_Phrase07:
  emit SpcPan, { pan = $80 }
  emit SpcChannelVolume, { volume = $FA }
  emit SpcInstrument, { slot = $24 }
  emit SpcOctave, { octave = $05 }
  emit SpcNotes, { events = [$8F, $C7] }
  emit SpcChannelVolume, { volume = $AA }
  emit SpcNotes, { events = [$8F, $CB, $90, $90, $90, $8F, $CB, $8F, $C7, $8F, $CB, $8F] }
  emit SpcNotes, { events = [$C7, $8F, $CB, $90, $90, $90, $8F, $CB, $8F, $C7, $8F, $CB] }
  emit SpcChannelVolume, { volume = $DC }
  emit SpcNotes, { events = [$8F, $C7] }
  emit SpcChannelVolume, { volume = $AA }
  emit SpcNotes, { events = [$8F, $CB, $90, $90, $90, $8F, $CB, $8F, $C7, $8F, $CB, $8F] }
  emit SpcNotes, { events = [$C7, $8F, $CB, $90, $90, $90, $8F, $CB, $8F, $C7, $8F, $CB] }
  emit SpcChannelVolume, { volume = $DC }
  emit SpcNotes, { events = [$8F, $C7] }
  emit SpcChannelVolume, { volume = $AA }
  emit SpcNotes, { events = [$8F, $CB, $90, $90, $90, $8F, $CB, $8F, $C7, $8F, $CB, $8F] }
  emit SpcNotes, { events = [$C7, $8F, $CB, $90, $90, $90, $8F, $CB, $8F, $C7, $8F, $CB] }
  emit SpcChannelVolume, { volume = $DC }
  emit SpcNotes, { events = [$8F, $C7] }
  emit SpcChannelVolume, { volume = $AA }
  emit SpcNotes, { events = [$8F, $CB, $90, $90, $90, $8F, $CB, $8F, $C7, $8F, $CB, $8F] }
  emit SpcNotes, { events = [$C7, $8F, $CB, $90, $90, $90, $8F, $CB, $8F, $C7, $8F, $CB] }
  emit SpcNotes, { events = [$C3, $C3, $C3, $C3, $C3, $C3, $C3, $C3, $C3, $C3, $C3, $C3] }
  emit SpcNotes, { events = [$C3, $C3, $C3, $C3, $C3, $C3, $C3] }
  emit SpcChannelVolume, { volume = $A0 }
  emit SpcNotes, { events = [$90] }
  emit SpcChannelVolume, { volume = $3C }
  emit SpcNotes, { events = [$90] }
  emit SpcChannelVolume, { volume = $28 }
  emit SpcNotes, { events = [$90] }
  emit SpcChannelVolume, { volume = $3C }
  emit SpcNotes, { events = [$90] }
  emit SpcChannelVolume, { volume = $50 }
  emit SpcNotes, { events = [$90] }
  emit SpcChannelVolume, { volume = $64 }
  emit SpcNotes, { events = [$90] }
  emit SpcChannelVolume, { volume = $78 }
  emit SpcNotes, { events = [$90] }
  emit SpcChannelVolume, { volume = $8C }
  emit SpcNotes, { events = [$90] }
  emit SpcChannelVolume, { volume = $A0 }
  emit SpcNotes, { events = [$90] }
  emit SpcChannelVolume, { volume = $B4 }
  emit SpcNotes, { events = [$90] }
  emit SpcChannelVolume, { volume = $C8 }
  emit SpcNotes, { events = [$90] }
  emit SpcChannelVolume, { volume = $DC }
  emit SpcNotes, { events = [$90] }
  emit SpcJump, { target = (Song_StarOfDarkness_Phrase07 & $FFFF) }

Song_StarOfDarkness_Channel8:
  emit SpcPan, { pan = $40 }
  emit SpcChannelVolume, { volume = $F0 }
  emit SpcInstrument, { slot = $26 }
  emit SpcPitchModulationOn
  emit SpcNotes, { events = [$D1, $C3, $C3, $C3, $C3, $C3, $C3, $C3, $C3] }
  emit SpcOctave, { octave = $05 }
  emit SpcNotes, { events = [$1E, $B4, $1E, $B4, $1E, $B4, $1E] }
  emit SpcChannelVolume, { volume = $14 }
  emit SpcInstrument, { slot = $24 }
  emit SpcPan, { pan = $80 }
  emit SpcNotes, { events = [$90] }
  emit SpcChannelVolume, { volume = $1E }
  emit SpcNotes, { events = [$90] }
  emit SpcChannelVolume, { volume = $28 }
  emit SpcNotes, { events = [$90] }
  emit SpcChannelVolume, { volume = $3C }
  emit SpcNotes, { events = [$90] }
  emit SpcChannelVolume, { volume = $50 }
  emit SpcNotes, { events = [$90] }
  emit SpcChannelVolume, { volume = $64 }
  emit SpcNotes, { events = [$90] }
  emit SpcChannelVolume, { volume = $78 }
  emit SpcNotes, { events = [$90] }
  emit SpcChannelVolume, { volume = $8C }
  emit SpcNotes, { events = [$90] }
  emit SpcChannelVolume, { volume = $A0 }
  emit SpcNotes, { events = [$90] }
  emit SpcChannelVolume, { volume = $B4 }
  emit SpcNotes, { events = [$90] }
  emit SpcChannelVolume, { volume = $C8 }
  emit SpcNotes, { events = [$90] }
  emit SpcChannelVolume, { volume = $DC }
  emit SpcNotes, { events = [$90] }

Song_StarOfDarkness_Phrase08:
  emit SpcChannelVolume, { volume = $F0 }
  emit SpcInstrument, { slot = $25 }
  emit SpcADSRAttack, { value = $0E }
  emit SpcOctave, { octave = $05 }
  emit SpcNotes, { events = [$A5, $B4] }
  emit SpcChannelVolume, { volume = $E1 }
  emit SpcInstrument, { slot = $26 }
  emit SpcOctave, { octave = $04 }
  emit SpcNotes, { events = [$87, $B4] }
  emit SpcChannelVolume, { volume = $F0 }
  emit SpcInstrument, { slot = $25 }
  emit SpcADSRAttack, { value = $0E }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$A5, $B4] }
  emit SpcChannelVolume, { volume = $E1 }
  emit SpcInstrument, { slot = $26 }
  emit SpcOctave, { octave = $04 }
  emit SpcNotes, { events = [$87, $B4] }
  emit SpcChannelVolume, { volume = $F0 }
  emit SpcInstrument, { slot = $25 }
  emit SpcADSRAttack, { value = $0E }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$A5, $B4] }
  emit SpcChannelVolume, { volume = $E1 }
  emit SpcInstrument, { slot = $26 }
  emit SpcOctave, { octave = $04 }
  emit SpcNotes, { events = [$87, $B4] }
  emit SpcChannelVolume, { volume = $F0 }
  emit SpcInstrument, { slot = $25 }
  emit SpcADSRAttack, { value = $0E }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$A5, $B4] }
  emit SpcChannelVolume, { volume = $E1 }
  emit SpcInstrument, { slot = $26 }
  emit SpcOctave, { octave = $04 }
  emit SpcNotes, { events = [$87, $B4, $C3, $C3, $C3, $C3, $C3, $C3, $C3, $C3, $C3, $C3] }
  emit SpcNotes, { events = [$C3, $C3, $C3, $C3, $C3, $C3, $A5] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$11] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$89, $A7] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$3E, $5A] }
  emit SpcJump, { target = (Song_StarOfDarkness_Phrase08 & $FFFF) }

Song_StarOfDarkness_End:
