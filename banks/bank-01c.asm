; Generated bank 01C.

org $DC0000

; Room palette captions identify the native layout preview in
; ../assets/images/background-tiles/previews/room-NNNN-metatiles.png (four-digit room ID).

; Room graphics kind 6 indexes 32-byte tiles from this address, even where other asset types
; interrupt the physical sequence.
RoomGraphics4BppIndexBase:
; Room $018, BG palette row 5 at $CCC2EA.
  includeAsset("../assets/images/background-tiles/4bpp-dc0000.png", "snes.tile.4bpp", layout: { tileOrder: "row-major" }, palette: "embedded")

; The Jump Frog/Blue Orb allocation ends with one solid index-$F slot.
; Named frame tiles $DC01C0-$DC021F; palette $C828BA.
; One $FF-filled tile slot between the Jump Frog and Blue Orb native strips.
  includeAsset("../assets/images/enemy/jump-frog-frames.png", "som.sprite.frames", layout: "../assets/images/enemy/jump-frog-frames.layout.json", palettes: "../assets/palettes/rom-palettes.json", symbols: { JumpFrogBodyGraphicsBase: { region: "JumpFrogBodyGraphicsBase", offset: 0, size: 0 },
    JumpFrogBlueOrbStoredFFTileSlot: { region: "JumpFrogBlueOrbStoredFFTileSlot", offset: $02E0, size: $20 }
  })

; Thirty solid index-$F positions stay within the Blue Orb allocation before Morie.
; Thirty $FF-filled tile slots between the Blue Orb and Morie strips.
BlueOrbFrameTileSegmentAtDC04C0:
  includeAsset("../assets/images/objects/blue-orb-frames.png", "som.sprite.frames", layout: "../assets/images/objects/blue-orb-frames.layout.json", palettes: "../assets/palettes/rom-palettes.json", symbols: {
    BlueOrbMorieStoredFFTileSlots: { region: "BlueOrbMorieStoredFFTileSlots", offset: $0080, size: $3C0 }
  })

MorieFrameTileStrip:
  includeAsset("../assets/images/npc/morie-frames.png", "som.sprite.frames", layout: "../assets/images/npc/morie-frames.layout.json", segment: "entity-b9-tiles", palettes: "../assets/palettes/rom-palettes.json")

; Elinee's allocation ends with a blank before the Pandora Woman base.
; The reviewed blank tile slot between the Elinee and Pandora Woman strips.
ElineeFrameTileStrip:
  includeAsset("../assets/images/npc/elinee-frames.png", "som.sprite.frames", layout: "../assets/images/npc/elinee-frames.layout.json", palettes: "../assets/palettes/rom-palettes.json", symbols: {
    ElineePandoraWomanStoredZeroTileSlot: { region: "ElineePandoraWomanStoredZeroTileSlot", offset: $05E0, size: $20 }
  })

PandoraWomanFrameTileStrip:
  includeAsset("../assets/images/npc/pandora-woman-frames.png", "som.sprite.frames", layout: "../assets/images/npc/pandora-woman-frames.layout.json", segment: "entity-bc-tiles", palettes: "../assets/palettes/rom-palettes.json")

PandoraKingFrameTileStrip:
  includeAsset("../assets/images/npc/pandora-king-frames.png", "som.sprite.frames", layout: "../assets/images/npc/pandora-king-frames.layout.json", segment: "pandora-king-tiles", palettes: "../assets/palettes/rom-palettes.json")

; Actor $BE retains 35 blank slots before Sheex.
; Entity $BE's D0 descriptor starts at $DC2C80; five decoded native frames use 37 tiles.
; The rest of this allocation is 35 stored blank tiles before the Sheex strip.
; Native palette for actor $BE ($C82644).
EntityBENativeFrameTiles:
  includeAsset("../assets/images/actor/entity-be-native-tiles.png", "snes.tile.4bpp", layout: { tileOrder: "row-major" }, palette: "embedded", symbols: {
    EntityBEStoredZeroTileSlots: { region: "EntityBEStoredZeroTileSlots", offset: $04A0, size: $460 }
  })

SheexFrameTileStrip:
  includeAsset("../assets/images/npc/sheex-frames.png", "som.sprite.frames", layout: "../assets/images/npc/sheex-frames.layout.json", palettes: "../assets/palettes/rom-palettes.json")

; D0 descriptor bases and decoded D2 frame tiles bound these adjacent actor allocations.
; $DC4B20 is a stored E0 tile absent from the decoded frame lists.
; Native palette for actor $E0 ($C82A40).
EntityE0NativeTileAllocation:
  includeAsset("../assets/images/actor/entity-e0-native-tiles.png", "snes.tile.4bpp", layout: { tileOrder: "row-major" }, palette: "embedded")

; Native palette for actor $E1 ($C82A5E).
EntityE1NativeTileAllocation:
  includeAsset("../assets/images/actor/entity-e1-native-tiles.png", "snes.tile.4bpp", layout: { tileOrder: "row-major" }, palette: "embedded")

; Actor $E2 retains its final solid index-$F slot before the shared $98/$88 base.
; One $FF tile separates the E2 allocation from the next shared base.
; Native palette for actor $E2 ($C82A7C).
EntityE2NativeFrameTiles:
  includeAsset("../assets/images/actor/entity-e2-native-tiles.png", "snes.tile.4bpp", layout: { tileOrder: "row-major" }, palette: "embedded", symbols: {
    EntityE2StoredFFTileSlot: { region: "EntityE2StoredFFTileSlot", offset: $06A0, size: $20 }
  })

; Entities $98 and $88 share a tile base but select disjoint stored frame lists.
; Native palette for actor $98 ($C821D0). Alternate view for actor $88 ($C81FF0) in actor/previews/.
Entity98And88SharedNativeFrameTiles:
  includeAsset("../assets/images/actor/entity-98-88-shared-native-tiles.png", "snes.tile.4bpp", layout: { tileOrder: "row-major" }, palette: "embedded")

; Actors $EC and $ED select distinct frames from this shared sheet, which ends with a blank tile.
; Native palette for actor $EC ($C82BA8). Alternate view for actor $ED ($C82BC6) in actor/previews/.
EntityECAndEDSharedNativeFrameTiles:
  includeAsset("../assets/images/actor/entity-ec-ed-shared-native-tiles.png", "snes.tile.4bpp", layout: { tileOrder: "row-major" }, palette: "embedded", symbols: {
    EntityECEDStoredZeroTileSlot: { region: "EntityECEDStoredZeroTileSlot", offset: $0160, size: $20 }
  })

; Adjacent segments share this atlas and emit in physical ROM order.
SnowmanFrameTileStrip:
  includeAsset("../assets/images/enemy/snowman-frames.png", "som.sprite.frames", layout: "../assets/images/enemy/snowman-frames.layout.json", palettes: "../assets/palettes/rom-palettes.json", symbols: {
    SnowmanFrameReferencedTilesAtDC63E0: { region: "SnowmanFrameReferencedTilesAtDC63E0", offset: $0160, size: $260 }
  })

FlyingDragonFrameTileSegmentAtDC6640:
  includeAsset("../assets/images/npc/flying-dragon-frames.png", "som.sprite.frames", layout: "../assets/images/npc/flying-dragon-frames.layout.json", palettes: "../assets/palettes/rom-palettes.json", segment: "entity-cc-ice-1")

WaterSeedFrameTileStrip:
  includeAsset("../assets/images/objects/water-seed-frames.png", "som.sprite.frames", layout: "../assets/images/objects/water-seed-frames.layout.json", segment: "water-seed-tiles", palettes: "../assets/palettes/rom-palettes.json")

; Two stored zero slots sit between the Cannon strips. Each pose keeps its original palette and indices.
; Named frame tiles $DC6BC0-$DC6BFF; palette $C8296E.
; Named frame tiles $DC6C00-$DC6DDF; palette $C8298C.
; Named frame tiles $DC6DE0-$DC6F1F; palette $C829E6.
; Named frame tiles $DC6F20-$DC707F; palette $C829C8.
; Named frame tiles $DC7080-$DC727F; palette $C82A04.
; Two zero-filled tile slots separate the adjacent Cannon atlas strips.
; Named frame tiles $DC72C0-$DC72FF; palette $C828D8.
  includeAsset("../assets/images/objects/cannon-frames.png", "som.sprite.frames", layout: "../assets/images/objects/cannon-frames.layout.json", palettes: "../assets/palettes/rom-palettes.json", symbols: {
    CannonBodyTileBase: { region: "CannonBodyTileBase", offset: $0000, size: $6C0 },
    CannonMiddleLeftFirstRunTiles: { region: "cannonMiddleLeftFirstRun", offset: $0040, size: $20 },
    CannonMiddleLeftLastRunTiles: { region: "cannonMiddleLeftLastRun", offset: $0180, size: $20 },
    CannonStoredZeroTileSlotsBetweenStrips: { region: "CannonStoredZeroTileSlotsBetweenStrips", offset: $06C0, size: $40 }
  })

StoveFrameTileSegmentAtDC7880:
  includeAsset("../assets/images/objects/stove-frames.png", "som.sprite.frames", layout: "../assets/images/objects/stove-frames.layout.json", palettes: "../assets/palettes/rom-palettes.json", segment: "stove-ice-1")

; Fourteen stored Stove tiles follow its observed frame tiles. Thirteen $FF tiles
; then separate them from Boy, Girl and Sprite heads; two Girl tiles duplicate her atlas.
; No decoded frame or retained replay reads this view. One emitter retains all three runs.
  includeAsset("../assets/images/background-tiles/4bpp-dc7b00.png", "snes.tile.4bpp", layout: { tileOrder: "row-major" }, palette: "embedded", anchors: { stoveTiles: $000, ffTileSlots: $1C0, boyHead: $360, girlHead: $3E0, spriteHead: $460 }, symbols: { StoredStoveTilesAtDC7B00: "stoveTiles", StoredFFTileSlotsBetweenNativeTileRuns: "ffTileSlots", StoredBoyHeadAtDC7E60: "boyHead", StoredGirlHeadAtDC7EE0: "girlHead", StoredSpriteHeadAtDC7F60: "spriteHead" })

; Shared transparent Potos actor tile remains separate from the Stove and party head sheet. Actor $D3 selects it in $D27827.
PotosActorSharedBlankTileDC7FE0:
  includeAsset("../assets/images/npc/potos-actor-blank-dc7fe0.png", "snes.tile.4bpp", layout: { tileOrder: "row-major" }, palette: "embedded")

RoomAnimatedBackgroundFrames00To31:
; Room $064, BG palette row 6 at $CCDA00.
  includeAsset("../assets/images/background-tiles/animated-dc8000.png", "snes.tile.4bpp", layout: { tileOrder: "row-major" }, palette: "embedded")

RoomAnimatedBackgroundFrames32To47:
; Room $10E, BG palette row 3 at $CCA382. Opening waterfall actor DMA also reads tile 88.
; With sprite bank $DC and offset $CB00, the actor reads the same 32 bytes as room frame $25.
  includeAsset("../assets/images/background-tiles/animated-dcc000.png", "snes.tile.4bpp",
    layout: { tileOrder: "row-major" }, palette: "embedded",
    anchors: { actorFallback: $0B00 }, symbols: { ActorAtlasRoomFrameFallback: "actorFallback" })

dataStructs MantisMovementSequences
  ; East
  [0] = { offset = (MantisModeSequences[8] & $FFFF) }
  ; Southeast
  [1] = { offset = (MantisModeSequences[8] & $FFFF) }
  ; South
  [2] = { offset = (MantisModeSequences[10] & $FFFF) }
  ; Southwest
  [3] = { offset = (MantisModeSequences[6] & $FFFF) }
  ; West
  [4] = { offset = (MantisModeSequences[6] & $FFFF) }
  ; Northwest
  [5] = { offset = (MantisModeSequences[18] & $FFFF) }
  ; North
  [6] = { offset = (MantisModeSequences[12] & $FFFF) }
  ; Northeast
  [7] = { offset = (MantisModeSequences[22] & $FFFF) }
endDataStructs

dataStructs MantisCloseSequences
  ; East
  [0] = { offset = (MantisModeSequences[28] & $FFFF) }
  ; Southeast
  [1] = { offset = (MantisModeSequences[28] & $FFFF) }
  ; South
  [2] = { offset = (MantisModeSequences[26] & $FFFF) }
  ; Southwest
  [3] = { offset = (MantisModeSequences[30] & $FFFF) }
  ; West
  [4] = { offset = (MantisModeSequences[30] & $FFFF) }
  ; Northwest
  [5] = { offset = (MantisModeSequences[26] & $FFFF) }
  ; North
  [6] = { offset = (MantisModeSequences[26] & $FFFF) }
  ; Northeast
  [7] = { offset = (MantisModeSequences[26] & $FFFF) }
endDataStructs

dataStructs MetalMantisFarSequences
  ; Binary choice 0
  [0] = { offset = (MantisModeSequences[45] & $FFFF) }
  ; Binary choice 1
  [1] = { offset = (MantisModeSequences[43] & $FFFF) }
endDataStructs

dataStructs MetalMantisMiddleSequences
  ; Binary choice 0
  [0] = { offset = (MantisModeSequences[41] & $FFFF) }
  ; Binary choice 1
  [1] = { offset = (MantisModeSequences[41] & $FFFF) }
endDataStructs

dataStructs MantisAttackLaunchVectors
  ; East
  [0] = { x_speed = $0002, y_speed = $0002 }
  ; Southeast
  [1] = { x_speed = $0002, y_speed = $0002 }
  ; South
  [2] = { x_speed = $0000, y_speed = $0002 }
  ; Southwest
  [3] = { x_speed = $FFFE, y_speed = $0002 }
  ; West
  [4] = { x_speed = $FFFE, y_speed = $0002 }
  ; Northwest
  [5] = { x_speed = $FFFE, y_speed = $0002 }
  ; North
  [6] = { x_speed = $0000, y_speed = $0002 }
  ; Northeast
  [7] = { x_speed = $0002, y_speed = $0002 }
endDataStructs

dataStructs MantisAttackAccelerations
  ; East
  [0] = { x_speed = $0004, y_speed = $0000 }
  ; Southeast
  [1] = { x_speed = $0004, y_speed = $0004 }
  ; South
  [2] = { x_speed = $0000, y_speed = $0004 }
  ; Southwest
  [3] = { x_speed = $FFFC, y_speed = $0004 }
  ; West
  [4] = { x_speed = $FFFC, y_speed = $0000 }
  ; Northwest
  [5] = { x_speed = $FFFC, y_speed = $FFFC }
  ; North
  [6] = { x_speed = $0000, y_speed = $FFFC }
  ; Northeast
  [7] = { x_speed = $0004, y_speed = $FFFC }
endDataStructs

dataStructs KilroyDirectionalMotionScripts
  ; Four normal-direction near scripts followed by four low-HP scripts; phase 8 is a byte offset.
  [0] = { offset = (KilroyStoredMode07Sequence & $FFFF) }
  ; Normal-HP directional-motion sequence, selector direction 1. Stores mode $04, then terminates
  ; with $FF
  [1] = { offset = (KilroyStoredMode04Sequence & $FFFF) }
  ; Normal-HP directional-motion sequence, selector direction 2. Stores mode $06, then terminates
  ; with $FF
  [2] = { offset = (KilroyStoredMode06Sequence & $FFFF) }
  ; Normal-HP directional-motion sequence, selector direction 3. Stores mode $05, then terminates
  ; with $FF
  [3] = { offset = (KilroyStoredMode05Sequence & $FFFF) }
  ; Latched low-HP directional-motion sequence, selector direction 0. Stores mode $0F, then
  ; terminates with $FF
  [4] = { offset = (KilroyStoredMode0FSequence & $FFFF) }
  ; Latched low-HP directional-motion sequence, selector direction 1. Stores mode $0C, then
  ; terminates with $FF
  [5] = { offset = (KilroyStoredMode0CSequence & $FFFF) }
  ; Latched low-HP directional-motion sequence, selector direction 2. Stores mode $0E, then
  ; terminates with $FF
  [6] = { offset = (KilroyStoredMode0ESequence & $FFFF) }
  ; Latched low-HP directional-motion sequence, selector direction 3. Stores mode $0D, then
  ; terminates with $FF
  [7] = { offset = (KilroyStoredMode0DSequence & $FFFF) }
endDataStructs

dataStructs KilroyNormalCloseAttack0
  ; Normal-phase choice 0, four directional near scripts.
  [0] = { offset = (KilroyStoredMode1BSequence & $FFFF) }
  ; Normal-HP close-attack choice 0, selector direction 1. Stores mode $18, then terminates with $FF
  [1] = { offset = (KilroyStoredMode18Sequence & $FFFF) }
  ; Normal-HP close-attack choice 0, selector direction 2. Stores mode $1A, then terminates with $FF
  [2] = { offset = (KilroyStoredMode1ASequence & $FFFF) }
  ; Normal-HP close-attack choice 0, selector direction 3. Stores mode $19, then terminates with $FF
  [3] = { offset = (KilroyStoredMode19Sequence & $FFFF) }
endDataStructs

dataStructs KilroyNormalCloseAttack1
  ; Normal-phase choice 1, four directional near scripts.
  [0] = { offset = (KilroyStoredMode1FSequence & $FFFF) }
  ; Normal-HP close-attack choice 1, selector direction 1. Stores mode $1C, then terminates with $FF
  [1] = { offset = (KilroyStoredMode1CSequence & $FFFF) }
  ; Normal-HP close-attack choice 1, selector direction 2. Stores mode $1E, then terminates with $FF
  [2] = { offset = (KilroyStoredMode1ESequence & $FFFF) }
  ; Normal-HP close-attack choice 1, selector direction 3. Stores mode $1D, then terminates with $FF
  [3] = { offset = (KilroyStoredMode1DSequence & $FFFF) }
endDataStructs

dataStructs KilroyNormalCloseAttack2
  ; Normal-phase choice 2, four directional near scripts.
  [0] = { offset = (KilroyStoredMode20Sequence & $FFFF) }
  ; Normal-HP close-attack choice 2, selector direction 1. Stores mode $20, then terminates with $FF
  [1] = { offset = (KilroyStoredMode20Sequence & $FFFF) }
  ; Normal-HP close-attack choice 2, selector direction 2. Stores mode $20, then terminates with $FF
  [2] = { offset = (KilroyStoredMode20Sequence & $FFFF) }
  ; Normal-HP close-attack choice 2, selector direction 3. Stores mode $20, then terminates with $FF
  [3] = { offset = (KilroyStoredMode20Sequence & $FFFF) }
endDataStructs

dataStructs KilroyLowHpCloseAttack0
  ; Low-HP choice 0, four directional near scripts.
  [0] = { offset = (KilroyStoredMode13Sequence & $FFFF) }
  ; Latched low-HP close-attack choice 0, selector direction 1. Stores mode $10, then terminates
  ; with $FF
  [1] = { offset = (KilroyStoredMode10Sequence & $FFFF) }
  ; Latched low-HP close-attack choice 0, selector direction 2. Stores mode $12, then terminates
  ; with $FF
  [2] = { offset = (KilroyStoredMode12Sequence & $FFFF) }
  ; Latched low-HP close-attack choice 0, selector direction 3. Stores mode $11, then terminates
  ; with $FF
  [3] = { offset = (KilroyStoredMode11Sequence & $FFFF) }
endDataStructs

dataStructs KilroyLowHpCloseAttack1
  ; Low-HP choice 1, four directional near scripts.
  [0] = { offset = (KilroyStoredMode17Sequence & $FFFF) }
  ; Latched low-HP close-attack choice 1, selector direction 1. Stores mode $14, then terminates
  ; with $FF
  [1] = { offset = (KilroyStoredMode14Sequence & $FFFF) }
  ; Latched low-HP close-attack choice 1, selector direction 2. Stores mode $16, then terminates
  ; with $FF
  [2] = { offset = (KilroyStoredMode16Sequence & $FFFF) }
  ; Latched low-HP close-attack choice 1, selector direction 3. Stores mode $15, then terminates
  ; with $FF
  [3] = { offset = (KilroyStoredMode15Sequence & $FFFF) }
endDataStructs

dataStructs KilroyLowHpCloseAttack2
  ; Low-HP choice 2, four directional near scripts.
  [0] = { offset = (KilroyStoredMode26Sequence & $FFFF) }
  ; Latched low-HP close-attack choice 2, selector direction 1. Stores mode $26, then terminates
  ; with $FF
  [1] = { offset = (KilroyStoredMode26Sequence & $FFFF) }
  ; Latched low-HP close-attack choice 2, selector direction 2. Stores mode $26, then terminates
  ; with $FF
  [2] = { offset = (KilroyStoredMode26Sequence & $FFFF) }
  ; Latched low-HP close-attack choice 2, selector direction 3. Stores mode $26, then terminates
  ; with $FF
  [3] = { offset = (KilroyStoredMode26Sequence & $FFFF) }
endDataStructs

dataStructs KilroyFollowerNormalAppearances
  ; Normal variant, mode $00. Animation $34. Holds until replaced. Cel/frame sequence $C7D224
  ; ($0AAE/$4AAE tiles). Parent selects animation $001F. Timeout 24 ticks.
  [0] = { animation = $34 }
  ; Normal variant, mode $01. Animation $38. Holds until replaced. Cel/frame sequence $C7D256
  ; ($0AC0/$4AC0 tiles). Parent selects animation $002D. Timeout 24 ticks.
  [1] = { animation = $38 }
  ; Normal variant, mode $02. Animation $36. Holds until replaced. Cel/frame sequence $C7D238
  ; ($4A8E/$4AAE tiles). Parent set horizontal flip. Select parent animation $0027. Timeout 24
  ; ticks.
  [2] = { animation = $36 }
  ; Normal variant, mode $03. Animation $36. Holds until replaced. Cel/frame sequence $C7D238
  ; ($4A8E/$4AAE tiles). Parent clear horizontal flip. Select parent animation $0027. Timeout 24
  ; ticks.
  [3] = { animation = $36 }
  ; Normal variant, mode $04. Animation $35. Toggles horizontal mirror. Restarts animation cursor.
  ; Cel/frame sequence $C7D224 ($0AAE/$4AAE tiles), $C7D22E ($0AAE/$4AAE tiles), $C7D22E
  ; ($0AAE/$4AAE tiles), $C7D224 ($0AAE/$4AAE tiles), $C7D22E ($0AAE/$4AAE tiles), $C7D22E
  ; ($0AAE/$4AAE tiles). Parent selects animation $0023. Timeout 24 ticks.
  [4] = { animation = $35 }
  ; Normal variant, mode $05. Animation $39. Toggles horizontal mirror. Restarts animation cursor.
  ; Cel/frame sequence $C7D256 ($0AC0/$4AC0 tiles), $C7D260 ($0AC0/$4AC0 tiles), $C7D260
  ; ($0AC0/$4AC0 tiles), $C7D256 ($0AC0/$4AC0 tiles), $C7D260 ($0AC0/$4AC0 tiles), $C7D260
  ; ($0AC0/$4AC0 tiles). Parent selects animation $0031. Timeout 24 ticks.
  [5] = { animation = $39 }
  ; Normal variant, mode $06. Animation $37. Restarts animation cursor. Cel/frame sequence $C7D238
  ; ($4A8E/$4AAE tiles), $C7D242 ($4A8E/$4AAE tiles), $C7D242 ($4A8E/$4AAE tiles), $C7D238
  ; ($4A8E/$4AAE tiles), $C7D24C ($4A8E/$4AAE tiles), $C7D24C ($4A8E/$4AAE tiles). Parent set
  ; horizontal flip. Select parent animation $002A. Timeout 24 ticks.
  [6] = { animation = $37 }
  ; Normal variant, mode $07. Animation $37. Restarts animation cursor. Cel/frame sequence $C7D238
  ; ($4A8E/$4AAE tiles), $C7D242 ($4A8E/$4AAE tiles), $C7D242 ($4A8E/$4AAE tiles), $C7D238
  ; ($4A8E/$4AAE tiles), $C7D24C ($4A8E/$4AAE tiles), $C7D24C ($4A8E/$4AAE tiles). Parent clear
  ; horizontal flip. Select parent animation $002A. Timeout 24 ticks.
  [7] = { animation = $37 }
  ; Normal variant, mode $08. Animation $3A. Moves with collision and slide. Restarts animation
  ; cursor. Cel/frame sequence $C7D276 ($0C8A tiles), $C7D282 ($0C88 tiles), $C7D276 ($0C8A tiles),
  ; $C7D26A ($0C8C tiles). Parent selects animation $0025. Timeout 24 ticks.
  [8] = { animation = $3A }
  ; Normal variant, mode $09. Animation $3A. Moves with collision and slide. Restarts animation
  ; cursor. Cel/frame sequence $C7D276 ($0C8A tiles), $C7D282 ($0C88 tiles), $C7D276 ($0C8A tiles),
  ; $C7D26A ($0C8C tiles). Parent selects animation $0032. Timeout 24 ticks.
  [9] = { animation = $3A }
  ; Normal variant, mode $0A. Animation $3A. Moves with collision and slide. Restarts animation
  ; cursor. Cel/frame sequence $C7D276 ($0C8A tiles), $C7D282 ($0C88 tiles), $C7D276 ($0C8A tiles),
  ; $C7D26A ($0C8C tiles). Parent set horizontal flip. Select parent animation $002B. Timeout 24
  ; ticks.
  [10] = { animation = $3A }
  ; Normal variant, mode $0B. Animation $3A. Moves with collision and slide. Restarts animation
  ; cursor. Cel/frame sequence $C7D276 ($0C8A tiles), $C7D282 ($0C88 tiles), $C7D276 ($0C8A tiles),
  ; $C7D26A ($0C8C tiles). Parent clear horizontal flip. Select parent animation $002B. Timeout 24
  ; ticks.
  [11] = { animation = $3A }
  ; Normal variant, mode $0C. Animation $3B. Restarts animation cursor. Cel/frame sequence $C7D26A
  ; ($0C8C tiles), $C7D270 ($0CAC tiles). Parent selects animation $0026. Timeout 12 ticks.
  [12] = { animation = $3B }
  ; Normal variant, mode $0D. Animation $3B. Restarts animation cursor. Cel/frame sequence $C7D26A
  ; ($0C8C tiles), $C7D270 ($0CAC tiles). Parent selects animation $0033. Timeout 12 ticks.
  [13] = { animation = $3B }
  ; Normal variant, mode $0E. Animation $3C. Restarts animation cursor. Cel/frame sequence $C7D282
  ; ($0C88 tiles), $C7D288 ($0CA8 tiles). Parent set horizontal flip. Select parent animation $002C.
  ; Timeout 12 ticks.
  [14] = { animation = $3C }
  ; Normal variant, mode $0F. Animation $3C. Restarts animation cursor. Cel/frame sequence $C7D282
  ; ($0C88 tiles), $C7D288 ($0CA8 tiles). Parent clear horizontal flip. Select parent animation
  ; $002C. Timeout 12 ticks.
  [15] = { animation = $3C }
  ; Normal variant, mode $10. Animation $3B. Restarts animation cursor. Cel/frame sequence $C7D26A
  ; ($0C8C tiles), $C7D270 ($0CAC tiles). Parent selects animation $0020. Equip attack weapon
  ; selector $002F.
  [16] = { animation = $3B }
  ; Normal variant, mode $11. Animation $3B. Restarts animation cursor. Cel/frame sequence $C7D26A
  ; ($0C8C tiles), $C7D270 ($0CAC tiles). Parent selects animation $002E. Equip attack weapon
  ; selector $002F.
  [17] = { animation = $3B }
  ; Normal variant, mode $12. Animation $3C. Restarts animation cursor. Cel/frame sequence $C7D282
  ; ($0C88 tiles), $C7D288 ($0CA8 tiles). Parent set horizontal flip. Select parent animation $0028.
  ; Equip attack weapon selector $002F.
  [18] = { animation = $3C }
  ; Normal variant, mode $13. Animation $3C. Restarts animation cursor. Cel/frame sequence $C7D282
  ; ($0C88 tiles), $C7D288 ($0CA8 tiles). Parent clear horizontal flip. Select parent animation
  ; $0028. Equip attack weapon selector $002F.
  [19] = { animation = $3C }
  ; Normal variant, mode $14. Animation $3B. Restarts animation cursor. Cel/frame sequence $C7D26A
  ; ($0C8C tiles), $C7D270 ($0CAC tiles). Parent selects animation $0021. Equip attack weapon
  ; selector $0030.
  [20] = { animation = $3B }
  ; Normal variant, mode $15. Animation $3B. Restarts animation cursor. Cel/frame sequence $C7D26A
  ; ($0C8C tiles), $C7D270 ($0CAC tiles). Parent selects animation $002F. Equip attack weapon
  ; selector $0030.
  [21] = { animation = $3B }
  ; Normal variant, mode $16. Animation $3C. Restarts animation cursor. Cel/frame sequence $C7D282
  ; ($0C88 tiles), $C7D288 ($0CA8 tiles). Parent set horizontal flip. Select parent animation $0028.
  ; Equip attack weapon selector $0030.
  [22] = { animation = $3C }
  ; Normal variant, mode $17. Animation $3C. Restarts animation cursor. Cel/frame sequence $C7D282
  ; ($0C88 tiles), $C7D288 ($0CA8 tiles). Parent clear horizontal flip. Select parent animation
  ; $0028. Equip attack weapon selector $0030.
  [23] = { animation = $3C }
  ; Normal variant, mode $18. Animation $34. Holds until replaced. Cel/frame sequence $C7D224
  ; ($0AAE/$4AAE tiles). Parent selects animation $0020. Equip attack weapon selector $002F.
  [24] = { animation = $34 }
  ; Normal variant, mode $19. Animation $38. Holds until replaced. Cel/frame sequence $C7D256
  ; ($0AC0/$4AC0 tiles). Parent selects animation $002E. Equip attack weapon selector $002F.
  [25] = { animation = $38 }
  ; Normal variant, mode $1A. Animation $36. Holds until replaced. Cel/frame sequence $C7D238
  ; ($4A8E/$4AAE tiles). Parent set horizontal flip. Select parent animation $0028. Equip attack
  ; weapon selector $002F.
  [26] = { animation = $36 }
  ; Normal variant, mode $1B. Animation $36. Holds until replaced. Cel/frame sequence $C7D238
  ; ($4A8E/$4AAE tiles). Parent clear horizontal flip. Select parent animation $0028. Equip attack
  ; weapon selector $002F.
  [27] = { animation = $36 }
  ; Normal variant, mode $1C. Animation $34. Holds until replaced. Cel/frame sequence $C7D224
  ; ($0AAE/$4AAE tiles). Parent selects animation $0021. Equip attack weapon selector $0030.
  [28] = { animation = $34 }
  ; Normal variant, mode $1D. Animation $38. Holds until replaced. Cel/frame sequence $C7D256
  ; ($0AC0/$4AC0 tiles). Parent selects animation $002F. Equip attack weapon selector $0030.
  [29] = { animation = $38 }
  ; Normal variant, mode $1E. Animation $36. Holds until replaced. Cel/frame sequence $C7D238
  ; ($4A8E/$4AAE tiles). Parent set horizontal flip. Select parent animation $0028. Equip attack
  ; weapon selector $0030.
  [30] = { animation = $36 }
  ; Normal variant, mode $1F. Animation $36. Holds until replaced. Cel/frame sequence $C7D238
  ; ($4A8E/$4AAE tiles). Parent clear horizontal flip. Select parent animation $0028. Equip attack
  ; weapon selector $0030.
  [31] = { animation = $36 }
  ; Normal variant, mode $20. Animation $34. Holds until replaced. Cel/frame sequence $C7D224
  ; ($0AAE/$4AAE tiles). Parent selects animation $0024. Equip attack weapon selector $0031. Timeout
  ; 36 ticks.
  [32] = { animation = $34 }
  ; Normal variant, mode $21. Animation $34. Holds until replaced. Cel/frame sequence $C7D224
  ; ($0AAE/$4AAE tiles). Parent selects animation $001F. Queue spell request $021C. Timeout 12
  ; ticks.
  [33] = { animation = $34 }
  ; Normal variant, mode $22. Animation $34. Holds until replaced. Cel/frame sequence $C7D224
  ; ($0AAE/$4AAE tiles). Parent selects animation $0022. Completion hook
  ; Boss_TestTimedActionCompletion.
  [34] = { animation = $34 }
  ; Normal variant, mode $23. Animation $3B. Restarts animation cursor. Cel/frame sequence $C7D26A
  ; ($0C8C tiles), $C7D270 ($0CAC tiles). Parent selects animation $0022. Completion hook
  ; Boss_TestTimedActionCompletion.
  [35] = { animation = $3B }
  ; Normal variant, mode $24. Retain the follower's current appearance. Parent selects animation
  ; $0024. Equip attack weapon selector $0031. Timeout 36 ticks.
  [36] = { animation = $00 }
  ; Normal variant, mode $25. Retain the follower's current appearance. Parent selects animation
  ; $0024. Equip attack weapon selector $0031. Timeout 36 ticks.
  [37] = { animation = $00 }
  ; Normal variant, mode $26. Animation $3B. Restarts animation cursor. Cel/frame sequence $C7D26A
  ; ($0C8C tiles), $C7D270 ($0CAC tiles). Parent selects animation $0024. Equip attack weapon
  ; selector $0031. Timeout 36 ticks.
  [38] = { animation = $3B }
  ; Normal variant, mode $27. Animation $3B. Restarts animation cursor. Cel/frame sequence $C7D26A
  ; ($0C8C tiles), $C7D270 ($0CAC tiles). Parent selects animation $001F. Queue spell request $021C.
  ; Timeout 12 ticks.
  [39] = { animation = $3B }
endDataStructs

dataStructs KilroyFollowerAlternateAppearances
  ; Alternate variant, mode $00. Animation $34. Holds until replaced. Cel/frame sequence $C7D224
  ; ($0AAE/$4AAE tiles). Parent selects animation $001F. Timeout 24 ticks.
  [0] = { animation = $34 }
  ; Alternate variant, mode $01. Animation $38. Holds until replaced. Cel/frame sequence $C7D256
  ; ($0AC0/$4AC0 tiles). Parent selects animation $002D. Timeout 24 ticks.
  [1] = { animation = $38 }
  ; Alternate variant, mode $02. Animation $36. Holds until replaced. Cel/frame sequence $C7D238
  ; ($4A8E/$4AAE tiles). Parent set horizontal flip. Select parent animation $0027. Timeout 24
  ; ticks.
  [2] = { animation = $36 }
  ; Alternate variant, mode $03. Animation $36. Holds until replaced. Cel/frame sequence $C7D238
  ; ($4A8E/$4AAE tiles). Parent clear horizontal flip. Select parent animation $0027. Timeout 24
  ; ticks.
  [3] = { animation = $36 }
  ; Alternate variant, mode $04. Animation $35. Toggles horizontal mirror. Restarts animation
  ; cursor. Cel/frame sequence $C7D224 ($0AAE/$4AAE tiles), $C7D22E ($0AAE/$4AAE tiles), $C7D22E
  ; ($0AAE/$4AAE tiles), $C7D224 ($0AAE/$4AAE tiles), $C7D22E ($0AAE/$4AAE tiles), $C7D22E
  ; ($0AAE/$4AAE tiles). Parent selects animation $0023. Timeout 24 ticks.
  [4] = { animation = $35 }
  ; Alternate variant, mode $05. Animation $39. Toggles horizontal mirror. Restarts animation
  ; cursor. Cel/frame sequence $C7D256 ($0AC0/$4AC0 tiles), $C7D260 ($0AC0/$4AC0 tiles), $C7D260
  ; ($0AC0/$4AC0 tiles), $C7D256 ($0AC0/$4AC0 tiles), $C7D260 ($0AC0/$4AC0 tiles), $C7D260
  ; ($0AC0/$4AC0 tiles). Parent selects animation $0031. Timeout 24 ticks.
  [5] = { animation = $39 }
  ; Alternate variant, mode $06. Animation $37. Restarts animation cursor. Cel/frame sequence
  ; $C7D238 ($4A8E/$4AAE tiles), $C7D242 ($4A8E/$4AAE tiles), $C7D242 ($4A8E/$4AAE tiles), $C7D238
  ; ($4A8E/$4AAE tiles), $C7D24C ($4A8E/$4AAE tiles), $C7D24C ($4A8E/$4AAE tiles). Parent set
  ; horizontal flip. Select parent animation $002A. Timeout 24 ticks.
  [6] = { animation = $37 }
  ; Alternate variant, mode $07. Animation $37. Restarts animation cursor. Cel/frame sequence
  ; $C7D238 ($4A8E/$4AAE tiles), $C7D242 ($4A8E/$4AAE tiles), $C7D242 ($4A8E/$4AAE tiles), $C7D238
  ; ($4A8E/$4AAE tiles), $C7D24C ($4A8E/$4AAE tiles), $C7D24C ($4A8E/$4AAE tiles). Parent clear
  ; horizontal flip. Select parent animation $002A. Timeout 24 ticks.
  [7] = { animation = $37 }
  ; Alternate variant, mode $08. Animation $3A. Moves with collision and slide. Restarts animation
  ; cursor. Cel/frame sequence $C7D276 ($0C8A tiles), $C7D282 ($0C88 tiles), $C7D276 ($0C8A tiles),
  ; $C7D26A ($0C8C tiles). Parent selects animation $0025. Timeout 24 ticks.
  [8] = { animation = $3A }
  ; Alternate variant, mode $09. Animation $3A. Moves with collision and slide. Restarts animation
  ; cursor. Cel/frame sequence $C7D276 ($0C8A tiles), $C7D282 ($0C88 tiles), $C7D276 ($0C8A tiles),
  ; $C7D26A ($0C8C tiles). Parent selects animation $0032. Timeout 24 ticks.
  [9] = { animation = $3A }
  ; Alternate variant, mode $0A. Animation $3A. Moves with collision and slide. Restarts animation
  ; cursor. Cel/frame sequence $C7D276 ($0C8A tiles), $C7D282 ($0C88 tiles), $C7D276 ($0C8A tiles),
  ; $C7D26A ($0C8C tiles). Parent set horizontal flip. Select parent animation $002B. Timeout 24
  ; ticks.
  [10] = { animation = $3A }
  ; Alternate variant, mode $0B. Animation $3A. Moves with collision and slide. Restarts animation
  ; cursor. Cel/frame sequence $C7D276 ($0C8A tiles), $C7D282 ($0C88 tiles), $C7D276 ($0C8A tiles),
  ; $C7D26A ($0C8C tiles). Parent clear horizontal flip. Select parent animation $002B. Timeout 24
  ; ticks.
  [11] = { animation = $3A }
  ; Alternate variant, mode $0C. Animation $3B. Restarts animation cursor. Cel/frame sequence
  ; $C7D26A ($0C8C tiles), $C7D270 ($0CAC tiles). Parent selects animation $0026. Timeout 12 ticks.
  [12] = { animation = $3B }
  ; Alternate variant, mode $0D. Animation $3B. Restarts animation cursor. Cel/frame sequence
  ; $C7D26A ($0C8C tiles), $C7D270 ($0CAC tiles). Parent selects animation $0033. Timeout 12 ticks.
  [13] = { animation = $3B }
  ; Alternate variant, mode $0E. Animation $3C. Restarts animation cursor. Cel/frame sequence
  ; $C7D282 ($0C88 tiles), $C7D288 ($0CA8 tiles). Parent set horizontal flip. Select parent
  ; animation $002C. Timeout 12 ticks.
  [14] = { animation = $3C }
  ; Alternate variant, mode $0F. Animation $3C. Restarts animation cursor. Cel/frame sequence
  ; $C7D282 ($0C88 tiles), $C7D288 ($0CA8 tiles). Parent clear horizontal flip. Select parent
  ; animation $002C. Timeout 12 ticks.
  [15] = { animation = $3C }
  ; Alternate variant, mode $10. Hide the follower by clearing its presence word. Parent selects
  ; animation $0020. Equip attack weapon selector $002F.
  [16] = { animation = $FF }
  ; Alternate variant, mode $11. Hide the follower by clearing its presence word. Parent selects
  ; animation $002E. Equip attack weapon selector $002F.
  [17] = { animation = $FF }
  ; Alternate variant, mode $12. Hide the follower by clearing its presence word. Parent set
  ; horizontal flip. Select parent animation $0028. Equip attack weapon selector $002F.
  [18] = { animation = $FF }
  ; Alternate variant, mode $13. Hide the follower by clearing its presence word. Parent clear
  ; horizontal flip. Select parent animation $0028. Equip attack weapon selector $002F.
  [19] = { animation = $FF }
  ; Alternate variant, mode $14. Hide the follower by clearing its presence word. Parent selects
  ; animation $0021. Equip attack weapon selector $0030.
  [20] = { animation = $FF }
  ; Alternate variant, mode $15. Hide the follower by clearing its presence word. Parent selects
  ; animation $002F. Equip attack weapon selector $0030.
  [21] = { animation = $FF }
  ; Alternate variant, mode $16. Hide the follower by clearing its presence word. Parent set
  ; horizontal flip. Select parent animation $0028. Equip attack weapon selector $0030.
  [22] = { animation = $FF }
  ; Alternate variant, mode $17. Hide the follower by clearing its presence word. Parent clear
  ; horizontal flip. Select parent animation $0028. Equip attack weapon selector $0030.
  [23] = { animation = $FF }
  ; Alternate variant, mode $18. Animation $34. Holds until replaced. Cel/frame sequence $C7D224
  ; ($0AAE/$4AAE tiles). Parent selects animation $0020. Equip attack weapon selector $002F.
  [24] = { animation = $34 }
  ; Alternate variant, mode $19. Animation $38. Holds until replaced. Cel/frame sequence $C7D256
  ; ($0AC0/$4AC0 tiles). Parent selects animation $002E. Equip attack weapon selector $002F.
  [25] = { animation = $38 }
  ; Alternate variant, mode $1A. Animation $36. Holds until replaced. Cel/frame sequence $C7D238
  ; ($4A8E/$4AAE tiles). Parent set horizontal flip. Select parent animation $0028. Equip attack
  ; weapon selector $002F.
  [26] = { animation = $36 }
  ; Alternate variant, mode $1B. Animation $36. Holds until replaced. Cel/frame sequence $C7D238
  ; ($4A8E/$4AAE tiles). Parent clear horizontal flip. Select parent animation $0028. Equip attack
  ; weapon selector $002F.
  [27] = { animation = $36 }
  ; Alternate variant, mode $1C. Animation $34. Holds until replaced. Cel/frame sequence $C7D224
  ; ($0AAE/$4AAE tiles). Parent selects animation $0021. Equip attack weapon selector $0030.
  [28] = { animation = $34 }
  ; Alternate variant, mode $1D. Animation $38. Holds until replaced. Cel/frame sequence $C7D256
  ; ($0AC0/$4AC0 tiles). Parent selects animation $002F. Equip attack weapon selector $0030.
  [29] = { animation = $38 }
  ; Alternate variant, mode $1E. Animation $36. Holds until replaced. Cel/frame sequence $C7D238
  ; ($4A8E/$4AAE tiles). Parent set horizontal flip. Select parent animation $0028. Equip attack
  ; weapon selector $0030.
  [30] = { animation = $36 }
  ; Alternate variant, mode $1F. Animation $36. Holds until replaced. Cel/frame sequence $C7D238
  ; ($4A8E/$4AAE tiles). Parent clear horizontal flip. Select parent animation $0028. Equip attack
  ; weapon selector $0030.
  [31] = { animation = $36 }
  ; Alternate variant, mode $20. Animation $34. Holds until replaced. Cel/frame sequence $C7D224
  ; ($0AAE/$4AAE tiles). Parent selects animation $0024. Equip attack weapon selector $0031. Timeout
  ; 36 ticks.
  [32] = { animation = $34 }
  ; Alternate variant, mode $21. Animation $34. Holds until replaced. Cel/frame sequence $C7D224
  ; ($0AAE/$4AAE tiles). Parent selects animation $001F. Queue spell request $021C. Timeout 12
  ; ticks.
  [33] = { animation = $34 }
  ; Alternate variant, mode $22. Animation $34. Holds until replaced. Cel/frame sequence $C7D224
  ; ($0AAE/$4AAE tiles). Parent selects animation $0022. Completion hook
  ; Boss_TestTimedActionCompletion.
  [34] = { animation = $34 }
  ; Alternate variant, mode $23. Animation $3B. Restarts animation cursor. Cel/frame sequence
  ; $C7D26A ($0C8C tiles), $C7D270 ($0CAC tiles). Parent selects animation $0022. Completion hook
  ; Boss_TestTimedActionCompletion.
  [35] = { animation = $3B }
  ; Alternate variant, mode $24. Retain the follower's current appearance. Parent selects animation
  ; $0024. Equip attack weapon selector $0031. Timeout 36 ticks.
  [36] = { animation = $00 }
  ; Alternate variant, mode $25. Retain the follower's current appearance. Parent selects animation
  ; $0024. Equip attack weapon selector $0031. Timeout 36 ticks.
  [37] = { animation = $00 }
  ; Alternate variant, mode $26. Animation $34. Holds until replaced. Cel/frame sequence $C7D224
  ; ($0AAE/$4AAE tiles). Parent selects animation $0024. Equip attack weapon selector $0031. Timeout
  ; 36 ticks.
  [38] = { animation = $34 }
  ; Alternate variant, mode $27. Animation $34. Holds until replaced. Cel/frame sequence $C7D224
  ; ($0AAE/$4AAE tiles). Parent selects animation $001F. Queue spell request $021C. Timeout 12
  ; ticks.
  [39] = { animation = $34 }
endDataStructs

; The physical mode slots continue through 47. The configured selector reaches at most 39.
KilroyFollowerAlternateAppearancesUnselectedSlots:
  fillWith($3B, 8)
KilroyFollowerAlternateAppearancesTrailingFill:
  fillWith($3B, 3)

dataStructs KilroyFollowerFlipFlags
  ; Mode $00. Clear both horizontal and vertical mirror bits. Parent direction is copied separately.
  [0] = { flags = $00 }
  ; Mode $01. Clear both horizontal and vertical mirror bits. Parent direction is copied separately.
  [1] = { flags = $00 }
  ; Mode $02. Set horizontal mirror bit $40. Vertical mirror remains clear. Parent direction is
  ; copied separately.
  [2] = { flags = $40 }
  ; Mode $03. Clear both horizontal and vertical mirror bits. Parent direction is copied separately.
  [3] = { flags = $00 }
  ; Mode $04. Clear both horizontal and vertical mirror bits. Parent direction is copied separately.
  [4] = { flags = $00 }
  ; Mode $05. Clear both horizontal and vertical mirror bits. Parent direction is copied separately.
  [5] = { flags = $00 }
  ; Mode $06. Set horizontal mirror bit $40. Vertical mirror remains clear. Parent direction is
  ; copied separately.
  [6] = { flags = $40 }
  ; Mode $07. Clear both horizontal and vertical mirror bits. Parent direction is copied separately.
  [7] = { flags = $00 }
  ; Mode $08. Clear both horizontal and vertical mirror bits. Parent direction is copied separately.
  [8] = { flags = $00 }
  ; Mode $09. Clear both horizontal and vertical mirror bits. Parent direction is copied separately.
  [9] = { flags = $00 }
  ; Mode $0A. Set horizontal mirror bit $40. Vertical mirror remains clear. Parent direction is
  ; copied separately.
  [10] = { flags = $40 }
  ; Mode $0B. Clear both horizontal and vertical mirror bits. Parent direction is copied separately.
  [11] = { flags = $00 }
  ; Mode $0C. Clear both horizontal and vertical mirror bits. Parent direction is copied separately.
  [12] = { flags = $00 }
  ; Mode $0D. Clear both horizontal and vertical mirror bits. Parent direction is copied separately.
  [13] = { flags = $00 }
  ; Mode $0E. Set horizontal mirror bit $40. Vertical mirror remains clear. Parent direction is
  ; copied separately.
  [14] = { flags = $40 }
  ; Mode $0F. Clear both horizontal and vertical mirror bits. Parent direction is copied separately.
  [15] = { flags = $00 }
  ; Mode $10. Clear both horizontal and vertical mirror bits. Parent direction is copied separately.
  [16] = { flags = $00 }
  ; Mode $11. Clear both horizontal and vertical mirror bits. Parent direction is copied separately.
  [17] = { flags = $00 }
  ; Mode $12. Clear both horizontal and vertical mirror bits. Parent direction is copied separately.
  [18] = { flags = $00 }
  ; Mode $13. Clear both horizontal and vertical mirror bits. Parent direction is copied separately.
  [19] = { flags = $00 }
  ; Mode $14. Clear both horizontal and vertical mirror bits. Parent direction is copied separately.
  [20] = { flags = $00 }
  ; Mode $15. Clear both horizontal and vertical mirror bits. Parent direction is copied separately.
  [21] = { flags = $00 }
  ; Mode $16. Clear both horizontal and vertical mirror bits. Parent direction is copied separately.
  [22] = { flags = $00 }
  ; Mode $17. Clear both horizontal and vertical mirror bits. Parent direction is copied separately.
  [23] = { flags = $00 }
  ; Mode $18. Clear both horizontal and vertical mirror bits. Parent direction is copied separately.
  [24] = { flags = $00 }
  ; Mode $19. Clear both horizontal and vertical mirror bits. Parent direction is copied separately.
  [25] = { flags = $00 }
  ; Mode $1A. Set horizontal mirror bit $40. Vertical mirror remains clear. Parent direction is
  ; copied separately.
  [26] = { flags = $40 }
  ; Mode $1B. Clear both horizontal and vertical mirror bits. Parent direction is copied separately.
  [27] = { flags = $00 }
  ; Mode $1C. Clear both horizontal and vertical mirror bits. Parent direction is copied separately.
  [28] = { flags = $00 }
  ; Mode $1D. Clear both horizontal and vertical mirror bits. Parent direction is copied separately.
  [29] = { flags = $00 }
  ; Mode $1E. Set horizontal mirror bit $40. Vertical mirror remains clear. Parent direction is
  ; copied separately.
  [30] = { flags = $40 }
  ; Mode $1F. Clear both horizontal and vertical mirror bits. Parent direction is copied separately.
  [31] = { flags = $00 }
  ; Mode $20. Clear both horizontal and vertical mirror bits. Parent direction is copied separately.
  [32] = { flags = $00 }
  ; Mode $21. Clear both horizontal and vertical mirror bits. Parent direction is copied separately.
  [33] = { flags = $00 }
  ; Mode $22. Clear both horizontal and vertical mirror bits. Parent direction is copied separately.
  [34] = { flags = $00 }
  ; Mode $23. Clear both horizontal and vertical mirror bits. Parent direction is copied separately.
  [35] = { flags = $00 }
  ; Mode $24. Set horizontal mirror bit $40. Vertical mirror remains clear. Parent direction is
  ; copied separately.
  [36] = { flags = $40 }
  ; Mode $25. Clear both horizontal and vertical mirror bits. Parent direction is copied separately.
  [37] = { flags = $00 }
  ; Mode $26. Clear both horizontal and vertical mirror bits. Parent direction is copied separately.
  [38] = { flags = $00 }
  ; Mode $27. Clear both horizontal and vertical mirror bits. Parent direction is copied separately.
  [39] = { flags = $00 }
endDataStructs

; Flip values for the stored mode slots beyond the configured selector range.
KilroyFollowerFlipFlagsUnselectedSlots:
  fillWith($00, 8)
KilroyFollowerFlipFlagsTrailingFill:
  fillWith($00, 3)

dataStructs KettleKinDirectionalMotionScripts
  ; Normal phase, followed by low-HP phase
  [0] = { offset = (KettleKinStoredMode07Sequence & $FFFF) }
  ; Normal-HP directional-motion sequence, selector direction 1. Stores mode $04, then terminates
  ; with $FF
  [1] = { offset = (KettleKinStoredMode04Sequence & $FFFF) }
  ; Normal-HP directional-motion sequence, selector direction 2. Stores mode $06, then terminates
  ; with $FF
  [2] = { offset = (KettleKinStoredMode06Sequence & $FFFF) }
  ; Normal-HP directional-motion sequence, selector direction 3. Stores mode $05, then terminates
  ; with $FF
  [3] = { offset = (KettleKinStoredMode05Sequence & $FFFF) }
  ; Latched low-HP directional-motion sequence, selector direction 0. Stores mode $0F, then
  ; terminates with $FF
  [4] = { offset = (KettleKinStoredMode0FSequence & $FFFF) }
  ; Latched low-HP directional-motion sequence, selector direction 1. Stores mode $0C, then
  ; terminates with $FF
  [5] = { offset = (KettleKinStoredMode0CSequence & $FFFF) }
  ; Latched low-HP directional-motion sequence, selector direction 2. Stores mode $0E, then
  ; terminates with $FF
  [6] = { offset = (KettleKinStoredMode0ESequence & $FFFF) }
  ; Latched low-HP directional-motion sequence, selector direction 3. Stores mode $0D, then
  ; terminates with $FF
  [7] = { offset = (KettleKinStoredMode0DSequence & $FFFF) }
endDataStructs

; The close-attack reader selects one of two four-direction tables for each HP phase.
dataStructs KettleKinNormalCloseAttackFirst
  [0] = { offset = (KettleKinStoredMode1BSequence & $FFFF) }
  ; Normal-HP first close-attack sequence, selector direction 1. Stores mode $18, then terminates
  ; with $FF
  [1] = { offset = (KettleKinStoredMode18Sequence & $FFFF) }
  ; Normal-HP first close-attack sequence, selector direction 2. Stores mode $1A, then terminates
  ; with $FF
  [2] = { offset = (KettleKinStoredMode1ASequence & $FFFF) }
  ; Normal-HP first close-attack sequence, selector direction 3. Stores mode $19, then terminates
  ; with $FF
  [3] = { offset = (KettleKinStoredMode19Sequence & $FFFF) }
endDataStructs

dataStructs KettleKinNormalCloseAttackSecond
  [0] = { offset = (KettleKinStoredMode20Sequence & $FFFF) }
  ; Normal-HP second close-attack sequence, selector direction 1. Stores mode $20, then terminates
  ; with $FF
  [1] = { offset = (KettleKinStoredMode20Sequence & $FFFF) }
  ; Normal-HP second close-attack sequence, selector direction 2. Stores mode $20, then terminates
  ; with $FF
  [2] = { offset = (KettleKinStoredMode20Sequence & $FFFF) }
  ; Normal-HP second close-attack sequence, selector direction 3. Stores mode $20, then terminates
  ; with $FF
  [3] = { offset = (KettleKinStoredMode20Sequence & $FFFF) }
endDataStructs

dataStructs KettleKinLowHpCloseAttackFirst
  [0] = { offset = (KettleKinStoredMode2BSequence & $FFFF) }
  ; Latched low-HP first close-attack sequence, selector direction 1. Stores mode $28, then
  ; terminates with $FF
  [1] = { offset = (KettleKinStoredMode28Sequence & $FFFF) }
  ; Latched low-HP first close-attack sequence, selector direction 2. Stores mode $2A, then
  ; terminates with $FF
  [2] = { offset = (KettleKinStoredMode2ASequence & $FFFF) }
  ; Latched low-HP first close-attack sequence, selector direction 3. Stores mode $29, then
  ; terminates with $FF
  [3] = { offset = (KettleKinStoredMode29Sequence & $FFFF) }
endDataStructs

dataStructs KettleKinLowHpCloseAttackSecond
  [0] = { offset = (KettleKinStoredMode30Sequence & $FFFF) }
  ; Latched low-HP second close-attack sequence, selector direction 1. Stores mode $30, then
  ; terminates with $FF
  [1] = { offset = (KettleKinStoredMode30Sequence & $FFFF) }
  ; Latched low-HP second close-attack sequence, selector direction 2. Stores mode $30, then
  ; terminates with $FF
  [2] = { offset = (KettleKinStoredMode30Sequence & $FFFF) }
  ; Latched low-HP second close-attack sequence, selector direction 3. Stores mode $30, then
  ; terminates with $FF
  [3] = { offset = (KettleKinStoredMode30Sequence & $FFFF) }
endDataStructs

dataStructs BullInitialNearPrimarySequences
  ; BullInitialNearPrimarySequences slot 0. Initial selector path. Near-distance band and nonzero
  ; draw from inclusive 0..2. Direction index 0. Shared by Minotaur and Gorgon Bull. Dispatches
  ; BullInitialNearPrimaryDirection0ModeSequence. Stored bytes $0B $FF. Mode $0B (clear horizontal
  ; flip. Select animation $0067. Timeout 12 ticks).
  [0] = { offset = (BullInitialNearPrimaryDirection0ModeSequence & $FFFF) }
  ; BullInitialNearPrimarySequences slot 1. Initial selector path. Near-distance band and nonzero
  ; draw from inclusive 0..2. Direction index 1. Shared by Minotaur and Gorgon Bull. Dispatches
  ; BullInitialNearPrimaryDirection1ModeSequence. Stored bytes $08 $FF. Mode $08 (select animation
  ; $0055. Timeout 12 ticks).
  [1] = { offset = (BullInitialNearPrimaryDirection1ModeSequence & $FFFF) }
  ; BullInitialNearPrimarySequences slot 2. Initial selector path. Near-distance band and nonzero
  ; draw from inclusive 0..2. Direction index 2. Shared by Minotaur and Gorgon Bull. Dispatches
  ; BullInitialNearPrimaryDirection2ModeSequence. Stored bytes $0A $FF. Mode $0A (set horizontal
  ; flip. Select animation $0067. Timeout 12 ticks).
  [2] = { offset = (BullInitialNearPrimaryDirection2ModeSequence & $FFFF) }
  ; BullInitialNearPrimarySequences slot 3. Initial selector path. Near-distance band and nonzero
  ; draw from inclusive 0..2. Direction index 3. Shared by Minotaur and Gorgon Bull. Dispatches
  ; BullInitialNearPrimaryDirection3ModeSequence. Stored bytes $09 $FF. Mode $09 (select animation
  ; $005E. Timeout 12 ticks).
  [3] = { offset = (BullInitialNearPrimaryDirection3ModeSequence & $FFFF) }
endDataStructs

dataStructs BullInitialNearAlternateSequences
  ; BullInitialNearAlternateSequences slot 0. Initial selector path. Near-distance band and zero
  ; draw from inclusive 0..2. Direction index 0. Shared by Minotaur and Gorgon Bull. Dispatches
  ; BullInitialNearAlternateDirection0ModeSequence. Stored bytes $03 $FF. Mode $03 (clear horizontal
  ; flip. Select animation $0068. Timeout 24 ticks).
  [0] = { offset = (BullInitialNearAlternateDirection0ModeSequence & $FFFF) }
  ; BullInitialNearAlternateSequences slot 1. Initial selector path. Near-distance band and zero
  ; draw from inclusive 0..2. Direction index 1. Shared by Minotaur and Gorgon Bull. Dispatches
  ; BullInitialNearAlternateDirection1ModeSequence. Stored bytes $00 $FF. Mode $00 (select animation
  ; $0056. Timeout 24 ticks).
  [1] = { offset = (BullInitialNearAlternateDirection1ModeSequence & $FFFF) }
  ; BullInitialNearAlternateSequences slot 2. Initial selector path. Near-distance band and zero
  ; draw from inclusive 0..2. Direction index 2. Shared by Minotaur and Gorgon Bull. Dispatches
  ; BullInitialNearAlternateDirection2ModeSequence. Stored bytes $02 $FF. Mode $02 (set horizontal
  ; flip. Select animation $0068. Timeout 24 ticks).
  [2] = { offset = (BullInitialNearAlternateDirection2ModeSequence & $FFFF) }
  ; BullInitialNearAlternateSequences slot 3. Initial selector path. Near-distance band and zero
  ; draw from inclusive 0..2. Direction index 3. Shared by Minotaur and Gorgon Bull. Dispatches
  ; BullInitialNearAlternateDirection3ModeSequence. Stored bytes $01 $FF. Mode $01 (select animation
  ; $005F. Timeout 24 ticks).
  [3] = { offset = (BullInitialNearAlternateDirection3ModeSequence & $FFFF) }
endDataStructs

dataStructs BullInitialDistantSequences
  ; BullInitialDistantSequences slot 0. Initial selector path. Quantized distance band >= 2.
  ; Direction index 0. Shared by Minotaur and Gorgon Bull. Dispatches
  ; BullInitialDistantDirection0ModeSequence. Stored bytes $07 $FF. Mode $07 (clear horizontal flip.
  ; Select animation $0060. Timeout 24 ticks).
  [0] = { offset = (BullInitialDistantDirection0ModeSequence & $FFFF) }
  ; BullInitialDistantSequences slot 1. Initial selector path. Quantized distance band >= 2.
  ; Direction index 1. Shared by Minotaur and Gorgon Bull. Dispatches
  ; BullInitialDistantDirection1ModeSequence. Stored bytes $04 $FF. Mode $04 (select animation
  ; $004E. Timeout 24 ticks).
  [1] = { offset = (BullInitialDistantDirection1ModeSequence & $FFFF) }
  ; BullInitialDistantSequences slot 2. Initial selector path. Quantized distance band >= 2.
  ; Direction index 2. Shared by Minotaur and Gorgon Bull. Dispatches
  ; BullInitialDistantDirection2ModeSequence. Stored bytes $06 $FF. Mode $06 (set horizontal flip.
  ; Select animation $0060. Timeout 24 ticks).
  [2] = { offset = (BullInitialDistantDirection2ModeSequence & $FFFF) }
  ; BullInitialDistantSequences slot 3. Initial selector path. Quantized distance band >= 2.
  ; Direction index 3. Shared by Minotaur and Gorgon Bull. Dispatches
  ; BullInitialDistantDirection3ModeSequence. Stored bytes $05 $FF. Mode $05 (select animation
  ; $0057. Timeout 24 ticks).
  [3] = { offset = (BullInitialDistantDirection3ModeSequence & $FFFF) }
endDataStructs

dataStructs BullPhaseEntrySequences
  ; Minotaur half-health entry. One-mode phase-entry sequence $33, then $FF
  [0] = { offset = (Minotaur_HalfHealthEntryModeSequence & $FFFF) }
  ; Gorgon Bull half-health entry. One-mode phase-entry sequence $2D, then $FF
  [1] = { offset = (GorgonBull_HalfHealthEntryModeSequence & $FFFF) }
endDataStructs

dataStructs BullCloseSequences
  ; BullCloseSequences slot 0. Close selector path. Minotaur, independent binary choice 0
  ; (variant*2+choice index 0). Dispatches BullSharedCloseChoiceModeSequence. Stored bytes $2F $FF.
  ; Mode $2F (select animation $0071. Equip attack weapon selector $002B).
  [0] = { offset = (BullSharedCloseChoiceModeSequence & $FFFF) }
  ; BullCloseSequences slot 1. Close selector path. Minotaur, independent binary choice 1
  ; (variant*2+choice index 1). Dispatches BullSharedCloseChoiceModeSequence. Stored bytes $2F $FF.
  ; Mode $2F (select animation $0071. Equip attack weapon selector $002B).
  [1] = { offset = (BullSharedCloseChoiceModeSequence & $FFFF) }
  ; BullCloseSequences slot 2. Close selector path. Gorgon Bull, independent binary choice 0
  ; (variant*2+choice index 2). Dispatches BullSharedCloseChoiceModeSequence. Stored bytes $2F $FF.
  ; Mode $2F (select animation $0071. Equip attack weapon selector $002B).
  [2] = { offset = (BullSharedCloseChoiceModeSequence & $FFFF) }
  ; BullCloseSequences slot 3. Close selector path. Gorgon Bull, independent binary choice 1
  ; (variant*2+choice index 3). Dispatches GorgonBullAlternateCloseChoiceModeSequence. Stored bytes
  ; $28 $32 $FF. Mode $28 (select animation $0054), then mode $32 (equip attack weapon selector
  ; $0007. Timeout 15 ticks).
  [3] = { offset = (GorgonBullAlternateCloseChoiceModeSequence & $FFFF) }
endDataStructs

dataStructs BullNearPrimarySequences
  ; BullNearPrimarySequences slot 0. Transition selector path. Minotaur, initial phase, direction
  ; index 0 (variant/phase/direction index 0). Selected for near band when the binary alternate gate
  ; is nonzero. Dispatches BullSharedEarlyNearPrimaryDirection0ModeSequence. Stored bytes $17 $FF.
  ; Mode $17 (clear horizontal flip. Select animation $0063. Equip attack weapon selector $0027).
  [0] = { offset = (BullSharedEarlyNearPrimaryDirection0ModeSequence & $FFFF) }
  ; BullNearPrimarySequences slot 1. Transition selector path. Minotaur, initial phase, direction
  ; index 1 (variant/phase/direction index 1). Selected for near band when the binary alternate gate
  ; is nonzero. Dispatches BullSharedEarlyNearPrimaryDirection1ModeSequence. Stored bytes $14 $FF.
  ; Mode $14 (select animation $0051. Equip attack weapon selector $0027).
  [1] = { offset = (BullSharedEarlyNearPrimaryDirection1ModeSequence & $FFFF) }
  ; BullNearPrimarySequences slot 2. Transition selector path. Minotaur, initial phase, direction
  ; index 2 (variant/phase/direction index 2). Selected for near band when the binary alternate gate
  ; is nonzero. Dispatches BullSharedEarlyNearPrimaryDirection2ModeSequence. Stored bytes $16 $FF.
  ; Mode $16 (set horizontal flip. Select animation $0063. Equip attack weapon selector $0027).
  [2] = { offset = (BullSharedEarlyNearPrimaryDirection2ModeSequence & $FFFF) }
  ; BullNearPrimarySequences slot 3. Transition selector path. Minotaur, initial phase, direction
  ; index 3 (variant/phase/direction index 3). Selected for near band when the binary alternate gate
  ; is nonzero. Dispatches BullSharedEarlyNearPrimaryDirection3ModeSequence. Stored bytes $15 $FF.
  ; Mode $15 (select animation $005A. Equip attack weapon selector $0027).
  [3] = { offset = (BullSharedEarlyNearPrimaryDirection3ModeSequence & $FFFF) }
  ; BullNearPrimarySequences slot 4. Transition selector path. Minotaur, half-health phase,
  ; direction index 0 (variant/phase/direction index 4). Selected for near band when the binary
  ; alternate gate is nonzero. Dispatches BullSharedTransitionDirection0ModeSequence. Stored bytes
  ; $1F $FF. Mode $1F (clear horizontal flip. Select animation $006B. Equip attack weapon selector
  ; $0029. Timeout 24 ticks. Completion hook $36B8).
  [4] = { offset = (BullSharedTransitionDirection0ModeSequence & $FFFF) }
  ; BullNearPrimarySequences slot 5. Transition selector path. Minotaur, half-health phase,
  ; direction index 1 (variant/phase/direction index 5). Selected for near band when the binary
  ; alternate gate is nonzero. Dispatches BullSharedTransitionDirection1ModeSequence. Stored bytes
  ; $1C $FF. Mode $1C (select animation $0069. Equip attack weapon selector $0029. Timeout 24 ticks.
  ; Completion hook $36B8).
  [5] = { offset = (BullSharedTransitionDirection1ModeSequence & $FFFF) }
  ; BullNearPrimarySequences slot 6. Transition selector path. Minotaur, half-health phase,
  ; direction index 2 (variant/phase/direction index 6). Selected for near band when the binary
  ; alternate gate is nonzero. Dispatches BullSharedTransitionDirection2ModeSequence. Stored bytes
  ; $1E $FF. Mode $1E (set horizontal flip. Select animation $006B. Equip attack weapon selector
  ; $0029. Timeout 24 ticks. Completion hook $36B8).
  [6] = { offset = (BullSharedTransitionDirection2ModeSequence & $FFFF) }
  ; BullNearPrimarySequences slot 7. Transition selector path. Minotaur, half-health phase,
  ; direction index 3 (variant/phase/direction index 7). Selected for near band when the binary
  ; alternate gate is nonzero. Dispatches BullSharedTransitionDirection3ModeSequence. Stored bytes
  ; $1D $FF. Mode $1D (select animation $006A. Equip attack weapon selector $0029. Timeout 24 ticks.
  ; Completion hook $36B8).
  [7] = { offset = (BullSharedTransitionDirection3ModeSequence & $FFFF) }
  ; BullNearPrimarySequences slot 8. Transition selector path. Gorgon Bull, initial phase, direction
  ; index 0 (variant/phase/direction index 8). Selected for near band when the binary alternate gate
  ; is nonzero. Dispatches BullSharedEarlyNearPrimaryDirection0ModeSequence. Stored bytes $17 $FF.
  ; Mode $17 (clear horizontal flip. Select animation $0063. Equip attack weapon selector $0027).
  [8] = { offset = (BullSharedEarlyNearPrimaryDirection0ModeSequence & $FFFF) }
  ; BullNearPrimarySequences slot 9. Transition selector path. Gorgon Bull, initial phase, direction
  ; index 1 (variant/phase/direction index 9). Selected for near band when the binary alternate gate
  ; is nonzero. Dispatches BullSharedEarlyNearPrimaryDirection1ModeSequence. Stored bytes $14 $FF.
  ; Mode $14 (select animation $0051. Equip attack weapon selector $0027).
  [9] = { offset = (BullSharedEarlyNearPrimaryDirection1ModeSequence & $FFFF) }
  ; BullNearPrimarySequences slot 10. Transition selector path. Gorgon Bull, initial phase,
  ; direction index 2 (variant/phase/direction index 10). Selected for near band when the binary
  ; alternate gate is nonzero. Dispatches BullSharedEarlyNearPrimaryDirection2ModeSequence. Stored
  ; bytes $16 $FF. Mode $16 (set horizontal flip. Select animation $0063. Equip attack weapon
  ; selector $0027).
  [10] = { offset = (BullSharedEarlyNearPrimaryDirection2ModeSequence & $FFFF) }
  ; BullNearPrimarySequences slot 11. Transition selector path. Gorgon Bull, initial phase,
  ; direction index 3 (variant/phase/direction index 11). Selected for near band when the binary
  ; alternate gate is nonzero. Dispatches BullSharedEarlyNearPrimaryDirection3ModeSequence. Stored
  ; bytes $15 $FF. Mode $15 (select animation $005A. Equip attack weapon selector $0027).
  [11] = { offset = (BullSharedEarlyNearPrimaryDirection3ModeSequence & $FFFF) }
  ; BullNearPrimarySequences slot 12. Transition selector path. Gorgon Bull, half-health phase,
  ; direction index 0 (variant/phase/direction index 12). Selected for near band when the binary
  ; alternate gate is nonzero. Dispatches GorgonBullLateNearPrimaryDirection0ModeSequence. Stored
  ; bytes $1B $FF. Mode $1B (clear horizontal flip. Select animation $0064. Equip attack weapon
  ; selector $002C).
  [12] = { offset = (GorgonBullLateNearPrimaryDirection0ModeSequence & $FFFF) }
  ; BullNearPrimarySequences slot 13. Transition selector path. Gorgon Bull, half-health phase,
  ; direction index 1 (variant/phase/direction index 13). Selected for near band when the binary
  ; alternate gate is nonzero. Dispatches GorgonBullLateNearPrimaryDirection1ModeSequence. Stored
  ; bytes $18 $FF. Mode $18 (select animation $0052. Equip attack weapon selector $002C).
  [13] = { offset = (GorgonBullLateNearPrimaryDirection1ModeSequence & $FFFF) }
  ; BullNearPrimarySequences slot 14. Transition selector path. Gorgon Bull, half-health phase,
  ; direction index 2 (variant/phase/direction index 14). Selected for near band when the binary
  ; alternate gate is nonzero. Dispatches GorgonBullLateNearPrimaryDirection2ModeSequence. Stored
  ; bytes $1A $FF. Mode $1A (set horizontal flip. Select animation $0064. Equip attack weapon
  ; selector $002C).
  [14] = { offset = (GorgonBullLateNearPrimaryDirection2ModeSequence & $FFFF) }
  ; BullNearPrimarySequences slot 15. Transition selector path. Gorgon Bull, half-health phase,
  ; direction index 3 (variant/phase/direction index 15). Selected for near band when the binary
  ; alternate gate is nonzero. Dispatches GorgonBullLateNearPrimaryDirection3ModeSequence. Stored
  ; bytes $19 $FF. Mode $19 (select animation $005B. Equip attack weapon selector $002C).
  [15] = { offset = (GorgonBullLateNearPrimaryDirection3ModeSequence & $FFFF) }
endDataStructs

dataStructs BullNearAlternateSequences
  ; BullNearAlternateSequences slot 0. Transition selector path. Minotaur, initial phase, direction
  ; index 0 (variant/phase/direction index 0). Selected for near band when the binary alternate gate
  ; is zero. Dispatches BullSharedEarlyNearAlternateDirection0ModeSequence. Stored bytes $13 $FF.
  ; Mode $13 (clear horizontal flip. Select animation $0062. Equip attack weapon selector $0028).
  [0] = { offset = (BullSharedEarlyNearAlternateDirection0ModeSequence & $FFFF) }
  ; BullNearAlternateSequences slot 1. Transition selector path. Minotaur, initial phase, direction
  ; index 1 (variant/phase/direction index 1). Selected for near band when the binary alternate gate
  ; is zero. Dispatches BullSharedEarlyNearAlternateDirection1ModeSequence. Stored bytes $10 $FF.
  ; Mode $10 (select animation $0050. Equip attack weapon selector $0028).
  [1] = { offset = (BullSharedEarlyNearAlternateDirection1ModeSequence & $FFFF) }
  ; BullNearAlternateSequences slot 2. Transition selector path. Minotaur, initial phase, direction
  ; index 2 (variant/phase/direction index 2). Selected for near band when the binary alternate gate
  ; is zero. Dispatches BullSharedEarlyNearAlternateDirection2ModeSequence. Stored bytes $12 $FF.
  ; Mode $12 (set horizontal flip. Select animation $0062. Equip attack weapon selector $0028).
  [2] = { offset = (BullSharedEarlyNearAlternateDirection2ModeSequence & $FFFF) }
  ; BullNearAlternateSequences slot 3. Transition selector path. Minotaur, initial phase, direction
  ; index 3 (variant/phase/direction index 3). Selected for near band when the binary alternate gate
  ; is zero. Dispatches BullSharedEarlyNearAlternateDirection3ModeSequence. Stored bytes $11 $FF.
  ; Mode $11 (select animation $0059. Equip attack weapon selector $0028).
  [3] = { offset = (BullSharedEarlyNearAlternateDirection3ModeSequence & $FFFF) }
  ; BullNearAlternateSequences slot 4. Transition selector path. Minotaur, half-health phase,
  ; direction index 0 (variant/phase/direction index 4). Selected for near band when the binary
  ; alternate gate is zero. Dispatches BullSharedTransitionDirection0ModeSequence. Stored bytes $1F
  ; $FF. Mode $1F (clear horizontal flip. Select animation $006B. Equip attack weapon selector
  ; $0029. Timeout 24 ticks. Completion hook $36B8).
  [4] = { offset = (BullSharedTransitionDirection0ModeSequence & $FFFF) }
  ; BullNearAlternateSequences slot 5. Transition selector path. Minotaur, half-health phase,
  ; direction index 1 (variant/phase/direction index 5). Selected for near band when the binary
  ; alternate gate is zero. Dispatches BullSharedTransitionDirection1ModeSequence. Stored bytes $1C
  ; $FF. Mode $1C (select animation $0069. Equip attack weapon selector $0029. Timeout 24 ticks.
  ; Completion hook $36B8).
  [5] = { offset = (BullSharedTransitionDirection1ModeSequence & $FFFF) }
  ; BullNearAlternateSequences slot 6. Transition selector path. Minotaur, half-health phase,
  ; direction index 2 (variant/phase/direction index 6). Selected for near band when the binary
  ; alternate gate is zero. Dispatches BullSharedTransitionDirection2ModeSequence. Stored bytes $1E
  ; $FF. Mode $1E (set horizontal flip. Select animation $006B. Equip attack weapon selector $0029.
  ; Timeout 24 ticks. Completion hook $36B8).
  [6] = { offset = (BullSharedTransitionDirection2ModeSequence & $FFFF) }
  ; BullNearAlternateSequences slot 7. Transition selector path. Minotaur, half-health phase,
  ; direction index 3 (variant/phase/direction index 7). Selected for near band when the binary
  ; alternate gate is zero. Dispatches BullSharedTransitionDirection3ModeSequence. Stored bytes $1D
  ; $FF. Mode $1D (select animation $006A. Equip attack weapon selector $0029. Timeout 24 ticks.
  ; Completion hook $36B8).
  [7] = { offset = (BullSharedTransitionDirection3ModeSequence & $FFFF) }
  ; BullNearAlternateSequences slot 8. Transition selector path. Gorgon Bull, initial phase,
  ; direction index 0 (variant/phase/direction index 8). Selected for near band when the binary
  ; alternate gate is zero. Dispatches BullSharedEarlyNearAlternateDirection0ModeSequence. Stored
  ; bytes $13 $FF. Mode $13 (clear horizontal flip. Select animation $0062. Equip attack weapon
  ; selector $0028).
  [8] = { offset = (BullSharedEarlyNearAlternateDirection0ModeSequence & $FFFF) }
  ; BullNearAlternateSequences slot 9. Transition selector path. Gorgon Bull, initial phase,
  ; direction index 1 (variant/phase/direction index 9). Selected for near band when the binary
  ; alternate gate is zero. Dispatches BullSharedEarlyNearAlternateDirection1ModeSequence. Stored
  ; bytes $10 $FF. Mode $10 (select animation $0050. Equip attack weapon selector $0028).
  [9] = { offset = (BullSharedEarlyNearAlternateDirection1ModeSequence & $FFFF) }
  ; BullNearAlternateSequences slot 10. Transition selector path. Gorgon Bull, initial phase,
  ; direction index 2 (variant/phase/direction index 10). Selected for near band when the binary
  ; alternate gate is zero. Dispatches BullSharedEarlyNearAlternateDirection2ModeSequence. Stored
  ; bytes $12 $FF. Mode $12 (set horizontal flip. Select animation $0062. Equip attack weapon
  ; selector $0028).
  [10] = { offset = (BullSharedEarlyNearAlternateDirection2ModeSequence & $FFFF) }
  ; BullNearAlternateSequences slot 11. Transition selector path. Gorgon Bull, initial phase,
  ; direction index 3 (variant/phase/direction index 11). Selected for near band when the binary
  ; alternate gate is zero. Dispatches BullSharedEarlyNearAlternateDirection3ModeSequence. Stored
  ; bytes $11 $FF. Mode $11 (select animation $0059. Equip attack weapon selector $0028).
  [11] = { offset = (BullSharedEarlyNearAlternateDirection3ModeSequence & $FFFF) }
  ; BullNearAlternateSequences slot 12. Transition selector path. Gorgon Bull, half-health phase,
  ; direction index 0 (variant/phase/direction index 12). Selected for near band when the binary
  ; alternate gate is zero. Dispatches BullSharedTransitionDirection0ModeSequence. Stored bytes $1F
  ; $FF. Mode $1F (clear horizontal flip. Select animation $006B. Equip attack weapon selector
  ; $0029. Timeout 24 ticks. Completion hook $36B8).
  [12] = { offset = (BullSharedTransitionDirection0ModeSequence & $FFFF) }
  ; BullNearAlternateSequences slot 13. Transition selector path. Gorgon Bull, half-health phase,
  ; direction index 1 (variant/phase/direction index 13). Selected for near band when the binary
  ; alternate gate is zero. Dispatches BullSharedTransitionDirection1ModeSequence. Stored bytes $1C
  ; $FF. Mode $1C (select animation $0069. Equip attack weapon selector $0029. Timeout 24 ticks.
  ; Completion hook $36B8).
  [13] = { offset = (BullSharedTransitionDirection1ModeSequence & $FFFF) }
  ; BullNearAlternateSequences slot 14. Transition selector path. Gorgon Bull, half-health phase,
  ; direction index 2 (variant/phase/direction index 14). Selected for near band when the binary
  ; alternate gate is zero. Dispatches BullSharedTransitionDirection2ModeSequence. Stored bytes $1E
  ; $FF. Mode $1E (set horizontal flip. Select animation $006B. Equip attack weapon selector $0029.
  ; Timeout 24 ticks. Completion hook $36B8).
  [14] = { offset = (BullSharedTransitionDirection2ModeSequence & $FFFF) }
  ; BullNearAlternateSequences slot 15. Transition selector path. Gorgon Bull, half-health phase,
  ; direction index 3 (variant/phase/direction index 15). Selected for near band when the binary
  ; alternate gate is zero. Dispatches BullSharedTransitionDirection3ModeSequence. Stored bytes $1D
  ; $FF. Mode $1D (select animation $006A. Equip attack weapon selector $0029. Timeout 24 ticks.
  ; Completion hook $36B8).
  [15] = { offset = (BullSharedTransitionDirection3ModeSequence & $FFFF) }
endDataStructs

dataStructs BullAlignedSequences
  ; BullAlignedSequences slot 0. Transition selector path. Minotaur, initial phase, direction index
  ; 0 (variant/phase/direction index 0). Consulted only after alignment-cross test accepts the
  ; target. Zero falls through to rare/keep selection. Zero sentinel. Caller does not replace the
  ; current sequence and continues to its rare/keep fallback gate.
  [0] = { offset = $0000 }
  ; BullAlignedSequences slot 1. Transition selector path. Minotaur, initial phase, direction index
  ; 1 (variant/phase/direction index 1). Consulted only after alignment-cross test accepts the
  ; target. Zero falls through to rare/keep selection. Zero sentinel. Caller does not replace the
  ; current sequence and continues to its rare/keep fallback gate.
  [1] = { offset = $0000 }
  ; BullAlignedSequences slot 2. Transition selector path. Minotaur, initial phase, direction index
  ; 2 (variant/phase/direction index 2). Consulted only after alignment-cross test accepts the
  ; target. Zero falls through to rare/keep selection. Zero sentinel. Caller does not replace the
  ; current sequence and continues to its rare/keep fallback gate.
  [2] = { offset = $0000 }
  ; BullAlignedSequences slot 3. Transition selector path. Minotaur, initial phase, direction index
  ; 3 (variant/phase/direction index 3). Consulted only after alignment-cross test accepts the
  ; target. Zero falls through to rare/keep selection. Zero sentinel. Caller does not replace the
  ; current sequence and continues to its rare/keep fallback gate.
  [3] = { offset = $0000 }
  ; BullAlignedSequences slot 4. Transition selector path. Minotaur, half-health phase, direction
  ; index 0 (variant/phase/direction index 4). Consulted only after alignment-cross test accepts the
  ; target. Zero falls through to rare/keep selection. Dispatches
  ; BullSharedTransitionDirection0ModeSequence. Stored bytes $1F $FF. Mode $1F (clear horizontal
  ; flip. Select animation $006B. Equip attack weapon selector $0029. Timeout 24 ticks. Completion
  ; hook $36B8).
  [4] = { offset = (BullSharedTransitionDirection0ModeSequence & $FFFF) }
  ; BullAlignedSequences slot 5. Transition selector path. Minotaur, half-health phase, direction
  ; index 1 (variant/phase/direction index 5). Consulted only after alignment-cross test accepts the
  ; target. Zero falls through to rare/keep selection. Dispatches
  ; BullSharedTransitionDirection1ModeSequence. Stored bytes $1C $FF. Mode $1C (select animation
  ; $0069. Equip attack weapon selector $0029. Timeout 24 ticks. Completion hook $36B8).
  [5] = { offset = (BullSharedTransitionDirection1ModeSequence & $FFFF) }
  ; BullAlignedSequences slot 6. Transition selector path. Minotaur, half-health phase, direction
  ; index 2 (variant/phase/direction index 6). Consulted only after alignment-cross test accepts the
  ; target. Zero falls through to rare/keep selection. Dispatches
  ; BullSharedTransitionDirection2ModeSequence. Stored bytes $1E $FF. Mode $1E (set horizontal flip.
  ; Select animation $006B. Equip attack weapon selector $0029. Timeout 24 ticks. Completion hook
  ; $36B8).
  [6] = { offset = (BullSharedTransitionDirection2ModeSequence & $FFFF) }
  ; BullAlignedSequences slot 7. Transition selector path. Minotaur, half-health phase, direction
  ; index 3 (variant/phase/direction index 7). Consulted only after alignment-cross test accepts the
  ; target. Zero falls through to rare/keep selection. Dispatches
  ; BullSharedTransitionDirection3ModeSequence. Stored bytes $1D $FF. Mode $1D (select animation
  ; $006A. Equip attack weapon selector $0029. Timeout 24 ticks. Completion hook $36B8).
  [7] = { offset = (BullSharedTransitionDirection3ModeSequence & $FFFF) }
  ; BullAlignedSequences slot 8. Transition selector path. Gorgon Bull, initial phase, direction
  ; index 0 (variant/phase/direction index 8). Consulted only after alignment-cross test accepts the
  ; target. Zero falls through to rare/keep selection. Dispatches
  ; BullSharedTransitionDirection0ModeSequence. Stored bytes $1F $FF. Mode $1F (clear horizontal
  ; flip. Select animation $006B. Equip attack weapon selector $0029. Timeout 24 ticks. Completion
  ; hook $36B8).
  [8] = { offset = (BullSharedTransitionDirection0ModeSequence & $FFFF) }
  ; BullAlignedSequences slot 9. Transition selector path. Gorgon Bull, initial phase, direction
  ; index 1 (variant/phase/direction index 9). Consulted only after alignment-cross test accepts the
  ; target. Zero falls through to rare/keep selection. Dispatches
  ; BullSharedTransitionDirection1ModeSequence. Stored bytes $1C $FF. Mode $1C (select animation
  ; $0069. Equip attack weapon selector $0029. Timeout 24 ticks. Completion hook $36B8).
  [9] = { offset = (BullSharedTransitionDirection1ModeSequence & $FFFF) }
  ; BullAlignedSequences slot 10. Transition selector path. Gorgon Bull, initial phase, direction
  ; index 2 (variant/phase/direction index 10). Consulted only after alignment-cross test accepts
  ; the target. Zero falls through to rare/keep selection. Dispatches
  ; BullSharedTransitionDirection2ModeSequence. Stored bytes $1E $FF. Mode $1E (set horizontal flip.
  ; Select animation $006B. Equip attack weapon selector $0029. Timeout 24 ticks. Completion hook
  ; $36B8).
  [10] = { offset = (BullSharedTransitionDirection2ModeSequence & $FFFF) }
  ; BullAlignedSequences slot 11. Transition selector path. Gorgon Bull, initial phase, direction
  ; index 3 (variant/phase/direction index 11). Consulted only after alignment-cross test accepts
  ; the target. Zero falls through to rare/keep selection. Dispatches
  ; BullSharedTransitionDirection3ModeSequence. Stored bytes $1D $FF. Mode $1D (select animation
  ; $006A. Equip attack weapon selector $0029. Timeout 24 ticks. Completion hook $36B8).
  [11] = { offset = (BullSharedTransitionDirection3ModeSequence & $FFFF) }
  ; BullAlignedSequences slot 12. Transition selector path. Gorgon Bull, half-health phase,
  ; direction index 0 (variant/phase/direction index 12). Consulted only after alignment-cross test
  ; accepts the target. Zero falls through to rare/keep selection. Dispatches
  ; GorgonBullLateAlignedDirection0ModeSequence. Stored bytes $26 $27 $FF. Mode $26 (clear
  ; horizontal flip. Select animation $0065), then mode $27 (set vector X subpixel speed=$0000, X
  ; speed=$0005, Y subpixel speed=$0000, Y speed=$0000, Z subpixel speed=$0000, Z speed=$0000. Equip
  ; attack weapon selector $002D. Write actor+$9E=$0003. Secondary procedure
  ; Bull_MoveWithAxisCollisionResponse).
  [12] = { offset = (GorgonBullLateAlignedDirection0ModeSequence & $FFFF) }
  ; BullAlignedSequences slot 13. Transition selector path. Gorgon Bull, half-health phase,
  ; direction index 1 (variant/phase/direction index 13). Consulted only after alignment-cross test
  ; accepts the target. Zero falls through to rare/keep selection. Dispatches
  ; GorgonBullLateAlignedDirection1ModeSequence. Stored bytes $20 $21 $FF. Mode $20 (select
  ; animation $0053), then mode $21 (set vector X subpixel speed=$0000, X speed=$0000, Y subpixel
  ; speed=$0000, Y speed=$0005, Z subpixel speed=$0000, Z speed=$0000. Equip attack weapon selector
  ; $002D. Write actor+$9E=$0003. Secondary procedure Bull_MoveWithAxisCollisionResponse).
  [13] = { offset = (GorgonBullLateAlignedDirection1ModeSequence & $FFFF) }
  ; BullAlignedSequences slot 14. Transition selector path. Gorgon Bull, half-health phase,
  ; direction index 2 (variant/phase/direction index 14). Consulted only after alignment-cross test
  ; accepts the target. Zero falls through to rare/keep selection. Dispatches
  ; GorgonBullLateAlignedDirection2ModeSequence. Stored bytes $24 $25 $FF. Mode $24 (set horizontal
  ; flip. Select animation $0065), then mode $25 (set vector X subpixel speed=$0000, X speed=$FFFB,
  ; Y subpixel speed=$0000, Y speed=$0000, Z subpixel speed=$0000, Z speed=$0000. Equip attack
  ; weapon selector $002D. Write actor+$9E=$0003. Secondary procedure
  ; Bull_MoveWithAxisCollisionResponse).
  [14] = { offset = (GorgonBullLateAlignedDirection2ModeSequence & $FFFF) }
  ; BullAlignedSequences slot 15. Transition selector path. Gorgon Bull, half-health phase,
  ; direction index 3 (variant/phase/direction index 15). Consulted only after alignment-cross test
  ; accepts the target. Zero falls through to rare/keep selection. Dispatches
  ; GorgonBullLateAlignedDirection3ModeSequence. Stored bytes $22 $23 $FF. Mode $22 (select
  ; animation $005C), then mode $23 (set vector X subpixel speed=$0000, X speed=$0000, Y subpixel
  ; speed=$0000, Y speed=$FFFB, Z subpixel speed=$0000, Z speed=$0000. Equip attack weapon selector
  ; $002D. Write actor+$9E=$0003. Secondary procedure Bull_MoveWithAxisCollisionResponse).
  [15] = { offset = (GorgonBullLateAlignedDirection3ModeSequence & $FFFF) }
endDataStructs

; Each arm has 25 phase-indexed animation words. Keep the stored zero selections in place.
; Each phase selects a 16-bit index in the boss animation directory. Zero is a stored selection.
struct BossPhaseAnimation $0
  .animation_id: dw
endstruct

dataStructs AegagropilonLeftArmPhaseAnimations00To24: BossPhaseAnimation count 25 firstindex 0
  [0] = { animation_id = $0089 }
  [1] = { animation_id = $0089 }
  [2] = { animation_id = $0089 }
  [3] = { animation_id = $0089 }
  [4] = { animation_id = $0087 }
  [5] = { animation_id = $0086 }
  [6] = { animation_id = $0086 }
  [7] = { animation_id = $0086 }
  [8] = { animation_id = $0085 }
  [9] = { animation_id = $008B }
  [10] = { animation_id = $008B }
  [11] = { animation_id = $0000 }
  [12] = { animation_id = $0000 }
  [13] = { animation_id = $0000 }
  [14] = { animation_id = $0000 }
  [15] = { animation_id = $0000 }
  [16] = { animation_id = $0000 }
  [17] = { animation_id = $008C }
  [18] = { animation_id = $0000 }
  [19] = { animation_id = $0000 }
  [20] = { animation_id = $008D }
  [21] = { animation_id = $0087 }
  [22] = { animation_id = $0087 }
  [23] = { animation_id = $008D }
  [24] = { animation_id = $008D }
endDataStructs

dataStructs AegagropilonRightArmPhaseAnimations00To24: BossPhaseAnimation count 25 firstindex 0
  [0] = { animation_id = $008A }
  [1] = { animation_id = $008A }
  [2] = { animation_id = $008A }
  [3] = { animation_id = $008A }
  [4] = { animation_id = $0088 }
  [5] = { animation_id = $0086 }
  [6] = { animation_id = $0086 }
  [7] = { animation_id = $0086 }
  [8] = { animation_id = $0085 }
  [9] = { animation_id = $008B }
  [10] = { animation_id = $008B }
  [11] = { animation_id = $0000 }
  [12] = { animation_id = $0000 }
  [13] = { animation_id = $0000 }
  [14] = { animation_id = $0000 }
  [15] = { animation_id = $0000 }
  [16] = { animation_id = $0000 }
  [17] = { animation_id = $008C }
  [18] = { animation_id = $0000 }
  [19] = { animation_id = $0000 }
  [20] = { animation_id = $008D }
  [21] = { animation_id = $0088 }
  [22] = { animation_id = $0088 }
  [23] = { animation_id = $008D }
  [24] = { animation_id = $008D }
endDataStructs

dataStructs SpikeyNearMovementSequences
  ; Bank-C2 near pointer DB0E.
  [0] = { offset = (ConfiguredBoss0CStoredModeSequenceC2DB0E & $FFFF) }
  ; Bank-C2 near pointer DB0A.
  [1] = { offset = (ConfiguredBoss0CStoredModeSequenceC2DB0A & $FFFF) }
  ; Bank-C2 near pointer DB10.
  [2] = { offset = (ConfiguredBoss0CStoredModeSequenceC2DB10 & $FFFF) }
  ; Bank-C2 near pointer DB0C.
  [3] = { offset = (ConfiguredBoss0CStoredModeSequenceC2DB0C & $FFFF) }
endDataStructs

dataStructs SpikeyFarMovementSequences
  ; Bank-C2 near pointer DB10.
  [0] = { offset = (ConfiguredBoss0CStoredModeSequenceC2DB10 & $FFFF) }
  ; Bank-C2 near pointer DB0A.
  [1] = { offset = (ConfiguredBoss0CStoredModeSequenceC2DB0A & $FFFF) }
  ; Bank-C2 near pointer DB0E.
  [2] = { offset = (ConfiguredBoss0CStoredModeSequenceC2DB0E & $FFFF) }
  ; Bank-C2 near pointer DB0C.
  [3] = { offset = (ConfiguredBoss0CStoredModeSequenceC2DB0C & $FFFF) }
endDataStructs

dataStructs SpikeyGeometryAttackSequences
  ; Bank-C2 near pointer DB1C.
  [0] = { offset = (ConfiguredBoss0CLightPalaceModeSequenceC2DB1C & $FFFF) }
  ; Bank-C2 near pointer DB22.
  [1] = { offset = (ConfiguredBoss0CLightPalaceModeSequenceC2DB22 & $FFFF) }
endDataStructs

dataStructs SpikeySpecialAttackSequences
  ; Bank-C2 near pointer DB2E.
  [0] = { offset = (ConfiguredBoss0CStoredModeSequenceC2DB2E & $FFFF) }
  ; Bank-C2 near pointer DB33.
  [1] = { offset = (ConfiguredBoss0CStoredModeSequenceC2DB33 & $FFFF) }
endDataStructs

dataStructs SpikeyAlternateAttackSequences
  ; Bank-C2 near pointer DB16.
  [0] = { offset = (ConfiguredBoss0CStoredModeSequenceC2DB16 & $FFFF) }
  ; Bank-C2 near pointer DB12.
  [1] = { offset = (ConfiguredBoss0CStoredModeSequenceC2DB12 & $FFFF) }
  ; Bank-C2 near pointer DB16.
  [2] = { offset = (ConfiguredBoss0CStoredModeSequenceC2DB16 & $FFFF) }
endDataStructs

dataStructs BlueSpikeGeometryAttackSequences
  ; Geometry RNG choice 0. Animation $008E with 24-tick timeout, animation $0094, upward movement
  ; and collision-fallback motion, pounce velocity/weapon setup and bounce-on-axes motion, animation
  ; $0094 with downward collision-fallback motion, move toward target sector with animation $0094
  [0] = { offset = (ConfiguredBoss0CLightPalaceModeSequenceC2DB1C & $FFFF) }
  ; Geometry RNG choice 1. Animation $008E with 24-tick timeout, animation $0099, weapon $0023 and
  ; retained-target grab hook, move toward target sector with animation $0094
  [1] = { offset = (ConfiguredBoss0CLightPalaceModeSequenceC2DB22 & $FFFF) }
endDataStructs

dataStructs BlueSpikeSpecialAttackSequences
  ; Special RNG choice 0. Animation $0094, upward movement and collision-fallback motion, set actor
  ; position fields to ($0080,$0130) and clear local phase, animation $0094 with downward
  ; collision-fallback motion, move toward target sector with animation $0094
  [0] = { offset = (ConfiguredBoss0CLightPalaceModeSequenceC2DB3E & $FFFF) }
  ; Special RNG choice 1. Animation $0094, upward movement and collision-fallback motion, set actor
  ; position fields to ($0160,$00F0) and clear local phase, animation $0094 with downward
  ; collision-fallback motion, move toward target sector with animation $0094
  [1] = { offset = (ConfiguredBoss0CLightPalaceModeSequenceC2DB43 & $FFFF) }
endDataStructs

dataStructs BlueSpikeAlternateAttackSequences
  ; Alternate RNG choice 0. Animation $0090 and queue spell request $0010
  [0] = { offset = (ConfiguredBoss0CLightPalaceModeSequenceC2DB14 & $FFFF) }
  ; Alternate RNG choice 1. Animation $0090, create attack selector 5 and equip weapon 5
  [1] = { offset = (ConfiguredBoss0CLightPalaceModeSequenceC2DB19 & $FFFF) }
  ; Alternate RNG choice 2. Animation $0090, create offset attack selector $15 and equip weapon $15
  [2] = { offset = (ConfiguredBoss0CLightPalaceModeSequenceC2DB3B & $FFFF) }
endDataStructs

; Bank $C2 mode-sequence starts, in selector order.
dataStructs TonpoleNearDirectionSequences: BankPointer count 4 firstindex 0
  [0] = { offset = (ConfiguredBoss05StoredModeSequenceC2DD7E & $FFFF) }
  [1] = { offset = (ConfiguredBoss05StoredModeSequenceC2DD7C & $FFFF) }
  [2] = { offset = (ConfiguredBoss05StoredModeSequenceC2DD80 & $FFFF) }
  [3] = { offset = (ConfiguredBoss05StoredModeSequenceC2DD7A & $FFFF) }
endDataStructs

; Bank $C2 mode-sequence starts, in selector order.
dataStructs TonpoleMiddleDirectionSequences: BankPointer count 4 firstindex 0
  [0] = { offset = (ConfiguredBoss05StoredModeSequenceC2DD6D & $FFFF) }
  [1] = { offset = (ConfiguredBoss05StoredModeSequenceC2DD67 & $FFFF) }
  [2] = { offset = (ConfiguredBoss05StoredModeSequenceC2DD6B & $FFFF) }
  [3] = { offset = (ConfiguredBoss05StoredModeSequenceC2DD69 & $FFFF) }
endDataStructs

; Bank $C2 mode-sequence starts, in selector order.
dataStructs TonpoleFarDirectionSequences: BankPointer count 4 firstindex 0
  [0] = { offset = (ConfiguredBoss05StoredModeSequenceC2DD75 & $FFFF) }
  [1] = { offset = (ConfiguredBoss05StoredModeSequenceC2DD6F & $FFFF) }
  [2] = { offset = (ConfiguredBoss05StoredModeSequenceC2DD73 & $FFFF) }
  [3] = { offset = (ConfiguredBoss05StoredModeSequenceC2DD71 & $FFFF) }
endDataStructs

; Bank $C2 mode-sequence starts, in selector order.
dataStructs StoredTonpoleDirectionTransitionSequences: BankPointer count 4 firstindex 0
  [0] = { offset = (ConfiguredBoss05StoredModeSequenceC2DD77 & $FFFF) }
  [1] = { offset = (ConfiguredBoss05StoredModeSequenceC2DD77 & $FFFF) }
  [2] = { offset = (ConfiguredBoss05StoredModeSequenceC2DD77 & $FFFF) }
  [3] = { offset = (ConfiguredBoss05StoredModeSequenceC2DD77 & $FFFF) }
endDataStructs

dataStructs BitingLizardSwallowSequences
  ; DD8F: modes 14/18.
  [0] = { offset = (ConfiguredBoss05StoredModeSequenceC2DD8F & $FFFF) }
  ; DD86: modes 11/15.
  [1] = { offset = (ConfiguredBoss05StoredModeSequenceC2DD86 & $FFFF) }
  ; DD8C: modes 13/17; not selected here.
  [2] = { offset = (ConfiguredBoss05StoredModeSequenceC2DD8C & $FFFF) }
  ; DD89: modes 12/16; not selected here.
  [3] = { offset = (ConfiguredBoss05StoredModeSequenceC2DD89 & $FFFF) }
endDataStructs

dataStructs BitingLizardObservedFallbackPointers
  ; DD5A: mode 03.
  [0] = { offset = (ConfiguredBoss05AlternateModeSequenceC2DD5A & $FFFF) }
  ; DD5C: mode 1E.
  [1] = { offset = (ConfiguredBoss05StoredModeSequenceC2DD5C & $FFFF) }
  ; DD5E: mode 20, releasing the swallowed target.
  [2] = { offset = (ConfiguredBoss05StoredModeSequenceC2DD5E & $FFFF) }
endDataStructs

; The next byte belongs to the Gigas table. The complete initial-mode pointer is stored by the selector.
StoredTonpoleInitialModePointerLow:
  db (ConfiguredBoss05StoredModeSequenceC2DD60 & $FF)

dataStructs GigasVariantZeroSequences
  ; Variant-zero choice 0. Mode stream $0B.
  [0] = { offset = (ConfiguredBoss03StoredModeSequenceC2DFCE & $FFFF) }
  ; Variant-zero choice 1. Mode stream $0C.
  [1] = { offset = (ConfiguredBoss03StoredModeSequenceC2DFD0 & $FFFF) }
endDataStructs

dataStructs GigasVariantOneSequences
  ; Variant-one-family choice 0. Mode stream $07.
  [0] = { offset = (ConfiguredBoss03StoredModeSequenceC2DFCA & $FFFF) }
  ; Variant-one-family choice 1. Mode stream $08.
  [1] = { offset = (ConfiguredBoss03StoredModeSequenceC2DFCC & $FFFF) }
endDataStructs

dataStructs GigasVariantTwoSequences
  ; Variant-two choice 0. Mode stream $16.
  [0] = { offset = (ConfiguredBoss03StoredModeSequenceC2DFD2 & $FFFF) }
  ; Variant-two status-gated choice 1. Mode stream $17.
  [1] = { offset = (ConfiguredBoss03StoredModeSequenceC2DFD4 & $FFFF) }
  ; Variant-two choice 2. Mode stream $1D.
  [2] = { offset = (ConfiguredBoss03StoredModeSequenceC2DFE5 & $FFFF) }
endDataStructs

dataStructs GigasRandomGateSequences
  ; Zero-gate variant slot 0. Mode stream $19 then $0E.
  [0] = { offset = (ConfiguredBoss03StoredModeSequenceC2DFDC & $FFFF) }
  ; Zero-gate variant slot 1. Mode stream $19 then $0D.
  [1] = { offset = (ConfiguredBoss03StoredModeSequenceC2DFD9 & $FFFF) }
  ; Zero-gate variant slot 2. Mode stream $19 then $18.
  [2] = { offset = (ConfiguredBoss03StoredModeSequenceC2DFD6 & $FFFF) }
endDataStructs

dataStructs GigasCloseTargetSequences
  ; Close target variant slot 0. Mode stream $1A.
  [0] = { offset = (ConfiguredBoss03StoredModeSequenceC2DFDF & $FFFF) }
  ; Close target variant slot 1. Mode stream $1B.
  [1] = { offset = (ConfiguredBoss03StoredModeSequenceC2DFE1 & $FFFF) }
  ; Close target variant slot 2. Mode stream $1C.
  [2] = { offset = (ConfiguredBoss03StoredModeSequenceC2DFE3 & $FFFF) }
endDataStructs

dataStructs GigasOrbitOffsets
  ; Orbit child 0 uses parent-relative offset (-11,-37) with X phase $0380 and Y phase $0388.
  [0] = { x = $FFF5, y = $FFDB }
  ; Orbit child 1 uses parent-relative offset (+11,-37) with X phase $0080 and Y phase $0078.
  [1] = { x = $000B, y = $FFDB }
  ; Orbit child 2 uses parent-relative offset (-37,+0) with X phase $0100 and Y phase $0110.
  [2] = { x = $FFDB, y = $0000 }
  ; Orbit child 3 uses parent-relative offset (+37,+0) with X phase $0180 and Y phase $0178.
  [3] = { x = $0025, y = $0000 }
  ; Orbit child 4 uses parent-relative offset (-11,+37) with X phase $0280 and Y phase $0288.
  [4] = { x = $FFF5, y = $0025 }
  ; Orbit child 5 uses parent-relative offset (+11,+37) with X phase $0300 and Y phase $02F0.
  [5] = { x = $000B, y = $0025 }
endDataStructs

dataStructs GigasOrbitXPhases
  ; Orbit child 0 starts X motion at phase $0380 in a 1024-step revolution. Parent-relative anchor
  ; (-11,-37).
  [0] = { phase = $0380 }
  ; Orbit child 1 starts X motion at phase $0080 in a 1024-step revolution. Parent-relative anchor
  ; (+11,-37).
  [1] = { phase = $0080 }
  ; Orbit child 2 starts X motion at phase $0100 in a 1024-step revolution. Parent-relative anchor
  ; (-37,+0).
  [2] = { phase = $0100 }
  ; Orbit child 3 starts X motion at phase $0180 in a 1024-step revolution. Parent-relative anchor
  ; (+37,+0).
  [3] = { phase = $0180 }
  ; Orbit child 4 starts X motion at phase $0280 in a 1024-step revolution. Parent-relative anchor
  ; (-11,+37).
  [4] = { phase = $0280 }
  ; Orbit child 5 starts X motion at phase $0300 in a 1024-step revolution. Parent-relative anchor
  ; (+11,+37).
  [5] = { phase = $0300 }
endDataStructs

dataStructs GigasOrbitYPhases
  ; Orbit child 0 starts Y motion at phase $0388 in a 1024-step revolution. Parent-relative anchor
  ; (-11,-37).
  [0] = { phase = $0388 }
  ; Orbit child 1 starts Y motion at phase $0078 in a 1024-step revolution. Parent-relative anchor
  ; (+11,-37).
  [1] = { phase = $0078 }
  ; Orbit child 2 starts Y motion at phase $0110 in a 1024-step revolution. Parent-relative anchor
  ; (-37,+0).
  [2] = { phase = $0110 }
  ; Orbit child 3 starts Y motion at phase $0178 in a 1024-step revolution. Parent-relative anchor
  ; (+37,+0).
  [3] = { phase = $0178 }
  ; Orbit child 4 starts Y motion at phase $0288 in a 1024-step revolution. Parent-relative anchor
  ; (-11,+37).
  [4] = { phase = $0288 }
  ; Orbit child 5 starts Y motion at phase $02F0 in a 1024-step revolution. Parent-relative anchor
  ; (+11,+37).
  [5] = { phase = $02F0 }
endDataStructs

dataStructs GigasDirectionAcceleration
  ; East acceleration. X +1, y +0 per update
  [0] = { x = $0001, y = $0000 }
  ; Southeast acceleration. X +1, y +1 per update
  [1] = { x = $0001, y = $0001 }
  ; South acceleration. X +0, y +1 per update
  [2] = { x = $0000, y = $0001 }
  ; Southwest acceleration. X -1, y +1 per update
  [3] = { x = $FFFF, y = $0001 }
  ; West acceleration. X -1, y +0 per update
  [4] = { x = $FFFF, y = $0000 }
  ; Northwest acceleration. X -1, y -1 per update
  [5] = { x = $FFFF, y = $FFFF }
  ; North acceleration. X +0, y -1 per update
  [6] = { x = $0000, y = $FFFF }
  ; Northeast acceleration. X +1, y -1 per update
  [7] = { x = $0001, y = $FFFF }
endDataStructs

StoredGigasDirectionAccelerationTrailer:
  db $60

dataStructs HexasNearApproachSequencePointers
  ; Near octant 0: mode $03, leftward movement.
  [0] = { offset = (ConfiguredBoss09StoredModeSequenceC2E142 & $FFFF) }
  ; Near octant 1: mode $01, upward movement.
  [1] = { offset = (ConfiguredBoss09StoredModeSequenceC2E13E & $FFFF) }
  ; Near octant 2: mode $04, rightward movement.
  [2] = { offset = (ConfiguredBoss09StoredModeSequenceC2E144 & $FFFF) }
  ; Near octant 3: mode $02, downward movement.
  [3] = { offset = (ConfiguredBoss09StoredModeSequenceC2E140 & $FFFF) }
endDataStructs

dataStructs HexasFarApproachSequencePointers
  ; Far octant 0 and near octant 4: mode $04, rightward movement.
  [0] = { offset = (ConfiguredBoss09StoredModeSequenceC2E144 & $FFFF) }
  ; Far octant 1 and near octant 5: mode $02, downward movement.
  [1] = { offset = (ConfiguredBoss09StoredModeSequenceC2E140 & $FFFF) }
  ; Far octant 2 and near octant 6: mode $03, leftward movement.
  [2] = { offset = (ConfiguredBoss09StoredModeSequenceC2E142 & $FFFF) }
  ; Far octant 3 and near octant 7: mode $01, upward movement.
  [3] = { offset = (ConfiguredBoss09StoredModeSequenceC2E13E & $FFFF) }
endDataStructs

; The far octants continue into the first four alternate entries. Each word is a
; C2 boss-mode sequence offset stored in bank DC.
dataStructs HexasAlternateAttackSequencePointers
  ; Alternate phase 0 selection; also far approach octant 4: enter mode $06 to set phase 0.
  [0] = { offset = (ConfiguredBoss09StoredModeSequenceC2E148 & $FFFF) }
  ; Alternate phase 1 selection; also far approach octant 5: enter mode $07 to set phase 1.
  [1] = { offset = (ConfiguredBoss09StoredModeSequenceC2E14A & $FFFF) }
  ; Alternate phase 2 selection; also far approach octant 6: enter mode $08 to set phase 2.
  [2] = { offset = (ConfiguredBoss09StoredModeSequenceC2E14C & $FFFF) }
  ; Alternate phase 3 selection; also far approach octant 7: enter mode $09 to set phase 3.
  [3] = { offset = (ConfiguredBoss09StoredModeSequenceC2E14E & $FFFF) }
  ; Alternate phase 4 selection: enter mode $0A to set phase 4.
  [4] = { offset = (ConfiguredBoss09StoredModeSequenceC2E150 & $FFFF) }
endDataStructs

dataStructs HexasRegularPhaseZeroSequencePointers
  ; Phase zero regular choice 0, queue spell request $0026.
  [0] = { offset = (ConfiguredBoss09StoredModeSequenceC2E152 & $FFFF) }
  ; Phase zero regular choice 1, create offset attack $16 and then restore the base palette and
  ; weapon.
  [1] = { offset = (ConfiguredBoss09StoredModeSequenceC2E170 & $FFFF) }
endDataStructs

dataStructs HexasRegularPhaseOneSequencePointers
  ; Phase one regular choice 0, queue spell request $0006.
  [0] = { offset = (ConfiguredBoss09StoredModeSequenceC2E158 & $FFFF) }
  ; Phase one regular choice 1, queue spell request $0007.
  [1] = { offset = (ConfiguredBoss09StoredModeSequenceC2E160 & $FFFF) }
  ; Phase one regular choice 2, queue spell requests $0006 then $0007.
  [2] = { offset = (ConfiguredBoss09StoredModeSequenceC2E16A & $FFFF) }
endDataStructs

dataStructs HexasRegularPhaseTwoSequencePointers
  ; Phase two regular choice 0, queue spell request $0000.
  [0] = { offset = (ConfiguredBoss09StoredModeSequenceC2E156 & $FFFF) }
  ; Phase two regular choice 1, queue spell request $0001.
  [1] = { offset = (ConfiguredBoss09StoredModeSequenceC2E15E & $FFFF) }
  ; Phase two regular choice 2, queue spell requests $0000 then $0001.
  [2] = { offset = (ConfiguredBoss09StoredModeSequenceC2E167 & $FFFF) }
endDataStructs

dataStructs HexasRegularPhaseThreeSequencePointers
  ; Phase three regular choice 0, queue spell request $000C.
  [0] = { offset = (ConfiguredBoss09StoredModeSequenceC2E154 & $FFFF) }
  ; Phase three regular choice 1, queue spell request $000E.
  [1] = { offset = (ConfiguredBoss09StoredModeSequenceC2E15C & $FFFF) }
  ; Phase three regular choice 2, queue spell requests $000C then $000E.
  [2] = { offset = (ConfiguredBoss09StoredModeSequenceC2E164 & $FFFF) }
endDataStructs

dataStructs HexasRegularPhaseFourSequencePointers
  ; Phase four regular choice 0, queue spell request $0012.
  [0] = { offset = (ConfiguredBoss09StoredModeSequenceC2E15A & $FFFF) }
  ; Phase four regular choice 1, queue spell request $0014.
  [1] = { offset = (ConfiguredBoss09StoredModeSequenceC2E162 & $FFFF) }
  ; Phase four regular choice 2, queue spell requests $0012 then $0014.
  [2] = { offset = (ConfiguredBoss09StoredModeSequenceC2E16D & $FFFF) }
endDataStructs

; The follower matches these four marker bytes to the corresponding animation words.
struct HexasFollowerMarkerTable $0
  .marker: db[4]
  .animation: dw[4]
endstruct

dataStruct HexasFollowerMarkers: HexasFollowerMarkerTable, {
  marker = [$06, $09, $08, $00],
  animation = [$00C7, $00C8, $00C9, $00CA]
}

; Axe Beak and Spring Beak share these mode-sequence offsets. The first table is
; indexed by target octant; the other tables use phase and random selectors.
; Bank $C2 mode-sequence starts, in selector order.
dataStructs BirdBossDirectionalMovementSequences: BankPointer count 8 firstindex 0
  [0] = { offset = (SpringBeakStoredModeSequenceE315 & $FFFF) }
  [1] = { offset = (SpringBeakStoredModeSequenceE315 & $FFFF) }
  [2] = { offset = (SpringBeakStoredModeSequenceE315 & $FFFF) }
  [3] = { offset = (SpringBeakStoredModeSequenceE313 & $FFFF) }
  [4] = { offset = (SpringBeakStoredModeSequenceE313 & $FFFF) }
  [5] = { offset = (SpringBeakStoredModeSequenceE313 & $FFFF) }
  [6] = { offset = (SpringBeakStoredModeSequenceE313 & $FFFF) }
  [7] = { offset = (SpringBeakStoredModeSequenceE315 & $FFFF) }
endDataStructs

; Bank $C2 mode-sequence starts, in selector order.
dataStructs BirdBossFirstPhaseRandomSequences: BankPointer count 6 firstindex 0
  [0] = { offset = (SpringBeakStoredModeSequenceE317 & $FFFF) }
  [1] = { offset = (SpringBeakStoredModeSequenceE31B & $FFFF) }
  [2] = { offset = (SpringBeakStoredModeSequenceE31F & $FFFF) }
  [3] = { offset = (SpringBeakStoredModeSequenceE323 & $FFFF) }
  [4] = { offset = (SpringBeakStoredModeSequenceE327 & $FFFF) }
  [5] = { offset = (SpringBeakStoredModeSequenceE32B & $FFFF) }
endDataStructs

; Bank $C2 mode-sequence starts, in selector order.
dataStructs BirdBossSecondPhaseIndexedSequences: BankPointer count 6 firstindex 0
  [0] = { offset = (SpringBeakStoredModeSequenceE32F & $FFFF) }
  [1] = { offset = (SpringBeakStoredModeSequenceE333 & $FFFF) }
  [2] = { offset = (SpringBeakStoredModeSequenceE337 & $FFFF) }
  [3] = { offset = (SpringBeakStoredModeSequenceE33B & $FFFF) }
  [4] = { offset = (SpringBeakStoredModeSequenceE33F & $FFFF) }
  [5] = { offset = (SpringBeakStoredModeSequenceE343 & $FFFF) }
endDataStructs

; Bank $C2 mode-sequence starts, in selector order.
dataStructs BirdBossVariantZeroGeneralAttacks: BankPointer count 4 firstindex 0
  [0] = { offset = (SpringBeakStoredModeSequenceE34B & $FFFF) }
  [1] = { offset = (SpringBeakStoredModeSequenceE351 & $FFFF) }
  [2] = { offset = (SpringBeakStoredModeSequenceE35D & $FFFF) }
  [3] = { offset = (SpringBeakStoredModeSequenceE365 & $FFFF) }
endDataStructs

; Bank $C2 mode-sequence starts, in selector order.
dataStructs BirdBossVariantZeroTargetedAttacks: BankPointer count 2 firstindex 0
  [0] = { offset = (SpringBeakStoredModeSequenceE34D & $FFFF) }
  [1] = { offset = (SpringBeakStoredModeSequenceE34F & $FFFF) }
endDataStructs

; Bank $C2 mode-sequence starts, in selector order.
dataStructs BirdBossVariantOneAttacks: BankPointer count 7 firstindex 0
  [0] = { offset = (SpringBeakStoredModeSequenceE353 & $FFFF) }
  [1] = { offset = (SpringBeakStoredModeSequenceE355 & $FFFF) }
  [2] = { offset = (SpringBeakStoredModeSequenceE357 & $FFFF) }
  [3] = { offset = (SpringBeakStoredModeSequenceE359 & $FFFF) }
  [4] = { offset = (SpringBeakStoredModeSequenceE35B & $FFFF) }
  [5] = { offset = (SpringBeakStoredModeSequenceE36D & $FFFF) }
  [6] = { offset = (SpringBeakStoredModeSequenceE375 & $FFFF) }
endDataStructs

; Both the target-vector selector and the immediate-position callback read these
; same integer X/Y pairs. Nonzero mode selectors index four-byte records.
; Both bird variants use unsigned whole-pixel positions in the boss room.
struct BirdBossRoomPosition $0
  .x: dw
  .y: dw
endstruct

dataStructs BirdBossVariantZeroHomeCoordinates: BirdBossRoomPosition count 1 firstindex 0
  [0] = { x = $00F0, y = $00E0 }
endDataStructs

dataStructs BirdBossVariantOneHomeCoordinates: BirdBossRoomPosition count 1 firstindex 0
  [0] = { x = $0130, y = $01B0 }
endDataStructs

dataStructs BirdBossVariantZeroPhaseCoordinates: BirdBossRoomPosition count 6 firstindex 0
  [0] = { x = $0090, y = $0090 }
  [1] = { x = $00F0, y = $00B0 }
  [2] = { x = $0140, y = $00A0 }
  [3] = { x = $0090, y = $0130 }
  [4] = { x = $00F0, y = $0120 }
  [5] = { x = $0150, y = $0140 }
endDataStructs

dataStructs BirdBossVariantOnePhaseCoordinates: BirdBossRoomPosition count 6 firstindex 0
  [0] = { x = $00B0, y = $0140 }
  [1] = { x = $01E0, y = $0140 }
  [2] = { x = $00C0, y = $01A0 }
  [3] = { x = $00D0, y = $0180 }
  [4] = { x = $0190, y = $0190 }
  [5] = { x = $01B0, y = $01A0 }
endDataStructs

dataStructs BirdBossVariantZeroAlternateCoordinates: BirdBossRoomPosition count 2 firstindex 0
  [0] = { x = $0080, y = $00D0 }
  [1] = { x = $0150, y = $00E0 }
endDataStructs

dataStructs BirdBossVariantOneAlternateCoordinates: BirdBossRoomPosition count 2 firstindex 0
  [0] = { x = $00E8, y = $0120 }
  [1] = { x = $0198, y = $0120 }
endDataStructs

dataStructs VampirePrimaryDirectionScripts
  ; East. Animation $00CF, rightward movement, then shared motion/completion stream, animation
  ; $00D1, clears flight flag and waits two ticks
  [0] = { offset = (ConfiguredBoss04StoredModeSequenceC2E5D0 & $FFFF) }
  ; South. Animation $00CE, upward movement, then shared motion/completion stream, animation $00D1,
  ; clears flight flag and waits two ticks
  [1] = { offset = (ConfiguredBoss04StoredModeSequenceC2E5CA & $FFFF) }
  ; West. Animation $00D0, leftward movement, then shared motion/completion stream, animation $00D1,
  ; clears flight flag and waits two ticks
  [2] = { offset = (ConfiguredBoss04StoredModeSequenceC2E5CD & $FFFF) }
  ; North. Animation $00E1, animation $00D1, clears flight flag and waits two ticks
  [3] = { offset = (ConfiguredBoss04StoredModeSequenceC2E5D3 & $FFFF) }
endDataStructs

dataStructs VampireSecondaryDirectionScripts
  ; East. Animation $00D4 and stop movement
  [0] = { offset = (ConfiguredBoss04StoredModeSequenceC2E5E0 & $FFFF) }
  ; South. Animation $00D7, animation $00D8, weapon $0051, allocate grab helper and hold target for
  ; 36 ticks, release held target, mark mutual hit bits, wait one tick
  [1] = { offset = (ConfiguredBoss04StoredModeSequenceC2E5EC & $FFFF) }
  ; West. Direction-flipped animation $00D6 and equip weapon $004D
  [2] = { offset = (ConfiguredBoss04StoredModeSequenceC2E5DE & $FFFF) }
endDataStructs

dataStructs VampirePhaseScripts
  ; Phase RNG choice 0. Animation $00DC and queue spell request $0008
  [0] = { offset = (ConfiguredBoss04StoredModeSequenceC2E5E2 & $FFFF) }
  ; Phase RNG choice 1. Animation $00DD and queue spell request $0006
  [1] = { offset = (ConfiguredBoss04StoredModeSequenceC2E5E4 & $FFFF) }
  ; Phase RNG choice 2. Animation $00DF, create offset attack $13, equip weapon $0013
  [2] = { offset = (ConfiguredBoss04StoredModeSequenceC2E5F5 & $FFFF) }
endDataStructs

dataStructs VampireVariantScripts
  ; Variant RNG choice 0. Animation $00DD and queue spell request $0006
  [0] = { offset = (ConfiguredBoss04StoredModeSequenceC2E5E4 & $FFFF) }
  ; Variant RNG choice 1. Animation $00DC and queue spell request $0008
  [1] = { offset = (ConfiguredBoss04StoredModeSequenceC2E5E6 & $FFFF) }
  ; Variant RNG choice 2. Animation $00D4, animation $00D2, allocate homing projectile and equip
  ; weapon $0052
  [2] = { offset = (ConfiguredBoss04StoredModeSequenceC2E5F9 & $FFFF) }
  ; Variant RNG choice 3. Animation $00DE and queue spell request $0025
  [3] = { offset = (ConfiguredBoss04StoredModeSequenceC2E5E8 & $FFFF) }
  ; Variant RNG choice 4. Animation $00DF, create offset attack $17, equip weapon $004B
  [4] = { offset = (ConfiguredBoss04StoredModeSequenceC2E5F7 & $FFFF) }
  ; Variant RNG choice 5. Animation $00DE and queue spell request $0026
  [5] = { offset = (ConfiguredBoss04StoredModeSequenceC2E5EA & $FFFF) }
endDataStructs

dataStructs VampireDirectionAcceleration
  ; East fixed-point acceleration. X Δ$1000/$0000, y Δ$0000/$0000
  [0] = { x_fraction = $1000, x_integer = $0000, y_fraction = $0000, y_integer = $0000 }
  ; South fixed-point acceleration. X Δ$0000/$0000, y Δ$1000/$0000
  [1] = { x_fraction = $0000, x_integer = $0000, y_fraction = $1000, y_integer = $0000 }
  ; West fixed-point acceleration. X Δ$F000/$FFFF, y Δ$0000/$0000
  [2] = { x_fraction = $F000, x_integer = $FFFF, y_fraction = $0000, y_integer = $0000 }
  ; North fixed-point acceleration. X Δ$0000/$0000, y Δ$F000/$FFFF
  [3] = { x_fraction = $0000, x_integer = $0000, y_fraction = $F000, y_integer = $FFFF }
endDataStructs

dataStructs VampireEightDirectionVelocity
  ; East direct chase velocity. X +2, y +0
  [0] = { x_speed = $0002, y_speed = $0000 }
  ; Southeast direct chase velocity. X +2, y +2
  [1] = { x_speed = $0002, y_speed = $0002 }
  ; South direct chase velocity. X +0, y +2
  [2] = { x_speed = $0000, y_speed = $0002 }
  ; Southwest direct chase velocity. X -2, y +2
  [3] = { x_speed = $FFFE, y_speed = $0002 }
  ; West direct chase velocity. X -2, y +0
  [4] = { x_speed = $FFFE, y_speed = $0000 }
  ; Northwest direct chase velocity. X -2, y -2
  [5] = { x_speed = $FFFE, y_speed = $FFFE }
  ; North direct chase velocity. X +0, y -2
  [6] = { x_speed = $0000, y_speed = $FFFE }
  ; Northeast direct chase velocity. X +2, y -2
  [7] = { x_speed = $0002, y_speed = $FFFE }
endDataStructs

; Signed X/Y pairs shared by launch and retarget. Index by direction times four.
; Signed X/Y step for the eight projectile headings, starting at positive X.
dataStructs VampireProjectileLaunchVectors: MantisAttackVector count 8 firstindex 0
  [0] = { x_speed = $0001, y_speed = $0000 }
  [1] = { x_speed = $0001, y_speed = $0001 }
  [2] = { x_speed = $0000, y_speed = $0001 }
  [3] = { x_speed = $FFFF, y_speed = $0001 }
  [4] = { x_speed = $FFFF, y_speed = $0000 }
  [5] = { x_speed = $FFFF, y_speed = $FFFF }
  [6] = { x_speed = $0000, y_speed = $FFFF }
  [7] = { x_speed = $0001, y_speed = $FFFF }
endDataStructs

StoredVampireProjectileLaunchVectorTrailer:
  db $60

dataStructs DarkLichNearDirectionSequences
  ; Near mode-sequence pointer in bank C2.
  [0] = { offset = (DarkLichModeSequences.sequence_e852 & $FFFF) }
  ; Near mode-sequence pointer in bank C2.
  [1] = { offset = (DarkLichModeSequences.sequence_e84e & $FFFF) }
  ; Near mode-sequence pointer in bank C2.
  [2] = { offset = (DarkLichModeSequences.sequence_e850 & $FFFF) }
  ; Near mode-sequence pointer in bank C2.
  [3] = { offset = (DarkLichModeSequences.sequence_e84e & $FFFF) }
endDataStructs

dataStructs DarkLichFarDirectionSequences
  ; Near mode-sequence pointer in bank C2.
  [0] = { offset = (DarkLichModeSequences.sequence_e85a & $FFFF) }
  ; Near mode-sequence pointer in bank C2.
  [1] = { offset = (DarkLichModeSequences.sequence_e854 & $FFFF) }
  ; Near mode-sequence pointer in bank C2.
  [2] = { offset = (DarkLichModeSequences.sequence_e858 & $FFFF) }
  ; Near mode-sequence pointer in bank C2.
  [3] = { offset = (DarkLichModeSequences.sequence_e856 & $FFFF) }
endDataStructs

dataStructs DarkLichFallbackSequences
  ; Near mode-sequence pointer in bank C2.
  [0] = { offset = (DarkLichModeSequences.sequence_e864 & $FFFF) }
  ; Near mode-sequence pointer in bank C2.
  [1] = { offset = (DarkLichModeSequences.sequence_e868 & $FFFF) }
endDataStructs

dataStructs DarkLichAlternateFallbackSequences
  ; Near mode-sequence pointer in bank C2.
  [0] = { offset = (DarkLichModeSequences.sequence_e86a & $FFFF) }
  ; Near mode-sequence pointer in bank C2.
  [1] = { offset = (DarkLichModeSequences.sequence_e86e & $FFFF) }
endDataStructs

dataStructs DarkLichFinalNearDirectionSequences
  ; Use the fallback selector.
  [0] = { offset = $0000 }
  ; Near mode-sequence pointer in bank C2.
  [1] = { offset = (DarkLichModeSequences.sequence_e866 & $FFFF) }
  ; Use the fallback selector.
  [2] = { offset = $0000 }
  ; Near mode-sequence pointer in bank C2.
  [3] = { offset = (DarkLichModeSequences.sequence_e870 & $FFFF) }
endDataStructs

dataStructs DarkLichFinalFarDirectionSequences
  ; Use the fallback selector.
  [0] = { offset = $0000 }
  ; Near mode-sequence pointer in bank C2.
  [1] = { offset = (DarkLichModeSequences.sequence_e86c & $FFFF) }
  ; Use the fallback selector.
  [2] = { offset = $0000 }
  ; Near mode-sequence pointer in bank C2.
  [3] = { offset = (DarkLichModeSequences.sequence_e872 & $FFFF) }
endDataStructs

dataStructs DarkLichTransitionSevenSequences
  ; Near mode-sequence pointer in bank C2.
  [0] = { offset = (DarkLichModeSequences.sequence_e874 & $FFFF) }
  ; Near mode-sequence pointer in bank C2.
  [1] = { offset = (DarkLichModeSequences.sequence_e876 & $FFFF) }
  ; Near mode-sequence pointer in bank C2.
  [2] = { offset = (DarkLichModeSequences.sequence_e878 & $FFFF) }
  ; Near mode-sequence pointer in bank C2.
  [3] = { offset = (DarkLichModeSequences.sequence_e87a & $FFFF) }
  ; Near mode-sequence pointer in bank C2.
  [4] = { offset = (DarkLichModeSequences.sequence_e87c & $FFFF) }
  ; Near mode-sequence pointer in bank C2.
  [5] = { offset = (DarkLichModeSequences.sequence_e87e & $FFFF) }
  ; Near mode-sequence pointer in bank C2.
  [6] = { offset = (DarkLichModeSequences.sequence_e880 & $FFFF) }
endDataStructs

dataStructs DarkLichTransitionNineSequences
  ; Near mode-sequence pointer in bank C2.
  [0] = { offset = (DarkLichModeSequences.sequence_e882 & $FFFF) }
  ; Near mode-sequence pointer in bank C2.
  [1] = { offset = (DarkLichModeSequences.sequence_e884 & $FFFF) }
  ; Near mode-sequence pointer in bank C2.
  [2] = { offset = (DarkLichModeSequences.sequence_e886 & $FFFF) }
  ; Near mode-sequence pointer in bank C2.
  [3] = { offset = (DarkLichModeSequences.sequence_e888 & $FFFF) }
  ; Near mode-sequence pointer in bank C2.
  [4] = { offset = (DarkLichModeSequences.sequence_e88a & $FFFF) }
  ; Near mode-sequence pointer in bank C2.
  [5] = { offset = (DarkLichModeSequences.sequence_e88c & $FFFF) }
  ; Near mode-sequence pointer in bank C2.
  [6] = { offset = (DarkLichModeSequences.sequence_e88e & $FFFF) }
  ; Near mode-sequence pointer in bank C2.
  [7] = { offset = (DarkLichModeSequences.sequence_e890 & $FFFF) }
  ; Near mode-sequence pointer in bank C2.
  [8] = { offset = (DarkLichModeSequences.sequence_e892 & $FFFF) }
endDataStructs

dataStructs DarkLichCompanionAnimations
  ; Body mode 0: animation $FA.
  [0] = { animation = $00FA }
  ; Body mode 1: animation $FA.
  [1] = { animation = $00FA }
  ; Body mode 2: animation $FA.
  [2] = { animation = $00FA }
  ; Body mode 3: animation $FA.
  [3] = { animation = $00FA }
  ; Body mode 4: animation $FA.
  [4] = { animation = $00FA }
  ; Body mode 5: animation $FA.
  [5] = { animation = $00FA }
  ; Body mode 6: animation $FA.
  [6] = { animation = $00FA }
  ; Body mode 7: animation $FA.
  [7] = { animation = $00FA }
  ; Body mode 8: animation $FA.
  [8] = { animation = $00FA }
  ; Body mode 9: animation $FA.
  [9] = { animation = $00FA }
  ; Body mode 10: animation $FA.
  [10] = { animation = $00FA }
  ; Body mode 11: animation $FA.
  [11] = { animation = $00FA }
  ; Body mode 12: animation $FA.
  [12] = { animation = $00FA }
  ; Body mode 13: animation $FA.
  [13] = { animation = $00FA }
  ; Body mode 14: animation $FA.
  [14] = { animation = $00FA }
  ; Body mode 15: animation $FA.
  [15] = { animation = $00FA }
  ; Body mode 16: animation $FA.
  [16] = { animation = $00FA }
  ; Body mode 17: animation $FA.
  [17] = { animation = $00FA }
  ; Body mode 18: animation $FA.
  [18] = { animation = $00FA }
  ; Body mode 19: animation $FA.
  [19] = { animation = $00FA }
  ; Body mode 20: animation $FA.
  [20] = { animation = $00FA }
  ; Body mode 21: animation $FA.
  [21] = { animation = $00FA }
  ; Body mode 22: animation $FA.
  [22] = { animation = $00FA }
  ; Body mode 23: animation $FA.
  [23] = { animation = $00FA }
  ; Body mode 24: animation $FB.
  [24] = { animation = $00FB }
  ; Body mode 25: animation $FC.
  [25] = { animation = $00FC }
  ; Body mode 26: animation $FC.
  [26] = { animation = $00FC }
  ; Body mode 27: animation $FC.
  [27] = { animation = $00FC }
  ; Body mode 28: animation $FB.
  [28] = { animation = $00FB }
  ; Body mode 29: animation $FB.
  [29] = { animation = $00FB }
  ; Body mode 30: animation $133.
  [30] = { animation = $0133 }
  ; Body mode 31: animation $133.
  [31] = { animation = $0133 }
  ; Body mode 32: animation $133.
  [32] = { animation = $0133 }
  ; Body mode 33: animation $133.
  [33] = { animation = $0133 }
  ; Body mode 34: animation $133.
  [34] = { animation = $0133 }
  ; Body mode 35: animation $133.
  [35] = { animation = $0133 }
  ; Body mode 36: animation $133.
  [36] = { animation = $0133 }
  ; Body mode 37: animation $133.
  [37] = { animation = $0133 }
  ; Body mode 38: animation $133.
  [38] = { animation = $0133 }
  ; Body mode 39: animation $133.
  [39] = { animation = $0133 }
endDataStructs

dataStructs MechRiderBaseLaneAttacks
  ; Base variant in lane with boss left of target. Charge at x speed +6 and select facing animation
  ; $0100.
  [0] = { offset = (MechRiderModeSequences[16].mode & $FFFF) }
  ; Base variant in lane with boss at or right of target. Charge at x speed -6 and select facing
  ; animation $0100.
  [1] = { offset = (MechRiderModeSequences[19].mode & $FFFF) }
endDataStructs

dataStructs MechRiderBaseOutsideAttacks
  ; Base variant outside the lane with boss left of target. Repeat the weapon-$46 pose and homing
  ; shot sequence three times.
  [0] = { offset = (MechRiderModeSequences[22].mode & $FFFF) }
  ; Base variant outside the lane with boss at or right of target. Repeat the shared weapon-$46 pose
  ; and homing shot sequence three times.
  [1] = { offset = (MechRiderModeSequences[29].mode & $FFFF) }
endDataStructs

dataStructs MechRiderSecondLeftLaneAttacks
  ; Second variant left in-lane random draw 0. Charge at x speed +6 and select facing animation
  ; $0100.
  [0] = { offset = (MechRiderModeSequences[16].mode & $FFFF) }
  ; Second variant left in-lane random draw 1. Spawn a homing shot through animation $0103.
  [1] = { offset = (MechRiderModeSequences[36].mode & $FFFF) }
  ; Second variant left in-lane random draw 2. Charge at x speed +6, then perform the short attack
  ; at x speed +4.
  [2] = { offset = (MechRiderModeSequences[40].mode & $FFFF) }
endDataStructs

dataStructs MechRiderSecondRightLaneAttacks
  ; Second variant at-or-right in-lane random draw 0. Charge at x speed -6 and select facing
  ; animation $0100.
  [0] = { offset = (MechRiderModeSequences[19].mode & $FFFF) }
  ; Second variant at-or-right in-lane random draw 1. Spawn a homing shot through animation $0103.
  [1] = { offset = (MechRiderModeSequences[38].mode & $FFFF) }
  ; Second variant at-or-right in-lane random draw 2. Charge at x speed -6, then perform the short
  ; attack at x speed -4.
  [2] = { offset = (MechRiderModeSequences[43].mode & $FFFF) }
endDataStructs

dataStructs MechRiderSecondLeftOutsideAttacks
  ; Second variant left outside-lane draw 0. Repeat the weapon-$46 pose and homing shot sequence
  ; three times.
  [0] = { offset = (MechRiderModeSequences[22].mode & $FFFF) }
  ; Second variant left outside-lane draw 1. Spawn offset attack $19 and load the shot palette.
  [1] = { offset = (MechRiderModeSequences[10].mode & $FFFF) }
endDataStructs

dataStructs MechRiderSecondRightOutsideAttacks
  ; Second variant at-or-right outside-lane draw 0. Repeat the shared weapon-$46 pose and homing
  ; shot sequence three times.
  [0] = { offset = (MechRiderModeSequences[29].mode & $FFFF) }
  ; Second variant at-or-right outside-lane draw 1. Spawn offset attack $19 and load the shot
  ; palette.
  [1] = { offset = (MechRiderModeSequences[10].mode & $FFFF) }
endDataStructs

dataStructs MechRiderThirdLeftLaneAttacks
  ; Third variant left in-lane draw 0. Mode $15. Set horizontal flip and set X speed +6 for the
  ; vertical-bob attack with weapon $41.
  [0] = { offset = (MechRiderModeSequences[36].mode & $FFFF) }
  ; Third variant left in-lane random draw 1. Charge at x speed +6, then perform the short attack at
  ; x speed +4.
  [1] = { offset = (MechRiderModeSequences[40].mode & $FFFF) }
endDataStructs

dataStructs MechRiderThirdRightLaneAttacks
  ; Third variant at-or-right in-lane draw 0. Mode $16. Clear horizontal flip and set X speed -6 for
  ; the vertical-bob attack with weapon $41.
  [0] = { offset = (MechRiderModeSequences[38].mode & $FFFF) }
  ; Third variant at-or-right in-lane random draw 1. Charge at x speed -6, then perform the short
  ; attack at x speed -4.
  [1] = { offset = (MechRiderModeSequences[43].mode & $FFFF) }
endDataStructs

dataStructs MechRiderThirdLeftOutsideAttacks
  ; Third variant left outside the lane at HP ratio below two. Spawn offset attack $19 and load the
  ; shot palette.
  [0] = { offset = (MechRiderModeSequences[10].mode & $FFFF) }
  ; Third variant left outside the lane at HP ratio two or more. Spawn offset attack $1a and load
  ; the shot palette.
  [1] = { offset = (MechRiderModeSequences[13].mode & $FFFF) }
endDataStructs

dataStructs MechRiderThirdRightOutsideAttacks
  ; Third variant at or right outside the lane at HP ratio below two. Spawn offset attack $19 and
  ; load the shot palette.
  [0] = { offset = (MechRiderModeSequences[10].mode & $FFFF) }
  ; Third variant at or right outside the lane at HP ratio two or more. Spawn offset attack $1a and
  ; load the shot palette.
  [1] = { offset = (MechRiderModeSequences[13].mode & $FFFF) }
endDataStructs

dataStructs MechRiderShotAnimationIds
  ; East
  [0] = { animation = $0106 }
  ; South-east
  [1] = { animation = $0105 }
  ; South
  [2] = { animation = $0104 }
  ; South-west
  [3] = { animation = $0105 }
  ; West
  [4] = { animation = $0106 }
  ; North-west
  [5] = { animation = $0105 }
  ; North
  [6] = { animation = $0104 }
  ; North-east
  [7] = { animation = $0105 }
endDataStructs

dataStructs MechRiderShotOrientationFlags
  ; East
  [0] = { flags = $0000 }
  ; South-east
  [1] = { flags = $0080 }
  ; South
  [2] = { flags = $0080 }
  ; South-west
  [3] = { flags = $00C0 }
  ; West
  [4] = { flags = $0040 }
  ; North-west
  [5] = { flags = $0040 }
  ; North
  [6] = { flags = $0000 }
  ; North-east
  [7] = { flags = $0000 }
endDataStructs

dataStructs MechRiderShotAccelerationVectors
  ; East
  [0] = { x = $0002, y = $0000 }
  ; South-east
  [1] = { x = $0002, y = $0002 }
  ; South
  [2] = { x = $0000, y = $0002 }
  ; South-west
  [3] = { x = $FFFE, y = $0002 }
  ; West
  [4] = { x = $FFFE, y = $0000 }
  ; North-west
  [5] = { x = $FFFE, y = $FFFE }
  ; North
  [6] = { x = $0000, y = $FFFE }
  ; North-east
  [7] = { x = $0002, y = $FFFE }
endDataStructs

StoredSerpentTurnReturnClearCarryOpcode:
  db $18

StoredMechRiderShotAccelerationTrailer:
  db $60

; Bank $C2 mode-sequence starts, in selector order.
dataStructs SerpentTurnDirectionSequences: BankPointer count 4 firstindex 0
  [0] = { offset = (SerpentAiModeSequenceC2ED2D & $FFFF) }
  [1] = { offset = (SerpentAiModeSequenceC2ED2F & $FFFF) }
  [2] = { offset = (SerpentAiModeSequenceC2ED31 & $FFFF) }
  [3] = { offset = (SerpentAiModeSequenceC2ED33 & $FFFF) }
endDataStructs

; Bank $C2 mode-sequence starts, in selector order.
dataStructs SerpentCurrentDirectionSequences: BankPointer count 4 firstindex 0
  [0] = { offset = (SerpentAiModeSequenceC2ED35 & $FFFF) }
  [1] = { offset = (SerpentAiModeSequenceC2ED37 & $FFFF) }
  [2] = { offset = (SerpentAiModeSequenceC2ED39 & $FFFF) }
  [3] = { offset = (SerpentAiModeSequenceC2ED3B & $FFFF) }
endDataStructs

; Bank $C2 mode-sequence starts, in selector order.
dataStructs SerpentNormalDistanceDirectionSequences: BankPointer count 4 firstindex 0
  [0] = { offset = (SerpentAiModeSequenceC2ED3D & $FFFF) }
  [1] = { offset = (SerpentAiModeSequenceC2ED3F & $FFFF) }
  [2] = { offset = (SerpentAiModeSequenceC2ED41 & $FFFF) }
  [3] = { offset = (SerpentAiModeSequenceC2ED43 & $FFFF) }
endDataStructs

; The following five bytes of this table also belong to the editable planar tile.
DragonWormNonNearSequenceIndexLow:
  db $45

BossAttackSelectorStorage:
  includeAsset("../assets/images/background-tiles/4bpp-dce580.png", "snes.tile.4bpp", layout: { tileOrder: "row-major" }, palette: "embedded", anchors: { childProcedure: $103, childPalette: $141, initialAnimation: $17F, targetAnimation: $1BD, initialSound: $1FB, targetSound: $239 }, symbols: {
    SerpentNearDistanceDirectionSequences: { region: "SerpentNearDistanceDirectionSequences", offset: $0005, size: 0 },
    DragonWormNearDistanceDirectionSequences: { region: "DragonWormNearDistanceDirectionSequences", offset: $000D, size: 0 },
    SerpentSegmentDirectionAttributes: { region: "SerpentSegmentDirectionAttributes", offset: $0015, size: 0 },
    SerpentTailDirectionAttributes: { region: "SerpentTailDirectionAttributes", offset: $001D, size: 0 },
    SerpentTailVariantZeroAnimations: { region: "SerpentTailVariantZeroAnimations", offset: $0025, size: 0 },
    SerpentTailVariantNonzeroAnimations: { region: "SerpentTailVariantNonzeroAnimations", offset: $002D, size: 0 },
    PureLandDragonLocalMovementSequences: { region: "PureLandDragonLocalMovementSequences", offset: $0035, size: 0 },
    PureLandDragonSnowOtherNearAttackSequences: { region: "PureLandDragonSnowOtherNearAttackSequences", offset: $0045, size: 0 },
    PureLandDragonRedOtherNearAttackSequences: { region: "PureLandDragonRedOtherNearAttackSequences", offset: $004B, size: 0 },
    PureLandDragonBlueOtherNearAttackSequences: { region: "PureLandDragonBlueOtherNearAttackSequences", offset: $0051, size: 0 },
    PureLandDragonSharedSideAttackSequences: { region: "PureLandDragonSharedSideAttackSequences", offset: $0057, size: 0 },
    TropicalloAimDirectionFlagWords: { region: "TropicalloAimDirectionFlagWords", offset: $007B, size: 0 },
    TropicalloAimOctantPlacementLowByte: { region: "TropicalloAimOctantPlacementLowByte", offset: $00AB, size: 0 },
    TropicalloVariantNibbleRemap: { region: "TropicalloVariantNibbleRemap", offset: $00B3, size: 0 },
    BramblerPartRemovalRemap: { region: "BramblerPartRemovalRemap", offset: $00B7, size: 0 },
    TropicalloAimOctantPlacementHighByte: { region: "TropicalloAimOctantPlacementHighByte", offset: $00BB, size: 0 },
    TropicalloPartOriginDeltaWordStream: { region: "TropicalloPartOriginDeltaWordStream", offset: $00C3, size: 0 },
    TropicalloAimedPartOriginWordStream: { region: "TropicalloAimedPartOriginWordStream", offset: $00D3, size: 0 },
    BossAttackChildProcedureOffsetsBySelector: "childProcedure", BossAttackChildPaletteIdsBySelector: "childPalette", BossGuestInitialAnimationIdsBySelector: "initialAnimation", BossGuestTargetAnimationIdsBySelector: "targetAnimation", BossGuestInitialSoundIdsBySelector: "initialSound", BossGuestTargetSoundIdsBySelector: "targetSound" })

; The boot logo and title maps share these first 96 4bpp tiles with the 32 tiles at $C7C1C0.
BootLogoAndTitleTileGraphicsLz:
  includeAsset("../boot/logo-title-tiles.png", "snes.tile.4bpp",
    palette: "embedded", layout: { tileOrder: "row-major" }, compress: "som.lz", compressOptions: { tokenPlan: "../boot/logo-title-tiles.tokens" }, maxSize: $82F)

BootLogoTitleLzExitLookahead:
  db $26

; Literal tail of the Japanese title logo stream. The USA LZ reader stops before it.
StoredJapaneseTitleLogoLiteralAtDCF030:
  db $62, $5D, $CC, $33, $D8, $A7, $32, $CD, $95, $6A, $20, $5F, $E9, $80, $10, $30
; The first $1C2 bytes retain Japanese title-logo LZ tokens; the Japanese decoder reads
; $DCF202 once as lookahead. The following $3D bytes have no identified source role.
; This legacy 4bpp view is kept until that suffix can be represented safely.
  includeAsset("../assets/images/background-tiles/4bpp-dcf040.png", "snes.tile.4bpp", layout: { tileOrder: "row-major" }, palette: "embedded", anchors: { japaneseLogoTail: $000, japaneseLogoLookahead: $1C2 }, symbols: { StoredJapaneseTitleLogoCompressedTailAtDCF040: "japaneseLogoTail", StoredJapaneseTitleLogoLookaheadAtDCF202: "japaneseLogoLookahead" })

; Two 4 KiB VRAM uploads supply the left and right halves of the 2bpp ending night background.
EndingNightBackgroundTileGraphicsLz:
  includeAsset("../boot/ending-night-tiles.png", "som.boot.night-tiles",
    compress: "som.lz", compressOptions: { tokenPlan: "../boot/ending-night-tiles.tokens" }, maxSize: $5BA)

BootAuxiliaryLzExitLookahead:
  db $46

; Stored copy of the Japanese logo literal at $DCEFFB, following the USA LZ lookahead.
StoredJapaneseTitleLogoCopiedLiteralAtDCF7FB:
  db $B9, $B8, $47, $D1, $2E

; Ten 64-byte uploads from the Dark Force graphics staging buffer.
dataStructs SpellDarkForceVramTransfers
  [0] = {
    vram_offset_units16 = $00,
    buffer_offset_units32 = $00,
    length_units32_and_readback = $02
  }
  [1] = {
    vram_offset_units16 = $10,
    buffer_offset_units32 = $02,
    length_units32_and_readback = $02
  }
  [2] = {
    vram_offset_units16 = $02,
    buffer_offset_units32 = $04,
    length_units32_and_readback = $02
  }
  [3] = {
    vram_offset_units16 = $12,
    buffer_offset_units32 = $06,
    length_units32_and_readback = $02
  }
  [4] = {
    vram_offset_units16 = $04,
    buffer_offset_units32 = $08,
    length_units32_and_readback = $02
  }
  [5] = {
    vram_offset_units16 = $14,
    buffer_offset_units32 = $0A,
    length_units32_and_readback = $02
  }
  [6] = {
    vram_offset_units16 = $06,
    buffer_offset_units32 = $0C,
    length_units32_and_readback = $02
  }
  [7] = {
    vram_offset_units16 = $16,
    buffer_offset_units32 = $0E,
    length_units32_and_readback = $02
  }
  [8] = {
    vram_offset_units16 = $08,
    buffer_offset_units32 = $10,
    length_units32_and_readback = $02
  }
  [9] = {
    vram_offset_units16 = $18,
    buffer_offset_units32 = $12,
    length_units32_and_readback = $02
  }
endDataStructs

; Dark Force graphics setup. Expand 20 packed tiles from $D4A758 and queue 10 transfer descriptors
; at $DCF800.
dataStruct DarkForceRuntimeGraphicsHeaderPrefix, {
  packed_tile_count = $14,
  packed_source_near = (DarkForcePackedGraphics & $FFFF),
  transfer_count = $0A,
  transfer_list_near = (SpellDarkForceVramTransfers & $FFFF)
}

; The common runtime setup reads these fields after the six-byte tile and transfer prefix.
; Palette sources use banks D1 and C8; the final word enters the effect-sound requester.
; The spell loader copies these settings to the palette buffer and enqueues the sound request.
struct DarkForcePaletteSettings $0
  .palette_control_10: db ; Copied to palette-buffer field +$10.
  .palette_control_12_14: db ; Copied to palette-buffer fields +$12 and +$14.
  .animated_colors: dw ; Near source in bank D1 for five palette-animation colors.
  .palette_control_1e_20: db ; Copied to palette-buffer fields +$1E and +$20.
  .color_math: db ; Optional color-math register setup at PPU $30-$32.
  .base_colors: dw ; Near source in bank C8 for fifteen base palette colors.
  .sound_request: dw ; Effect-sound request word.
endstruct

dataStruct DarkForceRuntimePaletteAndSoundSettings: DarkForcePaletteSettings, {
  palette_control_10 = $21,
  palette_control_12_14 = $02,
  animated_colors = (DarkForceAnimatedPalette & $FFFF),
  palette_control_1e_20 = $1E,
  color_math = $20,
  base_colors = (DarkForceBasePalette & $FFFF),
  sound_request = $0110
}

dataStructs DarkForceSpritePartTimeline
  ; Dark Force stored part tile $100 at (-8, -8), selected at callback ages 0, 1, 2, 3, 4, 5, 6, 7,
  ; 8.
  [0] = { tile_and_flip = $00, position_nibbles = $66 }
  ; Dark Force stored part tile $102 at (-8, -8), selected at callback ages 9, 10, 11, 12.
  [1] = { tile_and_flip = $02, position_nibbles = $66 }
  ; Dark Force stored part tile $104 at (-8, -8), selected at callback ages 13, 14.
  [2] = { tile_and_flip = $04, position_nibbles = $66 }
  ; Dark Force stored part tile $106 at (-8, -8), selected at callback ages 15, 16, 17.
  [3] = { tile_and_flip = $06, position_nibbles = $66 }
  ; Dark Force stored part tile $108 at (-8, -8), selected at callback ages 18, 19.
  [4] = { tile_and_flip = $08, position_nibbles = $66 }
endDataStructs

dataStructs TransferDmaControlByType
  ; Type 1. VRAM.
  [1] = { dmap = $01 }
  ; Type 2. CGRAM.
  [2] = { dmap = $00 }
  ; Type 3. WRAM.
  [3] = { dmap = $00 }
  ; Type 4. OAM.
  [4] = { dmap = $00 }
  ; Type 5. Main-screen designation port.
  [5] = { dmap = $00 }
endDataStructs

dataStructs TransferVmainOrMaskByType
  ; Type 1. VRAM.
  [1] = { vmain_or_mask = $80 }
  ; Type 2. CGRAM.
  [2] = { vmain_or_mask = $00 }
  ; Type 3. WRAM.
  [3] = { vmain_or_mask = $00 }
  ; Type 4. OAM.
  [4] = { vmain_or_mask = $00 }
  ; Type 5. Main-screen designation port.
  [5] = { vmain_or_mask = $00 }
endDataStructs

dataStructs TransferBbusPortByType
  ; Type 1. VRAM.
  [1] = { bbad = $18 }
  ; Type 2. CGRAM.
  [2] = { bbad = $22 }
  ; Type 3. WRAM.
  [3] = { bbad = $80 }
  ; Type 4. OAM.
  [4] = { bbad = $04 }
  ; Type 5. Main-screen designation port.
  [5] = { bbad = $2C }
endDataStructs

; Fireball queues six VRAM transfers. Source $FF selects the fixed ROM fill byte.
dataStructs SpellFireballVramTransfers
  [0] = { vram_offset_units16 = $00, buffer_offset_units32 = $00, length_units32_and_readback = $29 }
  [1] = { vram_offset_units16 = $1D, buffer_offset_units32 = $FF, length_units32_and_readback = $03 }
  [2] = { vram_offset_units16 = $29, buffer_offset_units32 = $FF, length_units32_and_readback = $15 }
  [3] = { vram_offset_units16 = $36, buffer_offset_units32 = $29, length_units32_and_readback = $03 }
  [4] = { vram_offset_units16 = $2A, buffer_offset_units32 = $1D, length_units32_and_readback = $03 }
  [5] = { vram_offset_units16 = $3A, buffer_offset_units32 = $2D, length_units32_and_readback = $03 }
endDataStructs

; Seven stored bytes separate the transfer list and the mixed spell sheet.
  db $4A, $67, $4C, $63, $FF, $FF, $4E

; The stored transfer setup and tick entries share these planar asset bytes.
StoredSpellTransferSheet:
  includeAsset("../assets/images/background-tiles/4bpp-dcf860.png", "snes.tile.4bpp", layout: { tileOrder: "row-major" }, palette: "embedded", anchors: { transferEntry: $0C7, transferSetup: $1A4, transferTick: $20A, pairedChildParts: $3E2 }, symbols: {
    TenPartInitialTileIndexBiases: { region: "TenPartInitialTileIndexBiases", offset: $002F, size: 0 },
    TenPartInitialFrameCounters: { region: "TenPartInitialFrameCounters", offset: $0039, size: 0 },
    EvilGate_InitializeTransferLong: "transferEntry", SpriteEffects_SetUpStoredTransferLong: "transferSetup", SpriteEffects_TickStoredTransferLong: "transferTick", FireBouquetPairedChildPartDescriptors: "pairedChildParts" })
  ; The table starts at $DCFC42 inside the mixed sheet. Its last visible descriptor and four
  ; hidden-part sentinels occupy the ten bytes after the image export boundary.
  dw $992E, $FFFF, $FFFF, $FFFF, $FFFF

dataStructs SpellSetupVramReadbackTransfers
  ; Read back VRAM at word $7000.
  [0] = {
    vram_offset_units16 = $00,
    buffer_offset_units32 = $00,
    length_units32_and_readback = $82
  }
  ; Read back VRAM at word $7100.
  [1] = {
    vram_offset_units16 = $10,
    buffer_offset_units32 = $02,
    length_units32_and_readback = $82
  }
  ; Read back VRAM at word $7200.
  [2] = {
    vram_offset_units16 = $20,
    buffer_offset_units32 = $04,
    length_units32_and_readback = $86
  }
  ; Read back VRAM at word $7300.
  [3] = {
    vram_offset_units16 = $30,
    buffer_offset_units32 = $0A,
    length_units32_and_readback = $86
  }
  ; Read back VRAM at word $7440.
  [4] = {
    vram_offset_units16 = $44,
    buffer_offset_units32 = $10,
    length_units32_and_readback = $86
  }
  ; Read back VRAM at word $7540.
  [5] = {
    vram_offset_units16 = $54,
    buffer_offset_units32 = $16,
    length_units32_and_readback = $86
  }
endDataStructs

dataStructs SpellCleanupVramRestoreTransfers
  ; Restore VRAM at word $7000.
  [0] = {
    vram_offset_units16 = $00,
    buffer_offset_units32 = $00,
    length_units32_and_readback = $02
  }
  ; Restore VRAM at word $7100.
  [1] = {
    vram_offset_units16 = $10,
    buffer_offset_units32 = $02,
    length_units32_and_readback = $02
  }
  ; Restore VRAM at word $7200.
  [2] = {
    vram_offset_units16 = $20,
    buffer_offset_units32 = $04,
    length_units32_and_readback = $06
  }
  ; Restore VRAM at word $7300.
  [3] = {
    vram_offset_units16 = $30,
    buffer_offset_units32 = $0A,
    length_units32_and_readback = $06
  }
  ; Restore VRAM at word $7440.
  [4] = {
    vram_offset_units16 = $44,
    buffer_offset_units32 = $10,
    length_units32_and_readback = $06
  }
  ; Restore VRAM at word $7540.
  [5] = {
    vram_offset_units16 = $54,
    buffer_offset_units32 = $16,
    length_units32_and_readback = $06
  }
endDataStructs

; Resource IDs below 18 select these register-shadow access modes. Later IDs continue in the next sheet.
struct PpuShadowAccess $0
  .mode_or_offset: db ; 0 writes a byte, 1 writes a word, larger values select the mirror offset.
endstruct

dataStructs PpuRegisterShadowModeAndMirrorOffsets: PpuShadowAccess count 18 firstindex 0
  [0] = { mode_or_offset = $00 }
  [1] = { mode_or_offset = $00 }
  [2] = { mode_or_offset = $01 }
  [3] = { mode_or_offset = $00 }
  [4] = { mode_or_offset = $5C }
  [5] = { mode_or_offset = $00 }
  [6] = { mode_or_offset = $00 }
  [7] = { mode_or_offset = $00 }
  [8] = { mode_or_offset = $00 }
  [9] = { mode_or_offset = $00 }
  [10] = { mode_or_offset = $00 }
  [11] = { mode_or_offset = $00 }
  [12] = { mode_or_offset = $00 }
  [13] = { mode_or_offset = $40 }
  [14] = { mode_or_offset = $42 }
  [15] = { mode_or_offset = $44 }
  [16] = { mode_or_offset = $46 }
  [17] = { mode_or_offset = $48 }
endDataStructs

; The first 34 bytes complete the register-shadow map. The 86-byte slice at $DCFF2A
; exactly copies boot auxiliary LZ bytes; its original reader or purpose is still open.
; Lucent Beam has sixteen six-word timed groups at $DCFD5A-$DCFE19. Four unreachable
; groups under the local direction writers are all $FFFF. The last 26 table bytes also
; belong to room frame $3F at $DCFE00. Configuration $3B schedules and reads all four
; 128-byte frame windows through $DCFFFF. Runtime headers, sprite-part tables, room
; frames, register descriptors and blank-row tiles share these bytes. The wave JSON
; supplies the 130 bytes at $DCFEA8 within room frame $3F.
  includeAsset("../assets/images/background-tiles/4bpp-dcfca0.png", "snes.tile.4bpp", layout: { tileOrder: "row-major" }, palette: "embedded", startByte: $0, byteLength: $208, anchors: { registerMapTail: $000, queueDescriptors: $022, lucentHeader: $0AA, lucentParts: $0BA, roomFrame3F: $160, evilHeader: $1D2, evilParts: $1E2 }, symbols: { PpuRegisterShadowModeAndMirrorOffsetsTail: "registerMapTail", ActorResources_DefaultRegisterDescriptors: "queueDescriptors", LucentBeamRuntimeResourceHeader: "lucentHeader", LucentBeamTimedSegmentPartDescriptors: "lucentParts", RoomAnimatedBackgroundFrame3F: "roomFrame3F", EvilGateAlternateRuntimeResourceHeader: "evilHeader", EvilGateAlternatePartDescriptors: "evilParts" })
  ; 65 Q8 factors shared by sprite angle projection and room animation frame $3F.
  includeAsset("../assets/waves/sprite-effects-quarter.json", "som.wave", table: "sprite", anchors: { quarterWave: 0 }, symbols: { SpriteEffects_QuarterWaveFactors: "quarterWave" })

  ; Exact 86-byte stored copy of $DCF72A-$DCF77F inside the boot auxiliary LZ stream. The original
  ; reason for the copy and any independent reader remain unresolved.
  includeAsset("../assets/images/background-tiles/4bpp-dcfca0.png", "snes.tile.4bpp", layout: { tileOrder: "row-major" }, palette: "embedded", startByte: $28A, byteLength: $D6, anchors: { bootLzSliceCopy: $00, blankRows: $56 }, symbols: { StoredBootAuxiliaryLzSliceCopyAtDCFF2A: "bootLzSliceCopy", AlternateDialogueBlankRowTileTemplate: "blankRows" })
