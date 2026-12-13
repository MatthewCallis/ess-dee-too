; The resident sound-effect directory at ARAM $2C00 selects up to two channel streams per effect.
; Voices share the music sequencer. Some directory entries begin inside the preceding stream.
base SPC_SFX_BYTECODE

SoundEffect_00_Channel1:
  emit SpcChannelVolume, { volume = $F0 }
  emit SpcInstrument, { slot = $06 }
  emit SpcOctave, { octave = $08 }
  emit SpcVibrato, { parameters = [$00, $18, $C1] }
  emit SpcNoteGateParameter, { value = $25 }
  emit SpcADSRSustainRate, { value = $15 }
  emit SpcNotes, { events = [$50] }
  emit SpcChannelEnd

SoundEffect_01_Channel1:
  emit SpcInstrument, { slot = $0A }
  emit SpcOctave, { octave = $04 }
  emit SpcVibrato, { parameters = [$00, $04, $FF] }
  emit SpcNotes, { events = [$0A, $56] }
  emit SpcChannelEnd

SoundEffect_01_Channel2:
  emit SpcOctave, { octave = $04 }
  emit SpcVibrato, { parameters = [$00, $04, $FF] }
  emit SpcNoteGateParameter, { value = $30 }
  emit SpcEchoOn
  emit SpcDelayedPitchParameter, { parameters = [$14, $38] }
  emit SpcNotes, { events = [$73, $1A] }
  emit SpcChannelEnd

SoundEffect_02_Channel1:
  emit SpcChannelVolume, { volume = $80 }
  emit SpcTremolo, { parameters = [$00, $08, $C9] }
  emit SpcOctave, { octave = $06 }
  emit SpcNotes, { events = [$57] }
  emit SpcOctave, { octave = $01 }
  emit SpcDelayedPitchParameter, { parameters = [$0C, $4C] }
  emit SpcADSRSustainRate, { value = $16 }
  emit SpcNotes, { events = [$0A] }
  emit SpcChannelEnd

SoundEffect_03_Channel1:
  emit SpcOctave, { octave = $02 }
  emit SpcDelayedPitchParameter, { parameters = [$24, $71] }
  emit SpcNotes, { events = [$55] }
  emit SpcADSRSustainRate, { value = $1A }
  emit SpcNotes, { events = [$C0] }
  emit SpcChannelEnd

SoundEffect_03_Channel2:
  emit SpcInstrument, { slot = $08 }
  emit SpcOctave, { octave = $02 }
  emit SpcDelayedPitchParameter, { parameters = [$18, $71] }
  emit SpcNotes, { events = [$0A] }
  emit SpcADSRSustainRate, { value = $1A }
  emit SpcNotes, { events = [$C0] }
  emit SpcChannelEnd

SoundEffect_04_Channel1:
  emit SpcTranspose, { semitones = $02 }

; SoundEffect_04_Channel1 also reaches this entry.
SoundEffect_04_Channel2:
  emit SpcOctave, { octave = $09 }
  emit SpcDelayedPitchParameter, { parameters = [$10, $60] }
  emit SpcNotes, { events = [$08] }
  emit SpcChannelEnd

SoundEffect_05_Channel1:
  emit SpcNoteGateParameter, { value = $04 }

; SoundEffect_05_Channel1 also reaches this entry.
SoundEffect_05_Channel2:
  emit SpcChannelVolume, { volume = $3C }
  emit SpcInstrument, { slot = $03 }
  emit SpcOctave, { octave = $2F }
  emit SpcVibrato, { parameters = [$00, $08, $FF] }
  emit SpcLoopStart, { count = $04 }
  emit SpcTransposeAdd, { semitones = $02 }
  emit SpcDelayedPitchParameter, { parameters = [$2C, $1D] }
  emit SpcNotes, { events = [$06, $C0] }
  emit SpcLoopEnd
  emit SpcADSRSustainRate, { value = $16 }
  emit SpcNotes, { events = [$B9] }
  emit SpcChannelEnd

SoundEffect_06_Channel1:
  emit SpcInstrument, { slot = $05 }
  emit SpcOctave, { octave = $1A }
  emit SpcVibrato, { parameters = [$0C, $0C, $89] }
  emit SpcADSRAttack, { value = $06 }
  emit SpcDelayedPitchParameter, { parameters = [$0C, $2C] }
  emit SpcNotes, { events = [$71] }
  emit SpcDelayedPitchParameter, { parameters = [$00, $0A] }
  emit SpcADSRSustainRate, { value = $0F }
  emit SpcNotes, { events = [$B4, $B9] }
  emit SpcChannelEnd

SoundEffect_06_Channel2:
  emit SpcInstrument, { slot = $03 }
  emit SpcOctave, { octave = $1A }
  emit SpcVibrato, { parameters = [$0C, $0C, $89] }
  emit SpcADSRAttack, { value = $06 }
  emit SpcDelayedPitchParameter, { parameters = [$0C, $2C] }
  emit SpcNotes, { events = [$62] }
  emit SpcNoteGateParameter, { value = $03 }
  emit SpcInstrument, { slot = $05 }
  emit SpcDelayedPitchParameter, { parameters = [$00, $01] }
  emit SpcADSRSustainRate, { value = $0F }
  emit SpcNotes, { events = [$B4, $B9] }
  emit SpcChannelEnd

SoundEffect_07_Channel1:
  emit SpcNoteGateParameter, { value = $08 }

; SoundEffect_07_Channel1 also reaches this entry.
SoundEffect_07_Channel2:
  emit SpcInstrument, { slot = $05 }
  emit SpcOctave, { octave = $06 }
  emit SpcChannelVolume, { volume = $8C }
  emit SpcPanRamp, { parameters = [$00, $80] }
  emit SpcTremolo, { parameters = [$00, $07, $FF] }
  emit SpcADSRSustainRate, { value = $13 }
  emit SpcDelayedPitchParameter, { parameters = [$30, $05] }
  emit SpcNotes, { events = [$A7] }
  emit SpcChannelEnd

SoundEffect_08_Channel1:
  emit SpcChannelVolume, { volume = $B4 }
  emit SpcOctave, { octave = $02 }
  emit SpcVibrato, { parameters = [$00, $04, $E4] }
  emit SpcADSRAttack, { value = $08 }
  emit SpcADSRSustainRate, { value = $15 }
  emit SpcNotes, { events = [$8C, $C1] }
  emit SpcChannelEnd

SoundEffect_08_Channel2:
  emit SpcChannelVolume, { volume = $B4 }
  emit SpcInstrument, { slot = $07 }
  emit SpcOctave, { octave = $03 }
  emit SpcVibrato, { parameters = [$00, $04, $FF] }
  emit SpcADSRSustainRate, { value = $15 }
  emit SpcNotes, { events = [$8C, $C1] }
  emit SpcChannelEnd

SoundEffect_09_Channel1:
  emit SpcChannelVolume, { volume = $B4 }
  emit SpcInstrument, { slot = $01 }
  emit SpcOctave, { octave = $07 }
  emit SpcNoteGateParameter, { value = $15 }
  emit SpcADSRSustainRate, { value = $15 }
  emit SpcNotes, { events = [$9C] }
  emit SpcChannelEnd

SoundEffect_0A_Channel1:
  emit SpcInstrument, { slot = $03 }
  emit SpcOctave, { octave = $04 }
  emit SpcDelayedPitchParameter, { parameters = [$0C, $30] }
  emit SpcNotes, { events = [$74] }
  emit SpcChannelEnd

SoundEffect_0A_Channel2:
  emit SpcInstrument, { slot = $04 }
  emit SpcOctave, { octave = $04 }
  emit SpcNoteGateParameter, { value = $08 }
  emit SpcEchoOn
  emit SpcDelayedPitchParameter, { parameters = [$0C, $4B] }
  emit SpcNotes, { events = [$74] }
  emit SpcChannelEnd

SoundEffect_0B_Channel1:
  emit SpcInstrument, { slot = $08 }
  emit SpcOctave, { octave = $04 }
  emit SpcNotes, { events = [$93, $3B, $95] }
  emit SpcChannelEnd

SoundEffect_0B_Channel2:
  emit SpcOctave, { octave = $07 }
  emit SpcNotes, { events = [$2A, $95, $68] }
  emit SpcChannelEnd

SoundEffect_0C_Channel1:
  emit SpcPanRamp, { parameters = [$00, $80] }
  emit SpcInstrument, { slot = $03 }
  emit SpcOctave, { octave = $08 }
  emit SpcPanRamp, { parameters = [$00, $80] }
  emit SpcDelayedPitchParameter, { parameters = [$28, $74] }
  emit SpcVibrato, { parameters = [$00, $04, $FF] }
  emit SpcNotes, { events = [$56] }
  emit SpcChannelEnd

SoundEffect_0D_Channel1:
  emit SpcPanRamp, { parameters = [$00, $80] }
  emit SpcInstrument, { slot = $02 }
  emit SpcOctave, { octave = $05 }
  emit SpcNoteGateParameter, { value = $04 }
  emit SpcDelayedPitchParameter, { parameters = [$0C, $0C] }
  emit SpcNotes, { events = [$0D] }
  emit SpcDelayedPitchParameter, { parameters = [$10, $0C] }
  emit SpcNotes, { events = [$66] }
  emit SpcChannelEnd

SoundEffect_0D_Channel2:
  emit SpcPanRamp, { parameters = [$00, $80] }
  emit SpcInstrument, { slot = $03 }
  emit SpcOctave, { octave = $05 }
  emit SpcDelayedPitchParameter, { parameters = [$0C, $0C] }
  emit SpcNotes, { events = [$0D] }
  emit SpcDelayedPitchParameter, { parameters = [$10, $0C] }
  emit SpcNotes, { events = [$66] }
  emit SpcChannelEnd

SoundEffect_0E_Channel1:
  emit SpcInstrument, { slot = $03 }
  emit SpcOctave, { octave = $07 }
  emit SpcPanRamp, { parameters = [$00, $80] }
  emit SpcVibrato, { parameters = [$00, $18, $DD] }
  emit SpcNotes, { events = [$94] }
  emit SpcDelayedPitchParameter, { parameters = [$18, $7E] }
  emit SpcADSRSustainRate, { value = $14 }
  emit SpcNotes, { events = [$71] }
  emit SpcChannelEnd

SoundEffect_0F_Channel1:
  emit SpcChannelVolume, { volume = $90 }
  emit SpcInstrument, { slot = $00 }
  emit SpcOctave, { octave = $02 }
  emit SpcTremolo, { parameters = [$00, $00, $F1] }
  emit SpcNotes, { events = [$4B, $B9] }
  emit SpcADSRSustainRate, { value = $11 }
  emit SpcNotes, { events = [$B6] }
  emit SpcChannelEnd

SoundEffect_0F_Channel2:
  emit SpcChannelVolume, { volume = $90 }
  emit SpcInstrument, { slot = $03 }
  emit SpcOctave, { octave = $06 }
  emit SpcEchoOn
  emit SpcLoopStart, { count = $04 }
  emit SpcDelayedPitchParameter, { parameters = [$3C, $C8] }
  emit SpcNotes, { events = [$84] }
  emit SpcLoopEnd
  emit SpcLoopStart, { count = $04 }
  emit SpcDelayedPitchParameter, { parameters = [$3C, $C8] }
  emit SpcNotes, { events = [$81] }
  emit SpcLoopEnd
  emit SpcLoopStart, { count = $02 }
  emit SpcDelayedPitchParameter, { parameters = [$3C, $C8] }
  emit SpcNotes, { events = [$80] }
  emit SpcLoopEnd
  emit SpcVolumeRamp, { ticks = $78, target_volume = $00 }
  emit SpcLoopStart, { count = $06 }
  emit SpcDelayedPitchParameter, { parameters = [$3C, $C8] }
  emit SpcNotes, { events = [$7E] }
  emit SpcLoopEnd
  emit SpcChannelEnd

SoundEffect_10_Channel1:
  emit SpcChannelVolume, { volume = $90 }
  emit SpcInstrument, { slot = $00 }
  emit SpcOctave, { octave = $02 }
  emit SpcTremolo, { parameters = [$00, $00, $F1] }
  emit SpcNotes, { events = [$4B, $B4, $B6, $BC] }
  emit SpcADSRSustainRate, { value = $11 }
  emit SpcNotes, { events = [$B6] }
  emit SpcChannelEnd

SoundEffect_10_Channel2:
  emit SpcChannelVolume, { volume = $90 }
  emit SpcInstrument, { slot = $03 }
  emit SpcOctave, { octave = $06 }
  emit SpcEchoOn
  emit SpcLoopStart, { count = $0C }
  emit SpcDelayedPitchParameter, { parameters = [$3C, $C8] }
  emit SpcNotes, { events = [$84] }
  emit SpcLoopEnd
  emit SpcLoopStart, { count = $0A }
  emit SpcDelayedPitchParameter, { parameters = [$3C, $C8] }
  emit SpcNotes, { events = [$81] }
  emit SpcLoopEnd
  emit SpcLoopStart, { count = $07 }
  emit SpcDelayedPitchParameter, { parameters = [$3C, $C8] }
  emit SpcNotes, { events = [$80] }
  emit SpcLoopEnd
  emit SpcVolumeRamp, { ticks = $78, target_volume = $00 }
  emit SpcLoopStart, { count = $06 }
  emit SpcDelayedPitchParameter, { parameters = [$3C, $C8] }
  emit SpcNotes, { events = [$7E] }
  emit SpcLoopEnd
  emit SpcChannelEnd

SoundEffect_11_Channel1:
  emit SpcOctave, { octave = $09 }
  emit SpcNoiseOn
  emit SpcNoiseClock, { rate = $16 }
  emit SpcNotes, { events = [$0E] }
  emit SpcNoiseClock, { rate = $17 }
  emit SpcADSRSustainRate, { value = $17 }
  emit SpcNotes, { events = [$28] }
  emit SpcChannelEnd

SoundEffect_11_Channel2:
  emit SpcOctave, { octave = $07 }
  emit SpcNoteGateParameter, { value = $30 }
  emit SpcNotes, { events = [$0E] }
  emit SpcADSRSustainRate, { value = $17 }
  emit SpcNotes, { events = [$27] }
  emit SpcChannelEnd

SoundEffect_12_Channel1:
  emit SpcOctave, { octave = $01 }
  emit SpcNotes, { events = [$2B] }
  emit SpcVolumeRamp, { ticks = $C8, target_volume = $FF }
  emit SpcNotes, { events = [$4A] }
  emit SpcLoopStart, { count = $00 }
  emit SpcNotes, { events = [$C2] }
  emit SpcLoopEnd

; SoundEffect_12_Channel1 also reaches this entry.
SoundEffect_12_Channel2:
  emit SpcOctave, { octave = $01 }
  emit SpcNotes, { events = [$D0] }
  emit SpcEchoOn
  emit SpcNotes, { events = [$29] }
  emit SpcVolumeRamp, { ticks = $C8, target_volume = $FF }
  emit SpcNotes, { events = [$3B] }
  emit SpcLoopStart, { count = $00 }
  emit SpcNotes, { events = [$C2] }
  emit SpcLoopEnd

; SoundEffect_12_Channel1 and SoundEffect_12_Channel2 also reach this entry.
SoundEffect_13_Channel1:
  emit SpcInstrument, { slot = $05 }
  emit SpcOctave, { octave = $05 }
  emit SpcPanRamp, { parameters = [$00, $80] }
  emit SpcPitchModulationOn
  emit SpcDelayedPitchParameter, { parameters = [$30, $18] }
  emit SpcADSRAttack, { value = $06 }
  emit SpcNotes, { events = [$6F] }
  emit SpcChannelEnd

SoundEffect_13_Channel2:
  emit SpcInstrument, { slot = $05 }
  emit SpcOctave, { octave = $05 }
  emit SpcPanRamp, { parameters = [$00, $80] }
  emit SpcPitchModulationOn
  emit SpcNoteGateParameter, { value = $14 }
  emit SpcDelayedPitchParameter, { parameters = [$30, $18] }
  emit SpcADSRAttack, { value = $06 }
  emit SpcNotes, { events = [$06] }
  emit SpcChannelEnd

SoundEffect_14_Channel1:
  emit SpcInstrument, { slot = $05 }
  emit SpcOctave, { octave = $07 }
  emit SpcPanRamp, { parameters = [$00, $80] }
  emit SpcPitchModulationOn
  emit SpcDelayedPitchParameter, { parameters = [$30, $E7] }
  emit SpcADSRAttack, { value = $06 }
  emit SpcNotes, { events = [$6F] }
  emit SpcChannelEnd

SoundEffect_14_Channel2:
  emit SpcInstrument, { slot = $05 }
  emit SpcOctave, { octave = $07 }
  emit SpcPanRamp, { parameters = [$00, $80] }
  emit SpcPitchModulationOn
  emit SpcNoteGateParameter, { value = $14 }
  emit SpcDelayedPitchParameter, { parameters = [$30, $E7] }
  emit SpcADSRAttack, { value = $06 }
  emit SpcNotes, { events = [$06] }
  emit SpcChannelEnd

SoundEffect_15_Channel1:
  emit SpcNoiseOn
  emit SpcNoiseClock, { rate = $12 }
  emit SpcNotes, { events = [$0A] }
  emit SpcNoiseClock, { rate = $1A }
  emit SpcADSRSustainRate, { value = $14 }
  emit SpcNotes, { events = [$04] }
  emit SpcNoiseClock, { rate = $1E }
  emit SpcChannelEnd

SoundEffect_15_Channel2:
  emit SpcOctave, { octave = $02 }
  emit SpcNotes, { events = [$0A] }
  emit SpcADSRSustainRate, { value = $14 }
  emit SpcNotes, { events = [$04] }
  emit SpcChannelEnd

SoundEffect_16_Channel1:
  emit SpcInstrument, { slot = $05 }
  emit SpcPitchModulationOn
  emit SpcNoiseOn
  emit SpcLoopStart, { count = $01 }
  emit SpcNoiseClock, { rate = $10 }
  emit SpcNotes, { events = [$0B] }
  emit SpcNoiseClock, { rate = $1A }
  emit SpcNotes, { events = [$09] }
  emit SpcLoopEnd
  emit SpcNoiseClock, { rate = $10 }
  emit SpcADSRAttack, { value = $08 }
  emit SpcADSRSustainRate, { value = $0F }
  emit SpcNotes, { events = [$00, $B9] }
  emit SpcChannelEnd

SoundEffect_16_Channel2:
  emit SpcOctave, { octave = $03 }
  emit SpcTremolo, { parameters = [$00, $00, $F1] }
  emit SpcPitchModulationOn
  emit SpcLoopStart, { count = $01 }
  emit SpcNotes, { events = [$0B, $63] }
  emit SpcLoopEnd
  emit SpcOctaveDecrement
  emit SpcADSRAttack, { value = $08 }
  emit SpcADSRSustainRate, { value = $0F }
  emit SpcNotes, { events = [$3C, $B9] }
  emit SpcChannelEnd

SoundEffect_17_Channel1:
  emit SpcInstrument, { slot = $03 }
  emit SpcOctave, { octave = $06 }
  emit SpcPanRamp, { parameters = [$00, $80] }
  emit SpcPitchModulationOn
  emit SpcTremolo, { parameters = [$00, $0C, $E9] }
  emit SpcNoteGateParameter, { value = $50 }
  emit SpcADSRSustainRate, { value = $12 }
  emit SpcNotes, { events = [$A5] }
  emit SpcChannelEnd

SoundEffect_17_Channel2:
  emit SpcInstrument, { slot = $03 }
  emit SpcOctave, { octave = $06 }
  emit SpcPanRamp, { parameters = [$00, $80] }
  emit SpcPitchModulationOn
  emit SpcEchoOn
  emit SpcTremolo, { parameters = [$00, $0C, $FF] }
  emit SpcNoteGateParameter, { value = $48 }
  emit SpcADSRSustainRate, { value = $12 }
  emit SpcNotes, { events = [$A7] }
  emit SpcChannelEnd

SoundEffect_18_Channel1:
  emit SpcChannelVolume, { volume = $8C }
  emit SpcInstrument, { slot = $07 }
  emit SpcOctave, { octave = $03 }
  emit SpcNotes, { events = [$1C] }
  emit SpcChannelEnd

SoundEffect_18_Channel2:
  emit SpcOctave, { octave = $07 }
  emit SpcEchoOn
  emit SpcVibrato, { parameters = [$00, $00, $C9] }
  emit SpcNotes, { events = [$A4] }
  emit SpcChannelVolume, { volume = $50 }
  emit SpcDelayedPitchParameter, { parameters = [$08, $0B] }
  emit SpcNotes, { events = [$0A] }
  emit SpcChannelEnd

SoundEffect_19_Channel1:
  emit SpcChannelVolume, { volume = $A0 }
  emit SpcOctave, { octave = $06 }
  emit SpcVibrato, { parameters = [$00, $00, $FB] }
  emit SpcPitchSlide, { parameters = [$04, $D2] }
  emit SpcADSRAttack, { value = $08 }
  emit SpcLoopStart, { count = $03 }
  emit SpcDelayedPitchParameter, { parameters = [$0C, $08] }
  emit SpcNotes, { events = [$55] }
  emit SpcLoopEnd
  emit SpcChannelEnd

SoundEffect_19_Channel2:
  emit SpcChannelVolume, { volume = $30 }
  emit SpcInstrument, { slot = $03 }
  emit SpcOctave, { octave = $06 }
  emit SpcVibrato, { parameters = [$00, $00, $FB] }
  emit SpcPitchSlide, { parameters = [$04, $28] }
  emit SpcADSRAttack, { value = $08 }
  emit SpcLoopStart, { count = $03 }
  emit SpcDelayedPitchParameter, { parameters = [$18, $1C] }
  emit SpcNotes, { events = [$55] }
  emit SpcLoopEnd
  emit SpcChannelEnd

SoundEffect_1A_Channel1:
  emit SpcInstrument, { slot = $07 }
  emit SpcOctave, { octave = $0A }
  emit SpcTremolo, { parameters = [$00, $01, $F8] }
  emit SpcPitchSlide, { parameters = [$18, $3C] }
  emit SpcADSRSustainRate, { value = $14 }
  emit SpcNotes, { events = [$78] }
  emit SpcChannelEnd

SoundEffect_1A_Channel2:
  emit SpcInstrument, { slot = $0A }
  emit SpcOctave, { octave = $0A }
  emit SpcEchoOn
  emit SpcTremolo, { parameters = [$00, $02, $F8] }
  emit SpcPitchSlide, { parameters = [$18, $C3] }
  emit SpcADSRSustainRate, { value = $14 }
  emit SpcNotes, { events = [$78] }
  emit SpcChannelEnd

SoundEffect_1B_Channel1:
  emit SpcChannelVolume, { volume = $B4 }
  emit SpcOctave, { octave = $01 }
  emit SpcADSRAttack, { value = $08 }
  emit SpcADSRSustainRate, { value = $17 }
  emit SpcDelayedPitchParameter, { parameters = [$18, $3C] }
  emit SpcNotes, { events = [$07] }
  emit SpcChannelEnd

SoundEffect_1C_Channel1:
  emit SpcInstrument, { slot = $04 }
  emit SpcOctave, { octave = $05 }
  emit SpcADSRAttack, { value = $0A }
  emit SpcNotes, { events = [$2B] }
  emit SpcDelayedPitchParameter, { parameters = [$18, $47] }
  emit SpcNotes, { events = [$28] }
  emit SpcChannelEnd

SoundEffect_1C_Channel2:
  emit SpcInstrument, { slot = $03 }
  emit SpcOctave, { octave = $01 }
  emit SpcADSRAttack, { value = $0A }
  emit SpcVibrato, { parameters = [$00, $00, $FF] }
  emit SpcDelayedPitchParameter, { parameters = [$18, $6E] }
  emit SpcNotes, { events = [$55] }
  emit SpcChannelEnd

SoundEffect_1D_Channel1:
  emit SpcTranspose, { semitones = $03 }

; SoundEffect_1D_Channel1 also reaches this entry.
SoundEffect_1D_Channel2:
  emit SpcChannelVolume, { volume = $80 }
  emit SpcOctave, { octave = $02 }
  emit SpcPitchModulationOn
  emit SpcTremolo, { parameters = [$00, $0C, $7F] }
  emit SpcADSRSustainRate, { value = $11 }
  emit SpcNotes, { events = [$2D] }
  emit SpcChannelEnd

SoundEffect_1E_Channel1:
  emit SpcChannelVolume, { volume = $FF }
  emit SpcInstrument, { slot = $03 }
  emit SpcOctave, { octave = $02 }
  emit SpcLoopStart, { count = $00 }
  emit SpcNotes, { events = [$93, $CC, $B1, $D1, $C3] }
  emit SpcLoopEnd
  emit SpcChannelEnd

SoundEffect_1E_Channel2:
  emit SpcChannelVolume, { volume = $FF }
  emit SpcInstrument, { slot = $03 }
  emit SpcOctave, { octave = $03 }
  emit SpcEchoOn
  emit SpcLoopStart, { count = $00 }
  emit SpcNotes, { events = [$D1, $48, $CC, $75, $C3] }
  emit SpcLoopEnd
  emit SpcChannelEnd

SoundEffect_1F_Channel1:
  emit SpcInstrument, { slot = $07 }
  emit SpcOctave, { octave = $04 }
  emit SpcDelayedPitchParameter, { parameters = [$18, $04] }
  emit SpcNotes, { events = [$08] }
  emit SpcADSRSustainRate, { value = $12 }
  emit SpcNotes, { events = [$B6] }
  emit SpcChannelEnd

SoundEffect_1F_Channel2:
  emit SpcInstrument, { slot = $07 }
  emit SpcOctave, { octave = $04 }
  emit SpcNoteGateParameter, { value = $04 }
  emit SpcDelayedPitchParameter, { parameters = [$18, $04] }
  emit SpcNotes, { events = [$26] }
  emit SpcADSRSustainRate, { value = $12 }
  emit SpcNotes, { events = [$B6] }
  emit SpcChannelEnd

SoundEffect_20_Channel1:
  emit SpcInstrument, { slot = $03 }
  emit SpcNoiseOn
  emit SpcNoiseClock, { rate = $1E }
  emit SpcNotes, { events = [$0B, $0D] }
  emit SpcADSRSustainRate, { value = $11 }
  emit SpcNotes, { events = [$00] }
  emit SpcChannelEnd

SoundEffect_20_Channel2:
  emit SpcOctave, { octave = $02 }
  emit SpcNotes, { events = [$D1, $0C] }
  emit SpcADSRSustainRate, { value = $11 }
  emit SpcNotes, { events = [$5A] }
  emit SpcChannelEnd

SoundEffect_21_Channel1:
  emit SpcInstrument, { slot = $07 }
  emit SpcOctave, { octave = $1A }
  emit SpcDelayedPitchParameter, { parameters = [$08, $02] }
  emit SpcNotes, { events = [$58, $CF, $B2] }
  emit SpcChannelEnd

SoundEffect_21_Channel2:
  emit SpcInstrument, { slot = $0A }
  emit SpcOctave, { octave = $2E }
  emit SpcDelayedPitchParameter, { parameters = [$08, $04] }
  emit SpcNotes, { events = [$58, $CF, $B2] }
  emit SpcChannelEnd

SoundEffect_22_Channel1:
  emit SpcChannelVolume, { volume = $10 }
  emit SpcPanRamp, { parameters = [$00, $80] }
  emit SpcOctave, { octave = $03 }
  emit SpcPitchSlide, { parameters = [$FF, $81] }
  emit SpcNotes, { events = [$00] }
  emit SpcLoopStart, { count = $00 }
  emit SpcNotes, { events = [$B4] }
  emit SpcLoopEnd
  emit SpcChannelEnd

SoundEffect_22_Channel2:
  emit SpcChannelVolume, { volume = $10 }
  emit SpcPanRamp, { parameters = [$00, $80] }
  emit SpcNoiseOn
  emit SpcNoiseClock, { rate = $1E }
  emit SpcNotes, { events = [$4B] }
  emit SpcLoopStart, { count = $00 }
  emit SpcNotes, { events = [$B4] }
  emit SpcLoopEnd
  emit SpcChannelEnd

SoundEffect_23_Channel1:
  emit SpcChannelVolume, { volume = $8C }
  emit SpcPanRamp, { parameters = [$00, $80] }
  emit SpcInstrument, { slot = $03 }
  emit SpcOctave, { octave = $4A }
  emit SpcVibrato, { parameters = [$00, $00, $FF] }
  emit SpcTranspose, { semitones = $04 }
  emit SpcDelayedPitchParameter, { parameters = [$02, $10] }
  emit SpcVolumeRamp, { ticks = $C8, target_volume = $00 }
  emit SpcLoopStart, { count = $0F }
  emit SpcADSRSustainRate, { value = $1A }
  emit SpcNotes, { events = [$0A] }
  emit SpcLoopEnd
  emit SpcChannelEnd

SoundEffect_23_Channel2:
  emit SpcChannelVolume, { volume = $78 }
  emit SpcPanRamp, { parameters = [$00, $80] }
  emit SpcInstrument, { slot = $0A }
  emit SpcOctave, { octave = $0E }
  emit SpcVibrato, { parameters = [$00, $00, $F1] }
  emit SpcEchoOn
  emit SpcVolumeRamp, { ticks = $C8, target_volume = $00 }
  emit SpcLoopStart, { count = $0F }
  emit SpcADSRSustainRate, { value = $1A }
  emit SpcNotes, { events = [$0A] }
  emit SpcLoopEnd
  emit SpcChannelEnd

SoundEffect_24_Channel1:
  emit SpcInstrument, { slot = $00 }
  emit SpcNoiseOn
  emit SpcNoiseClock, { rate = $1C }
  emit SpcNotes, { events = [$B2] }
  emit SpcNoiseClock, { rate = $1E }
  emit SpcADSRSustainRate, { value = $18 }
  emit SpcNotes, { events = [$A9] }
  emit SpcChannelEnd

SoundEffect_25_Channel1:
  emit SpcChannelVolume, { volume = $28 }
  emit SpcOctave, { octave = $06 }
  emit SpcVibrato, { parameters = [$00, $0C, $FF] }
  emit SpcTremolo, { parameters = [$00, $0A, $FF] }
  emit SpcNotes, { events = [$04, $C0] }
  emit SpcADSRSustainRate, { value = $1C }
  emit SpcNotes, { events = [$C0] }
  emit SpcChannelEnd

SoundEffect_26_Channel1:
  emit SpcNoteGateParameter, { value = $04 }

; SoundEffect_26_Channel1 also reaches this entry.
SoundEffect_26_Channel2:
  emit SpcChannelVolume, { volume = $B4 }
  emit SpcInstrument, { slot = $05 }
  emit SpcOctave, { octave = $07 }
  emit SpcPanRamp, { parameters = [$00, $80] }
  emit SpcVibrato, { parameters = [$00, $14, $BB] }
  emit SpcNotes, { events = [$0D] }
  emit SpcADSRSustainRate, { value = $17 }
  emit SpcNotes, { events = [$92] }
  emit SpcChannelEnd

SoundEffect_27_Channel1:
  emit SpcPanRamp, { parameters = [$00, $80] }
  emit SpcInstrument, { slot = $02 }
  emit SpcOctave, { octave = $08 }
  emit SpcDelayedPitchParameter, { parameters = [$30, $04] }
  emit SpcNotes, { events = [$43] }
  emit SpcChannelEnd

SoundEffect_27_Channel2:
  emit SpcPanRamp, { parameters = [$00, $80] }
  emit SpcInstrument, { slot = $02 }
  emit SpcOctave, { octave = $08 }
  emit SpcEchoOn
  emit SpcDelayedPitchParameter, { parameters = [$30, $04] }
  emit SpcNotes, { events = [$43] }
  emit SpcChannelEnd

SoundEffect_28_Channel1:
  emit SpcPanRamp, { parameters = [$00, $80] }
  emit SpcInstrument, { slot = $0A }
  emit SpcOctave, { octave = $07 }
  emit SpcVibrato, { parameters = [$00, $04, $FF] }
  emit SpcNotes, { events = [$0D, $67] }
  emit SpcChannelEnd

SoundEffect_28_Channel2:
  emit SpcChannelVolume, { volume = $64 }
  emit SpcInstrument, { slot = $0A }
  emit SpcOctave, { octave = $07 }
  emit SpcTranspose, { semitones = $03 }
  emit SpcVibrato, { parameters = [$00, $04, $FF] }
  emit SpcEchoOn
  emit SpcNotes, { events = [$0D, $67] }
  emit SpcChannelEnd

SoundEffect_29_Channel1:
  emit SpcPanRamp, { parameters = [$00, $80] }
  emit SpcInstrument, { slot = $05 }
  emit SpcOctave, { octave = $07 }
  emit SpcDelayedPitchParameter, { parameters = [$0C, $7C] }
  emit SpcNotes, { events = [$1A] }
  emit SpcChannelEnd

SoundEffect_2A_Channel1:
  emit SpcPanRamp, { parameters = [$00, $80] }
  emit SpcInstrument, { slot = $03 }
  emit SpcOctave, { octave = $04 }
  emit SpcADSRSustainRate, { value = $13 }
  emit SpcDelayedPitchParameter, { parameters = [$30, $50] }
  emit SpcNotes, { events = [$4D] }
  emit SpcChannelEnd

SoundEffect_2A_Channel2:
  emit SpcPanRamp, { parameters = [$00, $80] }
  emit SpcInstrument, { slot = $03 }
  emit SpcOctave, { octave = $04 }
  emit SpcEchoOn
  emit SpcNoteGateParameter, { value = $04 }
  emit SpcADSRSustainRate, { value = $13 }
  emit SpcDelayedPitchParameter, { parameters = [$30, $50] }
  emit SpcNotes, { events = [$4D] }
  emit SpcChannelEnd

SoundEffect_2B_Channel1:
  emit SpcPanRamp, { parameters = [$00, $80] }
  emit SpcInstrument, { slot = $03 }
  emit SpcOctave, { octave = $06 }
  emit SpcADSRSustainRate, { value = $12 }
  emit SpcDelayedPitchParameter, { parameters = [$3C, $DC] }
  emit SpcNotes, { events = [$1F] }
  emit SpcChannelEnd

SoundEffect_2B_Channel2:
  emit SpcPanRamp, { parameters = [$00, $80] }
  emit SpcInstrument, { slot = $03 }
  emit SpcOctave, { octave = $06 }
  emit SpcEchoOn
  emit SpcNoteGateParameter, { value = $10 }
  emit SpcADSRSustainRate, { value = $12 }
  emit SpcDelayedPitchParameter, { parameters = [$3C, $DC] }
  emit SpcNotes, { events = [$1F] }
  emit SpcChannelEnd

SoundEffect_2C_Channel1:
  emit SpcOctave, { octave = $05 }
  emit SpcLoopStart, { count = $01 }
  emit SpcNotes, { events = [$0C, $D1, $0C, $D1] }
  emit SpcLoopEnd
  emit SpcNotes, { events = [$D0] }
  emit SpcVibrato, { parameters = [$00, $00, $C4] }
  emit SpcInstrument, { slot = $05 }
  emit SpcOctave, { octave = $07 }
  emit SpcADSRSustainRate, { value = $14 }
  emit SpcNotes, { events = [$8C] }
  emit SpcChannelEnd

SoundEffect_2C_Channel2:
  emit SpcOctave, { octave = $05 }
  emit SpcEchoOn
  emit SpcLoopStart, { count = $01 }
  emit SpcNotes, { events = [$57, $D1, $48, $D1] }
  emit SpcLoopEnd
  emit SpcNotes, { events = [$D0] }
  emit SpcEchoOff
  emit SpcVibrato, { parameters = [$00, $00, $C4] }
  emit SpcInstrument, { slot = $05 }
  emit SpcOctave, { octave = $07 }
  emit SpcNoteGateParameter, { value = $04 }
  emit SpcADSRSustainRate, { value = $14 }
  emit SpcNotes, { events = [$8C] }
  emit SpcChannelEnd

SoundEffect_2D_Channel1:
  emit SpcNoteGateParameter, { value = $04 }

; SoundEffect_2D_Channel1 also reaches this entry.
SoundEffect_2D_Channel2:
  emit SpcChannelVolume, { volume = $80 }
  emit SpcInstrument, { slot = $05 }
  emit SpcOctave, { octave = $07 }
  emit SpcVibrato, { parameters = [$00, $08, $C9] }
  emit SpcDelayedPitchParameter, { parameters = [$0C, $04] }
  emit SpcLoopStart, { count = $07 }
  emit SpcNotes, { events = [$0C] }
  emit SpcLoopEnd
  emit SpcDelayedPitchParameter, { parameters = [$0C, $04] }
  emit SpcNotes, { events = [$0A] }
  emit SpcChannelEnd

SoundEffect_2E_Channel1:
  emit SpcNoteGateParameter, { value = $04 }

; SoundEffect_2E_Channel1 also reaches this entry.
SoundEffect_2E_Channel2:
  emit SpcChannelVolume, { volume = $78 }
  emit SpcInstrument, { slot = $04 }
  emit SpcOctave, { octave = $16 }
  emit SpcVolumeRamp, { ticks = $C8, target_volume = $00 }
  emit SpcLoopStart, { count = $10 }
  emit SpcTransposeAdd, { semitones = $04 }
  emit SpcDelayedPitchParameter, { parameters = [$0C, $14] }
  emit SpcNotes, { events = [$0A] }
  emit SpcLoopEnd
  emit SpcChannelEnd

SoundEffect_2F_Channel1:
  emit SpcChannelVolume, { volume = $B4 }
  emit SpcInstrument, { slot = $05 }
  emit SpcOctave, { octave = $06 }
  emit SpcVibrato, { parameters = [$00, $08, $93] }
  emit SpcADSRSustainRate, { value = $13 }
  emit SpcNotes, { events = [$A6] }
  emit SpcChannelEnd

SoundEffect_2F_Channel2:
  emit SpcChannelVolume, { volume = $B4 }
  emit SpcInstrument, { slot = $05 }
  emit SpcOctave, { octave = $06 }
  emit SpcEchoOn
  emit SpcVibrato, { parameters = [$00, $08, $93] }
  emit SpcADSRSustainRate, { value = $13 }
  emit SpcNotes, { events = [$A6] }
  emit SpcChannelEnd

SoundEffect_30_Channel1:
  emit SpcOctave, { octave = $04 }
  emit SpcNotes, { events = [$CD] }
  emit SpcDelayedPitchParameter, { parameters = [$08, $14] }
  emit SpcADSRAttack, { value = $08 }
  emit SpcADSRSustainRate, { value = $1A }
  emit SpcNotes, { events = [$09] }
  emit SpcChannelEnd

SoundEffect_30_Channel2:
  emit SpcNoiseOn
  emit SpcNoiseClock, { rate = $1C }
  emit SpcADSRAttack, { value = $08 }
  emit SpcADSRSustainRate, { value = $1A }
  emit SpcNotes, { events = [$08] }
  emit SpcChannelEnd

SoundEffect_31_Channel1:
  emit SpcNotes, { events = [$D1] }

; SoundEffect_31_Channel1 also reaches this entry.
SoundEffect_31_Channel2:
  emit SpcChannelVolume, { volume = $32 }
  emit SpcNoiseOn
  emit SpcLoopStart, { count = $04 }
  emit SpcNoiseClock, { rate = $11 }
  emit SpcNotes, { events = [$0A, $CF] }
  emit SpcLoopEnd
  emit SpcNoiseOff
  emit SpcChannelVolume, { volume = $50 }
  emit SpcInstrument, { slot = $06 }
  emit SpcOctave, { octave = $07 }
  emit SpcVibrato, { parameters = [$00, $04, $93] }
  emit SpcNoteGateParameter, { value = $14 }
  emit SpcDelayedPitchParameter, { parameters = [$18, $25] }
  emit SpcNotes, { events = [$07] }
  emit SpcADSRSustainRate, { value = $14 }
  emit SpcNotes, { events = [$B9] }
  emit SpcChannelEnd

SoundEffect_32_Channel1:
  emit SpcOctave, { octave = $05 }
  emit SpcADSRAttack, { value = $0A }
  emit SpcDelayedPitchParameter, { parameters = [$0C, $C8] }
  emit SpcNotes, { events = [$73] }
  emit SpcReloadInstrumentADSR
  emit SpcInstrument, { slot = $08 }
  emit SpcOctaveIncrement
  emit SpcDelayedPitchParameter, { parameters = [$08, $D0] }
  emit SpcNotes, { events = [$84] }
  emit SpcChannelEnd

SoundEffect_32_Channel2:
  emit SpcOctave, { octave = $04 }
  emit SpcADSRAttack, { value = $0A }
  emit SpcDelayedPitchParameter, { parameters = [$0C, $CC] }
  emit SpcNotes, { events = [$19] }
  emit SpcOctaveIncrement
  emit SpcInstrument, { slot = $08 }
  emit SpcDelayedPitchParameter, { parameters = [$08, $D0] }
  emit SpcNotes, { events = [$84] }
  emit SpcChannelEnd

SoundEffect_33_Channel1:
  emit SpcChannelVolume, { volume = $78 }
  emit SpcOctave, { octave = $02 }
  emit SpcADSRSustainRate, { value = $14 }
  emit SpcNotes, { events = [$0D] }
  emit SpcOctaveIncrement
  emit SpcDelayedPitchParameter, { parameters = [$24, $80] }
  emit SpcNotes, { events = [$08] }
  emit SpcChannelEnd

SoundEffect_33_Channel2:
  emit SpcChannelVolume, { volume = $78 }
  emit SpcEchoOn
  emit SpcOctave, { octave = $03 }
  emit SpcADSRSustainRate, { value = $14 }
  emit SpcDelayedPitchParameter, { parameters = [$24, $E4] }
  emit SpcNotes, { events = [$0D] }
  emit SpcDelayedPitchParameter, { parameters = [$24, $E4] }
  emit SpcNotes, { events = [$08] }
  emit SpcChannelEnd

SoundEffect_34_Channel1:
  emit SpcChannelVolume, { volume = $A0 }
  emit SpcPanRamp, { parameters = [$00, $80] }
  emit SpcOctave, { octave = $14 }
  emit SpcDelayedPitchParameter, { parameters = [$08, $30] }
  emit SpcNotes, { events = [$0C, $CE] }
  emit SpcChannelVolume, { volume = $64 }
  emit SpcInstrument, { slot = $06 }
  emit SpcOctave, { octave = $07 }
  emit SpcNoteGateParameter, { value = $31 }
  emit SpcADSRSustainRate, { value = $12 }
  emit SpcNotes, { events = [$3C] }
  emit SpcChannelEnd

SoundEffect_34_Channel2:
  emit SpcChannelVolume, { volume = $A0 }
  emit SpcPanRamp, { parameters = [$00, $80] }
  emit SpcInstrument, { slot = $03 }
  emit SpcOctave, { octave = $05 }
  emit SpcDelayedPitchParameter, { parameters = [$06, $C8] }
  emit SpcNotes, { events = [$0B, $CF] }
  emit SpcChannelVolume, { volume = $64 }
  emit SpcInstrument, { slot = $06 }
  emit SpcOctave, { octave = $07 }
  emit SpcNoteGateParameter, { value = $04 }
  emit SpcADSRSustainRate, { value = $12 }
  emit SpcNotes, { events = [$69] }
  emit SpcChannelEnd

SoundEffect_35_Channel1:
  emit SpcChannelVolume, { volume = $8C }
  emit SpcOctave, { octave = $09 }
  emit SpcDelayedPitchParameter, { parameters = [$14, $20] }
  emit SpcNotes, { events = [$2A] }
  emit SpcDelayedPitchParameter, { parameters = [$30, $EB] }
  emit SpcNotes, { events = [$BD] }
  emit SpcChannelEnd

SoundEffect_35_Channel2:
  emit SpcChannelVolume, { volume = $8C }
  emit SpcNoiseOn
  emit SpcNoiseClock, { rate = $14 }
  emit SpcNotes, { events = [$2A] }
  emit SpcNoiseClock, { rate = $10 }
  emit SpcNotes, { events = [$29] }
  emit SpcNoiseClock, { rate = $1A }
  emit SpcADSRSustainRate, { value = $18 }
  emit SpcNotes, { events = [$27] }
  emit SpcNoiseClock, { rate = $1E }
  emit SpcChannelEnd

SoundEffect_36_Channel1:
  emit SpcChannelVolume, { volume = $8C }
  emit SpcOctave, { octave = $09 }
  emit SpcVibrato, { parameters = [$00, $14, $FF] }
  emit SpcTremolo, { parameters = [$00, $04, $D3] }
  emit SpcDelayedPitchParameter, { parameters = [$04, $33] }
  emit SpcNotes, { events = [$0B] }
  emit SpcDelayedPitchParameter, { parameters = [$10, $40] }
  emit SpcNotes, { events = [$0A] }
  emit SpcADSRSustainRate, { value = $17 }
  emit SpcNotes, { events = [$BC] }
  emit SpcChannelEnd

SoundEffect_36_Channel2:
  emit SpcChannelVolume, { volume = $8C }
  emit SpcNoiseOn
  emit SpcNoiseClock, { rate = $10 }
  emit SpcNotes, { events = [$0D] }
  emit SpcNoiseClock, { rate = $14 }
  emit SpcNotes, { events = [$0C] }
  emit SpcNoiseClock, { rate = $1A }
  emit SpcNotes, { events = [$0A] }
  emit SpcADSRSustainRate, { value = $17 }
  emit SpcNotes, { events = [$BC] }
  emit SpcNoiseClock, { rate = $1E }
  emit SpcChannelEnd

SoundEffect_37_Channel1:
  emit SpcChannelVolume, { volume = $8C }
  emit SpcOctave, { octave = $03 }
  emit SpcDelayedPitchParameter, { parameters = [$0C, $65] }
  emit SpcNotes, { events = [$2A] }
  emit SpcDelayedPitchParameter, { parameters = [$30, $EC] }
  emit SpcNotes, { events = [$BD] }
  emit SpcChannelEnd

SoundEffect_37_Channel2:
  emit SpcChannelVolume, { volume = $8C }
  emit SpcOctave, { octave = $03 }
  emit SpcNoiseOn
  emit SpcNoiseClock, { rate = $14 }
  emit SpcNotes, { events = [$0B] }
  emit SpcNoiseOn
  emit SpcNoiseClock, { rate = $1A }
  emit SpcNotes, { events = [$0D] }
  emit SpcNoiseOn
  emit SpcNoiseClock, { rate = $1D }
  emit SpcNotes, { events = [$0B] }
  emit SpcNoiseClock, { rate = $1E }
  emit SpcChannelEnd

SoundEffect_38_Channel1:
  emit SpcChannelVolume, { volume = $8C }
  emit SpcOctave, { octave = $09 }
  emit SpcDelayedPitchParameter, { parameters = [$0C, $1C] }
  emit SpcNotes, { events = [$2A] }
  emit SpcDelayedPitchParameter, { parameters = [$30, $DA] }
  emit SpcNotes, { events = [$BC] }
  emit SpcChannelEnd

SoundEffect_38_Channel2:
  emit SpcChannelVolume, { volume = $8C }
  emit SpcNoiseOn
  emit SpcNoiseClock, { rate = $11 }
  emit SpcNotes, { events = [$0C] }
  emit SpcNoiseClock, { rate = $19 }
  emit SpcNotes, { events = [$0C] }
  emit SpcADSRSustainRate, { value = $18 }
  emit SpcNotes, { events = [$BD] }
  emit SpcNoiseClock, { rate = $1E }
  emit SpcChannelEnd

SoundEffect_39_Channel1:
  emit SpcPanRamp, { parameters = [$00, $80] }
  emit SpcInstrument, { slot = $0A }
  emit SpcOctave, { octave = $1C }
  emit SpcNotes, { events = [$A4, $77] }
  emit SpcChannelEnd

SoundEffect_3A_Channel1:
  emit SpcOctave, { octave = $0A }
  emit SpcInstrument, { slot = $06 }
  emit SpcNotes, { events = [$66, $CF, $84] }
  emit SpcChannelEnd

SoundEffect_3A_Channel2:
  emit SpcOctave, { octave = $0A }
  emit SpcInstrument, { slot = $03 }
  emit SpcNotes, { events = [$66, $CF, $84] }
  emit SpcChannelEnd

SoundEffect_3B_Channel1:
  emit SpcInstrument, { slot = $03 }
  emit SpcOctave, { octave = $07 }
  emit SpcADSRAttack, { value = $0D }
  emit SpcNotes, { events = [$49, $58, $67, $76, $85, $94, $A3] }
  emit SpcChannelEnd

; No decoded channel reaches this stored byte.
  db $F2

SoundEffect_3B_Channel2:
  emit SpcInstrument, { slot = $04 }
  emit SpcOctave, { octave = $06 }
  emit SpcADSRAttack, { value = $0B }
  emit SpcNotes, { events = [$49, $58, $67, $76, $85, $94, $A3] }
  emit SpcChannelEnd

; No decoded channel reaches this stored byte.
  db $F2

SoundEffect_3C_Channel1:
  emit SpcChannelVolume, { volume = $78 }
  emit SpcInstrument, { slot = $00 }
  emit SpcNoiseOn
  emit SpcNoiseClock, { rate = $19 }
  emit SpcNotes, { events = [$0B] }
  emit SpcNoiseClock, { rate = $1E }
  emit SpcNotes, { events = [$0C] }
  emit SpcChannelEnd

SoundEffect_3C_Channel2:
  emit SpcChannelVolume, { volume = $8C }
  emit SpcInstrument, { slot = $01 }
  emit SpcOctave, { octave = $03 }
  emit SpcNotes, { events = [$A2] }
  emit SpcOctave, { octave = $07 }
  emit SpcNotes, { events = [$B1] }
  emit SpcChannelEnd

SoundEffect_3D_Channel1:
  emit SpcChannelVolume, { volume = $80 }
  emit SpcInstrument, { slot = $01 }
  emit SpcOctave, { octave = $02 }
  emit SpcVibrato, { parameters = [$00, $0A, $7F] }
  emit SpcNotes, { events = [$84] }
  emit SpcDelayedPitchParameter, { parameters = [$08, $1E] }
  emit SpcNotes, { events = [$BF] }
  emit SpcChannelEnd

SoundEffect_3D_Channel2:
  emit SpcChannelVolume, { volume = $80 }
  emit SpcInstrument, { slot = $03 }
  emit SpcOctave, { octave = $03 }
  emit SpcVibrato, { parameters = [$00, $0A, $7F] }
  emit SpcNotes, { events = [$39] }
  emit SpcDelayedPitchParameter, { parameters = [$08, $1E] }
  emit SpcNotes, { events = [$BF] }
  emit SpcChannelEnd

SoundEffect_3E_Channel1:
  emit SpcInstrument, { slot = $0A }
  emit SpcOctave, { octave = $01 }
  emit SpcADSRAttack, { value = $0A }
  emit SpcDelayedPitchParameter, { parameters = [$18, $0C] }
  emit SpcNotes, { events = [$0B] }
  emit SpcDelayedPitchParameter, { parameters = [$0C, $28] }
  emit SpcNotes, { events = [$B0] }
  emit SpcChannelEnd

SoundEffect_3E_Channel2:
  emit SpcChannelVolume, { volume = $78 }
  emit SpcOctave, { octave = $02 }
  emit SpcADSRAttack, { value = $0A }
  emit SpcDelayedPitchParameter, { parameters = [$0A, $3C] }
  emit SpcNotes, { events = [$0B] }
  emit SpcDelayedPitchParameter, { parameters = [$0A, $3C] }
  emit SpcNotes, { events = [$A1] }
  emit SpcChannelEnd

SoundEffect_3F_Channel1:
  emit SpcChannelVolume, { volume = $80 }
  emit SpcInstrument, { slot = $03 }
  emit SpcOctave, { octave = $03 }
  emit SpcVibrato, { parameters = [$00, $0E, $78] }
  emit SpcDelayedPitchParameter, { parameters = [$79, $01] }
  emit SpcADSRAttack, { value = $08 }
  emit SpcNotes, { events = [$4D] }
  emit SpcChannelEnd

SoundEffect_3F_Channel2:
  emit SpcVolumeRamp, { ticks = $60, target_volume = $50 }
  emit SpcInstrument, { slot = $00 }
  emit SpcOctave, { octave = $16 }
  emit SpcDelayedPitchParameter, { parameters = [$28, $01] }
  emit SpcADSRAttack, { value = $08 }
  emit SpcNotes, { events = [$20] }
  emit SpcChannelEnd

SoundEffect_40_Channel1:
  emit SpcInstrument, { slot = $03 }
  emit SpcOctave, { octave = $07 }
  emit SpcVibrato, { parameters = [$18, $0C, $54] }
  emit SpcDelayedPitchParameter, { parameters = [$7F, $FD] }
  emit SpcNotes, { events = [$1F] }
  emit SpcChannelEnd

SoundEffect_40_Channel2:
  emit SpcInstrument, { slot = $03 }
  emit SpcOctave, { octave = $07 }
  emit SpcADSRAttack, { value = $03 }
  emit SpcVibrato, { parameters = [$18, $0C, $54] }
  emit SpcDelayedPitchParameter, { parameters = [$7F, $FD] }
  emit SpcNotes, { events = [$CF, $1F] }
  emit SpcChannelEnd

SoundEffect_41_Channel1:
  emit SpcChannelVolume, { volume = $B4 }
  emit SpcInstrument, { slot = $03 }
  emit SpcOctave, { octave = $06 }
  emit SpcPitchModulationOn
  emit SpcDelayedPitchParameter, { parameters = [$18, $0C] }
  emit SpcADSRAttack, { value = $08 }
  emit SpcNotes, { events = [$9E] }
  emit SpcOctave, { octave = $07 }
  emit SpcDelayedPitchParameter, { parameters = [$18, $0A] }
  emit SpcNotes, { events = [$17] }
  emit SpcChannelEnd

SoundEffect_41_Channel2:
  emit SpcChannelVolume, { volume = $46 }
  emit SpcInstrument, { slot = $00 }
  emit SpcOctave, { octave = $07 }
  emit SpcPitchModulationOn
  emit SpcNoiseOn
  emit SpcNoiseClock, { rate = $1E }
  emit SpcDelayedPitchParameter, { parameters = [$18, $0C] }
  emit SpcADSRAttack, { value = $05 }
  emit SpcNotes, { events = [$9E] }
  emit SpcDelayedPitchParameter, { parameters = [$18, $0A] }
  emit SpcNotes, { events = [$17] }
  emit SpcChannelEnd

SoundEffect_42_Channel1:
  emit SpcInstrument, { slot = $06 }
  emit SpcOctave, { octave = $10 }
  emit SpcDelayedPitchParameter, { parameters = [$0C, $06] }
  emit SpcADSRAttack, { value = $0F }
  emit SpcNotes, { events = [$54] }
  emit SpcChannelEnd

SoundEffect_42_Channel2:
  emit SpcChannelVolume, { volume = $2E }
  emit SpcInstrument, { slot = $04 }
  emit SpcOctave, { octave = $06 }
  emit SpcDelayedPitchParameter, { parameters = [$1C, $38] }
  emit SpcADSRAttack, { value = $0F }
  emit SpcNotes, { events = [$54] }
  emit SpcChannelEnd

SoundEffect_43_Channel1:
  emit SpcInstrument, { slot = $00 }
  emit SpcOctave, { octave = $03 }
  emit SpcDelayedPitchParameter, { parameters = [$3C, $02] }
  emit SpcVibrato, { parameters = [$00, $02, $7F] }
  emit SpcNotes, { events = [$7C] }
  emit SpcADSRSustainRate, { value = $18 }
  emit SpcNotes, { events = [$BE] }
  emit SpcChannelEnd

SoundEffect_43_Channel2:
  emit SpcInstrument, { slot = $0A }
  emit SpcOctave, { octave = $04 }
  emit SpcEchoOn
  emit SpcDelayedPitchParameter, { parameters = [$3C, $03] }
  emit SpcVibrato, { parameters = [$00, $02, $7F] }
  emit SpcNotes, { events = [$7C] }
  emit SpcADSRSustainRate, { value = $18 }
  emit SpcNotes, { events = [$BE] }
  emit SpcChannelEnd

SoundEffect_44_Channel1:
  emit SpcNoteGateParameter, { value = $08 }

; SoundEffect_44_Channel1 also reaches this entry.
SoundEffect_44_Channel2:
  emit SpcChannelVolume, { volume = $A4 }
  emit SpcInstrument, { slot = $09 }
  emit SpcOctave, { octave = $03 }
  emit SpcDelayedPitchParameter, { parameters = [$10, $24] }
  emit SpcVibrato, { parameters = [$00, $04, $54] }
  emit SpcNotes, { events = [$46] }
  emit SpcChannelEnd

SoundEffect_45_Channel1:
  emit SpcInstrument, { slot = $0A }
  emit SpcOctave, { octave = $06 }
  emit SpcDelayedPitchParameter, { parameters = [$3C, $64] }
  emit SpcNotes, { events = [$3A, $D1] }
  emit SpcDelayedPitchParameter, { parameters = [$15, $F5] }
  emit SpcVibrato, { parameters = [$00, $01, $7F] }
  emit SpcNotes, { events = [$39, $D1] }
  emit SpcDelayedPitchParameter, { parameters = [$15, $F5] }
  emit SpcVibrato, { parameters = [$00, $04, $7F] }
  emit SpcNotes, { events = [$48, $D1] }
  emit SpcChannelEnd

SoundEffect_46_Channel1:
  emit SpcInstrument, { slot = $04 }
  emit SpcOctave, { octave = $05 }
  emit SpcVibrato, { parameters = [$00, $04, $DD] }
  emit SpcDelayedPitchParameter, { parameters = [$24, $40] }
  emit SpcNotes, { events = [$50] }
  emit SpcADSRSustainRate, { value = $17 }
  emit SpcNotes, { events = [$BE] }
  emit SpcChannelEnd

SoundEffect_46_Channel2:
  emit SpcInstrument, { slot = $04 }
  emit SpcOctave, { octave = $05 }
  emit SpcVibrato, { parameters = [$00, $04, $DD] }
  emit SpcDelayedPitchParameter, { parameters = [$24, $40] }
  emit SpcNotes, { events = [$50] }
  emit SpcADSRSustainRate, { value = $17 }
  emit SpcNotes, { events = [$BE] }
  emit SpcChannelEnd

SoundEffect_47_Channel1:
  emit SpcInstrument, { slot = $0A }
  emit SpcOctave, { octave = $02 }
  emit SpcVibrato, { parameters = [$00, $04, $FF] }
  emit SpcVolumeRamp, { ticks = $0C, target_volume = $C8 }
  emit SpcLoopStart, { count = $05 }
  emit SpcDelayedPitchParameter, { parameters = [$28, $74] }
  emit SpcNotes, { events = [$59] }
  emit SpcLoopEnd
  emit SpcChannelEnd

SoundEffect_48_Channel1:
  emit SpcNoteGateParameter, { value = $03 }
  emit SpcPitchSlide, { parameters = [$0C, $9B] }

; SoundEffect_48_Channel1 also reaches this entry.
SoundEffect_48_Channel2:
  emit SpcInstrument, { slot = $0A }
  emit SpcOctave, { octave = $07 }
  emit SpcNotes, { events = [$CD] }
  emit SpcVibrato, { parameters = [$00, $08, $93] }
  emit SpcPitchSlide, { parameters = [$0C, $64] }
  emit SpcADSRSustainRate, { value = $10 }
  emit SpcDelayedPitchParameter, { parameters = [$48, $2C] }
  emit SpcNotes, { events = [$05, $C0] }
  emit SpcInstrument, { slot = $05 }
  emit SpcOctave, { octave = $07 }
  emit SpcADSRSustainRate, { value = $13 }
  emit SpcNotes, { events = [$2E] }
  emit SpcChannelEnd

SoundEffect_49_Channel1:
  emit SpcChannelVolume, { volume = $3C }
  emit SpcADSRAttack, { value = $0A }
  emit SpcADSRSustainRate, { value = $14 }
  emit SpcNoiseOn
  emit SpcNoiseClock, { rate = $14 }
  emit SpcLoopStart, { count = $05 }
  emit SpcNotes, { events = [$54] }
  emit SpcLoopEnd
  emit SpcChannelEnd

SoundEffect_49_Channel2:
  emit SpcChannelVolume, { volume = $B4 }
  emit SpcOctave, { octave = $01 }
  emit SpcADSRAttack, { value = $0A }
  emit SpcADSRSustainRate, { value = $14 }
  emit SpcLoopStart, { count = $05 }
  emit SpcNotes, { events = [$72] }
  emit SpcLoopEnd
  emit SpcChannelEnd

SoundEffect_4A_Channel1:
  emit SpcChannelVolume, { volume = $FF }
  emit SpcInstrument, { slot = $07 }
  emit SpcOctave, { octave = $03 }
  emit SpcVibrato, { parameters = [$00, $13, $FF] }
  emit SpcADSRSustainRate, { value = $12 }
  emit SpcNotes, { events = [$4D] }
  emit SpcChannelEnd

SoundEffect_4A_Channel2:
  emit SpcChannelVolume, { volume = $FF }
  emit SpcInstrument, { slot = $0A }
  emit SpcOctave, { octave = $01 }
  emit SpcVibrato, { parameters = [$00, $13, $FF] }
  emit SpcADSRSustainRate, { value = $12 }
  emit SpcNotes, { events = [$89] }
  emit SpcChannelEnd

SoundEffect_4B_Channel1:
  emit SpcInstrument, { slot = $03 }
  emit SpcOctave, { octave = $06 }
  emit SpcDelayedPitchParameter, { parameters = [$30, $1A] }
  emit SpcADSRAttack, { value = $0C }
  emit SpcNotes, { events = [$17] }
  emit SpcChannelEnd

SoundEffect_4B_Channel2:
  emit SpcInstrument, { slot = $0A }
  emit SpcOctave, { octave = $06 }
  emit SpcDelayedPitchParameter, { parameters = [$30, $1A] }
  emit SpcADSRAttack, { value = $0A }
  emit SpcNotes, { events = [$17] }
  emit SpcChannelEnd

SoundEffect_4C_Channel1:
  emit SpcChannelVolume, { volume = $A0 }
  emit SpcInstrument, { slot = $00 }
  emit SpcOctave, { octave = $02 }
  emit SpcVibrato, { parameters = [$00, $03, $7F] }
  emit SpcADSRAttack, { value = $0C }
  emit SpcDelayedPitchParameter, { parameters = [$10, $05] }
  emit SpcNotes, { events = [$2A] }
  emit SpcDelayedPitchParameter, { parameters = [$10, $05] }
  emit SpcNotes, { events = [$64] }
  emit SpcChannelEnd

SoundEffect_4C_Channel2:
  emit SpcChannelVolume, { volume = $B4 }
  emit SpcInstrument, { slot = $07 }
  emit SpcOctave, { octave = $03 }
  emit SpcVibrato, { parameters = [$00, $03, $7F] }
  emit SpcADSRAttack, { value = $0C }
  emit SpcDelayedPitchParameter, { parameters = [$10, $05] }
  emit SpcNotes, { events = [$39] }
  emit SpcDelayedPitchParameter, { parameters = [$10, $05] }
  emit SpcNotes, { events = [$64] }
  emit SpcChannelEnd

SoundEffect_4D_Channel1:
  emit SpcChannelVolume, { volume = $C8 }
  emit SpcInstrument, { slot = $07 }
  emit SpcOctave, { octave = $03 }
  emit SpcVibrato, { parameters = [$00, $00, $63] }
  emit SpcLoopStart, { count = $06 }
  emit SpcDelayedPitchParameter, { parameters = [$03, $02] }
  emit SpcNotes, { events = [$37] }
  emit SpcLoopEnd
  emit SpcVolumeRamp, { ticks = $4C, target_volume = $00 }
  emit SpcLoopStart, { count = $05 }
  emit SpcDelayedPitchParameter, { parameters = [$03, $02] }
  emit SpcNotes, { events = [$37] }
  emit SpcLoopEnd
  emit SpcChannelEnd

SoundEffect_4D_Channel2:
  emit SpcChannelVolume, { volume = $C8 }
  emit SpcInstrument, { slot = $06 }
  emit SpcOctave, { octave = $02 }
  emit SpcLoopStart, { count = $06 }
  emit SpcNotes, { events = [$0C, $CF] }
  emit SpcLoopEnd
  emit SpcVolumeRamp, { ticks = $4C, target_volume = $00 }
  emit SpcLoopStart, { count = $05 }
  emit SpcNotes, { events = [$0C, $CF] }
  emit SpcLoopEnd
  emit SpcChannelEnd

SoundEffect_4E_Channel1:
  emit SpcInstrument, { slot = $0A }
  emit SpcOctave, { octave = $08 }
  emit SpcDelayedPitchParameter, { parameters = [$FF, $74] }
  emit SpcVibrato, { parameters = [$00, $00, $FF] }
  emit SpcNotes, { events = [$7A] }
  emit SpcADSRSustainRate, { value = $16 }
  emit SpcNotes, { events = [$B4] }
  emit SpcChannelEnd

SoundEffect_4F_Channel1:
  emit SpcChannelVolume, { volume = $80 }
  emit SpcInstrument, { slot = $08 }
  emit SpcOctave, { octave = $03 }
  emit SpcVibrato, { parameters = [$00, $04, $FF] }
  emit SpcADSRSustainRate, { value = $18 }
  emit SpcDelayedPitchParameter, { parameters = [$14, $14] }
  emit SpcNotes, { events = [$53] }
  emit SpcChannelEnd

SoundEffect_4F_Channel2:
  emit SpcChannelVolume, { volume = $80 }
  emit SpcOctave, { octave = $02 }
  emit SpcEchoOn
  emit SpcVibrato, { parameters = [$00, $04, $FF] }
  emit SpcTranspose, { semitones = $CC }
  emit SpcADSRSustainRate, { value = $18 }
  emit SpcDelayedPitchParameter, { parameters = [$14, $44] }
  emit SpcNotes, { events = [$80] }
  emit SpcChannelEnd

SoundEffect_50_Channel1:
  emit SpcChannelVolume, { volume = $80 }
  emit SpcInstrument, { slot = $08 }
  emit SpcOctave, { octave = $03 }
  emit SpcVibrato, { parameters = [$00, $04, $FF] }
  emit SpcADSRSustainRate, { value = $14 }
  emit SpcDelayedPitchParameter, { parameters = [$28, $04] }
  emit SpcNotes, { events = [$4B] }
  emit SpcChannelEnd

SoundEffect_50_Channel2:
  emit SpcChannelVolume, { volume = $80 }
  emit SpcOctave, { octave = $02 }
  emit SpcEchoOn
  emit SpcVibrato, { parameters = [$00, $04, $FF] }
  emit SpcTranspose, { semitones = $CC }
  emit SpcADSRSustainRate, { value = $14 }
  emit SpcDelayedPitchParameter, { parameters = [$28, $04] }
  emit SpcNotes, { events = [$4B] }
  emit SpcChannelEnd

SoundEffect_51_Channel1:
  emit SpcChannelVolume, { volume = $80 }
  emit SpcInstrument, { slot = $05 }
  emit SpcOctave, { octave = $07 }
  emit SpcNotes, { events = [$65, $86, $A3] }
  emit SpcChannelEnd

SoundEffect_51_Channel2:
  emit SpcChannelVolume, { volume = $40 }
  emit SpcInstrument, { slot = $05 }
  emit SpcOctave, { octave = $07 }
  emit SpcNoiseOn
  emit SpcNoiseClock, { rate = $1E }
  emit SpcNotes, { events = [$0D] }
  emit SpcChannelEnd

SoundEffect_52_Channel1:
  emit SpcOctave, { octave = $02 }
  emit SpcTremolo, { parameters = [$0C, $34, $5B] }
  emit SpcVibrato, { parameters = [$04, $2C, $93] }
  emit SpcADSRAttack, { value = $0A }
  emit SpcDelayedPitchParameter, { parameters = [$30, $0C] }
  emit SpcNotes, { events = [$9D] }
  emit SpcDelayedPitchParameter, { parameters = [$1C, $F0] }
  emit SpcADSRSustainRate, { value = $13 }
  emit SpcNotes, { events = [$BA] }
  emit SpcChannelEnd

SoundEffect_52_Channel2:
  emit SpcInstrument, { slot = $0A }
  emit SpcOctave, { octave = $01 }
  emit SpcEchoOn
  emit SpcTremolo, { parameters = [$0C, $34, $5B] }
  emit SpcVibrato, { parameters = [$04, $2C, $93] }
  emit SpcADSRAttack, { value = $0A }
  emit SpcDelayedPitchParameter, { parameters = [$30, $0C] }
  emit SpcNotes, { events = [$9D] }
  emit SpcDelayedPitchParameter, { parameters = [$1C, $F0] }
  emit SpcADSRSustainRate, { value = $13 }
  emit SpcNotes, { events = [$BA] }
  emit SpcChannelEnd

SoundEffect_53_Channel1:
  emit SpcInstrument, { slot = $03 }
  emit SpcOctave, { octave = $07 }
  emit SpcDelayedPitchParameter, { parameters = [$14, $04] }
  emit SpcVibrato, { parameters = [$00, $04, $71] }
  emit SpcADSRAttack, { value = $0C }
  emit SpcNotes, { events = [$26] }
  emit SpcDelayedPitchParameter, { parameters = [$60, $FA] }
  emit SpcVibrato, { parameters = [$00, $07, $71] }
  emit SpcNotes, { events = [$B9] }
  emit SpcChannelEnd

SoundEffect_53_Channel2:
  emit SpcInstrument, { slot = $05 }
  emit SpcOctave, { octave = $08 }
  emit SpcDelayedPitchParameter, { parameters = [$14, $04] }
  emit SpcVibrato, { parameters = [$00, $09, $71] }
  emit SpcADSRAttack, { value = $0C }
  emit SpcNotes, { events = [$26] }
  emit SpcDelayedPitchParameter, { parameters = [$60, $FA] }
  emit SpcVibrato, { parameters = [$00, $07, $71] }
  emit SpcNotes, { events = [$B9] }
  emit SpcChannelEnd

SoundEffect_54_Channel1:
  emit SpcInstrument, { slot = $03 }
  emit SpcOctave, { octave = $10 }
  emit SpcDelayedPitchParameter, { parameters = [$28, $04] }
  emit SpcNotes, { events = [$08] }
  emit SpcChannelEnd

SoundEffect_55_Channel1:
  emit SpcOctave, { octave = $06 }
  emit SpcNotes, { events = [$CD] }
  emit SpcLoopStart, { count = $02 }
  emit SpcNotes, { events = [$0C, $67] }
  emit SpcLoopEnd
  emit SpcChannelEnd

SoundEffect_55_Channel2:
  emit SpcChannelVolume, { volume = $78 }
  emit SpcOctave, { octave = $07 }
  emit SpcNotes, { events = [$CD] }
  emit SpcLoopStart, { count = $02 }
  emit SpcNotes, { events = [$0D] }
  emit SpcDelayedPitchParameter, { parameters = [$0C, $15] }
  emit SpcNotes, { events = [$0A] }
  emit SpcLoopEnd
  emit SpcChannelEnd

SoundEffect_56_Channel1:
  emit SpcLoopStart, { count = $03 }
  emit SpcChannelVolume, { volume = $50 }
  emit SpcReloadInstrumentADSR
  emit SpcNoiseOn
  emit SpcNoiseClock, { rate = $19 }
  emit SpcNotes, { events = [$0A] }
  emit SpcNoiseOff
  emit SpcChannelVolume, { volume = $A0 }
  emit SpcInstrument, { slot = $05 }
  emit SpcOctave, { octave = $07 }
  emit SpcDelayedPitchParameter, { parameters = [$11, $2A] }
  emit SpcADSRSustainRate, { value = $14 }
  emit SpcNotes, { events = [$09, $C1] }
  emit SpcLoopEnd
  emit SpcNotes, { events = [$B6] }
  emit SpcChannelEnd

SoundEffect_56_Channel2:
  emit SpcOctave, { octave = $07 }
  emit SpcEchoOn
  emit SpcLoopStart, { count = $03 }
  emit SpcChannelVolume, { volume = $50 }
  emit SpcReloadInstrumentADSR
  emit SpcDelayedPitchParameter, { parameters = [$04, $41] }
  emit SpcNotes, { events = [$0A] }
  emit SpcChannelVolume, { volume = $A0 }
  emit SpcInstrument, { slot = $05 }
  emit SpcDelayedPitchParameter, { parameters = [$11, $2A] }
  emit SpcADSRSustainRate, { value = $14 }
  emit SpcNotes, { events = [$90, $C1] }
  emit SpcLoopEnd
  emit SpcNotes, { events = [$B6] }
  emit SpcChannelEnd

SoundEffect_57_Channel1:
  emit SpcChannelVolume, { volume = $80 }
  emit SpcPanRamp, { parameters = [$00, $80] }
  emit SpcInstrument, { slot = $03 }
  emit SpcOctave, { octave = $07 }
  emit SpcNoteGateParameter, { value = $03 }
  emit SpcNotes, { events = [$D0] }
  emit SpcVibrato, { parameters = [$00, $0C, $C5] }
  emit SpcDelayedPitchParameter, { parameters = [$E8, $F4] }
  emit SpcADSRAttack, { value = $06 }
  emit SpcADSRSustainRate, { value = $11 }
  emit SpcNotes, { events = [$A6, $B4] }
  emit SpcChannelEnd

SoundEffect_57_Channel2:
  emit SpcChannelVolume, { volume = $80 }
  emit SpcPanRamp, { parameters = [$00, $80] }
  emit SpcInstrument, { slot = $03 }
  emit SpcOctave, { octave = $07 }
  emit SpcVibrato, { parameters = [$00, $0C, $C5] }
  emit SpcDelayedPitchParameter, { parameters = [$E8, $F4] }
  emit SpcADSRAttack, { value = $06 }
  emit SpcADSRSustainRate, { value = $11 }
  emit SpcNotes, { events = [$A6, $B4] }
  emit SpcChannelEnd

SoundEffect_58_Channel1:
  emit SpcOctave, { octave = $05 }
  emit SpcADSRAttack, { value = $0C }
  emit SpcADSRSustainRate, { value = $18 }
  emit SpcNotes, { events = [$06] }
  emit SpcChannelEnd

SoundEffect_58_Channel2:
  emit SpcOctave, { octave = $0A }
  emit SpcADSRAttack, { value = $0A }
  emit SpcADSRSustainRate, { value = $18 }
  emit SpcDelayedPitchParameter, { parameters = [$18, $30] }
  emit SpcNotes, { events = [$AB] }
  emit SpcChannelEnd

SoundEffect_59_Channel1:
  emit SpcOctave, { octave = $05 }
  emit SpcADSRAttack, { value = $0C }
  emit SpcADSRSustainRate, { value = $18 }
  emit SpcNotes, { events = [$06] }
  emit SpcChannelEnd

SoundEffect_59_Channel2:
  emit SpcOctave, { octave = $0A }
  emit SpcADSRAttack, { value = $0A }
  emit SpcADSRSustainRate, { value = $18 }
  emit SpcDelayedPitchParameter, { parameters = [$18, $30] }
  emit SpcNotes, { events = [$AB] }
  emit SpcChannelEnd

SoundEffect_5A_Channel1:
  emit SpcInstrument, { slot = $03 }
  emit SpcNoiseOn
  emit SpcNoiseClock, { rate = $14 }
  emit SpcNotes, { events = [$3A] }
  emit SpcNoiseClock, { rate = $1A }
  emit SpcNotes, { events = [$0E] }
  emit SpcNoiseClock, { rate = $10 }
  emit SpcNotes, { events = [$28] }
  emit SpcNoiseClock, { rate = $16 }
  emit SpcADSRSustainRate, { value = $14 }
  emit SpcNotes, { events = [$20] }
  emit SpcChannelEnd

SoundEffect_5A_Channel2:
  emit SpcChannelVolume, { volume = $C8 }
  emit SpcOctave, { octave = $02 }
  emit SpcNotes, { events = [$37, $93] }
  emit SpcOctaveIncrement
  emit SpcADSRSustainRate, { value = $14 }
  emit SpcNotes, { events = [$11] }
  emit SpcChannelEnd

SoundEffect_60_Channel1:
  emit SpcOctave, { octave = $05 }
  emit SpcADSRAttack, { value = $0C }
  emit SpcADSRSustainRate, { value = $18 }
  emit SpcNotes, { events = [$06] }
  emit SpcChannelEnd

SoundEffect_60_Channel2:
  emit SpcOctave, { octave = $0A }
  emit SpcADSRAttack, { value = $0A }
  emit SpcADSRSustainRate, { value = $18 }
  emit SpcDelayedPitchParameter, { parameters = [$18, $30] }
  emit SpcNotes, { events = [$AB] }
  emit SpcChannelEnd

SoundEffect_68_Channel1:
  emit SpcChannelVolume, { volume = $C8 }
  emit SpcInstrument, { slot = $08 }
  emit SpcOctave, { octave = $1A }
  emit SpcADSRSustainRate, { value = $14 }
  emit SpcNotes, { events = [$94] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$B0] }
  emit SpcChannelEnd

SoundEffect_68_Channel2:
  emit SpcChannelVolume, { volume = $C8 }
  emit SpcInstrument, { slot = $07 }
  emit SpcOctave, { octave = $19 }
  emit SpcDelayedPitchParameter, { parameters = [$03, $02] }
  emit SpcNotes, { events = [$B1] }
  emit SpcChannelEnd

SoundEffect_69_Channel1:
  emit SpcChannelVolume, { volume = $C8 }
  emit SpcInstrument, { slot = $08 }
  emit SpcOctave, { octave = $1A }
  emit SpcADSRSustainRate, { value = $14 }
  emit SpcNotes, { events = [$94] }
  emit SpcOctaveDecrement
  emit SpcNotes, { events = [$B0] }
  emit SpcChannelEnd

SoundEffect_69_Channel2:
  emit SpcChannelVolume, { volume = $C8 }
  emit SpcInstrument, { slot = $07 }
  emit SpcOctave, { octave = $19 }
  emit SpcDelayedPitchParameter, { parameters = [$03, $02] }
  emit SpcNotes, { events = [$B1] }
  emit SpcChannelEnd

SoundEffect_6A_Channel1:
  emit SpcChannelVolume, { volume = $C8 }
  emit SpcInstrument, { slot = $07 }
  emit SpcOctave, { octave = $02 }
  emit SpcADSRSustainRate, { value = $17 }
  emit SpcLoopStart, { count = $01 }
  emit SpcDelayedPitchParameter, { parameters = [$04, $10] }
  emit SpcNotes, { events = [$0C] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$65] }
  emit SpcOctaveDecrement
  emit SpcLoopEnd
  emit SpcADSRSustainRate, { value = $14 }
  emit SpcDelayedPitchParameter, { parameters = [$0C, $04] }
  emit SpcNotes, { events = [$14] }
  emit SpcChannelEnd

SoundEffect_6A_Channel2:
  emit SpcChannelVolume, { volume = $C8 }
  emit SpcInstrument, { slot = $07 }
  emit SpcOctave, { octave = $03 }
  emit SpcADSRSustainRate, { value = $17 }
  emit SpcLoopStart, { count = $01 }
  emit SpcDelayedPitchParameter, { parameters = [$04, $10] }
  emit SpcNotes, { events = [$0C] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$38] }
  emit SpcOctaveDecrement
  emit SpcLoopEnd
  emit SpcADSRSustainRate, { value = $14 }
  emit SpcDelayedPitchParameter, { parameters = [$18, $03] }
  emit SpcNotes, { events = [$23] }
  emit SpcChannelEnd

SoundEffect_6B_Channel1:
  emit SpcChannelVolume, { volume = $C8 }
  emit SpcInstrument, { slot = $07 }
  emit SpcOctave, { octave = $02 }
  emit SpcADSRSustainRate, { value = $17 }
  emit SpcLoopStart, { count = $01 }
  emit SpcDelayedPitchParameter, { parameters = [$04, $10] }
  emit SpcNotes, { events = [$0C] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$65] }
  emit SpcOctaveDecrement
  emit SpcLoopEnd
  emit SpcADSRSustainRate, { value = $14 }
  emit SpcDelayedPitchParameter, { parameters = [$0C, $04] }
  emit SpcNotes, { events = [$14] }
  emit SpcChannelEnd

SoundEffect_6B_Channel2:
  emit SpcChannelVolume, { volume = $C8 }
  emit SpcInstrument, { slot = $07 }
  emit SpcOctave, { octave = $03 }
  emit SpcADSRSustainRate, { value = $17 }
  emit SpcLoopStart, { count = $01 }
  emit SpcDelayedPitchParameter, { parameters = [$04, $10] }
  emit SpcNotes, { events = [$0C] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$38] }
  emit SpcOctaveDecrement
  emit SpcLoopEnd
  emit SpcADSRSustainRate, { value = $14 }
  emit SpcDelayedPitchParameter, { parameters = [$18, $03] }
  emit SpcNotes, { events = [$23] }
  emit SpcChannelEnd

SoundEffect_6F_Channel1:
  emit SpcChannelVolume, { volume = $80 }
  emit SpcOctave, { octave = $02 }
  emit SpcNotes, { events = [$86] }
  emit SpcChannelEnd

SoundEffect_6F_Channel2:
  emit SpcOctave, { octave = $05 }
  emit SpcNotes, { events = [$3B] }
  emit SpcChannelEnd

SoundEffect_70_Channel1:
  emit SpcInstrument, { slot = $0A }
  emit SpcOctave, { octave = $08 }
  emit SpcDelayedPitchParameter, { parameters = [$28, $6F] }
  emit SpcVibrato, { parameters = [$00, $04, $C9] }
  emit SpcNotes, { events = [$51] }
  emit SpcADSRSustainRate, { value = $14 }
  emit SpcNotes, { events = [$B9] }
  emit SpcChannelEnd

SoundEffect_70_Channel2:
  emit SpcInstrument, { slot = $03 }
  emit SpcOctave, { octave = $04 }
  emit SpcNoteGateParameter, { value = $04 }
  emit SpcDelayedPitchParameter, { parameters = [$28, $6F] }
  emit SpcVibrato, { parameters = [$00, $04, $C9] }
  emit SpcNotes, { events = [$51] }
  emit SpcADSRSustainRate, { value = $14 }
  emit SpcNotes, { events = [$B9] }
  emit SpcChannelEnd

SoundEffect_71_Channel1:
  emit SpcOctave, { octave = $02 }
  emit SpcPitchSlide, { parameters = [$30, $7F] }
  emit SpcDelayedPitchParameter, { parameters = [$90, $98] }
  emit SpcADSRAttack, { value = $08 }
  emit SpcNotes, { events = [$2E] }
  emit SpcADSRSustainRate, { value = $12 }
  emit SpcNotes, { events = [$B9] }
  emit SpcChannelEnd

SoundEffect_71_Channel2:
  emit SpcInstrument, { slot = $06 }
  emit SpcOctave, { octave = $03 }
  emit SpcEchoOn
  emit SpcPitchSlide, { parameters = [$30, $84] }
  emit SpcDelayedPitchParameter, { parameters = [$90, $98] }
  emit SpcADSRAttack, { value = $08 }
  emit SpcNotes, { events = [$2E] }
  emit SpcADSRSustainRate, { value = $12 }
  emit SpcNotes, { events = [$B9] }
  emit SpcChannelEnd

SoundEffect_72_Channel1:
  emit SpcOctave, { octave = $05 }
  emit SpcNotes, { events = [$76, $CF, $94] }
  emit SpcChannelEnd

SoundEffect_72_Channel2:
  emit SpcInstrument, { slot = $07 }
  emit SpcOctave, { octave = $0C }
  emit SpcNotes, { events = [$76, $CF, $94] }
  emit SpcChannelEnd

SoundEffect_73_Channel1:
  emit SpcNoteGateParameter, { value = $00 }

; SoundEffect_73_Channel1 also reaches this entry.
SoundEffect_73_Channel2:
  emit SpcOctave, { octave = $04 }
  emit SpcTremolo, { parameters = [$01, $0C, $DD] }
  emit SpcADSRSustainRate, { value = $16 }
  emit SpcDelayedPitchParameter, { parameters = [$10, $3C] }
  emit SpcNotes, { events = [$08] }
  emit SpcChannelEnd

SoundEffect_80_Channel1:
  emit SpcInstrument, { slot = $0A }
  emit SpcOctave, { octave = $03 }
  emit SpcVibrato, { parameters = [$00, $00, $FF] }
  emit SpcDelayedPitchParameter, { parameters = [$90, $03] }
  emit SpcNotes, { events = [$4D, $BC] }
  emit SpcADSRSustainRate, { value = $13 }
  emit SpcNotes, { events = [$BB] }
  emit SpcChannelEnd

SoundEffect_80_Channel2:
  emit SpcInstrument, { slot = $0A }
  emit SpcOctave, { octave = $03 }
  emit SpcVibrato, { parameters = [$00, $00, $FF] }
  emit SpcNotes, { events = [$20, $BC] }
  emit SpcADSRSustainRate, { value = $15 }
  emit SpcNotes, { events = [$BB] }
  emit SpcChannelEnd

SoundEffect_81_Channel1:
  emit SpcOctave, { octave = $03 }
  emit SpcADSRAttack, { value = $0B }
  emit SpcDelayedPitchParameter, { parameters = [$60, $10] }
  emit SpcNotes, { events = [$AE] }
  emit SpcOctaveIncrement
  emit SpcDelayedPitchParameter, { parameters = [$30, $F9] }
  emit SpcNotes, { events = [$44] }
  emit SpcOctaveDecrement
  emit SpcDelayedPitchParameter, { parameters = [$60, $14] }
  emit SpcNotes, { events = [$AE] }
  emit SpcDelayedPitchParameter, { parameters = [$40, $FD] }
  emit SpcOctaveIncrement
  emit SpcNotes, { events = [$41] }
  emit SpcADSRSustainRate, { value = $14 }
  emit SpcNotes, { events = [$BB] }
  emit SpcChannelEnd

SoundEffect_81_Channel2:
  emit SpcInstrument, { slot = $0A }
  emit SpcOctave, { octave = $02 }
  emit SpcADSRAttack, { value = $0B }
  emit SpcDelayedPitchParameter, { parameters = [$60, $10] }
  emit SpcNotes, { events = [$AE] }
  emit SpcOctaveIncrement
  emit SpcDelayedPitchParameter, { parameters = [$30, $F9] }
  emit SpcNotes, { events = [$44] }
  emit SpcOctaveDecrement
  emit SpcDelayedPitchParameter, { parameters = [$60, $14] }
  emit SpcNotes, { events = [$AE] }
  emit SpcOctaveIncrement
  emit SpcDelayedPitchParameter, { parameters = [$40, $FD] }
  emit SpcNotes, { events = [$41] }
  emit SpcADSRSustainRate, { value = $14 }
  emit SpcNotes, { events = [$BB] }
  emit SpcChannelEnd

SoundEffect_82_Channel1:
  emit SpcChannelVolume, { volume = $FF }
  emit SpcInstrument, { slot = $03 }
  emit SpcOctave, { octave = $02 }
  emit SpcNotes, { events = [$CB, $93, $CC, $B1] }
  emit SpcChannelEnd

SoundEffect_82_Channel2:
  emit SpcChannelVolume, { volume = $FF }
  emit SpcInstrument, { slot = $03 }
  emit SpcOctave, { octave = $03 }
  emit SpcEchoOn
  emit SpcNotes, { events = [$CB, $D1, $48, $CC, $75] }
  emit SpcChannelEnd

SoundEffect_83_Channel1:
  emit SpcOctave, { octave = $02 }

; SoundEffect_83_Channel1 also reaches this entry.
SoundEffect_83_Channel2:
  emit SpcOctave, { octave = $02 }
  emit SpcNotes, { events = [$CE] }
  emit SpcLoopStart, { count = $0D }
  emit SpcTransposeAdd, { semitones = $05 }
  emit SpcNotes, { events = [$0B] }
  emit SpcLoopEnd
  emit SpcDelayedPitchParameter, { parameters = [$30, $64] }
  emit SpcNotes, { events = [$BC] }
  emit SpcADSRSustainRate, { value = $16 }
  emit SpcNotes, { events = [$B9] }
  emit SpcChannelEnd

SoundEffect_84_Channel1:
  emit SpcOctave, { octave = $01 }
  emit SpcPitchSlide, { parameters = [$08, $7C] }
  emit SpcVibrato, { parameters = [$00, $08, $FF] }
  emit SpcDelayedPitchParameter, { parameters = [$18, $04] }
  emit SpcNotes, { events = [$00, $B5] }
  emit SpcADSRSustainRate, { value = $14 }
  emit SpcNotes, { events = [$B6] }
  emit SpcChannelEnd

SoundEffect_84_Channel2:
  emit SpcOctave, { octave = $03 }
  emit SpcEchoOn
  emit SpcPitchSlide, { parameters = [$30, $3C] }
  emit SpcVibrato, { parameters = [$00, $08, $FF] }
  emit SpcDelayedPitchParameter, { parameters = [$18, $04] }
  emit SpcNotes, { events = [$00, $B5] }
  emit SpcADSRSustainRate, { value = $14 }
  emit SpcNotes, { events = [$B6] }
  emit SpcChannelEnd

SoundEffect_85_Channel1:
  emit SpcChannelVolume, { volume = $C8 }
  emit SpcInstrument, { slot = $05 }
  emit SpcOctave, { octave = $2C }
  emit SpcVibrato, { parameters = [$00, $04, $FF] }
  emit SpcLoopStart, { count = $04 }
  emit SpcDelayedPitchParameter, { parameters = [$18, $04] }
  emit SpcNotes, { events = [$05] }
  emit SpcLoopEnd
  emit SpcADSRSustainRate, { value = $15 }
  emit SpcNotes, { events = [$B9] }
  emit SpcChannelEnd

SoundEffect_85_Channel2:
  emit SpcInstrument, { slot = $05 }
  emit SpcOctave, { octave = $07 }
  emit SpcNotes, { events = [$CB] }
  emit SpcPitchModulationOn
  emit SpcVibrato, { parameters = [$00, $0C, $9D] }
  emit SpcPitchSlide, { parameters = [$18, $80] }
  emit SpcLoopStart, { count = $01 }
  emit SpcDelayedPitchParameter, { parameters = [$00, $34] }
  emit SpcNotes, { events = [$35] }
  emit SpcADSRSustainRate, { value = $13 }
  emit SpcNotes, { events = [$B6] }
  emit SpcReloadInstrumentADSR
  emit SpcLoopEnd
  emit SpcChannelEnd

SoundEffect_86_Channel1:
  emit SpcInstrument, { slot = $05 }
  emit SpcOctave, { octave = $08 }
  emit SpcLoopStart, { count = $02 }
  emit SpcDelayedPitchParameter, { parameters = [$24, $0A] }
  emit SpcVibrato, { parameters = [$00, $03, $7F] }
  emit SpcNotes, { events = [$0A, $D0] }
  emit SpcNoteGateParameter, { value = $1C }
  emit SpcLoopEnd
  emit SpcChannelEnd

SoundEffect_86_Channel2:
  emit SpcInstrument, { slot = $05 }
  emit SpcOctave, { octave = $09 }
  emit SpcLoopStart, { count = $02 }
  emit SpcDelayedPitchParameter, { parameters = [$24, $0A] }
  emit SpcVibrato, { parameters = [$00, $03, $7F] }
  emit SpcNotes, { events = [$09, $D1] }
  emit SpcLoopEnd
  emit SpcChannelEnd

SoundEffect_87_Channel1:
  emit SpcChannelVolume, { volume = $28 }
  emit SpcInstrument, { slot = $00 }
  emit SpcNoiseOn
  emit SpcNoiseClock, { rate = $13 }
  emit SpcADSRAttack, { value = $0C }
  emit SpcNotes, { events = [$01] }
  emit SpcADSRSustainRate, { value = $15 }
  emit SpcNotes, { events = [$BC] }
  emit SpcChannelEnd

SoundEffect_87_Channel2:
  emit SpcPanRamp, { parameters = [$00, $80] }
  emit SpcInstrument, { slot = $09 }
  emit SpcOctave, { octave = $04 }
  emit SpcDelayedPitchParameter, { parameters = [$7C, $F0] }
  emit SpcADSRAttack, { value = $0C }
  emit SpcNotes, { events = [$97] }
  emit SpcADSRSustainRate, { value = $15 }
  emit SpcNotes, { events = [$BC] }
  emit SpcChannelEnd

SoundEffect_88_Channel1:
  emit SpcChannelVolume, { volume = $3C }
  emit SpcNoiseOn
  emit SpcNoiseClock, { rate = $19 }
  emit SpcNotes, { events = [$0B] }
  emit SpcNoiseClock, { rate = $10 }
  emit SpcNotes, { events = [$0B] }
  emit SpcChannelEnd

SoundEffect_88_Channel2:
  emit SpcChannelVolume, { volume = $FF }
  emit SpcInstrument, { slot = $00 }
  emit SpcOctave, { octave = $03 }
  emit SpcEchoOn
  emit SpcVibrato, { parameters = [$00, $00, $FF] }
  emit SpcDelayedPitchParameter, { parameters = [$14, $1C] }
  emit SpcNotes, { events = [$0B] }
  emit SpcDelayedPitchParameter, { parameters = [$14, $1C] }
  emit SpcNotes, { events = [$0B] }
  emit SpcChannelEnd

SoundEffect_89_Channel1:
  emit SpcLoopStart, { count = $01 }
  emit SpcLoopStart, { count = $03 }
  emit SpcInstrument, { slot = $08 }
  emit SpcOctave, { octave = $08 }
  emit SpcVibrato, { parameters = [$00, $00, $F1] }
  emit SpcNotes, { events = [$1B] }
  emit SpcInstrument, { slot = $05 }
  emit SpcOctave, { octave = $07 }
  emit SpcVibratoOff
  emit SpcADSRSustainRate, { value = $16 }
  emit SpcNotes, { events = [$33] }
  emit SpcLoopEnd
  emit SpcNotes, { events = [$C8] }
  emit SpcChannelVolume, { volume = $8C }
  emit SpcInstrument, { slot = $04 }
  emit SpcOctave, { octave = $04 }
  emit SpcDelayedPitchParameter, { parameters = [$60, $EC] }
  emit SpcNotes, { events = [$37] }
  emit SpcADSRSustainRate, { value = $13 }
  emit SpcNotes, { events = [$B8, $CD] }
  emit SpcLoopEnd
  emit SpcChannelEnd

SoundEffect_89_Channel2:
  emit SpcLoopStart, { count = $01 }
  emit SpcLoopStart, { count = $03 }
  emit SpcNoiseOn
  emit SpcNoiseClock, { rate = $1D }
  emit SpcNotes, { events = [$0E, $D1] }
  emit SpcNoiseOff
  emit SpcChannelVolume, { volume = $A8 }
  emit SpcInstrument, { slot = $06 }
  emit SpcOctave, { octave = $07 }
  emit SpcADSRSustainRate, { value = $16 }
  emit SpcNotes, { events = [$33] }
  emit SpcLoopEnd
  emit SpcNotes, { events = [$C8] }
  emit SpcChannelVolume, { volume = $60 }
  emit SpcInstrument, { slot = $04 }
  emit SpcOctave, { octave = $07 }
  emit SpcDelayedPitchParameter, { parameters = [$60, $EC] }
  emit SpcNotes, { events = [$73] }
  emit SpcADSRSustainRate, { value = $13 }
  emit SpcNotes, { events = [$B8, $CD] }
  emit SpcLoopEnd
  emit SpcChannelEnd

SoundEffect_8A_Channel1:
  emit SpcNoiseClock, { rate = $10 }
  emit SpcChannelEnd

SoundEffect_8B_Channel1:
  emit SpcChannelVolume, { volume = $A0 }
  emit SpcInstrument, { slot = $07 }
  emit SpcOctave, { octave = $03 }
  emit SpcNotes, { events = [$1C] }
  emit SpcChannelEnd

SoundEffect_8B_Channel2:
  emit SpcChannelVolume, { volume = $44 }
  emit SpcOctave, { octave = $09 }
  emit SpcEchoOn
  emit SpcVibrato, { parameters = [$00, $00, $C9] }
  emit SpcNotes, { events = [$0E] }
  emit SpcChannelEnd

SoundEffect_8C_Channel1:
  emit SpcOctave, { octave = $04 }
  emit SpcVibrato, { parameters = [$00, $00, $5C] }
  emit SpcADSRAttack, { value = $09 }
  emit SpcADSRSustainRate, { value = $12 }
  emit SpcNotes, { events = [$6A] }
  emit SpcChannelEnd

SoundEffect_8C_Channel2:
  emit SpcOctave, { octave = $04 }
  emit SpcVibrato, { parameters = [$00, $00, $5C] }
  emit SpcADSRAttack, { value = $09 }
  emit SpcADSRSustainRate, { value = $12 }
  emit SpcNotes, { events = [$6A] }
  emit SpcChannelEnd

SoundEffect_8D_Channel1:
  emit SpcOctave, { octave = $04 }
  emit SpcNoteGateParameter, { value = $04 }
  emit SpcEchoOn
  emit SpcADSRAttack, { value = $07 }
  emit SpcDelayedPitchParameter, { parameters = [$28, $03] }
  emit SpcNotes, { events = [$7E] }
  emit SpcChannelVolume, { volume = $78 }
  emit SpcInstrument, { slot = $05 }
  emit SpcOctave, { octave = $07 }
  emit SpcNoteGateParameter, { value = $3A }
  emit SpcADSRSustainRate, { value = $14 }
  emit SpcNotes, { events = [$69] }
  emit SpcChannelEnd

SoundEffect_8D_Channel2:
  emit SpcOctave, { octave = $04 }
  emit SpcADSRAttack, { value = $07 }
  emit SpcDelayedPitchParameter, { parameters = [$28, $03] }
  emit SpcNotes, { events = [$7E] }
  emit SpcChannelVolume, { volume = $78 }
  emit SpcInstrument, { slot = $05 }
  emit SpcOctave, { octave = $07 }
  emit SpcNoteGateParameter, { value = $34 }
  emit SpcADSRSustainRate, { value = $14 }
  emit SpcNotes, { events = [$69] }
  emit SpcChannelEnd

SoundEffect_8E_Channel1:
  emit SpcInstrument, { slot = $03 }
  emit SpcOctave, { octave = $11 }
  emit SpcVibrato, { parameters = [$00, $0C, $DD] }
  emit SpcDelayedPitchParameter, { parameters = [$18, $0D] }
  emit SpcNotes, { events = [$0A, $CD] }
  emit SpcChannelVolume, { volume = $30 }
  emit SpcDelayedPitchParameter, { parameters = [$18, $0D] }
  emit SpcNotes, { events = [$0A, $CD] }
  emit SpcChannelVolume, { volume = $0C }
  emit SpcDelayedPitchParameter, { parameters = [$18, $0D] }
  emit SpcNotes, { events = [$0A, $CD] }
  emit SpcChannelEnd

SoundEffect_8E_Channel2:
  emit SpcInstrument, { slot = $03 }
  emit SpcOctave, { octave = $0E }
  emit SpcNoteGateParameter, { value = $0C }
  emit SpcEchoOn
  emit SpcVibrato, { parameters = [$00, $0C, $DD] }
  emit SpcDelayedPitchParameter, { parameters = [$18, $0D] }
  emit SpcNotes, { events = [$0A, $CD] }
  emit SpcChannelVolume, { volume = $30 }
  emit SpcDelayedPitchParameter, { parameters = [$18, $0D] }
  emit SpcNotes, { events = [$0A, $CD] }
  emit SpcChannelVolume, { volume = $0C }
  emit SpcDelayedPitchParameter, { parameters = [$18, $0D] }
  emit SpcNotes, { events = [$0A, $CD] }
  emit SpcChannelEnd

SoundEffect_8F_Channel1:
  emit SpcChannelVolume, { volume = $3C }
  emit SpcInstrument, { slot = $00 }
  emit SpcOctave, { octave = $20 }
  emit SpcDelayedPitchParameter, { parameters = [$3C, $1C] }
  emit SpcNotes, { events = [$71, $CA] }
  emit SpcDelayedPitchParameter, { parameters = [$3C, $1C] }
  emit SpcNotes, { events = [$71, $CD] }
  emit SpcDelayedPitchParameter, { parameters = [$3C, $1C] }
  emit SpcNotes, { events = [$71, $CF] }
  emit SpcDelayedPitchParameter, { parameters = [$3C, $1C] }
  emit SpcNotes, { events = [$71, $CF] }
  emit SpcChannelEnd

SoundEffect_8F_Channel2:
  emit SpcChannelVolume, { volume = $3C }
  emit SpcInstrument, { slot = $00 }
  emit SpcOctave, { octave = $20 }
  emit SpcNotes, { events = [$D1] }
  emit SpcEchoOn
  emit SpcDelayedPitchParameter, { parameters = [$3C, $1C] }
  emit SpcNotes, { events = [$71, $CA] }
  emit SpcDelayedPitchParameter, { parameters = [$3C, $1C] }
  emit SpcNotes, { events = [$71, $CD] }
  emit SpcDelayedPitchParameter, { parameters = [$3C, $1C] }
  emit SpcNotes, { events = [$71, $CF] }
  emit SpcDelayedPitchParameter, { parameters = [$3C, $1C] }
  emit SpcNotes, { events = [$71, $CF] }
  emit SpcChannelEnd

SoundEffect_90_Channel1:
  emit SpcInstrument, { slot = $03 }
  emit SpcOctave, { octave = $06 }
  emit SpcVibrato, { parameters = [$00, $00, $D3] }
  emit SpcDelayedPitchParameter, { parameters = [$30, $60] }
  emit SpcNotes, { events = [$7A] }
  emit SpcADSRSustainRate, { value = $14 }
  emit SpcNotes, { events = [$BC] }
  emit SpcChannelEnd

SoundEffect_90_Channel2:
  emit SpcInstrument, { slot = $03 }
  emit SpcOctave, { octave = $06 }
  emit SpcVibrato, { parameters = [$00, $00, $D3] }
  emit SpcNoteGateParameter, { value = $04 }
  emit SpcEchoOn
  emit SpcDelayedPitchParameter, { parameters = [$30, $60] }
  emit SpcNotes, { events = [$7A] }
  emit SpcADSRSustainRate, { value = $14 }
  emit SpcNotes, { events = [$BC] }
  emit SpcChannelEnd

SoundEffect_91_Channel1:
  emit SpcOctave, { octave = $07 }
  emit SpcLoopStart, { count = $02 }
  emit SpcNotes, { events = [$B3, $CA] }
  emit SpcLoopEnd
  emit SpcInstrument, { slot = $00 }
  emit SpcOctave, { octave = $02 }
  emit SpcNoiseOn
  emit SpcLoopStart, { count = $02 }
  emit SpcNoiseClock, { rate = $14 }
  emit SpcNotes, { events = [$0A] }
  emit SpcNoiseClock, { rate = $0F }
  emit SpcNotes, { events = [$0A] }
  emit SpcLoopEnd
  emit SpcNoiseClock, { rate = $10 }
  emit SpcADSRSustainRate, { value = $14 }
  emit SpcNotes, { events = [$08] }
  emit SpcChannelEnd

SoundEffect_91_Channel2:
  emit SpcInstrument, { slot = $05 }
  emit SpcOctave, { octave = $06 }
  emit SpcLoopStart, { count = $02 }
  emit SpcNotes, { events = [$B3, $CA] }
  emit SpcLoopEnd
  emit SpcEchoOff
  emit SpcInstrument, { slot = $04 }
  emit SpcOctave, { octave = $02 }
  emit SpcLoopStart, { count = $02 }
  emit SpcNotes, { events = [$46, $0A] }
  emit SpcLoopEnd
  emit SpcADSRSustainRate, { value = $14 }
  emit SpcNotes, { events = [$08] }
  emit SpcChannelEnd

SoundEffect_92_Channel1:
  emit SpcInstrument, { slot = $06 }
  emit SpcOctave, { octave = $06 }
  emit SpcDelayedPitchParameter, { parameters = [$60, $0C] }
  emit SpcNotes, { events = [$22, $C0] }
  emit SpcVolumeRamp, { ticks = $8C, target_volume = $00 }
  emit SpcLoopStart, { count = $00 }
  emit SpcDelayedPitchParameter, { parameters = [$02, $14] }
  emit SpcNotes, { events = [$2B, $CE] }
  emit SpcLoopEnd
  emit SpcChannelEnd

SoundEffect_92_Channel2:
  emit SpcOctave, { octave = $00 }
  emit SpcDelayedPitchParameter, { parameters = [$60, $0C] }
  emit SpcNotes, { events = [$22, $C0] }
  emit SpcInstrument, { slot = $03 }
  emit SpcOctave, { octave = $05 }
  emit SpcVolumeRamp, { ticks = $8C, target_volume = $00 }
  emit SpcLoopStart, { count = $00 }
  emit SpcDelayedPitchParameter, { parameters = [$02, $14] }
  emit SpcNotes, { events = [$B2, $CE] }
  emit SpcLoopEnd
  emit SpcChannelEnd

SoundEffect_93_Channel1:
  emit SpcOctave, { octave = $07 }
  emit SpcDelayedPitchParameter, { parameters = [$18, $2C] }
  emit SpcNotes, { events = [$09] }
  emit SpcOctave, { octave = $12 }
  emit SpcADSRSustainRate, { value = $14 }
  emit SpcDelayedPitchParameter, { parameters = [$40, $50] }
  emit SpcNotes, { events = [$3C] }
  emit SpcChannelEnd

SoundEffect_93_Channel2:
  emit SpcDelayedPitchParameter, { parameters = [$18, $1E] }
  emit SpcNotes, { events = [$09] }
  emit SpcNoiseOn
  emit SpcNoiseClock, { rate = $1D }
  emit SpcADSRSustainRate, { value = $14 }
  emit SpcNotes, { events = [$3C] }
  emit SpcNoiseClock, { rate = $1E }
  emit SpcChannelEnd

SoundEffect_94_Channel1:
  emit SpcChannelVolume, { volume = $B4 }
  emit SpcOctave, { octave = $01 }
  emit SpcNoteGateParameter, { value = $04 }
  emit SpcLoopStart, { count = $01 }
  emit SpcDelayedPitchParameter, { parameters = [$18, $62] }
  emit SpcTransposeAdd, { semitones = $05 }
  emit SpcNotes, { events = [$09] }
  emit SpcLoopEnd
  emit SpcChannelEnd

SoundEffect_94_Channel2:
  emit SpcChannelVolume, { volume = $B4 }
  emit SpcOctave, { octave = $02 }
  emit SpcLoopStart, { count = $01 }
  emit SpcDelayedPitchParameter, { parameters = [$18, $58] }
  emit SpcTransposeAdd, { semitones = $05 }
  emit SpcNotes, { events = [$09] }
  emit SpcLoopEnd
  emit SpcChannelEnd

SoundEffect_95_Channel1:
  emit SpcNoteGateParameter, { value = $00 }

; SoundEffect_95_Channel1 also reaches this entry.
SoundEffect_95_Channel2:
  emit SpcInstrument, { slot = $09 }
  emit SpcOctave, { octave = $04 }
  emit SpcLoopStart, { count = $02 }
  emit SpcNotes, { events = [$0E, $D1, $3B, $CE] }
  emit SpcLoopEnd
  emit SpcNotes, { events = [$2C, $0E, $D0, $3B, $D0, $2C] }
  emit SpcChannelEnd

SoundEffect_96_Channel1:
  emit SpcChannelVolume, { volume = $C8 }
  emit SpcInstrument, { slot = $07 }
  emit SpcOctave, { octave = $02 }
  emit SpcNoteGateParameter, { value = $50 }
  emit SpcDelayedPitchParameter, { parameters = [$30, $0A] }
  emit SpcADSRAttack, { value = $09 }
  emit SpcNotes, { events = [$07, $C1] }
  emit SpcReloadInstrumentADSR
  emit SpcADSRSustainRate, { value = $14 }
  emit SpcNotes, { events = [$A9] }
  emit SpcChannelEnd

SoundEffect_96_Channel2:
  emit SpcChannelVolume, { volume = $C8 }
  emit SpcInstrument, { slot = $07 }
  emit SpcOctave, { octave = $02 }
  emit SpcEchoOn
  emit SpcNoteGateParameter, { value = $54 }
  emit SpcDelayedPitchParameter, { parameters = [$30, $0A] }
  emit SpcADSRAttack, { value = $09 }
  emit SpcNotes, { events = [$07, $C1] }
  emit SpcReloadInstrumentADSR
  emit SpcADSRSustainRate, { value = $14 }
  emit SpcNotes, { events = [$A9] }
  emit SpcChannelEnd

SoundEffect_97_Channel1:
  emit SpcOctave, { octave = $03 }
  emit SpcDelayedPitchParameter, { parameters = [$18, $04] }
  emit SpcNotes, { events = [$35, $C0] }
  emit SpcOctave, { octave = $05 }
  emit SpcADSRSustainRate, { value = $18 }
  emit SpcNotes, { events = [$37, $C0] }
  emit SpcChannelVolume, { volume = $78 }
  emit SpcInstrument, { slot = $09 }
  emit SpcOctave, { octave = $04 }
  emit SpcLoopStart, { count = $01 }
  emit SpcNotes, { events = [$2C, $0E, $D0, $3B, $D0, $2C, $CE] }
  emit SpcLoopEnd
  emit SpcChannelEnd

SoundEffect_97_Channel2:
  emit SpcOctave, { octave = $03 }
  emit SpcDelayedPitchParameter, { parameters = [$18, $04] }
  emit SpcNoteGateParameter, { value = $04 }
  emit SpcNotes, { events = [$35, $C0] }
  emit SpcOctave, { octave = $05 }
  emit SpcADSRSustainRate, { value = $18 }
  emit SpcNotes, { events = [$37, $C0] }
  emit SpcChannelVolume, { volume = $78 }
  emit SpcInstrument, { slot = $09 }
  emit SpcOctave, { octave = $04 }
  emit SpcNoteGateParameter, { value = $00 }
  emit SpcLoopStart, { count = $01 }
  emit SpcNotes, { events = [$2C, $0E, $D0, $3B, $D0, $2C, $CE] }
  emit SpcLoopEnd
  emit SpcChannelEnd

SoundEffect_98_Channel1:
  emit SpcInstrument, { slot = $03 }
  emit SpcOctave, { octave = $07 }
  emit SpcDelayedPitchParameter, { parameters = [$0C, $0C] }
  emit SpcNotes, { events = [$0A] }
  emit SpcDelayedPitchParameter, { parameters = [$0C, $54] }
  emit SpcNotes, { events = [$0A, $CE] }
  emit SpcDelayedPitchParameter, { parameters = [$30, $60] }
  emit SpcNotes, { events = [$35] }
  emit SpcDelayedPitchParameter, { parameters = [$60, $3F] }
  emit SpcADSRSustainRate, { value = $10 }
  emit SpcNotes, { events = [$32] }
  emit SpcChannelEnd

SoundEffect_99_Channel1:
  emit SpcChannelVolume, { volume = $B4 }
  emit SpcInstrument, { slot = $07 }
  emit SpcOctave, { octave = $05 }
  emit SpcNotes, { events = [$39] }
  emit SpcChannelEnd

SoundEffect_99_Channel2:
  emit SpcChannelVolume, { volume = $DC }
  emit SpcInstrument, { slot = $07 }
  emit SpcOctave, { octave = $03 }
  emit SpcNotes, { events = [$CF, $93] }
  emit SpcChannelEnd

SoundEffect_9A_Channel1:
  emit SpcInstrument, { slot = $05 }
  emit SpcOctave, { octave = $05 }
  emit SpcNoteGateParameter, { value = $32 }
  emit SpcVibrato, { parameters = [$00, $0C, $49] }
  emit SpcDelayedPitchParameter, { parameters = [$60, $02] }
  emit SpcNotes, { events = [$04] }
  emit SpcADSRSustainRate, { value = $14 }
  emit SpcNotes, { events = [$BC] }
  emit SpcChannelEnd

SoundEffect_9A_Channel2:
  emit SpcInstrument, { slot = $05 }
  emit SpcOctave, { octave = $05 }
  emit SpcNoteGateParameter, { value = $36 }
  emit SpcDelayedPitchParameter, { parameters = [$60, $02] }
  emit SpcNotes, { events = [$04] }
  emit SpcADSRSustainRate, { value = $14 }
  emit SpcNotes, { events = [$BC] }
  emit SpcChannelEnd

SoundEffect_9B_Channel1:
  emit SpcInstrument, { slot = $00 }
  emit SpcOctave, { octave = $20 }
  emit SpcDelayedPitchParameter, { parameters = [$C0, $1C] }
  emit SpcNotes, { events = [$6D] }
  emit SpcADSRSustainRate, { value = $14 }
  emit SpcNotes, { events = [$BC] }
  emit SpcChannelEnd

SoundEffect_9B_Channel2:
  emit SpcInstrument, { slot = $00 }
  emit SpcOctave, { octave = $20 }
  emit SpcEchoOn
  emit SpcNoteGateParameter, { value = $04 }
  emit SpcDelayedPitchParameter, { parameters = [$C0, $1C] }
  emit SpcNotes, { events = [$6D] }
  emit SpcADSRSustainRate, { value = $14 }
  emit SpcNotes, { events = [$BC] }
  emit SpcChannelEnd

SoundEffect_9C_Channel1:
  emit SpcChannelVolume, { volume = $FF }
  emit SpcOctave, { octave = $06 }
  emit SpcNotes, { events = [$D1] }
  emit SpcADSRAttack, { value = $08 }
  emit SpcLoopStart, { count = $08 }
  emit SpcDelayedPitchParameter, { parameters = [$0C, $18] }
  emit SpcNotes, { events = [$2A, $CF] }
  emit SpcLoopEnd
  emit SpcChannelEnd

SoundEffect_9C_Channel2:
  emit SpcChannelVolume, { volume = $FF }
  emit SpcOctave, { octave = $07 }
  emit SpcADSRAttack, { value = $08 }
  emit SpcLoopStart, { count = $08 }
  emit SpcDelayedPitchParameter, { parameters = [$0C, $28] }
  emit SpcNotes, { events = [$2A, $CF] }
  emit SpcLoopEnd
  emit SpcChannelEnd

SoundEffect_9D_Channel1:
  emit SpcInstrument, { slot = $0A }
  emit SpcOctave, { octave = $03 }
  emit SpcLoopStart, { count = $02 }
  emit SpcNotes, { events = [$58, $CF, $B2, $CF] }
  emit SpcLoopEnd
  emit SpcNotes, { events = [$CB, $58, $CF, $B2, $C8] }
  emit SpcChannelVolume, { volume = $DC }
  emit SpcOctave, { octave = $02 }
  emit SpcNotes, { events = [$D1, $67, $68] }
  emit SpcChannelEnd

SoundEffect_9D_Channel2:
  emit SpcInstrument, { slot = $09 }
  emit SpcOctave, { octave = $03 }
  emit SpcLoopStart, { count = $02 }
  emit SpcEchoOn
  emit SpcDelayedPitchParameter, { parameters = [$08, $04] }
  emit SpcNotes, { events = [$58, $CF, $B2, $CF] }
  emit SpcLoopEnd
  emit SpcNotes, { events = [$CB, $58, $CF, $B2, $C8] }
  emit SpcChannelVolume, { volume = $DC }
  emit SpcInstrument, { slot = $03 }
  emit SpcOctave, { octave = $03 }
  emit SpcNotes, { events = [$D1, $1C, $1B] }
  emit SpcChannelEnd

SoundEffect_9E_Channel1:
  emit SpcOctave, { octave = $03 }
  emit SpcLoopStart, { count = $03 }
  emit SpcVibrato, { parameters = [$00, $04, $E7] }
  emit SpcInstrument, { slot = $02 }
  emit SpcDelayedPitchParameter, { parameters = [$08, $04] }
  emit SpcNotes, { events = [$0D] }
  emit SpcInstrument, { slot = $09 }
  emit SpcNotes, { events = [$D0] }
  emit SpcDelayedPitchParameter, { parameters = [$08, $1D] }
  emit SpcNotes, { events = [$B1, $CC] }
  emit SpcLoopEnd
  emit SpcChannelEnd

SoundEffect_9E_Channel2:
  emit SpcInstrument, { slot = $0A }
  emit SpcOctave, { octave = $05 }
  emit SpcVibrato, { parameters = [$00, $00, $E7] }
  emit SpcNotes, { events = [$D1] }
  emit SpcLoopStart, { count = $03 }
  emit SpcNotes, { events = [$85, $D0] }
  emit SpcDelayedPitchParameter, { parameters = [$0C, $1C] }
  emit SpcNotes, { events = [$48, $CC] }
  emit SpcLoopEnd
  emit SpcChannelEnd

SoundEffect_9F_Channel1:
  emit SpcInstrument, { slot = $03 }
  emit SpcOctave, { octave = $06 }
  emit SpcVibrato, { parameters = [$24, $0C, $E7] }
  emit SpcADSRAttack, { value = $04 }
  emit SpcDelayedPitchParameter, { parameters = [$F0, $24] }
  emit SpcNotes, { events = [$0B, $B9] }
  emit SpcADSRSustainRate, { value = $10 }
  emit SpcNotes, { events = [$B6] }
  emit SpcChannelEnd

SoundEffect_9F_Channel2:
  emit SpcInstrument, { slot = $03 }
  emit SpcOctave, { octave = $06 }
  emit SpcEchoOn
  emit SpcVibrato, { parameters = [$24, $3C, $E7] }
  emit SpcADSRAttack, { value = $04 }
  emit SpcDelayedPitchParameter, { parameters = [$F0, $24] }
  emit SpcNotes, { events = [$0B, $B9] }
  emit SpcADSRSustainRate, { value = $10 }
  emit SpcNotes, { events = [$B6] }
  emit SpcChannelEnd

SoundEffect_A0_Channel1:
  emit SpcInstrument, { slot = $0A }
  emit SpcOctave, { octave = $04 }
  emit SpcDelayedPitchParameter, { parameters = [$18, $14] }
  emit SpcNotes, { events = [$0C, $CF] }
  emit SpcChannelVolume, { volume = $C8 }
  emit SpcInstrument, { slot = $08 }
  emit SpcOctave, { octave = $07 }
  emit SpcADSRAttack, { value = $07 }
  emit SpcLoopStart, { count = $01 }
  emit SpcLoopStart, { count = $02 }
  emit SpcNotes, { events = [$CE] }
  emit SpcDelayedPitchParameter, { parameters = [$04, $0C] }
  emit SpcNotes, { events = [$0C] }
  emit SpcLoopEnd
  emit SpcDelayedPitchParameter, { parameters = [$04, $0C] }
  emit SpcNotes, { events = [$0C, $CE] }
  emit SpcLoopEnd
  emit SpcNotes, { events = [$CA] }
  emit SpcDelayedPitchParameter, { parameters = [$04, $0C] }
  emit SpcNotes, { events = [$0C] }
  emit SpcDelayedPitchParameter, { parameters = [$04, $0C] }
  emit SpcNotes, { events = [$0C] }
  emit SpcChannelEnd

SoundEffect_A0_Channel2:
  emit SpcNoiseOn
  emit SpcNoiseClock, { rate = $1B }
  emit SpcNotes, { events = [$0C, $CF] }
  emit SpcNoiseOff
  emit SpcChannelVolume, { volume = $C8 }
  emit SpcOctave, { octave = $0A }
  emit SpcADSRAttack, { value = $08 }
  emit SpcNotes, { events = [$D1] }
  emit SpcLoopStart, { count = $01 }
  emit SpcLoopStart, { count = $02 }
  emit SpcNotes, { events = [$CE] }
  emit SpcDelayedPitchParameter, { parameters = [$04, $0C] }
  emit SpcNotes, { events = [$2A] }
  emit SpcLoopEnd
  emit SpcDelayedPitchParameter, { parameters = [$04, $0C] }
  emit SpcNotes, { events = [$2A, $CE] }
  emit SpcLoopEnd
  emit SpcNotes, { events = [$CA] }
  emit SpcDelayedPitchParameter, { parameters = [$04, $0C] }
  emit SpcNotes, { events = [$2A] }
  emit SpcDelayedPitchParameter, { parameters = [$04, $0C] }
  emit SpcNotes, { events = [$2A] }
  emit SpcChannelEnd

SoundEffect_A1_Channel1:
  emit SpcInstrument, { slot = $03 }
  emit SpcOctave, { octave = $05 }
  emit SpcNotes, { events = [$D0] }
  emit SpcDelayedPitchParameter, { parameters = [$30, $1C] }
  emit SpcADSRAttack, { value = $07 }
  emit SpcNotes, { events = [$50, $CD] }
  emit SpcReloadInstrumentADSR
  emit SpcChannelVolume, { volume = $C8 }
  emit SpcInstrument, { slot = $05 }
  emit SpcOctave, { octave = $03 }
  emit SpcDelayedPitchParameter, { parameters = [$30, $F2] }
  emit SpcNotes, { events = [$4F, $BD, $CF] }
  emit SpcChannelVolume, { volume = $50 }
  emit SpcInstrument, { slot = $03 }
  emit SpcOctave, { octave = $06 }
  emit SpcADSRSustainRate, { value = $14 }
  emit SpcLoopStart, { count = $02 }
  emit SpcDelayedPitchParameter, { parameters = [$60, $18] }
  emit SpcNotes, { events = [$AC] }
  emit SpcLoopEnd
  emit SpcChannelEnd

SoundEffect_A1_Channel2:
  emit SpcInstrument, { slot = $03 }
  emit SpcOctave, { octave = $05 }
  emit SpcNotes, { events = [$D0] }
  emit SpcDelayedPitchParameter, { parameters = [$30, $1C] }
  emit SpcNoteGateParameter, { value = $04 }
  emit SpcEchoOn
  emit SpcADSRAttack, { value = $07 }
  emit SpcNotes, { events = [$50, $CD] }
  emit SpcReloadInstrumentADSR
  emit SpcChannelVolume, { volume = $C8 }
  emit SpcInstrument, { slot = $05 }
  emit SpcOctave, { octave = $03 }
  emit SpcDelayedPitchParameter, { parameters = [$30, $F2] }
  emit SpcNotes, { events = [$6D, $BD, $CF] }
  emit SpcChannelVolume, { volume = $50 }
  emit SpcInstrument, { slot = $03 }
  emit SpcOctave, { octave = $06 }
  emit SpcADSRSustainRate, { value = $14 }
  emit SpcLoopStart, { count = $02 }
  emit SpcDelayedPitchParameter, { parameters = [$60, $18] }
  emit SpcNotes, { events = [$AC] }
  emit SpcLoopEnd
  emit SpcChannelEnd

SoundEffect_A2_Channel1:
  emit SpcNoteGateParameter, { value = $04 }

; SoundEffect_A2_Channel1 also reaches this entry.
SoundEffect_A2_Channel2:
  emit SpcOctave, { octave = $03 }
  emit SpcADSRAttack, { value = $08 }
  emit SpcNotes, { events = [$D0] }
  emit SpcDelayedPitchParameter, { parameters = [$30, $18] }
  emit SpcNotes, { events = [$07, $C1] }
  emit SpcInstrument, { slot = $06 }
  emit SpcOctave, { octave = $07 }
  emit SpcADSRSustainRate, { value = $16 }
  emit SpcLoopStart, { count = $01 }
  emit SpcDelayedPitchParameter, { parameters = [$0C, $08] }
  emit SpcNotes, { events = [$33] }
  emit SpcTransposeAdd, { semitones = $0B }
  emit SpcLoopEnd
  emit SpcChannelEnd

SoundEffect_A3_Channel1:
  emit SpcChannelVolume, { volume = $8C }
  emit SpcInstrument, { slot = $03 }
  emit SpcOctave, { octave = $04 }
  emit SpcPitchModulationOn
  emit SpcVibrato, { parameters = [$00, $0C, $B1] }
  emit SpcADSRSustainRate, { value = $13 }
  emit SpcDelayedPitchParameter, { parameters = [$18, $3B] }
  emit SpcNotes, { events = [$01] }
  emit SpcChannelEnd

SoundEffect_A4_Channel1:
  emit SpcNoteGateParameter, { value = $04 }

; SoundEffect_A4_Channel1 also reaches this entry.
SoundEffect_A4_Channel2:
  emit SpcInstrument, { slot = $01 }
  emit SpcOctave, { octave = $04 }
  emit SpcVibrato, { parameters = [$00, $08, $DD] }
  emit SpcDelayedPitchParameter, { parameters = [$18, $24] }
  emit SpcNotes, { events = [$93] }
  emit SpcADSRSustainRate, { value = $14 }
  emit SpcNotes, { events = [$AC] }
  emit SpcChannelEnd

SoundEffect_A5_Channel1:
  emit SpcNoteGateParameter, { value = $05 }

; SoundEffect_A5_Channel1 also reaches this entry.
SoundEffect_A5_Channel2:
  emit SpcInstrument, { slot = $06 }
  emit SpcOctave, { octave = $05 }
  emit SpcVibrato, { parameters = [$00, $18, $C9] }
  emit SpcNotes, { events = [$01, $CE] }
  emit SpcADSRSustainRate, { value = $14 }
  emit SpcDelayedPitchParameter, { parameters = [$0C, $18] }
  emit SpcNotes, { events = [$07] }
  emit SpcOctaveDecrement
  emit SpcInstrument, { slot = $05 }
  emit SpcNotes, { events = [$A2] }
  emit SpcADSRSustainRate, { value = $13 }
  emit SpcDelayedPitchParameter, { parameters = [$0C, $18] }
  emit SpcNotes, { events = [$9A] }
  emit SpcChannelEnd

SoundEffect_A6_Channel1:
  emit SpcInstrument, { slot = $0A }
  emit SpcOctave, { octave = $02 }
  emit SpcDelayedPitchParameter, { parameters = [$68, $06] }
  emit SpcADSRAttack, { value = $0C }
  emit SpcNotes, { events = [$A7] }
  emit SpcADSRSustainRate, { value = $16 }
  emit SpcNotes, { events = [$BD] }
  emit SpcChannelEnd

SoundEffect_A6_Channel2:
  emit SpcChannelVolume, { volume = $28 }
  emit SpcOctave, { octave = $03 }
  emit SpcADSRAttack, { value = $0C }
  emit SpcNotes, { events = [$A7] }
  emit SpcADSRSustainRate, { value = $16 }
  emit SpcNotes, { events = [$BD] }
  emit SpcChannelEnd

SoundEffect_A7_Channel1:
  emit SpcChannelVolume, { volume = $A4 }
  emit SpcInstrument, { slot = $07 }
  emit SpcOctave, { octave = $03 }
  emit SpcEchoOn
  emit SpcADSRAttack, { value = $09 }
  emit SpcNotes, { events = [$0C] }
  emit SpcADSRSustainRate, { value = $15 }
  emit SpcNotes, { events = [$40] }
  emit SpcChannelEnd

SoundEffect_A7_Channel2:
  emit SpcChannelVolume, { volume = $A4 }
  emit SpcInstrument, { slot = $07 }
  emit SpcOctave, { octave = $03 }
  emit SpcADSRAttack, { value = $09 }
  emit SpcNotes, { events = [$0C] }
  emit SpcADSRSustainRate, { value = $15 }
  emit SpcNotes, { events = [$40] }
  emit SpcChannelEnd

SoundEffect_A8_Channel1:
  emit SpcNotes, { events = [$D0] }

; SoundEffect_A8_Channel1 also reaches this entry.
SoundEffect_A8_Channel2:
  emit SpcInstrument, { slot = $02 }
  emit SpcOctave, { octave = $0A }
  emit SpcADSRAttack, { value = $0C }
  emit SpcADSRSustainRate, { value = $12 }
  emit SpcVibrato, { parameters = [$01, $02, $E7] }
  emit SpcNoteGateParameter, { value = $49 }
  emit SpcDelayedPitchParameter, { parameters = [$60, $EF] }
  emit SpcNotes, { events = [$6F] }
  emit SpcChannelEnd

SoundEffect_A9_Channel1:
  emit SpcOctave, { octave = $0E }
  emit SpcADSRAttack, { value = $0A }
  emit SpcLoopStart, { count = $05 }
  emit SpcDelayedPitchParameter, { parameters = [$0C, $64] }
  emit SpcNotes, { events = [$36, $C2] }
  emit SpcLoopEnd
  emit SpcChannelEnd

SoundEffect_A9_Channel2:
  emit SpcOctave, { octave = $08 }
  emit SpcADSRAttack, { value = $0A }
  emit SpcLoopStart, { count = $05 }
  emit SpcDelayedPitchParameter, { parameters = [$0C, $39] }
  emit SpcNotes, { events = [$09, $C2] }
  emit SpcLoopEnd
  emit SpcChannelEnd

SoundEffect_AA_Channel1:
  emit SpcOctave, { octave = $03 }
  emit SpcEchoOn
  emit SpcADSRAttack, { value = $0A }
  emit SpcDelayedPitchParameter, { parameters = [$18, $3C] }
  emit SpcNotes, { events = [$47] }
  emit SpcDelayedPitchParameter, { parameters = [$18, $50] }
  emit SpcNotes, { events = [$56] }
  emit SpcChannelEnd

SoundEffect_AA_Channel2:
  emit SpcInstrument, { slot = $05 }
  emit SpcOctave, { octave = $02 }
  emit SpcNoteGateParameter, { value = $04 }
  emit SpcEchoOn
  emit SpcADSRAttack, { value = $0A }
  emit SpcDelayedPitchParameter, { parameters = [$18, $3C] }
  emit SpcNotes, { events = [$47] }
  emit SpcDelayedPitchParameter, { parameters = [$18, $50] }
  emit SpcNotes, { events = [$56] }
  emit SpcChannelEnd

SoundEffect_AB_Channel1:
  emit SpcChannelVolume, { volume = $78 }
  emit SpcOctave, { octave = $02 }
  emit SpcNotes, { events = [$65, $91] }
  emit SpcChannelEnd

SoundEffect_AB_Channel2:
  emit SpcChannelVolume, { volume = $78 }
  emit SpcInstrument, { slot = $06 }
  emit SpcOctave, { octave = $03 }
  emit SpcEchoOn
  emit SpcNotes, { events = [$1A, $19] }
  emit SpcChannelEnd

SoundEffect_AC_Channel1:
  emit SpcNoteGateParameter, { value = $20 }

; SoundEffect_AC_Channel1 also reaches this entry.
SoundEffect_AC_Channel2:
  emit SpcInstrument, { slot = $03 }
  emit SpcOctave, { octave = $0B }
  emit SpcVibrato, { parameters = [$00, $08, $C9] }
  emit SpcVolumeRamp, { ticks = $64, target_volume = $00 }
  emit SpcLoopStart, { count = $0C }
  emit SpcDelayedPitchParameter, { parameters = [$14, $02] }
  emit SpcNotes, { events = [$1A] }
  emit SpcLoopEnd
  emit SpcChannelEnd

SoundEffect_AD_Channel1:
  emit SpcNoteGateParameter, { value = $06 }

; SoundEffect_AD_Channel1 also reaches this entry.
SoundEffect_AD_Channel2:
  emit SpcInstrument, { slot = $06 }
  emit SpcOctave, { octave = $05 }
  emit SpcVibrato, { parameters = [$00, $18, $C9] }
  emit SpcNotes, { events = [$01, $CE] }
  emit SpcADSRSustainRate, { value = $14 }
  emit SpcDelayedPitchParameter, { parameters = [$0C, $18] }
  emit SpcNotes, { events = [$07] }
  emit SpcOctaveIncrement
  emit SpcOctaveIncrement
  emit SpcDelayedPitchParameter, { parameters = [$0C, $C8] }
  emit SpcNotes, { events = [$09, $CB] }
  emit SpcDelayedPitchParameter, { parameters = [$0C, $BC] }
  emit SpcNotes, { events = [$45, $CD] }
  emit SpcInstrument, { slot = $05 }
  emit SpcOctave, { octave = $04 }
  emit SpcNotes, { events = [$A2] }
  emit SpcADSRSustainRate, { value = $13 }
  emit SpcDelayedPitchParameter, { parameters = [$0C, $18] }
  emit SpcNotes, { events = [$9A] }
  emit SpcChannelEnd

SoundEffect_AE_Channel1:
  emit SpcNoteGateParameter, { value = $00 }

; SoundEffect_AE_Channel1 also reaches this entry.
SoundEffect_AE_Channel2:
  emit SpcOctave, { octave = $03 }
  emit SpcNoteGateParameter, { value = $08 }
  emit SpcVibrato, { parameters = [$00, $0C, $F1] }
  emit SpcDelayedPitchParameter, { parameters = [$60, $30] }
  emit SpcNotes, { events = [$02] }
  emit SpcADSRSustainRate, { value = $14 }
  emit SpcNotes, { events = [$BA] }
  emit SpcReloadInstrumentADSR
  emit SpcOctave, { octave = $06 }
  emit SpcDelayedPitchParameter, { parameters = [$60, $CF] }
  emit SpcNotes, { events = [$02] }
  emit SpcADSRSustainRate, { value = $14 }
  emit SpcNotes, { events = [$B9] }
  emit SpcChannelEnd

SoundEffect_AF_Channel1:
  emit SpcNotes, { events = [$D0] }
  emit SpcNoteGateParameter, { value = $01 }

; SoundEffect_AF_Channel1 also reaches this entry.
SoundEffect_AF_Channel2:
  emit SpcChannelVolume, { volume = $82 }
  emit SpcInstrument, { slot = $05 }
  emit SpcOctave, { octave = $05 }
  emit SpcTransposeAdd, { semitones = $04 }
  emit SpcVibrato, { parameters = [$00, $08, $C9] }
  emit SpcNotes, { events = [$74, $29, $74, $92, $74, $92] }
  emit SpcOctaveIncrement
  emit SpcADSRSustainRate, { value = $12 }
  emit SpcNotes, { events = [$20] }
  emit SpcChannelEnd

SoundEffect_B0_Channel1:
  emit SpcOctave, { octave = $01 }
  emit SpcVibrato, { parameters = [$00, $02, $BF] }
  emit SpcPitchModulationOn
  emit SpcNotes, { events = [$94] }
  emit SpcChannelVolume, { volume = $FF }
  emit SpcADSRAttack, { value = $0A }
  emit SpcNotes, { events = [$8F] }
  emit SpcVolumeRamp, { ticks = $30, target_volume = $3C }
  emit SpcNotes, { events = [$B9] }
  emit SpcVolumeRamp, { ticks = $30, target_volume = $90 }
  emit SpcNotes, { events = [$B9] }
  emit SpcADSRSustainRate, { value = $0E }
  emit SpcNotes, { events = [$B4] }
  emit SpcChannelEnd

SoundEffect_B0_Channel2:
  emit SpcOctave, { octave = $01 }
  emit SpcVibrato, { parameters = [$00, $02, $BF] }
  emit SpcPitchModulationOn
  emit SpcEchoOn
  emit SpcNotes, { events = [$D0, $92] }
  emit SpcChannelVolume, { volume = $FF }
  emit SpcADSRAttack, { value = $0A }
  emit SpcNotes, { events = [$80] }
  emit SpcVolumeRamp, { ticks = $30, target_volume = $3C }
  emit SpcNotes, { events = [$B9] }
  emit SpcVolumeRamp, { ticks = $30, target_volume = $90 }
  emit SpcNotes, { events = [$B9] }
  emit SpcADSRSustainRate, { value = $0E }
  emit SpcNotes, { events = [$B4] }
  emit SpcChannelEnd

SoundEffect_B1_Channel1:
  emit SpcChannelVolume, { volume = $A0 }
  emit SpcInstrument, { slot = $05 }
  emit SpcOctave, { octave = $07 }
  emit SpcVibrato, { parameters = [$00, $0C, $A7] }
  emit SpcLoopStart, { count = $01 }
  emit SpcDelayedPitchParameter, { parameters = [$40, $08] }
  emit SpcNotes, { events = [$46] }
  emit SpcTremolo, { parameters = [$00, $08, $9D] }
  emit SpcADSRSustainRate, { value = $14 }
  emit SpcNotes, { events = [$8E, $C0] }
  emit SpcTremoloOff
  emit SpcReloadInstrumentADSR
  emit SpcLoopEnd
  emit SpcChannelEnd

SoundEffect_B1_Channel2:
  emit SpcChannelVolume, { volume = $A0 }
  emit SpcInstrument, { slot = $05 }
  emit SpcOctave, { octave = $07 }
  emit SpcVibrato, { parameters = [$00, $0C, $A7] }
  emit SpcNotes, { events = [$CD] }
  emit SpcLoopStart, { count = $01 }
  emit SpcDelayedPitchParameter, { parameters = [$40, $09] }
  emit SpcNoteGateParameter, { value = $04 }
  emit SpcNotes, { events = [$46] }
  emit SpcEchoOn
  emit SpcNoteGateParameter, { value = $00 }
  emit SpcTremolo, { parameters = [$00, $08, $9D] }
  emit SpcADSRSustainRate, { value = $14 }
  emit SpcNotes, { events = [$AC, $C0] }
  emit SpcTremoloOff
  emit SpcEchoOff
  emit SpcReloadInstrumentADSR
  emit SpcLoopEnd
  emit SpcChannelEnd

SoundEffect_B2_Channel1:
  emit SpcOctave, { octave = $02 }
  emit SpcNotes, { events = [$D1] }
  emit SpcLoopStart, { count = $04 }
  emit SpcNotes, { events = [$2A, $2A, $D0] }
  emit SpcLoopEnd
  emit SpcChannelVolume, { volume = $B4 }
  emit SpcADSRSustainRate, { value = $18 }
  emit SpcNotes, { events = [$80] }
  emit SpcChannelEnd

SoundEffect_B2_Channel2:
  emit SpcNoiseOn
  emit SpcADSRAttack, { value = $0B }
  emit SpcLoopStart, { count = $04 }
  emit SpcNoiseClock, { rate = $16 }
  emit SpcNotes, { events = [$0C] }
  emit SpcNoiseClock, { rate = $18 }
  emit SpcNotes, { events = [$0C, $D0] }
  emit SpcLoopEnd
  emit SpcChannelVolume, { volume = $B4 }
  emit SpcNoiseClock, { rate = $14 }
  emit SpcADSRSustainRate, { value = $18 }
  emit SpcNotes, { events = [$80] }
  emit SpcChannelEnd

SoundEffect_B3_Channel1:
  emit SpcOctave, { octave = $06 }
  emit SpcVibrato, { parameters = [$00, $19, $FF] }
  emit SpcDelayedPitchParameter, { parameters = [$F0, $C0] }
  emit SpcNotes, { events = [$00, $B5] }
  emit SpcADSRSustainRate, { value = $11 }
  emit SpcNotes, { events = [$B6] }
  emit SpcChannelEnd

SoundEffect_B3_Channel2:
  emit SpcOctave, { octave = $06 }
  emit SpcEchoOn
  emit SpcPitchSlide, { parameters = [$44, $14] }
  emit SpcVibrato, { parameters = [$00, $19, $FF] }
  emit SpcDelayedPitchParameter, { parameters = [$F0, $B8] }
  emit SpcNotes, { events = [$A5, $B5] }
  emit SpcADSRSustainRate, { value = $11 }
  emit SpcNotes, { events = [$B6] }
  emit SpcChannelEnd

SoundEffect_B4_Channel1:
  emit SpcOctave, { octave = $07 }
  emit SpcADSRAttack, { value = $0A }
  emit SpcADSRSustainRate, { value = $15 }
  emit SpcLoopStart, { count = $07 }
  emit SpcDelayedPitchParameter, { parameters = [$0A, $B7] }
  emit SpcNotes, { events = [$09] }
  emit SpcLoopEnd
  emit SpcChannelEnd

SoundEffect_B4_Channel2:
  emit SpcOctave, { octave = $01 }
  emit SpcADSRAttack, { value = $1A }
  emit SpcLoopStart, { count = $07 }
  emit SpcNotes, { events = [$48, $D0, $CF] }
  emit SpcLoopEnd
  emit SpcChannelEnd

SoundEffect_B5_Channel1:
  emit SpcOctave, { octave = $07 }
  emit SpcADSRAttack, { value = $0A }
  emit SpcADSRSustainRate, { value = $15 }
  emit SpcLoopStart, { count = $0B }
  emit SpcDelayedPitchParameter, { parameters = [$0A, $B7] }
  emit SpcNotes, { events = [$09] }
  emit SpcLoopEnd
  emit SpcChannelEnd

SoundEffect_B5_Channel2:
  emit SpcOctave, { octave = $01 }
  emit SpcADSRAttack, { value = $1A }
  emit SpcLoopStart, { count = $0B }
  emit SpcNotes, { events = [$48, $D0, $CF] }
  emit SpcLoopEnd
  emit SpcChannelEnd

SoundEffect_B6_Channel1:
  emit SpcOctave, { octave = $07 }
  emit SpcADSRAttack, { value = $0A }
  emit SpcADSRSustainRate, { value = $15 }
  emit SpcLoopStart, { count = $18 }
  emit SpcDelayedPitchParameter, { parameters = [$0A, $B7] }
  emit SpcNotes, { events = [$09] }
  emit SpcLoopEnd
  emit SpcChannelEnd

SoundEffect_B6_Channel2:
  emit SpcOctave, { octave = $01 }
  emit SpcADSRAttack, { value = $1A }
  emit SpcLoopStart, { count = $18 }
  emit SpcNotes, { events = [$48, $D0, $CF] }
  emit SpcLoopEnd
  emit SpcChannelEnd

SoundEffect_B7_Channel1:
  emit SpcOctave, { octave = $02 }
  emit SpcPitchSlide, { parameters = [$0C, $C8] }
  emit SpcVibrato, { parameters = [$00, $00, $FF] }
  emit SpcNotes, { events = [$4B, $B8] }
  emit SpcADSRSustainRate, { value = $16 }
  emit SpcNotes, { events = [$B9] }
  emit SpcChannelEnd

SoundEffect_B7_Channel2:
  emit SpcOctave, { octave = $01 }
  emit SpcPitchSlide, { parameters = [$0C, $C8] }
  emit SpcVibrato, { parameters = [$00, $28, $FF] }
  emit SpcNotes, { events = [$00, $B8] }
  emit SpcADSRSustainRate, { value = $16 }
  emit SpcNotes, { events = [$B9] }
  emit SpcChannelEnd

SoundEffect_B8_Channel1:
  emit SpcNotes, { events = [$CE] }
  emit SpcNoteGateParameter, { value = $02 }

; SoundEffect_B8_Channel1 also reaches this entry.
SoundEffect_B8_Channel2:
  emit SpcChannelVolume, { volume = $A0 }
  emit SpcInstrument, { slot = $05 }
  emit SpcOctave, { octave = $07 }
  emit SpcVibrato, { parameters = [$00, $04, $89] }
  emit SpcADSRSustainRate, { value = $11 }
  emit SpcLoopStart, { count = $01 }
  emit SpcNotes, { events = [$90, $90] }
  emit SpcDelayedPitchParameter, { parameters = [$90, $03] }
  emit SpcNotes, { events = [$8A, $BE] }
  emit SpcLoopEnd
  emit SpcNotes, { events = [$BC] }
  emit SpcChannelEnd

SoundEffect_B9_Channel1:
  emit SpcInstrument, { slot = $02 }
  emit SpcOctave, { octave = $07 }
  emit SpcTremolo, { parameters = [$00, $18, $89] }
  emit SpcDelayedPitchParameter, { parameters = [$C0, $02] }
  emit SpcNotes, { events = [$4E] }
  emit SpcADSRSustainRate, { value = $14 }
  emit SpcNotes, { events = [$B9] }
  emit SpcChannelEnd

SoundEffect_B9_Channel2:
  emit SpcInstrument, { slot = $01 }
  emit SpcOctave, { octave = $07 }
  emit SpcTremolo, { parameters = [$00, $18, $89] }
  emit SpcNotes, { events = [$4E] }
  emit SpcADSRSustainRate, { value = $14 }
  emit SpcNotes, { events = [$B9] }
  emit SpcChannelEnd

SoundEffect_BA_Channel1:
  emit SpcInstrument, { slot = $0A }
  emit SpcOctave, { octave = $11 }
  emit SpcVibrato, { parameters = [$00, $0C, $E7] }
  emit SpcADSRSustainRate, { value = $14 }
  emit SpcDelayedPitchParameter, { parameters = [$30, $FA] }
  emit SpcNotes, { events = [$07] }
  emit SpcLoopStart, { count = $01 }
  emit SpcDelayedPitchParameter, { parameters = [$30, $FA] }
  emit SpcNotes, { events = [$09, $C1, $C2] }
  emit SpcLoopEnd
  emit SpcDelayedPitchParameter, { parameters = [$30, $FA] }
  emit SpcNotes, { events = [$05] }
  emit SpcChannelEnd

SoundEffect_BA_Channel2:
  emit SpcInstrument, { slot = $09 }
  emit SpcOctave, { octave = $0A }
  emit SpcVibrato, { parameters = [$00, $0C, $E7] }
  emit SpcNoteGateParameter, { value = $03 }
  emit SpcEchoOn
  emit SpcADSRSustainRate, { value = $14 }
  emit SpcDelayedPitchParameter, { parameters = [$30, $FA] }
  emit SpcNotes, { events = [$07] }
  emit SpcLoopStart, { count = $01 }
  emit SpcDelayedPitchParameter, { parameters = [$30, $FA] }
  emit SpcNotes, { events = [$09, $C1, $C2] }
  emit SpcLoopEnd
  emit SpcDelayedPitchParameter, { parameters = [$30, $FA] }
  emit SpcNotes, { events = [$05] }
  emit SpcChannelEnd

SoundEffect_BB_Channel1:
  emit SpcChannelVolume, { volume = $C8 }
  emit SpcOctave, { octave = $00 }
  emit SpcPitchSlide, { parameters = [$30, $50] }
  emit SpcDelayedPitchParameter, { parameters = [$0A, $10] }
  emit SpcNotes, { events = [$35] }
  emit SpcADSRSustainRate, { value = $15 }
  emit SpcNotes, { events = [$BB] }
  emit SpcChannelEnd

SoundEffect_BB_Channel2:
  emit SpcChannelVolume, { volume = $C8 }
  emit SpcOctave, { octave = $00 }
  emit SpcPitchSlide, { parameters = [$30, $B0] }
  emit SpcDelayedPitchParameter, { parameters = [$0C, $0C] }
  emit SpcNotes, { events = [$8F] }
  emit SpcADSRSustainRate, { value = $15 }
  emit SpcNotes, { events = [$BB] }
  emit SpcChannelEnd

SoundEffect_BC_Channel1:
  emit SpcInstrument, { slot = $03 }
  emit SpcOctave, { octave = $05 }
  emit SpcVibrato, { parameters = [$00, $00, $F1] }
  emit SpcNoteGateParameter, { value = $94 }
  emit SpcNotes, { events = [$0D] }
  emit SpcDelayedPitchParameter, { parameters = [$C0, $22] }
  emit SpcNotes, { events = [$BE] }
  emit SpcDelayedPitchParameter, { parameters = [$A4, $B8] }
  emit SpcADSRSustainRate, { value = $14 }
  emit SpcNotes, { events = [$BC] }
  emit SpcChannelEnd

SoundEffect_BC_Channel2:
  emit SpcInstrument, { slot = $03 }
  emit SpcOctave, { octave = $05 }
  emit SpcNoteGateParameter, { value = $94 }
  emit SpcEchoOn
  emit SpcVibrato, { parameters = [$00, $00, $F1] }
  emit SpcNotes, { events = [$0D] }
  emit SpcDelayedPitchParameter, { parameters = [$C0, $22] }
  emit SpcNotes, { events = [$BE] }
  emit SpcDelayedPitchParameter, { parameters = [$A4, $B8] }
  emit SpcADSRSustainRate, { value = $14 }
  emit SpcNotes, { events = [$BC] }
  emit SpcChannelEnd

SoundEffect_BD_Channel1:
  emit SpcChannelVolume, { volume = $8C }
  emit SpcOctave, { octave = $00 }
  emit SpcPitchSlide, { parameters = [$30, $50] }
  emit SpcLoopStart, { count = $0A }
  emit SpcDelayedPitchParameter, { parameters = [$0A, $10] }
  emit SpcNotes, { events = [$36] }
  emit SpcLoopEnd
  emit SpcADSRSustainRate, { value = $15 }
  emit SpcNotes, { events = [$BB] }
  emit SpcChannelEnd

SoundEffect_BD_Channel2:
  emit SpcChannelVolume, { volume = $8C }
  emit SpcOctave, { octave = $00 }
  emit SpcPitchSlide, { parameters = [$30, $B0] }
  emit SpcLoopStart, { count = $0A }
  emit SpcDelayedPitchParameter, { parameters = [$0C, $0C] }
  emit SpcNotes, { events = [$90] }
  emit SpcLoopEnd
  emit SpcADSRSustainRate, { value = $15 }
  emit SpcNotes, { events = [$BB] }
  emit SpcChannelEnd

SoundEffect_BE_Channel1:
  emit SpcNoteGateParameter, { value = $04 }

; SoundEffect_BE_Channel1 also reaches this entry.
SoundEffect_BE_Channel2:
  emit SpcChannelVolume, { volume = $A0 }
  emit SpcInstrument, { slot = $00 }
  emit SpcOctave, { octave = $03 }
  emit SpcVibrato, { parameters = [$00, $08, $BF] }
  emit SpcDelayedPitchParameter, { parameters = [$30, $1C] }
  emit SpcNotes, { events = [$0C] }
  emit SpcADSRAttack, { value = $06 }
  emit SpcDelayedPitchParameter, { parameters = [$40, $C4] }
  emit SpcADSRSustainRate, { value = $15 }
  emit SpcNotes, { events = [$6B] }
  emit SpcChannelEnd

SoundEffect_BF_Channel1:
  emit SpcChannelVolume, { volume = $A0 }
  emit SpcInstrument, { slot = $05 }
  emit SpcOctave, { octave = $06 }
  emit SpcADSRAttack, { value = $08 }
  emit SpcVibrato, { parameters = [$00, $0C, $B8] }
  emit SpcDelayedPitchParameter, { parameters = [$28, $38] }
  emit SpcNotes, { events = [$70] }
  emit SpcChannelEnd

SoundEffect_C0_Channel1:
  emit SpcChannelVolume, { volume = $8C }
  emit SpcInstrument, { slot = $06 }
  emit SpcOctave, { octave = $07 }
  emit SpcDelayedPitchParameter, { parameters = [$08, $05] }
  emit SpcNotes, { events = [$57] }
  emit SpcDelayedPitchParameter, { parameters = [$0C, $05] }
  emit SpcADSRSustainRate, { value = $14 }
  emit SpcNotes, { events = [$4F] }
  emit SpcChannelEnd

SoundEffect_C0_Channel2:
  emit SpcChannelVolume, { volume = $8C }
  emit SpcInstrument, { slot = $06 }
  emit SpcOctave, { octave = $07 }
  emit SpcEchoOn
  emit SpcNoteGateParameter, { value = $0C }
  emit SpcDelayedPitchParameter, { parameters = [$08, $05] }
  emit SpcNotes, { events = [$57] }
  emit SpcDelayedPitchParameter, { parameters = [$0C, $05] }
  emit SpcADSRSustainRate, { value = $14 }
  emit SpcNotes, { events = [$4F] }
  emit SpcChannelEnd

SoundEffect_C1_Channel1:
  emit SpcChannelVolume, { volume = $8C }
  emit SpcInstrument, { slot = $00 }
  emit SpcOctave, { octave = $15 }
  emit SpcVibrato, { parameters = [$00, $00, $BF] }
  emit SpcDelayedPitchParameter, { parameters = [$10, $48] }
  emit SpcADSRSustainRate, { value = $14 }
  emit SpcNotes, { events = [$05] }
  emit SpcVibrato, { parameters = [$00, $04, $89] }
  emit SpcChannelVolume, { volume = $F0 }
  emit SpcInstrument, { slot = $05 }
  emit SpcOctave, { octave = $21 }
  emit SpcNotes, { events = [$75, $75] }
  emit SpcADSRSustainRate, { value = $14 }
  emit SpcNotes, { events = [$6C] }
  emit SpcChannelEnd

SoundEffect_C1_Channel2:
  emit SpcChannelVolume, { volume = $8C }
  emit SpcInstrument, { slot = $00 }
  emit SpcOctave, { octave = $15 }
  emit SpcNoteGateParameter, { value = $04 }
  emit SpcVibrato, { parameters = [$00, $00, $BF] }
  emit SpcDelayedPitchParameter, { parameters = [$10, $48] }
  emit SpcADSRSustainRate, { value = $14 }
  emit SpcNotes, { events = [$05] }
  emit SpcVibrato, { parameters = [$00, $04, $89] }
  emit SpcChannelVolume, { volume = $F0 }
  emit SpcInstrument, { slot = $05 }
  emit SpcOctave, { octave = $12 }
  emit SpcNotes, { events = [$75, $75] }
  emit SpcADSRSustainRate, { value = $14 }
  emit SpcNotes, { events = [$6C] }
  emit SpcChannelEnd

SoundEffect_C2_Channel1:
  emit SpcNotes, { events = [$D1] }

; SoundEffect_C2_Channel1 also reaches this entry.
SoundEffect_C2_Channel2:
  emit SpcChannelVolume, { volume = $8C }
  emit SpcInstrument, { slot = $05 }
  emit SpcOctave, { octave = $07 }
  emit SpcVibrato, { parameters = [$00, $04, $89] }
  emit SpcLoopStart, { count = $03 }
  emit SpcLoopStart, { count = $02 }
  emit SpcNotes, { events = [$65] }
  emit SpcLoopEnd
  emit SpcNotes, { events = [$95, $A4] }
  emit SpcADSRSustainRate, { value = $15 }
  emit SpcNotes, { events = [$AF] }
  emit SpcLoopEnd
  emit SpcNotes, { events = [$B9] }
  emit SpcChannelEnd

SoundEffect_C3_Channel1:
  emit SpcInstrument, { slot = $05 }
  emit SpcPitchModulationOn
  emit SpcNoiseOn
  emit SpcLoopStart, { count = $01 }
  emit SpcNoiseClock, { rate = $12 }
  emit SpcNotes, { events = [$0C] }
  emit SpcNoiseClock, { rate = $1A }
  emit SpcNotes, { events = [$09] }
  emit SpcNoiseClock, { rate = $0F }
  emit SpcNotes, { events = [$0A] }
  emit SpcLoopEnd
  emit SpcNoiseClock, { rate = $10 }
  emit SpcADSRAttack, { value = $08 }
  emit SpcADSRSustainRate, { value = $10 }
  emit SpcNotes, { events = [$00] }
  emit SpcChannelEnd

SoundEffect_C3_Channel2:
  emit SpcInstrument, { slot = $04 }
  emit SpcOctave, { octave = $02 }
  emit SpcPitchModulationOn
  emit SpcLoopStart, { count = $01 }
  emit SpcNotes, { events = [$0C, $09, $0A] }
  emit SpcLoopEnd
  emit SpcADSRAttack, { value = $08 }
  emit SpcADSRSustainRate, { value = $10 }
  emit SpcNotes, { events = [$00] }
  emit SpcChannelEnd

SoundEffect_C4_Channel1:
  emit SpcInstrument, { slot = $04 }
  emit SpcOctave, { octave = $02 }
  emit SpcPitchModulationOn
  emit SpcLoopStart, { count = $02 }
  emit SpcNotes, { events = [$0C, $09, $0A] }
  emit SpcLoopEnd
  emit SpcADSRAttack, { value = $08 }
  emit SpcADSRSustainRate, { value = $10 }
  emit SpcNotes, { events = [$00] }
  emit SpcChannelEnd

SoundEffect_C4_Channel2:
  emit SpcInstrument, { slot = $05 }
  emit SpcPitchModulationOn
  emit SpcNoiseOn
  emit SpcLoopStart, { count = $02 }
  emit SpcNoiseClock, { rate = $12 }
  emit SpcNotes, { events = [$0C] }
  emit SpcNoiseClock, { rate = $1A }
  emit SpcNotes, { events = [$09] }
  emit SpcNoiseClock, { rate = $0F }
  emit SpcNotes, { events = [$0A] }
  emit SpcLoopEnd
  emit SpcNoiseClock, { rate = $10 }
  emit SpcADSRAttack, { value = $08 }
  emit SpcADSRSustainRate, { value = $10 }
  emit SpcNotes, { events = [$00] }
  emit SpcChannelEnd

SoundEffect_C5_Channel1:
  emit SpcChannelVolume, { volume = $A0 }
  emit SpcInstrument, { slot = $0A }
  emit SpcOctave, { octave = $2B }
  emit SpcVibrato, { parameters = [$00, $04, $FF] }
  emit SpcLoopStart, { count = $05 }
  emit SpcDelayedPitchParameter, { parameters = [$14, $2E] }
  emit SpcNotes, { events = [$0B, $CF] }
  emit SpcDelayedPitchParameter, { parameters = [$14, $32] }
  emit SpcNotes, { events = [$57, $CD] }
  emit SpcLoopEnd
  emit SpcChannelEnd

SoundEffect_C5_Channel2:
  emit SpcChannelVolume, { volume = $A0 }
  emit SpcOctave, { octave = $15 }
  emit SpcVibrato, { parameters = [$00, $04, $FF] }
  emit SpcNotes, { events = [$CE] }
  emit SpcLoopStart, { count = $05 }
  emit SpcDelayedPitchParameter, { parameters = [$14, $36] }
  emit SpcNotes, { events = [$0B, $CF] }
  emit SpcDelayedPitchParameter, { parameters = [$14, $38] }
  emit SpcNotes, { events = [$57, $CD] }
  emit SpcLoopEnd
  emit SpcChannelEnd

SoundEffect_C6_Channel1:
  emit SpcNoiseOn
  emit SpcLoopStart, { count = $04 }
  emit SpcNoiseClock, { rate = $13 }
  emit SpcADSRSustainRate, { value = $12 }
  emit SpcNotes, { events = [$0C] }
  emit SpcNoiseClock, { rate = $16 }
  emit SpcNotes, { events = [$09] }
  emit SpcLoopEnd
  emit SpcNotes, { events = [$B7] }
  emit SpcChannelEnd

SoundEffect_C6_Channel2:
  emit SpcChannelVolume, { volume = $A0 }
  emit SpcOctave, { octave = $03 }
  emit SpcADSRSustainRate, { value = $12 }
  emit SpcVibrato, { parameters = [$00, $04, $F4] }
  emit SpcEchoOn
  emit SpcLoopStart, { count = $04 }
  emit SpcNotes, { events = [$39, $09] }
  emit SpcLoopEnd
  emit SpcNotes, { events = [$B7] }
  emit SpcChannelEnd

SoundEffect_C7_Channel1:
  emit SpcChannelVolume, { volume = $FF }
  emit SpcInstrument, { slot = $08 }
  emit SpcOctave, { octave = $07 }
  emit SpcADSRAttack, { value = $07 }
  emit SpcLoopStart, { count = $01 }
  emit SpcLoopStart, { count = $01 }
  emit SpcLoopStart, { count = $02 }
  emit SpcNotes, { events = [$CE] }
  emit SpcDelayedPitchParameter, { parameters = [$04, $0C] }
  emit SpcNotes, { events = [$0C] }
  emit SpcLoopEnd
  emit SpcDelayedPitchParameter, { parameters = [$04, $0C] }
  emit SpcNotes, { events = [$0C, $CE] }
  emit SpcLoopEnd
  emit SpcDelayedPitchParameter, { parameters = [$04, $0C] }
  emit SpcNotes, { events = [$0C] }
  emit SpcLoopEnd
  emit SpcChannelEnd

SoundEffect_C7_Channel2:
  emit SpcChannelVolume, { volume = $FF }
  emit SpcOctave, { octave = $0A }
  emit SpcADSRAttack, { value = $08 }
  emit SpcNotes, { events = [$D1] }
  emit SpcLoopStart, { count = $01 }
  emit SpcLoopStart, { count = $01 }
  emit SpcLoopStart, { count = $02 }
  emit SpcNotes, { events = [$CE] }
  emit SpcDelayedPitchParameter, { parameters = [$04, $0C] }
  emit SpcNotes, { events = [$2A] }
  emit SpcLoopEnd
  emit SpcDelayedPitchParameter, { parameters = [$04, $0C] }
  emit SpcNotes, { events = [$2A, $CE] }
  emit SpcLoopEnd
  emit SpcDelayedPitchParameter, { parameters = [$04, $0C] }
  emit SpcNotes, { events = [$2A] }
  emit SpcLoopEnd
  emit SpcChannelEnd

SoundEffect_C8_Channel1:
  emit SpcChannelVolume, { volume = $A0 }
  emit SpcOctave, { octave = $06 }
  emit SpcTremolo, { parameters = [$00, $04, $9D] }
  emit SpcNotes, { events = [$CC] }
  emit SpcADSRAttack, { value = $08 }
  emit SpcADSRSustainRate, { value = $12 }
  emit SpcNotes, { events = [$02] }
  emit SpcChannelEnd

SoundEffect_C8_Channel2:
  emit SpcChannelVolume, { volume = $A0 }
  emit SpcOctave, { octave = $06 }
  emit SpcEchoOn
  emit SpcTremolo, { parameters = [$00, $04, $9D] }
  emit SpcNotes, { events = [$CC] }
  emit SpcADSRSustainRate, { value = $16 }
  emit SpcLoopStart, { count = $0A }
  emit SpcNotes, { events = [$0D] }
  emit SpcLoopEnd
  emit SpcChannelEnd

SoundEffect_C9_Channel1:
  emit SpcInstrument, { slot = $08 }
  emit SpcOctave, { octave = $03 }
  emit SpcLoopStart, { count = $02 }
  emit SpcLoopStart, { count = $0E }
  emit SpcTransposeAdd, { semitones = $02 }
  emit SpcNotes, { events = [$0E] }
  emit SpcLoopEnd
  emit SpcNotes, { events = [$C9] }
  emit SpcTranspose, { semitones = $00 }
  emit SpcLoopEnd
  emit SpcChannelEnd

SoundEffect_C9_Channel2:
  emit SpcOctave, { octave = $04 }
  emit SpcLoopStart, { count = $02 }
  emit SpcLoopStart, { count = $0E }
  emit SpcTransposeAdd, { semitones = $02 }
  emit SpcNotes, { events = [$0E] }
  emit SpcLoopEnd
  emit SpcNotes, { events = [$C9] }
  emit SpcTranspose, { semitones = $00 }
  emit SpcLoopEnd
  emit SpcChannelEnd

SoundEffect_CA_Channel1:
  emit SpcInstrument, { slot = $08 }
  emit SpcOctave, { octave = $03 }
  emit SpcLoopStart, { count = $03 }
  emit SpcLoopStart, { count = $0E }
  emit SpcTransposeAdd, { semitones = $02 }
  emit SpcNotes, { events = [$0E] }
  emit SpcLoopEnd
  emit SpcNotes, { events = [$CE] }
  emit SpcTranspose, { semitones = $00 }
  emit SpcLoopEnd
  emit SpcChannelEnd

SoundEffect_CA_Channel2:
  emit SpcOctave, { octave = $04 }
  emit SpcLoopStart, { count = $03 }
  emit SpcLoopStart, { count = $0E }
  emit SpcTransposeAdd, { semitones = $02 }
  emit SpcNotes, { events = [$0E] }
  emit SpcLoopEnd
  emit SpcNotes, { events = [$CE] }
  emit SpcTranspose, { semitones = $00 }
  emit SpcLoopEnd
  emit SpcChannelEnd

SoundEffect_CB_Channel1:
  emit SpcChannelVolume, { volume = $A8 }
  emit SpcOctave, { octave = $02 }
  emit SpcADSRSustainRate, { value = $18 }
  emit SpcNotes, { events = [$80] }
  emit SpcChannelEnd

SoundEffect_CB_Channel2:
  emit SpcChannelVolume, { volume = $A8 }
  emit SpcADSRAttack, { value = $0B }
  emit SpcADSRSustainRate, { value = $18 }
  emit SpcNoiseOn
  emit SpcNoiseClock, { rate = $14 }
  emit SpcNotes, { events = [$80] }
  emit SpcNoiseClock, { rate = $1E }
  emit SpcChannelEnd

SoundEffect_CC_Channel1:
  emit SpcChannelVolume, { volume = $80 }
  emit SpcOctave, { octave = $05 }
  emit SpcLoopStart, { count = $03 }
  emit SpcADSRAttack, { value = $08 }
  emit SpcADSRSustainRate, { value = $16 }
  emit SpcDelayedPitchParameter, { parameters = [$60, $DC] }
  emit SpcNotes, { events = [$06] }
  emit SpcReloadInstrumentADSR
  emit SpcLoopEnd
  emit SpcChannelEnd

SoundEffect_CC_Channel2:
  emit SpcChannelVolume, { volume = $80 }
  emit SpcInstrument, { slot = $09 }
  emit SpcOctave, { octave = $07 }
  emit SpcNotes, { events = [$D1] }
  emit SpcLoopStart, { count = $03 }
  emit SpcADSRAttack, { value = $08 }
  emit SpcADSRSustainRate, { value = $16 }
  emit SpcDelayedPitchParameter, { parameters = [$60, $DC] }
  emit SpcNotes, { events = [$06] }
  emit SpcReloadInstrumentADSR
  emit SpcLoopEnd
  emit SpcChannelEnd

SoundEffect_CD_Channel1:
  emit SpcChannelVolume, { volume = $80 }
  emit SpcOctave, { octave = $05 }
  emit SpcLoopStart, { count = $02 }
  emit SpcADSRAttack, { value = $08 }
  emit SpcADSRSustainRate, { value = $16 }
  emit SpcDelayedPitchParameter, { parameters = [$60, $DC] }
  emit SpcNotes, { events = [$07] }
  emit SpcReloadInstrumentADSR
  emit SpcLoopEnd
  emit SpcChannelEnd

SoundEffect_CD_Channel2:
  emit SpcChannelVolume, { volume = $80 }
  emit SpcInstrument, { slot = $09 }
  emit SpcOctave, { octave = $07 }
  emit SpcNotes, { events = [$D1] }
  emit SpcLoopStart, { count = $02 }
  emit SpcADSRAttack, { value = $08 }
  emit SpcADSRSustainRate, { value = $16 }
  emit SpcDelayedPitchParameter, { parameters = [$60, $DC] }
  emit SpcNotes, { events = [$07] }
  emit SpcReloadInstrumentADSR
  emit SpcLoopEnd
  emit SpcChannelEnd

SoundEffect_CE_Channel1:
  emit SpcNoteGateParameter, { value = $04 }
  emit SpcNotes, { events = [$D0] }

; SoundEffect_CE_Channel1 also reaches this entry.
SoundEffect_CE_Channel2:
  emit SpcChannelVolume, { volume = $82 }
  emit SpcInstrument, { slot = $05 }
  emit SpcOctave, { octave = $06 }
  emit SpcVibrato, { parameters = [$00, $06, $89] }
  emit SpcNotes, { events = [$2A, $39, $48, $57, $66, $75] }
  emit SpcADSRSustainRate, { value = $12 }
  emit SpcNotes, { events = [$A7] }
  emit SpcChannelEnd

SoundEffect_CF_Channel1:
  emit SpcNotes, { events = [$D0] }
  emit SpcNoteGateParameter, { value = $01 }

; SoundEffect_CF_Channel1 also reaches this entry.
SoundEffect_CF_Channel2:
  emit SpcChannelVolume, { volume = $82 }
  emit SpcInstrument, { slot = $05 }
  emit SpcOctave, { octave = $05 }
  emit SpcTransposeAdd, { semitones = $06 }
  emit SpcVibrato, { parameters = [$00, $0C, $C9] }
  emit SpcNotes, { events = [$A0, $CE, $A1, $93, $75, $57] }
  emit SpcADSRSustainRate, { value = $12 }
  emit SpcNotes, { events = [$6B] }
  emit SpcChannelEnd

SoundEffect_D0_Channel1:
  emit SpcInstrument, { slot = $03 }
  emit SpcOctave, { octave = $08 }
  emit SpcVibrato, { parameters = [$00, $00, $FF] }
  emit SpcDelayedPitchParameter, { parameters = [$18, $F0] }
  emit SpcNotes, { events = [$08, $75] }
  emit SpcDelayedPitchParameter, { parameters = [$0C, $0C] }
  emit SpcNotes, { events = [$A0] }
  emit SpcChannelEnd

SoundEffect_D0_Channel2:
  emit SpcInstrument, { slot = $05 }
  emit SpcOctave, { octave = $07 }
  emit SpcDelayedPitchParameter, { parameters = [$18, $F0] }
  emit SpcNotes, { events = [$08] }
  emit SpcOctaveDecrement
  emit SpcDelayedPitchParameter, { parameters = [$0C, $31] }
  emit SpcNotes, { events = [$A0] }
  emit SpcChannelEnd

SoundEffect_D1_Channel1:
  emit SpcOctave, { octave = $05 }
  emit SpcLoopStart, { count = $0E }
  emit SpcDelayedPitchParameter, { parameters = [$18, $C8] }
  emit SpcNotes, { events = [$AD] }
  emit SpcLoopEnd
  emit SpcChannelEnd

SoundEffect_D1_Channel2:
  emit SpcChannelVolume, { volume = $A0 }
  emit SpcInstrument, { slot = $03 }
  emit SpcOctave, { octave = $05 }
  emit SpcNotes, { events = [$CF] }
  emit SpcLoopStart, { count = $15 }
  emit SpcDelayedPitchParameter, { parameters = [$18, $C8] }
  emit SpcNotes, { events = [$09] }
  emit SpcLoopEnd
  emit SpcChannelEnd

SoundEffect_D2_Channel1:
  emit SpcChannelVolume, { volume = $78 }
  emit SpcOctave, { octave = $04 }
  emit SpcADSRAttack, { value = $02 }
  emit SpcNotes, { events = [$00, $BA] }
  emit SpcADSRSustainRate, { value = $13 }
  emit SpcNotes, { events = [$B8] }
  emit SpcChannelEnd

SoundEffect_D2_Channel2:
  emit SpcChannelVolume, { volume = $78 }
  emit SpcOctave, { octave = $04 }
  emit SpcADSRAttack, { value = $02 }
  emit SpcEchoOn
  emit SpcNotes, { events = [$00, $BA] }
  emit SpcADSRSustainRate, { value = $13 }
  emit SpcNotes, { events = [$B8] }
  emit SpcChannelEnd

SoundEffect_D3_Channel1:
  emit SpcNoteGateParameter, { value = $04 }
  emit SpcNotes, { events = [$CD] }

; SoundEffect_D3_Channel1 also reaches this entry.
SoundEffect_D3_Channel2:
  emit SpcChannelVolume, { volume = $A0 }
  emit SpcInstrument, { slot = $05 }
  emit SpcOctave, { octave = $06 }
  emit SpcVolumeRamp, { ticks = $78, target_volume = $00 }
  emit SpcLoopStart, { count = $09 }
  emit SpcNotes, { events = [$48, $93] }
  emit SpcLoopEnd
  emit SpcChannelEnd

SoundEffect_D4_Channel1:
  emit SpcNoteGateParameter, { value = $04 }
  emit SpcNotes, { events = [$CF] }

; SoundEffect_D4_Channel1 also reaches this entry.
SoundEffect_D4_Channel2:
  emit SpcChannelVolume, { volume = $8C }
  emit SpcInstrument, { slot = $03 }
  emit SpcOctave, { octave = $07 }
  emit SpcADSRAttack, { value = $0C }
  emit SpcVolumeRamp, { ticks = $80, target_volume = $00 }
  emit SpcLoopStart, { count = $03 }
  emit SpcNotes, { events = [$48, $57, $75, $93, $CF] }
  emit SpcLoopEnd
  emit SpcChannelEnd

SoundEffect_D5_Channel1:
  emit SpcOctave, { octave = $02 }
  emit SpcPitchSlide, { parameters = [$18, $64] }
  emit SpcNotes, { events = [$A6] }
  emit SpcADSRSustainRate, { value = $16 }
  emit SpcNotes, { events = [$B9] }
  emit SpcChannelEnd

SoundEffect_D5_Channel2:
  emit SpcOctave, { octave = $03 }
  emit SpcPitchSlide, { parameters = [$18, $96] }
  emit SpcNotes, { events = [$3D] }
  emit SpcADSRSustainRate, { value = $16 }
  emit SpcNotes, { events = [$B9] }
  emit SpcChannelEnd

SoundEffect_D6_Channel1:
  emit SpcInstrument, { slot = $03 }
  emit SpcOctave, { octave = $0A }
  emit SpcADSRAttack, { value = $0A }
  emit SpcPitchModulationOn
  emit SpcVibrato, { parameters = [$0C, $03, $F6] }
  emit SpcDelayedPitchParameter, { parameters = [$30, $F0] }
  emit SpcNotes, { events = [$44] }
  emit SpcOctave, { octave = $05 }
  emit SpcDelayedPitchParameter, { parameters = [$48, $23] }
  emit SpcNotes, { events = [$32] }
  emit SpcDelayedPitchParameter, { parameters = [$2C, $DC] }
  emit SpcADSRSustainRate, { value = $14 }
  emit SpcNotes, { events = [$B8] }
  emit SpcChannelEnd

SoundEffect_D6_Channel2:
  emit SpcInstrument, { slot = $03 }
  emit SpcOctave, { octave = $0A }
  emit SpcADSRAttack, { value = $0A }
  emit SpcPitchModulationOn
  emit SpcEchoOn
  emit SpcNotes, { events = [$D1] }
  emit SpcVibrato, { parameters = [$10, $01, $FF] }
  emit SpcDelayedPitchParameter, { parameters = [$30, $F0] }
  emit SpcNotes, { events = [$44] }
  emit SpcOctave, { octave = $05 }
  emit SpcDelayedPitchParameter, { parameters = [$48, $24] }
  emit SpcNotes, { events = [$32] }
  emit SpcDelayedPitchParameter, { parameters = [$2C, $DC] }
  emit SpcADSRSustainRate, { value = $14 }
  emit SpcNotes, { events = [$B8] }
  emit SpcChannelEnd

SoundEffect_D7_Channel1:
  emit SpcChannelVolume, { volume = $78 }
  emit SpcOctave, { octave = $07 }
  emit SpcADSRAttack, { value = $06 }
  emit SpcNotes, { events = [$7E] }
  emit SpcVibrato, { parameters = [$00, $01, $FF] }
  emit SpcTremolo, { parameters = [$00, $02, $DD] }
  emit SpcPitchSlide, { parameters = [$08, $32] }
  emit SpcADSRAttack, { value = $08 }
  emit SpcADSRSustainRate, { value = $14 }
  emit SpcNotes, { events = [$7C] }
  emit SpcChannelEnd

SoundEffect_D7_Channel2:
  emit SpcChannelVolume, { volume = $78 }
  emit SpcNoiseOn
  emit SpcNoiseClock, { rate = $1F }
  emit SpcADSRAttack, { value = $06 }
  emit SpcNotes, { events = [$42] }
  emit SpcPitchSlide, { parameters = [$18, $C8] }
  emit SpcTremolo, { parameters = [$00, $06, $D9] }
  emit SpcADSRAttack, { value = $08 }
  emit SpcADSRSustainRate, { value = $14 }
  emit SpcNotes, { events = [$40] }
  emit SpcChannelEnd

SoundEffect_D8_Channel1:
  emit SpcChannelVolume, { volume = $A8 }
  emit SpcInstrument, { slot = $05 }
  emit SpcOctave, { octave = $06 }
  emit SpcTranspose, { semitones = $03 }
  emit SpcVibrato, { parameters = [$00, $0C, $89] }
  emit SpcNotes, { events = [$66, $75, $93, $A2] }
  emit SpcDelayedPitchParameter, { parameters = [$08, $24] }
  emit SpcADSRSustainRate, { value = $12 }
  emit SpcNotes, { events = [$A7] }
  emit SpcChannelEnd

SoundEffect_D8_Channel2:
  emit SpcChannelVolume, { volume = $A8 }
  emit SpcInstrument, { slot = $05 }
  emit SpcOctave, { octave = $07 }
  emit SpcVibrato, { parameters = [$00, $0C, $89] }
  emit SpcNotes, { events = [$66, $75, $84, $93] }
  emit SpcADSRSustainRate, { value = $12 }
  emit SpcNotes, { events = [$98] }
  emit SpcChannelEnd

SoundEffect_D9_Channel1:
  emit SpcChannelVolume, { volume = $8C }
  emit SpcInstrument, { slot = $00 }
  emit SpcOctave, { octave = $06 }
  emit SpcVibrato, { parameters = [$00, $04, $89] }
  emit SpcADSRSustainRate, { value = $16 }
  emit SpcNotes, { events = [$32] }
  emit SpcChannelEnd

SoundEffect_D9_Channel2:
  emit SpcChannelVolume, { volume = $8C }
  emit SpcInstrument, { slot = $01 }
  emit SpcOctave, { octave = $06 }
  emit SpcEchoOn
  emit SpcVibrato, { parameters = [$00, $04, $89] }
  emit SpcNoteGateParameter, { value = $98 }
  emit SpcADSRSustainRate, { value = $16 }
  emit SpcNotes, { events = [$50] }
  emit SpcChannelEnd

SoundEffect_DA_Channel1:
  emit SpcChannelVolume, { volume = $B4 }
  emit SpcInstrument, { slot = $03 }
  emit SpcOctave, { octave = $05 }
  emit SpcNoteGateParameter, { value = $CC }
  emit SpcNotes, { events = [$CF] }
  emit SpcVibrato, { parameters = [$00, $00, $FB] }
  emit SpcADSRAttack, { value = $08 }
  emit SpcNotes, { events = [$45] }
  emit SpcDelayedPitchParameter, { parameters = [$28, $05] }
  emit SpcNotes, { events = [$44] }
  emit SpcADSRSustainRate, { value = $12 }
  emit SpcDelayedPitchParameter, { parameters = [$28, $FD] }
  emit SpcNotes, { events = [$B6] }
  emit SpcChannelEnd

SoundEffect_DA_Channel2:
  emit SpcChannelVolume, { volume = $B4 }
  emit SpcInstrument, { slot = $03 }
  emit SpcOctave, { octave = $05 }
  emit SpcNoteGateParameter, { value = $CC }
  emit SpcEchoOn
  emit SpcVibrato, { parameters = [$00, $00, $F1] }
  emit SpcADSRAttack, { value = $08 }
  emit SpcNotes, { events = [$45] }
  emit SpcDelayedPitchParameter, { parameters = [$28, $05] }
  emit SpcNotes, { events = [$44] }
  emit SpcADSRSustainRate, { value = $12 }
  emit SpcDelayedPitchParameter, { parameters = [$28, $FD] }
  emit SpcNotes, { events = [$B6] }
  emit SpcChannelEnd

SoundEffect_DB_Channel1:
  emit SpcChannelVolume, { volume = $78 }
  emit SpcInstrument, { slot = $05 }
  emit SpcOctave, { octave = $05 }
  emit SpcLoopStart, { count = $3C }
  emit SpcDelayedPitchParameter, { parameters = [$10, $30] }
  emit SpcNotes, { events = [$0C] }
  emit SpcDelayedPitchParameter, { parameters = [$0C, $C8] }
  emit SpcNotes, { events = [$94, $CE] }
  emit SpcLoopEnd
  emit SpcVolumeRamp, { ticks = $FF, target_volume = $00 }
  emit SpcLoopStart, { count = $0D }
  emit SpcDelayedPitchParameter, { parameters = [$10, $30] }
  emit SpcNotes, { events = [$0C] }
  emit SpcDelayedPitchParameter, { parameters = [$0C, $C8] }
  emit SpcNotes, { events = [$94, $CE] }
  emit SpcLoopEnd
  emit SpcChannelEnd

SoundEffect_DB_Channel2:
  emit SpcChannelVolume, { volume = $78 }
  emit SpcInstrument, { slot = $06 }
  emit SpcNotes, { events = [$CF] }
  emit SpcLoopStart, { count = $3C }
  emit SpcOctave, { octave = $04 }
  emit SpcDelayedPitchParameter, { parameters = [$10, $30] }
  emit SpcNotes, { events = [$84] }
  emit SpcOctaveIncrement
  emit SpcDelayedPitchParameter, { parameters = [$0C, $C8] }
  emit SpcNotes, { events = [$58, $CE] }
  emit SpcLoopEnd
  emit SpcVolumeRamp, { ticks = $FF, target_volume = $00 }
  emit SpcLoopStart, { count = $0D }
  emit SpcOctave, { octave = $04 }
  emit SpcDelayedPitchParameter, { parameters = [$10, $30] }
  emit SpcNotes, { events = [$84] }
  emit SpcOctaveIncrement
  emit SpcDelayedPitchParameter, { parameters = [$0C, $C8] }
  emit SpcNotes, { events = [$58, $CE] }
  emit SpcLoopEnd
  emit SpcChannelEnd

; No decoded channel reaches these trailing bytes.
  db $FF, $FF, $FF

base off
