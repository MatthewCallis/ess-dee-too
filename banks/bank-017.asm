; Generated bank 017.

org $D70000

SergoFrameTileStrip:
  includeAsset("../assets/images/npc/sergo-frames.png", "som.sprite.frames", layout: "../assets/images/npc/sergo-frames.layout.json", segment: "entity-a8-tiles", palettes: "../assets/palettes/rom-palettes.json")

SilentHelmetedResidentFrameTiles:
  includeAsset("../assets/images/npc/silent-helmeted-resident-frames.png", "som.sprite.frames", layout: "../assets/images/npc/silent-helmeted-resident-frames.layout.json", palettes: "../assets/palettes/rom-palettes.json", segment: "entity-a9-capture-d70bc0")

; Mandala Monk and Pecard share all 130 positions. The two blank positions in the restored tail remain in native order.
; Blank atlas slots $3F, $81.
MandalaMonkFrameTiles:
  includeAsset("../assets/images/npc/mandala-monk-frames.png", "som.sprite.frames", layout: "../assets/images/npc/mandala-monk-frames.layout.json", palettes: "../assets/palettes/rom-palettes.json", symbols: {
    MandalaMonkSharedBodyTilesFrom3F: { region: "MandalaMonkSharedBodyTilesFrom3F", offset: $07E0, size: $800 },
    MandalaMonkSharedBodyTilesFrom7F: { region: "MandalaMonkSharedBodyTilesFrom7F", offset: $0FE0, size: $60 }
  })

DyluckFrameTileStrip:
  includeAsset("../assets/images/npc/dyluck-frames.png", "som.sprite.frames", layout: "../assets/images/npc/dyluck-frames.layout.json", palettes: "../assets/palettes/rom-palettes.json")

; The independently identified tile at $D734E0 remains source-only in the same atlas.
ReindeerFrameTilesPart1:
  includeAsset("../assets/images/npc/reindeer-frames.png", "som.sprite.frames", layout: "../assets/images/npc/reindeer-frames.layout.json", palettes: "../assets/palettes/rom-palettes.json", symbols: {
    ReindeerSourceOnlyNativeTile: { region: "ReindeerSourceOnlyNativeTile", offset: $06E0, size: $20 },
    ReindeerFrameTilesPart2: { region: "ReindeerFrameReferencedTilesAtD73500", offset: $0700, size: $180 }
  })

SantaFrameTileStrip:
  includeAsset("../assets/images/npc/santa-frames.png", "som.sprite.frames", layout: "../assets/images/npc/santa-frames.layout.json", palettes: "../assets/palettes/rom-palettes.json", segment: "entity-ae-static-tiles")

EmperorVandoleFrameTileStrip:
  includeAsset("../assets/images/npc/emperor-vandole-frames.png", "som.sprite.frames", layout: "../assets/images/npc/emperor-vandole-frames.layout.json", palettes: "../assets/palettes/rom-palettes.json")

GeshtarFrameTileStrip:
  includeAsset("../assets/images/npc/geshtar-frames.png", "som.sprite.frames", layout: "../assets/images/npc/geshtar-frames.layout.json", segment: "entity-b1-tiles", palettes: "../assets/palettes/rom-palettes.json")

FanhaFrameTileStrip:
  includeAsset("../assets/images/npc/fanha-frames.png", "som.sprite.frames", layout: "../assets/images/npc/fanha-frames.layout.json", palettes: "../assets/palettes/rom-palettes.json")

; Tile $49 at $D772E0 stays in the original allocation. Its frame selector is open.
WhiteCloakedFigureBodyTilesFrom00:
  includeAsset("../assets/images/npc/white-cloaked-figure-body-tiles.png", "snes.tile.4bpp", symbols: {
    WhiteCloakedFigureBodyTile48: { region: "WhiteCloakedFigureBodyTile48", offset: $0900, size: $20 },
    WhiteCloakedFigureStoredBodyTile: { region: "WhiteCloakedFigureStoredBodyTile", offset: $0920, size: $20 },
    WhiteCloakedFigureBodyTilesFrom4A: { region: "WhiteCloakedFigureBodyTilesFrom4A", offset: $0940, size: $180 }
  })

MeriaFrameTileStrip:
  includeAsset("../assets/images/npc/meria-frames.png", "som.sprite.frames", layout: "../assets/images/npc/meria-frames.layout.json", segment: "entity-b8-tiles", palettes: "../assets/palettes/rom-palettes.json")

  includeAsset("../assets/images/npc/elliott-frames.png", "som.sprite.frames", layout: "../assets/images/npc/elliott-frames.layout.json", palettes: "../assets/palettes/rom-palettes.json", symbols: { ElliottBodyGraphicsBase: { region: "ElliottBodyGraphicsBase", offset: 0, size: 0 } })

; Ten zero positions and the final nonzero tile follow the frame-backed data. Their live selection is open.
; Blank atlas slots $2F-$38.
TimothyFrameTileStrip:
  includeAsset("../assets/images/npc/timothy-frames.png", "som.sprite.frames", layout: "../assets/images/npc/timothy-frames.layout.json", palettes: "../assets/palettes/rom-palettes.json", symbols: {
    TimothyBodyStoredZeroTilePositions: { region: "TimothyBodyStoredZeroTilePositions", offset: $05E0, size: $20 },
    TimothyAtlasTrailingBodyTile: { region: "TimothyAtlasTrailingBodyTile", offset: $0720, size: $20 }
  })

RebelSewerGuardFrameTileStrip:
  includeAsset("../assets/images/npc/rebel-sewer-guard-frames.png", "som.sprite.frames", layout: "../assets/images/npc/rebel-sewer-guard-frames.layout.json", palettes: "../assets/palettes/rom-palettes.json")

; Both zeros use the original descriptor indices. The identified tile at $D79C60 retains its source-only entry.
; Blank atlas slots $0F, $37.
ResistanceGirlFrameTilesPart1:
  includeAsset("../assets/images/npc/resistance-girl-frames.png", "som.sprite.frames", layout: "../assets/images/npc/resistance-girl-frames.layout.json", palettes: "../assets/palettes/rom-palettes.json", symbols: {
    ResistanceGirlBlankTilesPart1: { region: "ResistanceGirlStoredZeroTilePositionsD79A60", offset: $01E0, size: $20 },
    ResistanceGirlFrameTilesPart2: { region: "ResistanceGirlFrameTileSegmentAtD79A80", offset: $0200, size: $1E0 },
    ResistanceGirlSourceOnlyNativeTile: { region: "ResistanceGirlSourceOnlyNativeTile", offset: $03E0, size: $20 },
    ResistanceGirlFrameTilesPart3: { region: "ResistanceGirlFrameTileSegmentAtD79C80", offset: $0400, size: $2E0 },
    ResistanceGirlBlankTilesPart2: { region: "ResistanceGirlStoredZeroTilePositionsD79F60", offset: $06E0, size: $20 }
  })

  includeAsset("../assets/images/npc/potos-man-frames.png", "som.sprite.frames", layout: "../assets/images/npc/potos-man-frames.layout.json", palettes: "../assets/palettes/rom-palettes.json", segment: "potos-man-tiles", symbols: { PotosManBodyGraphicsBase: { region: "PotosManBodyGraphicsBase", offset: 0, size: 0 } })

PotosWomanHatFrameTileStrip:
  includeAsset("../assets/images/npc/potos-woman-hat-frames.png", "som.sprite.frames", layout: "../assets/images/npc/potos-woman-hat-frames.layout.json", palettes: "../assets/palettes/rom-palettes.json", segment: "potos-woman-hat-tiles")

; The trailing blank belongs to the allocation shared by the six appearance descriptors.
; Blank atlas slots $57.
PotosWomanPonytailFrameTileStrip:
  includeAsset("../assets/images/npc/potos-woman-ponytail-frames.png", "som.sprite.frames", layout: "../assets/images/npc/potos-woman-ponytail-frames.layout.json", palettes: "../assets/palettes/rom-palettes.json", symbols: {
    SharedPotosWomanBlankTiles: { region: "SharedPotosWomanStoredZeroTilePositionsD7BC20", offset: $0AE0, size: $20 }
  })

PandoraBoyFrameTileStrip:
  includeAsset("../assets/images/npc/pandora-boy-frames.png", "som.sprite.frames", layout: "../assets/images/npc/pandora-boy-frames.layout.json", segment: "pandora-boy-tiles", palettes: "../assets/palettes/rom-palettes.json")

  includeAsset("../assets/images/npc/potos-young-girl-frames.png", "som.sprite.frames", layout: "../assets/images/npc/potos-young-girl-frames.layout.json", palettes: "../assets/palettes/rom-palettes.json", segment: "potos-young-girl-tiles", symbols: { PotosYoungGirlBodyGraphicsBase: { region: "PotosYoungGirlBodyGraphicsBase", offset: 0, size: 0 } })

PotosElderFrameTileStrip:
  includeAsset("../assets/images/npc/potos-elder-frames.png", "som.sprite.frames", layout: "../assets/images/npc/potos-elder-frames.layout.json", palettes: "../assets/palettes/rom-palettes.json")

; The descriptor bounds the trailing blank before Mara's allocation.
; Blank atlas slots $37.
PotosOldWomanFrameTileStrip:
  includeAsset("../assets/images/npc/potos-old-woman-frames.png", "som.sprite.frames", layout: "../assets/images/npc/potos-old-woman-frames.layout.json", palettes: "../assets/palettes/rom-palettes.json", symbols: {
    PotosOldWomanBlankTiles: { region: "PotosOldWomanStoredZeroTilePositionsD7D6A0", offset: $06E0, size: $20 }
  })

; The identified tile at $D7D840 stays source-only. The final blank is inside Mara's allocation.
; Blank atlas slots $4F.
MaraFrameTilesPart1:
  includeAsset("../assets/images/npc/mara-frames.png", "som.sprite.frames", layout: "../assets/images/npc/mara-frames.layout.json", palettes: "../assets/palettes/rom-palettes.json", symbols: {
    MaraSourceOnlyNativeTile: { region: "MaraSourceOnlyNativeTile", offset: $0180, size: $20 },
    MaraFrameTilesPart2: { region: "MaraFrameTileSegmentAtD7D860", offset: $01A0, size: $840 },
    MaraBlankTiles: { region: "MaraStoredZeroTilePositionsD7E0A0", offset: $09E0, size: $20 }
  })

; The descriptor bounds the trailing blank before Flammie's allocation.
; Blank atlas slots $0D.
EntityD8FrameTiles:
  includeAsset("../assets/images/objects/entity-d8-frames.png", "som.sprite.frames", layout: "../assets/images/objects/entity-d8-frames.layout.json", palettes: "../assets/palettes/rom-palettes.json", symbols: {
    EntityD8BlankTiles: { region: "EntityD8StoredZeroTilePositionsD7E260", offset: $01A0, size: $20 }
  })

; The head and body descriptors share the 24-slot sheet and use different palettes. Slots $14 and $15 copy $12 and $13 at distinct stored positions.
FlammieHeadBodyTiles:
  includeAsset("../assets/images/objects/flammie-head-and-body-tiles.png", "snes.tile.4bpp", symbols: {
    FlammieBodyTilesFrom0C: { region: "FlammieBodyTilesFrom0C", offset: $0180, size: $100 },
    FlammieStoredBodyTileCopy0: { region: "FlammieStoredBodyTileCopy0", offset: $0280, size: $20 },
    FlammieStoredBodyTileCopy1: { region: "FlammieStoredBodyTileCopy1", offset: $02A0, size: $20 },
    FlammieBodyTilesFrom16: { region: "FlammieBodyTilesFrom16", offset: $02C0, size: $40 }
  })

; The arms-in and arms-out poses keep their six original tile positions. The trailing blank ends at Castle Soldier's allocation.
; Blank atlas slots $15.
CannonOperatorArmsInTiles:
  includeAsset("../assets/images/npc/cannon-operator-frames.png", "som.sprite.frames", layout: "../assets/images/npc/cannon-operator-frames.layout.json", palettes: "../assets/palettes/rom-palettes.json", symbols: {
    CannonOperatorArmsOutTiles: { region: "CannonOperatorArmsOutTiles", offset: $00C0, size: $C0 },
    CannonOperatorFrameTilesPart1: { region: "CannonOperatorFrameReferencedTilesAtD7E700", offset: $0180, size: $A0 },
    CannonOperatorFrameTilesPart2: { region: "CannonOperatorFrameReferencedTilesAtD7E7A0", offset: $0220, size: $80 },
    CannonOperatorBlankTiles: { region: "CannonOperatorStoredZeroTilePositionsD7E820", offset: $02A0, size: $20 }
  })

; Both palette variants share the allocation. The identified tiles at $D7E980 stay source-only. The two trailing zeros end at Thanatos's base.
; Blank atlas slots $60-$61.
CastleSoldierFrameTileStripPart1:
  includeAsset("../assets/images/npc/castle-soldier-frames.png", "som.sprite.frames", layout: "../assets/images/npc/castle-soldier-frames.layout.json", palettes: "../assets/palettes/rom-palettes.json", symbols: {
    CastleSoldierSourceOnlyNativeTiles: { region: "CastleSoldierSourceOnlyNativeTiles", offset: $0140, size: $40 },
    CastleSoldierFrameTiles: { region: "CastleSoldierFrameReferencedTilesAtD7E9C0", offset: $0180, size: $A20 },
    CastleSoldierStoredBodyTile: { region: "CastleSoldierStoredBodyTile", offset: $0BA0, size: $20 },
    CastleSoldierFrameTileStripPart5: { region: "CastleSoldierFrameTileStripPart5", offset: $0BC0, size: $40 },
    CastleSoldierBlankTiles: { region: "CastleSoldierStoredZeroTilePositionsD7F440", offset: $0C00, size: $20 }
  })

; The leading blank follows Castle Soldier's zeros. The stored transparent and index-15 tiles precede the final shared Potos NPC tile.
; Blank atlas slots $00, $59.
ThanatosBodyTileAtlas:
  includeAsset("../assets/images/npc/thanatos-frames.png", "som.sprite.frames", layout: "../assets/images/npc/thanatos-frames.layout.json", palettes: "../assets/palettes/rom-palettes.json", symbols: {
    ThanatosBlankTiles: { region: "ThanatosStoredZeroTilePositionsD7F480", offset: $0000, size: $20 },
    ThanatosFrameTileStrip: { region: "ThanatosFrameTileStrip", offset: $0020, size: $B00 },
    ThanatosBankEndTransparentTile: { region: "ThanatosBankEndTransparentTile", offset: $0B20, size: $20 },
    ThanatosBankEndSolidIndex15Tile: { region: "ThanatosBankEndSolidIndex15Tile", offset: $0B40, size: $20 }
  })

; Potos NPC frame $D26FE6 and other body selectors reference this shared bank-end slot. The Thanatos descriptor extends through the slot. TilesD7FFE0PotosNpc remains an address view.
; Blank atlas slots $00.
PotosNpcSharedTransparentTile:
  includeAsset("../assets/images/npc/potos-npc-blank-d7ffe0.png", "snes.tile.4bpp")
