; Actor body records store a header, packed tile tokens, block coordinates and an optional collision tail.
; A run may supply several tiles. The native reader stops after four expanded tiles per block.

; Each 16x16 block stores Y then X. Their high bits hold priority and horizontal flip.
dataType ActorBodyBlockOffset
  .packed_y: db
  .packed_x: db
endDataType

dataType ActorBodyFrame validate som.body-frame
  .header: db
  .tile_words: dw[] max 60
  .block_offsets: ActorBodyBlockOffset[] max 15
  .collision_bytes: db[] max 6 optional
endDataType

; The exclusion rectangle of FrameD20EE6 occupies the first two bytes of its neighbor.
dataType ActorBodyFrameBorrowedCollision validate som.body-frame.borrowed-collision
  .header: db
  .tile_offsets: db[] max 120
  .block_offsets: db[] max 30
endDataType

; Stored fragments own only the indicated bytes, including the header at the bank boundary.
dataType ActorBodyCoordinateByteCopy5
  .coordinate_bytes: db[5]
endDataType

dataType ActorBodyCoordinateByteCopy9
  .coordinate_bytes: db[9]
endDataType

dataType ActorBodyFrameBankEndHeader
  .header: db
endDataType

dataType ActorBodyFrameTwoTileWordPrefix
  .header: db
  .tile_words: dw[2]
endDataType

dataType ActorBodyNineBlockCoordinateCopy
  .block_offsets: ActorBodyBlockOffset[9]
endDataType

; The secondary reader expands byte tokens to four tiles per block. A run consumes a second byte.
dataType SecondaryEffectFrame
  .header: db
  .tile_commands: db[] max 120
  .block_offsets: ActorBodyBlockOffset[] max 15
endDataType

; Five spell frames start directly with tile commands and carry a separate coordinate count.
dataType CompactSecondaryEffectFrame
  .tile_commands: db[] max 255
  .part_count: db
  .block_offsets: ActorBodyBlockOffset[.part_count] max 255
endDataType

; These stored poses have an envelope outside the body reader's input.
dataType StoredBodyFramePrefix
  .tag: db
  .tile_bytes: db
endDataType

; Six bytes follow each complete stored body except the final one, which has four.
dataType StoredBodyFrameTrailer
  .bytes: db[] max 6
endDataType
