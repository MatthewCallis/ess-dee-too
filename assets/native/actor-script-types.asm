; The actor VM dispatches through the 256 bank-C1 handler words at $C12257.
; The $85 and $F8 encodings both resume at descriptor entry +3 after clearing the VM state.
; Field selectors and immediate values are stored in the order read by each handler.

; The field resolver selects the actor's ordinary target for $81 and its magic target for $82.
ACTOR_SCRIPT_FIELD_SELECTOR_TARGET = $81

; Relative branches use signed 7-bit or 15-bit displacements measured after the operand.
; The high byte comes first in the long form. An invalid displacement deliberately exceeds the
; typed field width so assembly rejects the edit after all forward labels resolve.
function actorShort(distance) = select(and(greaterequal(distance, -64), less(distance, 64)), $80 | (distance & $7F), $100)
function actorSwapWord(value) = ((value & $FF) << 8) | ((value >> 8) & $FF)
function actorLong(distance) = select(and(greaterequal(distance, -16384), less(distance, 16384)), actorSwapWord(distance & $7FFF), $10000)
function actorCallWord(target) = select(and(greaterequal(target, ActorProgramRabite), less(target, ActorScriptProgramEnd)), actorSwapWord(target - ActorProgramRabite), $10000)

dataType ActorRelativeShort
  .displacement: db
endDataType

dataType ActorRelativeLong
  .displacement: dw
endDataType

dataType ActorCallCommand
  .opcode: db = $FF
  .cursor: dw
endDataType

dataType ActorSystemEntry
  .cursor: dw
endDataType

macro ActorShortTarget(target)
  emit ActorRelativeShort, { displacement = actorShort((<target>) - pc() - 1) }
endmacro

macro ActorLongTarget(target)
  emit ActorRelativeLong, { displacement = actorLong((<target>) - pc() - 2) }
endmacro

; Parameters preceding the tagged displacement vary by handler. Keep their named fields
; on the command line and select the original width independently of the target distance.
macro ActorBranch(command, width, target)
  emit <command>
  %Actor<width>Target(<target>)
endmacro

macro ActorBranchValue(command, width, target, field)
  emit <command>, { <field> }
  %Actor<width>Target(<target>)
endmacro

macro ActorBranchField(command, width, target, selector, offset, test)
  emit <command>, { <selector>, <offset>, <test> }
  %Actor<width>Target(<target>)
endmacro

macro ActorCall(target)
  emit ActorCallCommand, { cursor = actorCallWord(<target>) }
endmacro

dataType Actor_Return
  .opcode: db = $00
endDataType

dataType Actor_TakeBranchAfterOpcode
  .opcode: db = $01
endDataType

dataType Actor_BranchIfVariableLowNibbleNonzero
  .opcode: db = $02
endDataType

dataType Actor_BranchIfVariableHighNibbleNonzero
  .opcode: db = $03
endDataType

dataType Actor_BranchIfModeLowNibbleNonzero
  .opcode: db = $04
endDataType

dataType Actor_BranchIfModeHighNibbleNonzero
  .opcode: db = $05
endDataType

dataType Actor_TestModeLowZero
  .opcode: db = $08
endDataType

dataType Actor_BranchIfModeHighNibbleZero
  .opcode: db = $09
endDataType

dataType Actor_TestVariableLowNibbleEqualsByte
  .opcode: db = $0A
  .value: db
endDataType

dataType Actor_BranchIfVariableHighNibbleDiffersFromByte
  .opcode: db = $0B
  .value: db
endDataType

dataType Actor_BranchIfModeLowNibbleNotEqualByte
  .opcode: db = $0C
  .value: db
endDataType

dataType Actor_TestModeHighNibbleEqualsByte
  .opcode: db = $0D
  .value: db
endDataType

dataType Actor_TestModeLowNibbleAtMostByte
  .opcode: db = $14
  .value: db
endDataType

dataType Actor_TestModeHighAtMostOperand
  .opcode: db = $15
  .value: db
endDataType

dataType Actor_BranchIfVariableHighNibbleBelowByte
  .opcode: db = $17
  .value: db
endDataType

dataType Actor_BranchIfModeLowNibbleBelowByte
  .opcode: db = $18
  .value: db
endDataType

dataType Actor_IncrementVariableLowNibble
  .opcode: db = $1A
endDataType

dataType Actor_DecrementVariableLowNibble
  .opcode: db = $1E
endDataType

dataType Actor_DecrementVariableHighNibble
  .opcode: db = $1F
endDataType

dataType Actor_DecrementModeLowNibble
  .opcode: db = $20
endDataType

dataType Actor_DecrementModeHighNibble
  .opcode: db = $21
endDataType

dataType Actor_SetVariableLowNibble
  .opcode: db = $25
  .value: db
endDataType

dataType Actor_SetVariableHighNibble
  .opcode: db = $26
  .value: db
endDataType

dataType Actor_SetModeLowNibbleFromByte
  .opcode: db = $27
  .value: db
endDataType

dataType Actor_SetModeHighNibble
  .opcode: db = $28
  .value: db
endDataType

dataType Actor_RandomizeVariableLowNibble
  .opcode: db = $29
  .maximum: db
endDataType

dataType Actor_RandomizeVariableHighNibble
  .opcode: db = $2A
  .maximum: db
endDataType

dataType Actor_RandomizeModeLowNibble
  .opcode: db = $2B
  .maximum: db
endDataType

dataType Actor_RandomizeModeHighNibble
  .opcode: db = $2C
  .maximum: db
endDataType

dataType Actor_BranchIfFieldByteMaskedNonzero
  .opcode: db = $2D
  .selector: db
  .field_offset: db
  .mask: db
endDataType

dataType Actor_BranchIfFieldByteMaskedZero
  .opcode: db = $2E
  .selector: db
  .field_offset: db
  .mask: db
endDataType

dataType Actor_BranchIfFieldByteBelow
  .opcode: db = $2F
  .selector: db
  .field_offset: db
  .threshold: db
endDataType

dataType Actor_BranchIfFieldByteAbove
  .opcode: db = $30
  .selector: db
  .field_offset: db
  .threshold: db
endDataType

dataType Actor_BranchIfNoPartyTargetInClass01
  .opcode: db = $31
endDataType

dataType Actor_BranchIfNoOrdinaryTargetInClass01
  .opcode: db = $32
endDataType

dataType Actor_BranchIfTargetUnavailableOrClassNot01
  .opcode: db = $34
endDataType

dataType Actor_BranchIfTargetUnavailableOrClassNot08
  .opcode: db = $46
endDataType

dataType Actor_BranchIfNoPartyTargetThroughClass02
  .opcode: db = $49
endDataType

dataType Actor_BranchIfNoOrdinaryTargetThroughClass02
  .opcode: db = $4A
endDataType

dataType Actor_BranchIfTargetUnavailableOrClassAbove02
  .opcode: db = $4C
endDataType

dataType Actor_BranchIfNoPartyTargetThroughClass04
  .opcode: db = $4E
endDataType

dataType Actor_BranchIfNoOrdinaryTargetThroughClass04
  .opcode: db = $4F
endDataType

dataType Actor_BranchIfTargetUnavailableOrClassAbove04
  .opcode: db = $51
endDataType

dataType Actor_BranchIfNoPartyTargetThroughClass08
  .opcode: db = $53
endDataType

dataType Actor_BranchIfNoOrdinaryTargetThroughClass08
  .opcode: db = $54
endDataType

dataType Actor_BranchIfTargetUnavailableOrClassAbove08
  .opcode: db = $56
endDataType

dataType Actor_BranchIfNoPartyTargetThroughClass30
  .opcode: db = $58
endDataType

dataType Actor_BranchIfTargetUnavailableOrClassFarBitClear
  .opcode: db = $5A
endDataType

dataType Actor_SelectPartyInFarBandsTarget
  .opcode: db = $5D
endDataType

dataType Actor_TestActorInsideViewportInset
  .opcode: db = $5F
  .selector: db
endDataType

dataType Actor_BranchIfSelectedActorPassesOverflowViewport
  .opcode: db = $60
  .selector: db
endDataType

dataType Actor_CompleteChestInteractionUsingStoredTarget
  .opcode: db = $61
endDataType

dataType Actor_TestAllControlledTargetsThrough96
  .opcode: db = $62
endDataType

dataType Actor_BranchIfTargetUnavailableOrVerticalAlignmentFailsOrClassAbove08
  .opcode: db = $66
endDataType

dataType Actor_BranchIfTargetUnavailableOrVerticalAlignmentFailsOrClassAbove04
  .opcode: db = $68
endDataType

dataType Actor_BranchIfTargetUnavailableOrVerticalAlignmentFailsOrClassAbove30
  .opcode: db = $6A
endDataType

dataType Actor_BranchIfTargetUnavailableOrHorizontalAlignmentFailsOrClassAbove08
  .opcode: db = $6F
endDataType

dataType Actor_BranchIfTargetUnavailableOrHorizontalAlignmentFailsOrClassAbove04
  .opcode: db = $71
endDataType

dataType Actor_BranchIfTargetUnavailableOrHorizontalAlignmentFailsOrClassAbove30
  .opcode: db = $73
endDataType

dataType Actor_BranchIfTargetUnavailableOrMajorUpClear
  .opcode: db = $75
endDataType

dataType Actor_BranchIfTargetUnavailableOrMajorDownClear
  .opcode: db = $77
endDataType

dataType Actor_BranchIfTargetUnavailableOrMajorLeftClear
  .opcode: db = $79
endDataType

dataType Actor_BranchIfTargetUnavailableOrMajorRightClear
  .opcode: db = $7B
endDataType

dataType Actor_RecoverToDescriptorEntry85
  .opcode: db = $85
endDataType

dataType Actor_BranchIfStoredScreenPositionMatches
  .opcode: db = $9D
endDataType

dataType Actor_BranchIfProjectedPositionDiffersFromSaved
  .opcode: db = $9E
endDataType

dataType Actor_SaveScreenPosition
  .opcode: db = $9F
endDataType

dataType Actor_ClearTarget
  .opcode: db = $A0
endDataType

dataType Actor_SelectPartyWithin16Target
  .opcode: db = $A5
endDataType

dataType Actor_SelectOrdinaryWithin16Target
  .opcode: db = $A6
endDataType

dataType Actor_SelectPartyWithin32Target
  .opcode: db = $B1
endDataType

dataType Actor_SelectOrdinaryWithin32Target
  .opcode: db = $B2
endDataType

dataType Actor_SelectPartyWithin48Target
  .opcode: db = $B4
endDataType

dataType Actor_SelectOrdinaryWithin48Target
  .opcode: db = $B5
endDataType

dataType Actor_SelectPartyWithin64Target
  .opcode: db = $B7
endDataType

dataType Actor_SelectOrdinaryWithin64Target
  .opcode: db = $B8
endDataType

dataType Actor_BranchIfFieldWordMaskedNonzero
  .opcode: db = $BA
  .selector: db
  .field_offset: db
  .mask: dw
endDataType

dataType Actor_BranchIfFieldWordMaskedZero
  .opcode: db = $BB
  .selector: db
  .field_offset: db
  .mask: dw
endDataType

dataType Actor_BranchIfFieldWordBelow
  .opcode: db = $BC
  .selector: db
  .field_offset: db
  .threshold: dw
endDataType

dataType Actor_BranchIfFieldWordAbove
  .opcode: db = $BD
  .selector: db
  .field_offset: db
  .threshold: dw
endDataType

dataType Actor_QueueMotionAlongTargetMajorAxis
  .opcode: db = $BE
  .parameter2: db
  .parameter3: db
endDataType

dataType Actor_QueueMotionFromReversedTargetMajorDirection
  .opcode: db = $BF
  .parameter2: db
  .parameter3: db
endDataType

dataType Actor_ClearMagicTarget
  .opcode: db = $C0
endDataType

dataType Actor_CopyTargetToMagicTarget
  .opcode: db = $C1
endDataType

dataType Actor_SetMagicTargetToSelf
  .opcode: db = $C4
endDataType

dataType Actor_FindMagicTargetThroughBand8
  .opcode: db = $D8
endDataType

dataType Actor_StoreSelectedActorFieldByte
  .opcode: db = $DC
  .selector: db
  .field_offset: db
  .value: db
endDataType

dataType Actor_QueueAction2AndClearControlBit0
  .opcode: db = $DF
endDataType

dataType Actor_QueueExplicitMotion
  .opcode: db = $E0
  .direction: db
  .parameter2: db
  .parameter3: db
endDataType

dataType Actor_QueueAction1
  .opcode: db = $E1
endDataType

dataType Actor_QueueSpecialAction
  .opcode: db = $E2
  .action_parameter: db
endDataType

dataType Actor_QueueMotionFromCurrentSpeedMask
  .opcode: db = $E3
  .parameter2: db
  .parameter3: db
endDataType

dataType Actor_QueueMotionTowardTarget
  .opcode: db = $E4
  .parameter2: db
  .parameter3: db
endDataType

dataType Actor_QueueMotionTowardMagicTarget
  .opcode: db = $E5
  .parameter2: db
  .parameter3: db
endDataType

dataType Actor_QueueMotionAwayFromTarget
  .opcode: db = $E6
  .parameter2: db
  .parameter3: db
endDataType

dataType Actor_QueueAction2WithStoredCharge
  .opcode: db = $E8
endDataType

dataType Actor_QueueMagicTargetSpell
  .opcode: db = $E9
  .parameter1: db
  .spell: db
endDataType

dataType Actor_QueueGroupMagicOrFallbackMotion
  .opcode: db = $EA
  .parameter1: db
  .spell: db
endDataType

dataType Actor_QueueEnemySpawn
  .opcode: db = $ED
  .entity_type: db
endDataType

dataType Actor_QueueDeactivation
  .opcode: db = $EE
endDataType

dataType Actor_QueueTypeReplacement
  .opcode: db = $EF
  .parameter1: db
  .entity_type: db
endDataType

dataType Actor_TestAutomaticChargeAgainstCurrentCharge
  .opcode: db = $F2
  .comparison_mode: db
endDataType

dataType Actor_QueueAutomaticChargeAction6
  .opcode: db = $F3
endDataType

dataType Actor_QueueAction7IfControlBit0Set
  .opcode: db = $F4
endDataType

dataType Actor_BranchAboveVisibleSpawnCount
  .opcode: db = $F5
  .threshold: db
endDataType

dataType Actor_RecoverToDescriptorEntryF8
  .opcode: db = $F8
endDataType

dataType Actor_ToggleWeaponFormAndRebuildStats
  .opcode: db = $FC
endDataType

dataType Actor_QueueMotionFromTargetDirectionHighNibble
  .opcode: db = $FD
  .parameter2: db
  .parameter3: db
endDataType

dataType Actor_QueueMotionFromReversedTargetDirectionHighNibble
  .opcode: db = $FE
  .parameter2: db
  .parameter3: db
endDataType
