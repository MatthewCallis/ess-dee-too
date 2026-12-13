; The high seven bits encode dimension minus one. Either low flag introduces a
; motif dictionary whose FE/FF separators precede the main tile command stream.
dataType RoomMapPieceStorage
  .width_and_flags: db
  .height_and_flags: db
  .motif_dictionary: db[] max 65535 optional
  .tile_commands: db[] max 65535
endDataType

; The metatile expander consumes a bitstream until it has produced 384 groups
; of four SNES tilemap words. A bank boundary can split a token.
dataType RoomMetatileBitstream
  .encoded_bits: db[] max 65535
endDataType
