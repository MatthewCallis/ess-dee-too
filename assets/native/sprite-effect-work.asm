; Work buffers allocated by the bank $D3 effect routines. All offsets are relative to the allocation.
FIVE_PART_MEMBER_COUNT = 5
MOTION_PARTICLE_COUNT = 20
MOTION_PARTICLE_INACTIVE = $FFFF
MOTION_PARTICLE_FRAME_COUNT = 4
MOTION_PARTICLE_FRAME_TICKS = 4
; The final spawn adds this word to its starting Y and shifts it left four bits for the next group.
MOTION_PARTICLE_FINAL_Y_OFFSET = $7E8434

; Coordinates and velocities are signed 16.8 fixed point, with the fractional byte stored first.
struct FivePartEffectMember $0
  .oam_part: dw
  .x_fraction: db
  .x: dw
  .y_fraction: db
  .y: dw
  .vx_fraction: db
  .vx: dw
  .vy_fraction: db
  .vy: dw
  .age: dw ; Negative delays hide the part until its first active tick.
endstruct

struct FivePartEffectGroup $0
  .members: db[sizeof(FivePartEffectMember) * FIVE_PART_MEMBER_COUNT]
  .origin_x: dw
  .origin_y: dw
  .remaining_starts: dw ; Decremented each time a member starts another path.
  .remaining_at_creation: dw ; The initializer copies its remaining member count here.
endstruct

; The low bytes of y_fraction and vy_fraction feed the carry into the signed integer update.
struct MotionParticleSlot $0
  .oam_part: dw
  .x: dw
  .y: dw
  .y_fraction: dw
  .vy: dw
  .vy_fraction: dw
  .frame: dw ; $FFFF marks an available slot.
  .frame_ticks: dw
endstruct

struct MotionParticleGroup $0
  .slots: db[sizeof(MotionParticleSlot) * MOTION_PARTICLE_COUNT]
  .origin_x: dw
  .origin_y: dw
  .spawn_cursor: dw
  .remaining_spawns: dw
  .spawn_timer: dw
endstruct
