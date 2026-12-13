; SONG-12 - Menu.
  emit SpcSongHeader, {
    payload_bytes = Song_Menu_End - Song_Menu - 2,
    pointer_origin = (Song_Menu_Channel1 & $FFFF),
    channel_starts = [
      (Song_Menu_Channel1 & $FFFF), (Song_Menu_Channel2 & $FFFF),
      (Song_Menu_Channel3 & $FFFF), (Song_Menu_Channel4 & $FFFF),
      (Song_Menu_Channel5 & $FFFF), (Song_Menu_Channel6 & $FFFF),
      (Song_Menu_Channel7 & $FFFF), (Song_Menu_End & $FFFF)
    ],
    channel_end = (Song_Menu_End & $FFFF)
  }

Song_Menu_Channel1:
  emit SpcGlobalVolume, { volume = $50 }
  emit SpcPitchModulationOn
  emit SpcTempo, { tempo = $69 }
  emit SpcPan, { pan = $80 }
  emit SpcChannelVolume, { volume = $64 }
  emit SpcInstrument, { slot = $20 }

Song_Menu_Phrase01:
  emit SpcOctave, { octave = $06 }
  emit SpcNotes, { events = [$0A, $0A, $0A, $0A, $0A] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0A] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$0A, $0A, $0A] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$A0] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0A, $0A, $0A] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0A] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$0A, $0A, $0A, $0A, $0A, $0A, $0A] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0A] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$0A, $0A, $0A] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$A0] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0A, $0A, $0A, $0A] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0A] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$0A, $0A, $0A, $0A, $0A, $0A] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0A] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$0A, $0A, $0A] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$A0] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0A, $0A] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0A] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$0A, $0A, $0A, $0A, $0A, $0A, $0A, $0A] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0A] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$0A, $0A, $0A] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$A0] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0A, $0A] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0A] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$0A, $0A, $0A] }
  emit SpcJump, { target = (Song_Menu_Phrase01 & $FFFF) }

Song_Menu_Channel2:
  emit SpcPitchModulationOn
  emit SpcPan, { pan = $80 }
  emit SpcChannelVolume, { volume = $5A }
  emit SpcInstrument, { slot = $21 }

Song_Menu_Phrase02:
  emit SpcOctave, { octave = $06 }
  emit SpcNotes, { events = [$73, $C7, $CD, $28, $C7, $CD, $73, $CA, $28, $CA, $28, $C7] }
  emit SpcNotes, { events = [$CD, $73, $C7, $CD, $28, $C7, $CD, $73, $CA, $28, $CA, $28] }
  emit SpcNotes, { events = [$C7, $CD] }
  emit SpcJump, { target = (Song_Menu_Phrase02 & $FFFF) }

Song_Menu_Channel3:
  emit SpcPitchModulationOn
  emit SpcPan, { pan = $80 }
  emit SpcChannelVolume, { volume = $5A }
  emit SpcInstrument, { slot = $21 }

Song_Menu_Phrase03:
  emit SpcOctave, { octave = $06 }
  emit SpcNotes, { events = [$28, $0A] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$0A, $C8, $CD, $91, $73, $0A, $C8, $CD] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$28, $0A] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$0A, $CD, $91, $73, $0A, $CD, $A0, $73] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$A0, $C8, $CD] }
  emit SpcOctaveIncrement
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$28, $0A] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$0A, $C8, $CD, $91, $73, $0A, $C8, $CD] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$28, $0A] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$0A] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0A] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$91, $73, $0A, $91, $A0, $91] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$A0, $C8, $CD] }
  emit SpcJump, { target = (Song_Menu_Phrase03 & $FFFF) }

Song_Menu_Channel4:
  emit SpcPitchModulationOn
  emit SpcPan, { pan = $80 }
  emit SpcChannelVolume, { volume = $64 }
  emit SpcInstrument, { slot = $22 }

Song_Menu_Phrase04:
  emit SpcOctave, { octave = $06 }
  emit SpcNotes, { events = [$0A, $CD, $0A, $C8, $CD] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$A0, $CD, $A0, $C8, $CD] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0A, $CA] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$A0, $CA, $A0, $CD, $A0, $C8, $CD] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0A, $CD, $0A, $C8, $CD] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$A0, $CD, $A0, $C8, $CD] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0A, $CA] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$A0, $CA, $A0, $CD, $A0, $C8, $CD] }
  emit SpcJump, { target = (Song_Menu_Phrase04 & $FFFF) }

Song_Menu_Channel5:
  emit SpcPitchModulationOn
  emit SpcPan, { pan = $80 }
  emit SpcChannelVolume, { volume = $64 }
  emit SpcInstrument, { slot = $22 }

Song_Menu_Phrase05:
  emit SpcOctave, { octave = $05 }
  emit SpcNotes, { events = [$73, $CD, $55, $CD, $0A, $CA, $55, $CD, $46, $CD] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$A0, $CA] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$73, $CD, $0A, $CD, $55, $CD, $0A, $CD, $55, $CD, $46, $CD] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$A0, $CA] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$73, $CD, $55, $CD, $0A, $CA, $55, $CD, $46, $CD] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$A0, $CA] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$73, $CD, $0A, $CD, $55, $CD, $0A, $CD, $55, $CD, $46, $CD] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$A0, $CB, $CD] }
  emit SpcJump, { target = (Song_Menu_Phrase05 & $FFFF) }

Song_Menu_Channel6:
  emit SpcPitchModulationOn
  emit SpcPan, { pan = $80 }
  emit SpcChannelVolume, { volume = $5A }
  emit SpcInstrument, { slot = $23 }

Song_Menu_Phrase06:
  emit SpcOctave, { octave = $05 }
  emit SpcNotes, { events = [$0A, $CD] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$A0, $CD] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0A, $C8, $CD, $28, $CD] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$A0, $CA] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0A, $CA, $55, $CA, $55, $CD, $46, $C8, $CD, $0A, $CD] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$A0, $CD] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0A, $C8, $CD, $28, $CD] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$A0, $CA] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0A, $CA, $55, $CA, $55, $CD, $46, $C8, $CD] }
  emit SpcJump, { target = (Song_Menu_Phrase06 & $FFFF) }

Song_Menu_Channel7:
  emit SpcPitchModulationOn
  emit SpcPan, { pan = $80 }
  emit SpcChannelVolume, { volume = $5A }
  emit SpcInstrument, { slot = $23 }

Song_Menu_Phrase07:
  emit SpcOctave, { octave = $04 }
  emit SpcNotes, { events = [$73, $CD, $55, $CD, $73, $C8, $CD, $91, $CD, $55, $CA, $73] }
  emit SpcNotes, { events = [$CA] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0A, $CA, $0A, $CD] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$A0, $C8, $CD, $73, $CD, $55, $CD, $73, $C8, $CD, $91, $CD] }
  emit SpcNotes, { events = [$55, $CA, $73, $CA] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0A, $CA, $0A, $CD] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$A0, $C8, $CD] }
  emit SpcJump, { target = (Song_Menu_Phrase07 & $FFFF) }

Song_Menu_End:
