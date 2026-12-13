; SONG-0A - What the Forest Taught Me.
  emit SpcSongHeader, {
    payload_bytes = Song_WhatTheForestTaughtMe_End - Song_WhatTheForestTaughtMe - 2,
    pointer_origin = (Song_WhatTheForestTaughtMe_Channel1 & $FFFF),
    channel_starts = [
      (Song_WhatTheForestTaughtMe_Channel1 & $FFFF), (Song_WhatTheForestTaughtMe_Channel2 & $FFFF),
      (Song_WhatTheForestTaughtMe_Channel3 & $FFFF), (Song_WhatTheForestTaughtMe_Channel4 & $FFFF),
      (Song_WhatTheForestTaughtMe_Channel5 & $FFFF), (Song_WhatTheForestTaughtMe_Channel6 & $FFFF),
      (Song_WhatTheForestTaughtMe_Channel7 & $FFFF), (Song_WhatTheForestTaughtMe_End & $FFFF)
    ],
    channel_end = (Song_WhatTheForestTaughtMe_End & $FFFF)
  }

Song_WhatTheForestTaughtMe_Channel1:
  emit SpcGlobalVolume, { volume = $69 }
  emit SpcTempo, { tempo = $87 }
  emit SpcNotes, { events = [$D0] }

Song_WhatTheForestTaughtMe_Phrase01:
  emit SpcPan, { pan = $60 }
  emit SpcChannelVolume, { volume = $73 }
  emit SpcInstrument, { slot = $24 }
  emit SpcPitchModulationOn
  emit SpcLoopStart, { count = $01 }
  emit SpcNotes, { events = [$C3, $C3, $C3, $C3, $C3, $C3, $C3, $C3] }
  emit SpcLoopEnd
  emit SpcLoopStart, { count = $01 }
  emit SpcOctave, { octave = $06 }
  emit SpcNotes, { events = [$08, $71] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$08] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$71, $08, $71] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$08] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$71, $08, $71] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$08] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$71, $08, $71] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$08] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$71, $08, $71] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$08] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$71, $08, $71] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$08] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$71, $08, $71] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$08] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$71, $08, $71] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$08] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$71] }
  emit SpcLoopEnd
  emit SpcChannelVolume, { volume = $7D }
  emit SpcInstrument, { slot = $20 }
  emit SpcPan, { pan = $B0 }
  emit SpcLoopStart, { count = $01 }
  emit SpcOctave, { octave = $06 }
  emit SpcNotes, { events = [$32, $08, $CB] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$9B, $71, $CB, $50, $71, $53, $9B, $71, $CB, $4C, $44, $26] }
  emit SpcNotes, { events = [$3C] }
  emit SpcLoopEnd
  emit SpcJump, { target = (Song_WhatTheForestTaughtMe_Phrase01 & $FFFF) }

Song_WhatTheForestTaughtMe_Channel2:
  emit SpcNotes, { events = [$D1] }

Song_WhatTheForestTaughtMe_Phrase02:
  emit SpcChannelVolume, { volume = $7D }
  emit SpcInstrument, { slot = $20 }
  emit SpcPan, { pan = $B0 }
  emit SpcPitchModulationOn
  emit SpcLoopStart, { count = $01 }
  emit SpcNotes, { events = [$C3, $C3, $C3, $C3] }
  emit SpcLoopEnd
  emit SpcLoopStart, { count = $01 }
  emit SpcOctave, { octave = $06 }
  emit SpcNotes, { events = [$32, $08, $CB] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$9B, $71, $CB, $50, $35, $9E, $50, $35, $CB, $23, $08, $53] }
  emit SpcNotes, { events = [$23, $08, $CB] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$9A] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$08, $02] }
  emit SpcLoopEnd
  emit SpcLoopStart, { count = $01 }
  emit SpcOctave, { octave = $06 }
  emit SpcNotes, { events = [$41] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$71, $C8, $71] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$08, $CB, $23, $71, $26, $53, $44, $08] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$71] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$41] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$71, $C8, $71] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$08, $CB, $23, $71, $CB] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$04, $BE, $CD] }
  emit SpcLoopEnd
  emit SpcChannelVolume, { volume = $64 }
  emit SpcInstrument, { slot = $23 }
  emit SpcPan, { pan = $90 }
  emit SpcLoopStart, { count = $01 }
  emit SpcOctave, { octave = $06 }
  emit SpcNotes, { events = [$32, $08, $CB] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$9B, $71, $CB, $50, $71, $53, $9B, $71, $CB, $4C, $44, $26] }
  emit SpcNotes, { events = [$3C] }
  emit SpcLoopEnd
  emit SpcJump, { target = (Song_WhatTheForestTaughtMe_Phrase02 & $FFFF) }

Song_WhatTheForestTaughtMe_Channel3:
  emit SpcNotes, { events = [$D1] }

Song_WhatTheForestTaughtMe_Phrase03:
  emit SpcChannelVolume, { volume = $64 }
  emit SpcInstrument, { slot = $23 }
  emit SpcPan, { pan = $90 }
  emit SpcPitchModulationOn
  emit SpcVibrato, { parameters = [$14, $0D, $C4] }
  emit SpcLoopStart, { count = $01 }
  emit SpcOctave, { octave = $06 }
  emit SpcNotes, { events = [$41] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$71, $C8, $71] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$08, $CB, $23, $71, $26, $53, $44, $08] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$71] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$41] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$71, $C8, $71] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$08, $CB, $23, $71, $CB] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$04, $CB] }
  emit SpcLoopEnd
  emit SpcVibratoOff
  emit SpcLoopStart, { count = $01 }
  emit SpcOctave, { octave = $06 }
  emit SpcNotes, { events = [$32, $08, $CB] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$9B, $71, $CB, $50, $35, $9E, $50, $35, $CB, $23, $08, $53] }
  emit SpcNotes, { events = [$23, $08, $CB] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$9A] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$08, $02] }
  emit SpcLoopEnd
  emit SpcLoopStart, { count = $01 }
  emit SpcVibrato, { parameters = [$14, $0D, $C4] }
  emit SpcOctave, { octave = $06 }
  emit SpcNotes, { events = [$41] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$71, $C8, $71] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$08, $CB, $23, $71, $26, $53, $44, $08] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$71] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$41] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$71, $C8, $71] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$08, $CB, $23, $71, $CB] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$04, $BE, $CD] }
  emit SpcVibratoOff
  emit SpcLoopEnd
  emit SpcLoopStart, { count = $01 }
  emit SpcPan, { pan = $70 }
  emit SpcOctave, { octave = $05 }
  emit SpcNotes, { events = [$4F, $CB, $31, $CB, $20, $13, $CB, $00, $B4] }
  emit SpcLoopEnd
  emit SpcJump, { target = (Song_WhatTheForestTaughtMe_Phrase03 & $FFFF) }

Song_WhatTheForestTaughtMe_Channel4:
  emit SpcNotes, { events = [$D0] }

Song_WhatTheForestTaughtMe_Phrase04:
  emit SpcChannelVolume, { volume = $64 }
  emit SpcInstrument, { slot = $23 }
  emit SpcPan, { pan = $90 }
  emit SpcPitchModulationOn
  emit SpcVibrato, { parameters = [$14, $0E, $C4] }
  emit SpcLoopStart, { count = $01 }
  emit SpcOctave, { octave = $06 }
  emit SpcNotes, { events = [$05, $C8] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$50, $C8, $AA, $C8] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$05, $C8, $05, $C8] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$50, $C8] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$05, $C8, $4F, $CB] }
  emit SpcLoopEnd
  emit SpcVibratoOff
  emit SpcLoopStart, { count = $01 }
  emit SpcOctave, { octave = $05 }
  emit SpcNotes, { events = [$9E, $8F, $71, $CB, $53, $44, $26, $CB, $08] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$9E, $8F] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$35, $26, $08] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$9E, $CB, $9B, $8F, $71, $50, $35, $CB, $4F, $8F, $6B] }
  emit SpcLoopEnd
  emit SpcLoopStart, { count = $01 }
  emit SpcVibrato, { parameters = [$14, $0E, $C4] }
  emit SpcOctave, { octave = $06 }
  emit SpcNotes, { events = [$05, $C8] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$50, $C8, $AA, $C8] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$05, $C8, $05, $C8] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$50, $C8] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$05, $C8, $4F, $BE, $CD] }
  emit SpcVibratoOff
  emit SpcLoopEnd
  emit SpcChannelVolume, { volume = $64 }
  emit SpcInstrument, { slot = $22 }
  emit SpcPan, { pan = $50 }
  emit SpcLoopStart, { count = $01 }
  emit SpcOctave, { octave = $05 }
  emit SpcNotes, { events = [$08, $26, $35, $CB, $35, $53, $71, $CB, $71, $53, $71, $8F] }
  emit SpcNotes, { events = [$9B] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$08, $26, $35, $26, $08] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$9E, $8C, $71, $53, $69] }
  emit SpcLoopEnd
  emit SpcJump, { target = (Song_WhatTheForestTaughtMe_Phrase04 & $FFFF) }

Song_WhatTheForestTaughtMe_Channel5:
  emit SpcNotes, { events = [$D1] }

Song_WhatTheForestTaughtMe_Phrase05:
  emit SpcChannelVolume, { volume = $64 }
  emit SpcInstrument, { slot = $23 }
  emit SpcPan, { pan = $70 }
  emit SpcPitchModulationOn
  emit SpcLoopStart, { count = $01 }
  emit SpcOctave, { octave = $05 }
  emit SpcNotes, { events = [$05, $C8, $05, $C8, $05, $C8, $05, $C8, $05, $C8, $05, $C8] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$9B, $C8, $9B, $C8] }
  emit SpcLoopEnd
  emit SpcLoopStart, { count = $01 }
  emit SpcOctave, { octave = $05 }
  emit SpcNotes, { events = [$71, $53, $35, $CB, $26, $08] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$AD, $CB, $8F, $71, $53] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$08] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$9E, $8F, $71, $CB, $6E, $53, $35, $23, $08, $CB, $31, $26] }
  emit SpcNotes, { events = [$20] }
  emit SpcLoopEnd
  emit SpcLoopStart, { count = $01 }
  emit SpcOctave, { octave = $05 }
  emit SpcNotes, { events = [$05, $C8, $05, $C8, $05, $C8, $05, $C8, $05, $C8, $05, $C8] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$9B, $C8, $9B, $C8] }
  emit SpcLoopEnd
  emit SpcChannelVolume, { volume = $7D }
  emit SpcInstrument, { slot = $20 }
  emit SpcPan, { pan = $A0 }
  emit SpcLoopStart, { count = $01 }
  emit SpcOctave, { octave = $05 }
  emit SpcNotes, { events = [$4F, $CB, $31, $CB, $20, $13, $CB, $00, $B4] }
  emit SpcLoopEnd
  emit SpcJump, { target = (Song_WhatTheForestTaughtMe_Phrase05 & $FFFF) }

Song_WhatTheForestTaughtMe_Channel6:
  emit SpcNotes, { events = [$D0] }

Song_WhatTheForestTaughtMe_Phrase06:
  emit SpcChannelVolume, { volume = $7D }
  emit SpcInstrument, { slot = $20 }
  emit SpcPan, { pan = $A0 }
  emit SpcPitchModulationOn
  emit SpcLoopStart, { count = $01 }
  emit SpcNotes, { events = [$C3, $C3, $C3, $C3, $C3, $C3, $C3, $C3] }
  emit SpcLoopEnd
  emit SpcLoopStart, { count = $01 }
  emit SpcOctave, { octave = $06 }
  emit SpcNotes, { events = [$05, $C8] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$50, $C8, $AA, $C8] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$05, $C8, $05, $C8] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$50, $C8] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$05, $C8, $4F, $BE, $CD] }
  emit SpcLoopEnd
  emit SpcChannelVolume, { volume = $50 }
  emit SpcInstrument, { slot = $21 }
  emit SpcPan, { pan = $60 }
  emit SpcLoopStart, { count = $01 }
  emit SpcOctave, { octave = $05 }
  emit SpcNotes, { events = [$08, $26, $35, $CB, $35, $53, $71, $CB, $71, $53, $71, $8F] }
  emit SpcNotes, { events = [$9B] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$08, $26, $35, $26, $08] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$9E, $8C, $71, $53, $69] }
  emit SpcLoopEnd
  emit SpcJump, { target = (Song_WhatTheForestTaughtMe_Phrase06 & $FFFF) }

Song_WhatTheForestTaughtMe_Channel7:
  emit SpcNotes, { events = [$D1] }

Song_WhatTheForestTaughtMe_Phrase07:
  emit SpcChannelVolume, { volume = $64 }
  emit SpcInstrument, { slot = $24 }
  emit SpcPan, { pan = $50 }
  emit SpcPitchModulationOn
  emit SpcLoopStart, { count = $01 }
  emit SpcNotes, { events = [$C3, $C3, $C3, $C3, $C3, $C3, $C3, $C3] }
  emit SpcLoopEnd
  emit SpcLoopStart, { count = $01 }
  emit SpcOctave, { octave = $04 }
  emit SpcNotes, { events = [$08, $71] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$08, $CB] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$08, $71] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$08, $CB] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$08, $71] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$08] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$71, $08, $71] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$08, $CB] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$08, $71] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$08, $CB] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$08, $71] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$08, $CB] }
  emit SpcOctaveDecrement
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$9E] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$53, $9E, $CB] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$9E] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$53, $9E, $CB] }
  emit SpcLoopEnd
  emit SpcLoopStart, { count = $01 }
  emit SpcNotes, { events = [$C3, $C3, $C3, $C3] }
  emit SpcLoopEnd
  emit SpcJump, { target = (Song_WhatTheForestTaughtMe_Phrase07 & $FFFF) }

Song_WhatTheForestTaughtMe_End:
