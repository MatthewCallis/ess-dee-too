; Body and secondary effect streams use the same opcode widths. ActorAnimation_FetchFrameOrControl
; and ItemEffect_ReadAnimationCommandLoop dispatch sign-clear bytes as two-byte frame cues.
; The low three timing bits select delay or size. Body actors also apply their facing to the display flags.
dataType ActorAnimFrame
  .timingAndDisplay: db
  .frame: db
endDataType

; $80..$AF select single-byte state changes. $8F..$AA select motion presets; $AB..$AF set the
; movement divider. $FB invokes the effect helper; $FC..$FE check actor state.
dataType ActorAnimControl
  .opcode: db
endDataType

; ActorAnimation_ReadParameterizedControl consumes the following byte before dispatch. The
; selector controls whether it names a palette, a motion parameter, or an actor-state value.
dataType ActorAnimParameter
  .opcode: db
  .argument: db
endDataType

; $F0 packs the Y/X components into the first byte and the Z component into the second.
dataType ActorAnimPackedMotion
  .opcode: db = BODY_ANIMATION_PACKED_MOTION_OPCODE
  .yx: db
  .z: db
endDataType

; $F1 stores one return cursor per actor and transfers to a bank-D1 offset. Another call before
; $FF replaces that cursor, including when two action entries share a tail.
dataType ActorAnimCall
  .opcode: db = ANIMATION_CALL
  .stream: dw
endDataType

ANIM_SCREEN_COLOR_MATH = $F2

; $F2..$F7 consume a fixed-color register value followed by color-math mode and duration.
dataType ActorAnimScreenColor
  .opcode: db
  .fixedColor: db
  .modeAndDuration: db
endDataType

; $F8 gives individual velocity components. The interpreter applies actor facing to X.
dataType ActorAnimVelocity
  .opcode: db = BODY_ANIMATION_FULL_MOTION_OPCODE
  .y: db
  .x: db
  .z: db
endDataType

; $F9 submits two sound parameters with panning calculated from the actor's screen position.
dataType ActorAnimSound
  .opcode: db = BODY_ANIMATION_SOUND_OPCODE
  .soundId: db
  .parameter: db
endDataType

; $FF finishes the stream or resumes the single saved $F1 cursor.
dataType ActorAnimEnd
  .opcode: db = ANIMATION_END
endDataType

; ActorAnimation_ResolveFrameResources doubles the high byte to index the actor's body directory.
; The renderer combines bits 6 and 7 of the low byte with the current display flags.
function bodyFrame(index) = (index) << 8
OBJ_VERTICAL_FLIP_ATTRIBUTE = $80

; Both interpreters dispatch these bytes through ActorAnimation_DispatchMotionOrDisplayCommand.
ANIM_RESTORE_BODY_PALETTE = $80
ANIM_RESTORE_WEAPON_PALETTE = $81
ANIM_RESET_WEAPON_EFFECT = $83
ANIM_SHAKE_DISPLAY_BIT_02 = $84
ANIM_SHAKE_DISPLAY_BIT_01 = $85
ANIM_SET_DISPLAY_BIT_40 = $86
ANIM_SET_DISPLAY_BIT_20 = $87
ANIM_CLEAR_DISPLAY_HIGH_BITS = $88
ANIM_REMOVE_ACTOR = $89
ANIM_CLEAR_SCREEN_SHAKE = $8A
ANIM_SCREEN_SHAKE_E0 = $8B
ANIM_RESTART_WEAPON_PALETTE_CYCLE = $8D

; The argument selects a body or weapon palette. $B3 copies colors while preserving the weapon palette ID.
ANIM_SET_BODY_PALETTE = $B0
ANIM_SET_WEAPON_PALETTE = $B1
ANIM_COPY_WEAPON_PALETTE = $B3
ANIM_SET_BODY_PALETTE_RANGE = $B4

; ActorAnimation_DispatchExtendedControlValue interprets the parameter as a palette, speed or screen effect.
ANIM_REQUEST_SCREEN_FLASH = $B5
ANIM_SET_WEAPON_PALETTE_DIVIDER = $B9
ANIM_SET_WEAPON_PALETTE_RANGE = $BA
ANIM_SET_SCREEN_SHAKE = $BC
ANIM_SET_Y_SPEED = $D1
ANIM_SET_FACING_X_SPEED = $D2
ANIM_SET_Z_SPEED = $D3
ANIM_START_REFERENCED_ACTOR_ACTION = $D4

; The low three opcode bits select the cycle span and mode. The argument is the first palette.
ANIM_CYCLE_WEAPON_PALETTE = $C0
ANIM_CYCLE_BODY_PALETTE = $C8

; $FD advances when the overlay is clear. Overlay $20 also invokes the caster animation handler.
ANIM_WAIT_FOR_OVERLAY = $FD
