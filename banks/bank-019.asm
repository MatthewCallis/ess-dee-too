; Generated bank 019.

org $D90000

PolterChairFrameTileStrip:
  includeAsset("../assets/images/enemy/polter-chair-frames.png", "som.sprite.frames", layout: "../assets/images/enemy/polter-chair-frames.layout.json", palettes: "../assets/palettes/rom-palettes.json")

MushboomFrameTilesPart1:
  includeAsset("../assets/images/enemy/mushboom-frames.png", "som.sprite.frames", layout: "../assets/images/enemy/mushboom-frames.layout.json", palettes: "../assets/palettes/rom-palettes.json", symbols: {
    MushboomFrameTilesPart2: { region: "MushboomFrameReferencedTilesAtD912C0", offset: $0DC0, size: $480 }
  })

MimicBoxFrameTileStrip:
  includeAsset("../assets/images/enemy/mimic-box-frames.png", "som.sprite.frames", layout: "../assets/images/enemy/mimic-box-frames.layout.json", palettes: "../assets/palettes/rom-palettes.json")

PebblerFrameTileStrip:
  includeAsset("../assets/images/enemy/pebbler-frames.png", "som.sprite.frames", layout: "../assets/images/enemy/pebbler-frames.layout.json", segment: "pebbler-tiles", palettes: "../assets/palettes/rom-palettes.json")

DarkNinjaFrameTileStrip:
  includeAsset("../assets/images/enemy/dark-ninja-frames.png", "som.sprite.frames", layout: "../assets/images/enemy/dark-ninja-frames.layout.json", palettes: "../assets/palettes/rom-palettes.json")

ChobinHoodFrameTileStripPart1:
  includeAsset("../assets/images/enemy/chobin-hood-frames.png", "som.sprite.frames", layout: "../assets/images/enemy/chobin-hood-frames.layout.json", segment: "chobin-hood-tiles-1", palettes: "../assets/palettes/rom-palettes.json")

PumpkinBombFrameTileStrip:
  includeAsset("../assets/images/enemy/pumpkin-bomb-frames.png", "som.sprite.frames", layout: "../assets/images/enemy/pumpkin-bomb-frames.layout.json", segment: "pumpkin-bomb-tiles", palettes: "../assets/palettes/rom-palettes.json")

  includeAsset("../assets/images/enemy/rabite-frames.png", "som.sprite.frames", layout: "../assets/images/enemy/rabite-frames.layout.json", palettes: "../assets/palettes/rom-palettes.json", symbols: { RabiteBodyGraphicsBase: { region: "RabiteBodyGraphicsBase", offset: 0, size: 0 } })

ToughMonsterDeathFrameTileStrip:
  includeAsset("../assets/images/objects/tough-monster-death-frames.png", "som.sprite.frames", layout: "../assets/images/objects/tough-monster-death-frames.layout.json", segment: "entity-fd-tiles", palettes: "../assets/palettes/rom-palettes.json")

PumpkinBombExplosionFrameTileStrip:
  includeAsset("../assets/images/objects/pumpkin-bomb-explosion-frames.png", "som.sprite.frames", layout: "../assets/images/objects/pumpkin-bomb-explosion-frames.layout.json", segment: "entity-fe-tiles", palettes: "../assets/palettes/rom-palettes.json")

; Beast Death retains its first blank. The separate $FE actor view begins at $D97DC0.
BeastDeathFrameTiles:
  includeAsset("../assets/images/objects/beast-death-frames.png", "som.sprite.frames", layout: "../assets/images/objects/beast-death-frames.layout.json", palettes: "../assets/palettes/rom-palettes.json", symbols: {
    BeastDeathBlankBodyTile: { region: "BeastDeathBlankBodyTile", offset: $0560, size: $20 }
  })

; Tough Monster Death actor $FE reads this blank before the folded boss sine table.
ActorFeBodyGraphicsTile:
  includeAsset("../assets/images/enemy/tough-monster-death-blank-d97dc0.png", "snes.tile.4bpp")
  ; Ring projection indexes all 256 magnitudes. The boss reader uses the first 246 and supplies its
  ; own peak.
  ; Stored ROM field verified against its original reader or independently bounded layout.
  ; Stored ROM field verified against its original reader or independently bounded layout.
  includeAsset("../assets/waves/boss-quarter.json", "som.wave", table: "ring", anchors: { bossLookahead: $F6, crest: $F7 }, symbols: { BossSineQuarterWaveWordLookahead: "bossLookahead", StoredBossSineQuarterWaveCrestBytes: "crest" })

; Stored ROM field verified against its original reader or independently bounded layout.
ActorFeFfSharedBodyGraphicsTile:
  ; Actors $FE and $FF share this tile after the sine table and before the next body tile.
  includeAsset("../assets/images/enemy/shared-body-tile-d97ee0.png", "snes.tile.4bpp", symbols: {
    BossTerrainExtents: { region: "BossTerrainExtents", offset: $0005, size: 0 }
  })

ToughMonsterDeathBodyTile:
  includeAsset("../assets/images/objects/tough-monster-death-body-tile-d97f00.png", "snes.tile.4bpp", symbols: {
    BossPartyExtents: { region: "BossPartyExtents", offset: $0009, size: 0 }
  })

ToughMonsterDeathBodyTileLowPlanes:
  db $06, $FF, $FF, $C0, $60, $60, $30, $30, $20, $0C, $04, $30, $06

; Four masks for the ninth X bit, shared with the end of the stored tile planes.
BossOamPackedXHighMasks:
  db $01, $04, $10

ToughMonsterDeathBodyTileHighPlanePrefix:
  db $40

; Four masks for the large-size bit, indexed by the same sprite number modulo four.
BossOamPackedSizeMasks:
  db $02, $08, $20, $80

dataStructs BossCacheTileNumbers
  ; First primary cache slot
  [0] = { tile_number = $000A }
  [1] = { tile_number = $000C }
  [2] = { tile_number = $000E }
  [3] = { tile_number = $0020 }
  [4] = { tile_number = $0022 }
  [5] = { tile_number = $0024 }
  [6] = { tile_number = $0026 }
  [7] = { tile_number = $0028 }
  [8] = { tile_number = $002A }
  [9] = { tile_number = $002C }
  [10] = { tile_number = $002E }
  [11] = { tile_number = $0040 }
  [12] = { tile_number = $0042 }
  [13] = { tile_number = $0044 }
  [14] = { tile_number = $0046 }
  [15] = { tile_number = $0048 }
  [16] = { tile_number = $004A }
  [17] = { tile_number = $004C }
  [18] = { tile_number = $004E }
  [19] = { tile_number = $0060 }
  [20] = { tile_number = $0062 }
  [21] = { tile_number = $0064 }
  [22] = { tile_number = $0066 }
  [23] = { tile_number = $0068 }
  [24] = { tile_number = $006A }
  [25] = { tile_number = $006C }
  [26] = { tile_number = $006E }
  [27] = { tile_number = $0080 }
  [28] = { tile_number = $0082 }
  [29] = { tile_number = $0084 }
  [30] = { tile_number = $0086 }
  [31] = { tile_number = $0088 }
  [32] = { tile_number = $008A }
  [33] = { tile_number = $008C }
  [34] = { tile_number = $008E }
  [35] = { tile_number = $00A0 }
  [36] = { tile_number = $00A2 }
  [37] = { tile_number = $00A4 }
  [38] = { tile_number = $00A6 }
  [39] = { tile_number = $00A8 }
  [40] = { tile_number = $00AA }
  [41] = { tile_number = $00AC }
  [42] = { tile_number = $00AE }
  [43] = { tile_number = $00C0 }
  [44] = { tile_number = $00C2 }
  [45] = { tile_number = $00C4 }
  [46] = { tile_number = $00C6 }
  [47] = { tile_number = $00C8 }
  ; First secondary cache slot
  [48] = { tile_number = $00CA }
  [49] = { tile_number = $00CC }
  [50] = { tile_number = $00CE }
  [51] = { tile_number = $00E0 }
  [52] = { tile_number = $00E2 }
  [53] = { tile_number = $00E4 }
  [54] = { tile_number = $00E6 }
  [55] = { tile_number = $00E8 }
  [56] = { tile_number = $00EA }
  [57] = { tile_number = $00EC }
  [58] = { tile_number = $00EE }
  [59] = { tile_number = $0100 }
  [60] = { tile_number = $0102 }
  [61] = { tile_number = $0104 }
  [62] = { tile_number = $0106 }
  [63] = { tile_number = $0108 }
  [64] = { tile_number = $010A }
  [65] = { tile_number = $010C }
  [66] = { tile_number = $010E }
  [67] = { tile_number = $0120 }
  [68] = { tile_number = $0122 }
  [69] = { tile_number = $0124 }
  [70] = { tile_number = $0126 }
  [71] = { tile_number = $0128 }
  [72] = { tile_number = $012A }
  [73] = { tile_number = $012C }
  [74] = { tile_number = $012E }
  [75] = { tile_number = $0140 }
  [76] = { tile_number = $0142 }
endDataStructs

BossCacheIndexToPotosTileZeroFill:
  fillWith($00, $0011)

; Shared transparent actor slot after the boss cache index and alignment bytes.
; Rabite model graphics selected by native frame $D33D20.
PotosActorSharedBlankTile:
  includeAsset("../assets/images/npc/potos-actor-blank-d97fe0.png", "snes.tile.4bpp")

WaterThugFrameTileStrip:
  includeAsset("../assets/images/enemy/water-thug-frames.png", "som.sprite.frames", layout: "../assets/images/enemy/water-thug-frames.layout.json", segment: "water-thug-tiles", palettes: "../assets/palettes/rom-palettes.json")

SandStingerFrameTileStrip:
  includeAsset("../assets/images/enemy/sand-stinger-frames.png", "som.sprite.frames", layout: "../assets/images/enemy/sand-stinger-frames.layout.json", segment: "sand-stinger-tiles", palettes: "../assets/palettes/rom-palettes.json")

SpiderLegsFrameTileStrip:
  includeAsset("../assets/images/enemy/spider-legs-frames.png", "som.sprite.frames", layout: "../assets/images/enemy/spider-legs-frames.layout.json", segment: "spider-legs-tiles", palettes: "../assets/palettes/rom-palettes.json")

ImpFrameTileStrip:
  includeAsset("../assets/images/enemy/imp-frames.png", "som.sprite.frames", layout: "../assets/images/enemy/imp-frames.layout.json", palettes: "../assets/palettes/rom-palettes.json")

; Four stored blanks complete the Shellblast allocation before Chess Knight.
ShellblastFrameTileStrip:
  includeAsset("../assets/images/enemy/shellblast-frames.png", "som.sprite.frames", layout: "../assets/images/enemy/shellblast-frames.layout.json", palettes: "../assets/palettes/rom-palettes.json", symbols: {
    SharedShellblastBlankTiles: { region: "SharedShellblastStoredZeroTilePositionsD9B400", offset: $0B80, size: $80 }
  })

ChessKnightFrameTileStrip:
  includeAsset("../assets/images/enemy/chess-knight-frames.png", "som.sprite.frames", layout: "../assets/images/enemy/chess-knight-frames.layout.json", segment: "chess-knight-tiles", palettes: "../assets/palettes/rom-palettes.json")

; The native atlas retains this tile as source-only; no retained frame block references it.
WerewolfFrameTilesPart1:
  includeAsset("../assets/images/enemy/werewolf-frames.png", "som.sprite.frames", layout: "../assets/images/enemy/werewolf-frames.layout.json", palettes: "../assets/palettes/rom-palettes.json", symbols: {
    WerewolfSourceOnlyPoseTiles: { region: "WerewolfSourceOnlyPoseTilesAtD9CF80", offset: $1700, size: $80 },
    WerewolfSourceOnlyPoseTile: { region: "WerewolfSourceOnlyPoseTileAtD9D000", offset: $1780, size: $20 },
    WerewolfFrameTilesPart2: { region: "WerewolfFrameReferencedTilesAtD9D020", offset: $17A0, size: $3A0 }
  })

HowlerFrameTileStrip:
  includeAsset("../assets/images/enemy/howler-frames.png", "som.sprite.frames", layout: "../assets/images/enemy/howler-frames.layout.json", palettes: "../assets/palettes/rom-palettes.json")

ZombieFrameTileStrip:
  includeAsset("../assets/images/enemy/zombie-frames.png", "som.sprite.frames", layout: "../assets/images/enemy/zombie-frames.layout.json", segment: "zombie-tiles", palettes: "../assets/palettes/rom-palettes.json")

CrystalOrbFrameTileStrip:
  includeAsset("../assets/images/enemy/crystal-orb-frames.png", "som.sprite.frames", layout: "../assets/images/enemy/crystal-orb-frames.layout.json", segment: "crystal-orb-tiles", palettes: "../assets/palettes/rom-palettes.json")

OrdinaryDeathF9FrameTileStrip:
  includeAsset("../assets/images/enemy/ordinary-death-f9-frames.png", "som.sprite.frames", layout: "../assets/images/enemy/ordinary-death-f9-frames.layout.json", palettes: "../assets/palettes/rom-palettes.json", segment: "ordinary-death-f9-tiles")

; Mask the angle to ten bits. Its high two bits select the quadrant; the low byte indexes the D97DE0
; quarter-wave table. Components are the high byte of table[index]*radius; complementary index zero
; returns radius exactly. Quadrants exchange and negate components, then add the word center. Return
; Y=X coordinate and A=Y coordinate; radius is a byte.
RingMenu_ProjectQuarterWave:
  REP #$30
  LDA.w RingProjectionWork.angle
  AND.w #RING_PROJECTION_ANGLE_MASK
  PHA
  AND.w #$00FF
  TAY
  PLA
  XBA
  AND.w #$00FF
  BNE RingProjection_TestSecondQuadrant
  JSR.w (RingProjection_ScaleTableComponent & $FFFF)
  JSR.w (RingProjection_AddHorizontalComponent & $FFFF)
  JSR.w (RingProjection_ScaleComplementaryComponent & $FFFF)
  BRA RingProjection_NegateVerticalComponent

; Decrement the quadrant selector and use the second-quadrant scaling/sign sequence when it reaches
; zero; later quadrants continue through the next test.
RingProjection_TestSecondQuadrant:
  DEC
  BNE RingProjection_TestThirdQuadrant
  JSR.w (RingProjection_ScaleComplementaryComponent & $FFFF)
  JSR.w (RingProjection_AddHorizontalComponent & $FFFF)
  JSR.w (RingProjection_ScaleTableComponent & $FFFF)
  BRA RingProjection_AddOriginAndReturnCoordinates

; Decrement the remaining quadrant selector and use the third-quadrant scaling/sign sequence at
; zero; otherwise use the final-quadrant path.
RingProjection_TestThirdQuadrant:
  DEC
  BNE RingProjection_ProjectFinalQuadrant
  JSR.w (RingProjection_ScaleTableComponent & $FFFF)
  JSR.w (RingProjection_SubtractHorizontalComponent & $FFFF)
  JSR.w (RingProjection_ScaleComplementaryComponent & $FFFF)
  BRA RingProjection_AddOriginAndReturnCoordinates

; Scale the complementary component for horizontal subtraction, scale the table component and negate
; the vertical result before adding the projection origin.
RingProjection_ProjectFinalQuadrant:
  JSR.w (RingProjection_ScaleComplementaryComponent & $FFFF)
  JSR.w (RingProjection_SubtractHorizontalComponent & $FFFF)
  JSR.w (RingProjection_ScaleTableComponent & $FFFF)

; Negate the scaled vertical component with word complement/increment before adding the Y origin.
RingProjection_NegateVerticalComponent:
  EOR.w #$FFFF
  INC

; Add the staged Y origin to the signed vertical component and return staged horizontal coordinate
; in Y with vertical coordinate in A.
RingProjection_AddOriginAndReturnCoordinates:
  CLC
  ADC.w RAM_RING_MENU_WORK_6C & $FFFF
  LDY.w RAM_RING_MENU_WORK_6A & $FFFF
  RTL

; Requires M16. Negate A with two-complement word arithmetic, then fall through D9FC54 to add it to
; horizontal work word 186A and store the updated word. Preserve X/Y. This is one quadrant helper
; within the projection routine, not an independent whole-ring constructor.
RingProjection_SubtractHorizontalComponent:
  EOR.w #$FFFF
  INC

; Requires M16. Add input component A to horizontal work word 186A with clear carry, store the
; wrapped sum and return it in A. Preserve X/Y. D9FC50 reaches this same consumer after negating its
; component.
RingProjection_AddHorizontalComponent:
  CLC
  ADC.w RAM_RING_MENU_WORK_6A & $FFFF
  STA.w RAM_RING_MENU_WORK_6A & $FFFF
  RTS

; Requires M16 and angular residual word Y. For Y=0 return zero-extended radius byte 186E directly.
; Otherwise use the low byte of -Y as D97DE0 table index and return the high byte of
; table_byte*radius via hardware multiply, zero-extended to a word. Finish M16. The direct-radius
; endpoint differs from the table path, which clobbers X.
RingProjection_ScaleComplementaryComponent:
  TYA
  ORA.w #$0000
  BEQ RingProjection_ReturnFullRadiusAtEndpoint
  EOR.w #$FFFF
  INC
  AND.w #$00FF
  TAX
  BRA RingProjection_MultiplyRadiusByTableFactor

; Return the low-byte radius directly for the complementary quarter-wave endpoint instead of
; multiplying by an eight-bit table factor.
RingProjection_ReturnFullRadiusAtEndpoint:
  LDA.w RingProjectionWork.radius
  AND.w #$00FF
  RTS

; Requires M16 and angular residual Y. Copy Y to X, select M8, multiply D97DE0[X] by radius byte
; 186E through hardware and return the high product byte zero-extended. Finish M16. The caller
; establishes the angular range; this helper does not mask X to a byte before indexing the table.
RingProjection_ScaleTableComponent:
  TYX

; Multiply the ROM quarter-wave factor by the radius byte using WRMPY, wait four NOPs and return the
; high product byte zero-extended.
RingProjection_MultiplyRadiusByTableFactor:
  SEP #$20
  LDA.l BossSineQuarterWave,x
  STA.w WRMPYA
  LDA.w RingProjectionWork.radius
  STA.w WRMPYB
  NOP
  NOP
  NOP
  NOP
  LDA.w RDMPYH
  REP #$20
  AND.w #$00FF
  RTS

; Select M8/X16. Mode 0 scans the 36 armor bytes at CC24..CC47; mode 2 scans those bytes plus the 12
; item slots through CC53. Other modes return low A=1 without reading inventory. A byte below FE is
; available; a span containing only FE/FF returns low A=0. Z reflects that result and A high is
; retained. Availability is not a later transaction/sellability test. The helper leaves mode
; unchanged, so callers that invoke it before assigning sell mode use the inherited mode.
RingMenu_TestSelectableInventoryForMode:
  REP #$30
  SEP #$20
  LDA.w RAM_RING_MENU_MODE & $FFFF
  BEQ RingMenu_SelectArmorOnlyAvailabilitySpan
  CMP.b #RING_SELL_MODE
  BNE RingMenu_ReturnInventoryAvailable
  LDY.w #$0000
  BRA RingMenu_BeginInventoryAvailabilityScan

; Start the availability countdown at one twelve-byte category so the common upper bound scans only
; the three armor categories. Selling starts at zero and includes the item category as well.
RingMenu_SelectArmorOnlyAvailabilitySpan:
  LDY.w #RING_ITEM_INVENTORY_COUNT

; Select inventory offset 24 hex, immediately after the three player-name slots. The mode-dependent
; countdown controls a 36-byte armor or 48-byte armor-plus-items scan.
RingMenu_BeginInventoryAvailabilityScan:
  LDX.w #$0024

; Return available on the first code below FE. Otherwise advance the physical inventory offset and
; bounded category countdown until the selected span is exhausted.
RingMenu_TestNextInventoryAvailabilityByte:
  LDA.l RAM_CHARACTER_NAMES,x
  CMP.b #RING_INVENTORY_SPECIAL_ID_BOUNDARY
  BCC RingMenu_ReturnInventoryAvailable
  INX
  INY
  CPY.w #(4 * RING_ITEM_INVENTORY_COUNT)
  BCC RingMenu_TestNextInventoryAvailabilityByte

; Internal exhausted-inventory continuation. Return low A=0 with Z set under M8/X16, retaining A
; high. The preceding scan has consumed the complete mode-selected armor or armor-plus-items span
; without finding a byte below FE.
RingMenu_ReturnInventoryUnavailable:
  LDA.b #$00
  RTL

; Return byte value one for an admitted mode or selectable inventory byte. The exhausted-span zero
; result uses a separate continuation.
RingMenu_ReturnInventoryAvailable:
  LDA.b #$01
  RTL

; Near-call D9FCC1 and return long. The near routine applies shop-upgrade, selected-actor condition,
; category and weapon-owner restrictions by ORing bit 4000 into icon-list words. It does not clear
; previously set disable bits; callers construct or refresh the list first.
RingMenu_UpdateEntryDisableFlagsLong:
  JSR.w (RingMenu_UpdateEntryDisableFlags & $FFFF)
  RTL

; Select M16/X16, then inspect ring mode in M8. Upgrade mode 3 visits eight available weapon slots
; and disables entries at rank >=8 or rank >=matching weapon-orb count. Other modes inspect
; selected-actor status, category masks, overlay gates, Mana-Magic timer and weapon-owner action
; state, dispatching by 4*category with no range clamp. Restrictions OR 4000 into list words 18A0;
; no bit clear occurs. The static table/alternative guards retain the complete native dispatch and
; distinct category-2 handling; callers own valid category and list initialization.
RingMenu_UpdateEntryDisableFlags:
  REP #$30
  SEP #$20
  LDA.w RAM_RING_MENU_MODE & $FFFF
  CMP.b #$03
  BNE RingUseFilter_DispatchCategory

; Scan all eight weapon inventory slots. For each nonempty slot, mark its menu entry unavailable
; when the forged rank is at the maximum or has caught up with orb power. Only occupied entries
; advance the menu-entry cursor.
Forge_MarkUnavailableWeapons:
  LDX.w #$0000
  TXY

; Skip empty weapon slots. Occupied weapons are disabled when forged rank is maximal or has reached
; available orb power; advance output only for occupied slots.
Forge_TestNextOccupiedWeaponAvailability:
  LDA.l RAM_WEAPON_RANKS_AND_OWNERS,x
  CMP.b #RING_EMPTY_INVENTORY_BYTE
  BEQ Forge_AdvancePhysicalWeaponSlot
  LDA.l RAM_WEAPON_LEVELS,x
  CMP.b #FORGE_MAX_WEAPON_RANK
  BCS Forge_DisableUnavailableWeaponEntry
  CMP.l RAM_WEAPON_POWER_LEVELS,x
  BCC Forge_AdvanceVisibleWeaponCursor

; Disable the current visible weapon entry after its rank/orb predicate rejects further forging.
Forge_DisableUnavailableWeaponEntry:
  JSR.w (RingMenu_DisableEntryAtCursor & $FFFF)

; Advance one icon-word cursor for an occupied weapon, then advance the physical weapon inventory
; cursor.
Forge_AdvanceVisibleWeaponCursor:
  INY
  INY

; Advance the physical slot without adding an icon for a hole, repeating until the bounded weapon
; inventory is exhausted.
Forge_AdvancePhysicalWeaponSlot:
  INX
  CPX.w #RING_WEAPON_INVENTORY_COUNT
  BCC Forge_TestNextOccupiedWeaponAvailability
  RTS

; Read the selected actor's secondary status through the stats pointer. Bit 04 disables all sixteen
; entries; otherwise index the interleaved category handler/status-mask table with category*4 and
; tail-dispatch its near handler. Requires DB 7E and a valid category; the dispatcher supplies no
; category clamp.
RingUseFilter_DispatchCategory:
  REP #$30
  LDA.w RAM_RING_MENU_ACTOR_STATS_POINTER & $FFFF
  TAX
  SEP #$20
  LDA.l RING_STATS_SECONDARY_STATUS_INDEXED_BASE,x
  BIT.b #$04
  BNE RingUseFilter_MarkAllEntriesBlocked
  REP #$30
  LDA.w RAM_RING_MENU_CATEGORY & $FFFF
  AND.w #$00FF
  ASL
  ASL
  TAX
  JMP (RingCategoryUseFilters[0].handler_offset & $FFFF,x)

dataStructs RingCategoryUseFilters
  ; Items
  [0] = { handler_offset = (RingUseFilter_CheckCategoryStatusMask & $FFFF), status_mask = $C170 }
  ; Magic
  [1] = { handler_offset = (RingUseFilter_CheckActorMotionThenStatus & $FFFF), status_mask = $D1F0 }
  ; System options
  [2] = { handler_offset = (RingUseFilter_CheckCategoryStatusMask & $FFFF), status_mask = $FFFF }
  ; Weapons
  [3] = { handler_offset = (RingUseFilter_CheckCategoryStatusMask & $FFFF), status_mask = $D770 }
  ; Head armor
  [4] = { handler_offset = (RingUseFilter_ReturnAfterCategoryCheck & $FFFF), status_mask = $D778 }
  ; Body armor
  [5] = { handler_offset = (RingUseFilter_ReturnAfterCategoryCheck & $FFFF), status_mask = $D778 }
  ; Arm armor
  [6] = { handler_offset = (RingUseFilter_ReturnAfterCategoryCheck & $FFFF), status_mask = $D778 }
endDataStructs

; Preserve X while deriving actor base from the stats pointer minus 0180 and reading actor +60 low
; byte. Exact 40 or a value with no E0 bits enters the shared category status-mask filter. Other
; states take the blocked filter path, whose ring mode 2 handling is separate. Requires DB7E and the
; category record offset X; this is permission filtering, not an actor-motion update.
RingUseFilter_CheckActorMotionThenStatus:
  REP #$30
  PHX
  LDA.w RAM_RING_MENU_ACTOR_STATS_POINTER & $FFFF
  SEC
  SBC.w #RING_STATS_TO_ACTOR_BIAS
  TAX
  SEP #$20
  LDA.l RING_ACTOR_OVERLAY_INDEXED_BASE,x
  PLX
  CMP.b #$40
  BEQ RingUseFilter_CheckCategoryStatusMask
  BIT.b #$E0
  BNE RingUseFilter_HandleBlockedActor

; Preserve the category record offset X while reading the actor status word at stats_pointer +10.
; AND with the per-category word D9FD12+X. Nonzero takes the blocked filter path. An admitted
; non-weapon category returns through D9FDFC; weapon category 3 enters its additional mana-magic
; filter. The blocked path clears/disables the sixteen icon entries unless ring mode 2 selects its
; alternate handler. Requires DB7E/M16/X16; the interleaved dispatch/status-mask table uses
; four-byte category records.
RingUseFilter_CheckCategoryStatusMask:
  REP #$30
  PHX
  LDX.w RAM_RING_MENU_ACTOR_STATS_POINTER & $FFFF
  LDA.l RING_ACTOR_STATS_STATUS_INDEXED_BASE,x
  STA.w RAM_RING_MENU_WORK_20 & $FFFF
  PLX
  LDA.l RingCategoryUseFilters.status_mask,x
  AND.w RAM_RING_MENU_WORK_20 & $FFFF
  BNE RingUseFilter_HandleBlockedActor
  SEP #$20
  LDA.w RAM_RING_MENU_CATEGORY & $FFFF
  CMP.b #$03
  BEQ RingUseFilter_FilterWeaponEntries
  JMP.w (RingUseFilter_ReturnAfterCategoryCheck & $FFFF)

; Internal blocked-actor path. Ring category 2 selects its alternate filter; other categories
; continue by marking all sixteen entries blocked. Requires DB=$7E and 16-bit indexes.
RingUseFilter_HandleBlockedActor:
  SEP #$20
  LDA.w RAM_RING_MENU_CATEGORY & $FFFF
  DEC
  DEC
  BEQ RingMenu_DisableMaskedEntries

; Internal blocked-entry loop. Force 16-bit accumulator/indexes, then OR $4000 into each of sixteen
; ring-entry flag words through the shared helper. Requires DB=$7E; returns near.
RingUseFilter_MarkAllEntriesBlocked:
  REP #$30
  LDX.w #$0000

; Disable successive metadata words across the full 20-byte, sixteen-entry flag array.
RingUseFilter_DisableNextMetadataEntry:
  JSR.w (RingMenu_DisableEntryByOffset & $FFFF)
  INX
  INX
  CPX.w #RING_ENTRY_FLAGS_BYTES
  BCC RingUseFilter_DisableNextMetadataEntry
  RTS

; Internal weapon-category filter. Scan eight weapon bytes with a separate occupied-entry cursor.
; The paired Mana Magic timer gate restricts weapon switching by selected actor and weapon slot;
; afterward, occupied owner-tagged weapons are disabled when their owner's action flags are nonzero.
; Empty slots do not advance the entry cursor. Return near; raw owner bits select the party actor
; through the native stride arithmetic.
RingUseFilter_FilterWeaponEntries:
  REP #$30
  LDX.w #$0000
  TXY

; Check the girl mana-magic timer before the separately gated weapon scan. Admitted timer paths
; continue to packed owner/action-state filtering.
RingUseFilter_TestNextWeaponAgainstManaMagic:
  SEP #$20
  LDA.l RAM_GIRL_MANA_MAGIC_TIMER
  BEQ RingUseFilter_TestWeaponOwnerActionState

  LDA.l RAM_GIRL_MANA_MAGIC_TIMER
  BEQ RingUseFilter_TestWeaponOwnerActionState
  LDA.w (RAM_RING_MENU_ACTOR_INDEX & $FFFF)
  BNE RingUseFilter_CheckSwordAvailabilityDuringManaMagic
  CPX.w #$0001
  BEQ RingUseFilter_TestWeaponOwnerActionState
  BRA RingUseFilter_DisableVisibleWeaponEntry

; While Mana Magic is active, the other actors skip an empty sword slot and disable an occupied one.
RingUseFilter_CheckSwordAvailabilityDuringManaMagic:
  CPX.w #$0001
  BNE RingUseFilter_TestWeaponOwnerActionState
  LDA.l RAM_WEAPON_RANKS_AND_OWNERS,x
  CMP.b #RING_EMPTY_INVENTORY_BYTE
  BEQ RingUseFilter_AdvancePhysicalWeaponSlot
  BRA RingUseFilter_DisableVisibleWeaponEntry

; Skip FF holes, admit unowned weapons and derive the owning actor for owned weapons. A nonzero
; owner action_flags byte disables the current visible entry.
RingUseFilter_TestWeaponOwnerActionState:
  SEP #$20
  LDA.l RAM_WEAPON_RANKS_AND_OWNERS,x
  CMP.b #RING_EMPTY_INVENTORY_BYTE
  BEQ RingUseFilter_AdvancePhysicalWeaponSlot
  AND.b #$C0
  BEQ RingUseFilter_AdvanceVisibleWeaponEntry
  PHX
  REP #$20
  AND.w #$00FF
  ASL
  ASL
  SEC
  SBC.w #RING_WEAPON_OWNER_BIAS
  ASL
  TAX
  SEP #$20
  LDA.l Characters[0].action_flags,x
  PLX
  CMP.b #$00
  BEQ RingUseFilter_AdvanceVisibleWeaponEntry

RingUseFilter_DisableVisibleWeaponEntry:
  JSR.w (RingMenu_DisableEntryAtCursor & $FFFF)

; Advance the visible icon-word cursor for an occupied weapon before moving to the next physical
; slot.
RingUseFilter_AdvanceVisibleWeaponEntry:
  INY
  INY

; Advance the physical weapon slot and repeat the timer/owner filter while the inventory bound
; admits another slot.
RingUseFilter_AdvancePhysicalWeaponSlot:
  INX
  CPX.w #RING_WEAPON_INVENTORY_COUNT
  BCC RingUseFilter_TestNextWeaponAgainstManaMagic
  RTS

; Force word accumulator/index widths, scan seven word masks and disable the matching entry whenever
; its mask intersects shared ring word 1820. The low-level entry metadata helper preserves unrelated
; flags. Mask bit meanings belong to the caller's state domain; these words are not seven
; independent single-bit flags.
RingMenu_DisableMaskedEntries:
  REP #$30
  LDX.w #$0000

; Intersect the next independent ROM mask with caller work word 1820; a nonzero result disables that
; entry. Seven mask words are tested.
RingUseFilter_TestNextEntryDisableMask:
  LDA.l RingEntryDisableMasks[0].mask,x
  AND.w RAM_RING_MENU_WORK_20 & $FFFF
  BEQ RingUseFilter_AdvanceDisableMaskCursor
  JSR.w (RingMenu_DisableEntryByOffset & $FFFF)

; Advance one mask/metadata word and repeat until the seven-word table extent is consumed.
RingUseFilter_AdvanceDisableMaskCursor:
  INX
  INX
  CPX.w #bytesof(RingEntryDisableMasks)
  BCC RingUseFilter_TestNextEntryDisableMask

RingUseFilter_ReturnAfterCategoryCheck:
  RTS

; Preserve X/P, force M16/X16, copy entry-byte cursor Y into X and set the entry-disabled flag
; through the shared helper. Restore X/P and return near. Y is unchanged and DB must select the
; ring-menu state.
RingMenu_DisableEntryAtCursor:
  PHX
  PHP
  REP #$30
  TYX
  JSR.w (RingMenu_DisableEntryByOffset & $FFFF)
  PLP
  PLX
  RTS

; Requires M16/X16 and DB 7E. OR the entry-disabled flag 4000 into the ring metadata word at byte
; displacement X. Preserve X/Y and unrelated metadata bits; return near.
RingMenu_DisableEntryByOffset:
  LDA.w RAM_RING_MENU_ENTRY_FLAGS & $FFFF,x
  ORA.w #RING_ENTRY_DISABLED_FLAG
  STA.w RAM_RING_MENU_ENTRY_FLAGS & $FFFF,x
  RTS

dataStructs RingEntryDisableMasks
  ; Disable entry 0 when any bit in $D778 is set in the caller word.
  [0] = { mask = $D778 }
  ; Disable entry 1 when any bit in $D778 is set in the caller word.
  [1] = { mask = $D778 }
  ; Disable entry 2 when bit 15 is set in the caller word.
  [2] = { mask = $8000 }
  ; Disable entry 3 when bit 15 is set in the caller word.
  [3] = { mask = $8000 }
  ; Disable entry 4 when any bit in $D778 is set in the caller word.
  [4] = { mask = $D778 }
  ; Disable entry 5 when bit 15 is set in the caller word.
  [5] = { mask = $8000 }
  ; Disable entry 6 when bit 15 is set in the caller word.
  [6] = { mask = $8000 }
endDataStructs

; Bank-D9 shop and forge messages begin with a line break and clear-window command.
; The service stops at the zero byte after the glyphs.
  ; TextD9FE22[0]: ROM glyphs "Thank you!".
  includeAsset("../assets/text/water-seed/d9fe22-text-d9-fe22.txt", "som.dialogue.script", layout: "../assets/text/water-seed/d9fe22-text-d9-fe22.layout.json", symbols: { StoredMenuMessagePrefixByteD9FE21: "StoredMenuMessagePrefixByteD9FE21", StoredMenuMessageEndD9FE2C: "StoredMenuMessageEndD9FE2C" })

StoredMenuMessageOfferTooLowPrefix:
  includeAsset("../assets/text/post-playthrough/d9fe2f.txt", "som.dialogue.script", layout: "../assets/text/post-playthrough/d9fe2f.layout.json", symbols: { StoredMenuMessageOfferTooLowTextTerminator: "StoredMenuMessageOfferTooLowTextTerminator", StoredMenuMessageOfferTooLowText: "StoredMenuMessageOfferTooLowText" })
  ; TextD9FE4B[0]: ROM glyphs "You can't carry any more!".
  includeAsset("../assets/text/water-seed/d9fe4b-text-d9-fe4-b.txt", "som.dialogue.script", layout: "../assets/text/water-seed/d9fe4b-text-d9-fe4-b.layout.json", symbols: { StoredMenuMessagePrefixByteD9FE4A: "StoredMenuMessagePrefixByteD9FE4A", StoredMenuMessageEndD9FE64: "StoredMenuMessageEndD9FE64" })

StoredMenuMessageOfferDeclinedPrefix:
  includeAsset("../assets/text/post-playthrough/d9fe67.txt", "som.dialogue.script", layout: "../assets/text/post-playthrough/d9fe67.layout.json", symbols: { StoredMenuMessageOfferDeclinedTextTerminator: "StoredMenuMessageOfferDeclinedTextTerminator", StoredMenuMessageOfferDeclinedText: "StoredMenuMessageOfferDeclinedText" })
  ; TextD9FE80[0]: ROM glyphs "Okay! Let's forge it!".
  includeAsset("../assets/text/battle/d9fe80-text-d9-fe80.txt", "som.dialogue.script", layout: "../assets/text/battle/d9fe80-text-d9-fe80.layout.json", symbols: { StoredMenuMessagePrefixByteD9FE7F: "StoredMenuMessagePrefixByteD9FE7F", StoredMenuMessageEndD9FE95: "StoredMenuMessageEndD9FE95" })

StoredMenuMessageInsufficientMoneyPrefix:
  includeAsset("../assets/text/post-playthrough/d9fe98.txt", "som.dialogue.script", layout: "../assets/text/post-playthrough/d9fe98.layout.json", symbols: { StoredMenuMessageInsufficientMoneyTextTerminator: "StoredMenuMessageInsufficientMoneyTextTerminator", StoredMenuMessageInsufficientMoneyText: "StoredMenuMessageInsufficientMoneyText" })
  ; TextD9FEB7[0]: Consumed ROM glyphs "You need more Energy Orb!".
  includeAsset("../assets/text/desert-ship/d9feb7-text-d9-feb7.txt", "som.dialogue.script", layout: "../assets/text/desert-ship/d9feb7-text-d9-feb7.layout.json", symbols: { StoredMenuMessagePrefixByteD9FEB6: "StoredMenuMessagePrefixByteD9FEB6", StoredMenuMessageEndD9FED0: "StoredMenuMessageEndD9FED0" })

StoredMenuMessageWeaponFullyForgedPrefix:
  includeAsset("../assets/text/post-playthrough/d9fed3.txt", "som.dialogue.script", layout: "../assets/text/post-playthrough/d9fed3.layout.json", symbols: { StoredMenuMessageWeaponFullyForgedTextTerminator: "StoredMenuMessageWeaponFullyForgedTextTerminator", StoredMenuMessageWeaponFullyForgedText: "StoredMenuMessageWeaponFullyForgedText" })
  ; TextD9FEEE[0]: ROM glyphs "Okay?".
  includeAsset("../assets/text/battle/d9feee-text-d9-feee.txt", "som.dialogue.script", layout: "../assets/text/battle/d9feee-text-d9-feee.layout.json", symbols: { StoredMenuOkayQuestionPrefixByte: "StoredMenuOkayQuestionPrefixByte", StoredMenuOkayQuestionEnd: "StoredMenuOkayQuestionEnd" })

; Ten little-endian BGR555 grayscale words following the Okay? terminator.
StoredMenuGrayRampColor0:
  includeAsset("../assets/palettes/stored-menu-gray-ramp.json", "snes.palette.bgr555", symbols: {
    StoredMenuGrayRampColor1: { region: "color1", offset: $02, size: 2 },
    StoredMenuGrayRampColor2: { region: "color2", offset: $04, size: 2 },
    StoredMenuGrayRampColor3: { region: "color3", offset: $06, size: 2 },
    StoredMenuGrayRampColor4: { region: "color4", offset: $08, size: 2 },
    StoredMenuGrayRampColor5: { region: "color5", offset: $0A, size: 2 },
    StoredMenuGrayRampColor6: { region: "color6", offset: $0C, size: 2 },
    StoredMenuGrayRampColor7: { region: "color7", offset: $0E, size: 2 },
    StoredMenuGrayRampColor8: { region: "color8", offset: $10, size: 2 },
    StoredMenuGrayRampColor9: { region: "color9", offset: $12, size: 2 }
  })

; Sixteen 8-row glyphs indexed by the ring position diagnostic.
RingPositionHexGlyphRows:
StoredHexFontGlyph0 = RingPositionHexGlyphRows

  includeAsset("../assets/images/interface/stored-hex-font.png", "snes.tile.1bpp", symbols: {
    StoredHexFontGlyph1: { region: "glyph1", offset: $08, size: 8 },
    StoredHexFontGlyph2: { region: "glyph2", offset: $10, size: 8 },
    StoredHexFontGlyph3: { region: "glyph3", offset: $18, size: 8 },
    StoredHexFontGlyph4: { region: "glyph4", offset: $20, size: 8 },
    StoredHexFontGlyph5: { region: "glyph5", offset: $28, size: 8 },
    StoredHexFontGlyph6: { region: "glyph6", offset: $30, size: 8 },
    StoredHexFontGlyph7: { region: "glyph7", offset: $38, size: 8 },
    StoredHexFontGlyph8: { region: "glyph8", offset: $40, size: 8 },
    StoredHexFontGlyph9: { region: "glyph9", offset: $48, size: 8 },
    StoredHexFontGlyphA: { region: "glyphA", offset: $50, size: 8 },
    StoredHexFontGlyphB: { region: "glyphB", offset: $58, size: 8 },
    StoredHexFontGlyphC: { region: "glyphC", offset: $60, size: 8 },
    StoredHexFontGlyphD: { region: "glyphD", offset: $68, size: 8 },
    StoredHexFontGlyphE: { region: "glyphE", offset: $70, size: 8 },
    StoredHexFontGlyphF: { region: "glyphF", offset: $78, size: 8 }
  })

; Five final rows of glyph 5 and all rows of glyphs 6 through F.
StoredHexFontGlyph5TailCopy:
  includeAsset("../assets/images/interface/stored-hex-font.png", "snes.tile.1bpp", startByte: $2B, byteLength: $55, symbols: {
    StoredHexFontGlyph6Copy: { region: "glyph6", offset: $05, size: 8 },
    StoredHexFontGlyph7Copy: { region: "glyph7", offset: $0D, size: 8 },
    StoredHexFontGlyph8Copy: { region: "glyph8", offset: $15, size: 8 },
    StoredHexFontGlyph9Copy: { region: "glyph9", offset: $1D, size: 8 },
    StoredHexFontGlyphACopy: { region: "glyphA", offset: $25, size: 8 },
    StoredHexFontGlyphBCopy: { region: "glyphB", offset: $2D, size: 8 },
    StoredHexFontGlyphCCopy: { region: "glyphC", offset: $35, size: 8 },
    StoredHexFontGlyphDCopy: { region: "glyphD", offset: $3D, size: 8 },
    StoredHexFontGlyphECopy: { region: "glyphE", offset: $45, size: 8 },
    StoredHexFontGlyphFCopy: { region: "glyphF", offset: $4D, size: 8 }
  })

; The final three rows of glyph F occur once more before the shared blank body tile.
StoredHexFontGlyphFFinalRowSuffix:
  includeAsset("../assets/images/interface/stored-hex-font.png", "snes.tile.1bpp", startByte: $7D, byteLength: $03)

; The shared blank occupies the last complete tile in bank $D9.
SharedEnemyBlankBodyTile:
  includeAsset("../assets/images/enemy/shared-blank-d9ffe0.png", "snes.tile.4bpp")
