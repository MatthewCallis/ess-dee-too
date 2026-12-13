; Generated bank 01F.

org $DF0000

; Room palette captions identify the native layout preview in
; ../assets/images/background-tiles/previews/room-NNNN-metatiles.png (four-digit room ID).

; Room $0B2, BG palette row 3 at $CCDE92.
  includeAsset("../assets/images/background-tiles/4bpp-df0000.png", "snes.tile.4bpp", layout: { tileOrder: "row-major" }, palette: "embedded", symbols: { RoomBackgroundTilesDF0000: { region: "RoomBackgroundTilesDF0000", offset: 0, size: 0 } })

; Room $071, BG palette row 1 at $CCBB10.
  includeAsset("../assets/images/background-tiles/4bpp-df4000.png", "snes.tile.4bpp", layout: { tileOrder: "row-major" }, palette: "embedded", symbols: { BackgroundTileAtlasDF4000: { region: "BackgroundTileAtlasDF4000", offset: 0, size: 0 } })

; 16 native 3bpp tiles in ROM order. Room $009, BG palette row 1 at $CC93B0.
RoomGraphics3BppIndexBase:
TilesDF6000PotosBackground = RoomGraphics3BppIndexBase
  includeAsset("../assets/images/background-tiles/potos-background-df6000.png", "snes.tile.3bpp", layout: { tileOrder: "row-major" }, palette: "embedded")

; 36 native 3bpp tiles in ROM order. Room $009, BG palette row 1 at $CC93B0.
TilesDF6180PotosBackground:
  includeAsset("../assets/images/background-tiles/potos-background-df6180.png", "snes.tile.3bpp", layout: { tileOrder: "row-major" }, palette: "embedded", startByte: $0000, byteLength: $0360)

; 2 native 3bpp tiles in ROM order. Room $009, BG palette row 1 at $CC93B0.
TilesDF64E0Route:
  includeAsset("../assets/images/background-tiles/route-df64e0.png", "snes.tile.3bpp", layout: { tileOrder: "row-major" }, palette: "embedded")

; 15 native 3bpp tiles in ROM order. Room $019, BG palette row 1 at $CC9554.
TilesDF6510Route:
  includeAsset("../assets/images/background-tiles/route-df6510.png", "snes.tile.3bpp", layout: { tileOrder: "row-major" }, palette: "embedded")

; 12 native 3bpp tiles in ROM order. Room $009, BG palette row 1 at $CC93B0.
TilesDF6678Route:
  includeAsset("../assets/images/background-tiles/route-df6678.png", "snes.tile.3bpp", layout: { tileOrder: "row-major" }, palette: "embedded")

; Room $015, BG palette row 1 at $CCBFFC.
  includeAsset("../assets/images/background-tiles/3bpp-df6798.png", "snes.tile.3bpp", layout: { tileOrder: "row-major" }, palette: "embedded", symbols: { RoomDirectTilesDF6B60: { region: "RoomDirectTilesDF6B60", offset: $03C8, size: $20 }, RoomDirectTilesDF67A0: { region: "RoomDirectTilesDF67A0", offset: $0008, size: $20 }, RoomBackgroundTilesDF6798: { region: "RoomBackgroundTilesDF6798", offset: 0, size: 0 } })

; 55 native 3bpp tiles in ROM order. Room $011, BG palette row 1 at $CC9BE4.
TilesDF93F0Cave:
  includeAsset("../assets/images/background-tiles/cave-df93f0.png", "snes.tile.3bpp", layout: { tileOrder: "row-major" }, palette: "embedded", startByte: $0000, byteLength: $0528)

; Room $018, BG palette row 1 at $CCC272, upper-plane mask $08.
  includeAsset("../assets/images/background-tiles/3bpp-df9918.png", "snes.tile.3bpp", layout: { tileOrder: "row-major" }, palette: "embedded", symbols: { RoomBackgroundTilesDF9918: { region: "RoomBackgroundTilesDF9918", offset: 0, size: 0 } })

; Room $1B0, BG palette row 2 at $CCA9F4, upper-plane mask $08.
  includeAsset("../assets/images/background-tiles/3bpp-dfc918.png", "snes.tile.3bpp", layout: { tileOrder: "row-major" }, palette: "embedded", symbols: { RoomDirectTilesDFE520: { region: "RoomDirectTilesDFE520", offset: $1C08, size: $20 }, RoomBackgroundTilesDFC918: { region: "RoomBackgroundTilesDFC918", offset: 0, size: 0 } })

Cave3BppTo2BppTileFFFill:
  db $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF

; Cave and opening room DMA selects one 2bpp tile between the 3bpp alignment bytes and the next allocation.
; Room 2bpp planar tile loaded by dwarf village and shop cave, forest bridge and clearing, opening
; sequence and other scenes graphics.
CaveRoomTwoPlaneTileDFE7E0:
; Room $009, BG palette row 1 at $CC93B0.
  includeAsset("../assets/images/background-tiles/2bpp-dfe7e0.png", "snes.tile.2bpp", layout: { tileOrder: "row-major" }, palette: "embedded")

Cave2BppToRoomGraphicsZeroFill:
  fillWith($00, $0010)

RoomGraphicsSet0BDirectTiles:
; Room $0A9, BG palette row 4 at $CC9D10.
  includeAsset("../assets/images/background-tiles/4bpp-dfe800.png", "snes.tile.4bpp", layout: { tileOrder: "row-major" }, palette: "embedded")

SharedRoomBackgroundDirectTilesDFEC00:
; Room $059, BG palette row 4 at $CCBA98.
  includeAsset("../assets/images/background-tiles/4bpp-dfec00.png", "snes.tile.4bpp", layout: { tileOrder: "row-major" }, palette: "embedded")

SharedRoomBackgroundDirectTilesDFF2E0:
; Room $043, BG palette row 4 at $CC9680.
  includeAsset("../assets/images/background-tiles/4bpp-dff2e0.png", "snes.tile.4bpp", layout: { tileOrder: "row-major" }, palette: "embedded")

RoomBackgroundDirectTileTailDFF400:
; Room $043, BG palette row 1 at $CC9626.
  includeAsset("../assets/images/background-tiles/4bpp-dff400.png", "snes.tile.4bpp", layout: { tileOrder: "row-major" }, palette: "embedded")

; Twenty complete direct room tiles start graphics set $03. The low-plane fragment and mirrored 3bpp planes follow.
; The set $03 run starts here, continues through the remaining bank-DF tiles, and resumes in the C0 mirror.
StoredRoomBackground4BppTileDFFCC0:
; Room $043, BG palette row 6 at $CC96BC.
  includeAsset("../assets/images/background-tiles/4bpp-dffcc0.png", "snes.tile.4bpp", layout: { tileOrder: "row-major" }, palette: "embedded", startByte: $0000, byteLength: $0280, symbols: {
    RoomBackground4BppTilesDFFCC0: { region: "RoomBackground4BppTilesDFFCC0", offset: 0, size: 0 },
    StoredRoomBackground4BppTileDFFCE0: { region: "StoredRoomBackground4BppTileDFFCE0", offset: $0020, size: $20 },
    StoredRoomBackground4BppTileDFFD00: { region: "StoredRoomBackground4BppTileDFFD00", offset: $0040, size: $20 },
    StoredRoomBackground4BppTileDFFD20: { region: "StoredRoomBackground4BppTileDFFD20", offset: $0060, size: $20 },
    StoredRoomBackground4BppTileDFFD40: { region: "StoredRoomBackground4BppTileDFFD40", offset: $0080, size: $20 },
    StoredRoomBackground4BppTileDFFD60: { region: "StoredRoomBackground4BppTileDFFD60", offset: $00A0, size: $20 },
    StoredRoomBackground4BppTileDFFD80: { region: "StoredRoomBackground4BppTileDFFD80", offset: $00C0, size: $20 },
    StoredRoomBackground4BppTileDFFDA0: { region: "StoredRoomBackground4BppTileDFFDA0", offset: $00E0, size: $20 },
    StoredRoomBackground4BppTileDFFDC0: { region: "StoredRoomBackground4BppTileDFFDC0", offset: $0100, size: $20 },
    StoredRoomBackground4BppTileDFFDE0: { region: "StoredRoomBackground4BppTileDFFDE0", offset: $0120, size: $20 },
    StoredRoomBackground4BppTileDFFE00: { region: "StoredRoomBackground4BppTileDFFE00", offset: $0140, size: $20 },
    StoredRoomBackground4BppTileDFFE20: { region: "StoredRoomBackground4BppTileDFFE20", offset: $0160, size: $20 },
    StoredRoomBackground4BppTileDFFE40: { region: "StoredRoomBackground4BppTileDFFE40", offset: $0180, size: $20 },
    StoredRoomBackground4BppTileDFFE60: { region: "StoredRoomBackground4BppTileDFFE60", offset: $01A0, size: $20 },
    StoredRoomBackground4BppTileDFFE80: { region: "StoredRoomBackground4BppTileDFFE80", offset: $01C0, size: $20 },
    StoredRoomBackground4BppTileDFFEA0: { region: "StoredRoomBackground4BppTileDFFEA0", offset: $01E0, size: $20 },
    StoredRoomBackground4BppTileDFFEC0: { region: "StoredRoomBackground4BppTileDFFEC0", offset: $0200, size: $20 },
    StoredRoomBackground4BppTileDFFEE0: { region: "StoredRoomBackground4BppTileDFFEE0", offset: $0220, size: $20 },
    StoredRoomBackground4BppTileDFFF00: { region: "StoredRoomBackground4BppTileDFFF00", offset: $0240, size: $20 },
    StoredRoomBackground4BppTileDFFF20: { region: "StoredRoomBackground4BppTileDFFF20", offset: $0260, size: $20 }
  })

; Five direct 4bpp tiles used by room graphics set $03. Six older 3bpp slots start at byte $10.
; Room $024, BG palette row 1 at $CCADF0.
RoomSet03Direct4BppTileLowPlanes:
  includeAsset("../assets/images/background-tiles/room-set-03-direct-tail.png", "snes.tile.4bpp", layout: { tileOrder: "row-major" }, palette: "embedded", symbols: {
    StoredBackground3BppTileCopy125: { region: "StoredBackground3BppTileCopy125", offset: $0010, size: $18 },
    StoredBackground3BppTileCopy126: { region: "StoredBackground3BppTileCopy126", offset: $0028, size: $18 },
    StoredBackground3BppTileCopy127: { region: "StoredBackground3BppTileCopy127", offset: $0040, size: $18 },
    StoredBackground3BppTileCopy128: { region: "StoredBackground3BppTileCopy128", offset: $0058, size: $18 },
    StoredBackground3BppTileCopy129: { region: "StoredBackground3BppTileCopy129", offset: $0070, size: $18 },
    StoredBackground3BppTileCopy12A: { region: "StoredBackground3BppTileCopy12A", offset: $0088, size: $18 }
  })

; The room DMA splits after this final bank tile and resumes at the $E00000 mirror.
; The room DMA splits here after the final physical tile. The remainder starts at the E00000 mirror.
RoomDirect4BppBankEndTile:
; Room $01C, BG palette row 3 at $CC99AA.
  includeAsset("../assets/images/background-tiles/4bpp-dfffe0.png", "snes.tile.4bpp", layout: { tileOrder: "row-major" }, palette: "embedded")
