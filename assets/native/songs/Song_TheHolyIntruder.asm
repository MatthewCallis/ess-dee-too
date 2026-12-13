; SONG-2A - The Holy Intruder / Mystic Invasion.
  emit SpcSongHeader, {
    payload_bytes = Song_TheHolyIntruder_End - Song_TheHolyIntruder - 2,
    pointer_origin = (Song_TheHolyIntruder_Channel1 & $FFFF),
    channel_starts = [
      (Song_TheHolyIntruder_Channel1 & $FFFF), (Song_TheHolyIntruder_Channel2 & $FFFF),
      (Song_TheHolyIntruder_Channel3 & $FFFF), (Song_TheHolyIntruder_Channel4 & $FFFF),
      (Song_TheHolyIntruder_Channel5 & $FFFF), (Song_TheHolyIntruder_Channel6 & $FFFF),
      (Song_TheHolyIntruder_Channel7 & $FFFF), (Song_TheHolyIntruder_End & $FFFF)
    ],
    channel_end = (Song_TheHolyIntruder_End & $FFFF)
  }

Song_TheHolyIntruder_Channel1:
  emit SpcTempo, { tempo = $82 }
  emit SpcGlobalVolume, { volume = $A0 }
  emit SpcFF88Parameter, { value = $21 }

Song_TheHolyIntruder_Phrase01:
  emit SpcPan, { pan = $80 }
  emit SpcOctave, { octave = $05 }
  emit SpcChannelVolume, { volume = $A0 }
  emit SpcInstrument, { slot = $20 }
  emit SpcNotes, { events = [$6D, $6B, $BC] }
  emit SpcOctaveIncrement
  emit SpcChannelVolume, { volume = $FF }
  emit SpcInstrument, { slot = $21 }
  emit SpcNotes, { events = [$6B] }
  emit SpcOctaveDecrement
  emit SpcChannelVolume, { volume = $A0 }
  emit SpcInstrument, { slot = $20 }
  emit SpcNotes, { events = [$6D, $71, $B8, $71, $6D, $71, $B8, $6D] }
  emit SpcOctaveIncrement
  emit SpcChannelVolume, { volume = $FF }
  emit SpcInstrument, { slot = $21 }
  emit SpcNotes, { events = [$71] }
  emit SpcOctaveDecrement
  emit SpcChannelVolume, { volume = $A0 }
  emit SpcInstrument, { slot = $20 }
  emit SpcNotes, { events = [$71, $BC, $6D, $6B, $6D, $6B, $BC] }
  emit SpcOctaveIncrement
  emit SpcChannelVolume, { volume = $FF }
  emit SpcInstrument, { slot = $21 }
  emit SpcNotes, { events = [$6B] }
  emit SpcOctaveDecrement
  emit SpcChannelVolume, { volume = $A0 }
  emit SpcInstrument, { slot = $20 }
  emit SpcNotes, { events = [$6D, $71, $B8, $71, $6D, $71, $BC, $6E, $73, $73] }
  emit SpcOctaveIncrement
  emit SpcChannelVolume, { volume = $FF }
  emit SpcInstrument, { slot = $21 }
  emit SpcNotes, { events = [$6E] }
  emit SpcOctaveDecrement
  emit SpcChannelVolume, { volume = $A0 }
  emit SpcInstrument, { slot = $20 }
  emit SpcNotes, { events = [$6E] }
  emit SpcOctaveIncrement
  emit SpcChannelVolume, { volume = $FF }
  emit SpcInstrument, { slot = $21 }
  emit SpcNotes, { events = [$73] }
  emit SpcOctaveDecrement
  emit SpcChannelVolume, { volume = $A0 }
  emit SpcInstrument, { slot = $20 }
  emit SpcNotes, { events = [$73, $73, $73, $73, $73, $73, $73] }
  emit SpcOctaveIncrement
  emit SpcChannelVolume, { volume = $FF }
  emit SpcInstrument, { slot = $21 }
  emit SpcNotes, { events = [$71] }
  emit SpcOctaveDecrement
  emit SpcChannelVolume, { volume = $A0 }
  emit SpcInstrument, { slot = $20 }
  emit SpcNotes, { events = [$6D, $6B] }
  emit SpcOctaveIncrement
  emit SpcChannelVolume, { volume = $FF }
  emit SpcInstrument, { slot = $21 }
  emit SpcNotes, { events = [$6D] }
  emit SpcOctaveDecrement
  emit SpcChannelVolume, { volume = $A0 }
  emit SpcInstrument, { slot = $20 }
  emit SpcNotes, { events = [$71, $6E, $6E] }
  emit SpcOctaveIncrement
  emit SpcChannelVolume, { volume = $FF }
  emit SpcInstrument, { slot = $21 }
  emit SpcNotes, { events = [$6B] }
  emit SpcOctaveDecrement
  emit SpcChannelVolume, { volume = $A0 }
  emit SpcInstrument, { slot = $20 }
  emit SpcNotes, { events = [$6D, $71] }
  emit SpcOctaveIncrement
  emit SpcChannelVolume, { volume = $FF }
  emit SpcInstrument, { slot = $21 }
  emit SpcNotes, { events = [$6D] }
  emit SpcOctaveDecrement
  emit SpcChannelVolume, { volume = $A0 }
  emit SpcInstrument, { slot = $20 }
  emit SpcNotes, { events = [$71, $BC, $6B] }
  emit SpcOctaveIncrement
  emit SpcChannelVolume, { volume = $FF }
  emit SpcInstrument, { slot = $21 }
  emit SpcNotes, { events = [$6E] }
  emit SpcOctaveDecrement
  emit SpcChannelVolume, { volume = $A0 }
  emit SpcInstrument, { slot = $20 }
  emit SpcNotes, { events = [$74, $74, $74, $6B] }
  emit SpcOctaveIncrement
  emit SpcChannelVolume, { volume = $FF }
  emit SpcInstrument, { slot = $21 }
  emit SpcNotes, { events = [$6D] }
  emit SpcOctaveDecrement
  emit SpcChannelVolume, { volume = $A0 }
  emit SpcInstrument, { slot = $20 }
  emit SpcNotes, { events = [$71, $6E, $6E] }
  emit SpcOctaveIncrement
  emit SpcChannelVolume, { volume = $FF }
  emit SpcInstrument, { slot = $21 }
  emit SpcNotes, { events = [$6D] }
  emit SpcOctaveDecrement
  emit SpcChannelVolume, { volume = $A0 }
  emit SpcInstrument, { slot = $20 }
  emit SpcNotes, { events = [$71, $BC, $6D] }
  emit SpcOctaveIncrement
  emit SpcChannelVolume, { volume = $FF }
  emit SpcInstrument, { slot = $21 }
  emit SpcNotes, { events = [$6D] }
  emit SpcOctaveDecrement
  emit SpcChannelVolume, { volume = $A0 }
  emit SpcInstrument, { slot = $20 }
  emit SpcNotes, { events = [$71, $BC] }
  emit SpcOctaveIncrement
  emit SpcChannelVolume, { volume = $FF }
  emit SpcInstrument, { slot = $21 }
  emit SpcNotes, { events = [$6E] }
  emit SpcOctaveDecrement
  emit SpcChannelVolume, { volume = $A0 }
  emit SpcInstrument, { slot = $20 }
  emit SpcNotes, { events = [$71] }
  emit SpcOctaveIncrement
  emit SpcChannelVolume, { volume = $FF }
  emit SpcInstrument, { slot = $21 }
  emit SpcNotes, { events = [$73] }
  emit SpcOctaveDecrement
  emit SpcChannelVolume, { volume = $A0 }
  emit SpcInstrument, { slot = $20 }
  emit SpcNotes, { events = [$73, $73, $73, $75, $75, $75, $75, $75, $75, $75, $75] }
  emit SpcJump, { target = (Song_TheHolyIntruder_Phrase01 & $FFFF) }

Song_TheHolyIntruder_Channel2:
  emit SpcPan, { pan = $80 }
  emit SpcChannelVolume, { volume = $64 }
  emit SpcOctave, { octave = $06 }
  emit SpcInstrument, { slot = $22 }
  emit SpcNotes, { events = [$71, $71, $71, $71] }
  emit SpcInstrument, { slot = $23 }
  emit SpcNotes, { events = [$71] }
  emit SpcInstrument, { slot = $22 }
  emit SpcNotes, { events = [$71, $71, $71, $71, $71, $71, $71, $71, $71, $71, $71] }
  emit SpcInstrument, { slot = $23 }
  emit SpcNotes, { events = [$71] }
  emit SpcInstrument, { slot = $22 }
  emit SpcNotes, { events = [$71, $71, $71, $71, $71, $71] }
  emit SpcInstrument, { slot = $23 }
  emit SpcNotes, { events = [$71] }
  emit SpcInstrument, { slot = $22 }
  emit SpcNotes, { events = [$71, $71, $71, $71, $71, $71] }
  emit SpcInstrument, { slot = $23 }
  emit SpcNotes, { events = [$71] }
  emit SpcInstrument, { slot = $22 }
  emit SpcNotes, { events = [$71, $71, $71, $71, $71] }
  emit SpcInstrument, { slot = $23 }
  emit SpcNotes, { events = [$71] }
  emit SpcInstrument, { slot = $22 }
  emit SpcNotes, { events = [$71, $71, $71, $71, $71, $71, $71] }
  emit SpcInstrument, { slot = $23 }
  emit SpcNotes, { events = [$71] }
  emit SpcInstrument, { slot = $22 }
  emit SpcNotes, { events = [$71, $71, $71, $71, $71, $71, $71, $71, $71, $71, $71] }
  emit SpcInstrument, { slot = $23 }
  emit SpcNotes, { events = [$71] }
  emit SpcInstrument, { slot = $22 }
  emit SpcNotes, { events = [$71, $71, $71, $71, $71, $71] }
  emit SpcInstrument, { slot = $23 }
  emit SpcNotes, { events = [$71] }
  emit SpcInstrument, { slot = $22 }
  emit SpcNotes, { events = [$71, $71, $71, $71] }
  emit SpcInstrument, { slot = $23 }
  emit SpcNotes, { events = [$71] }
  emit SpcInstrument, { slot = $22 }
  emit SpcNotes, { events = [$71] }
  emit SpcInstrument, { slot = $23 }
  emit SpcNotes, { events = [$71] }
  emit SpcInstrument, { slot = $22 }
  emit SpcNotes, { events = [$71, $73, $73, $73, $73, $73, $73, $73, $73] }
  emit SpcInstrument, { slot = $23 }
  emit SpcNotes, { events = [$71] }
  emit SpcInstrument, { slot = $22 }
  emit SpcNotes, { events = [$6E, $73, $73, $71] }
  emit SpcInstrument, { slot = $23 }
  emit SpcNotes, { events = [$71] }
  emit SpcInstrument, { slot = $22 }
  emit SpcNotes, { events = [$74, $74, $74, $73, $73] }
  emit SpcInstrument, { slot = $23 }
  emit SpcNotes, { events = [$71] }
  emit SpcInstrument, { slot = $22 }
  emit SpcNotes, { events = [$6E] }
  emit SpcInstrument, { slot = $23 }
  emit SpcNotes, { events = [$71] }
  emit SpcInstrument, { slot = $22 }
  emit SpcNotes, { events = [$71] }
  emit SpcInstrument, { slot = $23 }
  emit SpcNotes, { events = [$71] }
  emit SpcInstrument, { slot = $22 }
  emit SpcNotes, { events = [$71, $71] }
  emit SpcInstrument, { slot = $23 }
  emit SpcNotes, { events = [$71] }
  emit SpcInstrument, { slot = $22 }
  emit SpcNotes, { events = [$71] }
  emit SpcInstrument, { slot = $23 }
  emit SpcNotes, { events = [$6E] }
  emit SpcInstrument, { slot = $22 }
  emit SpcNotes, { events = [$73, $73, $73, $73, $73, $73, $73, $73] }
  emit SpcInstrument, { slot = $23 }
  emit SpcNotes, { events = [$71] }
  emit SpcInstrument, { slot = $22 }
  emit SpcNotes, { events = [$73, $73, $73, $73, $73, $73, $BC] }
  emit SpcInstrument, { slot = $23 }
  emit SpcNotes, { events = [$71] }
  emit SpcInstrument, { slot = $22 }
  emit SpcNotes, { events = [$74, $74, $74, $73, $73] }
  emit SpcInstrument, { slot = $23 }
  emit SpcNotes, { events = [$71] }
  emit SpcInstrument, { slot = $22 }
  emit SpcNotes, { events = [$71, $71, $74, $74, $74, $71] }
  emit SpcInstrument, { slot = $23 }
  emit SpcNotes, { events = [$71] }
  emit SpcInstrument, { slot = $22 }
  emit SpcNotes, { events = [$74, $74, $74, $73, $73] }
  emit SpcInstrument, { slot = $23 }
  emit SpcNotes, { events = [$71] }
  emit SpcInstrument, { slot = $22 }
  emit SpcNotes, { events = [$6E] }
  emit SpcInstrument, { slot = $23 }
  emit SpcNotes, { events = [$71] }
  emit SpcInstrument, { slot = $22 }
  emit SpcNotes, { events = [$71] }
  emit SpcInstrument, { slot = $23 }
  emit SpcNotes, { events = [$71] }
  emit SpcInstrument, { slot = $22 }
  emit SpcNotes, { events = [$71, $71] }
  emit SpcInstrument, { slot = $23 }
  emit SpcNotes, { events = [$71] }
  emit SpcInstrument, { slot = $22 }
  emit SpcNotes, { events = [$71] }
  emit SpcInstrument, { slot = $23 }
  emit SpcNotes, { events = [$6E] }
  emit SpcInstrument, { slot = $22 }
  emit SpcNotes, { events = [$73, $73, $73, $73, $73, $73, $73, $73] }
  emit SpcInstrument, { slot = $23 }
  emit SpcNotes, { events = [$73] }
  emit SpcInstrument, { slot = $22 }
  emit SpcNotes, { events = [$73, $73, $73, $73, $73, $73, $73, $BC] }
  emit SpcInstrument, { slot = $23 }
  emit SpcNotes, { events = [$71] }
  emit SpcInstrument, { slot = $22 }
  emit SpcNotes, { events = [$74, $74, $74, $73, $71] }
  emit SpcInstrument, { slot = $23 }
  emit SpcNotes, { events = [$73] }
  emit SpcInstrument, { slot = $22 }
  emit SpcNotes, { events = [$71] }
  emit SpcInstrument, { slot = $23 }
  emit SpcNotes, { events = [$71] }
  emit SpcInstrument, { slot = $22 }
  emit SpcNotes, { events = [$74, $74, $74] }
  emit SpcJump, { target = (Song_TheHolyIntruder_Channel2 & $FFFF) }

Song_TheHolyIntruder_Channel3:
  emit SpcPan, { pan = $C0 }
  emit SpcChannelVolume, { volume = $3C }
  emit SpcInstrument, { slot = $24 }
  emit SpcPitchModulationOn
  emit SpcADSRAttack, { value = $09 }
  emit SpcADSRSustainRate, { value = $06 }
  emit SpcPitchSlide, { parameters = [$C0, $C8] }
  emit SpcOctave, { octave = $06 }
  emit SpcNotes, { events = [$22, $02, $BC, $B6, $40, $26, $B8] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$71, $8B] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$71, $B8, $3E, $BC, $B4, $22, $02, $BC, $B6, $40, $26, $B8] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$71, $8B] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$71, $B8, $3E, $BC, $B4, $4D, $BA, $51, $6F, $8E, $52, $08] }
  emit SpcNotes, { events = [$23, $6E, $40] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$AD, $6B, $BC, $1F, $BC] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$4D, $BA, $51, $6F, $8E, $52, $08, $23, $6E, $40] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$AD, $6B, $BC] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$88, $BC] }
  emit SpcJump, { target = (Song_TheHolyIntruder_Channel3 & $FFFF) }

Song_TheHolyIntruder_Channel4:
  emit SpcPan, { pan = $80 }
  emit SpcChannelVolume, { volume = $A0 }
  emit SpcInstrument, { slot = $25 }
  emit SpcPitchModulationOn
  emit SpcADSRSustainRate, { value = $09 }
  emit SpcVibrato, { parameters = [$0C, $12, $C4] }
  emit SpcOctave, { octave = $05 }
  emit SpcNotes, { events = [$22, $4D, $BC, $B6, $8B, $26, $B8, $44, $4F, $71, $B8, $3E] }
  emit SpcNotes, { events = [$BC, $3C, $22, $4D, $BC, $B6, $8B, $26, $B8, $44, $4F, $71] }
  emit SpcNotes, { events = [$B8, $3E, $BC, $3C, $4D, $BA, $51, $6F, $8E, $52, $08, $23] }
  emit SpcNotes, { events = [$50, $40, $62, $3E, $BC] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$A6, $BC] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$4D, $BA, $51, $6F, $8E, $52, $08, $23, $50, $40, $62, $3E] }
  emit SpcNotes, { events = [$BC, $88, $BC] }
  emit SpcJump, { target = (Song_TheHolyIntruder_Channel4 & $FFFF) }

Song_TheHolyIntruder_Channel5:
  emit SpcPan, { pan = $40 }
  emit SpcChannelVolume, { volume = $50 }
  emit SpcInstrument, { slot = $24 }
  emit SpcPitchModulationOn
  emit SpcADSRAttack, { value = $09 }
  emit SpcADSRSustainRate, { value = $06 }
  emit SpcPitchSlide, { parameters = [$C0, $C8] }
  emit SpcOctave, { octave = $04 }
  emit SpcNotes, { events = [$A9] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$02, $BC, $B6, $22] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$AD, $B8, $8F, $8B] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$08, $B8, $20, $BC, $1E] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$A9] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$02, $BC, $B6, $22] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$AD, $B8, $8F, $8B] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$08, $B8, $20, $BC, $1E, $02, $BA, $06, $24, $52, $07] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$71, $8C, $AA] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$22, $17] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$6B, $BC, $1F, $BC] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$02, $BA, $06, $24, $52, $07] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$71, $8C, $AA] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$22, $17] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$6B, $BC] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$3D, $BC] }
  emit SpcJump, { target = (Song_TheHolyIntruder_Channel5 & $FFFF) }

Song_TheHolyIntruder_Channel6:
  emit SpcPan, { pan = $60 }
  emit SpcChannelVolume, { volume = $3C }
  emit SpcInstrument, { slot = $24 }
  emit SpcPitchModulationOn
  emit SpcADSRAttack, { value = $09 }
  emit SpcADSRSustainRate, { value = $06 }
  emit SpcPitchSlide, { parameters = [$C0, $C8] }
  emit SpcOctave, { octave = $05 }
  emit SpcNotes, { events = [$40, $20, $BC, $B6, $4F, $44, $B8, $08, $22, $8F, $B8, $6B] }
  emit SpcNotes, { events = [$BC, $5A, $40, $20, $BC, $B6, $4F, $44, $B8, $08, $22, $8F] }
  emit SpcNotes, { events = [$B8, $6B, $BC, $5A, $6B, $BA, $6F, $8D] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$07] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$8E, $44, $50, $8C, $6D, $44] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$A7, $BC, $5B, $BC] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$6B, $BA, $6F, $8D] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$07] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$8E, $44, $50, $8C, $6D, $44] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$A7, $BC] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$88, $BC] }
  emit SpcJump, { target = (Song_TheHolyIntruder_Channel6 & $FFFF) }

Song_TheHolyIntruder_Channel7:
  emit SpcPan, { pan = $A0 }
  emit SpcChannelVolume, { volume = $3C }
  emit SpcInstrument, { slot = $24 }
  emit SpcPitchModulationOn
  emit SpcADSRAttack, { value = $09 }
  emit SpcADSRSustainRate, { value = $06 }
  emit SpcPitchSlide, { parameters = [$C0, $C8] }
  emit SpcOctave, { octave = $05 }
  emit SpcNotes, { events = [$8B, $6B, $BC, $B6, $A9, $8F, $B8, $26, $40] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$26, $B8] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$A7, $BC, $B4, $8B, $6B, $BC, $B6, $A9, $8F, $B8, $26, $40] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$26, $B8] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$A7, $BC, $B4] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$02, $BA, $06, $24, $43, $07] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$71, $8C] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$23] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$A9, $62, $20, $BC] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$88, $BC] }
  emit SpcOctaveIncrement
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$02, $BA, $06, $24, $43, $07] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$71, $8C] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$23] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$A9, $62, $20, $BC] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$3D, $BC] }
  emit SpcJump, { target = (Song_TheHolyIntruder_Channel7 & $FFFF) }

Song_TheHolyIntruder_End:
