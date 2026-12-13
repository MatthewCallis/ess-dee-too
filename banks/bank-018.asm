; Generated bank 018.

org $D80000

NemesisOwlFrameTileStrip:
  includeAsset("../assets/images/enemy/nemesis-owl-frames.png", "som.sprite.frames", layout: "../assets/images/enemy/nemesis-owl-frames.layout.json", segment: "nemesis-owl-tiles", palettes: "../assets/palettes/rom-palettes.json")

LullabudFrameTileStrip:
  includeAsset("../assets/images/enemy/lullabud-frames.png", "som.sprite.frames", layout: "../assets/images/enemy/lullabud-frames.layout.json", palettes: "../assets/palettes/rom-palettes.json")

WeepyEyeFrameTileStrip:
  includeAsset("../assets/images/enemy/weepy-eye-frames.png", "som.sprite.frames", layout: "../assets/images/enemy/weepy-eye-frames.layout.json", palettes: "../assets/palettes/rom-palettes.json")

BasiliskFrameTileStrip:
  includeAsset("../assets/images/enemy/basilisk-frames.png", "som.sprite.frames", layout: "../assets/images/enemy/basilisk-frames.layout.json", palettes: "../assets/palettes/rom-palettes.json", segment: "basilisk-tiles")

BlatFrameTileStrip:
  includeAsset("../assets/images/enemy/blat-frames.png", "som.sprite.frames", layout: "../assets/images/enemy/blat-frames.layout.json", palettes: "../assets/palettes/rom-palettes.json")

BuzzBeeFrameTileStrip:
  includeAsset("../assets/images/enemy/buzz-bee-frames.png", "som.sprite.frames", layout: "../assets/images/enemy/buzz-bee-frames.layout.json", palettes: "../assets/palettes/rom-palettes.json")

; Eggatrice's final blank precedes the independent routine fragment at $D82DC0.
EggatriceFrameTiles:
  includeAsset("../assets/images/enemy/eggatrice-frames.png", "som.sprite.frames", layout: "../assets/images/enemy/eggatrice-frames.layout.json", palettes: "../assets/palettes/rom-palettes.json", symbols: {
    EggatriceBlankTile: { region: "EggatriceStoredZeroTilePositionD82DA0", offset: $0860, size: $20 }
  })

; The last 64 bytes of the Eggatrice allocation duplicate $C2C04A-$C2C089.
; The caller restores the 8-bit accumulator before returning to its caller.
struct StoredActorReturnSequence $0
  .sep_opcode: db
  .status_mask: db
  .rts_opcode: db
endstruct

dataStruct StoredActorPacketCallerReturn: StoredActorReturnSequence, {
  sep_opcode = $E2, status_mask = $20, rts_opcode = $60
}

; These instruction groups mirror the packet writes in the bank $C2 builder, in execution order.
struct StoredActorPacketBuildSequence $0
  .set_word_width: db[2]
  .compose_attributes: db[16]
  .copy_actor_word: db[6]
  .compute_height: db[13]
  .adjust_vertical_position: db[15]
  .copy_height_low_byte: db[8]
endstruct

dataStruct StoredActorPacketBuildPrefix: StoredActorPacketBuildSequence, {
  set_word_width = [$C2, $20],
  compose_attributes = [$BD, $92, $E0, $29, $00, $30, $1D, $86, $E0, $18, $69, $20, $00, $99, $0E, $D0],
  copy_actor_word = [$BD, $02, $E0, $99, $02, $D0],
  compute_height = [$BD, $74, $E0, $29, $7F, $00, $18, $7D, $45, $E0, $99, $06, $D0],
  adjust_vertical_position = [$49, $FF, $FF, $38, $7D, $04, $E0, $10, $03, $18, $65, $C2, $99, $04, $D0],
  copy_height_low_byte = [$E2, $20, $B9, $06, $D0, $99, $0B, $D0]
}

; Only the opcode of the next LDA $D000,Y fits before the Mad Mallard tiles.
struct StoredClippedInstruction $0
  .opcode: db
endstruct

dataStruct StoredActorPacketClippedLoadOpcode: StoredClippedInstruction, { opcode = $B9 }

MadMallardFrameTilesPart1:
  includeAsset("../assets/images/enemy/mad-mallard-frames.png", "som.sprite.frames", layout: "../assets/images/enemy/mad-mallard-frames.layout.json", palettes: "../assets/palettes/rom-palettes.json", segments: ["mad-mallard-ice-1","neighbor-d83620","mad-mallard-ice-2","neighbor-d83720"])

MadMallardDetailFrameTiles:
  includeAsset("../assets/images/enemy/mad-mallard-detail-frames.png", "som.sprite.frames", layout: "../assets/images/enemy/mad-mallard-detail-frames.layout.json", palettes: "../assets/palettes/rom-palettes.json", segment: "entity-25-capture-1")

; Mad Mallard variants share the trailing zero slot. The detail frame at $D83760 keeps its own span.
MadMallardFrameTilesPart2:
  includeAsset("../assets/images/enemy/mad-mallard-frames.png", "som.sprite.frames", layout: "../assets/images/enemy/mad-mallard-frames.layout.json", palettes: "../assets/palettes/rom-palettes.json", segments: ["mad-mallard-ice-3","stored-d83a20"], symbols: {
    SharedMadMallardBlankTiles: { region: "SharedMadMallardStoredZeroTilePositionsD83A20", offset: $0200, size: $20 }
  })

SteamedCrabFrameTileStrip:
  includeAsset("../assets/images/enemy/steamed-crab-frames.png", "som.sprite.frames", layout: "../assets/images/enemy/steamed-crab-frames.layout.json", segment: "steamed-crab-tiles", palettes: "../assets/palettes/rom-palettes.json")

FierceHeadFrameTileStrip:
  includeAsset("../assets/images/enemy/fierce-head-frames.png", "som.sprite.frames", layout: "../assets/images/enemy/fierce-head-frames.layout.json", palettes: "../assets/palettes/rom-palettes.json")

TomatoManFrameTileStrip:
  includeAsset("../assets/images/enemy/tomato-man-frames.png", "som.sprite.frames", layout: "../assets/images/enemy/tomato-man-frames.layout.json", segment: "tomato-man-tiles", palettes: "../assets/palettes/rom-palettes.json")

EvilSwordFrameTileStrip:
  includeAsset("../assets/images/enemy/evil-sword-frames.png", "som.sprite.frames", layout: "../assets/images/enemy/evil-sword-frames.layout.json", segment: "evil-sword-tiles", palettes: "../assets/palettes/rom-palettes.json")

EyeSpyFrameTileStrip:
  includeAsset("../assets/images/enemy/eye-spy-frames.png", "som.sprite.frames", layout: "../assets/images/enemy/eye-spy-frames.layout.json", palettes: "../assets/palettes/rom-palettes.json")

KimonoWizardFrameTileStrip:
  includeAsset("../assets/images/enemy/kimono-wizard-frames.png", "som.sprite.frames", layout: "../assets/images/enemy/kimono-wizard-frames.layout.json", palettes: "../assets/palettes/rom-palettes.json", segment: "kimono-wizard-tiles")

; Chest variants share this atlas. The $EB body tile and final shared blank stay at their native indices before the Mana Beast allocation.
  includeAsset("../assets/images/objects/chest-frames.png", "som.sprite.frames", layout: "../assets/images/objects/chest-frames.layout.json", palettes: "../assets/palettes/rom-palettes.json", symbols: { ChestBodyGraphicsBase: { region: "ChestBodyGraphicsBase", offset: 0, size: 0 },
    ChestEbBodyGraphicsTilePart1: { region: "ChestEbBodyGraphicsTileD874C0", offset: $0F80, size: $20 },
    ChestFrameTiles: { region: "ChestFrameReferencedTilesAtD874E0", offset: $0FA0, size: $120 },
    SharedChestBlankTiles: { region: "SharedChestStoredZeroTilePositionsD87600", offset: $10C0, size: $20 }
  })

ManaBeastGraphicsAllocationZeroPrefix:
  fillWith($00, $01A0)

ManaBeastBossGraphicsLzStream:
  includeAsset("../assets/images/enemy/boss-d877e0-tiles.png", "som.boss.graphics", storage: "lz-rle", byteLength: 1346, native: "../assets/native/boss-d877e0.bin")

ManaBeastGraphicsAllocationZeroAfterStream:
  fillWith($00, $001E)

ManaBeastGraphicsAllocationZeroSuffix:
  fillWith($00, $02A0)

SharedEnemyBlankTileAtManaBeastAllocationEnd:
  includeAsset("../assets/images/enemy/shared-blank-tile-d87fe0.png", "snes.tile.4bpp")

IffishFrameTileStrip:
  includeAsset("../assets/images/enemy/iffish-frames.png", "som.sprite.frames", layout: "../assets/images/enemy/iffish-frames.layout.json", palettes: "../assets/palettes/rom-palettes.json", segment: "iffish-tiles")

SpecterFrameTileStrip:
  includeAsset("../assets/images/enemy/specter-frames.png", "som.sprite.frames", layout: "../assets/images/enemy/specter-frames.layout.json", palettes: "../assets/palettes/rom-palettes.json")

; Chest actor $EA reads these two consecutive body tiles inside the surrounding Specter span.
ChestEaBodyGraphicsTilePart1:
  includeAsset("../assets/images/objects/chest-ea-body-tiles-d89380.png", "snes.tile.4bpp", symbols: {
    ChestEaBodyGraphicsTilePart2: { region: "ChestEaBodyGraphicsTileD893A0", offset: $0020, size: $20 }
  })

; The Blue Drop variants retain the final blank within their shared allocation.
BlueDropFrameTiles:
  includeAsset("../assets/images/enemy/blue-drop-frames.png", "som.sprite.frames", layout: "../assets/images/enemy/blue-drop-frames.layout.json", palettes: "../assets/palettes/rom-palettes.json", symbols: {
    SharedBlueDropBlankTiles: { region: "SharedBlueDropStoredZeroTilePositionsD89BA0", offset: $07E0, size: $20 }
  })

; The first Kid Goblin atlas run ends before the $EB Chest upload at $D8A4A0.
KidGoblinFrameTilesPart1:
  includeAsset("../assets/images/enemy/kid-goblin-frames.png", "som.sprite.frames", layout: "../assets/images/enemy/kid-goblin-frames.layout.json", palettes: "../assets/palettes/rom-palettes.json", segments: ["neighbor-d89bc0","kid-goblin-tiles-1","neighbor-d89c00","kid-goblin-tiles-2","neighbor-d89ca0","neighbor-d89da0","neighbor-d89ec0","neighbor-d89f80","neighbor-d8a000","neighbor-d8a060","neighbor-d8a140","neighbor-d8a260","neighbor-d8a300","kid-goblin-tiles-3"], symbols: {
    KidGoblinFrameTileStripPart1: { region: "KidGoblinFrameTileStripPart1", offset: $0020, size: $20 },
    KidGoblinFrameTilesPart2: { region: "KidGoblinFrameReferencedTilesAtD89C00", offset: $0040, size: $20 },
    KidGoblinFrameTileStripPart2: { region: "KidGoblinFrameTileStripPart2", offset: $0060, size: $80 },
    KidGoblinFrameTilesPart3: { region: "KidGoblinFrameReferencedTilesAtD89CA0", offset: $00E0, size: $100 },
    KidGoblinFrameTilesPart4: { region: "KidGoblinFrameReferencedTilesAtD89DA0", offset: $01E0, size: $120 },
    KidGoblinFrameTilesPart5: { region: "KidGoblinFrameReferencedTilesAtD89EC0", offset: $0300, size: $C0 },
    KidGoblinFrameTilesPart6: { region: "KidGoblinFrameReferencedTilesAtD89F80", offset: $03C0, size: $80 },
    KidGoblinFrameTilesPart7: { region: "KidGoblinFrameReferencedTilesAtD8A000", offset: $0440, size: $60 },
    KidGoblinFrameTilesPart8: { region: "KidGoblinFrameReferencedTilesAtD8A060", offset: $04A0, size: $E0 },
    KidGoblinFrameTilesPart9: { region: "KidGoblinFrameReferencedTilesAtD8A140", offset: $0580, size: $120 },
    KidGoblinFrameTilesPart10: { region: "KidGoblinFrameReferencedTilesAtD8A260", offset: $06A0, size: $A0 },
    KidGoblinFrameTilesPart11: { region: "KidGoblinFrameReferencedTilesAtD8A300", offset: $0740, size: $140 },
    KidGoblinFrameTileStripPart3: { region: "KidGoblinFrameTileStripPart3", offset: $0880, size: $60 }
  })

; Chest actor $EB selects this tile between the two Kid Goblin atlas runs.
ChestEbBodyGraphicsTilePart2:
  includeAsset("../assets/images/objects/chest-eb-body-tile-d8a4a0.png", "snes.tile.4bpp")

; The second Kid Goblin atlas run retains the stored first tile and trailing blank. Its native indices include the earlier $EB Chest interruption.
KidGoblinAtlasStoredBodyTile:
  includeAsset("../assets/images/enemy/kid-goblin-frames.png", "som.sprite.frames", layout: "../assets/images/enemy/kid-goblin-frames.layout.json", palettes: "../assets/palettes/rom-palettes.json", segments: ["stored-d8a4c0","kid-goblin-tiles-4","neighbor-d8a660","kid-goblin-tiles-5","neighbor-d8a740","neighbor-d8a780","kid-goblin-tiles-6","neighbor-d8a840","neighbor-d8a8e0","neighbor-d8a980","neighbor-d8aac0","kid-goblin-tiles-7","neighbor-d8ab60","kid-goblin-tiles-8","stored-d8abe0"], symbols: {
    KidGoblinFrameTileStripPart4: { region: "KidGoblinFrameTileStripPart4", offset: $0020, size: $180 },
    KidGoblinFrameTilesPart12: { region: "KidGoblinFrameReferencedTilesAtD8A660", offset: $01A0, size: $C0 },
    KidGoblinFrameTileStripPart5: { region: "KidGoblinFrameTileStripPart5", offset: $0260, size: $20 },
    KidGoblinFrameTilesPart13: { region: "KidGoblinFrameReferencedTilesAtD8A740", offset: $0280, size: $40 },
    KidGoblinFrameTilesPart14: { region: "KidGoblinFrameReferencedTilesAtD8A780", offset: $02C0, size: $A0 },
    KidGoblinFrameTileStripPart6: { region: "KidGoblinFrameTileStripPart6", offset: $0360, size: $20 },
    KidGoblinFrameTilesPart15: { region: "KidGoblinFrameReferencedTilesAtD8A840", offset: $0380, size: $A0 },
    KidGoblinFrameTilesPart16: { region: "KidGoblinFrameReferencedTilesAtD8A8E0", offset: $0420, size: $A0 },
    KidGoblinFrameTilesPart17: { region: "KidGoblinFrameReferencedTilesAtD8A980", offset: $04C0, size: $140 },
    KidGoblinFrameTilesPart18: { region: "KidGoblinFrameReferencedTilesAtD8AAC0", offset: $0600, size: $80 },
    KidGoblinFrameTileStripPart7: { region: "KidGoblinFrameTileStripPart7", offset: $0680, size: $20 },
    KidGoblinFrameTilesPart19: { region: "KidGoblinFrameReferencedTilesAtD8AB60", offset: $06A0, size: $20 },
    KidGoblinFrameTileStripPart8: { region: "KidGoblinFrameTileStripPart8", offset: $06C0, size: $60 },
    SharedKidGoblinBlankTiles: { region: "SharedKidGoblinStoredZeroTilePositionsD8ABE0", offset: $0720, size: $20 }
  })

MarmablueFrameTileStrip:
  includeAsset("../assets/images/enemy/marmablue-frames.png", "som.sprite.frames", layout: "../assets/images/enemy/marmablue-frames.layout.json", palettes: "../assets/palettes/rom-palettes.json", segment: "marmablue-tiles")

GriffinHandFrameTilesPart1:
  includeAsset("../assets/images/enemy/griffin-hand-frames.png", "som.sprite.frames", layout: "../assets/images/enemy/griffin-hand-frames.layout.json", palettes: "../assets/palettes/rom-palettes.json", segment: "griffin-hand-capture-d8b180")

GriffinHandBodyTileTail:
  includeAsset("../assets/images/enemy/griffin-hand-body-tile-tail.png", "snes.tile.4bpp")

GriffinHandFrameTilesPart2:
  includeAsset("../assets/images/enemy/griffin-hand-frames.png", "som.sprite.frames", layout: "../assets/images/enemy/griffin-hand-frames.layout.json", palettes: "../assets/palettes/rom-palettes.json", segment: "griffin-hand-capture-d8b940")

EmbermanFrameTiles:
  includeAsset("../assets/images/enemy/emberman-frames.png", "som.sprite.frames", layout: "../assets/images/enemy/emberman-frames.layout.json", palettes: "../assets/palettes/rom-palettes.json", segment: "emberman-capture-d8bac0")

EmbermanTsunamiSharedBodyTileTail:
  includeAsset("../assets/images/enemy/emberman-tsunami-shared-body-tile-tail.png", "snes.tile.4bpp")

ArmoredManFrameTileStrip:
  includeAsset("../assets/images/enemy/armored-man-frames.png", "som.sprite.frames", layout: "../assets/images/enemy/armored-man-frames.layout.json", palettes: "../assets/palettes/rom-palettes.json")

CrawlerFrameTileStrip:
  includeAsset("../assets/images/enemy/crawler-frames.png", "som.sprite.frames", layout: "../assets/images/enemy/crawler-frames.layout.json", segment: "crawler-tiles", palettes: "../assets/palettes/rom-palettes.json")

MysticBookFrameTileStrip:
  includeAsset("../assets/images/enemy/mystic-book-frames.png", "som.sprite.frames", layout: "../assets/images/enemy/mystic-book-frames.layout.json", palettes: "../assets/palettes/rom-palettes.json")

BubbleDeathFrameTiles:
  includeAsset("../assets/images/objects/bubble-death-frames.png", "som.sprite.frames", layout: "../assets/images/objects/bubble-death-frames.layout.json", palettes: "../assets/palettes/rom-palettes.json", segment: "entity-fc-ice-1")

  ; Bank D8 stock directory base. Add twice the current shop index to read its near stock-list
  ; pointer.

dataStruct ShopStockTablePointer, { offset = (ShopStockPointers[0].offset & $FFFF) }

; Bank-D8 pointer to current-rank-indexed upgrade prices.
dataStruct ForgePriceTablePointer, { offset = (ForgeUpgradePrices & $FFFF) }

dataStructs ShopPriceCategories
  ; Consumable items, shop IDs $BA and above.
  [0] = {
    first_shop_id = $00BA,
    equipment_id_base = $0000,
    prices_offset = (ItemPrices[0].lucre & $FFFF)
  }
  ; Arm armor, shop IDs $A5..$B9.
  [1] = {
    first_shop_id = $00A5,
    equipment_id_base = $002A,
    prices_offset = (ArmArmorPrices[0].lucre & $FFFF)
  }
  ; Body armor, shop IDs $90..$A4.
  [2] = {
    first_shop_id = $0090,
    equipment_id_base = $0015,
    prices_offset = (BodyArmorPrices[0].lucre & $FFFF)
  }
  ; Head armor, shop IDs $7B..$8F.
  [3] = {
    first_shop_id = $007B,
    equipment_id_base = $0000,
    prices_offset = (HeadArmorPrices[0].lucre & $FFFF)
  }
endDataStructs

dataStructs ItemPrices
  ; Candy
  [0] = { lucre = $000A }
  ; Chocolate
  [1] = { lucre = $001E }
  ; Royal Jam
  [2] = { lucre = $0064 }
  ; Faerie Walnut
  [3] = { lucre = $01F4 }
  ; Medical Herb
  [4] = { lucre = $000A }
  ; Cup of Wishes
  [5] = { lucre = $0096 }
  ; Magic Rope
  [6] = { lucre = $FFFF }
  ; Flammie Drum
  [7] = { lucre = $FFFF }
  ; Moogle Belt
  [8] = { lucre = $FFFF }
  ; Midge Mallet
  [9] = { lucre = $FFFF }
  ; Barrel
  [10] = { lucre = $01C2 }
  ; Unknown item (stored name: ?).
  [11] = { lucre = $FFFF }
endDataStructs

dataStructs HeadArmorPrices
  ; Bare Head.
  [0] = { lucre = $0000 }
  ; Bandanna.
  [1] = { lucre = $0032 }
  ; Hair Ribbon.
  [2] = { lucre = $0037 }
  ; Rabite Cap.
  [3] = { lucre = $002D }
  ; Head Gear.
  [4] = { lucre = $0046 }
  ; Quill Cap.
  [5] = { lucre = $006E }
  ; Steel Cap.
  [6] = { lucre = $00B4 }
  ; Golden Tiara.
  [7] = { lucre = $015E }
  ; Raccoon Cap.
  [8] = { lucre = $0226 }
  ; Quilted Hood.
  [9] = { lucre = $02BC }
  ; Tiger Cap.
  [10] = { lucre = $044C }
  ; Circlet.
  [11] = { lucre = $08FC }
  ; Ruby Armet.
  [12] = { lucre = $0D48 }
  ; Unicorn Helm.
  [13] = { lucre = $15F9 }
  ; Dragon Helm.
  [14] = { lucre = $1D4C }
  ; Duck Helm.
  [15] = { lucre = $2BF2 }
  ; Needle Helm.
  [16] = { lucre = $3A98 }
  ; Cockatrice Cap.
  [17] = { lucre = $57E4 }
  ; Amulet Helm.
  [18] = { lucre = $8CA0 }
  ; Griffin Helm.
  [19] = { lucre = $ADD4 }
  ; Faerie Crown.
  [20] = { lucre = $E290 }
endDataStructs

dataStructs BodyArmorPrices
  ; No.
  [0] = { lucre = $0000 }
  ; Overalls.
  [1] = { lucre = $0014 }
  ; Kung Fu Suit.
  [2] = { lucre = $0019 }
  ; Midge Robe.
  [3] = { lucre = $0016 }
  ; Chain Vest.
  [4] = { lucre = $0078 }
  ; Spiky Suit.
  [5] = { lucre = $0104 }
  ; Kung Fu Dress.
  [6] = { lucre = $015E }
  ; Fancy Overalls.
  [7] = { lucre = $02A3 }
  ; Chest Guard.
  [8] = { lucre = $03E8 }
  ; Golden Vest.
  [9] = { lucre = $08CA }
  ; Ruby Vest.
  [10] = { lucre = $1194 }
  ; Tiger Suit.
  [11] = { lucre = $18E7 }
  ; Tiger Bikini.
  [12] = { lucre = $1BBC }
  ; Magical Armor.
  [13] = { lucre = $2CEC }
  ; Tortoise Mail.
  [14] = { lucre = $3A02 }
  ; Flower Suit.
  [15] = { lucre = $5208 }
  ; Battle Suit.
  [16] = { lucre = $7530 }
  ; Vestguard.
  [17] = { lucre = $7FEE }
  ; Vampire Cape.
  [18] = { lucre = $B798 }
  ; Power Suit.
  [19] = { lucre = $CF08 }
  ; Faerie Cloak.
  [20] = { lucre = $FDE8 }
endDataStructs

dataStructs ArmArmorPrices
  ; Nothing.
  [0] = { lucre = $0000 }
  ; Faerie's Ring.
  [1] = { lucre = $D6D8 }
  ; Elbow Pad.
  [2] = { lucre = $005A }
  ; Power Wrist.
  [3] = { lucre = $0096 }
  ; Cobra Bracelet.
  [4] = { lucre = $0118 }
  ; Wolf's Band.
  [5] = { lucre = $0190 }
  ; Silver Band.
  [6] = { lucre = $020D }
  ; Golem Ring.
  [7] = { lucre = $02EE }
  ; Frosty Ring.
  [8] = { lucre = $04B0 }
  ; Ivy Amulet.
  [9] = { lucre = $0753 }
  ; Gold Bracelet.
  [10] = { lucre = $0EA6 }
  ; Shield Ring.
  [11] = { lucre = $13EC }
  ; Lazuri Ring.
  [12] = { lucre = $2260 }
  ; Guardian Ring.
  [13] = { lucre = $30D4 }
  ; Gauntlet.
  [14] = { lucre = $493E }
  ; Ninja Gloves.
  [15] = { lucre = $5DC0 }
  ; Dragon Ring.
  [16] = { lucre = $7918 }
  ; Watcher Ring.
  [17] = { lucre = $927C }
  ; Imp's Ring.
  [18] = { lucre = $A604 }
  ; Amulet Ring.
  [19] = { lucre = $BB80 }
  ; Wristband.
  [20] = { lucre = $002D }
endDataStructs

dataStructs ShopStockPointers
  ; Candy, Medical Herb and Cup of Wishes, with Bandanna and Overalls.
  [0] = { offset = (ShopStock00 & $FFFF) }
  ; Full healing-item selection with Barrel, early headgear and Wristband.
  [1] = { offset = (ShopStock01 & $FFFF) }
  ; Kingdom store carries Hair Ribbon, Kung Fu Suit and Wristband alongside healing items.
  [2] = { offset = (ShopStock02 & $FFFF) }
  ; Hair Ribbon, Chain Vest, Kung Fu Dress and Elbow Pad alongside healing items.
  [3] = { offset = (ShopStock03 & $FFFF) }
  ; Dwarf shop carries Rabite Cap, Midge Robe, Spiky Suit, Power Wrist and other equipment.
  [4] = { offset = (ShopStock04 & $FFFF) }
  ; Head Gear, Spiky Suit, Kung Fu Dress, Power Wrist and Cobra Bracelet alongside healing items.
  [5] = { offset = (ShopStock05 & $FFFF) }
  ; Chocolate and Faerie Walnut with Quill Cap, Kung Fu Dress and Cobra Bracelet.
  [6] = { offset = (ShopStock06 & $FFFF) }
  ; Chocolate and Faerie Walnut with Quill Cap, Steel Cap, Fancy Overalls and Wolf's Band.
  [7] = { offset = (ShopStock07 & $FFFF) }
  ; Golden Tiara, Raccoon Cap, Chest Guard, Golden Vest and Silver Band with healing items. Same contents as selector 09.
  [8] = { offset = (ShopStock08 & $FFFF) }
  ; Golden Tiara, Raccoon Cap, Chest Guard, Golden Vest and Silver Band with healing items. Same contents as selector 08.
  [9] = { offset = (ShopStock09 & $FFFF) }
  ; Golden Tiara, Quilted Hood, Ruby Vest, Golem Ring and Frosty Ring with other armor and healing items.
  [10] = { offset = (ShopStock0A & $FFFF) }
  ; Quilted Hood, Tiger Cap, Tiger Suit, Tiger Bikini, Golem Ring and Frosty Ring with healing items.
  [11] = { offset = (ShopStock0B & $FFFF) }
  ; Candy and other healing items with Circlet, Magical Armor and Ivy Amulet.
  [12] = { offset = (ShopStock0C & $FFFF) }
  ; Unicorn, Dragon and Duck Helms with Flower Suit, Battle Suit, Shield Ring and Lazuri Ring.
  [13] = { offset = (ShopStock0D & $FFFF) }
  ; Royal Jam and other healing items with Dragon Helm, Tortoise Mail, Battle Suit and Lazuri Ring.
  [14] = { offset = (ShopStock0E & $FFFF) }
  ; Full healing-item selection with Barrel, Needle Helm, Vestguard and Gauntlet.
  [15] = { offset = (ShopStock0F & $FFFF) }
endDataStructs

dataStructs ShopStock00
  ; Candy.
  [0] = { item_id = $BA }
  ; Medical Herb.
  [1] = { item_id = $BE }
  ; Cup of Wishes.
  [2] = { item_id = $BF }
  ; Bandanna.
  [3] = { item_id = $7C }
  ; Overalls.
  [4] = { item_id = $91 }
  ; End of shop stock ($FF).
  [5] = { item_id = $FF }
endDataStructs

dataStructs ShopStock01
  ; Candy.
  [0] = { item_id = $BA }
  ; Chocolate.
  [1] = { item_id = $BB }
  ; Royal Jam.
  [2] = { item_id = $BC }
  ; Faerie Walnut.
  [3] = { item_id = $BD }
  ; Medical Herb.
  [4] = { item_id = $BE }
  ; Cup of Wishes.
  [5] = { item_id = $BF }
  ; Barrel.
  [6] = { item_id = $C4 }
  ; Bandanna.
  [7] = { item_id = $7C }
  ; Hair Ribbon.
  [8] = { item_id = $7D }
  ; Rabite Cap.
  [9] = { item_id = $7E }
  ; Wristband.
  [10] = { item_id = $B9 }
  ; End of shop stock ($FF).
  [11] = { item_id = $FF }
endDataStructs

dataStructs ShopStock02
  ; Candy.
  [0] = { item_id = $BA }
  ; Medical Herb.
  [1] = { item_id = $BE }
  ; Cup of Wishes.
  [2] = { item_id = $BF }
  ; Hair Ribbon.
  [3] = { item_id = $7D }
  ; Kung Fu Suit.
  [4] = { item_id = $92 }
  ; Wristband.
  [5] = { item_id = $B9 }
  ; End of shop stock ($FF).
  [6] = { item_id = $FF }
endDataStructs

dataStructs ShopStock03
  ; Candy.
  [0] = { item_id = $BA }
  ; Medical Herb.
  [1] = { item_id = $BE }
  ; Cup of Wishes.
  [2] = { item_id = $BF }
  ; Hair Ribbon.
  [3] = { item_id = $7D }
  ; Chain Vest.
  [4] = { item_id = $94 }
  ; Kung Fu Dress.
  [5] = { item_id = $96 }
  ; Elbow Pad.
  [6] = { item_id = $A7 }
  ; End of shop stock ($FF).
  [7] = { item_id = $FF }
endDataStructs

dataStructs ShopStock04
  ; Candy.
  [0] = { item_id = $BA }
  ; Medical Herb.
  [1] = { item_id = $BE }
  ; Cup of Wishes.
  [2] = { item_id = $BF }
  ; Rabite Cap.
  [3] = { item_id = $7E }
  ; Head Gear.
  [4] = { item_id = $7F }
  ; Midge Robe.
  [5] = { item_id = $93 }
  ; Chain Vest.
  [6] = { item_id = $94 }
  ; Spiky Suit.
  [7] = { item_id = $95 }
  ; Wristband.
  [8] = { item_id = $B9 }
  ; Elbow Pad.
  [9] = { item_id = $A7 }
  ; Power Wrist.
  [10] = { item_id = $A8 }
  ; End of shop stock ($FF).
  [11] = { item_id = $FF }
endDataStructs

dataStructs ShopStock05
  ; Candy.
  [0] = { item_id = $BA }
  ; Medical Herb.
  [1] = { item_id = $BE }
  ; Cup of Wishes.
  [2] = { item_id = $BF }
  ; Head Gear.
  [3] = { item_id = $7F }
  ; Spiky Suit.
  [4] = { item_id = $95 }
  ; Kung Fu Dress.
  [5] = { item_id = $96 }
  ; Elbow Pad.
  [6] = { item_id = $A7 }
  ; Power Wrist.
  [7] = { item_id = $A8 }
  ; Cobra Bracelet.
  [8] = { item_id = $A9 }
  ; End of shop stock ($FF).
  [9] = { item_id = $FF }
endDataStructs

dataStructs ShopStock06
  ; Candy.
  [0] = { item_id = $BA }
  ; Chocolate.
  [1] = { item_id = $BB }
  ; Faerie Walnut.
  [2] = { item_id = $BD }
  ; Medical Herb.
  [3] = { item_id = $BE }
  ; Cup of Wishes.
  [4] = { item_id = $BF }
  ; Head Gear.
  [5] = { item_id = $7F }
  ; Quill Cap.
  [6] = { item_id = $80 }
  ; Spiky Suit.
  [7] = { item_id = $95 }
  ; Kung Fu Dress.
  [8] = { item_id = $96 }
  ; Power Wrist.
  [9] = { item_id = $A8 }
  ; Cobra Bracelet.
  [10] = { item_id = $A9 }
  ; End of shop stock ($FF).
  [11] = { item_id = $FF }
endDataStructs

dataStructs ShopStock07
  ; Candy.
  [0] = { item_id = $BA }
  ; Chocolate.
  [1] = { item_id = $BB }
  ; Faerie Walnut.
  [2] = { item_id = $BD }
  ; Medical Herb.
  [3] = { item_id = $BE }
  ; Cup of Wishes.
  [4] = { item_id = $BF }
  ; Quill Cap.
  [5] = { item_id = $80 }
  ; Steel Cap.
  [6] = { item_id = $81 }
  ; Fancy Overalls.
  [7] = { item_id = $97 }
  ; Wolf's Band.
  [8] = { item_id = $AA }
  ; End of shop stock ($FF).
  [9] = { item_id = $FF }
endDataStructs

dataStructs ShopStock08
  ; Chocolate.
  [0] = { item_id = $BB }
  ; Faerie Walnut.
  [1] = { item_id = $BD }
  ; Medical Herb.
  [2] = { item_id = $BE }
  ; Cup of Wishes.
  [3] = { item_id = $BF }
  ; Golden Tiara.
  [4] = { item_id = $82 }
  ; Raccoon Cap.
  [5] = { item_id = $83 }
  ; Chest Guard.
  [6] = { item_id = $98 }
  ; Golden Vest.
  [7] = { item_id = $99 }
  ; Silver Band.
  [8] = { item_id = $AB }
  ; End of shop stock ($FF).
  [9] = { item_id = $FF }
endDataStructs

dataStructs ShopStock09
  ; Chocolate.
  [0] = { item_id = $BB }
  ; Faerie Walnut.
  [1] = { item_id = $BD }
  ; Medical Herb.
  [2] = { item_id = $BE }
  ; Cup of Wishes.
  [3] = { item_id = $BF }
  ; Golden Tiara.
  [4] = { item_id = $82 }
  ; Raccoon Cap.
  [5] = { item_id = $83 }
  ; Chest Guard.
  [6] = { item_id = $98 }
  ; Golden Vest.
  [7] = { item_id = $99 }
  ; Silver Band.
  [8] = { item_id = $AB }
  ; End of shop stock ($FF).
  [9] = { item_id = $FF }
endDataStructs

dataStructs ShopStock0A
  ; Chocolate.
  [0] = { item_id = $BB }
  ; Faerie Walnut.
  [1] = { item_id = $BD }
  ; Medical Herb.
  [2] = { item_id = $BE }
  ; Cup of Wishes.
  [3] = { item_id = $BF }
  ; Golden Tiara.
  [4] = { item_id = $82 }
  ; Raccoon Cap.
  [5] = { item_id = $83 }
  ; Quilted Hood.
  [6] = { item_id = $84 }
  ; Chest Guard.
  [7] = { item_id = $98 }
  ; Golden Vest.
  [8] = { item_id = $99 }
  ; Ruby Vest.
  [9] = { item_id = $9A }
  ; Silver Band.
  [10] = { item_id = $AB }
  ; Golem Ring.
  [11] = { item_id = $AC }
  ; Frosty Ring.
  [12] = { item_id = $AD }
  ; End of shop stock ($FF).
  [13] = { item_id = $FF }
endDataStructs

dataStructs ShopStock0B
  ; Chocolate.
  [0] = { item_id = $BB }
  ; Faerie Walnut.
  [1] = { item_id = $BD }
  ; Medical Herb.
  [2] = { item_id = $BE }
  ; Cup of Wishes.
  [3] = { item_id = $BF }
  ; Quilted Hood.
  [4] = { item_id = $84 }
  ; Tiger Cap.
  [5] = { item_id = $85 }
  ; Ruby Vest.
  [6] = { item_id = $9A }
  ; Tiger Suit.
  [7] = { item_id = $9B }
  ; Tiger Bikini.
  [8] = { item_id = $9C }
  ; Silver Band.
  [9] = { item_id = $AB }
  ; Golem Ring.
  [10] = { item_id = $AC }
  ; Frosty Ring.
  [11] = { item_id = $AD }
  ; End of shop stock ($FF).
  [12] = { item_id = $FF }
endDataStructs

dataStructs ShopStock0C
  ; Candy.
  [0] = { item_id = $BA }
  ; Chocolate.
  [1] = { item_id = $BB }
  ; Faerie Walnut.
  [2] = { item_id = $BD }
  ; Medical Herb.
  [3] = { item_id = $BE }
  ; Cup of Wishes.
  [4] = { item_id = $BF }
  ; Circlet.
  [5] = { item_id = $86 }
  ; Magical Armor.
  [6] = { item_id = $9D }
  ; Ivy Amulet.
  [7] = { item_id = $AE }
  ; End of shop stock ($FF).
  [8] = { item_id = $FF }
endDataStructs

dataStructs ShopStock0D
  ; Chocolate.
  [0] = { item_id = $BB }
  ; Faerie Walnut.
  [1] = { item_id = $BD }
  ; Medical Herb.
  [2] = { item_id = $BE }
  ; Cup of Wishes.
  [3] = { item_id = $BF }
  ; Unicorn Helm.
  [4] = { item_id = $88 }
  ; Dragon Helm.
  [5] = { item_id = $89 }
  ; Duck Helm.
  [6] = { item_id = $8A }
  ; Flower Suit.
  [7] = { item_id = $9F }
  ; Battle Suit.
  [8] = { item_id = $A0 }
  ; Shield Ring.
  [9] = { item_id = $B0 }
  ; Lazuri Ring.
  [10] = { item_id = $B1 }
  ; End of shop stock ($FF).
  [11] = { item_id = $FF }
endDataStructs

dataStructs ShopStock0E
  ; Candy.
  [0] = { item_id = $BA }
  ; Chocolate.
  [1] = { item_id = $BB }
  ; Royal Jam.
  [2] = { item_id = $BC }
  ; Faerie Walnut.
  [3] = { item_id = $BD }
  ; Medical Herb.
  [4] = { item_id = $BE }
  ; Cup of Wishes.
  [5] = { item_id = $BF }
  ; Dragon Helm.
  [6] = { item_id = $89 }
  ; Duck Helm.
  [7] = { item_id = $8A }
  ; Tortoise Mail.
  [8] = { item_id = $9E }
  ; Battle Suit.
  [9] = { item_id = $A0 }
  ; Gold Bracelet.
  [10] = { item_id = $AF }
  ; Lazuri Ring.
  [11] = { item_id = $B1 }
  ; End of shop stock ($FF).
  [12] = { item_id = $FF }
endDataStructs

dataStructs ShopStock0F
  ; Candy.
  [0] = { item_id = $BA }
  ; Chocolate.
  [1] = { item_id = $BB }
  ; Royal Jam.
  [2] = { item_id = $BC }
  ; Faerie Walnut.
  [3] = { item_id = $BD }
  ; Medical Herb.
  [4] = { item_id = $BE }
  ; Cup of Wishes.
  [5] = { item_id = $BF }
  ; Barrel.
  [6] = { item_id = $C4 }
  ; Needle Helm.
  [7] = { item_id = $8B }
  ; Vestguard.
  [8] = { item_id = $A1 }
  ; Gauntlet.
  [9] = { item_id = $B3 }
  ; End of shop stock ($FF).
  [10] = { item_id = $FF }
endDataStructs

dataStructs ForgeUpgradePrices
  ; Upgrade weapon rank 0 to 1.
  [0] = { lucre = $00C8 }
  ; Upgrade weapon rank 1 to 2.
  [1] = { lucre = $0190 }
  ; Upgrade weapon rank 2 to 3.
  [2] = { lucre = $0320 }
  ; Upgrade weapon rank 3 to 4.
  [3] = { lucre = $0640 }
  ; Upgrade weapon rank 4 to 5.
  [4] = { lucre = $0BB8 }
  ; Upgrade weapon rank 5 to 6.
  [5] = { lucre = $1964 }
  ; Upgrade weapon rank 6 to 7.
  [6] = { lucre = $30D4 }
  ; Upgrade weapon rank 7 to 8.
  [7] = { lucre = $61A8 }
endDataStructs

; The display reader reaches this word at rank eight. Confirmation rejects that rank before lookup.
dataStruct ForgeDisplayRankEightPriceWord: Price, { lucre = $FFFF }

; The rank-eight display word and the first ring category offset bound this zero storage.
ForgeAndRingTablesZeroStorage:
  fillWith($00, $0053)

; The category builder adds twice the local item index and reads a word relative to this table.
dataStructs RingCategoryIconOffsets
  [0] = { icon_offset = RingStockIcons[185].icon_selector - RingCategoryIconOffsets } ; Consumables
  [1] = { icon_offset = RingStockIcons[42].icon_selector - RingCategoryIconOffsets } ; Learned magic families
  [2] = { icon_offset = RingStockIcons[197].icon_selector - RingCategoryIconOffsets } ; System options
  [3] = { icon_offset = RingStockIcons[50].icon_selector - RingCategoryIconOffsets } ; Weapons
  [4] = { icon_offset = RingStockIcons[122].icon_selector - RingCategoryIconOffsets } ; Head armor
  [5] = { icon_offset = RingStockIcons[143].icon_selector - RingCategoryIconOffsets } ; Body armor
  [6] = { icon_offset = RingStockIcons[164].icon_selector - RingCategoryIconOffsets } ; Arm armor
endDataStructs

; Stored word between the category displacements and the first near pointer.
RingCategoryPadding:
  fillWith($FF, 2)

; Each near pointer selects six consecutive spell descriptors in bank $D8.
dataStructs RingSpellFamilyPointers: BankPointer count 7 firstindex 0
  [0] = { offset = (RingStockIcons[0].icon_selector & $FFFF) } ; Gnome
  [1] = { offset = (RingStockIcons[6].icon_selector & $FFFF) } ; Undine
  [2] = { offset = (RingStockIcons[12].icon_selector & $FFFF) } ; Salamando
  [3] = { offset = (RingStockIcons[18].icon_selector & $FFFF) } ; Sylphid
  [4] = { offset = (RingStockIcons[24].icon_selector & $FFFF) } ; Luna
  [5] = { offset = (RingStockIcons[30].icon_selector & $FFFF) } ; Dryad
  [6] = { offset = (RingStockIcons[36].icon_selector & $FFFF) } ; Shade
endDataStructs

; Shops subtract one from the stock ID to index these words. Spell uploads mask bit 7 for the base image.
; The high byte selects a palette. Equipment and system entries retain their full low-byte selector.
struct RingStockIcon $0
  .icon_selector: db
  .palette_id: db
endstruct

dataStructs RingStockIcons: RingStockIcon count 205 firstindex 0
  [0] = { icon_selector = $80, palette_id = $9E } ; Spell Earth Slide
  [1] = { icon_selector = $82, palette_id = $9F } ; Spell Gem Missile
  [2] = { icon_selector = $84, palette_id = $49 } ; Spell Speed Down
  [3] = { icon_selector = $86, palette_id = $A0 } ; Spell Stone Saber
  [4] = { icon_selector = $08, palette_id = $A1 } ; Spell Speed Up
  [5] = { icon_selector = $8A, palette_id = $9F } ; Spell Defender
  [6] = { icon_selector = $8C, palette_id = $A4 } ; Spell Freeze
  [7] = { icon_selector = $0E, palette_id = $A5 } ; Spell Acid Storm
  [8] = { icon_selector = $90, palette_id = $A6 } ; Spell Energy Absorb
  [9] = { icon_selector = $92, palette_id = $A4 } ; Spell Ice Saber
  [10] = { icon_selector = $94, palette_id = $A3 } ; Spell Remedy
  [11] = { icon_selector = $96, palette_id = $A4 } ; Spell Cure Water
  [12] = { icon_selector = $98, palette_id = $A7 } ; Spell Fireball
  [13] = { icon_selector = $9A, palette_id = $A8 } ; Spell Exploder
  [14] = { icon_selector = $1C, palette_id = $A9 } ; Spell Lava Wave
  [15] = { icon_selector = $9E, palette_id = $AA } ; Spell Flame Saber
  [16] = { icon_selector = $A0, palette_id = $A7 } ; Spell Fire Bouquet
  [17] = { icon_selector = $22, palette_id = $AB } ; Spell Blaze Wall
  [18] = { icon_selector = $24, palette_id = $AF } ; Spell Air Blast
  [19] = { icon_selector = $A6, palette_id = $B0 } ; Spell Thunderbolt
  [20] = { icon_selector = $A8, palette_id = $AD } ; Spell Silence
  [21] = { icon_selector = $AA, palette_id = $B0 } ; Spell Thunder Saber
  [22] = { icon_selector = $AC, palette_id = $AC } ; Spell Balloon
  [23] = { icon_selector = $AE, palette_id = $AE } ; Spell Analyzer
  [24] = { icon_selector = $BC, palette_id = $B1 } ; Spell Change Form
  [25] = { icon_selector = $BE, palette_id = $B2 } ; Spell Magic Absorb
  [26] = { icon_selector = $C0, palette_id = $83 } ; Spell Lunar Magic
  [27] = { icon_selector = $C2, palette_id = $B3 } ; Spell Moon Saber
  [28] = { icon_selector = $44, palette_id = $B4 } ; Spell Lunar Boost
  [29] = { icon_selector = $C6, palette_id = $B5 } ; Spell Moon Energy
  [30] = { icon_selector = $C8, palette_id = $B6 } ; Spell Sleep Flower
  [31] = { icon_selector = $CA, palette_id = $B9 } ; Spell Burst
  [32] = { icon_selector = $4C, palette_id = $B8 } ; Spell Mana Magic Girl
  [33] = { icon_selector = $CE, palette_id = $6E } ; Spell Revivifier
  [34] = { icon_selector = $50, palette_id = $BA } ; Spell Wall
  [35] = { icon_selector = $52, palette_id = $B7 } ; Spell Mana Magic Sprite
  [36] = { icon_selector = $36, palette_id = $A2 } ; Spell Evil Gate
  [37] = { icon_selector = $B8, palette_id = $BC } ; Spell Dark Force
  [38] = { icon_selector = $BA, palette_id = $BB } ; Spell Dispel Magic
  [39] = { icon_selector = $B0, palette_id = $BE } ; Spell Light Saber
  [40] = { icon_selector = $B2, palette_id = $BE } ; Spell Lucent Beam
  [41] = { icon_selector = $34, palette_id = $BD } ; Spell Lucid Barrier
  [42] = { icon_selector = $35, palette_id = $96 } ; Magic Family Gnome
  [43] = { icon_selector = $23, palette_id = $97 } ; Magic Family Undine
  [44] = { icon_selector = $25, palette_id = $98 } ; Magic Family Salamando
  [45] = { icon_selector = $53, palette_id = $99 } ; Magic Family Sylphid
  [46] = { icon_selector = $4D, palette_id = $9C } ; Magic Family Luna
  [47] = { icon_selector = $51, palette_id = $9D } ; Magic Family Dryad
  [48] = { icon_selector = $37, palette_id = $9B } ; Magic Family Shade
  [49] = { icon_selector = $45, palette_id = $9A } ; Magic Family Lumina
  [50] = { icon_selector = $63, palette_id = $1A } ; Weapon Spike Knuckle
  [51] = { icon_selector = $64, palette_id = $1B } ; Weapon Power Glove
  [52] = { icon_selector = $65, palette_id = $1E } ; Weapon Moogle Claws
  [53] = { icon_selector = $63, palette_id = $1D } ; Weapon Chakra Hand
  [54] = { icon_selector = $64, palette_id = $1C } ; Weapon Heavy Glove
  [55] = { icon_selector = $65, palette_id = $1F } ; Weapon Hyper Fist
  [56] = { icon_selector = $63, palette_id = $22 } ; Weapon Griffin Claws
  [57] = { icon_selector = $65, palette_id = $20 } ; Weapon Dragon Claws
  [58] = { icon_selector = $66, palette_id = $21 } ; Weapon Aura Glove
  [59] = { icon_selector = $56, palette_id = $04 } ; Weapon Rusty Sword
  [60] = { icon_selector = $54, palette_id = $00 } ; Weapon Broad Sword
  [61] = { icon_selector = $57, palette_id = $02 } ; Weapon Herald Sword
  [62] = { icon_selector = $54, palette_id = $01 } ; Weapon Claymore
  [63] = { icon_selector = $55, palette_id = $03 } ; Weapon Excalibur
  [64] = { icon_selector = $57, palette_id = $07 } ; Weapon Masamune
  [65] = { icon_selector = $55, palette_id = $06 } ; Weapon Gigas Sword
  [66] = { icon_selector = $56, palette_id = $05 } ; Weapon Dragon Buster
  [67] = { icon_selector = $58, palette_id = $08 } ; Weapon Mana Sword
  [68] = { icon_selector = $59, palette_id = $09 } ; Weapon Watt SAxe
  [69] = { icon_selector = $59, palette_id = $0B } ; Weapon Lode Axe
  [70] = { icon_selector = $5A, palette_id = $0C } ; Weapon Stout Axe
  [71] = { icon_selector = $5A, palette_id = $0D } ; Weapon Battle Axe
  [72] = { icon_selector = $59, palette_id = $0F } ; Weapon Golden Axe
  [73] = { icon_selector = $5B, palette_id = $0E } ; Weapon Were Buster
  [74] = { icon_selector = $5B, palette_id = $10 } ; Weapon Great Axe
  [75] = { icon_selector = $5C, palette_id = $11 } ; Weapon Gigas Axe
  [76] = { icon_selector = $5C, palette_id = $0A } ; Weapon Doom Axe
  [77] = { icon_selector = $67, palette_id = $23 } ; Weapon Spear
  [78] = { icon_selector = $67, palette_id = $25 } ; Weapon Heavy Spear
  [79] = { icon_selector = $69, palette_id = $27 } ; Weapon Sprite SSpear
  [80] = { icon_selector = $68, palette_id = $26 } ; Weapon Partisan
  [81] = { icon_selector = $68, palette_id = $28 } ; Weapon Halberd
  [82] = { icon_selector = $69, palette_id = $29 } ; Weapon Oceanid Spear
  [83] = { icon_selector = $6A, palette_id = $2A } ; Weapon Gigas Lance
  [84] = { icon_selector = $69, palette_id = $2B } ; Weapon Dragon Lance
  [85] = { icon_selector = $6A, palette_id = $24 } ; Weapon Daedalus Lance
  [86] = { icon_selector = $62, palette_id = $13 } ; Weapon Whip
  [87] = { icon_selector = $5D, palette_id = $12 } ; Weapon Black Whip
  [88] = { icon_selector = $62, palette_id = $18 } ; Weapon Backhand Whip
  [89] = { icon_selector = $5D, palette_id = $14 } ; Weapon Chain Whip
  [90] = { icon_selector = $5F, palette_id = $15 } ; Weapon Flail Of Hope
  [91] = { icon_selector = $61, palette_id = $12 } ; Weapon Morning Star
  [92] = { icon_selector = $60, palette_id = $19 } ; Weapon Hammer Flail
  [93] = { icon_selector = $5F, palette_id = $16 } ; Weapon Nimbus Chain
  [94] = { icon_selector = $5E, palette_id = $17 } ; Weapon Gigas Flail
  [95] = { icon_selector = $6F, palette_id = $37 } ; Weapon Chobin SBow
  [96] = { icon_selector = $6F, palette_id = $35 } ; Weapon Short Bow
  [97] = { icon_selector = $71, palette_id = $38 } ; Weapon Long Bow
  [98] = { icon_selector = $71, palette_id = $39 } ; Weapon Great Bow
  [99] = { icon_selector = $70, palette_id = $3A } ; Weapon Bow Of Hope
  [100] = { icon_selector = $70, palette_id = $3B } ; Weapon Elfin Bow
  [101] = { icon_selector = $71, palette_id = $3C } ; Weapon Wing Bow
  [102] = { icon_selector = $71, palette_id = $3D } ; Weapon Doom Bow
  [103] = { icon_selector = $72, palette_id = $36 } ; Weapon Garuda Buster
  [104] = { icon_selector = $73, palette_id = $3E } ; Weapon Boomerang
  [105] = { icon_selector = $74, palette_id = $3F } ; Weapon Chakram
  [106] = { icon_selector = $73, palette_id = $40 } ; Weapon Lode Boomerang
  [107] = { icon_selector = $7A, palette_id = $45 } ; Weapon Rising Sun
  [108] = { icon_selector = $73, palette_id = $42 } ; Weapon Red Cleaver
  [109] = { icon_selector = $79, palette_id = $44 } ; Weapon Cobra Shuttle
  [110] = { icon_selector = $78, palette_id = $43 } ; Weapon Frizbar
  [111] = { icon_selector = $7B, palette_id = $46 } ; Weapon Shuriken
  [112] = { icon_selector = $7B, palette_id = $41 } ; Weapon Ninja STrump
  [113] = { icon_selector = $6B, palette_id = $2C } ; Weapon Pole Dart
  [114] = { icon_selector = $6B, palette_id = $2D } ; Weapon Javelin
  [115] = { icon_selector = $6C, palette_id = $2E } ; Weapon Light Trident
  [116] = { icon_selector = $6D, palette_id = $2F } ; Weapon Lode Javelin
  [117] = { icon_selector = $6C, palette_id = $30 } ; Weapon Fork Of Hope
  [118] = { icon_selector = $6C, palette_id = $31 } ; Weapon Imp SFork
  [119] = { icon_selector = $6D, palette_id = $32 } ; Weapon Elf SHarpoon
  [120] = { icon_selector = $6E, palette_id = $33 } ; Weapon Dragon Dart
  [121] = { icon_selector = $6E, palette_id = $34 } ; Weapon Valkyrian
  [122] = { icon_selector = $AF, palette_id = $00 } ; Armor Bare Head Placeholder
  [123] = { icon_selector = $7C, palette_id = $47 } ; Head Armor Bandanna
  [124] = { icon_selector = $7D, palette_id = $4A } ; Head Armor Hair Ribbon
  [125] = { icon_selector = $7E, palette_id = $4D } ; Head Armor Rabite Cap
  [126] = { icon_selector = $7F, palette_id = $50 } ; Head Armor Head Gear
  [127] = { icon_selector = $7E, palette_id = $4C } ; Head Armor Quill Cap
  [128] = { icon_selector = $81, palette_id = $56 } ; Head Armor Steel Cap
  [129] = { icon_selector = $80, palette_id = $53 } ; Head Armor Golden Tiara
  [130] = { icon_selector = $82, palette_id = $52 } ; Head Armor Raccoon Cap
  [131] = { icon_selector = $83, palette_id = $5B } ; Head Armor Quilted Hood
  [132] = { icon_selector = $84, palette_id = $48 } ; Head Armor Tiger Cap
  [133] = { icon_selector = $81, palette_id = $4F } ; Head Armor Circlet
  [134] = { icon_selector = $7F, palette_id = $59 } ; Head Armor Ruby Armet
  [135] = { icon_selector = $85, palette_id = $55 } ; Head Armor Unicorn Helm
  [136] = { icon_selector = $87, palette_id = $57 } ; Head Armor Dragon Helm
  [137] = { icon_selector = $86, palette_id = $58 } ; Head Armor Duck Helm
  [138] = { icon_selector = $85, palette_id = $4B } ; Head Armor Needle Helm
  [139] = { icon_selector = $86, palette_id = $4E } ; Head Armor Cockatrice Cap
  [140] = { icon_selector = $87, palette_id = $54 } ; Head Armor Amulet Helm
  [141] = { icon_selector = $87, palette_id = $51 } ; Head Armor Griffin Helm
  [142] = { icon_selector = $88, palette_id = $5A } ; Head Armor Faerie Crown
  [143] = { icon_selector = $AF, palette_id = $00 } ; Armor No Body Placeholder
  [144] = { icon_selector = $89, palette_id = $5C } ; Body Armor Overalls
  [145] = { icon_selector = $8A, palette_id = $68 } ; Body Armor Kung Fu Suit
  [146] = { icon_selector = $8B, palette_id = $6A } ; Body Armor Midge Robe
  [147] = { icon_selector = $8C, palette_id = $5D } ; Body Armor Chain Vest
  [148] = { icon_selector = $89, palette_id = $5F } ; Body Armor Spiky Suit
  [149] = { icon_selector = $8D, palette_id = $69 } ; Body Armor Kung Fu Dress
  [150] = { icon_selector = $8E, palette_id = $6B } ; Body Armor Fancy Overalls
  [151] = { icon_selector = $8C, palette_id = $60 } ; Body Armor Chest Guard
  [152] = { icon_selector = $8C, palette_id = $66 } ; Body Armor Golden Vest
  [153] = { icon_selector = $8C, palette_id = $63 } ; Body Armor Ruby Vest
  [154] = { icon_selector = $8E, palette_id = $6D } ; Body Armor Tiger Suit
  [155] = { icon_selector = $8F, palette_id = $6F } ; Body Armor Tiger Bikini
  [156] = { icon_selector = $90, palette_id = $67 } ; Body Armor Magical Armor
  [157] = { icon_selector = $90, palette_id = $61 } ; Body Armor Tortoise Mail
  [158] = { icon_selector = $91, palette_id = $64 } ; Body Armor Flower Suit
  [159] = { icon_selector = $89, palette_id = $62 } ; Body Armor Battle Suit
  [160] = { icon_selector = $90, palette_id = $5E } ; Body Armor Vestguard
  [161] = { icon_selector = $8B, palette_id = $6C } ; Body Armor Vampire Cape
  [162] = { icon_selector = $89, palette_id = $65 } ; Body Armor Power Suit
  [163] = { icon_selector = $92, palette_id = $67 } ; Body Armor Faerie Cloak
  [164] = { icon_selector = $AF, palette_id = $00 } ; Armor Nothing Placeholder
  [165] = { icon_selector = $9C, palette_id = $81 } ; Arm Armor Faerie SRing
  [166] = { icon_selector = $94, palette_id = $70 } ; Arm Armor Elbow Pad
  [167] = { icon_selector = $93, palette_id = $79 } ; Arm Armor Power Wrist
  [168] = { icon_selector = $97, palette_id = $7A } ; Arm Armor Cobra Bracelet
  [169] = { icon_selector = $98, palette_id = $80 } ; Arm Armor Wolf SBand
  [170] = { icon_selector = $93, palette_id = $7F } ; Arm Armor Silver Band
  [171] = { icon_selector = $99, palette_id = $72 } ; Arm Armor Golem Ring
  [172] = { icon_selector = $93, palette_id = $7C } ; Arm Armor Frosty Ring
  [173] = { icon_selector = $96, palette_id = $77 } ; Arm Armor Ivy Amulet
  [174] = { icon_selector = $93, palette_id = $76 } ; Arm Armor Gold Bracelet
  [175] = { icon_selector = $93, palette_id = $82 } ; Arm Armor Shield Ring
  [176] = { icon_selector = $95, palette_id = $84 } ; Arm Armor Lazuri Ring
  [177] = { icon_selector = $95, palette_id = $71 } ; Arm Armor Guardian Ring
  [178] = { icon_selector = $97, palette_id = $7D } ; Arm Armor Gauntlet
  [179] = { icon_selector = $9B, palette_id = $7E } ; Arm Armor Ninja Gloves
  [180] = { icon_selector = $96, palette_id = $74 } ; Arm Armor Dragon Ring
  [181] = { icon_selector = $99, palette_id = $75 } ; Arm Armor Watcher Ring
  [182] = { icon_selector = $9A, palette_id = $78 } ; Arm Armor Imp SRing
  [183] = { icon_selector = $9A, palette_id = $7B } ; Arm Armor Amulet Ring
  [184] = { icon_selector = $93, palette_id = $73 } ; Arm Armor Wristband
  [185] = { icon_selector = $9D, palette_id = $85 } ; Consumable Candy
  [186] = { icon_selector = $9E, palette_id = $86 } ; Consumable Chocolate
  [187] = { icon_selector = $9F, palette_id = $87 } ; Consumable Royal Jam
  [188] = { icon_selector = $A0, palette_id = $88 } ; Consumable Faerie Walnut
  [189] = { icon_selector = $A1, palette_id = $89 } ; Consumable Medical Herb
  [190] = { icon_selector = $A2, palette_id = $8A } ; Consumable Cup Of Wishes
  [191] = { icon_selector = $A3, palette_id = $8B } ; Consumable Magic Rope
  [192] = { icon_selector = $A4, palette_id = $8C } ; Consumable Flammie Drum
  [193] = { icon_selector = $A5, palette_id = $8D } ; Consumable Moogle Belt
  [194] = { icon_selector = $A6, palette_id = $8E } ; Consumable Midge Mallet
  [195] = { icon_selector = $A7, palette_id = $95 } ; Consumable Barrel
  [196] = { icon_selector = $A8, palette_id = $95 } ; Consumable Unknown Item
  [197] = { icon_selector = $09, palette_id = $90 } ; System Option Armor Subview
  [198] = { icon_selector = $A9, palette_id = $8F } ; System Option Alternate Spell Target Selection
  [199] = { icon_selector = $AA, palette_id = $90 } ; System Option Party Status Page
  [200] = { icon_selector = $AB, palette_id = $91 } ; System Option Weapon Detail Page
  [201] = { icon_selector = $AC, palette_id = $92 } ; System Option Action Grid Editor
  [202] = { icon_selector = $AD, palette_id = $93 } ; System Option Settings Page
  [203] = { icon_selector = $AE, palette_id = $94 } ; System Option Dialogue Color Settings
  [204] = { icon_selector = $AF, palette_id = $94 } ; Empty equipment
endDataStructs

; The ring count minus one selects a near pointer. Each list contains one angle per occupied slot.
dataStructs RingInitialAngleDirectory: BankPointer count 12 firstindex 0
  [0] = { offset = (RingInitialAngles01 & $FFFF) }
  [1] = { offset = (RingInitialAngles02 & $FFFF) }
  [2] = { offset = (RingInitialAngles03 & $FFFF) }
  [3] = { offset = (RingInitialAngles04 & $FFFF) }
  [4] = { offset = (RingInitialAngles05 & $FFFF) }
  [5] = { offset = (RingInitialAngles06 & $FFFF) }
  [6] = { offset = (RingInitialAngles07 & $FFFF) }
  [7] = { offset = (RingInitialAngles08 & $FFFF) }
  [8] = { offset = (RingInitialAngles09 & $FFFF) }
  [9] = { offset = (RingInitialAngles10 & $FFFF) }
  [10] = { offset = (RingInitialAngles11 & $FFFF) }
  [11] = { offset = (RingInitialAngles12 & $FFFF) }
endDataStructs

; One turn is $0400 units. Each list stores the original rounded positions around the ring.
dataType RingAngleList
  .angles: dw[] max 12
endDataType

dataStruct RingInitialAngles01: RingAngleList, { angles = [$0000] }

dataStruct RingInitialAngles02: RingAngleList, { angles = [$0000, $0200] }

dataStruct RingInitialAngles03: RingAngleList, { angles = [$0000, $0155, $02AA] }

dataStruct RingInitialAngles04: RingAngleList, { angles = [$0000, $0100, $0200, $0300] }

dataStruct RingInitialAngles05: RingAngleList, { angles = [$0000, $00CD, $019A, $0267, $0334] }

dataStruct RingInitialAngles06: RingAngleList, { angles = [$0000, $00AA, $0155, $0200, $02AA, $0355] }

dataStruct RingInitialAngles07: RingAngleList, { angles = [$0000, $0092, $0124, $01B6, $0248, $02DA, $036C] }

dataStruct RingInitialAngles08: RingAngleList, { angles = [$0000, $0080, $0100, $0180, $0200, $0280, $0300, $0380] }

dataStruct RingInitialAngles09: RingAngleList, { angles = [$0000, $0071, $00E2, $0153, $01C4, $0235, $02A6, $0317, $0388] }

dataStruct RingInitialAngles10: RingAngleList, { angles = [$0000, $0066, $00CC, $0132, $0198, $01FE, $0264, $02CA, $0330, $0396] }

dataStruct RingInitialAngles11: RingAngleList, { angles = [$0000, $005D, $00BA, $0117, $0174, $01D1, $022E, $028B, $02E8, $0345, $03A2] }

dataStruct RingInitialAngles12: RingAngleList, { angles = [$0000, $0055, $00AA, $0100, $0155, $01AA, $0200, $0255, $02AA, $0300, $0355, $03AA] }

RingAngleToBankEndZeroFill:
  fillWith($00, $0034)
