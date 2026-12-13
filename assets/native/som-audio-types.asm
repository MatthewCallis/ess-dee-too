; Square SPC song headers store low-word pointers in the ROM sequence coordinate system.
; The driver relocates them to ARAM. The exclusive end also marks a disabled voice.
dataType SpcSongHeader
  .payload_bytes: dw
  .pointer_origin: dw
  .channel_starts: dw[8]
  .channel_end: dw
endDataType

; Bytes $00..$D1 select pitch, tie or rest by division by 15. The remainder indexes the tick table.
dataType SpcNotes
  .events: db[] max 255
endDataType

dataType SpcChannelVolume
  .opcode: db = $D2
  .volume: db
endDataType

; Ramp the channel volume over this many sequencer ticks. A zero count sets it immediately.
dataType SpcVolumeRamp
  .opcode: db = $D3
  .ticks: db
  .target_volume: db
endDataType

dataType SpcPan
  .opcode: db = $D4
  .pan: db
endDataType

dataType SpcPanRamp
  .opcode: db = $D5
  .parameters: db[2]
endDataType

dataType SpcDelayedPitchParameter
  .opcode: db = $D6
  .parameters: db[2]
endDataType

dataType SpcVibrato
  .opcode: db = $D7
  .parameters: db[3]
endDataType

dataType SpcVibratoOff
  .opcode: db = $D8
endDataType

dataType SpcTremolo
  .opcode: db = $D9
  .parameters: db[3]
endDataType

dataType SpcTremoloOff
  .opcode: db = $DA
endDataType

dataType SpcPitchSlide
  .opcode: db = $DB
  .parameters: db[2]
endDataType

dataType SpcPitchSlideOff
  .opcode: db = $DC
endDataType

; Only the low five bits select the DSP noise clock rate for the music or sound-effect voices.
dataType SpcNoiseClock
  .opcode: db = $DD
  .rate: db
endDataType

dataType SpcNoiseOn
  .opcode: db = $DE
endDataType

dataType SpcNoiseOff
  .opcode: db = $DF
endDataType

dataType SpcEchoOn
  .opcode: db = $E0
endDataType

dataType SpcEchoOff
  .opcode: db = $E1
endDataType

dataType SpcPitchModulationOn
  .opcode: db = $E2
endDataType

dataType SpcPitchModulationOff
  .opcode: db = $E3
endDataType

dataType SpcOctave
  .opcode: db = $E4
  .octave: db
endDataType

dataType SpcOctaveIncrement
  .opcode: db = $E5
endDataType

dataType SpcOctaveDecrement
  .opcode: db = $E6
endDataType

dataType SpcTranspose
  .opcode: db = $E7
  .semitones: db
endDataType

dataType SpcTransposeAdd
  .opcode: db = $E8
  .semitones: db
endDataType

dataType SpcNoteGateParameter
  .opcode: db = $E9
  .value: db
endDataType

dataType SpcInstrument
  .opcode: db = $EA
  .slot: db
endDataType

dataType SpcADSRAttack
  .opcode: db = $EB
  .value: db
endDataType

dataType SpcADSRDecay
  .opcode: db = $EC
  .value: db
endDataType

dataType SpcADSRSustainLevel
  .opcode: db = $ED
  .value: db
endDataType

dataType SpcADSRSustainRate
  .opcode: db = $EE
  .value: db
endDataType

dataType SpcReloadInstrumentADSR
  .opcode: db = $EF
endDataType

dataType SpcLoopStart
  .opcode: db = $F0
  .count: db
endDataType

dataType SpcLoopEnd
  .opcode: db = $F1
endDataType

dataType SpcChannelEnd
  .opcode: db = $F2
endDataType

dataType SpcTempo
  .opcode: db = $F3
  .tempo: db
endDataType

dataType SpcGlobalVolume
  .opcode: db = $F8
  .volume: db
endDataType

dataType SpcBranchOnPassCount
  .opcode: db = $F9
  .pass: db
  .target: dw
endDataType

dataType SpcJump
  .opcode: db = $FA
  .target: dw
endDataType

dataType SpcResetPassCount
  .opcode: db = $FC
endDataType

dataType SpcFF88Parameter
  .opcode: db = $FD
  .value: db
endDataType

; Four-byte selector records supply two successive APUIO2/APUIO3 port pairs.
; The first byte also reserves eight 256-byte sample pages per echo-delay unit.
struct SpcConfigurationPacket $0
  .echo_delay: db
  .first_port3: db
  .second_port2: db
  .second_port3: db
endstruct

; Upload destinations in the SPC700 address space, in IPL segment order.
SPC_DRIVER_BASE = $0200
SPC_SFX_DIRECTORY = $2C00
SPC_RESIDENT_BRR_BASE = $4800
SPC_SAMPLE_DIRECTORY = $1900
SPC_INITIAL_PARAMETERS_1880 = $1880
SPC_INITIAL_PARAMETERS_1800 = $1800
; The 512 channel words occupy the first $0400 bytes of the resident SFX upload.
SPC_SFX_BYTECODE = $3000

; SPC absolute operands address the uploaded copy. Each alias follows its physical table field.
SPC_DRIVER_ROM_BIAS = SpcIplSegment0.payload_bytes+2-SPC_DRIVER_BASE
SpcTable_TransferHandlers = SpcDriverTransferTable.handlers-SPC_DRIVER_ROM_BIAS
SpcTable_SequenceHandlers = SpcDriverSequenceTables.sequence_handlers-SPC_DRIVER_ROM_BIAS
SpcTable_ArgumentCounts = SpcDriverSequenceTables.sequence_argument_counts-SPC_DRIVER_ROM_BIAS
SpcTable_CpuCommandHandlers = SpcDriverSequenceTables.cpu_command_handlers-SPC_DRIVER_ROM_BIAS
SpcTable_SemitonePitch = SpcDriverSequenceTables.semitone_pitch-SPC_DRIVER_ROM_BIAS
SpcTable_EchoFirCoefficients = SpcDriverSequenceTables.echo_fir_coefficients-SPC_DRIVER_ROM_BIAS
SpcTable_NoteDurationTicks = SpcDriverSequenceTables.note_duration_ticks-SPC_DRIVER_ROM_BIAS
SpcTable_ResidentEffectStarts = SpcDriverSequenceTables.resident_effect_starts-SPC_DRIVER_ROM_BIAS
SpcSequence_ResidentEffect10 = SpcDriverSequenceTables.resident_effect_10-SPC_DRIVER_ROM_BIAS
SpcSequence_ResidentEffect11 = SpcDriverSequenceTables.resident_effect_11-SPC_DRIVER_ROM_BIAS
SpcSequence_ResidentEffect12 = SpcDriverSequenceTables.resident_effect_12-SPC_DRIVER_ROM_BIAS
SpcTable_DspTickRegisters = SpcDriverSequenceTables.dsp_tick_registers-SPC_DRIVER_ROM_BIAS
SpcTable_DspTickSources = SpcDriverSequenceTables.dsp_tick_sources-SPC_DRIVER_ROM_BIAS

; The song transfer places the pointer origin, eight channel starts and end word at ARAM $1A00.
SPC_SONG_HEADER = $1A00
