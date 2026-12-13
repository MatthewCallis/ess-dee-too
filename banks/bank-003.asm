; Generated bank 003.

org $C30000

APU_IPL_BootstrapEntry:
  JMP.w (APU_IPL_Bootstrap & $FFFF)

AudioEntryBootPadding:
  db $EA

; Long-call trampoline to AudioProcessRequest. The shared processor owns CPU context preservation
; and synchronous SPC waits; this entry adds no queue, validation or timeout.
AudioProcessRequestEntry:
  JMP.w (AudioProcessRequest & $FFFF)

AudioEntryRequestPadding:
  db $EA

dataStructs SpcIplSourceOffsets
  ; IPL segment 0, SPC driver and sequence command tables. 5,016 payload bytes. Upload destination
  ; $0200.
  [0] = { offset = (SpcIplSegment0.payload_bytes & $FFFF) }
  ; IPL segment 1, resident sound-effect pointers and bytecode. 7,168 payload bytes. Upload
  ; destination $2C00.
  [1] = { offset = (SpcIplSegment1.payload_bytes & $FFFF) }
  ; IPL segment 2, eleven resident BRR samples. 1,521 payload bytes. Upload destination $4800.
  [2] = { offset = (SpcIplSegment2.payload_bytes & $FFFF) }
  ; IPL segment 3, resident sample start and loop directory. 44 payload bytes. Upload destination
  ; $1900.
  [3] = { offset = (SpcIplSegment3.payload_bytes & $FFFF) }
  ; IPL segment 4, initial SPC parameter block for ARAM $1880. 24 payload bytes. Upload destination
  ; $1880.
  [4] = { offset = (SpcIplSegment4.payload_bytes & $FFFF) }
  ; IPL segment 5, initial SPC parameter block for ARAM $1800. 24 payload bytes. Upload destination
  ; $1800.
  [5] = { offset = (SpcIplSegment5.payload_bytes & $FFFF) }
endDataStructs

dataStructs SpcIplAramDestinations
  ; IPL segment 0, SPC driver and sequence command tables. 5,016 payload bytes. Payload header at
  ; $C30748.
  [0] = { address = SPC_DRIVER_BASE }
  ; IPL segment 1, resident sound-effect pointers and bytecode. 7,168 payload bytes. Payload header
  ; at $C32137.
  [1] = { address = SPC_SFX_DIRECTORY }
  ; IPL segment 2, eleven resident BRR samples. 1,521 payload bytes. Payload header at $C31AE2.
  [2] = { address = SPC_RESIDENT_BRR_BASE }
  ; IPL segment 3, resident sample start and loop directory. 44 payload bytes. Payload header at
  ; $C320D5.
  [3] = { address = SPC_SAMPLE_DIRECTORY }
  ; IPL segment 4, initial SPC parameter block for ARAM $1880. 24 payload bytes. Payload header at
  ; $C32103.
  [4] = { address = SPC_INITIAL_PARAMETERS_1880 }
  ; IPL segment 5, initial SPC parameter block for ARAM $1800. 24 payload bytes. Payload header at
  ; $C3211D.
  [5] = { address = SPC_INITIAL_PARAMETERS_1800 }
endDataStructs

; Bank-local offsets to the sequence, BRR, sample-parameter and instrument directories.
struct AudioDirectory $0
  .sequence_pointers: dw
  .sample_pointers: dw
  .sample_loops: dw
  .sample_adsr: dw
  .sample_pitch: dw
  .sequence_instruments: dw
endstruct

dataStruct StoredAudioDirectory: AudioDirectory, {
  sequence_pointers = (SequencePointers & $FFFF),
  sample_pointers = (SamplePointers & $FFFF),
  sample_loops = (BrrSampleLoopOffsets.values & $FFFF),
  sample_adsr = (BrrSampleAdsrParameters.values & $FFFF),
  sample_pitch = (BrrSamplePitchParameters.values & $FFFF),
  sequence_instruments = (Sequence00InstrumentSampleIds & $FFFF)
}

; The 65816 sends six cartridge blocks through APUIO0-3. The SPC700 console IPL receives them,
; then jumps to the uploaded game driver at ARAM $0200.
APU_IPL_Bootstrap:
  PHB
  PHD
  PHP
  REP #$20
  REP #$10
  PHA
  PHX
  PHY
  SEP #$20
  LDA.b #$00
  PHA
  PLB
  LDX.w #(RAM_AUDIO_REQUEST & $FFFF)
  PHX
  PLD
  LDX.w #$BBAA
  LDY.w #$0800
Audio_IPL_PollBootstrapWithinTimeout:
  CPX.w APUIO0
  BEQ Audio_IPL_WaitForBootstrapReady
  DEY
  BNE Audio_IPL_PollBootstrapWithinTimeout
  LDY.b AudioSampleCacheControlWork.initial_sample_end
  BEQ Audio_IPL_WaitForBootstrapReady
  CPY.b AudioResidentSampleWork.aram_starts
  BNE Audio_IPL_WaitForBootstrapReady
  LDA.b #$F0
  CMP.b AudioRequestWork.command
  BNE Audio_IPL_WaitForBootstrapReady
  LDA.b #$08
  STA.w APUIO1
  LDA.b #$00
  STA.w APUIO0
  LDX.w #$00F0
Audio_IPL_ClearRequestBuffer:
  STA.w (RAM_AUDIO_REQUEST - 1) & $FFFF,x
  DEX
  BNE Audio_IPL_ClearRequestBuffer
  LDY.b AudioSampleCacheControlWork.initial_sample_end
  STY.b AudioResidentSampleWork.aram_starts
  DEC
  STA.b AudioRequestWork.cached_id
  LDA.b #$F0
  STA.b AudioRequestWork.command
  JMP.w (AudioConsumeRequest & $FFFF)

Audio_IPL_WaitForBootstrapReady:
  CPX.w APUIO0
  BNE Audio_IPL_WaitForBootstrapReady
  LDX.w #$0000
  LDA.l SpcIplAramDestinations[0].address
  STA.w APUIO2
  LDA.l (SpcIplAramDestinations[0].address + $1)
  STA.w APUIO3
  LDA.b #$CC
  STA.w APUIO1
  STA.w APUIO0

Audio_IPL_WaitForInitialPortAck:
  CMP.w APUIO0
  BNE Audio_IPL_WaitForInitialPortAck

Audio_IPL_BeginSourceSegment:
  LDA.b #$00
  XBA
  LDA.l SpcIplSourceOffsets[0].offset,x
  STA.b AudioIplTransferWork.segment_pointer
  LDA.l (SpcIplSourceOffsets[0].offset + $1),x
  STA.b (AudioIplTransferWork.segment_pointer + 1)
  LDA.b #$C3
  STA.b (AudioIplTransferWork.segment_pointer + 2)
  LDY.w #$0000
  LDA.b [AudioIplTransferWork.segment_pointer],y
  CLC
  ADC.b #sizeof(AudioLengthHeader)
  STA.b AudioIplTransferWork.segment_end
  INY
  LDA.b [AudioIplTransferWork.segment_pointer],y
  ADC.b #$00
  STA.b (AudioIplTransferWork.segment_end + 1)
  INY

Audio_IPL_WriteSourceByte:
  LDA.b [AudioIplTransferWork.segment_pointer],y
  STA.w APUIO1
  XBA
  STA.w APUIO0

Audio_IPL_WaitForByteAck:
  CMP.w APUIO0
  BNE Audio_IPL_WaitForByteAck
  INC
  XBA
  INY
  CPY.b AudioIplTransferWork.segment_end
  BNE Audio_IPL_WriteSourceByte
  XBA
  INC
  INC
  INC
  BNE Audio_IPL_AdvanceSegment
  INC

Audio_IPL_AdvanceSegment:
  INX
  INX
  CPX.w #bytesof(SpcIplSourceOffsets)
  BEQ Audio_IPL_BeginFinalHandoff
  XBA
  LDA.l SpcIplAramDestinations[0].address,x
  STA.w APUIO2
  LDA.l (SpcIplAramDestinations[0].address + $1),x
  STA.w APUIO3
  XBA
  STA.w APUIO1
  STA.w APUIO0

Audio_IPL_WaitForSegmentAck:
  CMP.w APUIO0
  BNE Audio_IPL_WaitForSegmentAck
  BRA Audio_IPL_BeginSourceSegment

Audio_IPL_BeginFinalHandoff:
  LDY.w #SPC_DRIVER_BASE
  STY.w APUIO2
  XBA
  LDA.b #$00
  STA.w APUIO1
  XBA
  STA.w APUIO0

Audio_IPL_WaitForFinalHandoffAck:
  CMP.w APUIO0
  BNE Audio_IPL_WaitForFinalHandoffAck
  XBA
  STA.w APUIO0
  LDX.w #$0100

Audio_IPL_ClearHandshakeScratch:
  STA.w (RAM_AUDIO_REQUEST - 1) & $FFFF,x
  DEX
  BNE Audio_IPL_ClearHandshakeScratch
  LDA.b #$FF
  STA.b AudioRequestWork.cached_id
  REP #$20
  LDA.l SpcIplSegment2.payload_bytes
  CLC
  ADC.w #SPC_RESIDENT_BRR_BASE
  STA.b AudioSampleCacheControlWork.initial_sample_end
  STA.b AudioResidentSampleWork.aram_starts
  LDX.w #$0800

Audio_IPL_DelayBeforeRequestEnable:
  DEX
  BNE Audio_IPL_DelayBeforeRequestEnable
  SEP #$20
  LDA.b #$00
  STA.b (RAM_AUDIO_REQUEST + $FA) & $FF
  LDA.b #$C3
  STA.b (RAM_AUDIO_REQUEST + $FB) & $FF
  LDA.b #$02
  STA.b AudioSampleCacheControlWork.configuration_first_byte
  BNE Audio_IPL_InitializeRequestHandshake
  INC

Audio_IPL_InitializeRequestHandshake:
  ASL
  ASL
  ASL
  EOR.b #$FF
  INC
  CLC
  ADC.b #$FA
  STA.b (AudioSampleCacheControlWork.aram_ceiling + 1)
  STZ.b AudioSampleCacheControlWork.aram_ceiling
  BRA AudioRestoreRequestContext

; Save DB,D,P and full A/X/Y, select DB $00 and D $1E00, then consume and clear the command byte.
; Zero returns. Command $01 enters cached sequence selection. Positive $70..$7F replace all four
; request bytes from sixteen ROM presets and redispatch within the same saved CPU frame. Commands
; $02..$6F and $80..$FF use the ordinary SPC handshake. Restore saved registers and widths on exit,
; but PLD/PLB occur after PLP: final N/Z describe restored DB rather than the saved flags. The
; sequence loader has additional transfer/scratch lifetimes beyond the direct request paths.
;
; Pseudocode:
; ```c
; save_cpu_context();
; select_audio_direct_page();
; for (;;) {
;   uint8_t command = audio_request.command;
;   audio_request.command = 0;
;   if (command == 0) break;
;   if (command == AUDIO_COMMAND_SEQUENCE) {
;     load_requested_sequence();
;     break;
;   }
;   if (command >= AUDIO_PRESET_COMMAND_FIRST && command < 0x80) {
;     audio_request = AudioRequestPresets[command & AUDIO_PRESET_INDEX_MASK];
;     continue;
;   }
;   send_port_command(command);
;   break;
; }
; restore_cpu_context();
; ```
AudioProcessRequest:
  PHB
  PHD
  PHP
  REP #$20
  REP #$10
  PHA
  PHX
  PHY
  SEP #$20
  LDA.b #$00
  PHA
  PLB
  LDX.w #AUDIO_REQUEST_DIRECT_PAGE
  PHX
  PLD

; Internal redispatch point with DB $00 / D $1E00 and an existing saved CPU frame. Read command then
; clear its RAM byte before routing. Preset translation returns here without nesting another
; context-save frame. The sign test precedes the $70 comparison, so $80..$FF remain ordinary port
; commands.
AudioConsumeRequest:
  SEP #$20
  LDA.b AudioRequestWork.command
  STZ.b AudioRequestWork.command
  BEQ AudioRestoreRequestContext
  BMI AudioDispatch_OrdinaryCommand
  CMP.b #AUDIO_COMMAND_SEQUENCE
  BEQ AudioLoadRequestedSequence
  CMP.b #AUDIO_PRESET_COMMAND_FIRST
  BCS AudioDispatchPresetRequest

AudioDispatch_OrdinaryCommand:
  JMP.w (AudioSendPortCommand & $FFFF)

; Internal positive $70..$7F branch to AudioExpandRequestPreset. The command is still in A8; the
; shared context frame and D $1E00 remain active. This path translates a request rather than
; rejecting a high command.
AudioDispatchPresetRequest:
  JMP.w (AudioExpandRequestPreset & $FFFF)

; Restore full Y/X/A, then P,D,DB and return long. Restoring D and DB after P overwrites N/Z; DB
; supplies their final values. Carry, overflow, interrupt, decimal and width bits come from saved P.
; A caller must not assume the original N/Z survive.
AudioRestoreRequestContext:
  REP #$20
  REP #$10
  PLY
  PLX
  PLA
  PLP
  PLD
  PLB
  RTL

; Compare the word made from song ID and parameter 2 low nibble with cached bytes 1E05/06 before any
; port transaction. An equal pair skips the entire load, including a changed parameter 3. Otherwise
; synchronize any requested release/configuration handshake, preserve eligible prior configuration,
; cache the request, send sequence configuration and upload the selected sequence before reconciling
; BRR samples. Equal song/configuration requests leave the existing SPC sequence running.
;
; Pseudocode:
; ```c
; selection = request.id | ((request.parameter2 & 0x0F) << 8);
; if (selection == cached_song_and_configuration) return;
; if (apu_port_2 != 0 && (request.parameter2 & 0xF0) != 0) {
;   synchronize_release_configuration();
; }
; if ((cached_song_id & 0x80) == 0) {
;   preserve_previous_configuration();
; }
; cache_requested_configuration();
; synchronize_and_send_sequence_configuration();
; upload_sequence(resolve_requested_sequence_pointer());
; reconcile_sequence_samples();
; ```
AudioLoadRequestedSequence:
  SEP #$20
  XBA
  LDA.b AudioRequestWork.parameter2
  AND.b #AUDIO_CONFIGURATION_INDEX_MASK
  PHA
  LDA.b AudioRequestWork.id
  PHA
  PLX

; Compare the requested word ID|(parameter 2 low nibble<<8) with the full cached word at
; $1E05/$1E06. Equality returns before any SPC port access, ignoring parameter 3 and parameter 2
; high bits. Cached configuration is not itself masked: a nonzero high nibble prevents equality. A
; mismatch continues into release/configuration and sequence/sample upload.
AudioCompareCachedSelection:
  CPX.b AudioRequestWork.cached_id
  BEQ AudioRestoreRequestContext
  LDA.w APUIO2
  BEQ AudioSequence_PreservePreviousSelection
  LDA.b AudioRequestWork.parameter2
  AND.b #AUDIO_SEQUENCE_RELEASE_MASK
  BEQ AudioSequence_PreservePreviousSelection
  STA.w APUIO1
  LDA.b #AUDIO_SPC_SEQUENCE_RELEASE_COMMAND

AudioSequence_WaitForReleaseReady:
  CMP.w APUIO0
  BEQ AudioSequence_WaitForReleaseReady
  STA.w APUIO0

AudioSequence_WaitForReleaseAck:
  CMP.w APUIO0
  BNE AudioSequence_WaitForReleaseAck
  LDA.b #$00
  STA.w APUIO0

AudioSequence_PreservePreviousSelection:
  LDA.b AudioRequestWork.cached_id
  BMI AudioSequence_PublishRequestPacket
  STA.b AudioRequestWork.previous_id
  LDX.b AudioRequestWork.cached_configuration
  STX.b AudioRequestWork.previous_configuration

AudioSequence_PublishRequestPacket:
  LDA.b AudioRequestWork.id
  STA.w APUIO1
  STA.b AudioRequestWork.cached_id
  LDA.b AudioRequestWork.parameter2
  STA.w APUIO2
  AND.b #AUDIO_CONFIGURATION_INDEX_MASK
  STA.b AudioRequestWork.cached_configuration
  LDA.b AudioRequestWork.parameter3
  STA.w APUIO3
  STA.b AudioRequestWork.cached_parameter3

AudioSequence_WaitForCommandConsumed:
  LDA.w APUIO1
  BNE AudioSequence_WaitForCommandConsumed
  XBA

AudioSequence_WaitForConfigToken:
  CMP.w APUIO0
  BEQ AudioSequence_WaitForConfigToken
  STA.w APUIO0

AudioSequence_WaitForConfigAck:
  CMP.w APUIO0
  BNE AudioSequence_WaitForConfigAck
  INC
  XBA
  JSR.w (AudioSendSequenceConfiguration & $FFFF)
  LDA.b #AUDIO_SPC_WORD_TRANSFER_COMMAND
  STA.w APUIO1
  LDA.b AudioSampleCacheControlWork.large_sequence_transfer
  BEQ AudioSequence_BeginPayloadTransfer
  JSR.w (Audio_SendEightSynchronousDataPairs & $FFFF)

AudioSequence_BeginPayloadTransfer:
  LDX.w #AUDIO_SEQUENCE_ARAM_BASE
  STX.w APUIO2
  XBA
  STA.w APUIO0

; Internal song-load block: wait for APUIO0 to acknowledge the selected transfer destination, mask
; the cached song index to a byte, multiply by three, and read the selected C33D39 long pointer.
; Keep the source bank in D+16 while moving the low word into Y and clearing D+14/+15. Seven
; retained loads match the preceding command-1 requests.
Audio_SelectRequestedSequencePointer:
  CMP.w APUIO0
  BNE Audio_SelectRequestedSequencePointer
  REP #$20
  LDA.b AudioRequestWork.cached_id
  AND.w #$00FF
  PHA
  ASL
  STA.b AudioRomDirectoryIndexWork.pointer_index_doubled
  PLA
  CLC
  ADC.b AudioRomDirectoryIndexWork.pointer_index_doubled
  TAX
  SEP #$20
  LDA.l SequencePointers[0].address,x
  STA.b AudioRomTransferWork.source_pointer
  LDA.l (SequencePointers[0].address + $1),x
  STA.b (AudioRomTransferWork.source_pointer + $01) & $FF
  LDA.l (SequencePointers[0].address + $2),x
  STA.b (AudioRomTransferWork.source_pointer + $02) & $FF
  LDY.b AudioRomTransferWork.source_pointer
  STZ.b AudioRomTransferWork.source_pointer
  STZ.b (AudioRomTransferWork.source_pointer + $01) & $FF

; Read the two little-endian sequence-header bytes with 8-bit A and a 16-bit stack transfer into X.
; Advance Y past both bytes, with bank carry on wrapping low source offsets. In all six
; independently bounded records, header+2 reaches the next physical sequence pointer; X is the
; logical payload byte length, not the actual number of port writes.
Audio_ReadSequencePayloadLength:
  LDA.b [AudioRomTransferWork.source_pointer],y
  XBA
  INY
  BNE AudioSequence_ReadHeaderHighByte
  INC.b (AudioRomTransferWork.source_pointer + $02) & $FF

AudioSequence_ReadHeaderHighByte:
  LDA.b [AudioRomTransferWork.source_pointer],y
  PHA
  INY
  BNE AudioSequence_StorePayloadLength
  INC.b (AudioRomTransferWork.source_pointer + $02) & $FF

AudioSequence_StorePayloadLength:
  XBA
  PHA
  PLX
  STZ.b AudioSampleCacheControlWork.large_sequence_transfer
  CPX.w #AUDIO_LARGE_SEQUENCE_THRESHOLD
  BCC AudioSequence_InitializeTransferToken
  INC.b AudioSampleCacheControlWork.large_sequence_transfer

AudioSequence_InitializeTransferToken:
  LDA.b #AUDIO_SEQUENCE_FIRST_TOKEN
  XBA

; Internal upload loop with 8-bit A and 16-bit X/Y. Send consecutive source bytes to APUIO2/APUIO3,
; advance Y with source-bank carry, publish the alternating token through APUIO0 and wait for its
; echo. Increment the token, skipping zero. Decrement X twice and continue while nonnegative; this
; transfers 2*(floor(length/2)+1) bytes, including one byte beyond odd payloads or two beyond even
; payloads. Seven complete physical windows verify the ROM reads and matching writes. Overreads do
; not belong to the current logical ROM owner.
;
; Pseudocode:
; ```c
; do {
;   port2 = read_source_byte_and_advance();
;   port3 = read_source_byte_and_advance();
;   port0 = token;
;   wait_for_port0_echo(token);
;   token++;
;   if (token == 0) {
;     token++;
;   }
;   remaining = (remaining - 2) & 0xFFFF;
; } while ((remaining & 0x8000) == 0);
; ```
Audio_UploadSequenceWords:
  LDA.b [AudioRomTransferWork.source_pointer],y
  STA.w APUIO2
  INY
  BNE AudioSequence_ReadPayloadByte0
  INC.b (AudioRomTransferWork.source_pointer + $02) & $FF

AudioSequence_ReadPayloadByte0:
  LDA.b [AudioRomTransferWork.source_pointer],y
  STA.w APUIO3
  INY
  BNE AudioSequence_ReadPayloadByte1
  INC.b (AudioRomTransferWork.source_pointer + $02) & $FF

AudioSequence_ReadPayloadByte1:
  XBA
  STA.w APUIO0

AudioSequence_WaitForPayloadAck:
  CMP.w APUIO0
  BNE AudioSequence_WaitForPayloadAck
  INC
  BNE AudioSequence_AdvanceTransferToken
  INC

AudioSequence_AdvanceTransferToken:
  XBA
  DEX
  DEX
  BPL Audio_UploadSequenceWords
  REP #$20
  LDX.w #$0000

; Clear keep/missing lists, compare the sixteen requested instrument IDs with resident samples,
; total missing payload bytes and select cache truncation/compaction or upload.
AudioReconcileSequenceSamples:
  STZ.b AudioResidentSampleWork.kept_ids,x
  STZ.b AudioResidentSampleWork.missing_ids,x
  INX
  INX
  CPX.w #AUDIO_INSTRUMENT_LIST_BYTES
  BNE AudioReconcileSequenceSamples
  LDA.b (AudioRequestWork.cached_id - 1)
  AND.w #$FF00
  LSR
  LSR
  LSR
  TAX
  CLC
  ADC.w #AUDIO_INSTRUMENT_LIST_BYTES
  STA.b AudioInstrumentListWork.list_end
  LDA.w #AUDIO_REQUESTED_IDS_NEAR_BASE
  STA.b AudioInstrumentListWork.requested_pointer
  LDA.w #AUDIO_MISSING_IDS_NEAR_BASE
  STA.b AudioInstrumentListWork.missing_pointer

AudioSamples_ReadRequestedInstrument:
  LDA.l Sequence00InstrumentSampleIds,x
  STA.b (AudioInstrumentListWork.requested_pointer)
  INC.b AudioInstrumentListWork.requested_pointer
  INC.b AudioInstrumentListWork.requested_pointer
  LDY.w #$0000

AudioSamples_SearchResidentInstrument:
  CMP.w (AUDIO_REQUEST_DIRECT_PAGE + AudioResidentSampleWork.resident_ids),y
  BEQ AudioSamples_KeepResidentInstrument
  INY
  INY
  CPY.w #AUDIO_INSTRUMENT_LIST_BYTES
  BNE AudioSamples_SearchResidentInstrument
  STA.b (AudioInstrumentListWork.missing_pointer)
  INC.b AudioInstrumentListWork.missing_pointer
  INC.b AudioInstrumentListWork.missing_pointer
  BRA AudioSamples_AdvanceRequestedInstrument

AudioSamples_KeepResidentInstrument:
  STA.w (AUDIO_REQUEST_DIRECT_PAGE + AudioResidentSampleWork.kept_ids),y

AudioSamples_AdvanceRequestedInstrument:
  INX
  INX
  CPX.b AudioInstrumentListWork.list_end
  BNE AudioSamples_ReadRequestedInstrument
  LDA.b AudioResidentSampleWork.missing_ids
  BNE AudioSamples_BeginMissingPayloadCount
  JMP.w (AudioBuildInstrumentUploadTables & $FFFF)

AudioSamples_BeginMissingPayloadCount:
  STZ.b AudioMissingPayloadWork.payload_bytes
  SEP #$20
  LDX.w #$0000

AudioSamples_ScanMissingInstrumentIds:
  LDA.b AudioResidentSampleWork.missing_ids,x
  BEQ AudioSamples_FindFreeResidentSlot
  PHX
  DEC
  REP #$20
  AND.w #$00FF
  PHA
  ASL
  STA.b AudioRomDirectoryIndexWork.pointer_index_doubled
  PLA
  CLC
  ADC.b AudioRomDirectoryIndexWork.pointer_index_doubled
  TAX
  SEP #$20
  LDA.l SamplePointers[0].address,x
  STA.b AudioMissingPayloadWork.source_pointer
  LDA.l (SamplePointers[0].address + $1),x
  STA.b (AudioMissingPayloadWork.source_pointer + $01) & $FF
  LDA.l (SamplePointers[0].address + $2),x
  STA.b (AudioMissingPayloadWork.source_pointer + $02) & $FF
  LDY.b AudioMissingPayloadWork.source_pointer
  STZ.b AudioMissingPayloadWork.source_pointer
  STZ.b (AudioMissingPayloadWork.source_pointer + $01) & $FF
  LDA.b [AudioMissingPayloadWork.source_pointer],y
  CLC
  ADC.b AudioMissingPayloadWork.payload_bytes
  STA.b AudioMissingPayloadWork.payload_bytes
  INY
  BNE AudioSamples_AddMissingSampleLengthHigh
  INC.b (AudioMissingPayloadWork.source_pointer + $02) & $FF

AudioSamples_AddMissingSampleLengthHigh:
  LDA.b [AudioMissingPayloadWork.source_pointer],y
  ADC.b (AudioMissingPayloadWork.payload_bytes + $01) & $FF
  STA.b (AudioMissingPayloadWork.payload_bytes + $01) & $FF
  PLX
  INX
  INX
  BRA AudioSamples_ScanMissingInstrumentIds

AudioSamples_FindFreeResidentSlot:
  LDX.w #$0000
  REP #$20

AudioSamples_ScanResidentSlots:
  LDA.b AudioResidentSampleWork.resident_ids,x
  BEQ AudioSamples_CheckCacheCapacity
  INX
  INX
  BRA AudioSamples_ScanResidentSlots

AudioSamples_CheckCacheCapacity:
  LDA.b AudioResidentSampleWork.aram_starts,x
  CLC
  ADC.b AudioMissingPayloadWork.payload_bytes
  BCS AudioSamples_SelectLastResidentSlot
  CMP.b AudioSampleCacheControlWork.aram_ceiling
  BCS AudioSamples_SelectLastResidentSlot
  JMP.w (AudioBeginMissingSampleUpload & $FFFF)

AudioSamples_SelectLastResidentSlot:
  LDX.w #AUDIO_LAST_RESIDENT_SLOT_OFFSET

AudioSamples_FindLastResidentSlot:
  LDA.b (AudioResidentSampleWork.payload_lengths + 30),x
  BNE AudioSamples_SaveLastResidentSlot
  DEX
  DEX
  BNE AudioSamples_FindLastResidentSlot

AudioSamples_SaveLastResidentSlot:
  STX.b AudioInstrumentListWork.resident_slot
  LDX.w #$0000

AudioSamples_ScanKeptInstrumentIds:
  LDA.b AudioResidentSampleWork.kept_ids,x
  BEQ AudioSamples_CompareKeptAndResidentCounts
  INX
  INX
  CPX.w #AUDIO_INSTRUMENT_LIST_BYTES
  BNE AudioSamples_ScanKeptInstrumentIds

AudioSamples_CompareKeptAndResidentCounts:
  CPX.b AudioInstrumentListWork.resident_slot
  BNE AudioSamples_BeginCacheCompaction

AudioSamples_ClearUnretainedResidentSlots:
  STZ.b AudioResidentSampleWork.resident_ids,x
  INX
  INX
  CPX.w #AUDIO_INSTRUMENT_LIST_BYTES
  BNE AudioSamples_ClearUnretainedResidentSlots
  JMP.w (AudioBeginMissingSampleUpload & $FFFF)

AudioSamples_BeginCacheCompaction:
  SEP #$20
  LDA.b #AUDIO_SPC_COMPACT_COMMAND
  STA.w APUIO1
  STZ.b AudioBrrTransferWork.port_token
  LDY.w #$0000
  REP #$20

AudioSamples_FindNextKeptSlot:
  LDA.w (AUDIO_REQUEST_DIRECT_PAGE + AudioResidentSampleWork.kept_ids),y
  BEQ AudioSamples_BeginResidentSlotSearch

AudioSamples_ContinueKeepListScan:
  INY
  INY
  CPY.b AudioInstrumentListWork.resident_slot
  BNE AudioSamples_FindNextKeptSlot
  BRA AudioSamples_FinishCacheCompaction

AudioSamples_BeginResidentSlotSearch:
  TYX
  BRA AudioSamples_ContinueResidentSlotSearch

AudioSamples_SearchResidentSlot:
  LDA.b AudioResidentSampleWork.kept_ids,x
  BNE AudioSamples_MoveResidentRecord

AudioSamples_ContinueResidentSlotSearch:
  INX
  INX
  CPX.b AudioInstrumentListWork.resident_slot
  BNE AudioSamples_SearchResidentSlot
  BRA AudioSamples_FinishCacheCompaction

AudioSamples_MoveResidentRecord:
  STZ.b AudioResidentSampleWork.resident_ids,x
  STZ.b AudioResidentSampleWork.kept_ids,x
  STA.w (AUDIO_REQUEST_DIRECT_PAGE + AudioResidentSampleWork.resident_ids),y
  LDA.b AudioResidentSampleWork.aram_starts,x
  STA.w APUIO2
  SEP #$20
  LDA.b AudioBrrTransferWork.port_token
  STA.w APUIO0

AudioSamples_WaitForCompactionAck1:
  CMP.w APUIO0
  BNE AudioSamples_WaitForCompactionAck1
  INC.b AudioBrrTransferWork.port_token
  REP #$20
  LDA.w (AUDIO_REQUEST_DIRECT_PAGE + AudioResidentSampleWork.aram_starts),y
  STA.w APUIO2
  SEP #$20
  LDA.b AudioBrrTransferWork.port_token
  STA.w APUIO0

AudioSamples_WaitForCompactionAck2:
  CMP.w APUIO0
  BNE AudioSamples_WaitForCompactionAck2
  INC.b AudioBrrTransferWork.port_token
  REP #$20
  LDA.b AudioResidentSampleWork.payload_lengths,x
  STA.w APUIO2
  STA.w (AUDIO_REQUEST_DIRECT_PAGE + AudioResidentSampleWork.payload_lengths),y
  CLC
  ADC.w (AUDIO_REQUEST_DIRECT_PAGE + AudioResidentSampleWork.aram_starts),y
  STA.w (AUDIO_REQUEST_DIRECT_PAGE + AudioResidentSampleWork.aram_starts + 2),y
  SEP #$20
  LDA.b AudioBrrTransferWork.port_token
  STA.w APUIO0

AudioSamples_WaitForCompactionAck3:
  CMP.w APUIO0
  BNE AudioSamples_WaitForCompactionAck3
  INC.b AudioBrrTransferWork.port_token
  REP #$20
  BRA AudioSamples_ContinueKeepListScan

AudioSamples_FinishCacheCompaction:
  TYX
AudioSamples_ClearUnusedCacheEntries:
  STZ.b AudioResidentSampleWork.resident_ids,x
  INX
  INX
  CPX.w #AUDIO_INSTRUMENT_LIST_BYTES
  BNE AudioSamples_ClearUnusedCacheEntries

; Send SPC upload mode 3 and the first free sample address, initialize the handshake counter, then
; stream missing BRR samples.
AudioBeginMissingSampleUpload:
  SEP #$20
  LDA.b #AUDIO_SPC_BRR_TRANSFER_COMMAND
  STA.w APUIO1
  LDX.w #$0000

AudioSamples_FindUploadStartSlot:
  LDA.b AudioResidentSampleWork.resident_ids,x
  BEQ AudioSamples_PublishUploadStartAddress
  INX
  INX
  BRA AudioSamples_FindUploadStartSlot

AudioSamples_PublishUploadStartAddress:
  STX.b AudioInstrumentListWork.resident_slot
  LDA.b AudioResidentSampleWork.aram_starts,x
  STA.w APUIO2
  LDA.b (AudioResidentSampleWork.aram_starts + 1),x
  STA.w APUIO3
  LDA.b #$00
  STA.w APUIO0

AudioSamples_WaitForUploadStartAck:
  CMP.w APUIO0
  BNE AudioSamples_WaitForUploadStartAck
  INC
  STA.b AudioBrrTransferWork.port_token
  LDX.w #$0000

AudioSamples_SelectNextMissingSample:
  SEP #$20
  LDA.b AudioResidentSampleWork.missing_ids,x
  BNE AudioUploadSelectedBrrSample
  JMP.w (AudioBuildInstrumentUploadTables & $FFFF)

; A supplies the one-based sample ID. The block resolves its three-byte pointer, reads a two-byte
; length and streams payload triples through $2141..$2143 with a $2140 handshake.
AudioUploadSelectedBrrSample:
  LDY.b AudioInstrumentListWork.resident_slot
  STA.w (AUDIO_REQUEST_DIRECT_PAGE + AudioResidentSampleWork.resident_ids),y
  PHX
  DEC
  REP #$20
  AND.w #$00FF
  PHA
  ASL
  STA.b AudioRomDirectoryIndexWork.pointer_index_doubled
  PLA
  CLC
  ADC.b AudioRomDirectoryIndexWork.pointer_index_doubled
  TAX
  SEP #$20
  LDA.l SamplePointers[0].address,x
  STA.b AudioRomTransferWork.source_pointer
  LDA.l (SamplePointers[0].address + $1),x
  STA.b (AudioRomTransferWork.source_pointer + $01) & $FF
  LDA.l (SamplePointers[0].address + $2),x
  STA.b (AudioRomTransferWork.source_pointer + $02) & $FF
  LDY.b AudioRomTransferWork.source_pointer
  STZ.b AudioRomTransferWork.source_pointer
  STZ.b (AudioRomTransferWork.source_pointer + $01) & $FF
  LDA.b [AudioRomTransferWork.source_pointer],y
  XBA
  INY
  BNE AudioBRR_ReadLengthHighByte
  INC.b (AudioRomTransferWork.source_pointer + $02) & $FF

AudioBRR_ReadLengthHighByte:
  LDA.b [AudioRomTransferWork.source_pointer],y
  INY
  BNE AudioBRR_ReserveSampleAddress
  INC.b (AudioRomTransferWork.source_pointer + $02) & $FF

AudioBRR_ReserveSampleAddress:
  XBA
  REP #$20
  PHA
  LDX.b AudioInstrumentListWork.resident_slot
  STA.b AudioResidentSampleWork.payload_lengths,x
  CLC
  ADC.b AudioResidentSampleWork.aram_starts,x
  STA.b (AudioResidentSampleWork.aram_starts + 2),x
  INX
  INX
  STX.b AudioInstrumentListWork.resident_slot
  PLX
  SEP #$20

AudioBRR_ReadPayloadByte0:
  LDA.b [AudioRomTransferWork.source_pointer],y
  STA.w APUIO1
  INY
  BNE AudioBRR_ReadPayloadByte1
  INC.b (AudioRomTransferWork.source_pointer + $02) & $FF

AudioBRR_ReadPayloadByte1:
  LDA.b [AudioRomTransferWork.source_pointer],y
  STA.w APUIO2
  INY
  BNE AudioBRR_ReadPayloadByte2
  INC.b (AudioRomTransferWork.source_pointer + $02) & $FF

AudioBRR_ReadPayloadByte2:
  LDA.b [AudioRomTransferWork.source_pointer],y
  STA.w APUIO3
  INY
  BNE AudioBRR_PublishPayloadToken
  INC.b (AudioRomTransferWork.source_pointer + $02) & $FF

AudioBRR_PublishPayloadToken:
  LDA.b AudioBrrTransferWork.port_token
  STA.w APUIO0

AudioBRR_WaitForPayloadAck:
  CMP.w APUIO0
  BNE AudioBRR_WaitForPayloadAck
  INC.b AudioBrrTransferWork.port_token
  BNE AudioBRR_AdvancePayloadTriple
  INC.b AudioBrrTransferWork.port_token

AudioBRR_AdvancePayloadTriple:
  DEX
  DEX
  DEX
  BNE AudioBRR_ReadPayloadByte0
  PLX
  INX
  INX
  BRL AudioSamples_SelectNextMissingSample

; Resolve each requested instrument to its uploaded sample address; combine the loop offset and copy
; both parameter words into the three staging tables.
AudioBuildInstrumentUploadTables:
  REP #$20
  LDA.b AudioResidentSampleWork.requested_ids
  BNE AudioInstruments_InitializeUploadTablePointers
  JMP.w (AudioInstrumentTables_ClearRequestAndRestoreContext & $FFFF)

AudioInstruments_InitializeUploadTablePointers:
  LDA.w #AUDIO_REQUESTED_IDS_NEAR_BASE
  STA.b AudioInstrumentBuildWork.requested_pointer
  LDA.w #AUDIO_PARAMETER_A_STAGING_NEAR_BASE
  STA.b AudioInstrumentBuildWork.parameter_a_pointer
  LDA.w #AUDIO_DIRECTORY_STAGING_NEAR_BASE
  STA.b AudioInstrumentBuildWork.directory_pointer
  LDA.w #AUDIO_PARAMETER_B_STAGING_NEAR_BASE
  STA.b AudioInstrumentBuildWork.parameter_b_pointer

AudioInstruments_NextRequestedInstrument:
  LDA.b (AudioInstrumentBuildWork.requested_pointer)
  BEQ AudioUploadInstrumentTables
  INC.b AudioInstrumentBuildWork.requested_pointer
  INC.b AudioInstrumentBuildWork.requested_pointer
  LDY.w #$0000

AudioInstruments_SearchResidentSampleId:
  CMP.w (AUDIO_REQUEST_DIRECT_PAGE + AudioResidentSampleWork.resident_ids),y
  BEQ AudioInstruments_StageSampleParameters
  INY
  INY
  BRA AudioInstruments_SearchResidentSampleId

AudioInstruments_StageSampleParameters:
  DEC
  ASL
  TAX
  LDA.l BrrSamplePitchParameters.values,x
  STA.b (AudioInstrumentBuildWork.parameter_a_pointer)
  INC.b AudioInstrumentBuildWork.parameter_a_pointer
  INC.b AudioInstrumentBuildWork.parameter_a_pointer
  LDA.w (AUDIO_REQUEST_DIRECT_PAGE + AudioResidentSampleWork.aram_starts),y
  STA.b (AudioInstrumentBuildWork.directory_pointer)
  INC.b AudioInstrumentBuildWork.directory_pointer
  INC.b AudioInstrumentBuildWork.directory_pointer
  CLC
  ADC.l BrrSampleLoopOffsets.values,x
  STA.b (AudioInstrumentBuildWork.directory_pointer)
  INC.b AudioInstrumentBuildWork.directory_pointer
  INC.b AudioInstrumentBuildWork.directory_pointer
  LDA.l BrrSampleAdsrParameters.values,x
  STA.b (AudioInstrumentBuildWork.parameter_b_pointer)
  INC.b AudioInstrumentBuildWork.parameter_b_pointer
  INC.b AudioInstrumentBuildWork.parameter_b_pointer
  BRA AudioInstruments_NextRequestedInstrument

; Upload the staged parameter/directory tables to ARAM $1840, $1980 and $18C0 through the SPC port
; handshake, then restore normal command processing.
AudioUploadInstrumentTables:
  SEP #$20
  LDA.b #AUDIO_SPC_WORD_TRANSFER_COMMAND
  STA.w APUIO1
  LDX.w #AUDIO_PARAMETER_A_STAGING_NEAR_BASE
  PHX
  PLD
  LDX.w #AUDIO_PARAMETER_A_ARAM_BASE
  STX.w APUIO2
  LDA.b #$00
  LDX.w #$FFFE
  BRA AudioTables_PublishParameterAToken

AudioTables_LoadParameterAWord:
  LDY.b AudioTableUploadPage.parameter_a_words,x
  STY.w APUIO2

AudioTables_PublishParameterAToken:
  STA.w APUIO0

AudioTables_WaitForParameterAAck:
  CMP.w APUIO0
  BNE AudioTables_WaitForParameterAAck
  INC
  INX
  INX
  CPX.w #AUDIO_PARAMETER_UPLOAD_BYTES
  BNE AudioTables_LoadParameterAWord
  LDX.w #AUDIO_DIRECTORY_ARAM_BASE
  STX.w APUIO2
  LDA.b #$00
  LDX.w #$FFFE
  BRA AudioTables_PublishDirectoryToken

AudioTables_LoadDirectoryWord:
  LDY.b AudioTableUploadPage.directory_words,x
  STY.w APUIO2

AudioTables_PublishDirectoryToken:
  STA.w APUIO0

AudioTables_WaitForDirectoryAck:
  CMP.w APUIO0
  BNE AudioTables_WaitForDirectoryAck
  INC
  INX
  INX
  CPX.w #AUDIO_DIRECTORY_UPLOAD_BYTES
  BNE AudioTables_LoadDirectoryWord
  LDX.w #AUDIO_PARAMETER_B_ARAM_BASE
  STX.w APUIO2
  LDA.b #$00
  LDX.w #$FFFE
  BRA AudioTables_PublishParameterBToken

AudioTables_LoadParameterBWord:
  LDY.b AudioTableUploadPage.parameter_b_words,x
  STY.w APUIO2

AudioTables_PublishParameterBToken:
  STA.w APUIO0

AudioTables_WaitForParameterBAck:
  CMP.w APUIO0
  BNE AudioTables_WaitForParameterBAck
  INC
  INX
  INX
  CPX.w #AUDIO_PARAMETER_UPLOAD_BYTES
  BNE AudioTables_LoadParameterBWord
AudioInstrumentTables_ClearRequestAndRestoreContext:
  SEP #$20
  LDA.b #$00
  STA.w APUIO1
  STA.w APUIO0
  JMP.w (AudioRestoreRequestContext & $FFFF)

; Internal DB $00 / D $1E00 path using the saved processor frame. Write parameter 3, parameter 2 and
; ID to APUIO3,2,1. Wait until APUIO0 differs from the command, publish it, then wait for equality
; and clear APUIO0. There is no timeout. Published $F0/$F1 preserve cached ID, configuration and
; parameter 3 only when cached ID is nonnegative, then invalidate the cached ID with $FF; other
; commands preserve those cache bytes. A returned CPU acknowledgement alone does not establish an
; audible effect or validate the supplied ID.
;
; Pseudocode:
; ```c
; APUIO3 = audio_request.parameter3;
; APUIO2 = audio_request.parameter2;
; APUIO1 = audio_request.id;
; while (APUIO0 == command) {}
; APUIO0 = command;
; if (command == 0xF0 || command == 0xF1) {
;   if (audio_request.cached_id < 0x80) {
;     preserve_cached_selection();
;   }
;   audio_request.cached_id = 0xFF;
; }
; while (APUIO0 != command) {}
; APUIO0 = 0;
; restore_cpu_context();
; ```
AudioSendPortCommand:
  SEP #$20
  XBA
  LDA.b AudioRequestWork.parameter3
  STA.w APUIO3
  LDA.b AudioRequestWork.parameter2
  STA.w APUIO2
  LDA.b AudioRequestWork.id
  STA.w APUIO1
  XBA

; Poll APUIO0 until its byte differs from the command in A8. Equality loops without writing the
; command; inequality falls through to publication. Hardware reads and their CMP flags determine
; this wait; there is no software timeout.
AudioWaitForCommandPortChange:
  CMP.w APUIO0
  BEQ AudioWaitForCommandPortChange
  STA.w APUIO0
  CMP.b #AUDIO_INVALIDATE_SEQUENCE_COMMAND_FIRST
  BCC AudioWaitForCommandEcho
  CMP.b #AUDIO_INVALIDATE_SEQUENCE_COMMAND_END
  BCS AudioWaitForCommandEcho
  XBA
  LDA.b AudioRequestWork.cached_id
  BMI AudioInvalidateCachedSelection
  STA.b AudioRequestWork.previous_id
  LDX.b AudioRequestWork.cached_configuration
  STX.b AudioRequestWork.previous_configuration

; Internal $F0/$F1 tail after command publication and optional previous-selection preservation.
; Store $FF to cached ID at $1E05, leaving current cached configuration/parameter 3 intact, then
; restore the command from the high accumulator byte before waiting for echo.
AudioInvalidateCachedSelection:
  LDA.b #AUDIO_CACHED_SEQUENCE_INVALID
  STA.b AudioRequestWork.cached_id
  XBA

; Poll APUIO0 until it equals the published command in A8. A mismatch loops; equality clears APUIO0
; to zero and joins CPU restoration. This acknowledges the CPU/SPC request transaction, without
; proving its eventual audible result.
AudioWaitForCommandEcho:
  CMP.w APUIO0
  BNE AudioWaitForCommandEcho
  LDA.b #$00
  STA.w APUIO0
  JMP.w (AudioRestoreRequestContext & $FFFF)
; These 16-bit operands are offsets from inherited D; no caller establishes their global owner.
AUDIO_ROUNDED_WORK_VALUE_OFFSET = $15
AUDIO_ROUNDED_WORK_ADJUSTMENT_OFFSET = $FA

; Add the rounded-down copy of the work word minus the direct-page adjustment.
; The caller's accumulator and width flags survive the 16-bit calculation.
Audio_AdjustRoundedWorkWord:
  PHP
  REP #$20
  PHA
  LDA.b AUDIO_ROUNDED_WORK_VALUE_OFFSET
  AND.w #$FF80
  SEC
  SBC.b AUDIO_ROUNDED_WORK_ADJUSTMENT_OFFSET
  CLC
  ADC.b AUDIO_ROUNDED_WORK_VALUE_OFFSET
  STA.b AUDIO_ROUNDED_WORK_VALUE_OFFSET
  PLA
  PLP
  RTS

; Internal $70..$7F path: select M16, mask the command to its low nibble, multiply by four and read
; two little-endian words from AudioRequestPresets. Store parameters 2/3 first, then command/ID, and
; redispatch at AudioConsumeRequest within the existing CPU frame. The sixteen records contain
; sequence command $01, IDs $00..$0F, parameter 2 $08 and parameter 3 $0F. Other original packet
; bytes are discarded. The adjacent preceding helper is a separate entry.
;
; Pseudocode:
; ```c
; uint16_t offset = (command & AUDIO_PRESET_INDEX_MASK) * sizeof(AudioRequestPacket);
; audio_request.parameter_pair = read16(AudioRequestPresets + offset + 2);
; audio_request.command_and_id = read16(AudioRequestPresets + offset);
; goto consume_audio_request;
; ```
AudioExpandRequestPreset:
  REP #$20
  AND.w #AUDIO_PRESET_INDEX_MASK
  ASL
  ASL
  TAX
  LDA.l AudioRequestPresets[0].parameter2,x
  STA.b AudioRequestWork.parameter2
  LDA.l AudioRequestPresets[0].command,x
  STA.b AudioRequestWork.command
  JMP.w (AudioConsumeRequest & $FFFF)

; Index the four-byte configuration table by request parameter low nibble; update the sample-memory
; ceiling and send two port-pair configuration words with acknowledgements.
AudioSendSequenceConfiguration:
  PHP
  SEP #$20
  LDA.b #$00
  PHA
  LDA.b AudioRequestWork.parameter2
  AND.b #AUDIO_CONFIGURATION_INDEX_MASK
  ASL
  ASL
  PHA
  PLX
  LDA.l SpcConfigurationPackets[0].echo_delay,x
  STA.w APUIO2
  CMP.b AudioSampleCacheControlWork.configuration_first_byte
  BEQ AudioConfig_SendFirstPacketWord
  STA.b AudioSampleCacheControlWork.configuration_first_byte
  LDA.b AudioSampleCacheControlWork.configuration_first_byte
  BNE AudioConfig_UpdateSampleMemoryCeiling
  INC

AudioConfig_UpdateSampleMemoryCeiling:
  ASL
  ASL
  ASL
  EOR.b #$FF
  INC
  CLC
  ADC.b #$FA
  STA.b (AudioSampleCacheControlWork.aram_ceiling + 1)
  TXY
  LDX.w #$0000

AudioConfig_FindInstrumentAboveCeiling:
  LDA.b (AudioResidentSampleWork.aram_starts + 3),x
  CMP.b (AudioSampleCacheControlWork.aram_ceiling + 1)
  BCS AudioConfig_RemoveAboveCeilingInstrument
  INX
  INX
  CPX.w #AUDIO_INSTRUMENT_LIST_BYTES
  BNE AudioConfig_FindInstrumentAboveCeiling
  BRA AudioConfig_PublishFirstPacketWord

AudioConfig_RemoveAboveCeilingInstrument:
  STZ.b AudioResidentSampleWork.resident_ids,x
  INX
  CPX.w #AUDIO_INSTRUMENT_LIST_BYTES
  BNE AudioConfig_RemoveAboveCeilingInstrument

AudioConfig_PublishFirstPacketWord:
  TYX
AudioConfig_SendFirstPacketWord:
  LDA.l SpcConfigurationPackets[0].first_port3,x
  STA.w APUIO3
  XBA
  STA.w APUIO0

AudioConfig_WaitForFirstPacketAck:
  CMP.w APUIO0
  BNE AudioConfig_WaitForFirstPacketAck
  INC
  XBA
  LDA.l SpcConfigurationPackets[0].second_port2,x
  STA.w APUIO2
  LDA.l SpcConfigurationPackets[0].second_port3,x
  STA.w APUIO3
  XBA
  STA.w APUIO0

AudioConfig_WaitForSecondPacketAck:
  CMP.w APUIO0
  BNE AudioConfig_WaitForSecondPacketAck
  INC
  XBA
  PLP
  RTS

; Preserve P and perform a synchronous SPC handshake, sending eight ROM data pairs with a nonzero
; rolling handshake byte. Clear the returned high accumulator byte, restore P and return; completion
; assumes SPC acknowledgments, with no timeout.
Audio_SendEightSynchronousDataPairs:
  PHP
  SEP #$20
  LDX.w #SPC_SFX_DIRECTORY
  STX.w APUIO2
  XBA
  STA.w APUIO0
AudioEightPairs_WaitForInitialAck:
  CMP.w APUIO0
  BNE AudioEightPairs_WaitForInitialAck
  INC
  XBA
  LDX.w #$0000
  LDA.l SpcIplSegment1.payload_bytes
  STA.b (RAM_AUDIO_REQUEST + $10) & $FF
  LDA.l (SpcIplSegment1.payload_bytes + $1)
  STA.b (RAM_AUDIO_REQUEST + $11) & $FF
AudioEightPairs_SendNextPair:
  LDA.l SpcIplSegment1.sfx_channel_starts,x
  STA.w APUIO2
  LDA.l (SpcIplSegment1.sfx_channel_starts + $1),x
  STA.w APUIO3
  INX
  INX
  XBA
  STA.w APUIO0
AudioEightPairs_WaitForPairAck:
  CMP.w APUIO0
  BNE AudioEightPairs_WaitForPairAck
  INC
  BNE AudioEightPairs_CheckRemaining
  INC
AudioEightPairs_CheckRemaining:
  XBA
  CPX.b (RAM_AUDIO_REQUEST + $10) & $FF
  BNE AudioEightPairs_SendNextPair
  LDA.b #$00
  XBA
  PLP
  RTS

dataStructs AudioRequestPresets
  ; Sequence preset: ID00, configuration 08, parameter 30F.
  [0] = { command = $01, id = $00, parameter2 = $08, parameter3 = $0F }
  ; Sequence preset: ID01, configuration 08, parameter 30F.
  [1] = { command = $01, id = $01, parameter2 = $08, parameter3 = $0F }
  ; Sequence preset: ID02, configuration 08, parameter 30F.
  [2] = { command = $01, id = $02, parameter2 = $08, parameter3 = $0F }
  ; Sequence preset: ID03, configuration 08, parameter 30F.
  [3] = { command = $01, id = $03, parameter2 = $08, parameter3 = $0F }
  ; Sequence preset: ID04, configuration 08, parameter 30F.
  [4] = { command = $01, id = $04, parameter2 = $08, parameter3 = $0F }
  ; Sequence preset: ID05, configuration 08, parameter 30F.
  [5] = { command = $01, id = $05, parameter2 = $08, parameter3 = $0F }
  ; Sequence preset: ID06, configuration 08, parameter 30F.
  [6] = { command = $01, id = $06, parameter2 = $08, parameter3 = $0F }
  ; Sequence preset: ID07, configuration 08, parameter 30F.
  [7] = { command = $01, id = $07, parameter2 = $08, parameter3 = $0F }
  ; Sequence preset: ID08, configuration 08, parameter 30F.
  [8] = { command = $01, id = $08, parameter2 = $08, parameter3 = $0F }
  ; Sequence preset: ID09, configuration 08, parameter 30F.
  [9] = { command = $01, id = $09, parameter2 = $08, parameter3 = $0F }
  ; Sequence preset: ID0A, configuration 08, parameter 30F.
  [10] = { command = $01, id = $0A, parameter2 = $08, parameter3 = $0F }
  ; Sequence preset: ID0B, configuration 08, parameter 30F.
  [11] = { command = $01, id = $0B, parameter2 = $08, parameter3 = $0F }
  ; Sequence preset: ID0C, configuration 08, parameter 30F.
  [12] = { command = $01, id = $0C, parameter2 = $08, parameter3 = $0F }
  ; Sequence preset: ID0D, configuration 08, parameter 30F.
  [13] = { command = $01, id = $0D, parameter2 = $08, parameter3 = $0F }
  ; Sequence preset: ID0E, configuration 08, parameter 30F.
  [14] = { command = $01, id = $0E, parameter2 = $08, parameter3 = $0F }
  ; Sequence preset: ID0F, configuration 08, parameter 30F.
  [15] = { command = $01, id = $0F, parameter2 = $08, parameter3 = $0F }
endDataStructs

; Four bytes per selector. Each pair is sent through APUIO2 and APUIO3 before its acknowledgement.
dataStructs SpcConfigurationPackets: SpcConfigurationPacket count 16 firstindex 0
  [0] = { echo_delay = $02, first_port3 = $1E, second_port2 = $00, second_port3 = $00 }
  [1] = { echo_delay = $02, first_port3 = $1E, second_port2 = $00, second_port3 = $00 }
  [2] = { echo_delay = $06, first_port3 = $40, second_port2 = $00, second_port3 = $00 }
  [3] = { echo_delay = $06, first_port3 = $40, second_port2 = $25, second_port3 = $00 }
  [4] = { echo_delay = $04, first_port3 = $40, second_port2 = $1E, second_port3 = $00 }
  [5] = { echo_delay = $02, first_port3 = $B4, second_port2 = $3F, second_port3 = $00 }
  [6] = { echo_delay = $02, first_port3 = $D0, second_port2 = $1E, second_port3 = $01 }
  [7] = { echo_delay = $08, first_port3 = $48, second_port2 = $30, second_port3 = $00 }
  [8] = { echo_delay = $08, first_port3 = $3A, second_port2 = $58, second_port3 = $00 }
  [9] = { echo_delay = $03, first_port3 = $8F, second_port2 = $00, second_port3 = $01 }
  [10] = { echo_delay = $03, first_port3 = $40, second_port2 = $00, second_port3 = $00 }
  [11] = { echo_delay = $0B, first_port3 = $20, second_port2 = $65, second_port3 = $00 }
  [12] = { echo_delay = $0B, first_port3 = $40, second_port2 = $5C, second_port3 = $00 }
  [13] = { echo_delay = $06, first_port3 = $40, second_port2 = $60, second_port3 = $01 }
  [14] = { echo_delay = $00, first_port3 = $54, second_port2 = $3C, second_port3 = $00 }
  [15] = { echo_delay = $06, first_port3 = $20, second_port2 = $68, second_port3 = $00 }
endDataStructs

; Six length-prefixed uploads occupy the cartridge bytes immediately before the song directory.
incsrc "../spc700/ipl-segments.asm"

; som.md ROM Map 033D39-033DF8: Audio / Pointers; SPC Pointers / シーケンスデータへのオフセット [3 bytes * 64]
; Region: Audio_SPC_Pointers
dataStructs SequencePointers
  ; Secret of the Arid Sands
  [0] = { address = Song_SecretOfTheAridSands }
  ; Flight into the Unknown
  [1] = { address = Song_FlightIntoTheUnknown }
  ; Star of Darkness / The Dark Star
  [2] = { address = Song_StarOfDarkness }
  ; Prophecy
  [3] = { address = Song_Prophecy }
  ; Danger Prior identification/reference: Reference title: Danger; native pointer/header read in
  ; Water Palace/waterfall.
  [4] = { address = Song_Danger }
  ; Far Thunder / Distant Thunder Prior identification/reference: Far Thunder
  [5] = { address = Song_FarThunder }
  ; The Wind Never Ceases
  [6] = { address = Song_TheWindNeverCeases }
  ; Close Your Eyelids / I Closed My Eyes
  [7] = { address = Song_CloseYourEyelids }
  ; Spirit of the Night
  [8] = { address = Song_SpiritOfTheNight }
  ; The Fairy Child / The Little Sprite
  [9] = { address = Song_TheFairyChild }
  ; What the Forest Taught Me
  [10] = { address = Song_WhatTheForestTaughtMe }
  ; Eternal Recurrence Prior identification/reference: Reference title: Eternal Recurrence; native
  ; pointer/header read in Water Palace/waterfall.
  [11] = { address = Song_EternalRecurrence }
  ; The Oracle
  [12] = { address = Song_TheOracle }
  ; Tell a Strange Tale / A Curious Tale
  [13] = { address = Song_TellAStrangeTale }
  ; Into the Thick of It Prior identification/reference: Reference title: Into the Thick of It;
  ; native pointer/header read in castle resolution.
  [14] = { address = Song_IntoTheThickOfIt }
  ; Rose and Ghost / Phantom and a Rose
  [15] = { address = Song_RoseAndGhost }
  ; Did You See the Sea? / Did You See the Ocean?
  [16] = { address = Song_DidYouSeeTheSea }
  ; The Color of the Summer Sky
  [17] = { address = Song_TheColorOfTheSummerSky }
  ; Menu
  [18] = { address = Song_Menu }
  ; The Legend
  [19] = { address = Song_TheLegend }
  ; The Orphan of the Storm / Calm Before the Storm Prior identification/reference: Reference title:
  ; The Orphan of Storm; native pointer/header read in castle resolution.
  [20] = { address = Song_TheOrphanOfTheStorm }
  ; Eight Ringing Bells / A Bell is Tolling
  [21] = { address = Song_EightRingingBells }
  ; Dancing Beasts / Dancing Animals
  [22] = { address = Song_DancingBeasts }
  ; Victory Prior identification/reference: Reference title: Victory!; native pointer/header read in
  ; castle resolution.
  [23] = { address = Song_Victory }
  ; Boss Defeated Prior identification/reference: Reference title: Boss Defeated; native
  ; pointer/header read in castle resolution.
  [24] = { address = Song_BossDefeated }
  ; Cannon Travel Launch Prior identification/reference: Cannon Travel Launch
  [25] = { address = Song_CannonTravelLaunch }
  ; Cannon Travel Prior identification/reference: Cannon Travel
  [26] = { address = Song_CannonTravel }
  ; Ceremony Prior identification/reference: Ceremony
  [27] = { address = Song_Ceremony }
  ; Always Together / Together Always
  [28] = { address = Song_AlwaysTogether }
  ; A Prayer and a Whisper / Whisper and Mantra Prior identification/reference: Reference title: A
  ; Prayer and a Whisper; native pointer/header read in Water Palace/waterfall.
  [29] = { address = Song_APrayerAndAWhisper }
  ; New Continent Rises
  [30] = { address = Song_NewContinentRises }
  ; Happenings on a Moonlight Night / It Happened Late One Evening Prior identification/reference:
  ; Happenings on a Moonlit Night
  [31] = { address = Song_HappeningsOnAMoonlightNight }
  ; A Curious Happening
  [32] = { address = Song_ACuriousHappening }
  ; Unidentified sequence 21: 134-byte payload. Its proposed fanfare identity remains unresolved.
  [33] = { address = Song_UnknownFanfare21 }
  ; Midge Mallet
  [34] = { address = Song_MidgeMallet }
  ; Unidentified sequence 23: 268-byte payload. Its proposed fanfare identity remains unresolved.
  [35] = { address = Song_UnknownFanfare23 }
  ; A Wish
  [36] = { address = Song_AWish }
  ; Monarch on the Shore
  [37] = { address = Song_MonarchOnTheShore }
  ; Steel and Traps / Steel and Snare
  [38] = { address = Song_SteelAndTraps }
  ; Pure Night / Still of the Night
  [39] = { address = Song_PureNight }
  ; Flammie Coming
  [40] = { address = Song_FlammieComing }
  ; Kind Memories / Fond Memories Prior identification/reference: Reference title: Kind Memories;
  ; native pointer/header read in castle resolution.
  [41] = { address = Song_KindMemories }
  ; The Holy Intruder / Mystic Invasion Prior identification/reference: The Holy Intruder
  [42] = { address = Song_TheHolyIntruder }
  ; In the Darkness' Depths / In the Dead of the Night
  [43] = { address = Song_InTheDarknessDepths }
  ; Angel's Fear / Fear of the Heavens
  [44] = { address = Song_AngelsFear }
  ; Squaresoft Logo / Whale Call
  [45] = { address = Song_SquaresoftLogo }
  ; Mara's Key
  [46] = { address = Song_MarasKey }
  ; Got an Item Prior identification/reference: Reference title: Got an Item; native pointer/header
  ; read in castle resolution.
  [47] = { address = Song_GotAnItem }
  ; Elemental Acquired Prior identification/reference: Gained Magic Powers (user listening
  ; identification); native sequence pointer C5BA03 and header CB physically read in Undine scene.
  [48] = { address = Song_ElementalAcquired }
  ; Give Love its Rightful Time / Leave Time for Love
  [49] = { address = Song_GiveLoveItsRightfulTime }
  ; The Second Truth From the Left
  [50] = { address = Song_TheSecondTruthFromTheLeft }
  ; The Curse
  [51] = { address = Song_TheCurse }
  ; I Won't Forget
  [52] = { address = Song_IWontForget }
  ; Ally Joins
  [53] = { address = Song_AllyJoins }
  ; To Reach Tomorrow / Morning is Here
  [54] = { address = Song_ToReachTomorrow }
  ; One of Them is Hope
  [55] = { address = Song_OneOfThemIsHope }
  ; A Conclusion
  [56] = { address = Song_AConclusion }
  ; Meridian Dance
  [57] = { address = Song_MeridianDance }
  ; The Wings No Longer Beat / Now Flightless Wings
  [58] = { address = Song_TheWingsNoLongerBeat }
  ; A Conclusion
  [59] = { address = Song_AConclusion }
  ; A Conclusion
  [60] = { address = Song_AConclusion }
  ; A Conclusion
  [61] = { address = Song_AConclusion }
  ; A Conclusion
  [62] = { address = Song_AConclusion }
  ; A Conclusion
  [63] = { address = Song_AConclusion }
endDataStructs

; som.md ROM Map 033DF9-033E5B: Audio / Pointers; BRR Pointers / 波形へのオフセット [3 bytes * 33]
; Region: Audio_BRR_Pointers
dataStructs SamplePointers
  ; BRR sample 01, Slap Bass asset with 1,764-byte payload in 196 nine-byte blocks.
  [0] = { address = AudioSample01Header }
  ; BRR sample 02: 1,242-byte payload in 138 nine-byte blocks.
  [1] = { address = AudioSample02Header }
  ; BRR sample 03, existing Beep asset identity: 882-byte payload in 98 nine-byte blocks.
  [2] = { address = AudioSample03Header }
  ; BRR sample 04: 2,772-byte payload in 308 nine-byte blocks.
  [3] = { address = AudioSample04Header }
  ; BRR sample 05, user-identified Choir: 3,402-byte payload in 378 nine-byte blocks.
  [4] = { address = TitleInstrumentS05Header }
  ; BRR sample 06: 3,375-byte payload in 375 nine-byte blocks.
  [5] = { address = AudioSample06Header }
  ; BRR sample 07: 441-byte payload in 49 nine-byte blocks.
  [6] = { address = AudioSample07Header }
  ; BRR sample 08, user-identified Bass: 1,035-byte payload in 115 nine-byte blocks.
  [7] = { address = TitleInstrumentS08Header }
  ; BRR sample 09, user-identified Electric Brass: 4,032-byte payload in 448 nine-byte blocks.
  [8] = { address = TitleInstrumentS09Header }
  ; BRR sample 0A: 3,915-byte payload in 435 nine-byte blocks.
  [9] = { address = AudioSample0AHeader }
  ; BRR sample 0B: 6,570-byte payload in 730 nine-byte blocks.
  [10] = { address = AudioSample0BHeader }
  ; BRR sample 0C, user-identified Flute: 4,014-byte payload in 446 nine-byte blocks.
  [11] = { address = TitleInstrumentS0CHeader }
  ; BRR sample 0D, existing Horn 2 asset identity: 603-byte payload in 67 nine-byte blocks.
  [12] = { address = AudioSample0DHeader }
  ; BRR sample 0E: 747-byte payload in 83 nine-byte blocks.
  [13] = { address = AudioSample0EHeader }
  ; BRR sample 0F: 5,121-byte payload in 569 nine-byte blocks.
  [14] = { address = AudioSample0FHeader }
  ; BRR sample 10, user-identified Piano: 4,014-byte payload in 446 nine-byte blocks.
  [15] = { address = TitleInstrumentS10Header }
  ; BRR sample 11: 378-byte payload in 42 nine-byte blocks.
  [16] = { address = AudioSample11Header }
  ; BRR sample 12, existing Horn 1 asset identity: 1,809-byte payload in 201 nine-byte blocks.
  [17] = { address = AudioSample12Header }
  ; BRR sample 13, user-identified Violin: 6,714-byte payload in 746 nine-byte blocks.
  [18] = { address = TitleInstrumentS13Header }
  ; BRR sample 14: 2,205-byte payload in 245 nine-byte blocks.
  [19] = { address = AudioSample14Header }
  ; BRR sample 15, existing High Hat asset identity: 1,125-byte payload in 125 nine-byte blocks.
  [20] = { address = AudioSample15Header }
  ; BRR sample 16, existing Ride Cymbal asset identity: 5,625-byte payload in 625 nine-byte blocks.
  [21] = { address = AudioSample16Header }
  ; BRR sample 17: 1,683-byte payload in 187 nine-byte blocks.
  [22] = { address = AudioSample17Header }
  ; BRR sample 18, existing Kick Drum asset identity: 2,133-byte payload in 237 nine-byte blocks.
  [23] = { address = AudioSample18Header }
  ; BRR sample 19, existing Snare Drum asset identity: 4,500-byte payload in 500 nine-byte blocks.
  [24] = { address = AudioSample19Header }
  ; BRR sample 1A, existing Rim Hit asset identity: 2,250-byte payload in 250 nine-byte blocks.
  [25] = { address = AudioSample1AHeader }
  ; BRR sample 1B, existing Clap asset identity: 2,700-byte payload in 300 nine-byte blocks.
  [26] = { address = AudioSample1BHeader }
  ; BRR sample 1C, user-identified Crash Cymbal: 8,496-byte payload in 944 nine-byte blocks.
  [27] = { address = TitleInstrumentS1CHeader }
  ; BRR sample 1D, existing Vibraphone asset identity: 1,845-byte payload in 205 nine-byte blocks.
  [28] = { address = AudioSample1DHeader }
  ; BRR sample 1E: 2,700-byte payload in 300 nine-byte blocks.
  [29] = { address = AudioSample1EHeader }
  ; BRR sample 1F, existing Logo Whale asset identity: 4,221-byte payload in 469 nine-byte blocks.
  [30] = { address = LogoWhaleBrrHeader }
  ; BRR sample 20: 2,862-byte payload in 318 nine-byte blocks.
  [31] = { address = AudioSample20Header }
  ; BRR sample 21: 6,066-byte payload in 674 nine-byte blocks.
  [32] = { address = AudioSample21Header }
endDataStructs

; som.md ROM Map 033E5C-033E9D: Audio / Other; 波形ループ開始位置 [2 bytes * 33]
; Region: Audio_Waveform_Loop_Starts
; One 16-bit byte offset from each sample start, stored in sample-ID order $01-$21. The instrument
; loader adds it to the sample start in the SPC directory.
dataStruct BrrSampleLoopOffsets, {
  values = [
    $0642, $0402, $034E, $0AA7, $001B, $0D2F, $013B, $039F,
    $0360, $07CE, $19AA, $0A44, $01A7, $02D9, $09FC, $0B76,
    $0168, $052B, $033C, $07FB, $0465, $15F9, $0693, $0855,
    $1194, $08CA, $0A8C, $032A, $06E4, $0A8C, $41EB, $0B2E,
    $0EA0
  ]
}

; som.md ROM Map 033E9E-033EDF: Audio / Other; 波形音程補正 [2 bytes * 33]
; Region: Audio_Waveform_Pitch_Corrections
; One 16-bit pitch correction per sample $01-$21. The instrument loader stages these words for SPC
; ARAM $1840.
dataStruct BrrSamplePitchParameters, {
  values = [
    $60FC, $60A8, $40E0, $208C, $00E2, $00D0, $00F2, $60A8,
    $70BF, $C0D5, $0000, $E0FD, $60E0, $70E0, $C0D6, $E0A9,
    $60E0, $60FC, $A0BD, $70FC, $FFFF, $0000, $FF7F, $0025,
    $00A0, $3098, $0000, $FF7F, $60FC, $3098, $0000, $00C0,
    $0000
  ]
}

; som.md ROM Map 033EE0-033F21: Audio / Other; 波形ADSR [2 bytes * 33]
; Region: Audio_Waveform_ADSR
; One 16-bit ADSR parameter word per sample $01-$21. The instrument loader stages these words for
; SPC ARAM $18C0.
dataStruct BrrSampleAdsrParameters, {
  values = [
    $EFFF, $ECFF, $EEFF, $E0FF, $E0FE, $E0FF, $8DFF, $EEFF,
    $E0FF, $F0FF, $E0FF, $E0FF, $E0FF, $ECFF, $E0FF, $ECFF,
    $6CCF, $E0FF, $E0FF, $E0FF, $00CF, $E0FF, $E0FF, $E0FF,
    $D0EF, $E0FF, $E0FF, $EEFF, $F4FF, $E0FF, $E0FF, $E0FF,
    $ECFF
  ]
}

; som.md ROM Map 033F22-034781: Audio / Other; Sample Indexes / BGM毎 波形指定 [32 bytes * 67]
; Region: Audio_Sample_Indexes
; Sequence $00, Secret of the Arid Sands instrument list. Upload-order sample IDs $13, $1D, $09,
; $0C, $18, $19, $1B, $08, $12, $1C. First zero at position 11.
dataStruct Sequence00InstrumentSampleIds, {
  sample_ids = [
    $0013, $001D, $0009, $000C, $0018, $0019, $001B, $0008,
    $0012, $001C, $0000, $0000, $0000, $0000, $0000, $0000
  ]
}

; Sequence $01, Flight into the Unknown instrument list. Upload-order sample IDs $18, $19, $15,
; $16, $13, $10, $0C, $02, $12, $09, $1D. First zero at position 12.
dataStruct Sequence01InstrumentSampleIds, {
  sample_ids = [
    $0018, $0019, $0015, $0016, $0013, $0010, $000C, $0002,
    $0012, $0009, $001D, $0000, $0000, $0000, $0000, $0000
  ]
}

; Sequence $02, Star of Darkness / The Dark Star instrument list. Upload-order sample IDs $13,
; $09, $0C, $10, $06, $1C, $07. First zero at position 8.
dataStruct Sequence02InstrumentSampleIds, {
  sample_ids = [
    $0013, $0009, $000C, $0010, $0006, $001C, $0007, $0000,
    $0000, $0000, $0000, $0000, $0000, $0000, $0000, $0000
  ]
}

; Sequence $03, Prophecy instrument list. Upload-order sample IDs $10, $05, $1D, $0C, $13. First
; zero at position 6.
dataStruct Sequence03InstrumentSampleIds, {
  sample_ids = [
    $0010, $0005, $001D, $000C, $0013, $0000, $0000, $0000,
    $0000, $0000, $0000, $0000, $0000, $0000, $0000, $0000
  ]
}

; Sequence $04, Danger instrument list. Upload-order sample IDs $13, $04, $09, $0B, $18, $19, $03,
; $02, $0A, $0D, $14. First zero at position 12.
dataStruct Sequence04InstrumentSampleIds, {
  sample_ids = [
    $0013, $0004, $0009, $000B, $0018, $0019, $0003, $0002,
    $000A, $000D, $0014, $0000, $0000, $0000, $0000, $0000
  ]
}

; Sequence $05, Far Thunder / Distant Thunder instrument list. Upload-order sample IDs $10, $1D,
; $14, $0C, $18, $19, $1B, $08, $12, $15, $16, $0F, $1E. First zero at position 14.
dataStruct Sequence05InstrumentSampleIds, {
  sample_ids = [
    $0010, $001D, $0014, $000C, $0018, $0019, $001B, $0008,
    $0012, $0015, $0016, $000F, $001E, $0000, $0000, $0000
  ]
}

; Sequence $06, The Wind Never Ceases instrument list. Upload-order sample IDs $13, $10, $08.
; First zero at position 4.
dataStruct Sequence06InstrumentSampleIds, {
  sample_ids = [
    $0013, $0010, $0008, $0000, $0000, $0000, $0000, $0000,
    $0000, $0000, $0000, $0000, $0000, $0000, $0000, $0000
  ]
}

; Sequence $07, Close Your Eyelids / I Closed My Eyes instrument list. Upload-order sample IDs
; $11. First zero at position 2.
dataStruct Sequence07InstrumentSampleIds, {
  sample_ids = [
    $0011, $0000, $0000, $0000, $0000, $0000, $0000, $0000,
    $0000, $0000, $0000, $0000, $0000, $0000, $0000, $0000
  ]
}

; Sequence $08, Spirit of the Night instrument list. Upload-order sample IDs $13, $10, $08, $0C,
; $03, $11, $0E. First zero at position 8.
dataStruct Sequence08InstrumentSampleIds, {
  sample_ids = [
    $0013, $0010, $0008, $000C, $0003, $0011, $000E, $0000,
    $0000, $0000, $0000, $0000, $0000, $0000, $0000, $0000
  ]
}

; Sequence $09, The Fairy Child / The Little Sprite instrument list. Upload-order sample IDs $13,
; $1D, $1A, $0C, $18, $17, $1B, $0D, $12, $0F, $15, $16. First zero at position 13.
dataStruct Sequence09InstrumentSampleIds, {
  sample_ids = [
    $0013, $001D, $001A, $000C, $0018, $0017, $001B, $000D,
    $0012, $000F, $0015, $0016, $0000, $0000, $0000, $0000
  ]
}

; Sequence $0A, What the Forest Taught Me instrument list. Upload-order sample IDs $13, $12, $09,
; $0C, $10. First zero at position 6.
dataStruct Sequence0AInstrumentSampleIds, {
  sample_ids = [
    $0013, $0012, $0009, $000C, $0010, $0000, $0000, $0000,
    $0000, $0000, $0000, $0000, $0000, $0000, $0000, $0000
  ]
}

; Sequence $0B, Eternal Recurrence instrument list. Upload-order sample IDs $13, $10, $09, $0C,
; $07, $0E, $12, $1F. First zero at position 9.
dataStruct Sequence0BInstrumentSampleIds, {
  sample_ids = [
    $0013, $0010, $0009, $000C, $0007, $000E, $0012, $001F,
    $0000, $0000, $0000, $0000, $0000, $0000, $0000, $0000
  ]
}

; Sequence $0C, The Oracle instrument list. Upload-order sample IDs $19, $1C, $1E, $17, $05, $21,
; $04, $07, $20, $13. First zero at position 11.
dataStruct Sequence0CInstrumentSampleIds, {
  sample_ids = [
    $0019, $001C, $001E, $0017, $0005, $0021, $0004, $0007,
    $0020, $0013, $0000, $0000, $0000, $0000, $0000, $0000
  ]
}

; Sequence $0D, Tell a Strange Tale / A Curious Tale instrument list. Upload-order sample IDs $18,
; $15, $13, $0C, $03, $0E, $08, $12, $01, $05. First zero at position 11.
dataStruct Sequence0DInstrumentSampleIds, {
  sample_ids = [
    $0018, $0015, $0013, $000C, $0003, $000E, $0008, $0012,
    $0001, $0005, $0000, $0000, $0000, $0000, $0000, $0000
  ]
}

; Sequence $0E, Into the Thick of It instrument list. Upload-order sample IDs $01, $0C, $05, $13,
; $03, $10. First zero at position 7.
dataStruct Sequence0EInstrumentSampleIds, {
  sample_ids = [
    $0001, $000C, $0005, $0013, $0003, $0010, $0000, $0000,
    $0000, $0000, $0000, $0000, $0000, $0000, $0000, $0000
  ]
}

; Sequence $0F, Rose and Ghost / Phantom and a Rose instrument list. Upload-order sample IDs $13,
; $03, $09, $0C, $0E, $05, $10. First zero at position 8.
dataStruct Sequence0FInstrumentSampleIds, {
  sample_ids = [
    $0013, $0003, $0009, $000C, $000E, $0005, $0010, $0000,
    $0000, $0000, $0000, $0000, $0000, $0000, $0000, $0000
  ]
}

; Sequence $10, Did You See the Sea? / Did You See the Ocean? instrument list. Upload-order sample
; IDs $18, $19, $16, $01, $05, $12. First zero at position 7.
dataStruct Sequence10InstrumentSampleIds, {
  sample_ids = [
    $0018, $0019, $0016, $0001, $0005, $0012, $0000, $0000,
    $0000, $0000, $0000, $0000, $0000, $0000, $0000, $0000
  ]
}

; Sequence $11, The Color of the Summer Sky instrument list. Upload-order sample IDs $18, $19,
; $09, $0C, $13, $10, $03, $1D, $12. First zero at position 10.
dataStruct Sequence11InstrumentSampleIds, {
  sample_ids = [
    $0018, $0019, $0009, $000C, $0013, $0010, $0003, $001D,
    $0012, $0000, $0000, $0000, $0000, $0000, $0000, $0000
  ]
}

; Sequence $12, Menu instrument list. Upload-order sample IDs $10, $0C, $09, $12. First zero at
; position 5.
dataStruct Sequence12InstrumentSampleIds, {
  sample_ids = [
    $0010, $000C, $0009, $0012, $0000, $0000, $0000, $0000,
    $0000, $0000, $0000, $0000, $0000, $0000, $0000, $0000
  ]
}

; Sequence $13, The Legend instrument list. Upload-order sample IDs $18, $19, $08, $02, $0C, $13,
; $1D, $10, $0E. First zero at position 10.
dataStruct Sequence13InstrumentSampleIds, {
  sample_ids = [
    $0018, $0019, $0008, $0002, $000C, $0013, $001D, $0010,
    $000E, $0000, $0000, $0000, $0000, $0000, $0000, $0000
  ]
}

; Sequence $14, The Orphan of the Storm / Calm Before the Storm instrument list. Upload-order
; sample IDs $13, $05, $09, $0C, $18, $1E, $1B, $08, $02, $1C, $07, $0D, $0E. First zero at
; position 14.
dataStruct Sequence14InstrumentSampleIds, {
  sample_ids = [
    $0013, $0005, $0009, $000C, $0018, $001E, $001B, $0008,
    $0002, $001C, $0007, $000D, $000E, $0000, $0000, $0000
  ]
}

; Sequence $15, Eight Ringing Bells / A Bell is Tolling instrument list. Upload-order sample IDs
; $13, $05, $09, $0C, $18, $19, $0E, $08, $03. First zero at position 10.
dataStruct Sequence15InstrumentSampleIds, {
  sample_ids = [
    $0013, $0005, $0009, $000C, $0018, $0019, $000E, $0008,
    $0003, $0000, $0000, $0000, $0000, $0000, $0000, $0000
  ]
}

; Sequence $16, Dancing Beasts / Dancing Animals instrument list. Upload-order sample IDs $18,
; $19, $1B, $1A, $14, $1D. First zero at position 7.
dataStruct Sequence16InstrumentSampleIds, {
  sample_ids = [
    $0018, $0019, $001B, $001A, $0014, $001D, $0000, $0000,
    $0000, $0000, $0000, $0000, $0000, $0000, $0000, $0000
  ]
}

; Sequence $17, Victory instrument list. Upload-order sample IDs $18, $06, $1C, $0C, $04, $13.
; First zero at position 7.
dataStruct Sequence17InstrumentSampleIds, {
  sample_ids = [
    $0018, $0006, $001C, $000C, $0004, $0013, $0000, $0000,
    $0000, $0000, $0000, $0000, $0000, $0000, $0000, $0000
  ]
}

; Sequence $18, Boss Defeated instrument list. Upload-order sample IDs $1C, $0C, $0B, $0B. First
; zero at position 5.
dataStruct Sequence18InstrumentSampleIds, {
  sample_ids = [
    $001C, $000C, $000B, $000B, $0000, $0000, $0000, $0000,
    $0000, $0000, $0000, $0000, $0000, $0000, $0000, $0000
  ]
}

; Sequence $19, Cannon Travel Launch instrument list. Upload-order sample IDs $0B, $1B, $1C. First
; zero at position 4.
dataStruct Sequence19InstrumentSampleIds, {
  sample_ids = [
    $000B, $001B, $001C, $0000, $0000, $0000, $0000, $0000,
    $0000, $0000, $0000, $0000, $0000, $0000, $0000, $0000
  ]
}

; Sequence $1A, Cannon Travel instrument list. Upload-order sample IDs $05, $0C, $1C. First zero
; at position 4.
dataStruct Sequence1AInstrumentSampleIds, {
  sample_ids = [
    $0005, $000C, $001C, $0000, $0000, $0000, $0000, $0000,
    $0000, $0000, $0000, $0000, $0000, $0000, $0000, $0000
  ]
}

; Sequence $1B, Ceremony instrument list. Upload-order sample IDs $05, $21, $0C, $07, $05, $1C.
; First zero at position 7.
dataStruct Sequence1BInstrumentSampleIds, {
  sample_ids = [
    $0005, $0021, $000C, $0007, $0005, $001C, $0000, $0000,
    $0000, $0000, $0000, $0000, $0000, $0000, $0000, $0000
  ]
}

; Sequence $1C, Always Together / Together Always instrument list. Upload-order sample IDs $18,
; $19, $1B, $08, $03, $1D, $12, $0C. First zero at position 9.
dataStruct Sequence1CInstrumentSampleIds, {
  sample_ids = [
    $0018, $0019, $001B, $0008, $0003, $001D, $0012, $000C,
    $0000, $0000, $0000, $0000, $0000, $0000, $0000, $0000
  ]
}

; Sequence $1D, A Prayer and a Whisper / Whisper and Mantra instrument list. Upload-order sample
; IDs $10, $05, $1F. First zero at position 4.
dataStruct Sequence1DInstrumentSampleIds, {
  sample_ids = [
    $0010, $0005, $001F, $0000, $0000, $0000, $0000, $0000,
    $0000, $0000, $0000, $0000, $0000, $0000, $0000, $0000
  ]
}

; Sequence $1E, New Continent Rises instrument list. Upload-order sample IDs $1C, $13. First zero
; at position 3.
dataStruct Sequence1EInstrumentSampleIds, {
  sample_ids = [
    $001C, $0013, $0000, $0000, $0000, $0000, $0000, $0000,
    $0000, $0000, $0000, $0000, $0000, $0000, $0000, $0000
  ]
}

; Sequence $1F, Happenings on a Moonlight Night / It Happened Late One Evening instrument list.
; Upload-order sample IDs $1A, $1B, $12, $0D, $1D, $0C, $09. First zero at position 8.
dataStruct Sequence1FInstrumentSampleIds, {
  sample_ids = [
    $001A, $001B, $0012, $000D, $001D, $000C, $0009, $0000,
    $0000, $0000, $0000, $0000, $0000, $0000, $0000, $0000
  ]
}

; Sequence $20, A Curious Happening instrument list. Upload-order sample IDs $18, $19, $15, $16,
; $1D, $09, $12, $10, $0F. First zero at position 10.
dataStruct Sequence20InstrumentSampleIds, {
  sample_ids = [
    $0018, $0019, $0015, $0016, $001D, $0009, $0012, $0010,
    $000F, $0000, $0000, $0000, $0000, $0000, $0000, $0000
  ]
}

; Sequence $21 fanfare instrument list. Upload-order sample IDs $04, $13, $02. First zero at
; position 4.
dataStruct Sequence21InstrumentSampleIds, {
  sample_ids = [
    $0004, $0013, $0002, $0000, $0000, $0000, $0000, $0000,
    $0000, $0000, $0000, $0000, $0000, $0000, $0000, $0000
  ]
}

; Sequence $22, Midge Mallet instrument list. Upload-order sample IDs $0C, $0D, $1D, $06, $1B,
; $1C. First zero at position 7.
dataStruct Sequence22InstrumentSampleIds, {
  sample_ids = [
    $000C, $000D, $001D, $0006, $001B, $001C, $0000, $0000,
    $0000, $0000, $0000, $0000, $0000, $0000, $0000, $0000
  ]
}

; Sequence $23 fanfare instrument list. Upload-order sample IDs $04, $13, $09, $06, $1C, $0C.
; First zero at position 7.
dataStruct Sequence23InstrumentSampleIds, {
  sample_ids = [
    $0004, $0013, $0009, $0006, $001C, $000C, $0000, $0000,
    $0000, $0000, $0000, $0000, $0000, $0000, $0000, $0000
  ]
}

; Sequence $24, A Wish instrument list. Upload-order sample IDs $0C. First zero at position 2.
dataStruct Sequence24InstrumentSampleIds, {
  sample_ids = [
    $000C, $0000, $0000, $0000, $0000, $0000, $0000, $0000,
    $0000, $0000, $0000, $0000, $0000, $0000, $0000, $0000
  ]
}

; Sequence $25, Monarch on the Shore instrument list. Upload-order sample IDs $13, $04, $09, $0C,
; $06, $07, $1C, $05. First zero at position 9.
dataStruct Sequence25InstrumentSampleIds, {
  sample_ids = [
    $0013, $0004, $0009, $000C, $0006, $0007, $001C, $0005,
    $0000, $0000, $0000, $0000, $0000, $0000, $0000, $0000
  ]
}

; Sequence $26, Steel and Traps / Steel and Snare instrument list. Upload-order sample IDs $18,
; $19, $15, $16, $02, $08, $1C. First zero at position 8.
dataStruct Sequence26InstrumentSampleIds, {
  sample_ids = [
    $0018, $0019, $0015, $0016, $0002, $0008, $001C, $0000,
    $0000, $0000, $0000, $0000, $0000, $0000, $0000, $0000
  ]
}

; Sequence $27, Pure Night / Still of the Night instrument list. Upload-order sample IDs $0E, $05.
; First zero at position 3.
dataStruct Sequence27InstrumentSampleIds, {
  sample_ids = [
    $000E, $0005, $0000, $0000, $0000, $0000, $0000, $0000,
    $0000, $0000, $0000, $0000, $0000, $0000, $0000, $0000
  ]
}

; Sequence $28, Flammie Coming instrument list. Upload-order sample IDs $1C, $0E, $0B. First zero
; at position 4.
dataStruct Sequence28InstrumentSampleIds, {
  sample_ids = [
    $001C, $000E, $000B, $0000, $0000, $0000, $0000, $0000,
    $0000, $0000, $0000, $0000, $0000, $0000, $0000, $0000
  ]
}

; Sequence $29, Kind Memories / Fond Memories instrument list. Upload-order sample IDs $12, $11,
; $10, $11. First zero at position 5.
dataStruct Sequence29InstrumentSampleIds, {
  sample_ids = [
    $0012, $0011, $0010, $0011, $0000, $0000, $0000, $0000,
    $0000, $0000, $0000, $0000, $0000, $0000, $0000, $0000
  ]
}

; Sequence $2A, The Holy Intruder / Mystic Invasion instrument list. Upload-order sample IDs $18,
; $19, $15, $16, $13, $08. First zero at position 7.
dataStruct Sequence2AInstrumentSampleIds, {
  sample_ids = [
    $0018, $0019, $0015, $0016, $0013, $0008, $0000, $0000,
    $0000, $0000, $0000, $0000, $0000, $0000, $0000, $0000
  ]
}

; Sequence $2B, In the Darkness' Depths / In the Dead of the Night instrument list. Upload-order
; sample IDs $0A, $03, $13, $05. First zero at position 5.
dataStruct Sequence2BInstrumentSampleIds, {
  sample_ids = [
    $000A, $0003, $0013, $0005, $0000, $0000, $0000, $0000,
    $0000, $0000, $0000, $0000, $0000, $0000, $0000, $0000
  ]
}

; Sequence $2C, Angel's Fear / Fear of the Heavens instrument list. Upload-order sample IDs $13,
; $05, $09, $0C, $10, $1C, $08. First zero at position 8.
dataStruct Sequence2CInstrumentSampleIds, {
  sample_ids = [
    $0013, $0005, $0009, $000C, $0010, $001C, $0008, $0000,
    $0000, $0000, $0000, $0000, $0000, $0000, $0000, $0000
  ]
}

; Sequence $2D, Squaresoft Logo / Whale Call instrument list. Upload-order sample IDs $1F. First
; zero at position 2.
dataStruct Sequence2DInstrumentSampleIds, {
  sample_ids = [
    $001F, $0000, $0000, $0000, $0000, $0000, $0000, $0000,
    $0000, $0000, $0000, $0000, $0000, $0000, $0000, $0000
  ]
}

; Sequence $2E, Mara's Key instrument list. Upload-order sample IDs $05, $13, $0E. First zero at
; position 4.
dataStruct Sequence2EInstrumentSampleIds, {
  sample_ids = [
    $0005, $0013, $000E, $0000, $0000, $0000, $0000, $0000,
    $0000, $0000, $0000, $0000, $0000, $0000, $0000, $0000
  ]
}

; Sequence $2F, Got an Item instrument list. Upload-order sample IDs $05, $13, $0E. First zero at
; position 4.
dataStruct Sequence2FInstrumentSampleIds, {
  sample_ids = [
    $0005, $0013, $000E, $0000, $0000, $0000, $0000, $0000,
    $0000, $0000, $0000, $0000, $0000, $0000, $0000, $0000
  ]
}

; Sequence $30, Elemental Acquired instrument list. Upload-order sample IDs $05, $13, $0E. First
; zero at position 4.
dataStruct Sequence30InstrumentSampleIds, {
  sample_ids = [
    $0005, $0013, $000E, $0000, $0000, $0000, $0000, $0000,
    $0000, $0000, $0000, $0000, $0000, $0000, $0000, $0000
  ]
}

; Sequence $31, Give Love its Rightful Time / Leave Time for Love instrument list. Upload-order
; sample IDs $18, $19, $15, $16, $08, $13, $05, $10, $1D, $0D, $0C. First zero at position 12.
dataStruct Sequence31InstrumentSampleIds, {
  sample_ids = [
    $0018, $0019, $0015, $0016, $0008, $0013, $0005, $0010,
    $001D, $000D, $000C, $0000, $0000, $0000, $0000, $0000
  ]
}

; Sequence $32, The Second Truth From the Left instrument list. Upload-order sample IDs $13, $04,
; $09, $0C, $18, $19, $0E, $08, $02, $16, $15, $03. First zero at position 13.
dataStruct Sequence32InstrumentSampleIds, {
  sample_ids = [
    $0013, $0004, $0009, $000C, $0018, $0019, $000E, $0008,
    $0002, $0016, $0015, $0003, $0000, $0000, $0000, $0000
  ]
}

; Sequence $33, The Curse instrument list. Upload-order sample IDs $20, $21, $1F, $1B, $05. First
; zero at position 6.
dataStruct Sequence33InstrumentSampleIds, {
  sample_ids = [
    $0020, $0021, $001F, $001B, $0005, $0000, $0000, $0000,
    $0000, $0000, $0000, $0000, $0000, $0000, $0000, $0000
  ]
}

; Sequence $34, I Won't Forget instrument list. Upload-order sample IDs $03, $13, $0C. First zero
; at position 4.
dataStruct Sequence34InstrumentSampleIds, {
  sample_ids = [
    $0003, $0013, $000C, $0000, $0000, $0000, $0000, $0000,
    $0000, $0000, $0000, $0000, $0000, $0000, $0000, $0000
  ]
}

; Sequence $35, Ally Joins instrument list. Upload-order sample IDs $03, $05, $0C, $11. First zero
; at position 5.
dataStruct Sequence35InstrumentSampleIds, {
  sample_ids = [
    $0003, $0005, $000C, $0011, $0000, $0000, $0000, $0000,
    $0000, $0000, $0000, $0000, $0000, $0000, $0000, $0000
  ]
}

; Sequence $36, To Reach Tomorrow / Morning is Here instrument list. Upload-order sample IDs $13,
; $1D, $09, $0C, $06, $05, $02. First zero at position 8.
dataStruct Sequence36InstrumentSampleIds, {
  sample_ids = [
    $0013, $001D, $0009, $000C, $0006, $0005, $0002, $0000,
    $0000, $0000, $0000, $0000, $0000, $0000, $0000, $0000
  ]
}

; Sequence $37, One of Them is Hope instrument list. Upload-order sample IDs $13, $05, $02, $0C,
; $0A, $07, $10. First zero at position 8.
dataStruct Sequence37InstrumentSampleIds, {
  sample_ids = [
    $0013, $0005, $0002, $000C, $000A, $0007, $0010, $0000,
    $0000, $0000, $0000, $0000, $0000, $0000, $0000, $0000
  ]
}

; Sequence $38, A Conclusion instrument list. Upload-order sample IDs $05. First zero at position
; 2.
dataStruct Sequence38InstrumentSampleIds, {
  sample_ids = [
    $0005, $0000, $0000, $0000, $0000, $0000, $0000, $0000,
    $0000, $0000, $0000, $0000, $0000, $0000, $0000, $0000
  ]
}

; Sequence $39, Meridian Dance instrument list. Upload-order sample IDs $18, $19, $15, $1C, $02,
; $08, $05, $04, $13, $0C. First zero at position 11.
dataStruct Sequence39InstrumentSampleIds, {
  sample_ids = [
    $0018, $0019, $0015, $001C, $0002, $0008, $0005, $0004,
    $0013, $000C, $0000, $0000, $0000, $0000, $0000, $0000
  ]
}

; Sequence $3A, The Wings No Longer Beat / Now Flightless Wings instrument list. Upload-order
; sample IDs $13, $11, $0C, $0E. First zero at position 5.
dataStruct Sequence3AInstrumentSampleIds, {
  sample_ids = [
    $0013, $0011, $000C, $000E, $0000, $0000, $0000, $0000,
    $0000, $0000, $0000, $0000, $0000, $0000, $0000, $0000
  ]
}

; Sequence $3B, A Conclusion instrument list. Upload-order sample IDs $06, $1D, $09, $0C, $18,
; $19, $1B, $08, $12, $1C. First zero at position 11.
dataStruct Sequence3BInstrumentSampleIds, {
  sample_ids = [
    $0006, $001D, $0009, $000C, $0018, $0019, $001B, $0008,
    $0012, $001C, $0000, $0000, $0000, $0000, $0000, $0000
  ]
}

; Sequence $3C, A Conclusion instrument list. Upload-order sample IDs $06, $1D, $09, $0C, $18,
; $19, $1B, $08, $12, $1C. First zero at position 11.
dataStruct Sequence3CInstrumentSampleIds, {
  sample_ids = [
    $0006, $001D, $0009, $000C, $0018, $0019, $001B, $0008,
    $0012, $001C, $0000, $0000, $0000, $0000, $0000, $0000
  ]
}

; Sequence $3D, A Conclusion instrument list. Upload-order sample IDs $06, $1D, $09, $0C, $18,
; $19, $1B, $08, $12, $1C. First zero at position 11.
dataStruct Sequence3DInstrumentSampleIds, {
  sample_ids = [
    $0006, $001D, $0009, $000C, $0018, $0019, $001B, $0008,
    $0012, $001C, $0000, $0000, $0000, $0000, $0000, $0000
  ]
}

; Sequence $3E, A Conclusion instrument list. Upload-order sample IDs $06, $1D, $09, $0C, $18,
; $19, $1B, $08, $12, $1C. First zero at position 11.
dataStruct Sequence3EInstrumentSampleIds, {
  sample_ids = [
    $0006, $001D, $0009, $000C, $0018, $0019, $001B, $0008,
    $0012, $001C, $0000, $0000, $0000, $0000, $0000, $0000
  ]
}

; Sequence $3F, A Conclusion instrument list. Upload-order sample IDs $06, $1D, $09, $0C, $18,
; $19, $1B, $08, $12, $1C. First zero at position 11.
dataStruct Sequence3FInstrumentSampleIds, {
  sample_ids = [
    $0006, $001D, $0009, $000C, $0018, $0019, $001B, $0008,
    $0012, $001C, $0000, $0000, $0000, $0000, $0000, $0000
  ]
}

dataStruct StoredSequence3FInstrumentSampleIdsCopy1: AudioSequenceInstrumentWords, { sample_ids = [$0006, $001D, $0009, $000C, $0018, $0019, $001B, $0008, $0012, $001C, $0000, $0000, $0000, $0000, $0000, $0000] }

dataStruct StoredSequence3FInstrumentSampleIdsCopy2: AudioSequenceInstrumentWords, { sample_ids = [$0006, $001D, $0009, $000C, $0018, $0019, $001B, $0008, $0012, $001C, $0000, $0000, $0000, $0000, $0000, $0000] }

dataStruct StoredSequence3FInstrumentSampleIdsCopy3: AudioSequenceInstrumentWords, { sample_ids = [$0006, $001D, $0009, $000C, $0018, $0019, $001B, $0008, $0012, $001C, $0000, $0000, $0000, $0000, $0000, $0000] }

; som.md ROM Map 034782-04D33C: Audio / Waveform; Non-Music Audio | som.md Audio Waveforms
; 034782-034E67: 波形 [01]
; Region: Audio_Waveform_01
; Slap Bass
dataStruct AudioSample01Header, {
  payload_bytes = AudioSample02Header - AudioSample01
}
AudioSample01:
  includeAsset("../assets/audio/brr/034784-waveform-01.wav", "som.brr.pcm")

; som.md Audio Waveforms 034E68-035343: 波形 [02]
; Region: Audio_Waveform_02
dataStruct AudioSample02Header: AudioLengthHeader, {
  payload_bytes = AudioSample03Header - AudioSample02
}
AudioSample02:
  includeAsset("../assets/audio/brr/034e6a-waveform-02.wav", "som.brr.pcm")

; som.md Audio Waveforms 035344-0356B7: 波形 [03]
; Region: Audio_Waveform_03
; Beep
dataStruct AudioSample03Header, {
  payload_bytes = AudioSample04Header - AudioSample03
}
AudioSample03:
  includeAsset("../assets/audio/brr/035346-waveform-03.wav", "som.brr.pcm")

; som.md Audio Waveforms 0356B8-03618D: 波形 [04]
; Region: Audio_Waveform_04
dataStruct AudioSample04Header: AudioLengthHeader, {
  payload_bytes = TitleInstrumentS05Header - AudioSample04
}
AudioSample04:
  includeAsset("../assets/audio/brr/0356ba-waveform-04.wav", "som.brr.pcm")

; som.md Audio Waveforms 03618E-036ED9: 波形 [05]
; Region: Audio_Waveform_05
; Choir
dataStruct TitleInstrumentS05Header, {
  payload_bytes = AudioSample06Header - AudioSample05
}
AudioSample05:
  includeAsset("../assets/audio/brr/036190-title-instrument-s05.wav", "som.brr.pcm")

; som.md Audio Waveforms 036EDA-037C0A: 波形 [06]
; Region: Audio_Waveform_06
dataStruct AudioSample06Header: AudioLengthHeader, {
  payload_bytes = AudioSample07Header - AudioSample06
}
AudioSample06:
  includeAsset("../assets/audio/brr/036edc-waveform-06.wav", "som.brr.pcm")

; som.md Audio Waveforms 037C0B-037DC5: 波形 [07]
; Region: Audio_Waveform_07
dataStruct AudioSample07Header: AudioLengthHeader, {
  payload_bytes = TitleInstrumentS08Header - AudioSample07
}
AudioSample07:
  includeAsset("../assets/audio/brr/037c0d-waveform-07.wav", "som.brr.pcm")

; som.md Audio Waveforms 037DC6-0381D2: 波形 [08]
; Region: Audio_Waveform_08
; Bass
dataStruct TitleInstrumentS08Header, {
  payload_bytes = TitleInstrumentS09Header - AudioSample08
}
AudioSample08:
  includeAsset("../assets/audio/brr/037dc8-title-instrument-s08.wav", "som.brr.pcm")

; som.md Audio Waveforms 0381D3-039194: 波形 [09]
; Region: Audio_Waveform_09
; Electric Brass
dataStruct TitleInstrumentS09Header, {
  payload_bytes = AudioSample0AHeader - AudioSample09
}
AudioSample09:
  includeAsset("../assets/audio/brr/0381d5-title-instrument-s09.wav", "som.brr.pcm")

; som.md Audio Waveforms 039195-03A0E1: 波形 [0A]
; Region: Audio_Waveform_0A
dataStruct AudioSample0AHeader: AudioLengthHeader, {
  payload_bytes = AudioSample0BHeader - AudioSample0A
}
AudioSample0A:
  includeAsset("../assets/audio/brr/039197-waveform-0a.wav", "som.brr.pcm")

; som.md Audio Waveforms 03A0E2-03BA8D: 波形 [0B]
; Region: Audio_Waveform_0B
dataStruct AudioSample0BHeader: AudioLengthHeader, {
  payload_bytes = TitleInstrumentS0CHeader - AudioSample0B
}
AudioSample0B:
  includeAsset("../assets/audio/brr/03a0e4-waveform-0b.wav", "som.brr.pcm")

; som.md Audio Waveforms 03BA8E-03CA3D: 波形 [0C]
; Region: Audio_Waveform_0C
; Flute
dataStruct TitleInstrumentS0CHeader, {
  payload_bytes = AudioSample0DHeader - AudioSample0C
}
AudioSample0C:
  includeAsset("../assets/audio/brr/03ba90-title-instrument-s0c.wav", "som.brr.pcm")

; som.md Audio Waveforms 03CA3E-03CC9A: 波形 [0D]
; Region: Audio_Waveform_0D
; Horn 2
dataStruct AudioSample0DHeader, {
  payload_bytes = AudioSample0EHeader - AudioSample0D
}
AudioSample0D:
  includeAsset("../assets/audio/brr/03ca40-waveform-0d.wav", "som.brr.pcm")

; som.md Audio Waveforms 03CC9B-03CF87: 波形 [0E]
; Region: Audio_Waveform_0E
dataStruct AudioSample0EHeader: AudioLengthHeader, {
  payload_bytes = AudioSample0FHeader - AudioSample0E
}
AudioSample0E:
  includeAsset("../assets/audio/brr/03cc9d-waveform-0e.wav", "som.brr.pcm")

; som.md Audio Waveforms 03CF88-03E38A: 波形 [0F]
; Region: Audio_Waveform_0F
dataStruct AudioSample0FHeader: AudioLengthHeader, {
  payload_bytes = TitleInstrumentS10Header - AudioSample0F
}
AudioSample0F:
  includeAsset("../assets/audio/brr/03cf8a-waveform-0f.wav", "som.brr.pcm")

; som.md Audio Waveforms 03E38B-03F33A: 波形 [10]
; Region: Audio_Waveform_10
; Piano
dataStruct TitleInstrumentS10Header, {
  payload_bytes = AudioSample11Header - AudioSample10
}
AudioSample10:
  includeAsset("../assets/audio/brr/03e38d-title-instrument-s10.wav", "som.brr.pcm")

; som.md Audio Waveforms 03F33B-03F4B6: 波形 [11]
; Region: Audio_Waveform_11
dataStruct AudioSample11Header: AudioLengthHeader, {
  payload_bytes = AudioSample12Header - AudioSample11
}
AudioSample11:
  includeAsset("../assets/audio/brr/03f33d-waveform-11.wav", "som.brr.pcm")

; som.md Audio Waveforms 03F4B7-03FBC9: 波形 [12]
; Region: Audio_Waveform_12
; Horn 1
dataStruct AudioSample12Header, {
  payload_bytes = TitleInstrumentS13Header - AudioSample12
}
AudioSample12:
  includeAsset("../assets/audio/brr/03f4b9-waveform-12.wav", "som.brr.pcm")

; som.md Audio Waveforms 03FBCA-041605: 波形 [13]
; Region: Audio_Waveform_13_bank_43
; Violin
; The violin crosses $C40000 inside BRR block 119. Both banks include consecutive slices of the same WAV.
dataStruct TitleInstrumentS13Header, {
  payload_bytes = AudioSample14Header - AudioSample13
}
AudioSample13:
  includeAsset("../assets/audio/brr/03fbcc-title-instrument-s13.wav", "som.brr.segment", startByte: 0, byteLength: 1076)
