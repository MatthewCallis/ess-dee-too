; Reusable event records and declarative glyph encodings.

dataType SomEventBranch
  .opcode_and_bank: db
  .event_slot_low: db
endDataType

macro SomJumpEvent(id)
  emit SomEventBranch, { opcode_and_bank = $10 | ((<id>) >> 8), event_slot_low = (<id>) & $FF }
endmacro

macro SomCallEvent(id)
  emit SomEventBranch, { opcode_and_bank = $20 | ((<id>) >> 8), event_slot_low = (<id>) & $FF }
endmacro

dataType SomActivateActor
  .opcode: db = $2B
  .selector: db
endDataType

dataType SomAddPartyMoney
  .opcode: db = $36
  .amountGp: dw
endDataType

dataType SomAppendChoiceColumn
  .opcode: db = $5A
  .column: db
endDataType

dataType SomBeginCreditsScroll
  .opcode: db = $7D
endDataType

dataType SomCannonTravel
  .opcode: db = $1D
  .route: db
endDataType

dataType SomChangeRoom
  .opcode: db
  .exitIdLow: db
endDataType

dataType SomClearDialogueWindow
  .opcode: db = $52
endDataType

dataType SomCloseDialogueWindow
  .opcode: db = $51
endDataType

dataType SomDeactivateActor
  .opcode: db = $2C
  .selector: db
endDataType

dataType SomDecrementStoryNibble
  .opcode: db = $2A
  .selector: db
endDataType

dataType SomDispatchDialogueChoice
  .opcode: db = $5B
endDataType

dataType SomEndCreditsScroll
  .opcode: db = $7E
endDataType

dataType SomEndEvent
  .opcode: db = $00
endDataType

dataType SomEndPartySceneHold
  .opcode: db = $07
endDataType

dataType SomEraseSuspendedDialogueService
  .opcode: db = $5E
endDataType

dataType SomGatherOtherPartyActors
  .opcode: db = $03
endDataType

dataType SomGiveItem
  .opcode: db = $1E
  .itemId: db
endDataType

dataType SomHoldPartyControl
  .opcode: db = $06
endDataType

dataType SomIfTalkingPartyMember
  .opcode: db = $38
  .playerSlot: db
endDataType

dataType SomIncrementStoryNibble
  .opcode: db = $29
  .selector: db
endDataType

dataType SomInsertPartyName
  .opcode: db = $57
  .partySlot: db
endDataType

dataType SomLoadCurrentMapExit
  .opcode: db = $1C
  .exitSlot: db
endDataType

dataType SomLoopActorAction
  .opcode: db = $34
  .actorSelector: db
  .action: db
endDataType

dataType SomMoveOrFaceActor
  .opcode: db = $32
  .actorSelector: db
  .directionAndDuration: db
endDataType

dataType SomOpenDialogueWindow
  .opcode: db = $50
endDataType

dataType SomOpenShopRing
  .opcode: db = $0E
endDataType

dataType SomOpenShopWithSelector
  .opcode: db = $2E
  .selector: db
endDataType

dataType SomOpenWeaponUpgradeRing
  .opcode: db = $0F
endDataType

dataType SomPlayActorAction
  .opcode: db = $31
  .actorSelector: db
  .action: db
endDataType

dataType SomPresentSuspendedDialogueService
  .opcode: db = $5D
endDataType

dataType SomQueueAudioRequest
  .opcode: db = $40
  .command: db
  .id: db
  .parameter2: db
  .parameter3: db
endDataType

dataType SomRefreshPartyHpHud
  .opcode: db = $35
endDataType

dataType SomRefreshRoomActors
  .opcode: db = $09
endDataType

dataType SomReloadMapPieces
  .opcode: db = $0A
endDataType

dataType SomResetChoiceColumns
  .opcode: db = $58
endDataType

dataType SomRestoreCharacterResources
  .opcode: db = $2F
  .resourceAndScopeFlags: db
endDataType

dataType SomReturnFromCall
  .opcode: db = $02
endDataType

dataType SomRunSystemOperation
  .opcode: db = $1F
  .operation: db
endDataType

dataType SomScreenEffect
  .opcode: db = $2D
  .mode: db
endDataType

dataType SomScreenTint
  .opcode: db = $2D
  .mode: db
  .targetRgbFlags: dw
endDataType

dataType SomSetDialogueSegmentControl
  .opcode: db = $59
  .flags: db
endDataType

dataType SomSetStoryVariable
  .opcode: db = $30
  .selector: db
  .value: db
endDataType

dataType SomShowCurrentMoney
  .opcode: db = $5F
endDataType

dataType SomSubtractPartyMoney
  .opcode: db = $37
  .amountGp: dw
endDataType

dataType SomTestActorFieldAnyBits
  .opcode: db = $4B
  .actorSelector: db
  .fieldOffset: db
  .literal: db
endDataType

dataType SomTestActorFieldAtLeast
  .opcode: db = $49
  .actorSelector: db
  .fieldOffset: db
  .literal: db
endDataType

dataType SomTestActorFieldAtMost
  .opcode: db = $4A
  .actorSelector: db
  .fieldOffset: db
  .literal: db
endDataType

dataType SomTestActorFieldEqual
  .opcode: db = $4E
  .actorSelector: db
  .fieldOffset: db
  .literal: db
endDataType

dataType SomTestStoryRange
  .opcode: db = $42
  .selector: db
  .inclusiveBounds: db
endDataType

dataType SomTogglePartyVisibility
  .opcode: db
endDataType

dataType SomWaitForActorActions
  .opcode: db = $08
endDataType

dataType SomWaitForInputOrTimer
  .opcode: db = $28
  .timerOrInput: db
endDataType

dataType SomWriteActorPageByte
  .opcode: db = $39
  .actorSelector: db
  .fieldOffset: db
  .value: db
endDataType

dataType SomYieldEvent
  .opcode: db = $01
endDataType

textEncoding SomDialogue
textMap SomDialogue, " abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ0123456789.,/'“”:-%!&?()", $80
textMap SomDialogue, "▼←→↑↓", $CE
textMap SomDialogue, "\n", $7F

; The stored menu copies use a different set of byte pairs from the live dialogue decoder.
textEncoding SomEarlierMenu
textMap SomEarlierMenu, " abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ0123456789", $80
textMap SomEarlierMenu, ".", $BF
textMap SomEarlierMenu, "!", $C8
textAlias SomEarlierMenu, PairTo, "to", [$60]
textAlias SomEarlierMenu, PairTa, "ta", [$61]
textAlias SomEarlierMenu, PairHe, "he", [$62]
textAlias SomEarlierMenu, PairLe, "le", [$63]
textAlias SomEarlierMenu, PairOn, "on", [$64]
textAlias SomEarlierMenu, PairUt, "ut", [$67]
textAlias SomEarlierMenu, PairCk, "ck", [$6A]
textAlias SomEarlierMenu, PairNg, "ng", [$6B]
textAlias SomEarlierMenu, PairRe, "re", [$6C]
textAlias SomEarlierMenu, PairEd, "ed", [$6D]
textAlias SomEarlierMenu, PairAt, "At", [$6E]
textAlias SomEarlierMenu, ControlC3, "<C3>", [$C3]
textAlias SomEarlierMenu, ControlC4, "<C4>", [$C4]
textAlias SomEarlierMenu, ControlCB, "<CB>", [$CB]
textAlias SomEarlierMenu, ControlCC, "<CC>", [$CC]
textAlias SomEarlierMenu, ControlCE, "<CE>", [$CE]
textAlias SomEarlierMenu, PairAn, "an", [$CF]
textAlias SomEarlierMenu, PairCt, "ct", [$D0]
textAlias SomEarlierMenu, PairEn, "en", [$D3]
textAlias SomEarlierMenu, PairOo, "oo", [$D4]
textAlias SomEarlierMenu, PairOw, "ow", [$D5]
textAlias SomEarlierMenu, PairTr, "tr", [$D6]
textAlias SomEarlierMenu, PairAd, "ad", [$D7]
textAlias SomEarlierMenu, PairLl, "ll", [$D9]
textAlias SomEarlierMenu, PairOr, "or", [$DB]
textAlias SomEarlierMenu, PairSe, "Se", [$DC]
textAlias SomEarlierMenu, PairAm, "am", [$DD]
textAlias SomEarlierMenu, PairEp, "ep", [$E0]
textAlias SomEarlierMenu, PairEPeriod, "e.", [$E2]
textAlias SomEarlierMenu, PairRt, "rt", [$E4]
textAlias SomEarlierMenu, PairSs, "ss", [$E5]
textAlias SomEarlierMenu, PairFi, "fi", [$ED]
textAlias SomEarlierMenu, PairIs, "is", [$F0]
textAlias SomEarlierMenu, PairOu, "ou", [$F4]
textAlias SomEarlierMenu, PairBa, "Ba", [$F8]
textAlias SomEarlierMenu, PairAg, "ag", [$FB]

; The alternate copy uses different pairs. Case follows the retained US-font transcription.
textEncoding SomAlternateMenu
textMap SomAlternateMenu, " abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ0123456789", $80
textMap SomAlternateMenu, ".", $BF
textMap SomAlternateMenu, "!", $C8
textAlias SomAlternateMenu, PairLe, "le", [$64]
textAlias SomAlternateMenu, PairNg, "ng", [$6A]
textAlias SomAlternateMenu, PairRe, "re", [$6B]
textAlias SomAlternateMenu, PairEd, "ed", [$6D]
textAlias SomAlternateMenu, PairAn, "an", [$CC]
textAlias SomAlternateMenu, PairEn, "en", [$D0]
textAlias SomAlternateMenu, PairOo, "oo", [$D1]
textAlias SomAlternateMenu, PairOw, "ow", [$D2]
textAlias SomAlternateMenu, PairTr, "tr", [$D3]
textAlias SomAlternateMenu, PairLl, "ll", [$D7]
textAlias SomAlternateMenu, PairEp, "ep", [$DD]
textAlias SomAlternateMenu, PairBa, "Ba", [$E4]
textAlias SomAlternateMenu, PairFi, "fi", [$EC]
textAlias SomAlternateMenu, PairGe, "ge", [$EE]
textAlias SomAlternateMenu, PairAg, "ag", [$F5]
textAlias SomAlternateMenu, PairAm, "am", [$F6]
textAlias SomAlternateMenu, PairDa, "Da", [$F8]
textAlias SomAlternateMenu, PairDI, "DI", [$F9]
textAlias SomAlternateMenu, PairDEnd, "d!", [$FA]
textAlias SomAlternateMenu, PairFr, "Fr", [$FD]

textEncoding SomCredits
textMap SomCredits, "ABCDEFGHIJKLMNOPQRSTUVWXYZ", $41
textMap SomCredits, " ", $20
textMap SomCredits, ".", $2E
textMap SomCredits, "\n", $7F

; The older ending text selects the Japanese font and its prefix-coded glyph pages.
textEncoding SomJapanese
textMap SomJapanese, "あいうえおかきくけこさしすせそたちつてとなにぬねのはひふへほまみむめもやゆよらりるれろわんをっゃゅょぁぃぅぇぉがぎぐげござじずぜぞだぢづでどばびぶべぼぱぴぷぺぽ", $0A
textMap SomJapanese, "アイウエオカキクケコサシスセソタチツテトナニヌネノハヒフヘホマミムメモヤユヨラリルレロワンヲッャュョァィゥェォガギグゲゴザジズゼゾダヂヅデドバビブベボパピプペポ", $8A
textMap SomJapanese, "、", $00
textMap SomJapanese, "！", $02
textMap SomJapanese, "‥", $05
textMap SomJapanese, "『", $08
textMap SomJapanese, " ", $7F
textMap SomJapanese, "消", $109
textMap SomJapanese, "私", $128
textMap SomJapanese, "生", $136
textMap SomJapanese, "変", $196
textMap SomJapanese, "神", $1B5
textMap SomJapanese, "獣", $1BE
textMap SomJapanese, "\n", $200
textPage SomJapanese, $000, $07F, $80
textPage SomJapanese, $080, $0FF, $80, $60, 8
textPage SomJapanese, $100, $17F, $80, $68, 4
textPage SomJapanese, $180, $1FF, $80, $6C, 4
textPage SomJapanese, $200, $200, $7F
