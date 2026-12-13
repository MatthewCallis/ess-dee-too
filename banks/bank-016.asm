; Generated bank 016.

org $D60000

SpriteFrameTileStrip:
  includeAsset("../assets/images/npc/party-shared-frames.png", "som.sprite.frames", layout: "../assets/images/npc/party-shared-frames.layout.json", palettes: "../assets/palettes/rom-palettes.json", segment: "sprite-tiles")

GnomeFrameTileStrip:
  includeAsset("../assets/images/npc/gnome-frames.png", "som.sprite.frames", layout: "../assets/images/npc/gnome-frames.layout.json", palettes: "../assets/palettes/rom-palettes.json", segment: "gnome-tiles")

UndineFrameTileStrip:
  includeAsset("../assets/images/npc/undine-frames.png", "som.sprite.frames", layout: "../assets/images/npc/undine-frames.layout.json", palettes: "../assets/palettes/rom-palettes.json")

; Salamando's ice tile strip retains its stored trailing pattern.
; The same complete tile pattern is stored after the Luna atlas.
SalamandoFrameTiles:
  includeAsset("../assets/images/objects/salamando-frames.png", "som.sprite.frames", layout: "../assets/images/objects/salamando-frames.layout.json", palettes: "../assets/palettes/rom-palettes.json", symbols: {
    SalamandoIceAtlasTrailingTilePattern: { region: "SalamandoIceAtlasTrailingTilePattern", offset: $0360, size: $20 }
  })

SylphidFrameTileStrip:
  includeAsset("../assets/images/npc/sylphid-frames.png", "som.sprite.frames", layout: "../assets/images/npc/sylphid-frames.layout.json", segment: "sylphid-tiles", palettes: "../assets/palettes/rom-palettes.json")

LuminaBodyTiles:
  includeAsset("../assets/images/npc/lumina-body-tiles.png", "snes.tile.4bpp")

ShadeBodyTiles:
  includeAsset("../assets/images/npc/shade-body-tiles.png", "snes.tile.4bpp")

; Luna retains the independently stored copy of Salamando's trailing tile pattern.
LunaBodyTiles:
  includeAsset("../assets/images/npc/luna-body-tiles.png", "snes.tile.4bpp", startByte: $0000, byteLength: $0180, symbols: {
    LunaAtlasTrailingTilePatternCopy: { region: "LunaAtlasTrailingTilePatternCopy", offset: $0160, size: $20 }
  })

DryadBodyTiles:
  includeAsset("../assets/images/npc/dryad-body-tiles.png", "snes.tile.4bpp")

NekoFrameTileStrip:
  includeAsset("../assets/images/npc/neko-frames.png", "som.sprite.frames", layout: "../assets/images/npc/neko-frames.layout.json", palettes: "../assets/palettes/rom-palettes.json")

DwarfWattsFrameTileStrip:
  ; Shared Dwarf and Watts frame tiles $D69E00-$D6A97F.
  ; Watts frame 6 slots 49/50 and frame 7 slots 53/54 hold the upper halves of their second blocks.
  ; Slot 91 at $D6A960 is an all-zero 4bpp tile. Each pixel has palette index zero.
  ; Dwarf palette $C8220C; Watts uses the same pixels with runtime palette $C82248.
  includeAsset("../assets/images/npc/dwarf-watts-shared-frames.png", "som.sprite.frames", layout: "../assets/images/npc/dwarf-watts-shared-frames.layout.json", palettes: "../assets/palettes/rom-palettes.json", segment: "dwarf-watts-shared-tiles")

DwarfElderFrameTileStrip:
  includeAsset("../assets/images/npc/dwarf-elder-frames.png", "som.sprite.frames", layout: "../assets/images/npc/dwarf-elder-frames.layout.json", segment: "dwarf-elder-tiles", palettes: "../assets/palettes/rom-palettes.json")

GrandpaFrameTileStrip:
  includeAsset("../assets/images/npc/grandpa-frames.png", "som.sprite.frames", layout: "../assets/images/npc/grandpa-frames.layout.json", segment: "grandpa-tiles", palettes: "../assets/palettes/rom-palettes.json")

WalrusResidentFrameTiles:
  includeAsset("../assets/images/npc/walrus-resident-frames.png", "som.sprite.frames", layout: "../assets/images/npc/walrus-resident-frames.layout.json", palettes: "../assets/palettes/rom-palettes.json", segment: "entity-9f-ice-1")

  includeAsset("../assets/images/npc/jema-frames.png", "som.sprite.frames", layout: "../assets/images/npc/jema-frames.layout.json", palettes: "../assets/palettes/rom-palettes.json", symbols: { JemaBodyGraphicsBase: { region: "JemaBodyGraphicsBase", offset: 0, size: 0 },
    JemaFrameTilesPart1: { region: "JemaFrameReferencedTilesAtD6C180", offset: $04C0, size: $40 },
    JemaFrameTilesPart2: { region: "JemaFrameReferencedTilesAtD6C1C0", offset: $0500, size: $560 },
    JemaFrameTilesPart3: { region: "JemaFrameReferencedTilesAtD6C720", offset: $0A60, size: $180 }
  })

LukaFrameTileStrip:
  includeAsset("../assets/images/npc/luka-frames.png", "som.sprite.frames", layout: "../assets/images/npc/luka-frames.layout.json", segment: "luka-tiles", palettes: "../assets/palettes/rom-palettes.json")

JochTrialOldManBodyTiles:
  includeAsset("../assets/images/npc/joch-trial-old-man-body-tiles.png", "snes.tile.4bpp")

JehkFrameTileStrip:
  includeAsset("../assets/images/npc/jehk-frames.png", "som.sprite.frames", layout: "../assets/images/npc/jehk-frames.layout.json", palettes: "../assets/palettes/rom-palettes.json")

ScorpionLeaderFrameTileStrip:
  includeAsset("../assets/images/npc/scorpion-leader-frames.png", "som.sprite.frames", layout: "../assets/images/npc/scorpion-leader-frames.layout.json", segment: "scorpion-leader-tiles", palettes: "../assets/palettes/rom-palettes.json")

ScorpionSoldierFrameTileStrip:
  includeAsset("../assets/images/npc/scorpion-soldier-frames.png", "som.sprite.frames", layout: "../assets/images/npc/scorpion-soldier-frames.layout.json", segment: "scorpion-soldier-tiles", palettes: "../assets/palettes/rom-palettes.json")

; One contiguous native sheet contains both posed tiles and the source-only Phanna tile.
PhannaModelNativeTileSheet:
  includeAsset("../assets/images/npc/phanna-model-frames.png", "som.sprite.frames", layout: "../assets/images/npc/phanna-model-frames.layout.json", palettes: "../assets/palettes/rom-palettes.json", segments: ["entity-a6-capture-d6eb00","identified-d6eb80","entity-a6-capture-d6eba0","neighbor-d6edc0","entity-a6-capture-d6eec0","neighbor-d6efe0","neighbor-d6f000","entity-a6-capture-d6f060","neighbor-d6f0a0","entity-a6-capture-d6f140","neighbor-d6f220","neighbor-d6f280"])

KrissieModelFrameTiles:
  includeAsset("../assets/images/npc/krissie-model-frames.png", "som.sprite.frames", layout: "../assets/images/npc/krissie-model-frames.layout.json", palettes: "../assets/palettes/rom-palettes.json", segment: "entity-a7-capture-d6f300")

; The Potos Merchant allocation ends with a transparent slot and an index-$F slot. The shared bank-end NPC tile is independent.
  includeAsset("../assets/images/npc/potos-merchant-frames.png", "som.sprite.frames", layout: "../assets/images/npc/potos-merchant-frames.layout.json", palettes: "../assets/palettes/rom-palettes.json", symbols: { PotosMerchantBodyGraphicsBase: { region: "PotosMerchantBodyGraphicsBase", offset: 0, size: 0 },
    PotosMerchantBankEndTransparentTile: { region: "PotosMerchantBankEndTransparentTile", offset: $05A0, size: $20 },
    PotosMerchantBankEndSolidIndex15Tile: { region: "PotosMerchantBankEndSolidIndex15Tile", offset: $05C0, size: $20 }
  })

; The final shared Potos NPC slot stays clear of the Potos Merchant sheet. Jema also selects it in frame $D2525E.
; Jema model graphics selected by native frame $D2525E.
PotosNpcSharedBlankTile:
  includeAsset("../assets/images/npc/potos-npc-blank-d6ffe0.png", "snes.tile.4bpp")
