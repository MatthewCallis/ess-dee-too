; The loader selects a source base by depth and measures the low 13 bits in native tiles.
; An 8x8 tile stores eight bytes per plane. For 3bpp it copies the last plane and fills the fourth from bit 13 of the packed word.
function roomTwoPlaneRun(sheet) = ((sheet) - CaveRoomTwoPlaneTileDFE7E0) / (2 * 8)
function roomThreePlaneRun(sheet, tile, upperPlane) = (GRAPHICS_RUN_3BPP_BASE << 8) | ((upperPlane) << 13) | ((((sheet) - RoomGraphics3BppIndexBase) / (3 * 8)) + (tile))
function roomFourPlaneRun(sheet, tile) = (GRAPHICS_RUN_4BPP_BASE << 8) | ((((sheet) - RoomGraphics4BppIndexBase) / (4 * 8)) + (tile))
