; SONG-31 - Give Love its Rightful Time / Leave Time for Love.
  emit SpcSongHeader, {
    payload_bytes = Song_GiveLoveItsRightfulTime_End - Song_GiveLoveItsRightfulTime - 2,
    pointer_origin = (Song_GiveLoveItsRightfulTime_Channel1 & $FFFF),
    channel_starts = [
      (Song_GiveLoveItsRightfulTime_Channel1 & $FFFF), (Song_GiveLoveItsRightfulTime_Channel2 & $FFFF),
      (Song_GiveLoveItsRightfulTime_Channel3 & $FFFF), (Song_GiveLoveItsRightfulTime_Channel4 & $FFFF),
      (Song_GiveLoveItsRightfulTime_Channel5 & $FFFF), (Song_GiveLoveItsRightfulTime_Channel6 & $FFFF),
      (Song_GiveLoveItsRightfulTime_Channel7 & $FFFF), (Song_GiveLoveItsRightfulTime_Channel8 & $FFFF)
    ],
    channel_end = (Song_GiveLoveItsRightfulTime_End & $FFFF)
  }

Song_GiveLoveItsRightfulTime_Channel1:
  emit SpcTempo, { tempo = $7D }
  emit SpcFF88Parameter, { value = $21 }
  emit SpcGlobalVolume, { volume = $73 }
  emit SpcPan, { pan = $80 }
  emit SpcPitchModulationOn
  emit SpcOctave, { octave = $06 }
  emit SpcChannelVolume, { volume = $FF }
  emit SpcInstrument, { slot = $21 }
  emit SpcNotes, { events = [$70] }
  emit SpcOctaveDecrement
  emit SpcChannelVolume, { volume = $A0 }
  emit SpcInstrument, { slot = $20 }
  emit SpcNotes, { events = [$73] }

Song_GiveLoveItsRightfulTime_Phrase01:
  emit SpcPan, { pan = $80 }
  emit SpcOctave, { octave = $05 }
  emit SpcChannelVolume, { volume = $A0 }
  emit SpcInstrument, { slot = $20 }
  emit SpcNotes, { events = [$6E] }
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
  emit SpcNotes, { events = [$6E] }
  emit SpcOctaveDecrement
  emit SpcChannelVolume, { volume = $A0 }
  emit SpcInstrument, { slot = $20 }
  emit SpcNotes, { events = [$6E] }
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
  emit SpcNotes, { events = [$70] }
  emit SpcOctaveDecrement
  emit SpcChannelVolume, { volume = $A0 }
  emit SpcInstrument, { slot = $20 }
  emit SpcNotes, { events = [$73, $6E] }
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
  emit SpcNotes, { events = [$6E] }
  emit SpcOctaveDecrement
  emit SpcChannelVolume, { volume = $A0 }
  emit SpcInstrument, { slot = $20 }
  emit SpcNotes, { events = [$6E] }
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
  emit SpcNotes, { events = [$71, $73, $6E] }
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
  emit SpcNotes, { events = [$6E] }
  emit SpcOctaveDecrement
  emit SpcChannelVolume, { volume = $A0 }
  emit SpcInstrument, { slot = $20 }
  emit SpcNotes, { events = [$6E] }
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
  emit SpcNotes, { events = [$70] }
  emit SpcOctaveDecrement
  emit SpcChannelVolume, { volume = $A0 }
  emit SpcInstrument, { slot = $20 }
  emit SpcNotes, { events = [$73, $6E] }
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
  emit SpcNotes, { events = [$6E] }
  emit SpcOctaveDecrement
  emit SpcChannelVolume, { volume = $A0 }
  emit SpcInstrument, { slot = $20 }
  emit SpcNotes, { events = [$6E] }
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
  emit SpcNotes, { events = [$73, $71] }
  emit SpcOctaveDecrement
  emit SpcChannelVolume, { volume = $A0 }
  emit SpcInstrument, { slot = $20 }
  emit SpcNotes, { events = [$73, $6E] }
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
  emit SpcNotes, { events = [$6E] }
  emit SpcOctaveDecrement
  emit SpcChannelVolume, { volume = $A0 }
  emit SpcInstrument, { slot = $20 }
  emit SpcNotes, { events = [$6E] }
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
  emit SpcNotes, { events = [$70] }
  emit SpcOctaveDecrement
  emit SpcChannelVolume, { volume = $A0 }
  emit SpcInstrument, { slot = $20 }
  emit SpcNotes, { events = [$73, $6E] }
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
  emit SpcNotes, { events = [$6E] }
  emit SpcOctaveDecrement
  emit SpcChannelVolume, { volume = $A0 }
  emit SpcInstrument, { slot = $20 }
  emit SpcNotes, { events = [$6E] }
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
  emit SpcNotes, { events = [$71, $73, $6E] }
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
  emit SpcNotes, { events = [$6E] }
  emit SpcOctaveDecrement
  emit SpcChannelVolume, { volume = $A0 }
  emit SpcInstrument, { slot = $20 }
  emit SpcNotes, { events = [$6E] }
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
  emit SpcNotes, { events = [$70] }
  emit SpcOctaveDecrement
  emit SpcChannelVolume, { volume = $A0 }
  emit SpcInstrument, { slot = $20 }
  emit SpcNotes, { events = [$73, $6E] }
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
  emit SpcNotes, { events = [$6E] }
  emit SpcOctaveDecrement
  emit SpcChannelVolume, { volume = $A0 }
  emit SpcInstrument, { slot = $20 }
  emit SpcNotes, { events = [$6E] }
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
  emit SpcNotes, { events = [$75, $75, $73, $73, $73] }
  emit SpcLoopStart, { count = $02 }
  emit SpcOctave, { octave = $05 }
  emit SpcChannelVolume, { volume = $A0 }
  emit SpcInstrument, { slot = $20 }
  emit SpcNotes, { events = [$73, $73] }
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
  emit SpcNotes, { events = [$6E] }
  emit SpcOctaveDecrement
  emit SpcChannelVolume, { volume = $A0 }
  emit SpcInstrument, { slot = $20 }
  emit SpcNotes, { events = [$6E, $73, $73] }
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
  emit SpcNotes, { events = [$6E] }
  emit SpcOctaveDecrement
  emit SpcChannelVolume, { volume = $A0 }
  emit SpcInstrument, { slot = $20 }
  emit SpcNotes, { events = [$70, $73] }
  emit SpcLoopEnd
  emit SpcNotes, { events = [$73, $73] }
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
  emit SpcNotes, { events = [$6E] }
  emit SpcOctaveDecrement
  emit SpcChannelVolume, { volume = $A0 }
  emit SpcInstrument, { slot = $20 }
  emit SpcNotes, { events = [$6E, $73, $73] }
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
  emit SpcNotes, { events = [$6E] }
  emit SpcOctaveDecrement
  emit SpcChannelVolume, { volume = $A0 }
  emit SpcInstrument, { slot = $20 }
  emit SpcNotes, { events = [$73, $73, $73, $73] }
  emit SpcLoopStart, { count = $08 }
  emit SpcOctave, { octave = $05 }
  emit SpcChannelVolume, { volume = $A0 }
  emit SpcInstrument, { slot = $20 }
  emit SpcNotes, { events = [$6E] }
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
  emit SpcNotes, { events = [$6E] }
  emit SpcLoopEnd
  emit SpcNotes, { events = [$6A, $75, $75, $73, $73, $73] }
  emit SpcJump, { target = (Song_GiveLoveItsRightfulTime_Phrase01 & $FFFF) }

Song_GiveLoveItsRightfulTime_Channel2:
  emit SpcPan, { pan = $80 }
  emit SpcChannelVolume, { volume = $87 }
  emit SpcInstrument, { slot = $25 }
  emit SpcPitchModulationOn
  emit SpcOctave, { octave = $06 }
  emit SpcInstrument, { slot = $22 }
  emit SpcNotes, { events = [$75, $75, $75, $CF, $75, $CF, $75, $CF] }

Song_GiveLoveItsRightfulTime_Phrase02:
  emit SpcOctave, { octave = $06 }
  emit SpcLoopStart, { count = $02 }
  emit SpcNotes, { events = [$71, $73, $73] }
  emit SpcInstrument, { slot = $23 }
  emit SpcNotes, { events = [$71] }
  emit SpcInstrument, { slot = $22 }
  emit SpcNotes, { events = [$73, $73, $71, $73, $73] }
  emit SpcInstrument, { slot = $23 }
  emit SpcNotes, { events = [$71] }
  emit SpcInstrument, { slot = $22 }
  emit SpcNotes, { events = [$73, $73] }
  emit SpcLoopEnd
  emit SpcNotes, { events = [$71, $73, $73] }
  emit SpcInstrument, { slot = $23 }
  emit SpcNotes, { events = [$71] }
  emit SpcInstrument, { slot = $22 }
  emit SpcNotes, { events = [$73, $73, $71, $73, $73] }
  emit SpcInstrument, { slot = $23 }
  emit SpcNotes, { events = [$73, $73] }
  emit SpcInstrument, { slot = $22 }
  emit SpcNotes, { events = [$73, $73] }
  emit SpcLoopStart, { count = $02 }
  emit SpcNotes, { events = [$71, $73, $73] }
  emit SpcInstrument, { slot = $23 }
  emit SpcNotes, { events = [$71] }
  emit SpcInstrument, { slot = $22 }
  emit SpcNotes, { events = [$73, $73, $71, $73, $73] }
  emit SpcInstrument, { slot = $23 }
  emit SpcNotes, { events = [$71] }
  emit SpcInstrument, { slot = $22 }
  emit SpcNotes, { events = [$73, $73] }
  emit SpcLoopEnd
  emit SpcNotes, { events = [$71, $73, $73] }
  emit SpcInstrument, { slot = $23 }
  emit SpcNotes, { events = [$71] }
  emit SpcInstrument, { slot = $22 }
  emit SpcNotes, { events = [$73, $73, $75, $75, $73, $73, $73] }
  emit SpcInstrument, { slot = $23 }
  emit SpcNotes, { events = [$73, $73] }
  emit SpcInstrument, { slot = $22 }
  emit SpcNotes, { events = [$73, $73] }
  emit SpcLoopStart, { count = $02 }
  emit SpcNotes, { events = [$71, $73, $73] }
  emit SpcInstrument, { slot = $23 }
  emit SpcNotes, { events = [$71] }
  emit SpcInstrument, { slot = $22 }
  emit SpcNotes, { events = [$73, $73, $71, $73, $73] }
  emit SpcInstrument, { slot = $23 }
  emit SpcNotes, { events = [$71] }
  emit SpcInstrument, { slot = $22 }
  emit SpcNotes, { events = [$73, $73] }
  emit SpcLoopEnd
  emit SpcNotes, { events = [$71, $73, $73] }
  emit SpcInstrument, { slot = $23 }
  emit SpcNotes, { events = [$71] }
  emit SpcInstrument, { slot = $22 }
  emit SpcNotes, { events = [$73, $73, $71, $73, $73] }
  emit SpcInstrument, { slot = $23 }
  emit SpcNotes, { events = [$73, $73] }
  emit SpcInstrument, { slot = $22 }
  emit SpcNotes, { events = [$73, $73] }
  emit SpcLoopStart, { count = $02 }
  emit SpcNotes, { events = [$71, $73, $73] }
  emit SpcInstrument, { slot = $23 }
  emit SpcNotes, { events = [$71] }
  emit SpcInstrument, { slot = $22 }
  emit SpcNotes, { events = [$73, $73, $71, $73, $73] }
  emit SpcInstrument, { slot = $23 }
  emit SpcNotes, { events = [$71] }
  emit SpcInstrument, { slot = $22 }
  emit SpcNotes, { events = [$73, $73] }
  emit SpcLoopEnd
  emit SpcNotes, { events = [$71, $73, $73] }
  emit SpcInstrument, { slot = $23 }
  emit SpcNotes, { events = [$71] }
  emit SpcInstrument, { slot = $22 }
  emit SpcNotes, { events = [$73, $73, $75, $75, $73, $73, $73] }
  emit SpcInstrument, { slot = $23 }
  emit SpcNotes, { events = [$73, $73] }
  emit SpcInstrument, { slot = $22 }
  emit SpcNotes, { events = [$73, $73] }
  emit SpcLoopStart, { count = $01 }
  emit SpcNotes, { events = [$71, $73, $73, $71, $73, $73] }
  emit SpcInstrument, { slot = $23 }
  emit SpcNotes, { events = [$71] }
  emit SpcInstrument, { slot = $22 }
  emit SpcNotes, { events = [$73, $73, $71, $73, $73] }
  emit SpcLoopEnd
  emit SpcNotes, { events = [$71, $74, $74, $74, $71, $73, $73] }
  emit SpcInstrument, { slot = $23 }
  emit SpcNotes, { events = [$71] }
  emit SpcInstrument, { slot = $22 }
  emit SpcNotes, { events = [$74, $74, $74, $71, $73, $73, $71, $74, $74, $74, $71, $73] }
  emit SpcNotes, { events = [$73] }
  emit SpcInstrument, { slot = $23 }
  emit SpcNotes, { events = [$71] }
  emit SpcInstrument, { slot = $22 }
  emit SpcNotes, { events = [$74, $74, $74, $73, $73, $73, $73] }
  emit SpcLoopStart, { count = $01 }
  emit SpcInstrument, { slot = $23 }
  emit SpcNotes, { events = [$71] }
  emit SpcInstrument, { slot = $22 }
  emit SpcNotes, { events = [$73, $73, $71, $73, $73] }
  emit SpcInstrument, { slot = $23 }
  emit SpcNotes, { events = [$71] }
  emit SpcInstrument, { slot = $22 }
  emit SpcNotes, { events = [$73, $73, $71, $73, $73] }
  emit SpcLoopEnd
  emit SpcInstrument, { slot = $23 }
  emit SpcNotes, { events = [$71] }
  emit SpcInstrument, { slot = $22 }
  emit SpcNotes, { events = [$74, $74, $74, $71, $73, $73] }
  emit SpcInstrument, { slot = $23 }
  emit SpcNotes, { events = [$71] }
  emit SpcInstrument, { slot = $22 }
  emit SpcNotes, { events = [$74, $74, $74, $71, $73, $73] }
  emit SpcInstrument, { slot = $23 }
  emit SpcNotes, { events = [$71] }
  emit SpcInstrument, { slot = $22 }
  emit SpcNotes, { events = [$74, $74, $74, $71, $73, $73] }
  emit SpcInstrument, { slot = $23 }
  emit SpcNotes, { events = [$71] }
  emit SpcInstrument, { slot = $22 }
  emit SpcNotes, { events = [$74, $74, $74, $73, $73, $73, $73] }
  emit SpcLoopStart, { count = $08 }
  emit SpcNotes, { events = [$71, $73, $73] }
  emit SpcInstrument, { slot = $23 }
  emit SpcNotes, { events = [$71] }
  emit SpcInstrument, { slot = $22 }
  emit SpcNotes, { events = [$73, $73, $71, $73, $73] }
  emit SpcInstrument, { slot = $23 }
  emit SpcNotes, { events = [$71] }
  emit SpcInstrument, { slot = $22 }
  emit SpcNotes, { events = [$73, $73] }
  emit SpcLoopEnd
  emit SpcNotes, { events = [$73, $C5, $CA, $75, $75, $73, $73, $73] }
  emit SpcJump, { target = (Song_GiveLoveItsRightfulTime_Phrase02 & $FFFF) }

Song_GiveLoveItsRightfulTime_Channel3:
  emit SpcNotes, { events = [$C8] }

Song_GiveLoveItsRightfulTime_Phrase03:
  emit SpcPan, { pan = $80 }
  emit SpcChannelVolume, { volume = $A0 }
  emit SpcInstrument, { slot = $24 }
  emit SpcPitchModulationOn
  emit SpcLoopStart, { count = $01 }
  emit SpcOctave, { octave = $05 }
  emit SpcNotes, { events = [$91, $CD, $91, $91, $91, $CD, $91, $91, $91, $CD, $91, $91] }
  emit SpcNotes, { events = [$91, $CD, $91, $91] }
  emit SpcLoopEnd
  emit SpcLoopStart, { count = $01 }
  emit SpcOctave, { octave = $06 }
  emit SpcNotes, { events = [$0A, $CD, $0A, $0A, $0A, $CD, $0A, $0A, $0A, $CD, $0A, $0A] }
  emit SpcNotes, { events = [$0A, $CD, $0A, $0A] }
  emit SpcLoopEnd
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$73, $CD, $73, $73, $73, $CD, $73, $73, $73, $CD, $73, $73] }
  emit SpcNotes, { events = [$73, $CD, $73, $73, $73, $CD, $73, $73, $73, $CD, $73, $73] }
  emit SpcNotes, { events = [$73, $CD, $0A, $0A, $28, $46, $55, $73, $91, $CD, $91, $91] }
  emit SpcNotes, { events = [$91, $CD, $91, $91, $91, $CD, $91, $91, $91, $CD, $91, $91] }
  emit SpcNotes, { events = [$91, $CD, $91, $91, $91, $CD, $91, $91, $91, $CD, $91, $91] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0A] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$AF, $73, $46] }
  emit SpcLoopStart, { count = $01 }
  emit SpcNotes, { events = [$91, $CD, $91, $91, $91, $CD, $91, $91, $91, $CD, $91, $91] }
  emit SpcNotes, { events = [$91, $CD, $91, $91] }
  emit SpcLoopEnd
  emit SpcLoopStart, { count = $01 }
  emit SpcOctave, { octave = $06 }
  emit SpcNotes, { events = [$0A, $CD, $0A, $0A, $0A, $CD, $0A, $0A, $0A, $CD, $0A, $0A] }
  emit SpcNotes, { events = [$0A, $CD, $0A, $0A] }
  emit SpcLoopEnd
  emit SpcChannelVolume, { volume = $AA }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$73, $CD, $73, $73, $73, $CD, $73, $73, $73, $CD, $73, $73] }
  emit SpcNotes, { events = [$73, $CD, $73, $73, $73, $CD, $73, $73, $73, $CD, $73, $73] }
  emit SpcNotes, { events = [$73, $CD, $0A, $0A, $28, $46, $55, $73, $91, $CD, $91, $91] }
  emit SpcNotes, { events = [$91, $CD, $91, $91, $91, $CD, $91, $91, $91, $CD, $91, $91] }
  emit SpcNotes, { events = [$91, $CD, $91, $91, $91, $CD, $91, $91, $91, $CD, $91, $91] }
  emit SpcNotes, { events = [$91, $AF] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0A, $28, $0A, $CD, $0A, $0A, $0A, $CD, $0A, $0A, $0A, $CD] }
  emit SpcNotes, { events = [$0A, $0A, $0A, $CD, $0A, $0A, $0A, $CD, $0A, $0A, $0A, $CD] }
  emit SpcNotes, { events = [$0A, $0A, $0A, $CD, $0A, $0A, $0A, $CD, $0A, $0A] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$AF, $CD, $AF, $AF, $AF, $CD, $AF, $AF, $AF, $CD, $AF, $AF] }
  emit SpcNotes, { events = [$AF, $CD, $AF, $AF, $73, $CD, $73, $73, $73, $CD, $73, $73] }
  emit SpcNotes, { events = [$73, $CD, $73, $73, $73, $CD, $73, $73] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0A, $CD, $0A, $0A, $0A, $CD, $0A, $0A, $0A, $CD, $0A, $0A] }
  emit SpcNotes, { events = [$0A, $CD, $0A, $0A, $0A, $CD, $0A, $0A, $0A, $CD, $0A, $0A] }
  emit SpcNotes, { events = [$0A, $CD, $0A, $0A, $0A, $CD, $0A, $0A] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$AF, $CD, $AF, $AF, $AF, $CD, $AF, $AF, $AF, $CD, $AF, $AF] }
  emit SpcNotes, { events = [$AF, $CD, $AF, $AF, $73, $CD, $73, $73, $73, $CD, $73, $73] }
  emit SpcNotes, { events = [$73, $CD, $73, $73, $73, $CD, $73, $73, $C3, $C3, $C3, $C3] }
  emit SpcNotes, { events = [$C3, $C3, $C3, $C3, $C3, $C4, $28, $46, $55, $73] }
  emit SpcJump, { target = (Song_GiveLoveItsRightfulTime_Phrase03 & $FFFF) }

Song_GiveLoveItsRightfulTime_Channel4:
  emit SpcPan, { pan = $B0 }
  emit SpcChannelVolume, { volume = $A0 }
  emit SpcInstrument, { slot = $25 }
  emit SpcPitchModulationOn
  emit SpcOctave, { octave = $05 }
  emit SpcNotes, { events = [$91, $AF] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0A, $28] }

Song_GiveLoveItsRightfulTime_Phrase04:
  emit SpcPan, { pan = $B0 }
  emit SpcChannelVolume, { volume = $A0 }
  emit SpcInstrument, { slot = $25 }
  emit SpcPitchModulationOn
  emit SpcADSRSustainRate, { value = $08 }
  emit SpcLoopStart, { count = $01 }
  emit SpcOctave, { octave = $06 }
  emit SpcNotes, { events = [$3C, $B9, $23, $41, $6E, $04, $29, $0B] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$B0] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$02, $B5] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$91, $AF] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0A, $46, $1E, $B6, $BC] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$AF] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0A] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$AF, $91, $71, $8B, $AD, $89, $B5, $91, $AF] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0A, $28] }
  emit SpcLoopEnd
  emit SpcNotes, { events = [$50, $08, $8C, $4F, $50, $08, $8C, $50, $46, $55, $3C] }
  emit SpcChannelVolume, { volume = $55 }
  emit SpcInstrument, { slot = $29 }
  emit SpcNotes, { events = [$CB, $28, $46, $73, $AF, $73, $46, $28, $46, $2B, $49, $2B] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$AF, $6E] }
  emit SpcChannelVolume, { volume = $A0 }
  emit SpcInstrument, { slot = $25 }
  emit SpcADSRSustainRate, { value = $08 }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$50, $08, $8C, $4F, $50, $08, $8C, $50] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0A] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$AF, $69] }
  emit SpcChannelVolume, { volume = $55 }
  emit SpcInstrument, { slot = $29 }
  emit SpcNotes, { events = [$CB, $AF] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0A, $28, $0A] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$AF, $73, $46, $55, $49, $58, $49, $28] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$AA] }
  emit SpcChannelVolume, { volume = $A0 }
  emit SpcInstrument, { slot = $25 }
  emit SpcADSRSustainRate, { value = $08 }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$8B, $6D, $50, $41, $23] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$8C] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$05, $22, $04] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$9B, $7D, $50, $6E, $7D, $89] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$02, $4D, $6B, $7A, $98] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$02, $11, $00, $BE, $C7, $CD, $73, $28, $0A] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$AF, $73, $28] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$AF, $73] }
  emit SpcJump, { target = (Song_GiveLoveItsRightfulTime_Phrase04 & $FFFF) }

Song_GiveLoveItsRightfulTime_Channel5:
  emit SpcNotes, { events = [$C8] }

Song_GiveLoveItsRightfulTime_Phrase05:
  emit SpcPan, { pan = $B0 }
  emit SpcChannelVolume, { volume = $4B }
  emit SpcInstrument, { slot = $2A }
  emit SpcPitchModulationOn
  emit SpcVibrato, { parameters = [$0D, $0F, $C4] }
  emit SpcOctave, { octave = $06 }
  emit SpcNotes, { events = [$3C, $B9, $23, $41, $6E, $04, $29, $0B] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$B0] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$02, $B5] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$91, $AF] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0A, $46, $1E, $B6, $BC] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$AF] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0A] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$AF, $91, $71, $8B, $AD, $89, $B5, $73, $91] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0A, $46, $87, $B9, $6E, $8C] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$05] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$4F, $74, $56, $47, $4D, $B5, $28, $55, $91] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0A] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$A5, $B6, $BC, $AF] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0A] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$AF, $73, $28] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$AF] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$22, $44, $20, $B5, $0A] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$AF, $91, $73] }
  emit SpcLoopStart, { count = $01 }
  emit SpcOctave, { octave = $05 }
  emit SpcNotes, { events = [$55, $91] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0A, $55, $91, $0A, $55, $91] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0A] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$91, $55, $0A, $91, $55, $0A] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$91] }
  emit SpcLoopEnd
  emit SpcLoopStart, { count = $01 }
  emit SpcOctave, { octave = $05 }
  emit SpcNotes, { events = [$46, $73, $AF] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$46, $73] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$AF] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$46, $73, $AF, $73, $46] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$AF] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$73, $46] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$AF, $73] }
  emit SpcLoopEnd
  emit SpcLoopStart, { count = $01 }
  emit SpcOctave, { octave = $05 }
  emit SpcNotes, { events = [$55, $91] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0A, $55, $91, $0A, $55, $91] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0A] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$91, $55, $0A, $91, $55, $0A] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$91] }
  emit SpcLoopEnd
  emit SpcLoopStart, { count = $01 }
  emit SpcOctave, { octave = $05 }
  emit SpcNotes, { events = [$46, $73, $AF] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$46, $73] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$AF] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$46, $73, $AF, $73, $46] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$AF] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$73, $46] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$AF, $73] }
  emit SpcLoopEnd
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$8B, $6D, $50, $41, $23] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$8C] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$05, $22, $04] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$9B, $7D, $50, $6E, $7D, $4D, $89] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$02, $2F, $11, $4D, $7A, $98, $69, $BE, $C7, $CD] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$73, $28, $0A] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$AF, $73, $28] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$AF, $73] }
  emit SpcJump, { target = (Song_GiveLoveItsRightfulTime_Phrase05 & $FFFF) }

Song_GiveLoveItsRightfulTime_Channel6:
  emit SpcNotes, { events = [$C8] }

Song_GiveLoveItsRightfulTime_Phrase06:
  emit SpcPan, { pan = $80 }
  emit SpcChannelVolume, { volume = $73 }
  emit SpcInstrument, { slot = $27 }
  emit SpcPitchModulationOn
  emit SpcPitchSlide, { parameters = [$C0, $60] }
  emit SpcLoopStart, { count = $01 }
  emit SpcLoopStart, { count = $01 }
  emit SpcOctave, { octave = $05 }
  emit SpcNotes, { events = [$91] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0A, $46, $91] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0A] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$46, $91] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0A, $46, $0A] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$91, $46] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0A] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$91, $46, $0A] }
  emit SpcLoopEnd
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$55, $91] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0A, $55, $91, $0A, $55, $91] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0A] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$91, $55, $0A, $91, $55, $0A] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$91, $73, $91] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0A, $55, $91, $0A, $55, $91] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0A] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$91, $55, $0A, $91, $55, $0A] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$91, $73, $AF] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$28, $73, $AF, $28, $73, $AF] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$28] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$AF, $73, $28, $AF, $73, $28] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$AF, $91, $AF] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$28, $73, $AF, $28, $73, $AF] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$28] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$AF, $73, $28, $B1] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0C] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$B1, $75, $28] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$AF, $64, $91] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$28, $64, $91, $28, $64, $91] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0A] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$91, $64, $28, $91, $64, $28] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$91, $73, $91] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$28, $64, $91, $28, $64, $91] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0A] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$91, $64, $28, $64, $28, $0A] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$AF] }
  emit SpcLoopEnd
  emit SpcChannelVolume, { volume = $A0 }
  emit SpcInstrument, { slot = $26 }
  emit SpcPitchSlideOff
  emit SpcPan, { pan = $50 }
  emit SpcADSRAttack, { value = $08 }
  emit SpcADSRSustainRate, { value = $07 }
  emit SpcVibrato, { parameters = [$0D, $10, $C4] }
  emit SpcNotes, { events = [$6D, $4D, $BC, $6D, $4D, $BC, $3C, $3C, $6D, $4D, $BC, $6D] }
  emit SpcNotes, { events = [$4D, $BC, $3C, $3C] }
  emit SpcChannelVolume, { volume = $9B }
  emit SpcNotes, { events = [$4B, $B4, $2D, $B6, $7D, $6E, $4B, $B4, $78, $B4, $69, $73] }
  emit SpcNotes, { events = [$C4, $CA] }
  emit SpcVibratoOff
  emit SpcJump, { target = (Song_GiveLoveItsRightfulTime_Phrase06 & $FFFF) }

Song_GiveLoveItsRightfulTime_Channel7:
  emit SpcNotes, { events = [$C8] }

Song_GiveLoveItsRightfulTime_Phrase07:
  emit SpcPan, { pan = $50 }
  emit SpcChannelVolume, { volume = $96 }
  emit SpcInstrument, { slot = $26 }
  emit SpcPitchModulationOn
  emit SpcADSRAttack, { value = $08 }
  emit SpcADSRSustainRate, { value = $07 }
  emit SpcVibrato, { parameters = [$0D, $10, $C4] }
  emit SpcOctave, { octave = $05 }
  emit SpcNotes, { events = [$04, $22, $41, $BC, $04, $23, $6E, $04, $22, $41, $BC, $22] }
  emit SpcNotes, { events = [$05, $41] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$A9] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$04, $23, $BC, $04] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$AA, $23, $5E, $8B, $5F, $BC, $20, $BC, $0A, $28, $46, $73] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$04, $22, $41, $BC, $04, $23, $6E, $04, $22, $41, $BC, $22] }
  emit SpcNotes, { events = [$05, $41] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$A9] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$04, $23, $BC, $04] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$AA, $23, $5E, $8B, $5F, $BC, $20, $BC, $0A, $28, $46, $55] }
  emit SpcChannelVolume, { volume = $9B }
  emit SpcInstrument, { slot = $28 }
  emit SpcPan, { pan = $80 }
  emit SpcVibratoOff
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$91] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0A, $55, $91] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$91] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0A, $55, $91] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$91] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0A, $55, $91] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$91] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0A, $55, $91] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$91] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0A, $55, $91] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$91] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0A, $55, $91] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$91] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0A, $55, $91] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$91] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0A, $55, $91] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$73, $AF] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$46, $73] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$73, $AF] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$46, $73] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$73, $AF] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$46, $73] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$73, $AF] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$46, $73] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$73, $AF] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$46, $73] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$73, $AF] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$46, $73] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$73, $AF] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$46, $73] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$73, $AF] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$46, $73] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$91] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0A, $55, $91] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$91] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0A, $55, $91] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$91] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0A, $55, $91] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$91] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0A, $55, $91] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$91] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0A, $55, $91] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$91] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0A, $55, $91] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$91] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0A, $55, $91] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$91] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0A, $55, $91] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$73, $AF] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$46, $73] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$73, $AF] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$46, $73] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$73, $AF] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$46, $73] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$73, $AF] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$46, $73] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$73, $AF] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$46, $73] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$73, $AF] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$46, $73] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$73, $AF] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$46, $73] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$73, $AF] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$46, $73] }
  emit SpcChannelVolume, { volume = $A5 }
  emit SpcInstrument, { slot = $26 }
  emit SpcPan, { pan = $40 }
  emit SpcADSRAttack, { value = $08 }
  emit SpcADSRSustainRate, { value = $07 }
  emit SpcVibrato, { parameters = [$0C, $10, $C4] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$1E, $B4, $00, $B6, $14, $32, $00, $B4, $4B, $B4, $1E, $28] }
  emit SpcNotes, { events = [$C4, $CA] }
  emit SpcJump, { target = (Song_GiveLoveItsRightfulTime_Phrase07 & $FFFF) }

Song_GiveLoveItsRightfulTime_Channel8:
  emit SpcNotes, { events = [$C8] }

Song_GiveLoveItsRightfulTime_Phrase08:
  emit SpcPan, { pan = $30 }
  emit SpcChannelVolume, { volume = $96 }
  emit SpcInstrument, { slot = $26 }
  emit SpcPitchModulationOn
  emit SpcADSRAttack, { value = $08 }
  emit SpcADSRSustainRate, { value = $07 }
  emit SpcVibrato, { parameters = [$0C, $10, $C4] }
  emit SpcOctave, { octave = $05 }
  emit SpcNotes, { events = [$8B, $A9] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$05, $BC] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$8B, $AA] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$41] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$8B, $A9] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$05, $BC] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$A9, $8C] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$05] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$6D, $8B, $AA, $BC, $8B, $6E] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$AA] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$40, $5E, $23, $BC] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$89, $BC, $73, $91] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0A, $46, $8B, $A9] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$05, $BC] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$8B, $AA] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$41] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$8B, $A9] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$05, $BC] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$A9, $8C] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$05] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$6D, $8B, $AA, $BC, $8B, $6E] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$AA] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$40, $5E, $23, $BC] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$89, $BC, $73, $91, $AF] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0A] }
  emit SpcChannelVolume, { volume = $91 }
  emit SpcNotes, { events = [$22, $02, $BC, $22, $02, $BC] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$A5, $A5] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$22, $02, $BC, $22, $02, $BC] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$A5, $A5] }
  emit SpcChannelVolume, { volume = $9B }
  emit SpcNotes, { events = [$96, $B4, $78, $B6, $7D, $9B, $87, $B4] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$0F, $B4, $00] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$AF, $C4, $CA] }
  emit SpcJump, { target = (Song_GiveLoveItsRightfulTime_Phrase08 & $FFFF) }

Song_GiveLoveItsRightfulTime_End:
