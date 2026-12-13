; Normal-format sprite source shared by boss, guest and effect frame readers.
; Coordinates are signed pixel offsets. Tile/attribute bits are still in native source form.
dataType SourceOamPart
  .x: s8
  .y: s8
  .tile_attributes: dw
endDataType

dataType NormalOamFrame
  .part_count: db = countof(.parts)
  .form: db = $00
  .parts: SourceOamPart[.part_count] max 127
endDataType

; Boss_CopyFrameCollisionSlots reads three slots in order. A zero extent word omits offsets.
dataType BossCollisionCenter
  .x: s8
  .y: s8
endDataType

dataType BossCollisionSlot
  .half_extents: dw ; Low byte is horizontal half extent, high byte is vertical half extent, in pixels.
  .center: BossCollisionCenter if .half_extents
endDataType

dataType BossCollisionSlots
  .first_body: BossCollisionSlot
  .target: BossCollisionSlot
  .second_body: BossCollisionSlot
endDataType

dataType BossCollisionExtentWord
  .half_extents: dw ; Extent-only storage ends before any center offsets.
endDataType

; The zero part-count and form bytes double as the first body extent in an empty pose.
dataType BossEmptyOamPose
  .header_and_first_body_extent: dw = $0000
  .target: BossCollisionSlot
  .second_body: BossCollisionSlot
endDataType

dataType BossOamPose
  .frame: NormalOamFrame
  .collision: BossCollisionSlots
endDataType

; Background frames use signed pixel origins and bank-C1 tilemap streams.
; Rectangle position and size are in tilemap cells. Collision storage is owned separately.
dataType BossBackgroundRectangle
  .x: db
  .y: db
  .width: db
  .height: db
  .tilemap_pointer: dw
endDataType

dataType BossBackgroundFrame
  .rectangle_count: db = countof(.rectangles)
  .background_tag: db = $FF
  .origin_x: s16
  .origin_y: s16
  .rectangles: BossBackgroundRectangle[.rectangle_count] max 255
endDataType

; A background pose owns its geometry and the collision slots that immediately follow it.
dataType BossBackgroundPose
  .geometry: BossBackgroundFrame
  .collision: BossCollisionSlots
endDataType
