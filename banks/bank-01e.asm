; Generated bank 01E.

org $DE0000

; Room palette captions identify the native layout preview in
; ../assets/images/background-tiles/previews/room-NNNN-metatiles.png (four-digit room ID).

; Room $024, BG palette row 2 at $CCAE0E.
  includeAsset("../assets/images/background-tiles/4bpp-de0000.png", "snes.tile.4bpp", layout: { tileOrder: "row-major" }, palette: "embedded", symbols: { RoomBackgroundTilesDE0000: { region: "RoomBackgroundTilesDE0000", offset: 0, size: 0 } })

; Room $020, BG palette row 1 at $CCAEC2.
  includeAsset("../assets/images/background-tiles/4bpp-de4000.png", "snes.tile.4bpp", layout: { tileOrder: "row-major" }, palette: "embedded", symbols: { BackgroundTileAtlasDE4000: { region: "BackgroundTileAtlasDE4000", offset: 0, size: 0 } })

; Room $0B1, BG palette row 4 at $CCDF82.
  includeAsset("../assets/images/background-tiles/4bpp-de8000.png", "snes.tile.4bpp", layout: { tileOrder: "row-major" }, palette: "embedded", symbols: { RoomBackgroundTilesDE8000: { region: "RoomBackgroundTilesDE8000", offset: 0, size: 0 } })

; Room $030, BG palette row 1 at $CCCEC0.
  includeAsset("../assets/images/background-tiles/4bpp-dec000.png", "snes.tile.4bpp", layout: { tileOrder: "row-major" }, palette: "embedded", symbols: { RoomBackgroundTilesDEC000: { region: "RoomBackgroundTilesDEC000", offset: 0, size: 0 } })

; 32 native 4bpp tiles in ROM order. Room $009, BG palette row 3 at $CC93EC.
TilesDEE740PotosBackground:
  includeAsset("../assets/images/background-tiles/potos-background-dee740.png", "snes.tile.4bpp", layout: { tileOrder: "row-major" }, palette: "embedded")

; Room $02A, BG palette row 5 at $CCA97C.
  includeAsset("../assets/images/background-tiles/4bpp-deeb40.png", "snes.tile.4bpp", layout: { tileOrder: "row-major" }, palette: "embedded", symbols: { BackgroundTileAtlasDEEB40: { region: "BackgroundTileAtlasDEEB40", offset: 0, size: 0 } })
