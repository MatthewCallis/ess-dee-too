; Generated bank 01A.

org $DA0000

; som.md ROM Map 1A0000-1A0FFF: Graphics / グラフィック; Graphic (4BPP)
; Region: Graphics_1A0000_1A0FFF
LaFunkIceTiles01:
  includeAsset("../assets/images/enemy/la-funk-frames.png", "som.sprite.frames", layout: "../assets/images/enemy/la-funk-frames.layout.json", palettes: "../assets/palettes/rom-palettes.json", segment: "la-funk-ice-1")

DarkFunkCapturedTiles01:
  includeAsset("../assets/images/enemy/dark-funk-frames.png", "som.sprite.frames", layout: "../assets/images/enemy/dark-funk-frames.layout.json", palettes: "../assets/palettes/rom-palettes.json", segment: "dark-funk-capture-1")

LaFunkIceTiles02:
  includeAsset("../assets/images/enemy/la-funk-frames.png", "som.sprite.frames", layout: "../assets/images/enemy/la-funk-frames.layout.json", palettes: "../assets/palettes/rom-palettes.json", segment: "la-funk-ice-2")

BirdDeathTiles:
  includeAsset("../assets/images/objects/bird-death-frames.png", "som.sprite.frames", layout: "../assets/images/objects/bird-death-frames.layout.json", palettes: "../assets/palettes/rom-palettes.json", segment: "bird-death-capture-da0600")

GhostDeathTiles:
  includeAsset("../assets/images/objects/ghost-death-frames.png", "som.sprite.frames", layout: "../assets/images/objects/ghost-death-frames.layout.json", palettes: "../assets/palettes/rom-palettes.json", segment: "entity-fb-ice-1")

GhostDeathGraphicsToMode7TextureZeroFill:
  fillWith($00, $0280)

; La Funk, Dark Funk and both death effects select this final blank 4bpp tile.
SharedActorBlankTile:
  includeAsset("../assets/images/objects/shared-blank-da0fe0.png", "snes.tile.4bpp")

; Compressed Mode 7 texture for the vertical arrival form. Expands to 208 tiles via records $18 and
; $1F.
ManaBeastMode7TextureVerticalMasks:
  includeAsset("../assets/native/mana-beast-mode7-texture-1f.bin", "uttori.data.raw")

; Compressed Mode 7 texture for the horizontal pass form. Expands to 256 tiles via records $19, $20
; and $28.
ManaBeastMode7TextureHorizontalMasks:
  includeAsset("../assets/native/mana-beast-mode7-texture-20.bin", "uttori.data.raw")

DarkLichBodyCompressedTiles:
  includeAsset("../assets/images/enemy/dark-lich-frames.png", "som.boss.graphics", layout: "../assets/images/enemy/dark-lich-frames.layout.json", palettes: "../assets/palettes/rom-palettes.json", segment: "dark-lich-body", storage: "rle", byteLength: 8031)

DarkLichLateFormCompressedTiles:
  includeAsset("../assets/images/enemy/dark-lich-frames.png", "som.boss.graphics", layout: "../assets/images/enemy/dark-lich-frames.layout.json", palettes: "../assets/palettes/rom-palettes.json", segment: "dark-lich-late-form", storage: "rle", byteLength: 1137)

MechRiderCompressedTiles:
  includeAsset("../assets/images/enemy/mech-rider-frames.png", "som.boss.graphics", layout: "../assets/images/enemy/mech-rider-frames.layout.json", segment: "mech-rider-tiles", palettes: "../assets/palettes/rom-palettes.json", storage: "rle", byteLength: 4814, native: "../assets/native/mech-rider-graphics.bin")

; Record $0D supplies Tonpole and Biting Lizard, and Snap Dragon's working tiles.
TonpoleBitingLizardSnapDragonCompressedTiles:
  includeAsset("../assets/images/enemy/tonpole-biting-lizard-frames.png", "som.boss.graphics", layout: "../assets/images/enemy/tonpole-biting-lizard-frames.layout.json", palettes: "../assets/palettes/rom-palettes.json", segment: "tonpole-biting-lizard-tiles", storage: "rle", byteLength: 6769)

KilroyGraphics03CompressedTiles:
  includeAsset("../assets/images/enemy/kilroy-frames.png", "som.boss.graphics", layout: "../assets/images/enemy/kilroy-frames.layout.json", palettes: "../assets/palettes/rom-palettes.json", segment: "kilroy-3-tiles", storage: "lz-rle", byteLength: 1634)

KilroyGraphics04CompressedTiles:
  includeAsset("../assets/images/enemy/kilroy-frames.png", "som.boss.graphics", layout: "../assets/images/enemy/kilroy-frames.layout.json", palettes: "../assets/palettes/rom-palettes.json", segment: "kilroy-4-tiles", storage: "lz-rle", byteLength: 1528)
; The Red Dragon loader expands these streams into separate VRAM regions.
; Red Dragon descriptor $01 uploads 144 arena tiles using BG palette $C2FBFC.
  includeAsset("../assets/images/enemy/boss-dac294-tiles.png", "som.boss.graphics", storage: "lz-rle", byteLength: $C62, native: "../assets/native/boss-dac294.bin", symbols: { RedDragonArenaGraphicsLz: { region: "RedDragonArenaGraphicsLz", offset: 0, size: 0 } })

; Red Dragon descriptor $02 uploads 128 object tiles using OBJ palette $C2FBFC.
  includeAsset("../assets/images/enemy/boss-dacef6-tiles.png", "som.boss.graphics", storage: "lz-rle", byteLength: $B31, native: "../assets/native/boss-dacef6.bin", symbols: { RedDragonObjectGraphicsLz: { region: "RedDragonObjectGraphicsLz", offset: 0, size: 0 } })

; Spring Beak and Axe Beak share 192 tiles. Descriptor $0B uploads the first 128
; to VRAM word $6200. The preview uses Spring Beak's normal OBJ palette $C2FA3C.
  includeAsset("../assets/images/enemy/boss-dada27-tiles.png", "som.boss.graphics", storage: "lz-rle", byteLength: $B71, native: "../assets/native/boss-dada27.bin", symbols: { SpringAndAxeBeakGraphicsLz: { region: "SpringAndAxeBeakGraphicsLz", offset: 0, size: 0 } })

; Tropicallo and Brambler graphics
TropicalloAndBramblerCompressedTiles:
  includeAsset("../assets/images/enemy/tropicallo-frames.png", "som.boss.graphics", layout: "../assets/images/enemy/tropicallo-frames.layout.json", palettes: "../assets/palettes/rom-palettes.json", segment: "tropicallo-family-tiles", storage: "lz-rle", byteLength: 3631)

BossMask6400TilesRecord0F:
  includeAsset("../assets/images/enemy/boss-daf3c7-tiles.png", "som.boss.graphics", storage: "rle", byteLength: 460, native: "../assets/native/boss-daf3c7.bin")

FireGigasOrbitCompressedTiles:
  includeAsset("../assets/images/enemy/fire-gigas-frames.png", "som.boss.graphics", layout: "../assets/images/enemy/fire-gigas-frames.layout.json", palettes: "../assets/palettes/rom-palettes.json", native: "../assets/native/boss-daf593.bin", segment: "fire-gigas-orbit", storage: "rle", byteLength: 439)

BossMask2000TilesRecord1B:
  includeAsset("../assets/images/enemy/boss-daf74a-tiles.png", "som.boss.graphics", storage: "rle", byteLength: 1728, native: "../assets/native/boss-daf74a.bin")

; Tropicallo projectile graphics
TropicalloProjectileCompressedTiles:
  includeAsset("../assets/images/enemy/tropicallo-frames.png", "som.boss.graphics", layout: "../assets/images/enemy/tropicallo-frames.layout.json", palettes: "../assets/palettes/rom-palettes.json", segment: "tropicallo-projectile-tiles", storage: "rle", byteLength: 408)

TropicalloProjectileToBankEndFill:
  fillWith($FF, $005E)
