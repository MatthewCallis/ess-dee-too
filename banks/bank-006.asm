; Generated bank 006.

org $C60000

; 256 Mode 7 characters. Each byte expands low pixel first; the same PNG supplies the per-tile palette selectors at $C67D80.
WorldMapFlightTilePixels:
  assert (WorldMapFlightTilePixels & $FFFF) == 0
  includeAsset("../assets/images/world/flight-mode7-tiles.png", "som.world.packed-tiles", tiles: 256, paletteGroups: "per-tile")

; som.md ROM Map 062000-062FFF: Graphics / グラフィック; Clouds (4BPP)
; Region: Graphics_Clouds
; 128 planar tiles in storage order. The embedded grayscale palette identifies pixel indices; the display palette is unknown.
StoredWorldCloudTiles:
  includeAsset("../assets/images/world/stored-world-cloud-tiles.png", "snes.tile.4bpp", layout: { tileOrder: "row-major" }, palette: "embedded")

; som.md ROM Map 063000-063FFF: Graphics / グラフィック; Flamie (7 Blank 8x8) (4BPP)
; Region: Graphics_Flamie
FlammieFlightComponentTiles:
  includeAsset("../assets/images/objects/flammie-flight-components-frames.png", "som.sprite.frames", layout: "../assets/images/objects/flammie-flight-components-frames.layout.json", palettes: "../assets/palettes/rom-palettes.json", segment: "world-flight-object-tiles")

; Low-bank save area for the 48-byte direct-page workspace used during the reveal.
Mode7RevealScratchBackup = $1040

; Save P/DB, copy 48 bytes of low-bank scratch from 0020 to 1040, invoke C64028 and restore the
; scratch copy before restoring P/DB. The nested operation, not the wrapper, owns the
; transformation.
Mode7Presentation_RunWithSavedScratch:
  PHP
  PHB
  REP #$30
  LDX.w #Mode7RevealObjectWork.object_x
  LDY.w #Mode7RevealScratchBackup
  LDA.w #$002F
  MVN $00,$00
  SEP #$20
  JSR.w (Mode7Reveal_RunPresentation & $FFFF)
  REP #$20
  LDX.w #Mode7RevealScratchBackup
  LDY.w #Mode7RevealObjectWork.object_x
  LDA.w #$002F
  MVN $00,$00
  SEP #$20
  PLB
  PLP
  RTL

; Configure the Mode 7 display, stage the opening CGRAM HDMA sweep, and update the object list and
; affine matrix over successive VBlanks. The final brightness ramp returns control to the
; saved-scratch wrapper.
Mode7Reveal_RunPresentation:
  LDA.b #$8F
  STA.w INIDISP
  LDA.b #$01
  STA.w NMITIMEN
  STZ.w HDMAEN
  LDA.b #$02
  STA.w OBJSEL
  LDA.b #$07
  STA.w BGMODE
  STZ.w MOSAIC
  STZ.w BG1HOFS
  STZ.w BG1HOFS
  LDA.b #$FF
  STA.w BG1VOFS
  LDA.b #$FE
  STA.w BG1VOFS
  LDA.b #$80
  STA.w M7SEL
  LDA.b #$01
  STZ.w M7A
  STA.w M7A
  STZ.w M7B
  STZ.w M7B
  STZ.w M7C
  STZ.w M7C
  STZ.w M7D
  STA.w M7D
  STZ.w M7X
  STZ.w M7X
  STZ.w M7Y
  STZ.w M7Y
  LDA.b #$11
  STA.w TM
  STZ.w TS
  STZ.w TMW
  STZ.w TSW
  STZ.w CGWSEL
  STZ.w CGADSUB
  LDA.b #$E0
  STA.w COLDATA
  JSR.w (Mode7Reveal_InitializeVideoMemory & $FFFF)
  LDA.b #$00
  STA.w DMAP6
  LDA.b #(CGADD & $FF)
  STA.w BBAD6
  LDX.w #MODE7_REVEAL_CGADD_HDMA_TABLE
  STX.w A1T6L
  STZ.w A1B6
  LDA.b #$02
  STA.w DMAP7
  LDA.b #(CGDATA & $FF)
  STA.w BBAD7
  LDX.w #MODE7_REVEAL_CGDATA_HDMA_TABLE
  STX.w A1T7L
  STZ.w A1B7
  STZ.b Mode7RevealBackdropWork.expansion_extent
  STZ.b ((Mode7RevealBackdropWork.expansion_extent + $01) & $FF)
  JSR.w (Mode7Reveal_BuildBackdropHdmaTables & $FFFF)
  LDX.w #$2801
  STX.w RAM_AUDIO_REQUEST & $FFFF
  LDX.w #$FF0E
  STX.w (RAM_AUDIO_REQUEST + $02) & $FFFF
  JSL.l AudioProcessRequestEntry
  JSR.w (Mode7Reveal_WaitNextVblank & $FFFF)
  LDA.b #$C0
  STA.w HDMAEN
  LDA.b #$0F
  STA.w INIDISP
Mode7Reveal_AnimateBackdropExpansion:
  JSR.w (Mode7Reveal_StagePresentationObjects & $FFFF)
  JSR.w (Mode7Reveal_WaitNextVblank & $FFFF)
  JSR.w (Mode7Reveal_BuildBackdropHdmaTables & $FFFF)
  JSL.l Mode7Reveal_UploadOam
  LDA.b Mode7RevealBackdropWork.expansion_extent
  CLC
  ADC.b #$10
  STA.b Mode7RevealBackdropWork.expansion_extent
  CMP.b #$E0
  BNE Mode7Reveal_AnimateBackdropExpansion
  JSR.w (Mode7Reveal_StagePresentationObjects & $FFFF)
  JSR.w (Mode7Reveal_WaitNextVblank & $FFFF)
  STZ.w HDMAEN
  STZ.w CGADD
  LDA.b RAM_TEXT_ACTIVE & $FF
  STA.w CGDATA
  LDA.b RAM_SCREEN_SHAKE_FLAGS & $FF
  STA.w CGDATA
  LDA.b #$03
  STA.b Mode7RevealDecelerationWork.frame_divider
  LDX.w #$0010
  STX.b RAM_BG_PENDING_TILEMAP_EDGE_UNITS_V & $FF
  BRA Mode7Reveal_UploadAndAdvanceDeceleration

Mode7Reveal_AnimateDeceleratingObjects:
  JSR.w (Mode7Reveal_StagePresentationObjects & $FFFF)
  JSR.w (Mode7Reveal_WaitNextVblank & $FFFF)
Mode7Reveal_UploadAndAdvanceDeceleration:
  JSL.l Mode7Reveal_UploadOam
  REP #$20
  LDA.b Mode7RevealBackdropWork.expansion_extent
  CLC
  ADC.b RAM_BG_PENDING_TILEMAP_EDGE_UNITS_V & $FF
  STA.b Mode7RevealBackdropWork.expansion_extent
  SEP #$20
  DEC.b Mode7RevealDecelerationWork.frame_divider
  BNE Mode7Reveal_AnimateDeceleratingObjects
  LDA.b #$03
  STA.b Mode7RevealDecelerationWork.frame_divider
  DEC.b RAM_BG_PENDING_TILEMAP_EDGE_UNITS_V & $FF
  LDA.b RAM_BG_PENDING_TILEMAP_EDGE_UNITS_V & $FF
  CMP.b #$01
  BNE Mode7Reveal_AnimateDeceleratingObjects
  JSR.w (Mode7Reveal_StagePresentationObjects & $FFFF)
  JSR.w (Mode7Reveal_WaitNextVblank & $FFFF)
  JSL.l Mode7Reveal_UploadOam
  LDA.b #$4C
  STA.w BG1HOFS
  LDA.b #$FF
  STA.w BG1HOFS
  LDA.b #$D9
  STA.b Mode7RevealAffineWork.background_scroll_y
  STA.w BG1VOFS
  LDA.b #$FF
  STA.w BG1VOFS
  STA.w M7X
  STZ.w M7X
  STA.w M7Y
  STZ.w M7Y
  LDA.b #$30
  STA.b (RAM_BUTTONS_HELD + $02) & $FF
  LDX.w #$0001
  STX.b RAM_BG3_SCROLL_Y & $FF
  STX.b RAM_BUTTONS_HELD & $FF
  STX.b (RAM_BUTTONS_HELD + $04) & $FF
  JSR.w (Mode7Reveal_PublishAffineMatrix & $FFFF)
  REP #$20
  LDA.b Mode7RevealBackdropWork.expansion_extent
  CLC
  ADC.w #$0001
  STA.b Mode7RevealBackdropWork.expansion_extent
  SEP #$20
  STZ.b (RAM_BUTTONS_HELD + $03) & $FF
Mode7Reveal_AnimateAffineFrame:
  JSR.w (Mode7Reveal_StagePresentationObjects & $FFFF)
  JSR.w (Mode7Reveal_WaitNextVblank & $FFFF)
  JSL.l Mode7Reveal_UploadOam
  LDA.b Mode7RevealAffineWork.background_scroll_y
  STA.w BG1VOFS
  LDA.b #$FF
  STA.w BG1VOFS
  DEC.b Mode7RevealAffineWork.background_scroll_y
  LDA.b #$10
  STA.w M7X
  STZ.w M7X
  STA.w M7Y
  STZ.w M7Y
  JSR.w (Mode7Reveal_PublishAffineMatrix & $FFFF)
  DEC.b (RAM_BUTTONS_HELD + $02) & $FF
  BPL Mode7Reveal_AdvanceAffineScale
  LDA.b #$47
  STA.b (RAM_BUTTONS_HELD + $02) & $FF
Mode7Reveal_AdvanceAffineScale:
  LDX.b (RAM_BUTTONS_HELD + $04) & $FF
  STX.b RAM_MAP_LAYER2_TRANSPARENCY_ENABLED & $FF
  LDA.b (RAM_BUTTONS_HELD + $03) & $FF
  STA.b Mode7RevealScaleWork.phase_index
  JSR.w (Mode7Reveal_AccumulateScaleStep & $FFFF)
  REP #$20
  LDA.b RAM_MAP_LAYER2_TRANSPARENCY_ENABLED & $FF
  LSR.b ((Mode7RevealScaleWork.fraction_remainder + $01) & $FF)
  ROR
  LSR.b ((Mode7RevealScaleWork.fraction_remainder + $01) & $FF)
  ROR
  CLC
  ADC.b (RAM_BUTTONS_HELD + $04) & $FF
  STA.b RAM_BG3_SCROLL_Y & $FF
  STA.b RAM_BUTTONS_HELD & $FF
  LDA.b Mode7RevealBackdropWork.expansion_extent
  CLC
  ADC.w #$0001
  STA.b Mode7RevealBackdropWork.expansion_extent
  SEP #$20
  INC.b (RAM_BUTTONS_HELD + $03) & $FF
  LDA.b (RAM_BUTTONS_HELD + $03) & $FF
  CMP.b #$04
  BCC Mode7Reveal_CheckAffineScale
  ASL.b (RAM_BUTTONS_HELD + $04) & $FF
  ROL.b (RAM_BUTTONS_HELD + $05) & $FF
  STZ.b (RAM_BUTTONS_HELD + $03) & $FF
Mode7Reveal_CheckAffineScale:
  LDX.b (RAM_BUTTONS_HELD + $04) & $FF
  BNE Mode7Reveal_AnimateAffineFrame
  JSR.w (Mode7Reveal_FadeToBlack & $FFFF)
  RTS

; Build matching line counts for CGADD and CGDATA. The upper bands supply the reveal backdrop word
; and the trailing bands supply zero. Split runs above 127 lines and terminate both tables.
Mode7Reveal_BuildBackdropHdmaTables:
  LDX.w #MODE7_REVEAL_CGADD_HDMA_TABLE
  LDY.w #MODE7_REVEAL_CGDATA_HDMA_TABLE
  LDA.b Mode7RevealBackdropWork.expansion_extent
  CMP.b #$80
  BCS Mode7Reveal_SplitUpperBackdropRun
  STA.b ((Mode7RevealCgaddHdmaTable.run_0_line_count - MODE7_REVEAL_CGADD_HDMA_TABLE) & $FF),x
  STA.w $0000,y
  STZ.b ((Mode7RevealCgaddHdmaTable.run_0_terminator - MODE7_REVEAL_CGADD_HDMA_TABLE) & $FF),x
  LDA.b RAM_TEXT_ACTIVE & $FF
  STA.w $0001,y
  LDA.b RAM_SCREEN_SHAKE_FLAGS & $FF
  STA.w $0002,y
  BRA Mode7Reveal_BuildLowerBackdropRun

Mode7Reveal_SplitUpperBackdropRun:
  SBC.b #$7F
  STA.b ((Mode7RevealCgaddHdmaTable.run_0_line_count - MODE7_REVEAL_CGADD_HDMA_TABLE) & $FF),x
  STA.w $0000,y
  STZ.b ((Mode7RevealCgaddHdmaTable.run_0_terminator - MODE7_REVEAL_CGADD_HDMA_TABLE) & $FF),x
  LDA.b #$7F
  STA.b ((Mode7RevealCgaddHdmaTable.run_1_line_count - MODE7_REVEAL_CGADD_HDMA_TABLE) & $FF),x
  STA.w $0003,y
  STZ.b ((Mode7RevealCgaddHdmaTable.run_1_terminator - MODE7_REVEAL_CGADD_HDMA_TABLE) & $FF),x
  LDA.b RAM_TEXT_ACTIVE & $FF
  STA.w $0001,y
  STA.w $0004,y
  LDA.b RAM_SCREEN_SHAKE_FLAGS & $FF
  STA.w $0002,y
  STA.w $0005,y
  INX
  INX
  INY
  INY
  INY
Mode7Reveal_BuildLowerBackdropRun:
  LDA.b #$E0
  SEC
  SBC.b Mode7RevealBackdropWork.expansion_extent
  CMP.b #$80
  BCS Mode7Reveal_SplitLowerBackdropRun
  STA.b ((Mode7RevealCgaddHdmaTable.run_1_line_count - MODE7_REVEAL_CGADD_HDMA_TABLE) & $FF),x
  STA.w $0003,y
  STZ.b ((Mode7RevealCgaddHdmaTable.run_1_terminator - MODE7_REVEAL_CGADD_HDMA_TABLE) & $FF),x
  LDA.b #$00
  STA.w $0004,y
  STA.w $0005,y
  STZ.b ((Mode7RevealCgaddHdmaTable.run_2_count_or_terminator - MODE7_REVEAL_CGADD_HDMA_TABLE) & $FF),x
  LDA.b #$00
  STA.w $0006,y
  BRA Mode7Reveal_BuildBackdropHdmaTables_Return

Mode7Reveal_SplitLowerBackdropRun:
  SBC.b #$7F
  STA.b ((Mode7RevealCgaddHdmaTable.run_1_line_count - MODE7_REVEAL_CGADD_HDMA_TABLE) & $FF),x
  STA.w $0003,y
  STZ.b ((Mode7RevealCgaddHdmaTable.run_1_terminator - MODE7_REVEAL_CGADD_HDMA_TABLE) & $FF),x
  LDA.b #$7F
  STA.b ((Mode7RevealCgaddHdmaTable.run_2_count_or_terminator - MODE7_REVEAL_CGADD_HDMA_TABLE) & $FF),x
  STA.w $0006,y
  STZ.b ((Mode7RevealCgaddHdmaTable.run_2_terminator - MODE7_REVEAL_CGADD_HDMA_TABLE) & $FF),x
  LDA.b #$00
  STA.w $0004,y
  STA.w $0005,y
  STA.w $0007,y
  STA.w $0008,y
  STZ.b ((Mode7RevealCgaddHdmaTable.table_terminator - MODE7_REVEAL_CGADD_HDMA_TABLE) & $FF),x
  LDA.b #$00
  STA.w $0009,y
Mode7Reveal_BuildBackdropHdmaTables_Return:
  RTS

; Y supplies each row's address in bank C7. The two lists share a three-byte row layout.
Mode7RevealObjectRowsPerList = $0008

; Reset the list to zero. Append visible card parts, then the two ROM coordinate lists, in draw
; order. Publish the resulting working list into the OAM shadow.
Mode7Reveal_StagePresentationObjects:
  PHB
  LDA.b #bank(Mode7RevealTextRows)
  PHA
  PLB
  REP #$20
  STZ.b Mode7RevealObjectWork.object_count
  LDA.w #$0320
  SEC
  SBC.b Mode7RevealBackdropWork.expansion_extent
  STA.b Mode7RevealObjectWork.vertical_origin
  LDA.w #$00F0
  SEC
  SBC.b Mode7RevealObjectWork.vertical_origin
  BCC Mode7Reveal_SelectTextObjectRows
  SBC.w #$0020
  CMP.w #$00E0
  BCS Mode7Reveal_SelectTextObjectRows
  SEP #$20
  STA.b Mode7RevealObjectWork.object_y
  LDA.b #$B4
  STA.b Mode7RevealObjectWork.object_x
  LDA.b #$02
  STA.b Mode7RevealObjectWork.object_x_high_and_size
  LDX.w #$0000
  STX.b Mode7RevealObjectWork.object_tile_and_attributes
  JSL.l Mode7Reveal_AppendObjectRecord
  LDA.b Mode7RevealObjectWork.object_x
  CLC
  ADC.b #$10
  STA.b Mode7RevealObjectWork.object_x
  LDA.b #$02
  STA.b Mode7RevealObjectWork.object_tile_and_attributes
  JSL.l Mode7Reveal_AppendObjectRecord
  LDA.b Mode7RevealObjectWork.object_y
  CLC
  ADC.b #$10
  STA.b Mode7RevealObjectWork.object_y
  LDA.b #$22
  STA.b Mode7RevealObjectWork.object_tile_and_attributes
  JSL.l Mode7Reveal_AppendObjectRecord
  LDA.b Mode7RevealObjectWork.object_x
  SEC
  SBC.b #$10
  STA.b Mode7RevealObjectWork.object_x
  LDA.b #$20
  STA.b Mode7RevealObjectWork.object_tile_and_attributes
  JSL.l Mode7Reveal_AppendObjectRecord
  REP #$20

; Start the eight-position ROM list. Each admitted position expands to four adjacent eight-pixel
; objects.
Mode7Reveal_SelectTextObjectRows:
  LDY.w #(Mode7RevealTextRows[0].screen_x & $FFFF)
  LDA.w #Mode7RevealObjectRowsPerList
  STA.b Mode7RevealObjectWork.remaining_rows
Mode7Reveal_TestTextObjectRow:
  LDA.w Mode7RevealObjectRow.world_height,y
  CLC
  ADC.w #$0010
  SEC
  SBC.b Mode7RevealObjectWork.vertical_origin
  BCC Mode7Reveal_NextTextObjectRow
  SBC.w #$0010
  CMP.w #$00E0
  BCS Mode7Reveal_NextTextObjectRow
  SEP #$20
  STA.b Mode7RevealObjectWork.object_y
  LDA.w Mode7RevealObjectRow.screen_x,y
  STA.b Mode7RevealObjectWork.object_x
  LDA.b #$00
  STA.b Mode7RevealObjectWork.object_x_high_and_size
  LDX.w #$0004
  STX.b Mode7RevealObjectWork.object_tile_and_attributes
  JSL.l Mode7Reveal_AppendObjectRecord
  LDA.b Mode7RevealObjectWork.object_x
  CLC
  ADC.b #$08
  STA.b Mode7RevealObjectWork.object_x
  INC.b Mode7RevealObjectWork.object_tile_and_attributes
  JSL.l Mode7Reveal_AppendObjectRecord
  LDA.b Mode7RevealObjectWork.object_x
  CLC
  ADC.b #$08
  STA.b Mode7RevealObjectWork.object_x
  INC.b Mode7RevealObjectWork.object_tile_and_attributes
  JSL.l Mode7Reveal_AppendObjectRecord
  LDA.b Mode7RevealObjectWork.object_x
  CLC
  ADC.b #$08
  STA.b Mode7RevealObjectWork.object_x
  INC.b Mode7RevealObjectWork.object_tile_and_attributes
  JSL.l Mode7Reveal_AppendObjectRecord
  REP #$20
Mode7Reveal_NextTextObjectRow:
  INY
  INY
  INY
  DEC.b Mode7RevealObjectWork.remaining_rows
  BNE Mode7Reveal_TestTextObjectRow
  LDY.w #(Mode7RevealLargeObjectRows[0].screen_x & $FFFF)
  LDA.w #Mode7RevealObjectRowsPerList
  STA.b Mode7RevealObjectWork.remaining_rows

; Clip one row coordinate against the reveal height and append its staged large object if visible.
; Each ROM row occupies three bytes.
Mode7Reveal_StageLargeObjectRow:
  LDA.w Mode7RevealObjectRow.world_height,y
  CLC
  ADC.w #$0020
  SEC
  SBC.b Mode7RevealObjectWork.vertical_origin
  BCC Mode7Reveal_NextLargeObjectRow
  SBC.w #$0020
  CMP.w #$00E0
  BCS Mode7Reveal_NextLargeObjectRow
  SEP #$20
  STA.b Mode7RevealObjectWork.object_y
  LDA.w Mode7RevealObjectRow.screen_x,y
  STA.b Mode7RevealObjectWork.object_x
  LDA.b #$02
  STA.b Mode7RevealObjectWork.object_x_high_and_size
  LDX.w #$0008
  STX.b Mode7RevealObjectWork.object_tile_and_attributes
  JSL.l Mode7Reveal_AppendObjectRecord
  REP #$20
Mode7Reveal_NextLargeObjectRow:
  INY
  INY
  INY
  DEC.b Mode7RevealObjectWork.remaining_rows
  BNE Mode7Reveal_StageLargeObjectRow
  SEP #$20
  PLB
  JSL.l Mode7Reveal_PackOamShadow
  RTS

; Stage the reveal palette, upload its tile data and initialize the Mode 7 map and object graphics
; before releasing forced blank.
Mode7Reveal_InitializeVideoMemory:
  STZ.w VMAIN
  STZ.w VMADDL
  STZ.w VMADDH
  LDA.b #$01
  STA.b Mode7RevealMapInitializationWork.tile_sequence
  STZ.b ((Mode7RevealMapInitializationWork.tile_sequence + $01) & $FF)
  LDA.b #$08
  STA.w DMAP0
  LDA.b #(VMDATAL & $FF)
  STA.w BBAD0
  LDX.w #(Mode7RevealMapInitializationWork.tile_sequence + 1)
  STX.w A1T0L
  STZ.w A1B0
  LDY.w #$0004
Mode7Reveal_InitializeNextMapBlock:
  LDX.w #$0004
Mode7Reveal_WriteMapFillByte:
  LDA.b Mode7RevealMapInitializationWork.tile_sequence
  STA.w VMDATAL
  INC.b Mode7RevealMapInitializationWork.tile_sequence
  DEX
  BNE Mode7Reveal_WriteMapFillByte
  LDX.w #$007C
  STX.w DAS0L
  LDA.b #$01
  STA.w MDMAEN
  DEY
  BNE Mode7Reveal_InitializeNextMapBlock
  LDX.w #$3E00
  STX.w DAS0L
  LDA.b #$01
  STA.w MDMAEN
  LDA.b #$80
  STA.w VMAIN
  STZ.w VMADDL
  STZ.w VMADDH
  LDX.w #$0020
Mode7Reveal_ClearTileHighBytes:
  STZ.w VMDATAH
  STZ.w VMDATAH
  DEX
  BNE Mode7Reveal_ClearTileHighBytes
  PHB
  LDA.b #bank(Mode7RevealTilePixels)
  PHA
  PLB
  LDX.w #(Mode7RevealTilePixels & $FFFF)
  LDY.w #$0200
Mode7Reveal_UnpackNextPixelPair:
  LDA.w $0000,x
  PHA
  AND.b #$0F
  STA.l VMDATAH
  PLA
  LSR
  LSR
  LSR
  LSR
  STA.l VMDATAH
  INX
  DEY
  BNE Mode7Reveal_UnpackNextPixelPair
  JSR.w (Mode7Reveal_WaitNextVblankLongIo & $FFFF)
  LDX.w #(Mode7RevealBackdropPalette & $FFFF)
  LDA.b #$00
  STA.l CGADD
  LDA.w $0000,x
  STA.b RAM_TEXT_ACTIVE & $FF
  LDA.w $0001,x
  STA.b RAM_SCREEN_SHAKE_FLAGS & $FF
  LDY.w #$0010
Mode7Reveal_UploadBackdropPaletteColors:
  LDA.w $0000,x
  STA.l CGDATA
  LDA.w $0001,x
  STA.l CGDATA
  INX
  INX
  DEY
  BNE Mode7Reveal_UploadBackdropPaletteColors
  LDA.b #$80
  STA.l CGADD
  LDX.w #(Mode7RevealObjectPalette & $FFFF)
  LDY.w #$0008
Mode7Reveal_UploadObjectPaletteColors:
  LDA.w $0000,x
  STA.l CGDATA
  LDA.w $0001,x
  STA.l CGDATA
  INX
  INX
  DEY
  BNE Mode7Reveal_UploadObjectPaletteColors
  PLB
  LDX.w #$4000
  STX.w VMADDL
  LDA.b #$01
  STA.w DMAP0
  LDA.b #(VMDATAL & $FF)
  STA.w BBAD0
  LDX.w #(Mode7RevealExplosionTiles & $FFFF)
  STX.w A1T0L
  LDA.b #bank(Mode7RevealExplosionTiles)
  STA.w A1B0
  LDX.w #$0080
  STX.w DAS0L
  LDA.b #$01
  STA.w MDMAEN
  LDX.w #$4100
  STX.w VMADDL
  LDX.w #$0080
  STX.w DAS0L
  LDA.b #$01
  STA.w MDMAEN
  LDX.w #$4200
  STX.w VMADDL
  LDX.w #$0080
  STX.w DAS0L
  LDA.b #$01
  STA.w MDMAEN
  LDX.w #$4300
  STX.w VMADDL
  LDX.w #$0080
  STX.w DAS0L
  LDA.b #$01
  STA.w MDMAEN
  LDX.w #$4040
  STX.w VMADDL
  LDX.w #$00C0
  STX.w DAS0L
  LDA.b #$01
  STA.w MDMAEN
  LDX.w #$4180
  STX.w VMADDL
  LDX.w #$0040
  STX.w DAS0L
  LDA.b #$01
  STA.w MDMAEN
  RTS

; Use a 72-step signed sine table and its quarter-turn index for cosine. Divide each term by its
; axis scale and send the result low byte then high byte to M7A through M7D.
Mode7Reveal_PublishAffineMatrix:
  PHB
  LDA.b #bank(Mode7RevealFiveDegreeSineTerms)
  PHA
  PLB
  REP #$20
  LDA.b (RAM_BUTTONS_HELD + $02) & $FF
  AND.w #$00FF
  CLC
  ADC.w #MODE7_REVEAL_QUARTER_TURN
  CMP.w #MODE7_REVEAL_ANGLE_STEPS
  BCC Mode7Reveal_LoadCosineTerm
  SBC.w #MODE7_REVEAL_ANGLE_STEPS
Mode7Reveal_LoadCosineTerm:
  ASL
  TAX
  LDA.w (Mode7RevealFiveDegreeSineTerms & $FFFF),x
  STA.b RAM_MAP_LAYER2_TRANSPARENCY_ENABLED & $FF
  LDA.b RAM_BG3_SCROLL_Y & $FF
  JSR.w (Mode7Reveal_DivideSignedMatrixTerm & $FFFF)
  SEP #$20
  STA.l M7A
  XBA
  STA.l M7A
  REP #$20
  LDA.b RAM_BUTTONS_HELD & $FF
  JSR.w (Mode7Reveal_DivideSignedMatrixTerm & $FFFF)
  SEP #$20
  STA.l M7D
  XBA
  STA.l M7D
  REP #$20
  LDA.b (RAM_BUTTONS_HELD + $02) & $FF
  AND.w #$00FF
  ASL
  TAX
  LDA.w (Mode7RevealFiveDegreeSineTerms & $FFFF),x
  STA.b RAM_MAP_LAYER2_TRANSPARENCY_ENABLED & $FF
  LDA.b RAM_BG3_SCROLL_Y & $FF
  JSR.w (Mode7Reveal_DivideSignedMatrixTerm & $FFFF)
  SEP #$20
  STA.l M7B
  XBA
  STA.l M7B
  REP #$20
  LDA.b RAM_MAP_LAYER2_TRANSPARENCY_ENABLED & $FF
  EOR.w #$FFFF
  INC
  STA.b RAM_MAP_LAYER2_TRANSPARENCY_ENABLED & $FF
  LDA.b RAM_BUTTONS_HELD & $FF
  JSR.w (Mode7Reveal_DivideSignedMatrixTerm & $FFFF)
  SEP #$20
  STA.l M7C
  XBA
  STA.l M7C
  PLB
  RTS

; Store the axis divisor from A. Run 24 restoring-division shifts on the staged sine magnitude,
; return the sign-restored low quotient for negative input, and saturate positive results above
; 7FFF.
Mode7Reveal_DivideSignedMatrixTerm:
  STA.b Mode7RevealDivisionWork.divisor
  LDA.b RAM_MAP_LAYER2_TRANSPARENCY_ENABLED & $FF
  BPL Mode7Reveal_InitializeDivisionMagnitude
  EOR.w #$FFFF
  INC
Mode7Reveal_InitializeDivisionMagnitude:
  STA.b Mode7RevealDivisionWork.dividend_magnitude
  STZ.b Mode7RevealDivisionWork.quotient
  LDX.w #MODE7_REVEAL_DIVISION_STEPS
  STZ.b Mode7RevealDivisionWork.remainder

; Shift a bit into the remainder and subtract the divisor when it fits or the shift carried. Carry
; feeds the quotient on the next iteration.
Mode7Reveal_RestoreDivisionBit:
  ROL.b Mode7RevealDivisionWork.quotient
  ROL.b Mode7RevealDivisionWork.dividend_magnitude
  ROL.b Mode7RevealDivisionWork.remainder
  LDA.b Mode7RevealDivisionWork.remainder
  BCC Mode7Reveal_CompareDivisionRemainder
  SBC.b Mode7RevealDivisionWork.divisor
  STA.b Mode7RevealDivisionWork.remainder
  SEC
  BRA Mode7Reveal_AdvanceDivisionBit

Mode7Reveal_CompareDivisionRemainder:
  CMP.b Mode7RevealDivisionWork.divisor
  BCC Mode7Reveal_AdvanceDivisionBit
  SBC.b Mode7RevealDivisionWork.divisor
  STA.b Mode7RevealDivisionWork.remainder
Mode7Reveal_AdvanceDivisionBit:
  DEX
  BNE Mode7Reveal_RestoreDivisionBit
  LDA.b RAM_MAP_LAYER2_TRANSPARENCY_ENABLED & $FF
  BPL Mode7Reveal_SaturatePositiveQuotient
  LDA.b Mode7RevealDivisionWork.quotient
  EOR.w #$FFFF
  INC
  BRA Mode7Reveal_DivideSignedMatrixTerm_Return

Mode7Reveal_SaturatePositiveQuotient:
  LDA.b Mode7RevealDivisionWork.quotient
  CMP.w #$8000
  BCC Mode7Reveal_DivideSignedMatrixTerm_Return
  LDA.w #$7FFF
Mode7Reveal_DivideSignedMatrixTerm_Return:
  RTS

; Poll the bank-relative HVBJOY mirror until current VBlank ends and the next begins. Callers rely
; on a complete frame boundary between palette and OAM updates.
Mode7Reveal_WaitNextVblank:
  LDA.b #HVBJOY_VBLANK_BIT
Mode7Reveal_WaitForVblankEnd:
  BIT.w HVBJOY
  BNE Mode7Reveal_WaitForVblankEnd
Mode7Reveal_WaitForVblankStart:
  BIT.w HVBJOY
  BEQ Mode7Reveal_WaitForVblankStart
  RTS

; Poll the long-address HVBJOY mirror regardless of DB. Return to the near caller after the next
; rising edge.
Mode7Reveal_WaitNextVblankLongIo:
  LDA.l HVBJOY
  BIT.b #HVBJOY_VBLANK_BIT
  BNE Mode7Reveal_WaitNextVblankLongIo
Mode7Reveal_WaitForVblankStartLongIo:
  LDA.l HVBJOY
  BIT.b #HVBJOY_VBLANK_BIT
  BEQ Mode7Reveal_WaitForVblankStartLongIo
  RTS

; Restore full brightness after two VBlank waits, then write successively lower brightness once per
; VBlank through zero.
Mode7Reveal_FadeToBlack:
  JSR.w (Mode7Reveal_WaitNextVblank & $FFFF)
  JSR.w (Mode7Reveal_WaitNextVblank & $FFFF)
  LDA.b #$0F
  STA.w INIDISP
  LDA.b #$0E
Mode7Reveal_FadeNextBrightness:
  PHA
  JSR.w (Mode7Reveal_WaitNextVblank & $FFFF)
  PLA
  STA.w INIDISP
  DEC
  BPL Mode7Reveal_FadeNextBrightness
  RTS

; Multiply the staged scale by the phase byte, add the low product to the retained fractional byte,
; and preserve the carry in the high fractional byte for the following scale update.
Mode7Reveal_AccumulateScaleStep:
  PHX
  LDA.b Mode7RevealScaleWork.phase_index
  STA.w WRMPYA
  LDA.b RAM_MAP_LAYER2_TRANSPARENCY_ENABLED & $FF
  STA.w WRMPYB
  NOP
  NOP
  NOP
  REP #$20
  LDA.w RDMPYL
  TAX
  SEP #$20
  LDA.b Mode7RevealScaleWork.fraction_remainder
  STA.w WRMPYB
  NOP
  NOP
  NOP
  STX.b RAM_MAP_LAYER2_TRANSPARENCY_ENABLED & $FF
  LDA.w RDMPYL
  CLC
  ADC.b Mode7RevealScaleWork.fraction_remainder
  STA.b Mode7RevealScaleWork.fraction_remainder
  LDA.w RDMPYH
  ADC.b #$00
  STA.b ((Mode7RevealScaleWork.fraction_remainder + $01) & $FF)
  PLX
  RTS

; Append one five-byte record to the working object list and advance the count. The first byte holds
; the two packed OAM high bits followed by X, Y, tile and attribute bytes.
Mode7Reveal_AppendObjectRecord:
  REP #$20
  LDA.b Mode7RevealObjectWork.object_count
  ASL
  ASL
  CLC
  ADC.b Mode7RevealObjectWork.object_count
  CLC
  ADC.w #MODE7_REVEAL_OBJECT_LIST
  TAX
  INC.b Mode7RevealObjectWork.object_count
  SEP #$20
  LDA.b Mode7RevealObjectWork.object_x_high_and_size
  STA.b ((Mode7RevealObjectRecord.x_high_and_size - MODE7_REVEAL_OBJECT_LIST) & $FF),x
  LDA.b Mode7RevealObjectWork.object_x
  STA.b ((Mode7RevealObjectRecord.screen_x - MODE7_REVEAL_OBJECT_LIST) & $FF),x
  LDA.b Mode7RevealObjectWork.object_y
  STA.b ((Mode7RevealObjectRecord.screen_y - MODE7_REVEAL_OBJECT_LIST) & $FF),x
  LDA.b Mode7RevealObjectWork.object_tile_and_attributes
  STA.b ((Mode7RevealObjectRecord.tile - MODE7_REVEAL_OBJECT_LIST) & $FF),x
  LDA.b (Mode7RevealObjectWork.object_tile_and_attributes + 1)
  STA.b ((Mode7RevealObjectRecord.attributes - MODE7_REVEAL_OBJECT_LIST) & $FF),x
  RTL

; Initialize all 128 low entries to the reveal-specific hidden position and zero the high table.
; Then pack the working list in order, with two high-table bits per object.
;
; Pseudocode:
; ```c
; for (unsigned i = 0; i < count; ++i) {
;   low_oam[i] = object_list[i].low_bytes;
;   high_oam[i >> 2] |= object_list[i].high_bits << (2 * (i & 3));
; }
; ```
Mode7Reveal_PackOamShadow:
  REP #$20
  LDX.w #MODE7_REVEAL_OAM_LOW_BASE
  LDY.w #$0080
  LDA.w #MODE7_REVEAL_OAM_HIDDEN_XY
Mode7Reveal_ClearOneLowOamEntry:
  STA.w $0000,x
  STZ.w $0002,x
  INX
  INX
  INX
  INX
  DEY
  BNE Mode7Reveal_ClearOneLowOamEntry
  LDY.w #$0008
Mode7Reveal_ClearHighOamWords:
  STZ.w $0000,x
  STZ.w $0002,x
  INX
  INX
  INX
  INX
  DEY
  BNE Mode7Reveal_ClearHighOamWords
  LDA.b Mode7RevealObjectWork.object_count
  BEQ Mode7Reveal_PackOamShadow_Return
  STA.b Mode7RevealObjectWork.remaining_packed_objects
  LDY.w #MODE7_REVEAL_OBJECT_LIST
  LDX.w #MODE7_REVEAL_OAM_LOW_BASE
  LDA.w #MODE7_REVEAL_OAM_HIGH_BASE
  STA.b Mode7RevealObjectWork.oam_high_cursor
  STZ.b Mode7RevealObjectWork.oam_high_slot

; Write one working record into the low OAM table and place its high bits in the next two-bit field.
; Advance the packed byte only after the fourth object.
Mode7Reveal_PackOneObject:
  LDA.w $0001,y
  STA.b OamLocalRecord.x,x
  LDA.w $0003,y
  STA.b OamLocalRecord.tile_attributes,x
  SEP #$20
  PHX
  LDX.b Mode7RevealObjectWork.oam_high_cursor
  LDA.b Mode7RevealObjectWork.oam_high_slot
  BEQ Mode7Reveal_PackFirstOamHighBits
  CMP.b #$01
  BEQ Mode7Reveal_PackSecondOamHighBits
  CMP.b #$02
  BEQ Mode7Reveal_PackThirdOamHighBits
  LDA.w $0000,y
  ROR
  ROR
  ROR
  AND.b #$C0
  ORA.b Mode7RevealOamHighByte.packed_x_size,x
  STA.b Mode7RevealOamHighByte.packed_x_size,x
  INX
  STX.b Mode7RevealObjectWork.oam_high_cursor
  STZ.b Mode7RevealObjectWork.oam_high_slot
  BRA Mode7Reveal_AdvancePackedObject

Mode7Reveal_PackThirdOamHighBits:
  LDA.w $0000,y
  ASL
  ASL
  ASL
  ASL
  ORA.b Mode7RevealOamHighByte.packed_x_size,x
  BRA Mode7Reveal_StorePartialOamHighByte

Mode7Reveal_PackSecondOamHighBits:
  LDA.w $0000,y
  ASL
  ASL
  ORA.b Mode7RevealOamHighByte.packed_x_size,x
  BRA Mode7Reveal_StorePartialOamHighByte

Mode7Reveal_PackFirstOamHighBits:
  LDA.w $0000,y
Mode7Reveal_StorePartialOamHighByte:
  STA.b Mode7RevealOamHighByte.packed_x_size,x
  INC.b Mode7RevealObjectWork.oam_high_slot
Mode7Reveal_AdvancePackedObject:
  PLX
  REP #$20
  TXA
  CLC
  ADC.w #OAM_LOCAL_RECORD_BYTES
  TAX
  TYA
  CLC
  ADC.w #MODE7_REVEAL_OBJECT_RECORD_BYTES
  TAY
  DEC.b Mode7RevealObjectWork.remaining_packed_objects
  BNE Mode7Reveal_PackOneObject
Mode7Reveal_PackOamShadow_Return:
  SEP #$20
  RTL

; Reset the hardware OAM address and transfer the complete 544-byte reveal shadow from bank 00 using
; DMA channel zero.
Mode7Reveal_UploadOam:
  STZ.w OAMADDL
  STZ.w OAMADDH
  LDA.b #$00
  STA.w DMAP0
  LDA.b #(OAMDATA & $FF)
  STA.w BBAD0
  LDX.w #MODE7_REVEAL_OAM_LOW_BASE
  STX.w A1T0L
  STZ.w A1B0
  LDX.w #OAM_STAGING_TRANSFER_BYTES
  STX.w DAS0L
  LDA.b #$01
  STA.w MDMAEN
  RTL

Mode7RevealFiveDegreeSineTerms:
  ; Signed Q8 sine at five-degree intervals, including the closing sample at 360 degrees.
  includeAsset("../assets/waves/mode7-reveal.json", "som.wave", table: "reveal")

; Stored ROM field verified against its original reader or independently bounded layout.
StoredMode7RevealSineZeroTail:
  dw $0000
  dw $0000

; 192 direct-color swatches (bbgggrrr), one solid 8x8 character per tile ID. Four map cells contribute to each overview pixel.
WorldMapOverviewDirectColors:
  includeAsset("../assets/images/world/flammie-overview-colors.png", "som.world.overview-colors", tiles: "../assets/images/world/flammie-overview-tile-ids.png")

; Night groups 0-13 each supply visible CGRAM colors 1-15. The loader supplies color zero separately.
WorldMapNightPalette:
  includeAsset("../assets/palettes/world-flight-night.json", "som.palette.bgr555", palette: "C64840", wordCount: 210)

; Group 14 stores 14 words here. Edit its last color in WorldMapSecondParallaxColumns[0].tiles[0] and [1], low byte first.
WorldMapNightPaletteFinalGroup:
  includeAsset("../assets/palettes/world-flight-night.json", "som.palette.bgr555", palette: "C64840", wordOffset: 210, wordCount: 14)

; Each column contains 16 tile IDs from top to bottom. The scrolling reader wraps at column 160.
WorldMapSecondParallaxBase:
dataStructs WorldMapSecondParallaxColumns
  [0] = { tiles = [$0A, $0A, $0A, $09, $08, $07, $06, $05, $04, $03, $02, $01, $01, $01, $50, $51] }
  [1] = { tiles = [$0A, $0A, $0A, $09, $08, $07, $06, $05, $04, $03, $02, $01, $01, $01, $50, $51] }
  [2] = { tiles = [$0A, $0A, $0A, $09, $08, $07, $06, $05, $04, $03, $02, $4C, $5C, $6C, $52, $51] }
  [3] = { tiles = [$0A, $0A, $0A, $09, $08, $07, $06, $05, $04, $03, $02, $4D, $5D, $6D, $54, $51] }
  [4] = { tiles = [$0A, $0A, $0A, $09, $08, $07, $06, $05, $04, $03, $02, $4E, $5E, $6E, $54, $51] }
  [5] = { tiles = [$0A, $0A, $0A, $09, $08, $07, $06, $05, $04, $03, $02, $4F, $5F, $6F, $55, $51] }
  [6] = { tiles = [$0A, $0A, $0A, $09, $08, $07, $06, $05, $04, $03, $02, $18, $28, $38, $52, $51] }
  [7] = { tiles = [$0A, $0A, $0A, $09, $08, $07, $06, $05, $04, $03, $02, $19, $29, $39, $53, $51] }
  [8] = { tiles = [$0A, $0A, $0A, $09, $08, $07, $06, $05, $04, $03, $02, $1A, $2A, $3A, $54, $51] }
  [9] = { tiles = [$0A, $0A, $0A, $09, $08, $07, $06, $05, $04, $03, $02, $1B, $2B, $3B, $55, $51] }
  [10] = { tiles = [$0A, $0A, $0A, $09, $08, $07, $06, $05, $04, $03, $02, $1C, $2C, $3C, $50, $51] }
  [11] = { tiles = [$0A, $0A, $0A, $09, $08, $07, $06, $05, $04, $03, $02, $1D, $2D, $3D, $50, $51] }
  [12] = { tiles = [$0A, $0A, $0A, $09, $08, $07, $06, $05, $04, $03, $02, $1E, $2E, $3E, $50, $51] }
  [13] = { tiles = [$0A, $0A, $0A, $09, $08, $07, $06, $05, $04, $03, $02, $1F, $2F, $3F, $50, $51] }
  [14] = { tiles = [$0A, $0A, $0A, $09, $08, $07, $06, $05, $04, $03, $02, $48, $58, $68, $50, $51] }
  [15] = { tiles = [$0A, $0A, $0A, $09, $08, $07, $06, $05, $04, $03, $02, $49, $59, $69, $50, $51] }
  [16] = { tiles = [$0A, $0A, $0A, $09, $08, $07, $06, $05, $04, $03, $02, $4A, $5A, $6A, $50, $51] }
  [17] = { tiles = [$0A, $0A, $0A, $09, $08, $07, $06, $05, $04, $03, $02, $4B, $5B, $6B, $52, $51] }
  [18] = { tiles = [$0A, $0A, $0A, $09, $08, $07, $06, $05, $04, $03, $02, $01, $01, $01, $53, $51] }
  [19] = { tiles = [$0A, $0A, $0A, $09, $08, $07, $06, $05, $04, $03, $02, $01, $01, $01, $54, $51] }
  [20] = { tiles = [$0A, $0A, $0A, $09, $08, $07, $06, $05, $04, $03, $02, $01, $01, $01, $54, $51] }
  [21] = { tiles = [$0A, $0A, $0A, $09, $08, $07, $06, $05, $04, $03, $02, $01, $01, $01, $53, $51] }
  [22] = { tiles = [$0A, $0A, $0A, $09, $08, $07, $06, $05, $04, $03, $02, $01, $01, $01, $54, $51] }
  [23] = { tiles = [$0A, $0A, $0A, $09, $08, $07, $06, $05, $04, $03, $02, $01, $01, $01, $53, $51] }
  [24] = { tiles = [$0A, $0A, $0A, $09, $08, $07, $06, $05, $04, $03, $02, $01, $01, $01, $54, $51] }
  [25] = { tiles = [$0A, $0A, $0A, $09, $08, $07, $06, $05, $04, $03, $02, $01, $01, $01, $53, $51] }
  [26] = { tiles = [$0A, $0A, $0A, $09, $08, $07, $06, $05, $04, $03, $02, $01, $01, $01, $54, $51] }
  [27] = { tiles = [$0A, $0A, $0A, $09, $08, $07, $06, $05, $04, $03, $02, $01, $01, $0B, $54, $51] }
  [28] = { tiles = [$0A, $0A, $0A, $09, $08, $07, $06, $05, $04, $03, $02, $01, $01, $0C, $53, $51] }
  [29] = { tiles = [$0A, $0A, $0A, $09, $08, $07, $06, $05, $04, $03, $02, $01, $01, $0D, $50, $51] }
  [30] = { tiles = [$0A, $0A, $0A, $09, $08, $07, $06, $05, $04, $03, $02, $01, $01, $0E, $54, $51] }
  [31] = { tiles = [$0A, $0A, $0A, $09, $08, $07, $06, $05, $04, $03, $02, $01, $01, $0F, $53, $51] }
  [32] = { tiles = [$0A, $0A, $0A, $09, $08, $07, $06, $05, $04, $03, $02, $01, $0B, $01, $54, $51] }
  [33] = { tiles = [$0A, $0A, $0A, $09, $08, $07, $06, $05, $04, $03, $02, $01, $0C, $01, $54, $51] }
  [34] = { tiles = [$0A, $0A, $0A, $09, $08, $07, $06, $05, $04, $03, $02, $01, $0F, $01, $54, $51] }
  [35] = { tiles = [$0A, $0A, $0A, $09, $08, $07, $06, $05, $04, $03, $02, $01, $01, $70, $78, $51] }
  [36] = { tiles = [$0A, $0A, $0A, $09, $08, $07, $06, $05, $04, $03, $02, $01, $01, $71, $79, $51] }
  [37] = { tiles = [$0A, $0A, $0A, $09, $08, $07, $06, $05, $04, $03, $02, $60, $64, $72, $7A, $51] }
  [38] = { tiles = [$0A, $0A, $0A, $09, $08, $07, $06, $05, $04, $03, $02, $61, $65, $73, $7B, $51] }
  [39] = { tiles = [$0A, $0A, $0A, $09, $08, $07, $06, $05, $04, $03, $02, $62, $66, $74, $7C, $51] }
  [40] = { tiles = [$0A, $0A, $0A, $09, $08, $07, $06, $05, $04, $03, $02, $63, $67, $75, $7D, $51] }
  [41] = { tiles = [$0A, $0A, $0A, $09, $08, $07, $06, $05, $04, $03, $02, $0B, $01, $76, $7E, $51] }
  [42] = { tiles = [$0A, $0A, $0A, $09, $08, $07, $06, $05, $04, $03, $02, $0F, $01, $77, $7F, $51] }
  [43] = { tiles = [$0A, $0A, $0A, $09, $08, $07, $06, $05, $04, $03, $02, $01, $01, $01, $54, $51] }
  [44] = { tiles = [$0A, $0A, $0A, $09, $08, $07, $06, $05, $04, $03, $02, $01, $01, $0B, $53, $51] }
  [45] = { tiles = [$0A, $0A, $0A, $09, $08, $07, $06, $05, $04, $03, $02, $01, $01, $0C, $50, $51] }
  [46] = { tiles = [$0A, $0A, $0A, $09, $08, $07, $06, $05, $04, $03, $02, $01, $01, $0F, $50, $51] }
  [47] = { tiles = [$0A, $0A, $0A, $09, $08, $07, $06, $05, $04, $03, $02, $01, $01, $01, $50, $51] }
  [48] = { tiles = [$0A, $0A, $0A, $09, $08, $07, $06, $05, $04, $03, $02, $01, $01, $01, $54, $51] }
  [49] = { tiles = [$0A, $0A, $0A, $09, $08, $07, $06, $05, $04, $03, $02, $01, $01, $01, $53, $51] }
  [50] = { tiles = [$0A, $0A, $0A, $09, $08, $07, $06, $05, $04, $03, $02, $01, $01, $01, $52, $51] }
  [51] = { tiles = [$0A, $0A, $0A, $09, $08, $07, $06, $05, $04, $03, $02, $01, $01, $01, $53, $51] }
  [52] = { tiles = [$0A, $0A, $0A, $09, $08, $07, $06, $05, $04, $03, $02, $01, $01, $01, $54, $51] }
  [53] = { tiles = [$0A, $0A, $0A, $09, $08, $07, $06, $05, $04, $03, $02, $01, $01, $01, $54, $51] }
  [54] = { tiles = [$0A, $0A, $0A, $09, $08, $07, $06, $05, $04, $03, $02, $20, $56, $01, $54, $51] }
  [55] = { tiles = [$0A, $0A, $0A, $09, $08, $07, $06, $05, $04, $03, $02, $47, $57, $01, $53, $51] }
  [56] = { tiles = [$0A, $0A, $0A, $09, $08, $07, $06, $05, $04, $03, $02, $01, $01, $01, $50, $51] }
  [57] = { tiles = [$0A, $0A, $0A, $09, $08, $07, $06, $05, $04, $03, $02, $01, $01, $01, $50, $51] }
  [58] = { tiles = [$0A, $0A, $0A, $09, $08, $07, $06, $05, $04, $03, $02, $01, $01, $01, $50, $51] }
  [59] = { tiles = [$0A, $0A, $0A, $09, $08, $07, $06, $05, $04, $03, $02, $01, $01, $01, $50, $51] }
  [60] = { tiles = [$0A, $0A, $0A, $09, $08, $07, $06, $05, $04, $03, $02, $4C, $5C, $6C, $50, $51] }
  [61] = { tiles = [$0A, $0A, $0A, $09, $08, $07, $06, $05, $04, $03, $02, $4D, $5D, $6D, $50, $51] }
  [62] = { tiles = [$0A, $0A, $0A, $09, $08, $07, $06, $05, $04, $03, $02, $4E, $5E, $6E, $50, $51] }
  [63] = { tiles = [$0A, $0A, $0A, $09, $08, $07, $06, $05, $04, $03, $02, $4F, $5F, $6F, $50, $51] }
  [64] = { tiles = [$0A, $0A, $0A, $09, $08, $07, $06, $05, $04, $03, $02, $1F, $2F, $3F, $50, $51] }
  [65] = { tiles = [$0A, $0A, $0A, $09, $08, $07, $06, $05, $04, $03, $02, $18, $28, $38, $50, $51] }
  [66] = { tiles = [$0A, $0A, $0A, $09, $08, $07, $06, $05, $04, $03, $02, $19, $29, $39, $52, $51] }
  [67] = { tiles = [$0A, $0A, $0A, $09, $08, $07, $06, $05, $04, $03, $02, $1A, $2A, $3A, $53, $51] }
  [68] = { tiles = [$0A, $0A, $0A, $09, $08, $07, $06, $05, $04, $03, $02, $1B, $2B, $3B, $54, $51] }
  [69] = { tiles = [$0A, $0A, $0A, $09, $08, $07, $06, $05, $04, $03, $02, $1C, $2C, $3C, $54, $51] }
  [70] = { tiles = [$0A, $0A, $0A, $09, $08, $07, $06, $05, $04, $03, $02, $1D, $2D, $3D, $53, $51] }
  [71] = { tiles = [$0A, $0A, $0A, $09, $08, $07, $06, $05, $04, $03, $02, $1E, $2E, $3E, $54, $51] }
  [72] = { tiles = [$0A, $0A, $0A, $09, $08, $07, $06, $05, $04, $03, $02, $1F, $2F, $3D, $53, $51] }
  [73] = { tiles = [$0A, $0A, $0A, $09, $08, $07, $06, $05, $04, $03, $02, $48, $58, $3E, $54, $51] }
  [74] = { tiles = [$0A, $0A, $0A, $09, $08, $07, $06, $05, $04, $03, $02, $49, $59, $3F, $53, $51] }
  [75] = { tiles = [$0A, $0A, $0A, $09, $08, $07, $06, $05, $04, $03, $02, $4A, $5A, $6A, $53, $51] }
  [76] = { tiles = [$0A, $0A, $0A, $09, $08, $07, $06, $05, $04, $03, $02, $01, $5B, $6B, $54, $51] }
  [77] = { tiles = [$0A, $0A, $0A, $09, $08, $07, $06, $05, $04, $03, $02, $01, $01, $01, $53, $51] }
  [78] = { tiles = [$0A, $0A, $0A, $09, $08, $07, $06, $05, $04, $03, $02, $0B, $01, $01, $53, $51] }
  [79] = { tiles = [$0A, $0A, $0A, $09, $08, $07, $06, $05, $04, $03, $02, $0C, $01, $01, $55, $51] }
  [80] = { tiles = [$0A, $0A, $0A, $09, $08, $07, $06, $05, $04, $03, $02, $0D, $01, $01, $50, $51] }
  [81] = { tiles = [$0A, $0A, $0A, $09, $08, $07, $06, $05, $04, $03, $02, $0E, $01, $01, $50, $51] }
  [82] = { tiles = [$0A, $0A, $0A, $09, $08, $07, $06, $05, $04, $03, $02, $0E, $01, $01, $50, $51] }
  [83] = { tiles = [$0A, $0A, $0A, $09, $08, $07, $06, $05, $04, $03, $02, $0F, $01, $01, $50, $51] }
  [84] = { tiles = [$0A, $0A, $0A, $09, $08, $07, $06, $05, $04, $03, $02, $01, $0B, $01, $50, $51] }
  [85] = { tiles = [$0A, $0A, $0A, $09, $08, $07, $06, $05, $04, $03, $02, $01, $0F, $01, $50, $51] }
  [86] = { tiles = [$0A, $0A, $0A, $09, $08, $07, $06, $05, $04, $03, $02, $01, $01, $01, $50, $51] }
  [87] = { tiles = [$0A, $0A, $0A, $09, $08, $07, $06, $05, $04, $03, $02, $01, $01, $01, $50, $51] }
  [88] = { tiles = [$0A, $0A, $0A, $09, $08, $07, $06, $05, $04, $03, $02, $01, $01, $01, $52, $51] }
  [89] = { tiles = [$0A, $0A, $0A, $09, $08, $07, $06, $05, $04, $03, $02, $01, $5C, $6C, $55, $51] }
  [90] = { tiles = [$0A, $0A, $0A, $09, $08, $07, $06, $05, $04, $03, $02, $01, $5D, $6D, $50, $51] }
  [91] = { tiles = [$0A, $0A, $0A, $09, $08, $07, $06, $05, $04, $03, $02, $4E, $5E, $6E, $50, $51] }
  [92] = { tiles = [$0A, $0A, $0A, $09, $08, $07, $06, $05, $04, $03, $02, $4F, $5F, $6F, $50, $51] }
  [93] = { tiles = [$0A, $0A, $0A, $09, $08, $07, $06, $05, $04, $03, $02, $1D, $2F, $3C, $50, $51] }
  [94] = { tiles = [$0A, $0A, $0A, $09, $08, $07, $06, $05, $04, $03, $02, $1E, $2E, $3E, $50, $51] }
  [95] = { tiles = [$0A, $0A, $0A, $09, $08, $07, $06, $05, $04, $03, $02, $1F, $2F, $3D, $50, $51] }
  [96] = { tiles = [$0A, $0A, $0A, $09, $08, $07, $06, $05, $04, $03, $02, $48, $58, $3E, $52, $51] }
  [97] = { tiles = [$0A, $0A, $0A, $09, $08, $07, $06, $05, $04, $03, $02, $49, $59, $3F, $54, $51] }
  [98] = { tiles = [$0A, $0A, $0A, $09, $08, $07, $06, $05, $04, $03, $02, $4E, $5E, $6E, $54, $51] }
  [99] = { tiles = [$0A, $0A, $0A, $09, $08, $07, $06, $05, $04, $03, $02, $4F, $5F, $6F, $53, $51] }
  [100] = { tiles = [$0A, $0A, $0A, $09, $08, $07, $06, $05, $04, $03, $02, $18, $28, $38, $54, $51] }
  [101] = { tiles = [$0A, $0A, $0A, $09, $08, $07, $06, $05, $04, $03, $02, $1D, $2F, $3C, $54, $51] }
  [102] = { tiles = [$0A, $0A, $0A, $09, $08, $07, $06, $05, $04, $03, $02, $1E, $2E, $3C, $53, $51] }
  [103] = { tiles = [$0A, $0A, $0A, $09, $08, $07, $06, $05, $04, $03, $02, $1F, $2F, $3D, $53, $51] }
  [104] = { tiles = [$0A, $0A, $0A, $09, $08, $07, $06, $05, $04, $03, $02, $48, $58, $3E, $55, $51] }
  [105] = { tiles = [$0A, $0A, $0A, $09, $08, $07, $06, $05, $04, $03, $02, $49, $59, $3F, $50, $51] }
  [106] = { tiles = [$0A, $0A, $0A, $09, $08, $07, $06, $05, $04, $03, $02, $4A, $5A, $6A, $50, $51] }
  [107] = { tiles = [$0A, $0A, $0A, $09, $08, $07, $06, $05, $04, $03, $02, $01, $5B, $6B, $50, $51] }
  [108] = { tiles = [$0A, $0A, $0A, $09, $08, $07, $06, $05, $04, $03, $02, $01, $01, $0B, $50, $51] }
  [109] = { tiles = [$0A, $0A, $0A, $09, $08, $07, $06, $05, $04, $03, $02, $01, $01, $0F, $52, $51] }
  [110] = { tiles = [$0A, $0A, $0A, $09, $08, $07, $06, $05, $04, $03, $02, $01, $01, $01, $54, $51] }
  [111] = { tiles = [$0A, $0A, $0A, $09, $08, $07, $06, $05, $04, $03, $02, $01, $01, $01, $53, $51] }
  [112] = { tiles = [$0A, $0A, $0A, $09, $08, $07, $06, $05, $04, $03, $02, $01, $01, $01, $55, $51] }
  [113] = { tiles = [$0A, $0A, $0A, $09, $08, $07, $06, $05, $04, $03, $02, $01, $01, $0B, $50, $51] }
  [114] = { tiles = [$0A, $0A, $0A, $09, $08, $07, $06, $05, $04, $03, $02, $01, $01, $0C, $50, $51] }
  [115] = { tiles = [$0A, $0A, $0A, $09, $08, $07, $06, $05, $04, $03, $02, $01, $01, $0D, $50, $51] }
  [116] = { tiles = [$0A, $0A, $0A, $09, $08, $07, $06, $05, $04, $03, $02, $01, $01, $0E, $50, $51] }
  [117] = { tiles = [$0A, $0A, $0A, $09, $08, $07, $06, $05, $04, $03, $02, $01, $01, $0F, $50, $51] }
  [118] = { tiles = [$0A, $0A, $0A, $09, $08, $07, $06, $05, $04, $03, $02, $01, $01, $01, $50, $51] }
  [119] = { tiles = [$0A, $0A, $0A, $09, $08, $07, $06, $05, $04, $03, $02, $01, $01, $01, $50, $51] }
  [120] = { tiles = [$0A, $0A, $0A, $09, $08, $07, $06, $05, $04, $03, $02, $01, $01, $01, $50, $51] }
  [121] = { tiles = [$0A, $0A, $0A, $09, $08, $07, $06, $05, $04, $03, $02, $01, $0B, $01, $50, $51] }
  [122] = { tiles = [$0A, $0A, $0A, $09, $08, $07, $06, $05, $04, $03, $02, $01, $0F, $01, $50, $51] }
  [123] = { tiles = [$0A, $0A, $0A, $09, $08, $07, $06, $05, $04, $03, $02, $01, $01, $01, $50, $51] }
  [124] = { tiles = [$0A, $0A, $0A, $09, $08, $07, $06, $05, $04, $03, $02, $01, $01, $01, $50, $51] }
  [125] = { tiles = [$0A, $0A, $0A, $09, $08, $07, $06, $05, $04, $03, $02, $01, $01, $01, $50, $51] }
  [126] = { tiles = [$0A, $0A, $0A, $09, $08, $07, $06, $05, $04, $03, $02, $01, $01, $01, $50, $51] }
  [127] = { tiles = [$0A, $0A, $0A, $09, $08, $07, $06, $05, $04, $03, $02, $01, $01, $01, $50, $51] }
  [128] = { tiles = [$0A, $0A, $0A, $09, $08, $07, $06, $05, $04, $03, $02, $01, $5C, $6C, $50, $51] }
  [129] = { tiles = [$0A, $0A, $0A, $09, $08, $07, $06, $05, $04, $03, $02, $4D, $5D, $6D, $50, $51] }
  [130] = { tiles = [$0A, $0A, $0A, $09, $08, $07, $06, $05, $04, $03, $02, $4E, $5E, $6E, $52, $51] }
  [131] = { tiles = [$0A, $0A, $0A, $09, $08, $07, $06, $05, $04, $03, $02, $4F, $5F, $6F, $53, $51] }
  [132] = { tiles = [$0A, $0A, $0A, $09, $08, $07, $06, $05, $04, $03, $02, $18, $28, $38, $54, $51] }
  [133] = { tiles = [$0A, $0A, $0A, $09, $08, $07, $06, $05, $04, $03, $02, $19, $29, $39, $53, $51] }
  [134] = { tiles = [$0A, $0A, $0A, $09, $08, $07, $06, $05, $04, $03, $02, $1A, $2A, $3A, $55, $51] }
  [135] = { tiles = [$0A, $0A, $0A, $09, $08, $07, $06, $05, $04, $03, $02, $1D, $2D, $3D, $50, $51] }
  [136] = { tiles = [$0A, $0A, $0A, $09, $08, $07, $06, $05, $04, $03, $02, $1E, $2E, $3E, $50, $51] }
  [137] = { tiles = [$0A, $0A, $0A, $09, $08, $07, $06, $05, $04, $03, $02, $1F, $2F, $3F, $52, $51] }
  [138] = { tiles = [$0A, $0A, $0A, $09, $08, $07, $06, $05, $04, $03, $02, $48, $58, $3E, $53, $51] }
  [139] = { tiles = [$0A, $0A, $0A, $09, $08, $07, $06, $05, $04, $03, $02, $49, $59, $3F, $54, $51] }
  [140] = { tiles = [$0A, $0A, $0A, $09, $08, $07, $06, $05, $04, $03, $02, $4A, $5A, $6A, $54, $51] }
  [141] = { tiles = [$0A, $0A, $0A, $09, $08, $07, $06, $05, $04, $03, $02, $01, $5B, $6B, $53, $51] }
  [142] = { tiles = [$0A, $0A, $0A, $09, $08, $07, $06, $05, $04, $03, $02, $01, $01, $01, $53, $51] }
  [143] = { tiles = [$0A, $0A, $0A, $09, $08, $07, $06, $05, $04, $03, $02, $01, $01, $01, $55, $51] }
  [144] = { tiles = [$0A, $0A, $0A, $09, $08, $07, $06, $05, $04, $03, $02, $01, $01, $01, $50, $51] }
  [145] = { tiles = [$0A, $0A, $0A, $09, $08, $07, $06, $05, $04, $03, $02, $01, $01, $01, $50, $51] }
  [146] = { tiles = [$0A, $0A, $0A, $09, $08, $07, $06, $05, $04, $03, $02, $01, $01, $01, $50, $51] }
  [147] = { tiles = [$0A, $0A, $0A, $09, $08, $07, $06, $05, $04, $03, $02, $01, $01, $01, $50, $51] }
  [148] = { tiles = [$0A, $0A, $0A, $09, $08, $07, $06, $05, $04, $03, $02, $01, $01, $01, $50, $51] }
  [149] = { tiles = [$0A, $0A, $0A, $09, $08, $07, $06, $05, $04, $03, $02, $01, $01, $01, $50, $51] }
  [150] = { tiles = [$0A, $0A, $0A, $09, $08, $07, $06, $05, $04, $03, $02, $01, $01, $01, $50, $51] }
  [151] = { tiles = [$0A, $0A, $0A, $09, $08, $07, $06, $05, $04, $03, $02, $01, $01, $01, $50, $51] }
  [152] = { tiles = [$0A, $0A, $0A, $09, $08, $07, $06, $05, $04, $03, $02, $01, $01, $01, $52, $51] }
  [153] = { tiles = [$0A, $0A, $0A, $09, $08, $07, $06, $05, $04, $03, $02, $01, $01, $01, $55, $51] }
  [154] = { tiles = [$0A, $0A, $0A, $09, $08, $07, $06, $05, $04, $03, $02, $01, $0B, $01, $50, $51] }
  [155] = { tiles = [$0A, $0A, $0A, $09, $08, $07, $06, $05, $04, $03, $02, $01, $0F, $01, $50, $51] }
  [156] = { tiles = [$0A, $0A, $0A, $09, $08, $07, $06, $05, $04, $03, $02, $01, $01, $01, $50, $51] }
  [157] = { tiles = [$0A, $0A, $0A, $09, $08, $07, $06, $05, $04, $03, $02, $01, $01, $01, $50, $51] }
  [158] = { tiles = [$0A, $0A, $0A, $09, $08, $07, $06, $05, $04, $03, $02, $01, $01, $01, $50, $51] }
  [159] = { tiles = [$0A, $0A, $0A, $09, $08, $07, $06, $05, $04, $03, $02, $01, $01, $01, $50, $51] }
  ; Stored extension beyond the scrolling reader's wrap.
  [160] = { tiles = [$0A, $0A, $0A, $09, $08, $07, $06, $05, $04, $03, $02, $01, $01, $01, $52, $51] }
  [161] = { tiles = [$0A, $0A, $0A, $09, $08, $07, $06, $05, $04, $03, $02, $01, $01, $01, $54, $51] }
  [162] = { tiles = [$0A, $0A, $0A, $09, $08, $07, $06, $05, $04, $03, $02, $01, $01, $01, $54, $51] }
  [163] = { tiles = [$0A, $0A, $0A, $09, $08, $07, $06, $05, $04, $03, $02, $01, $01, $01, $53, $51] }
  [164] = { tiles = [$0A, $0A, $0A, $09, $08, $07, $06, $05, $04, $03, $02, $01, $01, $01, $50, $51] }
  [165] = { tiles = [$0A, $0A, $0A, $09, $08, $07, $06, $05, $04, $03, $02, $01, $01, $01, $50, $51] }
  [166] = { tiles = [$0A, $0A, $0A, $09, $08, $07, $06, $05, $04, $03, $02, $01, $01, $01, $52, $51] }
  [167] = { tiles = [$0A, $0A, $0A, $09, $08, $07, $06, $05, $04, $03, $02, $01, $01, $01, $55, $51] }
  [168] = { tiles = [$0A, $0A, $0A, $09, $08, $07, $06, $05, $04, $03, $02, $01, $01, $01, $50, $51] }
  [169] = { tiles = [$0A, $0A, $0A, $09, $08, $07, $06, $05, $04, $03, $02, $01, $01, $01, $50, $51] }
  [170] = { tiles = [$0A, $0A, $0A, $09, $08, $07, $06, $05, $04, $03, $02, $01, $01, $01, $52, $51] }
  [171] = { tiles = [$0A, $0A, $0A, $09, $08, $07, $06, $05, $04, $03, $02, $01, $01, $01, $54, $51] }
  [172] = { tiles = [$0A, $0A, $0A, $09, $08, $07, $06, $05, $04, $03, $02, $01, $5C, $6C, $54, $51] }
  [173] = { tiles = [$0A, $0A, $0A, $09, $08, $07, $06, $05, $04, $03, $02, $4D, $5D, $6D, $53, $51] }
  [174] = { tiles = [$0A, $0A, $0A, $09, $08, $07, $06, $05, $04, $03, $02, $4E, $5E, $6E, $50, $51] }
  [175] = { tiles = [$0A, $0A, $0A, $09, $08, $07, $06, $05, $04, $03, $02, $4F, $5F, $6F, $50, $51] }
  [176] = { tiles = [$0A, $0A, $0A, $09, $08, $07, $06, $05, $04, $03, $02, $48, $58, $3E, $52, $51] }
  [177] = { tiles = [$0A, $0A, $0A, $09, $08, $07, $06, $05, $04, $03, $02, $18, $28, $38, $55, $51] }
  [178] = { tiles = [$0A, $0A, $0A, $09, $08, $07, $06, $05, $04, $03, $02, $19, $29, $39, $50, $51] }
  [179] = { tiles = [$0A, $0A, $0A, $09, $08, $07, $06, $05, $04, $03, $02, $1A, $2A, $3A, $50, $51] }
  [180] = { tiles = [$0A, $0A, $0A, $09, $08, $07, $06, $05, $04, $03, $02, $1B, $2B, $3B, $50, $51] }
  [181] = { tiles = [$0A, $0A, $0A, $09, $08, $07, $06, $05, $04, $03, $02, $1C, $2C, $3C, $50, $51] }
  [182] = { tiles = [$0A, $0A, $0A, $09, $08, $07, $06, $05, $04, $03, $02, $1D, $2D, $3D, $52, $51] }
  [183] = { tiles = [$0A, $0A, $0A, $09, $08, $07, $06, $05, $04, $03, $02, $1E, $2E, $3E, $54, $51] }
  [184] = { tiles = [$0A, $0A, $0A, $09, $08, $07, $06, $05, $04, $03, $02, $1F, $2F, $3F, $54, $51] }
  [185] = { tiles = [$0A, $0A, $0A, $09, $08, $07, $06, $05, $04, $03, $02, $18, $28, $38, $53, $51] }
  [186] = { tiles = [$0A, $0A, $0A, $09, $08, $07, $06, $05, $04, $03, $02, $19, $29, $39, $50, $51] }
  [187] = { tiles = [$0A, $0A, $0A, $09, $08, $07, $06, $05, $04, $03, $02, $1A, $2A, $3A, $50, $51] }
  [188] = { tiles = [$0A, $0A, $0A, $09, $08, $07, $06, $05, $04, $03, $02, $1B, $2B, $3B, $50, $51] }
  [189] = { tiles = [$0A, $0A, $0A, $09, $08, $07, $06, $05, $04, $03, $02, $1C, $2C, $3C, $50, $51] }
  [190] = { tiles = [$0A, $0A, $0A, $09, $08, $07, $06, $05, $04, $03, $02, $1D, $2D, $3D, $50, $51] }
  [191] = { tiles = [$0A, $0A, $0A, $09, $08, $07, $06, $05, $04, $03, $02, $1E, $2E, $3E, $50, $51] }
  [192] = { tiles = [$0A, $0A, $0A, $09, $08, $07, $06, $05, $04, $03, $02, $1F, $2F, $3F, $50, $51] }
  [193] = { tiles = [$0A, $0A, $0A, $09, $08, $07, $06, $05, $04, $03, $02, $18, $28, $38, $50, $51] }
  [194] = { tiles = [$0A, $0A, $0A, $09, $08, $07, $06, $05, $04, $03, $02, $1E, $2E, $3E, $52, $51] }
  [195] = { tiles = [$0A, $0A, $0A, $09, $08, $07, $06, $05, $04, $03, $02, $1F, $2F, $3D, $53, $51] }
  [196] = { tiles = [$0A, $0A, $0A, $09, $08, $07, $06, $05, $04, $03, $02, $48, $58, $3E, $54, $51] }
  [197] = { tiles = [$0A, $0A, $0A, $09, $08, $07, $06, $05, $04, $03, $02, $49, $59, $3F, $53, $51] }
  [198] = { tiles = [$0A, $0A, $0A, $09, $08, $07, $06, $05, $04, $03, $02, $4A, $5A, $6A, $55, $51] }
  [199] = { tiles = [$0A, $0A, $0A, $09, $08, $07, $06, $05, $04, $03, $02, $01, $5B, $6B, $50, $51] }
  [200] = { tiles = [$0A, $0A, $0A, $09, $08, $07, $06, $05, $04, $03, $02, $01, $01, $01, $50, $51] }
  [201] = { tiles = [$0A, $0A, $0A, $09, $08, $07, $06, $05, $04, $03, $02, $01, $01, $01, $52, $51] }
  [202] = { tiles = [$0A, $0A, $0A, $09, $08, $07, $06, $05, $04, $03, $02, $01, $01, $01, $53, $51] }
  [203] = { tiles = [$0A, $0A, $0A, $09, $08, $07, $06, $05, $04, $03, $02, $01, $01, $01, $54, $51] }
  [204] = { tiles = [$0A, $0A, $0A, $09, $08, $07, $06, $05, $04, $03, $02, $01, $01, $6B, $54, $51] }
  [205] = { tiles = [$0A, $0A, $0A, $09, $08, $07, $06, $05, $04, $03, $02, $01, $01, $01, $53, $51] }
  [206] = { tiles = [$0A, $0A, $0A, $09, $08, $07, $06, $05, $04, $03, $02, $01, $01, $01, $53, $51] }
  [207] = { tiles = [$0A, $0A, $0A, $09, $08, $07, $06, $05, $04, $03, $02, $01, $01, $01, $55, $51] }
endDataStructs

; Each column contains 16 tile IDs from top to bottom. The scrolling reader wraps at column 224.
WorldMapFirstParallaxBase:
dataStructs WorldMapFirstParallaxColumns
  [0] = { tiles = [$00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00] }
  [1] = { tiles = [$00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00] }
  [2] = { tiles = [$00, $00, $00, $10, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00] }
  [3] = { tiles = [$00, $00, $00, $11, $21, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00] }
  [4] = { tiles = [$00, $00, $00, $12, $22, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00] }
  [5] = { tiles = [$00, $00, $00, $13, $23, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00] }
  [6] = { tiles = [$00, $00, $00, $14, $24, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00] }
  [7] = { tiles = [$00, $00, $00, $15, $25, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00] }
  [8] = { tiles = [$00, $00, $00, $16, $26, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00] }
  [9] = { tiles = [$00, $00, $00, $17, $27, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00] }
  [10] = { tiles = [$00, $00, $00, $30, $40, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00] }
  [11] = { tiles = [$00, $00, $00, $31, $41, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00] }
  [12] = { tiles = [$00, $00, $00, $32, $42, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00] }
  [13] = { tiles = [$00, $00, $00, $33, $43, $00, $10, $00, $00, $00, $00, $00, $00, $00, $00, $00] }
  [14] = { tiles = [$00, $00, $00, $34, $44, $00, $11, $21, $00, $00, $00, $00, $00, $00, $00, $00] }
  [15] = { tiles = [$00, $00, $00, $35, $45, $00, $12, $22, $00, $00, $00, $00, $00, $00, $00, $00] }
  [16] = { tiles = [$00, $00, $00, $36, $46, $00, $13, $23, $00, $00, $00, $00, $00, $00, $00, $00] }
  [17] = { tiles = [$00, $00, $00, $37, $00, $00, $14, $24, $00, $00, $00, $00, $00, $00, $00, $00] }
  [18] = { tiles = [$00, $00, $00, $00, $00, $00, $15, $25, $00, $00, $00, $00, $00, $00, $00, $00] }
  [19] = { tiles = [$00, $00, $00, $00, $00, $00, $16, $26, $00, $00, $00, $00, $00, $00, $00, $00] }
  [20] = { tiles = [$00, $00, $00, $00, $00, $00, $17, $27, $00, $00, $00, $00, $00, $00, $00, $00] }
  [21] = { tiles = [$00, $10, $00, $00, $00, $00, $30, $40, $00, $00, $00, $00, $00, $00, $00, $00] }
  [22] = { tiles = [$00, $11, $21, $00, $00, $00, $31, $41, $00, $00, $00, $00, $00, $00, $00, $00] }
  [23] = { tiles = [$00, $12, $22, $00, $00, $00, $32, $42, $00, $00, $00, $00, $00, $00, $00, $00] }
  [24] = { tiles = [$00, $13, $23, $00, $00, $00, $33, $43, $00, $00, $00, $00, $00, $00, $00, $00] }
  [25] = { tiles = [$00, $14, $24, $00, $00, $00, $34, $44, $00, $00, $00, $00, $00, $00, $00, $00] }
  [26] = { tiles = [$00, $15, $25, $00, $00, $00, $35, $45, $00, $00, $00, $00, $00, $00, $00, $00] }
  [27] = { tiles = [$00, $16, $26, $00, $00, $00, $36, $46, $00, $00, $00, $00, $00, $00, $00, $00] }
  [28] = { tiles = [$00, $17, $27, $00, $00, $00, $37, $00, $00, $00, $00, $00, $00, $00, $00, $00] }
  [29] = { tiles = [$00, $30, $40, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00] }
  [30] = { tiles = [$00, $31, $41, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00] }
  [31] = { tiles = [$00, $32, $40, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00] }
  [32] = { tiles = [$00, $32, $42, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00] }
  [33] = { tiles = [$00, $33, $43, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00] }
  [34] = { tiles = [$00, $34, $44, $00, $00, $00, $00, $00, $10, $00, $00, $00, $00, $00, $00, $00] }
  [35] = { tiles = [$00, $35, $45, $00, $00, $00, $00, $00, $11, $21, $00, $00, $00, $00, $00, $00] }
  [36] = { tiles = [$00, $36, $46, $00, $00, $00, $00, $00, $12, $22, $00, $00, $00, $00, $00, $00] }
  [37] = { tiles = [$00, $37, $00, $00, $00, $00, $00, $00, $13, $23, $00, $00, $00, $00, $00, $00] }
  [38] = { tiles = [$00, $00, $00, $00, $00, $00, $00, $00, $14, $24, $00, $00, $00, $00, $00, $00] }
  [39] = { tiles = [$00, $00, $00, $00, $00, $00, $00, $00, $15, $25, $00, $00, $00, $00, $00, $00] }
  [40] = { tiles = [$00, $00, $00, $00, $00, $00, $00, $00, $16, $26, $00, $00, $00, $00, $00, $00] }
  [41] = { tiles = [$00, $00, $00, $00, $00, $00, $00, $00, $17, $27, $00, $00, $00, $00, $00, $00] }
  [42] = { tiles = [$00, $00, $00, $00, $00, $00, $00, $00, $30, $40, $00, $00, $00, $00, $00, $00] }
  [43] = { tiles = [$00, $00, $00, $00, $00, $00, $00, $00, $31, $41, $00, $00, $00, $00, $00, $00] }
  [44] = { tiles = [$00, $00, $00, $00, $00, $00, $00, $00, $32, $42, $00, $00, $00, $00, $00, $00] }
  [45] = { tiles = [$00, $00, $00, $00, $00, $00, $00, $00, $33, $43, $00, $00, $00, $00, $00, $00] }
  [46] = { tiles = [$00, $00, $00, $00, $00, $00, $00, $00, $34, $44, $00, $00, $00, $00, $00, $00] }
  [47] = { tiles = [$00, $00, $00, $00, $00, $00, $00, $00, $35, $45, $00, $00, $00, $00, $00, $00] }
  [48] = { tiles = [$00, $00, $10, $00, $00, $00, $00, $00, $36, $46, $00, $00, $00, $00, $00, $00] }
  [49] = { tiles = [$00, $00, $11, $21, $00, $00, $00, $00, $37, $00, $00, $00, $00, $00, $00, $00] }
  [50] = { tiles = [$00, $00, $12, $22, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00] }
  [51] = { tiles = [$00, $00, $13, $23, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00] }
  [52] = { tiles = [$00, $00, $14, $24, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00] }
  [53] = { tiles = [$00, $00, $15, $25, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00] }
  [54] = { tiles = [$00, $00, $16, $26, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00] }
  [55] = { tiles = [$00, $00, $17, $27, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00] }
  [56] = { tiles = [$00, $00, $30, $40, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00] }
  [57] = { tiles = [$00, $00, $31, $41, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00] }
  [58] = { tiles = [$00, $00, $32, $42, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00] }
  [59] = { tiles = [$00, $00, $33, $43, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00] }
  [60] = { tiles = [$00, $00, $34, $44, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00] }
  [61] = { tiles = [$00, $00, $35, $45, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00] }
  [62] = { tiles = [$00, $00, $36, $46, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00] }
  [63] = { tiles = [$00, $00, $37, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00] }
  [64] = { tiles = [$00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00] }
  [65] = { tiles = [$00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00] }
  [66] = { tiles = [$00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00] }
  [67] = { tiles = [$00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00] }
  [68] = { tiles = [$00, $10, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00] }
  [69] = { tiles = [$00, $11, $21, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00] }
  [70] = { tiles = [$00, $12, $22, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00] }
  [71] = { tiles = [$00, $13, $23, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00] }
  [72] = { tiles = [$00, $14, $24, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00] }
  [73] = { tiles = [$00, $15, $25, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00] }
  [74] = { tiles = [$00, $16, $26, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00] }
  [75] = { tiles = [$00, $17, $27, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00] }
  [76] = { tiles = [$00, $30, $40, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00] }
  [77] = { tiles = [$00, $31, $41, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00] }
  [78] = { tiles = [$00, $32, $42, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00] }
  [79] = { tiles = [$00, $33, $43, $00, $10, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00] }
  [80] = { tiles = [$00, $34, $44, $00, $11, $21, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00] }
  [81] = { tiles = [$00, $35, $45, $00, $12, $22, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00] }
  [82] = { tiles = [$00, $36, $46, $00, $13, $23, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00] }
  [83] = { tiles = [$00, $37, $00, $00, $14, $24, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00] }
  [84] = { tiles = [$00, $00, $00, $00, $15, $25, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00] }
  [85] = { tiles = [$00, $00, $00, $00, $16, $26, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00] }
  [86] = { tiles = [$00, $00, $00, $00, $17, $27, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00] }
  [87] = { tiles = [$00, $00, $00, $00, $30, $40, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00] }
  [88] = { tiles = [$00, $00, $00, $00, $31, $41, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00] }
  [89] = { tiles = [$00, $00, $00, $00, $32, $42, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00] }
  [90] = { tiles = [$00, $00, $00, $00, $33, $43, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00] }
  [91] = { tiles = [$00, $00, $00, $00, $34, $44, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00] }
  [92] = { tiles = [$00, $00, $00, $00, $35, $45, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00] }
  [93] = { tiles = [$00, $00, $00, $00, $36, $46, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00] }
  [94] = { tiles = [$00, $00, $00, $00, $37, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00] }
  [95] = { tiles = [$00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00] }
  [96] = { tiles = [$00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00] }
  [97] = { tiles = [$00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00] }
  [98] = { tiles = [$00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00] }
  [99] = { tiles = [$00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00] }
  [100] = { tiles = [$00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00] }
  [101] = { tiles = [$00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00] }
  [102] = { tiles = [$00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00] }
  [103] = { tiles = [$00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00] }
  [104] = { tiles = [$00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00] }
  [105] = { tiles = [$00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00] }
  [106] = { tiles = [$00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00] }
  [107] = { tiles = [$00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00] }
  [108] = { tiles = [$00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00] }
  [109] = { tiles = [$00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00] }
  [110] = { tiles = [$00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00] }
  [111] = { tiles = [$00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00] }
  [112] = { tiles = [$10, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00] }
  [113] = { tiles = [$11, $21, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00] }
  [114] = { tiles = [$12, $22, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00] }
  [115] = { tiles = [$13, $23, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00] }
  [116] = { tiles = [$14, $24, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00] }
  [117] = { tiles = [$15, $25, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00] }
  [118] = { tiles = [$16, $26, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00] }
  [119] = { tiles = [$17, $27, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00] }
  [120] = { tiles = [$30, $40, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00] }
  [121] = { tiles = [$31, $41, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00] }
  [122] = { tiles = [$32, $42, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00] }
  [123] = { tiles = [$33, $43, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00] }
  [124] = { tiles = [$34, $44, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00] }
  [125] = { tiles = [$35, $45, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00] }
  [126] = { tiles = [$36, $46, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00] }
  [127] = { tiles = [$37, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00] }
  [128] = { tiles = [$00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00] }
  [129] = { tiles = [$00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00] }
  [130] = { tiles = [$00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00] }
  [131] = { tiles = [$00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00] }
  [132] = { tiles = [$00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00] }
  [133] = { tiles = [$00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00] }
  [134] = { tiles = [$00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00] }
  [135] = { tiles = [$10, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00] }
  [136] = { tiles = [$11, $21, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00] }
  [137] = { tiles = [$12, $22, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00] }
  [138] = { tiles = [$13, $23, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00] }
  [139] = { tiles = [$14, $24, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00] }
  [140] = { tiles = [$15, $25, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00] }
  [141] = { tiles = [$16, $26, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00] }
  [142] = { tiles = [$17, $27, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00] }
  [143] = { tiles = [$30, $40, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00] }
  [144] = { tiles = [$31, $41, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00] }
  [145] = { tiles = [$32, $42, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00] }
  [146] = { tiles = [$33, $43, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00] }
  [147] = { tiles = [$34, $44, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00] }
  [148] = { tiles = [$35, $45, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00] }
  [149] = { tiles = [$36, $46, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00] }
  [150] = { tiles = [$37, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00] }
  [151] = { tiles = [$00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00] }
  [152] = { tiles = [$00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00] }
  [153] = { tiles = [$00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00] }
  [154] = { tiles = [$00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00] }
  [155] = { tiles = [$00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00] }
  [156] = { tiles = [$00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00] }
  [157] = { tiles = [$00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00] }
  [158] = { tiles = [$00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00] }
  [159] = { tiles = [$00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00] }
  [160] = { tiles = [$00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00] }
  [161] = { tiles = [$00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00] }
  [162] = { tiles = [$00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00] }
  [163] = { tiles = [$00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00] }
  [164] = { tiles = [$00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00] }
  [165] = { tiles = [$00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00] }
  [166] = { tiles = [$00, $00, $00, $00, $00, $00, $10, $00, $00, $00, $00, $00, $00, $00, $00, $00] }
  [167] = { tiles = [$00, $00, $00, $00, $00, $00, $11, $21, $00, $00, $00, $00, $00, $00, $00, $00] }
  [168] = { tiles = [$00, $00, $00, $00, $00, $00, $12, $22, $00, $00, $00, $00, $00, $00, $00, $00] }
  [169] = { tiles = [$00, $00, $00, $00, $00, $00, $13, $23, $00, $00, $00, $00, $00, $00, $00, $00] }
  [170] = { tiles = [$00, $00, $00, $00, $00, $00, $14, $24, $00, $00, $00, $00, $00, $00, $00, $00] }
  [171] = { tiles = [$00, $00, $00, $00, $00, $00, $15, $42, $00, $00, $00, $00, $00, $00, $00, $00] }
  [172] = { tiles = [$00, $00, $00, $00, $00, $00, $15, $43, $00, $00, $00, $00, $00, $00, $00, $00] }
  [173] = { tiles = [$00, $00, $00, $00, $00, $00, $16, $41, $00, $00, $00, $00, $00, $00, $00, $00] }
  [174] = { tiles = [$00, $00, $00, $00, $00, $00, $30, $40, $00, $00, $00, $00, $00, $00, $00, $00] }
  [175] = { tiles = [$00, $00, $00, $00, $00, $00, $31, $41, $00, $00, $00, $00, $00, $00, $00, $00] }
  [176] = { tiles = [$00, $00, $00, $00, $00, $00, $32, $42, $00, $00, $00, $00, $00, $00, $00, $00] }
  [177] = { tiles = [$00, $00, $00, $00, $00, $00, $33, $43, $00, $00, $00, $00, $00, $00, $00, $00] }
  [178] = { tiles = [$00, $00, $00, $00, $00, $00, $34, $44, $00, $00, $00, $00, $00, $00, $00, $00] }
  [179] = { tiles = [$00, $00, $00, $00, $00, $00, $35, $45, $00, $00, $00, $00, $00, $00, $00, $00] }
  [180] = { tiles = [$00, $00, $00, $00, $00, $00, $36, $46, $00, $00, $00, $00, $00, $00, $00, $00] }
  [181] = { tiles = [$00, $00, $00, $00, $00, $00, $37, $00, $00, $00, $00, $00, $00, $00, $00, $00] }
  [182] = { tiles = [$00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00] }
  [183] = { tiles = [$00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00] }
  [184] = { tiles = [$00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00] }
  [185] = { tiles = [$00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00] }
  [186] = { tiles = [$00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00] }
  [187] = { tiles = [$00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00] }
  [188] = { tiles = [$00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00] }
  [189] = { tiles = [$00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00] }
  [190] = { tiles = [$00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00] }
  [191] = { tiles = [$00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00] }
  [192] = { tiles = [$00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00] }
  [193] = { tiles = [$00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00] }
  [194] = { tiles = [$00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00] }
  [195] = { tiles = [$00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00] }
  [196] = { tiles = [$00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00] }
  [197] = { tiles = [$00, $00, $00, $00, $00, $00, $10, $00, $00, $00, $00, $00, $00, $00, $00, $00] }
  [198] = { tiles = [$00, $00, $00, $00, $00, $00, $11, $21, $00, $00, $00, $00, $00, $00, $00, $00] }
  [199] = { tiles = [$00, $00, $00, $00, $00, $00, $12, $22, $00, $00, $00, $00, $00, $00, $00, $00] }
  [200] = { tiles = [$00, $00, $00, $00, $00, $00, $13, $23, $00, $00, $00, $00, $00, $00, $00, $00] }
  [201] = { tiles = [$00, $00, $00, $00, $00, $00, $14, $24, $00, $00, $00, $00, $00, $00, $00, $00] }
  [202] = { tiles = [$00, $00, $00, $00, $00, $00, $15, $25, $00, $00, $00, $00, $00, $00, $00, $00] }
  [203] = { tiles = [$00, $00, $00, $00, $00, $00, $30, $40, $00, $00, $00, $00, $00, $00, $00, $00] }
  [204] = { tiles = [$00, $00, $00, $00, $00, $00, $31, $41, $00, $00, $00, $00, $00, $00, $00, $00] }
  [205] = { tiles = [$00, $00, $00, $00, $00, $00, $32, $42, $00, $00, $00, $00, $00, $00, $00, $00] }
  [206] = { tiles = [$00, $00, $00, $00, $00, $00, $33, $43, $00, $00, $00, $00, $00, $00, $00, $00] }
  [207] = { tiles = [$00, $00, $00, $00, $00, $00, $34, $44, $00, $00, $00, $00, $00, $00, $00, $00] }
  [208] = { tiles = [$00, $00, $00, $00, $00, $00, $35, $45, $00, $00, $00, $00, $00, $00, $00, $00] }
  [209] = { tiles = [$00, $00, $00, $00, $00, $00, $36, $46, $00, $00, $00, $00, $00, $00, $00, $00] }
  [210] = { tiles = [$00, $00, $00, $00, $00, $00, $37, $00, $00, $00, $00, $00, $00, $00, $00, $00] }
  [211] = { tiles = [$00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00] }
  [212] = { tiles = [$00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00] }
  [213] = { tiles = [$00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00] }
  [214] = { tiles = [$00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00] }
  [215] = { tiles = [$00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00] }
  [216] = { tiles = [$00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00] }
  [217] = { tiles = [$00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00] }
  [218] = { tiles = [$00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00] }
  [219] = { tiles = [$00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00] }
  [220] = { tiles = [$00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00] }
  [221] = { tiles = [$00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00] }
  [222] = { tiles = [$00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00] }
  [223] = { tiles = [$00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00] }
  ; Stored extension beyond the scrolling reader's wrap.
  [224] = { tiles = [$00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00] }
  [225] = { tiles = [$00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00] }
  [226] = { tiles = [$00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00] }
  [227] = { tiles = [$00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00] }
  [228] = { tiles = [$00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00] }
  [229] = { tiles = [$00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00] }
  [230] = { tiles = [$00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00] }
  [231] = { tiles = [$00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00] }
  [232] = { tiles = [$00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00] }
  [233] = { tiles = [$00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00] }
  [234] = { tiles = [$00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00] }
  [235] = { tiles = [$00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00] }
  [236] = { tiles = [$00, $00, $00, $00, $00, $00, $00, $10, $00, $00, $00, $00, $00, $00, $00, $00] }
  [237] = { tiles = [$00, $00, $00, $00, $00, $00, $00, $11, $21, $00, $00, $00, $00, $00, $00, $00] }
  [238] = { tiles = [$00, $00, $00, $00, $00, $00, $00, $12, $22, $00, $00, $00, $00, $00, $00, $00] }
  [239] = { tiles = [$00, $00, $00, $00, $00, $00, $00, $13, $23, $00, $00, $00, $00, $00, $00, $00] }
  [240] = { tiles = [$00, $00, $00, $00, $00, $00, $00, $14, $24, $00, $00, $00, $00, $00, $00, $00] }
  [241] = { tiles = [$00, $00, $00, $00, $00, $00, $00, $15, $25, $00, $00, $00, $00, $00, $00, $00] }
  [242] = { tiles = [$00, $00, $00, $00, $00, $00, $00, $16, $26, $00, $00, $00, $00, $00, $00, $00] }
  [243] = { tiles = [$00, $00, $00, $00, $00, $00, $00, $17, $27, $00, $00, $00, $00, $00, $00, $00] }
  [244] = { tiles = [$00, $00, $00, $00, $00, $00, $00, $30, $40, $00, $00, $00, $00, $00, $00, $00] }
  [245] = { tiles = [$00, $00, $00, $00, $00, $00, $00, $31, $41, $00, $00, $00, $00, $00, $00, $00] }
  [246] = { tiles = [$00, $00, $00, $00, $00, $00, $00, $32, $42, $00, $00, $00, $00, $00, $00, $00] }
  [247] = { tiles = [$00, $00, $00, $00, $00, $00, $00, $33, $43, $00, $00, $00, $00, $00, $00, $00] }
  [248] = { tiles = [$00, $00, $00, $00, $00, $00, $00, $34, $44, $00, $00, $00, $00, $00, $00, $00] }
  [249] = { tiles = [$00, $00, $00, $00, $00, $00, $00, $35, $45, $00, $00, $00, $00, $00, $00, $00] }
  [250] = { tiles = [$00, $00, $00, $00, $00, $00, $00, $36, $46, $00, $00, $00, $00, $00, $00, $00] }
  [251] = { tiles = [$00, $00, $00, $00, $00, $00, $00, $37, $00, $00, $00, $00, $00, $00, $00, $00] }
  [252] = { tiles = [$00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00] }
  [253] = { tiles = [$00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00] }
  [254] = { tiles = [$00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00] }
  [255] = { tiles = [$00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00] }
endDataStructs

; som.md ROM Map 066700-0669FF: Graphics / グラフィック; Explosion (4BPP)
; Region: Graphics_Explosion
; 24 OBJ tiles in DMA order. The reveal loads Mode7RevealObjectPalette into CGRAM $80.
Mode7RevealExplosionTiles:
  includeAsset("../assets/images/world/mode7-reveal-explosion-tiles.png", "snes.tile.4bpp", layout: { tileOrder: "row-major" }, palette: "embedded")

; 16 Mode 7 characters uploaded to VRAM tiles 1-16. X reads each byte low pixel first using CGRAM colors 0-15.
Mode7RevealTilePixels:
  includeAsset("../assets/images/world/reveal-mode7-tiles.png", "som.world.packed-tiles", tiles: 16)

; som.md ROM Map 066C00-0673FF: Graphics / グラフィック; Unknown Graphics (4BPP)
; Region: Graphics_Unknown_066C00
; 64 planar tiles in storage order. The display palette and screen arrangement are unknown.
StoredWorldGraphicTiles:
  includeAsset("../assets/images/world/stored-world-graphic-tiles.png", "snes.tile.4bpp", layout: { tileOrder: "row-major" }, palette: "embedded")

WorldMapBg3PanelTileRow0:
  fillWith($FF, $0018)
WorldMapBg3PanelTileRow1:
  db $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $00, $01, $02, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF

WorldMapBg3PanelTileRow2:
  db $FF, $FF, $FF, $FF, $FF, $FF, $FF, $03, $04, $05, $06, $07, $08, $09, $0A, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF

WorldMapBg3PanelTileRow3:
  db $FF, $FF, $FF, $FF, $0B, $0C, $0D, $0E, $0F, $10, $11, $12, $13, $14, $15, $16, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF

WorldMapBg3PanelTileRow4:
  db $FF, $FF, $FF, $17, $18, $19, $1A, $1B, $1C, $1D, $1B, $1E, $1F, $20, $21, $22, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF

WorldMapBg3PanelTileRow5:
  db $FF, $FF, $23, $24, $25, $26, $27, $28, $29, $2A, $2B, $2C, $2D, $2E, $2F, $30, $31, $32, $33, $34, $35, $36, $FF, $FF

WorldMapBg3PanelTileRow6:
  db $FF, $FF, $37, $38, $39, $3A, $3B, $3C, $3D, $3E, $3F, $40, $41, $42, $43, $44, $45, $46, $47, $48, $49, $FF, $FF, $FF

WorldMapBg3PanelTileRow7:
  db $FF, $FF, $4A, $4B, $4C, $4D, $4E, $4F, $50, $1B, $51, $52, $53, $54, $55, $56, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF

WorldMapBg3PanelTileRow8:
  db $FF, $FF, $FF, $57, $58, $59, $5A, $5B, $5C, $5D, $5E, $5F, $60, $61, $62, $63, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF

WorldMapBg3PanelTileRow9:
  db $FF, $FF, $FF, $64, $65, $66, $67, $68, $69, $6A, $6B, $6C, $6D, $6E, $6F, $70, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF

WorldMapBg3PanelTileRow10:
  db $FF, $FF, $FF, $FF, $FF, $71, $72, $73, $74, $75, $76, $77, $78, $79, $7A, $7B, $7C, $FF, $FF, $FF, $FF, $FF, $FF, $FF

WorldMapBg3PanelTileRow11:
  db $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $7D, $FF, $FF, $7E, $7F, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF

WorldMapBg3PanelPackedAttributeRow0:
  fillWith($FF, $000C)
WorldMapBg3PanelPackedAttributeRow1:
  db $FF, $FF, $FF, $FF, $2F, $22, $FF, $FF, $FF, $FF, $FF, $FF

WorldMapBg3PanelPackedAttributeRow2:
  db $FF, $FF, $FF, $2F, $22, $22, $22, $F2, $FF, $FF, $FF, $FF

WorldMapBg3PanelPackedAttributeRow3:
  db $FF, $FF, $22, $11, $22, $22, $22, $22, $FF, $FF, $FF, $FF

WorldMapBg3PanelPackedAttributeRow4:
  db $FF, $3F, $11, $21, $22, $22, $22, $33, $FF, $FF, $FF, $FF

WorldMapBg3PanelPackedAttributeRow5:
  db $FF, $33, $33, $21, $22, $12, $11, $11, $11, $11, $11, $FF

WorldMapBg3PanelPackedAttributeRow6:
  db $FF, $33, $33, $23, $21, $02, $00, $33, $33, $33, $F3, $FF

WorldMapBg3PanelPackedAttributeRow7:
  db $FF, $33, $12, $13, $21, $22, $02, $33, $FF, $FF, $FF, $FF

WorldMapBg3PanelPackedAttributeRow8:
  db $FF, $1F, $11, $13, $11, $21, $22, $22, $FF, $FF, $FF, $FF

WorldMapBg3PanelPackedAttributeRow9:
  db $FF, $3F, $33, $13, $31, $01, $20, $22, $FF, $FF, $FF, $FF

WorldMapBg3PanelPackedAttributeRow10:
  db $FF, $FF, $3F, $33, $33, $33, $23, $22, $F2, $FF, $FF, $FF

WorldMapBg3PanelPackedAttributeRow11:
  db $FF, $FF, $FF, $FF, $F3, $1F, $F1, $FF, $FF, $FF, $FF, $FF

; Copy indexes 1-15 to the active palette and preserve its current backdrop at index zero.
RoomEntranceAccentBackdropSlot:
  dw $0000

; Alternate room entrance accent. Visible palette-zero colors 1-15, copied when entrance-style bit
; 0 is set.
dataStruct AlternateRoomEntranceVisibleColors, {
  colors = [
    $0D0A, $73BF, $73E0, $0000, $0D0A, $7FFF, $73BF, $0000,
    $0D0A, $7FFF, $6B80, $0000, $0D0A, $1EDF, $73BF
  ]
}

; Sixteen background colors loaded at CGRAM $00 for the reveal.
Mode7RevealBackdropPalette:
  includeAsset("../assets/palettes/rom-palettes.json", "som.palette.bgr555", palette: "C675D0")

; Eight colors loaded at CGRAM $80 for the explosion sprites.
Mode7RevealObjectPalette:
  includeAsset("../assets/palettes/rom-palettes.json", "som.palette.bgr555", palette: "C675F0")

WorldMapLandingDenyMaskRegion0:
  db $FF, $FF, $FF, $DF, $FF, $FF, $FF, $8F, $FF, $F9, $FF, $F9, $3A, $63, $FD, $63, $FA, $21, $FF, $FF, $00, $00, $87, $FF

WorldMapLandingDenyMaskRegion1:
  db $FF, $FF, $FF, $DF, $FF, $FF, $FF, $8F, $FF, $F9, $FF, $F9, $3A, $63, $FD, $63, $FA, $21, $FF, $FF, $00, $00, $87, $FF

WorldMapLandingDenyMaskRegion2:
  db $FF, $FF, $FF, $DF, $FF, $FF, $FF, $FF, $FF, $F9, $FF, $FF, $FA, $FF, $FD, $7F, $FA, $21, $FF, $FF, $00, $00, $87, $FF

WorldMapLandingDenyMaskRegion3:
  db $FF, $FF, $FF, $DF, $FF, $FF, $FF, $8F, $FF, $F9, $FF, $F9, $3A, $63, $FD, $63, $FA, $21, $FF, $FF, $00, $00, $87, $FF

WorldMapLandingDenyMaskRegion4:
  db $FF, $FF, $FF, $DF, $FF, $FF, $FF, $8F, $FF, $F9, $FF, $F9, $3A, $63, $FD, $63, $FA, $21, $FF, $FF, $00, $00, $87, $FF

WorldMapLandingDenyMaskRegion5:
  db $FF, $FF, $FF, $DF, $FF, $FF, $FF, $8F, $FF, $F9, $FF, $F9, $3A, $63, $FD, $63, $FA, $21, $FF, $FF, $00, $00, $87, $FF

WorldMapLandingDenyMaskRegion6:
  db $FF, $FF, $FF, $DF, $FF, $FF, $FF, $8F, $FF, $F9, $FF, $F9, $3A, $63, $FD, $63, $FA, $21, $FF, $FF, $00, $00, $87, $FF

WorldMapLandingDenyMaskRegion7:
  db $FF, $FF, $FF, $DF, $FF, $FF, $FF, $8F, $FF, $F9, $FF, $F9, $3A, $63, $FD, $63, $FA, $21, $FF, $FF, $00, $00, $87, $FF

WorldMapLandingDenyMaskRegion8:
  db $FF, $FF, $FF, $DF, $FF, $FF, $FF, $8F, $FF, $F9, $FF, $F9, $3A, $63, $FD, $63, $FA, $21, $FF, $FF, $00, $00, $87, $FF

WorldMapLandingDenyMaskRegion9:
  db $FF, $FF, $FF, $DF, $FF, $FF, $FF, $8F, $FF, $F9, $FF, $E1, $3A, $63, $FD, $63, $FA, $21, $FF, $FF, $00, $00, $87, $FF

WorldMapLandingDenyMaskRegionA:
  db $FF, $FF, $FF, $DF, $FF, $FF, $FF, $8F, $FF, $F9, $FF, $F9, $3A, $63, $FD, $63, $FA, $21, $FF, $FF, $00, $00, $87, $FF

WorldMapLandingDenyMaskRegionB:
  db $FF, $FF, $FF, $DF, $FF, $FF, $FF, $8F, $FF, $F9, $FF, $F9, $3A, $63, $FD, $63, $FA, $21, $FF, $FF, $00, $00, $87, $FF

WorldMapLandingDenyMaskRegionC:
  db $FF, $FF, $FF, $DF, $FF, $FF, $FF, $8F, $FF, $F9, $FF, $F9, $3A, $63, $FD, $63, $FA, $21, $FF, $FF, $00, $00, $87, $FF

WorldMapLandingDenyMaskRegionD:
  db $FF, $FF, $FF, $DF, $FF, $FF, $FF, $8F, $FF, $F9, $FF, $F9, $3A, $63, $FD, $63, $FA, $21, $FF, $FF, $00, $00, $87, $FF

WorldMapLandingDenyMaskRegionE:
  db $FF, $FF, $FF, $DF, $FF, $FF, $FF, $8F, $FF, $F9, $FF, $F9, $3A, $63, $FD, $63, $FA, $21, $FF, $FF, $00, $00, $87, $FF

WorldMapLandingDenyMaskRegionF:
  db $FF, $FF, $FF, $DF, $FF, $FF, $FF, $8F, $FF, $F9, $FF, $E1, $3A, $63, $FD, $63, $FA, $21, $FF, $FF, $00, $00, $87, $FF

dataStructs WorldLandingCells
  ; World-map landing cell $00 requests direct entry to Landing transition (room $008) at tile
  ; (8,14). This exact three-byte destination tuple repeats across 172 landing-cell indices.
  [0] = { room_and_x = [$08, $10], y_tile = $0E }
  ; World-map landing cell $01 requests direct entry to Landing transition (room $008) at tile
  ; (8,14). This exact three-byte destination tuple repeats across 172 landing-cell indices.
  [1] = { room_and_x = [$08, $10], y_tile = $0E }
  ; World-map landing cell $02 requests direct entry to Landing transition (room $008) at tile
  ; (8,14). This exact three-byte destination tuple repeats across 172 landing-cell indices.
  [2] = { room_and_x = [$08, $10], y_tile = $0E }
  ; World-map landing cell $03 requests direct entry to Landing transition (room $008) at tile
  ; (8,14). This exact three-byte destination tuple repeats across 172 landing-cell indices.
  [3] = { room_and_x = [$08, $10], y_tile = $0E }
  ; World-map landing cell $04 requests direct entry to Landing transition (room $008) at tile
  ; (8,14). This exact three-byte destination tuple repeats across 172 landing-cell indices.
  [4] = { room_and_x = [$08, $10], y_tile = $0E }
  ; World-map landing cell $05 requests direct entry to Landing transition (room $008) at tile
  ; (8,14). This exact three-byte destination tuple repeats across 172 landing-cell indices.
  [5] = { room_and_x = [$08, $10], y_tile = $0E }
  ; Pure Land landing, room $00C6, tile (18, 78).
  [6] = { room_and_x = [$C6, $24], y_tile = $4E }
  ; World-map landing cell $07 requests direct entry to Landing transition (room $008) at tile
  ; (8,14). This exact three-byte destination tuple repeats across 172 landing-cell indices.
  [7] = { room_and_x = [$08, $10], y_tile = $0E }
  ; World-map landing cell $08 requests direct entry to Landing transition (room $008) at tile
  ; (8,14). This exact three-byte destination tuple repeats across 172 landing-cell indices.
  [8] = { room_and_x = [$08, $10], y_tile = $0E }
  ; World-map landing cell $09 requests direct entry to Landing transition (room $008) at tile
  ; (8,14). This exact three-byte destination tuple repeats across 172 landing-cell indices.
  [9] = { room_and_x = [$08, $10], y_tile = $0E }
  ; World-map landing cell $0A requests direct entry to Mana Fortress exterior landing (room $0FF)
  ; at tile (85,100).
  [10] = { room_and_x = [$FF, $AA], y_tile = $64 }
  ; World-map landing cell $0B requests direct entry to Landing transition (room $008) at tile
  ; (8,14). This exact three-byte destination tuple repeats across 172 landing-cell indices.
  [11] = { room_and_x = [$08, $10], y_tile = $0E }
  ; World-map landing cell $0C requests direct entry to Landing transition (room $008) at tile
  ; (8,14). This exact three-byte destination tuple repeats across 172 landing-cell indices.
  [12] = { room_and_x = [$08, $10], y_tile = $0E }
  ; World-map landing cell $0D requests direct entry to Landing transition (room $008) at tile
  ; (8,14). This exact three-byte destination tuple repeats across 172 landing-cell indices.
  [13] = { room_and_x = [$08, $10], y_tile = $0E }
  ; World-map landing cell $0E requests direct entry to Landing transition (room $008) at tile
  ; (8,14). This exact three-byte destination tuple repeats across 172 landing-cell indices.
  [14] = { room_and_x = [$08, $10], y_tile = $0E }
  ; World-map landing cell $0F requests direct entry to Landing transition (room $008) at tile
  ; (8,14). This exact three-byte destination tuple repeats across 172 landing-cell indices.
  [15] = { room_and_x = [$08, $10], y_tile = $0E }
  ; World-map landing cell $10 requests direct entry to Landing transition (room $008) at tile
  ; (8,14). This exact three-byte destination tuple repeats across 172 landing-cell indices.
  [16] = { room_and_x = [$08, $10], y_tile = $0E }
  ; World-map landing cell $11 requests direct entry to Landing transition (room $008) at tile
  ; (8,14). This exact three-byte destination tuple repeats across 172 landing-cell indices.
  [17] = { room_and_x = [$08, $10], y_tile = $0E }
  ; World-map landing cell $12 requests direct entry to Landing transition (room $008) at tile
  ; (8,14). This exact three-byte destination tuple repeats across 172 landing-cell indices.
  [18] = { room_and_x = [$08, $10], y_tile = $0E }
  ; World-map landing cell $13 requests direct entry to Landing transition (room $008) at tile
  ; (8,14). This exact three-byte destination tuple repeats across 172 landing-cell indices.
  [19] = { room_and_x = [$08, $10], y_tile = $0E }
  ; World-map landing cell $14 requests direct entry to Landing transition (room $008) at tile
  ; (8,14). This exact three-byte destination tuple repeats across 172 landing-cell indices.
  [20] = { room_and_x = [$08, $10], y_tile = $0E }
  ; World-map landing cell $15 requests direct entry to Landing transition (room $008) at tile
  ; (8,14). This exact three-byte destination tuple repeats across 172 landing-cell indices.
  [21] = { room_and_x = [$08, $10], y_tile = $0E }
  ; World-map landing cell $16 requests direct entry to Landing transition (room $008) at tile
  ; (8,14). This exact three-byte destination tuple repeats across 172 landing-cell indices.
  [22] = { room_and_x = [$08, $10], y_tile = $0E }
  ; World-map landing cell $17 requests direct entry to inn to iceland route, room 00E4 (room $0E4)
  ; at tile (14,68). This exact three-byte destination tuple repeats across 3 landing-cell indices.
  [23] = { room_and_x = [$E4, $1C], y_tile = $44 }
  ; World-map landing cell $18 requests direct entry to Landing transition (room $008) at tile
  ; (8,14). This exact three-byte destination tuple repeats across 172 landing-cell indices.
  [24] = { room_and_x = [$08, $10], y_tile = $0E }
  ; World-map landing cell $19 requests direct entry to Landing transition (room $008) at tile
  ; (8,14). This exact three-byte destination tuple repeats across 172 landing-cell indices.
  [25] = { room_and_x = [$08, $10], y_tile = $0E }
  ; World-map landing cell $1A requests direct entry to Landing transition (room $008) at tile
  ; (8,14). This exact three-byte destination tuple repeats across 172 landing-cell indices.
  [26] = { room_and_x = [$08, $10], y_tile = $0E }
  ; World-map landing cell $1B requests direct entry to inn to iceland route, room 00E4 (room $0E4)
  ; at tile (14,68). This exact three-byte destination tuple repeats across 3 landing-cell indices.
  [27] = { room_and_x = [$E4, $1C], y_tile = $44 }
  ; World-map landing cell $1C requests direct entry to Landing transition (room $008) at tile
  ; (8,14). This exact three-byte destination tuple repeats across 172 landing-cell indices.
  [28] = { room_and_x = [$08, $10], y_tile = $0E }
  ; World-map landing cell $1D requests direct entry to Landing transition (room $008) at tile
  ; (8,14). This exact three-byte destination tuple repeats across 172 landing-cell indices.
  [29] = { room_and_x = [$08, $10], y_tile = $0E }
  ; World-map landing cell $1E requests direct entry to Landing transition (room $008) at tile
  ; (8,14). This exact three-byte destination tuple repeats across 172 landing-cell indices.
  [30] = { room_and_x = [$08, $10], y_tile = $0E }
  ; World-map landing cell $1F requests direct entry to Landing transition (room $008) at tile
  ; (8,14). This exact three-byte destination tuple repeats across 172 landing-cell indices.
  [31] = { room_and_x = [$08, $10], y_tile = $0E }
  ; World-map landing cell $20 requests direct entry to ice neko route, room 004E (room $04E) at
  ; tile (16,40).
  [32] = { room_and_x = [$4E, $20], y_tile = $28 }
  ; World-map landing cell $21 requests direct entry to enter ice palace route, room 004B (room
  ; $04B) at tile (20,36).
  [33] = { room_and_x = [$4B, $28], y_tile = $24 }
  ; World-map landing cell $22 requests direct entry to inn to iceland route, room 00E4 (room $0E4)
  ; at tile (14,68). This exact three-byte destination tuple repeats across 3 landing-cell indices.
  [34] = { room_and_x = [$E4, $1C], y_tile = $44 }
  ; World-map landing cell $23 requests direct entry to Landing transition (room $008) at tile
  ; (8,14). This exact three-byte destination tuple repeats across 172 landing-cell indices.
  [35] = { room_and_x = [$08, $10], y_tile = $0E }
  ; World-map landing cell $24 requests direct entry to post boss village route, room 00C5 (room
  ; $0C5) at tile (25,50).
  [36] = { room_and_x = [$C5, $32], y_tile = $32 }
  ; World-map landing cell $25 requests direct entry to post boss village route, room 004C (room
  ; $04C) at tile (16,110).
  [37] = { room_and_x = [$4C, $20], y_tile = $6E }
  ; World-map landing cell $26 requests direct entry to inn to iceland route, room 0050 (room $050)
  ; at tile (26,52).
  [38] = { room_and_x = [$50, $34], y_tile = $34 }
  ; World-map landing cell $27 requests direct entry to inn to iceland route, room 0050 (room $050)
  ; at tile (43,72).
  [39] = { room_and_x = [$50, $56], y_tile = $48 }
  ; World-map landing cell $28 requests direct entry to ice countru 2 route, room 004D (room $04D)
  ; at tile (16,44).
  [40] = { room_and_x = [$4D, $20], y_tile = $2C }
  ; World-map landing cell $29 requests direct entry to ice countru 2 route, room 004D (room $04D)
  ; at tile (35,44).
  [41] = { room_and_x = [$4D, $46], y_tile = $2C }
  ; World-map landing cell $2A requests direct entry to ice countru 2 route, room 0051 (room $051)
  ; at tile (16,50).
  [42] = { room_and_x = [$51, $20], y_tile = $32 }
  ; World-map landing cell $2B requests direct entry to ice-cannon route, room 009C (room $09C) at
  ; tile (10,34).
  [43] = { room_and_x = [$9C, $14], y_tile = $22 }
  ; World-map landing cell $2C requests direct entry to ice countru 2 route, room 004D (room $04D)
  ; at tile (14,106).
  [44] = { room_and_x = [$4D, $1C], y_tile = $6A }
  ; World-map landing cell $2D requests direct entry to ice countru 2 route, room 004D (room $04D)
  ; at tile (34,104).
  [45] = { room_and_x = [$4D, $44], y_tile = $68 }
  ; World-map landing cell $2E requests direct entry to ice countru 2 route, room 0051 (room $051)
  ; at tile (25,108).
  [46] = { room_and_x = [$51, $32], y_tile = $6C }
  ; World-map landing cell $2F requests direct entry to Landing transition (room $008) at tile
  ; (8,14). This exact three-byte destination tuple repeats across 172 landing-cell indices.
  [47] = { room_and_x = [$08, $10], y_tile = $0E }
  ; World-map landing cell $30 requests direct entry to Landing transition (room $008) at tile
  ; (8,14). This exact three-byte destination tuple repeats across 172 landing-cell indices.
  [48] = { room_and_x = [$08, $10], y_tile = $0E }
  ; World-map landing cell $31 requests direct entry to Landing transition (room $008) at tile
  ; (8,14). This exact three-byte destination tuple repeats across 172 landing-cell indices.
  [49] = { room_and_x = [$08, $10], y_tile = $0E }
  ; World-map landing cell $32 requests direct entry to Landing transition (room $008) at tile
  ; (8,14). This exact three-byte destination tuple repeats across 172 landing-cell indices.
  [50] = { room_and_x = [$08, $10], y_tile = $0E }
  ; World-map landing cell $33 requests direct entry to Landing transition (room $008) at tile
  ; (8,14). This exact three-byte destination tuple repeats across 172 landing-cell indices.
  [51] = { room_and_x = [$08, $10], y_tile = $0E }
  ; World-map landing cell $34 requests direct entry to Landing transition (room $008) at tile
  ; (8,14). This exact three-byte destination tuple repeats across 172 landing-cell indices.
  [52] = { room_and_x = [$08, $10], y_tile = $0E }
  ; World-map landing cell $35 requests direct entry to Landing transition (room $008) at tile
  ; (8,14). This exact three-byte destination tuple repeats across 172 landing-cell indices.
  [53] = { room_and_x = [$08, $10], y_tile = $0E }
  ; World-map landing cell $36 requests direct entry to Landing transition (room $008) at tile
  ; (8,14). This exact three-byte destination tuple repeats across 172 landing-cell indices.
  [54] = { room_and_x = [$08, $10], y_tile = $0E }
  ; World-map landing cell $37 requests direct entry to Landing transition (room $008) at tile
  ; (8,14). This exact three-byte destination tuple repeats across 172 landing-cell indices.
  [55] = { room_and_x = [$08, $10], y_tile = $0E }
  ; World-map landing cell $38 requests direct entry to Landing transition (room $008) at tile
  ; (8,14). This exact three-byte destination tuple repeats across 172 landing-cell indices.
  [56] = { room_and_x = [$08, $10], y_tile = $0E }
  ; World-map landing cell $39 requests direct entry to Landing transition (room $008) at tile
  ; (8,14). This exact three-byte destination tuple repeats across 172 landing-cell indices.
  [57] = { room_and_x = [$08, $10], y_tile = $0E }
  ; World-map landing cell $3A requests direct entry to Landing transition (room $008) at tile
  ; (8,14). This exact three-byte destination tuple repeats across 172 landing-cell indices.
  [58] = { room_and_x = [$08, $10], y_tile = $0E }
  ; World-map landing cell $3B requests direct entry to Landing transition (room $008) at tile
  ; (8,14). This exact three-byte destination tuple repeats across 172 landing-cell indices.
  [59] = { room_and_x = [$08, $10], y_tile = $0E }
  ; World-map landing cell $3C requests direct entry to sewer-1 route, room 0073 (room $073) at tile
  ; (42,60). This exact three-byte destination tuple repeats across 11 landing-cell indices.
  [60] = { room_and_x = [$73, $54], y_tile = $3C }
  ; World-map landing cell $3D requests direct entry to sewer-1 route, room 0073 (room $073) at tile
  ; (42,60). This exact three-byte destination tuple repeats across 11 landing-cell indices.
  [61] = { room_and_x = [$73, $54], y_tile = $3C }
  ; World-map landing cell $3E requests direct entry to sewer-1 route, room 0073 (room $073) at tile
  ; (42,60). This exact three-byte destination tuple repeats across 11 landing-cell indices.
  [62] = { room_and_x = [$73, $54], y_tile = $3C }
  ; World-map landing cell $3F requests direct entry to Landing transition (room $008) at tile
  ; (8,14). This exact three-byte destination tuple repeats across 172 landing-cell indices.
  [63] = { room_and_x = [$08, $10], y_tile = $0E }
  ; World-map landing cell $40 requests direct entry to Landing transition (room $008) at tile
  ; (8,14). This exact three-byte destination tuple repeats across 172 landing-cell indices.
  [64] = { room_and_x = [$08, $10], y_tile = $0E }
  ; World-map landing cell $41 requests direct entry to Landing transition (room $008) at tile
  ; (8,14). This exact three-byte destination tuple repeats across 172 landing-cell indices.
  [65] = { room_and_x = [$08, $10], y_tile = $0E }
  ; World-map landing cell $42 requests direct entry to Landing transition (room $008) at tile
  ; (8,14). This exact three-byte destination tuple repeats across 172 landing-cell indices.
  [66] = { room_and_x = [$08, $10], y_tile = $0E }
  ; World-map landing cell $43 requests direct entry to Landing transition (room $008) at tile
  ; (8,14). This exact three-byte destination tuple repeats across 172 landing-cell indices.
  [67] = { room_and_x = [$08, $10], y_tile = $0E }
  ; World-map landing cell $44 requests direct entry to Landing transition (room $008) at tile
  ; (8,14). This exact three-byte destination tuple repeats across 172 landing-cell indices.
  [68] = { room_and_x = [$08, $10], y_tile = $0E }
  ; World-map landing cell $45 requests direct entry to Landing transition (room $008) at tile
  ; (8,14). This exact three-byte destination tuple repeats across 172 landing-cell indices.
  [69] = { room_and_x = [$08, $10], y_tile = $0E }
  ; World-map landing cell $46 requests direct entry to desert-rescue capture review route, room
  ; 0059 (room $059) at tile (29,66).
  [70] = { room_and_x = [$59, $3A], y_tile = $42 }
  ; World-map landing cell $47 requests direct entry to sage event pre moon palace route, room 0060
  ; (room $060) at tile (24,46).
  [71] = { room_and_x = [$60, $30], y_tile = $2E }
  ; World-map landing cell $48 requests direct entry to Landing transition (room $008) at tile
  ; (8,14). This exact three-byte destination tuple repeats across 172 landing-cell indices.
  [72] = { room_and_x = [$08, $10], y_tile = $0E }
  ; World-map landing cell $49 requests direct entry to returned-salamando route, room 005A (room
  ; $05A) at tile (29,84).
  [73] = { room_and_x = [$5A, $3A], y_tile = $54 }
  ; World-map landing cell $4A requests direct entry to desert-rescue capture review route, room
  ; 0045 (room $045) at tile (23,52).
  [74] = { room_and_x = [$45, $2E], y_tile = $34 }
  ; World-map landing cell $4B requests direct entry to returned-salamando route, room 005E (room
  ; $05E) at tile (23,52).
  [75] = { room_and_x = [$5E, $2E], y_tile = $34 }
  ; World-map landing cell $4C requests direct entry to returned-salamando route, room 005D (room
  ; $05D) at tile (23,52). This exact three-byte destination tuple repeats across 2 landing-cell
  ; indices.
  [76] = { room_and_x = [$5D, $2E], y_tile = $34 }
  ; World-map landing cell $4D requests direct entry to returned-salamando route, room 005D (room
  ; $05D) at tile (23,52). This exact three-byte destination tuple repeats across 2 landing-cell
  ; indices.
  [77] = { room_and_x = [$5D, $2E], y_tile = $34 }
  ; World-map landing cell $4E requests direct entry to magic route, room 005C (room $05C) at tile
  ; (23,52).
  [78] = { room_and_x = [$5C, $2E], y_tile = $34 }
  ; World-map landing cell $4F requests direct entry to magic route, room 005F (room $05F) at tile
  ; (23,52).
  [79] = { room_and_x = [$5F, $2E], y_tile = $34 }
  ; World-map landing cell $50 requests direct entry to Landing transition (room $008) at tile
  ; (8,14). This exact three-byte destination tuple repeats across 172 landing-cell indices.
  [80] = { room_and_x = [$08, $10], y_tile = $0E }
  ; World-map landing cell $51 requests direct entry to Landing transition (room $008) at tile
  ; (8,14). This exact three-byte destination tuple repeats across 172 landing-cell indices.
  [81] = { room_and_x = [$08, $10], y_tile = $0E }
  ; World-map landing cell $52 requests direct entry to Landing transition (room $008) at tile
  ; (8,14). This exact three-byte destination tuple repeats across 172 landing-cell indices.
  [82] = { room_and_x = [$08, $10], y_tile = $0E }
  ; World-map landing cell $53 requests direct entry to Landing transition (room $008) at tile
  ; (8,14). This exact three-byte destination tuple repeats across 172 landing-cell indices.
  [83] = { room_and_x = [$08, $10], y_tile = $0E }
  ; World-map landing cell $54 requests direct entry to sage event pre moon palace route, room 0060
  ; (room $060) at tile (23,64).
  [84] = { room_and_x = [$60, $2E], y_tile = $40 }
  ; World-map landing cell $55 requests direct entry to Landing transition (room $008) at tile
  ; (8,14). This exact three-byte destination tuple repeats across 172 landing-cell indices.
  [85] = { room_and_x = [$08, $10], y_tile = $0E }
  ; World-map landing cell $56 requests direct entry to Landing transition (room $008) at tile
  ; (8,14). This exact three-byte destination tuple repeats across 172 landing-cell indices.
  [86] = { room_and_x = [$08, $10], y_tile = $0E }
  ; World-map landing cell $57 requests direct entry to Landing transition (room $008) at tile
  ; (8,14). This exact three-byte destination tuple repeats across 172 landing-cell indices.
  [87] = { room_and_x = [$08, $10], y_tile = $0E }
  ; World-map landing cell $58 requests direct entry to returned-salamando route, room 0061 (room
  ; $061) at tile (23,52).
  [88] = { room_and_x = [$61, $2E], y_tile = $34 }
  ; World-map landing cell $59 requests direct entry to Landing transition (room $008) at tile
  ; (8,14). This exact three-byte destination tuple repeats across 172 landing-cell indices.
  [89] = { room_and_x = [$08, $10], y_tile = $0E }
  ; World-map landing cell $5A requests direct entry to Landing transition (room $008) at tile
  ; (8,14). This exact three-byte destination tuple repeats across 172 landing-cell indices.
  [90] = { room_and_x = [$08, $10], y_tile = $0E }
  ; World-map landing cell $5B requests direct entry to Landing transition (room $008) at tile
  ; (8,14). This exact three-byte destination tuple repeats across 172 landing-cell indices.
  [91] = { room_and_x = [$08, $10], y_tile = $0E }
  ; World-map landing cell $5C requests direct entry to go-to-desert capture review route, room 0054
  ; (room $054) at tile (23,52).
  [92] = { room_and_x = [$54, $2E], y_tile = $34 }
  ; World-map landing cell $5D requests direct entry to returned-salamando route, room 0046 (room
  ; $046) at tile (23,52).
  [93] = { room_and_x = [$46, $2E], y_tile = $34 }
  ; World-map landing cell $5E requests direct entry to Landing transition (room $008) at tile
  ; (8,14). This exact three-byte destination tuple repeats across 172 landing-cell indices.
  [94] = { room_and_x = [$08, $10], y_tile = $0E }
  ; World-map landing cell $5F requests direct entry to Landing transition (room $008) at tile
  ; (8,14). This exact three-byte destination tuple repeats across 172 landing-cell indices.
  [95] = { room_and_x = [$08, $10], y_tile = $0E }
  ; World-map landing cell $60 requests direct entry to Landing transition (room $008) at tile
  ; (8,14). This exact three-byte destination tuple repeats across 172 landing-cell indices.
  [96] = { room_and_x = [$08, $10], y_tile = $0E }
  ; World-map landing cell $61 requests direct entry to Landing transition (room $008) at tile
  ; (8,14). This exact three-byte destination tuple repeats across 172 landing-cell indices.
  [97] = { room_and_x = [$08, $10], y_tile = $0E }
  ; World-map landing cell $62 requests direct entry to Landing transition (room $008) at tile
  ; (8,14). This exact three-byte destination tuple repeats across 172 landing-cell indices.
  [98] = { room_and_x = [$08, $10], y_tile = $0E }
  ; World-map landing cell $63 requests direct entry to sewer-1 route, room 0073 (room $073) at tile
  ; (42,60). This exact three-byte destination tuple repeats across 11 landing-cell indices.
  [99] = { room_and_x = [$73, $54], y_tile = $3C }
  ; World-map landing cell $64 requests direct entry to Gold City (room $071) at tile (35,88).
  [100] = { room_and_x = [$71, $46], y_tile = $58 }
  ; World-map landing cell $65 requests direct entry to Landing transition (room $008) at tile
  ; (8,14). This exact three-byte destination tuple repeats across 172 landing-cell indices.
  [101] = { room_and_x = [$08, $10], y_tile = $0E }
  ; World-map landing cell $66 requests direct entry to Landing transition (room $008) at tile
  ; (8,14). This exact three-byte destination tuple repeats across 172 landing-cell indices.
  [102] = { room_and_x = [$08, $10], y_tile = $0E }
  ; World-map landing cell $67 requests direct entry to sewer-1 route, room 0073 (room $073) at tile
  ; (42,60). This exact three-byte destination tuple repeats across 11 landing-cell indices.
  [103] = { room_and_x = [$73, $54], y_tile = $3C }
  ; World-map landing cell $68 requests direct entry to Landing transition (room $008) at tile
  ; (8,14). This exact three-byte destination tuple repeats across 172 landing-cell indices.
  [104] = { room_and_x = [$08, $10], y_tile = $0E }
  ; World-map landing cell $69 requests direct entry to Landing transition (room $008) at tile
  ; (8,14). This exact three-byte destination tuple repeats across 172 landing-cell indices.
  [105] = { room_and_x = [$08, $10], y_tile = $0E }
  ; World-map landing cell $6A requests direct entry to Landing transition (room $008) at tile
  ; (8,14). This exact three-byte destination tuple repeats across 172 landing-cell indices.
  [106] = { room_and_x = [$08, $10], y_tile = $0E }
  ; World-map landing cell $6B requests direct entry to Landing transition (room $008) at tile
  ; (8,14). This exact three-byte destination tuple repeats across 172 landing-cell indices.
  [107] = { room_and_x = [$08, $10], y_tile = $0E }
  ; World-map landing cell $6C requests direct entry to Landing transition (room $008) at tile
  ; (8,14). This exact three-byte destination tuple repeats across 172 landing-cell indices.
  [108] = { room_and_x = [$08, $10], y_tile = $0E }
  ; World-map landing cell $6D requests direct entry to Landing transition (room $008) at tile
  ; (8,14). This exact three-byte destination tuple repeats across 172 landing-cell indices.
  [109] = { room_and_x = [$08, $10], y_tile = $0E }
  ; World-map landing cell $6E requests direct entry to Landing transition (room $008) at tile
  ; (8,14). This exact three-byte destination tuple repeats across 172 landing-cell indices.
  [110] = { room_and_x = [$08, $10], y_tile = $0E }
  ; World-map landing cell $6F requests direct entry to Landing transition (room $008) at tile
  ; (8,14). This exact three-byte destination tuple repeats across 172 landing-cell indices.
  [111] = { room_and_x = [$08, $10], y_tile = $0E }
  ; World-map landing cell $70 requests direct entry to sewer-1 route, room 0073 (room $073) at tile
  ; (42,60). This exact three-byte destination tuple repeats across 11 landing-cell indices.
  [112] = { room_and_x = [$73, $54], y_tile = $3C }
  ; World-map landing cell $71 requests direct entry to northtown-1 route, room 0015 (room $015) at
  ; tile (22,122). This exact three-byte destination tuple repeats across 2 landing-cell indices.
  [113] = { room_and_x = [$15, $2C], y_tile = $7A }
  ; World-map landing cell $72 requests direct entry to northtown-1 route, room 0015 (room $015) at
  ; tile (22,122). This exact three-byte destination tuple repeats across 2 landing-cell indices.
  [114] = { room_and_x = [$15, $2C], y_tile = $7A }
  ; World-map landing cell $73 requests direct entry to sewer-1 route, room 0073 (room $073) at tile
  ; (42,60). This exact three-byte destination tuple repeats across 11 landing-cell indices.
  [115] = { room_and_x = [$73, $54], y_tile = $3C }
  ; World-map landing cell $74 requests direct entry to sewer-1 route, room 0073 (room $073) at tile
  ; (42,60). This exact three-byte destination tuple repeats across 11 landing-cell indices.
  [116] = { room_and_x = [$73, $54], y_tile = $3C }
  ; World-map landing cell $75 requests direct entry to sewer-1 route, room 0073 (room $073) at tile
  ; (42,60). This exact three-byte destination tuple repeats across 11 landing-cell indices.
  [117] = { room_and_x = [$73, $54], y_tile = $3C }
  ; World-map landing cell $76 requests direct entry to sewer-1 route, room 0073 (room $073) at tile
  ; (42,60). This exact three-byte destination tuple repeats across 11 landing-cell indices.
  [118] = { room_and_x = [$73, $54], y_tile = $3C }
  ; World-map landing cell $77 requests direct entry to sewer-1 route, room 0073 (room $073) at tile
  ; (42,60). This exact three-byte destination tuple repeats across 11 landing-cell indices.
  [119] = { room_and_x = [$73, $54], y_tile = $3C }
  ; World-map landing cell $78 requests direct entry to Landing transition (room $008) at tile
  ; (8,14). This exact three-byte destination tuple repeats across 172 landing-cell indices.
  [120] = { room_and_x = [$08, $10], y_tile = $0E }
  ; World-map landing cell $79 requests direct entry to empire-1 route, room 0072 (room $072) at
  ; tile (15,72).
  [121] = { room_and_x = [$72, $1E], y_tile = $48 }
  ; World-map landing cell $7A requests direct entry to empire-1 route, room 009B (room $09B) at
  ; tile (10,34).
  [122] = { room_and_x = [$9B, $14], y_tile = $22 }
  ; World-map landing cell $7B requests direct entry to Landing transition (room $008) at tile
  ; (8,14). This exact three-byte destination tuple repeats across 172 landing-cell indices.
  [123] = { room_and_x = [$08, $10], y_tile = $0E }
  ; World-map landing cell $7C requests direct entry to Landing transition (room $008) at tile
  ; (8,14). This exact three-byte destination tuple repeats across 172 landing-cell indices.
  [124] = { room_and_x = [$08, $10], y_tile = $0E }
  ; World-map landing cell $7D requests direct entry to Landing transition (room $008) at tile
  ; (8,14). This exact three-byte destination tuple repeats across 172 landing-cell indices.
  [125] = { room_and_x = [$08, $10], y_tile = $0E }
  ; World-map landing cell $7E requests direct entry to Landing transition (room $008) at tile
  ; (8,14). This exact three-byte destination tuple repeats across 172 landing-cell indices.
  [126] = { room_and_x = [$08, $10], y_tile = $0E }
  ; World-map landing cell $7F requests direct entry to Landing transition (room $008) at tile
  ; (8,14). This exact three-byte destination tuple repeats across 172 landing-cell indices.
  [127] = { room_and_x = [$08, $10], y_tile = $0E }
  ; World-map landing cell $80 requests direct entry to Landing transition (room $008) at tile
  ; (8,14). This exact three-byte destination tuple repeats across 172 landing-cell indices.
  [128] = { room_and_x = [$08, $10], y_tile = $0E }
  ; World-map landing cell $81 requests direct entry to Landing transition (room $008) at tile
  ; (8,14). This exact three-byte destination tuple repeats across 172 landing-cell indices.
  [129] = { room_and_x = [$08, $10], y_tile = $0E }
  ; World-map landing cell $82 requests direct entry to Landing transition (room $008) at tile
  ; (8,14). This exact three-byte destination tuple repeats across 172 landing-cell indices.
  [130] = { room_and_x = [$08, $10], y_tile = $0E }
  ; World-map landing cell $83 requests direct entry to Landing transition (room $008) at tile
  ; (8,14). This exact three-byte destination tuple repeats across 172 landing-cell indices.
  [131] = { room_and_x = [$08, $10], y_tile = $0E }
  ; World-map landing cell $84 requests direct entry to Landing transition (room $008) at tile
  ; (8,14). This exact three-byte destination tuple repeats across 172 landing-cell indices.
  [132] = { room_and_x = [$08, $10], y_tile = $0E }
  ; World-map landing cell $85 requests direct entry to flammie-flying route, room 0016 (room $016)
  ; at tile (25,58).
  [133] = { room_and_x = [$16, $32], y_tile = $3A }
  ; World-map landing cell $86 requests direct entry to Landing transition (room $008) at tile
  ; (8,14). This exact three-byte destination tuple repeats across 172 landing-cell indices.
  [134] = { room_and_x = [$08, $10], y_tile = $0E }
  ; World-map landing cell $87 requests direct entry to Landing transition (room $008) at tile
  ; (8,14). This exact three-byte destination tuple repeats across 172 landing-cell indices.
  [135] = { room_and_x = [$08, $10], y_tile = $0E }
  ; World-map landing cell $88 requests direct entry to Landing transition (room $008) at tile
  ; (8,14). This exact three-byte destination tuple repeats across 172 landing-cell indices.
  [136] = { room_and_x = [$08, $10], y_tile = $0E }
  ; World-map landing cell $89 requests direct entry to Landing transition (room $008) at tile
  ; (8,14). This exact three-byte destination tuple repeats across 172 landing-cell indices.
  [137] = { room_and_x = [$08, $10], y_tile = $0E }
  ; World-map landing cell $8A requests direct entry to Landing transition (room $008) at tile
  ; (8,14). This exact three-byte destination tuple repeats across 172 landing-cell indices.
  [138] = { room_and_x = [$08, $10], y_tile = $0E }
  ; World-map landing cell $8B requests direct entry to Landing transition (room $008) at tile
  ; (8,14). This exact three-byte destination tuple repeats across 172 landing-cell indices.
  [139] = { room_and_x = [$08, $10], y_tile = $0E }
  ; World-map landing cell $8C requests direct entry to Landing transition (room $008) at tile
  ; (8,14). This exact three-byte destination tuple repeats across 172 landing-cell indices.
  [140] = { room_and_x = [$08, $10], y_tile = $0E }
  ; World-map landing cell $8D requests direct entry to Landing transition (room $008) at tile
  ; (8,14). This exact three-byte destination tuple repeats across 172 landing-cell indices.
  [141] = { room_and_x = [$08, $10], y_tile = $0E }
  ; World-map landing cell $8E requests direct entry to Landing transition (room $008) at tile
  ; (8,14). This exact three-byte destination tuple repeats across 172 landing-cell indices.
  [142] = { room_and_x = [$08, $10], y_tile = $0E }
  ; World-map landing cell $8F requests direct entry to Landing transition (room $008) at tile
  ; (8,14). This exact three-byte destination tuple repeats across 172 landing-cell indices.
  [143] = { room_and_x = [$08, $10], y_tile = $0E }
  ; World-map landing cell $90 requests direct entry to Landing transition (room $008) at tile
  ; (8,14). This exact three-byte destination tuple repeats across 172 landing-cell indices.
  [144] = { room_and_x = [$08, $10], y_tile = $0E }
  ; World-map landing cell $91 requests direct entry to Landing transition (room $008) at tile
  ; (8,14). This exact three-byte destination tuple repeats across 172 landing-cell indices.
  [145] = { room_and_x = [$08, $10], y_tile = $0E }
  ; World-map landing cell $92 requests direct entry to matango-cave-entry. Scene research route,
  ; room 00E0 (room $0E0) at tile (16,71).
  [146] = { room_and_x = [$E0, $20], y_tile = $47 }
  ; World-map landing cell $93 requests direct entry to go-to-desert capture review route, room 009E
  ; (room $09E) at tile (10,34).
  [147] = { room_and_x = [$9E, $14], y_tile = $22 }
  ; World-map landing cell $94 requests direct entry to Landing transition (room $008) at tile
  ; (8,14). This exact three-byte destination tuple repeats across 172 landing-cell indices.
  [148] = { room_and_x = [$08, $10], y_tile = $0E }
  ; World-map landing cell $95 requests direct entry to matango-path. Scene research route, room
  ; 0027 (room $027) at tile (29,38). This exact three-byte destination tuple repeats across 3
  ; landing-cell indices.
  [149] = { room_and_x = [$27, $3A], y_tile = $26 }
  ; World-map landing cell $96 requests direct entry to matango-path. Scene research route, room
  ; 0027 (room $027) at tile (29,38). This exact three-byte destination tuple repeats across 3
  ; landing-cell indices.
  [150] = { room_and_x = [$27, $3A], y_tile = $26 }
  ; World-map landing cell $97 requests direct entry to matango-path. Scene research route, room
  ; 0027 (room $027) at tile (29,38). This exact three-byte destination tuple repeats across 3
  ; landing-cell indices.
  [151] = { room_and_x = [$27, $3A], y_tile = $26 }
  ; World-map landing cell $98 requests direct entry to mandala route, room 003F (room $03F) at tile
  ; (23,52).
  [152] = { room_and_x = [$3F, $2E], y_tile = $34 }
  ; World-map landing cell $99 requests direct entry to Landing transition (room $008) at tile
  ; (8,14). This exact three-byte destination tuple repeats across 172 landing-cell indices.
  [153] = { room_and_x = [$08, $10], y_tile = $0E }
  ; World-map landing cell $9A requests direct entry to Landing transition (room $008) at tile
  ; (8,14). This exact three-byte destination tuple repeats across 172 landing-cell indices.
  [154] = { room_and_x = [$08, $10], y_tile = $0E }
  ; World-map landing cell $9B requests direct entry to Sprite Village (room $038) at tile (25,70).
  [155] = { room_and_x = [$38, $32], y_tile = $46 }
  ; World-map landing cell $9C requests direct entry to mandala-3 route, room 003D (room $03D) at
  ; tile (33,36).
  [156] = { room_and_x = [$3D, $42], y_tile = $24 }
  ; World-map landing cell $9D requests direct entry to mandala-4 route, room 003E (room $03E) at
  ; tile (39,66).
  [157] = { room_and_x = [$3E, $4E], y_tile = $42 }
  ; World-map landing cell $9E requests direct entry to Landing transition (room $008) at tile
  ; (8,14). This exact three-byte destination tuple repeats across 172 landing-cell indices.
  [158] = { room_and_x = [$08, $10], y_tile = $0E }
  ; World-map landing cell $9F requests direct entry to Castle approach (room $0C4) at tile (24,90).
  [159] = { room_and_x = [$C4, $30], y_tile = $5A }
  ; World-map landing cell $A0 requests direct entry to Landing transition (room $008) at tile
  ; (8,14). This exact three-byte destination tuple repeats across 172 landing-cell indices.
  [160] = { room_and_x = [$08, $10], y_tile = $0E }
  ; World-map landing cell $A1 requests direct entry to Landing transition (room $008) at tile
  ; (8,14). This exact three-byte destination tuple repeats across 172 landing-cell indices.
  [161] = { room_and_x = [$08, $10], y_tile = $0E }
  ; World-map landing cell $A2 requests direct entry to Landing transition (room $008) at tile
  ; (8,14). This exact three-byte destination tuple repeats across 172 landing-cell indices.
  [162] = { room_and_x = [$08, $10], y_tile = $0E }
  ; World-map landing cell $A3 requests direct entry to Landing transition (room $008) at tile
  ; (8,14). This exact three-byte destination tuple repeats across 172 landing-cell indices.
  [163] = { room_and_x = [$08, $10], y_tile = $0E }
  ; World-map landing cell $A4 requests direct entry to Upper Lands landing and Moogle camp (room
  ; $037) at tile (28,62).
  [164] = { room_and_x = [$37, $38], y_tile = $3E }
  ; World-map landing cell $A5 requests direct entry to Upper Lands autumn (room $036) at tile
  ; (32,64).
  [165] = { room_and_x = [$36, $40], y_tile = $40 }
  ; World-map landing cell $A6 requests direct entry to Landing transition (room $008) at tile
  ; (8,14). This exact three-byte destination tuple repeats across 172 landing-cell indices.
  [166] = { room_and_x = [$08, $10], y_tile = $0E }
  ; World-map landing cell $A7 requests direct entry to Landing transition (room $008) at tile
  ; (8,14). This exact three-byte destination tuple repeats across 172 landing-cell indices.
  [167] = { room_and_x = [$08, $10], y_tile = $0E }
  ; World-map landing cell $A8 requests direct entry to Upper Lands spring (room $034) at tile
  ; (32,64).
  [168] = { room_and_x = [$34, $40], y_tile = $40 }
  ; World-map landing cell $A9 requests direct entry to Landing transition (room $008) at tile
  ; (8,14). This exact three-byte destination tuple repeats across 172 landing-cell indices.
  [169] = { room_and_x = [$08, $10], y_tile = $0E }
  ; World-map landing cell $AA requests direct entry to Upper Lands cannon clearing (room $039) at
  ; tile (10,34).
  [170] = { room_and_x = [$39, $14], y_tile = $22 }
  ; World-map landing cell $AB requests direct entry to Landing transition (room $008) at tile
  ; (8,14). This exact three-byte destination tuple repeats across 172 landing-cell indices.
  [171] = { room_and_x = [$08, $10], y_tile = $0E }
  ; World-map landing cell $AC requests direct entry to Water Palace cannon clearing (room $013) at
  ; tile (22,54).
  [172] = { room_and_x = [$13, $2C], y_tile = $36 }
  ; World-map landing cell $AD requests direct entry to Potos village (room $083) at tile (33,78).
  [173] = { room_and_x = [$83, $42], y_tile = $4E }
  ; World-map landing cell $AE requests direct entry to Landing transition (room $008) at tile
  ; (8,14). This exact three-byte destination tuple repeats across 172 landing-cell indices.
  [174] = { room_and_x = [$08, $10], y_tile = $0E }
  ; World-map landing cell $AF requests direct entry to Landing transition (room $008) at tile
  ; (8,14). This exact three-byte destination tuple repeats across 172 landing-cell indices.
  [175] = { room_and_x = [$08, $10], y_tile = $0E }
  ; World-map landing cell $B0 requests direct entry to Landing transition (room $008) at tile
  ; (8,14). This exact three-byte destination tuple repeats across 172 landing-cell indices.
  [176] = { room_and_x = [$08, $10], y_tile = $0E }
  ; World-map landing cell $B1 requests direct entry to Landing transition (room $008) at tile
  ; (8,14). This exact three-byte destination tuple repeats across 172 landing-cell indices.
  [177] = { room_and_x = [$08, $10], y_tile = $0E }
  ; World-map landing cell $B2 requests direct entry to Landing transition (room $008) at tile
  ; (8,14). This exact three-byte destination tuple repeats across 172 landing-cell indices.
  [178] = { room_and_x = [$08, $10], y_tile = $0E }
  ; World-map landing cell $B3 requests direct entry to Landing transition (room $008) at tile
  ; (8,14). This exact three-byte destination tuple repeats across 172 landing-cell indices.
  [179] = { room_and_x = [$08, $10], y_tile = $0E }
  ; World-map landing cell $B4 requests direct entry to Landing transition (room $008) at tile
  ; (8,14). This exact three-byte destination tuple repeats across 172 landing-cell indices.
  [180] = { room_and_x = [$08, $10], y_tile = $0E }
  ; World-map landing cell $B5 requests direct entry to Landing transition (room $008) at tile
  ; (8,14). This exact three-byte destination tuple repeats across 172 landing-cell indices.
  [181] = { room_and_x = [$08, $10], y_tile = $0E }
  ; World-map landing cell $B6 requests direct entry to Landing transition (room $008) at tile
  ; (8,14). This exact three-byte destination tuple repeats across 172 landing-cell indices.
  [182] = { room_and_x = [$08, $10], y_tile = $0E }
  ; World-map landing cell $B7 requests direct entry to Landing transition (room $008) at tile
  ; (8,14). This exact three-byte destination tuple repeats across 172 landing-cell indices.
  [183] = { room_and_x = [$08, $10], y_tile = $0E }
  ; World-map landing cell $B8 requests direct entry to Landing transition (room $008) at tile
  ; (8,14). This exact three-byte destination tuple repeats across 172 landing-cell indices.
  [184] = { room_and_x = [$08, $10], y_tile = $0E }
  ; World-map landing cell $B9 requests direct entry to Landing transition (room $008) at tile
  ; (8,14). This exact three-byte destination tuple repeats across 172 landing-cell indices.
  [185] = { room_and_x = [$08, $10], y_tile = $0E }
  ; World-map landing cell $BA requests direct entry to Landing transition (room $008) at tile
  ; (8,14). This exact three-byte destination tuple repeats across 172 landing-cell indices.
  [186] = { room_and_x = [$08, $10], y_tile = $0E }
  ; World-map landing cell $BB requests direct entry to Landing transition (room $008) at tile
  ; (8,14). This exact three-byte destination tuple repeats across 172 landing-cell indices.
  [187] = { room_and_x = [$08, $10], y_tile = $0E }
  ; World-map landing cell $BC requests direct entry to Landing transition (room $008) at tile
  ; (8,14). This exact three-byte destination tuple repeats across 172 landing-cell indices.
  [188] = { room_and_x = [$08, $10], y_tile = $0E }
  ; World-map landing cell $BD requests direct entry to Landing transition (room $008) at tile
  ; (8,14). This exact three-byte destination tuple repeats across 172 landing-cell indices.
  [189] = { room_and_x = [$08, $10], y_tile = $0E }
  ; World-map landing cell $BE requests direct entry to Landing transition (room $008) at tile
  ; (8,14). This exact three-byte destination tuple repeats across 172 landing-cell indices.
  [190] = { room_and_x = [$08, $10], y_tile = $0E }
  ; World-map landing cell $BF requests direct entry to Landing transition (room $008) at tile
  ; (8,14). This exact three-byte destination tuple repeats across 172 landing-cell indices.
  [191] = { room_and_x = [$08, $10], y_tile = $0E }
  ; World-map landing cell $C0 requests direct entry to sage event tasnica route, room 0018 (room
  ; $018) at tile (10,68). This exact three-byte destination tuple repeats across 3 landing-cell
  ; indices.
  [192] = { room_and_x = [$18, $14], y_tile = $44 }
  ; World-map landing cell $C1 requests direct entry to sage event tasnica route, room 0018 (room
  ; $018) at tile (10,68). This exact three-byte destination tuple repeats across 3 landing-cell
  ; indices.
  [193] = { room_and_x = [$18, $14], y_tile = $44 }
  ; World-map landing cell $C2 requests direct entry to sage event tasnica route, room 0018 (room
  ; $018) at tile (10,68). This exact three-byte destination tuple repeats across 3 landing-cell
  ; indices.
  [194] = { room_and_x = [$18, $14], y_tile = $44 }
  ; World-map landing cell $C3 requests direct entry to Landing transition (room $008) at tile
  ; (8,14). This exact three-byte destination tuple repeats across 172 landing-cell indices.
  [195] = { room_and_x = [$08, $10], y_tile = $0E }
  ; World-map landing cell $C4 requests direct entry to Landing transition (room $008) at tile
  ; (8,14). This exact three-byte destination tuple repeats across 172 landing-cell indices.
  [196] = { room_and_x = [$08, $10], y_tile = $0E }
  ; World-map landing cell $C5 requests direct entry to Landing transition (room $008) at tile
  ; (8,14). This exact three-byte destination tuple repeats across 172 landing-cell indices.
  [197] = { room_and_x = [$08, $10], y_tile = $0E }
  ; World-map landing cell $C6 requests direct entry to Landing transition (room $008) at tile
  ; (8,14). This exact three-byte destination tuple repeats across 172 landing-cell indices.
  [198] = { room_and_x = [$08, $10], y_tile = $0E }
  ; World-map landing cell $C7 requests direct entry to Landing transition (room $008) at tile
  ; (8,14). This exact three-byte destination tuple repeats across 172 landing-cell indices.
  [199] = { room_and_x = [$08, $10], y_tile = $0E }
  ; World-map landing cell $C8 requests direct entry to Landing transition (room $008) at tile
  ; (8,14). This exact three-byte destination tuple repeats across 172 landing-cell indices.
  [200] = { room_and_x = [$08, $10], y_tile = $0E }
  ; World-map landing cell $C9 requests direct entry to Landing transition (room $008) at tile
  ; (8,14). This exact three-byte destination tuple repeats across 172 landing-cell indices.
  [201] = { room_and_x = [$08, $10], y_tile = $0E }
  ; World-map landing cell $CA requests direct entry to Landing transition (room $008) at tile
  ; (8,14). This exact three-byte destination tuple repeats across 172 landing-cell indices.
  [202] = { room_and_x = [$08, $10], y_tile = $0E }
  ; World-map landing cell $CB requests direct entry to Landing transition (room $008) at tile
  ; (8,14). This exact three-byte destination tuple repeats across 172 landing-cell indices.
  [203] = { room_and_x = [$08, $10], y_tile = $0E }
  ; World-map landing cell $CC requests direct entry to Landing transition (room $008) at tile
  ; (8,14). This exact three-byte destination tuple repeats across 172 landing-cell indices.
  [204] = { room_and_x = [$08, $10], y_tile = $0E }
  ; World-map landing cell $CD requests direct entry to Landing transition (room $008) at tile
  ; (8,14). This exact three-byte destination tuple repeats across 172 landing-cell indices.
  [205] = { room_and_x = [$08, $10], y_tile = $0E }
  ; World-map landing cell $CE requests direct entry to Landing transition (room $008) at tile
  ; (8,14). This exact three-byte destination tuple repeats across 172 landing-cell indices.
  [206] = { room_and_x = [$08, $10], y_tile = $0E }
  ; World-map landing cell $CF requests direct entry to Landing transition (room $008) at tile
  ; (8,14). This exact three-byte destination tuple repeats across 172 landing-cell indices.
  [207] = { room_and_x = [$08, $10], y_tile = $0E }
  ; World-map landing cell $D0 requests direct entry to Landing transition (room $008) at tile
  ; (8,14). This exact three-byte destination tuple repeats across 172 landing-cell indices.
  [208] = { room_and_x = [$08, $10], y_tile = $0E }
  ; World-map landing cell $D1 requests direct entry to Landing transition (room $008) at tile
  ; (8,14). This exact three-byte destination tuple repeats across 172 landing-cell indices.
  [209] = { room_and_x = [$08, $10], y_tile = $0E }
  ; World-map landing cell $D2 requests direct entry to Landing transition (room $008) at tile
  ; (8,14). This exact three-byte destination tuple repeats across 172 landing-cell indices.
  [210] = { room_and_x = [$08, $10], y_tile = $0E }
  ; World-map landing cell $D3 requests direct entry to Flower clearing (room $01B) at tile (16,80).
  [211] = { room_and_x = [$1B, $20], y_tile = $50 }
  ; World-map landing cell $D4 requests direct entry to Landing transition (room $008) at tile
  ; (8,14). This exact three-byte destination tuple repeats across 172 landing-cell indices.
  [212] = { room_and_x = [$08, $10], y_tile = $0E }
  ; World-map landing cell $D5 requests direct entry to Landing transition (room $008) at tile
  ; (8,14). This exact three-byte destination tuple repeats across 172 landing-cell indices.
  [213] = { room_and_x = [$08, $10], y_tile = $0E }
  ; World-map landing cell $D6 requests direct entry to Landing transition (room $008) at tile
  ; (8,14). This exact three-byte destination tuple repeats across 172 landing-cell indices.
  [214] = { room_and_x = [$08, $10], y_tile = $0E }
  ; World-map landing cell $D7 requests direct entry to Kippo Village (room $0A8) at tile (15,76).
  [215] = { room_and_x = [$A8, $1E], y_tile = $4C }
  ; World-map landing cell $D8 requests direct entry to Landing transition (room $008) at tile
  ; (8,14). This exact three-byte destination tuple repeats across 172 landing-cell indices.
  [216] = { room_and_x = [$08, $10], y_tile = $0E }
  ; World-map landing cell $D9 requests direct entry to Landing transition (room $008) at tile
  ; (8,14). This exact three-byte destination tuple repeats across 172 landing-cell indices.
  [217] = { room_and_x = [$08, $10], y_tile = $0E }
  ; World-map landing cell $DA requests direct entry to Landing transition (room $008) at tile
  ; (8,14). This exact three-byte destination tuple repeats across 172 landing-cell indices.
  [218] = { room_and_x = [$08, $10], y_tile = $0E }
  ; World-map landing cell $DB requests direct entry to Landing transition (room $008) at tile
  ; (8,14). This exact three-byte destination tuple repeats across 172 landing-cell indices.
  [219] = { room_and_x = [$08, $10], y_tile = $0E }
  ; World-map landing cell $DC requests direct entry to Landing transition (room $008) at tile
  ; (8,14). This exact three-byte destination tuple repeats across 172 landing-cell indices.
  [220] = { room_and_x = [$08, $10], y_tile = $0E }
  ; World-map landing cell $DD requests direct entry to Landing transition (room $008) at tile
  ; (8,14). This exact three-byte destination tuple repeats across 172 landing-cell indices.
  [221] = { room_and_x = [$08, $10], y_tile = $0E }
  ; World-map landing cell $DE requests direct entry to Landing transition (room $008) at tile
  ; (8,14). This exact three-byte destination tuple repeats across 172 landing-cell indices.
  [222] = { room_and_x = [$08, $10], y_tile = $0E }
  ; World-map landing cell $DF requests direct entry to Landing transition (room $008) at tile
  ; (8,14). This exact three-byte destination tuple repeats across 172 landing-cell indices.
  [223] = { room_and_x = [$08, $10], y_tile = $0E }
  ; World-map landing cell $E0 requests direct entry to Gaia Navel exterior (room $019) at tile
  ; (40,106).
  [224] = { room_and_x = [$19, $50], y_tile = $6A }
  ; World-map landing cell $E1 requests direct entry to Potos south route (room $010) at tile
  ; (25,184).
  [225] = { room_and_x = [$10, $32], y_tile = $B8 }
  ; World-map landing cell $E2 requests direct entry to Landing transition (room $008) at tile
  ; (8,14). This exact three-byte destination tuple repeats across 172 landing-cell indices.
  [226] = { room_and_x = [$08, $10], y_tile = $0E }
  ; World-map landing cell $E3 requests direct entry to Landing transition (room $008) at tile
  ; (8,14). This exact three-byte destination tuple repeats across 172 landing-cell indices.
  [227] = { room_and_x = [$08, $10], y_tile = $0E }
  ; World-map landing cell $E4 requests direct entry to Pandora-Gaia Navel route (room $017) at tile
  ; (33,124).
  [228] = { room_and_x = [$17, $42], y_tile = $7C }
  ; World-map landing cell $E5 requests direct entry to Pandora town (room $090) at tile (20,92).
  [229] = { room_and_x = [$90, $28], y_tile = $5C }
  ; World-map landing cell $E6 requests direct entry to Landing transition (room $008) at tile
  ; (8,14). This exact three-byte destination tuple repeats across 172 landing-cell indices.
  [230] = { room_and_x = [$08, $10], y_tile = $0E }
  ; World-map landing cell $E7 requests direct entry to Landing transition (room $008) at tile
  ; (8,14). This exact three-byte destination tuple repeats across 172 landing-cell indices.
  [231] = { room_and_x = [$08, $10], y_tile = $0E }
  ; World-map landing cell $E8 requests direct entry to Landing transition (room $008) at tile
  ; (8,14). This exact three-byte destination tuple repeats across 172 landing-cell indices.
  [232] = { room_and_x = [$08, $10], y_tile = $0E }
  ; World-map landing cell $E9 requests direct entry to Landing transition (room $008) at tile
  ; (8,14). This exact three-byte destination tuple repeats across 172 landing-cell indices.
  [233] = { room_and_x = [$08, $10], y_tile = $0E }
  ; World-map landing cell $EA requests direct entry to Landing transition (room $008) at tile
  ; (8,14). This exact three-byte destination tuple repeats across 172 landing-cell indices.
  [234] = { room_and_x = [$08, $10], y_tile = $0E }
  ; World-map landing cell $EB requests direct entry to Landing transition (room $008) at tile
  ; (8,14). This exact three-byte destination tuple repeats across 172 landing-cell indices.
  [235] = { room_and_x = [$08, $10], y_tile = $0E }
  ; World-map landing cell $EC requests direct entry to Landing transition (room $008) at tile
  ; (8,14). This exact three-byte destination tuple repeats across 172 landing-cell indices.
  [236] = { room_and_x = [$08, $10], y_tile = $0E }
  ; World-map landing cell $ED requests direct entry to light house route, room 0070 (room $070) at
  ; tile (15,40).
  [237] = { room_and_x = [$70, $1E], y_tile = $28 }
  ; World-map landing cell $EE requests direct entry to Landing transition (room $008) at tile
  ; (8,14). This exact three-byte destination tuple repeats across 172 landing-cell indices.
  [238] = { room_and_x = [$08, $10], y_tile = $0E }
  ; World-map landing cell $EF requests direct entry to Landing transition (room $008) at tile
  ; (8,14). This exact three-byte destination tuple repeats across 172 landing-cell indices.
  [239] = { room_and_x = [$08, $10], y_tile = $0E }
  ; World-map landing cell $F0 requests direct entry to Lost Continent exterior (room $0C3) at tile
  ; (32,96). This exact three-byte destination tuple repeats across 9 landing-cell indices.
  [240] = { room_and_x = [$C3, $40], y_tile = $60 }
  ; World-map landing cell $F1 requests direct entry to Lost Continent exterior (room $0C3) at tile
  ; (32,96). This exact three-byte destination tuple repeats across 9 landing-cell indices.
  [241] = { room_and_x = [$C3, $40], y_tile = $60 }
  ; World-map landing cell $F2 requests direct entry to Lost Continent exterior (room $0C3) at tile
  ; (32,96). This exact three-byte destination tuple repeats across 9 landing-cell indices.
  [242] = { room_and_x = [$C3, $40], y_tile = $60 }
  ; World-map landing cell $F3 requests direct entry to Landing transition (room $008) at tile
  ; (8,14). This exact three-byte destination tuple repeats across 172 landing-cell indices.
  [243] = { room_and_x = [$08, $10], y_tile = $0E }
  ; World-map landing cell $F4 requests direct entry to Lost Continent exterior (room $0C3) at tile
  ; (32,96). This exact three-byte destination tuple repeats across 9 landing-cell indices.
  [244] = { room_and_x = [$C3, $40], y_tile = $60 }
  ; World-map landing cell $F5 requests direct entry to Lost Continent exterior (room $0C3) at tile
  ; (32,96). This exact three-byte destination tuple repeats across 9 landing-cell indices.
  [245] = { room_and_x = [$C3, $40], y_tile = $60 }
  ; World-map landing cell $F6 requests direct entry to Lost Continent exterior (room $0C3) at tile
  ; (32,96). This exact three-byte destination tuple repeats across 9 landing-cell indices.
  [246] = { room_and_x = [$C3, $40], y_tile = $60 }
  ; World-map landing cell $F7 requests direct entry to Landing transition (room $008) at tile
  ; (8,14). This exact three-byte destination tuple repeats across 172 landing-cell indices.
  [247] = { room_and_x = [$08, $10], y_tile = $0E }
  ; World-map landing cell $F8 requests direct entry to Lost Continent exterior (room $0C3) at tile
  ; (32,96). This exact three-byte destination tuple repeats across 9 landing-cell indices.
  [248] = { room_and_x = [$C3, $40], y_tile = $60 }
  ; World-map landing cell $F9 requests direct entry to Lost Continent exterior (room $0C3) at tile
  ; (32,96). This exact three-byte destination tuple repeats across 9 landing-cell indices.
  [249] = { room_and_x = [$C3, $40], y_tile = $60 }
  ; World-map landing cell $FA requests direct entry to Lost Continent exterior (room $0C3) at tile
  ; (32,96). This exact three-byte destination tuple repeats across 9 landing-cell indices.
  [250] = { room_and_x = [$C3, $40], y_tile = $60 }
  ; World-map landing cell $FB requests direct entry to Landing transition (room $008) at tile
  ; (8,14). This exact three-byte destination tuple repeats across 172 landing-cell indices.
  [251] = { room_and_x = [$08, $10], y_tile = $0E }
  ; World-map landing cell $FC requests direct entry to Landing transition (room $008) at tile
  ; (8,14). This exact three-byte destination tuple repeats across 172 landing-cell indices.
  [252] = { room_and_x = [$08, $10], y_tile = $0E }
  ; World-map landing cell $FD requests direct entry to Landing transition (room $008) at tile
  ; (8,14). This exact three-byte destination tuple repeats across 172 landing-cell indices.
  [253] = { room_and_x = [$08, $10], y_tile = $0E }
  ; World-map landing cell $FE requests direct entry to Landing transition (room $008) at tile
  ; (8,14). This exact three-byte destination tuple repeats across 172 landing-cell indices.
  [254] = { room_and_x = [$08, $10], y_tile = $0E }
  ; World-map landing cell $FF requests direct entry to Mana Fortress exterior landing (room $0FF)
  ; at tile (45,108).
  [255] = { room_and_x = [$FF, $5A], y_tile = $6C }
endDataStructs

dataStructs SpecialTravelDepartures
  ; Stage world departure at ($0080,$0080) from selector $00.
  [0] = { x = $08, y = $08 }
  ; Stage world departure at ($0180,$0080) from selector $01.
  [1] = { x = $18, y = $08 }
  ; Stage world departure at ($0280,$0080) from selector $02.
  [2] = { x = $28, y = $08 }
  ; Stage world departure at ($0380,$0080) from selector $03.
  [3] = { x = $38, y = $08 }
  ; Stage world departure at ($0080,$0180) from selector $04.
  [4] = { x = $08, y = $18 }
  ; Stage world departure at ($0180,$0180) from selector $05.
  [5] = { x = $18, y = $18 }
  ; Stage world departure at ($0280,$0180) from selector $06.
  [6] = { x = $28, y = $18 }
  ; Stage world departure at ($0380,$0180) from selector $07.
  [7] = { x = $38, y = $18 }
  ; Stage world departure at ($0080,$0280) from selector $08.
  [8] = { x = $08, y = $28 }
  ; Stage world departure at ($0180,$0280) from selector $09.
  [9] = { x = $18, y = $28 }
  ; Stage world departure at ($0280,$0280) from selector $0A.
  [10] = { x = $28, y = $28 }
  ; Stage world departure at ($0380,$0280) from selector $0B.
  [11] = { x = $38, y = $28 }
  ; Stage world departure at ($0080,$0380) from selector $0C.
  [12] = { x = $08, y = $38 }
  ; Stage world departure at ($0180,$0380) from selector $0D.
  [13] = { x = $18, y = $38 }
  ; Stage world departure at ($0280,$0380) from selector $0E.
  [14] = { x = $28, y = $38 }
  ; Stage world departure at ($0380,$0380) from selector $0F.
  [15] = { x = $38, y = $38 }
  ; Stage world departure at ($0980,$0C80) from selector $10.
  [16] = { x = $98, y = $C8 }
  ; Stage world departure at ($0040,$0040) from selector $11. This point is shared by 4 selectors.
  [17] = { x = $04, y = $04 }
  ; Stage world departure at ($00C0,$0040) from selector $12. This point is shared by 5 selectors.
  [18] = { x = $0C, y = $04 }
  ; Stage world departure at ($0850,$0B80) from selector $13.
  [19] = { x = $85, y = $B8 }
  ; Stage world departure at ($01C0,$0040) from selector $14. This point is shared by 6 selectors.
  [20] = { x = $1C, y = $04 }
  ; Stage world departure at ($0D40,$0420) from selector $15.
  [21] = { x = $D4, y = $42 }
  ; Stage world departure at ($0180,$0980) from selector $16.
  [22] = { x = $18, y = $98 }
  ; Stage world departure at ($0880,$0D30) from selector $17.
  [23] = { x = $88, y = $D3 }
  ; Stage world departure at ($0170,$0CB0) from selector $18.
  [24] = { x = $17, y = $CB }
  ; Stage world departure at ($0860,$0CB0) from selector $19.
  [25] = { x = $86, y = $CB }
  ; Stage world departure at ($0170,$0C90) from selector $1A.
  [26] = { x = $17, y = $C9 }
  ; Stage world departure at ($07F0,$0C10) from selector $1B.
  [27] = { x = $7F, y = $C1 }
  ; Stage world departure at ($07D0,$0B80) from selector $1C. This point is shared by 5 selectors.
  [28] = { x = $7D, y = $B8 }
  ; Stage world departure at ($07D0,$0B80) from selector $1D. This point is shared by 5 selectors.
  [29] = { x = $7D, y = $B8 }
  ; Stage world departure at ($07D0,$0B80) from selector $1E. This point is shared by 5 selectors.
  [30] = { x = $7D, y = $B8 }
  ; Stage world departure at ($07D0,$0B80) from selector $1F. This point is shared by 5 selectors.
  [31] = { x = $7D, y = $B8 }
  ; Stage world departure at ($0040,$0040) from selector $20. This point is shared by 4 selectors.
  [32] = { x = $04, y = $04 }
  ; Stage world departure at ($0390,$05E0) from selector $21.
  [33] = { x = $39, y = $5E }
  ; Stage world departure at ($0380,$0590) from selector $22. This point is shared by 3 selectors.
  [34] = { x = $38, y = $59 }
  ; Stage world departure at ($0380,$0590) from selector $23. This point is shared by 3 selectors.
  [35] = { x = $38, y = $59 }
  ; Stage world departure at ($0040,$00C0) from selector $24. This point is shared by 5 selectors.
  [36] = { x = $04, y = $0C }
  ; Stage world departure at ($00C0,$00C0) from selector $25. This point is shared by 8 selectors.
  [37] = { x = $0C, y = $0C }
  ; Stage world departure at ($0140,$00C0) from selector $26. This point is shared by 8 selectors.
  [38] = { x = $14, y = $0C }
  ; Stage world departure at ($0780,$0980) from selector $27. This point is shared by 3 selectors.
  [39] = { x = $78, y = $98 }
  ; Stage world departure at ($0780,$0980) from selector $28. This point is shared by 3 selectors.
  [40] = { x = $78, y = $98 }
  ; Stage world departure at ($0780,$0980) from selector $29. This point is shared by 3 selectors.
  [41] = { x = $78, y = $98 }
  ; Stage world departure at ($0140,$0140) from selector $2A. This point is shared by 8 selectors.
  [42] = { x = $14, y = $14 }
  ; Stage world departure at ($01C0,$0140) from selector $2B. This point is shared by 7 selectors.
  [43] = { x = $1C, y = $14 }
  ; Stage world departure at ($0040,$01C0) from selector $2C. This point is shared by 6 selectors.
  [44] = { x = $04, y = $1C }
  ; Stage world departure at ($00C0,$01C0) from selector $2D. This point is shared by 6 selectors.
  [45] = { x = $0C, y = $1C }
  ; Stage world departure at ($0140,$01C0) from selector $2E. This point is shared by 7 selectors.
  [46] = { x = $14, y = $1C }
  ; Stage world departure at ($0770,$0A30) from selector $2F.
  [47] = { x = $77, y = $A3 }
  ; Stage world departure at ($0380,$0590) from selector $30. This point is shared by 3 selectors.
  [48] = { x = $38, y = $59 }
  ; Stage world departure at ($0870,$08F0) from selector $31.
  [49] = { x = $87, y = $8F }
  ; Stage world departure at ($0140,$0040) from selector $32. This point is shared by 6 selectors.
  [50] = { x = $14, y = $04 }
  ; Stage world departure at ($0680,$0890) from selector $33.
  [51] = { x = $68, y = $89 }
  ; Stage world departure at ($0880,$0A80) from selector $34.
  [52] = { x = $88, y = $A8 }
  ; Stage world departure at ($0980,$0A80) from selector $35.
  [53] = { x = $98, y = $A8 }
  ; Stage world departure at ($0980,$0980) from selector $36.
  [54] = { x = $98, y = $98 }
  ; Stage world departure at ($0880,$0980) from selector $37.
  [55] = { x = $88, y = $98 }
  ; Stage world departure at ($0770,$0A80) from selector $38.
  [56] = { x = $77, y = $A8 }
  ; Stage world departure at ($07A0,$08B0) from selector $39.
  [57] = { x = $7A, y = $8B }
  ; Stage world departure at ($0880,$09C0) from selector $3A. This point is shared by 2 selectors.
  [58] = { x = $88, y = $9C }
  ; Stage world departure at ($0880,$09C0) from selector $3B. This point is shared by 2 selectors.
  [59] = { x = $88, y = $9C }
  ; Stage world departure at ($0770,$0A50) from selector $3C.
  [60] = { x = $77, y = $A5 }
  ; Stage world departure at ($04E0,$0B30) from selector $3D. This point is shared by 2 selectors.
  [61] = { x = $4E, y = $B3 }
  ; Stage world departure at ($04E0,$0B30) from selector $3E. This point is shared by 2 selectors.
  [62] = { x = $4E, y = $B3 }
  ; Stage world departure at ($0490,$0A80) from selector $3F. This point is shared by 4 selectors.
  [63] = { x = $49, y = $A8 }
  ; Stage world departure at ($0470,$0A50) from selector $40. This point is shared by 3 selectors.
  [64] = { x = $47, y = $A5 }
  ; Stage world departure at ($0470,$0A50) from selector $41. This point is shared by 3 selectors.
  [65] = { x = $47, y = $A5 }
  ; Stage world departure at ($0470,$0A50) from selector $42. This point is shared by 3 selectors.
  [66] = { x = $47, y = $A5 }
  ; Stage world departure at ($0300,$06D0) from selector $43. This point is shared by 4 selectors.
  [67] = { x = $30, y = $6D }
  ; Stage world departure at ($0300,$06D0) from selector $44. This point is shared by 4 selectors.
  [68] = { x = $30, y = $6D }
  ; Stage world departure at ($0300,$06D0) from selector $45. This point is shared by 4 selectors.
  [69] = { x = $30, y = $6D }
  ; Stage world departure at ($0300,$06D0) from selector $46. This point is shared by 4 selectors.
  [70] = { x = $30, y = $6D }
  ; Stage world departure at ($01C0,$00C0) from selector $47. This point is shared by 8 selectors.
  [71] = { x = $1C, y = $0C }
  ; Stage world departure at ($0040,$0140) from selector $48. This point is shared by 6 selectors.
  [72] = { x = $04, y = $14 }
  ; Stage world departure at ($00C0,$0140) from selector $49. This point is shared by 8 selectors.
  [73] = { x = $0C, y = $14 }
  ; Stage world departure at ($0140,$0140) from selector $4A. This point is shared by 8 selectors.
  [74] = { x = $14, y = $14 }
  ; Stage world departure at ($09B0,$00E0) from selector $4B.
  [75] = { x = $9B, y = $0E }
  ; Stage world departure at ($0980,$0160) from selector $4C.
  [76] = { x = $98, y = $16 }
  ; Stage world departure at ($0920,$02A0) from selector $4D.
  [77] = { x = $92, y = $2A }
  ; Stage world departure at ($08A0,$00E0) from selector $4E.
  [78] = { x = $8A, y = $0E }
  ; Stage world departure at ($0940,$01C0) from selector $4F. This point is shared by 2 selectors.
  [79] = { x = $94, y = $1C }
  ; Stage world departure at ($0AB0,$01A0) from selector $50.
  [80] = { x = $AB, y = $1A }
  ; Stage world departure at ($0A80,$0260) from selector $51.
  [81] = { x = $A8, y = $26 }
  ; Stage world departure at ($0C60,$0430) from selector $52. This point is shared by 2 selectors.
  [82] = { x = $C6, y = $43 }
  ; Stage world departure at ($0940,$01C0) from selector $53. This point is shared by 2 selectors.
  [83] = { x = $94, y = $1C }
  ; Stage world departure at ($0370,$0770) from selector $54. This point is shared by 5 selectors.
  [84] = { x = $37, y = $77 }
  ; Stage world departure at ($0370,$0770) from selector $55. This point is shared by 5 selectors.
  [85] = { x = $37, y = $77 }
  ; Stage world departure at ($0370,$0770) from selector $56. This point is shared by 5 selectors.
  [86] = { x = $37, y = $77 }
  ; Stage world departure at ($0370,$0770) from selector $57. This point is shared by 5 selectors.
  [87] = { x = $37, y = $77 }
  ; Stage world departure at ($0370,$0770) from selector $58. This point is shared by 5 selectors.
  [88] = { x = $37, y = $77 }
  ; Stage world departure at ($0280,$05C0) from selector $59.
  [89] = { x = $28, y = $5C }
  ; Stage world departure at ($0180,$0680) from selector $5A.
  [90] = { x = $18, y = $68 }
  ; Stage world departure at ($02A0,$0740) from selector $5B. This point is shared by 2 selectors.
  [91] = { x = $2A, y = $74 }
  ; Stage world departure at ($02A0,$0740) from selector $5C. This point is shared by 2 selectors.
  [92] = { x = $2A, y = $74 }
  ; Stage world departure at ($0170,$0740) from selector $5D.
  [93] = { x = $17, y = $74 }
  ; Stage world departure at ($0380,$0680) from selector $5E.
  [94] = { x = $38, y = $68 }
  ; Stage world departure at ($0680,$0770) from selector $5F.
  [95] = { x = $68, y = $77 }
  ; Stage world departure at ($0380,$0770) from selector $60.
  [96] = { x = $38, y = $77 }
  ; Stage world departure at ($0430,$0590) from selector $61.
  [97] = { x = $43, y = $59 }
  ; Stage world departure at ($0140,$0040) from selector $62. This point is shared by 6 selectors.
  [98] = { x = $14, y = $04 }
  ; Stage world departure at ($01C0,$0040) from selector $63. This point is shared by 6 selectors.
  [99] = { x = $1C, y = $04 }
  ; Stage world departure at ($0C60,$0430) from selector $64. This point is shared by 2 selectors.
  [100] = { x = $C6, y = $43 }
  ; Stage world departure at ($00C0,$00C0) from selector $65. This point is shared by 8 selectors.
  [101] = { x = $0C, y = $0C }
  ; Stage world departure at ($0140,$00C0) from selector $66. This point is shared by 8 selectors.
  [102] = { x = $14, y = $0C }
  ; Stage world departure at ($01C0,$00C0) from selector $67. This point is shared by 8 selectors.
  [103] = { x = $1C, y = $0C }
  ; Stage world departure at ($0040,$0140) from selector $68. This point is shared by 6 selectors.
  [104] = { x = $04, y = $14 }
  ; Stage world departure at ($00C0,$0140) from selector $69. This point is shared by 8 selectors.
  [105] = { x = $0C, y = $14 }
  ; Stage world departure at ($0140,$0140) from selector $6A. This point is shared by 8 selectors.
  [106] = { x = $14, y = $14 }
  ; Stage world departure at ($01C0,$0140) from selector $6B. This point is shared by 7 selectors.
  [107] = { x = $1C, y = $14 }
  ; Stage world departure at ($0040,$01C0) from selector $6C. This point is shared by 6 selectors.
  [108] = { x = $04, y = $1C }
  ; Stage world departure at ($0870,$0B50) from selector $6D.
  [109] = { x = $87, y = $B5 }
  ; Stage world departure at ($0980,$0F70) from selector $6E.
  [110] = { x = $98, y = $F7 }
  ; Stage world departure at ($01C0,$01C0) from selector $6F. This point is shared by 6 selectors.
  [111] = { x = $1C, y = $1C }
  ; Stage world departure at ($0980,$0F90) from selector $70.
  [112] = { x = $98, y = $F9 }
  ; Stage world departure at ($0870,$0570) from selector $71.
  [113] = { x = $87, y = $57 }
  ; Stage world departure at ($0DD0,$0670) from selector $72.
  [114] = { x = $DD, y = $67 }
  ; Stage world departure at ($0C80,$0470) from selector $73.
  [115] = { x = $C8, y = $47 }
  ; Stage world departure at ($0880,$0570) from selector $74.
  [116] = { x = $88, y = $57 }
  ; Stage world departure at ($00C0,$00C0) from selector $75. This point is shared by 8 selectors.
  [117] = { x = $0C, y = $0C }
  ; Stage world departure at ($0140,$00C0) from selector $76. This point is shared by 8 selectors.
  [118] = { x = $14, y = $0C }
  ; Stage world departure at ($01C0,$00C0) from selector $77. This point is shared by 8 selectors.
  [119] = { x = $1C, y = $0C }
  ; Stage world departure at ($0040,$0140) from selector $78. This point is shared by 6 selectors.
  [120] = { x = $04, y = $14 }
  ; Stage world departure at ($00C0,$0140) from selector $79. This point is shared by 8 selectors.
  [121] = { x = $0C, y = $14 }
  ; Stage world departure at ($0140,$0140) from selector $7A. This point is shared by 8 selectors.
  [122] = { x = $14, y = $14 }
  ; Stage world departure at ($01C0,$0140) from selector $7B. This point is shared by 7 selectors.
  [123] = { x = $1C, y = $14 }
  ; Stage world departure at ($0040,$01C0) from selector $7C. This point is shared by 6 selectors.
  [124] = { x = $04, y = $1C }
  ; Stage world departure at ($00C0,$01C0) from selector $7D. This point is shared by 6 selectors.
  [125] = { x = $0C, y = $1C }
  ; Stage world departure at ($0140,$01C0) from selector $7E. This point is shared by 7 selectors.
  [126] = { x = $14, y = $1C }
  ; Stage world departure at ($01C0,$01C0) from selector $7F. This point is shared by 6 selectors.
  [127] = { x = $1C, y = $1C }
  ; Stage world departure at ($0980,$0BD0) from selector $80. This point is shared by 4 selectors.
  [128] = { x = $98, y = $BD }
  ; Stage world departure at ($0980,$0BD0) from selector $81. This point is shared by 4 selectors.
  [129] = { x = $98, y = $BD }
  ; Stage world departure at ($0980,$0BD0) from selector $82. This point is shared by 4 selectors.
  [130] = { x = $98, y = $BD }
  ; Stage world departure at ($0980,$0BD0) from selector $83. This point is shared by 4 selectors.
  [131] = { x = $98, y = $BD }
  ; Stage world departure at ($0870,$0BD0) from selector $84.
  [132] = { x = $87, y = $BD }
  ; Stage world departure at ($00C0,$00C0) from selector $85. This point is shared by 8 selectors.
  [133] = { x = $0C, y = $0C }
  ; Stage world departure at ($0140,$00C0) from selector $86. This point is shared by 8 selectors.
  [134] = { x = $14, y = $0C }
  ; Stage world departure at ($01C0,$00C0) from selector $87. This point is shared by 8 selectors.
  [135] = { x = $1C, y = $0C }
  ; Stage world departure at ($0830,$0B60) from selector $88.
  [136] = { x = $83, y = $B6 }
  ; Stage world departure at ($00C0,$0140) from selector $89. This point is shared by 8 selectors.
  [137] = { x = $0C, y = $14 }
  ; Stage world departure at ($0140,$0140) from selector $8A. This point is shared by 8 selectors.
  [138] = { x = $14, y = $14 }
  ; Stage world departure at ($01C0,$0140) from selector $8B. This point is shared by 7 selectors.
  [139] = { x = $1C, y = $14 }
  ; Stage world departure at ($0040,$01C0) from selector $8C. This point is shared by 6 selectors.
  [140] = { x = $04, y = $1C }
  ; Stage world departure at ($00C0,$01C0) from selector $8D. This point is shared by 6 selectors.
  [141] = { x = $0C, y = $1C }
  ; Stage world departure at ($0140,$01C0) from selector $8E. This point is shared by 7 selectors.
  [142] = { x = $14, y = $1C }
  ; Stage world departure at ($01C0,$01C0) from selector $8F. This point is shared by 6 selectors.
  [143] = { x = $1C, y = $1C }
  ; Stage world departure at ($0990,$0D80) from selector $90. This point is shared by 2 selectors.
  [144] = { x = $99, y = $D8 }
  ; Stage world departure at ($0990,$0D80) from selector $91. This point is shared by 2 selectors.
  [145] = { x = $99, y = $D8 }
  ; Stage world departure at ($0140,$0040) from selector $92. This point is shared by 6 selectors.
  [146] = { x = $14, y = $04 }
  ; Stage world departure at ($01C0,$0040) from selector $93. This point is shared by 6 selectors.
  [147] = { x = $1C, y = $04 }
  ; Stage world departure at ($0040,$00C0) from selector $94. This point is shared by 5 selectors.
  [148] = { x = $04, y = $0C }
  ; Stage world departure at ($00C0,$00C0) from selector $95. This point is shared by 8 selectors.
  [149] = { x = $0C, y = $0C }
  ; Stage world departure at ($0140,$00C0) from selector $96. This point is shared by 8 selectors.
  [150] = { x = $14, y = $0C }
  ; Stage world departure at ($01C0,$00C0) from selector $97. This point is shared by 8 selectors.
  [151] = { x = $1C, y = $0C }
  ; Stage world departure at ($0040,$0140) from selector $98. This point is shared by 6 selectors.
  [152] = { x = $04, y = $14 }
  ; Stage world departure at ($00C0,$0140) from selector $99. This point is shared by 8 selectors.
  [153] = { x = $0C, y = $14 }
  ; Stage world departure at ($0140,$0140) from selector $9A. This point is shared by 8 selectors.
  [154] = { x = $14, y = $14 }
  ; Stage world departure at ($0E40,$0650) from selector $9B.
  [155] = { x = $E4, y = $65 }
  ; Stage world departure at ($0B10,$0260) from selector $9C.
  [156] = { x = $B1, y = $26 }
  ; Stage world departure at ($02B0,$05D0) from selector $9D.
  [157] = { x = $2B, y = $5D }
  ; Stage world departure at ($09F0,$0AA0) from selector $9E.
  [158] = { x = $9F, y = $AA }
  ; Stage world departure at ($0810,$0C20) from selector $9F.
  [159] = { x = $81, y = $C2 }
  ; Stage world departure at ($0980,$0DB0) from selector $A0.
  [160] = { x = $98, y = $DB }
  ; Stage world departure at ($00C0,$0040) from selector $A1. This point is shared by 5 selectors.
  [161] = { x = $0C, y = $04 }
  ; Stage world departure at ($0140,$0040) from selector $A2. This point is shared by 6 selectors.
  [162] = { x = $14, y = $04 }
  ; Stage world departure at ($01C0,$0040) from selector $A3. This point is shared by 6 selectors.
  [163] = { x = $1C, y = $04 }
  ; Stage world departure at ($0040,$00C0) from selector $A4. This point is shared by 5 selectors.
  [164] = { x = $04, y = $0C }
  ; Stage world departure at ($00C0,$00C0) from selector $A5. This point is shared by 8 selectors.
  [165] = { x = $0C, y = $0C }
  ; Stage world departure at ($0140,$00C0) from selector $A6. This point is shared by 8 selectors.
  [166] = { x = $14, y = $0C }
  ; Stage world departure at ($01C0,$00C0) from selector $A7. This point is shared by 8 selectors.
  [167] = { x = $1C, y = $0C }
  ; Stage world departure at ($07C0,$0D90) from selector $A8.
  [168] = { x = $7C, y = $D9 }
  ; Stage world departure at ($00C0,$0140) from selector $A9. This point is shared by 8 selectors.
  [169] = { x = $0C, y = $14 }
  ; Stage world departure at ($0970,$0DC0) from selector $AA.
  [170] = { x = $97, y = $DC }
  ; Stage world departure at ($01C0,$0140) from selector $AB. This point is shared by 7 selectors.
  [171] = { x = $1C, y = $14 }
  ; Stage world departure at ($0490,$0A80) from selector $AC. This point is shared by 4 selectors.
  [172] = { x = $49, y = $A8 }
  ; Stage world departure at ($0490,$0A80) from selector $AD. This point is shared by 4 selectors.
  [173] = { x = $49, y = $A8 }
  ; Stage world departure at ($0140,$01C0) from selector $AE. This point is shared by 7 selectors.
  [174] = { x = $14, y = $1C }
  ; Stage world departure at ($01C0,$01C0) from selector $AF. This point is shared by 6 selectors.
  [175] = { x = $1C, y = $1C }
  ; Stage world departure at ($0490,$0A80) from selector $B0. This point is shared by 4 selectors.
  [176] = { x = $49, y = $A8 }
  ; Stage world departure at ($00C0,$0040) from selector $B1. This point is shared by 5 selectors.
  [177] = { x = $0C, y = $04 }
  ; Stage world departure at ($0140,$0040) from selector $B2. This point is shared by 6 selectors.
  [178] = { x = $14, y = $04 }
  ; Stage world departure at ($01C0,$0040) from selector $B3. This point is shared by 6 selectors.
  [179] = { x = $1C, y = $04 }
  ; Stage world departure at ($0040,$00C0) from selector $B4. This point is shared by 5 selectors.
  [180] = { x = $04, y = $0C }
  ; Stage world departure at ($00C0,$00C0) from selector $B5. This point is shared by 8 selectors.
  [181] = { x = $0C, y = $0C }
  ; Stage world departure at ($0140,$00C0) from selector $B6. This point is shared by 8 selectors.
  [182] = { x = $14, y = $0C }
  ; Stage world departure at ($01C0,$00C0) from selector $B7. This point is shared by 8 selectors.
  [183] = { x = $1C, y = $0C }
  ; Stage world departure at ($0040,$0140) from selector $B8. This point is shared by 6 selectors.
  [184] = { x = $04, y = $14 }
  ; Stage world departure at ($00C0,$0140) from selector $B9. This point is shared by 8 selectors.
  [185] = { x = $0C, y = $14 }
  ; Stage world departure at ($0140,$0140) from selector $BA. This point is shared by 8 selectors.
  [186] = { x = $14, y = $14 }
  ; Stage world departure at ($01C0,$0140) from selector $BB. This point is shared by 7 selectors.
  [187] = { x = $1C, y = $14 }
  ; Stage world departure at ($0040,$01C0) from selector $BC. This point is shared by 6 selectors.
  [188] = { x = $04, y = $1C }
  ; Stage world departure at ($00C0,$01C0) from selector $BD. This point is shared by 6 selectors.
  [189] = { x = $0C, y = $1C }
  ; Stage world departure at ($0140,$01C0) from selector $BE. This point is shared by 7 selectors.
  [190] = { x = $14, y = $1C }
  ; Stage world departure at ($01C0,$01C0) from selector $BF. This point is shared by 6 selectors.
  [191] = { x = $1C, y = $1C }
  ; Stage world departure at ($0040,$0040) from selector $C0. This point is shared by 4 selectors.
  [192] = { x = $04, y = $04 }
  ; Stage world departure at ($00C0,$0040) from selector $C1. This point is shared by 5 selectors.
  [193] = { x = $0C, y = $04 }
  ; Stage world departure at ($08D0,$0180) from selector $C2. This point is shared by 2 selectors.
  [194] = { x = $8D, y = $18 }
  ; Stage world departure at ($0D90,$0D60) from selector $C3.
  [195] = { x = $D9, y = $D6 }
  ; Stage world departure at ($07D0,$0B80) from selector $C4. This point is shared by 5 selectors.
  [196] = { x = $7D, y = $B8 }
  ; Stage world departure at ($08D0,$0180) from selector $C5. This point is shared by 2 selectors.
  [197] = { x = $8D, y = $18 }
  ; Stage world departure at ($0270,$0180) from selector $C6. This point is shared by 35 selectors.
  [198] = { x = $27, y = $18 }
  ; Stage world departure at ($0270,$0180) from selector $C7. This point is shared by 35 selectors.
  [199] = { x = $27, y = $18 }
  ; Stage world departure at ($0270,$0180) from selector $C8. This point is shared by 35 selectors.
  [200] = { x = $27, y = $18 }
  ; Stage world departure at ($0270,$0180) from selector $C9. This point is shared by 35 selectors.
  [201] = { x = $27, y = $18 }
  ; Stage world departure at ($0270,$0180) from selector $CA. This point is shared by 35 selectors.
  [202] = { x = $27, y = $18 }
  ; Stage world departure at ($0270,$0180) from selector $CB. This point is shared by 35 selectors.
  [203] = { x = $27, y = $18 }
  ; Stage world departure at ($0270,$0180) from selector $CC. This point is shared by 35 selectors.
  [204] = { x = $27, y = $18 }
  ; Stage world departure at ($0270,$0180) from selector $CD. This point is shared by 35 selectors.
  [205] = { x = $27, y = $18 }
  ; Stage world departure at ($0270,$0180) from selector $CE. This point is shared by 35 selectors.
  [206] = { x = $27, y = $18 }
  ; Stage world departure at ($0270,$0180) from selector $CF. This point is shared by 35 selectors.
  [207] = { x = $27, y = $18 }
  ; Stage world departure at ($0270,$0180) from selector $D0. This point is shared by 35 selectors.
  [208] = { x = $27, y = $18 }
  ; Stage world departure at ($0270,$0180) from selector $D1. This point is shared by 35 selectors.
  [209] = { x = $27, y = $18 }
  ; Stage world departure at ($0270,$0180) from selector $D2. This point is shared by 35 selectors.
  [210] = { x = $27, y = $18 }
  ; Stage world departure at ($0270,$0180) from selector $D3. This point is shared by 35 selectors.
  [211] = { x = $27, y = $18 }
  ; Stage world departure at ($0270,$0180) from selector $D4. This point is shared by 35 selectors.
  [212] = { x = $27, y = $18 }
  ; Stage world departure at ($0270,$0180) from selector $D5. This point is shared by 35 selectors.
  [213] = { x = $27, y = $18 }
  ; Stage world departure at ($0270,$0180) from selector $D6. This point is shared by 35 selectors.
  [214] = { x = $27, y = $18 }
  ; Stage world departure at ($0270,$0180) from selector $D7. This point is shared by 35 selectors.
  [215] = { x = $27, y = $18 }
  ; Stage world departure at ($0270,$0180) from selector $D8. This point is shared by 35 selectors.
  [216] = { x = $27, y = $18 }
  ; Stage world departure at ($0270,$0180) from selector $D9. This point is shared by 35 selectors.
  [217] = { x = $27, y = $18 }
  ; Stage world departure at ($0270,$0180) from selector $DA. This point is shared by 35 selectors.
  [218] = { x = $27, y = $18 }
  ; Stage world departure at ($0270,$0180) from selector $DB. This point is shared by 35 selectors.
  [219] = { x = $27, y = $18 }
  ; Stage world departure at ($0270,$0180) from selector $DC. This point is shared by 35 selectors.
  [220] = { x = $27, y = $18 }
  ; Stage world departure at ($0270,$0180) from selector $DD. This point is shared by 35 selectors.
  [221] = { x = $27, y = $18 }
  ; Stage world departure at ($06A0,$0860) from selector $DE.
  [222] = { x = $6A, y = $86 }
  ; Stage world departure at ($06C0,$0890) from selector $DF.
  [223] = { x = $6C, y = $89 }
  ; Stage world departure at ($0680,$0880) from selector $E0.
  [224] = { x = $68, y = $88 }
  ; Stage world departure at ($0270,$0180) from selector $E1. This point is shared by 35 selectors.
  [225] = { x = $27, y = $18 }
  ; Stage world departure at ($0270,$0180) from selector $E2. This point is shared by 35 selectors.
  [226] = { x = $27, y = $18 }
  ; Stage world departure at ($0270,$0180) from selector $E3. This point is shared by 35 selectors.
  [227] = { x = $27, y = $18 }
  ; Stage world departure at ($0A70,$00B0) from selector $E4.
  [228] = { x = $A7, y = $0B }
  ; Stage world departure at ($0270,$0180) from selector $E5. This point is shared by 35 selectors.
  [229] = { x = $27, y = $18 }
  ; Stage world departure at ($0270,$0180) from selector $E6. This point is shared by 35 selectors.
  [230] = { x = $27, y = $18 }
  ; Stage world departure at ($0270,$0180) from selector $E7. This point is shared by 35 selectors.
  [231] = { x = $27, y = $18 }
  ; Stage world departure at ($0270,$0180) from selector $E8. This point is shared by 35 selectors.
  [232] = { x = $27, y = $18 }
  ; Stage world departure at ($0270,$0180) from selector $E9. This point is shared by 35 selectors.
  [233] = { x = $27, y = $18 }
  ; Stage world departure at ($0270,$0180) from selector $EA. This point is shared by 35 selectors.
  [234] = { x = $27, y = $18 }
  ; Stage world departure at ($0270,$0180) from selector $EB. This point is shared by 35 selectors.
  [235] = { x = $27, y = $18 }
  ; Stage world departure at ($0270,$0180) from selector $EC. This point is shared by 35 selectors.
  [236] = { x = $27, y = $18 }
  ; Stage world departure at ($00C0,$01C0) from selector $ED. This point is shared by 6 selectors.
  [237] = { x = $0C, y = $1C }
  ; Stage world departure at ($0140,$01C0) from selector $EE. This point is shared by 7 selectors.
  [238] = { x = $14, y = $1C }
  ; Stage world departure at ($01C0,$01C0) from selector $EF. This point is shared by 6 selectors.
  [239] = { x = $1C, y = $1C }
  ; Stage world departure at ($0040,$0040) from selector $F0. This point is shared by 4 selectors.
  [240] = { x = $04, y = $04 }
  ; Stage world departure at ($00C0,$0040) from selector $F1. This point is shared by 5 selectors.
  [241] = { x = $0C, y = $04 }
  ; Stage world departure at ($0140,$0040) from selector $F2. This point is shared by 6 selectors.
  [242] = { x = $14, y = $04 }
  ; Stage world departure at ($01C0,$0040) from selector $F3. This point is shared by 6 selectors.
  [243] = { x = $1C, y = $04 }
  ; Stage world departure at ($0040,$00C0) from selector $F4. This point is shared by 5 selectors.
  [244] = { x = $04, y = $0C }
  ; Stage world departure at ($00C0,$00C0) from selector $F5. This point is shared by 8 selectors.
  [245] = { x = $0C, y = $0C }
  ; Stage world departure at ($0140,$00C0) from selector $F6. This point is shared by 8 selectors.
  [246] = { x = $14, y = $0C }
  ; Stage world departure at ($01C0,$00C0) from selector $F7. This point is shared by 8 selectors.
  [247] = { x = $1C, y = $0C }
  ; Stage world departure at ($0040,$0140) from selector $F8. This point is shared by 6 selectors.
  [248] = { x = $04, y = $14 }
  ; Stage world departure at ($00C0,$0140) from selector $F9. This point is shared by 8 selectors.
  [249] = { x = $0C, y = $14 }
  ; Stage world departure at ($0140,$0140) from selector $FA. This point is shared by 8 selectors.
  [250] = { x = $14, y = $14 }
  ; Stage world departure at ($01C0,$0140) from selector $FB. This point is shared by 7 selectors.
  [251] = { x = $1C, y = $14 }
  ; Stage world departure at ($0040,$01C0) from selector $FC. This point is shared by 6 selectors.
  [252] = { x = $04, y = $1C }
  ; Stage world departure at ($00C0,$01C0) from selector $FD. This point is shared by 6 selectors.
  [253] = { x = $0C, y = $1C }
  ; Stage world departure at ($0140,$01C0) from selector $FE. This point is shared by 7 selectors.
  [254] = { x = $14, y = $1C }
  ; Mana Fortress exterior forced departure.
  [255] = { x = $EA, y = $00 }
endDataStructs

; Cannon flight routes: 64 four-byte slots ($00-$3F), departure X/Y then destination X/Y. Each byte
; is in units of 16 world-map coordinates. Ends before the independent graphics lookup at $C67D80;
; gameplay usage of every slot is not established.
dataStructs CannonFlightRoutes
  ; Mirrored grid route from ($7C,$7C) to ($04,$04) around world coordinate ($40,$40).
  [0] = { departure_x = $7C, departure_y = $7C, destination_x = $04, destination_y = $04 }
  ; Mirrored grid route from ($6C,$7C) to ($14,$04) around world coordinate ($40,$40).
  [1] = { departure_x = $6C, departure_y = $7C, destination_x = $14, destination_y = $04 }
  ; Mirrored grid route from ($7C,$6C) to ($04,$14) around world coordinate ($40,$40).
  [2] = { departure_x = $7C, departure_y = $6C, destination_x = $04, destination_y = $14 }
  ; Mirrored grid route from ($6C,$6C) to ($14,$14) around world coordinate ($40,$40).
  [3] = { departure_x = $6C, departure_y = $6C, destination_x = $14, destination_y = $14 }
  ; Mirrored grid route from ($5C,$7C) to ($24,$04) around world coordinate ($40,$40).
  [4] = { departure_x = $5C, departure_y = $7C, destination_x = $24, destination_y = $04 }
  ; Mirrored grid route from ($4C,$7C) to ($34,$04) around world coordinate ($40,$40).
  [5] = { departure_x = $4C, departure_y = $7C, destination_x = $34, destination_y = $04 }
  ; Mirrored grid route from ($5C,$6C) to ($24,$14) around world coordinate ($40,$40).
  [6] = { departure_x = $5C, departure_y = $6C, destination_x = $24, destination_y = $14 }
  ; Mirrored grid route from ($4C,$6C) to ($34,$14) around world coordinate ($40,$40).
  [7] = { departure_x = $4C, departure_y = $6C, destination_x = $34, destination_y = $14 }
  ; Mirrored grid route from ($3C,$7C) to ($44,$04) around world coordinate ($40,$40).
  [8] = { departure_x = $3C, departure_y = $7C, destination_x = $44, destination_y = $04 }
  ; Mirrored grid route from ($2C,$7C) to ($54,$04) around world coordinate ($40,$40).
  [9] = { departure_x = $2C, departure_y = $7C, destination_x = $54, destination_y = $04 }
  ; Mirrored grid route from ($3C,$6C) to ($44,$14) around world coordinate ($40,$40).
  [10] = { departure_x = $3C, departure_y = $6C, destination_x = $44, destination_y = $14 }
  ; Mirrored grid route from ($2C,$6C) to ($54,$14) around world coordinate ($40,$40).
  [11] = { departure_x = $2C, departure_y = $6C, destination_x = $54, destination_y = $14 }
  ; Mirrored grid route from ($1C,$7C) to ($64,$04) around world coordinate ($40,$40).
  [12] = { departure_x = $1C, departure_y = $7C, destination_x = $64, destination_y = $04 }
  ; Mirrored grid route from ($0C,$7C) to ($74,$04) around world coordinate ($40,$40).
  [13] = { departure_x = $0C, departure_y = $7C, destination_x = $74, destination_y = $04 }
  ; Mirrored grid route from ($1C,$6C) to ($64,$14) around world coordinate ($40,$40).
  [14] = { departure_x = $1C, departure_y = $6C, destination_x = $64, destination_y = $14 }
  ; Mirrored grid route from ($0C,$6C) to ($74,$14) around world coordinate ($40,$40).
  [15] = { departure_x = $0C, departure_y = $6C, destination_x = $74, destination_y = $14 }
  ; Mirrored grid route from ($7C,$5C) to ($04,$24) around world coordinate ($40,$40).
  [16] = { departure_x = $7C, departure_y = $5C, destination_x = $04, destination_y = $24 }
  ; Mirrored grid route from ($6C,$5C) to ($14,$24) around world coordinate ($40,$40).
  [17] = { departure_x = $6C, departure_y = $5C, destination_x = $14, destination_y = $24 }
  ; Mirrored grid route from ($7C,$4C) to ($04,$34) around world coordinate ($40,$40).
  [18] = { departure_x = $7C, departure_y = $4C, destination_x = $04, destination_y = $34 }
  ; Mirrored grid route from ($6C,$4C) to ($14,$34) around world coordinate ($40,$40).
  [19] = { departure_x = $6C, departure_y = $4C, destination_x = $14, destination_y = $34 }
  ; Mirrored grid route from ($5C,$5C) to ($24,$24) around world coordinate ($40,$40).
  [20] = { departure_x = $5C, departure_y = $5C, destination_x = $24, destination_y = $24 }
  ; Mirrored grid route from ($4C,$5C) to ($34,$24) around world coordinate ($40,$40).
  [21] = { departure_x = $4C, departure_y = $5C, destination_x = $34, destination_y = $24 }
  ; Mirrored grid route from ($5C,$4C) to ($24,$34) around world coordinate ($40,$40).
  [22] = { departure_x = $5C, departure_y = $4C, destination_x = $24, destination_y = $34 }
  ; Mirrored grid route from ($4C,$4C) to ($34,$34) around world coordinate ($40,$40).
  [23] = { departure_x = $4C, departure_y = $4C, destination_x = $34, destination_y = $34 }
  ; Mirrored grid route from ($3C,$5C) to ($44,$24) around world coordinate ($40,$40).
  [24] = { departure_x = $3C, departure_y = $5C, destination_x = $44, destination_y = $24 }
  ; Mirrored grid route from ($2C,$5C) to ($54,$24) around world coordinate ($40,$40).
  [25] = { departure_x = $2C, departure_y = $5C, destination_x = $54, destination_y = $24 }
  ; Mirrored grid route from ($3C,$4C) to ($44,$34) around world coordinate ($40,$40).
  [26] = { departure_x = $3C, departure_y = $4C, destination_x = $44, destination_y = $34 }
  ; Mirrored grid route from ($2C,$4C) to ($54,$34) around world coordinate ($40,$40).
  [27] = { departure_x = $2C, departure_y = $4C, destination_x = $54, destination_y = $34 }
  ; Mirrored grid route from ($1C,$5C) to ($64,$24) around world coordinate ($40,$40).
  [28] = { departure_x = $1C, departure_y = $5C, destination_x = $64, destination_y = $24 }
  ; Mirrored grid route from ($0C,$5C) to ($74,$24) around world coordinate ($40,$40).
  [29] = { departure_x = $0C, departure_y = $5C, destination_x = $74, destination_y = $24 }
  ; Mirrored grid route from ($1C,$4C) to ($64,$34) around world coordinate ($40,$40).
  [30] = { departure_x = $1C, departure_y = $4C, destination_x = $64, destination_y = $34 }
  ; Mirrored grid route from ($0C,$4C) to ($74,$34) around world coordinate ($40,$40).
  [31] = { departure_x = $0C, departure_y = $4C, destination_x = $74, destination_y = $34 }
  ; Event $0FD advertises Water Palace. Cannon flight from ($9B,$BF) to ($84,$B7). Selected by
  ; cannon event $0FD.
  [32] = { departure_x = $9B, departure_y = $BF, destination_x = $84, destination_y = $B7 }
  ; Cannon flight from ($9B,$BF) to ($85,$CA).
  [33] = { departure_x = $9B, departure_y = $BF, destination_x = $85, destination_y = $CA }
  ; Cannon flight from ($7F,$C2) to ($95,$D8). Selected by cannon event $0F5.
  [34] = { departure_x = $7F, departure_y = $C2, destination_x = $95, destination_y = $D8 }
  ; Cannon flight from ($9B,$BF) to ($88,$98).
  [35] = { departure_x = $9B, departure_y = $BF, destination_x = $88, destination_y = $98 }
  ; Cannon flight from ($7A,$8B) to ($40,$70).
  [36] = { departure_x = $7A, departure_y = $8B, destination_x = $40, destination_y = $70 }
  ; Event $0F3 advertises Ice Country. Cannon flight from ($7A,$8B) to ($A7,$0B). Selected by cannon
  ; events $0ED and $0F3.
  [37] = { departure_x = $7A, departure_y = $8B, destination_x = $A7, destination_y = $0B }
  ; Event $0EF advertises Potos. Cannon flight from ($9F,$AA) to ($9B,$BF). Selected by cannon event
  ; $0EF.
  [38] = { departure_x = $9F, departure_y = $AA, destination_x = $9B, destination_y = $BF }
  ; Event $0EE advertises Pandora. Cannon flight from ($7A,$8B) to ($9B,$BF). Selected by cannon
  ; event $0EE.
  [39] = { departure_x = $7A, departure_y = $8B, destination_x = $9B, destination_y = $BF }
  ; Cannon flight from ($7A,$8B) to ($7A,$8B).
  [40] = { departure_x = $7A, departure_y = $8B, destination_x = $7A, destination_y = $8B }
  ; Cannon flight from ($7F,$C2) to ($84,$B7).
  [41] = { departure_x = $7F, departure_y = $C2, destination_x = $84, destination_y = $B7 }
  ; Event $0F0 advertises Gaia's Navel. Cannon flight from ($9F,$AA) to ($85,$CA). Selected by
  ; cannon event $0F0.
  [42] = { departure_x = $9F, departure_y = $AA, destination_x = $85, destination_y = $CA }
  ; Event $0F1 advertises Pandora. Cannon flight from ($9F,$AA) to ($95,$D8). Selected by cannon
  ; event $0F1.
  [43] = { departure_x = $9F, departure_y = $AA, destination_x = $95, destination_y = $D8 }
  ; Event $0EA advertises Matango. Cannon flight from ($B1,$26) to ($68,$87). Selected by cannon
  ; event $0EA.
  [44] = { departure_x = $B1, departure_y = $26, destination_x = $68, destination_y = $87 }
  ; Cannon flight from ($B1,$26) to ($28,$5D).
  [45] = { departure_x = $B1, departure_y = $26, destination_x = $28, destination_y = $5D }
  ; Event $0E7 advertises Matango. Cannon flight from ($2B,$5D) to ($68,$87). Selected by cannon
  ; event $0E7.
  [46] = { departure_x = $2B, departure_y = $5D, destination_x = $68, destination_y = $87 }
  ; Cannon flight from ($2B,$5D) to ($A7,$0B).
  [47] = { departure_x = $2B, departure_y = $5D, destination_x = $A7, destination_y = $0B }
  ; Cannon flight from ($2B,$5D) to ($E4,$65).
  [48] = { departure_x = $2B, departure_y = $5D, destination_x = $E4, destination_y = $65 }
  ; Cannon flight from ($E4,$65) to ($28,$5C). Selected by cannon event $0E6.
  [49] = { departure_x = $E4, departure_y = $65, destination_x = $28, destination_y = $5C }
  ; Cannon flight from ($7A,$8B) to ($28,$5C).
  [50] = { departure_x = $7A, departure_y = $8B, destination_x = $28, destination_y = $5C }
  ; Cannon flight from ($B1,$63) to ($40,$70).
  [51] = { departure_x = $B1, departure_y = $63, destination_x = $40, destination_y = $70 }
  ; Mirrored grid route from ($5C,$1C) to ($24,$64) around world coordinate ($40,$40).
  [52] = { departure_x = $5C, departure_y = $1C, destination_x = $24, destination_y = $64 }
  ; Mirrored grid route from ($4C,$1C) to ($34,$64) around world coordinate ($40,$40).
  [53] = { departure_x = $4C, departure_y = $1C, destination_x = $34, destination_y = $64 }
  ; Mirrored grid route from ($5C,$0C) to ($24,$74) around world coordinate ($40,$40).
  [54] = { departure_x = $5C, departure_y = $0C, destination_x = $24, destination_y = $74 }
  ; Mirrored grid route from ($4C,$0C) to ($34,$74) around world coordinate ($40,$40).
  [55] = { departure_x = $4C, departure_y = $0C, destination_x = $34, destination_y = $74 }
  ; Mirrored grid route from ($3C,$1C) to ($44,$64) around world coordinate ($40,$40).
  [56] = { departure_x = $3C, departure_y = $1C, destination_x = $44, destination_y = $64 }
  ; Mirrored grid route from ($2C,$1C) to ($54,$64) around world coordinate ($40,$40).
  [57] = { departure_x = $2C, departure_y = $1C, destination_x = $54, destination_y = $64 }
  ; Mirrored grid route from ($3C,$0C) to ($44,$74) around world coordinate ($40,$40).
  [58] = { departure_x = $3C, departure_y = $0C, destination_x = $44, destination_y = $74 }
  ; Mirrored grid route from ($2C,$0C) to ($54,$74) around world coordinate ($40,$40).
  [59] = { departure_x = $2C, departure_y = $0C, destination_x = $54, destination_y = $74 }
  ; Mirrored grid route from ($1C,$1C) to ($64,$64) around world coordinate ($40,$40).
  [60] = { departure_x = $1C, departure_y = $1C, destination_x = $64, destination_y = $64 }
  ; Mirrored grid route from ($0C,$1C) to ($74,$64) around world coordinate ($40,$40).
  [61] = { departure_x = $0C, departure_y = $1C, destination_x = $74, destination_y = $64 }
  ; Cannon flight from ($3B,$F6) to ($BA,$77).
  [62] = { departure_x = $3B, departure_y = $F6, destination_x = $BA, destination_y = $77 }
  ; New-game intro flyover: (0700,0F00) to (0940,0AF0); event argument 7F sets intro mode separately
  ; from route 3F.
  [63] = { departure_x = $70, departure_y = $F0, destination_x = $94, destination_y = $AF }
endDataStructs

; Each tile uses one palette group in the flight atlas. The even tile occupies the low nibble.
WorldMapTilePaletteSelectors:
  includeAsset("../assets/images/world/flight-mode7-tiles.png", "som.world.packed-tiles", tiles: 256, paletteGroups: "per-tile", output: "selectors")

WorldMapDayPalette:
dataStructs WorldDayColorWords
  ; First of 224 exclusively owned day colors; the 225th is the first row-bank bitmap word.
  [0] = { bgr555 = $0441 }
  ; Day world-map palette group 1 color 2 (CGRAM index $02). BGR555 $314C, 5-bit RGB (12,10,12).
  ; Red-cleared alternate copy $3140.
  [1] = { bgr555 = $314C }
  ; Day world-map palette group 1 color 3 (CGRAM index $03). BGR555 $292B, 5-bit RGB (11,9,10).
  ; Red-cleared alternate copy $2920.
  [2] = { bgr555 = $292B }
  ; Day world-map palette group 1 color 4 (CGRAM index $04). BGR555 $2509, 5-bit RGB (9,8,9).
  ; Red-cleared alternate copy $2500.
  [3] = { bgr555 = $2509 }
  ; Day world-map palette group 1 color 5 (CGRAM index $05). BGR555 $20E8, 5-bit RGB (8,7,8).
  ; Red-cleared alternate copy $20E0.
  [4] = { bgr555 = $20E8 }
  ; Day world-map palette group 1 color 6 (CGRAM index $06). BGR555 $18C8, 5-bit RGB (8,6,6).
  ; Red-cleared alternate copy $18C0.
  [5] = { bgr555 = $18C8 }
  ; Day world-map palette group 1 color 7 (CGRAM index $07). BGR555 $14A7, 5-bit RGB (7,5,5).
  ; Red-cleared alternate copy $14A0.
  [6] = { bgr555 = $14A7 }
  ; Day world-map palette group 1 color 8 (CGRAM index $08). BGR555 $1086, 5-bit RGB (6,4,4).
  ; Red-cleared alternate copy $1080.
  [7] = { bgr555 = $1086 }
  ; Day world-map palette group 1 color 9 (CGRAM index $09). BGR555 $1065, 5-bit RGB (5,3,4).
  ; Red-cleared alternate copy $1060.
  [8] = { bgr555 = $1065 }
  ; Day world-map palette group 1 color 10 (CGRAM index $0A). BGR555 $0C64, 5-bit RGB (4,3,3).
  ; Red-cleared alternate copy $0C60.
  [9] = { bgr555 = $0C64 }
  ; Day world-map palette group 1 color 11 (CGRAM index $0B). BGR555 $0C43, 5-bit RGB (3,2,3).
  ; Red-cleared alternate copy $0C40.
  [10] = { bgr555 = $0C43 }
  ; Day world-map palette group 1 color 12 (CGRAM index $0C). BGR555 $0842, 5-bit RGB (2,2,2).
  ; Red-cleared alternate copy $0840.
  [11] = { bgr555 = $0842 }
  ; Day world-map palette group 1 color 13 (CGRAM index $0D). BGR555 $0822, 5-bit RGB (2,1,2).
  ; Red-cleared alternate copy $0820.
  [12] = { bgr555 = $0822 }
  ; Day world-map palette group 1 color 14 (CGRAM index $0E). BGR555 $0821, 5-bit RGB (1,1,2).
  ; Red-cleared alternate copy $0820.
  [13] = { bgr555 = $0821 }
  ; Day world-map palette group 1 color 15 (CGRAM index $0F). BGR555 $0421, 5-bit RGB (1,1,1).
  ; Red-cleared alternate copy $0420.
  [14] = { bgr555 = $0421 }
  ; Day world-map palette group 2 color 1 (CGRAM index $11). BGR555 $7FFC, 5-bit RGB (28,31,31).
  ; Red-cleared alternate copy $7FE0.
  [15] = { bgr555 = $7FFC }
  ; Day world-map palette group 2 color 2 (CGRAM index $12). BGR555 $7FFF, 5-bit RGB (31,31,31).
  ; Red-cleared alternate copy $7FE0.
  [16] = { bgr555 = $7FFF }
  ; Day world-map palette group 2 color 3 (CGRAM index $13). BGR555 $7FDE, 5-bit RGB (30,30,31).
  ; Red-cleared alternate copy $7FC0.
  [17] = { bgr555 = $7FDE }
  ; Day world-map palette group 2 color 4 (CGRAM index $14). BGR555 $7FBD, 5-bit RGB (29,29,31).
  ; Red-cleared alternate copy $7FA0.
  [18] = { bgr555 = $7FBD }
  ; Day world-map palette group 2 color 5 (CGRAM index $15). BGR555 $7FBB, 5-bit RGB (27,29,31).
  ; Red-cleared alternate copy $7FA0.
  [19] = { bgr555 = $7FBB }
  ; Day world-map palette group 2 color 6 (CGRAM index $16). BGR555 $7F9B, 5-bit RGB (27,28,31).
  ; Red-cleared alternate copy $7F80.
  [20] = { bgr555 = $7F9B }
  ; Day world-map palette group 2 color 7 (CGRAM index $17). BGR555 $7F79, 5-bit RGB (25,27,31).
  ; Red-cleared alternate copy $7F60.
  [21] = { bgr555 = $7F79 }
  ; Day world-map palette group 2 color 8 (CGRAM index $18). BGR555 $7F58, 5-bit RGB (24,26,31).
  ; Red-cleared alternate copy $7F40.
  [22] = { bgr555 = $7F58 }
  ; Day world-map palette group 2 color 9 (CGRAM index $19). BGR555 $7F36, 5-bit RGB (22,25,31).
  ; Red-cleared alternate copy $7F20.
  [23] = { bgr555 = $7F36 }
  ; Day world-map palette group 2 color 10 (CGRAM index $1A). BGR555 $7F15, 5-bit RGB (21,24,31).
  ; Red-cleared alternate copy $7F00.
  [24] = { bgr555 = $7F15 }
  ; Day world-map palette group 2 color 11 (CGRAM index $1B). BGR555 $7EF3, 5-bit RGB (19,23,31).
  ; Red-cleared alternate copy $7EE0.
  [25] = { bgr555 = $7EF3 }
  ; Day world-map palette group 2 color 12 (CGRAM index $1C). BGR555 $7ED2, 5-bit RGB (18,22,31).
  ; Red-cleared alternate copy $7EC0.
  [26] = { bgr555 = $7ED2 }
  ; Day world-map palette group 2 color 13 (CGRAM index $1D). BGR555 $7ED0, 5-bit RGB (16,22,31).
  ; Red-cleared alternate copy $7EC0.
  [27] = { bgr555 = $7ED0 }
  ; Day world-map palette group 2 color 14 (CGRAM index $1E). BGR555 $7ECE, 5-bit RGB (14,22,31).
  ; Red-cleared alternate copy $7EC0.
  [28] = { bgr555 = $7ECE }
  ; Day world-map palette group 2 color 15 (CGRAM index $1F). BGR555 $7EAD, 5-bit RGB (13,21,31).
  ; Red-cleared alternate copy $7EA0.
  [29] = { bgr555 = $7EAD }
  ; Day world-map palette group 3 color 1 (CGRAM index $21). BGR555 $7EAD, 5-bit RGB (13,21,31).
  ; Red-cleared alternate copy $7EA0.
  [30] = { bgr555 = $7EAD }
  ; Day world-map palette group 3 color 2 (CGRAM index $22). BGR555 $7E8D, 5-bit RGB (13,20,31).
  ; Red-cleared alternate copy $7E80.
  [31] = { bgr555 = $7E8D }
  ; Day world-map palette group 3 color 3 (CGRAM index $23). BGR555 $7E8C, 5-bit RGB (12,20,31).
  ; Red-cleared alternate copy $7E80.
  [32] = { bgr555 = $7E8C }
  ; Day world-map palette group 3 color 4 (CGRAM index $24). BGR555 $7E8B, 5-bit RGB (11,20,31).
  ; Red-cleared alternate copy $7E80.
  [33] = { bgr555 = $7E8B }
  ; Day world-map palette group 3 color 5 (CGRAM index $25). BGR555 $7E6B, 5-bit RGB (11,19,31).
  ; Red-cleared alternate copy $7E60.
  [34] = { bgr555 = $7E6B }
  ; Day world-map palette group 3 color 6 (CGRAM index $26). BGR555 $7E6A, 5-bit RGB (10,19,31).
  ; Red-cleared alternate copy $7E60.
  [35] = { bgr555 = $7E6A }
  ; Day world-map palette group 3 color 7 (CGRAM index $27). BGR555 $7E4A, 5-bit RGB (10,18,31).
  ; Red-cleared alternate copy $7E40.
  [36] = { bgr555 = $7E4A }
  ; Day world-map palette group 3 color 8 (CGRAM index $28). BGR555 $7E49, 5-bit RGB (9,18,31).
  ; Red-cleared alternate copy $7E40.
  [37] = { bgr555 = $7E49 }
  ; Day world-map palette group 3 color 9 (CGRAM index $29). BGR555 $7E48, 5-bit RGB (8,18,31).
  ; Red-cleared alternate copy $7E40.
  [38] = { bgr555 = $7E48 }
  ; Day world-map palette group 3 color 10 (CGRAM index $2A). BGR555 $7E28, 5-bit RGB (8,17,31).
  ; Red-cleared alternate copy $7E20.
  [39] = { bgr555 = $7E28 }
  ; Day world-map palette group 3 color 11 (CGRAM index $2B). BGR555 $7E27, 5-bit RGB (7,17,31).
  ; Red-cleared alternate copy $7E20.
  [40] = { bgr555 = $7E27 }
  ; Day world-map palette group 3 color 12 (CGRAM index $2C). BGR555 $7E26, 5-bit RGB (6,17,31).
  ; Red-cleared alternate copy $7E20.
  [41] = { bgr555 = $7E26 }
  ; Day world-map palette group 3 color 13 (CGRAM index $2D). BGR555 $7E06, 5-bit RGB (6,16,31).
  ; Red-cleared alternate copy $7E00.
  [42] = { bgr555 = $7E06 }
  ; Day world-map palette group 3 color 14 (CGRAM index $2E). BGR555 $7E05, 5-bit RGB (5,16,31).
  ; Red-cleared alternate copy $7E00.
  [43] = { bgr555 = $7E05 }
  ; Day world-map palette group 3 color 15 (CGRAM index $2F). BGR555 $7DE5, 5-bit RGB (5,15,31).
  ; Red-cleared alternate copy $7DE0.
  [44] = { bgr555 = $7DE5 }
  ; Day world-map palette group 4 color 1 (CGRAM index $31). BGR555 $7DC5, 5-bit RGB (5,14,31).
  ; Red-cleared alternate copy $7DC0.
  [45] = { bgr555 = $7DC5 }
  ; Day world-map palette group 4 color 2 (CGRAM index $32). BGR555 $7DA5, 5-bit RGB (5,13,31).
  ; Red-cleared alternate copy $7DA0.
  [46] = { bgr555 = $7DA5 }
  ; Day world-map palette group 4 color 3 (CGRAM index $33). BGR555 $7D85, 5-bit RGB (5,12,31).
  ; Red-cleared alternate copy $7D80.
  [47] = { bgr555 = $7D85 }
  ; Day world-map palette group 4 color 4 (CGRAM index $34). BGR555 $7D65, 5-bit RGB (5,11,31).
  ; Red-cleared alternate copy $7D60.
  [48] = { bgr555 = $7D65 }
  ; Day world-map palette group 4 color 5 (CGRAM index $35). BGR555 $7D45, 5-bit RGB (5,10,31).
  ; Red-cleared alternate copy $7D40.
  [49] = { bgr555 = $7D45 }
  ; Day world-map palette group 4 color 6 (CGRAM index $36). BGR555 $7D26, 5-bit RGB (6,9,31).
  ; Red-cleared alternate copy $7D20.
  [50] = { bgr555 = $7D26 }
  ; Day world-map palette group 4 color 7 (CGRAM index $37). BGR555 $7D25, 5-bit RGB (5,9,31).
  ; Red-cleared alternate copy $7D20.
  [51] = { bgr555 = $7D25 }
  ; Day world-map palette group 4 color 8 (CGRAM index $38). BGR555 $7D05, 5-bit RGB (5,8,31).
  ; Red-cleared alternate copy $7D00.
  [52] = { bgr555 = $7D05 }
  ; Day world-map palette group 4 color 9 (CGRAM index $39). BGR555 $7D04, 5-bit RGB (4,8,31).
  ; Red-cleared alternate copy $7D00.
  [53] = { bgr555 = $7D04 }
  ; Day world-map palette group 4 color 10 (CGRAM index $3A). BGR555 $7CE4, 5-bit RGB (4,7,31).
  ; Red-cleared alternate copy $7CE0.
  [54] = { bgr555 = $7CE4 }
  ; Day world-map palette group 4 color 11 (CGRAM index $3B). BGR555 $7CE3, 5-bit RGB (3,7,31).
  ; Red-cleared alternate copy $7CE0.
  [55] = { bgr555 = $7CE3 }
  ; Day world-map palette group 4 color 12 (CGRAM index $3C). BGR555 $7CC3, 5-bit RGB (3,6,31).
  ; Red-cleared alternate copy $7CC0.
  [56] = { bgr555 = $7CC3 }
  ; Day world-map palette group 4 color 13 (CGRAM index $3D). BGR555 $7CC2, 5-bit RGB (2,6,31).
  ; Red-cleared alternate copy $7CC0.
  [57] = { bgr555 = $7CC2 }
  ; Day world-map palette group 4 color 14 (CGRAM index $3E). BGR555 $7CA2, 5-bit RGB (2,5,31).
  ; Red-cleared alternate copy $7CA0.
  [58] = { bgr555 = $7CA2 }
  ; Day world-map palette group 4 color 15 (CGRAM index $3F). BGR555 $7C82, 5-bit RGB (2,4,31).
  ; Red-cleared alternate copy $7C80.
  [59] = { bgr555 = $7C82 }
  ; Day world-map palette group 5 color 1 (CGRAM index $41). BGR555 $3F1B, 5-bit RGB (27,24,15).
  ; Red-cleared alternate copy $3F00.
  [60] = { bgr555 = $3F1B }
  ; Day world-map palette group 5 color 2 (CGRAM index $42). BGR555 $3258, 5-bit RGB (24,18,12).
  ; Red-cleared alternate copy $3240.
  [61] = { bgr555 = $3258 }
  ; Day world-map palette group 5 color 3 (CGRAM index $43). BGR555 $29B3, 5-bit RGB (19,13,10).
  ; Red-cleared alternate copy $29A0.
  [62] = { bgr555 = $29B3 }
  ; Day world-map palette group 5 color 4 (CGRAM index $44). BGR555 $1CE9, 5-bit RGB (9,7,7).
  ; Red-cleared alternate copy $1CE0.
  [63] = { bgr555 = $1CE9 }
  ; Day world-map palette group 5 color 5 (CGRAM index $45). BGR555 $0000, 5-bit RGB (0,0,0).
  ; Red-cleared alternate copy $0000.
  [64] = { bgr555 = $0000 }
  ; Day world-map palette group 5 color 6 (CGRAM index $46). BGR555 $1F30, 5-bit RGB (16,25,7).
  ; Red-cleared alternate copy $1F20.
  [65] = { bgr555 = $1F30 }
  ; Day world-map palette group 5 color 7 (CGRAM index $47). BGR555 $6122, 5-bit RGB (2,9,24).
  ; Red-cleared alternate copy $6120.
  [66] = { bgr555 = $6122 }
  ; Day world-map palette group 5 color 8 (CGRAM index $48). BGR555 $38C2, 5-bit RGB (2,6,14).
  ; Red-cleared alternate copy $38C0.
  [67] = { bgr555 = $38C2 }
  ; Day world-map palette group 5 color 9 (CGRAM index $49). BGR555 $2243, 5-bit RGB (3,18,8).
  ; Red-cleared alternate copy $2240.
  [68] = { bgr555 = $2243 }
  ; Day world-map palette group 5 color 10 (CGRAM index $4A). BGR555 $5B32, 5-bit RGB (18,25,22).
  ; Red-cleared alternate copy $5B20.
  [69] = { bgr555 = $5B32 }
  ; Day world-map palette group 5 color 11 (CGRAM index $4B). BGR555 $2203, 5-bit RGB (3,16,8).
  ; Red-cleared alternate copy $2200.
  [70] = { bgr555 = $2203 }
  ; Day world-map palette group 5 color 12 (CGRAM index $4C). BGR555 $2AA6, 5-bit RGB (6,21,10).
  ; Red-cleared alternate copy $2AA0.
  [71] = { bgr555 = $2AA6 }
  ; Day world-map palette group 5 color 13 (CGRAM index $4D). BGR555 $6376, 5-bit RGB (22,27,24).
  ; Red-cleared alternate copy $6360.
  [72] = { bgr555 = $6376 }
  ; Day world-map palette group 5 color 14 (CGRAM index $4E). BGR555 $6755, 5-bit RGB (21,26,25).
  ; Red-cleared alternate copy $6740.
  [73] = { bgr555 = $6755 }
  ; Day world-map palette group 5 color 15 (CGRAM index $4F). BGR555 $6B35, 5-bit RGB (21,25,26).
  ; Red-cleared alternate copy $6B20.
  [74] = { bgr555 = $6B35 }
  ; Day world-map palette group 6 color 1 (CGRAM index $51). BGR555 $1122, 5-bit RGB (2,9,4).
  ; Red-cleared alternate copy $1120.
  [75] = { bgr555 = $1122 }
  ; Day world-map palette group 6 color 2 (CGRAM index $52). BGR555 $10E2, 5-bit RGB (2,7,4).
  ; Red-cleared alternate copy $10E0.
  [76] = { bgr555 = $10E2 }
  ; Day world-map palette group 6 color 3 (CGRAM index $53). BGR555 $1501, 5-bit RGB (1,8,5).
  ; Red-cleared alternate copy $1500.
  [77] = { bgr555 = $1501 }
  ; Day world-map palette group 6 color 4 (CGRAM index $54). BGR555 $1184, 5-bit RGB (4,12,4).
  ; Red-cleared alternate copy $1180.
  [78] = { bgr555 = $1184 }
  ; Day world-map palette group 6 color 5 (CGRAM index $55). BGR555 $0A08, 5-bit RGB (8,16,2).
  ; Red-cleared alternate copy $0A00.
  [79] = { bgr555 = $0A08 }
  ; Day world-map palette group 6 color 6 (CGRAM index $56). BGR555 $1289, 5-bit RGB (9,20,4).
  ; Red-cleared alternate copy $1280.
  [80] = { bgr555 = $1289 }
  ; Day world-map palette group 6 color 7 (CGRAM index $57). BGR555 $0EEC, 5-bit RGB (12,23,3).
  ; Red-cleared alternate copy $0EE0.
  [81] = { bgr555 = $0EEC }
  ; Day world-map palette group 6 color 8 (CGRAM index $58). BGR555 $16EB, 5-bit RGB (11,23,5).
  ; Red-cleared alternate copy $16E0.
  [82] = { bgr555 = $16EB }
  ; Day world-map palette group 6 color 9 (CGRAM index $59). BGR555 $3F3B, 5-bit RGB (27,25,15).
  ; Red-cleared alternate copy $3F20.
  [83] = { bgr555 = $3F3B }
  ; Day world-map palette group 6 color 10 (CGRAM index $5A). BGR555 $172F, 5-bit RGB (15,25,5).
  ; Red-cleared alternate copy $1720.
  [84] = { bgr555 = $172F }
  ; Day world-map palette group 6 color 11 (CGRAM index $5B). BGR555 $1F30, 5-bit RGB (16,25,7).
  ; Red-cleared alternate copy $1F20.
  [85] = { bgr555 = $1F30 }
  ; Day world-map palette group 6 color 12 (CGRAM index $5C). BGR555 $2331, 5-bit RGB (17,25,8).
  ; Red-cleared alternate copy $2320.
  [86] = { bgr555 = $2331 }
  ; Day world-map palette group 6 color 13 (CGRAM index $5D). BGR555 $2732, 5-bit RGB (18,25,9).
  ; Red-cleared alternate copy $2720.
  [87] = { bgr555 = $2732 }
  ; Day world-map palette group 6 color 14 (CGRAM index $5E). BGR555 $1F2E, 5-bit RGB (14,25,7).
  ; Red-cleared alternate copy $1F20.
  [88] = { bgr555 = $1F2E }
  ; Day world-map palette group 6 color 15 (CGRAM index $5F). BGR555 $1F0D, 5-bit RGB (13,24,7).
  ; Red-cleared alternate copy $1F00.
  [89] = { bgr555 = $1F0D }
  ; Day world-map palette group 7 color 1 (CGRAM index $61). BGR555 $53BD, 5-bit RGB (29,29,20).
  ; Red-cleared alternate copy $53A0.
  [90] = { bgr555 = $53BD }
  ; Day world-map palette group 7 color 2 (CGRAM index $62). BGR555 $7F9B, 5-bit RGB (27,28,31).
  ; Red-cleared alternate copy $7F80.
  [91] = { bgr555 = $7F9B }
  ; Day world-map palette group 7 color 3 (CGRAM index $63). BGR555 $35CE, 5-bit RGB (14,14,13).
  ; Red-cleared alternate copy $35C0.
  [92] = { bgr555 = $35CE }
  ; Day world-map palette group 7 color 4 (CGRAM index $64). BGR555 $6737, 5-bit RGB (23,25,25).
  ; Red-cleared alternate copy $6720.
  [93] = { bgr555 = $6737 }
  ; Day world-map palette group 7 color 5 (CGRAM index $65). BGR555 $4F9D, 5-bit RGB (29,28,19).
  ; Red-cleared alternate copy $4F80.
  [94] = { bgr555 = $4F9D }
  ; Day world-map palette group 7 color 6 (CGRAM index $66). BGR555 $4F58, 5-bit RGB (24,26,19).
  ; Red-cleared alternate copy $4F40.
  [95] = { bgr555 = $4F58 }
  ; Day world-map palette group 7 color 7 (CGRAM index $67). BGR555 $6143, 5-bit RGB (3,10,24).
  ; Red-cleared alternate copy $6140.
  [96] = { bgr555 = $6143 }
  ; Day world-map palette group 7 color 8 (CGRAM index $68). BGR555 $6288, 5-bit RGB (8,20,24).
  ; Red-cleared alternate copy $6280.
  [97] = { bgr555 = $6288 }
  ; Day world-map palette group 7 color 9 (CGRAM index $69). BGR555 $6122, 5-bit RGB (2,9,24).
  ; Red-cleared alternate copy $6120.
  [98] = { bgr555 = $6122 }
  ; Day world-map palette group 7 color 10 (CGRAM index $6A). BGR555 $61C3, 5-bit RGB (3,14,24).
  ; Red-cleared alternate copy $61C0.
  [99] = { bgr555 = $61C3 }
  ; Day world-map palette group 7 color 11 (CGRAM index $6B). BGR555 $2E52, 5-bit RGB (18,18,11).
  ; Red-cleared alternate copy $2E40.
  [100] = { bgr555 = $2E52 }
  ; Day world-map palette group 7 color 12 (CGRAM index $6C). BGR555 $26B1, 5-bit RGB (17,21,9).
  ; Red-cleared alternate copy $26A0.
  [101] = { bgr555 = $26B1 }
  ; Day world-map palette group 7 color 13 (CGRAM index $6D). BGR555 $1F30, 5-bit RGB (16,25,7).
  ; Red-cleared alternate copy $1F20.
  [102] = { bgr555 = $1F30 }
  ; Day world-map palette group 7 color 14 (CGRAM index $6E). BGR555 $0A67, 5-bit RGB (7,19,2).
  ; Red-cleared alternate copy $0A60.
  [103] = { bgr555 = $0A67 }
  ; Day world-map palette group 7 color 15 (CGRAM index $6F). BGR555 $1C45, 5-bit RGB (5,2,7).
  ; Red-cleared alternate copy $1C40.
  [104] = { bgr555 = $1C45 }
  ; Day world-map palette group 8 color 1 (CGRAM index $71). BGR555 $4E0E, 5-bit RGB (14,16,19).
  ; Red-cleared alternate copy $4E00.
  [105] = { bgr555 = $4E0E }
  ; Day world-map palette group 8 color 2 (CGRAM index $72). BGR555 $45ED, 5-bit RGB (13,15,17).
  ; Red-cleared alternate copy $45E0.
  [106] = { bgr555 = $45ED }
  ; Day world-map palette group 8 color 3 (CGRAM index $73). BGR555 $41CB, 5-bit RGB (11,14,16).
  ; Red-cleared alternate copy $41C0.
  [107] = { bgr555 = $41CB }
  ; Day world-map palette group 8 color 4 (CGRAM index $74). BGR555 $3989, 5-bit RGB (9,12,14).
  ; Red-cleared alternate copy $3980.
  [108] = { bgr555 = $3989 }
  ; Day world-map palette group 8 color 5 (CGRAM index $75). BGR555 $3548, 5-bit RGB (8,10,13).
  ; Red-cleared alternate copy $3540.
  [109] = { bgr555 = $3548 }
  ; Day world-map palette group 8 color 6 (CGRAM index $76). BGR555 $3126, 5-bit RGB (6,9,12).
  ; Red-cleared alternate copy $3120.
  [110] = { bgr555 = $3126 }
  ; Day world-map palette group 8 color 7 (CGRAM index $77). BGR555 $2CE4, 5-bit RGB (4,7,11).
  ; Red-cleared alternate copy $2CE0.
  [111] = { bgr555 = $2CE4 }
  ; Day world-map palette group 8 color 8 (CGRAM index $78). BGR555 $28C4, 5-bit RGB (4,6,10).
  ; Red-cleared alternate copy $28C0.
  [112] = { bgr555 = $28C4 }
  ; Day world-map palette group 8 color 9 (CGRAM index $79). BGR555 $24A4, 5-bit RGB (4,5,9).
  ; Red-cleared alternate copy $24A0.
  [113] = { bgr555 = $24A4 }
  ; Day world-map palette group 8 color 10 (CGRAM index $7A). BGR555 $172F, 5-bit RGB (15,25,5).
  ; Red-cleared alternate copy $1720.
  [114] = { bgr555 = $172F }
  ; Day world-map palette group 8 color 11 (CGRAM index $7B). BGR555 $1F30, 5-bit RGB (16,25,7).
  ; Red-cleared alternate copy $1F20.
  [115] = { bgr555 = $1F30 }
  ; Day world-map palette group 8 color 12 (CGRAM index $7C). BGR555 $2331, 5-bit RGB (17,25,8).
  ; Red-cleared alternate copy $2320.
  [116] = { bgr555 = $2331 }
  ; Day world-map palette group 8 color 13 (CGRAM index $7D). BGR555 $2732, 5-bit RGB (18,25,9).
  ; Red-cleared alternate copy $2720.
  [117] = { bgr555 = $2732 }
  ; Day world-map palette group 8 color 14 (CGRAM index $7E). BGR555 $12CA, 5-bit RGB (10,22,4).
  ; Red-cleared alternate copy $12C0.
  [118] = { bgr555 = $12CA }
  ; Day world-map palette group 8 color 15 (CGRAM index $7F). BGR555 $1607, 5-bit RGB (7,16,5).
  ; Red-cleared alternate copy $1600.
  [119] = { bgr555 = $1607 }
  ; Day world-map palette group 9 color 1 (CGRAM index $81). BGR555 $18A7, 5-bit RGB (7,5,6).
  ; Red-cleared alternate copy $18A0.
  [120] = { bgr555 = $18A7 }
  ; Day world-map palette group 9 color 2 (CGRAM index $82). BGR555 $7EB7, 5-bit RGB (23,21,31).
  ; Red-cleared alternate copy $7EA0.
  [121] = { bgr555 = $7EB7 }
  ; Day world-map palette group 9 color 3 (CGRAM index $83). BGR555 $7E34, 5-bit RGB (20,17,31).
  ; Red-cleared alternate copy $7E20.
  [122] = { bgr555 = $7E34 }
  ; Day world-map palette group 9 color 4 (CGRAM index $84). BGR555 $7D8F, 5-bit RGB (15,12,31).
  ; Red-cleared alternate copy $7D80.
  [123] = { bgr555 = $7D8F }
  ; Day world-map palette group 9 color 5 (CGRAM index $85). BGR555 $03FF, 5-bit RGB (31,31,0).
  ; Red-cleared alternate copy $03E0.
  [124] = { bgr555 = $03FF }
  ; Day world-map palette group 9 color 6 (CGRAM index $86). BGR555 $02FC, 5-bit RGB (28,23,0).
  ; Red-cleared alternate copy $02E0.
  [125] = { bgr555 = $02FC }
  ; Day world-map palette group 9 color 7 (CGRAM index $87). BGR555 $0217, 5-bit RGB (23,16,0).
  ; Red-cleared alternate copy $0200.
  [126] = { bgr555 = $0217 }
  ; Day world-map palette group 9 color 8 (CGRAM index $88). BGR555 $4FEF, 5-bit RGB (15,31,19).
  ; Red-cleared alternate copy $4FE0.
  [127] = { bgr555 = $4FEF }
  ; Day world-map palette group 9 color 9 (CGRAM index $89). BGR555 $3749, 5-bit RGB (9,26,13).
  ; Red-cleared alternate copy $3740.
  [128] = { bgr555 = $3749 }
  ; Day world-map palette group 9 color 10 (CGRAM index $8A). BGR555 $25E2, 5-bit RGB (2,15,9).
  ; Red-cleared alternate copy $25E0.
  [129] = { bgr555 = $25E2 }
  ; Day world-map palette group 9 color 11 (CGRAM index $8B). BGR555 $6BFF, 5-bit RGB (31,31,26).
  ; Red-cleared alternate copy $6BE0.
  [130] = { bgr555 = $6BFF }
  ; Day world-map palette group 9 color 12 (CGRAM index $8C). BGR555 $5F59, 5-bit RGB (25,26,23).
  ; Red-cleared alternate copy $5F40.
  [131] = { bgr555 = $5F59 }
  ; Day world-map palette group 9 color 13 (CGRAM index $8D). BGR555 $4ED5, 5-bit RGB (21,22,19).
  ; Red-cleared alternate copy $4EC0.
  [132] = { bgr555 = $4ED5 }
  ; Day world-map palette group 9 color 14 (CGRAM index $8E). BGR555 $779A, 5-bit RGB (26,28,29).
  ; Red-cleared alternate copy $7780.
  [133] = { bgr555 = $779A }
  ; Day world-map palette group 9 color 15 (CGRAM index $8F). BGR555 $5ED5, 5-bit RGB (21,22,23).
  ; Red-cleared alternate copy $5EC0.
  [134] = { bgr555 = $5ED5 }
  ; Day world-map palette group 10 color 1 (CGRAM index $91). BGR555 $2627, 5-bit RGB (7,17,9).
  ; Red-cleared alternate copy $2620.
  [135] = { bgr555 = $2627 }
  ; Day world-map palette group 10 color 2 (CGRAM index $92). BGR555 $1ECA, 5-bit RGB (10,22,7).
  ; Red-cleared alternate copy $1EC0.
  [136] = { bgr555 = $1ECA }
  ; Day world-map palette group 10 color 3 (CGRAM index $93). BGR555 $1F30, 5-bit RGB (16,25,7).
  ; Red-cleared alternate copy $1F20.
  [137] = { bgr555 = $1F30 }
  ; Day world-map palette group 10 color 4 (CGRAM index $94). BGR555 $67FF, 5-bit RGB (31,31,25).
  ; Red-cleared alternate copy $67E0.
  [138] = { bgr555 = $67FF }
  ; Day world-map palette group 10 color 5 (CGRAM index $95). BGR555 $22BA, 5-bit RGB (26,21,8).
  ; Red-cleared alternate copy $22A0.
  [139] = { bgr555 = $22BA }
  ; Day world-map palette group 10 color 6 (CGRAM index $96). BGR555 $4B19, 5-bit RGB (25,24,18).
  ; Red-cleared alternate copy $4B00.
  [140] = { bgr555 = $4B19 }
  ; Day world-map palette group 10 color 7 (CGRAM index $97). BGR555 $3A75, 5-bit RGB (21,19,14).
  ; Red-cleared alternate copy $3A60.
  [141] = { bgr555 = $3A75 }
  ; Day world-map palette group 10 color 8 (CGRAM index $98). BGR555 $15B5, 5-bit RGB (21,13,5).
  ; Red-cleared alternate copy $15A0.
  [142] = { bgr555 = $15B5 }
  ; Day world-map palette group 10 color 9 (CGRAM index $99). BGR555 $29BD, 5-bit RGB (29,13,10).
  ; Red-cleared alternate copy $29A0.
  [143] = { bgr555 = $29BD }
  ; Day world-map palette group 10 color 10 (CGRAM index $9A). BGR555 $1CF2, 5-bit RGB (18,7,7).
  ; Red-cleared alternate copy $1CE0.
  [144] = { bgr555 = $1CF2 }
  ; Day world-map palette group 10 color 11 (CGRAM index $9B). BGR555 $318D, 5-bit RGB (13,12,12).
  ; Red-cleared alternate copy $3180.
  [145] = { bgr555 = $318D }
  ; Day world-map palette group 10 color 12 (CGRAM index $9C). BGR555 $2D09, 5-bit RGB (9,8,11).
  ; Red-cleared alternate copy $2D00.
  [146] = { bgr555 = $2D09 }
  ; Day world-map palette group 10 color 13 (CGRAM index $9D). BGR555 $2DDF, 5-bit RGB (31,14,11).
  ; Red-cleared alternate copy $2DC0.
  [147] = { bgr555 = $2DDF }
  ; Day world-map palette group 10 color 14 (CGRAM index $9E). BGR555 $6109, 5-bit RGB (9,8,24).
  ; Red-cleared alternate copy $6100.
  [148] = { bgr555 = $6109 }
  ; Day world-map palette group 10 color 15 (CGRAM index $9F). BGR555 $7D4A, 5-bit RGB (10,10,31).
  ; Red-cleared alternate copy $7D40.
  [149] = { bgr555 = $7D4A }
  ; Day world-map palette group 11 color 1 (CGRAM index $A1). BGR555 $4A72, 5-bit RGB (18,19,18).
  ; Red-cleared alternate copy $4A60.
  [150] = { bgr555 = $4A72 }
  ; Day world-map palette group 11 color 2 (CGRAM index $A2). BGR555 $420F, 5-bit RGB (15,16,16).
  ; Red-cleared alternate copy $4200.
  [151] = { bgr555 = $420F }
  ; Day world-map palette group 11 color 3 (CGRAM index $A3). BGR555 $39CC, 5-bit RGB (12,14,14).
  ; Red-cleared alternate copy $39C0.
  [152] = { bgr555 = $39CC }
  ; Day world-map palette group 11 color 4 (CGRAM index $A4). BGR555 $2D69, 5-bit RGB (9,11,11).
  ; Red-cleared alternate copy $2D60.
  [153] = { bgr555 = $2D69 }
  ; Day world-map palette group 11 color 5 (CGRAM index $A5). BGR555 $2508, 5-bit RGB (8,8,9).
  ; Red-cleared alternate copy $2500.
  [154] = { bgr555 = $2508 }
  ; Day world-map palette group 11 color 6 (CGRAM index $A6). BGR555 $3F7A, 5-bit RGB (26,27,15).
  ; Red-cleared alternate copy $3F60.
  [155] = { bgr555 = $3F7A }
  ; Day world-map palette group 11 color 7 (CGRAM index $A7). BGR555 $1F30, 5-bit RGB (16,25,7).
  ; Red-cleared alternate copy $1F20.
  [156] = { bgr555 = $1F30 }
  ; Day world-map palette group 11 color 8 (CGRAM index $A8). BGR555 $2F56, 5-bit RGB (22,26,11).
  ; Red-cleared alternate copy $2F40.
  [157] = { bgr555 = $2F56 }
  ; Day world-map palette group 11 color 9 (CGRAM index $A9). BGR555 $4FBD, 5-bit RGB (29,29,19).
  ; Red-cleared alternate copy $4FA0.
  [158] = { bgr555 = $4FBD }
  ; Day world-map palette group 11 color 10 (CGRAM index $AA). BGR555 $4F9D, 5-bit RGB (29,28,19).
  ; Red-cleared alternate copy $4F80.
  [159] = { bgr555 = $4F9D }
  ; Day world-map palette group 11 color 11 (CGRAM index $AB). BGR555 $61CE, 5-bit RGB (14,14,24).
  ; Red-cleared alternate copy $61C0.
  [160] = { bgr555 = $61CE }
  ; Day world-map palette group 11 color 12 (CGRAM index $AC). BGR555 $5DAD, 5-bit RGB (13,13,23).
  ; Red-cleared alternate copy $5DA0.
  [161] = { bgr555 = $5DAD }
  ; Day world-map palette group 11 color 13 (CGRAM index $AD). BGR555 $5D6A, 5-bit RGB (10,11,23).
  ; Red-cleared alternate copy $5D60.
  [162] = { bgr555 = $5D6A }
  ; Day world-map palette group 11 color 14 (CGRAM index $AE). BGR555 $6123, 5-bit RGB (3,9,24).
  ; Red-cleared alternate copy $6120.
  [163] = { bgr555 = $6123 }
  ; Day world-map palette group 11 color 15 (CGRAM index $AF). BGR555 $5D48, 5-bit RGB (8,10,23).
  ; Red-cleared alternate copy $5D40.
  [164] = { bgr555 = $5D48 }
  ; Day world-map palette group 12 color 1 (CGRAM index $B1). BGR555 $45ED, 5-bit RGB (13,15,17).
  ; Red-cleared alternate copy $45E0.
  [165] = { bgr555 = $45ED }
  ; Day world-map palette group 12 color 2 (CGRAM index $B2). BGR555 $41CB, 5-bit RGB (11,14,16).
  ; Red-cleared alternate copy $41C0.
  [166] = { bgr555 = $41CB }
  ; Day world-map palette group 12 color 3 (CGRAM index $B3). BGR555 $3969, 5-bit RGB (9,11,14).
  ; Red-cleared alternate copy $3960.
  [167] = { bgr555 = $3969 }
  ; Day world-map palette group 12 color 4 (CGRAM index $B4). BGR555 $3148, 5-bit RGB (8,10,12).
  ; Red-cleared alternate copy $3140.
  [168] = { bgr555 = $3148 }
  ; Day world-map palette group 12 color 5 (CGRAM index $B5). BGR555 $28E6, 5-bit RGB (6,7,10).
  ; Red-cleared alternate copy $28E0.
  [169] = { bgr555 = $28E6 }
  ; Day world-map palette group 12 color 6 (CGRAM index $B6). BGR555 $24C5, 5-bit RGB (5,6,9).
  ; Red-cleared alternate copy $24C0.
  [170] = { bgr555 = $24C5 }
  ; Day world-map palette group 12 color 7 (CGRAM index $B7). BGR555 $6376, 5-bit RGB (22,27,24).
  ; Red-cleared alternate copy $6360.
  [171] = { bgr555 = $6376 }
  ; Day world-map palette group 12 color 8 (CGRAM index $B8). BGR555 $6755, 5-bit RGB (21,26,25).
  ; Red-cleared alternate copy $6740.
  [172] = { bgr555 = $6755 }
  ; Day world-map palette group 12 color 9 (CGRAM index $B9). BGR555 $6B35, 5-bit RGB (21,25,26).
  ; Red-cleared alternate copy $6B20.
  [173] = { bgr555 = $6B35 }
  ; Day world-map palette group 12 color 10 (CGRAM index $BA). BGR555 $66F1, 5-bit RGB (17,23,25).
  ; Red-cleared alternate copy $66E0.
  [174] = { bgr555 = $66F1 }
  ; Day world-map palette group 12 color 11 (CGRAM index $BB). BGR555 $566F, 5-bit RGB (15,19,21).
  ; Red-cleared alternate copy $5660.
  [175] = { bgr555 = $566F }
  ; Day world-map palette group 12 color 12 (CGRAM index $BC). BGR555 $4F9D, 5-bit RGB (29,28,19).
  ; Red-cleared alternate copy $4F80.
  [176] = { bgr555 = $4F9D }
  ; Day world-map palette group 12 color 13 (CGRAM index $BD). BGR555 $4F9C, 5-bit RGB (28,28,19).
  ; Red-cleared alternate copy $4F80.
  [177] = { bgr555 = $4F9C }
  ; Day world-map palette group 12 color 14 (CGRAM index $BE). BGR555 $53BD, 5-bit RGB (29,29,20).
  ; Red-cleared alternate copy $53A0.
  [178] = { bgr555 = $53BD }
  ; Day world-map palette group 12 color 15 (CGRAM index $BF). BGR555 $4AF7, 5-bit RGB (23,23,18).
  ; Red-cleared alternate copy $4AE0.
  [179] = { bgr555 = $4AF7 }
  ; Day world-map palette group 13 color 1 (CGRAM index $C1). BGR555 $2268, 5-bit RGB (8,19,8).
  ; Red-cleared alternate copy $2260.
  [180] = { bgr555 = $2268 }
  ; Day world-map palette group 13 color 2 (CGRAM index $C2). BGR555 $1EEE, 5-bit RGB (14,23,7).
  ; Red-cleared alternate copy $1EE0.
  [181] = { bgr555 = $1EEE }
  ; Day world-map palette group 13 color 3 (CGRAM index $C3). BGR555 $1F30, 5-bit RGB (16,25,7).
  ; Red-cleared alternate copy $1F20.
  [182] = { bgr555 = $1F30 }
  ; Day world-map palette group 13 color 4 (CGRAM index $C4). BGR555 $5D02, 5-bit RGB (2,8,23).
  ; Red-cleared alternate copy $5D00.
  [183] = { bgr555 = $5D02 }
  ; Day world-map palette group 13 color 5 (CGRAM index $C5). BGR555 $6143, 5-bit RGB (3,10,24).
  ; Red-cleared alternate copy $6140.
  [184] = { bgr555 = $6143 }
  ; Day world-map palette group 13 color 6 (CGRAM index $C6). BGR555 $6122, 5-bit RGB (2,9,24).
  ; Red-cleared alternate copy $6120.
  [185] = { bgr555 = $6122 }
  ; Day world-map palette group 13 color 7 (CGRAM index $C7). BGR555 $6164, 5-bit RGB (4,11,24).
  ; Red-cleared alternate copy $6160.
  [186] = { bgr555 = $6164 }
  ; Day world-map palette group 13 color 8 (CGRAM index $C8). BGR555 $22BC, 5-bit RGB (28,21,8).
  ; Red-cleared alternate copy $22A0.
  [187] = { bgr555 = $22BC }
  ; Day world-map palette group 13 color 9 (CGRAM index $C9). BGR555 $1E16, 5-bit RGB (22,16,7).
  ; Red-cleared alternate copy $1E00.
  [188] = { bgr555 = $1E16 }
  ; Day world-map palette group 13 color 10 (CGRAM index $CA). BGR555 $6963, 5-bit RGB (3,11,26).
  ; Red-cleared alternate copy $6960.
  [189] = { bgr555 = $6963 }
  ; Day world-map palette group 13 color 11 (CGRAM index $CB). BGR555 $6627, 5-bit RGB (7,17,25).
  ; Red-cleared alternate copy $6620.
  [190] = { bgr555 = $6627 }
  ; Day world-map palette group 13 color 12 (CGRAM index $CC). BGR555 $69A3, 5-bit RGB (3,13,26).
  ; Red-cleared alternate copy $69A0.
  [191] = { bgr555 = $69A3 }
  ; Day world-map palette group 13 color 13 (CGRAM index $CD). BGR555 $6ECA, 5-bit RGB (10,22,27).
  ; Red-cleared alternate copy $6EC0.
  [192] = { bgr555 = $6ECA }
  ; Day world-map palette group 13 color 14 (CGRAM index $CE). BGR555 $65E6, 5-bit RGB (6,15,25).
  ; Red-cleared alternate copy $65E0.
  [193] = { bgr555 = $65E6 }
  ; Day world-map palette group 13 color 15 (CGRAM index $CF). BGR555 $6F16, 5-bit RGB (22,24,27).
  ; Red-cleared alternate copy $6F00.
  [194] = { bgr555 = $6F16 }
endDataStructs

FlammieFlightComponentsPrimaryPalette:
  ; WorldDayColorWords[195]. Day world-map palette group 14 color 1 (CGRAM index $D1). BGR555 $194C,
  ; 5-bit RGB (12,10,6). Red-cleared alternate copy $1940. This word is also the matching
  ; FlammieFlightComponentsPrimaryPalette entry.
  ; WorldDayColorWords[196]. Day world-map palette group 14 color 2 (CGRAM index $D2). BGR555 $2236,
  ; 5-bit RGB (22,17,8). Red-cleared alternate copy $2220. This word is also the matching
  ; FlammieFlightComponentsPrimaryPalette entry.
  ; WorldDayColorWords[197]. Day world-map palette group 14 color 3 (CGRAM index $D3). BGR555 $367C,
  ; 5-bit RGB (28,19,13). Red-cleared alternate copy $3660. This word is also the matching
  ; FlammieFlightComponentsPrimaryPalette entry.
  ; WorldDayColorWords[198]. Day world-map palette group 14 color 4 (CGRAM index $D4). BGR555 $42DF,
  ; 5-bit RGB (31,22,16). Red-cleared alternate copy $42C0. This word is also the matching
  ; FlammieFlightComponentsPrimaryPalette entry.
  ; WorldDayColorWords[199]. Day world-map palette group 14 color 5 (CGRAM index $D5). BGR555 $5B5F,
  ; 5-bit RGB (31,26,22). Red-cleared alternate copy $5B40. This word is also the matching
  ; FlammieFlightComponentsPrimaryPalette entry.
  ; WorldDayColorWords[200]. Day world-map palette group 14 color 6 (CGRAM index $D6). BGR555 $7FFF,
  ; 5-bit RGB (31,31,31). Red-cleared alternate copy $7FE0. This word is also the matching
  ; FlammieFlightComponentsPrimaryPalette entry.
  ; WorldDayColorWords[201]. Day world-map palette group 14 color 7 (CGRAM index $D7). BGR555 $0080,
  ; 5-bit RGB (0,4,0). Red-cleared alternate copy $0080. This word is also the matching
  ; FlammieFlightComponentsPrimaryPalette entry.
  ; WorldDayColorWords[202]. Day world-map palette group 14 color 8 (CGRAM index $D8). BGR555 $489F,
  ; 5-bit RGB (31,4,18). Red-cleared alternate copy $4880. This word is also the matching
  ; FlammieFlightComponentsPrimaryPalette entry.
  ; WorldDayColorWords[203]. Day world-map palette group 14 color 9 (CGRAM index $D9). BGR555 $49DF,
  ; 5-bit RGB (31,14,18). Red-cleared alternate copy $49C0. This word is also the matching
  ; FlammieFlightComponentsPrimaryPalette entry.
  ; WorldDayColorWords[204]. Day world-map palette group 14 color 10 (CGRAM index $DA). BGR555
  ; $7E00, 5-bit RGB (0,16,31). Red-cleared alternate copy $7E00. This word is also the matching
  ; FlammieFlightComponentsPrimaryPalette entry.
  ; WorldDayColorWords[205]. Day world-map palette group 14 color 11 (CGRAM index $DB). BGR555
  ; $23E0, 5-bit RGB (0,31,8). Red-cleared alternate copy $23E0. This word is also the matching
  ; FlammieFlightComponentsPrimaryPalette entry.
  ; WorldDayColorWords[206]. Day world-map palette group 14 color 12 (CGRAM index $DC). BGR555
  ; $01B8, 5-bit RGB (24,13,0). Red-cleared alternate copy $01A0. This word is also the matching
  ; FlammieFlightComponentsPrimaryPalette entry.
  ; WorldDayColorWords[207]. Day world-map palette group 14 color 13 (CGRAM index $DD). BGR555
  ; $021F, 5-bit RGB (31,16,0). Red-cleared alternate copy $0200. This word is also the matching
  ; FlammieFlightComponentsPrimaryPalette entry.
  ; WorldDayColorWords[208]. Day world-map palette group 14 color 14 (CGRAM index $DE). BGR555
  ; $02FF, 5-bit RGB (31,23,0). Red-cleared alternate copy $02E0. This word is also the matching
  ; FlammieFlightComponentsPrimaryPalette entry.
  ; WorldDayColorWords[209]. Day world-map palette group 14 color 15 (CGRAM index $DF). BGR555
  ; $03FF, 5-bit RGB (31,31,0). Red-cleared alternate copy $03E0. This word is also the matching
  ; FlammieFlightComponentsPrimaryPalette entry.
  includeAsset("../assets/palettes/rom-palettes.json", "som.palette.bgr555", palette: "C67F86")

dataStructs WorldDayColorWords
  ; Day world-map palette group 15 color 1 (CGRAM index $E1). BGR555 $0000, 5-bit RGB (0,0,0).
  ; Red-cleared alternate copy $0000.
  [210] = { bgr555 = $0000 }
  ; Day world-map palette group 15 color 2 (CGRAM index $E2). BGR555 $0000, 5-bit RGB (0,0,0).
  ; Red-cleared alternate copy $0000.
  [211] = { bgr555 = $0000 }
  ; Day world-map palette group 15 color 3 (CGRAM index $E3). BGR555 $0000, 5-bit RGB (0,0,0).
  ; Red-cleared alternate copy $0000.
  [212] = { bgr555 = $0000 }
  ; Day world-map palette group 15 color 4 (CGRAM index $E4). BGR555 $0000, 5-bit RGB (0,0,0).
  ; Red-cleared alternate copy $0000.
  [213] = { bgr555 = $0000 }
  ; Day world-map palette group 15 color 5 (CGRAM index $E5). BGR555 $0000, 5-bit RGB (0,0,0).
  ; Red-cleared alternate copy $0000.
  [214] = { bgr555 = $0000 }
  ; Day world-map palette group 15 color 6 (CGRAM index $E6). BGR555 $0000, 5-bit RGB (0,0,0).
  ; Red-cleared alternate copy $0000.
  [215] = { bgr555 = $0000 }
  ; Day world-map palette group 15 color 7 (CGRAM index $E7). BGR555 $0000, 5-bit RGB (0,0,0).
  ; Red-cleared alternate copy $0000.
  [216] = { bgr555 = $0000 }
  ; Day world-map palette group 15 color 8 (CGRAM index $E8). BGR555 $0000, 5-bit RGB (0,0,0).
  ; Red-cleared alternate copy $0000.
  [217] = { bgr555 = $0000 }
  ; Day world-map palette group 15 color 9 (CGRAM index $E9). BGR555 $0000, 5-bit RGB (0,0,0).
  ; Red-cleared alternate copy $0000.
  [218] = { bgr555 = $0000 }
  ; Day world-map palette group 15 color 10 (CGRAM index $EA). BGR555 $0000, 5-bit RGB (0,0,0).
  ; Red-cleared alternate copy $0000.
  [219] = { bgr555 = $0000 }
  ; Day world-map palette group 15 color 11 (CGRAM index $EB). BGR555 $0000, 5-bit RGB (0,0,0).
  ; Red-cleared alternate copy $0000.
  [220] = { bgr555 = $0000 }
  ; Day world-map palette group 15 color 12 (CGRAM index $EC). BGR555 $0000, 5-bit RGB (0,0,0).
  ; Red-cleared alternate copy $0000.
  [221] = { bgr555 = $0000 }
  ; Day world-map palette group 15 color 13 (CGRAM index $ED). BGR555 $0000, 5-bit RGB (0,0,0).
  ; Red-cleared alternate copy $0000.
  [222] = { bgr555 = $0000 }
  ; Day world-map palette group 15 color 14 (CGRAM index $EE). BGR555 $0000, 5-bit RGB (0,0,0).
  ; Red-cleared alternate copy $0000.
  [223] = { bgr555 = $0000 }
endDataStructs

; One starting-bank bit per row, least significant first. Zero selects C6 and one selects C7. Its first two bytes also supply the final day-palette color.
WorldMapRowSourceBanks:
  includeAsset("../assets/images/world/flammie-overview-tile-ids.png", "som.world.rows", layout: "../assets/images/world/flight-world-rows.layout.json", output: "bankBits")

; 512 little-endian row offsets derived from the encoded atlas. Shared rows use the same bank and offset.
WorldMapRowOffsets:
  includeAsset("../assets/images/world/flammie-overview-tile-ids.png", "som.world.rows", layout: "../assets/images/world/flight-world-rows.layout.json", output: "offsets")

; First part of the world tile grid, compressed one 512-tile row at a time. In the original map row 357 crosses the bank boundary.
WorldMapRowStream:
  includeAsset("../assets/images/world/flammie-overview-tile-ids.png", "som.world.rows", layout: "../assets/images/world/flight-world-rows.layout.json", output: "firstBank")
