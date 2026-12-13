; The save menu copies the tile and attribute bytes straight into OAM.
struct MenuPortraitPart $0
  .tile: db
  .attributes: db
endstruct

; SaveMenu_AppendObjectRecord multiplies both coordinates by eight for OAM.
; The low byte becomes screen Y, the high byte becomes screen X.
struct MenuPortraitPosition $0
  .screen_tile_y: db
  .screen_tile_x: db
endstruct

; Tile-strip destinations are byte offsets into the menu tilemap at WRAM $7E9000.
; Each pair writes the first tile and the tile two slots later on the next row.
dataType MenuVerticalTilePair
  .first_tile: db
  .tilemap_offset: dw
endDataType

dataType MenuHorizontalTileRun
  .columns: db
  .first_tile: db
  .tilemap_offset: dw
endDataType

; Menu_BuildDescriptorTileStrips scans each section to its own zero sentinel.
dataType MenuTileStripScript
  .pairs: MenuVerticalTilePair[]
  .end_pairs: db = $00
  .runs: MenuHorizontalTileRun[]
  .end_runs: db = $00
endDataType

; Menu_InterpretLayoutCommands uses the low five bits for dispatch. A window with
; bit 6 appends its choice rectangle. Bit 7 skips the interior tile writes.
MENU_DRAW_WINDOW = $01
MENU_RECORD_CHOICE = $40
MENU_SKIP_INTERIOR = $80
MENU_COPY_PARTY_RECTANGLE = $03
MENU_COPY_FILE_RECTANGLE = $04
MENU_COPY_STATUS_RECTANGLE = $05
MENU_COPY_WEAPON_RECTANGLE = $06
MENU_COPY_SETTINGS_RECTANGLE = $07
MENU_COPY_HORIZONTAL_RULE = $08
MENU_DRAW_GRID_MARKERS = $09

dataType MenuDrawWindow
  .command: db
  .tilemap_offset: dw
  .height: db
  .width: db
endDataType

; Each handler supplies its own rectangle or marker pattern and reads a destination.
dataType MenuPlacePattern
  .command: db
  .tilemap_offset: dw
endDataType

; MenuLayoutCmd_CopyAttributedRectangle77C7 reads the destination first and ORs
; the final byte into the high byte of every copied tilemap word.
dataType MenuPlaceAttributedRectangle
  .command: db = $02
  .tilemap_offset: dw
  .attributes: db
endDataType

dataType MenuEndLayout
  .terminator: db = $00
endDataType

; Menu_CopyLayoutTileRectangle copies width words per row for height rows.
dataType MenuTileRectangle
  .width: db
  .height: db
  .tiles: dw[]
endDataType

; MenuFrame_BuildMirroredTilemapRuns strides 30 bytes per style, then reads
; seven tile words forward and eight backward to mirror the top and bottom edges.
struct MenuFrameEdgeStyle $0
  .tile_words: dw[15]
endstruct

; The same style selects an eight-byte block. The normal menu path samples the
; first word. The remaining three carry tile/attribute words in the same format.
struct MenuFrameCornerStyle $0
  .tile: dw
  .other_tiles: dw[3]
endstruct

struct MenuTileBase $0
  .tile_word: dw
endstruct

struct MenuOrderMask $0
  .swap_flags: db
endstruct

; Geometry is indexed by twice the menu item number. Rows and columns are tile units.
struct DialogueTileOrigin $0
  .row: db
  .column: db
endstruct

struct DialogueTileSize $0
  .height: db
  .width: db
endstruct

; The renderer compares the high byte to its printed-column count.
struct DialogueTextExtent $0
  .low_byte: db
  .column_limit: db
endstruct

struct MenuTransferSize $0
  .byte_count: dw
endstruct

struct DialoguePaletteSelector $0
  .triplet_index: db
endstruct
