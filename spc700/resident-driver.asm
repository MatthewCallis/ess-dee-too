; IPL segment 0 payload, stored at $C3074A and uploaded to ARAM $0200.
; The length header is in ipl-segments.asm. Restore the cartridge address before emitting the tables.
arch spc700
base SPC_DRIVER_BASE

; The IPL starts here after uploading the resident image. Clear direct-page RAM and initialize all
; eight DSP voices.
SpcDriver_Initialize:
  CLRP
  DI
  MOV X,#$FF
  MOV SP,X
  MOV A,#$00
  MOV X,A

SpcDriver_ClearDirectPage:
  MOV (X+),A
  CMP X,#$F0
  BNE SpcDriver_ClearDirectPage
  MOV A,#$00
  MOV Y,#$0C
  CALL SpcDriver_WriteDspRegister
  MOV Y,#$1C
  CALL SpcDriver_WriteDspRegister
  MOV Y,#$2C
  CALL SpcDriver_WriteDspRegister
  MOV Y,#$3C
  CALL SpcDriver_WriteDspRegister
  MOV Y,#$2D
  CALL SpcDriver_WriteDspRegister
  MOV Y,#$3D
  CALL SpcDriver_WriteDspRegister
  MOV Y,#$4D
  CALL SpcDriver_WriteDspRegister
  MOV Y,#$5D
  MOV A,#$19
  CALL SpcDriver_WriteDspRegister
  MOV Y,#$07
  MOV X,#$A0

SpcDriver_SetVoiceGain:
  MOV $F2,Y
  MOV $F3,X
  MOV A,Y
  CLRC
  ADC A,#$10
  MOV Y,A
  BPL SpcDriver_SetVoiceGain
  MOV $F1,#$F0
  MOV $FA,#$24
  MOV $F1,#$01
  MOV $DF,#$02
  CALL SpcDriver_ConfigureEcho
  CALL SpcDriver_ClearEchoBuffer
  MOV A,#$7F
  MOV Y,#$0C
  CALL SpcDriver_WriteDspRegister
  MOV Y,#$1C
  CALL SpcDriver_WriteDspRegister
  MOV $B0,#$FF
  MOV $DD,#$07
  SET7 $90
  SET7 $9C
  MOV Y,#$08
  MOV A,#$FF
.clearSfxIds:
  MOV $FF7F+Y,A
  DBNZ Y,.clearSfxIds

; Poll CPU requests until timer 0 ticks. Commit the six cached DSP registers before ticking music
; and effects.
SpcDriver_MainLoop:
  CALL SpcDriver_PollCpuRequest
  MOV Y,$FD
  BEQ SpcDriver_MainLoop
  MOV Y,#$06
.writeDspShadows:
  MOV A,SpcTable_DspTickRegisters-1+Y
  MOV $F2,A
  MOV A,SpcTable_DspTickSources-1+Y
  MOV X,A
  MOV A,(X)
  MOV $F3,A
  DBNZ Y,.writeDspShadows
  MOV $B0,Y
  MOV $AF,Y
  BBS7 $B1,.reportVoiceLevels
  MOVW YA,$AD
  MOVW $F6,YA
  BBS5 $B1,.checkVolumeRamp
  MOV A,#$00
  BRA .reportRampState
.checkVolumeRamp:
  MOV A,$8B
  BNE .reportRampState
  CLR5 $B1
.reportRampState:
  MOV $F5,A
  BRA .checkGlobalRamps
.reportVoiceLevels:
  CALL SpcDriver_ReportVoiceLevels
.checkGlobalRamps:
  MOVW YA,$CB
  BNE .tickChannels
  DEC $DD
  BNE .tickChannels
  MOV $DD,#$07
  CALL SpcDriver_AdvanceGlobalRamps
.tickChannels:
  CALL SpcDriver_TickSequencers
  MOV X,#$00
  MOV $B2,#$01
  MOV A,$AE
  EOR A,#$FF
  AND A,$AD
  MOV $02,A
.refreshMusicVoice:
  LSR $02
  BCC .nextMusicVoice
  MOV $05,X
  CALL SpcDriver_RefreshDspVoice
.nextMusicVoice:
  INC X
  INC X
  ASL $B2
  BNE .refreshMusicVoice
  MOV X,#$10
  MOV $B2,#$01
  MOV A,$AE
  MOV $02,A
.refreshEffectVoice:
  LSR $02
  BCC .nextEffectVoice
  MOV $05,X
  CALL SpcDriver_RefreshDspVoice
.nextEffectVoice:
  INC X
  INC X
  ASL $B2
  BNE .refreshEffectVoice
  JMP SpcDriver_MainLoop

; A tempo accumulator clocks the eight music streams. Sound effects use a separate accumulator and
; channel state.
SpcDriver_TickSequencers:
  MOV A,$90
  EOR A,#$80
  MOV Y,$7D
  MUL YA
  MOV A,Y
  BBC7 $90,.minimumTempoStep
  ASL A
  CLRC
  ADC A,$7D
  BCC .advanceMusicPhase
  MOV A,#$FF
  BRA .advanceMusicPhase
.minimumTempoStep:
  BNE .advanceMusicPhase
  INC A
.advanceMusicPhase:
  CLRC
  ADC A,$7E
  MOV $7E,A
  BBS1 $B1,.startMusicTick
  BCC .advanceEffectPhase
.startMusicTick:
  MOV X,#$00
  MOV $B2,#$01
  MOV $02,$AD
.scanMusicMask:
  LSR $02
  BCC .nextMusicChannel
  MOV $05,X
  DEC $3C+X
  BNE .checkMusicGate
  CALL SpcDriver_ReadChannelEvent
  BRA .advanceMusicRamps
.checkMusicGate:
  MOV A,$AE
  AND A,$B2
  BNE .nextMusicChannel
  MOV A,#$02
  CBNE $3C+X,.tickMusicDelays
  MOV A,$C2
  AND A,$B2
  BNE .tickMusicDelays
  OR $B0,$B2
.tickMusicDelays:
  SETP
  MOV A,$00+X
  BEQ .tickMusicTremoloDelay
  DEC $00+X
.tickMusicTremoloDelay:
  MOV A,$01+X
  BEQ .advanceMusicRamps
  DEC $01+X
.advanceMusicRamps:
  CLRP
  CALL SpcDriver_AdvanceChannelRamps
.nextMusicChannel:
  INC X
  INC X
  ASL $B2
  BNE .scanMusicMask
  MOV A,$80
  BEQ .advanceEffectPhase
  DEC $80
  MOVW YA,$81
  ADDW YA,$7C
  MOVW $7C,YA
.advanceEffectPhase:
  MOV A,#$78
  CLRC
  ADC A,$7F
  MOV $7F,A
  BBS1 $B1,.startEffectTick
  BCC .done
.startEffectTick:
  MOV X,#$10
  MOV $B2,#$01
  MOV A,$AE
  MOV $02,A
.scanEffectMask:
  LSR $02
  BCC .nextEffectChannel
  MOV $05,X
  DEC $3C+X
  BNE .checkEffectGate
  CALL SpcDriver_ReadChannelEvent
  BRA .advanceEffectRamps
.checkEffectGate:
  MOV A,#$02
  CBNE $3C+X,.tickEffectDelays
  MOV A,$C3
  AND A,$B2
  BNE .tickEffectDelays
  OR $B0,$B2
.tickEffectDelays:
  SETP
  MOV A,$00+X
  BEQ .tickEffectTremoloDelay
  DEC $00+X
.tickEffectTremoloDelay:
  MOV A,$01+X
  BEQ .advanceEffectRamps
  DEC $01+X
.advanceEffectRamps:
  CLRP
  CALL SpcDriver_AdvanceChannelRamps
.nextEffectChannel:
  INC X
  INC X
  ASL $B2
  BNE .scanEffectMask
.done:
  RET

; Read commands until a note, tie or rest supplies a duration. The note byte divides into a class
; and a 15-entry duration index.
SpcDriver_ReadChannelEvent:
  CALL SpcDriver_ReadSequenceByte
  CMP A,#$D2
  BCC .decodeNoteDuration
  CALL SpcDriver_DispatchSequenceCommand
  BRA SpcDriver_ReadChannelEvent
.decodeNoteDuration:
  MOV Y,#$00
  MOV X,#$0F
  DIV YA,X
  MOV X,$05
  MOV A,SpcTable_NoteDurationTicks+Y
  MOV $3C+X,A
  CALL SpcDriver_LookAheadForTie
  CMP $04,#$B4
  BCC .checkVoiceOwnership
  CMP $04,#$C3
  BCS .done
  JMP .checkPitchSlide
.done:
  RET
.checkVoiceOwnership:
  CMP X,#$10
  BCS .decodeNoteClass
  MOV A,$AE
  AND A,$B2
  BNE .done
.decodeNoteClass:
  MOV A,$04
  MOV Y,#$00
  MOV X,#$0F
  DIV YA,X
  MOV $04,A
  MOV X,$05
  MOV A,$3D+X
  MOV Y,#$0C
  MUL YA
  CLRC
  ADC A,$04
  CLRC
  ADC A,$FD61+X
  SETC
  SBC A,#$0A
  MOV $FD41+X,A
  CALL SpcDriver_CalculatePitch
  MOV A,$08
  MOV $FE60+X,A
  MOV A,$09
  MOV $FE61+X,A
  MOV Y,#$07
  MOV A,$0121+X
  BEQ .checkTremolo
  CMP A,#$C0
  BCS .resetVibratoPhase
  MOV A,#$00
  BRA .setVibratoPhase
.resetVibratoPhase:
  MOV A,#$80
.setVibratoPhase:
  MOV $FDC0+X,A
  MOV A,#$01
  MOV $FCE0+X,A
  MOV A,$0160+X
  MOV $0100+X,A
  BEQ .zeroVibratoStep
  MOV A,Y
  BRA .storeVibratoStep
.zeroVibratoStep:
  MOV A,#$00
.storeVibratoStep:
  MOV $FE00+X,A
.checkTremolo:
  MOV A,$0140+X
  BEQ .clearModulation
  CMP A,#$C0
  BCS .resetTremoloPhase
  MOV A,#$00
  BRA .setTremoloPhase
.resetTremoloPhase:
  MOV A,#$80
.setTremoloPhase:
  MOV $FDC1+X,A
  MOV A,#$01
  MOV $FCE1+X,A
  MOV A,$0161+X
  MOV $0101+X,A
  BEQ .zeroTremoloStep
  MOV A,Y
  BRA .storeTremoloStep
.zeroTremoloStep:
  MOV A,#$00
.storeTremoloStep:
  MOV $FE01+X,A
  MOV A,#$00
.clearModulation:
  MOV $FE40+X,A
  MOV $FE41+X,A
  MOV $FD01+X,A
  MOV $FD80+X,A
  MOV $FD81+X,A
  CMP X,#$10
  BCS .keyOn
  MOV A,$AE
  AND A,$B2
  BNE .checkPitchSlide
.keyOn:
  OR $C9,$B2
  OR $CA,$B2
  OR $AF,$B2
  CALL SpcDriver_WriteVoiceInstrument
.checkPitchSlide:
  MOV A,$0120+X
  BEQ .returnAfterNote
  CLRC
  ADC A,$FD41+X
  MOV $FD41+X,A
  CALL SpcDriver_CalculatePitch
  MOV A,$FE60+X
  MOV $34,A
  MOV A,$FE61+X
  MOV $35,A
  MOVW YA,$08
  SETC
  SUBW YA,$34
  MOVW $34,YA
  PUSH P
  BCS .readSlideLength
  EOR $34,#$FF
  EOR $35,#$FF
  INCW $34
.readSlideLength:
  MOV A,$FCC1+X
  BNE .dividePitchDelta
  MOV $34,$35
  MOV $35,#$00
  BRA .checkMinimumStep
.dividePitchDelta:
  MOV X,A
  MOV A,$35
  MOV Y,#$00
  DIV YA,X
  MOV $35,A
  MOV A,$34
  DIV YA,X
  MOV $34,A
.checkMinimumStep:
  MOVW YA,$34
  BNE .applyDirection
  INC $34
.applyDirection:
  POP P
  BCS .storeSlideStep
  EOR $34,#$FF
  EOR $35,#$FF
  INCW $34
.storeSlideStep:
  MOV X,$05
  MOV A,$34
  MOV $FD80+X,A
  MOV A,$35
  MOV $FD81+X,A
  MOV A,#$00
  MOV $0120+X,A
.returnAfterNote:
  RET

; Divide the note by twelve, adjust the semitone pitch with the instrument parameters, then shift
; to the target octave.
SpcDriver_CalculatePitch:
  MOV X,#$0C
  MOV Y,#$00
  DIV YA,X
  MOV X,$05
  MOV $03,A
  MOV A,Y
  ASL A
  MOV Y,A
  MOV A,SpcTable_SemitonePitch+Y
  MOV $0A,A
  MOV A,SpcTable_SemitonePitch+1+Y
  MOV $0B,A
  MOV Y,A
  MOV A,$FD20+X
  CLRC
  ADC A,$FD40+X
  PUSH P
  PUSH A
  MUL YA
  MOVW $08,YA
  MOV Y,$0A
  POP A
  MUL YA
  MOV A,Y
  MOV Y,#$00
  ADDW YA,$08
  MOVW $08,YA
  MOV A,$FD21+X
  BEQ .useLowProduct
  MUL YA
  MOV A,Y
  MOV Y,#$00
  ADDW YA,$08
  BRA .checkPitchSign
.useLowProduct:
  MOV A,$08
.checkPitchSign:
  POP P
  BMI .scaleOctave
  ADDW YA,$0A
.scaleOctave:
  MOVW $08,YA
  MOV A,#$04
  MOV Y,$03
  BMI .halvePitch
  CMP A,$03
  BCS .compareOctave
.doublePitch:
  ASL $08
  ROL $09
  INC A
  CBNE $03,.doublePitch
  BRA .done
.halvePitch:
  LSR $09
  ROR $08
  DEC A
.compareOctave:
  CBNE $03,.halvePitch
.done:
  RET

; The caller compared A with $D2. Stack the high and low handler bytes so RET dispatches the
; command. If it takes arguments, fetch the first byte.
SpcDriver_DispatchSequenceCommand:
  SBC A,#$D2
  ASL A
  MOV Y,A
  MOV A,SpcTable_SequenceHandlers+1+Y
  PUSH A
  MOV A,SpcTable_SequenceHandlers+Y
  PUSH A
  MOV A,Y
  LSR A
  MOV Y,A
  MOV A,SpcTable_ArgumentCounts+Y
  BEQ SpcDriver_ReadSequenceByte_done

; Read through the channel cursor and advance its low and high bytes. The parameter remains in A
; and direct-page $04.
SpcDriver_ReadSequenceByte:
  MOV A,($0C+X)
  MOV $04,A
  INC $0C+X
  BNE .done
  INC $0D+X
.done:
  RET

; Inspect the following sequence command without consuming the live cursor. Follow loop and branch
; commands to determine the tie mask.
SpcDriver_LookAheadForTie:
  MOV A,$0C+X
  MOV Y,$0D+X
  MOVW $2C,YA
  MOV A,$5C+X
  MOV $DE,A
.readAtCursor:
  MOV Y,#$00
.checkOpcode:
  MOV A,($2C)+Y
  CMP A,#$D2
  BCC .setTieState
  INCW $2C
  CMP A,#$F2
  BEQ .setTieState
  CMP A,#$FA
  BNE .checkLoopEnd
.readJumpTarget:
  MOV A,($2C)+Y
  PUSH A
  INC Y
  MOV A,($2C)+Y
  MOV Y,A
  POP A
  ADDW YA,$06
  MOVW $2C,YA
  BRA .readAtCursor
.checkLoopEnd:
  CMP A,#$F1
  BNE .checkPassCountBranch
  MOV Y,$DE
  MOV A,$FEC0+Y
  BEQ .readLoopStart
  DEC A
  BNE .readLoopStart
  DEC $DE
  MOV A,X
  ASL A
  DEC A
  CBNE $DE,.readAtCursor
  CLRC
  ADC $DE,#$04
  BRA .readAtCursor
.readLoopStart:
  MOV A,Y
  ASL A
  MOV Y,A
  MOV A,$FF00+Y
  MOV $2C,A
  MOV A,$FF01+Y
  MOV $2D,A
  BRA .readAtCursor
.checkPassCountBranch:
  CMP A,#$F9
  BNE .checkConditionalJump
  MOV Y,$DE
  MOV A,$FEA0+Y
  INC A
  CMP A,($2C)+Y
  BNE .skipBranchArguments
  INC Y
  BRA .readJumpTarget
.skipBranchArguments:
  MOV Y,#$03
  BRA .skipArgument
.checkConditionalJump:
  CMP A,#$FB
  BNE .readArgumentCount
  MOV A,$B2
  AND A,$C4
  BNE .readJumpTarget
  MOV Y,#$02
  BRA .skipArgument
.readArgumentCount:
  SETC
  SBC A,#$D2
  MOV Y,A
  MOV A,SpcTable_ArgumentCounts+Y
  BEQ .readAtCursor
  MOV Y,A
.skipArgument:
  INCW $2C
  DBNZ Y,.skipArgument
  BRA .checkOpcode
.setTieState:
  MOV Y,A
  MOV A,$B2
  CMP Y,#$C3
  BCS .clearTie
  CMP Y,#$B4
  BCC .clearTie
  CMP X,#$10
  BCS .tieEffect
  TSET $00C2,A
  BRA .done
.tieEffect:
  TSET $00C3,A
  BRA .done
.clearTie:
  CMP X,#$10
  BCS .clearEffectTie
  TCLR $00C2,A
  BRA .done
.clearEffectTie:
  TCLR $00C3,A
.done:
  RET

SpcDriver_WriteDspRegister:
  MOV $F2,Y
  MOV $F3,A
  RET

SpcHandler_Tempo:
  CMP X,#$10
  BCS .done
  MOV $7D,A
  MOV A,#$00
  MOV $7C,A
.storeLength:
  MOV $80,A
.done:
  RET

SpcHandler_TempoRamp:
  MOV $80,A
  CALL SpcDriver_ReadSequenceByte
  CMP X,#$10
  BCS .done
  MOV Y,$80
  BEQ SpcHandler_Tempo
  SETC
  SBC A,$7D
  BEQ SpcHandler_Tempo_storeLength
  PUSH P
  BCS .divideDelta
  EOR A,#$FF
  INC A
.divideDelta:
  MOV X,$80
  MOV Y,#$00
  DIV YA,X
  MOV $35,A
  MOV A,#$00
  DIV YA,X
  MOV $34,A
  MOV X,$05
  POP P
  BCS .storeStep
  EOR $34,#$FF
  EOR $35,#$FF
  INCW $34
.storeStep:
  MOVW YA,$34
  MOV $81,A
  MOV $82,Y
.done:
  RET

SpcHandler_GlobalVolume:
  MOV $AC,A
  RET

SpcHandler_ChannelVolume:
  MOV $FC01+X,A
  MOV A,#$00
  MOV $FC00+X,A
.storeLength:
  MOV $FC80+X,A
  RET

SpcHandler_VolumeRamp:
  MOV $34,A
  MOV $FC80+X,A
  CALL SpcDriver_ReadSequenceByte
  MOV Y,$34
  BEQ SpcHandler_ChannelVolume
  SETC
  SBC A,$FC01+X
  BEQ SpcHandler_ChannelVolume_storeLength
  PUSH P
  BCS .divideDelta
  EOR A,#$FF
  INC A
.divideDelta:
  MOV X,$34
  MOV Y,#$00
  DIV YA,X
  MOV $35,A
  MOV A,#$00
  DIV YA,X
  MOV $34,A
  MOV X,$05
  POP P
  BCS .storeStep
  EOR $34,#$FF
  EOR $35,#$FF
  INCW $34
.storeStep:
  MOV A,$34
  MOV $FC20+X,A
  MOV A,$35
  MOV $FC21+X,A
  RET

SpcHandler_ConsumedNoOpF6:
  CALL SpcDriver_ReadSequenceByte

SpcHandler_ConsumedNoOp:
  RET

SpcHandler_Pan:
  CMP X,#$10
  BCS .adjustEffectPan
.storePan:
  MOV $FC41+X,A
  MOV A,#$00
  MOV $FC40+X,A
.storeLength:
  MOV $FC81+X,A
  RET
.adjustEffectPan:
  MOV Y,A
  PUSH P
  EOR A,#$80
  POP P
  BPL .negatePan
  CLRC
  ADC A,$FC41+X
  BCC .storeEffectPan
  MOV A,#$FF
  BRA .storeEffectPan
.negatePan:
  EOR A,#$FF
  INC A
  CLRC
  ADC A,$FC41+X
  BCS .storeEffectPan
  MOV A,#$00
.storeEffectPan:
  MOV $FC41+X,A
  RET

SpcHandler_PanRamp:
  MOV $34,A
  MOV $FC81+X,A
  CALL SpcDriver_ReadSequenceByte
  MOV Y,$34
  BEQ SpcHandler_Pan_storePan
  SETC
  SBC A,$FC41+X
  BEQ SpcHandler_Pan_storeLength
  PUSH P
  BCS .divideDelta
  EOR A,#$FF
  INC A
.divideDelta:
  MOV X,$34
  MOV Y,#$00
  DIV YA,X
  MOV $35,A
  MOV A,#$00
  DIV YA,X
  MOV $34,A
  MOV X,$05
  POP P
  BCS .storeStep
  EOR $34,#$FF
  EOR $35,#$FF
  INCW $34
.storeStep:
  MOV A,$34
  MOV $FC60+X,A
  MOV A,$35
  MOV $FC61+X,A
  RET

SpcHandler_DelayedPitchParameter:
  INC A
  MOV $FCC1+X,A
  CALL SpcDriver_ReadSequenceByte
  MOV $0120+X,A
  RET

SpcHandler_TransposeAdd:
  CLRC
  ADC A,$FD61+X

SpcHandler_Transpose:
  MOV $FD61+X,A
  RET

SpcHandler_ConsumedNoOpF7:
  CALL SpcDriver_ReadSequenceByte
  RET

SpcHandler_Vibrato:
  MOV $0160+X,A
  CALL SpcDriver_ReadSequenceByte
  INC A
  MOV $FCA0+X,A
  MOV A,#$01
  MOV $FCE0+X,A
  CALL SpcDriver_ReadSequenceByte

SpcHandler_VibratoOff:
  MOV $0121+X,A
  RET

SpcHandler_Tremolo:
  MOV $0161+X,A
  CALL SpcDriver_ReadSequenceByte
  INC A
  MOV $FCA1+X,A
  MOV A,#$01
  MOV $FCE1+X,A
  CALL SpcDriver_ReadSequenceByte

SpcHandler_TremoloOff:
  MOV $0140+X,A
  RET

SpcHandler_PitchSlide:
  CLRC
  INC A
  MOV $FCC0+X,A
  BNE .halvePeriod
  SETC
.halvePeriod:
  ROR A
  BNE .storePeriod
  INC A
.storePeriod:
  MOV $FD00+X,A
  MOV Y,A
  CALL SpcDriver_ReadSequenceByte
  ASL A
  MOV A,$04
  AND A,#$7F
  BCC .storeMagnitude
  EOR A,#$7F
.storeMagnitude:
  MOV $34,A
  MOV A,Y
  BPL .divideDelta
  MOV $35,#$00
  BRA .checkDirection
.divideDelta:
  MOV X,A
  MOV Y,#$00
  MOV A,$34
  DIV YA,X
  MOV $35,A
  MOV A,#$00
  DIV YA,X
  MOV $34,A
  MOVW YA,$34
  BNE .checkDirection
  INC $34
.checkDirection:
  BCC .storeStep
  EOR $34,#$FF
  EOR $35,#$FF
  INCW $34
.storeStep:
  MOV X,$05
  MOV A,$34
  MOV $FDA0+X,A
  MOV A,$35
  MOV $FDA1+X,A
  MOV A,$04

SpcHandler_PitchSlideOff:
  MOV $0141+X,A
  MOV A,#$00
  MOV $FDE0+X,A
  MOV $FDE1+X,A
  RET

SpcHandler_OctaveIncrement:
  MOV A,$003D+X
  INC A
  BRA SpcHandler_Octave

SpcHandler_OctaveDecrement:
  MOV A,$003D+X
  DEC A

SpcHandler_Octave:
  MOV $003D+X,A
  RET

SpcHandler_PitchModulationOn:
  CMP X,#$10
  BCS .enableEffect
  OR $BC,$B2
  BRA SpcDriver_UpdatePitchModulationMask
.enableEffect:
  OR $BD,$B2

SpcDriver_UpdatePitchModulationMask:
  MOV A,$AE
  EOR A,#$FF
  AND A,$BC
  OR A,$BD
  MOV $B8,A
  RET

SpcHandler_PitchModulationOff:
  MOV A,$B2
  CMP X,#$10
  BCS .disableEffect
  TCLR $00BC,A
  BRA SpcDriver_UpdatePitchModulationMask
.disableEffect:
  TCLR $00BD,A
  BRA SpcDriver_UpdatePitchModulationMask

SpcHandler_NoiseOn:
  CMP X,#$10
  BCS .enableEffect
  OR $BE,$B2
  BRA SpcDriver_UpdateNoiseMask
.enableEffect:
  OR $BF,$B2
  SET4 $B1

SpcDriver_UpdateNoiseMask:
  MOV A,$BB
  AND A,#$E0
  BBS4 $B1,.useEffectClock
  OR A,$C5
  BRA .mergeVoiceMasks
.useEffectClock:
  OR A,$C6
.mergeVoiceMasks:
  MOV $BB,A
  MOV A,$AE
  EOR A,#$FF
  AND A,$BE
  OR A,$BF
  MOV $B9,A
  RET

SpcHandler_NoiseOff:
  MOV A,$B2
  CMP X,#$10
  BCS .disableEffect
  TCLR $00BE,A
  BRA SpcDriver_UpdateNoiseMask
.disableEffect:
  TCLR $00BF,A
  BNE SpcDriver_UpdateNoiseMask
  CLR4 $B1
  BRA SpcDriver_UpdateNoiseMask

SpcHandler_NoiseClock:
  AND A,#$1F
  CMP X,#$10
  BCS .setEffectClock
  MOV $C5,A
  BRA SpcDriver_UpdateNoiseMask
.setEffectClock:
  MOV $C6,A
  BRA SpcDriver_UpdateNoiseMask

SpcHandler_EchoOn:
  CMP X,#$10
  BCS .enableEffect
  OR $C0,$B2
  BRA SpcDriver_UpdateEchoMask
.enableEffect:
  OR $C1,$B2

SpcDriver_UpdateEchoMask:
  MOV A,$AE
  EOR A,#$FF
  AND A,$C0
  OR A,$C1
  MOV $BA,A
  RET

SpcHandler_EchoOff:
  MOV A,$B2
  CMP X,#$10
  BCS .disableEffect
  TCLR $00C0,A
  BRA SpcDriver_UpdateEchoMask
.disableEffect:
  TCLR $00C1,A
  BRA SpcDriver_UpdateEchoMask

SpcHandler_Instrument:
  MOV $5D+X,A
  ASL A
  MOV Y,A
  MOV A,SPC_INITIAL_PARAMETERS_1800+Y
  MOV $FD20+X,A
  MOV A,SPC_INITIAL_PARAMETERS_1800+1+Y
  MOV $FD21+X,A
  MOV A,SPC_INITIAL_PARAMETERS_1880+Y
  MOV $FE80+X,A
  MOV A,SPC_INITIAL_PARAMETERS_1880+1+Y
  MOV $FE81+X,A
  RET

SpcDriver_WriteVoiceInstrument:
  MOV Y,$5D+X
  MOV A,X
  XCN A
  LSR A
  OR A,#$04
  MOV $F2,A
  MOV $F3,Y
  BRA SpcDriver_UpdateVoiceAdsr

SpcHandler_ADSRAttack:
  AND A,#$0F
  MOV $04,A
  MOV A,$FE80+X
  AND A,#$70
  OR A,$04
  OR A,#$80
  MOV $FE80+X,A

SpcDriver_UpdateVoiceAdsr:
  CMP X,#$10
  BCS .writeRegisters
  MOV A,$AE
  AND A,$B2
  BEQ .writeRegisters
  RET
.writeRegisters:
  MOV A,X
  XCN A
  LSR A
  OR A,#$05
  MOV Y,A
  MOV A,$FE80+X
  CALL SpcDriver_WriteDspRegister
  INC Y
  MOV A,$FE81+X
  JMP SpcDriver_WriteDspRegister

SpcHandler_ADSRDecay:
  AND A,#$07
  XCN A
  MOV $04,A
  MOV A,$FE80+X
  AND A,#$0F
  OR A,$04
  OR A,#$80
  MOV $FE80+X,A
  BRA SpcDriver_UpdateVoiceAdsr

SpcHandler_ADSRSustainLevel:
  AND A,#$07
  XCN A
  ASL A
  MOV $04,A
  MOV A,$FE81+X
  AND A,#$1F
  OR A,$04
  MOV $FE81+X,A
  BRA SpcDriver_UpdateVoiceAdsr

SpcHandler_ADSRSustainRate:
  AND A,#$1F
  MOV $04,A
  MOV A,$FE81+X
  AND A,#$E0
  OR A,$04
  MOV $FE81+X,A
  BRA SpcDriver_UpdateVoiceAdsr

SpcHandler_ReloadInstrumentADSR:
  MOV A,$5D+X
  ASL A
  MOV Y,A
  MOV A,SPC_INITIAL_PARAMETERS_1880+Y
  MOV $FE80+X,A
  MOV A,SPC_INITIAL_PARAMETERS_1880+1+Y
  MOV $FE81+X,A
  BRA SpcDriver_UpdateVoiceAdsr

SpcHandler_Jump:
  MOV Y,A
  CALL SpcDriver_ReadSequenceByte
  CMP X,#$10
  BCS .done
  MOV A,Y
  MOV Y,$04
  ADDW YA,$06
  MOV $0C+X,A
  MOV $0D+X,Y
.done:
  RET

SpcHandler_BranchOnPassCount:
  MOV $36,A
  CALL SpcDriver_ReadSequenceByte
  MOV $34,A
  CALL SpcDriver_ReadSequenceByte
  MOV $35,A
  CMP X,#$10
  BCS .done
  MOV A,$FEA0+X
  INC A
  MOV $FEA0+X,A
  CBNE $36,.done
  MOVW YA,$34
  ADDW YA,$06
  MOV $0C+X,A
  MOV $0D+X,Y
.done:
  RET

SpcHandler_ResetPassCount:
  CMP X,#$10
  BCS .done
  MOV A,#$00
  MOV $FEA0+X,A
.done:
  RET

SpcHandler_LoopStart:
  INC $5C+X
  MOV A,X
  ASL A
  CLRC
  ADC A,#$04
  CBNE $5C+X,.setIterationCount
  SETC
  SBC A,#$04
  MOV $5C+X,A
.setIterationCount:
  MOV Y,$5C+X
  MOV A,$04
  BEQ .saveLoopCursor
  INC A
.saveLoopCursor:
  MOV $FEC0+Y,A
  MOV A,Y
  ASL A
  MOV Y,A
  MOV A,$0C+X
  MOV $FF00+Y,A
  MOV A,$0D+X
  MOV $FF01+Y,A
  RET

SpcHandler_LoopEnd:
  MOV Y,$5C+X
  MOV A,$FEC0+Y
  BEQ .restoreLoopCursor
  DEC A
  BNE .storeRemaining
  MOV A,X
  ASL A
  DEC A
  DEC $5C+X
  CBNE $5C+X,.done
  CLRC
  ADC A,#$04
  MOV $5C+X,A
  BRA .done
.storeRemaining:
  MOV $FEC0+Y,A
.restoreLoopCursor:
  MOV A,Y
  ASL A
  MOV Y,A
  MOV A,$FF00+Y
  MOV $0C+X,A
  MOV A,$FF01+Y
  MOV $0D+X,A
.done:
  RET

SpcHandler_ConditionalJump:
  MOV Y,A
  CALL SpcDriver_ReadSequenceByte
  CMP X,#$10
  BCS .done
  MOV A,$B2
  AND A,$C4
  BEQ .done
  TCLR $00C4,A
  MOV A,Y
  MOV Y,$04
  ADDW YA,$06
  MOV $0C+X,A
  MOV $0D+X,Y
.done:
  RET

SpcHandler_NoteGateParameter:
  MOV $FD40+X,A
  RET

SpcHandler_FF88Parameter:
  CMP X,#$10
  BCS .done
  MOV $FF88,A
.done:
  RET

SpcHandler_ChannelEnd:
  POP A
  POP A
  MOV A,$B2
  CMP X,#$10
  BCS .releaseEffectVoice
  TCLR $00AD,A
  BRA .resetVoiceEffects
.releaseEffectVoice:
  TCLR $00AE,A
  MOV A,X
  LSR A
  AND A,#$07
  MOV Y,A
  MOV A,#$FF
  MOV $FF80+Y,A
.resetVoiceEffects:
  CALL SpcHandler_NoiseOff
  CALL SpcHandler_EchoOff
  JMP SpcHandler_PitchModulationOff

SpcDriver_AdvanceChannelRamps:
  MOV A,$FC80+X
  BEQ .checkPan
  DEC A
  MOV $FC80+X,A
  MOV A,$FC00+X
  MOV $34,A
  MOV A,$FC01+X
  MOV $35,A
  MOV A,$FC21+X
  MOV Y,A
  MOV A,$FC20+X
  ADDW YA,$34
  MOV $FC00+X,A
  MOV A,Y
  CMP A,$FC01+X
  MOV $FC01+X,A
  BEQ .checkPan
  OR $C9,$B2
.checkPan:
  MOV A,$FC81+X
  BEQ .checkPitch
  DEC A
  MOV $FC81+X,A
  MOV A,$FC40+X
  MOV $34,A
  MOV A,$FC41+X
  MOV $35,A
  MOV A,$FC61+X
  MOV Y,A
  MOV A,$FC60+X
  ADDW YA,$34
  MOV $FC40+X,A
  MOV A,Y
  CMP A,$FC41+X
  MOV $FC41+X,A
  BEQ .checkPitch
  OR $C9,$B2
.checkPitch:
  MOV A,$FD80+X
  MOV $34,A
  MOV A,$FD81+X
  MOV $35,A
  MOVW YA,$34
  BEQ .checkSlideModulation
  MOV A,$FCC1+X
  DEC A
  BNE .accumulatePitchStep
  MOV $FD80+X,A
  MOV $FD81+X,A
.accumulatePitchStep:
  MOV $FCC1+X,A
  MOV A,$FE61+X
  MOV Y,A
  MOV A,$FE60+X
  ADDW YA,$34
  MOV $FE60+X,A
  MOV A,Y
  MOV $FE61+X,A
  OR $CA,$B2
.checkSlideModulation:
  MOV A,$0141+X
  BEQ .done
  MOV A,$FDA0+X
  MOV $34,A
  MOV A,$FDA1+X
  MOV $35,A
  MOV A,$FDE1+X
  MOV Y,A
  MOV $36,A
  MOV A,$FDE0+X
  ADDW YA,$34
  MOV $FDE0+X,A
  MOV A,Y
  BBS7 $35,.clampPositive
  BBS7 $36,.storeModulation
  BPL .storeModulation
  MOV A,#$7F
  BRA .storeModulation
.clampPositive:
  BBC7 $36,.storeModulation
  BMI .storeModulation
  MOV A,#$80
.storeModulation:
  CMP A,$FDE1+X
  MOV $FDE1+X,A
  BEQ .tickSlidePeriod
  OR $C9,$B2
.tickSlidePeriod:
  MOV A,$FD00+X
  DEC A
  BNE .storePeriod
  EOR $34,#$FF
  EOR $35,#$FF
  INCW $34
  MOV A,$34
  MOV $FDA0+X,A
  MOV A,$35
  MOV $FDA1+X,A
  MOV A,$FCC0+X
.storePeriod:
  MOV $FD00+X,A
.done:
  RET

SpcDriver_RefreshDspVoice:
  MOV A,$0121+X
  BEQ .checkTremolo
  MOV Y,A
  MOV A,$0100+X
  BNE .checkTremolo
  MOV A,$FCE0+X
  DEC A
  BNE .storeVibratoPeriod
  MOV A,$FE00+X
  MOVW $34,YA
  MOV A,$FDC0+X
  MOV $36,A
  CALL SpcDriver_StepModulation
  MOV $FDC0+X,A
  ASL A
  BNE .multiplyVibrato
  MOV Y,A
  BRA .storeVibrato
.multiplyVibrato:
  PUSH P
  PUSH A
  PUSH A
  MOV A,$34
  MOV $FE00+X,A
  MOV Y,#$0F
  MOV A,$FE61+X
  MUL YA
  MOVW $36,YA
  MOV Y,#$0F
  MOV A,$FE60+X
  MUL YA
  MOV A,Y
  MOV Y,#$00
  ADDW YA,$36
  MOV $36,A
  POP A
  MUL YA
  MOVW $38,YA
  POP A
  MOV Y,$36
  MUL YA
  MOV A,Y
  MOV Y,#$00
  ADDW YA,$38
  POP P
  BCC .storeVibrato
  EOR A,#$FF
  MOV $38,A
  MOV A,Y
  EOR A,#$FF
  MOV $39,A
  INCW $38
  MOVW YA,$38
.storeVibrato:
  MOV $FE40+X,A
  MOV A,Y
  MOV $FE41+X,A
  OR $CA,$B2
  MOV A,$FCA0+X
.storeVibratoPeriod:
  MOV $FCE0+X,A
.checkTremolo:
  MOV A,$0140+X
  BEQ .checkDirtyMasks
  MOV Y,A
  MOV A,$0101+X
  BNE .checkDirtyMasks
  MOV A,$FCE1+X
  DEC A
  BNE .storeTremoloPeriod
  MOV A,$FE01+X
  MOVW $34,YA
  MOV A,$FDC1+X
  MOV $36,A
  CALL SpcDriver_StepModulation
  MOV $FDC1+X,A
  MOV $FD01+X,A
  MOV A,$34
  MOV $FE01+X,A
  OR $C9,$B2
  MOV A,$FCA1+X
.storeTremoloPeriod:
  MOV $FCE1+X,A
.checkDirtyMasks:
  MOVW YA,$C9
  BNE .selectVoice
  RET
.selectVoice:
  MOV A,X
  AND A,#$0F
  MOV $34,A
  XCN A
  LSR A
  MOV $35,A
  MOV A,$B2
  AND A,$C9
  BNE .calculatePan
  JMP .checkPitchMask
.calculatePan:
  MOV $36,#$80
  BBS0 $B1,.calculateVolume
  MOV A,$FC41+X
  CLRC
  ADC A,$FDE1+X
  PUSH A
  MOV A,$FDE1+X
  POP A
  BMI .clampPan
  BCC .invertPan
  MOV A,#$FF
  BRA .invertPan
.clampPan:
  BCS .invertPan
  MOV A,#$00
.invertPan:
  EOR A,#$FF
  MOV $36,A
.calculateVolume:
  MOV A,$FC01+X
  MOV Y,A
  MOV $37,A
  MOV A,$FD01+X
  ASL A
  BEQ .applyGlobalVolume
  BCC .scaleVolume
  EOR A,#$FF
  INC A
.scaleVolume:
  MUL YA
  BCS .applyGlobalVolume
  MOV A,Y
  ADC A,$37
  BCC .useSaturatedVolume
  MOV A,#$FF
.useSaturatedVolume:
  MOV Y,A
.applyGlobalVolume:
  CMP X,#$10
  BCS .useEffectVolume
  MOV A,$84
  MUL YA
  MOV A,$FF88
  CMP A,$5D+X
  BEQ .setStereoChannel
  MOV A,$AC
  BRA .multiplyByMaster
.useEffectVolume:
  MOV A,#$90
.multiplyByMaster:
  MUL YA
.setStereoChannel:
  MOV $37,Y
  CMP X,#$10
  BCC .readPan
  MOV1 C,$00B1.3
  MOV1 $0034.0,C
.readPan:
  MOV A,$36
.writeStereoChannel:
  MOV Y,A
  MOV A,$37
  MUL YA
  MOV A,$B2
  AND A,$B3
  BEQ .cacheChannelVolume
  MOV Y,#$00
.cacheChannelVolume:
  MOV A,Y
  MOV Y,$34
  MOV $00CD+Y,A
  LSR A
  MOV Y,A
  MOV A,$35
  CMP X,#$10
  BCC .writeChannelVolume
  BBC3 $B1,.writeChannelVolume
  EOR A,#$01
.writeChannelVolume:
  MOV $F2,A
  MOV $F3,Y
  MOV A,$36
  EOR A,#$FF
  NOT1 $0034.0
  INC $35
  BBC1 $35,.writeStereoChannel
.checkPitchMask:
  SET1 $35
  MOV A,$B2
  AND A,$CA
  BEQ .clearDirtyMasks
  MOV A,$FE60+X
  MOV $36,A
  MOV A,$FE61+X
  MOV $37,A
  MOV A,$FE41+X
  MOV Y,A
  MOV A,$FE40+X
  ADDW YA,$36
  MOVW $36,YA
  CMP X,#$10
  BCS .writePitch
  MOV A,$9C
  EOR A,#$80
  PUSH P
  PUSH A
  MUL YA
  MOVW $38,YA
  POP A
  MOV Y,$36
  MUL YA
  MOV A,Y
  MOV Y,#$00
  ADDW YA,$38
  POP P
  BMI .writePitch
  ASL A
  PUSH A
  MOV A,Y
  ROL A
  MOV Y,A
  POP A
  ADDW YA,$36
.writePitch:
  MOV X,$35
  MOV $F2,X
  MOV $F3,A
  INC X
  MOV $F2,X
  MOV $F3,Y
  MOV X,$05
.clearDirtyMasks:
  MOV A,$B2
  TCLR $00C9,A
  TCLR $00CA,A
  RET

SpcDriver_StepModulation:
  MOV A,Y
  AND A,#$3F
  ASL A
  INC A
  BBC7 $35,.advancePhase
  BBC6 $35,.advancePhase
  BBC7 $36,.retainNegativePhase
  MOV $36,#$00
.advancePhase:
  ASL $36
  BNE .zeroPhase
  MOV Y,$34
  BEQ .applySign
  BBC0 $34,.checkHalfStep
  CLR0 $34
  LSR A
  LSR A
  BNE .applySign
  INC A
  BRA .applySign
.checkHalfStep:
  BBC1 $34,.quarterStep
  CLR1 $34
  LSR A
  BNE .applySign
  INC A
  BRA .applySign
.quarterStep:
  CLR2 $34
  LSR A
  MOV $38,A
  LSR A
  CLRC
  ADC A,$38
  BNE .applySign
  INC A
  BRA .applySign
.zeroPhase:
  MOV A,#$00
.applySign:
  AND $35,#$40
  ASL $35
  EOR $35,#$80
  OR A,$35
  BRA .done
.retainNegativePhase:
  MOV A,$36
  OR A,#$80
.done:
  RET

; Read a complete four-port CPU request, acknowledge its command byte, then route song, SFX,
; control and transfer families.
SpcDriver_PollCpuRequest:
  MOV X,$F4
  BEQ .done
  MOVW YA,$F6
  MOVW $B6,YA
  MOVW YA,$F4
  MOVW $B4,YA
  CMP A,#$83
  BNE .acknowledge
  MOV $F5,Y
.acknowledge:
  MOV $F4,A
.waitForRelease:
  CMP A,$F4
  BEQ .waitForRelease
  MOV X,A
  BPL .checkSongRequest
  CMP X,#$FE
  BNE .dispatchControl
  JMP SpcDriver_DispatchPortTransfer
.dispatchControl:
  MOV $F4,#$00
  JMP SpcDriver_DispatchCpuCommand
.checkSongRequest:
  CMP X,#$01
  BEQ SpcDriver_LoadSong
  MOV $F4,#$00
  CMP X,#$02
  BNE .checkResidentEffect
  JMP SpcDriver_StartSoundEffect
.checkResidentEffect:
  CMP X,#$10
  BCC .done
  CMP X,#$20
  BCS .done
  JMP SpcDriver_StartResidentEffect
.done:
  RET

; Silence all voices, accept the upload, then relocate each nonempty channel to the new song
; image.
SpcDriver_LoadSong:
  MOV A,#$FF
  MOV Y,#$5C
  CALL SpcDriver_WriteDspRegister
  MOV $F1,#$00
  MOV $FA,#$40
  MOV $F1,#$01
  MOV A,$FD
.waitForTimer:
  MOV A,$FD
  BEQ .waitForTimer
  MOV $F1,#$00
  MOV $FA,#$24
  MOV $F1,#$01
  MOV X,$F4
  MOV A,$F6
  AND A,#$0F
  MOV $DF,A
  MOV A,$F7
  MOV $A7,A
  MOV $F4,X
.waitForEchoSettings:
  CMP X,$F4
  BEQ .waitForEchoSettings
  MOV X,$F4
  MOVW YA,$F6
  MOV $C8,A
  MOV $C7,Y
  MOV $F4,X
.waitForTransfer:
  CMP X,$F4
  BEQ .waitForTransfer
  CALL SpcDriver_ConfigureEcho
  CALL SpcDriver_DispatchPortTransfer
  MOV A,#$00
  MOV Y,A
  MOVW $AD,YA
  MOVW $BC,YA
  MOVW $BE,YA
  MOVW $C0,YA
  MOV $B8,A
  MOV $B9,A
  MOV $BA,A
  CLR1 $B1
  MOVW $AF,YA
  MOV $90,A
  SET7 $90
  MOV $97,A
  MOV $9C,A
  SET7 $9C
  MOV $A3,A
  MOVW $C9,YA
  MOVW $C2,YA
  MOV $C4,A
  MOVW $CB,YA
  MOV $7D,#$01
  MOV $7E,#$FF
  MOV $AC,#$FF
  BBS7 $B1,.clearEchoBuffer
  MOV $B3,A
.clearEchoBuffer:
  CALL SpcDriver_ClearEchoBuffer
  BBC3 $04,.readChannelStarts
  JMP .restartMainLoop
.readChannelStarts:
  MOV X,#$10
.copyChannelStarts:
  MOV A,SPC_SONG_HEADER+1+X
  MOV $0B+X,A
  DEC X
  BNE .copyChannelStarts
  MOV A,SPC_SONG_HEADER
  MOV $06,A
  MOV A,SPC_SONG_HEADER+1
  MOV $07,A
  MOV A,#$14
  MOV Y,#$1A
  SUBW YA,$06
  MOVW $06,YA
  MOV X,#$0E
  MOV $B2,#$80
  MOV A,SPC_SONG_HEADER+$12
  MOV Y,SPC_SONG_HEADER+$13
  MOVW $34,YA
.checkChannelEnd:
  MOV A,$0C+X
  MOV Y,$0D+X
  CMPW YA,$34
  BEQ .nextChannel
  OR $AD,$B2
  ADDW YA,$06
  MOV $0C+X,A
  MOV $0D+X,Y
  MOV A,#$FF
  MOV $FF88,A
  CALL SpcDriver_ResetChannelState
.nextChannel:
  DEC X
  DEC X
  LSR $B2
  BNE .checkChannelEnd
  MOV A,$B7
  AND A,#$F0
  XCN A
  MOV Y,#$11
  MUL YA
  MOV $84,A
  MOV A,$B6
  AND A,#$F0
  MOV $B5,A
  MOV A,$B7
  AND A,#$0F
  OR A,$B5
  MOV $B5,A
  MOV A,#$81
  MOV $B4,A
  CALL SpcDriver_SetMasterVolume
.restartMainLoop:
  MOV X,#$FF
  MOV SP,X
  MOV A,$FD
  JMP SpcDriver_MainLoop

SpcDriver_ResetChannelState:
  MOV A,X
  ASL A
  MOV $5C+X,A
  MOV A,#$00
  MOV $0120+X,A
  MOV $FD80+X,A
  MOV $FD81+X,A
  MOV $0121+X,A
  MOV $0140+X,A
  MOV $0141+X,A
  MOV $FDE0+X,A
  MOV $FDE1+X,A
  MOV $FD40+X,A
  MOV $FD61+X,A
  MOV $FC80+X,A
  INC A
  MOV $3C+X,A
  RET

; The external SFX directory has two little-endian sequence addresses per effect ID. Allocate one
; or two DSP voices accordingly.
SpcDriver_StartSoundEffect:
  MOV $2C,$B5
  MOV $2D,#$00
  ASL $2C
  ROL $2D
  ASL $2C
  ROL $2D
  MOV A,#$00
  MOV Y,#$2C
  ADDW YA,$2C
  MOVW $2C,YA
  MOV X,#$00
  MOV Y,#$01
  MOV A,($2C)+Y
  BNE .checkSecondChannel
  MOV Y,#$03
  MOV A,($2C)+Y
  BEQ .done
  DEC Y
  BRA .readSingleSequence
.checkSecondChannel:
  MOV Y,#$03
  MOV A,($2C)+Y
  BNE .allocateVoicePair
  MOV Y,#$00
.readSingleSequence:
  MOV A,($2C)+Y
  MOV $30,A
  INC Y
  MOV A,($2C)+Y
  MOV $31,A
  JMP SpcDriver_StartSingleEffect
.done:
  RET
.allocateVoicePair:
  MOV $B2,#$40
  MOV X,#$1C
  CALL SpcDriver_FindPlayingEffect
  MOV A,Y
  BEQ .checkPairCapacity
  CMP X,#$10
  BEQ .initializePair
  LSR $B2
  DEC X
  DEC X
  BRA .initializePair
.checkPairCapacity:
  CMP $AE,#$FE
  BCC .startPairSearch
  RET
.startPairSearch:
  MOV $B2,#$40
  MOV X,#$1C
.checkVoicePair:
  MOV A,$B2
  AND A,$AE
  BNE .nextPair
  MOV A,$B2
  ASL A
  AND A,$AE
  BEQ .initializePair
.nextPair:
  DEC X
  DEC X
  LSR $B2
  BNE .checkVoicePair
  RET
.initializePair:
  MOV A,$B2
  ASL $B2
  OR A,$B2
  TSET $00B0,A
  TCLR $00AF,A
  TCLR $00C9,A
  TCLR $00CA,A
  TCLR $00B8,A
  TCLR $00BA,A
  TCLR $00B9,A
  TCLR $00BD,A
  TCLR $00C1,A
  TCLR $00BF,A
  TCLR $00C3,A
  TSET $00AE,A
  INC X
  INC X
  MOV A,X
  LSR A
  AND A,#$07
  MOV Y,A
  MOV A,$B5
  MOV $FF80+Y,A
  MOV $FF7F+Y,A
  PUSH X
  CALL SpcDriver_DecodeEffectPan
  POP X
  MOV Y,#$03
.initializeChannel:
  MOV A,($2C)+Y
  MOV $0D+X,A
  DEC Y
  MOV A,($2C)+Y
  MOV $0C+X,A
  CALL SpcDriver_ResetChannelState
  INC $3C+X
  MOV A,#$64
  MOV $FC01+X,A
  MOV A,$B7
  MOV $FC41+X,A
  MOV A,$B6
  MOV $FC81+X,A
  MOV A,$B4
  MOV $FC60+X,A
  MOV A,$B5
  MOV $FC61+X,A
  PUSH Y
  MOV A,#$04
  CALL SpcHandler_Instrument
  POP Y
  DEC X
  DEC X
  LSR $B2
  DEC Y
  BPL .initializeChannel
  RET

; CPU commands $10-$1F use sixteen resident pointers. A zero high byte suppresses playback.
SpcDriver_StartResidentEffect:
  MOV A,X
  AND A,#$0F
  ASL A
  MOV Y,A
  MOV A,SpcTable_ResidentEffectStarts+1+Y
  BNE .setSequencePointer
  RET
.setSequencePointer:
  MOV $31,A
  MOV A,SpcTable_ResidentEffectStarts+Y
  MOV $30,A
  MOV $B5,#$FE
  MOV $B6,#$0F
  MOV $B7,#$80

SpcDriver_StartSingleEffect:
  MOV $B2,#$80
  MOV X,#$1E
  CALL SpcDriver_FindPlayingEffect
  MOV A,Y
  BNE .claimVoice
  CMP $AE,#$FF
  BEQ .done
  MOV $B2,#$80
  MOV X,#$1E
.findFreeVoice:
  MOV A,$B2
  AND A,$AE
  BEQ .claimVoice
  DEC X
  DEC X
  LSR $B2
  BRA .findFreeVoice
.claimVoice:
  MOV A,$B2
  TSET $00B0,A
  TCLR $00AF,A
  TCLR $00C9,A
  TCLR $00CA,A
  TCLR $00B8,A
  TCLR $00BA,A
  TCLR $00B9,A
  TCLR $00BD,A
  TCLR $00C1,A
  TCLR $00BF,A
  TCLR $00C3,A
  TSET $00AE,A
  MOV A,X
  LSR A
  AND A,#$07
  MOV Y,A
  MOV A,$B5
  MOV $FF80+Y,A
  PUSH X
  CALL SpcDriver_DecodeEffectPan
  POP X
  MOVW YA,$30
  MOV $0C+X,A
  MOV $0D+X,Y
  CALL SpcDriver_ResetChannelState
  INC $3C+X
  MOV A,#$04
  CALL SpcHandler_Instrument
  MOV A,#$64
  MOV $FC01+X,A
  MOV A,$B7
  MOV $FC41+X,A
  MOV A,$B6
  MOV $FC81+X,A
  MOV A,$B4
  MOV $FC60+X,A
  MOV A,$B5
  MOV $FC61+X,A
.done:
  RET

SpcDriver_DecodeEffectPan:
  MOV A,$B7
  XCN A
  AND A,#$F0
  BNE .setStart
  MOV A,#$80
.setStart:
  MOV $B5,A
  AND $B7,#$F0
  BNE .calculateDelta
  SET7 $B7
.calculateDelta:
  AND $B6,#$F0
  MOV A,$B7
  SETC
  SBC A,$B5
  PUSH P
  BCS .checkDuration
  EOR A,#$FF
  INC A
.checkDuration:
  MOV X,$B6
  BNE .divideDelta
  POP A
  BRA .done
.divideDelta:
  MOV Y,#$00
  DIV YA,X
  MOV $B5,A
  MOV A,#$00
  DIV YA,X
  MOV $B4,A
  POP P
  BCC .done
  EOR $B4,#$FF
  EOR $B5,#$FF
  INCW $B4
.done:
  RET

SpcDriver_FindPlayingEffect:
  MOV Y,#$08
  MOV A,$B5
.compareId:
  CMP A,$FF7F+Y
  BEQ .checkPriority
  DBNZ Y,.compareId
  BRA .done
.checkPriority:
  MOV A,$B6
  AND A,#$0F
  BEQ .discardCaller
  MOV $34,Y
  DEC $34
  ASL $34
  SET4 $34
  MOV A,X
  BRA .compareVoiceIndex
.advanceMask:
  LSR $B2
  DEC A
  DEC A
.compareVoiceIndex:
  CBNE $34,.advanceMask
  MOV X,A
  BRA .done
.discardCaller:
  POP A
  POP A
.done:
  RET

; Only $80-$8F and $F0-$FF reach this high-command table. $FE is intercepted by the transfer
; dispatcher.
SpcDriver_DispatchCpuCommand:
  CMP X,#$F0
  BCS .lookupHandler
  CMP X,#$90
  BCS .dispatch
.lookupHandler:
  MOV A,X
  AND A,#$1F
  ASL A
  MOV Y,A
  MOV A,SpcTable_CpuCommandHandlers+1+Y
  PUSH A
  MOV A,SpcTable_CpuCommandHandlers+Y
  PUSH A
.dispatch:
  RET

SpcDriver_ReportVolumeRamp:
  SET5 $B1

SpcDriver_SetMasterVolume:
  MOV A,$B5
  AND $B5,#$F0
  AND A,#$0F
  MOV Y,#$11
  MUL YA
  MOV $B6,A
  MOV $F5,$B5
  MOV Y,$B6
  MOV A,$B5
.applyDuration:
  MOV $8B,A
  BNE .calculateDelta
  MOV $84,Y
  MOV $83,A
  MOV $88,A
  MOV $87,A
  OR $C9,$AD
  BRA .done
.calculateDelta:
  MOV A,Y
  SETC
  SBC A,$84
  BEQ .applyDuration
  PUSH P
  BCS .divideDelta
  EOR A,#$FF
  INC A
.divideDelta:
  MOV X,$B5
  MOV Y,#$00
  DIV YA,X
  MOV $35,A
  MOV A,#$00
  DIV YA,X
  MOV $34,A
  MOVW YA,$34
  BNE .applyDirection
  INC $34
.applyDirection:
  POP P
  BCS .storeStep
  EOR $34,#$FF
  EOR $35,#$FF
  INCW $34
.storeStep:
  MOVW YA,$34
  MOVW $87,YA
  MOV $83,#$00
.done:
  RET

SpcDriver_SetTempoScale:
  MOV A,$B5
  AND A,#$07
  BEQ .biasScale
  BBC3 $B5,.scaleMagnitude
  DEC A
.scaleMagnitude:
  MOV Y,#$12
  MUL YA
  BBS3 $B5,.readDuration
.biasScale:
  EOR A,#$80
.readDuration:
  MOV $B6,A
  AND $B5,#$F0
  MOV Y,$B6
  MOV A,$B5
.applyDuration:
  MOV $97,A
  BNE .calculateDelta
  MOV $90,Y
  MOV $8F,A
  MOV $94,A
  MOV $93,A
  BRA .done
.calculateDelta:
  MOV A,Y
  SETC
  SBC A,$90
  BEQ .applyDuration
  PUSH P
  BCS .divideDelta
  EOR A,#$FF
  INC A
.divideDelta:
  MOV X,$B5
  MOV Y,#$00
  DIV YA,X
  MOV $35,A
  MOV A,#$00
  DIV YA,X
  MOV $34,A
  MOVW YA,$34
  BNE .applyDirection
  INC $34
.applyDirection:
  POP P
  BCS .storeStep
  EOR $34,#$FF
  EOR $35,#$FF
  INCW $34
.storeStep:
  MOVW YA,$34
  MOVW $93,YA
  MOV $8F,#$00
.done:
  RET

SpcDriver_SetPitchScale:
  INC $B4
  MOV A,$B5
  AND A,#$07
  BEQ .biasScale
  BBC3 $B5,.scaleMagnitude
  DEC A
.scaleMagnitude:
  MOV Y,#$12
  MUL YA
  BBS3 $B5,.readDuration
.biasScale:
  EOR A,#$80
.readDuration:
  MOV $B6,A
  AND $B5,#$F0
  MOV Y,$B6
  MOV A,$B5
.applyDuration:
  MOV $A3,A
  BNE .calculateDelta
  MOV $9C,Y
  MOV $9B,A
  MOV $A0,A
  MOV $9F,A
  OR $CA,$AD
  BRA .done
.calculateDelta:
  MOV A,Y
  SETC
  SBC A,$9C
  BEQ .applyDuration
  PUSH P
  BCS .divideDelta
  EOR A,#$FF
  INC A
.divideDelta:
  MOV X,$B5
  MOV Y,#$00
  DIV YA,X
  MOV $35,A
  MOV A,#$00
  DIV YA,X
  MOV $34,A
  MOVW YA,$34
  BNE .applyDirection
  INC $34
.applyDirection:
  POP P
  BCS .storeStep
  EOR $34,#$FF
  EOR $35,#$FF
  INCW $34
.storeStep:
  MOVW YA,$34
  MOVW $9F,YA
  MOV $9B,#$00
.done:
  RET

SpcDriver_SetPanMode:
  BBC0 $B4,.enable
  CLR0 $B1
  BRA .markVolumeDirty
.enable:
  SET0 $B1
.markVolumeDirty:
  MOV $C9,#$FF
  RET

SpcDriver_StopChannels:
  BBS1 $B4,.stopEffects
  MOV A,$AE
  EOR A,#$FF
  TSET $00B0,A
  TCLR $00AF,A
  TCLR $00B8,A
  TCLR $00BA,A
  TCLR $00B9,A
  MOV A,#$00
  MOV $AD,A
  MOV $CB,A
  MOV $BC,A
  MOV $C0,A
  MOV $BE,A
  CLR5 $B1
  BBS0 $B4,.done
.stopEffects:
  MOV A,$AE
  TSET $00B0,A
  TCLR $00AF,A
  TCLR $00B8,A
  TCLR $00BA,A
  TCLR $00B9,A
  CLR4 $B1
  MOV A,#$00
  MOV $AE,A
  MOV $BD,A
  MOV $C1,A
  MOV $BF,A
  MOV Y,#$08
  MOV A,#$FF
.clearEffectIds:
  MOV $FF7F+Y,A
  DBNZ Y,.clearEffectIds
.done:
  RET

SpcDriver_SetVolumeParameter:
  MOV $B3,$B5
  MOV $C9,#$FF
  RET

SpcDriver_LatchActiveMusicMask:
  MOV $C4,$AD
  RET

SpcDriver_SetRequestFlag:
  CLRC
  MOV A,#$FF
  ADC A,$B5
  MOV1 $00B1.3,C
  RET

SpcDriver_ToggleVoiceEnvelopes:
  BBS0 $B4,.enableAdsr
  MOV Y,#$05
.disableAdsr:
  MOV $F2,Y
  MOV A,$F3
  AND A,#$7F
  MOV $F3,A
  MOV A,Y
  CLRC
  ADC A,#$10
  MOV Y,A
  BPL .disableAdsr
  MOV X,#$00
  MOV Y,#$00
.clearVoiceLevels:
  MOV $F2,Y
  MOV $F3,X
  INC Y
  MOV $F2,Y
  MOV $F3,X
  MOV A,Y
  CLRC
  ADC A,#$0F
  MOV Y,A
  BPL .clearVoiceLevels
  MOVW YA,$AD
  BEQ .clearVoiceShadows
  MOVW $CB,YA
  MOVW YA,$00
  MOVW $AD,YA
.clearVoiceShadows:
  MOV $AF,A
  MOV Y,#$10
.clearNextShadow:
  MOV $00CC+Y,A
  DBNZ Y,.clearNextShadow
  BRA .done
.enableAdsr:
  MOV Y,#$05
.enableVoice:
  MOV $F2,Y
  MOV A,$F3
  OR A,#$80
  MOV $F3,A
  MOV A,Y
  CLRC
  ADC A,#$10
  MOV Y,A
  BPL .enableVoice
  MOVW YA,$CB
  BEQ .done
  MOV $C9,#$FF
  MOVW $AD,YA
  MOVW YA,$00
  MOVW $CB,YA
.done:
  RET

; Port 1 selects the transfer. Zero acknowledges and returns. The other selectors stack the
; handler ARAM address before RET.
SpcDriver_DispatchPortTransfer:
  MOV A,$F5
  MOV $04,A
  AND A,#$07
  MOV $F5,A
  BNE .lookupHandler
  MOV $F4,X
  BRA .dispatch
.lookupHandler:
  ASL A
  PUSH A
  MOVW YA,$F6
  MOVW $2C,YA
  POP Y
  MOV A,SpcTable_TransferHandlers+1+Y
  PUSH A
  MOV A,SpcTable_TransferHandlers+Y
  PUSH A
  MOV Y,#$00
  MOV X,$F4
  MOV $F4,X
.waitForData:
  CMP X,$F4
  BEQ .waitForData
  MOV X,$F4
.dispatch:
  RET

SpcDriver_ReceiveThreeBytes:
  MOV A,$F5
  MOV ($2C)+Y,A
  MOV $F4,X
  INC Y
  MOV A,$F6
  MOV ($2C)+Y,A
  INC Y
  MOV A,$F7
  MOV ($2C)+Y,A
  CLRC
  ADC $2C,#$03
  ADC $2D,#$00
  MOV Y,#$00
.waitForNext:
  CMP X,$F4
  BEQ .waitForNext
  MOV X,$F4
  BNE SpcDriver_ReceiveThreeBytes
  BRA SpcDriver_DispatchPortTransfer

SpcDriver_ReceiveTwoBytes:
  MOV A,$F6
  MOV ($2C)+Y,A
  MOV $F4,X
  INC Y
  MOV A,$F7
  MOV ($2C)+Y,A
  INCW $2C
  INCW $2C
  DEC Y
.waitForNext:
  CMP X,$F4
  BEQ .waitForNext
  MOV X,$F4
  BNE SpcDriver_ReceiveTwoBytes
  BRA SpcDriver_DispatchPortTransfer

SpcDriver_ReceiveOneByte:
  MOV $F4,X
  MOV A,$F7
  MOV ($2C)+Y,A
  INCW $2C
.waitForNext:
  CMP X,$F4
  BEQ .waitForNext
  MOV X,$F4
  BNE SpcDriver_ReceiveOneByte
  BRA SpcDriver_DispatchPortTransfer

SpcDriver_AcknowledgeTransfer:
  MOV $F4,X
.waitForNext:
  CMP X,$F4
  BEQ .waitForNext
  MOV X,$F4
  BNE SpcDriver_AcknowledgeTransfer
  JMP SpcDriver_DispatchPortTransfer

SpcDriver_CopyAramBlock:
  MOVW YA,$F6
  MOVW $2E,YA
  MOV $F4,X
.waitForLength:
  CMP X,$F4
  BEQ .waitForLength
  MOV X,$F4
  MOVW YA,$F6
  MOVW $34,YA
  MOV $F4,X
  MOV Y,#$00
.copyByte:
  MOV A,($2C)+Y
  MOV ($2E)+Y,A
  INC Y
  BNE .decrementLength
  INC $2D
  INC $2F
.decrementLength:
  DECW $34
  BNE .copyByte
.waitForCommand:
  CMP X,$F4
  BEQ .waitForCommand
  MOV X,$F4
  BEQ .dispatchNext
  MOVW YA,$F6
  MOVW $2C,YA
  MOV $F4,X
.waitForNextBlock:
  CMP X,$F4
  BEQ .waitForNextBlock
  MOV X,$F4
  BRA SpcDriver_CopyAramBlock
.dispatchNext:
  JMP SpcDriver_DispatchPortTransfer

SpcDriver_SetTimerRate:
  NOT1 $00B4.1
  MOV1 C,$00B4.1
  MOV1 $00B1.1,C
  BCS .useFastRate
  MOV A,#$24
  BRA .restartTimer
.useFastRate:
  MOV A,#$01
.restartTimer:
  MOV $F1,#$00
  MOV $FA,A
  MOV $F1,#$01
  RET

SpcDriver_SelectDspReport:
  MOV A,#$FF
  MOV Y,#$FE
  CMPW YA,$B4
  BNE .disable
  MOV A,#$FD
  MOV Y,#$FC
  CMPW YA,$B6
  BNE .disable
  SET7 $B1
  BRA .done
.disable:
  CLR7 $B1
.done:
  RET

SpcDriver_IgnoreCpuCommand:
  RET

; Disable echo writes, mute the echo path, set the delay and calculate the ARAM start page.
SpcDriver_ConfigureEcho:
  MOV $F2,#$6C
  MOV A,$F3
  OR A,#$20
  MOV $F3,A
  MOV A,#$00
  MOV Y,#$4D
  CALL SpcDriver_WriteDspRegister
  MOV Y,#$0D
  CALL SpcDriver_WriteDspRegister
  MOV Y,#$2C
  CALL SpcDriver_WriteDspRegister
  MOV Y,#$3C
  CALL SpcDriver_WriteDspRegister
  MOV Y,#$7D
  MOV $F2,Y
  MOV A,$F3
  AND A,#$0F
  MOV $E0,A
  MOV A,$DF
  CALL SpcDriver_WriteDspRegister
  MOV Y,A
  BNE SpcDriver_SetEchoStartPage
  INC A

SpcDriver_SetEchoStartPage:
  ASL A
  ASL A
  ASL A
  EOR A,#$FF
  INC A
  CLRC
  ADC A,#$FA
  MOV Y,#$6D
  CALL SpcDriver_WriteDspRegister
  MOV $E2,A
  MOV $E1,#$00
  MOV $F1,#$01
  MOV $FB,#$80
  MOV $F1,#$03
  MOV A,$FE
  RET

; Clear the echo buffer page by page, synchronize with timer 1 and write eight FIR coefficients.
SpcDriver_ClearEchoBuffer:
  MOV A,#$00
  MOV Y,A

SpcDriver_ClearEchoBufferPage:
  MOV ($E1)+Y,A
  INC Y
  BNE SpcDriver_ClearEchoBufferPage
  INC $E2
  CMP $E2,#$FA
  BNE SpcDriver_ClearEchoBufferPage
  MOV A,$FE
  BRA .testOldDelay
.waitForOldDelay:
  MOV Y,$FE
  BEQ .waitForOldDelay
  INC A
.testOldDelay:
  CMP A,$E0
  BCC .waitForOldDelay
  MOV $F2,#$6C
  MOV A,$F3
  AND A,#$DF
  MOV $F3,A
  MOV A,$FE
  BRA .testNewDelay
.waitForNewDelay:
  MOV Y,$FE
  BEQ .waitForNewDelay
  INC A
.testNewDelay:
  CMP A,$DF
  BCC .waitForNewDelay
  MOV A,$A7
  MOV Y,#$2C
  CALL SpcDriver_WriteDspRegister
  MOV Y,#$3C
  CALL SpcDriver_WriteDspRegister
  AND $C7,#$03
  MOV A,$C7
  ASL A
  ASL A
  ASL A
  MOV Y,A
  MOV X,#$0F
.writeFirTap:
  MOV A,SpcTable_EchoFirCoefficients+Y
  MOV $F2,X
  MOV $F3,A
  INC Y
  MOV A,X
  CLRC
  ADC A,#$10
  MOV X,A
  BPL .writeFirTap
  MOV Y,#$0D
  MOV A,$C8
  JMP SpcDriver_WriteDspRegister

; Read four voice envelopes per call and publish the packed levels through the CPU ports.
SpcDriver_ReportVoiceLevels:
  MOV A,#$34
  MOV $39,A
  MOV A,#$CD
  MOV $03,#$00
  BBS2 $B1,.selectHighVoices
  MOV $B2,#$09
  BRA .setLevelRange
.selectHighVoices:
  MOV $B2,#$49
  CLRC
  ADC A,#$08
  SET7 $03
.setLevelRange:
  MOV $3A,A
  CLRC
  ADC A,#$08
  MOV $02,A
.readVoiceEnvelope:
  MOV X,$3A
  MOV Y,$B2
  MOV $F2,Y
  MOV Y,$F3
  PUSH Y
  MOV A,(X+)
  MUL YA
  MOV A,Y
  AND A,#$70
  MOV $38,A
  POP Y
  MOV A,(X+)
  MUL YA
  MOV A,Y
  MOV $3A,X
  MOV X,$39
  XCN A
  AND A,#$07
  OR A,$38
  OR A,$03
  MOV (X+),A
  MOV $39,X
  CLRC
  ADC $B2,#$10
  CMP $3A,$02
  BNE .readVoiceEnvelope
  MOVW YA,$34
  MOVW $F4,YA
  MOVW YA,$36
  MOVW $F6,YA
  EOR $B1,#$04
  RET

; Advance the global volume, tempo and pitch ramps when their remaining tick counts are nonzero.
SpcDriver_AdvanceGlobalRamps:
  MOV A,$8B
  BEQ .advanceTempo
  DEC $8B
  MOVW YA,$87
  ADDW YA,$83
  CMP Y,$84
  MOVW $83,YA
  BEQ .advanceTempo
  OR $C9,$AD
.advanceTempo:
  MOV A,$97
  BEQ .advancePitch
  DEC $97
  MOVW YA,$93
  ADDW YA,$8F
  MOVW $8F,YA
.advancePitch:
  MOV A,$A3
  BEQ .done
  DEC $A3
  MOVW YA,$9F
  ADDW YA,$9B
  CMP Y,$9C
  MOVW $9B,YA
  BEQ .done
  OR $CA,$AD
.done:
  RET
base off
arch 65816

; Port-transfer handler PCs in the uploaded ARAM image.
dataStruct SpcDriverTransferTable, {
  handlers = [
    SpcDriver_AcknowledgeTransfer, SpcDriver_ReceiveOneByte, SpcDriver_ReceiveTwoBytes,
    SpcDriver_ReceiveThreeBytes, SpcDriver_AcknowledgeTransfer,
    SpcDriver_AcknowledgeTransfer, SpcDriver_AcknowledgeTransfer,
    SpcDriver_CopyAramBlock
  ]
}

; Command dispatch, note parameters, echo filters and three resident sound effects.
dataStruct SpcDriverSequenceTables, {
  sequence_handlers = [
    SpcHandler_ChannelVolume, SpcHandler_VolumeRamp, SpcHandler_Pan, SpcHandler_PanRamp,
    SpcHandler_DelayedPitchParameter, SpcHandler_Vibrato, SpcHandler_VibratoOff,
    SpcHandler_Tremolo, SpcHandler_TremoloOff, SpcHandler_PitchSlide,
    SpcHandler_PitchSlideOff, SpcHandler_NoiseClock, SpcHandler_NoiseOn,
    SpcHandler_NoiseOff, SpcHandler_EchoOn, SpcHandler_EchoOff,
    SpcHandler_PitchModulationOn, SpcHandler_PitchModulationOff, SpcHandler_Octave,
    SpcHandler_OctaveIncrement, SpcHandler_OctaveDecrement, SpcHandler_Transpose,
    SpcHandler_TransposeAdd, SpcHandler_NoteGateParameter, SpcHandler_Instrument,
    SpcHandler_ADSRAttack, SpcHandler_ADSRDecay, SpcHandler_ADSRSustainLevel,
    SpcHandler_ADSRSustainRate, SpcHandler_ReloadInstrumentADSR, SpcHandler_LoopStart,
    SpcHandler_LoopEnd, SpcHandler_ChannelEnd, SpcHandler_Tempo, SpcHandler_TempoRamp,
    SpcHandler_ConsumedNoOp, SpcHandler_ConsumedNoOpF6, SpcHandler_ConsumedNoOpF7,
    SpcHandler_GlobalVolume, SpcHandler_BranchOnPassCount, SpcHandler_Jump,
    SpcHandler_ConditionalJump, SpcHandler_ResetPassCount, SpcHandler_FF88Parameter,
    SpcHandler_ChannelEnd, SpcHandler_ChannelEnd
  ],
  sequence_argument_counts = [
    $01, $02, $01, $02, $02, $03, $00, $03, $00, $02, $00, $01, $00, $00, $00, $00, $00,
    $00, $01, $00, $00, $01, $01, $01, $01, $01, $01, $01, $01, $00, $01, $00, $00, $01,
    $02, $01, $02, $02, $01, $03, $02, $02, $00, $01, $00, $00
  ],
  cpu_command_handlers = [
    SpcDriver_SetMasterVolume, SpcDriver_IgnoreCpuCommand, SpcDriver_IgnoreCpuCommand,
    SpcDriver_ReportVolumeRamp, SpcDriver_IgnoreCpuCommand, SpcDriver_IgnoreCpuCommand,
    SpcDriver_SetTempoScale, SpcDriver_IgnoreCpuCommand, SpcDriver_IgnoreCpuCommand,
    SpcDriver_SetPitchScale, SpcDriver_IgnoreCpuCommand, SpcDriver_IgnoreCpuCommand,
    SpcDriver_IgnoreCpuCommand, SpcDriver_IgnoreCpuCommand, SpcDriver_IgnoreCpuCommand,
    SpcDriver_IgnoreCpuCommand, SpcDriver_StopChannels, SpcDriver_StopChannels,
    SpcDriver_StopChannels, SpcDriver_SetPanMode, SpcDriver_SetPanMode,
    SpcDriver_SetVolumeParameter, SpcDriver_ToggleVoiceEnvelopes,
    SpcDriver_ToggleVoiceEnvelopes, SpcDriver_SetTimerRate, SpcDriver_SetTimerRate,
    SpcDriver_SetTimerRate, SpcDriver_LatchActiveMusicMask, SpcDriver_SetRequestFlag,
    SpcDriver_IgnoreCpuCommand, SpcDriver_IgnoreCpuCommand, SpcDriver_SelectDspReport
  ],
  semitone_pitch = [$0879, $08FA, $0983, $0A14, $0AAD, $0B50, $0BFC, $0CB2, $0D74, $0E41, $0F1A, $1000],
  stored_pitch_step = $10F3,
  echo_fir_coefficients = [
    $7F, $00, $00, $00, $00, $00, $00, $00, $0C, $21, $2B, $2B, $13, $FE, $F3, $F9, $58,
    $BF, $DB, $F0, $FE, $07, $0C, $0C, $34, $33, $00, $D9, $E5, $01, $FC, $EB
  ],
  note_duration_ticks = [$C0, $90, $60, $40, $48, $30, $20, $24, $18, $10, $0C, $08, $06, $04, $03],
  resident_effect_starts = [
    SpcSequence_ResidentEffect10, SpcSequence_ResidentEffect11,
    SpcSequence_ResidentEffect12, $0000, $0000, $0000, $0000, $0000, $0000, $0000,
    $0000, $0000, $0000, $0000, $0000, $0000
  ],
  resident_effect_10 = [$D2, $FF, $EA, $03, $E4, $08, $D6, $28, $74, $D7, $00, $04, $FF, $56, $F2],
  resident_effect_11 = [$D2, $FF, $EA, $00, $E4, $04, $D7, $00, $00, $FF, $D6, $04, $0C, $0B, $1B, $F2],
  resident_effect_12 = [
    $D2, $FF, $EA, $03, $E4, $07, $D7, $00, $18, $DD, $94, $D6, $18, $7E, $EE, $14, $71,
    $F2
  ],
  dsp_tick_registers = [$4C, $5C, $2D, $3D, $4D, $6C],
  dsp_tick_sources = [$AF, $B0, $BA, $B9, $B8, $BB]
}
