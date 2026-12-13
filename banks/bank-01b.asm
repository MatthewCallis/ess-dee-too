; Generated bank 01B.

org $DB0000

BossGraphics1ACompressedTiles:
  includeAsset("../assets/images/enemy/boss-db0000-tiles.png", "som.boss.graphics", storage: "lz-rle", byteLength: 3044, native: "../assets/native/boss-db0000.bin")

; Record $08 expands these mask groups to two WRAM tile runs.
MinotaurAndGorgonBullMaskedGraphics:
  includeAsset("../assets/images/enemy/minotaur-gorgon-bull-frames.png", "som.boss.graphics", layout: "../assets/images/enemy/minotaur-gorgon-bull-frames.layout.json", palettes: "../assets/palettes/rom-palettes.json", segment: "minotaur-gorgon-bull-tiles", storage: "rle", byteLength: 8086)
; Hexas streams use MSB-first masks with two decoded history bytes. Separate callers
; send the first to VRAM and the second to WRAM. The combined descriptor reads both.
; Hexas direct graphics upload 128 planar tiles. Descriptor $11 also reads past this boundary into the following mask stream.
; Hexas body preview uses the recorded normal palette $C2F63C.
  includeAsset("../assets/images/enemy/boss-db2b7a-tiles.png", "som.boss.graphics", storage: "rle", byteLength: $A37, native: "../assets/native/boss-db2b7a.bin", symbols: { HexasDirectMaskedGraphics: { region: "HexasDirectMaskedGraphics", offset: 0, size: 0 } })
; Hexas working graphics expand 160 planar tiles to WRAM. The preceding descriptor $11 can also read these bytes.
; Hexas serpent preview uses the recorded normal palette $C2FC5C.
  includeAsset("../assets/images/enemy/boss-db35b1-tiles.png", "som.boss.graphics", storage: "rle", byteLength: $F01, native: "../assets/native/boss-db35b1.bin", symbols: { HexasWorkingMaskedGraphics: { region: "HexasWorkingMaskedGraphics", offset: 0, size: 0 } })

; Record $15 carries the shared Vampire and Buffy body tiles.
VampireAndBuffyCompressedTiles:
  includeAsset("../assets/images/enemy/vampire-buffy-frames.png", "som.boss.graphics", layout: "../assets/images/enemy/vampire-buffy-frames.layout.json", palettes: "../assets/palettes/rom-palettes.json", segment: "vampire-buffy-tiles", storage: "rle", byteLength: 5868)

FireGigasBodyCompressedTiles:
  includeAsset("../assets/images/enemy/fire-gigas-frames.png", "som.boss.graphics", layout: "../assets/images/enemy/fire-gigas-frames.layout.json", palettes: "../assets/palettes/rom-palettes.json", native: "../assets/native/boss-db5b9e.bin", segment: "fire-gigas-body", storage: "rle", byteLength: 7090)

; Record $0C supplies both Spikey Tiger and Blue Spike with this one compressed owner.
SpikeyTigerAndBlueSpikeCompressedTiles:
  includeAsset("../assets/images/enemy/spikey-tiger-frames.png", "som.boss.graphics", layout: "../assets/images/enemy/spikey-tiger-frames.layout.json", palettes: "../assets/palettes/rom-palettes.json", segment: "spikey-tiger-tiles", storage: "rle", byteLength: 5942)

; Mantis Ant and Elliott arena graphics
MantisAntAndElliottCompressedTiles:
  includeAsset("../assets/images/enemy/mantis-ant-frames.png", "som.boss.graphics", layout: "../assets/images/enemy/mantis-ant-frames.layout.json", palettes: "../assets/palettes/rom-palettes.json", segment: "mantis-ant-tiles", storage: "lz-rle", byteLength: 3299)

JabberwockyCompressedTiles:
; Jabberwocky body tiles, normal OBJ palette $C2F23C.
  includeAsset("../assets/images/enemy/boss-db9b69-tiles.png", "som.boss.graphics", storage: "lz-rle", byteLength: 2302, native: "../assets/native/boss-db9b69.bin")

SnapDragonPrimaryCompressedTiles:
  includeAsset("../assets/images/enemy/boss-dba467-tiles.png", "som.boss.graphics", storage: "lz-rle", byteLength: 540, native: "../assets/native/boss-dba467.bin")

SnapDragonSecondaryCompressedTiles:
  includeAsset("../assets/images/enemy/boss-dba683-tiles.png", "som.boss.graphics", storage: "lz-rle", byteLength: 1822, native: "../assets/native/boss-dba683.bin")

WallFaceBackgroundCompressedTiles:
  includeAsset("../assets/images/enemy/wall-face-frames.png", "som.boss.graphics", layout: "../assets/images/enemy/wall-face-frames.layout.json", palettes: "../assets/palettes/rom-palettes.json", segment: "wall-face-background-tiles", storage: "lz-rle", byteLength: 1403, native: "../assets/native/boss-dbada1.bin")

; Record $1D's ROM stream expands a 4,096-byte prefix of its 5,120-byte runtime request.
WallFaceObjectCompressedTiles:
  includeAsset("../assets/images/enemy/wall-face-frames.png", "som.boss.graphics", layout: "../assets/images/enemy/wall-face-frames.layout.json", palettes: "../assets/palettes/rom-palettes.json", segment: "wall-face-object-tiles", storage: "lz-rle", byteLength: 2320, native: "../assets/native/boss-dbb31c.bin")

DragonWormCompressedTilePrefix:
; Dragon Worm preview uses the recorded normal palette $C2FA9C.
  includeAsset("../assets/images/enemy/boss-dbbc2c-tiles.png", "som.boss.graphics", storage: "lz-rle", byteLength: 2590, native: "../assets/native/boss-dbbc2c.bin")

; The same compressed tiles feed VRAM word $2000 or $3000 through records $17 and $26.
; Boss descriptors $17 and $26 select the same 128-tile stored stream.
  includeAsset("../assets/images/enemy/boss-dbc64a-tiles.png", "som.boss.graphics", storage: "lz-rle", byteLength: $BB0, native: "../assets/native/boss-dbc64a.bin", symbols: { BossGraphics17And26Lz: { region: "BossGraphics17And26Lz", offset: 0, size: 0 } })

BossGraphics05CompressedTiles:
  includeAsset("../assets/images/enemy/boss-dbd1fa-tiles.png", "som.boss.graphics", storage: "lz-rle", byteLength: 1612, native: "../assets/native/boss-dbd1fa.bin")

BossGraphics23MaskedTiles:
  includeAsset("../assets/images/enemy/boss-dbd846-tiles.png", "som.boss.graphics", storage: "rle", byteLength: 323, native: "../assets/native/boss-dbd846.bin")

SharedBossDefeatParticleCompressedTiles:
  includeAsset("../assets/images/enemy/shared-boss-defeat-frames.png", "som.boss.graphics", layout: "../assets/images/enemy/shared-boss-defeat-frames.layout.json", palettes: "../assets/palettes/rom-palettes.json", native: "../assets/native/boss-dbd989.bin", segment: "shared-defeat-particles", storage: "rle", byteLength: 1206)

BossEffectCacheBlock0:
  includeAsset("../assets/images/enemy/boss-dbde3f-tiles.png", "som.boss.graphics", storage: "rle", byteLength: 609, native: "../assets/native/boss-dbde3f.bin")

BossEffectCacheBlock1:
  includeAsset("../assets/images/enemy/boss-dbe0a0-tiles.png", "som.boss.graphics", storage: "rle", byteLength: 746, native: "../assets/native/boss-dbe0a0.bin")

BossEffectCacheBlock2:
  includeAsset("../assets/images/enemy/boss-dbe38a-tiles.png", "som.boss.graphics", storage: "rle", byteLength: 653, native: "../assets/native/boss-dbe38a.bin")

BossEffectCacheBlock3:
  includeAsset("../assets/images/enemy/boss-dbe617-tiles.png", "som.boss.graphics", storage: "rle", byteLength: 753, native: "../assets/native/boss-dbe617.bin")

BossEffectCacheBlock4:
  includeAsset("../assets/images/enemy/boss-dbe908-tiles.png", "som.boss.graphics", storage: "rle", byteLength: 336, native: "../assets/native/boss-dbe908.bin")

BossEffectCacheBlock5:
  includeAsset("../assets/images/enemy/boss-dbea58-tiles.png", "som.boss.graphics", storage: "rle", byteLength: 245, native: "../assets/native/boss-dbea58.bin")

BossEffectCacheBlock6:
  includeAsset("../assets/images/enemy/boss-dbeb4d-tiles.png", "som.boss.graphics", storage: "rle", byteLength: 732, native: "../assets/native/boss-dbeb4d.bin")

BossEffectCacheBlock7:
  includeAsset("../assets/images/enemy/boss-dbee29-tiles.png", "som.boss.graphics", storage: "rle", byteLength: 537, native: "../assets/native/boss-dbee29.bin")

BossEffectCacheBlock8:
  includeAsset("../assets/images/enemy/boss-dbf042-tiles.png", "som.boss.graphics", storage: "rle", byteLength: 481, native: "../assets/native/boss-dbf042.bin")

BossEffectCacheBlock9:
  includeAsset("../assets/images/enemy/boss-dbf223-tiles.png", "som.boss.graphics", storage: "rle", byteLength: 512, native: "../assets/native/boss-dbf223.bin")

BossEffectCacheBlockA:
  includeAsset("../assets/images/enemy/boss-dbf423-tiles.png", "som.boss.graphics", storage: "rle", byteLength: 453, native: "../assets/native/boss-dbf423.bin")

BossEffectCacheBlockB:
  includeAsset("../assets/images/enemy/boss-dbf5e8-tiles.png", "som.boss.graphics", storage: "rle", byteLength: 437, native: "../assets/native/boss-dbf5e8.bin")
; The cache directory ends with block $0B. Its final 145 encoded bytes repeat here.
dataType BossCacheMaskTail
  .encoded_masks: db[145]
endDataType

dataStruct StoredBossEffectCacheTailCopy: BossCacheMaskTail, {
  encoded_masks = [
    $80, $10, $00, $A0, $80, $00, $00, $DD, $04, $16, $14, $08, $2C, $28, $30, $10,
    $50, $C8, $18, $00, $30, $20, $60, $80, $00, $00, $00, $00, $CC, $28, $30, $50,
    $60, $30, $A0, $C0, $C8, $38, $00, $70, $20, $E0, $80, $00, $00, $00, $00, $CC,
    $20, $30, $40, $60, $30, $80, $C0, $C8, $30, $00, $60, $20, $C0, $80, $00, $00,
    $00, $00, $BD, $10, $08, $08, $0E, $0E, $0F, $F4, $06, $07, $00, $01, $00, $82,
    $30, $10, $80, $00, $03, $20, $C0, $8E, $3F, $1F, $00, $00, $00, $00, $BD, $10,
    $08, $08, $0E, $0E, $0F, $F4, $06, $07, $00, $01, $00, $82, $30, $10, $80, $00,
    $03, $20, $C0, $AE, $3E, $3F, $1E, $00, $00, $00, $00, $7F, $10, $08, $08, $0C,
    $0C, $0E, $0E, $F0, $04, $04, $00, $00, $82, $30, $10, $80, $00, $00, $00, $00,
    $00
  ]
}

BossEffectCacheAllocationTrailingFF:
  fillWith($FF, $00D2)

; Configure DMA channels six and seven for VRAM word writes from bank 7F, then scan seventy-seven
; slot flags at 7E0F55. Skip negative flags; each active slot supplies a key to the paired
; sixty-four-byte upload helper. Preserve the byte loop index around each helper call. Return
; M16/X16 with DB zero; the incoming data bank is not restored.
TileUploads_SubmitActivePairedDmaSlots:
  SEP #$30
  LDA.b #$00
  PHA
  PLB
  LDX.b #$01
  STX.w DMAP6
  STX.w DMAP7
  LDX.b #$18
  STX.w BBAD6
  STX.w BBAD7
  LDX.b #$7F
  STX.w A1B6
  STX.w A1B7
  LDX.b #$00

TileUploads_SubmitActivePairedDmaSlots_NextSlot:
  LDA.l BossTileCache.slot_to_key,x
  BMI TileUploads_SubmitActivePairedDmaSlots_AdvanceSlot
  STA.b BossTileUploadDmaWork.upload_key
  TXA
  PHX
  JSR.w (TileUploads_SubmitPairedSlotDma & $FFFF)
  PLX

TileUploads_SubmitActivePairedDmaSlots_AdvanceSlot:
  INX
  CPX.b #$4D
  BNE TileUploads_SubmitActivePairedDmaSlots_NextSlot
  REP #$30
  RTL

; Submit one paired tile-cache upload. Enter M8/X8 with slot byte A in 0..76, key byte D+68, DB zero
; and channels six/seven configured for VRAM word writes from bank 7F. Byte X intentionally discards
; the saved slot word high byte when indexing the 77-word cache tile table. Configure two 64-byte
; sources 0200 bytes apart and VRAM destinations 0100 words apart; trigger channel six then seven.
; Return M8/X8, DB zero and X 80. The caller owns the VRAM increment mode and upload timing.
TileUploads_SubmitPairedSlotDma:
  STA.b BossTileUploadDmaWork.cache_slot_index
  REP #$20
  LDA.b BossTileUploadDmaWork.upload_key
  AND.w #$00F8
  ASL
  ASL
  STA.b BossTileUploadDmaWork.partial_source_offset
  LDA.b BossTileUploadDmaWork.upload_key
  AND.w #$0007
  ASL
  CLC
  ADC.b BossTileUploadDmaWork.partial_source_offset
  ASL
  ASL
  ASL
  ASL
  ASL
  CMP.w #$2000
  BCC TileUploads_SubmitPairedSlotDma_StoreSource
  CLC
  ADC.w #$2000

TileUploads_SubmitPairedSlotDma_StoreSource:
  CLC
  ADC.w #$2000
  STA.l BossTileUploads[0].source_offset
  LDA.b BossTileUploadDmaWork.cache_slot_index
  ASL
  TAX
  LDA.l BossCacheTileNumbers[0].tile_number,x
  ASL
  ASL
  ASL
  ASL
  CLC
  ADC.w #$6000
  STA.l BossTileUploads[0].vram_word_address
  LDA.w #TILE_UPLOAD_HALF_BYTES
  STA.w DAS6L
  STA.w DAS7L
  LDA.l BossTileUploads[0].source_offset
  STA.w A1T6L
  CLC
  ADC.w #TILE_UPLOAD_SOURCE_PAIR_SPACING_BYTES
  STA.w A1T7L
  LDA.l BossTileUploads[0].vram_word_address
  STA.w VMADDL
  LDX.b #$40
  STX.w MDMAEN
  CLC
  ADC.w #TILE_UPLOAD_DEST_PAIR_SPACING_WORDS
  STA.w VMADDL
  LDX.b #$80
  STX.w MDMAEN
  SEP #$20
  RTS

; The VM doubles the animation selector and reads a bank-C1 low word.
dataStructs BossAnimationDirectory: BossNearTarget count 380 firstindex $000
  ; Boss animation $000 begins with frame offset $BE58, hold until replaced.
  [$000] = { target = (BossAnimation000 & $FFFF) }
  ; Boss animation $001 begins with frame offset $F466, hold until replaced.
  [$001] = { target = (BossAnimation001 & $FFFF) }
  ; Null selector.
  [$002] = { target = $0000 }
  ; Boss animation $003 begins with frame offset $BE60, hold until replaced.
  [$003] = { target = (BossAnimation003 & $FFFF) }
  [$004] = { target = (BossAnimation004 & $FFFF) }
  [$005] = { target = (BossAnimation005 & $FFFF) }
  [$006] = { target = (BossAnimation006 & $FFFF) }
  [$007] = { target = (BossAnimation007 & $FFFF) }
  [$008] = { target = (BossAnimation008 & $FFFF) }
  [$009] = { target = (BossAnimation009 & $FFFF) }
  ; Mantis Ant introductory animation.
  [$00A] = { target = (Animation000APotosPit & $FFFF) }
  [$00B] = { target = (BossAnimation00B & $FFFF) }
  [$00C] = { target = (BossAnimation00C & $FFFF) }
  [$00D] = { target = (BossAnimation00D & $FFFF) }
  [$00E] = { target = (BossAnimation00E & $FFFF) }
  [$00F] = { target = (BossAnimation00F & $FFFF) }
  [$010] = { target = (BossAnimation010 & $FFFF) }
  [$011] = { target = (BossAnimation011 & $FFFF) }
  [$012] = { target = (BossAnimation012 & $FFFF) }
  [$013] = { target = (BossAnimation013 & $FFFF) }
  [$014] = { target = (BossAnimation014 & $FFFF) }
  [$015] = { target = (BossAnimation015 & $FFFF) }
  [$016] = { target = (BossAnimation016 & $FFFF) }
  [$017] = { target = (BossAnimation017 & $FFFF) }
  [$018] = { target = (BossAnimation018 & $FFFF) }
  [$019] = { target = (BossAnimation019 & $FFFF) }
  [$01A] = { target = (BossAnimation01A & $FFFF) }
  [$01B] = { target = (BossAnimation01B & $FFFF) }
  [$01C] = { target = (BossAnimation01C & $FFFF) }
  [$01D] = { target = (BossAnimation01D & $FFFF) }
  [$01E] = { target = (BossAnimation01E & $FFFF) }
  [$01F] = { target = (BossAnimation01F & $FFFF) }
  [$020] = { target = (BossAnimation020 & $FFFF) }
  [$021] = { target = (BossAnimation021 & $FFFF) }
  [$022] = { target = (BossAnimation022 & $FFFF) }
  [$023] = { target = (BossAnimation023 & $FFFF) }
  [$024] = { target = (BossAnimation024 & $FFFF) }
  [$025] = { target = (BossAnimation025 & $FFFF) }
  [$026] = { target = (BossAnimation026 & $FFFF) }
  [$027] = { target = (BossAnimation027 & $FFFF) }
  [$028] = { target = (BossAnimation028 & $FFFF) }
  [$029] = { target = (BossAnimation029 & $FFFF) }
  [$02A] = { target = (BossAnimation02A & $FFFF) }
  [$02B] = { target = (BossAnimation02B & $FFFF) }
  [$02C] = { target = (BossAnimation02C & $FFFF) }
  [$02D] = { target = (BossAnimation02D & $FFFF) }
  [$02E] = { target = (BossAnimation02E & $FFFF) }
  [$02F] = { target = (BossAnimation02F & $FFFF) }
  [$030] = { target = (BossAnimation030 & $FFFF) }
  [$031] = { target = (BossAnimation031 & $FFFF) }
  [$032] = { target = (BossAnimation032 & $FFFF) }
  [$033] = { target = (BossAnimation033 & $FFFF) }
  [$034] = { target = (BossAnimation034 & $FFFF) }
  [$035] = { target = (BossAnimation035 & $FFFF) }
  [$036] = { target = (BossAnimation036 & $FFFF) }
  [$037] = { target = (BossAnimation037 & $FFFF) }
  [$038] = { target = (BossAnimation038 & $FFFF) }
  [$039] = { target = (BossAnimation039 & $FFFF) }
  [$03A] = { target = (BossAnimation03A & $FFFF) }
  [$03B] = { target = (BossAnimation03B & $FFFF) }
  [$03C] = { target = (BossAnimation03C & $FFFF) }
  [$03D] = { target = (BossAnimation03D & $FFFF) }
  [$03E] = { target = (BossAnimation03E & $FFFF) }
  [$03F] = { target = (BossAnimation03F & $FFFF) }
  [$040] = { target = (BossAnimation040 & $FFFF) }
  [$041] = { target = (BossAnimation041 & $FFFF) }
  [$042] = { target = (BossAnimation041 & $FFFF) }
  [$043] = { target = (BossAnimation041 & $FFFF) }
  [$044] = { target = (BossAnimation041 & $FFFF) }
  [$045] = { target = (BossAnimation041 & $FFFF) }
  [$046] = { target = (BossAnimation041 & $FFFF) }
  [$047] = { target = (BossAnimation041 & $FFFF) }
  [$048] = { target = (BossAnimation041 & $FFFF) }
  [$049] = { target = (BossAnimation041 & $FFFF) }
  [$04A] = { target = (BossAnimation041 & $FFFF) }
  [$04B] = { target = (BossAnimation041 & $FFFF) }
  [$04C] = { target = (BossAnimation041 & $FFFF) }
  [$04D] = { target = (BossAnimation041 & $FFFF) }
  [$04E] = { target = (BossAnimation041 & $FFFF) }
  [$04F] = { target = (BossAnimation04F & $FFFF) }
  [$050] = { target = (BossAnimation04F & $FFFF) }
  [$051] = { target = (BossAnimation051 & $FFFF) }
  [$052] = { target = (BossAnimation052 & $FFFF) }
  [$053] = { target = (BossAnimation053 & $FFFF) }
  [$054] = { target = (BossAnimation054 & $FFFF) }
  [$055] = { target = (BossAnimation055 & $FFFF) }
  [$056] = { target = (BossAnimation056 & $FFFF) }
  [$057] = { target = (BossAnimation057 & $FFFF) }
  [$058] = { target = (BossAnimation058 & $FFFF) }
  [$059] = { target = (BossAnimation058 & $FFFF) }
  [$05A] = { target = (BossAnimation05A & $FFFF) }
  [$05B] = { target = (BossAnimation05B & $FFFF) }
  [$05C] = { target = (BossAnimation05C & $FFFF) }
  [$05D] = { target = (BossAnimation05D & $FFFF) }
  [$05E] = { target = (BossAnimation05D & $FFFF) }
  [$05F] = { target = (BossAnimation05F & $FFFF) }
  [$060] = { target = (BossAnimation060 & $FFFF) }
  [$061] = { target = (BossAnimation061 & $FFFF) }
  [$062] = { target = (BossAnimation061 & $FFFF) }
  [$063] = { target = (BossAnimation063 & $FFFF) }
  [$064] = { target = (BossAnimation064 & $FFFF) }
  [$065] = { target = (BossAnimation065 & $FFFF) }
  [$066] = { target = (BossAnimation066 & $FFFF) }
  [$067] = { target = (BossAnimation066 & $FFFF) }
  [$068] = { target = (BossAnimation068 & $FFFF) }
  [$069] = { target = (BossAnimation069 & $FFFF) }
  [$06A] = { target = (BossAnimation06A & $FFFF) }
  [$06B] = { target = (BossAnimation06B & $FFFF) }
  [$06C] = { target = (BossAnimation06C & $FFFF) }
  [$06D] = { target = (BossAnimation06D & $FFFF) }
  [$06E] = { target = (BossAnimation06E & $FFFF) }
  [$06F] = { target = (BossAnimation06F & $FFFF) }
  [$070] = { target = (BossAnimation070 & $FFFF) }
  [$071] = { target = (BossAnimation070 & $FFFF) }
  ; Boss animation $072 begins with select frame bank $C7, frame $C7E022, wait 1 update tick.
  [$072] = { target = (BossAnimation072 & $FFFF) }
  [$073] = { target = (BossAnimation073 & $FFFF) }
  ; Boss animation $074 begins with select frame bank $C7, request sound $004D, frame $C7E08E, wait 1 update tick.
  [$074] = { target = (BossAnimation074 & $FFFF) }
  ; Boss animation $075 begins with select frame bank $C7, frame $C7E0D8, wait 1 update tick.
  [$075] = { target = (BossAnimation075 & $FFFF) }
  ; Boss animation $076 begins with select frame bank $C7, frame $C7E102, wait 1 update tick.
  [$076] = { target = (BossAnimation076 & $FFFF) }
  ; Boss animation $077 begins with select frame bank $C7, frame $C7E15C, wait 2 update ticks.
  [$077] = { target = (BossAnimation077 & $FFFF) }
  [$078] = { target = (BossAnimation078 & $FFFF) }
  [$079] = { target = (BossAnimation079 & $FFFF) }
  [$07A] = { target = (BossAnimation079 & $FFFF) }
  [$07B] = { target = (BossAnimation079 & $FFFF) }
  [$07C] = { target = (BossAnimation079 & $FFFF) }
  [$07D] = { target = (BossAnimation079 & $FFFF) }
  [$07E] = { target = (BossAnimation079 & $FFFF) }
  [$07F] = { target = (BossAnimation07F & $FFFF) }
  [$080] = { target = (BossAnimation080 & $FFFF) }
  [$081] = { target = (BossAnimation081 & $FFFF) }
  [$082] = { target = (BossAnimation082 & $FFFF) }
  [$083] = { target = (BossAnimation083 & $FFFF) }
  [$084] = { target = (BossAnimation084 & $FFFF) }
  [$085] = { target = (BossAnimation085 & $FFFF) }
  [$086] = { target = (BossAnimation086 & $FFFF) }
  [$087] = { target = (BossAnimation087 & $FFFF) }
  [$088] = { target = (BossAnimation088 & $FFFF) }
  [$089] = { target = (BossAnimation089 & $FFFF) }
  [$08A] = { target = (BossAnimation08A & $FFFF) }
  [$08B] = { target = (BossAnimation08B & $FFFF) }
  [$08C] = { target = (BossAnimation08C & $FFFF) }
  [$08D] = { target = (BossAnimation08D & $FFFF) }
  [$08E] = { target = (BossAnimation08E & $FFFF) }
  [$08F] = { target = (BossAnimation08F & $FFFF) }
  [$090] = { target = (BossAnimation090 & $FFFF) }
  [$091] = { target = (BossAnimation091 & $FFFF) }
  [$092] = { target = (BossAnimation092 & $FFFF) }
  [$093] = { target = (BossAnimation093 & $FFFF) }
  [$094] = { target = (BossAnimation094 & $FFFF) }
  [$095] = { target = (BossAnimation095 & $FFFF) }
  [$096] = { target = (BossAnimation096 & $FFFF) }
  [$097] = { target = (BossAnimation097 & $FFFF) }
  [$098] = { target = (BossAnimation098 & $FFFF) }
  [$099] = { target = (BossAnimation099 & $FFFF) }
  [$09A] = { target = (BossAnimation09A & $FFFF) }
  [$09B] = { target = (BossAnimation09B & $FFFF) }
  [$09C] = { target = (BossAnimation09C & $FFFF) }
  [$09D] = { target = (BossAnimation09D & $FFFF) }
  [$09E] = { target = (BossAnimation09E & $FFFF) }
  [$09F] = { target = (BossAnimation09F & $FFFF) }
  [$0A0] = { target = (BossAnimation0A0 & $FFFF) }
  [$0A1] = { target = (BossAnimation0A1 & $FFFF) }
  [$0A2] = { target = (BossAnimation0A1 & $FFFF) }
  [$0A3] = { target = (BossAnimation0A3 & $FFFF) }
  [$0A4] = { target = (BossAnimation0A4 & $FFFF) }
  [$0A5] = { target = (BossAnimation0A4 & $FFFF) }
  [$0A6] = { target = (BossAnimation0A6 & $FFFF) }
  [$0A7] = { target = (BossAnimation0A7 & $FFFF) }
  [$0A8] = { target = (BossAnimation0A8 & $FFFF) }
  [$0A9] = { target = (BossAnimation0A9 & $FFFF) }
  [$0AA] = { target = (BossAnimation0A9 & $FFFF) }
  [$0AB] = { target = (BossAnimation0AB & $FFFF) }
  [$0AC] = { target = (BossAnimation0AC & $FFFF) }
  [$0AD] = { target = (BossAnimation0AC & $FFFF) }
  [$0AE] = { target = (BossAnimation0AE & $FFFF) }
  [$0AF] = { target = (BossAnimation0AF & $FFFF) }
  [$0B0] = { target = (BossAnimation0B0 & $FFFF) }
  [$0B1] = { target = (BossAnimation0B1 & $FFFF) }
  [$0B2] = { target = (BossAnimation0B1 & $FFFF) }
  [$0B3] = { target = (BossAnimation0B3 & $FFFF) }
  [$0B4] = { target = (BossAnimation0B4 & $FFFF) }
  [$0B5] = { target = (BossAnimation0B5 & $FFFF) }
  [$0B6] = { target = (BossAnimation0B6 & $FFFF) }
  [$0B7] = { target = (BossAnimation0B7 & $FFFF) }
  [$0B8] = { target = (BossAnimation0B8 & $FFFF) }
  [$0B9] = { target = (BossAnimation0B9 & $FFFF) }
  [$0BA] = { target = (BossAnimation0BA & $FFFF) }
  [$0BB] = { target = (BossAnimation0BB & $FFFF) }
  [$0BC] = { target = (BossAnimation0BC & $FFFF) }
  [$0BD] = { target = (BossAnimation0BD & $FFFF) }
  [$0BE] = { target = (BossAnimation0BE & $FFFF) }
  [$0BF] = { target = (BossAnimation0BE & $FFFF) }
  [$0C0] = { target = (BossAnimation0C0 & $FFFF) }
  [$0C1] = { target = (BossAnimation0C1 & $FFFF) }
  [$0C2] = { target = (BossAnimation0C2 & $FFFF) }
  [$0C3] = { target = (BossAnimation0C3 & $FFFF) }
  [$0C4] = { target = (BossAnimation0C4 & $FFFF) }
  [$0C5] = { target = (BossAnimation0C5 & $FFFF) }
  [$0C6] = { target = (BossAnimation0C6 & $FFFF) }
  [$0C7] = { target = (BossAnimation0C7 & $FFFF) }
  [$0C8] = { target = (BossAnimation0C8 & $FFFF) }
  [$0C9] = { target = (BossAnimation0C9 & $FFFF) }
  [$0CA] = { target = (BossAnimation0CA & $FFFF) }
  [$0CB] = { target = (BossAnimation0CB & $FFFF) }
  [$0CC] = { target = (BossAnimation0CB & $FFFF) }
  [$0CD] = { target = (BossAnimation0CB & $FFFF) }
  [$0CE] = { target = (BossAnimation0CE & $FFFF) }
  [$0CF] = { target = (BossAnimation0CF & $FFFF) }
  [$0D0] = { target = (BossAnimation0D0 & $FFFF) }
  [$0D1] = { target = (BossAnimation0D1 & $FFFF) }
  [$0D2] = { target = (BossAnimation0D2 & $FFFF) }
  [$0D3] = { target = (BossAnimation0D3 & $FFFF) }
  [$0D4] = { target = (BossAnimation0D4 & $FFFF) }
  [$0D5] = { target = (BossAnimation0D5 & $FFFF) }
  [$0D6] = { target = (BossAnimation0D6 & $FFFF) }
  [$0D7] = { target = (BossAnimation0D7 & $FFFF) }
  [$0D8] = { target = (BossAnimation0D8 & $FFFF) }
  [$0D9] = { target = (BossAnimation0D9 & $FFFF) }
  [$0DA] = { target = (BossAnimation0DA & $FFFF) }
  [$0DB] = { target = (BossAnimation0DB & $FFFF) }
  [$0DC] = { target = (BossAnimation0DC & $FFFF) }
  [$0DD] = { target = (BossAnimation0DD & $FFFF) }
  [$0DE] = { target = (BossAnimation0DE & $FFFF) }
  [$0DF] = { target = (BossAnimation0DF & $FFFF) }
  [$0E0] = { target = (BossAnimation0E0 & $FFFF) }
  [$0E1] = { target = (BossAnimation0E1 & $FFFF) }
  [$0E2] = { target = (BossAnimation0E1 & $FFFF) }
  [$0E3] = { target = (BossAnimation0E1 & $FFFF) }
  [$0E4] = { target = (BossAnimation0E1 & $FFFF) }
  [$0E5] = { target = (BossAnimation0E1 & $FFFF) }
  ; Elliott pit animation using the first stored pose pair.
  [$0E6] = { target = (Animation00E6PotosPit & $FFFF) }
  ; Elliott pit initialization animation using the second stored pose pair.
  [$0E7] = { target = (Animation00E7PotosPit & $FFFF) }
  [$0E8] = { target = (BossAnimation0E8 & $FFFF) }
  [$0E9] = { target = (BossAnimation0E9 & $FFFF) }
  [$0EA] = { target = (BossAnimation0EA & $FFFF) }
  [$0EB] = { target = (BossAnimation0EB & $FFFF) }
  [$0EC] = { target = (BossAnimation0EC & $FFFF) }
  [$0ED] = { target = (BossAnimation0ED & $FFFF) }
  [$0EE] = { target = (BossAnimation0EE & $FFFF) }
  [$0EF] = { target = (BossAnimation0EF & $FFFF) }
  [$0F0] = { target = (BossAnimation0F0 & $FFFF) }
  [$0F1] = { target = (BossAnimation0F1 & $FFFF) }
  [$0F2] = { target = (BossAnimation0F2 & $FFFF) }
  [$0F3] = { target = (BossAnimation0F3 & $FFFF) }
  [$0F4] = { target = (BossAnimation0F4 & $FFFF) }
  [$0F5] = { target = (BossAnimation0F5 & $FFFF) }
  [$0F6] = { target = (BossAnimation0F6 & $FFFF) }
  [$0F7] = { target = (BossAnimation0F7 & $FFFF) }
  [$0F8] = { target = (BossAnimation0F8 & $FFFF) }
  [$0F9] = { target = (BossAnimation0F9 & $FFFF) }
  [$0FA] = { target = (BossAnimation0FA & $FFFF) }
  [$0FB] = { target = (BossAnimation0FB & $FFFF) }
  [$0FC] = { target = (BossAnimation0FC & $FFFF) }
  [$0FD] = { target = (BossAnimation0FD & $FFFF) }
  [$0FE] = { target = (BossAnimation0FE & $FFFF) }
  [$0FF] = { target = (BossAnimation0FF & $FFFF) }
  [$100] = { target = (BossAnimation100 & $FFFF) }
  [$101] = { target = (BossAnimation101 & $FFFF) }
  [$102] = { target = (BossAnimation102 & $FFFF) }
  [$103] = { target = (BossAnimation103 & $FFFF) }
  [$104] = { target = (BossAnimation104 & $FFFF) }
  [$105] = { target = (BossAnimation105 & $FFFF) }
  [$106] = { target = (BossAnimation106 & $FFFF) }
  [$107] = { target = (BossAnimation107 & $FFFF) }
  [$108] = { target = (BossAnimation108 & $FFFF) }
  [$109] = { target = (BossAnimation109 & $FFFF) }
  [$10A] = { target = (BossAnimation10A & $FFFF) }
  [$10B] = { target = (BossAnimation10B & $FFFF) }
  [$10C] = { target = (BossAnimation10C & $FFFF) }
  [$10D] = { target = (BossAnimation10D & $FFFF) }
  [$10E] = { target = (BossAnimation10E & $FFFF) }
  [$10F] = { target = (BossAnimation10F & $FFFF) }
  [$110] = { target = (BossAnimation110 & $FFFF) }
  [$111] = { target = (BossAnimation111 & $FFFF) }
  [$112] = { target = (BossAnimation112 & $FFFF) }
  [$113] = { target = (BossAnimation113 & $FFFF) }
  [$114] = { target = (BossAnimation114 & $FFFF) }
  [$115] = { target = (BossAnimation115 & $FFFF) }
  [$116] = { target = (BossAnimation116 & $FFFF) }
  [$117] = { target = (BossAnimation117 & $FFFF) }
  [$118] = { target = (BossAnimation118 & $FFFF) }
  [$119] = { target = (BossAnimation119 & $FFFF) }
  [$11A] = { target = (BossAnimation11A & $FFFF) }
  [$11B] = { target = (BossAnimation11B & $FFFF) }
  [$11C] = { target = (BossAnimation11C & $FFFF) }
  [$11D] = { target = (BossAnimation11D & $FFFF) }
  [$11E] = { target = (BossAnimation11E & $FFFF) }
  [$11F] = { target = (BossAnimation11F & $FFFF) }
  [$120] = { target = (BossAnimation120 & $FFFF) }
  [$121] = { target = (BossAnimation121 & $FFFF) }
  [$122] = { target = (BossAnimation122 & $FFFF) }
  [$123] = { target = (BossAnimation123 & $FFFF) }
  [$124] = { target = (BossAnimation124 & $FFFF) }
  [$125] = { target = (BossAnimation125 & $FFFF) }
  [$126] = { target = (BossAnimation126 & $FFFF) }
  [$127] = { target = (BossAnimation127 & $FFFF) }
  [$128] = { target = (BossAnimation128 & $FFFF) }
  [$129] = { target = (BossAnimation128 & $FFFF) }
  [$12A] = { target = (BossAnimation12A & $FFFF) }
  [$12B] = { target = (BossAnimation12B & $FFFF) }
  [$12C] = { target = (BossAnimation12C & $FFFF) }
  [$12D] = { target = (BossAnimation12D & $FFFF) }
  [$12E] = { target = (BossAnimation12E & $FFFF) }
  [$12F] = { target = (BossAnimation12F & $FFFF) }
  [$130] = { target = (BossAnimation130 & $FFFF) }
  [$131] = { target = (BossAnimation131 & $FFFF) }
  [$132] = { target = (BossAnimation132 & $FFFF) }
  [$133] = { target = (BossAnimation133 & $FFFF) }
  [$134] = { target = (BossAnimation134 & $FFFF) }
  [$135] = { target = (BossAnimation135 & $FFFF) }
  [$136] = { target = (BossAnimation136 & $FFFF) }
  [$137] = { target = (BossAnimation137 & $FFFF) }
  [$138] = { target = (BossAnimation138 & $FFFF) }
  [$139] = { target = (BossAnimation139 & $FFFF) }
  [$13A] = { target = (BossAnimation13A & $FFFF) }
  [$13B] = { target = (BossAnimation13A & $FFFF) }
  [$13C] = { target = (BossAnimation13C & $FFFF) }
  [$13D] = { target = (BossAnimation13D & $FFFF) }
  [$13E] = { target = (BossAnimation13E & $FFFF) }
  [$13F] = { target = (BossAnimation13F & $FFFF) }
  [$140] = { target = (BossAnimation13F & $FFFF) }
  [$141] = { target = (BossAnimation141 & $FFFF) }
  [$142] = { target = (BossAnimation142 & $FFFF) }
  [$143] = { target = (BossAnimation142 & $FFFF) }
  [$144] = { target = (BossAnimation144 & $FFFF) }
  [$145] = { target = (BossAnimation145 & $FFFF) }
  [$146] = { target = (BossAnimation146 & $FFFF) }
  [$147] = { target = (BossAnimation147 & $FFFF) }
  [$148] = { target = (BossAnimation148 & $FFFF) }
  [$149] = { target = (BossAnimation149 & $FFFF) }
  [$14A] = { target = (BossAnimation14A & $FFFF) }
  [$14B] = { target = (BossAnimation14B & $FFFF) }
  [$14C] = { target = (BossAnimation14C & $FFFF) }
  [$14D] = { target = (BossAnimation14D & $FFFF) }
  [$14E] = { target = (BossAnimation14E & $FFFF) }
  [$14F] = { target = (BossAnimation14F & $FFFF) }
  [$150] = { target = (BossAnimation150 & $FFFF) }
  [$151] = { target = (BossAnimation151And152 & $FFFF) }
  [$152] = { target = (BossAnimation151And152 & $FFFF) }
  [$153] = { target = (BossAnimation153 & $FFFF) }
  [$154] = { target = (BossAnimation154 & $FFFF) }
  [$155] = { target = (BossAnimation155 & $FFFF) }
  [$156] = { target = (BossAnimation156 & $FFFF) }
  [$157] = { target = (BossAnimation157 & $FFFF) }
  [$158] = { target = (BossAnimation158 & $FFFF) }
  [$159] = { target = (BossAnimation159 & $FFFF) }
  [$15A] = { target = (BossAnimation159 & $FFFF) }
  [$15B] = { target = (BossAnimation15B & $FFFF) }
  ; Boss animation $15C begins with request sound $0015, select frame bank $DB, frame $DBFD52, wait 1 update tick.
  [$15C] = { target = (BossAnimation15C & $FFFF) }
  [$15D] = { target = (BossAnimation15D & $FFFF) }
  [$15E] = { target = (BossAnimation15E & $FFFF) }
  [$15F] = { target = (BossAnimation15F & $FFFF) }
  [$160] = { target = (BossAnimation160 & $FFFF) }
  [$161] = { target = (BossAnimation161 & $FFFF) }
  [$162] = { target = (BossAnimation162 & $FFFF) }
  [$163] = { target = (BossAnimation163 & $FFFF) }
  [$164] = { target = (BossAnimation164 & $FFFF) }
  [$165] = { target = (BossAnimation165 & $FFFF) }
  [$166] = { target = (BossAnimation166 & $FFFF) }
  [$167] = { target = (BossAnimation167 & $FFFF) }
  [$168] = { target = (BossAnimation168 & $FFFF) }
  [$169] = { target = (BossAnimation169 & $FFFF) }
  [$16A] = { target = (BossAnimation16A & $FFFF) }
  [$16B] = { target = (BossAnimation16B & $FFFF) }
  [$16C] = { target = (BossAnimation16C & $FFFF) }
  [$16D] = { target = (BossAnimation16D & $FFFF) }
  [$16E] = { target = (BossAnimation16E & $FFFF) }
  [$16F] = { target = (BossAnimation16F & $FFFF) }
  [$170] = { target = (BossAnimation170 & $FFFF) }
  [$171] = { target = (BossAnimation171 & $FFFF) }
  [$172] = { target = (BossAnimation172 & $FFFF) }
  [$173] = { target = (BossAnimation173 & $FFFF) }
  [$174] = { target = (BossAnimation174 & $FFFF) }
  [$175] = { target = (BossAnimation175 & $FFFF) }
  [$176] = { target = (BossAnimation176 & $FFFF) }
  [$177] = { target = (BossAnimation177 & $FFFF) }
  [$178] = { target = (BossAnimation178 & $FFFF) }
  [$179] = { target = (BossAnimation179 & $FFFF) }
  [$17A] = { target = (BossAnimation17A & $FFFF) }
  [$17B] = { target = (BossAnimation17B & $FFFF) }
endDataStructs
assert BossAnimationDirectory[0].target == BossAnimationPointer000.offset

dataStruct FrameBossAnimation16FPose00: NormalOamFrame, { parts = [{ x = -24, y = -32, tile_attributes = $1F84 }] }

dataStruct FrameBossAnimation16FPose01: NormalOamFrame, { parts = [{ x = -24, y = -32, tile_attributes = $1F88 }] }

dataStruct FrameBossAnimation16FPose02: NormalOamFrame, {
  parts = [
    { x = -32, y = -40, tile_attributes = $1FC2 },
    { x = -32, y = -24, tile_attributes = $9FC2 },
    { x = -16, y = -24, tile_attributes = $DFC2 },
    { x = -16, y = -40, tile_attributes = $5FC2 },
    { x = 8, y = -8, tile_attributes = $1F84 }
  ]
}

dataStruct FrameBossAnimation16FPose03: NormalOamFrame, {
  parts = [
    { x = -32, y = -40, tile_attributes = $1FC0 },
    { x = -32, y = -24, tile_attributes = $9FC0 },
    { x = -16, y = -24, tile_attributes = $DFC0 },
    { x = -16, y = -40, tile_attributes = $5FC0 },
    { x = 8, y = -8, tile_attributes = $1F88 },
    { x = -32, y = 8, tile_attributes = $1F84 }
  ]
}

dataStruct FrameBossAnimation16FPose04: NormalOamFrame, {
  parts = [
    { x = 0, y = -16, tile_attributes = $1FC2 },
    { x = 0, y = 0, tile_attributes = $9FC2 },
    { x = 16, y = 0, tile_attributes = $DFC2 },
    { x = 16, y = -16, tile_attributes = $5FC2 },
    { x = -32, y = 8, tile_attributes = $1F88 }
  ]
}

dataStruct FrameBossAnimation16FPose05: NormalOamFrame, {
  parts = [
    { x = 0, y = -16, tile_attributes = $1FC0 },
    { x = 0, y = 0, tile_attributes = $9FC0 },
    { x = 16, y = 0, tile_attributes = $DFC0 },
    { x = 16, y = -16, tile_attributes = $5FC0 },
    { x = -40, y = 0, tile_attributes = $1FC2 },
    { x = -40, y = 16, tile_attributes = $9FC2 },
    { x = -24, y = 0, tile_attributes = $5FC2 },
    { x = -24, y = 16, tile_attributes = $DFC2 },
    { x = 0, y = 16, tile_attributes = $1F84 }
  ]
}

dataStruct FrameBossAnimation16FPose06: NormalOamFrame, {
  parts = [
    { x = -40, y = 0, tile_attributes = $1FC0 },
    { x = -40, y = 16, tile_attributes = $9FC0 },
    { x = -24, y = 16, tile_attributes = $DFC0 },
    { x = -24, y = 0, tile_attributes = $5FC0 },
    { x = 0, y = 16, tile_attributes = $1F88 }
  ]
}

dataStruct FrameBossAnimation16FPose07: NormalOamFrame, {
  parts = [
    { x = -8, y = 8, tile_attributes = $1FC2 },
    { x = 8, y = 8, tile_attributes = $5FC2 },
    { x = 8, y = 24, tile_attributes = $DFC2 },
    { x = -8, y = 24, tile_attributes = $9FC2 }
  ]
}

dataStruct FrameBossAnimation16FPose08: NormalOamFrame, {
  parts = [
    { x = -8, y = 8, tile_attributes = $1FC0 },
    { x = -8, y = 24, tile_attributes = $9FC0 },
    { x = 8, y = 24, tile_attributes = $DFC0 },
    { x = 8, y = 8, tile_attributes = $5FC0 }
  ]
}

; Defeat particle, small bright disk.
dataStruct FrameBossDefeatSmallDisk: BossOamPose, {
  frame = {
    parts = [{ x = -8, y = -24, tile_attributes = $1F8C }]
  },
  collision = {
    first_body = { half_extents = $0000 },
    target = { half_extents = $0606, center = { x = 0, y = 0 } },
    second_body = { half_extents = $0000 }
  }
}

; Defeat particle, broad bright disk.
dataStruct FrameBossDefeatBroadDisk: BossOamPose, {
  frame = {
    parts = [{ x = -8, y = -24, tile_attributes = $1F8A }]
  },
  collision = {
    first_body = { half_extents = $0000 },
    target = { half_extents = $0808, center = { x = 0, y = 0 } },
    second_body = { half_extents = $0000 }
  }
}

; Defeat particle, round bright disk.
dataStruct FrameBossDefeatRoundDisk: BossOamPose, {
  frame = {
    parts = [
      { x = -16, y = -32, tile_attributes = $5F8E },
      { x = 0, y = -32, tile_attributes = $1F8E },
      { x = 0, y = -16, tile_attributes = $9F8E },
      { x = -16, y = -16, tile_attributes = $DF8E }
    ]
  },
  collision = {
    first_body = { half_extents = $0000 },
    target = { half_extents = $0C0C, center = { x = 0, y = 0 } },
    second_body = { half_extents = $0000 }
  }
}

; Defeat particle, lower edge opening.
dataStruct FrameBossDefeatOpening: BossOamPose, {
  frame = {
    parts = [
      { x = -16, y = -32, tile_attributes = $1F80 },
      { x = 0, y = -32, tile_attributes = $5F80 },
      { x = -16, y = -16, tile_attributes = $1FA0 },
      { x = 0, y = -16, tile_attributes = $5FA0 }
    ]
  },
  collision = {
    first_body = { half_extents = $0000 },
    target = { half_extents = $1010, center = { x = 0, y = 0 } },
    second_body = { half_extents = $0000 }
  }
}

; Defeat particle, bright upper crescent.
dataStruct FrameBossDefeatCrescent: BossOamPose, {
  frame = {
    parts = [
      { x = -16, y = -32, tile_attributes = $5F82 },
      { x = 0, y = -32, tile_attributes = $1F82 },
      { x = -16, y = -16, tile_attributes = $5FA2 },
      { x = 0, y = -16, tile_attributes = $1FA2 }
    ]
  },
  collision = {
    first_body = { half_extents = $0000 },
    target = { half_extents = $1010, center = { x = 0, y = 0 } },
    second_body = { half_extents = $0000 }
  }
}

; Defeat particle, orange outline.
dataStruct FrameBossDefeatOutline: BossOamPose, {
  frame = {
    parts = [
      { x = -16, y = -32, tile_attributes = $1F84 },
      { x = 0, y = -32, tile_attributes = $5F84 },
      { x = -16, y = -16, tile_attributes = $1FA4 },
      { x = 0, y = -16, tile_attributes = $5FA4 }
    ]
  },
  collision = {
    first_body = { half_extents = $0000 },
    target = { half_extents = $1414, center = { x = 0, y = 0 } },
    second_body = { half_extents = $0000 }
  }
}

; Defeat particle, broken red outline.
dataStruct FrameBossDefeatBrokenOutline: BossOamPose, {
  frame = {
    parts = [
      { x = -16, y = -32, tile_attributes = $5F86 },
      { x = 0, y = -32, tile_attributes = $1F86 },
      { x = -16, y = -16, tile_attributes = $5FA6 },
      { x = 0, y = -16, tile_attributes = $1FA6 }
    ]
  },
  collision = {
    first_body = { half_extents = $0000 },
    target = { half_extents = $1414, center = { x = 0, y = 0 } },
    second_body = { half_extents = $0000 }
  }
}

; Defeat particle, faint red fragments.
dataStruct FrameBossDefeatFragments: BossOamPose, {
  frame = {
    parts = [
      { x = -16, y = -32, tile_attributes = $5F88 },
      { x = 0, y = -32, tile_attributes = $1F88 },
      { x = -16, y = -16, tile_attributes = $5FA8 },
      { x = 0, y = -16, tile_attributes = $1FA8 }
    ]
  },
  collision = {
    first_body = { half_extents = $0000 },
    target = { half_extents = $1414, center = { x = 0, y = 0 } },
    second_body = { half_extents = $0000 }
  }
}

dataStruct FrameBossAnimation171Pose00: NormalOamFrame, {
  parts = [
    { x = -24, y = 16, tile_attributes = $2A0C },
    { x = 8, y = 16, tile_attributes = $4A0C },
    { x = 8, y = 32, tile_attributes = $4A2C },
    { x = -8, y = 48, tile_attributes = $0C22 },
    { x = -24, y = 48, tile_attributes = $0A40 },
    { x = 8, y = 48, tile_attributes = $4A40 },
    { x = -24, y = 0, tile_attributes = $0C28 },
    { x = 8, y = 0, tile_attributes = $4C28 },
    { x = -8, y = 0, tile_attributes = $0C0A },
    { x = -56, y = -16, tile_attributes = $2C24 },
    { x = 24, y = -16, tile_attributes = $6C24 },
    { x = -56, y = 16, tile_attributes = $0C2A },
    { x = 40, y = 16, tile_attributes = $4C2A },
    { x = -40, y = 16, tile_attributes = $0C22 },
    { x = 24, y = 16, tile_attributes = $4C22 },
    { x = 24, y = 32, tile_attributes = $4C22 },
    { x = 24, y = 48, tile_attributes = $4C22 },
    { x = -40, y = 32, tile_attributes = $0C22 },
    { x = -40, y = 48, tile_attributes = $0C22 },
    { x = -56, y = 32, tile_attributes = $0A22 },
    { x = 40, y = 32, tile_attributes = $4A22 },
    { x = -56, y = 48, tile_attributes = $0A40 },
    { x = 40, y = 48, tile_attributes = $4A40 },
    { x = -88, y = 32, tile_attributes = $2A20 },
    { x = -72, y = 16, tile_attributes = $0A20 },
    { x = 56, y = 32, tile_attributes = $6A20 },
    { x = 56, y = 16, tile_attributes = $4A20 }
  ]
}

dataStruct FrameBossAnimation173Pose00: NormalOamFrame, {
  parts = [
    { x = -96, y = -48, tile_attributes = $0C44 },
    { x = -48, y = -64, tile_attributes = $0C44 },
    { x = -64, y = -96, tile_attributes = $0C40 },
    { x = -64, y = -80, tile_attributes = $0C42 },
    { x = 32, y = -64, tile_attributes = $0C44 },
    { x = 48, y = -96, tile_attributes = $0C40 },
    { x = 48, y = -80, tile_attributes = $0C42 },
    { x = 80, y = -48, tile_attributes = $0C44 },
    { x = 112, y = 0, tile_attributes = $0C44 },
    { x = 32, y = 80, tile_attributes = $0C44 },
    { x = 96, y = 64, tile_attributes = $0C44 },
    { x = 80, y = 32, tile_attributes = $0C40 },
    { x = 80, y = 48, tile_attributes = $0C42 },
    { x = -128, y = 0, tile_attributes = $0C44 },
    { x = -48, y = 80, tile_attributes = $0C44 },
    { x = -112, y = 64, tile_attributes = $0C44 },
    { x = -96, y = 32, tile_attributes = $0C40 },
    { x = -96, y = 48, tile_attributes = $0C42 }
  ]
}

dataStruct FrameBossAnimation174Pose00: NormalOamFrame, {
  parts = [
    { x = -32, y = 16, tile_attributes = $0E86 },
    { x = -32, y = 16, tile_attributes = $0E86 },
    { x = 16, y = 0, tile_attributes = $0E86 },
    { x = 0, y = 24, tile_attributes = $0E86 },
    { x = -45, y = 0, tile_attributes = $0E86 }
  ]
}

dataStruct FrameBossAnimation174Pose01: NormalOamFrame, {
  parts = [
    { x = -36, y = 20, tile_attributes = $0E88 },
    { x = 26, y = 3, tile_attributes = $0E88 },
    { x = 2, y = 29, tile_attributes = $0E88 },
    { x = -49, y = 2, tile_attributes = $0E88 },
    { x = -16, y = 16, tile_attributes = $0E86 },
    { x = 16, y = 16, tile_attributes = $0E86 }
  ]
}

dataStruct FrameBossAnimation174Pose02: NormalOamFrame, {
  parts = [
    { x = -40, y = 23, tile_attributes = $0E8A },
    { x = 33, y = 6, tile_attributes = $0E8A },
    { x = 3, y = 37, tile_attributes = $0E8A },
    { x = -53, y = 4, tile_attributes = $0E8A },
    { x = -16, y = 22, tile_attributes = $0E88 },
    { x = 20, y = 20, tile_attributes = $0E88 }
  ]
}

dataStruct FrameBossAnimation174Pose03: NormalOamFrame, {
  parts = [
    { x = -42, y = 26, tile_attributes = $0E8C },
    { x = 42, y = 11, tile_attributes = $0E8C },
    { x = 4, y = 40, tile_attributes = $0E8C },
    { x = -61, y = 6, tile_attributes = $0E8C },
    { x = -16, y = 27, tile_attributes = $0E8A },
    { x = 24, y = 24, tile_attributes = $0E8A }
  ]
}

dataStruct FrameBossAnimation174Pose04: NormalOamFrame, {
  parts = [
    { x = -16, y = 31, tile_attributes = $0E8C },
    { x = 28, y = 28, tile_attributes = $0E8C }
  ]
}

dataStruct FrameBossAnimation175Pose00: BossOamPose, {
  frame = {
    parts = [
      { x = -2, y = -7, tile_attributes = $1FAE },
      { x = 12, y = -7, tile_attributes = $1FAE }
    ]
  },
  collision = {
    first_body = { half_extents = $0000 },
    target = { half_extents = $0404, center = { x = 20, y = 0 } },
    second_body = { half_extents = $0000 }
  }
}

; Normal effect source parts; cache/palette remapping belongs to the actor lifetime.
dataStruct FrameBossAnimation176Pose00: BossOamPose, {
  frame = {
    parts = [
      { x = 0, y = -5, tile_attributes = $1FAA },
      { x = 16, y = 3, tile_attributes = $1FAA }
    ]
  },
  collision = {
    first_body = { half_extents = $0000 },
    target = { half_extents = $0404, center = { x = 24, y = 11 } },
    second_body = { half_extents = $0000 }
  }
}

; Normal effect source parts; cache/palette remapping belongs to the actor lifetime.
dataStruct FrameBossAnimation177Pose00: BossOamPose, {
  frame = {
    parts = [
      { x = 0, y = 0, tile_attributes = $1FA6 },
      { x = 14, y = 14, tile_attributes = $1FA6 }
    ]
  },
  collision = {
    first_body = { half_extents = $0000 },
    target = { half_extents = $0404, center = { x = 22, y = 22 } },
    second_body = { half_extents = $0000 }
  }
}

; Count-bounded native frame prefix; source colors, visibility and animation timing are separate.
dataStruct FrameBossAnimation178Pose00: BossOamPose, {
  frame = {
    parts = [
      { x = -4, y = 0, tile_attributes = $1FA8 },
      { x = 4, y = 16, tile_attributes = $1FA8 }
    ]
  },
  collision = {
    first_body = { half_extents = $0000 },
    target = { half_extents = $0404, center = { x = 12, y = 24 } },
    second_body = { half_extents = $0000 }
  }
}

dataStruct FrameBossAnimation179Pose00: BossOamPose, {
  frame = {
    parts = [
      { x = -8, y = -1, tile_attributes = $1FAC },
      { x = -8, y = 13, tile_attributes = $1FAC }
    ]
  },
  collision = {
    first_body = { half_extents = $0000 },
    target = { half_extents = $0404, center = { x = 0, y = 21 } },
    second_body = { half_extents = $0000 }
  }
}

NativeSourceStart1BFF8A:
  incsrc "../assets/native/stored-boss-quarter-wave.asm"
  assert pc() - NativeSourceStart1BFF8A == $000076
  assert StoredSineQuarterWaveTailCopy - NativeSourceStart1BFF8A == $000000
