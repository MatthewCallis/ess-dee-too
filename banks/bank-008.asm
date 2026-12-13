; Generated bank 008.

org $C80000

; Room header byte 4 selects one of 32 camera presets with its low five bits.
; Two bits per axis choose the BG1/BG2 motion modes. Rate and phase nibbles control each layer.
; Current room headers select $00-$13. The remaining twelve addressable records contain $FF.
dataStructs RoomCameraPresets: RoomCameraSetupRecord count 32 firstindex 0
  [0] = { axis_scales = $AA, bg1_rates = $00, bg2_rates = $00, phase_nibbles = $00 }
  [1] = { axis_scales = $AA, bg1_rates = $00, bg2_rates = $91, phase_nibbles = $00 }
  [2] = { axis_scales = $AA, bg1_rates = $00, bg2_rates = $0B, phase_nibbles = $00 }
  [3] = { axis_scales = $AA, bg1_rates = $00, bg2_rates = $B0, phase_nibbles = $00 }
  [4] = { axis_scales = $AA, bg1_rates = $00, bg2_rates = $30, phase_nibbles = $00 }
  [5] = { axis_scales = $0A, bg1_rates = $00, bg2_rates = $88, phase_nibbles = $00 }
  [6] = { axis_scales = $5A, bg1_rates = $00, bg2_rates = $00, phase_nibbles = $00 }
  [7] = { axis_scales = $FA, bg1_rates = $00, bg2_rates = $22, phase_nibbles = $00 }
  [8] = { axis_scales = $AF, bg1_rates = $22, bg2_rates = $00, phase_nibbles = $00 }
  [9] = { axis_scales = $AF, bg1_rates = $28, bg2_rates = $00, phase_nibbles = $00 }
  [10] = { axis_scales = $FA, bg1_rates = $00, bg2_rates = $00, phase_nibbles = $00 }
  [11] = { axis_scales = $55, bg1_rates = $00, bg2_rates = $00, phase_nibbles = $00 }
  [12] = { axis_scales = $AA, bg1_rates = $00, bg2_rates = $04, phase_nibbles = $00 }
  [13] = { axis_scales = $AA, bg1_rates = $00, bg2_rates = $0C, phase_nibbles = $00 }
  [14] = { axis_scales = $0A, bg1_rates = $00, bg2_rates = $00, phase_nibbles = $00 }
  [15] = { axis_scales = $5A, bg1_rates = $00, bg2_rates = $09, phase_nibbles = $00 }
  [16] = { axis_scales = $5A, bg1_rates = $00, bg2_rates = $01, phase_nibbles = $00 }
  [17] = { axis_scales = $5A, bg1_rates = $00, bg2_rates = $00, phase_nibbles = $00 }
  [18] = { axis_scales = $AA, bg1_rates = $00, bg2_rates = $00, phase_nibbles = $00 }
  [19] = { axis_scales = $5A, bg1_rates = $00, bg2_rates = $00, phase_nibbles = $00 }
  [20] = { axis_scales = $FF, bg1_rates = $FF, bg2_rates = $FF, phase_nibbles = $FF }
  [21] = { axis_scales = $FF, bg1_rates = $FF, bg2_rates = $FF, phase_nibbles = $FF }
  [22] = { axis_scales = $FF, bg1_rates = $FF, bg2_rates = $FF, phase_nibbles = $FF }
  [23] = { axis_scales = $FF, bg1_rates = $FF, bg2_rates = $FF, phase_nibbles = $FF }
  [24] = { axis_scales = $FF, bg1_rates = $FF, bg2_rates = $FF, phase_nibbles = $FF }
  [25] = { axis_scales = $FF, bg1_rates = $FF, bg2_rates = $FF, phase_nibbles = $FF }
  [26] = { axis_scales = $FF, bg1_rates = $FF, bg2_rates = $FF, phase_nibbles = $FF }
  [27] = { axis_scales = $FF, bg1_rates = $FF, bg2_rates = $FF, phase_nibbles = $FF }
  [28] = { axis_scales = $FF, bg1_rates = $FF, bg2_rates = $FF, phase_nibbles = $FF }
  [29] = { axis_scales = $FF, bg1_rates = $FF, bg2_rates = $FF, phase_nibbles = $FF }
  [30] = { axis_scales = $FF, bg1_rates = $FF, bg2_rates = $FF, phase_nibbles = $FF }
  [31] = { axis_scales = $FF, bg1_rates = $FF, bg2_rates = $FF, phase_nibbles = $FF }
endDataStructs

; The five-bit selector ends at $1F. This separate $80-byte fill precedes the display table.
  fillWith($FF, $0080)

; Room_LoadDisplayConfiguration indexes 64 nine-byte records and writes MOSAIC, TM, TS, CGADSUB
; and the BGR555 backdrop. CGWSEL selects the subscreen. Two overlapping word loads copy offsets
; 4-5 into DP $24-$25 and offsets 5-6 into DP $25-$26. Their later display effect is unresolved.
dataStructs RoomDisplayConfigurations
  ; MOSAIC $00 (1px on no layers). TM BG1+BG2+BG3+OBJ. TS none. CGADSUB add no sources. Backdrop
  ; BGR555 $0000. 130 room headers select it.
  [0] = { mosaic = $00, main_layers = $17, sub_layers = $00, color_math = $00,
    unresolved_04 = $17, unresolved_05 = $10, unresolved_06 = $7F, backdrop = $0000 }
  ; MOSAIC $00 (1px on no layers). TM BG1+BG2+BG3+OBJ. TS BG1+OBJ. CGADSUB add BG2 + half
  ; intensity. Backdrop BGR555 $1146. 17 room headers select it.
  [1] = { mosaic = $00, main_layers = $17, sub_layers = $11, color_math = $42,
    unresolved_04 = $17, unresolved_05 = $10, unresolved_06 = $7F, backdrop = $1146 }
  ; MOSAIC $00 (1px on no layers). TM BG1+BG2+BG3+BG4+OBJ. TS BG2. CGADSUB add BG1 + half
  ; intensity. Backdrop BGR555 $0000. 61 room headers select it.
  [2] = { mosaic = $00, main_layers = $1F, sub_layers = $02, color_math = $41,
    unresolved_04 = $15, unresolved_05 = $02, unresolved_06 = $7F, backdrop = $0000 }
  ; MOSAIC $00 (1px on no layers). TM BG1+BG2+BG3+OBJ. TS BG2. CGADSUB add BG1. Backdrop BGR555
  ; $0000. 10 room headers select it.
  [3] = { mosaic = $00, main_layers = $17, sub_layers = $02, color_math = $01,
    unresolved_04 = $17, unresolved_05 = $02, unresolved_06 = $7F, backdrop = $0000 }
  ; MOSAIC $00 (1px on no layers). TM BG1+BG2+BG3+BG4+OBJ. TS BG2. CGADSUB add BG1 + half
  ; intensity. Backdrop BGR555 $1146. 28 room headers select it.
  [4] = { mosaic = $00, main_layers = $1F, sub_layers = $02, color_math = $41,
    unresolved_04 = $15, unresolved_05 = $02, unresolved_06 = $7F, backdrop = $1146 }
  ; MOSAIC $00 (1px on no layers). TM BG1+BG2+BG3+OBJ. TS BG1+OBJ. CGADSUB add BG2. Backdrop
  ; BGR555 $0000. 5 room headers select it.
  [5] = { mosaic = $00, main_layers = $17, sub_layers = $11, color_math = $02,
    unresolved_04 = $17, unresolved_05 = $10, unresolved_06 = $7F, backdrop = $0000 }
  ; MOSAIC $12 (3px on BG1). TM BG1+BG2+BG3+OBJ. TS BG1+OBJ. CGADSUB add BG2 + half intensity.
  ; Backdrop BGR555 $0000. 17 room headers select it.
  [6] = { mosaic = $12, main_layers = $17, sub_layers = $11, color_math = $42,
    unresolved_04 = $17, unresolved_05 = $10, unresolved_06 = $7F, backdrop = $0000 }
  ; MOSAIC $00 (1px on no layers). TM BG1+BG2+BG3+OBJ. TS BG2+OBJ. CGADSUB subtract
  ; BG1+backdrop. Backdrop BGR555 $1146. No current room asset header selects it.
  [7] = { mosaic = $00, main_layers = $17, sub_layers = $12, color_math = $A1,
    unresolved_04 = $17, unresolved_05 = $10, unresolved_06 = $7F, backdrop = $1146 }
  ; MOSAIC $11 (2px on BG1). TM BG1+BG2+BG3+OBJ. TS BG2+OBJ. CGADSUB add BG1. Backdrop BGR555
  ; $0000. 10 room headers select it.
  [8] = { mosaic = $11, main_layers = $17, sub_layers = $12, color_math = $01,
    unresolved_04 = $17, unresolved_05 = $10, unresolved_06 = $7F, backdrop = $0000 }
  ; MOSAIC $00 (1px on no layers). TM BG1+BG2+BG3+OBJ. TS none. CGADSUB add no sources. Backdrop
  ; BGR555 $728C. 4 room headers select it.
  [9] = { mosaic = $00, main_layers = $17, sub_layers = $00, color_math = $00,
    unresolved_04 = $17, unresolved_05 = $10, unresolved_06 = $7F, backdrop = $728C }
  ; MOSAIC $00 (1px on no layers). TM BG1+BG2+BG3+OBJ. TS BG2+OBJ. CGADSUB add BG1 + half
  ; intensity. Backdrop BGR555 $0000. 5 room headers select it.
  [10] = { mosaic = $00, main_layers = $17, sub_layers = $12, color_math = $41,
    unresolved_04 = $16, unresolved_05 = $04, unresolved_06 = $7F, backdrop = $0000 }
  ; MOSAIC $00 (1px on no layers). TM BG1+BG3+OBJ. TS BG2. CGADSUB add BG1 + half intensity.
  ; Backdrop BGR555 $0000. 1 room headers select it.
  [11] = { mosaic = $00, main_layers = $15, sub_layers = $02, color_math = $41,
    unresolved_04 = $17, unresolved_05 = $10, unresolved_06 = $7F, backdrop = $0000 }
  ; MOSAIC $00 (1px on no layers). TM BG1+BG3+OBJ. TS none. CGADSUB add no sources. Backdrop
  ; BGR555 $1146. No current room asset header selects it.
  [12] = { mosaic = $00, main_layers = $15, sub_layers = $00, color_math = $00,
    unresolved_04 = $15, unresolved_05 = $10, unresolved_06 = $7D, backdrop = $1146 }
  ; MOSAIC $00 (1px on no layers). TM BG1+BG2+BG3+OBJ. TS BG1+OBJ. CGADSUB add BG2 + half
  ; intensity. Backdrop BGR555 $0000. 48 room headers select it.
  [13] = { mosaic = $00, main_layers = $17, sub_layers = $11, color_math = $42,
    unresolved_04 = $17, unresolved_05 = $10, unresolved_06 = $7F, backdrop = $0000 }
  ; MOSAIC $00 (1px on no layers). TM BG1+OBJ. TS OBJ. CGADSUB add BG1 + half intensity.
  ; Backdrop BGR555 $0000. 2 room headers select it.
  [14] = { mosaic = $00, main_layers = $11, sub_layers = $10, color_math = $41,
    unresolved_04 = $17, unresolved_05 = $10, unresolved_06 = $7F, backdrop = $0000 }
  ; MOSAIC $00 (1px on no layers). TM BG1+BG2+BG3+OBJ. TS none. CGADSUB add no sources. Backdrop
  ; BGR555 $6F90. 2 room headers select it.
  [15] = { mosaic = $00, main_layers = $17, sub_layers = $00, color_math = $00,
    unresolved_04 = $17, unresolved_05 = $10, unresolved_06 = $7F, backdrop = $6F90 }
  ; MOSAIC $00 (1px on no layers). TM BG1+BG2+BG3+OBJ. TS BG2+OBJ. CGADSUB add BG1 + half
  ; intensity. Backdrop BGR555 $0000. 5 room headers select it.
  [16] = { mosaic = $00, main_layers = $17, sub_layers = $12, color_math = $41,
    unresolved_04 = $17, unresolved_05 = $10, unresolved_06 = $7F, backdrop = $0000 }
  ; MOSAIC $00 (1px on no layers). TM BG1+BG2+BG3+OBJ. TS BG1+OBJ. CGADSUB add BG2 + half
  ; intensity. Backdrop BGR555 $6F90. 4 room headers select it.
  [17] = { mosaic = $00, main_layers = $17, sub_layers = $11, color_math = $42,
    unresolved_04 = $17, unresolved_05 = $10, unresolved_06 = $7F, backdrop = $6F90 }
  ; MOSAIC $00 (1px on no layers). TM BG1+BG2+BG3+OBJ. TS BG2. CGADSUB add OBJ. Backdrop BGR555
  ; $2DFD. 1 room headers select it.
  [18] = { mosaic = $00, main_layers = $17, sub_layers = $02, color_math = $10,
    unresolved_04 = $17, unresolved_05 = $10, unresolved_06 = $7F, backdrop = $2DFD }
  ; MOSAIC $00 (1px on no layers). TM BG1+BG2+BG3+OBJ. TS none. CGADSUB add no sources. Backdrop
  ; BGR555 $728C. 1 room headers select it.
  [19] = { mosaic = $00, main_layers = $17, sub_layers = $00, color_math = $00,
    unresolved_04 = $17, unresolved_05 = $10, unresolved_06 = $7F, backdrop = $728C }
  ; MOSAIC $00 (1px on no layers). TM BG1+BG2+BG3+OBJ. TS none. CGADSUB add no sources. Backdrop
  ; BGR555 $367A. 1 room headers select it.
  [20] = { mosaic = $00, main_layers = $17, sub_layers = $00, color_math = $00,
    unresolved_04 = $17, unresolved_05 = $10, unresolved_06 = $7F, backdrop = $367A }
  ; MOSAIC $00 (1px on no layers). TM BG1+BG2+BG3+OBJ. TS BG1+OBJ. CGADSUB add BG2 + half
  ; intensity. Backdrop BGR555 $2203. 22 room headers select it.
  [21] = { mosaic = $00, main_layers = $17, sub_layers = $11, color_math = $42,
    unresolved_04 = $17, unresolved_05 = $10, unresolved_06 = $7F, backdrop = $2203 }
  ; MOSAIC $00 (1px on no layers). TM BG1+BG2+BG3+OBJ. TS none. CGADSUB add no sources. Backdrop
  ; BGR555 $2823. 1 room headers select it.
  [22] = { mosaic = $00, main_layers = $17, sub_layers = $00, color_math = $00,
    unresolved_04 = $17, unresolved_05 = $10, unresolved_06 = $7F, backdrop = $2823 }
  ; MOSAIC $00 (1px on no layers). TM BG1+BG2+BG3+OBJ. TS none. CGADSUB add no sources. Backdrop
  ; BGR555 $51F0. 1 room headers select it.
  [23] = { mosaic = $00, main_layers = $17, sub_layers = $00, color_math = $00,
    unresolved_04 = $17, unresolved_05 = $10, unresolved_06 = $7F, backdrop = $51F0 }
  ; MOSAIC $00 (1px on no layers). TM BG1+BG2+BG3+OBJ. TS BG1+OBJ. CGADSUB add BG2 + half
  ; intensity. Backdrop BGR555 $4690. 1 room headers select it.
  [24] = { mosaic = $00, main_layers = $17, sub_layers = $11, color_math = $42,
    unresolved_04 = $17, unresolved_05 = $10, unresolved_06 = $7F, backdrop = $4690 }
  ; The remaining FF-filled records are addressable through the six-bit selector and have no current room headers.
  [25] = { mosaic = $FF, main_layers = $FF, sub_layers = $FF, color_math = $FF,
    unresolved_04 = $FF, unresolved_05 = $FF, unresolved_06 = $FF, backdrop = $FFFF }
  [26] = { mosaic = $FF, main_layers = $FF, sub_layers = $FF, color_math = $FF,
    unresolved_04 = $FF, unresolved_05 = $FF, unresolved_06 = $FF, backdrop = $FFFF }
  [27] = { mosaic = $FF, main_layers = $FF, sub_layers = $FF, color_math = $FF,
    unresolved_04 = $FF, unresolved_05 = $FF, unresolved_06 = $FF, backdrop = $FFFF }
  [28] = { mosaic = $FF, main_layers = $FF, sub_layers = $FF, color_math = $FF,
    unresolved_04 = $FF, unresolved_05 = $FF, unresolved_06 = $FF, backdrop = $FFFF }
  [29] = { mosaic = $FF, main_layers = $FF, sub_layers = $FF, color_math = $FF,
    unresolved_04 = $FF, unresolved_05 = $FF, unresolved_06 = $FF, backdrop = $FFFF }
  [30] = { mosaic = $FF, main_layers = $FF, sub_layers = $FF, color_math = $FF,
    unresolved_04 = $FF, unresolved_05 = $FF, unresolved_06 = $FF, backdrop = $FFFF }
  [31] = { mosaic = $FF, main_layers = $FF, sub_layers = $FF, color_math = $FF,
    unresolved_04 = $FF, unresolved_05 = $FF, unresolved_06 = $FF, backdrop = $FFFF }
  [32] = { mosaic = $FF, main_layers = $FF, sub_layers = $FF, color_math = $FF,
    unresolved_04 = $FF, unresolved_05 = $FF, unresolved_06 = $FF, backdrop = $FFFF }
  [33] = { mosaic = $FF, main_layers = $FF, sub_layers = $FF, color_math = $FF,
    unresolved_04 = $FF, unresolved_05 = $FF, unresolved_06 = $FF, backdrop = $FFFF }
  [34] = { mosaic = $FF, main_layers = $FF, sub_layers = $FF, color_math = $FF,
    unresolved_04 = $FF, unresolved_05 = $FF, unresolved_06 = $FF, backdrop = $FFFF }
  [35] = { mosaic = $FF, main_layers = $FF, sub_layers = $FF, color_math = $FF,
    unresolved_04 = $FF, unresolved_05 = $FF, unresolved_06 = $FF, backdrop = $FFFF }
  [36] = { mosaic = $FF, main_layers = $FF, sub_layers = $FF, color_math = $FF,
    unresolved_04 = $FF, unresolved_05 = $FF, unresolved_06 = $FF, backdrop = $FFFF }
  [37] = { mosaic = $FF, main_layers = $FF, sub_layers = $FF, color_math = $FF,
    unresolved_04 = $FF, unresolved_05 = $FF, unresolved_06 = $FF, backdrop = $FFFF }
  [38] = { mosaic = $FF, main_layers = $FF, sub_layers = $FF, color_math = $FF,
    unresolved_04 = $FF, unresolved_05 = $FF, unresolved_06 = $FF, backdrop = $FFFF }
  [39] = { mosaic = $FF, main_layers = $FF, sub_layers = $FF, color_math = $FF,
    unresolved_04 = $FF, unresolved_05 = $FF, unresolved_06 = $FF, backdrop = $FFFF }
  [40] = { mosaic = $FF, main_layers = $FF, sub_layers = $FF, color_math = $FF,
    unresolved_04 = $FF, unresolved_05 = $FF, unresolved_06 = $FF, backdrop = $FFFF }
  [41] = { mosaic = $FF, main_layers = $FF, sub_layers = $FF, color_math = $FF,
    unresolved_04 = $FF, unresolved_05 = $FF, unresolved_06 = $FF, backdrop = $FFFF }
  [42] = { mosaic = $FF, main_layers = $FF, sub_layers = $FF, color_math = $FF,
    unresolved_04 = $FF, unresolved_05 = $FF, unresolved_06 = $FF, backdrop = $FFFF }
  [43] = { mosaic = $FF, main_layers = $FF, sub_layers = $FF, color_math = $FF,
    unresolved_04 = $FF, unresolved_05 = $FF, unresolved_06 = $FF, backdrop = $FFFF }
  [44] = { mosaic = $FF, main_layers = $FF, sub_layers = $FF, color_math = $FF,
    unresolved_04 = $FF, unresolved_05 = $FF, unresolved_06 = $FF, backdrop = $FFFF }
  [45] = { mosaic = $FF, main_layers = $FF, sub_layers = $FF, color_math = $FF,
    unresolved_04 = $FF, unresolved_05 = $FF, unresolved_06 = $FF, backdrop = $FFFF }
  [46] = { mosaic = $FF, main_layers = $FF, sub_layers = $FF, color_math = $FF,
    unresolved_04 = $FF, unresolved_05 = $FF, unresolved_06 = $FF, backdrop = $FFFF }
  [47] = { mosaic = $FF, main_layers = $FF, sub_layers = $FF, color_math = $FF,
    unresolved_04 = $FF, unresolved_05 = $FF, unresolved_06 = $FF, backdrop = $FFFF }
  [48] = { mosaic = $FF, main_layers = $FF, sub_layers = $FF, color_math = $FF,
    unresolved_04 = $FF, unresolved_05 = $FF, unresolved_06 = $FF, backdrop = $FFFF }
  [49] = { mosaic = $FF, main_layers = $FF, sub_layers = $FF, color_math = $FF,
    unresolved_04 = $FF, unresolved_05 = $FF, unresolved_06 = $FF, backdrop = $FFFF }
  [50] = { mosaic = $FF, main_layers = $FF, sub_layers = $FF, color_math = $FF,
    unresolved_04 = $FF, unresolved_05 = $FF, unresolved_06 = $FF, backdrop = $FFFF }
  [51] = { mosaic = $FF, main_layers = $FF, sub_layers = $FF, color_math = $FF,
    unresolved_04 = $FF, unresolved_05 = $FF, unresolved_06 = $FF, backdrop = $FFFF }
  [52] = { mosaic = $FF, main_layers = $FF, sub_layers = $FF, color_math = $FF,
    unresolved_04 = $FF, unresolved_05 = $FF, unresolved_06 = $FF, backdrop = $FFFF }
  [53] = { mosaic = $FF, main_layers = $FF, sub_layers = $FF, color_math = $FF,
    unresolved_04 = $FF, unresolved_05 = $FF, unresolved_06 = $FF, backdrop = $FFFF }
  [54] = { mosaic = $FF, main_layers = $FF, sub_layers = $FF, color_math = $FF,
    unresolved_04 = $FF, unresolved_05 = $FF, unresolved_06 = $FF, backdrop = $FFFF }
  [55] = { mosaic = $FF, main_layers = $FF, sub_layers = $FF, color_math = $FF,
    unresolved_04 = $FF, unresolved_05 = $FF, unresolved_06 = $FF, backdrop = $FFFF }
  [56] = { mosaic = $FF, main_layers = $FF, sub_layers = $FF, color_math = $FF,
    unresolved_04 = $FF, unresolved_05 = $FF, unresolved_06 = $FF, backdrop = $FFFF }
  [57] = { mosaic = $FF, main_layers = $FF, sub_layers = $FF, color_math = $FF,
    unresolved_04 = $FF, unresolved_05 = $FF, unresolved_06 = $FF, backdrop = $FFFF }
  [58] = { mosaic = $FF, main_layers = $FF, sub_layers = $FF, color_math = $FF,
    unresolved_04 = $FF, unresolved_05 = $FF, unresolved_06 = $FF, backdrop = $FFFF }
  [59] = { mosaic = $FF, main_layers = $FF, sub_layers = $FF, color_math = $FF,
    unresolved_04 = $FF, unresolved_05 = $FF, unresolved_06 = $FF, backdrop = $FFFF }
  [60] = { mosaic = $FF, main_layers = $FF, sub_layers = $FF, color_math = $FF,
    unresolved_04 = $FF, unresolved_05 = $FF, unresolved_06 = $FF, backdrop = $FFFF }
  [61] = { mosaic = $FF, main_layers = $FF, sub_layers = $FF, color_math = $FF,
    unresolved_04 = $FF, unresolved_05 = $FF, unresolved_06 = $FF, backdrop = $FFFF }
  [62] = { mosaic = $FF, main_layers = $FF, sub_layers = $FF, color_math = $FF,
    unresolved_04 = $FF, unresolved_05 = $FF, unresolved_06 = $FF, backdrop = $FFFF }
  [63] = { mosaic = $FF, main_layers = $FF, sub_layers = $FF, color_math = $FF,
    unresolved_04 = $FF, unresolved_05 = $FF, unresolved_06 = $FF, backdrop = $FFFF }
endDataStructs

; Waterfall window template prefix
dataStruct WaterfallWindowTemplatePrefix, {
  template_bytes = [$0D, $00, $FF, $00, $FF, $00, $FF, $00, $FF, $00, $00, $FF, $00, $FF, $00, $FF,
    $00, $FF, $00, $FF, $00, $FF, $00, $FF, $00, $FF, $00, $FF, $00, $FF, $00, $FF, $00, $FF, $00,
    $FF, $00, $FF, $00, $FF, $00, $FF, $00, $FF, $00, $FF, $00, $FF, $00, $FF, $FF, $00, $FF, $00,
    $FF, $00, $FF, $00, $FF, $00, $FF, $00, $FF, $00]
}

; Waterfall tilemap $3020-$3023 uses BG3 palette 4. The window template also reads these 64 bytes.
OpeningWaterfallTiles:
  includeAsset("../assets/images/background-tiles/opening-waterfall-upper-tiles.png", "snes.tile.2bpp", layout: { tileOrder: "row-major" }, palette: "embedded")

; Waterfall tilemap $3424-$3425 uses BG3 palette 5. The six tiles transfer together to VRAM word $4100.
OpeningWaterfallLowerTiles:
  includeAsset("../assets/images/background-tiles/opening-waterfall-lower-tiles.png", "snes.tile.2bpp", layout: { tileOrder: "row-major" }, palette: "embedded")

fillWith($FF, $0020)

; Each byte selects a pair at $C80441. The scheduler uses the low six selector bits and the
; adjacent directory entries to count slots. Initial graphics loading uses the full selector byte,
; so high selectors can read across the physical directory boundary into the following data.

struct RoomAnimationPairIndex $0
  .pairIndex: db
endstruct

dataStructs RoomAnimationConfigurationDirectory: RoomAnimationPairIndex count 65 firstindex 0
  [0] = { pairIndex = (RoomAnimationSlotPairs[0].first - RoomAnimationSlotPairs) / 2 }
  [1] = { pairIndex = (RoomAnimationSlotPairs[2].first - RoomAnimationSlotPairs) / 2 }
  [2] = { pairIndex = (RoomAnimationSlotPairs[6].first - RoomAnimationSlotPairs) / 2 }
  [3] = { pairIndex = (RoomAnimationSlotPairs[10].first - RoomAnimationSlotPairs) / 2 }
  [4] = { pairIndex = (RoomAnimationSlotPairs[10].first - RoomAnimationSlotPairs) / 2 }
  [5] = { pairIndex = (RoomAnimationSlotPairs[12].first - RoomAnimationSlotPairs) / 2 }
  [6] = { pairIndex = (RoomAnimationSlotPairs[15].first - RoomAnimationSlotPairs) / 2 }
  [7] = { pairIndex = (RoomAnimationSlotPairs[17].first - RoomAnimationSlotPairs) / 2 }
  [8] = { pairIndex = (RoomAnimationSlotPairs[18].first - RoomAnimationSlotPairs) / 2 }
  [9] = { pairIndex = (RoomAnimationSlotPairs[20].first - RoomAnimationSlotPairs) / 2 }
  [10] = { pairIndex = (RoomAnimationSlotPairs[22].first - RoomAnimationSlotPairs) / 2 }
  [11] = { pairIndex = (RoomAnimationSlotPairs[23].first - RoomAnimationSlotPairs) / 2 }
  [12] = { pairIndex = (RoomAnimationSlotPairs[23].first - RoomAnimationSlotPairs) / 2 }
  [13] = { pairIndex = (RoomAnimationSlotPairs[24].first - RoomAnimationSlotPairs) / 2 }
  [14] = { pairIndex = (RoomAnimationSlotPairs[25].first - RoomAnimationSlotPairs) / 2 }
  [15] = { pairIndex = (RoomAnimationSlotPairs[26].first - RoomAnimationSlotPairs) / 2 }
  [16] = { pairIndex = (RoomAnimationSlotPairs[28].first - RoomAnimationSlotPairs) / 2 }
  [17] = { pairIndex = (RoomAnimationSlotPairs[31].first - RoomAnimationSlotPairs) / 2 }
  [18] = { pairIndex = (RoomAnimationSlotPairs[34].first - RoomAnimationSlotPairs) / 2 }
  [19] = { pairIndex = (RoomAnimationSlotPairs[34].first - RoomAnimationSlotPairs) / 2 }
  [20] = { pairIndex = (RoomAnimationSlotPairs[38].first - RoomAnimationSlotPairs) / 2 }
  [21] = { pairIndex = (RoomAnimationSlotPairs[38].first - RoomAnimationSlotPairs) / 2 }
  [22] = { pairIndex = (RoomAnimationSlotPairs[38].first - RoomAnimationSlotPairs) / 2 }
  [23] = { pairIndex = (RoomAnimationSlotPairs[39].first - RoomAnimationSlotPairs) / 2 }
  [24] = { pairIndex = (RoomAnimationSlotPairs[41].first - RoomAnimationSlotPairs) / 2 }
  [25] = { pairIndex = (RoomAnimationSlotPairs[42].first - RoomAnimationSlotPairs) / 2 }
  [26] = { pairIndex = (RoomAnimationSlotPairs[43].first - RoomAnimationSlotPairs) / 2 }
  [27] = { pairIndex = (RoomAnimationSlotPairs[43].first - RoomAnimationSlotPairs) / 2 }
  [28] = { pairIndex = (RoomAnimationSlotPairs[44].first - RoomAnimationSlotPairs) / 2 }
  [29] = { pairIndex = (RoomAnimationSlotPairs[45].first - RoomAnimationSlotPairs) / 2 }
  [30] = { pairIndex = (RoomAnimationSlotPairs[45].first - RoomAnimationSlotPairs) / 2 }
  [31] = { pairIndex = (RoomAnimationSlotPairs[49].first - RoomAnimationSlotPairs) / 2 }
  [32] = { pairIndex = (RoomAnimationSlotPairs[50].first - RoomAnimationSlotPairs) / 2 }
  [33] = { pairIndex = (RoomAnimationSlotPairs[51].first - RoomAnimationSlotPairs) / 2 }
  [34] = { pairIndex = (RoomAnimationSlotPairs[51].first - RoomAnimationSlotPairs) / 2 }
  [35] = { pairIndex = (RoomAnimationSlotPairs[53].first - RoomAnimationSlotPairs) / 2 }
  [36] = { pairIndex = (RoomAnimationSlotPairs[55].first - RoomAnimationSlotPairs) / 2 }
  [37] = { pairIndex = (RoomAnimationSlotPairs[59].first - RoomAnimationSlotPairs) / 2 }
  [38] = { pairIndex = (RoomAnimationSlotPairs[59].first - RoomAnimationSlotPairs) / 2 }
  [39] = { pairIndex = (RoomAnimationSlotPairs[59].first - RoomAnimationSlotPairs) / 2 }
  [40] = { pairIndex = (RoomAnimationSlotPairs[59].first - RoomAnimationSlotPairs) / 2 }
  [41] = { pairIndex = (RoomAnimationSlotPairs[59].first - RoomAnimationSlotPairs) / 2 }
  [42] = { pairIndex = (RoomAnimationSlotPairs[59].first - RoomAnimationSlotPairs) / 2 }
  [43] = { pairIndex = (RoomAnimationSlotPairs[59].first - RoomAnimationSlotPairs) / 2 }
  [44] = { pairIndex = (RoomAnimationSlotPairs[59].first - RoomAnimationSlotPairs) / 2 }
  [45] = { pairIndex = (RoomAnimationSlotPairs[59].first - RoomAnimationSlotPairs) / 2 }
  [46] = { pairIndex = (RoomAnimationSlotPairs[59].first - RoomAnimationSlotPairs) / 2 }
  [47] = { pairIndex = (RoomAnimationSlotPairs[59].first - RoomAnimationSlotPairs) / 2 }
  [48] = { pairIndex = (RoomAnimationSlotPairs[59].first - RoomAnimationSlotPairs) / 2 }
  [49] = { pairIndex = (RoomAnimationSlotPairs[59].first - RoomAnimationSlotPairs) / 2 }
  [50] = { pairIndex = (RoomAnimationSlotPairs[59].first - RoomAnimationSlotPairs) / 2 }
  [51] = { pairIndex = (RoomAnimationSlotPairs[59].first - RoomAnimationSlotPairs) / 2 }
  [52] = { pairIndex = (RoomAnimationSlotPairs[59].first - RoomAnimationSlotPairs) / 2 }
  [53] = { pairIndex = (RoomAnimationSlotPairs[59].first - RoomAnimationSlotPairs) / 2 }
  [54] = { pairIndex = (RoomAnimationSlotPairs[59].first - RoomAnimationSlotPairs) / 2 }
  [55] = { pairIndex = (RoomAnimationSlotPairs[59].first - RoomAnimationSlotPairs) / 2 }
  [56] = { pairIndex = (RoomAnimationSlotPairs[59].first - RoomAnimationSlotPairs) / 2 }
  [57] = { pairIndex = (RoomAnimationSlotPairs[59].first - RoomAnimationSlotPairs) / 2 }
  [58] = { pairIndex = (RoomAnimationSlotPairs[59].first - RoomAnimationSlotPairs) / 2 }
  [59] = { pairIndex = (RoomAnimationSlotPairs[59].first - RoomAnimationSlotPairs) / 2 }
  [60] = { pairIndex = (RoomAnimationSlotPairs[59].first - RoomAnimationSlotPairs) / 2 }
  [61] = { pairIndex = (RoomAnimationSlotPairs[59].first - RoomAnimationSlotPairs) / 2 }
  [62] = { pairIndex = (RoomAnimationSlotPairs[59].first - RoomAnimationSlotPairs) / 2 }
  [63] = { pairIndex = (RoomAnimationSlotPairs[59].first - RoomAnimationSlotPairs) / 2 }
  [64] = { pairIndex = (RoomAnimationSlotPairs[59].first - RoomAnimationSlotPairs) / 2 }
endDataStructs

; Each byte selects an animation frame with bits 0-5. The initial upload reads eight consecutive
; slots and copies 128 bytes per slot. The last four pairs are the verified eight-frame $FF window.

struct RoomAnimationSlotPair $0
  .first: db
  .second: db
endstruct

dataStructs RoomAnimationSlotPairs: RoomAnimationSlotPair count 63 firstindex 0
  [0] = { first = $C2, second = $C2 }
  [1] = { first = $09, second = $0A }
  [2] = { first = $C2, second = $C2 }
  [3] = { first = $02, second = $00 }
  [4] = { first = $03, second = $04 }
  [5] = { first = $05, second = $06 }
  [6] = { first = $C2, second = $21 }
  [7] = { first = $22, second = $23 }
  [8] = { first = $03, second = $04 }
  [9] = { first = $05, second = $06 }
  [10] = { first = $18, second = $19 }
  [11] = { first = $1A, second = $1C }
  [12] = { first = $1D, second = $1E }
  [13] = { first = $1F, second = $20 }
  [14] = { first = $C2, second = $C0 }
  [15] = { first = $1C, second = $20 }
  [16] = { first = $23, second = $1A }
  [17] = { first = $24, second = $00 }
  [18] = { first = $15, second = $16 }
  [19] = { first = $17, second = $19 }
  [20] = { first = $15, second = $16 }
  [21] = { first = $17, second = $19 }
  [22] = { first = $0B, second = $0C }
  [23] = { first = $C2, second = $C2 }
  [24] = { first = $2E, second = $2F }
  [25] = { first = $C2, second = $C2 }
  [26] = { first = $10, second = $5B }
  [27] = { first = $19, second = $2D }
  [28] = { first = $11, second = $12 }
  [29] = { first = $13, second = $14 }
  [30] = { first = $0E, second = $0F }
  [31] = { first = $11, second = $12 }
  [32] = { first = $13, second = $14 }
  [33] = { first = $0E, second = $0F }
  [34] = { first = $25, second = $26 }
  [35] = { first = $27, second = $28 }
  [36] = { first = $29, second = $29 }
  [37] = { first = $2A, second = $2B }
  [38] = { first = $C2, second = $01 }
  [39] = { first = $00, second = $01 }
  [40] = { first = $07, second = $08 }
  [41] = { first = $C2, second = $C2 }
  [42] = { first = $AC, second = $AC }
  [43] = { first = $0D, second = $17 }
  [44] = { first = $10, second = $5B }
  [45] = { first = $11, second = $12 }
  [46] = { first = $13, second = $14 }
  [47] = { first = $03, second = $04 }
  [48] = { first = $05, second = $06 }
  [49] = { first = $C2, second = $C2 }
  [50] = { first = $AC, second = $AC }
  [51] = { first = $15, second = $16 }
  [52] = { first = $17, second = $19 }
  [53] = { first = $15, second = $16 }
  [54] = { first = $17, second = $19 }
  [55] = { first = $C2, second = $21 }
  [56] = { first = $22, second = $23 }
  [57] = { first = $03, second = $04 }
  [58] = { first = $05, second = $06 }
  [59] = { first = $FF, second = $FF }
  [60] = { first = $FF, second = $FF }
  [61] = { first = $FF, second = $FF }
  [62] = { first = $FF, second = $FF }
endDataStructs

; The full-byte graphics lookup also reaches $C805C5-$C805CC for several high selectors.

  fillWith($FF, $0141)

; The 64 six-bit selectors use adjacent C8 offsets to delimit two-byte definitions. Entry 64
; provides the terminal boundary. The word at that boundary is a stored duplicate of tile $074.

dataStructs RoomTileAnimationDirectory: BankPointer count 65 firstindex 0
  [0] = { offset = (RoomTileAnimationDefinitions[0].packed & $FFFF) }
  [1] = { offset = (RoomTileAnimationDefinitions[3].packed & $FFFF) }
  [2] = { offset = (RoomTileAnimationDefinitions[5].packed & $FFFF) }
  [3] = { offset = (RoomTileAnimationDefinitions[9].packed & $FFFF) }
  [4] = { offset = (RoomTileAnimationDefinitions[9].packed & $FFFF) }
  [5] = { offset = (RoomTileAnimationDefinitions[9].packed & $FFFF) }
  [6] = { offset = (RoomTileAnimationDefinitions[11].packed & $FFFF) }
  [7] = { offset = (RoomTileAnimationDefinitions[11].packed & $FFFF) }
  [8] = { offset = (RoomTileAnimationDefinitions[11].packed & $FFFF) }
  [9] = { offset = (RoomTileAnimationDefinitions[11].packed & $FFFF) }
  [10] = { offset = (RoomTileAnimationDefinitions[11].packed & $FFFF) }
  [11] = { offset = (RoomTileAnimationDefinitions[11].packed & $FFFF) }
  [12] = { offset = (RoomTileAnimationDefinitions[11].packed & $FFFF) }
  [13] = { offset = (RoomTileAnimationDefinitions[11].packed & $FFFF) }
  [14] = { offset = (RoomTileAnimationDefinitions[11].packed & $FFFF) }
  [15] = { offset = (RoomTileAnimationDefinitions[13].packed & $FFFF) }
  [16] = { offset = (RoomTileAnimationDefinitions[15].packed & $FFFF) }
  [17] = { offset = (RoomTileAnimationDefinitions[15].packed & $FFFF) }
  [18] = { offset = (RoomTileAnimationDefinitions[15].packed & $FFFF) }
  [19] = { offset = (RoomTileAnimationDefinitions[15].packed & $FFFF) }
  [20] = { offset = (RoomTileAnimationDefinitions[15].packed & $FFFF) }
  [21] = { offset = (RoomTileAnimationDefinitions[15].packed & $FFFF) }
  [22] = { offset = (RoomTileAnimationDefinitions[15].packed & $FFFF) }
  [23] = { offset = (RoomTileAnimationDefinitions[21].packed & $FFFF) }
  [24] = { offset = (RoomTileAnimationDefinitions[27].packed & $FFFF) }
  [25] = { offset = (RoomTileAnimationDefinitions[27].packed & $FFFF) }
  [26] = { offset = (RoomTileAnimationDefinitions[27].packed & $FFFF) }
  [27] = { offset = (RoomTileAnimationDefinitions[30].packed & $FFFF) }
  [28] = { offset = (RoomTileAnimationDefinitions[31].packed & $FFFF) }
  [29] = { offset = (RoomTileAnimationDefinitions[31].packed & $FFFF) }
  [30] = { offset = (RoomTileAnimationDefinitions[31].packed & $FFFF) }
  [31] = { offset = (RoomTileAnimationDefinitions[31].packed & $FFFF) }
  [32] = { offset = (RoomTileAnimationDefinitions[31].packed & $FFFF) }
  [33] = { offset = (RoomTileAnimationDefinitions[31].packed & $FFFF) }
  [34] = { offset = (RoomTileAnimationDefinitions[31].packed & $FFFF) }
  [35] = { offset = (RoomTileAnimationDefinitions[31].packed & $FFFF) }
  [36] = { offset = (RoomTileAnimationDefinitions[31].packed & $FFFF) }
  [37] = { offset = (RoomTileAnimationDefinitions[31].packed & $FFFF) }
  [38] = { offset = (RoomTileAnimationDefinitions[31].packed & $FFFF) }
  [39] = { offset = (RoomTileAnimationDefinitions[31].packed & $FFFF) }
  [40] = { offset = (RoomTileAnimationDefinitions[31].packed & $FFFF) }
  [41] = { offset = (RoomTileAnimationDefinitions[31].packed & $FFFF) }
  [42] = { offset = (RoomTileAnimationDefinitions[31].packed & $FFFF) }
  [43] = { offset = (RoomTileAnimationDefinitions[31].packed & $FFFF) }
  [44] = { offset = (RoomTileAnimationDefinitions[31].packed & $FFFF) }
  [45] = { offset = (RoomTileAnimationDefinitions[31].packed & $FFFF) }
  [46] = { offset = (RoomTileAnimationDefinitions[31].packed & $FFFF) }
  [47] = { offset = (RoomTileAnimationDefinitions[31].packed & $FFFF) }
  [48] = { offset = (RoomTileAnimationDefinitions[31].packed & $FFFF) }
  [49] = { offset = (RoomTileAnimationDefinitions[31].packed & $FFFF) }
  [50] = { offset = (RoomTileAnimationDefinitions[31].packed & $FFFF) }
  [51] = { offset = (RoomTileAnimationDefinitions[31].packed & $FFFF) }
  [52] = { offset = (RoomTileAnimationDefinitions[31].packed & $FFFF) }
  [53] = { offset = (RoomTileAnimationDefinitions[31].packed & $FFFF) }
  [54] = { offset = (RoomTileAnimationDefinitions[31].packed & $FFFF) }
  [55] = { offset = (RoomTileAnimationDefinitions[31].packed & $FFFF) }
  [56] = { offset = (RoomTileAnimationDefinitions[31].packed & $FFFF) }
  [57] = { offset = (RoomTileAnimationDefinitions[31].packed & $FFFF) }
  [58] = { offset = (RoomTileAnimationDefinitions[31].packed & $FFFF) }
  [59] = { offset = (RoomTileAnimationDefinitions[31].packed & $FFFF) }
  [60] = { offset = (RoomTileAnimationDefinitions[31].packed & $FFFF) }
  [61] = { offset = (RoomTileAnimationDefinitions[31].packed & $FFFF) }
  [62] = { offset = (RoomTileAnimationDefinitions[31].packed & $FFFF) }
  [63] = { offset = (RoomTileAnimationDefinitions[31].packed & $FFFF) }
  [64] = { offset = (RoomTileAnimationDefinitions[31].packed & $FFFF) }
endDataStructs

struct RoomTileAnimationDefinition $0
  .packed: dw
endstruct

; Bits 0-9 select the tile. Bits 10-11 encode odd reload periods 1, 3, 5 or 7. Bits 12-15 select the animation family.

function roomTileAnimationWord(tile, reload, family) = (tile) | ((((reload) - 1) / 2) << 10) | ((family) << 12)

dataStructs RoomTileAnimationDefinitions: RoomTileAnimationDefinition count 32 firstindex 0
  [0] = { packed = roomTileAnimationWord($33D, 5, $04) }
  [1] = { packed = roomTileAnimationWord($34D, 5, $04) }
  [2] = { packed = roomTileAnimationWord($334, 5, $09) }
  [3] = { packed = roomTileAnimationWord($33D, 7, $04) }
  [4] = { packed = roomTileAnimationWord($34D, 7, $04) }
  [5] = { packed = roomTileAnimationWord($33D, 7, $04) }
  [6] = { packed = roomTileAnimationWord($34D, 7, $04) }
  [7] = { packed = roomTileAnimationWord($1B1, 7, $06) }
  [8] = { packed = roomTileAnimationWord($1B2, 7, $01) }
  [9] = { packed = roomTileAnimationWord($33D, 7, $04) }
  [10] = { packed = roomTileAnimationWord($34D, 7, $04) }
  [11] = { packed = roomTileAnimationWord($12E, 5, $0C) }
  [12] = { packed = roomTileAnimationWord($11E, 5, $04) }
  [13] = { packed = roomTileAnimationWord($02D, 5, $0C) }
  [14] = { packed = roomTileAnimationWord($114, 7, $0C) }
  [15] = { packed = roomTileAnimationWord($0C2, 5, $04) }
  [16] = { packed = roomTileAnimationWord($0D2, 5, $04) }
  [17] = { packed = roomTileAnimationWord($10C, 5, $04) }
  [18] = { packed = roomTileAnimationWord($11C, 5, $04) }
  [19] = { packed = roomTileAnimationWord($33D, 7, $04) }
  [20] = { packed = roomTileAnimationWord($34D, 7, $04) }
  [21] = { packed = roomTileAnimationWord($0C2, 5, $04) }
  [22] = { packed = roomTileAnimationWord($0D2, 5, $04) }
  [23] = { packed = roomTileAnimationWord($10C, 5, $04) }
  [24] = { packed = roomTileAnimationWord($11C, 5, $04) }
  [25] = { packed = roomTileAnimationWord($33D, 7, $04) }
  [26] = { packed = roomTileAnimationWord($34D, 7, $04) }
  [27] = { packed = roomTileAnimationWord($050, 1, $07) }
  [28] = { packed = roomTileAnimationWord($051, 1, $07) }
  [29] = { packed = roomTileAnimationWord($074, 5, $09) }
  [30] = { packed = roomTileAnimationWord($04A, 5, $04) }
  [31] = { packed = roomTileAnimationWord($074, 5, $09) }
endDataStructs

  fillWith($FF, $013E)

; The decoder adds the selected fifteen-color frame offset to this C8 near pointer.

dataStruct RoomPaletteAccessoryPointer: BankPointer, { offset = (RoomEffectPaletteFrames & $FFFF) }

; Adjacent byte offsets delimit descriptor groups. Equal offsets share an entry point.
; Room $015C uses selector $66; its do-while decoder executes the first descriptor even with equal bounds.

struct RoomPaletteEffectOffset $0
  .offset: db
endstruct

dataStructs RoomPaletteEffectDirectory: RoomPaletteEffectOffset count 121 firstindex 0
  [0] = { offset = RoomPaletteEffectCommands - RoomPaletteEffectCommands }
  [1] = { offset = RoomPaletteEffectCommands - RoomPaletteEffectCommands }
  [2] = { offset = RoomPaletteEffectCommands - RoomPaletteEffectCommands }
  [3] = { offset = RoomPaletteEffectCommands - RoomPaletteEffectCommands }
  [4] = { offset = RoomPaletteEffectCommands - RoomPaletteEffectCommands }
  [5] = { offset = RoomPaletteEffectCommands - RoomPaletteEffectCommands }
  [6] = { offset = RoomPaletteEffectCommands - RoomPaletteEffectCommands }
  [7] = { offset = RoomPaletteEffectCommands - RoomPaletteEffectCommands }
  [8] = { offset = RoomPaletteEffectCommands - RoomPaletteEffectCommands }
  [9] = { offset = RoomPaletteEffectCommands - RoomPaletteEffectCommands }
  [10] = { offset = RoomPaletteEffectCommands - RoomPaletteEffectCommands }
  [11] = { offset = RoomPaletteEffectCommands - RoomPaletteEffectCommands }
  [12] = { offset = RoomPaletteEffectCommands - RoomPaletteEffectCommands }
  [13] = { offset = RoomPaletteEffectCommands - RoomPaletteEffectCommands }
  [14] = { offset = RoomPaletteEffectCommands - RoomPaletteEffectCommands }
  [15] = { offset = RoomPaletteEffectCommands - RoomPaletteEffectCommands }
  [16] = { offset = RoomPaletteEffectCommands - RoomPaletteEffectCommands }
  [17] = { offset = RoomPaletteEffectCommands - RoomPaletteEffectCommands }
  [18] = { offset = RoomPaletteEffectCommands - RoomPaletteEffectCommands }
  [19] = { offset = RoomPaletteEffectCommands - RoomPaletteEffectCommands }
  [20] = { offset = RoomPaletteEffectCommands - RoomPaletteEffectCommands }
  [21] = { offset = RoomPaletteEffectCommands - RoomPaletteEffectCommands }
  [22] = { offset = RoomPaletteEffectCommands - RoomPaletteEffectCommands }
  [23] = { offset = RoomPaletteEffectCommands - RoomPaletteEffectCommands }
  [24] = { offset = RoomPaletteEffectCommands - RoomPaletteEffectCommands }
  [25] = { offset = RoomPaletteEffects_19 - RoomPaletteEffectCommands }
  [26] = { offset = RoomPaletteEffects_1A - RoomPaletteEffectCommands }
  [27] = { offset = RoomPaletteEffects_1B - RoomPaletteEffectCommands }
  [28] = { offset = RoomPaletteEffects_1C - RoomPaletteEffectCommands }
  [29] = { offset = RoomPaletteEffects_1C - RoomPaletteEffectCommands }
  [30] = { offset = RoomPaletteEffects_1C - RoomPaletteEffectCommands }
  [31] = { offset = RoomPaletteEffects_1F - RoomPaletteEffectCommands }
  [32] = { offset = RoomPaletteEffects_20 - RoomPaletteEffectCommands }
  [33] = { offset = RoomPaletteEffects_20 - RoomPaletteEffectCommands }
  [34] = { offset = RoomPaletteEffects_20 - RoomPaletteEffectCommands }
  [35] = { offset = RoomPaletteEffects_23 - RoomPaletteEffectCommands }
  [36] = { offset = RoomPaletteEffects_23 - RoomPaletteEffectCommands }
  [37] = { offset = RoomPaletteEffects_23 - RoomPaletteEffectCommands }
  [38] = { offset = RoomPaletteEffects_26 - RoomPaletteEffectCommands }
  [39] = { offset = RoomPaletteEffects_27 - RoomPaletteEffectCommands }
  [40] = { offset = RoomPaletteEffects_27 - RoomPaletteEffectCommands }
  [41] = { offset = RoomPaletteEffects_27 - RoomPaletteEffectCommands }
  [42] = { offset = RoomPaletteEffects_27 - RoomPaletteEffectCommands }
  [43] = { offset = RoomPaletteEffects_2B - RoomPaletteEffectCommands }
  [44] = { offset = RoomPaletteEffects_2C - RoomPaletteEffectCommands }
  [45] = { offset = RoomPaletteEffects_2D - RoomPaletteEffectCommands }
  [46] = { offset = RoomPaletteEffects_2E - RoomPaletteEffectCommands }
  [47] = { offset = RoomPaletteEffects_2F - RoomPaletteEffectCommands }
  [48] = { offset = RoomPaletteEffects_30 - RoomPaletteEffectCommands }
  [49] = { offset = RoomPaletteEffects_31 - RoomPaletteEffectCommands }
  [50] = { offset = RoomPaletteEffects_31 - RoomPaletteEffectCommands }
  [51] = { offset = RoomPaletteEffects_33 - RoomPaletteEffectCommands }
  [52] = { offset = RoomPaletteEffects_34 - RoomPaletteEffectCommands }
  [53] = { offset = RoomPaletteEffects_34 - RoomPaletteEffectCommands }
  [54] = { offset = RoomPaletteEffects_34 - RoomPaletteEffectCommands }
  [55] = { offset = RoomPaletteEffects_37 - RoomPaletteEffectCommands }
  [56] = { offset = RoomPaletteEffects_37 - RoomPaletteEffectCommands }
  [57] = { offset = RoomPaletteEffects_37 - RoomPaletteEffectCommands }
  [58] = { offset = RoomPaletteEffects_3A - RoomPaletteEffectCommands }
  [59] = { offset = RoomPaletteEffects_3A - RoomPaletteEffectCommands }
  [60] = { offset = RoomPaletteEffects_3C - RoomPaletteEffectCommands }
  [61] = { offset = RoomPaletteEffects_3C - RoomPaletteEffectCommands }
  [62] = { offset = RoomPaletteEffects_3E - RoomPaletteEffectCommands }
  [63] = { offset = RoomPaletteEffects_3F - RoomPaletteEffectCommands }
  [64] = { offset = RoomPaletteEffects_40 - RoomPaletteEffectCommands }
  [65] = { offset = RoomPaletteEffects_41 - RoomPaletteEffectCommands }
  [66] = { offset = RoomPaletteEffects_42 - RoomPaletteEffectCommands }
  [67] = { offset = RoomPaletteEffects_43 - RoomPaletteEffectCommands }
  [68] = { offset = RoomPaletteEffects_43 - RoomPaletteEffectCommands }
  [69] = { offset = RoomPaletteEffects_43 - RoomPaletteEffectCommands }
  [70] = { offset = RoomPaletteEffects_43 - RoomPaletteEffectCommands }
  [71] = { offset = RoomPaletteEffects_43 - RoomPaletteEffectCommands }
  [72] = { offset = RoomPaletteEffects_43 - RoomPaletteEffectCommands }
  [73] = { offset = RoomPaletteEffects_49 - RoomPaletteEffectCommands }
  [74] = { offset = RoomPaletteEffects_49 - RoomPaletteEffectCommands }
  [75] = { offset = RoomPaletteEffects_49 - RoomPaletteEffectCommands }
  [76] = { offset = RoomPaletteEffects_49 - RoomPaletteEffectCommands }
  [77] = { offset = RoomPaletteEffects_49 - RoomPaletteEffectCommands }
  [78] = { offset = RoomPaletteEffects_49 - RoomPaletteEffectCommands }
  [79] = { offset = RoomPaletteEffects_49 - RoomPaletteEffectCommands }
  [80] = { offset = RoomPaletteEffects_49 - RoomPaletteEffectCommands }
  [81] = { offset = RoomPaletteEffects_49 - RoomPaletteEffectCommands }
  [82] = { offset = RoomPaletteEffects_52 - RoomPaletteEffectCommands }
  [83] = { offset = RoomPaletteEffects_52 - RoomPaletteEffectCommands }
  [84] = { offset = RoomPaletteEffects_54 - RoomPaletteEffectCommands }
  [85] = { offset = RoomPaletteEffects_55 - RoomPaletteEffectCommands }
  [86] = { offset = RoomPaletteEffects_55 - RoomPaletteEffectCommands }
  [87] = { offset = RoomPaletteEffects_55 - RoomPaletteEffectCommands }
  [88] = { offset = RoomPaletteEffects_55 - RoomPaletteEffectCommands }
  [89] = { offset = RoomPaletteEffects_59 - RoomPaletteEffectCommands }
  [90] = { offset = RoomPaletteEffects_5A - RoomPaletteEffectCommands }
  [91] = { offset = RoomPaletteEffects_5A - RoomPaletteEffectCommands }
  [92] = { offset = RoomPaletteEffects_5C - RoomPaletteEffectCommands }
  [93] = { offset = RoomPaletteEffects_5D - RoomPaletteEffectCommands }
  [94] = { offset = RoomPaletteEffects_5E - RoomPaletteEffectCommands }
  [95] = { offset = RoomPaletteEffects_5F - RoomPaletteEffectCommands }
  [96] = { offset = RoomPaletteEffects_60 - RoomPaletteEffectCommands }
  [97] = { offset = RoomPaletteEffects_60 - RoomPaletteEffectCommands }
  [98] = { offset = RoomPaletteEffects_62 - RoomPaletteEffectCommands }
  [99] = { offset = RoomPaletteEffects_63 - RoomPaletteEffectCommands }
  [100] = { offset = RoomPaletteEffects_64 - RoomPaletteEffectCommands }
  [101] = { offset = RoomPaletteEffects_65 - RoomPaletteEffectCommands }
  [102] = { offset = RoomPaletteEffects_66 - RoomPaletteEffectCommands }
  [103] = { offset = RoomPaletteEffects_66 - RoomPaletteEffectCommands }
  [104] = { offset = RoomPaletteEffects_66 - RoomPaletteEffectCommands }
  [105] = { offset = RoomPaletteEffects_69 - RoomPaletteEffectCommands }
  [106] = { offset = RoomPaletteEffects_69 - RoomPaletteEffectCommands }
  [107] = { offset = RoomPaletteEffects_69 - RoomPaletteEffectCommands }
  [108] = { offset = RoomPaletteEffects_69 - RoomPaletteEffectCommands }
  [109] = { offset = RoomPaletteEffects_69 - RoomPaletteEffectCommands }
  [110] = { offset = RoomPaletteEffects_69 - RoomPaletteEffectCommands }
  [111] = { offset = RoomPaletteEffects_6F - RoomPaletteEffectCommands }
  [112] = { offset = RoomPaletteEffects_70 - RoomPaletteEffectCommands }
  [113] = { offset = RoomPaletteEffects_71 - RoomPaletteEffectCommands }
  [114] = { offset = RoomPaletteEffects_72 - RoomPaletteEffectCommands }
  [115] = { offset = RoomPaletteEffects_72 - RoomPaletteEffectCommands }
  [116] = { offset = RoomEffectPaletteFrames - RoomPaletteEffectCommands }
  [117] = { offset = RoomEffectPaletteFrames - RoomPaletteEffectCommands }
  [118] = { offset = RoomEffectPaletteFrames - RoomPaletteEffectCommands }
  [119] = { offset = RoomEffectPaletteFrames - RoomPaletteEffectCommands }
  [120] = { offset = RoomEffectPaletteFrames - RoomPaletteEffectCommands }
endDataStructs

; The high three header bits select a palette operation, the middle two set reload, and bits
; 0-2 choose the destination row. Modes 4-6 have a second byte selecting an accessory palette.

struct RoomPaletteRotationHeader $0
  ; +$0 Packed palette row, reload interval and mode; 36 selects row 6, reload 2 and forward
  ; rotation.
  .header: db
endstruct

dataType RoomPaletteEffectCommand
  .header: db
endDataType

dataType RoomPaletteEffectWithFrame
  .header: db
  .sourceFrame: db
endDataType

function roomPaletteEffectHeader(mode, row, reload) = ((mode) << 5) | ((reload) << 3) | (row)

RoomPaletteEffectCommands:
  emit RoomPaletteEffectCommand, { header = roomPaletteEffectHeader(0, 7, 2) } ; rotate mode 0

RoomPaletteEffects_19:
  emit RoomPaletteEffectCommand, { header = roomPaletteEffectHeader(0, 7, 2) } ; rotate mode 0

RoomPaletteEffects_1A:
  emit RoomPaletteEffectCommand, { header = roomPaletteEffectHeader(0, 6, 2) } ; rotate mode 0
  emit RoomPaletteEffectCommand, { header = roomPaletteEffectHeader(1, 7, 1) } ; rotate mode 1

RoomPaletteEffects_1B:
  emit RoomPaletteEffectCommand, { header = roomPaletteEffectHeader(1, 1, 3) } ; rotate mode 1
  emit RoomPaletteEffectCommand, { header = roomPaletteEffectHeader(1, 6, 0) } ; rotate mode 1

RoomPaletteEffects_1C:
  emit RoomPaletteEffectCommand, { header = roomPaletteEffectHeader(2, 5, 2) } ; bounce rotation

RoomPaletteEffects_1F:
  emit RoomPaletteEffectWithFrame, { header = roomPaletteEffectHeader(4, 2, 1), sourceFrame = $21 } ; generate blend frames

RoomPaletteEffects_20:
  emit RoomPaletteEffectWithFrame, { header = roomPaletteEffectHeader(6, 7, 2), sourceFrame = $00 } ; cycle seven ROM frames

RoomPaletteEffects_23:
  emit RoomPaletteEffectWithFrame, { header = roomPaletteEffectHeader(6, 1, 3), sourceFrame = $07 } ; cycle seven ROM frames

RoomPaletteEffects_26:
  emit RoomPaletteEffectWithFrame, { header = roomPaletteEffectHeader(4, 4, 0), sourceFrame = $15 } ; generate blend frames

RoomPaletteEffects_27:
  emit RoomPaletteEffectWithFrame, { header = roomPaletteEffectHeader(4, 1, 0), sourceFrame = $17 } ; generate blend frames
  emit RoomPaletteEffectWithFrame, { header = roomPaletteEffectHeader(4, 2, 0), sourceFrame = $18 } ; generate blend frames

RoomPaletteEffects_2B:
  emit RoomPaletteEffectCommand, { header = roomPaletteEffectHeader(0, 3, 3) } ; rotate mode 0

RoomPaletteEffects_2C:
  emit RoomPaletteEffectCommand, { header = roomPaletteEffectHeader(1, 1, 2) } ; rotate mode 1
  emit RoomPaletteEffectCommand, { header = roomPaletteEffectHeader(1, 2, 2) } ; rotate mode 1
  emit RoomPaletteEffectCommand, { header = roomPaletteEffectHeader(1, 4, 2) } ; rotate mode 1
  emit RoomPaletteEffectCommand, { header = roomPaletteEffectHeader(1, 5, 2) } ; rotate mode 1
  emit RoomPaletteEffectCommand, { header = roomPaletteEffectHeader(1, 7, 2) } ; rotate mode 1

RoomPaletteEffects_2D:
  emit RoomPaletteEffectCommand, { header = roomPaletteEffectHeader(1, 1, 2) } ; rotate mode 1
  emit RoomPaletteEffectCommand, { header = roomPaletteEffectHeader(1, 2, 2) } ; rotate mode 1
  emit RoomPaletteEffectCommand, { header = roomPaletteEffectHeader(1, 3, 2) } ; rotate mode 1
  emit RoomPaletteEffectCommand, { header = roomPaletteEffectHeader(1, 4, 2) } ; rotate mode 1
  emit RoomPaletteEffectCommand, { header = roomPaletteEffectHeader(1, 5, 2) } ; rotate mode 1
  emit RoomPaletteEffectCommand, { header = roomPaletteEffectHeader(1, 6, 2) } ; rotate mode 1
  emit RoomPaletteEffectCommand, { header = roomPaletteEffectHeader(1, 7, 2) } ; rotate mode 1

RoomPaletteEffects_2E:
  emit RoomPaletteEffectCommand, { header = roomPaletteEffectHeader(0, 6, 2) } ; rotate mode 0
  emit RoomPaletteEffectCommand, { header = roomPaletteEffectHeader(0, 7, 2) } ; rotate mode 0

RoomPaletteEffects_2F:
  emit RoomPaletteEffectCommand, { header = roomPaletteEffectHeader(1, 6, 2) } ; rotate mode 1
  emit RoomPaletteEffectCommand, { header = roomPaletteEffectHeader(0, 7, 2) } ; rotate mode 0

RoomPaletteEffects_30:
  emit RoomPaletteEffectCommand, { header = roomPaletteEffectHeader(0, 5, 3) } ; rotate mode 0

RoomPaletteEffects_31:
  emit RoomPaletteEffectWithFrame, { header = roomPaletteEffectHeader(4, 1, 1), sourceFrame = $19 } ; generate blend frames
  emit RoomPaletteEffectWithFrame, { header = roomPaletteEffectHeader(6, 4, 2), sourceFrame = $1A } ; cycle seven ROM frames

RoomPaletteEffects_33:
  emit RoomPaletteEffectCommand, { header = roomPaletteEffectHeader(0, 1, 1) } ; rotate mode 0
  emit RoomPaletteEffectCommand, { header = roomPaletteEffectHeader(1, 5, 2) } ; rotate mode 1

RoomPaletteEffects_34:
  emit RoomPaletteEffectWithFrame, { header = roomPaletteEffectHeader(6, 7, 1), sourceFrame = $0E } ; cycle seven ROM frames

RoomPaletteEffects_37:
  emit RoomPaletteEffectWithFrame, { header = roomPaletteEffectHeader(4, 1, 2), sourceFrame = $17 } ; generate blend frames
  emit RoomPaletteEffectWithFrame, { header = roomPaletteEffectHeader(4, 2, 2), sourceFrame = $18 } ; generate blend frames
  emit RoomPaletteEffectCommand, { header = roomPaletteEffectHeader(1, 6, 0) } ; rotate mode 1

RoomPaletteEffects_3A:
  emit RoomPaletteEffectCommand, { header = roomPaletteEffectHeader(0, 6, 2) } ; rotate mode 0
  emit RoomPaletteEffectCommand, { header = roomPaletteEffectHeader(1, 7, 1) } ; rotate mode 1

RoomPaletteEffects_3C:
  emit RoomPaletteEffectCommand, { header = roomPaletteEffectHeader(0, 7, 2) } ; rotate mode 0

RoomPaletteEffects_3E:
  emit RoomPaletteEffectCommand, { header = roomPaletteEffectHeader(0, 7, 2) } ; rotate mode 0

RoomPaletteEffects_3F:
  emit RoomPaletteEffectCommand, { header = roomPaletteEffectHeader(0, 7, 2) } ; rotate mode 0

RoomPaletteEffects_40:
  emit RoomPaletteEffectCommand, { header = roomPaletteEffectHeader(0, 7, 2) } ; rotate mode 0

RoomPaletteEffects_41:
  emit RoomPaletteEffectCommand, { header = roomPaletteEffectHeader(0, 7, 2) } ; rotate mode 0

RoomPaletteEffects_42:
  emit RoomPaletteEffectCommand, { header = roomPaletteEffectHeader(0, 7, 2) } ; rotate mode 0

RoomPaletteEffects_43:
  emit RoomPaletteEffectCommand, { header = roomPaletteEffectHeader(0, 5, 3) } ; rotate mode 0

RoomPaletteEffects_49:
  emit RoomPaletteEffectWithFrame, { header = roomPaletteEffectHeader(4, 4, 0), sourceFrame = $15 } ; generate blend frames

RoomPaletteEffects_52:
  emit RoomPaletteEffectWithFrame, { header = roomPaletteEffectHeader(4, 4, 0), sourceFrame = $22 } ; generate blend frames

RoomPaletteEffects_54:
  emit RoomPaletteEffectWithFrame, { header = roomPaletteEffectHeader(5, 1, 3), sourceFrame = $16 } ; replace last opaque color
  emit RoomPaletteEffectWithFrame, { header = roomPaletteEffectHeader(5, 2, 3), sourceFrame = $16 } ; replace last opaque color
  emit RoomPaletteEffectWithFrame, { header = roomPaletteEffectHeader(5, 3, 3), sourceFrame = $16 } ; replace last opaque color

RoomPaletteEffects_55:
  emit RoomPaletteEffectCommand, { header = roomPaletteEffectHeader(1, 6, 2) } ; rotate mode 1
  emit RoomPaletteEffectCommand, { header = roomPaletteEffectHeader(0, 7, 2) } ; rotate mode 0

RoomPaletteEffects_59:
  dataStruct EarthSeedRoomPaletteRotation: RoomPaletteRotationHeader, { header = roomPaletteEffectHeader(1, 6, 2) } ; rotate mode 1

RoomPaletteEffects_5A:
  emit RoomPaletteEffectCommand, { header = roomPaletteEffectHeader(1, 6, 2) } ; rotate mode 1

RoomPaletteEffects_5C:
  emit RoomPaletteEffectCommand, { header = roomPaletteEffectHeader(1, 6, 2) } ; rotate mode 1

RoomPaletteEffects_5D:
  emit RoomPaletteEffectCommand, { header = roomPaletteEffectHeader(1, 6, 2) } ; rotate mode 1

RoomPaletteEffects_5E:
  emit RoomPaletteEffectCommand, { header = roomPaletteEffectHeader(1, 6, 2) } ; rotate mode 1

RoomPaletteEffects_5F:
  emit RoomPaletteEffectCommand, { header = roomPaletteEffectHeader(1, 6, 2) } ; rotate mode 1
  emit RoomPaletteEffectCommand, { header = roomPaletteEffectHeader(1, 7, 0) } ; rotate mode 1

RoomPaletteEffects_60:
  emit RoomPaletteEffectCommand, { header = roomPaletteEffectHeader(1, 6, 2) } ; rotate mode 1
  emit RoomPaletteEffectCommand, { header = roomPaletteEffectHeader(0, 7, 2) } ; rotate mode 0

RoomPaletteEffects_62:
  emit RoomPaletteEffectCommand, { header = roomPaletteEffectHeader(0, 6, 2) } ; rotate mode 0
  emit RoomPaletteEffectCommand, { header = roomPaletteEffectHeader(0, 7, 2) } ; rotate mode 0

RoomPaletteEffects_63:
  emit RoomPaletteEffectCommand, { header = roomPaletteEffectHeader(0, 6, 2) } ; rotate mode 0
  emit RoomPaletteEffectCommand, { header = roomPaletteEffectHeader(0, 7, 2) } ; rotate mode 0

RoomPaletteEffects_64:
  emit RoomPaletteEffectCommand, { header = roomPaletteEffectHeader(0, 6, 2) } ; rotate mode 0
  emit RoomPaletteEffectCommand, { header = roomPaletteEffectHeader(0, 7, 2) } ; rotate mode 0

RoomPaletteEffects_65:
  emit RoomPaletteEffectWithFrame, { header = roomPaletteEffectHeader(6, 7, 2), sourceFrame = $00 } ; cycle seven ROM frames

RoomPaletteEffects_66:
  emit RoomPaletteEffectWithFrame, { header = roomPaletteEffectHeader(6, 7, 1), sourceFrame = $0E } ; cycle seven ROM frames

RoomPaletteEffects_69:
  emit RoomPaletteEffectCommand, { header = roomPaletteEffectHeader(1, 1, 3) } ; rotate mode 1
  emit RoomPaletteEffectCommand, { header = roomPaletteEffectHeader(1, 6, 0) } ; rotate mode 1

RoomPaletteEffects_6F:
  emit RoomPaletteEffectWithFrame, { header = roomPaletteEffectHeader(4, 1, 0), sourceFrame = $17 } ; generate blend frames
  emit RoomPaletteEffectWithFrame, { header = roomPaletteEffectHeader(4, 2, 0), sourceFrame = $18 } ; generate blend frames

RoomPaletteEffects_70:
  emit RoomPaletteEffectCommand, { header = roomPaletteEffectHeader(0, 7, 2) } ; rotate mode 0

RoomPaletteEffects_71:
  emit RoomPaletteEffectCommand, { header = roomPaletteEffectHeader(1, 1, 2) } ; rotate mode 1
  emit RoomPaletteEffectCommand, { header = roomPaletteEffectHeader(1, 2, 2) } ; rotate mode 1
  emit RoomPaletteEffectCommand, { header = roomPaletteEffectHeader(1, 3, 2) } ; rotate mode 1
  emit RoomPaletteEffectCommand, { header = roomPaletteEffectHeader(1, 4, 2) } ; rotate mode 1
  emit RoomPaletteEffectCommand, { header = roomPaletteEffectHeader(1, 5, 2) } ; rotate mode 1
  emit RoomPaletteEffectCommand, { header = roomPaletteEffectHeader(1, 6, 2) } ; rotate mode 1
  emit RoomPaletteEffectCommand, { header = roomPaletteEffectHeader(1, 7, 2) } ; rotate mode 1

RoomPaletteEffects_72:
  emit RoomPaletteEffectCommand, { header = roomPaletteEffectHeader(0, 7, 3) } ; rotate mode 0

RoomEffectPaletteFrames:
  includeAsset("../assets/palettes/room-effects-and-actors.json", "som.palette.bgr555", palette: "C808E4")
  includeAsset("../assets/palettes/room-effects-and-actors.json", "som.palette.bgr555", palette: "C80902")
  includeAsset("../assets/palettes/room-effects-and-actors.json", "som.palette.bgr555", palette: "C80920")
  includeAsset("../assets/palettes/room-effects-and-actors.json", "som.palette.bgr555", palette: "C8093E")
  includeAsset("../assets/palettes/room-effects-and-actors.json", "som.palette.bgr555", palette: "C8095C")
  includeAsset("../assets/palettes/room-effects-and-actors.json", "som.palette.bgr555", palette: "C8097A")
  includeAsset("../assets/palettes/room-effects-and-actors.json", "som.palette.bgr555", palette: "C80998")
  includeAsset("../assets/palettes/room-effects-and-actors.json", "som.palette.bgr555", palette: "C809B6")
  includeAsset("../assets/palettes/room-effects-and-actors.json", "som.palette.bgr555", palette: "C809D4")
  includeAsset("../assets/palettes/room-effects-and-actors.json", "som.palette.bgr555", palette: "C809F2")
  includeAsset("../assets/palettes/room-effects-and-actors.json", "som.palette.bgr555", palette: "C80A10")
  includeAsset("../assets/palettes/room-effects-and-actors.json", "som.palette.bgr555", palette: "C80A2E")
  includeAsset("../assets/palettes/room-effects-and-actors.json", "som.palette.bgr555", palette: "C80A4C")
  includeAsset("../assets/palettes/room-effects-and-actors.json", "som.palette.bgr555", palette: "C80A6A")
  includeAsset("../assets/palettes/room-effects-and-actors.json", "som.palette.bgr555", palette: "C80A88")
  includeAsset("../assets/palettes/room-effects-and-actors.json", "som.palette.bgr555", palette: "C80AA6")
  includeAsset("../assets/palettes/room-effects-and-actors.json", "som.palette.bgr555", palette: "C80AC4")
  includeAsset("../assets/palettes/room-effects-and-actors.json", "som.palette.bgr555", palette: "C80AE2")
  includeAsset("../assets/palettes/room-effects-and-actors.json", "som.palette.bgr555", palette: "C80B00")
  includeAsset("../assets/palettes/room-effects-and-actors.json", "som.palette.bgr555", palette: "C80B1E")
  includeAsset("../assets/palettes/room-effects-and-actors.json", "som.palette.bgr555", palette: "C80B3C")
  includeAsset("../assets/palettes/room-effects-and-actors.json", "som.palette.bgr555", palette: "C80B5A")
  includeAsset("../assets/palettes/room-effects-and-actors.json", "som.palette.bgr555", palette: "C80B78")
  includeAsset("../assets/palettes/room-effects-and-actors.json", "som.palette.bgr555", palette: "C80B96")
  includeAsset("../assets/palettes/room-effects-and-actors.json", "som.palette.bgr555", palette: "C80BB4")
  includeAsset("../assets/palettes/room-effects-and-actors.json", "som.palette.bgr555", palette: "C80BD2")
  includeAsset("../assets/palettes/room-effects-and-actors.json", "som.palette.bgr555", palette: "C80BF0")
  includeAsset("../assets/palettes/room-effects-and-actors.json", "som.palette.bgr555", palette: "C80C0E")
  includeAsset("../assets/palettes/room-effects-and-actors.json", "som.palette.bgr555", palette: "C80C2C")
  includeAsset("../assets/palettes/room-effects-and-actors.json", "som.palette.bgr555", palette: "C80C4A")
  includeAsset("../assets/palettes/room-effects-and-actors.json", "som.palette.bgr555", palette: "C80C68")
  includeAsset("../assets/palettes/room-effects-and-actors.json", "som.palette.bgr555", palette: "C80C86")
  includeAsset("../assets/palettes/room-effects-and-actors.json", "som.palette.bgr555", palette: "C80CA4")
  includeAsset("../assets/palettes/room-effects-and-actors.json", "som.palette.bgr555", palette: "C80CC2")
  includeAsset("../assets/palettes/room-effects-and-actors.json", "som.palette.bgr555", palette: "C80CE0")

fillWith($FF, $0302)

; The 256 actor OBJ palette IDs select fifteen BGR555 words each. These are CGRAM colors 1-15;
; color 0 is transparent. Named aliases identify known users of the same stored palette.

RabitePrimaryPalette:
  includeAsset("../assets/palettes/rom-palettes.json", "som.palette.bgr555", palette: "C81000")

BuzzBeePrimaryPalette:
  includeAsset("../assets/palettes/rom-palettes.json", "som.palette.bgr555", palette: "C8101E")

MushboomPrimaryPalette:
  includeAsset("../assets/palettes/rom-palettes.json", "som.palette.bgr555", palette: "C8103C")

ChobinHoodPrimaryPalette:
  includeAsset("../assets/palettes/rom-palettes.json", "som.palette.bgr555", palette: "C8105A")

LullabudPrimaryPalette:
  includeAsset("../assets/palettes/rom-palettes.json", "som.palette.bgr555", palette: "C81078")
  includeAsset("../assets/palettes/rom-palettes.json", "som.palette.bgr555", palette: "C81096")

KidGoblinPrimaryPalette:
  includeAsset("../assets/palettes/rom-palettes.json", "som.palette.bgr555", palette: "C810B4")
  includeAsset("../assets/palettes/rom-palettes.json", "som.palette.bgr555", palette: "C810D2")
  includeAsset("../assets/palettes/rom-palettes.json", "som.palette.bgr555", palette: "C810F0")

SpecterPrimaryPalette:
  includeAsset("../assets/palettes/rom-palettes.json", "som.palette.bgr555", palette: "C8110E")
  includeAsset("../assets/palettes/rom-palettes.json", "som.palette.bgr555", palette: "C8112C")
  includeAsset("../assets/palettes/rom-palettes.json", "som.palette.bgr555", palette: "C8114A")

WaterThugPrimaryPalette:
  includeAsset("../assets/palettes/rom-palettes.json", "som.palette.bgr555", palette: "C81168")

PolterChairPrimaryPalette:
  includeAsset("../assets/palettes/rom-palettes.json", "som.palette.bgr555", palette: "C81186")
  includeAsset("../assets/palettes/rom-palettes.json", "som.palette.bgr555", palette: "C811A4")
  includeAsset("../assets/palettes/rom-palettes.json", "som.palette.bgr555", palette: "C811C2")

CrawlerPrimaryPalette:
  includeAsset("../assets/palettes/rom-palettes.json", "som.palette.bgr555", palette: "C811E0")
  includeAsset("../assets/palettes/rom-palettes.json", "som.palette.bgr555", palette: "C811FE")

ZombiePrimaryPalette:
  includeAsset("../assets/palettes/rom-palettes.json", "som.palette.bgr555", palette: "C8121C")
  includeAsset("../assets/palettes/rom-palettes.json", "som.palette.bgr555", palette: "C8123A")
  includeAsset("../assets/palettes/rom-palettes.json", "som.palette.bgr555", palette: "C81258")

NemesisOwlPrimaryPalette:
  includeAsset("../assets/palettes/rom-palettes.json", "som.palette.bgr555", palette: "C81276")

PebblerPrimaryPalette:
  includeAsset("../assets/palettes/rom-palettes.json", "som.palette.bgr555", palette: "C81294")

PumpkinBombPrimaryPalette:
  includeAsset("../assets/palettes/rom-palettes.json", "som.palette.bgr555", palette: "C812B2")

SteamedCrabPrimaryPalette:
  includeAsset("../assets/palettes/rom-palettes.json", "som.palette.bgr555", palette: "C812D0")

ChessKnightPrimaryPalette:
  includeAsset("../assets/palettes/rom-palettes.json", "som.palette.bgr555", palette: "C812EE")
  includeAsset("../assets/palettes/rom-palettes.json", "som.palette.bgr555", palette: "C8130C")

HowlerPrimaryPalette:
  includeAsset("../assets/palettes/rom-palettes.json", "som.palette.bgr555", palette: "C8132A")
  includeAsset("../assets/palettes/rom-palettes.json", "som.palette.bgr555", palette: "C81348")

LaFunkPrimaryPalette:
  includeAsset("../assets/palettes/rom-palettes.json", "som.palette.bgr555", palette: "C81366")
  includeAsset("../assets/palettes/rom-palettes.json", "som.palette.bgr555", palette: "C81384")

WerewolfPrimaryPalette:
  includeAsset("../assets/palettes/rom-palettes.json", "som.palette.bgr555", palette: "C813A2")
  includeAsset("../assets/palettes/rom-palettes.json", "som.palette.bgr555", palette: "C813C0")

EvilSwordPrimaryPalette:
  includeAsset("../assets/palettes/rom-palettes.json", "som.palette.bgr555", palette: "C813DE")

TomatoManPrimaryPalette:
  includeAsset("../assets/palettes/rom-palettes.json", "som.palette.bgr555", palette: "C813FC")

MysticBookPrimaryPalette:
  includeAsset("../assets/palettes/rom-palettes.json", "som.palette.bgr555", palette: "C8141A")

SandStingerPrimaryPalette:
  includeAsset("../assets/palettes/rom-palettes.json", "som.palette.bgr555", palette: "C81438")
  includeAsset("../assets/palettes/rom-palettes.json", "som.palette.bgr555", palette: "C81456")

EmbermanPrimaryPalette:
  includeAsset("../assets/palettes/rom-palettes.json", "som.palette.bgr555", palette: "C81474")
  includeAsset("../assets/palettes/rom-palettes.json", "som.palette.bgr555", palette: "C81492")

EggatricePrimaryPalette:
  includeAsset("../assets/palettes/rom-palettes.json", "som.palette.bgr555", palette: "C814B0")
  includeAsset("../assets/palettes/rom-palettes.json", "som.palette.bgr555", palette: "C814CE")
  includeAsset("../assets/palettes/rom-palettes.json", "som.palette.bgr555", palette: "C814EC")
  includeAsset("../assets/palettes/rom-palettes.json", "som.palette.bgr555", palette: "C8150A")
  includeAsset("../assets/palettes/rom-palettes.json", "som.palette.bgr555", palette: "C81528")

MimicBoxPrimaryPalette:
  includeAsset("../assets/palettes/rom-palettes.json", "som.palette.bgr555", palette: "C81546")
  includeAsset("../assets/palettes/rom-palettes.json", "som.palette.bgr555", palette: "C81564")

KimonoWizardPrimaryPalette:
  includeAsset("../assets/palettes/rom-palettes.json", "som.palette.bgr555", palette: "C81582")
  includeAsset("../assets/palettes/rom-palettes.json", "som.palette.bgr555", palette: "C815A0")
  includeAsset("../assets/palettes/rom-palettes.json", "som.palette.bgr555", palette: "C815BE")
  includeAsset("../assets/palettes/rom-palettes.json", "som.palette.bgr555", palette: "C815DC")

WeepyEyePrimaryPalette:
  includeAsset("../assets/palettes/rom-palettes.json", "som.palette.bgr555", palette: "C815FA")

ShellblastPrimaryPalette:
  includeAsset("../assets/palettes/rom-palettes.json", "som.palette.bgr555", palette: "C81618")
  includeAsset("../assets/palettes/rom-palettes.json", "som.palette.bgr555", palette: "C81636")
  includeAsset("../assets/palettes/rom-palettes.json", "som.palette.bgr555", palette: "C81654")

ImpPrimaryPalette:
  includeAsset("../assets/palettes/rom-palettes.json", "som.palette.bgr555", palette: "C81672")

BlueDropPrimaryPalette:
  includeAsset("../assets/palettes/rom-palettes.json", "som.palette.bgr555", palette: "C81690")

MarmabluePrimaryPalette:
  includeAsset("../assets/palettes/rom-palettes.json", "som.palette.bgr555", palette: "C816AE")

FierceHeadPrimaryPalette:
  includeAsset("../assets/palettes/rom-palettes.json", "som.palette.bgr555", palette: "C816CC")

GriffinHandPrimaryPalette:
  includeAsset("../assets/palettes/rom-palettes.json", "som.palette.bgr555", palette: "C816EA")
  includeAsset("../assets/palettes/rom-palettes.json", "som.palette.bgr555", palette: "C81708")
  includeAsset("../assets/palettes/rom-palettes.json", "som.palette.bgr555", palette: "C81726")

ArmoredManPrimaryPalette:
  includeAsset("../assets/palettes/rom-palettes.json", "som.palette.bgr555", palette: "C81744")
  includeAsset("../assets/palettes/rom-palettes.json", "som.palette.bgr555", palette: "C81762")
  includeAsset("../assets/palettes/rom-palettes.json", "som.palette.bgr555", palette: "C81780")
  includeAsset("../assets/palettes/rom-palettes.json", "som.palette.bgr555", palette: "C8179E")
  includeAsset("../assets/palettes/rom-palettes.json", "som.palette.bgr555", palette: "C817BC")
  includeAsset("../assets/palettes/rom-palettes.json", "som.palette.bgr555", palette: "C817DA")
  includeAsset("../assets/palettes/rom-palettes.json", "som.palette.bgr555", palette: "C817F8")

BasiliskPrimaryPalette:
  includeAsset("../assets/palettes/rom-palettes.json", "som.palette.bgr555", palette: "C81816")
  includeAsset("../assets/palettes/rom-palettes.json", "som.palette.bgr555", palette: "C81834")
  includeAsset("../assets/palettes/rom-palettes.json", "som.palette.bgr555", palette: "C81852")

DarkNinjaPrimaryPalette:
  includeAsset("../assets/palettes/rom-palettes.json", "som.palette.bgr555", palette: "C81870")
  includeAsset("../assets/palettes/rom-palettes.json", "som.palette.bgr555", palette: "C8188E")
  includeAsset("../assets/palettes/rom-palettes.json", "som.palette.bgr555", palette: "C818AC")
  includeAsset("../assets/palettes/rom-palettes.json", "som.palette.bgr555", palette: "C818CA")
  includeAsset("../assets/palettes/rom-palettes.json", "som.palette.bgr555", palette: "C818E8")
  includeAsset("../assets/palettes/rom-palettes.json", "som.palette.bgr555", palette: "C81906")
  includeAsset("../assets/palettes/rom-palettes.json", "som.palette.bgr555", palette: "C81924")
  includeAsset("../assets/palettes/rom-palettes.json", "som.palette.bgr555", palette: "C81942")
  includeAsset("../assets/palettes/rom-palettes.json", "som.palette.bgr555", palette: "C81960")
  includeAsset("../assets/palettes/rom-palettes.json", "som.palette.bgr555", palette: "C8197E")
  includeAsset("../assets/palettes/rom-palettes.json", "som.palette.bgr555", palette: "C8199C")
  includeAsset("../assets/palettes/rom-palettes.json", "som.palette.bgr555", palette: "C819BA")
  includeAsset("../assets/palettes/rom-palettes.json", "som.palette.bgr555", palette: "C819D8")
  includeAsset("../assets/palettes/rom-palettes.json", "som.palette.bgr555", palette: "C819F6")
  includeAsset("../assets/palettes/rom-palettes.json", "som.palette.bgr555", palette: "C81A14")
  includeAsset("../assets/palettes/rom-palettes.json", "som.palette.bgr555", palette: "C81A32")
  includeAsset("../assets/palettes/rom-palettes.json", "som.palette.bgr555", palette: "C81A50")
  includeAsset("../assets/palettes/rom-palettes.json", "som.palette.bgr555", palette: "C81A6E")
  includeAsset("../assets/palettes/rom-palettes.json", "som.palette.bgr555", palette: "C81A8C")
  includeAsset("../assets/palettes/rom-palettes.json", "som.palette.bgr555", palette: "C81AAA")
  includeAsset("../assets/palettes/rom-palettes.json", "som.palette.bgr555", palette: "C81AC8")
  includeAsset("../assets/palettes/rom-palettes.json", "som.palette.bgr555", palette: "C81AE6")
  includeAsset("../assets/palettes/rom-palettes.json", "som.palette.bgr555", palette: "C81B04")
  includeAsset("../assets/palettes/rom-palettes.json", "som.palette.bgr555", palette: "C81B22")
  includeAsset("../assets/palettes/rom-palettes.json", "som.palette.bgr555", palette: "C81B40")
  includeAsset("../assets/palettes/rom-palettes.json", "som.palette.bgr555", palette: "C81B5E")
  includeAsset("../assets/palettes/rom-palettes.json", "som.palette.bgr555", palette: "C81B7C")
  includeAsset("../assets/palettes/rom-palettes.json", "som.palette.bgr555", palette: "C81B9A")
  includeAsset("../assets/palettes/rom-palettes.json", "som.palette.bgr555", palette: "C81BB8")
  includeAsset("../assets/palettes/rom-palettes.json", "som.palette.bgr555", palette: "C81BD6")
  includeAsset("../assets/palettes/rom-palettes.json", "som.palette.bgr555", palette: "C81BF4")
  includeAsset("../assets/palettes/rom-palettes.json", "som.palette.bgr555", palette: "C81C12")
  includeAsset("../assets/palettes/rom-palettes.json", "som.palette.bgr555", palette: "C81C30")
  includeAsset("../assets/palettes/rom-palettes.json", "som.palette.bgr555", palette: "C81C4E")
  includeAsset("../assets/palettes/rom-palettes.json", "som.palette.bgr555", palette: "C81C6C")
  includeAsset("../assets/palettes/rom-palettes.json", "som.palette.bgr555", palette: "C81C8A")
  includeAsset("../assets/palettes/rom-palettes.json", "som.palette.bgr555", palette: "C81CA8")
  includeAsset("../assets/palettes/rom-palettes.json", "som.palette.bgr555", palette: "C81CC6")
  includeAsset("../assets/palettes/rom-palettes.json", "som.palette.bgr555", palette: "C81CE4")
  includeAsset("../assets/palettes/rom-palettes.json", "som.palette.bgr555", palette: "C81D02")
  includeAsset("../assets/palettes/rom-palettes.json", "som.palette.bgr555", palette: "C81D20")
  includeAsset("../assets/palettes/rom-palettes.json", "som.palette.bgr555", palette: "C81D3E")
  includeAsset("../assets/palettes/rom-palettes.json", "som.palette.bgr555", palette: "C81D5C")
  includeAsset("../assets/palettes/rom-palettes.json", "som.palette.bgr555", palette: "C81D7A")
  includeAsset("../assets/palettes/rom-palettes.json", "som.palette.bgr555", palette: "C81D98")
  includeAsset("../assets/palettes/rom-palettes.json", "som.palette.bgr555", palette: "C81DB6")
  includeAsset("../assets/palettes/rom-palettes.json", "som.palette.bgr555", palette: "C81DD4")
  includeAsset("../assets/palettes/rom-palettes.json", "som.palette.bgr555", palette: "C81DF2")
  includeAsset("../assets/palettes/rom-palettes.json", "som.palette.bgr555", palette: "C81E10")
  includeAsset("../assets/palettes/rom-palettes.json", "som.palette.bgr555", palette: "C81E2E")
  includeAsset("../assets/palettes/rom-palettes.json", "som.palette.bgr555", palette: "C81E4C")
  includeAsset("../assets/palettes/rom-palettes.json", "som.palette.bgr555", palette: "C81E6A")
  includeAsset("../assets/palettes/rom-palettes.json", "som.palette.bgr555", palette: "C81E88")
  includeAsset("../assets/palettes/rom-palettes.json", "som.palette.bgr555", palette: "C81EA6")
  includeAsset("../assets/palettes/rom-palettes.json", "som.palette.bgr555", palette: "C81EC4")
  includeAsset("../assets/palettes/rom-palettes.json", "som.palette.bgr555", palette: "C81EE2")

BoyPrimaryPalette:
  includeAsset("../assets/palettes/rom-palettes.json", "som.palette.bgr555", palette: "C81F00")

GirlPrimaryPalette:
  includeAsset("../assets/palettes/rom-palettes.json", "som.palette.bgr555", palette: "C81F1E")

SpritePrimaryPalette:
  includeAsset("../assets/palettes/rom-palettes.json", "som.palette.bgr555", palette: "C81F3C")
  includeAsset("../assets/palettes/rom-palettes.json", "som.palette.bgr555", palette: "C81F5A")
  includeAsset("../assets/palettes/room-effects-and-actors.json", "som.palette.bgr555", palette: "C81F78")
  includeAsset("../assets/palettes/room-effects-and-actors.json", "som.palette.bgr555", palette: "C81F96")
  includeAsset("../assets/palettes/room-effects-and-actors.json", "som.palette.bgr555", palette: "C81FB4")
  includeAsset("../assets/palettes/room-effects-and-actors.json", "som.palette.bgr555", palette: "C81FD2")
  includeAsset("../assets/palettes/room-effects-and-actors.json", "som.palette.bgr555", palette: "C81FF0")

StovePrimaryPalette:
  includeAsset("../assets/palettes/rom-palettes.json", "som.palette.bgr555", palette: "C8200E")
  includeAsset("../assets/palettes/room-effects-and-actors.json", "som.palette.bgr555", palette: "C8202C")
  includeAsset("../assets/palettes/rom-palettes.json", "som.palette.bgr555", palette: "C8204A")
  includeAsset("../assets/palettes/rom-palettes.json", "som.palette.bgr555", palette: "C82068")
  includeAsset("../assets/palettes/room-effects-and-actors.json", "som.palette.bgr555", palette: "C82086")
  includeAsset("../assets/palettes/room-effects-and-actors.json", "som.palette.bgr555", palette: "C820A4")
  includeAsset("../assets/palettes/room-effects-and-actors.json", "som.palette.bgr555", palette: "C820C2", symbols: { DarkForceBasePalette: { region: "DarkForceBasePalette", offset: 0, size: 30 } })

GnomePrimaryPalette:
  includeAsset("../assets/palettes/rom-palettes.json", "som.palette.bgr555", palette: "C820E0")
  includeAsset("../assets/palettes/rom-palettes.json", "som.palette.bgr555", palette: "C820FE")

SalamandoPrimaryPalette:
  includeAsset("../assets/palettes/rom-palettes.json", "som.palette.bgr555", palette: "C8211C")

SylphidPrimaryPalette:
  includeAsset("../assets/palettes/rom-palettes.json", "som.palette.bgr555", palette: "C8213A")
  includeAsset("../assets/palettes/room-effects-and-actors.json", "som.palette.bgr555", palette: "C82158")
  includeAsset("../assets/palettes/room-effects-and-actors.json", "som.palette.bgr555", palette: "C82176")
  includeAsset("../assets/palettes/room-effects-and-actors.json", "som.palette.bgr555", palette: "C82194")
  includeAsset("../assets/palettes/room-effects-and-actors.json", "som.palette.bgr555", palette: "C821B2")
  includeAsset("../assets/palettes/room-effects-and-actors.json", "som.palette.bgr555", palette: "C821D0")

NekoPrimaryPalette:
  includeAsset("../assets/palettes/rom-palettes.json", "som.palette.bgr555", palette: "C821EE")

DwarfWattsPrimaryPalette:
  includeAsset("../assets/palettes/rom-palettes.json", "som.palette.bgr555", palette: "C8220C")

DwarfElderPrimaryPalette:
  includeAsset("../assets/palettes/rom-palettes.json", "som.palette.bgr555", palette: "C8222A")

DwarfWattsRuntimeVariantPalette:
  includeAsset("../assets/palettes/rom-palettes.json", "som.palette.bgr555", palette: "C82248")

GrandpaPrimaryPalette:
  includeAsset("../assets/palettes/rom-palettes.json", "som.palette.bgr555", palette: "C82266")
  includeAsset("../assets/palettes/rom-palettes.json", "som.palette.bgr555", palette: "C82284")

WalrusResidentPrimaryPalette:
  includeAsset("../assets/palettes/rom-palettes.json", "som.palette.bgr555", palette: "C822A2")
  includeAsset("../assets/palettes/rom-palettes.json", "som.palette.bgr555", palette: "C822C0")

LukaPrimaryPalette:
  includeAsset("../assets/palettes/rom-palettes.json", "som.palette.bgr555", palette: "C822DE")
  includeAsset("../assets/palettes/room-effects-and-actors.json", "som.palette.bgr555", palette: "C822FC")

JehkPrimaryPalette:
  includeAsset("../assets/palettes/rom-palettes.json", "som.palette.bgr555", palette: "C8231A")

ScorpionLeaderPrimaryPalette:
  includeAsset("../assets/palettes/rom-palettes.json", "som.palette.bgr555", palette: "C82338")

ScorpionSoldierPrimaryPalette:
  includeAsset("../assets/palettes/rom-palettes.json", "som.palette.bgr555", palette: "C82356")

PhannaModelPrimaryPalette:
  includeAsset("../assets/palettes/rom-palettes.json", "som.palette.bgr555", palette: "C82374")

KrissieModelPrimaryPalette:
  includeAsset("../assets/palettes/rom-palettes.json", "som.palette.bgr555", palette: "C82392")

SergoPrimaryPalette:
  includeAsset("../assets/palettes/rom-palettes.json", "som.palette.bgr555", palette: "C823B0")

SilentHelmetedResidentPrimaryPalette:
  includeAsset("../assets/palettes/rom-palettes.json", "som.palette.bgr555", palette: "C823CE")

MandalaMonkPrimaryPalette:
  includeAsset("../assets/palettes/rom-palettes.json", "som.palette.bgr555", palette: "C823EC")
  includeAsset("../assets/palettes/rom-palettes.json", "som.palette.bgr555", palette: "C8240A")

DyluckPrimaryPalette:
  includeAsset("../assets/palettes/rom-palettes.json", "som.palette.bgr555", palette: "C82428")

ReindeerPrimaryPalette:
  includeAsset("../assets/palettes/rom-palettes.json", "som.palette.bgr555", palette: "C82446")

SantaPrimaryPalette:
  includeAsset("../assets/palettes/rom-palettes.json", "som.palette.bgr555", palette: "C82464")
  includeAsset("../assets/palettes/rom-palettes.json", "som.palette.bgr555", palette: "C82482")

EmperorVandolePrimaryPalette:
  includeAsset("../assets/palettes/rom-palettes.json", "som.palette.bgr555", palette: "C824A0")

GeshtarPrimaryPalette:
  includeAsset("../assets/palettes/rom-palettes.json", "som.palette.bgr555", palette: "C824BE")

FanhaPrimaryPalette:
  includeAsset("../assets/palettes/rom-palettes.json", "som.palette.bgr555", palette: "C824DC")
  includeAsset("../assets/palettes/room-effects-and-actors.json", "som.palette.bgr555", palette: "C824FA")

SheexPrimaryPalette:
  includeAsset("../assets/palettes/rom-palettes.json", "som.palette.bgr555", palette: "C82518")
  includeAsset("../assets/palettes/room-effects-and-actors.json", "som.palette.bgr555", palette: "C82536")
  includeAsset("../assets/palettes/rom-palettes.json", "som.palette.bgr555", palette: "C82554")

CastleSoldierPrimaryPalette:
  includeAsset("../assets/palettes/rom-palettes.json", "som.palette.bgr555", palette: "C82572")

MeriaPrimaryPalette:
  includeAsset("../assets/palettes/rom-palettes.json", "som.palette.bgr555", palette: "C82590")

MoriePrimaryPalette:
  includeAsset("../assets/palettes/rom-palettes.json", "som.palette.bgr555", palette: "C825AE")

ElineePrimaryPalette:
  includeAsset("../assets/palettes/rom-palettes.json", "som.palette.bgr555", palette: "C825CC")
  includeAsset("../assets/palettes/rom-palettes.json", "som.palette.bgr555", palette: "C825EA")
  includeAsset("../assets/palettes/rom-palettes.json", "som.palette.bgr555", palette: "C82608")

PandoraKingPrimaryPalette:
  includeAsset("../assets/palettes/rom-palettes.json", "som.palette.bgr555", palette: "C82626")
  includeAsset("../assets/palettes/room-effects-and-actors.json", "som.palette.bgr555", palette: "C82644")

ThanatosPrimaryPalette:
  includeAsset("../assets/palettes/rom-palettes.json", "som.palette.bgr555", palette: "C82662")
  includeAsset("../assets/palettes/rom-palettes.json", "som.palette.bgr555", palette: "C82680")
  includeAsset("../assets/palettes/rom-palettes.json", "som.palette.bgr555", palette: "C8269E")

RebelSewerGuardPrimaryPalette:
  includeAsset("../assets/palettes/rom-palettes.json", "som.palette.bgr555", palette: "C826BC")

ResistanceGirlPrimaryPalette:
  includeAsset("../assets/palettes/rom-palettes.json", "som.palette.bgr555", palette: "C826DA")
  includeAsset("../assets/palettes/rom-palettes.json", "som.palette.bgr555", palette: "C826F8")
  includeAsset("../assets/palettes/rom-palettes.json", "som.palette.bgr555", palette: "C82716")
  includeAsset("../assets/palettes/rom-palettes.json", "som.palette.bgr555", palette: "C82734")
  includeAsset("../assets/palettes/rom-palettes.json", "som.palette.bgr555", palette: "C82752")
  includeAsset("../assets/palettes/rom-palettes.json", "som.palette.bgr555", palette: "C82770")
  includeAsset("../assets/palettes/rom-palettes.json", "som.palette.bgr555", palette: "C8278E")
  includeAsset("../assets/palettes/rom-palettes.json", "som.palette.bgr555", palette: "C827AC")

MaraPrimaryPalette:
  includeAsset("../assets/palettes/rom-palettes.json", "som.palette.bgr555", palette: "C827CA")

FlyingDragonPrimaryPalette:
  includeAsset("../assets/palettes/rom-palettes.json", "som.palette.bgr555", palette: "C827E8")
  includeAsset("../assets/palettes/room-effects-and-actors.json", "som.palette.bgr555", palette: "C82806")
  includeAsset("../assets/palettes/rom-palettes.json", "som.palette.bgr555", palette: "C82824")
  includeAsset("../assets/palettes/rom-palettes.json", "som.palette.bgr555", palette: "C82842")
  includeAsset("../assets/palettes/room-effects-and-actors.json", "som.palette.bgr555", palette: "C82860")
  includeAsset("../assets/palettes/room-effects-and-actors.json", "som.palette.bgr555", palette: "C8287E")

BlueOrbPrimaryPalette:
  includeAsset("../assets/palettes/rom-palettes.json", "som.palette.bgr555", palette: "C8289C")
  includeAsset("../assets/palettes/rom-palettes.json", "som.palette.bgr555", palette: "C828BA")
  includeAsset("../assets/palettes/rom-palettes.json", "som.palette.bgr555", palette: "C828D8")
  includeAsset("../assets/palettes/rom-palettes.json", "som.palette.bgr555", palette: "C828F6")
  includeAsset("../assets/palettes/rom-palettes.json", "som.palette.bgr555", palette: "C82914")
  includeAsset("../assets/palettes/room-effects-and-actors.json", "som.palette.bgr555", palette: "C82932")
  includeAsset("../assets/palettes/rom-palettes.json", "som.palette.bgr555", palette: "C82950")
  includeAsset("../assets/palettes/rom-palettes.json", "som.palette.bgr555", palette: "C8296E")
  includeAsset("../assets/palettes/rom-palettes.json", "som.palette.bgr555", palette: "C8298C")
  includeAsset("../assets/palettes/room-effects-and-actors.json", "som.palette.bgr555", palette: "C829AA")
  includeAsset("../assets/palettes/rom-palettes.json", "som.palette.bgr555", palette: "C829C8")
  includeAsset("../assets/palettes/rom-palettes.json", "som.palette.bgr555", palette: "C829E6")
  includeAsset("../assets/palettes/rom-palettes.json", "som.palette.bgr555", palette: "C82A04")

WaterSeedPrimaryPalette:
  includeAsset("../assets/palettes/rom-palettes.json", "som.palette.bgr555", palette: "C82A22")
  includeAsset("../assets/palettes/rom-palettes.json", "som.palette.bgr555", palette: "C82A40")
  includeAsset("../assets/palettes/rom-palettes.json", "som.palette.bgr555", palette: "C82A5E")
  includeAsset("../assets/palettes/rom-palettes.json", "som.palette.bgr555", palette: "C82A7C")
  includeAsset("../assets/palettes/rom-palettes.json", "som.palette.bgr555", palette: "C82A9A")
  includeAsset("../assets/palettes/room-effects-and-actors.json", "som.palette.bgr555", palette: "C82AB8")
  includeAsset("../assets/palettes/room-effects-and-actors.json", "som.palette.bgr555", palette: "C82AD6")
  includeAsset("../assets/palettes/room-effects-and-actors.json", "som.palette.bgr555", palette: "C82AF4")
  includeAsset("../assets/palettes/room-effects-and-actors.json", "som.palette.bgr555", palette: "C82B12")
  includeAsset("../assets/palettes/room-effects-and-actors.json", "som.palette.bgr555", palette: "C82B30")
  includeAsset("../assets/palettes/room-effects-and-actors.json", "som.palette.bgr555", palette: "C82B4E")
  includeAsset("../assets/palettes/rom-palettes.json", "som.palette.bgr555", palette: "C82B6C")
  includeAsset("../assets/palettes/rom-palettes.json", "som.palette.bgr555", palette: "C82B8A")
  includeAsset("../assets/palettes/room-effects-and-actors.json", "som.palette.bgr555", palette: "C82BA8")
  includeAsset("../assets/palettes/room-effects-and-actors.json", "som.palette.bgr555", palette: "C82BC6")
  includeAsset("../assets/palettes/rom-palettes.json", "som.palette.bgr555", palette: "C82BE4")
  includeAsset("../assets/palettes/rom-palettes.json", "som.palette.bgr555", palette: "C82C02")
  includeAsset("../assets/palettes/room-effects-and-actors.json", "som.palette.bgr555", palette: "C82C20")
  includeAsset("../assets/palettes/room-effects-and-actors.json", "som.palette.bgr555", palette: "C82C3E")
  includeAsset("../assets/palettes/room-effects-and-actors.json", "som.palette.bgr555", palette: "C82C5C")
  includeAsset("../assets/palettes/room-effects-and-actors.json", "som.palette.bgr555", palette: "C82C7A")
  includeAsset("../assets/palettes/room-effects-and-actors.json", "som.palette.bgr555", palette: "C82C98")
  includeAsset("../assets/palettes/room-effects-and-actors.json", "som.palette.bgr555", palette: "C82CB6")
  includeAsset("../assets/palettes/room-effects-and-actors.json", "som.palette.bgr555", palette: "C82CD4")
  includeAsset("../assets/palettes/rom-palettes.json", "som.palette.bgr555", palette: "C82CF2")
  includeAsset("../assets/palettes/rom-palettes.json", "som.palette.bgr555", palette: "C82D10")
  includeAsset("../assets/palettes/rom-palettes.json", "som.palette.bgr555", palette: "C82D2E")

BirdDeathPrimaryPalette:
  includeAsset("../assets/palettes/rom-palettes.json", "som.palette.bgr555", palette: "C82D4C")

GhostDeathPrimaryPalette:
  includeAsset("../assets/palettes/rom-palettes.json", "som.palette.bgr555", palette: "C82D6A")

BubbleDeathPrimaryPalette:
  includeAsset("../assets/palettes/rom-palettes.json", "som.palette.bgr555", palette: "C82D88")

ToughMonsterDeathPrimaryPalette:
  includeAsset("../assets/palettes/rom-palettes.json", "som.palette.bgr555", palette: "C82DA6")

PumpkinBombExplosionPrimaryPalette:
  includeAsset("../assets/palettes/rom-palettes.json", "som.palette.bgr555", palette: "C82DC4")

BeastDeathPrimaryPalette:
  includeAsset("../assets/palettes/rom-palettes.json", "som.palette.bgr555", palette: "C82DE2")

struct RoomNpcPaletteSlotSelectors $0
  .paletteIds: db[4] ; +$0 Actor palette indices for four NPC slots in native order.
endstruct

; Four actor palette IDs per room selector populate NPC OBJ colors $82, $A2, $C2 and $E2 in order.
; The seven-bit selector addresses all 128 records, including the $FF-filled tail.
dataStructs RoomNpcPaletteSets: RoomNpcPaletteSlotSelectors count 128 firstindex 0
  [0] = { paletteIds = [$83, $84, $85, $86] }
  [1] = { paletteIds = [$80, $81, $82, $83] }
  [2] = { paletteIds = [$80, $C0, $D8, $C1] }
  [3] = { paletteIds = [$83, $C5, $C7, $C8] }
  [4] = { paletteIds = [$C5, $C7, $C8, $CA] }
  [5] = { paletteIds = [$06, $25, $06, $25] }
  [6] = { paletteIds = [$98, $99, $9B, $9C] }
  [7] = { paletteIds = [$9D, $A0, $A1, $A3] }
  [8] = { paletteIds = [$A6, $A8, $A9, $AA] }
  [9] = { paletteIds = [$C2, $C3, $CB, $CE] }
  [10] = { paletteIds = [$C4, $C5, $C6, $C7] }
  [11] = { paletteIds = [$C8, $C9, $CA, $C4] }
  [12] = { paletteIds = [$9E, $E1, $E0, $CD] }
  [13] = { paletteIds = [$55, $55, $55, $55] }
  [14] = { paletteIds = [$D9, $DA, $CB, $CE] }
  [15] = { paletteIds = [$C5, $C6, $C4, $CF] }
  [16] = { paletteIds = [$C0, $C1, $C5, $A0] }
  [17] = { paletteIds = [$C5, $C6, $CF, $A0] }
  [18] = { paletteIds = [$AC, $B7, $99, $A0] }
  [19] = { paletteIds = [$A1, $B1, $DF, $A0] }
  [20] = { paletteIds = [$A1, $B1, $DF, $B6] }
  [21] = { paletteIds = [$C5, $C6, $EA, $A0] }
  [22] = { paletteIds = [$81, $06, $A0, $A0] }
  [23] = { paletteIds = [$B7, $C5, $A6, $BC] }
  [24] = { paletteIds = [$CF, $A6, $C5, $C6] }
  [25] = { paletteIds = [$BB, $A6, $C5, $81] }
  [26] = { paletteIds = [$A0, $BD, $BC, $B7] }
  [27] = { paletteIds = [$9A, $9C, $9B, $82] }
  [28] = { paletteIds = [$00, $9B, $C6, $82] }
  [29] = { paletteIds = [$B7, $EA, $C4, $BC] }
  [30] = { paletteIds = [$B7, $81, $BB, $BC] }
  [31] = { paletteIds = [$A9, $A6, $C8, $C9] }
  [32] = { paletteIds = [$BF, $A6, $AC, $A9] }
  [33] = { paletteIds = [$CF, $C6, $CE, $CA] }
  [34] = { paletteIds = [$91, $91, $91, $91] }
  [35] = { paletteIds = [$9C, $9F, $9F, $9F] }
  [36] = { paletteIds = [$9E, $E1, $E2, $E3] }
  [37] = { paletteIds = [$E1, $E2, $E3, $9C] }
  [38] = { paletteIds = [$DF, $A4, $A5, $A0] }
  [39] = { paletteIds = [$9C, $99, $98, $EA] }
  [40] = { paletteIds = [$B9, $B7, $C4, $A8] }
  [41] = { paletteIds = [$B9, $B7, $C4, $82] }
  [42] = { paletteIds = [$B9, $B7, $B8, $81] }
  [43] = { paletteIds = [$B1, $B7, $B6, $B6] }
  [44] = { paletteIds = [$B9, $B7, $B8, $A8] }
  [45] = { paletteIds = [$CF, $CA, $CF, $9C] }
  [46] = { paletteIds = [$92, $DD, $A5, $C9] }
  [47] = { paletteIds = [$A4, $DD, $A5, $C9] }
  [48] = { paletteIds = [$CA, $BB, $A5, $C9] }
  [49] = { paletteIds = [$CF, $C8, $C9, $A5] }
  [50] = { paletteIds = [$AD, $AE, $EA, $DF] }
  [51] = { paletteIds = [$CB, $B6, $C5, $C2] }
  [52] = { paletteIds = [$C6, $C4, $B6, $CF] }
  [53] = { paletteIds = [$A7, $C3, $C2, $C5] }
  [54] = { paletteIds = [$B0, $C3, $C2, $B6] }
  [55] = { paletteIds = [$A7, $C3, $C2, $B6] }
  [56] = { paletteIds = [$B0, $B1, $B2, $B4] }
  [57] = { paletteIds = [$BD, $B7, $CF, $A0] }
  [58] = { paletteIds = [$B7, $BC, $C6, $C7] }
  [59] = { paletteIds = [$C4, $BC, $B6, $CF] }
  [60] = { paletteIds = [$9C, $BD, $CF, $C6] }
  [61] = { paletteIds = [$C5, $AA, $C7, $D2] }
  [62] = { paletteIds = [$9A, $A0, $9B, $82] }
  [63] = { paletteIds = [$B7, $C4, $BC, $A0] }
  [64] = { paletteIds = [$D2, $BB, $C4, $C9] }
  [65] = { paletteIds = [$C5, $B7, $C7, $CF] }
  [66] = { paletteIds = [$B7, $BC, $C6, $A0] }
  [67] = { paletteIds = [$BB, $C6, $C5, $CF] }
  [68] = { paletteIds = [$C6, $A6, $9C, $CF] }
  [69] = { paletteIds = [$B9, $B8, $A8, $B7] }
  [70] = { paletteIds = [$A7, $C3, $C2, $CB] }
  [71] = { paletteIds = [$A3, $A4, $A5, $00] }
  [72] = { paletteIds = [$CA, $0D, $0D, $0D] }
  [73] = { paletteIds = [$99, $00, $00, $00] }
  [74] = { paletteIds = [$D8, $D8, $D8, $D8] }
  [75] = { paletteIds = [$C0, $C1, $C5, $C6] }
  [76] = { paletteIds = [$CC, $CC, $CC, $CC] }
  [77] = { paletteIds = [$9E, $E0, $E3, $E1] }
  [78] = { paletteIds = [$FF, $FF, $FF, $FF] }
  [79] = { paletteIds = [$FF, $FF, $FF, $FF] }
  [80] = { paletteIds = [$FF, $FF, $FF, $FF] }
  [81] = { paletteIds = [$FF, $FF, $FF, $FF] }
  [82] = { paletteIds = [$FF, $FF, $FF, $FF] }
  [83] = { paletteIds = [$FF, $FF, $FF, $FF] }
  [84] = { paletteIds = [$FF, $FF, $FF, $FF] }
  [85] = { paletteIds = [$FF, $FF, $FF, $FF] }
  [86] = { paletteIds = [$FF, $FF, $FF, $FF] }
  [87] = { paletteIds = [$FF, $FF, $FF, $FF] }
  [88] = { paletteIds = [$FF, $FF, $FF, $FF] }
  [89] = { paletteIds = [$FF, $FF, $FF, $FF] }
  [90] = { paletteIds = [$FF, $FF, $FF, $FF] }
  [91] = { paletteIds = [$FF, $FF, $FF, $FF] }
  [92] = { paletteIds = [$FF, $FF, $FF, $FF] }
  [93] = { paletteIds = [$FF, $FF, $FF, $FF] }
  [94] = { paletteIds = [$FF, $FF, $FF, $FF] }
  [95] = { paletteIds = [$FF, $FF, $FF, $FF] }
  [96] = { paletteIds = [$FF, $FF, $FF, $FF] }
  [97] = { paletteIds = [$FF, $FF, $FF, $FF] }
  [98] = { paletteIds = [$FF, $FF, $FF, $FF] }
  [99] = { paletteIds = [$FF, $FF, $FF, $FF] }
  [100] = { paletteIds = [$FF, $FF, $FF, $FF] }
  [101] = { paletteIds = [$FF, $FF, $FF, $FF] }
  [102] = { paletteIds = [$FF, $FF, $FF, $FF] }
  [103] = { paletteIds = [$FF, $FF, $FF, $FF] }
  [104] = { paletteIds = [$FF, $FF, $FF, $FF] }
  [105] = { paletteIds = [$FF, $FF, $FF, $FF] }
  [106] = { paletteIds = [$FF, $FF, $FF, $FF] }
  [107] = { paletteIds = [$FF, $FF, $FF, $FF] }
  [108] = { paletteIds = [$FF, $FF, $FF, $FF] }
  [109] = { paletteIds = [$FF, $FF, $FF, $FF] }
  [110] = { paletteIds = [$FF, $FF, $FF, $FF] }
  [111] = { paletteIds = [$FF, $FF, $FF, $FF] }
  [112] = { paletteIds = [$FF, $FF, $FF, $FF] }
  [113] = { paletteIds = [$FF, $FF, $FF, $FF] }
  [114] = { paletteIds = [$FF, $FF, $FF, $FF] }
  [115] = { paletteIds = [$FF, $FF, $FF, $FF] }
  [116] = { paletteIds = [$FF, $FF, $FF, $FF] }
  [117] = { paletteIds = [$FF, $FF, $FF, $FF] }
  [118] = { paletteIds = [$FF, $FF, $FF, $FF] }
  [119] = { paletteIds = [$FF, $FF, $FF, $FF] }
  [120] = { paletteIds = [$FF, $FF, $FF, $FF] }
  [121] = { paletteIds = [$FF, $FF, $FF, $FF] }
  [122] = { paletteIds = [$FF, $FF, $FF, $FF] }
  [123] = { paletteIds = [$FF, $FF, $FF, $FF] }
  [124] = { paletteIds = [$FF, $FF, $FF, $FF] }
  [125] = { paletteIds = [$FF, $FF, $FF, $FF] }
  [126] = { paletteIds = [$FF, $FF, $FF, $FF] }
  [127] = { paletteIds = [$FF, $FF, $FF, $FF] }
endDataStructs

; The original partial bindings start at selector $00 and selector $15.
RoomNpcPaletteSetsFrom00 = RoomNpcPaletteSets[0].paletteIds
RoomNpcPaletteSetsFrom15 = RoomNpcPaletteSets[21].paletteIds

; som.md ROM Map 083000 onward (end not specified): Maps / Entry & Exit Data; 4 bytes
; The transition reader masks the exit ID to ten bits. Each four-byte record packs a nine-bit room ID,
; seven-bit X and Y tile positions, the low Y flag, and the entrance flags copied to $7E00E0.
dataStructs MapExits
  [0] = { destination_low = $00, destination_high_and_x = $13, y_and_flag = $11, entrance_flags = $E0 } ; Opening bridge and waterfall (9,8)
  [1] = { destination_low = $81, destination_high_and_x = $24, y_and_flag = $7A, entrance_flags = $C3 } ; First Rabite room (18,61)
  [2] = { destination_low = $10, destination_high_and_x = $66, y_and_flag = $38, entrance_flags = $A2 } ; Potos south route (51,28)
  [3] = { destination_low = $83, destination_high_and_x = $42, y_and_flag = $4A, entrance_flags = $81 } ; Potos village (33,37)
  [4] = { destination_low = $85, destination_high_and_x = $20, y_and_flag = $26, entrance_flags = $84 } ; Goblin rescue camp (16,19)
  [5] = { destination_low = $9F, destination_high_and_x = $14, y_and_flag = $22, entrance_flags = $C3 } ; Potos cannon clearing (10,17)
  [6] = { destination_low = $90, destination_high_and_x = $18, y_and_flag = $2C, entrance_flags = $A2 } ; Pandora town (12,22)
  [7] = { destination_low = $88, destination_high_and_x = $30, y_and_flag = $62, entrance_flags = $81 } ; Water Palace exterior (24,49)
  [8] = { destination_low = $83, destination_high_and_x = $14, y_and_flag = $2E, entrance_flags = $C3 } ; Potos village (10,23)
  [9] = { destination_low = $89, destination_high_and_x = $10, y_and_flag = $32, entrance_flags = $07 } ; Water Palace foyer (8,25)
  [10] = { destination_low = $89, destination_high_and_x = $12, y_and_flag = $32, entrance_flags = $08 } ; Water Palace foyer (9,25)
  [11] = { destination_low = $88, destination_high_and_x = $30, y_and_flag = $3A, entrance_flags = $A0 } ; Water Palace exterior (24,29)
  [12] = { destination_low = $80, destination_high_and_x = $3E, y_and_flag = $74, entrance_flags = $A0 } ; Sword clearing (31,58)
  [13] = { destination_low = $13, destination_high_and_x = $34, y_and_flag = $34, entrance_flags = $A2 } ; Water Palace cannon clearing (26,26)
  [14] = { destination_low = $83, destination_high_and_x = $24, y_and_flag = $4E, entrance_flags = $A0 } ; Potos village (18,39)
  [15] = { destination_low = $90, destination_high_and_x = $28, y_and_flag = $54, entrance_flags = $A0 } ; Pandora town (20,42)
  [16] = { destination_low = $0F, destination_high_and_x = $50, y_and_flag = $30, entrance_flags = $A0 } ; Debug room (40,24)
  [17] = { destination_low = $A0, destination_high_and_x = $26, y_and_flag = $52, entrance_flags = $81 } ; Pandora ruins entrance hall (19,41)
  [18] = { destination_low = $17, destination_high_and_x = $A2, y_and_flag = $B8, entrance_flags = $E4 } ; Pandora-Gaia Navel route (81,92)
  [19] = { destination_low = $A1, destination_high_and_x = $24, y_and_flag = $37, entrance_flags = $87 } ; Pandora ruins first enemy hall (18,27)
  [20] = { destination_low = $A1, destination_high_and_x = $26, y_and_flag = $37, entrance_flags = $88 } ; Pandora ruins first enemy hall (19,27)
  [21] = { destination_low = $90, destination_high_and_x = $36, y_and_flag = $76, entrance_flags = $81 } ; Pandora town (27,59)
  [22] = { destination_low = $1B, destination_high_and_x = $20, y_and_flag = $58, entrance_flags = $81 } ; Flower clearing (16,44)
  [23] = { destination_low = $49, destination_high_and_x = $46, y_and_flag = $84, entrance_flags = $80 } ; Neko cave (35,66)
  [24] = { destination_low = $A8, destination_high_and_x = $34, y_and_flag = $4C, entrance_flags = $E4 } ; Kippo Village (26,38)
  [25] = { destination_low = $90, destination_high_and_x = $1A, y_and_flag = $5C, entrance_flags = $C3 } ; Pandora town (13,46)
  [26] = { destination_low = $19, destination_high_and_x = $68, y_and_flag = $60, entrance_flags = $A0 } ; Gaia Navel exterior (52,48)
  [27] = { destination_low = $17, destination_high_and_x = $24, y_and_flag = $4E, entrance_flags = $C3 } ; Pandora-Gaia Navel route (18,39)
  [28] = { destination_low = $19, destination_high_and_x = $2A, y_and_flag = $34, entrance_flags = $A2 } ; Gaia Navel exterior (21,26)
  [29] = { destination_low = $1C, destination_high_and_x = $12, y_and_flag = $4C, entrance_flags = $80 } ; Haunted woods entrance (9,38)
  [30] = { destination_low = $AA, destination_high_and_x = $14, y_and_flag = $18, entrance_flags = $A2 } ; Pandora ruins exterior (10,12)
  [31] = { destination_low = $AA, destination_high_and_x = $32, y_and_flag = $18, entrance_flags = $A2 } ; Pandora ruins exterior (25,12)
  [32] = { destination_low = $17, destination_high_and_x = $2C, y_and_flag = $3A, entrance_flags = $A2 } ; Pandora-Gaia Navel route (22,29)
  [33] = { destination_low = $A1, destination_high_and_x = $1A, y_and_flag = $61, entrance_flags = $87 } ; Pandora ruins first enemy hall (13,48)
  [34] = { destination_low = $A1, destination_high_and_x = $1C, y_and_flag = $61, entrance_flags = $88 } ; Pandora ruins first enemy hall (14,48)
  [35] = { destination_low = $A5, destination_high_and_x = $20, y_and_flag = $37, entrance_flags = $86 } ; Pandora ruins side rooms (16,27)
  [36] = { destination_low = $A5, destination_high_and_x = $60, y_and_flag = $37, entrance_flags = $85 } ; Pandora ruins side rooms (48,27)
  [37] = { destination_low = $A0, destination_high_and_x = $26, y_and_flag = $2E, entrance_flags = $A0 } ; Pandora ruins entrance hall (19,23)
  [38] = { destination_low = $A1, destination_high_and_x = $0E, y_and_flag = $6F, entrance_flags = $87 } ; Pandora ruins first enemy hall (7,55)
  [39] = { destination_low = $A1, destination_high_and_x = $0E, y_and_flag = $6F, entrance_flags = $88 } ; Pandora ruins first enemy hall (7,55)
  [40] = { destination_low = $A5, destination_high_and_x = $5E, y_and_flag = $37, entrance_flags = $85 } ; Pandora ruins side rooms (47,27)
  [41] = { destination_low = $BC, destination_high_and_x = $19, y_and_flag = $2C, entrance_flags = $80 } ; the Pure Land Snow Dragon event junction (12,22)
  [42] = { destination_low = $A3, destination_high_and_x = $70, y_and_flag = $17, entrance_flags = $AC } ; Pandora ruins final passages (56,11)
  [43] = { destination_low = $BD, destination_high_and_x = $29, y_and_flag = $2E, entrance_flags = $80 } ; the Pure Land Red Dragon event junction (20,23)
  [44] = { destination_low = $A2, destination_high_and_x = $16, y_and_flag = $51, entrance_flags = $85 } ; Pandora ruins inner passages (11,40)
  [45] = { destination_low = $A4, destination_high_and_x = $38, y_and_flag = $57, entrance_flags = $A0 } ; Pandora ruins pre-boss hall (28,43)
  [46] = { destination_low = $BE, destination_high_and_x = $1B, y_and_flag = $28, entrance_flags = $80 } ; the Pure Land Blue Dragon event junction (13,20)
  [47] = { destination_low = $F6, destination_high_and_x = $22, y_and_flag = $34, entrance_flags = $80 } ; the Mana Fortress alternate finale story room (17,26)
  [48] = { destination_low = $A7, destination_high_and_x = $26, y_and_flag = $21, entrance_flags = $A0 } ; Freed villagers chamber (19,16)
  [49] = { destination_low = $A3, destination_high_and_x = $18, y_and_flag = $4F, entrance_flags = $88 } ; Pandora ruins final passages (12,39)
  [50] = { destination_low = $A6, destination_high_and_x = $1C, y_and_flag = $28, entrance_flags = $80 } ; Wall Face arena (14,20)
  [51] = { destination_low = $A3, destination_high_and_x = $16, y_and_flag = $4F, entrance_flags = $87 } ; Pandora ruins final passages (11,39)
  [52] = { destination_low = $A4, destination_high_and_x = $26, y_and_flag = $21, entrance_flags = $A0 } ; Pandora ruins pre-boss hall (19,16)
  [53] = { destination_low = $11, destination_high_and_x = $36, y_and_flag = $46, entrance_flags = $81 } ; Joch trial cave (27,35)
  [54] = { destination_low = $1C, destination_high_and_x = $31, y_and_flag = $8A, entrance_flags = $80 } ; Sleeping goblins cave (24,69)
  [55] = { destination_low = $19, destination_high_and_x = $5C, y_and_flag = $5C, entrance_flags = $A0 } ; Gaia Navel exterior (46,46)
  [56] = { destination_low = $12, destination_high_and_x = $20, y_and_flag = $20, entrance_flags = $A2 } ; mandala-6 route, room 0012 (16,16)
  [57] = { destination_low = $10, destination_high_and_x = $54, y_and_flag = $CA, entrance_flags = $81 } ; Potos south route (42,101)
  [58] = { destination_low = $E9, destination_high_and_x = $21, y_and_flag = $18, entrance_flags = $80 } ; Dark Palace 3 route, room 01E9 (16,12)
  [59] = { destination_low = $FF, destination_high_and_x = $2A, y_and_flag = $1A, entrance_flags = $A0 } ; Mana Fortress exterior landing (21,13)
  [60] = { destination_low = $A2, destination_high_and_x = $52, y_and_flag = $15, entrance_flags = $A0 } ; Pandora ruins inner passages (41,10)
  [61] = { destination_low = $A1, destination_high_and_x = $26, y_and_flag = $11, entrance_flags = $A0 } ; Pandora ruins first enemy hall (19,8)
  [62] = { destination_low = $10, destination_high_and_x = $34, y_and_flag = $36, entrance_flags = $A2 } ; Potos south route (26,27)
  [63] = { destination_low = $13, destination_high_and_x = $48, y_and_flag = $3E, entrance_flags = $81 } ; Water Palace cannon clearing (36,31)
  ; Mana Beast ending room MF-beast-R17 ($0065). Tile (21,67).
  [64] = { destination_low = $65, destination_high_and_x = $2A, y_and_flag = $86, entrance_flags = $A0 }
  ; Mana Beast ending room MF-beast-R16 ($0066). Tile (6,23).
  [65] = { destination_low = $66, destination_high_and_x = $0C, y_and_flag = $2E, entrance_flags = $A0 }
  ; Mana Beast ending room MF-beast-R15 ($0067). Tile (24,52).
  [66] = { destination_low = $67, destination_high_and_x = $30, y_and_flag = $68, entrance_flags = $A0 }
  ; Mana Beast ending room MF-beast-R14 ($0068). Tile (9,46).
  [67] = { destination_low = $68, destination_high_and_x = $12, y_and_flag = $5C, entrance_flags = $A0 }
  ; Mana Beast ending room MF-beast-R11 ($0069). Tile (11,7).
  [68] = { destination_low = $69, destination_high_and_x = $16, y_and_flag = $0E, entrance_flags = $A0 }
  [69] = { destination_low = $28, destination_high_and_x = $16, y_and_flag = $32, entrance_flags = $A2 } ; matango-path: scene research route, room 0028 (11,25)
  [70] = { destination_low = $80, destination_high_and_x = $52, y_and_flag = $66, entrance_flags = $E4 } ; Sword clearing (41,51)
  [71] = { destination_low = $81, destination_high_and_x = $2A, y_and_flag = $4A, entrance_flags = $C3 } ; First Rabite room (21,37)
  [72] = { destination_low = $1D, destination_high_and_x = $3B, y_and_flag = $52, entrance_flags = $AC } ; Gaia Navel chest and switch (29,41)
  [73] = { destination_low = $1C, destination_high_and_x = $31, y_and_flag = $1C, entrance_flags = $8B } ; Sleeping goblins cave (24,14)
  [74] = { destination_low = $82, destination_high_and_x = $36, y_and_flag = $16, entrance_flags = $E4 } ; Sign room (27,11)
  [75] = { destination_low = $82, destination_high_and_x = $36, y_and_flag = $3E, entrance_flags = $E4 } ; Sign room (27,31)
  [76] = { destination_low = $91, destination_high_and_x = $30, y_and_flag = $56, entrance_flags = $81 } ; Pandora castle approach (24,43)
  [77] = { destination_low = $90, destination_high_and_x = $58, y_and_flag = $2C, entrance_flags = $A2 } ; Pandora town (44,22)
  [78] = { destination_low = $1E, destination_high_and_x = $21, y_and_flag = $22, entrance_flags = $AC } ; Gaia Navel bomb chest and switch (16,17)
  [79] = { destination_low = $1D, destination_high_and_x = $33, y_and_flag = $AA, entrance_flags = $8B } ; Gaia Navel chest and switch (25,85)
  [80] = { destination_low = $1D, destination_high_and_x = $30, y_and_flag = $12, entrance_flags = $A0 } ; Haunted woods axe gate (24,9)
  [81] = { destination_low = $22, destination_high_and_x = $3B, y_and_flag = $52, entrance_flags = $E0 } ; Tropicallo arena (29,41)
  [82] = { destination_low = $1F, destination_high_and_x = $31, y_and_flag = $48, entrance_flags = $80 } ; Dwarf village (24,36)
  [83] = { destination_low = $28, destination_high_and_x = $21, y_and_flag = $2C, entrance_flags = $80 } ; Sprite show back room (16,22)
  [84] = { destination_low = $27, destination_high_and_x = $31, y_and_flag = $12, entrance_flags = $A0 } ; Sprite show entrance (24,9)
  [85] = { destination_low = $29, destination_high_and_x = $1B, y_and_flag = $28, entrance_flags = $80 } ; Sprite showroom (13,20)
  [86] = { destination_low = $27, destination_high_and_x = $15, y_and_flag = $14, entrance_flags = $A0 } ; Sprite show entrance (10,10)
  [87] = { destination_low = $29, destination_high_and_x = $27, y_and_flag = $24, entrance_flags = $E4 } ; Sprite showroom (19,18)
  [88] = { destination_low = $01, destination_high_and_x = $1F, y_and_flag = $1F, entrance_flags = $85 } ; Potos shared interior (15,15)
  [89] = { destination_low = $01, destination_high_and_x = $3F, y_and_flag = $23, entrance_flags = $85 } ; Potos shared interior (31,17)
  [90] = { destination_low = $02, destination_high_and_x = $69, y_and_flag = $1F, entrance_flags = $85 } ; Potos Elder house (52,15)
  [91] = { destination_low = $01, destination_high_and_x = $19, y_and_flag = $49, entrance_flags = $85 } ; Potos shared interior (12,36)
  [92] = { destination_low = $03, destination_high_and_x = $29, y_and_flag = $1D, entrance_flags = $85 } ; Potos inn (20,14)
  [93] = { destination_low = $19, destination_high_and_x = $36, y_and_flag = $A0, entrance_flags = $81 } ; Gaia Navel exterior (27,80)
  [94] = { destination_low = $EC, destination_high_and_x = $10, y_and_flag = $2C, entrance_flags = $80 } ; Mana Tree overlook (8,22)
  [95] = { destination_low = $72, destination_high_and_x = $70, y_and_flag = $20, entrance_flags = $E4 } ; empire-1 route, room 0072 (56,16)
  [96] = { destination_low = $9B, destination_high_and_x = $14, y_and_flag = $22, entrance_flags = $C3 } ; empire-1 route, room 009B (10,17)
  [97] = { destination_low = $18, destination_high_and_x = $1F, y_and_flag = $21, entrance_flags = $85 } ; the Kippo Village shop and house interior (15,16)
  [98] = { destination_low = $18, destination_high_and_x = $45, y_and_flag = $21, entrance_flags = $85 } ; the Kippo Village shop and house interior (34,16)
  [99] = { destination_low = $19, destination_high_and_x = $29, y_and_flag = $1D, entrance_flags = $85 } ; the Kippo Village inn (20,14)
  [100] = { destination_low = $18, destination_high_and_x = $53, y_and_flag = $4D, entrance_flags = $85 } ; the Kippo Village shop and house interior (41,38)
  [101] = { destination_low = $83, destination_high_and_x = $48, y_and_flag = $24, entrance_flags = $A0 } ; Potos village (36,18)
  [102] = { destination_low = $02, destination_high_and_x = $63, y_and_flag = $39, entrance_flags = $CF } ; Potos Elder house (49,28)
  [103] = { destination_low = $02, destination_high_and_x = $6B, y_and_flag = $13, entrance_flags = $F0 } ; Potos Elder house (53,9)
  [104] = { destination_low = $10, destination_high_and_x = $6A, y_and_flag = $40, entrance_flags = $E4 } ; Potos south route (53,32)
  [105] = { destination_low = $10, destination_high_and_x = $14, y_and_flag = $6C, entrance_flags = $80 } ; Potos south route (10,54)
  [106] = { destination_low = $F8, destination_high_and_x = $18, y_and_flag = $AE, entrance_flags = $A0 } ; Mana Fortress first interior floor (12,87)
  [107] = { destination_low = $07, destination_high_and_x = $25, y_and_flag = $1D, entrance_flags = $85 } ; Girl's house (18,14)
  [108] = { destination_low = $05, destination_high_and_x = $8B, y_and_flag = $49, entrance_flags = $85 } ; Pandora shared house and shop interiors (69,36)
  [109] = { destination_low = $06, destination_high_and_x = $29, y_and_flag = $1D, entrance_flags = $85 } ; Pandora inn (20,14)
  [110] = { destination_low = $05, destination_high_and_x = $33, y_and_flag = $73, entrance_flags = $85 } ; Pandora shared house and shop interiors (25,57)
  [111] = { destination_low = $05, destination_high_and_x = $1D, y_and_flag = $A5, entrance_flags = $85 } ; Pandora shared house and shop interiors (14,82)
  [112] = { destination_low = $05, destination_high_and_x = $5F, y_and_flag = $79, entrance_flags = $85 } ; Pandora shared house and shop interiors (47,60)
  [113] = { destination_low = $07, destination_high_and_x = $5D, y_and_flag = $0D, entrance_flags = $F0 } ; Girl's house (46,6)
  [114] = { destination_low = $07, destination_high_and_x = $2F, y_and_flag = $0B, entrance_flags = $CF } ; Girl's house (23,5)
  [115] = { destination_low = $90, destination_high_and_x = $40, y_and_flag = $58, entrance_flags = $A0 } ; Pandora town (32,44)
  [116] = { destination_low = $05, destination_high_and_x = $6F, y_and_flag = $1F, entrance_flags = $85 } ; Pandora shared house and shop interiors (55,15)
  [117] = { destination_low = $08, destination_high_and_x = $10, y_and_flag = $0E, entrance_flags = $80 } ; Landing transition (8,7)
  [118] = { destination_low = $27, destination_high_and_x = $28, y_and_flag = $78, entrance_flags = $81 } ; matango-path: scene research route, room 0027 (20,60)
  [119] = { destination_low = $05, destination_high_and_x = $4B, y_and_flag = $9F, entrance_flags = $8B } ; Pandora shared house and shop interiors (37,79)
  [120] = { destination_low = $05, destination_high_and_x = $67, y_and_flag = $6B, entrance_flags = $AC } ; Pandora shared house and shop interiors (51,53)
  [121] = { destination_low = $90, destination_high_and_x = $3C, y_and_flag = $44, entrance_flags = $A0 } ; Pandora town (30,34)
  [122] = { destination_low = $18, destination_high_and_x = $6B, y_and_flag = $11, entrance_flags = $F0 } ; the Kippo Village shop and house interior (53,8)
  [123] = { destination_low = $18, destination_high_and_x = $43, y_and_flag = $0F, entrance_flags = $CF } ; the Kippo Village shop and house interior (33,7)
  [124] = { destination_low = $A8, destination_high_and_x = $36, y_and_flag = $2E, entrance_flags = $A0 } ; Kippo Village (27,23)
  [125] = { destination_low = $1B, destination_high_and_x = $14, y_and_flag = $1C, entrance_flags = $A0 } ; Flower clearing (10,14)
  [126] = { destination_low = $FF, destination_high_and_x = $2A, y_and_flag = $26, entrance_flags = $A0 } ; Mana Fortress exterior landing (21,19)
  [127] = { destination_low = $1F, destination_high_and_x = $16, y_and_flag = $12, entrance_flags = $C0 } ; Haunted woods final teleporter (11,9)
  [128] = { destination_low = $F8, destination_high_and_x = $84, y_and_flag = $BA, entrance_flags = $87 } ; Mana Fortress first interior floor (66,93)
  [129] = { destination_low = $F8, destination_high_and_x = $86, y_and_flag = $BA, entrance_flags = $88 } ; Mana Fortress first interior floor (67,93)
  [130] = { destination_low = $80, destination_high_and_x = $3C, y_and_flag = $36, entrance_flags = $A0 } ; Sword clearing (30,27)
  [131] = { destination_low = $29, destination_high_and_x = $16, y_and_flag = $52, entrance_flags = $C3 } ; Great Forest approach (11,41)
  [132] = { destination_low = $28, destination_high_and_x = $48, y_and_flag = $66, entrance_flags = $E4 } ; matango-path: scene research route, room 0028 (36,51)
  [133] = { destination_low = $34, destination_high_and_x = $1A, y_and_flag = $54, entrance_flags = $C3 } ; Upper Lands spring (13,42)
  [134] = { destination_low = $29, destination_high_and_x = $48, y_and_flag = $66, entrance_flags = $E4 } ; Great Forest approach (36,51)
  [135] = { destination_low = $F8, destination_high_and_x = $2A, y_and_flag = $26, entrance_flags = $87 } ; Mana Fortress first interior floor (21,19)
  [136] = { destination_low = $F8, destination_high_and_x = $2C, y_and_flag = $26, entrance_flags = $88 } ; Mana Fortress first interior floor (22,19)
  [137] = { destination_low = $F8, destination_high_and_x = $4A, y_and_flag = $76, entrance_flags = $87 } ; Mana Fortress first interior floor (37,59)
  [138] = { destination_low = $F8, destination_high_and_x = $4C, y_and_flag = $76, entrance_flags = $88 } ; Mana Fortress first interior floor (38,59)
  [139] = { destination_low = $F9, destination_high_and_x = $1E, y_and_flag = $A6, entrance_flags = $80 } ; Mana Fortress second interior floor (15,83)
  [140] = { destination_low = $F8, destination_high_and_x = $20, y_and_flag = $40, entrance_flags = $A0 } ; Mana Fortress first interior floor (16,32)
  [141] = { destination_low = $04, destination_high_and_x = $21, y_and_flag = $24, entrance_flags = $80 } ; Mantis Ant pit (16,18)
  [142] = { destination_low = $83, destination_high_and_x = $3C, y_and_flag = $36, entrance_flags = $80 } ; Potos village (30,27)
  [143] = { destination_low = $A8, destination_high_and_x = $38, y_and_flag = $4A, entrance_flags = $A0 } ; Kippo Village (28,37)
  [144] = { destination_low = $AB, destination_high_and_x = $14, y_and_flag = $22, entrance_flags = $C3 } ; Cannon Travel Center (10,17)
  [145] = { destination_low = $FA, destination_high_and_x = $4A, y_and_flag = $BE, entrance_flags = $A0 } ; Mana Fortress third interior floor (37,95)
  [146] = { destination_low = $1B, destination_high_and_x = $2A, y_and_flag = $50, entrance_flags = $E4 } ; Flower clearing (21,40)
  [147] = { destination_low = $F8, destination_high_and_x = $20, y_and_flag = $62, entrance_flags = $80 } ; Mana Fortress first interior floor (16,49)
  [148] = { destination_low = $89, destination_high_and_x = $12, y_and_flag = $10, entrance_flags = $AC } ; Water Palace foyer (9,8)
  [149] = { destination_low = $87, destination_high_and_x = $08, y_and_flag = $2C, entrance_flags = $AC } ; Water Palace basement (4,22)
  [150] = { destination_low = $8B, destination_high_and_x = $36, y_and_flag = $1A, entrance_flags = $8B } ; Water Palace seed chamber after Jabberwocky (27,13)
  [151] = { destination_low = $8B, destination_high_and_x = $22, y_and_flag = $7C, entrance_flags = $8B } ; Water Palace seed chamber after Jabberwocky (17,62)
  [152] = { destination_low = $F8, destination_high_and_x = $4A, y_and_flag = $66, entrance_flags = $A0 } ; Mana Fortress first interior floor (37,51)
  [153] = { destination_low = $8C, destination_high_and_x = $10, y_and_flag = $32, entrance_flags = $07 } ; Water Palace corridor (8,25)
  [154] = { destination_low = $8C, destination_high_and_x = $12, y_and_flag = $32, entrance_flags = $08 } ; Water Palace corridor (9,25)
  [155] = { destination_low = $F8, destination_high_and_x = $4C, y_and_flag = $56, entrance_flags = $A0 } ; Mana Fortress first interior floor (38,43)
  [156] = { destination_low = $73, destination_high_and_x = $2E, y_and_flag = $26, entrance_flags = $A2 } ; sewer-1 route, room 0073 (23,19)
  [157] = { destination_low = $8C, destination_high_and_x = $12, y_and_flag = $10, entrance_flags = $AC } ; Water Palace corridor (9,8)
  [158] = { destination_low = $8E, destination_high_and_x = $22, y_and_flag = $7C, entrance_flags = $8B } ; Occupied Water Palace seed chamber (17,62)
  [159] = { destination_low = $98, destination_high_and_x = $1D, y_and_flag = $35, entrance_flags = $88 } ; northern-ruins-6 route, room 0198 (14,26)
  [160] = { destination_low = $8F, destination_high_and_x = $22, y_and_flag = $56, entrance_flags = $80 } ; Jabberwocky arena (17,43)
  [161] = { destination_low = $8B, destination_high_and_x = $22, y_and_flag = $50, entrance_flags = $A0 } ; Water Palace seed chamber after Jabberwocky (17,40)
  [162] = { destination_low = $8F, destination_high_and_x = $22, y_and_flag = $7C, entrance_flags = $8B } ; Jabberwocky arena (17,62)
  [163] = { destination_low = $55, destination_high_and_x = $29, y_and_flag = $1D, entrance_flags = $85 } ; mandala route, room 0155 (20,14)
  [164] = { destination_low = $3F, destination_high_and_x = $40, y_and_flag = $1A, entrance_flags = $A0 } ; mandala route, room 003F (32,13)
  [165] = { destination_low = $56, destination_high_and_x = $3F, y_and_flag = $23, entrance_flags = $85 } ; mandala route, room 0156 (31,17)
  [166] = { destination_low = $56, destination_high_and_x = $1F, y_and_flag = $1F, entrance_flags = $85 } ; mandala route, room 0156 (15,15)
  [167] = { destination_low = $C4, destination_high_and_x = $30, y_and_flag = $56, entrance_flags = $80 } ; Castle approach (24,43)
  [168] = { destination_low = $1C, destination_high_and_x = $34, y_and_flag = $16, entrance_flags = $80 } ; Haunted woods entrance (26,11)
  [169] = { destination_low = $1E, destination_high_and_x = $14, y_and_flag = $30, entrance_flags = $C0 } ; Haunted woods switch (10,24)
  [170] = { destination_low = $1E, destination_high_and_x = $16, y_and_flag = $4C, entrance_flags = $80 } ; Haunted woods switch (11,38)
  [171] = { destination_low = $1F, destination_high_and_x = $2E, y_and_flag = $4C, entrance_flags = $80 } ; Haunted woods final teleporter (23,38)
  [172] = { destination_low = $1D, destination_high_and_x = $30, y_and_flag = $2C, entrance_flags = $E0 } ; Haunted woods axe gate (24,22)
  [173] = { destination_low = $1D, destination_high_and_x = $18, y_and_flag = $4C, entrance_flags = $C0 } ; Haunted woods axe gate (12,38)
  [174] = { destination_low = $26, destination_high_and_x = $20, y_and_flag = $2A, entrance_flags = $80 } ; the Girl recruitment area (16,21)
  [175] = { destination_low = $C4, destination_high_and_x = $30, y_and_flag = $26, entrance_flags = $A0 } ; Castle approach (24,19)
  [176] = { destination_low = $2C, destination_high_and_x = $13, y_and_flag = $44, entrance_flags = $87 } ; Entrance gate hall (9,34)
  [177] = { destination_low = $2C, destination_high_and_x = $13, y_and_flag = $44, entrance_flags = $88 } ; Entrance gate hall (9,34)
  [178] = { destination_low = $27, destination_high_and_x = $48, y_and_flag = $66, entrance_flags = $E4 } ; matango-path: scene research route, room 0027 (36,51)
  [179] = { destination_low = $9E, destination_high_and_x = $14, y_and_flag = $22, entrance_flags = $C3 } ; go-to-desert capture review route, room 009E (10,17)
  [180] = { destination_low = $1E, destination_high_and_x = $14, y_and_flag = $16, entrance_flags = $00 } ; Haunted woods switch (10,11)
  [181] = { destination_low = $7F, destination_high_and_x = $2E, y_and_flag = $22, entrance_flags = $87 } ; empire-1 route, room 007F (23,17)
  [182] = { destination_low = $7F, destination_high_and_x = $2E, y_and_flag = $22, entrance_flags = $88 } ; empire-1 route, room 007F (23,17)
  [183] = { destination_low = $7F, destination_high_and_x = $6C, y_and_flag = $80, entrance_flags = $8B } ; empire-1 route, room 007F (54,64)
  [184] = { destination_low = $7F, destination_high_and_x = $0E, y_and_flag = $10, entrance_flags = $AC } ; empire-1 route, room 007F (7,8)
  [185] = { destination_low = $72, destination_high_and_x = $4E, y_and_flag = $5E, entrance_flags = $A0 } ; empire-1 route, room 0072 (39,47)
  [186] = { destination_low = $7C, destination_high_and_x = $46, y_and_flag = $1C, entrance_flags = $87 } ; empire-1 route, room 007C (35,14)
  [187] = { destination_low = $7C, destination_high_and_x = $46, y_and_flag = $1C, entrance_flags = $88 } ; empire-1 route, room 007C (35,14)
  [188] = { destination_low = $FD, destination_high_and_x = $24, y_and_flag = $2C, entrance_flags = $81 } ; Mana Beast encounter room (18,22)
  [189] = { destination_low = $8A, destination_high_and_x = $26, y_and_flag = $48, entrance_flags = $87 } ; northtown-1 route, room 008A (19,36)
  [190] = { destination_low = $8A, destination_high_and_x = $26, y_and_flag = $48, entrance_flags = $88 } ; northtown-1 route, room 008A (19,36)
  [191] = { destination_low = $FB, destination_high_and_x = $3A, y_and_flag = $14, entrance_flags = $A0 } ; the Mana Fortress finale approach (29,10)
  [192] = { destination_low = $FA, destination_high_and_x = $C2, y_and_flag = $B6, entrance_flags = $80 } ; Mana Fortress third interior floor (97,91)
  [193] = { destination_low = $F9, destination_high_and_x = $80, y_and_flag = $56, entrance_flags = $80 } ; Mana Fortress second interior floor (64,43)
  [194] = { destination_low = $73, destination_high_and_x = $40, y_and_flag = $22, entrance_flags = $A0 } ; sewer-1 route, room 0073 (32,17)
  [195] = { destination_low = $7E, destination_high_and_x = $2C, y_and_flag = $22, entrance_flags = $87 } ; sewer-1 route, room 007E (22,17)
  [196] = { destination_low = $7E, destination_high_and_x = $2C, y_and_flag = $22, entrance_flags = $88 } ; sewer-1 route, room 007E (22,17)
  [197] = { destination_low = $73, destination_high_and_x = $22, y_and_flag = $38, entrance_flags = $A0 } ; sewer-1 route, room 0073 (17,28)
  [198] = { destination_low = $7E, destination_high_and_x = $14, y_and_flag = $22, entrance_flags = $8B } ; sewer-1 route, room 007E (10,17)
  [199] = { destination_low = $7E, destination_high_and_x = $84, y_and_flag = $12, entrance_flags = $AC } ; sewer-1 route, room 007E (66,9)
  [200] = { destination_low = $7E, destination_high_and_x = $76, y_and_flag = $4C, entrance_flags = $87 } ; sewer-1 route, room 007E (59,38)
  [201] = { destination_low = $7E, destination_high_and_x = $76, y_and_flag = $4C, entrance_flags = $88 } ; sewer-1 route, room 007E (59,38)
  [202] = { destination_low = $FB, destination_high_and_x = $0A, y_and_flag = $14, entrance_flags = $C0 } ; the Mana Fortress finale approach (5,10)
  ; Room $01F0 shares the all-FF header with $01F1-$01FF. Controlled loading underflows the zero
  ; definition count for tile-animation slot $3F. The route remains unresolved. Tile (15,21).
  [203] = { destination_low = $F0, destination_high_and_x = $1F, y_and_flag = $2A, entrance_flags = $80 }
  [204] = { destination_low = $B3, destination_high_and_x = $10, y_and_flag = $20, entrance_flags = $80 } ; Clouds and Mana Tree (8,16)
  [205] = { destination_low = $B2, destination_high_and_x = $10, y_and_flag = $10, entrance_flags = $80 } ; Destroyed forest (8,8)
  [206] = { destination_low = $B1, destination_high_and_x = $24, y_and_flag = $38, entrance_flags = $80 } ; Mana Fortress interior (18,28)
  [207] = { destination_low = $B0, destination_high_and_x = $40, y_and_flag = $60, entrance_flags = $80 } ; Mana Fortress exterior (32,48)
  ; Room 010D entrance at tile (27,19); packed flags 88.
  [208] = { destination_low = $0D, destination_high_and_x = $37, y_and_flag = $26, entrance_flags = $88 }
  ; Room 010D entrance at tile (16,20); packed flags 88.
  [209] = { destination_low = $0D, destination_high_and_x = $21, y_and_flag = $28, entrance_flags = $88 }
  [210] = { destination_low = $08, destination_high_and_x = $27, y_and_flag = $3A, entrance_flags = $87 } ; Pandora castle entrance hall (19,29)
  [211] = { destination_low = $08, destination_high_and_x = $29, y_and_flag = $3A, entrance_flags = $88 } ; Pandora castle entrance hall (20,29)
  [212] = { destination_low = $91, destination_high_and_x = $30, y_and_flag = $2E, entrance_flags = $A0 } ; Pandora castle approach (24,23)
  [213] = { destination_low = $09, destination_high_and_x = $5B, y_and_flag = $18, entrance_flags = $8B } ; Pandora castle corridors (45,12)
  [214] = { destination_low = $09, destination_high_and_x = $83, y_and_flag = $18, entrance_flags = $8B } ; Pandora castle corridors (65,12)
  [215] = { destination_low = $09, destination_high_and_x = $43, y_and_flag = $20, entrance_flags = $8B } ; Pandora castle corridors (33,16)
  [216] = { destination_low = $08, destination_high_and_x = $0D, y_and_flag = $2A, entrance_flags = $AC } ; Pandora castle entrance hall (6,21)
  [217] = { destination_low = $08, destination_high_and_x = $39, y_and_flag = $2A, entrance_flags = $AC } ; Pandora castle entrance hall (28,21)
  [218] = { destination_low = $08, destination_high_and_x = $3F, y_and_flag = $2A, entrance_flags = $AC } ; Pandora castle entrance hall (31,21)
  [219] = { destination_low = $0A, destination_high_and_x = $17, y_and_flag = $2E, entrance_flags = $87 } ; Pandora castle noble quarters (11,23)
  [220] = { destination_low = $0A, destination_high_and_x = $19, y_and_flag = $2E, entrance_flags = $88 } ; Pandora castle noble quarters (12,23)
  [221] = { destination_low = $09, destination_high_and_x = $2D, y_and_flag = $0E, entrance_flags = $A0 } ; Pandora castle corridors (22,7)
  ; Room 013A entrance at tile (15,20); packed flags 80.
  [222] = { destination_low = $3A, destination_high_and_x = $1F, y_and_flag = $28, entrance_flags = $80 }
  [223] = { destination_low = $09, destination_high_and_x = $15, y_and_flag = $48, entrance_flags = $89 } ; Pandora castle corridors (10,36)
  [224] = { destination_low = $09, destination_high_and_x = $63, y_and_flag = $4C, entrance_flags = $89 } ; Pandora castle corridors (49,38)
  [225] = { destination_low = $0B, destination_high_and_x = $13, y_and_flag = $24, entrance_flags = $89 } ; Pandora castle side chamber (9,18)
  [226] = { destination_low = $1B, destination_high_and_x = $9D, y_and_flag = $50, entrance_flags = $80 } ; Pandora King's room (78,40)
  [227] = { destination_low = $0C, destination_high_and_x = $0D, y_and_flag = $10, entrance_flags = $AC } ; Pandora castle treasury (6,8)
  [228] = { destination_low = $1B, destination_high_and_x = $8F, y_and_flag = $4E, entrance_flags = $8B } ; Pandora King's room (71,39)
  [229] = { destination_low = $0A, destination_high_and_x = $09, y_and_flag = $10, entrance_flags = $A0 } ; Pandora castle noble quarters (4,8)
  ; Room 010D entrance at tile (41,20); packed flags 8B.
  [230] = { destination_low = $0D, destination_high_and_x = $53, y_and_flag = $28, entrance_flags = $8B }
  [231] = { destination_low = $39, destination_high_and_x = $1B, y_and_flag = $16, entrance_flags = $AC } ; Gnome dungeon - bridge room (13,11)
  [232] = { destination_low = $09, destination_high_and_x = $43, y_and_flag = $0E, entrance_flags = $A0 } ; Pandora castle corridors (33,7)
  [233] = { destination_low = $0D, destination_high_and_x = $21, y_and_flag = $26, entrance_flags = $87 } ; Gnome dungeon - lava room (16,19)
  [234] = { destination_low = $0D, destination_high_and_x = $53, y_and_flag = $14, entrance_flags = $A0 } ; Gnome dungeon - lava room (41,10)
  [235] = { destination_low = $0D, destination_high_and_x = $35, y_and_flag = $26, entrance_flags = $87 } ; Gnome dungeon - lava room (26,19)
  [236] = { destination_low = $0D, destination_high_and_x = $11, y_and_flag = $14, entrance_flags = $A0 } ; Gnome dungeon - lava room (8,10)
  ; Room 013A entrance at tile (16,38); packed flags 8B.
  [237] = { destination_low = $3A, destination_high_and_x = $21, y_and_flag = $4C, entrance_flags = $8B }
  [238] = { destination_low = $20, destination_high_and_x = $11, y_and_flag = $12, entrance_flags = $AC } ; Watts shortcut staircase (8,9)
  [239] = { destination_low = $49, destination_high_and_x = $58, y_and_flag = $7A, entrance_flags = $8B } ; Neko cave (44,61)
  [240] = { destination_low = $21, destination_high_and_x = $27, y_and_flag = $28, entrance_flags = $80 } ; Magic Rope cave (19,20)
  [241] = { destination_low = $1D, destination_high_and_x = $13, y_and_flag = $88, entrance_flags = $A0 } ; Gaia Navel chest and switch (9,68)
  [242] = { destination_low = $1F, destination_high_and_x = $1B, y_and_flag = $82, entrance_flags = $AC } ; Dwarf village (13,65)
  [243] = { destination_low = $1E, destination_high_and_x = $47, y_and_flag = $48, entrance_flags = $8B } ; Gaia Navel bomb chest and switch (35,36)
  [244] = { destination_low = $1F, destination_high_and_x = $45, y_and_flag = $84, entrance_flags = $AC } ; Dwarf village (34,66)
  [245] = { destination_low = $1E, destination_high_and_x = $69, y_and_flag = $48, entrance_flags = $8B } ; Gaia Navel bomb chest and switch (52,36)
  [246] = { destination_low = $20, destination_high_and_x = $11, y_and_flag = $2E, entrance_flags = $8B } ; Watts shortcut staircase (8,23)
  [247] = { destination_low = $26, destination_high_and_x = $2B, y_and_flag = $10, entrance_flags = $AC } ; Watts forge (21,8)
  [248] = { destination_low = $24, destination_high_and_x = $31, y_and_flag = $34, entrance_flags = $85 } ; Dwarf inn (24,26)
  [249] = { destination_low = $1F, destination_high_and_x = $2F, y_and_flag = $1A, entrance_flags = $A0 } ; Dwarf village (23,13)
  [250] = { destination_low = $25, destination_high_and_x = $23, y_and_flag = $22, entrance_flags = $85 } ; Dwarf shop (17,17)
  [251] = { destination_low = $86, destination_high_and_x = $44, y_and_flag = $5A, entrance_flags = $80 } ; cave-opens: scene research route, room 0086 (34,45)
  [252] = { destination_low = $26, destination_high_and_x = $13, y_and_flag = $2A, entrance_flags = $85 } ; Watts forge (9,21)
  [253] = { destination_low = $1F, destination_high_and_x = $1D, y_and_flag = $0C, entrance_flags = $A0 } ; Dwarf village (14,6)
  [254] = { destination_low = $27, destination_high_and_x = $29, y_and_flag = $3C, entrance_flags = $85 } ; Sprite show entrance (20,30)
  [255] = { destination_low = $1F, destination_high_and_x = $31, y_and_flag = $0E, entrance_flags = $A0 } ; Dwarf village (24,7)
  [256] = { destination_low = $13, destination_high_and_x = $16, y_and_flag = $3E, entrance_flags = $A0 } ; Water Palace cannon clearing (11,31)
  [257] = { destination_low = $1E, destination_high_and_x = $4E, y_and_flag = $28, entrance_flags = $80 } ; Haunted woods switch (39,20)
  [258] = { destination_low = $7E, destination_high_and_x = $9E, y_and_flag = $24, entrance_flags = $87 } ; sewer-1 route, room 007E (79,18)
  [259] = { destination_low = $7E, destination_high_and_x = $9E, y_and_flag = $24, entrance_flags = $88 } ; sewer-1 route, room 007E (79,18)
  [260] = { destination_low = $28, destination_high_and_x = $17, y_and_flag = $24, entrance_flags = $C3 } ; Sprite show back room (11,18)
  [261] = { destination_low = $84, destination_high_and_x = $30, y_and_flag = $16, entrance_flags = $E4 } ; Neko's house exterior (24,11)
  [262] = { destination_low = $17, destination_high_and_x = $29, y_and_flag = $1D, entrance_flags = $85 } ; Neko's shop interior (20,14)
  [263] = { destination_low = $10, destination_high_and_x = $1A, y_and_flag = $46, entrance_flags = $C3 } ; Potos south route (13,35)
  [264] = { destination_low = $84, destination_high_and_x = $26, y_and_flag = $26, entrance_flags = $A0 } ; Neko's house exterior (19,19)
  [265] = { destination_low = $11, destination_high_and_x = $15, y_and_flag = $3C, entrance_flags = $87 } ; Wind Palace altar and Grandpa (10,30)
  [266] = { destination_low = $11, destination_high_and_x = $17, y_and_flag = $3C, entrance_flags = $88 } ; Wind Palace altar and Grandpa (11,30)
  ; Room $0110 at tile (37,6). Its three directory starts match Wind Palace altar and Grandpa (room
  ; $0111).
  [267] = { destination_low = $10, destination_high_and_x = $4B, y_and_flag = $0C, entrance_flags = $A0 }
  [268] = { destination_low = $0D, destination_high_and_x = $1B, y_and_flag = $16, entrance_flags = $A0 } ; Gnome dungeon - lava room (13,11)
  [269] = { destination_low = $57, destination_high_and_x = $0F, y_and_flag = $22, entrance_flags = $8B } ; Small dining room (chests / later enemies) (7,17)
  [270] = { destination_low = $2D, destination_high_and_x = $15, y_and_flag = $24, entrance_flags = $85 } ; Polter Chair dining room (10,18)
  [271] = { destination_low = $2C, destination_high_and_x = $13, y_and_flag = $16, entrance_flags = $A0 } ; Entrance gate hall (9,11)
  [272] = { destination_low = $2E, destination_high_and_x = $1F, y_and_flag = $38, entrance_flags = $8B } ; Two-gate corridor (15,28)
  [273] = { destination_low = $2D, destination_high_and_x = $15, y_and_flag = $16, entrance_flags = $A0 } ; Polter Chair dining room (10,11)
  [274] = { destination_low = $2F, destination_high_and_x = $31, y_and_flag = $36, entrance_flags = $80 } ; Switch vestibule outside the prison (24,27)
  [275] = { destination_low = $2E, destination_high_and_x = $11, y_and_flag = $0E, entrance_flags = $A0 } ; Two-gate corridor (8,7)
  [276] = { destination_low = $30, destination_high_and_x = $21, y_and_flag = $32, entrance_flags = $85 } ; Upper gallery and Chocolate chest (16,25)
  [277] = { destination_low = $2F, destination_high_and_x = $11, y_and_flag = $14, entrance_flags = $A0 } ; Switch vestibule outside the prison (8,10)
  [278] = { destination_low = $31, destination_high_and_x = $33, y_and_flag = $36, entrance_flags = $85 } ; Moving-wall corridor (25,27)
  [279] = { destination_low = $30, destination_high_and_x = $21, y_and_flag = $16, entrance_flags = $A0 } ; Upper gallery and Chocolate chest (16,11)
  [280] = { destination_low = $57, destination_high_and_x = $0F, y_and_flag = $22, entrance_flags = $89 } ; Small dining room (chests / later enemies) (7,17)
  [281] = { destination_low = $58, destination_high_and_x = $0F, y_and_flag = $22, entrance_flags = $89 } ; Upper small enemy room (7,17)
  [282] = { destination_low = $6F, destination_high_and_x = $13, y_and_flag = $1A, entrance_flags = $80 } ; mandala-3 route, room 016F (9,13)
  [283] = { destination_low = $3D, destination_high_and_x = $44, y_and_flag = $22, entrance_flags = $A0 } ; mandala-3 route, room 003D (34,17)
  [284] = { destination_low = $3F, destination_high_and_x = $30, y_and_flag = $34, entrance_flags = $81 } ; mandala route, room 003F (24,26)
  [285] = { destination_low = $3D, destination_high_and_x = $16, y_and_flag = $14, entrance_flags = $AC } ; mandala-3 route, room 003D (11,10)
  [286] = { destination_low = $40, destination_high_and_x = $2C, y_and_flag = $7E, entrance_flags = $81 } ; mandala route, room 0040 (22,63)
  [287] = { destination_low = $3F, destination_high_and_x = $24, y_and_flag = $16, entrance_flags = $A2 } ; mandala route, room 003F (18,11)
  [288] = { destination_low = $3E, destination_high_and_x = $26, y_and_flag = $68, entrance_flags = $81 } ; mandala-4 route, room 003E (19,52)
  [289] = { destination_low = $3D, destination_high_and_x = $66, y_and_flag = $14, entrance_flags = $AC } ; mandala-3 route, room 003D (51,10)
  [290] = { destination_low = $12, destination_high_and_x = $1E, y_and_flag = $3E, entrance_flags = $80 } ; mandala-6 route, room 0012 (15,31)
  [291] = { destination_low = $3E, destination_high_and_x = $38, y_and_flag = $26, entrance_flags = $A0 } ; mandala-4 route, room 003E (28,19)
  [292] = { destination_low = $6F, destination_high_and_x = $1E, y_and_flag = $2E, entrance_flags = $80 } ; Gold Tower - Blue Spike arena (15,23)
  [293] = { destination_low = $77, destination_high_and_x = $1E, y_and_flag = $2E, entrance_flags = $80 } ; Gold Tower - Gorgon Bull arena (15,23)
  ; Room $0000 shares Kippo layer placements and the landing transition object header. Controlled
  ; loading writes entity count $1FFF and enters the population guard loop. The route remains
  ; unresolved. Tile (30,32).
  [294] = { destination_low = $00, destination_high_and_x = $3C, y_and_flag = $40, entrance_flags = $85 }
  [295] = { destination_low = $3E, destination_high_and_x = $42, y_and_flag = $1C, entrance_flags = $A0 } ; mandala-4 route, room 003E (33,14)
  [296] = { destination_low = $5A, destination_high_and_x = $2D, y_and_flag = $20, entrance_flags = $AC } ; fire-palace-2 route, room 015A (22,16)
  [297] = { destination_low = $32, destination_high_and_x = $17, y_and_flag = $3C, entrance_flags = $85 } ; Elinee throne room (11,30)
  [298] = { destination_low = $F0, destination_high_and_x = $20, y_and_flag = $38, entrance_flags = $8B } ; fire-palace-3 route, room 00F0 (16,28)
  [299] = { destination_low = $31, destination_high_and_x = $0D, y_and_flag = $16, entrance_flags = $A0 } ; Moving-wall corridor (6,11)
  [300] = { destination_low = $7E, destination_high_and_x = $B8, y_and_flag = $52, entrance_flags = $87 } ; sewer-1 route, room 007E (92,41)
  [301] = { destination_low = $7E, destination_high_and_x = $B8, y_and_flag = $52, entrance_flags = $88 } ; sewer-1 route, room 007E (92,41)
  [302] = { destination_low = $32, destination_high_and_x = $17, y_and_flag = $18, entrance_flags = $A0 } ; Elinee throne room (11,12)
  [303] = { destination_low = $35, destination_high_and_x = $19, y_and_flag = $2E, entrance_flags = $87 } ; Dyluck chamber (12,23)
  [304] = { destination_low = $35, destination_high_and_x = $1B, y_and_flag = $2E, entrance_flags = $88 } ; Dyluck chamber (13,23)
  [305] = { destination_low = $39, destination_high_and_x = $4F, y_and_flag = $4C, entrance_flags = $8B } ; Gnome dungeon - bridge room (39,38)
  [306] = { destination_low = $3A, destination_high_and_x = $1F, y_and_flag = $18, entrance_flags = $A0 } ; Gnome dungeon - boss approach (15,12)
  [307] = { destination_low = $38, destination_high_and_x = $31, y_and_flag = $16, entrance_flags = $AC } ; Gnome dungeon - two-switch room (24,11)
  [308] = { destination_low = $0D, destination_high_and_x = $37, y_and_flag = $16, entrance_flags = $AC } ; Gnome dungeon - lava room (27,11)
  [309] = { destination_low = $73, destination_high_and_x = $44, y_and_flag = $54, entrance_flags = $A0 } ; sewer-1 route, room 0073 (34,42)
  ; Room 0114 entrance at tile (14,30); packed flags 80.
  [310] = { destination_low = $14, destination_high_and_x = $1D, y_and_flag = $3C, entrance_flags = $80 }
  [311] = { destination_low = $40, destination_high_and_x = $7D, y_and_flag = $78, entrance_flags = $80 } ; matango-path: scene research route, room 0140 (62,60)
  [312] = { destination_low = $7B, destination_high_and_x = $94, y_and_flag = $52, entrance_flags = $87 } ; sewer-1 route, room 007B (74,41)
  [313] = { destination_low = $7B, destination_high_and_x = $94, y_and_flag = $52, entrance_flags = $88 } ; sewer-1 route, room 007B (74,41)
  [314] = { destination_low = $36, destination_high_and_x = $1B, y_and_flag = $1E, entrance_flags = $80 } ; Spikey Tiger arena (13,15)
  [315] = { destination_low = $35, destination_high_and_x = $1B, y_and_flag = $22, entrance_flags = $A0 } ; Dyluck chamber (13,17)
  [316] = { destination_low = $34, destination_high_and_x = $0F, y_and_flag = $16, entrance_flags = $AC } ; Prison and Neko (7,11)
  [317] = { destination_low = $2F, destination_high_and_x = $11, y_and_flag = $38, entrance_flags = $8B } ; Switch vestibule outside the prison (8,28)
  [318] = { destination_low = $6D, destination_high_and_x = $14, y_and_flag = $1E, entrance_flags = $C3 } ; Water Palace east route to waterfall cave (10,15)
  [319] = { destination_low = $88, destination_high_and_x = $5A, y_and_flag = $38, entrance_flags = $E4 } ; Water Palace exterior (45,28)
  [320] = { destination_low = $13, destination_high_and_x = $25, y_and_flag = $28, entrance_flags = $80 } ; Undine cave - Iffish room (18,20)
  [321] = { destination_low = $6D, destination_high_and_x = $1A, y_and_flag = $10, entrance_flags = $A0 } ; Water Palace east route to waterfall cave (13,8)
  [322] = { destination_low = $C5, destination_high_and_x = $2E, y_and_flag = $2C, entrance_flags = $80 } ; post boss village route, room 00C5 (23,22)
  [323] = { destination_low = $13, destination_high_and_x = $17, y_and_flag = $14, entrance_flags = $A0 } ; Undine cave - Iffish room (11,10)
  [324] = { destination_low = $15, destination_high_and_x = $21, y_and_flag = $24, entrance_flags = $80 } ; Waterfall cave Tonpole encounter room (16,18)
  [325] = { destination_low = $C5, destination_high_and_x = $30, y_and_flag = $36, entrance_flags = $81 } ; post boss village route, room 00C5 (24,27)
  ; Exit 0146: captured entry to Undine room 0116 at tile (15,32), entrance flags 80; C1E7E6 uses
  ; X=0518.
  [326] = { destination_low = $16, destination_high_and_x = $1F, y_and_flag = $40, entrance_flags = $80 }
  ; Exit 0147: room 0116 trigger words statically return to room 0115 at tile (23,9), entrance flags
  ; A0; return not traversed in this capture.
  [327] = { destination_low = $15, destination_high_and_x = $2F, y_and_flag = $12, entrance_flags = $A0 }
  [328] = { destination_low = $23, destination_high_and_x = $15, y_and_flag = $2A, entrance_flags = $80 } ; Gnome dungeon - entrance orb room (10,21)
  [329] = { destination_low = $1F, destination_high_and_x = $31, y_and_flag = $30, entrance_flags = $A0 } ; Dwarf village (24,24)
  [330] = { destination_low = $38, destination_high_and_x = $31, y_and_flag = $4A, entrance_flags = $8B } ; Gnome dungeon - two-switch room (24,37)
  ; Room 01EF entrance at tile (17,25); packed flags 80.
  [331] = { destination_low = $EF, destination_high_and_x = $23, y_and_flag = $32, entrance_flags = $80 }
  [332] = { destination_low = $45, destination_high_and_x = $2B, y_and_flag = $31, entrance_flags = $80 } ; cave-opens: scene research route, room 0145 (21,24)
  [333] = { destination_low = $4F, destination_high_and_x = $20, y_and_flag = $28, entrance_flags = $81 } ; ice countru 2 route, room 004F (16,20)
  [334] = { destination_low = $98, destination_high_and_x = $1B, y_and_flag = $35, entrance_flags = $87 } ; northern-ruins-6 route, room 0198 (13,26)
  [335] = { destination_low = $97, destination_high_and_x = $1B, y_and_flag = $2C, entrance_flags = $87 } ; northern-ruins-5 route, room 0197 (13,22)
  [336] = { destination_low = $97, destination_high_and_x = $1D, y_and_flag = $2C, entrance_flags = $88 } ; northern-ruins-5 route, room 0197 (14,22)
  [337] = { destination_low = $5B, destination_high_and_x = $21, y_and_flag = $3A, entrance_flags = $8B } ; fire-palace-4 route, room 015B (16,29)
  [338] = { destination_low = $E8, destination_high_and_x = $21, y_and_flag = $18, entrance_flags = $80 } ; Mana Fortress Dread Slime arena (16,12)
  [339] = { destination_low = $F4, destination_high_and_x = $20, y_and_flag = $62, entrance_flags = $80 } ; Mana Fortress Buffy arena (16,49)
  [340] = { destination_low = $F5, destination_high_and_x = $22, y_and_flag = $3E, entrance_flags = $80 } ; the Mana Fortress finale story room (17,31)
  [341] = { destination_low = $27, destination_high_and_x = $3A, y_and_flag = $22, entrance_flags = $A0 } ; matango-path: scene research route, room 0027 (29,17)
  [342] = { destination_low = $41, destination_high_and_x = $31, y_and_flag = $58, entrance_flags = $8B } ; boss-snake: scene research route, room 0141 (24,44)
  [343] = { destination_low = $40, destination_high_and_x = $3B, y_and_flag = $6E, entrance_flags = $AC } ; matango-path: scene research route, room 0140 (29,55)
  [344] = { destination_low = $33, destination_high_and_x = $21, y_and_flag = $16, entrance_flags = $8B } ; boss-snake: scene research route, room 0133 (16,11)
  ; Mana Beast ending room MF-beast-R09 ($006A). Tile (11,22).
  [345] = { destination_low = $6A, destination_high_and_x = $16, y_and_flag = $2C, entrance_flags = $A0 }
  [346] = { destination_low = $43, destination_high_and_x = $29, y_and_flag = $44, entrance_flags = $8B } ; boss-snake: scene research route, room 0143 (20,34)
  [347] = { destination_low = $42, destination_high_and_x = $27, y_and_flag = $48, entrance_flags = $AC } ; boss-snake: scene research route, room 0142 (19,36)
  [348] = { destination_low = $11, destination_high_and_x = $1D, y_and_flag = $3C, entrance_flags = $87 } ; Wind Palace altar and Grandpa (14,30)
  [349] = { destination_low = $11, destination_high_and_x = $1D, y_and_flag = $3C, entrance_flags = $88 } ; Wind Palace altar and Grandpa (14,30)
  [350] = { destination_low = $2F, destination_high_and_x = $20, y_and_flag = $34, entrance_flags = $A0 } ; Wind Palace approach (16,26)
  [351] = { destination_low = $C5, destination_high_and_x = $28, y_and_flag = $1A, entrance_flags = $A2 } ; post boss village route, room 00C5 (20,13)
  [352] = { destination_low = $42, destination_high_and_x = $15, y_and_flag = $38, entrance_flags = $AC } ; boss-snake: scene research route, room 0142 (10,28)
  [353] = { destination_low = $43, destination_high_and_x = $1B, y_and_flag = $2C, entrance_flags = $8B } ; boss-snake: scene research route, room 0143 (13,22)
  [354] = { destination_low = $41, destination_high_and_x = $41, y_and_flag = $46, entrance_flags = $AC } ; boss-snake: scene research route, room 0141 (32,35)
  [355] = { destination_low = $42, destination_high_and_x = $35, y_and_flag = $40, entrance_flags = $8B } ; boss-snake: scene research route, room 0142 (26,32)
  [356] = { destination_low = $42, destination_high_and_x = $39, y_and_flag = $22, entrance_flags = $8B } ; boss-snake: scene research route, room 0142 (28,17)
  [357] = { destination_low = $41, destination_high_and_x = $43, y_and_flag = $28, entrance_flags = $AC } ; boss-snake: scene research route, room 0141 (33,20)
  [358] = { destination_low = $41, destination_high_and_x = $1D, y_and_flag = $26, entrance_flags = $AC } ; boss-snake: scene research route, room 0141 (14,19)
  [359] = { destination_low = $42, destination_high_and_x = $0D, y_and_flag = $1C, entrance_flags = $8B } ; boss-snake: scene research route, room 0142 (6,14)
  [360] = { destination_low = $40, destination_high_and_x = $2F, y_and_flag = $64, entrance_flags = $AC } ; matango-path: scene research route, room 0140 (23,50)
  [361] = { destination_low = $41, destination_high_and_x = $27, y_and_flag = $42, entrance_flags = $8B } ; boss-snake: scene research route, room 0141 (19,33)
  [362] = { destination_low = $40, destination_high_and_x = $53, y_and_flag = $20, entrance_flags = $A0 } ; matango-path: scene research route, room 0140 (41,16)
  [363] = { destination_low = $41, destination_high_and_x = $67, y_and_flag = $22, entrance_flags = $8B } ; boss-snake: scene research route, room 0141 (51,17)
  [364] = { destination_low = $40, destination_high_and_x = $5F, y_and_flag = $1E, entrance_flags = $AC } ; matango-path: scene research route, room 0140 (47,15)
  [365] = { destination_low = $45, destination_high_and_x = $27, y_and_flag = $11, entrance_flags = $A0 } ; cave-opens: scene research route, room 0145 (19,8)
  [366] = { destination_low = $40, destination_high_and_x = $1D, y_and_flag = $2E, entrance_flags = $80 } ; matango-path: scene research route, room 0140 (14,23)
  [367] = { destination_low = $40, destination_high_and_x = $17, y_and_flag = $72, entrance_flags = $A0 } ; matango-path: scene research route, room 0140 (11,57)
  [368] = { destination_low = $7B, destination_high_and_x = $B8, y_and_flag = $7A, entrance_flags = $8B } ; sewer-1 route, room 007B (92,61)
  [369] = { destination_low = $7B, destination_high_and_x = $A6, y_and_flag = $46, entrance_flags = $AC } ; sewer-1 route, room 007B (83,35)
  [370] = { destination_low = $7A, destination_high_and_x = $5C, y_and_flag = $12, entrance_flags = $AC } ; sewer-1 route, room 007A (46,9)
  [371] = { destination_low = $7B, destination_high_and_x = $8E, y_and_flag = $7A, entrance_flags = $8B } ; sewer-1 route, room 007B (71,61)
  [372] = { destination_low = $7A, destination_high_and_x = $56, y_and_flag = $3E, entrance_flags = $A0 } ; sewer-1 route, room 007A (43,31)
  [373] = { destination_low = $7A, destination_high_and_x = $48, y_and_flag = $24, entrance_flags = $87 } ; sewer-1 route, room 007A (36,18)
  [374] = { destination_low = $7A, destination_high_and_x = $48, y_and_flag = $24, entrance_flags = $88 } ; sewer-1 route, room 007A (36,18)
  [375] = { destination_low = $8A, destination_high_and_x = $70, y_and_flag = $1E, entrance_flags = $8B } ; northtown-1 route, room 008A (56,15)
  [376] = { destination_low = $8A, destination_high_and_x = $A2, y_and_flag = $1E, entrance_flags = $8B } ; northtown-1 route, room 008A (81,15)
  [377] = { destination_low = $8A, destination_high_and_x = $0E, y_and_flag = $44, entrance_flags = $AC } ; northtown-1 route, room 008A (7,34)
  [378] = { destination_low = $8A, destination_high_and_x = $40, y_and_flag = $48, entrance_flags = $AC } ; northtown-1 route, room 008A (32,36)
  [379] = { destination_low = $52, destination_high_and_x = $28, y_and_flag = $5A, entrance_flags = $81 } ; northtown-1 route, room 0052 (20,45)
  [380] = { destination_low = $15, destination_high_and_x = $2C, y_and_flag = $90, entrance_flags = $81 } ; northtown-1 route, room 0015 (22,72)
  [381] = { destination_low = $41, destination_high_and_x = $24, y_and_flag = $35, entrance_flags = $87 } ; mandala-2 route, room 0041 (18,26)
  [382] = { destination_low = $41, destination_high_and_x = $24, y_and_flag = $35, entrance_flags = $88 } ; mandala-2 route, room 0041 (18,26)
  [383] = { destination_low = $40, destination_high_and_x = $26, y_and_flag = $4A, entrance_flags = $A0 } ; mandala route, room 0040 (19,37)
  [384] = { destination_low = $42, destination_high_and_x = $1C, y_and_flag = $25, entrance_flags = $85 } ; mandala-2 route, room 0042 (14,18)
  [385] = { destination_low = $41, destination_high_and_x = $3A, y_and_flag = $15, entrance_flags = $A0 } ; mandala-2 route, room 0041 (29,10)
  [386] = { destination_low = $42, destination_high_and_x = $32, y_and_flag = $27, entrance_flags = $8B } ; mandala-2 route, room 0042 (25,19)
  [387] = { destination_low = $42, destination_high_and_x = $16, y_and_flag = $13, entrance_flags = $AC } ; mandala-2 route, room 0042 (11,9)
  [388] = { destination_low = $40, destination_high_and_x = $26, y_and_flag = $3C, entrance_flags = $A0 } ; mandala route, room 0040 (19,30)
  [389] = { destination_low = $9C, destination_high_and_x = $14, y_and_flag = $22, entrance_flags = $C3 } ; ice-cannon route, room 009C (10,17)
  [390] = { destination_low = $51, destination_high_and_x = $44, y_and_flag = $3E, entrance_flags = $E4 } ; ice countru 2 route, room 0051 (34,31)
  [391] = { destination_low = $42, destination_high_and_x = $3A, y_and_flag = $25, entrance_flags = $87 } ; mandala-2 route, room 0042 (29,18)
  [392] = { destination_low = $42, destination_high_and_x = $3C, y_and_flag = $27, entrance_flags = $88 } ; mandala-2 route, room 0042 (30,19)
  [393] = { destination_low = $14, destination_high_and_x = $12, y_and_flag = $30, entrance_flags = $AC } ; empire-2 route, room 0014 (9,24)
  [394] = { destination_low = $7A, destination_high_and_x = $58, y_and_flag = $52, entrance_flags = $8B } ; sewer-1 route, room 007A (44,41)
  [395] = { destination_low = $59, destination_high_and_x = $1C, y_and_flag = $2A, entrance_flags = $A0 } ; desert-rescue capture review route, room 0059 (14,21)
  [396] = { destination_low = $78, destination_high_and_x = $29, y_and_flag = $1D, entrance_flags = $85 } ; desert-rescue capture review route, room 0178 (20,14)
  [397] = { destination_low = $DE, destination_high_and_x = $22, y_and_flag = $65, entrance_flags = $80 } ; boss-snake: scene research route, room 00DE (17,50)
  [398] = { destination_low = $E0, destination_high_and_x = $2A, y_and_flag = $23, entrance_flags = $A0 } ; matango-cave-entry: scene research route, room 00E0 (21,17)
  [399] = { destination_low = $42, destination_high_and_x = $27, y_and_flag = $52, entrance_flags = $80 } ; boss-snake: scene research route, room 0142 (19,41)
  [400] = { destination_low = $DE, destination_high_and_x = $3C, y_and_flag = $13, entrance_flags = $A0 } ; boss-snake: scene research route, room 00DE (30,9)
  [401] = { destination_low = $E4, destination_high_and_x = $1C, y_and_flag = $3E, entrance_flags = $C3 } ; inn to iceland route, room 00E4 (14,31)
  [402] = { destination_low = $50, destination_high_and_x = $64, y_and_flag = $34, entrance_flags = $E4 } ; inn to iceland route, room 0050 (50,26)
  [403] = { destination_low = $54, destination_high_and_x = $21, y_and_flag = $28, entrance_flags = $80 } ; boat-boss capture review route, room 0154 (16,20)
  [404] = { destination_low = $45, destination_high_and_x = $2E, y_and_flag = $3A, entrance_flags = $80 } ; desert-rescue capture review route, room 0045 (23,29)
  [405] = { destination_low = $2A, destination_high_and_x = $43, y_and_flag = $1B, entrance_flags = $85 } ; inn to iceland route, room 012A (33,13)
  [406] = { destination_low = $2A, destination_high_and_x = $17, y_and_flag = $19, entrance_flags = $85 } ; inn to iceland route, room 012A (11,12)
  [407] = { destination_low = $2A, destination_high_and_x = $3D, y_and_flag = $47, entrance_flags = $85 } ; inn to iceland route, room 012A (30,35)
  [408] = { destination_low = $2A, destination_high_and_x = $0B, y_and_flag = $45, entrance_flags = $85 } ; inn to iceland route, room 012A (5,34)
  [409] = { destination_low = $2B, destination_high_and_x = $29, y_and_flag = $1D, entrance_flags = $85 } ; inn to iceland route, room 012B (20,14)
  [410] = { destination_low = $E4, destination_high_and_x = $1A, y_and_flag = $58, entrance_flags = $A0 } ; inn to iceland route, room 00E4 (13,44)
  [411] = { destination_low = $3B, destination_high_and_x = $27, y_and_flag = $34, entrance_flags = $AC } ; Scorpion ship chest chamber (19,26)
  [412] = { destination_low = $37, destination_high_and_x = $1D, y_and_flag = $22, entrance_flags = $8B } ; Scorpion ship entrance (14,17)
  [413] = { destination_low = $3C, destination_high_and_x = $25, y_and_flag = $36, entrance_flags = $87 } ; Scorpion army chamber (18,27)
  [414] = { destination_low = $3C, destination_high_and_x = $27, y_and_flag = $36, entrance_flags = $88 } ; Scorpion army chamber (19,27)
  [415] = { destination_low = $3D, destination_high_and_x = $25, y_and_flag = $36, entrance_flags = $87 } ; Kilroy arena (18,27)
  [416] = { destination_low = $3D, destination_high_and_x = $27, y_and_flag = $36, entrance_flags = $88 } ; Kilroy arena (19,27)
  [417] = { destination_low = $3B, destination_high_and_x = $27, y_and_flag = $22, entrance_flags = $A0 } ; Scorpion ship chest chamber (19,17)
  [418] = { destination_low = $3C, destination_high_and_x = $27, y_and_flag = $22, entrance_flags = $A0 } ; Scorpion army chamber (19,17)
  [419] = { destination_low = $0E, destination_high_and_x = $25, y_and_flag = $2C, entrance_flags = $85 } ; desert-2 capture review route, room 010E (18,22)
  [420] = { destination_low = $63, destination_high_and_x = $34, y_and_flag = $70, entrance_flags = $A0 } ; desert-boat-2 capture review route, room 0063 (26,56)
  [421] = { destination_low = $63, destination_high_and_x = $44, y_and_flag = $4E, entrance_flags = $8B } ; desert-boat-2 capture review route, room 0063 (34,39)
  [422] = { destination_low = $0E, destination_high_and_x = $41, y_and_flag = $26, entrance_flags = $AC } ; desert-2 capture review route, room 010E (32,19)
  [423] = { destination_low = $3E, destination_high_and_x = $3F, y_and_flag = $40, entrance_flags = $AC } ; desert-boat-2 capture review route, room 013E (31,32)
  [424] = { destination_low = $63, destination_high_and_x = $40, y_and_flag = $34, entrance_flags = $8B } ; desert-boat-2 capture review route, room 0063 (32,26)
  [425] = { destination_low = $0F, destination_high_and_x = $1F, y_and_flag = $26, entrance_flags = $AC } ; desert-2 capture review route, room 010F (15,19)
  [426] = { destination_low = $0F, destination_high_and_x = $11, y_and_flag = $16, entrance_flags = $80 } ; desert-2 capture review route, room 010F (8,11)
  [427] = { destination_low = $63, destination_high_and_x = $3C, y_and_flag = $16, entrance_flags = $8B } ; desert-boat-2 capture review route, room 0063 (30,11)
  [428] = { destination_low = $23, destination_high_and_x = $19, y_and_flag = $10, entrance_flags = $AC } ; Gnome dungeon - entrance orb room (12,8)
  [429] = { destination_low = $44, destination_high_and_x = $19, y_and_flag = $26, entrance_flags = $AC } ; desert-boat-3 capture review route, room 0144 (12,19)
  [430] = { destination_low = $63, destination_high_and_x = $30, y_and_flag = $36, entrance_flags = $8B } ; desert-boat-2 capture review route, room 0063 (24,27)
  [431] = { destination_low = $44, destination_high_and_x = $21, y_and_flag = $2C, entrance_flags = $85 } ; desert-boat-3 capture review route, room 0144 (16,22)
  [432] = { destination_low = $63, destination_high_and_x = $32, y_and_flag = $58, entrance_flags = $A0 } ; desert-boat-2 capture review route, room 0063 (25,44)
  [433] = { destination_low = $3F, destination_high_and_x = $0F, y_and_flag = $18, entrance_flags = $85 } ; desert-boat-2 capture review route, room 013F (7,12)
  [434] = { destination_low = $73, destination_high_and_x = $7E, y_and_flag = $2C, entrance_flags = $A2 } ; sewer-1 route, room 0073 (63,22)
  [435] = { destination_low = $3E, destination_high_and_x = $39, y_and_flag = $5A, entrance_flags = $A0 } ; desert-boat-2 capture review route, room 013E (28,45)
  [436] = { destination_low = $53, destination_high_and_x = $21, y_and_flag = $26, entrance_flags = $87 } ; desert-boat-3 capture review route, room 0153 (16,19)
  [437] = { destination_low = $53, destination_high_and_x = $23, y_and_flag = $26, entrance_flags = $88 } ; desert-boat-3 capture review route, room 0153 (17,19)
  [438] = { destination_low = $44, destination_high_and_x = $23, y_and_flag = $12, entrance_flags = $A0 } ; desert-boat-3 capture review route, room 0144 (17,9)
  [439] = { destination_low = $56, destination_high_and_x = $2A, y_and_flag = $46, entrance_flags = $81 } ; go-to-desert capture review route, room 0056 (21,35)
  [440] = { destination_low = $54, destination_high_and_x = $2E, y_and_flag = $26, entrance_flags = $A2 } ; go-to-desert capture review route, room 0054 (23,19)
  [441] = { destination_low = $55, destination_high_and_x = $46, y_and_flag = $3A, entrance_flags = $E4 } ; go-to-desert capture review route, room 0055 (35,29)
  [442] = { destination_low = $56, destination_high_and_x = $18, y_and_flag = $34, entrance_flags = $C3 } ; go-to-desert capture review route, room 0056 (12,26)
  [443] = { destination_low = $57, destination_high_and_x = $46, y_and_flag = $3A, entrance_flags = $E4 } ; go-to-desert capture review route, room 0057 (35,29)
  [444] = { destination_low = $55, destination_high_and_x = $18, y_and_flag = $34, entrance_flags = $C3 } ; go-to-desert capture review route, room 0055 (12,26)
  [445] = { destination_low = $58, destination_high_and_x = $2A, y_and_flag = $46, entrance_flags = $81 } ; go-to-desert capture review route, room 0058 (21,35)
  [446] = { destination_low = $55, destination_high_and_x = $2E, y_and_flag = $26, entrance_flags = $A2 } ; go-to-desert capture review route, room 0055 (23,19)
  [447] = { destination_low = $44, destination_high_and_x = $2A, y_and_flag = $46, entrance_flags = $81 } ; go-to-desert capture review route, room 0044 (21,35)
  [448] = { destination_low = $57, destination_high_and_x = $2E, y_and_flag = $26, entrance_flags = $A2 } ; go-to-desert capture review route, room 0057 (23,19)
  [449] = { destination_low = $57, destination_high_and_x = $18, y_and_flag = $34, entrance_flags = $C3 } ; go-to-desert capture review route, room 0057 (12,26)
  [450] = { destination_low = $37, destination_high_and_x = $19, y_and_flag = $20, entrance_flags = $A0 } ; Scorpion ship entrance (12,16)
  [451] = { destination_low = $1F, destination_high_and_x = $37, y_and_flag = $40, entrance_flags = $80 } ; Dwarf village (27,32)
  [452] = { destination_low = $56, destination_high_and_x = $46, y_and_flag = $3A, entrance_flags = $E4 } ; go-to-desert capture review route, room 0056 (35,29)
  [453] = { destination_low = $58, destination_high_and_x = $2E, y_and_flag = $26, entrance_flags = $A2 } ; go-to-desert capture review route, room 0058 (23,19)
  [454] = { destination_low = $55, destination_high_and_x = $2A, y_and_flag = $46, entrance_flags = $81 } ; go-to-desert capture review route, room 0055 (21,35)
  [455] = { destination_low = $44, destination_high_and_x = $2E, y_and_flag = $26, entrance_flags = $A2 } ; go-to-desert capture review route, room 0044 (23,19)
  [456] = { destination_low = $57, destination_high_and_x = $2A, y_and_flag = $46, entrance_flags = $81 } ; go-to-desert capture review route, room 0057 (21,35)
  [457] = { destination_low = $44, destination_high_and_x = $46, y_and_flag = $3A, entrance_flags = $E4 } ; go-to-desert capture review route, room 0044 (35,29)
  [458] = { destination_low = $58, destination_high_and_x = $18, y_and_flag = $34, entrance_flags = $C3 } ; go-to-desert capture review route, room 0058 (12,26)
  [459] = { destination_low = $43, destination_high_and_x = $18, y_and_flag = $34, entrance_flags = $C3 } ; desert-2 capture review route, room 0043 (12,26)
  [460] = { destination_low = $50, destination_high_and_x = $1F, y_and_flag = $1F, entrance_flags = $80 } ; matango-cave-entry: scene research route, room 0150 (15,15)
  [461] = { destination_low = $E0, destination_high_and_x = $20, y_and_flag = $43, entrance_flags = $A0 } ; matango-cave-entry: scene research route, room 00E0 (16,33)
  [462] = { destination_low = $51, destination_high_and_x = $17, y_and_flag = $21, entrance_flags = $80 } ; matango-cave-entry: scene research route, room 0151 (11,16)
  [463] = { destination_low = $50, destination_high_and_x = $1F, y_and_flag = $13, entrance_flags = $A0 } ; matango-cave-entry: scene research route, room 0150 (15,9)
  [464] = { destination_low = $52, destination_high_and_x = $0D, y_and_flag = $19, entrance_flags = $80 } ; matango-post-king: scene research route, room 0152 (6,12)
  [465] = { destination_low = $58, destination_high_and_x = $46, y_and_flag = $3A, entrance_flags = $E4 } ; go-to-desert capture review route, room 0058 (35,29)
  [466] = { destination_low = $43, destination_high_and_x = $46, y_and_flag = $3A, entrance_flags = $E4 } ; desert-2 capture review route, room 0043 (35,29)
  [467] = { destination_low = $44, destination_high_and_x = $18, y_and_flag = $34, entrance_flags = $C3 } ; go-to-desert capture review route, room 0044 (12,26)
  [468] = { destination_low = $E0, destination_high_and_x = $30, y_and_flag = $41, entrance_flags = $A0 } ; matango-cave-entry: scene research route, room 00E0 (24,32)
  [469] = { destination_low = $50, destination_high_and_x = $37, y_and_flag = $1F, entrance_flags = $80 } ; matango-cave-entry: scene research route, room 0150 (27,15)
  [470] = { destination_low = $DF, destination_high_and_x = $42, y_and_flag = $29, entrance_flags = $A0 } ; matango-cave-entry: scene research route, room 00DF (33,20)
  [471] = { destination_low = $40, destination_high_and_x = $5F, y_and_flag = $78, entrance_flags = $80 } ; matango-path: scene research route, room 0140 (47,60)
  [472] = { destination_low = $E0, destination_high_and_x = $20, y_and_flag = $65, entrance_flags = $81 } ; matango-cave-entry: scene research route, room 00E0 (16,50)
  [473] = { destination_low = $DF, destination_high_and_x = $1C, y_and_flag = $37, entrance_flags = $AC } ; matango-cave-entry: scene research route, room 00DF (14,27)
  [474] = { destination_low = $62, destination_high_and_x = $34, y_and_flag = $78, entrance_flags = $81 } ; desert-2 capture review route, room 0062 (26,60)
  [475] = { destination_low = $43, destination_high_and_x = $2E, y_and_flag = $26, entrance_flags = $A2 } ; desert-2 capture review route, room 0043 (23,19)
  [476] = { destination_low = $51, destination_high_and_x = $2B, y_and_flag = $11, entrance_flags = $A0 } ; matango-cave-entry: scene research route, room 0151 (21,8)
  ; Room $0032 at tile (15,19). Its three directory starts match Sage event Tasnica route (room
  ; $0033).
  [477] = { destination_low = $32, destination_high_and_x = $1E, y_and_flag = $27, entrance_flags = $80 }
  [478] = { destination_low = $35, destination_high_and_x = $1A, y_and_flag = $54, entrance_flags = $C3 } ; Upper Lands summer (13,42)
  [479] = { destination_low = $34, destination_high_and_x = $48, y_and_flag = $54, entrance_flags = $E4 } ; Upper Lands spring (36,42)
  [480] = { destination_low = $31, destination_high_and_x = $18, y_and_flag = $56, entrance_flags = $81 } ; Upper Lands winter (12,43)
  [481] = { destination_low = $31, destination_high_and_x = $48, y_and_flag = $28, entrance_flags = $E4 } ; Upper Lands winter (36,20)
  [482] = { destination_low = $38, destination_high_and_x = $40, y_and_flag = $32, entrance_flags = $A2 } ; Sprite Village (32,25)
  [483] = { destination_low = $3C, destination_high_and_x = $22, y_and_flag = $26, entrance_flags = $81 } ; Spring Beak arena (17,19)
  [484] = { destination_low = $38, destination_high_and_x = $32, y_and_flag = $48, entrance_flags = $81 } ; Sprite Village (25,36)
  [485] = { destination_low = $34, destination_high_and_x = $40, y_and_flag = $30, entrance_flags = $A2 } ; Upper Lands spring (32,24)
  [486] = { destination_low = $37, destination_high_and_x = $18, y_and_flag = $56, entrance_flags = $81 } ; Upper Lands landing and Moogle camp (12,43)
  [487] = { destination_low = $34, destination_high_and_x = $16, y_and_flag = $30, entrance_flags = $A2 } ; Upper Lands spring (11,24)
  [488] = { destination_low = $5E, destination_high_and_x = $18, y_and_flag = $34, entrance_flags = $C3 } ; returned-salamando route, room 005E (12,26)
  [489] = { destination_low = $45, destination_high_and_x = $46, y_and_flag = $3A, entrance_flags = $E4 } ; desert-rescue capture review route, room 0045 (35,29)
  [490] = { destination_low = $5C, destination_high_and_x = $2E, y_and_flag = $26, entrance_flags = $A2 } ; magic route, room 005C (23,19)
  [491] = { destination_low = $45, destination_high_and_x = $2A, y_and_flag = $46, entrance_flags = $81 } ; desert-rescue capture review route, room 0045 (21,35)
  [492] = { destination_low = $59, destination_high_and_x = $44, y_and_flag = $36, entrance_flags = $E4 } ; desert-rescue capture review route, room 0059 (34,27)
  [493] = { destination_low = $9D, destination_high_and_x = $14, y_and_flag = $22, entrance_flags = $C3 } ; desert-rescue capture review route, room 009D (10,17)
  [494] = { destination_low = $39, destination_high_and_x = $14, y_and_flag = $22, entrance_flags = $C3 } ; Upper Lands cannon clearing (10,17)
  [495] = { destination_low = $35, destination_high_and_x = $48, y_and_flag = $54, entrance_flags = $E4 } ; Upper Lands summer (36,42)
  [496] = { destination_low = $3B, destination_high_and_x = $2E, y_and_flag = $3C, entrance_flags = $80 } ; Rescued Moogle Village (23,30)
  [497] = { destination_low = $3A, destination_high_and_x = $30, y_and_flag = $3A, entrance_flags = $81 } ; Occupied Moogle Village (24,29)
  [498] = { destination_low = $35, destination_high_and_x = $16, y_and_flag = $32, entrance_flags = $A2 } ; Upper Lands summer (11,25)
  [499] = { destination_low = $5D, destination_high_and_x = $46, y_and_flag = $3A, entrance_flags = $E4 } ; returned-salamando route, room 005D (35,29)
  [500] = { destination_low = $5C, destination_high_and_x = $18, y_and_flag = $34, entrance_flags = $C3 } ; magic route, room 005C (12,26)
  [501] = { destination_low = $5F, destination_high_and_x = $18, y_and_flag = $34, entrance_flags = $C3 } ; magic route, room 005F (12,26)
  [502] = { destination_low = $5C, destination_high_and_x = $46, y_and_flag = $3A, entrance_flags = $E4 } ; magic route, room 005C (35,29)
  [503] = { destination_low = $5F, destination_high_and_x = $2E, y_and_flag = $26, entrance_flags = $A2 } ; magic route, room 005F (23,19)
  [504] = { destination_low = $5E, destination_high_and_x = $2A, y_and_flag = $46, entrance_flags = $81 } ; returned-salamando route, room 005E (21,35)
  [505] = { destination_low = $3B, destination_high_and_x = $30, y_and_flag = $3A, entrance_flags = $81 } ; Rescued Moogle Village (24,29)
  ; Room $0032 at tile (15,19). Its three directory starts match Sage event Tasnica route (room
  ; $0033).
  [506] = { destination_low = $32, destination_high_and_x = $1E, y_and_flag = $27, entrance_flags = $80 }
  [507] = { destination_low = $36, destination_high_and_x = $40, y_and_flag = $58, entrance_flags = $81 } ; Upper Lands autumn (32,44)
  [508] = { destination_low = $35, destination_high_and_x = $40, y_and_flag = $30, entrance_flags = $A2 } ; Upper Lands summer (32,24)
  [509] = { destination_low = $47, destination_high_and_x = $39, y_and_flag = $28, entrance_flags = $AC } ; fire-palace route, room 0147 (28,20)
  [510] = { destination_low = $4A, destination_high_and_x = $5D, y_and_flag = $2A, entrance_flags = $8B } ; fire-palace-3 route, room 014A (46,21)
  [511] = { destination_low = $5B, destination_high_and_x = $30, y_and_flag = $30, entrance_flags = $80 } ; boat-boss capture review route, room 005B (24,24)
  [512] = { destination_low = $4B, destination_high_and_x = $28, y_and_flag = $1C, entrance_flags = $A0 } ; enter ice palace route, room 004B (20,14)
  [513] = { destination_low = $37, destination_high_and_x = $48, y_and_flag = $28, entrance_flags = $E4 } ; Upper Lands landing and Moogle camp (36,20)
  [514] = { destination_low = $36, destination_high_and_x = $16, y_and_flag = $30, entrance_flags = $C3 } ; Upper Lands autumn (11,24)
  [515] = { destination_low = $4E, destination_high_and_x = $20, y_and_flag = $46, entrance_flags = $81 } ; ice neko route, room 004E (16,35)
  [516] = { destination_low = $4C, destination_high_and_x = $22, y_and_flag = $2A, entrance_flags = $A2 } ; post boss village route, room 004C (17,21)
  [517] = { destination_low = $53, destination_high_and_x = $20, y_and_flag = $46, entrance_flags = $81 } ; enter ice palace route, room 0053 (16,35)
  [518] = { destination_low = $4C, destination_high_and_x = $4A, y_and_flag = $2A, entrance_flags = $A2 } ; post boss village route, room 004C (37,21)
  [519] = { destination_low = $4B, destination_high_and_x = $28, y_and_flag = $24, entrance_flags = $81 } ; enter ice palace route, room 004B (20,18)
  [520] = { destination_low = $53, destination_high_and_x = $22, y_and_flag = $2C, entrance_flags = $A2 } ; enter ice palace route, room 0053 (17,22)
  [521] = { destination_low = $4C, destination_high_and_x = $23, y_and_flag = $16, entrance_flags = $A2 } ; ice countru 2 route, room 014C (17,11)
  [522] = { destination_low = $60, destination_high_and_x = $29, y_and_flag = $44, entrance_flags = $87 } ; enter ice palace route, room 0160 (20,34)
  [523] = { destination_low = $4D, destination_high_and_x = $23, y_and_flag = $1D, entrance_flags = $85 } ; ice countru 2 route, room 014D (17,14)
  [524] = { destination_low = $60, destination_high_and_x = $29, y_and_flag = $44, entrance_flags = $88 } ; enter ice palace route, room 0160 (20,34)
  [525] = { destination_low = $4C, destination_high_and_x = $1B, y_and_flag = $22, entrance_flags = $81 } ; ice countru 2 route, room 014C (13,17)
  [526] = { destination_low = $4C, destination_high_and_x = $48, y_and_flag = $66, entrance_flags = $81 } ; post boss village route, room 004C (36,51)
  [527] = { destination_low = $4D, destination_high_and_x = $44, y_and_flag = $3E, entrance_flags = $E4 } ; ice countru 2 route, room 004D (34,31)
  [528] = { destination_low = $51, destination_high_and_x = $18, y_and_flag = $4C, entrance_flags = $C3 } ; ice countru 2 route, room 0051 (12,38)
  [529] = { destination_low = $C2, destination_high_and_x = $28, y_and_flag = $1A, entrance_flags = $A2 } ; boreal face route, room 00C2 (20,13)
  [530] = { destination_low = $50, destination_high_and_x = $1C, y_and_flag = $46, entrance_flags = $81 } ; inn to iceland route, room 0050 (14,35)
  [531] = { destination_low = $51, destination_high_and_x = $22, y_and_flag = $2A, entrance_flags = $A2 } ; ice countru 2 route, room 0051 (17,21)
  [532] = { destination_low = $C2, destination_high_and_x = $30, y_and_flag = $36, entrance_flags = $81 } ; boreal face route, room 00C2 (24,27)
  [533] = { destination_low = $4D, destination_high_and_x = $22, y_and_flag = $2A, entrance_flags = $A2 } ; ice countru 2 route, room 004D (17,21)
  [534] = { destination_low = $52, destination_high_and_x = $18, y_and_flag = $4C, entrance_flags = $C3 } ; northtown-1 route, room 0052 (12,38)
  [535] = { destination_low = $50, destination_high_and_x = $64, y_and_flag = $36, entrance_flags = $E4 } ; inn to iceland route, room 0050 (50,27)
  [536] = { destination_low = $4F, destination_high_and_x = $6F, y_and_flag = $21, entrance_flags = $85 } ; post boss village route, room 014F (55,16)
  [537] = { destination_low = $4F, destination_high_and_x = $33, y_and_flag = $75, entrance_flags = $85 } ; post boss village route, room 014F (25,58)
  [538] = { destination_low = $4F, destination_high_and_x = $5F, y_and_flag = $81, entrance_flags = $85 } ; post boss village route, room 014F (47,64)
  [539] = { destination_low = $89, destination_high_and_x = $1B, y_and_flag = $2A, entrance_flags = $87 } ; light house route, room 0189 (13,21)
  [540] = { destination_low = $89, destination_high_and_x = $1B, y_and_flag = $2A, entrance_flags = $88 } ; light house route, room 0189 (13,21)
  [541] = { destination_low = $70, destination_high_and_x = $20, y_and_flag = $22, entrance_flags = $A0 } ; light house route, room 0070 (16,17)
  [542] = { destination_low = $8A, destination_high_and_x = $1B, y_and_flag = $10, entrance_flags = $8B } ; light house route, room 018A (13,8)
  [543] = { destination_low = $89, destination_high_and_x = $1B, y_and_flag = $22, entrance_flags = $AC } ; light house route, room 0189 (13,17)
  [544] = { destination_low = $8B, destination_high_and_x = $1B, y_and_flag = $10, entrance_flags = $8B } ; light house route, room 018B (13,8)
  [545] = { destination_low = $8A, destination_high_and_x = $1B, y_and_flag = $22, entrance_flags = $AC } ; light house route, room 018A (13,17)
  [546] = { destination_low = $8C, destination_high_and_x = $1B, y_and_flag = $10, entrance_flags = $8B } ; light house route, room 018C (13,8)
  [547] = { destination_low = $8B, destination_high_and_x = $1B, y_and_flag = $22, entrance_flags = $AC } ; light house route, room 018B (13,17)
  [548] = { destination_low = $6E, destination_high_and_x = $1A, y_and_flag = $26, entrance_flags = $8B } ; Lighthouse caretaker room (13,19)
  [549] = { destination_low = $8C, destination_high_and_x = $1B, y_and_flag = $22, entrance_flags = $AC } ; light house route, room 018C (13,17)
  [550] = { destination_low = $2F, destination_high_and_x = $24, y_and_flag = $4A, entrance_flags = $81 } ; Wind Palace approach (18,37)
  [551] = { destination_low = $3C, destination_high_and_x = $1C, y_and_flag = $16, entrance_flags = $A2 } ; Spring Beak arena (14,11)
  [552] = { destination_low = $59, destination_high_and_x = $3A, y_and_flag = $48, entrance_flags = $81 } ; desert-rescue capture review route, room 0059 (29,36)
  [553] = { destination_low = $61, destination_high_and_x = $18, y_and_flag = $34, entrance_flags = $C3 } ; returned-salamando route, room 0061 (12,26)
  [554] = { destination_low = $5E, destination_high_and_x = $46, y_and_flag = $3A, entrance_flags = $E4 } ; returned-salamando route, room 005E (35,29)
  [555] = { destination_low = $46, destination_high_and_x = $18, y_and_flag = $34, entrance_flags = $C3 } ; returned-salamando route, room 0046 (12,26)
  [556] = { destination_low = $5F, destination_high_and_x = $46, y_and_flag = $3A, entrance_flags = $E4 } ; magic route, room 005F (35,29)
  [557] = { destination_low = $61, destination_high_and_x = $2E, y_and_flag = $26, entrance_flags = $A2 } ; returned-salamando route, room 0061 (23,19)
  [558] = { destination_low = $60, destination_high_and_x = $2A, y_and_flag = $46, entrance_flags = $81 } ; sage event pre moon palace route, room 0060 (21,35)
  [559] = { destination_low = $46, destination_high_and_x = $2E, y_and_flag = $26, entrance_flags = $A2 } ; returned-salamando route, room 0046 (23,19)
  [560] = { destination_low = $61, destination_high_and_x = $2A, y_and_flag = $46, entrance_flags = $81 } ; returned-salamando route, room 0061 (21,35)
  [561] = { destination_low = $4A, destination_high_and_x = $45, y_and_flag = $26, entrance_flags = $AC } ; fire-palace-3 route, room 014A (34,19)
  [562] = { destination_low = $5A, destination_high_and_x = $34, y_and_flag = $6E, entrance_flags = $81 } ; returned-salamando route, room 005A (26,55)
  [563] = { destination_low = $5D, destination_high_and_x = $2E, y_and_flag = $26, entrance_flags = $A2 } ; returned-salamando route, room 005D (23,19)
  [564] = { destination_low = $5A, destination_high_and_x = $37, y_and_flag = $28, entrance_flags = $8B } ; fire-palace-2 route, room 015A (27,20)
  [565] = { destination_low = $5E, destination_high_and_x = $21, y_and_flag = $14, entrance_flags = $AC } ; Moon Palace - ferry arrival (16,10)
  [566] = { destination_low = $23, destination_high_and_x = $3A, y_and_flag = $30, entrance_flags = $87 } ; sage event pre moon palace route, room 0023 (29,24)
  [567] = { destination_low = $23, destination_high_and_x = $3C, y_and_flag = $30, entrance_flags = $88 } ; sage event pre moon palace route, room 0023 (30,24)
  [568] = { destination_low = $30, destination_high_and_x = $3E, y_and_flag = $16, entrance_flags = $A0 } ; sage event pre moon palace route, room 0030 (31,11)
  [569] = { destination_low = $5E, destination_high_and_x = $21, y_and_flag = $2A, entrance_flags = $87 } ; Moon Palace - ferry arrival (16,21)
  [570] = { destination_low = $5E, destination_high_and_x = $23, y_and_flag = $2A, entrance_flags = $88 } ; Moon Palace - ferry arrival (17,21)
  [571] = { destination_low = $20, destination_high_and_x = $42, y_and_flag = $21, entrance_flags = $A2 } ; sage event pre moon palace route, room 0020 (33,16)
  [572] = { destination_low = $30, destination_high_and_x = $3E, y_and_flag = $3A, entrance_flags = $81 } ; sage event pre moon palace route, room 0030 (31,29)
  [573] = { destination_low = $20, destination_high_and_x = $40, y_and_flag = $67, entrance_flags = $81 } ; sage event pre moon palace route, room 0020 (32,51)
  [574] = { destination_low = $60, destination_high_and_x = $2E, y_and_flag = $26, entrance_flags = $A2 } ; sage event pre moon palace route, room 0060 (23,19)
  [575] = { destination_low = $45, destination_high_and_x = $2E, y_and_flag = $26, entrance_flags = $A2 } ; desert-rescue capture review route, room 0045 (23,19)
  [576] = { destination_low = $21, destination_high_and_x = $16, y_and_flag = $1C, entrance_flags = $80 } ; sage event pre moon palace route, room 0021 (11,14)
  [577] = { destination_low = $22, destination_high_and_x = $16, y_and_flag = $1C, entrance_flags = $A0 } ; moon palace route, room 0022 (11,14)
  [578] = { destination_low = $46, destination_high_and_x = $21, y_and_flag = $2C, entrance_flags = $87 } ; returned-salamando route, room 0146 (16,22)
  [579] = { destination_low = $5A, destination_high_and_x = $3A, y_and_flag = $26, entrance_flags = $A0 } ; returned-salamando route, room 005A (29,19)
  [580] = { destination_low = $46, destination_high_and_x = $21, y_and_flag = $2C, entrance_flags = $88 } ; returned-salamando route, room 0146 (16,22)
  [581] = { destination_low = $47, destination_high_and_x = $17, y_and_flag = $2C, entrance_flags = $80 } ; fire-palace route, room 0147 (11,22)
  [582] = { destination_low = $46, destination_high_and_x = $2D, y_and_flag = $28, entrance_flags = $A0 } ; returned-salamando route, room 0146 (22,20)
  [583] = { destination_low = $48, destination_high_and_x = $2B, y_and_flag = $2C, entrance_flags = $80 } ; fire-palace route, room 0148 (21,22)
  [584] = { destination_low = $46, destination_high_and_x = $15, y_and_flag = $28, entrance_flags = $A0 } ; returned-salamando route, room 0146 (10,20)
  [585] = { destination_low = $49, destination_high_and_x = $25, y_and_flag = $36, entrance_flags = $80 } ; fire-palace-2 route, room 0149 (18,27)
  [586] = { destination_low = $46, destination_high_and_x = $21, y_and_flag = $0E, entrance_flags = $A0 } ; returned-salamando route, room 0146 (16,7)
  [587] = { destination_low = $49, destination_high_and_x = $0D, y_and_flag = $32, entrance_flags = $80 } ; fire-palace-2 route, room 0149 (6,25)
  [588] = { destination_low = $48, destination_high_and_x = $25, y_and_flag = $16, entrance_flags = $A0 } ; fire-palace route, room 0148 (18,11)
  [589] = { destination_low = $4A, destination_high_and_x = $51, y_and_flag = $2A, entrance_flags = $8B } ; fire-palace-3 route, room 014A (40,21)
  [590] = { destination_low = $47, destination_high_and_x = $2D, y_and_flag = $28, entrance_flags = $AC } ; fire-palace route, room 0147 (22,20)
  [591] = { destination_low = $5C, destination_high_and_x = $0D, y_and_flag = $22, entrance_flags = $AC } ; fire-palace route, room 015C (6,17)
  [592] = { destination_low = $48, destination_high_and_x = $1B, y_and_flag = $2C, entrance_flags = $8B } ; fire-palace route, room 0148 (13,22)
  [593] = { destination_low = $49, destination_high_and_x = $3D, y_and_flag = $30, entrance_flags = $8B } ; fire-palace-2 route, room 0149 (30,24)
  [594] = { destination_low = $12, destination_high_and_x = $0F, y_and_flag = $1B, entrance_flags = $80 } ; boss-snake: scene research route, room 0112 (7,13)
  [595] = { destination_low = $E0, destination_high_and_x = $14, y_and_flag = $41, entrance_flags = $A0 } ; matango-cave-entry: scene research route, room 00E0 (10,32)
  [596] = { destination_low = $1A, destination_high_and_x = $15, y_and_flag = $1F, entrance_flags = $80 } ; matango-cave-entry: scene research route, room 011A (10,15)
  [597] = { destination_low = $50, destination_high_and_x = $37, y_and_flag = $17, entrance_flags = $A0 } ; matango-cave-entry: scene research route, room 0150 (27,11)
  [598] = { destination_low = $5C, destination_high_and_x = $2F, y_and_flag = $10, entrance_flags = $AC } ; fire-palace route, room 015C (23,8)
  [599] = { destination_low = $59, destination_high_and_x = $1F, y_and_flag = $0E, entrance_flags = $8B } ; fire-palace-2 route, room 0159 (15,7)
  [600] = { destination_low = $49, destination_high_and_x = $25, y_and_flag = $32, entrance_flags = $AC } ; fire-palace-2 route, room 0149 (18,25)
  [601] = { destination_low = $5A, destination_high_and_x = $37, y_and_flag = $12, entrance_flags = $8B } ; fire-palace-2 route, room 015A (27,9)
  [602] = { destination_low = $59, destination_high_and_x = $37, y_and_flag = $26, entrance_flags = $AC } ; fire-palace-2 route, room 0159 (27,19)
  [603] = { destination_low = $5A, destination_high_and_x = $19, y_and_flag = $28, entrance_flags = $8B } ; fire-palace-2 route, room 015A (12,20)
  [604] = { destination_low = $4A, destination_high_and_x = $0B, y_and_flag = $22, entrance_flags = $AC } ; fire-palace-3 route, room 014A (5,17)
  [605] = { destination_low = $5A, destination_high_and_x = $0F, y_and_flag = $18, entrance_flags = $8B } ; fire-palace-2 route, room 015A (7,12)
  [606] = { destination_low = $4B, destination_high_and_x = $23, y_and_flag = $36, entrance_flags = $AC } ; fire-palace-3 route, room 014B (17,27)
  [607] = { destination_low = $F0, destination_high_and_x = $20, y_and_flag = $2C, entrance_flags = $AC } ; fire-palace-3 route, room 00F0 (16,22)
  [608] = { destination_low = $5D, destination_high_and_x = $1D, y_and_flag = $3A, entrance_flags = $87 } ; fire-palace-5 route, room 015D (14,29)
  [609] = { destination_low = $5D, destination_high_and_x = $1D, y_and_flag = $3A, entrance_flags = $88 } ; fire-palace-5 route, room 015D (14,29)
  [610] = { destination_low = $5B, destination_high_and_x = $21, y_and_flag = $0C, entrance_flags = $A0 } ; fire-palace-4 route, room 015B (16,6)
  [611] = { destination_low = $70, destination_high_and_x = $29, y_and_flag = $2E, entrance_flags = $80 } ; mandala-3 route, room 0170 (20,23)
  [612] = { destination_low = $6F, destination_high_and_x = $13, y_and_flag = $10, entrance_flags = $A0 } ; mandala-3 route, room 016F (9,8)
  [613] = { destination_low = $71, destination_high_and_x = $11, y_and_flag = $2E, entrance_flags = $80 } ; chest route, room 0171 (8,23)
  [614] = { destination_low = $71, destination_high_and_x = $29, y_and_flag = $2E, entrance_flags = $80 } ; chest route, room 0171 (20,23)
  [615] = { destination_low = $71, destination_high_and_x = $41, y_and_flag = $2E, entrance_flags = $80 } ; chest route, room 0171 (32,23)
  [616] = { destination_low = $5F, destination_high_and_x = $1D, y_and_flag = $3C, entrance_flags = $8B } ; Moon Palace - Luna and Moon Seed chamber (14,30)
  [617] = { destination_low = $71, destination_high_and_x = $1D, y_and_flag = $2E, entrance_flags = $80 } ; chest route, room 0171 (14,23)
  [618] = { destination_low = $5E, destination_high_and_x = $21, y_and_flag = $20, entrance_flags = $80 } ; Moon Palace - ferry arrival (16,16)
  [619] = { destination_low = $71, destination_high_and_x = $35, y_and_flag = $2E, entrance_flags = $80 } ; chest route, room 0171 (26,23)
  ; Mana Beast ending room MF-beast-R18 ($006B). Tile (26,35).
  [620] = { destination_low = $6B, destination_high_and_x = $34, y_and_flag = $46, entrance_flags = $A0 }
  [621] = { destination_low = $70, destination_high_and_x = $11, y_and_flag = $14, entrance_flags = $A0 } ; mandala-3 route, room 0170 (8,10)
  [622] = { destination_low = $70, destination_high_and_x = $41, y_and_flag = $14, entrance_flags = $A0 } ; mandala-3 route, room 0170 (32,10)
  ; Mana Beast ending room MF-beast-R06 ($006C). Tile (21,0).
  [623] = { destination_low = $6C, destination_high_and_x = $2A, y_and_flag = $00, entrance_flags = $A0 }
  [624] = { destination_low = $70, destination_high_and_x = $35, y_and_flag = $24, entrance_flags = $A0 } ; mandala-3 route, room 0170 (26,18)
  [625] = { destination_low = $72, destination_high_and_x = $23, y_and_flag = $26, entrance_flags = $80 } ; dark-palace-1 route, room 0172 (17,19)
  [626] = { destination_low = $C1, destination_high_and_x = $15, y_and_flag = $1F, entrance_flags = $80 } ; flammie-flying route, room 01C1 (10,15)
  [627] = { destination_low = $72, destination_high_and_x = $41, y_and_flag = $26, entrance_flags = $80 } ; dark-palace-1 route, room 0172 (32,19)
  [628] = { destination_low = $72, destination_high_and_x = $41, y_and_flag = $26, entrance_flags = $80 } ; dark-palace-1 route, room 0172 (32,19)
  [629] = { destination_low = $72, destination_high_and_x = $13, y_and_flag = $26, entrance_flags = $80 } ; dark-palace-1 route, room 0172 (9,19)
  [630] = { destination_low = $C0, destination_high_and_x = $1B, y_and_flag = $23, entrance_flags = $80 } ; flammie-flying route, room 01C0 (13,17)
  [631] = { destination_low = $72, destination_high_and_x = $35, y_and_flag = $2A, entrance_flags = $80 } ; dark-palace-1 route, room 0172 (26,21)
  [632] = { destination_low = $20, destination_high_and_x = $32, y_and_flag = $23, entrance_flags = $C0 } ; sage event pre moon palace route, room 0020 (25,17)
  [633] = { destination_low = $20, destination_high_and_x = $32, y_and_flag = $5B, entrance_flags = $C0 } ; sage event pre moon palace route, room 0020 (25,45)
  [634] = { destination_low = $71, destination_high_and_x = $41, y_and_flag = $10, entrance_flags = $A0 } ; chest route, room 0171 (32,8)
  [635] = { destination_low = $71, destination_high_and_x = $11, y_and_flag = $14, entrance_flags = $A0 } ; chest route, room 0171 (8,10)
  [636] = { destination_low = $71, destination_high_and_x = $35, y_and_flag = $1C, entrance_flags = $A0 } ; chest route, room 0171 (26,14)
  [637] = { destination_low = $73, destination_high_and_x = $13, y_and_flag = $16, entrance_flags = $80 } ; Side room off the Mandala route (9,11)
  [638] = { destination_low = $C0, destination_high_and_x = $51, y_and_flag = $23, entrance_flags = $80 } ; flammie-flying route, room 01C0 (40,17)
  [639] = { destination_low = $74, destination_high_and_x = $13, y_and_flag = $16, entrance_flags = $80 } ; Dark Palace 2 route, room 0174 (9,11)
  [640] = { destination_low = $C0, destination_high_and_x = $19, y_and_flag = $4B, entrance_flags = $80 } ; flammie-flying route, room 01C0 (12,37)
  [641] = { destination_low = $75, destination_high_and_x = $13, y_and_flag = $2A, entrance_flags = $80 } ; Dark Palace 3 route, room 0175 (9,21)
  [642] = { destination_low = $72, destination_high_and_x = $2D, y_and_flag = $0E, entrance_flags = $A0 } ; dark-palace-1 route, room 0172 (22,7)
  [643] = { destination_low = $76, destination_high_and_x = $21, y_and_flag = $4A, entrance_flags = $80 } ; Dark Palace 3 route, room 0176 (16,37)
  [644] = { destination_low = $6F, destination_high_and_x = $1E, y_and_flag = $32, entrance_flags = $8B } ; Gold Tower - Blue Spike arena (15,25)
  [645] = { destination_low = $75, destination_high_and_x = $13, y_and_flag = $0A, entrance_flags = $A0 } ; Dark Palace 3 route, room 0175 (9,5)
  [646] = { destination_low = $77, destination_high_and_x = $1D, y_and_flag = $3C, entrance_flags = $80 } ; Dark Palace 3 route, room 0177 (14,30)
  [647] = { destination_low = $76, destination_high_and_x = $25, y_and_flag = $16, entrance_flags = $A0 } ; Dark Palace 3 route, room 0176 (18,11)
  [648] = { destination_low = $74, destination_high_and_x = $20, y_and_flag = $38, entrance_flags = $81 } ; Gold City and the locked tower route, room 0074 (16,28)
  [649] = { destination_low = $71, destination_high_and_x = $46, y_and_flag = $2E, entrance_flags = $A2 } ; Gold City (35,23)
  [650] = { destination_low = $7D, destination_high_and_x = $50, y_and_flag = $6C, entrance_flags = $87 } ; Gold City interiors (40,54)
  [651] = { destination_low = $7D, destination_high_and_x = $50, y_and_flag = $6C, entrance_flags = $88 } ; Gold City interiors (40,54)
  [652] = { destination_low = $F1, destination_high_and_x = $1A, y_and_flag = $28, entrance_flags = $80 } ; Fire Palace side room (13,20)
  [653] = { destination_low = $7D, destination_high_and_x = $30, y_and_flag = $48, entrance_flags = $87 } ; Gold City interiors (24,36)
  [654] = { destination_low = $7D, destination_high_and_x = $30, y_and_flag = $48, entrance_flags = $88 } ; Gold City interiors (24,36)
  [655] = { destination_low = $71, destination_high_and_x = $68, y_and_flag = $3C, entrance_flags = $A0 } ; Gold City (52,30)
  [656] = { destination_low = $7D, destination_high_and_x = $0E, y_and_flag = $1E, entrance_flags = $8B } ; Gold City interiors (7,15)
  [657] = { destination_low = $7D, destination_high_and_x = $3C, y_and_flag = $1E, entrance_flags = $8B } ; Gold City interiors (30,15)
  [658] = { destination_low = $7D, destination_high_and_x = $0E, y_and_flag = $3A, entrance_flags = $AC } ; Gold City interiors (7,29)
  [659] = { destination_low = $7D, destination_high_and_x = $3C, y_and_flag = $3A, entrance_flags = $AC } ; Gold City interiors (30,29)
  [660] = { destination_low = $7D, destination_high_and_x = $7E, y_and_flag = $22, entrance_flags = $8B } ; Gold City interiors (63,17)
  [661] = { destination_low = $7D, destination_high_and_x = $30, y_and_flag = $16, entrance_flags = $AC } ; Gold City interiors (24,11)
  [662] = { destination_low = $7D, destination_high_and_x = $1A, y_and_flag = $6C, entrance_flags = $87 } ; Gold City interiors (13,54)
  [663] = { destination_low = $7D, destination_high_and_x = $1A, y_and_flag = $6C, entrance_flags = $88 } ; Gold City interiors (13,54)
  [664] = { destination_low = $75, destination_high_and_x = $2E, y_and_flag = $36, entrance_flags = $AC } ; Gold Tower - first floor (23,27)
  [665] = { destination_low = $7D, destination_high_and_x = $5C, y_and_flag = $48, entrance_flags = $87 } ; Gold City interiors (46,36)
  [666] = { destination_low = $7D, destination_high_and_x = $5C, y_and_flag = $48, entrance_flags = $88 } ; Gold City interiors (46,36)
  [667] = { destination_low = $71, destination_high_and_x = $50, y_and_flag = $74, entrance_flags = $A0 } ; Gold City (40,58)
  [668] = { destination_low = $7D, destination_high_and_x = $74, y_and_flag = $44, entrance_flags = $8B } ; Gold City interiors (58,34)
  [669] = { destination_low = $7D, destination_high_and_x = $50, y_and_flag = $38, entrance_flags = $AC } ; Gold City interiors (40,28)
  [670] = { destination_low = $75, destination_high_and_x = $14, y_and_flag = $44, entrance_flags = $87 } ; Gold Tower - first floor (10,34)
  [671] = { destination_low = $75, destination_high_and_x = $16, y_and_flag = $44, entrance_flags = $88 } ; Gold Tower - first floor (11,34)
  [672] = { destination_low = $74, destination_high_and_x = $20, y_and_flag = $34, entrance_flags = $A0 } ; Gold City and the locked tower route, room 0074 (16,26)
  [673] = { destination_low = $76, destination_high_and_x = $16, y_and_flag = $3C, entrance_flags = $8B } ; Gold Tower - upper floor (11,30)
  [674] = { destination_low = $6F, destination_high_and_x = $1E, y_and_flag = $2A, entrance_flags = $AC } ; Gold Tower - Blue Spike arena (15,21)
  [675] = { destination_low = $77, destination_high_and_x = $1E, y_and_flag = $32, entrance_flags = $8B } ; Gold Tower - Gorgon Bull arena (15,25)
  [676] = { destination_low = $76, destination_high_and_x = $2E, y_and_flag = $36, entrance_flags = $AC } ; Gold Tower - upper floor (23,27)
  [677] = { destination_low = $78, destination_high_and_x = $1C, y_and_flag = $3C, entrance_flags = $8B } ; Gold Tower - Lumina and Light Seed chamber (14,30)
  [678] = { destination_low = $77, destination_high_and_x = $1E, y_and_flag = $2A, entrance_flags = $AC } ; Gold Tower - Gorgon Bull arena (15,21)
  [679] = { destination_low = $14, destination_high_and_x = $44, y_and_flag = $16, entrance_flags = $AC } ; empire-2 route, room 0014 (34,11)
  [680] = { destination_low = $14, destination_high_and_x = $20, y_and_flag = $1A, entrance_flags = $8B } ; empire-2 route, room 0014 (16,13)
  [681] = { destination_low = $14, destination_high_and_x = $74, y_and_flag = $3C, entrance_flags = $80 } ; empire-2 route, room 0014 (58,30)
  [682] = { destination_low = $14, destination_high_and_x = $5A, y_and_flag = $28, entrance_flags = $A0 } ; empire-2 route, room 0014 (45,20)
  [683] = { destination_low = $14, destination_high_and_x = $10, y_and_flag = $7E, entrance_flags = $80 } ; empire-2 route, room 0014 (8,63)
  [684] = { destination_low = $14, destination_high_and_x = $6E, y_and_flag = $16, entrance_flags = $A0 } ; empire-2 route, room 0014 (55,11)
  [685] = { destination_low = $14, destination_high_and_x = $4E, y_and_flag = $80, entrance_flags = $80 } ; empire-2 route, room 0014 (39,64)
  [686] = { destination_low = $14, destination_high_and_x = $12, y_and_flag = $58, entrance_flags = $A0 } ; empire-2 route, room 0014 (9,44)
  [687] = { destination_low = $14, destination_high_and_x = $7C, y_and_flag = $60, entrance_flags = $8B } ; empire-2 route, room 0014 (62,48)
  [688] = { destination_low = $14, destination_high_and_x = $3C, y_and_flag = $56, entrance_flags = $AC } ; empire-2 route, room 0014 (30,43)
  [689] = { destination_low = $72, destination_high_and_x = $76, y_and_flag = $34, entrance_flags = $A0 } ; empire-1 route, room 0072 (59,26)
  [690] = { destination_low = $14, destination_high_and_x = $72, y_and_flag = $80, entrance_flags = $80 } ; empire-2 route, room 0014 (57,64)
  [691] = { destination_low = $61, destination_high_and_x = $15, y_and_flag = $24, entrance_flags = $8B } ; ice palace room 1 route, room 0161 (10,18)
  [692] = { destination_low = $60, destination_high_and_x = $29, y_and_flag = $18, entrance_flags = $AC } ; enter ice palace route, room 0160 (20,12)
  [693] = { destination_low = $62, destination_high_and_x = $15, y_and_flag = $24, entrance_flags = $85 } ; ice palace room 1 route, room 0162 (10,18)
  [694] = { destination_low = $61, destination_high_and_x = $15, y_and_flag = $16, entrance_flags = $A0 } ; ice palace room 1 route, room 0161 (10,11)
  [695] = { destination_low = $63, destination_high_and_x = $17, y_and_flag = $36, entrance_flags = $85 } ; ice palace room 1 route, room 0163 (11,27)
  [696] = { destination_low = $63, destination_high_and_x = $27, y_and_flag = $36, entrance_flags = $85 } ; ice palace room 1 route, room 0163 (19,27)
  [697] = { destination_low = $64, destination_high_and_x = $0F, y_and_flag = $20, entrance_flags = $85 } ; ice palace room 1 route, room 0164 (7,16)
  [698] = { destination_low = $65, destination_high_and_x = $0F, y_and_flag = $20, entrance_flags = $85 } ; ice palace room 1 route, room 0165 (7,16)
  [699] = { destination_low = $63, destination_high_and_x = $17, y_and_flag = $16, entrance_flags = $A0 } ; ice palace room 1 route, room 0163 (11,11)
  [700] = { destination_low = $66, destination_high_and_x = $15, y_and_flag = $26, entrance_flags = $85 } ; ice palace 2 route, room 0166 (10,19)
  [701] = { destination_low = $65, destination_high_and_x = $0F, y_and_flag = $16, entrance_flags = $A0 } ; ice palace room 1 route, room 0165 (7,11)
  [702] = { destination_low = $67, destination_high_and_x = $09, y_and_flag = $20, entrance_flags = $8B } ; ice palace 2 route, room 0167 (4,16)
  [703] = { destination_low = $66, destination_high_and_x = $15, y_and_flag = $14, entrance_flags = $AC } ; ice palace 2 route, room 0166 (10,10)
  [704] = { destination_low = $68, destination_high_and_x = $1F, y_and_flag = $36, entrance_flags = $85 } ; ice palace 2 route, room 0168 (15,27)
  [705] = { destination_low = $67, destination_high_and_x = $3F, y_and_flag = $18, entrance_flags = $A0 } ; ice palace 2 route, room 0167 (31,12)
  [706] = { destination_low = $69, destination_high_and_x = $17, y_and_flag = $26, entrance_flags = $80 } ; ice palace 2 route, room 0169 (11,19)
  [707] = { destination_low = $68, destination_high_and_x = $21, y_and_flag = $18, entrance_flags = $80 } ; ice palace 2 route, room 0168 (16,12)
  [708] = { destination_low = $6A, destination_high_and_x = $0F, y_and_flag = $42, entrance_flags = $80 } ; ice palace 2 route, room 016A (7,33)
  [709] = { destination_low = $68, destination_high_and_x = $21, y_and_flag = $18, entrance_flags = $A0 } ; ice palace 2 route, room 0168 (16,12)
  [710] = { destination_low = $6D, destination_high_and_x = $0F, y_and_flag = $1A, entrance_flags = $80 } ; frost-gigas route, room 016D (7,13)
  [711] = { destination_low = $6A, destination_high_and_x = $1F, y_and_flag = $22, entrance_flags = $A0 } ; ice palace 2 route, room 016A (15,17)
  [712] = { destination_low = $6B, destination_high_and_x = $19, y_and_flag = $2E, entrance_flags = $85 } ; frost-gigas route, room 016B (12,23)
  [713] = { destination_low = $6D, destination_high_and_x = $0F, y_and_flag = $14, entrance_flags = $A0 } ; frost-gigas route, room 016D (7,10)
  [714] = { destination_low = $6C, destination_high_and_x = $13, y_and_flag = $20, entrance_flags = $80 } ; frost-gigas route, room 016C (9,16)
  [715] = { destination_low = $6B, destination_high_and_x = $19, y_and_flag = $28, entrance_flags = $80 } ; frost-gigas route, room 016B (12,20)
  [716] = { destination_low = $62, destination_high_and_x = $0F, y_and_flag = $12, entrance_flags = $A0 } ; ice palace room 1 route, room 0162 (7,9)
  [717] = { destination_low = $62, destination_high_and_x = $1D, y_and_flag = $12, entrance_flags = $A0 } ; ice palace room 1 route, room 0162 (14,9)
  [718] = { destination_low = $90, destination_high_and_x = $33, y_and_flag = $67, entrance_flags = $87 } ; northtown-ruins route, room 0190 (25,51)
  [719] = { destination_low = $90, destination_high_and_x = $35, y_and_flag = $67, entrance_flags = $88 } ; northtown-ruins route, room 0190 (26,51)
  [720] = { destination_low = $15, destination_high_and_x = $2C, y_and_flag = $42, entrance_flags = $A0 } ; northtown-1 route, room 0015 (22,33)
  [721] = { destination_low = $96, destination_high_and_x = $43, y_and_flag = $61, entrance_flags = $85 } ; northtown-ruins route, room 0196 (33,48)
  [722] = { destination_low = $96, destination_high_and_x = $71, y_and_flag = $61, entrance_flags = $85 } ; northtown-ruins route, room 0196 (56,48)
  [723] = { destination_low = $90, destination_high_and_x = $55, y_and_flag = $A1, entrance_flags = $87 } ; northtown-ruins route, room 0190 (42,80)
  [724] = { destination_low = $90, destination_high_and_x = $55, y_and_flag = $A1, entrance_flags = $88 } ; northtown-ruins route, room 0190 (42,80)
  [725] = { destination_low = $99, destination_high_and_x = $61, y_and_flag = $77, entrance_flags = $85 } ; northtown-ruins-3 route, room 0199 (48,59)
  [726] = { destination_low = $99, destination_high_and_x = $61, y_and_flag = $37, entrance_flags = $85 } ; northtown-ruins-3 route, room 0199 (48,27)
  [727] = { destination_low = $90, destination_high_and_x = $35, y_and_flag = $2F, entrance_flags = $A0 } ; northtown-ruins route, room 0190 (26,23)
  [728] = { destination_low = $90, destination_high_and_x = $27, y_and_flag = $93, entrance_flags = $85 } ; northtown-ruins route, room 0190 (19,73)
  [729] = { destination_low = $90, destination_high_and_x = $55, y_and_flag = $8B, entrance_flags = $A0 } ; northtown-ruins route, room 0190 (42,69)
  [730] = { destination_low = $91, destination_high_and_x = $91, y_and_flag = $1D, entrance_flags = $AC } ; northtown-ruins-3 route, room 0191 (72,14)
  [731] = { destination_low = $90, destination_high_and_x = $17, y_and_flag = $9D, entrance_flags = $85 } ; northtown-ruins route, room 0190 (11,78)
  [732] = { destination_low = $91, destination_high_and_x = $91, y_and_flag = $55, entrance_flags = $A0 } ; northtown-ruins-3 route, room 0191 (72,42)
  [733] = { destination_low = $91, destination_high_and_x = $91, y_and_flag = $2F, entrance_flags = $85 } ; northtown-ruins-3 route, room 0191 (72,23)
  [734] = { destination_low = $91, destination_high_and_x = $77, y_and_flag = $9B, entrance_flags = $A0 } ; northtown-ruins-3 route, room 0191 (59,77)
  [735] = { destination_low = $91, destination_high_and_x = $91, y_and_flag = $67, entrance_flags = $85 } ; northtown-ruins-3 route, room 0191 (72,51)
  [736] = { destination_low = $91, destination_high_and_x = $51, y_and_flag = $6B, entrance_flags = $85 } ; northtown-ruins-3 route, room 0191 (40,53)
  [737] = { destination_low = $91, destination_high_and_x = $4B, y_and_flag = $9B, entrance_flags = $A0 } ; northtown-ruins-3 route, room 0191 (37,77)
  [738] = { destination_low = $99, destination_high_and_x = $61, y_and_flag = $37, entrance_flags = $85 } ; northtown-ruins-3 route, room 0199 (48,27)
  [739] = { destination_low = $91, destination_high_and_x = $13, y_and_flag = $6B, entrance_flags = $85 } ; northtown-ruins-3 route, room 0191 (9,53)
  [740] = { destination_low = $91, destination_high_and_x = $1F, y_and_flag = $9B, entrance_flags = $A0 } ; northtown-ruins-3 route, room 0191 (15,77)
  [741] = { destination_low = $91, destination_high_and_x = $27, y_and_flag = $25, entrance_flags = $85 } ; northtown-ruins-3 route, room 0191 (19,18)
  [742] = { destination_low = $91, destination_high_and_x = $13, y_and_flag = $55, entrance_flags = $A0 } ; northtown-ruins-3 route, room 0191 (9,42)
  [743] = { destination_low = $93, destination_high_and_x = $4D, y_and_flag = $4D, entrance_flags = $AC } ; northtown-ruins-3 route, room 0193 (38,38)
  [744] = { destination_low = $24, destination_high_and_x = $2C, y_and_flag = $58, entrance_flags = $87 } ; sage event tasnica route, room 0024 (22,44)
  [745] = { destination_low = $24, destination_high_and_x = $2E, y_and_flag = $58, entrance_flags = $88 } ; sage event tasnica route, room 0024 (23,44)
  [746] = { destination_low = $18, destination_high_and_x = $14, y_and_flag = $22, entrance_flags = $A0 } ; sage event tasnica route, room 0018 (10,17)
  [747] = { destination_low = $1A, destination_high_and_x = $16, y_and_flag = $3A, entrance_flags = $85 } ; sage event tasnica route, room 001A (11,29)
  [748] = { destination_low = $24, destination_high_and_x = $50, y_and_flag = $3E, entrance_flags = $A0 } ; sage event tasnica route, room 0024 (40,31)
  [749] = { destination_low = $25, destination_high_and_x = $40, y_and_flag = $B6, entrance_flags = $8B } ; sage event tasnica route, room 0025 (32,91)
  [750] = { destination_low = $1A, destination_high_and_x = $16, y_and_flag = $14, entrance_flags = $A0 } ; sage event tasnica route, room 001A (11,10)
  [751] = { destination_low = $25, destination_high_and_x = $48, y_and_flag = $74, entrance_flags = $85 } ; sage event tasnica route, room 0025 (36,58)
  [752] = { destination_low = $25, destination_high_and_x = $34, y_and_flag = $A0, entrance_flags = $A0 } ; sage event tasnica route, room 0025 (26,80)
  [753] = { destination_low = $25, destination_high_and_x = $22, y_and_flag = $4C, entrance_flags = $E0 } ; sage event tasnica route, room 0025 (17,38)
  [754] = { destination_low = $25, destination_high_and_x = $36, y_and_flag = $5A, entrance_flags = $C0 } ; sage event tasnica route, room 0025 (27,45)
  [755] = { destination_low = $25, destination_high_and_x = $1A, y_and_flag = $74, entrance_flags = $8B } ; sage event tasnica route, room 0025 (13,58)
  [756] = { destination_low = $25, destination_high_and_x = $14, y_and_flag = $3E, entrance_flags = $AC } ; sage event tasnica route, room 0025 (10,31)
  [757] = { destination_low = $25, destination_high_and_x = $2E, y_and_flag = $1A, entrance_flags = $85 } ; sage event tasnica route, room 0025 (23,13)
  [758] = { destination_low = $91, destination_high_and_x = $17, y_and_flag = $31, entrance_flags = $85 } ; northtown-ruins-3 route, room 0191 (11,24)
  [759] = { destination_low = $93, destination_high_and_x = $17, y_and_flag = $23, entrance_flags = $85 } ; northtown-ruins-3 route, room 0193 (11,17)
  [760] = { destination_low = $93, destination_high_and_x = $1B, y_and_flag = $4D, entrance_flags = $A0 } ; northtown-ruins-3 route, room 0193 (13,38)
  [761] = { destination_low = $93, destination_high_and_x = $6B, y_and_flag = $25, entrance_flags = $85 } ; northtown-ruins-3 route, room 0193 (53,18)
  [762] = { destination_low = $93, destination_high_and_x = $3F, y_and_flag = $67, entrance_flags = $A0 } ; northtown-ruins-3 route, room 0193 (31,51)
  [763] = { destination_low = $93, destination_high_and_x = $47, y_and_flag = $25, entrance_flags = $85 } ; northtown-ruins-3 route, room 0193 (35,18)
  [764] = { destination_low = $93, destination_high_and_x = $1B, y_and_flag = $67, entrance_flags = $A0 } ; northtown-ruins-3 route, room 0193 (13,51)
  [765] = { destination_low = $93, destination_high_and_x = $B9, y_and_flag = $9D, entrance_flags = $A0 } ; northtown-ruins-3 route, room 0193 (92,78)
  [766] = { destination_low = $93, destination_high_and_x = $25, y_and_flag = $77, entrance_flags = $85 } ; northtown-ruins-3 route, room 0193 (18,59)
  [767] = { destination_low = $94, destination_high_and_x = $1B, y_and_flag = $5D, entrance_flags = $AC } ; northtown-ruins-4 route, room 0194 (13,46)
  [768] = { destination_low = $93, destination_high_and_x = $BD, y_and_flag = $B9, entrance_flags = $8B } ; northtown-ruins-3 route, room 0193 (94,92)
  [769] = { destination_low = $93, destination_high_and_x = $BD, y_and_flag = $1D, entrance_flags = $A0 } ; northtown-ruins-3 route, room 0193 (94,14)
  [770] = { destination_low = $93, destination_high_and_x = $4B, y_and_flag = $8B, entrance_flags = $85 } ; northtown-ruins-3 route, room 0193 (37,69)
  [771] = { destination_low = $93, destination_high_and_x = $3F, y_and_flag = $B9, entrance_flags = $A0 } ; northtown-ruins-3 route, room 0193 (31,92)
  [772] = { destination_low = $48, destination_high_and_x = $20, y_and_flag = $28, entrance_flags = $81 } ; Joch doppelganger arena (16,20)
  [773] = { destination_low = $11, destination_high_and_x = $DA, y_and_flag = $16, entrance_flags = $A2 } ; Joch trial cave (109,11)
  [774] = { destination_low = $93, destination_high_and_x = $BD, y_and_flag = $2F, entrance_flags = $85 } ; northtown-ruins-3 route, room 0193 (94,23)
  [775] = { destination_low = $93, destination_high_and_x = $7D, y_and_flag = $91, entrance_flags = $85 } ; northtown-ruins-3 route, room 0193 (62,72)
  [776] = { destination_low = $93, destination_high_and_x = $1B, y_and_flag = $B9, entrance_flags = $A0 } ; northtown-ruins-3 route, room 0193 (13,92)
  [777] = { destination_low = $B0, destination_high_and_x = $35, y_and_flag = $25, entrance_flags = $AC } ; Lost Continent tunnel entrance (26,18)
  [778] = { destination_low = $C3, destination_high_and_x = $08, y_and_flag = $A4, entrance_flags = $8B } ; Lost Continent exterior (4,82)
  [779] = { destination_low = $B1, destination_high_and_x = $89, y_and_flag = $7B, entrance_flags = $80 } ; Underground coral switch tunnel (68,61)
  [780] = { destination_low = $B0, destination_high_and_x = $17, y_and_flag = $1B, entrance_flags = $A0 } ; Lost Continent tunnel entrance (11,13)
  [781] = { destination_low = $94, destination_high_and_x = $3B, y_and_flag = $63, entrance_flags = $A0 } ; northtown-ruins-4 route, room 0194 (29,49)
  [782] = { destination_low = $94, destination_high_and_x = $59, y_and_flag = $25, entrance_flags = $87 } ; northtown-ruins-4 route, room 0194 (44,18)
  [783] = { destination_low = $94, destination_high_and_x = $59, y_and_flag = $25, entrance_flags = $88 } ; northtown-ruins-4 route, room 0194 (44,18)
  [784] = { destination_low = $95, destination_high_and_x = $2B, y_and_flag = $41, entrance_flags = $AC } ; northern-ruins-5 route, room 0195 (21,32)
  [785] = { destination_low = $94, destination_high_and_x = $49, y_and_flag = $2F, entrance_flags = $88 } ; northtown-ruins-4 route, room 0194 (36,23)
  [786] = { destination_low = $9A, destination_high_and_x = $1B, y_and_flag = $2D, entrance_flags = $87 } ; Northtown Ruins side chamber (13,22)
  [787] = { destination_low = $9A, destination_high_and_x = $1D, y_and_flag = $2D, entrance_flags = $88 } ; Northtown Ruins side chamber (14,22)
  [788] = { destination_low = $92, destination_high_and_x = $85, y_and_flag = $7B, entrance_flags = $87 } ; northern-ruins-6 route, room 0192 (66,61)
  [789] = { destination_low = $92, destination_high_and_x = $85, y_and_flag = $7B, entrance_flags = $88 } ; northern-ruins-6 route, room 0192 (66,61)
  [790] = { destination_low = $9A, destination_high_and_x = $1D, y_and_flag = $0F, entrance_flags = $A0 } ; Northtown Ruins side chamber (14,7)
  [791] = { destination_low = $95, destination_high_and_x = $17, y_and_flag = $1F, entrance_flags = $A0 } ; northern-ruins-5 route, room 0195 (11,15)
  [792] = { destination_low = $98, destination_high_and_x = $1B, y_and_flag = $2B, entrance_flags = $85 } ; northern-ruins-6 route, room 0198 (13,21)
  [793] = { destination_low = $92, destination_high_and_x = $85, y_and_flag = $2D, entrance_flags = $A0 } ; northern-ruins-6 route, room 0192 (66,22)
  [794] = { destination_low = $B2, destination_high_and_x = $1F, y_and_flag = $37, entrance_flags = $80 } ; Hydra arena (15,27)
  [795] = { destination_low = $B3, destination_high_and_x = $1F, y_and_flag = $37, entrance_flags = $80 } ; Underground passage after Hydra (15,27)
  [796] = { destination_low = $B1, destination_high_and_x = $1D, y_and_flag = $25, entrance_flags = $A0 } ; Underground coral switch tunnel (14,18)
  [797] = { destination_low = $B4, destination_high_and_x = $13, y_and_flag = $63, entrance_flags = $87 } ; Underground City approach (9,49)
  [798] = { destination_low = $B3, destination_high_and_x = $1F, y_and_flag = $1D, entrance_flags = $A0 } ; Underground passage after Hydra (15,14)
  [799] = { destination_low = $94, destination_high_and_x = $47, y_and_flag = $2F, entrance_flags = $87 } ; northtown-ruins-4 route, room 0194 (35,23)
  [800] = { destination_low = $B4, destination_high_and_x = $15, y_and_flag = $63, entrance_flags = $88 } ; Underground City approach (10,49)
  [801] = { destination_low = $C0, destination_high_and_x = $51, y_and_flag = $4D, entrance_flags = $80 } ; flammie-flying route, room 01C0 (40,38)
  [802] = { destination_low = $96, destination_high_and_x = $39, y_and_flag = $25, entrance_flags = $85 } ; northtown-ruins route, room 0196 (28,18)
  [803] = { destination_low = $96, destination_high_and_x = $43, y_and_flag = $4F, entrance_flags = $A0 } ; northtown-ruins route, room 0196 (33,39)
  [804] = { destination_low = $90, destination_high_and_x = $1F, y_and_flag = $1D, entrance_flags = $A0 } ; northtown-ruins route, room 0190 (15,14)
  [805] = { destination_low = $90, destination_high_and_x = $49, y_and_flag = $1D, entrance_flags = $A0 } ; northtown-ruins route, room 0190 (36,14)
  [806] = { destination_low = $96, destination_high_and_x = $19, y_and_flag = $4F, entrance_flags = $A0 } ; northtown-ruins route, room 0196 (12,39)
  [807] = { destination_low = $96, destination_high_and_x = $15, y_and_flag = $25, entrance_flags = $85 } ; northtown-ruins route, room 0196 (10,18)
  [808] = { destination_low = $15, destination_high_and_x = $14, y_and_flag = $2C, entrance_flags = $A0 } ; northtown-1 route, room 0015 (10,22)
  [809] = { destination_low = $96, destination_high_and_x = $19, y_and_flag = $61, entrance_flags = $87 } ; northtown-ruins route, room 0196 (12,48)
  [810] = { destination_low = $96, destination_high_and_x = $19, y_and_flag = $61, entrance_flags = $88 } ; northtown-ruins route, room 0196 (12,48)
  [811] = { destination_low = $96, destination_high_and_x = $6D, y_and_flag = $25, entrance_flags = $85 } ; northtown-ruins route, room 0196 (54,18)
  [812] = { destination_low = $96, destination_high_and_x = $71, y_and_flag = $4F, entrance_flags = $A0 } ; northtown-ruins route, room 0196 (56,39)
  [813] = { destination_low = $96, destination_high_and_x = $9B, y_and_flag = $4F, entrance_flags = $A0 } ; northtown-ruins route, room 0196 (77,39)
  [814] = { destination_low = $96, destination_high_and_x = $91, y_and_flag = $25, entrance_flags = $85 } ; northtown-ruins route, room 0196 (72,18)
  [815] = { destination_low = $15, destination_high_and_x = $44, y_and_flag = $2C, entrance_flags = $A0 } ; northtown-1 route, room 0015 (34,22)
  [816] = { destination_low = $96, destination_high_and_x = $9B, y_and_flag = $61, entrance_flags = $87 } ; northtown-ruins route, room 0196 (77,48)
  [817] = { destination_low = $96, destination_high_and_x = $9B, y_and_flag = $61, entrance_flags = $88 } ; northtown-ruins route, room 0196 (77,48)
  [818] = { destination_low = $80, destination_high_and_x = $21, y_and_flag = $3A, entrance_flags = $80 } ; emporer-castle route, room 0180 (16,29)
  [819] = { destination_low = $52, destination_high_and_x = $28, y_and_flag = $3A, entrance_flags = $A0 } ; northtown-1 route, room 0052 (20,29)
  [820] = { destination_low = $81, destination_high_and_x = $2F, y_and_flag = $22, entrance_flags = $8B } ; emporer-castle route, room 0181 (23,17)
  [821] = { destination_low = $80, destination_high_and_x = $27, y_and_flag = $16, entrance_flags = $AC } ; emporer-castle route, room 0180 (19,11)
  [822] = { destination_low = $81, destination_high_and_x = $23, y_and_flag = $22, entrance_flags = $8B } ; emporer-castle route, room 0181 (17,17)
  [823] = { destination_low = $80, destination_high_and_x = $1B, y_and_flag = $16, entrance_flags = $AC } ; emporer-castle route, room 0180 (13,11)
  [824] = { destination_low = $84, destination_high_and_x = $15, y_and_flag = $24, entrance_flags = $8B } ; emporer-castle route, room 0184 (10,18)
  [825] = { destination_low = $81, destination_high_and_x = $3B, y_and_flag = $3A, entrance_flags = $AC } ; emporer-castle route, room 0181 (29,29)
  [826] = { destination_low = $83, destination_high_and_x = $19, y_and_flag = $48, entrance_flags = $85 } ; emporer-castle route, room 0183 (12,36)
  [827] = { destination_low = $84, destination_high_and_x = $15, y_and_flag = $16, entrance_flags = $AC } ; emporer-castle route, room 0184 (10,11)
  [828] = { destination_low = $52, destination_high_and_x = $1E, y_and_flag = $1A, entrance_flags = $A0 } ; northtown-1 route, room 0052 (15,13)
  [829] = { destination_low = $81, destination_high_and_x = $15, y_and_flag = $42, entrance_flags = $85 } ; emporer-castle route, room 0181 (10,33)
  [830] = { destination_low = $82, destination_high_and_x = $17, y_and_flag = $40, entrance_flags = $87 } ; emporers-castle-3 route, room 0182 (11,32)
  [831] = { destination_low = $82, destination_high_and_x = $17, y_and_flag = $40, entrance_flags = $88 } ; emporers-castle-3 route, room 0182 (11,32)
  [832] = { destination_low = $52, destination_high_and_x = $28, y_and_flag = $28, entrance_flags = $A0 } ; northtown-1 route, room 0052 (20,20)
  [833] = { destination_low = $7E, destination_high_and_x = $13, y_and_flag = $46, entrance_flags = $86 } ; emporer-castle-2 route, room 017E (9,35)
  [834] = { destination_low = $52, destination_high_and_x = $3E, y_and_flag = $20, entrance_flags = $A0 } ; northtown-1 route, room 0052 (31,16)
  [835] = { destination_low = $7F, destination_high_and_x = $0F, y_and_flag = $22, entrance_flags = $85 } ; emporer-castle-2 route, room 017F (7,17)
  [836] = { destination_low = $7C, destination_high_and_x = $2B, y_and_flag = $18, entrance_flags = $A0 } ; emporer-castle route, room 017C (21,12)
  [837] = { destination_low = $79, destination_high_and_x = $1F, y_and_flag = $28, entrance_flags = $80 } ; emporer-castle route, room 0179 (15,20)
  [838] = { destination_low = $7A, destination_high_and_x = $31, y_and_flag = $30, entrance_flags = $80 } ; emporer-castle-2 route, room 017A (24,24)
  [839] = { destination_low = $7B, destination_high_and_x = $15, y_and_flag = $28, entrance_flags = $80 } ; emporer-castle-2 route, room 017B (10,20)
  [840] = { destination_low = $AE, destination_high_and_x = $31, y_and_flag = $30, entrance_flags = $A0 } ; Mana Palace audience chamber (24,24)
  [841] = { destination_low = $7A, destination_high_and_x = $11, y_and_flag = $1A, entrance_flags = $A0 } ; emporer-castle-2 route, room 017A (8,13)
  [842] = { destination_low = $7C, destination_high_and_x = $3B, y_and_flag = $30, entrance_flags = $8B } ; emporer-castle route, room 017C (29,24)
  [843] = { destination_low = $7B, destination_high_and_x = $15, y_and_flag = $14, entrance_flags = $AC } ; emporer-castle-2 route, room 017B (10,10)
  [844] = { destination_low = $7D, destination_high_and_x = $11, y_and_flag = $24, entrance_flags = $8B } ; emporer-castle-2 route, room 017D (8,18)
  [845] = { destination_low = $7C, destination_high_and_x = $15, y_and_flag = $1A, entrance_flags = $AC } ; emporer-castle route, room 017C (10,13)
  [846] = { destination_low = $52, destination_high_and_x = $10, y_and_flag = $20, entrance_flags = $A0 } ; northtown-1 route, room 0052 (8,16)
  [847] = { destination_low = $7D, destination_high_and_x = $1B, y_and_flag = $22, entrance_flags = $85 } ; emporer-castle-2 route, room 017D (13,17)
  [848] = { destination_low = $81, destination_high_and_x = $2D, y_and_flag = $42, entrance_flags = $85 } ; emporer-castle route, room 0181 (22,33)
  [849] = { destination_low = $82, destination_high_and_x = $1D, y_and_flag = $12, entrance_flags = $A0 } ; emporers-castle-3 route, room 0182 (14,9)
  [850] = { destination_low = $85, destination_high_and_x = $21, y_and_flag = $38, entrance_flags = $8B } ; emporers-castle-3 route, room 0185 (16,28)
  [851] = { destination_low = $81, destination_high_and_x = $23, y_and_flag = $34, entrance_flags = $AC } ; emporer-castle route, room 0181 (17,26)
  [852] = { destination_low = $86, destination_high_and_x = $29, y_and_flag = $44, entrance_flags = $8B } ; emporers-castle-3 route, room 0186 (20,34)
  [853] = { destination_low = $85, destination_high_and_x = $0B, y_and_flag = $18, entrance_flags = $AC } ; emporers-castle-3 route, room 0185 (5,12)
  [854] = { destination_low = $25, destination_high_and_x = $48, y_and_flag = $4E, entrance_flags = $A0 } ; sage event tasnica route, room 0025 (36,39)
  [855] = { destination_low = $86, destination_high_and_x = $17, y_and_flag = $34, entrance_flags = $E0 } ; emporers-castle-3 route, room 0186 (11,26)
  [856] = { destination_low = $EE, destination_high_and_x = $1C, y_and_flag = $1C, entrance_flags = $80 } ; Aegagropilon arena (14,14)
  [857] = { destination_low = $86, destination_high_and_x = $2F, y_and_flag = $22, entrance_flags = $C0 } ; emporers-castle-3 route, room 0186 (23,17)
  [858] = { destination_low = $87, destination_high_and_x = $29, y_and_flag = $46, entrance_flags = $87 } ; emporers-castle-3 route, room 0187 (20,35)
  [859] = { destination_low = $87, destination_high_and_x = $29, y_and_flag = $46, entrance_flags = $88 } ; emporers-castle-3 route, room 0187 (20,35)
  [860] = { destination_low = $86, destination_high_and_x = $29, y_and_flag = $1A, entrance_flags = $A0 } ; emporers-castle-3 route, room 0186 (20,13)
  [861] = { destination_low = $64, destination_high_and_x = $28, y_and_flag = $28, entrance_flags = $80 } ; emporers-castle-3 route, room 0064 (20,20)
  [862] = { destination_low = $25, destination_high_and_x = $10, y_and_flag = $94, entrance_flags = $A0 } ; sage event tasnica route, room 0025 (8,74)
  [863] = { destination_low = $25, destination_high_and_x = $12, y_and_flag = $78, entrance_flags = $85 } ; sage event tasnica route, room 0025 (9,60)
  [864] = { destination_low = $24, destination_high_and_x = $4C, y_and_flag = $16, entrance_flags = $A0 } ; sage event tasnica route, room 0024 (38,11)
  [865] = { destination_low = $25, destination_high_and_x = $10, y_and_flag = $B6, entrance_flags = $85 } ; sage event tasnica route, room 0025 (8,91)
  [866] = { destination_low = $24, destination_high_and_x = $26, y_and_flag = $12, entrance_flags = $AC } ; sage event tasnica route, room 0024 (19,9)
  [867] = { destination_low = $24, destination_high_and_x = $56, y_and_flag = $1C, entrance_flags = $8B } ; sage event tasnica route, room 0024 (43,14)
  [868] = { destination_low = $33, destination_high_and_x = $16, y_and_flag = $30, entrance_flags = $87 } ; sage event tasnica route, room 0033 (11,24)
  [869] = { destination_low = $33, destination_high_and_x = $18, y_and_flag = $30, entrance_flags = $88 } ; sage event tasnica route, room 0033 (12,24)
  [870] = { destination_low = $79, destination_high_and_x = $1C, y_and_flag = $28, entrance_flags = $80 } ; sage event tasnica route, room 0079 (14,20)
  [871] = { destination_low = $33, destination_high_and_x = $18, y_and_flag = $28, entrance_flags = $80 } ; sage event tasnica route, room 0033 (12,20)
  [872] = { destination_low = $C6, destination_high_and_x = $22, y_and_flag = $4E, entrance_flags = $80 } ; Pure Land landing (17,39)
  [873] = { destination_low = $C7, destination_high_and_x = $22, y_and_flag = $38, entrance_flags = $80 } ; Pure Land room $00C7 (17,28)
  [874] = { destination_low = $C6, destination_high_and_x = $26, y_and_flag = $2A, entrance_flags = $A0 } ; Pure Land landing (19,21)
  [875] = { destination_low = $C8, destination_high_and_x = $20, y_and_flag = $36, entrance_flags = $80 } ; Pure Land room $00C8 (16,27)
  [876] = { destination_low = $C7, destination_high_and_x = $14, y_and_flag = $28, entrance_flags = $A0 } ; Pure Land room $00C7 (10,20)
  [877] = { destination_low = $C9, destination_high_and_x = $22, y_and_flag = $3A, entrance_flags = $80 } ; Pure Land room $00C9 (17,29)
  [878] = { destination_low = $C8, destination_high_and_x = $20, y_and_flag = $1E, entrance_flags = $A0 } ; Pure Land room $00C8 (16,15)
  [879] = { destination_low = $CA, destination_high_and_x = $18, y_and_flag = $36, entrance_flags = $80 } ; Pure Land room $00CA (12,27)
  [880] = { destination_low = $C9, destination_high_and_x = $0E, y_and_flag = $1E, entrance_flags = $A0 } ; Pure Land room $00C9 (7,15)
  [881] = { destination_low = $CB, destination_high_and_x = $1A, y_and_flag = $38, entrance_flags = $C0 } ; Pure Land room $00CB (13,28)
  [882] = { destination_low = $CA, destination_high_and_x = $40, y_and_flag = $2C, entrance_flags = $E0 } ; Pure Land room $00CA (32,22)
  [883] = { destination_low = $CB, destination_high_and_x = $1E, y_and_flag = $58, entrance_flags = $80 } ; Pure Land room $00CB (15,44)
  [884] = { destination_low = $C7, destination_high_and_x = $26, y_and_flag = $1E, entrance_flags = $A0 } ; Pure Land room $00C7 (19,15)
  [885] = { destination_low = $CC, destination_high_and_x = $24, y_and_flag = $36, entrance_flags = $80 } ; Dragon Worm arena (18,27)
  [886] = { destination_low = $CB, destination_high_and_x = $1E, y_and_flag = $28, entrance_flags = $A0 } ; Pure Land room $00CB (15,20)
  [887] = { destination_low = $CD, destination_high_and_x = $22, y_and_flag = $4E, entrance_flags = $80 } ; Pure Land room $00CD (17,39)
  [888] = { destination_low = $CC, destination_high_and_x = $2E, y_and_flag = $0A, entrance_flags = $A0 } ; Dragon Worm arena (23,5)
  [889] = { destination_low = $CE, destination_high_and_x = $14, y_and_flag = $22, entrance_flags = $C0 } ; Pure Land room $00CE (10,17)
  [890] = { destination_low = $CD, destination_high_and_x = $3E, y_and_flag = $4C, entrance_flags = $E0 } ; Pure Land room $00CD (31,38)
  [891] = { destination_low = $E9, destination_high_and_x = $28, y_and_flag = $30, entrance_flags = $80 } ; Pure Land gate and save point (20,24)
  [892] = { destination_low = $CD, destination_high_and_x = $26, y_and_flag = $2A, entrance_flags = $A0 } ; Pure Land room $00CD (19,21)
  [893] = { destination_low = $CF, destination_high_and_x = $3A, y_and_flag = $40, entrance_flags = $E0 } ; Pure Land room $00CF (29,32)
  [894] = { destination_low = $E9, destination_high_and_x = $12, y_and_flag = $18, entrance_flags = $C0 } ; Pure Land gate and save point (9,12)
  [895] = { destination_low = $E6, destination_high_and_x = $18, y_and_flag = $2C, entrance_flags = $80 } ; Snow Dragon arena (12,22)
  [896] = { destination_low = $CF, destination_high_and_x = $1C, y_and_flag = $28, entrance_flags = $A0 } ; Pure Land room $00CF (14,20)
  [897] = { destination_low = $D0, destination_high_and_x = $22, y_and_flag = $38, entrance_flags = $80 } ; Pure Land room $00D0 (17,28)
  [898] = { destination_low = $E9, destination_high_and_x = $2C, y_and_flag = $10, entrance_flags = $A0 } ; Pure Land gate and save point (22,8)
  [899] = { destination_low = $D1, destination_high_and_x = $22, y_and_flag = $3A, entrance_flags = $80 } ; Pure Land room $00D1 (17,29)
  [900] = { destination_low = $D0, destination_high_and_x = $26, y_and_flag = $1E, entrance_flags = $A0 } ; Pure Land room $00D0 (19,15)
  [901] = { destination_low = $D2, destination_high_and_x = $1E, y_and_flag = $36, entrance_flags = $80 } ; the Pure Land chest side room (15,27)
  [902] = { destination_low = $D1, destination_high_and_x = $0E, y_and_flag = $1E, entrance_flags = $A0 } ; Pure Land room $00D1 (7,15)
  [903] = { destination_low = $D3, destination_high_and_x = $24, y_and_flag = $24, entrance_flags = $80 } ; Pure Land room $00D3 (18,18)
  [904] = { destination_low = $D1, destination_high_and_x = $30, y_and_flag = $2C, entrance_flags = $A0 } ; Pure Land room $00D1 (24,22)
  [905] = { destination_low = $D4, destination_high_and_x = $14, y_and_flag = $5C, entrance_flags = $AC } ; Pure Land room $00D4 (10,46)
  [906] = { destination_low = $D3, destination_high_and_x = $14, y_and_flag = $26, entrance_flags = $8B } ; Pure Land room $00D3 (10,19)
  [907] = { destination_low = $D5, destination_high_and_x = $26, y_and_flag = $3A, entrance_flags = $80 } ; Axe Beak arena (19,29)
  [908] = { destination_low = $D4, destination_high_and_x = $20, y_and_flag = $20, entrance_flags = $A0 } ; Pure Land room $00D4 (16,16)
  [909] = { destination_low = $D6, destination_high_and_x = $24, y_and_flag = $28, entrance_flags = $8B } ; Pure Land room $00D6 (18,20)
  [910] = { destination_low = $D5, destination_high_and_x = $20, y_and_flag = $1E, entrance_flags = $AC } ; Axe Beak arena (16,15)
  [911] = { destination_low = $D7, destination_high_and_x = $2A, y_and_flag = $32, entrance_flags = $A0 } ; Pure Land room $00D7 (21,25)
  [912] = { destination_low = $D6, destination_high_and_x = $16, y_and_flag = $26, entrance_flags = $80 } ; Pure Land room $00D6 (11,19)
  [913] = { destination_low = $EA, destination_high_and_x = $28, y_and_flag = $30, entrance_flags = $80 } ; Pure Land gate and save point (20,24)
  [914] = { destination_low = $D7, destination_high_and_x = $1E, y_and_flag = $22, entrance_flags = $A0 } ; Pure Land room $00D7 (15,17)
  [915] = { destination_low = $D8, destination_high_and_x = $34, y_and_flag = $32, entrance_flags = $E0 } ; Pure Land room $00D8 (26,25)
  [916] = { destination_low = $EA, destination_high_and_x = $12, y_and_flag = $18, entrance_flags = $C0 } ; Pure Land gate and save point (9,12)
  [917] = { destination_low = $E7, destination_high_and_x = $28, y_and_flag = $2E, entrance_flags = $80 } ; Red Dragon arena (20,23)
  [918] = { destination_low = $D8, destination_high_and_x = $20, y_and_flag = $30, entrance_flags = $A0 } ; Pure Land room $00D8 (16,24)
  [919] = { destination_low = $D9, destination_high_and_x = $26, y_and_flag = $4A, entrance_flags = $80 } ; Pure Land room $00D9 (19,37)
  [920] = { destination_low = $EA, destination_high_and_x = $2C, y_and_flag = $10, entrance_flags = $A0 } ; Pure Land gate and save point (22,8)
  [921] = { destination_low = $DA, destination_high_and_x = $16, y_and_flag = $36, entrance_flags = $80 } ; Pure Land room $00DA (11,27)
  [922] = { destination_low = $D9, destination_high_and_x = $1C, y_and_flag = $28, entrance_flags = $A0 } ; Pure Land room $00D9 (14,20)
  [923] = { destination_low = $DB, destination_high_and_x = $1E, y_and_flag = $42, entrance_flags = $C0 } ; Pure Land room $00DB (15,33)
  [924] = { destination_low = $DA, destination_high_and_x = $40, y_and_flag = $2C, entrance_flags = $E0 } ; Pure Land room $00DA (32,22)
  [925] = { destination_low = $DC, destination_high_and_x = $36, y_and_flag = $2E, entrance_flags = $E0 } ; Pure Land room $00DC (27,23)
  [926] = { destination_low = $DB, destination_high_and_x = $18, y_and_flag = $26, entrance_flags = $C0 } ; Pure Land room $00DB (12,19)
  [927] = { destination_low = $E1, destination_high_and_x = $18, y_and_flag = $32, entrance_flags = $C0 } ; Pure Land room $00E1 (12,25)
  [928] = { destination_low = $DC, destination_high_and_x = $18, y_and_flag = $12, entrance_flags = $E0 } ; Pure Land room $00DC (12,9)
  [929] = { destination_low = $DD, destination_high_and_x = $24, y_and_flag = $3A, entrance_flags = $80 } ; the Pure Land connecting passage (18,29)
  [930] = { destination_low = $DB, destination_high_and_x = $44, y_and_flag = $24, entrance_flags = $A0 } ; Pure Land room $00DB (34,18)
  [931] = { destination_low = $E1, destination_high_and_x = $34, y_and_flag = $32, entrance_flags = $E0 } ; Pure Land room $00E1 (26,25)
  [932] = { destination_low = $DD, destination_high_and_x = $14, y_and_flag = $22, entrance_flags = $C0 } ; the Pure Land connecting passage (10,17)
  [933] = { destination_low = $E2, destination_high_and_x = $2E, y_and_flag = $50, entrance_flags = $80 } ; Thunder Gigas arena (23,40)
  [934] = { destination_low = $E1, destination_high_and_x = $24, y_and_flag = $1E, entrance_flags = $A0 } ; Pure Land room $00E1 (18,15)
  [935] = { destination_low = $E3, destination_high_and_x = $2A, y_and_flag = $34, entrance_flags = $80 } ; Pure Land room $00E3 (21,26)
  [936] = { destination_low = $E2, destination_high_and_x = $30, y_and_flag = $36, entrance_flags = $A0 } ; Thunder Gigas arena (24,27)
  [937] = { destination_low = $EB, destination_high_and_x = $28, y_and_flag = $30, entrance_flags = $80 } ; Pure Land stone gate before the Mana Tree (20,24)
  [938] = { destination_low = $E3, destination_high_and_x = $36, y_and_flag = $0A, entrance_flags = $A0 } ; Pure Land room $00E3 (27,5)
  [939] = { destination_low = $E5, destination_high_and_x = $3E, y_and_flag = $4C, entrance_flags = $E0 } ; Pure Land forest approach to Blue Dragon (31,38)
  [940] = { destination_low = $EB, destination_high_and_x = $12, y_and_flag = $18, entrance_flags = $C0 } ; Pure Land stone gate before the Mana Tree (9,12)
  [941] = { destination_low = $E8, destination_high_and_x = $1A, y_and_flag = $28, entrance_flags = $80 } ; Blue Dragon arena (13,20)
  [942] = { destination_low = $E5, destination_high_and_x = $26, y_and_flag = $2A, entrance_flags = $A0 } ; Pure Land forest approach to Blue Dragon (19,21)
  [943] = { destination_low = $C3, destination_high_and_x = $40, y_and_flag = $B8, entrance_flags = $A0 } ; Lost Continent exterior (32,92)
  [944] = { destination_low = $2A, destination_high_and_x = $16, y_and_flag = $0E, entrance_flags = $AC } ; Underground City (11,7)
  [945] = { destination_low = $B4, destination_high_and_x = $23, y_and_flag = $6D, entrance_flags = $8B } ; Underground City approach (17,54)
  [946] = { destination_low = $2A, destination_high_and_x = $0E, y_and_flag = $32, entrance_flags = $A0 } ; Underground City (7,25)
  [947] = { destination_low = $2A, destination_high_and_x = $38, y_and_flag = $26, entrance_flags = $80 } ; Underground City (28,19)
  [948] = { destination_low = $47, destination_high_and_x = $1C, y_and_flag = $9A, entrance_flags = $80 } ; the Underground City resistance staging room (14,77)
  [949] = { destination_low = $2B, destination_high_and_x = $66, y_and_flag = $A8, entrance_flags = $80 } ; the Lighthouse doorway arrival room (51,84)
  [950] = { destination_low = $2A, destination_high_and_x = $60, y_and_flag = $7C, entrance_flags = $A0 } ; Underground City (48,62)
  [951] = { destination_low = $2A, destination_high_and_x = $40, y_and_flag = $80, entrance_flags = $A0 } ; Underground City (32,64)
  [952] = { destination_low = $2B, destination_high_and_x = $3A, y_and_flag = $A8, entrance_flags = $80 } ; the Lighthouse doorway arrival room (29,84)
  [953] = { destination_low = $2B, destination_high_and_x = $94, y_and_flag = $70, entrance_flags = $80 } ; the Lighthouse doorway arrival room (74,56)
  [954] = { destination_low = $2A, destination_high_and_x = $A4, y_and_flag = $54, entrance_flags = $A0 } ; Underground City (82,42)
  [955] = { destination_low = $2A, destination_high_and_x = $6C, y_and_flag = $12, entrance_flags = $A0 } ; Underground City (54,9)
  [956] = { destination_low = $2B, destination_high_and_x = $48, y_and_flag = $72, entrance_flags = $80 } ; the Lighthouse doorway arrival room (36,57)
  [957] = { destination_low = $2B, destination_high_and_x = $16, y_and_flag = $36, entrance_flags = $A0 } ; the Lighthouse doorway arrival room (11,27)
  [958] = { destination_low = $2A, destination_high_and_x = $8A, y_and_flag = $A6, entrance_flags = $80 } ; Underground City (69,83)
  [959] = { destination_low = $2B, destination_high_and_x = $0E, y_and_flag = $36, entrance_flags = $A0 } ; the Lighthouse doorway arrival room (7,27)
  [960] = { destination_low = $2A, destination_high_and_x = $82, y_and_flag = $A6, entrance_flags = $80 } ; Underground City (65,83)
  [961] = { destination_low = $2C, destination_high_and_x = $10, y_and_flag = $22, entrance_flags = $80 } ; the Underground City train interior (8,17)
  [962] = { destination_low = $2B, destination_high_and_x = $B6, y_and_flag = $18, entrance_flags = $A0 } ; the Lighthouse doorway arrival room (91,12)
  [963] = { destination_low = $2D, destination_high_and_x = $EC, y_and_flag = $22, entrance_flags = $80 } ; the Underground City train section (118,17)
  [964] = { destination_low = $2B, destination_high_and_x = $18, y_and_flag = $18, entrance_flags = $A0 } ; the Lighthouse doorway arrival room (12,12)
  [965] = { destination_low = $2B, destination_high_and_x = $8E, y_and_flag = $86, entrance_flags = $A0 } ; the Lighthouse doorway arrival room (71,67)
  [966] = { destination_low = $2B, destination_high_and_x = $B4, y_and_flag = $AE, entrance_flags = $80 } ; the Lighthouse doorway arrival room (90,87)
  [967] = { destination_low = $2E, destination_high_and_x = $16, y_and_flag = $1E, entrance_flags = $80 } ; the Underground City Kettle Kin arena (11,15)
  [968] = { destination_low = $9C, destination_high_and_x = $33, y_and_flag = $74, entrance_flags = $87 } ; Grand Palace entrance (25,58)
  [969] = { destination_low = $9C, destination_high_and_x = $33, y_and_flag = $74, entrance_flags = $88 } ; Grand Palace entrance (25,58)
  [970] = { destination_low = $9D, destination_high_and_x = $2B, y_and_flag = $32, entrance_flags = $80 } ; Grand Palace room 019D (21,25)
  [971] = { destination_low = $9C, destination_high_and_x = $33, y_and_flag = $50, entrance_flags = $A0 } ; Grand Palace entrance (25,40)
  [972] = { destination_low = $A4, destination_high_and_x = $25, y_and_flag = $32, entrance_flags = $87 } ; Gnome orb chamber (18,25)
  [973] = { destination_low = $A4, destination_high_and_x = $27, y_and_flag = $32, entrance_flags = $88 } ; Gnome orb chamber (19,25)
  [974] = { destination_low = $A5, destination_high_and_x = $17, y_and_flag = $32, entrance_flags = $87 } ; Undine orb chamber (11,25)
  [975] = { destination_low = $A5, destination_high_and_x = $19, y_and_flag = $32, entrance_flags = $88 } ; Undine orb chamber (12,25)
  [976] = { destination_low = $9E, destination_high_and_x = $2F, y_and_flag = $1E, entrance_flags = $8B } ; Grand Palace room 019E (23,15)
  [977] = { destination_low = $9C, destination_high_and_x = $33, y_and_flag = $42, entrance_flags = $AC } ; Grand Palace entrance (25,33)
  [978] = { destination_low = $A6, destination_high_and_x = $25, y_and_flag = $32, entrance_flags = $87 } ; Sylphid orb chamber (18,25)
  [979] = { destination_low = $A6, destination_high_and_x = $27, y_and_flag = $32, entrance_flags = $88 } ; Sylphid orb chamber (19,25)
  [980] = { destination_low = $A7, destination_high_and_x = $17, y_and_flag = $32, entrance_flags = $87 } ; Salamando orb chamber (11,25)
  [981] = { destination_low = $A7, destination_high_and_x = $19, y_and_flag = $32, entrance_flags = $88 } ; Salamando orb chamber (12,25)
  [982] = { destination_low = $AE, destination_high_and_x = $2F, y_and_flag = $4C, entrance_flags = $87 } ; Mana Palace audience chamber (23,38)
  [983] = { destination_low = $AE, destination_high_and_x = $31, y_and_flag = $4C, entrance_flags = $88 } ; Mana Palace audience chamber (24,38)
  [984] = { destination_low = $C3, destination_high_and_x = $40, y_and_flag = $56, entrance_flags = $A0 } ; Lost Continent exterior (32,43)
  [985] = { destination_low = $9F, destination_high_and_x = $33, y_and_flag = $18, entrance_flags = $AC } ; Grand Palace room 019F (25,12)
  [986] = { destination_low = $9F, destination_high_and_x = $33, y_and_flag = $3E, entrance_flags = $8B } ; Grand Palace room 019F (25,31)
  [987] = { destination_low = $9E, destination_high_and_x = $2F, y_and_flag = $58, entrance_flags = $AC } ; Grand Palace room 019E (23,44)
  [988] = { destination_low = $AC, destination_high_and_x = $13, y_and_flag = $16, entrance_flags = $80 } ; Grand Palace room 01AC (9,11)
  [989] = { destination_low = $A3, destination_high_and_x = $1F, y_and_flag = $34, entrance_flags = $80 } ; Grand Palace final passage (15,26)
  [990] = { destination_low = $AF, destination_high_and_x = $1D, y_and_flag = $14, entrance_flags = $A0 } ; Dryad chamber (14,10)
  [991] = { destination_low = $A2, destination_high_and_x = $1F, y_and_flag = $36, entrance_flags = $80 } ; Hexas arena (15,27)
  [992] = { destination_low = $2B, destination_high_and_x = $82, y_and_flag = $AA, entrance_flags = $A0 } ; the Lighthouse doorway arrival room (65,85)
  [993] = { destination_low = $A8, destination_high_and_x = $25, y_and_flag = $32, entrance_flags = $87 } ; Lumina orb chamber (18,25)
  [994] = { destination_low = $A8, destination_high_and_x = $27, y_and_flag = $32, entrance_flags = $88 } ; Lumina orb chamber (19,25)
  [995] = { destination_low = $A9, destination_high_and_x = $17, y_and_flag = $32, entrance_flags = $87 } ; Shade orb chamber (11,25)
  [996] = { destination_low = $A9, destination_high_and_x = $19, y_and_flag = $32, entrance_flags = $88 } ; Shade orb chamber (12,25)
  [997] = { destination_low = $A0, destination_high_and_x = $31, y_and_flag = $28, entrance_flags = $8B } ; Grand Palace room 01A0 (24,20)
  ; Mana Beast ending room MF-beast-R08 ($0092). Tile (16,51).
  [998] = { destination_low = $92, destination_high_and_x = $20, y_and_flag = $66, entrance_flags = $A0 }
  ; Mana Beast ending room MF-beast-R07 ($0093). Tile (17,9).
  [999] = { destination_low = $93, destination_high_and_x = $22, y_and_flag = $12, entrance_flags = $A0 }
  ; Mana Beast ending room MF-beast-R03 ($0094). Tile (25,33).
  [1000] = { destination_low = $94, destination_high_and_x = $32, y_and_flag = $42, entrance_flags = $A0 }
  ; Mana Beast ending room MF-beast-R04 ($0095). Tile (10,34).
  [1001] = { destination_low = $95, destination_high_and_x = $14, y_and_flag = $44, entrance_flags = $A0 }
  [1002] = { destination_low = $9F, destination_high_and_x = $27, y_and_flag = $34, entrance_flags = $AC } ; Grand Palace room 019F (19,26)
  [1003] = { destination_low = $A0, destination_high_and_x = $25, y_and_flag = $3C, entrance_flags = $8B } ; Grand Palace room 01A0 (18,30)
  [1004] = { destination_low = $9F, destination_high_and_x = $3D, y_and_flag = $34, entrance_flags = $AC } ; Grand Palace room 019F (30,26)
  [1005] = { destination_low = $A0, destination_high_and_x = $3D, y_and_flag = $3C, entrance_flags = $8B } ; Grand Palace room 01A0 (30,30)
  ; Mana Beast ending room MF-beast-R05 ($0096). Tile (21,37).
  [1006] = { destination_low = $96, destination_high_and_x = $2A, y_and_flag = $4A, entrance_flags = $A0 }
  ; Mana Beast ending room MF-beast-R10 ($0097). Tile (23,32).
  [1007] = { destination_low = $97, destination_high_and_x = $2E, y_and_flag = $40, entrance_flags = $A0 }
  ; Mana Beast ending room MF-beast-R12 ($0098). Tile (39,42).
  [1008] = { destination_low = $98, destination_high_and_x = $4E, y_and_flag = $54, entrance_flags = $E0 }
  ; Mana Beast ending room MF-beast-R13 ($0099). Tile (9,11).
  [1009] = { destination_low = $99, destination_high_and_x = $12, y_and_flag = $16, entrance_flags = $A0 }
  ; Room $01AD at tile (30,23). Its three directory starts match Mana Palace audience chamber (room
  ; $01AE).
  [1010] = { destination_low = $AD, destination_high_and_x = $3D, y_and_flag = $2E, entrance_flags = $AC }
  [1011] = { destination_low = $A0, destination_high_and_x = $3D, y_and_flag = $26, entrance_flags = $8B } ; Grand Palace room 01A0 (30,19)
  [1012] = { destination_low = $A1, destination_high_and_x = $31, y_and_flag = $24, entrance_flags = $8B } ; Grand Palace room 01A1 (24,18)
  [1013] = { destination_low = $A0, destination_high_and_x = $33, y_and_flag = $16, entrance_flags = $AC } ; Grand Palace room 01A0 (25,11)
  [1014] = { destination_low = $ED, destination_high_and_x = $20, y_and_flag = $2E, entrance_flags = $80 } ; Mech Rider III arena (16,23)
  [1015] = { destination_low = $A2, destination_high_and_x = $1F, y_and_flag = $16, entrance_flags = $A0 } ; Hexas arena (15,11)
  [1016] = { destination_low = $AA, destination_high_and_x = $25, y_and_flag = $32, entrance_flags = $87 } ; Luna orb chamber (18,25)
  [1017] = { destination_low = $AA, destination_high_and_x = $27, y_and_flag = $32, entrance_flags = $88 } ; Luna orb chamber (19,25)
  [1018] = { destination_low = $AE, destination_high_and_x = $3B, y_and_flag = $46, entrance_flags = $8B } ; Mana Palace audience chamber (29,35)
  [1019] = { destination_low = $A1, destination_high_and_x = $4B, y_and_flag = $4A, entrance_flags = $AC } ; Grand Palace room 01A1 (37,37)
  [1020] = { destination_low = $AF, destination_high_and_x = $1D, y_and_flag = $3C, entrance_flags = $8B } ; Dryad chamber (14,30)
  [1021] = { destination_low = $AE, destination_high_and_x = $27, y_and_flag = $4C, entrance_flags = $AC } ; Mana Palace audience chamber (19,38)
  [1022] = { destination_low = $C3, destination_high_and_x = $74, y_and_flag = $B2, entrance_flags = $80 } ; Lost Continent exterior (58,89)
  ; Mana Beast ending room MF-beast-R02 ($00B4). Tile (8,6).
  [1023] = { destination_low = $B4, destination_high_and_x = $10, y_and_flag = $0C, entrance_flags = $A0 }
endDataStructs

; Room ID selects a bank-$C8 list of event and exit IDs. Equal offsets share a start; adjacent entries bound each room.
dataStructs RoomTriggerDirectory: BankPointer count 512 firstindex 0
  [0] = { offset = (Room002InitialEventWord & $FFFF) }
  [1] = { offset = (Room002InitialEventWord & $FFFF) }
  [2] = { offset = (Room002InitialEventWord & $FFFF) }
  [3] = { offset = (Room004InitialEventWord & $FFFF) }
  [4] = { offset = (Room004InitialEventWord & $FFFF) }
  [5] = { offset = (Room005InitialEventWord & $FFFF) }
  [6] = { offset = (Room008TriggerPayload & $FFFF) }
  [7] = { offset = (Room008TriggerPayload & $FFFF) }
  [8] = { offset = (Room008TriggerPayload & $FFFF) }
  [9] = { offset = (Room00ETriggerPayload & $FFFF) }
  [10] = { offset = (Room00ETriggerPayload & $FFFF) }
  [11] = { offset = (Room00ETriggerPayload & $FFFF) }
  [12] = { offset = (Room00ETriggerPayload & $FFFF) }
  [13] = { offset = (Room00ETriggerPayload & $FFFF) }
  [14] = { offset = (Room00ETriggerPayload & $FFFF) }
  [15] = { offset = (Room00ETriggerPayload & $FFFF) }
  [16] = { offset = (RoomTriggers0010Potos & $FFFF) }
  [17] = { offset = (Room011TriggerPayload & $FFFF) }
  [18] = { offset = (Room012TriggerPayload & $FFFF) }
  [19] = { offset = (RoomTriggers0013 & $FFFF) }
  [20] = { offset = (Room014TriggerPayload & $FFFF) }
  [21] = { offset = (Room015TriggerPayload & $FFFF) }
  [22] = { offset = (Room016TriggerPayload & $FFFF) }
  [23] = { offset = (Room017TriggerPayload & $FFFF) }
  [24] = { offset = (Room018TriggerPayload & $FFFF) }
  [25] = { offset = (Room019TriggerPayload & $FFFF) }
  [26] = { offset = (Room01ATriggerPayload & $FFFF) }
  [27] = { offset = (Room01BTriggerPayload & $FFFF) }
  [28] = { offset = (Room01CTriggerPayload & $FFFF) }
  [29] = { offset = (Room01DTriggerPayload & $FFFF) }
  [30] = { offset = (Room01ETriggerPayload & $FFFF) }
  [31] = { offset = (Room01FTriggerPayload & $FFFF) }
  [32] = { offset = (Room020TriggerPayload & $FFFF) }
  [33] = { offset = (Room021TriggerPayload & $FFFF) }
  [34] = { offset = (Room021TriggerPayload & $FFFF) }
  [35] = { offset = (Room021TriggerPayload & $FFFF) }
  [36] = { offset = (Room024TriggerPayload & $FFFF) }
  [37] = { offset = (Room025TriggerPayload & $FFFF) }
  [38] = { offset = (Room026TriggerPayload & $FFFF) }
  [39] = { offset = (Room026TriggerPayload & $FFFF) }
  [40] = { offset = (Room028TriggerPayload & $FFFF) }
  [41] = { offset = (Room029TriggerPayload & $FFFF) }
  [42] = { offset = (Room02ATriggerPayload & $FFFF) }
  [43] = { offset = (Room02BTrigger00 & $FFFF) }
  [44] = { offset = (Room02CTrigger00 & $FFFF) }
  [45] = { offset = (Room02DTrigger00 & $FFFF) }
  [46] = { offset = (Room02ETrigger00 & $FFFF) }
  [47] = { offset = (Room02FTriggerPayload & $FFFF) }
  [48] = { offset = (Room030TriggerPayload & $FFFF) }
  [49] = { offset = (Room031TriggerPayload & $FFFF) }
  [50] = { offset = (Room033TriggerPayload & $FFFF) }
  [51] = { offset = (Room033TriggerPayload & $FFFF) }
  [52] = { offset = (Room034TriggerPayload & $FFFF) }
  [53] = { offset = (Room035TriggerPayload & $FFFF) }
  [54] = { offset = (Room036TriggerPayload & $FFFF) }
  [55] = { offset = (Room037TriggerPayload & $FFFF) }
  [56] = { offset = (Room038TriggerPayload & $FFFF) }
  [57] = { offset = (Room039TriggerPayload & $FFFF) }
  [58] = { offset = (Room03ATriggerPayload & $FFFF) }
  [59] = { offset = (Room03BTriggerPayload & $FFFF) }
  [60] = { offset = (Room03CTriggerPayload & $FFFF) }
  [61] = { offset = (Room03DTriggerPayload & $FFFF) }
  [62] = { offset = (Room03ETriggerPayload & $FFFF) }
  [63] = { offset = (Room03FTriggerPayload & $FFFF) }
  [64] = { offset = (Room040TriggerPayload & $FFFF) }
  [65] = { offset = (Room041TriggerPayload & $FFFF) }
  [66] = { offset = (Room042TriggerPayload & $FFFF) }
  [67] = { offset = (Room043TriggerPayload & $FFFF) }
  [68] = { offset = (Room044TriggerPayload & $FFFF) }
  [69] = { offset = (Room045TriggerPayload & $FFFF) }
  [70] = { offset = (Room046TriggerPayload & $FFFF) }
  [71] = { offset = (Room047TriggerPayload & $FFFF) }
  [72] = { offset = (Room047TriggerPayload & $FFFF) }
  [73] = { offset = (Room049TriggerPayload & $FFFF) }
  [74] = { offset = (Room04BTriggerPayload & $FFFF) }
  [75] = { offset = (Room04BTriggerPayload & $FFFF) }
  [76] = { offset = (Room04CTriggerPayload & $FFFF) }
  [77] = { offset = (Room04DTriggerPayload & $FFFF) }
  [78] = { offset = (Room04ETriggerPayload & $FFFF) }
  [79] = { offset = (Room04FTriggerPayload & $FFFF) }
  [80] = { offset = (Room04FTriggerPayload & $FFFF) }
  [81] = { offset = (Room051TriggerPayload & $FFFF) }
  [82] = { offset = (Room052TriggerPayload & $FFFF) }
  [83] = { offset = (Room053TriggerPayload & $FFFF) }
  [84] = { offset = (Room054TriggerPayload & $FFFF) }
  [85] = { offset = (Room055TriggerPayload & $FFFF) }
  [86] = { offset = (Room056TriggerPayload & $FFFF) }
  [87] = { offset = (Room057TriggerPayload & $FFFF) }
  [88] = { offset = (Room058TriggerPayload & $FFFF) }
  [89] = { offset = (Room059TriggerPayload & $FFFF) }
  [90] = { offset = (Room05ATriggerPayload & $FFFF) }
  [91] = { offset = (Room05BTriggerPayload & $FFFF) }
  [92] = { offset = (Room05BTriggerPayload & $FFFF) }
  [93] = { offset = (Room05DTriggerPayload & $FFFF) }
  [94] = { offset = (Room05ETriggerPayload & $FFFF) }
  [95] = { offset = (Room05FTriggerPayload & $FFFF) }
  [96] = { offset = (Room060TriggerPayload & $FFFF) }
  [97] = { offset = (Room061TriggerPayload & $FFFF) }
  [98] = { offset = (Room062TriggerPayload & $FFFF) }
  [99] = { offset = (Room063TriggerPayload & $FFFF) }
  [100] = { offset = (Room06DTrigger00 & $FFFF) }
  [101] = { offset = (Room06DTrigger00 & $FFFF) }
  [102] = { offset = (Room06DTrigger00 & $FFFF) }
  [103] = { offset = (Room06DTrigger00 & $FFFF) }
  [104] = { offset = (Room06DTrigger00 & $FFFF) }
  [105] = { offset = (Room06DTrigger00 & $FFFF) }
  [106] = { offset = (Room06DTrigger00 & $FFFF) }
  [107] = { offset = (Room06DTrigger00 & $FFFF) }
  [108] = { offset = (Room06DTrigger00 & $FFFF) }
  [109] = { offset = (Room06DTrigger00 & $FFFF) }
  [110] = { offset = (Room06ETriggerPayload & $FFFF) }
  [111] = { offset = (Room06FTriggerPayload & $FFFF) }
  [112] = { offset = (Room070TriggerPayload & $FFFF) }
  [113] = { offset = (Room071TriggerPayload & $FFFF) }
  [114] = { offset = (Room072TriggerPayload & $FFFF) }
  [115] = { offset = (Room073TriggerPayload & $FFFF) }
  [116] = { offset = (Room074TriggerPayload & $FFFF) }
  [117] = { offset = (Room075TriggerPayload & $FFFF) }
  [118] = { offset = (Room076TriggerPayload & $FFFF) }
  [119] = { offset = (Room077TriggerPayload & $FFFF) }
  [120] = { offset = (Room078TriggerPayload & $FFFF) }
  [121] = { offset = (Room079TriggerPayload & $FFFF) }
  [122] = { offset = (Room07ATriggerPayload & $FFFF) }
  [123] = { offset = (Room07BTriggerPayload & $FFFF) }
  [124] = { offset = (Room07CTriggerPayload & $FFFF) }
  [125] = { offset = (Room07DTriggerPayload & $FFFF) }
  [126] = { offset = (Room07ETriggerPayload & $FFFF) }
  [127] = { offset = (Room07FTriggerPayload & $FFFF) }
  [128] = { offset = (RoomTriggers0080Opening & $FFFF) }
  [129] = { offset = (RoomTriggers0081Potos & $FFFF) }
  [130] = { offset = (RoomTriggers0082Potos & $FFFF) }
  [131] = { offset = (RoomTriggers0083Potos & $FFFF) }
  [132] = { offset = (Room084TriggerPayload & $FFFF) }
  [133] = { offset = (Room085TriggerPayload & $FFFF) }
  [134] = { offset = (Room085TriggerPayload & $FFFF) }
  [135] = { offset = (Room087Trigger00 & $FFFF) }
  [136] = { offset = (RoomTriggers0088 & $FFFF) }
  [137] = { offset = (RoomTriggers0089 & $FFFF) }
  [138] = { offset = (Room08ATriggerPayload & $FFFF) }
  [139] = { offset = (RoomTriggers008B & $FFFF) }
  [140] = { offset = (Room08CTriggerPayload & $FFFF) }
  [141] = { offset = (Room08ETriggerPayload & $FFFF) }
  [142] = { offset = (Room08ETriggerPayload & $FFFF) }
  [143] = { offset = (Room08FTriggerPayload & $FFFF) }
  [144] = { offset = (Room090TriggerPayload & $FFFF) }
  [145] = { offset = (Room091TriggerPayload & $FFFF) }
  [146] = { offset = (Room092TriggerPayload & $FFFF) }
  [147] = { offset = (Room092TriggerPayload & $FFFF) }
  [148] = { offset = (Room092TriggerPayload & $FFFF) }
  [149] = { offset = (Room092TriggerPayload & $FFFF) }
  [150] = { offset = (Room092TriggerPayload & $FFFF) }
  [151] = { offset = (Room092TriggerPayload & $FFFF) }
  [152] = { offset = (Room092TriggerPayload & $FFFF) }
  [153] = { offset = (Room092TriggerPayload & $FFFF) }
  [154] = { offset = (Room092TriggerPayload & $FFFF) }
  [155] = { offset = (Room092TriggerPayload & $FFFF) }
  [156] = { offset = (Room09CTriggerPayload & $FFFF) }
  [157] = { offset = (Room09DTriggerPayload & $FFFF) }
  [158] = { offset = (Room09ETriggerPayload & $FFFF) }
  [159] = { offset = (Room09FTriggerPayload & $FFFF) }
  [160] = { offset = (Room0A0TriggerPayload & $FFFF) }
  [161] = { offset = (Room0A1TriggerPayload & $FFFF) }
  [162] = { offset = (Room0A2TriggerPayload & $FFFF) }
  [163] = { offset = (Room0A3TriggerPayload & $FFFF) }
  [164] = { offset = (Room0A4TriggerPayload & $FFFF) }
  [165] = { offset = (Room0A5TriggerPayload & $FFFF) }
  [166] = { offset = (Room0A5TriggerPayload & $FFFF) }
  [167] = { offset = (Room0A7TriggerPayload & $FFFF) }
  [168] = { offset = (Room0A8TriggerPayload & $FFFF) }
  [169] = { offset = (Room0AATriggerPayload & $FFFF) }
  [170] = { offset = (Room0AATriggerPayload & $FFFF) }
  [171] = { offset = (Room0ABTriggerPayload & $FFFF) }
  [172] = { offset = (Room0B0TriggerPayload & $FFFF) }
  [173] = { offset = (Room0B0TriggerPayload & $FFFF) }
  [174] = { offset = (Room0B0TriggerPayload & $FFFF) }
  [175] = { offset = (Room0B0TriggerPayload & $FFFF) }
  [176] = { offset = (Room0B0TriggerPayload & $FFFF) }
  [177] = { offset = (Room0B0TriggerPayload & $FFFF) }
  [178] = { offset = (Room0B0TriggerPayload & $FFFF) }
  [179] = { offset = (Room0B0TriggerPayload & $FFFF) }
  [180] = { offset = (Room0B0TriggerPayload & $FFFF) }
  [181] = { offset = (Room0B0TriggerPayload & $FFFF) }
  [182] = { offset = (Room0B0TriggerPayload & $FFFF) }
  [183] = { offset = (Room0B0TriggerPayload & $FFFF) }
  [184] = { offset = (Room0B0TriggerPayload & $FFFF) }
  [185] = { offset = (Room0B0TriggerPayload & $FFFF) }
  [186] = { offset = (Room0B0TriggerPayload & $FFFF) }
  [187] = { offset = (Room0B0TriggerPayload & $FFFF) }
  [188] = { offset = (Room0B0TriggerPayload & $FFFF) }
  [189] = { offset = (Room0B0TriggerPayload & $FFFF) }
  [190] = { offset = (Room0B0TriggerPayload & $FFFF) }
  [191] = { offset = (Room0B0TriggerPayload & $FFFF) }
  [192] = { offset = (Room0B0TriggerPayload & $FFFF) }
  [193] = { offset = (Room0B0TriggerPayload & $FFFF) }
  [194] = { offset = (Room0B0TriggerPayload & $FFFF) }
  [195] = { offset = (Room0C3TriggerPayload & $FFFF) }
  [196] = { offset = (Room0C4TriggerPayload & $FFFF) }
  [197] = { offset = (Room0C5TriggerPayload & $FFFF) }
  [198] = { offset = (Room0C6TriggerPayload & $FFFF) }
  [199] = { offset = (Room0C7TriggerPayload & $FFFF) }
  [200] = { offset = (Room0C8TriggerPayload & $FFFF) }
  [201] = { offset = (Room0C9TriggerPayload & $FFFF) }
  [202] = { offset = (Room0CATriggerPayload & $FFFF) }
  [203] = { offset = (Room0CBTriggerPayload & $FFFF) }
  [204] = { offset = (Room0CCTriggerPayload & $FFFF) }
  [205] = { offset = (Room0CDTriggerPayload & $FFFF) }
  [206] = { offset = (Room0CETriggerPayload & $FFFF) }
  [207] = { offset = (Room0CFTriggerPayload & $FFFF) }
  [208] = { offset = (Room0D0TriggerPayload & $FFFF) }
  [209] = { offset = (Room0D1TriggerPayload & $FFFF) }
  [210] = { offset = (Room0D2Trigger00 & $FFFF) }
  [211] = { offset = (Room0D3TriggerPayload & $FFFF) }
  [212] = { offset = (Room0D4TriggerPayload & $FFFF) }
  [213] = { offset = (Room0D5TriggerPayload & $FFFF) }
  [214] = { offset = (Room0D6TriggerPayload & $FFFF) }
  [215] = { offset = (Room0D7TriggerPayload & $FFFF) }
  [216] = { offset = (Room0D8TriggerPayload & $FFFF) }
  [217] = { offset = (Room0D9TriggerPayload & $FFFF) }
  [218] = { offset = (Room0DATriggerPayload & $FFFF) }
  [219] = { offset = (Room0DBTriggerPayload & $FFFF) }
  [220] = { offset = (Room0DCTriggerPayload & $FFFF) }
  [221] = { offset = (Room0DDTrigger00 & $FFFF) }
  [222] = { offset = (Room0DETriggerPayload & $FFFF) }
  [223] = { offset = (Room0DFTriggerPayload & $FFFF) }
  [224] = { offset = (Room0E0TriggerPayload & $FFFF) }
  [225] = { offset = (Room0E1TriggerPayload & $FFFF) }
  [226] = { offset = (Room0E2TriggerPayload & $FFFF) }
  [227] = { offset = (Room0E3TriggerPayload & $FFFF) }
  [228] = { offset = (Room0E4TriggerPayload & $FFFF) }
  [229] = { offset = (Room0E5TriggerPayload & $FFFF) }
  [230] = { offset = (Room0E6TriggerPayload & $FFFF) }
  [231] = { offset = (Room0E7TriggerPayload & $FFFF) }
  [232] = { offset = (Room0E8TriggerPayload & $FFFF) }
  [233] = { offset = (Room0E9TriggerPayload & $FFFF) }
  [234] = { offset = (Room0EATriggerPayload & $FFFF) }
  [235] = { offset = (Room0EBTriggerPayload & $FFFF) }
  [236] = { offset = (Room0ECTriggerPayload & $FFFF) }
  [237] = { offset = (Room0ECTriggerPayload & $FFFF) }
  [238] = { offset = (Room0EETriggerPayload & $FFFF) }
  [239] = { offset = (Room0EETriggerPayload & $FFFF) }
  [240] = { offset = (Room0EETriggerPayload & $FFFF) }
  [241] = { offset = (Room0F1TriggerPayload & $FFFF) }
  [242] = { offset = (Room0F1TriggerPayload & $FFFF) }
  [243] = { offset = (Room0F1TriggerPayload & $FFFF) }
  [244] = { offset = (Room0F1TriggerPayload & $FFFF) }
  [245] = { offset = (Room0F5TriggerPayload & $FFFF) }
  [246] = { offset = (Room0F6TriggerPayload & $FFFF) }
  [247] = { offset = (Room0F8TriggerPayload & $FFFF) }
  [248] = { offset = (Room0F8TriggerPayload & $FFFF) }
  [249] = { offset = (Room0F9TriggerPayload & $FFFF) }
  [250] = { offset = (Room0FATriggerPayload & $FFFF) }
  [251] = { offset = (Room0FBTriggerPayload & $FFFF) }
  [252] = { offset = (Room0FDTriggerPayload & $FFFF) }
  [253] = { offset = (Room0FDTriggerPayload & $FFFF) }
  [254] = { offset = (Room0FDTriggerPayload & $FFFF) }
  [255] = { offset = (Room0FDTriggerPayload & $FFFF) }
  [256] = { offset = (Room100TriggerPayload & $FFFF) }
  [257] = { offset = (Room101TriggerPayload & $FFFF) }
  [258] = { offset = (Room101TriggerPayload & $FFFF) }
  [259] = { offset = (RoomTriggers0103Potos & $FFFF) }
  [260] = { offset = (Room104TriggerPayload & $FFFF) }
  [261] = { offset = (Room104TriggerPayload & $FFFF) }
  [262] = { offset = (Room106TriggerPayload & $FFFF) }
  [263] = { offset = (Room107TriggerPayload & $FFFF) }
  [264] = { offset = (Room108TriggerPayload & $FFFF) }
  [265] = { offset = (Room109TriggerPayload & $FFFF) }
  [266] = { offset = (Room10ATriggerPayload & $FFFF) }
  [267] = { offset = (Room10BTriggerPayload & $FFFF) }
  [268] = { offset = (Room10CTriggerPayload & $FFFF) }
  [269] = { offset = (Room10DTriggerPayload & $FFFF) }
  [270] = { offset = (Room10ETriggerPayload & $FFFF) }
  [271] = { offset = (Room10FTriggerPayload & $FFFF) }
  [272] = { offset = (Room111TriggerPayload & $FFFF) }
  [273] = { offset = (Room111TriggerPayload & $FFFF) }
  [274] = { offset = (Room112TriggerPayload & $FFFF) }
  [275] = { offset = (Room113TriggerPayload & $FFFF) }
  [276] = { offset = (Room114TriggerPayload & $FFFF) }
  [277] = { offset = (Room115Trigger00 & $FFFF) }
  [278] = { offset = (Room116TriggerPayload & $FFFF) }
  [279] = { offset = (Room117TriggerPayload & $FFFF) }
  [280] = { offset = (Room118Trigger00 & $FFFF) }
  [281] = { offset = (Room119Trigger00 & $FFFF) }
  [282] = { offset = (Room11ATriggerPayload & $FFFF) }
  [283] = { offset = (Room11BTriggerPayload & $FFFF) }
  [284] = { offset = (Room11CTriggerPayload & $FFFF) }
  [285] = { offset = (Room11DTriggerPayload & $FFFF) }
  [286] = { offset = (Room11ETriggerPayload & $FFFF) }
  [287] = { offset = (Room11FTriggerPayload & $FFFF) }
  [288] = { offset = (Room120TriggerPayload & $FFFF) }
  [289] = { offset = (Room121TriggerPayload & $FFFF) }
  [290] = { offset = (Room122TriggerPayload & $FFFF) }
  [291] = { offset = (Room122TriggerPayload & $FFFF) }
  [292] = { offset = (Room124TriggerPayload & $FFFF) }
  [293] = { offset = (Room125TriggerPayload & $FFFF) }
  [294] = { offset = (Room126TriggerPayload & $FFFF) }
  [295] = { offset = (Room127TriggerPayload & $FFFF) }
  [296] = { offset = (Room128TriggerPayload & $FFFF) }
  [297] = { offset = (Room129TriggerPayload & $FFFF) }
  [298] = { offset = (Room12ATriggerPayload & $FFFF) }
  [299] = { offset = (Room12BTriggerPayload & $FFFF) }
  [300] = { offset = (Room12CTriggerPayload & $FFFF) }
  [301] = { offset = (Room12DTriggerPayload & $FFFF) }
  [302] = { offset = (Room12ETriggerPayload & $FFFF) }
  [303] = { offset = (Room12FTriggerPayload & $FFFF) }
  [304] = { offset = (Room130TriggerPayload & $FFFF) }
  [305] = { offset = (Room131TriggerPayload & $FFFF) }
  [306] = { offset = (Room132TriggerPayload & $FFFF) }
  [307] = { offset = (Room133TriggerPayload & $FFFF) }
  [308] = { offset = (Room133TriggerPayload & $FFFF) }
  [309] = { offset = (Room135TriggerPayload & $FFFF) }
  [310] = { offset = (Room136TriggerPayload & $FFFF) }
  [311] = { offset = (Room137TriggerPayload & $FFFF) }
  [312] = { offset = (Room138TriggerPayload & $FFFF) }
  [313] = { offset = (Room139TriggerPayload & $FFFF) }
  [314] = { offset = (Room13ATriggerPayload & $FFFF) }
  [315] = { offset = (Room13BTriggerPayload & $FFFF) }
  [316] = { offset = (Room13CTriggerPayload & $FFFF) }
  [317] = { offset = (Room13DTriggerPayload & $FFFF) }
  [318] = { offset = (Room13ETriggerPayload & $FFFF) }
  [319] = { offset = (Room13FTriggerPayload & $FFFF) }
  [320] = { offset = (Room140TriggerPayload & $FFFF) }
  [321] = { offset = (Room141TriggerPayload & $FFFF) }
  [322] = { offset = (Room142TriggerPayload & $FFFF) }
  [323] = { offset = (Room143TriggerPayload & $FFFF) }
  [324] = { offset = (Room144TriggerPayload & $FFFF) }
  [325] = { offset = (Room145TriggerPayload & $FFFF) }
  [326] = { offset = (Room146TriggerPayload & $FFFF) }
  [327] = { offset = (Room147TriggerPayload & $FFFF) }
  [328] = { offset = (Room148TriggerPayload & $FFFF) }
  [329] = { offset = (Room149TriggerPayload & $FFFF) }
  [330] = { offset = (Room14ATriggerPayload & $FFFF) }
  [331] = { offset = (Room14BTriggerPayload & $FFFF) }
  [332] = { offset = (Room14CTriggerPayload & $FFFF) }
  [333] = { offset = (Room14DTriggerPayload & $FFFF) }
  [334] = { offset = (Room14DTriggerPayload & $FFFF) }
  [335] = { offset = (Room14DTriggerPayload & $FFFF) }
  [336] = { offset = (Room14DTriggerPayload & $FFFF) }
  [337] = { offset = (Room151TriggerPayload & $FFFF) }
  [338] = { offset = (Room152TriggerPayload & $FFFF) }
  [339] = { offset = (Room153TriggerPayload & $FFFF) }
  [340] = { offset = (Room154TriggerPayload & $FFFF) }
  [341] = { offset = (Room154TriggerPayload & $FFFF) }
  [342] = { offset = (Room156TriggerPayload & $FFFF) }
  [343] = { offset = (Room156TriggerPayload & $FFFF) }
  [344] = { offset = (Room156TriggerPayload & $FFFF) }
  [345] = { offset = (Room156TriggerPayload & $FFFF) }
  [346] = { offset = (Room15ATriggerPayload & $FFFF) }
  [347] = { offset = (Room15BTriggerPayload & $FFFF) }
  [348] = { offset = (Room15CTriggerPayload & $FFFF) }
  [349] = { offset = (Room15DTriggerPayload & $FFFF) }
  [350] = { offset = (Room15ETriggerPayload & $FFFF) }
  [351] = { offset = (Room15FTriggerPayload & $FFFF) }
  [352] = { offset = (Room160TriggerPayload & $FFFF) }
  [353] = { offset = (Room161TriggerPayload & $FFFF) }
  [354] = { offset = (Room162TriggerPayload & $FFFF) }
  [355] = { offset = (Room163TriggerPayload & $FFFF) }
  [356] = { offset = (Room164TriggerPayload & $FFFF) }
  [357] = { offset = (Room164TriggerPayload & $FFFF) }
  [358] = { offset = (Room166TriggerPayload & $FFFF) }
  [359] = { offset = (Room167TriggerPayload & $FFFF) }
  [360] = { offset = (Room168TriggerPayload & $FFFF) }
  [361] = { offset = (Room169TriggerPayload & $FFFF) }
  [362] = { offset = (Room169TriggerPayload & $FFFF) }
  [363] = { offset = (Room16BTriggerPayload & $FFFF) }
  [364] = { offset = (Room16CTriggerPayload & $FFFF) }
  [365] = { offset = (Room16CTriggerPayload & $FFFF) }
  [366] = { offset = (Room16FTriggerPayload & $FFFF) }
  [367] = { offset = (Room16FTriggerPayload & $FFFF) }
  [368] = { offset = (Room170TriggerPayload & $FFFF) }
  [369] = { offset = (Room171TriggerPayload & $FFFF) }
  [370] = { offset = (Room172TriggerPayload & $FFFF) }
  [371] = { offset = (Room173TriggerPayload & $FFFF) }
  [372] = { offset = (Room173TriggerPayload & $FFFF) }
  [373] = { offset = (Room173TriggerPayload & $FFFF) }
  [374] = { offset = (Room176TriggerPayload & $FFFF) }
  [375] = { offset = (Room177TriggerPayload & $FFFF) }
  [376] = { offset = (Room178TriggerPayload & $FFFF) }
  [377] = { offset = (Room179TriggerPayload & $FFFF) }
  [378] = { offset = (Room17ATriggerPayload & $FFFF) }
  [379] = { offset = (Room17BTriggerPayload & $FFFF) }
  [380] = { offset = (Room17CTriggerPayload & $FFFF) }
  [381] = { offset = (Room17DTriggerPayload & $FFFF) }
  [382] = { offset = (Room17ETriggerPayload & $FFFF) }
  [383] = { offset = (Room17FTriggerPayload & $FFFF) }
  [384] = { offset = (Room17FTriggerPayload & $FFFF) }
  [385] = { offset = (Room181TriggerPayload & $FFFF) }
  [386] = { offset = (Room182TriggerPayload & $FFFF) }
  [387] = { offset = (Room183TriggerPayload & $FFFF) }
  [388] = { offset = (Room184TriggerPayload & $FFFF) }
  [389] = { offset = (Room185TriggerPayload & $FFFF) }
  [390] = { offset = (Room186TriggerPayload & $FFFF) }
  [391] = { offset = (Room187TriggerPayload & $FFFF) }
  [392] = { offset = (Room189TriggerPayload & $FFFF) }
  [393] = { offset = (Room189TriggerPayload & $FFFF) }
  [394] = { offset = (Room18ATriggerPayload & $FFFF) }
  [395] = { offset = (Room18BTriggerPayload & $FFFF) }
  [396] = { offset = (Room18CTriggerPayload & $FFFF) }
  [397] = { offset = (Room190TriggerPayload & $FFFF) }
  [398] = { offset = (Room190TriggerPayload & $FFFF) }
  [399] = { offset = (Room190TriggerPayload & $FFFF) }
  [400] = { offset = (Room190TriggerPayload & $FFFF) }
  [401] = { offset = (Room191TriggerPayload & $FFFF) }
  [402] = { offset = (Room192TriggerPayload & $FFFF) }
  [403] = { offset = (Room193TriggerPayload & $FFFF) }
  [404] = { offset = (Room194TriggerPayload & $FFFF) }
  [405] = { offset = (Room195TriggerPayload & $FFFF) }
  [406] = { offset = (Room196TriggerPayload & $FFFF) }
  [407] = { offset = (Room197TriggerPayload & $FFFF) }
  [408] = { offset = (Room198TriggerPayload & $FFFF) }
  [409] = { offset = (Room198TriggerPayload & $FFFF) }
  [410] = { offset = (Room19ATriggerPayload & $FFFF) }
  [411] = { offset = (Room19CTriggerPayload & $FFFF) }
  [412] = { offset = (Room19CTriggerPayload & $FFFF) }
  [413] = { offset = (Room19DTriggerPayload & $FFFF) }
  [414] = { offset = (Room19ETriggerPayload & $FFFF) }
  [415] = { offset = (Room19FTriggerPayload & $FFFF) }
  [416] = { offset = (Room1A0TriggerPayload & $FFFF) }
  [417] = { offset = (Room1A1TriggerPayload & $FFFF) }
  [418] = { offset = (Room1A2TriggerPayload & $FFFF) }
  [419] = { offset = (Room1A3TriggerPayload & $FFFF) }
  [420] = { offset = (Room1A4TriggerPayload & $FFFF) }
  [421] = { offset = (Room1A4TriggerPayload & $FFFF) }
  [422] = { offset = (Room1A4TriggerPayload & $FFFF) }
  [423] = { offset = (Room1A4TriggerPayload & $FFFF) }
  [424] = { offset = (Room1A4TriggerPayload & $FFFF) }
  [425] = { offset = (Room1A4TriggerPayload & $FFFF) }
  [426] = { offset = (Room1A4TriggerPayload & $FFFF) }
  [427] = { offset = (Room1A4TriggerPayload & $FFFF) }
  [428] = { offset = (Room1A4TriggerPayload & $FFFF) }
  [429] = { offset = (Room1A4TriggerPayload & $FFFF) }
  [430] = { offset = (Room1A4TriggerPayload & $FFFF) }
  [431] = { offset = (Room1AFTriggerPayload & $FFFF) }
  [432] = { offset = (Room1B0TriggerPayload & $FFFF) }
  [433] = { offset = (Room1B1TriggerPayload & $FFFF) }
  [434] = { offset = (Room1B2TriggerPayload & $FFFF) }
  [435] = { offset = (Room1B3TriggerPayload & $FFFF) }
  [436] = { offset = (Room1B4TriggerPayload & $FFFF) }
  [437] = { offset = (Room1BCTrigger00 & $FFFF) }
  [438] = { offset = (Room1BCTrigger00 & $FFFF) }
  [439] = { offset = (Room1BCTrigger00 & $FFFF) }
  [440] = { offset = (Room1BCTrigger00 & $FFFF) }
  [441] = { offset = (Room1BCTrigger00 & $FFFF) }
  [442] = { offset = (Room1BCTrigger00 & $FFFF) }
  [443] = { offset = (Room1BCTrigger00 & $FFFF) }
  [444] = { offset = (Room1BCTrigger00 & $FFFF) }
  [445] = { offset = (Room1BDTrigger00 & $FFFF) }
  [446] = { offset = (Room1BETrigger00 & $FFFF) }
  [447] = { offset = (Room1C0TriggerPayload & $FFFF) }
  [448] = { offset = (Room1C0TriggerPayload & $FFFF) }
  [449] = { offset = (Room1C0TriggerPayload & $FFFF) }
  [450] = { offset = (Room1C0TriggerPayload & $FFFF) }
  [451] = { offset = (Room1C0TriggerPayload & $FFFF) }
  [452] = { offset = (Room1C0TriggerPayload & $FFFF) }
  [453] = { offset = (Room1C0TriggerPayload & $FFFF) }
  [454] = { offset = (Room1C0TriggerPayload & $FFFF) }
  [455] = { offset = (Room1C0TriggerPayload & $FFFF) }
  [456] = { offset = (Room1C0TriggerPayload & $FFFF) }
  [457] = { offset = (Room1C0TriggerPayload & $FFFF) }
  [458] = { offset = (Room1C0TriggerPayload & $FFFF) }
  [459] = { offset = (Room1C0TriggerPayload & $FFFF) }
  [460] = { offset = (Room1C0TriggerPayload & $FFFF) }
  [461] = { offset = (Room1C0TriggerPayload & $FFFF) }
  [462] = { offset = (Room1C0TriggerPayload & $FFFF) }
  [463] = { offset = (Room1C0TriggerPayload & $FFFF) }
  [464] = { offset = (Room1C0TriggerPayload & $FFFF) }
  [465] = { offset = (Room1C0TriggerPayload & $FFFF) }
  [466] = { offset = (Room1C0TriggerPayload & $FFFF) }
  [467] = { offset = (Room1C0TriggerPayload & $FFFF) }
  [468] = { offset = (Room1C0TriggerPayload & $FFFF) }
  [469] = { offset = (Room1C0TriggerPayload & $FFFF) }
  [470] = { offset = (Room1C0TriggerPayload & $FFFF) }
  [471] = { offset = (Room1C0TriggerPayload & $FFFF) }
  [472] = { offset = (Room1C0TriggerPayload & $FFFF) }
  [473] = { offset = (Room1C0TriggerPayload & $FFFF) }
  [474] = { offset = (Room1C0TriggerPayload & $FFFF) }
  [475] = { offset = (Room1C0TriggerPayload & $FFFF) }
  [476] = { offset = (Room1C0TriggerPayload & $FFFF) }
  [477] = { offset = (Room1C0TriggerPayload & $FFFF) }
  [478] = { offset = (Room1C0TriggerPayload & $FFFF) }
  [479] = { offset = (Room1C0TriggerPayload & $FFFF) }
  [480] = { offset = (Room1C0TriggerPayload & $FFFF) }
  [481] = { offset = (Room1C0TriggerPayload & $FFFF) }
  [482] = { offset = (Room1C0TriggerPayload & $FFFF) }
  [483] = { offset = (Room1C0TriggerPayload & $FFFF) }
  [484] = { offset = (Room1C0TriggerPayload & $FFFF) }
  [485] = { offset = (Room1C0TriggerPayload & $FFFF) }
  [486] = { offset = (Room1C0TriggerPayload & $FFFF) }
  [487] = { offset = (Room1C0TriggerPayload & $FFFF) }
  [488] = { offset = (Room1C0TriggerPayload & $FFFF) }
  [489] = { offset = (Room1C0TriggerPayload & $FFFF) }
  [490] = { offset = (Room1C0TriggerPayload & $FFFF) }
  [491] = { offset = (Room1C0TriggerPayload & $FFFF) }
  [492] = { offset = (Room1C0TriggerPayload & $FFFF) }
  [493] = { offset = (Room1C0TriggerPayload & $FFFF) }
  [494] = { offset = (Room1C0TriggerPayload & $FFFF) }
  [495] = { offset = (Room1C0TriggerPayload & $FFFF) }
  [496] = { offset = (Room1FFInitialEventWord & $FFFF) }
  [497] = { offset = (Room1FFInitialEventWord & $FFFF) }
  [498] = { offset = (Room1FFInitialEventWord & $FFFF) }
  [499] = { offset = (Room1FFInitialEventWord & $FFFF) }
  [500] = { offset = (Room1FFInitialEventWord & $FFFF) }
  [501] = { offset = (Room1FFInitialEventWord & $FFFF) }
  [502] = { offset = (Room1FFInitialEventWord & $FFFF) }
  [503] = { offset = (Room1FFInitialEventWord & $FFFF) }
  [504] = { offset = (Room1FFInitialEventWord & $FFFF) }
  [505] = { offset = (Room1FFInitialEventWord & $FFFF) }
  [506] = { offset = (Room1FFInitialEventWord & $FFFF) }
  [507] = { offset = (Room1FFInitialEventWord & $FFFF) }
  [508] = { offset = (Room1FFInitialEventWord & $FFFF) }
  [509] = { offset = (Room1FFInitialEventWord & $FFFF) }
  [510] = { offset = (Room1FFInitialEventWord & $FFFF) }
  [511] = { offset = (Room1FFInitialEventWord & $FFFF) }
endDataStructs

Room002InitialEventWord:
  ; Room $0002 trigger words.
  includeAsset("../assets/rooms/room-0002.json", "som.room", section: "triggers", preview: "../assets/rooms/room-0002.preview.json")

Room004InitialEventWord:
  ; Room $0004 trigger words.
  includeAsset("../assets/rooms/room-0004.json", "som.room", section: "triggers", preview: "../assets/rooms/room-0004.preview.json")

Room005InitialEventWord:
  ; Room $0005 trigger words.
  includeAsset("../assets/rooms/room-0005.json", "som.room", section: "triggers", preview: "../assets/rooms/room-0005.preview.json")

Room008TriggerPayload:
  ; Landing transition ($0008): triggers.
  includeAsset("../assets/rooms/room-0008.json", "som.room", section: "triggers", preview: "../assets/rooms/room-0008.preview.json")

Room00ETriggerPayload:
  ; Debug room ($000F): triggers.
  includeAsset("../assets/rooms/room-000f.json", "som.room", section: "triggers", preview: "../assets/rooms/room-000f.preview.json")

RoomTriggers0010Potos:
  ; Potos south route ($0010): triggers.
  includeAsset("../assets/rooms/room-0010.json", "som.room", section: "triggers", preview: "../assets/rooms/room-0010.preview.json")

Room011TriggerPayload:
  ; Joch trial cave ($0011): triggers.
  includeAsset("../assets/rooms/room-0011.json", "som.room", section: "triggers", preview: "../assets/rooms/room-0011.preview.json")

Room012TriggerPayload:
  ; mandala-6 route, room 0012 ($0012): triggers.
  includeAsset("../assets/rooms/room-0012.json", "som.room", section: "triggers", preview: "../assets/rooms/room-0012.preview.json")

RoomTriggers0013:
  ; Water Palace cannon clearing ($0013): triggers.
  includeAsset("../assets/rooms/room-0013.json", "som.room", section: "triggers", preview: "../assets/rooms/room-0013.preview.json")

Room014TriggerPayload:
  ; empire-2 route, room 0014 ($0014): triggers.
  includeAsset("../assets/rooms/room-0014.json", "som.room", section: "triggers", preview: "../assets/rooms/room-0014.preview.json")

Room015TriggerPayload:
  ; northtown-1 route, room 0015 ($0015): triggers.
  includeAsset("../assets/rooms/room-0015.json", "som.room", section: "triggers", preview: "../assets/rooms/room-0015.preview.json")

Room016TriggerPayload:
  ; flammie-flying route, room 0016 ($0016): triggers.
  includeAsset("../assets/rooms/room-0016.json", "som.room", section: "triggers", preview: "../assets/rooms/room-0016.preview.json")

Room017TriggerPayload:
  ; Pandora-Gaia Navel route ($0017): triggers.
  includeAsset("../assets/rooms/room-0017.json", "som.room", section: "triggers", preview: "../assets/rooms/room-0017.preview.json")

Room018TriggerPayload:
  ; sage event tasnica route, room 0018 ($0018): triggers.
  includeAsset("../assets/rooms/room-0018.json", "som.room", section: "triggers", preview: "../assets/rooms/room-0018.preview.json")

Room019TriggerPayload:
  ; Gaia Navel exterior ($0019): triggers.
  includeAsset("../assets/rooms/room-0019.json", "som.room", section: "triggers", preview: "../assets/rooms/room-0019.preview.json")

Room01ATriggerPayload:
  ; sage event tasnica route, room 001A ($001A): triggers.
  includeAsset("../assets/rooms/room-001a.json", "som.room", section: "triggers", preview: "../assets/rooms/room-001a.preview.json")

Room01BTriggerPayload:
  ; Flower clearing ($001B): triggers.
  includeAsset("../assets/rooms/room-001b.json", "som.room", section: "triggers", preview: "../assets/rooms/room-001b.preview.json")

Room01CTriggerPayload:
  ; Haunted woods entrance ($001C): triggers.
  includeAsset("../assets/rooms/room-001c.json", "som.room", section: "triggers", preview: "../assets/rooms/room-001c.preview.json")

Room01DTriggerPayload:
  ; Haunted woods axe gate ($001D): triggers.
  includeAsset("../assets/rooms/room-001d.json", "som.room", section: "triggers", preview: "../assets/rooms/room-001d.preview.json")

Room01ETriggerPayload:
  ; Haunted woods switch ($001E): triggers.
  includeAsset("../assets/rooms/room-001e.json", "som.room", section: "triggers", preview: "../assets/rooms/room-001e.preview.json")

Room01FTriggerPayload:
  ; Haunted woods final teleporter ($001F): triggers.
  includeAsset("../assets/rooms/room-001f.json", "som.room", section: "triggers", preview: "../assets/rooms/room-001f.preview.json")

Room020TriggerPayload:
  ; sage event pre moon palace route, room 0020 ($0020): triggers.
  includeAsset("../assets/rooms/room-0020.json", "som.room", section: "triggers", preview: "../assets/rooms/room-0020.preview.json")

Room021TriggerPayload:
  ; sage event pre moon palace route, room 0023 ($0023): triggers.
  includeAsset("../assets/rooms/room-0023.json", "som.room", section: "triggers", preview: "../assets/rooms/room-0023.preview.json")

Room024TriggerPayload:
  ; sage event tasnica route, room 0024 ($0024): triggers.
  includeAsset("../assets/rooms/room-0024.json", "som.room", section: "triggers", preview: "../assets/rooms/room-0024.preview.json")

Room025TriggerPayload:
  ; sage event tasnica route, room 0025 ($0025): triggers.
  includeAsset("../assets/rooms/room-0025.json", "som.room", section: "triggers", preview: "../assets/rooms/room-0025.preview.json")

Room026TriggerPayload:
  ; matango-path: scene research route, room 0027 ($0027): triggers.
  includeAsset("../assets/rooms/room-0027.json", "som.room", section: "triggers", preview: "../assets/rooms/room-0027.preview.json")

Room028TriggerPayload:
  ; matango-path: scene research route, room 0028 ($0028): triggers.
  includeAsset("../assets/rooms/room-0028.json", "som.room", section: "triggers", preview: "../assets/rooms/room-0028.preview.json")

Room029TriggerPayload:
  ; Great Forest approach ($0029): triggers.
  includeAsset("../assets/rooms/room-0029.json", "som.room", section: "triggers", preview: "../assets/rooms/room-0029.preview.json")

Room02ATriggerPayload:
  ; Underground City ($002A): triggers.
  includeAsset("../assets/rooms/room-002a.json", "som.room", section: "triggers", preview: "../assets/rooms/room-002a.preview.json")

Room02BTrigger00:
  ; Room $002B trigger words.
  includeAsset("../assets/rooms/room-002b.json", "som.room", section: "triggers", preview: "../assets/rooms/room-002b.preview.json")

Room02CTrigger00:
  ; Room $002C trigger words.
  includeAsset("../assets/rooms/room-002c.json", "som.room", section: "triggers", preview: "../assets/rooms/room-002c.preview.json")

Room02DTrigger00:
  ; Room $002D trigger words.
  includeAsset("../assets/rooms/room-002d.json", "som.room", section: "triggers", preview: "../assets/rooms/room-002d.preview.json")

Room02ETrigger00:
  ; Room $002E trigger words.
  includeAsset("../assets/rooms/room-002e.json", "som.room", section: "triggers", preview: "../assets/rooms/room-002e.preview.json")

Room02FTriggerPayload:
  ; Wind Palace approach ($002F): triggers.
  includeAsset("../assets/rooms/room-002f.json", "som.room", section: "triggers", preview: "../assets/rooms/room-002f.preview.json")

Room030TriggerPayload:
  ; sage event pre moon palace route, room 0030 ($0030): triggers.
  includeAsset("../assets/rooms/room-0030.json", "som.room", section: "triggers", preview: "../assets/rooms/room-0030.preview.json")

Room031TriggerPayload:
  ; Upper Lands winter ($0031): triggers.
  includeAsset("../assets/rooms/room-0031.json", "som.room", section: "triggers", preview: "../assets/rooms/room-0031.preview.json")

Room033TriggerPayload:
  ; sage event tasnica route, room 0033 ($0033): triggers.
  includeAsset("../assets/rooms/room-0033.json", "som.room", section: "triggers", preview: "../assets/rooms/room-0033.preview.json")

Room034TriggerPayload:
  ; Upper Lands spring ($0034): triggers.
  includeAsset("../assets/rooms/room-0034.json", "som.room", section: "triggers", preview: "../assets/rooms/room-0034.preview.json")

Room035TriggerPayload:
  ; Upper Lands summer ($0035): triggers.
  includeAsset("../assets/rooms/room-0035.json", "som.room", section: "triggers", preview: "../assets/rooms/room-0035.preview.json")

Room036TriggerPayload:
  ; Upper Lands autumn ($0036): triggers.
  includeAsset("../assets/rooms/room-0036.json", "som.room", section: "triggers", preview: "../assets/rooms/room-0036.preview.json")

Room037TriggerPayload:
  ; Upper Lands landing and Moogle camp ($0037): triggers.
  includeAsset("../assets/rooms/room-0037.json", "som.room", section: "triggers", preview: "../assets/rooms/room-0037.preview.json")

Room038TriggerPayload:
  ; Sprite Village ($0038): triggers.
  includeAsset("../assets/rooms/room-0038.json", "som.room", section: "triggers", preview: "../assets/rooms/room-0038.preview.json")

Room039TriggerPayload:
  ; Upper Lands cannon clearing ($0039): triggers.
  includeAsset("../assets/rooms/room-0039.json", "som.room", section: "triggers", preview: "../assets/rooms/room-0039.preview.json")

Room03ATriggerPayload:
  ; Occupied Moogle Village ($003A): triggers.
  includeAsset("../assets/rooms/room-003a.json", "som.room", section: "triggers", preview: "../assets/rooms/room-003a.preview.json")

Room03BTriggerPayload:
  ; Rescued Moogle Village ($003B): triggers.
  includeAsset("../assets/rooms/room-003b.json", "som.room", section: "triggers", preview: "../assets/rooms/room-003b.preview.json")

Room03CTriggerPayload:
  ; Spring Beak arena ($003C): triggers.
  includeAsset("../assets/rooms/room-003c.json", "som.room", section: "triggers", preview: "../assets/rooms/room-003c.preview.json")

Room03DTriggerPayload:
  ; mandala-3 route, room 003D ($003D): triggers.
  includeAsset("../assets/rooms/room-003d.json", "som.room", section: "triggers", preview: "../assets/rooms/room-003d.preview.json")

Room03ETriggerPayload:
  ; mandala-4 route, room 003E ($003E): triggers.
  includeAsset("../assets/rooms/room-003e.json", "som.room", section: "triggers", preview: "../assets/rooms/room-003e.preview.json")

Room03FTriggerPayload:
  ; mandala route, room 003F ($003F): triggers.
  includeAsset("../assets/rooms/room-003f.json", "som.room", section: "triggers", preview: "../assets/rooms/room-003f.preview.json")

Room040TriggerPayload:
  ; mandala route, room 0040 ($0040): triggers.
  includeAsset("../assets/rooms/room-0040.json", "som.room", section: "triggers", preview: "../assets/rooms/room-0040.preview.json")

Room041TriggerPayload:
  ; mandala-2 route, room 0041 ($0041): triggers.
  includeAsset("../assets/rooms/room-0041.json", "som.room", section: "triggers", preview: "../assets/rooms/room-0041.preview.json")

Room042TriggerPayload:
  ; mandala-2 route, room 0042 ($0042): triggers.
  includeAsset("../assets/rooms/room-0042.json", "som.room", section: "triggers", preview: "../assets/rooms/room-0042.preview.json")

Room043TriggerPayload:
  ; desert-2 capture review route, room 0043 ($0043): triggers.
  includeAsset("../assets/rooms/room-0043.json", "som.room", section: "triggers", preview: "../assets/rooms/room-0043.preview.json")

Room044TriggerPayload:
  ; go-to-desert capture review route, room 0044 ($0044): triggers.
  includeAsset("../assets/rooms/room-0044.json", "som.room", section: "triggers", preview: "../assets/rooms/room-0044.preview.json")

Room045TriggerPayload:
  ; desert-rescue capture review route, room 0045 ($0045): triggers.
  includeAsset("../assets/rooms/room-0045.json", "som.room", section: "triggers", preview: "../assets/rooms/room-0045.preview.json")

Room046TriggerPayload:
  ; returned-salamando route, room 0046 ($0046): triggers.
  includeAsset("../assets/rooms/room-0046.json", "som.room", section: "triggers", preview: "../assets/rooms/room-0046.preview.json")

Room047TriggerPayload:
  ; Joch doppelganger arena ($0048): triggers.
  includeAsset("../assets/rooms/room-0048.json", "som.room", section: "triggers", preview: "../assets/rooms/room-0048.preview.json")

Room049TriggerPayload:
  ; Neko cave ($0049): triggers.
  includeAsset("../assets/rooms/room-0049.json", "som.room", section: "triggers", preview: "../assets/rooms/room-0049.preview.json")

Room04BTriggerPayload:
  ; enter ice palace route, room 004B ($004B): triggers.
  includeAsset("../assets/rooms/room-004b.json", "som.room", section: "triggers", preview: "../assets/rooms/room-004b.preview.json")

Room04CTriggerPayload:
  ; post boss village route, room 004C ($004C): triggers.
  includeAsset("../assets/rooms/room-004c.json", "som.room", section: "triggers", preview: "../assets/rooms/room-004c.preview.json")

Room04DTriggerPayload:
  ; ice countru 2 route, room 004D ($004D): triggers.
  includeAsset("../assets/rooms/room-004d.json", "som.room", section: "triggers", preview: "../assets/rooms/room-004d.preview.json")

Room04ETriggerPayload:
  ; ice neko route, room 004E ($004E): triggers.
  includeAsset("../assets/rooms/room-004e.json", "som.room", section: "triggers", preview: "../assets/rooms/room-004e.preview.json")

Room04FTriggerPayload:
  ; inn to iceland route, room 0050 ($0050): triggers.
  includeAsset("../assets/rooms/room-0050.json", "som.room", section: "triggers", preview: "../assets/rooms/room-0050.preview.json")

Room051TriggerPayload:
  ; ice countru 2 route, room 0051 ($0051): triggers.
  includeAsset("../assets/rooms/room-0051.json", "som.room", section: "triggers", preview: "../assets/rooms/room-0051.preview.json")

Room052TriggerPayload:
  ; northtown-1 route, room 0052 ($0052): triggers.
  includeAsset("../assets/rooms/room-0052.json", "som.room", section: "triggers", preview: "../assets/rooms/room-0052.preview.json")

Room053TriggerPayload:
  ; enter ice palace route, room 0053 ($0053): triggers.
  includeAsset("../assets/rooms/room-0053.json", "som.room", section: "triggers", preview: "../assets/rooms/room-0053.preview.json")

Room054TriggerPayload:
  ; go-to-desert capture review route, room 0054 ($0054): triggers.
  includeAsset("../assets/rooms/room-0054.json", "som.room", section: "triggers", preview: "../assets/rooms/room-0054.preview.json")

Room055TriggerPayload:
  ; go-to-desert capture review route, room 0055 ($0055): triggers.
  includeAsset("../assets/rooms/room-0055.json", "som.room", section: "triggers", preview: "../assets/rooms/room-0055.preview.json")

Room056TriggerPayload:
  ; go-to-desert capture review route, room 0056 ($0056): triggers.
  includeAsset("../assets/rooms/room-0056.json", "som.room", section: "triggers", preview: "../assets/rooms/room-0056.preview.json")

Room057TriggerPayload:
  ; go-to-desert capture review route, room 0057 ($0057): triggers.
  includeAsset("../assets/rooms/room-0057.json", "som.room", section: "triggers", preview: "../assets/rooms/room-0057.preview.json")

Room058TriggerPayload:
  ; go-to-desert capture review route, room 0058 ($0058): triggers.
  includeAsset("../assets/rooms/room-0058.json", "som.room", section: "triggers", preview: "../assets/rooms/room-0058.preview.json")

Room059TriggerPayload:
  ; desert-rescue capture review route, room 0059 ($0059): triggers.
  includeAsset("../assets/rooms/room-0059.json", "som.room", section: "triggers", preview: "../assets/rooms/room-0059.preview.json")

Room05ATriggerPayload:
  ; returned-salamando route, room 005A ($005A): triggers.
  includeAsset("../assets/rooms/room-005a.json", "som.room", section: "triggers", preview: "../assets/rooms/room-005a.preview.json")

Room05BTriggerPayload:
  ; magic route, room 005C ($005C): triggers.
  includeAsset("../assets/rooms/room-005c.json", "som.room", section: "triggers", preview: "../assets/rooms/room-005c.preview.json")

Room05DTriggerPayload:
  ; returned-salamando route, room 005D ($005D): triggers.
  includeAsset("../assets/rooms/room-005d.json", "som.room", section: "triggers", preview: "../assets/rooms/room-005d.preview.json")

Room05ETriggerPayload:
  ; returned-salamando route, room 005E ($005E): triggers.
  includeAsset("../assets/rooms/room-005e.json", "som.room", section: "triggers", preview: "../assets/rooms/room-005e.preview.json")

Room05FTriggerPayload:
  ; magic route, room 005F ($005F): triggers.
  includeAsset("../assets/rooms/room-005f.json", "som.room", section: "triggers", preview: "../assets/rooms/room-005f.preview.json")

Room060TriggerPayload:
  ; sage event pre moon palace route, room 0060 ($0060): triggers.
  includeAsset("../assets/rooms/room-0060.json", "som.room", section: "triggers", preview: "../assets/rooms/room-0060.preview.json")

Room061TriggerPayload:
  ; returned-salamando route, room 0061 ($0061): triggers.
  includeAsset("../assets/rooms/room-0061.json", "som.room", section: "triggers", preview: "../assets/rooms/room-0061.preview.json")

Room062TriggerPayload:
  ; desert-2 capture review route, room 0062 ($0062): triggers.
  includeAsset("../assets/rooms/room-0062.json", "som.room", section: "triggers", preview: "../assets/rooms/room-0062.preview.json")

Room063TriggerPayload:
  ; desert-boat-2 capture review route, room 0063 ($0063): triggers.
  includeAsset("../assets/rooms/room-0063.json", "som.room", section: "triggers", preview: "../assets/rooms/room-0063.preview.json")

Room06DTrigger00:
  ; Room $006D trigger words.
  includeAsset("../assets/rooms/room-006d.json", "som.room", section: "triggers", preview: "../assets/rooms/room-006d.preview.json")

Room06ETriggerPayload:
  ; Lighthouse caretaker room ($006E): triggers.
  includeAsset("../assets/rooms/room-006e.json", "som.room", section: "triggers", preview: "../assets/rooms/room-006e.preview.json")

Room06FTriggerPayload:
  ; Gold Tower - Blue Spike arena ($006F): triggers.
  includeAsset("../assets/rooms/room-006f.json", "som.room", section: "triggers", preview: "../assets/rooms/room-006f.preview.json")

Room070TriggerPayload:
  ; light house route, room 0070 ($0070): triggers.
  includeAsset("../assets/rooms/room-0070.json", "som.room", section: "triggers", preview: "../assets/rooms/room-0070.preview.json")

Room071TriggerPayload:
  ; Gold City ($0071): triggers.
  includeAsset("../assets/rooms/room-0071.json", "som.room", section: "triggers", preview: "../assets/rooms/room-0071.preview.json")

Room072TriggerPayload:
  ; empire-1 route, room 0072 ($0072): triggers.
  includeAsset("../assets/rooms/room-0072.json", "som.room", section: "triggers", preview: "../assets/rooms/room-0072.preview.json")

Room073TriggerPayload:
  ; sewer-1 route, room 0073 ($0073): triggers.
  includeAsset("../assets/rooms/room-0073.json", "som.room", section: "triggers", preview: "../assets/rooms/room-0073.preview.json")

Room074TriggerPayload:
  ; Gold City and the locked tower route, room 0074 ($0074): triggers.
  includeAsset("../assets/rooms/room-0074.json", "som.room", section: "triggers", preview: "../assets/rooms/room-0074.preview.json")

Room075TriggerPayload:
  ; Gold Tower - first floor ($0075): triggers.
  includeAsset("../assets/rooms/room-0075.json", "som.room", section: "triggers", preview: "../assets/rooms/room-0075.preview.json")

Room076TriggerPayload:
  ; Gold Tower - upper floor ($0076): triggers.
  includeAsset("../assets/rooms/room-0076.json", "som.room", section: "triggers", preview: "../assets/rooms/room-0076.preview.json")

Room077TriggerPayload:
  ; Gold Tower - Gorgon Bull arena ($0077): triggers.
  includeAsset("../assets/rooms/room-0077.json", "som.room", section: "triggers", preview: "../assets/rooms/room-0077.preview.json")

Room078TriggerPayload:
  ; Gold Tower - Lumina and Light Seed chamber ($0078): triggers.
  includeAsset("../assets/rooms/room-0078.json", "som.room", section: "triggers", preview: "../assets/rooms/room-0078.preview.json")

Room079TriggerPayload:
  ; sage event tasnica route, room 0079 ($0079): triggers.
  includeAsset("../assets/rooms/room-0079.json", "som.room", section: "triggers", preview: "../assets/rooms/room-0079.preview.json")

Room07ATriggerPayload:
  ; sewer-1 route, room 007A ($007A): triggers.
  includeAsset("../assets/rooms/room-007a.json", "som.room", section: "triggers", preview: "../assets/rooms/room-007a.preview.json")

Room07BTriggerPayload:
  ; sewer-1 route, room 007B ($007B): triggers.
  includeAsset("../assets/rooms/room-007b.json", "som.room", section: "triggers", preview: "../assets/rooms/room-007b.preview.json")

Room07CTriggerPayload:
  ; empire-1 route, room 007C ($007C): triggers.
  includeAsset("../assets/rooms/room-007c.json", "som.room", section: "triggers", preview: "../assets/rooms/room-007c.preview.json")

Room07DTriggerPayload:
  ; Gold City interiors ($007D): triggers.
  includeAsset("../assets/rooms/room-007d.json", "som.room", section: "triggers", preview: "../assets/rooms/room-007d.preview.json")

Room07ETriggerPayload:
  ; sewer-1 route, room 007E ($007E): triggers.
  includeAsset("../assets/rooms/room-007e.json", "som.room", section: "triggers", preview: "../assets/rooms/room-007e.preview.json")

Room07FTriggerPayload:
  ; empire-1 route, room 007F ($007F): triggers.
  includeAsset("../assets/rooms/room-007f.json", "som.room", section: "triggers", preview: "../assets/rooms/room-007f.preview.json")

RoomTriggers0080Opening:
  ; Sword clearing ($0080): triggers.
  includeAsset("../assets/rooms/room-0080.json", "som.room", section: "triggers", preview: "../assets/rooms/room-0080.preview.json")

RoomTriggers0081Potos:
  ; First Rabite room ($0081): triggers.
  includeAsset("../assets/rooms/room-0081.json", "som.room", section: "triggers", preview: "../assets/rooms/room-0081.preview.json")

RoomTriggers0082Potos:
  ; Sign room ($0082): triggers.
  includeAsset("../assets/rooms/room-0082.json", "som.room", section: "triggers", preview: "../assets/rooms/room-0082.preview.json")

RoomTriggers0083Potos:
  ; Potos village ($0083): triggers.
  includeAsset("../assets/rooms/room-0083.json", "som.room", section: "triggers", preview: "../assets/rooms/room-0083.preview.json")

Room084TriggerPayload:
  ; Neko's house exterior ($0084): triggers.
  includeAsset("../assets/rooms/room-0084.json", "som.room", section: "triggers", preview: "../assets/rooms/room-0084.preview.json")

Room085TriggerPayload:
  ; cave-opens: scene research route, room 0086 ($0086): triggers.
  includeAsset("../assets/rooms/room-0086.json", "som.room", section: "triggers", preview: "../assets/rooms/room-0086.preview.json")

Room087Trigger00:
  ; Room $0087 trigger words.
  includeAsset("../assets/rooms/room-0087.json", "som.room", section: "triggers", preview: "../assets/rooms/room-0087.preview.json",
    symbols: {
      Room087MiddleTriggerWords: { region: "Room087MiddleTriggerWords", offset: 2, size: 0 },
      Room087Trigger03: { region: "Room087Trigger03", offset: 6, size: 0 }
    })

RoomTriggers0088:
  ; Water Palace exterior ($0088): triggers.
  includeAsset("../assets/rooms/room-0088.json", "som.room", section: "triggers", preview: "../assets/rooms/room-0088.preview.json")

RoomTriggers0089:
  ; Water Palace foyer ($0089): triggers.
  includeAsset("../assets/rooms/room-0089.json", "som.room", section: "triggers", preview: "../assets/rooms/room-0089.preview.json")

Room08ATriggerPayload:
  ; northtown-1 route, room 008A ($008A): triggers.
  includeAsset("../assets/rooms/room-008a.json", "som.room", section: "triggers", preview: "../assets/rooms/room-008a.preview.json")

RoomTriggers008B:
  ; Water Palace seed chamber after Jabberwocky ($008B): triggers.
  includeAsset("../assets/rooms/room-008b.json", "som.room", section: "triggers", preview: "../assets/rooms/room-008b.preview.json")

Room08CTriggerPayload:
  ; Water Palace corridor ($008C): triggers.
  includeAsset("../assets/rooms/room-008c.json", "som.room", section: "triggers", preview: "../assets/rooms/room-008c.preview.json")

Room08ETriggerPayload:
  ; Occupied Water Palace seed chamber ($008E): triggers.
  includeAsset("../assets/rooms/room-008e.json", "som.room", section: "triggers", preview: "../assets/rooms/room-008e.preview.json")

Room08FTriggerPayload:
  ; Jabberwocky arena ($008F): triggers.
  includeAsset("../assets/rooms/room-008f.json", "som.room", section: "triggers", preview: "../assets/rooms/room-008f.preview.json")

Room090TriggerPayload:
  ; Pandora town ($0090): triggers.
  includeAsset("../assets/rooms/room-0090.json", "som.room", section: "triggers", preview: "../assets/rooms/room-0090.preview.json")

Room091TriggerPayload:
  ; Pandora castle approach ($0091): triggers.
  includeAsset("../assets/rooms/room-0091.json", "som.room", section: "triggers", preview: "../assets/rooms/room-0091.preview.json")

Room092TriggerPayload:
  ; empire-1 route, room 009B ($009B): triggers.
  includeAsset("../assets/rooms/room-009b.json", "som.room", section: "triggers", preview: "../assets/rooms/room-009b.preview.json")

Room09CTriggerPayload:
  ; ice-cannon route, room 009C ($009C): triggers.
  includeAsset("../assets/rooms/room-009c.json", "som.room", section: "triggers", preview: "../assets/rooms/room-009c.preview.json")

Room09DTriggerPayload:
  ; desert-rescue capture review route, room 009D ($009D): triggers.
  includeAsset("../assets/rooms/room-009d.json", "som.room", section: "triggers", preview: "../assets/rooms/room-009d.preview.json")

Room09ETriggerPayload:
  ; go-to-desert capture review route, room 009E ($009E): triggers.
  includeAsset("../assets/rooms/room-009e.json", "som.room", section: "triggers", preview: "../assets/rooms/room-009e.preview.json")

Room09FTriggerPayload:
  ; Potos cannon clearing ($009F): triggers.
  includeAsset("../assets/rooms/room-009f.json", "som.room", section: "triggers", preview: "../assets/rooms/room-009f.preview.json")

Room0A0TriggerPayload:
  ; Pandora ruins entrance hall ($00A0): triggers.
  includeAsset("../assets/rooms/room-00a0.json", "som.room", section: "triggers", preview: "../assets/rooms/room-00a0.preview.json")

Room0A1TriggerPayload:
  ; Pandora ruins first enemy hall ($00A1): triggers.
  includeAsset("../assets/rooms/room-00a1.json", "som.room", section: "triggers", preview: "../assets/rooms/room-00a1.preview.json")

Room0A2TriggerPayload:
  ; Pandora ruins inner passages ($00A2): triggers.
  includeAsset("../assets/rooms/room-00a2.json", "som.room", section: "triggers", preview: "../assets/rooms/room-00a2.preview.json")

Room0A3TriggerPayload:
  ; Pandora ruins final passages ($00A3): triggers.
  includeAsset("../assets/rooms/room-00a3.json", "som.room", section: "triggers", preview: "../assets/rooms/room-00a3.preview.json")

Room0A4TriggerPayload:
  ; Pandora ruins pre-boss hall ($00A4): triggers.
  includeAsset("../assets/rooms/room-00a4.json", "som.room", section: "triggers", preview: "../assets/rooms/room-00a4.preview.json")

Room0A5TriggerPayload:
  ; Wall Face arena ($00A6): triggers.
  includeAsset("../assets/rooms/room-00a6.json", "som.room", section: "triggers", preview: "../assets/rooms/room-00a6.preview.json")

Room0A7TriggerPayload:
  ; Freed villagers chamber ($00A7): triggers.
  includeAsset("../assets/rooms/room-00a7.json", "som.room", section: "triggers", preview: "../assets/rooms/room-00a7.preview.json")

Room0A8TriggerPayload:
  ; Kippo Village ($00A8): triggers.
  includeAsset("../assets/rooms/room-00a8.json", "som.room", section: "triggers", preview: "../assets/rooms/room-00a8.preview.json")

Room0AATriggerPayload:
  ; Pandora ruins exterior ($00AA): triggers.
  includeAsset("../assets/rooms/room-00aa.json", "som.room", section: "triggers", preview: "../assets/rooms/room-00aa.preview.json")

Room0ABTriggerPayload:
  ; Cannon Travel Center ($00AB): triggers.
  includeAsset("../assets/rooms/room-00ab.json", "som.room", section: "triggers", preview: "../assets/rooms/room-00ab.preview.json")

Room0B0TriggerPayload:
  ; boreal face route, room 00C2 ($00C2): triggers.
  includeAsset("../assets/rooms/room-00c2.json", "som.room", section: "triggers", preview: "../assets/rooms/room-00c2.preview.json")

Room0C3TriggerPayload:
  ; Lost Continent exterior ($00C3): triggers.
  includeAsset("../assets/rooms/room-00c3.json", "som.room", section: "triggers", preview: "../assets/rooms/room-00c3.preview.json")

Room0C4TriggerPayload:
  ; Castle approach ($00C4): triggers.
  includeAsset("../assets/rooms/room-00c4.json", "som.room", section: "triggers", preview: "../assets/rooms/room-00c4.preview.json")

Room0C5TriggerPayload:
  ; post boss village route, room 00C5 ($00C5): triggers.
  includeAsset("../assets/rooms/room-00c5.json", "som.room", section: "triggers", preview: "../assets/rooms/room-00c5.preview.json")

Room0C6TriggerPayload:
  ; Pure Land landing trigger list.
  includeAsset("../assets/rooms/room-00c6.json", "som.room", section: "triggers", preview: "../assets/rooms/room-00c6.preview.json")

Room0C7TriggerPayload:
  ; Pure Land room $00C7 trigger list.
  includeAsset("../assets/rooms/room-00c7.json", "som.room", section: "triggers", preview: "../assets/rooms/room-00c7.preview.json")

Room0C8TriggerPayload:
  ; Pure Land room $00C8 trigger list.
  includeAsset("../assets/rooms/room-00c8.json", "som.room", section: "triggers", preview: "../assets/rooms/room-00c8.preview.json")

Room0C9TriggerPayload:
  ; Pure Land room $00C9 trigger list.
  includeAsset("../assets/rooms/room-00c9.json", "som.room", section: "triggers", preview: "../assets/rooms/room-00c9.preview.json")

Room0CATriggerPayload:
  ; Pure Land room $00CA trigger list.
  includeAsset("../assets/rooms/room-00ca.json", "som.room", section: "triggers", preview: "../assets/rooms/room-00ca.preview.json")

Room0CBTriggerPayload:
  ; Pure Land room $00CB trigger list.
  includeAsset("../assets/rooms/room-00cb.json", "som.room", section: "triggers", preview: "../assets/rooms/room-00cb.preview.json")

Room0CCTriggerPayload:
  ; Dragon Worm arena ($00CC), triggers.
  includeAsset("../assets/rooms/room-00cc.json", "som.room", section: "triggers", preview: "../assets/rooms/room-00cc.preview.json")

Room0CDTriggerPayload:
  ; Pure Land room ($00CD), triggers.
  includeAsset("../assets/rooms/room-00cd.json", "som.room", section: "triggers", preview: "../assets/rooms/room-00cd.preview.json")

Room0CETriggerPayload:
  ; Pure Land room ($00CE), triggers.
  includeAsset("../assets/rooms/room-00ce.json", "som.room", section: "triggers", preview: "../assets/rooms/room-00ce.preview.json")

Room0CFTriggerPayload:
  ; Pure Land room ($00CF), triggers.
  includeAsset("../assets/rooms/room-00cf.json", "som.room", section: "triggers", preview: "../assets/rooms/room-00cf.preview.json")

Room0D0TriggerPayload:
  ; Pure Land room ($00D0), triggers.
  includeAsset("../assets/rooms/room-00d0.json", "som.room", section: "triggers", preview: "../assets/rooms/room-00d0.preview.json")

Room0D1TriggerPayload:
  ; Pure Land room ($00D1), triggers.
  includeAsset("../assets/rooms/room-00d1.json", "som.room", section: "triggers", preview: "../assets/rooms/room-00d1.preview.json")

Room0D2Trigger00:
  ; Room $00D2 trigger words.
  includeAsset("../assets/rooms/room-00d2.json", "som.room", section: "triggers", preview: "../assets/rooms/room-00d2.preview.json")

Room0D3TriggerPayload:
  ; Pure Land room ($00D3), triggers.
  includeAsset("../assets/rooms/room-00d3.json", "som.room", section: "triggers", preview: "../assets/rooms/room-00d3.preview.json")

Room0D4TriggerPayload:
  ; Pure Land room ($00D4), triggers.
  includeAsset("../assets/rooms/room-00d4.json", "som.room", section: "triggers", preview: "../assets/rooms/room-00d4.preview.json")

Room0D5TriggerPayload:
  ; Axe Beak arena ($00D5), triggers.
  includeAsset("../assets/rooms/room-00d5.json", "som.room", section: "triggers", preview: "../assets/rooms/room-00d5.preview.json")

Room0D6TriggerPayload:
  ; Pure Land room ($00D6), triggers.
  includeAsset("../assets/rooms/room-00d6.json", "som.room", section: "triggers", preview: "../assets/rooms/room-00d6.preview.json")

Room0D7TriggerPayload:
  ; Pure Land room ($00D7), triggers.
  includeAsset("../assets/rooms/room-00d7.json", "som.room", section: "triggers", preview: "../assets/rooms/room-00d7.preview.json")

Room0D8TriggerPayload:
  ; Pure Land room ($00D8), triggers.
  includeAsset("../assets/rooms/room-00d8.json", "som.room", section: "triggers", preview: "../assets/rooms/room-00d8.preview.json")

Room0D9TriggerPayload:
  ; Pure Land room ($00D9), triggers.
  includeAsset("../assets/rooms/room-00d9.json", "som.room", section: "triggers", preview: "../assets/rooms/room-00d9.preview.json")

Room0DATriggerPayload:
  ; Pure Land room ($00DA), triggers.
  includeAsset("../assets/rooms/room-00da.json", "som.room", section: "triggers", preview: "../assets/rooms/room-00da.preview.json")

Room0DBTriggerPayload:
  ; Pure Land room ($00DB), triggers.
  includeAsset("../assets/rooms/room-00db.json", "som.room", section: "triggers", preview: "../assets/rooms/room-00db.preview.json")

Room0DCTriggerPayload:
  ; Pure Land room ($00DC), triggers.
  includeAsset("../assets/rooms/room-00dc.json", "som.room", section: "triggers", preview: "../assets/rooms/room-00dc.preview.json")

Room0DDTrigger00:
  ; Room $00DD trigger words.
  includeAsset("../assets/rooms/room-00dd.json", "som.room", section: "triggers", preview: "../assets/rooms/room-00dd.preview.json")

Room0DETriggerPayload:
  ; boss-snake: scene research route, room 00DE ($00DE): triggers.
  includeAsset("../assets/rooms/room-00de.json", "som.room", section: "triggers", preview: "../assets/rooms/room-00de.preview.json")

Room0DFTriggerPayload:
  ; matango-cave-entry: scene research route, room 00DF ($00DF): triggers.
  includeAsset("../assets/rooms/room-00df.json", "som.room", section: "triggers", preview: "../assets/rooms/room-00df.preview.json")

Room0E0TriggerPayload:
  ; matango-cave-entry: scene research route, room 00E0 ($00E0): triggers.
  includeAsset("../assets/rooms/room-00e0.json", "som.room", section: "triggers", preview: "../assets/rooms/room-00e0.preview.json")

Room0E1TriggerPayload:
  ; Pure Land room ($00E1), triggers.
  includeAsset("../assets/rooms/room-00e1.json", "som.room", section: "triggers", preview: "../assets/rooms/room-00e1.preview.json")

Room0E2TriggerPayload:
  ; Thunder Gigas arena ($00E2), triggers.
  includeAsset("../assets/rooms/room-00e2.json", "som.room", section: "triggers", preview: "../assets/rooms/room-00e2.preview.json")

Room0E3TriggerPayload:
  ; Pure Land room ($00E3), triggers.
  includeAsset("../assets/rooms/room-00e3.json", "som.room", section: "triggers", preview: "../assets/rooms/room-00e3.preview.json")

Room0E4TriggerPayload:
  ; inn to iceland route, room 00E4 ($00E4): triggers.
  includeAsset("../assets/rooms/room-00e4.json", "som.room", section: "triggers", preview: "../assets/rooms/room-00e4.preview.json")

Room0E5TriggerPayload:
  ; Pure Land forest approach to Blue Dragon triggers.
  includeAsset("../assets/rooms/room-00e5.json", "som.room", section: "triggers", preview: "../assets/rooms/room-00e5.preview.json")

Room0E6TriggerPayload:
  ; Snow Dragon arena ($00E6), triggers.
  includeAsset("../assets/rooms/room-00e6.json", "som.room", section: "triggers", preview: "../assets/rooms/room-00e6.preview.json")

Room0E7TriggerPayload:
  ; Red Dragon arena ($00E7), triggers.
  includeAsset("../assets/rooms/room-00e7.json", "som.room", section: "triggers", preview: "../assets/rooms/room-00e7.preview.json")

Room0E8TriggerPayload:
  ; Blue Dragon arena triggers.
  includeAsset("../assets/rooms/room-00e8.json", "som.room", section: "triggers", preview: "../assets/rooms/room-00e8.preview.json")

Room0E9TriggerPayload:
  ; Pure Land western gate and save point ($00E9), triggers.
  includeAsset("../assets/rooms/room-00e9.json", "som.room", section: "triggers", preview: "../assets/rooms/room-00e9.preview.json")

Room0EATriggerPayload:
  ; Pure Land gate and save point ($00EA), triggers.
  includeAsset("../assets/rooms/room-00ea.json", "som.room", section: "triggers", preview: "../assets/rooms/room-00ea.preview.json")

Room0EBTriggerPayload:
  ; Pure Land stone gate before the Mana Tree triggers.
  includeAsset("../assets/rooms/room-00eb.json", "som.room", section: "triggers", preview: "../assets/rooms/room-00eb.preview.json")

Room0ECTriggerPayload:
  ; Mech Rider III arena trigger list.
  includeAsset("../assets/rooms/room-00ed.json", "som.room", section: "triggers", preview: "../assets/rooms/room-00ed.preview.json")

Room0EETriggerPayload:
  ; fire-palace-3 route, room 00F0 ($00F0): triggers.
  includeAsset("../assets/rooms/room-00f0.json", "som.room", section: "triggers", preview: "../assets/rooms/room-00f0.preview.json")

Room0F1TriggerPayload:
  ; Mana Fortress Buffy arena triggers.
  includeAsset("../assets/rooms/room-00f4.json", "som.room", section: "triggers", preview: "../assets/rooms/room-00f4.preview.json")

Room0F5TriggerPayload:
  ; Finale room ($00F5): triggers.
  includeAsset("../assets/rooms/room-00f5.json", "som.room", section: "triggers", preview: "../assets/rooms/room-00f5.preview.json")

Room0F6TriggerPayload:
  ; Finale room ($00F6): triggers.
  includeAsset("../assets/rooms/room-00f6.json", "som.room", section: "triggers", preview: "../assets/rooms/room-00f6.preview.json")

Room0F8TriggerPayload:
  ; Mana Fortress first interior floor triggers.
  includeAsset("../assets/rooms/room-00f8.json", "som.room", section: "triggers", preview: "../assets/rooms/room-00f8.preview.json")

Room0F9TriggerPayload:
  ; Mana Fortress second interior floor triggers.
  includeAsset("../assets/rooms/room-00f9.json", "som.room", section: "triggers", preview: "../assets/rooms/room-00f9.preview.json")

Room0FATriggerPayload:
  ; Mana Fortress third interior floor triggers.
  includeAsset("../assets/rooms/room-00fa.json", "som.room", section: "triggers", preview: "../assets/rooms/room-00fa.preview.json")

Room0FBTriggerPayload:
  ; Finale room ($00FB): triggers.
  includeAsset("../assets/rooms/room-00fb.json", "som.room", section: "triggers", preview: "../assets/rooms/room-00fb.preview.json")

Room0FDTriggerPayload:
  ; Mana Fortress exterior landing trigger list.
  includeAsset("../assets/rooms/room-00ff.json", "som.room", section: "triggers", preview: "../assets/rooms/room-00ff.preview.json")

Room100TriggerPayload:
  ; Opening bridge and waterfall ($0100): triggers.
  includeAsset("../assets/rooms/room-0100.json", "som.room", section: "triggers", preview: "../assets/rooms/room-0100.preview.json")

Room101TriggerPayload:
  ; Potos Elder house ($0102): triggers.
  includeAsset("../assets/rooms/room-0102.json", "som.room", section: "triggers", preview: "../assets/rooms/room-0102.preview.json")

RoomTriggers0103Potos:
  ; Potos inn ($0103): triggers.
  includeAsset("../assets/rooms/room-0103.json", "som.room", section: "triggers", preview: "../assets/rooms/room-0103.preview.json")

Room104TriggerPayload:
  ; Pandora shared house and shop interiors ($0105): triggers.
  includeAsset("../assets/rooms/room-0105.json", "som.room", section: "triggers", preview: "../assets/rooms/room-0105.preview.json")

Room106TriggerPayload:
  ; Pandora inn ($0106): triggers.
  includeAsset("../assets/rooms/room-0106.json", "som.room", section: "triggers", preview: "../assets/rooms/room-0106.preview.json")

Room107TriggerPayload:
  ; Girl's house ($0107): triggers.
  includeAsset("../assets/rooms/room-0107.json", "som.room", section: "triggers", preview: "../assets/rooms/room-0107.preview.json")

Room108TriggerPayload:
  ; Pandora castle entrance hall ($0108): triggers.
  includeAsset("../assets/rooms/room-0108.json", "som.room", section: "triggers", preview: "../assets/rooms/room-0108.preview.json")

Room109TriggerPayload:
  ; Pandora castle corridors ($0109): triggers.
  includeAsset("../assets/rooms/room-0109.json", "som.room", section: "triggers", preview: "../assets/rooms/room-0109.preview.json")

Room10ATriggerPayload:
  ; Pandora castle noble quarters ($010A): triggers.
  includeAsset("../assets/rooms/room-010a.json", "som.room", section: "triggers", preview: "../assets/rooms/room-010a.preview.json")

Room10BTriggerPayload:
  ; Pandora castle side chamber ($010B): triggers.
  includeAsset("../assets/rooms/room-010b.json", "som.room", section: "triggers", preview: "../assets/rooms/room-010b.preview.json")

Room10CTriggerPayload:
  ; Pandora castle treasury ($010C): triggers.
  includeAsset("../assets/rooms/room-010c.json", "som.room", section: "triggers", preview: "../assets/rooms/room-010c.preview.json")

Room10DTriggerPayload:
  ; Gnome dungeon - lava room ($010D): triggers.
  includeAsset("../assets/rooms/room-010d.json", "som.room", section: "triggers", preview: "../assets/rooms/room-010d.preview.json")

Room10ETriggerPayload:
  ; desert-2 capture review route, room 010E ($010E): triggers.
  includeAsset("../assets/rooms/room-010e.json", "som.room", section: "triggers", preview: "../assets/rooms/room-010e.preview.json")

Room10FTriggerPayload:
  ; desert-2 capture review route, room 010F ($010F): triggers.
  includeAsset("../assets/rooms/room-010f.json", "som.room", section: "triggers", preview: "../assets/rooms/room-010f.preview.json")

Room111TriggerPayload:
  ; Wind Palace altar and Grandpa ($0111): triggers.
  includeAsset("../assets/rooms/room-0111.json", "som.room", section: "triggers", preview: "../assets/rooms/room-0111.preview.json")

Room112TriggerPayload:
  ; boss-snake: scene research route, room 0112 ($0112): triggers.
  includeAsset("../assets/rooms/room-0112.json", "som.room", section: "triggers", preview: "../assets/rooms/room-0112.preview.json")

Room113TriggerPayload:
  ; Undine cave - Iffish room ($0113): triggers.
  includeAsset("../assets/rooms/room-0113.json", "som.room", section: "triggers", preview: "../assets/rooms/room-0113.preview.json")

Room114TriggerPayload:
  ; Earth Seed and Gnome chamber ($0114): triggers.
  includeAsset("../assets/rooms/room-0114.json", "som.room", section: "triggers", preview: "../assets/rooms/room-0114.preview.json")

Room115Trigger00:
  ; Room $0115 trigger words.
  includeAsset("../assets/rooms/room-0115.json", "som.room", section: "triggers", preview: "../assets/rooms/room-0115.preview.json")

Room116TriggerPayload:
  ; Undine chamber ($0116): triggers.
  includeAsset("../assets/rooms/room-0116.json", "som.room", section: "triggers", preview: "../assets/rooms/room-0116.preview.json")

Room117TriggerPayload:
  ; Neko's shop interior ($0117): triggers.
  includeAsset("../assets/rooms/room-0117.json", "som.room", section: "triggers", preview: "../assets/rooms/room-0117.preview.json")

Room118Trigger00:
  ; Room $0118 trigger words.
  includeAsset("../assets/rooms/room-0118.json", "som.room", section: "triggers", preview: "../assets/rooms/room-0118.preview.json")

Room119Trigger00:
  ; Room $0119 trigger words.
  includeAsset("../assets/rooms/room-0119.json", "som.room", section: "triggers", preview: "../assets/rooms/room-0119.preview.json")

Room11ATriggerPayload:
  ; matango-cave-entry: scene research route, room 011A ($011A): triggers.
  includeAsset("../assets/rooms/room-011a.json", "som.room", section: "triggers", preview: "../assets/rooms/room-011a.preview.json")

Room11BTriggerPayload:
  ; Pandora King's room ($011B): triggers.
  includeAsset("../assets/rooms/room-011b.json", "som.room", section: "triggers", preview: "../assets/rooms/room-011b.preview.json")

Room11CTriggerPayload:
  ; Sleeping goblins cave ($011C): triggers.
  includeAsset("../assets/rooms/room-011c.json", "som.room", section: "triggers", preview: "../assets/rooms/room-011c.preview.json")

Room11DTriggerPayload:
  ; Gaia Navel chest and switch ($011D): triggers.
  includeAsset("../assets/rooms/room-011d.json", "som.room", section: "triggers", preview: "../assets/rooms/room-011d.preview.json")

Room11ETriggerPayload:
  ; Gaia Navel bomb chest and switch ($011E): triggers.
  includeAsset("../assets/rooms/room-011e.json", "som.room", section: "triggers", preview: "../assets/rooms/room-011e.preview.json")

Room11FTriggerPayload:
  ; Dwarf village ($011F): triggers.
  includeAsset("../assets/rooms/room-011f.json", "som.room", section: "triggers", preview: "../assets/rooms/room-011f.preview.json")

Room120TriggerPayload:
  ; Watts shortcut staircase ($0120): triggers.
  includeAsset("../assets/rooms/room-0120.json", "som.room", section: "triggers", preview: "../assets/rooms/room-0120.preview.json")

Room121TriggerPayload:
  ; Magic Rope cave ($0121): triggers.
  includeAsset("../assets/rooms/room-0121.json", "som.room", section: "triggers", preview: "../assets/rooms/room-0121.preview.json")

Room122TriggerPayload:
  ; Gnome dungeon - entrance orb room ($0123): triggers.
  includeAsset("../assets/rooms/room-0123.json", "som.room", section: "triggers", preview: "../assets/rooms/room-0123.preview.json")

Room124TriggerPayload:
  ; Dwarf inn ($0124): triggers.
  includeAsset("../assets/rooms/room-0124.json", "som.room", section: "triggers", preview: "../assets/rooms/room-0124.preview.json")

Room125TriggerPayload:
  ; Dwarf shop ($0125): triggers.
  includeAsset("../assets/rooms/room-0125.json", "som.room", section: "triggers", preview: "../assets/rooms/room-0125.preview.json")

Room126TriggerPayload:
  ; Watts forge ($0126): triggers.
  includeAsset("../assets/rooms/room-0126.json", "som.room", section: "triggers", preview: "../assets/rooms/room-0126.preview.json")

Room127TriggerPayload:
  ; Sprite show entrance ($0127): triggers.
  includeAsset("../assets/rooms/room-0127.json", "som.room", section: "triggers", preview: "../assets/rooms/room-0127.preview.json")

Room128TriggerPayload:
  ; Sprite show back room ($0128): triggers.
  includeAsset("../assets/rooms/room-0128.json", "som.room", section: "triggers", preview: "../assets/rooms/room-0128.preview.json")

Room129TriggerPayload:
  ; Sprite showroom ($0129): triggers.
  includeAsset("../assets/rooms/room-0129.json", "som.room", section: "triggers", preview: "../assets/rooms/room-0129.preview.json")

Room12ATriggerPayload:
  ; inn to iceland route, room 012A ($012A): triggers.
  includeAsset("../assets/rooms/room-012a.json", "som.room", section: "triggers", preview: "../assets/rooms/room-012a.preview.json")

; Room ID selects bank-$C8 layer markers and five-byte conditional placements. Equal offsets share a start.
dataStructs RoomMapPieceDirectory: BankPointer count 512 firstindex 0
  [0] = { offset = (RoomPieceLayerMarkerC85402 & $FFFF) }
  [1] = { offset = (RoomPieceLayerMarkerC8540E & $FFFF) }
  [2] = { offset = (RoomPieceLayerMarkerC8541A & $FFFF) }
  [3] = { offset = (RoomPieceLayerMarkerC85426 & $FFFF) }
  [4] = { offset = (RoomPieceLayerMarkerC85426 & $FFFF) }
  [5] = { offset = (RoomPieceLayerMarkerC85432 & $FFFF) }
  [6] = { offset = (RoomPieceLayerMarkerC8543E & $FFFF) }
  [7] = { offset = (RoomPieceLayerMarkerC8543E & $FFFF) }
  [8] = { offset = (Room008ConditionalPiecePayload & $FFFF) }
  [9] = { offset = (Room00ELayerMarker00 & $FFFF) }
  [10] = { offset = (Room00ELayerMarker00 & $FFFF) }
  [11] = { offset = (Room00ELayerMarker00 & $FFFF) }
  [12] = { offset = (Room00ELayerMarker00 & $FFFF) }
  [13] = { offset = (Room00ELayerMarker00 & $FFFF) }
  [14] = { offset = (Room00ELayerMarker00 & $FFFF) }
  [15] = { offset = (Room000FLayer1Marker.marker & $FFFF) }
  [16] = { offset = (Room010ConditionalPiecePayload & $FFFF) }
  [17] = { offset = (Room011ConditionalPiecePayload & $FFFF) }
  [18] = { offset = (Room012ConditionalPiecePayload & $FFFF) }
  [19] = { offset = (Room013ConditionalPiecePayload & $FFFF) }
  [20] = { offset = (Room014ConditionalPiecePayload & $FFFF) }
  [21] = { offset = (Room015ConditionalPiecePayload & $FFFF) }
  [22] = { offset = (Room016ConditionalPiecePayload & $FFFF) }
  [23] = { offset = (Room017ConditionalPiecePayload & $FFFF) }
  [24] = { offset = (Room018ConditionalPiecePayload & $FFFF) }
  [25] = { offset = (Room019ConditionalPiecePayload & $FFFF) }
  [26] = { offset = (Room01AConditionalPiecePayload & $FFFF) }
  [27] = { offset = (Room01BConditionalPiecePayload & $FFFF) }
  [28] = { offset = (Room01CConditionalPiecePayload & $FFFF) }
  [29] = { offset = (Room01DConditionalPiecePayload & $FFFF) }
  [30] = { offset = (Room01EConditionalPiecePayload & $FFFF) }
  [31] = { offset = (Room01FConditionalPiecePayload & $FFFF) }
  [32] = { offset = (Room020ConditionalPiecePayload & $FFFF) }
  [33] = { offset = (Room021ConditionalPiecePayload & $FFFF) }
  [34] = { offset = (Room022ConditionalPiecePayload & $FFFF) }
  [35] = { offset = (Room023ConditionalPiecePayload & $FFFF) }
  [36] = { offset = (Room024ConditionalPiecePayload & $FFFF) }
  [37] = { offset = (Room025ConditionalPiecePayload & $FFFF) }
  [38] = { offset = (Room026LayerMarker00 & $FFFF) }
  [39] = { offset = (Room027ConditionalPiecePayload & $FFFF) }
  [40] = { offset = (Room028ConditionalPiecePayload & $FFFF) }
  [41] = { offset = (Room029ConditionalPiecePayload & $FFFF) }
  [42] = { offset = (Room02AConditionalPiecePayload & $FFFF) }
  [43] = { offset = (Room02BLayerMarker00 & $FFFF) }
  [44] = { offset = (Room02CLayerMarker00 & $FFFF) }
  [45] = { offset = (Room02DLayerMarker00 & $FFFF) }
  [46] = { offset = (Room02ELayerMarker00 & $FFFF) }
  [47] = { offset = (Room02FConditionalPiecePayload & $FFFF) }
  [48] = { offset = (Room030ConditionalPiecePayload & $FFFF) }
  [49] = { offset = (Room031ConditionalPiecePayload & $FFFF) }
  [50] = { offset = (Room033ConditionalPiecePayload & $FFFF) }
  [51] = { offset = (Room033ConditionalPiecePayload & $FFFF) }
  [52] = { offset = (Room034ConditionalPiecePayload & $FFFF) }
  [53] = { offset = (Room035ConditionalPiecePayload & $FFFF) }
  [54] = { offset = (Room036ConditionalPiecePayload & $FFFF) }
  [55] = { offset = (Room037ConditionalPiecePayload & $FFFF) }
  [56] = { offset = (Room038ConditionalPiecePayload & $FFFF) }
  [57] = { offset = (Room039ConditionalPiecePayload & $FFFF) }
  [58] = { offset = (Room03AConditionalPiecePayload & $FFFF) }
  [59] = { offset = (Room03BConditionalPiecePayload & $FFFF) }
  [60] = { offset = (Room03CConditionalPiecePayload & $FFFF) }
  [61] = { offset = (Room03DConditionalPiecePayload & $FFFF) }
  [62] = { offset = (Room03EConditionalPiecePayload & $FFFF) }
  [63] = { offset = (Room03FConditionalPiecePayload & $FFFF) }
  [64] = { offset = (Room040ConditionalPiecePayload & $FFFF) }
  [65] = { offset = (Room041ConditionalPiecePayload & $FFFF) }
  [66] = { offset = (Room042ConditionalPiecePayload & $FFFF) }
  [67] = { offset = (Room043ConditionalPiecePayload & $FFFF) }
  [68] = { offset = (Room044ConditionalPiecePayload & $FFFF) }
  [69] = { offset = (Room045ConditionalPiecePayload & $FFFF) }
  [70] = { offset = (Room046ConditionalPiecePayload & $FFFF) }
  [71] = { offset = (Room047LayerMarker00 & $FFFF) }
  [72] = { offset = (Room048ConditionalPiecePayload & $FFFF) }
  [73] = { offset = (Room049ConditionalPiecePayload & $FFFF) }
  [74] = { offset = (Room04BConditionalPiecePayload & $FFFF) }
  [75] = { offset = (Room04BConditionalPiecePayload & $FFFF) }
  [76] = { offset = (Room04CConditionalPiecePayload & $FFFF) }
  [77] = { offset = (Room04DConditionalPiecePayload & $FFFF) }
  [78] = { offset = (Room04EConditionalPiecePayload & $FFFF) }
  [79] = { offset = (Room04FConditionalPiecePayload & $FFFF) }
  [80] = { offset = (Room050ConditionalPiecePayload & $FFFF) }
  [81] = { offset = (Room051ConditionalPiecePayload & $FFFF) }
  [82] = { offset = (Room052ConditionalPiecePayload & $FFFF) }
  [83] = { offset = (Room053ConditionalPiecePayload & $FFFF) }
  [84] = { offset = (Room054ConditionalPiecePayload & $FFFF) }
  [85] = { offset = (Room055ConditionalPiecePayload & $FFFF) }
  [86] = { offset = (Room056ConditionalPiecePayload & $FFFF) }
  [87] = { offset = (Room057ConditionalPiecePayload & $FFFF) }
  [88] = { offset = (Room058ConditionalPiecePayload & $FFFF) }
  [89] = { offset = (Room059ConditionalPiecePayload & $FFFF) }
  [90] = { offset = (Room05AConditionalPiecePayload & $FFFF) }
  [91] = { offset = (Room05BConditionalPiecePayload & $FFFF) }
  [92] = { offset = (Room05CConditionalPiecePayload & $FFFF) }
  [93] = { offset = (Room05DConditionalPiecePayload & $FFFF) }
  [94] = { offset = (Room05EConditionalPiecePayload & $FFFF) }
  [95] = { offset = (Room05FConditionalPiecePayload & $FFFF) }
  [96] = { offset = (Room060ConditionalPiecePayload & $FFFF) }
  [97] = { offset = (Room061ConditionalPiecePayload & $FFFF) }
  [98] = { offset = (Room062ConditionalPiecePayload & $FFFF) }
  [99] = { offset = (Room063ConditionalPiecePayload & $FFFF) }
  [100] = { offset = (Room064ConditionalPiecePayload & $FFFF) }
  [101] = { offset = (Room065ConditionalPiecePayload & $FFFF) }
  [102] = { offset = (Room066ConditionalPiecePayload & $FFFF) }
  [103] = { offset = (Room067ConditionalPiecePayload & $FFFF) }
  [104] = { offset = (Room068ConditionalPiecePayload & $FFFF) }
  [105] = { offset = (Room069ConditionalPiecePayload & $FFFF) }
  [106] = { offset = (Room06AConditionalPiecePayload & $FFFF) }
  [107] = { offset = (Room06BConditionalPiecePayload & $FFFF) }
  [108] = { offset = (Room06CConditionalPiecePayload & $FFFF) }
  [109] = { offset = (Room06DLayerMarker00 & $FFFF) }
  [110] = { offset = (Room06EConditionalPiecePayload & $FFFF) }
  [111] = { offset = (Room06FConditionalPiecePayload & $FFFF) }
  [112] = { offset = (Room070ConditionalPiecePayload & $FFFF) }
  [113] = { offset = (Room071ConditionalPiecePayload & $FFFF) }
  [114] = { offset = (Room072ConditionalPiecePayload & $FFFF) }
  [115] = { offset = (Room073ConditionalPiecePayload & $FFFF) }
  [116] = { offset = (Room074ConditionalPiecePayload & $FFFF) }
  [117] = { offset = (Room075ConditionalPiecePayload & $FFFF) }
  [118] = { offset = (Room076ConditionalPiecePayload & $FFFF) }
  [119] = { offset = (Room077ConditionalPiecePayload & $FFFF) }
  [120] = { offset = (Room078ConditionalPiecePayload & $FFFF) }
  [121] = { offset = (Room079ConditionalPiecePayload & $FFFF) }
  [122] = { offset = (Room07AConditionalPiecePayload & $FFFF) }
  [123] = { offset = (Room07BConditionalPiecePayload & $FFFF) }
  [124] = { offset = (Room07CConditionalPiecePayload & $FFFF) }
  [125] = { offset = (Room07DConditionalPiecePayload & $FFFF) }
  [126] = { offset = (Room07EConditionalPiecePayload & $FFFF) }
  [127] = { offset = (Room07FConditionalPiecePayload & $FFFF) }
  [128] = { offset = (Room080ConditionalPiecePayload & $FFFF) }
  [129] = { offset = (Room081ConditionalPiecePayload & $FFFF) }
  [130] = { offset = (Room082ConditionalPiecePayload & $FFFF) }
  [131] = { offset = (Room083ConditionalPiecePayload & $FFFF) }
  [132] = { offset = (Room084ConditionalPiecePayload & $FFFF) }
  [133] = { offset = (Room085ConditionalPiecePayload & $FFFF) }
  [134] = { offset = (Room086ConditionalPiecePayload & $FFFF) }
  [135] = { offset = (Room087MapPieces & $FFFF) }
  [136] = { offset = (Room088ConditionalPiecePayload & $FFFF) }
  [137] = { offset = (Room089ConditionalPiecePayload & $FFFF) }
  [138] = { offset = (Room08AConditionalPiecePayload & $FFFF) }
  [139] = { offset = (Room08BConditionalPiecePayload & $FFFF) }
  [140] = { offset = (Room08CConditionalPiecePayload & $FFFF) }
  [141] = { offset = (Room08EConditionalPiecePayload & $FFFF) }
  [142] = { offset = (Room08EConditionalPiecePayload & $FFFF) }
  [143] = { offset = (Room08FConditionalPiecePayload & $FFFF) }
  [144] = { offset = (Room090ConditionalPiecePayload & $FFFF) }
  [145] = { offset = (Room091ConditionalPiecePayload & $FFFF) }
  [146] = { offset = (Room092ConditionalPiecePayload & $FFFF) }
  [147] = { offset = (Room093ConditionalPiecePayload & $FFFF) }
  [148] = { offset = (Room094ConditionalPiecePayload & $FFFF) }
  [149] = { offset = (Room095ConditionalPiecePayload & $FFFF) }
  [150] = { offset = (Room096ConditionalPiecePayload & $FFFF) }
  [151] = { offset = (Room097ConditionalPiecePayload & $FFFF) }
  [152] = { offset = (Room098ConditionalPiecePayload & $FFFF) }
  [153] = { offset = (Room099ConditionalPiecePayload & $FFFF) }
  [154] = { offset = (Room09BConditionalPiecePayload & $FFFF) }
  [155] = { offset = (Room09BConditionalPiecePayload & $FFFF) }
  [156] = { offset = (Room09CConditionalPiecePayload & $FFFF) }
  [157] = { offset = (Room09DConditionalPiecePayload & $FFFF) }
  [158] = { offset = (Room09EConditionalPiecePayload & $FFFF) }
  [159] = { offset = (Room09FConditionalPiecePayload & $FFFF) }
  [160] = { offset = (Room0A0ConditionalPiecePayload & $FFFF) }
  [161] = { offset = (Room0A1ConditionalPiecePayload & $FFFF) }
  [162] = { offset = (Room0A2ConditionalPiecePayload & $FFFF) }
  [163] = { offset = (Room0A3ConditionalPiecePayload & $FFFF) }
  [164] = { offset = (Room0A4ConditionalPiecePayload & $FFFF) }
  [165] = { offset = (Room0A5ConditionalPiecePayload & $FFFF) }
  [166] = { offset = (Room0A6ConditionalPiecePayload & $FFFF) }
  [167] = { offset = (Room0A7ConditionalPiecePayload & $FFFF) }
  [168] = { offset = (Room0A8ConditionalPiecePayload & $FFFF) }
  [169] = { offset = (Room0AAConditionalPiecePayload & $FFFF) }
  [170] = { offset = (Room0AAConditionalPiecePayload & $FFFF) }
  [171] = { offset = (Room0ABConditionalPiecePayload & $FFFF) }
  [172] = { offset = (Room0B0ConditionalPiecePayload & $FFFF) }
  [173] = { offset = (Room0B0ConditionalPiecePayload & $FFFF) }
  [174] = { offset = (Room0B0ConditionalPiecePayload & $FFFF) }
  [175] = { offset = (Room0B0ConditionalPiecePayload & $FFFF) }
  [176] = { offset = (Room0B0ConditionalPiecePayload & $FFFF) }
  [177] = { offset = (Room0B1ConditionalPiecePayload & $FFFF) }
  [178] = { offset = (Room0B2ConditionalPiecePayload & $FFFF) }
  [179] = { offset = (Room0B3ConditionalPiecePayload & $FFFF) }
  [180] = { offset = (Room0B4ConditionalPiecePayload & $FFFF) }
  [181] = { offset = (Room0C2ConditionalPiecePayload & $FFFF) }
  [182] = { offset = (Room0C2ConditionalPiecePayload & $FFFF) }
  [183] = { offset = (Room0C2ConditionalPiecePayload & $FFFF) }
  [184] = { offset = (Room0C2ConditionalPiecePayload & $FFFF) }
  [185] = { offset = (Room0C2ConditionalPiecePayload & $FFFF) }
  [186] = { offset = (Room0C2ConditionalPiecePayload & $FFFF) }
  [187] = { offset = (Room0C2ConditionalPiecePayload & $FFFF) }
  [188] = { offset = (Room0C2ConditionalPiecePayload & $FFFF) }
  [189] = { offset = (Room0C2ConditionalPiecePayload & $FFFF) }
  [190] = { offset = (Room0C2ConditionalPiecePayload & $FFFF) }
  [191] = { offset = (Room0C2ConditionalPiecePayload & $FFFF) }
  [192] = { offset = (Room0C2ConditionalPiecePayload & $FFFF) }
  [193] = { offset = (Room0C2ConditionalPiecePayload & $FFFF) }
  [194] = { offset = (Room0C2ConditionalPiecePayload & $FFFF) }
  [195] = { offset = (Room0C3ConditionalPiecePayload & $FFFF) }
  [196] = { offset = (Room0C4ConditionalPiecePayload & $FFFF) }
  [197] = { offset = (Room0C5ConditionalPiecePayload & $FFFF) }
  [198] = { offset = (Room0C6ConditionalPiecePayload & $FFFF) }
  [199] = { offset = (Room0C7ConditionalPiecePayload & $FFFF) }
  [200] = { offset = (Room0C8ConditionalPiecePayload & $FFFF) }
  [201] = { offset = (Room0C9ConditionalPiecePayload & $FFFF) }
  [202] = { offset = (Room0CAConditionalPiecePayload & $FFFF) }
  [203] = { offset = (Room0CBConditionalPiecePayload & $FFFF) }
  [204] = { offset = (Room0CCConditionalPiecePayload & $FFFF) }
  [205] = { offset = (Room0CDConditionalPiecePayload & $FFFF) }
  [206] = { offset = (Room0CEConditionalPiecePayload & $FFFF) }
  [207] = { offset = (Room0CFConditionalPiecePayload & $FFFF) }
  [208] = { offset = (Room0D0ConditionalPiecePayload & $FFFF) }
  [209] = { offset = (Room0D1ConditionalPiecePayload & $FFFF) }
  [210] = { offset = (Room0D2LayerMarker00 & $FFFF) }
  [211] = { offset = (Room0D3ConditionalPiecePayload & $FFFF) }
  [212] = { offset = (Room0D4ConditionalPiecePayload & $FFFF) }
  [213] = { offset = (Room0D5ConditionalPiecePayload & $FFFF) }
  [214] = { offset = (Room0D6ConditionalPiecePayload & $FFFF) }
  [215] = { offset = (Room0D7ConditionalPiecePayload & $FFFF) }
  [216] = { offset = (Room0D8ConditionalPiecePayload & $FFFF) }
  [217] = { offset = (Room0D9ConditionalPiecePayload & $FFFF) }
  [218] = { offset = (Room0DAConditionalPiecePayload & $FFFF) }
  [219] = { offset = (Room0DBConditionalPiecePayload & $FFFF) }
  [220] = { offset = (Room0DCConditionalPiecePayload & $FFFF) }
  [221] = { offset = (Room0DDLayerMarker00 & $FFFF) }
  [222] = { offset = (Room0DEConditionalPiecePayload & $FFFF) }
  [223] = { offset = (Room0DFConditionalPiecePayload & $FFFF) }
  [224] = { offset = (Room0E0ConditionalPiecePayload & $FFFF) }
  [225] = { offset = (Room0E1ConditionalPiecePayload & $FFFF) }
  [226] = { offset = (Room0E2ConditionalPiecePayload & $FFFF) }
  [227] = { offset = (Room0E3ConditionalPiecePayload & $FFFF) }
  [228] = { offset = (Room0E4ConditionalPiecePayload & $FFFF) }
  [229] = { offset = (Room0E5ConditionalPiecePayload & $FFFF) }
  [230] = { offset = (Room0E6ConditionalPiecePayload & $FFFF) }
  [231] = { offset = (Room0E7ConditionalPiecePayload & $FFFF) }
  [232] = { offset = (Room0E8ConditionalPiecePayload & $FFFF) }
  [233] = { offset = (Room0E9ConditionalPiecePayload & $FFFF) }
  [234] = { offset = (Room0EAConditionalPiecePayload & $FFFF) }
  [235] = { offset = (Room0EBConditionalPiecePayload & $FFFF) }
  [236] = { offset = (Room0ECConditionalPiecePayload & $FFFF) }
  [237] = { offset = (Room0EDConditionalPiecePayload & $FFFF) }
  [238] = { offset = (Room0EEConditionalPiecePayload & $FFFF) }
  [239] = { offset = (Room0F0ConditionalPiecePayload & $FFFF) }
  [240] = { offset = (Room0F0ConditionalPiecePayload & $FFFF) }
  [241] = { offset = (Room0F1ConditionalPiecePayload & $FFFF) }
  [242] = { offset = (StoredRoomConditionalPlacementCopyC86FAD & $FFFF) }
  [243] = { offset = (StoredRoomConditionalPlacementCopyC86FAD & $FFFF) }
  [244] = { offset = (Room0F4ConditionalPiecePayload & $FFFF) }
  [245] = { offset = (Room0F5ConditionalPiecePayload & $FFFF) }
  [246] = { offset = (Room0F6ConditionalPiecePayload & $FFFF) }
  [247] = { offset = (Room0F8ConditionalPiecePayload & $FFFF) }
  [248] = { offset = (Room0F8ConditionalPiecePayload & $FFFF) }
  [249] = { offset = (Room0F9ConditionalPiecePayload & $FFFF) }
  [250] = { offset = (Room0FAConditionalPiecePayload & $FFFF) }
  [251] = { offset = (Room0FBConditionalPiecePayload & $FFFF) }
  [252] = { offset = (Room0FDConditionalPiecePayload & $FFFF) }
  [253] = { offset = (Room0FDConditionalPiecePayload & $FFFF) }
  [254] = { offset = (Room0FFConditionalPiecePayload & $FFFF) }
  [255] = { offset = (Room0FFConditionalPiecePayload & $FFFF) }
  [256] = { offset = (Room100ConditionalPiecePayload & $FFFF) }
  [257] = { offset = (Room101ConditionalPiecePayload & $FFFF) }
  [258] = { offset = (Room102ConditionalPiecePayload & $FFFF) }
  [259] = { offset = (Room103ConditionalPiecePayload & $FFFF) }
  [260] = { offset = (Room104ConditionalPiecePayload & $FFFF) }
  [261] = { offset = (Room105ConditionalPiecePayload & $FFFF) }
  [262] = { offset = (Room106ConditionalPiecePayload & $FFFF) }
  [263] = { offset = (Room107ConditionalPiecePayload & $FFFF) }
  [264] = { offset = (Room108ConditionalPiecePayload & $FFFF) }
  [265] = { offset = (Room109ConditionalPiecePayload & $FFFF) }
  [266] = { offset = (Room10AConditionalPiecePayload & $FFFF) }
  [267] = { offset = (Room10BConditionalPiecePayload & $FFFF) }
  [268] = { offset = (Room10CConditionalPiecePayload & $FFFF) }
  [269] = { offset = (Room10DLayerMarker00 & $FFFF) }
  [270] = { offset = (Room10EConditionalPiecePayload & $FFFF) }
  [271] = { offset = (Room10FConditionalPiecePayload & $FFFF) }
  [272] = { offset = (Room111ConditionalPiecePayload & $FFFF) }
  [273] = { offset = (Room111ConditionalPiecePayload & $FFFF) }
  [274] = { offset = (Room112ConditionalPiecePayload & $FFFF) }
  [275] = { offset = (Room113LayerMarker00 & $FFFF) }
  [276] = { offset = (Room114LayerMarker00 & $FFFF) }
  [277] = { offset = (Room115LayerMarker00 & $FFFF) }
  [278] = { offset = (UndineRoom0116Layer1Marker.marker & $FFFF) }
  [279] = { offset = (Room117ConditionalPiecePayload & $FFFF) }
  [280] = { offset = (Room118LayerMarker00 & $FFFF) }
  [281] = { offset = (Room119LayerMarker00 & $FFFF) }
  [282] = { offset = (Room11AConditionalPiecePayload & $FFFF) }
  [283] = { offset = (Room11BConditionalPiecePayload & $FFFF) }
  [284] = { offset = (Room11CConditionalPiecePayload & $FFFF) }
  [285] = { offset = (Room11DConditionalPiecePayload & $FFFF) }
  [286] = { offset = (Room11EConditionalPiecePayload & $FFFF) }
  [287] = { offset = (Room11FConditionalPiecePayload & $FFFF) }
  [288] = { offset = (Room120ConditionalPiecePayload & $FFFF) }
  [289] = { offset = (Room121ConditionalPiecePayload & $FFFF) }
  [290] = { offset = (Room122ConditionalPiecePayload & $FFFF) }
  [291] = { offset = (Room123LayerMarker00 & $FFFF) }
  [292] = { offset = (Room124ConditionalPiecePayload & $FFFF) }
  [293] = { offset = (Room125ConditionalPiecePayload & $FFFF) }
  [294] = { offset = (Room126ConditionalPiecePayload & $FFFF) }
  [295] = { offset = (Room127ConditionalPiecePayload & $FFFF) }
  [296] = { offset = (Room128ConditionalPiecePayload & $FFFF) }
  [297] = { offset = (Room129ConditionalPiecePayload & $FFFF) }
  [298] = { offset = (Room12AConditionalPiecePayload & $FFFF) }
  [299] = { offset = (Room12BConditionalPiecePayload & $FFFF) }
  [300] = { offset = (Room12CConditionalPiecePayload & $FFFF) }
  [301] = { offset = (Room12DConditionalPiecePayload & $FFFF) }
  [302] = { offset = (Room12EConditionalPiecePayload & $FFFF) }
  [303] = { offset = (Room12FConditionalPiecePayload & $FFFF) }
  [304] = { offset = (Room130ConditionalPiecePayload & $FFFF) }
  [305] = { offset = (Room131ConditionalPiecePayload & $FFFF) }
  [306] = { offset = (Room132ConditionalPiecePayload & $FFFF) }
  [307] = { offset = (Room133ConditionalPiecePayload & $FFFF) }
  [308] = { offset = (Room134ConditionalPiecePayload & $FFFF) }
  [309] = { offset = (Room135ConditionalPiecePayload & $FFFF) }
  [310] = { offset = (Room136ConditionalPiecePayload & $FFFF) }
  [311] = { offset = (Room137ConditionalPiecePayload & $FFFF) }
  [312] = { offset = (Room138LayerMarker00 & $FFFF) }
  [313] = { offset = (Room139LayerMarker00 & $FFFF) }
  [314] = { offset = (Room13ALayerMarker00 & $FFFF) }
  [315] = { offset = (Room13BConditionalPiecePayload & $FFFF) }
  [316] = { offset = (Room13CConditionalPiecePayload & $FFFF) }
  [317] = { offset = (Room13DConditionalPiecePayload & $FFFF) }
  [318] = { offset = (Room13EConditionalPiecePayload & $FFFF) }
  [319] = { offset = (Room13FConditionalPiecePayload & $FFFF) }
  [320] = { offset = (Room140ConditionalPiecePayload & $FFFF) }
  [321] = { offset = (Room141ConditionalPiecePayload & $FFFF) }
  [322] = { offset = (Room142ConditionalPiecePayload & $FFFF) }
  [323] = { offset = (Room143ConditionalPiecePayload & $FFFF) }
  [324] = { offset = (Room144ConditionalPiecePayload & $FFFF) }
  [325] = { offset = (Room145ConditionalPiecePayload & $FFFF) }
  [326] = { offset = (Room146ConditionalPiecePayload & $FFFF) }
  [327] = { offset = (Room147ConditionalPiecePayload & $FFFF) }
  [328] = { offset = (Room148ConditionalPiecePayload & $FFFF) }
  [329] = { offset = (Room149ConditionalPiecePayload & $FFFF) }
  [330] = { offset = (Room14AConditionalPiecePayload & $FFFF) }
  [331] = { offset = (Room14BConditionalPiecePayload & $FFFF) }
  [332] = { offset = (Room14CConditionalPiecePayload & $FFFF) }
  [333] = { offset = (Room14DConditionalPiecePayload & $FFFF) }
  [334] = { offset = (Room14FConditionalPiecePayload & $FFFF) }
  [335] = { offset = (Room14FConditionalPiecePayload & $FFFF) }
  [336] = { offset = (Room150ConditionalPiecePayload & $FFFF) }
  [337] = { offset = (Room151ConditionalPiecePayload & $FFFF) }
  [338] = { offset = (Room152ConditionalPiecePayload & $FFFF) }
  [339] = { offset = (Room153ConditionalPiecePayload & $FFFF) }
  [340] = { offset = (Room154ConditionalPiecePayload & $FFFF) }
  [341] = { offset = (Room155ConditionalPiecePayload & $FFFF) }
  [342] = { offset = (Room156ConditionalPiecePayload & $FFFF) }
  [343] = { offset = (Room157ConditionalPiecePayload & $FFFF) }
  [344] = { offset = (Room158ConditionalPiecePayload & $FFFF) }
  [345] = { offset = (Room159ConditionalPiecePayload & $FFFF) }
  [346] = { offset = (Room15AConditionalPiecePayload & $FFFF) }
  [347] = { offset = (Room15BConditionalPiecePayload & $FFFF) }
  [348] = { offset = (Room15CConditionalPiecePayload & $FFFF) }
  [349] = { offset = (Room15DConditionalPiecePayload & $FFFF) }
  [350] = { offset = (Room15EConditionalPiecePayload & $FFFF) }
  [351] = { offset = (Room15FConditionalPiecePayload & $FFFF) }
  [352] = { offset = (Room160ConditionalPiecePayload & $FFFF) }
  [353] = { offset = (Room161ConditionalPiecePayload & $FFFF) }
  [354] = { offset = (Room162ConditionalPiecePayload & $FFFF) }
  [355] = { offset = (Room163ConditionalPiecePayload & $FFFF) }
  [356] = { offset = (Room164ConditionalPiecePayload & $FFFF) }
  [357] = { offset = (Room165ConditionalPiecePayload & $FFFF) }
  [358] = { offset = (Room166ConditionalPiecePayload & $FFFF) }
  [359] = { offset = (Room167ConditionalPiecePayload & $FFFF) }
  [360] = { offset = (Room168ConditionalPiecePayload & $FFFF) }
  [361] = { offset = (Room169ConditionalPiecePayload & $FFFF) }
  [362] = { offset = (Room16AConditionalPiecePayload & $FFFF) }
  [363] = { offset = (Room16BConditionalPiecePayload & $FFFF) }
  [364] = { offset = (Room16CConditionalPiecePayload & $FFFF) }
  [365] = { offset = (Room16DConditionalPiecePayload & $FFFF) }
  [366] = { offset = (Room16FConditionalPiecePayload & $FFFF) }
  [367] = { offset = (Room16FConditionalPiecePayload & $FFFF) }
  [368] = { offset = (Room170ConditionalPiecePayload & $FFFF) }
  [369] = { offset = (Room171ConditionalPiecePayload & $FFFF) }
  [370] = { offset = (Room172ConditionalPiecePayload & $FFFF) }
  [371] = { offset = (Room173ConditionalPiecePayload & $FFFF) }
  [372] = { offset = (Room174ConditionalPiecePayload & $FFFF) }
  [373] = { offset = (Room175ConditionalPiecePayload & $FFFF) }
  [374] = { offset = (Room176ConditionalPiecePayload & $FFFF) }
  [375] = { offset = (Room177ConditionalPiecePayload & $FFFF) }
  [376] = { offset = (Room178ConditionalPiecePayload & $FFFF) }
  [377] = { offset = (Room179ConditionalPiecePayload & $FFFF) }
  [378] = { offset = (Room17AConditionalPiecePayload & $FFFF) }
  [379] = { offset = (Room17BConditionalPiecePayload & $FFFF) }
  [380] = { offset = (Room17CConditionalPiecePayload & $FFFF) }
  [381] = { offset = (Room17DConditionalPiecePayload & $FFFF) }
  [382] = { offset = (Room17EConditionalPiecePayload & $FFFF) }
  [383] = { offset = (Room17FConditionalPiecePayload & $FFFF) }
  [384] = { offset = (Room180ConditionalPiecePayload & $FFFF) }
  [385] = { offset = (Room181ConditionalPiecePayload & $FFFF) }
  [386] = { offset = (Room182ConditionalPiecePayload & $FFFF) }
  [387] = { offset = (Room183ConditionalPiecePayload & $FFFF) }
  [388] = { offset = (Room184ConditionalPiecePayload & $FFFF) }
  [389] = { offset = (Room185ConditionalPiecePayload & $FFFF) }
  [390] = { offset = (Room186ConditionalPiecePayload & $FFFF) }
  [391] = { offset = (Room187ConditionalPiecePayload & $FFFF) }
  [392] = { offset = (Room189ConditionalPiecePayload & $FFFF) }
  [393] = { offset = (Room189ConditionalPiecePayload & $FFFF) }
  [394] = { offset = (Room18AConditionalPiecePayload & $FFFF) }
  [395] = { offset = (Room18BConditionalPiecePayload & $FFFF) }
  [396] = { offset = (Room18CConditionalPiecePayload & $FFFF) }
  [397] = { offset = (RoomPieceLayerMarkerC8828A & $FFFF) }
  [398] = { offset = (RoomPieceLayerMarkerC8828A & $FFFF) }
  [399] = { offset = (Room190ConditionalPiecePayload & $FFFF) }
  [400] = { offset = (Room190ConditionalPiecePayload & $FFFF) }
  [401] = { offset = (Room191ConditionalPiecePayload & $FFFF) }
  [402] = { offset = (Room192ConditionalPiecePayload & $FFFF) }
  [403] = { offset = (Room193ConditionalPiecePayload & $FFFF) }
  [404] = { offset = (Room194ConditionalPiecePayload & $FFFF) }
  [405] = { offset = (Room195ConditionalPiecePayload & $FFFF) }
  [406] = { offset = (Room196ConditionalPiecePayload & $FFFF) }
  [407] = { offset = (Room197ConditionalPiecePayload & $FFFF) }
  [408] = { offset = (Room198ConditionalPiecePayload & $FFFF) }
  [409] = { offset = (Room199ConditionalPiecePayload & $FFFF) }
  [410] = { offset = (Room19AConditionalPiecePayload & $FFFF) }
  [411] = { offset = (Room19CConditionalPiecePayload & $FFFF) }
  [412] = { offset = (Room19CConditionalPiecePayload & $FFFF) }
  [413] = { offset = (Room19DConditionalPiecePayload & $FFFF) }
  [414] = { offset = (Room19EConditionalPiecePayload & $FFFF) }
  [415] = { offset = (Room19FConditionalPiecePayload & $FFFF) }
  [416] = { offset = (Room1A0ConditionalPiecePayload & $FFFF) }
  [417] = { offset = (Room1A1ConditionalPiecePayload & $FFFF) }
  [418] = { offset = (Room1A2ConditionalPiecePayload & $FFFF) }
  [419] = { offset = (Room1A3ConditionalPiecePayload & $FFFF) }
  [420] = { offset = (Room1A4ConditionalPiecePayload & $FFFF) }
  [421] = { offset = (Room1A5ConditionalPiecePayload & $FFFF) }
  [422] = { offset = (Room1A6ConditionalPiecePayload & $FFFF) }
  [423] = { offset = (Room1A7ConditionalPiecePayload & $FFFF) }
  [424] = { offset = (Room1A8ConditionalPiecePayload & $FFFF) }
  [425] = { offset = (Room1A9ConditionalPiecePayload & $FFFF) }
  [426] = { offset = (Room1AAConditionalPiecePayload & $FFFF) }
  [427] = { offset = (Room1ACConditionalPiecePayload & $FFFF) }
  [428] = { offset = (Room1ACConditionalPiecePayload & $FFFF) }
  [429] = { offset = (Room1AEConditionalPiecePayload & $FFFF) }
  [430] = { offset = (Room1AEConditionalPiecePayload & $FFFF) }
  [431] = { offset = (Room1AFConditionalPiecePayload & $FFFF) }
  [432] = { offset = (Room1B0ConditionalPiecePayload & $FFFF) }
  [433] = { offset = (Room1B1ConditionalPiecePayload & $FFFF) }
  [434] = { offset = (Room1B2ConditionalPiecePayload & $FFFF) }
  [435] = { offset = (Room1B3ConditionalPiecePayload & $FFFF) }
  [436] = { offset = (Room1B4ConditionalPiecePayload & $FFFF) }
  [437] = { offset = (Room1BCLayerMarker00 & $FFFF) }
  [438] = { offset = (Room1BCLayerMarker00 & $FFFF) }
  [439] = { offset = (Room1BCLayerMarker00 & $FFFF) }
  [440] = { offset = (Room1BCLayerMarker00 & $FFFF) }
  [441] = { offset = (Room1BCLayerMarker00 & $FFFF) }
  [442] = { offset = (Room1BCLayerMarker00 & $FFFF) }
  [443] = { offset = (Room1BCLayerMarker00 & $FFFF) }
  [444] = { offset = (Room1BCLayerMarker00 & $FFFF) }
  [445] = { offset = (Room1BDLayerMarker00 & $FFFF) }
  [446] = { offset = (Room1BELayerMarker00 & $FFFF) }
  [447] = { offset = (Room1C0ConditionalPiecePayload & $FFFF) }
  [448] = { offset = (Room1C0ConditionalPiecePayload & $FFFF) }
  [449] = { offset = (Room1C1ConditionalPiecePayload & $FFFF) }
  [450] = { offset = (RoomPieceLayerMarkerC88874 & $FFFF) }
  [451] = { offset = (RoomPieceLayerMarkerC88874 & $FFFF) }
  [452] = { offset = (RoomPieceLayerMarkerC88874 & $FFFF) }
  [453] = { offset = (RoomPieceLayerMarkerC88874 & $FFFF) }
  [454] = { offset = (RoomPieceLayerMarkerC88874 & $FFFF) }
  [455] = { offset = (RoomPieceLayerMarkerC88874 & $FFFF) }
  [456] = { offset = (RoomPieceLayerMarkerC88874 & $FFFF) }
  [457] = { offset = (RoomPieceLayerMarkerC88874 & $FFFF) }
  [458] = { offset = (RoomPieceLayerMarkerC88874 & $FFFF) }
  [459] = { offset = (RoomPieceLayerMarkerC88874 & $FFFF) }
  [460] = { offset = (RoomPieceLayerMarkerC88874 & $FFFF) }
  [461] = { offset = (RoomPieceLayerMarkerC88874 & $FFFF) }
  [462] = { offset = (RoomPieceLayerMarkerC88874 & $FFFF) }
  [463] = { offset = (RoomPieceLayerMarkerC88874 & $FFFF) }
  [464] = { offset = (RoomPieceLayerMarkerC88874 & $FFFF) }
  [465] = { offset = (RoomPieceLayerMarkerC88874 & $FFFF) }
  [466] = { offset = (RoomPieceLayerMarkerC88874 & $FFFF) }
  [467] = { offset = (RoomPieceLayerMarkerC88874 & $FFFF) }
  [468] = { offset = (RoomPieceLayerMarkerC88874 & $FFFF) }
  [469] = { offset = (RoomPieceLayerMarkerC88874 & $FFFF) }
  [470] = { offset = (RoomPieceLayerMarkerC88874 & $FFFF) }
  [471] = { offset = (RoomPieceLayerMarkerC88874 & $FFFF) }
  [472] = { offset = (RoomPieceLayerMarkerC88874 & $FFFF) }
  [473] = { offset = (RoomPieceLayerMarkerC88874 & $FFFF) }
  [474] = { offset = (RoomPieceLayerMarkerC88874 & $FFFF) }
  [475] = { offset = (RoomPieceLayerMarkerC88874 & $FFFF) }
  [476] = { offset = (RoomPieceLayerMarkerC88874 & $FFFF) }
  [477] = { offset = (RoomPieceLayerMarkerC88874 & $FFFF) }
  [478] = { offset = (RoomPieceLayerMarkerC88874 & $FFFF) }
  [479] = { offset = (RoomPieceLayerMarkerC88874 & $FFFF) }
  [480] = { offset = (RoomPieceLayerMarkerC88874 & $FFFF) }
  [481] = { offset = (RoomPieceLayerMarkerC88874 & $FFFF) }
  [482] = { offset = (RoomPieceLayerMarkerC88874 & $FFFF) }
  [483] = { offset = (RoomPieceLayerMarkerC88880 & $FFFF) }
  [484] = { offset = (RoomPieceLayerMarkerC88880 & $FFFF) }
  [485] = { offset = (RoomPieceLayerMarkerC8888C & $FFFF) }
  [486] = { offset = (RoomPieceLayerMarkerC88898 & $FFFF) }
  [487] = { offset = (RoomPieceLayerMarkerC888A4 & $FFFF) }
  [488] = { offset = (Room1E8ConditionalPiecePayload & $FFFF) }
  [489] = { offset = (Room1E9ConditionalPiecePayload & $FFFF) }
  [490] = { offset = (Room1EFLayerMarker00 & $FFFF) }
  [491] = { offset = (Room1EFLayerMarker00 & $FFFF) }
  [492] = { offset = (Room1EFLayerMarker00 & $FFFF) }
  [493] = { offset = (Room1EFLayerMarker00 & $FFFF) }
  [494] = { offset = (Room1EFLayerMarker00 & $FFFF) }
  [495] = { offset = (Room1EFLayerMarker00 & $FFFF) }
  [496] = { offset = (StoredRoom01EFMapPieceTailC888F7 & $FFFF) }
  [497] = { offset = (StoredRoom01EFMapPieceTailC888F7 & $FFFF) }
  [498] = { offset = (StoredRoom01EFMapPieceTailC888F7 & $FFFF) }
  [499] = { offset = (StoredRoom01EFMapPieceTailC888F7 & $FFFF) }
  [500] = { offset = (StoredRoom01EFMapPieceTailC888F7 & $FFFF) }
  [501] = { offset = (StoredRoom01EFMapPieceTailC888F7 & $FFFF) }
  [502] = { offset = (StoredRoom01EFMapPieceTailC888F7 & $FFFF) }
  [503] = { offset = (StoredRoom01EFMapPieceTailC888F7 & $FFFF) }
  [504] = { offset = (StoredRoom01EFMapPieceTailC888F7 & $FFFF) }
  [505] = { offset = (StoredRoom01EFMapPieceTailC888F7 & $FFFF) }
  [506] = { offset = (StoredRoom01EFMapPieceTailC888F7 & $FFFF) }
  [507] = { offset = (StoredRoom01EFMapPieceTailC888F7 & $FFFF) }
  [508] = { offset = (StoredRoom01EFMapPieceTailC888F7 & $FFFF) }
  [509] = { offset = (StoredRoom01EFMapPieceTailC888F7 & $FFFF) }
  [510] = { offset = (StoredRoom01EFMapPieceTailC888F7 & $FFFF) }
  [511] = { offset = (StoredRoom01EFMapPieceTailC888F7 & $FFFF) }
endDataStructs

RoomConditionalPlacementTerminalLookahead:
  dw $FFFF

RoomPieceLayerMarkerC85402:
  ; Room $0000 map-piece placements.
  includeAsset("../assets/rooms/room-0000.json", "som.room", section: "assembly", preview: "../assets/rooms/room-0000.preview.json",
    symbols: {
      RoomConditionalPlacementC85403: { region: "RoomConditionalPlacementC85403", offset: 1, size: 0 },
      RoomPieceLayerMarkerC85408: { region: "RoomPieceLayerMarkerC85408", offset: 6, size: 0 },
      RoomConditionalPlacementC85409: { region: "RoomConditionalPlacementC85409", offset: 7, size: 0 }
    })

RoomPieceLayerMarkerC8540E:
  ; Room $0001 map-piece placements.
  includeAsset("../assets/rooms/room-0001.json", "som.room", section: "assembly", preview: "../assets/rooms/room-0001.preview.json",
    symbols: {
      RoomConditionalPlacementC8540F: { region: "RoomConditionalPlacementC8540F", offset: 1, size: 0 },
      RoomPieceLayerMarkerC85414: { region: "RoomPieceLayerMarkerC85414", offset: 6, size: 0 },
      RoomConditionalPlacementC85415: { region: "RoomConditionalPlacementC85415", offset: 7, size: 0 }
    })

RoomPieceLayerMarkerC8541A:
  ; Room $0002 map-piece placements.
  includeAsset("../assets/rooms/room-0002.json", "som.room", section: "assembly", preview: "../assets/rooms/room-0002.preview.json",
    symbols: {
      RoomConditionalPlacementC8541B: { region: "RoomConditionalPlacementC8541B", offset: 1, size: 0 },
      RoomPieceLayerMarkerC85420: { region: "RoomPieceLayerMarkerC85420", offset: 6, size: 0 },
      RoomConditionalPlacementC85421: { region: "RoomConditionalPlacementC85421", offset: 7, size: 0 }
    })

RoomPieceLayerMarkerC85426:
  ; Room $0004 map-piece placements.
  includeAsset("../assets/rooms/room-0004.json", "som.room", section: "assembly", preview: "../assets/rooms/room-0004.preview.json",
    symbols: {
      RoomConditionalPlacementC85427: { region: "RoomConditionalPlacementC85427", offset: 1, size: 0 },
      RoomPieceLayerMarkerC8542C: { region: "RoomPieceLayerMarkerC8542C", offset: 6, size: 0 },
      RoomConditionalPlacementC8542D: { region: "RoomConditionalPlacementC8542D", offset: 7, size: 0 }
    })

RoomPieceLayerMarkerC85432:
  ; Room $0005 map-piece placements.
  includeAsset("../assets/rooms/room-0005.json", "som.room", section: "assembly", preview: "../assets/rooms/room-0005.preview.json",
    symbols: {
      RoomConditionalPlacementC85433: { region: "RoomConditionalPlacementC85433", offset: 1, size: 0 },
      RoomPieceLayerMarkerC85438: { region: "RoomPieceLayerMarkerC85438", offset: 6, size: 0 },
      RoomConditionalPlacementC85439: { region: "RoomConditionalPlacementC85439", offset: 7, size: 0 }
    })

RoomPieceLayerMarkerC8543E:
  ; Room $0007 map-piece placements.
  includeAsset("../assets/rooms/room-0007.json", "som.room", section: "assembly", preview: "../assets/rooms/room-0007.preview.json",
    symbols: {
      RoomConditionalPlacementC8543F: { region: "RoomConditionalPlacementC8543F", offset: 1, size: 0 }
    })

Room008ConditionalPiecePayload:
  ; Landing transition ($0008): map pieces.
  includeAsset("../assets/rooms/room-0008.json", "som.room", section: "assembly", preview: "../assets/rooms/room-0008.preview.json")

Room00ELayerMarker00:
  ; Room $000E map-piece placements.
  includeAsset("../assets/rooms/room-000e.json", "som.room", section: "assembly", preview: "../assets/rooms/room-000e.preview.json",
    symbols: {
      Room00EConditionalPiece00: { region: "Room00EConditionalPiece00", offset: 1, size: 0 },
      Room00ELayerMarker01: { region: "Room00ELayerMarker01", offset: 6, size: 0 },
      Room00EConditionalPiece01: { region: "Room00EConditionalPiece01", offset: 7, size: 0 }
    })

Room000FLayer1Marker:
  ; Room $000F map-piece placements.
  includeAsset("../assets/rooms/room-000f.json", "som.room", section: "assembly", preview: "../assets/rooms/room-000f.preview.json")

Room010ConditionalPiecePayload:
  ; Potos south route ($0010): map pieces.
  includeAsset("../assets/rooms/room-0010.json", "som.room", section: "assembly", preview: "../assets/rooms/room-0010.preview.json")

Room011ConditionalPiecePayload:
  ; Joch trial cave ($0011): map pieces.
  includeAsset("../assets/rooms/room-0011.json", "som.room", section: "assembly", preview: "../assets/rooms/room-0011.preview.json")

Room012ConditionalPiecePayload:
  ; mandala-6 route, room 0012 ($0012): map pieces.
  includeAsset("../assets/rooms/room-0012.json", "som.room", section: "assembly", preview: "../assets/rooms/room-0012.preview.json")

Room013ConditionalPiecePayload:
  ; Water Palace cannon clearing ($0013): map pieces.
  includeAsset("../assets/rooms/room-0013.json", "som.room", section: "assembly", preview: "../assets/rooms/room-0013.preview.json")

Room014ConditionalPiecePayload:
  ; empire-2 route, room 0014 ($0014): map pieces.
  includeAsset("../assets/rooms/room-0014.json", "som.room", section: "assembly", preview: "../assets/rooms/room-0014.preview.json")

Room015ConditionalPiecePayload:
  ; northtown-1 route, room 0015 ($0015): map pieces.
  includeAsset("../assets/rooms/room-0015.json", "som.room", section: "assembly", preview: "../assets/rooms/room-0015.preview.json")

Room016ConditionalPiecePayload:
  ; flammie-flying route, room 0016 ($0016): map pieces.
  includeAsset("../assets/rooms/room-0016.json", "som.room", section: "assembly", preview: "../assets/rooms/room-0016.preview.json")

Room017ConditionalPiecePayload:
  ; Pandora-Gaia Navel route ($0017): map pieces.
  includeAsset("../assets/rooms/room-0017.json", "som.room", section: "assembly", preview: "../assets/rooms/room-0017.preview.json")

Room018ConditionalPiecePayload:
  ; sage event tasnica route, room 0018 ($0018): map pieces.
  includeAsset("../assets/rooms/room-0018.json", "som.room", section: "assembly", preview: "../assets/rooms/room-0018.preview.json")

Room019ConditionalPiecePayload:
  ; Gaia Navel exterior ($0019): map pieces.
  includeAsset("../assets/rooms/room-0019.json", "som.room", section: "assembly", preview: "../assets/rooms/room-0019.preview.json")

Room01AConditionalPiecePayload:
  ; sage event tasnica route, room 001A ($001A): map pieces.
  includeAsset("../assets/rooms/room-001a.json", "som.room", section: "assembly", preview: "../assets/rooms/room-001a.preview.json")

Room01BConditionalPiecePayload:
  ; Flower clearing ($001B): map pieces.
  includeAsset("../assets/rooms/room-001b.json", "som.room", section: "assembly", preview: "../assets/rooms/room-001b.preview.json")

Room01CConditionalPiecePayload:
  ; Haunted woods entrance ($001C): map pieces.
  includeAsset("../assets/rooms/room-001c.json", "som.room", section: "assembly", preview: "../assets/rooms/room-001c.preview.json")

Room01DConditionalPiecePayload:
  ; Haunted woods axe gate ($001D): map pieces.
  includeAsset("../assets/rooms/room-001d.json", "som.room", section: "assembly", preview: "../assets/rooms/room-001d.preview.json")

Room01EConditionalPiecePayload:
  ; Haunted woods switch ($001E): map pieces.
  includeAsset("../assets/rooms/room-001e.json", "som.room", section: "assembly", preview: "../assets/rooms/room-001e.preview.json")

Room01FConditionalPiecePayload:
  ; Haunted woods final teleporter ($001F): map pieces.
  includeAsset("../assets/rooms/room-001f.json", "som.room", section: "assembly", preview: "../assets/rooms/room-001f.preview.json")

Room020ConditionalPiecePayload:
  ; sage event pre moon palace route, room 0020 ($0020): map pieces.
  includeAsset("../assets/rooms/room-0020.json", "som.room", section: "assembly", preview: "../assets/rooms/room-0020.preview.json")

Room021ConditionalPiecePayload:
  ; sage event pre moon palace route, room 0021 ($0021): map pieces.
  includeAsset("../assets/rooms/room-0021.json", "som.room", section: "assembly", preview: "../assets/rooms/room-0021.preview.json")

Room022ConditionalPiecePayload:
  ; moon palace route, room 0022 ($0022): map pieces.
  includeAsset("../assets/rooms/room-0022.json", "som.room", section: "assembly", preview: "../assets/rooms/room-0022.preview.json")

Room023ConditionalPiecePayload:
  ; sage event pre moon palace route, room 0023 ($0023): map pieces.
  includeAsset("../assets/rooms/room-0023.json", "som.room", section: "assembly", preview: "../assets/rooms/room-0023.preview.json")

Room024ConditionalPiecePayload:
  ; sage event tasnica route, room 0024 ($0024): map pieces.
  includeAsset("../assets/rooms/room-0024.json", "som.room", section: "assembly", preview: "../assets/rooms/room-0024.preview.json")

Room025ConditionalPiecePayload:
  ; sage event tasnica route, room 0025 ($0025): map pieces.
  includeAsset("../assets/rooms/room-0025.json", "som.room", section: "assembly", preview: "../assets/rooms/room-0025.preview.json")

Room026LayerMarker00:
  ; Room $0026 map-piece placements.
  includeAsset("../assets/rooms/room-0026.json", "som.room", section: "assembly", preview: "../assets/rooms/room-0026.preview.json",
    symbols: {
      Room026ConditionalPiece00: { region: "Room026ConditionalPiece00", offset: 1, size: 0 },
      Room026LayerMarker01: { region: "Room026LayerMarker01", offset: 6, size: 0 },
      Room026ConditionalPiece01: { region: "Room026ConditionalPiece01", offset: 7, size: 0 }
    })

Room027ConditionalPiecePayload:
  ; matango-path: scene research route, room 0027 ($0027): map pieces.
  includeAsset("../assets/rooms/room-0027.json", "som.room", section: "assembly", preview: "../assets/rooms/room-0027.preview.json")

Room028ConditionalPiecePayload:
  ; matango-path: scene research route, room 0028 ($0028): map pieces.
  includeAsset("../assets/rooms/room-0028.json", "som.room", section: "assembly", preview: "../assets/rooms/room-0028.preview.json")

Room029ConditionalPiecePayload:
  ; Great Forest approach ($0029): map pieces.
  includeAsset("../assets/rooms/room-0029.json", "som.room", section: "assembly", preview: "../assets/rooms/room-0029.preview.json")

Room02AConditionalPiecePayload:
  ; Underground City ($002A): map pieces.
  includeAsset("../assets/rooms/room-002a.json", "som.room", section: "assembly", preview: "../assets/rooms/room-002a.preview.json")

Room02BLayerMarker00:
  ; Room $002B map-piece placements.
  includeAsset("../assets/rooms/room-002b.json", "som.room", section: "assembly", preview: "../assets/rooms/room-002b.preview.json",
    symbols: {
      Room02BConditionalPiece00: { region: "Room02BConditionalPiece00", offset: 1, size: 0 },
      Room02BLayerMarker07: { region: "Room02BLayerMarker07", offset: 36, size: 0 },
      Room02BConditionalPiece07: { region: "Room02BConditionalPiece07", offset: 37, size: 0 }
    })

Room02CLayerMarker00:
  ; Room $002C map-piece placements.
  includeAsset("../assets/rooms/room-002c.json", "som.room", section: "assembly", preview: "../assets/rooms/room-002c.preview.json",
    symbols: {
      Room02CConditionalPiece00: { region: "Room02CConditionalPiece00", offset: 1, size: 0 },
      Room02CLayerMarker01: { region: "Room02CLayerMarker01", offset: 6, size: 0 },
      Room02CConditionalPiece01: { region: "Room02CConditionalPiece01", offset: 7, size: 0 }
    })

Room02DLayerMarker00:
  ; Room $002D map-piece placements.
  includeAsset("../assets/rooms/room-002d.json", "som.room", section: "assembly", preview: "../assets/rooms/room-002d.preview.json",
    symbols: {
      Room02DConditionalPiece00: { region: "Room02DConditionalPiece00", offset: 1, size: 0 },
      Room02DLayerMarker01: { region: "Room02DLayerMarker01", offset: 6, size: 0 },
      Room02DConditionalPiece01: { region: "Room02DConditionalPiece01", offset: 7, size: 0 }
    })

Room02ELayerMarker00:
  ; Room $002E map-piece placements.
  includeAsset("../assets/rooms/room-002e.json", "som.room", section: "assembly", preview: "../assets/rooms/room-002e.preview.json",
    symbols: {
      Room02EConditionalPiece00: { region: "Room02EConditionalPiece00", offset: 1, size: 0 },
      Room02ELayerMarker01: { region: "Room02ELayerMarker01", offset: 6, size: 0 },
      Room02EConditionalPiece01: { region: "Room02EConditionalPiece01", offset: 7, size: 0 }
    })

Room02FConditionalPiecePayload:
  ; Wind Palace approach ($002F): map pieces.
  includeAsset("../assets/rooms/room-002f.json", "som.room", section: "assembly", preview: "../assets/rooms/room-002f.preview.json")

Room030ConditionalPiecePayload:
  ; sage event pre moon palace route, room 0030 ($0030): map pieces.
  includeAsset("../assets/rooms/room-0030.json", "som.room", section: "assembly", preview: "../assets/rooms/room-0030.preview.json")

Room031ConditionalPiecePayload:
  ; Upper Lands winter ($0031): map pieces.
  includeAsset("../assets/rooms/room-0031.json", "som.room", section: "assembly", preview: "../assets/rooms/room-0031.preview.json")

Room033ConditionalPiecePayload:
  ; sage event tasnica route, room 0033 ($0033): map pieces.
  includeAsset("../assets/rooms/room-0033.json", "som.room", section: "assembly", preview: "../assets/rooms/room-0033.preview.json")

Room034ConditionalPiecePayload:
  ; Upper Lands spring ($0034): map pieces.
  includeAsset("../assets/rooms/room-0034.json", "som.room", section: "assembly", preview: "../assets/rooms/room-0034.preview.json")

Room035ConditionalPiecePayload:
  ; Upper Lands summer ($0035): map pieces.
  includeAsset("../assets/rooms/room-0035.json", "som.room", section: "assembly", preview: "../assets/rooms/room-0035.preview.json")

Room036ConditionalPiecePayload:
  ; Upper Lands autumn ($0036): map pieces.
  includeAsset("../assets/rooms/room-0036.json", "som.room", section: "assembly", preview: "../assets/rooms/room-0036.preview.json")

Room037ConditionalPiecePayload:
  ; Upper Lands landing and Moogle camp ($0037): map pieces.
  includeAsset("../assets/rooms/room-0037.json", "som.room", section: "assembly", preview: "../assets/rooms/room-0037.preview.json")

Room038ConditionalPiecePayload:
  ; Sprite Village ($0038): map pieces.
  includeAsset("../assets/rooms/room-0038.json", "som.room", section: "assembly", preview: "../assets/rooms/room-0038.preview.json")

Room039ConditionalPiecePayload:
  ; Upper Lands cannon clearing ($0039): map pieces.
  includeAsset("../assets/rooms/room-0039.json", "som.room", section: "assembly", preview: "../assets/rooms/room-0039.preview.json")

Room03AConditionalPiecePayload:
  ; Occupied Moogle Village ($003A): map pieces.
  includeAsset("../assets/rooms/room-003a.json", "som.room", section: "assembly", preview: "../assets/rooms/room-003a.preview.json")

Room03BConditionalPiecePayload:
  ; Rescued Moogle Village ($003B): map pieces.
  includeAsset("../assets/rooms/room-003b.json", "som.room", section: "assembly", preview: "../assets/rooms/room-003b.preview.json")

Room03CConditionalPiecePayload:
  ; Spring Beak arena ($003C): map pieces.
  includeAsset("../assets/rooms/room-003c.json", "som.room", section: "assembly", preview: "../assets/rooms/room-003c.preview.json")

Room03DConditionalPiecePayload:
  ; mandala-3 route, room 003D ($003D): map pieces.
  includeAsset("../assets/rooms/room-003d.json", "som.room", section: "assembly", preview: "../assets/rooms/room-003d.preview.json")

Room03EConditionalPiecePayload:
  ; mandala-4 route, room 003E ($003E): map pieces.
  includeAsset("../assets/rooms/room-003e.json", "som.room", section: "assembly", preview: "../assets/rooms/room-003e.preview.json")

Room03FConditionalPiecePayload:
  ; mandala route, room 003F ($003F): map pieces.
  includeAsset("../assets/rooms/room-003f.json", "som.room", section: "assembly", preview: "../assets/rooms/room-003f.preview.json")

Room040ConditionalPiecePayload:
  ; mandala route, room 0040 ($0040): map pieces.
  includeAsset("../assets/rooms/room-0040.json", "som.room", section: "assembly", preview: "../assets/rooms/room-0040.preview.json")

Room041ConditionalPiecePayload:
  ; mandala-2 route, room 0041 ($0041): map pieces.
  includeAsset("../assets/rooms/room-0041.json", "som.room", section: "assembly", preview: "../assets/rooms/room-0041.preview.json")

Room042ConditionalPiecePayload:
  ; mandala-2 route, room 0042 ($0042): map pieces.
  includeAsset("../assets/rooms/room-0042.json", "som.room", section: "assembly", preview: "../assets/rooms/room-0042.preview.json")

Room043ConditionalPiecePayload:
  ; desert-2 capture review route, room 0043 ($0043): map pieces.
  includeAsset("../assets/rooms/room-0043.json", "som.room", section: "assembly", preview: "../assets/rooms/room-0043.preview.json")

Room044ConditionalPiecePayload:
  ; go-to-desert capture review route, room 0044 ($0044): map pieces.
  includeAsset("../assets/rooms/room-0044.json", "som.room", section: "assembly", preview: "../assets/rooms/room-0044.preview.json")

Room045ConditionalPiecePayload:
  ; desert-rescue capture review route, room 0045 ($0045): map pieces.
  includeAsset("../assets/rooms/room-0045.json", "som.room", section: "assembly", preview: "../assets/rooms/room-0045.preview.json")

Room046ConditionalPiecePayload:
  ; returned-salamando route, room 0046 ($0046): map pieces.
  includeAsset("../assets/rooms/room-0046.json", "som.room", section: "assembly", preview: "../assets/rooms/room-0046.preview.json")

Room047LayerMarker00:
  ; Room $0047 map-piece placements.
  includeAsset("../assets/rooms/room-0047.json", "som.room", section: "assembly", preview: "../assets/rooms/room-0047.preview.json",
    symbols: {
      Room047ConditionalPiece00: { region: "Room047ConditionalPiece00", offset: 1, size: 0 },
      Room047LayerMarker03: { region: "Room047LayerMarker03", offset: 16, size: 0 },
      Room047ConditionalPiece03: { region: "Room047ConditionalPiece03", offset: 17, size: 0 }
    })

Room048ConditionalPiecePayload:
  ; Joch doppelganger arena ($0048): map pieces.
  includeAsset("../assets/rooms/room-0048.json", "som.room", section: "assembly", preview: "../assets/rooms/room-0048.preview.json")

Room049ConditionalPiecePayload:
  ; Neko cave ($0049): map pieces.
  includeAsset("../assets/rooms/room-0049.json", "som.room", section: "assembly", preview: "../assets/rooms/room-0049.preview.json")

Room04BConditionalPiecePayload:
  ; enter ice palace route, room 004B ($004B): map pieces.
  includeAsset("../assets/rooms/room-004b.json", "som.room", section: "assembly", preview: "../assets/rooms/room-004b.preview.json")

Room04CConditionalPiecePayload:
  ; post boss village route, room 004C ($004C): map pieces.
  includeAsset("../assets/rooms/room-004c.json", "som.room", section: "assembly", preview: "../assets/rooms/room-004c.preview.json")

Room04DConditionalPiecePayload:
  ; ice countru 2 route, room 004D ($004D): map pieces.
  includeAsset("../assets/rooms/room-004d.json", "som.room", section: "assembly", preview: "../assets/rooms/room-004d.preview.json")

Room04EConditionalPiecePayload:
  ; ice neko route, room 004E ($004E): map pieces.
  includeAsset("../assets/rooms/room-004e.json", "som.room", section: "assembly", preview: "../assets/rooms/room-004e.preview.json")

Room04FConditionalPiecePayload:
  ; ice countru 2 route, room 004F ($004F): map pieces.
  includeAsset("../assets/rooms/room-004f.json", "som.room", section: "assembly", preview: "../assets/rooms/room-004f.preview.json")

Room050ConditionalPiecePayload:
  ; inn to iceland route, room 0050 ($0050): map pieces.
  includeAsset("../assets/rooms/room-0050.json", "som.room", section: "assembly", preview: "../assets/rooms/room-0050.preview.json")

Room051ConditionalPiecePayload:
  ; ice countru 2 route, room 0051 ($0051): map pieces.
  includeAsset("../assets/rooms/room-0051.json", "som.room", section: "assembly", preview: "../assets/rooms/room-0051.preview.json")

Room052ConditionalPiecePayload:
  ; northtown-1 route, room 0052 ($0052): map pieces.
  includeAsset("../assets/rooms/room-0052.json", "som.room", section: "assembly", preview: "../assets/rooms/room-0052.preview.json")

Room053ConditionalPiecePayload:
  ; enter ice palace route, room 0053 ($0053): map pieces.
  includeAsset("../assets/rooms/room-0053.json", "som.room", section: "assembly", preview: "../assets/rooms/room-0053.preview.json")

Room054ConditionalPiecePayload:
  ; go-to-desert capture review route, room 0054 ($0054): map pieces.
  includeAsset("../assets/rooms/room-0054.json", "som.room", section: "assembly", preview: "../assets/rooms/room-0054.preview.json")

Room055ConditionalPiecePayload:
  ; go-to-desert capture review route, room 0055 ($0055): map pieces.
  includeAsset("../assets/rooms/room-0055.json", "som.room", section: "assembly", preview: "../assets/rooms/room-0055.preview.json")

Room056ConditionalPiecePayload:
  ; go-to-desert capture review route, room 0056 ($0056): map pieces.
  includeAsset("../assets/rooms/room-0056.json", "som.room", section: "assembly", preview: "../assets/rooms/room-0056.preview.json")

Room057ConditionalPiecePayload:
  ; go-to-desert capture review route, room 0057 ($0057): map pieces.
  includeAsset("../assets/rooms/room-0057.json", "som.room", section: "assembly", preview: "../assets/rooms/room-0057.preview.json")

Room058ConditionalPiecePayload:
  ; go-to-desert capture review route, room 0058 ($0058): map pieces.
  includeAsset("../assets/rooms/room-0058.json", "som.room", section: "assembly", preview: "../assets/rooms/room-0058.preview.json")

Room059ConditionalPiecePayload:
  ; desert-rescue capture review route, room 0059 ($0059): map pieces.
  includeAsset("../assets/rooms/room-0059.json", "som.room", section: "assembly", preview: "../assets/rooms/room-0059.preview.json")

Room05AConditionalPiecePayload:
  ; returned-salamando route, room 005A ($005A): map pieces.
  includeAsset("../assets/rooms/room-005a.json", "som.room", section: "assembly", preview: "../assets/rooms/room-005a.preview.json")

Room05BConditionalPiecePayload:
  ; boat-boss capture review route, room 005B ($005B): map pieces.
  includeAsset("../assets/rooms/room-005b.json", "som.room", section: "assembly", preview: "../assets/rooms/room-005b.preview.json")

Room05CConditionalPiecePayload:
  ; magic route, room 005C ($005C): map pieces.
  includeAsset("../assets/rooms/room-005c.json", "som.room", section: "assembly", preview: "../assets/rooms/room-005c.preview.json")

Room05DConditionalPiecePayload:
  ; returned-salamando route, room 005D ($005D): map pieces.
  includeAsset("../assets/rooms/room-005d.json", "som.room", section: "assembly", preview: "../assets/rooms/room-005d.preview.json")

Room05EConditionalPiecePayload:
  ; returned-salamando route, room 005E ($005E): map pieces.
  includeAsset("../assets/rooms/room-005e.json", "som.room", section: "assembly", preview: "../assets/rooms/room-005e.preview.json")

Room05FConditionalPiecePayload:
  ; magic route, room 005F ($005F): map pieces.
  includeAsset("../assets/rooms/room-005f.json", "som.room", section: "assembly", preview: "../assets/rooms/room-005f.preview.json")

Room060ConditionalPiecePayload:
  ; sage event pre moon palace route, room 0060 ($0060): map pieces.
  includeAsset("../assets/rooms/room-0060.json", "som.room", section: "assembly", preview: "../assets/rooms/room-0060.preview.json")

Room061ConditionalPiecePayload:
  ; returned-salamando route, room 0061 ($0061): map pieces.
  includeAsset("../assets/rooms/room-0061.json", "som.room", section: "assembly", preview: "../assets/rooms/room-0061.preview.json")

Room062ConditionalPiecePayload:
  ; desert-2 capture review route, room 0062 ($0062): map pieces.
  includeAsset("../assets/rooms/room-0062.json", "som.room", section: "assembly", preview: "../assets/rooms/room-0062.preview.json")

Room063ConditionalPiecePayload:
  ; desert-boat-2 capture review route, room 0063 ($0063): map pieces.
  includeAsset("../assets/rooms/room-0063.json", "som.room", section: "assembly", preview: "../assets/rooms/room-0063.preview.json")

Room064ConditionalPiecePayload:
  ; emporers-castle-3 route, room 0064 ($0064): map pieces.
  includeAsset("../assets/rooms/room-0064.json", "som.room", section: "assembly", preview: "../assets/rooms/room-0064.preview.json")

Room065ConditionalPiecePayload:
  ; Finale room ($0065): assembly.
  includeAsset("../assets/rooms/room-0065.json", "som.room", section: "assembly", preview: "../assets/rooms/room-0065.preview.json")

Room066ConditionalPiecePayload:
  ; Finale room ($0066): assembly.
  includeAsset("../assets/rooms/room-0066.json", "som.room", section: "assembly", preview: "../assets/rooms/room-0066.preview.json")

Room067ConditionalPiecePayload:
  ; Finale room ($0067): assembly.
  includeAsset("../assets/rooms/room-0067.json", "som.room", section: "assembly", preview: "../assets/rooms/room-0067.preview.json")

Room068ConditionalPiecePayload:
  ; Finale room ($0068): assembly.
  includeAsset("../assets/rooms/room-0068.json", "som.room", section: "assembly", preview: "../assets/rooms/room-0068.preview.json")

Room069ConditionalPiecePayload:
  ; Finale room ($0069): assembly.
  includeAsset("../assets/rooms/room-0069.json", "som.room", section: "assembly", preview: "../assets/rooms/room-0069.preview.json")

Room06AConditionalPiecePayload:
  ; Finale room ($006A): assembly.
  includeAsset("../assets/rooms/room-006a.json", "som.room", section: "assembly", preview: "../assets/rooms/room-006a.preview.json")

Room06BConditionalPiecePayload:
  ; Finale room ($006B): assembly.
  includeAsset("../assets/rooms/room-006b.json", "som.room", section: "assembly", preview: "../assets/rooms/room-006b.preview.json")

Room06CConditionalPiecePayload:
  ; Finale room ($006C): assembly.
  includeAsset("../assets/rooms/room-006c.json", "som.room", section: "assembly", preview: "../assets/rooms/room-006c.preview.json")

Room06DLayerMarker00:
  ; Room $006D map-piece placements.
  includeAsset("../assets/rooms/room-006d.json", "som.room", section: "assembly", preview: "../assets/rooms/room-006d.preview.json",
    symbols: {
      Room06DConditionalPiece00: { region: "Room06DConditionalPiece00", offset: 1, size: 0 },
      Room06DLayerMarker01: { region: "Room06DLayerMarker01", offset: 6, size: 0 },
      Room06DConditionalPiece01: { region: "Room06DConditionalPiece01", offset: 7, size: 0 }
    })

Room06EConditionalPiecePayload:
  ; Lighthouse caretaker room ($006E): map pieces.
  includeAsset("../assets/rooms/room-006e.json", "som.room", section: "assembly", preview: "../assets/rooms/room-006e.preview.json")

Room06FConditionalPiecePayload:
  ; Gold Tower - Blue Spike arena ($006F): map pieces.
  includeAsset("../assets/rooms/room-006f.json", "som.room", section: "assembly", preview: "../assets/rooms/room-006f.preview.json")

Room070ConditionalPiecePayload:
  ; light house route, room 0070 ($0070): map pieces.
  includeAsset("../assets/rooms/room-0070.json", "som.room", section: "assembly", preview: "../assets/rooms/room-0070.preview.json")

Room071ConditionalPiecePayload:
  ; Gold City ($0071): map pieces.
  includeAsset("../assets/rooms/room-0071.json", "som.room", section: "assembly", preview: "../assets/rooms/room-0071.preview.json")

Room072ConditionalPiecePayload:
  ; empire-1 route, room 0072 ($0072): map pieces.
  includeAsset("../assets/rooms/room-0072.json", "som.room", section: "assembly", preview: "../assets/rooms/room-0072.preview.json")

Room073ConditionalPiecePayload:
  ; sewer-1 route, room 0073 ($0073): map pieces.
  includeAsset("../assets/rooms/room-0073.json", "som.room", section: "assembly", preview: "../assets/rooms/room-0073.preview.json")

Room074ConditionalPiecePayload:
  ; Gold City and the locked tower route, room 0074 ($0074): map pieces.
  includeAsset("../assets/rooms/room-0074.json", "som.room", section: "assembly", preview: "../assets/rooms/room-0074.preview.json")

Room075ConditionalPiecePayload:
  ; Gold Tower - first floor ($0075): map pieces.
  includeAsset("../assets/rooms/room-0075.json", "som.room", section: "assembly", preview: "../assets/rooms/room-0075.preview.json")

Room076ConditionalPiecePayload:
  ; Gold Tower - upper floor ($0076): map pieces.
  includeAsset("../assets/rooms/room-0076.json", "som.room", section: "assembly", preview: "../assets/rooms/room-0076.preview.json")

Room077ConditionalPiecePayload:
  ; Gold Tower - Gorgon Bull arena ($0077): map pieces.
  includeAsset("../assets/rooms/room-0077.json", "som.room", section: "assembly", preview: "../assets/rooms/room-0077.preview.json")

Room078ConditionalPiecePayload:
  ; Gold Tower - Lumina and Light Seed chamber ($0078): map pieces.
  includeAsset("../assets/rooms/room-0078.json", "som.room", section: "assembly", preview: "../assets/rooms/room-0078.preview.json")

Room079ConditionalPiecePayload:
  ; sage event tasnica route, room 0079 ($0079): map pieces.
  includeAsset("../assets/rooms/room-0079.json", "som.room", section: "assembly", preview: "../assets/rooms/room-0079.preview.json")

Room07AConditionalPiecePayload:
  ; sewer-1 route, room 007A ($007A): map pieces.
  includeAsset("../assets/rooms/room-007a.json", "som.room", section: "assembly", preview: "../assets/rooms/room-007a.preview.json")

Room07BConditionalPiecePayload:
  ; sewer-1 route, room 007B ($007B): map pieces.
  includeAsset("../assets/rooms/room-007b.json", "som.room", section: "assembly", preview: "../assets/rooms/room-007b.preview.json")

Room07CConditionalPiecePayload:
  ; empire-1 route, room 007C ($007C): map pieces.
  includeAsset("../assets/rooms/room-007c.json", "som.room", section: "assembly", preview: "../assets/rooms/room-007c.preview.json")

Room07DConditionalPiecePayload:
  ; Gold City interiors ($007D): map pieces.
  includeAsset("../assets/rooms/room-007d.json", "som.room", section: "assembly", preview: "../assets/rooms/room-007d.preview.json")

Room07EConditionalPiecePayload:
  ; sewer-1 route, room 007E ($007E): map pieces.
  includeAsset("../assets/rooms/room-007e.json", "som.room", section: "assembly", preview: "../assets/rooms/room-007e.preview.json")

Room07FConditionalPiecePayload:
  ; empire-1 route, room 007F ($007F): map pieces.
  includeAsset("../assets/rooms/room-007f.json", "som.room", section: "assembly", preview: "../assets/rooms/room-007f.preview.json")

Room080ConditionalPiecePayload:
  ; Sword clearing ($0080): map pieces.
  includeAsset("../assets/rooms/room-0080.json", "som.room", section: "assembly", preview: "../assets/rooms/room-0080.preview.json")

Room081ConditionalPiecePayload:
  ; First Rabite room ($0081): map pieces.
  includeAsset("../assets/rooms/room-0081.json", "som.room", section: "assembly", preview: "../assets/rooms/room-0081.preview.json")

Room082ConditionalPiecePayload:
  ; Sign room ($0082): map pieces.
  includeAsset("../assets/rooms/room-0082.json", "som.room", section: "assembly", preview: "../assets/rooms/room-0082.preview.json")

Room083ConditionalPiecePayload:
  ; Potos village ($0083): map pieces.
  includeAsset("../assets/rooms/room-0083.json", "som.room", section: "assembly", preview: "../assets/rooms/room-0083.preview.json")

Room084ConditionalPiecePayload:
  ; Neko's house exterior ($0084): map pieces.
  includeAsset("../assets/rooms/room-0084.json", "som.room", section: "assembly", preview: "../assets/rooms/room-0084.preview.json")

Room085ConditionalPiecePayload:
  ; Goblin rescue camp ($0085): map pieces.
  includeAsset("../assets/rooms/room-0085.json", "som.room", section: "assembly", preview: "../assets/rooms/room-0085.preview.json")

Room086ConditionalPiecePayload:
  ; cave-opens: scene research route, room 0086 ($0086): map pieces.
  includeAsset("../assets/rooms/room-0086.json", "som.room", section: "assembly", preview: "../assets/rooms/room-0086.preview.json")

Room087MapPieces:
  ; Room $0087 map-piece placements.
  includeAsset("../assets/rooms/room-0087.json", "som.room", section: "assembly", preview: "../assets/rooms/room-0087.preview.json",
    symbols: {
      Room087Layer1Pieces: { region: "Room087Layer1Pieces", offset: 1, size: 0 },
      Room087Layer2Piece: { region: "Room087Layer2Piece", offset: 12, size: 0 }
    })

Room088ConditionalPiecePayload:
  ; Water Palace exterior ($0088): map pieces.
  includeAsset("../assets/rooms/room-0088.json", "som.room", section: "assembly", preview: "../assets/rooms/room-0088.preview.json")

Room089ConditionalPiecePayload:
  ; Water Palace foyer ($0089): map pieces.
  includeAsset("../assets/rooms/room-0089.json", "som.room", section: "assembly", preview: "../assets/rooms/room-0089.preview.json")

Room08AConditionalPiecePayload:
  ; northtown-1 route, room 008A ($008A): map pieces.
  includeAsset("../assets/rooms/room-008a.json", "som.room", section: "assembly", preview: "../assets/rooms/room-008a.preview.json")

Room08BConditionalPiecePayload:
  ; Water Palace seed chamber after Jabberwocky ($008B): map pieces.
  includeAsset("../assets/rooms/room-008b.json", "som.room", section: "assembly", preview: "../assets/rooms/room-008b.preview.json")

Room08CConditionalPiecePayload:
  ; Water Palace corridor ($008C): map pieces.
  includeAsset("../assets/rooms/room-008c.json", "som.room", section: "assembly", preview: "../assets/rooms/room-008c.preview.json")

Room08EConditionalPiecePayload:
  ; Occupied Water Palace seed chamber ($008E): map pieces.
  includeAsset("../assets/rooms/room-008e.json", "som.room", section: "assembly", preview: "../assets/rooms/room-008e.preview.json")

Room08FConditionalPiecePayload:
  ; Jabberwocky arena ($008F): map pieces.
  includeAsset("../assets/rooms/room-008f.json", "som.room", section: "assembly", preview: "../assets/rooms/room-008f.preview.json")

Room090ConditionalPiecePayload:
  ; Pandora town ($0090): map pieces.
  includeAsset("../assets/rooms/room-0090.json", "som.room", section: "assembly", preview: "../assets/rooms/room-0090.preview.json")

Room091ConditionalPiecePayload:
  ; Pandora castle approach ($0091): map pieces.
  includeAsset("../assets/rooms/room-0091.json", "som.room", section: "assembly", preview: "../assets/rooms/room-0091.preview.json")

Room092ConditionalPiecePayload:
  ; Finale room ($0092): assembly.
  includeAsset("../assets/rooms/room-0092.json", "som.room", section: "assembly", preview: "../assets/rooms/room-0092.preview.json")

Room093ConditionalPiecePayload:
  ; Finale room ($0093): assembly.
  includeAsset("../assets/rooms/room-0093.json", "som.room", section: "assembly", preview: "../assets/rooms/room-0093.preview.json")

Room094ConditionalPiecePayload:
  ; Finale room ($0094): assembly.
  includeAsset("../assets/rooms/room-0094.json", "som.room", section: "assembly", preview: "../assets/rooms/room-0094.preview.json")

Room095ConditionalPiecePayload:
  ; Finale room ($0095): assembly.
  includeAsset("../assets/rooms/room-0095.json", "som.room", section: "assembly", preview: "../assets/rooms/room-0095.preview.json")

Room096ConditionalPiecePayload:
  ; Finale room ($0096): assembly.
  includeAsset("../assets/rooms/room-0096.json", "som.room", section: "assembly", preview: "../assets/rooms/room-0096.preview.json")

Room097ConditionalPiecePayload:
  ; Finale room ($0097): assembly.
  includeAsset("../assets/rooms/room-0097.json", "som.room", section: "assembly", preview: "../assets/rooms/room-0097.preview.json")

Room098ConditionalPiecePayload:
  ; Finale room ($0098): assembly.
  includeAsset("../assets/rooms/room-0098.json", "som.room", section: "assembly", preview: "../assets/rooms/room-0098.preview.json")

Room099ConditionalPiecePayload:
  ; Finale room ($0099): assembly.
  includeAsset("../assets/rooms/room-0099.json", "som.room", section: "assembly", preview: "../assets/rooms/room-0099.preview.json")

Room09BConditionalPiecePayload:
  ; empire-1 route, room 009B ($009B): map pieces.
  includeAsset("../assets/rooms/room-009b.json", "som.room", section: "assembly", preview: "../assets/rooms/room-009b.preview.json")

Room09CConditionalPiecePayload:
  ; ice-cannon route, room 009C ($009C): map pieces.
  includeAsset("../assets/rooms/room-009c.json", "som.room", section: "assembly", preview: "../assets/rooms/room-009c.preview.json")

Room09DConditionalPiecePayload:
  ; desert-rescue capture review route, room 009D ($009D): map pieces.
  includeAsset("../assets/rooms/room-009d.json", "som.room", section: "assembly", preview: "../assets/rooms/room-009d.preview.json")

Room09EConditionalPiecePayload:
  ; go-to-desert capture review route, room 009E ($009E): map pieces.
  includeAsset("../assets/rooms/room-009e.json", "som.room", section: "assembly", preview: "../assets/rooms/room-009e.preview.json")

Room09FConditionalPiecePayload:
  ; Potos cannon clearing ($009F): map pieces.
  includeAsset("../assets/rooms/room-009f.json", "som.room", section: "assembly", preview: "../assets/rooms/room-009f.preview.json")

Room0A0ConditionalPiecePayload:
  ; Pandora ruins entrance hall ($00A0): map pieces.
  includeAsset("../assets/rooms/room-00a0.json", "som.room", section: "assembly", preview: "../assets/rooms/room-00a0.preview.json")

Room0A1ConditionalPiecePayload:
  ; Pandora ruins first enemy hall ($00A1): map pieces.
  includeAsset("../assets/rooms/room-00a1.json", "som.room", section: "assembly", preview: "../assets/rooms/room-00a1.preview.json")

Room0A2ConditionalPiecePayload:
  ; Pandora ruins inner passages ($00A2): map pieces.
  includeAsset("../assets/rooms/room-00a2.json", "som.room", section: "assembly", preview: "../assets/rooms/room-00a2.preview.json")

Room0A3ConditionalPiecePayload:
  ; Pandora ruins final passages ($00A3): map pieces.
  includeAsset("../assets/rooms/room-00a3.json", "som.room", section: "assembly", preview: "../assets/rooms/room-00a3.preview.json")

Room0A4ConditionalPiecePayload:
  ; Pandora ruins pre-boss hall ($00A4): map pieces.
  includeAsset("../assets/rooms/room-00a4.json", "som.room", section: "assembly", preview: "../assets/rooms/room-00a4.preview.json")

Room0A5ConditionalPiecePayload:
  ; Pandora ruins side rooms ($00A5): map pieces.
  includeAsset("../assets/rooms/room-00a5.json", "som.room", section: "assembly", preview: "../assets/rooms/room-00a5.preview.json")

Room0A6ConditionalPiecePayload:
  ; Wall Face arena ($00A6): map pieces.
  includeAsset("../assets/rooms/room-00a6.json", "som.room", section: "assembly", preview: "../assets/rooms/room-00a6.preview.json")

Room0A7ConditionalPiecePayload:
  ; Freed villagers chamber ($00A7): map pieces.
  includeAsset("../assets/rooms/room-00a7.json", "som.room", section: "assembly", preview: "../assets/rooms/room-00a7.preview.json")

Room0A8ConditionalPiecePayload:
  ; Kippo Village ($00A8): map pieces.
  includeAsset("../assets/rooms/room-00a8.json", "som.room", section: "assembly", preview: "../assets/rooms/room-00a8.preview.json")

Room0AAConditionalPiecePayload:
  ; Pandora ruins exterior ($00AA): map pieces.
  includeAsset("../assets/rooms/room-00aa.json", "som.room", section: "assembly", preview: "../assets/rooms/room-00aa.preview.json")

Room0ABConditionalPiecePayload:
  ; Cannon Travel Center ($00AB): map pieces.
  includeAsset("../assets/rooms/room-00ab.json", "som.room", section: "assembly", preview: "../assets/rooms/room-00ab.preview.json")

Room0B0ConditionalPiecePayload:
  ; Mana Fortress exterior ($00B0): map pieces.
  includeAsset("../assets/rooms/room-00b0.json", "som.room", section: "assembly", preview: "../assets/rooms/room-00b0.preview.json")

Room0B1ConditionalPiecePayload:
  ; Mana Fortress interior ($00B1): map pieces.
  includeAsset("../assets/rooms/room-00b1.json", "som.room", section: "assembly", preview: "../assets/rooms/room-00b1.preview.json")

Room0B2ConditionalPiecePayload:
  ; Destroyed forest ($00B2): map pieces.
  includeAsset("../assets/rooms/room-00b2.json", "som.room", section: "assembly", preview: "../assets/rooms/room-00b2.preview.json")

Room0B3ConditionalPiecePayload:
  ; Clouds and Mana Tree ($00B3): map pieces.
  includeAsset("../assets/rooms/room-00b3.json", "som.room", section: "assembly", preview: "../assets/rooms/room-00b3.preview.json")

Room0B4ConditionalPiecePayload:
  ; Finale room ($00B4): assembly.
  includeAsset("../assets/rooms/room-00b4.json", "som.room", section: "assembly", preview: "../assets/rooms/room-00b4.preview.json")

Room0C2ConditionalPiecePayload:
  ; boreal face route, room 00C2 ($00C2): map pieces.
  includeAsset("../assets/rooms/room-00c2.json", "som.room", section: "assembly", preview: "../assets/rooms/room-00c2.preview.json")

Room0C3ConditionalPiecePayload:
  ; Lost Continent exterior ($00C3): map pieces.
  includeAsset("../assets/rooms/room-00c3.json", "som.room", section: "assembly", preview: "../assets/rooms/room-00c3.preview.json")

Room0C4ConditionalPiecePayload:
  ; Castle approach ($00C4): map pieces.
  includeAsset("../assets/rooms/room-00c4.json", "som.room", section: "assembly", preview: "../assets/rooms/room-00c4.preview.json")

Room0C5ConditionalPiecePayload:
  ; post boss village route, room 00C5 ($00C5): map pieces.
  includeAsset("../assets/rooms/room-00c5.json", "som.room", section: "assembly", preview: "../assets/rooms/room-00c5.preview.json")

Room0C6ConditionalPiecePayload:
  ; Pure Land landing map-piece placements.
  includeAsset("../assets/rooms/room-00c6.json", "som.room", section: "assembly", preview: "../assets/rooms/room-00c6.preview.json")

Room0C7ConditionalPiecePayload:
  ; Pure Land room $00C7 map-piece placements.
  includeAsset("../assets/rooms/room-00c7.json", "som.room", section: "assembly", preview: "../assets/rooms/room-00c7.preview.json")

Room0C8ConditionalPiecePayload:
  ; Pure Land room $00C8 map-piece placements.
  includeAsset("../assets/rooms/room-00c8.json", "som.room", section: "assembly", preview: "../assets/rooms/room-00c8.preview.json")

Room0C9ConditionalPiecePayload:
  ; Pure Land room $00C9 map-piece placements.
  includeAsset("../assets/rooms/room-00c9.json", "som.room", section: "assembly", preview: "../assets/rooms/room-00c9.preview.json")

Room0CAConditionalPiecePayload:
  ; Pure Land room $00CA map-piece placements.
  includeAsset("../assets/rooms/room-00ca.json", "som.room", section: "assembly", preview: "../assets/rooms/room-00ca.preview.json")

Room0CBConditionalPiecePayload:
  ; Pure Land room $00CB map-piece placements.
  includeAsset("../assets/rooms/room-00cb.json", "som.room", section: "assembly", preview: "../assets/rooms/room-00cb.preview.json")

Room0CCConditionalPiecePayload:
  ; Dragon Worm arena ($00CC), assembly.
  includeAsset("../assets/rooms/room-00cc.json", "som.room", section: "assembly", preview: "../assets/rooms/room-00cc.preview.json")

Room0CDConditionalPiecePayload:
  ; Pure Land room ($00CD), assembly.
  includeAsset("../assets/rooms/room-00cd.json", "som.room", section: "assembly", preview: "../assets/rooms/room-00cd.preview.json")

Room0CEConditionalPiecePayload:
  ; Pure Land room ($00CE), assembly.
  includeAsset("../assets/rooms/room-00ce.json", "som.room", section: "assembly", preview: "../assets/rooms/room-00ce.preview.json")

Room0CFConditionalPiecePayload:
  ; Pure Land room ($00CF), assembly.
  includeAsset("../assets/rooms/room-00cf.json", "som.room", section: "assembly", preview: "../assets/rooms/room-00cf.preview.json")

Room0D0ConditionalPiecePayload:
  ; Pure Land room ($00D0), assembly.
  includeAsset("../assets/rooms/room-00d0.json", "som.room", section: "assembly", preview: "../assets/rooms/room-00d0.preview.json")

Room0D1ConditionalPiecePayload:
  ; Pure Land room ($00D1), assembly.
  includeAsset("../assets/rooms/room-00d1.json", "som.room", section: "assembly", preview: "../assets/rooms/room-00d1.preview.json")

Room0D2LayerMarker00:
  ; Room $00D2 map-piece placements.
  includeAsset("../assets/rooms/room-00d2.json", "som.room", section: "assembly", preview: "../assets/rooms/room-00d2.preview.json",
    symbols: {
      Room0D2ConditionalPiece00: { region: "Room0D2ConditionalPiece00", offset: 1, size: 0 },
      Room0D2LayerMarker02: { region: "Room0D2LayerMarker02", offset: 11, size: 0 },
      Room0D2ConditionalPiece02: { region: "Room0D2ConditionalPiece02", offset: 12, size: 0 }
    })

Room0D3ConditionalPiecePayload:
  ; Pure Land room ($00D3), assembly.
  includeAsset("../assets/rooms/room-00d3.json", "som.room", section: "assembly", preview: "../assets/rooms/room-00d3.preview.json")

Room0D4ConditionalPiecePayload:
  ; Pure Land room ($00D4), assembly.
  includeAsset("../assets/rooms/room-00d4.json", "som.room", section: "assembly", preview: "../assets/rooms/room-00d4.preview.json")

Room0D5ConditionalPiecePayload:
  ; Axe Beak arena ($00D5), assembly.
  includeAsset("../assets/rooms/room-00d5.json", "som.room", section: "assembly", preview: "../assets/rooms/room-00d5.preview.json")

Room0D6ConditionalPiecePayload:
  ; Pure Land room ($00D6), assembly.
  includeAsset("../assets/rooms/room-00d6.json", "som.room", section: "assembly", preview: "../assets/rooms/room-00d6.preview.json")

Room0D7ConditionalPiecePayload:
  ; Pure Land room ($00D7), assembly.
  includeAsset("../assets/rooms/room-00d7.json", "som.room", section: "assembly", preview: "../assets/rooms/room-00d7.preview.json")

Room0D8ConditionalPiecePayload:
  ; Pure Land room ($00D8), assembly.
  includeAsset("../assets/rooms/room-00d8.json", "som.room", section: "assembly", preview: "../assets/rooms/room-00d8.preview.json")

Room0D9ConditionalPiecePayload:
  ; Pure Land room ($00D9), assembly.
  includeAsset("../assets/rooms/room-00d9.json", "som.room", section: "assembly", preview: "../assets/rooms/room-00d9.preview.json")

Room0DAConditionalPiecePayload:
  ; Pure Land room ($00DA), assembly.
  includeAsset("../assets/rooms/room-00da.json", "som.room", section: "assembly", preview: "../assets/rooms/room-00da.preview.json")

Room0DBConditionalPiecePayload:
  ; Pure Land room ($00DB), assembly.
  includeAsset("../assets/rooms/room-00db.json", "som.room", section: "assembly", preview: "../assets/rooms/room-00db.preview.json")

Room0DCConditionalPiecePayload:
  ; Pure Land room ($00DC), assembly.
  includeAsset("../assets/rooms/room-00dc.json", "som.room", section: "assembly", preview: "../assets/rooms/room-00dc.preview.json")

Room0DDLayerMarker00:
  ; Room $00DD map-piece placements.
  includeAsset("../assets/rooms/room-00dd.json", "som.room", section: "assembly", preview: "../assets/rooms/room-00dd.preview.json",
    symbols: {
      Room0DDConditionalPiece00: { region: "Room0DDConditionalPiece00", offset: 1, size: 0 },
      Room0DDLayerMarker01: { region: "Room0DDLayerMarker01", offset: 6, size: 0 },
      Room0DDConditionalPiece01: { region: "Room0DDConditionalPiece01", offset: 7, size: 0 }
    })

Room0DEConditionalPiecePayload:
  ; boss-snake: scene research route, room 00DE ($00DE): map pieces.
  includeAsset("../assets/rooms/room-00de.json", "som.room", section: "assembly", preview: "../assets/rooms/room-00de.preview.json")

Room0DFConditionalPiecePayload:
  ; matango-cave-entry: scene research route, room 00DF ($00DF): map pieces.
  includeAsset("../assets/rooms/room-00df.json", "som.room", section: "assembly", preview: "../assets/rooms/room-00df.preview.json")

Room0E0ConditionalPiecePayload:
  ; matango-cave-entry: scene research route, room 00E0 ($00E0): map pieces.
  includeAsset("../assets/rooms/room-00e0.json", "som.room", section: "assembly", preview: "../assets/rooms/room-00e0.preview.json")

Room0E1ConditionalPiecePayload:
  ; Pure Land room ($00E1), assembly.
  includeAsset("../assets/rooms/room-00e1.json", "som.room", section: "assembly", preview: "../assets/rooms/room-00e1.preview.json")

Room0E2ConditionalPiecePayload:
  ; Thunder Gigas arena ($00E2), assembly.
  includeAsset("../assets/rooms/room-00e2.json", "som.room", section: "assembly", preview: "../assets/rooms/room-00e2.preview.json")

Room0E3ConditionalPiecePayload:
  ; Pure Land room ($00E3), assembly.
  includeAsset("../assets/rooms/room-00e3.json", "som.room", section: "assembly", preview: "../assets/rooms/room-00e3.preview.json")

Room0E4ConditionalPiecePayload:
  ; inn to iceland route, room 00E4 ($00E4): map pieces.
  includeAsset("../assets/rooms/room-00e4.json", "som.room", section: "assembly", preview: "../assets/rooms/room-00e4.preview.json")

Room0E5ConditionalPiecePayload:
  ; Pure Land forest approach to Blue Dragon assembly.
  includeAsset("../assets/rooms/room-00e5.json", "som.room", section: "assembly", preview: "../assets/rooms/room-00e5.preview.json")

Room0E6ConditionalPiecePayload:
  ; Snow Dragon arena ($00E6), assembly.
  includeAsset("../assets/rooms/room-00e6.json", "som.room", section: "assembly", preview: "../assets/rooms/room-00e6.preview.json")

Room0E7ConditionalPiecePayload:
  ; Red Dragon arena ($00E7), assembly.
  includeAsset("../assets/rooms/room-00e7.json", "som.room", section: "assembly", preview: "../assets/rooms/room-00e7.preview.json")

Room0E8ConditionalPiecePayload:
  ; Blue Dragon arena assembly.
  includeAsset("../assets/rooms/room-00e8.json", "som.room", section: "assembly", preview: "../assets/rooms/room-00e8.preview.json")

Room0E9ConditionalPiecePayload:
  ; Pure Land western gate and save point ($00E9), assembly.
  includeAsset("../assets/rooms/room-00e9.json", "som.room", section: "assembly", preview: "../assets/rooms/room-00e9.preview.json")

Room0EAConditionalPiecePayload:
  ; Pure Land gate and save point ($00EA), assembly.
  includeAsset("../assets/rooms/room-00ea.json", "som.room", section: "assembly", preview: "../assets/rooms/room-00ea.preview.json")

Room0EBConditionalPiecePayload:
  ; Pure Land stone gate before the Mana Tree assembly.
  includeAsset("../assets/rooms/room-00eb.json", "som.room", section: "assembly", preview: "../assets/rooms/room-00eb.preview.json")

Room0ECConditionalPiecePayload:
  ; Mana Tree overlook assembly.
  includeAsset("../assets/rooms/room-00ec.json", "som.room", section: "assembly", preview: "../assets/rooms/room-00ec.preview.json")

Room0EDConditionalPiecePayload:
  ; Mech Rider III arena map-piece placements.
  includeAsset("../assets/rooms/room-00ed.json", "som.room", section: "assembly", preview: "../assets/rooms/room-00ed.preview.json")

Room0EEConditionalPiecePayload:
  ; Aegagropilon arena ($00EE): map pieces.
  includeAsset("../assets/rooms/room-00ee.json", "som.room", section: "assembly", preview: "../assets/rooms/room-00ee.preview.json")

Room0F0ConditionalPiecePayload:
  ; fire-palace-3 route, room 00F0 ($00F0): map pieces.
  includeAsset("../assets/rooms/room-00f0.json", "som.room", section: "assembly", preview: "../assets/rooms/room-00f0.preview.json")

Room0F1ConditionalPiecePayload:
  ; Fire Palace side room ($00F1): map pieces.
  includeAsset("../assets/rooms/room-00f1.json", "som.room", section: "assembly", preview: "../assets/rooms/room-00f1.preview.json")

StoredRoomConditionalPlacementCopyC86FAD:
  ; Stored room $00F3 map-piece bytes end at the object directory.
  includeAsset("../assets/rooms/room-00f3.json", "som.room", section: "assembly",
    symbols: {
      StoredRoomConditionalPlacementCopyC86FAF: { region: "StoredRoomConditionalPlacementCopyC86FAF", offset: 2, size: 0 },
      StoredRoomConditionalPlacementCopyC86FB4: { region: "StoredRoomConditionalPlacementCopyC86FB4", offset: 7, size: 0 },
      StoredRoomConditionalPlacementCopyC86FB9: { region: "StoredRoomConditionalPlacementCopyC86FB9", offset: 12, size: 0 },
      StoredRoomConditionalPlacementCopyC86FBE: { region: "StoredRoomConditionalPlacementCopyC86FBE", offset: 17, size: 0 },
      StoredRoomConditionalPlacementCopyC86FC3: { region: "StoredRoomConditionalPlacementCopyC86FC3", offset: 22, size: 0 },
      StoredRoomConditionalPlacementCopyC86FC8: { region: "StoredRoomConditionalPlacementCopyC86FC8", offset: 27, size: 0 },
      StoredRoomPieceLayerMarkerCopyC86FCD: { region: "StoredRoomPieceLayerMarkerCopyC86FCD", offset: 32, size: 0 },
      StoredRoomConditionalPlacementCopyC86FCE: { region: "StoredRoomConditionalPlacementCopyC86FCE", offset: 33, size: 0 },
      StoredRoomConditionalPlacementCopyC86FD3: { region: "StoredRoomConditionalPlacementCopyC86FD3", offset: 38, size: 0 },
      StoredRoomConditionalPlacementCopyC86FD8: { region: "StoredRoomConditionalPlacementCopyC86FD8", offset: 43, size: 0 },
      StoredRoomConditionalPlacementCopyC86FDD: { region: "StoredRoomConditionalPlacementCopyC86FDD", offset: 48, size: 0 },
      StoredRoomConditionalPlacementCopyC86FE2: { region: "StoredRoomConditionalPlacementCopyC86FE2", offset: 53, size: 0 },
      StoredRoomConditionalPlacementCopyC86FE7: { region: "StoredRoomConditionalPlacementCopyC86FE7", offset: 58, size: 0 },
      StoredRoomPieceLayerMarkerCopyC86FEC: { region: "StoredRoomPieceLayerMarkerCopyC86FEC", offset: 63, size: 0 },
      StoredRoomConditionalPlacementCopyC86FED: { region: "StoredRoomConditionalPlacementCopyC86FED", offset: 64, size: 0 },
      StoredRoomPieceLayerMarkerCopyC86FF2: { region: "StoredRoomPieceLayerMarkerCopyC86FF2", offset: 69, size: 0 },
      StoredRoomConditionalPlacementCopyC86FF3: { region: "StoredRoomConditionalPlacementCopyC86FF3", offset: 70, size: 0 },
      StoredRoomPlacement347ClippedLayoutAndPosition: { region: "StoredRoomPlacement347ClippedLayoutAndPosition", offset: 75, size: 0 },
      RoomConditionalPlacementC86FFB: { region: "RoomConditionalPlacementC86FFB", offset: 78, size: 0 }
    })

; Room ID selects an eight-byte header and its eight-byte entity records in bank $C8. Adjacent entries bound the list.
dataStructs RoomObjectDirectory: BankPointer count 512 firstindex 0
  [0] = { offset = (Room008ObjectPayload & $FFFF) }
  [1] = { offset = (Room008ObjectPayload & $FFFF) }
  [2] = { offset = (Room008ObjectPayload & $FFFF) }
  [3] = { offset = (Room008ObjectPayload & $FFFF) }
  [4] = { offset = (Room008ObjectPayload & $FFFF) }
  [5] = { offset = (Room008ObjectPayload & $FFFF) }
  [6] = { offset = (Room008ObjectPayload & $FFFF) }
  [7] = { offset = (Room008ObjectPayload & $FFFF) }
  [8] = { offset = (Room008ObjectPayload & $FFFF) }
  [9] = { offset = (Room00EHeader & $FFFF) }
  [10] = { offset = (Room00EHeader & $FFFF) }
  [11] = { offset = (Room00EHeader & $FFFF) }
  [12] = { offset = (Room00EHeader & $FFFF) }
  [13] = { offset = (Room00EHeader & $FFFF) }
  [14] = { offset = (Room00EHeader & $FFFF) }
  [15] = { offset = (Room000FHeader.tileset_parameters & $FFFF) }
  [16] = { offset = (RoomHeader0010Potos & $FFFF) }
  [17] = { offset = (Room011ObjectPayload & $FFFF) }
  [18] = { offset = (Room012ObjectPayload & $FFFF) }
  [19] = { offset = (WaterPalaceRoom13Header & $FFFF) }
  [20] = { offset = (Room0014Header & $FFFF) }
  [21] = { offset = (Room015ObjectPayload & $FFFF) }
  [22] = { offset = (Room016ObjectPayload & $FFFF) }
  [23] = { offset = (Room017ObjectPayload & $FFFF) }
  [24] = { offset = (Room018ObjectPayload & $FFFF) }
  [25] = { offset = (Room019ObjectPayload & $FFFF) }
  [26] = { offset = (Room01AObjectPayload & $FFFF) }
  [27] = { offset = (Room01BObjectPayload & $FFFF) }
  [28] = { offset = (Room01CObjectPayload & $FFFF) }
  [29] = { offset = (Room01DObjectPayload & $FFFF) }
  [30] = { offset = (Room01EObjectPayload & $FFFF) }
  [31] = { offset = (Room01FObjectPayload & $FFFF) }
  [32] = { offset = (Room020ObjectPayload & $FFFF) }
  [33] = { offset = (Room021ObjectPayload & $FFFF) }
  [34] = { offset = (Room022ObjectPayload & $FFFF) }
  [35] = { offset = (Room023ObjectPayload & $FFFF) }
  [36] = { offset = (Room024ObjectPayload & $FFFF) }
  [37] = { offset = (Room025ObjectPayload & $FFFF) }
  [38] = { offset = (Room026Header & $FFFF) }
  [39] = { offset = (Room027ObjectPayload & $FFFF) }
  [40] = { offset = (Room028ObjectPayload & $FFFF) }
  [41] = { offset = (Room029ObjectPayload & $FFFF) }
  [42] = { offset = (Room02AObjectPayload & $FFFF) }
  [43] = { offset = (Room02BHeader & $FFFF) }
  [44] = { offset = (Room02CHeader & $FFFF) }
  [45] = { offset = (Room02DHeader & $FFFF) }
  [46] = { offset = (Room02EHeader & $FFFF) }
  [47] = { offset = (Room02FObjectPayload & $FFFF) }
  [48] = { offset = (Room030ObjectPayload & $FFFF) }
  [49] = { offset = (Room031ObjectPayload & $FFFF) }
  [50] = { offset = (Room033ObjectPayload & $FFFF) }
  [51] = { offset = (Room033ObjectPayload & $FFFF) }
  [52] = { offset = (Room034ObjectPayload & $FFFF) }
  [53] = { offset = (Room035ObjectPayload & $FFFF) }
  [54] = { offset = (Room036ObjectPayload & $FFFF) }
  [55] = { offset = (Room037ObjectPayload & $FFFF) }
  [56] = { offset = (Room038ObjectPayload & $FFFF) }
  [57] = { offset = (Room039ObjectPayload & $FFFF) }
  [58] = { offset = (Room03AObjectPayload & $FFFF) }
  [59] = { offset = (Room03BObjectPayload & $FFFF) }
  [60] = { offset = (Room03CObjectPayload & $FFFF) }
  [61] = { offset = (Room03DObjectPayload & $FFFF) }
  [62] = { offset = (Room03EObjectPayload & $FFFF) }
  [63] = { offset = (Room03FObjectPayload & $FFFF) }
  [64] = { offset = (Room040ObjectPayload & $FFFF) }
  [65] = { offset = (Room041ObjectPayload & $FFFF) }
  [66] = { offset = (Room042ObjectPayload & $FFFF) }
  [67] = { offset = (Room043ObjectPayload & $FFFF) }
  [68] = { offset = (Room044ObjectPayload & $FFFF) }
  [69] = { offset = (Room045ObjectPayload & $FFFF) }
  [70] = { offset = (Room046ObjectPayload & $FFFF) }
  [71] = { offset = (Room047Header & $FFFF) }
  [72] = { offset = (Room048ObjectPayload & $FFFF) }
  [73] = { offset = (Room049ObjectPayload & $FFFF) }
  [74] = { offset = (Room04BObjectPayload & $FFFF) }
  [75] = { offset = (Room04BObjectPayload & $FFFF) }
  [76] = { offset = (Room04CObjectPayload & $FFFF) }
  [77] = { offset = (Room04DObjectPayload & $FFFF) }
  [78] = { offset = (Room04EObjectPayload & $FFFF) }
  [79] = { offset = (Room04FObjectPayload & $FFFF) }
  [80] = { offset = (Room050ObjectPayload & $FFFF) }
  [81] = { offset = (Room051ObjectPayload & $FFFF) }
  [82] = { offset = (Room052ObjectPayload & $FFFF) }
  [83] = { offset = (Room053ObjectPayload & $FFFF) }
  [84] = { offset = (Room054ObjectPayload & $FFFF) }
  [85] = { offset = (Room055ObjectPayload & $FFFF) }
  [86] = { offset = (Room056ObjectPayload & $FFFF) }
  [87] = { offset = (Room057ObjectPayload & $FFFF) }
  [88] = { offset = (Room058ObjectPayload & $FFFF) }
  [89] = { offset = (Room059ObjectPayload & $FFFF) }
  [90] = { offset = (Room05AObjectPayload & $FFFF) }
  [91] = { offset = (Room05BObjectPayload & $FFFF) }
  [92] = { offset = (Room05CObjectPayload & $FFFF) }
  [93] = { offset = (Room05DObjectPayload & $FFFF) }
  [94] = { offset = (Room05EObjectPayload & $FFFF) }
  [95] = { offset = (Room05FObjectPayload & $FFFF) }
  [96] = { offset = (Room060ObjectPayload & $FFFF) }
  [97] = { offset = (Room061ObjectPayload & $FFFF) }
  [98] = { offset = (Room062ObjectPayload & $FFFF) }
  [99] = { offset = (Room063ObjectPayload & $FFFF) }
  [100] = { offset = (Room064ObjectPayload & $FFFF) }
  [101] = { offset = (Room065ObjectPayload & $FFFF) }
  [102] = { offset = (Room066ObjectPayload & $FFFF) }
  [103] = { offset = (Room067ObjectPayload & $FFFF) }
  [104] = { offset = (Room068ObjectPayload & $FFFF) }
  [105] = { offset = (Room069ObjectPayload & $FFFF) }
  [106] = { offset = (Room06AObjectPayload & $FFFF) }
  [107] = { offset = (Room06BObjectPayload & $FFFF) }
  [108] = { offset = (Room06CObjectPayload & $FFFF) }
  [109] = { offset = (WaterPalaceRoom6DHeader.tileset_parameters & $FFFF) }
  [110] = { offset = (Room06EObjectPayload & $FFFF) }
  [111] = { offset = (Room06FObjectPayload & $FFFF) }
  [112] = { offset = (Room070ObjectPayload & $FFFF) }
  [113] = { offset = (Room071ObjectPayload & $FFFF) }
  [114] = { offset = (Room072ObjectPayload & $FFFF) }
  [115] = { offset = (Room073ObjectPayload & $FFFF) }
  [116] = { offset = (Room074ObjectPayload & $FFFF) }
  [117] = { offset = (Room075ObjectPayload & $FFFF) }
  [118] = { offset = (Room076ObjectPayload & $FFFF) }
  [119] = { offset = (Room077ObjectPayload & $FFFF) }
  [120] = { offset = (Room078ObjectPayload & $FFFF) }
  [121] = { offset = (Room079ObjectPayload & $FFFF) }
  [122] = { offset = (Room07AObjectPayload & $FFFF) }
  [123] = { offset = (Room07BObjectPayload & $FFFF) }
  [124] = { offset = (Room07CObjectPayload & $FFFF) }
  [125] = { offset = (Room07DObjectPayload & $FFFF) }
  [126] = { offset = (Room07EObjectPayload & $FFFF) }
  [127] = { offset = (Room07FObjectPayload & $FFFF) }
  [128] = { offset = (Room080ObjectPayload & $FFFF) }
  [129] = { offset = (RoomHeader0081Potos & $FFFF) }
  [130] = { offset = (RoomHeader0082Potos & $FFFF) }
  [131] = { offset = (RoomHeader0083Potos & $FFFF) }
  [132] = { offset = (Room0084Header & $FFFF) }
  [133] = { offset = (Room085ObjectPayload & $FFFF) }
  [134] = { offset = (Room086ObjectPayload & $FFFF) }
  [135] = { offset = (WaterPalaceRoom87Header & $FFFF) }
  [136] = { offset = (WaterPalaceRoom88Header & $FFFF) }
  [137] = { offset = (WaterPalaceRoom89Header & $FFFF) }
  [138] = { offset = (Room008AHeader & $FFFF) }
  [139] = { offset = (WaterPalaceRoom8BHeader & $FFFF) }
  [140] = { offset = (Room008CHeader & $FFFF) }
  [141] = { offset = (Room08EObjectPayload & $FFFF) }
  [142] = { offset = (Room08EObjectPayload & $FFFF) }
  [143] = { offset = (Room08FObjectPayload & $FFFF) }
  [144] = { offset = (Room090ObjectPayload & $FFFF) }
  [145] = { offset = (Room091ObjectPayload & $FFFF) }
  [146] = { offset = (Room092ObjectPayload & $FFFF) }
  [147] = { offset = (Room093ObjectPayload & $FFFF) }
  [148] = { offset = (Room094ObjectPayload & $FFFF) }
  [149] = { offset = (Room095ObjectPayload & $FFFF) }
  [150] = { offset = (Room096ObjectPayload & $FFFF) }
  [151] = { offset = (Room097ObjectPayload & $FFFF) }
  [152] = { offset = (Room098ObjectPayload & $FFFF) }
  [153] = { offset = (Room099ObjectPayload & $FFFF) }
  [154] = { offset = (Room09BObjectPayload & $FFFF) }
  [155] = { offset = (Room09BObjectPayload & $FFFF) }
  [156] = { offset = (Room09CObjectPayload & $FFFF) }
  [157] = { offset = (Room09DObjectPayload & $FFFF) }
  [158] = { offset = (Room09EObjectPayload & $FFFF) }
  [159] = { offset = (RoomHeader009FPotos & $FFFF) }
  [160] = { offset = (Room00A0Header & $FFFF) }
  [161] = { offset = (Room0A1ObjectPayload & $FFFF) }
  [162] = { offset = (Room0A2ObjectPayload & $FFFF) }
  [163] = { offset = (Room0A3ObjectPayload & $FFFF) }
  [164] = { offset = (Room0A4ObjectPayload & $FFFF) }
  [165] = { offset = (Room0A5ObjectPayload & $FFFF) }
  [166] = { offset = (Room0A6ObjectPayload & $FFFF) }
  [167] = { offset = (Room0A7ObjectPayload & $FFFF) }
  [168] = { offset = (Room0A8ObjectPayload & $FFFF) }
  [169] = { offset = (Room0AAObjectPayload & $FFFF) }
  [170] = { offset = (Room0AAObjectPayload & $FFFF) }
  [171] = { offset = (Room0ABObjectPayload & $FFFF) }
  [172] = { offset = (Room0B0ObjectPayload & $FFFF) }
  [173] = { offset = (Room0B0ObjectPayload & $FFFF) }
  [174] = { offset = (Room0B0ObjectPayload & $FFFF) }
  [175] = { offset = (Room0B0ObjectPayload & $FFFF) }
  [176] = { offset = (Room0B0ObjectPayload & $FFFF) }
  [177] = { offset = (Room0B1ObjectPayload & $FFFF) }
  [178] = { offset = (Room0B2ObjectPayload & $FFFF) }
  [179] = { offset = (Room0B3ObjectPayload & $FFFF) }
  [180] = { offset = (Room0B4ObjectPayload & $FFFF) }
  [181] = { offset = (Room0C2ObjectPayload & $FFFF) }
  [182] = { offset = (Room0C2ObjectPayload & $FFFF) }
  [183] = { offset = (Room0C2ObjectPayload & $FFFF) }
  [184] = { offset = (Room0C2ObjectPayload & $FFFF) }
  [185] = { offset = (Room0C2ObjectPayload & $FFFF) }
  [186] = { offset = (Room0C2ObjectPayload & $FFFF) }
  [187] = { offset = (Room0C2ObjectPayload & $FFFF) }
  [188] = { offset = (Room0C2ObjectPayload & $FFFF) }
  [189] = { offset = (Room0C2ObjectPayload & $FFFF) }
  [190] = { offset = (Room0C2ObjectPayload & $FFFF) }
  [191] = { offset = (Room0C2ObjectPayload & $FFFF) }
  [192] = { offset = (Room0C2ObjectPayload & $FFFF) }
  [193] = { offset = (Room0C2ObjectPayload & $FFFF) }
  [194] = { offset = (Room0C2ObjectPayload & $FFFF) }
  [195] = { offset = (Room0C3ObjectPayload & $FFFF) }
  [196] = { offset = (Room0C4ObjectPayload & $FFFF) }
  [197] = { offset = (Room0C5ObjectPayload & $FFFF) }
  [198] = { offset = (Room0C6ObjectPayload & $FFFF) }
  [199] = { offset = (Room0C7ObjectPayload & $FFFF) }
  [200] = { offset = (Room0C8ObjectPayload & $FFFF) }
  [201] = { offset = (Room0C9ObjectPayload & $FFFF) }
  [202] = { offset = (Room0CAObjectPayload & $FFFF) }
  [203] = { offset = (Room0CBObjectPayload & $FFFF) }
  [204] = { offset = (Room0CCObjectPayload & $FFFF) }
  [205] = { offset = (Room0CDObjectPayload & $FFFF) }
  [206] = { offset = (Room0CEObjectPayload & $FFFF) }
  [207] = { offset = (Room0CFObjectPayload & $FFFF) }
  [208] = { offset = (Room0D0ObjectPayload & $FFFF) }
  [209] = { offset = (Room0D1ObjectPayload & $FFFF) }
  [210] = { offset = (Room0D2Header & $FFFF) }
  [211] = { offset = (Room0D3ObjectPayload & $FFFF) }
  [212] = { offset = (Room0D4ObjectPayload & $FFFF) }
  [213] = { offset = (Room0D5ObjectPayload & $FFFF) }
  [214] = { offset = (Room0D6ObjectPayload & $FFFF) }
  [215] = { offset = (Room0D7ObjectPayload & $FFFF) }
  [216] = { offset = (Room0D8ObjectPayload & $FFFF) }
  [217] = { offset = (Room0D9ObjectPayload & $FFFF) }
  [218] = { offset = (Room0DAObjectPayload & $FFFF) }
  [219] = { offset = (Room0DBObjectPayload & $FFFF) }
  [220] = { offset = (Room0DCObjectPayload & $FFFF) }
  [221] = { offset = (Room0DDHeader & $FFFF) }
  [222] = { offset = (Room0DEObjectPayload & $FFFF) }
  [223] = { offset = (Room0DFObjectPayload & $FFFF) }
  [224] = { offset = (Room0E0ObjectPayload & $FFFF) }
  [225] = { offset = (Room0E1ObjectPayload & $FFFF) }
  [226] = { offset = (Room0E2ObjectPayload & $FFFF) }
  [227] = { offset = (Room0E3ObjectPayload & $FFFF) }
  [228] = { offset = (Room0E4ObjectPayload & $FFFF) }
  [229] = { offset = (Room0E5ObjectPayload & $FFFF) }
  [230] = { offset = (Room0E6ObjectPayload & $FFFF) }
  [231] = { offset = (Room0E7ObjectPayload & $FFFF) }
  [232] = { offset = (Room0E8ObjectPayload & $FFFF) }
  [233] = { offset = (Room0E9ObjectPayload & $FFFF) }
  [234] = { offset = (Room0EAObjectPayload & $FFFF) }
  [235] = { offset = (Room0EBObjectPayload & $FFFF) }
  [236] = { offset = (Room0ECObjectPayload & $FFFF) }
  [237] = { offset = (Room0EDObjectPayload & $FFFF) }
  [238] = { offset = (Room0EEObjectPayload & $FFFF) }
  [239] = { offset = (Room0F0ObjectPayload & $FFFF) }
  [240] = { offset = (Room0F0ObjectPayload & $FFFF) }
  [241] = { offset = (Room0F1ObjectPayload & $FFFF) }
  [242] = { offset = (Room0F4ObjectPayload & $FFFF) }
  [243] = { offset = (Room0F4ObjectPayload & $FFFF) }
  [244] = { offset = (Room0F4ObjectPayload & $FFFF) }
  [245] = { offset = (Room0F5ObjectPayload & $FFFF) }
  [246] = { offset = (Room0F6ObjectPayload & $FFFF) }
  [247] = { offset = (Room0F8ObjectPayload & $FFFF) }
  [248] = { offset = (Room0F8ObjectPayload & $FFFF) }
  [249] = { offset = (Room0F9ObjectPayload & $FFFF) }
  [250] = { offset = (Room0FAObjectPayload & $FFFF) }
  [251] = { offset = (Room0FBObjectPayload & $FFFF) }
  [252] = { offset = (Room0FDObjectPayload & $FFFF) }
  [253] = { offset = (Room0FDObjectPayload & $FFFF) }
  [254] = { offset = (Room0FFObjectPayload & $FFFF) }
  [255] = { offset = (Room0FFObjectPayload & $FFFF) }
  [256] = { offset = (Room100ObjectPayload & $FFFF) }
  [257] = { offset = (RoomHeader0101Potos & $FFFF) }
  [258] = { offset = (RoomHeader0102Potos & $FFFF) }
  [259] = { offset = (RoomHeader0103Potos & $FFFF) }
  [260] = { offset = (RoomHeader0104PotosPit & $FFFF) }
  [261] = { offset = (Room105ObjectPayload & $FFFF) }
  [262] = { offset = (Room106ObjectPayload & $FFFF) }
  [263] = { offset = (Room107ObjectPayload & $FFFF) }
  [264] = { offset = (Room108ObjectPayload & $FFFF) }
  [265] = { offset = (Room109ObjectPayload & $FFFF) }
  [266] = { offset = (Room10AObjectPayload & $FFFF) }
  [267] = { offset = (Room10BObjectPayload & $FFFF) }
  [268] = { offset = (Room10CObjectPayload & $FFFF) }
  [269] = { offset = (Room010DHeader.tileset_parameters & $FFFF) }
  [270] = { offset = (Room10EObjectPayload & $FFFF) }
  [271] = { offset = (Room10FObjectPayload & $FFFF) }
  [272] = { offset = (Room111ObjectPayload & $FFFF) }
  [273] = { offset = (Room111ObjectPayload & $FFFF) }
  [274] = { offset = (Room112ObjectPayload & $FFFF) }
  [275] = { offset = (WaterPalaceRoom113Header.tileset_parameters & $FFFF) }
  [276] = { offset = (Room0114Header.tileset_parameters & $FFFF) }
  [277] = { offset = (WaterPalaceRoom115Header.tileset_parameters & $FFFF) }
  [278] = { offset = (UndineRoom0116Header.tileset_parameters & $FFFF) }
  [279] = { offset = (Room117ObjectPayload & $FFFF) }
  [280] = { offset = (Room118Header & $FFFF) }
  [281] = { offset = (Room119Header & $FFFF) }
  [282] = { offset = (Room11AObjectPayload & $FFFF) }
  [283] = { offset = (Room11BObjectPayload & $FFFF) }
  [284] = { offset = (Room11CObjectPayload & $FFFF) }
  [285] = { offset = (Room11DObjectPayload & $FFFF) }
  [286] = { offset = (Room11EObjectPayload & $FFFF) }
  [287] = { offset = (Room11FObjectPayload & $FFFF) }
  [288] = { offset = (Room120ObjectPayload & $FFFF) }
  [289] = { offset = (Room121ObjectPayload & $FFFF) }
  [290] = { offset = (Room122ObjectPayload & $FFFF) }
  [291] = { offset = (Room0123Header.tileset_parameters & $FFFF) }
  [292] = { offset = (Room124ObjectPayload & $FFFF) }
  [293] = { offset = (Room125ObjectPayload & $FFFF) }
  [294] = { offset = (Room126ObjectPayload & $FFFF) }
  [295] = { offset = (Room127ObjectPayload & $FFFF) }
  [296] = { offset = (Room128ObjectPayload & $FFFF) }
  [297] = { offset = (Room129ObjectPayload & $FFFF) }
  [298] = { offset = (Room12AObjectPayload & $FFFF) }
  [299] = { offset = (Room12BObjectPayload & $FFFF) }
  [300] = { offset = (Room12CObjectPayload & $FFFF) }
  [301] = { offset = (Room12DObjectPayload & $FFFF) }
  [302] = { offset = (Room12EObjectPayload & $FFFF) }
  [303] = { offset = (Room12FObjectPayload & $FFFF) }
  [304] = { offset = (Room130ObjectPayload & $FFFF) }
  [305] = { offset = (Room131ObjectPayload & $FFFF) }
  [306] = { offset = (Room132ObjectPayload & $FFFF) }
  [307] = { offset = (Room133ObjectPayload & $FFFF) }
  [308] = { offset = (Room134ObjectPayload & $FFFF) }
  [309] = { offset = (Room135ObjectPayload & $FFFF) }
  [310] = { offset = (Room136ObjectPayload & $FFFF) }
  [311] = { offset = (Room137ObjectPayload & $FFFF) }
  [312] = { offset = (Room0138Header.tileset_parameters & $FFFF) }
  [313] = { offset = (Room0139Header.tileset_parameters & $FFFF) }
  [314] = { offset = (Room013AHeader.tileset_parameters & $FFFF) }
  [315] = { offset = (Room13BObjectPayload & $FFFF) }
  [316] = { offset = (Room13CObjectPayload & $FFFF) }
  [317] = { offset = (Room13DObjectPayload & $FFFF) }
  [318] = { offset = (Room13EObjectPayload & $FFFF) }
  [319] = { offset = (Room13FObjectPayload & $FFFF) }
  [320] = { offset = (Room140ObjectPayload & $FFFF) }
  [321] = { offset = (Room141ObjectPayload & $FFFF) }
  [322] = { offset = (Room142ObjectPayload & $FFFF) }
  [323] = { offset = (Room143ObjectPayload & $FFFF) }
  [324] = { offset = (Room144ObjectPayload & $FFFF) }
  [325] = { offset = (Room145ObjectPayload & $FFFF) }
  [326] = { offset = (Room146ObjectPayload & $FFFF) }
  [327] = { offset = (Room147ObjectPayload & $FFFF) }
  [328] = { offset = (Room148ObjectPayload & $FFFF) }
  [329] = { offset = (Room149ObjectPayload & $FFFF) }
  [330] = { offset = (Room14AObjectPayload & $FFFF) }
  [331] = { offset = (Room14BObjectPayload & $FFFF) }
  [332] = { offset = (Room14CObjectPayload & $FFFF) }
  [333] = { offset = (Room14DObjectPayload & $FFFF) }
  [334] = { offset = (Room14FObjectPayload & $FFFF) }
  [335] = { offset = (Room14FObjectPayload & $FFFF) }
  [336] = { offset = (Room150ObjectPayload & $FFFF) }
  [337] = { offset = (Room151ObjectPayload & $FFFF) }
  [338] = { offset = (Room152ObjectPayload & $FFFF) }
  [339] = { offset = (Room153ObjectPayload & $FFFF) }
  [340] = { offset = (Room154ObjectPayload & $FFFF) }
  [341] = { offset = (Room155ObjectPayload & $FFFF) }
  [342] = { offset = (Room156ObjectPayload & $FFFF) }
  [343] = { offset = (Room157ObjectPayload & $FFFF) }
  [344] = { offset = (Room158ObjectPayload & $FFFF) }
  [345] = { offset = (Room159ObjectPayload & $FFFF) }
  [346] = { offset = (Room15AObjectPayload & $FFFF) }
  [347] = { offset = (Room15BObjectPayload & $FFFF) }
  [348] = { offset = (Room15CObjectPayload & $FFFF) }
  [349] = { offset = (Room15DObjectPayload & $FFFF) }
  [350] = { offset = (Room15EObjectPayload & $FFFF) }
  [351] = { offset = (Room15FObjectPayload & $FFFF) }
  [352] = { offset = (Room160ObjectPayload & $FFFF) }
  [353] = { offset = (Room161ObjectPayload & $FFFF) }
  [354] = { offset = (Room162ObjectPayload & $FFFF) }
  [355] = { offset = (Room163ObjectPayload & $FFFF) }
  [356] = { offset = (Room164ObjectPayload & $FFFF) }
  [357] = { offset = (Room165ObjectPayload & $FFFF) }
  [358] = { offset = (Room166ObjectPayload & $FFFF) }
  [359] = { offset = (Room167ObjectPayload & $FFFF) }
  [360] = { offset = (Room168ObjectPayload & $FFFF) }
  [361] = { offset = (Room169ObjectPayload & $FFFF) }
  [362] = { offset = (Room16AObjectPayload & $FFFF) }
  [363] = { offset = (Room16BObjectPayload & $FFFF) }
  [364] = { offset = (Room16CObjectPayload & $FFFF) }
  [365] = { offset = (Room16DObjectPayload & $FFFF) }
  [366] = { offset = (Room16FObjectPayload & $FFFF) }
  [367] = { offset = (Room16FObjectPayload & $FFFF) }
  [368] = { offset = (Room170ObjectPayload & $FFFF) }
  [369] = { offset = (Room171ObjectPayload & $FFFF) }
  [370] = { offset = (Room172ObjectPayload & $FFFF) }
  [371] = { offset = (Room173ObjectPayload & $FFFF) }
  [372] = { offset = (Room174ObjectPayload & $FFFF) }
  [373] = { offset = (Room175ObjectPayload & $FFFF) }
  [374] = { offset = (Room176ObjectPayload & $FFFF) }
  [375] = { offset = (Room177ObjectPayload & $FFFF) }
  [376] = { offset = (Room178ObjectPayload & $FFFF) }
  [377] = { offset = (Room179ObjectPayload & $FFFF) }
  [378] = { offset = (Room17AObjectPayload & $FFFF) }
  [379] = { offset = (Room17BObjectPayload & $FFFF) }
  [380] = { offset = (Room17CObjectPayload & $FFFF) }
  [381] = { offset = (Room17DObjectPayload & $FFFF) }
  [382] = { offset = (Room17EObjectPayload & $FFFF) }
  [383] = { offset = (Room17FObjectPayload & $FFFF) }
  [384] = { offset = (Room180ObjectPayload & $FFFF) }
  [385] = { offset = (Room181ObjectPayload & $FFFF) }
  [386] = { offset = (Room182ObjectPayload & $FFFF) }
  [387] = { offset = (Room183ObjectPayload & $FFFF) }
  [388] = { offset = (Room184ObjectPayload & $FFFF) }
  [389] = { offset = (Room185ObjectPayload & $FFFF) }
  [390] = { offset = (Room186ObjectPayload & $FFFF) }
  [391] = { offset = (Room187ObjectPayload & $FFFF) }
  [392] = { offset = (Room189ObjectPayload & $FFFF) }
  [393] = { offset = (Room189ObjectPayload & $FFFF) }
  [394] = { offset = (Room18AObjectPayload & $FFFF) }
  [395] = { offset = (Room18BObjectPayload & $FFFF) }
  [396] = { offset = (Room18CObjectPayload & $FFFF) }
  [397] = { offset = (Room190ObjectPayload & $FFFF) }
  [398] = { offset = (Room190ObjectPayload & $FFFF) }
  [399] = { offset = (Room190ObjectPayload & $FFFF) }
  [400] = { offset = (Room190ObjectPayload & $FFFF) }
  [401] = { offset = (Room191ObjectPayload & $FFFF) }
  [402] = { offset = (Room192ObjectPayload & $FFFF) }
  [403] = { offset = (Room193ObjectPayload & $FFFF) }
  [404] = { offset = (Room194ObjectPayload & $FFFF) }
  [405] = { offset = (Room195ObjectPayload & $FFFF) }
  [406] = { offset = (Room196ObjectPayload & $FFFF) }
  [407] = { offset = (Room197ObjectPayload & $FFFF) }
  [408] = { offset = (Room198ObjectPayload & $FFFF) }
  [409] = { offset = (Room199ObjectPayload & $FFFF) }
  [410] = { offset = (Room19AObjectPayload & $FFFF) }
  [411] = { offset = (Room19CObjectPayload & $FFFF) }
  [412] = { offset = (Room19CObjectPayload & $FFFF) }
  [413] = { offset = (Room19DObjectPayload & $FFFF) }
  [414] = { offset = (Room19EObjectPayload & $FFFF) }
  [415] = { offset = (Room19FObjectPayload & $FFFF) }
  [416] = { offset = (Room1A0ObjectPayload & $FFFF) }
  [417] = { offset = (Room1A1ObjectPayload & $FFFF) }
  [418] = { offset = (Room1A2ObjectPayload & $FFFF) }
  [419] = { offset = (Room1A3ObjectPayload & $FFFF) }
  [420] = { offset = (Room1A4ObjectPayload & $FFFF) }
  [421] = { offset = (Room1A5ObjectPayload & $FFFF) }
  [422] = { offset = (Room1A6ObjectPayload & $FFFF) }
  [423] = { offset = (Room1A7ObjectPayload & $FFFF) }
  [424] = { offset = (Room1A8ObjectPayload & $FFFF) }
  [425] = { offset = (Room1A9ObjectPayload & $FFFF) }
  [426] = { offset = (Room1AAObjectPayload & $FFFF) }
  [427] = { offset = (Room1ACObjectPayload & $FFFF) }
  [428] = { offset = (Room1ACObjectPayload & $FFFF) }
  [429] = { offset = (Room1AEObjectPayload & $FFFF) }
  [430] = { offset = (Room1AEObjectPayload & $FFFF) }
  [431] = { offset = (Room1AFObjectPayload & $FFFF) }
  [432] = { offset = (Room1B0ObjectPayload & $FFFF) }
  [433] = { offset = (Room1B1ObjectPayload & $FFFF) }
  [434] = { offset = (Room1B2ObjectPayload & $FFFF) }
  [435] = { offset = (Room1B3ObjectPayload & $FFFF) }
  [436] = { offset = (Room1B4ObjectPayload & $FFFF) }
  [437] = { offset = (Room1BCHeader & $FFFF) }
  [438] = { offset = (Room1BCHeader & $FFFF) }
  [439] = { offset = (Room1BCHeader & $FFFF) }
  [440] = { offset = (Room1BCHeader & $FFFF) }
  [441] = { offset = (Room1BCHeader & $FFFF) }
  [442] = { offset = (Room1BCHeader & $FFFF) }
  [443] = { offset = (Room1BCHeader & $FFFF) }
  [444] = { offset = (Room1BCHeader & $FFFF) }
  [445] = { offset = (Room1BDHeader & $FFFF) }
  [446] = { offset = (Room1BEHeader & $FFFF) }
  [447] = { offset = (Room1C0ObjectPayload & $FFFF) }
  [448] = { offset = (Room1C0ObjectPayload & $FFFF) }
  [449] = { offset = (Room1C1ObjectPayload & $FFFF) }
  [450] = { offset = (Room1E8ObjectPayload & $FFFF) }
  [451] = { offset = (Room1E8ObjectPayload & $FFFF) }
  [452] = { offset = (Room1E8ObjectPayload & $FFFF) }
  [453] = { offset = (Room1E8ObjectPayload & $FFFF) }
  [454] = { offset = (Room1E8ObjectPayload & $FFFF) }
  [455] = { offset = (Room1E8ObjectPayload & $FFFF) }
  [456] = { offset = (Room1E8ObjectPayload & $FFFF) }
  [457] = { offset = (Room1E8ObjectPayload & $FFFF) }
  [458] = { offset = (Room1E8ObjectPayload & $FFFF) }
  [459] = { offset = (Room1E8ObjectPayload & $FFFF) }
  [460] = { offset = (Room1E8ObjectPayload & $FFFF) }
  [461] = { offset = (Room1E8ObjectPayload & $FFFF) }
  [462] = { offset = (Room1E8ObjectPayload & $FFFF) }
  [463] = { offset = (Room1E8ObjectPayload & $FFFF) }
  [464] = { offset = (Room1E8ObjectPayload & $FFFF) }
  [465] = { offset = (Room1E8ObjectPayload & $FFFF) }
  [466] = { offset = (Room1E8ObjectPayload & $FFFF) }
  [467] = { offset = (Room1E8ObjectPayload & $FFFF) }
  [468] = { offset = (Room1E8ObjectPayload & $FFFF) }
  [469] = { offset = (Room1E8ObjectPayload & $FFFF) }
  [470] = { offset = (Room1E8ObjectPayload & $FFFF) }
  [471] = { offset = (Room1E8ObjectPayload & $FFFF) }
  [472] = { offset = (Room1E8ObjectPayload & $FFFF) }
  [473] = { offset = (Room1E8ObjectPayload & $FFFF) }
  [474] = { offset = (Room1E8ObjectPayload & $FFFF) }
  [475] = { offset = (Room1E8ObjectPayload & $FFFF) }
  [476] = { offset = (Room1E8ObjectPayload & $FFFF) }
  [477] = { offset = (Room1E8ObjectPayload & $FFFF) }
  [478] = { offset = (Room1E8ObjectPayload & $FFFF) }
  [479] = { offset = (Room1E8ObjectPayload & $FFFF) }
  [480] = { offset = (Room1E8ObjectPayload & $FFFF) }
  [481] = { offset = (Room1E8ObjectPayload & $FFFF) }
  [482] = { offset = (Room1E8ObjectPayload & $FFFF) }
  [483] = { offset = (Room1E8ObjectPayload & $FFFF) }
  [484] = { offset = (Room1E8ObjectPayload & $FFFF) }
  [485] = { offset = (Room1E8ObjectPayload & $FFFF) }
  [486] = { offset = (Room1E8ObjectPayload & $FFFF) }
  [487] = { offset = (Room1E8ObjectPayload & $FFFF) }
  [488] = { offset = (Room1E8ObjectPayload & $FFFF) }
  [489] = { offset = (Room1E9ObjectPayload & $FFFF) }
  [490] = { offset = (Room01EFHeader & $FFFF) }
  [491] = { offset = (Room01EFHeader & $FFFF) }
  [492] = { offset = (Room01EFHeader & $FFFF) }
  [493] = { offset = (Room01EFHeader & $FFFF) }
  [494] = { offset = (Room01EFHeader & $FFFF) }
  [495] = { offset = (Room01EFHeader.tileset_parameters & $FFFF) }
  [496] = { offset = (TerminalRoomHeader & $FFFF) }
  [497] = { offset = (TerminalRoomHeader & $FFFF) }
  [498] = { offset = (TerminalRoomHeader & $FFFF) }
  [499] = { offset = (TerminalRoomHeader & $FFFF) }
  [500] = { offset = (TerminalRoomHeader & $FFFF) }
  [501] = { offset = (TerminalRoomHeader & $FFFF) }
  [502] = { offset = (TerminalRoomHeader & $FFFF) }
  [503] = { offset = (TerminalRoomHeader & $FFFF) }
  [504] = { offset = (TerminalRoomHeader & $FFFF) }
  [505] = { offset = (TerminalRoomHeader & $FFFF) }
  [506] = { offset = (TerminalRoomHeader & $FFFF) }
  [507] = { offset = (TerminalRoomHeader & $FFFF) }
  [508] = { offset = (TerminalRoomHeader & $FFFF) }
  [509] = { offset = (TerminalRoomHeader & $FFFF) }
  [510] = { offset = (TerminalRoomHeader & $FFFF) }
  [511] = { offset = (TerminalRoomHeader & $FFFF) }
endDataStructs

RoomObjectTerminalLookahead:
  dw $FFFF

RoomObjectDirectoryTrailingPadding:
  db $FF, $FF, $FF, $FF, $FF, $FF

Room0F4ConditionalPiecePayload:
  ; Mana Fortress Buffy arena assembly.
  includeAsset("../assets/rooms/room-00f4.json", "som.room", section: "assembly", preview: "../assets/rooms/room-00f4.preview.json")

Room0F5ConditionalPiecePayload:
  ; Finale room ($00F5): assembly.
  includeAsset("../assets/rooms/room-00f5.json", "som.room", section: "assembly", preview: "../assets/rooms/room-00f5.preview.json")

Room0F6ConditionalPiecePayload:
  ; Finale room ($00F6): assembly.
  includeAsset("../assets/rooms/room-00f6.json", "som.room", section: "assembly", preview: "../assets/rooms/room-00f6.preview.json")

Room0F8ConditionalPiecePayload:
  ; Mana Fortress first interior floor assembly.
  includeAsset("../assets/rooms/room-00f8.json", "som.room", section: "assembly", preview: "../assets/rooms/room-00f8.preview.json")

Room0F9ConditionalPiecePayload:
  ; Mana Fortress second interior floor assembly.
  includeAsset("../assets/rooms/room-00f9.json", "som.room", section: "assembly", preview: "../assets/rooms/room-00f9.preview.json")

Room0FAConditionalPiecePayload:
  ; Mana Fortress third interior floor assembly.
  includeAsset("../assets/rooms/room-00fa.json", "som.room", section: "assembly", preview: "../assets/rooms/room-00fa.preview.json")

Room0FBConditionalPiecePayload:
  ; Finale room ($00FB): assembly.
  includeAsset("../assets/rooms/room-00fb.json", "som.room", section: "assembly", preview: "../assets/rooms/room-00fb.preview.json")

Room0FDConditionalPiecePayload:
  ; Finale room ($00FD): assembly.
  includeAsset("../assets/rooms/room-00fd.json", "som.room", section: "assembly", preview: "../assets/rooms/room-00fd.preview.json")

Room0FFConditionalPiecePayload:
  ; Mana Fortress exterior landing map-piece placements.
  includeAsset("../assets/rooms/room-00ff.json", "som.room", section: "assembly", preview: "../assets/rooms/room-00ff.preview.json")

Room100ConditionalPiecePayload:
  ; Opening bridge and waterfall ($0100): map pieces.
  includeAsset("../assets/rooms/room-0100.json", "som.room", section: "assembly", preview: "../assets/rooms/room-0100.preview.json")

Room101ConditionalPiecePayload:
  ; Potos shared interior ($0101): map pieces.
  includeAsset("../assets/rooms/room-0101.json", "som.room", section: "assembly", preview: "../assets/rooms/room-0101.preview.json")

Room102ConditionalPiecePayload:
  ; Potos Elder house ($0102): map pieces.
  includeAsset("../assets/rooms/room-0102.json", "som.room", section: "assembly", preview: "../assets/rooms/room-0102.preview.json")

Room103ConditionalPiecePayload:
  ; Potos inn ($0103): map pieces.
  includeAsset("../assets/rooms/room-0103.json", "som.room", section: "assembly", preview: "../assets/rooms/room-0103.preview.json")

Room104ConditionalPiecePayload:
  ; Mantis Ant pit ($0104): map pieces.
  includeAsset("../assets/rooms/room-0104.json", "som.room", section: "assembly", preview: "../assets/rooms/room-0104.preview.json")

Room105ConditionalPiecePayload:
  ; Pandora shared house and shop interiors ($0105): map pieces.
  includeAsset("../assets/rooms/room-0105.json", "som.room", section: "assembly", preview: "../assets/rooms/room-0105.preview.json")

Room106ConditionalPiecePayload:
  ; Pandora inn ($0106): map pieces.
  includeAsset("../assets/rooms/room-0106.json", "som.room", section: "assembly", preview: "../assets/rooms/room-0106.preview.json")

Room107ConditionalPiecePayload:
  ; Girl's house ($0107): map pieces.
  includeAsset("../assets/rooms/room-0107.json", "som.room", section: "assembly", preview: "../assets/rooms/room-0107.preview.json")

Room108ConditionalPiecePayload:
  ; Pandora castle entrance hall ($0108): map pieces.
  includeAsset("../assets/rooms/room-0108.json", "som.room", section: "assembly", preview: "../assets/rooms/room-0108.preview.json")

Room109ConditionalPiecePayload:
  ; Pandora castle corridors ($0109): map pieces.
  includeAsset("../assets/rooms/room-0109.json", "som.room", section: "assembly", preview: "../assets/rooms/room-0109.preview.json")

Room10AConditionalPiecePayload:
  ; Pandora castle noble quarters ($010A): map pieces.
  includeAsset("../assets/rooms/room-010a.json", "som.room", section: "assembly", preview: "../assets/rooms/room-010a.preview.json")

Room10BConditionalPiecePayload:
  ; Pandora castle side chamber ($010B): map pieces.
  includeAsset("../assets/rooms/room-010b.json", "som.room", section: "assembly", preview: "../assets/rooms/room-010b.preview.json")

Room10CConditionalPiecePayload:
  ; Pandora castle treasury ($010C): map pieces.
  includeAsset("../assets/rooms/room-010c.json", "som.room", section: "assembly", preview: "../assets/rooms/room-010c.preview.json")

Room10DLayerMarker00:
  ; Room $010D map-piece placements.
  includeAsset("../assets/rooms/room-010d.json", "som.room", section: "assembly", preview: "../assets/rooms/room-010d.preview.json",
    symbols: {
      Room10DLayerMarker09: { region: "Room10DLayerMarker09", offset: 46, size: 0 }
    })

Room10EConditionalPiecePayload:
  ; desert-2 capture review route, room 010E ($010E): map pieces.
  includeAsset("../assets/rooms/room-010e.json", "som.room", section: "assembly", preview: "../assets/rooms/room-010e.preview.json")

Room10FConditionalPiecePayload:
  ; desert-2 capture review route, room 010F ($010F): map pieces.
  includeAsset("../assets/rooms/room-010f.json", "som.room", section: "assembly", preview: "../assets/rooms/room-010f.preview.json")

Room111ConditionalPiecePayload:
  ; Wind Palace altar and Grandpa ($0111): map pieces.
  includeAsset("../assets/rooms/room-0111.json", "som.room", section: "assembly", preview: "../assets/rooms/room-0111.preview.json")

Room112ConditionalPiecePayload:
  ; boss-snake: scene research route, room 0112 ($0112): map pieces.
  includeAsset("../assets/rooms/room-0112.json", "som.room", section: "assembly", preview: "../assets/rooms/room-0112.preview.json")

Room113LayerMarker00:
  ; Room $0113 map-piece placements.
  includeAsset("../assets/rooms/room-0113.json", "som.room", section: "assembly", preview: "../assets/rooms/room-0113.preview.json",
    symbols: {
      Room113LayerMarker02: { region: "Room113LayerMarker02", offset: 11, size: 0 }
    })

Room114LayerMarker00:
  ; Room $0114 map-piece placements.
  includeAsset("../assets/rooms/room-0114.json", "som.room", section: "assembly", preview: "../assets/rooms/room-0114.preview.json",
    symbols: {
      Room114LayerMarker01: { region: "Room114LayerMarker01", offset: 6, size: 0 }
    })

Room115LayerMarker00:
  ; Room $0115 map-piece placements.
  includeAsset("../assets/rooms/room-0115.json", "som.room", section: "assembly", preview: "../assets/rooms/room-0115.preview.json",
    symbols: {
      Room115ConditionalPiece00: { region: "Room115ConditionalPiece00", offset: 1, size: 0 },
      Room115LayerMarker03: { region: "Room115LayerMarker03", offset: 16, size: 0 },
      Room115ConditionalPiece03: { region: "Room115ConditionalPiece03", offset: 17, size: 0 }
    })

UndineRoom0116Layer1Marker:
  ; Room $0116 map-piece placements.
  includeAsset("../assets/rooms/room-0116.json", "som.room", section: "assembly", preview: "../assets/rooms/room-0116.preview.json")

Room117ConditionalPiecePayload:
  ; Neko's shop interior ($0117): map pieces.
  includeAsset("../assets/rooms/room-0117.json", "som.room", section: "assembly", preview: "../assets/rooms/room-0117.preview.json")

Room118LayerMarker00:
  ; Room $0118 map-piece placements.
  includeAsset("../assets/rooms/room-0118.json", "som.room", section: "assembly", preview: "../assets/rooms/room-0118.preview.json",
    symbols: {
      Room118ConditionalPiece00: { region: "Room118ConditionalPiece00", offset: 1, size: 0 },
      Room118LayerMarker01: { region: "Room118LayerMarker01", offset: 6, size: 0 },
      Room118ConditionalPiece01: { region: "Room118ConditionalPiece01", offset: 7, size: 0 }
    })

Room119LayerMarker00:
  ; Room $0119 map-piece placements.
  includeAsset("../assets/rooms/room-0119.json", "som.room", section: "assembly", preview: "../assets/rooms/room-0119.preview.json",
    symbols: {
      Room119ConditionalPiece00: { region: "Room119ConditionalPiece00", offset: 1, size: 0 },
      Room119LayerMarker01: { region: "Room119LayerMarker01", offset: 6, size: 0 },
      Room119ConditionalPiece01: { region: "Room119ConditionalPiece01", offset: 7, size: 0 }
    })

Room11AConditionalPiecePayload:
  ; matango-cave-entry: scene research route, room 011A ($011A): map pieces.
  includeAsset("../assets/rooms/room-011a.json", "som.room", section: "assembly", preview: "../assets/rooms/room-011a.preview.json")

Room11BConditionalPiecePayload:
  ; Pandora King's room ($011B): map pieces.
  includeAsset("../assets/rooms/room-011b.json", "som.room", section: "assembly", preview: "../assets/rooms/room-011b.preview.json")

Room11CConditionalPiecePayload:
  ; Sleeping goblins cave ($011C): map pieces.
  includeAsset("../assets/rooms/room-011c.json", "som.room", section: "assembly", preview: "../assets/rooms/room-011c.preview.json")

Room11DConditionalPiecePayload:
  ; Gaia Navel chest and switch ($011D): map pieces.
  includeAsset("../assets/rooms/room-011d.json", "som.room", section: "assembly", preview: "../assets/rooms/room-011d.preview.json")

Room11EConditionalPiecePayload:
  ; Gaia Navel bomb chest and switch ($011E): map pieces.
  includeAsset("../assets/rooms/room-011e.json", "som.room", section: "assembly", preview: "../assets/rooms/room-011e.preview.json")

Room11FConditionalPiecePayload:
  ; Dwarf village ($011F): map pieces.
  includeAsset("../assets/rooms/room-011f.json", "som.room", section: "assembly", preview: "../assets/rooms/room-011f.preview.json")

Room120ConditionalPiecePayload:
  ; Watts shortcut staircase ($0120): map pieces.
  includeAsset("../assets/rooms/room-0120.json", "som.room", section: "assembly", preview: "../assets/rooms/room-0120.preview.json")

Room121ConditionalPiecePayload:
  ; Magic Rope cave ($0121): map pieces.
  includeAsset("../assets/rooms/room-0121.json", "som.room", section: "assembly", preview: "../assets/rooms/room-0121.preview.json")

Room122ConditionalPiecePayload:
  ; Tropicallo arena ($0122): map pieces.
  includeAsset("../assets/rooms/room-0122.json", "som.room", section: "assembly", preview: "../assets/rooms/room-0122.preview.json")

Room123LayerMarker00:
  ; Room $0123 map-piece placements.
  includeAsset("../assets/rooms/room-0123.json", "som.room", section: "assembly", preview: "../assets/rooms/room-0123.preview.json",
    symbols: {
      Room123LayerMarker02: { region: "Room123LayerMarker02", offset: 11, size: 0 }
    })

Room124ConditionalPiecePayload:
  ; Dwarf inn ($0124): map pieces.
  includeAsset("../assets/rooms/room-0124.json", "som.room", section: "assembly", preview: "../assets/rooms/room-0124.preview.json")

Room125ConditionalPiecePayload:
  ; Dwarf shop ($0125): map pieces.
  includeAsset("../assets/rooms/room-0125.json", "som.room", section: "assembly", preview: "../assets/rooms/room-0125.preview.json")

Room126ConditionalPiecePayload:
  ; Watts forge ($0126): map pieces.
  includeAsset("../assets/rooms/room-0126.json", "som.room", section: "assembly", preview: "../assets/rooms/room-0126.preview.json")

Room127ConditionalPiecePayload:
  ; Sprite show entrance ($0127): map pieces.
  includeAsset("../assets/rooms/room-0127.json", "som.room", section: "assembly", preview: "../assets/rooms/room-0127.preview.json")

Room128ConditionalPiecePayload:
  ; Sprite show back room ($0128): map pieces.
  includeAsset("../assets/rooms/room-0128.json", "som.room", section: "assembly", preview: "../assets/rooms/room-0128.preview.json")

Room129ConditionalPiecePayload:
  ; Sprite showroom ($0129): map pieces.
  includeAsset("../assets/rooms/room-0129.json", "som.room", section: "assembly", preview: "../assets/rooms/room-0129.preview.json")

Room12AConditionalPiecePayload:
  ; inn to iceland route, room 012A ($012A): map pieces.
  includeAsset("../assets/rooms/room-012a.json", "som.room", section: "assembly", preview: "../assets/rooms/room-012a.preview.json")

Room12BConditionalPiecePayload:
  ; inn to iceland route, room 012B ($012B): map pieces.
  includeAsset("../assets/rooms/room-012b.json", "som.room", section: "assembly", preview: "../assets/rooms/room-012b.preview.json")

Room12CConditionalPiecePayload:
  ; Entrance gate hall ($012C): map pieces.
  includeAsset("../assets/rooms/room-012c.json", "som.room", section: "assembly", preview: "../assets/rooms/room-012c.preview.json")

Room12DConditionalPiecePayload:
  ; Polter Chair dining room ($012D): map pieces.
  includeAsset("../assets/rooms/room-012d.json", "som.room", section: "assembly", preview: "../assets/rooms/room-012d.preview.json")

Room12EConditionalPiecePayload:
  ; Two-gate corridor ($012E): map pieces.
  includeAsset("../assets/rooms/room-012e.json", "som.room", section: "assembly", preview: "../assets/rooms/room-012e.preview.json")

Room12FConditionalPiecePayload:
  ; Switch vestibule outside the prison ($012F): map pieces.
  includeAsset("../assets/rooms/room-012f.json", "som.room", section: "assembly", preview: "../assets/rooms/room-012f.preview.json")

Room130ConditionalPiecePayload:
  ; Upper gallery and Chocolate chest ($0130): map pieces.
  includeAsset("../assets/rooms/room-0130.json", "som.room", section: "assembly", preview: "../assets/rooms/room-0130.preview.json")

Room131ConditionalPiecePayload:
  ; Moving-wall corridor ($0131): map pieces.
  includeAsset("../assets/rooms/room-0131.json", "som.room", section: "assembly", preview: "../assets/rooms/room-0131.preview.json")

Room132ConditionalPiecePayload:
  ; Elinee throne room ($0132): map pieces.
  includeAsset("../assets/rooms/room-0132.json", "som.room", section: "assembly", preview: "../assets/rooms/room-0132.preview.json")

Room133ConditionalPiecePayload:
  ; boss-snake: scene research route, room 0133 ($0133): map pieces.
  includeAsset("../assets/rooms/room-0133.json", "som.room", section: "assembly", preview: "../assets/rooms/room-0133.preview.json")

Room134ConditionalPiecePayload:
  ; Prison and Neko ($0134): map pieces.
  includeAsset("../assets/rooms/room-0134.json", "som.room", section: "assembly", preview: "../assets/rooms/room-0134.preview.json")

Room135ConditionalPiecePayload:
  ; Dyluck chamber ($0135): map pieces.
  includeAsset("../assets/rooms/room-0135.json", "som.room", section: "assembly", preview: "../assets/rooms/room-0135.preview.json")

Room136ConditionalPiecePayload:
  ; Spikey Tiger arena ($0136): map pieces.
  includeAsset("../assets/rooms/room-0136.json", "som.room", section: "assembly", preview: "../assets/rooms/room-0136.preview.json")

Room137ConditionalPiecePayload:
  ; Scorpion ship entrance ($0137): map pieces.
  includeAsset("../assets/rooms/room-0137.json", "som.room", section: "assembly", preview: "../assets/rooms/room-0137.preview.json")

Room138LayerMarker00:
  ; Room $0138 map-piece placements.
  includeAsset("../assets/rooms/room-0138.json", "som.room", section: "assembly", preview: "../assets/rooms/room-0138.preview.json",
    symbols: {
      Room138LayerMarker2B: { region: "Room138LayerMarker2B", offset: 216, size: 0 }
    })

Room139LayerMarker00:
  ; Room $0139 map-piece placements.
  includeAsset("../assets/rooms/room-0139.json", "som.room", section: "assembly", preview: "../assets/rooms/room-0139.preview.json",
    symbols: {
      Room139LayerMarker17: { region: "Room139LayerMarker17", offset: 116, size: 0 }
    })

Room13ALayerMarker00:
  ; Room $013A map-piece placements.
  includeAsset("../assets/rooms/room-013a.json", "som.room", section: "assembly", preview: "../assets/rooms/room-013a.preview.json",
    symbols: {
      Room13ALayerMarker0E: { region: "Room13ALayerMarker0E", offset: 71, size: 0 }
    })

Room13BConditionalPiecePayload:
  ; Scorpion ship chest chamber ($013B): map pieces.
  includeAsset("../assets/rooms/room-013b.json", "som.room", section: "assembly", preview: "../assets/rooms/room-013b.preview.json")

Room13CConditionalPiecePayload:
  ; Scorpion army chamber ($013C): map pieces.
  includeAsset("../assets/rooms/room-013c.json", "som.room", section: "assembly", preview: "../assets/rooms/room-013c.preview.json")

Room13DConditionalPiecePayload:
  ; Kilroy arena ($013D): map pieces.
  includeAsset("../assets/rooms/room-013d.json", "som.room", section: "assembly", preview: "../assets/rooms/room-013d.preview.json")

Room13EConditionalPiecePayload:
  ; desert-boat-2 capture review route, room 013E ($013E): map pieces.
  includeAsset("../assets/rooms/room-013e.json", "som.room", section: "assembly", preview: "../assets/rooms/room-013e.preview.json")

Room13FConditionalPiecePayload:
  ; desert-boat-2 capture review route, room 013F ($013F): map pieces.
  includeAsset("../assets/rooms/room-013f.json", "som.room", section: "assembly", preview: "../assets/rooms/room-013f.preview.json")

Room140ConditionalPiecePayload:
  ; matango-path: scene research route, room 0140 ($0140): map pieces.
  includeAsset("../assets/rooms/room-0140.json", "som.room", section: "assembly", preview: "../assets/rooms/room-0140.preview.json")

Room141ConditionalPiecePayload:
  ; boss-snake: scene research route, room 0141 ($0141): map pieces.
  includeAsset("../assets/rooms/room-0141.json", "som.room", section: "assembly", preview: "../assets/rooms/room-0141.preview.json")

Room142ConditionalPiecePayload:
  ; boss-snake: scene research route, room 0142 ($0142): map pieces.
  includeAsset("../assets/rooms/room-0142.json", "som.room", section: "assembly", preview: "../assets/rooms/room-0142.preview.json")

Room143ConditionalPiecePayload:
  ; boss-snake: scene research route, room 0143 ($0143): map pieces.
  includeAsset("../assets/rooms/room-0143.json", "som.room", section: "assembly", preview: "../assets/rooms/room-0143.preview.json")

Room144ConditionalPiecePayload:
  ; desert-boat-3 capture review route, room 0144 ($0144): map pieces.
  includeAsset("../assets/rooms/room-0144.json", "som.room", section: "assembly", preview: "../assets/rooms/room-0144.preview.json")

Room145ConditionalPiecePayload:
  ; cave-opens: scene research route, room 0145 ($0145): map pieces.
  includeAsset("../assets/rooms/room-0145.json", "som.room", section: "assembly", preview: "../assets/rooms/room-0145.preview.json")

Room146ConditionalPiecePayload:
  ; returned-salamando route, room 0146 ($0146): map pieces.
  includeAsset("../assets/rooms/room-0146.json", "som.room", section: "assembly", preview: "../assets/rooms/room-0146.preview.json")

Room147ConditionalPiecePayload:
  ; fire-palace route, room 0147 ($0147): map pieces.
  includeAsset("../assets/rooms/room-0147.json", "som.room", section: "assembly", preview: "../assets/rooms/room-0147.preview.json")

Room148ConditionalPiecePayload:
  ; fire-palace route, room 0148 ($0148): map pieces.
  includeAsset("../assets/rooms/room-0148.json", "som.room", section: "assembly", preview: "../assets/rooms/room-0148.preview.json")

Room149ConditionalPiecePayload:
  ; fire-palace-2 route, room 0149 ($0149): map pieces.
  includeAsset("../assets/rooms/room-0149.json", "som.room", section: "assembly", preview: "../assets/rooms/room-0149.preview.json")

Room14AConditionalPiecePayload:
  ; fire-palace-3 route, room 014A ($014A): map pieces.
  includeAsset("../assets/rooms/room-014a.json", "som.room", section: "assembly", preview: "../assets/rooms/room-014a.preview.json")

Room14BConditionalPiecePayload:
  ; fire-palace-3 route, room 014B ($014B): map pieces.
  includeAsset("../assets/rooms/room-014b.json", "som.room", section: "assembly", preview: "../assets/rooms/room-014b.preview.json")

Room14CConditionalPiecePayload:
  ; ice countru 2 route, room 014C ($014C): map pieces.
  includeAsset("../assets/rooms/room-014c.json", "som.room", section: "assembly", preview: "../assets/rooms/room-014c.preview.json")

Room14DConditionalPiecePayload:
  ; ice countru 2 route, room 014D ($014D): map pieces.
  includeAsset("../assets/rooms/room-014d.json", "som.room", section: "assembly", preview: "../assets/rooms/room-014d.preview.json")

Room14FConditionalPiecePayload:
  ; post boss village route, room 014F ($014F): map pieces.
  includeAsset("../assets/rooms/room-014f.json", "som.room", section: "assembly", preview: "../assets/rooms/room-014f.preview.json")

Room150ConditionalPiecePayload:
  ; matango-cave-entry: scene research route, room 0150 ($0150): map pieces.
  includeAsset("../assets/rooms/room-0150.json", "som.room", section: "assembly", preview: "../assets/rooms/room-0150.preview.json")

Room151ConditionalPiecePayload:
  ; matango-cave-entry: scene research route, room 0151 ($0151): map pieces.
  includeAsset("../assets/rooms/room-0151.json", "som.room", section: "assembly", preview: "../assets/rooms/room-0151.preview.json")

Room152ConditionalPiecePayload:
  ; matango-post-king: scene research route, room 0152 ($0152): map pieces.
  includeAsset("../assets/rooms/room-0152.json", "som.room", section: "assembly", preview: "../assets/rooms/room-0152.preview.json")

Room153ConditionalPiecePayload:
  ; desert-boat-3 capture review route, room 0153 ($0153): map pieces.
  includeAsset("../assets/rooms/room-0153.json", "som.room", section: "assembly", preview: "../assets/rooms/room-0153.preview.json")

Room154ConditionalPiecePayload:
  ; boat-boss capture review route, room 0154 ($0154): map pieces.
  includeAsset("../assets/rooms/room-0154.json", "som.room", section: "assembly", preview: "../assets/rooms/room-0154.preview.json")

Room155ConditionalPiecePayload:
  ; mandala route, room 0155 ($0155): map pieces.
  includeAsset("../assets/rooms/room-0155.json", "som.room", section: "assembly", preview: "../assets/rooms/room-0155.preview.json")

Room156ConditionalPiecePayload:
  ; mandala route, room 0156 ($0156): map pieces.
  includeAsset("../assets/rooms/room-0156.json", "som.room", section: "assembly", preview: "../assets/rooms/room-0156.preview.json")

Room157ConditionalPiecePayload:
  ; Small dining room (chests / later enemies) ($0157): map pieces.
  includeAsset("../assets/rooms/room-0157.json", "som.room", section: "assembly", preview: "../assets/rooms/room-0157.preview.json")

Room158ConditionalPiecePayload:
  ; Upper small enemy room ($0158): map pieces.
  includeAsset("../assets/rooms/room-0158.json", "som.room", section: "assembly", preview: "../assets/rooms/room-0158.preview.json")

Room159ConditionalPiecePayload:
  ; fire-palace-2 route, room 0159 ($0159): map pieces.
  includeAsset("../assets/rooms/room-0159.json", "som.room", section: "assembly", preview: "../assets/rooms/room-0159.preview.json")

Room15AConditionalPiecePayload:
  ; fire-palace-2 route, room 015A ($015A): map pieces.
  includeAsset("../assets/rooms/room-015a.json", "som.room", section: "assembly", preview: "../assets/rooms/room-015a.preview.json")

Room15BConditionalPiecePayload:
  ; fire-palace-4 route, room 015B ($015B): map pieces.
  includeAsset("../assets/rooms/room-015b.json", "som.room", section: "assembly", preview: "../assets/rooms/room-015b.preview.json")

Room15CConditionalPiecePayload:
  ; fire-palace route, room 015C ($015C): map pieces.
  includeAsset("../assets/rooms/room-015c.json", "som.room", section: "assembly", preview: "../assets/rooms/room-015c.preview.json")

Room15DConditionalPiecePayload:
  ; fire-palace-5 route, room 015D ($015D): map pieces.
  includeAsset("../assets/rooms/room-015d.json", "som.room", section: "assembly", preview: "../assets/rooms/room-015d.preview.json")

Room15EConditionalPiecePayload:
  ; Moon Palace - ferry arrival ($015E): map pieces.
  includeAsset("../assets/rooms/room-015e.json", "som.room", section: "assembly", preview: "../assets/rooms/room-015e.preview.json")

Room15FConditionalPiecePayload:
  ; Moon Palace - Luna and Moon Seed chamber ($015F): map pieces.
  includeAsset("../assets/rooms/room-015f.json", "som.room", section: "assembly", preview: "../assets/rooms/room-015f.preview.json")

Room160ConditionalPiecePayload:
  ; enter ice palace route, room 0160 ($0160): map pieces.
  includeAsset("../assets/rooms/room-0160.json", "som.room", section: "assembly", preview: "../assets/rooms/room-0160.preview.json")

Room161ConditionalPiecePayload:
  ; ice palace room 1 route, room 0161 ($0161): map pieces.
  includeAsset("../assets/rooms/room-0161.json", "som.room", section: "assembly", preview: "../assets/rooms/room-0161.preview.json")

Room162ConditionalPiecePayload:
  ; ice palace room 1 route, room 0162 ($0162): map pieces.
  includeAsset("../assets/rooms/room-0162.json", "som.room", section: "assembly", preview: "../assets/rooms/room-0162.preview.json")

Room163ConditionalPiecePayload:
  ; ice palace room 1 route, room 0163 ($0163): map pieces.
  includeAsset("../assets/rooms/room-0163.json", "som.room", section: "assembly", preview: "../assets/rooms/room-0163.preview.json")

Room164ConditionalPiecePayload:
  ; ice palace room 1 route, room 0164 ($0164): map pieces.
  includeAsset("../assets/rooms/room-0164.json", "som.room", section: "assembly", preview: "../assets/rooms/room-0164.preview.json")

Room165ConditionalPiecePayload:
  ; ice palace room 1 route, room 0165 ($0165): map pieces.
  includeAsset("../assets/rooms/room-0165.json", "som.room", section: "assembly", preview: "../assets/rooms/room-0165.preview.json")

Room166ConditionalPiecePayload:
  ; ice palace 2 route, room 0166 ($0166): map pieces.
  includeAsset("../assets/rooms/room-0166.json", "som.room", section: "assembly", preview: "../assets/rooms/room-0166.preview.json")

Room167ConditionalPiecePayload:
  ; ice palace 2 route, room 0167 ($0167): map pieces.
  includeAsset("../assets/rooms/room-0167.json", "som.room", section: "assembly", preview: "../assets/rooms/room-0167.preview.json")

Room168ConditionalPiecePayload:
  ; ice palace 2 route, room 0168 ($0168): map pieces.
  includeAsset("../assets/rooms/room-0168.json", "som.room", section: "assembly", preview: "../assets/rooms/room-0168.preview.json")

Room169ConditionalPiecePayload:
  ; ice palace 2 route, room 0169 ($0169): map pieces.
  includeAsset("../assets/rooms/room-0169.json", "som.room", section: "assembly", preview: "../assets/rooms/room-0169.preview.json")

Room16AConditionalPiecePayload:
  ; ice palace 2 route, room 016A ($016A): map pieces.
  includeAsset("../assets/rooms/room-016a.json", "som.room", section: "assembly", preview: "../assets/rooms/room-016a.preview.json")

Room16BConditionalPiecePayload:
  ; frost-gigas route, room 016B ($016B): map pieces.
  includeAsset("../assets/rooms/room-016b.json", "som.room", section: "assembly", preview: "../assets/rooms/room-016b.preview.json")

Room16CConditionalPiecePayload:
  ; frost-gigas route, room 016C ($016C): map pieces.
  includeAsset("../assets/rooms/room-016c.json", "som.room", section: "assembly", preview: "../assets/rooms/room-016c.preview.json")

Room16DConditionalPiecePayload:
  ; frost-gigas route, room 016D ($016D): map pieces.
  includeAsset("../assets/rooms/room-016d.json", "som.room", section: "assembly", preview: "../assets/rooms/room-016d.preview.json")

Room16FConditionalPiecePayload:
  ; mandala-3 route, room 016F ($016F): map pieces.
  includeAsset("../assets/rooms/room-016f.json", "som.room", section: "assembly", preview: "../assets/rooms/room-016f.preview.json")

Room170ConditionalPiecePayload:
  ; mandala-3 route, room 0170 ($0170): map pieces.
  includeAsset("../assets/rooms/room-0170.json", "som.room", section: "assembly", preview: "../assets/rooms/room-0170.preview.json")

Room171ConditionalPiecePayload:
  ; chest route, room 0171 ($0171): map pieces.
  includeAsset("../assets/rooms/room-0171.json", "som.room", section: "assembly", preview: "../assets/rooms/room-0171.preview.json")

Room172ConditionalPiecePayload:
  ; dark-palace-1 route, room 0172 ($0172): map pieces.
  includeAsset("../assets/rooms/room-0172.json", "som.room", section: "assembly", preview: "../assets/rooms/room-0172.preview.json")

Room173ConditionalPiecePayload:
  ; Side room off the Mandala route ($0173): map pieces.
  includeAsset("../assets/rooms/room-0173.json", "som.room", section: "assembly", preview: "../assets/rooms/room-0173.preview.json")

Room174ConditionalPiecePayload:
  ; Dark Palace 2 route, room 0174 ($0174): map pieces.
  includeAsset("../assets/rooms/room-0174.json", "som.room", section: "assembly", preview: "../assets/rooms/room-0174.preview.json")

Room175ConditionalPiecePayload:
  ; Dark Palace 3 route, room 0175 ($0175): map pieces.
  includeAsset("../assets/rooms/room-0175.json", "som.room", section: "assembly", preview: "../assets/rooms/room-0175.preview.json")

Room176ConditionalPiecePayload:
  ; Dark Palace 3 route, room 0176 ($0176): map pieces.
  includeAsset("../assets/rooms/room-0176.json", "som.room", section: "assembly", preview: "../assets/rooms/room-0176.preview.json")

Room177ConditionalPiecePayload:
  ; Dark Palace 3 route, room 0177 ($0177): map pieces.
  includeAsset("../assets/rooms/room-0177.json", "som.room", section: "assembly", preview: "../assets/rooms/room-0177.preview.json")

Room178ConditionalPiecePayload:
  ; desert-rescue capture review route, room 0178 ($0178): map pieces.
  includeAsset("../assets/rooms/room-0178.json", "som.room", section: "assembly", preview: "../assets/rooms/room-0178.preview.json")

Room179ConditionalPiecePayload:
  ; emporer-castle route, room 0179 ($0179): map pieces.
  includeAsset("../assets/rooms/room-0179.json", "som.room", section: "assembly", preview: "../assets/rooms/room-0179.preview.json")

Room17AConditionalPiecePayload:
  ; emporer-castle-2 route, room 017A ($017A): map pieces.
  includeAsset("../assets/rooms/room-017a.json", "som.room", section: "assembly", preview: "../assets/rooms/room-017a.preview.json")

Room17BConditionalPiecePayload:
  ; emporer-castle-2 route, room 017B ($017B): map pieces.
  includeAsset("../assets/rooms/room-017b.json", "som.room", section: "assembly", preview: "../assets/rooms/room-017b.preview.json")

Room17CConditionalPiecePayload:
  ; emporer-castle route, room 017C ($017C): map pieces.
  includeAsset("../assets/rooms/room-017c.json", "som.room", section: "assembly", preview: "../assets/rooms/room-017c.preview.json")

Room17DConditionalPiecePayload:
  ; emporer-castle-2 route, room 017D ($017D): map pieces.
  includeAsset("../assets/rooms/room-017d.json", "som.room", section: "assembly", preview: "../assets/rooms/room-017d.preview.json")

Room17EConditionalPiecePayload:
  ; emporer-castle-2 route, room 017E ($017E): map pieces.
  includeAsset("../assets/rooms/room-017e.json", "som.room", section: "assembly", preview: "../assets/rooms/room-017e.preview.json")

Room17FConditionalPiecePayload:
  ; emporer-castle-2 route, room 017F ($017F): map pieces.
  includeAsset("../assets/rooms/room-017f.json", "som.room", section: "assembly", preview: "../assets/rooms/room-017f.preview.json")

Room180ConditionalPiecePayload:
  ; emporer-castle route, room 0180 ($0180): map pieces.
  includeAsset("../assets/rooms/room-0180.json", "som.room", section: "assembly", preview: "../assets/rooms/room-0180.preview.json")

Room181ConditionalPiecePayload:
  ; emporer-castle route, room 0181 ($0181): map pieces.
  includeAsset("../assets/rooms/room-0181.json", "som.room", section: "assembly", preview: "../assets/rooms/room-0181.preview.json")

Room182ConditionalPiecePayload:
  ; emporers-castle-3 route, room 0182 ($0182): map pieces.
  includeAsset("../assets/rooms/room-0182.json", "som.room", section: "assembly", preview: "../assets/rooms/room-0182.preview.json")

Room183ConditionalPiecePayload:
  ; emporer-castle route, room 0183 ($0183): map pieces.
  includeAsset("../assets/rooms/room-0183.json", "som.room", section: "assembly", preview: "../assets/rooms/room-0183.preview.json")

Room184ConditionalPiecePayload:
  ; emporer-castle route, room 0184 ($0184): map pieces.
  includeAsset("../assets/rooms/room-0184.json", "som.room", section: "assembly", preview: "../assets/rooms/room-0184.preview.json")

Room185ConditionalPiecePayload:
  ; emporers-castle-3 route, room 0185 ($0185): map pieces.
  includeAsset("../assets/rooms/room-0185.json", "som.room", section: "assembly", preview: "../assets/rooms/room-0185.preview.json")

Room186ConditionalPiecePayload:
  ; emporers-castle-3 route, room 0186 ($0186): map pieces.
  includeAsset("../assets/rooms/room-0186.json", "som.room", section: "assembly", preview: "../assets/rooms/room-0186.preview.json")

Room187ConditionalPiecePayload:
  ; emporers-castle-3 route, room 0187 ($0187): map pieces.
  includeAsset("../assets/rooms/room-0187.json", "som.room", section: "assembly", preview: "../assets/rooms/room-0187.preview.json")

Room189ConditionalPiecePayload:
  ; light house route, room 0189 ($0189): map pieces.
  includeAsset("../assets/rooms/room-0189.json", "som.room", section: "assembly", preview: "../assets/rooms/room-0189.preview.json")

Room18AConditionalPiecePayload:
  ; light house route, room 018A ($018A): map pieces.
  includeAsset("../assets/rooms/room-018a.json", "som.room", section: "assembly", preview: "../assets/rooms/room-018a.preview.json")

Room18BConditionalPiecePayload:
  ; light house route, room 018B ($018B): map pieces.
  includeAsset("../assets/rooms/room-018b.json", "som.room", section: "assembly", preview: "../assets/rooms/room-018b.preview.json")

Room18CConditionalPiecePayload:
  ; light house route, room 018C ($018C): map pieces.
  includeAsset("../assets/rooms/room-018c.json", "som.room", section: "assembly", preview: "../assets/rooms/room-018c.preview.json")

RoomPieceLayerMarkerC8828A:
  ; Room $018E map-piece placements.
  includeAsset("../assets/rooms/room-018e.json", "som.room", section: "assembly", preview: "../assets/rooms/room-018e.preview.json",
    symbols: {
      RoomConditionalPlacementC8828B: { region: "RoomConditionalPlacementC8828B", offset: 1, size: 0 },
      RoomPieceLayerMarkerC88290: { region: "RoomPieceLayerMarkerC88290", offset: 6, size: 0 },
      RoomConditionalPlacementC88291: { region: "RoomConditionalPlacementC88291", offset: 7, size: 0 }
    })

Room190ConditionalPiecePayload:
  ; northtown-ruins route, room 0190 ($0190): map pieces.
  includeAsset("../assets/rooms/room-0190.json", "som.room", section: "assembly", preview: "../assets/rooms/room-0190.preview.json")

Room191ConditionalPiecePayload:
  ; northtown-ruins-3 route, room 0191 ($0191): map pieces.
  includeAsset("../assets/rooms/room-0191.json", "som.room", section: "assembly", preview: "../assets/rooms/room-0191.preview.json")

Room192ConditionalPiecePayload:
  ; northern-ruins-6 route, room 0192 ($0192): map pieces.
  includeAsset("../assets/rooms/room-0192.json", "som.room", section: "assembly", preview: "../assets/rooms/room-0192.preview.json")

Room193ConditionalPiecePayload:
  ; northtown-ruins-3 route, room 0193 ($0193): map pieces.
  includeAsset("../assets/rooms/room-0193.json", "som.room", section: "assembly", preview: "../assets/rooms/room-0193.preview.json")

Room194ConditionalPiecePayload:
  ; northtown-ruins-4 route, room 0194 ($0194): map pieces.
  includeAsset("../assets/rooms/room-0194.json", "som.room", section: "assembly", preview: "../assets/rooms/room-0194.preview.json")

Room195ConditionalPiecePayload:
  ; northern-ruins-5 route, room 0195 ($0195): map pieces.
  includeAsset("../assets/rooms/room-0195.json", "som.room", section: "assembly", preview: "../assets/rooms/room-0195.preview.json")

Room196ConditionalPiecePayload:
  ; northtown-ruins route, room 0196 ($0196): map pieces.
  includeAsset("../assets/rooms/room-0196.json", "som.room", section: "assembly", preview: "../assets/rooms/room-0196.preview.json")

Room197ConditionalPiecePayload:
  ; northern-ruins-5 route, room 0197 ($0197): map pieces.
  includeAsset("../assets/rooms/room-0197.json", "som.room", section: "assembly", preview: "../assets/rooms/room-0197.preview.json")

Room198ConditionalPiecePayload:
  ; northern-ruins-6 route, room 0198 ($0198): map pieces.
  includeAsset("../assets/rooms/room-0198.json", "som.room", section: "assembly", preview: "../assets/rooms/room-0198.preview.json")

Room199ConditionalPiecePayload:
  ; northtown-ruins-3 route, room 0199 ($0199): map pieces.
  includeAsset("../assets/rooms/room-0199.json", "som.room", section: "assembly", preview: "../assets/rooms/room-0199.preview.json")

Room19AConditionalPiecePayload:
  ; Northtown Ruins side chamber ($019A): map pieces.
  includeAsset("../assets/rooms/room-019a.json", "som.room", section: "assembly", preview: "../assets/rooms/room-019a.preview.json")

Room19CConditionalPiecePayload:
  ; Grand Palace entrance ($019C): assembly.
  includeAsset("../assets/rooms/room-019c.json", "som.room", section: "assembly", preview: "../assets/rooms/room-019c.preview.json")

Room19DConditionalPiecePayload:
  ; Grand Palace room 019D ($019D): assembly.
  includeAsset("../assets/rooms/room-019d.json", "som.room", section: "assembly", preview: "../assets/rooms/room-019d.preview.json")

Room19EConditionalPiecePayload:
  ; Grand Palace room 019E ($019E): assembly.
  includeAsset("../assets/rooms/room-019e.json", "som.room", section: "assembly", preview: "../assets/rooms/room-019e.preview.json")

Room19FConditionalPiecePayload:
  ; Grand Palace room 019F ($019F): assembly.
  includeAsset("../assets/rooms/room-019f.json", "som.room", section: "assembly", preview: "../assets/rooms/room-019f.preview.json")

Room1A0ConditionalPiecePayload:
  ; Grand Palace room 01A0 ($01A0): assembly.
  includeAsset("../assets/rooms/room-01a0.json", "som.room", section: "assembly", preview: "../assets/rooms/room-01a0.preview.json")

Room1A1ConditionalPiecePayload:
  ; Grand Palace room 01A1 ($01A1): assembly.
  includeAsset("../assets/rooms/room-01a1.json", "som.room", section: "assembly", preview: "../assets/rooms/room-01a1.preview.json")

Room1A2ConditionalPiecePayload:
  ; Hexas arena ($01A2): assembly.
  includeAsset("../assets/rooms/room-01a2.json", "som.room", section: "assembly", preview: "../assets/rooms/room-01a2.preview.json")

Room1A3ConditionalPiecePayload:
  ; Grand Palace final passage map-piece placements.
  includeAsset("../assets/rooms/room-01a3.json", "som.room", section: "assembly", preview: "../assets/rooms/room-01a3.preview.json")

Room1A4ConditionalPiecePayload:
  ; Gnome orb chamber ($01A4): assembly.
  includeAsset("../assets/rooms/room-01a4.json", "som.room", section: "assembly", preview: "../assets/rooms/room-01a4.preview.json")

Room1A5ConditionalPiecePayload:
  ; Undine orb chamber ($01A5): assembly.
  includeAsset("../assets/rooms/room-01a5.json", "som.room", section: "assembly", preview: "../assets/rooms/room-01a5.preview.json")

Room1A6ConditionalPiecePayload:
  ; Sylphid orb chamber ($01A6): assembly.
  includeAsset("../assets/rooms/room-01a6.json", "som.room", section: "assembly", preview: "../assets/rooms/room-01a6.preview.json")

Room1A7ConditionalPiecePayload:
  ; Salamando orb chamber ($01A7): assembly.
  includeAsset("../assets/rooms/room-01a7.json", "som.room", section: "assembly", preview: "../assets/rooms/room-01a7.preview.json")

Room1A8ConditionalPiecePayload:
  ; Lumina orb chamber ($01A8): assembly.
  includeAsset("../assets/rooms/room-01a8.json", "som.room", section: "assembly", preview: "../assets/rooms/room-01a8.preview.json")

Room1A9ConditionalPiecePayload:
  ; Shade orb chamber ($01A9): assembly.
  includeAsset("../assets/rooms/room-01a9.json", "som.room", section: "assembly", preview: "../assets/rooms/room-01a9.preview.json")

Room1AAConditionalPiecePayload:
  ; Luna orb chamber ($01AA): assembly.
  includeAsset("../assets/rooms/room-01aa.json", "som.room", section: "assembly", preview: "../assets/rooms/room-01aa.preview.json")

Room1ACConditionalPiecePayload:
  ; Grand Palace room 01AC ($01AC): assembly.
  includeAsset("../assets/rooms/room-01ac.json", "som.room", section: "assembly", preview: "../assets/rooms/room-01ac.preview.json")

Room1AEConditionalPiecePayload:
  ; Mana Palace audience chamber ($01AE): map pieces.
  includeAsset("../assets/rooms/room-01ae.json", "som.room", section: "assembly", preview: "../assets/rooms/room-01ae.preview.json")

Room1AFConditionalPiecePayload:
  ; Dryad chamber ($01AF): map pieces.
  includeAsset("../assets/rooms/room-01af.json", "som.room", section: "assembly", preview: "../assets/rooms/room-01af.preview.json")

Room1B0ConditionalPiecePayload:
  ; Lost Continent tunnel entrance ($01B0): map pieces.
  includeAsset("../assets/rooms/room-01b0.json", "som.room", section: "assembly", preview: "../assets/rooms/room-01b0.preview.json")

Room1B1ConditionalPiecePayload:
  ; Underground coral switch tunnel ($01B1): map pieces.
  includeAsset("../assets/rooms/room-01b1.json", "som.room", section: "assembly", preview: "../assets/rooms/room-01b1.preview.json")

Room1B2ConditionalPiecePayload:
  ; Hydra arena ($01B2): map pieces.
  includeAsset("../assets/rooms/room-01b2.json", "som.room", section: "assembly", preview: "../assets/rooms/room-01b2.preview.json")

Room1B3ConditionalPiecePayload:
  ; Underground passage after Hydra ($01B3): map pieces.
  includeAsset("../assets/rooms/room-01b3.json", "som.room", section: "assembly", preview: "../assets/rooms/room-01b3.preview.json")

Room1B4ConditionalPiecePayload:
  ; Underground City approach ($01B4): map pieces.
  includeAsset("../assets/rooms/room-01b4.json", "som.room", section: "assembly", preview: "../assets/rooms/room-01b4.preview.json")

Room1BCLayerMarker00:
  ; Room $01BC map-piece placements.
  includeAsset("../assets/rooms/room-01bc.json", "som.room", section: "assembly", preview: "../assets/rooms/room-01bc.preview.json",
    symbols: {
      Room1BCConditionalPiece00: { region: "Room1BCConditionalPiece00", offset: 1, size: 0 },
      Room1BCLayerMarker01: { region: "Room1BCLayerMarker01", offset: 6, size: 0 },
      Room1BCConditionalPiece01: { region: "Room1BCConditionalPiece01", offset: 7, size: 0 }
    })

Room1BDLayerMarker00:
  ; Room $01BD map-piece placements.
  includeAsset("../assets/rooms/room-01bd.json", "som.room", section: "assembly", preview: "../assets/rooms/room-01bd.preview.json",
    symbols: {
      Room1BDConditionalPiece00: { region: "Room1BDConditionalPiece00", offset: 1, size: 0 },
      Room1BDLayerMarker01: { region: "Room1BDLayerMarker01", offset: 6, size: 0 },
      Room1BDConditionalPiece01: { region: "Room1BDConditionalPiece01", offset: 7, size: 0 }
    })

Room1BELayerMarker00:
  ; Room $01BE map-piece placements.
  includeAsset("../assets/rooms/room-01be.json", "som.room", section: "assembly", preview: "../assets/rooms/room-01be.preview.json",
    symbols: {
      Room1BEConditionalPiece00: { region: "Room1BEConditionalPiece00", offset: 1, size: 0 },
      Room1BELayerMarker01: { region: "Room1BELayerMarker01", offset: 6, size: 0 },
      Room1BEConditionalPiece01: { region: "Room1BEConditionalPiece01", offset: 7, size: 0 }
    })

Room1C0ConditionalPiecePayload:
  ; flammie-flying route, room 01C0 ($01C0): map pieces.
  includeAsset("../assets/rooms/room-01c0.json", "som.room", section: "assembly", preview: "../assets/rooms/room-01c0.preview.json")

Room1C1ConditionalPiecePayload:
  ; flammie-flying route, room 01C1 ($01C1): map pieces.
  includeAsset("../assets/rooms/room-01c1.json", "som.room", section: "assembly", preview: "../assets/rooms/room-01c1.preview.json")

RoomPieceLayerMarkerC88874:
  ; Room $01E2 map-piece placements.
  includeAsset("../assets/rooms/room-01e2.json", "som.room", section: "assembly", preview: "../assets/rooms/room-01e2.preview.json",
    symbols: {
      RoomConditionalPlacementC88875: { region: "RoomConditionalPlacementC88875", offset: 1, size: 0 },
      RoomPieceLayerMarkerC8887A: { region: "RoomPieceLayerMarkerC8887A", offset: 6, size: 0 },
      RoomConditionalPlacementC8887B: { region: "RoomConditionalPlacementC8887B", offset: 7, size: 0 }
    })

RoomPieceLayerMarkerC88880:
  ; Room $01E4 map-piece placements.
  includeAsset("../assets/rooms/room-01e4.json", "som.room", section: "assembly", preview: "../assets/rooms/room-01e4.preview.json",
    symbols: {
      RoomConditionalPlacementC88881: { region: "RoomConditionalPlacementC88881", offset: 1, size: 0 },
      RoomPieceLayerMarkerC88886: { region: "RoomPieceLayerMarkerC88886", offset: 6, size: 0 },
      RoomConditionalPlacementC88887: { region: "RoomConditionalPlacementC88887", offset: 7, size: 0 }
    })

RoomPieceLayerMarkerC8888C:
  ; Room $01E5 map-piece placements.
  includeAsset("../assets/rooms/room-01e5.json", "som.room", section: "assembly", preview: "../assets/rooms/room-01e5.preview.json",
    symbols: {
      RoomConditionalPlacementC8888D: { region: "RoomConditionalPlacementC8888D", offset: 1, size: 0 },
      RoomPieceLayerMarkerC88892: { region: "RoomPieceLayerMarkerC88892", offset: 6, size: 0 },
      RoomConditionalPlacementC88893: { region: "RoomConditionalPlacementC88893", offset: 7, size: 0 }
    })

RoomPieceLayerMarkerC88898:
  ; Room $01E6 map-piece placements.
  includeAsset("../assets/rooms/room-01e6.json", "som.room", section: "assembly", preview: "../assets/rooms/room-01e6.preview.json",
    symbols: {
      RoomConditionalPlacementC88899: { region: "RoomConditionalPlacementC88899", offset: 1, size: 0 },
      RoomPieceLayerMarkerC8889E: { region: "RoomPieceLayerMarkerC8889E", offset: 6, size: 0 },
      RoomConditionalPlacementC8889F: { region: "RoomConditionalPlacementC8889F", offset: 7, size: 0 }
    })

RoomPieceLayerMarkerC888A4:
  ; Room $01E7 map-piece placements.
  includeAsset("../assets/rooms/room-01e7.json", "som.room", section: "assembly", preview: "../assets/rooms/room-01e7.preview.json",
    symbols: {
      RoomConditionalPlacementC888A5: { region: "RoomConditionalPlacementC888A5", offset: 1, size: 0 },
      RoomPieceLayerMarkerC888AA: { region: "RoomPieceLayerMarkerC888AA", offset: 6, size: 0 },
      RoomConditionalPlacementC888AB: { region: "RoomConditionalPlacementC888AB", offset: 7, size: 0 }
    })

Room1E8ConditionalPiecePayload:
  ; Mana Fortress Dread Slime arena assembly.
  includeAsset("../assets/rooms/room-01e8.json", "som.room", section: "assembly", preview: "../assets/rooms/room-01e8.preview.json")

Room1E9ConditionalPiecePayload:
  ; Dark Palace 3 route, room 01E9 ($01E9): map pieces.
  includeAsset("../assets/rooms/room-01e9.json", "som.room", section: "assembly", preview: "../assets/rooms/room-01e9.preview.json")

Room1EFLayerMarker00:
  ; Room $01EF map-piece placements.
  includeAsset("../assets/rooms/room-01ef.json", "som.room", section: "assembly", preview: "../assets/rooms/room-01ef.preview.json",
    symbols: {
      Room1EFLayerMarker07: { region: "Room1EFLayerMarker07", offset: 36, size: 0 }
    })

StoredRoom01EFMapPieceTailC888F7:
  ; The terminal map-piece stream ends before the detached trigger copy.
  includeAsset("../assets/rooms/room-01ff.json", "som.room", section: "assembly",
    symbols: {
      StoredRoom01EFMapPieceC888FB: { region: "StoredRoom01EFMapPieceC888FB", offset: 4, size: 0 },
      StoredRoom01EFMapPieceC88900: { region: "StoredRoom01EFMapPieceC88900", offset: 9, size: 0 },
      StoredRoom01EFMapLayerMarkerC88905: { region: "StoredRoom01EFMapLayerMarkerC88905", offset: 14, size: 0 },
      StoredRoom01EFMapPieceC88906: { region: "StoredRoom01EFMapPieceC88906", offset: 15, size: 0 },
      StoredRoom01EFMapPieceC8890B: { region: "StoredRoom01EFMapPieceC8890B", offset: 20, size: 0 },
      StoredRoom01EFPieceCopyPadding: { region: "StoredRoom01EFPieceCopyPadding", offset: 25, size: 0 },
      StoredRoom01EFMapPieceC88912: { region: "StoredRoom01EFMapPieceC88912", offset: 27, size: 0 },
      StoredRoom01EFMapPieceC88917: { region: "StoredRoom01EFMapPieceC88917", offset: 32, size: 0 },
      StoredRoom01EFMapPieceC8891C: { region: "StoredRoom01EFMapPieceC8891C", offset: 37, size: 0 },
      StoredRoom01EFMapPieceC88921: { region: "StoredRoom01EFMapPieceC88921", offset: 42, size: 0 },
      StoredRoom01EFMapPieceC88926: { region: "StoredRoom01EFMapPieceC88926", offset: 47, size: 0 },
      StoredRoom01EFMapPieceC8892B: { region: "StoredRoom01EFMapPieceC8892B", offset: 52, size: 0 },
      StoredRoom01EFMapLayerMarkerC88930: { region: "StoredRoom01EFMapLayerMarkerC88930", offset: 57, size: 0 },
      StoredRoom01EFMapPieceC88931: { region: "StoredRoom01EFMapPieceC88931", offset: 58, size: 0 },
      StoredRoom01EFMapPieceC88936: { region: "StoredRoom01EFMapPieceC88936", offset: 63, size: 0 },
      StoredMap0310LayerMarkerC8893B: { region: "StoredMap0310LayerMarkerC8893B", offset: 68, size: 0 },
      StoredMap0310PlacementC8893B: { region: "StoredMap0310PlacementC8893B", offset: 69, size: 0 },
      StoredMap0310LayerMarkerC88941: { region: "StoredMap0310LayerMarkerC88941", offset: 74, size: 0 },
      StoredMap0310PlacementC88941: { region: "StoredMap0310PlacementC88941", offset: 75, size: 0 },
      StoredMap0310CopiedFinalPlacementByte: { region: "StoredMap0310CopiedFinalPlacementByte", offset: 80, size: 0 },
      StoredMap0310LayerMarkerC88948: { region: "StoredMap0310LayerMarkerC88948", offset: 81, size: 0 },
      StoredMap0310PlacementC88948: { region: "StoredMap0310PlacementC88948", offset: 82, size: 0 },
      StoredRoom01EFMapPlacementSuffixC8894E: { region: "StoredRoom01EFMapPlacementSuffixC8894E", offset: 87, size: 0 },
      StoredMap0310LayerMarkerC88951: { region: "StoredMap0310LayerMarkerC88951", offset: 90, size: 0 },
      StoredMap0310PlacementC88951: { region: "StoredMap0310PlacementC88951", offset: 91, size: 0 },
      StoredMap0310LayerMarkerC88957: { region: "StoredMap0310LayerMarkerC88957", offset: 96, size: 0 },
      StoredMap0310PlacementC88957: { region: "StoredMap0310PlacementC88957", offset: 97, size: 0 },
      StoredRoom01EFMapPlacementSuffixC8895D: { region: "StoredRoom01EFMapPlacementSuffixC8895D", offset: 102, size: 0 },
      StoredRoom01EFMapPieceC8895F: { region: "StoredRoom01EFMapPieceC8895F", offset: 104, size: 0 },
      StoredRoom01EFMapPieceC88964: { region: "StoredRoom01EFMapPieceC88964", offset: 109, size: 0 },
      StoredRoom01EFMapPieceC88969: { region: "StoredRoom01EFMapPieceC88969", offset: 114, size: 0 },
      StoredMapLayout00EEPlacementC8896E: { region: "StoredMapLayout00EEPlacementC8896E", offset: 119, size: 0 },
      StoredMapLayout00EEPlacementC88973: { region: "StoredMapLayout00EEPlacementC88973", offset: 124, size: 0 },
      StoredMapLayout00EEPlacementC88978: { region: "StoredMapLayout00EEPlacementC88978", offset: 129, size: 0 },
      StoredMapLayout00EEPlacementC8897D: { region: "StoredMapLayout00EEPlacementC8897D", offset: 134, size: 0 },
      StoredMapLayout00EEPlacementC88982: { region: "StoredMapLayout00EEPlacementC88982", offset: 139, size: 0 },
      StoredMapLayout00EEPlacementC88987: { region: "StoredMapLayout00EEPlacementC88987", offset: 144, size: 0 },
      StoredRoom01EFMapPieceC8898C: { region: "StoredRoom01EFMapPieceC8898C", offset: 149, size: 0 },
      StoredRoom01EFMapPieceC88991: { region: "StoredRoom01EFMapPieceC88991", offset: 154, size: 0 },
      StoredRoom01EFMapLayerMarkerC88996: { region: "StoredRoom01EFMapLayerMarkerC88996", offset: 159, size: 0 },
      StoredRoom01EFMapPieceC88997: { region: "StoredRoom01EFMapPieceC88997", offset: 160, size: 0 },
      StoredRoom01EFMapPieceC8899C: { region: "StoredRoom01EFMapPieceC8899C", offset: 165, size: 0 },
      StoredMap0310ConditionalLayerCopy1: { region: "StoredMap0310ConditionalLayerCopy1", offset: 170, size: 0 },
      StoredMap0310Layer1PlacementCopy: { region: "StoredMap0310Layer1PlacementCopy", offset: 171, size: 0 },
      StoredMap0310ConditionalLayerCopy2: { region: "StoredMap0310ConditionalLayerCopy2", offset: 176, size: 0 },
      StoredMap0310Layer2PlacementCopy: { region: "StoredMap0310Layer2PlacementCopy", offset: 177, size: 0 },
      StoredMapLayout00EEPlacementCopyC889AD: { region: "StoredMapLayout00EEPlacementCopyC889AD", offset: 182, size: 0 },
      StoredMapLayout00EEPlacementCopyC889AF: { region: "StoredMapLayout00EEPlacementCopyC889AF", offset: 184, size: 0 },
      StoredMapLayout00EEPlacementCopyC889B4: { region: "StoredMapLayout00EEPlacementCopyC889B4", offset: 189, size: 0 },
      StoredMapLayout00EEPlacementCopyC889B9: { region: "StoredMapLayout00EEPlacementCopyC889B9", offset: 194, size: 0 },
      StoredMapLayout00EEPlacementCopyC889BE: { region: "StoredMapLayout00EEPlacementCopyC889BE", offset: 199, size: 0 },
      StoredMapLayout00EEPlacementCopyC889C3: { region: "StoredMapLayout00EEPlacementCopyC889C3", offset: 204, size: 0 },
      StoredRoom01EFMapPieceC889C8: { region: "StoredRoom01EFMapPieceC889C8", offset: 209, size: 0 },
      StoredRoom01EFMapPieceC889CD: { region: "StoredRoom01EFMapPieceC889CD", offset: 214, size: 0 },
      StoredRoom01EFMapLayerMarkerC889D2: { region: "StoredRoom01EFMapLayerMarkerC889D2", offset: 219, size: 0 },
      StoredRoom01EFMapPieceC889D3: { region: "StoredRoom01EFMapPieceC889D3", offset: 220, size: 0 },
      StoredRoom01EFMapPieceC889D8: { region: "StoredRoom01EFMapPieceC889D8", offset: 225, size: 0 },
      StoredMap0310LayerMarkerC889DD: { region: "StoredMap0310LayerMarkerC889DD", offset: 230, size: 0 },
      StoredMap0310PlacementC889DD: { region: "StoredMap0310PlacementC889DD", offset: 231, size: 0 },
      StoredMap0310LayerMarkerC889E3: { region: "StoredMap0310LayerMarkerC889E3", offset: 236, size: 0 },
      StoredMap0310PlacementC889E3: { region: "StoredMap0310PlacementC889E3", offset: 237, size: 0 },
      StoredMap0310PlacementC889E9: { region: "StoredMap0310PlacementC889E9", offset: 242, size: 0 }
    })

StoredRoom015ATileExitWordCopy:
  ; Detached copy of the nine room $015A trigger words.
  includeAsset("../assets/rooms/room-015a.json", "som.room", section: "storedTriggers")

Room12BTriggerPayload:
  ; inn to iceland route, room 012B ($012B): triggers.
  includeAsset("../assets/rooms/room-012b.json", "som.room", section: "triggers", preview: "../assets/rooms/room-012b.preview.json")

Room12CTriggerPayload:
  ; Entrance gate hall ($012C): triggers.
  includeAsset("../assets/rooms/room-012c.json", "som.room", section: "triggers", preview: "../assets/rooms/room-012c.preview.json")

Room12DTriggerPayload:
  ; Polter Chair dining room ($012D): triggers.
  includeAsset("../assets/rooms/room-012d.json", "som.room", section: "triggers", preview: "../assets/rooms/room-012d.preview.json")

Room12ETriggerPayload:
  ; Two-gate corridor ($012E): triggers.
  includeAsset("../assets/rooms/room-012e.json", "som.room", section: "triggers", preview: "../assets/rooms/room-012e.preview.json")

Room12FTriggerPayload:
  ; Switch vestibule outside the prison ($012F): triggers.
  includeAsset("../assets/rooms/room-012f.json", "som.room", section: "triggers", preview: "../assets/rooms/room-012f.preview.json")

Room130TriggerPayload:
  ; Upper gallery and Chocolate chest ($0130): triggers.
  includeAsset("../assets/rooms/room-0130.json", "som.room", section: "triggers", preview: "../assets/rooms/room-0130.preview.json")

Room131TriggerPayload:
  ; Moving-wall corridor ($0131): triggers.
  includeAsset("../assets/rooms/room-0131.json", "som.room", section: "triggers", preview: "../assets/rooms/room-0131.preview.json")

Room132TriggerPayload:
  ; Elinee throne room ($0132): triggers.
  includeAsset("../assets/rooms/room-0132.json", "som.room", section: "triggers", preview: "../assets/rooms/room-0132.preview.json")

Room133TriggerPayload:
  ; Prison and Neko ($0134): triggers.
  includeAsset("../assets/rooms/room-0134.json", "som.room", section: "triggers", preview: "../assets/rooms/room-0134.preview.json")

Room135TriggerPayload:
  ; Dyluck chamber ($0135): triggers.
  includeAsset("../assets/rooms/room-0135.json", "som.room", section: "triggers", preview: "../assets/rooms/room-0135.preview.json")

Room136TriggerPayload:
  ; Spikey Tiger arena ($0136): triggers.
  includeAsset("../assets/rooms/room-0136.json", "som.room", section: "triggers", preview: "../assets/rooms/room-0136.preview.json")

Room137TriggerPayload:
  ; Scorpion ship entrance ($0137): triggers.
  includeAsset("../assets/rooms/room-0137.json", "som.room", section: "triggers", preview: "../assets/rooms/room-0137.preview.json")

Room138TriggerPayload:
  ; Gnome dungeon - two-switch room ($0138): triggers.
  includeAsset("../assets/rooms/room-0138.json", "som.room", section: "triggers", preview: "../assets/rooms/room-0138.preview.json")

Room139TriggerPayload:
  ; Gnome dungeon - bridge room ($0139): triggers.
  includeAsset("../assets/rooms/room-0139.json", "som.room", section: "triggers", preview: "../assets/rooms/room-0139.preview.json")

Room13ATriggerPayload:
  ; Gnome dungeon - boss approach ($013A): triggers.
  includeAsset("../assets/rooms/room-013a.json", "som.room", section: "triggers", preview: "../assets/rooms/room-013a.preview.json")

Room13BTriggerPayload:
  ; Scorpion ship chest chamber ($013B): triggers.
  includeAsset("../assets/rooms/room-013b.json", "som.room", section: "triggers", preview: "../assets/rooms/room-013b.preview.json")

Room13CTriggerPayload:
  ; Scorpion army chamber ($013C): triggers.
  includeAsset("../assets/rooms/room-013c.json", "som.room", section: "triggers", preview: "../assets/rooms/room-013c.preview.json")

Room13DTriggerPayload:
  ; Kilroy arena ($013D): triggers.
  includeAsset("../assets/rooms/room-013d.json", "som.room", section: "triggers", preview: "../assets/rooms/room-013d.preview.json")

Room13ETriggerPayload:
  ; desert-boat-2 capture review route, room 013E ($013E): triggers.
  includeAsset("../assets/rooms/room-013e.json", "som.room", section: "triggers", preview: "../assets/rooms/room-013e.preview.json")

Room13FTriggerPayload:
  ; desert-boat-2 capture review route, room 013F ($013F): triggers.
  includeAsset("../assets/rooms/room-013f.json", "som.room", section: "triggers", preview: "../assets/rooms/room-013f.preview.json")

Room140TriggerPayload:
  ; matango-path: scene research route, room 0140 ($0140): triggers.
  includeAsset("../assets/rooms/room-0140.json", "som.room", section: "triggers", preview: "../assets/rooms/room-0140.preview.json")

Room141TriggerPayload:
  ; boss-snake: scene research route, room 0141 ($0141): triggers.
  includeAsset("../assets/rooms/room-0141.json", "som.room", section: "triggers", preview: "../assets/rooms/room-0141.preview.json")

Room142TriggerPayload:
  ; boss-snake: scene research route, room 0142 ($0142): triggers.
  includeAsset("../assets/rooms/room-0142.json", "som.room", section: "triggers", preview: "../assets/rooms/room-0142.preview.json")

Room143TriggerPayload:
  ; boss-snake: scene research route, room 0143 ($0143): triggers.
  includeAsset("../assets/rooms/room-0143.json", "som.room", section: "triggers", preview: "../assets/rooms/room-0143.preview.json")

Room144TriggerPayload:
  ; desert-boat-3 capture review route, room 0144 ($0144): triggers.
  includeAsset("../assets/rooms/room-0144.json", "som.room", section: "triggers", preview: "../assets/rooms/room-0144.preview.json")

Room145TriggerPayload:
  ; cave-opens: scene research route, room 0145 ($0145): triggers.
  includeAsset("../assets/rooms/room-0145.json", "som.room", section: "triggers", preview: "../assets/rooms/room-0145.preview.json")

Room146TriggerPayload:
  ; returned-salamando route, room 0146 ($0146): triggers.
  includeAsset("../assets/rooms/room-0146.json", "som.room", section: "triggers", preview: "../assets/rooms/room-0146.preview.json")

Room147TriggerPayload:
  ; fire-palace route, room 0147 ($0147): triggers.
  includeAsset("../assets/rooms/room-0147.json", "som.room", section: "triggers", preview: "../assets/rooms/room-0147.preview.json")

Room148TriggerPayload:
  ; fire-palace route, room 0148 ($0148): triggers.
  includeAsset("../assets/rooms/room-0148.json", "som.room", section: "triggers", preview: "../assets/rooms/room-0148.preview.json")

Room149TriggerPayload:
  ; fire-palace-2 route, room 0149 ($0149): triggers.
  includeAsset("../assets/rooms/room-0149.json", "som.room", section: "triggers", preview: "../assets/rooms/room-0149.preview.json")

Room14ATriggerPayload:
  ; fire-palace-3 route, room 014A ($014A): triggers.
  includeAsset("../assets/rooms/room-014a.json", "som.room", section: "triggers", preview: "../assets/rooms/room-014a.preview.json")

Room14BTriggerPayload:
  ; fire-palace-3 route, room 014B ($014B): triggers.
  includeAsset("../assets/rooms/room-014b.json", "som.room", section: "triggers", preview: "../assets/rooms/room-014b.preview.json")

Room14CTriggerPayload:
  ; ice countru 2 route, room 014C ($014C): triggers.
  includeAsset("../assets/rooms/room-014c.json", "som.room", section: "triggers", preview: "../assets/rooms/room-014c.preview.json")

Room14DTriggerPayload:
  ; matango-cave-entry: scene research route, room 0150 ($0150): triggers.
  includeAsset("../assets/rooms/room-0150.json", "som.room", section: "triggers", preview: "../assets/rooms/room-0150.preview.json")

Room151TriggerPayload:
  ; matango-cave-entry: scene research route, room 0151 ($0151): triggers.
  includeAsset("../assets/rooms/room-0151.json", "som.room", section: "triggers", preview: "../assets/rooms/room-0151.preview.json")

Room152TriggerPayload:
  ; matango-post-king: scene research route, room 0152 ($0152): triggers.
  includeAsset("../assets/rooms/room-0152.json", "som.room", section: "triggers", preview: "../assets/rooms/room-0152.preview.json")

Room153TriggerPayload:
  ; desert-boat-3 capture review route, room 0153 ($0153): triggers.
  includeAsset("../assets/rooms/room-0153.json", "som.room", section: "triggers", preview: "../assets/rooms/room-0153.preview.json")

Room154TriggerPayload:
  ; mandala route, room 0155 ($0155): triggers.
  includeAsset("../assets/rooms/room-0155.json", "som.room", section: "triggers", preview: "../assets/rooms/room-0155.preview.json")

Room156TriggerPayload:
  ; fire-palace-2 route, room 0159 ($0159): triggers.
  includeAsset("../assets/rooms/room-0159.json", "som.room", section: "triggers", preview: "../assets/rooms/room-0159.preview.json")

Room15ATriggerPayload:
  ; fire-palace-2 route, room 015A ($015A): triggers.
  includeAsset("../assets/rooms/room-015a.json", "som.room", section: "triggers", preview: "../assets/rooms/room-015a.preview.json")

Room15BTriggerPayload:
  ; fire-palace-4 route, room 015B ($015B): triggers.
  includeAsset("../assets/rooms/room-015b.json", "som.room", section: "triggers", preview: "../assets/rooms/room-015b.preview.json")

Room15CTriggerPayload:
  ; fire-palace route, room 015C ($015C): triggers.
  includeAsset("../assets/rooms/room-015c.json", "som.room", section: "triggers", preview: "../assets/rooms/room-015c.preview.json")

Room15DTriggerPayload:
  ; fire-palace-5 route, room 015D ($015D): triggers.
  includeAsset("../assets/rooms/room-015d.json", "som.room", section: "triggers", preview: "../assets/rooms/room-015d.preview.json")

Room15ETriggerPayload:
  ; Moon Palace - ferry arrival ($015E): triggers.
  includeAsset("../assets/rooms/room-015e.json", "som.room", section: "triggers", preview: "../assets/rooms/room-015e.preview.json")

Room15FTriggerPayload:
  ; Moon Palace - Luna and Moon Seed chamber ($015F): triggers.
  includeAsset("../assets/rooms/room-015f.json", "som.room", section: "triggers", preview: "../assets/rooms/room-015f.preview.json")

Room160TriggerPayload:
  ; enter ice palace route, room 0160 ($0160): triggers.
  includeAsset("../assets/rooms/room-0160.json", "som.room", section: "triggers", preview: "../assets/rooms/room-0160.preview.json")

Room161TriggerPayload:
  ; ice palace room 1 route, room 0161 ($0161): triggers.
  includeAsset("../assets/rooms/room-0161.json", "som.room", section: "triggers", preview: "../assets/rooms/room-0161.preview.json")

Room162TriggerPayload:
  ; ice palace room 1 route, room 0162 ($0162): triggers.
  includeAsset("../assets/rooms/room-0162.json", "som.room", section: "triggers", preview: "../assets/rooms/room-0162.preview.json")

Room163TriggerPayload:
  ; ice palace room 1 route, room 0163 ($0163): triggers.
  includeAsset("../assets/rooms/room-0163.json", "som.room", section: "triggers", preview: "../assets/rooms/room-0163.preview.json")

Room164TriggerPayload:
  ; ice palace room 1 route, room 0165 ($0165): triggers.
  includeAsset("../assets/rooms/room-0165.json", "som.room", section: "triggers", preview: "../assets/rooms/room-0165.preview.json")

Room166TriggerPayload:
  ; ice palace 2 route, room 0166 ($0166): triggers.
  includeAsset("../assets/rooms/room-0166.json", "som.room", section: "triggers", preview: "../assets/rooms/room-0166.preview.json")

Room167TriggerPayload:
  ; ice palace 2 route, room 0167 ($0167): triggers.
  includeAsset("../assets/rooms/room-0167.json", "som.room", section: "triggers", preview: "../assets/rooms/room-0167.preview.json")

Room168TriggerPayload:
  ; ice palace 2 route, room 0168 ($0168): triggers.
  includeAsset("../assets/rooms/room-0168.json", "som.room", section: "triggers", preview: "../assets/rooms/room-0168.preview.json")

Room169TriggerPayload:
  ; ice palace 2 route, room 016A ($016A): triggers.
  includeAsset("../assets/rooms/room-016a.json", "som.room", section: "triggers", preview: "../assets/rooms/room-016a.preview.json")

Room16BTriggerPayload:
  ; frost-gigas route, room 016B ($016B): triggers.
  includeAsset("../assets/rooms/room-016b.json", "som.room", section: "triggers", preview: "../assets/rooms/room-016b.preview.json")

Room16CTriggerPayload:
  ; frost-gigas route, room 016D ($016D): triggers.
  includeAsset("../assets/rooms/room-016d.json", "som.room", section: "triggers", preview: "../assets/rooms/room-016d.preview.json")

Room16FTriggerPayload:
  ; mandala-3 route, room 016F ($016F): triggers.
  includeAsset("../assets/rooms/room-016f.json", "som.room", section: "triggers", preview: "../assets/rooms/room-016f.preview.json")

Room170TriggerPayload:
  ; mandala-3 route, room 0170 ($0170): triggers.
  includeAsset("../assets/rooms/room-0170.json", "som.room", section: "triggers", preview: "../assets/rooms/room-0170.preview.json")

Room171TriggerPayload:
  ; chest route, room 0171 ($0171): triggers.
  includeAsset("../assets/rooms/room-0171.json", "som.room", section: "triggers", preview: "../assets/rooms/room-0171.preview.json")

Room172TriggerPayload:
  ; dark-palace-1 route, room 0172 ($0172): triggers.
  includeAsset("../assets/rooms/room-0172.json", "som.room", section: "triggers", preview: "../assets/rooms/room-0172.preview.json")

Room173TriggerPayload:
  ; Dark Palace 3 route, room 0175 ($0175): triggers.
  includeAsset("../assets/rooms/room-0175.json", "som.room", section: "triggers", preview: "../assets/rooms/room-0175.preview.json")

Room176TriggerPayload:
  ; Dark Palace 3 route, room 0176 ($0176): triggers.
  includeAsset("../assets/rooms/room-0176.json", "som.room", section: "triggers", preview: "../assets/rooms/room-0176.preview.json")

Room177TriggerPayload:
  ; Dark Palace 3 route, room 0177 ($0177): triggers.
  includeAsset("../assets/rooms/room-0177.json", "som.room", section: "triggers", preview: "../assets/rooms/room-0177.preview.json")

Room178TriggerPayload:
  ; desert-rescue capture review route, room 0178 ($0178): triggers.
  includeAsset("../assets/rooms/room-0178.json", "som.room", section: "triggers", preview: "../assets/rooms/room-0178.preview.json")

Room179TriggerPayload:
  ; emporer-castle route, room 0179 ($0179): triggers.
  includeAsset("../assets/rooms/room-0179.json", "som.room", section: "triggers", preview: "../assets/rooms/room-0179.preview.json")

Room17ATriggerPayload:
  ; emporer-castle-2 route, room 017A ($017A): triggers.
  includeAsset("../assets/rooms/room-017a.json", "som.room", section: "triggers", preview: "../assets/rooms/room-017a.preview.json")

Room17BTriggerPayload:
  ; emporer-castle-2 route, room 017B ($017B): triggers.
  includeAsset("../assets/rooms/room-017b.json", "som.room", section: "triggers", preview: "../assets/rooms/room-017b.preview.json")

Room17CTriggerPayload:
  ; emporer-castle route, room 017C ($017C): triggers.
  includeAsset("../assets/rooms/room-017c.json", "som.room", section: "triggers", preview: "../assets/rooms/room-017c.preview.json")

Room17DTriggerPayload:
  ; emporer-castle-2 route, room 017D ($017D): triggers.
  includeAsset("../assets/rooms/room-017d.json", "som.room", section: "triggers", preview: "../assets/rooms/room-017d.preview.json")

Room17ETriggerPayload:
  ; emporer-castle-2 route, room 017E ($017E): triggers.
  includeAsset("../assets/rooms/room-017e.json", "som.room", section: "triggers", preview: "../assets/rooms/room-017e.preview.json")

Room17FTriggerPayload:
  ; emporer-castle route, room 0180 ($0180): triggers.
  includeAsset("../assets/rooms/room-0180.json", "som.room", section: "triggers", preview: "../assets/rooms/room-0180.preview.json")

Room181TriggerPayload:
  ; emporer-castle route, room 0181 ($0181): triggers.
  includeAsset("../assets/rooms/room-0181.json", "som.room", section: "triggers", preview: "../assets/rooms/room-0181.preview.json")

Room182TriggerPayload:
  ; emporers-castle-3 route, room 0182 ($0182): triggers.
  includeAsset("../assets/rooms/room-0182.json", "som.room", section: "triggers", preview: "../assets/rooms/room-0182.preview.json")

Room183TriggerPayload:
  ; emporer-castle route, room 0183 ($0183): triggers.
  includeAsset("../assets/rooms/room-0183.json", "som.room", section: "triggers", preview: "../assets/rooms/room-0183.preview.json")

Room184TriggerPayload:
  ; emporer-castle route, room 0184 ($0184): triggers.
  includeAsset("../assets/rooms/room-0184.json", "som.room", section: "triggers", preview: "../assets/rooms/room-0184.preview.json")

Room185TriggerPayload:
  ; emporers-castle-3 route, room 0185 ($0185): triggers.
  includeAsset("../assets/rooms/room-0185.json", "som.room", section: "triggers", preview: "../assets/rooms/room-0185.preview.json")

Room186TriggerPayload:
  ; emporers-castle-3 route, room 0186 ($0186): triggers.
  includeAsset("../assets/rooms/room-0186.json", "som.room", section: "triggers", preview: "../assets/rooms/room-0186.preview.json")

Room187TriggerPayload:
  ; emporers-castle-3 route, room 0187 ($0187): triggers.
  includeAsset("../assets/rooms/room-0187.json", "som.room", section: "triggers", preview: "../assets/rooms/room-0187.preview.json")

Room189TriggerPayload:
  ; light house route, room 0189 ($0189): triggers.
  includeAsset("../assets/rooms/room-0189.json", "som.room", section: "triggers", preview: "../assets/rooms/room-0189.preview.json")

Room18ATriggerPayload:
  ; light house route, room 018A ($018A): triggers.
  includeAsset("../assets/rooms/room-018a.json", "som.room", section: "triggers", preview: "../assets/rooms/room-018a.preview.json")

Room18BTriggerPayload:
  ; light house route, room 018B ($018B): triggers.
  includeAsset("../assets/rooms/room-018b.json", "som.room", section: "triggers", preview: "../assets/rooms/room-018b.preview.json")

Room18CTriggerPayload:
  ; light house route, room 018C ($018C): triggers.
  includeAsset("../assets/rooms/room-018c.json", "som.room", section: "triggers", preview: "../assets/rooms/room-018c.preview.json")

Room190TriggerPayload:
  ; northtown-ruins route, room 0190 ($0190): triggers.
  includeAsset("../assets/rooms/room-0190.json", "som.room", section: "triggers", preview: "../assets/rooms/room-0190.preview.json")

Room191TriggerPayload:
  ; northtown-ruins-3 route, room 0191 ($0191): triggers.
  includeAsset("../assets/rooms/room-0191.json", "som.room", section: "triggers", preview: "../assets/rooms/room-0191.preview.json")

Room192TriggerPayload:
  ; northern-ruins-6 route, room 0192 ($0192): triggers.
  includeAsset("../assets/rooms/room-0192.json", "som.room", section: "triggers", preview: "../assets/rooms/room-0192.preview.json")

Room193TriggerPayload:
  ; northtown-ruins-3 route, room 0193 ($0193): triggers.
  includeAsset("../assets/rooms/room-0193.json", "som.room", section: "triggers", preview: "../assets/rooms/room-0193.preview.json")

Room194TriggerPayload:
  ; northtown-ruins-4 route, room 0194 ($0194): triggers.
  includeAsset("../assets/rooms/room-0194.json", "som.room", section: "triggers", preview: "../assets/rooms/room-0194.preview.json")

Room195TriggerPayload:
  ; northern-ruins-5 route, room 0195 ($0195): triggers.
  includeAsset("../assets/rooms/room-0195.json", "som.room", section: "triggers", preview: "../assets/rooms/room-0195.preview.json")

Room196TriggerPayload:
  ; northtown-ruins route, room 0196 ($0196): triggers.
  includeAsset("../assets/rooms/room-0196.json", "som.room", section: "triggers", preview: "../assets/rooms/room-0196.preview.json")

Room197TriggerPayload:
  ; northern-ruins-5 route, room 0197 ($0197): triggers.
  includeAsset("../assets/rooms/room-0197.json", "som.room", section: "triggers", preview: "../assets/rooms/room-0197.preview.json")

Room198TriggerPayload:
  ; northtown-ruins-3 route, room 0199 ($0199): triggers.
  includeAsset("../assets/rooms/room-0199.json", "som.room", section: "triggers", preview: "../assets/rooms/room-0199.preview.json")

Room19ATriggerPayload:
  ; Northtown Ruins side chamber ($019A): triggers.
  includeAsset("../assets/rooms/room-019a.json", "som.room", section: "triggers", preview: "../assets/rooms/room-019a.preview.json")

Room19CTriggerPayload:
  ; Grand Palace entrance ($019C): triggers.
  includeAsset("../assets/rooms/room-019c.json", "som.room", section: "triggers", preview: "../assets/rooms/room-019c.preview.json")

Room19DTriggerPayload:
  ; Grand Palace room 019D ($019D): triggers.
  includeAsset("../assets/rooms/room-019d.json", "som.room", section: "triggers", preview: "../assets/rooms/room-019d.preview.json")

Room19ETriggerPayload:
  ; Grand Palace room 019E ($019E): triggers.
  includeAsset("../assets/rooms/room-019e.json", "som.room", section: "triggers", preview: "../assets/rooms/room-019e.preview.json")

Room19FTriggerPayload:
  ; Grand Palace room 019F ($019F): triggers.
  includeAsset("../assets/rooms/room-019f.json", "som.room", section: "triggers", preview: "../assets/rooms/room-019f.preview.json")

Room1A0TriggerPayload:
  ; Grand Palace room 01A0 ($01A0): triggers.
  includeAsset("../assets/rooms/room-01a0.json", "som.room", section: "triggers", preview: "../assets/rooms/room-01a0.preview.json")

Room1A1TriggerPayload:
  ; Grand Palace room 01A1 ($01A1): triggers.
  includeAsset("../assets/rooms/room-01a1.json", "som.room", section: "triggers", preview: "../assets/rooms/room-01a1.preview.json")

Room1A2TriggerPayload:
  ; Hexas arena ($01A2): triggers.
  includeAsset("../assets/rooms/room-01a2.json", "som.room", section: "triggers", preview: "../assets/rooms/room-01a2.preview.json")

Room1A3TriggerPayload:
  ; Grand Palace final passage trigger list.
  includeAsset("../assets/rooms/room-01a3.json", "som.room", section: "triggers", preview: "../assets/rooms/room-01a3.preview.json")

Room1A4TriggerPayload:
  ; Mana Palace audience chamber ($01AE): triggers.
  includeAsset("../assets/rooms/room-01ae.json", "som.room", section: "triggers", preview: "../assets/rooms/room-01ae.preview.json")

Room1AFTriggerPayload:
  ; Dryad chamber ($01AF): triggers.
  includeAsset("../assets/rooms/room-01af.json", "som.room", section: "triggers", preview: "../assets/rooms/room-01af.preview.json")

Room1B0TriggerPayload:
  ; Lost Continent tunnel entrance ($01B0): triggers.
  includeAsset("../assets/rooms/room-01b0.json", "som.room", section: "triggers", preview: "../assets/rooms/room-01b0.preview.json")

Room1B1TriggerPayload:
  ; Underground coral switch tunnel ($01B1): triggers.
  includeAsset("../assets/rooms/room-01b1.json", "som.room", section: "triggers", preview: "../assets/rooms/room-01b1.preview.json")

Room1B2TriggerPayload:
  ; Hydra arena ($01B2): triggers.
  includeAsset("../assets/rooms/room-01b2.json", "som.room", section: "triggers", preview: "../assets/rooms/room-01b2.preview.json")

Room1B3TriggerPayload:
  ; Underground passage after Hydra ($01B3): triggers.
  includeAsset("../assets/rooms/room-01b3.json", "som.room", section: "triggers", preview: "../assets/rooms/room-01b3.preview.json")

Room1B4TriggerPayload:
  ; Underground City approach ($01B4): triggers.
  includeAsset("../assets/rooms/room-01b4.json", "som.room", section: "triggers", preview: "../assets/rooms/room-01b4.preview.json")

Room1BCTrigger00:
  ; Room $01BC trigger words.
  includeAsset("../assets/rooms/room-01bc.json", "som.room", section: "triggers", preview: "../assets/rooms/room-01bc.preview.json")

Room1BDTrigger00:
  ; Room $01BD trigger words.
  includeAsset("../assets/rooms/room-01bd.json", "som.room", section: "triggers", preview: "../assets/rooms/room-01bd.preview.json")

Room1BETrigger00:
  ; Room $01BE trigger words.
  includeAsset("../assets/rooms/room-01be.json", "som.room", section: "triggers", preview: "../assets/rooms/room-01be.preview.json")

Room1C0TriggerPayload:
  ; Gnome dungeon - Fire Gigas arena ($01EF): triggers.
  includeAsset("../assets/rooms/room-01ef.json", "som.room", section: "triggers", preview: "../assets/rooms/room-01ef.preview.json")

Room1FFInitialEventWord:
  ; The final trigger list includes 33 $FFFF words accessible to the unchecked tile reader.
  includeAsset("../assets/rooms/room-01ff.json", "som.room", section: "triggers",
    symbols: {
      TerminalRoomTileTriggerWords: { region: "TerminalRoomTileTriggerWords", offset: 2, size: 0 },
      TerminalRoomTileTriggerTrailingFFFFStorage: { region: "TerminalRoomTileTriggerTrailingFFFFStorage", offset: 22, size: 0 }
    })

Room008ObjectPayload:
  ; Landing transition ($0008): no named entities.
  includeAsset("../assets/rooms/room-0008.json", "som.room", section: "objects", preview: "../assets/rooms/room-0008.preview.json")

Room00EHeader:
  ; Room $000E header and objects.
  includeAsset("../assets/rooms/room-000e.json", "som.room", section: "objects", preview: "../assets/rooms/room-000e.preview.json")

Room000FHeader:
  ; Room $000F header and objects.
  includeAsset("../assets/rooms/room-000f.json", "som.room", section: "objects", preview: "../assets/rooms/room-000f.preview.json")

RoomHeader0010Potos:
  ; Potos south route ($0010): 2 Kid Goblin, 6 Rabite, 7 Lullabud, 5 Mushboom.
  includeAsset("../assets/rooms/room-0010.json", "som.room", section: "objects", preview: "../assets/rooms/room-0010.preview.json")

Room011ObjectPayload:
  ; Joch trial cave ($0011): 12 Nitro Pumpkin, 10 Shape Shifter, 4 Marmablue.
  includeAsset("../assets/rooms/room-0011.json", "som.room", section: "objects", preview: "../assets/rooms/room-0011.preview.json")

Room012ObjectPayload:
  ; mandala-6 route, room 0012 ($0012): Jehk, Old man in Joch's trial.
  includeAsset("../assets/rooms/room-0012.json", "som.room", section: "objects", preview: "../assets/rooms/room-0012.preview.json")

WaterPalaceRoom13Header:
  ; Water Palace cannon clearing ($0013): Dyluck, 4 Armored guard model.
  includeAsset("../assets/rooms/room-0013.json", "som.room", section: "objects", preview: "../assets/rooms/room-0013.preview.json")

Room0014Header:
  ; empire-2 route, room 0014 ($0014): 2 Iffish, 12 Dinofish, 14 Blue Drop, 3 Mad Mallard.
  includeAsset("../assets/rooms/room-0014.json", "som.room", section: "objects", preview: "../assets/rooms/room-0014.preview.json")

Room015ObjectPayload:
  ; northtown-1 route, room 0015 ($0015): Phanna role, Krissie role, 5 Ghoul, 2 Chest.
  includeAsset("../assets/rooms/room-0015.json", "som.room", section: "objects", preview: "../assets/rooms/room-0015.preview.json")

Room016ObjectPayload:
  ; flammie-flying route, room 0016 ($0016): no named entities.
  includeAsset("../assets/rooms/room-0016.json", "som.room", section: "objects", preview: "../assets/rooms/room-0016.preview.json")

Room017ObjectPayload:
  ; Pandora-Gaia Navel route ($0017): 8 Lullabud, 8 Mushboom, 5 Buzz Bee, 4 Rabite.
  includeAsset("../assets/rooms/room-0017.json", "som.room", section: "objects", preview: "../assets/rooms/room-0017.preview.json")

Room018ObjectPayload:
  ; sage event tasnica route, room 0018 ($0018): 3 Armored guard model.
  includeAsset("../assets/rooms/room-0018.json", "som.room", section: "objects", preview: "../assets/rooms/room-0018.preview.json")

Room019ObjectPayload:
  ; Gaia Navel exterior ($0019): 7 Lullabud, 12 Buzz Bee, 2 Mushboom.
  includeAsset("../assets/rooms/room-0019.json", "som.room", section: "objects", preview: "../assets/rooms/room-0019.preview.json")

Room01AObjectPayload:
  ; sage event tasnica route, room 001A ($001A): Armored guard model.
  includeAsset("../assets/rooms/room-001a.json", "som.room", section: "objects", preview: "../assets/rooms/room-001a.preview.json")

Room01BObjectPayload:
  ; Flower clearing ($001B): Elderly man model, used for the Potos Elder and Northtown residents with different palettes, 5 Lullabud.
  includeAsset("../assets/rooms/room-001b.json", "som.room", section: "objects", preview: "../assets/rooms/room-001b.preview.json")

Room01CObjectPayload:
  ; Haunted woods entrance ($001C): Neko, 10 Chobin Hood.
  includeAsset("../assets/rooms/room-001c.json", "som.room", section: "objects", preview: "../assets/rooms/room-001c.preview.json")

Room01DObjectPayload:
  ; Haunted woods axe gate ($001D): 2 Mushboom, 3 Blat, 4 Chobin Hood.
  includeAsset("../assets/rooms/room-001d.json", "som.room", section: "objects", preview: "../assets/rooms/room-001d.preview.json")

Room01EObjectPayload:
  ; Haunted woods switch ($001E): Eye Spy, Blat, 2 Mushboom, 2 Chobin Hood, Buzz Bee.
  includeAsset("../assets/rooms/room-001e.json", "som.room", section: "objects", preview: "../assets/rooms/room-001e.preview.json")

Room01FObjectPayload:
  ; Haunted woods final teleporter ($001F): 3 Chobin Hood, 3 Blat, Mushboom.
  includeAsset("../assets/rooms/room-001f.json", "som.room", section: "objects", preview: "../assets/rooms/room-001f.preview.json")

Room020ObjectPayload:
  ; sage event pre moon palace route, room 0020 ($0020): 2 Robin Foot.
  includeAsset("../assets/rooms/room-0020.json", "som.room", section: "objects", preview: "../assets/rooms/room-0020.preview.json")

Room021ObjectPayload:
  ; sage event pre moon palace route, room 0021 ($0021): Robin Foot.
  includeAsset("../assets/rooms/room-0021.json", "som.room", section: "objects", preview: "../assets/rooms/room-0021.preview.json")

Room022ObjectPayload:
  ; moon palace route, room 0022 ($0022): Robin Foot.
  includeAsset("../assets/rooms/room-0022.json", "som.room", section: "objects", preview: "../assets/rooms/room-0022.preview.json")

Room023ObjectPayload:
  ; sage event pre moon palace route, room 0023 ($0023): Crystal Orb, 2 Marmablue.
  includeAsset("../assets/rooms/room-0023.json", "som.room", section: "objects", preview: "../assets/rooms/room-0023.preview.json")

Room024ObjectPayload:
  ; sage event tasnica route, room 0024 ($0024): 9 conditional entity placements.
  includeAsset("../assets/rooms/room-0024.json", "som.room", section: "objects", preview: "../assets/rooms/room-0024.preview.json")

Room025ObjectPayload:
  ; sage event tasnica route, room 0025 ($0025): Man (exit guard / house villager), Raccoon Cap Boy, Woman (house / village), Merchant (bar, inn and shop), 3 Armored guard model.
  includeAsset("../assets/rooms/room-0025.json", "som.room", section: "objects", preview: "../assets/rooms/room-0025.preview.json")

Room026Header:
  ; Room $0026 header and objects.
  includeAsset("../assets/rooms/room-0026.json", "som.room", section: "objects", preview: "../assets/rooms/room-0026.preview.json",
    symbols: {
      Room026Entity00: { region: "Room026Entity00", offset: 8, size: 0 }
    })

Room027ObjectPayload:
  ; matango-path: scene research route, room 0027 ($0027): 5 Crawler, 3 Steamed Crab, 2 Silktail, 2 Nemesis Owl, Flying Dragon.
  includeAsset("../assets/rooms/room-0027.json", "som.room", section: "objects", preview: "../assets/rooms/room-0027.preview.json")

Room028ObjectPayload:
  ; matango-path: scene research route, room 0028 ($0028): 3 Crawler, 3 Silktail, 4 Steamed Crab, 3 Water Thug, Nemesis Owl, Flying Dragon.
  includeAsset("../assets/rooms/room-0028.json", "som.room", section: "objects", preview: "../assets/rooms/room-0028.preview.json")

Room029ObjectPayload:
  ; Great Forest approach ($0029): Crystal Orb, 9 Crawler, 3 Silktail, 2 Nemesis Owl, Flying Dragon.
  includeAsset("../assets/rooms/room-0029.json", "som.room", section: "objects", preview: "../assets/rooms/room-0029.preview.json")

Room02AObjectPayload:
  ; Underground City ($002A): 8 Metal Crawler, 7 Steelpion, 8 Captain Duck, 6 Fierce Head, 8 Kimono Wizard, 6 Dark Knight.
  includeAsset("../assets/rooms/room-002a.json", "som.room", section: "objects", preview: "../assets/rooms/room-002a.preview.json")

Room02BHeader:
  ; Room $002B header and objects.
  includeAsset("../assets/rooms/room-002b.json", "som.room", section: "objects", preview: "../assets/rooms/room-002b.preview.json",
    symbols: {
      Room02BEntity00: { region: "Room02BEntity00", offset: 8, size: 0 }
    })

Room02CHeader:
  ; Room $002C header and objects.
  includeAsset("../assets/rooms/room-002c.json", "som.room", section: "objects", preview: "../assets/rooms/room-002c.preview.json",
    symbols: {
      Room02CEntity00: { region: "Room02CEntity00", offset: 8, size: 0 }
    })

Room02DHeader:
  ; Room $002D header and objects.
  includeAsset("../assets/rooms/room-002d.json", "som.room", section: "objects", preview: "../assets/rooms/room-002d.preview.json",
    symbols: {
      Room02DEntity00: { region: "Room02DEntity00", offset: 8, size: 0 }
    })

Room02EHeader:
  ; Room $002E header and objects.
  includeAsset("../assets/rooms/room-002e.json", "som.room", section: "objects", preview: "../assets/rooms/room-002e.preview.json",
    symbols: {
      Room02EEntity00: { region: "Room02EEntity00", offset: 8, size: 0 }
    })

Room02FObjectPayload:
  ; Wind Palace approach ($002F): no named entities.
  includeAsset("../assets/rooms/room-002f.json", "som.room", section: "objects", preview: "../assets/rooms/room-002f.preview.json")

Room030ObjectPayload:
  ; sage event pre moon palace route, room 0030 ($0030): 3 Marmablue.
  includeAsset("../assets/rooms/room-0030.json", "som.room", section: "objects", preview: "../assets/rooms/room-0030.preview.json")

Room031ObjectPayload:
  ; Upper Lands winter ($0031): 7 Steamed Crab, 3 Nemesis Owl, Flying Dragon.
  includeAsset("../assets/rooms/room-0031.json", "som.room", section: "objects", preview: "../assets/rooms/room-0031.preview.json")

Room033ObjectPayload:
  ; sage event tasnica route, room 0033 ($0033): 2 King model, 2 Jema, 8 Armored guard model.
  includeAsset("../assets/rooms/room-0033.json", "som.room", section: "objects", preview: "../assets/rooms/room-0033.preview.json")

Room034ObjectPayload:
  ; Upper Lands spring ($0034): Neko, 10 Silktail, Steamed Crab, Flying Dragon.
  includeAsset("../assets/rooms/room-0034.json", "som.room", section: "objects", preview: "../assets/rooms/room-0034.preview.json")

Room035ObjectPayload:
  ; Upper Lands summer ($0035): 3 Silktail, 8 Water Thug, Flying Dragon.
  includeAsset("../assets/rooms/room-0035.json", "som.room", section: "objects", preview: "../assets/rooms/room-0035.preview.json")

Room036ObjectPayload:
  ; Upper Lands autumn ($0036): 2 Water Thug, 8 Nemesis Owl, Flying Dragon.
  includeAsset("../assets/rooms/room-0036.json", "som.room", section: "objects", preview: "../assets/rooms/room-0036.preview.json")

Room037ObjectPayload:
  ; Upper Lands landing and Moogle camp ($0037): Watts (entity 9C): shared Dwarf graphics, separate eight-frame list.
  includeAsset("../assets/rooms/room-0037.json", "som.room", section: "objects", preview: "../assets/rooms/room-0037.preview.json")

Room038ObjectPayload:
  ; Sprite Village ($0038): 3 Flying Dragon.
  includeAsset("../assets/rooms/room-0038.json", "som.room", section: "objects", preview: "../assets/rooms/room-0038.preview.json")

Room039ObjectPayload:
  ; Upper Lands cannon clearing ($0039): 5 Cannon assembly component, Cannon idle component, 2 White Smoke Puff, Cannon operator.
  includeAsset("../assets/rooms/room-0039.json", "som.room", section: "objects", preview: "../assets/rooms/room-0039.preview.json")

Room03AObjectPayload:
  ; Occupied Moogle Village ($003A): 3 Pebbler.
  includeAsset("../assets/rooms/room-003a.json", "som.room", section: "objects", preview: "../assets/rooms/room-003a.preview.json")

Room03BObjectPayload:
  ; Rescued Moogle Village ($003B): Watts (entity 9C): shared Dwarf graphics, separate eight-frame list, Neko, 2 Chest.
  includeAsset("../assets/rooms/room-003b.json", "som.room", section: "objects", preview: "../assets/rooms/room-003b.preview.json")

Room03CObjectPayload:
  ; Spring Beak arena ($003C): Spring Beak.
  includeAsset("../assets/rooms/room-003c.json", "som.room", section: "objects", preview: "../assets/rooms/room-003c.preview.json")

Room03DObjectPayload:
  ; mandala-3 route, room 003D ($003D): 5 Bomb Bee, 8 Trap Flower.
  includeAsset("../assets/rooms/room-003d.json", "som.room", section: "objects", preview: "../assets/rooms/room-003d.preview.json")

Room03EObjectPayload:
  ; mandala-4 route, room 003E ($003E): Neko, 6 Eggatrice, 6 Bomb Bee, 6 Trap Flower.
  includeAsset("../assets/rooms/room-003e.json", "som.room", section: "objects", preview: "../assets/rooms/room-003e.preview.json")

Room03FObjectPayload:
  ; mandala route, room 003F ($003F): 7 conditional entity placements.
  includeAsset("../assets/rooms/room-003f.json", "som.room", section: "objects", preview: "../assets/rooms/room-003f.preview.json")

Room040ObjectPayload:
  ; mandala route, room 0040 ($0040): 7 conditional entity placements.
  includeAsset("../assets/rooms/room-0040.json", "som.room", section: "objects", preview: "../assets/rooms/room-0040.preview.json")

Room041ObjectPayload:
  ; mandala-2 route, room 0041 ($0041): 7 Mandala temple memory orb.
  includeAsset("../assets/rooms/room-0041.json", "som.room", section: "objects", preview: "../assets/rooms/room-0041.preview.json")

Room042ObjectPayload:
  ; mandala-2 route, room 0042 ($0042): no named entities.
  includeAsset("../assets/rooms/room-0042.json", "som.room", section: "objects", preview: "../assets/rooms/room-0042.preview.json")

Room043ObjectPayload:
  ; desert-2 capture review route, room 0043 ($0043): 3 Spider Legs, 3 Pumpkin Bomb.
  includeAsset("../assets/rooms/room-0043.json", "som.room", section: "objects", preview: "../assets/rooms/room-0043.preview.json")

Room044ObjectPayload:
  ; go-to-desert capture review route, room 0044 ($0044): 6 Sand Stinger, Flying Dragon.
  includeAsset("../assets/rooms/room-0044.json", "som.room", section: "objects", preview: "../assets/rooms/room-0044.preview.json")

Room045ObjectPayload:
  ; desert-rescue capture review route, room 0045 ($0045): 7 Spider Legs.
  includeAsset("../assets/rooms/room-0045.json", "som.room", section: "objects", preview: "../assets/rooms/room-0045.preview.json")

Room046ObjectPayload:
  ; returned-salamando route, room 0046 ($0046): 5 Spider Legs.
  includeAsset("../assets/rooms/room-0046.json", "som.room", section: "objects", preview: "../assets/rooms/room-0046.preview.json")

Room047Header:
  ; Room $0047 header and objects.
  includeAsset("../assets/rooms/room-0047.json", "som.room", section: "objects", preview: "../assets/rooms/room-0047.preview.json",
    symbols: {
      Room047Entity00: { region: "Room047Entity00", offset: 8, size: 0 }
    })

Room048ObjectPayload:
  ; Joch doppelganger arena ($0048): Shadow X1, Shadow X2, Shadow X3.
  includeAsset("../assets/rooms/room-0048.json", "som.room", section: "objects", preview: "../assets/rooms/room-0048.preview.json")

Room049ObjectPayload:
  ; Neko cave ($0049): Neko.
  includeAsset("../assets/rooms/room-0049.json", "som.room", section: "objects", preview: "../assets/rooms/room-0049.preview.json")

Room04BObjectPayload:
  ; enter ice palace route, room 004B ($004B): 2 Shellblast.
  includeAsset("../assets/rooms/room-004b.json", "som.room", section: "objects", preview: "../assets/rooms/room-004b.preview.json")

Room04CObjectPayload:
  ; post boss village route, room 004C ($004C): 6 Howler, 6 Shellblast, 4 LA Funk.
  includeAsset("../assets/rooms/room-004c.json", "som.room", section: "objects", preview: "../assets/rooms/room-004c.preview.json")

Room04DObjectPayload:
  ; ice countru 2 route, room 004D ($004D): 8 Howler, 5 LA Funk, 3 Pebbler, Flying Dragon.
  includeAsset("../assets/rooms/room-004d.json", "som.room", section: "objects", preview: "../assets/rooms/room-004d.preview.json")

Room04EObjectPayload:
  ; ice neko route, room 004E ($004E): Neko.
  includeAsset("../assets/rooms/room-004e.json", "som.room", section: "objects", preview: "../assets/rooms/room-004e.preview.json")

Room04FObjectPayload:
  ; ice countru 2 route, room 004F ($004F): Boreal Face.
  includeAsset("../assets/rooms/room-004f.json", "som.room", section: "objects", preview: "../assets/rooms/room-004f.preview.json")

Room050ObjectPayload:
  ; inn to iceland route, room 0050 ($0050): 14 Howler.
  includeAsset("../assets/rooms/room-0050.json", "som.room", section: "objects", preview: "../assets/rooms/room-0050.preview.json")

Room051ObjectPayload:
  ; ice countru 2 route, room 0051 ($0051): 11 Howler, 4 Pebbler, 2 Shellblast.
  includeAsset("../assets/rooms/room-0051.json", "som.room", section: "objects", preview: "../assets/rooms/room-0051.preview.json")

Room052ObjectPayload:
  ; northtown-1 route, room 0052 ($0052): 2 Empire Soldier, 7 Armored Man.
  includeAsset("../assets/rooms/room-0052.json", "som.room", section: "objects", preview: "../assets/rooms/room-0052.preview.json")

Room053ObjectPayload:
  ; enter ice palace route, room 0053 ($0053): Shellblast, 2 Howler.
  includeAsset("../assets/rooms/room-0053.json", "som.room", section: "objects", preview: "../assets/rooms/room-0053.preview.json")

Room054ObjectPayload:
  ; go-to-desert capture review route, room 0054 ($0054): no named entities.
  includeAsset("../assets/rooms/room-0054.json", "som.room", section: "objects", preview: "../assets/rooms/room-0054.preview.json")

Room055ObjectPayload:
  ; go-to-desert capture review route, room 0055 ($0055): 6 Sand Stinger.
  includeAsset("../assets/rooms/room-0055.json", "som.room", section: "objects", preview: "../assets/rooms/room-0055.preview.json")

Room056ObjectPayload:
  ; go-to-desert capture review route, room 0056 ($0056): 3 Sand Stinger, 3 Pebbler.
  includeAsset("../assets/rooms/room-0056.json", "som.room", section: "objects", preview: "../assets/rooms/room-0056.preview.json")

Room057ObjectPayload:
  ; go-to-desert capture review route, room 0057 ($0057): 6 Spider Legs.
  includeAsset("../assets/rooms/room-0057.json", "som.room", section: "objects", preview: "../assets/rooms/room-0057.preview.json")

Room058ObjectPayload:
  ; go-to-desert capture review route, room 0058 ($0058): 2 Spider Legs, 4 Pumpkin Bomb.
  includeAsset("../assets/rooms/room-0058.json", "som.room", section: "objects", preview: "../assets/rooms/room-0058.preview.json")

Room059ObjectPayload:
  ; desert-rescue capture review route, room 0059 ($0059): 9 conditional entity placements.
  includeAsset("../assets/rooms/room-0059.json", "som.room", section: "objects", preview: "../assets/rooms/room-0059.preview.json")

Room05AObjectPayload:
  ; returned-salamando route, room 005A ($005A): 2 Robin Foot, 2 Sand Stinger, 3 Spider Legs.
  includeAsset("../assets/rooms/room-005a.json", "som.room", section: "objects", preview: "../assets/rooms/room-005a.preview.json")

Room05BObjectPayload:
  ; boat-boss capture review route, room 005B ($005B): Morie (Captain), Meria (Captain Grandpa), Sergo, 3 Armored guard model.
  includeAsset("../assets/rooms/room-005b.json", "som.room", section: "objects", preview: "../assets/rooms/room-005b.preview.json")

Room05CObjectPayload:
  ; magic route, room 005C ($005C): 3 Spider Legs, 3 Mad Mallard, Flying Dragon.
  includeAsset("../assets/rooms/room-005c.json", "som.room", section: "objects", preview: "../assets/rooms/room-005c.preview.json")

Room05DObjectPayload:
  ; returned-salamando route, room 005D ($005D): 2 Spider Legs, 4 Mad Mallard.
  includeAsset("../assets/rooms/room-005d.json", "som.room", section: "objects", preview: "../assets/rooms/room-005d.preview.json")

Room05EObjectPayload:
  ; returned-salamando route, room 005E ($005E): 6 Spider Legs.
  includeAsset("../assets/rooms/room-005e.json", "som.room", section: "objects", preview: "../assets/rooms/room-005e.preview.json")

Room05FObjectPayload:
  ; magic route, room 005F ($005F): 5 Spider Legs.
  includeAsset("../assets/rooms/room-005f.json", "som.room", section: "objects", preview: "../assets/rooms/room-005f.preview.json")

Room060ObjectPayload:
  ; sage event pre moon palace route, room 0060 ($0060): 6 Mad Mallard.
  includeAsset("../assets/rooms/room-0060.json", "som.room", section: "objects", preview: "../assets/rooms/room-0060.preview.json")

Room061ObjectPayload:
  ; returned-salamando route, room 0061 ($0061): 5 Mad Mallard.
  includeAsset("../assets/rooms/room-0061.json", "som.room", section: "objects", preview: "../assets/rooms/room-0061.preview.json")

Room062ObjectPayload:
  ; desert-2 capture review route, room 0062 ($0062): Geshtar (Ghestal), 4 Empire Soldier, 3 Armored guard model.
  includeAsset("../assets/rooms/room-0062.json", "som.room", section: "objects", preview: "../assets/rooms/room-0062.preview.json")

Room063ObjectPayload:
  ; desert-boat-2 capture review route, room 0063 ($0063): Geshtar (Ghestal), 4 Empire Soldier, 3 Armored guard model.
  includeAsset("../assets/rooms/room-0063.json", "som.room", section: "objects", preview: "../assets/rooms/room-0063.preview.json")

Room064ObjectPayload:
  ; emporers-castle-3 route, room 0064 ($0064): Mech Rider, King Truffle.
  includeAsset("../assets/rooms/room-0064.json", "som.room", section: "objects", preview: "../assets/rooms/room-0064.preview.json")

Room065ObjectPayload:
  ; Finale room ($0065): objects.
  includeAsset("../assets/rooms/room-0065.json", "som.room", section: "objects", preview: "../assets/rooms/room-0065.preview.json")

Room066ObjectPayload:
  ; Finale room ($0066): objects.
  includeAsset("../assets/rooms/room-0066.json", "som.room", section: "objects", preview: "../assets/rooms/room-0066.preview.json")

Room067ObjectPayload:
  ; Finale room ($0067): objects.
  includeAsset("../assets/rooms/room-0067.json", "som.room", section: "objects", preview: "../assets/rooms/room-0067.preview.json")

Room068ObjectPayload:
  ; Finale room ($0068): objects.
  includeAsset("../assets/rooms/room-0068.json", "som.room", section: "objects", preview: "../assets/rooms/room-0068.preview.json")

Room069ObjectPayload:
  ; Finale room ($0069): objects.
  includeAsset("../assets/rooms/room-0069.json", "som.room", section: "objects", preview: "../assets/rooms/room-0069.preview.json")

Room06AObjectPayload:
  ; Finale room ($006A): objects.
  includeAsset("../assets/rooms/room-006a.json", "som.room", section: "objects", preview: "../assets/rooms/room-006a.preview.json")

Room06BObjectPayload:
  ; Finale room ($006B): objects.
  includeAsset("../assets/rooms/room-006b.json", "som.room", section: "objects", preview: "../assets/rooms/room-006b.preview.json")

Room06CObjectPayload:
  ; Finale room ($006C): objects.
  includeAsset("../assets/rooms/room-006c.json", "som.room", section: "objects", preview: "../assets/rooms/room-006c.preview.json")

WaterPalaceRoom6DHeader:
  ; Room $006D header and objects.
  includeAsset("../assets/rooms/room-006d.json", "som.room", section: "objects", preview: "../assets/rooms/room-006d.preview.json")

Room06EObjectPayload:
  ; Lighthouse caretaker room ($006E): Pecard, lighthouse caretaker.
  includeAsset("../assets/rooms/room-006e.json", "som.room", section: "objects", preview: "../assets/rooms/room-006e.preview.json")

Room06FObjectPayload:
  ; Gold Tower - Blue Spike arena ($006F): Blue Spike.
  includeAsset("../assets/rooms/room-006f.json", "som.room", section: "objects", preview: "../assets/rooms/room-006f.preview.json")

Room070ObjectPayload:
  ; light house route, room 0070 ($0070): no named entities.
  includeAsset("../assets/rooms/room-0070.json", "som.room", section: "objects", preview: "../assets/rooms/room-0070.preview.json")

Room071ObjectPayload:
  ; Gold City ($0071): 8 conditional entity placements.
  includeAsset("../assets/rooms/room-0071.json", "som.room", section: "objects", preview: "../assets/rooms/room-0071.preview.json")

Room072ObjectPayload:
  ; empire-1 route, room 0072 ($0072): 9 conditional entity placements.
  includeAsset("../assets/rooms/room-0072.json", "som.room", section: "objects", preview: "../assets/rooms/room-0072.preview.json")

Room073ObjectPayload:
  ; sewer-1 route, room 0073 ($0073): 9 conditional entity placements.
  includeAsset("../assets/rooms/room-0073.json", "som.room", section: "objects", preview: "../assets/rooms/room-0073.preview.json")

Room074ObjectPayload:
  ; Gold City and the locked tower route, room 0074 ($0074): no named entities.
  includeAsset("../assets/rooms/room-0074.json", "som.room", section: "objects", preview: "../assets/rooms/room-0074.preview.json")

Room075ObjectPayload:
  ; Gold Tower - first floor ($0075): Chest, 5 Beast Zombie, Dark Ninja, Wizard Eye.
  includeAsset("../assets/rooms/room-0075.json", "som.room", section: "objects", preview: "../assets/rooms/room-0075.preview.json")

Room076ObjectPayload:
  ; Gold Tower - upper floor ($0076): Chest, Dark Ninja, 2 Beast Zombie, Emberman.
  includeAsset("../assets/rooms/room-0076.json", "som.room", section: "objects", preview: "../assets/rooms/room-0076.preview.json")

Room077ObjectPayload:
  ; Gold Tower - Gorgon Bull arena ($0077): Gorgon Bull.
  includeAsset("../assets/rooms/room-0077.json", "som.room", section: "objects", preview: "../assets/rooms/room-0077.preview.json")

Room078ObjectPayload:
  ; Gold Tower - Lumina and Light Seed chamber ($0078): 2 Mana Seed, Lumina.
  includeAsset("../assets/rooms/room-0078.json", "som.room", section: "objects", preview: "../assets/rooms/room-0078.preview.json")

Room079ObjectPayload:
  ; sage event tasnica route, room 0079 ($0079): Dark Stalker, King model.
  includeAsset("../assets/rooms/room-0079.json", "som.room", section: "objects", preview: "../assets/rooms/room-0079.preview.json")

Room07AObjectPayload:
  ; sewer-1 route, room 007A ($007A): 8 conditional entity placements.
  includeAsset("../assets/rooms/room-007a.json", "som.room", section: "objects", preview: "../assets/rooms/room-007a.preview.json")

Room07BObjectPayload:
  ; sewer-1 route, room 007B ($007B): 11 conditional entity placements.
  includeAsset("../assets/rooms/room-007b.json", "som.room", section: "objects", preview: "../assets/rooms/room-007b.preview.json")

Room07CObjectPayload:
  ; empire-1 route, room 007C ($007C): Mara.
  includeAsset("../assets/rooms/room-007c.json", "som.room", section: "objects", preview: "../assets/rooms/room-007c.preview.json")

Room07DObjectPayload:
  ; Gold City interiors ($007D): 10 conditional entity placements.
  includeAsset("../assets/rooms/room-007d.json", "som.room", section: "objects", preview: "../assets/rooms/room-007d.preview.json")

Room07EObjectPayload:
  ; sewer-1 route, room 007E ($007E): 7 conditional entity placements.
  includeAsset("../assets/rooms/room-007e.json", "som.room", section: "objects", preview: "../assets/rooms/room-007e.preview.json")

Room07FObjectPayload:
  ; empire-1 route, room 007F ($007F): 2 Merchant (bar, inn and shop).
  includeAsset("../assets/rooms/room-007f.json", "som.room", section: "objects", preview: "../assets/rooms/room-007f.preview.json")

Room080ObjectPayload:
  ; Sword clearing ($0080): no named entities.
  includeAsset("../assets/rooms/room-0080.json", "som.room", section: "objects", preview: "../assets/rooms/room-0080.preview.json")

RoomHeader0081Potos:
  ; First Rabite room ($0081): 11 Rabite.
  includeAsset("../assets/rooms/room-0081.json", "som.room", section: "objects", preview: "../assets/rooms/room-0081.preview.json")

RoomHeader0082Potos:
  ; Sign room ($0082): 10 Rabite.
  includeAsset("../assets/rooms/room-0082.json", "som.room", section: "objects", preview: "../assets/rooms/room-0082.preview.json")

RoomHeader0083Potos:
  ; Potos village ($0083): 10 conditional entity placements.
  includeAsset("../assets/rooms/room-0083.json", "som.room", section: "objects", preview: "../assets/rooms/room-0083.preview.json")

Room0084Header:
  ; Neko's house exterior ($0084): no named entities.
  includeAsset("../assets/rooms/room-0084.json", "som.room", section: "objects", preview: "../assets/rooms/room-0084.preview.json")

Room085ObjectPayload:
  ; Goblin rescue camp ($0085): 8 Kid Goblin.
  includeAsset("../assets/rooms/room-0085.json", "som.room", section: "objects", preview: "../assets/rooms/room-0085.preview.json")

Room086ObjectPayload:
  ; cave-opens: scene research route, room 0086 ($0086): Flammie head component, paired with body model CD, Flammie body component, paired with head model B5.
  includeAsset("../assets/rooms/room-0086.json", "som.room", section: "objects", preview: "../assets/rooms/room-0086.preview.json")

WaterPalaceRoom87Header:
  ; Room $0087 header and objects.
  includeAsset("../assets/rooms/room-0087.json", "som.room", section: "objects", preview: "../assets/rooms/room-0087.preview.json")

WaterPalaceRoom88Header:
  ; Water Palace exterior ($0088): Jema, Water Thug, 6 Iffish.
  includeAsset("../assets/rooms/room-0088.json", "som.room", section: "objects", preview: "../assets/rooms/room-0088.preview.json")

WaterPalaceRoom89Header:
  ; Water Palace foyer ($0089): Jema.
  includeAsset("../assets/rooms/room-0089.json", "som.room", section: "objects", preview: "../assets/rooms/room-0089.preview.json")

Room008AHeader:
  ; northtown-1 route, room 008A ($008A): 5 conditional entity placements.
  includeAsset("../assets/rooms/room-008a.json", "som.room", section: "objects", preview: "../assets/rooms/room-008a.preview.json")

WaterPalaceRoom8BHeader:
  ; Water Palace seed chamber after Jabberwocky ($008B): 2 Mana Seed, 2 Luka, 3 Jema.
  includeAsset("../assets/rooms/room-008b.json", "som.room", section: "objects", preview: "../assets/rooms/room-008b.preview.json")

Room008CHeader:
  ; Water Palace corridor ($008C): 3 Water Thug.
  includeAsset("../assets/rooms/room-008c.json", "som.room", section: "objects", preview: "../assets/rooms/room-008c.preview.json")

Room08EObjectPayload:
  ; Occupied Water Palace seed chamber ($008E): Luka, Geshtar (Ghestal), 5 Empire Soldier, Mana Seed.
  includeAsset("../assets/rooms/room-008e.json", "som.room", section: "objects", preview: "../assets/rooms/room-008e.preview.json")

Room08FObjectPayload:
  ; Jabberwocky arena ($008F): 3 Jabberwocky.
  includeAsset("../assets/rooms/room-008f.json", "som.room", section: "objects", preview: "../assets/rooms/room-008f.preview.json")

Room090ObjectPayload:
  ; Pandora town ($0090): 3 Armored guard model, Man (exit guard / house villager), Woman (house / village), Young woman (shared model), Grandmother / elderly villager, Phanna role.
  includeAsset("../assets/rooms/room-0090.json", "som.room", section: "objects", preview: "../assets/rooms/room-0090.preview.json")

Room091ObjectPayload:
  ; Pandora castle approach ($0091): no named entities.
  includeAsset("../assets/rooms/room-0091.json", "som.room", section: "objects", preview: "../assets/rooms/room-0091.preview.json")

Room092ObjectPayload:
  ; Finale room ($0092): objects.
  includeAsset("../assets/rooms/room-0092.json", "som.room", section: "objects", preview: "../assets/rooms/room-0092.preview.json")

Room093ObjectPayload:
  ; Finale room ($0093): objects.
  includeAsset("../assets/rooms/room-0093.json", "som.room", section: "objects", preview: "../assets/rooms/room-0093.preview.json")

Room094ObjectPayload:
  ; Finale room ($0094): objects.
  includeAsset("../assets/rooms/room-0094.json", "som.room", section: "objects", preview: "../assets/rooms/room-0094.preview.json")

Room095ObjectPayload:
  ; Finale room ($0095): objects.
  includeAsset("../assets/rooms/room-0095.json", "som.room", section: "objects", preview: "../assets/rooms/room-0095.preview.json")

Room096ObjectPayload:
  ; Finale room ($0096): objects.
  includeAsset("../assets/rooms/room-0096.json", "som.room", section: "objects", preview: "../assets/rooms/room-0096.preview.json")

Room097ObjectPayload:
  ; Finale room ($0097): objects.
  includeAsset("../assets/rooms/room-0097.json", "som.room", section: "objects", preview: "../assets/rooms/room-0097.preview.json")

Room098ObjectPayload:
  ; Finale room ($0098): objects.
  includeAsset("../assets/rooms/room-0098.json", "som.room", section: "objects", preview: "../assets/rooms/room-0098.preview.json")

Room099ObjectPayload:
  ; Finale room ($0099): objects.
  includeAsset("../assets/rooms/room-0099.json", "som.room", section: "objects", preview: "../assets/rooms/room-0099.preview.json")

Room09BObjectPayload:
  ; empire-1 route, room 009B ($009B): 5 Cannon assembly component, Cannon idle component, 2 White Smoke Puff, Cannon operator.
  includeAsset("../assets/rooms/room-009b.json", "som.room", section: "objects", preview: "../assets/rooms/room-009b.preview.json")

Room09CObjectPayload:
  ; ice-cannon route, room 009C ($009C): 5 Cannon assembly component, Cannon idle component, 2 White Smoke Puff, Cannon operator.
  includeAsset("../assets/rooms/room-009c.json", "som.room", section: "objects", preview: "../assets/rooms/room-009c.preview.json")

Room09DObjectPayload:
  ; desert-rescue capture review route, room 009D ($009D): 5 Cannon assembly component, Cannon idle component, 2 White Smoke Puff, Cannon operator.
  includeAsset("../assets/rooms/room-009d.json", "som.room", section: "objects", preview: "../assets/rooms/room-009d.preview.json")

Room09EObjectPayload:
  ; go-to-desert capture review route, room 009E ($009E): 5 Cannon assembly component, Cannon idle component, 2 White Smoke Puff, Cannon operator.
  includeAsset("../assets/rooms/room-009e.json", "som.room", section: "objects", preview: "../assets/rooms/room-009e.preview.json")

RoomHeader009FPotos:
  ; Potos cannon clearing ($009F): 5 Cannon assembly component, Cannon idle component, 2 White Smoke Puff, Cannon operator.
  includeAsset("../assets/rooms/room-009f.json", "som.room", section: "objects", preview: "../assets/rooms/room-009f.preview.json")

Room00A0Header:
  ; Pandora ruins entrance hall ($00A0): 9 conditional entity placements.
  includeAsset("../assets/rooms/room-00a0.json", "som.room", section: "objects", preview: "../assets/rooms/room-00a0.preview.json")

Room0A1ObjectPayload:
  ; Pandora ruins first enemy hall ($00A1): Tomato Man, 2 Zombie, 2 Chess Knight.
  includeAsset("../assets/rooms/room-00a1.json", "som.room", section: "objects", preview: "../assets/rooms/room-00a1.preview.json")

Room0A2ObjectPayload:
  ; Pandora ruins inner passages ($00A2): 3 Evil Sword, Chess Knight, 2 Zombie, 3 Tomato Man.
  includeAsset("../assets/rooms/room-00a2.json", "som.room", section: "objects", preview: "../assets/rooms/room-00a2.preview.json")

Room0A3ObjectPayload:
  ; Pandora ruins final passages ($00A3): 2 Zombie, Evil Sword, Chess Knight, 6 Tomato Man.
  includeAsset("../assets/rooms/room-00a3.json", "som.room", section: "objects", preview: "../assets/rooms/room-00a3.preview.json")

Room0A4ObjectPayload:
  ; Pandora ruins pre-boss hall ($00A4): 2 Thanatos, Phanna role, Dyluck, 6 Silent helmeted ruins resident.
  includeAsset("../assets/rooms/room-00a4.json", "som.room", section: "objects", preview: "../assets/rooms/room-00a4.preview.json")

Room0A5ObjectPayload:
  ; Pandora ruins side rooms ($00A5): 7 Evil Sword, 3 Tomato Man, 2 Zombie.
  includeAsset("../assets/rooms/room-00a5.json", "som.room", section: "objects", preview: "../assets/rooms/room-00a5.preview.json")

Room0A6ObjectPayload:
  ; Wall Face arena ($00A6): Wall Face.
  includeAsset("../assets/rooms/room-00a6.json", "som.room", section: "objects", preview: "../assets/rooms/room-00a6.preview.json")

Room0A7ObjectPayload:
  ; Freed villagers chamber ($00A7): Armored guard model, Man (exit guard / house villager), Woman (house / village), Jema, Grandmother / elderly villager, Young woman (shared model).
  includeAsset("../assets/rooms/room-00a7.json", "som.room", section: "objects", preview: "../assets/rooms/room-00a7.preview.json")

Room0A8ObjectPayload:
  ; Kippo Village ($00A8): 3 conditional entity placements.
  includeAsset("../assets/rooms/room-00a8.json", "som.room", section: "objects", preview: "../assets/rooms/room-00a8.preview.json")

Room0AAObjectPayload:
  ; Pandora ruins exterior ($00AA): no named entities.
  includeAsset("../assets/rooms/room-00aa.json", "som.room", section: "objects", preview: "../assets/rooms/room-00aa.preview.json")

Room0ABObjectPayload:
  ; Cannon Travel Center ($00AB): 5 Cannon assembly component, Cannon idle component, 2 White Smoke Puff, Cannon operator.
  includeAsset("../assets/rooms/room-00ab.json", "som.room", section: "objects", preview: "../assets/rooms/room-00ab.preview.json")

Room0B0ObjectPayload:
  ; Mana Fortress exterior ($00B0): no named entities.
  includeAsset("../assets/rooms/room-00b0.json", "som.room", section: "objects", preview: "../assets/rooms/room-00b0.preview.json")

Room0B1ObjectPayload:
  ; Mana Fortress interior ($00B1): no named entities.
  includeAsset("../assets/rooms/room-00b1.json", "som.room", section: "objects", preview: "../assets/rooms/room-00b1.preview.json")

Room0B2ObjectPayload:
  ; Destroyed forest ($00B2): no named entities.
  includeAsset("../assets/rooms/room-00b2.json", "som.room", section: "objects", preview: "../assets/rooms/room-00b2.preview.json")

Room0B3ObjectPayload:
  ; Clouds and Mana Tree ($00B3): no named entities.
  includeAsset("../assets/rooms/room-00b3.json", "som.room", section: "objects", preview: "../assets/rooms/room-00b3.preview.json")

Room0B4ObjectPayload:
  ; Finale room ($00B4): objects.
  includeAsset("../assets/rooms/room-00b4.json", "som.room", section: "objects", preview: "../assets/rooms/room-00b4.preview.json")

Room0C2ObjectPayload:
  ; boreal face route, room 00C2 ($00C2): 9 conditional entity placements.
  includeAsset("../assets/rooms/room-00c2.json", "som.room", section: "objects", preview: "../assets/rooms/room-00c2.preview.json")

Room0C3ObjectPayload:
  ; Lost Continent exterior ($00C3): 38 conditional entity placements.
  includeAsset("../assets/rooms/room-00c3.json", "som.room", section: "objects", preview: "../assets/rooms/room-00c3.preview.json")

Room0C4ObjectPayload:
  ; Castle approach ($00C4): 2 Chobin Hood, 2 Werewolf, 2 Mushboom, 3 Eye Spy.
  includeAsset("../assets/rooms/room-00c4.json", "som.room", section: "objects", preview: "../assets/rooms/room-00c4.preview.json")

Room0C5ObjectPayload:
  ; post boss village route, room 00C5 ($00C5): Stove, Scorpion Army leader, 2 Scorpion Army soldier.
  includeAsset("../assets/rooms/room-00c5.json", "som.room", section: "objects", preview: "../assets/rooms/room-00c5.preview.json")

Room0C6ObjectPayload:
  ; Pure Land landing header and entities.
  includeAsset("../assets/rooms/room-00c6.json", "som.room", section: "objects", preview: "../assets/rooms/room-00c6.preview.json")

Room0C7ObjectPayload:
  ; Pure Land room $00C7 header and entities.
  includeAsset("../assets/rooms/room-00c7.json", "som.room", section: "objects", preview: "../assets/rooms/room-00c7.preview.json")

Room0C8ObjectPayload:
  ; Pure Land room $00C8 header and entities.
  includeAsset("../assets/rooms/room-00c8.json", "som.room", section: "objects", preview: "../assets/rooms/room-00c8.preview.json")

Room0C9ObjectPayload:
  ; Pure Land room $00C9 header and entities.
  includeAsset("../assets/rooms/room-00c9.json", "som.room", section: "objects", preview: "../assets/rooms/room-00c9.preview.json")

Room0CAObjectPayload:
  ; Pure Land room $00CA header and entities.
  includeAsset("../assets/rooms/room-00ca.json", "som.room", section: "objects", preview: "../assets/rooms/room-00ca.preview.json")

Room0CBObjectPayload:
  ; Pure Land room $00CB header and entities.
  includeAsset("../assets/rooms/room-00cb.json", "som.room", section: "objects", preview: "../assets/rooms/room-00cb.preview.json")

Room0CCObjectPayload:
  ; Dragon Worm arena ($00CC), objects.
  includeAsset("../assets/rooms/room-00cc.json", "som.room", section: "objects", preview: "../assets/rooms/room-00cc.preview.json")

Room0CDObjectPayload:
  ; Pure Land room ($00CD), objects.
  includeAsset("../assets/rooms/room-00cd.json", "som.room", section: "objects", preview: "../assets/rooms/room-00cd.preview.json")

Room0CEObjectPayload:
  ; Pure Land room ($00CE), objects.
  includeAsset("../assets/rooms/room-00ce.json", "som.room", section: "objects", preview: "../assets/rooms/room-00ce.preview.json")

Room0CFObjectPayload:
  ; Pure Land room ($00CF), objects.
  includeAsset("../assets/rooms/room-00cf.json", "som.room", section: "objects", preview: "../assets/rooms/room-00cf.preview.json")

Room0D0ObjectPayload:
  ; Pure Land room ($00D0), objects.
  includeAsset("../assets/rooms/room-00d0.json", "som.room", section: "objects", preview: "../assets/rooms/room-00d0.preview.json")

Room0D1ObjectPayload:
  ; Pure Land room ($00D1), objects.
  includeAsset("../assets/rooms/room-00d1.json", "som.room", section: "objects", preview: "../assets/rooms/room-00d1.preview.json")

Room0D2Header:
  ; Room $00D2 header and objects.
  includeAsset("../assets/rooms/room-00d2.json", "som.room", section: "objects", preview: "../assets/rooms/room-00d2.preview.json",
    symbols: {
      Room0D2Entity00: { region: "Room0D2Entity00", offset: 8, size: 0 }
    })

Room0D3ObjectPayload:
  ; Pure Land room ($00D3), objects.
  includeAsset("../assets/rooms/room-00d3.json", "som.room", section: "objects", preview: "../assets/rooms/room-00d3.preview.json")

Room0D4ObjectPayload:
  ; Pure Land room ($00D4), objects.
  includeAsset("../assets/rooms/room-00d4.json", "som.room", section: "objects", preview: "../assets/rooms/room-00d4.preview.json")

Room0D5ObjectPayload:
  ; Axe Beak arena ($00D5), objects.
  includeAsset("../assets/rooms/room-00d5.json", "som.room", section: "objects", preview: "../assets/rooms/room-00d5.preview.json")

Room0D6ObjectPayload:
  ; Pure Land room ($00D6), objects.
  includeAsset("../assets/rooms/room-00d6.json", "som.room", section: "objects", preview: "../assets/rooms/room-00d6.preview.json")

Room0D7ObjectPayload:
  ; Pure Land room ($00D7), objects.
  includeAsset("../assets/rooms/room-00d7.json", "som.room", section: "objects", preview: "../assets/rooms/room-00d7.preview.json")

Room0D8ObjectPayload:
  ; Pure Land room ($00D8), objects.
  includeAsset("../assets/rooms/room-00d8.json", "som.room", section: "objects", preview: "../assets/rooms/room-00d8.preview.json")

Room0D9ObjectPayload:
  ; Pure Land room ($00D9), objects.
  includeAsset("../assets/rooms/room-00d9.json", "som.room", section: "objects", preview: "../assets/rooms/room-00d9.preview.json")

Room0DAObjectPayload:
  ; Pure Land room ($00DA), objects.
  includeAsset("../assets/rooms/room-00da.json", "som.room", section: "objects", preview: "../assets/rooms/room-00da.preview.json")

Room0DBObjectPayload:
  ; Pure Land room ($00DB), objects.
  includeAsset("../assets/rooms/room-00db.json", "som.room", section: "objects", preview: "../assets/rooms/room-00db.preview.json")

Room0DCObjectPayload:
  ; Pure Land room ($00DC), objects.
  includeAsset("../assets/rooms/room-00dc.json", "som.room", section: "objects", preview: "../assets/rooms/room-00dc.preview.json")

Room0DDHeader:
  ; Room $00DD header and objects.
  includeAsset("../assets/rooms/room-00dd.json", "som.room", section: "objects", preview: "../assets/rooms/room-00dd.preview.json",
    symbols: {
      Room0DDEntity00: { region: "Room0DDEntity00", offset: 8, size: 0 }
    })

Room0DEObjectPayload:
  ; boss-snake: scene research route, room 00DE ($00DE): 3 Crawler, 4 Steamed Crab, 3 Water Thug.
  includeAsset("../assets/rooms/room-00de.json", "som.room", section: "objects", preview: "../assets/rooms/room-00de.preview.json")

Room0DFObjectPayload:
  ; matango-cave-entry: scene research route, room 00DF ($00DF): 8 Matango inhabitant.
  includeAsset("../assets/rooms/room-00df.json", "som.room", section: "objects", preview: "../assets/rooms/room-00df.preview.json")

Room0E0ObjectPayload:
  ; matango-cave-entry: scene research route, room 00E0 ($00E0): King Truffle, 3 Matango inhabitant.
  includeAsset("../assets/rooms/room-00e0.json", "som.room", section: "objects", preview: "../assets/rooms/room-00e0.preview.json")

Room0E1ObjectPayload:
  ; Pure Land room ($00E1), objects.
  includeAsset("../assets/rooms/room-00e1.json", "som.room", section: "objects", preview: "../assets/rooms/room-00e1.preview.json")

Room0E2ObjectPayload:
  ; Thunder Gigas arena ($00E2), objects.
  includeAsset("../assets/rooms/room-00e2.json", "som.room", section: "objects", preview: "../assets/rooms/room-00e2.preview.json")

Room0E3ObjectPayload:
  ; Pure Land room ($00E3), objects.
  includeAsset("../assets/rooms/room-00e3.json", "som.room", section: "objects", preview: "../assets/rooms/room-00e3.preview.json")

Room0E4ObjectPayload:
  ; inn to iceland route, room 00E4 ($00E4): 5 Walrus resident.
  includeAsset("../assets/rooms/room-00e4.json", "som.room", section: "objects", preview: "../assets/rooms/room-00e4.preview.json")

Room0E5ObjectPayload:
  ; Pure Land forest approach to Blue Dragon objects.
  includeAsset("../assets/rooms/room-00e5.json", "som.room", section: "objects", preview: "../assets/rooms/room-00e5.preview.json")

Room0E6ObjectPayload:
  ; Snow Dragon arena ($00E6), objects.
  includeAsset("../assets/rooms/room-00e6.json", "som.room", section: "objects", preview: "../assets/rooms/room-00e6.preview.json")

Room0E7ObjectPayload:
  ; Red Dragon arena ($00E7), objects.
  includeAsset("../assets/rooms/room-00e7.json", "som.room", section: "objects", preview: "../assets/rooms/room-00e7.preview.json")

Room0E8ObjectPayload:
  ; Blue Dragon arena objects.
  includeAsset("../assets/rooms/room-00e8.json", "som.room", section: "objects", preview: "../assets/rooms/room-00e8.preview.json")

Room0E9ObjectPayload:
  ; Pure Land western gate and save point ($00E9), objects.
  includeAsset("../assets/rooms/room-00e9.json", "som.room", section: "objects", preview: "../assets/rooms/room-00e9.preview.json")

Room0EAObjectPayload:
  ; Pure Land gate and save point ($00EA), objects.
  includeAsset("../assets/rooms/room-00ea.json", "som.room", section: "objects", preview: "../assets/rooms/room-00ea.preview.json")

Room0EBObjectPayload:
  ; Pure Land stone gate before the Mana Tree objects.
  includeAsset("../assets/rooms/room-00eb.json", "som.room", section: "objects", preview: "../assets/rooms/room-00eb.preview.json")

Room0ECObjectPayload:
  ; Mana Tree overlook objects.
  includeAsset("../assets/rooms/room-00ec.json", "som.room", section: "objects", preview: "../assets/rooms/room-00ec.preview.json")

Room0EDObjectPayload:
  ; Mech Rider III arena header and entities.
  includeAsset("../assets/rooms/room-00ed.json", "som.room", section: "objects", preview: "../assets/rooms/room-00ed.preview.json")

Room0EEObjectPayload:
  ; Aegagropilon arena ($00EE): Aegagropilon.
  includeAsset("../assets/rooms/room-00ee.json", "som.room", section: "objects", preview: "../assets/rooms/room-00ee.preview.json")

Room0F0ObjectPayload:
  ; fire-palace-3 route, room 00F0 ($00F0): Crystal Orb.
  includeAsset("../assets/rooms/room-00f0.json", "som.room", section: "objects", preview: "../assets/rooms/room-00f0.preview.json")

Room0F1ObjectPayload:
  ; Fire Palace side room ($00F1): no named entities.
  includeAsset("../assets/rooms/room-00f1.json", "som.room", section: "objects", preview: "../assets/rooms/room-00f1.preview.json")

Room0F4ObjectPayload:
  ; Mana Fortress Buffy arena objects.
  includeAsset("../assets/rooms/room-00f4.json", "som.room", section: "objects", preview: "../assets/rooms/room-00f4.preview.json")

Room0F5ObjectPayload:
  ; Finale room ($00F5): objects.
  includeAsset("../assets/rooms/room-00f5.json", "som.room", section: "objects", preview: "../assets/rooms/room-00f5.preview.json")

Room0F6ObjectPayload:
  ; Finale room ($00F6): objects.
  includeAsset("../assets/rooms/room-00f6.json", "som.room", section: "objects", preview: "../assets/rooms/room-00f6.preview.json")

Room0F8ObjectPayload:
  ; Mana Fortress first interior floor objects.
  includeAsset("../assets/rooms/room-00f8.json", "som.room", section: "objects", preview: "../assets/rooms/room-00f8.preview.json")

Room0F9ObjectPayload:
  ; Mana Fortress second interior floor objects.
  includeAsset("../assets/rooms/room-00f9.json", "som.room", section: "objects", preview: "../assets/rooms/room-00f9.preview.json")

Room0FAObjectPayload:
  ; Mana Fortress third interior floor objects.
  includeAsset("../assets/rooms/room-00fa.json", "som.room", section: "objects", preview: "../assets/rooms/room-00fa.preview.json")

Room0FBObjectPayload:
  ; Finale room ($00FB): objects.
  includeAsset("../assets/rooms/room-00fb.json", "som.room", section: "objects", preview: "../assets/rooms/room-00fb.preview.json")

Room0FDObjectPayload:
  ; Finale room ($00FD): objects.
  includeAsset("../assets/rooms/room-00fd.json", "som.room", section: "objects", preview: "../assets/rooms/room-00fd.preview.json")

Room0FFObjectPayload:
  ; Mana Fortress exterior landing header and entities.
  includeAsset("../assets/rooms/room-00ff.json", "som.room", section: "objects", preview: "../assets/rooms/room-00ff.preview.json")

Room100ObjectPayload:
  ; Opening bridge and waterfall ($0100): Elliott, Timothy.
  includeAsset("../assets/rooms/room-0100.json", "som.room", section: "objects", preview: "../assets/rooms/room-0100.preview.json")

RoomHeader0101Potos:
  ; Potos shared interior ($0101): Woman (house / village), Man (exit guard / house villager), 2 Merchant (bar, inn and shop), 2 Woman (bar / house villager), Jema.
  includeAsset("../assets/rooms/room-0101.json", "som.room", section: "objects", preview: "../assets/rooms/room-0101.preview.json")

RoomHeader0102Potos:
  ; Potos Elder house ($0102): 7 conditional entity placements.
  includeAsset("../assets/rooms/room-0102.json", "som.room", section: "objects", preview: "../assets/rooms/room-0102.preview.json")

RoomHeader0103Potos:
  ; Potos inn ($0103): Merchant (bar, inn and shop).
  includeAsset("../assets/rooms/room-0103.json", "som.room", section: "objects", preview: "../assets/rooms/room-0103.preview.json")

RoomHeader0104PotosPit:
  ; Mantis Ant pit ($0104): Mantis Ant.
  includeAsset("../assets/rooms/room-0104.json", "som.room", section: "objects", preview: "../assets/rooms/room-0104.preview.json")

Room105ObjectPayload:
  ; Pandora shared house and shop interiors ($0105): 11 conditional entity placements.
  includeAsset("../assets/rooms/room-0105.json", "som.room", section: "objects", preview: "../assets/rooms/room-0105.preview.json")

Room106ObjectPayload:
  ; Pandora inn ($0106): Merchant (bar, inn and shop).
  includeAsset("../assets/rooms/room-0106.json", "som.room", section: "objects", preview: "../assets/rooms/room-0106.preview.json")

Room107ObjectPayload:
  ; Girl's house ($0107): Woman (house / village), Village Elder.
  includeAsset("../assets/rooms/room-0107.json", "som.room", section: "objects", preview: "../assets/rooms/room-0107.preview.json")

Room108ObjectPayload:
  ; Pandora castle entrance hall ($0108): 7 conditional entity placements.
  includeAsset("../assets/rooms/room-0108.json", "som.room", section: "objects", preview: "../assets/rooms/room-0108.preview.json")

Room109ObjectPayload:
  ; Pandora castle corridors ($0109): 4 Armored guard model, Village Elder, Man (exit guard / house villager).
  includeAsset("../assets/rooms/room-0109.json", "som.room", section: "objects", preview: "../assets/rooms/room-0109.preview.json")

Room10AObjectPayload:
  ; Pandora castle noble quarters ($010A): Jema, King model, Young woman (shared model), Village Elder, 4 Armored guard model.
  includeAsset("../assets/rooms/room-010a.json", "som.room", section: "objects", preview: "../assets/rooms/room-010a.preview.json")

Room10BObjectPayload:
  ; Pandora castle side chamber ($010B): Village Elder, Elliott, Elderly man model, used for the Potos Elder and Northtown residents with different palettes.
  includeAsset("../assets/rooms/room-010b.json", "som.room", section: "objects", preview: "../assets/rooms/room-010b.preview.json")

Room10CObjectPayload:
  ; Pandora castle treasury ($010C): 6 Chest.
  includeAsset("../assets/rooms/room-010c.json", "som.room", section: "objects", preview: "../assets/rooms/room-010c.preview.json")

Room010DHeader:
  ; Room $010D header and objects.
  includeAsset("../assets/rooms/room-010d.json", "som.room", section: "objects", preview: "../assets/rooms/room-010d.preview.json")

Room10EObjectPayload:
  ; desert-2 capture review route, room 010E ($010E): Morie (Captain), 2 Armored guard model.
  includeAsset("../assets/rooms/room-010e.json", "som.room", section: "objects", preview: "../assets/rooms/room-010e.preview.json")

Room10FObjectPayload:
  ; desert-2 capture review route, room 010F ($010F): 6 Armored guard model, Man (exit guard / house villager), Sergo.
  includeAsset("../assets/rooms/room-010f.json", "som.room", section: "objects", preview: "../assets/rooms/room-010f.preview.json")

Room111ObjectPayload:
  ; Wind Palace altar and Grandpa ($0111): 2 Mana Seed, Sylphid, the wind elemental, Grandpa, the Sprite elder in Wind Palace.
  includeAsset("../assets/rooms/room-0111.json", "som.room", section: "objects", preview: "../assets/rooms/room-0111.preview.json")

Room112ObjectPayload:
  ; boss-snake: scene research route, room 0112 ($0112): Matango inhabitant.
  includeAsset("../assets/rooms/room-0112.json", "som.room", section: "objects", preview: "../assets/rooms/room-0112.preview.json")

WaterPalaceRoom113Header:
  ; Room $0113 header and objects.
  includeAsset("../assets/rooms/room-0113.json", "som.room", section: "objects", preview: "../assets/rooms/room-0113.preview.json")

Room0114Header:
  ; Room $0114 header and objects.
  includeAsset("../assets/rooms/room-0114.json", "som.room", section: "objects", preview: "../assets/rooms/room-0114.preview.json")

WaterPalaceRoom115Header:
  ; Room $0115 header and objects.
  includeAsset("../assets/rooms/room-0115.json", "som.room", section: "objects", preview: "../assets/rooms/room-0115.preview.json")

UndineRoom0116Header:
  ; Room $0116 header and objects.
  includeAsset("../assets/rooms/room-0116.json", "som.room", section: "objects", preview: "../assets/rooms/room-0116.preview.json")

Room117ObjectPayload:
  ; Neko's shop interior ($0117): Neko.
  includeAsset("../assets/rooms/room-0117.json", "som.room", section: "objects", preview: "../assets/rooms/room-0117.preview.json")

Room118Header:
  ; Room $0118 header and objects.
  includeAsset("../assets/rooms/room-0118.json", "som.room", section: "objects", preview: "../assets/rooms/room-0118.preview.json",
    symbols: {
      Room118Entity00: { region: "Room118Entity00", offset: 8, size: 0 }
    })

Room119Header:
  ; Room $0119 header and objects.
  includeAsset("../assets/rooms/room-0119.json", "som.room", section: "objects", preview: "../assets/rooms/room-0119.preview.json",
    symbols: {
      Room119Entity00: { region: "Room119Entity00", offset: 8, size: 0 }
    })

Room11AObjectPayload:
  ; matango-cave-entry: scene research route, room 011A ($011A): Matango inhabitant.
  includeAsset("../assets/rooms/room-011a.json", "som.room", section: "objects", preview: "../assets/rooms/room-011a.preview.json")

Room11BObjectPayload:
  ; Pandora King's room ($011B): King model, Young woman (shared model), 2 Armored guard model, Woman (house / village).
  includeAsset("../assets/rooms/room-011b.json", "som.room", section: "objects", preview: "../assets/rooms/room-011b.preview.json")

Room11CObjectPayload:
  ; Sleeping goblins cave ($011C): 2 Blat, 5 Kid Goblin, Green Drop.
  includeAsset("../assets/rooms/room-011c.json", "som.room", section: "objects", preview: "../assets/rooms/room-011c.preview.json")

Room11DObjectPayload:
  ; Gaia Navel chest and switch ($011D): 4 Blat, 6 Kid Goblin, Green Drop, Mushboom.
  includeAsset("../assets/rooms/room-011d.json", "som.room", section: "objects", preview: "../assets/rooms/room-011d.preview.json")

Room11EObjectPayload:
  ; Gaia Navel bomb chest and switch ($011E): 3 Blat, 4 Kid Goblin, 2 Green Drop.
  includeAsset("../assets/rooms/room-011e.json", "som.room", section: "objects", preview: "../assets/rooms/room-011e.preview.json")

Room11FObjectPayload:
  ; Dwarf village ($011F): Jema, Dwarf Elder, 5 Dwarf (shop clerk and village NPCs).
  includeAsset("../assets/rooms/room-011f.json", "som.room", section: "objects", preview: "../assets/rooms/room-011f.preview.json")

Room120ObjectPayload:
  ; Watts shortcut staircase ($0120): no named entities.
  includeAsset("../assets/rooms/room-0120.json", "som.room", section: "objects", preview: "../assets/rooms/room-0120.preview.json")

Room121ObjectPayload:
  ; Magic Rope cave ($0121): Chest, 2 Kid Goblin.
  includeAsset("../assets/rooms/room-0121.json", "som.room", section: "objects", preview: "../assets/rooms/room-0121.preview.json")

Room122ObjectPayload:
  ; Tropicallo arena ($0122): Tropicallo, Sprite NPC, Dwarf Elder.
  includeAsset("../assets/rooms/room-0122.json", "som.room", section: "objects", preview: "../assets/rooms/room-0122.preview.json")

Room0123Header:
  ; Room $0123 header and objects.
  includeAsset("../assets/rooms/room-0123.json", "som.room", section: "objects", preview: "../assets/rooms/room-0123.preview.json")

Room124ObjectPayload:
  ; Dwarf inn ($0124): Dwarf (shop clerk and village NPCs).
  includeAsset("../assets/rooms/room-0124.json", "som.room", section: "objects", preview: "../assets/rooms/room-0124.preview.json")

Room125ObjectPayload:
  ; Dwarf shop ($0125): Dwarf (shop clerk and village NPCs).
  includeAsset("../assets/rooms/room-0125.json", "som.room", section: "objects", preview: "../assets/rooms/room-0125.preview.json")

Room126ObjectPayload:
  ; Watts forge ($0126): Watts (entity 9C): shared Dwarf graphics, separate eight-frame list.
  includeAsset("../assets/rooms/room-0126.json", "som.room", section: "objects", preview: "../assets/rooms/room-0126.preview.json")

Room127ObjectPayload:
  ; Sprite show entrance ($0127): no named entities.
  includeAsset("../assets/rooms/room-0127.json", "som.room", section: "objects", preview: "../assets/rooms/room-0127.preview.json")

Room128ObjectPayload:
  ; Sprite show back room ($0128): 2 Dwarf Elder, Sprite NPC.
  includeAsset("../assets/rooms/room-0128.json", "som.room", section: "objects", preview: "../assets/rooms/room-0128.preview.json")

Room129ObjectPayload:
  ; Sprite showroom ($0129): Dwarf Elder, Dwarf (shop clerk and village NPCs), Rabite, Sprite NPC.
  includeAsset("../assets/rooms/room-0129.json", "som.room", section: "objects", preview: "../assets/rooms/room-0129.preview.json")

Room12AObjectPayload:
  ; inn to iceland route, room 012A ($012A): 2 Walrus resident, Watts (entity 9C): shared Dwarf graphics, separate eight-frame list.
  includeAsset("../assets/rooms/room-012a.json", "som.room", section: "objects", preview: "../assets/rooms/room-012a.preview.json")

Room12BObjectPayload:
  ; inn to iceland route, room 012B ($012B): Walrus resident.
  includeAsset("../assets/rooms/room-012b.json", "som.room", section: "objects", preview: "../assets/rooms/room-012b.preview.json")

Room12CObjectPayload:
  ; Entrance gate hall ($012C): Eye Spy.
  includeAsset("../assets/rooms/room-012c.json", "som.room", section: "objects", preview: "../assets/rooms/room-012c.preview.json")

Room12DObjectPayload:
  ; Polter Chair dining room ($012D): 3 Polter Chair.
  includeAsset("../assets/rooms/room-012d.json", "som.room", section: "objects", preview: "../assets/rooms/room-012d.preview.json")

Room12EObjectPayload:
  ; Two-gate corridor ($012E): 2 Eye Spy.
  includeAsset("../assets/rooms/room-012e.json", "som.room", section: "objects", preview: "../assets/rooms/room-012e.preview.json")

Room12FObjectPayload:
  ; Switch vestibule outside the prison ($012F): 2 Werewolf, Eye Spy.
  includeAsset("../assets/rooms/room-012f.json", "som.room", section: "objects", preview: "../assets/rooms/room-012f.preview.json")

Room130ObjectPayload:
  ; Upper gallery and Chocolate chest ($0130): 2 Eye Spy.
  includeAsset("../assets/rooms/room-0130.json", "som.room", section: "objects", preview: "../assets/rooms/room-0130.preview.json")

Room131ObjectPayload:
  ; Moving-wall corridor ($0131): Eye Spy.
  includeAsset("../assets/rooms/room-0131.json", "som.room", section: "objects", preview: "../assets/rooms/room-0131.preview.json")

Room132ObjectPayload:
  ; Elinee throne room ($0132): 2 Elinee, 2 Polter Chair, Grandmother / elderly villager, 2 Chest.
  includeAsset("../assets/rooms/room-0132.json", "som.room", section: "objects", preview: "../assets/rooms/room-0132.preview.json")

Room133ObjectPayload:
  ; boss-snake: scene research route, room 0133 ($0133): Crystal Orb, 2 Pebbler.
  includeAsset("../assets/rooms/room-0133.json", "som.room", section: "objects", preview: "../assets/rooms/room-0133.preview.json")

Room134ObjectPayload:
  ; Prison and Neko ($0134): 4 Armored guard model, Neko.
  includeAsset("../assets/rooms/room-0134.json", "som.room", section: "objects", preview: "../assets/rooms/room-0134.preview.json")

Room135ObjectPayload:
  ; Dyluck chamber ($0135): Elinee, Dyluck.
  includeAsset("../assets/rooms/room-0135.json", "som.room", section: "objects", preview: "../assets/rooms/room-0135.preview.json")

Room136ObjectPayload:
  ; Spikey Tiger arena ($0136): Spikey Tiger.
  includeAsset("../assets/rooms/room-0136.json", "som.room", section: "objects", preview: "../assets/rooms/room-0136.preview.json")

Room137ObjectPayload:
  ; Scorpion ship entrance ($0137): no named entities.
  includeAsset("../assets/rooms/room-0137.json", "som.room", section: "objects", preview: "../assets/rooms/room-0137.preview.json")

Room0138Header:
  ; Room $0138 header and objects.
  includeAsset("../assets/rooms/room-0138.json", "som.room", section: "objects", preview: "../assets/rooms/room-0138.preview.json")

Room0139Header:
  ; Room $0139 header and objects.
  includeAsset("../assets/rooms/room-0139.json", "som.room", section: "objects", preview: "../assets/rooms/room-0139.preview.json")

Room013AHeader:
  ; Room $013A header and objects.
  includeAsset("../assets/rooms/room-013a.json", "som.room", section: "objects", preview: "../assets/rooms/room-013a.preview.json")

Room13BObjectPayload:
  ; Scorpion ship chest chamber ($013B): Chest.
  includeAsset("../assets/rooms/room-013b.json", "som.room", section: "objects", preview: "../assets/rooms/room-013b.preview.json")

Room13CObjectPayload:
  ; Scorpion army chamber ($013C): Mana Seed, 2 Scorpion Army leader, 4 Scorpion Army soldier.
  includeAsset("../assets/rooms/room-013c.json", "som.room", section: "objects", preview: "../assets/rooms/room-013c.preview.json")

Room13DObjectPayload:
  ; Kilroy arena ($013D): Kilroy.
  includeAsset("../assets/rooms/room-013d.json", "som.room", section: "objects", preview: "../assets/rooms/room-013d.preview.json")

Room13EObjectPayload:
  ; desert-boat-2 capture review route, room 013E ($013E): no named entities.
  includeAsset("../assets/rooms/room-013e.json", "som.room", section: "objects", preview: "../assets/rooms/room-013e.preview.json")

Room13FObjectPayload:
  ; desert-boat-2 capture review route, room 013F ($013F): Sprite NPC, Elderly man model, used for the Potos Elder and Northtown residents with different palettes, Armored guard model.
  includeAsset("../assets/rooms/room-013f.json", "som.room", section: "objects", preview: "../assets/rooms/room-013f.preview.json")

Room140ObjectPayload:
  ; matango-path: scene research route, room 0140 ($0140): 3 Kimono Bird, Steamed Crab.
  includeAsset("../assets/rooms/room-0140.json", "som.room", section: "objects", preview: "../assets/rooms/room-0140.preview.json")

Room141ObjectPayload:
  ; boss-snake: scene research route, room 0141 ($0141): 3 Kimono Bird, 4 Nemesis Owl, 3 Pebbler.
  includeAsset("../assets/rooms/room-0141.json", "som.room", section: "objects", preview: "../assets/rooms/room-0141.preview.json")

Room142ObjectPayload:
  ; boss-snake: scene research route, room 0142 ($0142): 2 Kimono Bird, 2 Nemesis Owl, 2 Water Thug.
  includeAsset("../assets/rooms/room-0142.json", "som.room", section: "objects", preview: "../assets/rooms/room-0142.preview.json")

Room143ObjectPayload:
  ; boss-snake: scene research route, room 0143 ($0143): 3 Kimono Bird, 3 Nemesis Owl, 4 Pebbler.
  includeAsset("../assets/rooms/room-0143.json", "som.room", section: "objects", preview: "../assets/rooms/room-0143.preview.json")

Room144ObjectPayload:
  ; desert-boat-3 capture review route, room 0144 ($0144): 2 Armored guard model.
  includeAsset("../assets/rooms/room-0144.json", "som.room", section: "objects", preview: "../assets/rooms/room-0144.preview.json")

Room145ObjectPayload:
  ; cave-opens: scene research route, room 0145 ($0145): Great Viper.
  includeAsset("../assets/rooms/room-0145.json", "som.room", section: "objects", preview: "../assets/rooms/room-0145.preview.json")

Room146ObjectPayload:
  ; returned-salamando route, room 0146 ($0146): 2 Robin Foot.
  includeAsset("../assets/rooms/room-0146.json", "som.room", section: "objects", preview: "../assets/rooms/room-0146.preview.json")

Room147ObjectPayload:
  ; fire-palace route, room 0147 ($0147): Red Drop, 2 Robin Foot.
  includeAsset("../assets/rooms/room-0147.json", "som.room", section: "objects", preview: "../assets/rooms/room-0147.preview.json")

Room148ObjectPayload:
  ; fire-palace route, room 0148 ($0148): Chest, 2 Robin Foot.
  includeAsset("../assets/rooms/room-0148.json", "som.room", section: "objects", preview: "../assets/rooms/room-0148.preview.json")

Room149ObjectPayload:
  ; fire-palace-2 route, room 0149 ($0149): 2 Red Drop.
  includeAsset("../assets/rooms/room-0149.json", "som.room", section: "objects", preview: "../assets/rooms/room-0149.preview.json")

Room14AObjectPayload:
  ; fire-palace-3 route, room 014A ($014A): 3 Dark Funk, 2 Mad Mallard, 2 Red Drop, 3 Robin Foot.
  includeAsset("../assets/rooms/room-014a.json", "som.room", section: "objects", preview: "../assets/rooms/room-014a.preview.json")

Room14BObjectPayload:
  ; fire-palace-3 route, room 014B ($014B): Chest, 3 Robin Foot.
  includeAsset("../assets/rooms/room-014b.json", "som.room", section: "objects", preview: "../assets/rooms/room-014b.preview.json")

Room14CObjectPayload:
  ; ice countru 2 route, room 014C ($014C): 2 Reindeer.
  includeAsset("../assets/rooms/room-014c.json", "som.room", section: "objects", preview: "../assets/rooms/room-014c.preview.json")

Room14DObjectPayload:
  ; ice countru 2 route, room 014D ($014D): Santa, Chest.
  includeAsset("../assets/rooms/room-014d.json", "som.room", section: "objects", preview: "../assets/rooms/room-014d.preview.json")

Room14FObjectPayload:
  ; post boss village route, room 014F ($014F): 2 Scorpion Army soldier, Young woman (shared model), 2 Man (exit guard / house villager), Woman (house / village).
  includeAsset("../assets/rooms/room-014f.json", "som.room", section: "objects", preview: "../assets/rooms/room-014f.preview.json")

Room150ObjectPayload:
  ; matango-cave-entry: scene research route, room 0150 ($0150): 4 Matango inhabitant, Watts (entity 9C): shared Dwarf graphics, separate eight-frame list.
  includeAsset("../assets/rooms/room-0150.json", "som.room", section: "objects", preview: "../assets/rooms/room-0150.preview.json")

Room151ObjectPayload:
  ; matango-cave-entry: scene research route, room 0151 ($0151): 7 conditional entity placements.
  includeAsset("../assets/rooms/room-0151.json", "som.room", section: "objects", preview: "../assets/rooms/room-0151.preview.json")

Room152ObjectPayload:
  ; matango-post-king: scene research route, room 0152 ($0152): Chest.
  includeAsset("../assets/rooms/room-0152.json", "som.room", section: "objects", preview: "../assets/rooms/room-0152.preview.json")

Room153ObjectPayload:
  ; desert-boat-3 capture review route, room 0153 ($0153): Morie (Captain), Meria (Captain Grandpa), 3 Armored guard model.
  includeAsset("../assets/rooms/room-0153.json", "som.room", section: "objects", preview: "../assets/rooms/room-0153.preview.json")

Room154ObjectPayload:
  ; boat-boss capture review route, room 0154 ($0154): Mech Rider.
  includeAsset("../assets/rooms/room-0154.json", "som.room", section: "objects", preview: "../assets/rooms/room-0154.preview.json")

Room155ObjectPayload:
  ; mandala route, room 0155 ($0155): Merchant (bar, inn and shop).
  includeAsset("../assets/rooms/room-0155.json", "som.room", section: "objects", preview: "../assets/rooms/room-0155.preview.json")

Room156ObjectPayload:
  ; mandala route, room 0156 ($0156): 4 conditional entity placements.
  includeAsset("../assets/rooms/room-0156.json", "som.room", section: "objects", preview: "../assets/rooms/room-0156.preview.json")

Room157ObjectPayload:
  ; Small dining room (chests / later enemies) ($0157): 3 Polter Chair.
  includeAsset("../assets/rooms/room-0157.json", "som.room", section: "objects", preview: "../assets/rooms/room-0157.preview.json")

Room158ObjectPayload:
  ; Upper small enemy room ($0158): 3 Blat.
  includeAsset("../assets/rooms/room-0158.json", "som.room", section: "objects", preview: "../assets/rooms/room-0158.preview.json")

Room159ObjectPayload:
  ; fire-palace-2 route, room 0159 ($0159): Crystal Orb, Chest, 4 Robin Foot.
  includeAsset("../assets/rooms/room-0159.json", "som.room", section: "objects", preview: "../assets/rooms/room-0159.preview.json")

Room15AObjectPayload:
  ; fire-palace-2 route, room 015A ($015A): 5 Dark Funk, 2 Mad Mallard, Red Drop, Robin Foot.
  includeAsset("../assets/rooms/room-015a.json", "som.room", section: "objects", preview: "../assets/rooms/room-015a.preview.json")

Room15BObjectPayload:
  ; fire-palace-4 route, room 015B ($015B): Minotaur.
  includeAsset("../assets/rooms/room-015b.json", "som.room", section: "objects", preview: "../assets/rooms/room-015b.preview.json")

Room15CObjectPayload:
  ; fire-palace route, room 015C ($015C): Crystal Orb, 2 Dark Funk.
  includeAsset("../assets/rooms/room-015c.json", "som.room", section: "objects", preview: "../assets/rooms/room-015c.preview.json")

Room15DObjectPayload:
  ; fire-palace-5 route, room 015D ($015D): 2 Mana Seed.
  includeAsset("../assets/rooms/room-015d.json", "som.room", section: "objects", preview: "../assets/rooms/room-015d.preview.json")

Room15EObjectPayload:
  ; Moon Palace - ferry arrival ($015E): no named entities.
  includeAsset("../assets/rooms/room-015e.json", "som.room", section: "objects", preview: "../assets/rooms/room-015e.preview.json")

Room15FObjectPayload:
  ; Moon Palace - Luna and Moon Seed chamber ($015F): 2 Mana Seed, Luna, the moon spirit.
  includeAsset("../assets/rooms/room-015f.json", "som.room", section: "objects", preview: "../assets/rooms/room-015f.preview.json")

Room160ObjectPayload:
  ; enter ice palace route, room 0160 ($0160): 3 Shellblast.
  includeAsset("../assets/rooms/room-0160.json", "som.room", section: "objects", preview: "../assets/rooms/room-0160.preview.json")

Room161ObjectPayload:
  ; ice palace room 1 route, room 0161 ($0161): Blue Drop.
  includeAsset("../assets/rooms/room-0161.json", "som.room", section: "objects", preview: "../assets/rooms/room-0161.preview.json")

Room162ObjectPayload:
  ; ice palace room 1 route, room 0162 ($0162): 2 Shellblast, LA Funk.
  includeAsset("../assets/rooms/room-0162.json", "som.room", section: "objects", preview: "../assets/rooms/room-0162.preview.json")

Room163ObjectPayload:
  ; ice palace room 1 route, room 0163 ($0163): 2 Shellblast, 2 Blue Drop.
  includeAsset("../assets/rooms/room-0163.json", "som.room", section: "objects", preview: "../assets/rooms/room-0163.preview.json")

Room164ObjectPayload:
  ; ice palace room 1 route, room 0164 ($0164): Chest, 2 Specter.
  includeAsset("../assets/rooms/room-0164.json", "som.room", section: "objects", preview: "../assets/rooms/room-0164.preview.json")

Room165ObjectPayload:
  ; ice palace room 1 route, room 0165 ($0165): 4 Specter.
  includeAsset("../assets/rooms/room-0165.json", "som.room", section: "objects", preview: "../assets/rooms/room-0165.preview.json")

Room166ObjectPayload:
  ; ice palace 2 route, room 0166 ($0166): Weepy Eye.
  includeAsset("../assets/rooms/room-0166.json", "som.room", section: "objects", preview: "../assets/rooms/room-0166.preview.json")

Room167ObjectPayload:
  ; ice palace 2 route, room 0167 ($0167): 3 Mystic Book, Weepy Eye, 2 Specter, LA Funk.
  includeAsset("../assets/rooms/room-0167.json", "som.room", section: "objects", preview: "../assets/rooms/room-0167.preview.json")

Room168ObjectPayload:
  ; ice palace 2 route, room 0168 ($0168): 3 Mystic Book.
  includeAsset("../assets/rooms/room-0168.json", "som.room", section: "objects", preview: "../assets/rooms/room-0168.preview.json")

Room169ObjectPayload:
  ; ice palace 2 route, room 0169 ($0169): 3 Tonpole.
  includeAsset("../assets/rooms/room-0169.json", "som.room", section: "objects", preview: "../assets/rooms/room-0169.preview.json")

Room16AObjectPayload:
  ; ice palace 2 route, room 016A ($016A): 2 Specter, LA Funk, 2 Blue Drop.
  includeAsset("../assets/rooms/room-016a.json", "som.room", section: "objects", preview: "../assets/rooms/room-016a.preview.json")

Room16BObjectPayload:
  ; frost-gigas route, room 016B ($016B): Santa, Reindeer.
  includeAsset("../assets/rooms/room-016b.json", "som.room", section: "objects", preview: "../assets/rooms/room-016b.preview.json")

Room16CObjectPayload:
  ; frost-gigas route, room 016C ($016C): Frost Gigas.
  includeAsset("../assets/rooms/room-016c.json", "som.room", section: "objects", preview: "../assets/rooms/room-016c.preview.json")

Room16DObjectPayload:
  ; frost-gigas route, room 016D ($016D): 3 Weepy Eye.
  includeAsset("../assets/rooms/room-016d.json", "som.room", section: "objects", preview: "../assets/rooms/room-016d.preview.json")

Room16FObjectPayload:
  ; mandala-3 route, room 016F ($016F): Fierce Head.
  includeAsset("../assets/rooms/room-016f.json", "som.room", section: "objects", preview: "../assets/rooms/room-016f.preview.json")

Room170ObjectPayload:
  ; mandala-3 route, room 0170 ($0170): Chest, 7 Dark Knight, 2 Fierce Head.
  includeAsset("../assets/rooms/room-0170.json", "som.room", section: "objects", preview: "../assets/rooms/room-0170.preview.json")

Room171ObjectPayload:
  ; chest route, room 0171 ($0171): 4 Dark Ninja, 2 Imp.
  includeAsset("../assets/rooms/room-0171.json", "som.room", section: "objects", preview: "../assets/rooms/room-0171.preview.json")

Room172ObjectPayload:
  ; dark-palace-1 route, room 0172 ($0172): 5 Emberman.
  includeAsset("../assets/rooms/room-0172.json", "som.room", section: "objects", preview: "../assets/rooms/room-0172.preview.json")

Room173ObjectPayload:
  ; Side room off the Mandala route ($0173): 2 Fierce Head, Chest.
  includeAsset("../assets/rooms/room-0173.json", "som.room", section: "objects", preview: "../assets/rooms/room-0173.preview.json")

Room174ObjectPayload:
  ; Dark Palace 2 route, room 0174 ($0174): 2 Fierce Head.
  includeAsset("../assets/rooms/room-0174.json", "som.room", section: "objects", preview: "../assets/rooms/room-0174.preview.json")

Room175ObjectPayload:
  ; Dark Palace 3 route, room 0175 ($0175): 2 Emberman, Fierce Head.
  includeAsset("../assets/rooms/room-0175.json", "som.room", section: "objects", preview: "../assets/rooms/room-0175.preview.json")

Room176ObjectPayload:
  ; Dark Palace 3 route, room 0176 ($0176): 5 Dark Knight, Dark Ninja, 4 Imp, Emberman.
  includeAsset("../assets/rooms/room-0176.json", "som.room", section: "objects", preview: "../assets/rooms/room-0176.preview.json")

Room177ObjectPayload:
  ; Dark Palace 3 route, room 0177 ($0177): 2 Mana Seed, Shade.
  includeAsset("../assets/rooms/room-0177.json", "som.room", section: "objects", preview: "../assets/rooms/room-0177.preview.json")

Room178ObjectPayload:
  ; desert-rescue capture review route, room 0178 ($0178): Merchant (bar, inn and shop).
  includeAsset("../assets/rooms/room-0178.json", "som.room", section: "objects", preview: "../assets/rooms/room-0178.preview.json")

Room179ObjectPayload:
  ; emporer-castle route, room 0179 ($0179): Metal Mantis.
  includeAsset("../assets/rooms/room-0179.json", "som.room", section: "objects", preview: "../assets/rooms/room-0179.preview.json")

Room17AObjectPayload:
  ; emporer-castle-2 route, room 017A ($017A): Chest.
  includeAsset("../assets/rooms/room-017a.json", "som.room", section: "objects", preview: "../assets/rooms/room-017a.preview.json")

Room17BObjectPayload:
  ; emporer-castle-2 route, room 017B ($017B): 3 Emberman.
  includeAsset("../assets/rooms/room-017b.json", "som.room", section: "objects", preview: "../assets/rooms/room-017b.preview.json")

Room17CObjectPayload:
  ; emporer-castle route, room 017C ($017C): Krissie role, Resistance girl, Rebel Sewer Guard, 2 Empire Soldier.
  includeAsset("../assets/rooms/room-017c.json", "som.room", section: "objects", preview: "../assets/rooms/room-017c.preview.json")

Room17DObjectPayload:
  ; emporer-castle-2 route, room 017D ($017D): 2 Emberman.
  includeAsset("../assets/rooms/room-017d.json", "som.room", section: "objects", preview: "../assets/rooms/room-017d.preview.json")

Room17EObjectPayload:
  ; emporer-castle-2 route, room 017E ($017E): 3 Armored Man.
  includeAsset("../assets/rooms/room-017e.json", "som.room", section: "objects", preview: "../assets/rooms/room-017e.preview.json")

Room17FObjectPayload:
  ; emporer-castle-2 route, room 017F ($017F): 2 Chest, 3 Armored Man.
  includeAsset("../assets/rooms/room-017f.json", "som.room", section: "objects", preview: "../assets/rooms/room-017f.preview.json")

Room180ObjectPayload:
  ; emporer-castle route, room 0180 ($0180): 2 Empire Soldier, 2 Armored Man, Dark Ninja.
  includeAsset("../assets/rooms/room-0180.json", "som.room", section: "objects", preview: "../assets/rooms/room-0180.preview.json")

Room181ObjectPayload:
  ; emporer-castle route, room 0181 ($0181): 2 Empire Soldier, 4 Armored Man, Dark Ninja.
  includeAsset("../assets/rooms/room-0181.json", "som.room", section: "objects", preview: "../assets/rooms/room-0181.preview.json")

Room182ObjectPayload:
  ; emporers-castle-3 route, room 0182 ($0182): Mystic Book, 2 Dark Ninja.
  includeAsset("../assets/rooms/room-0182.json", "som.room", section: "objects", preview: "../assets/rooms/room-0182.preview.json")

Room183ObjectPayload:
  ; emporer-castle route, room 0183 ($0183): 2 Empire Soldier, Emperor Vandole.
  includeAsset("../assets/rooms/room-0183.json", "som.room", section: "objects", preview: "../assets/rooms/room-0183.preview.json")

Room184ObjectPayload:
  ; emporer-castle route, room 0184 ($0184): Dark Ninja.
  includeAsset("../assets/rooms/room-0184.json", "som.room", section: "objects", preview: "../assets/rooms/room-0184.preview.json")

Room185ObjectPayload:
  ; emporers-castle-3 route, room 0185 ($0185): 6 Armored Man.
  includeAsset("../assets/rooms/room-0185.json", "som.room", section: "objects", preview: "../assets/rooms/room-0185.preview.json")

Room186ObjectPayload:
  ; emporers-castle-3 route, room 0186 ($0186): 3 Dark Ninja.
  includeAsset("../assets/rooms/room-0186.json", "som.room", section: "objects", preview: "../assets/rooms/room-0186.preview.json")

Room187ObjectPayload:
  ; emporers-castle-3 route, room 0187 ($0187): Emperor Vandole, Geshtar (Ghestal), Fanha, Sheex.
  includeAsset("../assets/rooms/room-0187.json", "som.room", section: "objects", preview: "../assets/rooms/room-0187.preview.json")

Room189ObjectPayload:
  ; light house route, room 0189 ($0189): no named entities.
  includeAsset("../assets/rooms/room-0189.json", "som.room", section: "objects", preview: "../assets/rooms/room-0189.preview.json")

Room18AObjectPayload:
  ; light house route, room 018A ($018A): no named entities.
  includeAsset("../assets/rooms/room-018a.json", "som.room", section: "objects", preview: "../assets/rooms/room-018a.preview.json")

Room18BObjectPayload:
  ; light house route, room 018B ($018B): no named entities.
  includeAsset("../assets/rooms/room-018b.json", "som.room", section: "objects", preview: "../assets/rooms/room-018b.preview.json")

Room18CObjectPayload:
  ; light house route, room 018C ($018C): no named entities.
  includeAsset("../assets/rooms/room-018c.json", "som.room", section: "objects", preview: "../assets/rooms/room-018c.preview.json")

Room190ObjectPayload:
  ; northtown-ruins route, room 0190 ($0190): 4 Ghoul, 4 Wizard Eye, 2 Weepy Eye, Specter.
  includeAsset("../assets/rooms/room-0190.json", "som.room", section: "objects", preview: "../assets/rooms/room-0190.preview.json")

Room191ObjectPayload:
  ; northtown-ruins-3 route, room 0191 ($0191): 6 Ghoul, 2 Robin Foot, Imp, 3 Blue Drop, 2 Green Drop, Red Drop, 5 Grave Bat, Mystic Book.
  includeAsset("../assets/rooms/room-0191.json", "som.room", section: "objects", preview: "../assets/rooms/room-0191.preview.json")

Room192ObjectPayload:
  ; northern-ruins-6 route, room 0192 ($0192): Dyluck, 4 Silent helmeted ruins resident.
  includeAsset("../assets/rooms/room-0192.json", "som.room", section: "objects", preview: "../assets/rooms/room-0192.preview.json")

Room193ObjectPayload:
  ; northtown-ruins-3 route, room 0193 ($0193): 4 Imp, 4 Ghoul, 3 Blue Drop, 4 Grave Bat, Red Drop, 3 Wizard Eye, 2 LA Funk, Dark Funk, 2 Robin Foot, Chest.
  includeAsset("../assets/rooms/room-0193.json", "som.room", section: "objects", preview: "../assets/rooms/room-0193.preview.json")

Room194ObjectPayload:
  ; northtown-ruins-4 route, room 0194 ($0194): 2 Ghoul, 3 Imp, 2 Grave Bat, 2 Wizard Eye.
  includeAsset("../assets/rooms/room-0194.json", "som.room", section: "objects", preview: "../assets/rooms/room-0194.preview.json")

Room195ObjectPayload:
  ; northern-ruins-5 route, room 0195 ($0195): Wizard Eye, 2 Robin Foot.
  includeAsset("../assets/rooms/room-0195.json", "som.room", section: "objects", preview: "../assets/rooms/room-0195.preview.json")

Room196ObjectPayload:
  ; northtown-ruins route, room 0196 ($0196): 3 Ghoul, 3 Imp, 2 Blue Drop, 2 Specter, Tomato Man, 2 Grave Bat, 2 Wizard Eye, LA Funk, 2 Weepy Eye.
  includeAsset("../assets/rooms/room-0196.json", "som.room", section: "objects", preview: "../assets/rooms/room-0196.preview.json")

Room197ObjectPayload:
  ; northern-ruins-5 route, room 0197 ($0197): Doom's Wall.
  includeAsset("../assets/rooms/room-0197.json", "som.room", section: "objects", preview: "../assets/rooms/room-0197.preview.json")

Room198ObjectPayload:
  ; northern-ruins-6 route, room 0198 ($0198): Thanatos, Vampire.
  includeAsset("../assets/rooms/room-0198.json", "som.room", section: "objects", preview: "../assets/rooms/room-0198.preview.json")

Room199ObjectPayload:
  ; northtown-ruins-3 route, room 0199 ($0199): 2 Ghoul, 3 Imp, Mystic Book.
  includeAsset("../assets/rooms/room-0199.json", "som.room", section: "objects", preview: "../assets/rooms/room-0199.preview.json")

Room19AObjectPayload:
  ; Northtown Ruins side chamber ($019A): no named entities.
  includeAsset("../assets/rooms/room-019a.json", "som.room", section: "objects", preview: "../assets/rooms/room-019a.preview.json")

Room19CObjectPayload:
  ; Grand Palace entrance ($019C): objects.
  includeAsset("../assets/rooms/room-019c.json", "som.room", section: "objects", preview: "../assets/rooms/room-019c.preview.json")

Room19DObjectPayload:
  ; Grand Palace room 019D ($019D): objects.
  includeAsset("../assets/rooms/room-019d.json", "som.room", section: "objects", preview: "../assets/rooms/room-019d.preview.json")

Room19EObjectPayload:
  ; Grand Palace room 019E ($019E): objects.
  includeAsset("../assets/rooms/room-019e.json", "som.room", section: "objects", preview: "../assets/rooms/room-019e.preview.json")

Room19FObjectPayload:
  ; Grand Palace room 019F ($019F): objects.
  includeAsset("../assets/rooms/room-019f.json", "som.room", section: "objects", preview: "../assets/rooms/room-019f.preview.json")

Room1A0ObjectPayload:
  ; Grand Palace room 01A0 ($01A0): objects.
  includeAsset("../assets/rooms/room-01a0.json", "som.room", section: "objects", preview: "../assets/rooms/room-01a0.preview.json")

Room1A1ObjectPayload:
  ; Grand Palace room 01A1 ($01A1): objects.
  includeAsset("../assets/rooms/room-01a1.json", "som.room", section: "objects", preview: "../assets/rooms/room-01a1.preview.json")

Room1A2ObjectPayload:
  ; Hexas arena ($01A2): objects.
  includeAsset("../assets/rooms/room-01a2.json", "som.room", section: "objects", preview: "../assets/rooms/room-01a2.preview.json")

Room1A3ObjectPayload:
  ; Grand Palace final passage header and entities.
  includeAsset("../assets/rooms/room-01a3.json", "som.room", section: "objects", preview: "../assets/rooms/room-01a3.preview.json")

Room1A4ObjectPayload:
  ; Gnome orb chamber ($01A4): objects.
  includeAsset("../assets/rooms/room-01a4.json", "som.room", section: "objects", preview: "../assets/rooms/room-01a4.preview.json")

Room1A5ObjectPayload:
  ; Undine orb chamber ($01A5): objects.
  includeAsset("../assets/rooms/room-01a5.json", "som.room", section: "objects", preview: "../assets/rooms/room-01a5.preview.json")

Room1A6ObjectPayload:
  ; Sylphid orb chamber ($01A6): objects.
  includeAsset("../assets/rooms/room-01a6.json", "som.room", section: "objects", preview: "../assets/rooms/room-01a6.preview.json")

Room1A7ObjectPayload:
  ; Salamando orb chamber ($01A7): objects.
  includeAsset("../assets/rooms/room-01a7.json", "som.room", section: "objects", preview: "../assets/rooms/room-01a7.preview.json")

Room1A8ObjectPayload:
  ; Lumina orb chamber ($01A8): objects.
  includeAsset("../assets/rooms/room-01a8.json", "som.room", section: "objects", preview: "../assets/rooms/room-01a8.preview.json")

Room1A9ObjectPayload:
  ; Shade orb chamber ($01A9): objects.
  includeAsset("../assets/rooms/room-01a9.json", "som.room", section: "objects", preview: "../assets/rooms/room-01a9.preview.json")

Room1AAObjectPayload:
  ; Luna orb chamber ($01AA): objects.
  includeAsset("../assets/rooms/room-01aa.json", "som.room", section: "objects", preview: "../assets/rooms/room-01aa.preview.json")

Room1ACObjectPayload:
  ; Grand Palace room 01AC ($01AC): objects.
  includeAsset("../assets/rooms/room-01ac.json", "som.room", section: "objects", preview: "../assets/rooms/room-01ac.preview.json")

Room1AEObjectPayload:
  ; Mana Palace audience chamber ($01AE): Snap Dragon, Emperor Vandole, Fanha, Sheex, Phanna role, Mara, Resistance girl.
  includeAsset("../assets/rooms/room-01ae.json", "som.room", section: "objects", preview: "../assets/rooms/room-01ae.preview.json")

Room1AFObjectPayload:
  ; Dryad chamber ($01AF): 2 Mana Seed, Dryad, Emperor Vandole.
  includeAsset("../assets/rooms/room-01af.json", "som.room", section: "objects", preview: "../assets/rooms/room-01af.preview.json")

Room1B0ObjectPayload:
  ; Lost Continent tunnel entrance ($01B0): Steelpion, Chest.
  includeAsset("../assets/rooms/room-01b0.json", "som.room", section: "objects", preview: "../assets/rooms/room-01b0.preview.json")

Room1B1ObjectPayload:
  ; Underground coral switch tunnel ($01B1): 7 Metal Crawler, 6 Steelpion, 4 Basilisk, Kimono Wizard, 3 Marmablue.
  includeAsset("../assets/rooms/room-01b1.json", "som.room", section: "objects", preview: "../assets/rooms/room-01b1.preview.json")

Room1B2ObjectPayload:
  ; Hydra arena ($01B2): Emperor Vandole, Fanha, Empire Soldier, Hydra.
  includeAsset("../assets/rooms/room-01b2.json", "som.room", section: "objects", preview: "../assets/rooms/room-01b2.preview.json")

Room1B3ObjectPayload:
  ; Underground passage after Hydra ($01B3): no named entities.
  includeAsset("../assets/rooms/room-01b3.json", "som.room", section: "objects", preview: "../assets/rooms/room-01b3.preview.json")

Room1B4ObjectPayload:
  ; Underground City approach ($01B4): 2 Metal Crawler, Kimono Wizard.
  includeAsset("../assets/rooms/room-01b4.json", "som.room", section: "objects", preview: "../assets/rooms/room-01b4.preview.json")

Room1BCHeader:
  ; Room $01BC header and objects.
  includeAsset("../assets/rooms/room-01bc.json", "som.room", section: "objects", preview: "../assets/rooms/room-01bc.preview.json")

Room1BDHeader:
  ; Room $01BD header and objects.
  includeAsset("../assets/rooms/room-01bd.json", "som.room", section: "objects", preview: "../assets/rooms/room-01bd.preview.json")

Room1BEHeader:
  ; Room $01BE header and objects.
  includeAsset("../assets/rooms/room-01be.json", "som.room", section: "objects", preview: "../assets/rooms/room-01be.preview.json")

Room1C0ObjectPayload:
  ; flammie-flying route, room 01C0 ($01C0): 9 conditional entity placements.
  includeAsset("../assets/rooms/room-01c0.json", "som.room", section: "objects", preview: "../assets/rooms/room-01c0.preview.json")

Room1C1ObjectPayload:
  ; flammie-flying route, room 01C1 ($01C1): Merchant (bar, inn and shop).
  includeAsset("../assets/rooms/room-01c1.json", "som.room", section: "objects", preview: "../assets/rooms/room-01c1.preview.json")

Room1E8ObjectPayload:
  ; Mana Fortress Dread Slime arena objects.
  includeAsset("../assets/rooms/room-01e8.json", "som.room", section: "objects", preview: "../assets/rooms/room-01e8.preview.json")

Room1E9ObjectPayload:
  ; Dark Palace 3 route, room 01E9 ($01E9): Lime Slime.
  includeAsset("../assets/rooms/room-01e9.json", "som.room", section: "objects", preview: "../assets/rooms/room-01e9.preview.json")

Room01EFHeader:
  ; Room $01EF header and objects.
  includeAsset("../assets/rooms/room-01ef.json", "som.room", section: "objects", preview: "../assets/rooms/room-01ef.preview.json")

TerminalRoomHeader:
  ; Eight $FF header bytes at the final object-directory target.
  includeAsset("../assets/rooms/room-01ff.json", "som.room", section: "objects")

TerminalRoomObjectTableTrailingFF:
  fillWith($FF, $0040)

CHEST_TRAP_AGILITY_MASK = $F0

; Preserve DP/DB/P and use D=$0300. A is opener displacement, X chest displacement, both relative to
; E000. Mark the opener as opening/frozen and select the original enemy's five-byte drop record.
; Nonzero chest+$184 or agility above (trap_parameters & F0)/2 bypasses the trap roll; otherwise an
; odd RNG result grants the reward. Observed opener 0, chest $0600, enemy 6, trap roll $29 and 28
; GP. Bomb capture adds opener 0/chest 0800, original enemy 6, even trap roll 9C and the failure
; path to Message_AppendChestTrap; reward selection does not execute.
;
; Freeze the opener before either outcome; completion applies the selected trap later.
Chest_ResolveOpen:
  PHD
  PHB
  PHP
  REP #$30
  PHA
  LDA.w #$0300
  TCD
  PLA
  STA.b RAM_ENEMY_INIT_SLOT_OFFSET_WORK & $FF
  STX.b ChestResolveWork.chest_offset
  TAY
  SEP #$20
  LDA.w Characters[0].status & $FFFF,y
  ORA.b #$01
  STA.w Characters[0].status & $FFFF,y
  LDA.b #$02
  STA.w Characters[0].hurt_timer & $FFFF,y
  LDA.w Characters[0].character_flags & $FFFF,y
  ORA.b #$06
  STA.w Characters[0].character_flags & $FFFF,y
  LDA.b (ChestResolveWork.chest_offset + 1)
  LSR
  STA.w Characters[0].attacker & $FFFF,y
  LDA.w (((Characters + $181) + ChestState.trap_disarmed) & $FFFF),x
  PHA
  LDA.w (((Characters + $1C8) + ChestContents.original_enemy_type) & $FFFF),x
  STA.l WRMPYA
  LDA.b #sizeof(EnemyDrop)
  STA.l WRMPYB
  NOP
  NOP
  NOP
  REP #$20
  LDA.l RDMPYL
  TAX
  SEP #$20
  PLA
  BNE Chest_GrantSafeReward
  LDA.l EnemyDropTable[0].trap_parameters,x
  AND.b #CHEST_TRAP_AGILITY_MASK
  LSR
  CMP.w Characters[0].agility & $FFFF,y
  BCS Chest_RollTrapAfterAgilityCheck

; Interior safe-open branch. Clear the chest's trap_type at +$1C8 and set trap_not_triggered at
; +$183 to FF before selecting its reward. The animation still later calls the trap-completion path,
; where type zero selects an empty handler.
Chest_GrantSafeReward:
  PHX
  LDX.b ChestResolveWork.chest_offset
  STZ.w (((Characters + $1C8) + ChestContents.trap_type) & $FFFF),x
  LDA.b #$FF
  STA.w (((Characters + $181) + ChestState.trap_not_triggered) & $FFFF),x
  PLX
  JSR.w (Chest_SelectReward & $FFFF)
  BRA Chest_RestoreResolutionContextAndReturn

; Handle a chest that reached the random trap check. Use the low bit of a new byte from the RNG. A
; set bit enters the safe-reward branch. A clear bit reloads the chest displacement and queues the
; selected trap message before restoring the caller's context.
Chest_RollTrapAfterAgilityCheck:
  JSL.l Random_NextByte15Long
  BIT.b #$01
  BNE Chest_GrantSafeReward
  LDX.b ChestResolveWork.chest_offset
  JSL.l Message_AppendChestTrap

Chest_RestoreResolutionContextAndReturn:
  PLP
  PLB
  PLD
  RTL

; X is original_enemy_type * 5. Compare RNG & 3F with (reward_flags & 38) >> 3 and preserve carry
; across type dispatch. For type 80, carry set selects common_reward as GP; carry clear selects
; rare_reward as an item. Type 40 selects an item on either outcome, type C0 uses common item/rare
; GP, and type 00 uses GP on either outcome. The capture observes B8, random bucket 28 >= threshold
; 7, then common_reward=28.
Chest_SelectReward:
  LDA.l EnemyDropTable[0].reward_flags,x
  STA.b RAM_WEAPON_REFRESH_TYPE & $FF
  AND.b #CHEST_REWARD_RARE_THRESHOLD_MASK
  LSR
  LSR
  LSR
  STA.b RAM_SHARED_WORK_03A4 & $FF
  JSL.l Random_NextByte15Long
  AND.b #CHEST_REWARD_ROLL_MASK
  CMP.b RAM_SHARED_WORK_03A4 & $FF
  PHP
  LDA.b RAM_WEAPON_REFRESH_TYPE & $FF
  AND.b #CHEST_REWARD_CLASS_MASK
  BNE Chest_SelectSpecialRewardClass
  JMP.w (Chest_SelectGpRewardUsingSavedRoll & $FFFF)

Chest_SelectSpecialRewardClass:
  CMP.b #CHEST_REWARD_CLASS_BOTH_ITEMS
  BEQ Chest_SelectItemOnlyReward
  CMP.b #$80
  BEQ Chest_SelectMixedGpItemReward
  PLP
  BCC Chest_SelectRareItemReward
  LDA.l EnemyDropTable[0].common_reward,x
  BRA Chest_GrantSelectedItem

Chest_SelectRareItemReward:
  LDA.l EnemyDropTable[0].rare_reward,x
  BRA Chest_AwardGp

; Restore the saved random-bucket comparison flags before choosing a reward byte. For this reward
; class both choices are item IDs. X is the byte offset of the original enemy's drop record.
Chest_SelectItemOnlyReward:
  PLP
  BCC Chest_SelectRareItemOnlyReward
  LDA.l EnemyDropTable[0].common_reward,x

; Continue to the shared item-grant path with the common reward byte selected under the restored RNG
; comparison flags.
Chest_UseCommonItemReward:
  BRA Chest_GrantSelectedItem

Chest_SelectRareItemOnlyReward:
  LDA.l EnemyDropTable[0].rare_reward,x
  BRA Chest_GrantSelectedItem

Chest_SelectMixedGpItemReward:
  PLP
  BCC Chest_SelectRareItemFromMixedReward
  LDA.l EnemyDropTable[0].common_reward,x
  BRA Chest_AwardGp

Chest_SelectRareItemFromMixedReward:
  LDA.l EnemyDropTable[0].rare_reward,x

; Preserve the selected drop item and call Inventory_AddItem. On success, request item-name message
; index item+48; nonzero CF0F routes to the failure continuation.
Chest_GrantSelectedItem:
  STA.b RAM_SHARED_WORK_03A4 & $FF
  CMP.b #$00
  BMI Chest_StoreHighBitRewardAsUndineSpell
  JSL.l Inventory_AddItemDispatch
  LDA.w RAM_EVENT_OPERATION_RESULT & $FFFF
  BNE Chest_QueueItemCapacityFailure
  LDA.b RAM_SHARED_WORK_03A4 & $FF
  CLC
  ADC.b #CHEST_ITEM_NAME_MESSAGE_BIAS
  STA.b RAM_SHARED_WORK_03A6 & $FF
  JSL.l Message_QueueItemNameWithExclamation
  RTS

Chest_StoreHighBitRewardAsUndineSpell:
  LDX.b ChestResolveWork.chest_offset
  SEC
  SBC.b #$80
  STA.w RAM_CHARACTER_SLOT1_UNDINE_SPELLS_LEARNED & $FFFF,x
  REP #$20
  AND.w #$00FF
  SEP #$20
  TAY
  LDA.w RAM_MAXIMUM_WEAPON_ORBS & $FFFF,y
  STA.b RAM_SHARED_WORK_03A6 & $FF
  LDA.w RAM_WEAPON_POWER_LEVELS & $FFFF,y
  INC
  CMP.b RAM_SHARED_WORK_03A6 & $FF
  BCC Chest_SetGnomeSpellLearnedMarker
  LDA.b #$40
  BRA Chest_GrantSelectedItem

Chest_SetGnomeSpellLearnedMarker:
  LDA.b #$08
  STA.w RAM_CHARACTER_SLOT1_GNOME_SPELLS_LEARNED & $FFFF,x
  RTS

; The inventory award has returned a nonzero operation result. Reload the original item ID from
; scratch, add the item-name message bias in byte width, and queue the item-specific failure
; message.
Chest_QueueItemCapacityFailure:
  LDA.b RAM_SHARED_WORK_03A4 & $FF
  CLC
  ADC.b #CHEST_ITEM_NAME_MESSAGE_BIAS
  STA.b RAM_SHARED_WORK_03A6 & $FF
  JSL.l Message_QueueItemCapacityFailure
  RTS

Chest_SelectGpRewardUsingSavedRoll:
  PLP
  BCC Chest_SelectRareGpReward
  LDA.l EnemyDropTable[0].common_reward,x
  BRA Chest_AwardGp

Chest_SelectRareGpReward:
  LDA.l EnemyDropTable[0].rare_reward,x

; Interior GP branch. Zero-extend the one-byte reward, preserve it and the drop-table displacement,
; call Script_AdjustPartyMoney, then append the GP message using the original amount. X=$001E
; selects addition because it is not the subtraction selector $0037. Observed party money 808 to
; 836.
Chest_AwardGp:
  REP #$20
  AND.w #$00FF
  PHX
  PHA
  JSL.l Script_AdjustPartyMoney
  PLA
  PLX
  SEP #$20
  JSL.l Message_AppendChestGp
  RTS

; Swap the incoming actor references and normalize them through C0395E. Find the party actor still
; marked opening, clear opening/status/damage state, dispatch chest+$1C8 through the nine-entry
; near-pointer table at C8E259, then commit status changes. Captured type zero calls the RTS at
; C8E26B; entering this routine does not prove a trap fired. Bomb capture adds type 4 ->
; Chest_QueueTrapHpDamage, which queues 7 HP on the boy; a later actor update commits 87 to 80.
;
; Type zero is a no-effect completion, not an explosion.
Chest_CompleteOpenInteraction:
  PHD
  PHB
  PHP
  PHX
  PHY
  PLX
  PLY
  JSL.l Actor_SelectPairedWorkContextLong
  LDA.b #$03
  STA.b RAM_SHARED_WORK_03A4 & $FF

; Scan from party displacement zero in 0200-byte steps, bounded by byte D+A4. A character-flags bit
; 04 match assigns D+85 the displacement and D+81 its party index. Each miss increments D+B5 twice,
; advancing the D+B4 word by 0200, then decrements the remaining count. Exhaustion continues without
; assigning a new target: both prior selected fields remain live. Requires byte A, word indexes and
; a positive count.
MagicTargetScan_FindFlag04Actor:
  LDX.w #$0000
  STX.b ChestActorScanWork.actor_offset
MagicTargetScan_TestCurrentActorFlag04:
  LDX.b ChestActorScanWork.actor_offset
  LDA.w Characters[0].character_flags & $FFFF,x
  BIT.b #$04
  BEQ MagicTargetScan_AdvanceActorSlot
  LDA.b (ChestActorScanWork.actor_offset + $01)
  LSR
  STA.b ActorPairedPresentationWork.selected_index
  STX.b ActorPairedPresentationWork.selected_displacement
  BRA Chest_CommitOpenerAfterTargetScan

; After a flag-04 miss, increment the high byte D+B5 twice, advancing the D+B4 displacement word by
; 0200. Decrement the byte count at D+A4 and repeat when nonzero. Exhaustion falls through without
; overwriting D+81 or D+85. Requires byte A and word indexes.
MagicTargetScan_AdvanceActorSlot:
  INC.b (ChestActorScanWork.actor_offset + $01)
  INC.b (ChestActorScanWork.actor_offset + $01)
  DEC.b ChestActorScanWork.slots_remaining
  BNE MagicTargetScan_TestCurrentActorFlag04

Chest_CommitOpenerAfterTargetScan:
  LDX.b ActorPairedPresentationWork.selected_displacement
  LDA.b ActorPairedPresentationWork.other_index
  STA.w Characters[0].last_attacker & $FFFF,x
  LDA.w Characters[0].status & $FFFF,x
  AND.b #$FC
  STA.w Characters[0].status & $FFFF,x
  STZ.w Characters[0].pending_hp_damage & $FFFF,x
  STZ.w (Characters[0].pending_hp_damage + $1) & $FFFF,x
  STZ.w Characters[0].incoming_attackers & $FFFF,x
  LDA.w Characters[0].character_flags & $FFFF,x
  AND.b #$FB
  STA.w Characters[0].character_flags & $FFFF,x
  REP #$20
  LDA.w Characters[0].level & $FFFF,x
  ASL
  AND.w #$00FF
  STA.b ActorStatusChangeWork.effect_strength
  SEP #$20
  LDA.w (((Characters + $1C8) + ChestContents.trap_type) & $FFFF),y
  ASL
  TAX
  JSR (ChestTrapHandlers[0].offset & $FFFF,x)
  LDX.b ActorPairedPresentationWork.selected_displacement
  JSL.l ActorStatus_CommitStatusChange
  JMP.w (Chest_RestoreResolutionContextAndReturn & $FFFF)

dataStructs ChestTrapHandlers
  ; Shadow Zero and safe-open completion. No trap status or HP effect.
  [0] = { offset = (ChestTrap_ReturnWithoutEffect & $FFFF) }
  ; Riot gas: choose a status effect from the three-entry mask table.
  [1] = { offset = (ChestTrap_ApplyRiotGasStatus & $FFFF) }
  [2] = { offset = (Chest_QueueTrapHpDamage & $FFFF) }
  [3] = { offset = (Chest_ApplyPoisonNeedles & $FFFF) }
  [4] = { offset = (Chest_QueueTrapHpDamage & $FFFF) }
  ; Stone trap.
  [5] = { offset = (Chest_ApplyStoneTrapPetrification & $FFFF) }
  ; Doom trap: queue lethal damage on a zero roll; otherwise leave the opener at one HP.
  [6] = { offset = (Chest_ApplyDoomTrap & $FFFF) }
  ; Mimic box: shared no-effect return; monster replacement is handled by the caller.
  [7] = { offset = (ChestTrap_ReturnWithoutEffect & $FFFF) }
  ; Ninth handler; no matching ChestTrapMessages entry. Trap identity remains unresolved.
  [8] = { offset = (Chest_StartVariantEvent & $FFFF) }
endDataStructs

ChestTrap_ReturnWithoutEffect:
  RTS

ChestTrap_ApplyRiotGasStatus:
  JSL.l Random_NextByte15Long
  STA.l WRMPYA
  LDA.b #$03
  STA.l WRMPYB
  LDA.b #$00
  XBA
  NOP
  NOP
  LDA.l RDMPYH
  ASL
  TAX
  REP #$20
  LDA.l ChestTrapAddedStatusByRoll[0].status_mask,x
  LDX.b ActorPairedPresentationWork.selected_displacement
  ORA.w Characters[0].status & $FFFF,x
  STA.w Characters[0].status & $FFFF,x
  SEP #$20
  RTS
; The high byte of RNG times three selects the status mask ORed into the opener.
struct ChestTrapStatusResult $0
  .status_mask: dw
endstruct

dataStructs ChestTrapAddedStatusByRoll: ChestTrapStatusResult count 3 firstindex 0
  [0] = { status_mask = $0200 }
  [1] = { status_mask = $1000 }
  [2] = { status_mask = $0010 }
endDataStructs

; Shared effect target for trap types 2 and 4. Load the opener displacement from D+$85, take RNG &
; 7, add the word beginning at the one-byte level field, mask the sum to FF, add one and write
; pending HP damage at actor+$1F1. Type 4 observes stored level 5 and RNG bucket 1, queuing 7. This
; queues damage; C04004 later commits HP.
Chest_QueueTrapHpDamage:
  LDX.b ActorPairedPresentationWork.selected_displacement
  JSL.l Random_NextByte15Long
  REP #$20
  AND.w #$0007
  CLC
  ADC.w Characters[0].level & $FFFF,x
  AND.w #$00FF
  INC
  STA.w Characters[0].pending_hp_damage & $FFFF,x
  SEP #$20
  RTS

; Load the opener from scoped D+$85 and set poison in its high status byte. The caller commits
; persistent conditions afterward.
Chest_ApplyPoisonNeedles:
  LDX.b ActorPairedPresentationWork.selected_displacement
  LDA.w (Characters[0].status + $1) & $FFFF,x
  ORA.b #(STATUS_POISONED >> 8)
  STA.w (Characters[0].status + $1) & $FFFF,x
  RTS

; Set the selected opener's petrification bit before the shared status update.
Chest_ApplyStoneTrapPetrification:
  LDX.b ActorPairedPresentationWork.selected_displacement
  LDA.b #$40
  ORA.w Characters[0].status & $FFFF,x
  STA.w Characters[0].status & $FFFF,x
  RTS

; Apply the Doom trap to the opener selected in D+$85. A zero low-three-bit random bucket queues
; current HP as damage and cancels pending recovery. The other buckets commit one HP immediately,
; set a scoped actor-work flag and queue the survival message. The lethal path leaves damage for the
; actor update.
Chest_ApplyDoomTrap:
  LDX.b ActorPairedPresentationWork.selected_displacement
  JSL.l Random_NextByte15Long
  BIT.b #CHEST_DOOM_TRAP_LETHAL_MASK
  BNE Chest_LeaveDoomTrapOpenerAtOneHp
  REP #$20
  LDA.w Characters[0].current_hp & $FFFF,x
  STA.w Characters[0].pending_hp_damage & $FFFF,x
  STZ.w Characters[0].pending_hp_recovery & $FFFF,x
  SEP #$20
  RTS

; Store the low HP byte and clear the high byte before reporting survival. This is an immediate
; change to current HP; the zero-bucket sibling queues damage instead.
Chest_LeaveDoomTrapOpenerAtOneHp:
  LDA.b #CHEST_DOOM_TRAP_SURVIVAL_HP
  STA.w Characters[0].current_hp & $FFFF,x
  STZ.w (Characters[0].current_hp + $1) & $FFFF,x
  LDA.b ActorPairedPresentationWork.flags
  ORA.b #$40
  STA.b ActorPairedPresentationWork.flags
  JSL.l Message_QueueDoomTrapSurvival
  RTS

; Combine the chest's second operand with event page 05 and call the mirrored event API.
Chest_StartVariantEvent:
  LDA.b #$05
  XBA
  LDA.w ((Characters + $1C8) + ChestContents.energy_orb_type) & $FFFF,y
  JSL.l (Event_StartWithZeroDirectPageLongEntry & $3FFFFF)
  RTS

; Bank-$C8 routine, entered long with direct page $0300, that merges pending status bits into the
; actor status word at +$0190 while masking out the immunity word at +$01AA. When the masked result
; differs from the previous status at +$01EE it continues into the change path that sets update
; flags at +$01FA.
;
; Ordering protects death priority and prevents stale visual types.
ActorStatus_CommitStatusChange:
  REP #$20
  STZ.b ActorStatusChangeWork.new_conditions
  LDA.b ActorStatusChangeWork.pending_conditions
  ORA.b ActorStatusChangeWork.new_conditions
  STA.b ActorStatusChangeWork.new_conditions
  LDA.w Characters[0].status_immunity & $FFFF,x
  EOR.w #$FFFF
  STA.b RAM_SHARED_WORK_03A4 & $FF
  AND.b ActorStatusChangeWork.new_conditions
  STA.b ActorStatusChangeWork.new_conditions
  STZ.b ActorStatusChangeWork.pending_conditions
  ORA.w Characters[0].status & $FFFF,x
  AND.b RAM_SHARED_WORK_03A4 & $FF
  STA.w Characters[0].status & $FFFF,x
  LDA.w Characters[0].previous_status_for_update & $FFFF,x
  STA.b RAM_SHARED_WORK_03A6 & $FF
  EOR.w #STATUS_PERSISTENT_MASK
  AND.w Characters[0].status & $FFFF,x
  ORA.b ActorStatusChangeWork.new_conditions
  STA.b ActorStatusChangeWork.new_conditions
  LDA.w Characters[0].status & $FFFF,x
  AND.w #STATUS_PERSISTENT_MASK
  CMP.w Characters[0].previous_status_for_update & $FFFF,x
  BNE ActorStatus_RequestAppearanceUpdate
  LDA.b ActorStatusChangeWork.new_conditions
  BNE ActorStatus_FindRemovedConditions
  SEP #$20
  RTL

; Persistent status changed: set actor update bit 1 before processing removals and newly applied
; effects.
ActorStatus_RequestAppearanceUpdate:
  LDA.w Characters[0].update_flags & $FFFF,x
  ORA.w #STATUS_APPEARANCE_UPDATE_BIT
  STA.w Characters[0].update_flags & $FFFF,x

; Compute previous AND NOT current status into scoped work; initialize the action-refresh flag to
; FFFF.
ActorStatus_FindRemovedConditions:
  LDA.w #$FFFF
  STA.b RAM_WEAPON_REFRESH_ACTORS_LEFT & $FF
  LDA.w Characters[0].status & $FFFF,x
  EOR.w #$FFFF
  AND.w Characters[0].previous_status_for_update & $FFFF,x
  STA.b RAM_SCRIPT_MONEY_AMOUNT & $FF
  BPL ActorStatus_RestrictExistingDeath
  JSR.w (Magic_ClearTargetStatusAndPendingDamage & $FFFF)
  REP #$20

; An existing dead bit suppresses all other current conditions; restrict the newly applied mask to
; death as well.
ActorStatus_RestrictExistingDeath:
  LDA.w Characters[0].status & $FFFF,x
  BPL ActorStatus_PrioritizeNewDeath
  AND.w #$8000
  STA.w Characters[0].status & $FFFF,x
  LDA.b ActorStatusChangeWork.new_conditions
  AND.w #$8000
  STA.b ActorStatusChangeWork.new_conditions

; A newly applied dead bit becomes the sole status and forces the action-reset path.
ActorStatus_PrioritizeNewDeath:
  LDA.b ActorStatusChangeWork.new_conditions
  BPL ActorStatus_SavePersistentConditions
  LDA.w #$8000
  STA.b ActorStatusChangeWork.new_conditions
  STA.w Characters[0].status & $FFFF,x
  STZ.b RAM_WEAPON_REFRESH_ACTORS_LEFT & $FF

; Interior status-commit block after death handling. Save status&FFFC to previous_status_for_update
; before calling low-condition, transformation and burning/poison normalization in that order.
; Intersect new_conditions with the final status, then OR 2 into the character-flags word if any
; 4560 bit survives; preserve the following byte. Continue into duration setup. Direct alternatives
; can leave a pre-normalization snapshot different from the final status; preceding death-path
; reachability is separate. Requires D0300, DB7E, M16/X16 and full actor displacement X; no
; alignment or presence validation occurs.
ActorStatus_SavePersistentConditions:
  LDA.w Characters[0].status & $FFFF,x
  AND.w #STATUS_PERSISTENT_MASK
  STA.w Characters[0].previous_status_for_update & $FFFF,x
  JSR.w (ActorStatus_NormalizeLowConditionConflicts & $FFFF)
  JSR.w (ActorStatus_RestrictTransformConditions & $FFFF)
  JSR.w (ActorStatus_ResolveBurningPoisonConflicts & $FFFF)
  LDA.b ActorStatusChangeWork.new_conditions
  AND.w Characters[0].status & $FFFF,x
  STA.b ActorStatusChangeWork.new_conditions
  BIT.w #STATUS_CHARACTER_FLAG_REQUEST_MASK
  BEQ ActorStatus_CalculateDuration
  LDA.w Characters[0].character_flags & $FFFF,x
  ORA.w #$0002
  STA.w Characters[0].character_flags & $FFFF,x

; Enter D0300/DB7E, M16/X16. Stage magic-defense/2 as a word at 03A4, then subtract it from
; effect-strength/4 as a word. SEP20 retains the subtraction's word sign: negative results become
; zero, while nonnegative results narrow to their low byte before minimum 20 is applied. Thus 0080
; remains 128,0100 becomes 20,017F becomes 127 and 3FFF becomes 255. The resulting count is 20..255
; and does not establish frame cadence. Continue into selected timer initialization; later
; action/stat/presentation consumers are outside this prefix. X/Y/D/DB and initialized neighbors
; remain unchanged.
ActorStatus_CalculateDuration:
  LDA.w Characters[0].magic_defense & $FFFF,x
  LSR
  STA.b ActorStatusDurationWork.defense_half
  LDA.b ActorStatusChangeWork.effect_strength
  LSR
  LSR
  SEC
  SBC.b ActorStatusDurationWork.defense_half
  SEP #$20
  BPL ActorStatus_ClampDurationToMinimum
  LDA.b #$00

ActorStatus_ClampDurationToMinimum:
  CMP.b #STATUS_MINIMUM_DURATION
  BCS ActorStatus_StoreDuration
  LDA.b #STATUS_MINIMUM_DURATION

; Store A8 as duration 039C, then inspect newly surviving condition masks.6000 initializes the
; poison/burning byte at actor+01B6;1C00 initializes barrel/transform/Moogle at 01B5;0180
; initializes confusion/stop at 01B3;007C initializes the low-condition group at 01B2. Only selected
; bytes are written; hurt timer 01B4 and all other neighbors remain unchanged. D0300/DB7E and X16
; identify the scratch/actor lifetime. Later condition-action refresh and stat/presentation work
; continue after this timer prefix.
ActorStatus_StoreDuration:
  STA.b ActorStatusChangeWork.duration
  LDA.b (ActorStatusChangeWork.new_conditions + 1)
  BIT.b #(STATUS_POISON_BURNING_TIMER_MASK >> 8)
  BEQ ActorStatus_InitializeTransformTimer
  LDA.b ActorStatusChangeWork.duration
  STA.w (Characters[0].poison_burning_timer & $FFFF),x
  LDA.b (ActorStatusChangeWork.new_conditions + 1)

; Interior timer-distribution block. High new-condition bits 1C select the shared
; barrel/transformation/Moogle timer byte at actor+01B5. Preserve the timer when none match, then
; continue to the word 0180 group. The existing timer name describes its transformation/Moogle
; consumer; initialization also admits barrel 0400.
ActorStatus_InitializeTransformTimer:
  BIT.b #(STATUS_BARREL_TRANSFORM_MOOGLE_TIMER_MASK >> 8)
  BEQ ActorStatus_InitializeConfuseStopTimer
  LDA.b ActorStatusChangeWork.duration
  STA.w (Characters[0].transform_moogle_timer & $FFFF),x

; Select M16, test the full new-condition word against 0180, then return to M8. A match copies
; duration 039C into the confusion/stop timer byte at actor+01B3; no match preserves it. Continue
; into the low-condition timer. The paired consumer tests and clears the same 0180 mask, and timer
; expiry leaves all other status bits intact.
ActorStatus_InitializeConfuseStopTimer:
  REP #$20
  LDA.b ActorStatusChangeWork.new_conditions
  BIT.w #STATUS_CONFUSE_STOP_TIMER_MASK
  SEP #$20
  BEQ ActorStatus_InitializeLowConditionTimer
  LDA.b ActorStatusChangeWork.duration
  STA.w (Characters[0].confuse_stop_timer & $FFFF),x

; Interior M8 timer-distribution block. Any new-condition bit in 007C copies duration 039C into
; actor+01B2; otherwise preserve it. Stop before the following action-refresh decision when proving
; this prefix. The adjacent hurt timer 01B4 is not initialized by any of these four groups.
ActorStatus_InitializeLowConditionTimer:
  LDA.b ActorStatusChangeWork.new_conditions
  BIT.b #STATUS_LOW_CONDITION_TIMER_MASK
  BEQ ActorStatus_TestHurtActionRefreshGate
  LDA.b ActorStatusChangeWork.duration
  STA.w (Characters[0].slow_tangle_sleep_freeze_petrify_timer & $FFFF),x

ActorStatus_TestHurtActionRefreshGate:
  LDA.b RAM_WEAPON_REFRESH_ACTORS_LEFT & $FF
  BNE ActorStatus_TestConfusionMappingRefresh
  LDA.b #$FF
  STA.w Characters[0].hurt_action & $FFFF,x

ActorStatus_TestConfusionMappingRefresh:
  LDA.b RAM_SCRIPT_MONEY_AMOUNT & $FF
  BPL ActorStatus_RecalculateAfterChange
  JSL.l Controls_RefreshConfusionMappingLong

; Recalculate derived stats, reset the main timer to five and run status-presentation helpers after
; the commit.
ActorStatus_RecalculateAfterChange:
  JSL.l Actor_RecalculateDerivedStats
  SEP #$20
  LDA.b #STATUS_DURATION_RESET_TICKS
  STA.w Characters[0].main_timer & $FFFF,x
  JSR.w (ActorStatus_SelectVisualType & $FFFF)
  JSR.w (ActorStatus_SelectConditionAction & $FFFF)
  LDA.b ActorStatusChangeWork.presentation_flags
  ORA.b #STATUS_NEW_PRESENTATION_BIT
  STA.b ActorStatusChangeWork.presentation_flags
  LDA.w Characters[0].present & $FFFF
  BEQ ActorStatus_TestNextPartySlotPresence
  LDY.w Characters[0].current_hp & $FFFF
  BNE ActorStatus_QueueAnnouncementsForLivingParty

ActorStatus_TestNextPartySlotPresence:
  LDA.w Characters[1].present & $FFFF
  BEQ ActorStatus_TestFinalPartySlotPresence
  LDY.w Characters[1].current_hp & $FFFF
  BNE ActorStatus_QueueAnnouncementsForLivingParty

ActorStatus_TestFinalPartySlotPresence:
  LDA.w Characters[2].present & $FFFF
  BEQ ActorStatus_CommitStatusChange_Return
  LDY.w Characters[2].current_hp & $FFFF
  BNE ActorStatus_QueueAnnouncementsForLivingParty

ActorStatus_CommitStatusChange_Return:
  RTL

ActorStatus_QueueAnnouncementsForLivingParty:
  JSL.l Message_QueueStatusBitAnnouncements
  RTL

; With word A and target displacement X, clear D+98, target status, D+B2 and both pending HP/MP
; words. Select byte A. If character_flags is nonnegative, return immediately. Otherwise derive
; weapon-refresh type from D+81 plus one, skipping value three; types one, two and three return
; without actor-script initialization. Other types call ActorScript_InitializeLongCall with D+81
; plus 80 and reload target displacement from D+85. This clears queued work, not current HP/MP.
Magic_ClearTargetStatusAndPendingDamage:
  LDA.w #$0000
  STA.b ActorStatusChangeWork.new_conditions
  STA.w Characters[0].status & $FFFF,x
  STA.b RAM_WEAPON_REFRESH_ACTORS_LEFT & $FF
  STA.w Characters[0].pending_hp_damage & $FFFF,x
  STA.w Characters[0].pending_mp_damage & $FFFF,x
  SEP #$20
  LDA.w Characters[0].character_flags & $FFFF,x
  BMI MagicClear_TestPartyTargetScript
  RTS

MagicClear_TestPartyTargetScript:
  LDA.b ActorPairedPresentationWork.selected_index
  INC
  CMP.b #$03
  BNE MagicClear_TestTargetRefreshType
  INC

MagicClear_TestTargetRefreshType:
  STA.b RAM_WEAPON_REFRESH_TYPE & $FF
  LDA.b #$D9
  AND.b #$07
  CMP.b RAM_WEAPON_REFRESH_TYPE & $FF
  BEQ Magic_ClearTargetStatusAndPendingDamage_Return
  LDA.b #$DA
  AND.b #$07
  CMP.b RAM_WEAPON_REFRESH_TYPE & $FF
  BEQ Magic_ClearTargetStatusAndPendingDamage_Return
  LDA.b #$DB
  AND.b #$07
  CMP.b RAM_WEAPON_REFRESH_TYPE & $FF
  BEQ Magic_ClearTargetStatusAndPendingDamage_Return
  LDA.b ActorPairedPresentationWork.selected_index
  CLC
  ADC.b #$80
  JSL.l ActorScript_InitializeLongCall
  LDX.b ActorPairedPresentationWork.selected_displacement

Magic_ClearTargetStatusAndPendingDamage_Return:
  RTS

; Select M16 and test 0040,0020,0010,0008,0004 in that priority order, returning after the first
; selected branch. Apply 9AC0/9AE0/FBF0/FBF0/FFFC respectively.0040 also replaces current HP with
; (HP>>1)+1 as a word, with no maximum cap: zero becomes 1 and FFFF becomes 8000.0010 ORs 1 into the
; secondary-status word, preserving its neighboring low-condition timer byte. A no-match call
; performs no store. Full X is unmasked and can carry effective actor storage into real bank 7F;
; X/Y/D/DB are preserved. These direct helper alternatives do not establish which combinations
; survive preceding death handling.
ActorStatus_NormalizeLowConditionConflicts:
  REP #$20
  LDA.w Characters[0].status & $FFFF,x
  BIT.w #STATUS_PETRIFIED
  BEQ ActorStatus_TestFrostiedCondition
  AND.w #STATUS_PETRIFY_ALLOWED_MASK
  STA.w Characters[0].status & $FFFF,x
  LSR.w Characters[0].current_hp & $FFFF,x
  INC.w Characters[0].current_hp & $FFFF,x
  RTS

ActorStatus_TestFrostiedCondition:
  BIT.w #STATUS_FROSTIED
  BEQ ActorStatus_RestrictUnconsciousConditions
  AND.w #STATUS_FREEZE_ALLOWED_MASK
  STA.w Characters[0].status & $FFFF,x
  RTS

; Interior low-condition priority block reached only after 0040/0020 were absent.0010 masks status
; with FBF0 and ORs 1 into the secondary-status word, then returns before 0008/0004. The word store
; preserves the neighboring timer byte. A failed 0010 test continues to the tangle branch; the
; earlier conditions are not retested.
ActorStatus_RestrictUnconsciousConditions:
  BIT.w #STATUS_UNCONSCIOUS
  BEQ ActorStatus_TestTangleConflict
  AND.w #STATUS_SLEEP_TANGLE_ALLOWED_MASK
  STA.w Characters[0].status & $FFFF,x
  LDA.w Characters[0].secondary_status_flags & $FFFF,x
  ORA.w #$0001
  STA.w Characters[0].secondary_status_flags & $FFFF,x
  RTS

; Interior test after 0040/0020/0010 were absent.0008 masks status with FBF0 and returns
; immediately; otherwise continue to the 0004 transient-hurt cleanup. This branch does not set the
; 0010 secondary-status latch.
ActorStatus_TestTangleConflict:
  BIT.w #STATUS_TANGLED
  BEQ ActorStatus_TestSlowTransientCleanup
  AND.w #STATUS_SLEEP_TANGLE_ALLOWED_MASK
  STA.w Characters[0].status & $FFFF,x
  RTS

; Final low-condition priority test.0004 clears only the two transient hurt bits with FFFC and
; stores the status word. A failed test returns without a store. Other condition groups are
; preserved by this branch.
ActorStatus_TestSlowTransientCleanup:
  BIT.w #STATUS_SLOWED
  BEQ ActorStatus_NormalizeLowConditionConflicts_Return
  AND.w #STATUS_PERSISTENT_MASK
  STA.w Characters[0].status & $FFFF,x

ActorStatus_NormalizeLowConditionConflicts_Return:
  RTS

; Enter M16/X16 with DB7E and full actor displacement X.1000 takes priority and masks status with
; 92FF. Otherwise 0800 either removes itself on any 0260 conflict or masks status with 9A13 when no
; conflict exists. Otherwise 0400 removes itself only on 617B conflict. No matching path makes no
; status store, including barrel without a conflict. Preserve X/Y/D/DB and unrelated actor storage;
; do not interpret these tests as independent simultaneous masks.
ActorStatus_RestrictTransformConditions:
  LDA.w Characters[0].status & $FFFF,x
  BIT.w #STATUS_MOOGLED
  BEQ ActorStatus_TestTransformationConflict
  AND.w #STATUS_MOOGLE_ALLOWED_MASK
  STA.w Characters[0].status & $FFFF,x
  RTS

; Interior block after 1000 was absent. If 0800 is present, test 0260: any conflict clears 0800
; itself using F7FF; no conflict applies 9A13 to the whole word. Both selected paths store and
; return. If 0800 was absent, continue to the barrel test. No actor field besides status changes
; here.
ActorStatus_TestTransformationConflict:
  BIT.w #STATUS_TRANSFORMED
  BEQ ActorStatus_TestBarrelConflicts
  BIT.w #STATUS_TRANSFORM_CONFLICT_MASK
  BNE ActorStatus_ClearConflictingTransformation
  AND.w #STATUS_TRANSFORM_ALLOWED_MASK
  STA.w Characters[0].status & $FFFF,x
  RTS

ActorStatus_ClearConflictingTransformation:
  AND.w #((~STATUS_TRANSFORMED) & $FFFF)
  STA.w Characters[0].status & $FFFF,x
  RTS

; Interior block after 1000/0800 were absent.0400 with any 617B conflict clears 0400 itself with
; FBFF and stores the status word. Barrel without that conflict, or no barrel, returns without a
; store.0004 alone is deliberately outside 617B and therefore does not remove barrel.
ActorStatus_TestBarrelConflicts:
  BIT.w #STATUS_BARREL
  BEQ ActorStatus_RestrictTransformConditions_Return
  BIT.w #STATUS_BARREL_CONFLICT_MASK
  BEQ ActorStatus_RestrictTransformConditions_Return
  AND.w #((~STATUS_BARREL) & $FFFF)
  STA.w Characters[0].status & $FFFF,x

ActorStatus_RestrictTransformConditions_Return:
  RTS

; Enter M16/X16 with DB7E and full unmasked actor displacement.4000 takes priority and masks status
; with DAFF, then returns before the poison check. Otherwise 2000 with any 1860 conflict clears 2000
; itself; no conflict/no poison makes no store. Other actor fields and X/Y/D/DB remain unchanged.
; This helper is separate from timer, appearance and action consumers.
ActorStatus_ResolveBurningPoisonConflicts:
  LDA.w Characters[0].status & $FFFF,x
  BIT.w #STATUS_ENGULFED
  BEQ ActorStatus_TestPoisonConflicts
  AND.w #STATUS_BURNING_ALLOWED_MASK
  STA.w Characters[0].status & $FFFF,x
  RTS

; Interior block after burning 4000 was absent. Test poison 2000, then conflict 1860. A conflict
; removes poison itself using DFFF and stores the status word; both failed tests return without a
; store. The conflicting conditions are not themselves cleared by this branch.
ActorStatus_TestPoisonConflicts:
  BIT.w #STATUS_POISONED
  BEQ ActorStatus_ResolveBurningPoisonConflicts_Return
  BIT.w #STATUS_POISON_CONFLICT_MASK
  BEQ ActorStatus_ResolveBurningPoisonConflicts_Return
  AND.w #((~STATUS_POISONED) & $FFFF)
  STA.w Characters[0].status & $FFFF,x

ActorStatus_ResolveBurningPoisonConflicts_Return:
  RTS

; Select a party condition appearance before committing a changed type. Non-party actors follow
; their own appearance path; a helper invocation alone does not prove presence.
ActorStatus_SelectVisualType:
  STZ.b RAM_SHARED_WORK_03A4 & $FF
  LDA.w (Characters[0].status + $1) & $FFFF,x
  BIT.b #$02
  BEQ ActorStatus_SelectAppearanceDomain

; Internal path after testing pygmy status: mark the local appearance selector before choosing party
; versus non-party handling. This latch does not itself change the actor's type or graphics.
ActorStatus_LatchPygmyAppearance:
  INC.b RAM_SHARED_WORK_03A4 & $FF

; Use the actor's character-flags sign bit to select party appearance priorities or the separate
; non-party path. Preserve the pygmy latch for later priority decisions.
ActorStatus_SelectAppearanceDomain:
  LDA.w Characters[0].character_flags & $FFFF,x
  BMI ActorStatus_SelectPartyAppearancePath
  JMP.w (ActorStatus_SelectNonPartyVisualType & $FFFF)

ActorStatus_SelectPartyAppearancePath:
  LDA.w Characters[0].status & $FFFF,x
  BIT.b #$40
  BEQ ActorStatus_TestDeadAppearance

; Select petrified appearance EC plus the previously computed pygmy latch (0 or 1), then join the
; changed-type commit. This low-status-bit 40 path has priority over frostied when both are set.
; Requires M8, D=0300 and DB7E; no presence test occurs here.
ActorStatus_SelectPetrifiedVisualType:
  LDA.b #ACTOR_VISUAL_PETRIFIED_BASE
  CLC
  ADC.b RAM_SHARED_WORK_03A4 & $FF
  BRA ActorStatus_CommitVisualType

ActorStatus_TestDeadAppearance:
  BIT.b #STATUS_FROSTIED
  BEQ ActorStatus_SelectDeadVisualType

; Select frostied appearance EE plus the previously computed pygmy latch (0 or 1), then join the
; changed-type commit. The selected logical type changes before its later graphics/descriptor
; refresh. Requires M8, D=0300 and DB7E; no presence test occurs here.
ActorStatus_SelectFrostiedVisualType:
  LDA.b #ACTOR_VISUAL_FROSTIED_BASE
  CLC
  ADC.b RAM_SHARED_WORK_03A4 & $FF
  BRA ActorStatus_CommitVisualType

; Party appearance priority: dead bit first, then Moogle and original-type restoration. Dead type is
; E4 plus the normalized actor index.
ActorStatus_SelectDeadVisualType:
  LDA.w (Characters[0].status + $1) & $FFFF,x
  BPL ActorStatus_SelectMoogleVisualType
  LDA.b ActorPairedPresentationWork.selected_index
  CLC
  ADC.b #$E4
  JMP.w (ActorStatus_CommitVisualType & $FFFF)

; If high Moogle bit 10 is set, derive appearance type original_character+70; otherwise continue
; toward original-type restoration.
ActorStatus_SelectMoogleVisualType:
  BIT.b #$10
  BEQ ActorStatus_TestPygmyVisualType
  LDA.w Characters[0].original_character & $FFFF,x
  CLC
  ADC.b #$70
  STA.b RAM_SHARED_WORK_03A6 & $FF
  LDA.b RAM_SHARED_WORK_03A4 & $FF
  BEQ ActorStatus_CommitMoogleTypeWithoutPygmyAdjustment
  LDA.b RAM_SHARED_WORK_03A6 & $FF
  CLC
  ADC.b #$03
  STA.b RAM_SHARED_WORK_03A6 & $FF
ActorStatus_CommitMoogleTypeWithoutPygmyAdjustment:
  LDA.b RAM_SHARED_WORK_03A6 & $FF
  BRA ActorStatus_CommitVisualType

; After death and Moogle priorities, test the pygmy latch. A clear latch restores the saved original
; character; a set latch derives a pygmy type before the common changed-type commit.
ActorStatus_TestPygmyVisualType:
  LDA.b RAM_SHARED_WORK_03A4 & $FF
  BEQ Actor_RestoreOriginalTypeIfChanged

; Add the pygmy visual-type bias to the saved original character byte, then enter the common type
; comparison/update request. The logical type write precedes the later descriptor reload.
ActorStatus_SelectPygmyVisualType:
  LDA.w Characters[0].original_character & $FFFF,x
  CLC
  ADC.b #PYGMY_VISUAL_TYPE_BIAS
  BRA ActorStatus_CommitVisualType

; Interior status-appearance path: compare saved original_character at +1E7 with current type at
; +180. On change copy it back and set update_flags bit 01. During revival the girl remains visual
; type E5 after death/HP are restored, then becomes type 81 at 2.019 seconds.
Actor_RestoreOriginalTypeIfChanged:
  LDA.w Characters[0].original_character & $FFFF,x

; Write the selected type only when changed, then set update_flags bit 01 so graphics refresh
; follows the identity transition.
ActorStatus_CommitVisualType:
  CMP.w Characters[0].type & $FFFF,x
  BEQ ActorStatus_SelectVisualType_Return
  STA.w Characters[0].type & $FFFF,x
  LDA.w Characters[0].update_flags & $FFFF,x
  ORA.b #$01
  STA.w Characters[0].update_flags & $FFFF,x

ActorStatus_SelectVisualType_Return:
  RTS

; Internal non-party appearance path. Dead actors return without selecting a condition appearance;
; living actors test frostied and then Moogle status before original-type restoration.
ActorStatus_SelectNonPartyVisualType:
  LDA.w (Characters[0].status + $1) & $FFFF,x
  BPL ActorStatus_SelectNonPartySnowmanType
  RTS

; Internal living non-party appearance selection. Frostied status $0020 selects descriptor $83 and
; commits only if changed; other conditions continue at the high-status test. The graphics refresh
; follows the type write.
ActorStatus_SelectNonPartySnowmanType:
  LDA.w Characters[0].status & $FFFF,x
  BIT.b #STATUS_FROSTIED
  BEQ ActorStatus_TestNonPartyMoogleType
  LDA.b #ACTOR_VISUAL_SNOWMAN
  BRA ActorStatus_CommitVisualType

; Internal high-status test after frostied: bit $08 chooses the separate transformation path,
; otherwise restore the original type.
ActorStatus_TestNonPartyMoogleType:
  LDA.w (Characters[0].status + $1) & $FFFF,x
  BIT.b #$08
  BEQ Actor_RestoreOriginalTypeIfChanged
  SEP #$20
  JSL.l Random_NextByte15Long
  REP #$20
  AND.w #$0007
  TAX
  SEP #$20
  LDA.l ActorTransformationCandidateTypes[0].actor_type,x
  LDX.b ActorPairedPresentationWork.selected_displacement
  STA.w Characters[0].type & $FFFF,x
  LDA.w Characters[0].update_flags & $FFFF,x
  ORA.b #$07
  STA.w Characters[0].update_flags & $FFFF,x
  JSL.l Actor_RecalculateDerivedStats
  LDA.w Characters[0].weapon_1 & $FFFF,x
  STA.b ActorTransformationWork.parameter
  LDA.w Characters[0].weapon_type & $FFFF,x
  BPL ActorStatus_SelectTransformationParameterBySign
  LDA.w Characters[0].weapon_2 & $FFFF,x
  STA.b ActorTransformationWork.parameter
ActorStatus_SelectTransformationParameterBySign:
  LDA.b ActorTransformationWork.parameter
  STA.w Characters[0].weapon & $FFFF,x

ActorStatus_ReturnForSpecialActorAction:
  RTS
; The low three random bits select the replacement actor type before stats are recalculated.
struct ActorTransformationChoice $0
  .actor_type: db
endstruct

dataStructs ActorTransformationCandidateTypes: ActorTransformationChoice count 8 firstindex 0
  [0] = { actor_type = $00 }
  [1] = { actor_type = $02 }
  [2] = { actor_type = $04 }
  [3] = { actor_type = $06 }
  [4] = { actor_type = $08 }
  [5] = { actor_type = $0C }
  [6] = { actor_type = $16 }
  [7] = { actor_type = $17 }
endDataStructs

; Near-call ActorStatus_SelectConditionAction at C8E5FF and return long. The wrapper adds no
; condition-specific effect or independent actor selection.
ActorStatus_SelectConditionActionLong:
  JSR.w (ActorStatus_SelectConditionAction & $FFFF)
  RTL

; Choose status-driven hurt/action presentation after condition and visual-type normalization. Dead
; actors, engulfed, stop, Moogle/low conditions and barrel have separate priorities.
ActorStatus_SelectConditionAction:
  LDA.w Characters[0].character_flags & $FFFF,x
  BIT.b #$40
  BNE ActorStatus_ReturnForSpecialActorAction
  STZ.b RAM_SHARED_WORK_03A4 & $FF
  LDA.w (Characters[0].status + $1) & $FFFF,x
  BPL ActorStatus_TestPygmyAppearanceFlag
  LDA.w Characters[0].character_flags & $FFFF,x
  BPL ActorStatus_TestDeadActorControlFlag
  LDA.b (ActorStatusChangeWork.new_conditions + $01)
  BEQ ActorStatus_SelectF1ActionForZeroMarker
  LDA.b #$1E
  STA.w Characters[0].main_timer & $FFFF,x
  STZ.w Characters[0].number_color & $FFFF,x
  LDA.b #$FF
  JMP.w (ActorStatus_CommitSelectedAction & $FFFF)

ActorStatus_SelectF1ActionForZeroMarker:
  LDA.b #$F1
  JMP.w (ActorStatus_CommitSelectedAction & $FFFF)

ActorStatus_TestDeadActorControlFlag:
  BIT.b #$01
  BNE ActorStatus_ReturnForDeadControlFlag
  LDA.b #$00
  JMP.w (ActorStatus_CommitSelectedAction & $FFFF)

ActorStatus_TestPygmyAppearanceFlag:
  BIT.b #$02
  BEQ ActorStatus_TestEngulfedAction
  INC.b RAM_SHARED_WORK_03A4 & $FF

ActorStatus_TestEngulfedAction:
  BIT.b #$40
  BEQ ActorStatus_TestBarrelFlagBeforeMoogleMask
  LDA.w Characters[0].character_flags & $FFFF,x
  BIT.b #$81
  BNE ActorStatus_SelectEngulfedActionByPygmyLatch
  LDA.b #$F6
  JMP.w (ActorStatus_CommitSelectedAction & $FFFF)

ActorStatus_SelectEngulfedActionByPygmyLatch:
  LDA.b #$FD
  CLC
  ADC.b RAM_SHARED_WORK_03A4 & $FF
  JMP.w (ActorStatus_CommitSelectedAction & $FFFF)

ActorStatus_ReturnForDeadControlFlag:
  RTS

ActorStatus_TestBarrelFlagBeforeMoogleMask:
  BIT.b #$01
  BEQ ActorStatus_TestMoogleAndLowActionMask
  LDA.b #$F7
  STA.b RAM_SHARED_WORK_03A6 & $FF
  LDA.w Characters[0].character_flags & $FFFF,x
  BIT.b #$81
  BNE ActorStatus_ResetPygmyForAlternateBarrelAction
  LDA.b #$F2
  STA.b RAM_SHARED_WORK_03A6 & $FF
ActorStatus_ResetPygmyForAlternateBarrelAction:
  STZ.b RAM_SHARED_WORK_03A4 & $FF
  LDA.b ActorStatusActionWork.barrel_action_selector
  CMP.b #$04
  BCC ActorStatus_BuildBarrelActionVariant
  INC.b RAM_SHARED_WORK_03A4 & $FF
  CMP.b #$08
  BCC ActorStatus_BuildBarrelActionVariant
  INC.b RAM_SHARED_WORK_03A4 & $FF
ActorStatus_BuildBarrelActionVariant:
  LDA.b RAM_SHARED_WORK_03A4 & $FF
  CLC
  ADC.b RAM_SHARED_WORK_03A6 & $FF
  BRA ActorStatus_CommitSelectedAction

; Test the combined Moogle/low-condition action mask 1060 before the barrel and equipped-weapon
; fallbacks.
ActorStatus_TestMoogleAndLowActionMask:
  REP #$20
  LDA.w Characters[0].status & $FFFF,x
  BIT.w #$1060
  SEP #$20
  BEQ ActorStatus_TestBarrelAction
  LDA.w Characters[0].character_flags & $FFFF,x
  BIT.b #$81
  BNE ActorStatus_SelectF1ForSpecialActorFlags
  LDA.b #$00
  BRA ActorStatus_CommitSelectedAction

ActorStatus_SelectF1ForSpecialActorFlags:
  LDA.b #$F1
  BRA ActorStatus_CommitSelectedAction

ActorStatus_TestBarrelAction:
  LDA.w (Characters[0].status + $1) & $FFFF,x
  BIT.b #$04
  BEQ ActorStatus_TestPygmyActionLatch
  LDA.w Characters[0].character_flags & $FFFF,x
  BIT.b #$81
  BNE ActorStatus_SelectPygmyBarrelAction
  LDA.b #$F5
  BRA ActorStatus_CommitSelectedAction

ActorStatus_SelectPygmyBarrelAction:
  LDA.b #$FB
  CLC
  ADC.b RAM_SHARED_WORK_03A4 & $FF
  BRA ActorStatus_CommitSelectedAction

ActorStatus_TestPygmyActionLatch:
  LDA.b RAM_SHARED_WORK_03A4 & $FF
  BEQ ActorStatus_SelectSecondEquippedWeapon
  LDA.b #$FA
  BRA ActorStatus_CommitSelectedAction

ActorStatus_SelectSecondEquippedWeapon:
  LDA.w Characters[0].weapon_type & $FFFF,x
  BPL ActorStatus_SelectFirstEquippedWeapon
  LDA.w Characters[0].weapon_2 & $FFFF,x
  BRA ActorStatus_CommitSelectedAction

ActorStatus_SelectFirstEquippedWeapon:
  LDA.w Characters[0].weapon_1 & $FFFF,x

; Shared entry for the condition- or weapon-selected action byte. Keep this interior action commit
; distinct from a public status-update entry.
ActorStatus_CommitSelectedAction:
  CMP.w Characters[0].weapon & $FFFF,x
  BEQ ActorStatus_SelectConditionAction_Return
  STA.w Characters[0].weapon & $FFFF,x
  LDA.b #$04
  ORA.w Characters[0].update_flags & $FFFF,x
  STA.w Characters[0].update_flags & $FFFF,x

ActorStatus_SelectConditionAction_Return:
  RTS

; Establish paired actor context D=$0300/DB=$7E, with X=target and Y=caster. Set both cooldown bytes
; to $10 and prepare the spell*64 bank-D0 record pointer. On the first target, advance proficiency
; and subtract MP cost, clamping a signed-negative result to zero. Reject duplicate/full target
; lists; append the target before death/exception gates. Update attacker bookkeeping, handle the
; character-flag $10 controller path, otherwise calculate strength and dispatch when target count is
; nonzero. Announce newly added enhancement bits after dispatch. Callers restore P/D/DB; arithmetic
; retains native byte wrapping.
Magic_ApplyCastToTarget:
  JSL.l Actor_SelectPairedWorkContextLong
  LDA.b #$10
  STA.w (ACTOR_SLOT_NEAR_BASE + MagicTargetDelayState.setup_delay),x
  STA.w (ACTOR_SLOT_NEAR_BASE + MagicTargetDelayState.setup_delay),y
  LDA.w Characters[0].cast_spell & $FFFF,y
  STA.l WRMPYA
  LDA.b #MAGIC_SPELL_RECORD_BYTES
  STA.l WRMPYB
  NOP
  NOP
  NOP
  REP #$20
  LDA.l RDMPYL
  STA.b MagicCalculationWork.spell_base
  SEP #$20
  LDA.b #MAGIC_SPELL_RECORD_BANK
  STA.b (MagicCalculationWork.spell_base + 2)
  LDA.w Characters[0].current_magic_targets & $FFFF,y
  BPL Magic_BeginTargetListAdmission
  LDA.w ((ACTOR_SLOT_NEAR_BASE + Character.current_magic_targets) + 1),y
  BPL Magic_BeginTargetListAdmission
  LDA.w ((ACTOR_SLOT_NEAR_BASE + Character.current_magic_targets) + 2),y
  BPL Magic_BeginTargetListAdmission
  JSL.l Magic_AdvanceCasterProficiency
  LDY.w #MAGIC_MP_COST_DISPLACEMENT
  LDA.b [MagicCalculationWork.spell_base],y
  LDY.b RAM_ENEMY_INIT_SLOT_OFFSET_WORK & $FF
  STA.b RAM_SHARED_WORK_03A4 & $FF
  LDA.w Characters[0].current_mp & $FFFF,y
  SEC
  SBC.b RAM_SHARED_WORK_03A4 & $FF
  BPL Magic_CommitCasterMpDebit
  LDA.b #$00

; Internal first-target debit commit. Store MP after cost subtraction (negative results become zero
; on the preceding fallback). Further recipient applications reuse the populated target list and do
; not debit again.
Magic_CommitCasterMpDebit:
  STA.w Characters[0].current_mp & $FFFF,y

; Internal continuation shared by first and later targets. Clear calculation scratch, restore
; caster, retain actual cast level, and begin duplicate-target scanning.
Magic_BeginTargetListAdmission:
  STZ.b MagicCalculationWork.caster_stat
  STZ.b ActorStatusChangeWork.pending_conditions
  STZ.b (ActorStatusChangeWork.pending_conditions + $01)
  LDX.b RAM_ENEMY_INIT_SLOT_OFFSET_WORK & $FF
  LDA.w Characters[0].cast_spell_level & $FFFF,x
  STA.b MagicCalculationWork.cast_level
  LDY.w #MAGIC_TARGET_LIST_COUNT
  LDA.b MagicCalculationWork.target_index

; Internal three-byte target-list scan. Compare the normalized target index against each
; current_magic_targets byte; a match returns without applying the same recipient again.
Magic_FindDuplicateTarget:
  CMP.w Characters[0].current_magic_targets & $FFFF,x
  BEQ Magic_ReturnForDuplicateTarget
  INX
  DEY
  BNE Magic_FindDuplicateTarget
  BRA Magic_FindEmptyTargetSlot

Magic_ReturnForDuplicateTarget:
  RTL

; Internal target-list capacity scan. Find the first negative byte among the three entries; a full
; list returns. FF initialization and one append per admitted recipient are separate from
; number_of_targets_for_spell.
Magic_FindEmptyTargetSlot:
  LDX.b RAM_ENEMY_INIT_SLOT_OFFSET_WORK & $FF
  LDY.w #MAGIC_TARGET_LIST_COUNT
MagicTargetScan_TestNextRecipientSlot:
  LDA.w Characters[0].current_magic_targets & $FFFF,x
  BMI Magic_AppendTargetAndTestRecipient
  INX
  DEY
  BNE MagicTargetScan_TestNextRecipientSlot
  BRA Magic_ReturnForDuplicateTarget

; Internal append/gate block: store normalized target index, restore paired indices and reject dead
; caster/recipient cases except the explicit spell/type/flag exceptions. The append precedes the
; death gates.
Magic_AppendTargetAndTestRecipient:
  LDA.b MagicCalculationWork.target_index
  STA.w Characters[0].current_magic_targets & $FFFF,x
  LDX.b MagicCalculationWork.target_offset
  LDY.b RAM_ENEMY_INIT_SLOT_OFFSET_WORK & $FF
  LDA.w (Characters[0].status + $1) & $FFFF,y
  BMI Magic_ReturnForUnadmittedDeadRecipient
  LDA.w Characters[0].character_flags & $FFFF,x
  BIT.b #$10
  BNE Magic_RecordRecipientAttacker
  LDA.w Characters[0].cast_spell & $FFFF,y
  CMP.b #$21
  BEQ Magic_RecordRecipientAttacker
  LDA.w Characters[0].type & $FFFF,x
  CMP.b #ACTOR_TYPE_TREASURE_CHEST
  BEQ Magic_RecordRecipientAttacker
  LDA.w (Characters[0].status + $1) & $FFFF,x
  BPL Magic_RecordRecipientAttacker

Magic_ReturnForUnadmittedDeadRecipient:
  RTL

; Internal admitted-recipient path. Record caster index in last_attacker and FF in attacker, then
; test the target flag $10 controller path.
Magic_RecordRecipientAttacker:
  LDA.b MagicCalculationWork.caster_index
  STA.w Characters[0].last_attacker & $FFFF,x
  LDA.b #$FF
  STA.w Characters[0].attacker & $FFFF,x
  LDA.b #$00
  XBA
  LDA.w Characters[0].character_flags & $FFFF,x
  BIT.b #$10
  BEQ Magic_SetSpecialRecipientActionTimer
  LDA.w Characters[0].controlling_player & $FFFF,y
  BEQ Magic_ReturnForUnmappedControllerZero
  DEC
  CMP.b #$03
  BNE Magic_SelectControlledBusySlotForRecipient
  DEC
Magic_SelectControlledBusySlotForRecipient:
  TAX
  LDA.w RAM_CONTROLLED_CHARACTERS & $FFFF,x
  ORA.b #$80
  STA.w RAM_CONTROLLED_CHARACTERS & $FFFF,x
Magic_ReturnForUnmappedControllerZero:
  RTL

; Internal target flag $40 path copies spell ID to action_timer. Other recipients pass directly into
; pending-HP work initialization.
Magic_SetSpecialRecipientActionTimer:
  LDA.w Characters[0].character_flags & $FFFF,x
  BIT.b #$40
  BEQ Magic_ClearPartyRecipientPendingDamage
  LDA.w Characters[0].cast_spell & $FFFF,y
  STA.w Characters[0].action_timer & $FFFF,x

; Internal initialization: clear target pending_hp_damage only for negative party character flags.
; Enemy targets retain their own preceding pending work.
Magic_ClearPartyRecipientPendingDamage:
  LDA.w Characters[0].character_flags & $FFFF,x
  BPL Magic_ClearPartyCasterPendingDamage
  STZ.w Characters[0].pending_hp_damage & $FFFF,x
  STZ.w (Characters[0].pending_hp_damage + $1) & $FFFF,x

; Internal initialization: clear caster pending_hp_damage for party casters, then select caster
; strength. This is independent from pending recovery used by Energy Absorb.
Magic_ClearPartyCasterPendingDamage:
  LDA.w Characters[0].character_flags & $FFFF,y
  BPL Magic_SelectStrengthAndPartySpellBase
  LDA.b #$00
  STA.w Characters[0].pending_hp_damage & $FFFF,y
  STA.w (Characters[0].pending_hp_damage + $1) & $FFFF,y

; Internal calculation setup. Select intelligence/wisdom by spell remainder; for a party caster
; replace base strength with record byte $2ADA before dispatch.
Magic_SelectStrengthAndPartySpellBase:
  JSR.w (Magic_SelectCasterStrengthWork & $FFFF)
  LDA.w Characters[0].character_flags & $FFFF,y
  BPL Magic_DispatchEffectAndAnnounceEnhancements
  LDY.w #MAGIC_BASE_STRENGTH_DISPLACEMENT
  LDA [MagicCalculationWork.spell_base],y
  LDY.b RAM_ENEMY_INIT_SLOT_OFFSET_WORK & $FF
  STA.b MagicCalculationWork.base_strength

; Internal dispatch when caster target count is nonzero. Index the bank-C8 near-pointer table by
; spell*2, call its effect, then announce newly-set enhancement bits. The table contains 42 words
; before $C8E855; the index is not clamped here.
Magic_DispatchEffectAndAnnounceEnhancements:
  LDA.w Characters[0].number_of_targets_for_spell & $FFFF,y
  BEQ Magic_ReturnWhenTargetCountZero
  LDA.w Characters[0].stat_enhancements & $FFFF,x
  PHA
  LDA.b #$00
  XBA
  LDA.w Characters[0].cast_spell & $FFFF,y
  ASL
  TAX
  JSR (MagicEffectHandlers[0].handler & $FFFF,x)
  SEP #$20
  LDX.b MagicCalculationWork.target_offset
  PLA
  EOR.b #$FF
  AND.w Characters[0].stat_enhancements & $FFFF,x
  TAY
  JSL.l Message_QueueEnhancementBitAnnouncements

Magic_ReturnWhenTargetCountZero:
  RTL

dataStructs MagicEffectHandlers
  ; Earth Slide.
  [0] = { handler = (MagicEffect_QueueElementalDamage & $FFFF) }
  ; Gem Missile.
  [1] = { handler = (MagicEffect_QueueElementalDamage & $FFFF) }
  ; Speed Down.
  [2] = { handler = (MagicEffect_ComputeStrengthAndApplyStatus & $FFFF) }
  ; Stone Saber.
  [3] = { handler = (MagicEffect_SelectSaberElement01 & $FFFF) }
  ; Speed Up.
  [4] = { handler = (MagicEffect_ApplySpeedUp & $FFFF) }
  ; Defender: defense-up flag and quarter-strength timer.
  [5] = { handler = (MagicEffect_ApplyDefender & $FFFF) }
  ; Freeze
  [6] = { handler = (MagicEffect_QueueElementalDamage & $FFFF) }
  ; Acid Storm
  [7] = { handler = (MagicEffect_QueueAcidStormDamageAndDefenseDown & $FFFF) }
  ; Energy Absorb
  [8] = { handler = (MagicEffect_QueueEnergyAbsorb & $FFFF) }
  ; Ice Saber
  [9] = { handler = (MagicEffect_SelectIceSaberElement & $FFFF) }
  ; Remedy
  [10] = { handler = (MagicEffect_ApplyRemedyAndRefreshControls & $FFFF) }
  ; Cure Water
  [11] = { handler = (MagicEffect_QueueComputedHpRecovery & $FFFF) }
  ; Fireball.
  [12] = { handler = (MagicEffect_QueueElementalDamage & $FFFF) }
  ; Exploder.
  [13] = { handler = (MagicEffect_QueueElementalDamage & $FFFF) }
  ; Lava Wave.
  [14] = { handler = (MagicEffect_QueueElementalDamage & $FFFF) }
  ; Flame Saber: fire mask followed by the shared saber commit.
  [15] = { handler = (MagicEffect_ApplyFlameSaber & $FFFF) }
  ; Fire Bouquet.
  [16] = { handler = (MagicEffect_ApplyFireBouquet & $FFFF) }
  ; Blaze Wall: queue damage before spell-record status.
  [17] = { handler = (MagicEffect_ApplyBlazeWall & $FFFF) }
  ; Air Blast.
  [18] = { handler = (MagicEffect_QueueElementalDamage & $FFFF) }
  ; Thunderbolt.
  [19] = { handler = (MagicEffect_QueueElementalDamage & $FFFF) }
  ; Silence.
  [20] = { handler = (MagicEffect_CommitSpellStatusWithoutDamage & $FFFF) }
  ; Thunder Saber.
  [21] = { handler = (MagicEffect_SelectSaberElement02 & $FFFF) }
  ; Balloon.
  [22] = { handler = (MagicEffect_CommitSpellStatusWithoutDamage & $FFFF) }
  ; Analyzer resolves a chest trap or queues the actor's statistics.
  [23] = { handler = (MagicEffect_ApplyAnalyzer & $FFFF) }
  ; Change Form.
  [24] = { handler = (MagicEffect_CommitSpellStatusWithoutDamage & $FFFF) }
  ; Magic Absorb.
  [25] = { handler = (MagicEffect_ApplyMagicAbsorb & $FFFF) }
  ; Lunar Magic.
  [26] = { handler = (MagicEffect_SelectLunarMagicOutcome & $FFFF) }
  ; Moon Saber.
  [27] = { handler = (MagicEffect_SelectSaberElement40 & $FFFF) }
  ; Lunar Boost.
  [28] = { handler = (MagicEffect_ApplyPackedEnhancement48 & $FFFF) }
  ; Moon Energy.
  [29] = { handler = (MagicEffect_SetLevelScaledTargetHighNibble & $FFFF) }
  ; Sleep Flower.
  [30] = { handler = (MagicEffect_CommitSpellStatusWithoutDamage & $FFFF) }
  ; Burst.
  [31] = { handler = (MagicEffect_QueueElementalDamage & $FFFF) }
  ; Mana Magic (Girl).
  [32] = { handler = (MagicEffect_StartGirlManaMagicTimer & $FFFF) }
  ; Revivifier.
  [33] = { handler = (MagicEffect_ApplyRevivifier & $FFFF) }
  ; Wall.
  [34] = { handler = (MagicEffect_GrantReflectUses & $FFFF) }
  ; Mana Magic (Sprite).
  [35] = { handler = (MagicEffect_StartSpriteManaMagicTimer & $FFFF) }
  ; Evil Gate.
  [36] = { handler = (MagicEffect_QueueLevelScaledHpFractionDamage & $FFFF) }
  ; Dark Force.
  [37] = { handler = (MagicEffect_QueueElementalDamage & $FFFF) }
  ; Dispel Magic.
  [38] = { handler = (MagicEffect_ApplyLevelScaledStatReduction & $FFFF) }
  ; Light Saber.
  [39] = { handler = (MagicEffect_ApplyLightSaber & $FFFF) }
  ; Lucent Beam.
  [40] = { handler = (MagicEffect_QueueElementalDamage & $FFFF) }
  ; Lucid Barrier.
  [41] = { handler = (MagicEffect_ApplyLucidBarrier & $FFFF) }
endDataStructs

; Requires M8 and caster Y. Divide cast-spell byte by six using the hardware divider and inspect the
; remainder, not the quotient. Remainders 0..2 select intelligence and enemy-black strength into
; D+91/96; 3..5 select wisdom and enemy-white strength. Preserve X/Y. The surrounding cast pipeline
; can override D+96 from the spell record for party casters.
Magic_SelectCasterStrengthWork:
  LDA.w Characters[0].cast_spell & $FFFF,y
  STA.l WRDIVL
  LDA.b #$00
  STA.l WRDIVH
  LDA.b #MAGIC_ELEMENT_SPELL_GROUP_COUNT
  STA.l WRDIVB
  NOP
  NOP
  NOP
  NOP
  NOP
  NOP
  NOP
  NOP
  LDA.l RDMPYL
  CMP.b #MAGIC_WHITE_REMAINDER_START
  BCC Magic_SelectBlackCasterStrength
  LDA.w Characters[0].enemy_white_magic_strength & $FFFF,y
  STA.b MagicCalculationWork.base_strength
  LDA.w Characters[0].wisdom & $FFFF,y
  STA.b MagicCalculationWork.caster_stat
  RTS

; Internal remainder 0..2 path: use caster intelligence and enemy-black strength. Undine Freeze,
; Acid Storm and Energy Absorb use this branch.
Magic_SelectBlackCasterStrength:
  LDA.w Characters[0].intelligence & $FFFF,y
  STA.b MagicCalculationWork.caster_stat
  LDA.w Characters[0].enemy_black_magic_strength & $FFFF,y
  STA.b MagicCalculationWork.base_strength
  RTS

; Read the 16-bit status mask from spell-record displacement 2ADD through the prepared long pointer
; at D+DC. Restore caster Y from paired work, stage the mask in status-change work, and invoke the
; shared status commit for target X. The same ROM record word is interpreted as weapon-inflicted
; status by saber handlers; this consumer applies actor conditions directly. Finish M8.
Magic_CommitSpellRecordStatusWord:
  REP #$20
  LDY.w #MAGIC_DIRECT_STATUS_DISPLACEMENT
  LDA [MagicCalculationWork.spell_base],y
  LDY.b RAM_ENEMY_INIT_SLOT_OFFSET_WORK & $FF
  STA.b ActorStatusChangeWork.pending_conditions
  SEP #$20
  JSL.l ActorStatus_CommitStatusChange
  RTS

; Near helper: read spell element bits from record $2ADC, select half-unit factor 1 for resistance,
; the separate weakness factor when applicable, otherwise 2. Requires target X and prepared D+DC
; pointer; restores caster Y from paired work.
Magic_SelectElementResistanceFactor:
  LDY.w #MAGIC_ELEMENT_DISPLACEMENT
  LDA [MagicCalculationWork.spell_base],y
  LDY.b RAM_ENEMY_INIT_SLOT_OFFSET_WORK & $FF
  BIT.w Characters[0].magic_resistance_elements & $FFFF,x
  BEQ Magic_SelectWeaknessOrNeutralFactor
  LDA.b #$01
  STA.b MagicCalculationWork.half_unit_factor
  RTS

; The spell element did not match target resistance. A weakness match selects half-unit factor four;
; otherwise the shared fallback selects factor two. Resistance therefore takes precedence when both
; element masks contain the bit.
Magic_SelectWeaknessOrNeutralFactor:
  BIT.w Characters[0].magic_weakness_elements & $FFFF,x
  BEQ Magic_SetNeutralElementFactor
  LDA.b #$04
  STA.b MagicCalculationWork.half_unit_factor
  RTS

; Internal neutral element fallback: store half-unit factor 2, yielding unity after
; repeated-add-and-halve scaling.
Magic_SetNeutralElementFactor:
  LDA.b #$02
  STA.b MagicCalculationWork.half_unit_factor
  RTS

; Requires M8, target X, caster Y and prepared spell pointer/strength work. Compute magic defense
; through C8E990, then byte-add spell base hit rate and floor(D+91/4), capped at 99 after native
; byte wrap. Multiply byte-wrapped strength sum by byte-wrapped spell-level +2, halve its low
; product word and cap at 999. A successful random hit adds caster mana-power squared and a
; randomized fraction; failure scales by hit percentage. Apply half-unit factor D+8F and divide by
; caster target count, cap quotient at 999, and retain result at D+89/96 with its quarter low byte
; at 9C. Zero target count is not guarded by this helper. Finish M8.
Magic_ComputeAttackAndDefenseWork:
  JSR.w (Magic_ComputeDefenseWork & $FFFF)
  LDA.b MagicCalculationWork.caster_stat
  LSR
  LSR
  STA.b MagicCalculationWork.hit_rate
  LDY.w #MAGIC_HIT_RATE_DISPLACEMENT
  LDA.b [MagicCalculationWork.spell_base],y
  LDY.b RAM_ENEMY_INIT_SLOT_OFFSET_WORK & $FF
  CLC
  ADC.b MagicCalculationWork.hit_rate
  CMP.b #MAGIC_HIT_RATE_CAP
  BCC Magic_BuildLevelScaledAttack
  LDA.b #$63

; Internal capped-hit continuation: retain hit probability, form byte-wrapped
; base-strength+caster-stat and multiply by byte-wrapped cast-level+2, then halve/cap the low word.
Magic_BuildLevelScaledAttack:
  STA.b MagicCalculationWork.hit_rate
  LDA.b MagicCalculationWork.base_strength
  CLC
  ADC.b MagicCalculationWork.caster_stat
  STA.b MathMultiply24Work.multiplicand
  STZ.b (MathMultiply24Work.multiplicand + $01)
  LDA.b MagicCalculationWork.cast_level
  CLC
  ADC.b #MAGIC_LEVEL_MULTIPLIER_BIAS
  STA.b RAM_SHARED_WORK_03D0 & $FF
  JSL.l Math_MultiplyWordByByteLong
  REP #$20
  LDA.b RAM_WEAPON_REFRESH_ACTOR_OFFSET & $FF
  LSR
  CMP.w #MAGIC_STRENGTH_CAP
  BCC Magic_ClampInitialAttackStrength
  LDA.w #$03E7

Magic_ClampInitialAttackStrength:
  STA.b MagicCalculationWork.attack
  SEP #$20
  LDA.b #MAGIC_RANDOM_PERCENT_RANGE
  JSL.l Random_ScaleNextByteLong
  CMP.b MagicCalculationWork.hit_rate
  REP #$20
  BCS Magic_ScaleFailedHitByAccuracy
  SEP #$20
  LDA.w Characters[0].mana_power & $FFFF,y
  STA.l WRMPYA
  STA.l WRMPYB
  NOP
  NOP
  NOP
  REP #$20
  LDA.l RDMPYL
  CLC
  ADC.b MagicCalculationWork.attack
  STA.b MagicCalculationWork.attack
  LSR
  LSR
  LSR
  LSR
  SEP #$20
  JSL.l Random_ScaleNextByteLong
  REP #$20
  AND.w #$00FF
  CLC
  ADC.b MagicCalculationWork.attack
  STA.b MagicCalculationWork.attack
  BRA Magic_ScaleAttackByElementAndTargetCount

; Internal failed random-hit path: scale the attack word by hit-rate percent through shared
; arithmetic work before element and target-count scaling.
Magic_ScaleFailedHitByAccuracy:
  LDA.b MagicCalculationWork.attack
  STA.b RAM_SHARED_WORK_03A8 & $FF
  SEP #$20
  LDA.b MagicCalculationWork.hit_rate
  STA.b RAM_SHARED_WORK_03A6 & $FF
  JSL.l Math_ScaleWordByPercentLong
  REP #$20
  LDA.b RAM_SHARED_WORK_03A4 & $FF
  STA.b MagicCalculationWork.attack

; Internal repeated-add half-unit scaling followed by division by number_of_targets_for_spell. The
; caller must supply a positive target count; no zero guard exists here.
Magic_ScaleAttackByElementAndTargetCount:
  LDA.b MagicCalculationWork.half_unit_factor
  AND.w #$00FF
  STA.b RAM_SHARED_WORK_03A4 & $FF
  LDA.w #$0000

Magic_AccumulateHalfUnitAttack:
  CLC
  ADC.b MagicCalculationWork.attack
  DEC.b RAM_SHARED_WORK_03A4 & $FF
  BNE Magic_AccumulateHalfUnitAttack
  LSR
  STA.l WRDIVL
  SEP #$20
  LDA.w Characters[0].number_of_targets_for_spell & $FFFF,y
  STA.l WRDIVB
  NOP
  NOP
  NOP
  NOP
  NOP
  NOP
  NOP
  REP #$20
  LDA.l RDDIVL
  CMP.w #MAGIC_STRENGTH_CAP
  BCC Magic_ClampFinalAttackStrength
  LDA.w #$03E7

Magic_ClampFinalAttackStrength:
  STA.b MagicCalculationWork.attack
  STA.b MagicStrengthResultWork.strength
  LSR
  LSR
  SEP #$20
  STA.b MagicStrengthResultWork.quarter_strength
  RTS

; Requires M8 and target X. Draw a 0..100 scaled random byte and compare to magic evasion. The
; admitted evasion path adds random(floor(magic_defense/16)) to defense and caps at 999. The other
; path computes defense+floor(defense/4), retains that value at D+A8 and scales it by the evasion
; byte through C05437. Store the word result at D+94 and return M8. Unlike the physical-defense
; helper, this path actually preserves its 125% intermediate as the percentage input.
Magic_ComputeDefenseWork:
  LDA.b #MAGIC_RANDOM_PERCENT_RANGE
  JSL.l Random_ScaleNextByteLong
  CMP.w Characters[0].magic_evasion_rate & $FFFF,x
  REP #$20
  BCS Magic_ScaleDefenseByEvasion
  LDA.w Characters[0].magic_defense & $FFFF,x
  LSR
  LSR
  LSR
  LSR
  SEP #$20
  JSL.l Random_ScaleNextByteLong
  REP #$20
  AND.w #$00FF
  CLC
  ADC.w Characters[0].magic_defense & $FFFF,x
  CMP.w #$03E7
  BCC MagicDefense_StoreComputedOrCappedValue
  LDA.w #$03E7
MagicDefense_StoreComputedOrCappedValue:
  STA.b MagicCalculationWork.defense
  SEP #$20
  RTS

; Internal defense branch: form defense+floor(defense/4), scale that word by magic-evasion percent,
; retain the result in calculation defense and return M8.
Magic_ScaleDefenseByEvasion:
  LDA.w Characters[0].magic_defense & $FFFF,x
  LSR
  LSR
  CLC
  ADC.w Characters[0].magic_defense & $FFFF,x
  STA.b RAM_SHARED_WORK_03A8 & $FF
  SEP #$20
  LDA.w Characters[0].magic_evasion_rate & $FFFF,x
  STA.b RAM_SHARED_WORK_03A6 & $FF
  JSL.l Math_ScaleWordByPercentLong
  REP #$20
  LDA.b RAM_SHARED_WORK_03A4 & $FF
  STA.b MagicCalculationWork.defense
  SEP #$20
  RTS

; Subtract effective defense from the word attack accumulator. A result with bit 15 set, or a zero
; result, becomes exactly one; the negative path loads one directly. Save this net damage and add it
; to the target's pending HP damage with native 16-bit wrap. Requires D=0300, DB7E and X=target
; displacement; returns M8. This helper queues damage rather than subtracting current HP.
Magic_SubtractDefenseAndQueueDamage:
  REP #$20
  LDA.b MagicCalculationWork.attack
  SEC
  SBC.b MagicCalculationWork.defense
  BPL Magic_ContinueWithNonzeroNetDamage

; The subtraction result has bit 15 set. Load the word minimum damage one directly, then join the
; nonzero pending-damage path. No intermediate zero is stored.
Magic_ClampNegativeNetDamageToOne:
  LDA.w #MAGIC_NET_DAMAGE_MINIMUM

Magic_ContinueWithNonzeroNetDamage:
  BNE Magic_AccumulatePendingHpDamage

; The subtraction result is zero. Load the word minimum damage one before the shared pending-damage
; accumulation.
Magic_ClampZeroNetDamageToOne:
  LDA.w #MAGIC_NET_DAMAGE_MINIMUM

; Internal shared calculation block: retain net damage in D+89 and add it to the actor's existing
; pending HP damage word. The two Fire Bouquet calls accumulate 33 and 34 into previously cleared
; words; the later HP consumer subtracts those exact amounts after the recipient effect.
Magic_AccumulatePendingHpDamage:
  STA.b MagicCalculationWork.attack
  CLC
  ADC.w Characters[0].pending_hp_damage & $FFFF,x
  STA.w Characters[0].pending_hp_damage & $FFFF,x
  SEP #$20
  RTS

; Requires byte A, word target displacement X, caster displacement Y and prepared magic work. Always
; clear Mini first. Effective level eight selects full recovery; other levels at least four do so
; only for one caster target. Full recovery sets five timers to one and retains death/barrel.
; Otherwise subtract the low byte of base_strength/4 from each of the five timers with a zero floor,
; then replace zero with one. Restore target/caster indexes and set secondary status flag 04 on this
; partial path. This helper does not change HP.
Magic_RecoverConditions:
  LDA.w (Characters[0].status + $1) & $FFFF,x
  AND.b #STATUS_HIGH_MINI_CLEAR_MASK
  STA.w (Characters[0].status + $1) & $FFFF,x
  LDA.b MagicCalculationWork.cast_level
  CMP.b #MAGIC_FULL_CONDITION_RECOVERY_LEVEL
  BNE MagicRecovery_TestSingleTargetThreshold

; Full condition-recovery branch. Set the five shared condition timers to one and retain only death
; and barrel in the status word. Requires byte A, word target displacement X and actor WRAM DB;
; returns with byte A. This branch does not change HP, and its caller may subsequently clear death.
Magic_ResetConditionTimersPreservingDeathAndBarrel:
  LDA.b #$01
  STA.w Characters[0].slow_tangle_sleep_freeze_petrify_timer & $FFFF,x
  STA.w Characters[0].confuse_stop_timer & $FFFF,x
  STA.w Characters[0].hurt_timer & $FFFF,x
  STA.w Characters[0].transform_moogle_timer & $FFFF,x
  STA.w Characters[0].poison_burning_timer & $FFFF,x
  REP #$20
  LDA.w Characters[0].status & $FFFF,x
  AND.w #(STATUS_DEAD | STATUS_BARREL)
  STA.w Characters[0].status & $FFFF,x
  SEP #$20
  RTS

MagicRecovery_TestSingleTargetThreshold:
  CMP.b #MAGIC_SINGLE_TARGET_CONDITION_LEVEL
  BCC MagicRecovery_BeginPartialTimerReduction
  LDA.w Characters[0].number_of_targets_for_spell & $FFFF,y
  CMP.b #$01
  BNE MagicRecovery_BeginPartialTimerReduction
  BRA Magic_ResetConditionTimersPreservingDeathAndBarrel

MagicRecovery_BeginPartialTimerReduction:
  REP #$20
  LDA.b MagicCalculationWork.base_strength
  LSR
  LSR
  SEP #$20
  STA.b MagicConditionRecoveryWork.timer_reduction
  LDA.b #MAGIC_CONDITION_TIMER_COUNT
  STA.b MagicConditionRecoveryWork.timers_remaining
MagicRecovery_ReduceNextConditionTimer:
  LDA.w Characters[0].slow_tangle_sleep_freeze_petrify_timer & $FFFF,x
  SEC
  SBC.b MagicConditionRecoveryWork.timer_reduction
  BCS MagicRecovery_TestReducedTimerForZero
  LDA.b #$00
MagicRecovery_TestReducedTimerForZero:
  BNE MagicRecovery_StoreTimerAndAdvance
  LDA.b #$01
MagicRecovery_StoreTimerAndAdvance:
  STA.w Characters[0].slow_tangle_sleep_freeze_petrify_timer & $FFFF,x
  INX
  DEC.b MagicConditionRecoveryWork.timers_remaining
  BNE MagicRecovery_ReduceNextConditionTimer
  LDX.b MagicCalculationWork.target_offset
  LDX.b MagicCalculationWork.target_offset
  LDY.b MagicCalculationWork.caster_offset
  LDA.w Characters[0].secondary_status_flags & $FFFF,x
  ORA.b #MAGIC_PARTIAL_CONDITION_UPDATE_BIT
  STA.w Characters[0].secondary_status_flags & $FFFF,x
  RTS

; Divide byte magic work cast_level by the caster's byte target count using the hardware divider,
; then replace cast_level with the low quotient byte. Used by saber and recovery effects. Requires
; byte A, word indexes and caster Y; no zero-count guard is supplied.
Magic_DivideCastLevelByTargetCount:
  LDA.b #$00
  STA.l WRDIVH
  LDA.b MagicCalculationWork.cast_level
  STA.l WRDIVL
  LDA.w Characters[0].number_of_targets_for_spell & $FFFF,y
  STA.l WRDIVB
  NOP
  NOP
  NOP
  NOP
  NOP
  NOP
  NOP
  NOP
  LDA.l RDDIVL
  STA.b MagicCalculationWork.cast_level
  RTS

; Near effect handler shared by elemental damage spells. Restore target X, select element factor,
; compute attack/defense and queue net HP damage.
MagicEffect_QueueElementalDamage:
  LDX.b MagicCalculationWork.target_offset
  JSR.w (Magic_SelectElementResistanceFactor & $FFFF)
  JSR.w (Magic_ComputeAttackAndDefenseWork & $FFFF)
  JSR.w (Magic_SubtractDefenseAndQueueDamage & $FFFF)
  RTS

; Restore target X, select its element factor and compute magic attack/defense work before applying
; the spell-record condition word. This path applies status without calling the ordinary
; net-HP-damage accumulator.
MagicEffect_ComputeStrengthAndApplyStatus:
  LDX.b MagicCalculationWork.target_offset
  JSR.w (Magic_SelectElementResistanceFactor & $FFFF)
  JSR.w (Magic_ComputeAttackAndDefenseWork & $FFFF)
  JSR.w (Magic_CommitSpellRecordStatusWord & $FFFF)
  RTS

MagicEffect_SelectSaberElement01:
  LDA.b #$01
  PHA
  BRA MagicEffect_ApplySaberEnchantment

; Near Ice Saber handler: push water/ice weapon-element bit $04, then branch to the shared saber
; enchantment consumer.
MagicEffect_SelectIceSaberElement:
  LDA.b #MAGIC_WEAPON_ELEMENT_ICE
  PHA
  BRA MagicEffect_ApplySaberEnchantment

; Spell-effect table index 15 pushes the fire-element mask and joins the common saber-enchantment
; routine. The shared path recalculates derived stats, ORs the selected element and record status,
; installs the target-count-scaled uses/level and clears the girl Mana Magic timer. Its existing
; shared factor and target-count contracts still apply.
MagicEffect_ApplyFlameSaber:
  LDA.b #MAGIC_FIRE_ELEMENT_BIT
  PHA
  BRA MagicEffect_ApplySaberEnchantment

MagicEffect_SelectSaberElement02:
  LDA.b #$02
  PHA
  BRA MagicEffect_ApplySaberEnchantment

; Light Saber handler $27 pushes one byte containing element mask $20. The shared saber tail
; consumes that byte before rebuilding the target's weapon properties.
MagicEffect_ApplyLightSaber:
  LDA.b #$20
  PHA
  BRA MagicEffect_ApplySaberEnchantment

; The $40 variant falls through into the shared saber consumer after pushing its element bit.
MagicEffect_SelectSaberElement40:
  LDA.b #$40
  PHA

; Shared saber tail consumes an element byte on the stack. Recalculate derived stats after clearing
; uses, compute strength, OR element/status from the spell record, divide level by target count, and
; store four uses per resulting level+1.
MagicEffect_ApplySaberEnchantment:
  LDX.b MagicCalculationWork.target_offset
  STZ.w Characters[0].enhanced_weapon_uses_left & $FFFF,x
  PHY
  PHX
  JSL.l Actor_RecalculateDerivedStats
  PLX
  PLY
  LDA.b #MAGIC_SABER_HALF_UNIT_FACTOR
  STA.b MagicCalculationWork.half_unit_factor
  JSR.w (Magic_ComputeAttackAndDefenseWork & $FFFF)
  PLA
  ORA.w Characters[0].weapon_element & $FFFF,x
  STA.w Characters[0].weapon_element & $FFFF,x
  REP #$20
  STZ.w RAM_GIRL_MANA_MAGIC_TIMER & $FFFF
  LDY.w #MAGIC_WEAPON_STATUS_DISPLACEMENT
  LDA [MagicCalculationWork.spell_base],y
  LDY.b RAM_ENEMY_INIT_SLOT_OFFSET_WORK & $FF
  ORA.w Characters[0].weapon_inflicted_status & $FFFF,x
  STA.w Characters[0].weapon_inflicted_status & $FFFF,x
  SEP #$20
  JSR.w (Magic_DivideCastLevelByTargetCount & $FFFF)
  LDA.b MagicCalculationWork.cast_level
  INC
  ASL
  ASL
  STA.w Characters[0].enhanced_weapon_uses_left & $FFFF,x
  LDA.w Characters[0].weapon_enhancement_and_moon_energy & $FFFF,x
  AND.b #MAGIC_ENCHANTMENT_HIGH_NIBBLE_MASK
  ORA.b MagicCalculationWork.cast_level
  STA.w Characters[0].weapon_enhancement_and_moon_energy & $FFFF,x
  RTS

; Reload target displacement D+85, set half-unit factor four and compute attack/defense work.
; Replace enhancement bits 2..5 with hit-up and evade-up pattern 14, preserving C3; assign the
; quarter-strength byte D+9C to both evade and hit timers. Requires byte A and word target
; displacement. Effect pointer four and USA spell name SPEED UP identify the handler.
MagicEffect_ApplySpeedUp:
  LDX.b MagicCalculationWork.target_offset
  LDA.b #MAGIC_SPEED_UP_HALF_UNIT_FACTOR
  STA.b MagicCalculationWork.half_unit_factor
  JSR.w (Magic_ComputeAttackAndDefenseWork & $FFFF)
  LDA.w Characters[0].stat_enhancements & $FFFF,x
  AND.b #MAGIC_SPEED_UP_ENHANCEMENT_KEEP_MASK
  ORA.b #MAGIC_SPEED_UP_ENHANCEMENT_BITS
  STA.w Characters[0].stat_enhancements & $FFFF,x
  LDA.b MagicStrengthResultWork.quarter_strength
  STA.w Characters[0].evade_rate_timer & $FFFF,x
  STA.w Characters[0].hit_rate_timer & $FFFF,x
  RTS

; Spell-effect table index 5 computes the standard work with half-unit factor 4, replaces only the
; two defense-direction enhancement bits with DefenseUp, and copies quarter-strength byte 9C hex
; into defense_timer. The flag requests later defense recalculation; this handler does not directly
; add to the defense word.
MagicEffect_ApplyDefender:
  LDX.b MagicCalculationWork.target_offset
  LDA.b #MAGIC_DEFENDER_HALF_UNIT_FACTOR
  STA.b MagicCalculationWork.half_unit_factor
  JSR.w (Magic_ComputeAttackAndDefenseWork & $FFFF)
  LDA.w Characters[0].stat_enhancements & $FFFF,x
  AND.b #MAGIC_DEFENSE_ENHANCEMENT_KEEP_MASK
  ORA.b #COMBAT_DEFENSE_UP_BIT
  STA.w Characters[0].stat_enhancements & $FFFF,x
  LDA.b MagicStrengthResultWork.quarter_strength
  STA.w Characters[0].defense_timer & $FFFF,x
  RTS

; Near Acid Storm handler: compute/queue elemental damage, replace defense enhancement bits 0..1
; with down bit $02, and install quarter-strength byte as defense_timer.
MagicEffect_QueueAcidStormDamageAndDefenseDown:
  LDX.b MagicCalculationWork.target_offset
  JSR.w (Magic_SelectElementResistanceFactor & $FFFF)
  JSR.w (Magic_ComputeAttackAndDefenseWork & $FFFF)
  JSR.w (Magic_SubtractDefenseAndQueueDamage & $FFFF)
  LDA.w Characters[0].stat_enhancements & $FFFF,x
  AND.b #MAGIC_DEFENSE_ENHANCEMENT_KEEP_MASK
  ORA.b #COMBAT_DEFENSE_DOWN_BIT
  STA.w Characters[0].stat_enhancements & $FFFF,x
  LDA.b MagicStrengthResultWork.quarter_strength
  STA.w Characters[0].defense_timer & $FFFF,x
  RTS

; Set caster delay 20, then compute elemental attack and defense work. For target monster-class bit
; 20, recompute defense using the caster and reverse damage/recovery recipients. The shared word
; tail floors negative or zero net drain to one, then caps it by the damage recipient current HP, so
; zero HP yields zero drain. Assign recipient pending damage and add to the other actor pending
; recovery with word wrapping. No HP changes occur here.
MagicEffect_QueueEnergyAbsorb:
  LDX.b MagicCalculationWork.target_offset
  LDA.b #MAGIC_DRAIN_SETUP_DELAY
  STA.w (Characters + MagicTargetDelayState.setup_delay) & $FFFF,y
  JSR.w (Magic_SelectElementResistanceFactor & $FFFF)
  JSR.w (Magic_ComputeAttackAndDefenseWork & $FFFF)
  LDA.w Characters[0].monster_type & $FFFF,x
  BIT.b #$20
  REP #$20
  BEQ MagicDrain_ComputeNormalNetDrain

; For the monster-class-20 branch, select byte A and load the caster displacement from D+83 before
; calling the defense helper. Restore word A, select caster as damage recipient X and original
; target as recovery recipient Y, then join the normal net-drain tail.
MagicDrain_PrepareReversedRecipients:
  SEP #$20
  LDX.b MagicCalculationWork.caster_offset

; Call the defense helper with the caster displacement in X on the reversed Energy Absorb route.
MagicDrain_CallDefenseForReversedRecipients:
  JSR.w (Magic_ComputeDefenseWork & $FFFF)
  REP #$20
  LDX.b MagicCalculationWork.caster_offset
  LDY.b MagicCalculationWork.target_offset

; Internal normal drain path after the monster-class test: subtract defense, floor negative/zero net
; to one, then cap by current target HP.
MagicDrain_ComputeNormalNetDrain:
  LDA.b MagicCalculationWork.attack
  SEC
  SBC.b MagicCalculationWork.defense
  BPL MagicDrain_AddNonnegativeNetToPendingDamage

; Replace a negative signed-word attack-minus-defense result with one, then join the nonzero
; net-drain path. The later current-HP cap can still reduce this to zero.
MagicDrain_FloorNegativeNetToOne:
  LDA.w #$0001
MagicDrain_AddNonnegativeNetToPendingDamage:
  BNE MagicDrain_CapByRecipientCurrentHp

; Replace a zero net-drain result with word one before comparing against damage-recipient current
; HP. This is an internal clamp block; the later cap may produce zero.
MagicDrain_FloorZeroNetToOne:
  LDA.w #$0001

; Internal drain bound compares computed amount with target current_hp; equality/overflow takes the
; HP value before assigning pending damage.
MagicDrain_CapByRecipientCurrentHp:
  CMP.w Characters[0].current_hp & $FFFF,x
  BCC MagicDrain_QueueDamageAndCasterRecovery

; Use the damage recipient current HP word when computed drain is equal to or exceeds it. Join the
; pending-damage assignment and opposite-recipient recovery accumulation; no live HP is written by
; this tail.
MagicDrain_UseRecipientCurrentHp:
  LDA.w Characters[0].current_hp & $FFFF,x

; Internal shared normal-drain commit. Preserve bounded drain in word scratch, assign target pending
; damage, and add the same word to caster pending recovery with native wrapping.
MagicDrain_QueueDamageAndCasterRecovery:
  STA.b RAM_SHARED_WORK_03A4 & $FF
  STA.w Characters[0].pending_hp_damage & $FFFF,x
  LDA.b RAM_SHARED_WORK_03A4 & $FF
  CLC
  ADC.w Characters[0].pending_hp_recovery & $FFFF,y
  STA.w Characters[0].pending_hp_recovery & $FFFF,y
  SEP #$20
  RTS

MagicEffect_ApplyRemedyAndRefreshControls:
  LDX.b MagicCalculationWork.target_offset
  LDA.b #$04
  STA.b MagicCalculationWork.half_unit_factor
  JSR.w (Magic_ComputeAttackAndDefenseWork & $FFFF)
  JSR.w (Magic_DivideCastLevelByTargetCount & $FFFF)
  JSR.w (Magic_RecoverConditions & $FFFF)
  JSL.l Controls_RefreshConfusionMappingLong
  RTS

; Restore target X from D+85, set the half-unit strength factor D+8F to 04 and call
; Magic_ComputeAttackAndDefenseWork. Under M16 add its result D+89 to target.pending_hp_recovery,
; preserving native word wrapping, then return M8. Prepared spell/caster work and positive target
; count are caller invariants. This schedules recovery; it neither applies current HP immediately
; nor clamps that accumulated pending word here.
MagicEffect_QueueComputedHpRecovery:
  LDX.b MagicCalculationWork.target_offset
  LDA.b #MAGIC_RECOVERY_HALF_UNIT_FACTOR
  STA.b MagicCalculationWork.half_unit_factor
  JSR.w (Magic_ComputeAttackAndDefenseWork & $FFFF)
  REP #$20
  LDA.w Characters[0].pending_hp_recovery & $FFFF,x
  CLC
  ADC.b MagicCalculationWork.attack
  STA.w Characters[0].pending_hp_recovery & $FFFF,x
  SEP #$20
  RTS

; Reload target displacement, select elemental resistance, compute magic work and queue damage after
; defense subtraction. Replace the attack-enhancement pair with attack-down bit 80 while preserving
; low six enhancement bits, then store the quarter-strength byte D+9C to the attack timer. Requires
; byte A and word target displacement. Effect pointer 10 hex and USA spell name FIRE BOUQUET
; identify this handler.
MagicEffect_ApplyFireBouquet:
  LDX.b MagicCalculationWork.target_offset
  JSR.w (Magic_SelectElementResistanceFactor & $FFFF)
  JSR.w (Magic_ComputeAttackAndDefenseWork & $FFFF)
  JSR.w (Magic_SubtractDefenseAndQueueDamage & $FFFF)
  LDA.w Characters[0].stat_enhancements & $FFFF,x
  AND.b #MAGIC_ATTACK_ENHANCEMENT_KEEP_MASK
  ORA.b #COMBAT_ATTACK_ENHANCEMENT_REDUCE_BIT
  STA.w Characters[0].stat_enhancements & $FFFF,x
  LDA.b MagicStrengthResultWork.quarter_strength
  STA.w Characters[0].attack_timer & $FFFF,x
  RTS

; Spell-effect table index 17 selects the elemental resistance factor, computes attack/defense work,
; queues defense-adjusted damage, then commits the spell-record status word. Damage precedes status
; commit; the handler does not itself apply pending damage to current HP.
MagicEffect_ApplyBlazeWall:
  LDX.b MagicCalculationWork.target_offset
  JSR.w (Magic_SelectElementResistanceFactor & $FFFF)
  JSR.w (Magic_ComputeAttackAndDefenseWork & $FFFF)
  JSR.w (Magic_SubtractDefenseAndQueueDamage & $FFFF)
  JSR.w (Magic_CommitSpellRecordStatusWord & $FFFF)
  RTS

; These spell IDs apply the stored status word without queuing HP damage.
MagicEffect_CommitSpellStatusWithoutDamage:
  LDX.b MagicCalculationWork.target_offset
  JSR.w (Magic_SelectElementResistanceFactor & $FFFF)
  JSR.w (Magic_ComputeAttackAndDefenseWork & $FFFF)
  JSR.w (Magic_CommitSpellRecordStatusWord & $FFFF)
  RTS

; Read the chest's unsigned original enemy ID to select a five-byte drop record.
; The trap's low nibble is the minimum cast level for Analyzer to disarm it.
MagicEffect_ApplyAnalyzer:
  LDX.b MagicCalculationWork.target_offset
  LDA.w Characters[0].type & $FFFF,x
  CMP.b #ACTOR_TYPE_TREASURE_CHEST
  BEQ Analyzer_TestChestTrapLevel
  JSL.l Analyzer_QueueMonsterStats
  RTS

Analyzer_TestChestTrapLevel:
  LDA.w (((Characters + $1C8) + ChestContents.original_enemy_type) & $FFFF),x
  STA.l WRMPYA
  LDA.b #sizeof(EnemyDrop)
  STA.l WRMPYB
  NOP
  NOP
  NOP
  REP #$20
  LDA.l RDMPYL
  TAX
  SEP #$20
  LDA.l EnemyDropTable[0].trap_parameters,x
  AND.b #$0F
  CMP.b MagicCalculationWork.cast_level
  BEQ Analyzer_DisarmChestTrap
  BCS Analyzer_Return

Analyzer_DisarmChestTrap:
  LDX.b MagicCalculationWork.target_offset
  LDA.b #$FF
  STA.w (((Characters + $181) + ChestState.trap_disarmed) & $FFFF),x

Analyzer_Return:
  RTS

; Convert nonnegative spell strength minus magic defense to MP by dividing by ten, with a
; minimum requested transfer of one MP. Cap the amount by the donor's current MP and queue
; matching MP damage and recovery. Target monster-type bit 6 reverses the transfer.
MagicEffect_ApplyMagicAbsorb:
  LDX.b MagicCalculationWork.target_offset
  LDA.b #MAGIC_DRAIN_SETUP_DELAY
  STA.w (Characters + MagicTargetDelayState.setup_delay) & $FFFF,y
  JSR.w (Magic_SelectElementResistanceFactor & $FFFF)
  JSR.w (Magic_ComputeAttackAndDefenseWork & $FFFF)
  REP #$20
  LDA.b MagicStrengthResultWork.strength
  SEC
  SBC.b MagicCalculationWork.defense
  BPL MagicAbsorb_StoreNonnegativeStrengthNumerator

; The signed strength-minus-defense comparison has already selected a negative result. Replace that
; word with zero before writing the unsigned hardware divider numerator.
MagicAbsorb_ClampNegativeStrengthToZero:
  LDA.w #$0000
MagicAbsorb_StoreNonnegativeStrengthNumerator:
  STA.l WRDIVL
  SEP #$20
  LDA.b #MAGIC_ABSORB_STRENGTH_DIVISOR
  STA.l WRDIVB
  NOP
  NOP
  NOP
  NOP
  LDA.w Characters[0].monster_type & $FFFF,x
  BIT.b #$40
  BNE MagicAbsorb_BeginReversedRecipientTransfer
  LDA.l RDDIVL
  BNE MagicAbsorb_CompareRequestedTransferWithDonorMp

; A zero quotient requests one MP. The common donor comparison caps this request before posting the
; amount to both actors' pending MP fields.
MagicAbsorb_SetMinimumTransfer:
  LDA.b #$01
MagicAbsorb_CompareRequestedTransferWithDonorMp:
  CMP.w Characters[0].current_mp & $FFFF,x
  BCC MagicAbsorb_StoreMinimumTransferAmount
  LDA.w Characters[0].current_mp & $FFFF,x
MagicAbsorb_StoreMinimumTransferAmount:
  STA.b RAM_SHARED_WORK_03A4 & $FF
  LDA.w Characters[0].pending_mp_damage & $FFFF,x
  CLC
  ADC.b RAM_SHARED_WORK_03A4 & $FF
  STA.w Characters[0].pending_mp_damage & $FFFF,x
  LDA.w Characters[0].pending_mp_recovery & $FFFF,y
  CLC
  ADC.b RAM_SHARED_WORK_03A4 & $FF
  STA.w Characters[0].pending_mp_recovery & $FFFF,y
  RTS

MagicAbsorb_BeginReversedRecipientTransfer:
  LDA.l RDDIVL
  BNE MagicAbsorb_ClampTransferToDonorMp
  LDA.b #$01
MagicAbsorb_ClampTransferToDonorMp:
  CMP.w Characters[0].current_mp & $FFFF,y
  BCC MagicAbsorb_UseDonorMpAsTransferCap
  LDA.w Characters[0].current_mp & $FFFF,y
MagicAbsorb_UseDonorMpAsTransferCap:
  STA.b MagicAbsorbTransferWork.transfer_amount
  LDA.w Characters[0].pending_mp_damage & $FFFF,y
  CLC
  ADC.b MagicAbsorbTransferWork.transfer_amount
  STA.w Characters[0].pending_mp_damage & $FFFF,y
  LDA.w Characters[0].pending_mp_recovery & $FFFF,x
  CLC
  ADC.b MagicAbsorbTransferWork.transfer_amount
  STA.w Characters[0].pending_mp_recovery & $FFFF,x
  RTS

MagicEffect_ApplyPackedEnhancement48:
  LDX.b MagicCalculationWork.target_offset
  LDA.b #$04
  STA.b MagicCalculationWork.half_unit_factor
  JSR.w (Magic_ComputeAttackAndDefenseWork & $FFFF)
  LDA.w Characters[0].stat_enhancements & $FFFF,x
  AND.b #$33
  ORA.b #$48
  STA.w Characters[0].stat_enhancements & $FFFF,x
  LDA.b MagicStrengthResultWork.quarter_strength
  STA.w Characters[0].attack_timer & $FFFF,x
  STA.w Characters[0].evade_rate_timer & $FFFF,x
  RTS

MagicEffect_SetLevelScaledTargetHighNibble:
  LDX.b MagicCalculationWork.target_offset
  JSR.w (Magic_DivideCastLevelByTargetCount & $FFFF)
  LDA.b MagicCalculationWork.cast_level
  INC
  ASL
  ASL
  ASL
  ASL
  STA.b MagicStatReductionWork.reduction_amount
  LDA.w Characters[0].weapon_enhancement_and_moon_energy & $FFFF,x
  AND.b #$0F
  ORA.b MagicStatReductionWork.reduction_amount
  STA.w Characters[0].weapon_enhancement_and_moon_energy & $FFFF,x
  RTS

MagicEffect_StartGirlManaMagicTimer:
  LDX.b MagicCalculationWork.target_offset
  LDA.w Characters[0].weapon_type & $FFFF
  CMP.b #$01
  BEQ MagicEffect_SetGirlManaMagicTimer
  RTS

MagicEffect_SetGirlManaMagicTimer:
  STZ.w Characters[0].enhanced_weapon_uses_left & $FFFF
  LDA.b #$04
  STA.b MagicCalculationWork.half_unit_factor
  JSR.w (Magic_ComputeAttackAndDefenseWork & $FFFF)
  LDA.b MagicStrengthResultWork.quarter_strength
  STA.w RAM_GIRL_MANA_MAGIC_TIMER & $FFFF
  RTS

; Apply Revivifier only to targets whose character flags include boss or player. Requires byte A,
; word actor displacements and prepared magic work. Compute ordinary magic strength with half-unit
; factor four, divide the effective cast level by caster target count and apply shared condition
; recovery. Clear death, queue strength divided by byte-wrapped (9 minus effective level), make zero
; current HP one and clear pending HP damage. The hardware divider defines zero-divisor behavior;
; this handler supplies no guard. Later HP consumers apply and clamp the queued recovery. Finish
; with byte A.
MagicEffect_ApplyRevivifier:
  LDX.b MagicCalculationWork.target_offset
  LDA.w Characters[0].character_flags & $FFFF,x
  BIT.b #REVIVIFIER_TARGET_CLASS_MASK
  BEQ Revivifier_ReturnForUnsupportedTargetClass
  LDA.b #$04
  STA.b MagicCalculationWork.half_unit_factor
  JSR.w (Magic_ComputeAttackAndDefenseWork & $FFFF)
  JSR.w (Magic_DivideCastLevelByTargetCount & $FFFF)
  JSR.w (Magic_RecoverConditions & $FFFF)
  LDA.w (Characters[0].status + $1) & $FFFF,x
  AND.b #STATUS_HIGH_DEATH_CLEAR_MASK
  STA.w (Characters[0].status + $1) & $FFFF,x
  REP #$20
  LDA.b MagicCalculationWork.attack
  STA.l WRDIVL
  SEP #$20
  LDA.b #REVIVIFIER_DIVISOR_LEVEL_BIAS
  SEC
  SBC.b MagicCalculationWork.cast_level
  STA.l WRDIVB
  NOP
  NOP
  NOP
  NOP
  NOP
  NOP
  NOP
  REP #$20
  LDA.l RDDIVL
  STA.w Characters[0].pending_hp_recovery & $FFFF,x
  LDA.w Characters[0].current_hp & $FFFF,x
  BNE Revivifier_ClearPendingDamageAfterHpCheck
  INC.w Characters[0].current_hp & $FFFF,x
Revivifier_ClearPendingDamageAfterHpCheck:
  STZ.w Characters[0].pending_hp_damage & $FFFF,x
  SEP #$20
Revivifier_ReturnForUnsupportedTargetClass:
  RTS

MagicEffect_GrantReflectUses:
  LDX.b MagicCalculationWork.target_offset
  JSR.w (Magic_DivideCastLevelByTargetCount & $FFFF)
  LDA.w Characters[0].secondary_status_flags & $FFFF,x
  ORA.b #$40
  STA.w Characters[0].secondary_status_flags & $FFFF,x
  LDA.b MagicCalculationWork.cast_level
  INC
  INC
  STA.w Characters[0].reflect_uses & $FFFF,x
  RTS

MagicEffect_StartSpriteManaMagicTimer:
  LDX.b MagicCalculationWork.target_offset
  LDA.w Characters[0].weapon_type & $FFFF
  CMP.b #$01
  BEQ MagicEffect_SetSpriteManaMagicTimer
  RTS

MagicEffect_SetSpriteManaMagicTimer:
  STZ.w Characters[0].enhanced_weapon_uses_left & $FFFF
  LDA.b #$04
  STA.b MagicCalculationWork.half_unit_factor
  JSR.w (Magic_ComputeAttackAndDefenseWork & $FFFF)
  LDA.b MagicStrengthResultWork.quarter_strength
  STA.w RAM_SPRITE_MANA_MAGIC_TIMER & $FFFF
  RTS

MagicEffect_QueueLevelScaledHpFractionDamage:
  LDX.b MagicCalculationWork.target_offset
  JSR.w (Magic_DivideCastLevelByTargetCount & $FFFF)
  JSR.w (Magic_ComputeAttackAndDefenseWork & $FFFF)
  REP #$20
  LDA.w Characters[0].current_hp & $FFFF,x
  CLC
  ADC.w Characters[0].max_hp & $FFFF,x
  LSR
  STA.l WRDIVL
  SEP #$20
  LDA.b #$0A
  SEC
  SBC.b MagicCalculationWork.cast_level
  STA.l WRDIVB
  NOP
  NOP
  NOP
  NOP
  NOP
  NOP
  NOP
  REP #$20
  LDA.l RDDIVL
  STA.b MagicDamageFractionWork.quotient
  LDA.w Characters[0].character_flags & $FFFF,x
  BIT.w #$0040
  PHP
  LDA.b MagicDamageFractionWork.quotient
  PLP
  BEQ MagicDamage_QueueComputedDamageWithoutMinimum

; The actor flag overrides the computed damage before adding pending damage.
MagicDamage_ForceOneBeforePendingSum:
  LDA.w #$0001
MagicDamage_QueueComputedDamageWithoutMinimum:
  CLC
  ADC.w Characters[0].pending_hp_damage & $FFFF,x
  STA.w Characters[0].pending_hp_damage & $FFFF,x
  SEP #$20
  RTS

; Level eight clears timed boosts; lower levels reduce the target stat bytes with a floor of one.
MagicEffect_ApplyLevelScaledStatReduction:
  LDX.b MagicCalculationWork.target_offset
  STZ.w Characters[0].attack_level & $FFFF,x
  JSR.w (Magic_SelectElementResistanceFactor & $FFFF)
  JSR.w (Magic_ComputeAttackAndDefenseWork & $FFFF)
  LDA.w Characters[0].update_flags & $FFFF,x
  ORA.b #$04
  STA.w Characters[0].update_flags & $FFFF,x
  LDA.b MagicCalculationWork.cast_level
  CMP.b #$08
  BNE MagicReduction_TestFullLevelAndTargetCount
MagicReduction_ClearTimedBoostsAtFullLevel:
  LDA.b #$01
  STA.w Characters[0].attack_timer & $FFFF,x
  STA.w Characters[0].hit_rate_timer & $FFFF,x
  STA.w Characters[0].evade_rate_timer & $FFFF,x
  STA.w Characters[0].defense_timer & $FFFF,x
  STZ.w Characters[0].enhanced_weapon_uses_left & $FFFF,x
  STZ.w Characters[0].reflect_uses & $FFFF,x
  JMP.w (MagicReduction_ReconcileRemainingEffectStatus & $FFFF)

MagicReduction_TestFullLevelAndTargetCount:
  CMP.b #$04
  BCC MagicReduction_BeginPartialStatReduction
  LDA.w Characters[0].number_of_targets_for_spell & $FFFF,y
  CMP.b #$01
  BNE MagicReduction_BeginPartialStatReduction
  BRA MagicReduction_ClearTimedBoostsAtFullLevel

MagicReduction_BeginPartialStatReduction:
  REP #$20
  LDA.w Characters[0].magic_defense & $FFFF,x
  LSR
  STA.b MagicStatReductionWork.reduction_amount
  LDA.b MagicCalculationWork.base_strength
  LSR
  LSR
  SEC
  SBC.b MagicStatReductionWork.reduction_amount
  BCS MagicReduction_ContinueWithNonnegativeAmount
  LDA.w #$0000
MagicReduction_ContinueWithNonnegativeAmount:
  SEP #$20
  STA.b MagicStatReductionWork.reduction_amount
  LDA.w Characters[0].attack_timer & $FFFF,x
  SEC
  SBC.b MagicStatReductionWork.reduction_amount
  BCS MagicReduction_TestReducedAttackTimer
  LDA.b #$00
MagicReduction_TestReducedAttackTimer:
  BNE MagicReduction_StoreReducedAttackTimer
  LDA.b #$01
MagicReduction_StoreReducedAttackTimer:
  STA.w Characters[0].attack_timer & $FFFF,x
  LDA.w Characters[0].hit_rate_timer & $FFFF,x
  SEC
  SBC.b MagicStatReductionWork.reduction_amount
  BCS MagicReduction_TestReducedHitRateTimer
  LDA.b #$00
MagicReduction_TestReducedHitRateTimer:
  BNE MagicReduction_StoreReducedHitRateTimer
  LDA.b #$01
MagicReduction_StoreReducedHitRateTimer:
  STA.w Characters[0].hit_rate_timer & $FFFF,x
  LDA.w Characters[0].evade_rate_timer & $FFFF,x
  SEC
  SBC.b MagicStatReductionWork.reduction_amount
  BCS MagicReduction_TestReducedEvadeRateTimer
  LDA.b #$00
MagicReduction_TestReducedEvadeRateTimer:
  BNE MagicReduction_StoreReducedEvadeRateTimer
  LDA.b #$01
MagicReduction_StoreReducedEvadeRateTimer:
  STA.w Characters[0].evade_rate_timer & $FFFF,x
  LDA.w Characters[0].defense_timer & $FFFF,x
  SEC
  SBC.b MagicStatReductionWork.reduction_amount
  BCS MagicReduction_TestReducedDefenseTimer
  LDA.b #$00
MagicReduction_TestReducedDefenseTimer:
  BNE MagicReduction_StoreReducedDefenseTimer
  LDA.b #$01
MagicReduction_StoreReducedDefenseTimer:
  STA.w Characters[0].defense_timer & $FFFF,x
  LDX.b MagicCalculationWork.target_offset
  LDA.b MagicCalculationWork.cast_level
  INC
  ASL
  ASL
  STA.b MagicStatReductionWork.reduction_amount
  LDA.w Characters[0].enhanced_weapon_uses_left & $FFFF,x
  SEC
  SBC.b MagicStatReductionWork.reduction_amount
  BPL MagicReduction_StoreRemainingWeaponUses
  LDA.b #$00
MagicReduction_StoreRemainingWeaponUses:
  STA.w Characters[0].enhanced_weapon_uses_left & $FFFF,x
  LDA.b MagicCalculationWork.cast_level
  INC
  INC
  STA.b MagicStatReductionWork.reduction_amount
  LDA.w Characters[0].reflect_uses & $FFFF,x
  SEC
  SBC.b MagicStatReductionWork.reduction_amount
  BPL MagicReduction_StoreRemainingReflectUses
  LDA.b #$00
MagicReduction_StoreRemainingReflectUses:
  STA.w Characters[0].reflect_uses & $FFFF,x
MagicReduction_ReconcileRemainingEffectStatus:
  LDA.w Characters[0].reflect_uses & $FFFF,x
  BNE MagicReduction_PreserveReflectFlagWhileUsesRemain
  LDA.w Characters[0].secondary_status_flags & $FFFF,x
  AND.b #$BF
  STA.w Characters[0].secondary_status_flags & $FFFF,x
MagicReduction_PreserveReflectFlagWhileUsesRemain:
  LDA.w Characters[0].enhanced_weapon_uses_left & $FFFF,x
  BNE MagicReduction_CheckWallAfterRemainingWeaponUses
  LDA.w Characters[0].update_flags & $FFFF,x
  ORA.b #$04
  STA.w Characters[0].update_flags & $FFFF,x
  JSL.l Actor_RecalculateDerivedStats
MagicReduction_CheckWallAfterRemainingWeaponUses:
  LDA.w Characters[0].secondary_status_flags & $FFFF,x
  BIT.b #$40
  BEQ MagicWall_ReturnWhenEffectWasCleared

; Wall is still set after the effect update. Report that it cannot be undone.
MagicWall_QueueCannotUndoMessage:
  JSL.l Message_QueueCannotUndoWall
MagicWall_ReturnWhenEffectWasCleared:
  RTS

; Initialize shield energy and shield defense from the normal magic work and target defense.
; Use a half-unit factor of four. Store a word for energy and the low hardware quotient byte
; for defense. The hardware divider defines the zero-target-count behavior.
MagicEffect_ApplyLucidBarrier:
  LDX.b MagicCalculationWork.target_offset
  LDA.b #$04
  STA.b MagicCalculationWork.half_unit_factor
  JSR.w (Magic_ComputeAttackAndDefenseWork & $FFFF)
  LDA.w Characters[0].secondary_status_flags & $FFFF,x
  ORA.b #MAGIC_LUCID_BARRIER_ACTIVE_BIT
  STA.w Characters[0].secondary_status_flags & $FFFF,x
  REP #$20
  LDA.w Characters[0].defense & $FFFF,x
  LSR
  STA.l WRDIVL
  SEP #$20
  LDA.w Characters[0].number_of_targets_for_spell & $FFFF,y
  STA.l WRDIVB
  REP #$20
  LDA.w Characters[0].max_hp & $FFFF,x
  CMP.b MagicCalculationWork.attack
  BCS LucidBarrier_StoreComputedShieldEnergy
  STA.b MagicCalculationWork.attack
LucidBarrier_StoreComputedShieldEnergy:
  LDA.b MagicCalculationWork.attack
  STA.w Characters[0].shield_energy & $FFFF,x
  SEP #$20
  LDA.l RDDIVL
  STA.w Characters[0].shield_defense & $FFFF,x
  RTS

; Prepare the spell work, then draw an inclusive outcome from zero through eight. Preserve the
; selected byte while the message helper runs. The message and effect tables use the same outcome
; index.
MagicEffect_SelectLunarMagicOutcome:
  LDX.b MagicCalculationWork.target_offset
  JSR.w (Magic_SelectElementResistanceFactor & $FFFF)
  JSR.w (Magic_ComputeAttackAndDefenseWork & $FFFF)
  LDA.b #$08
  JSL.l Random_ScaleNextByteLong
  REP #$20
  AND.w #$000F
  SEP #$20
  PHA
  JSL.l Message_QueueLunarMagicOutcome
  LDA.b #$00
  XBA
  PLA
  ASL
  TAX
  JSR ((LunarMagicOutcomeHandlers & $FFFF),x)
  RTS

dataStructs LunarMagicOutcomeHandlers: BankPointer count 9 firstindex 0
  [0] = { offset = (LunarMagic_QueueFullHealForLivingActors & $FFFF) }
  [1] = { offset = (LunarMagic_RaiseTargetCombatStats & $FFFF) }
  [2] = { offset = (LunarMagic_LowerTargetCombatStats & $FFFF) }
  [3] = { offset = (LunarMagic_ConfuseSixActorSlots & $FFFF) }
  [4] = { offset = (LunarMagic_MoogleSixActorSlots & $FFFF) }
  [5] = { offset = (LunarMagic_ApplyMiniToParty & $FFFF) }
  [6] = { offset = (LunarMagic_TransformEnemySlots & $FFFF) }
  [7] = { offset = (LunarMagic_SetSleepBitOnSixActorSlots & $FFFF) }
  [8] = { offset = (LunarMagic_HalveTargetMaximumMp & $FFFF) }
endDataStructs
LunarMagic_QueueFullHealForLivingActors:
  LDY.w #$0A00
  STY.b LunarMagicActorLoopWork.actor_offset
LunarMagic_VisitNextLivingActor:
  LDY.b LunarMagicActorLoopWork.actor_offset
  LDA.w (Characters[0].status + $1) & $FFFF,y
  BMI LunarMagic_SkipHealForDeadActor
  REP #$20
  LDA.w Characters[0].max_hp & $FFFF,y
  STA.w Characters[0].pending_hp_recovery & $FFFF,y
  SEP #$20
LunarMagic_SkipHealForDeadActor:
  DEC.b (LunarMagicActorLoopWork.actor_offset + $01)
  DEC.b (LunarMagicActorLoopWork.actor_offset + $01)
  BPL LunarMagic_VisitNextLivingActor
  RTS

LunarMagic_RaiseTargetCombatStats:
  LDX.b MagicCalculationWork.target_offset
  LDA.b MagicStrengthResultWork.quarter_strength
  STA.w Characters[0].attack_timer & $FFFF,x
  STA.w Characters[0].hit_rate_timer & $FFFF,x
  STA.w Characters[0].evade_rate_timer & $FFFF,x
  STA.w Characters[0].defense_timer & $FFFF,x
  LDA.b #$55
  STA.w Characters[0].stat_enhancements & $FFFF,x
  RTS

LunarMagic_LowerTargetCombatStats:
  LDX.b MagicCalculationWork.target_offset
  LDA.b MagicStrengthResultWork.quarter_strength
  STA.w Characters[0].attack_timer & $FFFF,x
  STA.w Characters[0].hit_rate_timer & $FFFF,x
  STA.w Characters[0].evade_rate_timer & $FFFF,x
  STA.w Characters[0].defense_timer & $FFFF,x
  LDA.b #$AA
  STA.w Characters[0].stat_enhancements & $FFFF,x
  RTS

LunarMagic_ConfuseSixActorSlots:
  LDY.w #$0A00
  STY.b LunarMagicActorLoopWork.actor_offset
LunarMagic_VisitNextConfusionActor:
  LDY.b LunarMagicActorLoopWork.actor_offset
  LDA.w Characters[0].status & $FFFF,y
  ORA.b #$80
  STA.w Characters[0].status & $FFFF,y
  DEC.b (LunarMagicActorLoopWork.actor_offset + $01)
  DEC.b (LunarMagicActorLoopWork.actor_offset + $01)
  BPL LunarMagic_VisitNextConfusionActor
  RTS

LunarMagic_MoogleSixActorSlots:
  LDY.w #$0A00
  STY.b LunarMagicActorLoopWork.actor_offset
LunarMagic_VisitNextMoogleActor:
  LDY.b LunarMagicActorLoopWork.actor_offset
  LDA.w (Characters[0].status + $1) & $FFFF,y
  ORA.b #$10
  STA.w (Characters[0].status + $1) & $FFFF,y
  DEC.b (LunarMagicActorLoopWork.actor_offset + $01)
  DEC.b (LunarMagicActorLoopWork.actor_offset + $01)
  BPL LunarMagic_VisitNextMoogleActor
  RTS

; Outcome five walks the three fixed party displacements in reverse, setting Mini in each status
; high byte while retaining the other bits.
LunarMagic_ApplyMiniToParty:
  LDY.w #$0400
  STY.b RAM_WEAPON_REFRESH_ACTOR_OFFSET & $FF
LunarMagic_ApplyMiniToNextPartyMember:
  LDY.b RAM_WEAPON_REFRESH_ACTOR_OFFSET & $FF
  LDA.w (Characters[0].status + $1) & $FFFF,y
  ORA.b #$02
  STA.w (Characters[0].status + $1) & $FFFF,y
  DEC.b (RAM_WEAPON_REFRESH_ACTOR_OFFSET + $01) & $FF
  DEC.b (RAM_WEAPON_REFRESH_ACTOR_OFFSET + $01) & $FF
  BPL LunarMagic_ApplyMiniToNextPartyMember
  RTS

LunarMagic_TransformEnemySlots:
  LDY.w #$0600
  STY.b LunarMagicActorLoopWork.actor_offset
LunarMagic_VisitNextTransformationActor:
  LDY.b LunarMagicActorLoopWork.actor_offset
  LDA.w (Characters[0].status + $1) & $FFFF,y
  ORA.b #$08
  STA.w (Characters[0].status + $1) & $FFFF,y
  INC.b (LunarMagicActorLoopWork.actor_offset + $01)
  INC.b (LunarMagicActorLoopWork.actor_offset + $01)
  LDA.b (LunarMagicActorLoopWork.actor_offset + $01)
  CMP.b #$0C
  BNE LunarMagic_VisitNextTransformationActor
  RTS

LunarMagic_SetSleepBitOnSixActorSlots:
  LDY.w #$0A00
  STY.b LunarMagicActorLoopWork.actor_offset
LunarMagic_VisitNextSleepActor:
  LDY.b LunarMagicActorLoopWork.actor_offset
  LDA.w Characters[0].status & $FFFF,y
  ORA.b #$10
  STA.w Characters[0].status & $FFFF,y
  DEC.b (LunarMagicActorLoopWork.actor_offset + $01)
  DEC.b (LunarMagicActorLoopWork.actor_offset + $01)
  BPL LunarMagic_VisitNextSleepActor
  RTS

LunarMagic_HalveTargetMaximumMp:
  LDY.b MagicCalculationWork.caster_offset
  LDA.w Characters[0].max_mp & $FFFF,y
  LSR
  STA.w Characters[0].max_mp & $FFFF,y
  RTS

; Padding before metatile set $1E.
  fillWith($FF, $0010)

; Destroyed forest metatile set $1E expands to 384 four-word metatiles.
dataStruct IntroMetatiles1e, {
  encoded = [$F0, $35, $F0, $3C, $5A, $AF, $CE, $36, $F0, $FF, $38, $94, $F7, $8D, $BF, $16, $AD,
    $F7, $89, $4F, $78, $EA, $F1, $6B, $BF, $04, $10, $71, $BF, $04, $F0, $F0, $D5, $7F, $05, $00,
    $F0, $D6, $7D, $C5, $C3, $DD, $C5, $C3, $DD, $C5, $C3, $DD, $C7, $C1, $3C, $7C, $35, $BB, $C1,
    $40, $6F, $38, $DB, $C3, $FC, $E2, $53, $C3, $78, $1C, $3D, $F3, $93, $87, $DE, $25, $7A, $42,
    $F7, $8D, $BF, $05, $00, $F7, $89, $4F, $78, $EA, $F7, $93, $5B, $07, $BA, $77, $B1, $07, $73,
    $70, $57, $C1, $08, $9C, $3D, $F3, $8D, $CF, $38, $9B, $F1, $6A, $BF, $38, $DD, $F7, $89, $BF,
    $78, $DC, $7C, $5A, $AF, $D1, $04, $3C, $5A, $EB, $D1, $0B, $36, $5F, $0D, $70, $70, $F7, $71,
    $70, $F7, $71, $70, $F7, $71, $70, $F7, $71, $F0, $CF, $1F, $0D, $88, $7C, $E3, $7B, $CE, $25,
    $7C, $E3, $7F, $CE, $26, $37, $E7, $02, $7A, $FD, $B0, $4B, $7C, $F7, $8D, $EF, $78, $98, $F7,
    $8D, $FF, $79, $37, $B0, $7B, $CA, $76, $00, $F3, $93, $67, $05, $7C, $10, $5B, $18, $F1, $6A,
    $FF, $04, $17, $EA, $5F, $68, $7C, $5A, $BB, $C1, $05, $32, $9F, $16, $AF, $F0, $41, $5F, $44,
    $3D, $D5, $DF, $16, $AE, $F0, $D9, $07, $0F, $77, $17, $0F, $77, $17, $0F, $77, $17, $0F, $75,
    $77, $0F, $7C, $E3, $73, $CE, $26, $FC, $14, $03, $CE, $37, $7C, $E2, $71, $5E, $BF, $AC, $0E,
    $DF, $7D, $E3, $71, $F0, $50, $0F, $79, $33, $B1, $1B, $BF, $FB, $A7, $E7, $73, $70, $F7, $C1,
    $3C, $3C, $35, $43, $C1, $40, $3C, $35, $83, $71, $70, $F7, $71, $70, $F7, $71, $70, $F7, $32,
    $70, $F7, $71, $70, $F7, $71, $70, $FF, $0D, $5F, $CF, $DD, $7B, $10, $F0, $4F, $0E, $38, $70,
    $F7, $71, $70, $F7, $71, $70, $F7, $71, $70, $F7, $AA, $BB, $11, $E8, $CF, $7B, $31, $5D, $C7,
    $0D, $DB, $7A, $92, $EE, $CF, $A3, $BC, $4F, $6D, $C4, $BC, $11, $45, $C3, $DD, $C5, $C3, $DE,
    $AB, $AC, $46, $F0, $51, $07, $0F, $7A, $B2, $B1, $1B, $6F, $B1, $1B, $A3, $07, $0F, $7A, $B2,
    $B1, $1B, $6F, $B1, $1B, $C3, $78, $9C, $3E, $DC, $EC, $35, $EA, $CA, $E8, $3B, $A8, $2F, $04,
    $5B, $C8, $30, $FF, $05, $21, $F4, $47, $DB, $D1, $48, $EF, $44, $7B, $D8, $3D, $14, $87, $D1,
    $22, $BC, $16, $D3, $C5, $AA, $FC, $17, $11, $F0, $45, $57, $0F, $72, $A5, $7D, $11, $5A, $C4,
    $6F, $05, $14, $70, $57, $55, $70, $F7, $A9, $4B, $07, $BA, $3A, $70, $57, $C1, $24, $15, $F4,
    $51, $5B, $07, $BC, $37, $CB, $6F, $C4, $B7, $ED, $C7, $A8, $0E, $C0, $7B, $BF, $E8, $FB, $A9,
    $2E, $8F, $BA, $83, $F0, $48, $BF, $05, $15, $F0, $48, $CF, $05, $1B, $D5, $5C, $3D, $EA, $53,
    $D1, $22, $FD, $14, $6F, $D1, $23, $3C, $5A, $AF, $C1, $6C, $70, $F7, $C1, $15, $DC, $3F, $69,
    $C2, $5C, $0D, $EA, $EA, $DE, $71, $7F, $05, $16, $70, $57, $AB, $CB, $07, $B7, $9B, $07, $BA,
    $3A, $70, $57, $AB, $CB, $07, $B7, $9B, $07, $BE, $37, $CB, $A2, $FE, $C0, $5E, $8F, $5E, $C0,
    $EE, $8F, $7B, $92, $DC, $6F, $04, $7E, $F0, $51, $7F, $04, $5F, $C8, $3D, $14, $66, $F4, $48,
    $EB, $D1, $45, $FD, $11, $F9, $D8, $3C, $33, $40, $0F, $05, $B0, $70, $F7, $71, $70, $F7, $71,
    $70, $F7, $C1, $09, $1C, $3D, $DC, $5C, $3D, $EA, $BA, $C4, $6F, $04, $F0, $F0, $40, $EC, $D3,
    $4D, $EA, $FF, $C1, $3C, $7D, $10, $3F, $C1, $10, $F0, $E7, $0F, $77, $17, $0F, $7A, $AE, $B1,
    $1B, $C2, $36, $1C, $3D, $E1, $23, $CC, $5E, $7C, $14, $07, $CC, $5E, $EF, $04, $F0, $F3, $17,
    $CF, $05, $00, $F1, $07, $47, $0F, $7D, $49, $26, $C4, $6F, $05, $B6, $70, $F7, $71, $70, $F7,
    $71, $70, $F7, $C1, $0A, $1C, $3D, $DC, $5C, $3D, $EA, $BA, $C4, $6E, $82, $35, $07, $1B, $EA,
    $93, $C1, $10, $7A, $AB, $D9, $7C, $11, $55, $C3, $DF, $78, $97, $B0, $4B, $D1, $15, $AC, $46,
    $F1, $60, $27, $0F, $7C, $13, $C3, $CC, $1E, $BC, $14, $03, $CC, $1E, $3A, $C2, $F0, $4F, $1F,
    $72, $4B, $F0, $50, $1F, $10, $76, $70, $F7, $D4, $9A, $6D, $E3, $5F, $F0, $5B, $C7, $0F, $77,
    $17, $0F, $57, $0D, $7C, $10, $5B, $18, $F0, $50, $0F, $04, $17, $C6, $30, $FD, $69, $EA, $57,
    $68, $7C, $14, $07, $C1, $04, $B2, $AD, $5F, $1A, $EA, $3F, $56, $C6, $F6, $6F, $04, $57, $70,
    $FD, $A7, $09, $70, $37, $AB, $AB, $79, $C5, $FC, $58, $19, $C3, $DF, $0D, $83, $F3, $89, $4E,
    $B0, $FA, $7E, $EB, $FF, $C3, $61, $BD, $E2, $57, $A4, $2F, $04, $F0, $F1, $6A, $E3, $7D, $C1,
    $3C, $13, $C7, $C5, $AA, $B0, $5F, $04, $20, $70, $F7, $71, $70, $F7, $AA, $EB, $11, $BA, $32,
    $F0, $58, $A3, $3F, $F4, $58, $AF, $44, $22, $F4, $5B, $8D, $4B, $CA, $76, $00, $F0, $41, $4C,
    $A7, $C1, $40, $3C, $10, $57, $D1, $0F, $75, $77, $C1, $40, $7C, $E2, $7F, $AC, $0F, $44, $38,
    $F7, $89, $9E, $91, $BA, $C0, $E9, $EB, $C1, $0D, $B5, $CF, $05, $B2, $F0, $41, $3E, $A1, $3C,
    $5A, $B1, $DF, $5F, $38, $9F, $EB, $03, $C3, $60, $BD, $E2, $67, $A4, $6E, $B0, $3A, $7A, $F0,
    $D8, $7F, $16, $BA, $DC, $FC, $14, $03, $C5, $AE, $B7, $2C, $3C, $F0, $50, $1F, $16, $85, $70,
    $F7, $78, $70, $47, $C1, $0D, $BC, $E2, $53, $AC, $3E, $9F, $BA, $FF, $F0, $43, $BF, $78, $95,
    $E9, $0B, $C5, $AB, $1D, $F5, $F0, $4F, $07, $0F, $7C, $12, $41, $5D, $21, $C0, $DF, $03, $5F,
    $03, $D1, $0E, $3D, $1B, $AB, $D1, $09, $3D, $1B, $A3, $A0, $FF, $04, $3A, $F4, $6E, $8E, $83,
    $FA, $80, $DC, $70, $4B, $7D, $E8, $09, $7C, $0D, $7C, $00, $00, $00, $0F, $B9, $D8, $3E, $ED,
    $9A, $F0, $35, $F0, $3C, $ED, $97, $CE, $76, $00, $37, $BE, $DF, $FA, $46, $F3, $B6, $6F, $39,
    $D8, $0F, $3B, $6A, $30, $5D, $F9, $F0, $35, $F3, $CE, $DA, $7C, $E7, $63, $CE, $DB, $37, $DD,
    $DD, $C0, $DD, $F1, $F3, $9D, $2E, $D0, $7C, $ED, $89, $C0, $DF, $39, $D8, $EF, $FB, $A4, $2F,
    $BB, $66, $FB, $9D, $6E, $90, $BE, $ED, $97, $CE, $76, $3D, $ED, $9B, $EE, $74, $FA, $43, $C0,
    $BB, $7B, $F7, $B6, $5F, $39, $D8, $EB, $FB, $A4, $2F, $3B, $6A, $F3, $9D, $8F, $3B, $66, $F0,
    $35, $F0, $3C, $ED, $A7, $CE, $76, $3C, $ED, $97, $CE, $76, $09, $EB, $FB, $CE, $D9, $5C, $0D,
    $F3, $9D, $6C, $0B, $AF, $FE, $90, $7C, $ED, $9F, $C0, $D7, $FC, $ED, $AF, $C0, $D7, $FD, $ED,
    $9B, $CE, $76, $03, $C0, $D7, $FC, $ED, $93, $C0, $D7, $FC, $ED, $A3, $7C, $F3, $9D, $6F, $3B,
    $68, $F7, $9D, $7E, $90, $40, $BC, $ED, $9F, $DE, $75, $BC, $ED, $AF, $CE, $76, $3D, $ED, $97,
    $CE, $76, $3A, $FE, $F7, $B6, $6F, $39, $D8, $DF, $B0, $2E, $DF, $BA, $42, $FB, $B6, $5F, $39,
    $D3, $C1, $7B, $FE, $E9, $F7, $EE, $D9, $BC, $0D, $7C, $0F, $3B, $66, $BC, $E7, $60, $F0, $35,
    $F0, $3C, $E7, $60, $F3, $B6, $9F, $39, $D8, $DE, $BB, $41, $E9, $14, $03, $CE, $DA, $B7, $CD,
    $F7, $CE, $76, $3C, $ED, $9B, $C0, $D7, $CF, $3B, $61, $77, $EC, $14, $F3, $9D, $8F, $3B, $68,
    $70, $37, $CE, $74, $FB, $7F, $F3, $B6, $D7, $7C, $70, $37, $CE, $76, $0F, $FB, $66, $BC, $0D,
    $7C, $0F, $3B, $65, $FB, $9D, $3E, $91, $4E, $DE, $FC, $ED, $9B, $CE, $76, $0F, $03, $5F, $03,
    $98, $00, $EF, $43, $A7, $17, $B4, $CE, $9E, $37, $D7, $03, $EF, $1F, $A3, $23, $A4, $2C, $0B,
    $B4, $AE, $9D, $30, $4F, $B9, $D3, $F3, $B6, $67, $DE, $75, $BC, $ED, $AF, $C0, $D7, $C0, $F3,
    $B6, $6D, $F7, $CE, $76, $3C, $ED, $9B, $AF, $BE, $90, $BC, $E7, $57, $DE, $DA, $3C, $0D, $7C,
    $0F, $39, $D8, $F3, $B6, $6F, $39, $D8, $FF, $B6, $5F, $03, $5F, $03, $DE, $D9, $BC, $E7, $63,
    $CE, $DA, $7C, $E7, $60, $3E, $ED, $97, $CE, $74, $F0, $53, $7B, $FB, $B6, $6E, $8E, $4E, $90,
    $7B, $4E, $E9, $CB, $BC, $BE, $9E, $53, $CE, $76, $00, $F3, $B6, $6F, $39, $D8, $EB, $FB, $B7,
    $EF, $3B, $6F, $EB, $E7, $A7, $BF, $39, $D8, $0E, $BF, $BC, $ED, $AB, $AF, $EF, $39, $D5, $BC,
    $ED, $8F, $C0, $D7, $FF, $ED, $93, $C0, $D7, $F9, $80, $3A, $42, $C0, $BE, $E7, $53, $FE, $DB,
    $3A, $C2, $EF, $CB, $C0, $D7, $C0, $00, $F3, $B6, $57, $CE, $76, $0F, $03, $5F, $00, $00, $03,
    $CE, $DB, $3C, $E7, $53, $C6, $D7, $FA, $49, $DF, $7C, $E7, $63, $7E, $C0, $B7, $D0, $30, $3F,
    $3B, $6A, $3C, $E7, $53, $B4, $0F, $FB, $60, $EB, $13, $A7, $CF, $B9, $D3, $E9, $03, $EE, $D8,
    $5F, $39, $D3, $F3, $B6, $AC, $12, $C0, $BC, $0D, $7F, $84, $0E, $00, $3E, $E7, $53, $CE, $DB,
    $FA, $F9, $E9, $EF, $AC, $5E, $91, $FA, $FD, $F0, $75, $FF, $3C, $F6, $77, $C7, $04, $77, $CC,
    $23, $AF, $AB, $7E, $BC, $F2, $97, $EF, $3D, $7C, $F2, $8B, $03, $FB, $CF, $53, $CF, $29, $3A,
    $C0, $FB, $CF, $5F, $7C, $A5, $37, $DF, $03, $5F, $03, $DE, $DA, $FA, $7E, $DE, $FC, $E7, $57,
    $CE, $DA, $AC, $1B, $AF, $CF, $39, $D8, $F3, $B6, $A3, $CE, $75, $3C, $ED, $AD, $EF, $D3, $A3,
    $FF, $3F, $5F, $03, $CF, $3E, $BA, $C5, $E9, $03, $AF, $BF, $3C, $AA, $3C, $F3, $F8, $DF, $B0,
    $20, $3A, $FE, $E9, $08, $DF, $1C, $13, $03, $DF, $00, $EB, $F6, $C2, $37, $DF, $3C, $A0, $30,
    $20, $37, $E3, $AC, $03, $02, $3C, $0D, $7C, $0F, $3B, $6C, $C0, $FA, $30, $3A, $C4, $EF, $23,
    $A4, $17, $AF, $BE, $91, $FA, $FD, $E8, $CF, $80, $00, $3C, $F3, $F8, $F3, $CA, $A3, $CF, $3E,
    $1E, $D0, $2F, $3C, $AA, $3C, $F3, $FB, $CF, $2A, $BC, $F3, $F8, $ED, $FB, $A4, $20, $3B, $FE,
    $ED, $DD, $C0, $9D, $FB, $08, $DE, $DE, $FE, $EC, $12, $F3, $CA, $7D, $EF, $EF, $3D, $7C, $F2,
    $9F, $7B, $30, $43, $AF, $CC, $14, $FB, $CF, $5F, $03, $5F, $00, $00, $F3, $8D, $BC, $3F, $CE,
    $25, $3C, $37, $81, $C3, $DF, $39, $38, $7D, $E2, $57, $A4, $2F, $78, $DB, $F0, $35, $FF, $78,
    $94, $F7, $8E, $AF, $79, $35, $B0, $7B, $A7, $7B, $10, $77, $37, $05, $7C, $14, $41, $C3, $DE,
    $AC, $AC, $46, $DB, $EC, $46, $F3, $CF, $6C, $0B, $B7, $E7, $AC, $1D, $FB, $BC, $1B, $A4, $6C,
    $0B, $B7, $EE, $90, $BA, $C0, $DF, $B0, $2E, $FF, $BC, $0D, $7C, $00, $0F, $38, $DE, $F3, $89,
    $5F, $38, $DF, $F3, $89, $8D, $F9, $C0, $9E, $BF, $6C, $12, $DF, $3D, $E3, $7B, $DE, $26, $3D,
    $E3, $7F, $DE, $4D, $EC, $1E, $F0, $35, $F0, $3C, $E4, $D9, $C1, $5F, $05, $14, $70, $57, $55,
    $70, $F7, $A9, $4B, $07, $BC, $58, $19, $C3, $DD, $AD, $C3, $DD, $C5, $C3, $DF, $3C, $A0, $C2,
    $0D, $EF, $C0, $D7, $C0, $00, $F3, $8D, $CF, $38, $9B, $F0, $35, $FF, $38, $DD, $F3, $89, $C5,
    $7A, $FE, $B0, $3B, $7D, $F7, $8D, $C7, $C0, $D7, $FD, $E4, $CE, $C4, $6A, $E9, $F9, $DC, $DC,
    $3D, $F0, $51, $67, $05, $7A, $BC, $B0, $7B, $79, $B0, $7B, $CF, $28, $9D, $F5, $EB, $0A, $AE,
    $92, $3A, $F8, $C0, $FA, $45, $77, $87, $AC, $7F, $03, $5F, $00, $00, $00, $00, $00, $00, $00,
    $00, $03, $CF, $3E, $B0, $4F, $3C, $AB, $EB, $E7, $CF, $3F, $BA, $C1, $F3, $CA, $4E, $B1, $FC,
    $F3, $EB, $AC, $5F, $3C, $AB, $EB, $03, $CF, $3D, $9D, $F3, $BC, $9E, $BE, $EE, $D1, $BA, $F7,
    $ED, $03, $AC, $9E, $DE, $9E, $91, $7B, $F7, $C1, $20]
}

RoomMetatileSet1FCompressedWords:
  includeAsset("../assets/native/metatiles/set-1f-c8f7ae.bin", "uttori.data.raw")

MetatileSet20BankEndFFTarget:
  fillWith($FF, $012A)
