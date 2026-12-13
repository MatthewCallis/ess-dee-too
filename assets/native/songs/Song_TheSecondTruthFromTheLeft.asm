; SONG-32 - The Second Truth From the Left.
  emit SpcSongHeader, {
    payload_bytes = Song_TheSecondTruthFromTheLeft_End - Song_TheSecondTruthFromTheLeft - 2,
    pointer_origin = (Song_TheSecondTruthFromTheLeft_Channel1 & $FFFF),
    channel_starts = [
      (Song_TheSecondTruthFromTheLeft_Channel1 & $FFFF), (Song_TheSecondTruthFromTheLeft_Channel2 & $FFFF),
      (Song_TheSecondTruthFromTheLeft_Channel3 & $FFFF), (Song_TheSecondTruthFromTheLeft_Channel4 & $FFFF),
      (Song_TheSecondTruthFromTheLeft_Channel5 & $FFFF), (Song_TheSecondTruthFromTheLeft_Channel6 & $FFFF),
      (Song_TheSecondTruthFromTheLeft_Channel7 & $FFFF), (Song_TheSecondTruthFromTheLeft_Channel8 & $FFFF)
    ],
    channel_end = (Song_TheSecondTruthFromTheLeft_End & $FFFF)
  }

Song_TheSecondTruthFromTheLeft_Channel1:
  emit SpcTempo, { tempo = $7E }
  emit SpcPan, { pan = $80 }
  emit SpcFF88Parameter, { value = $25 }
  emit SpcGlobalVolume, { volume = $BE }
  emit SpcPitchModulationOn
  emit SpcChannelVolume, { volume = $69 }
  emit SpcInstrument, { slot = $20 }
  emit SpcOctave, { octave = $04 }
  emit SpcNotes, { events = [$0F, $B4] }
  emit SpcPan, { pan = $C0 }
  emit SpcChannelVolume, { volume = $64 }
  emit SpcInstrument, { slot = $21 }
  emit SpcOctave, { octave = $07 }
  emit SpcNotes, { events = [$37, $37, $36, $C9, $1B, $39, $37, $36, $36, $38, $38, $36] }
  emit SpcNotes, { events = [$C9, $37, $37, $36, $C9, $1B, $39, $37, $36, $36, $36, $36] }
  emit SpcNotes, { events = [$C9] }

Song_TheSecondTruthFromTheLeft_Phrase01:
  emit SpcPan, { pan = $80 }
  emit SpcChannelVolume, { volume = $A0 }
  emit SpcInstrument, { slot = $24 }
  emit SpcPitchModulationOff
  emit SpcOctave, { octave = $05 }
  emit SpcNotes, { events = [$73, $CA, $73, $CA, $73, $CA, $73, $CA, $73, $CA, $73, $CA] }
  emit SpcNotes, { events = [$73, $CA, $73, $CA, $73, $CA, $73, $CA, $73, $CA, $73, $CA] }
  emit SpcNotes, { events = [$73, $CA, $73, $CA, $73, $CA, $73, $CB, $73, $73, $CA, $73] }
  emit SpcNotes, { events = [$CA, $73, $CA, $73, $CA, $73, $CA, $73, $CA, $73, $CA, $73] }
  emit SpcNotes, { events = [$CD, $73, $73, $73, $CA, $73, $CA, $73, $CA, $73, $CA, $73] }
  emit SpcNotes, { events = [$CA, $73, $CA, $73, $73, $73, $73] }
  emit SpcChannelVolume, { volume = $FF }
  emit SpcInstrument, { slot = $25 }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$73, $73, $73, $73] }
  emit SpcChannelVolume, { volume = $A0 }
  emit SpcInstrument, { slot = $24 }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$6E] }
  emit SpcChannelVolume, { volume = $FF }
  emit SpcInstrument, { slot = $25 }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$6E] }
  emit SpcChannelVolume, { volume = $A0 }
  emit SpcInstrument, { slot = $24 }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$6E] }
  emit SpcChannelVolume, { volume = $FF }
  emit SpcInstrument, { slot = $25 }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$6E] }
  emit SpcChannelVolume, { volume = $A0 }
  emit SpcInstrument, { slot = $24 }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$6E] }
  emit SpcChannelVolume, { volume = $FF }
  emit SpcInstrument, { slot = $25 }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$6E] }
  emit SpcChannelVolume, { volume = $A0 }
  emit SpcInstrument, { slot = $24 }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$6E] }
  emit SpcChannelVolume, { volume = $FF }
  emit SpcInstrument, { slot = $25 }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$70, $73] }
  emit SpcChannelVolume, { volume = $A0 }
  emit SpcInstrument, { slot = $24 }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$6E] }
  emit SpcChannelVolume, { volume = $FF }
  emit SpcInstrument, { slot = $25 }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$6E] }
  emit SpcChannelVolume, { volume = $A0 }
  emit SpcInstrument, { slot = $24 }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$6E] }
  emit SpcChannelVolume, { volume = $FF }
  emit SpcInstrument, { slot = $25 }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$6E] }
  emit SpcChannelVolume, { volume = $A0 }
  emit SpcInstrument, { slot = $24 }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$6E] }
  emit SpcChannelVolume, { volume = $FF }
  emit SpcInstrument, { slot = $25 }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$6E] }
  emit SpcChannelVolume, { volume = $A0 }
  emit SpcInstrument, { slot = $24 }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$6E] }
  emit SpcChannelVolume, { volume = $FF }
  emit SpcInstrument, { slot = $25 }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$73, $73] }
  emit SpcChannelVolume, { volume = $A0 }
  emit SpcInstrument, { slot = $24 }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$71] }
  emit SpcChannelVolume, { volume = $A0 }
  emit SpcInstrument, { slot = $24 }
  emit SpcNotes, { events = [$6E] }
  emit SpcChannelVolume, { volume = $FF }
  emit SpcInstrument, { slot = $25 }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$6E] }
  emit SpcChannelVolume, { volume = $A0 }
  emit SpcInstrument, { slot = $24 }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$6E] }
  emit SpcChannelVolume, { volume = $FF }
  emit SpcInstrument, { slot = $25 }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$70] }
  emit SpcChannelVolume, { volume = $A0 }
  emit SpcInstrument, { slot = $24 }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$73, $6E] }
  emit SpcChannelVolume, { volume = $FF }
  emit SpcInstrument, { slot = $25 }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$6E] }
  emit SpcChannelVolume, { volume = $A0 }
  emit SpcInstrument, { slot = $24 }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$6E] }
  emit SpcChannelVolume, { volume = $FF }
  emit SpcInstrument, { slot = $25 }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$73] }
  emit SpcChannelVolume, { volume = $A0 }
  emit SpcInstrument, { slot = $24 }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$71, $73, $6E] }
  emit SpcChannelVolume, { volume = $FF }
  emit SpcInstrument, { slot = $25 }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$6E] }
  emit SpcChannelVolume, { volume = $A0 }
  emit SpcInstrument, { slot = $24 }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$6E] }
  emit SpcChannelVolume, { volume = $FF }
  emit SpcInstrument, { slot = $25 }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$70] }
  emit SpcChannelVolume, { volume = $A0 }
  emit SpcInstrument, { slot = $24 }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$75, $75, $6E] }
  emit SpcChannelVolume, { volume = $FF }
  emit SpcInstrument, { slot = $25 }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$70] }
  emit SpcChannelVolume, { volume = $A0 }
  emit SpcInstrument, { slot = $24 }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$73, $71, $71] }
  emit SpcChannelVolume, { volume = $FF }
  emit SpcInstrument, { slot = $25 }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$73] }
  emit SpcChannelVolume, { volume = $A0 }
  emit SpcInstrument, { slot = $24 }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$73] }
  emit SpcChannelVolume, { volume = $FF }
  emit SpcInstrument, { slot = $25 }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$73] }
  emit SpcChannelVolume, { volume = $A0 }
  emit SpcInstrument, { slot = $24 }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$73, $73, $C4, $CA] }
  emit SpcChannelVolume, { volume = $FF }
  emit SpcInstrument, { slot = $25 }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$71] }
  emit SpcChannelVolume, { volume = $A0 }
  emit SpcInstrument, { slot = $24 }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$74, $74, $74, $C3, $CB] }
  emit SpcChannelVolume, { volume = $FF }
  emit SpcInstrument, { slot = $25 }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$71] }
  emit SpcChannelVolume, { volume = $A0 }
  emit SpcInstrument, { slot = $24 }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$73] }
  emit SpcChannelVolume, { volume = $FF }
  emit SpcInstrument, { slot = $25 }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$71, $CD, $71] }
  emit SpcChannelVolume, { volume = $A0 }
  emit SpcInstrument, { slot = $24 }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$73] }
  emit SpcChannelVolume, { volume = $FF }
  emit SpcInstrument, { slot = $25 }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$71, $CD, $73] }
  emit SpcChannelVolume, { volume = $A0 }
  emit SpcInstrument, { slot = $24 }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$73] }
  emit SpcChannelVolume, { volume = $FF }
  emit SpcInstrument, { slot = $25 }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$73] }
  emit SpcChannelVolume, { volume = $A0 }
  emit SpcInstrument, { slot = $24 }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$73, $73, $71] }
  emit SpcChannelVolume, { volume = $FF }
  emit SpcInstrument, { slot = $25 }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$73] }
  emit SpcChannelVolume, { volume = $A0 }
  emit SpcInstrument, { slot = $24 }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$71, $73] }
  emit SpcChannelVolume, { volume = $FF }
  emit SpcInstrument, { slot = $25 }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$73] }
  emit SpcChannelVolume, { volume = $A0 }
  emit SpcInstrument, { slot = $24 }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$75, $75, $71] }
  emit SpcChannelVolume, { volume = $FF }
  emit SpcInstrument, { slot = $25 }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$73] }
  emit SpcChannelVolume, { volume = $A0 }
  emit SpcInstrument, { slot = $24 }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$71] }
  emit SpcChannelVolume, { volume = $FF }
  emit SpcInstrument, { slot = $25 }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$73, $BE, $C7, $CD] }
  emit SpcChannelVolume, { volume = $A0 }
  emit SpcInstrument, { slot = $24 }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$73, $CA, $73, $CB] }
  emit SpcChannelVolume, { volume = $FF }
  emit SpcInstrument, { slot = $25 }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$73, $BE, $CA, $6E] }
  emit SpcChannelVolume, { volume = $A0 }
  emit SpcInstrument, { slot = $24 }
  emit SpcOctaveDecrement
  emit SpcLoopStart, { count = $02 }
  emit SpcNotes, { events = [$73, $CA] }
  emit SpcChannelVolume, { volume = $FF }
  emit SpcInstrument, { slot = $25 }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$73, $CB] }
  emit SpcChannelVolume, { volume = $A0 }
  emit SpcInstrument, { slot = $24 }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$73, $CD, $73, $CB, $73, $CA] }
  emit SpcChannelVolume, { volume = $FF }
  emit SpcInstrument, { slot = $25 }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$73, $CA] }
  emit SpcChannelVolume, { volume = $A0 }
  emit SpcInstrument, { slot = $24 }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$73, $73, $CB, $73, $CA] }
  emit SpcChannelVolume, { volume = $FF }
  emit SpcInstrument, { slot = $25 }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$73, $CB] }
  emit SpcChannelVolume, { volume = $A0 }
  emit SpcInstrument, { slot = $24 }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$73, $CD, $73, $CB, $73, $CA] }
  emit SpcChannelVolume, { volume = $FF }
  emit SpcInstrument, { slot = $25 }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$73, $CA] }
  emit SpcChannelVolume, { volume = $A0 }
  emit SpcInstrument, { slot = $24 }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$73, $73, $CD, $73] }
  emit SpcLoopEnd
  emit SpcNotes, { events = [$73, $CA] }
  emit SpcChannelVolume, { volume = $FF }
  emit SpcInstrument, { slot = $25 }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$73, $CB] }
  emit SpcChannelVolume, { volume = $A0 }
  emit SpcInstrument, { slot = $24 }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$73, $CD, $73, $CB, $73, $CA] }
  emit SpcChannelVolume, { volume = $FF }
  emit SpcInstrument, { slot = $25 }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$73, $CA] }
  emit SpcChannelVolume, { volume = $A0 }
  emit SpcInstrument, { slot = $24 }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$73, $73, $CB, $73, $CA] }
  emit SpcChannelVolume, { volume = $FF }
  emit SpcInstrument, { slot = $25 }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$73, $CB] }
  emit SpcChannelVolume, { volume = $A0 }
  emit SpcInstrument, { slot = $24 }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$73, $CD, $73, $CB, $73, $CA] }
  emit SpcChannelVolume, { volume = $FF }
  emit SpcInstrument, { slot = $25 }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$73, $CB] }
  emit SpcChannelVolume, { volume = $A0 }
  emit SpcInstrument, { slot = $24 }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$75, $75, $73, $73, $CD, $73, $73, $C4, $CA, $73, $C7, $75] }
  emit SpcNotes, { events = [$75, $73] }
  emit SpcChannelVolume, { volume = $FF }
  emit SpcInstrument, { slot = $25 }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$71, $71, $73] }
  emit SpcChannelVolume, { volume = $A0 }
  emit SpcInstrument, { slot = $24 }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$73, $CD, $73, $CD, $73, $CD] }
  emit SpcChannelVolume, { volume = $FF }
  emit SpcInstrument, { slot = $25 }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$73] }
  emit SpcChannelVolume, { volume = $A0 }
  emit SpcInstrument, { slot = $24 }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$73, $CD, $73, $CD, $73, $73, $CD] }
  emit SpcChannelVolume, { volume = $FF }
  emit SpcInstrument, { slot = $25 }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$73] }
  emit SpcChannelVolume, { volume = $A0 }
  emit SpcInstrument, { slot = $24 }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$73, $CB, $73, $CD, $73, $CD] }
  emit SpcChannelVolume, { volume = $FF }
  emit SpcInstrument, { slot = $25 }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$73] }
  emit SpcChannelVolume, { volume = $A0 }
  emit SpcInstrument, { slot = $24 }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$73, $CD, $73, $73, $CD] }
  emit SpcChannelVolume, { volume = $FF }
  emit SpcInstrument, { slot = $25 }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$73] }
  emit SpcChannelVolume, { volume = $A0 }
  emit SpcInstrument, { slot = $24 }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$75, $75, $73] }
  emit SpcChannelVolume, { volume = $FF }
  emit SpcInstrument, { slot = $25 }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$71, $73] }
  emit SpcChannelVolume, { volume = $A0 }
  emit SpcInstrument, { slot = $24 }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$73, $CD, $73, $CD] }
  emit SpcChannelVolume, { volume = $FF }
  emit SpcInstrument, { slot = $25 }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$73] }
  emit SpcChannelVolume, { volume = $A0 }
  emit SpcInstrument, { slot = $24 }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$73, $CD, $73, $CD, $73, $73, $CD] }
  emit SpcChannelVolume, { volume = $FF }
  emit SpcInstrument, { slot = $25 }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$73] }
  emit SpcChannelVolume, { volume = $A0 }
  emit SpcInstrument, { slot = $24 }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$73, $CB, $73, $CD, $73, $CD] }
  emit SpcChannelVolume, { volume = $FF }
  emit SpcInstrument, { slot = $25 }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$73] }
  emit SpcChannelVolume, { volume = $A0 }
  emit SpcInstrument, { slot = $24 }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$73, $75, $75, $75, $75] }
  emit SpcChannelVolume, { volume = $FF }
  emit SpcInstrument, { slot = $25 }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$73, $CD] }
  emit SpcChannelVolume, { volume = $A0 }
  emit SpcInstrument, { slot = $24 }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$73, $73] }
  emit SpcChannelVolume, { volume = $FF }
  emit SpcInstrument, { slot = $25 }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$73] }
  emit SpcChannelVolume, { volume = $A0 }
  emit SpcInstrument, { slot = $24 }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$73, $CB, $73, $CA] }
  emit SpcChannelVolume, { volume = $FF }
  emit SpcInstrument, { slot = $25 }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$73] }
  emit SpcChannelVolume, { volume = $A0 }
  emit SpcInstrument, { slot = $24 }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$73, $CD, $73, $CD, $73, $73, $CD] }
  emit SpcChannelVolume, { volume = $FF }
  emit SpcInstrument, { slot = $25 }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$71] }
  emit SpcChannelVolume, { volume = $A0 }
  emit SpcInstrument, { slot = $24 }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$75, $75, $75, $75, $73, $73, $73, $CA, $73, $73, $73, $73] }
  emit SpcNotes, { events = [$73, $73] }
  emit SpcChannelVolume, { volume = $FF }
  emit SpcInstrument, { slot = $25 }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$6E] }
  emit SpcChannelVolume, { volume = $A0 }
  emit SpcInstrument, { slot = $24 }
  emit SpcOctaveDecrement
  emit SpcLoopStart, { count = $02 }
  emit SpcNotes, { events = [$73, $CA] }
  emit SpcChannelVolume, { volume = $FF }
  emit SpcInstrument, { slot = $25 }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$73] }
  emit SpcChannelVolume, { volume = $A0 }
  emit SpcInstrument, { slot = $24 }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$73, $CD, $73, $CD, $73, $CB] }
  emit SpcChannelVolume, { volume = $FF }
  emit SpcInstrument, { slot = $25 }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$73, $CD] }
  emit SpcChannelVolume, { volume = $A0 }
  emit SpcInstrument, { slot = $24 }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$73, $CD] }
  emit SpcLoopEnd
  emit SpcNotes, { events = [$73, $C5, $CA, $75, $75, $75, $75] }
  emit SpcChannelVolume, { volume = $FF }
  emit SpcInstrument, { slot = $25 }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$73] }
  emit SpcChannelVolume, { volume = $A0 }
  emit SpcInstrument, { slot = $24 }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$73] }
  emit SpcLoopStart, { count = $03 }
  emit SpcLoopStart, { count = $02 }
  emit SpcOctave, { octave = $05 }
  emit SpcNotes, { events = [$73, $CA] }
  emit SpcChannelVolume, { volume = $FF }
  emit SpcInstrument, { slot = $25 }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$73] }
  emit SpcChannelVolume, { volume = $A0 }
  emit SpcInstrument, { slot = $24 }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$73, $CD, $73, $CD, $73, $CB] }
  emit SpcChannelVolume, { volume = $FF }
  emit SpcInstrument, { slot = $25 }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$73, $CD] }
  emit SpcChannelVolume, { volume = $A0 }
  emit SpcInstrument, { slot = $24 }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$73, $CD] }
  emit SpcLoopEnd
  emit SpcNotes, { events = [$73, $CA] }
  emit SpcChannelVolume, { volume = $FF }
  emit SpcInstrument, { slot = $25 }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$73] }
  emit SpcChannelVolume, { volume = $A0 }
  emit SpcInstrument, { slot = $24 }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$73, $CD, $73, $CD, $73, $CB] }
  emit SpcChannelVolume, { volume = $FF }
  emit SpcInstrument, { slot = $25 }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$73] }
  emit SpcChannelVolume, { volume = $A0 }
  emit SpcInstrument, { slot = $24 }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$73, $73, $73] }
  emit SpcLoopEnd
  emit SpcNotes, { events = [$73, $C4, $CA, $C3, $C3, $C5, $73, $CD] }
  emit SpcChannelVolume, { volume = $FF }
  emit SpcInstrument, { slot = $25 }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$71] }
  emit SpcChannelVolume, { volume = $A0 }
  emit SpcInstrument, { slot = $24 }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$75, $75, $75, $75] }
  emit SpcChannelVolume, { volume = $FF }
  emit SpcInstrument, { slot = $25 }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$71] }
  emit SpcLoopStart, { count = $01 }
  emit SpcChannelVolume, { volume = $A0 }
  emit SpcInstrument, { slot = $24 }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$73, $CA] }
  emit SpcChannelVolume, { volume = $FF }
  emit SpcInstrument, { slot = $25 }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$73, $CB] }
  emit SpcChannelVolume, { volume = $A0 }
  emit SpcInstrument, { slot = $24 }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$73, $CD, $73, $CB] }
  emit SpcChannelVolume, { volume = $FF }
  emit SpcInstrument, { slot = $25 }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$73, $CA] }
  emit SpcLoopEnd
  emit SpcChannelVolume, { volume = $A0 }
  emit SpcInstrument, { slot = $24 }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$73, $CA] }
  emit SpcChannelVolume, { volume = $FF }
  emit SpcInstrument, { slot = $25 }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$73, $CB] }
  emit SpcChannelVolume, { volume = $A0 }
  emit SpcInstrument, { slot = $24 }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$73, $CD, $73, $CB] }
  emit SpcChannelVolume, { volume = $FF }
  emit SpcInstrument, { slot = $25 }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$73, $CD] }
  emit SpcChannelVolume, { volume = $A0 }
  emit SpcInstrument, { slot = $24 }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$73, $CD, $73, $CA] }
  emit SpcChannelVolume, { volume = $FF }
  emit SpcInstrument, { slot = $25 }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$73, $CB] }
  emit SpcChannelVolume, { volume = $A0 }
  emit SpcInstrument, { slot = $24 }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$73, $CD, $73, $CB] }
  emit SpcChannelVolume, { volume = $FF }
  emit SpcInstrument, { slot = $25 }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$73] }
  emit SpcChannelVolume, { volume = $A0 }
  emit SpcInstrument, { slot = $24 }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$73, $CD, $75, $75] }
  emit SpcLoopStart, { count = $02 }
  emit SpcNotes, { events = [$73, $CA] }
  emit SpcChannelVolume, { volume = $FF }
  emit SpcInstrument, { slot = $25 }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$73, $CB] }
  emit SpcChannelVolume, { volume = $A0 }
  emit SpcInstrument, { slot = $24 }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$73, $CD, $73, $CB] }
  emit SpcChannelVolume, { volume = $FF }
  emit SpcInstrument, { slot = $25 }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$73, $CD] }
  emit SpcChannelVolume, { volume = $A0 }
  emit SpcInstrument, { slot = $24 }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$73, $CD] }
  emit SpcLoopEnd
  emit SpcNotes, { events = [$73, $CA] }
  emit SpcChannelVolume, { volume = $FF }
  emit SpcInstrument, { slot = $25 }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$73, $CA] }
  emit SpcChannelVolume, { volume = $A0 }
  emit SpcInstrument, { slot = $24 }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$75, $75, $73, $73, $73] }
  emit SpcChannelVolume, { volume = $FF }
  emit SpcInstrument, { slot = $25 }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$74, $74, $74, $74, $74, $74] }
  emit SpcJump, { target = (Song_TheSecondTruthFromTheLeft_Phrase01 & $FFFF) }

Song_TheSecondTruthFromTheLeft_Channel2:
  emit SpcPan, { pan = $60 }
  emit SpcChannelVolume, { volume = $69 }
  emit SpcInstrument, { slot = $20 }
  emit SpcOctave, { octave = $04 }
  emit SpcPitchModulationOn
  emit SpcNotes, { events = [$C8, $79, $B4] }
  emit SpcPan, { pan = $A0 }
  emit SpcChannelVolume, { volume = $64 }
  emit SpcInstrument, { slot = $21 }
  emit SpcOctaveIncrement
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$37, $37, $36, $C9, $37, $37, $36, $36, $38, $38, $36, $C9] }
  emit SpcNotes, { events = [$37, $37, $36, $C9, $37, $37, $36, $36, $36, $36, $C9] }

Song_TheSecondTruthFromTheLeft_Phrase02:
  emit SpcLoopStart, { count = $01 }
  emit SpcPan, { pan = $C0 }
  emit SpcChannelVolume, { volume = $64 }
  emit SpcInstrument, { slot = $21 }
  emit SpcPitchModulationOn
  emit SpcOctave, { octave = $06 }
  emit SpcNotes, { events = [$08, $0B, $0B, $0B, $17, $1A, $1A, $1A] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$A0, $CD] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$82, $CD, $35, $19, $19, $08, $0B, $0B, $0B, $17, $1A, $1A] }
  emit SpcNotes, { events = [$1A] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$A0] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$19, $7C] }
  emit SpcLoopEnd
  emit SpcNotes, { events = [$62, $65, $65, $65, $AD, $B0, $B0, $B0, $82, $91, $82, $46] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$AF, $CD, $AF] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$19, $26, $28, $28, $19] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$AF, $91, $CD, $AD, $B0, $B0, $B0, $91, $AF] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$46, $82, $62, $65, $65, $65, $AD, $B0, $B0, $B0, $82, $91] }
  emit SpcNotes, { events = [$82, $46] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$AF, $CD, $AF] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$19, $26, $28, $28, $19] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$AF, $91, $CD, $AD, $B0, $B0, $B0, $AD, $CB] }
  emit SpcLoopStart, { count = $01 }
  emit SpcPan, { pan = $80 }
  emit SpcChannelVolume, { volume = $5F }
  emit SpcInstrument, { slot = $2A }
  emit SpcOctave, { octave = $06 }
  emit SpcPitchModulationOff
  emit SpcNotes, { events = [$73, $73, $73, $73] }
  emit SpcInstrument, { slot = $29 }
  emit SpcNotes, { events = [$73] }
  emit SpcInstrument, { slot = $2A }
  emit SpcNotes, { events = [$73, $73, $73, $73, $73, $73, $73] }
  emit SpcInstrument, { slot = $29 }
  emit SpcNotes, { events = [$73] }
  emit SpcInstrument, { slot = $2A }
  emit SpcNotes, { events = [$73, $73, $73, $73, $73, $73, $73] }
  emit SpcInstrument, { slot = $29 }
  emit SpcNotes, { events = [$73] }
  emit SpcInstrument, { slot = $2A }
  emit SpcNotes, { events = [$73, $73, $73, $75, $75, $75, $75, $75, $75, $75, $75] }
  emit SpcInstrument, { slot = $29 }
  emit SpcNotes, { events = [$73] }
  emit SpcInstrument, { slot = $2A }
  emit SpcNotes, { events = [$73, $73, $73] }
  emit SpcLoopEnd
  emit SpcNotes, { events = [$73, $73, $73, $73] }
  emit SpcInstrument, { slot = $29 }
  emit SpcNotes, { events = [$73] }
  emit SpcInstrument, { slot = $2A }
  emit SpcNotes, { events = [$73, $73, $73, $73, $73, $73, $73] }
  emit SpcInstrument, { slot = $29 }
  emit SpcNotes, { events = [$73] }
  emit SpcInstrument, { slot = $2A }
  emit SpcNotes, { events = [$73, $73, $73, $73, $73, $73, $73] }
  emit SpcInstrument, { slot = $29 }
  emit SpcNotes, { events = [$73] }
  emit SpcInstrument, { slot = $2A }
  emit SpcNotes, { events = [$73, $73, $73, $73, $73, $73, $73] }
  emit SpcInstrument, { slot = $29 }
  emit SpcNotes, { events = [$73] }
  emit SpcInstrument, { slot = $2A }
  emit SpcNotes, { events = [$73] }
  emit SpcInstrument, { slot = $29 }
  emit SpcNotes, { events = [$73] }
  emit SpcInstrument, { slot = $2A }
  emit SpcNotes, { events = [$73, $73, $73, $73, $73] }
  emit SpcInstrument, { slot = $29 }
  emit SpcNotes, { events = [$73] }
  emit SpcInstrument, { slot = $2A }
  emit SpcNotes, { events = [$73, $73, $73, $73, $73, $73, $73] }
  emit SpcInstrument, { slot = $29 }
  emit SpcNotes, { events = [$73] }
  emit SpcInstrument, { slot = $2A }
  emit SpcNotes, { events = [$73, $73, $73, $73, $73, $73, $73] }
  emit SpcInstrument, { slot = $29 }
  emit SpcNotes, { events = [$73] }
  emit SpcInstrument, { slot = $2A }
  emit SpcNotes, { events = [$73, $73] }
  emit SpcInstrument, { slot = $29 }
  emit SpcNotes, { events = [$73] }
  emit SpcInstrument, { slot = $2A }
  emit SpcNotes, { events = [$73, $73, $73, $73] }
  emit SpcInstrument, { slot = $29 }
  emit SpcNotes, { events = [$73] }
  emit SpcInstrument, { slot = $2A }
  emit SpcNotes, { events = [$73, $75, $75, $75, $75] }
  emit SpcInstrument, { slot = $29 }
  emit SpcNotes, { events = [$71, $C4, $CB, $71] }
  emit SpcInstrument, { slot = $2A }
  emit SpcNotes, { events = [$75, $75, $75, $75, $73, $73, $73, $73] }
  emit SpcInstrument, { slot = $29 }
  emit SpcNotes, { events = [$73] }
  emit SpcInstrument, { slot = $2A }
  emit SpcNotes, { events = [$73, $73, $73, $73, $73, $73] }
  emit SpcInstrument, { slot = $29 }
  emit SpcNotes, { events = [$73] }
  emit SpcInstrument, { slot = $2A }
  emit SpcNotes, { events = [$75, $75, $75, $75, $73, $73] }
  emit SpcInstrument, { slot = $29 }
  emit SpcNotes, { events = [$71, $C4, $CA, $C3, $C3, $C8] }
  emit SpcPitchModulationOn
  emit SpcPan, { pan = $A0 }
  emit SpcChannelVolume, { volume = $64 }
  emit SpcInstrument, { slot = $21 }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$53, $CB] }
  emit SpcLoopStart, { count = $0F }
  emit SpcNotes, { events = [$C4] }
  emit SpcLoopEnd
  emit SpcPan, { pan = $80 }
  emit SpcChannelVolume, { volume = $5F }
  emit SpcPitchModulationOff
  emit SpcInstrument, { slot = $29 }
  emit SpcOctave, { octave = $06 }
  emit SpcNotes, { events = [$71, $C4, $CB, $C5] }
  emit SpcChannelVolume, { volume = $5A }
  emit SpcPitchModulationOn
  emit SpcInstrument, { slot = $21 }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$98] }
  emit SpcChannelVolume, { volume = $5F }
  emit SpcPitchModulationOff
  emit SpcInstrument, { slot = $2A }
  emit SpcOctave, { octave = $06 }
  emit SpcNotes, { events = [$73, $73, $73, $73] }
  emit SpcInstrument, { slot = $29 }
  emit SpcNotes, { events = [$73] }
  emit SpcInstrument, { slot = $2A }
  emit SpcNotes, { events = [$73, $73, $73, $73, $73, $73, $73] }
  emit SpcInstrument, { slot = $29 }
  emit SpcNotes, { events = [$73] }
  emit SpcInstrument, { slot = $2A }
  emit SpcNotes, { events = [$73, $73, $73, $73, $73, $73, $73] }
  emit SpcInstrument, { slot = $29 }
  emit SpcNotes, { events = [$73] }
  emit SpcInstrument, { slot = $2A }
  emit SpcNotes, { events = [$73, $73, $73, $73, $73] }
  emit SpcInstrument, { slot = $29 }
  emit SpcNotes, { events = [$75] }
  emit SpcInstrument, { slot = $2A }
  emit SpcNotes, { events = [$75, $75, $75, $73] }
  emit SpcInstrument, { slot = $29 }
  emit SpcNotes, { events = [$71] }
  emit SpcInstrument, { slot = $2A }
  emit SpcNotes, { events = [$73, $73, $73, $73, $73] }
  emit SpcInstrument, { slot = $29 }
  emit SpcNotes, { events = [$73] }
  emit SpcInstrument, { slot = $2A }
  emit SpcNotes, { events = [$73, $73, $73, $73, $73, $73, $73] }
  emit SpcInstrument, { slot = $29 }
  emit SpcNotes, { events = [$73] }
  emit SpcInstrument, { slot = $2A }
  emit SpcNotes, { events = [$73, $73, $73, $73, $73, $73, $73] }
  emit SpcInstrument, { slot = $29 }
  emit SpcNotes, { events = [$73] }
  emit SpcInstrument, { slot = $2A }
  emit SpcNotes, { events = [$73, $73, $73, $71] }
  emit SpcInstrument, { slot = $2A }
  emit SpcNotes, { events = [$75, $75, $75, $75] }
  emit SpcInstrument, { slot = $29 }
  emit SpcNotes, { events = [$73, $71] }
  emit SpcInstrument, { slot = $2A }
  emit SpcNotes, { events = [$73, $73, $73, $73, $73, $73] }
  emit SpcInstrument, { slot = $29 }
  emit SpcNotes, { events = [$73] }
  emit SpcInstrument, { slot = $2A }
  emit SpcNotes, { events = [$73, $73, $73, $73, $73, $73, $73] }
  emit SpcInstrument, { slot = $29 }
  emit SpcNotes, { events = [$73] }
  emit SpcInstrument, { slot = $2A }
  emit SpcNotes, { events = [$73, $73, $73, $73, $73, $CA, $73, $73, $75, $75, $75, $75] }
  emit SpcNotes, { events = [$75, $75, $75, $75] }
  emit SpcInstrument, { slot = $29 }
  emit SpcNotes, { events = [$73] }
  emit SpcInstrument, { slot = $2A }
  emit SpcNotes, { events = [$73, $73, $73] }
  emit SpcLoopStart, { count = $09 }
  emit SpcNotes, { events = [$75, $75, $75, $75, $73, $73] }
  emit SpcInstrument, { slot = $29 }
  emit SpcNotes, { events = [$73] }
  emit SpcInstrument, { slot = $2A }
  emit SpcNotes, { events = [$73, $73, $73, $CD, $73, $73, $73] }
  emit SpcInstrument, { slot = $29 }
  emit SpcNotes, { events = [$73] }
  emit SpcInstrument, { slot = $2A }
  emit SpcNotes, { events = [$73, $73, $73, $75, $75, $75, $75, $73, $73] }
  emit SpcInstrument, { slot = $29 }
  emit SpcNotes, { events = [$73] }
  emit SpcInstrument, { slot = $2A }
  emit SpcNotes, { events = [$73, $73, $73, $CD, $73, $73, $73] }
  emit SpcInstrument, { slot = $29 }
  emit SpcNotes, { events = [$71] }
  emit SpcInstrument, { slot = $2A }
  emit SpcNotes, { events = [$73, $73] }
  emit SpcLoopEnd
  emit SpcNotes, { events = [$73, $CA, $73, $CA, $73, $CA, $73, $CA, $73, $CA, $73, $CA] }
  emit SpcNotes, { events = [$73, $CA, $73, $CB, $75, $75, $73, $CD, $73, $73, $CD, $73] }
  emit SpcNotes, { events = [$73, $CD, $73, $73, $CD, $73, $73, $CA] }
  emit SpcInstrument, { slot = $29 }
  emit SpcNotes, { events = [$73] }
  emit SpcInstrument, { slot = $2A }
  emit SpcNotes, { events = [$73, $73] }
  emit SpcInstrument, { slot = $29 }
  emit SpcNotes, { events = [$71] }
  emit SpcInstrument, { slot = $2A }
  emit SpcNotes, { events = [$73, $73, $73, $73, $73] }
  emit SpcInstrument, { slot = $29 }
  emit SpcNotes, { events = [$71] }
  emit SpcInstrument, { slot = $2A }
  emit SpcNotes, { events = [$75, $75, $75, $75, $73] }
  emit SpcInstrument, { slot = $29 }
  emit SpcNotes, { events = [$73] }
  emit SpcLoopStart, { count = $06 }
  emit SpcInstrument, { slot = $2A }
  emit SpcNotes, { events = [$73, $73, $73, $73] }
  emit SpcInstrument, { slot = $29 }
  emit SpcNotes, { events = [$73] }
  emit SpcInstrument, { slot = $2A }
  emit SpcNotes, { events = [$73, $73, $73, $73, $73, $73, $73] }
  emit SpcInstrument, { slot = $29 }
  emit SpcNotes, { events = [$73] }
  emit SpcInstrument, { slot = $2A }
  emit SpcNotes, { events = [$73, $73, $73] }
  emit SpcLoopEnd
  emit SpcNotes, { events = [$73, $73, $73, $73] }
  emit SpcInstrument, { slot = $29 }
  emit SpcNotes, { events = [$73] }
  emit SpcInstrument, { slot = $2A }
  emit SpcNotes, { events = [$73, $73, $73, $73, $73, $73, $73] }
  emit SpcInstrument, { slot = $29 }
  emit SpcNotes, { events = [$74, $74, $74, $74, $74, $74] }
  emit SpcJump, { target = (Song_TheSecondTruthFromTheLeft_Phrase02 & $FFFF) }

Song_TheSecondTruthFromTheLeft_Channel3:
  emit SpcPan, { pan = $A0 }
  emit SpcChannelVolume, { volume = $69 }
  emit SpcInstrument, { slot = $20 }
  emit SpcPitchModulationOn
  emit SpcNotes, { events = [$C5] }
  emit SpcOctave, { octave = $04 }
  emit SpcNotes, { events = [$A7, $B5] }
  emit SpcPan, { pan = $80 }
  emit SpcChannelVolume, { volume = $64 }
  emit SpcInstrument, { slot = $21 }
  emit SpcOctaveIncrement
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$7F, $A2] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$1B] }
  emit SpcChannelVolume, { volume = $73 }
  emit SpcInstrument, { slot = $27 }
  emit SpcOctaveDecrement
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$37, $37, $36, $C9, $37, $37, $36, $36, $36, $37, $CA, $37] }
  emit SpcNotes, { events = [$37, $36, $C9, $37, $37, $36, $36, $36] }
  emit SpcChannelVolume, { volume = $69 }
  emit SpcInstrument, { slot = $20 }
  emit SpcNotes, { events = [$29, $38, $47, $56, $65, $74] }

Song_TheSecondTruthFromTheLeft_Phrase03:
  emit SpcPan, { pan = $B0 }
  emit SpcPitchModulationOn
  emit SpcChannelVolume, { volume = $64 }
  emit SpcInstrument, { slot = $21 }
  emit SpcOctave, { octave = $05 }
  emit SpcNotes, { events = [$80, $83, $83, $83, $80, $83, $83, $83, $73, $CD] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$55, $CD, $08] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$A0, $A0, $80, $83, $83, $83, $80, $83, $83, $83, $64, $AF] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$31] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$80, $83, $83, $83, $80, $83, $83, $83, $73, $CD] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$55, $CD, $08] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$A0, $A0, $80, $83, $83, $83, $80, $83, $83, $83, $64, $AF] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$31, $35, $38, $38, $38, $62, $65, $65, $65, $46, $46, $46] }
  emit SpcNotes, { events = [$28] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$82, $CD, $82, $91, $8F, $91, $91, $91, $91, $64, $CD, $80] }
  emit SpcNotes, { events = [$83, $83, $83, $64, $82, $AF] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$46, $35, $38, $38, $38, $62, $65, $65, $65, $46, $46, $46] }
  emit SpcNotes, { events = [$28] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$82, $CD, $82, $91, $8F, $91, $91, $91, $91, $64, $CD, $62] }
  emit SpcNotes, { events = [$65, $65, $65, $62, $CB] }
  emit SpcLoopStart, { count = $01 }
  emit SpcPan, { pan = $80 }
  emit SpcChannelVolume, { volume = $7D }
  emit SpcInstrument, { slot = $28 }
  emit SpcOctave, { octave = $05 }
  emit SpcNotes, { events = [$82, $82] }
  emit SpcPitchModulationOff
  emit SpcInstrument, { slot = $27 }
  emit SpcNotes, { events = [$82, $82] }
  emit SpcInstrument, { slot = $28 }
  emit SpcNotes, { events = [$82, $82] }
  emit SpcInstrument, { slot = $27 }
  emit SpcNotes, { events = [$82, $82] }
  emit SpcInstrument, { slot = $28 }
  emit SpcNotes, { events = [$82, $82] }
  emit SpcInstrument, { slot = $27 }
  emit SpcNotes, { events = [$82, $82] }
  emit SpcInstrument, { slot = $28 }
  emit SpcNotes, { events = [$82] }
  emit SpcInstrument, { slot = $27 }
  emit SpcNotes, { events = [$37, $82, $82] }
  emit SpcInstrument, { slot = $28 }
  emit SpcNotes, { events = [$82, $82] }
  emit SpcInstrument, { slot = $27 }
  emit SpcNotes, { events = [$82, $82] }
  emit SpcInstrument, { slot = $28 }
  emit SpcNotes, { events = [$82, $82] }
  emit SpcInstrument, { slot = $27 }
  emit SpcNotes, { events = [$82, $82] }
  emit SpcInstrument, { slot = $28 }
  emit SpcNotes, { events = [$82, $82] }
  emit SpcInstrument, { slot = $27 }
  emit SpcNotes, { events = [$82] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$19, $0A] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$82, $37] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$A0] }
  emit SpcLoopEnd
  emit SpcOctave, { octave = $05 }
  emit SpcInstrument, { slot = $28 }
  emit SpcNotes, { events = [$AF, $AF] }
  emit SpcInstrument, { slot = $27 }
  emit SpcNotes, { events = [$AF, $AF] }
  emit SpcInstrument, { slot = $28 }
  emit SpcNotes, { events = [$91, $91] }
  emit SpcInstrument, { slot = $27 }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$19, $19] }
  emit SpcInstrument, { slot = $28 }
  emit SpcNotes, { events = [$28, $28] }
  emit SpcInstrument, { slot = $27 }
  emit SpcNotes, { events = [$28, $28] }
  emit SpcInstrument, { slot = $28 }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$AF, $AF] }
  emit SpcInstrument, { slot = $27 }
  emit SpcNotes, { events = [$AF] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$64] }
  emit SpcInstrument, { slot = $28 }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$91, $91] }
  emit SpcInstrument, { slot = $27 }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$19, $19] }
  emit SpcInstrument, { slot = $28 }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$64, $64] }
  emit SpcInstrument, { slot = $27 }
  emit SpcNotes, { events = [$91, $64] }
  emit SpcInstrument, { slot = $28 }
  emit SpcNotes, { events = [$46, $46] }
  emit SpcInstrument, { slot = $27 }
  emit SpcNotes, { events = [$46, $46] }
  emit SpcInstrument, { slot = $28 }
  emit SpcNotes, { events = [$46, $46] }
  emit SpcInstrument, { slot = $27 }
  emit SpcNotes, { events = [$46, $46] }
  emit SpcInstrument, { slot = $28 }
  emit SpcNotes, { events = [$AF, $AF] }
  emit SpcInstrument, { slot = $27 }
  emit SpcNotes, { events = [$AF, $AF] }
  emit SpcInstrument, { slot = $28 }
  emit SpcNotes, { events = [$91, $91] }
  emit SpcInstrument, { slot = $27 }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$19, $19] }
  emit SpcInstrument, { slot = $28 }
  emit SpcNotes, { events = [$28, $28] }
  emit SpcInstrument, { slot = $27 }
  emit SpcNotes, { events = [$28, $28] }
  emit SpcInstrument, { slot = $28 }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$AF, $AF] }
  emit SpcInstrument, { slot = $27 }
  emit SpcNotes, { events = [$AF] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$64] }
  emit SpcInstrument, { slot = $28 }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$91, $91] }
  emit SpcInstrument, { slot = $27 }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$19, $19] }
  emit SpcInstrument, { slot = $28 }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$55, $55] }
  emit SpcInstrument, { slot = $27 }
  emit SpcNotes, { events = [$91, $64] }
  emit SpcInstrument, { slot = $28 }
  emit SpcNotes, { events = [$AF, $AF] }
  emit SpcInstrument, { slot = $27 }
  emit SpcNotes, { events = [$AF, $AF] }
  emit SpcInstrument, { slot = $28 }
  emit SpcNotes, { events = [$AD] }
  emit SpcInstrument, { slot = $27 }
  emit SpcNotes, { events = [$AF, $AF, $C3, $C8, $82] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$82] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$82] }
  emit SpcADSRSustainRate, { value = $08 }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$5B, $BC, $CD] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$37] }
  emit SpcInstrument, { slot = $28 }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$37] }
  emit SpcInstrument, { slot = $27 }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$55, $62, $CD, $64] }
  emit SpcInstrument, { slot = $28 }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$64] }
  emit SpcInstrument, { slot = $27 }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$82, $9E, $CD, $A0] }
  emit SpcInstrument, { slot = $28 }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$A0] }
  emit SpcInstrument, { slot = $27 }
  emit SpcNotes, { events = [$0A, $16, $CD, $0A, $CD] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$A0, $CD] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$82, $55, $19, $CD, $37] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$82, $37, $55, $C5] }
  emit SpcInstrument, { slot = $28 }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$55] }
  emit SpcInstrument, { slot = $27 }
  emit SpcNotes, { events = [$0A, $55, $CD] }
  emit SpcInstrument, { slot = $28 }
  emit SpcNotes, { events = [$A0] }
  emit SpcInstrument, { slot = $27 }
  emit SpcNotes, { events = [$37, $82] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0A, $C8] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$55, $CA, $C4, $C4, $C4, $C4, $C4, $C4, $C4, $C4] }
  emit SpcLoopStart, { count = $01 }
  emit SpcPan, { pan = $40 }
  emit SpcChannelVolume, { volume = $28 }
  emit SpcPitchModulationOn
  emit SpcInstrument, { slot = $26 }
  emit SpcOctave, { octave = $06 }
  emit SpcNotes, { events = [$5F, $14, $5F] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$AA] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$41, $14, $5F, $14, $5F] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$AA] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$44, $35, $14] }
  emit SpcLoopEnd
  emit SpcNotes, { events = [$C3] }
  emit SpcPan, { pan = $80 }
  emit SpcChannelVolume, { volume = $69 }
  emit SpcInstrument, { slot = $20 }
  emit SpcNotes, { events = [$C5] }
  emit SpcOctaveDecrement
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$98] }
  emit SpcPitchModulationOff
  emit SpcChannelVolume, { volume = $7D }
  emit SpcInstrument, { slot = $27 }
  emit SpcOctave, { octave = $05 }
  emit SpcNotes, { events = [$64] }
  emit SpcInstrument, { slot = $28 }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$64] }
  emit SpcOctaveDecrement
  emit SpcInstrument, { slot = $27 }
  emit SpcNotes, { events = [$82] }
  emit SpcInstrument, { slot = $28 }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$82] }
  emit SpcInstrument, { slot = $27 }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$A0] }
  emit SpcInstrument, { slot = $28 }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$A0] }
  emit SpcInstrument, { slot = $27 }
  emit SpcNotes, { events = [$0A, $17] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$19] }
  emit SpcOctaveDecrement
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$82, $19, $55, $64, $73, $82] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$73] }
  emit SpcInstrument, { slot = $28 }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$82] }
  emit SpcInstrument, { slot = $27 }
  emit SpcNotes, { events = [$0A] }
  emit SpcInstrument, { slot = $28 }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0A] }
  emit SpcInstrument, { slot = $27 }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$37, $55, $82, $9E, $28, $A0] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$28, $37, $28] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$A0, $55] }
  emit SpcOctave, { octave = $05 }
  emit SpcNotes, { events = [$64] }
  emit SpcInstrument, { slot = $28 }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$64] }
  emit SpcOctaveDecrement
  emit SpcInstrument, { slot = $27 }
  emit SpcNotes, { events = [$82] }
  emit SpcInstrument, { slot = $28 }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$82] }
  emit SpcInstrument, { slot = $27 }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$A0] }
  emit SpcInstrument, { slot = $28 }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$A0] }
  emit SpcInstrument, { slot = $27 }
  emit SpcNotes, { events = [$0A, $17] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$19] }
  emit SpcOctaveDecrement
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$82, $19, $55, $64, $73, $82] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$73] }
  emit SpcInstrument, { slot = $28 }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$82] }
  emit SpcInstrument, { slot = $27 }
  emit SpcNotes, { events = [$0A] }
  emit SpcInstrument, { slot = $28 }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0A] }
  emit SpcInstrument, { slot = $27 }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$37, $46, $55, $82, $9F, $CE] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0A, $28, $46, $61, $8C, $82, $61, $41, $28] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$AC] }
  emit SpcInstrument, { slot = $28 }
  emit SpcOctaveIncrement
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$11] }
  emit SpcInstrument, { slot = $27 }
  emit SpcOctaveDecrement
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$11] }
  emit SpcInstrument, { slot = $28 }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$37, $C0, $C4, $CB, $CF, $C3, $C3, $C4] }
  emit SpcInstrument, { slot = $27 }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$66, $84] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$1B, $66, $82, $CD] }
  emit SpcLoopStart, { count = $01 }
  emit SpcInstrument, { slot = $28 }
  emit SpcOctave, { octave = $05 }
  emit SpcNotes, { events = [$64] }
  emit SpcInstrument, { slot = $27 }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$64, $AF] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$19, $46, $19, $64, $46, $CD, $19, $CD, $46] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$AF] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$19] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$A0, $91] }
  emit SpcInstrument, { slot = $28 }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$64] }
  emit SpcInstrument, { slot = $27 }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$64, $AF] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$19, $46, $19, $64, $46, $CD, $19, $CD, $46] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$91, $CD, $55, $CD] }
  emit SpcLoopEnd
  emit SpcLoopStart, { count = $01 }
  emit SpcInstrument, { slot = $28 }
  emit SpcOctave, { octave = $05 }
  emit SpcNotes, { events = [$64] }
  emit SpcInstrument, { slot = $27 }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$64, $AF] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$19, $46, $19, $64, $46, $CD, $19, $CD, $46, $37, $46] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$AF, $82] }
  emit SpcInstrument, { slot = $28 }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$64] }
  emit SpcInstrument, { slot = $27 }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$64, $AF] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$19, $46, $19, $64, $46, $CD, $19, $CD, $46, $37, $CD] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$91, $CD] }
  emit SpcLoopEnd
  emit SpcLoopStart, { count = $01 }
  emit SpcInstrument, { slot = $28 }
  emit SpcOctave, { octave = $05 }
  emit SpcNotes, { events = [$82] }
  emit SpcInstrument, { slot = $27 }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$82] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$19, $37, $64, $37, $82, $64, $CD, $37, $CD, $64, $19, $37] }
  emit SpcNotes, { events = [$0A] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$AF] }
  emit SpcInstrument, { slot = $28 }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$82] }
  emit SpcInstrument, { slot = $27 }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$82] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$19, $37, $64, $37, $82, $64, $CD, $37, $CD, $64] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$AF, $CD, $73, $CD] }
  emit SpcLoopEnd
  emit SpcLoopStart, { count = $01 }
  emit SpcInstrument, { slot = $28 }
  emit SpcOctave, { octave = $05 }
  emit SpcNotes, { events = [$82] }
  emit SpcInstrument, { slot = $27 }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$82] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$19, $37, $64, $37, $82, $64, $CD, $37, $CD, $64, $55, $64] }
  emit SpcNotes, { events = [$19] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$A0] }
  emit SpcInstrument, { slot = $28 }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$82] }
  emit SpcInstrument, { slot = $27 }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$82] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$19, $37, $64, $37, $82, $64, $CD, $37, $CD, $64, $55, $CD] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$AF, $CD] }
  emit SpcLoopEnd
  emit SpcNotes, { events = [$82, $CB, $82] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$19] }
  emit SpcInstrument, { slot = $28 }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$37] }
  emit SpcInstrument, { slot = $27 }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$64, $82] }
  emit SpcInstrument, { slot = $28 }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$AF] }
  emit SpcInstrument, { slot = $27 }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$A0] }
  emit SpcInstrument, { slot = $28 }
  emit SpcOctaveIncrement
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$19] }
  emit SpcInstrument, { slot = $27 }
  emit SpcOctaveDecrement
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$82, $55] }
  emit SpcInstrument, { slot = $28 }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$64] }
  emit SpcInstrument, { slot = $27 }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$19] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$AF] }
  emit SpcInstrument, { slot = $28 }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$82, $CD] }
  emit SpcInstrument, { slot = $27 }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$65, $83, $A1] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$1A, $38, $56, $83, $B0] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$1A, $65, $56, $83, $56, $38, $1A, $38, $1A, $65] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$B0, $A1, $83] }
  emit SpcInstrument, { slot = $28 }
  emit SpcNotes, { events = [$AF, $CD] }
  emit SpcInstrument, { slot = $27 }
  emit SpcNotes, { events = [$55] }
  emit SpcInstrument, { slot = $28 }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$64, $CD] }
  emit SpcInstrument, { slot = $27 }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$19] }
  emit SpcInstrument, { slot = $28 }
  emit SpcNotes, { events = [$82] }
  emit SpcInstrument, { slot = $27 }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$A3] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$1C, $67] }
  emit SpcInstrument, { slot = $28 }
  emit SpcNotes, { events = [$AF] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$19, $CD] }
  emit SpcInstrument, { slot = $27 }
  emit SpcOctaveDecrement
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$A0] }
  emit SpcInstrument, { slot = $28 }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$64, $CB] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$A0] }
  emit SpcInstrument, { slot = $27 }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$AF] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$64] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$AF, $A0] }
  emit SpcInstrument, { slot = $28 }
  emit SpcNotes, { events = [$64] }
  emit SpcOctaveIncrement
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$19] }
  emit SpcOctaveDecrement
  emit SpcInstrument, { slot = $27 }
  emit SpcNotes, { events = [$37, $64, $82, $55, $64, $57, $66, $56, $38] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$A1] }
  emit SpcInstrument, { slot = $28 }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$35, $C3, $C3, $C3, $C4] }
  emit SpcInstrument, { slot = $27 }
  emit SpcDelayedPitchParameter, { parameters = [$3F, $F5] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$7D] }
  emit SpcLoopStart, { count = $01 }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$82] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$19, $19, $19, $82, $19, $19] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$80] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$19, $19, $19, $82, $19, $82, $19] }
  emit SpcLoopEnd
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$A0] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$37, $37, $37, $A0, $37, $37] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$9E] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$37, $37, $37, $A0, $37, $A0, $37] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$A0] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$37, $37, $37, $A0, $37, $37] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$9E] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$37, $37, $37, $A0, $37] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$28] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$A0] }
  emit SpcJump, { target = (Song_TheSecondTruthFromTheLeft_Phrase03 & $FFFF) }

Song_TheSecondTruthFromTheLeft_Channel4:
  emit SpcPan, { pan = $C0 }
  emit SpcChannelVolume, { volume = $46 }
  emit SpcInstrument, { slot = $22 }
  emit SpcPitchModulationOn
  emit SpcNotes, { events = [$C4] }
  emit SpcOctave, { octave = $05 }
  emit SpcNotes, { events = [$32, $B4] }
  emit SpcLoopStart, { count = $01 }
  emit SpcPan, { pan = $80 }
  emit SpcChannelVolume, { volume = $64 }
  emit SpcInstrument, { slot = $21 }
  emit SpcNotes, { events = [$A0, $A0, $9F, $C9, $A0, $A0, $9F, $9F, $9F, $9F, $C9] }
  emit SpcLoopEnd

Song_TheSecondTruthFromTheLeft_Phrase04:
  emit SpcLoopStart, { count = $01 }
  emit SpcPan, { pan = $80 }
  emit SpcChannelVolume, { volume = $2D }
  emit SpcInstrument, { slot = $26 }
  emit SpcOctave, { octave = $07 }
  emit SpcNotes, { events = [$05] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$32, $7D, $14] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$05] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$32, $80] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$31] }
  emit SpcLoopEnd
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$5F, $AA, $80, $44] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$AF, $CA] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$8C, $41, $5F] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$14] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$AA, $5F, $80, $44] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$AF, $CA] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$8C, $5F, $AA, $C8] }
  emit SpcPan, { pan = $80 }
  emit SpcPitchSlide, { parameters = [$60, $FA] }
  emit SpcLoopStart, { count = $03 }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$82] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$37, $82, $19] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$82] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$82, $37] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$82] }
  emit SpcOctaveIncrement
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$19, $0A] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$82, $37] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$82] }
  emit SpcOctaveIncrement
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0A] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$82, $37] }
  emit SpcLoopEnd
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$AF] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$46, $AF, $64] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$AF] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$AF, $46] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$AF] }
  emit SpcOctaveIncrement
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$46, $28] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$91, $46] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$AF, $CD] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$46, $19] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$AF] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$46, $AF, $64] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$AF] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$AF, $46] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$AF] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$28, $91, $AF, $82, $46] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$91] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$46, $82] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$AF] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$46, $AF, $64] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$AF] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$AF, $46] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$AF] }
  emit SpcOctaveIncrement
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$46, $28] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$91, $46] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$AF, $CD] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$46, $19] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$AF] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$46, $AF, $64] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$AF] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$AF, $46] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$AF] }
  emit SpcOctaveIncrement
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$28, $19] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$91, $46] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$AD, $CB, $C3, $C8] }
  emit SpcPitchSlideOff
  emit SpcPan, { pan = $A0 }
  emit SpcNotes, { events = [$CB, $A0] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0A, $19, $55, $82, $55] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$19, $0A] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$A0, $64, $37, $19] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$A0, $64, $35, $C4, $CA, $C3, $C5] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$82, $73, $55, $82, $73, $55, $37, $55, $C8, $53, $3B, $2C] }
  emit SpcNotes, { events = [$0E] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$A4, $86, $77, $59, $D1, $C4, $C4, $C4, $C4, $C4, $C4, $C4] }
  emit SpcNotes, { events = [$C4] }
  emit SpcOctaveIncrement
  emit SpcLoopStart, { count = $01 }
  emit SpcPan, { pan = $60 }
  emit SpcChannelVolume, { volume = $19 }
  emit SpcNotes, { events = [$CB, $5F, $14, $62, $BC] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$AA] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$41, $17, $BC, $5F, $14, $62, $BC] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$AA] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$44, $35, $17] }
  emit SpcLoopEnd
  emit SpcPan, { pan = $80 }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$14, $0A] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$9D, $7D, $64, $55, $19, $CD, $32, $19, $07] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$98, $C3, $C5] }
  emit SpcChannelVolume, { volume = $64 }
  emit SpcInstrument, { slot = $21 }
  emit SpcNotes, { events = [$98, $C3, $C3, $C8] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$82, $61, $7D, $46, $AC] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$10, $BB, $C1, $1C, $2B, $37, $C0, $C4, $CB, $CF, $C3, $C3] }
  emit SpcChannelVolume, { volume = $2D }
  emit SpcInstrument, { slot = $26 }
  emit SpcNotes, { events = [$C4] }
  emit SpcOctaveDecrement
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$1B, $66, $84] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$1B] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$39, $39, $CD, $C3, $C3, $C3, $C3, $C3, $C3, $C3, $C3, $C3] }
  emit SpcNotes, { events = [$C3, $C3, $C3, $C3, $C3, $C3, $C3] }
  emit SpcChannelVolume, { volume = $7D }
  emit SpcInstrument, { slot = $27 }
  emit SpcOctave, { octave = $04 }
  emit SpcNotes, { events = [$D1] }
  emit SpcPitchModulationOff
  emit SpcNotes, { events = [$82, $CB, $82] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$19] }
  emit SpcInstrument, { slot = $28 }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$37] }
  emit SpcInstrument, { slot = $27 }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$64, $82] }
  emit SpcInstrument, { slot = $28 }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$AF] }
  emit SpcInstrument, { slot = $27 }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$A0] }
  emit SpcInstrument, { slot = $28 }
  emit SpcOctaveIncrement
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$19] }
  emit SpcInstrument, { slot = $27 }
  emit SpcOctaveDecrement
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$82, $55] }
  emit SpcInstrument, { slot = $28 }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$64] }
  emit SpcInstrument, { slot = $27 }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$19] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$AF] }
  emit SpcInstrument, { slot = $28 }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$82, $CD] }
  emit SpcInstrument, { slot = $27 }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$65, $83, $A1] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$1A, $38, $56, $83, $B0] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$1A, $65, $56, $83, $56, $38, $1A, $38, $1A, $65] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$B0, $A1, $83] }
  emit SpcInstrument, { slot = $28 }
  emit SpcNotes, { events = [$AF, $CD] }
  emit SpcInstrument, { slot = $27 }
  emit SpcNotes, { events = [$55] }
  emit SpcInstrument, { slot = $28 }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$64, $CD] }
  emit SpcInstrument, { slot = $27 }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$19] }
  emit SpcInstrument, { slot = $28 }
  emit SpcNotes, { events = [$82] }
  emit SpcInstrument, { slot = $27 }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$A3] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$1C, $67] }
  emit SpcInstrument, { slot = $28 }
  emit SpcNotes, { events = [$AF] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$19, $CD] }
  emit SpcInstrument, { slot = $27 }
  emit SpcOctaveDecrement
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$A0] }
  emit SpcInstrument, { slot = $28 }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$64, $CB] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$A0] }
  emit SpcInstrument, { slot = $27 }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$AF] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$64] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$AF, $A0] }
  emit SpcInstrument, { slot = $28 }
  emit SpcNotes, { events = [$64] }
  emit SpcOctaveIncrement
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$19] }
  emit SpcOctaveDecrement
  emit SpcInstrument, { slot = $27 }
  emit SpcNotes, { events = [$37, $64, $82, $55, $64, $57, $66, $56, $38] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$A1] }
  emit SpcInstrument, { slot = $28 }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$37, $C0, $C2] }
  emit SpcPan, { pan = $40 }
  emit SpcChannelVolume, { volume = $69 }
  emit SpcPitchModulationOn
  emit SpcInstrument, { slot = $20 }
  emit SpcOctave, { octave = $05 }
  emit SpcNotes, { events = [$34, $4D, $BE, $C8, $34, $4C, $BE, $52, $6B, $BE, $C8, $52] }
  emit SpcNotes, { events = [$6A, $BE, $70, $7A, $BE, $A0, $82, $A0, $82, $70, $79, $BE] }
  emit SpcNotes, { events = [$7F, $98, $BE] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0A] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$A0] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0A] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$A0, $7F, $98, $BE] }
  emit SpcPan, { pan = $80 }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$29, $38, $47, $56, $65, $74] }
  emit SpcJump, { target = (Song_TheSecondTruthFromTheLeft_Phrase04 & $FFFF) }

Song_TheSecondTruthFromTheLeft_Channel5:
  emit SpcPan, { pan = $40 }
  emit SpcChannelVolume, { volume = $46 }
  emit SpcInstrument, { slot = $22 }
  emit SpcPitchModulationOn
  emit SpcNotes, { events = [$C3] }
  emit SpcOctave, { octave = $05 }
  emit SpcNotes, { events = [$4B] }
  emit SpcPan, { pan = $80 }
  emit SpcNotes, { events = [$82, $82, $81, $C9, $82, $82, $81, $81, $81, $81, $C9, $73] }
  emit SpcNotes, { events = [$73, $72, $C9, $73, $73, $72, $72, $72, $29, $38, $47, $56] }
  emit SpcNotes, { events = [$65, $74] }

Song_TheSecondTruthFromTheLeft_Phrase05:
  emit SpcLoopStart, { count = $01 }
  emit SpcPan, { pan = $80 }
  emit SpcChannelVolume, { volume = $46 }
  emit SpcInstrument, { slot = $22 }
  emit SpcOctave, { octave = $05 }
  emit SpcNotes, { events = [$80, $37, $82, $9E] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$37] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$A0, $82, $CD] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$82, $CD] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$0A] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$A0] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$73, $37, $80, $37, $82, $9E] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$37] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$A0, $82, $19] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$7D, $35] }
  emit SpcLoopEnd
  emit SpcNotes, { events = [$AA] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$14, $28, $46, $64, $91, $82, $CD, $28] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$91, $AD] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$17] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$8F, $46, $CD] }
  emit SpcChannelVolume, { volume = $50 }
  emit SpcInstrument, { slot = $23 }
  emit SpcOctaveIncrement
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$91] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$46, $2A, $48, $2A, $1B, $28, $19] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$91, $46] }
  emit SpcChannelVolume, { volume = $46 }
  emit SpcInstrument, { slot = $22 }
  emit SpcOctaveDecrement
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$AA] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$14, $28, $46, $64, $91, $82, $CD, $28] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$91, $71, $28, $73, $8F, $46, $CD, $AF] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$46, $64, $91, $AD, $CB] }
  emit SpcLoopStart, { count = $01 }
  emit SpcPan, { pan = $A0 }
  emit SpcChannelVolume, { volume = $64 }
  emit SpcInstrument, { slot = $21 }
  emit SpcOctave, { octave = $06 }
  emit SpcNotes, { events = [$08, $0B, $0B, $0B, $17, $1A, $1A, $1A] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$A0, $CD] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$19, $CD, $08] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$A0, $A0] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$08, $0B, $0B, $0B, $17, $1A, $1A, $1A] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$A0] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$19, $7C] }
  emit SpcLoopEnd
  emit SpcNotes, { events = [$62, $65, $65, $65, $AD, $B0, $B0, $B0, $82, $91, $82, $46] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$AF, $CD, $AF] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$19, $26, $28, $28, $19] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$AF, $91, $CD, $AD, $B0, $B0, $B0, $91, $AF] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$46, $82, $62, $65, $65, $65, $AD, $B0, $B0, $B0, $82, $91] }
  emit SpcNotes, { events = [$82, $46] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$AF, $CD, $AF] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$19, $26, $28, $28, $19] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$AF, $91, $CD, $AD, $B0, $B0, $B0, $AD, $CB] }
  emit SpcPan, { pan = $80 }
  emit SpcChannelVolume, { volume = $46 }
  emit SpcInstrument, { slot = $22 }
  emit SpcOctave, { octave = $06 }
  emit SpcNotes, { events = [$82, $37] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$82, $A0] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$19] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$A0] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$19, $0A, $37, $A0, $82, $37, $19] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$A0, $82, $37] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$82, $CA] }
  emit SpcOctaveIncrement
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$35, $CD, $10, $BC, $CD] }
  emit SpcChannelVolume, { volume = $73 }
  emit SpcInstrument, { slot = $2B }
  emit SpcOctave, { octave = $05 }
  emit SpcNotes, { events = [$64, $CD, $82, $9E, $CD, $A0, $CD] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0A, $17, $CD, $19, $CD, $37, $50, $37, $CD, $19, $CD, $82] }
  emit SpcNotes, { events = [$55, $19, $37, $0A] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$82, $37, $55, $CD, $55, $A0] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0A, $55, $A0] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0A, $55] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$82, $73, $55, $82, $73, $55, $37, $55, $C8] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$53, $3B, $2C, $0E] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$A4, $86, $77, $59, $D1] }
  emit SpcLoopStart, { count = $03 }
  emit SpcChannelVolume, { volume = $46 }
  emit SpcInstrument, { slot = $22 }
  emit SpcOctave, { octave = $05 }
  emit SpcNotes, { events = [$4F, $0A] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$55] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$35, $71, $9A, $82, $73, $53, $35] }
  emit SpcLoopEnd
  emit SpcNotes, { events = [$5E, $19, $64, $80, $AD] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$13] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$62, $AF, $A0, $80, $5E, $19, $64, $80, $AD] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$13, $44, $37, $19] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$AD, $5E, $19, $64, $80, $AD] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$13] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$62, $AF, $A0, $80, $5E, $19, $64, $80, $AD] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$13, $44, $37, $46, $62] }
  emit SpcPan, { pan = $B0 }
  emit SpcChannelVolume, { volume = $69 }
  emit SpcInstrument, { slot = $20 }
  emit SpcOctave, { octave = $07 }
  emit SpcNotes, { events = [$14, $0A] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$9D, $7D, $64, $55, $19] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$55] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$32, $19, $07] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$4D] }
  emit SpcOctaveIncrement
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$14, $0A] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$9D, $7D, $64, $55, $19] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$55] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$32, $19, $07] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$A0] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$55, $A0] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$28, $37, $28] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$A0, $55] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$14, $0A] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$9D, $7D, $64, $55, $19] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$55] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$32, $19, $07] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$A0, $CD] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0A, $28, $46, $61, $8C, $82, $61, $7D, $46, $AC] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0F] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$A0, $C0, $C4, $CB, $CF, $C3, $C3] }
  emit SpcPan, { pan = $80 }
  emit SpcChannelVolume, { volume = $46 }
  emit SpcInstrument, { slot = $26 }
  emit SpcNotes, { events = [$C4, $CF] }
  emit SpcOctave, { octave = $05 }
  emit SpcNotes, { events = [$1B, $66, $84] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$1B, $39, $CD] }
  emit SpcLoopStart, { count = $03 }
  emit SpcPan, { pan = $60 }
  emit SpcOctave, { octave = $05 }
  emit SpcChannelVolume, { volume = $73 }
  emit SpcInstrument, { slot = $2B }
  emit SpcNotes, { events = [$79, $BC, $64, $CD, $7F, $64, $C4] }
  emit SpcLoopEnd
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$34, $C0, $C4, $CF, $C3, $C4, $CD, $37, $CD] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$82, $CB, $A0, $C4, $CD, $C8, $37, $37, $CD, $37, $C5, $C8] }
  emit SpcNotes, { events = [$19, $37, $C5, $CB, $C8, $37, $37, $CD, $37, $C5, $C8, $19] }
  emit SpcNotes, { events = [$37, $CD, $37, $C5, $C3, $C3, $C3, $C3] }
  emit SpcPan, { pan = $A0 }
  emit SpcChannelVolume, { volume = $3C }
  emit SpcInstrument, { slot = $23 }
  emit SpcNotes, { events = [$34, $4D, $BE, $64, $55, $64, $55, $34, $4C, $BE, $52, $6B] }
  emit SpcNotes, { events = [$BE, $82, $73, $82, $73, $52, $6A, $BE, $7F, $7A, $BE, $82] }
  emit SpcNotes, { events = [$82, $82, $82, $7F, $79, $BE, $9D, $98, $BE, $A0, $A0, $A0] }
  emit SpcNotes, { events = [$A0, $9D, $98, $BE] }
  emit SpcPan, { pan = $80 }
  emit SpcChannelVolume, { volume = $46 }
  emit SpcInstrument, { slot = $22 }
  emit SpcNotes, { events = [$29, $38, $47, $56, $65, $74] }
  emit SpcJump, { target = (Song_TheSecondTruthFromTheLeft_Phrase05 & $FFFF) }

Song_TheSecondTruthFromTheLeft_Channel6:
  emit SpcPan, { pan = $80 }
  emit SpcChannelVolume, { volume = $5A }
  emit SpcInstrument, { slot = $2B }
  emit SpcPitchModulationOn
  emit SpcOctave, { octave = $05 }
  emit SpcNotes, { events = [$14, $7D, $AA] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$32, $50, $9B] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$32, $7D] }
  emit SpcPan, { pan = $60 }
  emit SpcChannelVolume, { volume = $64 }
  emit SpcInstrument, { slot = $21 }
  emit SpcOctaveDecrement
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$82, $82, $81, $C9, $82, $82, $81, $81, $81, $81, $C9, $73] }
  emit SpcNotes, { events = [$73, $72, $C9, $73, $73, $72, $72, $72, $72, $C9] }

Song_TheSecondTruthFromTheLeft_Phrase06:
  emit SpcLoopStart, { count = $01 }
  emit SpcPan, { pan = $40 }
  emit SpcChannelVolume, { volume = $69 }
  emit SpcInstrument, { slot = $20 }
  emit SpcOctave, { octave = $06 }
  emit SpcNotes, { events = [$08, $0B, $0B, $0B, $17, $1A, $1A, $1A] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$A0, $CD] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$19, $CD, $08] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$A0, $A0] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$08, $0B, $0B, $0B, $17, $1A, $1A, $1A] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$A0] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$19, $7C] }
  emit SpcLoopEnd
  emit SpcNotes, { events = [$62, $65, $65, $65, $AD, $B0, $B0, $B0, $82, $91, $82, $46] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$AF, $CD, $AF] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$19, $26, $28, $28, $19] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$AF, $91, $CD, $AD, $B0, $B0, $B0, $91, $AF] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$46, $82, $62, $65, $65, $65, $AD, $B0, $B0, $B0, $82, $91] }
  emit SpcNotes, { events = [$82, $46] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$AF, $CD, $AF] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$19, $26, $28, $28, $19] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$AF, $91, $CD, $AD, $B0, $B0, $B0, $AF, $CA] }
  emit SpcLoopStart, { count = $03 }
  emit SpcPan, { pan = $80 }
  emit SpcPitchSlide, { parameters = [$60, $FA] }
  emit SpcChannelVolume, { volume = $64 }
  emit SpcInstrument, { slot = $2B }
  emit SpcOctave, { octave = $05 }
  emit SpcNotes, { events = [$82] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$37, $82, $19] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$82] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$82, $37] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$82] }
  emit SpcOctaveIncrement
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$19, $0A] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$82, $37] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$82] }
  emit SpcOctaveIncrement
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0A] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$82, $37] }
  emit SpcLoopEnd
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$AF] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$46, $AF, $64] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$AF] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$AF, $46] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$AF] }
  emit SpcOctaveIncrement
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$46, $28] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$91, $46] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$AF, $CD] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$46, $19] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$AF] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$46, $AF, $64] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$AF] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$AF, $46] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$AF] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$28, $91, $AF, $82, $46] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$91] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$46, $82] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$AF] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$46, $AF, $64] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$AF] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$AF, $46] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$AF] }
  emit SpcOctaveIncrement
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$46, $28] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$91, $46] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$AF, $CD] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$46, $19] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$AF] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$46, $AF, $64] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$AF] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$AF, $46] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$AF] }
  emit SpcOctaveIncrement
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$28, $19] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$91, $46] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$AD, $CB] }
  emit SpcPitchSlideOff
  emit SpcPan, { pan = $80 }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$82, $37] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$82, $A0] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$19] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$A0] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$19, $0A, $37, $A0, $82, $37, $19] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$A0, $82, $37] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$82, $CA, $CB, $A0] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0A, $19, $55, $82, $55] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$19, $0A] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$A0, $64, $37, $19] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$A0, $64, $35] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$37, $CD, $55, $62, $CD, $64, $CD, $82, $9E, $CD, $A0, $CD] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0A, $14] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$A0, $CD, $82, $CD] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$37, $0A] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$82] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0A] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$82, $37] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$A0] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$28, $CD] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$55, $A0] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0A, $55, $A0] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0A, $55] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$82, $73, $55, $82, $73, $55, $37, $55, $C8] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$53, $3B, $2C, $0E] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$A4, $86, $77, $59, $D1] }
  emit SpcLoopStart, { count = $07 }
  emit SpcNotes, { events = [$37, $55, $A0] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0A, $37] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$A0] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$73, $37] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$A0] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$37] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$82, $73] }
  emit SpcLoopEnd
  emit SpcLoopStart, { count = $07 }
  emit SpcNotes, { events = [$64, $82] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$19, $37, $64, $19, $A0, $64, $46, $64, $19] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$AF] }
  emit SpcLoopEnd
  emit SpcLoopStart, { count = $01 }
  emit SpcPan, { pan = $90 }
  emit SpcChannelVolume, { volume = $64 }
  emit SpcInstrument, { slot = $21 }
  emit SpcOctave, { octave = $07 }
  emit SpcNotes, { events = [$14, $0A] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$9D, $7D, $64, $55, $19] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$55] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$32, $19, $07] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$4D] }
  emit SpcLoopEnd
  emit SpcOctaveIncrement
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$14, $0A] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$9D, $7D, $64, $55, $19] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$55] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$32, $19, $07] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$A0, $CD] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0A, $28, $46, $61, $8C, $37, $16, $23] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$AF] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$8E, $79, $BB, $C1, $85, $94, $A0, $C0, $C4, $CB, $CF, $C3] }
  emit SpcNotes, { events = [$C3] }
  emit SpcPan, { pan = $80 }
  emit SpcChannelVolume, { volume = $46 }
  emit SpcInstrument, { slot = $26 }
  emit SpcNotes, { events = [$C4, $CB, $39, $CF, $CD] }
  emit SpcPan, { pan = $50 }
  emit SpcChannelVolume, { volume = $73 }
  emit SpcInstrument, { slot = $2B }
  emit SpcOctave, { octave = $05 }
  emit SpcNotes, { events = [$2E, $BC, $19, $CD, $34, $19, $C4, $2E, $BC, $19, $CD, $34] }
  emit SpcNotes, { events = [$19, $CB] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$AF, $AF, $CD, $AF, $CD, $AF, $AD] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$19, $CD, $2E, $BC, $19, $CD, $34, $19, $CA] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$19, $46, $37, $CD, $64, $37, $19] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$AF, $CD, $2E, $BC, $19, $CD, $34, $19, $CB] }
  emit SpcOctaveIncrement
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$19, $0A, $37, $0A] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$A0, $64, $19] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$64, $A0] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0A] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$7F, $C0, $C8, $CF] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$64, $CD, $64] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$19, $0A] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$82, $64, $CD, $64, $C5, $CA, $A0, $CA] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$9D, $CA] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$A0, $82, $CB, $64, $CD] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$64] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$19, $CD] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$64, $CB, $82] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$19, $CD, $19, $37, $64, $82, $A0, $82, $55, $64, $55, $37] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$A0, $C8] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$A0, $A0, $CD, $A0] }
  emit SpcOctaveIncrement
  emit SpcOctaveIncrement
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$19, $0A, $19, $19, $CD, $19, $0A, $CD, $35, $0A, $CD] }
  emit SpcOctaveDecrement
  emit SpcOctaveDecrement
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$82, $A0, $CD] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$37] }
  emit SpcOctaveIncrement
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$19, $0A, $19, $19, $CD, $19, $0A, $CD] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$62, $55, $CD] }
  emit SpcOctaveDecrement
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$A0, $A0, $CD, $A0] }
  emit SpcOctaveIncrement
  emit SpcOctaveIncrement
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$19, $0A, $19, $19, $CD, $19, $0A, $CD, $35, $0A, $CD] }
  emit SpcOctaveDecrement
  emit SpcOctaveDecrement
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$82, $A0, $CD, $A0] }
  emit SpcOctaveIncrement
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$64, $55, $64, $64, $CD, $64, $55, $CD, $37, $C4, $CA, $C3] }
  emit SpcNotes, { events = [$C3, $C3] }
  emit SpcPan, { pan = $80 }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$82] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$19, $37, $55, $82, $37, $55, $19] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$82] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$19, $37, $0A, $19, $82, $37, $19] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$82] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$19, $37, $55, $82, $37, $55, $19] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$82] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$19, $37, $0A, $19, $82, $37, $19] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$A0] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$37, $55, $73, $A0, $55, $73, $37] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$A0] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$37, $55, $19, $37, $A0, $55, $37] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$A0] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$37, $55, $73, $A0, $55, $73, $37] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$A0] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$37, $55, $19, $37, $CA, $82] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$19, $37, $55, $82, $37, $55, $19] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$82] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$19, $37, $0A, $19, $82, $37, $19] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$82] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$19, $37, $55, $82, $37, $55, $19] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$82] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$19, $37, $0A, $19, $82, $37, $19] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$A0] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$37, $55, $73, $A0, $55, $73, $37] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$A0] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$37, $55, $19, $37, $A0, $55, $37] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$A0] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$37, $55, $73, $A0, $55, $73, $37] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$A0] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$37, $55, $19, $29, $38, $47, $56, $65, $74] }
  emit SpcJump, { target = (Song_TheSecondTruthFromTheLeft_Phrase06 & $FFFF) }

Song_TheSecondTruthFromTheLeft_Channel7:
  emit SpcPan, { pan = $B0 }
  emit SpcChannelVolume, { volume = $64 }
  emit SpcInstrument, { slot = $21 }
  emit SpcPitchModulationOn
  emit SpcNotes, { events = [$C3, $C8] }
  emit SpcOctave, { octave = $05 }
  emit SpcNotes, { events = [$97] }
  emit SpcPan, { pan = $40 }
  emit SpcNotes, { events = [$37, $37, $36, $C9, $37, $37, $36, $36, $36, $36, $C9, $37] }
  emit SpcNotes, { events = [$37, $36, $C9, $37, $37, $36, $36, $36, $36, $C9] }

Song_TheSecondTruthFromTheLeft_Phrase07:
  emit SpcLoopStart, { count = $01 }
  emit SpcPan, { pan = $A0 }
  emit SpcChannelVolume, { volume = $64 }
  emit SpcInstrument, { slot = $21 }
  emit SpcOctave, { octave = $05 }
  emit SpcNotes, { events = [$35, $38, $38, $38, $53, $56, $56, $56, $37, $CD] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$19, $CD] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$80, $73, $73, $35, $38, $38, $38, $53, $56, $56, $56, $19] }
  emit SpcNotes, { events = [$64] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$13] }
  emit SpcLoopEnd
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$AD, $B0, $B0, $B0] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$44, $47, $47, $47, $28, $28, $28] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$AF, $46, $CD, $46, $46, $71, $73, $73, $46, $46, $28, $CD] }
  emit SpcNotes, { events = [$44, $47, $47, $47, $46, $46, $91] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$28] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$AD, $B0, $B0, $B0] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$44, $47, $47, $47, $28, $28, $28] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$AF, $46, $CD, $46, $46, $71, $73, $73, $46, $46, $28, $CD] }
  emit SpcNotes, { events = [$35, $38, $38, $38, $35, $CB] }
  emit SpcLoopStart, { count = $01 }
  emit SpcPan, { pan = $80 }
  emit SpcOctave, { octave = $05 }
  emit SpcNotes, { events = [$80, $83, $83, $83, $80, $83, $83, $83, $73, $CD, $82, $CD] }
  emit SpcNotes, { events = [$80, $73, $73, $80, $83, $83, $83, $80, $83, $83, $83, $64] }
  emit SpcNotes, { events = [$AF] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$31] }
  emit SpcLoopEnd
  emit SpcNotes, { events = [$35, $38, $38, $38, $62, $65, $65, $65, $46, $46, $46, $28] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$82, $CD, $82, $91, $8F, $91, $91, $91, $91, $64, $CD, $80] }
  emit SpcNotes, { events = [$83, $83, $83, $64, $82, $AF] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$46, $35, $38, $38, $38, $62, $65, $65, $65, $46, $46, $46] }
  emit SpcNotes, { events = [$28] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$82, $CD, $82, $91, $8F, $91, $91, $91, $91, $64, $CD, $62] }
  emit SpcNotes, { events = [$65, $65, $65, $62, $CB, $C3, $C8] }
  emit SpcPan, { pan = $60 }
  emit SpcChannelVolume, { volume = $69 }
  emit SpcInstrument, { slot = $20 }
  emit SpcOctave, { octave = $06 }
  emit SpcNotes, { events = [$0A] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0A, $CD] }
  emit SpcOctaveDecrement
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$97, $BC, $CD] }
  emit SpcPan, { pan = $B0 }
  emit SpcChannelVolume, { volume = $50 }
  emit SpcInstrument, { slot = $23 }
  emit SpcNotes, { events = [$64, $CD, $82, $9E, $CD, $A0, $CD] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0A, $17, $CD, $19, $CD, $37, $50, $37, $CD, $19, $CD, $82] }
  emit SpcNotes, { events = [$55, $19, $37, $0A] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$82, $37, $55, $CD, $55, $A0] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0A, $55, $A0] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0A, $55, $C5] }
  emit SpcPan, { pan = $80 }
  emit SpcChannelVolume, { volume = $64 }
  emit SpcInstrument, { slot = $21 }
  emit SpcNotes, { events = [$C8, $35, $CB] }
  emit SpcLoopStart, { count = $07 }
  emit SpcChannelVolume, { volume = $64 }
  emit SpcInstrument, { slot = $2B }
  emit SpcOctave, { octave = $04 }
  emit SpcNotes, { events = [$37, $55, $A0] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0A, $37] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$A0] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$73, $37] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$A0] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$37] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$82, $73] }
  emit SpcLoopEnd
  emit SpcLoopStart, { count = $07 }
  emit SpcNotes, { events = [$64, $82] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$19, $37, $64, $19, $A0, $64, $46, $64, $19] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$AF] }
  emit SpcLoopEnd
  emit SpcLoopStart, { count = $01 }
  emit SpcPan, { pan = $70 }
  emit SpcChannelVolume, { volume = $64 }
  emit SpcInstrument, { slot = $21 }
  emit SpcOctave, { octave = $06 }
  emit SpcNotes, { events = [$9B, $82, $61, $50, $19] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$A0, $82, $19, $7D, $A0, $8E, $20] }
  emit SpcLoopEnd
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$9B, $82, $61, $50, $19] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$A0, $82, $19, $7D, $A0, $8E, $55, $CD, $91, $A0] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0A, $25, $5F, $19] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$AC, $8C, $64] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$43, $5C, $4D, $73, $C0, $C4, $CB, $CF, $C3, $C3, $C3] }
  emit SpcPan, { pan = $40 }
  emit SpcChannelVolume, { volume = $73 }
  emit SpcInstrument, { slot = $2B }
  emit SpcOctave, { octave = $05 }
  emit SpcNotes, { events = [$10, $BC] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$AF, $CD] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$16] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$AF, $C8, $CD] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$64, $A0] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$19, $0A, $37, $0A] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$A0, $10, $BC] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$AF, $CD] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$16] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$AF, $CB, $82, $82, $CD, $82, $CD, $82, $80, $A0, $CD] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$10, $BC] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$AF, $CD] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$16] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$AF, $CA] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$82, $AF, $A0, $CD] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$19] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$A0, $82, $55, $CD, $10, $BC] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$AF, $CD] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$16] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$AF, $CB] }
  emit SpcOctaveIncrement
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$55, $37, $64, $55, $37] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$A0, $82] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$AF] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$19, $55, $61, $C0, $CF, $55, $64] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$19, $37, $19, $CD, $19, $82, $64, $37, $19, $55, $19, $C8] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$82, $37] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$A0] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0A, $37, $A0] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$37, $64, $19, $55] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$82, $61, $1B, $39, $A0] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$19, $64, $55] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$A0] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$19, $37] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$82] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$A0] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$82, $37, $19, $CD, $0A, $37, $64, $19, $82, $82, $A0] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$19, $37, $19, $19, $37] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$A0, $64, $37, $C8] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$82, $82, $CD, $82] }
  emit SpcOctaveIncrement
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$64, $64, $64, $64, $CD, $64, $64, $CD, $80, $64, $CD] }
  emit SpcOctaveDecrement
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$64, $82, $CD, $A0] }
  emit SpcOctaveIncrement
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$64, $64, $64, $64, $CD, $64, $64, $CD, $17, $19, $CD] }
  emit SpcOctaveDecrement
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$82, $82, $CD, $82] }
  emit SpcOctaveIncrement
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$64, $64, $64, $64, $CD, $64, $64, $CD, $80, $64, $CD] }
  emit SpcOctaveDecrement
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$64, $82, $CD, $82] }
  emit SpcOctaveIncrement
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$19, $19, $19, $19, $CD, $19, $19, $CD, $0A, $C4, $CA, $C3] }
  emit SpcNotes, { events = [$C3, $C3] }
  emit SpcPan, { pan = $C0 }
  emit SpcChannelVolume, { volume = $3C }
  emit SpcInstrument, { slot = $23 }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$07, $11, $BE, $37, $19, $37, $19, $07, $10, $BE, $34, $2F] }
  emit SpcNotes, { events = [$BE, $55, $37, $55, $37, $34, $2E, $BE, $34, $4D, $BE, $73] }
  emit SpcNotes, { events = [$55, $73, $55, $34, $4C, $BE, $52, $6B, $BE, $82, $73, $82] }
  emit SpcNotes, { events = [$73, $52, $6B, $BE] }
  emit SpcPan, { pan = $80 }
  emit SpcChannelVolume, { volume = $64 }
  emit SpcInstrument, { slot = $21 }
  emit SpcNotes, { events = [$29, $38, $47, $56, $65, $74] }
  emit SpcJump, { target = (Song_TheSecondTruthFromTheLeft_Phrase07 & $FFFF) }

Song_TheSecondTruthFromTheLeft_Channel8:
  emit SpcPan, { pan = $50 }
  emit SpcChannelVolume, { volume = $64 }
  emit SpcInstrument, { slot = $21 }
  emit SpcPitchModulationOn
  emit SpcNotes, { events = [$C3, $C5] }
  emit SpcOctave, { octave = $06 }
  emit SpcNotes, { events = [$2F, $C3] }
  emit SpcPan, { pan = $80 }
  emit SpcChannelVolume, { volume = $69 }
  emit SpcInstrument, { slot = $20 }
  emit SpcNotes, { events = [$C4] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$29, $38, $47, $56, $65, $74] }

Song_TheSecondTruthFromTheLeft_Phrase08:
  emit SpcLoopStart, { count = $01 }
  emit SpcPan, { pan = $60 }
  emit SpcChannelVolume, { volume = $69 }
  emit SpcInstrument, { slot = $20 }
  emit SpcOctave, { octave = $05 }
  emit SpcNotes, { events = [$80, $83, $83, $83, $80, $83, $83, $83, $73, $CD, $82, $CD] }
  emit SpcNotes, { events = [$80, $73, $73, $80, $83, $83, $83, $80, $83, $83, $83, $64] }
  emit SpcNotes, { events = [$AF] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$31] }
  emit SpcLoopEnd
  emit SpcNotes, { events = [$35, $38, $38, $38, $62, $65, $65, $65, $46, $46, $46, $28] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$82, $CD, $82, $91, $8F, $91, $91, $91, $91, $64, $CD, $80] }
  emit SpcNotes, { events = [$83, $83, $83, $64, $82, $AF] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$46, $35, $38, $38, $38, $62, $65, $65, $65, $46, $46, $46] }
  emit SpcNotes, { events = [$28] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$82, $CD, $82, $91, $8F, $91, $91, $91, $91, $64, $CD, $62] }
  emit SpcNotes, { events = [$65, $65, $65, $64, $CA] }
  emit SpcLoopStart, { count = $01 }
  emit SpcChannelVolume, { volume = $64 }
  emit SpcInstrument, { slot = $21 }
  emit SpcOctave, { octave = $05 }
  emit SpcNotes, { events = [$35, $38, $38, $38, $53, $56, $56, $56, $37, $CD, $55, $CD] }
  emit SpcNotes, { events = [$35, $37, $37, $35, $38, $38, $38, $53, $56, $56, $56, $19] }
  emit SpcNotes, { events = [$64] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$13] }
  emit SpcLoopEnd
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$AD, $B0, $B0, $B0] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$44, $47, $47, $47, $28, $28, $28] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$AF, $46, $CD, $46, $46, $71, $73, $73, $46, $46, $28, $CD] }
  emit SpcNotes, { events = [$44, $47, $47, $47, $46, $46, $91] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$28] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$AD, $B0, $B0, $B0] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$44, $47, $47, $47, $28, $28, $28] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$AF, $46, $CD, $46, $46, $71, $73, $73, $46, $46, $28, $CD] }
  emit SpcNotes, { events = [$35, $38, $38, $38, $35, $CB] }
  emit SpcChannelVolume, { volume = $50 }
  emit SpcInstrument, { slot = $23 }
  emit SpcOctave, { octave = $05 }
  emit SpcNotes, { events = [$C5, $66] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$1B, $39, $66, $84] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$1B, $39, $66, $84, $39, $1B, $0C] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$84, $39, $1B, $0C] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$84, $39, $CA] }
  emit SpcPan, { pan = $50 }
  emit SpcChannelVolume, { volume = $69 }
  emit SpcInstrument, { slot = $20 }
  emit SpcNotes, { events = [$82] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$82, $CD] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$13, $05] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$9B, $CD] }
  emit SpcPan, { pan = $A0 }
  emit SpcChannelVolume, { volume = $50 }
  emit SpcInstrument, { slot = $23 }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$37, $CD, $55, $62, $CD, $64, $CD, $82, $9E, $CD, $A0, $CD] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0A, $14] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$A0, $CD, $82, $CD] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$37, $0A] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$82] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0A] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$82, $37] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$A0] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$28, $CD] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$55, $A0] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0A, $55, $A0] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0A, $55, $82, $73, $55, $82, $73, $55, $37, $55] }
  emit SpcPan, { pan = $60 }
  emit SpcChannelVolume, { volume = $64 }
  emit SpcInstrument, { slot = $21 }
  emit SpcNotes, { events = [$C8, $80, $CB, $C4, $C4, $C4, $C4, $C4, $C4, $C4, $C4] }
  emit SpcPan, { pan = $A0 }
  emit SpcChannelVolume, { volume = $3C }
  emit SpcInstrument, { slot = $23 }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$5C, $82, $9D, $A7] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$1B, $37, $C0, $19] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$AF] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$11] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$9B, $AF, $A0, $80, $5F, $46, $82, $AF] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$46, $5C, $82, $9D, $A7] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$1B, $37, $C0, $19] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$AF] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$11] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$9B, $AF, $A0, $80, $5F, $9B] }
  emit SpcPan, { pan = $50 }
  emit SpcChannelVolume, { volume = $69 }
  emit SpcInstrument, { slot = $20 }
  emit SpcNotes, { events = [$9B, $82, $61, $50, $19] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$A0, $82, $19, $7D, $A0, $8E, $20] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$9B, $82, $61, $50, $19] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$A0, $82, $19, $7D, $A0, $8E] }
  emit SpcPan, { pan = $80 }
  emit SpcChannelVolume, { volume = $50 }
  emit SpcInstrument, { slot = $23 }
  emit SpcNotes, { events = [$55] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$55, $A0] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$28, $37, $28] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$A0, $55] }
  emit SpcChannelVolume, { volume = $69 }
  emit SpcInstrument, { slot = $20 }
  emit SpcPan, { pan = $50 }
  emit SpcNotes, { events = [$9B, $82, $61, $50, $19] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$A0, $82, $19, $7D, $A0, $8E, $55, $CD, $82, $A0] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0A, $25, $41, $37, $16, $23] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$AF] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$8E, $78, $37, $C0, $C4, $CB, $CF, $C3, $C3, $C3, $C3, $C3] }
  emit SpcNotes, { events = [$C3, $C3, $C3, $C3, $C3, $C3, $C3, $C3, $C3, $C3] }
  emit SpcPan, { pan = $80 }
  emit SpcChannelVolume, { volume = $3C }
  emit SpcInstrument, { slot = $23 }
  emit SpcNotes, { events = [$C5] }
  emit SpcOctave, { octave = $06 }
  emit SpcNotes, { events = [$19, $0A, $19, $19, $CD, $19, $0A, $CD, $37, $57, $39, $0A] }
  emit SpcNotes, { events = [$C8, $CD] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$A0, $82, $A0, $A0, $CD, $A0, $82, $CD, $53, $37, $C8, $CD] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$19, $0A, $19, $19, $CD, $19, $0A, $CD, $37, $57, $39, $0A] }
  emit SpcNotes, { events = [$C8, $CD] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$64, $55, $64, $64, $CD, $64, $55, $CD, $37, $C4, $CA, $C3] }
  emit SpcNotes, { events = [$C3, $C3] }
  emit SpcPan, { pan = $60 }
  emit SpcChannelVolume, { volume = $69 }
  emit SpcInstrument, { slot = $20 }
  emit SpcNotes, { events = [$07, $11, $BE, $64, $55, $64, $55, $07, $10, $BE, $34, $2F] }
  emit SpcNotes, { events = [$BE, $82, $73, $82, $73, $34, $2E, $BE, $34, $4D, $BE, $73] }
  emit SpcNotes, { events = [$55, $73, $55, $34, $4C, $BE, $52, $6B, $BE, $82, $73, $82] }
  emit SpcNotes, { events = [$73, $52, $6B, $BE] }
  emit SpcPan, { pan = $80 }
  emit SpcNotes, { events = [$29, $38, $47, $56, $65, $74] }
  emit SpcJump, { target = (Song_TheSecondTruthFromTheLeft_Phrase08 & $FFFF) }

Song_TheSecondTruthFromTheLeft_End:
