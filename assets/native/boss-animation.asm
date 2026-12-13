; Bank C2 dispatch masks odd tokens with $FE. These are stored byte values.
BOSS_ANIM_TOGGLE_HORIZONTAL_FLIP = $01
BOSS_ANIM_TOGGLE_VERTICAL_FLIP = $03
BOSS_ANIM_CLEAR_HORIZONTAL_FLIP = $05
BOSS_ANIM_SET_HORIZONTAL_FLIP = $07
BOSS_ANIM_CLEAR_VERTICAL_FLIP = $09
BOSS_ANIM_SET_VERTICAL_FLIP = $0B
BOSS_ANIM_MOVE_WITH_COLLISION_AND_SLIDE = $0D
BOSS_ANIM_RELOAD_CURRENT_ACTOR = $0F
BOSS_ANIM_SET_STREAM_CURSOR = $11
BOSS_ANIM_STORE_RELATIVE_ACTOR_WORD = $13
BOSS_ANIM_SELECT_SEQUENCE = $15
BOSS_ANIM_REQUEST_SOUND = $17
BOSS_ANIM_SET_ACTOR_BYTE_A2 = $19
BOSS_ANIM_RESTART_CURSOR = $1B
BOSS_ANIM_SET_TARGET_ACTION = $1D
BOSS_ANIM_PLACE_TARGET_AT_RELATIVE_POSITION = $1F
BOSS_ANIM_SET_LINKED_PARTY_ANIMATION_OVERRIDE = $21
BOSS_ANIM_SET_LINKED_ACTOR_POSITION_BYTES = $23
BOSS_ANIM_ALLOCATE_OFFSET_ANIMATION_CHILD = $25
BOSS_ANIM_CLEAR_CANVAS_WITH_DMA = $27
BOSS_ANIM_ENABLE_PART_OMISSION = $29
BOSS_ANIM_CLEAR_BLINK_AND_PART_OMISSION = $2B
BOSS_ANIM_QUEUE_SELECTED_ACTOR_SOUND = $2D
BOSS_ANIM_STORE_ACTOR_WORD_0022 = $2F
BOSS_ANIM_STORE_ACTOR_WORD_0088 = $31
BOSS_ANIM_ALLOCATE_OFFSET_CHILD_WITH_EXPLICIT_FLAGS = $33

BOSS_ANIM_HOLD = $00

; The near pointer bank is selected by the consuming boss routine.
struct BossNearTarget $0
  .target: dw
endstruct

; Shadow and heading selectors read 16-bit animation indexes or facing masks.
struct BossAnimationIndexWord $0
  .animationIndex: dw
endstruct

struct BossFacingBitsWord $0
  .facingBits: dw
endstruct

struct BossAnimFrameRecord $0
  .frame: dw
  .ticks: db
endstruct

struct BossAnimationOpcode $0
  .opcode: db
endstruct

struct BossAnimMoveWithCollisionAndSlideRecord $0
  .opcode: db
  .xDelta: db ; Signed displacement, stored in two's complement.
  .yDelta: db ; Signed displacement, stored in two's complement.
endstruct

struct BossAnimSetStreamCursorRecord $0
  .opcode: db
  .streamOffset: dw
endstruct

struct BossAnimStoreRelativeActorWordRecord $0
  .opcode: db
  .actorOffset: dw
  .value: dw
endstruct

struct BossAnimSelectSequenceRecord $0
  .opcode: db
  .animationIndex: dw
endstruct

struct BossAnimRequestSoundRecord $0
  .opcode: db
  .soundRequest: dw
endstruct

struct BossAnimSetActorByteA2Record $0
  .opcode: db
  .frameBank: db
endstruct

struct BossAnimSetTargetActionRecord $0
  .opcode: db
  .action: db
endstruct

struct BossAnimPlaceTargetAtRelativePositionRecord $0
  .opcode: db
  .xOffset: db ; Signed displacement, stored in two's complement.
  .yOffset: db ; Signed displacement, stored in two's complement.
endstruct

struct BossAnimSetLinkedPartyAnimationOverrideRecord $0
  .opcode: db
  .frame: db
  .animation: db
endstruct

struct BossAnimSetLinkedActorPositionBytesRecord $0
  .opcode: db
  .positionByte06: db
  .positionByte07: db
  .animation: db
endstruct

struct BossAnimAllocateOffsetAnimationChildRecord $0
  .opcode: db
  .animationIndex: dw
  .xOffset: db ; Signed displacement, stored in two's complement.
  .yOffset: db ; Signed displacement, stored in two's complement.
endstruct

struct BossAnimQueueSelectedActorSoundRecord $0
  .opcode: db
  .soundRequest: dw
endstruct

struct BossAnimStoreActorWord0022Record $0
  .opcode: db
  .value: dw
endstruct

struct BossAnimStoreActorWord0088Record $0
  .opcode: db
  .value: dw
endstruct

struct BossAnimAllocateOffsetChildWithExplicitFlagsRecord $0
  .opcode: db
  .animationIndex: dw
  .allocationFlags: dw
  .xOffset: db ; Signed displacement, stored in two's complement.
  .yOffset: db ; Signed displacement, stored in two's complement.
endstruct

struct BossInitializationDescriptor $0
  .actor_allocation: dw
  .render_flags: dw
  .initialize_hook: dw
  .select_sequence_hook: dw
  .transition_hook: dw
  .alternate_hook: dw
  .initial_sequence: dw
  .alternate_sequence: dw
  .mode_pointer_table: dw
  .shadow_variant: dw
  .defeat_callback: dw
  .signed_offset: dw
  .late_state_table: dw
endstruct

; Each VM record starts at the current ROM cursor. Its identity names fields in the debug map.
; Frame records contain an even near pointer followed by an update count in native ticks.
macro BossAnimFrame(record, frame, ticks)
  assert (<frame> & 1) == 0, "Invalid boss animation operand in <record>"
  dataStruct <record>: BossAnimFrameRecord, { frame = <frame>, ticks = <ticks> }
endmacro

macro BossAnimToggleHorizontalFlip(record)
  dataStruct <record>: BossAnimationOpcode, { opcode = BOSS_ANIM_TOGGLE_HORIZONTAL_FLIP }
endmacro

macro BossAnimToggleVerticalFlip(record)
  dataStruct <record>: BossAnimationOpcode, { opcode = BOSS_ANIM_TOGGLE_VERTICAL_FLIP }
endmacro

macro BossAnimClearHorizontalFlip(record)
  dataStruct <record>: BossAnimationOpcode, { opcode = BOSS_ANIM_CLEAR_HORIZONTAL_FLIP }
endmacro

macro BossAnimSetHorizontalFlip(record)
  dataStruct <record>: BossAnimationOpcode, { opcode = BOSS_ANIM_SET_HORIZONTAL_FLIP }
endmacro

macro BossAnimClearVerticalFlip(record)
  dataStruct <record>: BossAnimationOpcode, { opcode = BOSS_ANIM_CLEAR_VERTICAL_FLIP }
endmacro

macro BossAnimSetVerticalFlip(record)
  dataStruct <record>: BossAnimationOpcode, { opcode = BOSS_ANIM_SET_VERTICAL_FLIP }
endmacro

macro BossAnimMoveWithCollisionAndSlide(record, xDelta, yDelta)
  assert <xDelta> >= -128, "Invalid boss animation operand in <record>"
  assert <xDelta> <= 127, "Invalid boss animation operand in <record>"
  assert <yDelta> >= -128, "Invalid boss animation operand in <record>"
  assert <yDelta> <= 127, "Invalid boss animation operand in <record>"
  dataStruct <record>: BossAnimMoveWithCollisionAndSlideRecord, { opcode = BOSS_ANIM_MOVE_WITH_COLLISION_AND_SLIDE, xDelta = (<xDelta> & $FF), yDelta = (<yDelta> & $FF) }
endmacro

macro BossAnimReloadCurrentActor(record)
  dataStruct <record>: BossAnimationOpcode, { opcode = BOSS_ANIM_RELOAD_CURRENT_ACTOR }
endmacro

macro BossAnimSetStreamCursor(record, streamOffset)
  dataStruct <record>: BossAnimSetStreamCursorRecord, { opcode = BOSS_ANIM_SET_STREAM_CURSOR, streamOffset = <streamOffset> }
endmacro

macro BossAnimStoreRelativeActorWord(record, actorOffset, value)
  dataStruct <record>: BossAnimStoreRelativeActorWordRecord, { opcode = BOSS_ANIM_STORE_RELATIVE_ACTOR_WORD, actorOffset = <actorOffset>, value = <value> }
endmacro

macro BossAnimSelectSequence(record, animationIndex)
  dataStruct <record>: BossAnimSelectSequenceRecord, { opcode = BOSS_ANIM_SELECT_SEQUENCE, animationIndex = <animationIndex> }
endmacro

macro BossAnimRequestSound(record, soundRequest)
  dataStruct <record>: BossAnimRequestSoundRecord, { opcode = BOSS_ANIM_REQUEST_SOUND, soundRequest = <soundRequest> }
endmacro

macro BossAnimSetActorByteA2(record, frameBank)
  dataStruct <record>: BossAnimSetActorByteA2Record, { opcode = BOSS_ANIM_SET_ACTOR_BYTE_A2, frameBank = <frameBank> }
endmacro

macro BossAnimRestartCursor(record)
  dataStruct <record>: BossAnimationOpcode, { opcode = BOSS_ANIM_RESTART_CURSOR }
endmacro

macro BossAnimSetTargetAction(record, action)
  dataStruct <record>: BossAnimSetTargetActionRecord, { opcode = BOSS_ANIM_SET_TARGET_ACTION, action = <action> }
endmacro

macro BossAnimPlaceTargetAtRelativePosition(record, xOffset, yOffset)
  assert <xOffset> >= -128, "Invalid boss animation operand in <record>"
  assert <xOffset> <= 127, "Invalid boss animation operand in <record>"
  assert <yOffset> >= -128, "Invalid boss animation operand in <record>"
  assert <yOffset> <= 127, "Invalid boss animation operand in <record>"
  dataStruct <record>: BossAnimPlaceTargetAtRelativePositionRecord, { opcode = BOSS_ANIM_PLACE_TARGET_AT_RELATIVE_POSITION, xOffset = (<xOffset> & $FF), yOffset = (<yOffset> & $FF) }
endmacro

macro BossAnimSetLinkedPartyAnimationOverride(record, frame, animation)
  dataStruct <record>: BossAnimSetLinkedPartyAnimationOverrideRecord, { opcode = BOSS_ANIM_SET_LINKED_PARTY_ANIMATION_OVERRIDE, frame = <frame>, animation = <animation> }
endmacro

macro BossAnimSetLinkedActorPositionBytes(record, positionByte06, positionByte07, animation)
  dataStruct <record>: BossAnimSetLinkedActorPositionBytesRecord, { opcode = BOSS_ANIM_SET_LINKED_ACTOR_POSITION_BYTES, positionByte06 = <positionByte06>, positionByte07 = <positionByte07>, animation = <animation> }
endmacro

macro BossAnimAllocateOffsetAnimationChild(record, animationIndex, xOffset, yOffset)
  assert <xOffset> >= -128, "Invalid boss animation operand in <record>"
  assert <xOffset> <= 127, "Invalid boss animation operand in <record>"
  assert <yOffset> >= -128, "Invalid boss animation operand in <record>"
  assert <yOffset> <= 127, "Invalid boss animation operand in <record>"
  dataStruct <record>: BossAnimAllocateOffsetAnimationChildRecord, { opcode = BOSS_ANIM_ALLOCATE_OFFSET_ANIMATION_CHILD, animationIndex = <animationIndex>, xOffset = (<xOffset> & $FF), yOffset = (<yOffset> & $FF) }
endmacro

macro BossAnimClearCanvasWithDma(record)
  dataStruct <record>: BossAnimationOpcode, { opcode = BOSS_ANIM_CLEAR_CANVAS_WITH_DMA }
endmacro

macro BossAnimEnablePartOmission(record)
  dataStruct <record>: BossAnimationOpcode, { opcode = BOSS_ANIM_ENABLE_PART_OMISSION }
endmacro

macro BossAnimClearBlinkAndPartOmission(record)
  dataStruct <record>: BossAnimationOpcode, { opcode = BOSS_ANIM_CLEAR_BLINK_AND_PART_OMISSION }
endmacro

macro BossAnimQueueSelectedActorSound(record, soundRequest)
  dataStruct <record>: BossAnimQueueSelectedActorSoundRecord, { opcode = BOSS_ANIM_QUEUE_SELECTED_ACTOR_SOUND, soundRequest = <soundRequest> }
endmacro

macro BossAnimStoreActorWord0022(record, value)
  dataStruct <record>: BossAnimStoreActorWord0022Record, { opcode = BOSS_ANIM_STORE_ACTOR_WORD_0022, value = <value> }
endmacro

macro BossAnimStoreActorWord0088(record, value)
  dataStruct <record>: BossAnimStoreActorWord0088Record, { opcode = BOSS_ANIM_STORE_ACTOR_WORD_0088, value = <value> }
endmacro

macro BossAnimAllocateOffsetChildWithExplicitFlags(record, animationIndex, allocationFlags, xOffset, yOffset)
  assert <xOffset> >= -128, "Invalid boss animation operand in <record>"
  assert <xOffset> <= 127, "Invalid boss animation operand in <record>"
  assert <yOffset> >= -128, "Invalid boss animation operand in <record>"
  assert <yOffset> <= 127, "Invalid boss animation operand in <record>"
  dataStruct <record>: BossAnimAllocateOffsetChildWithExplicitFlagsRecord, { opcode = BOSS_ANIM_ALLOCATE_OFFSET_CHILD_WITH_EXPLICIT_FLAGS, animationIndex = <animationIndex>, allocationFlags = <allocationFlags>, xOffset = (<xOffset> & $FF), yOffset = (<yOffset> & $FF) }
endmacro

; BossAI_ReadModeSequence stops at $FF and uses each preceding byte as a mode index.
dataType BossModeSequence
  .modes: db[] max 65535
  .terminator: db = BOSS_AI_STREAM_END
endDataType

; BossAI_ReadModeCommand dispatches a byte opcode, then consumes the operands of that opcode.
dataType BossModeSelectAnimation
  .opcode: db = $00
  .animation: dw
endDataType

; Each axis stores the fractional word before the signed integer speed.
dataType BossModeSetMovementVector
  .opcode: db = $01
  .x_subpixel_speed: dw
  .x_speed: dw
  .y_subpixel_speed: dw
  .y_speed: dw
  .z_subpixel_speed: dw
  .z_speed: dw
endDataType

dataType BossModeSetSecondaryProcedure
  .opcode: db = $02
  .procedure: dw
endDataType

dataType BossModeSetUpdateHook
  .opcode: db = $03
  .hook: dw
endDataType

dataType BossModeSetCompletionHook
  .opcode: db = $04
  .hook: dw
endDataType

dataType BossModeSetModeTimeout
  .opcode: db = $05
  .ticks: dw
endDataType

dataType BossModeSetHorizontalFlip
  .opcode: db = $06
endDataType

dataType BossModeClearHorizontalFlip
  .opcode: db = $0A
endDataType

dataType BossModeQueueSpell
  .opcode: db = $0E
  .request: dw
endDataType

; The spawn position adds signed byte offsets to the current actor.
dataType BossModeCreateOffsetAttack
  .opcode: db = $0F
  .attack: db
  .x_offset: db
  .y_offset: db
endDataType

dataType BossModeCallActorOperation
  .opcode: db = $10
  .callback: dw
endDataType

dataType BossModeWriteActorField
  .opcode: db = $11
  .actor_offset: dw
  .value: dw
endDataType

dataType BossModeQueueSelectedActorSound
  .opcode: db = $12
  .request: dw
endDataType

dataType BossModeEquipAttackWeapon
  .opcode: db = $13
  .weapon: dw
endDataType

dataType BossModeRequestSoundWithParameter0F
  .opcode: db = $14
  .request: dw
endDataType

; The interpreter adds the saved actor cursor to this bank-C2 stream base.
dataType BossModeJumpModeStream
  .opcode: db = $15
  .stream_base: dw
endDataType

dataType BossModeEnd
  .opcode: db = $FF
endDataType
