; Generated bank 007.

org $C70000

; Continuation of the same encoded world map. The split preserves row 357 across the bank boundary.
WorldMapRowStreamC7:
  includeAsset("../assets/images/world/flammie-overview-tile-ids.png", "som.world.rows", layout: "../assets/images/world/flight-world-rows.layout.json", output: "secondBank")

; Stored copies of the last two runs of row 496 and complete rows 497-499.
; The live directory selects their earlier copies. These records retain independent ROM storage.
dataType WorldRowRepeatToken
  .repeatCode: db
  .tile: db
endDataType

macro WorldRowRepeat(count, tile)
  assert (<count>) >= 1 && (<count>) <= 64
  emit WorldRowRepeatToken, { repeatCode = $BF + (<count>), tile = <tile> }
endmacro

dataType WorldRowLiteralToken
  .tile: db
endDataType

WorldMapStoredRow496Copy:
  %WorldRowRepeat(64, $B0)
  %WorldRowRepeat(13, $B0)

WorldMapStoredRow497Copy:
  %WorldRowRepeat(64, $B0)
  %WorldRowRepeat(64, $B0)
  %WorldRowRepeat(64, $B0)
  %WorldRowRepeat(64, $B0)
  %WorldRowRepeat(46, $B0)
  emit WorldRowLiteralToken, { tile = $45 }
  emit WorldRowLiteralToken, { tile = $10 }
  emit WorldRowLiteralToken, { tile = $3C }
  emit WorldRowLiteralToken, { tile = $12 }
  emit WorldRowLiteralToken, { tile = $43 }
  %WorldRowRepeat(64, $B0)
  %WorldRowRepeat(64, $B0)
  %WorldRowRepeat(64, $B0)
  %WorldRowRepeat(13, $B0)

WorldMapStoredRow498Copy:
  %WorldRowRepeat(64, $B0)
  %WorldRowRepeat(64, $B0)
  %WorldRowRepeat(64, $B0)
  %WorldRowRepeat(64, $B0)
  %WorldRowRepeat(46, $B0)
  emit WorldRowLiteralToken, { tile = $45 }
  emit WorldRowLiteralToken, { tile = $20 }
  emit WorldRowLiteralToken, { tile = $21 }
  emit WorldRowLiteralToken, { tile = $22 }
  emit WorldRowLiteralToken, { tile = $43 }
  %WorldRowRepeat(64, $B0)
  %WorldRowRepeat(64, $B0)
  %WorldRowRepeat(64, $B0)
  %WorldRowRepeat(13, $B0)

WorldMapStoredRow499Copy:
  %WorldRowRepeat(64, $B0)
  %WorldRowRepeat(64, $B0)
  %WorldRowRepeat(64, $B0)
  %WorldRowRepeat(64, $B0)
  %WorldRowRepeat(47, $B0)
  emit WorldRowLiteralToken, { tile = $35 }
  emit WorldRowLiteralToken, { tile = $33 }
  emit WorldRowLiteralToken, { tile = $34 }
  %WorldRowRepeat(64, $B0)
  %WorldRowRepeat(64, $B0)
  %WorldRowRepeat(64, $B0)
  %WorldRowRepeat(14, $B0)

WorldMapStorageTailFF:
  fillWith($FF, $0D7B)

; Initializes name-entry text, cursor position, glyph offset and length for the selected party
; member.
NameEntry_Initialize:
  JSR.w (Menu_SelectControllingPartyMember & $FFFF)
  LDA.b #$03
  STA.w RAM_MENU_HELP_TEXT_ID & $FFFF
  JSL.l Menu_RebuildLayoutAndTextLong
  JSR.w (SaveMenu_UploadObjectGraphicsAndPalettes & $FFFF)
  JSL.l Menu_HideAllStagedObjectsLong
  JSL.l Menu_AppendSelectedPartyPortrait
  LDX.w #$6013
  STX.w RAM_MENU_CURSOR_X & $FFFF
  JSL.l NameEntry_DrawCursor
  JSL.l Menu_UploadStagedOamLong
  JSL.l Menu_ResetInputPollStateLong
  LDA.b #$12
  STA.w RAM_MENU_NAME_BYTE_OFFSET & $FFFF
  STZ.w (RAM_MENU_NAME_BYTE_OFFSET + $01) & $FFFF
  LDA.b #$03
  STA.w RAM_MENU_NAME_ROW & $FFFF
  STZ.w RAM_MENU_ITEM_INDEX & $FFFF
  STZ.w RAM_MENU_NAME_LENGTH & $FFFF
  RTL

; Builds four OAM entries for the name-entry cursor from the menu cursor coordinates.
NameEntry_DrawCursor:
  LDY.w RAM_MENU_CURSOR_X & $FFFF
  STY.w RAM_MENU_VALUE_WORK & $FFFF
  LDX.w #$0000
  LDY.w #$B021
  JSR.w (NameEntry_AppendCursorObject & $FFFF)
  LDA.w RAM_MENU_VALUE_WORK & $FFFF
  CLC
  ADC.b #$0E
  STA.w RAM_MENU_VALUE_WORK & $FFFF
  LDY.w #$F021
  JSR.w (NameEntry_AppendCursorObject & $FFFF)
  LDA.w (RAM_MENU_VALUE_WORK + $01) & $FFFF
  CLC
  ADC.b #$08
  STA.w (RAM_MENU_VALUE_WORK + $01) & $FFFF
  LDY.w #$7021
  JSR.w (NameEntry_AppendCursorObject & $FFFF)
  LDA.w RAM_MENU_VALUE_WORK & $FFFF
  SEC
  SBC.b #$0E
  STA.w RAM_MENU_VALUE_WORK & $FFFF
  LDY.w #$3021
  JSR.w (NameEntry_AppendCursorObject & $FFFF)
  LDA.b #$04
  TSB.w RAM_MENU_UPDATE_FLAGS & $FFFF
  RTL

; Converts displayed upper glyph tiles to encoded letters through C774B2 and writes the selected
; 12-byte name slot, padding unused bytes with zero. Editor input is limited to six letters.
NameEntry_CommitName:
  LDA.w RAM_MENU_NAME_LENGTH & $FFFF
  PHA
  REP #$20
  LDA.w RAM_MENU_ENTRY_ARGUMENT_Y & $FFFF
  ASL
  ASL
  STA.w RAM_MENU_VALUE_WORK & $FFFF
  ASL
  CLC
  ADC.w RAM_MENU_VALUE_WORK & $FFFF
  TAX
  PHX
  SEP #$20
  LDA.b #$0C

NameEntry_CommitName_ClearSlotByte:
  STZ.w RAM_CHARACTER_NAMES & $FFFF,x
  INX
  DEC
  BNE NameEntry_CommitName_ClearSlotByte
  STZ.w (RAM_MENU_NAME_LENGTH + $01) & $FFFF
  PLY
  REP #$20
  LDX.w #$00D2

NameEntry_CommitName_EncodeGlyph:
  LDA.w MenuTilemapStaging.tilemap_staging,x
  PHX
  SEC
  SBC.w #$2058
  LSR
  TAX
  SEP #$20
  LDA.l NameMenuAlphabetText.alphabet,x
  STA.w RAM_CHARACTER_NAMES & $FFFF,y
  REP #$20
  INY
  PLX
  INX
  INX
  DEC.w RAM_MENU_NAME_LENGTH & $FFFF
  BNE NameEntry_CommitName_EncodeGlyph
  SEP #$20
  PLA
  STA.w RAM_MENU_NAME_LENGTH & $FFFF
  REP #$20
  LDA.w RAM_MENU_ENTRY_ARGUMENT_Y & $FFFF
  AND.w #$00FF
  XBA
  ASL
  TAX
  SEP #$20
  PHP
  JSL.l Party_InitializeNamedCharacterEntry
  PLP
  RTL

; Reads the glyph under the keyboard cursor. Returns carry set for an empty tile; otherwise stages
; upper/lower glyph words for the editor.
NameEntry_ReadSelectedGlyph:
  LDA.b #$00
  XBA
  LDA.w RAM_MENU_CURSOR_Y & $FFFF
  SEC
  SBC.b #$48
  AND.b #$F8
  REP #$20
  ASL
  ASL
  ASL
  STA.w RAM_MENU_VALUE_WORK & $FFFF
  LDA.w RAM_MENU_CURSOR_X & $FFFF
  AND.w #$00FF
  SEC
  SBC.w #$0010
  AND.w #$00F8
  LSR
  LSR
  CLC
  ADC.w RAM_MENU_VALUE_WORK & $FFFF
  TAX
  LDA.w (MenuTilemapStaging.tilemap_staging + $246),x
  SEC
  BEQ NameEntry_ReadSelectedGlyph_Return
  STA.w RAM_MENU_NAME_TOP_GLYPH & $FFFF
  INC
  INC
  STA.w RAM_MENU_NAME_BOTTOM_GLYPH & $FFFF
  CLC

NameEntry_ReadSelectedGlyph_Return:
  SEP #$20
  RTL

; Sets both naming scratch glyph words to zero, then falls through to NameEntry_WriteGlyphPair to
; erase the selected name position.
NameEntry_ClearGlyph:
  REP #$20
  LDA.w #$0000
  STA.w RAM_MENU_NAME_TOP_GLYPH & $FFFF
  STA.w RAM_MENU_NAME_BOTTOM_GLYPH & $FFFF

; Writes the upper/lower glyph words to the name tilemap at the editor row/byte offset and requests
; a tilemap refresh.
NameEntry_WriteGlyphPair:
  REP #$20
  LDA.w RAM_MENU_NAME_ROW & $FFFF
  AND.w #$00FF
  XBA
  LSR
  LSR
  CLC
  ADC.w RAM_MENU_NAME_BYTE_OFFSET & $FFFF
  TAX
  LDA.w RAM_MENU_NAME_TOP_GLYPH & $FFFF
  STA.w MenuTilemapStaging.tilemap_staging,x
  LDA.w RAM_MENU_NAME_BOTTOM_GLYPH & $FFFF
  STA.w (MenuTilemapStaging.tilemap_staging + $40),x
  SEP #$20
  LDA.b #$02
  TSB.w RAM_MENU_UPDATE_FLAGS & $FFFF
  RTL

; Append the two staged cursor coordinates and the low and high bytes of Y to the
; four-byte object record at $9C00+X. Advance X past the record.
NameEntry_AppendCursorObject:
  PHY
  LDA.w RAM_MENU_VALUE_WORK & $FFFF
  STA.w MenuObjectStaging.object_staging,x
  INX
  LDA.w (RAM_MENU_VALUE_WORK + $01) & $FFFF
  STA.w MenuObjectStaging.object_staging,x
  INX
  PLA
  STA.w MenuObjectStaging.object_staging,x
  INX
  PLA
  STA.w MenuObjectStaging.object_staging,x
  INX
  RTS

; Compares the committed 12-byte name with each other party slot. Uses A171 as a local difference
; flag; the caller rejects a duplicate name.
NameEntry_CheckOtherPartyNames:
  LDA.b #$03
  STA.w RAM_MENU_BYTE_COUNTER & $FFFF

NameEntry_CheckOtherPartyNames_NextSlot:
  LDA.w RAM_MENU_BYTE_COUNTER & $FFFF
  DEC
  CMP.w RAM_MENU_ENTRY_ARGUMENT_Y & $FFFF
  BEQ NameEntry_CheckOtherPartyNames_AdvanceSlot
  STZ.w RAM_MENU_COUNT_OR_OFFSET & $FFFF
  JSR.w (NamingMenu_ComparePartyNames & $FFFF)
  LDA.w RAM_MENU_COUNT_OR_OFFSET & $FFFF
  BEQ NameEntry_CheckOtherPartyNames_Return

NameEntry_CheckOtherPartyNames_AdvanceSlot:
  DEC.w RAM_MENU_BYTE_COUNTER & $FFFF
  BNE NameEntry_CheckOtherPartyNames_NextSlot

NameEntry_CheckOtherPartyNames_Return:
  RTL

NamingMenu_ComparePartyNames:
  REP #$20
  LDA.w RAM_MENU_ENTRY_ARGUMENT_Y & $FFFF
  AND.w #$00FF
  ASL
  ASL
  STA.w RAM_MENU_VALUE_WORK & $FFFF
  ASL
  CLC
  ADC.w RAM_MENU_VALUE_WORK & $FFFF
  TAX
  LDA.w RAM_MENU_BYTE_COUNTER & $FFFF
  AND.w #$00FF
  DEC
  ASL
  ASL
  STA.w RAM_MENU_VALUE_WORK & $FFFF
  ASL
  CLC
  ADC.w RAM_MENU_VALUE_WORK & $FFFF
  TAY
  SEP #$20
  LDA.b #$0C
  STA.w DialogueRender.segment_printed_columns & $FFFF

NamingMenu_ComparePartyNames_NextByte:
  LDA.w RAM_CHARACTER_NAMES & $FFFF,y
  CMP.w RAM_CHARACTER_NAMES & $FFFF,x
  BEQ NamingMenu_ComparePartyNames_AdvanceByte
  LDA.b #$01
  STA.w RAM_MENU_COUNT_OR_OFFSET & $FFFF

NamingMenu_ComparePartyNames_AdvanceByte:
  INX
  INY
  DEC.w DialogueRender.segment_printed_columns & $FFFF
  BNE NamingMenu_ComparePartyNames_NextByte
  RTS

; Clears three party state regions and initializes defaults for a new game, including the as-yet
; unnamed party slots.
NewGame_InitializePartyState:
  PHB
  LDA.b #bank(Characters[0].type)
  PHA
  PLB
  LDX.w #$0000
  LDY.w #$0180

NewGame_InitializePartyState_ClearNextByte:
  STZ.w Characters[0].type & $FFFF,x
  STZ.w Characters[1].type & $FFFF,x
  STZ.w Characters[2].type & $FFFF,x
  INX
  DEY
  BNE NewGame_InitializePartyState_ClearNextByte
  LDA.b #$80
  STA.w Characters[0].type & $FFFF
  STA.w Characters[0].original_character & $FFFF
  INC
  STA.w Characters[1].type & $FFFF
  STA.w Characters[1].original_character & $FFFF
  INC
  STA.w Characters[2].type & $FFFF
  STA.w Characters[2].original_character & $FFFF
  STZ.w RAM_PARTY_MONEY & $FFFF
  STZ.w (RAM_PARTY_MONEY + $01) & $FFFF
  STZ.w (RAM_PARTY_MONEY + $02) & $FFFF
  STZ.w (RAM_SAVED_BUTTON_CONFIGURATION + $03) & $FFFF
  LDA.b #$75
  STA.w RAM_SAVE_RETURN_EXIT_ID & $FFFF
  STZ.w (RAM_SAVE_RETURN_EXIT_ID + $01) & $FFFF
  LDA.b #$0F
  STA.w SavedMenuConfiguration.range_a257
  STA.w (SavedMenuConfiguration.range_a257 + $01)
  STA.w (SavedMenuConfiguration.range_a257 + $02)
  STZ.b RAM_BUTTON_CONFIGURATION & $FF
  STZ.b (RAM_BUTTON_CONFIGURATION + $01) & $FF
  STZ.b (RAM_BUTTON_CONFIGURATION + $02) & $FF
  PLB
  RTS

Menu_AppendSelectedPartyPortrait:
  LDA.b #$00
  XBA
  LDA.w RAM_MENU_ENTRY_ARGUMENT_Y & $FFFF
  ASL
  TAX
  JSR (MenuPartyPortraitAppendHandler0 & $FFFF,x)
  RTL

MenuPartyPortraitAppendHandler0:
  dw (Menu_AppendBoyPortrait & $FFFF)

MenuPartyPortraitAppendHandler1:
  dw (Menu_AppendGirlPortrait & $FFFF)

MenuPartyPortraitAppendHandler2:
  dw (Menu_AppendSpritePortrait & $FFFF)

; Initializes the file/new-game menu, including its descriptor, primary/help text and menu state.
FileMenu_Initialize:
  LDA.b #$08
  JSL.l Menu_PlaySoundFromTableLongEntry
  STZ.w $A220
  LDA.b #$00
  STA.w RAM_MENU_HELP_TEXT_ID & $FFFF
  JSL.l Menu_RebuildLayoutAndTextLong
  JSL.l Menu_HideAllStagedObjectsLong
  JSL.l Menu_UploadStagedOamLong
  JSL.l SaveMenu_UploadPaletteEntries25To27
  LDA.b #$00
  STA.w RAM_SAVE_SELECTED_SLOT & $FFFF
  JSR.w (Save_ValidateAllCopies & $FFFF)
  LDA.w RAM_SAVE_COPY_INVALID_FLAGS & $FFFF
  INC
  BEQ FileMenu_Initialize_ResetRememberedSlot
  INC.w RAM_SAVE_SELECTED_SLOT & $FFFF
  BRA FileMenu_Initialize_HighlightValidSelection

FileMenu_Initialize_ResetRememberedSlot:
  LDA.b #$00
  STA.l SRAM_LAST_SELECTED_FILE
FileMenu_Initialize_HighlightValidSelection:
  LDA.b #$06
  STA.w RAM_MENU_MODE & $FFFF
  JSL.l SaveMenu_HighlightSelectedSlot
  LDA.b #$00
  STA.w RAM_MENU_MODE & $FFFF
  JSL.l Menu_ResetInputPollStateLong
  RTL

; Initialize file-selection display, validate SRAM and restore/clamp remembered selection.
SaveMenu_BuildFileList:
  JSR.w (Menu_SelectControllingPartyMember & $FFFF)
  BRA FileMenu_BuildFileList_CommonSetup

; Mode-2 initializer. Clear A220 and enter the shared file-list setup at C7527B, which renders
; files, restores/clamps the remembered slot and highlights it. Unlike mode 1, this entry skips
; C75DDC.
LoadMenu_BuildFileList:
  STZ.w $A220

FileMenu_BuildFileList_CommonSetup:
  LDA.b #SAVE_MENU_DISABLED_HELP_ID
  STA.w RAM_MENU_HELP_TEXT_ID & $FFFF
  LDA.b #SAVE_MENU_FILE_LIST_OPERATION_BIT
  TSB.w RAM_MENU_OPERATION_FLAGS & $FFFF
  JSL.l Menu_RebuildLayoutAndTextLong
  JSL.l Menu_HideAllStagedObjectsLong
  JSL.l Menu_UploadStagedOamLong
  JSL.l SaveMenu_UploadPaletteEntries25To27
  LDA.l SRAM_LAST_SELECTED_FILE
  CMP.b #SAVE_SLOT_COUNT
  BCC FileMenu_BuildFileList_StoreSelection
  LDA.b #$00

FileMenu_BuildFileList_StoreSelection:
  STA.l SRAM_LAST_SELECTED_FILE
  STA.w RAM_SAVE_SELECTED_SLOT & $FFFF
  JSL.l SaveMenu_HighlightSelectedSlot
  JSL.l Menu_ResetInputPollStateLong
  RTL

; Mode-10 display: primary labels, help ID 1, preview and portrait.
SaveMenu_BuildConfirmation:
  JSR.w (Menu_SelectControllingPartyMember & $FFFF)
  LDA.b #SAVE_MENU_CONFIRMATION_HELP_ID
  STA.w RAM_MENU_HELP_TEXT_ID & $FFFF
  JSL.l Menu_RebuildLayoutAndTextLong
  JSR.w (SavePreview_FillPartyTilemap & $FFFF)
  JSR.w (SaveMenu_UploadObjectGraphicsAndPalettes & $FFFF)
  LDA.w RAM_SAVE_COPY_INVALID_FLAGS & $FFFF
  STA.w RAM_SAVE_COPY_FLAGS_WORK & $FFFF
  LDA.w RAM_SAVE_SELECTED_SLOT & $FFFF
  STA.w RAM_MENU_ITEM_INDEX & $FFFF
  BEQ SaveMenu_BuildConfirmation_InitializePartyPreview

SaveMenu_BuildConfirmation_ShiftCopyFlags:
  LSR.w RAM_SAVE_COPY_FLAGS_WORK & $FFFF
  LSR.w RAM_SAVE_COPY_FLAGS_WORK & $FFFF
  DEC
  BNE SaveMenu_BuildConfirmation_ShiftCopyFlags

SaveMenu_BuildConfirmation_InitializePartyPreview:
  LDA.b #$00
  STA.w RAM_SAVE_PREVIEW_PARTY_INDEX & $FFFF
  LDX.w #$0000

SaveMenu_BuildConfirmation_NextPartySlot:
  JSR.w (SavePreview_AppendPartySlot & $FFFF)
  INC.w RAM_SAVE_PREVIEW_PARTY_INDEX & $FFFF
  LDA.b #SAVE_PARTY_MEMBER_COUNT
  CMP.w RAM_SAVE_PREVIEW_PARTY_INDEX & $FFFF
  BNE SaveMenu_BuildConfirmation_NextPartySlot
  JSR.w (SavePreview_RenderPartyTextRows & $FFFF)
  LDA.w RAM_SAVE_COPY_FLAGS_WORK & $FFFF
  AND.b #SAVE_COPY_INVALID_PAIR_MASK
  CMP.b #SAVE_COPY_INVALID_PAIR_MASK
  BEQ SaveMenu_BuildConfirmation_StageObjects
  JSR.w (SavePreview_RenderSections & $FFFF)

SaveMenu_BuildConfirmation_StageObjects:
  JSL.l Menu_HideAllStagedObjectsLong
  JSR.w (SavePreview_AppendStoredPartyObjects & $FFFF)
  JSL.l Menu_UploadStagedOamLong
  JSL.l Menu_ResetInputPollStateLong
  RTL

; Use the selected record and six-byte stored actor-header stride to test presence == 1. Append
; name/level/HP/MP for the preview party index when copy flags permit; otherwise append three line
; breaks. Preserve the destination cursor while resolving SRAM.
SavePreview_AppendPartySlot:
  PHX
  REP #$20
  JSR.w (SavePreview_SelectRecordOffset & $FFFF)
  STX.w RAM_MENU_COUNT_OR_OFFSET & $FFFF
  LDA.w RAM_SAVE_PREVIEW_PARTY_INDEX & $FFFF
  AND.w #$00FF
  ASL
  STA.w RAM_MENU_VALUE_WORK & $FFFF
  ASL
  CLC
  ADC.w RAM_MENU_VALUE_WORK & $FFFF
  CLC
  ADC.w RAM_MENU_COUNT_OR_OFFSET & $FFFF
  TAX
  SEP #$20
  LDA.l (SAVE_PRIMARY_RECORD_BASE + SramSaveRecord.actor_1_header),x
  PLX
  CMP.b #SAVE_PREVIEW_ACTOR_PRESENT_VALUE
  BNE SavePreview_AppendPartySlot_AppendBlankRows
  LDA.w RAM_SAVE_COPY_FLAGS_WORK & $FFFF
  AND.b #SAVE_COPY_INVALID_PAIR_MASK
  CMP.b #SAVE_COPY_INVALID_PAIR_MASK
  BEQ SavePreview_AppendPartySlot_AppendBlankRows
  JSR.w (SavePreview_AppendStoredCharacterName & $FFFF)
  LDA.b #$07
  JSR.w (Menu_AppendTextColumnPosition & $FFFF)
  JSR.w (SavePreview_AppendStoredLevel & $FFFF)
  JSR.w (Menu_AppendLineBreak & $FFFF)
  JSR.w (Menu_AppendTwoSpaces & $FFFF)
  JSR.w (SavePreview_AppendStoredHp & $FFFF)
  JSR.w (Menu_AppendLineBreak & $FFFF)
  JSR.w (Menu_AppendTwoSpaces & $FFFF)
  JSR.w (SavePreview_AppendStoredMp & $FFFF)
  JSR.w (Menu_AppendLineBreak & $FFFF)
  BRA SavePreview_AppendPartySlot_Return

SavePreview_AppendPartySlot_AppendBlankRows:
  JSR.w (Menu_AppendLineBreak & $FFFF)
  JSR.w (Menu_AppendLineBreak & $FFFF)
  JSR.w (Menu_AppendLineBreak & $FFFF)
SavePreview_AppendPartySlot_Return:
  RTS

; Render nine text rows starting at VRAM word 70C0 with byte count 0300 and destination stride 0180.
; Preserve the text cursor while setting the shared renderer descriptors; rendering consumes the
; terminated 9C00 text buffer.
SavePreview_RenderPartyTextRows:
  PHX
  LDX.w #SAVE_PREVIEW_MAIN_VRAM_WORD
  STX.w SaveMenuRenderControl.vram_word
  LDX.w #SAVE_PREVIEW_MAIN_TRANSFER_BYTES
  STX.w SaveMenuRenderControl.transfer_bytes
  LDX.w #SAVE_PREVIEW_MAIN_VRAM_STEP
  STX.w SaveMenuRenderControl.vram_stride
  LDA.b #SAVE_PREVIEW_MAIN_ROWS
  STA.w RAM_MENU_COUNT_OR_OFFSET & $FFFF
  PLX
  JSR.w (Menu_RenderTextRows & $FFFF)
  RTS

; Append two glyph-80 spaces to DB:9C00+X and advance X twice. The first JSR returns into the
; one-space entry, so the second append is a fall-through. Requires M8/X16 and the menu WRAM bank.
Menu_AppendTwoSpaces:
  JSR.w (Menu_AppendSpace & $FFFF)

; Append glyph 80 to DB:9C00+X and advance X once. Requires M8/X16 and the menu WRAM bank; shares
; its store/return with the line-break entry.
Menu_AppendSpace:
  LDA.b #SAVE_MENU_SPACE_GLYPH
  BRA Menu_AppendSpaceOrLineBreak_StoreGlyph

; Append text control 7F to DB:9C00+X and advance X once. Requires M8/X16 and the menu WRAM bank;
; this is a text-stream control, not an OAM byte.
Menu_AppendLineBreak:
  LDA.b #SAVE_MENU_LINE_BREAK_GLYPH

Menu_AppendSpaceOrLineBreak_StoreGlyph:
  STA.w SAVE_MENU_TEXT_STAGING_NEAR,x
  INX
  RTS

; Resolve the selected valid save copy, add 12*preview-party-index to record+$03, and append at most
; 12 name bytes, stopping at zero. Preserve the destination cursor separately from the SRAM offset.
SavePreview_AppendStoredCharacterName:
  TXY
  REP #$20
  JSR.w (SavePreview_SelectRecordOffset & $FFFF)
  STX.w RAM_MENU_COUNT_OR_OFFSET & $FFFF
  LDA.w RAM_SAVE_PREVIEW_PARTY_INDEX & $FFFF
  AND.w #$00FF
  ASL
  ASL
  STA.w RAM_MENU_VALUE_WORK & $FFFF
  ASL
  CLC
  ADC.w RAM_MENU_VALUE_WORK & $FFFF
  CLC
  ADC.w RAM_MENU_COUNT_OR_OFFSET & $FFFF
  TAX
  SEP #$20
  LDA.b #SAVE_CHARACTER_NAME_BYTES
SavePreview_AppendStoredName_NextByte:
  XBA
  LDA.l (SAVE_PRIMARY_RECORD_BASE + SramSaveRecord.party_inventory),x
  STA.w SAVE_MENU_TEXT_STAGING_NEAR,y
  BEQ SavePreview_AppendStoredName_RestoreCursor
  INX
  INY
  XBA
  DEC
  BNE SavePreview_AppendStoredName_NextByte
SavePreview_AppendStoredName_RestoreCursor:
  TYX
  RTS

; Append the level marker and the selected stored character's level, converted from zero-based
; storage to a two-digit display.
SavePreview_AppendStoredLevel:
  LDA.b #SAVE_MENU_LEVEL_LABEL_GLYPH
  STA.w SAVE_MENU_TEXT_STAGING_NEAR,x
  INX
  JSR.w (Menu_AppendTwoSpaces & $FFFF)
  DEX
  JSR.w (SavePreview_AppendLevelValue & $FFFF)
  RTS

; Append HP label glyphs and the selected save character's current/maximum HP using the shared
; numeric renderer.
SavePreview_AppendStoredHp:
  LDA.b #SAVE_MENU_HP_FIRST_GLYPH
  STA.w SAVE_MENU_TEXT_STAGING_NEAR,x
  INX
  LDA.b #SAVE_MENU_P_GLYPH
  STA.w SAVE_MENU_TEXT_STAGING_NEAR,x
  INX
  LDA.b #$06
  JSR.w (Menu_AppendTextColumnPosition & $FFFF)
  JSR.w (SavePreview_AppendStoredHpValues & $FFFF)
  RTS

; Omit MP for preview party index zero (boy). Girl and sprite append the MP label plus stored
; current/max values through the shared two-digit formatter. This reads the selected valid save
; copy, independently of current party MP.
;
; Pseudocode:
; ```c
; if (preview_party_index == 0) return;
; append_text("MP");
; append_padding();
; append_stored_current_and_maximum_mp();
; ```
SavePreview_AppendStoredMp:
  LDA.w RAM_SAVE_PREVIEW_PARTY_INDEX & $FFFF
  BEQ SavePreview_AppendStoredMp_SkipBoy
  LDA.b #SAVE_MENU_MP_FIRST_GLYPH
  STA.w SAVE_MENU_TEXT_STAGING_NEAR,x
  INX
  LDA.b #SAVE_MENU_P_GLYPH
  STA.w SAVE_MENU_TEXT_STAGING_NEAR,x
  INX
  LDA.b #$06
  JSR.w (Menu_AppendTextColumnPosition & $FFFF)
  JSR.w (Menu_AppendSpace & $FFFF)
  JSR.w (SavePreview_AppendStoredMpValues & $FFFF)
SavePreview_AppendStoredMp_SkipBoy:
  RTS

; Append the selected saved character current MP, slash glyph C1, space and maximum MP through the
; two-digit formatter. Values come from record +109/+10A at an 80-byte stored-stat stride, not the
; live actor stride.
SavePreview_AppendStoredMpValues:
  JSR.w (SavePreview_GetStoredCurrentMp & $FFFF)
  JSR.w (Menu_AppendTwoDigitNumber & $FFFF)
  LDA.b #SAVE_MENU_SLASH_GLYPH
  STA.w SAVE_MENU_TEXT_STAGING_NEAR,x
  INX
  JSR.w (Menu_AppendSpace & $FFFF)
  JSR.w (SavePreview_GetStoredMaxMp & $FFFF)
  JSR.w (Menu_AppendTwoDigitNumber & $FFFF)
  RTS

; Render four supplemental preview sections using parallel handler, VRAM destination and byte-count
; tables at C75F8F/C75F97/C75F9F. A17A is a word-table byte offset, stepping 0,2,4,6.
SavePreview_RenderSections:
  LDX.w #$0000
  LDY.w #SAVE_PREVIEW_LEADING_PAD_BYTES
  LDA.b #SAVE_MENU_LINE_BREAK_GLYPH
SavePreview_RenderSections_NextLeadingBreak:
  STA.w SAVE_MENU_TEXT_STAGING_NEAR,x
  INX
  DEY
  BNE SavePreview_RenderSections_NextLeadingBreak
  STZ.w RAM_SAVE_PREVIEW_SECTION_OFFSET & $FFFF
  STZ.w (RAM_SAVE_PREVIEW_SECTION_OFFSET + $01) & $FFFF

SavePreview_RenderNextSupplementalSection:
  LDX.w RAM_SAVE_PREVIEW_SECTION_OFFSET & $FFFF
  PHX
  JSR (SavePreviewSectionHandlers[0].target_offset & $FFFF,x)
  TXY
  PLX
  REP #$20
  LDA.l SavePreviewSectionDestinations[0].vram_word_address,x
  STA.w SaveMenuRenderControl.vram_word
  LDA.l SavePreviewSectionTransferSizes[0].byte_count,x
  STA.w SaveMenuRenderControl.transfer_bytes
  TYX
  SEP #$20
  LDA.b #$01
  STA.w RAM_MENU_COUNT_OR_OFFSET & $FFFF
  JSR.w (Menu_RenderTextRows & $FFFF)
  LDA.w RAM_SAVE_PREVIEW_SECTION_OFFSET & $FFFF
  INC
  INC
  STA.w RAM_SAVE_PREVIEW_SECTION_OFFSET & $FFFF
  CMP.b #SAVE_PREVIEW_SECTION_TABLE_BYTES
  BNE SavePreview_RenderNextSupplementalSection
  RTS

; Reset output X to 0, read the selected SRAM file stored mana power through the helper, add glyph
; base B5 and write the byte to 9C00. Advance X once and return near. The source is the cartridge
; record, not live party mana power; helper validity and bounds remain its contract.
SavePreview_WriteStoredManaPowerAtStart:
  LDX.w #$0000
  JSR.w (SavePreview_GetStoredManaPower & $FFFF)
  TYA
  CLC
  ADC.b #SAVE_MENU_DIGIT_GLYPH_BASE
  STA.w SAVE_MENU_TEXT_STAGING_NEAR,x
  INX
  RTS

; Copy four bytes from selected SRAM record+$6D to money-conversion scratch; the converter uses only
; the 24-bit money. Append seven-position money text and its suffix. Existing file displays 154 GP
; here, independently of live 182 GP.
SavePreview_AppendStoredMoney:
  REP #$20
  JSR.w (SavePreview_SelectRecordOffset & $FFFF)
  TXA
  CLC
  ADC.w #SAVE_PREVIEW_MONEY_RECORD_OFFSET
  TAX
  SEP #$20
  LDY.w #$0000
  LDA.b #SAVE_MONEY_BCD_BYTES
SavePreview_AppendMoney_CopyNextBcdByte:
  XBA
  LDA.l (SAVE_PRIMARY_RECORD_BASE + SramSaveRecord.start_magic),x
  STA.w RAM_MENU_MONEY_DIGITS_WORK & $FFFF,y
  INX
  INY
  XBA
  DEC
  BNE SavePreview_AppendMoney_CopyNextBcdByte
  JSL.l Menu_ConvertMoneyToDecimal
  LDX.w #$0000
  LDY.w #SAVE_PREVIEW_LEADING_PAD_BYTES
  LDA.b #SAVE_MENU_SPACE_GLYPH
SavePreview_AppendMoney_NextLeadingSpace:
  STA.w SAVE_MENU_TEXT_STAGING_NEAR,x
  INX
  DEY
  BNE SavePreview_AppendMoney_NextLeadingSpace
  JSR.w (Menu_AppendMoneyDigits & $FFFF)
  LDA.b #SAVE_MENU_MONEY_SUFFIX_GLYPH
  STA.w SAVE_MENU_TEXT_STAGING_NEAR,x
  INX
  RTS

; Append seven money digits from A136 with leading-zero padding and glyph base $B5; retain a final
; zero when the amount is zero.
Menu_AppendMoneyDigits:
  LDY.w #$0000
  LDA.b #$06
Menu_AppendMoneyDigits_SkipLeadingZero:
  XBA
  LDA.w RAM_MENU_MONEY_DIGITS_WORK & $FFFF,y
  INY
  CMP.b #$00
  BNE Menu_AppendMoneyDigits_StartAtSignificantDigit
  JSR.w (Menu_AppendSpace & $FFFF)
  XBA
  DEC
  BNE Menu_AppendMoneyDigits_SkipLeadingZero
  INY
  XBA
Menu_AppendMoneyDigits_StartAtSignificantDigit:
  XBA
  DEY
  INC
Menu_AppendMoneyDigits_WriteNextDigit:
  XBA
  LDA.w RAM_MENU_MONEY_DIGITS_WORK & $FFFF,y
  INY
  CLC
  ADC.b #SAVE_MENU_DIGIT_GLYPH_BASE
  STA.w SAVE_MENU_TEXT_STAGING_NEAR,x
  INX
  XBA
  DEC
  BNE Menu_AppendMoneyDigits_WriteNextDigit
  RTS

; Convert 24-bit binary A136..A138 through four packed-BCD work bytes A146..A149, then overwrite
; A136..A13C with seven decimal digits. Both live-money and save-preview callers use this overlay.
Menu_ConvertMoneyToDecimal:
  LDY.w #$0000
  LDA.b #SAVE_MONEY_BCD_BYTES

Menu_ConvertMoneyToDecimal_ClearBcdByte:
  XBA
  LDA.b #$00
  STA.w RAM_MENU_MONEY_BCD_WORK & $FFFF,y
  INY
  XBA
  DEC
  BNE Menu_ConvertMoneyToDecimal_ClearBcdByte
  LDY.w #SAVE_MONEY_BINARY_BITS
  STA.w RAM_MENU_BYTE_COUNTER & $FFFF
  SED

Menu_ConvertMoneyToDecimal_NextBinaryBit:
  LDA.b #SAVE_MONEY_BCD_BYTES
  LDX.w #$0000
  CLC

Menu_ConvertMoneyToDecimal_DoubleBcdByte:
  XBA
  LDA.w RAM_MENU_MONEY_BCD_WORK & $FFFF,x
  ADC.w RAM_MENU_MONEY_BCD_WORK & $FFFF,x
  STA.w RAM_MENU_MONEY_BCD_WORK & $FFFF,x
  INX
  XBA
  DEC
  BNE Menu_ConvertMoneyToDecimal_DoubleBcdByte
  ASL.w RAM_MENU_MONEY_DIGITS_WORK & $FFFF
  ROL.w (RAM_MENU_MONEY_DIGITS_WORK + $01) & $FFFF
  ROL.w (RAM_MENU_MONEY_DIGITS_WORK + $02) & $FFFF
  LDA.b #$00
  ADC.w RAM_MENU_MONEY_BCD_WORK & $FFFF
  STA.w RAM_MENU_MONEY_BCD_WORK & $FFFF
  DEY
  BNE Menu_ConvertMoneyToDecimal_NextBinaryBit
  CLD
  LDX.w #$0001
  LDY.w #$0003
  LDA.w (RAM_MENU_MONEY_BCD_WORK + $03) & $FFFF
  STA.w RAM_MENU_MONEY_DIGITS_WORK & $FFFF

Menu_ConvertMoneyToDecimal_UnpackBcdByte:
  LDA.w (SAVE_MONEY_BCD_WORK_NEAR - 1),y
  PHA
  LSR
  LSR
  LSR
  LSR
  STA.w RAM_MENU_MONEY_DIGITS_WORK & $FFFF,x
  INX
  PLA
  AND.b #SAVE_MONEY_LOW_NIBBLE_MASK
  STA.w RAM_MENU_MONEY_DIGITS_WORK & $FFFF,x
  INX
  DEY
  BNE Menu_ConvertMoneyToDecimal_UnpackBcdByte
  RTL

; Write nine pairs of twelve-word tilemap rows starting at DB:908E/90CE. Tile words begin at 2218
; and advance by two between vertical halves, four per column; row-pair destinations advance by 80
; bytes. Finish M8 and request the C02AD7 transfer.
SavePreview_FillPartyTilemap:
  LDX.w #SAVE_PREVIEW_FRAME_TILEMAP_OFFSET
  REP #$20
  LDA.w #SAVE_PREVIEW_MAIN_ROWS
  STA.w RAM_MENU_COUNT_OR_OFFSET & $FFFF
  LDY.w #SAVE_PREVIEW_FRAME_FIRST_TILE_WORD

SavePreview_FillPartyTilemap_NextRowPair:
  LDA.w #SAVE_PREVIEW_FRAME_COLUMNS
  STA.w RAM_MENU_VALUE_WORK & $FFFF
  TYA
  PHX

SavePreview_FillPartyTilemap_NextColumn:
  STA.w SAVE_MENU_TILEMAP_NEAR,x
  INC
  INC
  STA.w (SAVE_MENU_TILEMAP_NEAR + 64),x
  INC
  INC
  INX
  INX
  DEC.w RAM_MENU_VALUE_WORK & $FFFF
  BNE SavePreview_FillPartyTilemap_NextColumn
  TAY
  PLA
  CLC
  ADC.w #SAVE_MENU_TILEMAP_GLYPH_ROW_BYTES
  TAX
  TYA
  DEC.w RAM_MENU_COUNT_OR_OFFSET & $FFFF
  BNE SavePreview_FillPartyTilemap_NextRowPair
  SEP #$20
  JSL.l Menu_UploadLayoutTilemapLong
  RTS

; Remember the selected slot and resolve its valid primary/mirror copy. If both copies are invalid,
; return with operation flag $04. Otherwise restore inventory/names, unpack story nibbles, copy
; three stat blocks and actor headers, restore configuration/exit/context, initialize derived state
; through C00021, set allowed-items byte $011F to $FE, and cache the stored payload checksum.
Load_ReadSelectedFile:
  LDA.w RAM_SAVE_SELECTED_SLOT & $FFFF
  STA.l SRAM_LAST_SELECTED_FILE
  JSR.w (Save_SelectSlotAndCheckValidity & $FFFF)
  LDA.w RAM_MENU_OPERATION_FLAGS & $FFFF
  BIT.b #$04
  BNE Load_ReadSelectedFile_ReturnInvalidRecord
  INX
  PHX
  INX
  INX
  LDY.w #SAVE_INVENTORY_NEAR
  JSR.w (Load_Copy128Bytes & $FFFF)
  LDY.w #SAVE_STORY_NEAR
  JSR.w (Load_UnpackStoryNibbles & $FFFF)
  LDY.w #SAVE_CHARACTER1_STATS_NEAR
  JSR.w (Load_Copy128Bytes & $FFFF)
  LDY.w #SAVE_CHARACTER2_STATS_NEAR
  JSR.w (Load_Copy128Bytes & $FFFF)
  LDY.w #SAVE_CHARACTER3_STATS_NEAR
  JSR.w (Load_Copy128Bytes & $FFFF)
  JSR.w (Load_CopyPartyActorHeaders & $FFFF)
  JSR.w (Load_RestoreControllerConfig & $FFFF)
  JSR.w (Load_RestorePartyControl & $FFFF)
  JSR.w (Load_RestoreMenuConfigA23E & $FFFF)
  JSR.w (Load_RestoreReturnExitId & $FFFF)
  JSR.w (Load_RestoreMenuConfigA24F & $FFFF)
  JSR.w (Load_RestoreMenuConfigA257 & $FFFF)
  JSR.w (Load_RestoreRoomContext & $FFFF)
  PLX
  PHX
  JSL.l Load_RefreshPartyDerivedStateEntry
  LDA.b #$FE
  STA.l (RAM_ALLOWED_ITEMS & $FFFF)
  PLX
  JSR.w (Load_RememberPayloadChecksum & $FFFF)
Load_ReadSelectedFile_ReturnInvalidRecord:
  RTL

; Serialize the selected slot to primary and mirror, update counters, finalize markers/checksum.
;
; Keep observed SRAM writes separate from menu confirmation text.
;
; Pseudocode:
; ```c
; select_slot();
; assign_next_counter();
; write_payload_and_story();
; finalize_checksum_and_markers();
; ```
Save_WriteSelectedFile:
  JSR.w (Save_SelectedSlotOffset & $FFFF)
  PHX
  INX
  INX
  INX
  LDY.w #SAVE_INVENTORY_NEAR
  JSR.w (Save_Copy128Bytes & $FFFF)
  LDY.w #SAVE_STORY_NEAR
  JSR.w (Save_PackStoryNibbles & $FFFF)
  LDY.w #SAVE_CHARACTER1_STATS_NEAR
  JSR.w (Save_Copy128Bytes & $FFFF)
  LDY.w #SAVE_CHARACTER2_STATS_NEAR
  JSR.w (Save_Copy128Bytes & $FFFF)
  LDY.w #SAVE_CHARACTER3_STATS_NEAR
  JSR.w (Save_Copy128Bytes & $FFFF)
  JSR.w (Save_CopyPartyActorHeaders & $FFFF)
  JSR.w (Save_CopyControllerConfiguration & $FFFF)
  JSR.w (Save_CopyControlledPartyMask & $FFFF)
  JSR.w (Save_CopyMenuConfigA23E & $FFFF)
  JSR.w (Save_CopyReturnExitId & $FFFF)
  JSR.w (Save_CopyMenuConfigA24FSpan & $FFFF)
  JSR.w (Save_AssignNextCounter & $FFFF)
  JSR.w (Save_CopyRoomContext & $FFFF)
  PLX
  JSR.w (Save_FinalizeRecord & $FFFF)
  RTL

; Preserve selected slot; obtain an existing shared counter, increment/wrap and assign both
; counters.
Save_AssignNextCounter:
  LDA.w RAM_SAVE_SELECTED_SLOT & $FFFF
  STA.w RAM_SAVE_SELECTED_SLOT_BACKUP & $FFFF
  JSR.w (Save_ReadExistingCounter & $FFFF)
  LDA.w RAM_MENU_BYTE_COUNTER & $FFFF
  INC
  CMP.b #SAVE_COUNTER_EXCLUSIVE_LIMIT
  BCC Save_AssignNextCounter_StoreCounter
  LDA.b #$01

Save_AssignNextCounter_StoreCounter:
  STA.w RAM_MENU_BYTE_COUNTER & $FFFF
  PHA
  LDA.w RAM_SAVE_SELECTED_SLOT_BACKUP & $FFFF
  STA.w RAM_SAVE_SELECTED_SLOT & $FFFF
  JSR.w (Save_SelectedSlotOffset & $FFFF)
  PLA
  STA.l (SAVE_PRIMARY_RECORD_BASE + SramSaveRecord.file_counter),x
  STA.l (SAVE_MIRROR_RECORD_BASE + SramSaveRecord.file_counter),x
  STA.l (SAVE_PRIMARY_RECORD_BASE + SramSaveRecord.latest_counter),x
  STA.l (SAVE_MIRROR_RECORD_BASE + SramSaveRecord.latest_counter),x
  JSR.w (Save_PropagateLatestCounter & $FFFF)
  LDA.w RAM_SAVE_SELECTED_SLOT_BACKUP & $FFFF
  STA.w RAM_SAVE_SELECTED_SLOT & $FFFF
  RTS

; Update latest counter and checksum for already-valid slots; skipped for all old files here.
Save_PropagateLatestCounter:
  PHX
  LDY.w #SAVE_SLOT_COUNT
  STZ.w RAM_SAVE_SELECTED_SLOT & $FFFF

Save_PropagateLatestCounter_NextSlot:
  JSR.w (Save_SelectSlotAndCheckValidity & $FFFF)
  LDA.b #SAVE_OPERATION_INVALID_BIT
  BIT.w RAM_MENU_OPERATION_FLAGS & $FFFF
  BNE Save_PropagateLatestCounter_AdvanceSlot
  JSR.w (Save_SelectedSlotOffset & $FFFF)
  LDA.w RAM_MENU_BYTE_COUNTER & $FFFF
  STA.l (SAVE_PRIMARY_RECORD_BASE + SramSaveRecord.latest_counter),x
  STA.l (SAVE_MIRROR_RECORD_BASE + SramSaveRecord.latest_counter),x
  JSR.w (Save_FinalizeRecord & $FFFF)

Save_PropagateLatestCounter_AdvanceSlot:
  LDA.b #SAVE_OPERATION_INVALID_BIT
  TRB.w RAM_MENU_OPERATION_FLAGS & $FFFF
  INC.w RAM_SAVE_SELECTED_SLOT & $FFFF
  DEY
  BNE Save_PropagateLatestCounter_NextSlot
  PLX
  RTS

; First-valid-slot scan, falling back to zero when all four are invalid.
Save_ReadExistingCounter:
  STZ.w RAM_SAVE_SELECTED_SLOT & $FFFF
Save_ReadExistingCounter_NextCandidate:
  JSR.w (Save_SelectSlotAndCheckValidity & $FFFF)
  LDA.b #SAVE_OPERATION_INVALID_BIT
  BIT.w RAM_MENU_OPERATION_FLAGS & $FFFF
  BEQ Save_ReadExistingCounter_ReadValidSlot
  TRB.w RAM_MENU_OPERATION_FLAGS & $FFFF
  LDA.w RAM_SAVE_SELECTED_SLOT & $FFFF
  INC
  STA.w RAM_SAVE_SELECTED_SLOT & $FFFF
  CMP.b #$04
  BNE Save_ReadExistingCounter_NextCandidate
  LDA.b #$00
  BRA Save_ReadExistingCounter_StoreDefault

Save_ReadExistingCounter_ReadValidSlot:
  LDA.l (SAVE_PRIMARY_RECORD_BASE + SramSaveRecord.latest_counter),x
Save_ReadExistingCounter_StoreDefault:
  STA.w RAM_MENU_BYTE_COUNTER & $FFFF
  RTS

; Write both markers, compute payload checksum, then store checksum in both copies.
Save_FinalizeRecord:
  LDA.b #SAVE_START_MAGIC
  STA.l (SAVE_PRIMARY_RECORD_BASE + SramSaveRecord.start_magic),x
  STA.l (SAVE_MIRROR_RECORD_BASE + SramSaveRecord.start_magic),x
  LDA.b #SAVE_END_MAGIC
  STA.l (SAVE_PRIMARY_RECORD_BASE + SramSaveRecord.end_magic),x
  STA.l (SAVE_MIRROR_RECORD_BASE + SramSaveRecord.end_magic),x
  JSR.w (Save_ComputePayloadChecksum & $FFFF)
  REP #$20
  LDA.w RAM_MENU_VALUE_WORK & $FFFF
  STA.l (SAVE_PRIMARY_RECORD_BASE + SramSaveRecord.payload_checksum),x
  STA.l (SAVE_MIRROR_RECORD_BASE + SramSaveRecord.payload_checksum),x
  SEP #$20
  RTS

; Copy the two-byte value at 000108 into both records at 2B9.
Save_CopyRoomContext:
  REP #$20
  LDA.l (RAM_RETURN_EXIT_ID & $FFFF)
  STA.l (SAVE_PRIMARY_RECORD_BASE + SramSaveRecord.room_context),x
  STA.l (SAVE_MIRROR_RECORD_BASE + SramSaveRecord.room_context),x
  SEP #$20
  RTS

; Copy 128 bytes from DB:Y into both SRAM records while advancing X/Y.
Save_Copy128Bytes:
  LDA.b #SAVE_COPY_BLOCK_BYTES

Save_Copy128Bytes_NextByte:
  XBA
  LDA.w $0000,y
  STA.l (SAVE_PRIMARY_RECORD_BASE + SramSaveRecord.start_magic),x
  STA.l (SAVE_MIRROR_RECORD_BASE + SramSaveRecord.start_magic),x
  INX
  INY
  XBA
  DEC
  BNE Save_Copy128Bytes_NextByte
  RTS

; Pack 256 low-nibble story values into 128 bytes in both copies.
Save_PackStoryNibbles:
  LDA.b #SAVE_COPY_BLOCK_BYTES
  STA.w RAM_MENU_BYTE_COUNTER & $FFFF

Save_PackStoryNibbles_NextPair:
  LDA.w $0000,y
  ASL
  ASL
  ASL
  ASL
  STA.w SaveStoryPackWork.high_nibble
  LDA.w $0001,y
  AND.b #$0F
  ORA.w SaveStoryPackWork.high_nibble
  STA.l (SAVE_PRIMARY_RECORD_BASE + SramSaveRecord.start_magic),x
  STA.l (SAVE_MIRROR_RECORD_BASE + SramSaveRecord.start_magic),x
  INY
  INY
  INX
  DEC.w RAM_MENU_BYTE_COUNTER & $FFFF
  BNE Save_PackStoryNibbles_NextPair
  RTS

; Copy six bytes for each of the three actor headers.
Save_CopyPartyActorHeaders:
  LDY.w #SAVE_ACTOR1_HEADER_NEAR
  JSR.w (Save_CopyActorHeader & $FFFF)
  LDY.w #SAVE_ACTOR2_HEADER_NEAR
  JSR.w (Save_CopyActorHeader & $FFFF)
  LDY.w #SAVE_ACTOR3_HEADER_NEAR
  JSR.w (Save_CopyActorHeader & $FFFF)
  RTS

; Copy three controller-configuration bytes to both 30:6000+X and 30:7000+X, advancing the SRAM
; cursor three bytes. Temporarily select DB=00 for the configuration reads, then restore DB.
; Requires M8/X16.
Save_CopyControllerConfiguration:
  PHB
  LDA.b #$00
  PHA
  PLB
  LDA.b #SAVE_PARTY_MEMBER_COUNT
  LDY.w #$0000

Save_CopyControllerConfiguration_NextByte:
  XBA
  LDA.w RAM_BUTTON_CONFIGURATION & $FFFF,y
  STA.l (SAVE_PRIMARY_RECORD_BASE + SramSaveRecord.start_magic),x
  STA.l (SAVE_MIRROR_RECORD_BASE + SramSaveRecord.start_magic),x
  INX
  INY
  XBA
  DEC
  BNE Save_CopyControllerConfiguration_NextByte
  PLB
  RTS

; Choose the first D9/DA/DB control byte with bit 80 set, falling back to 01 if none qualifies.
; Store its low nibble to both SRAM copies at X and advance X once.
Save_CopyControlledPartyMask:
  LDA.b RAM_CONTROLLED_CHARACTERS & $FF
  BIT.b #$80
  BNE Save_CopyControlledPartyMask_StoreMask
  LDA.b (RAM_CONTROLLED_CHARACTERS + $01) & $FF
  BIT.b #$80
  BNE Save_CopyControlledPartyMask_StoreMask
  LDA.b (RAM_CONTROLLED_CHARACTERS + $02) & $FF
  BIT.b #$80
  BNE Save_CopyControlledPartyMask_StoreMask
  LDA.b #$01

Save_CopyControlledPartyMask_StoreMask:
  AND.b #$0F
  STA.l (SAVE_PRIMARY_RECORD_BASE + SramSaveRecord.start_magic),x
  STA.l (SAVE_MIRROR_RECORD_BASE + SramSaveRecord.start_magic),x
  INX
  RTS

; Copy seventeen bytes DB:A23E..A24E to both SRAM copies, advancing X seventeen bytes and leaving
; Y=17. The hidden accumulator byte owns the loop count; requires M8/X16 and the menu WRAM bank.
Save_CopyMenuConfigA23E:
  LDY.w #$0000
  LDA.b #SAVE_MENU_CONFIG_A23E_BYTES

Save_CopyMenuConfigA23E_NextByte:
  XBA
  LDA.w SavedMenuConfiguration.accent_colors,y
  STA.l (SAVE_PRIMARY_RECORD_BASE + SramSaveRecord.start_magic),x
  STA.l (SAVE_MIRROR_RECORD_BASE + SramSaveRecord.start_magic),x
  INX
  INY
  XBA
  DEC
  BNE Save_CopyMenuConfigA23E_NextByte
  RTS

; Copy twelve bytes DB:A24F..A25A to both SRAM copies, advancing X twelve bytes. The final source
; byte overlaps the return-exit word; the subsequent counter writer overwrites the corresponding
; payload position. Preserve this actual span rather than assuming the two load helpers have equal
; lengths.
Save_CopyMenuConfigA24FSpan:
  LDY.w #$0000
  LDA.b #SAVE_MENU_CONFIG_A24F_SERIALIZED_BYTES

Save_CopyMenuConfigA24FSpan_NextByte:
  XBA
  LDA.w SavedMenuConfiguration.backdrop_selectors,y
  STA.l (SAVE_PRIMARY_RECORD_BASE + SramSaveRecord.start_magic),x
  STA.l (SAVE_MIRROR_RECORD_BASE + SramSaveRecord.start_magic),x
  INX
  INY
  XBA
  DEC
  BNE Save_CopyMenuConfigA24FSpan_NextByte
  RTS

; Append A25A as a little-endian word to both copies.
Save_CopyReturnExitId:
  REP #$20
  LDA.w RAM_SAVE_RETURN_EXIT_ID & $FFFF
  STA.l (SAVE_PRIMARY_RECORD_BASE + SramSaveRecord.start_magic),x
  STA.l (SAVE_MIRROR_RECORD_BASE + SramSaveRecord.start_magic),x
  INX
  INX
  SEP #$20
  RTS

; Copy six bytes from DB:Y to both SRAM copies at X, advancing both cursors six bytes.
; Save_CopyPartyActorHeaders supplies the three live party bases; the hidden accumulator byte owns
; the M8 loop count.
Save_CopyActorHeader:
  LDA.b #SAVE_ACTOR_HEADER_BYTES

Save_CopyActorHeader_NextByte:
  XBA
  LDA.w $0000,y
  STA.l (SAVE_PRIMARY_RECORD_BASE + SramSaveRecord.start_magic),x
  STA.l (SAVE_MIRROR_RECORD_BASE + SramSaveRecord.start_magic),x
  INY
  INX
  XBA
  DEC
  BNE Save_CopyActorHeader_NextByte
  RTS

; Compute X = selected slot * 0400.
Save_SelectedSlotOffset:
  REP #$20
  LDA.w RAM_SAVE_SELECTED_SLOT & $FFFF
  AND.w #$00FF
  XBA
  ASL
  ASL
  TAX
  SEP #$20
  RTS

SaveMenu_ClearSelectedSlotHighlight:
  LDA.b #$00
  STA.w $A1CB
  BRA SaveMenu_UpdateSelectedSlotHighlight

; Set palette bits 18 in the high bytes of the selected slot rectangle, clearing the previous 1C
; palette bits. Width and height include a two-cell border; row stride is 40 bytes. Skip the C02AF2
; transfer only in menu mode 6, set update bit 02 and return long.
SaveMenu_HighlightSelectedSlot:
  LDA.b #SAVE_FILE_HIGHLIGHT_PALETTE_BITS
  STA.w SaveHighlightWork.palette_bits

SaveMenu_UpdateSelectedSlotHighlight:
  REP #$20
  LDA.w RAM_SAVE_SELECTED_SLOT & $FFFF
  AND.w #$00FF
  ASL
  ASL
  TAX
  LDA.w (SAVE_FILE_HIGHLIGHT_RECORDS_NEAR + SaveHighlightDescriptor.tilemap_offset),x
  PHA
  LDA.w (SAVE_FILE_HIGHLIGHT_RECORDS_NEAR + SaveHighlightDescriptor.rows),x
  STA.w SaveMenuRenderControl.highlight_dimensions
  SEP #$20
  LDA.w SaveMenuRenderControl.highlight_dimensions
  INC
  INC
  STA.w SaveMenuRenderControl.highlight_rows
  PLX

SaveMenu_UpdateSelectedSlotHighlight_NextRow:
  LDA.w (SaveMenuRenderControl.highlight_dimensions + 1)
  INC
  INC
  STA.w SaveMenuRenderControl.highlight_columns
  PHX

SaveMenu_UpdateSelectedSlotHighlight_NextCell:
  LDA.w (SAVE_MENU_TILEMAP_NEAR + 1),x
  AND.b #SAVE_FILE_HIGHLIGHT_KEEP_MASK
  ORA.w SaveHighlightWork.palette_bits
  STA.w (SAVE_MENU_TILEMAP_NEAR + 1),x
  INX
  INX
  DEC.w SaveMenuRenderControl.highlight_columns
  BNE SaveMenu_UpdateSelectedSlotHighlight_NextCell
  REP #$20
  PLA
  CLC
  ADC.w #SAVE_MENU_TILEMAP_ROW_BYTES
  TAX
  SEP #$20
  DEC.w SaveMenuRenderControl.highlight_rows
  BNE SaveMenu_UpdateSelectedSlotHighlight_NextRow
  LDA.w RAM_MENU_MODE & $FFFF
  CMP.b #SAVE_MENU_INITIAL_FILE_MODE
  BEQ SaveMenu_UpdateSelectedSlotHighlight_RequestUpload
  JSL.l Menu_PlaySound4PreservingALong

SaveMenu_UpdateSelectedSlotHighlight_RequestUpload:
  LDA.b #SAVE_MENU_TILEMAP_UPDATE_BIT
  TSB.w RAM_MENU_UPDATE_FLAGS & $FFFF
  RTL

; Select the indexed slot's primary/mirror offset and expose whether both copies are invalid.
Save_SelectSlotAndCheckValidity:
  LDA.w RAM_SAVE_COPY_INVALID_FLAGS & $FFFF
  STA.w RAM_SAVE_COPY_FLAGS_WORK & $FFFF
  LDA.w RAM_SAVE_SELECTED_SLOT & $FFFF
  PHA
  REP #$20
  AND.w #$00FF
  XBA
  ASL
  ASL
  TAX
  SEP #$20
  PLA
  BEQ Save_SelectSlotAndCheckValidity_SelectCopy

Save_SelectSlotAndCheckValidity_ShiftCopyFlags:
  LSR.w RAM_SAVE_COPY_FLAGS_WORK & $FFFF
  LSR.w RAM_SAVE_COPY_FLAGS_WORK & $FFFF
  DEC
  BNE Save_SelectSlotAndCheckValidity_ShiftCopyFlags

Save_SelectSlotAndCheckValidity_SelectCopy:
  LDA.w RAM_SAVE_COPY_FLAGS_WORK & $FFFF
  BIT.b #SAVE_PRIMARY_INVALID_BIT
  BEQ Save_SelectSlotAndCheckValidity_Return
  BIT.b #SAVE_MIRROR_INVALID_BIT
  BNE Save_SelectSlotAndCheckValidity_MarkInvalid
  REP #$20
  TXA
  CLC
  ADC.w #$1000
  TAX
  SEP #$20
  BRA Save_SelectSlotAndCheckValidity_Return

Save_SelectSlotAndCheckValidity_MarkInvalid:
  LDA.b #SAVE_OPERATION_INVALID_BIT
  TSB.w RAM_MENU_OPERATION_FLAGS & $FFFF

Save_SelectSlotAndCheckValidity_Return:
  RTS

; Copy 128 bytes from $306000+X into DB:Y, advancing both indexes. Called for CC00 and the three
; E180/E380/E580 stat blocks; X already includes the selected primary/mirror displacement.
Load_Copy128Bytes:
  LDA.b #$80
Load_Copy128Bytes_NextByte:
  XBA
  LDA.l SAVE_PRIMARY_RECORD_BASE,x
  STA.w $0000,y
  INX
  INY
  XBA
  DEC
  BNE Load_Copy128Bytes_NextByte
  RTS

; Expand 128 SRAM bytes from $306000+X into 256 DB:Y bytes. Each high nibble becomes the even
; destination, then the low nibble the odd destination. Captured destination is 7ECF00.
Load_UnpackStoryNibbles:
  LDA.b #$80
Load_UnpackStoryNibbles_NextByte:
  XBA
  LDA.l SAVE_PRIMARY_RECORD_BASE,x
  PHA
  LSR
  LSR
  LSR
  LSR
  STA.w $0000,y
  INY
  PLA
  AND.b #$0F
  STA.w $0000,y
  INY
  INX
  XBA
  DEC
  BNE Load_UnpackStoryNibbles_NextByte
  RTS

; Restore six bytes for each party actor at DB:E000/E200/E400. Advance X by 18 while destinations
; advance by the $0200 actor stride. These headers are separate from the three 128-byte stat blocks.
Load_CopyPartyActorHeaders:
  LDY.w #SAVE_ACTOR1_HEADER_NEAR
  LDA.b #$03
  STA.w RAM_MENU_BYTE_COUNTER & $FFFF
Load_CopyPartyActorHeaders_NextActor:
  LDA.b #$06
  PHY
Load_CopyPartyActorHeaders_NextByte:
  XBA
  LDA.l SAVE_PRIMARY_RECORD_BASE,x
  STA.w $0000,y
  INX
  INY
  XBA
  DEC
  BNE Load_CopyPartyActorHeaders_NextByte
  REP #$20
  PLA
  CLC
  ADC.w #$0200
  TAY
  SEP #$20
  DEC.w RAM_MENU_BYTE_COUNTER & $FFFF
  BNE Load_CopyPartyActorHeaders_NextActor
  RTS

; Temporarily set DB=0 and copy three saved controller-configuration bytes to $00EE..$00F0. Restore
; DB before returning.
Load_RestoreControllerConfig:
  PHB
  LDA.b #$00
  PHA
  PLB
  LDY.w #$0000
  LDA.b #$03
Load_RestoreControllerConfig_NextByte:
  XBA
  LDA.l SAVE_PRIMARY_RECORD_BASE,x
  STA.w RAM_BUTTON_CONFIGURATION & $FFFF,y
  INX
  INY
  XBA
  DEC
  BNE Load_RestoreControllerConfig_NextByte
  PLB
  RTS

; Skip file/latest counters at record+$2B7/$2B8, then restore the word at record+$2B9 to $000108.
; The high byte remains semantically unresolved.
Load_RestoreRoomContext:
  INX
  INX
  REP #$20
  LDA.l SAVE_PRIMARY_RECORD_BASE,x
  STA.l (RAM_RETURN_EXIT_ID & $FFFF)
  SEP #$20
  RTS

; Restore record+$298 into direct-page D9 and clear DA/DB, assigning the saved party-control mask to
; the first controller entry. This does not restore separate active mappings for the other
; controllers.
Load_RestorePartyControl:
  LDA.l SAVE_PRIMARY_RECORD_BASE,x
  INX
  STA.b RAM_CONTROLLED_CHARACTERS & $FF
  STZ.b (RAM_CONTROLLED_CHARACTERS + $01) & $FF
  STZ.b (RAM_CONTROLLED_CHARACTERS + $02) & $FF
  RTS

; Copy the 17 saved bytes at record+$299..$2A9 into DB:A23E..A24E, advancing X. Individual field
; meanings remain unresolved.
Load_RestoreMenuConfigA23E:
  LDY.w #$0000
  LDA.b #$11
Load_RestoreMenuConfigA23E_NextByte:
  XBA
  LDA.l SAVE_PRIMARY_RECORD_BASE,x
  STA.w SavedMenuConfiguration.accent_colors,y
  INX
  INY
  XBA
  DEC
  BNE Load_RestoreMenuConfigA23E_NextByte
  RTS

; Copy eight saved bytes at record+$2AC..$2B3 into DB:A24F..A256, advancing X. The following three
; configuration bytes use C75948.
Load_RestoreMenuConfigA24F:
  LDY.w #$0000
  LDA.b #$08
Load_RestoreMenuConfigA24F_NextByte:
  XBA
  LDA.l SAVE_PRIMARY_RECORD_BASE,x
  STA.w SavedMenuConfiguration.backdrop_selectors,y
  INX
  INY
  XBA
  DEC
  BNE Load_RestoreMenuConfigA24F_NextByte
  RTS

; Restore the word at record+$2AA into A25A and advance X by two. The reset-continue record restores
; exit $006D.
Load_RestoreReturnExitId:
  REP #$20
  LDA.l SAVE_PRIMARY_RECORD_BASE,x
  STA.w RAM_SAVE_RETURN_EXIT_ID & $FFFF
  SEP #$20
  INX
  INX
  RTS

; Copy the selected record's stored checksum word (X = record offset + 1) into DB:A23C. This is
; separate from the running checksum scratch at A173.
Load_RememberPayloadChecksum:
  REP #$20
  LDA.l SAVE_PRIMARY_RECORD_BASE,x
  STA.w RAM_LOADED_SAVE_CHECKSUM & $FFFF
  SEP #$20
  RTS

; Copy three saved bytes at record+$2B4..$2B6 into DB:A257..A259, advancing X to the two counter
; bytes.
Load_RestoreMenuConfigA257:
  LDY.w #$0000
  LDA.b #$03
Load_RestoreMenuConfigA257_NextByte:
  XBA
  LDA.l SAVE_PRIMARY_RECORD_BASE,x
  STA.w SavedMenuConfiguration.range_a257,y
  INX
  INY
  XBA
  DEC
  BNE Load_RestoreMenuConfigA257_NextByte
  RTS

; Set CGRAM address 19 and write six ROM bytes D2DBF0..D2DBF5, replacing palette entries 25..27.
; Requires M8/X16 and returns long; the static colors do not establish a visual theme name.
SaveMenu_UploadPaletteEntries25To27:
  LDA.b #SAVE_FILE_LABEL_CGRAM_INDEX
  STA.l CGADD
  LDA.b #$00
  XBA
  LDA.b #SAVE_FILE_LABEL_PALETTE_OFFSET
  TAX
  LDA.b #SAVE_FILE_LABEL_PALETTE_BYTES

SaveMenu_UploadPaletteEntries25To27_NextByte:
  XBA
  LDA.l MenuBg2PaletteTriplet0,x
  STA.l CGDATA
  INX
  XBA
  DEC
  BNE SaveMenu_UploadPaletteEntries25To27_NextByte
  RTL

; Validate all save copies, then build and render each of four file rows with level/name/HP and
; location/counter text. Shift the per-copy flags between files, leave the menu row index at four,
; and clear update bit 02. Returns long.
SaveMenu_BuildFileRows:
  LDA.b #$00
  STA.w RAM_MENU_ITEM_INDEX & $FFFF
  JSR.w (Save_ValidateAllCopies & $FFFF)
  LDA.w RAM_SAVE_COPY_INVALID_FLAGS & $FFFF
  STA.w RAM_SAVE_COPY_FLAGS_WORK & $FFFF

; Build and submit two rows per slot. Advance through two copy-validity bits per slot and clear the
; tilemap-update request after the final slot.
;
; Pseudocode:
; ```c
; do {
;   render_name_and_hp_line();
;   render_location_and_counter_line();
;   copy_flags >>= 2;
;   slot++;
; } while (slot != SAVE_SLOT_COUNT);
; clear_save_tilemap_request();
; ```
SaveMenu_RenderSlotRows:
  STZ.w SaveMenuRenderControl.row_state
  JSR.w (SaveList_AppendStoredBoyLevel & $FFFF)
  JSR.w (SaveList_AppendNameOrEmptyText & $FFFF)
  JSR.w (Menu_AppendLineBreak & $FFFF)
  JSR.w (Menu_AppendTwoSpaces & $FFFF)
  JSR.w (Menu_AppendSpace & $FFFF)
  STZ.w RAM_SAVE_PREVIEW_PARTY_INDEX & $FFFF
  JSR.w (SavePreview_AppendStoredHpValues & $FFFF)
  LDY.w #$0000
  STY.w SaveMenuRenderControl.vram_stride
  JSR.w (SaveMenu_RenderFileRow & $FFFF)
  LDX.w #$0000
  LDA.b #$05
  JSR.w (Menu_AppendTextColumnPosition & $FFFF)
  JSR.w (SavePreview_AppendStoredLocationName & $FFFF)
  JSR.w (Menu_AppendLineBreak & $FFFF)
  LDA.b #$03
  JSR.w (Menu_AppendTextColumnPosition & $FFFF)
  JSR.w (Menu_AppendSpace & $FFFF)
  JSR.w (SavePreview_AppendFileCounter & $FFFF)
  LDY.w #SAVE_FILE_SECOND_LINE_VRAM_DELTA
  STY.w SaveMenuRenderControl.vram_stride
  JSR.w (SaveMenu_RenderFileRow & $FFFF)
  LSR.w RAM_SAVE_COPY_FLAGS_WORK & $FFFF
  LSR.w RAM_SAVE_COPY_FLAGS_WORK & $FFFF
  INC.w RAM_MENU_ITEM_INDEX & $FFFF
  LDA.b #SAVE_SLOT_COUNT
  CMP.w RAM_MENU_ITEM_INDEX & $FFFF
  BNE SaveMenu_RenderSlotRows
  LDA.b #SAVE_MENU_TILEMAP_UPDATE_BIT
  TRB.w RAM_MENU_UPDATE_FLAGS & $FFFF
  RTL

; Append control byte 5C followed by twice the input byte to DB:9C00+X. Table C01A22 entry 9 selects
; C01893, which reads the parameter byte and calls C018FB to set buffered glyph count A1CE and the
; saved glyph-buffer index A173. The position is an absolute glyph column, not a relative space
; count or pixel distance.
Menu_AppendTextColumnPosition:
  ASL
  STA.w (SAVE_MENU_TEXT_STAGING_NEAR + 1),x
  LDA.b #SAVE_MENU_PADDING_COMMAND
  STA.w SAVE_MENU_TEXT_STAGING_NEAR,x
  INX
  INX
  RTS

; Reset the text destination cursor to zero. Append the stored boy level label/value only when the
; current low two copy-flag bits are not both set; otherwise return with an empty row.
SaveList_AppendStoredBoyLevel:
  LDX.w #$0000
  LDA.w RAM_SAVE_COPY_FLAGS_WORK & $FFFF
  AND.b #SAVE_COPY_INVALID_PAIR_MASK
  CMP.b #SAVE_COPY_INVALID_PAIR_MASK
  BEQ SaveList_AppendStoredBoyLevel_Return
  JSR.w (SaveList_AppendBoyLevelLabelAndValue & $FFFF)

SaveList_AppendStoredBoyLevel_Return:
  RTS

; When the current low two copy-flag bits permit, convert selected saved current and maximum HP to
; decimal glyphs and append two three-position values separated by slash glyph C1. Uses the stored
; 80-byte stat stride and the shared thirteen-byte decimal scratch.
SavePreview_AppendStoredHpValues:
  LDA.w RAM_SAVE_COPY_FLAGS_WORK & $FFFF
  AND.b #SAVE_COPY_INVALID_PAIR_MASK
  CMP.b #SAVE_COPY_INVALID_PAIR_MASK
  BEQ SavePreview_AppendStoredHpValues_Return
  JSR.w (SavePreview_GetStoredCurrentHp & $FFFF)
  JSR.w (Menu_FormatWordDecimalGlyphs & $FFFF)
  JSR.w (Menu_AppendThreeDigitGlyphs & $FFFF)
  LDA.b #SAVE_MENU_SLASH_GLYPH
  STA.w SAVE_MENU_TEXT_STAGING_NEAR,x
  INX
  JSR.w (SavePreview_GetStoredMaxHp & $FFFF)
  JSR.w (Menu_FormatWordDecimalGlyphs & $FFFF)
  JSR.w (Menu_AppendThreeDigitGlyphs & $FFFF)

SavePreview_AppendStoredHpValues_Return:
  RTS

; Append decimal scratch positions +8, +9 and +10 at DB:9C00+X. Replace an unset leading position
; with glyph 80; fall through via the two-digit helper for the last two positions. Requires the
; preceding decimal conversion and M8/X16.
Menu_AppendThreeDigitGlyphs:
  LDA.w (RAM_MENU_DECIMAL_GLYPHS + $08) & $FFFF
  BNE Menu_AppendThreeDigitGlyphs_StoreHundreds
  LDA.b #SAVE_MENU_SPACE_GLYPH
  STA.w SAVE_MENU_TEXT_STAGING_NEAR,x
  BRA Menu_AppendThreeDigitGlyphs_AppendTrailingDigits

Menu_AppendThreeDigitGlyphs_StoreHundreds:
  STA.w SAVE_MENU_TEXT_STAGING_NEAR,x

Menu_AppendThreeDigitGlyphs_AppendTrailingDigits:
  INX
  JSR.w (Menu_AppendTwoDigitGlyphs & $FFFF)
  RTS

; When marker flags permit, combine the low story nibble at record +101 with the high nibble at +102
; to select a pointer at CA0B82. Append a space and the zero-terminated CA text to 7E:9C00,
; restoring DB. This identifies the saved story location, not the currently visited room.
SavePreview_AppendStoredLocationName:
  LDA.w RAM_SAVE_COPY_FLAGS_WORK & $FFFF
  AND.b #SAVE_COPY_INVALID_PAIR_MASK
  CMP.b #SAVE_COPY_INVALID_PAIR_MASK
  BEQ SavePreview_AppendStoredLocationName_Return

; Preserve caller output X while locating the selected SRAM record. Combine low nibble at
; record+0101 with high nibble at+0102 into an eight-bit text index, double it and read the word
; pointer from CA:0B82. Restore output X, preserve/select DB=CA, append leading 80 and the
; zero-terminated text to 7E9C00+X, then restore DB. This direct dispatch entry starts after the
; earlier validity guard and therefore requires an already admitted selected file. It appends no
; terminator byte.
SavePreview_AppendStoredLocationText:
  PHX
  REP #$20
  JSR.w (SavePreview_SelectRecordOffset & $FFFF)
  SEP #$20
  LDA.b #$00
  XBA
  LDA.l ((SAVE_PRIMARY_RECORD_BASE + SramSaveRecord.packed_story_nibbles) + 126),x
  AND.b #$0F
  ASL
  ASL
  ASL
  ASL
  STA.w RAM_MENU_VALUE_WORK & $FFFF
  LDA.l ((SAVE_PRIMARY_RECORD_BASE + SramSaveRecord.packed_story_nibbles) + 127),x
  AND.b #$F0
  LSR
  LSR
  LSR
  LSR
  CLC
  ADC.w RAM_MENU_VALUE_WORK & $FFFF
  ASL
  TAY
  PLX
  PHB
  LDA.b #bank(LocationAndFieldMessagePointers)
  PHA
  PLB
  REP #$20
SavePreview_ReadStoredLocationPointer:
  LDA.w (LocationAndFieldMessagePointers[0].offset & $FFFF),y
  TAY
  SEP #$20
  LDA.b #SAVE_MENU_SPACE_GLYPH
  STA.l SAVE_MENU_TEXT_STAGING_WRAM,x
  INX

SavePreview_CopyStoredLocationGlyphs:
  LDA.w SAVE_LOCATION_TEXT_CURSOR_ORIGIN,y
  BEQ SavePreview_FinishStoredLocationAppend
  STA.l SAVE_MENU_TEXT_STAGING_WRAM,x
  INX
  INY
  BRA SavePreview_CopyStoredLocationGlyphs

SavePreview_FinishStoredLocationAppend:
  PLB

SavePreview_AppendStoredLocationName_Return:
  RTS

; Reset output X to 0 and fall through SavePreview_AppendFileCounter. Invalid copy flags 03 return
; without a counter; otherwise read selected record+02B7 masked to 7F, append the prefix and two
; decimal glyphs. This entry clears no whole output buffer; the appended text owns only its written
; extent.
SavePreview_WriteFileCounterAtStart:
  LDX.w #$0000

; For a valid selected file, read record+$2B7, mask to seven bits, and append its two-digit save
; counter. This capture previews existing counter 1 before saving counter 2.
SavePreview_AppendFileCounter:
  LDA.w RAM_SAVE_COPY_FLAGS_WORK & $FFFF
  AND.b #SAVE_COPY_INVALID_PAIR_MASK
  CMP.b #SAVE_COPY_INVALID_PAIR_MASK
  BEQ SavePreview_AppendFileCounter_Return
  PHX
  REP #$20
  JSR.w (SavePreview_SelectRecordOffset & $FFFF)
  LDA.l (SAVE_PRIMARY_RECORD_BASE + SramSaveRecord.file_counter),x
  AND.w #SAVE_PREVIEW_COUNTER_MASK
  TAY
  SEP #$20
  PLX
  JSR.w (Menu_AppendSpace & $FFFF)
  JSR.w (Menu_AppendTwoDigitNumber & $FFFF)

SavePreview_AppendFileCounter_Return:
  RTS

; Append the shared 5C command with input 5, then append either the stored boy name or the five-byte
; empty-file text according to the low two copy flags. Stored names remain bounded by twelve bytes
; and a zero terminator.
SaveList_AppendNameOrEmptyText:
  LDA.b #$05
  JSR.w (Menu_AppendTextColumnPosition & $FFFF)
  LDA.w RAM_SAVE_COPY_FLAGS_WORK & $FFFF
  AND.b #SAVE_COPY_INVALID_PAIR_MASK
  CMP.b #SAVE_COPY_INVALID_PAIR_MASK
  BNE SaveList_AppendStoredBoyName
  TXY
  LDX.w #$0000
  LDA.b #$05

SaveList_AppendNameOrEmptyText_CopyEmptyByte:
  XBA
  LDA.l SaveEmptyFileText.text,x
  STA.w SAVE_MENU_TEXT_STAGING_NEAR,y
  INY
  INX
  XBA
  DEC
  BNE SaveList_AppendNameOrEmptyText_CopyEmptyByte
  TYX
  BRA SaveList_AppendNameOrEmptyText_Return

; Valid-file branch of row construction: append the first stored name from record+$03, bounded by 12
; bytes or zero. Other branch renders the existing empty-file text.
SaveList_AppendStoredBoyName:
  REP #$20
  PHX
  JSR.w (SavePreview_SelectRecordOffset & $FFFF)
  SEP #$20
  PLY
  LDA.b #SAVE_CHARACTER_NAME_BYTES

SaveList_AppendStoredBoyName_NextByte:
  XBA
  LDA.l (SAVE_PRIMARY_RECORD_BASE + SramSaveRecord.party_inventory),x
  BEQ SaveList_AppendStoredBoyName_RestoreCursor
  STA.w SAVE_MENU_TEXT_STAGING_NEAR,y
  INX
  INY
  XBA
  DEC
  BNE SaveList_AppendStoredBoyName_NextByte

SaveList_AppendStoredBoyName_RestoreCursor:
  TYX

SaveList_AppendNameOrEmptyText_Return:
  RTS

; Append a space and level marker A6, set the preview party index to boy, then fall through to the
; stored level value formatter. The destination X remains the text cursor, independent of the
; selected SRAM offset.
SaveList_AppendBoyLevelLabelAndValue:
  JSR.w (Menu_AppendSpace & $FFFF)
  LDA.b #SAVE_MENU_LEVEL_LABEL_GLYPH
  STA.w SAVE_MENU_TEXT_STAGING_NEAR,x
  STZ.w RAM_SAVE_PREVIEW_PARTY_INDEX & $FFFF

; Obtain the selected stored character level plus one, then fall through into the shared two-digit
; glyph appender.
SavePreview_AppendLevelValue:
  INX
  JSR.w (SavePreview_GetStoredLevel & $FFFF)

; Convert unsigned Y into decimal glyph scratch and append its last two positions, using blank
; padding for an absent tens digit. Shared by stored levels, HP portions and save counters.
Menu_AppendTwoDigitNumber:
  JSR.w (Menu_FormatWordDecimalGlyphs & $FFFF)

; Append decimal scratch +9/+10 at DB:9C00+X, substituting space glyph 80 only for an unset leading
; position. Advance X twice; the formatter already supplies the final zero glyph for value zero.
Menu_AppendTwoDigitGlyphs:
  LDA.w (RAM_MENU_DECIMAL_GLYPHS + $09) & $FFFF
  BNE Menu_AppendTwoDigitGlyphs_StoreTens
  LDA.b #SAVE_MENU_SPACE_GLYPH
  STA.w SAVE_MENU_TEXT_STAGING_NEAR,x
  BRA Menu_AppendTwoDigitGlyphs_AppendUnits

Menu_AppendTwoDigitGlyphs_StoreTens:
  STA.w SAVE_MENU_TEXT_STAGING_NEAR,x

Menu_AppendTwoDigitGlyphs_AppendUnits:
  INX
  LDA.w (RAM_MENU_DECIMAL_GLYPHS + $0A) & $FFFF
  STA.w SAVE_MENU_TEXT_STAGING_NEAR,x
  INX
  RTS

; Resolve the selected valid save offset and count restored seed nibbles through C02A14. Returns Y
; for the Mana Power field; this is not a party-member count.
SavePreview_GetStoredManaPower:
  REP #$20
  PHX
  JSR.w (SavePreview_SelectRecordOffset & $FFFF)
  SEP #$20
  JSL.l Save_CountRestoredManaSeeds
  PLX
  RTS

; Read selected record+$104 + partyIndex*$80, increment the low byte and return the displayed level
; in Y. The word load also touches HP's low byte, which the $00FF mask discards.
SavePreview_GetStoredLevel:
  REP #$20
  PHX
  JSR.w (SavePreview_SelectRecordOffset & $FFFF)
  STX.w RAM_MENU_COUNT_OR_OFFSET & $FFFF
  LDA.w RAM_SAVE_PREVIEW_PARTY_INDEX & $FFFF
  AND.w #$00FF
  XBA
  LSR
  CLC
  ADC.w RAM_MENU_COUNT_OR_OFFSET & $FFFF
  TAX
  LDA.l ((SAVE_PRIMARY_RECORD_BASE + SramSaveRecord.character_1) + SavePreviewStatsFields.level),x
  INC
  AND.w #$00FF
  PLX
  TAY
  SEP #$20
  RTS

; Return Y from the word at selected record+$105 + partyIndex*$80; captured existing boy save has 59
; HP.
SavePreview_GetStoredCurrentHp:
  REP #$20
  PHX
  JSR.w (SavePreview_SelectRecordOffset & $FFFF)
  STX.w RAM_MENU_COUNT_OR_OFFSET & $FFFF
  LDA.w RAM_SAVE_PREVIEW_PARTY_INDEX & $FFFF
  AND.w #$00FF
  XBA
  LSR
  CLC
  ADC.w RAM_MENU_COUNT_OR_OFFSET & $FFFF
  TAX
  LDA.l ((SAVE_PRIMARY_RECORD_BASE + SramSaveRecord.character_1) + SavePreviewStatsFields.current_hp),x
  PLX
  TAY
  SEP #$20
  RTS

; Return Y from selected record+$107 + partyIndex*$80; this addresses stored stats, not the live
; $0200-byte actor stride.
SavePreview_GetStoredMaxHp:
  REP #$20
  PHX
  JSR.w (SavePreview_SelectRecordOffset & $FFFF)
  STX.w RAM_MENU_COUNT_OR_OFFSET & $FFFF
  LDA.w RAM_SAVE_PREVIEW_PARTY_INDEX & $FFFF
  AND.w #$00FF
  XBA
  LSR
  CLC
  ADC.w RAM_MENU_COUNT_OR_OFFSET & $FFFF
  TAX
  LDA.l ((SAVE_PRIMARY_RECORD_BASE + SramSaveRecord.character_1) + SavePreviewStatsFields.maximum_hp),x
  PLX
  TAY
  SEP #$20
  RTS

; Return the zero-extended byte at selected record +109+80*preview-party-index in Y. Preserve X, use
; the shared offset scratch, and finish M8. The M16 read also touches the next byte, which mask 00FF
; discards.
SavePreview_GetStoredCurrentMp:
  REP #$20
  PHX
  JSR.w (SavePreview_SelectRecordOffset & $FFFF)
  STX.w RAM_MENU_COUNT_OR_OFFSET & $FFFF
  LDA.w RAM_SAVE_PREVIEW_PARTY_INDEX & $FFFF
  AND.w #$00FF
  XBA
  LSR
  CLC
  ADC.w RAM_MENU_COUNT_OR_OFFSET & $FFFF
  TAX
  LDA.l ((SAVE_PRIMARY_RECORD_BASE + SramSaveRecord.character_1) + SavePreviewStatsFields.current_mp),x
  AND.w #$00FF
  PLX
  TAY
  SEP #$20
  RTS

; Return the zero-extended byte at selected record +10A+80*preview-party-index in Y. Preserve X, use
; the shared offset scratch, and finish M8. The M16 read touches one discarded following byte.
SavePreview_GetStoredMaxMp:
  REP #$20
  PHX
  JSR.w (SavePreview_SelectRecordOffset & $FFFF)
  STX.w RAM_MENU_COUNT_OR_OFFSET & $FFFF
  LDA.w RAM_SAVE_PREVIEW_PARTY_INDEX & $FFFF
  AND.w #$00FF
  XBA
  LSR
  CLC
  ADC.w RAM_MENU_COUNT_OR_OFFSET & $FFFF
  TAX
  LDA.l ((SAVE_PRIMARY_RECORD_BASE + SramSaveRecord.character_1) + SavePreviewStatsFields.maximum_mp),x
  AND.w #$00FF
  PLX
  TAY
  SEP #$20
  RTS

; Initialize flags; run marker, mirror-comparison and checksum passes.
Save_ValidateAllCopies:
  STZ.w RAM_SAVE_COPY_INVALID_FLAGS & $FFFF
  STZ.w RAM_SAVE_COPY_FLAGS_WORK & $FFFF
  JSR.w (Save_CheckAllRecordMarkers & $FFFF)
  JSR.w (Save_ComparePrimaryAndMirror & $FFFF)
  JSR.w (Save_CheckAllRecordChecksums & $FFFF)
  RTS

; Visit four 400-byte slots and their 1000-byte-offset mirrors, calling the C5/3A record-marker
; checker for all eight copies. Accumulate marker bits in the work flag byte; each slot advances
; from its saved base, not the mirror cursor.
Save_CheckAllRecordMarkers:
  LDA.b #SAVE_SLOT_COUNT
  STA.w RAM_MENU_BYTE_COUNTER & $FFFF
  LDX.w #$0000

Save_CheckAllRecordMarkers_NextSlot:
  PHX
  PHX
  JSR.w (Save_CheckRecordMarkers & $FFFF)
  REP #$20
  PLA
  CLC
  ADC.w #SAVE_MIRROR_DISPLACEMENT
  TAX
  SEP #$20
  JSR.w (Save_CheckRecordMarkers & $FFFF)
  REP #$20
  PLA
  CLC
  ADC.w #SAVE_SLOT_BYTES
  TAX
  SEP #$20
  DEC.w RAM_MENU_BYTE_COUNTER & $FFFF
  BNE Save_CheckAllRecordMarkers_NextSlot
  RTS

; Check C5/3A record markers and accumulate one invalid-copy bit.
Save_CheckRecordMarkers:
  LDA.l (SAVE_PRIMARY_RECORD_BASE + SramSaveRecord.start_magic),x
  CMP.b #SAVE_START_MAGIC
  BNE Save_CheckRecordMarkers_RecordInvalid
  LDA.l (SAVE_PRIMARY_RECORD_BASE + SramSaveRecord.end_magic),x
  CMP.b #SAVE_END_MAGIC
  BEQ Save_CheckRecordMarkers_RecordValid

Save_CheckRecordMarkers_RecordInvalid:
  SEC
  ROR.w RAM_SAVE_COPY_FLAGS_WORK & $FFFF
  BRA Save_CheckRecordMarkers_Return

Save_CheckRecordMarkers_RecordValid:
  CLC
  ROR.w RAM_SAVE_COPY_FLAGS_WORK & $FFFF

Save_CheckRecordMarkers_Return:
  RTS

; Visit four 400-byte slot bases and validate the primary/mirror pair for each. Preserve the base
; around each pair because the pair helper advances X through both copies; finish after all eight
; copy decisions.
Save_CheckAllRecordChecksums:
  LDX.w #$0000
  LDA.b #SAVE_SLOT_COUNT
  STA.w RAM_MENU_BYTE_COUNTER & $FFFF

Save_CheckAllRecordChecksums_NextSlot:
  PHX
  JSR.w (Save_CheckRecordPairChecksums & $FFFF)
  REP #$20
  PLA
  CLC
  ADC.w #SAVE_SLOT_BYTES
  TAX
  SEP #$20
  DEC.w RAM_MENU_BYTE_COUNTER & $FFFF
  BNE Save_CheckAllRecordChecksums_NextSlot
  RTS

; Consume two marker bits and compare each eligible copy checksum at record +1/+2 with the 02B8-byte
; payload sum. Rotate invalid-copy bits for skipped or mismatching copies. Advance X by 1000 after
; each decision; intermediate rotations are not final file validity.
Save_CheckRecordPairChecksums:
  LDA.b #SAVE_COPIES_PER_SLOT

Save_CheckRecordPairChecksums_NextCopy:
  PHA
  ROR.w RAM_SAVE_COPY_FLAGS_WORK & $FFFF
  BCS Save_CheckRecordPairChecksums_RecordInvalid
  JSR.w (Save_ComputePayloadChecksum & $FFFF)
  LDA.w RAM_MENU_VALUE_WORK & $FFFF
  CMP.l (SAVE_PRIMARY_RECORD_BASE + SramSaveRecord.payload_checksum),x
  BNE Save_CheckRecordPairChecksums_RecordInvalid
  LDA.w (RAM_MENU_VALUE_WORK + $01) & $FFFF
  CMP.l ((SAVE_PRIMARY_RECORD_BASE + SramSaveRecord.payload_checksum) + 1),x
  BNE Save_CheckRecordPairChecksums_RecordInvalid
  CLC
  BRA Save_CheckRecordPairChecksums_RecordValid

Save_CheckRecordPairChecksums_RecordInvalid:
  SEC
  ROR.w RAM_SAVE_COPY_INVALID_FLAGS & $FFFF
  BRA Save_CheckRecordPairChecksums_AdvanceCopy

Save_CheckRecordPairChecksums_RecordValid:
  CLC
  ROR.w RAM_SAVE_COPY_INVALID_FLAGS & $FFFF

Save_CheckRecordPairChecksums_AdvanceCopy:
  REP #$20
  TXA
  CLC
  ADC.w #SAVE_MIRROR_DISPLACEMENT
  TAX
  SEP #$20
  PLA
  DEC
  BNE Save_CheckRecordPairChecksums_NextCopy
  RTS

; Compare record offsets $000..$2BA for copies whose markers are valid, then accumulate validation
; flags. Capture compares all 699 bytes of slot 0 without a mismatch; intermediate flag rotations do
; not imply damaged SRAM.
Save_ComparePrimaryAndMirror:
  LDA.w RAM_SAVE_COPY_FLAGS_WORK & $FFFF
  PHA
  PHB
  LDA.b #SAVE_SRAM_BANK
  PHA
  PLB
  LDX.w #$0000
  LDA.b #SAVE_SLOT_COUNT
  STA.l RAM_MENU_BYTE_COUNTER

Save_ComparePrimaryAndMirror_NextSlot:
  PHX
  LDA.l RAM_SAVE_COPY_FLAGS_WORK
  ROR
  BCS Save_ComparePrimaryAndMirror_ConsumeMirrorMarker
  ROR
  STA.l RAM_SAVE_COPY_FLAGS_WORK
  BCS Save_ComparePrimaryAndMirror_RecordInvalidPair
  LDY.w #SAVE_COPY_COMPARE_BYTES

Save_ComparePrimaryAndMirror_NextByte:
  LDA.w SAVE_PRIMARY_RECORD_NEAR,x
  CMP.w SAVE_MIRROR_RECORD_NEAR,x
  BNE Save_ComparePrimaryAndMirror_RecordInvalidPair
  INX
  DEY
  BNE Save_ComparePrimaryAndMirror_NextByte
  LDA.l RAM_SAVE_COPY_INVALID_FLAGS
  ROR
  ROR
  STA.l RAM_SAVE_COPY_INVALID_FLAGS
  BRA Save_ComparePrimaryAndMirror_AdvanceSlot

Save_ComparePrimaryAndMirror_ConsumeMirrorMarker:
  ROR
  STA.l RAM_SAVE_COPY_FLAGS_WORK

Save_ComparePrimaryAndMirror_RecordInvalidPair:
  LDA.l RAM_SAVE_COPY_INVALID_FLAGS
  SEC
  ROR
  SEC
  ROR
  STA.l RAM_SAVE_COPY_INVALID_FLAGS

Save_ComparePrimaryAndMirror_AdvanceSlot:
  REP #$20
  PLA
  CLC
  ADC.w #SAVE_SLOT_BYTES
  TAX
  SEP #$20
  LDA.l RAM_MENU_BYTE_COUNTER
  DEC
  STA.l RAM_MENU_BYTE_COUNTER
  BNE Save_ComparePrimaryAndMirror_NextSlot
  PLB
  PLA
  STA.w RAM_SAVE_COPY_FLAGS_WORK & $FFFF
  RTS

; Sum 02B8 low bytes starting at 306003+X; return sum in A173, preserving X.
Save_ComputePayloadChecksum:
  PHX
  REP #$20
  LDA.w #SAVE_CHECKSUM_PAYLOAD_BYTES
  STA.w RAM_MENU_COUNT_OR_OFFSET & $FFFF
  STZ.w RAM_MENU_VALUE_WORK & $FFFF

Save_ComputePayloadChecksum_NextByte:
  LDA.l (SAVE_PRIMARY_RECORD_BASE + SramSaveRecord.party_inventory),x
  AND.w #$00FF
  CLC
  ADC.w RAM_MENU_VALUE_WORK & $FFFF
  STA.w RAM_MENU_VALUE_WORK & $FFFF
  INX
  DEC.w RAM_MENU_COUNT_OR_OFFSET & $FFFF
  BNE Save_ComputePayloadChecksum_NextByte
  SEP #$20
  PLX
  RTS

; Requires M16/X16. Return X=(menu-item-index & FF)*400, plus 1000 when the current work-flag bit 0
; selects the mirror. Does not itself validate the file or modify the work flags; callers own flag
; rotation and validity checks.
SavePreview_SelectRecordOffset:
  LDA.w RAM_MENU_ITEM_INDEX & $FFFF
  AND.w #$00FF
  XBA
  ASL
  ASL
  TAX
  LDA.w RAM_SAVE_COPY_FLAGS_WORK & $FFFF
  LSR
  BCC SavePreview_SelectRecordOffset_Return
  TXA
  CLC
  ADC.w #$1000
  TAX

SavePreview_SelectRecordOffset_Return:
  RTS

; Clear 13 bytes at A22F, divide unsigned Y repeatedly by 10, and write up to five right-aligned
; glyphs at A235..A239. Uses SNES hardware division; glyph $B5 is zero.
Menu_FormatWordDecimalGlyphs:
  PHX
  LDX.w #$0000
  LDA.b #SAVE_DECIMAL_GLYPH_SCRATCH_BYTES

Menu_FormatWordDecimalGlyphs_ClearScratchByte:
  STZ.w RAM_MENU_DECIMAL_GLYPHS & $FFFF,x
  INX
  DEC
  BNE Menu_FormatWordDecimalGlyphs_ClearScratchByte
  PHB
  LDA.b #$00
  PHA
  PLB
  CPY.w #$0000
  BEQ Menu_FormatWordDecimalGlyphs_WriteZero
  LDX.w #SAVE_DECIMAL_GLYPH_END_OFFSET
  LDA.b #SAVE_DECIMAL_MAX_DIGITS

Menu_FormatWordDecimalGlyphs_NextDigit:
  XBA
  STY.w WRDIVL
  LDA.b #SAVE_DECIMAL_RADIX
  STA.w WRDIVB
  DEX
  LDA.b #SAVE_MENU_DIGIT_GLYPH_BASE
  CPY.w #$0000
  BEQ Menu_FormatWordDecimalGlyphs_RestoreCaller
  NOP
  NOP
  NOP
  NOP
  NOP
  NOP
  NOP
  NOP
  NOP
  NOP
  CLC
  ADC.w RDMPYL
  STA.l RAM_MENU_DECIMAL_GLYPHS,x
  LDY.w RDDIVL
  XBA
  DEC
  BNE Menu_FormatWordDecimalGlyphs_NextDigit
  BRA Menu_FormatWordDecimalGlyphs_RestoreCaller

Menu_FormatWordDecimalGlyphs_WriteZero:
  LDA.b #$B5
  STA.l (RAM_MENU_DECIMAL_GLYPHS + $0A)

Menu_FormatWordDecimalGlyphs_RestoreCaller:
  PLB
  PLX
  RTS

; Select the per-file output destination and render the file-row text.
SaveMenu_RenderFileRow:
  REP #$20
  PHX
  LDA.w RAM_MENU_ITEM_INDEX & $FFFF
  AND.w #$00FF
  ASL
  TAX
  LDA.l SaveMenuRowDestinations[0].destination,x
  CLC
  ADC.w SaveMenuRenderControl.vram_stride
  STA.w SaveMenuRenderControl.vram_word
  SEP #$20
  LDX.w #SAVE_FILE_ROW_TRANSFER_BYTES
  STX.w SaveMenuRenderControl.transfer_bytes
  LDX.w #SAVE_FILE_ROW_VRAM_STEP
  STX.w SaveMenuRenderControl.vram_stride
  LDA.b #$02
  STA.w RAM_MENU_COUNT_OR_OFFSET & $FFFF
  PLX
  JSR.w (Menu_RenderTextRows & $FFFF)
  RTS

Menu_RenderTextRowsLongBridge:
  JSR.w (Menu_RenderTextRows & $FFFF)
  RTL

; Terminate DB:9C00+X, initialize the bank-7E text reader at 9C00 and clear renderer state/operation
; bit 01. Run the C02ADB/C02AEA/C02ADF row pipeline for the configured byte count, advancing the
; VRAM destination by A199 after each row. Requires a positive row count.
Menu_RenderTextRows:
  STZ.w SAVE_MENU_TEXT_STAGING_NEAR,x
  LDA.b #SAVE_MENU_WRAM_BANK
  STA.l (DIALOGUE_CONTROL_LOW_MIRROR + DialogueMenuControl.stream_bank)
  REP #$20
  LDA.w #SAVE_MENU_TEXT_STAGING_NEAR
  STA.l (DIALOGUE_CONTROL_LOW_MIRROR + DialogueMenuControl.stream_address)
  SEP #$20
  STZ.w SaveMenuRenderControl.render_phase
  LDA.b #$01
  TRB.w RAM_MENU_OPERATION_FLAGS & $FFFF
  LDA.b #$00
  STA.l (DIALOGUE_CONTROL_LOW_MIRROR + DialogueMenuControl.decoder_flags)

Menu_RenderTextRows_NextRow:
  JSL.l Menu_ExpandAndPackTextRowLong
  JSL.l Menu_WaitForNextVblankLong
  JSL.l Menu_UploadCurrentTextRowLong
  REP #$20
  LDA.w SaveMenuRenderControl.vram_word
  CLC
  ADC.w SaveMenuRenderControl.vram_stride
  STA.w SaveMenuRenderControl.vram_word
  SEP #$20
  DEC.w RAM_MENU_COUNT_OR_OFFSET & $FFFF
  BNE Menu_RenderTextRows_NextRow
  RTS

; Choose the first of D9/DA/DB whose high bit is set, falling back to index zero when none
; qualifies. Write that index to A220 and the menu controller selector. The selection is an index
; 0..2, not the low-nibble party mask.
Menu_SelectControllingPartyMember:
  LDX.w #$0000

Menu_SelectControllingPartyMember_NextSlot:
  LDA.b #SAVE_MENU_ACTIVE_CONTROLLER_BIT
  AND.l (RAM_CONTROLLED_CHARACTERS & $FFFF),x
  BNE Menu_SelectControllingPartyMember_StoreIndex
  INX
  CPX.w #$0003
  BNE Menu_SelectControllingPartyMember_NextSlot
  LDX.w #$0000

Menu_SelectControllingPartyMember_StoreIndex:
  TXA
  STA.w SaveMenuRenderControl.controller_index
  STA.l (RAM_MENU_CONTROLLER_INDEX & $FFFF)
  RTS

; Upload three 0100-byte descriptor-selected D5/D6 spans at VRAM word 4300. Menu mode 7 additionally
; uploads CC:FE00 length 0200 and sixty-four colors at CGRAM C0. Finally upload three party palettes
; from C8:0F00 with a leading color for each.
SaveMenu_UploadObjectGraphicsAndPalettes:
  REP #$20
  LDA.w #SAVE_PORTRAIT_VRAM_WORD
  STA.l VMADDL
  SEP #$20
  LDX.w #(BoyFrameTileStrip & $FFFF)
  STX.w SaveMenuRenderControl.graphics_source_near
  LDX.w #SAVE_PORTRAIT_TRANSFER_BYTES
  STX.w SaveMenuRenderControl.transfer_bytes
  LDA.b #bank(BoyFrameTileStrip)
  JSL.l Menu_UploadTileGraphicsFromDescriptorLong
  LDX.w #(GirlFrameTileStrip & $FFFF)
  STX.w SaveMenuRenderControl.graphics_source_near
  LDA.b #bank(GirlFrameTileStrip)
  JSL.l Menu_UploadTileGraphicsFromDescriptorLong
  LDX.w #(SpriteFrameTileStrip & $FFFF)
  STX.w SaveMenuRenderControl.graphics_source_near
  LDA.b #bank(SpriteFrameTileStrip)
  JSL.l Menu_UploadTileGraphicsFromDescriptorLong
  LDA.w RAM_MENU_MODE & $FFFF
  CMP.b #SAVE_MENU_NAMING_MODE
  BNE SaveMenu_UploadObjectGraphicsAndPalettes_PreparePartyPalettes
  LDX.w #$0200
  STX.w SaveMenuRenderControl.transfer_bytes
  LDX.w #(NamingMenuObjectTiles & $FFFF)
  STX.w SaveMenuRenderControl.graphics_source_near
  LDA.b #bank(NamingMenuObjectTiles)
  JSL.l Menu_UploadTileGraphicsFromDescriptorLong
  LDA.b #$C0
  STA.l CGADD
  LDY.w #$0080
  LDX.w #$0000
SaveMenu_UploadNamingPalette_NextColor:
  LDA.l NamingMenuObjectPalettes[12].colors,x
  STA.l CGDATA
  INX
  DEY
  BNE SaveMenu_UploadNamingPalette_NextColor

SaveMenu_UploadObjectGraphicsAndPalettes_PreparePartyPalettes:
  LDA.b #SAVE_PARTY_MEMBER_COUNT
  STA.w RAM_MENU_BYTE_COUNTER & $FFFF
  LDA.b #SAVE_PORTRAIT_PALETTE_CGRAM_INDEX
  STA.l CGADD
  LDX.w #(BoyPrimaryPalette - RabitePrimaryPalette)
  PHB
  LDA.b #bank(ActorPalette0000Potos[0].bgr555)
  PHA
  PLB

SaveMenu_UploadObjectGraphicsAndPalettes_NextPartyPalette:
  LDY.w #SAVE_PORTRAIT_OPAQUE_PALETTE_BYTES
  STA.l CGDATA
  STA.l CGDATA

SaveMenu_UploadObjectGraphicsAndPalettes_NextColorByte:
  LDA.w ActorPalette0000Potos[0].bgr555 & $FFFF,x
  STA.l CGDATA
  INX
  DEY
  BNE SaveMenu_UploadObjectGraphicsAndPalettes_NextColorByte
  LDA.l RAM_MENU_BYTE_COUNTER
  DEC
  STA.l RAM_MENU_BYTE_COUNTER
  BNE SaveMenu_UploadObjectGraphicsAndPalettes_NextPartyPalette
  PLB
  RTS

; Skip when the current low two copy bits are both set. Otherwise read presence == 1 at selected
; record +283/+289/+28F and append the corresponding boy/girl/sprite menu objects. Preserve the
; record offset around descriptor/object helpers that repurpose X.
SavePreview_AppendStoredPartyObjects:
  LDA.w RAM_SAVE_COPY_FLAGS_WORK & $FFFF
  AND.b #SAVE_COPY_INVALID_PAIR_MASK
  EOR.b #SAVE_COPY_INVALID_PAIR_MASK
  BEQ SavePreview_AppendStoredPartyObjects_Return
  REP #$20
  JSR.w (SavePreview_SelectRecordOffset & $FFFF)
  SEP #$20
  LDA.l (SAVE_PRIMARY_RECORD_BASE + SramSaveRecord.actor_1_header),x
  PHX
  DEC
  BNE SavePreview_AppendStoredPartyObjects_CheckGirl
  JSR.w (SavePreview_AppendBoyObject & $FFFF)
SavePreview_AppendStoredPartyObjects_CheckGirl:
  PLX
  LDA.l (SAVE_PRIMARY_RECORD_BASE + SramSaveRecord.actor_2_header),x
  PHX
  DEC
  BNE SavePreview_AppendStoredPartyObjects_CheckSprite
  JSR.w (SavePreview_AppendGirlObject & $FFFF)
SavePreview_AppendStoredPartyObjects_CheckSprite:
  PLX
  LDA.l (SAVE_PRIMARY_RECORD_BASE + SramSaveRecord.actor_3_header),x
  DEC
  BNE SavePreview_AppendStoredPartyObjects_Return
  JSR.w (SavePreview_AppendSpriteObject & $FFFF)

SavePreview_AppendStoredPartyObjects_Return:
  RTS

Menu_AppendBoyPortrait:
  LDA.b #$00
  BRA Menu_AppendPartyObject_SelectAndAppend

Menu_AppendGirlPortrait:
  LDA.b #$01
  BRA Menu_AppendPartyObject_SelectAndAppend

StatusMenu_AppendFirstPartyObject:
  LDA.b #$08
  BRA Menu_AppendPartyObject_SelectAndAppend

StatusMenu_AppendSecondPartyObject:
  LDA.b #$09
  BRA Menu_AppendPartyObject_SelectAndAppend

; Select party-object descriptor 4, then append the shared pair of 2x2 object blocks. The caller
; supplies output cursor Y; descriptor selection repurposes X and legacy cursor fields.
SavePreview_AppendBoyObject:
  LDA.b #$04
  BRA Menu_AppendPartyObject_SelectAndAppend

; Select party-object descriptor 5, then append the shared pair of 2x2 object blocks. The caller
; supplies output cursor Y; descriptor selection repurposes X and legacy cursor fields.
SavePreview_AppendGirlObject:
  LDA.b #$05

Menu_AppendPartyObject_SelectAndAppend:
  JSR.w (SaveMenu_SelectPartyObjectDescriptor & $FFFF)
  BRA SaveMenu_AppendPairedObjectBlocks

StatusMenu_AppendThirdPartyObject:
  LDA.b #$0A
  BRA Menu_AppendPartyObject_SelectDescriptor

Menu_AppendSpritePortrait:
  LDA.b #$02
  BRA Menu_AppendPartyObject_SelectDescriptor

; Select descriptor 6 and append two paired 2x2 blocks, using 5FC7 for the second pair.
; Restore/adjust the legacy cursor between pairs and overwrite the four fixed staging attribute
; bytes at 9C69/6D/89/8D with F8.
SavePreview_AppendSpriteObject:
  LDA.b #$06
Menu_AppendPartyObject_SelectDescriptor:
  JSR.w (SaveMenu_SelectPartyObjectDescriptor & $FFFF)
  LDA.w RAM_MENU_CURSOR_X & $FFFF
  PHA
  LDX.w #(SaveSpritePortraitTiles & $FFFF)
  JSR.w (SaveMenu_AppendPairedObjectBlocks & $FFFF)
  PLA
  STA.w RAM_MENU_CURSOR_X & $FFFF
  INC.w RAM_MENU_CURSOR_Y & $FFFF
  JSR.w (SaveMenu_AppendPairedObjectBlocks & $FFFF)
  LDA.b #SAVE_PORTRAIT_HIDDEN_Y
  STA.w (SAVE_MENU_TEXT_STAGING_NEAR + 105)
  STA.w (SAVE_MENU_TEXT_STAGING_NEAR + 109)
  STA.w (SAVE_MENU_TEXT_STAGING_NEAR + 137)
  STA.w (SAVE_MENU_TEXT_STAGING_NEAR + 141)
  RTS

; Append a 2x2 block, advance legacy cursor X and decrement legacy cursor Y, then append another 2x2
; block. Each block consumes eight ROM descriptor bytes and sixteen staging bytes; legacy axes are
; transposed relative to physical OAM.
SaveMenu_AppendPairedObjectBlocks:
  JSR.w (SaveMenu_AppendObjectBlock2x2 & $FFFF)
  INC.w RAM_MENU_CURSOR_X & $FFFF
  DEC.w RAM_MENU_CURSOR_Y & $FFFF
  JSR.w (SaveMenu_AppendObjectBlock2x2 & $FFFF)
  RTS

; Use the zero-extended input as a word index at C75FE7 for packed legacy cursor coordinates. Derive
; ROM descriptor X=$5FA7+16*(input & 3) and staging Y=$10+32*(input & 3), then apply the mode-4
; cursor adjustment. Finish M8/X16.
SaveMenu_SelectPartyObjectDescriptor:
  REP #$20
  AND.w #$00FF
  PHA
  ASL
  TAX
  LDA.l MenuPartyPortraitPositions,x
  STA.w RAM_MENU_CURSOR_X & $FFFF
  PLA
  AND.w #$0003
  ASL
  PHA
  ASL
  ASL
  ASL
  CLC
  ADC.w #(SaveBoyPortraitTiles & $FFFF)
  TAX
  PLA
  INC
  ASL
  ASL
  ASL
  ASL
  TAY
  SEP #$20
  JSR.w (Menu_AdjustNamingCursorForMode4 & $FFFF)
  RTS

; Initialize transient party state before either file-menu choice and clamp the remembered file
; index. Selection 0 clears story state, initializes a new game and requests naming mode 3; nonzero
; selection requests Continue/load mode 2. Clear selection and request the transition. Both calls in
; reset-continue take the Continue branch.
FileMenu_ActivateSelection:
  JSR.w (NewGame_InitializePartyState & $FFFF)
  LDA.l SRAM_LAST_SELECTED_FILE
  CMP.b #$04
  BCC FileMenu_ActivateSelection_SelectMode
  LDA.b #$00
  STA.l SRAM_LAST_SELECTED_FILE

FileMenu_ActivateSelection_SelectMode:
  LDA.b #$02
  XBA
  LDA.w RAM_SAVE_SELECTED_SLOT & $FFFF
  BNE FileMenu_ActivateSelection_CommitMode
  LDX.w #$0100
  LDA.b #$00

FileMenu_ActivateSelection_ClearStoryByte:
  STA.w (SAVE_STORY_NEAR - $01),x
  DEX
  BNE FileMenu_ActivateSelection_ClearStoryByte
  PHP
  JSL.l Party_InitializeStartingInventoryAndFlagsEntry
  PLP
  LDY.w #$0000
  LDA.b #$03
  XBA

FileMenu_ActivateSelection_CommitMode:
  XBA
  STA.w RAM_MENU_NEXT_MODE & $FFFF
  STZ.w RAM_SAVE_SELECTED_SLOT & $FFFF
  LDA.b #$01
  TSB.w RAM_MENU_UPDATE_FLAGS & $FFFF
  RTL

dataStructs SaveMenuRowDestinations
  ; Save-menu file-row 0 base VRAM destination $6380. SaveMenu_RenderFileRow indexes by row and adds
  ; the existing vertical stride before rendering the text row.
  [0] = { destination = $6380 }
  ; Save-menu file-row 1 base VRAM destination $68C0. SaveMenu_RenderFileRow indexes by row and adds
  ; the existing vertical stride before rendering the text row.
  [1] = { destination = $68C0 }
  ; Save-menu file-row 2 base VRAM destination $6E00. SaveMenu_RenderFileRow indexes by row and adds
  ; the existing vertical stride before rendering the text row.
  [2] = { destination = $6E00 }
  ; Save-menu file-row 3 base VRAM destination $7340. SaveMenu_RenderFileRow indexes by row and adds
  ; the existing vertical stride before rendering the text row.
  [3] = { destination = $7340 }
endDataStructs

dataStructs SavePreviewSectionHandlers
  ; Render the stored location text preview section.
  [0] = { target_offset = (SavePreview_AppendStoredLocationText & $FFFF) }
  ; Render the stored money preview section.
  [1] = { target_offset = (SavePreview_AppendStoredMoney & $FFFF) }
  ; Render the file counter preview section.
  [2] = { target_offset = (SavePreview_WriteFileCounterAtStart & $FFFF) }
  ; Render the stored Mana power preview section.
  [3] = { target_offset = (SavePreview_WriteStoredManaPowerAtStart & $FFFF) }
endDataStructs

dataStructs SavePreviewSectionDestinations
  ; VRAM word destination for the stored location text preview section is $63A0.
  [0] = { vram_word_address = $63A0 }
  ; VRAM word destination for the stored money preview section is $65E0.
  [1] = { vram_word_address = $65E0 }
  ; VRAM word destination for the file counter preview section is $67E0.
  [2] = { vram_word_address = $67E0 }
  ; VRAM word destination for the stored Mana power preview section is $6920.
  [3] = { vram_word_address = $6920 }
endDataStructs

dataStructs SavePreviewSectionTransferSizes
  ; DMA byte count for the stored location text preview section is $0240.
  [0] = { byte_count = $0240 }
  ; DMA byte count for the stored money preview section is $0200.
  [1] = { byte_count = $0200 }
  ; DMA byte count for the file counter preview section is $0080.
  [2] = { byte_count = $0080 }
  ; DMA byte count for the stored Mana power preview section is $0040.
  [3] = { byte_count = $0040 }
endDataStructs

dataStructs SaveBoyPortraitTiles: MenuPortraitPart count 8 firstindex 0
  [0] = { tile = $30, attributes = $32 }
  [1] = { tile = $31, attributes = $32 }
  [2] = { tile = $32, attributes = $32 }
  [3] = { tile = $33, attributes = $32 }
  [4] = { tile = $34, attributes = $32 }
  [5] = { tile = $35, attributes = $32 }
  [6] = { tile = $36, attributes = $32 }
  [7] = { tile = $37, attributes = $32 }
endDataStructs

dataStructs SaveGirlPortraitTiles: MenuPortraitPart count 8 firstindex 0
  [0] = { tile = $38, attributes = $34 }
  [1] = { tile = $38, attributes = $74 }
  [2] = { tile = $39, attributes = $34 }
  [3] = { tile = $39, attributes = $74 }
  [4] = { tile = $3A, attributes = $34 }
  [5] = { tile = $3B, attributes = $34 }
  [6] = { tile = $3C, attributes = $34 }
  [7] = { tile = $3D, attributes = $34 }
endDataStructs

dataStructs SaveSpritePortraitTiles: MenuPortraitPart count 8 firstindex 0
  [0] = { tile = $40, attributes = $36 }
  [1] = { tile = $41, attributes = $36 }
  [2] = { tile = $42, attributes = $36 }
  [3] = { tile = $43, attributes = $36 }
  [4] = { tile = $44, attributes = $36 }
  [5] = { tile = $45, attributes = $36 }
  [6] = { tile = $44, attributes = $06 }
  [7] = { tile = $45, attributes = $06 }
endDataStructs

dataStructs SaveSpriteMirroredPortraitTiles: MenuPortraitPart count 8 firstindex 0
  [0] = { tile = $41, attributes = $76 }
  [1] = { tile = $40, attributes = $76 }
  [2] = { tile = $43, attributes = $76 }
  [3] = { tile = $42, attributes = $76 }
  [4] = { tile = $45, attributes = $76 }
  [5] = { tile = $44, attributes = $76 }
  [6] = { tile = $45, attributes = $06 }
  [7] = { tile = $44, attributes = $06 }
endDataStructs

; IDs 0-2 are menu portraits, 4-6 are save-preview portraits, and 8-10 are status portraits.
dataStructs MenuPartyPortraitPositions: MenuPortraitPosition count 11 firstindex 0
  [0] = { screen_tile_y = $02, screen_tile_x = $12 }
  [1] = { screen_tile_y = $02, screen_tile_x = $12 }
  [2] = { screen_tile_y = $02, screen_tile_x = $11 }
  [3] = { screen_tile_y = $00, screen_tile_x = $00 }
  [4] = { screen_tile_y = $04, screen_tile_x = $04 }
  [5] = { screen_tile_y = $0A, screen_tile_x = $04 }
  [6] = { screen_tile_y = $10, screen_tile_x = $03 }
  [7] = { screen_tile_y = $00, screen_tile_x = $00 }
  [8] = { screen_tile_y = $04, screen_tile_x = $02 }
  [9] = { screen_tile_y = $04, screen_tile_x = $02 }
  [10] = { screen_tile_y = $05, screen_tile_x = $01 }
endDataStructs

Menu_BuildDialogueColorSettings:
  LDA.b #$02
  STA.w RAM_MENU_HELP_TEXT_ID & $FFFF
  JSL.l Menu_CopyAndMaskActiveSettingsBytes
  JSL.l MenuFrame_BuildMirroredTilemapRuns
  JSL.l Menu_RebuildLayoutAndTextLong
  JSR.w (Menu_RebuildDialogueColorPreview & $FFFF)
  JSL.l Menu_StageAndUploadSelectedTilemapLong
  JSL.l Menu_HideAllStagedObjectsLong
  JSR.w (Menu_UnpackSelectedColorComponents & $FFFF)
  JSR.w (Menu_BuildColorSettingsLabelRows & $FFFF)
  JSL.l Menu_UploadStagedOamLong
  JSL.l Menu_ResetInputPollStateLong
  JSR.w (Menu_CopyColorSettingsToWork & $FFFF)
  RTL

Menu_CopyColorSettingsToWork:
  LDA.w SavedMenuConfiguration.style_index
  STA.w $A222
  JSR.w (Menu_CopyColorSettingsPreviewBytes & $FFFF)
  LDX.w #$0000
  LDY.w #$0008
Menu_CopyColorSettingsWorkBytesLoop:
  LDA.w SavedMenuConfiguration.backdrop_selectors,x
  STA.w $A223,x
  INX
  DEY
  BNE Menu_CopyColorSettingsWorkBytesLoop
  RTS

Menu_CopyColorSettingsPreviewBytes:
  LDX.w #$0000
  LDA.b #$10
Menu_CopyColorSettingsPreviewBytesLoop:
  XBA
  LDA.w SavedMenuConfiguration.accent_colors,x
  STA.w RAM_MENU_MONEY_DIGITS_WORK & $FFFF,x
  INX
  XBA
  DEC
  BNE Menu_CopyColorSettingsPreviewBytesLoop
  RTS

Menu_BuildColorSettingsLabelRows:
  LDA.b #$20
  STA.w RAM_MENU_CURSOR_X & $FFFF
  LDX.w #$0001
  LDA.b #$03
Menu_BuildColorSettingsLabelRowsLoop:
  XBA
  LDA.w RAM_MENU_CURSOR_X & $FFFF
  STA.w $9C00,x
  INX
  CLC
  ADC.b #$10
  STA.w RAM_MENU_CURSOR_X & $FFFF
  LDA.b #$20
  STA.w $9C00,x
  INX
  LDA.b #$20
  STA.w $9C00,x
  INX
  INX
  XBA
  DEC
  BNE Menu_BuildColorSettingsLabelRowsLoop
  RTS

; Select the packed word indexed by $A24E. Extract its three five-bit components from low to high
; and write their display positions at $9C00, $9C04 and $9C08.
Menu_UnpackSelectedColorComponents:
  REP #$20
  LDA.w SavedMenuConfiguration.style_index
  AND.w #$00FF
  ASL
  TAX
  LDA.w SavedMenuConfiguration.accent_colors,x
  SEP #$10
  LDX.b #$00
  PHA
  JSR.w (Menu_StoreColorComponentAndScalePosition & $FFFF)
  TAY
  STY.w $9C00
  PLA
  LSR
  LSR
  LSR
  LSR
  LSR
  PHA
  JSR.w (Menu_StoreColorComponentAndScalePosition & $FFFF)
  TAY
  STY.w $9C04
  PLA
  LSR
  LSR
  LSR
  LSR
  LSR
  JSR.w (Menu_StoreColorComponentAndScalePosition & $FFFF)
  TAY
  STY.w $9C08
  SEP #$20
  REP #$10
  RTS

; Mask A to five bits, store the word at $A1D1+X and advance X by one. Return twice the component
; plus $A7 in A.
Menu_StoreColorComponentAndScalePosition:
  AND.w #$001F
  STA.w $A1D1,x
  INX
  ASL
  CLC
  ADC.w #$00A7
  RTS

Menu_RebuildDialogueColorPreview:
  JSR.w (Menu_LoadDialoguePreviewBackdrop & $FFFF)
  JSL.l Menu_ExpandPackedNibbleRowsLong
  JSR.w (Menu_LoadDialogueStylePalettes & $FFFF)
  LDA.b #$80
  TSB.w RAM_MENU_OPERATION_FLAGS & $FFFF
  RTS

Menu_LoadDialogueStylePalettes:
  LDA.b #$00
  XBA
  LDA.w SavedMenuConfiguration.style_index
  TAX
  PHX
  LDA.l DialogueVariantPaletteIndicesByStyle,x
  LDY.w #$0000
  JSR.w (Menu_CopySixDialoguePaletteBytes & $FFFF)
  INY
  INY
  PLX
  LDA.l DialogueBasePaletteIndicesByStyle,x
  PHX
  JSR.w (Menu_CopySixDialoguePaletteBytes & $FFFF)
  PLX
  REP #$20
  TXA
  ASL
  TAX
  LDA.w SavedMenuConfiguration.accent_colors,x
  STA.w $A1B0
  STA.w $A22D
  SEP #$20
  RTS

Menu_CopySixDialoguePaletteBytes:
  REP #$20
  ASL
  STA.w RAM_MENU_VALUE_WORK & $FFFF
  ASL
  CLC
  ADC.w RAM_MENU_VALUE_WORK & $FFFF
  TAX
  SEP #$20
  LDA.b #$06
Menu_CopySixDialoguePaletteBytes_NextByte:
  XBA
  LDA.l DialogueStylePaletteTriplet0,x
  STA.w $A1A6,y
  INY
  INX
  XBA
  DEC
  BNE Menu_CopySixDialoguePaletteBytes_NextByte
  RTS

Menu_LoadDialoguePreviewBackdrop:
  LDA.w SavedMenuConfiguration.style_index
  REP #$20
  AND.w #$00FF
  PHA
  TAX
  LDA.w SavedMenuConfiguration.backdrop_selectors,x
  AND.w #$00FF
  XBA
  LSR
  TAX
  LDY.w #$0000
  SEP #$20
  LDA.b #$10
Menu_LoadDialoguePreviewBackdrop_CopyHeader:
  XBA
  LDA.l DialogueBackdropPatternTiles[0].planes,x
  STA.w MenuTilemapStaging.tilemap_staging,y
  INX
  INY
  XBA
  DEC
  BNE Menu_LoadDialoguePreviewBackdrop_CopyHeader
  REP #$20
  PLA
  XBA
  LSR
  TAX
  SEP #$20
  LDA.b #$08
  STA.w RAM_MENU_OUTER_COUNTER & $FFFF
Menu_LoadDialoguePreviewBackdrop_NextRow:
  LDA.b #$10
Menu_LoadDialoguePreviewBackdrop_CopyRowByte:
  XBA
  LDA.l DialogueWindowPatternTiles[0].planes,x
  STA.w MenuTilemapStaging.tilemap_staging,y
  INX
  INY
  XBA
  DEC
  BNE Menu_LoadDialoguePreviewBackdrop_CopyRowByte
  DEC.w RAM_MENU_OUTER_COUNTER & $FFFF
  BNE Menu_LoadDialoguePreviewBackdrop_NextRow
  RTS

; Build mirrored menu-frame tilemap runs from two ROM descriptor families. Reorder and flip the
; paired records, then fill two bounded interior runs before returning M8.
MenuFrame_BuildMirroredTilemapRuns:
  LDY.w #$0182
  LDA.b #$00
  XBA
  LDA.w SavedMenuConfiguration.style_index
  REP #$20
  ASL
  STA.w RAM_MENU_VALUE_WORK & $FFFF
  ASL
  ASL
  ASL
  ASL
  SEC
  SBC.w RAM_MENU_VALUE_WORK & $FFFF
  TAX
  SEP #$20
  LDA.b #$07
  STA.w RAM_MENU_COUNT_OR_OFFSET & $FFFF
MenuFrame_BuildMirroredTilemapRuns_NextTopPair:
  LDA.l MenuFrameEdgeStyles,x
  SEC
  SBC.b #$10
  ASL
  CLC
  ADC.b #$40
  STA.w MenuTilemapStaging.tilemap_staging,y
  STA.w (MenuTilemapStaging.tilemap_staging + $C0),y
  LDA.l (MenuFrameEdgeStyles + $01),x
  AND.b #$E0
  ORA.b #$38
  STA.w (MenuTilemapStaging.tilemap_staging + $01),y
  EOR.b #$80
  STA.w (MenuTilemapStaging.tilemap_staging + $C1),y
  INX
  INX
  INY
  INY
  DEC.w RAM_MENU_COUNT_OR_OFFSET & $FFFF
  BNE MenuFrame_BuildMirroredTilemapRuns_NextTopPair
  LDA.b #$08
  STA.w RAM_MENU_COUNT_OR_OFFSET & $FFFF
MenuFrame_BuildMirroredTilemapRuns_NextBottomPair:
  LDA.l MenuFrameEdgeStyles,x
  SEC
  SBC.b #$10
  ASL
  CLC
  ADC.b #$40
  STA.w MenuTilemapStaging.tilemap_staging,y
  STA.w (MenuTilemapStaging.tilemap_staging + $C0),y
  LDA.l (MenuFrameEdgeStyles + $01),x
  AND.b #$E0
  ORA.b #$38
  EOR.b #$40
  PHA
  STA.w (MenuTilemapStaging.tilemap_staging + $01),y
  PLA
  EOR.b #$80
  STA.w (MenuTilemapStaging.tilemap_staging + $C1),y
  DEX
  DEX
  INY
  INY
  DEC.w RAM_MENU_COUNT_OR_OFFSET & $FFFF
  BNE MenuFrame_BuildMirroredTilemapRuns_NextBottomPair
  LDA.b #$00
  XBA
  LDA.w SavedMenuConfiguration.style_index
  ASL
  ASL
  ASL
  TAX
  LDY.w #$01C2
  LDA.l MenuFrameCornerStyles,x
  SEC
  SBC.b #$10
  ASL
  CLC
  ADC.b #$40
  STA.w MenuTilemapStaging.tilemap_staging,y
  STA.w (MenuTilemapStaging.tilemap_staging + $1C),y
  STA.w (MenuTilemapStaging.tilemap_staging + $40),y
  STA.w (MenuTilemapStaging.tilemap_staging + $5C),y
  LDA.l (MenuFrameCornerStyles + $01),x
  AND.b #$E0
  ORA.b #$38
  STA.w (MenuTilemapStaging.tilemap_staging + $01),y
  EOR.b #$40
  STA.w (MenuTilemapStaging.tilemap_staging + $1D),y
  EOR.b #$80
  STA.w (MenuTilemapStaging.tilemap_staging + $5D),y
  EOR.b #$40
  STA.w (MenuTilemapStaging.tilemap_staging + $41),y
  REP #$20
  LDX.w #$01C4
  LDA.w #$0002
  STA.w RAM_MENU_BYTE_COUNTER & $FFFF
MenuFrame_BuildMirroredTilemapRuns_NextInteriorRow:
  LDA.w #$000D
  STA.w RAM_MENU_COUNT_OR_OFFSET & $FFFF
MenuFrame_BuildMirroredTilemapRuns_FillInteriorPair:
  LDA.w #$3C3E
  STA.w MenuTilemapStaging.tilemap_staging,x
  INX
  INX
  DEC.w RAM_MENU_COUNT_OR_OFFSET & $FFFF
  BNE MenuFrame_BuildMirroredTilemapRuns_FillInteriorPair
  TXA
  CLC
  ADC.w #$0026
  TAX
  DEC.w RAM_MENU_BYTE_COUNTER & $FFFF
  BNE MenuFrame_BuildMirroredTilemapRuns_NextInteriorRow
  SEP #$20
  RTL

; Rebuild the frame, palette preview and selected color components. Request update mask $06
; and play the menu sound before returning long.
Menu_RefreshColorSelectionPreview:
  JSL.l MenuFrame_BuildMirroredTilemapRuns
  JSR.w (Menu_RebuildDialogueColorPreview & $FFFF)
  JSR.w (Menu_UnpackSelectedColorComponents & $FFFF)
  LDA.b #$06
  TSB.w RAM_MENU_UPDATE_FLAGS & $FFFF
  JSL.l Menu_PlaySound4PreservingALong
  RTL

; Copy the saved selection to $A24E, sixteen bytes from $A136 to $A23E and eight bytes from $A223 to
; $A24F.
Menu_RestoreColorEditBuffers:
  LDA.w $A222
  STA.w SavedMenuConfiguration.style_index
  LDX.w #$0000
  LDA.b #$10
Menu_RestoreColorEditBuffers_NextSavedByte:
  XBA
  LDA.w RAM_MENU_MONEY_DIGITS_WORK & $FFFF,x
  STA.w SavedMenuConfiguration.accent_colors,x
  INX
  XBA
  DEC
  BNE Menu_RestoreColorEditBuffers_NextSavedByte
  LDX.w #$0000
  LDY.w #$0008
Menu_RestoreColorEditBuffers_NextSavedSetting:
  LDA.w $A223,x
  STA.w SavedMenuConfiguration.backdrop_selectors,x
  INX
  DEY
  BNE Menu_RestoreColorEditBuffers_NextSavedSetting
  RTL

; Increment the component indexed by Y. Reject $20. For an accepted value, write it back, rebuild
; the packed color and call the menu sound wrapper.
Menu_IncrementSelectedColorComponent:
  LDA.w $A1D1,y
  INC
  CMP.b #$20
  BEQ Menu_IncrementSelectedColorComponent_RejectLimit
  STA.w $A1D1,y
  JSR.w (Menu_PackSelectedColorComponents & $FFFF)
  JSL.l Menu_PlaySound4PreservingALong
Menu_IncrementSelectedColorComponent_RejectLimit:
  RTL

; Subtract one from the component indexed by Y. A zero input yields $FF and returns without writing.
Menu_DecrementSelectedColorComponent:
  LDA.w $A1D1,y
  DEC
  CMP.b #$FF
  BEQ Menu_DecrementSelectedColorComponent_RejectUnderflow
  STA.w $A1D1,y
  JSR.w (Menu_PackSelectedColorComponents & $FFFF)
  JSL.l Menu_PlaySound4PreservingALong
Menu_DecrementSelectedColorComponent_RejectUnderflow:
  RTL

; Pack three five-bit values from $A1D1 through $A1D3 into the selected word at $A23E. Mirror it at
; $A22D, refresh the display positions and request update mask $04.
Menu_PackSelectedColorComponents:
  LDA.b #$00
  XBA
  LDA.w SavedMenuConfiguration.style_index
  ASL
  TAX
  LDY.w #$0000
  REP #$20
  STZ.w SavedMenuConfiguration.accent_colors,x
  LDA.w #$0003
  STA.w $A173
Menu_PackSelectedColorComponents_NextComponent:
  LDA.w #$0005
  STA.w $A1CE
  LDA.w $A1D1,y
  AND.w #$001F
Menu_PackSelectedColorComponents_NextBit:
  LSR
  ROR.w SavedMenuConfiguration.accent_colors,x
  DEC.w $A1CE
  BNE Menu_PackSelectedColorComponents_NextBit
  INY
  DEC.w $A173
  BNE Menu_PackSelectedColorComponents_NextComponent
  LSR.w SavedMenuConfiguration.accent_colors,x
  LDA.w SavedMenuConfiguration.accent_colors,x
  STA.w $A22D
  SEP #$20
  JSR.w (Menu_UnpackSelectedColorComponents & $FFFF)
  LDA.b #$04
  TSB.w RAM_MENU_UPDATE_FLAGS & $FFFF
  RTS

Menu_InitializeStatusDetailPage:
  LDA.b #$06
  STA.w RAM_MENU_HELP_TEXT_ID & $FFFF
  BRA Menu_InitializeDetailPage_CommonSetup

Menu_InitializeWeaponDetailPage:
  LDA.b #$05
  STA.w RAM_MENU_HELP_TEXT_ID & $FFFF
Menu_InitializeDetailPage_CommonSetup:
  JSL.l Menu_RebuildLayoutAndTextLong
  JSL.l Menu_StageSelectedActorName
  JSL.l Menu_HideAllStagedObjectsLong
  JSL.l SaveMenu_UploadPaletteEntries25To27
  LDA.w RAM_MENU_HELP_TEXT_ID & $FFFF
  CMP.b #$05
  BEQ Menu_InitializeDetailPage_WeaponRows
  JSR.w (MenuStatusOverlay_PrepareSlotSprites & $FFFF)
  JSR.w (MenuDetail_BuildStatusRows & $FFFF)
  BRA Menu_InitializeDetailPage_Finish

Menu_InitializeDetailPage_WeaponRows:
  JSR.w (MenuWeaponOverlay_PrepareSlotSprites & $FFFF)
  JSR.w (MenuDetail_BuildWeaponRows & $FFFF)
Menu_InitializeDetailPage_Finish:
  JSL.l Menu_ClearSelectionCountAndRebuildLayoutLong
  JSL.l Menu_ResetInputPollStateLong
  LDA.b #$08
  TRB.w RAM_MENU_OPERATION_FLAGS & $FFFF
  RTL

StatusMenu_InitializePartyPage:
  LDA.b #$08
  STA.w RAM_MENU_HELP_TEXT_ID & $FFFF
  JSR.w (StatusMenu_BuildMaskStripTiles & $FFFF)
  JSL.l Menu_RebuildLayoutAndTextLong
  JSR.w (SaveMenu_UploadObjectGraphicsAndPalettes & $FFFF)
  JSR.w (StatusMenu_BuildLayoutTiles & $FFFF)
Menu_StatusPageRenderCalls:
  JSR.w (Menu_RenderPartyAttributeValues & $FFFF)
  JSR.w (Menu_RenderPartyStatusDetails & $FFFF)
StatusMenu_RefreshPortraitAndSeedIcons:
  JSL.l Menu_HideAllStagedObjectsLong
  JSR.w (StatusMenu_AppendSelectedPartyObject & $FFFF)
  JSR.w (StatusMenu_StageManaSeedIconsWhenClear & $FFFF)
  JSL.l Menu_UploadStagedOamLong
  JSL.l Menu_ResetInputPollStateLong
  RTL

StatusMenu_StageManaSeedIconsWhenClear:
  REP #$20
  JSR.w (Menu_GetSelectedActorStatusFlags & $FFFF)
  BNE StatusMenu_StageManaSeedIconsReturn
  SEP #$20
  LDY.w #$0000
  LDA.b #$90
  STA.w RAM_MENU_CURSOR_Y & $FFFF
  LDA.b #$10
  STA.w RAM_MENU_CURSOR_X & $FFFF
  LDX.w #$0100
StatusMenu_StageManaSeedIconLoop:
  LDA.w RAM_MANA_SEED_STATES & $FFFF,y
  BEQ StatusMenu_AdvanceManaSeedIconRow
  DEC
  BNE StatusMenu_SelectBrokenManaSeedIcon
  STZ.w $A17E
  JSR.w (StatusMenu_SelectManaSeedIconTiles & $FFFF)
  BRA StatusMenu_AdvanceManaSeedIconRow

StatusMenu_SelectBrokenManaSeedIcon:
  DEC
  BNE StatusMenu_AdvanceManaSeedIconRow
  LDA.b #$08
  STA.w $A17E
  JSR.w (StatusMenu_SelectManaSeedIconTiles & $FFFF)
StatusMenu_AdvanceManaSeedIconRow:
  LDA.b #$0C
  CLC
  ADC.w RAM_MENU_CURSOR_X & $FFFF
  STA.w RAM_MENU_CURSOR_X & $FFFF
  INY
  CPY.w #$0008
  BNE StatusMenu_StageManaSeedIconLoop
StatusMenu_StageManaSeedIconsReturn:
  SEP #$20
  RTS

StatusMenu_SelectManaSeedIconTiles:
  TYA
  AND.b #$0E
  STA.w $A17F
  TYA
  AND.b #$01
  BEQ StatusMenu_ApplyManaSeedIconParityOffset
  LDA.b #$04
StatusMenu_ApplyManaSeedIconParityOffset:
  CLC
  ADC.w $A17E
  STA.w $A17E
  JSR.w (StatusMenu_StageManaSeedIconQuad & $FFFF)
  RTS

StatusMenu_StageManaSeedIconQuad:
  REP #$20
  LDA.w $A17E
  CLC
  ADC.w #$1848
  STA.w (MenuObjectStaging.object_staging + $02),x
  INC
  STA.w (MenuObjectStaging.object_staging + $06),x
  INC
  STA.w (MenuObjectStaging.object_staging + $0A),x
  INC
  STA.w (MenuObjectStaging.object_staging + $0E),x
  LDA.w RAM_MENU_CURSOR_X & $FFFF
  STA.w MenuObjectStaging.object_staging,x
  CLC
  ADC.w #$0008
  STA.w (MenuObjectStaging.object_staging + $04),x
  CLC
  ADC.w #$0800
  STA.w (MenuObjectStaging.object_staging + $0C),x
  SEC
  SBC.w #$0008
  STA.w (MenuObjectStaging.object_staging + $08),x
  TXA
  SEC
  SBC.w #$0010
  TAX
  SEP #$20
  RTS

; The saved mode selects the spell-details route at eight and weapon details otherwise.
Menu_RenderModeEightOrNineDetailsLong:
  LDA.w RAM_MENU_MODE & $FFFF
  CMP.b #$08
  BNE Menu_RenderModeNineDetails
  JSR.w (Menu_RenderModeEightSpellDetails & $FFFF)
  BRA Menu_ReturnFromSlotDetailSubmenu

Menu_RenderModeNineDetails:
  JSR.w (Menu_RenderModeNineWeaponDetails & $FFFF)
Menu_ReturnFromSlotDetailSubmenu:
  RTL

Menu_RenderModeNineWeaponDetails:
  JSR.w (Menu_AppendSixDetailLineBreaks & $FFFF)
  LDA.b #$00
  XBA
  LDA.w RAM_SAVE_SELECTED_SLOT & $FFFF
  TAX
  LDA.w RAM_WEAPON_RANKS_AND_OWNERS & $FFFF,x
  CMP.b #$FF
  BEQ Menu_RenderModeNineDetailRows
Menu_BuildSelectedWeaponDetailRows:
  LDX.w #$0000
  JSR.w (Menu_AppendSpace & $FFFF)
  LDY.w #(MenuWeaponDetailsOpeningTokens & $FFFF)
  JSR.w (Menu_CopyBankC7MenuString & $FFFF)
  LDA.b #$04
  JSR.w (Menu_AppendTextColumnPosition & $FFFF)
  PHX
  REP #$20
  LDA.w RAM_SAVE_SELECTED_SLOT & $FFFF
  AND.w #$00FF
  ASL
  TAX
  LDA.l MenuWeaponFamilyHeaderPointers,x
  TAY
  SEP #$20
  PLX
  JSR.w (Menu_CopyBankC7MenuString & $FFFF)
  JSR.w (Menu_AppendLineBreak & $FFFF)
  LDA.b #$04
  JSR.w (Menu_AppendTextColumnPosition & $FFFF)
  LDY.w #(MenuWeaponDetailsLevelFieldTokens & $FFFF)
  JSR.w (Menu_CopyBankC7MenuString & $FFFF)
  JSR.w (Menu_AppendTwoSpaces & $FFFF)
  LDA.b #$00
  XBA
  LDA.w RAM_SAVE_SELECTED_SLOT & $FFFF
  TAY
  LDA.w RAM_WEAPON_LEVELS & $FFFF,y
  PHY
  INC
  TAY
  JSR.w (Menu_AppendTwoDigitNumber & $FFFF)
  LDY.w #(MenuWeaponDetailsPowerFieldSeparator & $FFFF)
  JSR.w (Menu_CopyBankC7MenuString & $FFFF)
  PLY
  LDA.b #$00
  XBA
  LDA.w RAM_WEAPON_POWER_LEVELS & $FFFF,y
  INC
  TAY
  JSR.w (Menu_AppendTwoDigitNumber & $FFFF)
  JSR.w (Menu_AppendLineBreak & $FFFF)
  REP #$20
  PHX
  LDA.w RAM_SAVE_SELECTED_SLOT & $FFFF
  AND.w #$00FF
  TAY
  JSL.l Menu_ResolveWeaponIdAtSlotLong
  ASL
  TAX
  LDA.l WeaponAndMagicDescriptionPointers[0].offset,x
  TAY
  PLX
  SEP #$20
  JSR.w (Menu_CopyBankCaMenuString & $FFFF)
Menu_RenderModeNineDetailRows:
  JSR.w (Menu_RenderDetailRowsAndRestoreLayout & $FFFF)
  RTS

; Render only the learned spell families selected by the active actor's mask.
Menu_RenderModeEightSpellDetails:
  JSR.w (Menu_AppendSixDetailLineBreaks & $FFFF)
  LDA.w RAM_SAVE_SELECTED_SLOT & $FFFF
  STA.w RAM_MENU_BYTE_COUNTER & $FFFF
  JSR.w (MenuDetail_ReadSelectedActorField48 & $FFFF)
  AND.b #$3F
  BEQ Menu_RenderSpellDetailsAndReturn
Menu_BuildSelectedElementSpellRows:
  PHA
  REP #$20
  LDA.w RAM_SAVE_SELECTED_SLOT & $FFFF
  AND.w #$00FF
  ASL
  STA.w $A173
  ASL
  CLC
  ADC.w $A173
  SEP #$20
  LDY.w #$0006
  LDX.w #$0000
  STA.w $A1D0
  PLA
Menu_RenderLearnedSpellFamiliesLoop:
  LSR
  BCC Menu_AdvanceSpellFamilyMask
  PHA
  LDA.b #$56
  STA.w SAVE_MENU_TEXT_STAGING_NEAR,x
  INX
  LDA.w $A1D0
  CMP.b #$2A
  BCC Menu_StoreSpellDescriptionIndex
Menu_AdjustLastElementSpellDescriptionIndex:
  SEC
  SBC.b #$06
Menu_StoreSpellDescriptionIndex:
  STA.w SAVE_MENU_TEXT_STAGING_NEAR,x
  PHA
  INX
  LDA.b #$08
  JSR.w (Menu_AppendTextColumnPosition & $FFFF)
  LDA.b #$C5
  STA.w SAVE_MENU_TEXT_STAGING_NEAR,x
  INX
  LDA.b #$00
  XBA
  PLA
  REP #$20
  ASL
  PHX
  TAX
  LDA.l WeaponAndMagicDescriptionPointers[72].offset,x
  TAY
  SEP #$20
  PLX
  JSR.w (Menu_CopyBankCaMenuString & $FFFF)
  JSR.w (Menu_AppendLineBreak & $FFFF)
  PLA
Menu_AdvanceSpellFamilyMask:
  INC.w $A1D0
  DEY
  BNE Menu_RenderLearnedSpellFamiliesLoop
Menu_RenderSpellDetailsAndReturn:
  JSR.w (Menu_RenderDetailRowsAndRestoreLayout & $FFFF)
  RTS

; Draw six detail rows, restore the slot highlight and publish the redraw flag.
Menu_RenderDetailRowsAndRestoreLayout:
  PHX
  LDX.w #$6500
  STX.w SaveMenuRenderControl.vram_word
  LDX.w #$03C0
  STX.w SaveMenuRenderControl.transfer_bytes
  LDX.w #$01E0
  STX.w SaveMenuRenderControl.vram_stride
  LDA.b #$06
  STA.w RAM_MENU_COUNT_OR_OFFSET & $FFFF
  PLX
  JSR.w (Menu_RenderTextRows & $FFFF)
Menu_RestoreLayoutAfterDetailText:
  JSL.l Menu_ClearSelectionCountAndRebuildLayoutLong
  LDA.w RAM_MENU_MODE & $FFFF
  PHA
  LDA.b #$06
  STA.w RAM_MENU_MODE & $FFFF
  JSL.l SaveMenu_HighlightSelectedSlot
  PLA
  STA.w RAM_MENU_MODE & $FFFF
  LDA.b #$40
  TSB.w RAM_MENU_UPDATE_FLAGS & $FFFF
  RTS

MenuDetail_BuildStatusRows:
  LDX.w #$0000
  LDY.w #$0000
  LDA.b #$00
  STA.w RAM_MENU_BYTE_COUNTER & $FFFF
MenuDetail_BuildStatusRowsLoop:
  STX.w $A178
  JSR.w (Menu_AppendTwoSpaces & $FFFF)
  JSR.w (Menu_AppendTwoSpaces & $FFFF)
  JSR.w (MenuDetail_ReadSelectedActorField48 & $FFFF)
  AND.b #$3F
  BEQ MenuDetail_AppendStatusRowAndAdvance
  PHY
  JSR.w (MenuDetail_UseStatusModifierOffset44 & $FFFF)
  LDA.b #$C5
  STA.w SAVE_MENU_TEXT_STAGING_NEAR,x
  INX
  JSR.w (MenuDetail_AppendStatusModifiers & $FFFF)
  PLY
  LDA.w RAM_MENU_BYTE_COUNTER & $FFFF
  CLC
  ADC.b #$2A
  STA.w (SAVE_MENU_TEXT_STAGING_NEAR + $01),x
  LDA.b #$56
  STA.w SAVE_MENU_TEXT_STAGING_NEAR,x
  INX
  INX
MenuDetail_AppendStatusRowAndAdvance:
  JSR.w (Menu_AppendLineBreak & $FFFF)
  STX.w $A178
  LDX.w $A178
  INY
  LDA.w RAM_MENU_BYTE_COUNTER & $FFFF
  INC
  STA.w RAM_MENU_BYTE_COUNTER & $FFFF
  CMP.b #$08
  BNE MenuDetail_BuildStatusRowsLoop
  PHX
  LDX.w #$7040
  STX.w SaveMenuRenderControl.vram_word
  LDX.w #$0380
  STX.w SaveMenuRenderControl.transfer_bytes
  LDX.w #$01C0
  STX.w SaveMenuRenderControl.vram_stride
  LDA.b #$08
  STA.w RAM_MENU_COUNT_OR_OFFSET & $FFFF
  PLX
  JSR.w (Menu_RenderTextRows & $FFFF)
  RTS

MenuDetail_BuildWeaponRows:
  LDX.w #$0000
  LDY.w #$0000
  LDA.b #$00
  STA.w RAM_MENU_BYTE_COUNTER & $FFFF
MenuDetail_BuildWeaponRowsLoop:
  STX.w $A178
  JSR.w (Menu_AppendTwoSpaces & $FFFF)
  JSR.w (Menu_AppendTwoSpaces & $FFFF)
  LDA.w RAM_WEAPON_RANKS_AND_OWNERS & $FFFF,y
  INC
  BEQ MenuDetail_AppendWeaponRowAndAdvance
  PHY
  JSR.w (Menu_AppendAutoChargeLimitGlyph & $FFFF)
  LDA.b #$C5
  STA.w SAVE_MENU_TEXT_STAGING_NEAR,x
  INX
  JSR.w (MenuDetail_AppendWeaponModifiers & $FFFF)
  PLY
  JSL.l Menu_ResolveWeaponIdAtSlotLong
  STA.w (SAVE_MENU_TEXT_STAGING_NEAR + $01),x
  LDA.b #$55
  STA.w SAVE_MENU_TEXT_STAGING_NEAR,x
  INX
  INX
MenuDetail_AppendWeaponRowAndAdvance:
  JSR.w (Menu_AppendLineBreak & $FFFF)
  STX.w $A178
  INY
  LDA.w RAM_MENU_BYTE_COUNTER & $FFFF
  INC
  STA.w RAM_MENU_BYTE_COUNTER & $FFFF
  CMP.b #$08
  BNE MenuDetail_BuildWeaponRowsLoop
  PHX
  LDX.w #$7040
  STX.w SaveMenuRenderControl.vram_word
  LDX.w #$0380
  STX.w SaveMenuRenderControl.transfer_bytes
  LDX.w #$01C0
  STX.w SaveMenuRenderControl.vram_stride
  PLX
  LDA.b #$08
  STA.w RAM_MENU_COUNT_OR_OFFSET & $FFFF
  JSR.w (Menu_RenderTextRows & $FFFF)
  RTS

MenuDetail_AppendWeaponModifiers:
  PHX
  LDX.w #$0050
  STX.w RAM_MENU_COUNT_OR_OFFSET & $FFFF
  JSR.w (MenuDetail_ResolveSelectedActorFieldOffset & $FFFF)
  LDA.w SAVE_CHARACTER1_STATS_NEAR,x
  PHA
  REP #$20
  LDA.l MenuPartySelectionWork.party_slot
  AND.w #$00FF
  XBA
  ASL
  TAX
  LDA.w RAM_MENU_BYTE_COUNTER & $FFFF
  AND.w #$00FF
  TAY
  SEP #$20
  PLA
  JSL.l Menu_ComputeWeaponModifierEntry
  REP #$20
  AND.w #$00FF
  TAY
  SEP #$20
  PLX
  JSR.w (Menu_AppendTwoDigitNumber & $FFFF)
  RTS

MenuDetail_AppendStatusModifiers:
  PHX
  LDX.w #$0058
  STX.w RAM_MENU_COUNT_OR_OFFSET & $FFFF
  JSR.w (MenuDetail_ResolveSelectedActorFieldOffset & $FFFF)
  LDA.w SAVE_CHARACTER1_STATS_NEAR,x
  TAY
  PLX
  JSR.w (Menu_AppendTwoDigitNumber & $FFFF)
  RTS

; Read the selected actor's byte at field offset $48 through the shared menu field resolver.
MenuDetail_ReadSelectedActorField48:
  PHX
  LDX.w #$0048
  STX.w RAM_MENU_COUNT_OR_OFFSET & $FFFF
  JSR.w (MenuDetail_ResolveSelectedActorFieldOffset & $FFFF)
  LDA.w SAVE_CHARACTER1_STATS_NEAR,x
  PLX
  RTS

MenuDetail_UseStatusModifierOffset44:
  PHX
  LDX.w #$0044
  STX.w RAM_MENU_COUNT_OR_OFFSET & $FFFF
  BRA Menu_ReadSelectedActorPackedNibble

; The actor weapon-cap table packs an even weapon in the high nibble and an odd weapon in the low
; nibble. Keep the digit separately for selection clamping.
;
; Pseudocode:
; ```c
; uint8_t packed = actor.weapon_caps[weapon_id / 2];
; uint8_t limit = (weapon_id & 1) ? (packed & 15) : (packed >> 4);
; charge_limit = limit;
; menu_text[cursor++] = GLYPH_ZERO + limit;
; ```
Menu_AppendAutoChargeLimitGlyph:
  PHX
  LDX.w #$0040
  STX.w RAM_MENU_COUNT_OR_OFFSET & $FFFF
Menu_ReadSelectedActorPackedNibble:
  LDA.l MenuPartySelectionWork.party_slot
  REP #$20
  XBA
  AND.w #$FF00
  ASL
  STA.w RAM_MENU_VALUE_WORK & $FFFF
  LDA.w RAM_MENU_BYTE_COUNTER & $FFFF
  AND.w #$00FF
  LSR
  PHP
  CLC
  ADC.w RAM_MENU_VALUE_WORK & $FFFF
  ADC.w RAM_MENU_COUNT_OR_OFFSET & $FFFF
  TAX
  PLP
  SEP #$20
  BCC Menu_ReadSelectedActorPackedHighNibble

; Use the packed low nibble for an odd weapon and rejoin the common glyph emitter.
Menu_ReadOddWeaponChargeLimit:
  LDA.w Characters[0].type & $FFFF,x
  AND.b #$0F
  BRA Menu_AppendSelectedActorNibbleGlyph

Menu_ReadSelectedActorPackedHighNibble:
  LDA.w Characters[0].type & $FFFF,x
  AND.b #$F0
  LSR
  LSR
  LSR
  LSR
Menu_AppendSelectedActorNibbleGlyph:
  STA.w RAM_MENU_CURSOR_Y & $FFFF
  CLC
  ADC.b #$B5
  PLX
  STA.w SAVE_MENU_TEXT_STAGING_NEAR,x
  INX
  RTS

; Return X as the offset from $E180 for the selected actor, menu row and field displacement
; in $A171. The callers load their chosen field after this routine returns.
MenuDetail_ResolveSelectedActorFieldOffset:
  REP #$20
  LDA.l MenuPartySelectionWork.party_slot
  AND.w #$00FF
  XBA
  ASL
  STA.w $A173
  LDA.w RAM_MENU_BYTE_COUNTER & $FFFF
  AND.w #$00FF
  CLC
  ADC.w $A173
  ADC.w RAM_MENU_COUNT_OR_OFFSET & $FFFF
  TAX
  LDA.w #$0000
  SEP #$20
  RTS

Menu_RenderPartyAttributeValues:
  LDX.w #$5898
  STX.w MenuLifecycleState.next_tile_word
  LDX.w #$0000
  JSR.w (Menu_GetSelectedActorDisplacement & $FFFF)
  REP #$20
  TYA
  CLC
  ADC.w #$0008
  TAY
  SEP #$20
  LDA.b #$05
  STA.w $A177
Menu_StageFiveActorAttributesLoop:
  JSR.w (Menu_StageZeroPaddedAttributeByte & $FFFF)
  DEC.w $A177
  BNE Menu_StageFiveActorAttributesLoop
  REP #$20
  TYA
  CLC
  ADC.w #$000A
  TAY
  SEP #$20
  JSR.w (Menu_StageZeroPaddedAttributeByte & $FFFF)
  JSR.w (Menu_StageZeroPaddedAttributeByte & $FFFF)
  TYA
  CLC
  ADC.b #$0B
  TAY
  SEP #$20
  JSR.w (Menu_StageZeroPaddedAttributeByte & $FFFF)
  JSR.w (Menu_StageActorStatByte & $FFFF)
  INY
  JSR.w (Menu_StageActorStatByte & $FFFF)
  JSR.w (Menu_SwapAttributeRenderPairs & $FFFF)
  LDX.w #$0000
  LDY.w #$0000
  LDA.b #$03
  STA.w $A178
  STZ.w RAM_MENU_BYTE_COUNTER & $FFFF
Menu_RenderPartyAttributeValuesRowLoop:
  LDA.b #$05
  STA.w $A177
Menu_RenderPartyAttributeValuesColumnLoop:
  LDA.w $A1E1,y
  XBA
  LDA.w $A1E0,y
  INY
  INY
  PHY
  TAY
  PHY
  PHX
  JSR.w (Menu_RenderActorStatColumn & $FFFF)
  PLX
  PLY
  JSR.w (Menu_FormatWordDecimalGlyphs & $FFFF)
  JSR.w (Menu_AppendSpace & $FFFF)
  JSR.w (Menu_AppendThreeDigitGlyphs & $FFFF)
  REP #$20
  LDA.w RAM_MENU_BYTE_COUNTER & $FFFF
  AND.w #$00FF
  CMP.w #$0002
  BNE Menu_RenderSecondaryAttributeMarker
  LDA.w #$A8A9
  STA.w (SAVE_MENU_TEXT_STAGING_NEAR - $04),x
  BRA Menu_AdvancePartyAttributeValueColumn

Menu_RenderSecondaryAttributeMarker:
  CMP.w #$0003
  BNE Menu_AdvancePartyAttributeValueColumn
  LDA.w #$9F9D
  STA.w (SAVE_MENU_TEXT_STAGING_NEAR - $04),x
Menu_AdvancePartyAttributeValueColumn:
  SEP #$20
  PLY
  INC.w RAM_MENU_BYTE_COUNTER & $FFFF
  DEC.w $A177
  BNE Menu_RenderPartyAttributeValuesColumnLoop
  JSR.w (Menu_AppendLineBreak & $FFFF)
  DEC.w $A178
  BNE Menu_RenderPartyAttributeValuesRowLoop
  PHX
  LDX.w #$68C0
  STX.w SaveMenuRenderControl.vram_word
  LDX.w #$0280
  STX.w SaveMenuRenderControl.transfer_bytes
  LDX.w #$0140
  STX.w SaveMenuRenderControl.vram_stride
  PLX
  LDA.b #$03
  STA.w RAM_MENU_COUNT_OR_OFFSET & $FFFF
  JSR.w (Menu_RenderTextRows & $FFFF)
  RTS

Menu_SwapAttributeRenderPairs:
  LDX.w $A1EA
  LDY.w $A1EC
  STX.w $A1EC
  STY.w $A1EA
  LDX.w $A1EE
  LDY.w $A1F0
  STX.w $A1F0
  STY.w $A1EE
  RTS

Menu_StageZeroPaddedAttributeByte:
  LDA.w SAVE_CHARACTER1_STATS_NEAR,y
  STA.w $A1E0,x
  INX
  STZ.w $A1E0,x
  INX
  INY
  RTS

Menu_StageActorStatByte:
  JSR.w (Menu_FormatActorStatColumn & $FFFF)
Menu_FormatActorStatColumn:
  LDA.w SAVE_CHARACTER1_STATS_NEAR,y
  STA.w $A1E0,x
  INX
  INY
  RTS

Menu_RenderActorStatColumn:
  LDA.w RAM_MENU_BYTE_COUNTER & $FFFF
  CMP.b #$0A
  BCS Menu_ReturnWhenStatRowIsOutsideActorColumns
  JSR.w (Menu_SelectStatCellCoordinates & $FFFF)
  JSR.w (Menu_AppendRenderedStatValues & $FFFF)
Menu_ReturnWhenStatRowIsOutsideActorColumns:
  RTS

Menu_AppendRenderedStatValues:
  PHB
  LDA.b #$00
  PHA
  PLB
  LDA.b #$10
  JSR.w (Menu_CopyStatLayoutTemplate & $FFFF)
  REP #$20
  LDA.l ((MenuLifecycleState.next_tile_word & $FFFF) | $7E0000)
  PHA
  STA.w VMADDL
  LDA.w MenuPartySelectionWork.party_slot
  AND.w #$00FF
  CLC
  ADC.w #$0003
  XBA
  ASL
  ASL
  CLC
  ADC.w #$204E
  TAX
  LDA.w RDMPYL
  JSR.w (Menu_RenderStatHeaderCells & $FFFF)
  PLA
  CLC
  ADC.w #$0040
  STA.l ((MenuLifecycleState.next_tile_word & $FFFF) | $7E0000)
  SEP #$20
  PLB
  RTS

Menu_RenderStatHeaderCells:
  PHA
  CPY.w #$0000
  BEQ Menu_RenderStatHeaderAfterFill
Menu_RenderStatHeaderFillLoop:
  STX.w VMDATAL
  DEY
  BNE Menu_RenderStatHeaderFillLoop
Menu_RenderStatHeaderAfterFill:
  PLA
  BEQ Menu_ReturnAfterStatHeader
  ASL
  STA.l RAM_MENU_VALUE_WORK
  LDA.w MenuPartySelectionWork.party_slot
  AND.w #$00FF
  CLC
  ADC.w #$0003
  XBA
  ASL
  ASL
  CLC
  ADC.l RAM_MENU_VALUE_WORK
  CLC
  ADC.w #$2030
  STA.w VMDATAL
Menu_ReturnAfterStatHeader:
  RTS

Menu_SelectStatCellCoordinates:
  PHB
  LDA.b #$00
  PHA
  PLB
  LDA.l RAM_MENU_BYTE_COUNTER
  CMP.b #$05
  BEQ Menu_SelectStatCoordinatesForRowFive
  CMP.b #$07
  BEQ Menu_SelectStatCoordinatesForRowsSevenOrNine
  CMP.b #$09
  BNE Menu_ReturnAfterStatCoordinateSelection
Menu_SelectStatCoordinatesForRowsSevenOrNine:
  LDA.b #$00
  PHA
  PLB
  DEY
  REP #$20
  TYA
  LSR
  LSR
  LSR
  TAY
  SEP #$20
  BRA Menu_ReturnAfterStatCoordinateSelection

Menu_SelectStatCoordinatesForRowFive:
  LDA.b #$00
  PHA
  PLB
  TYA
  STA.w M7A
  XBA
  STA.w M7A
  LDA.b #$0A
  STA.w M7B
  LDY.w MPYL
  LDA.b #$10
  STA.w M7B
  JSR.w (Menu_CopyStatLayoutTemplate & $FFFF)
Menu_ReturnAfterStatCoordinateSelection:
  PLB
  RTS

Menu_RenderPartyStatusDetails:
  LDX.w #$0000
  JSR.w (Menu_CopyActorDisplayName & $FFFF)
  JSR.w (Menu_AppendCharacterLevel & $FFFF)
  JSR.w (Menu_AppendHpDetails & $FFFF)
  JSR.w (Menu_AppendMpDetails & $FFFF)
  JSR.w (Menu_AppendExperience & $FFFF)
  JSR.w (Menu_AppendExperienceUntilNextLevel & $FFFF)
  REP #$20
  JSR.w (Menu_GetSelectedActorStatusFlags & $FFFF)
  SEP #$20
  BNE Menu_RenderPartyStatusFlagText
  JSR.w (Menu_AppendManaPower & $FFFF)
  JSR.w (Menu_AppendLineBreak & $FFFF)
  JSR.w (Menu_AppendMoney & $FFFF)
  BRA Menu_RenderPartyStatusDetailsCommon

Menu_RenderPartyStatusFlagText:
  JSR.w (Menu_AppendStatusFlagText & $FFFF)
Menu_RenderPartyStatusDetailsCommon:
  PHX
  LDX.w #$6C20
  STX.w SaveMenuRenderControl.vram_word
  LDX.w #$0380
  STX.w SaveMenuRenderControl.transfer_bytes
  LDX.w #$01C0
  STX.w SaveMenuRenderControl.vram_stride
  PLX
  LDA.b #$09
  STA.w $A171
  REP #$20
  JSR.w (Menu_GetSelectedActorStatusFlags & $FFFF)
  SEP #$20
  BEQ Menu_RenderPartyStatusTextRows
  LDA.b #$0A
  STA.w $A171
Menu_RenderPartyStatusTextRows:
  JSR.w (Menu_RenderTextRows & $FFFF)
  RTS

Menu_AppendStatusFlagText:
  REP #$20
  STA.w $A167
  LDA.w #$0010
  LDY.w #$0000
  STY.w $A169
Menu_AppendStatusFlagText_NextFlag:
  PHA
  ASL.w $A167
  BCC Menu_AppendStatusFlagText_CheckLimit
  PHY
  PHX
  TYA
  ASL
  TAX
  LDA.l MenuStatusPointerUnconscious,x
  TAY
  PLX
  SEP #$20
  JSR.w (Menu_CopyBankC7MenuString & $FFFF)
  JSR.w (Menu_AppendLineBreak & $FFFF)
  REP #$20
  PLY
Menu_AppendStatusFlagText_CheckLimit:
  LDA.w $A169
  CMP.w #$0004
  BEQ Menu_AppendStatusFlagText_Finish
  PLA
  INY
  DEC
  BNE Menu_AppendStatusFlagText_NextFlag
  LDY.w $A169
Menu_AppendStatusFlagText_PadRows:
  SEP #$20
  JSR.w (Menu_AppendLineBreak & $FFFF)
  REP #$20
  INY
  CPY.w #$0004
  BNE Menu_AppendStatusFlagText_PadRows
  PHA
Menu_AppendStatusFlagText_Finish:
  PLA
  SEP #$20
  RTS

Menu_AppendExperience:
  LDY.w #(MenuDetailTextExperience & $FFFF)
  JSR.w (Menu_CopyBankC7MenuString & $FFFF)
  PHX
  JSR.w (Menu_GetSelectedActorDisplacement & $FFFF)
  LDX.w #$0000
  LDA.b #$04
Menu_AppendExperience_CopyValueByte:
  XBA
  LDA.w RAM_CHARACTER_SLOT1_EXPERIENCE & $FFFF,y
  STA.w RAM_MENU_MONEY_DIGITS_WORK & $FFFF,x
  INX
  INY
  XBA
  DEC
  BNE Menu_AppendExperience_CopyValueByte
  JSL.l Menu_ConvertMoneyToDecimal
  PLX
  JSR.w (Menu_AppendMoneyDigits & $FFFF)
  JSR.w (Menu_AppendLineBreak & $FFFF)
  RTS

Menu_AppendExperienceUntilNextLevel:
  LDA.w $A16E
  CMP.b #$63
  BEQ Menu_AppendExperienceUntilNextLevel_AppendLineBreak
  LDY.w #(MenuDetailTextExperienceForNextLevel & $FFFF)
  JSR.w (Menu_CopyBankC7MenuString & $FFFF)
  PHX
  JSR.w (Menu_ReadSelectedActorExperience & $FFFF)
  JSL.l Menu_ConvertMoneyToDecimal
  PLX
  JSR.w (Menu_AppendMoneyDigits & $FFFF)
Menu_AppendExperienceUntilNextLevel_AppendLineBreak:
  JSR.w (Menu_AppendLineBreak & $FFFF)
  RTS

Menu_AppendManaPower:
  LDY.w #(MenuDetailTextManaPower & $FFFF)
  JSR.w (Menu_CopyBankC7MenuString & $FFFF)
  JSL.l Menu_CountRestoredManaSeeds
  JSR.w (Menu_AppendManaPowerDigit & $FFFF)
  RTS

Menu_AppendManaPowerDigit:
  CLC
  ADC.b #$B5
  STA.w (SAVE_MENU_TEXT_STAGING_NEAR + $01),x
  LDA.b #$80
  STA.w SAVE_MENU_TEXT_STAGING_NEAR,x
  INX
  INX
  JSR.w (Menu_AppendLineBreak & $FFFF)
  RTS

Menu_AppendMoney:
  LDY.w #(MenuDetailTextMoney & $FFFF)
  JSR.w (Menu_CopyBankC7MenuString & $FFFF)
  PHX
  LDY.w #$0000
  LDA.b #$04
  LDX.w #$0000
Menu_AppendMoney_CopyValueByte:
  XBA
  LDA.w RAM_PARTY_MONEY & $FFFF,x
  STA.w RAM_MENU_MONEY_DIGITS_WORK & $FFFF,y
  INX
  INY
  XBA
  DEC
  BNE Menu_AppendMoney_CopyValueByte
  JSL.l Menu_ConvertMoneyToDecimal
  PLX
  JSR.w (Menu_AppendMoneyDigits & $FFFF)
  LDY.w #(MenuCurrencySuffix & $FFFF)
  JSR.w (Menu_CopyBankC7MenuString & $FFFF)
  RTS

Menu_AppendHpDetails:
  LDA.b #$04
  JSR.w (Menu_AppendTextColumnPosition & $FFFF)
  LDY.w #(MenuDetailTextHp & $FFFF)
  JSR.w (Menu_CopyBankC7MenuString & $FFFF)
  JSR.w (Menu_GetSelectedActorDisplacement & $FFFF)
  PHY
  REP #$20
  LDA.w RAM_CHARACTER_SLOT1_CURRENT_HP & $FFFF,y
  TAY
  SEP #$20
  JSR.w (Menu_FormatWordDecimalGlyphs & $FFFF)
  JSR.w (Menu_AppendThreeDigitGlyphs & $FFFF)
  LDA.b #$C1
  STA.w SAVE_MENU_TEXT_STAGING_NEAR,x
  INX
  PLY
  REP #$20
  LDA.w RAM_CHARACTER_SLOT1_MAX_HP & $FFFF,y
  TAY
  SEP #$20
  JSR.w (Menu_FormatWordDecimalGlyphs & $FFFF)
  JSR.w (Menu_AppendThreeDigitGlyphs & $FFFF)
  JSR.w (Menu_AppendLineBreak & $FFFF)
  RTS

Menu_AppendMpDetails:
  LDA.l MenuPartySelectionWork.party_slot
  BEQ Menu_AppendMpDetails_AppendLineBreak
  LDA.b #$04
  JSR.w (Menu_AppendTextColumnPosition & $FFFF)
  LDY.w #(MenuDetailTextMp & $FFFF)
  JSR.w (Menu_CopyBankC7MenuString & $FFFF)
  JSR.w (Menu_GetSelectedActorDisplacement & $FFFF)
  PHY
  LDA.b #$00
  XBA
  LDA.w RAM_CHARACTER_SLOT1_CURRENT_MP & $FFFF,y
  TAY
  JSR.w (Menu_AppendTwoDigitNumber & $FFFF)
  LDA.b #$C1
  STA.w SAVE_MENU_TEXT_STAGING_NEAR,x
  INX
  JSR.w (Menu_AppendSpace & $FFFF)
  PLY
  LDA.b #$00
  XBA
  LDA.w RAM_CHARACTER_SLOT1_MAX_MP & $FFFF,y
  TAY
  JSR.w (Menu_AppendTwoDigitNumber & $FFFF)
Menu_AppendMpDetails_AppendLineBreak:
  JSR.w (Menu_AppendLineBreak & $FFFF)
  RTS

Menu_AppendCharacterLevel:
  LDA.b #$04
  JSR.w (Menu_AppendTextColumnPosition & $FFFF)
  LDY.w #(MenuDetailTextLevel & $FFFF)
  JSR.w (Menu_CopyBankC7MenuString & $FFFF)
  JSR.w (Menu_GetSelectedActorDisplacement & $FFFF)
  LDA.b #$00
  XBA
  LDA.w RAM_CHARACTER_SLOT1_LEVEL & $FFFF,y
  INC
  STA.w $A16E
  TAY
  JSR.w (Menu_AppendTwoDigitNumber & $FFFF)
  JSR.w (Menu_AppendLineBreak & $FFFF)
  RTS

Menu_CopyActorDisplayName:
  LDA.b #$04
  JSR.w (Menu_AppendTextColumnPosition & $FFFF)
  LDA.b #$00
  XBA
  LDA.l MenuPartySelectionWork.party_slot
  ASL
  ASL
  STA.w $A173
  ASL
  CLC
  ADC.w $A173
  TAY
  LDA.b #$0C
Menu_CopyActorDisplayName_NextGlyph:
  XBA
  LDA.w RAM_CHARACTER_NAMES & $FFFF,y
  BEQ Menu_CopyActorDisplayName_AppendLineBreak

; Swap the glyph out of A to decrement the remaining twelve-byte budget.
Menu_AppendStatusGlyphAndAdvance:
  STA.w SAVE_MENU_TEXT_STAGING_NEAR,x
  INX
  INY
  XBA
  DEC
  BNE Menu_CopyActorDisplayName_NextGlyph
Menu_CopyActorDisplayName_AppendLineBreak:
  JSR.w (Menu_AppendLineBreak & $FFFF)
  RTS

Menu_ReadSelectedActorExperience:
  JSR.w (Menu_GetSelectedActorDisplacement & $FFFF)
  LDA.b #$03
  LDX.w #$0000
  SEC
Menu_ReadSelectedActorExperience_SubtractByte:
  XBA
  LDA.w RAM_CHARACTER_SLOT1_EXPERIENCE_TO_NEXT_LEVEL & $FFFF,y
  SBC.w RAM_CHARACTER_SLOT1_EXPERIENCE & $FFFF,y
  STA.w RAM_MENU_MONEY_DIGITS_WORK & $FFFF,x
  INY
  INX
  XBA
  DEC
  BNE Menu_ReadSelectedActorExperience_SubtractByte
  RTS

Menu_GetSelectedActorDisplacement:
  REP #$20
  LDA.l MenuPartySelectionWork.party_slot
  AND.w #$00FF
  XBA
  ASL
  TAY
  SEP #$20
  RTS

Menu_GetSelectedActorStatusFlags:
  PHX
  LDA.l MenuPartySelectionWork.party_slot
  XBA
  AND.w #$FF00
  ASL
  TAX
  LDA.w RAM_CHARACTER_SLOT1_STATUS_FLAGS_1 & $FFFF,x
  PLX
  AND.w #$FFFC
  RTS

; Copy a zero-terminated menu string from CA:Y. Preserve the caller's data bank through the
; shared return. The wrappers require M8 and X16.
Menu_CopyBankCaMenuString:
  PHB
  LDA.b #bank(WeaponAndMagicDescriptionTextBank)
  PHA
  PLB
  BRA Menu_CopyStringToTextBuffer

; Select the menu-string bank. X is the byte cursor in the shared $7E9C00 staging buffer.
Menu_CopyBankC7MenuString:
  PHB
  LDA.b #bank(MenuWeaponDetailsOpeningTokens)
  PHA
  PLB

; Stop with Y at the terminator. Only nonzero bytes advance X and Y.
Menu_CopyStringToTextBuffer:
  LDA.w $0000,y
  BEQ Menu_RestoreStringDataBankAndReturn
  STA.l ($7E0000 | SAVE_MENU_TEXT_STAGING_NEAR),x
  INX
  INY
  BRA Menu_CopyStringToTextBuffer

Menu_RestoreStringDataBankAndReturn:
  PLB
  RTS

StatusMenu_AppendSelectedPartyObject:
  LDA.b #$00
  XBA
  LDA.l MenuPartySelectionWork.party_slot
  ASL
  TAX
  JSR (StatusMenuPartyObjectHandlers & $FFFF,x)
  RTS

StatusMenu_BuildLayoutTiles:
  REP #$20
  LDA.w #$2050
  LDX.w #$00E2
  LDY.w #$0005
  JSR.w (StatusMenu_FillLayoutRows & $FFFF)
  LDX.w #$00EC
  LDY.w #$0002
  JSR.w (StatusMenu_FillLayoutRows & $FFFF)
  JSR.w (Menu_GetSelectedActorStatusFlags & $FFFF)
  BEQ StatusMenu_BuildLayoutTiles_Upload
  LDX.w #$0402
  LDY.w #$000E
  LDA.w MenuTilemapStaging.tilemap_staging,x
  ORA.w #$1400
  JSR.w (StatusMenu_FillMarkedRows & $FFFF)
  LDA.w #$2022
  STA.w (MenuTilemapStaging.tilemap_staging + $500)
  STA.w (MenuTilemapStaging.tilemap_staging + $540)
  LDA.w #$6022
  STA.w (MenuTilemapStaging.tilemap_staging + $51E)
  STA.w (MenuTilemapStaging.tilemap_staging + $55E)
StatusMenu_BuildLayoutTiles_Upload:
  SEP #$20
  JSL.l Menu_UploadLayoutTilemapLong
  RTS

StatusMenu_FillMarkedRows:
  STY.w $A173
  LDY.w #$0004
  BRA StatusMenu_FillLayoutRows_SetRowCount

StatusMenu_FillLayoutRows:
  STY.w $A173
  LDY.w #$000A
StatusMenu_FillLayoutRows_SetRowCount:
  STY.w $A171
StatusMenu_FillLayoutRows_NextRow:
  LDY.w $A173
  PHX
StatusMenu_FillLayoutRows_NextTilePair:
  STA.w MenuTilemapStaging.tilemap_staging,x
  INC
  INC
  STA.w (MenuTilemapStaging.tilemap_staging + $40),x
  INX
  INX
  INC
  INC
  DEY
  BNE StatusMenu_FillLayoutRows_NextTilePair
  TAY
  PLA
  CLC
  ADC.w #$0080
  TAX
  TYA
  DEC.w $A171
  BNE StatusMenu_FillLayoutRows_NextRow
  RTS

StatusMenu_BuildMaskStripTiles:
  LDA.b #$10
  STA.w RAM_MENU_BYTE_COUNTER & $FFFF
  LDX.w #$0000
  LDY.w #$0080
  STY.w $A1C7
StatusMenu_BuildMaskStripTiles_NextPattern:
  LDA.w $A1C7
  JSR.w (StatusMenu_AppendStripTilePairs & $FFFF)
  LDA.b #$00
  JSR.w (StatusMenu_AppendStripTilePairs & $FFFF)
  LDA.w $A1C8
  JSR.w (StatusMenu_AppendStripTilePairs & $FFFF)
  LDA.b #$00
  JSR.w (StatusMenu_AppendStripTilePairs & $FFFF)
  SEC
  ROR.w $A1C7
  ROR.w $A1C8
  DEC.w RAM_MENU_BYTE_COUNTER & $FFFF
  BNE StatusMenu_BuildMaskStripTiles_NextPattern
  LDX.w #$0200
  STX.w SaveMenuRenderControl.transfer_bytes
  LDX.w #$6180
  STX.w SaveMenuRenderControl.vram_word
  JSL.l Menu_UploadCurrentTextRowLong
  RTS

StatusMenu_AppendStripTilePairs:
  LDY.w #$0004
StatusMenu_AppendStripTilePairs_NextPair:
  STA.w (MenuTilemapStaging.tilemap_staging + $400),x
  INX
  STA.w (MenuTilemapStaging.tilemap_staging + $400),x
  INX
  DEY
  BNE StatusMenu_AppendStripTilePairs_NextPair
  RTS

Menu_CopyStatLayoutTemplate:
  STY.w WRDIVL
  STA.w WRDIVB
  NOP
  NOP
  NOP
  NOP
  NOP
  NOP
  NOP
  NOP
  LDY.w RDDIVL
  RTS

; Use the low byte of A as an actor slot with a $0200-byte stride. Return the byte at $7EE000+offset
; minus one for the caller's equality test.
Menu_ReadActorSlotStatusMinusOne:
  REP #$20
  AND.w #$00FF
  XBA
  ASL
  TAX
  SEP #$20
  LDA.l Characters[0].present,x
  DEC
  RTL

; Increment the slot and compare against three. The mode-seven caller uses the result to probe the
; next actor record.
Menu_AdvanceThreeSlotIndex:
  INC
  CMP.b #$03
  BNE Menu_AdvanceThreeSlotIndex_ReturnInRange
  LDA.b #$00
Menu_AdvanceThreeSlotIndex_ReturnInRange:
  RTL

; Reserve six text rows before either weapon or spell detail layout is built.
Menu_AppendSixDetailLineBreaks:
  LDX.w #$0000
  LDA.b #$06
Menu_AppendSixDetailLineBreaks_NextLine:
  XBA
  JSR.w (Menu_AppendLineBreak & $FFFF)
  XBA
  DEC
  BNE Menu_AppendSixDetailLineBreaks_NextLine
  RTS

dataStructs StatusMenuPartyObjectHandlers: BankPointer count 3 firstindex 0
  [0] = { offset = (StatusMenu_AppendFirstPartyObject & $FFFF) }
  [1] = { offset = (StatusMenu_AppendSecondPartyObject & $FFFF) }
  [2] = { offset = (StatusMenu_AppendThirdPartyObject & $FFFF) }
endDataStructs

; Stage help text, layout and object graphics. Clamp the saved auto-charge option before drawing the
; cursor.
Menu_InitializeActionGridEditor:
  LDA.b #$04
  STA.w RAM_MENU_HELP_TEXT_ID & $FFFF
  LDA.b #$00
  XBA
  LDA.l MenuPartySelectionWork.party_slot
  STA.w RAM_MENU_ENTRY_ARGUMENT_Y & $FFFF
  TAX
  LDA.w SavedMenuConfiguration.range_a257,x
  STA.w RAM_MENU_MONEY_DIGITS_WORK & $FFFF
  JSL.l Menu_RebuildLayoutAndTextLong
  JSR.w (Menu_BuildAutoChargeOptionRows & $FFFF)
  JSL.l Menu_UploadLayoutTilemapLong
  JSL.l Menu_HideAllStagedObjectsLong
  JSR.w (SaveMenu_UploadObjectGraphicsAndPalettes & $FFFF)
  LDA.w RAM_MENU_CURSOR_Y & $FFFF
  STA.w RAM_MENU_BYTE_COUNTER & $FFFF
  LDA.b #$00
  XBA
  LDA.w RAM_MENU_ENTRY_ARGUMENT_Y & $FFFF
  TAX
  LDA.w RAM_AUTO_CHARGE_CONFIGURATION & $FFFF,x
  CMP.w RAM_MENU_BYTE_COUNTER & $FFFF
  BCC Menu_StoreClampedChargeSelection
  LDA.w RAM_MENU_BYTE_COUNTER & $FFFF

; Save the lesser of the configured charge selection and the current weapon limit before positioning
; the cursor.
Menu_StoreClampedChargeSelection:
  STA.w RAM_SAVE_SELECTED_SLOT & $FFFF
  JSL.l Menu_PositionAutoChargeCursor
  JSL.l NameEntry_DrawCursor
  JSL.l Menu_AppendSelectedPartyPortrait
  JSL.l Menu_UploadStagedOamLong
  JSL.l Menu_ResetInputPollStateLong
  LDA.b #$0A
  STA.w $A19F
  LDA.b #$20
  TRB.w RAM_MENU_OPERATION_FLAGS & $FFFF
  RTL

; Position the auto-charge cursor at Y=30 hex plus sixteen pixels per selection and fixed X=E3 hex.
Menu_PositionAutoChargeCursor:
  LDA.w RAM_SAVE_SELECTED_SLOT & $FFFF
  ASL
  ASL
  ASL
  ASL
  CLC
  ADC.b #$30
  STA.w RAM_MENU_CURSOR_Y & $FFFF
  LDA.b #$E3
  STA.w RAM_MENU_CURSOR_X & $FFFF
  RTL

; Decode the emitted cap glyph, then write paired tile words for each admitted charge row.
Menu_BuildAutoChargeOptionRows:
  JSR.w (Menu_LoadActionGridActorWeaponType & $FFFF)
  LDX.w #$0000
  JSR.w (Menu_AppendAutoChargeLimitGlyph & $FFFF)
  REP #$20
  LDA.w SAVE_MENU_TEXT_STAGING_NEAR
  SEC
  SBC.w #$00B5
  INC
  AND.w #$00FF
  STA.w RAM_MENU_SELECTION_COUNT & $FFFF
  STA.w RAM_MENU_BYTE_COUNTER & $FFFF
  LDX.w #$01BA
  LDA.w #$2180
Menu_BuildAutoChargeOptionRows_NextChargeRow:
  STA.w MenuTilemapStaging.tilemap_staging,x
  INC
  INC
  STA.w (MenuTilemapStaging.tilemap_staging + $40),x
  PHA
  TXA
  CLC
  ADC.w #$0080
  TAX
  PLA
  INC
  INC
  DEC.w RAM_MENU_BYTE_COUNTER & $FFFF
  BNE Menu_BuildAutoChargeOptionRows_NextChargeRow
  RTS

; Use the selected actor's 512-byte record stride and copy the active weapon type to the menu byte
; counter.
Menu_LoadActionGridActorWeaponType:
  LDA.l MenuPartySelectionWork.party_slot
  REP #$20
  XBA
  AND.w #$FF00
  ASL
  TAX
  SEP #$20
  LDA.w Characters[0].weapon_type & $FFFF,x
  STA.w RAM_MENU_BYTE_COUNTER & $FFFF
  RTS

; Store the selected grid cell and auto-charge setting for the active actor. Rebuild the two grid
; parameters through their ROM lookup tables before restarting the actor script.
Menu_CommitActionGridConfiguration:
  LDA.b #$00
  XBA
  LDA.w RAM_MENU_ENTRY_ARGUMENT_Y & $FFFF
  TAY
  LDA.w RAM_MENU_MONEY_DIGITS_WORK & $FFFF
  STA.w SavedMenuConfiguration.range_a257,y
  TAX
  PHX
  LDA.l ActionGridQuadrantByCell,x
  STA.w RAM_MENU_VALUE_WORK & $FFFF
  LDA.w RAM_ACTION_GRID_QUADRANTS & $FFFF,y
  AND.b #$80
  ORA.w RAM_MENU_VALUE_WORK & $FFFF
  STA.w RAM_ACTION_GRID_QUADRANTS & $FFFF,y
  PLX
  LDA.l ActionGridConfigurationByCell,x
  STA.w RAM_ACTION_GRID_CONFIGURATION & $FFFF,y
  LDA.w RAM_SAVE_SELECTED_SLOT & $FFFF
  STA.w RAM_AUTO_CHARGE_CONFIGURATION & $FFFF,y
  REP #$20
  TYA
  XBA
  ASL
  CLC
  ADC.w #(Characters & $FFFF)
  TAX
  TYA
  SEP #$20
  CLC
  ADC.b #$80
  JSL.l ActorScript_InitializeLongCall
  RTL

; Leave coordinates unchanged outside menu mode 4. In mode 4, derive legacy cursor X=(A136 & FC)+6
; and Y=4*(A136 & 3)+6. Tab 2 increments X and decrements Y. Both coordinates wrap as bytes.
Menu_AdjustNamingCursorForMode4:
  LDA.w RAM_MENU_MODE & $FFFF
  CMP.b #$04
  BNE Menu_AdjustNamingCursorForMode4_Return
  LDA.w RAM_MENU_MONEY_DIGITS_WORK & $FFFF
  PHA
  AND.b #$03
  ASL
  ASL
  CLC
  ADC.b #$06
  STA.w RAM_MENU_CURSOR_Y & $FFFF
  PLA
  AND.b #$FC
  CLC
  ADC.b #$06
  STA.w RAM_MENU_CURSOR_X & $FFFF
  LDA.w RAM_MENU_ENTRY_ARGUMENT_Y & $FFFF
  CMP.b #$02
  BNE Menu_AdjustNamingCursorForMode4_Return
  DEC.w RAM_MENU_CURSOR_Y & $FFFF
  INC.w RAM_MENU_CURSOR_X & $FFFF

Menu_AdjustNamingCursorForMode4_Return:
  RTS

; Append four object records in a 2x2 block by changing the legacy cursor fields between calls.
; Consume eight ROM descriptor bytes and sixteen staging bytes, leaving both legacy cursor fields
; incremented once. Physical OAM X uses legacy cursor Y.
SaveMenu_AppendObjectBlock2x2:
  JSR.w (SaveMenu_AppendObjectRecord & $FFFF)
  INC.w RAM_MENU_CURSOR_Y & $FFFF
  JSR.w (SaveMenu_AppendObjectRecord & $FFFF)
  DEC.w RAM_MENU_CURSOR_Y & $FFFF
  INC.w RAM_MENU_CURSOR_X & $FFFF
  JSR.w (SaveMenu_AppendObjectRecord & $FFFF)
  INC.w RAM_MENU_CURSOR_Y & $FFFF
  JSR.w (SaveMenu_AppendObjectRecord & $FFFF)
  RTS

; Append four bytes to menu staging 9C00+Y: legacy cursor_y times eight becomes physical OAM X,
; cursor_x times eight becomes physical OAM Y, then two C7 descriptor bytes supply tile and
; attributes. Advance staging Y by four and ROM descriptor X by two. The four-part wrapper changes
; the legacy cursor fields to build a 2x2 object.
;
; Pseudocode:
; ```c
; staging[oam_cursor++] = (legacy_cursor_y * 8) & 0xFF;
; staging[oam_cursor++] = (legacy_cursor_x * 8) & 0xFF;
; staging[oam_cursor++] = rom_descriptor[descriptor_cursor++];
; staging[oam_cursor++] = rom_descriptor[descriptor_cursor++];
; ```
SaveMenu_AppendObjectRecord:
  LDA.w RAM_MENU_CURSOR_Y & $FFFF
  ASL
  ASL
  ASL
  STA.w SAVE_MENU_TEXT_STAGING_NEAR,y
  INY
  LDA.w RAM_MENU_CURSOR_X & $FFFF
  ASL
  ASL
  ASL
  STA.w SAVE_MENU_TEXT_STAGING_NEAR,y
  INY
  LDA.l SAVE_PORTRAIT_INDEXED_ROM_BASE,x
  STA.w SAVE_MENU_TEXT_STAGING_NEAR,y
  INY
  INX
  LDA.l SAVE_PORTRAIT_INDEXED_ROM_BASE,x
  STA.w SAVE_MENU_TEXT_STAGING_NEAR,y
  INY
  INX
  RTS

; Select tile word $2090 and enter the shared action-grid writer. It writes 29 tile-word
; pairs, clears the following pair and requests tilemap upload before returning long.
Menu_RedrawActionGridBaseRows:
  LDX.w #$2090
  BRA Menu_RedrawActionGrid_BeginTilePairs

; Write 29 paired tilemap entries, clear the following pair and request a tilemap upload.
Menu_RedrawActionGridEditRows:
  LDX.w #$2108
Menu_RedrawActionGrid_BeginTilePairs:
  REP #$20
  LDA.w #$001D
  STA.w RAM_MENU_COUNT_OR_OFFSET & $FFFF
  PHX
  LDX.w #$0042
  PLA
Menu_RedrawActionGrid_NextTilePair:
  STA.w MenuTilemapStaging.tilemap_staging,x
  INC
  INC
  STA.w (MenuTilemapStaging.tilemap_staging + $40),x
  INX
  INX
  INC
  INC
  DEC.w RAM_MENU_COUNT_OR_OFFSET & $FFFF
  BNE Menu_RedrawActionGrid_NextTilePair
  STZ.w MenuTilemapStaging.tilemap_staging,x
  STZ.w (MenuTilemapStaging.tilemap_staging + $40),x
  SEP #$20
  LDA.b #$02
  TSB.w RAM_MENU_UPDATE_FLAGS & $FFFF
  RTL

ActionGridQuadrantByCell:
  db $00, $00, $02, $02, $00, $00, $02, $02, $01, $01, $03, $03, $01, $01, $03, $03

ActionGridConfigurationByCell:
  db $00, $01, $02, $03, $04, $05, $06, $07, $08, $09, $0A, $0B, $0C, $0D, $0E, $0F

Menu_InitializeSettingsPage:
  LDA.b #$07
  STA.w $A20F
  JSL.l Menu_CopyAndMaskActiveSettingsBytes
  JSL.l Menu_RebuildLayoutAndTextLong
  JSL.l Menu_HideAllStagedObjectsLong
  JSL.l Menu_UploadStagedOamLong
  JSL.l SaveMenu_UploadPaletteEntries25To27
  JSL.l Menu_BuildFourSettingsRows
  JSL.l Menu_CopyFourDisplayIndexes
  LDX.w MenuLifecycleState.controller_selection
  LDA.w $A22F,x
  AND.b #$03
  BEQ Menu_InitializeSettingsPage_Upload
  JSL.l Menu_ApplySettingsTilemapOrientation
Menu_InitializeSettingsPage_Upload:
  JSL.l Menu_UploadLayoutTilemapLong
  STZ.w $A211
  STZ.w $A180
  JSL.l Menu_ResetInputPollStateLong
  LDX.w #$0006
Menu_InitializeSettingsPage_ClearInputBytes:
  STZ.w RAM_MENU_MODE & $FFFF,x
  DEX
  BNE Menu_InitializeSettingsPage_ClearInputBytes
  LDA.b #$04
  STA.w $A1D8
  LDA.b #$80
  TRB.w $A212
  RTL

; Initialize the four display indexes at $9C00 through $9C03 to 0 through 3, scan the selected
; setting's upper bits, then redraw the four rows.
Menu_BuildFourSettingsRows:
  LDA.b #$03
  LDX.w #$0004
Menu_BuildFourSettingsRows_InitializeDisplayIndexes:
  STA.w $9BFF,x
  DEC
  DEX
  BNE Menu_BuildFourSettingsRows_InitializeDisplayIndexes
  LDX.w MenuLifecycleState.controller_selection
  LDA.w $A22F,x
  LSR
  LSR
  JSR.w (Menu_ScanSettingsOrderBits & $FFFF)
  JSR.w (Menu_DrawFourSettingsTileRows & $FFFF)
  RTL

; Clear the tile attribute at $A198 and draw the fixed rectangle using the destination at $C775D2.
; Restore DB and test the low two selected setting bits.
Menu_DrawSettingsLayout:
  STZ.w $A198
  PHB
  LDA.b #bank(MenuSettingsFirstRectangle)
  PHA
  PLB
  LDY.w #(MenuSettingsFirstRectangle.tilemap_offset & $FFFF)
  JSL.l Menu_CopyFixedRectangle76F5Long
  PLB
  LDX.w MenuLifecycleState.controller_selection
  LDA.w $A22F,x
  AND.b #$03
  BEQ Menu_DrawSettingsLayout_ReturnWithoutOrientation
  JSL.l Menu_ApplySettingsTilemapOrientation
Menu_DrawSettingsLayout_ReturnWithoutOrientation:
  RTL

; Draw four seven-column, two-row tile strips into the tilemap at $9000. The first tile word comes
; from four indexed base words and retains the destination palette bits.
Menu_DrawFourSettingsTileRows:
  REP #$20
  LDA.w #$0000
  STA.w $A171
Menu_DrawFourSettingsTileRows_NextSetting:
  LDA.w $A171
  ASL
  ASL
  TAX
  LDA.w $A1E0,x
  CLC
  ADC.w #$0042
  PHA
  LDA.w $A171
  TAX
  LDA.w $9C00,x
  AND.w #$00FF
  ASL
  TAX
  LDA.l MenuSettingsTileBaseWords,x
  LDY.w #$0007
  PLX
  PHA
  LDA.w MenuTilemapStaging.tilemap_staging,x
  AND.w #$1C00
  STA.w $A173
  PLA
  ORA.w $A173
Menu_DrawFourSettingsTileRows_NextTilePair:
  STA.w MenuTilemapStaging.tilemap_staging,x
  INC
  INC
  STA.w (MenuTilemapStaging.tilemap_staging + $40),x
  INC
  INC
  INX
  INX
  DEY
  BNE Menu_DrawFourSettingsTileRows_NextTilePair
  INC.w $A171
  LDA.w #$0004
  CMP.w $A171
  BNE Menu_DrawFourSettingsTileRows_NextSetting
  SEP #$20
  RTS

Menu_CycleSettingsDisplayIndexForward:
  LDA.b #$01
  BRA Menu_ApplyCycledSettingsDisplayIndex

Menu_CycleSettingsDisplayIndexBackward:
  LDA.b #$FF
Menu_ApplyCycledSettingsDisplayIndex:
  STA.w RAM_MENU_BYTE_COUNTER & $FFFF
  LDX.w #$0004
Menu_ApplyCycledSettingsDisplayIndex_SaveIndexes:
  LDA.w $9C07,x
  STA.w $9C03,x
  DEX
  BNE Menu_ApplyCycledSettingsDisplayIndex_SaveIndexes
  LDA.b #$00
  XBA
  LDA.w $A211
  TAX
  LDA.w $9C00,x
  CLC
  ADC.w RAM_MENU_BYTE_COUNTER & $FFFF
  AND.b #$03
  STA.w $9C00,x
  PHA
  TXY
  LDX.w #$FFFF
Menu_ApplyCycledSettingsDisplayIndex_FindIndex:
  INX
  CMP.w $9C04,x
  BNE Menu_ApplyCycledSettingsDisplayIndex_FindIndex
  LDA.w $9C04,y
  STA.w $9C04,x
  PLA
  STA.w $9C04,y
  JSR.w (Menu_DrawFourSettingsTileRows & $FFFF)
  LDA.b #$02
  TSB.w RAM_MENU_UPDATE_FLAGS & $FFFF
  LDA.b #$80
  TSB.w $A212
  RTL

Menu_FindSettingsOrderForDisplay:
  LDX.w #$0000
  STX.w $A1A2
  LDA.b #$18
  STA.w $A198
Menu_FindSettingsOrderForDisplay_NextOrder:
  LDA.w $A198
  BEQ Menu_FindSettingsOrderForDisplay_Return
  LDX.w $A1A2
  LDA.l MenuSettingsDisplayOrderBits,x
  STA.w $A1CB
  INX
  STX.w $A1A2
  LDX.w MenuLifecycleState.controller_selection
  LDA.w $A22F,x
  AND.b #$03
  ORA.w $A1CB
  STA.w $A22F,x
  JSL.l Menu_BuildFourSettingsRows
  JSR.w (Menu_CompareSettingsDisplayOrder & $FFFF)
  PHP
  DEC.w $A198
  PLP
  BNE Menu_FindSettingsOrderForDisplay_NextOrder
  JSL.l Menu_CopyFourDisplayIndexes
Menu_FindSettingsOrderForDisplay_Return:
  RTL

Menu_CompareSettingsDisplayOrder:
  LDA.b #$04
  LDX.w #$0000
Menu_CompareSettingsDisplayOrder_NextIndex:
  XBA
  LDA.w $9C00,x
  CMP.w $9C04,x
  BNE Menu_CompareSettingsDisplayOrder_Return
  INX
  XBA
  DEC
  BNE Menu_CompareSettingsDisplayOrder_NextIndex
Menu_CompareSettingsDisplayOrder_Return:
  RTS

; Copy the four bytes at $9C00 through $9C03 to both four-byte groups starting at $9C04 and $9C08.
Menu_CopyFourDisplayIndexes:
  LDX.w #$0004
Menu_CopyFourDisplayIndexes_NextIndex:
  LDA.w $9BFF,x
  STA.w $9C03,x
  STA.w $9C07,x
  DEX
  BNE Menu_CopyFourDisplayIndexes_NextIndex
  RTL

; The caller shifts away the two orientation bits. The scan tests the six remaining order bits
; with Y as their index. Carry stays clear on the seventh pass, after all six pairs.
Menu_ScanSettingsOrderBits:
  XBA
  LDY.w #$0000
  LDA.b #$00
  XBA
Menu_ScanSettingsOrderBits_NextBit:
  LSR
  BCC Menu_ScanSettingsOrderBits_AdvanceAfterClearBit

; Use the current order bit to select a pair and exchange its two row indexes.
; Preserve the remaining bits in A and the bit index in Y for the next scan step.
Menu_ApplyOneSettingsSwapPair:
  PHA
  PHY
  TYA
  ASL
  TAX
  LDA.l MenuSettingsSwapPairs[0].first_slot,x
  TAY
  LDA.l MenuSettingsSwapPairs[0].second_slot,x
  TAX
  LDA.w $9C00,x
  PHA
  LDA.w $9C00,y
  STA.w $9C00,x
  PLA
  STA.w $9C00,y
  PLY
  PLA

Menu_ScanSettingsOrderBits_AdvanceAfterClearBit:
  INY
  CPY.w #$0007
  BNE Menu_ScanSettingsOrderBits_NextBit
  RTS

; Toggle the low two bits of the selected setting, swap three opposing tile-word pairs while
; toggling both flip bits, then request update mask $02.
Menu_ToggleSettingsLayoutOrientation:
  LDX.w MenuLifecycleState.controller_selection
  LDA.b #$03
  EOR.w $A22F,x
  STA.w $A22F,x

; Swap the three opposing tile-word pairs, XOR both flip bits on each word and request
; tilemap upload with mask $02. The settings toggle falls through after it updates the
; saved setting.
Menu_ApplySettingsTilemapOrientation:
  LDX.w #$006C
  LDY.w #$00B0
  REP #$20
  LDA.w #$0003
  STA.w $A171
Menu_ApplySettingsTilemapOrientation_NextMirroredPair:
  LDA.w MenuTilemapStaging.tilemap_staging,x
  PHA
  LDA.w MenuTilemapStaging.tilemap_staging,y
  EOR.w #$C000
  STA.w MenuTilemapStaging.tilemap_staging,x
  PLA
  EOR.w #$C000
  STA.w MenuTilemapStaging.tilemap_staging,y
  INX
  INX
  DEY
  DEY
  DEC.w $A171
  BNE Menu_ApplySettingsTilemapOrientation_NextMirroredPair
  SEP #$20
  LDA.b #$02
  TSB.w RAM_MENU_UPDATE_FLAGS & $FFFF
  RTL

; Copy the three indexed bytes from $A22F through $A231 into direct-page offsets $EE through $F0 and
; the mirror at $7ECC6D. Return long.
Menu_CopyThreeSettingsBytes:
  LDX.w #$0003
Menu_CopyThreeSettingsBytes_NextByte:
  LDA.w $A22E,x
  STA.b MenuSettingsCopyWork.settings_by_loop_index,x
  STA.l (RAM_PARTY_MONEY + $02),x
  DEX
  BNE Menu_CopyThreeSettingsBytes_NextByte
  RTL

; Copy three saved settings from $A237 through $A239 into the active settings at $A22F through
; $A231. Leave their low two bits at direct-page offsets $EE through $F0.
Menu_RestoreThreeSettingsBytes:
  LDX.w #$0003
Menu_RestoreThreeSettingsBytes_NextByte:
  LDA.w $A236,x
  STA.b MenuSettingsCopyWork.settings_by_loop_index,x
  DEX
  BNE Menu_RestoreThreeSettingsBytes_NextByte

; This entry skips the saved-settings copy and publishes three low-two-bit setting values.
Menu_CopyAndMaskActiveSettingsBytes:
  LDX.w #$0003
Menu_CopyAndMaskActiveSettingsBytes_NextByte:
  LDA.b MenuSettingsCopyWork.settings_by_loop_index,x
  STA.w $A22E,x
  STA.w $A236,x
  AND.b #$03
  STA.b MenuSettingsCopyWork.settings_by_loop_index,x
  DEX
  BNE Menu_CopyAndMaskActiveSettingsBytes_NextByte
  RTL

dataStructs MenuSettingsSwapPairs
  ; When settings order bit 0 is set, exchange display row indexes 0 and 3 in the four-entry order
  ; buffer.
  [0] = { first_slot = $00, second_slot = $03 }
  ; When settings order bit 1 is set, exchange display row indexes 1 and 2 in the four-entry order
  ; buffer.
  [1] = { first_slot = $01, second_slot = $02 }
  ; When settings order bit 2 is set, exchange display row indexes 1 and 3 in the four-entry order
  ; buffer.
  [2] = { first_slot = $01, second_slot = $03 }
  ; When settings order bit 3 is set, exchange display row indexes 0 and 2 in the four-entry order
  ; buffer.
  [3] = { first_slot = $00, second_slot = $02 }
  ; When settings order bit 4 is set, exchange display row indexes 0 and 1 in the four-entry order
  ; buffer.
  [4] = { first_slot = $00, second_slot = $01 }
  ; When settings order bit 5 is set, exchange display row indexes 2 and 3 in the four-entry order
  ; buffer.
  [5] = { first_slot = $02, second_slot = $03 }
endDataStructs

; One base per display row selector, in tilemap-word format.
dataStructs MenuSettingsTileBaseWords: MenuTileBase count 4 firstindex 0
  [0] = { tile_word = $2094 }
  [1] = { tile_word = $20B0 }
  [2] = { tile_word = $20CC }
  [3] = { tile_word = $20E8 }
endDataStructs

; One permutation per display order. The six swap flags occupy bits 2 through 7.
dataStructs MenuSettingsDisplayOrderBits: MenuOrderMask count 24 firstindex 0
  [0] = { swap_flags = $00 }
  [1] = { swap_flags = $80 }
  [2] = { swap_flags = $08 }
  [3] = { swap_flags = $88 }
  [4] = { swap_flags = $90 }
  [5] = { swap_flags = $10 }
  [6] = { swap_flags = $40 }
  [7] = { swap_flags = $C0 }
  [8] = { swap_flags = $60 }
  [9] = { swap_flags = $E0 }
  [10] = { swap_flags = $38 }
  [11] = { swap_flags = $44 }
  [12] = { swap_flags = $48 }
  [13] = { swap_flags = $C8 }
  [14] = { swap_flags = $20 }
  [15] = { swap_flags = $A0 }
  [16] = { swap_flags = $30 }
  [17] = { swap_flags = $4C }
  [18] = { swap_flags = $1C }
  [19] = { swap_flags = $50 }
  [20] = { swap_flags = $84 }
  [21] = { swap_flags = $04 }
  [22] = { swap_flags = $70 }
  [23] = { swap_flags = $0C }
endDataStructs

MenuStatusOverlay_PrepareSlotSprites:
  JSR.w (MenuOverlay_InitializeStaging & $FFFF)
  LDA.b #$AA
  STA.w (MenuObjectStaging.object_staging + $200)
  LDA.b #$2A
  STA.w (MenuObjectStaging.object_staging + $201)
  JSR.w (MenuStatusOverlay_StageStatusSprites & $FFFF)
  JSR.w (MenuOverlay_AppendEndMarkerAndDispatch & $FFFF)
MenuStatusOverlay_UploadAndReturn:
  JSL.l Menu_UploadStagedOamLong
  RTS

MenuWeaponOverlay_PrepareSlotSprites:
  JSR.w (MenuOverlay_InitializeStaging & $FFFF)
  LDA.b #$AA
  STA.w (MenuObjectStaging.object_staging + $200)
  STA.w (MenuObjectStaging.object_staging + $201)
  JSR.w (MenuWeaponOverlay_StageInventorySprites & $FFFF)
  JSR.w (MenuOverlay_AppendEndMarkerAndDispatch & $FFFF)
MenuWeaponOverlay_UploadAndReturn:
  JSL.l Menu_UploadStagedOamLong
  RTS

MenuOverlay_AppendEndMarkerAndDispatch:
  LDA.b #$FF
  LDX.w $A178
  STA.l $000000,x
  LDX.w #$4300
  JSL.l MenuOverlay_LoadIconResourcesLongEntry
MenuOverlay_ReturnAfterIconLoad:
  RTS

MenuOverlay_InitializeStaging:
  LDA.b #$04
  STA.w RAM_MENU_CURSOR_X & $FFFF
  LDA.b #$01
  STA.w RAM_MENU_CURSOR_Y & $FFFF
  LDA.b #$00
  STA.w $A15B
  STZ.w $A185
  STZ.w $A184
  REP #$20
  LDA.l MenuOverlaySpriteStagingBaseWord
  STA.w $A178
  SEP #$20
  LDX.w #$3030
  STX.w $A1C7
  RTS

MenuWeaponOverlay_StageInventorySprites:
  LDX.w #$0008
  LDY.w #$0000
MenuWeaponOverlay_StageInventorySprites_NextSlot:
  LDA.w RAM_WEAPON_RANKS_AND_OWNERS & $FFFF,y
  INC
  BEQ MenuWeaponOverlay_StageInventorySprites_AdvanceSlot
  JSL.l Menu_ResolveWeaponIdAtSlotLong
  CLC
  ADC.b #$08
  PHX
  LDX.w $A178
  STA.l $000000,x
  INX
  STX.w $A178
  JSR.w (MenuOverlay_StageSpriteRecord & $FFFF)
  PLX
MenuWeaponOverlay_StageInventorySprites_AdvanceSlot:
  JSR.w (MenuOverlay_AdvanceSlotPosition & $FFFF)
  INY
  DEX
  BNE MenuWeaponOverlay_StageInventorySprites_NextSlot
  RTS

MenuStatusOverlay_StageStatusSprites:
  STZ.w RAM_MENU_BYTE_COUNTER & $FFFF
  LDY.w #$0008
MenuStatusOverlay_StageStatusSprites_NextSlot:
  JSR.w (MenuDetail_ReadSelectedActorField48 & $FFFF)
  AND.b #$3F
  BEQ MenuStatusOverlay_StageStatusSprites_AdvanceSlot
  LDA.w RAM_MENU_BYTE_COUNTER & $FFFF
  LDX.w $A178
  STA.l $000000,x
  INX
  STX.w $A178
  JSR.w (MenuOverlay_StageSpriteRecord & $FFFF)
MenuStatusOverlay_StageStatusSprites_AdvanceSlot:
  JSR.w (MenuOverlay_AdvanceSlotPosition & $FFFF)
  INC.w RAM_MENU_BYTE_COUNTER & $FFFF
  DEY
  BNE MenuStatusOverlay_StageStatusSprites_NextSlot
  RTS

MenuOverlay_AdvanceSlotPosition:
  LDA.b #$11
  STA.w RAM_MENU_CURSOR_Y & $FFFF
  LDA.w $A185
  BIT.b #$01
  BEQ MenuOverlay_AdvanceSlotPosition_IncrementIndex
  LDA.b #$01
  STA.w RAM_MENU_CURSOR_Y & $FFFF
  LDA.w RAM_MENU_CURSOR_X & $FFFF
  INC
  INC
  INC
  INC
  STA.w RAM_MENU_CURSOR_X & $FFFF
MenuOverlay_AdvanceSlotPosition_IncrementIndex:
  INC.w $A185
  RTS

MenuOverlay_StageSpriteRecord:
  LDA.w $A184
  STA.l WRDIVL
  LDA.b #$00
  STA.l WRDIVH
  XBA
  LDA.b #$03
  STA.l WRDIVB
  LDA.w $A15B
  ASL
  ASL
  TAX
  LDA.w RAM_MENU_CURSOR_Y & $FFFF
  ASL
  ASL
  ASL
  STA.w MenuObjectStaging.object_staging,x
  INX
  LDA.w RAM_MENU_CURSOR_X & $FFFF
  ASL
  ASL
  ASL
  STA.w MenuObjectStaging.object_staging,x
  INX
  REP #$20
  LDA.l RDDIVL
  XBA
  ASL
  ADC.w #$0800
  ORA.w $A1C7
  STA.w MenuObjectStaging.object_staging,x
  INC.w $A1C7
  INC.w $A1C7
  INX
  INX
  SEP #$20
  INC.w $A184
  INC.w $A15B
  RTS
  incbin "../assets/raw/077000.bin":$0129..$0135

; The geometry loader indexes each three-word table by twice the menu item index.
dataStructs DialogueGeometryOriginByItem: DialogueTileOrigin count 3 firstindex 0
  [0] = { row = 4, column = 15 }
  [1] = { row = 2, column = 15 }
  [2] = { row = 17, column = 15 }
endDataStructs

dataStructs DialogueAlternateOriginByItem: DialogueTileOrigin count 3 firstindex 0
  [0] = { row = 1, column = 1 }
  [1] = { row = 1, column = 1 }
  [2] = { row = 16, column = 10 }
endDataStructs

dataStructs DialogueTextOriginByItem: DialogueTileOrigin count 3 firstindex 0
  [0] = { row = 2, column = 2 }
  [1] = { row = 2, column = 2 }
  [2] = { row = 17, column = 11 }
endDataStructs

dataStructs DialogueWindowSizeByItem: DialogueTileSize count 3 firstindex 0
  [0] = { height = 6, width = 28 }
  [1] = { height = 2, width = 28 }
  [2] = { height = 2, width = 9 }
endDataStructs

dataStructs DialogueTextExtentByItem: DialogueTextExtent count 3 firstindex 0
  [0] = { low_byte = 3, column_limit = 28 }
  [1] = { low_byte = 1, column_limit = 28 }
  [2] = { low_byte = 1, column_limit = 9 }
endDataStructs

dataStructs DialogueTilemapTransferBytesByItem: MenuTransferSize count 3 firstindex 0
  [0] = { byte_count = $0200 }
  [1] = { byte_count = $0100 }
  [2] = { byte_count = $0500 }
endDataStructs

dataStructs DialogueVariantPaletteIndicesByStyle: DialoguePaletteSelector count 8 firstindex 0
  [0] = { triplet_index = 7 }
  [1] = { triplet_index = 3 }
  [2] = { triplet_index = 5 }
  [3] = { triplet_index = 4 }
  [4] = { triplet_index = 4 }
  [5] = { triplet_index = 6 }
  [6] = { triplet_index = 2 }
  [7] = { triplet_index = 1 }
endDataStructs

dataStructs DialogueBasePaletteIndicesByStyle: DialoguePaletteSelector count 8 firstindex 0
  [0] = { triplet_index = 0 }
  [1] = { triplet_index = 0 }
  [2] = { triplet_index = 0 }
  [3] = { triplet_index = 0 }
  [4] = { triplet_index = 0 }
  [5] = { triplet_index = 0 }
  [6] = { triplet_index = 0 }
  [7] = { triplet_index = 0 }
endDataStructs

dataStructs MenuFrameEdgeStyles: MenuFrameEdgeStyle count 8 firstindex 0
  [0] = { tile_words = [$0510, $0511, $0511, $0511, $0511, $0511, $0511, $0511, $0511, $0511, $0511, $0511, $0511, $0511, $0511] }
  [1] = { tile_words = [$0510, $0511, $0511, $0511, $0511, $0511, $0511, $0511, $0511, $0511, $0511, $0511, $0511, $0511, $0511] }
  [2] = { tile_words = [$0510, $0511, $0511, $0511, $0511, $0511, $0511, $0511, $0511, $0511, $0511, $0511, $0511, $0511, $0512] }
  [3] = { tile_words = [$8510, $8511, $8512, $8513, $C513, $8514, $8514, $8514, $8514, $8514, $8514, $8514, $8514, $8514, $8513] }
  [4] = { tile_words = [$8510, $8511, $4514, $8513, $8514, $8512, $8512, $8512, $8512, $8512, $8512, $8512, $8512, $8512, $8512] }
  [5] = { tile_words = [$0511, $0513, $0513, $0513, $0513, $0513, $0513, $0513, $0513, $0513, $0513, $0513, $0513, $0513, $0513] }
  [6] = { tile_words = [$8510, $8511, $8512, $8511, $C514, $8514, $8511, $8512, $8511, $C514, $8514, $8512, $8511, $8511, $8511] }
  [7] = { tile_words = [$0510, $0511, $0511, $0511, $0511, $0511, $0511, $0511, $0511, $0511, $0511, $0511, $0511, $0511, $0511] }
endDataStructs

dataStructs MenuFrameCornerStyles: MenuFrameCornerStyle count 8 firstindex 0
  [0] = { tile = $0513, other_tiles = [$0513, $0513, $0513] }
  [1] = { tile = $0513, other_tiles = [$0513, $0513, $0513] }
  [2] = { tile = $0513, other_tiles = [$0513, $0513, $0513] }
  [3] = { tile = $0517, other_tiles = [$0516, $8516, $8515] }
  [4] = { tile = $8517, other_tiles = [$8517, $8516, $8515] }
  [5] = { tile = $0512, other_tiles = [$0512, $0510, $0510] }
  [6] = { tile = $8517, other_tiles = [$8517, $8515, $8515] }
  [7] = { tile = $0512, other_tiles = [$0512, $0513, $0513] }
endDataStructs

dataStructs DialogueDtePairs
  ; Dialogue token $60 emits "e ". Long tokens $D3-$E1 also select short entries $70-$7E.
  [0] = { first_glyph = $85, second_glyph = $80 }
  ; Dialogue token $61 emits " t".
  [1] = { first_glyph = $80, second_glyph = $94 }
  ; Dialogue token $62 emits "s ".
  [2] = { first_glyph = $93, second_glyph = $80 }
  ; Dialogue token $63 emits "in".
  [3] = { first_glyph = $89, second_glyph = $8E }
  ; Dialogue token $64 emits "ou".
  [4] = { first_glyph = $8F, second_glyph = $95 }
  ; Dialogue token $65 emits "t ".
  [5] = { first_glyph = $94, second_glyph = $80 }
  ; Dialogue token $66 emits "an".
  [6] = { first_glyph = $81, second_glyph = $8E }
  ; Dialogue token $67 emits "he".
  [7] = { first_glyph = $88, second_glyph = $85 }
  ; Dialogue token $68 emits "er".
  [8] = { first_glyph = $85, second_glyph = $92 }
  ; Dialogue token $69 emits "re".
  [9] = { first_glyph = $92, second_glyph = $85 }
  ; Dialogue token $6A emits "on".
  [10] = { first_glyph = $8F, second_glyph = $8E }
  ; Dialogue token $6B emits "d ".
  [11] = { first_glyph = $84, second_glyph = $80 }
  ; Dialogue token $6C emits "..".
  [12] = { first_glyph = $BF, second_glyph = $BF }
  ; Dialogue token $6D emits "or".
  [13] = { first_glyph = $8F, second_glyph = $92 }
  ; Dialogue token $6E emits "ha".
  [14] = { first_glyph = $88, second_glyph = $81 }
  ; Dialogue token $6F emits "ll".
  [15] = { first_glyph = $8C, second_glyph = $8C }
  ; Dialogue token $70 or $D3 emits "o ".
  [16] = { first_glyph = $8F, second_glyph = $80 }
  ; Dialogue token $71 or $D4 emits "ow".
  [17] = { first_glyph = $8F, second_glyph = $97 }
  ; Dialogue token $72 or $D5 emits " s".
  [18] = { first_glyph = $80, second_glyph = $93 }
  ; Dialogue token $73 or $D6 emits ", ".
  [19] = { first_glyph = $C0, second_glyph = $80 }
  ; Dialogue token $74 or $D7 emits "en".
  [20] = { first_glyph = $85, second_glyph = $8E }
  ; Dialogue token $75 or $D8 emits "ea".
  [21] = { first_glyph = $85, second_glyph = $81 }
  ; Dialogue token $76 or $D9 emits "th".
  [22] = { first_glyph = $94, second_glyph = $88 }
  ; Dialogue token $77 or $DA emits "st".
  [23] = { first_glyph = $93, second_glyph = $94 }
  ; Dialogue token $78 or $DB emits " w".
  [24] = { first_glyph = $80, second_glyph = $97 }
  ; Dialogue token $79 or $DC emits " a".
  [25] = { first_glyph = $80, second_glyph = $81 }
  ; Dialogue token $7A or $DD emits "! ".
  [26] = { first_glyph = $C8, second_glyph = $80 }
  ; Dialogue token $7B or $DE emits "ar".
  [27] = { first_glyph = $81, second_glyph = $92 }
  ; Dialogue token $7C or $DF emits "hi".
  [28] = { first_glyph = $88, second_glyph = $89 }
  ; Dialogue token $7D or $E0 emits " I".
  [29] = { first_glyph = $80, second_glyph = $A3 }
  ; Dialogue token $7E or $E1 emits "is".
  [30] = { first_glyph = $89, second_glyph = $93 }
  ; Dialogue token $E2 emits "al".
  [31] = { first_glyph = $81, second_glyph = $8C }
  ; Dialogue token $E3 emits "it".
  [32] = { first_glyph = $89, second_glyph = $94 }
  ; Dialogue token $E4 emits " m".
  [33] = { first_glyph = $80, second_glyph = $8D }
  ; Dialogue token $E5 emits "y ".
  [34] = { first_glyph = $99, second_glyph = $80 }
  ; Dialogue token $E6 emits "at".
  [35] = { first_glyph = $81, second_glyph = $94 }
  ; Dialogue token $E7 emits "ac".
  [36] = { first_glyph = $81, second_glyph = $83 }
  ; Dialogue token $E8 emits "a ".
  [37] = { first_glyph = $81, second_glyph = $80 }
  ; Dialogue token $E9 emits "Th".
  [38] = { first_glyph = $AE, second_glyph = $88 }
  ; Dialogue token $EA emits "me".
  [39] = { first_glyph = $8D, second_glyph = $85 }
  ; Dialogue token $EB emits "om".
  [40] = { first_glyph = $8F, second_glyph = $8D }
  ; Dialogue token $EC emits "ag".
  [41] = { first_glyph = $81, second_glyph = $87 }
  ; Dialogue token $ED emits " c".
  [42] = { first_glyph = $80, second_glyph = $83 }
  ; Dialogue token $EE emits "ed".
  [43] = { first_glyph = $85, second_glyph = $84 }
  ; Dialogue token $EF emits " y".
  [44] = { first_glyph = $80, second_glyph = $99 }
  ; Dialogue token $F0 emits "ve".
  [45] = { first_glyph = $96, second_glyph = $85 }
  ; Dialogue token $F1 emits " b".
  [46] = { first_glyph = $80, second_glyph = $82 }
  ; Dialogue token $F2 emits "le".
  [47] = { first_glyph = $8C, second_glyph = $85 }
  ; Dialogue token $F3 emits "us".
  [48] = { first_glyph = $95, second_glyph = $93 }
  ; Dialogue token $F4 emits " W".
  [49] = { first_glyph = $80, second_glyph = $B1 }
  ; Dialogue token $F5 emits "gh".
  [50] = { first_glyph = $87, second_glyph = $88 }
  ; Dialogue token $F6 emits "li".
  [51] = { first_glyph = $8C, second_glyph = $89 }
  ; Dialogue token $F7 emits "oo".
  [52] = { first_glyph = $8F, second_glyph = $8F }
  ; Dialogue token $F8 emits "se".
  [53] = { first_glyph = $93, second_glyph = $85 }
  ; Dialogue token $F9 emits "ck".
  [54] = { first_glyph = $83, second_glyph = $8B }
  ; Dialogue token $FA emits "of".
  [55] = { first_glyph = $8F, second_glyph = $86 }
  ; Dialogue token $FB emits "es".
  [56] = { first_glyph = $85, second_glyph = $93 }
  ; Dialogue token $FC emits "t'".
  [57] = { first_glyph = $94, second_glyph = $C2 }
  ; Dialogue token $FD emits " d".
  [58] = { first_glyph = $80, second_glyph = $84 }
  ; Dialogue token $FE emits "ay".
  [59] = { first_glyph = $81, second_glyph = $99 }
  ; Dialogue token $FF emits "go".
  [60] = { first_glyph = $87, second_glyph = $8F }
endDataStructs

  includeAsset("../assets/text/menus/c77313-file-menu-primary-text.txt", "som.dialogue.script", layout: "../assets/text/menus/c77313-file-menu-primary-text.layout.json", symbols: { FileMenuPrimaryTextTerminator: "FileMenuPrimaryTextTerminator" })
  includeAsset("../assets/text/menus/c77340-save-file-select-text.txt", "som.dialogue.script", layout: "../assets/text/menus/c77340-save-file-select-text.layout.json", symbols: { SaveFileSelectTextTerminator: "SaveFileSelectTextTerminator" })
  includeAsset("../assets/text/menus/c7734f-save-preview-labels-text.txt", "som.dialogue.script", layout: "../assets/text/menus/c7734f-save-preview-labels-text.layout.json", symbols: { SavePreviewLabelsTextTerminator: "SavePreviewLabelsTextTerminator" })

MenuMode5PrimaryText:
  includeAsset("../assets/text/post-playthrough/c773bc.txt", "som.dialogue.script", layout: "../assets/text/post-playthrough/c773bc.layout.json", symbols: { MenuMode5PrimaryTextTerminator: "MenuMode5PrimaryTextTerminator" })

MenuMode4ActionGridText:
  includeAsset("../assets/text/underground-city/c773df-action-grid-action-labels.txt", "som.dialogue.script", layout: "../assets/text/underground-city/c773df-action-grid-action-labels.layout.json")

MenuMode6PrimaryText:
  includeAsset("../assets/text/post-playthrough/c77400.txt", "som.dialogue.script", layout: "../assets/text/post-playthrough/c77400.layout.json", symbols: { MenuMode6PrimaryTextTerminator: "MenuMode6PrimaryTextTerminator" })

MenuMode9PrimaryText:
  includeAsset("../assets/text/post-playthrough/c7745b.txt", "som.dialogue.script", layout: "../assets/text/post-playthrough/c7745b.layout.json", symbols: { MenuMode9PrimaryTextTerminator: "MenuMode9PrimaryTextTerminator" })

MenuMode8PrimaryText:
  includeAsset("../assets/text/post-playthrough/c77484.txt", "som.dialogue.script", layout: "../assets/text/post-playthrough/c77484.layout.json", symbols: { MenuMode8PrimaryTextTerminator: "MenuMode8PrimaryTextTerminator" })
  includeAsset("../assets/text/menus/c774ad-name-menu-alphabet-text.txt", "som.dialogue.script", layout: "../assets/text/menus/c774ad-name-menu-alphabet-text.layout.json", symbols: { NameMenuAlphabetTextTerminator: "NameMenuAlphabetTextTerminator" })

; Mode 10 shared empty-text / tile-run sentinel. Zero terminates the empty text stream, skips the
; first tile-list section, and zero run count terminates the remaining list. One physical zero
; block serves both readers.
dataStruct MenuEmptyTextAndTileRuns, { empty_text_and_section_count = $00, run_terminator = $00 }

; Name-entry descriptor 3. 30 consecutive tiles beginning at low tile byte $50 are generated at
; menu tilemap byte offset $0302. Each list is terminated by a zero run count.
dataStruct NameMenuTileRunList, {
  first_section_count = $00,
  run_0_count = $1E,
  run_0_first_tile_low = $50,
  run_0_tilemap_byte_offset = $0302,
  terminator = $00
}

; File-menu descriptor 0. 4 consecutive tiles beginning at low tile byte $50 are generated at menu
; tilemap byte offset $014C. 4 consecutive tiles beginning at low tile byte $50 are generated at
; menu tilemap byte offset $02CC. Each list is terminated by a zero run count.
dataStruct FileMenuTileRunList, {
  first_section_count = $00,
  run_0_count = $04,
  run_0_first_tile_low = $50,
  run_0_tilemap_byte_offset = $014C,
  run_1_count = $04,
  run_1_first_tile_low = $50,
  run_1_tilemap_byte_offset = $02CC,
  terminator = $00
}

; Save-file selection descriptor 1. 4 consecutive tiles beginning at low tile byte $50 are
; generated at menu tilemap byte offset $02C2. 4 consecutive tiles beginning at low tile byte $50
; are generated at menu tilemap byte offset $0442. Each list is terminated by a zero run count.
dataStruct SaveFileSelectTileRuns, {
  first_section_count = $00,
  run_0_count = $04,
  run_0_first_tile_low = $50,
  run_0_tilemap_byte_offset = $02C2,
  run_1_count = $04,
  run_1_first_tile_low = $50,
  run_1_tilemap_byte_offset = $0442,
  terminator = $00
}

dataStruct ColorSettingsTileStrips: MenuTileStripScript, {
  pairs = [
    { first_tile = $58, tilemap_offset = $00E2 },
    { first_tile = $60, tilemap_offset = $00E8 },
    { first_tile = $54, tilemap_offset = $0162 },
    { first_tile = $64, tilemap_offset = $0168 },
    { first_tile = $50, tilemap_offset = $01E2 },
    { first_tile = $5C, tilemap_offset = $01E8 }
  ],
  runs = [
    { columns = 4, first_tile = $68, tilemap_offset = $0348 },
    { columns = 4, first_tile = $68, tilemap_offset = $0358 }
  ]
}

dataStruct ControllerSettingsTileStrips: MenuTileStripScript, {
  pairs = [
    { first_tile = $5C, tilemap_offset = $0142 },
    { first_tile = $58, tilemap_offset = $0162 },
    { first_tile = $54, tilemap_offset = $0242 },
    { first_tile = $50, tilemap_offset = $0262 }
  ],
  runs = [
    { columns = 4, first_tile = $60, tilemap_offset = $0354 },
    { columns = 4, first_tile = $60, tilemap_offset = $0364 }
  ]
}

dataStruct ActionGridTileStrips: MenuTileStripScript, {
  pairs = [],
  runs = [
    { columns = 4, first_tile = $50, tilemap_offset = $0382 },
    { columns = 5, first_tile = $60, tilemap_offset = $05D6 },
    { columns = 4, first_tile = $74, tilemap_offset = $0156 },
    { columns = 3, first_tile = $84, tilemap_offset = $03AC }
  ]
}

dataStruct StatusDetailTileStrips: MenuTileStripScript, {
  pairs = [],
  runs = [
    { columns = 6, first_tile = $54, tilemap_offset = $0044 },
    { columns = 6, first_tile = $6C, tilemap_offset = $0054 },
    { columns = 7, first_tile = $84, tilemap_offset = $0066 }
  ]
}

dataStruct WeaponDetailTileStrips: MenuTileStripScript, {
  pairs = [],
  runs = [
    { columns = 6, first_tile = $54, tilemap_offset = $0044 },
    { columns = 6, first_tile = $6C, tilemap_offset = $0054 },
    { columns = 7, first_tile = $84, tilemap_offset = $0066 }
  ]
}

FileMenuWindowLayout:
  emit MenuPlacePattern, { command = MENU_COPY_FILE_RECTANGLE, tilemap_offset = $01CC }
  emit MenuDrawWindow, { command = MENU_DRAW_WINDOW, tilemap_offset = $0002, height = 2, width = 7 }
  emit MenuDrawWindow, { command = (MENU_DRAW_WINDOW | MENU_RECORD_CHOICE), tilemap_offset = $0120, height = 2, width = 5 }
  emit MenuDrawWindow, { command = (MENU_DRAW_WINDOW | MENU_RECORD_CHOICE), tilemap_offset = $02A0, height = 2, width = 6 }
  emit MenuDrawWindow, { command = MENU_DRAW_WINDOW, tilemap_offset = $0400, height = 8, width = 30 }
  emit MenuEndLayout

FileSelectWindowLayout:
  emit MenuPlacePattern, { command = MENU_COPY_FILE_RECTANGLE, tilemap_offset = $0342 }
  emit MenuDrawWindow, { command = MENU_DRAW_WINDOW, tilemap_offset = $0080, height = 2, width = 3 }
  emit MenuDrawWindow, { command = (MENU_DRAW_WINDOW | MENU_RECORD_CHOICE), tilemap_offset = $008E, height = 4, width = 21 }
  emit MenuDrawWindow, { command = (MENU_DRAW_WINDOW | MENU_RECORD_CHOICE), tilemap_offset = $020E, height = 4, width = 21 }
  emit MenuDrawWindow, { command = (MENU_DRAW_WINDOW | MENU_RECORD_CHOICE), tilemap_offset = $038E, height = 4, width = 21 }
  emit MenuDrawWindow, { command = (MENU_DRAW_WINDOW | MENU_RECORD_CHOICE), tilemap_offset = $050E, height = 4, width = 21 }
  emit MenuEndLayout

NameMenuWindowLayout:
  emit MenuDrawWindow, { command = MENU_DRAW_WINDOW, tilemap_offset = $04C0, height = 6, width = 30 }
  emit MenuDrawWindow, { command = (MENU_DRAW_WINDOW | MENU_SKIP_INTERIOR), tilemap_offset = $02C0, height = 2, width = 30 }
  emit MenuDrawWindow, { command = (MENU_DRAW_WINDOW | MENU_SKIP_INTERIOR), tilemap_offset = $0090, height = 2, width = 7 }
  emit MenuEndLayout

ColorSettingsWindowLayout:
  emit MenuPlacePattern, { command = MENU_COPY_PARTY_RECTANGLE, tilemap_offset = $02E8 }
  emit MenuPlacePattern, { command = MENU_COPY_FILE_RECTANGLE, tilemap_offset = $0310 }
  emit MenuPlacePattern, { command = MENU_COPY_HORIZONTAL_RULE, tilemap_offset = $012A }
  emit MenuPlacePattern, { command = MENU_COPY_HORIZONTAL_RULE, tilemap_offset = $01AA }
  emit MenuPlacePattern, { command = MENU_COPY_HORIZONTAL_RULE, tilemap_offset = $022A }
  emit MenuPlaceAttributedRectangle, { tilemap_offset = $00E4, attributes = $0C }
  emit MenuPlaceAttributedRectangle, { tilemap_offset = $0164, attributes = $10 }
  emit MenuPlaceAttributedRectangle, { tilemap_offset = $01E4, attributes = $08 }
  emit MenuDrawWindow, { command = MENU_DRAW_WINDOW, tilemap_offset = $0002, height = 2, width = 7 }
  emit MenuDrawWindow, { command = MENU_DRAW_WINDOW, tilemap_offset = $04C0, height = 6, width = 30 }
  emit MenuEndLayout

ControllerSettingsWindowLayout:
dataStruct MenuSettingsFirstRectangle: MenuPlacePattern, { command = MENU_COPY_SETTINGS_RECTANGLE, tilemap_offset = $006C }
  emit MenuPlacePattern, { command = MENU_COPY_FILE_RECTANGLE, tilemap_offset = $031C }
  emit MenuPlaceAttributedRectangle, { tilemap_offset = $0144, attributes = $10 }
  emit MenuPlaceAttributedRectangle, { tilemap_offset = $0164, attributes = $08 }
  emit MenuPlaceAttributedRectangle, { tilemap_offset = $0244, attributes = $14 }
  emit MenuPlaceAttributedRectangle, { tilemap_offset = $0264, attributes = $0C }
  emit MenuDrawWindow, { command = MENU_DRAW_WINDOW, tilemap_offset = $0000, height = 2, width = 9 }
  emit MenuDrawWindow, { command = (MENU_DRAW_WINDOW | MENU_RECORD_CHOICE), tilemap_offset = $0108, height = 2, width = 7 }
  emit MenuDrawWindow, { command = (MENU_DRAW_WINDOW | MENU_RECORD_CHOICE), tilemap_offset = $0128, height = 2, width = 7 }
  emit MenuDrawWindow, { command = (MENU_DRAW_WINDOW | MENU_RECORD_CHOICE), tilemap_offset = $0208, height = 2, width = 7 }
  emit MenuDrawWindow, { command = (MENU_DRAW_WINDOW | MENU_RECORD_CHOICE), tilemap_offset = $0228, height = 2, width = 7 }
  emit MenuDrawWindow, { command = MENU_DRAW_WINDOW, tilemap_offset = $0440, height = 8, width = 30 }
  emit MenuEndLayout

ActionGridWindowLayout:
  emit MenuDrawWindow, { command = (MENU_DRAW_WINDOW | MENU_SKIP_INTERIOR), tilemap_offset = $0100, height = 20, width = 24 }
  emit MenuPlacePattern, { command = MENU_DRAW_GRID_MARKERS, tilemap_offset = $01CA }
  emit MenuDrawWindow, { command = MENU_DRAW_WINDOW, tilemap_offset = $0000, height = 2, width = 30 }
  emit MenuDrawWindow, { command = (MENU_DRAW_WINDOW | MENU_SKIP_INTERIOR), tilemap_offset = $0136, height = 20, width = 3 }
  emit MenuEndLayout

WeaponDetailWindowLayout:
  emit MenuPlacePattern, { command = MENU_COPY_WEAPON_RECTANGLE, tilemap_offset = $0074 }
  emit MenuDrawWindow, { command = MENU_DRAW_WINDOW, tilemap_offset = $04C0, height = 6, width = 30 }
  emit MenuDrawWindow, { command = (MENU_DRAW_WINDOW | MENU_RECORD_CHOICE), tilemap_offset = $00C0, height = 2, width = 14 }
  emit MenuDrawWindow, { command = (MENU_DRAW_WINDOW | MENU_RECORD_CHOICE), tilemap_offset = $00E0, height = 2, width = 14 }
  emit MenuDrawWindow, { command = (MENU_DRAW_WINDOW | MENU_RECORD_CHOICE), tilemap_offset = $01C0, height = 2, width = 14 }
  emit MenuDrawWindow, { command = (MENU_DRAW_WINDOW | MENU_RECORD_CHOICE), tilemap_offset = $01E0, height = 2, width = 14 }
  emit MenuDrawWindow, { command = (MENU_DRAW_WINDOW | MENU_RECORD_CHOICE), tilemap_offset = $02C0, height = 2, width = 14 }
  emit MenuDrawWindow, { command = (MENU_DRAW_WINDOW | MENU_RECORD_CHOICE), tilemap_offset = $02E0, height = 2, width = 14 }
  emit MenuDrawWindow, { command = (MENU_DRAW_WINDOW | MENU_RECORD_CHOICE), tilemap_offset = $03C0, height = 2, width = 14 }
  emit MenuDrawWindow, { command = (MENU_DRAW_WINDOW | MENU_RECORD_CHOICE), tilemap_offset = $03E0, height = 2, width = 14 }
  emit MenuEndLayout

StatusDetailWindowLayout:
  emit MenuPlacePattern, { command = MENU_COPY_STATUS_RECTANGLE, tilemap_offset = $0074 }
  emit MenuDrawWindow, { command = MENU_DRAW_WINDOW, tilemap_offset = $04C0, height = 6, width = 30 }
  emit MenuDrawWindow, { command = (MENU_DRAW_WINDOW | MENU_RECORD_CHOICE), tilemap_offset = $00C0, height = 2, width = 14 }
  emit MenuDrawWindow, { command = (MENU_DRAW_WINDOW | MENU_RECORD_CHOICE), tilemap_offset = $00E0, height = 2, width = 14 }
  emit MenuDrawWindow, { command = (MENU_DRAW_WINDOW | MENU_RECORD_CHOICE), tilemap_offset = $01C0, height = 2, width = 14 }
  emit MenuDrawWindow, { command = (MENU_DRAW_WINDOW | MENU_RECORD_CHOICE), tilemap_offset = $01E0, height = 2, width = 14 }
  emit MenuDrawWindow, { command = (MENU_DRAW_WINDOW | MENU_RECORD_CHOICE), tilemap_offset = $02C0, height = 2, width = 14 }
  emit MenuDrawWindow, { command = (MENU_DRAW_WINDOW | MENU_RECORD_CHOICE), tilemap_offset = $02E0, height = 2, width = 14 }
  emit MenuDrawWindow, { command = (MENU_DRAW_WINDOW | MENU_RECORD_CHOICE), tilemap_offset = $03C0, height = 2, width = 14 }
  emit MenuDrawWindow, { command = (MENU_DRAW_WINDOW | MENU_RECORD_CHOICE), tilemap_offset = $03E0, height = 2, width = 14 }
  emit MenuEndLayout

StatusMenuWindowLayout:
  emit MenuDrawWindow, { command = (MENU_DRAW_WINDOW | MENU_SKIP_INTERIOR), tilemap_offset = $0060, height = 22, width = 14 }
  emit MenuDrawWindow, { command = MENU_DRAW_WINDOW, tilemap_offset = $0040, height = 12, width = 14 }
  emit MenuDrawWindow, { command = MENU_DRAW_WINDOW, tilemap_offset = $03C0, height = 4, width = 14 }
  emit MenuDrawWindow, { command = MENU_DRAW_WINDOW, tilemap_offset = $0540, height = 2, width = 14 }
  emit MenuEndLayout

MenuModeTenWindowLayout:
  emit MenuDrawWindow, { command = MENU_DRAW_WINDOW, tilemap_offset = $006A, height = 4, width = 9 }
  emit MenuDrawWindow, { command = MENU_DRAW_WINDOW, tilemap_offset = $01EA, height = 4, width = 9 }
  emit MenuDrawWindow, { command = MENU_DRAW_WINDOW, tilemap_offset = $036A, height = 2, width = 9 }
  emit MenuDrawWindow, { command = MENU_DRAW_WINDOW, tilemap_offset = $046A, height = 2, width = 9 }
  emit MenuDrawWindow, { command = MENU_DRAW_WINDOW, tilemap_offset = $0540, height = 4, width = 30 }
  emit MenuDrawWindow, { command = (MENU_DRAW_WINDOW | MENU_SKIP_INTERIOR), tilemap_offset = $0040, height = 18, width = 19 }
  emit MenuEndLayout

MenuModeZeroFixedRectangle4x4:
  emit MenuTileRectangle, {
    width = 4, height = 4,
    tiles = [
    $2400, $2402, $6402, $6400,
    $2404, $2406, $6406, $6404,
    $2408, $240A, $640A, $6408,
    $2400, $240C, $640C, $6400
    ]
  }

MenuModeNineStatusRectangle4x2:
  emit MenuTileRectangle, {
    width = 4, height = 2,
    tiles = [
    $200E, $2010, $600E, $2050,
    $2012, $2014, $6012, $2052
    ]
  }

MenuModeEightStatusRectangle4x2:
  emit MenuTileRectangle, {
    width = 4, height = 2,
    tiles = [
    $200E, $2010, $600E, $2050,
    $2012, $2014, $6012, $2052
    ]
  }

MenuSettingsFixedRectangle3x2:
  emit MenuTileRectangle, {
    width = 3, height = 2,
    tiles = [
    $2016, $2018, $201A,
    $601E, $201C, $201E
    ]
  }

MenuPartyDefaultControllerRectangle:
  emit MenuTileRectangle, {
    width = 8, height = 6,
    tiles = [
    $0000, $0000, $0000, $280E, $680E, $2050, $0000, $0000,
    $0000, $0000, $0000, $2812, $6812, $2052, $0000, $0000,
    $2054, $300E, $700E, $0000, $0000, $2C0E, $6C0E, $2058,
    $2056, $3012, $7012, $0000, $0000, $2C12, $6C12, $205A,
    $0000, $0000, $205C, $340E, $740E, $0000, $0000, $0000,
    $0000, $0000, $205E, $3412, $7412, $0000, $0000, $0000
    ]
  }

MenuPartyAlternateControllerRectangle:
  emit MenuTileRectangle, {
    width = 8, height = 6,
    tiles = [
    $0000, $0000, $0000, $340E, $740E, $205C, $0000, $0000,
    $0000, $0000, $0000, $3412, $7412, $205E, $0000, $0000,
    $2058, $2C0E, $6C0E, $0000, $0000, $300E, $700E, $2054,
    $205A, $2C12, $6C12, $0000, $0000, $3012, $7012, $2056,
    $0000, $0000, $2050, $280E, $680E, $0000, $0000, $0000,
    $0000, $0000, $2052, $2812, $6812, $2000, $0000, $0000
    ]
  }

MenuAttributeOverlayRectangle:
  emit MenuTileRectangle, {
    width = 2, height = 2,
    tiles = [
    $200E, $600E,
    $2012, $6012
    ]
  }

MenuHorizontalRuleRectangle:
  emit MenuTileRectangle, {
    width = 9, height = 1,
    tiles = [
    $2030, $2032, $2032, $2032, $2030, $2032, $2032, $2032, $2034
    ]
  }

; Four rows repeated by the menu background initializer. Mode 5 uses pairs of horizontal tiles.
MenuBackdropTilemapPattern:
  dw $0800, $0802, $0804, $0806
  dw $0810, $0812, $0814, $0816
  dw $0808, $080A, $080C, $080E
  dw $0818, $081A, $081C, $081E
  includeAsset("../assets/text/menus/c77805-save-empty-file-text.txt", "som.dialogue.script", layout: "../assets/text/menus/c77805-save-empty-file-text.layout.json")

dataStructs MenuModeDescriptors
  ; New Game or Continue choice.
  [0] = {
    primary_text = (FileMenuPrimaryText & $FFFF),
    window_script = (FileMenuWindowLayout & $FFFF),
    tile_runs = (FileMenuTileRunList & $FFFF)
  }
  ; Save file selection.
  [1] = {
    primary_text = (SaveFileSelectText & $FFFF),
    window_script = (FileSelectWindowLayout & $FFFF),
    tile_runs = (SaveFileSelectTileRuns & $FFFF)
  }
  ; Continue or load file selection using the same resources as Save.
  [2] = {
    primary_text = (SaveFileSelectText & $FFFF),
    window_script = (FileSelectWindowLayout & $FFFF),
    tile_runs = (SaveFileSelectTileRuns & $FFFF)
  }
  ; Character naming alphabet and window.
  [3] = {
    primary_text = (NameMenuAlphabetText & $FFFF),
    window_script = (NameMenuWindowLayout & $FFFF),
    tile_runs = (NameMenuTileRunList & $FFFF)
  }
  ; Action assignment grid.
  [4] = {
    primary_text = (MenuMode4ActionGridText & $FFFF),
    window_script = (ActionGridWindowLayout & $FFFF),
    tile_runs = (ActionGridTileStrips & $FFFF)
  }
  ; Dialogue color settings.
  [5] = {
    primary_text = (MenuMode5PrimaryText & $FFFF),
    window_script = (ColorSettingsWindowLayout & $FFFF),
    tile_runs = (ColorSettingsTileStrips & $FFFF)
  }
  ; Controller settings.
  [6] = {
    primary_text = (MenuMode6PrimaryText & $FFFF),
    window_script = (ControllerSettingsWindowLayout & $FFFF),
    tile_runs = (ControllerSettingsTileStrips & $FFFF)
  }
  ; Window-only descriptor with empty primary text and tile runs.
  [7] = {
    primary_text = (MenuEmptyTextAndTileRuns & $FFFF),
    window_script = (StatusMenuWindowLayout & $FFFF),
    tile_runs = (MenuEmptyTextAndTileRuns & $FFFF)
  }
  ; Status detail page.
  [8] = {
    primary_text = (MenuMode8PrimaryText & $FFFF),
    window_script = (StatusDetailWindowLayout & $FFFF),
    tile_runs = (StatusDetailTileStrips & $FFFF)
  }
  ; Weapon detail page.
  [9] = {
    primary_text = (MenuMode9PrimaryText & $FFFF),
    window_script = (WeaponDetailWindowLayout & $FFFF),
    tile_runs = (WeaponDetailTileStrips & $FFFF)
  }
  ; Save confirmation preview with money, GP, and Mana Power.
  [10] = {
    primary_text = (SavePreviewLabelsText & $FFFF),
    window_script = (MenuModeTenWindowLayout & $FFFF),
    tile_runs = (MenuEmptyTextAndTileRuns & $FFFF)
  }
endDataStructs

MenuHelpTextWeaponSkill:
  includeAsset("../assets/text/post-playthrough/c7784c.txt", "som.dialogue.script", layout: "../assets/text/post-playthrough/c7784c.layout.json", symbols: { MenuHelpTextWeaponSkillTerminator: "MenuHelpTextWeaponSkillTerminator" })

MenuHelpTextMagicSkill:
  includeAsset("../assets/text/post-playthrough/c778d4.txt", "som.dialogue.script", layout: "../assets/text/post-playthrough/c778d4.layout.json", symbols: { MenuHelpTextMagicSkillTerminator: "MenuHelpTextMagicSkillTerminator" })

MenuHelpTextButtonAssignment:
  includeAsset("../assets/text/post-playthrough/c7795f.txt", "som.dialogue.script", layout: "../assets/text/post-playthrough/c7795f.layout.json", symbols: { MenuHelpTextButtonAssignmentTerminator: "MenuHelpTextButtonAssignmentTerminator" })

MenuHelpTextCharacterAttributes:
  includeAsset("../assets/text/post-playthrough/c77a28.txt", "som.dialogue.script", layout: "../assets/text/post-playthrough/c77a28.layout.json", symbols: { MenuHelpTextCharacterAttributesTerminator: "MenuHelpTextCharacterAttributesTerminator" })

MenuStatusTextUnconscious:
  includeAsset("../assets/text/post-playthrough/c77a8e.txt", "som.dialogue.script", layout: "../assets/text/post-playthrough/c77a8e.layout.json", symbols: { MenuStatusTextUnconsciousTerminator: "MenuStatusTextUnconsciousTerminator" })

MenuStatusTextEngulfed:
  includeAsset("../assets/text/post-playthrough/c77a9a.txt", "som.dialogue.script", layout: "../assets/text/post-playthrough/c77a9a.layout.json", symbols: { MenuStatusTextEngulfedTerminator: "MenuStatusTextEngulfedTerminator" })

MenuStatusTextPoisoned:
  includeAsset("../assets/text/post-playthrough/c77aa3.txt", "som.dialogue.script", layout: "../assets/text/post-playthrough/c77aa3.layout.json", symbols: { MenuStatusTextPoisonedTerminator: "MenuStatusTextPoisonedTerminator" })

MenuStatusTextMoogled:
  includeAsset("../assets/text/post-playthrough/c77aac.txt", "som.dialogue.script", layout: "../assets/text/post-playthrough/c77aac.layout.json", symbols: { MenuStatusTextMoogledTerminator: "MenuStatusTextMoogledTerminator" })

MenuStatusTextTransformed:
  includeAsset("../assets/text/post-playthrough/c77ab5.txt", "som.dialogue.script", layout: "../assets/text/post-playthrough/c77ab5.layout.json", symbols: { MenuStatusTextTransformedTerminator: "MenuStatusTextTransformedTerminator" })

MenuStatusTextBarrelled:
  includeAsset("../assets/text/post-playthrough/c77ac1.txt", "som.dialogue.script", layout: "../assets/text/post-playthrough/c77ac1.layout.json", symbols: { MenuStatusTextBarrelledTerminator: "MenuStatusTextBarrelledTerminator" })

MenuStatusTextShrunk:
  includeAsset("../assets/text/post-playthrough/c77acb.txt", "som.dialogue.script", layout: "../assets/text/post-playthrough/c77acb.layout.json", symbols: { MenuStatusTextShrunkTerminator: "MenuStatusTextShrunkTerminator" })

MenuStatusTextBallooned:
  includeAsset("../assets/text/post-playthrough/c77ad2.txt", "som.dialogue.script", layout: "../assets/text/post-playthrough/c77ad2.layout.json", symbols: { MenuStatusTextBalloonedTerminator: "MenuStatusTextBalloonedTerminator" })

MenuStatusTextDizzy:
  includeAsset("../assets/text/post-playthrough/c77adc.txt", "som.dialogue.script", layout: "../assets/text/post-playthrough/c77adc.layout.json", symbols: { MenuStatusTextDizzyTerminator: "MenuStatusTextDizzyTerminator" })

MenuStatusTextPetrified:
  includeAsset("../assets/text/post-playthrough/c77ae2.txt", "som.dialogue.script", layout: "../assets/text/post-playthrough/c77ae2.layout.json", symbols: { MenuStatusTextPetrifiedTerminator: "MenuStatusTextPetrifiedTerminator" })

MenuStatusTextFrozen:
  includeAsset("../assets/text/post-playthrough/c77aec.txt", "som.dialogue.script", layout: "../assets/text/post-playthrough/c77aec.layout.json", symbols: { MenuStatusTextFrozenTerminator: "MenuStatusTextFrozenTerminator" })

MenuStatusTextSleeping:
  includeAsset("../assets/text/post-playthrough/c77af3.txt", "som.dialogue.script", layout: "../assets/text/post-playthrough/c77af3.layout.json", symbols: { MenuStatusTextSleepingTerminator: "MenuStatusTextSleepingTerminator" })

MenuStatusTextTangled:
  includeAsset("../assets/text/post-playthrough/c77afc.txt", "som.dialogue.script", layout: "../assets/text/post-playthrough/c77afc.layout.json", symbols: { MenuStatusTextTangledTerminator: "MenuStatusTextTangledTerminator" })

MenuStatusTextSlowed:
  includeAsset("../assets/text/post-playthrough/c77b07.txt", "som.dialogue.script", layout: "../assets/text/post-playthrough/c77b07.layout.json", symbols: { MenuStatusTextSlowedTerminator: "MenuStatusTextSlowedTerminator" })

MenuStatusTextDamaged:
  includeAsset("../assets/text/post-playthrough/c77b13.txt", "som.dialogue.script", layout: "../assets/text/post-playthrough/c77b13.layout.json", symbols: { MenuStatusTextDamagedTerminator: "MenuStatusTextDamagedTerminator" })

MenuStatusTextDamagedEmphatic:
  includeAsset("../assets/text/post-playthrough/c77b1b.txt", "som.dialogue.script", layout: "../assets/text/post-playthrough/c77b1b.layout.json", symbols: { MenuStatusTextDamagedEmphaticTerminator: "MenuStatusTextDamagedEmphaticTerminator" })

MenuDetailTextLevel:
  includeAsset("../assets/text/post-playthrough/c77b24.txt", "som.dialogue.script", layout: "../assets/text/post-playthrough/c77b24.layout.json")

MenuDetailTextHp:
  includeAsset("../assets/text/post-playthrough/c77b2d.txt", "som.dialogue.script", layout: "../assets/text/post-playthrough/c77b2d.layout.json")

MenuDetailTextMp:
  includeAsset("../assets/text/post-playthrough/c77b33.txt", "som.dialogue.script", layout: "../assets/text/post-playthrough/c77b33.layout.json")

MenuDetailTextExperience:
  includeAsset("../assets/text/post-playthrough/c77b39.txt", "som.dialogue.script", layout: "../assets/text/post-playthrough/c77b39.layout.json")

MenuDetailTextExperienceForNextLevel:
  includeAsset("../assets/text/post-playthrough/c77b41.txt", "som.dialogue.script", layout: "../assets/text/post-playthrough/c77b41.layout.json")

MenuDetailTextManaPower:
  includeAsset("../assets/text/post-playthrough/c77b53.txt", "som.dialogue.script", layout: "../assets/text/post-playthrough/c77b53.layout.json")

MenuDetailTextMoney:
  includeAsset("../assets/text/post-playthrough/c77b61.txt", "som.dialogue.script", layout: "../assets/text/post-playthrough/c77b61.layout.json")

MenuCurrencySuffix:
  includeAsset("../assets/text/post-playthrough/c77b6a.txt", "som.dialogue.script", layout: "../assets/text/post-playthrough/c77b6a.layout.json", symbols: {MenuCurrencySuffixTerminator: "terminator"})

MenuWeaponGloveFamilyHeader:
  includeAsset("../assets/text/post-playthrough/c77b6d.txt", "som.dialogue.script", layout: "../assets/text/post-playthrough/c77b6d.layout.json", symbols: { MenuWeaponGloveFamilyHeaderTerminator: "MenuWeaponGloveFamilyHeaderTerminator" })

MenuWeaponSwordFamilyHeader:
  includeAsset("../assets/text/post-playthrough/c77b74.txt", "som.dialogue.script", layout: "../assets/text/post-playthrough/c77b74.layout.json", symbols: { MenuWeaponSwordFamilyHeaderTerminator: "MenuWeaponSwordFamilyHeaderTerminator" })

MenuWeaponAxeFamilyHeader:
  includeAsset("../assets/text/post-playthrough/c77b7a.txt", "som.dialogue.script", layout: "../assets/text/post-playthrough/c77b7a.layout.json", symbols: { MenuWeaponAxeFamilyHeaderTerminator: "MenuWeaponAxeFamilyHeaderTerminator" })

MenuWeaponSpearFamilyHeader:
  includeAsset("../assets/text/post-playthrough/c77b7e.txt", "som.dialogue.script", layout: "../assets/text/post-playthrough/c77b7e.layout.json", symbols: { MenuWeaponSpearFamilyHeaderTerminator: "MenuWeaponSpearFamilyHeaderTerminator" })

MenuWeaponWhipFamilyHeader:
  includeAsset("../assets/text/post-playthrough/c77b84.txt", "som.dialogue.script", layout: "../assets/text/post-playthrough/c77b84.layout.json", symbols: { MenuWeaponWhipFamilyHeaderTerminator: "MenuWeaponWhipFamilyHeaderTerminator" })

MenuWeaponBowFamilyHeader:
  includeAsset("../assets/text/post-playthrough/c77b89.txt", "som.dialogue.script", layout: "../assets/text/post-playthrough/c77b89.layout.json", symbols: { MenuWeaponBowFamilyHeaderTerminator: "MenuWeaponBowFamilyHeaderTerminator" })

MenuWeaponBoomerangFamilyHeader:
  includeAsset("../assets/text/post-playthrough/c77b93.txt", "som.dialogue.script", layout: "../assets/text/post-playthrough/c77b93.layout.json", symbols: { MenuWeaponBoomerangFamilyHeaderTerminator: "MenuWeaponBoomerangFamilyHeaderTerminator" })

MenuWeaponJavelinFamilyHeader:
  includeAsset("../assets/text/post-playthrough/c77b9d.txt", "som.dialogue.script", layout: "../assets/text/post-playthrough/c77b9d.layout.json", symbols: { MenuWeaponJavelinFamilyHeaderTerminator: "MenuWeaponJavelinFamilyHeaderTerminator" })

MenuWeaponDetailsOpeningTokens:
  includeAsset("../assets/text/post-playthrough/c77ba5.txt", "som.dialogue.script", layout: "../assets/text/post-playthrough/c77ba5.layout.json", symbols: { MenuWeaponDetailsOpeningTokensTerminator: "MenuWeaponDetailsOpeningTokensTerminator" })

MenuWeaponDetailsLevelFieldTokens:
  includeAsset("../assets/text/post-playthrough/c77baa.txt", "som.dialogue.script", layout: "../assets/text/post-playthrough/c77baa.layout.json", symbols: { MenuWeaponDetailsLevelFieldTokensTerminator: "MenuWeaponDetailsLevelFieldTokensTerminator" })

MenuWeaponDetailsPowerFieldSeparator:
  includeAsset("../assets/text/post-playthrough/c77bb5.txt", "som.dialogue.script", layout: "../assets/text/post-playthrough/c77bb5.layout.json", symbols: { MenuWeaponDetailsPowerFieldSeparatorTerminator: "MenuWeaponDetailsPowerFieldSeparatorTerminator" })

dataStructs MenuWeaponFamilyHeaderPointers: BankPointer count 8 firstindex 0
  [0] = { offset = (MenuWeaponGloveFamilyHeader & $FFFF) }
  [1] = { offset = (MenuWeaponSwordFamilyHeader & $FFFF) }
  [2] = { offset = (MenuWeaponAxeFamilyHeader & $FFFF) }
  [3] = { offset = (MenuWeaponSpearFamilyHeader & $FFFF) }
  [4] = { offset = (MenuWeaponWhipFamilyHeader & $FFFF) }
  [5] = { offset = (MenuWeaponBowFamilyHeader & $FFFF) }
  [6] = { offset = (MenuWeaponBoomerangFamilyHeader & $FFFF) }
  [7] = { offset = (MenuWeaponJavelinFamilyHeader & $FFFF) }
endDataStructs
StoredMenuOffsetClippedHighByte:
  db $7B

; Six complete bank-C7 text offsets follow the high byte of a clipped entry.
dataStructs StoredMenuTextOffsets: BankPointer count 6 firstindex 0
  [0] = { offset = ((MenuWeaponJavelinFamilyHeader + $6) & $FFFF) }
  [1] = { offset = ((MenuWeaponBowFamilyHeader + $1) & $FFFF) }
  [2] = { offset = (MenuWeaponBoomerangFamilyHeader & $FFFF) }
  [3] = { offset = ((MenuWeaponBoomerangFamilyHeader + $6) & $FFFF) }
  [4] = { offset = ((MenuWeaponJavelinFamilyHeader + $6) & $FFFF) }
  [5] = { offset = ((MenuWeaponDetailsLevelFieldTokens + $3) & $FFFF) }
endDataStructs

StoredJapaneseMenuMenSuffix:
  includeAsset("../assets/text/post-playthrough/c77bd4.txt", "som.dialogue.script", layout: "../assets/text/post-playthrough/c77bd4.layout.json", symbols: { StoredJapaneseMenuMenSuffixTerminator: "StoredJapaneseMenuMenSuffixTerminator" })

StoredJapaneseMenuPetrification:
  includeAsset("../assets/text/post-playthrough/c77bd7.txt", "som.dialogue.script", layout: "../assets/text/post-playthrough/c77bd7.layout.json", symbols: { StoredJapaneseMenuPetrificationTerminator: "StoredJapaneseMenuPetrificationTerminator" })

StoredJapaneseMenuSnowman:
  includeAsset("../assets/text/post-playthrough/c77bdb.txt", "som.dialogue.script", layout: "../assets/text/post-playthrough/c77bdb.layout.json", symbols: { StoredJapaneseMenuSnowmanTerminator: "StoredJapaneseMenuSnowmanTerminator" })

StoredJapaneseMenuSleep:
  includeAsset("../assets/text/post-playthrough/c77be1.txt", "som.dialogue.script", layout: "../assets/text/post-playthrough/c77be1.layout.json", symbols: { StoredJapaneseMenuSleepTerminator: "StoredJapaneseMenuSleepTerminator" })

StoredJapaneseMenuEntangled:
  includeAsset("../assets/text/post-playthrough/c77be5.txt", "som.dialogue.script", layout: "../assets/text/post-playthrough/c77be5.layout.json", symbols: { StoredJapaneseMenuEntangledTerminator: "StoredJapaneseMenuEntangledTerminator" })

StoredJapaneseMenuWeight:
  includeAsset("../assets/text/post-playthrough/c77beb.txt", "som.dialogue.script", layout: "../assets/text/post-playthrough/c77beb.layout.json", symbols: { StoredJapaneseMenuWeightTerminator: "StoredJapaneseMenuWeightTerminator" })

StoredJapaneseMenuFaceUp:
  includeAsset("../assets/text/post-playthrough/c77bef.txt", "som.dialogue.script", layout: "../assets/text/post-playthrough/c77bef.layout.json", symbols: { StoredJapaneseMenuFaceUpTerminator: "StoredJapaneseMenuFaceUpTerminator" })

StoredJapaneseMenuBentForward:
  includeAsset("../assets/text/post-playthrough/c77bf4.txt", "som.dialogue.script", layout: "../assets/text/post-playthrough/c77bf4.layout.json", symbols: { StoredJapaneseMenuBentForwardTerminator: "StoredJapaneseMenuBentForwardTerminator" })

StoredJapaneseMenuBentForwardCopy:
  includeAsset("../assets/text/post-playthrough/c77bfa.txt", "som.dialogue.script", layout: "../assets/text/post-playthrough/c77bfa.layout.json", symbols: { StoredJapaneseMenuBentForwardCopyTerminator: "StoredJapaneseMenuBentForwardCopyTerminator" })

; Startup expands the boot program to $7E8000-$7ED6D2. The token plan preserves its original LZ packing.
BootProgramCompressed:
  includeAsset("../boot/boot-program.asm", "som.boot.assembly",
    includes: {
      "../defines.asm": "../defines.asm",
      "boot-scene-symbols.asm": "../boot/boot-scene-symbols.asm",
      "boot-rom-symbols.asm": "../boot/boot-rom-symbols.asm",
      "boot-index-one-white.png": "../boot/boot-index-one-white.png"
    },
    compress: "som.lz", compressOptions: { tokenPlan: "../boot/boot-program.tokens" }, maxSize: $3864)

  db $30

StoredBootProgramRepeatedFinalBackReference:
  db $90, $DF

; This stored variant changes two dictionary distances and preserves the encoded tail length.
StoredBootProgramLzTailVariant:
  db $00, $F3, $FA, $72, $ED, $19, $05, $29, $00, $FC, $EB, $4A, $4A, $A0, $36, $80
  db $30, $90, $DF

StoredBootProgramVariantExitLookahead:
  db $9C

StoredBootProgramCopiedLength4BackReference:
  db $90, $62

StoredBootProgramCopiedLength6BackReference:
  db $B1, $66

StoredBootProgramClippedSingleLiteralHeader:
  db $00

; Startup expands the scene to $7E5000-$7E6BE5. Its source contains story and credit text, bird graphics and task descriptors.
BootSceneCompressed:
  includeAsset("../boot/boot-scene.asm", "som.boot.assembly",
    includes: {
      "../defines.asm": "../defines.asm",
      "boot-program-symbols.asm": "../boot/boot-program-symbols.asm",
      "title-birds.png": "../boot/title-birds.png",
      "title-main-colors.png": "../boot/title-main-colors.png",
      "title-map-tail-colors.png": "../boot/title-map-tail-colors.png",
      "ending-night-colors.png": "../boot/ending-night-colors.png",
      "ending-star-moon-colors.png": "../boot/ending-star-moon-colors.png",
      "ending-tree-colors.png": "../boot/ending-tree-colors.png",
      "ending-text-colors.png": "../boot/ending-text-colors.png",
      "ending-sky-gradient.png": "../boot/ending-sky-gradient.png",
      "ending-tree-poses.png": "../boot/ending-tree-poses.png",
      "ending-moon-tiles.png": "../boot/ending-moon-tiles.png",
      "ending-twinkle-stars.png": "../boot/ending-twinkle-stars.png",
      "ending-shooting-stars.png": "../boot/ending-shooting-stars.png",
      "ending-text-tiles.png": "../boot/ending-text-tiles.png",
      "ending-text-map.tmj": "../boot/ending-text-map.tmj",
      "title-map.tmj": "../boot/title-map.tmj",
      "logo-map.tmj": "../boot/logo-map.tmj"
    },
    compress: "som.lz", compressOptions: { tokenPlan: "../boot/boot-scene.tokens" }, maxSize: $D3D)

BootSceneLzExitLookahead:
  db $00

; The stock USA output ends before the literal payload. The staged decoder reads this byte
; when its exclusive output end is extended by one.
StoredBootSceneTrailingLiteralPayload:
  db $0A

; The PAL boot scene reads this byte as its final lookahead.
StoredPalBootSceneFinalLookahead:
  db $19

; 32 planar tiles append to the boot title at $7E4C00 and supply ending credits at $7E9400. The PNG uses the initial title palette.
TitleAndCreditsGlyphTilesLz:
  includeAsset("../boot/title-credits-glyphs.png", "snes.tile.4bpp",
    palette: "embedded", layout: { tileOrder: "row-major" },
    compress: "som.lz", compressOptions: { tokenPlan: "../boot/title-credits-glyphs.tokens" }, maxSize: $335)

TitleAndCreditsGlyphTilesLzExitLookahead:
  db $FF

AlternateDialogueTilesTrailingFillFF:
  fillWith($FF, $000A)

; Mantis Ant, PIT-F00: Mantis Ant Stand 1 Mouth Closed; observed
dataStruct Frame0000PotosPit: BossOamPose, {
  frame = {
    parts = [
      { x = -16, y = -41, tile_attributes = $1A6E },
      { x = 0, y = -41, tile_attributes = $5A6E },
      { x = -16, y = -25, tile_attributes = $1A8E },
      { x = 0, y = -25, tile_attributes = $5A8E },
      { x = -22, y = -32, tile_attributes = $1A80 },
      { x = 6, y = -32, tile_attributes = $5A80 },
      { x = -22, y = -16, tile_attributes = $1AA0 },
      { x = 6, y = -16, tile_attributes = $5AA0 },
      { x = -40, y = -45, tile_attributes = $3A20 },
      { x = 8, y = -45, tile_attributes = $7A20 },
      { x = -8, y = -55, tile_attributes = $1A60 },
      { x = -8, y = -39, tile_attributes = $1A62 }
    ]
  },
  collision = {
    first_body = { half_extents = $1510, center = { x = 0, y = -27 } },
    target = { half_extents = $0000 },
    second_body = { half_extents = $0000 }
  }
}

; Mantis Ant, PIT-F01: Mantis Ant Stand 2 Mouth Open; observed
dataStruct Frame0001PotosPit: BossOamPose, {
  frame = {
    parts = [
      { x = -16, y = -41, tile_attributes = $1A6E },
      { x = 0, y = -41, tile_attributes = $5A6E },
      { x = 0, y = -25, tile_attributes = $5A8E },
      { x = -16, y = -25, tile_attributes = $1A8E },
      { x = -22, y = -32, tile_attributes = $1A80 },
      { x = 6, y = -32, tile_attributes = $5A80 },
      { x = -22, y = -16, tile_attributes = $1AA0 },
      { x = 6, y = -16, tile_attributes = $5AA0 },
      { x = -40, y = -43, tile_attributes = $3A20 },
      { x = 8, y = -44, tile_attributes = $7A20 },
      { x = -8, y = -55, tile_attributes = $1A60 },
      { x = -8, y = -39, tile_attributes = $1A64 }
    ]
  },
  collision = {
    first_body = { half_extents = $130F, center = { x = 0, y = -26 } },
    target = { half_extents = $0000 },
    second_body = { half_extents = $0000 }
  }
}

; Mantis Ant, PIT-F02: Mantis Ant Look Side (Unused?); static decode
dataStruct Frame0002PotosPit: BossOamPose, {
  frame = {
    parts = [
      { x = -16, y = -41, tile_attributes = $1A6E },
      { x = 0, y = -41, tile_attributes = $5A6E },
      { x = -16, y = -25, tile_attributes = $1A8E },
      { x = 0, y = -25, tile_attributes = $5A8E },
      { x = -22, y = -32, tile_attributes = $1A80 },
      { x = 6, y = -32, tile_attributes = $5A80 },
      { x = -22, y = -16, tile_attributes = $1AA0 },
      { x = 6, y = -16, tile_attributes = $5AA0 },
      { x = -40, y = -45, tile_attributes = $3A20 },
      { x = 8, y = -45, tile_attributes = $7A20 },
      { x = -6, y = -47, tile_attributes = $5A68 },
      { x = -22, y = -47, tile_attributes = $5A6A },
      { x = -6, y = -31, tile_attributes = $5A88 }
    ]
  },
  collision = {
    first_body = { half_extents = $1310, center = { x = 1, y = -25 } },
    target = { half_extents = $0000 },
    second_body = { half_extents = $0000 }
  }
}

; Mantis Ant, PIT-F03: Mantis Ant Stand 3 Head Back; static decode
dataStruct Frame0003PotosPit: BossOamPose, {
  frame = {
    parts = [
      { x = -16, y = -41, tile_attributes = $1A6E },
      { x = 0, y = -41, tile_attributes = $5A6E },
      { x = -16, y = -25, tile_attributes = $1A8E },
      { x = 0, y = -25, tile_attributes = $5A8E },
      { x = -22, y = -32, tile_attributes = $1A80 },
      { x = 6, y = -32, tile_attributes = $5A80 },
      { x = -22, y = -16, tile_attributes = $1AA0 },
      { x = 6, y = -16, tile_attributes = $5AA0 },
      { x = -40, y = -43, tile_attributes = $3A20 },
      { x = 8, y = -44, tile_attributes = $7A20 },
      { x = -8, y = -47, tile_attributes = $1A66 }
    ]
  },
  collision = {
    first_body = { half_extents = $0000 },
    target = { half_extents = $0000 },
    second_body = { half_extents = $130F, center = { x = 0, y = -25 } }
  }
}

; Mantis Ant, PIT-F04: Mantis Ant Stand 4; static decode
dataStruct Frame0004PotosPit: BossOamPose, {
  frame = {
    parts = [
      { x = -16, y = -38, tile_attributes = $1A6E },
      { x = 0, y = -38, tile_attributes = $5A6E },
      { x = -16, y = -22, tile_attributes = $1A8E },
      { x = 0, y = -22, tile_attributes = $5A8E },
      { x = -28, y = -16, tile_attributes = $1A84 },
      { x = 12, y = -16, tile_attributes = $5A84 },
      { x = -20, y = -24, tile_attributes = $1A86 },
      { x = 4, y = -24, tile_attributes = $5A86 },
      { x = -40, y = -41, tile_attributes = $3A20 },
      { x = 8, y = -41, tile_attributes = $7A20 },
      { x = -8, y = -53, tile_attributes = $1A60 },
      { x = -8, y = -37, tile_attributes = $1A62 }
    ]
  },
  collision = {
    first_body = { half_extents = $1110, center = { x = 0, y = -24 } },
    target = { half_extents = $0000 },
    second_body = { half_extents = $0000 }
  }
}

; Mantis Ant, PIT-F05: Mantis Ant Leg Up; static decode
dataStruct Frame0005PotosPit: BossOamPose, {
  frame = {
    parts = [
      { x = -16, y = -39, tile_attributes = $1A6E },
      { x = 0, y = -39, tile_attributes = $5A6E },
      { x = -16, y = -23, tile_attributes = $1A8E },
      { x = 0, y = -23, tile_attributes = $5A8E },
      { x = -22, y = -17, tile_attributes = $1AA2 },
      { x = -22, y = -33, tile_attributes = $1A82 },
      { x = 6, y = -14, tile_attributes = $5AA0 },
      { x = 6, y = -30, tile_attributes = $5A80 },
      { x = -40, y = -42, tile_attributes = $3A20 },
      { x = 8, y = -44, tile_attributes = $7A20 },
      { x = -8, y = -52, tile_attributes = $1A60 },
      { x = -8, y = -36, tile_attributes = $1A62 }
    ]
  },
  collision = {
    first_body = { half_extents = $1110, center = { x = 1, y = -25 } },
    target = { half_extents = $0000 },
    second_body = { half_extents = $0000 }
  }
}

; Mantis Ant, PIT-F06: Mantis Ant Arm Up 1; static decode
dataStruct Frame0006PotosPit: BossOamPose, {
  frame = {
    parts = [
      { x = -16, y = -42, tile_attributes = $1A6E },
      { x = 0, y = -42, tile_attributes = $5A6E },
      { x = -16, y = -26, tile_attributes = $1A8E },
      { x = 0, y = -26, tile_attributes = $5A8E },
      { x = -22, y = -32, tile_attributes = $1A80 },
      { x = 6, y = -32, tile_attributes = $5A80 },
      { x = -22, y = -16, tile_attributes = $1AA0 },
      { x = 6, y = -16, tile_attributes = $5AA0 },
      { x = 8, y = -43, tile_attributes = $7A20 },
      { x = -22, y = -44, tile_attributes = $1A46 },
      { x = -30, y = -48, tile_attributes = $1A44 },
      { x = -14, y = -64, tile_attributes = $1A26 },
      { x = -30, y = -64, tile_attributes = $1A24 },
      { x = -8, y = -40, tile_attributes = $1A62 },
      { x = -8, y = -56, tile_attributes = $1A60 }
    ]
  },
  collision = {
    first_body = { half_extents = $1410, center = { x = 0, y = -28 } },
    target = { half_extents = $0000 },
    second_body = { half_extents = $0F0F, center = { x = -17, y = -52 } }
  }
}

; Mantis Ant, PIT-F07: Mantis Ant Arm Up 2; static decode
dataStruct Frame0007PotosPit: BossOamPose, {
  frame = {
    parts = [
      { x = -16, y = -42, tile_attributes = $1A6E },
      { x = 0, y = -42, tile_attributes = $5A6E },
      { x = -16, y = -26, tile_attributes = $1A8E },
      { x = 0, y = -26, tile_attributes = $5A8E },
      { x = -22, y = -32, tile_attributes = $1A80 },
      { x = 6, y = -32, tile_attributes = $5A80 },
      { x = -22, y = -16, tile_attributes = $1AA0 },
      { x = 6, y = -16, tile_attributes = $5AA0 },
      { x = 8, y = -42, tile_attributes = $7A20 },
      { x = -21, y = -46, tile_attributes = $1A46 },
      { x = -29, y = -50, tile_attributes = $1A44 },
      { x = -13, y = -66, tile_attributes = $1A26 },
      { x = -29, y = -66, tile_attributes = $1A24 },
      { x = -8, y = -40, tile_attributes = $1A62 },
      { x = -8, y = -56, tile_attributes = $1A60 }
    ]
  },
  collision = {
    first_body = { half_extents = $1510, center = { x = 0, y = -27 } },
    target = { half_extents = $0000 },
    second_body = { half_extents = $110F, center = { x = -16, y = -53 } }
  }
}

; Mantis Ant, PIT-F08: Mantis Ant Arm Swipe 1; static decode
dataStruct Frame0008PotosPit: BossOamPose, {
  frame = {
    parts = [
      { x = -16, y = -40, tile_attributes = $1A6E },
      { x = 0, y = -40, tile_attributes = $5A6E },
      { x = 0, y = -24, tile_attributes = $5A8E },
      { x = -16, y = -24, tile_attributes = $1A8E },
      { x = -22, y = -32, tile_attributes = $1A80 },
      { x = 6, y = -32, tile_attributes = $5A80 },
      { x = -22, y = -16, tile_attributes = $1AA0 },
      { x = 6, y = -16, tile_attributes = $5AA0 },
      { x = 6, y = -48, tile_attributes = $7A20 },
      { x = -8, y = -54, tile_attributes = $1A60 },
      { x = -8, y = -38, tile_attributes = $1A62 },
      { x = -48, y = -28, tile_attributes = $1A28 },
      { x = -47, y = -12, tile_attributes = $1A48 },
      { x = -32, y = -28, tile_attributes = $1A2A },
      { x = -24, y = -36, tile_attributes = $1A4A }
    ]
  },
  collision = {
    first_body = { half_extents = $1410, center = { x = 0, y = -28 } },
    target = { half_extents = $2011, center = { x = -33, y = -27 } },
    second_body = { half_extents = $0A09, center = { x = -35, y = -13 } }
  }
}

; Mantis Ant, PIT-F09: Mantis Ant Arm Swipe 2; static decode
dataStruct Frame0009PotosPit: BossOamPose, {
  frame = {
    parts = [
      { x = -16, y = -39, tile_attributes = $1A6E },
      { x = 0, y = -39, tile_attributes = $5A6E },
      { x = -16, y = -23, tile_attributes = $1A8E },
      { x = 0, y = -23, tile_attributes = $5A8E },
      { x = -22, y = -32, tile_attributes = $1A80 },
      { x = 6, y = -32, tile_attributes = $5A80 },
      { x = -22, y = -16, tile_attributes = $1AA0 },
      { x = 6, y = -16, tile_attributes = $5AA0 },
      { x = 14, y = -48, tile_attributes = $5A44 },
      { x = 6, y = -44, tile_attributes = $5A46 },
      { x = 14, y = -64, tile_attributes = $5A24 },
      { x = -2, y = -64, tile_attributes = $5A26 },
      { x = -8, y = -37, tile_attributes = $1A62 },
      { x = -8, y = -53, tile_attributes = $1A60 },
      { x = -19, y = -33, tile_attributes = $1A2E },
      { x = -11, y = -25, tile_attributes = $1A2C },
      { x = -11, y = -9, tile_attributes = $1A4C },
      { x = 5, y = -9, tile_attributes = $1A4E }
    ]
  },
  collision = {
    first_body = { half_extents = $100F, center = { x = 1, y = -25 } },
    target = { half_extents = $1225, center = { x = -8, y = -2 } },
    second_body = { half_extents = $0A0E, center = { x = 6, y = -4 } }
  }
}

; Mantis Ant, PIT-F10: Mantis Ant Arm Up 3; static decode
dataStruct Frame000APotosPit: BossOamPose, {
  frame = {
    parts = [
      { x = -18, y = -39, tile_attributes = $1A6E },
      { x = -2, y = -39, tile_attributes = $5A6E },
      { x = -18, y = -23, tile_attributes = $1A8E },
      { x = -2, y = -23, tile_attributes = $5A8E },
      { x = -25, y = -17, tile_attributes = $1AA2 },
      { x = -25, y = -33, tile_attributes = $1A82 },
      { x = 11, y = -16, tile_attributes = $5A84 },
      { x = 3, y = -24, tile_attributes = $5A86 },
      { x = 6, y = -40, tile_attributes = $7A20 },
      { x = -25, y = -41, tile_attributes = $1A46 },
      { x = -33, y = -45, tile_attributes = $1A44 },
      { x = -17, y = -61, tile_attributes = $1A26 },
      { x = -33, y = -61, tile_attributes = $1A24 },
      { x = -9, y = -37, tile_attributes = $1A62 },
      { x = -9, y = -53, tile_attributes = $1A60 }
    ]
  },
  collision = {
    first_body = { half_extents = $0000 },
    target = { half_extents = $0000 },
    second_body = { half_extents = $0000 }
  }
}

; Mantis Ant, PIT-F11: Mantis Ant Arms Up; static decode
dataStruct Frame000BPotosPit: BossOamPose, {
  frame = {
    parts = [
      { x = -16, y = -41, tile_attributes = $1A6E },
      { x = 0, y = -41, tile_attributes = $5A6E },
      { x = -16, y = -25, tile_attributes = $1A8E },
      { x = 0, y = -25, tile_attributes = $5A8E },
      { x = -23, y = -37, tile_attributes = $1A82 },
      { x = 7, y = -37, tile_attributes = $5A82 },
      { x = -23, y = -21, tile_attributes = $1AA2 },
      { x = 7, y = -21, tile_attributes = $5AA2 },
      { x = -21, y = -45, tile_attributes = $1A46 },
      { x = -29, y = -49, tile_attributes = $1A44 },
      { x = -13, y = -65, tile_attributes = $1A26 },
      { x = -29, y = -65, tile_attributes = $1A24 },
      { x = 13, y = -65, tile_attributes = $5A24 },
      { x = -3, y = -65, tile_attributes = $5A26 },
      { x = 13, y = -49, tile_attributes = $5A44 },
      { x = 5, y = -45, tile_attributes = $5A46 },
      { x = -8, y = -39, tile_attributes = $1A64 },
      { x = -8, y = -55, tile_attributes = $1A60 }
    ]
  },
  collision = {
    first_body = { half_extents = $0E0F, center = { x = 0, y = -29 } },
    target = { half_extents = $0000 },
    second_body = { half_extents = $0000 }
  }
}

; Mantis Ant, PIT-F12: Mantis Ant Guard; static decode
dataStruct Frame000CPotosPit: BossOamPose, {
  frame = {
    parts = [
      { x = -16, y = -39, tile_attributes = $1A6E },
      { x = 0, y = -39, tile_attributes = $5A6E },
      { x = -16, y = -23, tile_attributes = $1A8E },
      { x = 0, y = -23, tile_attributes = $5A8E },
      { x = -28, y = -16, tile_attributes = $1A84 },
      { x = 12, y = -16, tile_attributes = $5A84 },
      { x = -20, y = -24, tile_attributes = $1A86 },
      { x = 4, y = -24, tile_attributes = $5A86 },
      { x = -8, y = -51, tile_attributes = $1A60 },
      { x = -8, y = -35, tile_attributes = $1A62 },
      { x = -15, y = -29, tile_attributes = $5A2A },
      { x = 1, y = -29, tile_attributes = $5A28 },
      { x = 1, y = -13, tile_attributes = $5A48 },
      { x = -23, y = -37, tile_attributes = $5A4A },
      { x = -16, y = -64, tile_attributes = $9A48 },
      { x = -16, y = -48, tile_attributes = $9A28 },
      { x = 0, y = -48, tile_attributes = $9A2A },
      { x = 8, y = -40, tile_attributes = $9A4A }
    ]
  },
  collision = {
    first_body = { half_extents = $0000 },
    target = { half_extents = $0000 },
    second_body = { half_extents = $1617, center = { x = 1, y = -26 } }
  }
}

; Mantis Ant, PIT-F13: Mantis Ant Projectile Down; static decode
dataStruct Frame000DPotosPit: BossOamPose, {
  frame = {
    parts = [
      { x = -16, y = -1, tile_attributes = $1A8A },
      { x = 0, y = -1, tile_attributes = $5A8A }
    ]
  },
  collision = {
    first_body = { half_extents = $0000 },
    target = { half_extents = $1212, center = { x = 0, y = 0 } },
    second_body = { half_extents = $0000 }
  }
}

; Mantis Ant, PIT-F14: Mantis Ant Projectile Side; static decode
dataStruct Frame000EPotosPit: BossOamPose, {
  frame = {
    parts = [
      { x = -16, y = -2, tile_attributes = $1A8C },
      { x = -20, y = -10, tile_attributes = $1A6C }
    ]
  },
  collision = {
    first_body = { half_extents = $0000 },
    target = { half_extents = $1212, center = { x = 0, y = 0 } },
    second_body = { half_extents = $0000 }
  }
}

; Mantis Ant, PIT-F15: Mantis Ant Projectile Up; static decode
dataStruct Frame000FPotosPit: BossOamPose, {
  frame = {
    parts = [
      { x = -16, y = -14, tile_attributes = $9A8A },
      { x = 0, y = -14, tile_attributes = $DA8A }
    ]
  },
  collision = {
    first_body = { half_extents = $0000 },
    target = { half_extents = $1212, center = { x = 0, y = 0 } },
    second_body = { half_extents = $0000 }
  }
}

; Elliott, PIT-F16: Elliott Butt Up 1; static decode
dataStruct Frame0010PotosPit: NormalOamFrame, {
  parts = [
    { x = -13, y = -17, tile_attributes = $0CA4 },
    { x = -7, y = -12, tile_attributes = $0CA6 }
  ]
}

; Elliott, PIT-F17: Elliott Butt Up 2; static decode
dataStruct Frame0011PotosPit: NormalOamFrame, {
  parts = [
    { x = -12, y = -16, tile_attributes = $0CA4 },
    { x = -5, y = -12, tile_attributes = $0CA8 }
  ]
}

; Elliott, PIT-F18: Elliott Point Up 1; observed
dataStruct Frame0012PotosPit: NormalOamFrame, {
  parts = [
    { x = -12, y = -12, tile_attributes = $0CAE },
    { x = -2, y = -11, tile_attributes = $0C88 },
    { x = -13, y = -25, tile_attributes = $0CAA }
  ]
}

; Elliott, PIT-F19: Elliott Point Up 2; observed
dataStruct Frame0013PotosPit: NormalOamFrame, {
  parts = [
    { x = -12, y = -13, tile_attributes = $0CAE },
    { x = -1, y = -12, tile_attributes = $0C88 },
    { x = -12, y = -26, tile_attributes = $0CAC }
  ]
}

; Jabberwocky body frame.
JabberwockyFrameC7C8DAParts = pc()+2

dataStruct JabberwockyFrameC7C8DA: NormalOamFrame, {
  parts = [
    ; Jabberwocky body frame.
    { x = -16, y = -40, tile_attributes = $1A2C },
    ; Jabberwocky body frame part. Stored tile $02E at local (0, -40), palette field 5, size flag
    ; clear.
    { x = 0, y = -40, tile_attributes = $1A2E },
    ; Jabberwocky body frame part. Stored tile $04C at local (-16, -24), palette field 5, size flag
    ; clear.
    { x = -16, y = -24, tile_attributes = $0A4C },
    ; Jabberwocky body frame part. Stored tile $04E at local (0, -24), palette field 5, size flag
    ; clear.
    { x = 0, y = -24, tile_attributes = $0A4E },
    ; Jabberwocky body frame part. Stored tile $06C at local (-20, -22), palette field 5, size flag
    ; clear, horizontal flip.
    { x = -20, y = -22, tile_attributes = $4A6C },
    ; Jabberwocky body frame part. Stored tile $06C at local (4, -22), palette field 5, size flag
    ; clear.
    { x = 4, y = -22, tile_attributes = $0A6C },
    ; Jabberwocky body frame part. Stored tile $0A2 at local (12, -8), palette field 5, size flag
    ; clear.
    { x = 12, y = -8, tile_attributes = $0AA2 },
    ; Jabberwocky body frame part. Stored tile $0A2 at local (-28, -8), palette field 5, size flag
    ; clear, horizontal flip.
    { x = -28, y = -8, tile_attributes = $4AA2 },
    ; Jabberwocky body frame part. Stored tile $08C at local (8, -16), palette field 5, size flag
    ; clear.
    { x = 8, y = -16, tile_attributes = $0A8C },
    ; Jabberwocky body frame part. Stored tile $08C at local (-24, -16), palette field 5, size flag
    ; clear, horizontal flip.
    { x = -24, y = -16, tile_attributes = $4A8C }
  ]
}

; Jabberwocky collision trailer.

dataStruct JabberwockyFrameC7C8DACollisionSlots: BossCollisionSlots, {
  first_body = { half_extents = $1010, center = { x = 0, y = 0 } },
  target = { half_extents = $0000 },
  second_body = { half_extents = $0000 }
}

dataStruct BossSpritePoseC7C90C: BossOamPose, {
  frame = {
    parts = [
      { x = -21, y = -24, tile_attributes = $4A6C },
      { x = -28, y = -12, tile_attributes = $4AA2 },
      { x = -25, y = -19, tile_attributes = $4A8C },
      { x = -16, y = -40, tile_attributes = $1A2C },
      { x = 0, y = -40, tile_attributes = $1A2E },
      { x = -16, y = -24, tile_attributes = $0A4C },
      { x = 0, y = -24, tile_attributes = $0A4E },
      { x = 2, y = -20, tile_attributes = $0A6C },
      { x = 12, y = -4, tile_attributes = $0AA2 },
      { x = 7, y = -13, tile_attributes = $0A8C }
    ]
  },
  collision = {
    first_body = { half_extents = $1010, center = { x = 0, y = 0 } },
    target = { half_extents = $0000 },
    second_body = { half_extents = $0000 }
  }
}

; Jabberwocky body frame.
JabberwockyFrameC7C93EParts = pc()+2

dataStruct JabberwockyFrameC7C93E: NormalOamFrame, {
  parts = [
    ; Jabberwocky body frame.
    { x = -24, y = -26, tile_attributes = $4A6E },
    ; Jabberwocky body frame part. Stored tile $0A2 at local (-32, -12), palette field 5, size flag
    ; clear, horizontal flip.
    { x = -32, y = -12, tile_attributes = $4AA2 },
    ; Jabberwocky body frame part. Stored tile $08E at local (-29, -20), palette field 5, size flag
    ; clear, horizontal flip.
    { x = -29, y = -20, tile_attributes = $4A8E },
    ; Jabberwocky body frame part. Stored tile $02C at local (-16, -36), palette field 5, size flag
    ; clear.
    { x = -16, y = -36, tile_attributes = $1A2C },
    ; Jabberwocky body frame part. Stored tile $02E at local (0, -36), palette field 5, size flag
    ; clear.
    { x = 0, y = -36, tile_attributes = $1A2E },
    ; Jabberwocky body frame part. Stored tile $04C at local (-16, -20), palette field 5, size flag
    ; clear.
    { x = -16, y = -20, tile_attributes = $0A4C },
    ; Jabberwocky body frame part. Stored tile $04E at local (0, -20), palette field 5, size flag
    ; clear.
    { x = 0, y = -20, tile_attributes = $0A4E },
    ; Jabberwocky body frame part. Stored tile $06E at local (6, -18), palette field 5, size flag
    ; clear.
    { x = 6, y = -18, tile_attributes = $0A6E },
    ; Jabberwocky body frame part. Stored tile $0A2 at local (16, -4), palette field 5, size flag
    ; clear.
    { x = 16, y = -4, tile_attributes = $0AA2 },
    ; Jabberwocky body frame part. Stored tile $08E at local (11, -12), palette field 5, size flag
    ; clear.
    { x = 11, y = -12, tile_attributes = $0A8E }
  ]
}

; Jabberwocky collision trailer.

dataStruct JabberwockyFrameC7C93ECollisionSlots: BossCollisionSlots, {
  first_body = { half_extents = $1010, center = { x = 0, y = 0 } },
  target = { half_extents = $0000 },
  second_body = { half_extents = $0000 }
}

; Jabberwocky body frame.
JabberwockyFrameC7C970Parts = pc()+2

dataStruct JabberwockyFrameC7C970: NormalOamFrame, {
  parts = [
    ; Jabberwocky body frame.
    { x = -16, y = -38, tile_attributes = $1A2C },
    ; Jabberwocky body frame part. Stored tile $02E at local (0, -38), palette field 5, size flag
    ; clear.
    { x = 0, y = -38, tile_attributes = $1A2E },
    ; Jabberwocky body frame part. Stored tile $04C at local (-16, -22), palette field 5, size flag
    ; clear.
    { x = -16, y = -22, tile_attributes = $0A4C },
    ; Jabberwocky body frame part. Stored tile $04E at local (0, -22), palette field 5, size flag
    ; clear.
    { x = 0, y = -22, tile_attributes = $0A4E },
    ; Jabberwocky body frame part. Stored tile $06E at local (8, -22), palette field 5, size flag
    ; clear.
    { x = 8, y = -22, tile_attributes = $0A6E },
    ; Jabberwocky body frame part. Stored tile $06E at local (-24, -22), palette field 5, size flag
    ; clear, horizontal flip.
    { x = -24, y = -22, tile_attributes = $4A6E },
    ; Jabberwocky body frame part. Stored tile $0A2 at local (16, -8), palette field 5, size flag
    ; clear.
    { x = 16, y = -8, tile_attributes = $0AA2 },
    ; Jabberwocky body frame part. Stored tile $0A2 at local (-32, -8), palette field 5, size flag
    ; clear, horizontal flip.
    { x = -32, y = -8, tile_attributes = $4AA2 },
    ; Jabberwocky body frame part. Stored tile $08E at local (-28, -16), palette field 5, size flag
    ; clear, horizontal flip.
    { x = -28, y = -16, tile_attributes = $4A8E },
    ; Jabberwocky body frame part. Stored tile $08E at local (12, -16), palette field 5, size flag
    ; clear.
    { x = 12, y = -16, tile_attributes = $0A8E }
  ]
}

; Jabberwocky collision trailer.

dataStruct JabberwockyFrameC7C970CollisionSlots: BossCollisionSlots, {
  first_body = { half_extents = $1010, center = { x = 0, y = 0 } },
  target = { half_extents = $0000 },
  second_body = { half_extents = $0000 }
}

dataStruct StoredBossOamPoseC7C9A2: NormalOamFrame, { parts = [{ x = -16, y = -16, tile_attributes = $3A20 }] }

dataStruct StoredBossOamPoseC7C9A8: NormalOamFrame, { parts = [{ x = -16, y = -16, tile_attributes = $3A24 }] }

dataStruct StoredBossOamPoseC7C9AE: NormalOamFrame, { parts = [{ x = -16, y = -16, tile_attributes = $3A28 }] }

dataStruct StoredBossOamPoseC7C9B4: NormalOamFrame, { parts = [{ x = -16, y = -16, tile_attributes = $3A60 }] }

dataStruct StoredBossOamPoseC7C9BA: NormalOamFrame, { parts = [{ x = -16, y = -16, tile_attributes = $3A64 }] }

dataStruct StoredBossOamPoseC7C9C0: NormalOamFrame, { parts = [{ x = -16, y = -16, tile_attributes = $3A68 }] }

dataStruct StoredBossOamPoseC7C9C6: NormalOamFrame, { parts = [{ x = -8, y = -8, tile_attributes = $1AA0 }] }

dataStruct BossSpritePartsC7C9CC: NormalOamFrame, {
  parts = [
    { x = -8, y = -8, tile_attributes = $1AA0 },
    { x = -6, y = -12, tile_attributes = $1AA0 },
    { x = -6, y = -15, tile_attributes = $1AA0 },
    { x = -8, y = -17, tile_attributes = $1AA0 },
    { x = -13, y = -20, tile_attributes = $1AA0 },
    { x = -29, y = -29, tile_attributes = $7A28 }
  ]
}

dataStruct BossSpritePartsC7C9E6: NormalOamFrame, {
  parts = [
    { x = -8, y = -8, tile_attributes = $1AA0 },
    { x = -10, y = -12, tile_attributes = $1AA0 },
    { x = -8, y = -16, tile_attributes = $1AA0 },
    { x = -1, y = -13, tile_attributes = $1AA0 },
    { x = 3, y = -6, tile_attributes = $1AA0 },
    { x = -2, y = -3, tile_attributes = $3A20 }
  ]
}

dataStruct BossSpritePartsC7CA00: NormalOamFrame, {
  parts = [
    { x = -8, y = -8, tile_attributes = $1AA0 },
    { x = -8, y = -11, tile_attributes = $1AA0 },
    { x = -10, y = -14, tile_attributes = $1AA0 },
    { x = -15, y = -17, tile_attributes = $1AA0 },
    { x = -24, y = -17, tile_attributes = $1AA0 },
    { x = -41, y = -25, tile_attributes = $7A68 }
  ]
}

dataStruct BossSpritePartsC7CA1A: NormalOamFrame, {
  parts = [
    { x = -8, y = -8, tile_attributes = $1AA0 },
    { x = -9, y = -12, tile_attributes = $1AA0 },
    { x = -3, y = -15, tile_attributes = $1AA0 },
    { x = 5, y = -11, tile_attributes = $1AA0 },
    { x = 10, y = -4, tile_attributes = $1AA0 },
    { x = 4, y = 2, tile_attributes = $3A60 }
  ]
}

; Kilroy normal pose: count-bounded OAM parts followed by three native collision slots.
dataStruct KilroyFrameC7CA34: BossOamPose, {
  frame = {
    parts = [
      { x = -16, y = -16, tile_attributes = $0A2C },
      { x = 0, y = -16, tile_attributes = $4A2C },
      { x = -16, y = -32, tile_attributes = $0A46 },
      { x = 0, y = -32, tile_attributes = $4A46 },
      { x = -16, y = -48, tile_attributes = $0A26 },
      { x = 0, y = -48, tile_attributes = $4A26 },
      { x = -24, y = -28, tile_attributes = $0C68 },
      { x = -19, y = -54, tile_attributes = $0AA2 },
      { x = 8, y = -28, tile_attributes = $4C68 },
      { x = -25, y = -48, tile_attributes = $4A82 },
      { x = -29, y = -39, tile_attributes = $0C60 },
      { x = 3, y = -54, tile_attributes = $4AA2 },
      { x = 9, y = -48, tile_attributes = $0A82 },
      { x = 13, y = -39, tile_attributes = $4C60 }
    ]
  },
  collision = {
    first_body = { half_extents = $1010, center = { x = 0, y = -15 } },
    target = { half_extents = $0000 },
    second_body = { half_extents = $0000 }
  }
}

; Kilroy normal pose: count-bounded OAM parts followed by three native collision slots.
dataStruct KilroyFrameC7CA76: BossOamPose, {
  frame = {
    parts = [
      { x = 0, y = -16, tile_attributes = $4A2C },
      { x = -23, y = -29, tile_attributes = $0C68 },
      { x = 3, y = -54, tile_attributes = $4AA2 },
      { x = 9, y = -48, tile_attributes = $0A82 },
      { x = -7, y = -41, tile_attributes = $0AA0 },
      { x = -16, y = -41, tile_attributes = $0A84 },
      { x = -22, y = -39, tile_attributes = $4C62 },
      { x = -16, y = -16, tile_attributes = $0A2C },
      { x = -16, y = -32, tile_attributes = $0A46 },
      { x = 0, y = -32, tile_attributes = $4A46 },
      { x = -16, y = -48, tile_attributes = $0A26 },
      { x = 0, y = -48, tile_attributes = $4A26 },
      { x = 8, y = -28, tile_attributes = $4C68 },
      { x = 13, y = -39, tile_attributes = $4C60 }
    ]
  },
  collision = {
    first_body = { half_extents = $1010, center = { x = 0, y = -16 } },
    target = { half_extents = $0000 },
    second_body = { half_extents = $0000 }
  }
}

; Kilroy normal pose: count-bounded OAM parts followed by three native collision slots.
dataStruct KilroyFrameC7CAB8: BossOamPose, {
  frame = {
    parts = [
      { x = -16, y = -16, tile_attributes = $0A2C },
      { x = 0, y = -16, tile_attributes = $4A2C },
      { x = -16, y = -32, tile_attributes = $0A46 },
      { x = 0, y = -32, tile_attributes = $4A46 },
      { x = -16, y = -48, tile_attributes = $0A26 },
      { x = 0, y = -48, tile_attributes = $4A26 },
      { x = 8, y = -28, tile_attributes = $4C68 },
      { x = 3, y = -54, tile_attributes = $4AA2 },
      { x = 9, y = -48, tile_attributes = $0A82 },
      { x = 13, y = -39, tile_attributes = $4C60 },
      { x = -24, y = -19, tile_attributes = $8C68 },
      { x = -35, y = -8, tile_attributes = $8C62 },
      { x = -43, y = 0, tile_attributes = $4A82 },
      { x = -48, y = 4, tile_attributes = $0AA0 }
    ]
  },
  collision = {
    first_body = { half_extents = $1010, center = { x = 0, y = -15 } },
    target = { half_extents = $0D0D, center = { x = -39, y = 13 } },
    second_body = { half_extents = $0000 }
  }
}

; Kilroy normal pose: count-bounded OAM parts followed by three native collision slots.
dataStruct KilroyFrameC7CAFC: BossOamPose, {
  frame = {
    parts = [
      { x = -16, y = -16, tile_attributes = $0A2C },
      { x = 0, y = -16, tile_attributes = $4A2C },
      { x = -16, y = -32, tile_attributes = $0A46 },
      { x = 0, y = -32, tile_attributes = $4A46 },
      { x = -16, y = -48, tile_attributes = $0A26 },
      { x = 0, y = -48, tile_attributes = $4A26 },
      { x = 8, y = -28, tile_attributes = $4C68 },
      { x = 3, y = -54, tile_attributes = $4AA2 },
      { x = 9, y = -48, tile_attributes = $0A82 },
      { x = 13, y = -39, tile_attributes = $4C60 },
      { x = -24, y = -17, tile_attributes = $8C68 },
      { x = -35, y = -6, tile_attributes = $8C62 },
      { x = -43, y = 2, tile_attributes = $4A82 },
      { x = -48, y = 6, tile_attributes = $0AA6 }
    ]
  },
  collision = {
    first_body = { half_extents = $1010, center = { x = 0, y = -15 } },
    target = { half_extents = $0D0D, center = { x = -38, y = 14 } },
    second_body = { half_extents = $0000 }
  }
}

; Kilroy normal pose: count-bounded OAM parts followed by three native collision slots.
dataStruct KilroyFrameC7CB40: BossOamPose, {
  frame = {
    parts = [
      { x = -16, y = -16, tile_attributes = $0A2C },
      { x = 0, y = -16, tile_attributes = $4A2C },
      { x = -16, y = -32, tile_attributes = $0A46 },
      { x = 0, y = -32, tile_attributes = $4A46 },
      { x = -16, y = -48, tile_attributes = $0A26 },
      { x = 0, y = -48, tile_attributes = $4A26 },
      { x = 8, y = -28, tile_attributes = $4C68 },
      { x = 3, y = -54, tile_attributes = $4AA2 },
      { x = 9, y = -48, tile_attributes = $0A82 },
      { x = 13, y = -39, tile_attributes = $4C60 },
      { x = -24, y = -18, tile_attributes = $8C66 },
      { x = -26, y = -4, tile_attributes = $8C62 },
      { x = -33, y = 3, tile_attributes = $4A82 },
      { x = -35, y = 8, tile_attributes = $0AA4 }
    ]
  },
  collision = {
    first_body = { half_extents = $1010, center = { x = 0, y = -15 } },
    target = { half_extents = $0D0D, center = { x = -27, y = 16 } },
    second_body = { half_extents = $0000 }
  }
}

; Kilroy normal pose: count-bounded OAM parts followed by three native collision slots.
dataStruct KilroyFrameC7CB84: BossOamPose, {
  frame = {
    parts = [
      { x = -16, y = -16, tile_attributes = $0A2C },
      { x = 0, y = -16, tile_attributes = $4A2C },
      { x = -16, y = -32, tile_attributes = $0A46 },
      { x = 0, y = -32, tile_attributes = $4A46 },
      { x = -16, y = -48, tile_attributes = $0A26 },
      { x = 0, y = -48, tile_attributes = $4A26 },
      { x = 8, y = -28, tile_attributes = $4C68 },
      { x = 3, y = -54, tile_attributes = $4AA2 },
      { x = 9, y = -48, tile_attributes = $0A82 },
      { x = 13, y = -39, tile_attributes = $4C60 },
      { x = -12, y = -18, tile_attributes = $CC68 },
      { x = -2, y = -8, tile_attributes = $CC62 },
      { x = 6, y = 0, tile_attributes = $0A82 },
      { x = 16, y = 8, tile_attributes = $0AA4 }
    ]
  },
  collision = {
    first_body = { half_extents = $1010, center = { x = 0, y = -16 } },
    target = { half_extents = $0C18, center = { x = 8, y = 17 } },
    second_body = { half_extents = $0000 }
  }
}

; Kilroy normal pose: count-bounded OAM parts followed by three native collision slots.
dataStruct KilroyFrameC7CBC8: BossOamPose, {
  frame = {
    parts = [
      { x = -16, y = -15, tile_attributes = $0A2C },
      { x = 0, y = -15, tile_attributes = $4A2C },
      { x = -20, y = -54, tile_attributes = $0AA2 },
      { x = -26, y = -48, tile_attributes = $4A82 },
      { x = 4, y = -54, tile_attributes = $4AA2 },
      { x = 10, y = -48, tile_attributes = $0A82 },
      { x = -16, y = -47, tile_attributes = $0A24 },
      { x = 0, y = -47, tile_attributes = $4A24 },
      { x = -16, y = -31, tile_attributes = $0A44 },
      { x = 0, y = -31, tile_attributes = $4A44 },
      { x = -25, y = -26, tile_attributes = $0C68 },
      { x = 9, y = -26, tile_attributes = $4C68 },
      { x = -30, y = -38, tile_attributes = $0C60 },
      { x = 14, y = -38, tile_attributes = $4C60 }
    ]
  },
  collision = {
    first_body = { half_extents = $0000 },
    target = { half_extents = $0000 },
    second_body = { half_extents = $0000 }
  }
}

; Kilroy normal pose: count-bounded OAM parts followed by three native collision slots.
dataStruct KilroyFrameC7CC08: BossOamPose, {
  frame = {
    parts = [
      { x = -16, y = -16, tile_attributes = $0A2C },
      { x = 0, y = -16, tile_attributes = $4A2C },
      { x = -19, y = -54, tile_attributes = $0AA2 },
      { x = -25, y = -48, tile_attributes = $4A82 },
      { x = 3, y = -54, tile_attributes = $4AA2 },
      { x = 9, y = -48, tile_attributes = $0A82 },
      { x = -16, y = -48, tile_attributes = $2A20 },
      { x = -24, y = -28, tile_attributes = $0C68 },
      { x = 8, y = -28, tile_attributes = $4C68 },
      { x = -29, y = -39, tile_attributes = $0C60 },
      { x = 13, y = -39, tile_attributes = $4C60 }
    ]
  },
  collision = {
    first_body = { half_extents = $0000 },
    target = { half_extents = $0000 },
    second_body = { half_extents = $0000 }
  }
}

; Kilroy normal pose: count-bounded OAM parts followed by three native collision slots.
dataStruct KilroyFrameC7CC3C: BossOamPose, {
  frame = {
    parts = [
      { x = -16, y = -15, tile_attributes = $0A2C },
      { x = -16, y = -31, tile_attributes = $0A46 },
      { x = -16, y = -47, tile_attributes = $0A26 },
      { x = 0, y = -47, tile_attributes = $4A26 },
      { x = -24, y = -25, tile_attributes = $0C68 },
      { x = -19, y = -51, tile_attributes = $0AA2 },
      { x = 8, y = -28, tile_attributes = $4C68 },
      { x = -25, y = -45, tile_attributes = $4A82 },
      { x = -29, y = -36, tile_attributes = $0C60 },
      { x = 3, y = -54, tile_attributes = $4AA2 },
      { x = 9, y = -48, tile_attributes = $0A82 },
      { x = 13, y = -39, tile_attributes = $4C60 },
      { x = 0, y = -31, tile_attributes = $4A46 },
      { x = 0, y = -15, tile_attributes = $4A2C }
    ]
  },
  collision = {
    first_body = { half_extents = $1010, center = { x = 0, y = -15 } },
    target = { half_extents = $0000 },
    second_body = { half_extents = $0000 }
  }
}

; Kilroy normal pose: count-bounded OAM parts followed by three native collision slots.
dataStruct KilroyFrameC7CC7E: BossOamPose, {
  frame = {
    parts = [
      { x = -16, y = -13, tile_attributes = $0A2C },
      { x = -16, y = -29, tile_attributes = $0A46 },
      { x = -16, y = -45, tile_attributes = $0A26 },
      { x = 0, y = -45, tile_attributes = $4A26 },
      { x = -24, y = -23, tile_attributes = $0C68 },
      { x = -19, y = -49, tile_attributes = $0AA2 },
      { x = 8, y = -26, tile_attributes = $4C68 },
      { x = -25, y = -43, tile_attributes = $4A82 },
      { x = -29, y = -34, tile_attributes = $0C60 },
      { x = 3, y = -52, tile_attributes = $4AA2 },
      { x = 9, y = -46, tile_attributes = $0A82 },
      { x = 13, y = -37, tile_attributes = $4C60 },
      { x = 0, y = -29, tile_attributes = $4A46 },
      { x = 0, y = -13, tile_attributes = $4A2C }
    ]
  },
  collision = {
    first_body = { half_extents = $1010, center = { x = 0, y = -16 } },
    target = { half_extents = $0000 },
    second_body = { half_extents = $0000 }
  }
}

; Kilroy normal pose: count-bounded OAM parts followed by three native collision slots.
dataStruct KilroyFrameC7CCC0: BossOamPose, {
  frame = {
    parts = [
      { x = -16, y = -14, tile_attributes = $0A2C },
      { x = 0, y = -14, tile_attributes = $4A2C },
      { x = -16, y = -30, tile_attributes = $0A46 },
      { x = 0, y = -30, tile_attributes = $4A46 },
      { x = -16, y = -46, tile_attributes = $0A26 },
      { x = 0, y = -46, tile_attributes = $4A26 },
      { x = -24, y = -26, tile_attributes = $0C6A },
      { x = 8, y = -26, tile_attributes = $4C6A },
      { x = -48, y = -22, tile_attributes = $0A84 },
      { x = 32, y = -22, tile_attributes = $0A84 },
      { x = -58, y = -22, tile_attributes = $0AA0 },
      { x = 42, y = -22, tile_attributes = $0AA0 },
      { x = -36, y = -22, tile_attributes = $0C64 },
      { x = 20, y = -22, tile_attributes = $4C64 }
    ]
  },
  collision = {
    first_body = { half_extents = $1010, center = { x = 0, y = -16 } },
    target = { half_extents = $0B3E, center = { x = 0, y = -14 } },
    second_body = { half_extents = $0000 }
  }
}

; Kilroy normal pose: count-bounded OAM parts followed by three native collision slots.
dataStruct KilroyFrameC7CD04: BossOamPose, {
  frame = {
    parts = [
      { x = -15, y = -15, tile_attributes = $0A2C },
      { x = -15, y = -31, tile_attributes = $0A46 },
      { x = -15, y = -47, tile_attributes = $0A26 },
      { x = -19, y = -17, tile_attributes = $8C68 },
      { x = -27, y = -9, tile_attributes = $8C62 },
      { x = -34, y = -2, tile_attributes = $4A82 },
      { x = -38, y = 2, tile_attributes = $0AA2 },
      { x = 23, y = -47, tile_attributes = $0AA2 },
      { x = 17, y = -41, tile_attributes = $4A82 },
      { x = 5, y = -29, tile_attributes = $4C68 },
      { x = 13, y = -37, tile_attributes = $4C62 },
      { x = 1, y = -15, tile_attributes = $4A2C },
      { x = 1, y = -31, tile_attributes = $4A46 },
      { x = 1, y = -47, tile_attributes = $4A26 }
    ]
  },
  collision = {
    first_body = { half_extents = $1010, center = { x = 0, y = -15 } },
    target = { half_extents = $0D0C, center = { x = -29, y = 8 } },
    second_body = { half_extents = $0000 }
  }
}

; Kilroy normal pose: count-bounded OAM parts followed by three native collision slots.
dataStruct KilroyFrameC7CD48: BossOamPose, {
  frame = {
    parts = [
      { x = -6, y = -58, tile_attributes = $0AA4 },
      { x = -6, y = -49, tile_attributes = $0A80 },
      { x = -6, y = -43, tile_attributes = $0C60 },
      { x = -14, y = -16, tile_attributes = $0A2C },
      { x = -14, y = -32, tile_attributes = $0A4A },
      { x = 2, y = -32, tile_attributes = $0A4C },
      { x = -6, y = -48, tile_attributes = $0A2A },
      { x = 2, y = -16, tile_attributes = $4A2C },
      { x = -22, y = -24, tile_attributes = $4C2E },
      { x = -10, y = -16, tile_attributes = $8C66 },
      { x = -6, y = -6, tile_attributes = $8C60 },
      { x = -6, y = 7, tile_attributes = $0A80 },
      { x = -6, y = 13, tile_attributes = $0AA4 }
    ]
  },
  collision = {
    first_body = { half_extents = $0F10, center = { x = 1, y = -15 } },
    target = { half_extents = $2E0C, center = { x = 2, y = -14 } },
    second_body = { half_extents = $0000 }
  }
}

; Kilroy normal pose: count-bounded OAM parts followed by three native collision slots.
dataStruct KilroyFrameC7CD88: BossOamPose, {
  frame = {
    parts = [
      { x = -37, y = -49, tile_attributes = $4AA2 },
      { x = -31, y = -43, tile_attributes = $0A82 },
      { x = -19, y = -31, tile_attributes = $0C68 },
      { x = -27, y = -39, tile_attributes = $0C62 },
      { x = -15, y = -17, tile_attributes = $0A2C },
      { x = 1, y = -17, tile_attributes = $4A2C },
      { x = -15, y = -33, tile_attributes = $0A48 },
      { x = 1, y = -33, tile_attributes = $4A48 },
      { x = -15, y = -49, tile_attributes = $0A28 },
      { x = 1, y = -49, tile_attributes = $4A28 },
      { x = 5, y = -19, tile_attributes = $CC68 },
      { x = 13, y = -11, tile_attributes = $CC62 },
      { x = 20, y = -4, tile_attributes = $0A82 },
      { x = 24, y = 0, tile_attributes = $4AA2 },
      { x = -11, y = -21, tile_attributes = $0C4E }
    ]
  },
  collision = {
    first_body = { half_extents = $1010, center = { x = 1, y = -15 } },
    target = { half_extents = $0D0C, center = { x = -27, y = -38 } },
    second_body = { half_extents = $0000 }
  }
}

; Kilroy normal pose: count-bounded OAM parts followed by three native collision slots.
dataStruct KilroyFrameC7CDD0: BossOamPose, {
  frame = {
    parts = [
      { x = -24, y = -30, tile_attributes = $0C6A },
      { x = 8, y = -30, tile_attributes = $4C6A },
      { x = -48, y = -26, tile_attributes = $0A84 },
      { x = 32, y = -26, tile_attributes = $0A84 },
      { x = -58, y = -26, tile_attributes = $0AA0 },
      { x = 42, y = -26, tile_attributes = $0AA0 },
      { x = -36, y = -26, tile_attributes = $0C64 },
      { x = 20, y = -26, tile_attributes = $4C64 },
      { x = -16, y = -18, tile_attributes = $0A2C },
      { x = 0, y = -18, tile_attributes = $4A2C },
      { x = -16, y = -34, tile_attributes = $0A48 },
      { x = 0, y = -34, tile_attributes = $4A48 },
      { x = -16, y = -50, tile_attributes = $0A28 },
      { x = 0, y = -50, tile_attributes = $4A28 },
      { x = -8, y = -22, tile_attributes = $0C4E }
    ]
  },
  collision = {
    first_body = { half_extents = $100F, center = { x = 0, y = -16 } },
    target = { half_extents = $0C3D, center = { x = 0, y = -18 } },
    second_body = { half_extents = $0000 }
  }
}

; Kilroy normal pose: count-bounded OAM parts followed by three native collision slots.
dataStruct KilroyFrameC7CE18: BossOamPose, {
  frame = {
    parts = [
      { x = 0, y = -28, tile_attributes = $4C68 },
      { x = 5, y = -39, tile_attributes = $4C60 },
      { x = 1, y = -48, tile_attributes = $0A82 },
      { x = -5, y = -54, tile_attributes = $4AA2 },
      { x = -16, y = -16, tile_attributes = $0A2C },
      { x = 0, y = -16, tile_attributes = $4A2C },
      { x = -16, y = -32, tile_attributes = $0A4A },
      { x = 0, y = -32, tile_attributes = $0A4C },
      { x = -8, y = -48, tile_attributes = $0A2A },
      { x = -24, y = -24, tile_attributes = $4C2E },
      { x = -4, y = -28, tile_attributes = $4C68 },
      { x = -9, y = -54, tile_attributes = $4AA2 },
      { x = -3, y = -48, tile_attributes = $0A82 },
      { x = 1, y = -39, tile_attributes = $4C60 }
    ]
  },
  collision = {
    first_body = { half_extents = $1010, center = { x = 0, y = -15 } },
    target = { half_extents = $0000 },
    second_body = { half_extents = $0000 }
  }
}

; Kilroy normal pose: count-bounded OAM parts followed by three native collision slots.
dataStruct KilroyFrameC7CE5A: BossOamPose, {
  frame = {
    parts = [
      { x = -1, y = -28, tile_attributes = $4C68 },
      { x = 4, y = -39, tile_attributes = $4C60 },
      { x = 0, y = -48, tile_attributes = $0A82 },
      { x = -6, y = -54, tile_attributes = $4AA2 },
      { x = -17, y = -16, tile_attributes = $0A2C },
      { x = -1, y = -16, tile_attributes = $4A2C },
      { x = -17, y = -32, tile_attributes = $0A4A },
      { x = -1, y = -32, tile_attributes = $0A4C },
      { x = -9, y = -48, tile_attributes = $0A2A },
      { x = -25, y = -24, tile_attributes = $4C2E },
      { x = -37, y = -40, tile_attributes = $0AA0 },
      { x = -29, y = -40, tile_attributes = $0A84 },
      { x = -16, y = -27, tile_attributes = $0C66 },
      { x = -19, y = -39, tile_attributes = $0C62 }
    ]
  },
  collision = {
    first_body = { half_extents = $0F10, center = { x = 0, y = -15 } },
    target = { half_extents = $0000 },
    second_body = { half_extents = $0000 }
  }
}

; Kilroy normal pose: count-bounded OAM parts followed by three native collision slots.
dataStruct KilroyFrameC7CE9C: BossOamPose, {
  frame = {
    parts = [
      { x = 0, y = -28, tile_attributes = $4C68 },
      { x = 5, y = -39, tile_attributes = $4C60 },
      { x = 1, y = -48, tile_attributes = $0A82 },
      { x = -5, y = -54, tile_attributes = $4AA2 },
      { x = -16, y = -16, tile_attributes = $0A2C },
      { x = 0, y = -16, tile_attributes = $4A2C },
      { x = -16, y = -32, tile_attributes = $0A4A },
      { x = 0, y = -32, tile_attributes = $0A4C },
      { x = -8, y = -48, tile_attributes = $0A2A },
      { x = -24, y = -24, tile_attributes = $4C2E },
      { x = -3, y = -25, tile_attributes = $4C6A },
      { x = 25, y = -39, tile_attributes = $0AA2 },
      { x = 16, y = -31, tile_attributes = $4A82 },
      { x = 11, y = -27, tile_attributes = $4C62 }
    ]
  },
  collision = {
    first_body = { half_extents = $1010, center = { x = 1, y = -15 } },
    target = { half_extents = $0F11, center = { x = 28, y = -31 } },
    second_body = { half_extents = $0000 }
  }
}

; Kilroy normal pose: count-bounded OAM parts followed by three native collision slots.
dataStruct KilroyFrameC7CEE0: BossOamPose, {
  frame = {
    parts = [
      { x = 1, y = -28, tile_attributes = $4C68 },
      { x = 6, y = -39, tile_attributes = $4C60 },
      { x = 2, y = -48, tile_attributes = $0A82 },
      { x = -4, y = -54, tile_attributes = $4AA2 },
      { x = -15, y = -16, tile_attributes = $0A2C },
      { x = 1, y = -16, tile_attributes = $4A2C },
      { x = -15, y = -32, tile_attributes = $0A4A },
      { x = 1, y = -32, tile_attributes = $0A4C },
      { x = -7, y = -48, tile_attributes = $0A2A },
      { x = -23, y = -24, tile_attributes = $4C2E },
      { x = 33, y = -3, tile_attributes = $0AA0 },
      { x = 20, y = -3, tile_attributes = $0A84 },
      { x = -1, y = -16, tile_attributes = $CC68 },
      { x = 10, y = -5, tile_attributes = $CC62 }
    ]
  },
  collision = {
    first_body = { half_extents = $1010, center = { x = 0, y = -16 } },
    target = { half_extents = $160E, center = { x = 41, y = -4 } },
    second_body = { half_extents = $0000 }
  }
}

; Kilroy normal pose: count-bounded OAM parts followed by three native collision slots.
dataStruct KilroyFrameC7CF24: BossOamPose, {
  frame = {
    parts = [
      { x = 1, y = -28, tile_attributes = $4C68 },
      { x = 6, y = -39, tile_attributes = $4C60 },
      { x = 2, y = -48, tile_attributes = $0A82 },
      { x = -4, y = -54, tile_attributes = $4AA2 },
      { x = -15, y = -16, tile_attributes = $0A2C },
      { x = 1, y = -16, tile_attributes = $4A2C },
      { x = -15, y = -32, tile_attributes = $0A4A },
      { x = 1, y = -32, tile_attributes = $0A4C },
      { x = -7, y = -48, tile_attributes = $0A2A },
      { x = -23, y = -24, tile_attributes = $4C2E },
      { x = 20, y = -1, tile_attributes = $0A84 },
      { x = 0, y = -15, tile_attributes = $CC68 },
      { x = 10, y = -4, tile_attributes = $CC62 },
      { x = 33, y = -1, tile_attributes = $0AA6 }
    ]
  },
  collision = {
    first_body = { half_extents = $1010, center = { x = 0, y = -16 } },
    target = { half_extents = $0D0C, center = { x = 41, y = 7 } },
    second_body = { half_extents = $0000 }
  }
}

; Kilroy normal pose: count-bounded OAM parts followed by three native collision slots.
dataStruct KilroyFrameC7CF68: BossOamPose, {
  frame = {
    parts = [
      { x = 1, y = -26, tile_attributes = $4C68 },
      { x = 5, y = -37, tile_attributes = $4C60 },
      { x = 1, y = -46, tile_attributes = $0A82 },
      { x = -5, y = -52, tile_attributes = $4AA2 },
      { x = -16, y = -15, tile_attributes = $0A2C },
      { x = 0, y = -15, tile_attributes = $4A2C },
      { x = -16, y = -31, tile_attributes = $0A4A },
      { x = 0, y = -31, tile_attributes = $0A4C },
      { x = -8, y = -47, tile_attributes = $0A2A },
      { x = -24, y = -23, tile_attributes = $4C2E },
      { x = -5, y = -26, tile_attributes = $4C68 },
      { x = -11, y = -52, tile_attributes = $4AA2 },
      { x = -6, y = -46, tile_attributes = $0A82 },
      { x = -1, y = -37, tile_attributes = $4C60 }
    ]
  },
  collision = {
    first_body = { half_extents = $1110, center = { x = 0, y = -16 } },
    target = { half_extents = $0000 },
    second_body = { half_extents = $0000 }
  }
}

; Kilroy normal pose: count-bounded OAM parts followed by three native collision slots.
dataStruct KilroyFrameC7CFAA: BossOamPose, {
  frame = {
    parts = [
      { x = 1, y = -24, tile_attributes = $4C68 },
      { x = 5, y = -35, tile_attributes = $4C60 },
      { x = 1, y = -44, tile_attributes = $0A82 },
      { x = -5, y = -50, tile_attributes = $4AA2 },
      { x = -16, y = -13, tile_attributes = $0A2C },
      { x = 0, y = -13, tile_attributes = $4A2C },
      { x = -16, y = -29, tile_attributes = $0A4A },
      { x = 0, y = -29, tile_attributes = $0A4C },
      { x = -8, y = -45, tile_attributes = $0A2A },
      { x = -24, y = -21, tile_attributes = $4C2E },
      { x = -5, y = -24, tile_attributes = $4C68 },
      { x = -11, y = -50, tile_attributes = $4AA2 },
      { x = -6, y = -44, tile_attributes = $0A82 },
      { x = -1, y = -35, tile_attributes = $4C60 }
    ]
  },
  collision = {
    first_body = { half_extents = $1010, center = { x = 0, y = -16 } },
    target = { half_extents = $0000 },
    second_body = { half_extents = $0000 }
  }
}

; Kilroy normal pose: count-bounded OAM parts followed by three native collision slots.
; The menu-exit debug path jumps to the fifth part's tile/attribute word.
KilroyMenuDebugJumpTarget = pc()+20

dataStruct KilroyFrameC7CFEC: BossOamPose, {
  frame = {
    parts = [
      { x = -24, y = -28, tile_attributes = $0C68 },
      { x = 8, y = -28, tile_attributes = $4C68 },
      { x = -16, y = -16, tile_attributes = $0A2C },
      { x = 0, y = -16, tile_attributes = $4A2C },
      { x = -16, y = -32, tile_attributes = $0A48 },
      { x = 0, y = -32, tile_attributes = $4A48 },
      { x = -16, y = -48, tile_attributes = $0A28 },
      { x = 0, y = -48, tile_attributes = $4A28 },
      { x = -25, y = -44, tile_attributes = $0A84 },
      { x = -18, y = -44, tile_attributes = $0AA0 },
      { x = -29, y = -39, tile_attributes = $0C60 },
      { x = 9, y = -44, tile_attributes = $0A84 },
      { x = 2, y = -44, tile_attributes = $0AA0 },
      { x = 13, y = -39, tile_attributes = $4C60 },
      { x = -8, y = -20, tile_attributes = $0C4E }
    ]
  },
  collision = {
    first_body = { half_extents = $0F0F, center = { x = 0, y = -15 } },
    target = { half_extents = $0000 },
    second_body = { half_extents = $0000 }
  }
}

; Kilroy normal pose: count-bounded OAM parts followed by three native collision slots.

dataStruct KilroyFrameC7D032: BossOamPose, {
  frame = {
    parts = [
      { x = -25, y = -29, tile_attributes = $0C68 },
      { x = -17, y = -16, tile_attributes = $0A2C },
      { x = -1, y = -16, tile_attributes = $4A2C },
      { x = -17, y = -32, tile_attributes = $0A48 },
      { x = -1, y = -32, tile_attributes = $4A48 },
      { x = -17, y = -48, tile_attributes = $0A28 },
      { x = -1, y = -48, tile_attributes = $4A28 },
      { x = -26, y = -44, tile_attributes = $0A84 },
      { x = -20, y = -43, tile_attributes = $0AA0 },
      { x = -30, y = -40, tile_attributes = $0C60 },
      { x = 8, y = -28, tile_attributes = $4C68 },
      { x = 3, y = -38, tile_attributes = $4A82 },
      { x = 6, y = -37, tile_attributes = $0C62 },
      { x = -1, y = -34, tile_attributes = $0AA2 },
      { x = -10, y = -20, tile_attributes = $0C4E }
    ]
  },
  collision = {
    first_body = { half_extents = $1010, center = { x = 0, y = -15 } },
    target = { half_extents = $0000 },
    second_body = { half_extents = $0000 }
  }
}

; Kilroy normal pose: count-bounded OAM parts followed by three native collision slots.
dataStruct KilroyFrameC7D078: BossOamPose, {
  frame = {
    parts = [
      { x = -24, y = -28, tile_attributes = $0C68 },
      { x = -16, y = -16, tile_attributes = $0A2C },
      { x = -16, y = -32, tile_attributes = $0A48 },
      { x = -16, y = -48, tile_attributes = $0A28 },
      { x = -25, y = -44, tile_attributes = $0A84 },
      { x = -18, y = -44, tile_attributes = $0AA0 },
      { x = -29, y = -39, tile_attributes = $0C60 },
      { x = 3, y = -64, tile_attributes = $0A86 },
      { x = 3, y = -54, tile_attributes = $0A80 },
      { x = -1, y = -32, tile_attributes = $0C66 },
      { x = 3, y = -44, tile_attributes = $4C60 },
      { x = 0, y = -16, tile_attributes = $4A2C },
      { x = 0, y = -32, tile_attributes = $4A48 },
      { x = 0, y = -48, tile_attributes = $4A28 },
      { x = -8, y = -20, tile_attributes = $0C4E }
    ]
  },
  collision = {
    first_body = { half_extents = $1010, center = { x = 1, y = -16 } },
    target = { half_extents = $120B, center = { x = 11, y = -49 } },
    second_body = { half_extents = $0000 }
  }
}

; Kilroy normal pose: count-bounded OAM parts followed by three native collision slots.
dataStruct KilroyFrameC7D0C0: BossOamPose, {
  frame = {
    parts = [
      { x = -23, y = -27, tile_attributes = $0C68 },
      { x = -15, y = -16, tile_attributes = $0A2C },
      { x = -15, y = -32, tile_attributes = $0A48 },
      { x = -15, y = -48, tile_attributes = $0A28 },
      { x = -24, y = -43, tile_attributes = $0A84 },
      { x = -16, y = -44, tile_attributes = $0AA0 },
      { x = -28, y = -38, tile_attributes = $0C60 },
      { x = 3, y = -63, tile_attributes = $0A86 },
      { x = 3, y = -51, tile_attributes = $0A80 },
      { x = 0, y = -31, tile_attributes = $0C66 },
      { x = 3, y = -43, tile_attributes = $0C60 },
      { x = 1, y = -16, tile_attributes = $4A2C },
      { x = 1, y = -32, tile_attributes = $4A48 },
      { x = 1, y = -48, tile_attributes = $4A28 },
      { x = -6, y = -20, tile_attributes = $0C4E }
    ]
  },
  collision = {
    first_body = { half_extents = $1010, center = { x = 0, y = -16 } },
    target = { half_extents = $0F0C, center = { x = 12, y = -54 } },
    second_body = { half_extents = $0000 }
  }
}

dataStruct BossSpritePoseC7D108: BossOamPose, {
  frame = {
    parts = [
      { x = -24, y = -28, tile_attributes = $0C68 },
      { x = -16, y = -16, tile_attributes = $0A2C },
      { x = -16, y = -32, tile_attributes = $0A48 },
      { x = -16, y = -48, tile_attributes = $0A28 },
      { x = -25, y = -44, tile_attributes = $0A84 },
      { x = -18, y = -44, tile_attributes = $0AA0 },
      { x = -29, y = -39, tile_attributes = $0C60 },
      { x = 21, y = -56, tile_attributes = $0AA4 },
      { x = 16, y = -49, tile_attributes = $4A82 },
      { x = 0, y = -32, tile_attributes = $0C66 },
      { x = 10, y = -43, tile_attributes = $4C62 },
      { x = 0, y = -16, tile_attributes = $4A2C },
      { x = 0, y = -32, tile_attributes = $4A48 },
      { x = 0, y = -48, tile_attributes = $4A28 },
      { x = -8, y = -20, tile_attributes = $0C4E }
    ]
  },
  collision = {
    first_body = { half_extents = $100F, center = { x = 0, y = -15 } },
    target = { half_extents = $0E0E, center = { x = 30, y = -45 } },
    second_body = { half_extents = $0000 }
  }
}

dataStruct BossSpritePoseC7D150: BossOamPose, {
  frame = {
    parts = [
      { x = -21, y = -56, tile_attributes = $0AA4 },
      { x = -16, y = -49, tile_attributes = $0A82 },
      { x = 1, y = -32, tile_attributes = $0C68 },
      { x = -9, y = -42, tile_attributes = $0C62 },
      { x = 1, y = -16, tile_attributes = $4A2C },
      { x = 1, y = -32, tile_attributes = $4A48 },
      { x = 1, y = -48, tile_attributes = $4A28 },
      { x = -15, y = -48, tile_attributes = $0A28 },
      { x = -23, y = -27, tile_attributes = $0C68 },
      { x = -15, y = -32, tile_attributes = $0A48 },
      { x = -15, y = -16, tile_attributes = $0A2C },
      { x = -24, y = -43, tile_attributes = $0A84 },
      { x = -28, y = -38, tile_attributes = $0C60 },
      { x = -16, y = -45, tile_attributes = $0AA0 },
      { x = -6, y = -20, tile_attributes = $0C4E }
    ]
  },
  collision = {
    first_body = { half_extents = $100F, center = { x = 0, y = -15 } },
    target = { half_extents = $0E14, center = { x = -4, y = -46 } },
    second_body = { half_extents = $0000 }
  }
}

; Kilroy normal pose: count-bounded OAM parts followed by three native collision slots.
dataStruct KilroyFrameC7D198: BossOamPose, {
  frame = {
    parts = [
      { x = -24, y = -26, tile_attributes = $0C68 },
      { x = 7, y = -28, tile_attributes = $4C68 },
      { x = -16, y = -15, tile_attributes = $0A2C },
      { x = 0, y = -15, tile_attributes = $4A2C },
      { x = -16, y = -31, tile_attributes = $0A48 },
      { x = 0, y = -31, tile_attributes = $4A48 },
      { x = -16, y = -47, tile_attributes = $0A28 },
      { x = 0, y = -47, tile_attributes = $4A28 },
      { x = -25, y = -42, tile_attributes = $0A84 },
      { x = -17, y = -41, tile_attributes = $0AA0 },
      { x = -30, y = -37, tile_attributes = $0C60 },
      { x = 8, y = -44, tile_attributes = $0A84 },
      { x = 3, y = -44, tile_attributes = $0AA0 },
      { x = 12, y = -40, tile_attributes = $4C60 },
      { x = -7, y = -19, tile_attributes = $0C4E }
    ]
  },
  collision = {
    first_body = { half_extents = $100F, center = { x = 0, y = -15 } },
    target = { half_extents = $0000 },
    second_body = { half_extents = $0000 }
  }
}

; Kilroy normal pose: count-bounded OAM parts followed by three native collision slots.
dataStruct KilroyFrameC7D1DE: BossOamPose, {
  frame = {
    parts = [
      { x = -24, y = -24, tile_attributes = $0C68 },
      { x = 7, y = -26, tile_attributes = $4C68 },
      { x = -16, y = -13, tile_attributes = $0A2C },
      { x = 0, y = -13, tile_attributes = $4A2C },
      { x = -16, y = -29, tile_attributes = $0A48 },
      { x = 0, y = -29, tile_attributes = $4A48 },
      { x = -16, y = -45, tile_attributes = $0A28 },
      { x = 0, y = -45, tile_attributes = $4A28 },
      { x = -25, y = -40, tile_attributes = $0A84 },
      { x = -17, y = -39, tile_attributes = $0AA0 },
      { x = -30, y = -35, tile_attributes = $0C60 },
      { x = 8, y = -42, tile_attributes = $0A84 },
      { x = 3, y = -42, tile_attributes = $0AA0 },
      { x = 12, y = -38, tile_attributes = $4C60 },
      { x = -7, y = -17, tile_attributes = $0C4E }
    ]
  },
  collision = {
    first_body = { half_extents = $1010, center = { x = 0, y = -15 } },
    target = { half_extents = $0000 },
    second_body = { half_extents = $0000 }
  }
}

dataStruct BossSpritePartsC7D224: NormalOamFrame, {
  parts = [
    { x = -16, y = -16, tile_attributes = $0AAE },
    { x = 0, y = -16, tile_attributes = $4AAE }
  ]
}

dataStruct BossSpritePartsC7D22E: NormalOamFrame, {
  parts = [
    { x = -16, y = -17, tile_attributes = $0AAE },
    { x = 2, y = -14, tile_attributes = $4AAE }
  ]
}

dataStruct BossSpritePartsC7D238: NormalOamFrame, {
  parts = [
    { x = -5, y = -17, tile_attributes = $4A8E },
    { x = -10, y = -15, tile_attributes = $4AAE }
  ]
}

dataStruct BossSpritePartsC7D242: NormalOamFrame, {
  parts = [
    { x = -3, y = -17, tile_attributes = $4A8E },
    { x = -12, y = -15, tile_attributes = $4AAE }
  ]
}

dataStruct BossSpritePartsC7D24C: NormalOamFrame, {
  parts = [
    { x = -7, y = -17, tile_attributes = $4A8E },
    { x = -8, y = -15, tile_attributes = $4AAE }
  ]
}

dataStruct BossSpritePartsC7D256: NormalOamFrame, {
  parts = [
    { x = -16, y = -16, tile_attributes = $0AC0 },
    { x = 0, y = -16, tile_attributes = $4AC0 }
  ]
}

dataStruct BossSpritePartsC7D260: NormalOamFrame, {
  parts = [
    { x = -17, y = -18, tile_attributes = $0AC0 },
    { x = 1, y = -14, tile_attributes = $4AC0 }
  ]
}

dataStruct BossSpritePartsC7D26A: NormalOamFrame, { parts = [{ x = -8, y = -16, tile_attributes = $0C8C }] }

dataStruct BossSpritePartsC7D270: NormalOamFrame, { parts = [{ x = -8, y = -16, tile_attributes = $0CAC }] }

dataStruct BossSpritePartsC7D276: NormalOamFrame, { parts = [{ x = -8, y = -16, tile_attributes = $0C8A }] }

dataStruct BossSpritePartsC7D27C: NormalOamFrame, { parts = [{ x = -8, y = -16, tile_attributes = $0CAA }] }

dataStruct BossSpritePartsC7D282: NormalOamFrame, { parts = [{ x = -8, y = -16, tile_attributes = $0C88 }] }

dataStruct BossSpritePartsC7D288: NormalOamFrame, { parts = [{ x = -8, y = -16, tile_attributes = $0CA8 }] }

dataStruct BossSpritePartsC7D28E: NormalOamFrame, {
  parts = [
    { x = -8, y = -12, tile_attributes = $0C80 },
    { x = -16, y = -28, tile_attributes = $0CA0 },
    { x = 0, y = -28, tile_attributes = $0CA2 }
  ]
}

dataStruct BossSpritePartsC7D29C: NormalOamFrame, {
  parts = [
    { x = -16, y = -28, tile_attributes = $0CA0 },
    { x = 0, y = -28, tile_attributes = $0CA2 },
    { x = -16, y = -12, tile_attributes = $0C82 },
    { x = 0, y = -12, tile_attributes = $0A84 }
  ]
}

dataStruct BossSpritePartsC7D2AE: NormalOamFrame, {
  parts = [
    { x = -16, y = -28, tile_attributes = $0CA4 },
    { x = 0, y = -28, tile_attributes = $0CA6 }
  ]
}

dataStruct BossSpritePoseC7D2B8: BossOamPose, {
  frame = {
    parts = [
      { x = -16, y = -16, tile_attributes = $0B20 },
      { x = 0, y = -16, tile_attributes = $4B20 },
      { x = -16, y = -28, tile_attributes = $0A20 },
      { x = 0, y = -28, tile_attributes = $4A20 },
      { x = -16, y = -44, tile_attributes = $0A00 },
      { x = 0, y = -44, tile_attributes = $4A00 },
      { x = -26, y = -36, tile_attributes = $0AC8 },
      { x = 10, y = -36, tile_attributes = $4AC8 },
      { x = -26, y = -20, tile_attributes = $0AE8 },
      { x = 10, y = -20, tile_attributes = $4AE8 },
      { x = -8, y = -52, tile_attributes = $0B06 }
    ]
  },
  collision = {
    first_body = { half_extents = $1010, center = { x = 0, y = -24 } },
    target = { half_extents = $0000 },
    second_body = { half_extents = $0000 }
  }
}

dataStruct BossSpritePoseC7D2EE: BossOamPose, {
  frame = {
    parts = [
      { x = -16, y = -15, tile_attributes = $0B00 },
      { x = 0, y = -16, tile_attributes = $4B40 },
      { x = -16, y = -43, tile_attributes = $0A00 },
      { x = 0, y = -43, tile_attributes = $4A00 },
      { x = -16, y = -27, tile_attributes = $0A20 },
      { x = 0, y = -27, tile_attributes = $4A20 },
      { x = -26, y = -34, tile_attributes = $0AC8 },
      { x = 10, y = -34, tile_attributes = $4AC8 },
      { x = -26, y = -18, tile_attributes = $0AE8 },
      { x = 10, y = -18, tile_attributes = $4AE8 },
      { x = -8, y = -51, tile_attributes = $0B06 }
    ]
  },
  collision = {
    first_body = { half_extents = $0E10, center = { x = 0, y = -23 } },
    target = { half_extents = $0000 },
    second_body = { half_extents = $0000 }
  }
}

dataStruct BossSpritePoseC7D324: BossOamPose, {
  frame = {
    parts = [
      { x = -16, y = -16, tile_attributes = $0B20 },
      { x = 0, y = -16, tile_attributes = $4B20 },
      { x = -16, y = -45, tile_attributes = $0A00 },
      { x = 0, y = -45, tile_attributes = $4A00 },
      { x = -16, y = -29, tile_attributes = $0A20 },
      { x = 0, y = -29, tile_attributes = $4A20 },
      { x = -27, y = -36, tile_attributes = $0AC8 },
      { x = 11, y = -36, tile_attributes = $4AC8 },
      { x = -27, y = -20, tile_attributes = $0AE8 },
      { x = 11, y = -20, tile_attributes = $4AE8 },
      { x = -8, y = -53, tile_attributes = $0B06 }
    ]
  },
  collision = {
    first_body = { half_extents = $1010, center = { x = 0, y = -24 } },
    target = { half_extents = $0000 },
    second_body = { half_extents = $0000 }
  }
}

dataStruct BossSpritePoseC7D35A: BossOamPose, {
  frame = {
    parts = [
      { x = -16, y = -16, tile_attributes = $0B20 },
      { x = 0, y = -16, tile_attributes = $4B20 },
      { x = -16, y = -38, tile_attributes = $0A02 },
      { x = 0, y = -38, tile_attributes = $4A02 },
      { x = -16, y = -22, tile_attributes = $0A22 },
      { x = 0, y = -22, tile_attributes = $4A22 },
      { x = -25, y = -36, tile_attributes = $0AC8 },
      { x = 9, y = -36, tile_attributes = $4AC8 },
      { x = -25, y = -20, tile_attributes = $0AE8 },
      { x = 9, y = -20, tile_attributes = $4AE8 },
      { x = -8, y = -30, tile_attributes = $0B26 }
    ]
  },
  collision = {
    first_body = { half_extents = $0000 },
    target = { half_extents = $0000 },
    second_body = { half_extents = $0C10, center = { x = 0, y = -19 } }
  }
}

dataStruct BossSpritePoseC7D390: BossOamPose, {
  frame = {
    parts = [
      { x = -16, y = -16, tile_attributes = $0B20 },
      { x = 0, y = -16, tile_attributes = $4B20 },
      { x = -16, y = -36, tile_attributes = $0A02 },
      { x = 0, y = -36, tile_attributes = $4A02 },
      { x = -16, y = -20, tile_attributes = $0A22 },
      { x = 0, y = -20, tile_attributes = $4A22 },
      { x = -25, y = -34, tile_attributes = $0AC8 },
      { x = 9, y = -34, tile_attributes = $4AC8 },
      { x = -25, y = -18, tile_attributes = $0AE8 },
      { x = 9, y = -18, tile_attributes = $4AE8 },
      { x = -8, y = -28, tile_attributes = $0B46 },
      { x = -8, y = -12, tile_attributes = $0B2A },
      { x = -8, y = 4, tile_attributes = $0B4A }
    ]
  },
  collision = {
    first_body = { half_extents = $0000 },
    target = { half_extents = $180D, center = { x = 0, y = 0 } },
    second_body = { half_extents = $1908, center = { x = 0, y = -6 } }
  }
}

dataStruct BossSpritePoseC7D3D0: BossOamPose, {
  frame = {
    parts = [
      { x = -16, y = -16, tile_attributes = $0B20 },
      { x = 0, y = -16, tile_attributes = $4B20 },
      { x = -16, y = -36, tile_attributes = $0A02 },
      { x = 0, y = -36, tile_attributes = $4A02 },
      { x = -16, y = -20, tile_attributes = $0A22 },
      { x = 0, y = -20, tile_attributes = $4A22 },
      { x = -25, y = -34, tile_attributes = $0AC8 },
      { x = 9, y = -34, tile_attributes = $4AC8 },
      { x = -25, y = -18, tile_attributes = $0AE8 },
      { x = 9, y = -18, tile_attributes = $4AE8 },
      { x = -8, y = -28, tile_attributes = $0B46 },
      { x = -8, y = -12, tile_attributes = $0B2A },
      { x = -8, y = 4, tile_attributes = $0B2A },
      { x = -8, y = 20, tile_attributes = $0B4A }
    ]
  },
  collision = {
    first_body = { half_extents = $0000 },
    target = { half_extents = $200D, center = { x = 0, y = 8 } },
    second_body = { half_extents = $2108, center = { x = 0, y = 1 } }
  }
}

dataStruct BossSpritePoseC7D414: BossOamPose, {
  frame = {
    parts = [
      { x = -16, y = -16, tile_attributes = $0B20 },
      { x = 0, y = -16, tile_attributes = $4B20 },
      { x = -16, y = -36, tile_attributes = $0A02 },
      { x = 0, y = -36, tile_attributes = $4A02 },
      { x = -16, y = -20, tile_attributes = $0A22 },
      { x = 0, y = -20, tile_attributes = $4A22 },
      { x = -25, y = -41, tile_attributes = $0AC6 },
      { x = 9, y = -41, tile_attributes = $4AC6 },
      { x = -25, y = -25, tile_attributes = $0AE6 },
      { x = 9, y = -25, tile_attributes = $4AE6 },
      { x = -8, y = -28, tile_attributes = $0B26 }
    ]
  },
  collision = {
    first_body = { half_extents = $0000 },
    target = { half_extents = $0000 },
    second_body = { half_extents = $0C10, center = { x = 0, y = -19 } }
  }
}

dataStruct BossSpritePoseC7D44A: BossOamPose, {
  frame = {
    parts = [
      { x = -16, y = -16, tile_attributes = $0B20 },
      { x = 0, y = -16, tile_attributes = $4B20 },
      { x = -17, y = -38, tile_attributes = $0A02 },
      { x = -1, y = -38, tile_attributes = $4A02 },
      { x = -17, y = -22, tile_attributes = $0A22 },
      { x = -1, y = -22, tile_attributes = $4A22 },
      { x = -23, y = -35, tile_attributes = $0A8C },
      { x = -23, y = -19, tile_attributes = $0AAC },
      { x = -23, y = -3, tile_attributes = $0ACC },
      { x = 7, y = -44, tile_attributes = $4AC6 },
      { x = 7, y = -28, tile_attributes = $4AE6 },
      { x = -9, y = -30, tile_attributes = $0B26 }
    ]
  },
  collision = {
    first_body = { half_extents = $0000 },
    target = { half_extents = $0915, center = { x = 1, y = 0 } },
    second_body = { half_extents = $1506, center = { x = -14, y = -10 } }
  }
}

dataStruct BossSpritePoseC7D486: BossOamPose, {
  frame = {
    parts = [
      { x = -16, y = -16, tile_attributes = $0B20 },
      { x = 0, y = -16, tile_attributes = $4B20 },
      { x = -17, y = -38, tile_attributes = $0A02 },
      { x = -1, y = -38, tile_attributes = $4A02 },
      { x = -17, y = -22, tile_attributes = $0A22 },
      { x = -1, y = -22, tile_attributes = $4A22 },
      { x = -23, y = -35, tile_attributes = $0A8C },
      { x = -23, y = -19, tile_attributes = $0AAC },
      { x = -23, y = -3, tile_attributes = $0ACC },
      { x = 7, y = -44, tile_attributes = $4AC6 },
      { x = 7, y = -28, tile_attributes = $4AE6 },
      { x = -9, y = -30, tile_attributes = $0B26 },
      { x = -24, y = -12, tile_attributes = $0B2C },
      { x = -24, y = 4, tile_attributes = $0B4C }
    ]
  },
  collision = {
    first_body = { half_extents = $0000 },
    target = { half_extents = $0D15, center = { x = 0, y = 5 } },
    second_body = { half_extents = $1506, center = { x = -14, y = -2 } }
  }
}

dataStruct BossSpritePoseC7D4CA: BossOamPose, {
  frame = {
    parts = [
      { x = -16, y = -16, tile_attributes = $0B20 },
      { x = 0, y = -16, tile_attributes = $4B20 },
      { x = -17, y = -38, tile_attributes = $0A02 },
      { x = -1, y = -38, tile_attributes = $4A02 },
      { x = -17, y = -22, tile_attributes = $0A22 },
      { x = -1, y = -22, tile_attributes = $4A22 },
      { x = -23, y = -35, tile_attributes = $0A8C },
      { x = -23, y = -19, tile_attributes = $0AAC },
      { x = -23, y = -3, tile_attributes = $0ACC },
      { x = 7, y = -44, tile_attributes = $4AC6 },
      { x = 7, y = -28, tile_attributes = $4AE6 },
      { x = -9, y = -30, tile_attributes = $0B26 },
      { x = -24, y = -3, tile_attributes = $0B2C },
      { x = -24, y = 13, tile_attributes = $0B4C }
    ]
  },
  collision = {
    first_body = { half_extents = $0C08, center = { x = 0, y = -19 } },
    target = { half_extents = $0F16, center = { x = 1, y = 12 } },
    second_body = { half_extents = $1A06, center = { x = -14, y = 3 } }
  }
}

dataStruct BossSpritePoseC7D510: BossOamPose, {
  frame = {
    parts = [
      { x = -16, y = -14, tile_attributes = $0B00 },
      { x = 0, y = -19, tile_attributes = $4B40 },
      { x = -16, y = -36, tile_attributes = $0A02 },
      { x = 0, y = -36, tile_attributes = $4A02 },
      { x = -16, y = -20, tile_attributes = $0A22 },
      { x = 0, y = -20, tile_attributes = $4A22 },
      { x = 9, y = -32, tile_attributes = $4AC8 },
      { x = 9, y = -16, tile_attributes = $4AE8 },
      { x = -25, y = -41, tile_attributes = $0AC6 },
      { x = -25, y = -25, tile_attributes = $0AE6 },
      { x = -8, y = -28, tile_attributes = $0B26 },
      { x = -28, y = -32, tile_attributes = $0B2C },
      { x = -28, y = -16, tile_attributes = $0B4C }
    ]
  },
  collision = {
    first_body = { half_extents = $0C08, center = { x = 0, y = -19 } },
    target = { half_extents = $0000 },
    second_body = { half_extents = $1005, center = { x = -19, y = -15 } }
  }
}

dataStruct StoredBossOamPoseC7D550: BossOamPose, {
  frame = {
    parts = [
      { x = -16, y = -14, tile_attributes = $0B00 },
      { x = 0, y = -19, tile_attributes = $4B40 },
      { x = -16, y = -36, tile_attributes = $0A02 },
      { x = 0, y = -36, tile_attributes = $4A02 },
      { x = -16, y = -20, tile_attributes = $0A22 },
      { x = 0, y = -20, tile_attributes = $4A22 },
      { x = 9, y = -41, tile_attributes = $4AC6 },
      { x = 9, y = -25, tile_attributes = $4AE6 },
      { x = -21, y = -34, tile_attributes = $0A8C },
      { x = -21, y = -18, tile_attributes = $0AAC },
      { x = -21, y = -2, tile_attributes = $0ACC },
      { x = -8, y = -28, tile_attributes = $0B26 },
      { x = -22, y = -2, tile_attributes = $0B2C },
      { x = -22, y = 14, tile_attributes = $0B4C }
    ]
  },
  collision = {
    first_body = { half_extents = $0000 },
    target = { half_extents = $1015, center = { x = 2, y = 13 } },
    second_body = { half_extents = $1A05, center = { x = -13, y = 3 } }
  }
}

dataStruct BossSpritePoseC7D594: BossOamPose, {
  frame = {
    parts = [
      { x = -16, y = -16, tile_attributes = $0B20 },
      { x = 0, y = -16, tile_attributes = $4B20 },
      { x = -16, y = -36, tile_attributes = $0A02 },
      { x = 0, y = -36, tile_attributes = $4A02 },
      { x = -16, y = -20, tile_attributes = $0A64 },
      { x = 0, y = -20, tile_attributes = $4A64 },
      { x = -24, y = -34, tile_attributes = $0AC8 },
      { x = 8, y = -34, tile_attributes = $4AC8 },
      { x = -24, y = -18, tile_attributes = $0AE8 },
      { x = 8, y = -18, tile_attributes = $4AE8 },
      { x = -8, y = -31, tile_attributes = $8B26 }
    ]
  },
  collision = {
    first_body = { half_extents = $0C10, center = { x = 0, y = -19 } },
    target = { half_extents = $0000 },
    second_body = { half_extents = $0000 }
  }
}

dataStruct BossSpritePoseC7D5CA: BossOamPose, {
  frame = {
    parts = [
      { x = -16, y = -16, tile_attributes = $0B20 },
      { x = 0, y = -16, tile_attributes = $4B20 },
      { x = -16, y = -43, tile_attributes = $0A00 },
      { x = 0, y = -43, tile_attributes = $4A00 },
      { x = -16, y = -27, tile_attributes = $0A20 },
      { x = 0, y = -27, tile_attributes = $4A20 },
      { x = -8, y = -51, tile_attributes = $0B06 },
      { x = -4, y = -47, tile_attributes = $8AA8 },
      { x = -4, y = -31, tile_attributes = $8A88 },
      { x = -20, y = -31, tile_attributes = $8A86 },
      { x = -11, y = -47, tile_attributes = $CAA8 },
      { x = -11, y = -31, tile_attributes = $CA88 },
      { x = 5, y = -31, tile_attributes = $CA86 }
    ]
  },
  collision = {
    first_body = { half_extents = $0408, center = { x = 0, y = -36 } },
    target = { half_extents = $0000 },
    second_body = { half_extents = $0C10, center = { x = 0, y = -19 } }
  }
}

dataStruct BossSpritePoseC7D60A: BossOamPose, {
  frame = {
    parts = [
      { x = -16, y = -16, tile_attributes = $0B24 },
      { x = 0, y = -16, tile_attributes = $4B24 },
      { x = -16, y = -44, tile_attributes = $0A04 },
      { x = 0, y = -44, tile_attributes = $4A04 },
      { x = -16, y = -28, tile_attributes = $0A24 },
      { x = 0, y = -28, tile_attributes = $4A24 },
      { x = -26, y = -44, tile_attributes = $0A8A },
      { x = 10, y = -44, tile_attributes = $4A8A },
      { x = -26, y = -28, tile_attributes = $0AAA },
      { x = 10, y = -28, tile_attributes = $4AAA },
      { x = -8, y = -52, tile_attributes = $0B08 }
    ]
  },
  collision = {
    first_body = { half_extents = $1010, center = { x = 0, y = -24 } },
    target = { half_extents = $0000 },
    second_body = { half_extents = $0000 }
  }
}

dataStruct BossSpritePoseC7D640: BossOamPose, {
  frame = {
    parts = [
      { x = -16, y = -14, tile_attributes = $0B44 },
      { x = 0, y = -18, tile_attributes = $4B04 },
      { x = -16, y = -43, tile_attributes = $0A04 },
      { x = 0, y = -43, tile_attributes = $4A04 },
      { x = -16, y = -27, tile_attributes = $0A24 },
      { x = 0, y = -27, tile_attributes = $4A24 },
      { x = -26, y = -43, tile_attributes = $0A8A },
      { x = 10, y = -42, tile_attributes = $4A8A },
      { x = -26, y = -27, tile_attributes = $0AAA },
      { x = 10, y = -26, tile_attributes = $4AAA },
      { x = -8, y = -51, tile_attributes = $0B08 }
    ]
  },
  collision = {
    first_body = { half_extents = $1010, center = { x = 0, y = -24 } },
    target = { half_extents = $0000 },
    second_body = { half_extents = $0000 }
  }
}

dataStruct BossSpritePoseC7D676: BossOamPose, {
  frame = {
    parts = [
      { x = -16, y = -16, tile_attributes = $0B24 },
      { x = 0, y = -16, tile_attributes = $4B24 },
      { x = -16, y = -29, tile_attributes = $0A26 },
      { x = 0, y = -29, tile_attributes = $4A26 },
      { x = -16, y = -45, tile_attributes = $0A06 },
      { x = 0, y = -45, tile_attributes = $4A06 },
      { x = -26, y = -40, tile_attributes = $0ACA },
      { x = 10, y = -40, tile_attributes = $4ACA },
      { x = -26, y = -24, tile_attributes = $0AEA },
      { x = 10, y = -24, tile_attributes = $4AEA },
      { x = -8, y = -47, tile_attributes = $8B26 }
    ]
  },
  collision = {
    first_body = { half_extents = $0000 },
    target = { half_extents = $0000 },
    second_body = { half_extents = $1010, center = { x = 0, y = -24 } }
  }
}

dataStruct BossSpritePoseC7D6AC: BossOamPose, {
  frame = {
    parts = [
      { x = -16, y = -16, tile_attributes = $0B24 },
      { x = 0, y = -16, tile_attributes = $4B24 },
      { x = -16, y = -30, tile_attributes = $0A24 },
      { x = 0, y = -30, tile_attributes = $4A24 },
      { x = -16, y = -44, tile_attributes = $0A44 },
      { x = 0, y = -44, tile_attributes = $4A44 },
      { x = -26, y = -38, tile_attributes = $0AC2 },
      { x = 10, y = -38, tile_attributes = $4AC2 },
      { x = -26, y = -22, tile_attributes = $0AE2 },
      { x = 10, y = -22, tile_attributes = $4AE2 },
      { x = -8, y = -54, tile_attributes = $0B06 }
    ]
  },
  collision = {
    first_body = { half_extents = $0000 },
    target = { half_extents = $080D, center = { x = 0, y = -47 } },
    second_body = { half_extents = $1410, center = { x = 0, y = -27 } }
  }
}

dataStruct BossSpritePoseC7D6E4: BossOamPose, {
  frame = {
    parts = [
      { x = -16, y = -16, tile_attributes = $0B24 },
      { x = 0, y = -16, tile_attributes = $4B24 },
      { x = -16, y = -30, tile_attributes = $0A24 },
      { x = 0, y = -30, tile_attributes = $4A24 },
      { x = -16, y = -44, tile_attributes = $0A44 },
      { x = 0, y = -44, tile_attributes = $4A44 },
      { x = -25, y = -37, tile_attributes = $0AC2 },
      { x = 9, y = -37, tile_attributes = $4AC2 },
      { x = -25, y = -21, tile_attributes = $0AE2 },
      { x = 9, y = -21, tile_attributes = $4AE2 },
      { x = -8, y = -50, tile_attributes = $8B46 },
      { x = -8, y = -66, tile_attributes = $0B0A }
    ]
  },
  collision = {
    first_body = { half_extents = $1010, center = { x = 0, y = -23 } },
    target = { half_extents = $1010, center = { x = 0, y = -56 } },
    second_body = { half_extents = $0C08, center = { x = 0, y = -52 } }
  }
}

dataStruct BossSpritePoseC7D722: BossOamPose, {
  frame = {
    parts = [
      { x = -16, y = -16, tile_attributes = $0B24 },
      { x = 0, y = -16, tile_attributes = $4B24 },
      { x = -16, y = -30, tile_attributes = $0A24 },
      { x = 0, y = -30, tile_attributes = $4A24 },
      { x = -16, y = -44, tile_attributes = $0A44 },
      { x = 0, y = -44, tile_attributes = $4A44 },
      { x = -25, y = -37, tile_attributes = $0AC2 },
      { x = 9, y = -37, tile_attributes = $4AC2 },
      { x = -25, y = -21, tile_attributes = $0AE2 },
      { x = 9, y = -21, tile_attributes = $4AE2 },
      { x = -8, y = -50, tile_attributes = $8B46 },
      { x = -8, y = -82, tile_attributes = $0B0A },
      { x = -8, y = -66, tile_attributes = $8B2A }
    ]
  },
  collision = {
    first_body = { half_extents = $1010, center = { x = 0, y = -24 } },
    target = { half_extents = $1810, center = { x = 0, y = -64 } },
    second_body = { half_extents = $1308, center = { x = 0, y = -60 } }
  }
}

dataStruct BossSpritePoseC7D764: BossOamPose, {
  frame = {
    parts = [
      { x = -16, y = -16, tile_attributes = $0B24 },
      { x = 0, y = -16, tile_attributes = $4B24 },
      { x = -17, y = -27, tile_attributes = $0A24 },
      { x = -1, y = -27, tile_attributes = $4A24 },
      { x = -17, y = -41, tile_attributes = $0A44 },
      { x = -1, y = -41, tile_attributes = $4A44 },
      { x = -27, y = -40, tile_attributes = $0ACA },
      { x = -27, y = -24, tile_attributes = $0AEA },
      { x = 4, y = -32, tile_attributes = $0ACE },
      { x = 4, y = -48, tile_attributes = $0AAE },
      { x = 4, y = -64, tile_attributes = $0A8E },
      { x = -9, y = -50, tile_attributes = $0B08 }
    ]
  },
  collision = {
    first_body = { half_extents = $0C10, center = { x = 0, y = -19 } },
    target = { half_extents = $0C14, center = { x = -1, y = -48 } },
    second_body = { half_extents = $1005, center = { x = 12, y = -47 } }
  }
}

dataStruct BossSpritePoseC7D7A2: BossOamPose, {
  frame = {
    parts = [
      { x = -16, y = -16, tile_attributes = $0B24 },
      { x = 0, y = -16, tile_attributes = $4B24 },
      { x = -17, y = -28, tile_attributes = $0A24 },
      { x = -1, y = -28, tile_attributes = $4A24 },
      { x = -17, y = -42, tile_attributes = $0A44 },
      { x = -1, y = -42, tile_attributes = $4A44 },
      { x = -27, y = -42, tile_attributes = $0ACA },
      { x = -27, y = -26, tile_attributes = $0AEA },
      { x = 4, y = -65, tile_attributes = $0A8E },
      { x = 4, y = -49, tile_attributes = $0AAE },
      { x = 4, y = -33, tile_attributes = $0ACE },
      { x = 5, y = -63, tile_attributes = $0B0C },
      { x = 5, y = -79, tile_attributes = $CB4C },
      { x = -9, y = -51, tile_attributes = $0B08 }
    ]
  },
  collision = {
    first_body = { half_extents = $1010, center = { x = 0, y = -23 } },
    target = { half_extents = $0F17, center = { x = -4, y = -61 } },
    second_body = { half_extents = $0F05, center = { x = 13, y = -63 } }
  }
}

dataStruct BossSpritePoseC7D7E8: BossOamPose, {
  frame = {
    parts = [
      { x = -16, y = -16, tile_attributes = $0B24 },
      { x = 0, y = -16, tile_attributes = $4B24 },
      { x = -17, y = -29, tile_attributes = $0A24 },
      { x = -1, y = -29, tile_attributes = $4A24 },
      { x = -17, y = -43, tile_attributes = $0A44 },
      { x = -1, y = -43, tile_attributes = $4A44 },
      { x = -27, y = -43, tile_attributes = $0ACA },
      { x = -27, y = -27, tile_attributes = $0AEA },
      { x = 4, y = -66, tile_attributes = $0A8E },
      { x = 4, y = -50, tile_attributes = $0AAE },
      { x = 4, y = -34, tile_attributes = $0ACE },
      { x = 5, y = -72, tile_attributes = $0B0C },
      { x = 5, y = -88, tile_attributes = $CB4C },
      { x = -9, y = -52, tile_attributes = $0B08 }
    ]
  },
  collision = {
    first_body = { half_extents = $100F, center = { x = -1, y = -24 } },
    target = { half_extents = $1016, center = { x = -2, y = -67 } },
    second_body = { half_extents = $0F05, center = { x = 13, y = -71 } }
  }
}

dataStruct BossSpritePoseC7D82E: BossOamPose, {
  frame = {
    parts = [
      { x = -16, y = -18, tile_attributes = $0B04 },
      { x = -1, y = -14, tile_attributes = $4B44 },
      { x = -16, y = -27, tile_attributes = $0A26 },
      { x = 0, y = -27, tile_attributes = $4A26 },
      { x = -16, y = -43, tile_attributes = $0A06 },
      { x = 0, y = -43, tile_attributes = $4A06 },
      { x = -26, y = -38, tile_attributes = $0ACA },
      { x = -26, y = -22, tile_attributes = $0AEA },
      { x = 9, y = -30, tile_attributes = $4AC2 },
      { x = 9, y = -14, tile_attributes = $4AE2 },
      { x = -8, y = -47, tile_attributes = $0B08 },
      { x = 11, y = -11, tile_attributes = $4B4C },
      { x = 11, y = -16, tile_attributes = $8B0C }
    ]
  },
  collision = {
    first_body = { half_extents = $0D0D, center = { x = -2, y = -19 } },
    target = { half_extents = $0000 },
    second_body = { half_extents = $0907, center = { x = 18, y = -5 } }
  }
}

dataStruct StoredBossOamPoseC7D86E: BossOamPose, {
  frame = {
    parts = [
      { x = -16, y = -18, tile_attributes = $0B04 },
      { x = -1, y = -14, tile_attributes = $4B44 },
      { x = -16, y = -27, tile_attributes = $0A24 },
      { x = 0, y = -27, tile_attributes = $4A24 },
      { x = -16, y = -41, tile_attributes = $0A44 },
      { x = 0, y = -41, tile_attributes = $4A44 },
      { x = -26, y = -40, tile_attributes = $0ACA },
      { x = -26, y = -24, tile_attributes = $0AEA },
      { x = 5, y = -33, tile_attributes = $0ACE },
      { x = 5, y = -49, tile_attributes = $0AAE },
      { x = 5, y = -65, tile_attributes = $0A8E },
      { x = -8, y = -50, tile_attributes = $0B08 },
      { x = 7, y = -63, tile_attributes = $0B0C },
      { x = 7, y = -79, tile_attributes = $CB4C }
    ]
  },
  collision = {
    first_body = { half_extents = $100E, center = { x = -1, y = -23 } },
    target = { half_extents = $1014, center = { x = 0, y = -62 } },
    second_body = { half_extents = $1006, center = { x = 14, y = -64 } }
  }
}

dataStruct BossSpritePoseC7D8B4: BossOamPose, {
  frame = {
    parts = [
      { x = -14, y = -14, tile_attributes = $0B44 },
      { x = 2, y = -18, tile_attributes = $4B04 },
      { x = 0, y = -57, tile_attributes = $CACC },
      { x = 0, y = -41, tile_attributes = $CAAC },
      { x = -3, y = -50, tile_attributes = $8AA6 },
      { x = -19, y = -50, tile_attributes = $8AA4 },
      { x = -19, y = -34, tile_attributes = $8A84 },
      { x = -14, y = -27, tile_attributes = $0A24 },
      { x = 2, y = -27, tile_attributes = $4A24 },
      { x = -14, y = -41, tile_attributes = $0A44 },
      { x = 2, y = -41, tile_attributes = $4A44 },
      { x = -6, y = -49, tile_attributes = $0B08 }
    ]
  },
  collision = {
    first_body = { half_extents = $070B, center = { x = 3, y = -15 } },
    target = { half_extents = $0000 },
    second_body = { half_extents = $1011, center = { x = 1, y = -39 } }
  }
}

dataStruct BossSpritePoseC7D8F0: BossOamPose, {
  frame = {
    parts = [
      { x = -6, y = -18, tile_attributes = $0D22 },
      { x = -10, y = -16, tile_attributes = $0B22 },
      { x = -10, y = -44, tile_attributes = $0A08 },
      { x = 6, y = -44, tile_attributes = $0A0A },
      { x = -10, y = -28, tile_attributes = $0A28 },
      { x = 6, y = -28, tile_attributes = $0A2A },
      { x = 4, y = -54, tile_attributes = $0B28 },
      { x = -14, y = -40, tile_attributes = $0A84 },
      { x = -14, y = -24, tile_attributes = $0AA4 },
      { x = 2, y = -24, tile_attributes = $0AA6 }
    ]
  },
  collision = {
    first_body = { half_extents = $100C, center = { x = 4, y = -24 } },
    target = { half_extents = $0000 },
    second_body = { half_extents = $0000 }
  }
}

dataStruct BossSpritePoseC7D922: BossOamPose, {
  frame = {
    parts = [
      { x = -14, y = -18, tile_attributes = $0D42 },
      { x = -2, y = -16, tile_attributes = $0B02 },
      { x = -9, y = -43, tile_attributes = $0A08 },
      { x = 7, y = -43, tile_attributes = $0A0A },
      { x = -9, y = -27, tile_attributes = $0A28 },
      { x = 7, y = -27, tile_attributes = $0A2A },
      { x = 5, y = -53, tile_attributes = $0B28 },
      { x = -13, y = -40, tile_attributes = $0A84 },
      { x = -13, y = -24, tile_attributes = $0AA4 },
      { x = 3, y = -24, tile_attributes = $0AA6 }
    ]
  },
  collision = {
    first_body = { half_extents = $100C, center = { x = 4, y = -24 } },
    target = { half_extents = $0000 },
    second_body = { half_extents = $0000 }
  }
}

dataStruct BossSpritePoseC7D954: BossOamPose, {
  frame = {
    parts = [
      { x = -2, y = -18, tile_attributes = $0D02 },
      { x = -14, y = -16, tile_attributes = $0B42 },
      { x = -9, y = -43, tile_attributes = $0A08 },
      { x = 7, y = -43, tile_attributes = $0A0A },
      { x = -9, y = -27, tile_attributes = $0A28 },
      { x = 7, y = -27, tile_attributes = $0A2A },
      { x = 5, y = -53, tile_attributes = $0B28 },
      { x = -13, y = -38, tile_attributes = $0A84 },
      { x = -13, y = -22, tile_attributes = $0AA4 },
      { x = 3, y = -22, tile_attributes = $0AA6 }
    ]
  },
  collision = {
    first_body = { half_extents = $100C, center = { x = 4, y = -23 } },
    target = { half_extents = $0000 },
    second_body = { half_extents = $0000 }
  }
}

dataStruct BossSpritePoseC7D986: BossOamPose, {
  frame = {
    parts = [
      { x = -6, y = -18, tile_attributes = $0D22 },
      { x = -10, y = -16, tile_attributes = $0B22 },
      { x = -20, y = -46, tile_attributes = $0A0C },
      { x = -4, y = -46, tile_attributes = $0A0E },
      { x = -20, y = -30, tile_attributes = $0A2C },
      { x = -4, y = -30, tile_attributes = $0A2E },
      { x = -16, y = -60, tile_attributes = $0B48 },
      { x = -20, y = -38, tile_attributes = $0A84 },
      { x = -20, y = -22, tile_attributes = $0AA4 },
      { x = -4, y = -22, tile_attributes = $0AA6 }
    ]
  },
  collision = {
    first_body = { half_extents = $100C, center = { x = -4, y = -23 } },
    target = { half_extents = $0000 },
    second_body = { half_extents = $0000 }
  }
}

dataStruct BossSpritePoseC7D9B8: BossOamPose, {
  frame = {
    parts = [
      { x = -6, y = -18, tile_attributes = $0D22 },
      { x = -10, y = -16, tile_attributes = $0B22 },
      { x = -10, y = -36, tile_attributes = $0A40 },
      { x = 6, y = -36, tile_attributes = $0A42 },
      { x = -10, y = -20, tile_attributes = $0A60 },
      { x = 6, y = -20, tile_attributes = $0A62 },
      { x = 20, y = -32, tile_attributes = $0B62 },
      { x = -2, y = -40, tile_attributes = $4A86 },
      { x = -18, y = -40, tile_attributes = $4A88 },
      { x = -18, y = -24, tile_attributes = $4AA8 }
    ]
  },
  collision = {
    first_body = { half_extents = $0C0C, center = { x = 4, y = -19 } },
    target = { half_extents = $0B0E, center = { x = 30, y = -26 } },
    second_body = { half_extents = $060A, center = { x = 26, y = -26 } }
  }
}

dataStruct BossSpritePoseC7D9EE: BossOamPose, {
  frame = {
    parts = [
      { x = -3, y = -18, tile_attributes = $0D42 },
      { x = -7, y = -16, tile_attributes = $0B42 },
      { x = -2, y = -36, tile_attributes = $0A40 },
      { x = 14, y = -36, tile_attributes = $0A42 },
      { x = -2, y = -20, tile_attributes = $0A60 },
      { x = 14, y = -20, tile_attributes = $0A62 },
      { x = 28, y = -32, tile_attributes = $0B60 },
      { x = 44, y = -32, tile_attributes = $0B62 },
      { x = 7, y = -41, tile_attributes = $4A86 },
      { x = -9, y = -41, tile_attributes = $4A88 },
      { x = -9, y = -25, tile_attributes = $4AA8 }
    ]
  },
  collision = {
    first_body = { half_extents = $0C0C, center = { x = 12, y = -20 } },
    target = { half_extents = $0A14, center = { x = 44, y = -26 } },
    second_body = { half_extents = $0411, center = { x = 42, y = -25 } }
  }
}

dataStruct BossSpritePoseC7DA28: BossOamPose, {
  frame = {
    parts = [
      { x = -6, y = -18, tile_attributes = $0D02 },
      { x = -10, y = -16, tile_attributes = $0B02 },
      { x = -15, y = -46, tile_attributes = $0A82 },
      { x = -14, y = -44, tile_attributes = $0A08 },
      { x = 2, y = -44, tile_attributes = $0A0A },
      { x = -14, y = -28, tile_attributes = $0A28 },
      { x = 2, y = -28, tile_attributes = $0A2A },
      { x = 0, y = -54, tile_attributes = $0B28 },
      { x = -15, y = -37, tile_attributes = $0A84 },
      { x = -15, y = -21, tile_attributes = $0AA4 },
      { x = 1, y = -21, tile_attributes = $0AA6 }
    ]
  },
  collision = {
    first_body = { half_extents = $100C, center = { x = -4, y = -23 } },
    target = { half_extents = $0000 },
    second_body = { half_extents = $040C, center = { x = -4, y = -44 } }
  }
}

dataStruct BossSpritePoseC7DA60: BossOamPose, {
  frame = {
    parts = [
      { x = -2, y = -18, tile_attributes = $0D22 },
      { x = -7, y = -16, tile_attributes = $0B42 },
      { x = 15, y = -40, tile_attributes = $0AEE },
      { x = -8, y = -44, tile_attributes = $0A08 },
      { x = 8, y = -44, tile_attributes = $0A0A },
      { x = -8, y = -28, tile_attributes = $0A28 },
      { x = 8, y = -28, tile_attributes = $0A2A },
      { x = 6, y = -54, tile_attributes = $0B28 },
      { x = -12, y = -38, tile_attributes = $0AC4 },
      { x = -12, y = -22, tile_attributes = $0AE4 }
    ]
  },
  collision = {
    first_body = { half_extents = $100C, center = { x = 4, y = -23 } },
    target = { half_extents = $1308, center = { x = 24, y = -20 } },
    second_body = { half_extents = $0808, center = { x = 24, y = -31 } }
  }
}

dataStruct BossSpritePoseC7DA96: BossOamPose, {
  frame = {
    parts = [
      { x = 1, y = -18, tile_attributes = $0D22 },
      { x = -7, y = -16, tile_attributes = $0B42 },
      { x = 18, y = -34, tile_attributes = $0AEC },
      { x = 34, y = -34, tile_attributes = $0AEE },
      { x = -3, y = -44, tile_attributes = $0A08 },
      { x = 13, y = -44, tile_attributes = $0A0A },
      { x = -3, y = -28, tile_attributes = $0A28 },
      { x = 13, y = -28, tile_attributes = $0A2A },
      { x = 11, y = -54, tile_attributes = $0B28 },
      { x = -6, y = -40, tile_attributes = $0AC4 },
      { x = -6, y = -24, tile_attributes = $0AE4 }
    ]
  },
  collision = {
    first_body = { half_extents = $100C, center = { x = 12, y = -24 } },
    target = { half_extents = $110A, center = { x = 36, y = -17 } },
    second_body = { half_extents = $070B, center = { x = 36, y = -25 } }
  }
}

dataStruct BossSpritePoseC7DAD0: BossOamPose, {
  frame = {
    parts = [
      { x = 1, y = -18, tile_attributes = $0D22 },
      { x = -7, y = -16, tile_attributes = $0B42 },
      { x = 18, y = -34, tile_attributes = $0AEC },
      { x = 34, y = -34, tile_attributes = $0AEE },
      { x = 39, y = -32, tile_attributes = $0B2E },
      { x = 55, y = -29, tile_attributes = $0B4E },
      { x = -3, y = -44, tile_attributes = $0A08 },
      { x = 13, y = -44, tile_attributes = $0A0A },
      { x = -3, y = -28, tile_attributes = $0A28 },
      { x = 13, y = -28, tile_attributes = $0A2A },
      { x = 11, y = -54, tile_attributes = $0B28 },
      { x = -7, y = -40, tile_attributes = $0AC4 },
      { x = -7, y = -24, tile_attributes = $0AE4 }
    ]
  },
  collision = {
    first_body = { half_extents = $100C, center = { x = 12, y = -23 } },
    target = { half_extents = $1115, center = { x = 47, y = -17 } },
    second_body = { half_extents = $0912, center = { x = 50, y = -23 } }
  }
}

dataStruct BossSpritePoseC7DB12: BossOamPose, {
  frame = {
    parts = [
      { x = -2, y = -18, tile_attributes = $0D22 },
      { x = -7, y = -16, tile_attributes = $0B42 },
      { x = 15, y = -37, tile_attributes = $0AEE },
      { x = 12, y = -38, tile_attributes = $0B2E },
      { x = 28, y = -35, tile_attributes = $0B4E },
      { x = -8, y = -44, tile_attributes = $0A08 },
      { x = 8, y = -44, tile_attributes = $0A0A },
      { x = -8, y = -28, tile_attributes = $0A28 },
      { x = 8, y = -28, tile_attributes = $0A2A },
      { x = 6, y = -54, tile_attributes = $0B28 },
      { x = -12, y = -38, tile_attributes = $0AC4 },
      { x = -12, y = -22, tile_attributes = $0AE4 }
    ]
  },
  collision = {
    first_body = { half_extents = $100C, center = { x = 4, y = -23 } },
    target = { half_extents = $120C, center = { x = 30, y = -19 } },
    second_body = { half_extents = $080C, center = { x = 29, y = -27 } }
  }
}

dataStruct StoredBossOamPoseC7DB50: BossOamPose, {
  frame = {
    parts = [
      { x = 6, y = -18, tile_attributes = $0D02 },
      { x = -7, y = -16, tile_attributes = $0B42 },
      { x = 19, y = -34, tile_attributes = $0AEC },
      { x = 35, y = -34, tile_attributes = $0AEE },
      { x = 40, y = -33, tile_attributes = $0B2E },
      { x = 56, y = -30, tile_attributes = $0B4E },
      { x = -2, y = -45, tile_attributes = $0A08 },
      { x = 14, y = -45, tile_attributes = $0A0A },
      { x = -2, y = -29, tile_attributes = $0A28 },
      { x = 14, y = -29, tile_attributes = $0A2A },
      { x = 12, y = -55, tile_attributes = $0B28 },
      { x = -6, y = -41, tile_attributes = $0AC4 },
      { x = -6, y = -25, tile_attributes = $0AE4 }
    ]
  },
  collision = {
    first_body = { half_extents = $100C, center = { x = 12, y = -23 } },
    target = { half_extents = $1016, center = { x = 49, y = -17 } },
    second_body = { half_extents = $0814, center = { x = 52, y = -23 } }
  }
}

dataStruct BossSpritePoseC7DB92: BossOamPose, {
  frame = {
    parts = [
      { x = -4, y = -18, tile_attributes = $0D02 },
      { x = -10, y = -16, tile_attributes = $0B22 },
      { x = 10, y = -20, tile_attributes = $4AE4 },
      { x = 10, y = -36, tile_attributes = $4AC4 },
      { x = -11, y = -43, tile_attributes = $0A08 },
      { x = 5, y = -43, tile_attributes = $0A0A },
      { x = -11, y = -27, tile_attributes = $0A28 },
      { x = 5, y = -27, tile_attributes = $0A2A },
      { x = 3, y = -53, tile_attributes = $0B28 },
      { x = 3, y = -47, tile_attributes = $8AA8 },
      { x = 3, y = -31, tile_attributes = $8A88 },
      { x = -13, y = -31, tile_attributes = $8A86 }
    ]
  },
  collision = {
    first_body = { half_extents = $0000 },
    target = { half_extents = $0000 },
    second_body = { half_extents = $1008, center = { x = 16, y = -24 } }
  }
}

dataStruct BossSpritePoseC7DBCC: BossOamPose, {
  frame = {
    parts = [
      { x = -16, y = -16, tile_attributes = $0B20 },
      { x = 0, y = -16, tile_attributes = $4B20 },
      { x = -16, y = -36, tile_attributes = $0A02 },
      { x = 0, y = -36, tile_attributes = $4A02 },
      { x = -16, y = -20, tile_attributes = $0A22 },
      { x = 0, y = -20, tile_attributes = $4A22 },
      { x = -26, y = -32, tile_attributes = $0AC8 },
      { x = 10, y = -32, tile_attributes = $4AC8 },
      { x = -26, y = -16, tile_attributes = $0AE8 },
      { x = 10, y = -16, tile_attributes = $4AE8 },
      { x = -8, y = -28, tile_attributes = $0B46 },
      { x = -8, y = -12, tile_attributes = $0B2A },
      { x = -8, y = 4, tile_attributes = $0B4A }
    ]
  },
  collision = {
    first_body = { half_extents = $0410, center = { x = 0, y = -28 } },
    target = { half_extents = $1810, center = { x = 0, y = 0 } },
    second_body = { half_extents = $1408, center = { x = 0, y = -3 } }
  }
}

dataStruct BossSpritePoseC7DC0E: BossOamPose, {
  frame = {
    parts = [
      { x = -16, y = -14, tile_attributes = $0B00 },
      { x = 0, y = -18, tile_attributes = $4B40 },
      { x = -16, y = -34, tile_attributes = $0A02 },
      { x = 0, y = -34, tile_attributes = $4A02 },
      { x = -16, y = -18, tile_attributes = $0A22 },
      { x = 0, y = -18, tile_attributes = $4A22 },
      { x = -27, y = -31, tile_attributes = $0AC8 },
      { x = 9, y = -29, tile_attributes = $4AC8 },
      { x = -27, y = -15, tile_attributes = $0AE8 },
      { x = 9, y = -13, tile_attributes = $4AE8 },
      { x = -8, y = -26, tile_attributes = $0B46 },
      { x = -8, y = -10, tile_attributes = $0B2A },
      { x = -8, y = 6, tile_attributes = $0B4A }
    ]
  },
  collision = {
    first_body = { half_extents = $0410, center = { x = 0, y = -28 } },
    target = { half_extents = $1A10, center = { x = 0, y = 2 } },
    second_body = { half_extents = $1608, center = { x = 0, y = -1 } }
  }
}

dataStruct BossSpritePoseC7DC50: BossOamPose, {
  frame = {
    parts = [
      { x = -16, y = -16, tile_attributes = $0B24 },
      { x = 0, y = -16, tile_attributes = $4B24 },
      { x = -16, y = -30, tile_attributes = $0A24 },
      { x = 0, y = -30, tile_attributes = $4A24 },
      { x = -16, y = -44, tile_attributes = $0A44 },
      { x = 0, y = -44, tile_attributes = $4A44 },
      { x = -8, y = -50, tile_attributes = $8B46 },
      { x = -8, y = -66, tile_attributes = $0B0A },
      { x = -26, y = -38, tile_attributes = $0AC2 },
      { x = 10, y = -38, tile_attributes = $4AC2 },
      { x = -26, y = -22, tile_attributes = $0AE2 },
      { x = 10, y = -22, tile_attributes = $4AE2 }
    ]
  },
  collision = {
    first_body = { half_extents = $0F10, center = { x = 0, y = -23 } },
    target = { half_extents = $1010, center = { x = 0, y = -55 } },
    second_body = { half_extents = $0C08, center = { x = 0, y = -52 } }
  }
}

dataStruct BossSpritePoseC7DC8E: BossOamPose, {
  frame = {
    parts = [
      { x = -16, y = -14, tile_attributes = $0B44 },
      { x = -1, y = -20, tile_attributes = $4B04 },
      { x = -15, y = -28, tile_attributes = $0A24 },
      { x = 1, y = -28, tile_attributes = $4A24 },
      { x = -15, y = -42, tile_attributes = $0A44 },
      { x = 1, y = -42, tile_attributes = $4A44 },
      { x = -7, y = -48, tile_attributes = $8B46 },
      { x = -7, y = -64, tile_attributes = $0B0A },
      { x = -25, y = -36, tile_attributes = $0AC2 },
      { x = 10, y = -35, tile_attributes = $4AC2 },
      { x = -25, y = -20, tile_attributes = $0AE2 },
      { x = 10, y = -19, tile_attributes = $4AE2 }
    ]
  },
  collision = {
    first_body = { half_extents = $0C10, center = { x = 0, y = -20 } },
    target = { half_extents = $1410, center = { x = 0, y = -52 } },
    second_body = { half_extents = $0C08, center = { x = 0, y = -51 } }
  }
}

dataStruct BossSpritePoseC7DCCC: BossOamPose, {
  frame = {
    parts = [
      { x = -12, y = -18, tile_attributes = $0D22 },
      { x = -16, y = -16, tile_attributes = $0B22 },
      { x = -16, y = -36, tile_attributes = $0A40 },
      { x = 0, y = -36, tile_attributes = $0A42 },
      { x = -16, y = -20, tile_attributes = $0A60 },
      { x = 0, y = -20, tile_attributes = $0A62 },
      { x = 14, y = -32, tile_attributes = $0B60 },
      { x = 30, y = -32, tile_attributes = $0B62 },
      { x = -8, y = -40, tile_attributes = $4A86 },
      { x = -24, y = -40, tile_attributes = $4A88 },
      { x = -24, y = -24, tile_attributes = $4AA8 }
    ]
  },
  collision = {
    first_body = { half_extents = $0C0C, center = { x = -4, y = -20 } },
    target = { half_extents = $0C16, center = { x = 30, y = -24 } },
    second_body = { half_extents = $0311, center = { x = 25, y = -24 } }
  }
}

dataStruct BossSpritePoseC7DD06: BossOamPose, {
  frame = {
    parts = [
      { x = -24, y = -18, tile_attributes = $0D42 },
      { x = -12, y = -16, tile_attributes = $0B02 },
      { x = -15, y = -37, tile_attributes = $0A40 },
      { x = 1, y = -37, tile_attributes = $0A42 },
      { x = -15, y = -21, tile_attributes = $0A60 },
      { x = 1, y = -21, tile_attributes = $0A62 },
      { x = 15, y = -33, tile_attributes = $0B60 },
      { x = 31, y = -33, tile_attributes = $0B62 },
      { x = -23, y = -26, tile_attributes = $4AA8 },
      { x = -23, y = -42, tile_attributes = $4A88 },
      { x = -7, y = -42, tile_attributes = $4A86 }
    ]
  },
  collision = {
    first_body = { half_extents = $100C, center = { x = -4, y = -24 } },
    target = { half_extents = $0C18, center = { x = 32, y = -27 } },
    second_body = { half_extents = $0413, center = { x = 28, y = -25 } }
  }
}

dataStruct BossSpritePoseC7DD40: BossOamPose, {
  frame = {
    parts = [
      { x = -8, y = -18, tile_attributes = $0D02 },
      { x = -22, y = -16, tile_attributes = $0B42 },
      { x = -15, y = -37, tile_attributes = $0A40 },
      { x = 1, y = -37, tile_attributes = $0A42 },
      { x = -15, y = -21, tile_attributes = $0A60 },
      { x = 1, y = -21, tile_attributes = $0A62 },
      { x = 15, y = -33, tile_attributes = $0B60 },
      { x = 31, y = -33, tile_attributes = $0B62 },
      { x = -7, y = -42, tile_attributes = $4A86 },
      { x = -23, y = -42, tile_attributes = $4A88 },
      { x = -23, y = -26, tile_attributes = $4AA8 }
    ]
  },
  collision = {
    first_body = { half_extents = $100C, center = { x = -4, y = -24 } },
    target = { half_extents = $0C17, center = { x = 31, y = -25 } },
    second_body = { half_extents = $0412, center = { x = 26, y = -25 } }
  }
}

dataStruct BossSpritePoseC7DD7A: BossOamPose, {
  frame = {
    parts = [
      { x = -16, y = -16, tile_attributes = $0B20 },
      { x = 0, y = -16, tile_attributes = $4B20 },
      { x = -16, y = -45, tile_attributes = $0A00 },
      { x = 0, y = -45, tile_attributes = $4A00 },
      { x = -16, y = -29, tile_attributes = $0A20 },
      { x = 0, y = -29, tile_attributes = $4A20 },
      { x = -8, y = -37, tile_attributes = $0A66 },
      { x = -8, y = -53, tile_attributes = $0B06 },
      { x = -30, y = -52, tile_attributes = $0A80 },
      { x = 14, y = -52, tile_attributes = $4A80 },
      { x = -30, y = -36, tile_attributes = $0AA0 },
      { x = 14, y = -36, tile_attributes = $4AA0 },
      { x = -14, y = -36, tile_attributes = $0AA2 },
      { x = -2, y = -36, tile_attributes = $4AA2 }
    ]
  },
  collision = {
    first_body = { half_extents = $1010, center = { x = 0, y = -23 } },
    target = { half_extents = $0000 },
    second_body = { half_extents = $0000 }
  }
}

dataStruct BossSpritePoseC7DDBC: BossOamPose, {
  frame = {
    parts = [
      { x = -16, y = -39, tile_attributes = $0A00 },
      { x = 0, y = -39, tile_attributes = $4A00 },
      { x = -16, y = -23, tile_attributes = $0A20 },
      { x = 0, y = -23, tile_attributes = $4A20 },
      { x = -8, y = -47, tile_attributes = $0B06 },
      { x = -25, y = -38, tile_attributes = $0AC6 },
      { x = 9, y = -38, tile_attributes = $4AC6 },
      { x = -25, y = -22, tile_attributes = $0AE6 },
      { x = 9, y = -22, tile_attributes = $4AE6 },
      { x = -16, y = -16, tile_attributes = $0B0E },
      { x = 0, y = -16, tile_attributes = $4B0E }
    ]
  },
  collision = {
    first_body = { half_extents = $0000 },
    target = { half_extents = $0F18, center = { x = 0, y = -8 } },
    second_body = { half_extents = $0B10, center = { x = 0, y = -11 } }
  }
}

dataStruct BossSpritePoseC7DDF4: BossOamPose, {
  frame = {
    parts = [
      { x = -16, y = -16, tile_attributes = $0B40 },
      { x = 0, y = -16, tile_attributes = $4B40 },
      { x = -16, y = -29, tile_attributes = $0A20 },
      { x = 0, y = -29, tile_attributes = $4A20 },
      { x = -16, y = -45, tile_attributes = $0A00 },
      { x = 0, y = -45, tile_attributes = $4A00 },
      { x = -8, y = -37, tile_attributes = $0A66 },
      { x = -8, y = -53, tile_attributes = $0B06 },
      { x = -30, y = -52, tile_attributes = $0A80 },
      { x = 14, y = -52, tile_attributes = $4A80 },
      { x = -30, y = -36, tile_attributes = $0AA0 },
      { x = 14, y = -36, tile_attributes = $4AA0 },
      { x = -14, y = -36, tile_attributes = $0AA2 },
      { x = -2, y = -36, tile_attributes = $4AA2 }
    ]
  },
  collision = {
    first_body = { half_extents = $1010, center = { x = 0, y = -24 } },
    target = { half_extents = $0000 },
    second_body = { half_extents = $0000 }
  }
}

dataStruct BossSpritePoseC7DE36: BossOamPose, {
  frame = {
    parts = [
      { x = -16, y = -16, tile_attributes = $0B20 },
      { x = 0, y = -16, tile_attributes = $4B20 },
      { x = -16, y = -45, tile_attributes = $0A00 },
      { x = 0, y = -45, tile_attributes = $4A00 },
      { x = -16, y = -29, tile_attributes = $0A20 },
      { x = 0, y = -29, tile_attributes = $4A20 },
      { x = -8, y = -37, tile_attributes = $0A66 },
      { x = -8, y = -53, tile_attributes = $0B06 },
      { x = -30, y = -52, tile_attributes = $0A80 },
      { x = 14, y = -52, tile_attributes = $4A80 },
      { x = -30, y = -36, tile_attributes = $0AA0 },
      { x = 14, y = -36, tile_attributes = $4AA0 },
      { x = -14, y = -36, tile_attributes = $0AA2 },
      { x = -2, y = -36, tile_attributes = $4AA2 },
      { x = -30, y = -59, tile_attributes = $8B4C },
      { x = 14, y = -59, tile_attributes = $CB4C },
      { x = -30, y = -43, tile_attributes = $8B2C },
      { x = 14, y = -43, tile_attributes = $CB2C },
      { x = -26, y = -52, tile_attributes = $0AE0 },
      { x = 11, y = -52, tile_attributes = $0AE0 }
    ]
  },
  collision = {
    first_body = { half_extents = $0810, center = { x = 0, y = -15 } },
    target = { half_extents = $0000 },
    second_body = { half_extents = $0C20, center = { x = 0, y = -36 } }
  }
}

dataStruct BossSpritePoseC7DE92: BossOamPose, {
  frame = {
    parts = [
      { x = -16, y = -16, tile_attributes = $0B20 },
      { x = 0, y = -16, tile_attributes = $4B20 },
      { x = -16, y = -45, tile_attributes = $0A00 },
      { x = 0, y = -45, tile_attributes = $4A00 },
      { x = -16, y = -29, tile_attributes = $0A20 },
      { x = 0, y = -29, tile_attributes = $4A20 },
      { x = -8, y = -37, tile_attributes = $0A66 },
      { x = -8, y = -53, tile_attributes = $0B06 },
      { x = -30, y = -52, tile_attributes = $0A80 },
      { x = 14, y = -52, tile_attributes = $4A80 },
      { x = -30, y = -36, tile_attributes = $0AA0 },
      { x = 14, y = -36, tile_attributes = $4AA0 },
      { x = -14, y = -36, tile_attributes = $0AA2 },
      { x = -2, y = -36, tile_attributes = $4AA2 },
      { x = -30, y = -67, tile_attributes = $8B4C },
      { x = 14, y = -67, tile_attributes = $CB4C },
      { x = -30, y = -51, tile_attributes = $8B2C },
      { x = 14, y = -51, tile_attributes = $CB2C },
      { x = -34, y = -68, tile_attributes = $0AE0 },
      { x = 19, y = -68, tile_attributes = $0AE0 }
    ]
  },
  collision = {
    first_body = { half_extents = $0810, center = { x = 0, y = -16 } },
    target = { half_extents = $0000 },
    second_body = { half_extents = $101C, center = { x = 0, y = -40 } }
  }
}

dataStruct BossSpritePoseC7DEEE: BossOamPose, {
  frame = {
    parts = [
      { x = -16, y = -16, tile_attributes = $0B20 },
      { x = 0, y = -16, tile_attributes = $4B20 },
      { x = -16, y = -45, tile_attributes = $0A00 },
      { x = 0, y = -45, tile_attributes = $4A00 },
      { x = -16, y = -29, tile_attributes = $0A20 },
      { x = 0, y = -29, tile_attributes = $4A20 },
      { x = -8, y = -37, tile_attributes = $0A66 },
      { x = -8, y = -53, tile_attributes = $0B06 },
      { x = -30, y = -52, tile_attributes = $0A80 },
      { x = 14, y = -52, tile_attributes = $4A80 },
      { x = -30, y = -36, tile_attributes = $0AA0 },
      { x = 14, y = -36, tile_attributes = $4AA0 },
      { x = -14, y = -36, tile_attributes = $0AA2 },
      { x = -2, y = -36, tile_attributes = $4AA2 },
      { x = -30, y = -59, tile_attributes = $8B4C },
      { x = 14, y = -59, tile_attributes = $CB4C },
      { x = -30, y = -43, tile_attributes = $8B2C },
      { x = 14, y = -43, tile_attributes = $CB2C }
    ]
  },
  collision = {
    first_body = { half_extents = $0710, center = { x = 0, y = -15 } },
    target = { half_extents = $0000 },
    second_body = { half_extents = $101C, center = { x = 0, y = -39 } }
  }
}

dataStruct BossSpritePoseC7DF42: BossOamPose, {
  frame = {
    parts = [
      { x = -15, y = -16, tile_attributes = $0B40 },
      { x = -1, y = -16, tile_attributes = $4B00 },
      { x = 7, y = -19, tile_attributes = $4AE8 },
      { x = 7, y = -35, tile_attributes = $4AC8 },
      { x = -16, y = -43, tile_attributes = $0A4C },
      { x = 0, y = -43, tile_attributes = $0A4E },
      { x = -16, y = -27, tile_attributes = $0A6C },
      { x = 0, y = -27, tile_attributes = $0A6E },
      { x = -21, y = -32, tile_attributes = $0AC4 },
      { x = -21, y = -16, tile_attributes = $0AE4 }
    ]
  },
  collision = {
    first_body = { half_extents = $0000 },
    target = { half_extents = $0000 },
    second_body = { half_extents = $0000 }
  }
}

dataStruct BossSpritePoseC7DF72: BossOamPose, {
  frame = {
    parts = [
      { x = -12, y = -18, tile_attributes = $0D22 },
      { x = -16, y = -16, tile_attributes = $0B22 },
      { x = -16, y = -44, tile_attributes = $0A08 },
      { x = 0, y = -44, tile_attributes = $0A0A },
      { x = -16, y = -28, tile_attributes = $0A28 },
      { x = 0, y = -28, tile_attributes = $0A2A },
      { x = -2, y = -54, tile_attributes = $0B28 },
      { x = -19, y = -35, tile_attributes = $8A86 },
      { x = -3, y = -35, tile_attributes = $8A88 },
      { x = -3, y = -51, tile_attributes = $8AA8 }
    ]
  },
  collision = {
    first_body = { half_extents = $1008, center = { x = -8, y = -23 } },
    target = { half_extents = $0000 },
    second_body = { half_extents = $0000 }
  }
}

dataStruct BossSpritePoseC7DFA4: BossOamPose, {
  frame = {
    parts = [
      { x = -12, y = -18, tile_attributes = $0D22 },
      { x = -16, y = -16, tile_attributes = $0B22 },
      { x = -26, y = -46, tile_attributes = $0A0C },
      { x = -10, y = -46, tile_attributes = $0A0E },
      { x = -26, y = -30, tile_attributes = $0A2C },
      { x = -10, y = -30, tile_attributes = $0A2E },
      { x = -22, y = -60, tile_attributes = $0B48 },
      { x = -20, y = -32, tile_attributes = $CA84 },
      { x = -20, y = -48, tile_attributes = $CAA4 },
      { x = -36, y = -48, tile_attributes = $CAA6 }
    ]
  },
  collision = {
    first_body = { half_extents = $1008, center = { x = -8, y = -24 } },
    target = { half_extents = $0000 },
    second_body = { half_extents = $0000 }
  }
}

dataStruct BossSpritePoseC7DFD6: BossOamPose, {
  frame = {
    parts = [
      { x = -9, y = -18, tile_attributes = $0D42 },
      { x = -13, y = -16, tile_attributes = $0B42 },
      { x = -8, y = -36, tile_attributes = $0A40 },
      { x = 8, y = -36, tile_attributes = $0A42 },
      { x = -8, y = -20, tile_attributes = $0A60 },
      { x = 8, y = -20, tile_attributes = $0A62 },
      { x = 22, y = -32, tile_attributes = $0B62 },
      { x = 23, y = -23, tile_attributes = $0AA6 },
      { x = 7, y = -23, tile_attributes = $0AA4 },
      { x = 1, y = -34, tile_attributes = $0AC0 }
    ]
  },
  collision = {
    first_body = { half_extents = $0C10, center = { x = 8, y = -20 } },
    target = { half_extents = $1010, center = { x = 32, y = -8 } },
    second_body = { half_extents = $0000 }
  }
}

; Tropicallo family frame 0: Bulb Up 1
; Frame identification/provenance: Local pose names do not establish animation timing; frame 6 is
; static-only.
dataStruct Frame0000Tropicallo: BossOamPose, {
  frame = {
    parts = [
      { x = -16, y = -11, tile_attributes = $1204 },
      { x = 0, y = -11, tile_attributes = $5204 },
      { x = -16, y = -32, tile_attributes = $3A84 }
    ]
  },
  collision = {
    first_body = { half_extents = $0000 },
    target = { half_extents = $080C, center = { x = 0, y = -16 } },
    second_body = { half_extents = $1010, center = { x = 0, y = -16 } }
  }
}

; Tropicallo family frame 1: Bulb Up 2
; Frame identification/provenance: Local pose names do not establish animation timing; frame 6 is
; static-only.
dataStruct Frame0001Tropicallo: BossOamPose, {
  frame = {
    parts = [
      { x = -16, y = -11, tile_attributes = $1204 },
      { x = 0, y = -11, tile_attributes = $5204 },
      { x = -16, y = -32, tile_attributes = $3A84 },
      { x = -8, y = -44, tile_attributes = $1A2E }
    ]
  },
  collision = {
    first_body = { half_extents = $0000 },
    target = { half_extents = $080C, center = { x = 0, y = -16 } },
    second_body = { half_extents = $1010, center = { x = 0, y = -16 } }
  }
}

; Tropicallo family frame 2: Bulb Up 3
; Frame identification/provenance: Local pose names do not establish animation timing; frame 6 is
; static-only.
dataStruct Frame0002Tropicallo: BossOamPose, {
  frame = {
    parts = [
      { x = -16, y = -11, tile_attributes = $1204 },
      { x = 0, y = -11, tile_attributes = $5204 },
      { x = -16, y = -32, tile_attributes = $3A84 },
      { x = -8, y = -44, tile_attributes = $1A2C }
    ]
  },
  collision = {
    first_body = { half_extents = $0000 },
    target = { half_extents = $080C, center = { x = 0, y = -16 } },
    second_body = { half_extents = $1010, center = { x = 0, y = -16 } }
  }
}

; Tropicallo family frame 3: Bulb Down 1
; Frame identification/provenance: Local pose names do not establish animation timing; frame 6 is
; static-only.
dataStruct Frame0003Tropicallo: BossOamPose, {
  frame = {
    parts = [
      { x = -16, y = -28, tile_attributes = $3A84 },
      { x = -16, y = -12, tile_attributes = $1A8C },
      { x = 0, y = -12, tile_attributes = $1A8E }
    ]
  },
  collision = {
    first_body = { half_extents = $0000 },
    target = { half_extents = $080C, center = { x = 0, y = -16 } },
    second_body = { half_extents = $1010, center = { x = 0, y = -16 } }
  }
}

; Tropicallo family frame 4: Bulb Down 2
; Frame identification/provenance: Local pose names do not establish animation timing; frame 6 is
; static-only.
dataStruct Frame0004Tropicallo: BossOamPose, {
  frame = {
    parts = [
      { x = -16, y = -16, tile_attributes = $1A84 },
      { x = 0, y = -16, tile_attributes = $5A84 },
      { x = -16, y = -12, tile_attributes = $1AAC },
      { x = 0, y = -12, tile_attributes = $1AAE }
    ]
  },
  collision = {
    first_body = { half_extents = $0000 },
    target = { half_extents = $080C, center = { x = 0, y = -16 } },
    second_body = { half_extents = $1010, center = { x = 0, y = -16 } }
  }
}

; Tropicallo family frame 5: Bulb Down 3
; Frame identification/provenance: Local pose names do not establish animation timing; frame 6 is
; static-only.
dataStruct Frame0005Tropicallo: BossOamPose, {
  frame = {
    parts = [{ x = -8, y = -12, tile_attributes = $1A20 }]
  },
  collision = {
    first_body = { half_extents = $0000 },
    target = { half_extents = $0000 },
    second_body = { half_extents = $0808, center = { x = 0, y = -8 } }
  }
}

; Tropicallo family frame 6: Sprout 1
; Frame identification/provenance: Local pose names do not establish animation timing; frame 6 is
; static-only.
dataStruct Frame0006Tropicallo: BossOamPose, {
  frame = {
    parts = [
      { x = -32, y = -30, tile_attributes = $3A88 },
      { x = 0, y = -30, tile_attributes = $7A88 },
      { x = -8, y = -21, tile_attributes = $1A2A },
      { x = -8, y = -22, tile_attributes = $1A28 },
      { x = -20, y = -40, tile_attributes = $3A44 }
    ]
  },
  collision = {
    first_body = { half_extents = $1010, center = { x = 0, y = -16 } },
    target = { half_extents = $0000 },
    second_body = { half_extents = $0000 }
  }
}

; Tropicallo family frame 7: Sprout 1
; Frame identification/provenance: Local pose names do not establish animation timing; frame 6 is
; static-only.
dataStruct Frame0007Tropicallo: BossOamPose, {
  frame = {
    parts = [
      { x = -32, y = -30, tile_attributes = $3A88 },
      { x = 0, y = -30, tile_attributes = $7A88 },
      { x = -8, y = -21, tile_attributes = $1A2A },
      { x = -8, y = -22, tile_attributes = $1A28 },
      { x = -20, y = -40, tile_attributes = $3A44 }
    ]
  },
  collision = {
    first_body = { half_extents = $0000 },
    target = { half_extents = $0000 },
    second_body = { half_extents = $1010, center = { x = 0, y = -16 } }
  }
}

; Tropicallo family frame 8: Pumpkin Down
; Frame identification/provenance: Local pose names do not establish animation timing; frame 6 is
; static-only.
dataStruct Frame0008Tropicallo: BossOamPose, {
  frame = {
    parts = [{ x = -8, y = -16, tile_attributes = $1E00 }]
  },
  collision = {
    first_body = { half_extents = $0000 },
    target = { half_extents = $1010, center = { x = 0, y = -16 } },
    second_body = { half_extents = $0000 }
  }
}

; Tropicallo family frame 9: Pumpkin Side
; Frame identification/provenance: Local pose names do not establish animation timing; frame 6 is
; static-only.
dataStruct Frame0009Tropicallo: BossOamPose, {
  frame = {
    parts = [{ x = -7, y = -16, tile_attributes = $1E02 }]
  },
  collision = {
    first_body = { half_extents = $0000 },
    target = { half_extents = $1010, center = { x = 0, y = -16 } },
    second_body = { half_extents = $0000 }
  }
}

; Tropicallo family frame 10: Pumpkin Up
; Frame identification/provenance: Local pose names do not establish animation timing; frame 6 is
; static-only.
dataStruct Frame000ATropicallo: BossOamPose, {
  frame = {
    parts = [{ x = -8, y = -16, tile_attributes = $1E04 }]
  },
  collision = {
    first_body = { half_extents = $0000 },
    target = { half_extents = $1010, center = { x = 0, y = -16 } },
    second_body = { half_extents = $0000 }
  }
}

; Tropicallo family frame 11: Sprout Spit 1
; Frame identification/provenance: Local pose names do not establish animation timing; frame 6 is
; static-only.
dataStruct Frame000BTropicallo: BossOamPose, {
  frame = {
    parts = [
      { x = -32, y = -31, tile_attributes = $3A88 },
      { x = 0, y = -31, tile_attributes = $7A88 },
      { x = -8, y = -20, tile_attributes = $1A2A },
      { x = -8, y = -31, tile_attributes = $1A28 },
      { x = -20, y = -57, tile_attributes = $3A48 }
    ]
  },
  collision = {
    first_body = { half_extents = $1010, center = { x = 0, y = -16 } },
    target = { half_extents = $0000 },
    second_body = { half_extents = $0000 }
  }
}

; Tropicallo family frame 12: Sprout Spit 2
; Frame identification/provenance: Local pose names do not establish animation timing; frame 6 is
; static-only.
dataStruct Frame000CTropicallo: BossOamPose, {
  frame = {
    parts = [
      { x = -32, y = -31, tile_attributes = $3A88 },
      { x = 0, y = -31, tile_attributes = $7A88 },
      { x = -8, y = -20, tile_attributes = $1A2A },
      { x = -8, y = -31, tile_attributes = $1A28 },
      { x = -20, y = -56, tile_attributes = $3A48 }
    ]
  },
  collision = {
    first_body = { half_extents = $1010, center = { x = 0, y = -16 } },
    target = { half_extents = $0000 },
    second_body = { half_extents = $0000 }
  }
}

; Tropicallo family frame 13: Sprout Spit 3
; Frame identification/provenance: Local pose names do not establish animation timing; frame 6 is
; static-only.
dataStruct Frame000DTropicallo: BossOamPose, {
  frame = {
    parts = [
      { x = -32, y = -31, tile_attributes = $3A88 },
      { x = 0, y = -31, tile_attributes = $7A88 },
      { x = -8, y = -20, tile_attributes = $1A2A },
      { x = -8, y = -37, tile_attributes = $1A28 },
      { x = -20, y = -64, tile_attributes = $3A4C }
    ]
  },
  collision = {
    first_body = { half_extents = $1010, center = { x = 0, y = -16 } },
    target = { half_extents = $0000 },
    second_body = { half_extents = $0000 }
  }
}

; Tropicallo family frame 14: Seedling 1
; Frame identification/provenance: Local pose names do not establish animation timing; frame 6 is
; static-only.
dataStruct Frame000ETropicallo: BossOamPose, {
  frame = {
    parts = [{ x = -8, y = -12, tile_attributes = $1C20 }]
  },
  collision = {
    first_body = { half_extents = $0808, center = { x = 0, y = 4 } },
    target = { half_extents = $0000 },
    second_body = { half_extents = $0000 }
  }
}

; Tropicallo family frame 15: Seedling 2
; Frame identification/provenance: Local pose names do not establish animation timing; frame 6 is
; static-only.
dataStruct Frame000FTropicallo: BossOamPose, {
  frame = {
    parts = [{ x = -8, y = -12, tile_attributes = $1C22 }]
  },
  collision = {
    first_body = { half_extents = $0808, center = { x = 0, y = 4 } },
    target = { half_extents = $0000 },
    second_body = { half_extents = $0000 }
  }
}

dataStruct BossBackgroundPoseC7E178: BossBackgroundPose, {
  geometry = {
    origin_x = -32,
    origin_y = -32,
    rectangles = [{ x = 0, y = 0, width = 8, height = 8, tilemap_pointer = (BossBackgroundTilemapC14D80 & $FFFF) }]
  },
  collision = {
    first_body = { half_extents = $1010, center = { x = 0, y = -8 } },
    target = { half_extents = $0000 },
    second_body = { half_extents = $0000 }
  }
}

dataStruct BossBackgroundPoseC7E18C: BossBackgroundPose, {
  geometry = {
    origin_x = -32,
    origin_y = -32,
    rectangles = [{ x = 0, y = 0, width = 8, height = 8, tilemap_pointer = (BossBackgroundTilemapC14DD0 & $FFFF) }]
  },
  collision = {
    first_body = { half_extents = $1010, center = { x = 0, y = -8 } },
    target = { half_extents = $0000 },
    second_body = { half_extents = $0000 }
  }
}

; Stored zero word between two independently bounded background poses.
StoredBossBackgroundPoseTrailingZeroWord:
  fillWith($00, 2)

dataStruct BossBackgroundPoseC7E1A2: BossBackgroundPose, {
  geometry = {
    origin_x = -32,
    origin_y = -32,
    rectangles = [{ x = 0, y = 0, width = 8, height = 8, tilemap_pointer = (BossBackgroundTilemapC14E1F & $FFFF) }]
  },
  collision = {
    first_body = { half_extents = $1010, center = { x = 0, y = -8 } },
    target = { half_extents = $0000 },
    second_body = { half_extents = $0000 }
  }
}

dataStruct BossBackgroundPoseC7E1B6: BossBackgroundPose, {
  geometry = {
    origin_x = -32,
    origin_y = -32,
    rectangles = [{ x = 0, y = 0, width = 8, height = 8, tilemap_pointer = (BossBackgroundTilemapC14E6E & $FFFF) }]
  },
  collision = {
    first_body = { half_extents = $1010, center = { x = 0, y = -8 } },
    target = { half_extents = $0000 },
    second_body = { half_extents = $0000 }
  }
}

dataStruct BossBackgroundPoseC7E1CA: BossBackgroundPose, {
  geometry = {
    origin_x = -32,
    origin_y = -32,
    rectangles = [{ x = 0, y = 0, width = 8, height = 8, tilemap_pointer = (BossBackgroundTilemapC14EC0 & $FFFF) }]
  },
  collision = {
    first_body = { half_extents = $1010, center = { x = 0, y = -8 } },
    target = { half_extents = $0000 },
    second_body = { half_extents = $0000 }
  }
}

dataStruct BossBackgroundPoseC7E1DE: BossBackgroundPose, {
  geometry = {
    origin_x = -32,
    origin_y = -32,
    rectangles = [{ x = 0, y = 0, width = 8, height = 8, tilemap_pointer = (BossBackgroundTilemapC14F1B & $FFFF) }]
  },
  collision = {
    first_body = { half_extents = $1010, center = { x = 0, y = -8 } },
    target = { half_extents = $0000 },
    second_body = { half_extents = $0000 }
  }
}

dataStruct BossBackgroundPoseC7E1F2: BossBackgroundPose, {
  geometry = {
    origin_x = -32,
    origin_y = -32,
    rectangles = [{ x = 0, y = 0, width = 8, height = 8, tilemap_pointer = (BossBackgroundTilemapC14F6A & $FFFF) }]
  },
  collision = {
    first_body = { half_extents = $1010, center = { x = 0, y = -8 } },
    target = { half_extents = $0000 },
    second_body = { half_extents = $0000 }
  }
}

dataStruct BossBackgroundPoseC7E206: BossBackgroundPose, {
  geometry = {
    origin_x = -32,
    origin_y = -32,
    rectangles = [{ x = 0, y = 0, width = 8, height = 8, tilemap_pointer = (BossBackgroundTilemapC14FC6 & $FFFF) }]
  },
  collision = {
    first_body = { half_extents = $1010, center = { x = 0, y = -8 } },
    target = { half_extents = $0000 },
    second_body = { half_extents = $0000 }
  }
}

dataStruct BossBackgroundPoseC7E21A: BossBackgroundPose, {
  geometry = {
    origin_x = -32,
    origin_y = -32,
    rectangles = [{ x = 0, y = 0, width = 8, height = 8, tilemap_pointer = (BossBackgroundTilemapC15018 & $FFFF) }]
  },
  collision = {
    first_body = { half_extents = $1010, center = { x = 0, y = 8 } },
    target = { half_extents = $0000 },
    second_body = { half_extents = $0000 }
  }
}

dataStruct BossBackgroundPoseC7E22E: BossBackgroundPose, {
  geometry = {
    origin_x = -32,
    origin_y = -32,
    rectangles = [{ x = 0, y = 0, width = 8, height = 8, tilemap_pointer = (BossBackgroundTilemapC1506D & $FFFF) }]
  },
  collision = {
    first_body = { half_extents = $1010, center = { x = 0, y = 8 } },
    target = { half_extents = $0000 },
    second_body = { half_extents = $0000 }
  }
}

dataStruct BossBackgroundPoseC7E242: BossBackgroundPose, {
  geometry = {
    origin_x = -32,
    origin_y = -32,
    rectangles = [{ x = 0, y = 0, width = 8, height = 8, tilemap_pointer = (BossBackgroundTilemapC150C0 & $FFFF) }]
  },
  collision = {
    first_body = { half_extents = $1010, center = { x = 0, y = 8 } },
    target = { half_extents = $0000 },
    second_body = { half_extents = $0000 }
  }
}

dataStruct BossBackgroundPoseC7E256: BossBackgroundPose, {
  geometry = {
    origin_x = -32,
    origin_y = -32,
    rectangles = [{ x = 0, y = 0, width = 8, height = 8, tilemap_pointer = (BossBackgroundTilemapC14D80 & $FFFF) }]
  },
  collision = {
    first_body = { half_extents = $0000 },
    target = { half_extents = $1010, center = { x = 0, y = 0 } },
    second_body = { half_extents = $1010, center = { x = 0, y = 0 } }
  }
}

dataStruct StoredBossBackgroundPoseC7E26C: BossBackgroundPose, {
  geometry = {
    origin_x = -32,
    origin_y = -32,
    rectangles = [{ x = 0, y = 0, width = 8, height = 8, tilemap_pointer = (BossBackgroundTilemapC14DD0 & $FFFF) }]
  },
  collision = {
    first_body = { half_extents = $0000 },
    target = { half_extents = $1010, center = { x = 0, y = 0 } },
    second_body = { half_extents = $1010, center = { x = 0, y = 0 } }
  }
}

dataStruct StoredBossBackgroundPoseC7E282: BossBackgroundPose, {
  geometry = {
    origin_x = -32,
    origin_y = -32,
    rectangles = [{ x = 0, y = 0, width = 8, height = 8, tilemap_pointer = (BossBackgroundTilemapC14E1F & $FFFF) }]
  },
  collision = {
    first_body = { half_extents = $0000 },
    target = { half_extents = $1010, center = { x = 0, y = 0 } },
    second_body = { half_extents = $1010, center = { x = 0, y = 0 } }
  }
}

dataStruct StoredBossBackgroundPoseC7E298: BossBackgroundPose, {
  geometry = {
    origin_x = -32,
    origin_y = -32,
    rectangles = [{ x = 0, y = 0, width = 8, height = 8, tilemap_pointer = (BossBackgroundTilemapC14E6E & $FFFF) }]
  },
  collision = {
    first_body = { half_extents = $0000 },
    target = { half_extents = $1010, center = { x = 0, y = 0 } },
    second_body = { half_extents = $1010, center = { x = 0, y = 0 } }
  }
}

dataStruct StoredBossBackgroundPoseC7E2AE: BossBackgroundPose, {
  geometry = {
    origin_x = -32,
    origin_y = -32,
    rectangles = [{ x = 0, y = 0, width = 8, height = 8, tilemap_pointer = (BossBackgroundTilemapC14EC0 & $FFFF) }]
  },
  collision = {
    first_body = { half_extents = $0000 },
    target = { half_extents = $1010, center = { x = 0, y = 0 } },
    second_body = { half_extents = $1010, center = { x = 0, y = 0 } }
  }
}

dataStruct StoredBossBackgroundPoseC7E2C4: BossBackgroundPose, {
  geometry = {
    origin_x = -32,
    origin_y = -32,
    rectangles = [{ x = 0, y = 0, width = 8, height = 8, tilemap_pointer = (BossBackgroundTilemapC14F1B & $FFFF) }]
  },
  collision = {
    first_body = { half_extents = $0000 },
    target = { half_extents = $1010, center = { x = 0, y = 0 } },
    second_body = { half_extents = $1010, center = { x = 0, y = 0 } }
  }
}

dataStruct StoredBossBackgroundPoseC7E2DA: BossBackgroundPose, {
  geometry = {
    origin_x = -32,
    origin_y = -32,
    rectangles = [{ x = 0, y = 0, width = 8, height = 8, tilemap_pointer = (BossBackgroundTilemapC14F6A & $FFFF) }]
  },
  collision = {
    first_body = { half_extents = $0000 },
    target = { half_extents = $1010, center = { x = 0, y = 0 } },
    second_body = { half_extents = $1010, center = { x = 0, y = 0 } }
  }
}

dataStruct StoredBossBackgroundPoseC7E2F0: BossBackgroundPose, {
  geometry = {
    origin_x = -32,
    origin_y = -32,
    rectangles = [{ x = 0, y = 0, width = 8, height = 8, tilemap_pointer = (BossBackgroundTilemapC14FC6 & $FFFF) }]
  },
  collision = {
    first_body = { half_extents = $0000 },
    target = { half_extents = $1010, center = { x = 0, y = 0 } },
    second_body = { half_extents = $1010, center = { x = 0, y = 0 } }
  }
}

dataStruct StoredBossBackgroundPoseC7E306: BossBackgroundPose, {
  geometry = {
    origin_x = -32,
    origin_y = -32,
    rectangles = [{ x = 0, y = 0, width = 8, height = 8, tilemap_pointer = (BossBackgroundTilemapC15018 & $FFFF) }]
  },
  collision = {
    first_body = { half_extents = $0000 },
    target = { half_extents = $1010, center = { x = 0, y = 0 } },
    second_body = { half_extents = $1010, center = { x = 0, y = 0 } }
  }
}

dataStruct StoredBossBackgroundPoseC7E31C: BossBackgroundPose, {
  geometry = {
    origin_x = -32,
    origin_y = -32,
    rectangles = [{ x = 0, y = 0, width = 8, height = 8, tilemap_pointer = (BossBackgroundTilemapC1506D & $FFFF) }]
  },
  collision = {
    first_body = { half_extents = $0000 },
    target = { half_extents = $1010, center = { x = 0, y = 0 } },
    second_body = { half_extents = $1010, center = { x = 0, y = 0 } }
  }
}

dataStruct StoredBossBackgroundPoseC7E332: BossBackgroundPose, {
  geometry = {
    origin_x = -32,
    origin_y = -32,
    rectangles = [{ x = 0, y = 0, width = 8, height = 8, tilemap_pointer = (BossBackgroundTilemapC150C0 & $FFFF) }]
  },
  collision = {
    first_body = { half_extents = $0000 },
    target = { half_extents = $1010, center = { x = 0, y = 0 } },
    second_body = { half_extents = $1010, center = { x = 0, y = 0 } }
  }
}

dataStruct BossSpritePartsC7E348: NormalOamFrame, {
  parts = [
    { x = 44, y = 22, tile_attributes = $3A20 },
    { x = 52, y = 16, tile_attributes = $1A26 },
    { x = 52, y = 4, tile_attributes = $1A24 },
    { x = 52, y = -8, tile_attributes = $1A26 },
    { x = 36, y = -6, tile_attributes = $1A24 },
    { x = 20, y = -4, tile_attributes = $1A26 }
  ]
}

dataStruct BossSpritePartsC7E362: NormalOamFrame, {
  parts = [
    { x = 44, y = 20, tile_attributes = $3A20 },
    { x = 52, y = 14, tile_attributes = $1A26 },
    { x = 53, y = 2, tile_attributes = $1A24 },
    { x = 54, y = -10, tile_attributes = $1A26 },
    { x = 37, y = -7, tile_attributes = $1A24 },
    { x = 20, y = -4, tile_attributes = $1A26 }
  ]
}

dataStruct BossSpritePartsC7E37C: NormalOamFrame, {
  parts = [
    { x = 44, y = 18, tile_attributes = $3A20 },
    { x = 52, y = 12, tile_attributes = $1A26 },
    { x = 54, y = 0, tile_attributes = $1A24 },
    { x = 56, y = -12, tile_attributes = $1A26 },
    { x = 38, y = -8, tile_attributes = $1A24 },
    { x = 20, y = -4, tile_attributes = $1A26 }
  ]
}

dataStruct BossSpritePartsC7E396: NormalOamFrame, {
  parts = [
    { x = 42, y = 26, tile_attributes = $3A20 },
    { x = 50, y = 20, tile_attributes = $1A26 },
    { x = 51, y = 8, tile_attributes = $1A24 },
    { x = 52, y = -4, tile_attributes = $1A26 },
    { x = 36, y = -4, tile_attributes = $1A24 },
    { x = 20, y = -4, tile_attributes = $1A26 }
  ]
}

dataStruct BossSpritePartsC7E3B0: NormalOamFrame, {
  parts = [
    { x = 40, y = 30, tile_attributes = $3A20 },
    { x = 48, y = 24, tile_attributes = $1A26 },
    { x = 50, y = 12, tile_attributes = $1A24 },
    { x = 52, y = 0, tile_attributes = $1A26 },
    { x = 36, y = -2, tile_attributes = $1A24 },
    { x = 20, y = -4, tile_attributes = $1A26 }
  ]
}

dataStruct BossSpritePartsC7E3CA: NormalOamFrame, {
  parts = [
    { x = 44, y = 30, tile_attributes = $3A20 },
    { x = 52, y = 24, tile_attributes = $1A26 },
    { x = 52, y = 12, tile_attributes = $1A24 },
    { x = 52, y = 0, tile_attributes = $1A26 },
    { x = 36, y = -2, tile_attributes = $1A24 },
    { x = 20, y = -4, tile_attributes = $1A26 }
  ]
}

dataStruct BossSpritePartsC7E3E4: NormalOamFrame, {
  parts = [
    { x = 48, y = 30, tile_attributes = $3A20 },
    { x = 56, y = 24, tile_attributes = $1A26 },
    { x = 54, y = 12, tile_attributes = $1A24 },
    { x = 52, y = 0, tile_attributes = $1A26 },
    { x = 36, y = -2, tile_attributes = $1A24 },
    { x = 20, y = -4, tile_attributes = $1A26 }
  ]
}

dataStruct BossSpritePartsC7E3FE: NormalOamFrame, {
  parts = [
    { x = 46, y = 26, tile_attributes = $3A20 },
    { x = 54, y = 20, tile_attributes = $1A26 },
    { x = 53, y = 8, tile_attributes = $1A24 },
    { x = 52, y = -4, tile_attributes = $1A26 },
    { x = 36, y = -4, tile_attributes = $1A24 },
    { x = 20, y = -4, tile_attributes = $1A26 }
  ]
}

dataStruct BossSpritePartsC7E418: NormalOamFrame, {
  parts = [
    { x = 46, y = 20, tile_attributes = $3A20 },
    { x = 54, y = 14, tile_attributes = $1A26 },
    { x = 53, y = 4, tile_attributes = $1A24 },
    { x = 52, y = -6, tile_attributes = $1A26 },
    { x = 36, y = -5, tile_attributes = $1A24 },
    { x = 20, y = -4, tile_attributes = $1A26 }
  ]
}

dataStruct BossSpritePartsC7E432: NormalOamFrame, {
  parts = [
    { x = 46, y = 22, tile_attributes = $3A20 },
    { x = 54, y = 16, tile_attributes = $1A26 },
    { x = 53, y = 6, tile_attributes = $1A24 },
    { x = 52, y = -4, tile_attributes = $1A26 },
    { x = 36, y = -4, tile_attributes = $1A24 },
    { x = 20, y = -4, tile_attributes = $1A26 }
  ]
}

dataStruct BossSpritePartsC7E44C: NormalOamFrame, {
  parts = [
    { x = 46, y = 22, tile_attributes = $3A20 },
    { x = 54, y = 16, tile_attributes = $1A26 },
    { x = 53, y = 5, tile_attributes = $1A24 },
    { x = 52, y = -6, tile_attributes = $1A26 },
    { x = 36, y = -5, tile_attributes = $1A24 },
    { x = 20, y = -4, tile_attributes = $1A26 }
  ]
}

dataStruct BossSpritePartsC7E466: NormalOamFrame, {
  parts = [
    { x = 40, y = 18, tile_attributes = $2A20 },
    { x = 48, y = 12, tile_attributes = $0A26 },
    { x = 50, y = -1, tile_attributes = $0A24 },
    { x = 52, y = -14, tile_attributes = $0A26 },
    { x = 36, y = -10, tile_attributes = $0A24 },
    { x = 20, y = -6, tile_attributes = $0A26 }
  ]
}

dataStruct BossSpritePartsC7E480: NormalOamFrame, {
  parts = [
    { x = 36, y = 14, tile_attributes = $2A20 },
    { x = 44, y = 8, tile_attributes = $0A26 },
    { x = 48, y = -6, tile_attributes = $0A24 },
    { x = 52, y = -20, tile_attributes = $0A26 },
    { x = 36, y = -14, tile_attributes = $0A24 },
    { x = 20, y = -8, tile_attributes = $0A26 }
  ]
}

dataStruct BossSpritePoseC7E49A: NormalOamFrame, {
  parts = [
    { x = 36, y = 12, tile_attributes = $2A20 },
    { x = 44, y = 6, tile_attributes = $0A26 },
    { x = 48, y = -8, tile_attributes = $0A24 },
    { x = 52, y = -22, tile_attributes = $0A26 },
    { x = 36, y = -15, tile_attributes = $0A24 },
    { x = 20, y = -8, tile_attributes = $0A26 }
  ]
}

; The preceding pose reads the first 12 bytes here as its collision slots.
StoredBossOamPoseC7E4B4PartsTail = pc()+12

dataStruct StoredBossOamPoseC7E4B4: NormalOamFrame, {
  parts = [
    { x = -20, y = 22, tile_attributes = $3A20 },
    { x = -12, y = 16, tile_attributes = $1A26 },
    { x = -12, y = 4, tile_attributes = $1A24 },
    { x = -12, y = -8, tile_attributes = $1A26 },
    { x = -28, y = -6, tile_attributes = $1A24 },
    { x = -44, y = -4, tile_attributes = $1A26 }
  ]
}

dataStruct StoredBossOamPoseC7E4CE: NormalOamFrame, {
  parts = [
    { x = -20, y = 22, tile_attributes = $3A20 },
    { x = -12, y = 16, tile_attributes = $1A26 },
    { x = -12, y = 4, tile_attributes = $1A24 },
    { x = -12, y = -8, tile_attributes = $1A26 },
    { x = -28, y = -6, tile_attributes = $1A24 },
    { x = -44, y = -4, tile_attributes = $1A26 }
  ]
}

dataStruct BossSpritePartsC7E4E8: NormalOamFrame, {
  parts = [
    { x = 44, y = 8, tile_attributes = $3A20 },
    { x = 52, y = 2, tile_attributes = $1A26 },
    { x = 49, y = -10, tile_attributes = $1A24 },
    { x = 46, y = -22, tile_attributes = $1A26 },
    { x = 33, y = -13, tile_attributes = $1A24 },
    { x = 20, y = -4, tile_attributes = $1A26 }
  ]
}

dataStruct BossSpritePartsC7E502: NormalOamFrame, {
  parts = [
    { x = 44, y = 6, tile_attributes = $3A20 },
    { x = 52, y = 0, tile_attributes = $1A26 },
    { x = 50, y = -12, tile_attributes = $1A24 },
    { x = 48, y = -24, tile_attributes = $1A26 },
    { x = 34, y = -14, tile_attributes = $1A24 },
    { x = 20, y = -4, tile_attributes = $1A26 }
  ]
}

dataStruct BossSpritePartsC7E51C: NormalOamFrame, {
  parts = [
    { x = 32, y = 34, tile_attributes = $3A20 },
    { x = 40, y = 28, tile_attributes = $1A26 },
    { x = 40, y = 17, tile_attributes = $1A24 },
    { x = 40, y = 6, tile_attributes = $1A26 },
    { x = 30, y = 0, tile_attributes = $1A24 },
    { x = 20, y = -4, tile_attributes = $1A26 }
  ]
}

dataStruct BossSpritePartsC7E536: NormalOamFrame, {
  parts = [
    { x = 28, y = 22, tile_attributes = $3A20 },
    { x = 36, y = 16, tile_attributes = $1A26 },
    { x = 40, y = 4, tile_attributes = $1A24 },
    { x = 44, y = -8, tile_attributes = $1A26 },
    { x = 32, y = -6, tile_attributes = $1A24 },
    { x = 20, y = -4, tile_attributes = $1A26 }
  ]
}

; boss-frame; actual long-indirect frame reads retained. Effect prefixes have no invented collision
; trailer.
dataStruct CastleBossFrameC7E550: BossOamPose, {
  frame = {
    parts = [
      { x = -28, y = -16, tile_attributes = $1A40 },
      { x = -12, y = -16, tile_attributes = $1A42 },
      { x = 4, y = -16, tile_attributes = $1A44 },
      { x = 20, y = -16, tile_attributes = $1A46 },
      { x = -28, y = -32, tile_attributes = $1C20 },
      { x = -12, y = -32, tile_attributes = $1C22 },
      { x = 4, y = -32, tile_attributes = $1C24 },
      { x = -28, y = -48, tile_attributes = $1C00 },
      { x = -4, y = -48, tile_attributes = $1AAE },
      { x = -12, y = -48, tile_attributes = $1C02 },
      { x = -15, y = -26, tile_attributes = $1A84 },
      { x = -16, y = -10, tile_attributes = $1AA0 },
      { x = 6, y = -10, tile_attributes = $1A64 },
      { x = -6, y = -28, tile_attributes = $1CC0 },
      { x = 10, y = -28, tile_attributes = $1CC2 },
      { x = -6, y = -12, tile_attributes = $1AE0 },
      { x = 10, y = -12, tile_attributes = $1AE2 }
    ]
  },
  collision = {
    first_body = { half_extents = $1014, center = { x = -3, y = -15 } },
    target = { half_extents = $0000 },
    second_body = { half_extents = $0000 }
  }
}

; boss-frame; actual long-indirect frame reads retained. Effect prefixes have no invented collision
; trailer.
dataStruct CastleBossFrameC7E59E: BossOamPose, {
  frame = {
    parts = [
      { x = -28, y = -48, tile_attributes = $1C08 },
      { x = -28, y = -32, tile_attributes = $1C28 },
      { x = -28, y = -16, tile_attributes = $1A48 },
      { x = -12, y = -33, tile_attributes = $1C22 },
      { x = -12, y = -17, tile_attributes = $1A42 },
      { x = -4, y = -48, tile_attributes = $1AEC },
      { x = -12, y = -48, tile_attributes = $1C0A },
      { x = 4, y = -32, tile_attributes = $1C04 },
      { x = 4, y = -16, tile_attributes = $1A44 },
      { x = 20, y = -16, tile_attributes = $1A46 },
      { x = -16, y = -10, tile_attributes = $1AA2 },
      { x = -16, y = -26, tile_attributes = $1A84 },
      { x = 5, y = -8, tile_attributes = $1A64 },
      { x = -6, y = -27, tile_attributes = $1CC0 },
      { x = 10, y = -27, tile_attributes = $1CC2 },
      { x = -6, y = -11, tile_attributes = $1AE0 },
      { x = 10, y = -11, tile_attributes = $1AE2 }
    ]
  },
  collision = {
    first_body = { half_extents = $1014, center = { x = -3, y = -15 } },
    target = { half_extents = $0000 },
    second_body = { half_extents = $0000 }
  }
}

; boss-frame; actual long-indirect frame reads retained. Effect prefixes have no invented collision
; trailer.
dataStruct CastleBossFrameC7E5EC: BossOamPose, {
  frame = {
    parts = [
      { x = -28, y = -48, tile_attributes = $1C08 },
      { x = -28, y = -32, tile_attributes = $1C28 },
      { x = -28, y = -16, tile_attributes = $1A48 },
      { x = -4, y = -48, tile_attributes = $1AEE },
      { x = -12, y = -34, tile_attributes = $1C22 },
      { x = -12, y = -18, tile_attributes = $1A42 },
      { x = -12, y = -48, tile_attributes = $1C2A },
      { x = 4, y = -32, tile_attributes = $1C06 },
      { x = 4, y = -16, tile_attributes = $1A26 },
      { x = 20, y = -16, tile_attributes = $1A46 },
      { x = -17, y = -10, tile_attributes = $1AA4 },
      { x = -17, y = -26, tile_attributes = $1A84 },
      { x = 4, y = -6, tile_attributes = $1A64 },
      { x = -6, y = -26, tile_attributes = $1CC0 },
      { x = 10, y = -26, tile_attributes = $1CC2 },
      { x = -6, y = -10, tile_attributes = $1AE0 },
      { x = 10, y = -10, tile_attributes = $1AE2 }
    ]
  },
  collision = {
    first_body = { half_extents = $1010, center = { x = -8, y = -16 } },
    target = { half_extents = $0000 },
    second_body = { half_extents = $0000 }
  }
}

; boss-frame; actual long-indirect frame reads retained. Effect prefixes have no invented collision
; trailer.
dataStruct CastleBossFrameC7E63A: BossOamPose, {
  frame = {
    parts = [
      { x = -28, y = -16, tile_attributes = $1A40 },
      { x = -12, y = -16, tile_attributes = $1A42 },
      { x = -28, y = -32, tile_attributes = $1C20 },
      { x = -12, y = -32, tile_attributes = $1C22 },
      { x = 4, y = -32, tile_attributes = $1C24 },
      { x = -28, y = -48, tile_attributes = $1C00 },
      { x = -4, y = -48, tile_attributes = $1AAE },
      { x = -12, y = -48, tile_attributes = $1C02 },
      { x = -17, y = -10, tile_attributes = $1AA0 },
      { x = -16, y = -26, tile_attributes = $1A84 },
      { x = 4, y = -16, tile_attributes = $1A0C },
      { x = 20, y = -16, tile_attributes = $1A0E },
      { x = 4, y = -10, tile_attributes = $1A64 },
      { x = -4, y = -32, tile_attributes = $1CC8 },
      { x = 12, y = -32, tile_attributes = $1CCA },
      { x = -4, y = -16, tile_attributes = $1AE8 },
      { x = 12, y = -16, tile_attributes = $1AEA }
    ]
  },
  collision = {
    first_body = { half_extents = $0000 },
    target = { half_extents = $0000 },
    second_body = { half_extents = $0000 }
  }
}

; boss-frame; actual long-indirect frame reads retained. Effect prefixes have no invented collision
; trailer.
dataStruct CastleBossFrameC7E686: BossOamPose, {
  frame = {
    parts = [
      { x = -28, y = -32, tile_attributes = $1C4C },
      { x = -28, y = -16, tile_attributes = $1A6C },
      { x = -12, y = -32, tile_attributes = $1C4E },
      { x = -12, y = -16, tile_attributes = $1A6E },
      { x = 4, y = -32, tile_attributes = $1A8C },
      { x = 4, y = -16, tile_attributes = $1AAC },
      { x = 19, y = -16, tile_attributes = $1A46 },
      { x = 4, y = -36, tile_attributes = $1C24 },
      { x = -8, y = -48, tile_attributes = $1AAE },
      { x = -28, y = -48, tile_attributes = $1C2C },
      { x = -12, y = -48, tile_attributes = $1C2E },
      { x = -16, y = -42, tile_attributes = $1A66 },
      { x = -16, y = -26, tile_attributes = $1A86 },
      { x = -16, y = -10, tile_attributes = $1AA6 },
      { x = 4, y = -12, tile_attributes = $1A64 },
      { x = -6, y = -32, tile_attributes = $1CC0 },
      { x = 10, y = -32, tile_attributes = $1CC2 },
      { x = -6, y = -16, tile_attributes = $1AE0 },
      { x = 10, y = -16, tile_attributes = $1AE2 }
    ]
  },
  collision = {
    first_body = { half_extents = $0000 },
    target = { half_extents = $0000 },
    second_body = { half_extents = $1014, center = { x = -3, y = -15 } }
  }
}

; boss-frame; actual long-indirect frame reads retained. Effect prefixes have no invented collision
; trailer.
dataStruct CastleBossFrameC7E6DC: BossOamPose, {
  frame = {
    parts = [
      { x = -28, y = -32, tile_attributes = $1C4C },
      { x = -28, y = -16, tile_attributes = $1A6C },
      { x = -12, y = -33, tile_attributes = $1C4E },
      { x = -12, y = -17, tile_attributes = $1A6E },
      { x = 4, y = -32, tile_attributes = $1A8C },
      { x = 4, y = -16, tile_attributes = $1AAC },
      { x = 19, y = -16, tile_attributes = $1A46 },
      { x = 4, y = -37, tile_attributes = $1C24 },
      { x = -8, y = -49, tile_attributes = $1AAE },
      { x = -28, y = -48, tile_attributes = $1C2C },
      { x = -12, y = -49, tile_attributes = $1C2E },
      { x = -17, y = -42, tile_attributes = $1A66 },
      { x = -17, y = -26, tile_attributes = $1A86 },
      { x = -16, y = -10, tile_attributes = $1AA6 },
      { x = 3, y = -14, tile_attributes = $1A64 },
      { x = -7, y = -34, tile_attributes = $1CC0 },
      { x = 9, y = -34, tile_attributes = $1CC2 },
      { x = -7, y = -18, tile_attributes = $1AE0 },
      { x = 9, y = -18, tile_attributes = $1AE2 }
    ]
  },
  collision = {
    first_body = { half_extents = $0000 },
    target = { half_extents = $0000 },
    second_body = { half_extents = $1014, center = { x = -3, y = -15 } }
  }
}

; boss-frame; actual long-indirect frame reads retained. Effect prefixes have no invented collision
; trailer.
dataStruct CastleBossFrameC7E732: BossOamPose, {
  frame = {
    parts = [
      { x = -28, y = -48, tile_attributes = $1C00 },
      { x = -28, y = -32, tile_attributes = $1C20 },
      { x = -28, y = -16, tile_attributes = $1A40 },
      { x = -4, y = -47, tile_attributes = $1AAE },
      { x = -12, y = -47, tile_attributes = $1C02 },
      { x = -12, y = -31, tile_attributes = $1C22 },
      { x = -12, y = -15, tile_attributes = $1A42 },
      { x = 4, y = -16, tile_attributes = $1A0C },
      { x = 20, y = -16, tile_attributes = $1A0E },
      { x = 4, y = -32, tile_attributes = $1C4A },
      { x = -17, y = -10, tile_attributes = $1AA4 },
      { x = -17, y = -26, tile_attributes = $1A84 },
      { x = 4, y = -8, tile_attributes = $1A64 },
      { x = -4, y = -32, tile_attributes = $1CC0 },
      { x = 12, y = -32, tile_attributes = $1CC2 },
      { x = -4, y = -16, tile_attributes = $1AE0 },
      { x = 12, y = -16, tile_attributes = $1AE2 }
    ]
  },
  collision = {
    first_body = { half_extents = $0000 },
    target = { half_extents = $0000 },
    second_body = { half_extents = $1014, center = { x = -3, y = -15 } }
  }
}

; boss-frame; actual long-indirect frame reads retained. Effect prefixes have no invented collision
; trailer.
dataStruct CastleBossFrameC7E780: BossOamPose, {
  frame = {
    parts = [
      { x = -28, y = -48, tile_attributes = $1C00 },
      { x = -28, y = -32, tile_attributes = $1C20 },
      { x = -28, y = -16, tile_attributes = $1A40 },
      { x = -4, y = -47, tile_attributes = $1AAE },
      { x = -12, y = -47, tile_attributes = $1C02 },
      { x = -12, y = -31, tile_attributes = $1C22 },
      { x = -12, y = -15, tile_attributes = $1A42 },
      { x = 4, y = -32, tile_attributes = $1C4A },
      { x = 4, y = -16, tile_attributes = $1A0C },
      { x = 20, y = -16, tile_attributes = $1A0E },
      { x = -13, y = -24, tile_attributes = $1A84 },
      { x = -14, y = -8, tile_attributes = $1AA0 },
      { x = 7, y = -10, tile_attributes = $1A64 },
      { x = -2, y = -32, tile_attributes = $1CC0 },
      { x = 14, y = -32, tile_attributes = $1CC2 },
      { x = -2, y = -16, tile_attributes = $1AE0 },
      { x = 14, y = -16, tile_attributes = $1AE2 }
    ]
  },
  collision = {
    first_body = { half_extents = $0C14, center = { x = -4, y = -20 } },
    target = { half_extents = $0000 },
    second_body = { half_extents = $0000 }
  }
}

; boss-frame; actual long-indirect frame reads retained. Effect prefixes have no invented collision
; trailer.
dataStruct CastleBossFrameC7E7CE: BossOamPose, {
  frame = {
    parts = [
      { x = -28, y = -32, tile_attributes = $1C4C },
      { x = -12, y = -32, tile_attributes = $1C4E },
      { x = -12, y = -16, tile_attributes = $1A6E },
      { x = 4, y = -32, tile_attributes = $1A8C },
      { x = 4, y = -16, tile_attributes = $1AAC },
      { x = 19, y = -16, tile_attributes = $1A46 },
      { x = 4, y = -36, tile_attributes = $1C24 },
      { x = -8, y = -48, tile_attributes = $1AAE },
      { x = -28, y = -48, tile_attributes = $1C2C },
      { x = -12, y = -48, tile_attributes = $1C2E },
      { x = -28, y = -16, tile_attributes = $1A8E },
      { x = -18, y = -43, tile_attributes = $1A66 },
      { x = -18, y = -27, tile_attributes = $1A86 },
      { x = -18, y = -11, tile_attributes = $1AA6 },
      { x = 2, y = -16, tile_attributes = $1A64 },
      { x = -6, y = -32, tile_attributes = $1CC4 },
      { x = 10, y = -32, tile_attributes = $1CC6 },
      { x = -6, y = -16, tile_attributes = $1AE4 },
      { x = 10, y = -16, tile_attributes = $1AE6 }
    ]
  },
  collision = {
    first_body = { half_extents = $0000 },
    target = { half_extents = $0000 },
    second_body = { half_extents = $0C14, center = { x = -4, y = -19 } }
  }
}

dataStruct BossSpritePoseC7E824: BossOamPose, {
  frame = {
    parts = [
      { x = -28, y = -16, tile_attributes = $1A40 },
      { x = -12, y = -16, tile_attributes = $1A42 },
      { x = 4, y = -16, tile_attributes = $1A44 },
      { x = 20, y = -16, tile_attributes = $1A46 },
      { x = -28, y = -32, tile_attributes = $1C20 },
      { x = -12, y = -32, tile_attributes = $1C22 },
      { x = 4, y = -32, tile_attributes = $1C24 },
      { x = -28, y = -48, tile_attributes = $1C00 },
      { x = -4, y = -48, tile_attributes = $1AAE },
      { x = -12, y = -48, tile_attributes = $1C02 },
      { x = -15, y = -26, tile_attributes = $1A84 },
      { x = -16, y = -10, tile_attributes = $1AA0 }
    ]
  },
  collision = {
    first_body = { half_extents = $0000 },
    target = { half_extents = $0000 },
    second_body = { half_extents = $0000 }
  }
}

dataStruct BossSpritePoseC7E85C: BossOamPose, {
  frame = {
    parts = [
      { x = -28, y = -48, tile_attributes = $1C08 },
      { x = -28, y = -32, tile_attributes = $1C28 },
      { x = -28, y = -16, tile_attributes = $1A48 },
      { x = -12, y = -33, tile_attributes = $1C22 },
      { x = -12, y = -17, tile_attributes = $1A42 },
      { x = -4, y = -48, tile_attributes = $1AEC },
      { x = -12, y = -48, tile_attributes = $1C0A },
      { x = 4, y = -32, tile_attributes = $1C04 },
      { x = 4, y = -16, tile_attributes = $1A44 },
      { x = 20, y = -16, tile_attributes = $1A46 },
      { x = -16, y = -10, tile_attributes = $1AA2 },
      { x = -16, y = -26, tile_attributes = $1A84 }
    ]
  },
  collision = {
    first_body = { half_extents = $0000 },
    target = { half_extents = $0000 },
    second_body = { half_extents = $0000 }
  }
}

dataStruct BossSpritePoseC7E894: BossOamPose, {
  frame = {
    parts = [
      { x = -28, y = -48, tile_attributes = $1C08 },
      { x = -28, y = -32, tile_attributes = $1C28 },
      { x = -28, y = -16, tile_attributes = $1A48 },
      { x = -4, y = -48, tile_attributes = $1AEE },
      { x = -12, y = -34, tile_attributes = $1C22 },
      { x = -12, y = -18, tile_attributes = $1A42 },
      { x = -12, y = -48, tile_attributes = $1C2A },
      { x = 4, y = -32, tile_attributes = $1C06 },
      { x = 4, y = -16, tile_attributes = $1A26 },
      { x = 20, y = -16, tile_attributes = $1A46 },
      { x = -17, y = -10, tile_attributes = $1AA4 },
      { x = -17, y = -26, tile_attributes = $1A84 }
    ]
  },
  collision = {
    first_body = { half_extents = $0000 },
    target = { half_extents = $0000 },
    second_body = { half_extents = $0000 }
  }
}

dataStruct BossSpritePoseC7E8CC: BossOamPose, {
  frame = {
    parts = [
      { x = -28, y = -32, tile_attributes = $1C4C },
      { x = -12, y = -32, tile_attributes = $1C4E },
      { x = -12, y = -16, tile_attributes = $1A6E },
      { x = 4, y = -32, tile_attributes = $1A8C },
      { x = 4, y = -16, tile_attributes = $1AAC },
      { x = 19, y = -16, tile_attributes = $1A46 },
      { x = 4, y = -36, tile_attributes = $1C24 },
      { x = -8, y = -48, tile_attributes = $1AAE },
      { x = -28, y = -48, tile_attributes = $1C2C },
      { x = -12, y = -48, tile_attributes = $1C2E },
      { x = -28, y = -16, tile_attributes = $1A8E },
      { x = -18, y = -43, tile_attributes = $1A66 },
      { x = -18, y = -27, tile_attributes = $1A86 },
      { x = -18, y = -11, tile_attributes = $1AA6 }
    ]
  },
  collision = {
    first_body = { half_extents = $0000 },
    target = { half_extents = $0000 },
    second_body = { half_extents = $0000 }
  }
}

dataStruct BossSpritePoseC7E90C: BossOamPose, {
  frame = {
    parts = [
      { x = -28, y = -32, tile_attributes = $1C4C },
      { x = -12, y = -32, tile_attributes = $1C4E },
      { x = -12, y = -16, tile_attributes = $1A6E },
      { x = 4, y = -16, tile_attributes = $1AAC },
      { x = 19, y = -16, tile_attributes = $1A46 },
      { x = -8, y = -48, tile_attributes = $1AAE },
      { x = -28, y = -48, tile_attributes = $1C2C },
      { x = -12, y = -48, tile_attributes = $1C2E },
      { x = -28, y = -16, tile_attributes = $1A8E },
      { x = -8, y = -40, tile_attributes = $1C60 },
      { x = 8, y = -40, tile_attributes = $1C62 },
      { x = -8, y = -24, tile_attributes = $1C80 },
      { x = 8, y = -24, tile_attributes = $1C82 },
      { x = -18, y = -43, tile_attributes = $1A66 },
      { x = -18, y = -27, tile_attributes = $1A86 },
      { x = -18, y = -11, tile_attributes = $1AA6 }
    ]
  },
  collision = {
    first_body = { half_extents = $0000 },
    target = { half_extents = $0000 },
    second_body = { half_extents = $0000 }
  }
}

; boss-frame; actual long-indirect frame reads retained. Effect prefixes have no invented collision
; trailer.
dataStruct CastleBossFrameC7E954: BossOamPose, {
  frame = {
    parts = [
      { x = -16, y = -40, tile_attributes = $1C68 },
      { x = -16, y = -24, tile_attributes = $1A88 },
      { x = -16, y = -8, tile_attributes = $1CA8 },
      { x = 0, y = -40, tile_attributes = $1C6A },
      { x = 0, y = -24, tile_attributes = $1C8A },
      { x = 0, y = -8, tile_attributes = $1CAA }
    ]
  },
  collision = {
    first_body = { half_extents = $0000 },
    target = { half_extents = $201C, center = { x = 0, y = -16 } },
    second_body = { half_extents = $1010, center = { x = 0, y = -16 } }
  }
}

; boss-frame; actual long-indirect frame reads retained. Effect prefixes have no invented collision
; trailer.
dataStruct CastleBossFrameC7E978: BossOamPose, {
  frame = {
    parts = [
      { x = -16, y = -8, tile_attributes = $9C68 },
      { x = -16, y = -24, tile_attributes = $9A88 },
      { x = -16, y = -40, tile_attributes = $9CA8 },
      { x = 0, y = -8, tile_attributes = $9C6A },
      { x = 0, y = -24, tile_attributes = $9C8A },
      { x = 0, y = -40, tile_attributes = $9CAA }
    ]
  },
  collision = {
    first_body = { half_extents = $0000 },
    target = { half_extents = $1814, center = { x = 0, y = -16 } },
    second_body = { half_extents = $1010, center = { x = 0, y = -16 } }
  }
}

; boss-frame; actual long-indirect frame reads retained. Effect prefixes have no invented collision
; trailer.
dataStruct CastleBossFrameC7E99C: BossOamPose, {
  frame = {
    parts = [
      { x = -28, y = -16, tile_attributes = $1A40 },
      { x = -12, y = -16, tile_attributes = $1A42 },
      { x = 4, y = -16, tile_attributes = $1A44 },
      { x = 20, y = -16, tile_attributes = $1A46 },
      { x = -28, y = -32, tile_attributes = $1C20 },
      { x = -12, y = -32, tile_attributes = $1C22 },
      { x = 4, y = -32, tile_attributes = $1C24 },
      { x = -28, y = -48, tile_attributes = $1C00 },
      { x = -4, y = -48, tile_attributes = $1AAE },
      { x = -12, y = -48, tile_attributes = $1C02 },
      { x = -15, y = -26, tile_attributes = $1A84 },
      { x = -16, y = -10, tile_attributes = $1AA0 },
      { x = -2, y = -10, tile_attributes = $5A64 },
      { x = 10, y = -28, tile_attributes = $5CC0 },
      { x = -6, y = -28, tile_attributes = $5CC2 },
      { x = 10, y = -12, tile_attributes = $5AE0 },
      { x = -6, y = -12, tile_attributes = $5AE2 }
    ]
  },
  collision = {
    first_body = { half_extents = $1014, center = { x = -4, y = -16 } },
    target = { half_extents = $0000 },
    second_body = { half_extents = $0000 }
  }
}

; boss-frame; actual long-indirect frame reads retained. Effect prefixes have no invented collision
; trailer.
dataStruct CastleBossFrameC7E9EA: BossOamPose, {
  frame = {
    parts = [
      { x = -28, y = -48, tile_attributes = $1C08 },
      { x = -28, y = -32, tile_attributes = $1C28 },
      { x = -28, y = -16, tile_attributes = $1A48 },
      { x = -12, y = -33, tile_attributes = $1C22 },
      { x = -12, y = -17, tile_attributes = $1A42 },
      { x = -4, y = -48, tile_attributes = $1AEC },
      { x = -12, y = -48, tile_attributes = $1C0A },
      { x = 4, y = -32, tile_attributes = $1C04 },
      { x = 4, y = -16, tile_attributes = $1A44 },
      { x = 20, y = -16, tile_attributes = $1A46 },
      { x = -16, y = -10, tile_attributes = $1AA2 },
      { x = -16, y = -26, tile_attributes = $1A84 },
      { x = -1, y = -8, tile_attributes = $5A64 },
      { x = 10, y = -27, tile_attributes = $5CC0 },
      { x = -6, y = -27, tile_attributes = $5CC2 },
      { x = 10, y = -11, tile_attributes = $5AE0 },
      { x = -6, y = -11, tile_attributes = $5AE2 }
    ]
  },
  collision = {
    first_body = { half_extents = $1014, center = { x = -4, y = -16 } },
    target = { half_extents = $0000 },
    second_body = { half_extents = $0000 }
  }
}

; boss-frame; actual long-indirect frame reads retained. Effect prefixes have no invented collision
; trailer.
dataStruct CastleBossFrameC7EA38: BossOamPose, {
  frame = {
    parts = [
      { x = -28, y = -48, tile_attributes = $1C08 },
      { x = -28, y = -32, tile_attributes = $1C28 },
      { x = -28, y = -16, tile_attributes = $1A48 },
      { x = -4, y = -48, tile_attributes = $1AEE },
      { x = -12, y = -34, tile_attributes = $1C22 },
      { x = -12, y = -18, tile_attributes = $1A42 },
      { x = -12, y = -48, tile_attributes = $1C2A },
      { x = 4, y = -32, tile_attributes = $1C06 },
      { x = 4, y = -16, tile_attributes = $1A26 },
      { x = 20, y = -16, tile_attributes = $1A46 },
      { x = -17, y = -10, tile_attributes = $1AA4 },
      { x = -17, y = -26, tile_attributes = $1A84 },
      { x = 0, y = -6, tile_attributes = $5A64 },
      { x = 10, y = -26, tile_attributes = $5CC0 },
      { x = -6, y = -26, tile_attributes = $5CC2 },
      { x = 10, y = -10, tile_attributes = $5AE0 },
      { x = -6, y = -10, tile_attributes = $5AE2 }
    ]
  },
  collision = {
    first_body = { half_extents = $1014, center = { x = -4, y = -16 } },
    target = { half_extents = $0000 },
    second_body = { half_extents = $0000 }
  }
}

dataStruct BossSpritePoseC7EA86: BossOamPose, {
  frame = {
    parts = [
      { x = -28, y = -48, tile_attributes = $1C08 },
      { x = -28, y = -32, tile_attributes = $1C28 },
      { x = -28, y = -16, tile_attributes = $1A48 },
      { x = -12, y = -33, tile_attributes = $1C22 },
      { x = -12, y = -17, tile_attributes = $1A42 },
      { x = -4, y = -48, tile_attributes = $1AEC },
      { x = -12, y = -48, tile_attributes = $1C0A },
      { x = 4, y = -32, tile_attributes = $1C04 },
      { x = 4, y = -16, tile_attributes = $1A44 },
      { x = 20, y = -16, tile_attributes = $1A46 },
      { x = -16, y = -14, tile_attributes = $1AA2 },
      { x = -16, y = -30, tile_attributes = $1A84 },
      { x = -1, y = -8, tile_attributes = $5A64 },
      { x = 10, y = -27, tile_attributes = $5CC0 },
      { x = -6, y = -27, tile_attributes = $5CC2 },
      { x = 10, y = -11, tile_attributes = $5AE0 },
      { x = -6, y = -11, tile_attributes = $5AE2 }
    ]
  },
  collision = {
    first_body = { half_extents = $1014, center = { x = -4, y = -15 } },
    target = { half_extents = $0000 },
    second_body = { half_extents = $0000 }
  }
}

; boss-frame; actual long-indirect frame reads retained. Effect prefixes have no invented collision
; trailer.
dataStruct CastleBossFrameC7EAD4: BossOamPose, {
  frame = {
    parts = [
      { x = -28, y = -48, tile_attributes = $1C08 },
      { x = -28, y = -32, tile_attributes = $1C28 },
      { x = -28, y = -16, tile_attributes = $1A48 },
      { x = -4, y = -48, tile_attributes = $1AEE },
      { x = -12, y = -34, tile_attributes = $1C22 },
      { x = -12, y = -18, tile_attributes = $1A42 },
      { x = -12, y = -48, tile_attributes = $1C2A },
      { x = 4, y = -32, tile_attributes = $1C06 },
      { x = 4, y = -16, tile_attributes = $1A26 },
      { x = 20, y = -16, tile_attributes = $1A46 },
      { x = -18, y = -30, tile_attributes = $1A84 },
      { x = 0, y = -6, tile_attributes = $5A64 },
      { x = 10, y = -26, tile_attributes = $5CC0 },
      { x = -6, y = -26, tile_attributes = $5CC2 },
      { x = 10, y = -10, tile_attributes = $5AE0 },
      { x = -6, y = -10, tile_attributes = $5AE2 },
      { x = -18, y = -14, tile_attributes = $1AA2 }
    ]
  },
  collision = {
    first_body = { half_extents = $1014, center = { x = -4, y = -15 } },
    target = { half_extents = $0000 },
    second_body = { half_extents = $0000 }
  }
}

; boss-frame; actual long-indirect frame reads retained. Effect prefixes have no invented collision
; trailer.
dataStruct CastleBossFrameC7EB22: BossOamPose, {
  frame = {
    parts = [
      { x = -28, y = -48, tile_attributes = $1C08 },
      { x = -28, y = -32, tile_attributes = $1C28 },
      { x = -28, y = -16, tile_attributes = $1A8E },
      { x = -4, y = -48, tile_attributes = $1AEE },
      { x = -12, y = -34, tile_attributes = $1C22 },
      { x = -12, y = -18, tile_attributes = $1A42 },
      { x = -12, y = -48, tile_attributes = $1C2A },
      { x = 4, y = -32, tile_attributes = $1C06 },
      { x = 4, y = -16, tile_attributes = $1ACC },
      { x = 20, y = -16, tile_attributes = $1ACE },
      { x = -16, y = -30, tile_attributes = $1A84 },
      { x = -16, y = -14, tile_attributes = $1AA2 },
      { x = 0, y = -6, tile_attributes = $5A64 },
      { x = 10, y = -26, tile_attributes = $5CC0 },
      { x = -6, y = -26, tile_attributes = $5CC2 },
      { x = 10, y = -10, tile_attributes = $5AE0 },
      { x = -6, y = -10, tile_attributes = $5AE2 }
    ]
  },
  collision = {
    first_body = { half_extents = $1014, center = { x = -4, y = -15 } },
    target = { half_extents = $0000 },
    second_body = { half_extents = $0000 }
  }
}

; boss-frame; actual long-indirect frame reads retained. Effect prefixes have no invented collision
; trailer.
dataStruct CastleBossFrameC7EB70: BossOamPose, {
  frame = {
    parts = [
      { x = -28, y = -48, tile_attributes = $1C08 },
      { x = -28, y = -32, tile_attributes = $1C28 },
      { x = -12, y = -33, tile_attributes = $1C22 },
      { x = -12, y = -17, tile_attributes = $1A42 },
      { x = -4, y = -48, tile_attributes = $1AEC },
      { x = -12, y = -48, tile_attributes = $1C0A },
      { x = 4, y = -32, tile_attributes = $1C04 },
      { x = -28, y = -16, tile_attributes = $1A8E },
      { x = 4, y = -16, tile_attributes = $1ACC },
      { x = 20, y = -16, tile_attributes = $1ACE },
      { x = -16, y = -26, tile_attributes = $1A84 },
      { x = -16, y = -10, tile_attributes = $1AA2 },
      { x = -1, y = -8, tile_attributes = $5A64 },
      { x = 10, y = -27, tile_attributes = $5CC0 },
      { x = -6, y = -27, tile_attributes = $5CC2 },
      { x = 10, y = -11, tile_attributes = $5AE0 },
      { x = -6, y = -11, tile_attributes = $5AE2 }
    ]
  },
  collision = {
    first_body = { half_extents = $1014, center = { x = -4, y = -16 } },
    target = { half_extents = $0000 },
    second_body = { half_extents = $0000 }
  }
}

; Spikey Tiger pose; description unresolved. Exact source/cache/OAM parts verified, initial OBSEL=63
; conditional.
dataStruct CastleBossFrameC7EBBE: BossOamPose, {
  frame = {
    parts = [
      { x = -28, y = -48, tile_attributes = $1C08 },
      { x = -28, y = -32, tile_attributes = $1C28 },
      { x = -28, y = -16, tile_attributes = $1A48 },
      { x = -12, y = -33, tile_attributes = $1C22 },
      { x = -12, y = -17, tile_attributes = $1A42 },
      { x = -4, y = -48, tile_attributes = $1AEC },
      { x = -12, y = -48, tile_attributes = $1C0A },
      { x = 4, y = -32, tile_attributes = $1C04 },
      { x = 4, y = -16, tile_attributes = $1A44 },
      { x = 20, y = -16, tile_attributes = $1A46 },
      { x = -16, y = -14, tile_attributes = $1AA2 },
      { x = -16, y = -30, tile_attributes = $1A84 },
      { x = 5, y = -8, tile_attributes = $1A64 },
      { x = -6, y = -27, tile_attributes = $1CC0 },
      { x = 10, y = -27, tile_attributes = $1CC2 },
      { x = -6, y = -11, tile_attributes = $1AE0 },
      { x = 10, y = -11, tile_attributes = $1AE2 }
    ]
  },
  collision = {
    first_body = { half_extents = $0C14, center = { x = -4, y = -19 } },
    target = { half_extents = $0000 },
    second_body = { half_extents = $0000 }
  }
}

dataStruct BossSpritePoseC7EC0C: BossOamPose, {
  frame = {
    parts = [
      { x = -28, y = -48, tile_attributes = $1C08 },
      { x = -28, y = -32, tile_attributes = $1C28 },
      { x = -28, y = -16, tile_attributes = $1A48 },
      { x = -4, y = -48, tile_attributes = $1AEE },
      { x = -12, y = -34, tile_attributes = $1C22 },
      { x = -12, y = -18, tile_attributes = $1A42 },
      { x = -12, y = -48, tile_attributes = $1C2A },
      { x = 4, y = -32, tile_attributes = $1C06 },
      { x = 4, y = -16, tile_attributes = $1A26 },
      { x = 20, y = -16, tile_attributes = $1A46 },
      { x = -18, y = -30, tile_attributes = $1A84 },
      { x = 4, y = -6, tile_attributes = $1A64 },
      { x = -6, y = -26, tile_attributes = $1CC0 },
      { x = 10, y = -26, tile_attributes = $1CC2 },
      { x = -6, y = -10, tile_attributes = $1AE0 },
      { x = 10, y = -10, tile_attributes = $1AE2 },
      { x = -18, y = -14, tile_attributes = $1AA2 }
    ]
  },
  collision = {
    first_body = { half_extents = $0C14, center = { x = -4, y = -20 } },
    target = { half_extents = $0000 },
    second_body = { half_extents = $0000 }
  }
}

; Spikey Tiger pose; description unresolved. Exact source/cache/OAM parts verified, initial OBSEL=63
; conditional.
dataStruct CastleBossFrameC7EC5A: BossOamPose, {
  frame = {
    parts = [
      { x = -28, y = -48, tile_attributes = $1C08 },
      { x = -28, y = -32, tile_attributes = $1C28 },
      { x = -28, y = -16, tile_attributes = $1A8E },
      { x = -4, y = -48, tile_attributes = $1AEE },
      { x = -12, y = -34, tile_attributes = $1C22 },
      { x = -12, y = -18, tile_attributes = $1A42 },
      { x = -12, y = -48, tile_attributes = $1C2A },
      { x = 4, y = -32, tile_attributes = $1C06 },
      { x = 4, y = -16, tile_attributes = $1ACC },
      { x = 20, y = -16, tile_attributes = $1ACE },
      { x = -16, y = -30, tile_attributes = $1A84 },
      { x = -16, y = -14, tile_attributes = $1AA2 },
      { x = 4, y = -6, tile_attributes = $1A64 },
      { x = -6, y = -26, tile_attributes = $1CC0 },
      { x = 10, y = -26, tile_attributes = $1CC2 },
      { x = -6, y = -10, tile_attributes = $1AE0 },
      { x = 10, y = -10, tile_attributes = $1AE2 }
    ]
  },
  collision = {
    first_body = { half_extents = $0C14, center = { x = -3, y = -19 } },
    target = { half_extents = $0000 },
    second_body = { half_extents = $0000 }
  }
}

; Spikey Tiger pose; description unresolved. Exact source/cache/OAM parts verified, initial OBSEL=63
; conditional.
dataStruct CastleBossFrameC7ECA8: BossOamPose, {
  frame = {
    parts = [
      { x = -28, y = -48, tile_attributes = $1C08 },
      { x = -28, y = -32, tile_attributes = $1C28 },
      { x = -12, y = -33, tile_attributes = $1C22 },
      { x = -12, y = -17, tile_attributes = $1A42 },
      { x = -4, y = -48, tile_attributes = $1AEC },
      { x = -12, y = -48, tile_attributes = $1C0A },
      { x = 4, y = -32, tile_attributes = $1C04 },
      { x = -28, y = -16, tile_attributes = $1A8E },
      { x = 4, y = -16, tile_attributes = $1ACC },
      { x = 20, y = -16, tile_attributes = $1ACE },
      { x = -16, y = -26, tile_attributes = $1A84 },
      { x = -16, y = -10, tile_attributes = $1AA2 },
      { x = 5, y = -8, tile_attributes = $1A64 },
      { x = -6, y = -27, tile_attributes = $1CC0 },
      { x = 10, y = -27, tile_attributes = $1CC2 },
      { x = -6, y = -11, tile_attributes = $1AE0 },
      { x = 10, y = -11, tile_attributes = $1AE2 }
    ]
  },
  collision = {
    first_body = { half_extents = $0C14, center = { x = -4, y = -20 } },
    target = { half_extents = $0000 },
    second_body = { half_extents = $0000 }
  }
}

; Spikey Tiger pose; description unresolved. Exact source/cache/OAM parts verified, initial OBSEL=63
; conditional.
dataStruct CastleBossFrameC7ECF6: BossOamPose, {
  frame = {
    parts = [
      { x = -28, y = -16, tile_attributes = $1A40 },
      { x = -12, y = -16, tile_attributes = $1A42 },
      { x = 4, y = -16, tile_attributes = $1A44 },
      { x = 20, y = -16, tile_attributes = $1A46 },
      { x = -28, y = -32, tile_attributes = $1C20 },
      { x = -12, y = -32, tile_attributes = $1C22 },
      { x = 4, y = -32, tile_attributes = $1C24 },
      { x = -28, y = -48, tile_attributes = $1C00 },
      { x = -4, y = -48, tile_attributes = $1AAE },
      { x = -12, y = -48, tile_attributes = $1C02 },
      { x = -14, y = -26, tile_attributes = $1A84 },
      { x = -15, y = -10, tile_attributes = $1AA0 },
      { x = -6, y = -29, tile_attributes = $1CC0 },
      { x = 10, y = -29, tile_attributes = $1CC2 },
      { x = -6, y = -13, tile_attributes = $1AE0 },
      { x = 10, y = -13, tile_attributes = $1AE2 },
      { x = -12, y = -16, tile_attributes = $5B04 },
      { x = 20, y = -16, tile_attributes = $1B04 }
    ]
  },
  collision = {
    first_body = { half_extents = $0C14, center = { x = -3, y = -20 } },
    target = { half_extents = $0000 },
    second_body = { half_extents = $0000 }
  }
}

; Spikey Tiger pose; description unresolved. Exact source/cache/OAM parts verified, initial OBSEL=63
; conditional.
dataStruct CastleBossFrameC7ED48: BossOamPose, {
  frame = {
    parts = [
      { x = -28, y = -48, tile_attributes = $1C08 },
      { x = -28, y = -32, tile_attributes = $1C28 },
      { x = -28, y = -16, tile_attributes = $1A48 },
      { x = -12, y = -33, tile_attributes = $1C22 },
      { x = -12, y = -17, tile_attributes = $1A42 },
      { x = -4, y = -48, tile_attributes = $1AEC },
      { x = -12, y = -48, tile_attributes = $1C0A },
      { x = 4, y = -32, tile_attributes = $1C04 },
      { x = 4, y = -16, tile_attributes = $1A44 },
      { x = 20, y = -16, tile_attributes = $1A46 },
      { x = -16, y = -10, tile_attributes = $1AA2 },
      { x = -16, y = -26, tile_attributes = $1A84 },
      { x = -6, y = -27, tile_attributes = $1CC0 },
      { x = 10, y = -27, tile_attributes = $1CC2 },
      { x = -6, y = -11, tile_attributes = $1AE0 },
      { x = 10, y = -11, tile_attributes = $1AE2 }
    ]
  },
  collision = {
    first_body = { half_extents = $0C14, center = { x = -4, y = -20 } },
    target = { half_extents = $0000 },
    second_body = { half_extents = $0000 }
  }
}

; boss-frame; actual long-indirect frame reads retained. Effect prefixes have no invented collision
; trailer.
dataStruct CastleBossFrameC7ED92: BossOamPose, {
  frame = {
    parts = [
      { x = -28, y = -48, tile_attributes = $1C08 },
      { x = -28, y = -32, tile_attributes = $1C28 },
      { x = -28, y = -16, tile_attributes = $1A48 },
      { x = -4, y = -48, tile_attributes = $1AEE },
      { x = -12, y = -34, tile_attributes = $1C22 },
      { x = -12, y = -18, tile_attributes = $1A42 },
      { x = -12, y = -48, tile_attributes = $1C2A },
      { x = 4, y = -32, tile_attributes = $1C06 },
      { x = 4, y = -16, tile_attributes = $1A26 },
      { x = 20, y = -16, tile_attributes = $1A46 },
      { x = -18, y = -10, tile_attributes = $1AA4 },
      { x = -18, y = -26, tile_attributes = $1A84 },
      { x = -6, y = -25, tile_attributes = $1CC0 },
      { x = 10, y = -25, tile_attributes = $1CC2 },
      { x = -6, y = -9, tile_attributes = $1AE0 },
      { x = 10, y = -9, tile_attributes = $1AE2 },
      { x = -12, y = -16, tile_attributes = $5B00 },
      { x = 20, y = -16, tile_attributes = $1B00 }
    ]
  },
  collision = {
    first_body = { half_extents = $0C14, center = { x = -3, y = -20 } },
    target = { half_extents = $0000 },
    second_body = { half_extents = $0000 }
  }
}

; Spikey Tiger pose; description unresolved. Exact source/cache/OAM parts verified, initial OBSEL=63
; conditional.
dataStruct CastleBossFrameC7EDE4: BossOamPose, {
  frame = {
    parts = [
      { x = -28, y = -48, tile_attributes = $1C08 },
      { x = -28, y = -32, tile_attributes = $1C28 },
      { x = -28, y = -16, tile_attributes = $1A48 },
      { x = -12, y = -33, tile_attributes = $1C22 },
      { x = -12, y = -17, tile_attributes = $1A42 },
      { x = -4, y = -48, tile_attributes = $1AEC },
      { x = -12, y = -48, tile_attributes = $1C0A },
      { x = 4, y = -32, tile_attributes = $1C04 },
      { x = 4, y = -16, tile_attributes = $1A44 },
      { x = 20, y = -16, tile_attributes = $1A46 },
      { x = -16, y = -10, tile_attributes = $1AA2 },
      { x = -16, y = -26, tile_attributes = $1A84 },
      { x = -6, y = -27, tile_attributes = $1CC0 },
      { x = 10, y = -27, tile_attributes = $1CC2 },
      { x = -6, y = -11, tile_attributes = $1AE0 },
      { x = 10, y = -11, tile_attributes = $1AE2 },
      { x = -12, y = -16, tile_attributes = $5B02 },
      { x = 20, y = -16, tile_attributes = $1B02 }
    ]
  },
  collision = {
    first_body = { half_extents = $0C14, center = { x = -3, y = -20 } },
    target = { half_extents = $0000 },
    second_body = { half_extents = $0000 }
  }
}

dataStruct BossBackgroundPoseC7EE36: BossBackgroundPose, {
  geometry = {
    origin_x = -64,
    origin_y = -64,
    rectangles = [{ x = 0, y = 0, width = 16, height = 16, tilemap_pointer = (BossBackgroundTilemapC15A25 & $FFFF) }]
  },
  collision = {
    first_body = { half_extents = $4040, center = { x = 0, y = 0 } },
    target = { half_extents = $0000 },
    second_body = { half_extents = $0000 }
  }
}

dataStruct BossBackgroundPoseC7EE4A: BossBackgroundPose, {
  geometry = {
    origin_x = -64,
    origin_y = -64,
    rectangles = [{ x = 0, y = 0, width = 16, height = 16, tilemap_pointer = (BossBackgroundTilemapC15AD2 & $FFFF) }]
  },
  collision = {
    first_body = { half_extents = $4040, center = { x = 0, y = 0 } },
    target = { half_extents = $0000 },
    second_body = { half_extents = $0000 }
  }
}

dataStruct BossBackgroundPoseC7EE5E: BossBackgroundPose, {
  geometry = {
    origin_x = -64,
    origin_y = -64,
    rectangles = [{ x = 0, y = 0, width = 16, height = 16, tilemap_pointer = (BossBackgroundTilemapC15B77 & $FFFF) }]
  },
  collision = {
    first_body = { half_extents = $4040, center = { x = 0, y = 0 } },
    target = { half_extents = $0000 },
    second_body = { half_extents = $0000 }
  }
}

dataStruct BossBackgroundPoseC7EE72: BossBackgroundPose, {
  geometry = {
    origin_x = -24,
    origin_y = -24,
    rectangles = [
      { x = 0, y = 0, width = 16, height = 16, tilemap_pointer = (BossBackgroundTilemapC15DE8 & $FFFF) },
      { x = 0, y = 0, width = 7, height = 5, tilemap_pointer = (BossBackgroundTilemapC15C78 & $FFFF) }
    ]
  },
  collision = {
    first_body = { half_extents = $0000 },
    target = { half_extents = $0000 },
    second_body = { half_extents = $0000 }
  }
}

dataStruct BossBackgroundPoseC7EE8A: BossBackgroundPose, {
  geometry = {
    origin_x = -12,
    origin_y = -6,
    rectangles = [
      { x = 0, y = 0, width = 16, height = 16, tilemap_pointer = (BossBackgroundTilemapC15DE8 & $FFFF) },
      { x = 0, y = 0, width = 3, height = 2, tilemap_pointer = (BossBackgroundTilemapC15C9C & $FFFF) }
    ]
  },
  collision = {
    first_body = { half_extents = $0000 },
    target = { half_extents = $0000 },
    second_body = { half_extents = $0000 }
  }
}

dataStruct BossBackgroundPoseC7EEA2: BossBackgroundPose, {
  geometry = {
    origin_x = -16,
    origin_y = -10,
    rectangles = [
      { x = 0, y = 0, width = 16, height = 16, tilemap_pointer = (BossBackgroundTilemapC15DE8 & $FFFF) },
      { x = 0, y = 0, width = 4, height = 2, tilemap_pointer = (BossBackgroundTilemapC15CA3 & $FFFF) }
    ]
  },
  collision = {
    first_body = { half_extents = $0000 },
    target = { half_extents = $0000 },
    second_body = { half_extents = $0000 }
  }
}

dataStruct BossBackgroundPoseC7EEBA: BossBackgroundPose, {
  geometry = {
    origin_x = -14,
    origin_y = -12,
    rectangles = [
      { x = 0, y = 0, width = 16, height = 16, tilemap_pointer = (BossBackgroundTilemapC15DE8 & $FFFF) },
      { x = 0, y = 0, width = 4, height = 3, tilemap_pointer = (BossBackgroundTilemapC15CAC & $FFFF) }
    ]
  },
  collision = {
    first_body = { half_extents = $0000 },
    target = { half_extents = $0000 },
    second_body = { half_extents = $0000 }
  }
}

dataStruct BossBackgroundPoseC7EED2: BossBackgroundPose, {
  geometry = {
    origin_x = -10,
    origin_y = -18,
    rectangles = [
      { x = 0, y = 0, width = 16, height = 16, tilemap_pointer = (BossBackgroundTilemapC15DE8 & $FFFF) },
      { x = 0, y = 0, width = 4, height = 2, tilemap_pointer = (BossBackgroundTilemapC15CB9 & $FFFF) }
    ]
  },
  collision = {
    first_body = { half_extents = $0000 },
    target = { half_extents = $0000 },
    second_body = { half_extents = $0000 }
  }
}

dataStruct BossBackgroundPoseC7EEEA: BossBackgroundPose, {
  geometry = {
    origin_x = -14,
    origin_y = -10,
    rectangles = [
      { x = 0, y = 0, width = 16, height = 16, tilemap_pointer = (BossBackgroundTilemapC15DE8 & $FFFF) },
      { x = 0, y = 0, width = 4, height = 2, tilemap_pointer = (BossBackgroundTilemapC15CC2 & $FFFF) }
    ]
  },
  collision = {
    first_body = { half_extents = $0000 },
    target = { half_extents = $0000 },
    second_body = { half_extents = $0000 }
  }
}

dataStruct BossBackgroundPoseC7EF02: BossBackgroundPose, {
  geometry = {
    origin_x = -12,
    origin_y = -6,
    rectangles = [
      { x = 0, y = 0, width = 16, height = 16, tilemap_pointer = (BossBackgroundTilemapC15DE8 & $FFFF) },
      { x = 0, y = 0, width = 3, height = 2, tilemap_pointer = (BossBackgroundTilemapC15CCB & $FFFF) }
    ]
  },
  collision = {
    first_body = { half_extents = $0000 },
    target = { half_extents = $0000 },
    second_body = { half_extents = $0000 }
  }
}

dataStruct BossBackgroundPoseC7EF1A: BossBackgroundPose, {
  geometry = {
    origin_x = -12,
    origin_y = -7,
    rectangles = [
      { x = 0, y = 0, width = 16, height = 16, tilemap_pointer = (BossBackgroundTilemapC15DE8 & $FFFF) },
      { x = 0, y = 0, width = 3, height = 2, tilemap_pointer = (BossBackgroundTilemapC15CD2 & $FFFF) }
    ]
  },
  collision = {
    first_body = { half_extents = $0000 },
    target = { half_extents = $0000 },
    second_body = { half_extents = $0000 }
  }
}

dataStruct BossBackgroundPoseC7EF32: BossBackgroundPose, {
  geometry = {
    origin_x = -48,
    origin_y = -32,
    rectangles = [
      { x = 0, y = 0, width = 16, height = 16, tilemap_pointer = (BossBackgroundTilemapC15DE8 & $FFFF) },
      { x = 0, y = 0, width = 12, height = 6, tilemap_pointer = (BossBackgroundTilemapC15CD9 & $FFFF) }
    ]
  },
  collision = {
    first_body = { half_extents = $0000 },
    target = { half_extents = $0000 },
    second_body = { half_extents = $0000 }
  }
}

dataStruct BossBackgroundPoseC7EF4A: BossBackgroundPose, {
  geometry = {
    origin_x = -48,
    origin_y = -24,
    rectangles = [
      { x = 0, y = 0, width = 16, height = 16, tilemap_pointer = (BossBackgroundTilemapC15DE8 & $FFFF) },
      { x = 0, y = 0, width = 12, height = 6, tilemap_pointer = (BossBackgroundTilemapC15D22 & $FFFF) }
    ]
  },
  collision = {
    first_body = { half_extents = $0000 },
    target = { half_extents = $0000 },
    second_body = { half_extents = $0000 }
  }
}

dataStruct BossBackgroundPoseC7EF62: BossBackgroundPose, {
  geometry = {
    origin_x = -56,
    origin_y = -48,
    rectangles = [
      { x = 0, y = 0, width = 16, height = 16, tilemap_pointer = (BossBackgroundTilemapC15DE8 & $FFFF) },
      { x = 0, y = 0, width = 15, height = 9, tilemap_pointer = (BossBackgroundTilemapC15D60 & $FFFF) }
    ]
  },
  collision = {
    first_body = { half_extents = $0000 },
    target = { half_extents = $0000 },
    second_body = { half_extents = $0000 }
  }
}

dataStruct BossBackgroundPoseC7EF7A: BossBackgroundPose, {
  geometry = {
    origin_x = -56,
    origin_y = -48,
    rectangles = [{ x = 0, y = 0, width = 16, height = 16, tilemap_pointer = (BossBackgroundTilemapC15DE8 & $FFFF) }]
  },
  collision = {
    first_body = { half_extents = $0000 },
    target = { half_extents = $0000 },
    second_body = { half_extents = $0000 }
  }
}

  ; Wall Face OAM frame. 4 stored parts, selected by boss animations $118, $119, $11A. Linked eye
  ; overlays match this frame.

dataStruct WallBossOamFrameC7EF8C: NormalOamFrame, {
  parts = [
    { x = 24, y = -16, tile_attributes = $4C28 },
    { x = 8, y = -16, tile_attributes = $4C2A },
    { x = 24, y = 0, tile_attributes = $4C2C },
    { x = 8, y = 0, tile_attributes = $4C2E }
  ]
}

dataStruct WallBossOamFrameC7EF8CCollision: BossCollisionSlots, {
  first_body = { half_extents = $0808, center = { x = 16, y = 0 } },
  target = { half_extents = $0000 },
  second_body = { half_extents = $0000 }
}

; Wall Face OAM frame. 2 stored parts, selected by boss animations $119, $11A, $12E. Linked eye
; overlays match this frame.
dataStruct WallBossOamFrameC7EFA6: NormalOamFrame, {
  parts = [
    { x = 8, y = -5, tile_attributes = $4C42 },
    { x = 24, y = -5, tile_attributes = $4C40 }
  ]
}

dataStruct WallBossOamFrameC7EFA6Collision: BossCollisionSlots, {
  first_body = { half_extents = $0808, center = { x = 16, y = 0 } },
  target = { half_extents = $0000 },
  second_body = { half_extents = $0000 }
}

; Wall Face OAM frame. 1 stored part, selected by boss animations $11B, $11C, $11D.
dataStruct WallBossOamFrameC7EFB8: NormalOamFrame, { parts = [{ x = -6, y = -24, tile_attributes = $0C20 }] }

; Wall Face OAM frame. 1 stored part, selected by boss animations $11C, $11D.
dataStruct WallBossOamFrameC7EFBE: NormalOamFrame, { parts = [{ x = -6, y = -24, tile_attributes = $0C22 }] }

; Wall Face OAM frame. 1 stored part, selected by boss animations $11C, $11D.
dataStruct WallBossOamFrameC7EFC4: NormalOamFrame, { parts = [{ x = -6, y = -24, tile_attributes = $0C24 }] }

; Wall Face OAM frame. 1 stored part, selected by boss animations $11C, $11D.
dataStruct WallBossOamFrameC7EFCA: NormalOamFrame, { parts = [{ x = -6, y = -24, tile_attributes = $0C26 }] }

; Wall Face OAM frame. 3 stored parts, selected by boss animations $11E, $120, $122, $123, $12F.
dataStruct WallBossOamFrameC7EFD0: NormalOamFrame, {
  parts = [
    { x = -8, y = -16, tile_attributes = $1A44 },
    { x = -8, y = 0, tile_attributes = $9A44 },
    { x = -8, y = -8, tile_attributes = $1A48 }
  ]
}

dataStruct WallBossOamFrameC7EFD0Collision: BossCollisionSlots, {
  first_body = { half_extents = $1008, center = { x = 0, y = 0 } },
  target = { half_extents = $0000 },
  second_body = { half_extents = $0000 }
}

; Wall Face OAM frame. 2 stored parts, selected by boss animations $11F, $120, $12D, $12F.
dataStruct WallBossOamFrameC7EFE6: NormalOamFrame, {
  parts = [
    { x = -8, y = -16, tile_attributes = $1A46 },
    { x = -8, y = 0, tile_attributes = $9A46 }
  ]
}

dataStruct WallBossOamFrameC7EFE6Collision: BossCollisionSlots, {
  first_body = { half_extents = $1008, center = { x = 0, y = 0 } },
  target = { half_extents = $0000 },
  second_body = { half_extents = $0000 }
}

; Wall Face OAM frame. 2 stored parts, selected by boss animations $11F, $121, $12F.
dataStruct WallBossOamFrameC7EFF8: NormalOamFrame, {
  parts = [
    { x = -8, y = -16, tile_attributes = $1A88 },
    { x = -8, y = 0, tile_attributes = $9A88 }
  ]
}

dataStruct WallBossOamFrameC7EFF8Collision: BossCollisionSlots, {
  first_body = { half_extents = $0000 },
  target = { half_extents = $0000 },
  second_body = { half_extents = $0000 }
}

dataStruct BossSpritePoseC7F008: BossOamPose, {
  frame = {
    parts = [
      { x = -8, y = -16, tile_attributes = $1A44 },
      { x = -8, y = 0, tile_attributes = $9A44 },
      { x = -8, y = -8, tile_attributes = $1A4A }
    ]
  },
  collision = {
    first_body = { half_extents = $0000 },
    target = { half_extents = $0000 },
    second_body = { half_extents = $0000 }
  }
}

dataStruct BossSpritePoseC7F01C: BossOamPose, {
  frame = {
    parts = [
      { x = -8, y = -16, tile_attributes = $1A44 },
      { x = -8, y = 0, tile_attributes = $9A44 },
      { x = -8, y = -8, tile_attributes = $1A4C }
    ]
  },
  collision = {
    first_body = { half_extents = $0000 },
    target = { half_extents = $0000 },
    second_body = { half_extents = $0000 }
  }
}

dataStruct BossSpritePartsC7F030: NormalOamFrame, { parts = [{ x = -18, y = -11, tile_attributes = $1E4E }] }

dataStruct BossSpritePartsC7F036: NormalOamFrame, {
  parts = [
    { x = -18, y = -11, tile_attributes = $1E4E },
    { x = -1, y = -14, tile_attributes = $5E4E }
  ]
}

dataStruct BossSpritePartsC7F040: NormalOamFrame, {
  parts = [
    { x = -18, y = -11, tile_attributes = $1E4E },
    { x = -1, y = -14, tile_attributes = $5E4E },
    { x = -10, y = -17, tile_attributes = $1E4E }
  ]
}

dataStruct BossSpritePartsC7F04E: NormalOamFrame, {
  parts = [
    { x = -18, y = -11, tile_attributes = $1E4E },
    { x = -1, y = -14, tile_attributes = $5E4E },
    { x = -10, y = -17, tile_attributes = $1E4E },
    { x = -20, y = -25, tile_attributes = $1E4E }
  ]
}

dataStruct BossSpritePartsC7F060: NormalOamFrame, {
  parts = [
    { x = -18, y = -11, tile_attributes = $1E4E },
    { x = -1, y = -14, tile_attributes = $5E4E },
    { x = -10, y = -17, tile_attributes = $1E4E },
    { x = -20, y = -25, tile_attributes = $1E4E },
    { x = 2, y = -26, tile_attributes = $1E4E }
  ]
}

dataStruct BossSpritePartsC7F076: NormalOamFrame, {
  parts = [
    { x = -24, y = -32, tile_attributes = $1E82 },
    { x = -8, y = -32, tile_attributes = $1E84 },
    { x = 8, y = -32, tile_attributes = $1E86 }
  ]
}

dataStruct BossSpritePartsC7F084: NormalOamFrame, {
  parts = [
    { x = -24, y = -24, tile_attributes = $1E6C },
    { x = -8, y = -24, tile_attributes = $1E6E },
    { x = 8, y = -24, tile_attributes = $1E80 }
  ]
}

dataStruct BossSpritePartsC7F092: NormalOamFrame, {
  parts = [
    { x = -24, y = -26, tile_attributes = $1E66 },
    { x = -8, y = -25, tile_attributes = $1E68 },
    { x = 8, y = -26, tile_attributes = $1E6A }
  ]
}

dataStruct BossSpritePartsC7F0A0: NormalOamFrame, {
  parts = [
    { x = -24, y = -34, tile_attributes = $9E6C },
    { x = -8, y = -34, tile_attributes = $9E6E },
    { x = 8, y = -34, tile_attributes = $9E80 }
  ]
}

dataStruct BossSpritePartsC7F0AE: NormalOamFrame, {
  parts = [
    { x = -24, y = -32, tile_attributes = $9E66 },
    { x = -8, y = -33, tile_attributes = $9E68 },
    { x = 8, y = -32, tile_attributes = $9E6A }
  ]
}

dataStruct BossSpritePartsC7F0BC: NormalOamFrame, {
  parts = [
    { x = -12, y = 0, tile_attributes = $1E60 },
    { x = -4, y = -16, tile_attributes = $5E60 },
    { x = 6, y = -32, tile_attributes = $1E60 },
    { x = -28, y = -20, tile_attributes = $5E60 }
  ]
}

dataStruct BossSpritePartsC7F0CE: NormalOamFrame, {
  parts = [
    { x = -4, y = -8, tile_attributes = $5E60 },
    { x = 6, y = -16, tile_attributes = $1E60 },
    { x = -28, y = -12, tile_attributes = $5E60 },
    { x = -32, y = -6, tile_attributes = $1E62 },
    { x = -16, y = -3, tile_attributes = $1E62 },
    { x = 0, y = -6, tile_attributes = $5E62 }
  ]
}

dataStruct BossSpritePartsC7F0E8: NormalOamFrame, {
  parts = [
    { x = -4, y = 0, tile_attributes = $5E60 },
    { x = 6, y = -8, tile_attributes = $1E60 },
    { x = -28, y = -4, tile_attributes = $5E60 },
    { x = -38, y = -10, tile_attributes = $5E64 },
    { x = -16, y = -14, tile_attributes = $5E64 },
    { x = 4, y = 0, tile_attributes = $1E64 }
  ]
}

dataStruct BossSpritePartsC7F102: NormalOamFrame, {
  parts = [
    { x = 6, y = -4, tile_attributes = $1E60 },
    { x = -4, y = -8, tile_attributes = $1E62 },
    { x = -19, y = -15, tile_attributes = $1E62 },
    { x = 11, y = -15, tile_attributes = $1E62 },
    { x = -28, y = 0, tile_attributes = $1E62 },
    { x = -14, y = -4, tile_attributes = $1E62 },
    { x = -40, y = -12, tile_attributes = $5E62 }
  ]
}

dataStruct BossSpritePartsC7F120: NormalOamFrame, {
  parts = [
    { x = 6, y = -4, tile_attributes = $1E62 },
    { x = 21, y = -8, tile_attributes = $1E62 },
    { x = -28, y = -8, tile_attributes = $1E62 },
    { x = -14, y = -12, tile_attributes = $1E62 },
    { x = -41, y = -12, tile_attributes = $1E62 },
    { x = 20, y = -18, tile_attributes = $1E64 },
    { x = 4, y = -22, tile_attributes = $5E64 },
    { x = -44, y = -23, tile_attributes = $5E64 },
    { x = -15, y = -23, tile_attributes = $1E64 }
  ]
}

dataStruct BossSpritePartsC7F146: NormalOamFrame, {
  parts = [
    { x = -10, y = -13, tile_attributes = $5E62 },
    { x = 22, y = -13, tile_attributes = $1E62 },
    { x = 6, y = -8, tile_attributes = $1E64 },
    { x = -48, y = -8, tile_attributes = $5E64 },
    { x = -48, y = -19, tile_attributes = $5E64 },
    { x = -29, y = -14, tile_attributes = $1E64 },
    { x = -10, y = -21, tile_attributes = $1E64 }
  ]
}

dataStruct BossSpritePartsC7F164: NormalOamFrame, {
  parts = [
    { x = -18, y = -6, tile_attributes = $5E64 },
    { x = -7, y = -16, tile_attributes = $1E64 },
    { x = 6, y = -5, tile_attributes = $1E64 },
    { x = 28, y = -6, tile_attributes = $1E64 },
    { x = -48, y = 2, tile_attributes = $1E64 }
  ]
}

dataStruct BossSpritePartsC7F17A: NormalOamFrame, {
  parts = [
    { x = -20, y = 0, tile_attributes = $1E64 },
    { x = 5, y = 0, tile_attributes = $1E64 },
    { x = 28, y = 0, tile_attributes = $5E64 },
    { x = -7, y = -8, tile_attributes = $5E64 }
  ]
}

; Wall Face background frame. 28x11 at (0,0) from $C15E09, 4x4 at (7,6) from $C16072. Origin
; (-112,-48) pixels.
dataStruct WallBossBackgroundFrameC7F18C: BossBackgroundFrame, {
  origin_x = -112, origin_y = -48,
  rectangles = [
    { x = 0, y = 0, width = 28, height = 11, tilemap_pointer = (WallBossTilemapC15E09 & $FFFF) },
    { x = 7, y = 6, width = 4, height = 4, tilemap_pointer = (WallBossTilemapC16072 & $FFFF) }
  ]
}

; Wall Face background frame. 28x11 at (0,0) from $C15E09, 4x4 at (7,6) from $C16093. Origin
; (-112,-48) pixels.
dataStruct WallBossBackgroundFrameC7F19E: BossBackgroundFrame, {
  origin_x = -112, origin_y = -48,
  rectangles = [
    { x = 0, y = 0, width = 28, height = 11, tilemap_pointer = (WallBossTilemapC15E09 & $FFFF) },
    { x = 7, y = 6, width = 4, height = 4, tilemap_pointer = (WallBossTilemapC16093 & $FFFF) }
  ]
}

; Wall Face background frame. 28x11 at (0,0) from $C15E09, 4x4 at (7,6) from $C160B4. Origin
; (-112,-48) pixels.
dataStruct WallBossBackgroundFrameC7F1B0: BossBackgroundFrame, {
  origin_x = -112, origin_y = -48,
  rectangles = [
    { x = 0, y = 0, width = 28, height = 11, tilemap_pointer = (WallBossTilemapC15E09 & $FFFF) },
    { x = 7, y = 6, width = 4, height = 4, tilemap_pointer = (WallBossTilemapC160B4 & $FFFF) }
  ]
}

; Wall Face background frame. 4x4 at (17,6) from $C160D5. Origin (-112,-48) pixels.
dataStruct WallBossBackgroundFrameC7F1C2: BossBackgroundFrame, {
  origin_x = -112, origin_y = -48,
  rectangles = [{ x = 17, y = 6, width = 4, height = 4, tilemap_pointer = (WallBossTilemapC160D5 & $FFFF) }]
}

; Wall Face background frame. 4x4 at (17,6) from $C160F6. Origin (-112,-48) pixels.
dataStruct WallBossBackgroundFrameC7F1CE: BossBackgroundFrame, {
  origin_x = -112, origin_y = -48,
  rectangles = [{ x = 17, y = 6, width = 4, height = 4, tilemap_pointer = (WallBossTilemapC160F6 & $FFFF) }]
}

; Wall Face background frame. 4x4 at (17,6) from $C16117. Origin (-112,-48) pixels.
dataStruct WallBossBackgroundFrameC7F1DA: BossBackgroundFrame, {
  origin_x = -112, origin_y = -48,
  rectangles = [{ x = 17, y = 6, width = 4, height = 4, tilemap_pointer = (WallBossTilemapC16117 & $FFFF) }]
}

; Wall Face background frame. 32x16 at (0,0) from $C16138. Origin (-112,-48) pixels.
dataStruct WallBossBackgroundFrameC7F1E6: BossBackgroundFrame, {
  origin_x = -112, origin_y = -48,
  rectangles = [{ x = 0, y = 0, width = 32, height = 16, tilemap_pointer = (WallBossTilemapC16138 & $FFFF) }]
}

; Observed WATERFALL-BOSS-C7F1F2; boss-frame. Local pose geometry, no animation-order claim.
dataStruct WaterfallBossFrameC7F1F2: BossOamPose, {
  frame = {
    parts = [{ x = -8, y = -16, tile_attributes = $1AEE }]
  },
  collision = {
    first_body = { half_extents = $0605, center = { x = 0, y = -8 } },
    target = { half_extents = $0000 },
    second_body = { half_extents = $0000 }
  }
}

; Observed WATERFALL-BOSS-C7F200; boss-frame. Local pose geometry, no animation-order claim.
dataStruct WaterfallBossFrameC7F200: BossOamPose, {
  frame = {
    parts = [{ x = -8, y = -16, tile_attributes = $1B00 }]
  },
  collision = {
    first_body = { half_extents = $0000 },
    target = { half_extents = $0000 },
    second_body = { half_extents = $0000 }
  }
}

; Observed WATERFALL-BOSS-C7F20C; boss-frame. Local pose geometry, no animation-order claim.
dataStruct WaterfallBossFrameC7F20C: BossOamPose, {
  frame = {
    parts = [{ x = -8, y = -16, tile_attributes = $1B02 }]
  },
  collision = {
    first_body = { half_extents = $0000 },
    target = { half_extents = $0000 },
    second_body = { half_extents = $0000 }
  }
}

; Observed WATERFALL-BOSS-C7F218; boss-frame. Local pose geometry, no animation-order claim.
dataStruct WaterfallBossFrameC7F218: BossOamPose, {
  frame = {
    parts = [
      { x = -1, y = -19, tile_attributes = $1B04 },
      { x = -17, y = -16, tile_attributes = $1B20 },
      { x = -1, y = -3, tile_attributes = $1B06 },
      { x = -17, y = -19, tile_attributes = $1B08 }
    ]
  },
  collision = {
    first_body = { half_extents = $0000 },
    target = { half_extents = $0000 },
    second_body = { half_extents = $0000 }
  }
}

; Observed WATERFALL-BOSS-C7F230; boss-frame. Local pose geometry, no animation-order claim.
dataStruct WaterfallBossFrameC7F230: BossOamPose, {
  frame = {
    parts = [
      { x = -1, y = -19, tile_attributes = $1B0A },
      { x = -1, y = -3, tile_attributes = $1B0C },
      { x = -17, y = -16, tile_attributes = $1B20 },
      { x = -17, y = -19, tile_attributes = $1B0E }
    ]
  },
  collision = {
    first_body = { half_extents = $0000 },
    target = { half_extents = $0000 },
    second_body = { half_extents = $0000 }
  }
}

; Observed WATERFALL-BOSS-C7F248; boss-frame. Local pose geometry, no animation-order claim.
dataStruct WaterfallBossFrameC7F248: BossOamPose, {
  frame = {
    parts = [
      { x = -1, y = -17, tile_attributes = $1B22 },
      { x = -17, y = -16, tile_attributes = $1B20 }
    ]
  },
  collision = {
    first_body = { half_extents = $0000 },
    target = { half_extents = $0000 },
    second_body = { half_extents = $0000 }
  }
}

; Observed WATERFALL-BOSS-C7F258; boss-frame. Local pose geometry, no animation-order claim.
dataStruct WaterfallBossFrameC7F258: BossOamPose, {
  frame = {
    parts = [
      { x = -4, y = -17, tile_attributes = $1AE0 },
      { x = -12, y = -14, tile_attributes = $1AE2 }
    ]
  },
  collision = {
    first_body = { half_extents = $0808, center = { x = 0, y = -7 } },
    target = { half_extents = $0000 },
    second_body = { half_extents = $0000 }
  }
}

; Observed WATERFALL-BOSS-C7F26A; boss-frame. Local pose geometry, no animation-order claim.
dataStruct WaterfallBossFrameC7F26A: BossOamPose, {
  frame = {
    parts = [
      { x = -17, y = -16, tile_attributes = $1AE4 },
      { x = -1, y = -17, tile_attributes = $1AE6 }
    ]
  },
  collision = {
    first_body = { half_extents = $0000 },
    target = { half_extents = $0000 },
    second_body = { half_extents = $0000 }
  }
}

; Observed WATERFALL-BOSS-C7F27A; boss-frame. Local pose geometry, no animation-order claim.
dataStruct WaterfallBossFrameC7F27A: BossOamPose, {
  frame = {
    parts = [
      { x = -4, y = -17, tile_attributes = $1AE0 },
      { x = -12, y = -14, tile_attributes = $1AE2 }
    ]
  },
  collision = {
    first_body = { half_extents = $0808, center = { x = 0, y = -7 } },
    target = { half_extents = $0404, center = { x = 0, y = -7 } },
    second_body = { half_extents = $0000 }
  }
}

; Observed WATERFALL-BOSS-C7F28E; boss-frame. Local pose geometry, no animation-order claim.
dataStruct WaterfallBossFrameC7F28E: BossOamPose, {
  frame = {
    parts = [
      { x = -17, y = -16, tile_attributes = $1AE4 },
      { x = -1, y = -17, tile_attributes = $1AE6 }
    ]
  },
  collision = {
    first_body = { half_extents = $0707, center = { x = 1, y = -8 } },
    target = { half_extents = $0404, center = { x = 0, y = -8 } },
    second_body = { half_extents = $0000 }
  }
}

; Observed WATERFALL-BOSS-C7F2A2; boss-frame. Local pose geometry, no animation-order claim.
dataStruct WaterfallBossFrameC7F2A2: BossOamPose, {
  frame = {
    parts = [
      { x = -4, y = -20, tile_attributes = $1AE8 },
      { x = -4, y = -4, tile_attributes = $1AEA },
      { x = -20, y = -18, tile_attributes = $1AEC }
    ]
  },
  collision = {
    first_body = { half_extents = $0000 },
    target = { half_extents = $0000 },
    second_body = { half_extents = $0000 }
  }
}

; Observed WATERFALL-BOSS-C7F2B6; boss-frame. Local pose geometry, no animation-order claim.
dataStruct WaterfallBossFrameC7F2B6: BossOamPose, {
  frame = {
    parts = [
      { x = -16, y = -16, tile_attributes = $1B24 },
      { x = 0, y = -16, tile_attributes = $1B26 }
    ]
  },
  collision = {
    first_body = { half_extents = $0000 },
    target = { half_extents = $0000 },
    second_body = { half_extents = $0000 }
  }
}

; Magic poof frame for the tadpole-to-lizard transformation.
dataStruct WaterfallBossFrameC7F2C6: BossOamPose, {
  frame = {
    parts = [
      { x = -17, y = -16, tile_attributes = $1AE4 },
      { x = -1, y = -17, tile_attributes = $1AE6 },
      { x = -16, y = -16, tile_attributes = $1B28 },
      { x = -8, y = -24, tile_attributes = $1B28 },
      { x = 0, y = -16, tile_attributes = $1B28 }
    ]
  },
  collision = {
    first_body = { half_extents = $0000 },
    target = { half_extents = $0000 },
    second_body = { half_extents = $0000 }
  }
}

; Magic poof frame for the tadpole-to-lizard transformation.
dataStruct WaterfallBossFrameC7F2E2: BossOamPose, {
  frame = {
    parts = [
      { x = -20, y = -16, tile_attributes = $1A0C },
      { x = -4, y = -16, tile_attributes = $1A0E },
      { x = -20, y = -24, tile_attributes = $1A04 },
      { x = -4, y = -24, tile_attributes = $1A06 },
      { x = -18, y = -16, tile_attributes = $1B2A },
      { x = -8, y = -26, tile_attributes = $1B2A },
      { x = 2, y = -16, tile_attributes = $1B2A }
    ]
  },
  collision = {
    first_body = { half_extents = $0000 },
    target = { half_extents = $0000 },
    second_body = { half_extents = $0000 }
  }
}

; Magic poof frame for the tadpole-to-lizard transformation.
dataStruct WaterfallBossFrameC7F306: BossOamPose, {
  frame = {
    parts = [
      { x = -20, y = -16, tile_attributes = $1A0C },
      { x = -4, y = -16, tile_attributes = $1A0E },
      { x = -20, y = -24, tile_attributes = $1A04 },
      { x = -4, y = -24, tile_attributes = $1A06 },
      { x = -20, y = -16, tile_attributes = $1B2C },
      { x = -8, y = -28, tile_attributes = $1B2C },
      { x = 4, y = -16, tile_attributes = $1B2C }
    ]
  },
  collision = {
    first_body = { half_extents = $0000 },
    target = { half_extents = $0000 },
    second_body = { half_extents = $0000 }
  }
}

; Observed WATERFALL-BOSS-C7F32A; boss-frame. Local pose geometry, no animation-order claim.
dataStruct WaterfallBossFrameC7F32A: BossOamPose, {
  frame = {
    parts = [
      { x = -20, y = -16, tile_attributes = $1A0C },
      { x = -4, y = -16, tile_attributes = $1A0E },
      { x = -20, y = -24, tile_attributes = $1A04 },
      { x = -4, y = -24, tile_attributes = $1A06 }
    ]
  },
  collision = {
    first_body = { half_extents = $0000 },
    target = { half_extents = $0000 },
    second_body = { half_extents = $0000 }
  }
}

; Observed WATERFALL-BOSS-C7F342; boss-frame. Local pose geometry, no animation-order claim.
dataStruct WaterfallBossFrameC7F342: BossOamPose, {
  frame = {
    parts = [
      { x = -20, y = -16, tile_attributes = $1A0C },
      { x = -4, y = -16, tile_attributes = $1A0E },
      { x = -4, y = -25, tile_attributes = $1A20 },
      { x = -20, y = -25, tile_attributes = $1A04 }
    ]
  },
  collision = {
    first_body = { half_extents = $0000 },
    target = { half_extents = $0000 },
    second_body = { half_extents = $0000 }
  }
}

; Observed WATERFALL-BOSS-C7F35A; boss-frame. Local pose geometry, no animation-order claim.
dataStruct WaterfallBossFrameC7F35A: BossOamPose, {
  frame = {
    parts = [
      { x = -20, y = -16, tile_attributes = $1A0C },
      { x = -4, y = -16, tile_attributes = $1A0E },
      { x = -20, y = -24, tile_attributes = $1A04 },
      { x = -4, y = -24, tile_attributes = $1A06 }
    ]
  },
  collision = {
    first_body = { half_extents = $0A0A, center = { x = 1, y = -11 } },
    target = { half_extents = $0000 },
    second_body = { half_extents = $0000 }
  }
}

; Observed WATERFALL-BOSS-C7F374; boss-frame. Local pose geometry, no animation-order claim.
dataStruct WaterfallBossFrameC7F374: BossOamPose, {
  frame = {
    parts = [
      { x = -20, y = -16, tile_attributes = $1A0C },
      { x = -4, y = -16, tile_attributes = $1A0E },
      { x = -4, y = -25, tile_attributes = $1A20 },
      { x = -20, y = -25, tile_attributes = $1A04 }
    ]
  },
  collision = {
    first_body = { half_extents = $0B0A, center = { x = 2, y = -12 } },
    target = { half_extents = $0000 },
    second_body = { half_extents = $0000 }
  }
}

; Observed WATERFALL-BOSS-C7F38E; boss-frame. Local pose geometry, no animation-order claim.
dataStruct WaterfallBossFrameC7F38E: BossOamPose, {
  frame = {
    parts = [
      { x = -20, y = -16, tile_attributes = $1A08 },
      { x = -4, y = -16, tile_attributes = $1A0A },
      { x = -20, y = -24, tile_attributes = $1A00 },
      { x = -4, y = -24, tile_attributes = $1A02 }
    ]
  },
  collision = {
    first_body = { half_extents = $0B0A, center = { x = 2, y = -13 } },
    target = { half_extents = $0000 },
    second_body = { half_extents = $0000 }
  }
}

; Observed WATERFALL-BOSS-C7F3A8; boss-frame. Local pose geometry, no animation-order claim.
dataStruct WaterfallBossFrameC7F3A8: BossOamPose, {
  frame = {
    parts = [
      { x = -22, y = -14, tile_attributes = $1A22 },
      { x = -6, y = -16, tile_attributes = $1A24 },
      { x = -16, y = -24, tile_attributes = $1A00 },
      { x = 0, y = -24, tile_attributes = $1A02 },
      { x = 0, y = -24, tile_attributes = $1A26 }
    ]
  },
  collision = {
    first_body = { half_extents = $0A0A, center = { x = 4, y = -12 } },
    target = { half_extents = $0000 },
    second_body = { half_extents = $0000 }
  }
}

; Observed WATERFALL-BOSS-C7F3C6; boss-frame. Local pose geometry, no animation-order claim.
dataStruct WaterfallBossFrameC7F3C6: BossOamPose, {
  frame = {
    parts = [
      { x = -22, y = -14, tile_attributes = $9A22 },
      { x = -6, y = -16, tile_attributes = $1A24 },
      { x = -16, y = -24, tile_attributes = $1A00 },
      { x = 0, y = -24, tile_attributes = $1A02 },
      { x = 6, y = -24, tile_attributes = $1A28 }
    ]
  },
  collision = {
    first_body = { half_extents = $0A0A, center = { x = 5, y = -12 } },
    target = { half_extents = $0000 },
    second_body = { half_extents = $0000 }
  }
}

; Observed WATERFALL-BOSS-C7F3E4; boss-frame. Local pose geometry, no animation-order claim.
dataStruct WaterfallBossFrameC7F3E4: BossOamPose, {
  frame = {
    parts = [
      { x = -22, y = -14, tile_attributes = $1A22 },
      { x = -6, y = -16, tile_attributes = $1A24 },
      { x = -16, y = -24, tile_attributes = $1A00 },
      { x = 0, y = -24, tile_attributes = $1A02 },
      { x = 20, y = -24, tile_attributes = $1A28 },
      { x = 6, y = -18, tile_attributes = $9A2A }
    ]
  },
  collision = {
    first_body = { half_extents = $0A09, center = { x = 4, y = -12 } },
    target = { half_extents = $0000 },
    second_body = { half_extents = $0000 }
  }
}

; Observed WATERFALL-BOSS-C7F406; boss-frame. Local pose geometry, no animation-order claim.
dataStruct WaterfallBossFrameC7F406: BossOamPose, {
  frame = {
    parts = [
      { x = -22, y = -14, tile_attributes = $9A22 },
      { x = -6, y = -16, tile_attributes = $1A24 },
      { x = -16, y = -24, tile_attributes = $1A00 },
      { x = 0, y = -24, tile_attributes = $1A02 },
      { x = 34, y = -18, tile_attributes = $9A28 },
      { x = 20, y = -24, tile_attributes = $1A2A },
      { x = 6, y = -18, tile_attributes = $9A2A }
    ]
  },
  collision = {
    first_body = { half_extents = $0A0A, center = { x = 4, y = -12 } },
    target = { half_extents = $0000 },
    second_body = { half_extents = $0000 }
  }
}

; Observed WATERFALL-BOSS-C7F42C; boss-frame. Local pose geometry, no animation-order claim.
dataStruct WaterfallBossFrameC7F42C: BossOamPose, {
  frame = {
    parts = [
      { x = -22, y = -14, tile_attributes = $1A22 },
      { x = -6, y = -16, tile_attributes = $1A24 },
      { x = -16, y = -24, tile_attributes = $1A00 },
      { x = 0, y = -24, tile_attributes = $1A02 },
      { x = 34, y = -24, tile_attributes = $1A28 },
      { x = 20, y = -24, tile_attributes = $1A2A },
      { x = 6, y = -18, tile_attributes = $9A2A }
    ]
  },
  collision = {
    first_body = { half_extents = $0A09, center = { x = 4, y = -12 } },
    target = { half_extents = $0000 },
    second_body = { half_extents = $0000 }
  }
}

; Observed WATERFALL-BOSS-C7F452; boss-frame. Local pose geometry, no animation-order claim.
dataStruct WaterfallBossFrameC7F452: BossOamPose, {
  frame = {
    parts = [
      { x = -20, y = -16, tile_attributes = $1A08 },
      { x = -4, y = -16, tile_attributes = $1A0A },
      { x = -20, y = -24, tile_attributes = $1A2C },
      { x = -4, y = -24, tile_attributes = $1A2E }
    ]
  },
  collision = {
    first_body = { half_extents = $0B0A, center = { x = 0, y = -12 } },
    target = { half_extents = $0000 },
    second_body = { half_extents = $0000 }
  }
}

; Observed WATERFALL-BOSS-C7F46C; boss-frame. Local pose geometry, no animation-order claim.
dataStruct WaterfallBossFrameC7F46C: BossOamPose, {
  frame = {
    parts = [
      { x = -22, y = -16, tile_attributes = $1A48 },
      { x = -6, y = -16, tile_attributes = $1A4A },
      { x = -22, y = -28, tile_attributes = $1A40 },
      { x = -6, y = -28, tile_attributes = $1A42 }
    ]
  },
  collision = {
    first_body = { half_extents = $0B0B, center = { x = 0, y = -13 } },
    target = { half_extents = $0000 },
    second_body = { half_extents = $0000 }
  }
}

dataStruct BossSpritePoseC7F486: BossOamPose, {
  frame = {
    parts = [
      { x = -22, y = -14, tile_attributes = $1A22 },
      { x = -6, y = -16, tile_attributes = $1A24 },
      { x = -16, y = -24, tile_attributes = $1A00 },
      { x = 0, y = -24, tile_attributes = $1A02 }
    ]
  },
  collision = {
    first_body = { half_extents = $0A0A, center = { x = 5, y = -12 } },
    target = { half_extents = $0000 },
    second_body = { half_extents = $0000 }
  }
}

; Observed WATERFALL-BOSS-C7F4A0; boss-frame. Local pose geometry, no animation-order claim.
dataStruct WaterfallBossFrameC7F4A0: BossOamPose, {
  frame = {
    parts = [
      { x = -22, y = -16, tile_attributes = $1A48 },
      { x = -6, y = -16, tile_attributes = $1A4A },
      { x = -15, y = -28, tile_attributes = $1A44 },
      { x = 1, y = -28, tile_attributes = $1A46 }
    ]
  },
  collision = {
    first_body = { half_extents = $0B0B, center = { x = 0, y = -14 } },
    target = { half_extents = $0000 },
    second_body = { half_extents = $0000 }
  }
}

; Observed WATERFALL-BOSS-C7F4BA; boss-frame. Local pose geometry, no animation-order claim.
dataStruct WaterfallBossFrameC7F4BA: BossOamPose, {
  frame = {
    parts = [
      { x = -16, y = -32, tile_attributes = $1AC6 },
      { x = 0, y = -32, tile_attributes = $1AC8 },
      { x = -16, y = -16, tile_attributes = $1ACA },
      { x = 0, y = -16, tile_attributes = $1ACC }
    ]
  },
  collision = {
    first_body = { half_extents = $0000 },
    target = { half_extents = $0000 },
    second_body = { half_extents = $0000 }
  }
}

; Observed WATERFALL-BOSS-C7F4D2; boss-frame. Local pose geometry, no animation-order claim.
dataStruct WaterfallBossFrameC7F4D2: BossOamPose, {
  frame = {
    parts = [
      { x = -16, y = -16, tile_attributes = $1A64 },
      { x = 0, y = -16, tile_attributes = $1A66 },
      { x = -11, y = -24, tile_attributes = $1A60 }
    ]
  },
  collision = {
    first_body = { half_extents = $0909, center = { x = -1, y = -12 } },
    target = { half_extents = $0000 },
    second_body = { half_extents = $0000 }
  }
}

; Observed WATERFALL-BOSS-C7F4E8; boss-frame. Local pose geometry, no animation-order claim.
dataStruct WaterfallBossFrameC7F4E8: BossOamPose, {
  frame = {
    parts = [
      { x = -16, y = -16, tile_attributes = $1A62 },
      { x = 0, y = -16, tile_attributes = $5A62 },
      { x = -9, y = -24, tile_attributes = $1A4E }
    ]
  },
  collision = {
    first_body = { half_extents = $0909, center = { x = 1, y = -11 } },
    target = { half_extents = $0000 },
    second_body = { half_extents = $0000 }
  }
}

; Observed WATERFALL-BOSS-C7F4FE; boss-frame. Local pose geometry, no animation-order claim.
dataStruct WaterfallBossFrameC7F4FE: BossOamPose, {
  frame = {
    parts = [
      { x = -16, y = -32, tile_attributes = $1A68 },
      { x = 0, y = -32, tile_attributes = $5A68 },
      { x = -16, y = -16, tile_attributes = $1A6A },
      { x = 0, y = -16, tile_attributes = $5A6A }
    ]
  },
  collision = {
    first_body = { half_extents = $0908, center = { x = 0, y = -11 } },
    target = { half_extents = $0000 },
    second_body = { half_extents = $0000 }
  }
}

; Observed WATERFALL-BOSS-C7F518; boss-frame. Local pose geometry, no animation-order claim.
dataStruct WaterfallBossFrameC7F518: BossOamPose, {
  frame = {
    parts = [
      { x = -16, y = -16, tile_attributes = $1A6C },
      { x = 0, y = -16, tile_attributes = $5A6C },
      { x = -16, y = -31, tile_attributes = $1A68 },
      { x = 0, y = -31, tile_attributes = $5A68 },
      { x = -8, y = 0, tile_attributes = $1A80 }
    ]
  },
  collision = {
    first_body = { half_extents = $0808, center = { x = 0, y = -10 } },
    target = { half_extents = $0000 },
    second_body = { half_extents = $0000 }
  }
}

; Observed WATERFALL-BOSS-C7F536; boss-frame. Local pose geometry, no animation-order claim.
dataStruct WaterfallBossFrameC7F536: BossOamPose, {
  frame = {
    parts = [
      { x = -16, y = -16, tile_attributes = $1A6C },
      { x = 0, y = -16, tile_attributes = $5A6C },
      { x = -16, y = -31, tile_attributes = $1A68 },
      { x = 0, y = -31, tile_attributes = $5A68 },
      { x = -8, y = 16, tile_attributes = $5A80 },
      { x = -8, y = 0, tile_attributes = $1A6E }
    ]
  },
  collision = {
    first_body = { half_extents = $0807, center = { x = 0, y = -11 } },
    target = { half_extents = $0000 },
    second_body = { half_extents = $0000 }
  }
}

; Observed WATERFALL-BOSS-C7F558; boss-frame. Local pose geometry, no animation-order claim.
dataStruct WaterfallBossFrameC7F558: BossOamPose, {
  frame = {
    parts = [
      { x = -16, y = -16, tile_attributes = $1A6C },
      { x = 0, y = -16, tile_attributes = $5A6C },
      { x = -16, y = -31, tile_attributes = $1A68 },
      { x = 0, y = -31, tile_attributes = $5A68 },
      { x = -8, y = 32, tile_attributes = $1A80 },
      { x = -8, y = 16, tile_attributes = $5A6E },
      { x = -8, y = 0, tile_attributes = $1A6E }
    ]
  },
  collision = {
    first_body = { half_extents = $0808, center = { x = 1, y = -10 } },
    target = { half_extents = $0000 },
    second_body = { half_extents = $0000 }
  }
}

; Observed WATERFALL-BOSS-C7F57E; boss-frame. Local pose geometry, no animation-order claim.
dataStruct WaterfallBossFrameC7F57E: BossOamPose, {
  frame = {
    parts = [
      { x = -16, y = -16, tile_attributes = $1A6C },
      { x = 0, y = -16, tile_attributes = $5A6C },
      { x = -16, y = -31, tile_attributes = $1A68 },
      { x = 0, y = -31, tile_attributes = $5A68 },
      { x = -8, y = 32, tile_attributes = $5A80 },
      { x = -8, y = 16, tile_attributes = $5A6E },
      { x = -8, y = 0, tile_attributes = $1A6E }
    ]
  },
  collision = {
    first_body = { half_extents = $0807, center = { x = 0, y = -10 } },
    target = { half_extents = $0000 },
    second_body = { half_extents = $0000 }
  }
}

; Observed WATERFALL-BOSS-C7F5A4; boss-frame. Local pose geometry, no animation-order claim.
dataStruct WaterfallBossFrameC7F5A4: BossOamPose, {
  frame = {
    parts = [
      { x = -16, y = -16, tile_attributes = $1A62 },
      { x = 0, y = -16, tile_attributes = $5A62 },
      { x = -16, y = -24, tile_attributes = $1A82 },
      { x = 0, y = -24, tile_attributes = $5A82 }
    ]
  },
  collision = {
    first_body = { half_extents = $0908, center = { x = 0, y = -12 } },
    target = { half_extents = $0000 },
    second_body = { half_extents = $0000 }
  }
}

; Observed WATERFALL-BOSS-C7F5BE; boss-frame. Local pose geometry, no animation-order claim.
dataStruct WaterfallBossFrameC7F5BE: BossOamPose, {
  frame = {
    parts = [
      { x = -16, y = -32, tile_attributes = $1A84 },
      { x = 0, y = -32, tile_attributes = $5A84 },
      { x = -16, y = -16, tile_attributes = $1A86 },
      { x = 0, y = -16, tile_attributes = $5A86 }
    ]
  },
  collision = {
    first_body = { half_extents = $0A08, center = { x = 0, y = -12 } },
    target = { half_extents = $0000 },
    second_body = { half_extents = $0000 }
  }
}

; Observed WATERFALL-BOSS-C7F5D8; boss-frame. Local pose geometry, no animation-order claim.
dataStruct WaterfallBossFrameC7F5D8: BossOamPose, {
  frame = {
    parts = [
      { x = -8, y = -33, tile_attributes = $1AAC },
      { x = 0, y = -17, tile_attributes = $1AAE },
      { x = -16, y = -17, tile_attributes = $1AC0 }
    ]
  },
  collision = {
    first_body = { half_extents = $0000 },
    target = { half_extents = $0000 },
    second_body = { half_extents = $0000 }
  }
}

; Biting Lizard collapsed corpse, WATERFALL-BOSS-C7F5EC. All 84 post-defeat frame selections use
; this two-part pose; render blink omits its OAM parts on alternate updates.
dataStruct WaterfallBossFrameC7F5EC: BossOamPose, {
  frame = {
    parts = [
      { x = -16, y = -17, tile_attributes = $1AC2 },
      { x = 0, y = -17, tile_attributes = $1AC4 }
    ]
  },
  collision = {
    first_body = { half_extents = $0000 },
    target = { half_extents = $0000 },
    second_body = { half_extents = $0000 }
  }
}

; Observed WATERFALL-BOSS-C7F5FC; boss-frame. Local pose geometry, no animation-order claim.
dataStruct WaterfallBossFrameC7F5FC: BossOamPose, {
  frame = {
    parts = [
      { x = -16, y = -15, tile_attributes = $1A8C },
      { x = 0, y = -15, tile_attributes = $1A8E },
      { x = -6, y = -24, tile_attributes = $1A8A }
    ]
  },
  collision = {
    first_body = { half_extents = $0B09, center = { x = 1, y = -12 } },
    target = { half_extents = $0000 },
    second_body = { half_extents = $0000 }
  }
}

; Observed WATERFALL-BOSS-C7F612; boss-frame. Local pose geometry, no animation-order claim.
dataStruct WaterfallBossFrameC7F612: BossOamPose, {
  frame = {
    parts = [
      { x = -16, y = -15, tile_attributes = $1AA0 },
      { x = 0, y = -15, tile_attributes = $5AA0 },
      { x = -8, y = -24, tile_attributes = $1A88 }
    ]
  },
  collision = {
    first_body = { half_extents = $0909, center = { x = 1, y = -11 } },
    target = { half_extents = $0000 },
    second_body = { half_extents = $0000 }
  }
}

dataStruct BossSpritePoseC7F628: NormalOamFrame, {
  parts = [
    { x =  -8, y = -14, tile_attributes = $1AA4 },
    { x =  -8, y = -30, tile_attributes = $1AA2 }
  ]
}

dataStruct BossSpritePoseC7F628CollisionSlots: BossCollisionSlots, {
  first_body = { half_extents = $0B07, center = { x = 0, y = -12 } },
  target = { half_extents = $0000 },
  second_body = { half_extents = $0000 }
}

dataStruct BossSpritePoseC7F63A: NormalOamFrame, {
  parts = [
    { x =  -8, y = -14, tile_attributes = $5AA4 },
    { x =  -8, y = -40, tile_attributes = $9A80 },
    { x =  -8, y = -30, tile_attributes = $1AA2 }
  ]
}

dataStruct BossSpritePoseC7F63ACollisionSlots: BossCollisionSlots, {
  first_body = { half_extents = $0A06, center = { x = 0, y = -12 } },
  target = { half_extents = $0000 },
  second_body = { half_extents = $0000 }
}

dataStruct BossSpritePoseC7F650: NormalOamFrame, {
  parts = [
    { x =  -8, y = -14, tile_attributes = $1AA4 },
    { x =  -8, y = -56, tile_attributes = $9A80 },
    { x =  -8, y = -40, tile_attributes = $1A6E },
    { x =  -8, y = -30, tile_attributes = $1AA2 }
  ]
}

dataStruct BossSpritePoseC7F650CollisionSlots: BossCollisionSlots, {
  first_body = { half_extents = $0A06, center = { x = 0, y = -12 } },
  target = { half_extents = $0000 },
  second_body = { half_extents = $0000 }
}

dataStruct BossSpritePoseC7F66A: NormalOamFrame, {
  parts = [
    { x =  -8, y = -14, tile_attributes = $5AA4 },
    { x =  -8, y = -72, tile_attributes = $DA80 },
    { x =  -8, y = -40, tile_attributes = $1A6E },
    { x =  -8, y = -30, tile_attributes = $1AA2 },
    { x =  -8, y = -56, tile_attributes = $5A6E }
  ]
}

dataStruct BossSpritePoseC7F66ACollisionSlots: BossCollisionSlots, {
  first_body = { half_extents = $0B07, center = { x = 0, y = -12 } },
  target = { half_extents = $0000 },
  second_body = { half_extents = $0000 }
}

dataStruct BossSpritePoseC7F688: NormalOamFrame, {
  parts = [
    { x =  -8, y = -14, tile_attributes = $1AA4 },
    { x =  -8, y = -72, tile_attributes = $9A80 },
    { x =  -8, y = -40, tile_attributes = $1A6E },
    { x =  -8, y = -30, tile_attributes = $1AA2 },
    { x =  -8, y = -56, tile_attributes = $5A6E }
  ]
}

dataStruct BossSpritePoseC7F688CollisionSlots: BossCollisionSlots, {
  first_body = { half_extents = $0B07, center = { x = 0, y = -13 } },
  target = { half_extents = $0000 },
  second_body = { half_extents = $0000 }
}

dataStruct BossSpritePoseC7F6A6: NormalOamFrame, {
  parts = [
    { x = -16, y = -15, tile_attributes = $1AA0 },
    { x =   0, y = -15, tile_attributes = $5AA0 },
    { x = -16, y = -26, tile_attributes = $1AA6 },
    { x =   0, y = -26, tile_attributes = $5AA6 }
  ]
}

dataStruct BossSpritePoseC7F6A6CollisionSlots: BossCollisionSlots, {
  first_body = { half_extents = $0A09, center = { x = 0, y = -12 } },
  target = { half_extents = $0000 },
  second_body = { half_extents = $0000 }
}

dataStruct BossSpritePoseC7F6C0: NormalOamFrame, {
  parts = [
    { x = -16, y = -16, tile_attributes = $1AAA },
    { x =   0, y = -16, tile_attributes = $5AAA },
    { x = -16, y = -32, tile_attributes = $1AA8 },
    { x =   0, y = -32, tile_attributes = $5AA8 }
  ]
}

dataStruct BossSpritePoseC7F6C0CollisionSlots: BossCollisionSlots, {
  first_body = { half_extents = $0909, center = { x = 0, y = -11 } },
  target = { half_extents = $0000 },
  second_body = { half_extents = $0000 }
}

dataStruct BossSpritePoseC7F6DA: NormalOamFrame, {
  parts = [{ x =  -8, y =  -8, tile_attributes = $2A20 }]
}

dataStruct BossSpritePoseC7F6DACollisionSlots: BossCollisionSlots, {
  first_body = { half_extents = $0C0C, center = { x = 0, y = 0 } },
  target = { half_extents = $0C0C, center = { x = 0, y = 0 } },
  second_body = { half_extents = $0000 }
}

dataStruct BossSpritePoseC7F6EA: NormalOamFrame, {
  parts = [{ x =  -8, y = -16, tile_attributes = $2A24 }]
}

dataStruct BossSpritePoseC7F6EACollisionSlots: BossCollisionSlots, {
  first_body = { half_extents = $0C0C, center = { x = 0, y = 0 } },
  target = { half_extents = $0C0C, center = { x = 0, y = 0 } },
  second_body = { half_extents = $0000 }
}

dataStruct BossSpritePoseC7F6FA: NormalOamFrame, {
  parts = [
    { x =   4, y =   8, tile_attributes = $0AAC },
    { x =  -8, y =  -8, tile_attributes = $2A20 }
  ]
}

dataStruct BossSpritePoseC7F6FACollisionSlots: BossCollisionSlots, {
  first_body = { half_extents = $0C0C, center = { x = 0, y = 0 } },
  target = { half_extents = $0C0C, center = { x = 0, y = 0 } },
  second_body = { half_extents = $0000 }
}

dataStruct BossSpritePoseC7F70E: NormalOamFrame, {
  parts = [
    { x =   8, y =  12, tile_attributes = $0AAC },
    { x =  -8, y =  -8, tile_attributes = $2A20 }
  ]
}

dataStruct BossSpritePoseC7F70ECollisionSlots: BossCollisionSlots, {
  first_body = { half_extents = $0C0C, center = { x = 0, y = 0 } },
  target = { half_extents = $0C0C, center = { x = 0, y = 0 } },
  second_body = { half_extents = $0000 }
}

dataStruct BossSpritePoseC7F722: NormalOamFrame, {
  parts = [
    { x =   7, y =  11, tile_attributes = $0AAE },
    { x =  -8, y =  -8, tile_attributes = $2A20 }
  ]
}

dataStruct BossSpritePoseC7F722CollisionSlots: BossCollisionSlots, {
  first_body = { half_extents = $0C0C, center = { x = 0, y = 0 } },
  target = { half_extents = $0C0C, center = { x = 0, y = 0 } },
  second_body = { half_extents = $0000 }
}

dataStruct BossSpritePoseC7F736: NormalOamFrame, {
  parts = [{ x =  -8, y = -26, tile_attributes = $2A28 }]
}

dataStruct BossSpritePoseC7F736CollisionSlots: BossCollisionSlots, {
  first_body = { half_extents = $0C0C, center = { x = 0, y = 0 } },
  target = { half_extents = $0C0C, center = { x = 0, y = 0 } },
  second_body = { half_extents = $0000 }
}

dataStruct BossSpritePoseC7F746: NormalOamFrame, {
  parts = [{ x = -11, y = -28, tile_attributes = $2A2C }]
}

dataStruct BossSpritePoseC7F746CollisionSlots: BossCollisionSlots, {
  first_body = { half_extents = $0C0C, center = { x = 0, y = 0 } },
  target = { half_extents = $0C0C, center = { x = 0, y = 0 } },
  second_body = { half_extents = $0000 }
}

dataStruct BossSpritePoseC7F756: NormalOamFrame, {
  parts = [
    { x =   6, y = -26, tile_attributes = $4AAC },
    { x =  -8, y = -26, tile_attributes = $2A28 }
  ]
}

dataStruct BossSpritePoseC7F756CollisionSlots: BossCollisionSlots, {
  first_body = { half_extents = $0C0C, center = { x = 0, y = 0 } },
  target = { half_extents = $0C0C, center = { x = 0, y = 0 } },
  second_body = { half_extents = $0000 }
}

dataStruct BossSpritePoseC7F76A: NormalOamFrame, {
  parts = [
    { x =  10, y = -30, tile_attributes = $4AAC },
    { x =  -8, y = -26, tile_attributes = $2A28 }
  ]
}

dataStruct BossSpritePoseC7F76ACollisionSlots: BossCollisionSlots, {
  first_body = { half_extents = $0C0C, center = { x = 0, y = 0 } },
  target = { half_extents = $0C0C, center = { x = 0, y = 0 } },
  second_body = { half_extents = $0000 }
}

dataStruct BossSpritePoseC7F77E: NormalOamFrame, {
  parts = [
    { x =   9, y = -29, tile_attributes = $4AAE },
    { x =  -8, y = -26, tile_attributes = $2A28 }
  ]
}

dataStruct BossSpritePoseC7F77ECollisionSlots: BossCollisionSlots, {
  first_body = { half_extents = $0C0C, center = { x = 0, y = 0 } },
  target = { half_extents = $0C0C, center = { x = 0, y = 0 } },
  second_body = { half_extents = $0000 }
}

dataStruct BossSpritePartsC7F792: NormalOamFrame, {
  parts = [{ x = -16, y = -16, tile_attributes = $2A60 }]
}

dataStruct BossSpritePartsC7F798: NormalOamFrame, {
  parts = [{ x = -16, y = -16, tile_attributes = $2A68 }]
}

dataStruct BossSpritePartsC7F79E: NormalOamFrame, {
  parts = [{ x =  -8, y =  -8, tile_attributes = $0AA8 }]
}

dataStruct BossSpritePartsC7F7A4: NormalOamFrame, {
  parts = [{ x = -16, y = -16, tile_attributes = $2A6C }]
}

dataStruct BossSpritePartsC7F7AA: NormalOamFrame, {
  parts = [{ x =  -8, y =  -8, tile_attributes = $0AAA }]
}

dataStruct BossSpritePartsC7F7B0: NormalOamFrame, {
  parts = [{ x = -16, y = -16, tile_attributes = $2A64 }]
}

dataStruct BossSpritePoseC7F7B6: NormalOamFrame, {
  parts = [{ x =  -8, y =  -8, tile_attributes = $2A20 }]
}

dataStruct BossSpritePoseC7F7B6CollisionSlots: BossCollisionSlots, {
  first_body = { half_extents = $0000 },
  target = { half_extents = $0000 },
  second_body = { half_extents = $0C0C, center = { x = 0, y = 0 } }
}

dataStruct BossSpritePoseC7F7C4: NormalOamFrame, {
  parts = [{ x =  -8, y = -26, tile_attributes = $2A28 }]
}

dataStruct BossSpritePoseC7F7C4CollisionSlots: BossCollisionSlots, {
  first_body = { half_extents = $0000 },
  target = { half_extents = $0000 },
  second_body = { half_extents = $0C0C, center = { x = 0, y = 0 } }
}

; SpringBeak body frame.
SpringBeakFrameC7F7D2Parts = pc()+2

dataStruct SpringBeakFrameC7F7D2: NormalOamFrame, {
  parts = [
    ; SpringBeak body frame.
    { x = -4, y = -16, tile_attributes = $3A20 },
    ; SpringBeak body frame part. Stored tile $06C at local (-20, -32), palette field 5, size flag
    ; clear.
    { x = -20, y = -32, tile_attributes = $1A6C },
    ; SpringBeak body frame part. Stored tile $06E at local (-4, -32), palette field 5, size flag
    ; clear.
    { x = -4, y = -32, tile_attributes = $1A6E },
    ; SpringBeak body frame part. Stored tile $08C at local (-20, 0), palette field 5, size flag
    ; clear.
    { x = -20, y = 0, tile_attributes = $1A8C },
    ; SpringBeak body frame part. Stored tile $08E at local (-20, -16), palette field 5, size flag
    ; clear.
    { x = -20, y = -16, tile_attributes = $1A8E }
  ]
}

; SpringBeak collision trailer.
dataStruct SpringBeakFrameC7F7D2CollisionSlots: BossCollisionSlots, {
  first_body = { half_extents = $1010, center = { x = 1, y = 0 } },
  target = { half_extents = $1010, center = { x = 0, y = 32 } },
  second_body = { half_extents = $0B07, center = { x = 25, y = 5 } }
}

dataStruct BossSpritePoseC7F7F4: NormalOamFrame, {
  parts = [
    { x =  -4, y = -16, tile_attributes = $3A20 },
    { x = -20, y =   0, tile_attributes = $1A8C },
    { x = -20, y = -48, tile_attributes = $3C24 },
    { x = -20, y = -16, tile_attributes = $1AAE }
  ]
}

dataStruct BossSpritePoseC7F7F4CollisionSlots: BossCollisionSlots, {
  first_body = { half_extents = $0F10, center = { x = 0, y = 0 } },
  target = { half_extents = $1010, center = { x = 0, y = 32 } },
  second_body = { half_extents = $0B07, center = { x = 26, y = 5 } }
}

dataStruct BossSpritePoseC7F812: NormalOamFrame, {
  parts = [
    { x =  -4, y = -12, tile_attributes = $3A28 },
    { x =  -4, y = -28, tile_attributes = $1AAC },
    { x = -20, y =   0, tile_attributes = $1A8C },
    { x = -20, y = -16, tile_attributes = $1A8E },
    { x = -20, y = -32, tile_attributes = $1A6C }
  ]
}

dataStruct BossSpritePoseC7F812CollisionSlots: BossCollisionSlots, {
  first_body = { half_extents = $1008, center = { x = -8, y = 0 } },
  target = { half_extents = $1010, center = { x = 0, y = 32 } },
  second_body = { half_extents = $130F, center = { x = 16, y = 3 } }
}

; SpringBeak body frame.
SpringBeakFrameC7F834Parts = pc()+2

dataStruct SpringBeakFrameC7F834: NormalOamFrame, {
  parts = [
    ; SpringBeak body frame.
    { x = -4, y = -16, tile_attributes = $3A2C },
    ; SpringBeak body frame part. Stored tile $06C at local (-20, -32), palette field 5, size flag
    ; clear.
    { x = -20, y = -32, tile_attributes = $1A6C },
    ; SpringBeak body frame part. Stored tile $08C at local (-20, 0), palette field 5, size flag
    ; clear.
    { x = -20, y = 0, tile_attributes = $1A8C },
    ; SpringBeak body frame part. Stored tile $08E at local (-20, -16), palette field 5, size flag
    ; clear.
    { x = -20, y = -16, tile_attributes = $1A8E },
    ; SpringBeak body frame part. Stored tile $06E at local (-4, -32), palette field 5, size flag
    ; clear.
    { x = -4, y = -32, tile_attributes = $1A6E }
  ]
}

; SpringBeak collision trailer.
dataStruct SpringBeakFrameC7F834CollisionSlots: BossCollisionSlots, {
  first_body = { half_extents = $0000 },
  target = { half_extents = $1010, center = { x = 0, y = 32 } },
  second_body = { half_extents = $0000 }
}

; SpringBeak body frame.
SpringBeakFrameC7F852Parts = pc()+2

dataStruct SpringBeakFrameC7F852: NormalOamFrame, {
  parts = [
    ; SpringBeak body frame.
    { x = -4, y = -16, tile_attributes = $3A20 },
    ; SpringBeak body frame part. Stored tile $06C at local (4, -32), palette field 5, size flag
    ; clear, horizontal flip.
    { x = 4, y = -32, tile_attributes = $5A6C },
    ; SpringBeak body frame part. Stored tile $06E at local (-12, -32), palette field 5, size flag
    ; clear, horizontal flip.
    { x = -12, y = -32, tile_attributes = $5A6E },
    ; SpringBeak body frame part. Stored tile $08C at local (-20, 0), palette field 5, size flag
    ; clear.
    { x = -20, y = 0, tile_attributes = $1A8C },
    ; SpringBeak body frame part. Stored tile $08E at local (-20, -16), palette field 5, size flag
    ; clear.
    { x = -20, y = -16, tile_attributes = $1A8E }
  ]
}

; SpringBeak collision trailer.
dataStruct SpringBeakFrameC7F852CollisionSlots: BossCollisionSlots, {
  first_body = { half_extents = $1010, center = { x = 1, y = 0 } },
  target = { half_extents = $1010, center = { x = 0, y = 32 } },
  second_body = { half_extents = $0C08, center = { x = 25, y = 4 } }
}

dataStruct StoredBossOamPoseC7F874: NormalOamFrame, { parts = [{ x = -8, y = -8, tile_attributes = $1AA8 }] }

dataStruct StoredBossOamPoseC7F87A: NormalOamFrame, { parts = [{ x = -8, y = -8, tile_attributes = $1AAA }] }

dataStruct StoredBossOamPoseC7F880: NormalOamFrame, { parts = [{ x = -13, y = -11, tile_attributes = $3A60 }] }

dataStruct StoredBossOamPoseC7F886: NormalOamFrame, { parts = [{ x = -10, y = -8, tile_attributes = $3A64 }] }

dataStruct StoredBossOamPoseC7F88C: NormalOamFrame, { parts = [{ x = -11, y = -5, tile_attributes = $3A68 }] }

dataStruct StoredBossOamPoseC7F892: NormalOamFrame, { parts = [{ x = -16, y = -19, tile_attributes = $3AA0 }] }

dataStruct StoredBossOamPoseC7F898: NormalOamFrame, { parts = [{ x = -11, y = -18, tile_attributes = $3AA4 }] }

; The parts reader stops at the next pose before the collision handoff.
dataStruct StoredBossBlankFrameHeaderC7F89E: NormalOamFrame, { parts = [] }

dataStruct BossSpritePoseC7F8A0: NormalOamFrame, {
  parts = [
    { x = -16, y =  16, tile_attributes = $3A60 },
    { x = -12, y =  13, tile_attributes = $1AAA },
    { x = -13, y =   5, tile_attributes = $1AAA },
    { x = -14, y =  -2, tile_attributes = $1AAA },
    { x = -15, y =  -9, tile_attributes = $1AAA },
    { x = -16, y = -16, tile_attributes = $1AAA },
    { x = -17, y = -26, tile_attributes = $1AA8 },
    { x = -18, y = -44, tile_attributes = $3A20 },
    { x = -34, y = -28, tile_attributes = $1A8C },
    { x = -33, y =  19, tile_attributes = $3A60 },
    { x = -29, y =  16, tile_attributes = $1AAA },
    { x = -30, y =   9, tile_attributes = $1AAA },
    { x = -31, y =   2, tile_attributes = $1AAA },
    { x = -32, y =  -5, tile_attributes = $1AAA },
    { x = -33, y = -12, tile_attributes = $1AAA },
    { x = -32, y = -22, tile_attributes = $1AA8 },
    { x = -34, y = -76, tile_attributes = $3A24 },
    { x = -34, y = -44, tile_attributes = $1AAE }
  ]
}

dataStruct BossSpritePoseC7F8A0CollisionSlots: BossCollisionSlots, {
  first_body = { half_extents = $2020, center = { x = 0, y = 0 } },
  target = { half_extents = $0000 },
  second_body = { half_extents = $0000 }
}

dataStruct BossSpritePoseC7F8F2: NormalOamFrame, {
  parts = [
    { x = -16, y =  16, tile_attributes = $3A60 },
    { x = -12, y =  14, tile_attributes = $1AAA },
    { x = -13, y =   7, tile_attributes = $1AAA },
    { x = -14, y =   1, tile_attributes = $1AAA },
    { x = -15, y =  -5, tile_attributes = $1AAA },
    { x = -16, y = -11, tile_attributes = $1AAA },
    { x = -17, y = -20, tile_attributes = $1AA8 },
    { x = -18, y = -37, tile_attributes = $3A20 },
    { x = -34, y = -21, tile_attributes = $1A8C },
    { x = -34, y = -37, tile_attributes = $1A8E },
    { x = -10, y = -53, tile_attributes = $5A6C },
    { x = -26, y = -53, tile_attributes = $5A6E },
    { x = -33, y =  20, tile_attributes = $3A60 },
    { x = -29, y =  17, tile_attributes = $1AAA },
    { x = -30, y =  11, tile_attributes = $1AAA },
    { x = -31, y =   5, tile_attributes = $1AAA },
    { x = -32, y =  -1, tile_attributes = $1AAA },
    { x = -33, y =  -7, tile_attributes = $1AAA },
    { x = -32, y = -16, tile_attributes = $1AA8 }
  ]
}

dataStruct BossSpritePoseC7F8F2CollisionSlots: BossCollisionSlots, {
  first_body = { half_extents = $2020, center = { x = 0, y = 0 } },
  target = { half_extents = $0000 },
  second_body = { half_extents = $0000 }
}

dataStruct BossSpritePoseC7F948: NormalOamFrame, {
  parts = [
    { x = -16, y =  15, tile_attributes = $3A60 },
    { x = -12, y =  14, tile_attributes = $1AAA },
    { x = -13, y =   9, tile_attributes = $1AAA },
    { x = -14, y =   4, tile_attributes = $1AAA },
    { x = -15, y =  -1, tile_attributes = $1AAA },
    { x = -16, y =  -6, tile_attributes = $1AAA },
    { x = -17, y = -14, tile_attributes = $1AA8 },
    { x = -18, y = -30, tile_attributes = $3A20 },
    { x = -34, y = -14, tile_attributes = $1A8C },
    { x = -34, y = -30, tile_attributes = $1A8E },
    { x = -34, y = -46, tile_attributes = $1A6C },
    { x = -18, y = -46, tile_attributes = $1A6E },
    { x = -33, y =  20, tile_attributes = $3A60 },
    { x = -29, y =  18, tile_attributes = $1AAA },
    { x = -30, y =  13, tile_attributes = $1AAA },
    { x = -31, y =   8, tile_attributes = $1AAA },
    { x = -32, y =   3, tile_attributes = $1AAA },
    { x = -33, y =  -2, tile_attributes = $1AAA },
    { x = -32, y = -10, tile_attributes = $1AA8 }
  ]
}

dataStruct BossSpritePoseC7F948CollisionSlots: BossCollisionSlots, {
  first_body = { half_extents = $2020, center = { x = 0, y = 0 } },
  target = { half_extents = $0000 },
  second_body = { half_extents = $0000 }
}

; SpringBeak leg frame prefix.
SpringBeakFrameC7F99EParts = pc()+2

dataStruct SpringBeakFrameC7F99E: NormalOamFrame, {
  parts = [
    ; SpringBeak leg frame prefix.
    { x = -5, y = 15, tile_attributes = $1AAA },
    ; SpringBeak leg frame part. Stored tile $0AA at local (-6, 11), palette field 5, size flag clear.
    { x = -6, y = 11, tile_attributes = $1AAA },
    ; SpringBeak leg frame part. Stored tile $0AA at local (-7, 7), palette field 5, size flag clear.
    { x = -7, y = 7, tile_attributes = $1AAA },
    ; SpringBeak leg frame part. Stored tile $0AA at local (-8, 3), palette field 5, size flag clear.
    { x = -8, y = 3, tile_attributes = $1AAA },
    ; SpringBeak leg frame part. Stored tile $0AA at local (-9, -1), palette field 5, size flag clear.
    { x = -9, y = -1, tile_attributes = $1AAA },
    ; SpringBeak leg frame part. Stored tile $0A8 at local (-8, -8), palette field 5, size flag clear.
    { x = -8, y = -8, tile_attributes = $1AA8 },
    ; SpringBeak leg frame part. Stored tile $060 at local (-9, 16), palette field 5, size flag set.
    { x = -9, y = 16, tile_attributes = $3A60 }
  ]
}

; SpringBeak leg frame prefix.
SpringBeakFrameC7F9BCParts = pc()+2

dataStruct SpringBeakFrameC7F9BC: NormalOamFrame, {
  parts = [
    ; SpringBeak leg frame prefix.
    { x = -5, y = 20, tile_attributes = $1AAA },
    ; SpringBeak leg frame part. Stored tile $0AA at local (-6, 15), palette field 5, size flag clear.
    { x = -6, y = 15, tile_attributes = $1AAA },
    ; SpringBeak leg frame part. Stored tile $0AA at local (-7, 10), palette field 5, size flag clear.
    { x = -7, y = 10, tile_attributes = $1AAA },
    ; SpringBeak leg frame part. Stored tile $0AA at local (-8, 5), palette field 5, size flag clear.
    { x = -8, y = 5, tile_attributes = $1AAA },
    ; SpringBeak leg frame part. Stored tile $0AA at local (-9, 0), palette field 5, size flag clear.
    { x = -9, y = 0, tile_attributes = $1AAA },
    ; SpringBeak leg frame part. Stored tile $0A8 at local (-8, -8), palette field 5, size flag clear.
    { x = -8, y = -8, tile_attributes = $1AA8 },
    ; SpringBeak leg frame part. Stored tile $060 at local (-9, 22), palette field 5, size flag set.
    { x = -9, y = 22, tile_attributes = $3A60 }
  ]
}

; SpringBeak leg frame prefix.
SpringBeakFrameC7F9DAParts = pc()+2

dataStruct SpringBeakFrameC7F9DA: NormalOamFrame, {
  parts = [
    ; SpringBeak leg frame prefix.
    { x = -5, y = 25, tile_attributes = $1AAA },
    ; SpringBeak leg frame part. Stored tile $0AA at local (-6, 19), palette field 5, size flag clear.
    { x = -6, y = 19, tile_attributes = $1AAA },
    ; SpringBeak leg frame part. Stored tile $0AA at local (-7, 13), palette field 5, size flag clear.
    { x = -7, y = 13, tile_attributes = $1AAA },
    ; SpringBeak leg frame part. Stored tile $0AA at local (-8, 7), palette field 5, size flag clear.
    { x = -8, y = 7, tile_attributes = $1AAA },
    ; SpringBeak leg frame part. Stored tile $0AA at local (-9, 1), palette field 5, size flag clear.
    { x = -9, y = 1, tile_attributes = $1AAA },
    ; SpringBeak leg frame part. Stored tile $0A8 at local (-8, -8), palette field 5, size flag clear.
    { x = -8, y = -8, tile_attributes = $1AA8 },
    ; SpringBeak leg frame part. Stored tile $060 at local (-9, 28), palette field 5, size flag set.
    { x = -9, y = 28, tile_attributes = $3A60 }
  ]
}

; SpringBeak leg frame prefix.
SpringBeakFrameC7F9F8Parts = pc()+2

dataStruct SpringBeakFrameC7F9F8: NormalOamFrame, {
  parts = [
    ; SpringBeak leg frame prefix.
    { x = -5, y = 30, tile_attributes = $1AAA },
    ; SpringBeak leg frame part. Stored tile $0AA at local (-6, 23), palette field 5, size flag clear.
    { x = -6, y = 23, tile_attributes = $1AAA },
    ; SpringBeak leg frame part. Stored tile $0AA at local (-7, 16), palette field 5, size flag clear.
    { x = -7, y = 16, tile_attributes = $1AAA },
    ; SpringBeak leg frame part. Stored tile $0AA at local (-8, 9), palette field 5, size flag clear.
    { x = -8, y = 9, tile_attributes = $1AAA },
    ; SpringBeak leg frame part. Stored tile $0AA at local (-9, 2), palette field 5, size flag clear.
    { x = -9, y = 2, tile_attributes = $1AAA },
    ; SpringBeak leg frame part. Stored tile $0A8 at local (-8, -8), palette field 5, size flag clear.
    { x = -8, y = -8, tile_attributes = $1AA8 },
    ; SpringBeak leg frame part. Stored tile $060 at local (-9, 34), palette field 5, size flag set.
    { x = -9, y = 34, tile_attributes = $3A60 }
  ]
}

; Each slot stores a packed half-extent pair followed by a packed center-offset pair.
dataStruct SpringBeakFinalLegPoseCollisionSlots: BossCollisionSlots, {
  first_body = { half_extents = $D508, center = { x = -121, y = 65 } },
  target = { half_extents = $F9BC, center = { x = -34, y = -31 } },
  second_body = { half_extents = $AB87, center = { x = -2, y = 117 } }
}

; Final Huffman words of the full 16-by-13 title forest. The original Japanese decoder reads
; through the last macroblock in the stream from $C7C500. The preceding twelve bytes also
; serve the USA Spring Beak pose.
StoredFullTitleForestBitstreamTail:
  db $91, $94, $44, $18, $2E, $F3, $89, $DB, $EA, $86, $10, $0C, $71, $E2, $F7, $E8
  db $5F, $AB, $4B, $CE, $B5, $1A, $93, $89, $F3, $E8, $B7, $35, $FE, $37, $5B, $84
  db $A2, $5E, $11, $85, $06, $18, $63, $A3, $1F, $9F, $8F, $7A, $AB, $95, $49, $37
  db $35, $A8, $31, $71, $C7, $E7, $49, $A3, $0F, $7A, $76, $DA, $ED, $72, $84, $EA
  db $58, $6F, $43, $7B, $C4, $9C, $9E, $AE, $07, $54, $23, $EB, $CB, $09, $A5, $E7
  db $D0, $EB, $FC, $C8, $B6, $46, $EF, $01, $F9, $89, $A7, $6F, $F9, $BA, $D9, $5E
  db $38, $45, $65, $1A, $31, $C7, $1B, $B7, $68, $E5, $B2, $9E, $88, $AF, $A8, $7E
  db $74, $71, $31, $BD, $64, $5E, $9E, $5A, $D9, $19, $B9, $96, $06, $84, $AD, $38
  db $E1, $FD, $88, $AB, $1A, $72, $BD, $70, $FF, $B6, $D7, $A9, $98, $6A, $A0, $8C
  db $47, $8A, $61, $35, $BD, $67, $91, $C3, $63, $6C, $2A, $08, $C7, $13, $F2, $98
  db $4D, $3D, $22, $74, $F3, $AC, $AE, $B2, $A0, $28, $74, $68, $34, $76, $FF, $E7
  db $5B, $AC, $C0, $D4, $6F, $74, $23, $8D, $DB, $D3, $D0, $90, $E5, $37, $96, $FD
  db $80

WorldMapDirectionMarkersPrecedingFFFill:
  fillWith($FF, $001C)
WorldMapDirectionMarkersPageTrailingZero:
  db $00

; Five 4bpp sprite tiles for the world-map compass. The marker strips flip the last tile to
; face the other direction, so both arrows share one stored tile.
; Five OBJ tiles in strip order: N, W, S, E and the shared arrow. OBJ palette zero uses the same 15 visible colors in the day and night tables.
WorldMapDirectionMarkerTiles:
  includeAsset("../assets/images/background-tiles/world-map-direction-marker-tiles.png", "snes.tile.4bpp", layout: { tileOrder: "row-major" }, palette: "embedded")

WorldMapDirectionMarkerTilesEnd:
WorldMapMarkerNorthGlyph = (WorldMapDirectionMarkerTiles+$00)
WorldMapMarkerWestGlyph = (WorldMapDirectionMarkerTiles+$20)
WorldMapMarkerSouthGlyph = (WorldMapDirectionMarkerTiles+$40)
WorldMapMarkerEastGlyph = (WorldMapDirectionMarkerTiles+$60)
WorldMapMarkerArrowGlyph = (WorldMapDirectionMarkerTiles+$80)

; Screen X in pixels and unsigned world height used by the reveal clipping loop. Both lists advance three bytes per row.
struct Mode7RevealObjectRow $0
  .screen_x: db
  .world_height: dw
endstruct

dataStructs Mode7RevealTextRows: Mode7RevealObjectRow count 8 firstindex 0
  [0] = { screen_x = $D2, world_height = $0118 }
  [1] = { screen_x = $78, world_height = $0168 }
  [2] = { screen_x = $A8, world_height = $01B8 }
  [3] = { screen_x = $D2, world_height = $01F4 }
  [4] = { screen_x = $0A, world_height = $0230 }
  [5] = { screen_x = $D2, world_height = $0258 }
  [6] = { screen_x = $60, world_height = $0294 }
  [7] = { screen_x = $78, world_height = $02EE }
endDataStructs

dataStructs Mode7RevealLargeObjectRows: Mode7RevealObjectRow count 8 firstindex 0
  [0] = { screen_x = $50, world_height = $0122 }
  [1] = { screen_x = $C8, world_height = $015E }
  [2] = { screen_x = $20, world_height = $0190 }
  [3] = { screen_x = $78, world_height = $01E0 }
  [4] = { screen_x = $26, world_height = $0208 }
  [5] = { screen_x = $78, world_height = $024C }
  [6] = { screen_x = $37, world_height = $0276 }
  [7] = { screen_x = $D2, world_height = $02DA }
endDataStructs

  incbin "../assets/raw/07f000.bin":$0BD0..$0BE0
MenuBackdropPalette:
  includeAsset("../assets/palettes/rom-palettes.json", "som.palette.bgr555", palette: "C7FBE0")

; Thirty-two planar BG1 tiles paired by the Mode 5 tilemap.
; 32 Mode 5 BG1 tiles in DMA order, using MenuBackdropPalette at $C7FBE0.
MenuBackdropTiles:
  includeAsset("../assets/images/background-tiles/menu-backdrop-tiles.png", "snes.tile.4bpp", layout: { tileOrder: "row-major" }, palette: "embedded")
